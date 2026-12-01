local ____lualib = require("lualib_bundle")
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local Set = ____lualib.Set
local __TS__StringIncludes = ____lualib.__TS__StringIncludes
local __TS__Iterator = ____lualib.__TS__Iterator
local __TS__Spread = ____lualib.__TS__Spread
local __TS__Class = ____lualib.__TS__Class
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign
local __TS__ObjectEntries = ____lualib.__TS__ObjectEntries
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["14"] = 8,["15"] = 9,["16"] = 10,["17"] = 18,["18"] = 24,["19"] = 25,["20"] = 24,["21"] = 28,["22"] = 29,["23"] = 29,["24"] = 29,["25"] = 29,["26"] = 28,["27"] = 32,["28"] = 33,["29"] = 33,["30"] = 33,["31"] = 33,["32"] = 33,["33"] = 33,["34"] = 33,["35"] = 32,["36"] = 36,["37"] = 37,["38"] = 38,["39"] = 39,["41"] = 41,["42"] = 42,["45"] = 45,["46"] = 36,["47"] = 48,["48"] = 49,["49"] = 50,["51"] = 52,["52"] = 53,["54"] = 55,["55"] = 48,["56"] = 58,["57"] = 59,["58"] = 60,["59"] = 61,["61"] = 63,["62"] = 64,["64"] = 66,["65"] = 58,["66"] = 69,["67"] = 74,["68"] = 75,["70"] = 77,["71"] = 78,["72"] = 79,["73"] = 80,["74"] = 80,["75"] = 80,["76"] = 80,["77"] = 80,["79"] = 82,["80"] = 83,["81"] = 83,["82"] = 83,["83"] = 83,["84"] = 83,["86"] = 85,["87"] = 86,["88"] = 86,["89"] = 86,["90"] = 86,["91"] = 86,["93"] = 88,["94"] = 89,["95"] = 90,["96"] = 90,["97"] = 90,["98"] = 90,["99"] = 90,["101"] = 96,["102"] = 69,["103"] = 99,["104"] = 103,["105"] = 104,["107"] = 106,["108"] = 99,["109"] = 109,["110"] = 110,["113"] = 111,["114"] = 112,["115"] = 113,["116"] = 114,["117"] = 115,["119"] = 117,["120"] = 109,["121"] = 120,["122"] = 121,["125"] = 122,["126"] = 123,["127"] = 124,["130"] = 125,["131"] = 126,["132"] = 127,["134"] = 120,["135"] = 131,["136"] = 133,["137"] = 133,["139"] = 135,["140"] = 135,["142"] = 136,["143"] = 137,["144"] = 137,["146"] = 138,["147"] = 139,["149"] = 140,["150"] = 140,["152"] = 141,["153"] = 141,["154"] = 141,["155"] = 141,["156"] = 142,["160"] = 144,["161"] = 131,["162"] = 147,["163"] = 150,["164"] = 150,["166"] = 152,["167"] = 152,["169"] = 153,["170"] = 154,["171"] = 154,["173"] = 156,["174"] = 157,["175"] = 158,["176"] = 160,["177"] = 160,["179"] = 161,["182"] = 162,["183"] = 162,["185"] = 163,["186"] = 163,["187"] = 163,["188"] = 163,["189"] = 164,["190"] = 164,["192"] = 165,["193"] = 166,["194"] = 166,["195"] = 166,["196"] = 166,["197"] = 167,["198"] = 168,["199"] = 169,["200"] = 170,["205"] = 174,["206"] = 147,["207"] = 177,["208"] = 178,["209"] = 178,["211"] = 179,["212"] = 177,["213"] = 182,["214"] = 183,["215"] = 184,["217"] = 186,["219"] = 182,["220"] = 190,["221"] = 191,["222"] = 192,["223"] = 193,["224"] = 194,["225"] = 195,["227"] = 190,["228"] = 199,["229"] = 200,["230"] = 200,["232"] = 201,["233"] = 202,["234"] = 202,["236"] = 203,["237"] = 203,["239"] = 204,["240"] = 205,["241"] = 199,["242"] = 208,["243"] = 208,["244"] = 208,["246"] = 208,["247"] = 216,["248"] = 217,["249"] = 217,["251"] = 218,["252"] = 216,["253"] = 221,["254"] = 222,["255"] = 222,["257"] = 223,["258"] = 224,["259"] = 224,["261"] = 225,["262"] = 226,["263"] = 221,["264"] = 229,["265"] = 230,["266"] = 230,["268"] = 231,["269"] = 229,["270"] = 234,["271"] = 235,["272"] = 235,["274"] = 236,["275"] = 237,["276"] = 237,["277"] = 237,["278"] = 237,["279"] = 238,["280"] = 239,["281"] = 234,["282"] = 242,["283"] = 243,["286"] = 244,["287"] = 244,["288"] = 244,["289"] = 244,["290"] = 242,["291"] = 247,["292"] = 248,["293"] = 248,["295"] = 249,["296"] = 250,["297"] = 250,["299"] = 251,["300"] = 252,["301"] = 247,["302"] = 255,["303"] = 256,["306"] = 257,["307"] = 257,["308"] = 257,["309"] = 257,["310"] = 255,["311"] = 260,["312"] = 261,["313"] = 261,["315"] = 262,["316"] = 260,["317"] = 265,["318"] = 268,["319"] = 268,["321"] = 269,["322"] = 269,["324"] = 271,["327"] = 272,["328"] = 272,["329"] = 272,["330"] = 272,["331"] = 272,["332"] = 272,["333"] = 272,["334"] = 272,["335"] = 277,["336"] = 278,["337"] = 279,["339"] = 265,["340"] = 283,["341"] = 284,["342"] = 284,["344"] = 285,["345"] = 283,["346"] = 288,["347"] = 289,["348"] = 289,["350"] = 290,["351"] = 288,["352"] = 293,["353"] = 294,["354"] = 293,["355"] = 297,["356"] = 298,["357"] = 298,["359"] = 299,["360"] = 300,["361"] = 300,["363"] = 301,["364"] = 302,["365"] = 302,["366"] = 302,["367"] = 302,["368"] = 302,["369"] = 302,["370"] = 302,["371"] = 302,["372"] = 307,["373"] = 308,["374"] = 309,["376"] = 311,["377"] = 297,["378"] = 314,["379"] = 315,["380"] = 314,["381"] = 318,["382"] = 319,["383"] = 320,["384"] = 320,["385"] = 320,["386"] = 321,["388"] = 323,["389"] = 318,["390"] = 326,["391"] = 327,["392"] = 328,["393"] = 328,["396"] = 329,["397"] = 329,["399"] = 330,["400"] = 331,["401"] = 331,["403"] = 332,["404"] = 333,["405"] = 333,["407"] = 334,["408"] = 334,["409"] = 334,["410"] = 335,["411"] = 336,["416"] = 329,["419"] = 340,["420"] = 326,["421"] = 343,["422"] = 344,["423"] = 345,["424"] = 346,["426"] = 349,["427"] = 356,["428"] = 356,["429"] = 356,["430"] = 356,["432"] = 343,["433"] = 360,["434"] = 361,["435"] = 361,["437"] = 362,["438"] = 360,["439"] = 365,["440"] = 366,["443"] = 367,["444"] = 368,["445"] = 369,["448"] = 365,["449"] = 209,["450"] = 210,["451"] = 211,["452"] = 212,["453"] = 213,["454"] = 214});
local ____exports = {}
local barrierRegistry = __TS__New(Map)
local midasXpBypassPlayers = __TS__New(Set)
local midasXpBypassUntil = __TS__New(Map)
local STAT_POTION_MODIFIERS = {"modifier_evo_agility_potion", "modifier_evo_strength_potion", "modifier_evo_intelligence_potion"}
function ____exports.isValidUnit(self, unit)
    return unit ~= nil and not unit:IsNull() and IsValidEntity(unit) and unit:IsBaseNPC()
