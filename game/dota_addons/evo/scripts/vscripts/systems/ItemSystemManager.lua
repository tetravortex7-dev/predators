local ____lualib = require("lualib_bundle")
local Set = ____lualib.Set
local __TS__New = ____lualib.__TS__New
local __TS__Class = ____lualib.__TS__Class
local Map = ____lualib.Map
local __TS__ObjectValues = ____lualib.__TS__ObjectValues
local __TS__ObjectKeys = ____lualib.__TS__ObjectKeys
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["11"] = 2,["12"] = 3,["13"] = 4,["14"] = 5,["15"] = 6,["16"] = 7,["17"] = 8,["18"] = 10,["19"] = 10,["20"] = 14,["21"] = 14,["22"] = 14,["23"] = 14,["24"] = 14,["25"] = 14,["26"] = 14,["27"] = 14,["28"] = 14,["29"] = 24,["30"] = 30,["31"] = 36,["32"] = 36,["33"] = 36,["34"] = 41,["35"] = 41,["36"] = 42,["37"] = 43,["38"] = 37,["39"] = 38,["40"] = 40,["41"] = 46,["42"] = 47,["43"] = 49,["44"] = 50,["45"] = 51,["46"] = 51,["47"] = 51,["48"] = 51,["49"] = 51,["50"] = 50,["51"] = 54,["52"] = 54,["53"] = 54,["54"] = 54,["55"] = 54,["56"] = 54,["57"] = 54,["58"] = 55,["59"] = 54,["60"] = 54,["61"] = 57,["62"] = 57,["63"] = 57,["64"] = 57,["65"] = 57,["66"] = 58,["67"] = 57,["68"] = 57,["69"] = 61,["70"] = 61,["71"] = 61,["72"] = 61,["73"] = 61,["74"] = 62,["75"] = 62,["76"] = 62,["77"] = 62,["78"] = 62,["79"] = 63,["80"] = 63,["81"] = 63,["82"] = 63,["83"] = 63,["84"] = 65,["85"] = 65,["86"] = 67,["87"] = 68,["88"] = 69,["89"] = 65,["90"] = 65,["91"] = 65,["92"] = 46,["93"] = 75,["94"] = 76,["95"] = 77,["96"] = 78,["97"] = 79,["98"] = 80,["99"] = 81,["103"] = 86,["104"] = 87,["105"] = 87,["106"] = 87,["108"] = 87,["110"] = 87,["111"] = 88,["112"] = 90,["114"] = 91,["115"] = 92,["116"] = 92,["118"] = 94,["119"] = 95,["120"] = 96,["121"] = 97,["122"] = 98,["123"] = 99,["124"] = 100,["125"] = 101,["127"] = 104,["128"] = 104,["129"] = 104,["131"] = 104,["133"] = 104,["134"] = 105,["135"] = 108,["136"] = 109,["137"] = 110,["139"] = 113,["140"] = 114,["141"] = 115,["147"] = 120,["148"] = 121,["149"] = 123,["151"] = 124,["152"] = 123,["154"] = 123,["156"] = 126,["157"] = 123,["159"] = 123,["160"] = 128,["161"] = 129,["162"] = 130,["163"] = 131,["164"] = 132,["169"] = 138,["170"] = 75,["171"] = 141,["172"] = 142,["173"] = 142,["175"] = 143,["177"] = 144,["178"] = 144,["179"] = 145,["180"] = 146,["181"] = 147,["183"] = 144,["186"] = 150,["187"] = 141,["188"] = 153,["189"] = 154,["190"] = 154,["192"] = 155,["193"] = 156,["194"] = 156,["195"] = 156,["197"] = 157,["198"] = 153,["199"] = 160,["200"] = 161,["203"] = 162,["204"] = 163,["207"] = 164,["208"] = 160,["209"] = 167,["210"] = 174,["211"] = 177,["212"] = 182,["213"] = 183,["214"] = 184,["215"] = 184,["216"] = 184,["217"] = 184,["218"] = 185,["219"] = 186,["222"] = 190,["223"] = 191,["224"] = 192,["225"] = 193,["228"] = 198,["229"] = 203,["230"] = 205,["231"] = 208,["234"] = 213,["235"] = 217,["236"] = 218,["237"] = 219,["238"] = 220,["239"] = 221,["240"] = 222,["243"] = 227,["244"] = 234,["246"] = 167,["247"] = 238,["248"] = 239,["251"] = 240,["252"] = 241,["253"] = 242,["254"] = 242,["255"] = 242,["256"] = 242,["257"] = 243,["260"] = 246,["261"] = 247,["262"] = 248,["263"] = 248,["264"] = 248,["265"] = 248,["266"] = 249,["268"] = 238,["269"] = 253,["270"] = 254,["273"] = 255,["274"] = 256,["277"] = 257,["278"] = 253,["279"] = 260,["280"] = 261,["281"] = 262,["284"] = 263,["285"] = 260,["286"] = 266,["287"] = 267,["288"] = 268,["289"] = 269,["290"] = 270,["292"] = 272,["294"] = 266,["295"] = 276,["296"] = 277,["297"] = 278,["300"] = 280,["301"] = 281,["302"] = 282,["303"] = 284,["304"] = 285,["305"] = 286,["306"] = 287,["307"] = 288,["308"] = 289,["309"] = 290,["313"] = 296,["314"] = 300,["315"] = 302,["316"] = 306,["317"] = 307,["318"] = 308,["319"] = 308,["320"] = 308,["321"] = 308,["322"] = 309,["323"] = 310,["327"] = 315,["328"] = 317,["329"] = 318,["331"] = 319,["332"] = 319,["334"] = 320,["335"] = 321,["336"] = 321,["338"] = 322,["339"] = 322,["341"] = 323,["342"] = 324,["343"] = 325,["344"] = 327,["345"] = 328,["346"] = 329,["349"] = 319,["352"] = 331,["353"] = 332,["354"] = 333,["355"] = 334,["356"] = 334,["357"] = 334,["358"] = 334,["362"] = 276,["363"] = 340,["364"] = 341,["365"] = 342,["366"] = 343,["367"] = 344,["368"] = 345,["369"] = 346,["370"] = 347,["371"] = 348,["372"] = 349,["373"] = 349,["374"] = 349,["375"] = 349,["381"] = 355,["384"] = 356,["385"] = 357,["388"] = 359,["389"] = 360,["390"] = 361,["391"] = 363,["393"] = 364,["394"] = 364,["396"] = 365,["397"] = 366,["398"] = 366,["400"] = 367,["401"] = 367,["403"] = 368,["404"] = 369,["405"] = 370,["406"] = 371,["407"] = 372,["408"] = 373,["409"] = 374,["410"] = 375,["411"] = 376,["416"] = 364,["419"] = 381,["420"] = 382,["423"] = 386,["424"] = 386,["425"] = 388,["426"] = 389,["427"] = 390,["429"] = 391,["430"] = 392,["431"] = 392,["433"] = 393,["434"] = 394,["435"] = 395,["436"] = 396,["438"] = 398,["439"] = 398,["440"] = 398,["441"] = 398,["445"] = 400,["446"] = 401,["447"] = 386,["448"] = 386,["449"] = 386,["450"] = 340,["451"] = 407,["452"] = 408,["454"] = 409,["455"] = 409,["457"] = 410,["458"] = 411,["459"] = 411,["461"] = 412,["462"] = 413,["463"] = 413,["465"] = 414,["466"] = 414,["468"] = 415,["471"] = 409,["474"] = 407,["475"] = 419,["476"] = 420,["477"] = 421,["479"] = 422,["480"] = 422,["482"] = 423,["483"] = 424,["484"] = 424,["486"] = 425,["487"] = 426,["488"] = 427,["489"] = 428,["490"] = 429,["492"] = 431,["493"] = 431,["495"] = 432,["496"] = 433,["497"] = 434,["498"] = 434,["499"] = 434,["500"] = 434,["502"] = 436,["506"] = 422,["509"] = 439,["510"] = 440,["511"] = 441,["512"] = 442,["515"] = 419,["516"] = 447,["518"] = 448,["519"] = 448,["520"] = 449,["521"] = 450,["522"] = 451,["524"] = 448,["527"] = 454,["528"] = 447});
local ____exports = {}
local ____item_helpers = require("items.item_helpers")
local EvoItemStateStore = ____item_helpers.EvoItemStateStore
local applyBonusBarrierDamage = ____item_helpers.applyBonusBarrierDamage
local getItemPotencyMultiplier = ____item_helpers.getItemPotencyMultiplier
local getTotalBarrier = ____item_helpers.getTotalBarrier
local isValidUnit = ____item_helpers.isValidUnit
local markMidasXpBypassUntil = ____item_helpers.markMidasXpBypassUntil
local ____modifier_evo_fortified_bonus = require("modifiers.modifier_evo_fortified_bonus")
local linkItemSystemModifiers = ____modifier_evo_fortified_bonus.linkItemSystemModifiers
local FORTIFIED_BLOCKED_ORDERS = __TS__New(Set, {
    12,
    17,
    42,
    13,
    18,
    37,
    25
})
local REFRESHER_IMMUNE_ITEMS = __TS__New(Set, {"item_evo_grand_cross", "item_evo_ahura_mazdah", "item_evo_cat_figure_of_resistance"})
local CHAMPION_CHARGE_ITEMS = __TS__New(Set, {"item_evo_champion_mentality", "item_evo_champions_mentality", "item_evo_tetragrammaton"})
____exports.ItemSystemManager = __TS__Class()
local ItemSystemManager = ____exports.ItemSystemManager
ItemSystemManager.name = "ItemSystemManager"
function ItemSystemManager.prototype.____constructor(self, eventBus, damageFilterManager, orderFilterManager)
    self.eventBus = eventBus
    self.damageFilterManager = damageFilterManager
    self.orderFilterManager = orderFilterManager
    self.protectedCooldownEndTimes = __TS__New(Map)
    self.refresherRestoreActive = __TS__New(Set)
