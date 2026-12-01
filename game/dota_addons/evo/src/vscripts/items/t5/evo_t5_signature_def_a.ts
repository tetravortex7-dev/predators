import { BaseItem, BaseModifier, dotaModifierFunction, dotaModifierState, registerItem, registerModifier } from "../../lib/dota_ts_adapter";
import { focusPlayerCamera } from "../../lib/unit_helpers";
import { EvoItemStateStore, isValidUnit } from "../item_helpers";

const SCRIPT_PATH = "items/t5/evo_t5_signature_def_a";
const df = (names: string[]): ModifierFunction[] => names.map((n) => dotaModifierFunction(n));
const catCooldownEndByPlayer: Map<PlayerID, number> = new Map();

for (const modName of [
    "modifier_evo_grand_cross_passive", "modifier_evo_grand_cross_recharge", "modifier_evo_grand_cross_avatar",
    "modifier_evo_grand_cross_residual", "modifier_evo_cat_figure_passive", "modifier_evo_reflect_shield_passive", "modifier_evo_reflect_shield_active",
]) LinkLuaModifier(modName, SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_no_crit", "items/weapons/evo_simple_weapons", LuaModifierMotionType.NONE);

type GrandCrossItem = CDOTA_Item & {
    __gcInitialized?: boolean; __gcCharges?: number; __gcFullReady?: boolean; __gcRechargeEnd?: number; __gcLastCastAt?: number;
};

function readSpecial(ab: CDOTABaseAbility | undefined, key: string, fallback: number): number {
    if (!ab || ab.IsNull()) return fallback;
    const val = ab.GetSpecialValueFor(key);
    return val !== 0 ? val : fallback;
}

function isPrimaryItemCopy(unit: CDOTA_BaseNPC, item: CDOTABaseAbility | undefined): boolean {
    if (!item || item.IsNull() || !IsValidEntity(item)) return false;
    const itemName = item.GetAbilityName();
    for (let slot = 0; slot <= 5; slot++) {
        const s = unit.GetItemInSlot(slot);
        if (s && !s.IsNull() && IsValidEntity(s) && s.GetAbilityName() === itemName) return s === item;
    }
    return false;
}

function isValidReflectAttacker(parent: CDOTA_BaseNPC, attacker: CBaseEntity | undefined): attacker is CDOTA_BaseNPC {
    return isValidUnit(attacker) && attacker !== parent && attacker.GetTeamNumber() !== parent.GetTeamNumber() && attacker.IsAlive() && !attacker.IsBuilding() && !attacker.IsOther();
}

function applyReflectedDamage(parent: CDOTA_BaseNPC, ab: CDOTABaseAbility | undefined, event: ModifierInstanceEvent, amount: number): CDOTA_BaseNPC | undefined {
    const attacker = event.attacker;
    if (!isValidReflectAttacker(parent, attacker) || amount <= 0) return undefined;
    ApplyDamage({
        victim: attacker, attacker: parent, ability: ab && !ab.IsNull() ? ab : undefined, damage: amount, damage_type: event.damage_type,
        damage_flags: (DamageFlag.REFLECTION | DamageFlag.NO_SPELL_AMPLIFICATION | DamageFlag.NO_SPELL_LIFESTEAL) as DamageFlag,
    });
    return attacker;
}

function syncGrandCrossCharges(caster: CDOTA_BaseNPC, item: GrandCrossItem): void {
    const maxCharges = readSpecial(item, "max_charges", 2);
    const restoreTime = readSpecial(item, "charge_restore_time", 70);
    const internalCd = readSpecial(item, "internal_cooldown", 4.4);
    if (!item.__gcInitialized) {
        item.__gcInitialized = true;
        item.__gcCharges = maxCharges;
        item.__gcFullReady = true;
        item.__gcRechargeEnd = 0;
        item.__gcLastCastAt = -999;
        item.SetCurrentCharges(maxCharges);
    }
    const now = GameRules.GetDOTATime(false, true);
    let charges = item.__gcCharges ?? maxCharges;
    let rechargeEnd = item.__gcRechargeEnd ?? 0;
    if (charges < maxCharges) {
        if (rechargeEnd <= 0) rechargeEnd = now + restoreTime;
        while (charges < maxCharges && now >= rechargeEnd) {
            charges += 1;
            item.__gcFullReady = true;
            rechargeEnd = charges < maxCharges ? rechargeEnd + restoreTime : 0;
        }
        item.__gcCharges = charges;
        item.__gcRechargeEnd = rechargeEnd;
        const elapsed = now - (item.__gcLastCastAt ?? -999);
        if (charges === 0 && rechargeEnd > now) {
            const remCd = Math.max(0.1, rechargeEnd - now);
            if (item.GetCooldownTimeRemaining() < remCd - 0.5) { item.EndCooldown(); item.StartCooldown(remCd); }
        } else if (charges > 0) {
            if (elapsed >= internalCd) { if (item.GetCooldownTimeRemaining() > 0) item.EndCooldown(); }
            else {
                const remIcd = Math.max(0.05, internalCd - elapsed);
                if (item.GetCooldownTimeRemaining() < remIcd - 0.1 || item.GetCooldownTimeRemaining() > internalCd) { item.EndCooldown(); item.StartCooldown(remIcd); }
            }
        }
        if (item.GetCurrentCharges() !== charges) item.SetCurrentCharges(charges);
    }
    if (!isPrimaryItemCopy(caster, item)) return;
    if (charges < maxCharges && rechargeEnd > now) {
        const rem = Math.max(0.1, rechargeEnd - now);
        const cur = caster.FindModifierByName("modifier_evo_grand_cross_recharge");
        if (!cur || cur.IsNull() || Math.abs(cur.GetRemainingTime() - rem) > 0.6 || cur.GetStackCount() !== charges) {
            const mod = caster.AddNewModifier(caster, item, "modifier_evo_grand_cross_recharge", { duration: rem });
            if (mod && !mod.IsNull()) mod.SetStackCount(charges);
        }
    } else caster.RemoveModifierByName("modifier_evo_grand_cross_recharge");
}

function resolveHomeFountainPos(unit: CDOTA_BaseNPC): Vector {
    const fountains: CDOTA_BaseNPC[] = [];
    const team = unit.GetTeamNumber();
    for (const ent of Entities.FindAllByClassname("ent_dota_fountain")) {
        if (!ent || ent.IsNull() || !IsValidEntity(ent) || !ent.IsBaseNPC()) continue;
        if (ent.GetTeamNumber() === team) return ent.GetAbsOrigin();
        fountains.push(ent);
    }
    if (fountains.length > 0) {
        let chosen = fountains;
        if (fountains.length > 2) {
            let bestA = fountains[0], bestB = fountains[1], maxDistSq = -1;
            for (let i = 0; i < fountains.length; i++) {
                const a = fountains[i].GetAbsOrigin();
                for (let j = i + 1; j < fountains.length; j++) {
                    const b = fountains[j].GetAbsOrigin();
                    const dSq = (a.x - b.x) * (a.x - b.x) + (a.y - b.y) * (a.y - b.y);
                    if (dSq > maxDistSq) { maxDistSq = dSq; bestA = fountains[i]; bestB = fountains[j]; }
                }
            }
            chosen = [bestA, bestB];
        }
        const net = CustomNetTables.GetTableValue("match_state" as never, "fountains" as never) as unknown as Record<string, { base_index?: number }> | undefined;
        const idx = net?.[tostring(unit.GetPlayerOwnerID())]?.base_index;
        if (idx !== undefined && chosen[idx]) return chosen[idx].GetAbsOrigin();
    }
    const nearest = Entities.FindByClassnameNearest("ent_dota_fountain", unit.GetAbsOrigin(), 50000) as CBaseEntity | undefined;
    return nearest && !nearest.IsNull() && IsValidEntity(nearest) ? nearest.GetAbsOrigin() : Vector(0, 0, 128);
}

class EvoDefPassiveBase extends BaseModifier {
    protected v!: Record<string, number>;
    protected getDefaults(): Record<string, number> { return {}; }
    public IsPurgable(): boolean { return false; }
    public RemoveOnDeath(): boolean { return false; }
    public GetAttributes(): ModifierAttribute { return ModifierAttribute.MULTIPLE; }
    public OnCreated(): void { this.loadSpecs(); this.onServerSync(true); }
    public OnRefresh(): void { this.loadSpecs(); this.onServerSync(false); }
    protected onServerSync(_first: boolean): void {}
    private loadSpecs(): void {
        this.v = {};
        const ab = this.GetAbility();
        for (const [k, d] of Object.entries(this.getDefaults())) this.v[k] = readSpecial(ab, k, d);
    }
    protected val(key: string, fallback: number): number { return this.v && this.v[key] !== undefined ? this.v[key] : fallback; }
    public GetModifierBonusStats_Strength(): number { return this.val("bonus_strength", 0); }
    public GetModifierBonusStats_Agility(): number { return this.val("bonus_agility", 0); }
    public GetModifierBonusStats_Intellect(): number { return this.val("bonus_intellect", 0); }
    public GetModifierPreAttack_BonusDamage(): number { return this.val("bonus_damage", 0); }
    public GetModifierHealthBonus(): number { return this.val("bonus_health", 0); }
    public GetModifierConstantHealthRegen(): number { return this.val("bonus_health_regen", 0); }
    public GetModifierPhysicalArmorBonus(): number { return this.val("bonus_armor", 0); }
    public GetModifierSlowResistance_Stacking(): number { return this.val("slow_resistance", 0); }
}

class EvoGrandCrossBuffBase extends BaseModifier {
    public IsHidden(): boolean { return false; } public IsDebuff(): boolean { return false; } public IsPurgable(): boolean { return false; }
    public GetTexture(): string { return "item_grand_cross"; }
    public GetEffectName(): string { return "particles/items_fx/black_king_bar_avatar.vpcf"; }
    public GetEffectAttachType(): ParticleAttachment { return ParticleAttachment.ABSORIGIN_FOLLOW; }
    public GetStatusEffectName(): string { return "particles/status_fx/status_effect_avatar.vpcf"; }
    public StatusEffectPriority(): modifierpriority { return ModifierPriority.HIGH; }
    public CheckState(): Partial<Record<ModifierState, boolean>> { return { [dotaModifierState("MODIFIER_STATE_DEBUFF_IMMUNE")]: true }; }
}

@registerItem("item_evo_grand_cross")
export class item_evo_grand_cross extends BaseItem {
    public GetIntrinsicModifierName(): string { return "modifier_evo_grand_cross_passive"; }

    public CastFilterResult(): UnitFilterResult {
        if (!IsServer()) return this.GetCurrentCharges() <= 0 ? UnitFilterResult.FAIL_CUSTOM : UnitFilterResult.SUCCESS;
        const caster = this.GetCaster();
        const item = this as GrandCrossItem;
        if (isValidUnit(caster)) syncGrandCrossCharges(caster, item);
        const now = GameRules.GetDOTATime(false, true);
        const icd = readSpecial(this, "internal_cooldown", 4.4);
        if ((item.__gcCharges ?? this.GetCurrentCharges()) <= 0 || now - (item.__gcLastCastAt ?? -999) < icd) return UnitFilterResult.FAIL_CUSTOM;
        return UnitFilterResult.SUCCESS;
    }

    public GetCustomCastError(): string { return "#dota_hud_error_no_charges"; }

    public OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        if (!isValidUnit(caster)) return;
        const item = this as GrandCrossItem;
        syncGrandCrossCharges(caster, item);
        const charges = item.__gcCharges ?? item.GetCurrentCharges();
        if (charges <= 0) return;

        const useFull = item.__gcFullReady !== false;
        const now = GameRules.GetDOTATime(false, true);
        const restoreTime = readSpecial(this, "charge_restore_time", 70);
        const internalCd = readSpecial(this, "internal_cooldown", 4.4);
        const duration = readSpecial(this, "active_duration", 4.5);

        item.__gcCharges = charges - 1;
        item.SetCurrentCharges(item.__gcCharges);
        item.__gcFullReady = false;
        item.__gcLastCastAt = now;
        if ((item.__gcRechargeEnd ?? 0) <= now) item.__gcRechargeEnd = now + restoreTime;

        caster.Purge(false, true, false, false, false);
        if (useFull) {
            caster.RemoveModifierByName("modifier_evo_grand_cross_residual");
            caster.AddNewModifier(caster, this, "modifier_evo_grand_cross_avatar", { duration });
        } else {
            caster.AddNewModifier(caster, this, "modifier_evo_grand_cross_residual", { duration });
        }
        caster.EmitSound("DOTA_Item.BlackKingBar.Activate");
        syncGrandCrossCharges(caster, item);

        if (item.__gcCharges === 0) {
            GameRules.GetGameModeEntity().SetContextThink(DoUniqueString("EvoGrandCrossCd"), () => {
                if (item && !item.IsNull() && IsValidEntity(item) && (item.__gcCharges ?? 0) === 0) {
                    const rem = Math.max(internalCd, (item.__gcRechargeEnd ?? 0) - GameRules.GetDOTATime(false, true));
                    if (rem > 0 && item.GetCooldownTimeRemaining() < rem - 0.1) {
                        item.EndCooldown();
                        item.StartCooldown(rem);
                    }
                }
                return undefined;
            }, 0.03);
        }
    }
}

