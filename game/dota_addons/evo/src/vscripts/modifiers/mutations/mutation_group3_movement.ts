import {
    BaseModifier,
    dotaModifierFunction,
    dotaModifierState,
    registerModifier,
} from "../../lib/dota_ts_adapter";

const GROUP3_SCRIPT = "modifiers/mutations/mutation_group3_movement";

export const GROUP3_MUTATION_MODIFIERS: readonly string[] = [
    "modifier_evo_mut_acid_trail",
    "modifier_evo_mut_acid_trail_thinker",
    "modifier_evo_mut_acid_trail_debuff",
    "modifier_evo_mut_kinetic_discharge",
    "modifier_evo_mut_phase_shift",
    "modifier_evo_mut_phase_shift_active",
];

export function linkGroup3MutationModifiers(): void {
    for (const modName of GROUP3_MUTATION_MODIFIERS) {
        LinkLuaModifier(modName, GROUP3_SCRIPT, LuaModifierMotionType.NONE);
    }
}

class BaseGroup3PermanentModifier extends BaseModifier {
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

@registerModifier("modifier_evo_mut_acid_trail")
export class modifier_evo_mut_acid_trail extends BaseGroup3PermanentModifier {
    private lastPos?: Vector;

    public GetTexture(): string {
        return "alchemist_acid_spray";
    }

    public OnCreated(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (parent && !parent.IsNull()) {
            this.lastPos = parent.GetAbsOrigin();
        }
        this.StartIntervalThink(0.35);
    }

    public OnRefresh(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (parent && !parent.IsNull()) {
            this.lastPos = parent.GetAbsOrigin();
        }
    }

    public OnIntervalThink(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!parent || parent.IsNull() || !parent.IsAlive() || parent.IsIllusion()) return;

        const nowPos = parent.GetAbsOrigin();
        if (!this.lastPos) {
            this.lastPos = nowPos;
            return;
        }
        const dist = (nowPos - this.lastPos as Vector).Length2D();
        if (dist >= 135 && dist <= 1100) {
            CreateModifierThinker(
                parent,
                undefined,
                "modifier_evo_mut_acid_trail_thinker",
                { duration: 3.0 },
                this.lastPos,
                parent.GetTeamNumber(),
                false
            );
            this.lastPos = nowPos;
        } else if (dist > 1100) {
            this.lastPos = nowPos;
        }
    }
}

@registerModifier("modifier_evo_mut_acid_trail_thinker")
export class modifier_evo_mut_acid_trail_thinker extends BaseModifier {
    private radius!: number;
    private pfx?: ParticleID;

    public IsHidden(): boolean {
        return true;
    }

    public IsAura(): boolean {
        return true;
    }

    public GetAuraRadius(): number {
        return this.radius ?? 185;
    }

    public GetAuraSearchTeam(): UnitTargetTeam {
        return UnitTargetTeam.ENEMY;
    }

    public GetAuraSearchType(): UnitTargetType {
        return UnitTargetType.HERO | UnitTargetType.BASIC;
    }

    public GetAuraSearchFlags(): UnitTargetFlags {
        return UnitTargetFlags.NONE;
    }

    public GetModifierAura(): string {
        return "modifier_evo_mut_acid_trail_debuff";
    }

    public OnCreated(): void {
        this.radius = 185;
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!parent || parent.IsNull()) return;
        this.pfx = ParticleManager.CreateParticle(
            "particles/units/heroes/hero_alchemist/alchemist_acid_spray.vpcf",
            ParticleAttachment.WORLDORIGIN,
            undefined
        );
        ParticleManager.SetParticleControl(this.pfx, 0, parent.GetAbsOrigin());
        ParticleManager.SetParticleControl(this.pfx, 1, Vector(this.radius, 1, 1));
    }

    public OnDestroy(): void {
        if (!IsServer()) return;
        if (this.pfx !== undefined) {
            ParticleManager.DestroyParticle(this.pfx, false);
            ParticleManager.ReleaseParticleIndex(this.pfx);
            this.pfx = undefined;
        }
    }
}

@registerModifier("modifier_evo_mut_acid_trail_debuff")
export class modifier_evo_mut_acid_trail_debuff extends BaseModifier {
    public IsHidden(): boolean {
        return false;
    }

    public IsDebuff(): boolean {
        return true;
    }

    public IsPurgable(): boolean {
        return false;
    }

    public GetTexture(): string {
        return "alchemist_acid_spray";
    }

