import {
    BaseModifier,
    dotaModifierState,
    registerModifier,
} from "../lib/dota_ts_adapter";

@registerModifier("modifier_evo_tp_anchor")
export class modifier_evo_tp_anchor extends BaseModifier {
    public IsHidden(): boolean {
        return true;
    }

    public IsPurgable(): boolean {
        return false;
    }

    public RemoveOnDeath(): boolean {
        return false;
    }

    public CheckState(): Partial<Record<ModifierState, boolean>> {
        return {
            [dotaModifierState("MODIFIER_STATE_INVULNERABLE")]: true,
            [dotaModifierState("MODIFIER_STATE_NO_HEALTH_BAR")]: true,
            [dotaModifierState("MODIFIER_STATE_UNSELECTABLE")]: true,
            [dotaModifierState("MODIFIER_STATE_NO_UNIT_COLLISION")]: true,
            [dotaModifierState("MODIFIER_STATE_NOT_ON_MINIMAP")]: true,
            [dotaModifierState("MODIFIER_STATE_DISARMED")]: true,
            [dotaModifierState("MODIFIER_STATE_MAGIC_IMMUNE")]: true,
            [dotaModifierState("MODIFIER_STATE_ATTACK_IMMUNE")]: true,
        };
    }
}
