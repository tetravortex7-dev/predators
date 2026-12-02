import { BaseItem, BaseModifier, dotaModifierFunction, dotaModifierState, registerItem, registerModifier } from "../../lib/dota_ts_adapter";
import { getItemPotencyMultiplier, isValidUnit } from "../item_helpers";

const SCRIPT_PATH = "items/t3/evo_t3_utility";
const mf = dotaModifierFunction;

LinkLuaModifier("modifier_evo_brawlers_gauntlets", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_fireblend_passive", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_fireblend_cauterize", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_greater_treads", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_cute_broonch_passive", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_cute_broonch_debuff", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_helm_of_the_martyr_passive", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_sleipnir_boots_passive", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_sleipnir_boots_active", SCRIPT_PATH, LuaModifierMotionType.NONE);

type BrawlerItemState = CDOTA_Item & { __brawlerCreepKills?: number };
type TreadsItemState = CDOTA_Item & { __treadsAttrIndex?: number };

function readSpecial(ab: CDOTABaseAbility | undefined, key: string, fallback: number): number {
    return ab && !ab.IsNull() ? ab.GetSpecialValueFor(key) : fallback;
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

function findEnemiesInRadius(caster: CDOTA_BaseNPC, radius: number): CDOTA_BaseNPC[] {
    return FindUnitsInRadius(caster.GetTeamNumber(), caster.GetAbsOrigin(), undefined, radius, UnitTargetTeam.ENEMY, UnitTargetType.HERO | UnitTargetType.BASIC, UnitTargetFlags.NONE, FindOrder.ANY, false);
}

@registerItem("item_evo_brawlers_gauntlets")
export class item_evo_brawlers_gauntlets extends BaseItem {
    GetIntrinsicModifierName(): string { return "modifier_evo_brawlers_gauntlets"; }
}

@registerModifier("modifier_evo_brawlers_gauntlets")
export class modifier_evo_brawlers_gauntlets extends BaseModifier {
    private bonusDamage!: number;
    private bonusArmor!: number;
    private bonusHpRegen!: number;
    private creepsPerCharge!: number;
    private maxCharges!: number;
    private damagePerCharge!: number;
    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return false; }
    IsPurgable(): boolean { return false; }
    RemoveOnDeath(): boolean { return false; }
    GetAttributes(): ModifierAttribute { return ModifierAttribute.MULTIPLE; }
    GetTexture(): string { return "item_glovs"; }
    OnCreated(): void {
        const ab = this.GetAbility() as BrawlerItemState | undefined;
        this.bonusDamage = readSpecial(ab, "bonus_damage", 26);
        this.bonusArmor = readSpecial(ab, "bonus_armor", 5);
        this.bonusHpRegen = readSpecial(ab, "bonus_hp_regen", 5);
        this.creepsPerCharge = readSpecial(ab, "creeps_per_charge", 33);
        this.maxCharges = readSpecial(ab, "max_charges", 20);
        this.damagePerCharge = readSpecial(ab, "damage_per_charge", 2);
        if (!IsServer() || !ab || ab.IsNull()) return;
        const charges = Math.min(this.maxCharges, Math.max(0, ab.GetCurrentCharges()));
        if (this.GetStackCount() !== charges) this.SetStackCount(charges);
    }
    OnRefresh(): void { this.OnCreated(); }
    DeclareFunctions(): ModifierFunction[] {
        return [mf("MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE"), mf("MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS"), mf("MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT"), mf("MODIFIER_PROPERTY_TOOLTIP"), mf("MODIFIER_EVENT_ON_DEATH")];
    }
    GetModifierPreAttack_BonusDamage(): number { return (this.bonusDamage ?? 26) + this.GetStackCount() * (this.damagePerCharge ?? 2); }
    GetModifierPhysicalArmorBonus(): number { return this.bonusArmor ?? 5; }
    GetModifierConstantHealthRegen(): number { return this.bonusHpRegen ?? 5; }
    OnTooltip(): number { return this.GetStackCount() * (this.damagePerCharge ?? 2); }
    OnDeath(params: ModifierInstanceEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const ab = this.GetAbility() as BrawlerItemState | undefined;
        if (!isValidUnit(parent) || !ab || ab.IsNull() || parent.IsIllusion() || !parent.IsRealHero()) return;
        if (!isPrimaryItemCopy(parent, ab) || params.attacker !== parent) return;
        const victim = params.unit;
        if (!isValidUnit(victim) || victim === parent || victim.IsHero() || victim.IsBuilding() || victim.IsOther()) return;
        if (victim.GetTeamNumber() === parent.GetTeamNumber()) return;
        const maxCharges = this.maxCharges ?? 20;
        const perCharge = Math.max(1, this.creepsPerCharge ?? 33);
        let charges = Math.min(maxCharges, Math.max(0, ab.GetCurrentCharges()));
        if (charges >= maxCharges) {
            if (this.GetStackCount() !== charges) this.SetStackCount(charges);
            return;
        }
        let kills = (ab.__brawlerCreepKills ?? 0) + 1;
        while (charges < maxCharges && kills >= perCharge) { kills -= perCharge; charges += 1; }
        ab.__brawlerCreepKills = charges >= maxCharges ? 0 : kills;
        if (charges !== ab.GetCurrentCharges()) { ab.SetCurrentCharges(charges); this.SetStackCount(charges); }
    }
}

