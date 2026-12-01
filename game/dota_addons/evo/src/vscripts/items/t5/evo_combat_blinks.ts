import { BaseItem, BaseModifier, dotaModifierFunction, dotaModifierState, registerItem, registerModifier } from "../../lib/dota_ts_adapter";
import { BarrierHandle, getItemPotencyMultiplier, isHeroOrBoss, isValidUnit, registerBarrier, unregisterBarrier } from "../item_helpers";

const SCRIPT_PATH = "items/t5/evo_combat_blinks";

for (const modName of [
    "modifier_evo_combat_blink_penalty",
    "modifier_evo_ironclad_blink_passive",
    "modifier_evo_ironclad_blink_barrier",
    "modifier_evo_phantom_blink_passive",
    "modifier_evo_phantom_blink_buff",
    "modifier_evo_aether_blink_passive",
    "modifier_evo_aether_blink_barrier",
    "modifier_evo_aether_blink_range",
]) {
    LinkLuaModifier(modName, SCRIPT_PATH, LuaModifierMotionType.NONE);
}

function readSpecial(ab: CDOTABaseAbility | undefined, key: string, fallback: number): number {
    if (!ab || ab.IsNull()) return fallback;
    const val = ab.GetSpecialValueFor(key);
    return val !== 0 ? val : fallback;
}

function loadSpecs(ab: CDOTABaseAbility | undefined, defaults: Record<string, number>): Record<string, number> {
    const out: Record<string, number> = {};
    for (const [k, d] of Object.entries(defaults)) {
        out[k] = readSpecial(ab, k, d);
    }
    return out;
}

class EvoCombatBlinkItemBase extends BaseItem {
    protected getBlinkSound(): string {
        return "DOTA_Item.BlinkDagger.Activate";
    }
    protected onAfterBlink(_caster: CDOTA_BaseNPC): void {}

    GetCastRange(_location: Vector, _target: CDOTA_BaseNPC | undefined): number {
        const normalRange = readSpecial(this, "blink_range", 1200);
        const penaltyRange = readSpecial(this, "penalty_blink_range", 650);
        const caster = this.GetCaster();
        if (!isValidUnit(caster)) return normalRange;
        const desired = caster.HasModifier("modifier_evo_combat_blink_penalty") ? penaltyRange : normalRange;
        return Math.max(1, desired - caster.GetCastRangeBonus());
    }

    OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        if (!isValidUnit(caster) || !caster.IsAlive()) return;

        const origin = caster.GetAbsOrigin();
        const cursor = this.GetCursorPosition();
        const delta = (cursor - origin) as Vector;
        delta.z = 0;
        const dist = delta.Length2D();
        const forward = dist > 0.001 ? delta.Normalized() : caster.GetForwardVector();

        const normalRange = readSpecial(this, "blink_range", 1200);
        const penaltyRange = readSpecial(this, "penalty_blink_range", 650);
        const maxRange = caster.HasModifier("modifier_evo_combat_blink_penalty") ? penaltyRange : normalRange;
        const blinkDist = Math.min(dist, maxRange);
        const rawTarget = Vector(origin.x + forward.x * blinkDist, origin.y + forward.y * blinkDist, origin.z);

        const startPfx = ParticleManager.CreateParticle(
            "particles/items_fx/blink_dagger_start.vpcf",
            ParticleAttachment.WORLDORIGIN,
            undefined
        );
        ParticleManager.SetParticleControl(startPfx, 0, origin);
        ParticleManager.SetParticleControlForward(startPfx, 0, forward);
        ParticleManager.ReleaseParticleIndex(startPfx);

        ProjectileManager.ProjectileDodge(caster);
        caster.Stop();
        FindClearSpaceForUnit(caster, rawTarget, true);
        caster.SetForwardVector(forward);

        const arrived = caster.GetAbsOrigin();
        const endPfx = ParticleManager.CreateParticle(
            "particles/items_fx/blink_dagger_end.vpcf",
            ParticleAttachment.ABSORIGIN,
            caster
        );
        ParticleManager.SetParticleControl(endPfx, 0, arrived);
        ParticleManager.SetParticleControlForward(endPfx, 0, forward);
        ParticleManager.ReleaseParticleIndex(endPfx);

        caster.EmitSound(this.getBlinkSound());
        this.onAfterBlink(caster);
    }
}

