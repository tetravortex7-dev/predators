local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local __TS__ArrayFind = ____lualib.__TS__ArrayFind
local __TS__Iterator = ____lualib.__TS__Iterator
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["10"] = 2,["11"] = 2,["12"] = 3,["13"] = 3,["14"] = 4,["15"] = 4,["16"] = 6,["17"] = 6,["18"] = 38,["19"] = 39,["20"] = 41,["21"] = 41,["22"] = 41,["23"] = 48,["24"] = 48,["25"] = 49,["26"] = 42,["27"] = 43,["28"] = 44,["29"] = 45,["30"] = 47,["31"] = 52,["32"] = 53,["33"] = 53,["34"] = 53,["35"] = 53,["36"] = 53,["37"] = 54,["38"] = 54,["39"] = 54,["40"] = 54,["41"] = 54,["42"] = 56,["43"] = 56,["44"] = 56,["45"] = 56,["46"] = 56,["47"] = 56,["48"] = 56,["49"] = 56,["50"] = 56,["51"] = 57,["52"] = 58,["53"] = 58,["54"] = 58,["55"] = 58,["57"] = 56,["58"] = 56,["59"] = 62,["60"] = 62,["61"] = 62,["62"] = 62,["63"] = 62,["64"] = 62,["65"] = 62,["66"] = 62,["67"] = 62,["68"] = 62,["69"] = 62,["70"] = 62,["71"] = 62,["72"] = 63,["75"] = 66,["76"] = 66,["77"] = 66,["78"] = 66,["79"] = 67,["80"] = 68,["81"] = 72,["82"] = 72,["83"] = 70,["84"] = 75,["85"] = 75,["86"] = 75,["87"] = 75,["88"] = 75,["89"] = 75,["90"] = 75,["91"] = 75,["92"] = 75,["93"] = 62,["94"] = 62,["95"] = 86,["96"] = 86,["97"] = 86,["98"] = 86,["99"] = 86,["100"] = 86,["101"] = 86,["102"] = 86,["103"] = 86,["104"] = 87,["107"] = 88,["108"] = 89,["109"] = 92,["110"] = 92,["111"] = 92,["112"] = 92,["113"] = 92,["114"] = 92,["115"] = 92,["116"] = 99,["117"] = 100,["118"] = 101,["119"] = 102,["121"] = 104,["122"] = 86,["123"] = 86,["124"] = 107,["125"] = 107,["126"] = 107,["127"] = 107,["128"] = 107,["129"] = 107,["130"] = 107,["131"] = 107,["132"] = 107,["133"] = 108,["136"] = 109,["137"] = 109,["138"] = 109,["139"] = 109,["140"] = 110,["141"] = 112,["142"] = 113,["143"] = 114,["144"] = 114,["145"] = 114,["147"] = 114,["149"] = 110,["150"] = 110,["151"] = 110,["152"] = 110,["153"] = 110,["154"] = 110,["155"] = 110,["156"] = 110,["157"] = 107,["158"] = 107,["159"] = 120,["160"] = 120,["161"] = 120,["162"] = 120,["163"] = 120,["164"] = 120,["165"] = 120,["166"] = 121,["167"] = 122,["169"] = 120,["170"] = 120,["171"] = 52,["172"] = 127,["173"] = 128,["174"] = 127,["175"] = 131,["176"] = 132,["177"] = 133,["178"] = 134,["179"] = 135,["180"] = 137,["181"] = 138,["182"] = 139,["183"] = 139,["184"] = 139,["185"] = 139,["186"] = 139,["187"] = 139,["188"] = 139,["189"] = 139,["190"] = 139,["191"] = 139,["192"] = 137,["193"] = 152,["194"] = 154,["195"] = 154,["196"] = 154,["197"] = 154,["198"] = 154,["199"] = 154,["200"] = 154,["201"] = 137,["202"] = 164,["203"] = 165,["204"] = 165,["205"] = 165,["206"] = 165,["207"] = 165,["208"] = 137,["209"] = 137,["210"] = 181,["211"] = 182,["212"] = 182,["213"] = 182,["214"] = 182,["215"] = 182,["216"] = 182,["217"] = 182,["218"] = 137,["219"] = 192,["220"] = 193,["221"] = 193,["222"] = 193,["223"] = 193,["224"] = 193,["225"] = 193,["226"] = 193,["227"] = 193,["228"] = 137,["229"] = 204,["230"] = 205,["231"] = 205,["232"] = 205,["233"] = 205,["234"] = 205,["235"] = 205,["236"] = 137,["237"] = 137,["238"] = 137,["239"] = 224,["240"] = 224,["241"] = 224,["242"] = 224,["243"] = 225,["244"] = 226,["245"] = 226,["246"] = 228,["247"] = 229,["248"] = 230,["250"] = 232,["251"] = 233,["252"] = 234,["253"] = 235,["255"] = 237,["256"] = 238,["257"] = 226,["258"] = 226,["259"] = 226,["260"] = 131,["261"] = 244,["262"] = 245,["265"] = 246,["266"] = 247,["267"] = 248,["270"] = 249,["273"] = 251,["274"] = 252,["275"] = 253,["278"] = 254,["281"] = 256,["282"] = 257,["283"] = 258,["284"] = 259,["286"] = 261,["287"] = 261,["288"] = 261,["289"] = 261,["290"] = 244,["291"] = 264,["292"] = 265,["293"] = 266,["296"] = 268,["297"] = 269,["300"] = 271,["301"] = 272,["302"] = 273,["303"] = 276,["304"] = 276,["305"] = 276,["307"] = 276,["309"] = 275,["310"] = 277,["311"] = 282,["312"] = 282,["313"] = 282,["315"] = 282,["317"] = 282,["318"] = 283,["319"] = 284,["320"] = 285,["321"] = 286,["322"] = 286,["323"] = 286,["324"] = 286,["325"] = 286,["326"] = 286,["327"] = 286,["328"] = 286,["329"] = 286,["332"] = 298,["333"] = 299,["334"] = 300,["335"] = 301,["336"] = 302,["339"] = 311,["340"] = 312,["341"] = 313,["342"] = 314,["343"] = 315,["344"] = 317,["345"] = 320,["346"] = 320,["347"] = 320,["348"] = 320,["349"] = 320,["350"] = 320,["351"] = 320,["352"] = 320,["353"] = 320,["354"] = 320,["355"] = 320,["356"] = 320,["359"] = 335,["360"] = 336,["361"] = 336,["362"] = 336,["363"] = 336,["364"] = 336,["365"] = 336,["366"] = 336,["367"] = 264,["368"] = 345,["369"] = 346,["370"] = 347,["371"] = 347,["373"] = 348,["374"] = 349,["375"] = 349,["376"] = 349,["377"] = 350,["378"] = 351,["381"] = 354,["382"] = 345,["383"] = 357,["384"] = 358,["385"] = 359,["386"] = 360,["388"] = 362,["389"] = 357});
local ____exports = {}
local ____bodies_catalog = require("data.bodies_catalog")
local EVO_BODIES_CATALOG = ____bodies_catalog.EVO_BODIES_CATALOG
local ____bosses_catalog = require("data.bosses_catalog")
local EVO_BOSSES_CATALOG = ____bosses_catalog.EVO_BOSSES_CATALOG
local ____game_constants = require("data.game_constants")
local EVO_CONSTANTS = ____game_constants.EVO_CONSTANTS
local ____boss_types = require("systems.boss.boss_types")
local BOSS_HERO_KILL_GOLD = ____boss_types.BOSS_HERO_KILL_GOLD
local ASSIST_WINDOW_SECONDS = 15
local MONSTER_KILL_SOUND = "announcer_killing_spree_announcer_kill_monster_01"
____exports.KillfeedManager = __TS__Class()
local KillfeedManager = ____exports.KillfeedManager
KillfeedManager.name = "KillfeedManager"
function KillfeedManager.prototype.____constructor(self, eventBus, bossManager)
    self.eventBus = eventBus
    self.bossManager = bossManager
    self.killStreaks = __TS__New(Map)
    self.recentDamagers = __TS__New(Map)
    self.lastHeroScoreDelta = __TS__New(Map)
    self.testRunToken = 0
