local ____lualib = require("lualib_bundle")
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["5"] = 3,["6"] = 4,["7"] = 4,["8"] = 4,["9"] = 4,["10"] = 4,["11"] = 4,["12"] = 4,["13"] = 4,["14"] = 4,["15"] = 4,["16"] = 15,["17"] = 15,["18"] = 15,["19"] = 15,["20"] = 15,["21"] = 15,["22"] = 15,["23"] = 15,["24"] = 4,["25"] = 4,["26"] = 4,["27"] = 4,["28"] = 4,["29"] = 4,["30"] = 4,["31"] = 4,["32"] = 4,["33"] = 4,["34"] = 4,["35"] = 4,["36"] = 4,["37"] = 4,["38"] = 4,["39"] = 45,["40"] = 45,["41"] = 45,["42"] = 45,["43"] = 45,["44"] = 45,["45"] = 4,["46"] = 4,["47"] = 3,["48"] = 48,["49"] = 48,["50"] = 48,["51"] = 48,["52"] = 48,["53"] = 48,["54"] = 48,["55"] = 48,["56"] = 48,["57"] = 58,["58"] = 58,["59"] = 58,["60"] = 58,["61"] = 58,["62"] = 58,["63"] = 58,["64"] = 58,["65"] = 48,["66"] = 48,["67"] = 48,["68"] = 48,["69"] = 48,["70"] = 48,["71"] = 48,["72"] = 48,["73"] = 48,["74"] = 48,["75"] = 48,["76"] = 48,["77"] = 48,["78"] = 48,["79"] = 48,["80"] = 89,["81"] = 89,["82"] = 89,["83"] = 89,["84"] = 89,["85"] = 89,["86"] = 89,["87"] = 48,["88"] = 48,["89"] = 3});
local ____exports = {}
____exports.EVO_BRANCH_SLARDAR_BODIES_2 = {{
    id = "evo_body_t3_slardar_paragon",
    tierIndex = 3,
    diet = "CARNIVORE",
    tags = {"slardar", "aquatic", "strength"},
    spellPoolTags = {"aquatic", "stun", "armor"},
    model = "models/heroes/slardar/slardar.vmdl",
    modelScale = 0.95,
    heroClass = "npc_dota_hero_slardar",
    keepDefaultHeroAbilities = false,
    nextBodyIds = {"evo_body_t4_slardar_paragon"},
    appearance = {
        scale = 0.95,
        hideBaseWearables = true,
        wearables = {{model = "models/items/slardar/dota_plus_slardar_back/dota_plus_slardar_back.vmdl"}, {model = "models/items/slardar/dota_plus_slardar_arm/dota_plus_slardar_arm.vmdl"}, {model = "models/items/slardar/dota_plus_slardar_head/dota_plus_slardar_head.vmdl", particles = {"particles/econ/items/slardar/dota_plus_slardar/dota_plus_slardar_head.vpcf"}}},
        displayName = "Хранитель Равновесия",
        color = {165, 195, 255},
        alpha = 255,
        labelColor = {185, 210, 255}
    },
    primaryAttribute = "ALL",
    baseStr = 36,
    baseAgi = 34,
    baseInt = 29,
    strGain = 3.88,
    agiGain = 3.68,
    intGain = 3.13,
    baseMoveSpeed = 322,
    baseAttackDamageMin = 47,
    baseAttackDamageMax = 57,
    baseAttackRange = 150,
    baseArmor = 5,
    innateAbility = "evo_slardar_paragon_innate_t3",
    signatureAbility = "evo_slardar_t1_w",
    kitAbilities = {
        "evo_slardar_paragon_q_t3",
        "evo_slardar_paragon_w_t3",
        "evo_slardar_paragon_e_t3",
        "evo_slardar_paragon_d_t3",
        "evo_slardar_paragon_innate_t3"
    },
    kitAbilityLevel = 1
}, {
    id = "evo_body_t4_slardar_paragon",
    tierIndex = 4,
    diet = "CARNIVORE",
    tags = {"slardar", "aquatic", "strength"},
    spellPoolTags = {"aquatic", "stun", "armor"},
    model = "models/heroes/slardar/slardar.vmdl",
    modelScale = 1.1,
    heroClass = "npc_dota_hero_slardar",
    keepDefaultHeroAbilities = false,
    appearance = {
        scale = 1.1,
        hideBaseWearables = true,
        wearables = {{model = "models/items/slardar/dota_plus_slardar_back/dota_plus_slardar_back.vmdl"}, {model = "models/items/slardar/dota_plus_slardar_arm/dota_plus_slardar_arm.vmdl"}, {model = "models/items/slardar/slardar_ti10_immortal_head/slardar_ti10_immortal_head.vmdl"}, {model = "models/items/slardar/dota_plus_slardar_weapon/dota_plus_slardar_weapon.vmdl", particles = {"particles/econ/items/slardar/dota_plus_slardar/dota_plus_slardar_weapon.vpcf"}}},
        displayName = "Абиссальный Архонт",
        color = {165, 195, 255},
        alpha = 255,
        labelColor = {185, 210, 255}
    },
    primaryAttribute = "ALL",
    baseStr = 41,
    baseAgi = 39,
    baseInt = 33,
    strGain = 4.28,
    agiGain = 4.08,
    intGain = 3.53,
    baseMoveSpeed = 328,
    baseAttackDamageMin = 54,
    baseAttackDamageMax = 64,
    baseAttackRange = 150,
    baseArmor = 6,
    innateAbility = "evo_slardar_paragon_innate_t3",
    signatureAbility = "evo_slardar_t1_w",
    kitAbilities = {
        "evo_slardar_paragon_q_t3",
        "evo_slardar_paragon_w_t3",
        "evo_slardar_paragon_e_t3",
        "evo_slardar_paragon_d_t3",
        "evo_slardar_paragon_r",
        "evo_slardar_paragon_innate_t3"
    },
    kitAbilityLevel = 1
}}
return ____exports