end
function ItemSystemManager.prototype.init(self)
    linkItemSystemModifiers(nil)
    self.orderFilterManager:registerGuard(function(____, event) return self:onExecuteOrder(event) end)
    self.damageFilterManager:registerRawHook(function(____, event, attacker, victim, isItem, abilityName) return self:onRawDamage(
        event,
        attacker,
        victim,
        isItem,
        abilityName
    ) end)
    self.eventBus:on(
        "hero_leveled_up",
        function(____, ____bindingPattern0)
            local newUniqueLevels
            local hero
            hero = ____bindingPattern0.hero
            newUniqueLevels = ____bindingPattern0.newUniqueLevels
            self:onHeroLeveledUp(hero, newUniqueLevels)
        end
    )
    self.eventBus:on(
        "body_morphed",
        function(____, ____bindingPattern0)
            local playerId
            playerId = ____bindingPattern0.playerId
            self:onBodyMorphed(playerId)
        end
    )
    ListenToGameEvent(
        "npc_spawned",
        function(event) return self:onNpcSpawned(event) end,
        nil
    )
    ListenToGameEvent(
        "entity_killed",
        function(event) return self:onEntityKilled(event) end,
        nil
    )
    ListenToGameEvent(
        "dota_player_used_ability",
        function(event) return self:onAbilityUsed(event) end,
        nil
    )
    GameRules:GetGameModeEntity():SetContextThink(
        "EvoItemCooldownSnapshot",
        function()
            self:onCooldownSnapshotTick()
            return 0.25
        end,
        0.25
    )
