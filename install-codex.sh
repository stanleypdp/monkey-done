#!/bin/sh
# monkey-done for Codex CLI: registers a Stop hook in ~/.codex/hooks.json
# Usage: curl -fsSL https://raw.githubusercontent.com/stanleypdp/monkey-done/main/install-codex.sh | sh
#        sh install-codex.sh --uninstall
set -e
RAW="https://raw.githubusercontent.com/stanleypdp/monkey-done/main"
CODEX_DIR="${CODEX_HOME:-$HOME/.codex}"
DEST="$CODEX_DIR/monkey-done"
HOOKS="$CODEX_DIR/hooks.json"

PY=""
for c in python3 python; do command -v "$c" >/dev/null 2>&1 && PY="$c" && break; done
if [ -z "$PY" ]; then
  echo "monkey-done: python3 is needed to edit $HOOKS safely. Install it, or add the hook by hand (see README)." >&2
  exit 1
fi

if [ "$1" = "--uninstall" ]; then
  [ -f "$HOOKS" ] && "$PY" - "$HOOKS" <<'PYEOF'
import json, sys
p = sys.argv[1]
d = json.load(open(p))
stop = d.get("hooks", {}).get("Stop", [])
d["hooks"]["Stop"] = [g for g in stop if "monkey-done" not in json.dumps(g)]
if not d["hooks"]["Stop"]:
    del d["hooks"]["Stop"]
json.dump(d, open(p, "w"), indent=2)
PYEOF
  rm -rf "$DEST"
  echo "monkey-done removed from Codex."
  exit 0
fi

mkdir -p "$DEST/scripts" "$DEST/assets"
SRC="$(cd "$(dirname "$0")" 2>/dev/null && pwd || true)"
if [ -n "$SRC" ] && [ -f "$SRC/assets/monkey.json" ]; then
  cp "$SRC/scripts/monkey.sh" "$DEST/scripts/monkey.sh"
  cp "$SRC/assets/monkey.json" "$SRC/assets/monkey.txt" "$DEST/assets/"
else
  curl -fsSL "$RAW/scripts/monkey.sh" -o "$DEST/scripts/monkey.sh"
  curl -fsSL "$RAW/assets/monkey.json" -o "$DEST/assets/monkey.json"
  curl -fsSL "$RAW/assets/monkey.txt" -o "$DEST/assets/monkey.txt"
fi
chmod +x "$DEST/scripts/monkey.sh"

"$PY" - "$HOOKS" "$DEST/scripts/monkey.sh" <<'PYEOF'
import json, os, sys
p, script = sys.argv[1], sys.argv[2]
d = json.load(open(p)) if os.path.exists(p) and os.path.getsize(p) else {}
stop = d.setdefault("hooks", {}).setdefault("Stop", [])
stop[:] = [g for g in stop if "monkey-done" not in json.dumps(g)]
stop.append({"hooks": [{"type": "command", "command": 'sh "%s"' % script, "timeout": 5}]})
json.dump(d, open(p, "w"), indent=2)
PYEOF

echo "monkey-done installed for Codex ($HOOKS)."
echo "Next: start codex, run /hooks once and trust the monkey-done hook."