@registerModifier("modifier_evo_grand_cross_passive")
export class modifier_evo_grand_cross_passive extends EvoDefPassiveBase {
    public IsHidden(): boolean { return true; }
    protected getDefaults(): Record<string, number> {
        return { bonus_strength: 16, bonus_agility: 6, bonus_intellect: 6, bonus_damage: 30, bonus_health: 250, slow_resistance: 20 };
    }
    protected onServerSync(first: boolean): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const ab = this.GetAbility() as GrandCrossItem | undefined;
        if (isValidUnit(parent) && ab && !ab.IsNull()) syncGrandCrossCharges(parent, ab);
        if (first) this.StartIntervalThink(0.25);
    }
    public OnIntervalThink(): void { if (IsServer()) this.onServerSync(false); }
    public OnDestroy(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const ab = this.GetAbility();
        if (!isValidUnit(parent)) return;
        const cur = parent.FindModifierByName("modifier_evo_grand_cross_recharge");
        if (cur && !cur.IsNull() && (!ab || ab.IsNull() || cur.GetAbility() === ab)) cur.Destroy();
    }
    public DeclareFunctions(): ModifierFunction[] {
        return df(["MODIFIER_PROPERTY_STATS_STRENGTH_BONUS", "MODIFIER_PROPERTY_STATS_AGILITY_BONUS", "MODIFIER_PROPERTY_STATS_INTELLECT_BONUS", "MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE", "MODIFIER_PROPERTY_HEALTH_BONUS", "MODIFIER_PROPERTY_SLOW_RESISTANCE_STACKING"]);
    }
}

