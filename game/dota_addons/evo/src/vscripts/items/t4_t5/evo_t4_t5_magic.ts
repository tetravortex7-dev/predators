import { BaseItem, BaseModifier, dotaModifierFunction, registerItem, registerModifier } from "../../lib/dota_ts_adapter";
import {
    EvoItemStateStore, getItemPotencyMultiplier, isHeroOrBoss,
    isValidUnit, isWardOrBioTurret, registerBarrier, unregisterBarrier,
} from "../item_helpers";

const SCRIPT_PATH = "items/t4_t5/evo_t4_t5_magic";

for (const modName of [
    "modifier_evo_ahura_mazdah_passive", "modifier_evo_ahura_mazdah_barrier", "modifier_evo_bounty_katana_passive",
    "modifier_evo_solomons_grimoire_passive", "modifier_evo_solomons_grimoire_plague", "modifier_evo_aegis_cloak_passive",
    "modifier_evo_aegis_cloak_barrier", "modifier_evo_archmages_staff_passive", "modifier_evo_archmages_staff_debuff",
    "modifier_evo_soul_shard_passive", "modifier_evo_soul_shard_debuff",
]) LinkLuaModifier(modName, SCRIPT_PATH, LuaModifierMotionType.NONE);

function readSpecial(ab: CDOTABaseAbility | undefined, key: string, fallback: number): number {
    if (!ab || ab.IsNull()) return fallback;
    const val = ab.GetSpecialValueFor(key);
    return val !== 0 ? val : fallback;
}

function loadSpecs(ab: CDOTABaseAbility | undefined, defaults: Record<string, number>): Record<string, number> {
    const out: Record<string, number> = {};
    for (const [k, d] of Object.entries(defaults)) out[k] = readSpecial(ab, k, d);
    return out;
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

class EvoStatItemModifier extends BaseModifier {
    protected v!: Record<string, number>;
    protected getDefaults(): Record<string, number> { return {}; }
    IsPurgable(): boolean { return false; }
    RemoveOnDeath(): boolean { return false; }
    GetAttributes(): ModifierAttribute { return ModifierAttribute.MULTIPLE; }
    OnCreated(_params?: object): void { this.v = loadSpecs(this.GetAbility(), this.getDefaults()); }
    OnRefresh(_params?: object): void { this.v = loadSpecs(this.GetAbility(), this.getDefaults()); }
    DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"), dotaModifierFunction("MODIFIER_PROPERTY_STATS_AGILITY_BONUS"), dotaModifierFunction("MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_HEALTH_BONUS"), dotaModifierFunction("MODIFIER_PROPERTY_MANA_BONUS"), dotaModifierFunction("MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_MAGICAL_RESISTANCE_BONUS"), dotaModifierFunction("MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT"), dotaModifierFunction("MODIFIER_PROPERTY_MANA_REGEN_CONSTANT"),
            dotaModifierFunction("MODIFIER_PROPERTY_SPELL_AMPLIFY_PERCENTAGE"), dotaModifierFunction("MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT"), dotaModifierFunction("MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE"),
            dotaModifierFunction("MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE"),
        ];
    }
    GetModifierBonusStats_Strength(): number { return this.v?.bonus_all_stats ?? 0; }
    GetModifierBonusStats_Agility(): number { return (this.v?.bonus_all_stats ?? 0) + (this.v?.bonus_agility ?? 0); }
    GetModifierBonusStats_Intellect(): number { return (this.v?.bonus_all_stats ?? 0) + (this.v?.bonus_intellect ?? 0); }
    GetModifierHealthBonus(): number { return this.v?.bonus_health ?? 0; }
    GetModifierManaBonus(): number { return this.v?.bonus_mana ?? 0; }
    GetModifierPhysicalArmorBonus(): number { return this.v?.bonus_armor ?? 0; }
    GetModifierMagicalResistanceBonus(): number { return this.v?.bonus_magic_resist ?? 0; }
    GetModifierConstantHealthRegen(): number { return this.v?.bonus_hp_regen ?? 0; }
    GetModifierConstantManaRegen(): number { return this.v?.bonus_mana_regen ?? 0; }
    GetModifierSpellAmplify_Percentage(): number { return this.v?.spell_amp ?? 0; }
    GetModifierAttackSpeedBonus_Constant(): number { return this.v?.bonus_attack_speed ?? 0; }
    GetModifierPreAttack_BonusDamage(): number { return this.v?.bonus_damage ?? 0; }
    GetModifierMoveSpeedBonus_Percentage(): number { return this.v?.bonus_movement_speed_pct ?? 0; }
}

