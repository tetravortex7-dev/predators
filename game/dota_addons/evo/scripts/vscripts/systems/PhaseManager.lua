local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local Set = ____lualib.Set
local __TS__New = ____lualib.__TS__New
local __TS__ArrayMap = ____lualib.__TS__ArrayMap
local __TS__ArraySplice = ____lualib.__TS__ArraySplice
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["10"] = 2,["11"] = 2,["12"] = 3,["13"] = 4,["14"] = 5,["15"] = 6,["16"] = 7,["17"] = 8,["18"] = 9,["19"] = 11,["20"] = 11,["21"] = 13,["22"] = 13,["23"] = 13,["24"] = 21,["25"] = 21,["26"] = 14,["27"] = 15,["28"] = 16,["29"] = 17,["30"] = 18,["31"] = 19,["32"] = 21,["33"] = 23,["34"] = 24,["35"] = 24,["36"] = 24,["37"] = 24,["38"] = 24,["39"] = 25,["40"] = 25,["41"] = 25,["42"] = 25,["43"] = 25,["44"] = 27,["45"] = 23,["46"] = 30,["47"] = 31,["48"] = 30,["49"] = 34,["50"] = 35,["51"] = 34,["52"] = 38,["53"] = 39,["54"] = 40,["55"] = 41,["56"] = 42,["57"] = 43,["58"] = 44,["59"] = 45,["60"] = 45,["61"] = 45,["62"] = 45,["63"] = 45,["65"] = 38,["66"] = 53,["67"] = 54,["68"] = 55,["70"] = 58,["71"] = 59,["72"] = 61,["73"] = 63,["74"] = 67,["75"] = 68,["78"] = 75,["79"] = 76,["80"] = 77,["82"] = 79,["83"] = 80,["84"] = 81,["85"] = 82,["86"] = 83,["89"] = 87,["90"] = 53,["91"] = 90,["92"] = 91,["93"] = 92,["94"] = 90,["95"] = 95,["96"] = 96,["99"] = 97,["100"] = 98,["101"] = 98,["102"] = 98,["103"] = 98,["104"] = 98,["105"] = 98,["106"] = 98,["108"] = 95,["109"] = 108,["110"] = 109,["111"] = 110,["113"] = 111,["114"] = 111,["116"] = 112,["120"] = 114,["121"] = 114,["123"] = 115,["124"] = 115,["126"] = 116,["127"] = 117,["128"] = 118,["130"] = 119,["131"] = 119,["133"] = 120,["134"] = 120,["135"] = 121,["136"] = 122,["137"] = 123,["138"] = 124,["139"] = 125,["140"] = 126,["141"] = 127,["143"] = 120,["146"] = 119,["149"] = 131,["150"] = 108,["151"] = 134,["152"] = 135,["155"] = 136,["156"] = 137,["157"] = 139,["158"] = 145,["159"] = 134,["160"] = 148,["161"] = 149,["162"] = 149,["163"] = 149,["164"] = 149,["165"] = 150,["166"] = 153,["167"] = 156,["168"] = 157,["169"] = 158,["170"] = 159,["171"] = 159,["172"] = 161,["173"] = 166,["175"] = 148,["176"] = 177,["177"] = 178,["180"] = 179,["181"] = 180,["184"] = 181,["187"] = 182,["190"] = 184,["191"] = 184,["192"] = 184,["193"] = 184,["194"] = 185,["195"] = 177,["196"] = 188,["197"] = 193,["198"] = 194,["199"] = 197,["200"] = 200,["201"] = 201,["203"] = 205,["204"] = 209,["205"] = 210,["207"] = 213,["208"] = 215,["209"] = 221,["210"] = 222,["212"] = 224,["214"] = 227,["215"] = 227,["216"] = 228,["217"] = 229,["218"] = 230,["220"] = 233,["221"] = 188,["222"] = 236,["224"] = 237,["225"] = 237,["227"] = 238,["228"] = 239,["229"] = 239,["231"] = 240,["232"] = 241,["233"] = 241,["235"] = 242,["238"] = 237,["241"] = 236,["242"] = 246,["243"] = 247,["244"] = 247,["245"] = 247,["247"] = 247,["248"] = 251,["249"] = 252,["250"] = 253,["251"] = 254,["252"] = 254,["253"] = 254,["254"] = 254,["255"] = 255,["256"] = 256,["257"] = 257,["258"] = 246});
local ____exports = {}
local ____bosses_catalog = require("data.bosses_catalog")
local EVO_BOSSES_CATALOG = ____bosses_catalog.EVO_BOSSES_CATALOG
local ____game_constants = require("data.game_constants")
local EVO_CONSTANTS = ____game_constants.EVO_CONSTANTS
local EVO_PLAYABLE_TEAMS = ____game_constants.EVO_PLAYABLE_TEAMS
local EVO_TIERS = ____game_constants.EVO_TIERS
local calculateEscalationMultiplier = ____game_constants.calculateEscalationMultiplier
local calculateTargetTeamScore = ____game_constants.calculateTargetTeamScore
local getLobbyPlayerCount = ____game_constants.getLobbyPlayerCount
local ____fountain_combat_guard = require("lib.fountain_combat_guard")
local markFountainCombatLock = ____fountain_combat_guard.markFountainCombatLock
____exports.PhaseManager = __TS__Class()
local PhaseManager = ____exports.PhaseManager
PhaseManager.name = "PhaseManager"
function PhaseManager.prototype.____constructor(self, eventBus)
    self.eventBus = eventBus
    self.currentPhase = "INCUBATOR"
    self.started = false
    self.announcedBosses = {}
    self.unlockedTimedTiers = __TS__New(Set, {0})
    self.lastSyncedEscalation = 1
    self.centerFowOrigin = Vector(0, 0, 128)
