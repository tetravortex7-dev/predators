local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local Set = ____lualib.Set
local __TS__New = ____lualib.__TS__New
local Map = ____lualib.Map
local __TS__Iterator = ____lualib.__TS__Iterator
local __TS__ArrayMap = ____lualib.__TS__ArrayMap
local __TS__ArraySplice = ____lualib.__TS__ArraySplice
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["12"] = 2,["13"] = 2,["14"] = 3,["15"] = 4,["16"] = 5,["17"] = 6,["18"] = 7,["19"] = 8,["20"] = 9,["21"] = 11,["22"] = 11,["23"] = 13,["24"] = 13,["25"] = 13,["26"] = 23,["27"] = 23,["28"] = 14,["29"] = 15,["30"] = 16,["31"] = 17,["32"] = 18,["33"] = 19,["34"] = 20,["35"] = 21,["36"] = 23,["37"] = 25,["38"] = 26,["39"] = 26,["40"] = 26,["41"] = 26,["42"] = 26,["43"] = 27,["44"] = 27,["45"] = 27,["46"] = 27,["47"] = 27,["48"] = 28,["49"] = 28,["50"] = 28,["51"] = 28,["52"] = 32,["53"] = 33,["54"] = 25,["55"] = 36,["56"] = 37,["57"] = 36,["58"] = 40,["59"] = 41,["60"] = 40,["61"] = 44,["62"] = 45,["63"] = 46,["64"] = 47,["65"] = 48,["66"] = 49,["67"] = 50,["68"] = 51,["69"] = 51,["70"] = 51,["71"] = 51,["72"] = 51,["74"] = 44,["75"] = 59,["76"] = 60,["77"] = 61,["79"] = 64,["80"] = 65,["81"] = 67,["82"] = 69,["83"] = 73,["84"] = 74,["87"] = 81,["88"] = 82,["89"] = 83,["91"] = 85,["92"] = 86,["93"] = 87,["94"] = 88,["95"] = 89,["98"] = 93,["99"] = 59,["100"] = 96,["101"] = 97,["102"] = 98,["103"] = 96,["104"] = 101,["105"] = 102,["108"] = 103,["109"] = 104,["110"] = 104,["111"] = 104,["112"] = 104,["113"] = 104,["114"] = 104,["115"] = 104,["117"] = 101,["118"] = 114,["119"] = 115,["122"] = 116,["123"] = 117,["126"] = 118,["127"] = 119,["130"] = 121,["131"] = 122,["132"] = 123,["133"] = 124,["134"] = 114,["135"] = 127,["136"] = 128,["137"] = 129,["138"] = 130,["141"] = 133,["142"] = 134,["143"] = 135,["144"] = 136,["145"] = 137,["146"] = 138,["148"] = 140,["151"] = 143,["152"] = 144,["155"] = 147,["156"] = 148,["157"] = 148,["158"] = 148,["159"] = 148,["160"] = 127,["161"] = 151,["162"] = 152,["163"] = 153,["164"] = 153,["165"] = 153,["166"] = 154,["168"] = 156,["169"] = 151,["170"] = 168,["171"] = 169,["172"] = 170,["174"] = 171,["175"] = 171,["177"] = 172,["181"] = 174,["182"] = 174,["184"] = 175,["185"] = 175,["187"] = 176,["188"] = 177,["189"] = 178,["191"] = 179,["192"] = 179,["194"] = 180,["195"] = 180,["196"] = 181,["197"] = 182,["198"] = 183,["199"] = 184,["200"] = 185,["201"] = 186,["202"] = 187,["204"] = 180,["207"] = 179,["210"] = 191,["211"] = 168,["212"] = 194,["213"] = 195,["216"] = 196,["217"] = 197,["218"] = 199,["219"] = 205,["220"] = 194,["221"] = 208,["222"] = 209,["223"] = 209,["224"] = 209,["225"] = 209,["226"] = 210,["227"] = 213,["228"] = 216,["229"] = 217,["230"] = 218,["231"] = 219,["232"] = 219,["233"] = 221,["234"] = 226,["236"] = 208,["237"] = 237,["238"] = 238,["241"] = 239,["242"] = 240,["245"] = 241,["248"] = 242,["251"] = 244,["252"] = 244,["253"] = 244,["254"] = 244,["255"] = 245,["256"] = 237,["257"] = 248,["258"] = 253,["259"] = 254,["260"] = 257,["261"] = 260,["262"] = 261,["264"] = 265,["265"] = 269,["266"] = 270,["268"] = 273,["269"] = 275,["270"] = 281,["271"] = 282,["273"] = 284,["275"] = 287,["276"] = 287,["277"] = 288,["278"] = 289,["279"] = 290,["281"] = 293,["282"] = 248,["283"] = 296,["285"] = 297,["286"] = 297,["288"] = 298,["289"] = 299,["290"] = 299,["292"] = 300,["293"] = 301,["294"] = 301,["296"] = 302,["299"] = 297,["302"] = 296,["303"] = 306,["304"] = 307,["305"] = 307,["306"] = 307,["308"] = 307,["309"] = 311,["310"] = 312,["311"] = 313,["312"] = 314,["313"] = 314,["314"] = 314,["315"] = 314,["316"] = 315,["317"] = 316,["318"] = 317,["319"] = 318,["320"] = 306});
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
    self.fowVotes = __TS__New(Map)
    self.fowRevealSeconds = EVO_CONSTANTS.CENTER_FOW_REVEAL_SECONDS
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
    CustomGameEventManager:RegisterListener(
        "evo_fow_vote",
        function(_, event) return self:onFowVote(event) end
    )
    self:syncFowVoteNetTable()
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
    if self.fowRevealSeconds ~= -1 and elapsed >= self.fowRevealSeconds then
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
function PhaseManager.prototype.onFowVote(self, payload)
    if GameRules:State_Get() > 2 then
        return
    end
    local playerId = payload.PlayerID
    if playerId == nil or not PlayerResource:IsValidPlayerID(playerId) then
        return
    end
    local opt = tonumber(payload.option)
    if opt ~= 5 and opt ~= 10 and opt ~= 15 and opt ~= -1 then
        return
    end
    self.fowVotes:set(playerId, opt)
    self:recalculateFowRevealDuration()
    self:syncFowVoteNetTable()
    self:syncMatchState(0)