end
function KillfeedManager.prototype.init(self)
    ListenToGameEvent(
        "entity_hurt",
        function(event) return self:onEntityHurt(event) end,
        nil
    )
    ListenToGameEvent(
        "entity_killed",
        function(event) return self:onEntityKilled(event) end,
        nil
    )
    self.eventBus:on(
        "team_score_changed",
        function(____, ____bindingPattern0)
            local reason
            local delta
            local team
            team = ____bindingPattern0.team
            delta = ____bindingPattern0.delta
            reason = ____bindingPattern0.reason
            if delta > 0 then
                self.lastHeroScoreDelta:set(
                    (tostring(team) .. ":") .. reason,
                    delta
                )
            end
        end
    )
    self.eventBus:on(
        "boss_event",
        function(____, ____bindingPattern0)
            local killerPlayerId
            local killerTeam
            local level
            local event
            local bossId
            bossId = ____bindingPattern0.bossId
            event = ____bindingPattern0.event
            level = ____bindingPattern0.level
            killerTeam = ____bindingPattern0.killerTeam
            killerPlayerId = ____bindingPattern0.killerPlayerId
            if event ~= "killed" or killerPlayerId == nil or not PlayerResource:IsValidPlayerID(killerPlayerId) then
                return
            end
            local def = __TS__ArrayFind(
                EVO_BOSSES_CATALOG,
                function(____, b) return b.id == bossId end
            )
            local team = killerTeam or PlayerResource:GetTeam(killerPlayerId)
            local scoreDelta = self.lastHeroScoreDelta:get(tostring(team) .. ":boss_kill") or math.floor(EVO_CONSTANTS.SCORE_BOSS_MIN + math.min(
                1,
                math.max(0, (level - 1) / (EVO_CONSTANTS.MAX_HERO_LEVEL - 1))
            ) * (EVO_CONSTANTS.SCORE_BOSS_MAX - EVO_CONSTANTS.SCORE_BOSS_MIN) + 0.5)
            self:broadcastEvent({
                kind = "hero_killed_boss",
                killer_pid = killerPlayerId,
                killer_team = team,
                killer_hero = self:getPlayerHeroName(killerPlayerId),
                boss_id = bossId,
                boss_unit = def and def.unitName or "npc_dota_hero_chaos_knight",
                score_delta = scoreDelta
            })
        end
    )
    self.eventBus:on(
        "duel_finished",
        function(____, ____bindingPattern0)
            local isTiebreaker
            local loserId
            local winnerId
            winnerId = ____bindingPattern0.winnerId
            loserId = ____bindingPattern0.loserId
            isTiebreaker = ____bindingPattern0.isTiebreaker
            if winnerId == nil or not PlayerResource:IsValidPlayerID(winnerId) then
                return
            end
            local winnerTeam = PlayerResource:GetTeam(winnerId)
            local scoreDelta = isTiebreaker and 0 or (self.lastHeroScoreDelta:get(tostring(winnerTeam) .. ":duel_win") or EVO_CONSTANTS.SCORE_DUEL_WIN)
            local payload = {
                kind = "duel_won",
                killer_pid = winnerId,
                killer_team = winnerTeam,
                killer_hero = self:getPlayerHeroName(winnerId),
                score_delta = scoreDelta
            }
            if loserId ~= nil and PlayerResource:IsValidPlayerID(loserId) then
                payload.victim_pid = loserId
                payload.victim_team = PlayerResource:GetTeam(loserId)
                payload.victim_hero = self:getPlayerHeroName(loserId)
            end
            self:broadcastEvent(payload)
        end
    )
    self.eventBus:on(
        "body_morphed",
        function(____, ____bindingPattern0)
            local tierIndex
            local newBodyId
            local playerId
            playerId = ____bindingPattern0.playerId
            newBodyId = ____bindingPattern0.newBodyId
            tierIndex = ____bindingPattern0.tierIndex
            if tierIndex < 2 or not PlayerResource:IsValidPlayerID(playerId) then
                return
            end
            local body = __TS__ArrayFind(
                EVO_BODIES_CATALOG,
                function(____, b) return b.id == newBodyId end
            )
            local ____self_broadcastEvent_3 = self.broadcastEvent
            local ____playerId_1 = playerId
            local ____temp_2 = PlayerResource:GetTeam(playerId)
            local ____body_0
            if body then
                ____body_0 = body.heroClass
            else
                ____body_0 = self:getPlayerHeroName(playerId)
            end
            ____self_broadcastEvent_3(self, {
                kind = "evolution",
                killer_pid = ____playerId_1,
                killer_team = ____temp_2,
                killer_hero = ____body_0,
                tier_index = tierIndex,
                body_id = newBodyId
            })
        end
    )
    self.eventBus:on(
        "dev_command",
        function(____, ____bindingPattern0)
            local command
            local playerId
            playerId = ____bindingPattern0.playerId
            command = ____bindingPattern0.command
            if command == "-evo_test" then
                self:runKillfeedTestSequence(playerId)
            end
        end
    )
