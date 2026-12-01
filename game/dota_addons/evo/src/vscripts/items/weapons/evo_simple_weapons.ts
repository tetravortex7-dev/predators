import { BaseItem, BaseModifier, dotaModifierFunction, registerItem, registerModifier } from "../../lib/dota_ts_adapter";
import { isHeroOrBoss, isValidUnit } from "../item_helpers";

const SCRIPT_PATH = "items/weapons/evo_simple_weapons";

LinkLuaModifier("modifier_evo_no_crit", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_armor_plate", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_advanced_armor_plate", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_blood_scythe", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_bloodsucker", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_armorbreaker", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_armorbreaker_rend", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_battle_wrath", SCRIPT_PATH, LuaModifierMotionType.NONE);

interface ArmorPlateDefaults {
    bonusHealth: number;
    bonusHealthRegen: number;
    bonusArmor: number;
    blockChance: number;
    blockMelee: number;
    blockRanged: number;
}

interface BloodWeaponDefaults {
    bonusDamage: number;
    lifestealPct: number;
    lifestealCreepsPct: number;
    critChance: number;
    critDamage: number;
}

function getAbilitySpecialOr(ability: CDOTABaseAbility | undefined, key: string, fallback: number): number {
    if (!ability || ability.IsNull()) return fallback;
    const value = ability.GetSpecialValueFor(key);
    return value !== 0 ? value : fallback;
}

@registerModifier("modifier_evo_no_crit")
export class modifier_evo_no_crit extends BaseModifier {
    public IsHidden(): boolean { return true; }
    public IsDebuff(): boolean { return false; }
    public IsPurgable(): boolean { return false; }
    public RemoveOnDeath(): boolean { return false; }
}

class ArmorPlateModifierBase extends BaseModifier {
    protected bonusHealth = 0;
    protected bonusHealthRegen = 0;
    protected bonusArmor = 0;
    protected blockChance = 0;
    protected blockMelee = 0;
    protected blockRanged = 0;

    protected getDefaults(): ArmorPlateDefaults {
        return { bonusHealth: 250, bonusHealthRegen: 5, bonusArmor: 8, blockChance: 60, blockMelee: 60, blockRanged: 30 };
    }

    private loadValues(): void {
        const d = this.getDefaults();
        const a = this.GetAbility();
        this.bonusHealth = getAbilitySpecialOr(a, "bonus_health", d.bonusHealth);
        this.bonusHealthRegen = getAbilitySpecialOr(a, "bonus_health_regen", d.bonusHealthRegen);
        this.bonusArmor = getAbilitySpecialOr(a, "bonus_armor", d.bonusArmor);
        this.blockChance = getAbilitySpecialOr(a, "block_chance", d.blockChance);
        this.blockMelee = getAbilitySpecialOr(a, "block_damage_melee", d.blockMelee);
        this.blockRanged = getAbilitySpecialOr(a, "block_damage_ranged", d.blockRanged);
    }

    public IsHidden(): boolean { return true; }
    public IsPurgable(): boolean { return false; }
    public RemoveOnDeath(): boolean { return false; }
    public GetAttributes(): ModifierAttribute { return ModifierAttribute.MULTIPLE; }

    public OnCreated(_params: Record<string, unknown>): void {
        this.loadValues();
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (isValidUnit(parent) && !parent.HasModifier("modifier_evo_no_crit")) {
            parent.AddNewModifier(parent, this.GetAbility(), "modifier_evo_no_crit", {});
        }
    }

    public OnRefresh(params: Record<string, unknown>): void {
        this.OnCreated(params);
    }

    public OnDestroy(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!isValidUnit(parent)) return;
        const remaining = [
            ...parent.FindAllModifiersByName("modifier_evo_armor_plate"),
            ...parent.FindAllModifiersByName("modifier_evo_advanced_armor_plate"),
        ].filter((mod) => mod !== this);
        if (remaining.length === 0) {
            parent.RemoveModifierByName("modifier_evo_no_crit");
        }
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_HEALTH_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT"),
            dotaModifierFunction("MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_PHYSICAL_CONSTANT_BLOCK"),
        ];
    }

    public GetModifierHealthBonus(): number { return this.bonusHealth ?? this.getDefaults().bonusHealth; }
    public GetModifierConstantHealthRegen(): number { return this.bonusHealthRegen ?? this.getDefaults().bonusHealthRegen; }
    public GetModifierPhysicalArmorBonus(): number { return this.bonusArmor ?? this.getDefaults().bonusArmor; }

    public GetModifierPhysical_ConstantBlock(params: ModifierAttackEvent): number {
        if (!IsServer()) return 0;
        if ((params.damage_flags & DamageFlag.REFLECTION) !== 0) return 0;
        const parent = this.GetParent();
        if (!isValidUnit(parent) || params.target !== parent) return 0;
        if (params.damage_category !== DamageCategory.ATTACK) return 0;
        const chance = this.blockChance ?? this.getDefaults().blockChance;
        if (!RollPercentage(chance)) return 0;
        return parent.IsRangedAttacker()
            ? (this.blockRanged ?? this.getDefaults().blockRanged)
            : (this.blockMelee ?? this.getDefaults().blockMelee);
    }
}

