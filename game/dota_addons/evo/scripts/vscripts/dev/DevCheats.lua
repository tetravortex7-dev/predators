local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local __TS__StringTrim = ____lualib.__TS__StringTrim
local __TS__StringStartsWith = ____lualib.__TS__StringStartsWith
local __TS__StringSplit = ____lualib.__TS__StringSplit
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter
local __TS__ArraySlice = ____lualib.__TS__ArraySlice
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["11"] = 3,["12"] = 3,["13"] = 4,["14"] = 4,["15"] = 6,["16"] = 6,["17"] = 6,["18"] = 10,["19"] = 10,["20"] = 11,["21"] = 7,["22"] = 9,["23"] = 14,["24"] = 15,["27"] = 18,["28"] = 18,["29"] = 18,["30"] = 18,["31"] = 18,["32"] = 14,["33"] = 21,["34"] = 22,["37"] = 26,["38"] = 27,["39"] = 28,["40"] = 29,["41"] = 30,["44"] = 34,["45"] = 35,["48"] = 39,["49"] = 40,["52"] = 44,["53"] = 45,["54"] = 46,["57"] = 50,["58"] = 50,["59"] = 50,["60"] = 50,["61"] = 51,["62"] = 52,["63"] = 53,["65"] = 55,["66"] = 56,["69"] = 57,["70"] = 58,["71"] = 59,["75"] = 62,["78"] = 63,["79"] = 63,["80"] = 63,["81"] = 63,["85"] = 66,["88"] = 67,["89"] = 67,["90"] = 67,["91"] = 67,["92"] = 68,["93"] = 68,["94"] = 68,["95"] = 68,["96"] = 68,["97"] = 69,["98"] = 70,["102"] = 73,["105"] = 74,["109"] = 77,["112"] = 78,["113"] = 79,["114"] = 79,["115"] = 79,["117"] = 79,["118"] = 79,["119"] = 79,["121"] = 79,["123"] = 79,["125"] = 79,["126"] = 80,["127"] = 81,["128"] = 82,["129"] = 83,["133"] = 86,["136"] = 94,["137"] = 95,["143"] = 99,["148"] = 21,["149"] = 105,["150"] = 106,["151"] = 107,["152"] = 108,["153"] = 109,["154"] = 109,["155"] = 109,["156"] = 109,["157"] = 109,["158"] = 108,["159"] = 142,["162"] = 146,["163"] = 147,["164"] = 148,["165"] = 149,["166"] = 150,["167"] = 151,["171"] = 156,["172"] = 157,["173"] = 158,["174"] = 159,["175"] = 160,["176"] = 160,["177"] = 160,["179"] = 160,["181"] = 160,["182"] = 161,["183"] = 161,["184"] = 161,["185"] = 161,["186"] = 161,["187"] = 161,["188"] = 161,["189"] = 162,["192"] = 166,["193"] = 167,["194"] = 168,["195"] = 169,["198"] = 173,["199"] = 174,["200"] = 174,["201"] = 174,["202"] = 174,["203"] = 175,["204"] = 176,["205"] = 177,["209"] = 182,["210"] = 183,["211"] = 184,["212"] = 185,["213"] = 186,["214"] = 187,["216"] = 105,["217"] = 191,["218"] = 192,["219"] = 192,["220"] = 192,["221"] = 192,["223"] = 193,["224"] = 193,["225"] = 194,["228"] = 195,["229"] = 193,["232"] = 197,["233"] = 191,["234"] = 200,["235"] = 201,["236"] = 200});
local ____exports = {}
local ____game_constants = require("data.game_constants")
local EVO_CONSTANTS = ____game_constants.EVO_CONSTANTS
local ____HeroAppearance = require("lib.HeroAppearance")
local HeroAppearance = ____HeroAppearance.HeroAppearance
____exports.DevCheats = __TS__Class()
local DevCheats = ____exports.DevCheats
DevCheats.name = "DevCheats"
function DevCheats.prototype.____constructor(self, eventBus, levelingManager)
    self.eventBus = eventBus
    self.levelingManager = levelingManager
    self.devFowDisabled = false
