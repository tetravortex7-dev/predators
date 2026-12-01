local ____lualib = require("lualib_bundle")
local Set = ____lualib.Set
local __TS__New = ____lualib.__TS__New
local __TS__Class = ____lualib.__TS__Class
local Map = ____lualib.Map
local __TS__ObjectValues = ____lualib.__TS__ObjectValues
local __TS__ObjectKeys = ____lualib.__TS__ObjectKeys
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["11"] = 2,["12"] = 3,["13"] = 4,["14"] = 5,["15"] = 6,["16"] = 7,["17"] = 8,["18"] = 10,["19"] = 10,["20"] = 14,["21"] = 14,["22"] = 14,["23"] = 14,["24"] = 14,["25"] = 14,["26"] = 14,["27"] = 14,["28"] = 14,["29"] = 14,["30"] = 25,["31"] = 31,["32"] = 37,["33"] = 37,["34"] = 37,["35"] = 42,["36"] = 42,["37"] = 43,["38"] = 44,["39"] = 38,["40"] = 39,["41"] = 41,["42"] = 47,["43"] = 48,["44"] = 50,["45"] = 51,["46"] = 52,["47"] = 52,["48"] = 52,["49"] = 52,["50"] = 52,["51"] = 51,["52"] = 55,["53"] = 55,["54"] = 55,["55"] = 55,["56"] = 55,["57"] = 55,["58"] = 55,["59"] = 56,["60"] = 55,["61"] = 55,["62"] = 58,["63"] = 58,["64"] = 58,["65"] = 58,["66"] = 58,["67"] = 59,["68"] = 58,["69"] = 58,["70"] = 62,["71"] = 62,["72"] = 62,["73"] = 62,["74"] = 62,["75"] = 63,["76"] = 63,["77"] = 63,["78"] = 63,["79"] = 63,["80"] = 64,["81"] = 64,["82"] = 64,["83"] = 64,["84"] = 64,["85"] = 66,["86"] = 66,["87"] = 68,["88"] = 69,["89"] = 70,["90"] = 66,["91"] = 66,["92"] = 66,["93"] = 47,["94"] = 76,["95"] = 77,["96"] = 78,["97"] = 79,["98"] = 80,["99"] = 81,["100"] = 82,["103"] = 86,["104"] = 87,["105"] = 88,["106"] = 89,["108"] = 90,["109"] = 91,["110"] = 91,["112"] = 92,["113"] = 93,["114"] = 94,["115"] = 95,["120"] = 98,["121"] = 99,["122"] = 100,["123"] = 101,["124"] = 102,["129"] = 108,["130"] = 109,["131"] = 111,["133"] = 112,["134"] = 111,["136"] = 111,["138"] = 114,["139"] = 111,["141"] = 111,["142"] = 116,["143"] = 117,["144"] = 118,["145"] = 119,["146"] = 120,["151"] = 126,["152"] = 76,["153"] = 129,["154"] = 130,["155"] = 130,["157"] = 131,["158"] = 132,["159"] = 132,["160"] = 132,["162"] = 133,["163"] = 129,["164"] = 136,["165"] = 137,["168"] = 138,["169"] = 139,["172"] = 140,["173"] = 136,["174"] = 143,["175"] = 150,["176"] = 153,["177"] = 158,["178"] = 159,["179"] = 160,["180"] = 160,["181"] = 160,["182"] = 160,["183"] = 161,["184"] = 162,["187"] = 166,["188"] = 167,["189"] = 168,["190"] = 169,["193"] = 174,["194"] = 179,["195"] = 181,["196"] = 184,["199"] = 189,["200"] = 193,["201"] = 194,["202"] = 195,["203"] = 196,["204"] = 197,["205"] = 198,["208"] = 203,["209"] = 210,["211"] = 143,["212"] = 214,["213"] = 215,["216"] = 216,["217"] = 217,["218"] = 218,["219"] = 218,["220"] = 218,["221"] = 218,["222"] = 219,["225"] = 222,["226"] = 223,["227"] = 224,["228"] = 224,["229"] = 224,["230"] = 224,["231"] = 225,["233"] = 214,["234"] = 229,["235"] = 230,["238"] = 231,["239"] = 232,["242"] = 233,["243"] = 229,["244"] = 236,["245"] = 237,["246"] = 238,["249"] = 239,["250"] = 236,["251"] = 242,["252"] = 243,["253"] = 244,["254"] = 245,["255"] = 246,["257"] = 248,["259"] = 242,["260"] = 252,["261"] = 253,["262"] = 254,["265"] = 256,["266"] = 257,["267"] = 258,["268"] = 260,["269"] = 261,["270"] = 262,["271"] = 263,["272"] = 264,["273"] = 265,["274"] = 266,["278"] = 272,["279"] = 276,["280"] = 278,["281"] = 282,["282"] = 283,["283"] = 284,["284"] = 284,["285"] = 284,["286"] = 284,["287"] = 285,["288"] = 286,["292"] = 291,["293"] = 293,["294"] = 294,["296"] = 295,["297"] = 295,["299"] = 296,["300"] = 297,["301"] = 297,["303"] = 298,["304"] = 298,["306"] = 299,["307"] = 300,["308"] = 301,["309"] = 303,["310"] = 304,["311"] = 305,["314"] = 295,["317"] = 307,["318"] = 308,["319"] = 309,["320"] = 310,["321"] = 310,["322"] = 310,["323"] = 310,["327"] = 252,["328"] = 316,["329"] = 317,["330"] = 318,["331"] = 319,["332"] = 320,["333"] = 321,["334"] = 322,["335"] = 323,["336"] = 324,["337"] = 325,["338"] = 325,["339"] = 325,["340"] = 325,["346"] = 331,["349"] = 332,["350"] = 333,["353"] = 335,["354"] = 336,["355"] = 337,["356"] = 339,["358"] = 340,["359"] = 340,["361"] = 341,["362"] = 342,["363"] = 342,["365"] = 343,["366"] = 343,["368"] = 344,["369"] = 345,["370"] = 346,["371"] = 347,["372"] = 348,["373"] = 349,["374"] = 350,["375"] = 351,["376"] = 352,["381"] = 340,["384"] = 357,["385"] = 358,["388"] = 362,["389"] = 362,["390"] = 364,["391"] = 365,["392"] = 366,["394"] = 367,["395"] = 368,["396"] = 368,["398"] = 369,["399"] = 370,["400"] = 371,["401"] = 372,["403"] = 374,["404"] = 374,["405"] = 374,["406"] = 374,["410"] = 376,["411"] = 377,["412"] = 362,["413"] = 362,["414"] = 362,["415"] = 316,["416"] = 383,["417"] = 384,["419"] = 385,["420"] = 385,["422"] = 386,["423"] = 387,["424"] = 387,["426"] = 388,["427"] = 389,["428"] = 389,["430"] = 390,["431"] = 390,["433"] = 391,["436"] = 385,["439"] = 383,["440"] = 395,["441"] = 396,["442"] = 397,["444"] = 398,["445"] = 398,["447"] = 399,["448"] = 400,["449"] = 400,["451"] = 401,["452"] = 402,["453"] = 403,["454"] = 404,["455"] = 405,["457"] = 407,["458"] = 407,["460"] = 408,["461"] = 409,["462"] = 410,["463"] = 410,["464"] = 410,["465"] = 410,["467"] = 412,["471"] = 398,["474"] = 415,["475"] = 416,["476"] = 417,["477"] = 418,["480"] = 395,["481"] = 423,["483"] = 424,["484"] = 424,["485"] = 425,["486"] = 426,["487"] = 427,["489"] = 424,["492"] = 430,["493"] = 423});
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
    19,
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
        if event.order_type == 19 then
            local targetSlot = event.entindex_target
            if targetSlot >= 0 and targetSlot <= 16 then
                for ____, unitIdx in ipairs(__TS__ObjectValues(event.units)) do
                    do
                        local unit = EntIndexToHScript(unitIdx)
                        if not isValidUnit(nil, unit) then
                            goto __continue18
                        end
                        local slotItem = unit:GetItemInSlot(targetSlot)
                        if slotItem and not slotItem:IsNull() and IsValidEntity(slotItem) and EvoItemStateStore:isItemFortified(slotItem) then
                            self:notifyBlockedOrder(event.issuer_player_id_const)
                            return false
                        end
                    end
                    ::__continue18::
                end
            elseif targetSlot > 16 then
                local targetEnt = EntIndexToHScript(targetSlot)
                if self:isFortifiedItemEntity(targetEnt) then
                    self:notifyBlockedOrder(event.issuer_player_id_const)
                    return false
                end
            end
        end
    end
    if event.order_type == 8 and event.entindex_ability > 0 then
        local abilityEnt = EntIndexToHScript(event.entindex_ability)
        local ____abilityEnt_2 = abilityEnt
        if ____abilityEnt_2 then
            local ____opt_0 = abilityEnt.IsNull
            ____abilityEnt_2 = not (____opt_0 and ____opt_0(abilityEnt))
        end
        local ____temp_5 = ____abilityEnt_2 and IsValidEntity(abilityEnt)
        if ____temp_5 then
            local ____opt_3 = abilityEnt.GetAbilityName
            ____temp_5 = (____opt_3 and ____opt_3(abilityEnt)) == "item_refresher"
        end
        if ____temp_5 then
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
function ItemSystemManager.prototype.isFortifiedItemEntity(self, ent)
    if not ent or ent:IsNull() or not IsValidEntity(ent) then
        return false
    end
    local candidate = ent
    local ____opt_6 = candidate.IsItem
    if not (____opt_6 and ____opt_6(candidate)) then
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
                        goto __continue66
                    end
                    if not CHAMPION_CHARGE_ITEMS:has(item:GetAbilityName()) then
                        goto __continue66
                    end
                    foundChampionItem = true
                    local currentCharges = item:GetCurrentCharges()
                    local sourceCharges = currentCharges > 0 and currentCharges or EvoItemStateStore:getSavedChampionCharges(victimPid)
                    local nextCharges = math.floor(sourceCharges / 2)
                    item:SetCurrentCharges(nextCharges)
                    EvoItemStateStore:setSavedChampionCharges(victimPid, nextCharges)
                end
                ::__continue66::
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
                    goto __continue78
                end
                if not REFRESHER_IMMUNE_ITEMS:has(item:GetAbilityName()) then
                    goto __continue78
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
            ::__continue78::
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
                        goto __continue85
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
                ::__continue85::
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
                    goto __continue90
                end
                local hero = PlayerResource:GetSelectedHeroEntity(playerId)
                if not isValidUnit(nil, hero) then
                    goto __continue90
                end
                if self.refresherRestoreActive:has(hero:entindex()) then
                    goto __continue90
                end
                self:snapshotProtectedCooldowns(hero, now)
            end
            ::__continue90::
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
                    goto __continue95
                end
                local itemName = item:GetAbilityName()
                if itemName == "item_evo_hand_of_midas_2" or itemName == "item_evo_midas_blade" then
                    hasUpgradedMidas = true
                elseif itemName == "item_hand_of_midas" and vanillaMidasCharges == nil then
                    vanillaMidasCharges = item:GetCurrentCharges()
                end
                if not REFRESHER_IMMUNE_ITEMS:has(itemName) then
                    goto __continue95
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
            ::__continue95::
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
