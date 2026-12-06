import { EvolutionTierConfig } from "./data_schemas";

export const EVO_TIERS: readonly EvolutionTierConfig[] = [
    {
        tierIndex: 0,
        label: "T0",
        requiredHeroLevel: 1,
        requiredEvoPoints: 0,
        statMultiplier: 1.0,
        spellShopSlots: 1,
        offerBasicCount: 4,
        offerUltimateCount: 0,
    },
    {
        tierIndex: 1,
        label: "T1",
        requiredHeroLevel: 2,
        requiredEvoPoints: 5,
        statMultiplier: 1.1,
        spellShopSlots: 2,
        offerBasicCount: 5,
        offerUltimateCount: 0,
    },
    {
        tierIndex: 2,
        label: "T2",
        requiredHeroLevel: 7,
        requiredEvoPoints: 15,
        statMultiplier: 1.25,
        spellShopSlots: 3,
        offerBasicCount: 6,
        offerUltimateCount: 2,
    },
    {
        tierIndex: 3,
        label: "T3",
        requiredHeroLevel: 14,
        requiredEvoPoints: 35,
        statMultiplier: 1.45,
        spellShopSlots: 3,
        offerBasicCount: 6,
        offerUltimateCount: 3,
    },
    {
        tierIndex: 4,
        label: "T4",
        requiredHeroLevel: 20,
        requiredEvoPoints: 60,
        statMultiplier: 1.7,
        spellShopSlots: 4,
        offerBasicCount: 6,
        offerUltimateCount: 3,
    },
];

export const EVO_PLAYABLE_TEAMS: readonly DotaTeam[] = [
    DotaTeam.GOODGUYS,
    DotaTeam.BADGUYS,
    DotaTeam.CUSTOM_1,
    DotaTeam.CUSTOM_2,
    DotaTeam.CUSTOM_3,
    DotaTeam.CUSTOM_4,
    DotaTeam.CUSTOM_6,
    DotaTeam.CUSTOM_7,
];

export const EVO_TEAM_COLORS: Readonly<Record<number, readonly [number, number, number]>> = {
    [DotaTeam.GOODGUYS]: [255, 252, 1],
    [DotaTeam.BADGUYS]: [254, 138, 14],
    [DotaTeam.CUSTOM_1]: [28, 230, 185],
    [DotaTeam.CUSTOM_2]: [149, 150, 151],
    [DotaTeam.CUSTOM_3]: [229, 91, 176],
    [DotaTeam.CUSTOM_4]: [126, 191, 241],
    [DotaTeam.CUSTOM_6]: [255, 3, 3],
    [DotaTeam.CUSTOM_7]: [32, 192, 0],
};

