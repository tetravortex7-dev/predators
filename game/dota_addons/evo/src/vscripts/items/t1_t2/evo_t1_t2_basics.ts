import { BaseItem, BaseModifier, dotaModifierFunction, registerItem, registerModifier } from "../../lib/dota_ts_adapter";
import { isHighestCdrItem, isValidUnit } from "../item_helpers";

const SCRIPT_PATH = "items/t1_t2/evo_t1_t2_basics";

const BARK_GUARD_CONFLICTS: readonly string[] = [
    "item_vanguard",
    "item_crimson_guard",
    "item_evo_armor_plate",
    "item_evo_advanced_armor_plate",
    "item_evo_reflect_shield",
];

LinkLuaModifier("modifier_item_evo_mana_amulet", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_item_evo_leaf_buckler", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_item_evo_power_band", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_item_evo_foliant_of_knowledge", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_item_evo_half_octarine_amulet", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_item_evo_tome_of_gaben_newell", SCRIPT_PATH, LuaModifierMotionType.NONE);

function readSpecialOrDefault(ability: CDOTABaseAbility | undefined, key: string, fallback: number): number {
    if (!ability || ability.IsNull()) return fallback;
    const val = ability.GetSpecialValueFor(key);
    return val !== 0 ? val : fallback;
}

function isPrimaryItemCopy(unit: CDOTA_BaseNPC, item: CDOTABaseAbility | undefined): boolean {
    if (!item || item.IsNull() || !IsValidEntity(item)) return false;
    const itemName = item.GetAbilityName();
    for (let slot = 0; slot <= 5; slot++) {
        const slotItem = unit.GetItemInSlot(slot);
        if (slotItem && !slotItem.IsNull() && IsValidEntity(slotItem) && slotItem.GetAbilityName() === itemName) {
            return slotItem === item;
        }
    }
    return false;
}

function hasAnyConflictingBlockItem(unit: CDOTA_BaseNPC): boolean {
    for (const conflict of BARK_GUARD_CONFLICTS) {
        if (unit.HasItemInInventory(conflict)) return true;
    }
    return false;
}

function getActiveItemCdr(parent: CDOTA_BaseNPC, ability: CDOTABaseAbility | undefined, cdrAmount: number): number {
    if (!isValidUnit(parent) || !ability || ability.IsNull()) return 0;
    if (!isPrimaryItemCopy(parent, ability)) return 0;
    return isHighestCdrItem(parent, ability.GetAbilityName()) ? cdrAmount : 0;
}

class EvoPassiveItemModifier extends BaseModifier {
    public IsHidden(): boolean { return true; }
    public IsDebuff(): boolean { return false; }
    public IsPurgable(): boolean { return false; }
    public RemoveOnDeath(): boolean { return false; }
    public GetAttributes(): ModifierAttribute { return ModifierAttribute.MULTIPLE; }
    public OnCreated(_params: object): void { this.readValues(); }
    public OnRefresh(_params: object): void { this.readValues(); }
    protected readValues(): void {}
}

@registerItem("item_evo_mana_amulet")
export class item_evo_mana_amulet extends BaseItem {
    public GetIntrinsicModifierName(): string { return "modifier_item_evo_mana_amulet"; }
}

@registerModifier("modifier_item_evo_mana_amulet")
export class modifier_item_evo_mana_amulet extends EvoPassiveItemModifier {
    public IsHidden(): boolean { return true; }
    private bonusInt = 5;
    private bonusMana = 150;
    private bonusManaRegen = 1.25;
    private spellAmp = 4;

    protected readValues(): void {
        const ability = this.GetAbility();
        this.bonusInt = readSpecialOrDefault(ability, "bonus_intellect", 5);
        this.bonusMana = readSpecialOrDefault(ability, "bonus_mana", 150);
        this.bonusManaRegen = readSpecialOrDefault(ability, "bonus_mana_regen", 1.25);
        this.spellAmp = readSpecialOrDefault(ability, "spell_amp", 4);
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_MANA_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_MANA_REGEN_CONSTANT"),
            dotaModifierFunction("MODIFIER_PROPERTY_SPELL_AMPLIFY_PERCENTAGE"),
        ];
    }

    public GetModifierBonusStats_Intellect(): number { return this.bonusInt ?? 5; }
    public GetModifierManaBonus(): number { return this.bonusMana ?? 150; }
    public GetModifierConstantManaRegen(): number { return this.bonusManaRegen ?? 1.25; }
    public GetModifierSpellAmplifyPercentage(): number { return this.spellAmp ?? 4; }
}

@registerItem("item_evo_leaf_buckler")
export class item_evo_leaf_buckler extends BaseItem {
    public GetIntrinsicModifierName(): string { return "modifier_item_evo_leaf_buckler"; }
}