end
function ____exports.isHeroOrBoss(self, unit)
    return unit:IsRealHero() or unit:IsBossCreature() or __TS__StringIncludes(
        unit:GetUnitName(),
        "evo_boss"
    )
end
function ____exports.isWardOrBioTurret(self, unit)
    return unit:IsWard() or __TS__StringIncludes(
        unit:GetUnitName(),
        "ward"
    ) or __TS__StringIncludes(
        unit:GetUnitName(),
        "turret"
    )
end
function ____exports.getItemPotencyMultiplier(self, unit)
    if not unit:IsIllusion() and unit:IsRangedAttacker() then
        if unit:HasItemInInventory("item_evo_polar_spear") then
            return 1.2
        end
        if unit:HasItemInInventory("item_evo_boomerang_of_luck") then
            return 1.15
        end
    end
    return 1
end
function ____exports.getBestItemCdr(self, unit)
    if unit:HasItemInInventory("item_evo_tome_of_gaben_newell") or unit:HasItemInInventory("item_octarine_core") then
        return 25
    end
    if unit:HasItemInInventory("item_evo_half_octarine_amulet") then
        return 12
    end
    return 0
end
function ____exports.isHighestCdrItem(self, unit, myItemName)
    local best = ____exports.getBestItemCdr(nil, unit)
    if myItemName == "item_evo_tome_of_gaben_newell" then
        return best == 25 and not unit:HasItemInInventory("item_octarine_core")
    end
    if myItemName == "item_evo_half_octarine_amulet" then
        return best == 12
    end
    return false