export const EVO_CONSTANTS = {
    MAX_PLAYERS: 8,
    DEFAULT_TEAM_COUNT: 8,
    DEFAULT_PLAYERS_PER_TEAM: 1,
    BASE_HERO_NAME: "npc_dota_hero_wisp",
    DEV_START_BODY_ID: "evo_body_t1_slardar",
    DEV_FORCE_BOSS_ID: "evo_boss_nevermore",
    PRE_GAME_TIME_DEV: 5,
    PRE_GAME_TIME_PROD: 30,
    CUSTOM_GAME_SETUP_DELAY_DEV: 20,
    CUSTOM_GAME_SETUP_DELAY_PROD: 10,

    PHASE1_T15_TIME: 45,
    PHASE1_END_TIME: 75,
    CENTER_FOW_REVEAL_SECONDS: 300,
    CENTER_FOW_REVEAL_RADIUS: 3500,
    ESCALATION_START_TIME: 900,
    ESCALATION_FULL_TIME: 1500,
    DAY_DURATION: 120,
    NIGHT_DURATION: 60,

    EVO_THRESHOLDS: [0, 10, 15, 25, 40, 50] as readonly number[],
    MUTATION_SLOT_THRESHOLDS: [10, 25, 40] as readonly number[],
    ENABLE_ABILITY_DRAFT: false,
    ENABLE_MUTATION_DRAFT: true,
    ENABLE_GEM_FORTIFICATION: false,
    BOSS_CHEST_GOLD_MIN: 150,
    BOSS_CHEST_GOLD_MAX: 450,
    BOSS_CHEST_GOLD_SCALE_MINUTES: 20,
    ABILITY_DRAFT_LEVELS: [3, 7, 13] as readonly number[],
    MUTATION_DRAFT_LEVELS: [5, 10, 15] as readonly number[],
    MUTATION_DRAFT_TIERS: [2, 3, 4] as readonly number[],
    SHARD_MIN_TIER: 2,
    MUTATION_DRAFT_CHOICES: 3,
    MUTATION_REROLLS_PER_MATCH: 2,
    ABILITY_DRAFT_CHOICES: 3,
    BODY_DRAFT_T1_CHOICES: 3,
    DEV_XP_MULTIPLIER: 2.0,
    BIOMASS_SPAWN_INTERVAL_SECONDS: 12,
    BIOMASS_MAX_ACTIVE_COUNT: 24,
    BIOMASS_EVO_POINTS_REWARD: 2,

    NEUTRAL_CAMP_RESPAWN_SECONDS: 30,
    NEUTRAL_CAMP_MAX_UNITS: 5,
    NEUTRAL_CAMP_MAX_UNITS_DEV: 3,
    CAMP_TIER_MEDIUM_UNLOCK_SECONDS: 11 * 60,
    CAMP_TIER_STRONG_UNLOCK_SECONDS: 19 * 60,
    CAMP_HARD_SPAWN_UNLOCK_SECONDS: 15 * 60,

    BOUNTY_RUNE_INTERVAL_SECONDS: 120,
    POWER_RUNE_FIRST_SPAWN_SECONDS: 90,
    POWER_RUNE_INTERVAL_SECONDS: 120,

    SPELL_SHOP_DEFAULT_SLOTS: 3,

    MAX_HERO_LEVEL: 35,
    EVOLUTION_LEVEL_ROLLBACK: 2,
    FORTIFICATION_LEVELS: [7, 14, 22, 30] as readonly number[],
    FORTIFICATION_ROLL_CHOICES: 4,

    DETECTION_GEM_AURA_RADIUS: 900,
    DETECTION_GEM_ACTIVE_COOLDOWN: 12,
    DETECTION_GEM_ACTIVE_CAST_RANGE: 300,
    DETECTION_GEM_ACTIVE_RADIUS: 300,
    DETECTION_GEM_ACTIVE_DURATION: 4,
    DETECTION_GEM_PERMANENT_COST: 6000,
    BACKPACK_SLOTS: [6, 7, 8] as readonly number[],
    MAX_POTION_BACKPACK_STACKS: 3,
    ITEM_SELL_REFUND_RATIO: 0.7,
    DEATH_GOLD_PENALTY_RATIO: 0.2,
    BUYBACK_COOLDOWN_SECONDS: 240,
    SCAN_COOLDOWN_SECONDS: 60,
    SCAN_MAX_CHARGES: 3,
    SOLO_KILL_BONUS_MULTIPLIER: 1.5,

    CREEP_SHARE_RADIUS: 1200,
    SOLO_KILL_RADIUS: 1350,
    ITEM_TRADE_MAX_DISTANCE: 450,
    DEFAULT_BASE_RADIUS: 900,
    DEFAULT_WATER_ZONE_RADIUS: 1050,

    BASE_HP_REGEN: 30,
    BASE_MP_REGEN: 20,
    BASE_TP_COOLDOWN: 60,
    FOUNTAIN_TELEPORT_COOLDOWN: 3,
    FOUNTAIN_COMBAT_LOCK_SECONDS: 3,
    STARTING_GOLD: 300,
    GOLD_PER_TICK: 1,
    GOLD_TICK_TIME: 2 / 3,

    BOSS_COUNT_PER_MATCH: 1,
    BOSS_MAX_LEVEL: 35,
    BOSS_RESPAWN_SECONDS: 360,
    BOSS_COURAGE_TIME_SECONDS: 480,

    STATIC_BOSS_RESPAWN_SECONDS: 300,
    STATIC_BOSS_LEASH_DISTANCE: 950,
    STATIC_BOSS_AGGRO_RADIUS: 550,
    STATIC_BOSS_HOME_THRESHOLD: 120,
    STATIC_BOSS_OUT_OF_COMBAT_REGEN_DELAY: 5,
    STATIC_BOSS_OUT_OF_COMBAT_REGEN_PCT: 6,
    STATIC_BOSS_THINK_INTERVAL: 0.5,
    STATIC_BOSS_FOW_REVEAL_RADIUS: 500,
    REVEAL_FULL_MAP: true,

    DUEL_INTERVAL_SECONDS: 180,
    DUEL_INTERVAL_7_8_PLAYERS: 180,
    DUEL_INTERVAL_5_6_PLAYERS: 270,
    DUEL_INTERVAL_4_PLAYERS: 360,
    DUEL_INTERVAL_3_PLAYERS: 420,
    DUEL_INTERVAL_2_PLAYERS: 480,
    DUEL_MAX_ROUNDS: 10,
    DUEL_DURATION_SECONDS: 60,
    DUEL_COUNTDOWN_SECONDS: 5,
    DUEL_RESULT_BANNER_SECONDS: 6,
    BOSS_DUEL_DURATION_SECONDS: 45,
    BOSS_DUEL_EVERY_N_ROUNDS: 2,
    BOSS_DUEL_LOOT_WINDOW_SECONDS: 5,
    BOSS_DUEL_DEFEAT_BONUS_XP: 1500,
    BOSS_DUEL_DEFEAT_BONUS_GOLD: 1500,
    DUEL_APPLY_WEIGHT_MULTIPLIER: 3.0,
    DUEL_BET_PAYOUT_MULTIPLIER: 1.5,

    TARGET_TEAM_SCORE: 1500,
    SCORE_FARM_CREEP: 1,
    SCORE_GOLIATH_CREEP: 3,
    SCORE_HERO_KILL: 25,
    SCORE_HERO_DEATH: -5,
    SCORE_DUEL_WIN: 35,
    DUEL_WIN_BASE_GOLD: 150,
    DUEL_WIN_BASE_XP: 150,
    SCORE_OBJECTIVE: 5,
    SCORE_BOSS_MIN: 50,
    SCORE_BOSS_MAX: 125,
    COMEBACK_SCORE_MULT_MIN: 1.0,
    COMEBACK_SCORE_MULT_MAX: 3.0,
} as const;

