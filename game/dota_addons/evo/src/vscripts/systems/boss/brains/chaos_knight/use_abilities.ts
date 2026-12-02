import { distance2D } from "../../boss_types";

function hasPurgableDebuff(unit: CDOTA_BaseNPC): boolean {
    if (unit.IsRooted() || unit.IsDisarmed()) return true;
    const mods = unit.FindAllModifiers();
    for (const mod of mods) {
        if (!mod || mod.IsNull()) continue;
        if (mod.IsDebuff() && mod.GetRemainingTime() >= 1.2) {
            return true;
        }
    }
    return false;
}

function castTargetAbility(unit: CDOTA_BaseNPC, ability: CDOTABaseAbility, target: CDOTA_BaseNPC): boolean {
    ExecuteOrderFromTable({
        UnitIndex: unit.entindex(),
        OrderType: UnitOrder.CAST_TARGET,
        TargetIndex: target.entindex(),
        AbilityIndex: ability.entindex(),
        Queue: false,
    });
    return true;
}

function castNoTargetAbility(unit: CDOTA_BaseNPC, ability: CDOTABaseAbility): boolean {
    ExecuteOrderFromTable({
        UnitIndex: unit.entindex(),
        OrderType: UnitOrder.CAST_NO_TARGET,
        AbilityIndex: ability.entindex(),
        Queue: false,
    });
    return true;
}

export function useChaosKnightCombatAbilities(
    unit: CDOTA_BaseNPC,
    target: CDOTA_BaseNPC,
    nearbyHeroes: readonly CDOTA_BaseNPC[],
    inCourage: boolean
): boolean {
    const origin = unit.GetAbsOrigin();
    const hpRatio = unit.GetHealthPercent() / 100;

    const bolt = unit.FindAbilityByName("chaos_knight_chaos_bolt");
    const rift = unit.FindAbilityByName("chaos_knight_reality_rift");
    const phantasm = unit.FindAbilityByName("chaos_knight_phantasm");

    if (bolt && !bolt.IsNull() && bolt.GetLevel() > 0 && bolt.IsFullyCastable()) {
        const boltRange = Math.max(500, bolt.GetCastRange(origin, target));
        for (const hero of nearbyHeroes) {
            if (!hero || hero.IsNull() || !IsValidEntity(hero) || !hero.IsAlive()) continue;
            if (!unit.CanEntityBeSeenByMyTeam(hero)) continue;
            if (!hero.IsChanneling()) continue;
            if (distance2D(origin, hero.GetAbsOrigin()) <= boltRange) {
                return castTargetAbility(unit, bolt, hero);
            }
        }
    }

    const dist = distance2D(origin, target.GetAbsOrigin());

    if (phantasm && !phantasm.IsNull() && phantasm.GetLevel() > 0 && phantasm.IsFullyCastable()) {
        const shouldDispel = hasPurgableDebuff(unit) && dist <= 900;
        const shouldCommit =
            dist <= 750 &&
            (inCourage || nearbyHeroes.length >= 2 || hpRatio <= 0.85 || target.GetHealthPercent() >= 35);
        if (shouldDispel || shouldCommit) {
            return castNoTargetAbility(unit, phantasm);
        }
    }

    if (rift && !rift.IsNull() && rift.GetLevel() > 0 && rift.IsFullyCastable()) {
        const riftRange = Math.max(550, rift.GetCastRange(origin, target));
        if (dist <= riftRange && dist >= 160) {
            return castTargetAbility(unit, rift, target);
        }
    }

    if (bolt && !bolt.IsNull() && bolt.GetLevel() > 0 && bolt.IsFullyCastable()) {
        const boltRange = Math.max(500, bolt.GetCastRange(origin, target));
        const alreadyDisabled = target.IsStunned() || target.IsHexed();
        const finishingBlow = target.GetHealthPercent() <= 25;
        if (dist <= boltRange && (!alreadyDisabled || finishingBlow)) {
            return castTargetAbility(unit, bolt, target);
        }
    }

    return false;
}

export function useChaosKnightFarmAbilities(
    unit: CDOTA_BaseNPC,
    targetCreep: CDOTA_BaseNPC,
    nearbyCreeps: readonly CDOTA_BaseNPC[]
): boolean {
    const maxMana = Math.max(1, unit.GetMaxMana());
    if (unit.GetMana() / maxMana < 0.72) return false;

    const rift = unit.FindAbilityByName("chaos_knight_reality_rift");
    if (!rift || rift.IsNull() || rift.GetLevel() <= 0 || !rift.IsFullyCastable()) return false;

    const origin = unit.GetAbsOrigin();
    const dist = distance2D(origin, targetCreep.GetAbsOrigin());
    if (dist < 220 || dist > 600) return false;
    if (targetCreep.GetMaxHealth() < 700 && nearbyCreeps.length < 3) return false;

    return castTargetAbility(unit, rift, targetCreep);
}
