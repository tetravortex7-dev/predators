import { MutationDefinition, MutationSlotType } from "./data_schemas";

export const EVO_MUTATIONS_CATALOG: readonly MutationDefinition[] = [
    {
        id: "evo_mut_blood_metabolism",
        slotType: "ACTIVE_UPGRADE",
        triggerType: "PASSIVE",
        modifierName: "modifier_evo_mut_blood_metabolism",
        iconAbility: "bloodseeker_bloodrage",
    },
    {
        id: "evo_mut_glass_predator",
        slotType: "ACTIVE_UPGRADE",
        triggerType: "PASSIVE",
        modifierName: "modifier_evo_mut_glass_predator",
        iconAbility: "phantom_assassin_coup_de_grace",
    },
    {
        id: "evo_mut_colossus",
        slotType: "PASSIVE_SLOT_1",
        triggerType: "PASSIVE",
        modifierName: "modifier_evo_mut_colossus",
        iconAbility: "tiny_grow",
    },
    {
        id: "evo_mut_feral_grip",
        slotType: "PASSIVE_SLOT_1",
        triggerType: "PASSIVE",
        modifierName: "modifier_evo_mut_feral_grip",
        iconAbility: "ursa_fury_swipes",
    },
    {
        id: "evo_mut_mystic_pulse",
        slotType: "ACTIVE_UPGRADE",
        triggerType: "PASSIVE",
        modifierName: "modifier_evo_mut_mystic_pulse",
        iconAbility: "antimage_mana_break",
    },
    {
        id: "evo_mut_chitin_crit",
        slotType: "ACTIVE_UPGRADE",
        triggerType: "PASSIVE",
        modifierName: "modifier_evo_mut_chitin_crit",
        iconAbility: "nyx_assassin_spiked_carapace",
    },
    {
        id: "evo_mut_blade_resonance",
        slotType: "PASSIVE_SLOT_1",
        triggerType: "PASSIVE",
        modifierName: "modifier_evo_mut_blade_resonance",
        iconAbility: "void_spirit_astral_step",
    },
    {
        id: "evo_mut_double_helix",
        slotType: "PASSIVE_SLOT_2",
        triggerType: "PASSIVE",
        modifierName: "modifier_evo_mut_double_helix",
        iconAbility: "ogre_magi_multicast",
    },
    {
        id: "evo_mut_acid_trail",
        slotType: "PASSIVE_SLOT_1",
        triggerType: "INTERVAL",
        modifierName: "modifier_evo_mut_acid_trail",
        iconAbility: "alchemist_acid_spray",
    },
    {
        id: "evo_mut_kinetic_discharge",
        slotType: "ACTIVE_UPGRADE",
        triggerType: "INTERVAL",
        modifierName: "modifier_evo_mut_kinetic_discharge",
        iconAbility: "zuus_arc_lightning",
    },
    {
        id: "evo_mut_phase_shift",
        slotType: "PASSIVE_SLOT_2",
        triggerType: "ON_DAMAGE_TAKEN",
        modifierName: "modifier_evo_mut_phase_shift",
        iconAbility: "puck_phase_shift",
    },
    {
        id: "evo_mut_colossus_shield",
        slotType: "PASSIVE_SLOT_1",
        triggerType: "PASSIVE",
        modifierName: "modifier_evo_mut_colossus_shield",
        iconAbility: "abaddon_aphotic_shield",
    },
    {
        id: "evo_mut_adaptive_carapace",
        slotType: "PASSIVE_SLOT_2",
        triggerType: "ON_DAMAGE_TAKEN",
        modifierName: "modifier_evo_mut_adaptive_carapace",
        iconAbility: "morphling_morph_str",
    },
    {
        id: "evo_mut_chain_detonation",
        slotType: "ACTIVE_UPGRADE",
        triggerType: "ON_KILL",
        modifierName: "modifier_evo_mut_chain_detonation",
        iconAbility: "sandking_caustic_finale",
    },
    {
        id: "evo_mut_aftermath_burst",
        slotType: "PASSIVE_SLOT_2",
        triggerType: "PASSIVE",
        modifierName: "modifier_evo_mut_aftermath_burst",
        iconAbility: "techies_suicide",
    },
    {
        id: "evo_mut_apex_hunger",
        slotType: "PASSIVE_SLOT_1",
        triggerType: "ON_KILL",
        modifierName: "modifier_evo_mut_apex_hunger",
        iconAbility: "slark_essence_shift",
    },
    {
        id: "evo_mut_gold_rush",
        slotType: "PASSIVE_SLOT_2",
        triggerType: "INTERVAL",
        modifierName: "modifier_evo_mut_gold_rush",
        iconAbility: "alchemist_goblins_greed",
    },
    {
        id: "evo_mut_parasitic_hive",
        slotType: "ACTIVE_UPGRADE",
        triggerType: "ON_KILL",
        modifierName: "modifier_evo_mut_parasitic_hive",
        iconAbility: "broodmother_spawn_spiderlings",
    },
];

export function getMutationDefinition(mutationId: string): MutationDefinition | undefined {
    for (const mutation of EVO_MUTATIONS_CATALOG) {
        if (mutation.id === mutationId) {
            return mutation;
        }
    }
    return undefined;
}

export function getMutationsForSlot(slotType: MutationSlotType): MutationDefinition[] {
    return EVO_MUTATIONS_CATALOG.filter((mutation) => mutation.slotType === slotType);
}
