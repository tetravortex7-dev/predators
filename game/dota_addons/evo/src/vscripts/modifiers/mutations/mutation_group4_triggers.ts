import { BaseModifier, dotaModifierFunction, registerModifier } from "../../lib/dota_ts_adapter";

const GROUP4_SCRIPT = "modifiers/mutations/mutation_group4_triggers";

export const GROUP4_MUTATION_MODIFIERS: readonly string[] = [
    "modifier_evo_mut_colossus_shield",
    "modifier_evo_mut_colossus_barrier",
    "modifier_evo_mut_adaptive_carapace",
    "modifier_evo_mut_adaptive_phys",
    "modifier_evo_mut_adaptive_magic",
    "modifier_evo_mut_chain_detonation",
    "modifier_evo_mut_aftermath_burst",
];

export function linkGroup4MutationModifiers(): void {
    for (const modName of GROUP4_MUTATION_MODIFIERS) {
        LinkLuaModifier(modName, GROUP4_SCRIPT, LuaModifierMotionType.NONE);
    }
}

class BaseGroup4PermanentModifier extends BaseModifier {
    public IsHidden(): boolean {
        return false;
    }

    public IsDebuff(): boolean {
        return false;
    }

    public IsPurgable(): boolean {
        return false;
    }

    public RemoveOnDeath(): boolean {
        return false;
    }

    public GetAttributes(): ModifierAttribute {
        return ModifierAttribute.PERMANENT;
    }
}

@registerModifier("modifier_evo_mut_colossus_shield")
export class modifier_evo_mut_colossus_shield extends BaseGroup4PermanentModifier {
    private nextReadyTime!: number;
    private cooldownSeconds!: number;

    public GetTexture(): string {
        return "abaddon_aphotic_shield";
    }

    public OnCreated(): void {
        this.nextReadyTime = 0;
        this.cooldownSeconds = 5.0;
        if (!IsServer()) return;
        this.StartIntervalThink(0.2);
    }

    public OnRefresh(): void {
        this.cooldownSeconds = 5.0;
    }

    public OnIntervalThink(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!parent || parent.IsNull() || !parent.IsAlive() || parent.IsIllusion()) return;

        const now = GameRules.GetDOTATime(false, false);
        if (now < (this.nextReadyTime ?? 0)) return;

        const enemies = FindUnitsInRadius(
            parent.GetTeamNumber(),
            parent.GetAbsOrigin(),
            undefined,
            1400,
            UnitTargetTeam.ENEMY,
            UnitTargetType.HERO,
            UnitTargetFlags.NONE,
            FindOrder.ANY,
            false
        );

        for (const enemy of enemies) {
            if (!enemy || enemy.IsNull() || !enemy.IsAlive()) continue;
            if (!enemy.IsStunned() && !enemy.IsRooted() && !enemy.IsSilenced() && !enemy.IsTaunted()) {
                continue;
            }
            const mods = enemy.FindAllModifiers();
            let causedByParent = false;
            for (const m of mods) {
                if (m && !m.IsNull() && m.IsDebuff() && m.GetCaster() === parent) {
                    causedByParent = true;
                    break;
                }
            }
            if (causedByParent) {
                this.nextReadyTime = now + (this.cooldownSeconds ?? 5.0);
                const shieldValue = Math.max(100, Math.round(parent.GetMaxHealth() * 0.12));
                parent.AddNewModifier(parent, undefined, "modifier_evo_mut_colossus_barrier", {
                    duration: 4.0,
                    shield: shieldValue,
                });
                EmitSoundOn("Hero_Abaddon.AphoticShield.Cast", parent);
                break;
            }
        }
    }
}

@registerModifier("modifier_evo_mut_colossus_barrier")
export class modifier_evo_mut_colossus_barrier extends BaseModifier {
    private maxBarrier!: number;
    private remainingBarrier!: number;

    public IsHidden(): boolean {
        return false;
    }

    public IsDebuff(): boolean {
        return false;
    }

    public IsPurgable(): boolean {
        return true;
    }

    public GetTexture(): string {
        return "abaddon_aphotic_shield";
    }

    public OnCreated(params: { shield?: number }): void {
        const val = Math.max(100, Math.round(params?.shield ?? 200));
        this.maxBarrier = val;
        this.remainingBarrier = val;
        if (!IsServer()) return;
        this.SetStackCount(val);
    }

    public OnRefresh(params: { shield?: number }): void {
        const val = Math.max(100, Math.round(params?.shield ?? 200));
        this.maxBarrier = Math.max(this.maxBarrier ?? val, val);
        this.remainingBarrier = Math.max(this.remainingBarrier ?? 0, val);
        if (!IsServer()) return;
        this.SetStackCount(Math.round(this.remainingBarrier));
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [dotaModifierFunction("MODIFIER_PROPERTY_INCOMING_DAMAGE_CONSTANT")];
    }

