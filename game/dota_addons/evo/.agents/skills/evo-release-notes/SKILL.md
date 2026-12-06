---
name: evo-release-notes
description: Unified push + release flow. Whenever the user says "пуш", "пушик", "push", "релиз", or "release", bumps the vX.Y.Z version, prepends the 1–2 sentence player-facing changelog to releases.md, commits and pushes all changes, and outputs the copy-paste Workshop changelog.
---

# Evo Push & Release

Activate whenever the user says **"пуш"**, **"пушик"**, **"push"**, **"релиз"**, or **"release"**.

## Versioning Rules (`vX.Y.Z`)
- Read the latest version from the top entry of `releases.md`.
- **Small / minor release** (fixes, tweaks, small additions): bump the last number (`v0.1.3` → `v0.1.4`).
- **Big / major feature release** (new hero/branch, major system rework, big content drop): bump the middle number and reset the last to `0` (`v0.1.3` → `v0.2.0`).
- **First number (`X`)**: NEVER touch without explicit user permission.

## Procedure
1. **Reset dev start hero to Wisp:** Check `DEV_START_BODY_ID` in `src/vscripts/data/game_constants.ts`. If it is not `""`, reset it to `""` and run `npm.cmd run build:vscripts` so live/pushed builds ALWAYS start as Wisp.
2. Read `releases.md` to get the latest version and last recorded release commit hash.
3. Inspect pending changes (`git status -s`, `git diff --stat`) and any unpushed/unreleased commits since `<last_hash>` (`git log <last_hash>..HEAD --oneline`).
4. Determine the next `vX.Y.Z` version using the rules above.
5. Distill ONLY player-visible changes into **one ultra-brief, generalized sentence** (~5–15 words, e.g., `New boss (Shadow Fiend), boss talents, and build improvements.`) in English. No granular numbers/mechanics breakdown, no bullet lists, no technical/internal jargon (no file paths, refactors, TSTL, KV, `evo-verify`, or `AGENTS.md`), no AI-slop hype words.
6. Prepend the new release entry to `releases.md` right under `# Releases` using the current date (`YYYY-MM-DD`):
   ```markdown
   - **vX.Y.Z** — YYYY-MM-DD: <1–2 sentence changelog>
   ```
7. Stage all changes (`git add -A`), commit with a clean message referencing `vX.Y.Z`, and `git push` to `master`.
8. Output the commit hash + the ready-to-paste release text in a plain code block for 1-click copy:
   ```text
   vX.Y.Z — <1–2 sentence changelog>
   ```
