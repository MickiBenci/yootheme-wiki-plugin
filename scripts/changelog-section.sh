#!/usr/bin/env bash
# changelog-section.sh X.Y.Z — print the CHANGELOG.md entries of one version (used for release notes).
set -euo pipefail
v="${1:?usage: changelog-section.sh X.Y.Z}"
file="$(cd "$(dirname "$0")/.." && pwd)/CHANGELOG.md"
awk -v v="$v" '
  index($0, "## [" v "]") == 1 { f=1; next }
  /^## \[/ && f { exit }
  f { print }
' "$file" | sed -e '/./,$!d'
