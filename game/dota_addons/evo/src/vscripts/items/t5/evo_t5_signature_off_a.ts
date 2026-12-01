import { BaseItem, BaseModifier, dotaModifierFunction, dotaModifierState, registerItem, registerModifier } from "../../lib/dota_ts_adapter";
import { isEvoCreepUnit } from "../../lib/unit_helpers";
import { EvoItemStateStore, getItemPotencyMultiplier, isHeroOrBoss, isValidUnit, isWardOrBioTurret, markMidasXpBypass } from "../item_helpers";

const SCRIPT_PATH = "items/t5/evo_t5_signature_off_a";
const df = (names: string[]): ModifierFunction[] => names.map((n) => dotaModifierFunction(n));
const readSpecial = (ab: CDOTABaseAbility | undefined, key: string, fallback: number): number => (!ab || ab.IsNull() ? fallback : (ab.GetSpecialValueFor(key) !== 0 ? ab.GetSpecialValueFor(key) : fallback));

function loadSpecs(ab: CDOTABaseAbility | undefined, defaults: Record<string, number>): Record<string, number> {
    const out: Record<string, number> = {};
    for (const [k, d] of Object.entries(defaults)) out[k] = readSpecial(ab, k, d);
    return out;
}

for (const modName of [
    "modifier_evo_durandal_passive", "modifier_evo_durandal_spellweave", "modifier_evo_hand_of_midas_2_passive",
    "modifier_evo_midas_blade_passive", "modifier_evo_midas_blade_debuff", "modifier_evo_midas_recharge",
    "modifier_evo_scarlet_edge_passive", "modifier_evo_scarlet_edge_debuff",
]) LinkLuaModifier(modName, SCRIPT_PATH, LuaModifierMotionType.NONE);

type MidasItemState = CDOTA_Item & { __evoMidasInit?: boolean; __evoMidasNextChargeAt?: number; __evoLastSavedCharges?: number };

function isPrimaryCopy(unit: CDOTA_BaseNPC, item: CDOTABaseAbility | undefined): boolean {
    if (!item || item.IsNull() || !IsValidEntity(item)) return false;
    const itemName = item.GetAbilityName();
    for (let slot = 0; slot <= 5; slot++) {
        const slotItem = unit.GetItemInSlot(slot);
        if (slotItem && !slotItem.IsNull() && IsValidEntity(slotItem) && slotItem.GetAbilityName() === itemName) return slotItem === item;
    }
    return false;
}

function getCdrScale(unit: CDOTA_BaseNPC): number { return Math.max(0.25, Math.min(1, unit.GetCooldownReduction())); }
function isValidDamageVictim(parent: CDOTA_BaseNPC, target: CBaseEntity | undefined): target is CDOTA_BaseNPC {
    return isValidUnit(target) && !target.IsBuilding() && !target.IsOther() && target.GetTeamNumber() !== parent.GetTeamNumber();
}
function isValidCombatTarget(parent: CDOTA_BaseNPC, target: CBaseEntity | undefined): target is CDOTA_BaseNPC {
    return isValidDamageVictim(parent, target) && target.IsAlive();
}

function saveMidas2Charges(unit: CDOTA_BaseNPC, item: MidasItemState, charges: number): void {
    if (unit.IsIllusion() || item.__evoLastSavedCharges === charges) return;
    const pid = unit.GetPlayerOwnerID();
    if (!PlayerResource.IsValidPlayerID(pid)) return;
    item.__evoLastSavedCharges = charges;
    EvoItemStateStore.setSavedMidasCharges(pid, charges);
}

function spawnMidasFx(caster: CDOTA_BaseNPC, target: CDOTA_BaseNPC): void {
    target.EmitSound("DOTA_Item.Hand_Of_Midas");
    const pfx = ParticleManager.CreateParticle("particles/items2_fx/hand_of_midas.vpcf", ParticleAttachment.ABSORIGIN_FOLLOW, target);
    ParticleManager.SetParticleControlEnt(pfx, 1, caster, ParticleAttachment.POINT_FOLLOW, "attach_hitloc", caster.GetAbsOrigin(), true);
    ParticleManager.ReleaseParticleIndex(pfx);
}

