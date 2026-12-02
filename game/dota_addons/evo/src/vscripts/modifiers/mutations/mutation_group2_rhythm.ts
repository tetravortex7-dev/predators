import { BaseModifier, dotaModifierFunction, registerModifier } from "../../lib/dota_ts_adapter";

const GROUP2_SCRIPT = "modifiers/mutations/mutation_group2_rhythm";

export const GROUP2_MUTATION_MODIFIERS: readonly string[] = [
    "modifier_evo_mut_mystic_pulse",
    "modifier_evo_mut_chitin_crit",
    "modifier_evo_mut_blade_resonance",
    "modifier_evo_mut_blade_resonance_ready",
    "modifier_evo_mut_double_helix",
];

export function linkGroup2MutationModifiers(): void {
    for (const modName of GROUP2_MUTATION_MODIFIERS) {
        LinkLuaModifier(modName, GROUP2_SCRIPT, LuaModifierMotionType.NONE);
    }
}

class BaseGroup2PermanentModifier extends BaseModifier {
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

@registerModifier("modifier_evo_mut_mystic_pulse")
export class modifier_evo_mut_mystic_pulse extends BaseGroup2PermanentModifier {
    private basicReduction!: number;
    private ultReduction!: number;

    public GetTexture(): string {
        return "antimage_mana_break";
    }

    public OnCreated(): void {
        this.basicReduction = 0.45;
        this.ultReduction = 0.25;
    }

    public OnRefresh(): void {
        this.basicReduction = 0.45;
        this.ultReduction = 0.25;
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [dotaModifierFunction("MODIFIER_EVENT_ON_ATTACK_LANDED")];
    }

    public OnAttackLanded(event: ModifierAttackEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!parent || parent.IsNull() || event.attacker !== parent) return;
        if (parent.IsIllusion() || !parent.IsAlive()) return;

        const target = event.target;
        if (!target || target.IsNull() || target.IsBuilding() || target.GetTeamNumber() === parent.GetTeamNumber()) {
            return;
        }

        const basicDelta = this.basicReduction ?? 0.45;
        const ultDelta = this.ultReduction ?? 0.25;
        const count = Math.min(8, parent.GetAbilityCount());
        for (let i = 0; i < count; i++) {
            const ab = parent.GetAbilityByIndex(i);
            if (!ab || ab.IsNull() || ab.IsHidden() || ab.GetLevel() <= 0 || ab.IsPassive() || ab.IsToggle()) {
                continue;
            }
            const rem = ab.GetCooldownTimeRemaining();
            if (rem <= 0) continue;
            const delta = ab.GetAbilityType() === AbilityTypes.ULTIMATE ? ultDelta : basicDelta;
            const nextCd = rem - delta;
            ab.EndCooldown();
            if (nextCd > 0.05) {
                ab.StartCooldown(nextCd);
            }
        }
    }
}

@registerModifier("modifier_evo_mut_chitin_crit")
export class modifier_evo_mut_chitin_crit extends BaseGroup2PermanentModifier {
    public GetTexture(): string {
        return "nyx_assassin_spiked_carapace";
    }
}

@registerModifier("modifier_evo_mut_blade_resonance")
export class modifier_evo_mut_blade_resonance extends BaseGroup2PermanentModifier {
    private buffDuration!: number;

    public GetTexture(): string {
        return "void_spirit_astral_step";
    }

    public OnCreated(): void {
        this.buffDuration = 4.0;
    }

    public OnRefresh(): void {
        this.buffDuration = 4.0;
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [dotaModifierFunction("MODIFIER_EVENT_ON_ABILITY_EXECUTED")];
    }

    public OnAbilityExecuted(event: ModifierAbilityEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!parent || parent.IsNull() || event.unit !== parent) return;
        if (parent.IsIllusion() || !parent.IsAlive()) return;
        const ability = event.ability;
        if (!ability || ability.IsNull() || ability.IsItem() || ability.IsToggle()) return;

        parent.AddNewModifier(parent, undefined, "modifier_evo_mut_blade_resonance_ready", {
            duration: this.buffDuration ?? 4.0,
        });
    }
}

