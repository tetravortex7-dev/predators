import { EvoGameMode } from "./GameMode";
import { EVO_BODIES_CATALOG } from "./data/bodies_catalog";
import { EVO_BOSSES_CATALOG } from "./data/bosses_catalog";
import { EVO_STATIC_BOSSES_CATALOG } from "./data/static_bosses_catalog";
import { EVO_NEUTRAL_CREEP_MODELS } from "./data/neutral_creeps_catalog";
import { getInitialStartBody } from "./data/start_body_override";
import { HeroAppearancePreset } from "./lib/HeroAppearance";

declare global {
    interface CDOTAGameRules {
        EvoAddon?: EvoGameMode;
    }
}

const CHA_ITEM_LIBS: readonly string[] = [
    "lib/timers",
    "lib/players",
    "lib/server",
    "lib/abilities",
    "lib/unit_status",
    "lib/modifiers",
];

function loadChaItemLibs(): void {
    const runtimeRequire = (_G as unknown as { require: (this: void, path: string) => void }).require;
    for (const libPath of CHA_ITEM_LIBS) {
        runtimeRequire(libPath);
    }
}

function precacheUniqueModel(
    modelPath: string | undefined,
    seenModels: Set<string>,
    context: CScriptPrecacheContext
): void {
    if (!modelPath || modelPath.length === 0 || seenModels.has(modelPath)) return;
    seenModels.add(modelPath);
    PrecacheModel(modelPath, context);
}

function precacheUniquePreset(
    preset: HeroAppearancePreset | undefined,
    seenModels: Set<string>,
    seenParticles: Set<string>,
    context: CScriptPrecacheContext
): void {
    if (!preset) return;
    precacheUniqueModel(preset.model, seenModels, context);
    if (!preset.wearables) return;
    for (const spec of preset.wearables) {
        precacheUniqueModel(spec.model, seenModels, context);
        if (!spec.particles) continue;
        for (const vpcf of spec.particles) {
            if (!vpcf || vpcf.length === 0 || seenParticles.has(vpcf)) continue;
            seenParticles.add(vpcf);
            PrecacheResource("particle", vpcf, context);
        }
    }
}

