#!/usr/bin/env bash
set -euo pipefail
remove_block() {
  local target="$1"
  [[ -f "$target" ]] || return 0
  python3 - "$target" <<'PY'
import pathlib, re, sys
p = pathlib.Path(sys.argv[1])
s = p.read_text(encoding="utf-8")
s = re.sub(r"\n?<!-- BEGIN INTENT-TRANSLATOR MANAGED BLOCK -->.*?<!-- END INTENT-TRANSLATOR MANAGED BLOCK -->\n?", "", s, flags=re.S).strip()
if s:
    p.write_text(s + "\n", encoding="utf-8")
else:
    p.unlink()
print(f"Processed: {p}")
PY
}
remove_block "$HOME/.codex/AGENTS.md"
remove_block "$HOME/.claude/CLAUDE.md"