class EvoUniversalBarrierBase extends BaseModifier {
    protected maxBarrier!: number;
    protected remaining!: number;
    protected getBarrierKey(): string { return "evo_universal"; }
    protected getDefaultBarrierAmount(): number { return 250; }
    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return false; }
    IsPurgable(): boolean { return true; }
    OnCreated(params: { amount?: number }): void {
        this.maxBarrier = this.getDefaultBarrierAmount();
        this.remaining = this.maxBarrier;
        this.SetHasCustomTransmitterData(true);
        if (IsServer()) this.applyShieldAmount(params.amount);
    }
    OnRefresh(params: { amount?: number }): void { if (IsServer()) this.applyShieldAmount(params.amount); }
    private applyShieldAmount(rawAmount?: number): void {
        const parent = this.GetParent();
        if (!isValidUnit(parent)) return;
        const amount = Math.max(1, Math.ceil(rawAmount ?? this.getDefaultBarrierAmount()));
        this.maxBarrier = amount;
        this.remaining = amount;
        this.SetStackCount(amount);
        this.SendBuffRefreshToClients();
        registerBarrier(parent, this.getBarrierKey(), {
            kind: "universal",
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
    AddCustomTransmitterData(): { maxBarrier: number } { return { maxBarrier: this.maxBarrier ?? this.getDefaultBarrierAmount() }; }
    HandleCustomTransmitterData(data: { maxBarrier?: number }): void { this.maxBarrier = data.maxBarrier ?? this.getDefaultBarrierAmount(); }
    OnDestroy(): void { if (IsServer()) unregisterBarrier(this.GetParent(), this.getBarrierKey()); }
    DeclareFunctions(): ModifierFunction[] { return [dotaModifierFunction("MODIFIER_PROPERTY_INCOMING_DAMAGE_CONSTANT")]; }
    GetModifierIncomingDamageConstant(event: ModifierAttackEvent): number {
        if (IsClient()) return event.report_max ? (this.maxBarrier ?? this.GetStackCount()) : this.GetStackCount();
        if (!IsServer() || this.remaining <= 0 || event.damage <= 0 || (event.damage_flags & DamageFlag.HPLOSS) !== 0) return 0;
        const blocked = Math.min(this.remaining, Math.ceil(event.damage));
        this.remaining = Math.max(0, this.remaining - blocked);
        this.SetStackCount(Math.ceil(this.remaining));
        if (this.remaining <= 0) this.Destroy();
        return -blocked;
    }
}

@registerItem("item_evo_ahura_mazdah")
export class item_evo_ahura_mazdah extends BaseItem { GetIntrinsicModifierName(): string { return "modifier_evo_ahura_mazdah_passive"; } }

@registerModifier("modifier_evo_ahura_mazdah_passive")
export class modifier_evo_ahura_mazdah_passive extends EvoStatItemModifier {
    IsHidden(): boolean { return true; }
    protected getDefaults(): Record<string, number> {
        return { bonus_all_stats: 16, bonus_health: 300, hp_threshold_pct: 30, barrier_flat: 250, barrier_max_hp_pct: 15, barrier_duration: 4.5, aegis_cooldown: 55 };
    }
    DeclareFunctions(): ModifierFunction[] { return [...super.DeclareFunctions(), dotaModifierFunction("MODIFIER_EVENT_ON_TAKEDAMAGE")]; }
    OnTakeDamage(event: ModifierInstanceEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const ab = this.GetAbility() as CDOTA_Item | undefined;
        if (!isValidUnit(parent) || !ab || ab.IsNull() || parent.IsIllusion() || !parent.IsRealHero()) return;
        if (event.unit !== parent || event.damage <= 0 || !parent.IsAlive()) return;
        if (!isValidUnit(event.attacker) || event.attacker.GetTeamNumber() === parent.GetTeamNumber()) return;
        if (!isHeroOrBoss(event.attacker) && !event.attacker.IsRealHero()) return;
        if (!isPrimaryItemCopy(parent, ab) || !ab.IsCooldownReady()) return;
        if ((parent.GetHealth() / Math.max(1, parent.GetMaxHealth())) * 100 >= (this.v?.hp_threshold_pct ?? 30)) return;
        ab.StartCooldown(this.v?.aegis_cooldown ?? 55);
        parent.Purge(false, true, false, false, false);
        const shield = (this.v?.barrier_flat ?? 250) + parent.GetMaxHealth() * ((this.v?.barrier_max_hp_pct ?? 15) / 100);
        parent.AddNewModifier(parent, ab, "modifier_evo_ahura_mazdah_barrier", { duration: this.v?.barrier_duration ?? 4.5, amount: shield });
        parent.EmitSound("Item.LotusOrb.Activate");
    }
}

@registerModifier("modifier_evo_ahura_mazdah_barrier")
export class modifier_evo_ahura_mazdah_barrier extends EvoUniversalBarrierBase {
    protected getBarrierKey(): string { return "evo_ahura_mazdah"; }
    protected getDefaultBarrierAmount(): number { return 250; }
    GetTexture(): string { return "item_ahura_mazdah"; }
}

@registerItem("item_evo_bounty_katana")
export class item_evo_bounty_katana extends BaseItem { GetIntrinsicModifierName(): string { return "modifier_evo_bounty_katana_passive"; } }

@registerModifier("modifier_evo_bounty_katana_passive")
export class modifier_evo_bounty_katana_passive extends EvoStatItemModifier {
    private fastSync!: boolean;
    protected getDefaults(): Record<string, number> {
        return { bonus_agility: 16, bonus_damage: 32, bonus_health: 250, bonus_mana_regen: 2, bonus_attack_speed: 15, bonus_movement_speed_pct: 8 };
    }
    IsHidden(): boolean { return this.GetStackCount() <= 0; }
    IsDebuff(): boolean { return false; }
    GetTexture(): string { return "item_katana"; }
    OnCreated(params?: object): void {
        super.OnCreated(params);
        this.fastSync = false;
        if (!IsServer()) return;
        this.syncBonusDamage();
        this.StartIntervalThink(0.5);
    }
    OnRefresh(params?: object): void {
        super.OnRefresh(params);
        this.fastSync = this.fastSync ?? false;
        if (IsServer()) this.syncBonusDamage();
    }
    private syncBonusDamage(): void {
        const parent = this.GetParent();
        if (!isValidUnit(parent) || parent.IsIllusion() || !isPrimaryItemCopy(parent, this.GetAbility())) {
            if (this.GetStackCount() !== 0) this.SetStackCount(0);
            return;
        }
        const pid = parent.GetPlayerOwnerID();
        const bonus = PlayerResource.IsValidPlayerID(pid) ? EvoItemStateStore.getBountyKatanaBonusDamage(pid) : 0;
        if (this.GetStackCount() !== bonus) this.SetStackCount(bonus);
    }
    OnIntervalThink(): void {
        if (!IsServer()) return;
        this.syncBonusDamage();
        if (this.fastSync) { this.fastSync = false; this.StartIntervalThink(0.5); }
    }
    OnDeath(event: ModifierInstanceEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const victim = event.unit;
        if (!isValidUnit(parent) || !isValidUnit(victim) || !victim.IsRealHero() || victim.GetTeamNumber() === parent.GetTeamNumber()) return;
        this.fastSync = true;
        this.StartIntervalThink(0.05);
    }
    DeclareFunctions(): ModifierFunction[] {
        return [...super.DeclareFunctions(), dotaModifierFunction("MODIFIER_PROPERTY_TOOLTIP"), dotaModifierFunction("MODIFIER_EVENT_ON_DEATH")];
    }
    GetModifierPreAttack_BonusDamage(): number { return (this.v?.bonus_damage ?? 32) + this.GetStackCount(); }
    OnTooltip(): number { return this.GetStackCount(); }
}

@registerItem("item_evo_solomons_grimoire")
export class item_evo_solomons_grimoire extends BaseItem { GetIntrinsicModifierName(): string { return "modifier_evo_solomons_grimoire_passive"; } }

@registerModifier("modifier_evo_solomons_grimoire_passive")
export class modifier_evo_solomons_grimoire_passive extends EvoStatItemModifier {
    IsHidden(): boolean { return true; }
    protected getDefaults(): Record<string, number> {
        return { bonus_health: 325, bonus_intellect: 22, bonus_mana: 200, bonus_mana_regen: 1.5, spell_amp: 6, aoe_bonus: 60, duration: 4 };
    }
    DeclareFunctions(): ModifierFunction[] {
        return [...super.DeclareFunctions(), dotaModifierFunction("MODIFIER_PROPERTY_AOE_BONUS_CONSTANT"), dotaModifierFunction("MODIFIER_EVENT_ON_TAKEDAMAGE")];
    }
    GetModifierAoEBonusConstant(): number {
        const parent = this.GetParent();
        if (!isValidUnit(parent) || parent.HasItemInInventory("item_chasm_stone")) return 0;
        return isPrimaryItemCopy(parent, this.GetAbility()) ? (this.v?.aoe_bonus ?? 60) : 0;
    }
    OnTakeDamage(event: ModifierInstanceEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const ab = this.GetAbility();
        if (!isValidUnit(parent) || !ab || ab.IsNull() || parent.IsIllusion() || !isPrimaryItemCopy(parent, ab)) return;
        if (event.attacker !== parent || (event.damage_flags & DamageFlag.REFLECTION) !== 0) return;
        if (event.inflictor === undefined || event.inflictor.IsNull()) return;
        if (event.inflictor.GetAbilityName() === "item_evo_solomons_grimoire" || isWardOrBioTurret(event.attacker)) return;
        const victim = event.unit;
        if (!isValidUnit(victim) || !victim.IsAlive() || victim.IsBuilding() || victim.GetTeamNumber() === parent.GetTeamNumber() || event.damage <= 0) return;
        victim.AddNewModifier(parent, ab, "modifier_evo_solomons_grimoire_plague", { duration: this.v?.duration ?? 4 });
    }
}

@registerModifier("modifier_evo_solomons_grimoire_plague")
export class modifier_evo_solomons_grimoire_plague extends BaseModifier {
    private v!: Record<string, number>;
    private dps!: number;
    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return true; }
    IsPurgable(): boolean { return true; }
    GetTexture(): string { return "item_solomon_book"; }
    OnCreated(): void {
        this.initValues();
        this.SetHasCustomTransmitterData(true);
        if (!IsServer()) return;
        this.computeDps();
        this.SendBuffRefreshToClients();
        this.StartIntervalThink(this.v?.tick_interval ?? 0.5);
    }
    OnRefresh(): void { this.initValues(); if (IsServer()) { this.computeDps(); this.SendBuffRefreshToClients(); } }
    private initValues(): void {
        this.v = loadSpecs(this.GetAbility(), { slow_pct: 20, heal_reduction_pct: 40, base_dps: 35, int_dps_pct: 15, tick_interval: 0.5, creep_damage_pct: 50 });
        this.dps = this.dps ?? (this.v?.base_dps ?? 35);
    }
    private computeDps(): void {
        const caster = this.GetCaster();
        const casterInt = caster && !caster.IsNull() && caster.IsHero() ? caster.GetIntellect(false) : 0;
        this.dps = (this.v?.base_dps ?? 35) + casterInt * ((this.v?.int_dps_pct ?? 15) / 100);
    }
    AddCustomTransmitterData(): { dps: number } { return { dps: this.dps ?? 35 }; }
    HandleCustomTransmitterData(data: { dps?: number }): void { this.dps = data.dps ?? 35; }
    DeclareFunctions(): ModifierFunction[] {
        return [dotaModifierFunction("MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE"), dotaModifierFunction("MODIFIER_PROPERTY_HEAL_AMPLIFY_PERCENTAGE_TARGET"), dotaModifierFunction("MODIFIER_PROPERTY_HP_REGEN_AMPLIFY_PERCENTAGE"), dotaModifierFunction("MODIFIER_PROPERTY_LIFESTEAL_AMPLIFY_PERCENTAGE"), dotaModifierFunction("MODIFIER_PROPERTY_TOOLTIP")];
    }
    GetModifierMoveSpeedBonus_Percentage(): number { return -(this.v?.slow_pct ?? 20); }
    GetModifierHealAmplify_PercentageTarget(): number { return -(this.v?.heal_reduction_pct ?? 40); }
    GetModifierHPRegenAmplify_Percentage(): number { return -(this.v?.heal_reduction_pct ?? 40); }
    GetModifierLifestealRegenAmplify_Percentage(): number { return -(this.v?.heal_reduction_pct ?? 40); }
    OnTooltip(): number { return Math.round(this.dps ?? 35); }
    OnIntervalThink(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const caster = this.GetCaster();
        const ab = this.GetAbility();
        if (!isValidUnit(parent) || !parent.IsAlive() || !isValidUnit(caster)) return;
        let dmg = (this.dps ?? 35) * (this.v?.tick_interval ?? 0.5);
        if (!isHeroOrBoss(parent)) dmg *= (this.v?.creep_damage_pct ?? 50) / 100;
        ApplyDamage({ victim: parent, attacker: caster, ability: ab && !ab.IsNull() ? ab : undefined, damage: dmg, damage_type: DamageTypes.MAGICAL });
    }
}

@registerItem("item_evo_aegis_cloak")
export class item_evo_aegis_cloak extends BaseItem {
    GetIntrinsicModifierName(): string { return "modifier_evo_aegis_cloak_passive"; }
    OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        const target = this.GetCursorTarget();
        if (!isValidUnit(caster) || !isValidUnit(target)) return;
        const shield = (this.GetSpecialValueFor("barrier_flat") + caster.GetMaxHealth() * (this.GetSpecialValueFor("barrier_max_hp_pct") / 100)) * getItemPotencyMultiplier(caster);
        target.AddNewModifier(caster, this, "modifier_evo_aegis_cloak_barrier", { duration: this.GetSpecialValueFor("barrier_duration"), amount: shield });
        target.EmitSound("Item.Pavise.Target");
    }
}

