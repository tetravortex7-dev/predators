local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local __TS__Iterator = ____lualib.__TS__Iterator
local __TS__ArrayIncludes = ____lualib.__TS__ArrayIncludes
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["10"] = 2,["11"] = 3,["12"] = 4,["13"] = 5,["14"] = 6,["15"] = 7,["16"] = 8,["17"] = 18,["18"] = 18,["19"] = 18,["20"] = 23,["21"] = 23,["22"] = 19,["23"] = 20,["24"] = 21,["25"] = 23,["26"] = 25,["27"] = 26,["28"] = 26,["29"] = 26,["30"] = 26,["31"] = 26,["32"] = 27,["33"] = 27,["34"] = 27,["35"] = 27,["36"] = 27,["37"] = 29,["38"] = 29,["39"] = 29,["40"] = 29,["41"] = 29,["42"] = 29,["43"] = 29,["44"] = 30,["47"] = 31,["48"] = 32,["49"] = 34,["50"] = 29,["51"] = 29,["52"] = 37,["53"] = 37,["54"] = 37,["55"] = 37,["56"] = 37,["57"] = 37,["58"] = 37,["59"] = 37,["60"] = 37,["61"] = 37,["62"] = 37,["63"] = 38,["66"] = 39,["67"] = 39,["68"] = 39,["69"] = 39,["70"] = 40,["71"] = 44,["72"] = 37,["73"] = 37,["74"] = 47,["75"] = 47,["76"] = 47,["77"] = 47,["78"] = 47,["79"] = 47,["80"] = 47,["81"] = 47,["82"] = 47,["83"] = 48,["84"] = 47,["85"] = 47,["86"] = 51,["87"] = 51,["88"] = 51,["89"] = 51,["90"] = 51,["91"] = 51,["92"] = 51,["93"] = 52,["96"] = 53,["97"] = 54,["98"] = 55,["99"] = 58,["100"] = 59,["101"] = 60,["103"] = 51,["104"] = 51,["105"] = 64,["106"] = 64,["107"] = 64,["108"] = 65,["109"] = 64,["110"] = 64,["111"] = 68,["112"] = 68,["113"] = 68,["114"] = 69,["115"] = 68,["116"] = 68,["117"] = 72,["118"] = 72,["119"] = 72,["120"] = 72,["121"] = 72,["122"] = 72,["123"] = 72,["124"] = 72,["125"] = 72,["126"] = 73,["129"] = 74,["130"] = 75,["131"] = 76,["132"] = 72,["133"] = 72,["134"] = 25,["135"] = 80,["136"] = 81,["137"] = 80,["138"] = 84,["139"] = 85,["140"] = 84,["141"] = 88,["142"] = 89,["143"] = 89,["145"] = 90,["146"] = 90,["148"] = 92,["149"] = 93,["150"] = 94,["151"] = 95,["152"] = 96,["153"] = 97,["154"] = 97,["155"] = 97,["156"] = 97,["157"] = 97,["158"] = 98,["159"] = 98,["160"] = 98,["161"] = 98,["163"] = 101,["164"] = 102,["165"] = 103,["166"] = 105,["167"] = 106,["168"] = 107,["169"] = 107,["170"] = 107,["171"] = 107,["173"] = 110,["174"] = 117,["175"] = 119,["176"] = 119,["177"] = 119,["178"] = 119,["179"] = 120,["180"] = 121,["182"] = 123,["183"] = 88,["184"] = 126,["185"] = 127,["186"] = 128,["187"] = 129,["188"] = 130,["190"] = 126,["191"] = 134,["192"] = 135,["195"] = 136,["196"] = 137,["199"] = 138,["202"] = 140,["203"] = 141,["206"] = 143,["207"] = 144,["208"] = 146,["211"] = 147,["212"] = 148,["215"] = 150,["216"] = 151,["219"] = 153,["220"] = 154,["221"] = 155,["223"] = 134,["224"] = 159,["225"] = 160,["228"] = 161,["229"] = 163,["230"] = 167,["231"] = 159,["232"] = 170,["234"] = 171,["235"] = 171,["237"] = 172,["238"] = 173,["239"] = 173,["241"] = 174,["242"] = 175,["243"] = 176,["245"] = 178,["246"] = 179,["250"] = 171,["253"] = 170,["254"] = 184,["255"] = 185,["256"] = 186,["257"] = 187,["258"] = 188,["261"] = 191,["262"] = 184,["263"] = 194,["264"] = 195,["265"] = 196,["266"] = 197,["267"] = 198,["270"] = 201,["271"] = 194,["272"] = 204,["273"] = 205,["274"] = 204,["275"] = 208,["276"] = 209,["277"] = 210,["278"] = 211,["279"] = 212,["280"] = 214,["281"] = 215,["282"] = 217,["283"] = 218,["284"] = 219,["285"] = 221,["287"] = 223,["288"] = 223,["290"] = 224,["291"] = 225,["292"] = 225,["294"] = 226,["295"] = 226,["297"] = 227,["298"] = 228,["299"] = 229,["302"] = 223,["305"] = 232,["307"] = 240,["308"] = 240,["309"] = 240,["310"] = 243,["311"] = 244,["312"] = 244,["313"] = 244,["314"] = 243,["315"] = 243,["316"] = 243,["317"] = 243,["318"] = 240,["319"] = 240,["320"] = 208});
local ____exports = {}
local ____game_constants = require("data.game_constants")
local EVO_CONSTANTS = ____game_constants.EVO_CONSTANTS
local EVO_PLAYABLE_TEAMS = ____game_constants.EVO_PLAYABLE_TEAMS
local calculateComebackScoreMultiplier = ____game_constants.calculateComebackScoreMultiplier
local calculateEscalationMultiplier = ____game_constants.calculateEscalationMultiplier
local calculateTargetTeamScore = ____game_constants.calculateTargetTeamScore
local getLobbyPlayerCount = ____game_constants.getLobbyPlayerCount
____exports.MatchScoreManager = __TS__Class()
local MatchScoreManager = ____exports.MatchScoreManager
MatchScoreManager.name = "MatchScoreManager"
function MatchScoreManager.prototype.____constructor(self, eventBus)
    self.eventBus = eventBus
    self.teamScores = __TS__New(Map)
    self.playerScores = __TS__New(Map)
    self.matchEnded = false
