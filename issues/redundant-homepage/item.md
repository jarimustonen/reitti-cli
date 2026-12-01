---
created: 2026-12-01
updated: 2026-12-01
type: chore
status: done
priority: normal
lane: unlaned
closed: 2026-12-01
---

# Cargo warns redundant_homepage on every build

## Problem

Cargo 1.100 warns `redundant_homepage` on every build of every crate in this workspace: the workspace sets
`homepage` to the same URL as `repository`, and the member crates inherit it. The warning is noise in every gate
and release log.

## Done when

- `homepage` is removed where it only repeats `repository` (workspace and member manifests), and no build warns
  `redundant_homepage`.
- Nothing that reads `homepage` regresses: the cargo-dist plan / Homebrew formula still carries a homepage URL
  (cargo-dist falls back to `repository`; verify), `dist generate --check` passes where the repo uses it, and
  `shipshape audit` does not lose a readiness point.
- Green gate passes.

## Implementation Notes

Removed `homepage` from `[workspace.package]` and the `homepage.workspace = true` line from both member crates.
`cargo build --workspace` no longer warns `redundant_homepage`.

Checked before and after:

- Locally rendered Homebrew formula (`dist build --artifacts=global`): byte-identical, still
  `homepage "https://github.com/jarimustonen/reitti-cli"`, because cargo-dist falls back to `repository`.
- `dist plan --output-format=json`: identical; the plan carries no homepage field.
- `dist generate --check`: passes. cargo-dist 0.34 now prints a non-fatal
  `WARN The Homebrew publish job is enabled but no homepage was specified` on `plan`/`generate`; the formula output
  shows the fallback works, so the warning is cosmetic and appears only in dist runs, not in every build.
- `shipshape audit --json`: identical result, no lost points.
- crates.io: the page shows the repository link, which is the same URL the homepage link pointed to.
- No test pins manifest homepage metadata.
