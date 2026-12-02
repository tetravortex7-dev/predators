---
name: evo-release-notes
description: Generates an ultra-short 1–2 sentence production/Workshop changelog from recent git commits whenever the user says "релиз" or "release", bumps the vX.Y.Z version, and logs the release with date in releases.md.
---

# Evo Release Notes

Activate whenever the user says **"релиз"** or **"release"**.

## Versioning Rules (`vX.Y.Z`)
- Read the latest version from the top entry of `releases.md` (starting from `v0.1.3`).
- **Small / minor release** (fixes, tweaks, small additions): bump the last number (`v0.1.3` → `v0.1.4`).
- **Big / major feature release** (new hero/branch, major system rework, big content drop): bump the middle number and reset the last to `0` (`v0.1.3` → `v0.2.0`).
- **First number (`X`)**: NEVER touch without explicit user permission.

## Procedure
1. Read `releases.md` to get the latest version and last recorded release commit hash.
2. Inspect commits since that hash:
   ```powershell
   git log <last_hash>..HEAD --oneline
   ```
   (Fallback: `git log -n 10 --oneline`.)
3. Determine the next `vX.Y.Z` version using the rules above.
4. Distill ONLY player-visible changes into **1–2 short, punchy sentences** in English (for Steam Workshop / prod push). No bullet lists, no technical/internal jargon (no file paths, refactors, TSTL, KV, `evo-verify`, or `AGENTS.md`), no AI-slop hype words.
5. Prepend the new release entry to `releases.md` right under `# Releases` using the current date (`YYYY-MM-DD`) and current `HEAD` short hash:
   ```markdown
   - **vX.Y.Z** — YYYY-MM-DD (`<short_hash>`): <1–2 sentence changelog>
   ```
6. Output ONLY the ready-to-paste release text in a plain code block for 1-click copy (e.g., `v0.1.4 — ...`). Do NOT push unless explicitly asked.