@registerItem("item_evo_fireblend")
export class item_evo_fireblend extends BaseItem {
    GetIntrinsicModifierName(): string { return "modifier_evo_fireblend_passive"; }
}

@registerModifier("modifier_evo_fireblend_passive")
export class modifier_evo_fireblend_passive extends BaseModifier {
    private bonusDamage!: number;
    private bonusHealth!: number;
    private debuffDuration!: number;
    IsHidden(): boolean { return true; }
    IsPurgable(): boolean { return false; }
    GetAttributes(): ModifierAttribute { return ModifierAttribute.MULTIPLE; }
    OnCreated(): void {
        const ab = this.GetAbility();
        this.bonusDamage = readSpecial(ab, "bonus_damage", 26);
        this.bonusHealth = readSpecial(ab, "bonus_health", 250);
        this.debuffDuration = readSpecial(ab, "debuff_duration", 3.5);
    }
    OnRefresh(): void { this.OnCreated(); }
    DeclareFunctions(): ModifierFunction[] {
        return [mf("MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE"), mf("MODIFIER_PROPERTY_HEALTH_BONUS"), mf("MODIFIER_EVENT_ON_ATTACK_LANDED")];
    }
    GetModifierPreAttack_BonusDamage(): number { return this.bonusDamage ?? 26; }
    GetModifierHealthBonus(): number { return this.bonusHealth ?? 250; }
    OnAttackLanded(params: ModifierAttackEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const ab = this.GetAbility();
        if (!isValidUnit(parent) || !ab || ab.IsNull() || parent.IsIllusion()) return;
        if (params.attacker !== parent || !isPrimaryItemCopy(parent, ab)) return;
        const target = params.target;
        if (!isValidUnit(target) || !target.IsAlive() || target.IsBuilding() || target.IsOther()) return;
        if (target.GetTeamNumber() === parent.GetTeamNumber()) return;
        target.AddNewModifier(parent, ab, "modifier_evo_fireblend_cauterize", { duration: this.debuffDuration ?? 3.5 });
    }
}

