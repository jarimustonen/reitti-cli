#!/bin/sh
# Copy the workspace version into the bundled skill's cli_version.
# build.rs refuses to compile when the two differ, so the release bump
# (shipshape's bump_hook in OSS-RELEASE.md) runs this after setting the version.
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
version=$(awk '
  /^\[workspace\.package\]/ { in_pkg = 1; next }
  /^\[/ { in_pkg = 0 }
  in_pkg && $1 == "version" { gsub(/"/, "", $3); print $3; exit }
' "$root/Cargo.toml")
[ -n "$version" ] || { echo "sync-skill-version: no [workspace.package] version in Cargo.toml" >&2; exit 1; }
skill="$root/crates/reitti-cli/skills/reitti/SKILL.md"
grep -q '^cli_version: "' "$skill" || { echo "sync-skill-version: no cli_version line in $skill" >&2; exit 1; }
tmp="$skill.tmp.$$"
sed "s/^cli_version: \".*\"\$/cli_version: \"$version\"/" "$skill" > "$tmp"
mv "$tmp" "$skill"
grep -q "^cli_version: \"$version\"\$" "$skill"
