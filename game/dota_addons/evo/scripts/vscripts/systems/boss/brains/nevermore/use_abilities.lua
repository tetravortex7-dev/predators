local ____lualib = require("lualib_bundle")
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["6"] = 1,["7"] = 1,["8"] = 3,["9"] = 4,["10"] = 4,["11"] = 4,["12"] = 4,["13"] = 4,["14"] = 4,["15"] = 10,["16"] = 3,["17"] = 13,["18"] = 14,["19"] = 14,["20"] = 14,["21"] = 14,["22"] = 14,["23"] = 14,["24"] = 14,["25"] = 21,["26"] = 13,["27"] = 24,["28"] = 24,["29"] = 24,["31"] = 25,["32"] = 26,["33"] = 27,["34"] = 28,["35"] = 29,["36"] = 29,["38"] = 30,["39"] = 31,["40"] = 32,["41"] = 24,["42"] = 35,["43"] = 36,["44"] = 41,["46"] = 42,["47"] = 42,["49"] = 43,["50"] = 44,["51"] = 45,["56"] = 48,["57"] = 35,["58"] = 51,["59"] = 52,["60"] = 55,["61"] = 56,["63"] = 51,["64"] = 60,["65"] = 66,["66"] = 67,["67"] = 68,["68"] = 69,["69"] = 71,["70"] = 72,["71"] = 74,["72"] = 75,["73"] = 76,["74"] = 77,["75"] = 78,["76"] = 79,["78"] = 81,["80"] = 84,["81"] = 86,["82"] = 94,["84"] = 97,["85"] = 98,["86"] = 98,["87"] = 99,["88"] = 99,["89"] = 99,["90"] = 99,["91"] = 98,["92"] = 98,["93"] = 101,["94"] = 104,["95"] = 105,["96"] = 106,["99"] = 110,["100"] = 111,["101"] = 112,["102"] = 113,["104"] = 115,["105"] = 116,["106"] = 116,["107"] = 116,["108"] = 116,["109"] = 116,["110"] = 116,["111"] = 122,["113"] = 125,["114"] = 60,["115"] = 128,["116"] = 133,["117"] = 133,["118"] = 133,["119"] = 133,["120"] = 134,["121"] = 134,["123"] = 135,["124"] = 135,["126"] = 137,["127"] = 138,["128"] = 138,["129"] = 138,["130"] = 138,["131"] = 138,["132"] = 139,["133"] = 140,["134"] = 140,["136"] = 142,["137"] = 143,["138"] = 144,["140"] = 146,["141"] = 128});
local ____exports = {}
local ____boss_types = require("systems.boss.boss_types")
local distance2D = ____boss_types.distance2D
local function castNoTarget(self, unit, ability)
    ExecuteOrderFromTable({
        UnitIndex = unit:entindex(),
        OrderType = 8,
        AbilityIndex = ability:entindex(),
        Queue = false
    })
    return true
end
local function castTarget(self, unit, ability, target)
    ExecuteOrderFromTable({
        UnitIndex = unit:entindex(),
        OrderType = 6,
        TargetIndex = target:entindex(),
        AbilityIndex = ability:entindex(),
        Queue = false
    })
    return true
end
local function isFacingTarget(self, unit, targetPos, minDot)
    if minDot == nil then
        minDot = 0.88
    end
    local origin = unit:GetAbsOrigin()
    local dx = targetPos.x - origin.x
    local dy = targetPos.y - origin.y
    local len = math.sqrt(dx * dx + dy * dy)
    if len < 1 then
        return true
    end
    local fwd = unit:GetForwardVector()
    local dot = (fwd.x * dx + fwd.y * dy) / len
    return dot >= minDot
