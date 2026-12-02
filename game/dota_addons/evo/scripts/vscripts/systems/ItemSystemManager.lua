local ____lualib = require("lualib_bundle")
local Set = ____lualib.Set
local __TS__New = ____lualib.__TS__New
local __TS__Class = ____lualib.__TS__Class
local Map = ____lualib.Map
local __TS__ObjectValues = ____lualib.__TS__ObjectValues
local __TS__ObjectKeys = ____lualib.__TS__ObjectKeys
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["11"] = 2,["12"] = 3,["13"] = 4,["14"] = 5,["15"] = 6,["16"] = 7,["17"] = 8,["18"] = 10,["19"] = 10,["20"] = 14,["21"] = 14,["22"] = 14,["23"] = 14,["24"] = 14,["25"] = 14,["26"] = 14,["27"] = 14,["28"] = 14,["29"] = 24,["30"] = 30,["31"] = 36,["32"] = 36,["33"] = 36,["34"] = 41,["35"] = 41,["36"] = 42,["37"] = 43,["38"] = 37,["39"] = 38,["40"] = 40,["41"] = 46,["42"] = 47,["43"] = 49,["44"] = 50,["45"] = 51,["46"] = 51,["47"] = 51,["48"] = 51,["49"] = 51,["50"] = 50,["51"] = 53,["52"] = 54,["53"] = 54,["54"] = 54,["55"] = 54,["56"] = 54,["57"] = 53,["58"] = 57,["59"] = 57,["60"] = 57,["61"] = 57,["62"] = 57,["63"] = 57,["64"] = 57,["65"] = 58,["66"] = 57,["67"] = 57,["68"] = 60,["69"] = 60,["70"] = 60,["71"] = 60,["72"] = 60,["73"] = 61,["74"] = 60,["75"] = 60,["76"] = 64,["77"] = 64,["78"] = 64,["79"] = 64,["80"] = 64,["81"] = 65,["82"] = 65,["83"] = 65,["84"] = 65,["85"] = 65,["86"] = 66,["87"] = 66,["88"] = 66,["89"] = 66,["90"] = 66,["91"] = 68,["92"] = 68,["93"] = 70,["94"] = 71,["95"] = 72,["96"] = 68,["97"] = 68,["98"] = 68,["99"] = 46,["100"] = 78,["101"] = 79,["102"] = 80,["103"] = 81,["104"] = 82,["105"] = 83,["106"] = 84,["110"] = 89,["111"] = 90,["112"] = 90,["113"] = 90,["115"] = 90,["117"] = 90,["118"] = 91,["119"] = 93,["121"] = 94,["122"] = 95,["123"] = 95,["125"] = 97,["126"] = 98,["127"] = 99,["128"] = 100,["129"] = 101,["130"] = 102,["131"] = 103,["132"] = 104,["134"] = 107,["135"] = 107,["136"] = 107,["138"] = 107,["140"] = 107,["141"] = 108,["142"] = 111,["143"] = 112,["144"] = 113,["146"] = 116,["147"] = 117,["148"] = 118,["154"] = 123,["155"] = 124,["156"] = 126,["158"] = 127,["159"] = 126,["161"] = 126,["163"] = 129,["164"] = 126,["166"] = 126,["167"] = 131,["168"] = 132,["169"] = 133,["170"] = 134,["171"] = 135,["176"] = 141,["177"] = 78,["178"] = 144,["179"] = 145,["180"] = 145,["182"] = 146,["184"] = 147,["185"] = 147,["186"] = 148,["187"] = 149,["188"] = 150,["190"] = 147,["193"] = 153,["194"] = 144,["195"] = 156,["196"] = 157,["197"] = 157,["199"] = 158,["200"] = 159,["201"] = 159,["202"] = 159,["204"] = 160,["205"] = 156,["206"] = 163,["207"] = 164,["210"] = 165,["211"] = 166,["214"] = 167,["215"] = 163,["216"] = 170,["217"] = 177,["218"] = 180,["219"] = 185,["220"] = 186,["221"] = 187,["222"] = 187,["223"] = 187,["224"] = 187,["225"] = 188,["226"] = 189,["229"] = 193,["230"] = 194,["231"] = 195,["232"] = 196,["235"] = 201,["236"] = 205,["237"] = 206,["238"] = 207,["239"] = 208,["240"] = 209,["241"] = 210,["244"] = 170,["245"] = 215,["246"] = 222,["249"] = 223,["250"] = 224,["253"] = 227,["254"] = 232,["255"] = 234,["256"] = 237,["259"] = 242,["260"] = 248,["262"] = 215,["263"] = 252,["264"] = 253,["267"] = 254,["268"] = 255,["269"] = 256,["270"] = 256,["271"] = 256,["272"] = 256,["273"] = 257,["276"] = 260,["277"] = 261,["278"] = 262,["279"] = 262,["280"] = 262,["281"] = 262,["282"] = 263,["284"] = 252,["285"] = 267,["286"] = 268,["289"] = 269,["290"] = 270,["293"] = 271,["294"] = 267,["295"] = 274,["296"] = 275,["297"] = 276,["300"] = 277,["301"] = 274,["302"] = 280,["303"] = 281,["304"] = 282,["305"] = 283,["306"] = 284,["308"] = 286,["310"] = 280,["311"] = 290,["312"] = 291,["313"] = 292,["316"] = 294,["317"] = 295,["318"] = 296,["319"] = 298,["320"] = 299,["321"] = 300,["322"] = 301,["323"] = 302,["324"] = 303,["325"] = 304,["329"] = 310,["330"] = 314,["331"] = 316,["332"] = 320,["333"] = 321,["334"] = 322,["335"] = 322,["336"] = 322,["337"] = 322,["338"] = 323,["339"] = 324,["343"] = 329,["344"] = 331,["345"] = 332,["347"] = 333,["348"] = 333,["350"] = 334,["351"] = 335,["352"] = 335,["354"] = 336,["355"] = 336,["357"] = 337,["358"] = 338,["359"] = 339,["360"] = 341,["361"] = 342,["362"] = 343,["365"] = 333,["368"] = 345,["369"] = 346,["370"] = 347,["371"] = 348,["372"] = 348,["373"] = 348,["374"] = 348,["378"] = 290,["379"] = 354,["380"] = 355,["381"] = 356,["382"] = 357,["383"] = 358,["384"] = 359,["385"] = 360,["386"] = 361,["387"] = 362,["388"] = 363,["389"] = 363,["390"] = 363,["391"] = 363,["397"] = 369,["400"] = 370,["401"] = 371,["404"] = 373,["405"] = 374,["406"] = 375,["407"] = 377,["409"] = 378,["410"] = 378,["412"] = 379,["413"] = 380,["414"] = 380,["416"] = 381,["417"] = 381,["419"] = 382,["420"] = 383,["421"] = 384,["422"] = 385,["423"] = 386,["424"] = 387,["425"] = 388,["426"] = 389,["427"] = 390,["432"] = 378,["435"] = 395,["436"] = 396,["439"] = 400,["440"] = 400,["441"] = 402,["442"] = 403,["443"] = 404,["445"] = 405,["446"] = 406,["447"] = 406,["449"] = 407,["450"] = 408,["451"] = 409,["452"] = 410,["454"] = 412,["455"] = 412,["456"] = 412,["457"] = 412,["461"] = 414,["462"] = 415,["463"] = 400,["464"] = 400,["465"] = 400,["466"] = 354,["467"] = 421,["468"] = 422,["470"] = 423,["471"] = 423,["473"] = 424,["474"] = 425,["475"] = 425,["477"] = 426,["478"] = 427,["479"] = 427,["481"] = 428,["482"] = 428,["484"] = 429,["487"] = 423,["490"] = 421,["491"] = 433,["492"] = 434,["493"] = 435,["495"] = 436,["496"] = 436,["498"] = 437,["499"] = 438,["500"] = 438,["502"] = 439,["503"] = 440,["504"] = 441,["505"] = 442,["506"] = 443,["508"] = 445,["509"] = 445,["511"] = 446,["512"] = 447,["513"] = 448,["514"] = 448,["515"] = 448,["516"] = 448,["518"] = 450,["522"] = 436,["525"] = 453,["526"] = 454,["527"] = 455,["528"] = 456,["531"] = 433,["532"] = 461,["534"] = 462,["535"] = 462,["536"] = 463,["537"] = 464,["538"] = 465,["540"] = 462,["543"] = 468,["544"] = 461});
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
    self.damageFilterManager:registerPostRuleHook(function(____, event, attacker, victim, isItem, abilityName) return self:onPostRuleDamage(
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
                    goto __continue18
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
            ::__continue18::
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
    if not abilityName and event.damagetype_const == 1 and bit.band(damageFlags, 16) == 0 and victim:HasModifier("modifier_evo_no_crit") then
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
    if not abilityName and event.damagetype_const == 1 and victim:HasModifier("modifier_evo_scarlet_edge_debuff") then
        local armor = victim:GetPhysicalArmorValue(false)
        if armor > 0 then
            local origMult = 1 - 0.06 * armor / (1 + 0.06 * armor)
            local newArmor = armor * 0.7
            local newMult = 1 - 0.06 * newArmor / (1 + 0.06 * newArmor)
            event.damage = event.damage * (newMult / math.max(0.05, origMult))
        end
    end
end
function ItemSystemManager.prototype.onPostRuleDamage(self, event, attacker, victim, isItem, abilityName)
    if event.damage <= 0 or attacker == victim then
        return
    end
    local damageFlags = event.damage_flags or 0
    if bit.band(damageFlags, 16) ~= 0 then
        return
    end
    if attacker:IsRealHero() and victim:IsRealHero() and victim:GetTeamNumber() ~= attacker:GetTeamNumber() and attacker:HasModifier("modifier_evo_bounty_katana_passive") then
        local victimPid = victim:GetPlayerOwnerID()
        if victim:GetLevel() > attacker:GetLevel() or EvoItemStateStore:getHeroKillstreak(victimPid) >= 3 then
            event.damage = event.damage * 1.12
        end
    end
    if abilityName ~= nil and not isItem and victim:GetTeamNumber() ~= attacker:GetTeamNumber() and attacker:HasModifier("modifier_evo_archmages_staff_passive") and getTotalBarrier(nil, victim, "magic_or_universal") > 0 then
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
                        goto __continue74
                    end
                    if not CHAMPION_CHARGE_ITEMS:has(item:GetAbilityName()) then
                        goto __continue74
                    end
                    foundChampionItem = true
                    local currentCharges = item:GetCurrentCharges()
                    local sourceCharges = currentCharges > 0 and currentCharges or EvoItemStateStore:getSavedChampionCharges(victimPid)
                    local nextCharges = math.floor(sourceCharges / 2)
                    item:SetCurrentCharges(nextCharges)
                    EvoItemStateStore:setSavedChampionCharges(victimPid, nextCharges)
                end
                ::__continue74::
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
                    goto __continue86
                end
                if not REFRESHER_IMMUNE_ITEMS:has(item:GetAbilityName()) then
                    goto __continue86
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
            ::__continue86::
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
                        goto __continue93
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
                ::__continue93::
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
                    goto __continue98
                end
                local hero = PlayerResource:GetSelectedHeroEntity(playerId)
                if not isValidUnit(nil, hero) then
                    goto __continue98
                end
                if self.refresherRestoreActive:has(hero:entindex()) then
                    goto __continue98
                end
                self:snapshotProtectedCooldowns(hero, now)
            end
            ::__continue98::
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
                    goto __continue103
                end
                local itemName = item:GetAbilityName()
                if itemName == "item_evo_hand_of_midas_2" or itemName == "item_evo_midas_blade" then
                    hasUpgradedMidas = true
                elseif itemName == "item_hand_of_midas" and vanillaMidasCharges == nil then
                    vanillaMidasCharges = item:GetCurrentCharges()
                end
                if not REFRESHER_IMMUNE_ITEMS:has(itemName) then
                    goto __continue103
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
            ::__continue103::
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
