# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.1.6](https://github.com/ckir/aiprofiles/compare/v0.1.5...v0.1.6) - 2027-01-02

### Fixed

- *(lifecycle)* say to edit default_profile, not unlink it, when the default blocks delete ([#110](https://github.com/ckir/aiprofiles/pull/110))
- *(adapter)* catch Aider's -c inside a cluster of value-less short flags
- *(config)* refuse an unlink --repo that matches two stored mappings
- *(exe)* treat a Windows .com as native and prefer it to an .exe beside it
- *(config)* refuse verbatim drive and UNC repository keys that can never match
- *(cli)* let unlink remove a mapping for an agent this build does not know
- *(adapter)* keep Codex's logged-out note while its home directory is empty
- *(config)* keep LF in a config.toml with mixed line endings
- *(config)* do not double the CR of a multi-line string when keeping CRLF
- *(config)* keep config.toml's byte-order mark and CRLF line endings on rewrite

### Tests

- *(adapter)* pin Aider's -h as a cluster flag before -c
- *(cli)* pin that a malformed agent word before unlink is an unknown agent
- *(config)* pin LF for a file with no line ending and the BOM on an LF file

## [0.1.5](https://github.com/ckir/aiprofiles/compare/v0.1.4...v0.1.5) - 2026-12-30

### Other

- *(evidence)* refresh ten stale agent transcripts ([#106](https://github.com/ckir/aiprofiles/pull/106))

## [0.1.4](https://github.com/ckir/aiprofiles/compare/v0.1.3...v0.1.4) - 2026-12-22

### Other

- *(evidence)* refresh eight stale agent transcripts ([#99](https://github.com/ckir/aiprofiles/pull/99))

## [0.1.3](https://github.com/ckir/aiprofiles/compare/v0.1.2...v0.1.3) - 2026-12-09

### Fixed

- *(scripts)* make the storage reset report gh failures ([#83](https://github.com/ckir/aiprofiles/pull/83))
- *(sandbox)* retry copilot's install when npm skipped its platform package
- *(sandbox)* suppress the stderr warning when the npm-calls file is missing ([#93](https://github.com/ckir/aiprofiles/pull/93))

### Other

- *(deps)* bump clap to 4.6.10, serde_json to 1.0.157 and windows-sys to 0.101.0
- *(evidence)* refresh the stale agent transcripts

## [0.1.2](https://github.com/ckir/aiprofiles/compare/v0.1.1...v0.1.2) - 2026-10-28

### Refactoring

- *(exe,repo)* relocate executable and path resolution out of output presentation

## [0.1.1](https://github.com/ckir/aiprofiles/compare/v0.1.0...v0.1.1) - 2026-10-25

### Added

- *(doctor)* name credential variables that bypass a profile's isolation ([#73](https://github.com/ckir/aiprofiles/pull/73))

## [0.1.0](https://github.com/ckir/aiprofiles/compare/v0.0.7...v0.1.0) - 2026-10-25

### Added

- *(unlink)* name the agent mappings a repository unlink leaves behind ([#67](https://github.com/ckir/aiprofiles/pull/67))

### Fixed

- *(adapter)* print only the matched option in ArgumentConflict ([#63](https://github.com/ckir/aiprofiles/pull/63))

### Other

- *(evidence)* refresh nine transcripts from Sandbox run 40146391660 ([#70](https://github.com/ckir/aiprofiles/pull/70))

## [0.0.7](https://github.com/ckir/aiprofiles/compare/v0.0.6...v0.0.7) - 2026-10-24

### Added

- *(doctor)* name the mechanism id in the human support line ([#56](https://github.com/ckir/aiprofiles/pull/56))

### Fixed

- *(adapter)* create profile directories with mode 0700 on Unix ([#54](https://github.com/ckir/aiprofiles/pull/54))

### Other

- gate license headers with addlicense ([#59](https://github.com/ckir/aiprofiles/pull/59))

### Tests

- close the Definition-of-Done audit gaps ([#53](https://github.com/ckir/aiprofiles/pull/53))

## [0.0.6](https://github.com/ckir/aiprofiles/compare/v0.0.5...v0.0.6) - 2026-10-22

### Added

- shell completions, README refresh, action pinning and clippy matrix (SP5d) ([#50](https://github.com/ckir/aiprofiles/pull/50))
- *(cli)* add the doctor health check ([#49](https://github.com/ckir/aiprofiles/pull/49))
- *(cli)* add --json output and the repositories report ([#48](https://github.com/ckir/aiprofiles/pull/48))
- *(lifecycle)* add profile lifecycle commands (create, delete, profiles, list, agents) ([#46](https://github.com/ckir/aiprofiles/pull/46))

## [0.0.5](https://github.com/ckir/aiprofiles/compare/v0.0.4...v0.0.5) - 2026-10-18

### Added

- *(adapter)* register the nine remaining adapters, each backed by a measured CI transcript ([#42](https://github.com/ckir/aiprofiles/pull/42))

## [0.0.4](https://github.com/ckir/aiprofiles/compare/v0.0.3...v0.0.4) - 2026-10-06

### Added

- *(evidence)* commit the first transcripts and Gate A's transcript clauses ([#39](https://github.com/ckir/aiprofiles/pull/39))

### Tests

- *(evidence)* enforce Gate A's allow-list on docs/evidence/ ([#34](https://github.com/ckir/aiprofiles/pull/34))

## [0.0.3](https://github.com/ckir/aiprofiles/compare/v0.0.2...v0.0.3) - 2026-09-21

### Added

- *(sandbox)* probe harness and evidence pipeline (SP4a) ([#24](https://github.com/ckir/aiprofiles/pull/24))

## [0.0.2](https://github.com/ckir/aiprofiles/compare/v0.0.1...v0.0.2) - 2026-09-16

### Added

- repository resolution with link and unlink ([#19](https://github.com/ckir/aiprofiles/pull/19))

## [0.0.1](https://github.com/ckir/aiprofiles/releases/tag/v0.0.1) - 2026-09-15

### Added

- *(adapter)* adapter trait with Claude Code, Codex CLI and Aider
- *(exe)* skip relative PATH entries and refuse Windows shims with a hint
- *(adapter)* declarative adapter metadata types

### Fixed

- *(output)* redact dotted keys whose segments contain hyphens
- *(output)* redact dotted keys, headers and no- options; never echo an unknown option's value
- *(output)* redact secret argument values in the report
- *(exe)* trailing spaces and dots do not hide a shell extension

### Other

- core and explicit launch ([#8](https://github.com/ckir/aiprofiles/pull/8))
- scaffold the agent-profile workspace ([#1](https://github.com/ckir/aiprofiles/pull/1))

### Tests

- pin the redaction chain boundary and setup error texts
- close the SP2 test-audit gaps; redact chained secret options
- *(adapter)* end-to-end launch per adapter
- *(adapter)* common adapter contract suite
