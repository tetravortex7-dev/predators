import { BossPlaystyle } from "../../../../data/bosses_catalog";
import { ActiveBossRuntime, distance2D } from "../../boss_types";
import { BossBrain, BossBrainContext } from "../boss_brain_types";
import { useNevermoreCombatAbilities, useNevermoreFarmAbilities } from "./use_abilities";

const SF_MAGIC_ITEMS: readonly string[] = [
    "item_cyclone",
    "item_shivas_guard",
    "item_evo_archmages_staff",
    "item_evo_aether_blink",
    "item_octarine_core",
];

const SF_MAGIC_TALENTS: ReadonlySet<string> = new Set([
    "special_bonus_unique_nevermore_7",
    "special_bonus_unique_nevermore_frenzy_heal_per_soul",
    "special_bonus_unique_nevermore_6",
    "special_bonus_unique_nevermore_frenzy_castspeed",
]);

const SF_PHYS_TALENTS: ReadonlySet<string> = new Set([
    "special_bonus_unique_nevermore_frenzy_max_collection_count",
    "special_bonus_unique_nevermore_3",
    "special_bonus_unique_nevermore_1",
    "special_bonus_unique_nevermore_raze_procsattacks",
]);

function isNevermoreMagicBuild(runtime: ActiveBossRuntime | undefined, hero: CDOTA_BaseNPC_Hero): boolean {
    if (runtime?.playstyle === "GANKER") return true;
    for (const itemName of SF_MAGIC_ITEMS) {
        if (hero.FindItemInInventory(itemName) !== undefined) return true;
    }
    return false;
}

function getNecromasterySouls(unit: CDOTA_BaseNPC): number {
    const mod = unit.FindModifierByName("modifier_nevermore_necromastery");
    return mod && !mod.IsNull() ? mod.GetStackCount() : 0;
}

function positionUnderCyclonedHero(ctx: BossBrainContext): void {
    const { unit, origin, nearbyHeroes } = ctx;
    const requiem = unit.FindAbilityByName("nevermore_requiem");
    if (!requiem || requiem.IsNull() || requiem.GetLevel() <= 0 || !requiem.IsFullyCastable()) return;

    for (const hero of nearbyHeroes) {
        if (!hero || hero.IsNull() || !IsValidEntity(hero) || !hero.IsAlive()) continue;
        const mod = hero.FindModifierByName("modifier_eul_cyclone");
        if (!mod || mod.IsNull()) continue;
        const remaining = mod.GetRemainingTime();
        const heroPos = hero.GetAbsOrigin();
        const dist = distance2D(origin, heroPos);
        if (dist > 95 && remaining > 0.9) {
            ExecuteOrderFromTable({
                UnitIndex: unit.entindex(),
                OrderType: UnitOrder.MOVE_TO_POSITION,
                Position: heroPos,
                Queue: false,
            });
            return;
        }
        if (dist <= 200 && remaining > 0.25 && remaining <= 1.75) {
            ExecuteOrderFromTable({
                UnitIndex: unit.entindex(),
                OrderType: UnitOrder.CAST_NO_TARGET,
                AbilityIndex: requiem.entindex(),
                Queue: false,
            });
            return;
        }
    }
}

export const NEVERMORE_BOSS_BRAIN: BossBrain = {
    bossId: "evo_boss_nevermore",

    resolvePlaystyle(
        runtime: ActiveBossRuntime,
        unit: CDOTA_BaseNPC,
        _now: number,
        suggested: BossPlaystyle
    ): BossPlaystyle {
        if (runtime.inCourage) return "BRUISER";
        const souls = getNecromasterySouls(unit);
        if (souls < 12 && runtime.nextItemIndex < 3) {
            return "FARMER";
        }
        if (souls >= 18 && suggested === "FARMER" && unit.GetHealthPercent() >= 70) {
            return "GANKER";
        }
        return suggested;
    },

    scoreHeroTarget(
        _runtime: ActiveBossRuntime,
        _unit: CDOTA_BaseNPC,
        hero: CDOTA_BaseNPC,
        dist: number
    ): number {
        let bonus = 0;
        if (dist >= 180 && dist <= 780) bonus += 25;
        if (hero.GetHealthPercent() <= 45) bonus += 35;
        if (hero.HasModifier("modifier_eul_cyclone")) bonus += 80;
        return bonus;
    },

    getPreferredEngageRange(runtime: ActiveBossRuntime, unit: CDOTA_BaseNPC): number {
        const requiem = unit.FindAbilityByName("nevermore_requiem");
        const requiemReady = !!(requiem && !requiem.IsNull() && requiem.GetLevel() > 0 && requiem.IsFullyCastable());
        if (requiemReady && (runtime.playstyle === "GANKER" || runtime.inCourage)) {
            return 280;
        }
        return 490;
    },

    chooseTalent(
        runtime: ActiveBossRuntime | undefined,
        hero: CDOTA_BaseNPC_Hero,
        _tier: number,
        left: CDOTABaseAbility,
        right: CDOTABaseAbility
    ): CDOTABaseAbility | undefined {
        const preferred = isNevermoreMagicBuild(runtime, hero) ? SF_MAGIC_TALENTS : SF_PHYS_TALENTS;
        if (preferred.has(left.GetAbilityName())) return left;
        if (preferred.has(right.GetAbilityName())) return right;
        return undefined;
    },

    useCombatAbilities(
        unit: CDOTA_BaseNPC,
        target: CDOTA_BaseNPC,
        nearbyHeroes: readonly CDOTA_BaseNPC[],
        inCourage: boolean
    ): boolean {
        return useNevermoreCombatAbilities(unit, target, nearbyHeroes, inCourage);
    },

    useFarmAbilities(
        unit: CDOTA_BaseNPC,
        targetCreep: CDOTA_BaseNPC,
        nearbyCreeps: readonly CDOTA_BaseNPC[]
    ): boolean {
        return useNevermoreFarmAbilities(unit, targetCreep, nearbyCreeps);
    },

    onPostTick(ctx: BossBrainContext): void {
        positionUnderCyclonedHero(ctx);
    },
};
