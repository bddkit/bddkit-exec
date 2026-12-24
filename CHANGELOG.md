# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.5.1](https://github.com/bddkit/bddkit-exec/compare/v0.5.0...v0.5.1) - 2026-12-24

### Other

- one signal leaves no process behind since bddkit 0.8.3 (bddkit/bddkit-exec#43)
- what an interrupted or killed bddkit leaves behind, and a guard recipe (bddkit/bddkit-exec#40)

## [0.5.0](https://github.com/bddkit/bddkit-exec/compare/v0.4.1...v0.5.0) - 2026-12-20

### Added

- [**breaking**] move to plugin ABI 7 and mark the utility steps (bddkit/bddkit-exec#37)
- *(steps)* declare sets_vars on every step

### Fixed

- *(deps)* update crates with RustSec advisories or yanked versions

### Other

- *(examples)* servers in node, Python and PowerShell that stop cleanly on every OS
- *(readme)* state the minimum host and the failure classes ([#34](https://github.com/bddkit/bddkit-exec/pull/34))
- check dependencies with cargo deny

## [0.4.1](https://github.com/bddkit/bddkit-exec/compare/v0.4.0...v0.4.1) - 2026-11-29

### Added

- mark the negative assertion steps

### Other

- the examples and tests need bddkit 0.6.0 or newer
- test against the released bddkit 0.6.0
- describe the plugin as of bddkit 0.5.0

## [0.4.0](https://github.com/bddkit/bddkit-exec/compare/v0.3.0...v0.4.0) - 2026-11-09

### Added

- [**breaking**] move to plugin ABI 4

### Other

- run the SIGTERM/SIGINT trap example on POSIX only, add a Break-aware Windows one
- point the crate metadata at the bddkit organization
- enforce the code health limits in Clippy and CI
- add CLAUDE.md for coding agents

## [0.3.0](https://github.com/bddkit/bddkit-exec/compare/v0.2.1...v0.3.0) - 2026-10-30

### Added

- [**breaking**] plugin ABI 3 (bddkit/bddkit#173)

### Fixed

- stop a running command at once when the instance is dropped (bddkit/bddkit-exec#1)

## [0.2.1](https://github.com/bddkit/bddkit-exec/compare/v0.2.0...v0.2.1) - 2026-10-16

### Added

- publish bddkit-plugin.json with every release (bddkit/bddkit-exec#7)

## [0.2.0](https://github.com/bddkit/bddkit-exec/compare/v0.1.0...v0.2.0) - 2026-10-13

### Added

- [**breaking**] speak plugin ABI 2 (bddkit/bddkit#90)
