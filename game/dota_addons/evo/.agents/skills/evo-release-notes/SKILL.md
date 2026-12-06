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
1. Read `releases.md` to get the latest version and last recorded release commit hash.
2. Inspect pending changes (`git status -s`, `git diff --stat`) and any unpushed/unreleased commits since `<last_hash>` (`git log <last_hash>..HEAD --oneline`).
3. Determine the next `vX.Y.Z` version using the rules above.
4. Distill ONLY player-visible changes into **one ultra-brief, generalized sentence** (~5–15 words, e.g., `New boss (Shadow Fiend), boss talents, and build improvements.`) in English. No granular numbers/mechanics breakdown, no bullet lists, no technical/internal jargon (no file paths, refactors, TSTL, KV, `evo-verify`, or `AGENTS.md`), no AI-slop hype words.
5. Prepend the new release entry to `releases.md` right under `# Releases` using the current date (`YYYY-MM-DD`):
   ```markdown
   - **vX.Y.Z** — YYYY-MM-DD: <1–2 sentence changelog>
   ```
6. Stage all changes (`git add -A`), commit with a clean message referencing `vX.Y.Z`, and `git push` to `master`.
7. Output the commit hash + the ready-to-paste release text in a plain code block for 1-click copy:
   ```text
   vX.Y.Z — <1–2 sentence changelog>
   ```