end
function PhaseManager.prototype.init(self)
    ListenToGameEvent(
        "game_rules_state_change",
        function() return self:onGameStateChange() end,
        nil
    )
    ListenToGameEvent(
        "npc_spawned",
        function(event) return self:onNpcSpawned(event) end,
        nil
    )
    self:syncMatchState(0)
end
function PhaseManager.prototype.getCurrentPhase(self)
    return self.currentPhase
end
function PhaseManager.prototype.getAnnouncedBosses(self)
    return self.announcedBosses
end
function PhaseManager.prototype.onGameStateChange(self)
    if GameRules:State_Get() == 10 and not self.started then
        self.started = true
        self.centerFowOrigin = self:resolveCenterFowOrigin()
        self:announceMatchBosses()
        self:syncMatchState(0)
        self:refreshCenterFowVision(0)
        GameRules:GetGameModeEntity():SetContextThink(
            "EvoPhaseManagerThink",
            function() return self:onThink() end,
            1
        )
    end
end
function PhaseManager.prototype.onThink(self)
    if self.currentPhase == "ENDED" then
        return nil
    end
    local elapsed = GameRules:GetDOTATime(false, false)
    self:refreshCenterFowVision(elapsed)
    for ____, tier in ipairs(EVO_TIERS) do
        if tier.unlockTimeSeconds ~= nil and not self.unlockedTimedTiers:has(tier.tierIndex) and elapsed >= tier.unlockTimeSeconds then
            self.unlockedTimedTiers:add(tier.tierIndex)
            self.eventBus:emit("phase_tier_unlocked", {tierIndex = tier.tierIndex, elapsedTime = elapsed})
        end
    end
    if self.currentPhase == "INCUBATOR" then
        if elapsed >= EVO_CONSTANTS.PHASE1_END_TIME then
            self:transitionToSurface(elapsed)
        end
    elseif self.currentPhase == "SURFACE" then
        local escalation = calculateEscalationMultiplier(nil, elapsed)
        if math.abs(escalation - self.lastSyncedEscalation) >= 0.05 then
            self.lastSyncedEscalation = escalation
            self:syncMatchState(elapsed)
        end
    end
    return 1
end
function PhaseManager.prototype.transitionToSurface(self, elapsed)
    self:clearPeaceTimeModifiers()
    self:transitionToPhase("SURFACE", elapsed)
end
function PhaseManager.prototype.refreshCenterFowVision(self, elapsed)
    if elapsed >= EVO_CONSTANTS.CENTER_FOW_REVEAL_SECONDS then
        return
    end
    for ____, team in ipairs(EVO_PLAYABLE_TEAMS) do
        AddFOWViewer(
            team,
            self.centerFowOrigin,
            EVO_CONSTANTS.CENTER_FOW_REVEAL_RADIUS,
            1.5,
            false
        )
    end
