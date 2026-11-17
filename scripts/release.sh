#!/usr/bin/env bash
# release.sh — prepare a plugin release: bump versions, date the changelog, run checks, commit, tag.
#
# Usage: scripts/release.sh X.Y.Z
#
# Before running, list the changes under "## [Unreleased]" in CHANGELOG.md.
# The script does not push: it prints the command to publish the release.
# Pushing the tag triggers .github/workflows/release.yml, which creates the GitHub Release.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root"

die() { echo "error: $*" >&2; exit 1; }

new="${1:-}"
[[ "$new" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || die "usage: scripts/release.sh X.Y.Z (semver, no leading v)"
command -v jq >/dev/null || die "jq is required"

current="$(jq -r .version .claude-plugin/plugin.json)"
[[ "$(jq -r '.plugins[0].version' .claude-plugin/marketplace.json)" == "$current" ]] \
  || die "plugin.json and marketplace.json versions differ — fix them first"

# New version must be strictly greater than the current one.
highest="$(printf '%s\n%s\n' "$current" "$new" | sort -t. -k1,1n -k2,2n -k3,3n | tail -1)"
[[ "$new" != "$current" && "$highest" == "$new" ]] || die "$new is not greater than the current version $current"

[[ -z "$(git status --porcelain)" ]] || die "working tree is not clean — commit or stash first"
git rev-parse -q --verify "refs/tags/v$new" >/dev/null && die "tag v$new already exists"

# The Unreleased section must exist and contain at least one entry.
awk '/^## \[Unreleased\]/{f=1;next} /^## \[/{f=0} f && /^- /{n++} END{exit !n}' CHANGELOG.md \
  || die "CHANGELOG.md has no entries under '## [Unreleased]' — describe the changes first"

echo "Releasing $current → $new"

# 1. Bump both manifests.
for f in .claude-plugin/plugin.json .claude-plugin/marketplace.json; do
  tmp="$(mktemp)"
  if [[ "$f" == *plugin.json ]]; then
    jq --indent 2 --arg v "$new" '.version = $v' "$f" > "$tmp"
  else
    jq --indent 2 --arg v "$new" '.plugins[0].version = $v' "$f" > "$tmp"
  fi
  mv "$tmp" "$f"
done

# 2. Date the changelog: keep an empty Unreleased heading, move its entries under the new version.
today="$(date -u +%Y-%m-%d)"
tmp="$(mktemp)"
awk -v v="$new" -v d="$today" '
  /^## \[Unreleased\]/ && !done { print; print ""; print "## [" v "] — " d; done=1; next }
  { print }
' CHANGELOG.md > "$tmp"
mv "$tmp" CHANGELOG.md

# 3. Checks.
bash tests/run.sh
bash scripts/lint-wiki.sh >/dev/null
if command -v claude >/dev/null 2>&1; then
  claude plugin validate . >/dev/null || die "claude plugin validate failed"
fi

# 4. Commit and tag.
git add .claude-plugin/plugin.json .claude-plugin/marketplace.json CHANGELOG.md
git commit -q -m "Release v$new"
git tag -a "v$new" -m "v$new"

branch="$(git branch --show-current)"
echo
echo "✓ Release v$new committed and tagged."
echo "  Publish it with:  git push origin $branch --follow-tags"
echo "  GitHub Actions will then create the GitHub Release from the changelog."
