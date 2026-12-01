local ____lualib = require("lualib_bundle")
local Set = ____lualib.Set
local __TS__New = ____lualib.__TS__New
local __TS__StringStartsWith = ____lualib.__TS__StringStartsWith
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["11"] = 1,["12"] = 1,["13"] = 1,["14"] = 2,["15"] = 2,["16"] = 2,["17"] = 27,["18"] = 27,["19"] = 27,["20"] = 27,["21"] = 27,["22"] = 27,["23"] = 27,["24"] = 27,["25"] = 27,["26"] = 27,["27"] = 27,["28"] = 27,["29"] = 27,["30"] = 27,["31"] = 27,["32"] = 27,["33"] = 27,["34"] = 27,["35"] = 27,["36"] = 27,["37"] = 27,["38"] = 27,["39"] = 27,["40"] = 27,["41"] = 27,["42"] = 27,["43"] = 27,["44"] = 27,["45"] = 27,["46"] = 27,["47"] = 27,["48"] = 27,["49"] = 27,["50"] = 27,["51"] = 27,["52"] = 27,["53"] = 27,["54"] = 27,["55"] = 27,["56"] = 27,["57"] = 27,["58"] = 27,["59"] = 27,["60"] = 27,["61"] = 27,["62"] = 27,["63"] = 27,["64"] = 27,["65"] = 27,["66"] = 27,["67"] = 27,["68"] = 27,["69"] = 27,["70"] = 27,["71"] = 82,["72"] = 82,["73"] = 82,["74"] = 82,["75"] = 82,["76"] = 82,["77"] = 82,["78"] = 90,["79"] = 94,["80"] = 94,["81"] = 94,["82"] = 94,["83"] = 94,["84"] = 94,["85"] = 93,["86"] = 95,["87"] = 95,["88"] = 95,["89"] = 95,["90"] = 95,["91"] = 95,["92"] = 90,["93"] = 99,["94"] = 103,["95"] = 103,["96"] = 103,["97"] = 103,["98"] = 103,["99"] = 103,["100"] = 102,["101"] = 104,["102"] = 104,["103"] = 104,["104"] = 104,["105"] = 104,["106"] = 104,["107"] = 99,["108"] = 108,["109"] = 112,["110"] = 112,["111"] = 112,["112"] = 112,["113"] = 112,["114"] = 112,["115"] = 111,["116"] = 113,["117"] = 113,["118"] = 113,["119"] = 113,["120"] = 113,["121"] = 113,["122"] = 108,["123"] = 117,["124"] = 121,["125"] = 121,["126"] = 121,["127"] = 121,["128"] = 121,["129"] = 121,["130"] = 120,["131"] = 122,["132"] = 122,["133"] = 122,["134"] = 122,["135"] = 122,["136"] = 122,["137"] = 122,["138"] = 117,["139"] = 126,["140"] = 130,["141"] = 130,["142"] = 130,["143"] = 130,["144"] = 130,["145"] = 130,["146"] = 130,["147"] = 129,["148"] = 131,["149"] = 131,["150"] = 131,["151"] = 131,["152"] = 131,["153"] = 131,["154"] = 131,["155"] = 129,["156"] = 132,["157"] = 132,["158"] = 132,["159"] = 132,["160"] = 132,["161"] = 132,["162"] = 132,["163"] = 129,["164"] = 133,["165"] = 133,["166"] = 133,["167"] = 133,["168"] = 133,["169"] = 133,["170"] = 133,["171"] = 129,["172"] = 134,["173"] = 134,["174"] = 134,["175"] = 134,["176"] = 134,["177"] = 134,["178"] = 134,["179"] = 129,["180"] = 126,["181"] = 138,["182"] = 138,["183"] = 138,["184"] = 138,["185"] = 138,["186"] = 138,["187"] = 138,["188"] = 147,["189"] = 149,["190"] = 150,["191"] = 149,["192"] = 153,["193"] = 154,["194"] = 154,["196"] = 155,["197"] = 156,["198"] = 153,["199"] = 159,["200"] = 160,["201"] = 161,["203"] = 163,["205"] = 159,["206"] = 167,["207"] = 168,["208"] = 168,["210"] = 169,["211"] = 169,["213"] = 170,["214"] = 170,["216"] = 171,["217"] = 171,["219"] = 172,["220"] = 172,["222"] = 173,["223"] = 173,["225"] = 175,["226"] = 176,["227"] = 176,["229"] = 178,["230"] = 183,["232"] = 186,["233"] = 167,["234"] = 189,["235"] = 190,["237"] = 191,["238"] = 191,["239"] = 192,["240"] = 193,["241"] = 194,["243"] = 191,["246"] = 197,["247"] = 189,["248"] = 200,["249"] = 201,["250"] = 202,["252"] = 204,["253"] = 204,["255"] = 205,["256"] = 206,["257"] = 206,["259"] = 207,["260"] = 208,["261"] = 209,["262"] = 210,["266"] = 204,["269"] = 214,["270"] = 200,["271"] = 217,["272"] = 218,["273"] = 222,["274"] = 223,["276"] = 225,["277"] = 226,["279"] = 217,["280"] = 230,["281"] = 231,["282"] = 232,["283"] = 233,["285"] = 235,["287"] = 230,["288"] = 239,["289"] = 240,["290"] = 241,["291"] = 242,["292"] = 243,["293"] = 244,["296"] = 247,["297"] = 239,["298"] = 250,["299"] = 256,["300"] = 257,["302"] = 260,["303"] = 261,["304"] = 262,["305"] = 263,["306"] = 264,["307"] = 265,["308"] = 266,["309"] = 267,["310"] = 268,["311"] = 269,["312"] = 270,["315"] = 274,["316"] = 274,["317"] = 274,["318"] = 274,["319"] = 274,["320"] = 274,["321"] = 275,["322"] = 276,["323"] = 278,["324"] = 279,["325"] = 280,["326"] = 280,["327"] = 280,["328"] = 280,["329"] = 280,["330"] = 281,["331"] = 282,["332"] = 250,["333"] = 285,["334"] = 286,["335"] = 287,["336"] = 287,["337"] = 287,["338"] = 287,["339"] = 287,["340"] = 287,["341"] = 287,["342"] = 288,["343"] = 289,["345"] = 285,["346"] = 293,["347"] = 294,["348"] = 295,["349"] = 296,["351"] = 299,["352"] = 300,["353"] = 301,["354"] = 302,["355"] = 303,["356"] = 304,["359"] = 308,["360"] = 293,["361"] = 311,["362"] = 318,["363"] = 319,["365"] = 320,["366"] = 320,["367"] = 321,["368"] = 322,["369"] = 323,["370"] = 324,["371"] = 325,["374"] = 320,["377"] = 330,["378"] = 331,["381"] = 332,["382"] = 334,["383"] = 335,["384"] = 336,["388"] = 341,["389"] = 342,["390"] = 342,["391"] = 342,["392"] = 342,["393"] = 342,["394"] = 347,["395"] = 347,["396"] = 347,["397"] = 347,["398"] = 347,["399"] = 347,["400"] = 347,["401"] = 311,["402"] = 350,["403"] = 351,["404"] = 350,["405"] = 351,["406"] = 351,["407"] = 350,["408"] = 351,["410"] = 351,["411"] = 353,["412"] = 353,["413"] = 353,["414"] = 354,["415"] = 355,["416"] = 354,["417"] = 358,["418"] = 359,["419"] = 359,["421"] = 360,["422"] = 362,["423"] = 368,["425"] = 370,["426"] = 358,["427"] = 373,["428"] = 374,["429"] = 373,["430"] = 377,["431"] = 378,["434"] = 379,["435"] = 380,["438"] = 381,["439"] = 382,["440"] = 383,["442"] = 385,["444"] = 377,["445"] = 390,["446"] = 391,["447"] = 390,["448"] = 391,["449"] = 392,["450"] = 393,["451"] = 392,["452"] = 391,["453"] = 390,["454"] = 391,["456"] = 391,["457"] = 397,["458"] = 398,["459"] = 397,["460"] = 398,["461"] = 399,["462"] = 400,["463"] = 399,["464"] = 398,["465"] = 397,["466"] = 398,["468"] = 398,["469"] = 404,["470"] = 405,["471"] = 404,["472"] = 405,["473"] = 406,["474"] = 407,["475"] = 406,["476"] = 405,["477"] = 404,["478"] = 405,["480"] = 405,["481"] = 411,["482"] = 412,["483"] = 411,["484"] = 412,["485"] = 413,["486"] = 414,["487"] = 413,["488"] = 412,["489"] = 411,["490"] = 412,["492"] = 412,["493"] = 418,["494"] = 419,["495"] = 418,["496"] = 419,["497"] = 420,["498"] = 421,["499"] = 420,["500"] = 419,["501"] = 418,["502"] = 419,["504"] = 419,["505"] = 425,["506"] = 426,["507"] = 425,["508"] = 426,["509"] = 427,["510"] = 428,["513"] = 429,["514"] = 430,["517"] = 432,["518"] = 433,["519"] = 434,["520"] = 434,["521"] = 435,["523"] = 436,["525"] = 434,["526"] = 437,["527"] = 437,["528"] = 438,["530"] = 439,["531"] = 439,["532"] = 439,["534"] = 439,["536"] = 439,["538"] = 437,["539"] = 441,["540"] = 442,["541"] = 443,["542"] = 443,["543"] = 443,["544"] = 443,["545"] = 443,["546"] = 443,["547"] = 443,["548"] = 443,["549"] = 445,["550"] = 446,["551"] = 427,["552"] = 426,["553"] = 425,["554"] = 426,["556"] = 426});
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
local gemSocketOpener
function ____exports.registerGemSocketOpener(self, opener)
    gemSocketOpener = opener
