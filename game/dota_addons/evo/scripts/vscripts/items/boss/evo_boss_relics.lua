local ____lualib = require("lualib_bundle")
local Set = ____lualib.Set
local __TS__New = ____lualib.__TS__New
local __TS__StringStartsWith = ____lualib.__TS__StringStartsWith
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["11"] = 1,["12"] = 1,["13"] = 2,["14"] = 2,["15"] = 2,["16"] = 3,["17"] = 3,["18"] = 3,["19"] = 28,["20"] = 28,["21"] = 28,["22"] = 28,["23"] = 28,["24"] = 28,["25"] = 28,["26"] = 28,["27"] = 28,["28"] = 28,["29"] = 28,["30"] = 28,["31"] = 28,["32"] = 28,["33"] = 28,["34"] = 28,["35"] = 28,["36"] = 28,["37"] = 28,["38"] = 28,["39"] = 28,["40"] = 28,["41"] = 28,["42"] = 28,["43"] = 28,["44"] = 28,["45"] = 28,["46"] = 28,["47"] = 28,["48"] = 28,["49"] = 28,["50"] = 28,["51"] = 28,["52"] = 28,["53"] = 28,["54"] = 28,["55"] = 28,["56"] = 28,["57"] = 28,["58"] = 28,["59"] = 28,["60"] = 28,["61"] = 28,["62"] = 28,["63"] = 28,["64"] = 28,["65"] = 28,["66"] = 28,["67"] = 28,["68"] = 28,["69"] = 28,["70"] = 28,["71"] = 28,["72"] = 28,["73"] = 83,["74"] = 83,["75"] = 83,["76"] = 83,["77"] = 83,["78"] = 83,["79"] = 83,["80"] = 91,["81"] = 95,["82"] = 95,["83"] = 95,["84"] = 95,["85"] = 95,["86"] = 95,["87"] = 94,["88"] = 96,["89"] = 96,["90"] = 96,["91"] = 96,["92"] = 96,["93"] = 96,["94"] = 91,["95"] = 100,["96"] = 104,["97"] = 104,["98"] = 104,["99"] = 104,["100"] = 104,["101"] = 104,["102"] = 103,["103"] = 105,["104"] = 105,["105"] = 105,["106"] = 105,["107"] = 105,["108"] = 105,["109"] = 100,["110"] = 109,["111"] = 113,["112"] = 113,["113"] = 113,["114"] = 113,["115"] = 113,["116"] = 113,["117"] = 112,["118"] = 114,["119"] = 114,["120"] = 114,["121"] = 114,["122"] = 114,["123"] = 114,["124"] = 109,["125"] = 118,["126"] = 122,["127"] = 122,["128"] = 122,["129"] = 122,["130"] = 122,["131"] = 122,["132"] = 121,["133"] = 123,["134"] = 123,["135"] = 123,["136"] = 123,["137"] = 123,["138"] = 123,["139"] = 123,["140"] = 118,["141"] = 127,["142"] = 131,["143"] = 131,["144"] = 131,["145"] = 131,["146"] = 131,["147"] = 131,["148"] = 131,["149"] = 130,["150"] = 132,["151"] = 132,["152"] = 132,["153"] = 132,["154"] = 132,["155"] = 132,["156"] = 132,["157"] = 130,["158"] = 133,["159"] = 133,["160"] = 133,["161"] = 133,["162"] = 133,["163"] = 133,["164"] = 133,["165"] = 130,["166"] = 134,["167"] = 134,["168"] = 134,["169"] = 134,["170"] = 134,["171"] = 134,["172"] = 134,["173"] = 130,["174"] = 135,["175"] = 135,["176"] = 135,["177"] = 135,["178"] = 135,["179"] = 135,["180"] = 135,["181"] = 130,["182"] = 127,["183"] = 139,["184"] = 139,["185"] = 139,["186"] = 139,["187"] = 139,["188"] = 139,["189"] = 139,["190"] = 148,["191"] = 150,["192"] = 151,["193"] = 150,["194"] = 154,["195"] = 155,["196"] = 155,["198"] = 156,["199"] = 157,["200"] = 154,["201"] = 160,["202"] = 161,["205"] = 162,["206"] = 160,["207"] = 165,["208"] = 166,["209"] = 166,["211"] = 167,["212"] = 167,["214"] = 168,["215"] = 168,["217"] = 169,["218"] = 169,["220"] = 170,["221"] = 170,["223"] = 171,["224"] = 171,["226"] = 173,["227"] = 174,["228"] = 174,["230"] = 176,["231"] = 181,["233"] = 184,["234"] = 165,["235"] = 187,["236"] = 188,["238"] = 189,["239"] = 189,["240"] = 190,["241"] = 191,["242"] = 192,["244"] = 189,["247"] = 195,["248"] = 187,["249"] = 198,["250"] = 199,["251"] = 200,["253"] = 202,["254"] = 202,["256"] = 203,["257"] = 204,["258"] = 204,["260"] = 205,["261"] = 206,["262"] = 207,["263"] = 208,["267"] = 202,["270"] = 212,["271"] = 198,["272"] = 215,["273"] = 216,["274"] = 220,["275"] = 221,["277"] = 223,["278"] = 224,["280"] = 215,["281"] = 228,["282"] = 229,["283"] = 230,["284"] = 231,["286"] = 233,["288"] = 228,["289"] = 237,["290"] = 238,["291"] = 239,["292"] = 240,["293"] = 241,["294"] = 242,["297"] = 245,["298"] = 237,["299"] = 248,["300"] = 254,["301"] = 255,["303"] = 258,["304"] = 259,["305"] = 260,["306"] = 261,["307"] = 262,["308"] = 263,["309"] = 264,["310"] = 265,["311"] = 266,["312"] = 267,["313"] = 268,["316"] = 272,["317"] = 272,["318"] = 272,["319"] = 272,["320"] = 272,["321"] = 272,["322"] = 273,["323"] = 274,["324"] = 276,["325"] = 277,["326"] = 278,["327"] = 278,["328"] = 278,["329"] = 278,["330"] = 278,["331"] = 279,["332"] = 280,["333"] = 248,["334"] = 283,["335"] = 284,["336"] = 285,["337"] = 285,["338"] = 285,["339"] = 285,["340"] = 285,["341"] = 285,["342"] = 285,["343"] = 286,["344"] = 287,["346"] = 283,["347"] = 291,["348"] = 292,["349"] = 293,["350"] = 294,["352"] = 297,["353"] = 298,["354"] = 299,["355"] = 300,["356"] = 301,["357"] = 302,["360"] = 306,["361"] = 291,["362"] = 309,["363"] = 316,["364"] = 317,["366"] = 318,["367"] = 318,["368"] = 319,["369"] = 320,["370"] = 321,["371"] = 322,["372"] = 323,["375"] = 318,["378"] = 328,["379"] = 329,["382"] = 330,["383"] = 332,["384"] = 333,["385"] = 334,["389"] = 339,["390"] = 340,["391"] = 340,["392"] = 340,["393"] = 340,["394"] = 340,["395"] = 345,["396"] = 345,["397"] = 345,["398"] = 345,["399"] = 345,["400"] = 345,["401"] = 345,["402"] = 309,["403"] = 348,["404"] = 349,["405"] = 348,["406"] = 349,["407"] = 349,["408"] = 348,["409"] = 349,["411"] = 349,["412"] = 351,["413"] = 351,["414"] = 351,["415"] = 352,["416"] = 353,["417"] = 352,["418"] = 356,["419"] = 357,["420"] = 357,["422"] = 358,["423"] = 358,["425"] = 359,["426"] = 361,["427"] = 367,["429"] = 369,["430"] = 356,["431"] = 372,["432"] = 373,["433"] = 372,["434"] = 376,["435"] = 377,["438"] = 378,["439"] = 379,["442"] = 380,["443"] = 381,["444"] = 382,["445"] = 383,["447"] = 385,["449"] = 376,["450"] = 390,["451"] = 391,["452"] = 390,["453"] = 391,["454"] = 392,["455"] = 393,["456"] = 392,["457"] = 391,["458"] = 390,["459"] = 391,["461"] = 391,["462"] = 397,["463"] = 398,["464"] = 397,["465"] = 398,["466"] = 399,["467"] = 400,["468"] = 399,["469"] = 398,["470"] = 397,["471"] = 398,["473"] = 398,["474"] = 404,["475"] = 405,["476"] = 404,["477"] = 405,["478"] = 406,["479"] = 407,["480"] = 406,["481"] = 405,["482"] = 404,["483"] = 405,["485"] = 405,["486"] = 411,["487"] = 412,["488"] = 411,["489"] = 412,["490"] = 413,["491"] = 414,["492"] = 413,["493"] = 412,["494"] = 411,["495"] = 412,["497"] = 412,["498"] = 418,["499"] = 419,["500"] = 418,["501"] = 419,["502"] = 420,["503"] = 421,["504"] = 420,["505"] = 419,["506"] = 418,["507"] = 419,["509"] = 419,["510"] = 425,["511"] = 426,["512"] = 425,["513"] = 426,["514"] = 427,["515"] = 428,["518"] = 429,["519"] = 430,["522"] = 432,["523"] = 433,["524"] = 434,["525"] = 434,["526"] = 435,["528"] = 436,["530"] = 434,["531"] = 437,["532"] = 437,["533"] = 438,["535"] = 439,["536"] = 439,["537"] = 439,["539"] = 439,["541"] = 439,["543"] = 437,["544"] = 441,["545"] = 442,["546"] = 442,["547"] = 442,["548"] = 442,["549"] = 443,["550"] = 444,["551"] = 445,["552"] = 446,["553"] = 447,["554"] = 448,["555"] = 450,["556"] = 451,["557"] = 452,["558"] = 453,["559"] = 454,["561"] = 456,["562"] = 457,["563"] = 457,["564"] = 457,["565"] = 457,["566"] = 457,["567"] = 457,["568"] = 457,["571"] = 461,["572"] = 462,["573"] = 464,["574"] = 465,["575"] = 467,["576"] = 467,["577"] = 469,["578"] = 470,["579"] = 471,["580"] = 471,["581"] = 471,["582"] = 471,["583"] = 471,["584"] = 471,["585"] = 471,["586"] = 471,["588"] = 473,["589"] = 474,["590"] = 475,["591"] = 476,["594"] = 479,["595"] = 467,["596"] = 467,["597"] = 467,["598"] = 427,["599"] = 426,["600"] = 425,["601"] = 426,["603"] = 426});
local ____exports = {}
local ____game_constants = require("data.game_constants")
local EVO_CONSTANTS = ____game_constants.EVO_CONSTANTS
local ____dota_ts_adapter = require("lib.dota_ts_adapter")
local BaseItem = ____dota_ts_adapter.BaseItem
local registerItem = ____dota_ts_adapter.registerItem
local ____item_helpers = require("items.item_helpers")
local EvoItemStateStore = ____item_helpers.EvoItemStateStore
local isValidUnit = ____item_helpers.isValidUnit
local EXCLUDED_FORTIFY_ITEMS = __TS__New(Set, {
    "item_evo_relic_mask",
    "item_evo_gem_amber",
    "item_evo_gem_dark",
    "item_evo_gem_emerald",
    "item_evo_gem_solar",
    "item_evo_grand_magus_core",
    "item_evo_boss_reward_chest",
    "item_evo_boss_core_alpha",
    "item_evo_boss_core_beta",
    "item_awful_mask_lua",
    "item_demons_claw_lua",
    "item_ring_of_the_void_lua",
    "item_aegis",
    "item_cheese",
    "item_refresher_shard",
    "item_roshans_banner",
    "item_aghanims_shard",
    "item_aghanims_shard_roshan",
    "item_ultimate_scepter_roshan",
    "item_tpscroll",
    "item_bottle",
    "item_gem",
    "item_smoke_of_deceit",
    "item_dust",
    "item_ward_observer",
    "item_ward_sentry",
    "item_ward_dispenser",
    "item_tango",
    "item_tango_single",
    "item_clarity",
    "item_flask",
    "item_enchanted_mango",
    "item_faerie_fire",
    "item_blood_grenade",
    "item_royal_jelly",
    "item_experience_tome",
    "item_tome_of_knowledge",
    "item_spellshop_sell_lua",
    "item_famango",
    "item_great_famango",
    "item_greater_famango",
    "item_block_of_cheese",
    "item_repair_kit",
    "item_courier",
    "item_flying_courier",
    "item_tier1_token",
    "item_tier2_token",
    "item_tier3_token",
    "item_tier4_token",
    "item_tier5_token",
    "item_madstone_bundle",
    "item_rapier"
})
local CHEST_REWARDS = {
    {itemName = "item_evo_gem_amber", displayName = "Amber Inlay Gem", weight = 235, isElite = false},
    {itemName = "item_evo_gem_dark", displayName = "Dark Inlay Gem", weight = 235, isElite = false},
    {itemName = "item_evo_gem_emerald", displayName = "Emerald Inlay Gem", weight = 235, isElite = false},
    {itemName = "item_evo_gem_solar", displayName = "Solar Inlay Gem", weight = 235, isElite = false},
    {itemName = "item_evo_grand_magus_core", displayName = "Grand Magus Core", weight = 60, isElite = true}
}
local AMBER_GEM_CONFIG = {displayName = "Amber Inlay Gem", soundName = "Item.MoonShard.Consume", stats = {{
    key = "bonus_health",
    minKey = "min_health",
    maxKey = "max_health",
    defaultMin = 180,
    defaultMax = 320,
    label = "Health"
}, {
    key = "bonus_armor",
    minKey = "min_armor",
    maxKey = "max_armor",
    defaultMin = 4,
    defaultMax = 8,
    label = "Armor"
}}}
local DARK_GEM_CONFIG = {displayName = "Dark Inlay Gem", soundName = "Item.MoonShard.Consume", stats = {{
    key = "bonus_damage",
    minKey = "min_damage",
    maxKey = "max_damage",
    defaultMin = 18,
    defaultMax = 34,
    label = "Damage"
}, {
    key = "bonus_attack_speed",
    minKey = "min_attack_speed",
    maxKey = "max_attack_speed",
    defaultMin = 15,
    defaultMax = 30,
    label = "Attack Speed"
}}}
local EMERALD_GEM_CONFIG = {displayName = "Emerald Inlay Gem", soundName = "Item.MoonShard.Consume", stats = {{
    key = "bonus_agi",
    minKey = "min_agi",
    maxKey = "max_agi",
    defaultMin = 10,
    defaultMax = 18,
    label = "Agility"
}, {
    key = "bonus_move_speed",
    minKey = "min_move_speed",
    maxKey = "max_move_speed",
    defaultMin = 15,
    defaultMax = 25,
    label = "Move Speed"
}}}
local SOLAR_GEM_CONFIG = {displayName = "Solar Inlay Gem", soundName = "Item.MoonShard.Consume", stats = {{
    key = "bonus_int",
    minKey = "min_int",
    maxKey = "max_int",
    defaultMin = 10,
    defaultMax = 18,
    label = "Intelligence"
}, {
    key = "bonus_spell_amp",
    minKey = "min_spell_amp",
    maxKey = "max_spell_amp",
    defaultMin = 5,
    defaultMax = 10,
    label = "Spell Amp",
    suffix = "%"
}}}
local GRAND_MAGUS_CORE_CONFIG = {displayName = "Grand Magus Core", soundName = "DOTA_Item.Refresher.Activate", stats = {
    {
        key = "bonus_str",
        minKey = "min_str",
        maxKey = "max_str",
        defaultMin = 14,
        defaultMax = 22,
        label = "Strength"
    },
    {
        key = "bonus_agi",
        minKey = "min_agi",
        maxKey = "max_agi",
        defaultMin = 14,
        defaultMax = 22,
        label = "Agility"
    },
    {
        key = "bonus_int",
        minKey = "min_int",
        maxKey = "max_int",
        defaultMin = 14,
        defaultMax = 22,
        label = "Intelligence"
    },
    {
        key = "bonus_damage",
        minKey = "min_damage",
        maxKey = "max_damage",
        defaultMin = 30,
        defaultMax = 50,
        label = "Damage"
    },
    {
        key = "bonus_health",
        minKey = "min_health",
        maxKey = "max_health",
        defaultMin = 300,
        defaultMax = 500,
        label = "Health"
    }
}}
____exports.GEM_CONFIG_BY_NAME = {
    item_evo_gem_amber = AMBER_GEM_CONFIG,
    item_evo_gem_dark = DARK_GEM_CONFIG,
    item_evo_gem_emerald = EMERALD_GEM_CONFIG,
    item_evo_gem_solar = SOLAR_GEM_CONFIG,
    item_evo_grand_magus_core = GRAND_MAGUS_CORE_CONFIG
}
local openerHost = _G
function ____exports.registerGemSocketOpener(self, opener)
    openerHost.__evoGemSocketOpener = opener
