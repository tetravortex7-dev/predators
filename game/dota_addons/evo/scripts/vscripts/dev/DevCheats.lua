local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local __TS__StringTrim = ____lualib.__TS__StringTrim
local __TS__StringStartsWith = ____lualib.__TS__StringStartsWith
local __TS__StringSplit = ____lualib.__TS__StringSplit
local __TS__ArrayFilter = ____lualib.__TS__ArrayFilter
local __TS__ArraySlice = ____lualib.__TS__ArraySlice
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["11"] = 3,["12"] = 3,["13"] = 4,["14"] = 4,["15"] = 6,["16"] = 6,["17"] = 6,["18"] = 10,["19"] = 10,["20"] = 11,["21"] = 7,["22"] = 9,["23"] = 14,["24"] = 15,["27"] = 18,["28"] = 18,["29"] = 18,["30"] = 18,["31"] = 18,["32"] = 14,["33"] = 21,["34"] = 22,["37"] = 26,["38"] = 27,["39"] = 28,["42"] = 32,["43"] = 33,["46"] = 37,["47"] = 38,["50"] = 42,["51"] = 43,["52"] = 44,["55"] = 48,["56"] = 48,["57"] = 48,["58"] = 48,["59"] = 49,["60"] = 50,["62"] = 52,["63"] = 53,["66"] = 54,["67"] = 55,["68"] = 56,["72"] = 59,["75"] = 60,["76"] = 60,["77"] = 60,["78"] = 60,["82"] = 63,["85"] = 64,["86"] = 64,["87"] = 64,["88"] = 64,["89"] = 65,["90"] = 65,["91"] = 65,["92"] = 65,["93"] = 65,["94"] = 66,["95"] = 67,["99"] = 70,["102"] = 71,["106"] = 74,["109"] = 75,["110"] = 76,["111"] = 76,["112"] = 76,["114"] = 76,["115"] = 76,["116"] = 76,["118"] = 76,["120"] = 76,["122"] = 76,["123"] = 77,["124"] = 78,["125"] = 79,["126"] = 80,["130"] = 83,["133"] = 90,["134"] = 91,["140"] = 95,["145"] = 21,["146"] = 101,["147"] = 102,["148"] = 103,["149"] = 104,["150"] = 105,["151"] = 105,["152"] = 105,["153"] = 105,["154"] = 105,["155"] = 104,["156"] = 138,["159"] = 142,["160"] = 143,["161"] = 144,["162"] = 145,["163"] = 146,["164"] = 147,["168"] = 152,["169"] = 153,["170"] = 154,["171"] = 155,["172"] = 156,["173"] = 156,["174"] = 156,["176"] = 156,["178"] = 156,["179"] = 157,["180"] = 157,["181"] = 157,["182"] = 157,["183"] = 157,["184"] = 157,["185"] = 157,["186"] = 158,["189"] = 162,["190"] = 163,["191"] = 164,["192"] = 165,["195"] = 169,["196"] = 170,["197"] = 170,["198"] = 170,["199"] = 170,["200"] = 171,["201"] = 172,["202"] = 173,["206"] = 178,["207"] = 179,["208"] = 180,["209"] = 181,["210"] = 182,["211"] = 183,["213"] = 101,["214"] = 187,["215"] = 188,["216"] = 188,["217"] = 188,["218"] = 188,["220"] = 189,["221"] = 189,["222"] = 190,["225"] = 191,["226"] = 189,["229"] = 193,["230"] = 187,["231"] = 196,["232"] = 197,["233"] = 196});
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
    local isPlusLevel = text == "+" or __TS__StringStartsWith(text, "+") and tonumber(__TS__StringTrim(string.sub(text, 2))) ~= nil
    if not isPlusLevel and not __TS__StringStartsWith(text, "-evo_") then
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
    local command = string.lower(parts[1])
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
        ____cond13 = ____cond13 or (____switch13 == "-evo_evo" or ____switch13 == "-evo_morph" or ____switch13 == "-evo_duel" or ____switch13 == "-evo_boss" or ____switch13 == "-evo_score" or ____switch13 == "-evo_tp" or ____switch13 == "-evo_mut")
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