@registerModifier("modifier_evo_fireblend_cauterize")
export class modifier_evo_fireblend_cauterize extends BaseModifier {
    private healReduction!: number;
    private dps!: number;
    private tickInterval!: number;
    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return true; }
    IsPurgable(): boolean { return true; }
    GetTexture(): string { return "item_fireblend"; }
    OnCreated(): void { this.initValues(); if (IsServer()) this.StartIntervalThink(this.tickInterval); }
    OnRefresh(): void { this.initValues(); }
    private initValues(): void {
        const ab = this.GetAbility();
        this.healReduction = readSpecial(ab, "heal_reduction", 33);
        this.dps = readSpecial(ab, "dps", 25);
        this.tickInterval = readSpecial(ab, "tick_interval", 0.5);
    }
    DeclareFunctions(): ModifierFunction[] {
        return [mf("MODIFIER_PROPERTY_HEAL_AMPLIFY_PERCENTAGE_TARGET"), mf("MODIFIER_PROPERTY_HP_REGEN_AMPLIFY_PERCENTAGE"), mf("MODIFIER_PROPERTY_LIFESTEAL_AMPLIFY_PERCENTAGE"), mf("MODIFIER_PROPERTY_TOOLTIP")];
    }
    GetModifierHealAmplify_PercentageTarget(): number { return -(this.healReduction ?? 33); }
    GetModifierHPRegenAmplify_Percentage(): number { return -(this.healReduction ?? 33); }
    GetModifierLifestealRegenAmplify_Percentage(): number { return -(this.healReduction ?? 33); }
    OnTooltip(): number { return this.dps ?? 25; }
    OnIntervalThink(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const caster = this.GetCaster();
        const ab = this.GetAbility();
        if (!isValidUnit(parent) || !parent.IsAlive() || !isValidUnit(caster)) return;
        ApplyDamage({ victim: parent, attacker: caster, ability: ab && !ab.IsNull() ? ab : undefined, damage: (this.dps ?? 25) * (this.tickInterval ?? 0.5), damage_type: DamageTypes.MAGICAL });
    }
}

@registerItem("item_evo_greater_treads")
export class item_evo_greater_treads extends BaseItem {
    GetIntrinsicModifierName(): string { return "modifier_evo_greater_treads"; }
    ProcsMagicStick(): boolean { return false; }
    private findOwnModifier(): CDOTA_Buff | undefined {
        const caster = this.GetCaster();
        if (!isValidUnit(caster)) return undefined;
        const finder = (caster as unknown as { FindAllModifiersByName?: (name: string) => CDOTA_Buff[] }).FindAllModifiersByName;
        if (finder !== undefined) {
            for (const mod of caster.FindAllModifiersByName("modifier_evo_greater_treads")) {
                if (mod && !mod.IsNull() && mod.GetAbility() === this) return mod;
            }
        }
        return undefined;
    }
    GetAbilityTextureName(): string {
        const caster = this.GetCaster();
        let idx = 0;
        if (caster && !caster.IsNull()) {
            const ownMod = IsServer() ? this.findOwnModifier() : undefined;
            idx = ownMod ? ownMod.GetStackCount() : caster.GetModifierStackCount("modifier_evo_greater_treads", caster);
        }
        return idx === 1 ? "item_bootz_agi" : idx === 2 ? "item_bootz_int" : "item_bootz_str";
    }
    OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        if (!isValidUnit(caster)) return;
        const mod = this.findOwnModifier();
        if (!mod) return;
        const next = (mod.GetStackCount() + 1) % 3;
        (this as unknown as TreadsItemState).__treadsAttrIndex = next;
        mod.SetStackCount(next);
        if (caster.IsHero()) caster.CalculateStatBonus(true);
    }
}

