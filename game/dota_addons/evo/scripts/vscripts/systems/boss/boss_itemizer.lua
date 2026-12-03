local ____lualib = require("lualib_bundle")
local Set = ____lualib.Set
local __TS__New = ____lualib.__TS__New
local __TS__ArrayIncludes = ____lualib.__TS__ArrayIncludes
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign
local __TS__ArrayIndexOf = ____lualib.__TS__ArrayIndexOf
local __TS__ArraySplice = ____lualib.__TS__ArraySplice
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["11"] = 40,["12"] = 1,["13"] = 1,["14"] = 2,["15"] = 2,["16"] = 2,["17"] = 2,["18"] = 131,["19"] = 132,["21"] = 133,["22"] = 133,["23"] = 134,["24"] = 135,["25"] = 135,["27"] = 133,["30"] = 137,["32"] = 218,["33"] = 223,["34"] = 224,["35"] = 225,["36"] = 225,["38"] = 226,["39"] = 226,["42"] = 229,["43"] = 230,["45"] = 231,["46"] = 231,["49"] = 232,["50"] = 232,["52"] = 233,["53"] = 234,["54"] = 234,["56"] = 235,["57"] = 237,["58"] = 242,["60"] = 244,["63"] = 232,["70"] = 249,["72"] = 352,["73"] = 353,["76"] = 355,["78"] = 356,["79"] = 356,["81"] = 357,["82"] = 358,["83"] = 358,["85"] = 359,["86"] = 360,["87"] = 360,["89"] = 361,["90"] = 361,["92"] = 362,["96"] = 356,["99"] = 366,["102"] = 368,["103"] = 369,["104"] = 370,["105"] = 372,["106"] = 373,["107"] = 374,["110"] = 376,["111"] = 377,["112"] = 378,["113"] = 378,["114"] = 378,["115"] = 378,["116"] = 378,["117"] = 378,["118"] = 378,["119"] = 379,["122"] = 14,["123"] = 14,["124"] = 14,["125"] = 14,["126"] = 14,["127"] = 14,["128"] = 14,["129"] = 14,["130"] = 14,["131"] = 14,["132"] = 14,["133"] = 14,["134"] = 14,["135"] = 14,["136"] = 14,["137"] = 14,["138"] = 14,["139"] = 14,["140"] = 14,["141"] = 14,["142"] = 14,["143"] = 14,["144"] = 14,["145"] = 14,["146"] = 14,["147"] = 40,["148"] = 47,["149"] = 47,["150"] = 47,["151"] = 47,["152"] = 47,["153"] = 47,["154"] = 47,["155"] = 47,["156"] = 47,["157"] = 47,["158"] = 47,["159"] = 59,["160"] = 59,["161"] = 59,["162"] = 59,["163"] = 59,["164"] = 59,["165"] = 59,["166"] = 59,["167"] = 59,["168"] = 59,["169"] = 59,["170"] = 59,["171"] = 59,["172"] = 73,["173"] = 73,["174"] = 73,["175"] = 73,["176"] = 73,["177"] = 73,["178"] = 73,["179"] = 73,["180"] = 73,["181"] = 73,["182"] = 73,["183"] = 85,["184"] = 86,["185"] = 87,["186"] = 88,["188"] = 90,["189"] = 90,["191"] = 91,["192"] = 92,["193"] = 92,["195"] = 93,["196"] = 93,["197"] = 93,["198"] = 93,["199"] = 93,["201"] = 94,["202"] = 95,["203"] = 95,["205"] = 97,["206"] = 98,["207"] = 98,["208"] = 99,["209"] = 99,["210"] = 100,["211"] = 100,["213"] = 102,["214"] = 103,["217"] = 106,["218"] = 106,["220"] = 107,["221"] = 108,["222"] = 108,["224"] = 109,["225"] = 110,["226"] = 110,["228"] = 111,["229"] = 111,["231"] = 112,["232"] = 112,["236"] = 106,["241"] = 90,["244"] = 116,["245"] = 117,["246"] = 117,["248"] = 118,["249"] = 118,["251"] = 119,["252"] = 119,["254"] = 120,["255"] = 120,["257"] = 121,["258"] = 85,["259"] = 124,["260"] = 125,["261"] = 126,["262"] = 126,["265"] = 128,["266"] = 124,["267"] = 140,["268"] = 145,["269"] = 147,["270"] = 148,["272"] = 151,["273"] = 152,["274"] = 153,["275"] = 154,["276"] = 155,["278"] = 157,["279"] = 158,["280"] = 159,["281"] = 160,["283"] = 163,["284"] = 164,["285"] = 165,["286"] = 166,["287"] = 167,["289"] = 169,["290"] = 170,["292"] = 172,["293"] = 173,["294"] = 174,["295"] = 175,["296"] = 176,["298"] = 178,["299"] = 179,["301"] = 181,["302"] = 182,["303"] = 183,["304"] = 184,["305"] = 185,["307"] = 187,["308"] = 188,["311"] = 191,["312"] = 192,["315"] = 196,["316"] = 197,["317"] = 198,["318"] = 199,["320"] = 202,["321"] = 203,["323"] = 205,["324"] = 206,["326"] = 208,["327"] = 209,["329"] = 211,["330"] = 212,["332"] = 215,["333"] = 140,["334"] = 252,["335"] = 257,["336"] = 258,["337"] = 260,["338"] = 261,["340"] = 264,["341"] = 265,["342"] = 266,["343"] = 267,["344"] = 268,["346"] = 270,["347"] = 271,["349"] = 273,["350"] = 274,["352"] = 276,["353"] = 277,["356"] = 280,["357"] = 281,["358"] = 282,["359"] = 283,["361"] = 285,["362"] = 286,["363"] = 287,["364"] = 288,["365"] = 289,["367"] = 291,["368"] = 292,["371"] = 296,["372"] = 297,["373"] = 298,["374"] = 299,["376"] = 302,["377"] = 303,["379"] = 305,["380"] = 306,["382"] = 308,["383"] = 309,["385"] = 312,["386"] = 252,["387"] = 315,["388"] = 316,["389"] = 318,["390"] = 318,["391"] = 319,["393"] = 320,["395"] = 317,["396"] = 322,["397"] = 323,["398"] = 324,["399"] = 325,["400"] = 326,["403"] = 329,["404"] = 330,["405"] = 331,["406"] = 332,["407"] = 333,["408"] = 334,["409"] = 334,["411"] = 336,["412"] = 337,["413"] = 338,["414"] = 338,["417"] = 340,["418"] = 341,["421"] = 349,["422"] = 315,["423"] = 383,["424"] = 384,["425"] = 385,["426"] = 386,["428"] = 388,["429"] = 389,["430"] = 390,["432"] = 392,["433"] = 392,["435"] = 393,["436"] = 394,["437"] = 383});
local ____exports = {}
local countMainInventoryItems, resolveAdaptivePlan, tryLockAndFortifyT5Slot, BOSS_GEM_POOL
local ____game_constants = require("data.game_constants")
local EVO_PLAYABLE_TEAMS = ____game_constants.EVO_PLAYABLE_TEAMS
local ____evo_boss_relics = require("items.boss.evo_boss_relics")
local GEM_CONFIG_BY_NAME = ____evo_boss_relics.GEM_CONFIG_BY_NAME
local applyFortificationToTarget = ____evo_boss_relics.applyFortificationToTarget
local isFortifiableCandidate = ____evo_boss_relics.isFortifiableCandidate
function countMainInventoryItems(self, unit)
    local count = 0
    do
        local slot = 0
        while slot <= 5 do
            local item = unit:GetItemInSlot(slot)
            if item and not item:IsNull() then
                count = count + 1
            end
            slot = slot + 1
        end
    end
    return count
