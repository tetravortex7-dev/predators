local ____lualib = require("lualib_bundle")
local __TS__SparseArrayNew = ____lualib.__TS__SparseArrayNew
local __TS__SparseArrayPush = ____lualib.__TS__SparseArrayPush
local __TS__SparseArraySpread = ____lualib.__TS__SparseArraySpread
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["9"] = 2,["10"] = 2,["11"] = 3,["12"] = 3,["13"] = 4,["14"] = 4,["15"] = 5,["16"] = 5,["17"] = 6,["18"] = 6,["19"] = 7,["20"] = 7,["21"] = 8,["22"] = 8,["23"] = 9,["24"] = 9,["25"] = 10,["26"] = 10,["27"] = 11,["28"] = 11,["29"] = 13,["30"] = 16,["33"] = 17,["37"] = 18,["41"] = 19,["45"] = 20,["49"] = 21,["53"] = 22,["57"] = 23,["61"] = 24,["65"] = 25,["67"] = 15,["68"] = 28,["69"] = 29,["70"] = 30,["71"] = 31,["74"] = 34,["75"] = 28,["76"] = 37,["77"] = 38,["78"] = 38,["79"] = 38,["80"] = 38,["81"] = 37});
local ____exports = {}
local ____starter = require("data.branches.starter")
local EVO_STARTER_BODIES = ____starter.EVO_STARTER_BODIES
local ____bristle = require("data.branches.bristle")
local EVO_BRANCH_BRISTLE_BODIES = ____bristle.EVO_BRANCH_BRISTLE_BODIES
local ____morph = require("data.branches.morph")
local EVO_BRANCH_MORPH_BODIES = ____morph.EVO_BRANCH_MORPH_BODIES
local ____nyx = require("data.branches.nyx")
local EVO_BRANCH_NYX_BODIES = ____nyx.EVO_BRANCH_NYX_BODIES
local ____nyx_2 = require("data.branches.nyx_2")
local EVO_BRANCH_NYX_BODIES_2 = ____nyx_2.EVO_BRANCH_NYX_BODIES_2
local ____slardar = require("data.branches.slardar")
local EVO_BRANCH_SLARDAR_BODIES = ____slardar.EVO_BRANCH_SLARDAR_BODIES
local ____slardar_2 = require("data.branches.slardar_2")
local EVO_BRANCH_SLARDAR_BODIES_2 = ____slardar_2.EVO_BRANCH_SLARDAR_BODIES_2
local ____slark = require("data.branches.slark")
local EVO_BRANCH_SLARK_BODIES = ____slark.EVO_BRANCH_SLARK_BODIES
local ____spectre = require("data.branches.spectre")
local EVO_BRANCH_SPECTRE_BODIES = ____spectre.EVO_BRANCH_SPECTRE_BODIES
local ____venomancer = require("data.branches.venomancer")
local EVO_BRANCH_VENOMANCER_BODIES = ____venomancer.EVO_BRANCH_VENOMANCER_BODIES
____exports.EVO_DEFAULT_START_BODY_ID = "evo_body_t1_amoeba"
local ____array_0 = __TS__SparseArrayNew(unpack(EVO_STARTER_BODIES))
__TS__SparseArrayPush(
    ____array_0,
    unpack(EVO_BRANCH_BRISTLE_BODIES)
)
__TS__SparseArrayPush(
    ____array_0,
    unpack(EVO_BRANCH_MORPH_BODIES)
)
__TS__SparseArrayPush(
    ____array_0,
    unpack(EVO_BRANCH_NYX_BODIES)
)
__TS__SparseArrayPush(
    ____array_0,
    unpack(EVO_BRANCH_NYX_BODIES_2)
)
__TS__SparseArrayPush(
    ____array_0,
    unpack(EVO_BRANCH_SLARDAR_BODIES)
)
__TS__SparseArrayPush(
    ____array_0,
    unpack(EVO_BRANCH_SLARDAR_BODIES_2)
)
__TS__SparseArrayPush(
    ____array_0,
    unpack(EVO_BRANCH_SLARK_BODIES)
)
__TS__SparseArrayPush(
    ____array_0,
    unpack(EVO_BRANCH_SPECTRE_BODIES)
)
__TS__SparseArrayPush(
    ____array_0,
    unpack(EVO_BRANCH_VENOMANCER_BODIES)
)
____exports.EVO_BODIES_CATALOG = {__TS__SparseArraySpread(____array_0)}
function ____exports.getBodyDefinition(self, bodyId)
    for ____, body in ipairs(____exports.EVO_BODIES_CATALOG) do
        if body.id == bodyId then
            return body
        end
    end
    return nil
end
function ____exports.getBodiesForTier(self, tierIndex)
    return __TS__ArrayFilter(
        ____exports.EVO_BODIES_CATALOG,
        function(____, body) return body.tierIndex == tierIndex end
    )
end
return ____exports
