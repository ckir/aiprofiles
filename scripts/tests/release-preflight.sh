#!/bin/sh
# Copyright (c) 2026 Costas Kirgoussios
#
# This software is licensed under the PolyForm Noncommercial License 1.0.0.
# You may obtain a copy of the License at:
# https://polyformproject.org/licenses/noncommercial/1.0.0/

# Tests for scripts/release-preflight.sh, which verifies that both the git tag and the GitHub release
# (published or draft) exist before the five release build legs start. Offline: a stub `gh` on PATH answers
# both `gh api` and `gh release view`.

set -eu
root=$(cd "$(dirname "$0")/../.." && pwd)
failures=0
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT INT TERM

check() {
    if [ "$2" = "$3" ]; then
        echo "ok   - $1"
    else
        echo "FAIL - $1: expected '$3', got '$2'"
        failures=$((failures + 1))
    fi
}

contains() {
    case $2 in
        *"$3"*) echo "ok   - $1" ;;
        *)
            echo "FAIL - $1: output lacks '$3'; output was:"
            echo "$2"
            failures=$((failures + 1))
            ;;
    esac
}

lacks() {
    case $2 in
        *"$3"*)
            echo "FAIL - $1: output unexpectedly contains '$3'; output was:"
            echo "$2"
            failures=$((failures + 1))
            ;;
        *) echo "ok   - $1" ;;
    esac
}

mkdir "$tmp/bin"
cat <<'EOF' >"$tmp/bin/gh"
#!/bin/sh
set -eu
printf '%s\n' "$*" >>"$FAKE_GH_LOG"
case ${1:-} in
    api)
        case ${FAKE_TAG_STATE:-present} in
            present)
                printf '{"ref":"refs/tags/ok"}\n'
                exit 0
                ;;
            missing)
                printf '{"message":"Not Found","status":"404"}\ngh: Not Found (HTTP 404)\n' >&2
                exit 1
                ;;
            error)
                printf 'gh: Bad Gateway (HTTP 502)\n' >&2
                exit 1
                ;;
        esac
        ;;
    release)
        case ${FAKE_REL_STATE:-published} in
            published)
                printf '{"isDraft":false,"tagName":"v0.1.3"}\n'
                exit 0
                ;;
            draft)
                printf '{"isDraft":true,"tagName":"v0.1.4"}\n'
                exit 0
                ;;
            missing)
                printf 'release not found\n' >&2
                exit 1
                ;;
            error)
                printf 'HTTP 500: Internal Server Error\n' >&2
                exit 1
                ;;
        esac
        ;;
esac
printf 'unexpected gh invocation: %s\n' "$*" >&2
exit 99
EOF
chmod +x "$tmp/bin/gh"

run_preflight() {
    tag_state=$1
    rel_state=$2
    shift 2
    log="$tmp/gh.log"
    : >"$log"
    set +e
    out=$(PATH="$tmp/bin:$PATH" FAKE_GH_LOG="$log" FAKE_TAG_STATE="$tag_state" FAKE_REL_STATE="$rel_state" \
        sh "$root/scripts/release-preflight.sh" "$@" 2>&1)
    status=$?
    set -e
    calls=$(cat "$log")
}

# t1: existing tag and published release succeed
run_preflight present published v0.1.3 ckir/aiprofiles
check "t1 published release: exit 0" "$status" "0"
contains "t1 queries git tag ref" "$calls" "api repos/ckir/aiprofiles/git/ref/tags/v0.1.3"
contains "t1 queries GitHub release" "$calls" "release view v0.1.3 --repo ckir/aiprofiles"

# t2: existing tag and draft release succeed (release-plz creates releases as drafts)
run_preflight present draft v0.1.4 ckir/aiprofiles
check "t2 draft release: exit 0" "$status" "0"

# t3: missing tag fails fast with release-plz guidance and does not query releases
run_preflight missing missing v0.1.4 ckir/aiprofiles
check "t3 missing tag: exit 1" "$status" "1"
contains "t3 names missing tag" "$out" "v0.1.4"
contains "t3 points to release-plz PR" "$out" "release-plz"
lacks "t3 skips release lookup when tag is absent" "$calls" "release view"
lacks "t3 omits v-prefix hint when v is present" "$out" "did you mean"

