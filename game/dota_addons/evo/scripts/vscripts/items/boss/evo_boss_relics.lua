local ____lualib = require("lualib_bundle")
local Set = ____lualib.Set
local __TS__New = ____lualib.__TS__New
local __TS__StringStartsWith = ____lualib.__TS__StringStartsWith
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["11"] = 1,["12"] = 1,["13"] = 1,["14"] = 2,["15"] = 2,["16"] = 2,["17"] = 27,["18"] = 27,["19"] = 27,["20"] = 27,["21"] = 27,["22"] = 27,["23"] = 27,["24"] = 27,["25"] = 27,["26"] = 27,["27"] = 27,["28"] = 27,["29"] = 27,["30"] = 27,["31"] = 27,["32"] = 27,["33"] = 27,["34"] = 27,["35"] = 27,["36"] = 27,["37"] = 27,["38"] = 27,["39"] = 27,["40"] = 27,["41"] = 27,["42"] = 27,["43"] = 27,["44"] = 27,["45"] = 27,["46"] = 27,["47"] = 27,["48"] = 27,["49"] = 27,["50"] = 27,["51"] = 27,["52"] = 27,["53"] = 27,["54"] = 27,["55"] = 27,["56"] = 27,["57"] = 27,["58"] = 27,["59"] = 27,["60"] = 27,["61"] = 27,["62"] = 27,["63"] = 27,["64"] = 27,["65"] = 27,["66"] = 27,["67"] = 27,["68"] = 27,["69"] = 27,["70"] = 27,["71"] = 82,["72"] = 82,["73"] = 82,["74"] = 82,["75"] = 82,["76"] = 82,["77"] = 82,["78"] = 90,["79"] = 94,["80"] = 94,["81"] = 94,["82"] = 94,["83"] = 94,["84"] = 94,["85"] = 93,["86"] = 95,["87"] = 95,["88"] = 95,["89"] = 95,["90"] = 95,["91"] = 95,["92"] = 90,["93"] = 99,["94"] = 103,["95"] = 103,["96"] = 103,["97"] = 103,["98"] = 103,["99"] = 103,["100"] = 102,["101"] = 104,["102"] = 104,["103"] = 104,["104"] = 104,["105"] = 104,["106"] = 104,["107"] = 99,["108"] = 108,["109"] = 112,["110"] = 112,["111"] = 112,["112"] = 112,["113"] = 112,["114"] = 112,["115"] = 111,["116"] = 113,["117"] = 113,["118"] = 113,["119"] = 113,["120"] = 113,["121"] = 113,["122"] = 108,["123"] = 117,["124"] = 121,["125"] = 121,["126"] = 121,["127"] = 121,["128"] = 121,["129"] = 121,["130"] = 120,["131"] = 122,["132"] = 122,["133"] = 122,["134"] = 122,["135"] = 122,["136"] = 122,["137"] = 122,["138"] = 117,["139"] = 126,["140"] = 130,["141"] = 130,["142"] = 130,["143"] = 130,["144"] = 130,["145"] = 130,["146"] = 130,["147"] = 129,["148"] = 131,["149"] = 131,["150"] = 131,["151"] = 131,["152"] = 131,["153"] = 131,["154"] = 131,["155"] = 129,["156"] = 132,["157"] = 132,["158"] = 132,["159"] = 132,["160"] = 132,["161"] = 132,["162"] = 132,["163"] = 129,["164"] = 133,["165"] = 133,["166"] = 133,["167"] = 133,["168"] = 133,["169"] = 133,["170"] = 133,["171"] = 129,["172"] = 134,["173"] = 134,["174"] = 134,["175"] = 134,["176"] = 134,["177"] = 134,["178"] = 134,["179"] = 129,["180"] = 126,["181"] = 138,["182"] = 138,["183"] = 138,["184"] = 138,["185"] = 138,["186"] = 138,["187"] = 138,["188"] = 147,["189"] = 149,["190"] = 150,["191"] = 149,["192"] = 153,["193"] = 154,["194"] = 154,["196"] = 155,["197"] = 156,["198"] = 153,["199"] = 159,["200"] = 160,["203"] = 161,["204"] = 159,["205"] = 164,["206"] = 165,["207"] = 165,["209"] = 166,["210"] = 166,["212"] = 167,["213"] = 167,["215"] = 168,["216"] = 168,["218"] = 169,["219"] = 169,["221"] = 170,["222"] = 170,["224"] = 172,["225"] = 173,["226"] = 173,["228"] = 175,["229"] = 180,["231"] = 183,["232"] = 164,["233"] = 186,["234"] = 187,["236"] = 188,["237"] = 188,["238"] = 189,["239"] = 190,["240"] = 191,["242"] = 188,["245"] = 194,["246"] = 186,["247"] = 197,["248"] = 198,["249"] = 199,["251"] = 201,["252"] = 201,["254"] = 202,["255"] = 203,["256"] = 203,["258"] = 204,["259"] = 205,["260"] = 206,["261"] = 207,["265"] = 201,["268"] = 211,["269"] = 197,["270"] = 214,["271"] = 215,["272"] = 219,["273"] = 220,["275"] = 222,["276"] = 223,["278"] = 214,["279"] = 227,["280"] = 228,["281"] = 229,["282"] = 230,["284"] = 232,["286"] = 227,["287"] = 236,["288"] = 237,["289"] = 238,["290"] = 239,["291"] = 240,["292"] = 241,["295"] = 244,["296"] = 236,["297"] = 247,["298"] = 253,["299"] = 254,["301"] = 257,["302"] = 258,["303"] = 259,["304"] = 260,["305"] = 261,["306"] = 262,["307"] = 263,["308"] = 264,["309"] = 265,["310"] = 266,["311"] = 267,["314"] = 271,["315"] = 271,["316"] = 271,["317"] = 271,["318"] = 271,["319"] = 271,["320"] = 272,["321"] = 273,["322"] = 275,["323"] = 276,["324"] = 277,["325"] = 277,["326"] = 277,["327"] = 277,["328"] = 277,["329"] = 278,["330"] = 279,["331"] = 247,["332"] = 282,["333"] = 283,["334"] = 284,["335"] = 284,["336"] = 284,["337"] = 284,["338"] = 284,["339"] = 284,["340"] = 284,["341"] = 285,["342"] = 286,["344"] = 282,["345"] = 290,["346"] = 291,["347"] = 292,["348"] = 293,["350"] = 296,["351"] = 297,["352"] = 298,["353"] = 299,["354"] = 300,["355"] = 301,["358"] = 305,["359"] = 290,["360"] = 308,["361"] = 315,["362"] = 316,["364"] = 317,["365"] = 317,["366"] = 318,["367"] = 319,["368"] = 320,["369"] = 321,["370"] = 322,["373"] = 317,["376"] = 327,["377"] = 328,["380"] = 329,["381"] = 331,["382"] = 332,["383"] = 333,["387"] = 338,["388"] = 339,["389"] = 339,["390"] = 339,["391"] = 339,["392"] = 339,["393"] = 344,["394"] = 344,["395"] = 344,["396"] = 344,["397"] = 344,["398"] = 344,["399"] = 344,["400"] = 308,["401"] = 347,["402"] = 348,["403"] = 347,["404"] = 348,["405"] = 348,["406"] = 347,["407"] = 348,["409"] = 348,["410"] = 350,["411"] = 350,["412"] = 350,["413"] = 351,["414"] = 352,["415"] = 351,["416"] = 355,["417"] = 356,["418"] = 356,["420"] = 357,["421"] = 359,["422"] = 365,["424"] = 367,["425"] = 355,["426"] = 370,["427"] = 371,["428"] = 370,["429"] = 374,["430"] = 375,["433"] = 376,["434"] = 377,["437"] = 378,["438"] = 379,["439"] = 380,["440"] = 381,["442"] = 383,["444"] = 374,["445"] = 388,["446"] = 389,["447"] = 388,["448"] = 389,["449"] = 390,["450"] = 391,["451"] = 390,["452"] = 389,["453"] = 388,["454"] = 389,["456"] = 389,["457"] = 395,["458"] = 396,["459"] = 395,["460"] = 396,["461"] = 397,["462"] = 398,["463"] = 397,["464"] = 396,["465"] = 395,["466"] = 396,["468"] = 396,["469"] = 402,["470"] = 403,["471"] = 402,["472"] = 403,["473"] = 404,["474"] = 405,["475"] = 404,["476"] = 403,["477"] = 402,["478"] = 403,["480"] = 403,["481"] = 409,["482"] = 410,["483"] = 409,["484"] = 410,["485"] = 411,["486"] = 412,["487"] = 411,["488"] = 410,["489"] = 409,["490"] = 410,["492"] = 410,["493"] = 416,["494"] = 417,["495"] = 416,["496"] = 417,["497"] = 418,["498"] = 419,["499"] = 418,["500"] = 417,["501"] = 416,["502"] = 417,["504"] = 417,["505"] = 423,["506"] = 424,["507"] = 423,["508"] = 424,["509"] = 425,["510"] = 426,["513"] = 427,["514"] = 428,["517"] = 430,["518"] = 431,["519"] = 432,["520"] = 432,["521"] = 433,["523"] = 434,["525"] = 432,["526"] = 435,["527"] = 435,["528"] = 436,["530"] = 437,["531"] = 437,["532"] = 437,["534"] = 437,["536"] = 437,["538"] = 435,["539"] = 439,["540"] = 440,["541"] = 442,["542"] = 443,["543"] = 445,["544"] = 445,["545"] = 447,["546"] = 448,["547"] = 449,["548"] = 449,["549"] = 449,["550"] = 449,["551"] = 449,["552"] = 449,["553"] = 449,["554"] = 449,["556"] = 451,["557"] = 452,["558"] = 453,["559"] = 454,["562"] = 457,["563"] = 445,["564"] = 445,["565"] = 445,["566"] = 425,["567"] = 424,["568"] = 423,["569"] = 424,["571"] = 424});
local ____exports = {}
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
    if not IsServer() then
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
    if not IsServer() then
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