class EvoCombatBlinkPassiveBase extends BaseModifier {
    protected v!: Record<string, number>;
    protected getDefaults(): Record<string, number> { return {}; }
    IsHidden(): boolean { return true; }
    IsDebuff(): boolean { return false; }
    IsPurgable(): boolean { return false; }
    RemoveOnDeath(): boolean { return false; }
    GetAttributes(): ModifierAttribute { return ModifierAttribute.MULTIPLE; }
    OnCreated(_params?: object): void { this.v = loadSpecs(this.GetAbility(), this.getDefaults()); }
    OnRefresh(_params?: object): void { this.v = loadSpecs(this.GetAbility(), this.getDefaults()); }
    DeclareFunctions(): ModifierFunction[] { return [dotaModifierFunction("MODIFIER_EVENT_ON_TAKEDAMAGE")]; }
    OnTakeDamage(params: ModifierInstanceEvent): void {
        if (!IsServer()) return;
        if ((params.damage_flags & DamageFlag.HPLOSS) !== 0) return;
        const parent = this.GetParent();
        const ab = this.GetAbility();
        if (!isValidUnit(parent) || !ab || ab.IsNull() || !parent.IsAlive() || parent.IsIllusion()) return;
        if (params.unit !== parent || params.damage <= 0) return;
        if (!isValidUnit(params.attacker) || params.attacker.GetTeamNumber() === parent.GetTeamNumber()) return;
        if (!isHeroOrBoss(params.attacker)) return;
        const duration = readSpecial(ab, "penalty_duration", 3.0);
        parent.AddNewModifier(parent, ab, "modifier_evo_combat_blink_penalty", { duration });
    }
}

class EvoBlinkBarrierBase extends BaseModifier {
    protected maxBarrier!: number;
    protected remaining!: number;
    protected getBarrierKind(): BarrierHandle["kind"] { return "universal"; }
    protected getBarrierKey(): string { return "evo_blink_barrier"; }
    protected getDefaultBarrierAmount(): number { return 350; }
    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return false; }
    IsPurgable(): boolean { return true; }
    OnCreated(params?: { amount?: number }): void {
        this.maxBarrier = this.getDefaultBarrierAmount();
        this.remaining = this.maxBarrier;
        this.SetHasCustomTransmitterData(true);
        if (IsServer()) this.applyShieldAmount(params?.amount);
    }
    OnRefresh(params?: { amount?: number }): void {
        if (IsServer()) this.applyShieldAmount(params?.amount);
    }
    private applyShieldAmount(rawAmount?: number): void {
        const parent = this.GetParent();
        if (!isValidUnit(parent)) return;
        const amount = Math.max(1, Math.ceil(rawAmount ?? this.getDefaultBarrierAmount()));
        this.maxBarrier = amount;
        this.remaining = amount;
        this.SetStackCount(amount);
        this.SendBuffRefreshToClients();
        registerBarrier(parent, this.getBarrierKey(), {
            kind: this.getBarrierKind(),
            getRemaining: () => this.remaining,
            consume: (dmg: number) => {
                const drained = Math.min(this.remaining, Math.max(0, dmg));
                this.remaining = Math.max(0, this.remaining - drained);
                this.SetStackCount(Math.ceil(this.remaining));
                return drained;
            },
            destroy: () => { if (!this.IsNull()) this.Destroy(); },
        });
    }
    protected handleIncomingBarrierDamage(event: ModifierAttackEvent, magicOnly: boolean): number {
        if (IsClient()) return event.report_max ? (this.maxBarrier ?? this.GetStackCount()) : this.GetStackCount();
        if (!IsServer() || this.remaining <= 0 || event.damage <= 0 || (event.damage_flags & DamageFlag.HPLOSS) !== 0) return 0;
        if (magicOnly && event.damage_type !== DamageTypes.MAGICAL) return 0;
        const blocked = Math.min(this.remaining, Math.ceil(event.damage));
        this.remaining = Math.max(0, this.remaining - blocked);
        this.SetStackCount(Math.ceil(this.remaining));
        if (this.remaining <= 0) this.Destroy();
        return -blocked;
    }
    AddCustomTransmitterData(): { maxBarrier: number } { return { maxBarrier: this.maxBarrier ?? this.getDefaultBarrierAmount() }; }
    HandleCustomTransmitterData(data: { maxBarrier?: number }): void { this.maxBarrier = data.maxBarrier ?? this.getDefaultBarrierAmount(); }
    OnDestroy(): void { if (IsServer()) unregisterBarrier(this.GetParent(), this.getBarrierKey()); }
}