end
local function readSpecialValue(self, ability, key, fallback)
    if not ability or ability:IsNull() then
        return fallback
    end
    local val = ability:GetSpecialValueFor(key)
    return val ~= 0 and val or fallback
end
local function consumeSingleItemUse(self, _caster, item)
    if not item or item:IsNull() or not IsValidEntity(item) then
        return
    end
    item:SpendCharge(0.01)
end
function ____exports.isFortifiableCandidate(self, item, selfItem)
    if not item or item:IsNull() or not IsValidEntity(item) then
        return false
    end
    if selfItem ~= nil and item == selfItem then
        return false
    end
    if EvoItemStateStore:isItemFortified(item) then
        return false
    end
    if not item:IsPermanent() or item:IsStackable() then
        return false
    end
    if item:IsRecipe() then
        return false
    end
    if item:IsActiveNeutral() then
        return false
    end
    local name = item:GetAbilityName()
    if EXCLUDED_FORTIFY_ITEMS:has(name) then
        return false
    end
    if __TS__StringStartsWith(name, "item_recipe_") or __TS__StringStartsWith(name, "item_evo_gem_") or __TS__StringStartsWith(name, "item_evo_boss_") or __TS__StringStartsWith(name, "item_evo_relic_") then
        return false
    end
    return true
