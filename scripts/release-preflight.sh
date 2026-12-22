#!/bin/sh
# Copyright (c) 2026 Costas Kirgoussios
#
# This software is licensed under the PolyForm Noncommercial License 1.0.0.
# You may obtain a copy of the License at:
# https://polyformproject.org/licenses/noncommercial/1.0.0/

# Usage: release-preflight.sh <tag> <owner/repo>
#
# Verifies before the five release build legs start that:
#   1. refs/tags/<tag> exists in <owner/repo>, and
#   2. a GitHub release (published or draft) exists for <tag>.
#
# Release binaries (.github/workflows/release.yml) rebuilds or uploads archives for an existing tag and
# release; it never creates either. Without this check, dispatching a tag that release-plz has not created
# yet fails on all five runners inside actions/checkout with `git failed with exit code 128`, and a tag
# whose GitHub release is missing fails only after every target has finished compiling.
#
# Exits 0 when both exist, 1 when either is absent or an API query fails, and 2 on a usage error.
# Needs `gh` with `contents: write` on GH_TOKEN so draft releases (`git_release_draft = true`) are visible.

set -eu

if [ "$#" -ne 2 ]; then
    echo "usage: release-preflight.sh <tag> <owner/repo>" >&2
    exit 2
fi
tag=$1
repo=$2

case $tag in
    '' | -* | *' '* | *'	'* | *'..'* | *[/?#%]*)
        echo "release-preflight.sh: invalid tag '$tag'" >&2
        exit 2
        ;;
esac

case $repo in
    '' | -* | /* | */ | */*/* | *' '* | *'	'* | *[?#%]*)
        echo "release-preflight.sh: invalid repository '$repo' (expected owner/repo)" >&2
        exit 2
        ;;
    */*) ;;
    *)
        echo "release-preflight.sh: invalid repository '$repo' (expected owner/repo)" >&2
        exit 2
        ;;
esac

set +e
tag_out=$(gh api "repos/$repo/git/ref/tags/$tag" 2>&1)
tag_status=$?
set -e
if [ "$tag_status" -ne 0 ]; then
    case $tag_out in
        *'HTTP 404'* | *'"status": "404"'* | *'"status":"404"'*)
            echo "release-preflight.sh: git tag '$tag' does not exist in $repo." >&2
            echo "Release binaries only builds an existing tag; merge the release-plz PR (chore: release $tag) first." >&2
            case $tag in
                v*) ;;
                *) echo "Note: release tags in this repository start with 'v' (did you mean 'v$tag'?)." >&2 ;;
            esac
            exit 1
            ;;
        *)
            printf 'release-preflight.sh: failed to query git tag %s in %s:\n%s\n' "$tag" "$repo" "$tag_out" >&2
            exit 1
            ;;
    esac
fi

set +e
rel_out=$(gh release view "$tag" --repo "$repo" --json tagName,isDraft 2>&1)
rel_status=$?
set -e
if [ "$rel_status" -ne 0 ]; then
    case $rel_out in
        *'release not found'*)
            echo "release-preflight.sh: git tag '$tag' exists in $repo, but no GitHub release (published or draft) exists for it." >&2
            echo "Create the release for '$tag' under Releases -> Draft a new release (see CONTRIBUTING.md), then re-run Release binaries." >&2
            exit 1
            ;;
        *)
            printf 'release-preflight.sh: failed to query GitHub release %s in %s:\n%s\n' "$tag" "$repo" "$rel_out" >&2
            exit 1
            ;;
    esac
fi

echo "release-preflight.sh: verified tag '$tag' and GitHub release in $repo"
