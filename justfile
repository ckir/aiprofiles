# Justfile for Agent Profile

# Default: run the local gate
default:
    just check

# Build the workspace
build:
    cargo build --workspace

# Run all tests
test:
    cargo nextest run --workspace --no-tests=pass
    cargo test --doc --workspace

# Run tests without stopping at the first failure
test-verbose:
    cargo nextest run --workspace --no-tests=pass --no-fail-fast

# Clippy, warnings are errors
clippy:
    cargo clippy --workspace --all-targets -- -D warnings

# Format check
fmt-check:
    cargo fmt --check

# Format all code
fmt:
    cargo fmt --all

# Spell check
typos:
    typos

# Compile at the declared minimum Rust version (`rust-version` in Cargo.toml); needs `rustup toolchain install 1.98`
msrv:
    cargo +1.98 check --workspace --all-targets --locked

# Every source file carries header.txt (skips build output and git-ignored tool state: addlicense ignores .gitignore)
license-check:
    addlicense -check -f header.txt -ignore 'target/**' -ignore '.clavity/**' -ignore '.superpowers/**' -ignore '.remember/**' .

# Dependency advisories, licences, bans and sources
deny:
    cargo deny check

# Bans, licences and sources only: needs no advisory database, so it runs offline and in `check`
deny-offline:
    cargo deny check bans licenses sources

# Every shell file in the repository. SP4a took this from three files to seventeen, and the harness is
# now load-bearing: it decides what an evidence transcript says. `-s sh` because these run under the
# container's /bin/sh, not bash, and `find` rather than a glob because an unmatched glob passes through
# literally and would hand shellcheck a filename that does not exist.
shellcheck:
    find sandbox scripts -name '*.sh' -exec shellcheck -s sh {} +

# Fails if a comment in sandbox/, crates/, .github/ or scripts/ (*.sh, *.rs, *.yml) cites another file by
# line number, which rots the moment either file is edited. See scripts/check-line-citations.sh for the
# escape hatch.
line-citations:
    sh scripts/check-line-citations.sh

# Fails when a `uses:` in .github/workflows/ is not pinned to a 40-hex commit SHA with a `# <ref>` comment,
# or when the SHA is only in the comment. Both the check and its own tests.
action-pins:
    sh scripts/check-action-pins.sh
    sh scripts/tests/check-action-pins.sh

# The checksum script that finalizes a release, and its tests.
release-finalize-tests:
    sh scripts/tests/release-finalize.sh

# The preflight script that guards release.yml against missing tags or releases, and its tests.
release-preflight-tests:
    sh scripts/tests/release-preflight.sh

# Gates the landing page against the release matrix and the demo capture, and the gate's own tests.
site-check:
    sh scripts/check-site.sh
    sh scripts/tests/check-site.sh

# The sandbox harness's own tests: probe steps, transcript assembly, matrix resolution.
# No container and no agent needed, so these run in the ordinary gate rather than in the Sandbox workflow.
#
# SLOW: both `probe-harness.sh` and `verify-transcripts.sh`. The second builds a git repository per
# fixture and commits into it, so its cost scales with the fixture count the way the first's does. Run
# either in the foreground and a two-minute tool budget can cut the run off; background it instead. The
# mechanism is read from the scripts; no wall-clock figure is stated here because none has been measured.
probe-tests:
    sh sandbox/tests/probe-harness.sh
    sh sandbox/tests/transcript.sh
    sh sandbox/tests/resolve-agents.sh
    sh sandbox/tests/verify-transcripts.sh

# Compare each evidence transcript's version with the latest upstream one (network; the weekly workflow runs it)
evidence-staleness:
    sh scripts/check-evidence-staleness.sh

# The offline tests of that check
evidence-staleness-tests:
    sh scripts/tests/check-evidence-staleness.sh

# Regenerate the `## Tools` table in docs/dev-tooling.md from .claude/recommended-tools.json
tools-doc:
    sh scripts/gen-tool-table.sh

# Fails if docs/dev-tooling.md's `## Tools` table has drifted from .claude/recommended-tools.json
tools-doc-check:
    sh scripts/gen-tool-table.sh --check

# Fails on a broken rustdoc link, exactly as ci.yml's `Docs build` job does. Here because the local gate
# did not run it and CI does: this branch's first push failed that job on two links a green `just check`
# had just certified, and a gate that cannot see a required check is a gate you learn to distrust.
doc-check:
    RUSTDOCFLAGS="-D warnings" cargo doc --workspace --no-deps --document-private-items

# The local gate: fmt + clippy + typos + license-check + shellcheck + line-citations + action-pins + release-finalize-tests + site-check + test + the probe harness +
# tools-doc freshness + the docs build
#
# It mirrors the REQUIRED CHECKS in ci.yml, and the mirror is the point -- every recipe here exists
# because CI runs the same command. One caveat it cannot fix: `shellcheck` is whatever version is on the
# machine, and `ubuntu-latest`'s is older than a current local install. The older one reports SC2317 where
# the newer reports SC2329, so a file can pass here and fail there; `sandbox/run.sh` carries both codes.
check: fmt-check clippy typos license-check shellcheck deny-offline line-citations action-pins release-finalize-tests release-preflight-tests site-check evidence-staleness-tests test probe-tests tools-doc-check doc-check

# Background watcher
watch:
    bacon

# Run the test suite in a disposable container (Podman or Docker; see CONTRIBUTING.md)
sandbox-test:
    sh sandbox/run.sh test

# Install and probe one real agent in a disposable container: just probe claude
probe AGENT:
    sh sandbox/run.sh probe {{AGENT}}

# Interactive shell in a disposable container, for writing a probe
sandbox-shell:
    sh sandbox/run.sh --net shell

# Build the docs
doc:
    cargo doc --workspace --no-deps --open

# Install the git hooks (once per clone)
hooks:
    lefthook install

# Mutation testing over the library
mutants:
    cargo mutants --package agent-profile

# Clean build artifacts
clean:
    cargo clean
