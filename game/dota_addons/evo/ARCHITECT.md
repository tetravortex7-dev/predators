# ARCHITECT.md — Evo Project Map

Read this before grepping/searching to jump straight to target files. Root: `game/dota_addons/evo/` (Panorama XML/CSS live in `content/dota_addons/evo/panorama/`). For full gameplay rules, numbers, and mechanics, see `GAME_DESIGN.md` (and `morph_data/*.md` for per-hero kits).

## Entry & Core (`src/vscripts/`)
- `addon_game_mode.ts` — Sync precache (T0, bosses, deduped `.vmdl`/`.vpcf`), `Activate()`.
- `GameMode.ts` — Init-only bootstrap wiring all managers, filters, and hooks.
- `core/EventBus.ts` — Typed internal pub/sub across systems.
- `core/LazyPrecacheManager.ts` — Async per-hero/econ precaching with `playerId`.
- `core/LevelingManager.ts` — XP curve, level-up hooks, tier rebirth reset.
- `dev/DevCheats.ts` — `-evo_*` chat commands (strictly `IsInToolsMode()`-only, never active in prod).
- `main/duel_trigger.ts` — Map trigger bindings for duel arena.

## Systems (`src/vscripts/systems/`)
- `EvolutionManager.ts` + `evolution/` (`evolution_hero_kit.ts`, `evolution_mutations.ts`, `evolution_types.ts`) — Morph pipeline, T1–T4 body draft, stat application, mutation draft.
- `DamageFilterManager.ts` + `damage/damage_mitigation.ts` — Central damage filter (`rawHook` → hero rules → `postRuleHook`) & resistance math.
- `PhaseManager.ts` — Match phases (Peace / Hunt / Duel), timers, world pause.
- `DuelManager.ts` + `duel/` (`duel_arena.ts`, `duel_boss.ts`, `duel_types.ts`) — 1v1/team arena duels & duel boss.
- `BossManager.ts` + `boss/` (`boss_abilities.ts`, `boss_combat.ts`, `boss_progression.ts`, `boss_types.ts`) — World bosses & scaling.
- `ItemSystemManager.ts` — Custom shop, item upgrades, combat hooks.
- `SpellShopManager.ts` — Extra spell shop & pools.
- `TalentTreeManager.ts` — Custom talent tree state & bonuses.
- `NeutralCampsManager.ts` — Neutral camp spawning & scaling.
- `FountainManager.ts`, `RuneManager.ts`, `PassiveGoldManager.ts`, `MatchScoreManager.ts`, `DetectionSlotManager.ts`, `GemFortificationManager.ts`, `OrderFilterManager.ts`, `SharedTeamIntel.ts`.

## Gameplay Modules & Patterns
- **Abilities:** `src/vscripts/abilities/<hero>/` (`bosses`, `bristle`, `common`, `morph`, `nyx`, `slardar`, `slark`, `spectre`, `veno`, `wisp`).
- **Mutations (18):** `src/vscripts/modifiers/mutations/mutation_group1_body.ts` .. `mutation_group5_macro.ts`, `mutation_damage_hooks.ts`, linked in `src/vscripts/modifiers/modifier_evo_mutation_runtime.ts`.
- **Core modifiers:** `src/vscripts/modifiers/` (`modifier_evo_*.ts`, `neutrals/`).
- **Custom items:** `src/vscripts/items/` (`boss/`, `consumables/`, `t1_t2/`, `t2/`, `t3/`, `t4/`, `t4_t5/`).
- **Helpers (`src/vscripts/lib/`):** `dota_ts_adapter.ts`, `HeroAppearance.ts`, `hero_state_transfer.ts`, `fountain_combat_guard.ts`, `unit_helpers.ts`.

## Data & Configs (`src/vscripts/data/` & `data/`)
- `src/vscripts/data/game_constants.ts` — Global tuning, `DEV_START_BODY_ID`, `DEV_XP_MULTIPLIER`, timers.
- `src/vscripts/data/mutations_catalog.ts` — 18 mutation definitions & weights.
- `src/vscripts/data/damage_rules.ts` + `damage/dmgFilter<Hero>.ts` — Vanilla/custom ability damage scaling rules.
- `src/vscripts/data/bodies_catalog.ts` *(auto-generated)*, `bosses_catalog.ts`, `neutral_creeps_catalog.ts` *(auto-generated)*, `item_recipe_graph.ts`, `spell_pools.ts`, `start_body_override.ts`.
- **Editable JSON sources (NEVER edit generated outputs):**
  - `data/branches/<hero>.json` — Hero T0–T4 branches, kits, models (`_template.json` for schema).
  - `data/localization/*.json` — RU/EN tooltips (`hero_*.json`, `mutations.json`, `items*.json`, `bosses.json`, `neutrals.json`, `talents.json`, `ui.json`).
  - `data/neutral_creeps.json` — Neutral camp & creep definitions.

## Panorama UI (`src/panorama/scripts/custom_game/`)
- `hud_bootstrap.ts` — Entry loader. `src/panorama/types/net_tables.d.ts` — Shared NetTable types.
- `evo_evolution_draft.ts` — Body & mutation draft modal.
- `evo_innate_tooltip.ts` — `INNATE_ICON_MAP` custom innate hover icon (`Image` + `evo_innate_icons.css` `.vtex_c` preload).
- `evo_aghs_tooltip.ts`, `evo_boss_killfeed.ts`, `evo_detection_slot.ts`, `evo_duel_overlay.ts`, `evo_fountain_teleport.ts`, `evo_gem_modal.ts`, `evo_score_hud.ts`, `evo_spell_shop.ts`, `evo_talent_tree.ts`, `evo_top_bar.ts`.

## KV, Assets & Build Pipelines
- **KV (`scripts/npc/`):** `npc_abilities_custom.txt`, `npc_abilities_override.txt`, `npc_items_custom.txt`, `npc_heroes_custom.txt`, `npc_units_custom.txt`, `neutral_camps.txt`, `neutral_items.txt`.
- **Icons & Reference:** `resource/flash3/images/spellicons/` (`128x128`), `reference/INDEX.md` (Dota 2 VPK/KV/VFX/sound DBs).
- **Generators (`tools/`):**
  - `generate_branches.py` (`npm run generate:branches`): `data/branches/*.json` + T1–T4 stat templates → `bodies_catalog.ts` & `src/vscripts/data/branches/`.
  - `generate_localization.py` (`npm run generate:loc`): `data/localization/*.json` → `resource/addon_*.txt`.
  - `generate_neutrals.py` (`npm run generate:neutrals`): `data/neutral_creeps.json` → `neutral_creeps_catalog.ts` & `npc_units_custom.txt`.
  - `extract_vpcf.py` — Inspect vanilla `.vpcf` control points.
- **Build:** `npm.cmd run build` (runs all 3 generators + `build:vscripts` + `build:panorama`).