@registerItem("item_evo_armor_plate")
export class item_evo_armor_plate extends BaseItem {
    public GetIntrinsicModifierName(): string { return "modifier_evo_armor_plate"; }
}

@registerModifier("modifier_evo_armor_plate")
export class modifier_evo_armor_plate extends ArmorPlateModifierBase {
    public IsHidden(): boolean { return true; }
    protected getDefaults(): ArmorPlateDefaults {
        return { bonusHealth: 250, bonusHealthRegen: 5, bonusArmor: 8, blockChance: 60, blockMelee: 60, blockRanged: 30 };
    }
}

@registerItem("item_evo_advanced_armor_plate")
export class item_evo_advanced_armor_plate extends BaseItem {
    public GetIntrinsicModifierName(): string { return "modifier_evo_advanced_armor_plate"; }
}

@registerModifier("modifier_evo_advanced_armor_plate")
export class modifier_evo_advanced_armor_plate extends ArmorPlateModifierBase {
    public IsHidden(): boolean { return true; }
    protected getDefaults(): ArmorPlateDefaults {
        return { bonusHealth: 300, bonusHealthRegen: 7, bonusArmor: 14, blockChance: 70, blockMelee: 80, blockRanged: 40 };
    }
}

class BloodLifestealCritModifierBase extends BaseModifier {
    protected bonusDamage = 0;
    protected lifestealPct = 0;
    protected lifestealCreepsPct = 0;
    protected critChance = 0;
    protected critDamage = 0;

    protected getDefaults(): BloodWeaponDefaults {
        return { bonusDamage: 36, lifestealPct: 18, lifestealCreepsPct: 50, critChance: 30, critDamage: 160 };
    }

    private loadValues(): void {
        const d = this.getDefaults();
        const a = this.GetAbility();
        this.bonusDamage = getAbilitySpecialOr(a, "bonus_damage", d.bonusDamage);
        this.lifestealPct = getAbilitySpecialOr(a, "lifesteal_pct", d.lifestealPct);
        this.lifestealCreepsPct = getAbilitySpecialOr(a, "lifesteal_creeps_pct", d.lifestealCreepsPct);
        this.critChance = getAbilitySpecialOr(a, "crit_chance", d.critChance);
        this.critDamage = getAbilitySpecialOr(a, "crit_damage", d.critDamage);
    }

