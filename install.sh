#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
install_block() {
  local target="$1" source="$2"
  mkdir -p "$(dirname "$target")"
  local body block
  body="$(cat "$source")"
  block="$(printf '%s\n%s\n%s' '<!-- BEGIN INTENT-TRANSLATOR MANAGED BLOCK -->' "$body" '<!-- END INTENT-TRANSLATOR MANAGED BLOCK -->')"
  python3 - "$target" "$block" <<'PY'
import pathlib, re, sys
target = pathlib.Path(sys.argv[1])
block = sys.argv[2]
old = target.read_text(encoding="utf-8") if target.exists() else ""
pattern = r"(?s)<!-- BEGIN INTENT-TRANSLATOR MANAGED BLOCK -->.*?<!-- END INTENT-TRANSLATOR MANAGED BLOCK -->"
if re.search(pattern, old):
    new = re.sub(pattern, lambda _: block, old)
else:
    new = old.rstrip() + ("\n\n" if old.strip() else "") + block + "\n"
target.write_text(new, encoding="utf-8")
PY
  echo "Installed: $target"
}
install_block "$HOME/.codex/AGENTS.md" "$ROOT/instructions/codex.md"
install_block "$HOME/.claude/CLAUDE.md" "$ROOT/instructions/claude-code.md"
echo "Restart Codex and Claude Code sessions."