end
function ____exports.getFortifiableCandidates(self, caster, selfItem)
    local candidates = {}
    do
        local slot = 0
        while slot <= 5 do
            local slotItem = caster:GetItemInSlot(slot)
            if ____exports.isFortifiableCandidate(nil, slotItem, selfItem) then
                candidates[#candidates + 1] = slotItem
            end
            slot = slot + 1
        end
    end
    return candidates
end
local function findBestFortifiableTarget(self, caster, selfItem)
    local bestItem
    local bestCost = -1
    do
        local slot = 0
        while slot <= 5 do
            do
                local slotItem = caster:GetItemInSlot(slot)
                if not ____exports.isFortifiableCandidate(nil, slotItem, selfItem) then
                    goto __continue20
                end
                local cost = slotItem:GetCost()
                if cost > bestCost then
                    bestCost = cost
                    bestItem = slotItem
                end
            end
            ::__continue20::
            slot = slot + 1
        end
    end
    return bestItem
end
function ____exports.lockFortifiedItem(self, targetItem)
    local lockable = targetItem
    if lockable.SetSellable ~= nil then
        lockable:SetSellable(false)
    end
    if lockable.SetDroppable ~= nil then
        lockable:SetDroppable(false)
    end
end
local function refreshFortifiedModifier(self, caster)
    local existing = caster:FindModifierByName("modifier_evo_fortified_bonus")
    if existing and not existing:IsNull() then
        existing:ForceRefresh()
    else
        caster:AddNewModifier(caster, nil, "modifier_evo_fortified_bonus", {})
    end
end
local function notifyFail(self, caster, message)
    local playerId = caster:GetPlayerOwnerID()
    if PlayerResource:IsValidPlayerID(playerId) then
        local player = PlayerResource:GetPlayer(playerId)
        if player and not player:IsNull() then
            EmitSoundOnClient("General.CastFail_InvalidTarget_Hero", player)
        end
    end
    GameRules:SendCustomMessage(message, 0, 0)
end
function ____exports.applyFortificationToTarget(self, caster, gemItem, targetItem, config)
    if not ____exports.isFortifiableCandidate(nil, targetItem, gemItem) then
        return false
    end
    local bonuses = {}
    local summaryParts = {}
    for ____, spec in ipairs(config.stats) do
        local minVal = math.floor(readSpecialValue(nil, gemItem, spec.minKey, spec.defaultMin))
        local maxVal = math.floor(readSpecialValue(nil, gemItem, spec.maxKey, spec.defaultMax))
        local low = math.min(minVal, maxVal)
        local high = math.max(minVal, maxVal)
        local rolled = RandomInt(low, high)
        if rolled > 0 then
            bonuses[spec.key] = rolled
            summaryParts[#summaryParts + 1] = ((("+" .. tostring(rolled)) .. (spec.suffix or "")) .. " ") .. spec.label
        end
    end
    EvoItemStateStore:fortifyItem(
        targetItem,
        bonuses,
        gemItem:GetAbilityName(),
        config.displayName
    )
    ____exports.lockFortifiedItem(nil, targetItem)
    refreshFortifiedModifier(nil, caster)
    caster:EmitSound(config.soundName)
    local targetName = targetItem:GetAbilityName()
    GameRules:SendCustomMessage(
        (((("[Evo] " .. config.displayName) .. " fortified ") .. targetName) .. ": ") .. table.concat(summaryParts, ", "),
        0,
        0
    )
    consumeSingleItemUse(nil, caster, gemItem)
    return true
end
local function applyFortificationGem(self, caster, gemItem, config)
    local targetItem = findBestFortifiableTarget(nil, caster, gemItem)
    if not targetItem or not ____exports.applyFortificationToTarget(
        nil,
        caster,
        gemItem,
        targetItem,
        config
    ) then
        gemItem:EndCooldown()
        notifyFail(nil, caster, "[Evo] No eligible unfortified permanent item found in main inventory slots.")
    end
end
local function rollChestReward(self)
    local totalWeight = 0
    for ____, entry in ipairs(CHEST_REWARDS) do
        totalWeight = totalWeight + entry.weight
    end
    local roll = RandomInt(1, totalWeight)
    local cumulative = 0
    for ____, entry in ipairs(CHEST_REWARDS) do
        cumulative = cumulative + entry.weight
        if roll <= cumulative then
            return entry
        end
    end
    return CHEST_REWARDS[1]
end
local function grantChestReward(self, caster, itemName, ownerPlayer, purchaser, origin)
    local maxSlot = caster:IsHero() and 8 or 5
    local hasEmptySlot = false
    do
        local slot = 0
        while slot <= maxSlot do
            local slotItem = caster:GetItemInSlot(slot)
            if not slotItem or slotItem:IsNull() or not IsValidEntity(slotItem) then
                hasEmptySlot = true
            elseif slotItem:GetAbilityName() == itemName and slotItem:IsStackable() then
                slotItem:SetCurrentCharges(slotItem:GetCurrentCharges() + 1)
                return
            end
            slot = slot + 1
        end
    end
    local created = CreateItem(itemName, ownerPlayer, purchaser)
    if not created or created:IsNull() or not IsValidEntity(created) then
        return
    end
    created:SetPurchaseTime(0)
    if hasEmptySlot then
        caster:AddItem(created)
        if created:GetParent() == caster then
            return
        end
    end
    CreateItemOnPositionSync(origin, created)
    local dropPos = Vector(
        origin.x + RandomFloat(-80, 80),
        origin.y + RandomFloat(-80, 80),
        origin.z
    )
    created:LaunchLoot(
        false,
        180,
        0.45,
        dropPos,
        nil
    )
end
____exports.item_evo_relic_mask = __TS__Class()
local item_evo_relic_mask = ____exports.item_evo_relic_mask
item_evo_relic_mask.name = "item_evo_relic_mask"
__TS__ClassExtends(item_evo_relic_mask, BaseItem)
item_evo_relic_mask = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_relic_mask")},
    item_evo_relic_mask
)
____exports.item_evo_relic_mask = item_evo_relic_mask
local EvoFortificationGemBase = __TS__Class()
EvoFortificationGemBase.name = "EvoFortificationGemBase"
__TS__ClassExtends(EvoFortificationGemBase, BaseItem)
function EvoFortificationGemBase.prototype.getGemConfig(self)
    return AMBER_GEM_CONFIG
end
function EvoFortificationGemBase.prototype.CastFilterResult(self)
    if not IsServer() then
        return 0
    end
    if not EVO_CONSTANTS.ENABLE_GEM_FORTIFICATION then
        return 23
    end
    local caster = self:GetCaster()
    if not isValidUnit(nil, caster) or caster:IsIllusion() or not caster:IsAlive() or not caster:HasInventory() or not findBestFortifiableTarget(nil, caster, self) then
        return 23
    end
    return 0
end
function EvoFortificationGemBase.prototype.GetCustomCastError(self)
    return "#evo_gem_no_fortifiable_item"
end
function EvoFortificationGemBase.prototype.OnSpellStart(self)
    if not IsServer() or not EVO_CONSTANTS.ENABLE_GEM_FORTIFICATION then
        return
    end
    local caster = self:GetCaster()
    if not isValidUnit(nil, caster) or caster:IsIllusion() or not caster:IsAlive() or not caster:HasInventory() then
        return
    end
    local config = self:getGemConfig()
    local opener = openerHost.__evoGemSocketOpener
    if opener then
        opener(nil, caster, self, config)
    else
        applyFortificationGem(nil, caster, self, config)
    end
end
____exports.item_evo_gem_amber = __TS__Class()
local item_evo_gem_amber = ____exports.item_evo_gem_amber
item_evo_gem_amber.name = "item_evo_gem_amber"
__TS__ClassExtends(item_evo_gem_amber, EvoFortificationGemBase)
function item_evo_gem_amber.prototype.getGemConfig(self)
    return AMBER_GEM_CONFIG
end
item_evo_gem_amber = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_gem_amber")},
    item_evo_gem_amber
)
____exports.item_evo_gem_amber = item_evo_gem_amber
____exports.item_evo_gem_dark = __TS__Class()
local item_evo_gem_dark = ____exports.item_evo_gem_dark
item_evo_gem_dark.name = "item_evo_gem_dark"
__TS__ClassExtends(item_evo_gem_dark, EvoFortificationGemBase)
function item_evo_gem_dark.prototype.getGemConfig(self)
    return DARK_GEM_CONFIG