end
function KillfeedManager.prototype.broadcastEvent(self, payload)
    CustomGameEventManager:Send_ServerToAllClients("evo_killfeed_event", payload)
end
function KillfeedManager.prototype.runKillfeedTestSequence(self, playerId)
    local myTeam = PlayerResource:GetTeam(playerId)
    local myHero = self:getPlayerHeroName(playerId)
    local otherTeam = myTeam == 2 and 3 or 2
    local thirdTeam = 6
    local steps = {
        {payload = {
            kind = "hero_killed_hero",
            killer_pid = playerId,
            killer_team = myTeam,
            killer_hero = myHero,
            victim_pid = 1,
            victim_team = otherTeam,
            victim_hero = "npc_dota_hero_spectre",
            streak = 3,
            is_solo = 1,
            score_delta = 25
        }},
        {playMonsterSound = true, payload = {
            kind = "boss_killed_hero",
            boss_id = "evo_boss_chaos_knight",
            boss_unit = "npc_dota_hero_chaos_knight",
            victim_pid = playerId,
            victim_team = myTeam,
            victim_hero = myHero,
            gold = BOSS_HERO_KILL_GOLD
        }},
        {payload = {
            kind = "neutral_killed_hero",
            attacker_unit = "npc_dota_neutral_centaur_khan",
            victim_pid = playerId,
            victim_team = myTeam,
            victim_hero = myHero
        }},
        {payload = {kind = "hero_suicide", victim_pid = playerId, victim_team = myTeam, victim_hero = myHero}},
        {payload = {
            kind = "hero_killed_boss",
            killer_pid = playerId,
            killer_team = myTeam,
            killer_hero = myHero,
            boss_id = "evo_boss_nevermore",
            boss_unit = "npc_dota_hero_nevermore",
            score_delta = 85
        }},
        {payload = {
            kind = "duel_won",
            killer_pid = playerId,
            killer_team = myTeam,
            killer_hero = myHero,
            victim_pid = 1,
            victim_team = otherTeam,
            victim_hero = "npc_dota_hero_slark",
            score_delta = 35
        }},
        {payload = {
            kind = "evolution",
            killer_pid = playerId,
            killer_team = myTeam,
            killer_hero = myHero,
            tier_index = 3,
            body_id = "evo_body_t3_bristle_dread"
        }},
        {payload = {kind = "duel_rune_drop", killer_pid = playerId, killer_team = thirdTeam, rune_loc = "#DOTA_HUD_Rune_DoubleDamage"}}
    }
    local ____self_4, ____testRunToken_5 = self, "testRunToken"
    local ____self_testRunToken_6 = ____self_4[____testRunToken_5] + 1
    ____self_4[____testRunToken_5] = ____self_testRunToken_6
    local token = ____self_testRunToken_6
    local idx = 0
    GameRules:GetGameModeEntity():SetContextThink(
        "EvoKillfeedTestSequence",
        function()
            if token ~= self.testRunToken or idx >= #steps then
                return nil
            end
            local step = steps[idx + 1]
            idx = idx + 1
            if step.playMonsterSound then
                EmitGlobalSound(MONSTER_KILL_SOUND)
            end
            self:broadcastEvent(step.payload)
            return idx < #steps and 5 or nil
        end,
        0.1
    )
