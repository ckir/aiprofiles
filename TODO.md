# TODO

Near-term work. Sub-project scope lives in [ROADMAP.md](ROADMAP.md).

## SP2 known limits

- [x] **Launching `.cmd`/`.bat` shims without shell mediation** (spec §20, §23.2). Decided in SP2 (design D2):
      shims are refused, never parsed; the error names the `[agents.<id>] executable` setting.
- [ ] Aider conflict scan is shallow (spec §21): option values are not parsed, so a value equal to a conflicting
      spelling (`--message --config`) is refused. Skipping values needs Aider's whole option table, which the
      evidence truncates. (Clustered short options such as `-vc f` are detected since 2026-12-30.)
- [x] Credential variables that bypass isolation: `doctor` now names each documented bypass variable that is set
      (`credential_env`, exact names, name only, informational, no exit-code change). A vendor's new variable is not
      flagged until it is added to that adapter's list; suppressing the note for an intentional ambient key is not built.
- [ ] Setting `[agents.codex] executable` to the npm-vendored `codex.exe` bypasses the npm launcher, which may put
      bundled tools such as `rg` on `PATH`; measure in a sandbox before recommending it.
- [ ] Creating the Aider config file needs a no-replace rename (Linux falls back to hard links; macOS needs
      exclusive-rename support, with no fallback). A filesystem without it fails with exit 4; macOS smbfs, msdos and
      exfat are not measured.
- [x] A `.com` on `PATH` is now a native program, found alone and preferred over an `.exe` beside it (`cmd.exe`'s
      default `PATHEXT` order). It used to be ignored beside an `.exe` and refused as needing a shell when alone.
- [x] The Unix directory-sync failure branch of the Aider file writer is untested (like SP1 `config.rs` step 7a),
      and so is its temp-file `sync_all` before the rename (durability needs crash injection to observe).
      Accepted boundary: see [docs/accepted-boundaries.md](docs/accepted-boundaries.md) "Durable writes".
- [ ] Report argument redaction is a name rule: it misses secrets passed positionally, in inline JSON, in
      `key=value` or `Name: value` forms without a sensitive name part, or under an option abbreviation without
      the sensitive part, or in an option name whose sensitive part is split by an invalid UTF-8 byte (the rule
      matches the lossy text), and it hides harmless values such as `--map-tokens 1024`.
- [x] `ArgumentConflict` printed the whole matched argument; it now prints only the matched option spelling (`--conf` for `--conf=x`, `-c` for `-cx`), never the value.
- [x] The Codex "new profile starts logged out" note keyed on the home directory being absent, so a present but
      empty home (as `create` leaves it) gave no note. It now shows while the home is absent or empty.
- [ ] An agent with no native executable cannot be launched on Windows until its vendor ships one.
- [x] Adapter evidence is static; `doctor` surfaces the declared mechanism id. Drift detection is not built for v0.1 (spec section 28: "may"); see ROADMAP "Mechanism changes".

## SP3 known limits

Design: [docs/superpowers/specs/2026-09-15-sp3-resolution-design.md](docs/superpowers/specs/2026-09-15-sp3-resolution-design.md) §10.

- [ ] Git layouts that rely on `core.worktree`, `GIT_DIR` or `GIT_WORK_TREE` are not honoured; a bare repository is
      not a repository for resolution. `--repo` is the explicit override.
- [ ] A moved repository's mapping stays under the old path until it is linked again; the SP5 `repositories`
      report shows the orphan.
- [ ] A repository root that is not valid UTF-8 cannot be linked. On a Linux case-insensitive mount two letter-case
      spellings of one directory are two repository identities.
- [ ] Profile names in `config.toml` are validated with the host's rules, so a name Windows forbids makes a synced
      configuration invalid on Windows.
- [x] An agent mapping for an agent this build does not know can now be removed with `<agent> unlink`, which
      accepts a well-formed unknown id when `config.toml` maps it (an unmapped one is still an unknown agent).
      `delete` never names such a mapping: another agent's mapping does not block it (SP5a §3.2).