function midasCastFilter(item: CDOTA_Item, target: CDOTA_BaseNPC, allowHeroes: boolean): UnitFilterResult {
    if (!target || target.IsNull() || !IsValidEntity(target)) return UnitFilterResult.FAIL_OTHER;
    const caster = item.GetCaster();
    if (!caster || caster.IsNull()) return UnitFilterResult.FAIL_OTHER;
    if (target.GetTeamNumber() === caster.GetTeamNumber()) return UnitFilterResult.FAIL_FRIENDLY;
    if (item.GetCurrentCharges() <= 0) return UnitFilterResult.FAIL_CUSTOM;
    if (allowHeroes && target.IsHero()) return UnitFilterResult.SUCCESS;
    if (target.IsHero() || target.IsConsideredHero() || target.IsAncient() || target.IsBuilding() || target.IsOther()) return UnitFilterResult.FAIL_CUSTOM;
    if (IsServer() && !isEvoCreepUnit(target)) return UnitFilterResult.FAIL_CUSTOM;
    return UnitFilterResult.SUCCESS;
}

function syncMidasRechargeBuff(unit: CDOTA_BaseNPC, item: MidasItemState, maxCharges: number, now: number): void {
    const charges = item.GetCurrentCharges();
    if (charges < maxCharges && (item.__evoMidasNextChargeAt ?? 0) > now) {
        const rem = Math.max(0.1, (item.__evoMidasNextChargeAt ?? now) - now);
        const mod = unit.AddNewModifier(unit, item, "modifier_evo_midas_recharge", { duration: rem });
        if (mod && !mod.IsNull()) mod.SetStackCount(Math.ceil(rem));
        return;
    }
    const existing = unit.FindModifierByName("modifier_evo_midas_recharge");
    if (existing && !existing.IsNull() && existing.GetAbility() === item) existing.Destroy();
}

function consumeMidasCharge(item: MidasItemState, caster: CDOTA_BaseNPC, saveForUpgrade: boolean): boolean {
    const prevCharges = item.GetCurrentCharges();
    if (prevCharges <= 0) return false;
    const maxCharges = readSpecial(item, "max_charges", 3);
    const restoreTime = readSpecial(item, "charge_restore_time", 105);
    const now = GameRules.GetDOTATime(false, false);
    const nextCharges = prevCharges - 1;
    item.SetCurrentCharges(nextCharges);
    if (prevCharges >= maxCharges || (item.__evoMidasNextChargeAt ?? 0) <= now) item.__evoMidasNextChargeAt = now + restoreTime * getCdrScale(caster);
    if (nextCharges === 0) item.StartCooldown(Math.max(0.1, (item.__evoMidasNextChargeAt ?? now + restoreTime) - now));
    if (saveForUpgrade) saveMidas2Charges(caster, item, nextCharges);
    syncMidasRechargeBuff(caster, item, maxCharges, now);
    return true;
}

function transmuteCreep(item: CDOTA_Item, caster: CDOTA_BaseNPC, target: CDOTA_BaseNPC): void {
    const pid = caster.GetPlayerOwnerID();
    const bonusGold = readSpecial(item, "bonus_gold", 160);
    const xpMult = readSpecial(item, "xp_multiplier", 2.1);
    const deathXp = Math.max(0, target.GetDeathXP());
    const isNeutral = target.IsNeutralUnitType() || target.GetTeamNumber() === DotaTeam.NEUTRALS;
    const origin = target.GetAbsOrigin();
    spawnMidasFx(caster, target);
    if (PlayerResource.IsValidPlayerID(pid)) {
        PlayerResource.ModifyGold(pid, bonusGold, true, ModifyGoldReason.CREEP_KILL);
        SendOverheadEventMessage(undefined, OverheadAlert.GOLD, target, bonusGold, undefined);
        const hero = caster.IsRealHero() ? caster : PlayerResource.GetSelectedHeroEntity(pid);
        if (hero && !hero.IsNull() && IsValidEntity(hero) && deathXp > 0) {
            const grantXp = Math.floor(deathXp * xpMult);
            if (grantXp > 0) {
                try { markMidasXpBypass(pid, true); hero.AddExperience(grantXp, ModifyXpReason.CREEP_KILL, false, true, 0); }
                finally { markMidasXpBypass(pid, false); }
            }
        }
    }
    target.SetMinimumGoldBounty(0); target.SetMaximumGoldBounty(0); target.SetDeathXP(0);
    target.Kill(item, caster);
    if (isNeutral) {
        const madstone = CreateItem("item_madstone_bundle", undefined, undefined);
        if (madstone && !madstone.IsNull() && IsValidEntity(madstone)) {
            CreateItemOnPositionSync(origin, madstone);
            madstone.LaunchLoot(false, 150, 0.45, Vector(origin.x + RandomFloat(-60, 60), origin.y + RandomFloat(-60, 60), origin.z), undefined);
        }
    }
}