# t4: missing tag without leading 'v' adds a hint
run_preflight missing missing 0.1.4 ckir/aiprofiles
check "t4 bare version: exit 1" "$status" "1"
contains "t4 suggests v-prefixed tag" "$out" "v0.1.4"

# t5: existing tag with missing GitHub release fails with recovery guidance
run_preflight present missing v0.1.4 ckir/aiprofiles
check "t5 missing GitHub release: exit 1" "$status" "1"
contains "t5 states tag exists" "$out" "v0.1.4"
contains "t5 points to CONTRIBUTING.md recovery" "$out" "CONTRIBUTING.md"

# t6: non-404 API error on tag lookup is surfaced rather than misreported as missing tag
run_preflight error published v0.1.3 ckir/aiprofiles
check "t6 tag API 502: exit 1" "$status" "1"
contains "t6 surfaces HTTP 502" "$out" "HTTP 502"
lacks "t6 does not claim tag is absent" "$out" "does not exist"

# t7: non-not-found error on release lookup is surfaced rather than misreported as missing release
run_preflight present error v0.1.3 ckir/aiprofiles
check "t7 release API 500: exit 1" "$status" "1"
contains "t7 surfaces HTTP 500" "$out" "HTTP 500"
lacks "t7 does not claim release is absent" "$out" "no GitHub release"

# t8: usage and invalid input guards exit 2 without invoking gh
run_preflight present published v0.1.3
check "t8 one argument: exit 2" "$status" "2"
check "t8 one argument: no gh call" "$calls" ""

run_preflight present published "" ckir/aiprofiles
check "t8b empty tag: exit 2" "$status" "2"
check "t8b empty tag: no gh call" "$calls" ""

run_preflight present published "--help" ckir/aiprofiles
check "t8c option-like tag: exit 2" "$status" "2"
check "t8c option-like tag: no gh call" "$calls" ""

run_preflight present published "v0.1.4/../../etc" ckir/aiprofiles
check "t8d slash in tag: exit 2" "$status" "2"
check "t8d slash in tag: no gh call" "$calls" ""

run_preflight present published v0.1.4 invalid-repo
check "t8e repo without slash: exit 2" "$status" "2"
check "t8e repo without slash: no gh call" "$calls" ""

# t9: release-plz.toml release_commits matches feat/fix/perf/refactor and chore(evidence), but ignores
# release commits, dependency bumps, docs, ci and test commits.
regex=$(sed -n 's/^release_commits = "\(.*\)"$/\1/p' "$root/release-plz.toml" | sed 's/\\\\/\\/g')
matches_release_commits() {
    if printf '%s\n' "$2" | grep -qE "$regex"; then
        got=yes
    else
        got=no
    fi
    check "$1" "$got" "$3"
}

matches_release_commits "t9a feat matches" "feat(doctor): name credential variables (#73)" "yes"
matches_release_commits "t9b fix matches" "fix(adapter): print only matched option (#63)" "yes"
matches_release_commits "t9c perf matches" "perf: speed up scan" "yes"
matches_release_commits "t9d refactor matches" "refactor(exe,repo): relocate resolution" "yes"
matches_release_commits "t9e breaking feat! matches" "feat(cli)!: drop flag" "yes"
matches_release_commits "t9f chore(evidence) matches" "chore(evidence): refresh eight stale agent transcripts (#99)" "yes"
matches_release_commits "t9g chore: release ignored" "chore: release v0.1.4 (#102)" "no"
matches_release_commits "t9h chore(deps) ignored" "chore(deps): bump serde_json from 1.0.154 to 1.0.157 (#94)" "no"
matches_release_commits "t9i bare chore ignored" "chore: expand .antigravityignore" "no"
matches_release_commits "t9j ci(deps) ignored" "ci(deps): Bump taiki-e/install-action (#98)" "no"
matches_release_commits "t9k docs ignored" "docs: add CLAUDE.md with build commands (#100)" "no"
matches_release_commits "t9l test ignored" "test: close audit gaps (#53)" "no"

if [ "$failures" -ne 0 ]; then
    echo "$failures failure(s)"
    exit 1
fi
