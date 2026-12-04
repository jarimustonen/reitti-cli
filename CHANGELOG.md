# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project follows [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

<!-- oss-changelog:unreleased-start -->
## [Unreleased]

### Added

### Changed

### Fixed
<!-- oss-changelog:unreleased-end -->

## [1.1.1] - 2026-12-04

### Changed

- Rewrote the bundled `reitti` agent skill so agents work from an understanding of the tool and its data rather than a fixed sequence of steps, and checked its claims against the current CLI.
- Dropped the `homepage` field from the crate metadata; it only repeated the repository URL.
- Release archives and installers are now built with cargo-dist 0.34.0.

## [1.1.0] - 2026-09-23

### Added

- Added bounded `reitti stop show <STOP_ID>` details, including the fare zone, nullable parent station, and a Reittiopas URL for human follow-up.
- Added the same Reittiopas URL to stop-search results and departure-board stop objects.

### Changed

- Running `reitti` without arguments now prints readable help to standard output and exits successfully.

### Fixed

- Missing Digitransit credentials now point to the bundled configuration guidance.

## [1.0.0] - 2026-09-08

First stable release.

### Added

- Installation through crates.io (`cargo install --locked reitti-cli`) and the project Homebrew tap.

- Place discovery and conservative free-text resolution for ambiguous journey endpoints.
- Named and nearby stop search for the HSL Journey Planner service area.
- Ranked departure-time and arrival-deadline journey alternatives with transit modes, walking and transfer facts, realtime evidence, accessibility uncertainty, alerts, navigation steps, and optional bounded GeoJSON geometry.
- Bounded departure boards and active service-alert queries with explicit scheduled, updated, cancelled, and unknown evidence.
- Schema-versioned JSON output, deterministic text output, structured errors and warnings, machine-readable command help, bundled JSON schemas, build provenance, and correlated request IDs.
- Secure layered configuration, stdin subscription-key setup, redacted inspection, atomic selective updates, and offline or bounded online diagnostics.
- A version-matched Agent Skill with no-clobber installation for Claude Code, Pi, and Codex.
- Cargo-dist release automation for macOS arm64 and static musl Linux arm64/x86_64 archives, a shell installer, checksums, source archives, exact build identity, and dynamic private-path remapping.

### Changed

- Ordinary GitHub push and pull-request CI is intentionally absent; required validation and secret scanning run locally, while the tag-triggered cargo-dist release workflow remains.

### Fixed

- Verbose invocation events and command results now share one request ID, allowing direct log-to-result correlation.

[Unreleased]: https://github.com/jarimustonen/reitti-cli/compare/v1.1.0...HEAD
[1.1.0]: https://github.com/jarimustonen/reitti-cli/compare/v1.0.0...v1.1.0
[1.0.0]: https://github.com/jarimustonen/reitti-cli/releases/tag/v1.0.0