class EvoOffPassiveBase extends BaseModifier {
    protected v!: Record<string, number>;
    public IsPurgable(): boolean { return false; }
    public RemoveOnDeath(): boolean { return false; }
    public GetAttributes(): ModifierAttribute { return ModifierAttribute.MULTIPLE; }
}

@registerItem("item_evo_durandal")
export class item_evo_durandal extends BaseItem {
    public GetIntrinsicModifierName(): string { return "modifier_evo_durandal_passive"; }
    public OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster(); const target = this.GetCursorTarget();
        if (!isValidUnit(caster) || !isValidUnit(target) || !target.IsAlive() || target.TriggerSpellAbsorb(this)) return;
        const baseDmg = readSpecial(this, "burst_damage", 1000);
        caster.EmitSound("DOTA_Item.Dagon.Activate"); target.EmitSound("DOTA_Item.Dagon5.Target");
        const pfx = ParticleManager.CreateParticle("particles/items_fx/dagon.vpcf", ParticleAttachment.ABSORIGIN_FOLLOW, caster);
        ParticleManager.SetParticleControlEnt(pfx, 0, caster, ParticleAttachment.POINT_FOLLOW, "attach_attack1", caster.GetAbsOrigin(), true);
        ParticleManager.SetParticleControlEnt(pfx, 1, target, ParticleAttachment.POINT_FOLLOW, "attach_hitloc", target.GetAbsOrigin(), true);
        ParticleManager.SetParticleControl(pfx, 2, Vector(baseDmg * getItemPotencyMultiplier(caster), 0, 0));
        ParticleManager.ReleaseParticleIndex(pfx);
        if (target.IsIllusion()) target.Kill(this, caster);
        else ApplyDamage({ victim: target, attacker: caster, ability: this, damage: baseDmg, damage_type: DamageTypes.MAGICAL });
        if (!caster.IsIllusion() && caster.IsAlive()) {
            for (const mod of caster.FindAllModifiersByName("modifier_evo_durandal_passive")) {
                if (mod && !mod.IsNull()) (mod as modifier_evo_durandal_passive).markSpellweaveTriggered();
            }
            caster.AddNewModifier(caster, this, "modifier_evo_durandal_spellweave", { duration: readSpecial(this, "spellweave_duration", 4), bonusPct: readSpecial(this, "burst_spellweave_bonus_pct", 30) });
        }
    }
}

