import { HeroAppearancePreset } from "../lib/HeroAppearance";

export type BossAbilityUsage = "HERO_ONLY" | "FARM_AND_HERO" | "ULTIMATE_COMBAT";
export type BossPlaystyle = "FARMER" | "GANKER" | "BRUISER";

export interface BossAbilityRule {
    readonly abilityName: string;
    readonly usage: BossAbilityUsage;
    readonly minManaRatioForFarm?: number;
    readonly minFarmTargets?: number;
    readonly maxCastDistance?: number;
}

export interface BossItemStep {
    readonly itemName: string;
    readonly goldCost: number;
}

export interface BossDefinition {
    readonly id: string;
    readonly unitName: string;
    readonly modelScaleMin: number;
    readonly modelScaleMax: number;
    readonly appearance?: HeroAppearancePreset;
    readonly styleAppearances?: Partial<Record<BossPlaystyle, readonly HeroAppearancePreset[]>>;
    readonly coreItemName: string;
    readonly grantedAbilityName: string;
    readonly ownerHeroName: string;
    readonly abilities: readonly string[];
    readonly abilityUpgradeOrder: readonly string[];
    readonly abilityRules: readonly BossAbilityRule[];
    readonly itemBuilds: readonly (readonly BossItemStep[])[];
    readonly baseScoreReward: number;
    readonly maxScoreReward: number;
    readonly destroyCoreScoreBonus: number;
}

export const EVO_BOSSES_CATALOG: readonly BossDefinition[] = [
    {
        id: "evo_boss_chaos_knight",
        unitName: "npc_dota_hero_chaos_knight",
        modelScaleMin: 0.95,
        modelScaleMax: 1.25,
        coreItemName: "item_evo_boss_core_alpha",
        grantedAbilityName: "chaos_knight_reality_rift",
        ownerHeroName: "npc_dota_hero_chaos_knight",
        abilities: [
            "chaos_knight_chaos_bolt",
            "chaos_knight_reality_rift",
            "chaos_knight_chaos_strike",
            "chaos_knight_phantasm",
        ],
        abilityUpgradeOrder: [
            "chaos_knight_reality_rift",
            "chaos_knight_chaos_bolt",
            "chaos_knight_chaos_strike",
        ],
        abilityRules: [
            {
                abilityName: "chaos_knight_chaos_bolt",
                usage: "HERO_ONLY",
                maxCastDistance: 525,
            },
            {
                abilityName: "chaos_knight_reality_rift",
                usage: "HERO_ONLY",
                maxCastDistance: 650,
            },
            {
                abilityName: "chaos_knight_phantasm",
                usage: "ULTIMATE_COMBAT",
                maxCastDistance: 750,
            },
        ],
        itemBuilds: [
            [
                { itemName: "item_phase_boots", goldCost: 1500 },
                { itemName: "item_sange_and_yasha", goldCost: 4100 },
                { itemName: "item_black_king_bar", goldCost: 4050 },
                { itemName: "item_heart", goldCost: 5200 },
                { itemName: "item_assault", goldCost: 5125 },
                { itemName: "item_satanic", goldCost: 5050 },
            ],
            [
                { itemName: "item_phase_boots", goldCost: 1500 },
                { itemName: "item_blink", goldCost: 2250 },
                { itemName: "item_echo_sabre", goldCost: 2700 },
                { itemName: "item_black_king_bar", goldCost: 4050 },
                { itemName: "item_skadi", goldCost: 5300 },
                { itemName: "item_abyssal_blade", goldCost: 6250 },
            ],
        ],
        baseScoreReward: 50,
        maxScoreReward: 125,
        destroyCoreScoreBonus: 15,
    },
    {
        id: "evo_boss_nevermore",
        unitName: "npc_dota_hero_nevermore",
        modelScaleMin: 0.95,
        modelScaleMax: 1.25,
        coreItemName: "item_evo_boss_core_beta",
        grantedAbilityName: "nevermore_requiem",
        ownerHeroName: "npc_dota_hero_nevermore",
        abilities: [
            "nevermore_shadowraze1",
            "nevermore_shadowraze2",
            "nevermore_shadowraze3",
            "nevermore_necromastery",
            "nevermore_dark_lord",
            "nevermore_requiem",
        ],
        abilityUpgradeOrder: [
            "nevermore_shadowraze1",
            "nevermore_necromastery",
            "nevermore_dark_lord",
        ],
        abilityRules: [
            {
                abilityName: "nevermore_shadowraze1",
                usage: "FARM_AND_HERO",
                minManaRatioForFarm: 0.42,
                minFarmTargets: 2,
                maxCastDistance: 335,
            },
            {
                abilityName: "nevermore_shadowraze2",
                usage: "FARM_AND_HERO",
                minManaRatioForFarm: 0.42,
                minFarmTargets: 2,
                maxCastDistance: 585,
            },
            {
                abilityName: "nevermore_shadowraze3",
                usage: "FARM_AND_HERO",
                minManaRatioForFarm: 0.42,
                minFarmTargets: 2,
                maxCastDistance: 835,
            },
            {
                abilityName: "nevermore_requiem",
                usage: "ULTIMATE_COMBAT",
                maxCastDistance: 420,
            },
        ],
        itemBuilds: [
            [
                { itemName: "item_power_treads", goldCost: 1400 },
                { itemName: "item_dragon_lance", goldCost: 1900 },
                { itemName: "item_black_king_bar", goldCost: 4050 },
                { itemName: "item_hurricane_pike", goldCost: 2550 },
                { itemName: "item_skadi", goldCost: 5300 },
                { itemName: "item_satanic", goldCost: 5050 },
            ],
            [
                { itemName: "item_power_treads", goldCost: 1400 },
                { itemName: "item_blink", goldCost: 2250 },
                { itemName: "item_cyclone", goldCost: 2725 },
                { itemName: "item_black_king_bar", goldCost: 4050 },
                { itemName: "item_shivas_guard", goldCost: 5175 },
                { itemName: "item_octarine_core", goldCost: 4800 },
            ],
        ],
        baseScoreReward: 50,
        maxScoreReward: 125,
        destroyCoreScoreBonus: 15,
    },
];

export function getBossDefinition(bossId: string): BossDefinition | undefined {
    for (const boss of EVO_BOSSES_CATALOG) {
        if (boss.id === bossId) {
            return boss;
        }
    }
    return undefined;
}

export function getBossDefinitionByCoreItem(coreItemName: string): BossDefinition | undefined {
    for (const boss of EVO_BOSSES_CATALOG) {
        if (boss.coreItemName === coreItemName) {
            return boss;
        }
    }
    return undefined;
}