end
local function pickRazeForDistance(self, unit, dist)
    local candidates = {{name = "nevermore_shadowraze1", min = 0, max = 335}, {name = "nevermore_shadowraze2", min = 270, max = 585}, {name = "nevermore_shadowraze3", min = 510, max = 835}}
    for ____, entry in ipairs(candidates) do
        do
            if dist < entry.min or dist > entry.max then
                goto __continue7
            end
            local ab = unit:FindAbilityByName(entry.name)
            if ab and not ab:IsNull() and ab:GetLevel() > 0 and ab:IsFullyCastable() then
                return ab
            end
        end
        ::__continue7::
    end
    return nil
end
local function tryPopBkbBeforeRequiem(self, unit)
    local bkb = unit:FindItemInInventory("item_evo_grand_cross") or unit:FindItemInInventory("item_black_king_bar")
    if bkb and not bkb:IsNull() and bkb:IsFullyCastable() then
        castNoTarget(nil, unit, bkb)
    end
end
function ____exports.useNevermoreCombatAbilities(self, unit, target, nearbyHeroes, inCourage)
    local origin = unit:GetAbsOrigin()
    local targetPos = target:GetAbsOrigin()
    local dist = distance2D(nil, origin, targetPos)
    local hpRatio = unit:GetHealthPercent() / 100
    local requiem = unit:FindAbilityByName("nevermore_requiem")
    local requiemReady = not not (requiem and not requiem:IsNull() and requiem:GetLevel() > 0 and requiem:IsFullyCastable())
    if requiemReady and target:HasModifier("modifier_eul_cyclone") then
        local mod = target:FindModifierByName("modifier_eul_cyclone")
        local remaining = mod and not mod:IsNull() and mod:GetRemainingTime() or 0
        if dist <= 200 and remaining > 0.25 and remaining <= 1.75 then
            tryPopBkbBeforeRequiem(nil, unit)
            return castNoTarget(nil, unit, requiem)
        end
        return false
    end
    local eul = unit:FindItemInInventory("item_cyclone")
    if requiemReady and eul and not eul:IsNull() and eul:IsFullyCastable() and dist <= 560 and not target:IsMagicImmune() and not target:IsInvulnerable() then
        return castTarget(nil, unit, eul, target)
    end
    if requiemReady then
        local closeCluster = #__TS__ArrayFilter(
            nearbyHeroes,
            function(____, h) return h and not h:IsNull() and IsValidEntity(h) and h:IsAlive() and distance2D(
                nil,
                origin,
                h:GetAbsOrigin()
            ) <= 420 end
        )
        local shouldCommit = closeCluster >= 2 or dist <= 260 and (inCourage or hpRatio <= 0.72 or target:GetHealthPercent() >= 40)
        if shouldCommit then
            tryPopBkbBeforeRequiem(nil, unit)
            return castNoTarget(nil, unit, requiem)
        end
    end
    local raze = pickRazeForDistance(nil, unit, dist)
    if raze and not target:IsMagicImmune() and not target:IsInvulnerable() then
        if isFacingTarget(nil, unit, targetPos) then
            return castNoTarget(nil, unit, raze)
        end
        unit:FaceTowards(targetPos)
        ExecuteOrderFromTable({
            UnitIndex = unit:entindex(),
            OrderType = 4,
            TargetIndex = target:entindex(),
            Queue = false
        })
        return true
    end
    return false
end
function ____exports.useNevermoreFarmAbilities(self, unit, targetCreep, nearbyCreeps)
    local maxMana = math.max(
        1,
        unit:GetMaxMana()
    )
    if unit:GetMana() / maxMana < 0.42 then
        return false
    end
    if #nearbyCreeps < 2 and targetCreep:GetMaxHealth() < 650 then
        return false
    end
    local targetPos = targetCreep:GetAbsOrigin()
    local dist = distance2D(
        nil,
        unit:GetAbsOrigin(),
        targetPos
    )
    local raze = pickRazeForDistance(nil, unit, dist)
    if not raze then
        return false
    end
    if not isFacingTarget(nil, unit, targetPos, 0.85) then
        unit:FaceTowards(targetPos)
        return false
    end
    return castNoTarget(nil, unit, raze)
end
return ____exports