end
function PhaseManager.prototype.resolveCenterFowOrigin(self)
    local fountains = {}
    for ____, ent in ipairs(Entities:FindAllByClassname("ent_dota_fountain")) do
        do
            if not ent or ent:IsNull() or not IsValidEntity(ent) then
                goto __continue26
            end
            fountains[#fountains + 1] = ent:GetAbsOrigin()
        end
        ::__continue26::
    end
    if #fountains == 0 then
        return Vector(0, 0, 128)
    end
    if #fountains == 1 then
        return fountains[1]
    end
    local bestA = fountains[1]
    local bestB = fountains[2]
    local maxDistSq = -1
    do
        local i = 0
        while i < #fountains do
            do
                local j = i + 1
                while j < #fountains do
                    local dx = fountains[i + 1].x - fountains[j + 1].x
                    local dy = fountains[i + 1].y - fountains[j + 1].y
                    local dSq = dx * dx + dy * dy
                    if dSq > maxDistSq then
                        maxDistSq = dSq
                        bestA = fountains[i + 1]
                        bestB = fountains[j + 1]
                    end
                    j = j + 1
                end
            end
            i = i + 1
        end
    end
    return Vector((bestA.x + bestB.x) / 2, (bestA.y + bestB.y) / 2, 128)
end
function PhaseManager.prototype.transitionToPhase(self, newPhase, elapsed)
    if self.currentPhase == newPhase then
        return
    end
    local previousPhase = self.currentPhase
    self.currentPhase = newPhase
    self.eventBus:emit("phase_changed", {previousPhase = previousPhase, newPhase = newPhase, elapsedTime = elapsed})
    self:syncMatchState(elapsed)
end
function PhaseManager.prototype.announceMatchBosses(self)
    local pool = __TS__ArrayMap(
        EVO_BOSSES_CATALOG,
        function(____, boss) return boss.id end
    )
    self.announcedBosses = {}
    while #self.announcedBosses < EVO_CONSTANTS.BOSS_COUNT_PER_MATCH and #pool > 0 do
        local idx = RandomInt(0, #pool - 1)
        local bossId = pool[idx + 1]
        __TS__ArraySplice(pool, idx, 1)
        local ____self_announcedBosses_0 = self.announcedBosses
        ____self_announcedBosses_0[#____self_announcedBosses_0 + 1] = bossId
        self.eventBus:emit("boss_event", {bossId = bossId, level = 1, event = "announced"})
        CustomGameEventManager:Send_ServerToAllClients("evo_boss_announcement", {boss_id = bossId, level = 1, event = "announced"})
    end
end
function PhaseManager.prototype.onNpcSpawned(self, event)
    if self.currentPhase ~= "INCUBATOR" then
        return
    end
    local unit = EntIndexToHScript(event.entindex)
    if not unit or unit:IsNull() or not IsValidEntity(unit) or not unit:IsBaseNPC() then
        return
    end
    if not unit:IsRealHero() then
        return
    end
    if not PlayerResource:IsValidPlayerID(unit:GetPlayerOwnerID()) then
        return
    end
    local remaining = math.max(
        1,
        EVO_CONSTANTS.PHASE1_END_TIME - GameRules:GetDOTATime(false, false)
    )
    unit:AddNewModifier(unit, nil, "modifier_evo_peace_time", {duration = remaining})
end
function PhaseManager.prototype.filterDamage(self, event, attacker, victim)
    local attackerTeam = attacker:GetTeamNumber()
    local victimTeam = victim:GetTeamNumber()
    if attacker:GetClassname() == "ent_dota_fountain" and (victimTeam == 4 or victimTeam == 10) then
        event.damage = 0
        return true
    end
    if attackerTeam ~= 4 and attackerTeam ~= victimTeam and (attacker:HasModifier("modifier_fountain_buff_lua") or victim:HasModifier("modifier_fountain_buff_lua")) then
        event.damage = 0
        return true
    end
    if self.currentPhase == "INCUBATOR" then
        if attacker ~= victim and (attacker:HasModifier("modifier_evo_peace_time") or victim:HasModifier("modifier_evo_peace_time")) and PlayerResource:IsValidPlayerID(attacker:GetPlayerOwnerID()) and PlayerResource:IsValidPlayerID(victim:GetPlayerOwnerID()) then
            event.damage = 0
            return false
        end
        return true
    end
    local ____opt_1 = GameRules.EvoAddon
    local duelMgr = ____opt_1 and ____opt_1.duelManager
    local onArena = duelMgr ~= nil and (duelMgr:isActiveDuelist(attacker) or duelMgr:isActiveDuelist(victim))
    if not onArena and event.damage > 0 then
        markFountainCombatLock(nil, attacker, victim, EVO_CONSTANTS.FOUNTAIN_COMBAT_LOCK_SECONDS)
    end
    return true
end
function PhaseManager.prototype.clearPeaceTimeModifiers(self)
    do
        local i = 0
        while i < DOTA_MAX_TEAM_PLAYERS do
            do
                local playerId = i
                if not PlayerResource:IsValidPlayerID(playerId) then
                    goto __continue51
                end
                local hero = PlayerResource:GetSelectedHeroEntity(playerId)
                if not hero or hero:IsNull() or not IsValidEntity(hero) then
                    goto __continue51
                end
                hero:RemoveModifierByName("modifier_evo_peace_time")
            end
            ::__continue51::
            i = i + 1
        end
    end
end
function PhaseManager.prototype.syncMatchState(self, elapsed)
    local ____temp_3 = CustomNetTables:GetTableValue("match_state", "state")
    if ____temp_3 == nil then
        ____temp_3 = {}
    end
    local existing = ____temp_3
    existing.phase = self.currentPhase
    existing.elapsed_time = math.floor(elapsed)
    existing.phase_end_time = self.currentPhase == "INCUBATOR" and EVO_CONSTANTS.PHASE1_END_TIME or 0
    existing.target_score = calculateTargetTeamScore(
        nil,
        getLobbyPlayerCount(nil)
    )
    existing.escalation_mult = calculateEscalationMultiplier(nil, elapsed)
    existing.announced_bosses = self.announcedBosses
    CustomNetTables:SetTableValue("match_state", "state", existing)
end
return ____exports
