local ____lualib = require("lualib_bundle")
local Set = ____lualib.Set
local __TS__New = ____lualib.__TS__New
local __TS__StringStartsWith = ____lualib.__TS__StringStartsWith
local __TS__ObjectValues = ____lualib.__TS__ObjectValues
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["10"] = 1,["11"] = 1,["12"] = 2,["13"] = 2,["14"] = 3,["15"] = 3,["16"] = 4,["17"] = 4,["18"] = 5,["19"] = 5,["20"] = 6,["21"] = 6,["22"] = 15,["23"] = 15,["24"] = 15,["25"] = 15,["26"] = 15,["27"] = 15,["28"] = 15,["29"] = 15,["30"] = 24,["31"] = 25,["32"] = 26,["33"] = 27,["35"] = 24,["36"] = 31,["37"] = 36,["40"] = 37,["41"] = 38,["42"] = 31,["43"] = 41,["44"] = 47,["47"] = 48,["48"] = 49,["51"] = 50,["53"] = 51,["54"] = 52,["55"] = 52,["57"] = 53,["59"] = 54,["60"] = 54,["62"] = 55,["63"] = 56,["70"] = 41,["71"] = 61,["72"] = 62,["73"] = 63,["74"] = 65,["75"] = 66,["76"] = 67,["77"] = 69,["78"] = 70,["79"] = 71,["80"] = 72,["81"] = 73,["82"] = 75,["83"] = 78,["84"] = 79,["86"] = 82,["87"] = 82,["88"] = 82,["89"] = 82,["90"] = 82,["91"] = 82,["92"] = 82,["93"] = 82,["94"] = 82,["95"] = 82,["96"] = 82,["97"] = 82,["98"] = 82,["99"] = 82,["100"] = 82,["101"] = 82,["102"] = 82,["103"] = 82,["104"] = 82,["105"] = 82,["106"] = 82,["107"] = 82,["108"] = 82,["109"] = 82,["110"] = 82,["111"] = 82,["112"] = 82,["113"] = 82,["114"] = 82,["115"] = 82,["116"] = 82,["117"] = 82,["118"] = 82,["119"] = 82,["120"] = 82,["121"] = 82,["122"] = 82,["123"] = 82,["124"] = 82,["125"] = 82,["126"] = 82,["127"] = 82,["128"] = 82,["129"] = 82,["130"] = 82,["131"] = 82,["132"] = 82,["133"] = 82,["134"] = 82,["135"] = 82,["136"] = 82,["137"] = 82,["138"] = 82,["139"] = 82,["140"] = 82,["141"] = 82,["142"] = 82,["143"] = 82,["144"] = 82,["145"] = 82,["146"] = 82,["147"] = 82,["148"] = 82,["149"] = 82,["150"] = 146,["151"] = 147,["152"] = 148,["153"] = 149,["156"] = 152,["157"] = 153,["158"] = 154,["159"] = 155,["160"] = 156,["161"] = 157,["162"] = 158,["163"] = 159,["164"] = 160,["165"] = 161,["166"] = 162,["167"] = 164,["168"] = 165,["170"] = 168,["171"] = 169,["172"] = 170,["174"] = 172,["175"] = 172,["176"] = 172,["177"] = 172,["178"] = 172,["179"] = 172,["180"] = 172,["181"] = 173,["182"] = 174,["184"] = 175,["185"] = 175,["187"] = 176,["188"] = 177,["189"] = 177,["190"] = 177,["191"] = 177,["192"] = 177,["193"] = 177,["194"] = 177,["201"] = 183,["202"] = 184,["203"] = 185,["204"] = 186,["205"] = 187,["206"] = 188,["209"] = 192,["210"] = 193,["211"] = 194,["212"] = 195,["213"] = 196,["215"] = 198,["216"] = 199,["217"] = 199,["218"] = 199,["219"] = 199,["220"] = 199,["221"] = 199,["222"] = 199,["224"] = 61,["225"] = 203,["226"] = 204,["227"] = 205,["228"] = 203,["229"] = 208,["230"] = 208,["231"] = 208,["232"] = 208});
local ____exports = {}
local ____GameMode = require("GameMode")
local EvoGameMode = ____GameMode.EvoGameMode
local ____bodies_catalog = require("data.bodies_catalog")
local EVO_BODIES_CATALOG = ____bodies_catalog.EVO_BODIES_CATALOG
local ____bosses_catalog = require("data.bosses_catalog")
local EVO_BOSSES_CATALOG = ____bosses_catalog.EVO_BOSSES_CATALOG
local ____static_bosses_catalog = require("data.static_bosses_catalog")
local EVO_STATIC_BOSSES_CATALOG = ____static_bosses_catalog.EVO_STATIC_BOSSES_CATALOG
local ____neutral_creeps_catalog = require("data.neutral_creeps_catalog")
local EVO_NEUTRAL_CREEP_MODELS = ____neutral_creeps_catalog.EVO_NEUTRAL_CREEP_MODELS
local ____start_body_override = require("data.start_body_override")
local getInitialStartBody = ____start_body_override.getInitialStartBody
local CHA_ITEM_LIBS = {
    "lib/timers",
    "lib/players",
    "lib/server",
    "lib/abilities",
    "lib/unit_status",
    "lib/modifiers"
}
local function loadChaItemLibs(self)
    local runtimeRequire = _G.require
    for ____, libPath in ipairs(CHA_ITEM_LIBS) do
        runtimeRequire(libPath)
    end
end
local function precacheUniqueModel(self, modelPath, seenModels, context)
    if not modelPath or #modelPath == 0 or seenModels:has(modelPath) then
        return
    end
    seenModels:add(modelPath)
    PrecacheModel(modelPath, context)
