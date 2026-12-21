#!/usr/bin/env bash
# Regenerates the line-number index at the top of skills/json-schema/references/element-types.md,
# so a skill can read one element's section with offset/limit instead of loading the whole file.
# Usage: scripts/element-types-index.sh   (run after editing element-types.md; idempotent)
set -euo pipefail
f="$(cd "$(dirname "$0")/.." && pwd)/skills/json-schema/references/element-types.md"
begin='<!-- INDEX:BEGIN -->'; end='<!-- INDEX:END -->'
raw="$(awk -v b="$begin" -v e="$end" '$0==b{s=1;next} $0==e{s=0;next} !s' "$f")"
first=$(printf '%s\n' "$raw" | grep -n '^---$' | head -1 | cut -d: -f1)
head_part="$(printf '%s\n' "$raw" | head -n "$first")"
rest="$(printf '%s\n' "$raw" | tail -n +"$((first + 1))" | sed '/./,$!d')"
body="$(printf '%s\n\n%s\n' "$head_part" "$rest")"   # document without the index, one blank after the rule

make() { # $1 = number of lines inserted before the document continues
  printf '%s\n' "$begin" "> Index (line numbers of this file) — read a section with \`offset\`/\`limit\` instead of the whole file." "" "| Section | Line |" "|---|---|"
  printf '%s\n' "$body" | awk -v sh="$1" -v first="$first" 'NR>first && /^#{2,3} /{ t=$0; sub(/^#+ /,"",t); gsub(/\|/,"\\|",t); printf "| %s | %d |\n", t, NR+sh }'
  printf '%s\n' "$end"
}
n=$(make 0 | wc -l | tr -d ' ')
idx="$(make $((n + 1)))"
{ printf '%s\n' "$head_part"; printf '\n%s\n' "$idx"; printf '%s\n' "$rest" | sed '1s/^/\n/'; } > "$f.tmp"
mv "$f.tmp" "$f"
echo "index updated: $((n - 6)) entries"