end
function KillfeedManager.prototype.onEntityHurt(self, event)
    if event.entindex_attacker == nil then
        return
    end
    local victim = EntIndexToHScript(event.entindex_killed)
    local attacker = EntIndexToHScript(event.entindex_attacker)
    if not victim or victim:IsNull() or not IsValidEntity(victim) or not victim:IsBaseNPC() or not victim:IsRealHero() then
        return
    end
    if not attacker or attacker:IsNull() or not IsValidEntity(attacker) or not attacker:IsBaseNPC() then
        return
    end
    local victimPid = victim:GetPlayerOwnerID()
    local attackerPid = attacker:GetPlayerOwnerID()
    if not PlayerResource:IsValidPlayerID(victimPid) or not PlayerResource:IsValidPlayerID(attackerPid) then
        return
    end
    if victimPid == attackerPid then
        return
    end
    local map = self.recentDamagers:get(victimPid)
    if not map then
        map = __TS__New(Map)
        self.recentDamagers:set(victimPid, map)
    end
    map:set(
        attackerPid,
        GameRules:GetDOTATime(false, false)
    )
end
function KillfeedManager.prototype.onEntityKilled(self, event)
    local victim = EntIndexToHScript(event.entindex_killed)
    if not victim or victim:IsNull() or not IsValidEntity(victim) or not victim:IsBaseNPC() or not victim:IsRealHero() then
        return
    end
    local victimPid = victim:GetPlayerOwnerID()
    if not PlayerResource:IsValidPlayerID(victimPid) then
        return
    end
    local victimTeam = victim:GetTeamNumber()
    local victimHero = victim:GetUnitName()
    self.killStreaks:set(victimPid, 0)
    local ____temp_7
    if event.entindex_attacker ~= nil then
        ____temp_7 = EntIndexToHScript(event.entindex_attacker)
    else
        ____temp_7 = nil
    end
    local attacker = ____temp_7
    local validAttacker = attacker and not attacker:IsNull() and IsValidEntity(attacker) and attacker:IsBaseNPC() and attacker or nil
    local ____validAttacker_8
    if validAttacker then
        ____validAttacker_8 = self.bossManager:getBossInfoByEntity(validAttacker)
    else
        ____validAttacker_8 = nil
    end
    local bossInfo = ____validAttacker_8
    if bossInfo then
        self.recentDamagers:delete(victimPid)
        EmitGlobalSound(MONSTER_KILL_SOUND)
        self:broadcastEvent({
            kind = "boss_killed_hero",
            boss_id = bossInfo.bossId,
            boss_unit = bossInfo.unitName,
            victim_pid = victimPid,
            victim_team = victimTeam,
            victim_hero = victimHero,
            gold = BOSS_HERO_KILL_GOLD
        })
        return
    end
    local killerPid = validAttacker and validAttacker:GetPlayerOwnerID() or -1
    if PlayerResource:IsValidPlayerID(killerPid) then
        if killerPid == victimPid then
            self.recentDamagers:delete(victimPid)
            self:broadcastEvent({kind = "hero_suicide", victim_pid = victimPid, victim_team = victimTeam, victim_hero = victimHero})
            return
        end
        local killerTeam = PlayerResource:GetTeam(killerPid)
        local newStreak = (self.killStreaks:get(killerPid) or 0) + 1
        self.killStreaks:set(killerPid, newStreak)
        local isSolo = self:checkSoloKill(victimPid, killerPid)
        self.recentDamagers:delete(victimPid)
        local scoreDelta = self.lastHeroScoreDelta:get(tostring(killerTeam) .. ":hero_kill") or EVO_CONSTANTS.SCORE_HERO_KILL
        self:broadcastEvent({
            kind = "hero_killed_hero",
            killer_pid = killerPid,
            killer_team = killerTeam,
            killer_hero = self:getPlayerHeroName(killerPid),
            victim_pid = victimPid,
            victim_team = victimTeam,
            victim_hero = victimHero,
            streak = newStreak,
            is_solo = isSolo and 1 or 0,
            score_delta = scoreDelta
        })
        return
    end
    self.recentDamagers:delete(victimPid)
    self:broadcastEvent({
        kind = "neutral_killed_hero",
        attacker_unit = validAttacker and validAttacker:GetUnitName() or "",
        victim_pid = victimPid,
        victim_team = victimTeam,
        victim_hero = victimHero
    })
end
function KillfeedManager.prototype.checkSoloKill(self, victimPid, killerPid)
    local map = self.recentDamagers:get(victimPid)
    if not map then
        return true
    end
    local now = GameRules:GetDOTATime(false, false)
    for ____, ____value in __TS__Iterator(map:entries()) do
        local damagerPid = ____value[1]
        local timestamp = ____value[2]
        if damagerPid ~= killerPid and now - timestamp <= ASSIST_WINDOW_SECONDS then
            return false
        end
    end
    return true
end
function KillfeedManager.prototype.getPlayerHeroName(self, playerId)
    local hero = PlayerResource:GetSelectedHeroEntity(playerId)
    if hero and not hero:IsNull() and IsValidEntity(hero) then
        return hero:GetUnitName()
    end
    return PlayerResource:GetSelectedHeroName(playerId)
end
return ____exports
