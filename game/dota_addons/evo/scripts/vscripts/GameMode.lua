local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local __TS__New = ____lualib.__TS__New
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["7"] = 1,["8"] = 1,["9"] = 2,["10"] = 2,["11"] = 3,["12"] = 3,["13"] = 4,["14"] = 4,["15"] = 5,["16"] = 5,["17"] = 5,["18"] = 5,["19"] = 6,["20"] = 6,["21"] = 7,["22"] = 7,["23"] = 8,["24"] = 8,["25"] = 9,["26"] = 9,["27"] = 10,["28"] = 10,["29"] = 11,["30"] = 11,["31"] = 12,["32"] = 12,["33"] = 13,["34"] = 13,["35"] = 14,["36"] = 14,["37"] = 15,["38"] = 15,["39"] = 16,["40"] = 16,["41"] = 17,["42"] = 17,["43"] = 18,["44"] = 18,["45"] = 19,["46"] = 19,["47"] = 20,["48"] = 20,["49"] = 21,["50"] = 21,["51"] = 22,["52"] = 22,["53"] = 23,["54"] = 23,["55"] = 24,["56"] = 24,["57"] = 25,["58"] = 25,["59"] = 26,["60"] = 26,["61"] = 27,["62"] = 27,["63"] = 28,["64"] = 28,["65"] = 29,["66"] = 29,["67"] = 31,["68"] = 31,["69"] = 31,["71"] = 57,["72"] = 58,["73"] = 59,["74"] = 60,["75"] = 61,["76"] = 62,["77"] = 62,["78"] = 62,["79"] = 62,["80"] = 62,["81"] = 62,["82"] = 62,["83"] = 62,["84"] = 69,["85"] = 70,["86"] = 71,["87"] = 72,["88"] = 73,["89"] = 74,["90"] = 75,["91"] = 76,["92"] = 77,["93"] = 78,["94"] = 79,["95"] = 79,["96"] = 79,["97"] = 79,["98"] = 79,["99"] = 82,["100"] = 83,["101"] = 84,["102"] = 89,["103"] = 90,["104"] = 91,["105"] = 93,["106"] = 94,["107"] = 95,["108"] = 97,["109"] = 56,["110"] = 100,["111"] = 101,["112"] = 103,["113"] = 104,["114"] = 105,["115"] = 106,["116"] = 109,["117"] = 114,["118"] = 115,["119"] = 119,["120"] = 121,["121"] = 122,["122"] = 123,["123"] = 124,["124"] = 125,["125"] = 126,["126"] = 127,["127"] = 128,["128"] = 129,["129"] = 130,["130"] = 131,["131"] = 132,["132"] = 133,["133"] = 134,["134"] = 135,["135"] = 136,["136"] = 137,["137"] = 138,["138"] = 139,["139"] = 141,["140"] = 142,["141"] = 143,["142"] = 144,["143"] = 100,["144"] = 147,["145"] = 148,["146"] = 149,["148"] = 151,["149"] = 151,["150"] = 152,["151"] = 153,["152"] = 154,["153"] = 155,["154"] = 156,["155"] = 157,["157"] = 151,["160"] = 147,["161"] = 162,["162"] = 163,["163"] = 168,["164"] = 169,["165"] = 170,["166"] = 175,["167"] = 180,["168"] = 185,["169"] = 190,["170"] = 195,["171"] = 200,["172"] = 206,["173"] = 207,["174"] = 208,["175"] = 209,["176"] = 210,["177"] = 211,["178"] = 212,["179"] = 213,["180"] = 214,["181"] = 215,["182"] = 216,["183"] = 219,["184"] = 220,["185"] = 221,["186"] = 222,["187"] = 223,["188"] = 224,["189"] = 225,["190"] = 226,["191"] = 227,["192"] = 228,["193"] = 229,["194"] = 230,["195"] = 231,["196"] = 232,["197"] = 233,["199"] = 162});
local ____exports = {}
local ____EventBus = require("core.EventBus")
local EventBus = ____EventBus.EventBus
local ____LazyPrecacheManager = require("core.LazyPrecacheManager")
local LazyPrecacheManager = ____LazyPrecacheManager.LazyPrecacheManager
local ____LevelingManager = require("core.LevelingManager")
local LevelingManager = ____LevelingManager.LevelingManager
local ____start_body_override = require("data.start_body_override")
local getInitialStartBody = ____start_body_override.getInitialStartBody
local ____game_constants = require("data.game_constants")
local EVO_CONSTANTS = ____game_constants.EVO_CONSTANTS
local EVO_PLAYABLE_TEAMS = ____game_constants.EVO_PLAYABLE_TEAMS
local EVO_TEAM_COLORS = ____game_constants.EVO_TEAM_COLORS
local ____DevCheats = require("dev.DevCheats")
local DevCheats = ____DevCheats.DevCheats
local ____modifier_evo_mutation_runtime = require("modifiers.modifier_evo_mutation_runtime")
local linkMutationModifiers = ____modifier_evo_mutation_runtime.linkMutationModifiers
local ____mutation_damage_hooks = require("modifiers.mutations.mutation_damage_hooks")
local registerMutationDamageHooks = ____mutation_damage_hooks.registerMutationDamageHooks
local ____modifier_evo_detection_slot = require("modifiers.modifier_evo_detection_slot")
local linkDetectionSlotModifiers = ____modifier_evo_detection_slot.linkDetectionSlotModifiers
local ____BossManager = require("systems.BossManager")
local BossManager = ____BossManager.BossManager
local ____StaticBossManager = require("systems.StaticBossManager")
local StaticBossManager = ____StaticBossManager.StaticBossManager
local ____boss_progression = require("systems.boss.boss_progression")
local filterBossShardOrder = ____boss_progression.filterBossShardOrder
local ____DamageFilterManager = require("systems.DamageFilterManager")
local DamageFilterManager = ____DamageFilterManager.DamageFilterManager
local ____DetectionSlotManager = require("systems.DetectionSlotManager")
local DetectionSlotManager = ____DetectionSlotManager.DetectionSlotManager
local ____DuelManager = require("systems.DuelManager")
local DuelManager = ____DuelManager.DuelManager
local ____EvolutionManager = require("systems.EvolutionManager")
local EvolutionManager = ____EvolutionManager.EvolutionManager
local ____FountainManager = require("systems.FountainManager")
local FountainManager = ____FountainManager.FountainManager
local ____GemFortificationManager = require("systems.GemFortificationManager")
local GemFortificationManager = ____GemFortificationManager.GemFortificationManager
local ____ItemSystemManager = require("systems.ItemSystemManager")
local ItemSystemManager = ____ItemSystemManager.ItemSystemManager
local ____KillfeedManager = require("systems.KillfeedManager")
local KillfeedManager = ____KillfeedManager.KillfeedManager
local ____MatchScoreManager = require("systems.MatchScoreManager")
local MatchScoreManager = ____MatchScoreManager.MatchScoreManager
local ____NeutralCampsManager = require("systems.NeutralCampsManager")
local NeutralCampsManager = ____NeutralCampsManager.NeutralCampsManager
local ____OrderFilterManager = require("systems.OrderFilterManager")
local OrderFilterManager = ____OrderFilterManager.OrderFilterManager
local ____PassiveGoldManager = require("systems.PassiveGoldManager")
local PassiveGoldManager = ____PassiveGoldManager.PassiveGoldManager
local ____PhaseManager = require("systems.PhaseManager")
local PhaseManager = ____PhaseManager.PhaseManager
local ____RuneManager = require("systems.RuneManager")
local RuneManager = ____RuneManager.RuneManager
local ____SharedTeamIntel = require("systems.SharedTeamIntel")
local SharedTeamIntel = ____SharedTeamIntel.SharedTeamIntel
local ____SpellShopManager = require("systems.SpellShopManager")
local SpellShopManager = ____SpellShopManager.SpellShopManager
local ____TalentTreeManager = require("systems.TalentTreeManager")
local TalentTreeManager = ____TalentTreeManager.TalentTreeManager
____exports.EvoGameMode = __TS__Class()
local EvoGameMode = ____exports.EvoGameMode
EvoGameMode.name = "EvoGameMode"
function EvoGameMode.prototype.____constructor(self)
    self.eventBus = __TS__New(EventBus)
    self.lazyPrecacheManager = __TS__New(LazyPrecacheManager)
    self.levelingManager = __TS__New(LevelingManager, self.eventBus)
    self.talentTreeManager = __TS__New(TalentTreeManager, self.eventBus)
    self.spellShopManager = __TS__New(SpellShopManager, self.eventBus)
    self.evolutionManager = __TS__New(
        EvolutionManager,
        self.eventBus,
        self.spellShopManager,
        self.lazyPrecacheManager,
        self.levelingManager,
        self.talentTreeManager
    )
    self.damageFilterManager = __TS__New(DamageFilterManager)
    self.orderFilterManager = __TS__New(OrderFilterManager)
    self.passiveGoldManager = __TS__New(PassiveGoldManager, self.eventBus)
    self.phaseManager = __TS__New(PhaseManager, self.eventBus)
    self.neutralCampsManager = __TS__New(NeutralCampsManager, self.eventBus)
    self.runeManager = __TS__New(RuneManager)
    self.bossManager = __TS__New(BossManager, self.eventBus)
    self.staticBossManager = __TS__New(StaticBossManager)
    self.matchScoreManager = __TS__New(MatchScoreManager, self.eventBus)
    self.duelManager = __TS__New(DuelManager, self.eventBus, self.bossManager)
    self.fountainManager = __TS__New(
        FountainManager,
        self.eventBus,
        function(____, unit) return self.duelManager:isActiveDuelist(unit) end
    )
    self.sharedTeamIntel = __TS__New(SharedTeamIntel, self.evolutionManager)
    self.detectionSlotManager = __TS__New(DetectionSlotManager, self.eventBus)
    self.itemSystemManager = __TS__New(ItemSystemManager, self.eventBus, self.damageFilterManager, self.orderFilterManager)
    self.gemFortificationManager = __TS__New(GemFortificationManager, self.eventBus)
    self.killfeedManager = __TS__New(KillfeedManager, self.eventBus, self.bossManager)
    self.devCheats = __TS__New(DevCheats, self.eventBus, self.levelingManager)
    self:configureGameRules()
    self:configureTeams(EVO_CONSTANTS.DEFAULT_TEAM_COUNT, EVO_CONSTANTS.DEFAULT_PLAYERS_PER_TEAM)
    self:initManagers()
    print("[Evo] GameMode initialized.")