- [ ] Shared multi-user machines (revisit with `doctor` in SP5, with a `safe.directory`-style escape hatch):
      discovery does not check who owns a `.git`, and a local user who swaps a checked file for a FIFO can block it.
- [ ] Unix automount paths and Windows mapped drive letters in a `gitdir`/`commondir` are not detected as network
      paths. On Windows the network refusal also refuses a repository on a volume without a drive letter, a local
      worktree of a repository on a share, and a share reached through two server spellings.
- [ ] A mapping made in the main checkout does not apply in its linked worktrees.
- [x] A `link` or `unlink` that changes `config.toml` now keeps the file's byte-order mark and, when its first line
      ending is CRLF, CRLF line endings (`toml_edit` renders LF with no mark; `config::restore_encoding` puts the
      original's back). A command that changes nothing still leaves the file untouched.
- [ ] A stdout write that fails after `link` or `unlink` already changed `config.toml` exits 1 (`Io`), so the change
      is not visible in the output or the exit code; `<agent> resolve` with no profile loses its exit 4 the same way.
      Decide whether a write failure after a committed change deserves its own exit code.
- [x] A hand-written `[repositories.'\\?\C:\…']` key was accepted but never matched the canonical `C:\…` root,
      and `link` then added a second entry for the same directory. Verbatim drive and UNC keys are now refused on
      load (exit 4), naming the plain spelling; other verbatim forms such as `\\?\Volume{…}` stay accepted.
- [ ] Discovery does not stop at a filesystem boundary the way `git` does, so a directory on a mount inside a
      checkout resolves to the enclosing repository (design §10). Decide with `doctor` (SP5) whether to warn.
- [x] `unlink --repo <p>` could remove a different repository's live mapping when `<p>`'s meaning changed since
      `link` stored the key (design §10). When two candidate keys have a mapping, the command now refuses, names
      both and writes nothing (exit 4); `p` as typed (`..` applied lexically) is a candidate too.
- [x] A top-level `unlink` that removes the repository profile while agent mappings remain now prints the "agent mappings
      remain" note on that same run, not only on the next one.

## SP4 known limits

The support level and the capability states are one statement, not two. V3:139-140 forbids presenting an
agent as a guaranteed isolated account without evidence, and SP4's answer is that `proven` never appears
without its capability row beside it. Three consequences bind everything after SP4:

- [ ] The report's capability matrix may not become conditional, opt-in or hidden behind a flag. It is what
      makes an honest `proven` honest; making it optional reintroduces exactly the presentation V3 forbids.
- [ ] SP5's JSON output must carry the capability states **in the same object** as the support level, for
      the same reason. A consumer that can read one field without the other is the flag case again.
- [ ] Any future surface that names a support level must name the capabilities too. The draft README broke
      this rule while §6.1 was being written, which is why it is recorded here rather than assumed.

Also open after SP4 (design §11). No adapter was dropped under outcome 3, and no adapter carries
`upstream_version: "unknown"`; every `Unknown` below is settled by an authenticated measurement, not new
code — a metadata edit plus an `off-ci` transcript:

- [ ] `CredentialIsolation: Unknown` on **eight of the nine SP4b adapters** (`gemini`, `copilot`,
      `opencode`, `cursor`, `continue`, `amp`, `cline`, `kiro`). Proving that stored credentials
      separate requires logging in to each vendor; the documented bypass variable is what would be
      tested. `pi` is the exception: its `auth.json` sits inside the config directory and moved with
      it, so its credential claim is `NotSupported` with a measured basis.
- [ ] `ConfigIsolation: Unknown` on `copilot`, `continue` and `cline` — the mechanism's config write was
      not observable before the agent needed the network, so whether the agent's own config writes would
      follow the mechanism is unmeasured.
- [ ] `StateIsolation: Unknown` on `copilot`, `cursor`, `continue` and `cline` — same reason: no state
      write was observable in the probe's delta.
- [ ] Q6 (accepted abbreviations) is **unanswered for all nine**: no abbreviated-flag candidates were
      found in any of the nine transcripts, so the conflict scan's abbreviation handling was not
      exercised against these agents.
- [ ] The launch hedge cannot be suppressed. Deferred to SP5 deliberately: its frequency is unmeasured
      until the probe run, and the strict configuration schema makes a new key a compatibility break.
- [ ] The hedge can be erased by the agent it warns about — it is written to stderr immediately before
      `exec`, and a full-screen TUI may clear it. A first-launch acknowledgement belongs with `create`.
- [ ] A transcript cannot be introduced or modified after its artifact expires, so a probe run left
      uncommitted past the retention window must be re-run. The window is a workflow setting that can be
      shortened without noticing what depends on it.
- [x] **The `Evidence` job only gates a merge if someone makes it a required status check.** Verified on 2026-10-25:
      `Evidence` is in `main`'s required status checks. That is a branch-protection setting, not a file in this
      repository, so nothing here can assert it and it can be removed without a diff; re-check with
      `gh api repos/ckir/aiprofiles/branches/main/protection/required_status_checks --jq .contexts`.
- [x] **`custody: off-ci` exempted a transcript from every mechanical check.** Gate A's clause now exists:
      `gate_a_a_transcript_backing_isolation_declares_ci_custody` in `tests/adapter_contract.rs` requires
      `custody: ci` on the primary transcript of any adapter claiming configuration or state isolation.
- [ ] **The `Evidence` job runs pull-request-supplied code in a job that later holds an API token.** The
      manifest build is a separate step that declares no token, and the workflow pins `contents: read`, so
      the exposure is bounded — but `sandbox/verify-transcripts.sh` is itself supplied by the pull request
      and does hold one. This is true of every `pull_request` job here (`cargo nextest run --workspace`
      runs the pull request's tests), and on a public repository with a fork's read-only token the
      marginal grant is `actions: read`. Recorded because it is a real property, not because it is
      currently exploitable.

## Housekeeping

- [ ] Enable GitHub private vulnerability reporting (see [SECURITY.md](SECURITY.md)). Branch
      protection is applied during SP0 (design §4.1).
- [x] The MSRV (1.98) is checked in CI by the `MSRV` job (`cargo check --workspace --all-targets --locked` on 1.98); `just msrv`
      runs the same command locally. It is a check, not a test run: tests still run on `stable` only.
- [ ] `cargo install --path crates/agent-profile` also installs the `fake-agent` and `console-driver` test
      binaries. Not reachable from any gate or release (release.yml builds `--bin agent-profile`); revisit if
      source installs are ever documented.

- [ ] `console-driver` (test-only) drains the wrapper's stdout and stderr to EOF with no timeout; a descendant
      that inherits those pipes (for example a `FAKE_AGENT_SPAWN_SLEEPER` sleeper) keeps the driver alive past its
      60 s exit timeout. No current test combines a console event with a sleeper; bound the drains before adding one.

- [ ] `windows_console` `breakaway_follows_a_controlled_caller_job` fails under plain `cargo test` (exit 125,
      "cannot spawn the sleeper: Access is denied") but passes under `cargo nextest`, the gate: it assumes one process
      per test. Isolate it (for example a nextest-only marker or a child process) or document it.

- [ ] `sandbox/run.sh` picks the nextest download from the host `uname -m`; a Docker Desktop configured to build
      for another platform (`DOCKER_DEFAULT_PLATFORM`, Rosetta x86_64 default) gets the wrong binary. Pass the
      engine's build architecture instead if that setup is needed.

- [ ] The superpowers executing-plans `task-done` script (a development tool outside this repository) records
      the last line of the test output, and `just test` ends with the doctest run, so every plan-ledger completion
      line reads `test result: ok. 0 passed` instead of the nextest count. Pass a test command that ends with the
      nextest summary (for example `cargo nextest run --workspace --no-tests=pass`), or report it upstream.

## Scaffold follow-ups

- [ ] Run `lefthook install` in each clone