@registerModifier("modifier_evo_aegis_cloak_passive")
export class modifier_evo_aegis_cloak_passive extends EvoStatItemModifier {
    IsHidden(): boolean { return true; }
    protected getDefaults(): Record<string, number> { return { bonus_health: 500, bonus_mana: 200, bonus_armor: 9, bonus_magic_resist: 22, bonus_hp_regen: 7 }; }
}

@registerModifier("modifier_evo_aegis_cloak_barrier")
export class modifier_evo_aegis_cloak_barrier extends EvoUniversalBarrierBase {
    private statusRes!: number;
    protected getBarrierKey(): string { return "evo_aegis_cloak"; }
    protected getDefaultBarrierAmount(): number { return 400; }
    GetTexture(): string { return "item_pavise_cape"; }
    OnCreated(params: { amount?: number }): void { this.statusRes = readSpecial(this.GetAbility(), "status_resistance", 15); super.OnCreated(params); }
    OnRefresh(params: { amount?: number }): void { this.statusRes = readSpecial(this.GetAbility(), "status_resistance", 15); super.OnRefresh(params); }
    DeclareFunctions(): ModifierFunction[] { return [...super.DeclareFunctions(), dotaModifierFunction("MODIFIER_PROPERTY_STATUS_RESISTANCE_STACKING")]; }
    GetModifierStatusResistanceStacking(): number { return this.statusRes ?? 15; }
}

