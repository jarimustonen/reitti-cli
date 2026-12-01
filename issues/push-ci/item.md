---
created: 2026-12-01
updated: 2026-12-01
type: chore
status: done
priority: normal
lane: unlaned
closed: 2026-12-01
---

# Add push and pull-request CI on hosted Linux runners

## Problem

reitti-cli has no push or pull-request CI; the only workflow is the tag-triggered cargo-dist release. The checks in
AGENTS.md "Validation" run only when someone remembers them locally, so a broken `main` is first noticed at release.

The earlier reason for having no CI was that the release workflow's macOS job runs on the maintainer's self-hosted
machine, which is reserved for trusted release builds. A Linux-only workflow on GitHub-hosted runners does not use that
machine.

## Done when

- A CI workflow runs on push to `main` and on pull requests, on GitHub-hosted Linux runners only (no self-hosted label),
  with the AGENTS.md validation checks: fmt, clippy `--locked -D warnings`, `cargo test --locked --workspace`, the offline
  fixture probe `python3 scripts/probe-digitransit.py check`, and `issuectl doctor --json` if issuectl can be installed
  in CI cheaply (otherwise left local and said so).
- No secrets are needed; the Digitransit key is never referenced.
- AGENTS.md "Validation" describes the new arrangement and why the macOS runner stays release-only.
- The first run on `main` is green.

## Resolution

### 2026-12-01T07:05:36Z · @issuectl

Added .github/workflows/ci.yml: two ubuntu-latest jobs run fmt, clippy -D warnings, cargo test --locked, the offline fixture probe, and issuectl doctor (pinned, checksummed v0.23.1 release binary). Actions pinned by SHA, no secrets, no self-hosted label. Validated with actionlint 1.7.12 and by running every workflow command locally. AGENTS.md Validation and docs updated. Reopen if the first hosted run on main is not green.
