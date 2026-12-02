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
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["14"] = 8,["15"] = 9,["16"] = 10,["17"] = 18,["18"] = 24,["19"] = 25,["20"] = 25,["22"] = 26,["23"] = 26,["25"] = 27,["26"] = 24,["27"] = 30,["28"] = 31,["29"] = 31,["30"] = 31,["31"] = 31,["32"] = 30,["33"] = 34,["34"] = 35,["35"] = 35,["36"] = 35,["37"] = 35,["38"] = 35,["39"] = 35,["40"] = 35,["41"] = 34,["42"] = 38,["43"] = 39,["44"] = 40,["45"] = 41,["47"] = 43,["48"] = 44,["51"] = 47,["52"] = 38,["53"] = 50,["54"] = 51,["55"] = 52,["57"] = 54,["58"] = 55,["60"] = 57,["61"] = 50,["62"] = 60,["63"] = 61,["64"] = 62,["65"] = 63,["67"] = 65,["68"] = 66,["70"] = 68,["71"] = 60,["72"] = 71,["73"] = 76,["74"] = 77,["76"] = 79,["77"] = 80,["78"] = 81,["79"] = 82,["80"] = 82,["81"] = 82,["82"] = 82,["83"] = 82,["85"] = 84,["86"] = 85,["87"] = 85,["88"] = 85,["89"] = 85,["90"] = 85,["92"] = 87,["93"] = 88,["94"] = 88,["95"] = 88,["96"] = 88,["97"] = 88,["99"] = 90,["100"] = 91,["101"] = 92,["102"] = 92,["103"] = 92,["104"] = 92,["105"] = 92,["107"] = 98,["108"] = 71,["109"] = 101,["110"] = 105,["111"] = 106,["113"] = 108,["114"] = 101,["115"] = 111,["116"] = 112,["119"] = 113,["120"] = 114,["121"] = 115,["122"] = 116,["123"] = 117,["125"] = 119,["126"] = 111,["127"] = 122,["128"] = 123,["131"] = 124,["132"] = 125,["133"] = 126,["136"] = 127,["137"] = 128,["138"] = 129,["140"] = 122,["141"] = 133,["142"] = 135,["143"] = 135,["145"] = 137,["146"] = 137,["148"] = 138,["149"] = 139,["150"] = 139,["152"] = 140,["153"] = 141,["155"] = 142,["156"] = 142,["158"] = 143,["159"] = 143,["160"] = 143,["161"] = 143,["162"] = 144,["166"] = 146,["167"] = 133,["168"] = 149,["169"] = 152,["170"] = 152,["172"] = 154,["173"] = 154,["175"] = 155,["176"] = 156,["177"] = 156,["179"] = 158,["180"] = 159,["181"] = 160,["182"] = 162,["183"] = 162,["185"] = 163,["188"] = 164,["189"] = 164,["191"] = 165,["192"] = 165,["193"] = 165,["194"] = 165,["195"] = 166,["196"] = 166,["198"] = 167,["199"] = 168,["200"] = 168,["201"] = 168,["202"] = 168,["203"] = 169,["204"] = 170,["205"] = 171,["206"] = 172,["211"] = 176,["212"] = 149,["213"] = 179,["214"] = 180,["215"] = 180,["217"] = 181,["218"] = 179,["219"] = 184,["220"] = 185,["221"] = 186,["223"] = 188,["225"] = 184,["226"] = 192,["227"] = 193,["228"] = 194,["229"] = 195,["230"] = 196,["231"] = 197,["233"] = 192,["234"] = 201,["235"] = 202,["236"] = 202,["238"] = 203,["239"] = 204,["240"] = 204,["242"] = 205,["243"] = 205,["245"] = 206,["246"] = 207,["247"] = 201,["248"] = 210,["249"] = 210,["250"] = 210,["252"] = 210,["253"] = 218,["254"] = 219,["255"] = 219,["257"] = 220,["258"] = 218,["259"] = 223,["260"] = 224,["261"] = 224,["263"] = 225,["264"] = 226,["265"] = 226,["267"] = 227,["268"] = 228,["269"] = 223,["270"] = 231,["271"] = 232,["272"] = 232,["274"] = 233,["275"] = 231,["276"] = 236,["277"] = 237,["278"] = 237,["280"] = 238,["281"] = 239,["282"] = 239,["283"] = 239,["284"] = 239,["285"] = 240,["286"] = 241,["287"] = 236,["288"] = 244,["289"] = 245,["292"] = 246,["293"] = 246,["294"] = 246,["295"] = 246,["296"] = 244,["297"] = 249,["298"] = 250,["299"] = 250,["301"] = 251,["302"] = 252,["303"] = 252,["305"] = 253,["306"] = 254,["307"] = 249,["308"] = 257,["309"] = 258,["312"] = 259,["313"] = 259,["314"] = 259,["315"] = 259,["316"] = 257,["317"] = 262,["318"] = 263,["319"] = 263,["321"] = 264,["322"] = 262,["323"] = 267,["324"] = 270,["325"] = 270,["327"] = 271,["328"] = 271,["330"] = 273,["333"] = 274,["334"] = 274,["335"] = 274,["336"] = 274,["337"] = 274,["338"] = 274,["339"] = 274,["340"] = 274,["341"] = 279,["342"] = 280,["343"] = 281,["345"] = 267,["346"] = 285,["347"] = 286,["348"] = 286,["350"] = 287,["351"] = 285,["352"] = 290,["353"] = 291,["354"] = 291,["356"] = 292,["357"] = 290,["358"] = 295,["359"] = 296,["360"] = 295,["361"] = 299,["362"] = 300,["363"] = 300,["365"] = 301,["366"] = 302,["367"] = 302,["369"] = 303,["370"] = 304,["371"] = 304,["372"] = 304,["373"] = 304,["374"] = 304,["375"] = 304,["376"] = 304,["377"] = 304,["378"] = 309,["379"] = 310,["380"] = 311,["382"] = 313,["383"] = 299,["384"] = 316,["385"] = 317,["386"] = 316,["387"] = 320,["388"] = 321,["389"] = 322,["390"] = 322,["391"] = 322,["392"] = 323,["394"] = 325,["395"] = 320,["396"] = 328,["397"] = 329,["398"] = 330,["399"] = 330,["402"] = 331,["403"] = 331,["405"] = 332,["406"] = 333,["407"] = 333,["409"] = 334,["410"] = 335,["411"] = 335,["413"] = 336,["414"] = 336,["415"] = 336,["416"] = 337,["417"] = 338,["422"] = 331,["425"] = 342,["426"] = 328,["427"] = 345,["428"] = 346,["429"] = 347,["430"] = 348,["432"] = 351,["433"] = 358,["434"] = 358,["435"] = 358,["436"] = 358,["438"] = 345,["439"] = 362,["440"] = 363,["441"] = 363,["443"] = 364,["444"] = 362,["445"] = 367,["446"] = 368,["449"] = 369,["450"] = 370,["451"] = 371,["454"] = 367,["455"] = 211,["456"] = 212,["457"] = 213,["458"] = 214,["459"] = 215,["460"] = 216});
local ____exports = {}
local barrierRegistry = __TS__New(Map)
local midasXpBypassPlayers = __TS__New(Set)
local midasXpBypassUntil = __TS__New(Map)
local STAT_POTION_MODIFIERS = {"modifier_evo_agility_potion", "modifier_evo_strength_potion", "modifier_evo_intelligence_potion"}
function ____exports.isValidUnit(self, unit)
    if unit == nil or unit:IsNull() then
        return false
    end
    if not IsServer() then
        return true
    end
    return IsValidEntity(unit) and unit:IsBaseNPC()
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
                goto __continue35
            end
            local rem = math.max(
                0,
                handle:getRemaining()
            )
            total = total + rem
        end
        ::__continue35::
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
                goto __continue41
            end
            local available = math.max(
                0,
                handle:getRemaining()
            )
            if available <= 0 then
                goto __continue41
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
        ::__continue41::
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
                    goto __continue95
                end
                local record = self.fortifiedItems:get(item:entindex())
                if not record then
                    goto __continue95
                end
                for ____, ____value in ipairs(__TS__ObjectEntries(record.bonuses)) do
                    local key = ____value[1]
                    local value = ____value[2]
                    if type(value) == "number" and value ~= 0 then
                        totals[key] = (totals[key] or 0) + value
                    end
                end
            end
            ::__continue95::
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
