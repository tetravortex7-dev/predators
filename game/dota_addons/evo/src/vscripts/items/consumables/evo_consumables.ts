import {
    BaseItem,
    BaseModifier,
    dotaModifierFunction,
    registerItem,
    registerModifier,
} from "../../lib/dota_ts_adapter";
import { EvoItemStateStore, isHeroOrBoss, isValidUnit } from "../item_helpers";

const SCRIPT_PATH = "items/consumables/evo_consumables";

LinkLuaModifier("modifier_evo_agility_potion", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_strength_potion", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_intelligence_potion", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_greater_clarity", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_greater_healing_salve", SCRIPT_PATH, LuaModifierMotionType.NONE);
LinkLuaModifier("modifier_evo_combined_potion", SCRIPT_PATH, LuaModifierMotionType.NONE);

function readAbilitySpecial(ability: CDOTABaseAbility | undefined, key: string, fallback: number): number {
    if (!ability || ability.IsNull()) return fallback;
    const val = ability.GetSpecialValueFor(key);
    return val > 0 ? val : fallback;
}

function shouldBreakConsumableOnDamage(parent: CDOTA_BaseNPC, params: ModifierInstanceEvent): boolean {
    if (!isValidUnit(parent) || params.unit !== parent) return false;
    if (params.damage <= 0) return false;
    const attacker = params.attacker;
    if (!isValidUnit(attacker)) return false;
    return attacker.GetTeamNumber() !== parent.GetTeamNumber() && isHeroOrBoss(attacker);
}

function castSelfBuffPotion(
    item: CDOTA_Item,
    modName: string,
    defaultDuration: number,
    syncExclusive: boolean
): void {
    if (!IsServer()) return;
    const caster = item.GetCaster();
    if (!isValidUnit(caster)) return;
    const duration = readAbilitySpecial(item, "duration", defaultDuration);
    if (syncExclusive) {
        EvoItemStateStore.syncStatPotion(caster, modName);
    }
    caster.AddNewModifier(caster, item, modName, { duration });
    EmitSoundOn("DOTA_Item.PhaseBoots.Activate", caster);
    item.SpendCharge(0.01);
}

function castCocktail(item: CDOTA_Item, defaultHp: number, defaultMana: number): void {
    if (!IsServer()) return;
    const caster = item.GetCaster();
    if (!isValidUnit(caster)) return;
    const hp = readAbilitySpecial(item, "restore_health", defaultHp);
    const mana = readAbilitySpecial(item, "restore_mana", defaultMana);
    caster.Heal(hp, item);
    caster.GiveMana(mana);
    EmitSoundOn("DOTA_Item.MagicWand.Activate", caster);
    item.SpendCharge(0.01);
}

@registerItem("item_evo_agility_potion")
export class item_evo_agility_potion extends BaseItem {
    public OnSpellStart(): void {
        castSelfBuffPotion(this, "modifier_evo_agility_potion", 20, true);
    }
}

@registerModifier("modifier_evo_agility_potion")
export class modifier_evo_agility_potion extends BaseModifier {
    private bonusAgility!: number;
    private bonusAttackSpeed!: number;

    public IsHidden(): boolean {
        return false;
    }

    public IsDebuff(): boolean {
        return false;
    }

    public IsPurgable(): boolean {
        return false;
    }

    public GetTexture(): string {
        return "item_agility_potion";
    }

    public OnCreated(): void {
        const ability = this.GetAbility();
        this.bonusAgility = readAbilitySpecial(ability, "bonus_agility", 8);
        this.bonusAttackSpeed = readAbilitySpecial(ability, "bonus_attack_speed", 15);
    }

    public OnRefresh(): void {
        this.OnCreated();
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT"),
        ];
    }

    public GetModifierBonusStats_Agility(): number {
        return this.bonusAgility ?? 8;
    }

    public GetModifierAttackSpeedBonus_Constant(): number {
        return this.bonusAttackSpeed ?? 15;
    }
}

@registerItem("item_evo_strength_potion")
export class item_evo_strength_potion extends BaseItem {
    public OnSpellStart(): void {
        castSelfBuffPotion(this, "modifier_evo_strength_potion", 20, true);
    }
}

@registerModifier("modifier_evo_strength_potion")
export class modifier_evo_strength_potion extends BaseModifier {
    private bonusStrength!: number;
    private bonusHealthRegen!: number;

    public IsHidden(): boolean {
        return false;
    }

    public IsDebuff(): boolean {
        return false;
    }

    public IsPurgable(): boolean {
        return false;
    }

    public GetTexture(): string {
        return "item_strength_potion";
    }

    public OnCreated(): void {
        const ability = this.GetAbility();
        this.bonusStrength = readAbilitySpecial(ability, "bonus_strength", 8);
        this.bonusHealthRegen = readAbilitySpecial(ability, "bonus_health_regen", 4);
    }

    public OnRefresh(): void {
        this.OnCreated();
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT"),
        ];
    }

    public GetModifierBonusStats_Strength(): number {
        return this.bonusStrength ?? 8;
    }

    public GetModifierConstantHealthRegen(): number {
        return this.bonusHealthRegen ?? 4;
    }
}

@registerItem("item_evo_intelligence_potion")
export class item_evo_intelligence_potion extends BaseItem {
    public OnSpellStart(): void {
        castSelfBuffPotion(this, "modifier_evo_intelligence_potion", 20, true);
    }
}

@registerModifier("modifier_evo_intelligence_potion")
export class modifier_evo_intelligence_potion extends BaseModifier {
    private bonusIntelligence!: number;
    private bonusSpellAmp!: number;

    public IsHidden(): boolean {
        return false;
    }

    public IsDebuff(): boolean {
        return false;
    }

