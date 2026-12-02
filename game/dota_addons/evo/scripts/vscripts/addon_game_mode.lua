local ____lualib = require("lualib_bundle")
local Set = ____lualib.Set
local __TS__New = ____lualib.__TS__New
local __TS__ObjectValues = ____lualib.__TS__ObjectValues
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["9"] = 1,["10"] = 1,["11"] = 2,["12"] = 2,["13"] = 3,["14"] = 3,["15"] = 4,["16"] = 4,["17"] = 5,["18"] = 5,["19"] = 14,["20"] = 14,["21"] = 14,["22"] = 14,["23"] = 14,["24"] = 14,["25"] = 14,["26"] = 14,["27"] = 23,["28"] = 24,["29"] = 25,["30"] = 26,["32"] = 23,["33"] = 30,["34"] = 35,["37"] = 36,["38"] = 37,["39"] = 30,["40"] = 40,["41"] = 46,["44"] = 47,["45"] = 48,["48"] = 49,["50"] = 50,["51"] = 51,["52"] = 51,["54"] = 52,["56"] = 53,["57"] = 53,["59"] = 54,["60"] = 55,["67"] = 40,["68"] = 60,["69"] = 61,["70"] = 62,["71"] = 64,["72"] = 65,["73"] = 66,["74"] = 68,["75"] = 69,["76"] = 70,["77"] = 71,["78"] = 73,["79"] = 76,["80"] = 77,["82"] = 80,["83"] = 80,["84"] = 80,["85"] = 80,["86"] = 80,["87"] = 80,["88"] = 80,["89"] = 80,["90"] = 80,["91"] = 80,["92"] = 80,["93"] = 80,["94"] = 80,["95"] = 80,["96"] = 80,["97"] = 80,["98"] = 80,["99"] = 80,["100"] = 80,["101"] = 80,["102"] = 80,["103"] = 80,["104"] = 80,["105"] = 80,["106"] = 80,["107"] = 80,["108"] = 80,["109"] = 80,["110"] = 80,["111"] = 80,["112"] = 80,["113"] = 80,["114"] = 80,["115"] = 80,["116"] = 80,["117"] = 80,["118"] = 80,["119"] = 80,["120"] = 80,["121"] = 80,["122"] = 80,["123"] = 80,["124"] = 80,["125"] = 80,["126"] = 80,["127"] = 80,["128"] = 80,["129"] = 80,["130"] = 80,["131"] = 80,["132"] = 80,["133"] = 80,["134"] = 80,["135"] = 80,["136"] = 80,["137"] = 80,["138"] = 80,["139"] = 80,["140"] = 80,["141"] = 80,["142"] = 80,["143"] = 80,["144"] = 80,["145"] = 80,["146"] = 144,["147"] = 145,["148"] = 146,["149"] = 147,["152"] = 150,["153"] = 151,["154"] = 152,["155"] = 153,["156"] = 154,["157"] = 155,["158"] = 156,["159"] = 157,["160"] = 158,["161"] = 159,["162"] = 160,["163"] = 162,["164"] = 163,["166"] = 166,["167"] = 167,["168"] = 168,["169"] = 168,["170"] = 168,["171"] = 168,["172"] = 168,["173"] = 168,["174"] = 168,["175"] = 169,["176"] = 170,["178"] = 171,["179"] = 171,["181"] = 172,["182"] = 173,["183"] = 173,["184"] = 173,["185"] = 173,["186"] = 173,["187"] = 173,["188"] = 173,["195"] = 179,["196"] = 180,["197"] = 181,["198"] = 182,["199"] = 183,["201"] = 185,["202"] = 186,["203"] = 186,["204"] = 186,["205"] = 186,["206"] = 186,["207"] = 186,["208"] = 186,["210"] = 60,["211"] = 190,["212"] = 191,["213"] = 192,["214"] = 190,["215"] = 195,["216"] = 195,["217"] = 195,["218"] = 195});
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
        PrecacheUnitByNameSync(boss.unitName, context)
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
                        goto __continue26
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
                ::__continue26::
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