    public IsHidden(): boolean { return true; }
    public IsPurgable(): boolean { return false; }
    public RemoveOnDeath(): boolean { return false; }
    public GetAttributes(): ModifierAttribute { return ModifierAttribute.MULTIPLE; }
    public OnCreated(_params: Record<string, unknown>): void { this.loadValues(); }
    public OnRefresh(_params: Record<string, unknown>): void { this.loadValues(); }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE"),
            dotaModifierFunction("MODIFIER_PROPERTY_PREATTACK_CRITICALSTRIKE"),
            dotaModifierFunction("MODIFIER_EVENT_ON_TAKEDAMAGE"),
        ];
    }

    public GetModifierPreAttack_BonusDamage(): number { return this.bonusDamage ?? this.getDefaults().bonusDamage; }

    public GetModifierPreAttack_CriticalStrike(params: ModifierAttackEvent): number {
        if (!IsServer()) return 0;
        const parent = this.GetParent();
        if (!isValidUnit(parent) || params.attacker !== parent) return 0;
        if (!isValidUnit(params.target) || params.target.IsBuilding() || params.target.IsOther()) return 0;
        return RollPercentage(this.critChance ?? this.getDefaults().critChance)
            ? (this.critDamage ?? this.getDefaults().critDamage)
            : 0;
    }

    public OnTakeDamage(params: ModifierInstanceEvent): void {
        if (!IsServer()) return;
        if ((params.damage_flags & DamageFlag.REFLECTION) !== 0) return;
        const parent = this.GetParent();
        if (!isValidUnit(parent) || params.attacker !== parent) return;
        if (params.damage_category !== DamageCategory.ATTACK) return;
        if (!isValidUnit(params.unit) || params.unit.IsBuilding() || params.unit.IsOther()) return;
        if (params.damage <= 0) return;

        const basePct = this.lifestealPct ?? this.getDefaults().lifestealPct;
        const creepScale = (this.lifestealCreepsPct ?? this.getDefaults().lifestealCreepsPct) / 100;
        const isCreep = params.unit.IsCreep() && !isHeroOrBoss(params.unit);
        const heal = params.damage * ((isCreep ? basePct * creepScale : basePct) / 100);
        if (heal > 0) {
            parent.Heal(heal, this.GetAbility());
            const fx = ParticleManager.CreateParticle(
                "particles/generic_gameplay/generic_lifesteal.vpcf",
                ParticleAttachment.ABSORIGIN_FOLLOW,
                parent
            );
            ParticleManager.ReleaseParticleIndex(fx);
        }
    }
}

@registerItem("item_evo_blood_scythe")
export class item_evo_blood_scythe extends BaseItem {
    public GetIntrinsicModifierName(): string { return "modifier_evo_blood_scythe"; }
}

@registerModifier("modifier_evo_blood_scythe")
export class modifier_evo_blood_scythe extends BloodLifestealCritModifierBase {
    public IsHidden(): boolean { return true; }
    protected getDefaults(): BloodWeaponDefaults {
        return { bonusDamage: 36, lifestealPct: 18, lifestealCreepsPct: 50, critChance: 30, critDamage: 160 };
    }
}

@registerItem("item_evo_bloodsucker")
export class item_evo_bloodsucker extends BaseItem {
    public GetIntrinsicModifierName(): string { return "modifier_evo_bloodsucker"; }
}

@registerModifier("modifier_evo_bloodsucker")
export class modifier_evo_bloodsucker extends BloodLifestealCritModifierBase {
    public IsHidden(): boolean { return true; }
    protected getDefaults(): BloodWeaponDefaults {
        return { bonusDamage: 80, lifestealPct: 22, lifestealCreepsPct: 50, critChance: 30, critDamage: 200 };
    }
}

@registerItem("item_evo_armorbreaker")
export class item_evo_armorbreaker extends BaseItem {
    public GetIntrinsicModifierName(): string { return "modifier_evo_armorbreaker"; }
}

@registerModifier("modifier_evo_armorbreaker")
export class modifier_evo_armorbreaker extends BaseModifier {
    private bonusAgility = 16;
    private bonusDamage = 22;
    private bonusAttackSpeed = 15;
    private bonusMoveSpeedPct = 8;
    private rendDuration = 5;