@registerModifier("modifier_evo_durandal_passive")
export class modifier_evo_durandal_passive extends EvoOffPassiveBase {
    private lastSpellweaveAt!: number;
    public IsHidden(): boolean { return true; }
    public OnCreated(): void { this.initValues(); this.lastSpellweaveAt = -999; }
    public OnRefresh(): void { this.initValues(); this.lastSpellweaveAt = this.lastSpellweaveAt ?? -999; }
    private initValues(): void {
        this.v = loadSpecs(this.GetAbility(), {
            bonus_all_stats: 12, bonus_health: 250, bonus_mana: 450, bonus_hp_regen: 5.5, bonus_mana_regen: 2.25,
            cast_range_bonus: 200, arcane_siphon_pct: 5, arcane_siphon_creep_pct: 50, spellweave_cooldown: 1.5, spellweave_duration: 4,
        });
    }
    public markSpellweaveTriggered(): void { this.lastSpellweaveAt = GameRules.GetDOTATime(false, false); }
    public DeclareFunctions(): ModifierFunction[] {
        return df([
            "MODIFIER_PROPERTY_STATS_STRENGTH_BONUS", "MODIFIER_PROPERTY_STATS_AGILITY_BONUS", "MODIFIER_PROPERTY_STATS_INTELLECT_BONUS",
            "MODIFIER_PROPERTY_HEALTH_BONUS", "MODIFIER_PROPERTY_MANA_BONUS", "MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT",
            "MODIFIER_PROPERTY_MANA_REGEN_CONSTANT", "MODIFIER_PROPERTY_CAST_RANGE_BONUS", "MODIFIER_EVENT_ON_TAKEDAMAGE", "MODIFIER_EVENT_ON_ABILITY_EXECUTED",
        ]);
    }
    public GetModifierBonusStats_Strength(): number { return this.v?.bonus_all_stats ?? 12; }
    public GetModifierBonusStats_Agility(): number { return this.v?.bonus_all_stats ?? 12; }
    public GetModifierBonusStats_Intellect(): number { return this.v?.bonus_all_stats ?? 12; }
    public GetModifierHealthBonus(): number { return this.v?.bonus_health ?? 250; }
    public GetModifierManaBonus(): number { return this.v?.bonus_mana ?? 450; }
    public GetModifierConstantHealthRegen(): number { return this.v?.bonus_hp_regen ?? 5.5; }
    public GetModifierConstantManaRegen(): number { return this.v?.bonus_mana_regen ?? 2.25; }
    public GetModifierCastRangeBonus(): number {
        const parent = this.GetParent();
        if (!isValidUnit(parent) || !isPrimaryCopy(parent, this.GetAbility()) || parent.HasItemInInventory("item_aether_lens")) return 0;
        return this.v?.cast_range_bonus ?? 200;
    }
    public OnTakeDamage(event: ModifierInstanceEvent): void {
        if (!IsServer() || (event.damage_flags & (DamageFlag.REFLECTION | DamageFlag.HPLOSS)) !== 0) return;
        const parent = this.GetParent(); const ab = this.GetAbility();
        if (!isValidUnit(parent) || !parent.IsAlive() || parent.IsIllusion() || isWardOrBioTurret(parent)) return;
        if (!ab || ab.IsNull() || !isPrimaryCopy(parent, ab) || event.attacker !== parent || event.damage <= 0) return;
        if (event.damage_type !== DamageTypes.MAGICAL) return;
        if (event.damage_category !== DamageCategory.SPELL && (!event.inflictor || event.inflictor.IsNull())) return;
        if (!isValidDamageVictim(parent, event.unit)) return;
        const mana = event.damage * ((this.v?.arcane_siphon_pct ?? 5) / 100) * (!isHeroOrBoss(event.unit) ? (this.v?.arcane_siphon_creep_pct ?? 50) / 100 : 1);
        if (mana > 0) parent.GiveMana(mana);
    }
    public OnAbilityExecuted(event: ModifierAbilityEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent(); const ab = this.GetAbility();
        if (!isValidUnit(parent) || parent.IsIllusion() || !ab || ab.IsNull() || !isPrimaryCopy(parent, ab) || event.unit !== parent) return;
        if (!event.ability || event.ability.IsNull() || event.ability === ab || event.ability.IsItem() || event.ability.IsToggle() || !event.ability.ProcsMagicStick()) return;
        const now = GameRules.GetDOTATime(false, false);
        if (now - (this.lastSpellweaveAt ?? -999) < (this.v?.spellweave_cooldown ?? 1.5)) return;
        this.lastSpellweaveAt = now;
        parent.AddNewModifier(parent, ab, "modifier_evo_durandal_spellweave", { duration: this.v?.spellweave_duration ?? 4, bonusPct: 0 });
    }
}

