local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local __TS__ArrayIndexOf = ____lualib.__TS__ArrayIndexOf
local __TS__ArraySplice = ____lualib.__TS__ArraySplice
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["10"] = 94,["11"] = 94,["12"] = 94,["14"] = 95,["15"] = 94,["16"] = 97,["17"] = 98,["18"] = 99,["19"] = 100,["20"] = 101,["22"] = 103,["23"] = 105,["24"] = 97,["25"] = 108,["26"] = 109,["27"] = 109,["28"] = 110,["29"] = 111,["30"] = 109,["31"] = 113,["32"] = 108,["33"] = 116,["34"] = 117,["35"] = 118,["38"] = 120,["39"] = 121,["40"] = 122,["42"] = 116,["43"] = 126,["44"] = 127,["45"] = 128,["48"] = 130,["49"] = 131,["50"] = 132,["52"] = 126,["53"] = 136,["54"] = 137,["55"] = 136});
local ____exports = {}
____exports.EventBus = __TS__Class()
local EventBus = ____exports.EventBus
EventBus.name = "EventBus"
function EventBus.prototype.____constructor(self)
    self.listeners = __TS__New(Map)
end
function EventBus.prototype.on(self, event, handler)
    local list = self.listeners:get(event)
    if not list then
        list = {}
        self.listeners:set(event, list)
    end
    list[#list + 1] = handler
    return function() return self:off(event, handler) end
end
function EventBus.prototype.once(self, event, handler)
    local wrapper
    wrapper = function(____, payload)
        self:off(event, wrapper)
        handler(nil, payload)
    end
    return self:on(event, wrapper)
end
function EventBus.prototype.off(self, event, handler)
    local list = self.listeners:get(event)
    if not list then
        return
    end
    local index = __TS__ArrayIndexOf(list, handler)
    if index ~= -1 then
        __TS__ArraySplice(list, index, 1)
    end
end
function EventBus.prototype.emit(self, event, payload)
    local list = self.listeners:get(event)
    if not list or #list == 0 then
        return
    end
    local snapshot = {unpack(list)}
    for ____, handler in ipairs(snapshot) do
        handler(nil, payload)
    end
end
function EventBus.prototype.clear(self)
    self.listeners:clear()
end
return ____exports
