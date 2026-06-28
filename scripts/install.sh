#!/bin/bash
# install.sh — installs claude-lang-mode globally into ~/.claude/

set -e

REPO_DIR="$(cd "$(dirname "$0")/.." && pwd)"
CLAUDE_DIR="$HOME/.claude"
SKILLS_DIR="$CLAUDE_DIR/skills"

echo "Installing claude-lang-mode..."

# 1. Copy toggle script
mkdir -p "$CLAUDE_DIR/scripts"
cp "$REPO_DIR/scripts/lang-toggle.sh" "$CLAUDE_DIR/scripts/lang-toggle.sh"
chmod +x "$CLAUDE_DIR/scripts/lang-toggle.sh"
echo "  ✓ lang-toggle.sh → $CLAUDE_DIR/scripts/"

# 2. Copy skill
mkdir -p "$SKILLS_DIR/english"
cp "$REPO_DIR/skill/SKILL.md" "$SKILLS_DIR/english/SKILL.md"
echo "  ✓ SKILL.md → $SKILLS_DIR/english/"

# 3. Patch statusline-command.sh if present
STATUSLINE="$CLAUDE_DIR/statusline-command.sh"
if [ -f "$STATUSLINE" ] && ! grep -q "lang-mode" "$STATUSLINE"; then
  # Insert lang_mode variable + color logic before the final echo
  perl -i -pe '
    if (/^input=\$\(cat\)/) {
      $_ .= "\nlang_mode=\$(cat \"\$HOME/.claude/.lang-mode\" 2>/dev/null || echo \"off\")\n";
    }
  ' "$STATUSLINE"
  perl -i -pe '
    if (/^# Single line:/) {
      $_ = "# Lang mode indicator: green=on, red=off\n"
         . "if [ \"\$lang_mode\" = \"on\" ]; then\n"
         . "  lang_color=\"\$green\"\n"
         . "else\n"
         . "  lang_color=\"\$red\"\n"
         . "fi\n\n"
         . $_;
    }
  ' "$STATUSLINE"
  # Append en:on/off in color at end of echo line
  perl -i -pe '
    if (/^echo -e /) {
      s/("\s*)$/ | \${lang_color}en:\${lang_mode}\${reset}"/;
    }
  ' "$STATUSLINE"
  echo "  ✓ statusline-command.sh patched"
else
  echo "  ~ statusline-command.sh already patched or not found"
fi

echo ""
echo "Done. Use /english on|off inside Claude Code to toggle."
echo "Statusline will show en:on or en:off."
