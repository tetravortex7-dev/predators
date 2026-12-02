local ____lualib = require("lualib_bundle")
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["7"] = 2,["8"] = 2,["9"] = 4,["10"] = 8,["11"] = 9,["12"] = 8});
local ____exports = {}
local ____ai = require("systems.boss.brains.chaos_knight.ai")
local CHAOS_KNIGHT_BOSS_BRAIN = ____ai.CHAOS_KNIGHT_BOSS_BRAIN
local BRAIN_REGISTRY = __TS__New(Map, {{CHAOS_KNIGHT_BOSS_BRAIN.bossId, CHAOS_KNIGHT_BOSS_BRAIN}})
function ____exports.getBossBrain(self, bossId)
    return BRAIN_REGISTRY:get(bossId)
end
return ____exports
