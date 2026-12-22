# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

`agent-profile`: a local, privacy-first Rust CLI that selects and launches per-profile configurations for
twelve coding agents (Claude Code, Codex, Aider, Gemini, Copilot, OpenCode, Pi, Kiro, Cursor, Continue, Amp,
Cline). It never copies credentials, sends telemetry, or does networking (`clippy.toml` bans `std::net` sockets,
`deny.toml` bans HTTP/TLS crates — spec §36).

**The spec is the oracle:** `agent-profile-implementation-spec-v3.md`. Code that disagrees with it is a bug,
unless the spec is changed first, deliberately. Doc comments cite spec sections (`spec §22`) and sub-project
design docs (`SP2 design §4`); per-sub-project designs and plans live in `docs/superpowers/{specs,plans}/`.

## Commands

All checks route through `just`; the pre-push hook (`lefthook.yml`) and CI call the same recipes.

```sh
just check          # the full local gate; mirrors ci.yml's required checks
just build          # cargo build --workspace
just test           # cargo nextest run --workspace --no-tests=pass  +  cargo test --doc --workspace
just clippy         # cargo clippy --workspace --all-targets -- -D warnings
just fmt            # cargo fmt --all
just doc-check      # RUSTDOCFLAGS="-D warnings" cargo doc ... --document-private-items (CI's "Docs build")
just msrv           # cargo +1.98 check (needs that toolchain installed)
just mutants        # cargo mutants --package agent-profile
```

Single test / single file (nextest; doctests need `cargo test --doc`):

```sh
cargo nextest run --workspace -E 'test(some_test_name)'
cargo nextest run --workspace --test resolution        # one integration-test file
```

`just probe-tests` (sandbox harness shell tests, part of `check`) is slow — `verify-transcripts.sh` builds a
git repo per fixture. Run it backgrounded rather than in a foreground tool call with a 2-minute budget.

Other gate pieces with non-obvious rules:
- `just license-check` — every source file carries `header.txt` (PolyForm Noncommercial). New `.rs`, `.sh`,
  `.toml`, `.yml` files need it.
- `just line-citations` — comments in `crates/`, `sandbox/`, `scripts/`, `.github/` must **not** cite another
  file by `path:line` (they rot). Cite a symbol or quoted phrase; the escape hatch is the literal marker
  `line-cite-ok` on the same line. `docs/` is not scanned.
- `just action-pins` — every workflow `uses:` is pinned to a 40-hex SHA with a `# <ref>` comment.
- `just tools-doc-check` — the `## Tools` table in `docs/dev-tooling.md` is generated from
  `.claude/recommended-tools.json`; edit the JSON, then `just tools-doc`.
- `just site-check` — gates `site/` (landing page) against the release matrix and the demo capture.
- shellcheck runs with `-s sh`: scripts target POSIX `/bin/sh`, not bash.

CI also runs the test job on Linux, macOS **and** Windows. Launching, console signals and path
canonicalization differ per platform, so a green Linux run is not evidence for the others.

## Architecture

Single crate, `crates/agent-profile` (virtual workspace root). Library holds all behaviour; `src/main.rs`
only does `process::exit(cli::run(args))`. Pipeline (each layer is a module in `src/lib.rs`):

```
cli → config → repo (discovery) → resolve → adapter → LaunchPlan → launch → agent process
```

- **`cli.rs`** — clap grammar. `<agent> <profile> [-- args]` launches; reserved command words (`name.rs`
  `RESERVED_WORDS`) dispatch to `resolve`/`status`/`link`/`create`/`doctor`/etc. Errors map to spec §33 exit
  codes via `Error::exit_code` in `error.rs` (2 usage, 3 not installed, 4 config/profile/repo, 6 launch,
  5 = doctor check failed).
- **`config.rs`** — `AppRoot` (`~/.agent-profile`, or `AGENT_PROFILE_HOME`), `config.toml` with locked
  atomic writes (temp file + rename; `toml_edit` preserves formatting).
- **`repo.rs`** — Git repository discovery by reading `.git` / `gitdir` / `commondir` files only. Never runs
  `git`, never reads Git config, ignores `GIT_DIR`.
- **`resolve.rs`** — profile precedence: agent mapping for repo → repo mapping → `default_profile` → error.
- **`adapter/`** — one file per agent implementing the `Adapter` trait. Adapters are **pure planners**:
  `paths()` touches no filesystem, `plan()` only reads, neither spawns. Registered in `REAL_ADAPTERS`
  (`adapter/mod.rs`); `fake` is added only under `debug_assertions`. `check_conflicts` refuses passthrough
  args that would select the adapter's own mechanism (scan stops at `--`).
- **`adapter/metadata.rs` + `adapter/gate.rs`** — each adapter declares `AdapterEvidence` and one
  `CapabilityClaim` per capability. Every `basis` starts with `measured: `, `cited: ` or `unmeasured: `, and
  `unmeasured:` iff the state is `Unknown`. Gates are library functions (not test assertions) so
  `cargo mutants` can reach them.
- **`launch/`** — `LaunchPlan` (executable, args, env overrides, cwd). Unix `exec`s (process replacement);
  Windows runs a child with console control-event forwarding and a job object. `sensitive_env` values are
  never printed.
- **`lifecycle.rs`, `repositories.rs`, `doctor.rs`, `json.rs`, `output.rs`** — create/list/delete,
  mapping-state listing, health checks, `--json` documents (`schema: agent-profile/<command>/1` +
  `tool_version` first; stdout only).

## Evidence model (adapters)

Isolation claims must be measured, never assumed. Each adapter's `evidence.upstream_version` must match a
transcript `docs/evidence/<id>-<version>.md` — the contract suite resolves this path, so a mismatch fails the
build. Transcripts are committed byte-for-byte from the CI Sandbox workflow artifact and never hand-edited
(see `docs/evidence/README.md`).

**Never install or run a real coding agent on the host or from the test suite.** Real agents run only in the
disposable container harness (`sandbox/run.sh`, `just probe <agent>`, or the manual Sandbox workflow). Probes
live in `sandbox/probes/<id>.sh` on top of `common.sh`, and the step order (install → version → help →
strings → baseline-then-apply) is what makes results attributable.

Adding an adapter (full procedure in `CONTRIBUTING.md`): probe first → commit transcript → write adapter with
the weakest state the evidence supports → add to `REAL_ADAPTERS` + a row in `tests/adapter_contract.rs` and
`tests/adapters_e2e.rs` (a missing row fails the suite) → README "Supported agents" row with capability
states beside the support level.

## Tests

Integration tests in `crates/agent-profile/tests/` share `tests/support/mod.rs`. Anything that "launches an
agent" uses the `fake-agent` binary (`src/bin/fake-agent.rs`, via `CARGO_BIN_EXE_fake-agent`), controlled by
`FAKE_AGENT_*` env vars; `support::fake_agent()` and `support::Root` strip leaked fixture/wrapper vars and
build a temp app root. `fake-agent` and `console-driver` are test fixtures and never ship (release builds
`--bin agent-profile`). Spec §34 lists the mandatory contract-suite areas.

`docs/accepted-boundaries.md` lists behaviours deliberately left unpinned by tests, each with its
compensating guard — check it before "adding a missing test" for one of them.

## Commits and releases

Conventional Commits; PRs are squash-merged and the **PR title** becomes the commit (a required check
enforces it). release-plz opens a release PR only for `feat`/`fix`/`perf`/`refactor`/`chore(evidence)` commits
that touch files under `crates/agent-profile/` — changes only to `Cargo.lock` or root files never trigger a
release. Nobody releases locally.
