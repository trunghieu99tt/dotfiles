#!/bin/sh

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
NODE_BIN="$(command -v node 2>/dev/null)"
if [ -z "$NODE_BIN" ] && [ -x /opt/homebrew/bin/node ]; then
  NODE_BIN=/opt/homebrew/bin/node
fi

if [ -z "$NODE_BIN" ]; then
  sketchybar --set "${NAME:-codex_usage}" label="quota unavailable" icon.color=0xFF8087a2
  exit 0
fi

exec "$NODE_BIN" "$SCRIPT_DIR/codex_usage.js"