end
function MatchScoreManager.prototype.init(self)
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
    self.eventBus:on(
        "biomass_collected",
        function(____, ____bindingPattern0)
            local amount
            local playerId
            playerId = ____bindingPattern0.playerId
            amount = ____bindingPattern0.amount
            if not PlayerResource:IsValidPlayerID(playerId) then
                return
            end
            local team = PlayerResource:GetTeam(playerId)
            local basePoints = amount >= 3 and EVO_CONSTANTS.SCORE_GOLIATH_CREEP or EVO_CONSTANTS.SCORE_FARM_CREEP
            self:addScore(team, basePoints, "farm", playerId)
        end
    )
    self.eventBus:on(
        "boss_event",
        function(____, ____bindingPattern0)
            local killerPlayerId
            local killerTeam
            local level
            local event
            event = ____bindingPattern0.event
            level = ____bindingPattern0.level
            killerTeam = ____bindingPattern0.killerTeam
            killerPlayerId = ____bindingPattern0.killerPlayerId
            if event ~= "killed" or killerTeam == nil then
                return
            end
            local progress = math.min(
                1,
                math.max(0, (level - 1) / (EVO_CONSTANTS.MAX_HERO_LEVEL - 1))
            )
            local basePoints = math.floor(EVO_CONSTANTS.SCORE_BOSS_MIN + progress * (EVO_CONSTANTS.SCORE_BOSS_MAX - EVO_CONSTANTS.SCORE_BOSS_MIN) + 0.5)
            self:addScore(killerTeam, basePoints, "boss_kill", killerPlayerId)
        end
    )
    self.eventBus:on(
        "boss_core_destroyed",
        function(____, ____bindingPattern0)
            local bonusScore
            local team
            local playerId
            playerId = ____bindingPattern0.playerId
            team = ____bindingPattern0.team
            bonusScore = ____bindingPattern0.bonusScore
            self:addScore(team, bonusScore, "boss_core_destroy", playerId)
        end
    )
    self.eventBus:on(
        "duel_finished",
        function(____, ____bindingPattern0)
            local isTiebreaker
            local winnerId
            winnerId = ____bindingPattern0.winnerId
            isTiebreaker = ____bindingPattern0.isTiebreaker
            if isTiebreaker or winnerId == nil or not PlayerResource:IsValidPlayerID(winnerId) then
                return
            end
            local team = PlayerResource:GetTeam(winnerId)
            local awarded = self:addScore(team, EVO_CONSTANTS.SCORE_DUEL_WIN, "duel_win", winnerId)
            local existing = CustomNetTables:GetTableValue("duel_state", "last_result")
            if existing then
                existing.score_reward = awarded
                CustomNetTables:SetTableValue("duel_state", "last_result", existing)
            end
        end
    )
    self.eventBus:on(
        "phase_changed",
        function()
            self:syncScoresNetTable()
        end
    )
    self.eventBus:on(
        "match_ended",
        function()
            self.matchEnded = true
        end
    )
    self.eventBus:on(
        "dev_command",
        function(____, ____bindingPattern0)
            local args
            local command
            local playerId
            playerId = ____bindingPattern0.playerId
            command = ____bindingPattern0.command
            args = ____bindingPattern0.args
            if command ~= "-evo_score" then
                return
            end
            local team = PlayerResource:GetTeam(playerId)
            local amount = tonumber(args[1]) or 100
            self:addScore(team, amount, "dev_command", playerId)
        end
    )