end
function EvoGameMode.prototype.configureGameRules(self)
    local gameMode = GameRules:GetGameModeEntity()
    GameRules:SetHeroSelectionTime(0)
    GameRules:SetStrategyTime(0)
    GameRules:SetShowcaseTime(0)
    GameRules:SetPreGameTime(IsInToolsMode() and EVO_CONSTANTS.PRE_GAME_TIME_DEV or EVO_CONSTANTS.PRE_GAME_TIME_PROD)
    GameRules:SetCustomGameSetupAutoLaunchDelay(IsInToolsMode() and EVO_CONSTANTS.CUSTOM_GAME_SETUP_DELAY_DEV or EVO_CONSTANTS.CUSTOM_GAME_SETUP_DELAY_PROD)
    local startBody = getInitialStartBody(nil)
    local startHeroClass = startBody and startBody.heroClass and #startBody.heroClass > 0 and startBody.heroClass or EVO_CONSTANTS.BASE_HERO_NAME
    gameMode:SetCustomGameForceHero(startHeroClass)
    GameRules:SetGoldPerTick(0)
    GameRules:SetGoldTickTime(EVO_CONSTANTS.GOLD_TICK_TIME)
    GameRules:SetStartingGold(EVO_CONSTANTS.STARTING_GOLD)
    GameRules:SetUseUniversalShopMode(true)
    gameMode:SetFreeCourierModeEnabled(false)
    gameMode:SetNeutralStashEnabled(true)
    gameMode:SetNeutralItemHideUndiscoveredEnabled(true)
    gameMode:SetAllowNeutralItemDrops(true)
    gameMode:SetUseDefaultDOTARuneSpawnLogic(false)
    gameMode:SetRuneEnabled(0, true)
    gameMode:SetRuneEnabled(1, true)
    gameMode:SetRuneEnabled(2, true)
    gameMode:SetRuneEnabled(3, true)
    gameMode:SetRuneEnabled(4, true)
    gameMode:SetRuneEnabled(5, true)
    gameMode:SetRuneEnabled(6, true)
    gameMode:SetRuneEnabled(7, false)
    gameMode:SetRuneEnabled(8, false)
    gameMode:SetRuneEnabled(9, true)
    gameMode:SetBuybackEnabled(true)
    gameMode:SetCustomScanCooldown(EVO_CONSTANTS.SCAN_COOLDOWN_SECONDS)
    gameMode:SetCustomScanMaxCharges(EVO_CONSTANTS.SCAN_MAX_CHARGES)
    gameMode:SetFogOfWarDisabled(EVO_CONSTANTS.REVEAL_FULL_MAP)