end
local function precacheUniquePreset(self, preset, seenModels, seenParticles, context)
    if not preset then
        return
    end
    precacheUniqueModel(nil, preset.model, seenModels, context)
    if not preset.wearables then
        return
    end
    for ____, spec in ipairs(preset.wearables) do
        do
            precacheUniqueModel(nil, spec.model, seenModels, context)
            if not spec.particles then
                goto __continue10
            end
            for ____, vpcf in ipairs(spec.particles) do
                do
                    if not vpcf or #vpcf == 0 or seenParticles:has(vpcf) then
                        goto __continue12
                    end
                    seenParticles:add(vpcf)
                    PrecacheResource("particle", vpcf, context)
                end
                ::__continue12::
            end
        end
        ::__continue10::
    end
end
local function Precache(context)
    local seenModels = __TS__New(Set)
    local seenParticles = __TS__New(Set)
    local stealVpcf = "particles/generic_gameplay/generic_lifesteal.vpcf"
    seenParticles:add(stealVpcf)
    PrecacheResource("particle", stealVpcf, context)
    local lionImpaleVpcf = "particles/units/heroes/hero_lion/lion_spell_impale.vpcf"
    seenParticles:add(lionImpaleVpcf)
    PrecacheResource("particle", lionImpaleVpcf, context)
    PrecacheResource("soundfile", "soundevents/game_sounds_heroes/game_sounds_lion.vsndevts", context)
    PrecacheResource("soundfile", "soundevents/voscripts/game_sounds_vo_announcer_killing_spree.vsndevts", context)
    local extraModels = {"models/heroes/venomancer/venomancer_ward.vmdl"}
    for ____, modelPath in ipairs(extraModels) do
        precacheUniqueModel(nil, modelPath, seenModels, context)
    end
    local extraParticles = {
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
        "particles/items_fx/gem_truesight_aura.vpcf"
    }
    for ____, vpcf in ipairs(extraParticles) do
        if not seenParticles:has(vpcf) then
            seenParticles:add(vpcf)
            PrecacheResource("particle", vpcf, context)
        end
    end
    PrecacheResource("soundfile", "soundevents/game_sounds_heroes/game_sounds_wisp.vsndevts", context)
    PrecacheResource("soundfile", "soundevents/game_sounds_heroes/game_sounds_slardar.vsndevts", context)
    PrecacheResource("soundfile", "soundevents/game_sounds_heroes/game_sounds_spectre.vsndevts", context)
    PrecacheResource("soundfile", "soundevents/game_sounds_heroes/game_sounds_abaddon.vsndevts", context)
    PrecacheResource("soundfile", "soundevents/game_sounds_heroes/game_sounds_void_spirit.vsndevts", context)
    PrecacheResource("soundfile", "soundevents/game_sounds_heroes/game_sounds_obsidian_destroyer.vsndevts", context)
    PrecacheResource("soundfile", "soundevents/game_sounds_heroes/game_sounds_venomancer.vsndevts", context)
    PrecacheResource("soundfile", "soundevents/game_sounds_heroes/game_sounds_viper.vsndevts", context)
    PrecacheResource("soundfile", "soundevents/game_sounds_heroes/game_sounds_treant.vsndevts", context)
    PrecacheResource("soundfile", "soundevents/game_sounds_heroes/game_sounds_mars.vsndevts", context)
    PrecacheResource("soundfile", "soundevents/game_sounds_heroes/game_sounds_arc_warden.vsndevts", context)
    for ____, modelPath in ipairs(EVO_NEUTRAL_CREEP_MODELS) do
        precacheUniqueModel(nil, modelPath, seenModels, context)
    end
    for ____, boss in ipairs(EVO_BOSSES_CATALOG) do
        if not __TS__StringStartsWith(boss.unitName, "npc_dota_hero_") then
            PrecacheUnitByNameSync(boss.unitName, context)
        end
        precacheUniquePreset(
            nil,
            boss.appearance,
            seenModels,
            seenParticles,
            context
        )
        if boss.styleAppearances then
            for ____, presets in ipairs(__TS__ObjectValues(boss.styleAppearances)) do
                do
                    if not presets then
                        goto __continue27
                    end
                    for ____, preset in ipairs(presets) do
                        precacheUniquePreset(
                            nil,
                            preset,
                            seenModels,
                            seenParticles,
                            context
                        )
                    end
                end
                ::__continue27::
            end
        end
    end
    local seenStaticSounds = __TS__New(Set)
    for ____, staticBoss in ipairs(EVO_STATIC_BOSSES_CATALOG) do
        PrecacheUnitByNameSync(staticBoss.unitName, context)
        if staticBoss.soundfile and not seenStaticSounds:has(staticBoss.soundfile) then
            seenStaticSounds:add(staticBoss.soundfile)
            PrecacheResource("soundfile", staticBoss.soundfile, context)
        end
    end
    local startBody = getInitialStartBody(nil)
    for ____, body in ipairs(EVO_BODIES_CATALOG) do
        local isDevStartHero = startBody ~= nil and body.id == startBody.id
        if (body.tierIndex == 0 or isDevStartHero) and body.heroClass and #body.heroClass > 0 then
            PrecacheUnitByNameSync(body.heroClass, context)
        end
        precacheUniqueModel(nil, body.model, seenModels, context)
        precacheUniquePreset(
            nil,
            body.appearance,
            seenModels,
            seenParticles,
            context
        )
    end
end
local function Activate()
    loadChaItemLibs(nil)
    GameRules.EvoAddon = __TS__New(EvoGameMode)
end
__TS__ObjectAssign(
    getfenv(),
    {Activate = Activate, Precache = Precache}
)
return ____exports