@registerModifier("modifier_evo_grand_cross_recharge")
export class modifier_evo_grand_cross_recharge extends BaseModifier {
    public IsHidden(): boolean { return false; } public IsDebuff(): boolean { return false; } public IsPurgable(): boolean { return false; }
    public RemoveOnDeath(): boolean { return false; } public GetTexture(): string { return "item_grand_cross"; }
    public DeclareFunctions(): ModifierFunction[] { return df(["MODIFIER_PROPERTY_TOOLTIP"]); }
    public OnTooltip(): number { return this.GetStackCount(); }
}

@registerModifier("modifier_evo_grand_cross_avatar")
export class modifier_evo_grand_cross_avatar extends EvoGrandCrossBuffBase {
    private activeMr!: number;
    public OnCreated(): void { this.activeMr = readSpecial(this.GetAbility(), "active_magic_resist", 60); }
    public OnRefresh(): void { this.activeMr = readSpecial(this.GetAbility(), "active_magic_resist", 60); }
    public DeclareFunctions(): ModifierFunction[] {
        return df(["MODIFIER_PROPERTY_MAGICAL_RESISTANCE_BONUS", "MODIFIER_PROPERTY_ABSOLUTE_NO_DAMAGE_PURE", "MODIFIER_PROPERTY_ABSOLUTE_NO_DAMAGE_PHYSICAL", "MODIFIER_PROPERTY_ABSOLUTE_NO_DAMAGE_MAGICAL"]);
    }
    public GetModifierMagicalResistanceBonus(): number { return this.activeMr ?? 60; }
    public GetAbsoluteNoDamagePure(event: ModifierAttackEvent): 0 | 1 {
        const f = event.damage_flags ?? 0;
        return (f & DamageFlag.HPLOSS) !== 0 && (f & DamageFlag.REFLECTION) === 0 ? 0 : 1;
    }
    public GetAbsoluteNoDamagePhysical(event: ModifierAttackEvent): 0 | 1 { return ((event.damage_flags ?? 0) & DamageFlag.REFLECTION) !== 0 ? 1 : 0; }
    public GetAbsoluteNoDamageMagical(event: ModifierAttackEvent): 0 | 1 { return ((event.damage_flags ?? 0) & DamageFlag.REFLECTION) !== 0 ? 1 : 0; }
}