end
function DevCheats.prototype.init(self)
    if not IsInToolsMode() then
        return
    end
    ListenToGameEvent(
        "player_chat",
        function(event) return self:onPlayerChat(event) end,
        nil
    )
end
function DevCheats.prototype.onPlayerChat(self, event)
    if not IsInToolsMode() then
        return
    end
    local text = __TS__StringTrim(event.text or "")
    local lowerText = string.lower(text)
    local isEvoTest = lowerText == "evo_test" or __TS__StringStartsWith(lowerText, "evo_test ")
    local isPlusLevel = text == "+" or __TS__StringStartsWith(text, "+") and tonumber(__TS__StringTrim(string.sub(text, 2))) ~= nil
    if not isPlusLevel and not isEvoTest and not __TS__StringStartsWith(text, "-evo_") then
        return
    end
    local playerId = event.playerid
    if not PlayerResource:IsValidPlayerID(playerId) then
        return
    end
    local hero = PlayerResource:GetSelectedHeroEntity(playerId)
    if not hero or hero:IsNull() or not IsValidEntity(hero) then
        return
    end
    if isPlusLevel then
        local count = text == "+" and 1 or (tonumber(__TS__StringTrim(string.sub(text, 2))) or 1)
        self:levelUpHero(hero, count)
        return
    end
    local parts = __TS__ArrayFilter(
        __TS__StringSplit(text, " "),
        function(____, token) return #token > 0 end
    )
    local rawCommand = string.lower(parts[1])
    local command = rawCommand == "evo_test" and "-evo_test" or rawCommand
    local args = __TS__ArraySlice(parts, 1)
    repeat
        local ____switch13 = command
        local ____cond13 = ____switch13 == "-evo_gold"
        if ____cond13 then
            do
                local amount = tonumber(args[1]) or 1000
                hero:ModifyGold(amount, true, 8)
                self:say(("[Dev] +" .. tostring(amount)) .. " gold")
                break
            end
        end
        ____cond13 = ____cond13 or ____switch13 == "-evo_lvl"
        if ____cond13 then
            do
                self:levelUpHero(
                    hero,
                    tonumber(args[1]) or 1
                )
                break
            end
        end
        ____cond13 = ____cond13 or ____switch13 == "-evo_fortify"
        if ____cond13 then
            do
                local count = math.max(
                    1,
                    tonumber(args[1]) or 1
                )
                self.levelingManager:grantFortificationCharge(
                    playerId,
                    count,
                    hero:GetLevel()
                )
                local total = self.levelingManager:getFortificationCharges(playerId)
                self:say(((("[Dev] +" .. tostring(count)) .. " fortification charge(s) (total: ") .. tostring(total)) .. ")")
                break
            end
        end
        ____cond13 = ____cond13 or ____switch13 == "-evo_look"
        if ____cond13 then
            do
                self:handleLookCommand(playerId, hero, args)
                break
            end
        end
        ____cond13 = ____cond13 or ____switch13 == "-evo_fow"
        if ____cond13 then
            do
                local mode = string.lower(args[1] or "")
                local ____temp_1
                if mode == "off" then
                    ____temp_1 = true
                else
                    local ____temp_0
                    if mode == "on" then
                        ____temp_0 = false
                    else
                        ____temp_0 = not self.devFowDisabled
                    end
                    ____temp_1 = ____temp_0
                end
                self.devFowDisabled = ____temp_1
                local gm = GameRules:GetGameModeEntity()
                gm:SetFogOfWarDisabled(self.devFowDisabled)
                gm:SetUnseenFogOfWarEnabled(not self.devFowDisabled)
                self:say("[Dev] FOW " .. (self.devFowDisabled and "DISABLED" or "ENABLED"))
                break
            end
        end
        ____cond13 = ____cond13 or (____switch13 == "-evo_evo" or ____switch13 == "-evo_morph" or ____switch13 == "-evo_duel" or ____switch13 == "-evo_boss" or ____switch13 == "-evo_score" or ____switch13 == "-evo_tp" or ____switch13 == "-evo_mut" or ____switch13 == "-evo_test")
        if ____cond13 then
            do
                self.eventBus:emit("dev_command", {playerId = playerId, command = command, args = args})
                self:say((("[Dev] Dispatched " .. command) .. " ") .. table.concat(args, " "))
                break
            end
        end
        do
            do
                self:say("[Dev] Unknown command: " .. command)
                break
            end
        end
    until true
