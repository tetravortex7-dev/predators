local ____lualib = require("lualib_bundle")
local __TS__ArraySome = ____lualib.__TS__ArraySome
local __TS__ArraySort = ____lualib.__TS__ArraySort
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["7"] = 1,["8"] = 1,["9"] = 177,["10"] = 182,["11"] = 183,["12"] = 183,["13"] = 183,["14"] = 183,["15"] = 184,["16"] = 184,["17"] = 184,["18"] = 184,["19"] = 185,["20"] = 185,["21"] = 185,["22"] = 185,["23"] = 185,["24"] = 185,["25"] = 185,["26"] = 186,["27"] = 186,["28"] = 186,["29"] = 186,["30"] = 186,["31"] = 186,["32"] = 186,["33"] = 177,["34"] = 34,["35"] = 34,["36"] = 34,["37"] = 34,["38"] = 34,["39"] = 34,["40"] = 34,["41"] = 34,["42"] = 34,["43"] = 34,["44"] = 34,["45"] = 34,["46"] = 47,["47"] = 48,["48"] = 48,["50"] = 49,["51"] = 49,["53"] = 50,["54"] = 50,["56"] = 51,["57"] = 47,["58"] = 54,["59"] = 60,["61"] = 61,["62"] = 61,["64"] = 62,["65"] = 63,["66"] = 63,["68"] = 64,["69"] = 64,["70"] = 64,["71"] = 64,["72"] = 64,["73"] = 64,["74"] = 64,["75"] = 64,["76"] = 64,["77"] = 64,["78"] = 74,["79"] = 75,["82"] = 61,["85"] = 78,["86"] = 79,["88"] = 80,["89"] = 81,["90"] = 81,["92"] = 82,["93"] = 83,["94"] = 84,["99"] = 88,["100"] = 89,["101"] = 90,["102"] = 90,["103"] = 90,["104"] = 90,["105"] = 91,["106"] = 91,["107"] = 91,["108"] = 91,["109"] = 93,["110"] = 93,["111"] = 93,["112"] = 93,["113"] = 93,["114"] = 93,["115"] = 93,["116"] = 93,["117"] = 101,["118"] = 101,["119"] = 101,["120"] = 101,["121"] = 101,["122"] = 101,["123"] = 93,["124"] = 102,["125"] = 102,["126"] = 102,["127"] = 102,["128"] = 102,["129"] = 102,["130"] = 93,["131"] = 93,["132"] = 93,["133"] = 93,["134"] = 93,["135"] = 54,["136"] = 109,["137"] = 114,["138"] = 115,["139"] = 117,["140"] = 117,["141"] = 117,["142"] = 117,["143"] = 118,["144"] = 119,["145"] = 120,["146"] = 121,["147"] = 122,["150"] = 126,["151"] = 126,["152"] = 126,["153"] = 126,["154"] = 130,["156"] = 131,["157"] = 132,["158"] = 133,["159"] = 134,["160"] = 135,["162"] = 137,["163"] = 138,["165"] = 140,["166"] = 140,["168"] = 143,["169"] = 146,["170"] = 147,["171"] = 148,["173"] = 151,["174"] = 152,["175"] = 153,["177"] = 155,["178"] = 156,["180"] = 158,["181"] = 159,["182"] = 160,["183"] = 161,["188"] = 165,["189"] = 166,["191"] = 168,["192"] = 169,["194"] = 172,["195"] = 173,["196"] = 174,["197"] = 109});
local ____exports = {}
local ____item_helpers = require("items.item_helpers")
local EvoItemStateStore = ____item_helpers.EvoItemStateStore
function ____exports.applyHeroResourceRatios(self, hero, hpPct, mpPct)
    hero:CalculateStatBonus(true)
    local maxHp = math.max(
        1,
        hero:GetMaxHealth()
    )
    local maxMp = math.max(
        0,
        hero:GetMaxMana()
    )
    hero:SetHealth(math.max(
        1,
        math.min(
            maxHp,
            math.floor(maxHp * hpPct)
        )
    ))
    hero:SetMana(math.max(
        0,
        math.min(
            maxMp,
            math.floor(maxMp * mpPct)
        )
    ))
end
local PRESERVED_BUFF_MODIFIERS = {
    "modifier_evo_peace_time",
    "modifier_rune_doubledamage",
    "modifier_rune_haste",
    "modifier_rune_regen",
    "modifier_rune_invis",
    "modifier_rune_arcane",
    "modifier_rune_shield",
    "modifier_bottle_regeneration",
    "modifier_clarity_potion",
    "modifier_flask_healing"
}
local function getRestoreOrderPriority(self, slot)
    if slot >= 9 and slot <= 14 then
        return 0
    end
    if slot >= 6 and slot <= 8 then
        return 1
    end
    if slot >= 0 and slot <= 5 then
        return 2
    end
    return 3