@registerModifier("modifier_evo_greater_treads")
export class modifier_evo_greater_treads extends BaseModifier {
    private bonusMsMelee!: number;
    private bonusMsRanged!: number;
    private bonusAs!: number;
    private bonusAll!: number;
    private bonusSelected!: number;
    IsHidden(): boolean { return true; }
    IsPurgable(): boolean { return false; }
    RemoveOnDeath(): boolean { return false; }
    GetAttributes(): ModifierAttribute { return ModifierAttribute.MULTIPLE; }
    OnCreated(): void {
        this.initValues();
        if (!IsServer()) return;
        const ab = this.GetAbility() as TreadsItemState | undefined;
        this.SetStackCount((ab && !ab.IsNull() ? (ab.__treadsAttrIndex ?? 0) : 0) % 3);
    }
    OnRefresh(): void { this.initValues(); }
    private initValues(): void {
        const ab = this.GetAbility();
        this.bonusMsMelee = readSpecial(ab, "bonus_ms_melee", 60);
        this.bonusMsRanged = readSpecial(ab, "bonus_ms_ranged", 50);
        this.bonusAs = readSpecial(ab, "bonus_attack_speed", 30);
        this.bonusAll = readSpecial(ab, "bonus_all_stats", 6);
        this.bonusSelected = readSpecial(ab, "bonus_selected_stat", 14);
    }
    DeclareFunctions(): ModifierFunction[] {
        return [mf("MODIFIER_PROPERTY_MOVESPEED_BONUS_UNIQUE"), mf("MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT"), mf("MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"), mf("MODIFIER_PROPERTY_STATS_AGILITY_BONUS"), mf("MODIFIER_PROPERTY_STATS_INTELLECT_BONUS")];
    }
    GetModifierMoveSpeedBonus_Special_Boots(): number {
        const parent = this.GetParent();
        if (!isValidUnit(parent)) return this.bonusMsMelee ?? 60;
        return parent.IsRangedAttacker() ? (this.bonusMsRanged ?? 50) : (this.bonusMsMelee ?? 60);
    }
    GetModifierAttackSpeedBonus_Constant(): number { return this.bonusAs ?? 30; }
    GetModifierBonusStats_Strength(): number { return (this.bonusAll ?? 6) + (this.GetStackCount() === 0 ? (this.bonusSelected ?? 14) : 0); }
    GetModifierBonusStats_Agility(): number { return (this.bonusAll ?? 6) + (this.GetStackCount() === 1 ? (this.bonusSelected ?? 14) : 0); }
    GetModifierBonusStats_Intellect(): number { return (this.bonusAll ?? 6) + (this.GetStackCount() === 2 ? (this.bonusSelected ?? 14) : 0); }
}

@registerItem("item_evo_cute_broonch")
export class item_evo_cute_broonch extends BaseItem {
    GetIntrinsicModifierName(): string { return "modifier_evo_cute_broonch_passive"; }
    OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        if (!isValidUnit(caster)) return;
        const dmg = this.GetSpecialValueFor("active_damage") * getItemPotencyMultiplier(caster);
        const duration = this.GetSpecialValueFor("debuff_duration");
        for (const enemy of findEnemiesInRadius(caster, this.GetSpecialValueFor("radius"))) {
            if (!isValidUnit(enemy) || !enemy.IsAlive()) continue;
            enemy.AddNewModifier(caster, this, "modifier_evo_cute_broonch_debuff", { duration });
            ApplyDamage({ victim: enemy, attacker: caster, ability: this, damage: dmg, damage_type: DamageTypes.MAGICAL });
        }
        caster.EmitSound("DOTA_Item.VeilofDiscord.Activate");
    }
}

@registerModifier("modifier_evo_cute_broonch_passive")
export class modifier_evo_cute_broonch_passive extends BaseModifier {
    private bonusInt!: number;
    private bonusHealth!: number;
    private spellLifesteal!: number;
    IsHidden(): boolean { return true; }
    IsPurgable(): boolean { return false; }
    GetAttributes(): ModifierAttribute { return ModifierAttribute.MULTIPLE; }
    OnCreated(): void {
        const ab = this.GetAbility();
        this.bonusInt = readSpecial(ab, "bonus_intellect", 22);
        this.bonusHealth = readSpecial(ab, "bonus_health", 200);
        this.spellLifesteal = readSpecial(ab, "spell_lifesteal", 20);
    }
    OnRefresh(): void { this.OnCreated(); }
    DeclareFunctions(): ModifierFunction[] {
        return [mf("MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"), mf("MODIFIER_PROPERTY_HEALTH_BONUS"), mf("MODIFIER_EVENT_ON_TAKEDAMAGE")];
    }
    GetModifierBonusStats_Intellect(): number { return this.bonusInt ?? 22; }
    GetModifierHealthBonus(): number { return this.bonusHealth ?? 200; }
    OnTakeDamage(event: ModifierInstanceEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const ab = this.GetAbility();
        if (!isValidUnit(parent) || !ab || ab.IsNull() || parent.IsIllusion() || !isPrimaryItemCopy(parent, ab)) return;
        if (event.attacker !== parent || event.damage <= 0) return;
        if ((event.damage_flags & (DamageFlag.REFLECTION | DamageFlag.NO_SPELL_LIFESTEAL)) !== 0) return;
        if (event.damage_category !== DamageCategory.SPELL || !event.inflictor || event.inflictor.IsNull()) return;
        const victim = event.unit;
        if (!isValidUnit(victim) || !victim.IsAlive() || victim.IsBuilding() || victim.IsOther()) return;
        if (victim.GetTeamNumber() === parent.GetTeamNumber()) return;
        const heal = event.damage * ((this.spellLifesteal ?? 20) / 100);
        if (heal > 0) {
            parent.Heal(heal, ab);
            const pfx = ParticleManager.CreateParticle("particles/generic_gameplay/generic_lifesteal.vpcf", ParticleAttachment.ABSORIGIN_FOLLOW, parent);
            ParticleManager.ReleaseParticleIndex(pfx);
        }
    }
}