end
function EvoGameMode.prototype.configureTeams(self, teamCount, playersPerTeam)
    GameRules:SetCustomGameTeamMaxPlayers(10, 0)
    GameRules:SetCustomGameTeamMaxPlayers(13, 0)
    do
        local i = 0
        while i < #EVO_PLAYABLE_TEAMS do
            local team = EVO_PLAYABLE_TEAMS[i + 1]
            local slots = i < teamCount and playersPerTeam or 0
            GameRules:SetCustomGameTeamMaxPlayers(team, slots)
            local rgb = EVO_TEAM_COLORS[team]
            if rgb ~= nil then
                SetTeamCustomHealthbarColor(team, rgb[1], rgb[2], rgb[3])
            end
            i = i + 1
        end
    end
end
function EvoGameMode.prototype.initManagers(self)
    LinkLuaModifier("modifier_evo_peace_time", "modifiers/modifier_evo_peace_time", 0)
    linkMutationModifiers(nil)
    linkDetectionSlotModifiers(nil)
    LinkLuaModifier("modifier_evo_boss_courage", "modifiers/modifier_evo_boss_courage", 0)
    LinkLuaModifier("modifier_evo_boss_resilience", "modifiers/modifier_evo_boss_resilience", 0)
    LinkLuaModifier("modifier_evo_world_pause", "modifiers/modifier_evo_world_pause", 0)
    LinkLuaModifier("modifier_fountain_aura_lua", "modifiers/modifier_fountain_aura_lua", 0)
    LinkLuaModifier("modifier_fountain_buff_lua", "modifiers/modifier_fountain_buff_lua", 0)
    LinkLuaModifier("modifier_evo_tp_anchor", "modifiers/modifier_evo_tp_anchor", 0)
    LinkLuaModifier("modifier_evo_hero_tier", "modifiers/modifier_evo_hero_tier", 0)
    self.lazyPrecacheManager:init()
    self.levelingManager:init()
    self.spellShopManager:init()
    self.evolutionManager:init()
    self.damageFilterManager:init()
    registerMutationDamageHooks(nil, self.damageFilterManager)
    self.orderFilterManager:init()
    self.orderFilterManager:registerGuard(function(____, event) return filterBossShardOrder(nil, event) end)
    self.passiveGoldManager:init()
    self.phaseManager:init()
    self.damageFilterManager:registerGuard(function(____, event, attacker, victim) return self.phaseManager:filterDamage(event, attacker, victim) end)
    self.neutralCampsManager:init()
    self.runeManager:init()
    self.bossManager:init()
    self.staticBossManager:init()
    self.matchScoreManager:init()
    self.duelManager:init()
    self.fountainManager:init()
    self.sharedTeamIntel:init()
    self.talentTreeManager:init()
    self.detectionSlotManager:init()
    self.itemSystemManager:init()
    self.gemFortificationManager:init()
    self.killfeedManager:init()
    if IsInToolsMode() then
        self.devCheats:init()
    end
end
return ____exports