@registerModifier("modifier_item_evo_leaf_buckler")
export class modifier_item_evo_leaf_buckler extends EvoPassiveItemModifier {
    public IsHidden(): boolean { return true; }
    private bonusArmor = 5;
    private bonusHealth = 150;
    private blockChance = 50;
    private blockDamageMelee = 25;
    private blockDamageRanged = 12;

    protected readValues(): void {
        const ability = this.GetAbility();
        this.bonusArmor = readSpecialOrDefault(ability, "bonus_armor", 5);
        this.bonusHealth = readSpecialOrDefault(ability, "bonus_health", 150);
        this.blockChance = readSpecialOrDefault(ability, "block_chance", 50);
        this.blockDamageMelee = readSpecialOrDefault(ability, "block_damage_melee", 25);
        this.blockDamageRanged = readSpecialOrDefault(ability, "block_damage_ranged", 12);
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_HEALTH_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_PHYSICAL_CONSTANT_BLOCK"),
        ];
    }

    public GetModifierPhysicalArmorBonus(): number { return this.bonusArmor ?? 5; }
    public GetModifierHealthBonus(): number { return this.bonusHealth ?? 150; }

    public GetModifierPhysical_ConstantBlock(_params: ModifierAttackEvent): number {
        if (!IsServer()) return 0;
        const parent = this.GetParent();
        if (!isValidUnit(parent) || !isPrimaryItemCopy(parent, this.GetAbility())) return 0;
        if (hasAnyConflictingBlockItem(parent)) return 0;

        if (RandomInt(1, 100) <= (this.blockChance ?? 50)) {
            return parent.IsRangedAttacker() ? (this.blockDamageRanged ?? 12) : (this.blockDamageMelee ?? 25);
        }
        return 0;
    }
}

@registerItem("item_evo_power_band")
export class item_evo_power_band extends BaseItem {
    public GetIntrinsicModifierName(): string { return "modifier_item_evo_power_band"; }
}

@registerModifier("modifier_item_evo_power_band")
export class modifier_item_evo_power_band extends EvoPassiveItemModifier {
    public IsHidden(): boolean { return true; }
    private bonusAllStats = 8;
    private bonusHealth = 75;
    private bonusMana = 75;
    private bonusHealthRegen = 1;
    private bonusManaRegen = 1;

    protected readValues(): void {
        const ability = this.GetAbility();
        this.bonusAllStats = readSpecialOrDefault(ability, "bonus_all_stats", 8);
        this.bonusHealth = readSpecialOrDefault(ability, "bonus_health", 75);
        this.bonusMana = readSpecialOrDefault(ability, "bonus_mana", 75);
        this.bonusHealthRegen = readSpecialOrDefault(ability, "bonus_health_regen", 1);
        this.bonusManaRegen = readSpecialOrDefault(ability, "bonus_mana_regen", 1);
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_HEALTH_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_MANA_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT"),
            dotaModifierFunction("MODIFIER_PROPERTY_MANA_REGEN_CONSTANT"),
        ];
    }

    public GetModifierBonusStats_Strength(): number { return this.bonusAllStats ?? 8; }
    public GetModifierBonusStats_Agility(): number { return this.bonusAllStats ?? 8; }
    public GetModifierBonusStats_Intellect(): number { return this.bonusAllStats ?? 8; }
    public GetModifierHealthBonus(): number { return this.bonusHealth ?? 75; }
    public GetModifierManaBonus(): number { return this.bonusMana ?? 75; }
    public GetModifierConstantHealthRegen(): number { return this.bonusHealthRegen ?? 1; }
    public GetModifierConstantManaRegen(): number { return this.bonusManaRegen ?? 1; }
}

@registerItem("item_evo_foliant_of_knowledge")
export class item_evo_foliant_of_knowledge extends BaseItem {
    public GetIntrinsicModifierName(): string { return "modifier_item_evo_foliant_of_knowledge"; }
}

@registerModifier("modifier_item_evo_foliant_of_knowledge")
export class modifier_item_evo_foliant_of_knowledge extends EvoPassiveItemModifier {
    public IsHidden(): boolean { return true; }
    private bonusHealth = 200;
    private bonusMana = 200;
    private bonusManaRegen = 2.5;
    private manaPerKill = 4;
    private manaPerHeroKill = 100;

