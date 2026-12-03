local ____lualib = require("lualib_bundle")
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["5"] = 38,["6"] = 39,["7"] = 39,["8"] = 39,["9"] = 39,["10"] = 39,["11"] = 39,["12"] = 39,["13"] = 39,["14"] = 39,["15"] = 39,["16"] = 75,["17"] = 76,["18"] = 76,["19"] = 76,["20"] = 76,["21"] = 76,["22"] = 76,["23"] = 75,["24"] = 84,["25"] = 84,["26"] = 84,["27"] = 84,["28"] = 84,["29"] = 84,["30"] = 39,["31"] = 39,["32"] = 39,["33"] = 39,["34"] = 38,["35"] = 97,["36"] = 97,["37"] = 97,["38"] = 97,["39"] = 97,["40"] = 97,["41"] = 97,["42"] = 105,["43"] = 105,["44"] = 105,["45"] = 105,["46"] = 105,["47"] = 105,["48"] = 105,["49"] = 97,["50"] = 97,["51"] = 118,["52"] = 119,["53"] = 119,["54"] = 119,["55"] = 119,["56"] = 119,["57"] = 118,["58"] = 126,["59"] = 126,["60"] = 126,["61"] = 126,["62"] = 126,["63"] = 118,["64"] = 133,["65"] = 133,["66"] = 133,["67"] = 133,["68"] = 133,["69"] = 97,["70"] = 146,["71"] = 147,["72"] = 147,["73"] = 147,["74"] = 147,["75"] = 147,["76"] = 147,["77"] = 146,["78"] = 155,["79"] = 155,["80"] = 155,["81"] = 155,["82"] = 155,["83"] = 155,["84"] = 97,["85"] = 97,["86"] = 97,["87"] = 97,["88"] = 38,["89"] = 170,["90"] = 171,["91"] = 172,["92"] = 173,["95"] = 176,["96"] = 170,["97"] = 179,["98"] = 180,["99"] = 181,["100"] = 182,["103"] = 185,["104"] = 179});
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
}, {
    id = "evo_boss_nevermore",
    unitName = "npc_dota_hero_nevermore",
    modelScaleMin = 0.95,
    modelScaleMax = 1.25,
    coreItemName = "item_evo_boss_core_beta",
    grantedAbilityName = "nevermore_requiem",
    ownerHeroName = "npc_dota_hero_nevermore",
    abilities = {
        "nevermore_shadowraze1",
        "nevermore_shadowraze2",
        "nevermore_shadowraze3",
        "nevermore_necromastery",
        "nevermore_dark_lord",
        "nevermore_requiem"
    },
    abilityUpgradeOrder = {"nevermore_shadowraze1", "nevermore_necromastery", "nevermore_dark_lord"},
    abilityRules = {{
        abilityName = "nevermore_shadowraze1",
        usage = "FARM_AND_HERO",
        minManaRatioForFarm = 0.42,
        minFarmTargets = 2,
        maxCastDistance = 335
    }, {
        abilityName = "nevermore_shadowraze2",
        usage = "FARM_AND_HERO",
        minManaRatioForFarm = 0.42,
        minFarmTargets = 2,
        maxCastDistance = 585
    }, {
        abilityName = "nevermore_shadowraze3",
        usage = "FARM_AND_HERO",
        minManaRatioForFarm = 0.42,
        minFarmTargets = 2,
        maxCastDistance = 835
    }, {abilityName = "nevermore_requiem", usage = "ULTIMATE_COMBAT", maxCastDistance = 420}},
    itemBuilds = {{
        {itemName = "item_power_treads", goldCost = 1400},
        {itemName = "item_dragon_lance", goldCost = 1900},
        {itemName = "item_black_king_bar", goldCost = 4050},
        {itemName = "item_hurricane_pike", goldCost = 2550},
        {itemName = "item_skadi", goldCost = 5300},
        {itemName = "item_satanic", goldCost = 5050}
    }, {
        {itemName = "item_power_treads", goldCost = 1400},
        {itemName = "item_blink", goldCost = 2250},
        {itemName = "item_cyclone", goldCost = 2725},
        {itemName = "item_black_king_bar", goldCost = 4050},
        {itemName = "item_shivas_guard", goldCost = 5175},
        {itemName = "item_octarine_core", goldCost = 4800}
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