@registerModifier("modifier_evo_combat_blink_penalty")
export class modifier_evo_combat_blink_penalty extends BaseModifier {
    private penaltyRange!: number;
    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return true; }
    IsPurgable(): boolean { return false; }
    GetTexture(): string {
        const ab = this.GetAbility();
        if (ab && !ab.IsNull()) {
            const name = ab.GetAbilityName();
            if (name === "item_evo_ironclad_blink") return "item_great_shield_str";
            if (name === "item_evo_phantom_blink") return "item_great_shield_agi";
            if (name === "item_evo_aether_blink") return "item_great_shield_int";
        }
        return "item_blink";
    }
    OnCreated(): void { this.penaltyRange = readSpecial(this.GetAbility(), "penalty_blink_range", 650); }
    OnRefresh(): void { this.penaltyRange = readSpecial(this.GetAbility(), "penalty_blink_range", 650); }
    DeclareFunctions(): ModifierFunction[] { return [dotaModifierFunction("MODIFIER_PROPERTY_TOOLTIP")]; }
    OnTooltip(): number { return this.penaltyRange ?? 650; }
}

@registerItem("item_evo_ironclad_blink")
export class item_evo_ironclad_blink extends EvoCombatBlinkItemBase {
    GetIntrinsicModifierName(): string { return "modifier_evo_ironclad_blink_passive"; }
    protected getBlinkSound(): string { return "DOTA_Item.Overwhelming_Blink.Activate"; }
    protected onAfterBlink(caster: CDOTA_BaseNPC): void {
        const amount = readSpecial(this, "barrier_amount", 350) * getItemPotencyMultiplier(caster);
        const duration = readSpecial(this, "barrier_duration", 4.0);
        caster.AddNewModifier(caster, this, "modifier_evo_ironclad_blink_barrier", { duration, amount });
    }
}

@registerModifier("modifier_evo_ironclad_blink_passive")
export class modifier_evo_ironclad_blink_passive extends EvoCombatBlinkPassiveBase {
    IsHidden(): boolean { return true; }
    protected getDefaults(): Record<string, number> { return { bonus_strength: 14, bonus_armor: 12 }; }
    DeclareFunctions(): ModifierFunction[] {
        return [
            ...super.DeclareFunctions(),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS"),
        ];
    }
    GetModifierBonusStats_Strength(): number { return this.v?.bonus_strength ?? 14; }
    GetModifierPhysicalArmorBonus(): number { return this.v?.bonus_armor ?? 12; }
}

@registerModifier("modifier_evo_ironclad_blink_barrier")
export class modifier_evo_ironclad_blink_barrier extends EvoBlinkBarrierBase {
    protected getBarrierKind(): BarrierHandle["kind"] { return "universal"; }
    protected getBarrierKey(): string { return "evo_ironclad_blink"; }
    protected getDefaultBarrierAmount(): number { return 350; }
    GetTexture(): string { return "item_great_shield_str"; }
    DeclareFunctions(): ModifierFunction[] { return [dotaModifierFunction("MODIFIER_PROPERTY_INCOMING_DAMAGE_CONSTANT")]; }
    GetModifierIncomingDamageConstant(event: ModifierAttackEvent): number { return this.handleIncomingBarrierDamage(event, false); }
}

@registerItem("item_evo_phantom_blink")
export class item_evo_phantom_blink extends EvoCombatBlinkItemBase {
    GetIntrinsicModifierName(): string { return "modifier_evo_phantom_blink_passive"; }
    protected getBlinkSound(): string { return "DOTA_Item.Swift_Blink.Activate"; }
    protected onAfterBlink(caster: CDOTA_BaseNPC): void {
        const duration = readSpecial(this, "active_duration", 3.5);
        caster.AddNewModifier(caster, this, "modifier_evo_phantom_blink_buff", { duration });
    }
}

@registerModifier("modifier_evo_phantom_blink_passive")
export class modifier_evo_phantom_blink_passive extends EvoCombatBlinkPassiveBase {
    IsHidden(): boolean { return true; }
    protected getDefaults(): Record<string, number> { return { bonus_agility: 14, bonus_evasion: 20 }; }
    DeclareFunctions(): ModifierFunction[] {
        return [
            ...super.DeclareFunctions(),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_EVASION_CONSTANT"),
        ];
    }
    GetModifierBonusStats_Agility(): number { return this.v?.bonus_agility ?? 14; }
    GetModifierEvasion_Constant(): number { return this.v?.bonus_evasion ?? 20; }
}