    public OnCreated(): void {
        if (!IsServer()) return;
        this.StartIntervalThink(0.5);
    }

    public OnIntervalThink(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const caster = this.GetCaster();
        if (!parent || parent.IsNull() || !parent.IsAlive()) return;
        if (!caster || caster.IsNull()) return;

        const level = caster.GetLevel();
        const dps = 25 + level * 4;
        ApplyDamage({
            victim: parent,
            attacker: caster,
            damage: dps * 0.5,
            damage_type: DamageTypes.MAGICAL,
            damage_flags: DamageFlag.NO_SPELL_AMPLIFICATION,
        });
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [dotaModifierFunction("MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE")];
    }

    public GetModifierMoveSpeedBonus_Percentage(): number {
        return -20;
    }
}

@registerModifier("modifier_evo_mut_kinetic_discharge")
export class modifier_evo_mut_kinetic_discharge extends BaseGroup3PermanentModifier {
    private lastPos?: Vector;
    private accumDist!: number;
    private stepDist!: number;
    private maxStacks!: number;

    public GetTexture(): string {
        return "zuus_arc_lightning";
    }

    public OnCreated(): void {
        this.accumDist = 0;
        this.stepDist = 350;
        this.maxStacks = 3;
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (parent && !parent.IsNull()) {
            this.lastPos = parent.GetAbsOrigin();
        }
        this.StartIntervalThink(0.2);
    }

    public OnRefresh(): void {
        this.stepDist = 350;
        this.maxStacks = 3;
    }

    public OnIntervalThink(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!parent || parent.IsNull() || !parent.IsAlive() || parent.IsIllusion()) return;

        const pos = parent.GetAbsOrigin();
        if (!this.lastPos) {
            this.lastPos = pos;
            return;
        }
        const dist = (pos - this.lastPos as Vector).Length2D();
        this.lastPos = pos;

        if (dist <= 0 || dist > 900) return;
        if (this.GetStackCount() >= (this.maxStacks ?? 3)) return;

        this.accumDist = (this.accumDist ?? 0) + dist;
        const threshold = this.stepDist ?? 350;
        while (this.accumDist >= threshold && this.GetStackCount() < (this.maxStacks ?? 3)) {
            this.accumDist -= threshold;
            this.IncrementStackCount();
        }
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_EVENT_ON_ATTACK_LANDED"),
            dotaModifierFunction("MODIFIER_EVENT_ON_ABILITY_EXECUTED"),
        ];
    }

    public OnAttackLanded(event: ModifierAttackEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!parent || parent.IsNull() || event.attacker !== parent || parent.IsIllusion()) return;
        if (this.GetStackCount() < (this.maxStacks ?? 3)) return;
        const target = event.target;
        if (!target || target.IsNull() || target.IsBuilding() || target.GetTeamNumber() === parent.GetTeamNumber()) {
            return;
        }
        this.fireChainLightning(parent, target);
    }

    public OnAbilityExecuted(event: ModifierAbilityEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!parent || parent.IsNull() || event.unit !== parent || parent.IsIllusion()) return;
        if (this.GetStackCount() < (this.maxStacks ?? 3)) return;
        const ability = event.ability;
        if (!ability || ability.IsNull() || ability.IsItem() || ability.IsToggle()) return;

        const enemies = FindUnitsInRadius(
            parent.GetTeamNumber(),
            parent.GetAbsOrigin(),
            undefined,
            600,
            UnitTargetTeam.ENEMY,
            UnitTargetType.HERO | UnitTargetType.BASIC,
            UnitTargetFlags.NONE,
            FindOrder.CLOSEST,
            false
        );
        if (enemies.length > 0) {
            this.fireChainLightning(parent, enemies[0]);
        }
    }

    private fireChainLightning(caster: CDOTA_BaseNPC, firstTarget: CDOTA_BaseNPC): void {
        this.SetStackCount(0);
        this.accumDist = 0;

        const dmg = 70 + caster.GetLevel() * 8;
        const hitSet = new Set<EntityIndex>();
        let prevUnit: CDOTA_BaseNPC = caster;
        let current: CDOTA_BaseNPC | undefined = firstTarget;

        EmitSoundOn("Item.Maelstrom.Chain_Lightning", firstTarget);

        for (let bounce = 0; bounce < 3 && current !== undefined; bounce++) {
            if (current.IsNull() || !current.IsAlive()) break;
            hitSet.add(current.entindex());

            const pfx = ParticleManager.CreateParticle(
                "particles/items_fx/chain_lightning.vpcf",
                ParticleAttachment.POINT_FOLLOW,
                prevUnit
            );
            ParticleManager.SetParticleControlEnt(
                pfx,
                0,
                prevUnit,
                ParticleAttachment.POINT_FOLLOW,
                "attach_hitloc",
                prevUnit.GetAbsOrigin(),
                true
            );
            ParticleManager.SetParticleControlEnt(
                pfx,
                1,
                current,
                ParticleAttachment.POINT_FOLLOW,
                "attach_hitloc",
                current.GetAbsOrigin(),
                true
            );
            ParticleManager.ReleaseParticleIndex(pfx);

            ApplyDamage({
                victim: current,
                attacker: caster,
                damage: dmg,
                damage_type: DamageTypes.MAGICAL,
                damage_flags: DamageFlag.NO_SPELL_AMPLIFICATION,
            });

            prevUnit = current;
            const nextCandidates = FindUnitsInRadius(
                caster.GetTeamNumber(),
                current.GetAbsOrigin(),
                undefined,
                520,
                UnitTargetTeam.ENEMY,
                UnitTargetType.HERO | UnitTargetType.BASIC,
                UnitTargetFlags.NONE,
                FindOrder.CLOSEST,
                false
            );
            current = undefined;
            for (const cand of nextCandidates) {
                if (cand && !cand.IsNull() && cand.IsAlive() && !hitSet.has(cand.entindex())) {
                    current = cand;
                    break;
                }
            }
        }
    }
}