end
item_evo_gem_dark = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_gem_dark")},
    item_evo_gem_dark
)
____exports.item_evo_gem_dark = item_evo_gem_dark
____exports.item_evo_gem_emerald = __TS__Class()
local item_evo_gem_emerald = ____exports.item_evo_gem_emerald
item_evo_gem_emerald.name = "item_evo_gem_emerald"
__TS__ClassExtends(item_evo_gem_emerald, EvoFortificationGemBase)
function item_evo_gem_emerald.prototype.getGemConfig(self)
    return EMERALD_GEM_CONFIG
end
item_evo_gem_emerald = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_gem_emerald")},
    item_evo_gem_emerald
)
____exports.item_evo_gem_emerald = item_evo_gem_emerald
____exports.item_evo_gem_solar = __TS__Class()
local item_evo_gem_solar = ____exports.item_evo_gem_solar
item_evo_gem_solar.name = "item_evo_gem_solar"
__TS__ClassExtends(item_evo_gem_solar, EvoFortificationGemBase)
function item_evo_gem_solar.prototype.getGemConfig(self)
    return SOLAR_GEM_CONFIG
end
item_evo_gem_solar = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_gem_solar")},
    item_evo_gem_solar
)
____exports.item_evo_gem_solar = item_evo_gem_solar
____exports.item_evo_grand_magus_core = __TS__Class()
local item_evo_grand_magus_core = ____exports.item_evo_grand_magus_core
item_evo_grand_magus_core.name = "item_evo_grand_magus_core"
__TS__ClassExtends(item_evo_grand_magus_core, EvoFortificationGemBase)
function item_evo_grand_magus_core.prototype.getGemConfig(self)
    return GRAND_MAGUS_CORE_CONFIG