@registerModifier("modifier_evo_cute_broonch_debuff")
export class modifier_evo_cute_broonch_debuff extends BaseModifier {
    private spellAmpDebuff!: number;
    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return true; }
    IsPurgable(): boolean { return true; }
    GetTexture(): string { return "item_broonch"; }
    OnCreated(): void { this.spellAmpDebuff = readSpecial(this.GetAbility(), "spell_amp_debuff", 12); }
    OnRefresh(): void { this.spellAmpDebuff = readSpecial(this.GetAbility(), "spell_amp_debuff", 12); }
    DeclareFunctions(): ModifierFunction[] { return [mf("MODIFIER_PROPERTY_INCOMING_DAMAGE_PERCENTAGE"), mf("MODIFIER_PROPERTY_TOOLTIP")]; }
    GetModifierIncomingDamage_Percentage(event: ModifierAttackEvent): number {
        if (event.damage_category !== DamageCategory.SPELL) return 0;
        const parent = this.GetParent();
        if (!isValidUnit(parent)) return 0;
        if (parent.HasModifier("modifier_item_veil_of_discord_debuff") || parent.HasModifier("modifier_item_bloodstone_aura") || parent.HasModifier("modifier_item_bloodstone_drained") || parent.HasModifier("modifier_evo_archmages_staff_debuff")) return 0;
        return this.spellAmpDebuff ?? 12;
    }
    OnTooltip(): number { return this.spellAmpDebuff ?? 12; }
}

@registerItem("item_evo_helm_of_the_martyr")
export class item_evo_helm_of_the_martyr extends BaseItem {
    GetIntrinsicModifierName(): string { return "modifier_evo_helm_of_the_martyr_passive"; }
    OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        if (!isValidUnit(caster) || !caster.IsAlive()) return;
        const currentHp = caster.GetHealth();
        const spend = Math.min(this.GetSpecialValueFor("max_hp_cost"), Math.floor(currentHp * (this.GetSpecialValueFor("hp_cost_pct") / 100)));
        const actualSpend = Math.min(spend, Math.max(0, Math.floor(currentHp) - 1));
        if (actualSpend > 0) caster.ModifyHealth(Math.max(1, currentHp - actualSpend), this, false, 0);
        caster.Purge(false, true, false, false, false);
        if (actualSpend > 0) {
            const dmg = actualSpend;
            for (const enemy of findEnemiesInRadius(caster, this.GetSpecialValueFor("radius"))) {
                if (!isValidUnit(enemy) || !enemy.IsAlive()) continue;
                ApplyDamage({ victim: enemy, attacker: caster, ability: this, damage: dmg, damage_type: DamageTypes.MAGICAL });
            }
        }
        caster.EmitSound("DOTA_Item.SoulRing.Activate");
    }
}

@registerModifier("modifier_evo_helm_of_the_martyr_passive")
export class modifier_evo_helm_of_the_martyr_passive extends BaseModifier {
    private bonusHealth!: number;
    private bonusStrength!: number;
    private bonusArmor!: number;
    private bonusHpRegen!: number;
    IsHidden(): boolean { return true; }
    IsPurgable(): boolean { return false; }
    GetAttributes(): ModifierAttribute { return ModifierAttribute.MULTIPLE; }
    OnCreated(): void {
        const ab = this.GetAbility();
        this.bonusHealth = readSpecial(ab, "bonus_health", 250);
        this.bonusStrength = readSpecial(ab, "bonus_strength", 6);
        this.bonusArmor = readSpecial(ab, "bonus_armor", 6);
        this.bonusHpRegen = readSpecial(ab, "bonus_hp_regen", 4);
    }
    OnRefresh(): void { this.OnCreated(); }
    DeclareFunctions(): ModifierFunction[] {
        return [mf("MODIFIER_PROPERTY_HEALTH_BONUS"), mf("MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"), mf("MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS"), mf("MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT")];
    }
    GetModifierHealthBonus(): number { return this.bonusHealth ?? 250; }
    GetModifierBonusStats_Strength(): number { return this.bonusStrength ?? 6; }
    GetModifierPhysicalArmorBonus(): number { return this.bonusArmor ?? 6; }
    GetModifierConstantHealthRegen(): number { return this.bonusHpRegen ?? 4; }
}

