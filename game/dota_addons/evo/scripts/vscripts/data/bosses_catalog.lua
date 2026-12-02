local ____lualib = require("lualib_bundle")
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["5"] = 38,["6"] = 39,["7"] = 39,["8"] = 39,["9"] = 39,["10"] = 39,["11"] = 39,["12"] = 39,["13"] = 39,["14"] = 39,["15"] = 39,["16"] = 75,["17"] = 76,["18"] = 76,["19"] = 76,["20"] = 76,["21"] = 76,["22"] = 76,["23"] = 75,["24"] = 84,["25"] = 84,["26"] = 84,["27"] = 84,["28"] = 84,["29"] = 84,["30"] = 39,["31"] = 39,["32"] = 39,["33"] = 39,["34"] = 38,["35"] = 99,["36"] = 100,["37"] = 101,["38"] = 102,["41"] = 105,["42"] = 99,["43"] = 108,["44"] = 109,["45"] = 110,["46"] = 111,["49"] = 114,["50"] = 108});
local ____exports = {}
____exports.EVO_BOSSES_CATALOG = {{
    id = "evo_boss_chaos_knight",
    unitName = "npc_dota_hero_chaos_knight",
    modelScaleMin = 0.95,
    modelScaleMax = 1.25,
    coreItemName = "item_evo_boss_core_alpha",
    grantedAbilityName = "chaos_knight_reality_rift",
    ownerHeroName = "npc_dota_hero_chaos_knight",
    abilities = {"chaos_knight_chaos_bolt", "chaos_knight_reality_rift", "chaos_knight_chaos_strike", "chaos_knight_phantasm"},
    abilityUpgradeOrder = {"chaos_knight_reality_rift", "chaos_knight_chaos_bolt", "chaos_knight_chaos_strike"},
    abilityRules = {{abilityName = "chaos_knight_chaos_bolt", usage = "HERO_ONLY", maxCastDistance = 525}, {abilityName = "chaos_knight_reality_rift", usage = "HERO_ONLY", maxCastDistance = 650}, {abilityName = "chaos_knight_phantasm", usage = "ULTIMATE_COMBAT", maxCastDistance = 750}},
    itemBuilds = {{
        {itemName = "item_phase_boots", goldCost = 1500},
        {itemName = "item_sange_and_yasha", goldCost = 4100},
        {itemName = "item_black_king_bar", goldCost = 4050},
        {itemName = "item_heart", goldCost = 5200},
        {itemName = "item_assault", goldCost = 5125},
        {itemName = "item_satanic", goldCost = 5050}
    }, {
        {itemName = "item_phase_boots", goldCost = 1500},
        {itemName = "item_blink", goldCost = 2250},
        {itemName = "item_echo_sabre", goldCost = 2700},
        {itemName = "item_black_king_bar", goldCost = 4050},
        {itemName = "item_skadi", goldCost = 5300},
        {itemName = "item_abyssal_blade", goldCost = 6250}
    }},
    baseScoreReward = 50,
    maxScoreReward = 125,
    destroyCoreScoreBonus = 15
}}
function ____exports.getBossDefinition(self, bossId)
    for ____, boss in ipairs(____exports.EVO_BOSSES_CATALOG) do
        if boss.id == bossId then
            return boss
        end
    end
    return nil
end
function ____exports.getBossDefinitionByCoreItem(self, coreItemName)
    for ____, boss in ipairs(____exports.EVO_BOSSES_CATALOG) do
        if boss.coreItemName == coreItemName then
            return boss
        end
    end
    return nil
end
return ____exports