end
item_evo_grand_magus_core = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_grand_magus_core")},
    item_evo_grand_magus_core
)
____exports.item_evo_grand_magus_core = item_evo_grand_magus_core
____exports.item_evo_boss_reward_chest = __TS__Class()
local item_evo_boss_reward_chest = ____exports.item_evo_boss_reward_chest
item_evo_boss_reward_chest.name = "item_evo_boss_reward_chest"
__TS__ClassExtends(item_evo_boss_reward_chest, BaseItem)
function item_evo_boss_reward_chest.prototype.OnSpellStart(self)
    if not IsServer() or not EVO_CONSTANTS.ENABLE_GEM_FORTIFICATION then
        return
    end
    local caster = self:GetCaster()
    if not isValidUnit(nil, caster) or caster:IsIllusion() or not caster:IsAlive() or not caster:HasInventory() then
        return
    end
    local origin = caster:GetAbsOrigin()
    local playerId = caster:GetPlayerOwnerID()
    local ____PlayerResource_IsValidPlayerID_result_0
    if PlayerResource:IsValidPlayerID(playerId) then
        ____PlayerResource_IsValidPlayerID_result_0 = PlayerResource:GetPlayer(playerId)
    else
        ____PlayerResource_IsValidPlayerID_result_0 = nil
    end
    local ownerPlayer = ____PlayerResource_IsValidPlayerID_result_0
    local ____caster_IsHero_result_2
    if caster:IsHero() then
        ____caster_IsHero_result_2 = caster
    else
        local ____PlayerResource_IsValidPlayerID_result_1
        if PlayerResource:IsValidPlayerID(playerId) then
            ____PlayerResource_IsValidPlayerID_result_1 = PlayerResource:GetSelectedHeroEntity(playerId)
        else
            ____PlayerResource_IsValidPlayerID_result_1 = nil
        end
        ____caster_IsHero_result_2 = ____PlayerResource_IsValidPlayerID_result_1
    end
    local purchaser = ____caster_IsHero_result_2
    if not EVO_CONSTANTS.ENABLE_GEM_FORTIFICATION then
        local minutes = math.max(
            0,
            GameRules:GetDOTATime(false, false) / 60
        )
        local progress = math.min(1, minutes / EVO_CONSTANTS.BOSS_CHEST_GOLD_SCALE_MINUTES)
        local spread = 100
        local span = math.max(0, EVO_CONSTANTS.BOSS_CHEST_GOLD_MAX - EVO_CONSTANTS.BOSS_CHEST_GOLD_MIN - spread)
        local minRoll = math.floor(EVO_CONSTANTS.BOSS_CHEST_GOLD_MIN + progress * span + 0.5)
        local maxRoll = math.min(EVO_CONSTANTS.BOSS_CHEST_GOLD_MAX, minRoll + spread)
        local goldReward = RandomInt(minRoll, maxRoll)
        consumeSingleItemUse(nil, caster, self)
        if purchaser and isValidUnit(nil, purchaser) then
            purchaser:ModifyGold(goldReward, true, 17)
        elseif PlayerResource:IsValidPlayerID(playerId) then
            PlayerResource:ModifyGold(playerId, goldReward, true, 17)
        end
        caster:EmitSound("General.CoinsBig")
        SendOverheadEventMessage(
            nil,
            0,
            caster,
            goldReward,
            nil
        )
        return
    end
    local reward = rollChestReward(nil)
    consumeSingleItemUse(nil, caster, self)
    caster:EmitSound(reward.isElite and "DOTA_Item.Refresher.Activate" or "General.RunePickUp")
    GameRules:SendCustomMessage(("[Evo] Boss Reward Chest opened: received " .. reward.displayName) .. "!", 0, 0)
    GameRules:GetGameModeEntity():SetContextThink(
        DoUniqueString("EvoBossChestGrant"),
        function()
            if isValidUnit(nil, caster) and caster:HasInventory() then
                grantChestReward(
                    nil,
                    caster,
                    reward.itemName,
                    ownerPlayer,
                    purchaser,
                    caster:GetAbsOrigin()
                )
            else
                local created = CreateItem(reward.itemName, ownerPlayer, purchaser)
                if created and not created:IsNull() and IsValidEntity(created) then
                    created:SetPurchaseTime(0)
                    CreateItemOnPositionSync(origin, created)
                end
            end
            return nil
        end,
        0.03
    )
end
item_evo_boss_reward_chest = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_boss_reward_chest")},
    item_evo_boss_reward_chest
)
____exports.item_evo_boss_reward_chest = item_evo_boss_reward_chest
return ____exports