@registerItem("item_evo_archmages_staff")
export class item_evo_archmages_staff extends BaseItem {
    GetIntrinsicModifierName(): string { return "modifier_evo_archmages_staff_passive"; }
    GetAOERadius(): number { return this.GetSpecialValueFor("nova_radius"); }
    OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        if (!isValidUnit(caster)) return;
        const radius = this.GetSpecialValueFor("nova_radius");
        const casterInt = caster.IsHero() ? caster.GetIntellect(false) : 0;
        const dmg = (this.GetSpecialValueFor("nova_base_damage") + casterInt * (this.GetSpecialValueFor("nova_int_pct") / 100)) * getItemPotencyMultiplier(caster);
        const dur = this.GetSpecialValueFor("nova_duration");
        const origin = caster.GetAbsOrigin();
        caster.EmitSound("DOTA_Item.VeilofDiscord.Activate");
        const pfx = ParticleManager.CreateParticle("particles/items2_fx/veil_of_discord.vpcf", ParticleAttachment.WORLDORIGIN, undefined);
        ParticleManager.SetParticleControl(pfx, 0, origin);
        ParticleManager.SetParticleControl(pfx, 1, Vector(radius, radius, radius));
        ParticleManager.ReleaseParticleIndex(pfx);
        const enemies = FindUnitsInRadius(caster.GetTeamNumber(), origin, undefined, radius, UnitTargetTeam.ENEMY, UnitTargetType.HERO | UnitTargetType.BASIC, UnitTargetFlags.NONE, FindOrder.ANY, false);
        for (const enemy of enemies) {
            if (!isValidUnit(enemy) || !enemy.IsAlive()) continue;
            enemy.RemoveModifierByName("modifier_evo_cute_broonch_debuff");
            ApplyDamage({ victim: enemy, attacker: caster, ability: this, damage: dmg, damage_type: DamageTypes.MAGICAL });
            if (enemy.IsAlive()) enemy.AddNewModifier(caster, this, "modifier_evo_archmages_staff_debuff", { duration: dur });
        }
    }
}