    private loadValues(): void {
        const a = this.GetAbility();
        this.bonusAgility = getAbilitySpecialOr(a, "bonus_agility", 16);
        this.bonusDamage = getAbilitySpecialOr(a, "bonus_damage", 22);
        this.bonusAttackSpeed = getAbilitySpecialOr(a, "bonus_attack_speed", 15);
        this.bonusMoveSpeedPct = getAbilitySpecialOr(a, "bonus_movement_speed_pct", 8);
        this.rendDuration = getAbilitySpecialOr(a, "rend_duration", 5);
    }

    public IsHidden(): boolean { return true; }
    public IsPurgable(): boolean { return false; }
    public RemoveOnDeath(): boolean { return false; }
    public GetAttributes(): ModifierAttribute { return ModifierAttribute.MULTIPLE; }
    public OnCreated(_params: Record<string, unknown>): void { this.loadValues(); }
    public OnRefresh(_params: Record<string, unknown>): void { this.loadValues(); }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE"),
            dotaModifierFunction("MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT"),
            dotaModifierFunction("MODIFIER_PROPERTY_MOVESPEED_PERCENTAGE"),
            dotaModifierFunction("MODIFIER_EVENT_ON_ATTACK_LANDED"),
        ];
    }

    public GetModifierBonusStats_Agility(): number { return this.bonusAgility ?? 16; }
    public GetModifierPreAttack_BonusDamage(): number { return this.bonusDamage ?? 22; }
    public GetModifierAttackSpeedBonus_Constant(): number { return this.bonusAttackSpeed ?? 15; }
    public GetModifierMoveSpeedPercentage(): number { return this.bonusMoveSpeedPct ?? 8; }

    public OnAttackLanded(params: ModifierAttackEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!isValidUnit(parent) || params.attacker !== parent) return;
        if (!isValidUnit(params.target) || params.target.IsBuilding() || params.target.IsOther()) return;
        if (params.target.HasModifier("modifier_desolator_buff")) return;
        if (params.target.HasModifier("modifier_blight_stone_buff")) {
            params.target.RemoveModifierByName("modifier_blight_stone_buff");
        }
        params.target.AddNewModifier(parent, this.GetAbility(), "modifier_evo_armorbreaker_rend", {
            duration: this.rendDuration ?? 5,
        });
    }
}

@registerModifier("modifier_evo_armorbreaker_rend")
export class modifier_evo_armorbreaker_rend extends BaseModifier {
    private armorReduction = -5;

    private loadValues(): void {
        const reduction = getAbilitySpecialOr(this.GetAbility(), "rend_armor", -5);
        this.armorReduction = reduction > 0 ? -reduction : reduction;
    }

    public IsHidden(): boolean { return false; }
    public IsDebuff(): boolean { return true; }
    public IsPurgable(): boolean { return true; }
    public GetTexture(): string { return "item_armorbraker"; }
    public OnCreated(_params: Record<string, unknown>): void { this.loadValues(); }
    public OnRefresh(_params: Record<string, unknown>): void { this.loadValues(); }
    public DeclareFunctions(): ModifierFunction[] { return [dotaModifierFunction("MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS")]; }
    public GetModifierPhysicalArmorBonus(): number { return this.armorReduction ?? -5; }
}

@registerItem("item_evo_battle_wrath")
export class item_evo_battle_wrath extends BaseItem {
    public GetIntrinsicModifierName(): string { return "modifier_evo_battle_wrath"; }
}

@registerModifier("modifier_evo_battle_wrath")
export class modifier_evo_battle_wrath extends BaseModifier {
    public IsHidden(): boolean { return true; }
    public IsPurgable(): boolean { return false; }
    public RemoveOnDeath(): boolean { return false; }
    public GetAttributes(): ModifierAttribute { return ModifierAttribute.MULTIPLE; }

