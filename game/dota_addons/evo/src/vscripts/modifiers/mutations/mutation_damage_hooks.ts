import { DamageFilterManager } from "../../systems/DamageFilterManager";
import { computeResistanceMultiplier } from "../../systems/damage/damage_mitigation";

const COLOSSUS_MAX_HP_BONUS_PCT = 0.04;
const CHITIN_CRIT_BASE_CHANCE = 25;
const CHITIN_CRIT_MAX_CHANCE = 45;
const CHITIN_CRIT_MULT = 1.65;
const APEX_HUNGER_GIANT_MULT = 1.15;

export function registerMutationDamageHooks(damageFilterManager: DamageFilterManager): void {
    damageFilterManager.registerRawHook((event, attacker, victim, isItem, abilityName, inflictor) => {
        if (attacker === victim || attacker.GetTeamNumber() === victim.GetTeamNumber()) return;
        if (event.damage <= 0 || abilityName === undefined || isItem) return;

        const flags = (event as DamageFilterEvent & { damage_flags?: number }).damage_flags ?? 0;
        if ((flags & DamageFlag.REFLECTION) !== 0) return;

        if (attacker.HasModifier("modifier_evo_mut_colossus")) {
            const resistFactor = computeResistanceMultiplier(
                victim,
                event.damagetype_const as DamageTypes,
                inflictor
            );
            event.damage += attacker.GetMaxHealth() * COLOSSUS_MAX_HP_BONUS_PCT * resistFactor;
        }
    });

    damageFilterManager.registerPostRuleHook((event, attacker, victim, isItem, abilityName) => {
        if (attacker === victim || attacker.GetTeamNumber() === victim.GetTeamNumber()) return;
        if (event.damage <= 0) return;

        const flags = (event as DamageFilterEvent & { damage_flags?: number }).damage_flags ?? 0;
        if ((flags & DamageFlag.REFLECTION) !== 0) return;

        if (attacker.HasModifier("modifier_evo_mut_apex_hunger") && victim.IsRealHero()) {
            const attackerTierMod = attacker.FindModifierByName("modifier_evo_hero_tier");
            const victimTierMod = victim.FindModifierByName("modifier_evo_hero_tier");
            const attackerTier = attackerTierMod ? attackerTierMod.GetStackCount() : 0;
            const victimTier = victimTierMod ? victimTierMod.GetStackCount() : 0;
            if (victim.GetLevel() > attacker.GetLevel() || victimTier > attackerTier) {
                event.damage *= APEX_HUNGER_GIANT_MULT;
            }
        }

        if (abilityName !== undefined && !isItem && attacker.HasModifier("modifier_evo_mut_chitin_crit")) {
            const intBonus = attacker.IsHero()
                ? Math.floor((attacker as CDOTA_BaseNPC_Hero).GetIntellect(false) * 0.1)
                : 0;
            const chance = Math.min(CHITIN_CRIT_MAX_CHANCE, CHITIN_CRIT_BASE_CHANCE + intBonus);
            if (RollPercentage(chance)) {
                event.damage *= CHITIN_CRIT_MULT;
                SendOverheadEventMessage(
                    undefined,
                    OverheadAlert.BONUS_SPELL_DAMAGE,
                    victim,
                    Math.round(event.damage),
                    undefined
                );
            }
        }
    });
}