end
function DevCheats.prototype.handleLookCommand(self, playerId, hero, args)
    local sub = string.lower(args[1] or "morph")
    if sub == "morph" then
        HeroAppearance:replaceHeroPreservingState(playerId, "npc_dota_hero_morphling", {appearance = {
            scale = 1.35,
            color = {90, 240, 200},
            hideBaseWearables = true,
            displayName = "APEX MORPHLING",
            wearables = {{model = "models/items/morphling/crown_of_tears/mesh/crown_of_tears_model.vmdl", particles = {"particles/econ/items/morphling/morphling_crown_of_tears/morphling_crown_ambient.vpcf"}}, {model = "models/items/morphling/ethereal_blade/ethereal_blade.vmdl", particles = {"particles/econ/items/morphling/morphling_ethereal/morphling_ethereal_ambient.vpcf"}}, {model = "models/items/morphling/abyss_overlord_shoulder/abyss_overlord_shoulder.vmdl", particles = {"particles/econ/items/morphling/morph_abyss_overlord/morph_abyss_shoulder_ambient.vpcf"}}, {model = "models/items/morphling/abyss_overlord_back/abyss_overlord_back.vmdl", particles = {"particles/econ/items/morphling/morph_abyss_overlord/morph_abyss_back_ambient.vpcf"}}}
        }})
        self:say("[Dev] Switched to native Morphling + Apex appearance preset.")
        return
    end
    if sub == "hero" then
        local rawName = string.lower(args[2] or "morphling")
        local heroClass = __TS__StringStartsWith(rawName, "npc_dota_hero_") and rawName or "npc_dota_hero_" .. rawName
        local replaced = HeroAppearance:replaceHeroPreservingState(playerId, heroClass)
        if replaced then
            self:say("[Dev] Replaced hero with " .. heroClass)
        end
        return
    end
    if sub == "color" then
        local r = tonumber(args[2]) or 255
        local g = tonumber(args[3]) or 255
        local b = tonumber(args[4]) or 255
        local ____temp_2
        if args[5] ~= nil then
            ____temp_2 = tonumber(args[5])
        else
            ____temp_2 = nil
        end
        local a = ____temp_2
        HeroAppearance:setColor(
            hero,
            r,
            g,
            b,
            a
        )
        self:say(((((("[Dev] Hero color set to (" .. tostring(r)) .. ", ") .. tostring(g)) .. ", ") .. tostring(b)) .. ")")
        return
    end
    if sub == "scale" then
        local scale = tonumber(args[2]) or 1
        HeroAppearance:setScale(hero, scale)
        self:say("[Dev] Hero scale set to " .. tostring(scale))
        return
    end
    if sub == "name" then
        local displayName = __TS__StringTrim(table.concat(
            __TS__ArraySlice(args, 1),
            " "
        ))
        if #displayName > 0 then
            HeroAppearance:setDisplayName(hero, displayName)
            self:say("[Dev] Hero display name set to " .. displayName)
        end
        return
    end
    if sub == "reset" then
        HeroAppearance:clearCustomWearables(hero)
        HeroAppearance:restoreBaseWearables(hero)
        HeroAppearance:resetColor(hero)
        HeroAppearance:setScale(hero, 1)
        self:say("[Dev] Hero appearance reset.")
    end
end
function DevCheats.prototype.levelUpHero(self, hero, rawLevels)
    local levels = math.max(
        1,
        math.min(EVO_CONSTANTS.MAX_HERO_LEVEL, rawLevels)
    )
    do
        local i = 0
        while i < levels do
            if hero:GetLevel() >= EVO_CONSTANTS.MAX_HERO_LEVEL then
                break
            end
            hero:HeroLevelUp(true)
            i = i + 1
        end
    end
    self:say("[Dev] Hero level is now " .. tostring(hero:GetLevel()))
end
function DevCheats.prototype.say(self, message)
    GameRules:SendCustomMessage(message, 0, 0)
end
return ____exports