@registerModifier("modifier_evo_grand_cross_residual")
export class modifier_evo_grand_cross_residual extends EvoGrandCrossBuffBase {}

@registerItem("item_evo_cat_figure_of_resistance")
export class item_evo_cat_figure_of_resistance extends BaseItem {
    public GetIntrinsicModifierName(): string { return "modifier_evo_cat_figure_passive"; }
}

@registerModifier("modifier_evo_cat_figure_passive")
export class modifier_evo_cat_figure_passive extends EvoDefPassiveBase {
    public IsHidden(): boolean { return true; }
    protected getDefaults(): Record<string, number> { return { bonus_strength: 12, bonus_armor: 5, save_cooldown: 320 }; }
    protected onServerSync(first: boolean): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        const ab = this.GetAbility() as CDOTA_Item | undefined;
        if (isValidUnit(parent) && ab && !ab.IsNull() && !parent.IsIllusion() && parent.IsRealHero()) {
            const pid = parent.GetPlayerOwnerID();
            if (PlayerResource.IsValidPlayerID(pid)) {
                const rem = EvoItemStateStore.getCatFigureRemainingCharges(pid);
                if (ab.GetCurrentCharges() !== rem) ab.SetCurrentCharges(rem);
                const cdEnd = catCooldownEndByPlayer.get(pid) ?? 0;
                const now = GameRules.GetDOTATime(false, true);
                if (cdEnd > now && ab.GetCooldownTimeRemaining() < cdEnd - now - 0.5) { ab.EndCooldown(); ab.StartCooldown(cdEnd - now); }
            }
        }
        if (first) this.StartIntervalThink(0.5);
    }
    private isSaveReady(): boolean {
        if (!IsServer()) return false;
        const parent = this.GetParent();
        const ab = this.GetAbility() as CDOTA_Item | undefined;
        if (!isValidUnit(parent) || !ab || ab.IsNull() || parent.IsIllusion() || !parent.IsRealHero() || !parent.IsAlive()) return false;
        if (GameRules.EvoAddon?.duelManager?.isActiveDuelist(parent) || !isPrimaryItemCopy(parent, ab) || !ab.IsCooldownReady()) return false;
        const pid = parent.GetPlayerOwnerID();
        const now = GameRules.GetDOTATime(false, true);
        return PlayerResource.IsValidPlayerID(pid) && (catCooldownEndByPlayer.get(pid) ?? 0) <= now && EvoItemStateStore.getCatFigureRemainingCharges(pid) > 0;
    }
    public OnIntervalThink(): void { if (IsServer()) this.onServerSync(false); }
    public DeclareFunctions(): ModifierFunction[] {
        return df(["MODIFIER_PROPERTY_STATS_STRENGTH_BONUS", "MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS", "MODIFIER_PROPERTY_MIN_HEALTH", "MODIFIER_EVENT_ON_TAKEDAMAGE"]);
    }
    public GetMinHealth(): number { return IsServer() && this.isSaveReady() ? 1 : 0; }
    public OnTakeDamage(event: ModifierInstanceEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!this.isSaveReady() || event.unit !== parent || event.damage <= 0 || parent.GetHealth() > 1) return;
        const pid = parent.GetPlayerOwnerID();
        if (!PlayerResource.IsValidPlayerID(pid) || !EvoItemStateStore.consumeCatFigureCharge(pid)) return;
        const rem = EvoItemStateStore.getCatFigureRemainingCharges(pid);
        const cd = this.val("save_cooldown", 320);
        catCooldownEndByPlayer.set(pid, GameRules.GetDOTATime(false, true) + cd);
        for (let slot = 0; slot <= 14; slot++) {
            const item = parent.GetItemInSlot(slot);
            if (item && !item.IsNull() && IsValidEntity(item) && item.GetAbilityName() === "item_evo_cat_figure_of_resistance") {
                item.SetCurrentCharges(rem);
                item.StartCooldown(cd);
            }
        }
        parent.Purge(false, true, false, false, false);
        ProjectileManager.ProjectileDodge(parent);
        const startFx = ParticleManager.CreateParticle("particles/items_fx/blink_dagger_start.vpcf", ParticleAttachment.WORLDORIGIN, undefined);
        ParticleManager.SetParticleControl(startFx, 0, parent.GetAbsOrigin());
        ParticleManager.ReleaseParticleIndex(startFx);
        parent.EmitSound("DOTA_Item.BlinkDagger.Activate");
        FindClearSpaceForUnit(parent, resolveHomeFountainPos(parent), true);
        parent.Stop();
        const endFx = ParticleManager.CreateParticle("particles/items_fx/blink_dagger_end.vpcf", ParticleAttachment.WORLDORIGIN, undefined);
        ParticleManager.SetParticleControl(endFx, 0, parent.GetAbsOrigin());
        ParticleManager.ReleaseParticleIndex(endFx);
        focusPlayerCamera(pid, parent as CDOTA_BaseNPC_Hero, parent.GetAbsOrigin());
    }
}