end
function ItemSystemManager.prototype.onExecuteOrder(self, event)
    if FORTIFIED_BLOCKED_ORDERS:has(event.order_type) then
        if event.entindex_ability > 0 then
            local ent = EntIndexToHScript(event.entindex_ability)
            if self:isFortifiedItemEntity(ent) then
                self:notifyBlockedOrder(event.issuer_player_id_const)
                return false
            end
        end
    end
    if event.order_type == 19 then
        local ____temp_0
        if event.entindex_ability > 0 then
            ____temp_0 = EntIndexToHScript(event.entindex_ability)
        else
            ____temp_0 = nil
        end
        local sourceEnt = ____temp_0
        local sourceFortified = self:isFortifiedItemEntity(sourceEnt)
        for ____, unitIdx in ipairs(__TS__ObjectValues(event.units)) do
            do
                local unit = EntIndexToHScript(unitIdx)
                if not isValidUnit(nil, unit) then
                    goto __continue17
                end
                local sourceSlot = self:findSlotOfItem(unit, sourceEnt)
                local targetSlot = -1
                local targetEntFromIdx
                if event.entindex_target >= 0 and event.entindex_target <= 16 then
                    targetSlot = event.entindex_target
                elseif event.entindex_target > 16 then
                    targetEntFromIdx = EntIndexToHScript(event.entindex_target)
                    targetSlot = self:findSlotOfItem(unit, targetEntFromIdx)
                end
                local ____temp_1
                if targetSlot >= 0 and targetSlot <= 16 then
                    ____temp_1 = unit:GetItemInSlot(targetSlot)
                else
                    ____temp_1 = nil
                end
                local targetItem = ____temp_1
                local targetFortified = self:isFortifiedItemEntity(targetItem) or self:isFortifiedItemEntity(targetEntFromIdx)
                if sourceFortified and (targetSlot < 0 or targetSlot > 5) then
                    self:notifyBlockedOrder(event.issuer_player_id_const)
                    return false
                end
                if targetFortified and (sourceSlot < 0 or sourceSlot > 5 or targetSlot < 0 or targetSlot > 5) then
                    self:notifyBlockedOrder(event.issuer_player_id_const)
                    return false
                end
            end
            ::__continue17::
        end
    end
    if event.order_type == 8 and event.entindex_ability > 0 then
        local abilityEnt = EntIndexToHScript(event.entindex_ability)
        local ____abilityEnt_4 = abilityEnt
        if ____abilityEnt_4 then
            local ____opt_2 = abilityEnt.IsNull
            ____abilityEnt_4 = not (____opt_2 and ____opt_2(abilityEnt))
        end
        local ____temp_7 = ____abilityEnt_4 and IsValidEntity(abilityEnt)
        if ____temp_7 then
            local ____opt_5 = abilityEnt.GetAbilityName
            ____temp_7 = (____opt_5 and ____opt_5(abilityEnt)) == "item_refresher"
        end
        if ____temp_7 then
            local now = GameRules:GetDOTATime(false, true)
            for ____, unitIdx in ipairs(__TS__ObjectValues(event.units)) do
                local unit = EntIndexToHScript(unitIdx)
                if isValidUnit(nil, unit) then
                    self:snapshotProtectedCooldowns(unit, now)
                end
            end
        end
    end
    return true