@registerModifier("modifier_evo_archmages_staff_passive")
export class modifier_evo_archmages_staff_passive extends EvoStatItemModifier {
    IsHidden(): boolean { return true; }
    protected getDefaults(): Record<string, number> { return { bonus_intellect: 48, bonus_health: 250, spell_lifesteal: 22, spell_amp: 12 }; }
    DeclareFunctions(): ModifierFunction[] { return [...super.DeclareFunctions(), dotaModifierFunction("MODIFIER_EVENT_ON_TAKEDAMAGE")]; }
    OnTakeDamage(event: ModifierInstanceEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const ab = this.GetAbility();
        if (!isValidUnit(parent) || !ab || ab.IsNull() || parent.IsIllusion() || !isPrimaryItemCopy(parent, ab)) return;
        if (event.attacker !== parent || event.damage <= 0 || (event.damage_flags & (DamageFlag.REFLECTION | DamageFlag.NO_SPELL_LIFESTEAL)) !== 0) return;
        if (event.damage_category !== DamageCategory.SPELL || !event.inflictor || event.inflictor.IsNull()) return;
        const victim = event.unit;
        if (!isValidUnit(victim) || !victim.IsAlive() || victim.IsBuilding() || victim.IsOther() || victim.GetTeamNumber() === parent.GetTeamNumber()) return;
        const heal = event.damage * ((this.v?.spell_lifesteal ?? 22) / 100);
        if (heal > 0) {
            parent.Heal(heal, ab);
            const pfx = ParticleManager.CreateParticle("particles/generic_gameplay/generic_lifesteal.vpcf", ParticleAttachment.ABSORIGIN_FOLLOW, parent);
            ParticleManager.ReleaseParticleIndex(pfx);
        }
    }
}