end
function ____exports.captureHeroTransferState(self, playerId, oldHero, targetLevel, targetXp)
    local items = {}
    do
        local slot = 0
        while slot <= 16 do
            do
                local item = oldHero:GetItemInSlot(slot)
                if not item or item:IsNull() or not IsValidEntity(item) then
                    goto __continue7
                end
                local snapshot = {
                    slot = slot,
                    item = item,
                    oldEntIndex = item:entindex(),
                    name = item:GetAbilityName(),
                    charges = item:GetCurrentCharges(),
                    cooldown = item:GetCooldownTimeRemaining(),
                    purchaseTime = item:GetPurchaseTime(),
                    combineLocked = item:IsCombineLocked()
                }
                oldHero:TakeItem(item)
                items[#items + 1] = snapshot
            end
            ::__continue7::
            slot = slot + 1
        end
    end
    local modifiers = {}
    for ____, modName in ipairs(PRESERVED_BUFF_MODIFIERS) do
        do
            local mod = oldHero:FindModifierByName(modName)
            if not mod then
                goto __continue9
            end
            local remaining = mod:GetRemainingTime()
            if remaining > 0 then
                modifiers[#modifiers + 1] = {name = modName, duration = remaining}
            end
        end
        ::__continue9::
    end
    local reliableGold = PlayerResource:GetReliableGold(playerId)
    local unreliableGold = PlayerResource:GetUnreliableGold(playerId)
    local resolvedLevel = math.max(
        1,
        targetLevel or oldHero:GetLevel()
    )
    local resolvedXp = math.max(
        0,
        targetXp or oldHero:GetCurrentXP()
    )
    return {
        position = oldHero:GetAbsOrigin(),
        forward = oldHero:GetForwardVector(),
        level = resolvedLevel,
        xp = resolvedXp,
        reliableGold = reliableGold,
        unreliableGold = unreliableGold,
        totalGold = reliableGold + unreliableGold,
        hpPct = math.max(
            0.01,
            math.min(
                1,
                oldHero:GetHealthPercent() / 100
            )
        ),
        mpPct = math.max(
            0,
            math.min(
                1,
                oldHero:GetManaPercent() / 100
            )
        ),
        items = items,
        modifiers = modifiers,
        hasShard = oldHero:HasModifier("modifier_item_aghanims_shard")
    }
end
function ____exports.restoreHeroTransferState(self, playerId, newHero, snapshot)
    PlayerResource:SetGold(playerId, snapshot.reliableGold, true)
    PlayerResource:SetGold(playerId, snapshot.unreliableGold, false)
    local hasSavedTp = __TS__ArraySome(
        snapshot.items,
        function(____, entry) return entry.slot == 15 end
    )
    if hasSavedTp then
        local autoTp = newHero:GetItemInSlot(15)
        if autoTp and not autoTp:IsNull() and IsValidEntity(autoTp) then
            newHero:TakeItem(autoTp)
            UTIL_Remove(autoTp)
        end
    end
    local ordered = __TS__ArraySort(
        {unpack(snapshot.items)},
        function(____, a, b) return getRestoreOrderPriority(nil, a.slot) - getRestoreOrderPriority(nil, b.slot) end
    )
    for ____, saved in ipairs(ordered) do
        do
            local restored
            if saved.item and not saved.item:IsNull() and IsValidEntity(saved.item) then
                saved.item:SetOwner(newHero)
                saved.item:SetPurchaser(newHero)
                restored = newHero:AddItem(saved.item)
            end
            if not restored or restored:IsNull() or not IsValidEntity(restored) then
                restored = newHero:AddItemByName(saved.name)
            end
            if not restored or restored:IsNull() or not IsValidEntity(restored) then
                goto __continue18
            end
            if restored:entindex() ~= saved.oldEntIndex and EvoItemStateStore:getFortifiedRecordByIndex(saved.oldEntIndex) then
                EvoItemStateStore:transferFortification(saved.oldEntIndex, restored)
                restored:SetSellable(false)
                restored:SetDroppable(false)
            end
            local currentSlot = restored:GetItemSlot()
            if currentSlot >= 0 and currentSlot ~= saved.slot then
                newHero:SwapItems(currentSlot, saved.slot)
            end
            if saved.charges > 0 then
                restored:SetCurrentCharges(saved.charges)
            end
            restored:SetCombineLocked(saved.combineLocked)
            restored:SetPurchaseTime(saved.purchaseTime)
            if saved.cooldown > 0 then
                restored:StartCooldown(saved.cooldown)
            end
        end
        ::__continue18::
    end
    for ____, mod in ipairs(snapshot.modifiers) do
        newHero:AddNewModifier(newHero, nil, mod.name, {duration = mod.duration})
    end
    if snapshot.hasShard then
        newHero:AddNewModifier(newHero, nil, "modifier_item_aghanims_shard", {})
    end
    FindClearSpaceForUnit(newHero, snapshot.position, true)
    newHero:SetForwardVector(snapshot.forward)
    ____exports.applyHeroResourceRatios(nil, newHero, snapshot.hpPct, snapshot.mpPct)
end
return ____exports