end
function ItemSystemManager.prototype.findSlotOfItem(self, unit, itemEnt)
    if not itemEnt or itemEnt:IsNull() or not IsValidEntity(itemEnt) then
        return -1
    end
    local targetIdx = itemEnt:entindex()
    do
        local slot = 0
        while slot <= 16 do
            local slotItem = unit:GetItemInSlot(slot)
            if slotItem and not slotItem:IsNull() and IsValidEntity(slotItem) and slotItem:entindex() == targetIdx then
                return slot
            end
            slot = slot + 1
        end
    end
    return -1
end
function ItemSystemManager.prototype.isFortifiedItemEntity(self, ent)
    if not ent or ent:IsNull() or not IsValidEntity(ent) then
        return false
    end
    local candidate = ent
    local ____opt_8 = candidate.IsItem
    if not (____opt_8 and ____opt_8(candidate)) then
        return false
    end
    return EvoItemStateStore:isItemFortified(ent)
end
function ItemSystemManager.prototype.notifyBlockedOrder(self, issuerId)
    if not PlayerResource:IsValidPlayerID(issuerId) then
        return
    end
    local player = PlayerResource:GetPlayer(issuerId)
    if not player or player:IsNull() then
        return
    end
    EmitSoundOnClient("General.CastFail_InvalidTarget_Hero", player)
