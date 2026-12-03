local ____lualib = require("lualib_bundle")
local Set = ____lualib.Set
local __TS__New = ____lualib.__TS__New
local __TS__StringStartsWith = ____lualib.__TS__StringStartsWith
local __TS__ObjectValues = ____lualib.__TS__ObjectValues
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["10"] = 1,["11"] = 1,["12"] = 2,["13"] = 2,["14"] = 3,["15"] = 3,["16"] = 4,["17"] = 4,["18"] = 5,["19"] = 5,["20"] = 14,["21"] = 14,["22"] = 14,["23"] = 14,["24"] = 14,["25"] = 14,["26"] = 14,["27"] = 14,["28"] = 23,["29"] = 24,["30"] = 25,["31"] = 26,["33"] = 23,["34"] = 30,["35"] = 35,["38"] = 36,["39"] = 37,["40"] = 30,["41"] = 40,["42"] = 46,["45"] = 47,["46"] = 48,["49"] = 49,["51"] = 50,["52"] = 51,["53"] = 51,["55"] = 52,["57"] = 53,["58"] = 53,["60"] = 54,["61"] = 55,["68"] = 40,["69"] = 60,["70"] = 61,["71"] = 62,["72"] = 64,["73"] = 65,["74"] = 66,["75"] = 68,["76"] = 69,["77"] = 70,["78"] = 71,["79"] = 73,["80"] = 76,["81"] = 77,["83"] = 80,["84"] = 80,["85"] = 80,["86"] = 80,["87"] = 80,["88"] = 80,["89"] = 80,["90"] = 80,["91"] = 80,["92"] = 80,["93"] = 80,["94"] = 80,["95"] = 80,["96"] = 80,["97"] = 80,["98"] = 80,["99"] = 80,["100"] = 80,["101"] = 80,["102"] = 80,["103"] = 80,["104"] = 80,["105"] = 80,["106"] = 80,["107"] = 80,["108"] = 80,["109"] = 80,["110"] = 80,["111"] = 80,["112"] = 80,["113"] = 80,["114"] = 80,["115"] = 80,["116"] = 80,["117"] = 80,["118"] = 80,["119"] = 80,["120"] = 80,["121"] = 80,["122"] = 80,["123"] = 80,["124"] = 80,["125"] = 80,["126"] = 80,["127"] = 80,["128"] = 80,["129"] = 80,["130"] = 80,["131"] = 80,["132"] = 80,["133"] = 80,["134"] = 80,["135"] = 80,["136"] = 80,["137"] = 80,["138"] = 80,["139"] = 80,["140"] = 80,["141"] = 80,["142"] = 80,["143"] = 80,["144"] = 80,["145"] = 80,["146"] = 80,["147"] = 144,["148"] = 145,["149"] = 146,["150"] = 147,["153"] = 150,["154"] = 151,["155"] = 152,["156"] = 153,["157"] = 154,["158"] = 155,["159"] = 156,["160"] = 157,["161"] = 158,["162"] = 159,["163"] = 160,["164"] = 162,["165"] = 163,["167"] = 166,["168"] = 167,["169"] = 168,["171"] = 170,["172"] = 170,["173"] = 170,["174"] = 170,["175"] = 170,["176"] = 170,["177"] = 170,["178"] = 171,["179"] = 172,["181"] = 173,["182"] = 173,["184"] = 174,["185"] = 175,["186"] = 175,["187"] = 175,["188"] = 175,["189"] = 175,["190"] = 175,["191"] = 175,["198"] = 181,["199"] = 182,["200"] = 183,["201"] = 184,["202"] = 185,["204"] = 187,["205"] = 188,["206"] = 188,["207"] = 188,["208"] = 188,["209"] = 188,["210"] = 188,["211"] = 188,["213"] = 60,["214"] = 192,["215"] = 193,["216"] = 194,["217"] = 192,["218"] = 197,["219"] = 197,["220"] = 197,["221"] = 197});
local ____exports = {}
local ____GameMode = require("GameMode")
local EvoGameMode = ____GameMode.EvoGameMode
local ____bodies_catalog = require("data.bodies_catalog")
local EVO_BODIES_CATALOG = ____bodies_catalog.EVO_BODIES_CATALOG
local ____bosses_catalog = require("data.bosses_catalog")
local EVO_BOSSES_CATALOG = ____bosses_catalog.EVO_BOSSES_CATALOG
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
