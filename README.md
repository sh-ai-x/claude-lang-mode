# claude-lang-mode

Global English-only output toggle for Claude Code. Switch between English and native language output with `/english on` / `/english off`. Status shows live in the Claude Code statusline as `en:on` or `en:off`.

## How it works

- State stored in `~/.claude/.lang-mode`
- English rule block added to / removed from `~/.claude/CLAUDE.md`
- Statusline patched to read the state file and display `en:on` or `en:off`

## Install

```bash
git clone https://github.com/sh-ai-x/claude-lang-mode
cd claude-lang-mode
bash scripts/install.sh
```

## Usage

Inside Claude Code:

```
/english on    — enable English-only output
/english off   — disable, back to native language
/english       — check current status
```

Or directly from the shell:

```bash
bash ~/.claude/scripts/lang-toggle.sh on
bash ~/.claude/scripts/lang-toggle.sh off
bash ~/.claude/scripts/lang-toggle.sh status
```

## Statusline

The install script patches `~/.claude/statusline-command.sh` to prepend `en:on` or `en:off` to the status bar. No manual edits needed.

## Uninstall

```bash
bash ~/.claude/scripts/lang-toggle.sh off   # remove CLAUDE.md block
rm ~/.claude/scripts/lang-toggle.sh
rm ~/.claude/.lang-mode
rm -rf ~/.claude/skills/english
```

Then remove the `lang_mode` lines from `~/.claude/statusline-command.sh` manually.
