local ____lualib = require("lualib_bundle")
local Set = ____lualib.Set
local __TS__New = ____lualib.__TS__New
local __TS__ArrayIncludes = ____lualib.__TS__ArrayIncludes
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign
local __TS__ArrayIndexOf = ____lualib.__TS__ArrayIndexOf
local __TS__ArraySplice = ____lualib.__TS__ArraySplice
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["11"] = 36,["12"] = 1,["13"] = 1,["14"] = 2,["15"] = 2,["16"] = 2,["17"] = 2,["18"] = 269,["19"] = 270,["22"] = 272,["24"] = 273,["25"] = 273,["27"] = 274,["28"] = 275,["29"] = 275,["31"] = 276,["32"] = 277,["33"] = 277,["35"] = 278,["36"] = 278,["38"] = 279,["42"] = 273,["45"] = 283,["48"] = 285,["49"] = 286,["50"] = 287,["51"] = 289,["52"] = 290,["53"] = 291,["56"] = 293,["57"] = 294,["58"] = 295,["59"] = 295,["60"] = 295,["61"] = 295,["62"] = 295,["63"] = 295,["64"] = 295,["65"] = 296,["68"] = 14,["69"] = 14,["70"] = 14,["71"] = 14,["72"] = 14,["73"] = 14,["74"] = 14,["75"] = 14,["76"] = 14,["77"] = 14,["78"] = 14,["79"] = 14,["80"] = 14,["81"] = 14,["82"] = 14,["83"] = 14,["84"] = 14,["85"] = 14,["86"] = 14,["87"] = 14,["88"] = 14,["89"] = 36,["90"] = 43,["91"] = 43,["92"] = 43,["93"] = 43,["94"] = 43,["95"] = 43,["96"] = 43,["97"] = 43,["98"] = 43,["99"] = 43,["100"] = 43,["101"] = 55,["102"] = 55,["103"] = 55,["104"] = 55,["105"] = 55,["106"] = 55,["107"] = 55,["108"] = 55,["109"] = 55,["110"] = 55,["111"] = 55,["112"] = 55,["113"] = 55,["114"] = 69,["115"] = 69,["116"] = 69,["117"] = 69,["118"] = 69,["119"] = 69,["120"] = 69,["121"] = 69,["122"] = 69,["123"] = 69,["124"] = 69,["125"] = 81,["126"] = 82,["127"] = 83,["128"] = 84,["130"] = 86,["131"] = 86,["133"] = 87,["134"] = 88,["135"] = 88,["137"] = 89,["138"] = 89,["139"] = 89,["140"] = 89,["141"] = 89,["143"] = 90,["144"] = 91,["145"] = 91,["147"] = 93,["148"] = 94,["149"] = 94,["150"] = 95,["151"] = 95,["152"] = 96,["153"] = 96,["155"] = 98,["156"] = 99,["159"] = 102,["160"] = 102,["162"] = 103,["163"] = 104,["164"] = 104,["166"] = 105,["167"] = 106,["168"] = 106,["170"] = 107,["171"] = 107,["173"] = 108,["174"] = 108,["178"] = 102,["183"] = 86,["186"] = 112,["187"] = 113,["188"] = 113,["190"] = 114,["191"] = 114,["193"] = 115,["194"] = 115,["196"] = 116,["197"] = 116,["199"] = 117,["200"] = 81,["201"] = 120,["202"] = 121,["203"] = 122,["204"] = 122,["207"] = 124,["208"] = 120,["209"] = 127,["210"] = 128,["212"] = 129,["213"] = 129,["214"] = 130,["215"] = 131,["216"] = 131,["218"] = 129,["221"] = 133,["222"] = 127,["223"] = 136,["224"] = 141,["225"] = 143,["226"] = 144,["228"] = 147,["229"] = 148,["230"] = 149,["231"] = 150,["232"] = 151,["234"] = 153,["235"] = 154,["236"] = 155,["237"] = 156,["239"] = 159,["240"] = 160,["241"] = 161,["242"] = 162,["243"] = 163,["245"] = 165,["246"] = 166,["248"] = 168,["249"] = 169,["250"] = 170,["251"] = 171,["252"] = 172,["254"] = 174,["255"] = 175,["257"] = 177,["258"] = 178,["259"] = 179,["260"] = 180,["261"] = 181,["263"] = 183,["264"] = 184,["267"] = 187,["268"] = 188,["271"] = 192,["272"] = 193,["273"] = 194,["274"] = 195,["276"] = 198,["277"] = 199,["279"] = 201,["280"] = 202,["282"] = 204,["283"] = 205,["285"] = 207,["286"] = 208,["288"] = 211,["289"] = 212,["290"] = 213,["291"] = 213,["293"] = 214,["294"] = 214,["297"] = 217,["298"] = 218,["300"] = 219,["301"] = 219,["304"] = 220,["305"] = 220,["307"] = 221,["308"] = 222,["309"] = 222,["311"] = 223,["312"] = 224,["313"] = 225,["315"] = 227,["318"] = 220,["325"] = 232,["326"] = 136,["327"] = 235,["328"] = 236,["329"] = 237,["330"] = 239,["331"] = 240,["332"] = 241,["333"] = 242,["334"] = 243,["337"] = 246,["338"] = 247,["339"] = 248,["340"] = 249,["341"] = 250,["342"] = 251,["343"] = 251,["345"] = 253,["346"] = 254,["347"] = 255,["348"] = 255,["351"] = 257,["352"] = 258,["355"] = 266,["356"] = 235,["357"] = 300,["358"] = 301,["359"] = 302,["360"] = 303,["362"] = 305,["363"] = 306,["364"] = 307,["366"] = 309,["367"] = 309,["369"] = 310,["370"] = 311,["371"] = 300});
local ____exports = {}
local tryLockAndFortifyT5Slot, BOSS_GEM_POOL
local ____game_constants = require("data.game_constants")
local EVO_PLAYABLE_TEAMS = ____game_constants.EVO_PLAYABLE_TEAMS
local ____evo_boss_relics = require("items.boss.evo_boss_relics")
local GEM_CONFIG_BY_NAME = ____evo_boss_relics.GEM_CONFIG_BY_NAME
local applyFortificationToTarget = ____evo_boss_relics.applyFortificationToTarget
local isFortifiableCandidate = ____evo_boss_relics.isFortifiableCandidate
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
                    goto __continue75
                end
                local name = item:GetAbilityName()
                if not ____exports.BOSS_T5_ITEMS:has(name) then
                    goto __continue75
                end
                if runtime.lockedT5Items:has(name) or not isFortifiableCandidate(nil, item) then
                    goto __continue75
                end
                candidate = item
                break
            end
            ::__continue75::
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
    "item_assault"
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
local function countMainInventoryItems(self, unit)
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
                    goto __continue59
                end
                do
                    local slot = 0
                    while slot <= 5 do
                        do
                            local existing = unit:GetItemInSlot(slot)
                            if not existing or existing:IsNull() then
                                goto __continue61
                            end
                            local name = existing:GetAbilityName()
                            if name == "item_phase_boots" or runtime.lockedT5Items:has(name) or ____exports.BOSS_T5_ITEMS:has(name) then
                                goto __continue61
                            end
                            return __TS__ObjectAssign({}, opt, {replaces = name})
                        end
                        ::__continue61::
                        slot = slot + 1
                    end
                end
            end
            ::__continue59::
        end
    end
    return nil
end
function ____exports.tickBossAdaptiveItemizer(self, runtime, unit, now)
    local profile = ____exports.analyzeEnemyThreatProfile(nil)
    local nextOpt = pickNextAdaptivePurchase(nil, runtime, unit, profile)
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
            local ____runtime_purchasedItems_0 = runtime.purchasedItems
            ____runtime_purchasedItems_0[#____runtime_purchasedItems_0 + 1] = nextOpt.itemName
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