    public IsPurgable(): boolean {
        return false;
    }

    public GetTexture(): string {
        return "item_intellegence_potion";
    }

    public OnCreated(): void {
        const ability = this.GetAbility();
        this.bonusIntelligence = readAbilitySpecial(ability, "bonus_intelligence", 8);
        this.bonusSpellAmp = readAbilitySpecial(ability, "bonus_spell_amp", 6);
    }

    public OnRefresh(): void {
        this.OnCreated();
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_SPELL_AMPLIFY_PERCENTAGE"),
        ];
    }

    public GetModifierBonusStats_Intellect(): number {
        return this.bonusIntelligence ?? 8;
    }

    public GetModifierSpellAmplify_Percentage(): number {
        return this.bonusSpellAmp ?? 6;
    }
}

@registerItem("item_evo_greater_clarity")
export class item_evo_greater_clarity extends BaseItem {
    public OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        const target = this.GetCursorTarget();
        if (!isValidUnit(caster) || !isValidUnit(target)) return;
        const duration = readAbilitySpecial(this, "duration", 12);
        target.AddNewModifier(caster, this, "modifier_evo_greater_clarity", { duration });
        EmitSoundOn("DOTA_Item.ClarityPotion.Activate", target);
        this.SpendCharge(0.01);
    }
}

@registerModifier("modifier_evo_greater_clarity")
export class modifier_evo_greater_clarity extends BaseModifier {
    private manaPerSecond!: number;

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
        return "item_clarity_datadriven";
    }

    public GetEffectName(): string {
        return "particles/items_fx/healing_clarity.vpcf";
    }

    public GetEffectAttachType(): ParticleAttachment {
        return ParticleAttachment.ABSORIGIN_FOLLOW;
    }

    public OnCreated(): void {
        this.manaPerSecond = readAbilitySpecial(this.GetAbility(), "mana_per_second", 20);
    }

    public OnRefresh(): void {
        this.OnCreated();
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_MANA_REGEN_CONSTANT"),
            dotaModifierFunction("MODIFIER_EVENT_ON_TAKEDAMAGE"),
        ];
    }

    public GetModifierConstantManaRegen(): number {
        return this.manaPerSecond ?? 20;
    }

    public OnTakeDamage(params: ModifierInstanceEvent): void {
        if (!IsServer()) return;
        if (shouldBreakConsumableOnDamage(this.GetParent(), params)) {
            this.Destroy();
        }
    }
}

@registerItem("item_evo_greater_healing_salve")
export class item_evo_greater_healing_salve extends BaseItem {
    public OnSpellStart(): void {
        if (!IsServer()) return;
        const caster = this.GetCaster();
        const target = this.GetCursorTarget();
        if (!isValidUnit(caster) || !isValidUnit(target)) return;
        const duration = readAbilitySpecial(this, "duration", 12);
        target.AddNewModifier(caster, this, "modifier_evo_greater_healing_salve", { duration });
        EmitSoundOn("DOTA_Item.HealingSalve.Activate", target);
        this.SpendCharge(0.01);
    }
}

@registerModifier("modifier_evo_greater_healing_salve")
export class modifier_evo_greater_healing_salve extends BaseModifier {
    private healthPerSecond!: number;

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
        return "item_flask_2_datadriven";
    }

    public GetEffectName(): string {
        return "particles/items_fx/healing_flask.vpcf";
    }

    public GetEffectAttachType(): ParticleAttachment {
        return ParticleAttachment.ABSORIGIN_FOLLOW;
    }

    public OnCreated(): void {
        this.healthPerSecond = readAbilitySpecial(this.GetAbility(), "health_per_second", 45);
    }

    public OnRefresh(): void {
        this.OnCreated();
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT"),
            dotaModifierFunction("MODIFIER_EVENT_ON_TAKEDAMAGE"),
        ];
    }

    public GetModifierConstantHealthRegen(): number {
        return this.healthPerSecond ?? 45;
    }

    public OnTakeDamage(params: ModifierInstanceEvent): void {
        if (!IsServer()) return;
        if (shouldBreakConsumableOnDamage(this.GetParent(), params)) {
            this.Destroy();
        }
    }
}

@registerItem("item_evo_cocktail")
export class item_evo_cocktail extends BaseItem {
    public OnSpellStart(): void {
        castCocktail(this, 250, 150);
    }
}

@registerItem("item_evo_combined_potion")
export class item_evo_combined_potion extends BaseItem {
    public OnSpellStart(): void {
        castSelfBuffPotion(this, "modifier_evo_combined_potion", 20, false);
    }
}

@registerModifier("modifier_evo_combined_potion")
export class modifier_evo_combined_potion extends BaseModifier {
    private bonusAllStats!: number;

    public IsHidden(): boolean {
        return false;
    }

    public IsDebuff(): boolean {
        return false;
    }

    public IsPurgable(): boolean {
        return false;
    }

    public GetTexture(): string {
        return "item_combined_potion";
    }

    public OnCreated(): void {
        this.bonusAllStats = readAbilitySpecial(this.GetAbility(), "bonus_all_stats", 9);
    }

    public OnRefresh(): void {
        this.OnCreated();
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
        ];
    }

    public GetModifierBonusStats_Strength(): number {
        return this.bonusAllStats ?? 9;
    }

    public GetModifierBonusStats_Agility(): number {
        return this.bonusAllStats ?? 9;
    }

    public GetModifierBonusStats_Intellect(): number {
        return this.bonusAllStats ?? 9;
    }
}

@registerItem("item_evo_grand_cocktail")
export class item_evo_grand_cocktail extends BaseItem {
    public OnSpellStart(): void {
        castCocktail(this, 550, 320);
    }
}