@registerItem("item_evo_sleipnir_boots")
export class item_evo_sleipnir_boots extends BaseItem {
    GetIntrinsicModifierName(): string { return "modifier_evo_sleipnir_boots_passive"; }
    OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        if (!isValidUnit(caster)) return;
        caster.GiveMana(this.GetSpecialValueFor("restore_mana"));
        caster.Purge(false, true, false, false, false);
        caster.AddNewModifier(caster, this, "modifier_evo_sleipnir_boots_active", { duration: this.GetSpecialValueFor("active_duration") });
        caster.EmitSound("DOTA_Item.ArcaneBoots.Activate");
    }
}

@registerModifier("modifier_evo_sleipnir_boots_passive")
export class modifier_evo_sleipnir_boots_passive extends BaseModifier {
    private bonusMs!: number;
    private bonusMana!: number;
    private bonusManaRegen!: number;
    private castRangeBonus!: number;
    IsHidden(): boolean { return true; }
    IsPurgable(): boolean { return false; }
    GetAttributes(): ModifierAttribute { return ModifierAttribute.MULTIPLE; }
    OnCreated(): void {
        const ab = this.GetAbility();
        this.bonusMs = readSpecial(ab, "bonus_movement_speed", 65);
        this.bonusMana = readSpecial(ab, "bonus_mana", 450);
        this.bonusManaRegen = readSpecial(ab, "bonus_mana_regen", 3.5);
        this.castRangeBonus = readSpecial(ab, "cast_range_bonus", 225);
    }
    OnRefresh(): void { this.OnCreated(); }
    DeclareFunctions(): ModifierFunction[] {
        return [mf("MODIFIER_PROPERTY_MOVESPEED_BONUS_UNIQUE"), mf("MODIFIER_PROPERTY_MANA_BONUS"), mf("MODIFIER_PROPERTY_MANA_REGEN_CONSTANT"), mf("MODIFIER_PROPERTY_CAST_RANGE_BONUS")];
    }
    GetModifierMoveSpeedBonus_Special_Boots(): number { return this.bonusMs ?? 65; }
    GetModifierManaBonus(): number { return this.bonusMana ?? 450; }
    GetModifierConstantManaRegen(): number { return this.bonusManaRegen ?? 3.5; }
    GetModifierCastRangeBonus(): number {
        const parent = this.GetParent();
        if (!isValidUnit(parent)) return 0;
        if (parent.HasItemInInventory("item_aether_lens") || parent.HasItemInInventory("item_evo_durandal")) return 0;
        return this.castRangeBonus ?? 225;
    }
}

@registerModifier("modifier_evo_sleipnir_boots_active")
export class modifier_evo_sleipnir_boots_active extends BaseModifier {
    private activeMsPct!: number;
    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return false; }
    IsPurgable(): boolean { return true; }
    GetTexture(): string { return "item_sleipnir"; }
    OnCreated(): void { this.activeMsPct = readSpecial(this.GetAbility(), "active_ms_pct", 25); }
    OnRefresh(): void { this.activeMsPct = readSpecial(this.GetAbility(), "active_ms_pct", 25); }
    DeclareFunctions(): ModifierFunction[] { return [mf("MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE")]; }
    GetModifierMoveSpeedBonus_Percentage(): number { return this.activeMsPct ?? 25; }
    CheckState(): Partial<Record<ModifierState, boolean>> { return { [dotaModifierState("MODIFIER_STATE_NO_UNIT_COLLISION")]: true }; }
}