@registerModifier("modifier_evo_archmages_staff_debuff")
export class modifier_evo_archmages_staff_debuff extends BaseModifier {
    private v!: Record<string, number>;
    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return true; }
    IsPurgable(): boolean { return true; }
    GetTexture(): string { return "item_magical_staff"; }
    OnCreated(): void { this.v = loadSpecs(this.GetAbility(), { magic_resist_reduction: 15, spell_amp_taken: 14 }); }
    OnRefresh(): void { this.v = loadSpecs(this.GetAbility(), { magic_resist_reduction: 15, spell_amp_taken: 14 }); }
    DeclareFunctions(): ModifierFunction[] { return [dotaModifierFunction("MODIFIER_PROPERTY_MAGICAL_RESISTANCE_BONUS"), dotaModifierFunction("MODIFIER_PROPERTY_INCOMING_DAMAGE_PERCENTAGE"), dotaModifierFunction("MODIFIER_PROPERTY_TOOLTIP")]; }
    GetModifierMagicalResistanceBonus(): number { return -(this.v?.magic_resist_reduction ?? 15); }
    GetModifierIncomingDamage_Percentage(event: ModifierAttackEvent): number {
        if (!IsServer() || event.damage_category !== DamageCategory.SPELL) return 0;
        const parent = this.GetParent();
        if (!isValidUnit(parent)) return 0;
        if (parent.HasModifier("modifier_item_veil_of_discord_debuff") || parent.HasModifier("modifier_item_bloodstone_drained") || parent.HasModifier("modifier_evo_cute_broonch_debuff")) return 0;
        return this.v?.spell_amp_taken ?? 14;
    }
    OnTooltip(): number { return this.v?.spell_amp_taken ?? 14; }
}