@registerModifier("modifier_evo_durandal_spellweave")
export class modifier_evo_durandal_spellweave extends BaseModifier {
    private bonusPct!: number; private spellweaveDmg!: number;
    public IsHidden(): boolean { return false; }
    public IsDebuff(): boolean { return false; }
    public IsPurgable(): boolean { return true; }
    public GetTexture(): string { return "item_durandal"; }
    public OnCreated(params?: { bonusPct?: number }): void {
        this.bonusPct = 0; this.spellweaveDmg = 60; this.SetHasCustomTransmitterData(true);
        if (IsServer()) this.updateDamage(params?.bonusPct ?? 0, false);
    }
    public OnRefresh(params?: { bonusPct?: number }): void { if (IsServer()) this.updateDamage(params?.bonusPct ?? 0, true); }
    private updateDamage(incomingPct: number, isRefresh: boolean): void {
        const parent = this.GetParent(); const ab = this.GetAbility();
        this.bonusPct = isRefresh ? Math.max(this.bonusPct ?? 0, incomingPct) : incomingPct;
        const heroInt = isValidUnit(parent) && parent.IsHero() ? parent.GetIntellect(false) : 0;
        this.spellweaveDmg = (readSpecial(ab, "spellweave_base_damage", 60) + heroInt * (readSpecial(ab, "spellweave_int_pct", 85) / 100)) * (1 + this.bonusPct / 100);
        this.SendBuffRefreshToClients();
    }
    public AddCustomTransmitterData(): { dmg: number } { return { dmg: Math.round(this.spellweaveDmg ?? 60) }; }
    public HandleCustomTransmitterData(data: { dmg?: number }): void { this.spellweaveDmg = data.dmg ?? 60; }
    public CheckState(): Partial<Record<ModifierState, boolean>> {
        const p = this.GetParent();
        return isValidUnit(p) && !p.IsIllusion() ? { [dotaModifierState("MODIFIER_STATE_CANNOT_MISS")]: true } : {};
    }
    public DeclareFunctions(): ModifierFunction[] { return df(["MODIFIER_PROPERTY_TOOLTIP", "MODIFIER_EVENT_ON_ATTACK_LANDED"]); }
    public OnTooltip(): number { return Math.round(this.spellweaveDmg ?? 60); }
    public OnAttackLanded(event: ModifierAttackEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!isValidUnit(parent) || parent.IsIllusion() || isWardOrBioTurret(parent) || event.attacker !== parent || !isValidCombatTarget(parent, event.target)) return;
        const ab = this.GetAbility();
        ApplyDamage({ victim: event.target, attacker: parent, ability: ab && !ab.IsNull() ? ab : undefined, damage: this.spellweaveDmg ?? 60, damage_type: DamageTypes.MAGICAL });
        event.target.EmitSound("Item.Phylactery.Target"); this.Destroy();
    }
}
class EvoMidasPassiveBase extends EvoOffPassiveBase {
    protected isMidas2(): boolean { return false; }
    public OnCreated(): void {
        this.initSpecs();
        if (!IsServer()) return;
        const parent = this.GetParent(); const item = this.GetAbility() as MidasItemState | undefined;
        if (!isValidUnit(parent) || !item || item.IsNull() || parent.IsIllusion()) return;
        const pid = parent.GetPlayerOwnerID(); const now = GameRules.GetDOTATime(false, false);
        if (!item.__evoMidasInit) {
            item.__evoMidasInit = true;
            const preserved = PlayerResource.IsValidPlayerID(pid) ? EvoItemStateStore.consumeSavedMidasCharges(pid) : undefined;
            const initial = this.isMidas2() ? Math.min(this.v.max_charges, 1 + (preserved ?? 0)) : Math.min(this.v.max_charges, preserved !== undefined ? preserved : 1);
            item.SetCurrentCharges(initial);
            item.__evoMidasNextChargeAt = initial < this.v.max_charges ? now + this.v.charge_restore_time * getCdrScale(parent) : 0;
        } else if (PlayerResource.IsValidPlayerID(pid)) EvoItemStateStore.consumeSavedMidasCharges(pid);
        if (isPrimaryCopy(parent, item)) { this.syncChargeState(parent, item, now); this.StartIntervalThink(0.25); }
    }
    public OnRefresh(): void { this.initSpecs(); }
    private initSpecs(): void { this.v = loadSpecs(this.GetAbility(), { bonus_attack_speed: 40, bonus_damage: 0, max_charges: 3, charge_restore_time: 105 }); }
    private syncChargeState(parent: CDOTA_BaseNPC, item: MidasItemState, now: number): void {
        const maxC = this.v?.max_charges ?? 3; const restore = this.v?.charge_restore_time ?? 105;
        let charges = item.GetCurrentCharges();
        if (charges < maxC) {
            if ((item.__evoMidasNextChargeAt ?? 0) <= 0) item.__evoMidasNextChargeAt = now + restore * getCdrScale(parent);
            while (charges < maxC && now >= (item.__evoMidasNextChargeAt ?? 0)) {
                charges += 1; item.SetCurrentCharges(charges);
                if (!item.IsCooldownReady()) item.EndCooldown();
                item.__evoMidasNextChargeAt = charges < maxC ? (item.__evoMidasNextChargeAt ?? now) + restore * getCdrScale(parent) : 0;
            }
            if (charges === 0 && item.IsCooldownReady()) item.StartCooldown(Math.max(0.1, (item.__evoMidasNextChargeAt ?? now + restore) - now));
        } else {
            item.__evoMidasNextChargeAt = 0;
            if (!item.IsCooldownReady()) item.EndCooldown();
        }
        if (this.isMidas2()) saveMidas2Charges(parent, item, charges);
        syncMidasRechargeBuff(parent, item, maxC, now);
    }
    public OnIntervalThink(): void {
        if (!IsServer()) return;
        const parent = this.GetParent(); const item = this.GetAbility() as MidasItemState | undefined;
        if (!isValidUnit(parent) || !item || item.IsNull() || parent.IsIllusion() || !isPrimaryCopy(parent, item)) return;
        this.syncChargeState(parent, item, GameRules.GetDOTATime(false, false));
    }
    public OnDestroy(): void {
        if (!IsServer()) return;
        const parent = this.GetParent(); const item = this.GetAbility() as MidasItemState | undefined;
        if (!isValidUnit(parent) || parent.IsIllusion()) return;
        if (this.isMidas2() && item && !item.IsNull()) saveMidas2Charges(parent, item, item.GetCurrentCharges());
        const existing = parent.FindModifierByName("modifier_evo_midas_recharge");
        if (existing && !existing.IsNull() && (!item || item.IsNull() || existing.GetAbility() === item)) existing.Destroy();
    }
    public DeclareFunctions(): ModifierFunction[] { return df(["MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT", "MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE"]); }
    public GetModifierAttackSpeedBonus_Constant(): number { return this.v?.bonus_attack_speed ?? 40; }
    public GetModifierPreAttack_BonusDamage(): number { return this.v?.bonus_damage ?? 0; }
}
@registerItem("item_evo_hand_of_midas_2")
export class item_evo_hand_of_midas_2 extends BaseItem {
    public GetIntrinsicModifierName(): string { return "modifier_evo_hand_of_midas_2_passive"; }
    public CastFilterResultTarget(target: CDOTA_BaseNPC): UnitFilterResult { return midasCastFilter(this, target, false); }
    public GetCustomCastErrorTarget(_target: CDOTA_BaseNPC): string { return this.GetCurrentCharges() <= 0 ? "#dota_hud_error_no_charges" : "#dota_hud_error_cant_cast"; }
    public OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster(); const target = this.GetCursorTarget();
        if (!isValidUnit(caster) || !isValidUnit(target) || !target.IsAlive()) return;
        if (target.IsHero() || target.IsConsideredHero() || target.IsAncient() || !isEvoCreepUnit(target)) return;
        if (consumeMidasCharge(this as unknown as MidasItemState, caster, true)) transmuteCreep(this, caster, target);
    }
}
@registerModifier("modifier_evo_hand_of_midas_2_passive")
export class modifier_evo_hand_of_midas_2_passive extends EvoMidasPassiveBase { public IsHidden(): boolean { return true; } protected isMidas2(): boolean { return true; } }
@registerItem("item_evo_midas_blade")
export class item_evo_midas_blade extends BaseItem {
    public GetIntrinsicModifierName(): string { return "modifier_evo_midas_blade_passive"; }
    public CastFilterResultTarget(target: CDOTA_BaseNPC): UnitFilterResult { return midasCastFilter(this, target, true); }
    public GetCustomCastErrorTarget(_target: CDOTA_BaseNPC): string { return this.GetCurrentCharges() <= 0 ? "#dota_hud_error_no_charges" : "#dota_hud_error_cant_cast"; }
    public OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster(); const target = this.GetCursorTarget();
        if (!isValidUnit(caster) || !isValidUnit(target) || !target.IsAlive()) return;
        if (!target.IsHero() && (target.IsConsideredHero() || target.IsAncient() || !isEvoCreepUnit(target))) return;
        if (!consumeMidasCharge(this as unknown as MidasItemState, caster, false)) return;
        if (!target.IsHero()) { transmuteCreep(this, caster, target); return; }
        if (target.TriggerSpellAbsorb(this)) return;
        spawnMidasFx(caster, target);
        const pid = caster.GetPlayerOwnerID();
        if (target.IsRealHero() && PlayerResource.IsValidPlayerID(pid)) {
            const hitGold = readSpecial(this, "hero_hit_gold", 100);
            PlayerResource.ModifyGold(pid, hitGold, true, ModifyGoldReason.ABILITY_GOLD);
            SendOverheadEventMessage(undefined, OverheadAlert.GOLD, target, hitGold, undefined);
            target.AddNewModifier(caster, this, "modifier_evo_midas_blade_debuff", { duration: readSpecial(this, "hero_debuff_duration", 4) });
        }
        const dmg = readSpecial(this, "hero_base_damage", 150) + target.GetHealth() * (readSpecial(this, "hero_current_hp_pct", 10) / 100);
        ApplyDamage({ victim: target, attacker: caster, ability: this, damage: dmg, damage_type: DamageTypes.PHYSICAL });
    }
}

