local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local __TS__ObjectKeys = ____lualib.__TS__ObjectKeys
local __TS__StringStartsWith = ____lualib.__TS__StringStartsWith
local __TS__StringSplit = ____lualib.__TS__StringSplit
local __TS__StringIncludes = ____lualib.__TS__StringIncludes
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter
local __TS__ObjectEntries = ____lualib.__TS__ObjectEntries
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["14"] = 2,["15"] = 2,["16"] = 3,["17"] = 3,["18"] = 3,["19"] = 4,["20"] = 4,["21"] = 4,["22"] = 16,["23"] = 23,["24"] = 30,["25"] = 37,["26"] = 43,["27"] = 49,["28"] = 49,["29"] = 49,["30"] = 57,["31"] = 57,["32"] = 50,["33"] = 51,["34"] = 52,["35"] = 53,["36"] = 54,["37"] = 55,["38"] = 57,["39"] = 59,["40"] = 60,["41"] = 61,["42"] = 62,["43"] = 63,["44"] = 64,["45"] = 66,["46"] = 66,["47"] = 66,["48"] = 66,["49"] = 66,["50"] = 67,["51"] = 67,["52"] = 67,["53"] = 67,["54"] = 67,["55"] = 68,["56"] = 68,["57"] = 68,["58"] = 68,["59"] = 68,["60"] = 59,["61"] = 71,["62"] = 72,["63"] = 73,["64"] = 74,["66"] = 81,["67"] = 82,["69"] = 71,["70"] = 86,["71"] = 87,["72"] = 88,["75"] = 89,["76"] = 90,["77"] = 86,["78"] = 93,["79"] = 94,["80"] = 95,["82"] = 96,["83"] = 96,["85"] = 97,["86"] = 98,["87"] = 98,["89"] = 100,["90"] = 101,["91"] = 102,["92"] = 104,["93"] = 104,["94"] = 104,["95"] = 104,["96"] = 104,["97"] = 104,["98"] = 104,["99"] = 104,["103"] = 112,["104"] = 93,["105"] = 115,["106"] = 116,["107"] = 117,["108"] = 118,["109"] = 119,["110"] = 119,["111"] = 119,["112"] = 119,["113"] = 119,["115"] = 115,["116"] = 127,["117"] = 128,["118"] = 129,["119"] = 127,["120"] = 132,["121"] = 133,["122"] = 134,["123"] = 135,["124"] = 137,["126"] = 138,["127"] = 138,["129"] = 140,["130"] = 141,["132"] = 144,["133"] = 146,["134"] = 149,["135"] = 150,["136"] = 150,["138"] = 152,["139"] = 153,["140"] = 154,["141"] = 156,["142"] = 156,["143"] = 156,["144"] = 157,["145"] = 157,["147"] = 158,["149"] = 161,["150"] = 162,["151"] = 162,["153"] = 164,["154"] = 165,["155"] = 165,["157"] = 167,["158"] = 168,["159"] = 168,["161"] = 170,["162"] = 171,["163"] = 172,["164"] = 172,["166"] = 174,["167"] = 175,["168"] = 176,["169"] = 178,["170"] = 178,["171"] = 178,["172"] = 179,["174"] = 180,["175"] = 180,["176"] = 181,["179"] = 182,["180"] = 180,["183"] = 184,["187"] = 187,["188"] = 188,["189"] = 189,["190"] = 190,["191"] = 191,["195"] = 195,["196"] = 195,["197"] = 196,["198"] = 197,["199"] = 198,["200"] = 198,["201"] = 198,["202"] = 198,["203"] = 198,["204"] = 199,["205"] = 201,["206"] = 201,["207"] = 201,["208"] = 201,["209"] = 201,["210"] = 201,["211"] = 201,["212"] = 208,["213"] = 209,["216"] = 210,["217"] = 211,["218"] = 211,["219"] = 212,["220"] = 213,["221"] = 214,["222"] = 215,["223"] = 216,["224"] = 217,["225"] = 218,["228"] = 221,["229"] = 222,["231"] = 201,["232"] = 201,["233"] = 195,["239"] = 132,["240"] = 230,["241"] = 231,["242"] = 232,["243"] = 233,["244"] = 234,["245"] = 235,["247"] = 237,["249"] = 240,["250"] = 241,["251"] = 242,["252"] = 243,["253"] = 244,["254"] = 245,["257"] = 230,["258"] = 250,["259"] = 251,["262"] = 252,["263"] = 253,["266"] = 254,["269"] = 256,["270"] = 259,["271"] = 261,["272"] = 261,["273"] = 262,["275"] = 263,["277"] = 260,["278"] = 265,["279"] = 265,["280"] = 266,["282"] = 267,["284"] = 264,["285"] = 268,["287"] = 250,["288"] = 272,["289"] = 273,["290"] = 274,["291"] = 275,["294"] = 276,["295"] = 278,["296"] = 279,["297"] = 280,["298"] = 281,["300"] = 284,["303"] = 285,["304"] = 286,["307"] = 288,["308"] = 289,["311"] = 291,["312"] = 292,["313"] = 293,["314"] = 294,["315"] = 300,["316"] = 301,["319"] = 305,["320"] = 306,["321"] = 272,["322"] = 312,["323"] = 313,["324"] = 313,["325"] = 313,["326"] = 314,["327"] = 315,["329"] = 317,["330"] = 318,["331"] = 313,["332"] = 313,["333"] = 312,["334"] = 329,["335"] = 330,["336"] = 331,["339"] = 332,["340"] = 333,["341"] = 334,["342"] = 335,["343"] = 335,["344"] = 335,["345"] = 335,["346"] = 335,["347"] = 340,["348"] = 340,["349"] = 340,["350"] = 340,["351"] = 340,["352"] = 340,["353"] = 340,["354"] = 329,["355"] = 343,["356"] = 344,["357"] = 345,["358"] = 346,["359"] = 346,["360"] = 346,["361"] = 346,["362"] = 343});
local ____exports = {}
local ____game_constants = require("data.game_constants")
local EVO_CONSTANTS = ____game_constants.EVO_CONSTANTS
local ____modifier_evo_creep_auras = require("modifiers.neutrals.modifier_evo_creep_auras")
local EVO_CREEP_AURA_MODIFIERS = ____modifier_evo_creep_auras.EVO_CREEP_AURA_MODIFIERS
local linkCreepAuraModifiers = ____modifier_evo_creep_auras.linkCreepAuraModifiers
local ____modifier_evo_creep_abilities = require("modifiers.neutrals.modifier_evo_creep_abilities")
local EVO_CREEP_ABILITY_MODIFIERS = ____modifier_evo_creep_abilities.EVO_CREEP_ABILITY_MODIFIERS
local linkCreepAbilityModifiers = ____modifier_evo_creep_abilities.linkCreepAbilityModifiers
local CAMP_BIOMASS_BY_SIZE = {small = 1, medium = 2, hard = 3, strong = 4}
local CAMP_MADSTONE_LEVEL_BY_SIZE = {small = 1, medium = 1, hard = 2, strong = 3}
local CAMP_TIER_BY_SIZE = {small = 0, medium = 1, hard = 2, strong = 3}
local AURA_CHANCE_BY_TIER = {[1] = 40, [2] = 65, [3] = 100}
local ABILITY_CHANCE_BY_TIER = {[1] = 30, [2] = 45, [3] = 70}
____exports.NeutralCampsManager = __TS__Class()
local NeutralCampsManager = ____exports.NeutralCampsManager
NeutralCampsManager.name = "NeutralCampsManager"
function NeutralCampsManager.prototype.____constructor(self, eventBus)
    self.eventBus = eventBus
    self.camps = {}
    self.creepSizeByEntIndex = __TS__New(Map)
    self.creepCampByEntIndex = __TS__New(Map)
    self.campConfig = {}
    self.sizeKeys = {}
    self.started = false
