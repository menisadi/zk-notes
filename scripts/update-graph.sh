#!/usr/bin/env bash
# Regenerate the Mermaid note graph in README.md from `zk graph`.
set -euo pipefail

cd "$(dirname "$0")/.."
readme="README.md"
start="<!-- zk-graph:start -->"
end="<!-- zk-graph:end -->"

block="$(zk graph --format json -q --exclude README.md | jq -r '
  def id: gsub("\\.md$"; "") | gsub("[^A-Za-z0-9_]"; "_");
  def esc: gsub("\""; "#quot;");
  "```mermaid",
  "graph LR",
  (.notes[] | "  \(.path | id)[\"\(.title | esc)\"]"),
  (.links[] | select(.targetPath != null)
            | "  \(.sourcePath | id) --> \(.targetPath | id)"),
  "```"
')"

[[ -f "$readme" ]] || printf '# Notes\n' > "$readme"
if ! grep -qF "$start" "$readme"; then
  printf '\n## Notes graph\n\n%s\n%s\n' "$start" "$end" >> "$readme"
fi

tmp="$(mktemp)"
BLOCK="$block" awk -v s="$start" -v e="$end" '
  $0 == s { print; print ENVIRON["BLOCK"]; skip = 1; next }
  $0 == e { skip = 0 }
  !skip
' "$readme" > "$tmp"
mv "$tmp" "$readme"
echo "Updated $readme"
