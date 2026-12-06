export interface StaticBossSpawnSpec {
    readonly id: string;
    readonly unitName: string;
    readonly origin: readonly [number, number, number];
    readonly yaw: number;
    readonly isImmobile?: boolean;
    readonly aggroRadius?: number;
    readonly leashDistance?: number;
    readonly soundfile?: string;
    readonly scoreReward: number;
    readonly activeAbilities: readonly string[];
}

export const EVO_STATIC_BOSSES_CATALOG: readonly StaticBossSpawnSpec[] = [
    {
        id: "slarkling",
        unitName: "evo_static_boss_slarkling",
        origin: [320, 6144, 128.4],
        yaw: 315,
        soundfile: "soundevents/game_sounds_heroes/game_sounds_slark.vsndevts",
        scoreReward: 20,
        activeAbilities: [
            "slark_dark_pact",
            "slark_pounce",
            "slark_shadow_dance",
        ],
    },
    {
        id: "night_stalker",
        unitName: "evo_static_boss_night_stalker",
        origin: [1856, -3904, 128.1],
        yaw: 210,
        soundfile: "soundevents/game_sounds_heroes/game_sounds_nightstalker.vsndevts",
        scoreReward: 25,
        activeAbilities: [
            "night_stalker_void",
            "night_stalker_crippling_fear",
            "night_stalker_darkness",
        ],
    },
    {
        id: "doomling",
        unitName: "evo_static_boss_doomling",
        origin: [7936, -4224, 128],
        yaw: 120,
        soundfile: "soundevents/game_sounds_heroes/game_sounds_doombringer.vsndevts",
        scoreReward: 30,
        activeAbilities: [
            "doom_bringer_scorched_earth",
            "doom_bringer_infernal_blade",
            "doom_bringer_doom",
        ],
    },
    {
        id: "nevermore_magic",
        unitName: "evo_static_boss_nevermore_magic",
        origin: [-3072, -2368, 128.25],
        yaw: 45,
        soundfile: "soundevents/game_sounds_heroes/game_sounds_nevermore.vsndevts",
        scoreReward: 35,
        activeAbilities: [
            "nevermore_shadowraze1",
            "nevermore_shadowraze2",
            "nevermore_shadowraze3",
            "nevermore_requiem",
        ],
    },
    {
        id: "nevermore_physic",
        unitName: "evo_static_boss_nevermore_physic",
        origin: [3008, 1984, 128],
        yaw: 210,
        soundfile: "soundevents/game_sounds_heroes/game_sounds_nevermore.vsndevts",
        scoreReward: 35,
        activeAbilities: [
            "nevermore_shadowraze1",
            "nevermore_requiem",
        ],
    },
    {
        id: "sandking",
        unitName: "evo_static_boss_sandking",
        origin: [-5416.38, 54.22, 132],
        yaw: 330,
        soundfile: "soundevents/game_sounds_heroes/game_sounds_sandking.vsndevts",
        scoreReward: 40,
        activeAbilities: [
            "sandking_burrowstrike",
            "sandking_sand_storm",
            "sandking_epicenter",
        ],
    },
    {
        id: "bounty_huntling",
        unitName: "evo_static_boss_bounty_huntling",
        origin: [4864, -5200, 540],
        yaw: 0,
        soundfile: "soundevents/game_sounds_heroes/game_sounds_bounty_hunter.vsndevts",
        scoreReward: 45,
        activeAbilities: [
            "bounty_hunter_track",
            "bounty_hunter_shuriken_toss",
            "bounty_hunter_wind_walk",
        ],
    },
];

export function getStaticBossByUnitName(unitName: string): StaticBossSpawnSpec | undefined {
    for (const spec of EVO_STATIC_BOSSES_CATALOG) {
        if (spec.unitName === unitName) {
            return spec;
        }
    }
    return undefined;
}
