local ____lualib = require("lualib_bundle")
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["7"] = 2,["8"] = 2,["9"] = 3,["10"] = 3,["11"] = 5,["12"] = 10,["13"] = 11,["14"] = 10});
local ____exports = {}
local ____ai = require("systems.boss.brains.chaos_knight.ai")
local CHAOS_KNIGHT_BOSS_BRAIN = ____ai.CHAOS_KNIGHT_BOSS_BRAIN
local ____ai = require("systems.boss.brains.nevermore.ai")
local NEVERMORE_BOSS_BRAIN = ____ai.NEVERMORE_BOSS_BRAIN
local BRAIN_REGISTRY = __TS__New(Map, {{CHAOS_KNIGHT_BOSS_BRAIN.bossId, CHAOS_KNIGHT_BOSS_BRAIN}, {NEVERMORE_BOSS_BRAIN.bossId, NEVERMORE_BOSS_BRAIN}})
function ____exports.getBossBrain(self, bossId)
    return BRAIN_REGISTRY:get(bossId)
end
return ____exports
