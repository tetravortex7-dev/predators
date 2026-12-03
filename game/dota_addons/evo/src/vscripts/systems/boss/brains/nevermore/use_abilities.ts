import { distance2D } from "../../boss_types";

function castNoTarget(unit: CDOTA_BaseNPC, ability: CDOTABaseAbility): boolean {
    ExecuteOrderFromTable({
        UnitIndex: unit.entindex(),
        OrderType: UnitOrder.CAST_NO_TARGET,
        AbilityIndex: ability.entindex(),
        Queue: false,
    });
    return true;
}

function castTarget(unit: CDOTA_BaseNPC, ability: CDOTABaseAbility, target: CDOTA_BaseNPC): boolean {
    ExecuteOrderFromTable({
        UnitIndex: unit.entindex(),
        OrderType: UnitOrder.CAST_TARGET,
        TargetIndex: target.entindex(),
        AbilityIndex: ability.entindex(),
        Queue: false,
    });
    return true;
}

function isFacingTarget(unit: CDOTA_BaseNPC, targetPos: Vector, minDot: number = 0.88): boolean {
    const origin = unit.GetAbsOrigin();
    const dx = targetPos.x - origin.x;
    const dy = targetPos.y - origin.y;
    const len = Math.sqrt(dx * dx + dy * dy);
    if (len < 1) return true;
    const fwd = unit.GetForwardVector();
    const dot = (fwd.x * dx + fwd.y * dy) / len;
    return dot >= minDot;
}

function pickRazeForDistance(unit: CDOTA_BaseNPC, dist: number): CDOTABaseAbility | undefined {
    const candidates: { name: string; min: number; max: number }[] = [
        { name: "nevermore_shadowraze1", min: 0, max: 335 },
        { name: "nevermore_shadowraze2", min: 270, max: 585 },
        { name: "nevermore_shadowraze3", min: 510, max: 835 },
    ];
    for (const entry of candidates) {
        if (dist < entry.min || dist > entry.max) continue;
        const ab = unit.FindAbilityByName(entry.name);
        if (ab && !ab.IsNull() && ab.GetLevel() > 0 && ab.IsFullyCastable()) {
            return ab;
        }
    }
    return undefined;
}

function tryPopBkbBeforeRequiem(unit: CDOTA_BaseNPC): void {
    const bkb =
        unit.FindItemInInventory("item_evo_grand_cross") ??
        unit.FindItemInInventory("item_black_king_bar");
    if (bkb && !bkb.IsNull() && bkb.IsFullyCastable()) {
        castNoTarget(unit, bkb);
    }
}

export function useNevermoreCombatAbilities(
    unit: CDOTA_BaseNPC,
    target: CDOTA_BaseNPC,
    nearbyHeroes: readonly CDOTA_BaseNPC[],
    inCourage: boolean
): boolean {
    const origin = unit.GetAbsOrigin();
    const targetPos = target.GetAbsOrigin();
    const dist = distance2D(origin, targetPos);
    const hpRatio = unit.GetHealthPercent() / 100;

    const requiem = unit.FindAbilityByName("nevermore_requiem");
    const requiemReady = !!(requiem && !requiem.IsNull() && requiem.GetLevel() > 0 && requiem.IsFullyCastable());

    if (requiemReady && target.HasModifier("modifier_eul_cyclone")) {
        const mod = target.FindModifierByName("modifier_eul_cyclone");
        const remaining = mod && !mod.IsNull() ? mod.GetRemainingTime() : 0;
        if (dist <= 200 && remaining > 0.25 && remaining <= 1.75) {
            tryPopBkbBeforeRequiem(unit);
            return castNoTarget(unit, requiem!);
        }
        return false;
    }

    const eul = unit.FindItemInInventory("item_cyclone");
    if (
        requiemReady &&
        eul &&
        !eul.IsNull() &&
        eul.IsFullyCastable() &&
        dist <= 560 &&
        !target.IsMagicImmune() &&
        !target.IsInvulnerable()
    ) {
        return castTarget(unit, eul, target);
    }

    if (requiemReady) {
        const closeCluster = nearbyHeroes.filter(
            (h) => h && !h.IsNull() && IsValidEntity(h) && h.IsAlive() && distance2D(origin, h.GetAbsOrigin()) <= 420
        ).length;
        const shouldCommit =
            closeCluster >= 2 ||
            (dist <= 260 && (inCourage || hpRatio <= 0.72 || target.GetHealthPercent() >= 40));
        if (shouldCommit) {
            tryPopBkbBeforeRequiem(unit);
            return castNoTarget(unit, requiem!);
        }
    }

    const raze = pickRazeForDistance(unit, dist);
    if (raze && !target.IsMagicImmune() && !target.IsInvulnerable()) {
        if (isFacingTarget(unit, targetPos)) {
            return castNoTarget(unit, raze);
        }
        unit.FaceTowards(targetPos);
        ExecuteOrderFromTable({
            UnitIndex: unit.entindex(),
            OrderType: UnitOrder.ATTACK_TARGET,
            TargetIndex: target.entindex(),
            Queue: false,
        });
        return true;
    }

    return false;
}

export function useNevermoreFarmAbilities(
    unit: CDOTA_BaseNPC,
    targetCreep: CDOTA_BaseNPC,
    nearbyCreeps: readonly CDOTA_BaseNPC[]
): boolean {
    const maxMana = Math.max(1, unit.GetMaxMana());
    if (unit.GetMana() / maxMana < 0.42) return false;
    if (nearbyCreeps.length < 2 && targetCreep.GetMaxHealth() < 650) return false;

    const targetPos = targetCreep.GetAbsOrigin();
    const dist = distance2D(unit.GetAbsOrigin(), targetPos);
    const raze = pickRazeForDistance(unit, dist);
    if (!raze) return false;

    if (!isFacingTarget(unit, targetPos, 0.85)) {
        unit.FaceTowards(targetPos);
        return false;
    }
    return castNoTarget(unit, raze);
}
