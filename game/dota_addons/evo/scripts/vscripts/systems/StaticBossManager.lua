local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local __TS__Iterator = ____lualib.__TS__Iterator
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["9"] = 1,["10"] = 1,["11"] = 1,["12"] = 2,["13"] = 3,["14"] = 5,["15"] = 17,["16"] = 17,["17"] = 17,["19"] = 18,["20"] = 19,["21"] = 20,["22"] = 17,["23"] = 22,["24"] = 23,["27"] = 24,["28"] = 26,["29"] = 27,["30"] = 27,["31"] = 27,["32"] = 27,["33"] = 27,["34"] = 27,["35"] = 27,["36"] = 27,["37"] = 27,["39"] = 35,["40"] = 35,["41"] = 35,["42"] = 35,["43"] = 35,["44"] = 36,["45"] = 36,["46"] = 36,["47"] = 36,["48"] = 36,["49"] = 37,["50"] = 37,["51"] = 37,["52"] = 37,["53"] = 37,["54"] = 39,["55"] = 40,["57"] = 22,["58"] = 44,["59"] = 45,["60"] = 46,["62"] = 44,["63"] = 50,["64"] = 51,["67"] = 52,["68"] = 54,["69"] = 55,["70"] = 56,["71"] = 57,["72"] = 58,["73"] = 58,["74"] = 60,["75"] = 61,["76"] = 62,["77"] = 58,["78"] = 58,["79"] = 58,["80"] = 66,["82"] = 69,["83"] = 69,["84"] = 71,["85"] = 72,["86"] = 73,["87"] = 69,["88"] = 69,["89"] = 69,["90"] = 50,["91"] = 79,["92"] = 80,["95"] = 83,["96"] = 84,["97"] = 86,["98"] = 86,["99"] = 86,["100"] = 86,["101"] = 86,["102"] = 86,["103"] = 86,["104"] = 93,["105"] = 94,["108"] = 95,["109"] = 96,["110"] = 97,["111"] = 98,["112"] = 99,["113"] = 86,["114"] = 86,["115"] = 79,["116"] = 104,["117"] = 105,["119"] = 106,["120"] = 106,["122"] = 107,["123"] = 108,["124"] = 108,["126"] = 109,["127"] = 110,["128"] = 111,["132"] = 106,["135"] = 104,["136"] = 116,["137"] = 117,["140"] = 118,["141"] = 119,["144"] = 121,["145"] = 121,["146"] = 121,["147"] = 121,["148"] = 122,["151"] = 123,["152"] = 124,["155"] = 126,["156"] = 127,["159"] = 129,["160"] = 130,["161"] = 132,["162"] = 139,["163"] = 140,["164"] = 141,["165"] = 142,["166"] = 142,["167"] = 142,["168"] = 142,["169"] = 142,["173"] = 116,["174"] = 152,["175"] = 153,["178"] = 154,["179"] = 155,["182"] = 156,["185"] = 158,["186"] = 158,["187"] = 158,["188"] = 158,["189"] = 159,["192"] = 160,["193"] = 161,["196"] = 163,["197"] = 164,["198"] = 165,["199"] = 166,["200"] = 152,["201"] = 169,["202"] = 170,["205"] = 171,["206"] = 173,["208"] = 174,["209"] = 175,["210"] = 176,["211"] = 177,["213"] = 179,["215"] = 182,["216"] = 183,["218"] = 186,["219"] = 187,["220"] = 188,["221"] = 188,["222"] = 188,["223"] = 188,["224"] = 188,["225"] = 188,["226"] = 188,["228"] = 190,["229"] = 191,["230"] = 192,["231"] = 194,["232"] = 195,["233"] = 196,["234"] = 197,["236"] = 199,["237"] = 199,["238"] = 199,["239"] = 199,["240"] = 199,["242"] = 205,["244"] = 208,["245"] = 209,["246"] = 210,["247"] = 210,["248"] = 210,["249"] = 210,["250"] = 210,["251"] = 215,["253"] = 218,["254"] = 219,["255"] = 221,["256"] = 222,["257"] = 223,["258"] = 223,["259"] = 223,["260"] = 223,["261"] = 223,["262"] = 228,["263"] = 229,["264"] = 230,["265"] = 231,["266"] = 235,["269"] = 238,["271"] = 241,["272"] = 243,["273"] = 244,["274"] = 245,["277"] = 249,["278"] = 250,["279"] = 250,["280"] = 250,["281"] = 250,["282"] = 250,["287"] = 169,["288"] = 259,["289"] = 265,["290"] = 265,["291"] = 265,["292"] = 265,["293"] = 265,["294"] = 265,["295"] = 265,["296"] = 265,["297"] = 265,["298"] = 265,["299"] = 265,["300"] = 277,["301"] = 278,["303"] = 279,["304"] = 279,["306"] = 280,["307"] = 280,["309"] = 281,["310"] = 282,["311"] = 282,["313"] = 283,["314"] = 284,["316"] = 286,["317"] = 287,["322"] = 290,["323"] = 259,["324"] = 293,["325"] = 298,["326"] = 299,["328"] = 300,["329"] = 301,["330"] = 301,["332"] = 302,["333"] = 302,["335"] = 304,["336"] = 305,["337"] = 305,["339"] = 307,["340"] = 307,["341"] = 307,["342"] = 307,["343"] = 308,["344"] = 310,["345"] = 311,["346"] = 312,["347"] = 312,["348"] = 312,["349"] = 312,["350"] = 312,["351"] = 317,["353"] = 319,["354"] = 320,["355"] = 321,["356"] = 321,["357"] = 321,["358"] = 321,["359"] = 321,["360"] = 321,["361"] = 327,["363"] = 329,["364"] = 330,["365"] = 331,["366"] = 331,["367"] = 331,["368"] = 331,["369"] = 331,["370"] = 331,["371"] = 337,["377"] = 341,["378"] = 293});
local ____exports = {}
local ____game_constants = require("data.game_constants")
local EVO_CONSTANTS = ____game_constants.EVO_CONSTANTS
local EVO_PLAYABLE_TEAMS = ____game_constants.EVO_PLAYABLE_TEAMS
local ____static_bosses_catalog = require("data.static_bosses_catalog")
local EVO_STATIC_BOSSES_CATALOG = ____static_bosses_catalog.EVO_STATIC_BOSSES_CATALOG
local getStaticBossByUnitName = ____static_bosses_catalog.getStaticBossByUnitName
____exports.StaticBossManager = __TS__Class()
local StaticBossManager = ____exports.StaticBossManager
StaticBossManager.name = "StaticBossManager"
function StaticBossManager.prototype.____constructor(self)
    self.states = __TS__New(Map)
    self.initialized = false
    self.spawnedInitial = false
