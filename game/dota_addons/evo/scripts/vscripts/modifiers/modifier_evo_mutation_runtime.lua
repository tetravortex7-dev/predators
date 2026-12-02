local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["8"] = 2,["9"] = 2,["10"] = 3,["11"] = 3,["12"] = 3,["13"] = 3,["14"] = 4,["15"] = 4,["16"] = 5,["17"] = 5,["18"] = 6,["19"] = 6,["20"] = 7,["21"] = 7,["22"] = 8,["23"] = 8,["24"] = 10,["25"] = 12,["26"] = 13,["27"] = 14,["28"] = 15,["29"] = 16,["30"] = 17,["31"] = 18,["32"] = 12,["33"] = 21,["34"] = 22,["35"] = 21,["36"] = 22,["37"] = 25,["38"] = 26,["39"] = 25,["40"] = 29,["41"] = 30,["42"] = 29,["43"] = 33,["44"] = 34,["45"] = 33,["46"] = 37,["47"] = 38,["48"] = 37,["49"] = 41,["50"] = 42,["51"] = 41,["52"] = 45,["53"] = 46,["54"] = 45,["55"] = 49,["56"] = 50,["57"] = 51,["59"] = 49,["60"] = 55,["61"] = 56,["62"] = 57,["64"] = 55,["65"] = 61,["66"] = 62,["67"] = 62,["68"] = 62,["69"] = 62,["70"] = 62,["71"] = 62,["72"] = 62,["73"] = 61,["74"] = 71,["75"] = 72,["76"] = 72,["77"] = 71,["78"] = 75,["79"] = 76,["80"] = 76,["81"] = 75,["82"] = 79,["83"] = 80,["84"] = 80,["85"] = 79,["86"] = 83,["87"] = 84,["88"] = 84,["89"] = 83,["90"] = 87,["91"] = 88,["92"] = 88,["93"] = 87,["94"] = 22,["95"] = 21,["96"] = 22,["98"] = 22});
local ____exports = {}
local ____mutations_catalog = require("data.mutations_catalog")
local getMutationDefinition = ____mutations_catalog.getMutationDefinition
local ____dota_ts_adapter = require("lib.dota_ts_adapter")
local BaseModifier = ____dota_ts_adapter.BaseModifier
local dotaModifierFunction = ____dota_ts_adapter.dotaModifierFunction
local registerModifier = ____dota_ts_adapter.registerModifier
local ____mutation_group1_body = require("modifiers.mutations.mutation_group1_body")
local linkGroup1MutationModifiers = ____mutation_group1_body.linkGroup1MutationModifiers
local ____mutation_group2_rhythm = require("modifiers.mutations.mutation_group2_rhythm")
local linkGroup2MutationModifiers = ____mutation_group2_rhythm.linkGroup2MutationModifiers
local ____mutation_group3_movement = require("modifiers.mutations.mutation_group3_movement")
local linkGroup3MutationModifiers = ____mutation_group3_movement.linkGroup3MutationModifiers
local ____mutation_group4_triggers = require("modifiers.mutations.mutation_group4_triggers")
local linkGroup4MutationModifiers = ____mutation_group4_triggers.linkGroup4MutationModifiers
local ____mutation_group5_macro = require("modifiers.mutations.mutation_group5_macro")
local linkGroup5MutationModifiers = ____mutation_group5_macro.linkGroup5MutationModifiers
local MUTATION_RUNTIME_SCRIPT = "modifiers/modifier_evo_mutation_runtime"
function ____exports.linkMutationModifiers(self)
    LinkLuaModifier("modifier_evo_mutation_runtime", MUTATION_RUNTIME_SCRIPT, 0)
    linkGroup1MutationModifiers(nil)
    linkGroup2MutationModifiers(nil)
    linkGroup3MutationModifiers(nil)
    linkGroup4MutationModifiers(nil)
    linkGroup5MutationModifiers(nil)
end
____exports.modifier_evo_mutation_runtime = __TS__Class()
local modifier_evo_mutation_runtime = ____exports.modifier_evo_mutation_runtime
modifier_evo_mutation_runtime.name = "modifier_evo_mutation_runtime"
__TS__ClassExtends(modifier_evo_mutation_runtime, BaseModifier)
function modifier_evo_mutation_runtime.prototype.IsHidden(self)
    return false
end
function modifier_evo_mutation_runtime.prototype.IsDebuff(self)
    return false
end
function modifier_evo_mutation_runtime.prototype.IsPurgable(self)
    return false
end
function modifier_evo_mutation_runtime.prototype.RemoveOnDeath(self)
    return false
end
function modifier_evo_mutation_runtime.prototype.GetAttributes(self)
    return 1
end
function modifier_evo_mutation_runtime.prototype.GetTexture(self)
    return "alchemist_chemical_rage"
end
function modifier_evo_mutation_runtime.prototype.OnCreated(self, params)
    if params and params.mutation_id then
        self.mutationDef = getMutationDefinition(nil, params.mutation_id)
    end
end
function modifier_evo_mutation_runtime.prototype.OnRefresh(self, params)
    if params and params.mutation_id then
        self.mutationDef = getMutationDefinition(nil, params.mutation_id)
    end
end
function modifier_evo_mutation_runtime.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_PREATTACK_BONUS_DAMAGE"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MOVESPEED_BONUS_CONSTANT"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_HEALTH_BONUS")
    }
end
function modifier_evo_mutation_runtime.prototype.GetModifierPreAttack_BonusDamage(self)
    local ____opt_4 = self.mutationDef
    return ____opt_4 and ____opt_4.bonusDamage or 0
end
function modifier_evo_mutation_runtime.prototype.GetModifierPhysicalArmorBonus(self)
    local ____opt_6 = self.mutationDef
    return ____opt_6 and ____opt_6.bonusArmor or 0
end
function modifier_evo_mutation_runtime.prototype.GetModifierMoveSpeedBonus_Constant(self)
    local ____opt_8 = self.mutationDef
    return ____opt_8 and ____opt_8.bonusMoveSpeed or 0
end
function modifier_evo_mutation_runtime.prototype.GetModifierAttackSpeedBonus_Constant(self)
    local ____opt_10 = self.mutationDef
    return ____opt_10 and ____opt_10.bonusAttackSpeed or 0
end
function modifier_evo_mutation_runtime.prototype.GetModifierHealthBonus(self)
    local ____opt_12 = self.mutationDef
    return ____opt_12 and ____opt_12.bonusHealth or 0
end
modifier_evo_mutation_runtime = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_mutation_runtime")},
    modifier_evo_mutation_runtime
)
____exports.modifier_evo_mutation_runtime = modifier_evo_mutation_runtime
return ____exports