end
function ItemSystemManager.prototype.onRawDamage(self, event, attacker, victim, isItem, abilityName)
    local damageFlags = event.damage_flags or 0
    if not abilityName and event.damagetype_const == 1 and damageFlags == 0 and victim:HasModifier("modifier_evo_no_crit") then
        local armor = victim:GetPhysicalArmorValue(false)
        local armorFactor = 0.06 * armor / (1 + 0.06 * math.abs(armor))
        local expected = math.max(
            0,
            attacker:GetAverageTrueAttackDamage(victim) * (1 - armorFactor)
        )
        if expected > 0 and event.damage > expected * 1.25 then
            event.damage = expected
        end
    end
    if isItem and abilityName ~= nil then
        local potency = getItemPotencyMultiplier(nil, attacker)
        if potency > 1 then
            event.damage = event.damage * potency
        end
    end
    if attacker:IsRealHero() and attacker:HasItemInInventory("item_evo_bounty_katana") and victim:IsRealHero() and victim:GetTeamNumber() ~= attacker:GetTeamNumber() then
        local victimPid = victim:GetPlayerOwnerID()
        if victim:GetLevel() > attacker:GetLevel() or EvoItemStateStore:getHeroKillstreak(victimPid) >= 3 then
            event.damage = event.damage * 1.12
        end
    end
    if victim:HasModifier("modifier_evo_scarlet_edge_debuff") and not abilityName and event.damagetype_const == 1 then
        local armor = victim:GetPhysicalArmorValue(false)
        if armor > 0 then
            local origMult = 1 - 0.06 * armor / (1 + 0.06 * armor)
            local newArmor = armor * 0.7
            local newMult = 1 - 0.06 * newArmor / (1 + 0.06 * newArmor)
            event.damage = event.damage * (newMult / math.max(0.05, origMult))
        end
    end
    if abilityName ~= nil and not isItem and event.damage > 0 and victim:GetTeamNumber() ~= attacker:GetTeamNumber() and attacker:HasItemInInventory("item_evo_archmages_staff") and getTotalBarrier(nil, victim, "magic_or_universal") > 0 then
        applyBonusBarrierDamage(nil, victim, event.damage * 0.4, "magic_or_universal")
    end
end
function ItemSystemManager.prototype.onHeroLeveledUp(self, hero, newUniqueLevels)
    if newUniqueLevels <= 0 or not isValidUnit(nil, hero) or not hero:IsAlive() then
        return
    end
    local codex = self:findItemInInventory(hero, "item_evo_codex_of_evolution")
    if codex then
        hero:Heal(
            100 + 0.1 * hero:GetMaxHealth(),
            codex
        )
        hero:GiveMana(100 + 0.1 * hero:GetMaxMana())
        return
    end
    local grimoire = self:findItemInInventory(hero, "item_evo_almas_grimoire")
    if grimoire then
        hero:Heal(
            75 + 0.075 * hero:GetMaxHealth(),
            grimoire
        )
        hero:GiveMana(75 + 0.075 * hero:GetMaxMana())
    end
end
function ItemSystemManager.prototype.onBodyMorphed(self, playerId)
    if not PlayerResource:IsValidPlayerID(playerId) then
        return
    end
    local hero = PlayerResource:GetSelectedHeroEntity(playerId)
    if not isValidUnit(nil, hero) then
        return
    end
    self:syncFortifiedModifier(hero)
end
function ItemSystemManager.prototype.onNpcSpawned(self, event)
    local unit = EntIndexToHScript(event.entindex)
    if not isValidUnit(nil, unit) or not unit:IsRealHero() then
        return
    end
    self:syncFortifiedModifier(unit)
end
function ItemSystemManager.prototype.syncFortifiedModifier(self, unit)
    local bonuses = EvoItemStateStore:getFortifiedBonuses(unit)
    local hasBonuses = #__TS__ObjectKeys(bonuses) > 0
    if hasBonuses then
        unit:AddNewModifier(unit, nil, "modifier_evo_fortified_bonus", {})
    else
        unit:RemoveModifierByName("modifier_evo_fortified_bonus")
    end