@registerItem("item_evo_reflect_shield")
export class item_evo_reflect_shield extends BaseItem {
    public GetIntrinsicModifierName(): string { return "modifier_evo_reflect_shield_passive"; }
    public OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        if (isValidUnit(caster)) caster.AddNewModifier(caster, this, "modifier_evo_reflect_shield_active", { duration: readSpecial(this, "active_duration", 5.5) });
    }
}

@registerModifier("modifier_evo_reflect_shield_passive")
export class modifier_evo_reflect_shield_passive extends EvoDefPassiveBase {
    public IsHidden(): boolean { return true; }
    protected getDefaults(): Record<string, number> {
        return { bonus_health: 350, bonus_health_regen: 8, bonus_armor: 22, bonus_damage: 20, block_chance: 75, block_damage_melee: 90, block_damage_ranged: 45, passive_reflect_flat: 20, passive_reflect_pct: 20 };
    }
    protected onServerSync(first: boolean): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (isValidUnit(parent) && !parent.HasModifier("modifier_evo_no_crit")) {
            parent.AddNewModifier(parent, this.GetAbility(), "modifier_evo_no_crit", {});
        }
        if (first) this.StartIntervalThink(0.25);
    }
    public OnIntervalThink(): void { if (IsServer()) this.onServerSync(false); }
    public OnDestroy(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!isValidUnit(parent)) return;
        const remaining = [
            ...parent.FindAllModifiersByName("modifier_evo_armor_plate"),
            ...parent.FindAllModifiersByName("modifier_evo_advanced_armor_plate"),
            ...parent.FindAllModifiersByName("modifier_evo_reflect_shield_passive"),
        ].filter((mod) => mod !== this);
        if (remaining.length === 0) parent.RemoveModifierByName("modifier_evo_no_crit");
    }
    public DeclareFunctions(): ModifierFunction[] {
        return df(["MODIFIER_PROPERTY_HEALTH_BONUS", "MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT", "MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS", "MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE", "MODIFIER_PROPERTY_PHYSICAL_CONSTANT_BLOCK", "MODIFIER_EVENT_ON_TAKEDAMAGE"]);
    }
    public GetModifierPhysical_ConstantBlock(params: ModifierAttackEvent): number {
        if (!IsServer() || (params.damage_flags & DamageFlag.REFLECTION) !== 0) return 0;
        const parent = this.GetParent();
        if (!isValidUnit(parent) || params.target !== parent || !isPrimaryItemCopy(parent, this.GetAbility())) return 0;
        if (params.damage_category !== DamageCategory.ATTACK || !RollPercentage(this.val("block_chance", 75))) return 0;
        return parent.IsRangedAttacker() ? this.val("block_damage_ranged", 45) : this.val("block_damage_melee", 90);
    }
    public OnTakeDamage(event: ModifierInstanceEvent): void {
        if (!IsServer() || (event.damage_flags & (DamageFlag.REFLECTION | DamageFlag.HPLOSS)) !== 0) return;
        const parent = this.GetParent();
        const ab = this.GetAbility();
        if (!isValidUnit(parent) || !ab || ab.IsNull() || parent.IsIllusion() || !isPrimaryItemCopy(parent, ab)) return;
        if (event.unit !== parent || event.damage_category !== DamageCategory.ATTACK) return;
        const raw = event.original_damage > 0 ? event.original_damage : event.damage;
        if (raw > 0) applyReflectedDamage(parent, ab, event, this.val("passive_reflect_flat", 20) + raw * (this.val("passive_reflect_pct", 20) / 100));
    }
}