end
function ____exports.getPrimaryAttrExtraBonus(self, hero, pct, universalPct)
    if not ____exports.isValidUnit(nil, hero) or not hero:IsHero() then
        return {str = 0, agi = 0, int = 0}
    end
    local primary = hero:GetPrimaryAttribute()
    local scale = pct / 100
    if primary == 0 then
        return {
            str = math.floor(hero:GetStrength() * scale),
            agi = 0,
            int = 0
        }
    end
    if primary == 1 then
        return {
            str = 0,
            agi = math.floor(hero:GetAgility() * scale),
            int = 0
        }
    end
    if primary == 2 then
        return {
            str = 0,
            agi = 0,
            int = math.floor(hero:GetIntellect(false) * scale)
        }
    end
    if primary == 3 then
        local uScale = universalPct / 100
        return {
            str = math.floor(hero:GetStrength() * uScale),
            agi = math.floor(hero:GetAgility() * uScale),
            int = math.floor(hero:GetIntellect(false) * uScale)
        }
    end
    return {str = 0, agi = 0, int = 0}
end
local function matchesBarrierFilter(self, kind, kindFilter)
    if kindFilter == "magic_or_universal" then
        return kind == "magic" or kind == "universal"
    end
    return true
end
function ____exports.registerBarrier(self, unit, key, handle)
    if not ____exports.isValidUnit(nil, unit) then
        return
    end
    local idx = unit:entindex()
    local unitMap = barrierRegistry:get(idx)
    if not unitMap then
        unitMap = __TS__New(Map)
        barrierRegistry:set(idx, unitMap)
    end
    unitMap:set(key, handle)
end
function ____exports.unregisterBarrier(self, unit, key)
    if not unit or unit:IsNull() then
        return
    end
    local idx = unit:entindex()
    local unitMap = barrierRegistry:get(idx)
    if not unitMap then
        return
    end
    unitMap:delete(key)
    if unitMap.size == 0 then
        barrierRegistry:delete(idx)
    end
end
function ____exports.getTotalBarrier(self, unit, kindFilter)
    if kindFilter == nil then
        kindFilter = "any"
    end
    if not ____exports.isValidUnit(nil, unit) then
        return 0
    end
    local unitMap = barrierRegistry:get(unit:entindex())
    if not unitMap then
        return 0
    end
    local total = 0
    for ____, handle in __TS__Iterator(unitMap:values()) do
        do
            if not matchesBarrierFilter(nil, handle.kind, kindFilter) then
                goto __continue33
            end
            local rem = math.max(
                0,
                handle:getRemaining()
            )
            total = total + rem
        end
        ::__continue33::
    end
    return total
end
function ____exports.applyBonusBarrierDamage(self, unit, extraDamage, kindFilter)
    if kindFilter == nil then
        kindFilter = "any"
    end
    if not ____exports.isValidUnit(nil, unit) or extraDamage <= 0 then
        return 0
    end
    local unitMap = barrierRegistry:get(unit:entindex())
    if not unitMap then
        return 0
    end
    local remainingToDrain = extraDamage
    local totalDrained = 0
    local entries = {__TS__Spread(unitMap:entries())}
    for ____, ____value in ipairs(entries) do
        local handle = ____value[2]
        do
            if remainingToDrain <= 0 then
                break
            end
            if not matchesBarrierFilter(nil, handle.kind, kindFilter) then
                goto __continue39
            end
            local available = math.max(
                0,
                handle:getRemaining()
            )
            if available <= 0 then
                goto __continue39
            end
            local toConsume = math.min(available, remainingToDrain)
            local consumed = math.max(
                0,
                handle:consume(toConsume)
            )
            totalDrained = totalDrained + consumed
            remainingToDrain = remainingToDrain - consumed
            if handle:getRemaining() <= 0 then
                handle:destroy()
            end
        end
        ::__continue39::
    end
    return totalDrained