export function getLobbyPlayerCount(): number {
    let count = 0;
    for (let i = 0; i < DOTA_MAX_TEAM_PLAYERS; i++) {
        const playerId = i as PlayerID;
        if (!PlayerResource.IsValidPlayerID(playerId)) continue;
        if (EVO_PLAYABLE_TEAMS.includes(PlayerResource.GetTeam(playerId))) {
            count += 1;
        }
    }
    return Math.max(1, count);
}

export function calculateTargetTeamScore(playerCount: number = EVO_CONSTANTS.MAX_PLAYERS): number {
    const clamped = Math.min(EVO_CONSTANTS.MAX_PLAYERS, Math.max(1, Math.floor(playerCount)));
    if (clamped <= 1) return 500;
    return 300 + clamped * 150;
}

export function getTierConfig(tierIndex: number): EvolutionTierConfig {
    for (const tier of EVO_TIERS) {
        if (tier.tierIndex === tierIndex) {
            return tier;
        }
    }
    return EVO_TIERS[EVO_TIERS.length - 1];
}

export function getNextTierConfig(currentTierIndex: number): EvolutionTierConfig | undefined {
    for (const tier of EVO_TIERS) {
        if (tier.tierIndex > currentTierIndex) {
            return tier;
        }
    }
    return undefined;
}

export const EVO_XP_PER_LEVEL_TABLE: Record<number, number> = {
    1: 0,
    2: 180,
    3: 480,
    4: 870,
    5: 1320,
    6: 1830,
    7: 2400,
    8: 3000,
    9: 3675,
    10: 4675,
    11: 5775,
    12: 6975,
    13: 8275,
    14: 9675,
    15: 11175,
    16: 12775,
    17: 14475,
    18: 16275,
    19: 18175,
    20: 20175,
    21: 22375,
    22: 24775,
    23: 27375,
    24: 30175,
    25: 33175,
    26: 37175,
    27: 42175,
    28: 48175,
    29: 55175,
    30: 62675,
    31: 70675,
    32: 79175,
    33: 88175,
    34: 97675,
    35: 107675,
};

