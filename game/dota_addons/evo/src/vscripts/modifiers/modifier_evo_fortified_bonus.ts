import { EvoItemStateStore, isValidUnit } from "../items/item_helpers";
import { BaseModifier, dotaModifierFunction, registerModifier } from "../lib/dota_ts_adapter";

const FORTIFIED_MODIFIER_SCRIPT = "modifiers/modifier_evo_fortified_bonus";

export function linkItemSystemModifiers(): void {
    LinkLuaModifier(
        "modifier_evo_fortified_bonus",
        FORTIFIED_MODIFIER_SCRIPT,
        LuaModifierMotionType.NONE
    );
}

@registerModifier("modifier_evo_fortified_bonus")
export class modifier_evo_fortified_bonus extends BaseModifier {
    private bonusHealth = 0;
    private bonusMana = 0;
    private bonusDamage = 0;
    private bonusAttackSpeed = 0;
    private bonusArmor = 0;
    private bonusStr = 0;
    private bonusAgi = 0;
    private bonusInt = 0;
    private bonusSpellAmp = 0;
    private bonusMoveSpeed = 0;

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

    public GetTexture(): string {
        return "item_grand_magus_core";
    }

    public GetAttributes(): ModifierAttribute {
        return ModifierAttribute.PERMANENT;
    }

    public OnCreated(): void {
        this.resetFields();
        this.SetHasCustomTransmitterData(true);
        if (!IsServer()) return;
        this.syncFromStore();
        this.StartIntervalThink(1.0);
    }

    public OnRefresh(): void {
        if (!IsServer()) return;
        if (this.syncFromStore()) {
            this.SendBuffRefreshToClients();
        }
    }