@registerItem("item_evo_soul_shard")
export class item_evo_soul_shard extends BaseItem { GetIntrinsicModifierName(): string { return "modifier_evo_soul_shard_passive"; } }

@registerModifier("modifier_evo_soul_shard_passive")
export class modifier_evo_soul_shard_passive extends EvoStatItemModifier {
    IsHidden(): boolean { return true; }
    protected getDefaults(): Record<string, number> {
        return { bonus_attack_speed: 55, bonus_damage: 32, bonus_intellect: 14, bonus_magic_resist: 20, bonus_hp_regen: 6, bonus_mana_regen: 4.5, debuff_duration: 4 };
    }
    DeclareFunctions(): ModifierFunction[] { return [...super.DeclareFunctions(), dotaModifierFunction("MODIFIER_EVENT_ON_ATTACK_LANDED")]; }
    OnAttackLanded(event: ModifierAttackEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const ab = this.GetAbility();
        if (!isValidUnit(parent) || !ab || ab.IsNull() || event.attacker !== parent || parent.IsIllusion() || isWardOrBioTurret(parent)) return;
        const target = event.target;
        if (!isValidUnit(target) || !target.IsAlive() || target.IsBuilding() || target.IsOther() || target.GetTeamNumber() === parent.GetTeamNumber()) return;
        target.AddNewModifier(parent, ab, "modifier_evo_soul_shard_debuff", { duration: this.v?.debuff_duration ?? 4 });
    }
}

@registerModifier("modifier_evo_soul_shard_debuff")
export class modifier_evo_soul_shard_debuff extends BaseModifier {
    private v!: Record<string, number>;
    IsHidden(): boolean { return false; }
    IsDebuff(): boolean { return true; }
    IsPurgable(): boolean { return true; }
    GetTexture(): string { return "item_soul_shard"; }
    OnCreated(): void {
        this.v = loadSpecs(this.GetAbility(), { spell_dmg_reduction_pct: 40, manacost_increase_pct: 30, cast_speed_reduction_pct: 30, dps: 45, tick_interval: 0.5 });
        if (IsServer()) this.StartIntervalThink(this.v?.tick_interval ?? 0.5);
    }
    OnRefresh(): void {
        this.v = loadSpecs(this.GetAbility(), { spell_dmg_reduction_pct: 40, manacost_increase_pct: 30, cast_speed_reduction_pct: 30, dps: 45, tick_interval: 0.5 });
    }
    DeclareFunctions(): ModifierFunction[] { return [dotaModifierFunction("MODIFIER_PROPERTY_TOTALDAMAGEOUTGOING_PERCENTAGE"), dotaModifierFunction("MODIFIER_PROPERTY_MANACOST_PERCENTAGE_STACKING"), dotaModifierFunction("MODIFIER_PROPERTY_CASTTIME_PERCENTAGE"), dotaModifierFunction("MODIFIER_PROPERTY_TOOLTIP")]; }
    GetModifierTotalDamageOutgoing_Percentage(event: ModifierAttackEvent): number {
        return event.damage_category === DamageCategory.SPELL || (event.inflictor !== undefined && !event.inflictor.IsNull()) ? -(this.v?.spell_dmg_reduction_pct ?? 40) : 0;
    }
    GetModifierPercentageManacostStacking(): number { return -(this.v?.manacost_increase_pct ?? 30); }
    GetModifierPercentageCasttime(): number { return -(this.v?.cast_speed_reduction_pct ?? 30); }
    OnTooltip(): number { return this.v?.dps ?? 45; }
    OnIntervalThink(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const caster = this.GetCaster();
        const ab = this.GetAbility();
        if (!isValidUnit(parent) || !parent.IsAlive() || !isValidUnit(caster)) return;
        ApplyDamage({ victim: parent, attacker: caster, ability: ab && !ab.IsNull() ? ab : undefined, damage: (this.v?.dps ?? 45) * (this.v?.tick_interval ?? 0.5), damage_type: DamageTypes.PHYSICAL });
    }
}
