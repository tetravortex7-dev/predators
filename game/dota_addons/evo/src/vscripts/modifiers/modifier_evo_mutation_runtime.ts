import { MutationDefinition } from "../data/data_schemas";
import { getMutationDefinition } from "../data/mutations_catalog";
import { BaseModifier, dotaModifierFunction, registerModifier } from "../lib/dota_ts_adapter";
import { linkGroup1MutationModifiers } from "./mutations/mutation_group1_body";
import { linkGroup2MutationModifiers } from "./mutations/mutation_group2_rhythm";
import { linkGroup3MutationModifiers } from "./mutations/mutation_group3_movement";
import { linkGroup4MutationModifiers } from "./mutations/mutation_group4_triggers";
import { linkGroup5MutationModifiers } from "./mutations/mutation_group5_macro";

const MUTATION_RUNTIME_SCRIPT = "modifiers/modifier_evo_mutation_runtime";

export function linkMutationModifiers(): void {
    LinkLuaModifier("modifier_evo_mutation_runtime", MUTATION_RUNTIME_SCRIPT, LuaModifierMotionType.NONE);
    linkGroup1MutationModifiers();
    linkGroup2MutationModifiers();
    linkGroup3MutationModifiers();
    linkGroup4MutationModifiers();
    linkGroup5MutationModifiers();
}

@registerModifier("modifier_evo_mutation_runtime")
export class modifier_evo_mutation_runtime extends BaseModifier {
    private mutationDef?: MutationDefinition;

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

    public GetTexture(): string {
        return "alchemist_chemical_rage";
    }

    public OnCreated(params: { mutation_id?: string }): void {
        if (params?.mutation_id) {
            this.mutationDef = getMutationDefinition(params.mutation_id);
        }
    }

    public OnRefresh(params: { mutation_id?: string }): void {
        if (params?.mutation_id) {
            this.mutationDef = getMutationDefinition(params.mutation_id);
        }
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE"),
            dotaModifierFunction("MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_MOVESPEED_BONUS_CONSTANT"),
            dotaModifierFunction("MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT"),
            dotaModifierFunction("MODIFIER_PROPERTY_HEALTH_BONUS"),
        ];
    }

    public GetModifierPreAttack_BonusDamage(): number {
        return this.mutationDef?.bonusDamage ?? 0;
    }

    public GetModifierPhysicalArmorBonus(): number {
        return this.mutationDef?.bonusArmor ?? 0;
    }

    public GetModifierMoveSpeedBonus_Constant(): number {
        return this.mutationDef?.bonusMoveSpeed ?? 0;
    }

    public GetModifierAttackSpeedBonus_Constant(): number {
        return this.mutationDef?.bonusAttackSpeed ?? 0;
    }

    public GetModifierHealthBonus(): number {
        return this.mutationDef?.bonusHealth ?? 0;
    }
}