end
function resolveAdaptivePlan(self, runtime, unit, plan)
    local usedSlots = countMainInventoryItems(nil, unit)
    for ____, opt in ipairs(plan) do
        if opt.replaces ~= nil then
            return opt
        end
        if usedSlots < 6 then
            return opt
        end
    end
    if usedSlots >= 6 then
        for ____, opt in ipairs(plan) do
            do
                if not opt.isT5 then
                    goto __continue60
                end
                do
                    local slot = 0
                    while slot <= 5 do
                        do
                            local existing = unit:GetItemInSlot(slot)
                            if not existing or existing:IsNull() then
                                goto __continue62
                            end
                            local name = existing:GetAbilityName()
                            if name == "item_phase_boots" or name == "item_power_treads" or runtime.lockedT5Items:has(name) or ____exports.BOSS_T5_ITEMS:has(name) then
                                goto __continue62
                            end
                            return __TS__ObjectAssign({}, opt, {replaces = name})
                        end
                        ::__continue62::
                        slot = slot + 1
                    end
                end
            end
            ::__continue60::
        end
    end
    return nil
end
function tryLockAndFortifyT5Slot(self, runtime, unit, now)
    if now < 300 or now - runtime.lastT5LockTime < 300 then
        return
    end
    local candidate
    do
        local slot = 0
        while slot <= 5 do
            do
                local item = unit:GetItemInSlot(slot)
                if not item or item:IsNull() or not IsValidEntity(item) then
                    goto __continue96
                end
                local name = item:GetAbilityName()
                if not ____exports.BOSS_T5_ITEMS:has(name) then
                    goto __continue96
                end
                if runtime.lockedT5Items:has(name) or not isFortifiableCandidate(nil, item) then
                    goto __continue96
                end
                candidate = item
                break
            end
            ::__continue96::
            slot = slot + 1
        end
    end
    if not candidate then
        return
    end
    runtime.lastT5LockTime = now
    local itemName = candidate:GetAbilityName()
    runtime.lockedT5Items:add(itemName)
    local gemName = BOSS_GEM_POOL[RandomInt(0, #BOSS_GEM_POOL - 1) + 1]
    local config = GEM_CONFIG_BY_NAME[gemName]
    if not config then
        return
    end
    local tempGem = CreateItem(gemName, nil, nil)
    if tempGem and not tempGem:IsNull() then
        applyFortificationToTarget(
            nil,
            unit,
            tempGem,
            candidate,
            config
        )
        UTIL_Remove(tempGem)
    end
end
____exports.BOSS_T5_ITEMS = __TS__New(Set, {
    "item_evo_grand_cross",
    "item_evo_reflect_shield",
    "item_evo_aegis_cloak",
    "item_evo_thors_hammer",
    "item_evo_scarlet_edge",
    "item_evo_ironclad_blink",
    "item_evo_phantom_blink",
    "item_evo_aether_blink",
    "item_evo_tetragrammaton",
    "item_evo_bloodsucker",
    "item_evo_battle_wrath",
    "item_evo_durandal",
    "item_evo_archmages_staff",
    "item_evo_solomons_grimoire",
    "item_abyssal_blade",
    "item_satanic",
    "item_heart",
    "item_skadi",
    "item_assault",
    "item_shivas_guard",
    "item_greater_crit",
    "item_hurricane_pike",
    "item_octarine_core"
})
BOSS_GEM_POOL = {"item_evo_gem_amber", "item_evo_gem_dark", "item_evo_gem_emerald", "item_evo_gem_solar"}
local TANK_ITEMS = __TS__New(Set, {
    "item_heart",
    "item_assault",
    "item_shivas_guard",
    "item_evo_reflect_shield",
    "item_evo_aegis_cloak",
    "item_evo_armor_plate",
    "item_evo_advanced_armor_plate",
    "item_vanguard",
    "item_crimson_guard"
})
local MAGE_ITEMS = __TS__New(Set, {
    "item_dagon",
    "item_dagon_5",
    "item_evo_durandal",
    "item_evo_archmages_staff",
    "item_evo_solomons_grimoire",
    "item_evo_bazerald",
    "item_evo_tome_of_gaben_newell",
    "item_sheepstick",
    "item_kaya",
    "item_octarine_core",
    "item_ethereal_blade"
})
local CARRY_ITEMS = __TS__New(Set, {
    "item_greater_crit",
    "item_butterfly",
    "item_monkey_king_bar",
    "item_evo_bloodsucker",
    "item_evo_bladedancer",
    "item_desolator",
    "item_satanic",
    "item_mjollnir",
    "item_bloodthorn"
})
function ____exports.analyzeEnemyThreatProfile(self)
    local tankScore = 0
    local mageScore = 0
    local carryScore = 0
    do
        local i = 0
        while i < DOTA_MAX_TEAM_PLAYERS do
            do
                local pid = i
                if not PlayerResource:IsValidPlayerID(pid) then
                    goto __continue3
                end
                if not __TS__ArrayIncludes(
                    EVO_PLAYABLE_TEAMS,
                    PlayerResource:GetTeam(pid)
                ) then
                    goto __continue3
                end
                local hero = PlayerResource:GetSelectedHeroEntity(pid)
                if not hero or hero:IsNull() or not IsValidEntity(hero) then
                    goto __continue3
                end
                local primary = hero:GetPrimaryAttribute()
                if primary == 0 then
                    tankScore = tankScore + 1
                elseif primary == 2 then
                    mageScore = mageScore + 1
                elseif primary == 1 then
                    carryScore = carryScore + 1
                end
                if hero:GetMaxHealth() >= 2400 or hero:GetPhysicalArmorValue(false) >= 18 then
                    tankScore = tankScore + 1.5
                end
                do
                    local slot = 0
                    while slot <= 5 do
                        do
                            local item = hero:GetItemInSlot(slot)
                            if not item or item:IsNull() then
                                goto __continue11
                            end
                            local name = item:GetAbilityName()
                            if TANK_ITEMS:has(name) then
                                tankScore = tankScore + 1.5
                            end
                            if MAGE_ITEMS:has(name) then
                                mageScore = mageScore + 1.5
                            end
                            if CARRY_ITEMS:has(name) then
                                carryScore = carryScore + 1.5
                            end
                        end
                        ::__continue11::
                        slot = slot + 1
                    end
                end
            end
            ::__continue3::
            i = i + 1
        end
    end
    local total = tankScore + mageScore + carryScore
    if total < 2 then
        return "BALANCED"
    end
    if mageScore >= tankScore and mageScore >= carryScore and mageScore >= 2.5 then
        return "MAGES"
    end
    if tankScore >= mageScore and tankScore >= carryScore and tankScore >= 2.5 then
        return "TANKS"
    end
    if carryScore >= tankScore and carryScore >= mageScore and carryScore >= 2.5 then
        return "CARRIES"
    end
    return "BALANCED"
end
local function hasItemOrUpgrade(self, unit, names)
    for ____, n in ipairs(names) do
        if unit:FindItemInInventory(n) ~= nil then
            return true
        end
    end
    return false
end
local function pickNextAdaptivePurchase(self, runtime, unit, profile)
    local plan = {}
    if not hasItemOrUpgrade(nil, unit, {"item_phase_boots"}) then
        plan[#plan + 1] = {itemName = "item_phase_boots", goldCost = 1500}
    end
    if runtime.playstyle == "GANKER" then
        if not hasItemOrUpgrade(nil, unit, {"item_blink", "item_evo_ironclad_blink"}) then
            plan[#plan + 1] = {itemName = "item_blink", goldCost = 2250}
        elseif unit:FindItemInInventory("item_blink") ~= nil then
            plan[#plan + 1] = {itemName = "item_evo_ironclad_blink", replaces = "item_blink", goldCost = 3000, isT5 = true}
        end
    elseif not hasItemOrUpgrade(nil, unit, {"item_echo_sabre", "item_evo_echo_axe"}) then
        plan[#plan + 1] = {itemName = "item_echo_sabre", goldCost = 2500}
    elseif unit:FindItemInInventory("item_echo_sabre") ~= nil then
        plan[#plan + 1] = {itemName = "item_evo_echo_axe", replaces = "item_echo_sabre", goldCost = 2200}
    end
    if profile == "MAGES" then
        if not hasItemOrUpgrade(nil, unit, {"item_black_king_bar", "item_evo_grand_cross"}) then
            plan[#plan + 1] = {itemName = "item_black_king_bar", goldCost = 4050}
        elseif unit:FindItemInInventory("item_black_king_bar") ~= nil then
            plan[#plan + 1] = {itemName = "item_evo_grand_cross", replaces = "item_black_king_bar", goldCost = 2800, isT5 = true}
        end
        if not hasItemOrUpgrade(nil, unit, {"item_evo_aegis_cloak"}) then
            plan[#plan + 1] = {itemName = "item_evo_aegis_cloak", goldCost = 4600, isT5 = true}
        end
    elseif profile == "TANKS" then
        if not hasItemOrUpgrade(nil, unit, {"item_evo_shieldbreaker", "item_evo_thors_hammer"}) then
            plan[#plan + 1] = {itemName = "item_evo_shieldbreaker", goldCost = 3200}
        elseif unit:FindItemInInventory("item_evo_shieldbreaker") ~= nil then
            plan[#plan + 1] = {itemName = "item_evo_thors_hammer", replaces = "item_evo_shieldbreaker", goldCost = 3200, isT5 = true}
        end
        if not hasItemOrUpgrade(nil, unit, {"item_evo_scarlet_edge"}) then
            plan[#plan + 1] = {itemName = "item_evo_scarlet_edge", goldCost = 5400, isT5 = true}
        end
    elseif profile == "CARRIES" then
        if not hasItemOrUpgrade(nil, unit, {"item_blade_mail", "item_evo_reflect_shield"}) then
            plan[#plan + 1] = {itemName = "item_blade_mail", goldCost = 2100}
        elseif unit:FindItemInInventory("item_blade_mail") ~= nil then
            plan[#plan + 1] = {itemName = "item_evo_reflect_shield", replaces = "item_blade_mail", goldCost = 4200, isT5 = true}
        end
        if not hasItemOrUpgrade(nil, unit, {"item_abyssal_blade"}) then
            plan[#plan + 1] = {itemName = "item_abyssal_blade", goldCost = 6250, isT5 = true}
        end
    else
        if not hasItemOrUpgrade(nil, unit, {"item_evo_tetragrammaton"}) then
            plan[#plan + 1] = {itemName = "item_evo_tetragrammaton", goldCost = 5600, isT5 = true}
        end
    end
    if not hasItemOrUpgrade(nil, unit, {"item_black_king_bar", "item_evo_grand_cross"}) then
        plan[#plan + 1] = {itemName = "item_black_king_bar", goldCost = 4050}
    elseif unit:FindItemInInventory("item_black_king_bar") ~= nil then
        plan[#plan + 1] = {itemName = "item_evo_grand_cross", replaces = "item_black_king_bar", goldCost = 2800, isT5 = true}
    end
    if not hasItemOrUpgrade(nil, unit, {"item_satanic", "item_evo_bloodsucker"}) then
        plan[#plan + 1] = {itemName = "item_evo_bloodsucker", goldCost = 5200, isT5 = true}
    end
    if not hasItemOrUpgrade(nil, unit, {"item_evo_thors_hammer"}) then
        plan[#plan + 1] = {itemName = "item_evo_thors_hammer", goldCost = 6200, isT5 = true}
    end
    if not hasItemOrUpgrade(nil, unit, {"item_heart"}) then
        plan[#plan + 1] = {itemName = "item_heart", goldCost = 5200, isT5 = true}
    end
    if not hasItemOrUpgrade(nil, unit, {"item_abyssal_blade"}) then
        plan[#plan + 1] = {itemName = "item_abyssal_blade", goldCost = 6250, isT5 = true}
    end
    return resolveAdaptivePlan(nil, runtime, unit, plan)
end
local function pickNevermoreAdaptivePurchase(self, runtime, unit, profile)
    local plan = {}
    local preferMagic = runtime.playstyle == "GANKER" or profile == "CARRIES"
    if not hasItemOrUpgrade(nil, unit, {"item_power_treads"}) then
        plan[#plan + 1] = {itemName = "item_power_treads", goldCost = 1400}
    end
    if preferMagic then
        if not hasItemOrUpgrade(nil, unit, {"item_blink", "item_evo_aether_blink", "item_evo_phantom_blink"}) then
            plan[#plan + 1] = {itemName = "item_blink", goldCost = 2250}
        elseif unit:FindItemInInventory("item_blink") ~= nil then
            plan[#plan + 1] = {itemName = "item_evo_aether_blink", replaces = "item_blink", goldCost = 3000, isT5 = true}
        end
        if not hasItemOrUpgrade(nil, unit, {"item_cyclone"}) then
            plan[#plan + 1] = {itemName = "item_cyclone", goldCost = 2725}
        end
        if not hasItemOrUpgrade(nil, unit, {"item_shivas_guard"}) then
            plan[#plan + 1] = {itemName = "item_shivas_guard", goldCost = 5175, isT5 = true}
        end
        if not hasItemOrUpgrade(nil, unit, {"item_evo_archmages_staff"}) then
            plan[#plan + 1] = {itemName = "item_evo_archmages_staff", goldCost = 5400, isT5 = true}
        end
    else
        if not hasItemOrUpgrade(nil, unit, {"item_dragon_lance", "item_hurricane_pike"}) then
            plan[#plan + 1] = {itemName = "item_dragon_lance", goldCost = 1900}
        elseif unit:FindItemInInventory("item_dragon_lance") ~= nil then
            plan[#plan + 1] = {itemName = "item_hurricane_pike", replaces = "item_dragon_lance", goldCost = 2550, isT5 = true}
        end
        if profile == "TANKS" then
            if not hasItemOrUpgrade(nil, unit, {"item_evo_shieldbreaker", "item_evo_thors_hammer"}) then
                plan[#plan + 1] = {itemName = "item_evo_shieldbreaker", goldCost = 3200}
            elseif unit:FindItemInInventory("item_evo_shieldbreaker") ~= nil then
                plan[#plan + 1] = {itemName = "item_evo_thors_hammer", replaces = "item_evo_shieldbreaker", goldCost = 3200, isT5 = true}
            end
        elseif profile == "MAGES" and not hasItemOrUpgrade(nil, unit, {"item_evo_aegis_cloak"}) then
            plan[#plan + 1] = {itemName = "item_evo_aegis_cloak", goldCost = 4600, isT5 = true}
        end
    end
    if not hasItemOrUpgrade(nil, unit, {"item_black_king_bar", "item_evo_grand_cross"}) then
        plan[#plan + 1] = {itemName = "item_black_king_bar", goldCost = 4050}
    elseif unit:FindItemInInventory("item_black_king_bar") ~= nil then
        plan[#plan + 1] = {itemName = "item_evo_grand_cross", replaces = "item_black_king_bar", goldCost = 2800, isT5 = true}
    end
    if not hasItemOrUpgrade(nil, unit, {"item_satanic", "item_evo_bloodsucker"}) then
        plan[#plan + 1] = {itemName = "item_evo_bloodsucker", goldCost = 5200, isT5 = true}
    end
    if not hasItemOrUpgrade(nil, unit, {"item_skadi"}) then
        plan[#plan + 1] = {itemName = "item_skadi", goldCost = 5300, isT5 = true}
    end
    if not hasItemOrUpgrade(nil, unit, {"item_greater_crit"}) then
        plan[#plan + 1] = {itemName = "item_greater_crit", goldCost = 5100, isT5 = true}
    end
    return resolveAdaptivePlan(nil, runtime, unit, plan)
end
function ____exports.tickBossAdaptiveItemizer(self, runtime, unit, now)
    local profile = ____exports.analyzeEnemyThreatProfile(nil)
    local ____temp_0
    if runtime.definition.id == "evo_boss_nevermore" then
        ____temp_0 = pickNevermoreAdaptivePurchase(nil, runtime, unit, profile)
    else
        ____temp_0 = pickNextAdaptivePurchase(nil, runtime, unit, profile)
    end
    local nextOpt = ____temp_0
    if nextOpt and runtime.gold >= nextOpt.goldCost then
        if nextOpt.replaces ~= nil then
            local oldItem = unit:FindItemInInventory(nextOpt.replaces)
            if oldItem and not oldItem:IsNull() then
                UTIL_Remove(oldItem)
            end
        end
        runtime.gold = runtime.gold - nextOpt.goldCost
        runtime.spentGold = runtime.spentGold + nextOpt.goldCost
        runtime.nextItemIndex = runtime.nextItemIndex + 1
        unit:AddItemByName(nextOpt.itemName)
        if not __TS__ArrayIncludes(runtime.purchasedItems, nextOpt.itemName) then
            local ____runtime_purchasedItems_1 = runtime.purchasedItems
            ____runtime_purchasedItems_1[#____runtime_purchasedItems_1 + 1] = nextOpt.itemName
        end
        if nextOpt.replaces ~= nil then
            local idx = __TS__ArrayIndexOf(runtime.purchasedItems, nextOpt.replaces)
            if idx ~= -1 then
                __TS__ArraySplice(runtime.purchasedItems, idx, 1)
            end
        end
        if IsInToolsMode() then
            GameRules:SendCustomMessage((((("[Evo] " .. runtime.definition.id) .. " (") .. profile) .. ") bought ") .. nextOpt.itemName, 0, 0)
        end
    end
    tryLockAndFortifyT5Slot(nil, runtime, unit, now)
end
function ____exports.ensureBossTpScroll(self, runtime, unit)
    local tpSlotItem = unit:GetItemInSlot(15)
    if tpSlotItem and not tpSlotItem:IsNull() and tpSlotItem:GetAbilityName() == "item_tpscroll" then
        return tpSlotItem
    end
    local existing = unit:FindItemInInventory("item_tpscroll")
    if existing and not existing:IsNull() then
        return existing
    end
    if runtime.gold < 100 then
        return nil
    end
    runtime.gold = runtime.gold - 100
    return unit:AddItemByName("item_tpscroll")
end
return ____exports