@registerModifier("modifier_evo_midas_blade_passive")
export class modifier_evo_midas_blade_passive extends EvoMidasPassiveBase { public IsHidden(): boolean { return true; } }
@registerModifier("modifier_evo_midas_recharge")
export class modifier_evo_midas_recharge extends BaseModifier {
    public IsHidden(): boolean { return false; } public IsDebuff(): boolean { return false; } public IsPurgable(): boolean { return false; } public RemoveOnDeath(): boolean { return false; }
    public GetTexture(): string {
        const ab = this.GetAbility();
        return ab && !ab.IsNull() && ab.GetAbilityName() === "item_evo_midas_blade" ? "item_midas_sword" : "item_hand_of_midas_custom_two";
    }
    public DeclareFunctions(): ModifierFunction[] { return df(["MODIFIER_PROPERTY_TOOLTIP"]); }
    public OnTooltip(): number { return this.GetStackCount(); }
}
@registerModifier("modifier_evo_midas_blade_debuff")
export class modifier_evo_midas_blade_debuff extends BaseModifier {
    private killGold!: number;
    public IsHidden(): boolean { return false; } public IsDebuff(): boolean { return true; } public IsPurgable(): boolean { return true; }
    public GetTexture(): string { return "item_midas_sword"; }
    public OnCreated(): void { this.killGold = readSpecial(this.GetAbility(), "hero_kill_gold", 200); }
    public OnRefresh(): void { this.killGold = readSpecial(this.GetAbility(), "hero_kill_gold", 200); }
    public DeclareFunctions(): ModifierFunction[] { return df(["MODIFIER_PROPERTY_TOOLTIP", "MODIFIER_EVENT_ON_DEATH"]); }
    public OnTooltip(): number { return this.killGold ?? 200; }
    public OnDeath(event: ModifierInstanceEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!isValidUnit(parent) || event.unit !== parent || !parent.IsRealHero() || parent.IsReincarnating()) return;
        const caster = this.GetCaster(); const pid = isValidUnit(caster) ? caster.GetPlayerOwnerID() : (-1 as PlayerID);
        if (!PlayerResource.IsValidPlayerID(pid)) return;
        const bonus = this.killGold ?? 200;
        PlayerResource.ModifyGold(pid, bonus, true, ModifyGoldReason.ABILITY_GOLD);
        SendOverheadEventMessage(undefined, OverheadAlert.GOLD, parent, bonus, undefined);
    }
}