    protected readValues(): void {
        const ability = this.GetAbility();
        this.bonusHealth = readSpecialOrDefault(ability, "bonus_health", 200);
        this.bonusMana = readSpecialOrDefault(ability, "bonus_mana", 200);
        this.bonusManaRegen = readSpecialOrDefault(ability, "bonus_mana_regen", 2.5);
        this.manaPerKill = readSpecialOrDefault(ability, "mana_per_kill", 4);
        this.manaPerHeroKill = readSpecialOrDefault(ability, "mana_per_hero_kill", 100);
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_HEALTH_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_MANA_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_MANA_REGEN_CONSTANT"),
            dotaModifierFunction("MODIFIER_EVENT_ON_DEATH"),
        ];
    }

    public GetModifierHealthBonus(): number { return this.bonusHealth ?? 200; }
    public GetModifierManaBonus(): number { return this.bonusMana ?? 200; }
    public GetModifierConstantManaRegen(): number { return this.bonusManaRegen ?? 2.5; }

    public OnDeath(params: ModifierInstanceEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!isValidUnit(parent) || !isPrimaryItemCopy(parent, this.GetAbility())) return;
        if (params.attacker !== parent) return;
        if (!isValidUnit(params.unit) || params.unit === parent) return;

        if (params.unit.IsRealHero() && params.unit.GetTeamNumber() !== parent.GetTeamNumber()) {
            parent.GiveMana(this.manaPerHeroKill ?? 100);
        } else {
            parent.GiveMana(this.manaPerKill ?? 4);
        }
    }
}

@registerItem("item_evo_half_octarine_amulet")
export class item_evo_half_octarine_amulet extends BaseItem {
    public GetIntrinsicModifierName(): string { return "modifier_item_evo_half_octarine_amulet"; }
}

@registerModifier("modifier_item_evo_half_octarine_amulet")
export class modifier_item_evo_half_octarine_amulet extends EvoPassiveItemModifier {
    public IsHidden(): boolean { return true; }
    private bonusInt = 12;
    private bonusManaRegen = 2;
    private cooldownReduction = 12;

    protected readValues(): void {
        const ability = this.GetAbility();
        this.bonusInt = readSpecialOrDefault(ability, "bonus_intellect", 12);
        this.bonusManaRegen = readSpecialOrDefault(ability, "bonus_mana_regen", 2);
        this.cooldownReduction = readSpecialOrDefault(ability, "cooldown_reduction", 12);
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_MANA_REGEN_CONSTANT"),
            dotaModifierFunction("MODIFIER_PROPERTY_COOLDOWN_PERCENTAGE"),
        ];
    }

    public GetModifierBonusStats_Intellect(): number { return this.bonusInt ?? 12; }
    public GetModifierConstantManaRegen(): number { return this.bonusManaRegen ?? 2; }

    public GetModifierPercentageCooldown(_event: ModifierAbilityEvent): number {
        return getActiveItemCdr(this.GetParent(), this.GetAbility(), this.cooldownReduction ?? 12);
    }
}

@registerItem("item_evo_tome_of_gaben_newell")
export class item_evo_tome_of_gaben_newell extends BaseItem {
    public GetIntrinsicModifierName(): string { return "modifier_item_evo_tome_of_gaben_newell"; }
}

@registerModifier("modifier_item_evo_tome_of_gaben_newell")
export class modifier_item_evo_tome_of_gaben_newell extends EvoPassiveItemModifier {
    public IsHidden(): boolean { return true; }
    private bonusHealth = 425;
    private bonusMana = 425;
    private bonusInt = 12;
    private bonusManaRegen = 2.5;
    private cooldownReduction = 25;

    protected readValues(): void {
        const ability = this.GetAbility();
        this.bonusHealth = readSpecialOrDefault(ability, "bonus_health", 425);
        this.bonusMana = readSpecialOrDefault(ability, "bonus_mana", 425);
        this.bonusInt = readSpecialOrDefault(ability, "bonus_intellect", 12);
        this.bonusManaRegen = readSpecialOrDefault(ability, "bonus_mana_regen", 2.5);
        this.cooldownReduction = readSpecialOrDefault(ability, "cooldown_reduction", 25);
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_HEALTH_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_MANA_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_MANA_REGEN_CONSTANT"),
            dotaModifierFunction("MODIFIER_PROPERTY_COOLDOWN_PERCENTAGE"),
        ];
    }

    public GetModifierHealthBonus(): number { return this.bonusHealth ?? 425; }
    public GetModifierManaBonus(): number { return this.bonusMana ?? 425; }
    public GetModifierBonusStats_Intellect(): number { return this.bonusInt ?? 12; }
    public GetModifierConstantManaRegen(): number { return this.bonusManaRegen ?? 2.5; }

    public GetModifierPercentageCooldown(_event: ModifierAbilityEvent): number {
        return getActiveItemCdr(this.GetParent(), this.GetAbility(), this.cooldownReduction ?? 25);
    }
}
