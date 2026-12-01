local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local __TS__New = ____lualib.__TS__New
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["7"] = 1,["8"] = 1,["9"] = 2,["10"] = 2,["11"] = 3,["12"] = 3,["13"] = 4,["14"] = 4,["15"] = 5,["16"] = 5,["17"] = 5,["18"] = 6,["19"] = 6,["20"] = 7,["21"] = 7,["22"] = 8,["23"] = 8,["24"] = 9,["25"] = 9,["26"] = 10,["27"] = 10,["28"] = 11,["29"] = 11,["30"] = 12,["31"] = 12,["32"] = 13,["33"] = 13,["34"] = 14,["35"] = 14,["36"] = 15,["37"] = 15,["38"] = 16,["39"] = 16,["40"] = 17,["41"] = 17,["42"] = 18,["43"] = 18,["44"] = 19,["45"] = 19,["46"] = 20,["47"] = 20,["48"] = 21,["49"] = 21,["50"] = 22,["51"] = 22,["52"] = 23,["53"] = 23,["54"] = 24,["55"] = 24,["56"] = 25,["57"] = 25,["58"] = 26,["59"] = 26,["60"] = 28,["61"] = 28,["62"] = 28,["64"] = 52,["65"] = 53,["66"] = 54,["67"] = 55,["68"] = 56,["69"] = 57,["70"] = 57,["71"] = 57,["72"] = 57,["73"] = 57,["74"] = 57,["75"] = 57,["76"] = 57,["77"] = 64,["78"] = 65,["79"] = 66,["80"] = 67,["81"] = 68,["82"] = 69,["83"] = 70,["84"] = 71,["85"] = 72,["86"] = 73,["87"] = 73,["88"] = 73,["89"] = 73,["90"] = 73,["91"] = 76,["92"] = 77,["93"] = 78,["94"] = 83,["95"] = 84,["96"] = 86,["97"] = 87,["98"] = 88,["99"] = 90,["100"] = 51,["101"] = 93,["102"] = 94,["103"] = 96,["104"] = 97,["105"] = 98,["106"] = 99,["107"] = 102,["108"] = 107,["109"] = 108,["110"] = 112,["111"] = 114,["112"] = 115,["113"] = 116,["114"] = 117,["115"] = 118,["116"] = 119,["117"] = 120,["118"] = 121,["119"] = 122,["120"] = 123,["121"] = 124,["122"] = 125,["123"] = 126,["124"] = 127,["125"] = 128,["126"] = 129,["127"] = 130,["128"] = 131,["129"] = 132,["130"] = 134,["131"] = 135,["132"] = 136,["133"] = 93,["134"] = 139,["135"] = 140,["136"] = 141,["138"] = 143,["139"] = 143,["140"] = 144,["141"] = 145,["142"] = 143,["145"] = 139,["146"] = 149,["147"] = 150,["148"] = 155,["149"] = 156,["150"] = 157,["151"] = 162,["152"] = 167,["153"] = 172,["154"] = 177,["155"] = 183,["156"] = 184,["157"] = 185,["158"] = 186,["159"] = 187,["160"] = 188,["161"] = 189,["162"] = 190,["163"] = 191,["164"] = 192,["165"] = 193,["166"] = 194,["167"] = 195,["168"] = 196,["169"] = 197,["170"] = 198,["171"] = 199,["172"] = 200,["173"] = 201,["174"] = 202,["175"] = 203,["176"] = 204,["177"] = 149});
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
local ____DevCheats = require("dev.DevCheats")
local DevCheats = ____DevCheats.DevCheats
local ____modifier_evo_mutation_runtime = require("modifiers.modifier_evo_mutation_runtime")
local linkMutationModifiers = ____modifier_evo_mutation_runtime.linkMutationModifiers
local ____modifier_evo_detection_slot = require("modifiers.modifier_evo_detection_slot")
local linkDetectionSlotModifiers = ____modifier_evo_detection_slot.linkDetectionSlotModifiers
local ____BossManager = require("systems.BossManager")
local BossManager = ____BossManager.BossManager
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
    GameRules:SetUseUniversalShopMode(false)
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
end
function EvoGameMode.prototype.configureTeams(self, teamCount, playersPerTeam)
    GameRules:SetCustomGameTeamMaxPlayers(10, 0)
    GameRules:SetCustomGameTeamMaxPlayers(13, 0)
    do
        local i = 0
        while i < #EVO_PLAYABLE_TEAMS do
            local slots = i < teamCount and playersPerTeam or 0
            GameRules:SetCustomGameTeamMaxPlayers(EVO_PLAYABLE_TEAMS[i + 1], slots)
            i = i + 1
        end
    end
end
function EvoGameMode.prototype.initManagers(self)
    LinkLuaModifier("modifier_evo_peace_time", "modifiers/modifier_evo_peace_time", 0)
    linkMutationModifiers(nil)
    linkDetectionSlotModifiers(nil)
    LinkLuaModifier("modifier_evo_boss_courage", "modifiers/modifier_evo_boss_courage", 0)
    LinkLuaModifier("modifier_evo_world_pause", "modifiers/modifier_evo_world_pause", 0)
    LinkLuaModifier("modifier_fountain_aura_lua", "modifiers/modifier_fountain_aura_lua", 0)
    LinkLuaModifier("modifier_fountain_buff_lua", "modifiers/modifier_fountain_buff_lua", 0)
    LinkLuaModifier("modifier_evo_hero_tier", "modifiers/modifier_evo_hero_tier", 0)
    self.lazyPrecacheManager:init()
    self.levelingManager:init()
    self.spellShopManager:init()
    self.evolutionManager:init()
    self.damageFilterManager:init()
    self.orderFilterManager:init()
    self.orderFilterManager:registerGuard(function(____, event) return filterBossShardOrder(nil, event) end)
    self.passiveGoldManager:init()
    self.phaseManager:init()
    self.damageFilterManager:registerGuard(function(____, event) return self.phaseManager:filterDamage(event) end)
    self.neutralCampsManager:init()
    self.runeManager:init()
    self.bossManager:init()
    self.matchScoreManager:init()
    self.duelManager:init()
    self.fountainManager:init()
    self.sharedTeamIntel:init()
    self.talentTreeManager:init()
    self.detectionSlotManager:init()
    self.itemSystemManager:init()
    self.gemFortificationManager:init()
    self.devCheats:init()
end
return ____exports