    public GetModifierIncomingDamageConstant(event: ModifierAttackEvent): number {
        if (IsClient()) {
            if (event.report_max) {
                return this.maxBarrier ?? this.GetStackCount();
            }
            return this.GetStackCount();
        }
        const rem = this.remainingBarrier ?? 0;
        if (rem <= 0 || event.damage <= 0) return 0;
        const absorbed = Math.min(rem, event.damage);
        this.remainingBarrier = rem - absorbed;
        this.SetStackCount(Math.max(0, Math.round(this.remainingBarrier)));
        if (this.remainingBarrier <= 0) {
            this.Destroy();
        }
        return -absorbed;
    }
}

@registerModifier("modifier_evo_mut_adaptive_carapace")
export class modifier_evo_mut_adaptive_carapace extends BaseGroup4PermanentModifier {
    private physAccum!: number;
    private magicAccum!: number;
    private windowResetTime!: number;

    public GetTexture(): string {
        return "morphling_morph_str";
    }

    public OnCreated(): void {
        this.physAccum = 0;
        this.magicAccum = 0;
        this.windowResetTime = 0;
    }

    public OnRefresh(): void {
        this.physAccum = this.physAccum ?? 0;
        this.magicAccum = this.magicAccum ?? 0;
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [dotaModifierFunction("MODIFIER_EVENT_ON_TAKEDAMAGE")];
    }

    public OnTakeDamage(event: ModifierInstanceEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!parent || parent.IsNull() || !parent.IsAlive() || parent.IsIllusion()) return;
        if (event.unit !== parent || event.attacker === parent || event.damage <= 0) return;

        const now = GameRules.GetDOTATime(false, false);
        if (now >= (this.windowResetTime ?? 0)) {
            this.physAccum = 0;
            this.magicAccum = 0;
            this.windowResetTime = now + 3.0;
        }

        const threshold = parent.GetMaxHealth() * 0.25;
        if (event.damage_type === DamageTypes.PHYSICAL) {
            this.physAccum = (this.physAccum ?? 0) + event.damage;
            if (this.physAccum >= threshold) {
                this.physAccum = 0;
                parent.AddNewModifier(parent, undefined, "modifier_evo_mut_adaptive_phys", { duration: 5.0 });
                EmitSoundOn("Item.CrimsonGuard.Cast", parent);
            }
        } else if (event.damage_type === DamageTypes.MAGICAL) {
            this.magicAccum = (this.magicAccum ?? 0) + event.damage;
            if (this.magicAccum >= threshold) {
                this.magicAccum = 0;
                parent.AddNewModifier(parent, undefined, "modifier_evo_mut_adaptive_magic", { duration: 5.0 });
                EmitSoundOn("DOTA_Item.Pipe.Activate", parent);
            }
        }
    }
}

@registerModifier("modifier_evo_mut_adaptive_phys")
export class modifier_evo_mut_adaptive_phys extends BaseModifier {
    public IsHidden(): boolean {
        return false;
    }

    public IsDebuff(): boolean {
        return false;
    }

    public IsPurgable(): boolean {
        return true;
    }

    public GetTexture(): string {
        return "sven_warcry";
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [dotaModifierFunction("MODIFIER_PROPERTY_INCOMING_PHYSICAL_DAMAGE_PERCENTAGE")];
    }

    public GetModifierIncomingPhysicalDamage_Percentage(): number {
        return -35;
    }
}

@registerModifier("modifier_evo_mut_adaptive_magic")
export class modifier_evo_mut_adaptive_magic extends BaseModifier {
    public IsHidden(): boolean {
        return false;
    }

    public IsDebuff(): boolean {
        return false;
    }

    public IsPurgable(): boolean {
        return true;
    }

    public GetTexture(): string {
        return "antimage_counterspell";
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [dotaModifierFunction("MODIFIER_PROPERTY_MAGICAL_RESISTANCE_BONUS")];
    }

    public GetModifierMagicalResistanceBonus(): number {
        return 35;
    }
}

@registerModifier("modifier_evo_mut_chain_detonation")
export class modifier_evo_mut_chain_detonation extends BaseGroup4PermanentModifier {
    private lastBurstTime!: number;
    private burstCountInTick!: number;

    public GetTexture(): string {
        return "sandking_caustic_finale";
    }

    public OnCreated(): void {
        this.lastBurstTime = 0;
        this.burstCountInTick = 0;
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [dotaModifierFunction("MODIFIER_EVENT_ON_DEATH")];
    }

    public OnDeath(event: ModifierInstanceEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!parent || parent.IsNull() || event.attacker !== parent || event.unit === parent) return;
        if (parent.IsIllusion()) return;