export const EVO_MAP_ENTITIES = {
    BASE_TRIGGER_PREFIX: "evo_base_trigger_",
    BASE_SPAWN_PREFIX: "evo_base_spawn_",
    INCUBATOR_ZONE: "evo_incubator_zone",
    BIOMASS_SPAWN_PREFIX: "evo_biomass_spawn_",
    CHOKEPOINT_TRIGGER_PREFIX: "evo_chokepoint_trigger_",
    WATER_TRIGGER_PREFIX: "evo_water_trigger_",
    CAMP_SWARM_PREFIX: "evo_camp_swarm_",
    CAMP_GOLIATH_PREFIX: "evo_camp_goliath_",
    BOSS_SPAWN_PREFIX: "evo_boss_spawn_",
    DUEL_ARENA_CENTER: "evo_duel_arena_center",
    DUEL_SPAWN_A: "evo_duel_spawn_a",
    DUEL_SPAWN_B: "evo_duel_spawn_b",
} as const;

export function calculateEscalationMultiplier(elapsedTimeSeconds: number): number {
    if (elapsedTimeSeconds <= EVO_CONSTANTS.ESCALATION_START_TIME) {
        return 1.0;
    }
    const escalationWindow = EVO_CONSTANTS.ESCALATION_FULL_TIME - EVO_CONSTANTS.ESCALATION_START_TIME;
    const progress = Math.min(1.0, (elapsedTimeSeconds - EVO_CONSTANTS.ESCALATION_START_TIME) / escalationWindow);
    return 1.0 + progress;
}

export function calculateComebackScoreMultiplier(teamScore: number, leaderScore: number): number {
    const deficit = Math.max(0, leaderScore - teamScore);
    if (deficit <= 100) {
        return EVO_CONSTANTS.COMEBACK_SCORE_MULT_MIN;
    }
    const raw = 1.0 + (deficit - 100) / 250;
    return Math.min(EVO_CONSTANTS.COMEBACK_SCORE_MULT_MAX, Math.max(EVO_CONSTANTS.COMEBACK_SCORE_MULT_MIN, raw));
}

export function calculateStreakKillGold(victimKillStreak: number, victimLevel: number): number {
    const baseKillGold = 120 + victimLevel * 10;
    if (victimKillStreak < 3) {
        return baseKillGold;
    }
    const streakBonus = Math.min(800, (victimKillStreak - 2) * 80);
    return baseKillGold + streakBonus;
}

export function calculateComebackKillXp(killerLevel: number, victimLevel: number): number {
    const baseKillXp = 100 + victimLevel * 35;
    const levelDiff = Math.max(0, victimLevel - killerLevel);
    const comebackBonus = levelDiff * 60;
    return baseKillXp + comebackBonus;
}

export function isCampSizeAllowedAtTime(campSize: string, elapsedTimeSeconds: number): boolean {
    if (campSize === "small") {
        return true;
    }
    if (campSize === "strong" || campSize === "random") {
        return elapsedTimeSeconds >= EVO_CONSTANTS.CAMP_TIER_STRONG_UNLOCK_SECONDS;
    }
    return elapsedTimeSeconds >= EVO_CONSTANTS.CAMP_TIER_MEDIUM_UNLOCK_SECONDS;
}

export function getDuelIntervalSeconds(activePlayerCount: number): number {
    if (activePlayerCount >= 7) return EVO_CONSTANTS.DUEL_INTERVAL_7_8_PLAYERS;
    if (activePlayerCount >= 5) return EVO_CONSTANTS.DUEL_INTERVAL_5_6_PLAYERS;
    if (activePlayerCount === 4) return EVO_CONSTANTS.DUEL_INTERVAL_4_PLAYERS;
    if (activePlayerCount === 3) return EVO_CONSTANTS.DUEL_INTERVAL_3_PLAYERS;
    return EVO_CONSTANTS.DUEL_INTERVAL_2_PLAYERS;
}