@registerModifier("modifier_evo_reflect_shield_active")
export class modifier_evo_reflect_shield_active extends BaseModifier {
    private reflectPct!: number;
    private lastSfxTime!: number;
    public IsHidden(): boolean { return false; } public IsDebuff(): boolean { return false; } public IsPurgable(): boolean { return false; }
    public GetTexture(): string { return "item_reflect_shield"; }
    public GetEffectName(): string { return "particles/items_fx/blademail.vpcf"; }
    public GetEffectAttachType(): ParticleAttachment { return ParticleAttachment.ABSORIGIN_FOLLOW; }
    public GetStatusEffectName(): string { return "particles/status_fx/status_effect_blademail.vpcf"; }
    public StatusEffectPriority(): modifierpriority { return ModifierPriority.HIGH; }
    public OnCreated(): void {
        this.reflectPct = readSpecial(this.GetAbility(), "active_reflect_pct", 100);
        this.lastSfxTime = -1;
        if (IsServer() && isValidUnit(this.GetParent())) this.GetParent().EmitSound("DOTA_Item.BladeMail.Activate");
    }
    public OnRefresh(): void { this.reflectPct = readSpecial(this.GetAbility(), "active_reflect_pct", 100); this.lastSfxTime = this.lastSfxTime ?? -1; }
    public OnDestroy(): void { if (IsServer() && isValidUnit(this.GetParent())) this.GetParent().EmitSound("DOTA_Item.BladeMail.Deactivate"); }
    public DeclareFunctions(): ModifierFunction[] { return df(["MODIFIER_EVENT_ON_TAKEDAMAGE"]); }
    public OnTakeDamage(event: ModifierInstanceEvent): void {
        if (!IsServer() || (event.damage_flags & (DamageFlag.REFLECTION | DamageFlag.HPLOSS)) !== 0) return;
        const parent = this.GetParent();
        if (!isValidUnit(parent) || event.unit !== parent || parent.IsIllusion() || parent.HasModifier("modifier_item_blade_mail_reflect")) return;
        const raw = event.original_damage > 0 ? event.original_damage : event.damage;
        if (raw <= 0) return;
        const target = applyReflectedDamage(parent, this.GetAbility(), event, raw * ((this.reflectPct ?? 100) / 100));
        const now = GameRules.GetDOTATime(false, false);
        if (target && target.IsHero() && now - (this.lastSfxTime ?? -1) >= 0.15) {
            this.lastSfxTime = now;
            target.EmitSound("DOTA_Item.BladeMail.Damage");
        }
    }
}
