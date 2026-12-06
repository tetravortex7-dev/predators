---
name: evo-verify
description: Runs all Evo static verifiers (zero comments, modifier RU/EN localization, 700-line file size limit, Valve tooltip HTML/KV check) and cleans build/log output artifacts in a single command. Run after any code, KV, or localization edits.
---

# Evo Verify (All-in-One Static Checks & Log Cleanup)

Run from `game/dota_addons/evo` root after edits or builds:

```powershell
python .agents/skills/evo-verify/scripts/verify_all.py
```

Flags:
- Default (no flags): runs `verify_zero_comments`, `verify_modifier_loc`, `verify_file_size`, `valve-tooltip-format --check`, and `clean_build_output --clean-only`.
- `--build`: runs `npm.cmd run build` quietly first, then executes all verifiers and log cleanup.
- `--skip-tooltips`: skips `valve-tooltip-format --check` when only TS/Panorama changed.

Pair with `dota_send_console_command("clear")` if Dota 2 VConsole is open.