end
function MatchScoreManager.prototype.getTeamScore(self, team)
    return self.teamScores:get(team) or 0
end
function MatchScoreManager.prototype.getPlayerScore(self, playerId)
    return self.playerScores:get(playerId) or 0
end
function MatchScoreManager.prototype.addScore(self, team, baseDelta, reason, playerId)
    if self.matchEnded or baseDelta == 0 then
        return 0
    end
    if not self:isPlayableTeam(team) then
        return 0
    end
    local effectiveDelta = baseDelta
    if baseDelta > 0 then
        local elapsed = GameRules:GetDOTATime(false, false)
        local escalation = calculateEscalationMultiplier(nil, elapsed)
        local leaderScore = self:getLeaderScore()
        local comeback = calculateComebackScoreMultiplier(
            nil,
            self:getTeamScore(team),
            leaderScore
        )
        effectiveDelta = math.max(
            1,
            math.floor(baseDelta * escalation * comeback + 0.5)
        )
    end
    local prevTeamScore = self:getTeamScore(team)
    local newTeamScore = math.max(0, prevTeamScore + effectiveDelta)
    self.teamScores:set(team, newTeamScore)
    if playerId ~= nil and PlayerResource:IsValidPlayerID(playerId) then
        local prevPlayerScore = self:getPlayerScore(playerId)
        self.playerScores:set(
            playerId,
            math.max(0, prevPlayerScore + effectiveDelta)
        )
    end
    self.eventBus:emit("team_score_changed", {team = team, delta = effectiveDelta, newScore = newTeamScore, reason = reason})
    self:syncScoresNetTable()
    local targetScore = calculateTargetTeamScore(
        nil,
        getLobbyPlayerCount(nil)
    )
    if newTeamScore >= targetScore then
        self:declareWinner(team, "score_limit")
    end
    return effectiveDelta
end
function MatchScoreManager.prototype.onGameStateChange(self)
    local state = GameRules:State_Get()
    if state == 8 or state == 10 then
        self:ensureActiveTeamsRegistered()
        self:syncScoresNetTable()
    end
