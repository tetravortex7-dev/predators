import {
    DamageContext,
    DamagePostModifier,
    DamageScaleRule,
    getDamageRule,
    getGlobalDamagePostModifiers,
} from "../data/damage_rules";
import { computeModifiedDamage } from "./damage/damage_mitigation";

export type DamageGuardHook = (
    event: DamageFilterEvent,
    attacker: CDOTA_BaseNPC,
    victim: CDOTA_BaseNPC
) => boolean;

export type RawDamageHook = (
    event: DamageFilterEvent,
    attacker: CDOTA_BaseNPC,
    victim: CDOTA_BaseNPC,
    isItem: boolean,
    abilityName: string | undefined,
    inflictor: CDOTABaseAbility | undefined
) => void;

export class DamageFilterManager {
    private readonly guards: DamageGuardHook[] = [];
    private readonly rawHooks: RawDamageHook[] = [];
    private readonly postRuleHooks: RawDamageHook[] = [];
    private readonly postModifiers: DamagePostModifier[] = [];
    private readonly runtimeRules: Map<string, DamageScaleRule> = new Map();

    public init(): void {
        for (const hook of getGlobalDamagePostModifiers()) {
            this.postModifiers.push(hook);
        }
        const gameMode = GameRules.GetGameModeEntity();
        gameMode.SetDamageFilter((event) => this.onDamageFilter(event), this);
    }

    public registerGuard(guard: DamageGuardHook): void {
        this.guards.push(guard);
    }

    public registerRawHook(hook: RawDamageHook): void {
        this.rawHooks.push(hook);
    }

    public registerPostRuleHook(hook: RawDamageHook): void {
        this.postRuleHooks.push(hook);
    }

    public registerPostModifier(hook: DamagePostModifier): void {
        this.postModifiers.push(hook);
    }

    public registerRule(inflictorName: string, rule: DamageScaleRule): void {
        this.runtimeRules.set(inflictorName, rule);
    }

    public unregisterRule(inflictorName: string): void {
        this.runtimeRules.delete(inflictorName);
    }

    private onDamageFilter(event: DamageFilterEvent): boolean {
        if (event.entindex_attacker_const === undefined || event.entindex_victim_const === undefined) {
            return true;
        }

        const attacker = EntIndexToHScript(event.entindex_attacker_const);
        const victim = EntIndexToHScript(event.entindex_victim_const);
        if (!attacker || attacker.IsNull() || !IsValidEntity(attacker) || !attacker.IsBaseNPC()) {
            return true;
        }
        if (!victim || victim.IsNull() || !IsValidEntity(victim) || !victim.IsBaseNPC()) {
            return true;
        }

        for (const guard of this.guards) {
            if (!guard(event, attacker, victim)) {
                return false;
            }
        }
        if (event.damage <= 0) {
            return true;
        }

        let inflictor: CDOTABaseAbility | undefined;
        let abilityName: string | undefined;
        let isItem = false;
        const inflictorIndex = event.entindex_inflictor_const;
        if (inflictorIndex !== undefined) {
            const scriptEnt = EntIndexToHScript(inflictorIndex);
            if (scriptEnt && !scriptEnt.IsNull() && IsValidEntity(scriptEnt)) {
                const candidate = scriptEnt as unknown as {
                    GetAbilityName?: () => string;
                    IsItem?: () => boolean;
                };
                if (candidate.GetAbilityName !== undefined) {
                    inflictor = scriptEnt as unknown as CDOTABaseAbility;
                    abilityName = candidate.GetAbilityName();
                    isItem = candidate.IsItem !== undefined ? candidate.IsItem() : false;
                }
            }
        }

        for (const hook of this.rawHooks) {
            hook(event, attacker, victim, isItem, abilityName, inflictor);
        }
        if (event.damage <= 0) {
            event.damage = 0;
            return true;
        }

        if (abilityName !== undefined) {
            const rule = this.runtimeRules.get(abilityName) ?? getDamageRule(abilityName);
            const hasPostMods = this.postModifiers.length > 0;
            if (rule !== undefined || hasPostMods) {
                const level = inflictor ? Math.max(1, inflictor.GetLevel()) : 1;
                const ctx: DamageContext = {
                    attacker,
                    victim,
                    inflictor,
                    abilityName,
                    isItem,
                    damageType: event.damagetype_const as DamageTypes,
                    damage: event.damage,
                    level,
                };
                let nextDamage = rule ? computeModifiedDamage(ctx, rule) : event.damage;
                if (hasPostMods) {
                    for (const postMod of this.postModifiers) {
                        nextDamage = postMod(ctx, nextDamage);
                    }
                }
                event.damage = Math.max(0, nextDamage);
            }
        }

        if (event.damage > 0) {
            for (const hook of this.postRuleHooks) {
                hook(event, attacker, victim, isItem, abilityName, inflictor);
            }
            if (event.damage < 0) {
                event.damage = 0;
            }
        }

        return true;
    }
}