@registerModifier("modifier_evo_phantom_blink_buff")
export class modifier_evo_phantom_blink_buff extends BaseModifier {
    private bonusMsPct!: number;
    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return false; }
    IsPurgable(): boolean { return true; }
    GetTexture(): string { return "item_great_shield_agi"; }
    OnCreated(): void { this.bonusMsPct = readSpecial(this.GetAbility(), "active_movespeed_pct", 20); }
    OnRefresh(): void { this.bonusMsPct = readSpecial(this.GetAbility(), "active_movespeed_pct", 20); }
    CheckState(): Partial<Record<ModifierState, boolean>> { return { [dotaModifierState("MODIFIER_STATE_NO_UNIT_COLLISION")]: true }; }
    DeclareFunctions(): ModifierFunction[] { return [dotaModifierFunction("MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE")]; }
    GetModifierMoveSpeedBonus_Percentage(): number { return this.bonusMsPct ?? 20; }
}

@registerItem("item_evo_aether_blink")
export class item_evo_aether_blink extends EvoCombatBlinkItemBase {
    GetIntrinsicModifierName(): string { return "modifier_evo_aether_blink_passive"; }
    protected getBlinkSound(): string { return "DOTA_Item.Arcane_Blink.Activate"; }
    protected onAfterBlink(caster: CDOTA_BaseNPC): void {
        const amount = readSpecial(this, "barrier_amount", 400) * getItemPotencyMultiplier(caster);
        const duration = readSpecial(this, "buff_duration", 4.0);
        caster.AddNewModifier(caster, this, "modifier_evo_aether_blink_barrier", { duration, amount });
        caster.AddNewModifier(caster, this, "modifier_evo_aether_blink_range", { duration });
    }
}

@registerModifier("modifier_evo_aether_blink_passive")
export class modifier_evo_aether_blink_passive extends EvoCombatBlinkPassiveBase {
    IsHidden(): boolean { return true; }
    protected getDefaults(): Record<string, number> { return { bonus_intellect: 14, bonus_hp_regen: 6, bonus_mana_regen: 2.5 }; }
    DeclareFunctions(): ModifierFunction[] {
        return [
            ...super.DeclareFunctions(),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT"),
            dotaModifierFunction("MODIFIER_PROPERTY_MANA_REGEN_CONSTANT"),
        ];
    }
    GetModifierBonusStats_Intellect(): number { return this.v?.bonus_intellect ?? 14; }
    GetModifierConstantHealthRegen(): number { return this.v?.bonus_hp_regen ?? 6; }
    GetModifierConstantManaRegen(): number { return this.v?.bonus_mana_regen ?? 2.5; }
}

@registerModifier("modifier_evo_aether_blink_barrier")
export class modifier_evo_aether_blink_barrier extends EvoBlinkBarrierBase {
    protected getBarrierKind(): BarrierHandle["kind"] { return "magic"; }
    protected getBarrierKey(): string { return "evo_aether_blink"; }
    protected getDefaultBarrierAmount(): number { return 400; }
    GetTexture(): string { return "item_great_shield_int"; }
    DeclareFunctions(): ModifierFunction[] { return [dotaModifierFunction("MODIFIER_PROPERTY_INCOMING_SPELL_DAMAGE_CONSTANT")]; }
    GetModifierIncomingSpellDamageConstant(event: ModifierAttackEvent): number { return this.handleIncomingBarrierDamage(event, true); }
}

@registerModifier("modifier_evo_aether_blink_range")
export class modifier_evo_aether_blink_range extends BaseModifier {
    private castRangeBonus!: number;
    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return false; }
    IsPurgable(): boolean { return true; }
    GetTexture(): string { return "item_great_shield_int"; }
    OnCreated(): void { this.castRangeBonus = readSpecial(this.GetAbility(), "cast_range_bonus", 150); }
    OnRefresh(): void { this.castRangeBonus = readSpecial(this.GetAbility(), "cast_range_bonus", 150); }
    DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_CAST_RANGE_BONUS_STACKING"),
            dotaModifierFunction("MODIFIER_PROPERTY_TOOLTIP"),
        ];
    }
    GetModifierCastRangeBonusStacking(): number { return this.castRangeBonus ?? 150; }
    OnTooltip(): number { return this.castRangeBonus ?? 150; }
}
