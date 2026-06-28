#!/bin/bash
# lang-toggle.sh [on|off|status]
# Toggles English-only output mode in ~/.claude/CLAUDE.md

STATE_FILE="$HOME/.claude/.lang-mode"
CLAUDE_MD="$HOME/.claude/CLAUDE.md"
MARKER_START="<!-- LANG-MODE:START -->"
MARKER_END="<!-- LANG-MODE:END -->"
BLOCK=$(cat <<'BLOCK'
<!-- LANG-MODE:START -->
## Output Language
Always write all text output in English. No Korean, no mixed language.
<!-- LANG-MODE:END -->
BLOCK
)

current() {
  cat "$STATE_FILE" 2>/dev/null || echo "off"
}

enable() {
  if ! grep -qF "$MARKER_START" "$CLAUDE_MD" 2>/dev/null; then
    printf '\n%s\n' "$BLOCK" >> "$CLAUDE_MD"
  fi
  echo "on" > "$STATE_FILE"
  echo "en:on"
}

disable() {
  if grep -qF "$MARKER_START" "$CLAUDE_MD" 2>/dev/null; then
    perl -i -0pe "s/\n?<!-- LANG-MODE:START -->.*?<!-- LANG-MODE:END -->\n?//s" "$CLAUDE_MD"
  fi
  echo "off" > "$STATE_FILE"
  echo "en:off"
}

case "${1:-status}" in
  on)     enable ;;
  off)    disable ;;
  status) echo "en:$(current)" ;;
  toggle)
    if [ "$(current)" = "on" ]; then disable; else enable; fi
    ;;
  *)
    echo "Usage: lang-toggle.sh [on|off|toggle|status]" >&2
    exit 1
    ;;
esac
