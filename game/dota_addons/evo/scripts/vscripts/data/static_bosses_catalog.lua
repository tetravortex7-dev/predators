local ____lualib = require("lualib_bundle")
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["5"] = 14,["6"] = 15,["7"] = 15,["8"] = 15,["9"] = 15,["10"] = 15,["11"] = 15,["12"] = 15,["13"] = 15,["14"] = 14,["15"] = 28,["16"] = 28,["17"] = 28,["18"] = 28,["19"] = 28,["20"] = 28,["21"] = 28,["22"] = 28,["23"] = 14,["24"] = 41,["25"] = 41,["26"] = 41,["27"] = 41,["28"] = 41,["29"] = 41,["30"] = 41,["31"] = 41,["32"] = 14,["33"] = 54,["34"] = 54,["35"] = 54,["36"] = 54,["37"] = 54,["38"] = 54,["39"] = 54,["40"] = 54,["41"] = 14,["42"] = 68,["43"] = 68,["44"] = 68,["45"] = 68,["46"] = 68,["47"] = 68,["48"] = 68,["49"] = 68,["50"] = 14,["51"] = 80,["52"] = 80,["53"] = 80,["54"] = 80,["55"] = 80,["56"] = 80,["57"] = 80,["58"] = 80,["59"] = 14,["60"] = 93,["61"] = 93,["62"] = 93,["63"] = 93,["64"] = 93,["65"] = 93,["66"] = 93,["67"] = 93,["68"] = 14,["69"] = 14,["70"] = 108,["71"] = 109,["72"] = 110,["73"] = 111,["76"] = 114,["77"] = 108});
local ____exports = {}
____exports.EVO_STATIC_BOSSES_CATALOG = {
    {
        id = "slarkling",
        unitName = "evo_static_boss_slarkling",
        origin = {320, 6144, 128.4},
        yaw = 315,
        soundfile = "soundevents/game_sounds_heroes/game_sounds_slark.vsndevts",
        scoreReward = 20,
        activeAbilities = {"slark_dark_pact", "slark_pounce", "slark_shadow_dance"}
    },
    {
        id = "night_stalker",
        unitName = "evo_static_boss_night_stalker",
        origin = {1856, -3904, 128.1},
        yaw = 210,
        soundfile = "soundevents/game_sounds_heroes/game_sounds_nightstalker.vsndevts",
        scoreReward = 25,
        activeAbilities = {"night_stalker_void", "night_stalker_crippling_fear", "night_stalker_darkness"}
    },
    {
        id = "doomling",
        unitName = "evo_static_boss_doomling",
        origin = {7936, -4224, 128},
        yaw = 120,
        soundfile = "soundevents/game_sounds_heroes/game_sounds_doombringer.vsndevts",
        scoreReward = 30,
        activeAbilities = {"doom_bringer_scorched_earth", "doom_bringer_infernal_blade", "doom_bringer_doom"}
    },
    {
        id = "nevermore_magic",
        unitName = "evo_static_boss_nevermore_magic",
        origin = {-3072, -2368, 128.25},
        yaw = 45,
        soundfile = "soundevents/game_sounds_heroes/game_sounds_nevermore.vsndevts",
        scoreReward = 35,
        activeAbilities = {"nevermore_shadowraze1", "nevermore_shadowraze2", "nevermore_shadowraze3", "nevermore_requiem"}
    },
    {
        id = "nevermore_physic",
        unitName = "evo_static_boss_nevermore_physic",
        origin = {3008, 1984, 128},
        yaw = 210,
        soundfile = "soundevents/game_sounds_heroes/game_sounds_nevermore.vsndevts",
        scoreReward = 35,
        activeAbilities = {"nevermore_shadowraze1", "nevermore_requiem"}
    },
    {
        id = "sandking",
        unitName = "evo_static_boss_sandking",
        origin = {-5416.38, 54.22, 132},
        yaw = 330,
        soundfile = "soundevents/game_sounds_heroes/game_sounds_sandking.vsndevts",
        scoreReward = 40,
        activeAbilities = {"sandking_burrowstrike", "sandking_sand_storm", "sandking_epicenter"}
    },
    {
        id = "bounty_huntling",
        unitName = "evo_static_boss_bounty_huntling",
        origin = {4864, -5200, 540},
        yaw = 0,
        soundfile = "soundevents/game_sounds_heroes/game_sounds_bounty_hunter.vsndevts",
        scoreReward = 45,
        activeAbilities = {"bounty_hunter_track", "bounty_hunter_shuriken_toss", "bounty_hunter_wind_walk"}
    }
}
function ____exports.getStaticBossByUnitName(self, unitName)
    for ____, spec in ipairs(____exports.EVO_STATIC_BOSSES_CATALOG) do
        if spec.unitName == unitName then
            return spec
        end
    end
    return nil
end
return ____exports