    public OnIntervalThink(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!isValidUnit(parent)) {
            this.Destroy();
            return;
        }
        const bonuses = EvoItemStateStore.getFortifiedBonuses(parent);
        if (!this.hasAnyBonus(bonuses)) {
            this.Destroy();
            return;
        }
        if (this.applyBonuses(bonuses)) {
            this.SendBuffRefreshToClients();
        }
    }

    public AddCustomTransmitterData(): Record<string, number> {
        return {
            bonus_health: this.bonusHealth ?? 0,
            bonus_mana: this.bonusMana ?? 0,
            bonus_damage: this.bonusDamage ?? 0,
            bonus_attack_speed: this.bonusAttackSpeed ?? 0,
            bonus_armor: this.bonusArmor ?? 0,
            bonus_str: this.bonusStr ?? 0,
            bonus_agi: this.bonusAgi ?? 0,
            bonus_int: this.bonusInt ?? 0,
            bonus_spell_amp: this.bonusSpellAmp ?? 0,
            bonus_move_speed: this.bonusMoveSpeed ?? 0,
        };
    }

    public HandleCustomTransmitterData(data: Record<string, number>): void {
        this.bonusHealth = data.bonus_health ?? 0;
        this.bonusMana = data.bonus_mana ?? 0;
        this.bonusDamage = data.bonus_damage ?? 0;
        this.bonusAttackSpeed = data.bonus_attack_speed ?? 0;
        this.bonusArmor = data.bonus_armor ?? 0;
        this.bonusStr = data.bonus_str ?? 0;
        this.bonusAgi = data.bonus_agi ?? 0;
        this.bonusInt = data.bonus_int ?? 0;
        this.bonusSpellAmp = data.bonus_spell_amp ?? 0;
        this.bonusMoveSpeed = data.bonus_move_speed ?? 0;
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_HEALTH_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_MANA_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE"),
            dotaModifierFunction("MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT"),
            dotaModifierFunction("MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_SPELL_AMPLIFY_PERCENTAGE"),
            dotaModifierFunction("MODIFIER_PROPERTY_MOVESPEED_BONUS_CONSTANT"),
        ];
    }

    public GetModifierHealthBonus(): number {
        return this.bonusHealth ?? 0;
    }

    public GetModifierManaBonus(): number {
        return this.bonusMana ?? 0;
    }

    public GetModifierPreAttack_BonusDamage(): number {
        return this.bonusDamage ?? 0;
    }

    public GetModifierAttackSpeedBonus_Constant(): number {
        return this.bonusAttackSpeed ?? 0;
    }

    public GetModifierPhysicalArmorBonus(): number {
        return this.bonusArmor ?? 0;
    }

    public GetModifierBonusStats_Strength(): number {
        return this.bonusStr ?? 0;
    }

    public GetModifierBonusStats_Agility(): number {
        return this.bonusAgi ?? 0;
    }

    public GetModifierBonusStats_Intellect(): number {
        return this.bonusInt ?? 0;
    }

    public GetModifierSpellAmplify_Percentage(): number {
        return this.bonusSpellAmp ?? 0;
    }

    public GetModifierMoveSpeedBonus_Constant(): number {
        return this.bonusMoveSpeed ?? 0;
    }

    private resetFields(): void {
        this.bonusHealth = 0;
        this.bonusMana = 0;
        this.bonusDamage = 0;
        this.bonusAttackSpeed = 0;
        this.bonusArmor = 0;
        this.bonusStr = 0;
        this.bonusAgi = 0;
        this.bonusInt = 0;
        this.bonusSpellAmp = 0;
        this.bonusMoveSpeed = 0;
    }

    private syncFromStore(): boolean {
        const parent = this.GetParent();
        if (!isValidUnit(parent)) return false;
        const bonuses = EvoItemStateStore.getFortifiedBonuses(parent);
        return this.applyBonuses(bonuses);
    }

    private hasAnyBonus(bonuses: Record<string, number>): boolean {
        return (
            (bonuses.bonus_health ?? 0) !== 0 ||
            (bonuses.bonus_mana ?? 0) !== 0 ||
            (bonuses.bonus_damage ?? 0) !== 0 ||
            (bonuses.bonus_attack_speed ?? 0) !== 0 ||
            (bonuses.bonus_armor ?? 0) !== 0 ||
            (bonuses.bonus_str ?? 0) !== 0 ||
            (bonuses.bonus_agi ?? 0) !== 0 ||
            (bonuses.bonus_int ?? 0) !== 0 ||
            (bonuses.bonus_spell_amp ?? 0) !== 0 ||
            (bonuses.bonus_move_speed ?? 0) !== 0
        );
    }

    private applyBonuses(bonuses: Record<string, number>): boolean {
        const nextHealth = bonuses.bonus_health ?? 0;
        const nextMana = bonuses.bonus_mana ?? 0;
        const nextDamage = bonuses.bonus_damage ?? 0;
        const nextAttackSpeed = bonuses.bonus_attack_speed ?? 0;
        const nextArmor = bonuses.bonus_armor ?? 0;
        const nextStr = bonuses.bonus_str ?? 0;
        const nextAgi = bonuses.bonus_agi ?? 0;
        const nextInt = bonuses.bonus_int ?? 0;
        const nextSpellAmp = bonuses.bonus_spell_amp ?? 0;
        const nextMoveSpeed = bonuses.bonus_move_speed ?? 0;

        const changed =
            nextHealth !== this.bonusHealth ||
            nextMana !== this.bonusMana ||
            nextDamage !== this.bonusDamage ||
            nextAttackSpeed !== this.bonusAttackSpeed ||
            nextArmor !== this.bonusArmor ||
            nextStr !== this.bonusStr ||
            nextAgi !== this.bonusAgi ||
            nextInt !== this.bonusInt ||
            nextSpellAmp !== this.bonusSpellAmp ||
            nextMoveSpeed !== this.bonusMoveSpeed;

        this.bonusHealth = nextHealth;
        this.bonusMana = nextMana;
        this.bonusDamage = nextDamage;
        this.bonusAttackSpeed = nextAttackSpeed;
        this.bonusArmor = nextArmor;
        this.bonusStr = nextStr;
        this.bonusAgi = nextAgi;
        this.bonusInt = nextInt;
        this.bonusSpellAmp = nextSpellAmp;
        this.bonusMoveSpeed = nextMoveSpeed;

        return changed;
    }
}