end
local function readSpecialValue(self, ability, key, fallback)
    if not ability or ability:IsNull() then
        return fallback
    end
    local val = ability:GetSpecialValueFor(key)
    return val ~= 0 and val or fallback
end
local function consumeSingleItemUse(self, caster, item)
    if item:GetCurrentCharges() > 1 then
        item:SpendCharge(0.01)
    else
        caster:RemoveItem(item)
    end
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
    if item:IsRecipe() or item:IsRecipeGenerated() then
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
                    goto __continue21
                end
                local cost = slotItem:GetCost()
                if cost > bestCost then
                    bestCost = cost
                    bestItem = slotItem
                end
            end
            ::__continue21::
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
    if gemSocketOpener then
        gemSocketOpener(nil, caster, self, config)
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
    grantChestReward(
        nil,
        caster,
        reward.itemName,
        ownerPlayer,
        purchaser,
        origin
    )
    caster:EmitSound(reward.isElite and "DOTA_Item.Refresher.Activate" or "General.RunePickUp")
    GameRules:SendCustomMessage(("[Evo] Boss Reward Chest opened: received " .. reward.displayName) .. "!", 0, 0)
end
item_evo_boss_reward_chest = __TS__DecorateLegacy(
    {registerItem(nil, "item_evo_boss_reward_chest")},
    item_evo_boss_reward_chest
)
____exports.item_evo_boss_reward_chest = item_evo_boss_reward_chest
return ____exports