end
function PhaseManager.prototype.recalculateFowRevealDuration(self)
    local total = self.fowVotes.size
    if total == 0 then
        self.fowRevealSeconds = EVO_CONSTANTS.CENTER_FOW_REVEAL_SECONDS
        return
    end
    local fullCount = 0
    local sumMinutes = 0
    for ____, opt in __TS__Iterator(self.fowVotes:values()) do
        if opt == -1 then
            fullCount = fullCount + 1
            sumMinutes = sumMinutes + 25
        else
            sumMinutes = sumMinutes + opt
        end
    end
    if fullCount > 0 and fullCount * 2 >= total then
        self.fowRevealSeconds = -1
        return
    end
    local avgMinutes = sumMinutes / total
    self.fowRevealSeconds = math.max(
        60,
        math.floor(avgMinutes * 60 + 0.5)
    )
end
function PhaseManager.prototype.syncFowVoteNetTable(self)
    local votesObj = {}
    for ____, ____value in __TS__Iterator(self.fowVotes:entries()) do
        local pid = ____value[1]
        local opt = ____value[2]
        votesObj[String(nil, pid)] = opt
    end
    CustomNetTables:SetTableValue("match_state", "fow_vote", {votes = votesObj, result_seconds = self.fowRevealSeconds, is_full_match = self.fowRevealSeconds == -1 and 1 or 0, vote_count = self.fowVotes.size})
end
function PhaseManager.prototype.resolveCenterFowOrigin(self)
    local fountains = {}
    for ____, ent in ipairs(Entities:FindAllByClassname("ent_dota_fountain")) do
        do
            if not ent or ent:IsNull() or not IsValidEntity(ent) then
                goto __continue41
            end
            fountains[#fountains + 1] = ent:GetAbsOrigin()
        end
        ::__continue41::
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
                    goto __continue66
                end
                local hero = PlayerResource:GetSelectedHeroEntity(playerId)
                if not hero or hero:IsNull() or not IsValidEntity(hero) then
                    goto __continue66
                end
                hero:RemoveModifierByName("modifier_evo_peace_time")
            end
            ::__continue66::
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
    existing.fow_reveal_seconds = self.fowRevealSeconds
    CustomNetTables:SetTableValue("match_state", "state", existing)
end
return ____exports
