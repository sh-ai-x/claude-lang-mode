---
name: english
description: Toggle English-only output mode on or off globally. Patches ~/.claude/CLAUDE.md and updates the statusline indicator (en:on / en:off). Use when the user types /english, /english on, /english off, or asks to switch output language mode.
---

# English Mode Skill

Toggles the global English-only output rule in `~/.claude/CLAUDE.md`.

## Trigger phrases
- `/english on` — enable English-only mode
- `/english off` — disable English-only mode
- `/english` — show current status

## Workflow

Run the toggle script with the appropriate argument:

```bash
bash ~/.claude/scripts/lang-toggle.sh on      # enable
bash ~/.claude/scripts/lang-toggle.sh off     # disable
bash ~/.claude/scripts/lang-toggle.sh status  # check current state
```

The script:
1. Writes `on` or `off` to `~/.claude/.lang-mode`
2. Adds or removes the English-only block in `~/.claude/CLAUDE.md`
3. Prints `en:on` or `en:off` as confirmation

## Response format

After running the script, report back in one line:
- `English mode: on` — if enabled
- `English mode: off` — if disabled
- `English mode: [on|off] (current)` — if checking status

No further explanation needed.