end
function ____exports.destroyTargetBarriers(self, unit, maxAmount)
    if not ____exports.isValidUnit(nil, unit) or maxAmount <= 0 then
        return 0
    end
    return ____exports.applyBonusBarrierDamage(nil, unit, maxAmount, "any")
end
function ____exports.markMidasXpBypass(self, playerId, active)
    if active then
        midasXpBypassPlayers:add(playerId)
    else
        midasXpBypassPlayers:delete(playerId)
    end
end
function ____exports.markMidasXpBypassUntil(self, playerId, durationSeconds)
    local now = GameRules:GetDOTATime(false, true)
    local prev = midasXpBypassUntil:get(playerId) or 0
    local next = now + math.max(0, durationSeconds)
    if next > prev then
        midasXpBypassUntil:set(playerId, next)
    end
end
function ____exports.isMidasXpBypassActive(self, playerId)
    if midasXpBypassPlayers:has(playerId) then
        return true
    end
    local ____until = midasXpBypassUntil:get(playerId)
    if ____until == nil then
        return false
    end
    if GameRules:GetDOTATime(false, true) <= ____until then
        return true
    end
    midasXpBypassUntil:delete(playerId)
    return false
end
____exports.EvoItemStateStore = __TS__Class()
local EvoItemStateStore = ____exports.EvoItemStateStore
EvoItemStateStore.name = "EvoItemStateStore"
function EvoItemStateStore.prototype.____constructor(self)
end
function EvoItemStateStore.getCatFigureRemainingCharges(self, playerId)
    if not PlayerResource:IsValidPlayerID(playerId) then
        return 0
    end
    return self.catFigureCharges:get(playerId) or 4
end
function EvoItemStateStore.consumeCatFigureCharge(self, playerId)
    if not PlayerResource:IsValidPlayerID(playerId) then
        return false
    end
    local current = self:getCatFigureRemainingCharges(playerId)
    if current <= 0 then
        return false
    end
    self.catFigureCharges:set(playerId, current - 1)
    return true
end
function EvoItemStateStore.getBountyKatanaBonusDamage(self, playerId)
    if not PlayerResource:IsValidPlayerID(playerId) then
        return 0
    end
    return self.bountyKatanaBonusDamage:get(playerId) or 0
end
function EvoItemStateStore.addBountyKatanaBonusDamage(self, playerId, add)
    if not PlayerResource:IsValidPlayerID(playerId) then
        return 0
    end
    local prev = self:getBountyKatanaBonusDamage(playerId)
    local next = math.min(
        30,
        math.max(0, prev + add)
    )
    self.bountyKatanaBonusDamage:set(playerId, next)
    return next
end
function EvoItemStateStore.setSavedMidasCharges(self, playerId, charges)
    if not PlayerResource:IsValidPlayerID(playerId) then
        return
    end
    self.savedMidasCharges:set(
        playerId,
        math.max(0, charges)
    )
end
function EvoItemStateStore.consumeSavedMidasCharges(self, playerId)
    if not PlayerResource:IsValidPlayerID(playerId) then
        return nil
    end
    local saved = self.savedMidasCharges:get(playerId)
    if saved == nil then
        return nil
    end
    self.savedMidasCharges:delete(playerId)
    return saved
end
function EvoItemStateStore.setSavedChampionCharges(self, playerId, charges)
    if not PlayerResource:IsValidPlayerID(playerId) then
        return
    end
    self.savedChampionCharges:set(
        playerId,
        math.max(0, charges)
    )
end
function EvoItemStateStore.getSavedChampionCharges(self, playerId)
    if not PlayerResource:IsValidPlayerID(playerId) then
        return 0
    end
    return self.savedChampionCharges:get(playerId) or 0
end
function EvoItemStateStore.fortifyItem(self, item, bonusData, gemItemName, gemDisplayName)
    if gemItemName == nil then
        gemItemName = "item_evo_boss_gem"
    end
    if gemDisplayName == nil then
        gemDisplayName = gemItemName
    end
    if not item or item:IsNull() or not IsValidEntity(item) then
        return
    end
    self.fortifiedItems:set(
        item:entindex(),
        {
            gemItemName = gemItemName,
            gemDisplayName = gemDisplayName,
            bonuses = __TS__ObjectAssign({}, bonusData)
        }
    )
    local parent = item:GetParent()
    if ____exports.isValidUnit(nil, parent) then
        parent:AddNewModifier(parent, nil, "modifier_evo_fortified_bonus", {})
    end