        const victim = event.unit;
        if (!victim || victim.IsNull() || victim.IsBuilding() || victim.IsIllusion()) return;
        if (victim.GetTeamNumber() === parent.GetTeamNumber()) return;

        const now = GameRules.GetDOTATime(false, false);
        if (now - (this.lastBurstTime ?? 0) > 0.1) {
            this.lastBurstTime = now;
            this.burstCountInTick = 0;
        }
        if ((this.burstCountInTick ?? 0) >= 8) return;
        this.burstCountInTick = (this.burstCountInTick ?? 0) + 1;

        const pos = victim.GetAbsOrigin();
        const blastDmg = Math.min(900, victim.GetMaxHealth() * 0.18);
        const enemies = FindUnitsInRadius(
            parent.GetTeamNumber(),
            pos,
            undefined,
            350,
            UnitTargetTeam.ENEMY,
            UnitTargetType.HERO | UnitTargetType.BASIC,
            UnitTargetFlags.NONE,
            FindOrder.ANY,
            false
        );

        for (const enemy of enemies) {
            if (!enemy || enemy.IsNull() || !enemy.IsAlive() || enemy === victim) continue;
            ApplyDamage({
                victim: enemy,
                attacker: parent,
                damage: blastDmg,
                damage_type: DamageTypes.MAGICAL,
                damage_flags: DamageFlag.NO_SPELL_AMPLIFICATION,
            });
        }

        const pfx = ParticleManager.CreateParticle(
            "particles/units/heroes/hero_lina/lina_spell_light_strike_array.vpcf",
            ParticleAttachment.WORLDORIGIN,
            undefined
        );
        ParticleManager.SetParticleControl(pfx, 0, pos);
        ParticleManager.SetParticleControl(pfx, 1, Vector(350, 1, 1));
        ParticleManager.ReleaseParticleIndex(pfx);
        EmitSoundOnLocationWithCaster(pos, "Ability.LightStrikeArray", parent);
    }
}

@registerModifier("modifier_evo_mut_aftermath_burst")
export class modifier_evo_mut_aftermath_burst extends BaseGroup4PermanentModifier {
    public GetTexture(): string {
        return "techies_suicide";
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [dotaModifierFunction("MODIFIER_EVENT_ON_DEATH")];
    }

    public OnDeath(event: ModifierInstanceEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!parent || parent.IsNull() || event.unit !== parent) return;
        if (parent.IsIllusion() || parent.IsReincarnating()) return;

        const deathPos = parent.GetAbsOrigin();
        const team = parent.GetTeamNumber();

        GameRules.GetGameModeEntity().SetContextThink(
            DoUniqueString("EvoAftermathBurst"),
            () => {
                if (!parent || parent.IsNull()) return undefined;
                const enemies = FindUnitsInRadius(
                    team,
                    deathPos,
                    undefined,
                    425,
                    UnitTargetTeam.ENEMY,
                    UnitTargetType.HERO | UnitTargetType.BASIC,
                    UnitTargetFlags.NONE,
                    FindOrder.ANY,
                    false
                );
                let killedHero = false;
                for (const enemy of enemies) {
                    if (!enemy || enemy.IsNull() || !enemy.IsAlive()) continue;
                    const wasHero = enemy.IsRealHero();
                    const dmg = Math.min(1200, enemy.GetMaxHealth() * 0.2);
                    ApplyDamage({
                        victim: enemy,
                        attacker: parent,
                        damage: dmg,
                        damage_type: DamageTypes.PURE,
                        damage_flags: DamageFlag.NO_SPELL_AMPLIFICATION,
                    });
                    if (wasHero && !enemy.IsAlive()) {
                        killedHero = true;
                    }
                }
                if (killedHero && parent.IsHero() && !parent.IsAlive()) {
                    const hero = parent as CDOTA_BaseNPC_Hero;
                    const rem = hero.GetTimeUntilRespawn();
                    if (rem > 2) {
                        hero.SetTimeUntilRespawn(Math.max(1, rem * 0.5));
                    }
                }
                const pfx = ParticleManager.CreateParticle(
                    "particles/units/heroes/hero_lina/lina_spell_light_strike_array.vpcf",
                    ParticleAttachment.WORLDORIGIN,
                    undefined
                );
                ParticleManager.SetParticleControl(pfx, 0, deathPos);
                ParticleManager.SetParticleControl(pfx, 1, Vector(425, 1, 1));
                ParticleManager.ReleaseParticleIndex(pfx);
                EmitSoundOnLocationWithCaster(deathPos, "Hero_Nevermore.RequiemOfSouls", parent);
                return undefined;
            },
            1.0
        );
    }
}
