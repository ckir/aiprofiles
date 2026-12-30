# Accepted test boundaries

The do-not-re-raise list of the AGY-TEST-AUDIT discipline: behaviours deliberately not pinned by a test,
each with the compensation that makes the gap acceptable and a code anchor for it. A future audit
re-validates that the compensation still exists before honouring an entry; an entry whose compensation
vanished is a live gap again. Owner-deferred gaps do not live here (they ride `.clavity/local-anomalies.md`
to a tracked `ROADMAP.md` item); this file holds accepted boundaries only. Newest entries go at the bottom of
their section; closed entries are removed.

## Profile lifecycle (SP5a)

- **`delete`'s final canonical-containment check** (`crates/agent-profile/src/lifecycle.rs`,
  `delete_target`, the `if !resolved.starts_with(&resolved_profiles)` refusal). Disabling it leaves the suite
  green because no reachable state gets past the guards in front of it: the target entry's own symlink
  refusal and the parent's symlink refusal (both in `delete_target`, pinned by
  `delete_refuses_symlinks_inside_and_outside_the_root_and_touches_nothing` in `tests/lifecycle.rs`), and
  `ProfileName` / `AgentId` validation, which admits no path separator. A symlinked `<root>/profiles`
  canonicalizes both sides of the comparison the same way. Pinning it would need a source seam, which the
  capstone GREEN at `e9d400e` does not cover. Accepted 2026-10-19 (test audit round 1, owner-scoped).

## Durable writes (SP1, SP2)

- **The adapter file writer's temp-file `sync_all` and its Unix directory-sync failure branch**
  (`crates/agent-profile/src/adapter/mod.rs`, `write_new_file_with`: the `temp.as_file().sync_all()` before
  `before_persist()`, and the `file created, but the directory could not be synced` error after the persist).
  Disabling either leaves the suite green because no test can make `sync_all` fail: a directory `sync_all`
  failure cannot be provoked portably (SP2 design §11), and an injection seam would pin the message, not the
  durability, which only crash injection can observe. Compensation: the ordering and no-clobber guarantees
  around them are pinned by `new_file_does_not_exist_under_its_final_name_before_persist`,
  `a_file_created_before_persist_wins_and_is_never_overwritten` and
  `concurrent_file_creation_never_exposes_a_partial_file` (all in `src/adapter/mod.rs`). Accepted 2026-12-30
  (owner-approved TODO code-fix design, `docs/superpowers/specs/2026-12-30-todo-code-fixes-design.md`).
- **`config::update_with`'s temp-file sync (step 6) and Unix directory sync (step 7a)**
  (`crates/agent-profile/src/config.rs`). Untested for the same reason. Compensation: a failed replacement
  keeps the previous file and leaves no temp file
  (`failed_replacement_preserves_previous_config_and_leaves_no_temp_file`), and the step 7a error says the
  configuration was replaced but may not survive a power loss, never that the old file survived (SP1 design
  §6.4). Accepted 2026-12-30 (same design).