end
function EvoItemStateStore.isItemFortified(self, item)
    if not item or item:IsNull() or not IsValidEntity(item) then
        return false
    end
    return self.fortifiedItems:has(item:entindex())
end
function EvoItemStateStore.getFortifiedRecord(self, item)
    if not item or item:IsNull() or not IsValidEntity(item) then
        return nil
    end
    return self.fortifiedItems:get(item:entindex())
end
function EvoItemStateStore.getFortifiedRecordByIndex(self, itemIndex)
    return self.fortifiedItems:get(itemIndex)
end
function EvoItemStateStore.transferFortification(self, fromIndex, toItem)
    if not toItem or toItem:IsNull() or not IsValidEntity(toItem) then
        return false
    end
    local record = self.fortifiedItems:get(fromIndex)
    if not record then
        return false
    end
    self.fortifiedItems:delete(fromIndex)
    self.fortifiedItems:set(
        toItem:entindex(),
        {
            gemItemName = record.gemItemName,
            gemDisplayName = record.gemDisplayName,
            bonuses = __TS__ObjectAssign({}, record.bonuses)
        }
    )
    local parent = toItem:GetParent()
    if ____exports.isValidUnit(nil, parent) then
        parent:AddNewModifier(parent, nil, "modifier_evo_fortified_bonus", {})
    end
    return true
end
function EvoItemStateStore.clearFortification(self, itemIndex)
    self.fortifiedItems:delete(itemIndex)
end
function EvoItemStateStore.getFortifiedEntries(self)
    local result = {}
    for ____, ____value in __TS__Iterator(self.fortifiedItems:entries()) do
        local itemIndex = ____value[1]
        local record = ____value[2]
        result[#result + 1] = {itemIndex = itemIndex, record = record}
    end
    return result
end
function EvoItemStateStore.getFortifiedBonuses(self, unit)
    local totals = {}
    if not ____exports.isValidUnit(nil, unit) then
        return totals
    end
    do
        local slot = 0
        while slot <= 5 do
            do
                local item = unit:GetItemInSlot(slot)
                if not item or item:IsNull() or not IsValidEntity(item) then
                    goto __continue93
                end
                local record = self.fortifiedItems:get(item:entindex())
                if not record then
                    goto __continue93
                end
                for ____, ____value in ipairs(__TS__ObjectEntries(record.bonuses)) do
                    local key = ____value[1]
                    local value = ____value[2]
                    if type(value) == "number" and value ~= 0 then
                        totals[key] = (totals[key] or 0) + value
                    end
                end
            end
            ::__continue93::
            slot = slot + 1
        end
    end
    return totals
end
function EvoItemStateStore.recordHeroKill(self, killerPid, victimPid)
    local hasValidVictim = victimPid ~= nil and PlayerResource:IsValidPlayerID(victimPid)
    if hasValidVictim and victimPid ~= nil then
        self.heroKillstreaks:set(victimPid, 0)
    end
    if killerPid ~= nil and PlayerResource:IsValidPlayerID(killerPid) and killerPid ~= victimPid and (not hasValidVictim or victimPid == nil or PlayerResource:GetTeam(killerPid) ~= PlayerResource:GetTeam(victimPid)) then
        self.heroKillstreaks:set(
            killerPid,
            (self.heroKillstreaks:get(killerPid) or 0) + 1
        )
    end
end
function EvoItemStateStore.getHeroKillstreak(self, playerId)
    if not PlayerResource:IsValidPlayerID(playerId) then
        return 0
    end
    return self.heroKillstreaks:get(playerId) or 0
end
function EvoItemStateStore.syncStatPotion(self, hero, keepModifierName)
    if not ____exports.isValidUnit(nil, hero) then
        return
    end
    for ____, modName in ipairs(STAT_POTION_MODIFIERS) do
        if modName ~= keepModifierName then
            hero:RemoveModifierByName(modName)
        end
    end
end
EvoItemStateStore.catFigureCharges = __TS__New(Map)
EvoItemStateStore.bountyKatanaBonusDamage = __TS__New(Map)
EvoItemStateStore.savedMidasCharges = __TS__New(Map)
EvoItemStateStore.savedChampionCharges = __TS__New(Map)
EvoItemStateStore.fortifiedItems = __TS__New(Map)
EvoItemStateStore.heroKillstreaks = __TS__New(Map)
return ____exports