function Precache(this: void, context: CScriptPrecacheContext): void {
    const seenModels = new Set<string>();
    const seenParticles = new Set<string>();

    const stealVpcf = "particles/generic_gameplay/generic_lifesteal.vpcf";
    seenParticles.add(stealVpcf);
    PrecacheResource("particle", stealVpcf, context);

    const lionImpaleVpcf = "particles/units/heroes/hero_lion/lion_spell_impale.vpcf";
    seenParticles.add(lionImpaleVpcf);
    PrecacheResource("particle", lionImpaleVpcf, context);
    PrecacheResource("soundfile", "soundevents/game_sounds_heroes/game_sounds_lion.vsndevts", context);
    PrecacheResource("soundfile", "soundevents/voscripts/game_sounds_vo_announcer_killing_spree.vsndevts", context);

    const extraModels = [
        "models/heroes/venomancer/venomancer_ward.vmdl",
    ];
    for (const modelPath of extraModels) {
        precacheUniqueModel(modelPath, seenModels, context);
    }

    const extraParticles = [
        "particles/base_attacks/ranged_goodguy.vpcf",
        "particles/generic_gameplay/dropped_item.vpcf",
        "particles/generic_gameplay/generic_stunned.vpcf",
        "particles/items_fx/battlefury_cleave.vpcf",
        "particles/items_fx/black_king_bar_avatar.vpcf",
        "particles/items_fx/blademail.vpcf",
        "particles/items_fx/blink_dagger_start.vpcf",
        "particles/items_fx/blink_dagger_end.vpcf",
        "particles/items_fx/dagon.vpcf",
        "particles/items_fx/healing_clarity.vpcf",
        "particles/items_fx/healing_flask.vpcf",
        "particles/items2_fx/blood_grenade_debuff.vpcf",
        "particles/items2_fx/hand_of_midas.vpcf",
        "particles/items2_fx/khanda_break_projectileshot_projectile.vpcf",
        "particles/items2_fx/rod_of_atos_attack.vpcf",
        "particles/items2_fx/rod_of_atos_debuff.vpcf",
        "particles/items2_fx/rod_of_atos_debuff_sticky.vpcf",
        "particles/items2_fx/sange_maim.vpcf",
        "particles/items2_fx/veil_of_discord.vpcf",
        "particles/items3_fx/glimmer_cape_initial.vpcf",
        "particles/items3_fx/glimmer_cape_mainglow.vpcf",
        "particles/items3_fx/witch_blade_debuff.vpcf",
        "particles/items5_fx/havoc_hammer.vpcf",
        "particles/items5_fx/javelin_tgt.vpcf",
        "particles/status_fx/status_effect_avatar.vpcf",
        "particles/status_fx/status_effect_blademail.vpcf",
        "particles/status_fx/status_effect_invis.vpcf",
        "particles/units/heroes/hero_morphling/morphling_base_attack.vpcf",
        "particles/units/heroes/hero_slardar/slardar_water_puddle.vpcf",
        "particles/units/heroes/hero_abaddon/abaddon_aphotic_shield.vpcf",
        "particles/units/heroes/hero_abaddon/abaddon_aphotic_shield_explosion.vpcf",
        "particles/units/heroes/hero_obsidian_destroyer/obsidian_destroyer_arcane_orb_hit.vpcf",
        "particles/units/heroes/hero_venomancer/venomancer_base_attack.vpcf",
        "particles/units/heroes/hero_venomancer/venomancer_venomous_gale.vpcf",
        "particles/units/heroes/hero_venomancer/venomancer_venomous_gale_impact.vpcf",
        "particles/units/heroes/hero_venomancer/venomancer_plague_ward_projectile.vpcf",
        "particles/units/heroes/hero_venomancer/venomancer_latent_poison_projectile.vpcf",
        "particles/units/heroes/hero_venomancer/venomancer_poison_nova.vpcf",
        "particles/units/heroes/hero_viper/viper_nethertoxin.vpcf",
        "particles/units/heroes/hero_treant/treant_bramble_root.vpcf",
        "particles/units/heroes/hero_treant/scepter_overgrowth_aura.vpcf",
        "particles/units/heroes/hero_wisp/wisp_guardian_explosion.vpcf",
        "particles/units/heroes/hero_wisp/wisp_overcharge.vpcf",
        "particles/units/heroes/hero_spectre/spectre_desolate.vpcf",
        "particles/units/heroes/hero_spectre/spectre_spectral_dagger.vpcf",
        "particles/units/heroes/hero_spectre/spectre_spectral_dagger_tracking.vpcf",
        "particles/units/heroes/hero_spectre/spectre_shadow_path.vpcf",
        "particles/units/heroes/hero_spectre/spectre_shadow_path_owner.vpcf",
        "particles/units/heroes/hero_spectre/spectre_ambient_blade.vpcf",
        "particles/units/heroes/hero_spectre/spectre_shadowstep_fear.vpcf",
        "particles/units/heroes/hero_void_spirit/void_spirit_entryportal.vpcf",
        "particles/units/heroes/hero_void_spirit/astral_step/void_spirit_astral_step_dmg_burst.vpcf",
        "particles/evo_spectre/evo_spectre_cleave.vpcf",
        "particles/evo_spectre/evo_bastion_cocoon.vpcf",
        "particles/evo_spectre/evo_bastion_explosion.vpcf",
        "particles/units/heroes/hero_mars/mars_shield_of_mars.vpcf",
        "particles/units/heroes/hero_mars/mars_shield_of_mars_small.vpcf",
        "particles/units/heroes/hero_omniknight/omniknight_guardian_angel_aura.vpcf",
        "particles/units/heroes/hero_arc_warden/arc_warden_magnetic.vpcf",
        "particles/items_fx/dust_of_appearance.vpcf",
        "particles/items_fx/dust_of_appearance_debuff.vpcf",
        "particles/items_fx/gem_truesight_aura.vpcf",
    ];
    for (const vpcf of extraParticles) {
        if (!seenParticles.has(vpcf)) {
            seenParticles.add(vpcf);
            PrecacheResource("particle", vpcf, context);
        }
    }
    PrecacheResource("soundfile", "soundevents/game_sounds_heroes/game_sounds_wisp.vsndevts", context);
    PrecacheResource("soundfile", "soundevents/game_sounds_heroes/game_sounds_slardar.vsndevts", context);
    PrecacheResource("soundfile", "soundevents/game_sounds_heroes/game_sounds_spectre.vsndevts", context);
    PrecacheResource("soundfile", "soundevents/game_sounds_heroes/game_sounds_abaddon.vsndevts", context);
    PrecacheResource("soundfile", "soundevents/game_sounds_heroes/game_sounds_void_spirit.vsndevts", context);
    PrecacheResource("soundfile", "soundevents/game_sounds_heroes/game_sounds_obsidian_destroyer.vsndevts", context);
    PrecacheResource("soundfile", "soundevents/game_sounds_heroes/game_sounds_venomancer.vsndevts", context);
    PrecacheResource("soundfile", "soundevents/game_sounds_heroes/game_sounds_viper.vsndevts", context);
    PrecacheResource("soundfile", "soundevents/game_sounds_heroes/game_sounds_treant.vsndevts", context);
    PrecacheResource("soundfile", "soundevents/game_sounds_heroes/game_sounds_mars.vsndevts", context);
    PrecacheResource("soundfile", "soundevents/game_sounds_heroes/game_sounds_arc_warden.vsndevts", context);

    for (const modelPath of EVO_NEUTRAL_CREEP_MODELS) {
        precacheUniqueModel(modelPath, seenModels, context);
    }

    for (const boss of EVO_BOSSES_CATALOG) {
        if (!boss.unitName.startsWith("npc_dota_hero_")) {
            PrecacheUnitByNameSync(boss.unitName, context);
        }
        precacheUniquePreset(boss.appearance, seenModels, seenParticles, context);
        if (boss.styleAppearances) {
            for (const presets of Object.values(boss.styleAppearances)) {
                if (!presets) continue;
                for (const preset of presets) {
                    precacheUniquePreset(preset, seenModels, seenParticles, context);
                }
            }
        }
    }

    const seenStaticSounds = new Set<string>();
    for (const staticBoss of EVO_STATIC_BOSSES_CATALOG) {
        PrecacheUnitByNameSync(staticBoss.unitName, context);
        if (staticBoss.soundfile && !seenStaticSounds.has(staticBoss.soundfile)) {
            seenStaticSounds.add(staticBoss.soundfile);
            PrecacheResource("soundfile", staticBoss.soundfile, context);
        }
    }

    const startBody = getInitialStartBody();
    for (const body of EVO_BODIES_CATALOG) {
        const isDevStartHero = startBody !== undefined && body.id === startBody.id;
        if ((body.tierIndex === 0 || isDevStartHero) && body.heroClass && body.heroClass.length > 0) {
            PrecacheUnitByNameSync(body.heroClass, context);
        }
        precacheUniqueModel(body.model, seenModels, context);
        precacheUniquePreset(body.appearance, seenModels, seenParticles, context);
    }
}

function Activate(this: void): void {
    loadChaItemLibs();
    GameRules.EvoAddon = new EvoGameMode();
}

Object.assign(getfenv(), {
    Activate,
    Precache,
});