end
function MatchScoreManager.prototype.onEntityKilled(self, event)
    if self.matchEnded then
        return
    end
    local victim = EntIndexToHScript(event.entindex_killed)
    if not victim or victim:IsNull() or not IsValidEntity(victim) or not victim:IsBaseNPC() then
        return
    end
    if not victim:IsRealHero() then
        return
    end
    local victimPlayerId = victim:GetPlayerOwnerID()
    if not PlayerResource:IsValidPlayerID(victimPlayerId) then
        return
    end
    local victimTeam = victim:GetTeamNumber()
    self:addScore(victimTeam, EVO_CONSTANTS.SCORE_HERO_DEATH, "hero_death", victimPlayerId)
    if event.entindex_attacker == nil then
        return
    end
    local attacker = EntIndexToHScript(event.entindex_attacker)
    if not attacker or attacker:IsNull() or not IsValidEntity(attacker) or not attacker:IsBaseNPC() then
        return
    end
    local killerPlayerId = attacker:GetPlayerOwnerID()
    if not PlayerResource:IsValidPlayerID(killerPlayerId) then
        return
    end
    local killerTeam = PlayerResource:GetTeam(killerPlayerId)
    if killerTeam ~= victimTeam then
        self:addScore(killerTeam, EVO_CONSTANTS.SCORE_HERO_KILL, "hero_kill", killerPlayerId)
    end
end
function MatchScoreManager.prototype.declareWinner(self, team, reason)
    if self.matchEnded then
        return
    end
    self.matchEnded = true
    self.eventBus:emit("match_ended", {winnerTeam = team, reason = reason})
    GameRules:SetGameWinner(team)
end
function MatchScoreManager.prototype.ensureActiveTeamsRegistered(self)
    do
        local i = 0
        while i < DOTA_MAX_TEAM_PLAYERS do
            do
                local playerId = i
                if not PlayerResource:IsValidPlayerID(playerId) then
                    goto __continue40
                end
                local team = PlayerResource:GetTeam(playerId)
                if self:isPlayableTeam(team) and not self.teamScores:has(team) then
                    self.teamScores:set(team, 0)
                end
                if not self.playerScores:has(playerId) then
                    self.playerScores:set(playerId, 0)
                end
            end
            ::__continue40::
            i = i + 1
        end
    end
end
function MatchScoreManager.prototype.getActiveTeams(self)
    local result = {}
    for ____, team in ipairs(EVO_PLAYABLE_TEAMS) do
        if PlayerResource:GetPlayerCountForTeam(team) > 0 or self.teamScores:has(team) then
            result[#result + 1] = team
        end
    end
    return result
end
function MatchScoreManager.prototype.getLeaderScore(self)
    local leader = 0
    for ____, score in __TS__Iterator(self.teamScores:values()) do
        if score > leader then
            leader = score
        end
    end
    return leader
end
function MatchScoreManager.prototype.isPlayableTeam(self, team)
    return __TS__ArrayIncludes(EVO_PLAYABLE_TEAMS, team)
end
function MatchScoreManager.prototype.syncScoresNetTable(self)
    self:ensureActiveTeamsRegistered()
    local elapsed = GameRules:GetDOTATime(false, false)
    local escalation = math.floor(calculateEscalationMultiplier(nil, elapsed) * 100 + 0.5) / 100
    local leaderScore = self:getLeaderScore()
    local teamsPayload = {}
    local playerScoresPayload = {}
    for ____, team in ipairs(self:getActiveTeams()) do
        local teamScore = self:getTeamScore(team)
        local comeback = math.floor(calculateComebackScoreMultiplier(nil, teamScore, leaderScore) * 100 + 0.5) / 100
        local teamPlayers = {}
        do
            local i = 0
            while i < DOTA_MAX_TEAM_PLAYERS do
                do
                    local pid = i
                    if not PlayerResource:IsValidPlayerID(pid) then
                        goto __continue55
                    end
                    if PlayerResource:GetTeam(pid) ~= team then
                        goto __continue55
                    end
                    local pScore = self:getPlayerScore(pid)
                    teamPlayers[tostring(pid)] = pScore
                    playerScoresPayload[tostring(pid)] = pScore
                end
                ::__continue55::
                i = i + 1
            end
        end
        teamsPayload[tostring(team)] = {team_id = team, score = teamScore, comeback_mult = comeback, players = teamPlayers}
    end
    CustomNetTables:SetTableValue(
        "match_state",
        "scores",
        {
            target_score = calculateTargetTeamScore(
                nil,
                getLobbyPlayerCount(nil)
            ),
            escalation_mult = escalation,
            teams = teamsPayload,
            player_scores = playerScoresPayload
        }
    )
end
return ____exports