@registerItem("item_evo_scarlet_edge")
export class item_evo_scarlet_edge extends BaseItem { public GetIntrinsicModifierName(): string { return "modifier_evo_scarlet_edge_passive"; } }
@registerModifier("modifier_evo_scarlet_edge_passive")
export class modifier_evo_scarlet_edge_passive extends EvoOffPassiveBase {
    public IsHidden(): boolean { return true; }
    public OnCreated(): void { this.v = loadSpecs(this.GetAbility(), { bonus_damage: 70, bonus_health: 300, bonus_agility: 10, debuff_duration: 4 }); }
    public OnRefresh(): void { this.OnCreated(); }
    public DeclareFunctions(): ModifierFunction[] {
        return df(["MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE", "MODIFIER_PROPERTY_HEALTH_BONUS", "MODIFIER_PROPERTY_STATS_AGILITY_BONUS", "MODIFIER_EVENT_ON_ATTACK_LANDED"]);
    }
    public GetModifierPreAttack_BonusDamage(): number { return this.v?.bonus_damage ?? 70; }
    public GetModifierHealthBonus(): number { return this.v?.bonus_health ?? 300; }
    public GetModifierBonusStats_Agility(): number { return this.v?.bonus_agility ?? 10; }
    public OnAttackLanded(event: ModifierAttackEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent(); const ab = this.GetAbility();
        if (!isValidUnit(parent) || parent.IsIllusion() || isWardOrBioTurret(parent)) return;
        if (!ab || ab.IsNull() || !isPrimaryCopy(parent, ab) || event.attacker !== parent || !isValidCombatTarget(parent, event.target)) return;
        event.target.AddNewModifier(parent, ab, "modifier_evo_scarlet_edge_debuff", { duration: this.v?.debuff_duration ?? 4, is_ranged: parent.IsRangedAttacker() ? 1 : 0 });
    }
}
@registerModifier("modifier_evo_scarlet_edge_debuff")
export class modifier_evo_scarlet_edge_debuff extends BaseModifier {
    private healReduction!: number; private slowPct!: number; private dps!: number; private tickInterval!: number;
    public IsHidden(): boolean { return false; } public IsDebuff(): boolean { return true; } public IsPurgable(): boolean { return true; }
    public GetTexture(): string { return "item_scarlet_edge"; }
    public GetEffectName(): string { return "particles/items2_fx/sange_maim.vpcf"; }
    public GetEffectAttachType(): ParticleAttachment { return ParticleAttachment.ABSORIGIN_FOLLOW; }
    public OnCreated(params?: { is_ranged?: number }): void {
        this.initValues(params); this.SetHasCustomTransmitterData(true);
        if (IsServer()) { this.SendBuffRefreshToClients(); this.StartIntervalThink(this.tickInterval); }
    }
    public OnRefresh(params?: { is_ranged?: number }): void { this.initValues(params); if (IsServer()) this.SendBuffRefreshToClients(); }
    private initValues(params?: { is_ranged?: number }): void {
        const ab = this.GetAbility();
        this.healReduction = readSpecial(ab, "heal_reduction", 45); this.dps = readSpecial(ab, "dps", 40); this.tickInterval = readSpecial(ab, "tick_interval", 0.5);
        const caster = this.GetCaster();
        const isRanged = params?.is_ranged !== undefined ? params.is_ranged !== 0 : (isValidUnit(caster) && caster.IsRangedAttacker());
        this.slowPct = isRanged ? readSpecial(ab, "slow_ranged", 10) : readSpecial(ab, "slow_melee", 16);
    }
    public AddCustomTransmitterData(): { slowPct: number } { return { slowPct: this.slowPct ?? 16 }; }
    public HandleCustomTransmitterData(data: { slowPct?: number }): void { this.slowPct = data.slowPct ?? 16; }
    public DeclareFunctions(): ModifierFunction[] {
        return df(["MODIFIER_PROPERTY_HEAL_AMPLIFY_PERCENTAGE_TARGET", "MODIFIER_PROPERTY_HP_REGEN_AMPLIFY_PERCENTAGE", "MODIFIER_PROPERTY_LIFESTEAL_AMPLIFY_PERCENTAGE", "MODIFIER_PROPERTY_MOVESPEED_BONUS_PERCENTAGE", "MODIFIER_PROPERTY_TOOLTIP"]);
    }
    public GetModifierHealAmplify_PercentageTarget(): number { return -(this.healReduction ?? 45); }
    public GetModifierHPRegenAmplify_Percentage(): number { return -(this.healReduction ?? 45); }
    public GetModifierLifestealRegenAmplify_Percentage(): number { return -(this.healReduction ?? 45); }
    public GetModifierMoveSpeedBonus_Percentage(): number { return -(this.slowPct ?? 16); }
    public OnTooltip(): number { return this.dps ?? 40; }
    public OnIntervalThink(): void {
        if (!IsServer()) return;
        const parent = this.GetParent(); const caster = this.GetCaster(); const ab = this.GetAbility();
        if (!isValidUnit(parent) || !parent.IsAlive() || !isValidUnit(caster)) return;
        ApplyDamage({ victim: parent, attacker: caster, ability: ab && !ab.IsNull() ? ab : undefined, damage: (this.dps ?? 40) * (this.tickInterval ?? 0.5), damage_type: DamageTypes.MAGICAL });
    }
}