end
function ItemSystemManager.prototype.onEntityKilled(self, event)
    local victim = EntIndexToHScript(event.entindex_killed)
    if not isValidUnit(nil, victim) or not victim:IsRealHero() or victim:IsReincarnating() then
        return
    end
    local victimPid = victim:GetPlayerOwnerID()
    local hasValidVictimPid = PlayerResource:IsValidPlayerID(victimPid)
    local victimKillstreak = hasValidVictimPid and EvoItemStateStore:getHeroKillstreak(victimPid) or 0
    local killerPid
    if event.entindex_attacker ~= nil then
        local attacker = EntIndexToHScript(event.entindex_attacker)
        if isValidUnit(nil, attacker) then
            local rawPid = attacker:GetPlayerOwnerID()
            if PlayerResource:IsValidPlayerID(rawPid) then
                killerPid = rawPid
            end
        end
    end
    if killerPid ~= nil and killerPid ~= victimPid and (not hasValidVictimPid or PlayerResource:GetTeam(killerPid) ~= PlayerResource:GetTeam(victimPid)) then
        local killerHero = PlayerResource:GetSelectedHeroEntity(killerPid)
        if isValidUnit(nil, killerHero) and killerHero:IsRealHero() and killerHero:HasItemInInventory("item_evo_bounty_katana") then
            local isGiantTarget = victim:GetLevel() > killerHero:GetLevel() or victimKillstreak >= 3
            if isGiantTarget then
                local bonusGold = 150 + 25 * math.max(
                    0,
                    victim:GetLevel() - killerHero:GetLevel()
                )
                PlayerResource:ModifyGold(killerPid, bonusGold, true, 12)
                EvoItemStateStore:addBountyKatanaBonusDamage(killerPid, 3)
            end
        end
    end
    EvoItemStateStore:recordHeroKill(killerPid, hasValidVictimPid and victimPid or nil)
    if hasValidVictimPid then
        local foundChampionItem = false
        do
            local slot = 0
            while slot <= 14 do
                do
                    local item = victim:GetItemInSlot(slot)
                    if not item or item:IsNull() or not IsValidEntity(item) then
                        goto __continue70
                    end
                    if not CHAMPION_CHARGE_ITEMS:has(item:GetAbilityName()) then
                        goto __continue70
                    end
                    foundChampionItem = true
                    local currentCharges = item:GetCurrentCharges()
                    local sourceCharges = currentCharges > 0 and currentCharges or EvoItemStateStore:getSavedChampionCharges(victimPid)
                    local nextCharges = math.floor(sourceCharges / 2)
                    item:SetCurrentCharges(nextCharges)
                    EvoItemStateStore:setSavedChampionCharges(victimPid, nextCharges)
                end
                ::__continue70::
                slot = slot + 1
            end
        end
        if not foundChampionItem then
            local saved = EvoItemStateStore:getSavedChampionCharges(victimPid)
            if saved > 0 then
                EvoItemStateStore:setSavedChampionCharges(
                    victimPid,
                    math.floor(saved / 2)
                )
            end
        end
    end