@registerModifier("modifier_evo_mut_blade_resonance_ready")
export class modifier_evo_mut_blade_resonance_ready extends BaseModifier {
    private aoeRadius!: number;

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
        return "void_spirit_astral_step";
    }

    public OnCreated(): void {
        this.aoeRadius = 260;
    }

    public OnRefresh(): void {
        this.aoeRadius = 260;
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_ATTACK_RANGE_BONUS"),
            dotaModifierFunction("MODIFIER_EVENT_ON_ATTACK_LANDED"),
        ];
    }

    public GetModifierAttackRangeBonus(): number {
        return 100;
    }

    public OnAttackLanded(event: ModifierAttackEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!parent || parent.IsNull() || event.attacker !== parent) return;
        const target = event.target;
        if (!target || target.IsNull() || target.IsBuilding() || target.GetTeamNumber() === parent.GetTeamNumber()) {
            return;
        }

        const primaryStat = parent.IsHero() ? (parent as CDOTA_BaseNPC_Hero).GetPrimaryStatValue() : 60;
        const bonusDamage = Math.max(40, primaryStat);
        const targetPos = target.GetAbsOrigin();

        const enemies = FindUnitsInRadius(
            parent.GetTeamNumber(),
            targetPos,
            undefined,
            this.aoeRadius ?? 260,
            UnitTargetTeam.ENEMY,
            UnitTargetType.HERO | UnitTargetType.BASIC,
            UnitTargetFlags.NONE,
            FindOrder.ANY,
            false
        );

        for (const enemy of enemies) {
            if (!enemy || enemy.IsNull() || !enemy.IsAlive()) continue;
            ApplyDamage({
                victim: enemy,
                attacker: parent,
                damage: bonusDamage,
                damage_type: DamageTypes.MAGICAL,
                damage_flags: DamageFlag.NO_SPELL_AMPLIFICATION,
            });
        }

        const pfx = ParticleManager.CreateParticle(
            "particles/items_fx/ethereal_blade_explosion.vpcf",
            ParticleAttachment.WORLDORIGIN,
            undefined
        );
        ParticleManager.SetParticleControl(pfx, 0, targetPos);
        ParticleManager.ReleaseParticleIndex(pfx);
        EmitSoundOn("DOTA_Item.EtherealBlade.Target", target);

        this.Destroy();
    }
}

@registerModifier("modifier_evo_mut_double_helix")
export class modifier_evo_mut_double_helix extends BaseGroup2PermanentModifier {
    private cooldownSeconds!: number;
    private echoRatio!: number;
    private echoDelay!: number;
    private nextReadyTime!: number;
    private activeEchoAbility!: string;
    private echoWindowEnd!: number;
    private echoedTargets!: Set<EntityIndex>;

    public GetTexture(): string {
        return "ogre_magi_multicast";
    }

    public OnCreated(): void {
        this.cooldownSeconds = 10.0;
        this.echoRatio = 0.6;
        this.echoDelay = 0.35;
        this.nextReadyTime = 0;
        this.activeEchoAbility = "";
        this.echoWindowEnd = 0;
        this.echoedTargets = new Set();
    }

    public OnRefresh(): void {
        this.cooldownSeconds = 10.0;
        this.echoRatio = 0.6;
        this.echoDelay = 0.35;
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_EVENT_ON_ABILITY_EXECUTED"),
            dotaModifierFunction("MODIFIER_EVENT_ON_TAKEDAMAGE"),
        ];
    }

    public OnAbilityExecuted(event: ModifierAbilityEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!parent || parent.IsNull() || event.unit !== parent || parent.IsIllusion()) return;
        const ability = event.ability;
        if (!ability || ability.IsNull() || ability.IsItem() || ability.IsToggle()) return;
        if (ability.GetAbilityType() === AbilityTypes.ULTIMATE) return;

        const now = GameRules.GetDOTATime(false, false);
        if (now < (this.nextReadyTime ?? 0)) return;

        this.nextReadyTime = now + (this.cooldownSeconds ?? 10.0);
        this.activeEchoAbility = ability.GetAbilityName();
        this.echoWindowEnd = now + 0.8;
        this.echoedTargets = new Set();
    }

    public OnTakeDamage(event: ModifierInstanceEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!parent || parent.IsNull() || event.attacker !== parent || event.unit === parent) return;
        if (event.damage <= 0 || event.damage_category !== DamageCategory.SPELL) return;
        if ((event.damage_flags & DamageFlag.REFLECTION) !== 0) return;

        const inflictor = event.inflictor;
        if (!inflictor || inflictor.IsNull() || inflictor.GetAbilityName() !== this.activeEchoAbility) return;

        const now = GameRules.GetDOTATime(false, false);
        if (now > (this.echoWindowEnd ?? 0)) return;

        const victim = event.unit;
        if (!victim || victim.IsNull() || !victim.IsAlive() || victim.IsBuilding()) return;
        if (!this.echoedTargets) this.echoedTargets = new Set();
        const victimIdx = victim.entindex();
        if (this.echoedTargets.has(victimIdx)) return;
        this.echoedTargets.add(victimIdx);

        const echoDamage = event.damage * (this.echoRatio ?? 0.6);
        const dmgType = event.damage_type;
        const delay = this.echoDelay ?? 0.35;

        GameRules.GetGameModeEntity().SetContextThink(
            DoUniqueString("EvoDoubleHelixEcho"),
            () => {
                if (!parent || parent.IsNull() || !victim || victim.IsNull() || !victim.IsAlive()) {
                    return undefined;
                }
                ApplyDamage({
                    victim,
                    attacker: parent,
                    damage: echoDamage,
                    damage_type: dmgType,
                    damage_flags: DamageFlag.REFLECTION | DamageFlag.NO_SPELL_AMPLIFICATION,
                });
                const pfx = ParticleManager.CreateParticle(
                    "particles/items2_fx/satanic_buff.vpcf",
                    ParticleAttachment.ABSORIGIN_FOLLOW,
                    victim
                );
                ParticleManager.ReleaseParticleIndex(pfx);
                EmitSoundOn("Hero_OgreMagi.Fireblast.x1", victim);
                return undefined;
            },
            delay
        );
    }
}