@registerModifier("modifier_evo_mut_phase_shift")
export class modifier_evo_mut_phase_shift extends BaseGroup3PermanentModifier {
    private cooldownSeconds!: number;
    private nextReadyTime!: number;

    public GetTexture(): string {
        return "puck_phase_shift";
    }

    public OnCreated(): void {
        this.cooldownSeconds = 8.0;
        this.nextReadyTime = 0;
    }

    public OnRefresh(): void {
        this.cooldownSeconds = 8.0;
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [dotaModifierFunction("MODIFIER_EVENT_ON_TAKEDAMAGE")];
    }

    public OnTakeDamage(event: ModifierInstanceEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!parent || parent.IsNull() || !parent.IsAlive() || parent.IsIllusion()) return;
        if (event.unit !== parent || event.attacker === parent || event.damage <= 0) return;
        const attacker = event.attacker;
        if (!attacker || attacker.IsNull() || !attacker.IsRealHero()) return;
        if (attacker.GetTeamNumber() === parent.GetTeamNumber()) return;

        const now = GameRules.GetDOTATime(false, false);
        if (now < (this.nextReadyTime ?? 0)) return;
        this.nextReadyTime = now + (this.cooldownSeconds ?? 8.0);

        const origin = parent.GetAbsOrigin();
        parent.AddNewModifier(parent, undefined, "modifier_evo_mut_phase_shift_active", {
            duration: 1.2,
        });

        const burstDmg = 75 + parent.GetLevel() * 6;
        const enemies = FindUnitsInRadius(
            parent.GetTeamNumber(),
            origin,
            undefined,
            300,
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
                damage: burstDmg,
                damage_type: DamageTypes.MAGICAL,
                damage_flags: DamageFlag.NO_SPELL_AMPLIFICATION,
            });
        }

        const pfx = ParticleManager.CreateParticle(
            "particles/items_fx/blink_dagger_start.vpcf",
            ParticleAttachment.WORLDORIGIN,
            undefined
        );
        ParticleManager.SetParticleControl(pfx, 0, origin);
        ParticleManager.ReleaseParticleIndex(pfx);
        EmitSoundOn("DOTA_Item.PhaseBoots.Activate", parent);
    }
}

@registerModifier("modifier_evo_mut_phase_shift_active")
export class modifier_evo_mut_phase_shift_active extends BaseModifier {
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
        return "puck_phase_shift";
    }

    public CheckState(): Partial<Record<ModifierState, boolean>> {
        return {
            [dotaModifierState("MODIFIER_STATE_NO_UNIT_COLLISION")]: true,
        };
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE"),
            dotaModifierFunction("MODIFIER_PROPERTY_INCOMING_PHYSICAL_DAMAGE_PERCENTAGE"),
        ];
    }

    public GetModifierMoveSpeedBonus_Percentage(): number {
        return 40;
    }

    public GetModifierIncomingPhysicalDamage_Percentage(): number {
        return -40;
    }
}