end
function ItemSystemManager.prototype.onAbilityUsed(self, event)
    if event.abilityname == "item_hand_of_midas" then
        local caster = EntIndexToHScript(event.caster_entindex)
        if isValidUnit(nil, caster) then
            local pid = caster:GetPlayerOwnerID()
            if PlayerResource:IsValidPlayerID(pid) then
                markMidasXpBypassUntil(nil, pid, 0.25)
                local midas = self:findItemInInventory(caster, "item_hand_of_midas")
                if midas then
                    EvoItemStateStore:setSavedMidasCharges(
                        pid,
                        midas:GetCurrentCharges()
                    )
                end
            end
        end
        return
    end
    if event.abilityname ~= "item_refresher" then
        return
    end
    local caster = EntIndexToHScript(event.caster_entindex)
    if not isValidUnit(nil, caster) then
        return
    end
    local casterIdx = caster:entindex()
    local now = GameRules:GetDOTATime(false, true)
    self.refresherRestoreActive:add(casterIdx)
    local toRestore = {}
    do
        local slot = 0
        while slot <= 14 do
            do
                local item = caster:GetItemInSlot(slot)
                if not item or item:IsNull() or not IsValidEntity(item) then
                    goto __continue82
                end
                if not REFRESHER_IMMUNE_ITEMS:has(item:GetAbilityName()) then
                    goto __continue82
                end
                local currentCd = item:GetCooldownTimeRemaining()
                local snapEnd = self.protectedCooldownEndTimes:get(item:entindex()) or 0
                local snapCd = math.max(0, snapEnd - now)
                local restoreCd = math.max(currentCd, snapCd)
                if restoreCd > 0 then
                    toRestore[#toRestore + 1] = {item = item, cd = restoreCd}
                    if currentCd < restoreCd - 0.05 then
                        item:EndCooldown()
                        item:StartCooldown(restoreCd)
                    end
                end
            end
            ::__continue82::
            slot = slot + 1
        end
    end
    if #toRestore == 0 then
        self.refresherRestoreActive:delete(casterIdx)
        return
    end
    GameRules:GetGameModeEntity():SetContextThink(
        DoUniqueString("EvoRefresherGuard"),
        function()
            local checkNow = GameRules:GetDOTATime(false, true)
            for ____, entry in ipairs(toRestore) do
                do
                    local item = entry.item
                    if not item or item:IsNull() or not IsValidEntity(item) then
                        goto __continue89
                    end
                    local targetCd = math.max(0.05, entry.cd - 0.03)
                    if item:GetCooldownTimeRemaining() < targetCd - 0.05 then
                        item:EndCooldown()
                        item:StartCooldown(targetCd)
                    end
                    self.protectedCooldownEndTimes:set(
                        item:entindex(),
                        checkNow + item:GetCooldownTimeRemaining()
                    )
                end
                ::__continue89::
            end
            self.refresherRestoreActive:delete(casterIdx)
            return nil
        end,
        0.03
    )
end
function ItemSystemManager.prototype.onCooldownSnapshotTick(self)
    local now = GameRules:GetDOTATime(false, true)
    do
        local i = 0
        while i < DOTA_MAX_TEAM_PLAYERS do
            do
                local playerId = i
                if not PlayerResource:IsValidPlayerID(playerId) then
                    goto __continue94
                end
                local hero = PlayerResource:GetSelectedHeroEntity(playerId)
                if not isValidUnit(nil, hero) then
                    goto __continue94
                end
                if self.refresherRestoreActive:has(hero:entindex()) then
                    goto __continue94
                end
                self:snapshotProtectedCooldowns(hero, now)
            end
            ::__continue94::
            i = i + 1
        end
    end
end
function ItemSystemManager.prototype.snapshotProtectedCooldowns(self, unit, now)
    local hasUpgradedMidas = false
    local vanillaMidasCharges
    do
        local slot = 0
        while slot <= 14 do
            do
                local item = unit:GetItemInSlot(slot)
                if not item or item:IsNull() or not IsValidEntity(item) then
                    goto __continue99
                end
                local itemName = item:GetAbilityName()
                if itemName == "item_evo_hand_of_midas_2" or itemName == "item_evo_midas_blade" then
                    hasUpgradedMidas = true
                elseif itemName == "item_hand_of_midas" and vanillaMidasCharges == nil then
                    vanillaMidasCharges = item:GetCurrentCharges()
                end
                if not REFRESHER_IMMUNE_ITEMS:has(itemName) then
                    goto __continue99
                end
                local rem = item:GetCooldownTimeRemaining()
                if rem > 0 then
                    self.protectedCooldownEndTimes:set(
                        item:entindex(),
                        now + rem
                    )
                else
                    self.protectedCooldownEndTimes:delete(item:entindex())
                end
            end
            ::__continue99::
            slot = slot + 1
        end
    end
    if not hasUpgradedMidas and vanillaMidasCharges ~= nil then
        local pid = unit:GetPlayerOwnerID()
        if PlayerResource:IsValidPlayerID(pid) then
            EvoItemStateStore:setSavedMidasCharges(pid, vanillaMidasCharges)
        end
    end
end
function ItemSystemManager.prototype.findItemInInventory(self, unit, itemName)
    do
        local slot = 0
        while slot <= 5 do
            local item = unit:GetItemInSlot(slot)
            if item and not item:IsNull() and IsValidEntity(item) and item:GetAbilityName() == itemName then
                return item
            end
            slot = slot + 1
        end
    end
    return nil
end
return ____exports