end
function NeutralCampsManager.prototype.init(self)
    linkCreepAuraModifiers(nil)
    linkCreepAbilityModifiers(nil)
    self:initNeutralAiGlobals()
    self:loadCampConfig()
    self:discoverCampTriggers()
    ListenToGameEvent(
        "game_rules_state_change",
        function() return self:onGameStateChange() end,
        nil
    )
    ListenToGameEvent(
        "entity_killed",
        function(event) return self:onEntityKilled(event) end,
        nil
    )
    ListenToGameEvent(
        "entity_hurt",
        function(event) return self:onEntityHurt(event) end,
        nil
    )
end
function NeutralCampsManager.prototype.initNeutralAiGlobals(self)
    local g = _G
    if g.AI_SPELLS == nil then
        g.AI_SPELLS = {never_use = {}, heal = {}, only_enemy = {}, buffs = {}}
    end
    if g.AI_UPDATE == nil then
        g.AI_UPDATE = 0.5
    end
end
function NeutralCampsManager.prototype.loadCampConfig(self)
    local raw = LoadKeyValues("scripts/npc/neutral_camps.txt")
    if not raw then
        return
    end
    self.campConfig = raw
    self.sizeKeys = __TS__ObjectKeys(raw)
end
function NeutralCampsManager.prototype.discoverCampTriggers(self)
    local triggers = Entities:FindAllByClassname("trigger_multiple")
    for ____, trigger in ipairs(triggers) do
        do
            if not trigger or trigger:IsNull() or not IsValidEntity(trigger) then
                goto __continue13
            end
            local name = trigger:GetName()
            if not __TS__StringStartsWith(name, "neutralcamp_") then
                goto __continue13
            end
            local parts = __TS__StringSplit(name, "_")
            local size = parts[2] or "small"
            local biome = parts[3] or "middle"
            local ____self_camps_0 = self.camps
            ____self_camps_0[#____self_camps_0 + 1] = {
                trigger = trigger,
                size = size,
                biome = biome,
                aliveCreepEntIndexes = {},
                madstoneReady = false
            }
        end
        ::__continue13::
    end
    print(("[Evo] NeutralCampsManager discovered " .. tostring(#self.camps)) .. " neutral camp trigger(s).")
end
function NeutralCampsManager.prototype.onGameStateChange(self)
    if GameRules:State_Get() == 10 and not self.started then
        self.started = true
        self:spawnAllCamps()
        GameRules:GetGameModeEntity():SetContextThink(
            "EvoNeutralCampsThink",
            function() return self:onRespawnThink() end,
            EVO_CONSTANTS.NEUTRAL_CAMP_RESPAWN_SECONDS
        )
    end
end
function NeutralCampsManager.prototype.onRespawnThink(self)
    self:spawnAllCamps()
    return EVO_CONSTANTS.NEUTRAL_CAMP_RESPAWN_SECONDS
end
function NeutralCampsManager.prototype.spawnAllCamps(self)
    local matchTime = GameRules:GetDOTATime(false, false)
    local allowHardAndStrong = matchTime >= EVO_CONSTANTS.CAMP_HARD_SPAWN_UNLOCK_SECONDS
    local targetLevel = self:getNeutralLevel()
    for ____, camp in ipairs(self.camps) do
        do
            if not camp.trigger or camp.trigger:IsNull() or not IsValidEntity(camp.trigger) then
                goto __continue22
            end
            if not allowHardAndStrong and (camp.size == "hard" or camp.size == "strong") then
                goto __continue22
            end
            self:pruneCampAliveCreeps(camp)
            local maxUnits = IsInToolsMode() and EVO_CONSTANTS.NEUTRAL_CAMP_MAX_UNITS_DEV or EVO_CONSTANTS.NEUTRAL_CAMP_MAX_UNITS
            local remainingSlots = maxUnits - #camp.aliveCreepEntIndexes
            if remainingSlots <= 0 then
                goto __continue22
            end
            local size = camp.size
            if __TS__StringIncludes(size, "random") and #self.sizeKeys > 0 then
                local candidateSizes = allowHardAndStrong and self.sizeKeys or __TS__ArrayFilter(
                    self.sizeKeys,
                    function(____, s) return s ~= "hard" and s ~= "strong" end
                )
                if #candidateSizes == 0 then
                    goto __continue22
                end
                size = candidateSizes[RandomInt(0, #candidateSizes - 1) + 1]
            end
            local sizeData = self.campConfig[size]
            if not sizeData then
                goto __continue22
            end
            local biomeData = sizeData[camp.biome]
            if not biomeData then
                goto __continue22
            end
            local packKeys = __TS__ObjectKeys(biomeData)
            if #packKeys == 0 then
                goto __continue22
            end
            local chosenKey = packKeys[RandomInt(0, #packKeys - 1) + 1]
            local pack = biomeData[chosenKey]
            if not pack then
                goto __continue22
            end
            local origin = camp.trigger:GetAbsOrigin()
            local tier = CAMP_TIER_BY_SIZE[size] or 0
            local spawnQueue = {}
            for ____, ____value in ipairs(__TS__ObjectEntries(pack)) do
                local creepName = ____value[1]
                local rawCount = ____value[2]
                local count = tonumber(rawCount) or 1
                do
                    local i = 0
                    while i < count do
                        if #spawnQueue >= remainingSlots then
                            break
                        end
                        spawnQueue[#spawnQueue + 1] = creepName
                        i = i + 1
                    end
                end
                if #spawnQueue >= remainingSlots then
                    break
                end
            end
            local auraLeaderIdx = -1
            if tier >= 1 and #spawnQueue > 0 then
                local auraChance = AURA_CHANCE_BY_TIER[tier] or 0
                if RandomInt(1, 100) <= auraChance then
                    auraLeaderIdx = RandomInt(0, #spawnQueue - 1)
                end
            end
            do
                local idx = 0
                while idx < #spawnQueue do
                    local creepName = spawnQueue[idx + 1]
                    local isAuraLeader = idx == auraLeaderIdx
                    local offset = Vector(
                        RandomFloat(-80, 80),
                        RandomFloat(-80, 80),
                        0
                    )
                    local spawnPos = Vector(origin.x + offset.x, origin.y + offset.y, origin.z)
                    CreateUnitByNameAsync(
                        creepName,
                        spawnPos,
                        true,
                        nil,
                        nil,
                        4,
                        function(unit)
                            if not unit or unit:IsNull() or not IsValidEntity(unit) then
                                return
                            end
                            local entIndex = unit:entindex()
                            local ____camp_aliveCreepEntIndexes_1 = camp.aliveCreepEntIndexes
                            ____camp_aliveCreepEntIndexes_1[#____camp_aliveCreepEntIndexes_1 + 1] = entIndex
                            self.creepSizeByEntIndex:set(entIndex, size)
                            self.creepCampByEntIndex:set(entIndex, camp)
                            camp.madstoneReady = true
                            if unit:IsCreature() then
                                local levelDelta = targetLevel - unit:GetLevel()
                                if levelDelta > 0 then
                                    unit:CreatureLevelUp(levelDelta)
                                end
                            end
                            if tier >= 1 then
                                self:applyTierEnhancements(unit, tier, isAuraLeader)
                            end
                        end
                    )
                    idx = idx + 1
                end
            end
        end
        ::__continue22::
    end
end
function NeutralCampsManager.prototype.applyTierEnhancements(self, unit, tier, isAuraLeader)
    if isAuraLeader and #EVO_CREEP_AURA_MODIFIERS > 0 then
        local auraName = EVO_CREEP_AURA_MODIFIERS[RandomInt(0, #EVO_CREEP_AURA_MODIFIERS - 1) + 1]
        local auraMod = unit:AddNewModifier(unit, nil, auraName, {})
        if auraMod ~= nil then
            auraMod:SetStackCount(tier)
        end
        unit:SetModelScale(unit:GetModelScale() * 1.15)
    end
    local abilityChance = ABILITY_CHANCE_BY_TIER[tier] or 0
    if #EVO_CREEP_ABILITY_MODIFIERS > 0 and RandomInt(1, 100) <= abilityChance then
        local abilityName = EVO_CREEP_ABILITY_MODIFIERS[RandomInt(0, #EVO_CREEP_ABILITY_MODIFIERS - 1) + 1]
        local abilityMod = unit:AddNewModifier(unit, nil, abilityName, {})
        if abilityMod ~= nil then
            abilityMod:SetStackCount(tier)
        end
    end
end
function NeutralCampsManager.prototype.onEntityHurt(self, event)
    if event.entindex_killed == nil then
        return
    end
    local victim = EntIndexToHScript(event.entindex_killed)
    if not victim or victim:IsNull() or not IsValidEntity(victim) or not victim:IsBaseNPC() then
        return
    end
    if victim:GetTeamNumber() ~= 4 then
        return
    end
    local aiHolder = victim
    if aiHolder.hAI ~= nil and aiHolder.hAI.OnTakeDamage ~= nil then
        local ____temp_2
        if event.entindex_attacker ~= nil then
            ____temp_2 = EntIndexToHScript(event.entindex_attacker)
        else
            ____temp_2 = nil
        end
        local attacker = ____temp_2
        local ____temp_3
        if event.entindex_inflictor ~= nil then
            ____temp_3 = EntIndexToHScript(event.entindex_inflictor)
        else
            ____temp_3 = nil
        end
        local ability = ____temp_3
        aiHolder.hAI:OnTakeDamage(attacker, event.damage, ability)
    end
end
function NeutralCampsManager.prototype.onEntityKilled(self, event)
    local victimIndex = event.entindex_killed
    local size = self.creepSizeByEntIndex:get(victimIndex)
    if size == nil then
        return
    end
    self.creepSizeByEntIndex:delete(victimIndex)
    local camp = self.creepCampByEntIndex:get(victimIndex)
    self.creepCampByEntIndex:delete(victimIndex)
    if camp then
        self:pruneCampAliveCreeps(camp, victimIndex)
    end
    if event.entindex_attacker == nil then
        return
    end
    local attacker = EntIndexToHScript(event.entindex_attacker)
    if not attacker or attacker:IsNull() or not IsValidEntity(attacker) or not attacker:IsBaseNPC() then
        return
    end
    local playerId = attacker:GetPlayerOwnerID()
    if not PlayerResource:IsValidPlayerID(playerId) then
        return
    end
    if camp and camp.madstoneReady and #camp.aliveCreepEntIndexes == 0 then
        camp.madstoneReady = false
        local victim = EntIndexToHScript(victimIndex)
        local dropPos = victim and not victim:IsNull() and IsValidEntity(victim) and victim:GetAbsOrigin() or (camp.trigger and not camp.trigger:IsNull() and IsValidEntity(camp.trigger) and camp.trigger:GetAbsOrigin() or nil)
        if dropPos ~= nil then
            self:dropMadstoneBundle(dropPos, size)
        end
    end
    local reward = CAMP_BIOMASS_BY_SIZE[size] or 1
    self.eventBus:emit("biomass_collected", {playerId = playerId, amount = reward})
end
function NeutralCampsManager.prototype.pruneCampAliveCreeps(self, camp, excludeEntIndex)
    camp.aliveCreepEntIndexes = __TS__ArrayFilter(
        camp.aliveCreepEntIndexes,
        function(____, entIndex)
            if excludeEntIndex ~= nil and entIndex == excludeEntIndex then
                return false
            end
            local ent = EntIndexToHScript(entIndex)
            return ent ~= nil and not ent:IsNull() and IsValidEntity(ent) and ent:IsBaseNPC() and ent:IsAlive() and ent:GetTeamNumber() == 4
        end
    )
end
function NeutralCampsManager.prototype.dropMadstoneBundle(self, origin, size)
    local bundle = CreateItem("item_madstone_bundle", nil, nil)
    if not bundle or bundle:IsNull() or not IsValidEntity(bundle) then
        return
    end
    bundle:SetLevel(CAMP_MADSTONE_LEVEL_BY_SIZE[size] or 1)
    bundle:SetPurchaseTime(0)
    CreateItemOnPositionSync(origin, bundle)
    local destination = Vector(
        origin.x + RandomFloat(-75, 75),
        origin.y + RandomFloat(-75, 75),
        origin.z
    )
    bundle:LaunchLoot(
        false,
        200,
        0.5,
        destination,
        nil
    )
end
function NeutralCampsManager.prototype.getNeutralLevel(self)
    local minutes = GameRules:GetDOTATime(false, false) / 60
    local stepped = math.floor(minutes - minutes % 3)
    return math.min(
        EVO_CONSTANTS.MAX_HERO_LEVEL,
        math.max(1, stepped)
    )
end
return ____exports