end
function StaticBossManager.prototype.init(self)
    if self.initialized then
        return
    end
    self.initialized = true
    for ____, spec in ipairs(EVO_STATIC_BOSSES_CATALOG) do
        self.states:set(
            spec.id,
            {
                spec = spec,
                spawnOrigin = Vector(spec.origin[1], spec.origin[2], spec.origin[3]),
                retreating = false,
                lastCombatTime = 0
            }
        )
    end
    ListenToGameEvent(
        "game_rules_state_change",
        function() return self:onGameStateChanged() end,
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
    if GameRules:State_Get() >= 8 then
        self:spawnAllInitial()
    end
end
function StaticBossManager.prototype.onGameStateChanged(self)
    if GameRules:State_Get() >= 8 then
        self:spawnAllInitial()
    end
end
function StaticBossManager.prototype.spawnAllInitial(self)
    if self.spawnedInitial then
        return
    end
    self.spawnedInitial = true
    local gameMode = GameRules:GetGameModeEntity()
    local delay = 0.25
    for ____, state in __TS__Iterator(self.states:values()) do
        local targetState = state
        gameMode:SetContextThink(
            "evo_static_boss_spawn_" .. targetState.spec.id,
            function()
                self:spawnBoss(targetState)
                return nil
            end,
            delay
        )
        delay = delay + 0.15
    end
    gameMode:SetContextThink(
        "evo_static_boss_think",
        function()
            self:onThink()
            return EVO_CONSTANTS.STATIC_BOSS_THINK_INTERVAL
        end,
        1
    )
end
function StaticBossManager.prototype.spawnBoss(self, state)
    if state.unit and not state.unit:IsNull() and IsValidEntity(state.unit) and state.unit:IsAlive() then
        return
    end
    state.respawnAt = nil
    state.retreating = false
    CreateUnitByNameAsync(
        state.spec.unitName,
        state.spawnOrigin,
        true,
        nil,
        nil,
        4,
        function(unit)
            if not unit or unit:IsNull() or not IsValidEntity(unit) then
                return
            end
            unit:SetAbsOrigin(GetGroundPosition(state.spawnOrigin, unit))
            unit:SetAngles(0, state.spec.yaw, 0)
            self:levelAllAbilities(unit)
            state.unit = unit
            state.lastCombatTime = 0
        end
    )
end
function StaticBossManager.prototype.levelAllAbilities(self, unit)
    local count = unit:GetAbilityCount()
    do
        local i = 0
        while i < count do
            do
                local ability = unit:GetAbilityByIndex(i)
                if not ability or ability:IsNull() then
                    goto __continue24
                end
                local maxLevel = ability:GetMaxLevel()
                if maxLevel > 0 then
                    ability:SetLevel(maxLevel)
                end
            end
            ::__continue24::
            i = i + 1
        end
    end
end
function StaticBossManager.prototype.onEntityHurt(self, event)
    if not event.entindex_killed then
        return
    end
    local victim = EntIndexToHScript(event.entindex_killed)
    if not victim or victim:IsNull() or not IsValidEntity(victim) then
        return
    end
    local spec = getStaticBossByUnitName(
        nil,
        victim:GetUnitName()
    )
    if not spec then
        return
    end
    local state = self.states:get(spec.id)
    if not state or state.unit ~= victim then
        return
    end
    state.lastCombatTime = GameRules:GetDOTATime(false, false)
    if spec.isImmobile or state.retreating then
        return
    end
    if event.entindex_attacker ~= nil and event.entindex_attacker > 0 then
        local attacker = EntIndexToHScript(event.entindex_attacker)
        if attacker and not attacker:IsNull() and IsValidEntity(attacker) and attacker:IsAlive() and attacker:GetTeamNumber() ~= victim:GetTeamNumber() and not victim:GetAggroTarget() then
            local dist = (attacker:GetAbsOrigin() - state.spawnOrigin):Length2D()
            local leash = spec.leashDistance or EVO_CONSTANTS.STATIC_BOSS_LEASH_DISTANCE
            if dist <= leash then
                ExecuteOrderFromTable({
                    UnitIndex = victim:entindex(),
                    OrderType = 4,
                    TargetIndex = attacker:entindex()
                })
            end
        end
    end
end
function StaticBossManager.prototype.onEntityKilled(self, event)
    if not event.entindex_killed then
        return
    end
    local victim = EntIndexToHScript(event.entindex_killed)
    if not victim or victim:IsNull() or not IsValidEntity(victim) then
        return
    end
    if victim:IsReincarnating() then
        return
    end
    local spec = getStaticBossByUnitName(
        nil,
        victim:GetUnitName()
    )
    if not spec then
        return
    end
    local state = self.states:get(spec.id)
    if not state then
        return
    end
    state.unit = nil
    state.retreating = false
    local now = GameRules:GetDOTATime(false, false)
    state.respawnAt = now + EVO_CONSTANTS.STATIC_BOSS_RESPAWN_SECONDS
end
function StaticBossManager.prototype.onThink(self)
    if GameRules:IsGamePaused() then
        return
    end
    local now = GameRules:GetDOTATime(false, false)
    for ____, state in __TS__Iterator(self.states:values()) do
        do
            local unit = state.unit
            if not unit or unit:IsNull() or not IsValidEntity(unit) or not unit:IsAlive() then
                if state.respawnAt ~= nil and now >= state.respawnAt then
                    self:spawnBoss(state)
                end
                goto __continue44
            end
            if state.spec.isImmobile then
                goto __continue44
            end
            local pos = unit:GetAbsOrigin()
            for ____, team in ipairs(EVO_PLAYABLE_TEAMS) do
                AddFOWViewer(
                    team,
                    pos,
                    EVO_CONSTANTS.STATIC_BOSS_FOW_REVEAL_RADIUS,
                    1,
                    false
                )
            end
            local distFromHome = (pos - state.spawnOrigin):Length2D()
            local leash = state.spec.leashDistance or EVO_CONSTANTS.STATIC_BOSS_LEASH_DISTANCE
            local homeThreshold = EVO_CONSTANTS.STATIC_BOSS_HOME_THRESHOLD
            if state.retreating then
                if distFromHome <= homeThreshold then
                    state.retreating = false
                    unit:SetAngles(0, state.spec.yaw, 0)
                else
                    ExecuteOrderFromTable({
                        UnitIndex = unit:entindex(),
                        OrderType = 1,
                        Position = state.spawnOrigin
                    })
                end
                goto __continue44
            end
            if distFromHome > leash then
                state.retreating = true
                ExecuteOrderFromTable({
                    UnitIndex = unit:entindex(),
                    OrderType = 1,
                    Position = state.spawnOrigin
                })
                goto __continue44
            end
            local aggroRadius = state.spec.aggroRadius or EVO_CONSTANTS.STATIC_BOSS_AGGRO_RADIUS
            local target = self:findCombatTarget(unit, state.spawnOrigin, aggroRadius, leash)
            if not target then
                if distFromHome > homeThreshold then
                    ExecuteOrderFromTable({
                        UnitIndex = unit:entindex(),
                        OrderType = 1,
                        Position = state.spawnOrigin
                    })
                elseif now - state.lastCombatTime >= EVO_CONSTANTS.STATIC_BOSS_OUT_OF_COMBAT_REGEN_DELAY then
                    local maxHp = unit:GetMaxHealth()
                    if unit:GetHealth() < maxHp then
                        local heal = maxHp * (EVO_CONSTANTS.STATIC_BOSS_OUT_OF_COMBAT_REGEN_PCT / 100) * EVO_CONSTANTS.STATIC_BOSS_THINK_INTERVAL
                        unit:Heal(heal, nil)
                    end
                end
                goto __continue44
            end
            state.lastCombatTime = now
            if not unit:IsChanneling() and not unit:IsStunned() and not unit:IsSilenced() then
                if self:tryCastAbility(unit, target, state.spec.activeAbilities) then
                    goto __continue44
                end
            end
            if not unit:IsChanneling() and unit:GetAggroTarget() ~= target then
                ExecuteOrderFromTable({
                    UnitIndex = unit:entindex(),
                    OrderType = 4,
                    TargetIndex = target:entindex()
                })
            end
        end
        ::__continue44::
    end
end
function StaticBossManager.prototype.findCombatTarget(self, unit, spawnOrigin, aggroRadius, leashDistance)
    local enemies = FindUnitsInRadius(
        unit:GetTeamNumber(),
        unit:GetAbsOrigin(),
        nil,
        aggroRadius,
        2,
        1 + 18,
        256 + 128,
        1,
        false
    )
    local fallback
    for ____, enemy in ipairs(enemies) do
        do
            if not enemy or enemy:IsNull() or not IsValidEntity(enemy) or not enemy:IsAlive() then
                goto __continue63
            end
            if enemy:IsInvulnerable() or enemy:IsCourier() then
                goto __continue63
            end
            local distFromHome = (enemy:GetAbsOrigin() - spawnOrigin):Length2D()
            if distFromHome > leashDistance then
                goto __continue63
            end
            if enemy:IsRealHero() then
                return enemy
            end
            if not fallback then
                fallback = enemy
            end
        end
        ::__continue63::
    end
    return fallback
end
function StaticBossManager.prototype.tryCastAbility(self, unit, target, abilityNames)
    local dist = (target:GetAbsOrigin() - unit:GetAbsOrigin()):Length2D()
    for ____, name in ipairs(abilityNames) do
        do
            local ability = unit:FindAbilityByName(name)
            if not ability or ability:IsNull() then
                goto __continue71
            end
            if ability:GetLevel() <= 0 or not ability:IsFullyCastable() or ability:IsInAbilityPhase() then
                goto __continue71
            end
            local behavior = ability:GetBehaviorInt()
            if bit.band(behavior, 2) ~= 0 then
                goto __continue71
            end
            local castRange = ability:GetEffectiveCastRange(
                unit:GetAbsOrigin(),
                target
            )
            local effectiveRange = castRange > 0 and castRange or 500
            if bit.band(behavior, 4) ~= 0 then
                if dist <= math.max(effectiveRange, 450) then
                    ExecuteOrderFromTable({
                        UnitIndex = unit:entindex(),
                        OrderType = 8,
                        AbilityIndex = ability:entindex()
                    })
                    return true
                end
            elseif bit.band(behavior, 8) ~= 0 then
                if dist <= effectiveRange then
                    ExecuteOrderFromTable({
                        UnitIndex = unit:entindex(),
                        OrderType = 6,
                        TargetIndex = target:entindex(),
                        AbilityIndex = ability:entindex()
                    })
                    return true
                end
            elseif bit.band(behavior, 16) ~= 0 then
                if dist <= effectiveRange then
                    ExecuteOrderFromTable({
                        UnitIndex = unit:entindex(),
                        OrderType = 5,
                        Position = target:GetAbsOrigin(),
                        AbilityIndex = ability:entindex()
                    })
                    return true
                end
            end
        end
        ::__continue71::
    end
    return false
end
return ____exports
