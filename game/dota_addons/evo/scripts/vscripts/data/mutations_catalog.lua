local ____lualib = require("lualib_bundle")
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["6"] = 3,["7"] = 4,["8"] = 4,["9"] = 4,["10"] = 4,["11"] = 4,["12"] = 4,["13"] = 3,["14"] = 11,["15"] = 11,["16"] = 11,["17"] = 11,["18"] = 11,["19"] = 11,["20"] = 3,["21"] = 18,["22"] = 18,["23"] = 18,["24"] = 18,["25"] = 18,["26"] = 18,["27"] = 3,["28"] = 25,["29"] = 25,["30"] = 25,["31"] = 25,["32"] = 25,["33"] = 25,["34"] = 3,["35"] = 32,["36"] = 32,["37"] = 32,["38"] = 32,["39"] = 32,["40"] = 32,["41"] = 3,["42"] = 39,["43"] = 39,["44"] = 39,["45"] = 39,["46"] = 39,["47"] = 39,["48"] = 3,["49"] = 46,["50"] = 46,["51"] = 46,["52"] = 46,["53"] = 46,["54"] = 46,["55"] = 3,["56"] = 53,["57"] = 53,["58"] = 53,["59"] = 53,["60"] = 53,["61"] = 53,["62"] = 3,["63"] = 60,["64"] = 60,["65"] = 60,["66"] = 60,["67"] = 60,["68"] = 60,["69"] = 3,["70"] = 67,["71"] = 67,["72"] = 67,["73"] = 67,["74"] = 67,["75"] = 67,["76"] = 3,["77"] = 74,["78"] = 74,["79"] = 74,["80"] = 74,["81"] = 74,["82"] = 74,["83"] = 3,["84"] = 81,["85"] = 81,["86"] = 81,["87"] = 81,["88"] = 81,["89"] = 81,["90"] = 3,["91"] = 88,["92"] = 88,["93"] = 88,["94"] = 88,["95"] = 88,["96"] = 88,["97"] = 3,["98"] = 95,["99"] = 95,["100"] = 95,["101"] = 95,["102"] = 95,["103"] = 95,["104"] = 3,["105"] = 102,["106"] = 102,["107"] = 102,["108"] = 102,["109"] = 102,["110"] = 102,["111"] = 3,["112"] = 109,["113"] = 109,["114"] = 109,["115"] = 109,["116"] = 109,["117"] = 109,["118"] = 3,["119"] = 116,["120"] = 116,["121"] = 116,["122"] = 116,["123"] = 116,["124"] = 116,["125"] = 3,["126"] = 123,["127"] = 123,["128"] = 123,["129"] = 123,["130"] = 123,["131"] = 123,["132"] = 3,["133"] = 3,["134"] = 132,["135"] = 133,["136"] = 134,["137"] = 135,["140"] = 138,["141"] = 132,["142"] = 141,["143"] = 142,["144"] = 142,["145"] = 142,["146"] = 142,["147"] = 141});
local ____exports = {}
____exports.EVO_MUTATIONS_CATALOG = {
    {
        id = "evo_mut_blood_metabolism",
        slotType = "ACTIVE_UPGRADE",
        triggerType = "PASSIVE",
        modifierName = "modifier_evo_mut_blood_metabolism",
        iconAbility = "bloodseeker_bloodrage"
    },
    {
        id = "evo_mut_glass_predator",
        slotType = "ACTIVE_UPGRADE",
        triggerType = "PASSIVE",
        modifierName = "modifier_evo_mut_glass_predator",
        iconAbility = "phantom_assassin_coup_de_grace"
    },
    {
        id = "evo_mut_colossus",
        slotType = "PASSIVE_SLOT_1",
        triggerType = "PASSIVE",
        modifierName = "modifier_evo_mut_colossus",
        iconAbility = "tiny_grow"
    },
    {
        id = "evo_mut_feral_grip",
        slotType = "PASSIVE_SLOT_1",
        triggerType = "PASSIVE",
        modifierName = "modifier_evo_mut_feral_grip",
        iconAbility = "ursa_fury_swipes"
    },
    {
        id = "evo_mut_mystic_pulse",
        slotType = "ACTIVE_UPGRADE",
        triggerType = "PASSIVE",
        modifierName = "modifier_evo_mut_mystic_pulse",
        iconAbility = "antimage_mana_break"
    },
    {
        id = "evo_mut_chitin_crit",
        slotType = "ACTIVE_UPGRADE",
        triggerType = "PASSIVE",
        modifierName = "modifier_evo_mut_chitin_crit",
        iconAbility = "nyx_assassin_spiked_carapace"
    },
    {
        id = "evo_mut_blade_resonance",
        slotType = "PASSIVE_SLOT_1",
        triggerType = "PASSIVE",
        modifierName = "modifier_evo_mut_blade_resonance",
        iconAbility = "void_spirit_astral_step"
    },
    {
        id = "evo_mut_double_helix",
        slotType = "PASSIVE_SLOT_2",
        triggerType = "PASSIVE",
        modifierName = "modifier_evo_mut_double_helix",
        iconAbility = "ogre_magi_multicast"
    },
    {
        id = "evo_mut_acid_trail",
        slotType = "PASSIVE_SLOT_1",
        triggerType = "INTERVAL",
        modifierName = "modifier_evo_mut_acid_trail",
        iconAbility = "alchemist_acid_spray"
    },
    {
        id = "evo_mut_kinetic_discharge",
        slotType = "ACTIVE_UPGRADE",
        triggerType = "INTERVAL",
        modifierName = "modifier_evo_mut_kinetic_discharge",
        iconAbility = "zuus_arc_lightning"
    },
    {
        id = "evo_mut_phase_shift",
        slotType = "PASSIVE_SLOT_2",
        triggerType = "ON_DAMAGE_TAKEN",
        modifierName = "modifier_evo_mut_phase_shift",
        iconAbility = "puck_phase_shift"
    },
    {
        id = "evo_mut_colossus_shield",
        slotType = "PASSIVE_SLOT_1",
        triggerType = "PASSIVE",
        modifierName = "modifier_evo_mut_colossus_shield",
        iconAbility = "abaddon_aphotic_shield"
    },
    {
        id = "evo_mut_adaptive_carapace",
        slotType = "PASSIVE_SLOT_2",
        triggerType = "ON_DAMAGE_TAKEN",
        modifierName = "modifier_evo_mut_adaptive_carapace",
        iconAbility = "morphling_morph_str"
    },
    {
        id = "evo_mut_chain_detonation",
        slotType = "ACTIVE_UPGRADE",
        triggerType = "ON_KILL",
        modifierName = "modifier_evo_mut_chain_detonation",
        iconAbility = "sandking_caustic_finale"
    },
    {
        id = "evo_mut_aftermath_burst",
        slotType = "PASSIVE_SLOT_2",
        triggerType = "PASSIVE",
        modifierName = "modifier_evo_mut_aftermath_burst",
        iconAbility = "techies_suicide"
    },
    {
        id = "evo_mut_apex_hunger",
        slotType = "PASSIVE_SLOT_1",
        triggerType = "ON_KILL",
        modifierName = "modifier_evo_mut_apex_hunger",
        iconAbility = "slark_essence_shift"
    },
    {
        id = "evo_mut_gold_rush",
        slotType = "PASSIVE_SLOT_2",
        triggerType = "INTERVAL",
        modifierName = "modifier_evo_mut_gold_rush",
        iconAbility = "alchemist_goblins_greed"
    },
    {
        id = "evo_mut_parasitic_hive",
        slotType = "ACTIVE_UPGRADE",
        triggerType = "ON_KILL",
        modifierName = "modifier_evo_mut_parasitic_hive",
        iconAbility = "broodmother_spawn_spiderlings"
    }
}
function ____exports.getMutationDefinition(self, mutationId)
    for ____, mutation in ipairs(____exports.EVO_MUTATIONS_CATALOG) do
        if mutation.id == mutationId then
            return mutation
        end
    end
    return nil
end
function ____exports.getMutationsForSlot(self, slotType)
    return __TS__ArrayFilter(
        ____exports.EVO_MUTATIONS_CATALOG,
        function(____, mutation) return mutation.slotType == slotType end
    )
end
return ____exports