    private bonusDamage = 75;
    private bonusAllStats = 15;
    private bonusHealthRegen = 9;
    private bonusManaRegen = 4;
    private quellMelee = 12;
    private quellRanged = 4;
    private cleavePct = 70;
    private cleaveStartWidth = 150;
    private cleaveEndWidth = 360;
    private cleaveDistance = 650;

    private loadValues(): void {
        const a = this.GetAbility();
        this.bonusDamage = getAbilitySpecialOr(a, "bonus_damage", 75);
        this.bonusAllStats = getAbilitySpecialOr(a, "bonus_all_stats", 15);
        this.bonusHealthRegen = getAbilitySpecialOr(a, "bonus_health_regen", 9);
        this.bonusManaRegen = getAbilitySpecialOr(a, "bonus_mana_regen", 4);
        this.quellMelee = getAbilitySpecialOr(a, "quelling_bonus", 12);
        this.quellRanged = getAbilitySpecialOr(a, "quelling_bonus_ranged", 4);
        this.cleavePct = getAbilitySpecialOr(a, "cleave_damage_percent", 70);
        this.cleaveStartWidth = getAbilitySpecialOr(a, "cleave_starting_width", 150);
        this.cleaveEndWidth = getAbilitySpecialOr(a, "cleave_ending_width", 360);
        this.cleaveDistance = getAbilitySpecialOr(a, "cleave_distance", 650);
    }

    public OnCreated(_params: Record<string, unknown>): void { this.loadValues(); }
    public OnRefresh(_params: Record<string, unknown>): void { this.loadValues(); }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT"),
            dotaModifierFunction("MODIFIER_PROPERTY_MANA_REGEN_CONSTANT"),
            dotaModifierFunction("MODIFIER_PROPERTY_PROCATTACK_BONUS_DAMAGE_PHYSICAL"),
            dotaModifierFunction("MODIFIER_EVENT_ON_ATTACK_LANDED"),
        ];
    }

    public GetModifierPreAttack_BonusDamage(): number { return this.bonusDamage ?? 75; }
    public GetModifierBonusStats_Strength(): number { return this.bonusAllStats ?? 15; }
    public GetModifierBonusStats_Agility(): number { return this.bonusAllStats ?? 15; }
    public GetModifierBonusStats_Intellect(): number { return this.bonusAllStats ?? 15; }
    public GetModifierConstantHealthRegen(): number { return this.bonusHealthRegen ?? 9; }
    public GetModifierConstantManaRegen(): number { return this.bonusManaRegen ?? 4; }

    public GetModifierProcAttack_BonusDamage_Physical(params: ModifierAttackEvent): number {
        if (!IsServer()) return 0;
        const parent = this.GetParent();
        if (!isValidUnit(parent) || params.attacker !== parent || parent.IsIllusion()) return 0;
        if (!isValidUnit(params.target) || params.target.IsBuilding() || params.target.IsOther() || params.target.IsHero()) {
            return 0;
        }
        if (params.target.GetTeamNumber() === parent.GetTeamNumber()) return 0;
        return parent.IsRangedAttacker() ? (this.quellRanged ?? 4) : (this.quellMelee ?? 12);
    }

    public OnAttackLanded(params: ModifierAttackEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!isValidUnit(parent) || params.attacker !== parent || parent.IsIllusion() || parent.IsRangedAttacker()) {
            return;
        }
        if (!isValidUnit(params.target) || params.target.IsBuilding() || params.target.IsOther()) return;
        if (params.target.GetTeamNumber() === parent.GetTeamNumber()) return;
        const rawDamage = params.original_damage > 0 ? params.original_damage : params.damage;
        if (rawDamage <= 0) return;

        DoCleaveAttack(
            parent,
            params.target,
            this.GetAbility(),
            rawDamage * ((this.cleavePct ?? 70) / 100),
            this.cleaveStartWidth ?? 150,
            this.cleaveEndWidth ?? 360,
            this.cleaveDistance ?? 650,
            "particles/items_fx/battlefury_cleave.vpcf"
        );
    }
}
