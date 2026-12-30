# TODO.md known-limit code fixes (SP2, SP3) — short design

Date: 2026-12-30. Owner-approved approaches (brainstorm of 2026-12-30, agy consulted first; reply
`~/.clavity/agy-replies/a73f2ecf-14e2-40d2-b090-25bba8137d54-6.md`, owner chose the driver's version where the
two differed).

## Intent

Close the TODO.md "known limits" under SP2 and SP3 that are pure code defects — fixable and testable on
this machine and in CI, needing no vendor login, sandbox measurement or spec change. Each closes its TODO
line. The rest of TODO.md (measurements, owner decisions, binding rules, vendor-blocked items) is out of scope.

## Goals / non-goals / anti-goals

- **Goals:** each fix ships as its own small PR with a regression test that is RED on `main` before the
  fix, updates the design doc whose rule it changes, and ticks (or rewrites) its TODO.md line.
- **Non-goals:** report-argument redaction (open-ended, dropped); Aider option-value parsing (needs
  Aider's whole option table, which the evidence truncates — stays a known limit); reading `PATHEXT`.
- **Anti-goals:** a partial parser for any agent beyond what its evidence proves (spec §21: "If the
  wrapper cannot prove a conflict, it must not guess"); a `--json` schema change; a fix that makes an
  existing safe refusal silently succeed.

## Constraints

- The spec is the oracle; a fix that departs from a written design rule updates that design doc in the
  same PR (SP2 §7.2 for `.com`, SP3 §6.2/§10 for `unlink --repo`).
- `--json` documents: adding a member is not a schema bump; renaming/removing/retyping one is (SP5b §3.1).
  None of these fixes should touch a JSON shape.
- Windows-only behaviour (fixes 5, 6) is verified only by the Windows CI test job.

## Approaches (chosen per fix)

| # | Fix | Chosen | Considered and rejected |
|---|---|---|---|
| 1 | Untested sync branches (adapter file writer temp `sync_all` + Unix dir sync; `config.rs` step 7a) | Record both in `docs/accepted-boundaries.md` with their compensating guards; tick TODO | Injection seam in production code: tests the error branch but cannot observe durability (SP2 §11) |
| 2 | `link`/`unlink` drop the BOM and CRLF | After rendering a CHANGED document, restore the original's BOM and, if the original used CRLF, its line endings; a no-op write stays byte-identical | Documenting the normalization |
| 3 | Codex "new profile starts logged out" note | Also note when the home exists but is empty | Keying on `auth.json`: credentials may live in the keyring, so its absence does not prove logged-out |
| 4 | Unknown-agent mapping cannot be unlinked | `<id> unlink` accepts a syntactically valid unknown id **only if config.toml maps it**; otherwise `UnknownAgent` as today (typos still caught). Fix the `agents_mappings_remain` hint to match | Accept any valid id (agy): a typo would silently "unlink" nothing |
| 5 | Verbatim `\\?\C:\…` / `\\?\UNC\…` keys never match | Refuse on load (`ConfigInvalid`, exit 4) only keys `strip_verbatim` would change, naming the plain spelling to write instead; platform-independent string check so a synced config fails the same everywhere | Refuse every `\\?\` key (agy): SP3 §5.4 keeps other verbatim forms such as `\\?\Volume{…}` as canonical; comparing through `strip_verbatim`: duplicates the rule at every lookup |
| 6 | Windows `.com` | Treat `.com` as native; search order `com, exe, cmd, bat, ps1` (cmd.exe's default `PATHEXT` order); update SP2 §7.2 | Reading `PATHEXT` (user-controlled; out of scope) |
| 7 | `unlink --repo <p>` can remove another repository's live mapping | When more than one candidate key matches a stored entry at the requested field, refuse and name the matching keys; the user spells the stored key exactly. Update SP3 §6.2/§10 | Warn and proceed; prefer the literal spelling |
| 8 | Aider clustered short options (`-vc f`) evade the conflict scan | Detect a single-dash cluster of Aider's evidenced value-less short flags (`h`, `v`) followed by `c`; anything else unchanged. A future value-taking short option can only cause a false refusal, never a missed conflict | Won't fix (agy); full arity table |

## Order

1 → 2 → 3 → 4 → 5 → 6 → 7 → 8 (docs-only first; design-rule reversals last).

## Left to the builder

Exact error/note wording (follow the existing message style, ASCII dashes), test names, and where helper
functions live — each PR's plan pins these against the code as it exists then.
