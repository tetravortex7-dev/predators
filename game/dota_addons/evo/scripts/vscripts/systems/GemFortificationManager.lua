local ____lualib = require("lualib_bundle")
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign
local __TS__Class = ____lualib.__TS__Class
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local Set = ____lualib.Set
local __TS__ArrayMap = ____lualib.__TS__ArrayMap
local __TS__ArrayIncludes = ____lualib.__TS__ArrayIncludes
local __TS__Iterator = ____lualib.__TS__Iterator
local __TS__ObjectKeys = ____lualib.__TS__ObjectKeys
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["14"] = 2,["15"] = 2,["16"] = 3,["17"] = 3,["18"] = 4,["19"] = 4,["20"] = 5,["21"] = 5,["22"] = 5,["23"] = 5,["24"] = 5,["25"] = 5,["26"] = 5,["27"] = 6,["28"] = 6,["29"] = 6,["30"] = 16,["31"] = 17,["32"] = 17,["35"] = 18,["36"] = 18,["37"] = 18,["38"] = 16,["39"] = 21,["40"] = 22,["41"] = 22,["42"] = 22,["43"] = 22,["44"] = 22,["45"] = 21,["46"] = 25,["47"] = 25,["48"] = 25,["49"] = 31,["50"] = 31,["51"] = 26,["52"] = 27,["53"] = 28,["54"] = 29,["55"] = 31,["56"] = 33,["57"] = 34,["58"] = 34,["59"] = 34,["60"] = 34,["61"] = 35,["64"] = 37,["65"] = 37,["66"] = 37,["67"] = 37,["68"] = 38,["69"] = 38,["70"] = 38,["71"] = 38,["72"] = 38,["73"] = 39,["74"] = 39,["75"] = 39,["76"] = 39,["77"] = 39,["78"] = 40,["79"] = 40,["80"] = 40,["81"] = 40,["82"] = 40,["83"] = 40,["84"] = 40,["85"] = 40,["86"] = 42,["87"] = 42,["88"] = 42,["89"] = 42,["90"] = 43,["91"] = 43,["92"] = 43,["93"] = 43,["94"] = 44,["95"] = 44,["96"] = 44,["97"] = 44,["98"] = 46,["99"] = 46,["100"] = 46,["101"] = 47,["102"] = 48,["103"] = 46,["104"] = 46,["105"] = 46,["106"] = 33,["107"] = 52,["108"] = 53,["109"] = 53,["111"] = 54,["112"] = 55,["113"] = 55,["115"] = 56,["116"] = 52,["117"] = 59,["118"] = 60,["119"] = 61,["122"] = 62,["123"] = 63,["124"] = 63,["125"] = 63,["126"] = 63,["127"] = 64,["128"] = 64,["131"] = 66,["132"] = 59,["133"] = 69,["134"] = 70,["135"] = 71,["138"] = 74,["139"] = 75,["140"] = 76,["143"] = 79,["144"] = 80,["145"] = 81,["148"] = 84,["149"] = 85,["150"] = 86,["153"] = 89,["154"] = 89,["155"] = 89,["156"] = 89,["157"] = 89,["158"] = 89,["159"] = 89,["160"] = 89,["161"] = 90,["162"] = 69,["163"] = 93,["164"] = 94,["167"] = 95,["168"] = 96,["171"] = 97,["172"] = 98,["173"] = 99,["174"] = 99,["175"] = 99,["176"] = 99,["177"] = 100,["178"] = 101,["179"] = 102,["180"] = 102,["181"] = 102,["182"] = 102,["183"] = 102,["184"] = 102,["186"] = 102,["188"] = 102,["189"] = 105,["190"] = 108,["191"] = 108,["192"] = 108,["193"] = 108,["194"] = 108,["195"] = 108,["196"] = 110,["197"] = 111,["200"] = 114,["201"] = 115,["202"] = 116,["203"] = 93,["204"] = 119,["205"] = 120,["208"] = 121,["209"] = 122,["212"] = 123,["213"] = 124,["214"] = 119,["215"] = 127,["216"] = 128,["217"] = 129,["218"] = 129,["220"] = 130,["221"] = 131,["222"] = 131,["224"] = 133,["225"] = 134,["226"] = 134,["228"] = 136,["229"] = 136,["230"] = 136,["231"] = 136,["232"] = 137,["233"] = 137,["235"] = 138,["236"] = 138,["238"] = 139,["239"] = 139,["241"] = 140,["242"] = 140,["244"] = 142,["245"] = 143,["247"] = 144,["248"] = 144,["250"] = 145,["251"] = 146,["252"] = 146,["254"] = 147,["255"] = 148,["256"] = 149,["257"] = 150,["261"] = 144,["264"] = 153,["265"] = 153,["267"] = 155,["268"] = 156,["269"] = 156,["271"] = 158,["272"] = 159,["273"] = 159,["274"] = 159,["275"] = 159,["276"] = 160,["277"] = 160,["280"] = 162,["281"] = 162,["283"] = 164,["284"] = 165,["285"] = 165,["286"] = 165,["287"] = 165,["288"] = 165,["289"] = 168,["290"] = 168,["291"] = 168,["292"] = 165,["293"] = 165,["294"] = 165,["295"] = 165,["296"] = 171,["297"] = 172,["298"] = 127,["299"] = 175,["300"] = 179,["301"] = 180,["302"] = 182,["304"] = 183,["305"] = 184,["306"] = 184,["308"] = 185,["309"] = 185,["311"] = 187,["312"] = 188,["313"] = 189,["314"] = 190,["315"] = 192,["316"] = 193,["317"] = 194,["318"] = 195,["319"] = 196,["321"] = 198,["322"] = 198,["323"] = 198,["324"] = 198,["325"] = 198,["326"] = 198,["327"] = 198,["328"] = 199,["329"] = 199,["330"] = 199,["331"] = 199,["332"] = 199,["333"] = 199,["334"] = 200,["335"] = 200,["338"] = 202,["339"] = 203,["342"] = 206,["343"] = 207,["345"] = 209,["346"] = 209,["348"] = 211,["349"] = 212,["350"] = 213,["351"] = 214,["352"] = 214,["353"] = 214,["354"] = 214,["355"] = 214,["356"] = 214,["359"] = 216,["360"] = 216,["365"] = 218,["366"] = 175,["367"] = 221,["368"] = 228,["370"] = 229,["371"] = 230,["372"] = 230,["374"] = 231,["375"] = 231,["377"] = 232,["381"] = 234,["382"] = 221,["383"] = 237,["384"] = 238,["385"] = 239,["388"] = 240,["389"] = 241,["390"] = 243,["391"] = 243,["392"] = 243,["393"] = 244,["394"] = 245,["395"] = 245,["397"] = 247,["398"] = 248,["399"] = 249,["401"] = 250,["402"] = 250,["404"] = 251,["405"] = 252,["406"] = 252,["408"] = 253,["409"] = 254,["410"] = 255,["411"] = 256,["412"] = 257,["416"] = 250,["419"] = 261,["420"] = 262,["421"] = 263,["422"] = 263,["423"] = 263,["424"] = 264,["425"] = 265,["426"] = 265,["427"] = 265,["428"] = 265,["429"] = 265,["433"] = 270,["434"] = 271,["435"] = 272,["436"] = 273,["437"] = 274,["438"] = 275,["439"] = 276,["440"] = 276,["441"] = 276,["442"] = 276,["443"] = 276,["444"] = 276,["445"] = 276,["446"] = 276,["447"] = 276,["448"] = 276,["450"] = 278,["451"] = 279,["452"] = 280,["453"] = 243,["454"] = 243,["455"] = 243,["456"] = 237,["457"] = 284,["458"] = 285,["461"] = 286,["462"] = 287,["465"] = 288,["466"] = 289,["469"] = 291,["470"] = 292,["471"] = 293,["474"] = 294,["475"] = 295,["478"] = 297,["479"] = 298,["480"] = 299,["481"] = 300,["482"] = 301,["483"] = 301,["484"] = 301,["485"] = 301,["486"] = 302,["487"] = 303,["488"] = 304,["489"] = 304,["490"] = 304,["491"] = 304,["492"] = 305,["493"] = 305,["496"] = 307,["497"] = 308,["498"] = 309,["501"] = 312,["502"] = 313,["503"] = 313,["505"] = 314,["507"] = 316,["508"] = 317,["509"] = 318,["510"] = 318,["513"] = 320,["514"] = 320,["516"] = 321,["517"] = 322,["518"] = 323,["519"] = 324,["520"] = 325,["522"] = 327,["523"] = 328,["526"] = 331,["527"] = 331,["529"] = 332,["530"] = 332,["531"] = 332,["532"] = 332,["533"] = 332,["534"] = 332,["536"] = 332,["538"] = 332,["539"] = 333,["540"] = 334,["541"] = 335,["545"] = 339,["546"] = 339,["547"] = 340,["548"] = 340,["550"] = 339,["553"] = 343,["554"] = 344,["555"] = 345,["556"] = 346,["557"] = 284,["558"] = 349,["559"] = 350,["560"] = 351,["561"] = 351,["562"] = 351,["564"] = 351,["566"] = 351,["567"] = 352,["568"] = 353,["571"] = 354,["572"] = 356,["574"] = 357,["575"] = 357,["576"] = 358,["577"] = 359,["578"] = 360,["581"] = 357,["584"] = 364,["585"] = 365,["586"] = 366,["587"] = 367,["588"] = 368,["589"] = 368,["594"] = 372,["595"] = 373,["596"] = 374,["597"] = 375,["598"] = 375,["599"] = 375,["600"] = 375,["601"] = 375,["602"] = 375,["603"] = 375,["604"] = 375,["605"] = 375,["606"] = 375,["607"] = 375,["609"] = 349,["610"] = 379,["611"] = 380,["612"] = 381,["615"] = 382,["616"] = 383,["617"] = 383,["619"] = 379,["620"] = 386,["621"] = 387,["622"] = 388,["625"] = 389,["626"] = 390,["627"] = 391,["628"] = 386,["629"] = 394,["631"] = 395,["632"] = 395,["634"] = 396,["635"] = 397,["636"] = 398,["637"] = 398,["639"] = 399,["640"] = 400,["641"] = 400,["645"] = 395,["648"] = 394,["649"] = 404,["650"] = 405,["652"] = 406,["653"] = 406,["655"] = 407,["656"] = 408,["657"] = 408,["659"] = 409,["660"] = 410,["661"] = 410,["663"] = 411,["664"] = 411,["665"] = 411,["666"] = 411,["667"] = 411,["668"] = 411,["669"] = 411,["672"] = 406,["675"] = 413,["676"] = 404,["677"] = 416,["678"] = 417,["679"] = 418,["680"] = 419,["682"] = 420,["683"] = 420,["685"] = 421,["686"] = 422,["687"] = 422,["689"] = 423,["690"] = 424,["691"] = 424,["693"] = 425,["694"] = 426,["697"] = 420,["701"] = 429,["702"] = 429,["703"] = 429,["704"] = 429,["705"] = 416,["706"] = 432,["707"] = 433,["708"] = 434,["709"] = 435,["710"] = 436,["711"] = 436,["713"] = 437,["716"] = 439,["718"] = 432,["719"] = 443,["720"] = 444,["722"] = 445,["723"] = 445,["724"] = 446,["725"] = 447,["726"] = 447,["728"] = 445,["731"] = 449,["732"] = 443,["733"] = 452,["734"] = 453,["735"] = 454,["736"] = 454,["737"] = 454,["738"] = 455,["739"] = 457,["740"] = 458,["741"] = 459,["742"] = 460,["744"] = 461,["745"] = 461,["746"] = 462,["747"] = 463,["748"] = 463,["749"] = 463,["750"] = 463,["751"] = 463,["752"] = 463,["753"] = 463,["754"] = 461,["757"] = 465,["758"] = 465,["759"] = 465,["760"] = 465,["761"] = 465,["764"] = 469,["765"] = 470,["766"] = 471,["767"] = 471,["768"] = 471,["769"] = 471,["770"] = 472,["771"] = 473,["772"] = 474,["774"] = 475,["775"] = 475,["777"] = 476,["778"] = 477,["779"] = 477,["781"] = 478,["782"] = 478,["783"] = 478,["784"] = 478,["785"] = 478,["786"] = 479,["789"] = 475,["793"] = 482,["794"] = 483,["795"] = 483,["796"] = 483,["797"] = 483,["798"] = 483,["801"] = 486,["803"] = 489,["804"] = 489,["805"] = 489,["806"] = 489,["807"] = 489,["808"] = 452});
local ____exports = {}
local ____game_constants = require("data.game_constants")
local EVO_CONSTANTS = ____game_constants.EVO_CONSTANTS
local ____OrderFilterManager = require("systems.OrderFilterManager")
local isShardBlockedForHero = ____OrderFilterManager.isShardBlockedForHero
local ____item_recipe_graph = require("data.item_recipe_graph")
local ITEM_RECIPES = ____item_recipe_graph.ITEM_RECIPES
local ____evo_boss_relics = require("items.boss.evo_boss_relics")
local GEM_CONFIG_BY_NAME = ____evo_boss_relics.GEM_CONFIG_BY_NAME
local applyFortificationToTarget = ____evo_boss_relics.applyFortificationToTarget
local getFortifiableCandidates = ____evo_boss_relics.getFortifiableCandidates
local isFortifiableCandidate = ____evo_boss_relics.isFortifiableCandidate
local lockFortifiedItem = ____evo_boss_relics.lockFortifiedItem
local registerGemSocketOpener = ____evo_boss_relics.registerGemSocketOpener
local ____item_helpers = require("items.item_helpers")
local EvoItemStateStore = ____item_helpers.EvoItemStateStore
local isValidUnit = ____item_helpers.isValidUnit
local function asValidItem(self, ent)
    if not ent or ent:IsNull() or not IsValidEntity(ent) then
        return nil
    end
    local ____this_1
    ____this_1 = ent
    local ____opt_0 = ____this_1.IsItem
    return ____opt_0 and ____opt_0(____this_1) and ent or nil
end
local function cloneRecord(self, record)
    return {
        gemItemName = record.gemItemName,
        gemDisplayName = record.gemDisplayName,
        bonuses = __TS__ObjectAssign({}, record.bonuses)
    }
end
____exports.GemFortificationManager = __TS__Class()
local GemFortificationManager = ____exports.GemFortificationManager
GemFortificationManager.name = "GemFortificationManager"
function GemFortificationManager.prototype.____constructor(self, eventBus)
    self.eventBus = eventBus
    self.snapshots = __TS__New(Map)
    self.pendingSockets = __TS__New(Map)
    self.pendingConflicts = __TS__New(Map)
    self.lastFortifiedSignatures = __TS__New(Map)
end
function GemFortificationManager.prototype.init(self)
    GameRules:GetGameModeEntity():SetItemAddedToInventoryFilter(
        function(____, event) return self:onItemAddedToInventory(event) end,
        self
    )
    if not EVO_CONSTANTS.ENABLE_GEM_FORTIFICATION then
        return
    end
    registerGemSocketOpener(
        nil,
        function(____, caster, gemItem, config) return self:openSocketPicker(caster, gemItem, config) end
    )
    ListenToGameEvent(
        "dota_item_combined",
        function(event) return self:onItemCombined(event) end,
        nil
    )
    ListenToGameEvent(
        "npc_spawned",
        function(event) return self:onNpcSpawned(event) end,
        nil
    )
    self.eventBus:on(
        "body_morphed",
        function(____, ____bindingPattern0)
            local playerId
            playerId = ____bindingPattern0.playerId
            return self:syncHeroState(playerId)
        end
    )
    CustomGameEventManager:RegisterListener(
        "evo_gem_confirm_socket",
        function(_, event) return self:onConfirmSocket(event) end
    )
    CustomGameEventManager:RegisterListener(
        "evo_gem_resolve_conflict",
        function(_, event) return self:onResolveConflict(event) end
    )
    CustomGameEventManager:RegisterListener(
        "evo_gem_cancel_modal",
        function(_, event) return self:onCancelModal(event) end
    )
    GameRules:GetGameModeEntity():SetContextThink(
        "EvoGemFortificationSync",
        function()
            self:onSnapshotTick()
            return 0.5
        end,
        0.5
    )
end
function GemFortificationManager.prototype.getValidHero(self, playerId)
    if not PlayerResource:IsValidPlayerID(playerId) then
        return nil
    end
    local hero = PlayerResource:GetSelectedHeroEntity(playerId)
    if not isValidUnit(nil, hero) or not hero:IsRealHero() or hero:IsIllusion() or not hero:HasInventory() then
        return nil
    end
    return hero
end
function GemFortificationManager.prototype.clearPendingSocket(self, playerId, endCooldown)
    local pending = self.pendingSockets:get(playerId)
    if not pending then
        return
    end
    if endCooldown then
        local gemItem = asValidItem(
            nil,
            EntIndexToHScript(pending.gemEntIndex)
        )
        if gemItem then
            gemItem:EndCooldown()
        end
    end
    self.pendingSockets:delete(playerId)
end
function GemFortificationManager.prototype.openSocketPicker(self, caster, gemItem, config)
    if not isValidUnit(nil, caster) or not caster:IsRealHero() or caster:IsIllusion() or not caster:HasInventory() then
        gemItem:EndCooldown()
        return
    end
    local playerId = caster:GetPlayerOwnerID()
    if not PlayerResource:IsValidPlayerID(playerId) then
        gemItem:EndCooldown()
        return
    end
    if self.pendingConflicts:has(playerId) then
        gemItem:EndCooldown()
        GameRules:SendCustomMessage("[Evo] Resolve the active gem merge conflict first.", 0, 0)
        return
    end
    if #getFortifiableCandidates(nil, caster, gemItem) == 0 then
        gemItem:EndCooldown()
        GameRules:SendCustomMessage("[Evo] No eligible unfortified permanent item found in main inventory slots.", 0, 0)
        return
    end
    self.pendingSockets:set(
        playerId,
        {
            gemEntIndex = gemItem:entindex(),
            gemName = gemItem:GetAbilityName(),
            gemDisplayName = config.displayName
        }
    )
    self:pushNetTable(playerId)
end
function GemFortificationManager.prototype.onConfirmSocket(self, payload)
    if GameRules:State_Get() < 8 then
        return
    end
    local playerId = payload.PlayerID
    if not PlayerResource:IsValidPlayerID(playerId) or not self.pendingSockets:has(playerId) then
        return
    end
    local pending = self.pendingSockets:get(playerId)
    local hero = self:getValidHero(playerId)
    local validGem = asValidItem(
        nil,
        EntIndexToHScript(pending.gemEntIndex)
    )
    local config = GEM_CONFIG_BY_NAME[pending.gemName]
    local targetIndex = type(payload.target_entindex) == "number" and payload.target_entindex or -1
    local ____temp_2
    if targetIndex > 0 then
        ____temp_2 = asValidItem(
            nil,
            EntIndexToHScript(targetIndex)
        )
    else
        ____temp_2 = nil
    end
    local targetItem = ____temp_2
    if not hero or not hero:IsAlive() or not validGem or validGem:GetAbilityName() ~= pending.gemName or not self:isItemOnUnit(hero, validGem, 14) or not config or not targetItem or not self:isItemOnUnit(hero, targetItem, 5) or not isFortifiableCandidate(nil, targetItem, validGem) or not applyFortificationToTarget(
        nil,
        hero,
        validGem,
        targetItem,
        config
    ) then
        self:clearPendingSocket(playerId, true)
        self:pushNetTable(playerId)
        return
    end
    self.pendingSockets:delete(playerId)
    self:updateHeroSnapshot(playerId, hero)
    self:pushNetTable(playerId)
end
function GemFortificationManager.prototype.onCancelModal(self, payload)
    if GameRules:State_Get() < 8 then
        return
    end
    local playerId = payload.PlayerID
    if not PlayerResource:IsValidPlayerID(playerId) or not self.pendingSockets:has(playerId) then
        return
    end
    self:clearPendingSocket(playerId, true)
    self:pushNetTable(playerId)
end
function GemFortificationManager.prototype.onItemAddedToInventory(self, event)
    local parent = EntIndexToHScript(event.inventory_parent_entindex_const)
    if not isValidUnit(nil, parent) or not parent:IsRealHero() or parent:IsIllusion() or not parent:HasInventory() then
        return true
    end
    local playerId = parent:GetPlayerOwnerID()
    if not PlayerResource:IsValidPlayerID(playerId) then
        return true
    end
    self:updateHeroSnapshot(playerId, parent)
    if self.pendingConflicts:has(playerId) then
        return true
    end
    local addedItem = asValidItem(
        nil,
        EntIndexToHScript(event.item_entindex_const)
    )
    if not addedItem then
        return true
    end
    if isShardBlockedForHero(nil, parent, addedItem) then
        return false
    end
    if not EVO_CONSTANTS.ENABLE_GEM_FORTIFICATION then
        return true
    end
    if addedItem:IsCombineLocked() then
        return true
    end
    local unlockedPool = {}
    local seen = __TS__New(Set)
    do
        local slot = 0
        while slot <= 14 do
            do
                local item = parent:GetItemInSlot(slot)
                if not item or item:IsNull() or not IsValidEntity(item) or item:IsCombineLocked() then
                    goto __continue44
                end
                local idx = item:entindex()
                if not seen:has(idx) then
                    seen:add(idx)
                    unlockedPool[#unlockedPool + 1] = item
                end
            end
            ::__continue44::
            slot = slot + 1
        end
    end
    if not seen:has(addedItem:entindex()) then
        unlockedPool[#unlockedPool + 1] = addedItem
    end
    local match = self:findFortifiedCombineConflict(unlockedPool, addedItem)
    if not match then
        return true
    end
    for ____, fort in ipairs(match.fortifiedComponents) do
        local fortItem = asValidItem(
            nil,
            EntIndexToHScript(fort.entindex)
        )
        if fortItem then
            fortItem:SetCombineLocked(true)
        end
    end
    if EvoItemStateStore:getFortifiedRecord(addedItem) then
        addedItem:SetCombineLocked(true)
    end
    self.pendingSockets:delete(playerId)
    self.pendingConflicts:set(
        playerId,
        {
            kind = "pre_combine",
            resultItemName = match.recipe.result,
            componentEntIndices = __TS__ArrayMap(
                match.matchedItems,
                function(____, it) return it:entindex() end
            ),
            fortifiedComponents = match.fortifiedComponents
        }
    )
    self:pushNetTable(playerId)
    return true
end
function GemFortificationManager.prototype.findFortifiedCombineConflict(self, pool, addedItem)
    local addedName = addedItem:GetAbilityName()
    local addedIdx = addedItem:entindex()
    for ____, recipe in ipairs(ITEM_RECIPES) do
        do
            local needed = {unpack(recipe.components)}
            if recipe.recipeItem then
                needed[#needed + 1] = recipe.recipeItem
            end
            if not __TS__ArrayIncludes(needed, addedName) then
                goto __continue55
            end
            local usedIndices = __TS__New(Set)
            local matchedItems = {}
            local usedAdded = false
            local complete = true
            for ____, reqName in ipairs(needed) do
                local picked
                if not usedAdded and addedName == reqName then
                    picked = addedItem
                    usedAdded = true
                else
                    picked = self:pickRecipeCandidate(
                        pool,
                        usedIndices,
                        reqName,
                        addedIdx,
                        true
                    ) or self:pickRecipeCandidate(
                        pool,
                        usedIndices,
                        reqName,
                        -1,
                        false
                    )
                    if picked and picked:entindex() == addedIdx then
                        usedAdded = true
                    end
                end
                if not picked then
                    complete = false
                    break
                end
                usedIndices:add(picked:entindex())
                matchedItems[#matchedItems + 1] = picked
            end
            if not complete or not usedAdded then
                goto __continue55
            end
            local fortifiedComponents = {}
            for ____, item in ipairs(matchedItems) do
                local record = EvoItemStateStore:getFortifiedRecord(item)
                if record then
                    fortifiedComponents[#fortifiedComponents + 1] = {
                        entindex = item:entindex(),
                        itemName = item:GetAbilityName(),
                        record = cloneRecord(nil, record)
                    }
                end
            end
            if #fortifiedComponents >= 2 then
                return {recipe = recipe, matchedItems = matchedItems, fortifiedComponents = fortifiedComponents}
            end
        end
        ::__continue55::
    end
    return nil
end
function GemFortificationManager.prototype.pickRecipeCandidate(self, pool, usedIndices, reqName, excludeIdx, preferFortified)
    for ____, candidate in ipairs(pool) do
        do
            local cIdx = candidate:entindex()
            if usedIndices:has(cIdx) or cIdx == excludeIdx or candidate:GetAbilityName() ~= reqName then
                goto __continue71
            end
            if preferFortified and not EvoItemStateStore:getFortifiedRecord(candidate) then
                goto __continue71
            end
            return candidate
        end
        ::__continue71::
    end
    return nil
end
function GemFortificationManager.prototype.onItemCombined(self, event)
    local playerId = event.PlayerID
    if not PlayerResource:IsValidPlayerID(playerId) then
        return
    end
    local prevSnapshot = self.snapshots:get(playerId)
    local resultName = event.itemname
    GameRules:GetGameModeEntity():SetContextThink(
        DoUniqueString("EvoGemCombine_" .. tostring(playerId)),
        function()
            local hero = self:getValidHero(playerId)
            if not hero then
                return nil
            end
            local currentIndices = __TS__New(Set)
            local newestResult
            local highestIndex = -1
            do
                local slot = 0
                while slot <= 14 do
                    do
                        local item = hero:GetItemInSlot(slot)
                        if not item or item:IsNull() or not IsValidEntity(item) then
                            goto __continue79
                        end
                        local idx = item:entindex()
                        currentIndices:add(idx)
                        if item:GetAbilityName() == resultName and not EvoItemStateStore:isItemFortified(item) and idx > highestIndex then
                            highestIndex = idx
                            newestResult = item
                        end
                    end
                    ::__continue79::
                    slot = slot + 1
                end
            end
            local lostFortified = {}
            if prevSnapshot then
                for ____, ____value in __TS__Iterator(prevSnapshot:entries()) do
                    local entIdx = ____value[1]
                    local entry = ____value[2]
                    if not currentIndices:has(entIdx) then
                        lostFortified[#lostFortified + 1] = {
                            entindex = entIdx,
                            itemName = entry.itemName,
                            record = cloneRecord(nil, entry.record)
                        }
                    end
                end
            end
            if #lostFortified == 1 and newestResult then
                EvoItemStateStore:transferFortification(lostFortified[1].entindex, newestResult)
                lockFortifiedItem(nil, newestResult)
                self:syncFortifiedModifier(hero)
            elseif #lostFortified >= 2 and newestResult and not self.pendingConflicts:has(playerId) then
                self.pendingSockets:delete(playerId)
                self.pendingConflicts:set(
                    playerId,
                    {
                        kind = "post_combine",
                        resultItemName = resultName,
                        resultEntIndex = newestResult:entindex(),
                        fortifiedComponents = lostFortified,
                        componentEntIndices = {}
                    }
                )
            end
            self:updateHeroSnapshot(playerId, hero)
            self:pushNetTable(playerId)
            return nil
        end,
        0
    )
end
function GemFortificationManager.prototype.onResolveConflict(self, payload)
    if GameRules:State_Get() < 8 then
        return
    end
    local playerId = payload.PlayerID
    if not PlayerResource:IsValidPlayerID(playerId) then
        return
    end
    local chosenIndex = payload.chosen_index
    if chosenIndex ~= 0 and chosenIndex ~= 1 then
        return
    end
    local conflict = self.pendingConflicts:get(playerId)
    local hero = self:getValidHero(playerId)
    if not conflict or not hero or not hero:IsAlive() then
        return
    end
    local chosen = conflict.fortifiedComponents[chosenIndex + 1]
    if not chosen then
        return
    end
    if conflict.kind == "pre_combine" then
        local resolvedItems = {}
        local preferredSlot = -1
        for ____, compIdx in ipairs(conflict.componentEntIndices) do
            local item = asValidItem(
                nil,
                EntIndexToHScript(compIdx)
            )
            if not item or not self:isItemOnUnit(hero, item, 14) then
                for ____, fort in ipairs(conflict.fortifiedComponents) do
                    local fItem = asValidItem(
                        nil,
                        EntIndexToHScript(fort.entindex)
                    )
                    if fItem then
                        fItem:SetCombineLocked(false)
                    end
                end
                self.pendingConflicts:delete(playerId)
                self:updateHeroSnapshot(playerId, hero)
                self:pushNetTable(playerId)
                return
            end
            local slot = item:GetItemSlot()
            if preferredSlot == -1 or slot >= 0 and slot <= 5 and preferredSlot > 5 then
                preferredSlot = slot
            end
            resolvedItems[#resolvedItems + 1] = item
        end
        for ____, item in ipairs(resolvedItems) do
            hero:RemoveItem(item)
            if not item:IsNull() and IsValidEntity(item) then
                UTIL_Remove(item)
            end
        end
        for ____, fort in ipairs(conflict.fortifiedComponents) do
            EvoItemStateStore:clearFortification(fort.entindex)
        end
        local resultItem = hero:AddItemByName(conflict.resultItemName)
        if resultItem and not resultItem:IsNull() and IsValidEntity(resultItem) then
            local currentSlot = resultItem:GetItemSlot()
            if preferredSlot >= 0 and preferredSlot <= 14 and currentSlot >= 0 and currentSlot ~= preferredSlot then
                hero:SwapItems(currentSlot, preferredSlot)
            end
            EvoItemStateStore:fortifyItem(resultItem, chosen.record.bonuses, chosen.record.gemItemName, chosen.record.gemDisplayName)
            lockFortifiedItem(nil, resultItem)
        end
    else
        for ____, fort in ipairs(conflict.fortifiedComponents) do
            EvoItemStateStore:clearFortification(fort.entindex)
        end
        local ____temp_3
        if conflict.resultEntIndex ~= nil then
            ____temp_3 = asValidItem(
                nil,
                EntIndexToHScript(conflict.resultEntIndex)
            )
        else
            ____temp_3 = nil
        end
        local resItem = ____temp_3
        if resItem and self:isItemOnUnit(hero, resItem, 14) then
            EvoItemStateStore:fortifyItem(resItem, chosen.record.bonuses, chosen.record.gemItemName, chosen.record.gemDisplayName)
            lockFortifiedItem(nil, resItem)
        end
    end
    do
        local i = 0
        while i < #conflict.fortifiedComponents do
            if i ~= chosenIndex then
                self:ejectGemToHeroOrGround(hero, conflict.fortifiedComponents[i + 1].record.gemItemName)
            end
            i = i + 1
        end
    end
    self.pendingConflicts:delete(playerId)
    self:syncFortifiedModifier(hero)
    self:updateHeroSnapshot(playerId, hero)
    self:pushNetTable(playerId)
end
function GemFortificationManager.prototype.ejectGemToHeroOrGround(self, hero, gemItemName)
    local playerId = hero:GetPlayerOwnerID()
    local ____PlayerResource_IsValidPlayerID_result_4
    if PlayerResource:IsValidPlayerID(playerId) then
        ____PlayerResource_IsValidPlayerID_result_4 = PlayerResource:GetPlayer(playerId)
    else
        ____PlayerResource_IsValidPlayerID_result_4 = nil
    end
    local ownerPlayer = ____PlayerResource_IsValidPlayerID_result_4
    local gem = CreateItem(gemItemName, ownerPlayer, hero)
    if not gem or gem:IsNull() or not IsValidEntity(gem) then
        return
    end
    gem:SetPurchaseTime(0)
    local targetSlot
    do
        local slot = 6
        while slot <= 14 do
            local existing = hero:GetItemInSlot(slot)
            if not existing or existing:IsNull() or not IsValidEntity(existing) then
                targetSlot = slot
                break
            end
            slot = slot + 1
        end
    end
    if targetSlot ~= nil then
        hero:AddItem(gem)
        if not gem:IsNull() and IsValidEntity(gem) and gem:GetParent() == hero then
            local currentSlot = gem:GetItemSlot()
            if currentSlot >= 0 and currentSlot ~= targetSlot then
                hero:SwapItems(currentSlot, targetSlot)
            end
            return
        end
    end
    if not gem:IsNull() and IsValidEntity(gem) then
        local origin = hero:GetAbsOrigin()
        CreateItemOnPositionSync(origin, gem)
        gem:LaunchLoot(
            false,
            180,
            0.45,
            Vector(
                origin.x + RandomFloat(-80, 80),
                origin.y + RandomFloat(-80, 80),
                origin.z
            ),
            nil
        )
    end
end
function GemFortificationManager.prototype.onNpcSpawned(self, event)
    local unit = EntIndexToHScript(event.entindex)
    if not isValidUnit(nil, unit) or not unit:IsRealHero() or unit:IsIllusion() then
        return
    end
    local playerId = unit:GetPlayerOwnerID()
    if PlayerResource:IsValidPlayerID(playerId) then
        self:syncHeroState(playerId)
    end
end
function GemFortificationManager.prototype.syncHeroState(self, playerId)
    local hero = self:getValidHero(playerId)
    if not hero then
        return
    end
    self:syncFortifiedModifier(hero)
    self:updateHeroSnapshot(playerId, hero)
    self:pushNetTable(playerId)
end
function GemFortificationManager.prototype.onSnapshotTick(self)
    do
        local i = 0
        while i < DOTA_MAX_TEAM_PLAYERS do
            do
                local playerId = i
                local hero = self:getValidHero(playerId)
                if not hero then
                    goto __continue129
                end
                self:updateHeroSnapshot(playerId, hero)
                if self:collectFortifiedSlots(hero).sig ~= self.lastFortifiedSignatures:get(playerId) then
                    self:pushNetTable(playerId)
                end
            end
            ::__continue129::
            i = i + 1
        end
    end
end
function GemFortificationManager.prototype.updateHeroSnapshot(self, playerId, hero)
    local nextSnap = __TS__New(Map)
    do
        local slot = 0
        while slot <= 14 do
            do
                local item = hero:GetItemInSlot(slot)
                if not item or item:IsNull() or not IsValidEntity(item) then
                    goto __continue133
                end
                local record = EvoItemStateStore:getFortifiedRecord(item)
                if not record then
                    goto __continue133
                end
                nextSnap:set(
                    item:entindex(),
                    {
                        itemName = item:GetAbilityName(),
                        record = cloneRecord(nil, record)
                    }
                )
            end
            ::__continue133::
            slot = slot + 1
        end
    end
    self.snapshots:set(playerId, nextSnap)
end
function GemFortificationManager.prototype.collectFortifiedSlots(self, hero)
    local slots = {}
    local sigParts = {}
    if hero then
        do
            local slot = 0
            while slot <= 5 do
                do
                    local item = hero:GetItemInSlot(slot)
                    if not item or item:IsNull() or not IsValidEntity(item) then
                        goto __continue138
                    end
                    local record = EvoItemStateStore:getFortifiedRecord(item)
                    if not record then
                        goto __continue138
                    end
                    slots[tostring(slot)] = {gem_item = record.gemItemName, gem_name = record.gemDisplayName}
                    sigParts[#sigParts + 1] = (((tostring(slot) .. ":") .. tostring(item:entindex())) .. ":") .. record.gemItemName
                end
                ::__continue138::
                slot = slot + 1
            end
        end
    end
    return {
        slots = slots,
        sig = table.concat(sigParts, "|")
    }
end
function GemFortificationManager.prototype.syncFortifiedModifier(self, hero)
    local bonuses = EvoItemStateStore:getFortifiedBonuses(hero)
    if #__TS__ObjectKeys(bonuses) > 0 then
        local existing = hero:FindModifierByName("modifier_evo_fortified_bonus")
        if existing and not existing:IsNull() then
            existing:ForceRefresh()
        else
            hero:AddNewModifier(hero, nil, "modifier_evo_fortified_bonus", {})
        end
    else
        hero:RemoveModifierByName("modifier_evo_fortified_bonus")
    end
end
function GemFortificationManager.prototype.isItemOnUnit(self, unit, targetItem, maxSlot)
    local targetIdx = targetItem:entindex()
    do
        local slot = 0
        while slot <= maxSlot do
            local item = unit:GetItemInSlot(slot)
            if item and not item:IsNull() and IsValidEntity(item) and item:entindex() == targetIdx then
                return true
            end
            slot = slot + 1
        end
    end
    return false
end
function GemFortificationManager.prototype.pushNetTable(self, playerId)
    local hero = self:getValidHero(playerId)
    local ____temp_5 = self:collectFortifiedSlots(hero)
    local fortifiedSlots = ____temp_5.slots
    local sig = ____temp_5.sig
    self.lastFortifiedSignatures:set(playerId, sig)
    local conflict = self.pendingConflicts:get(playerId)
    if conflict then
        local options = {}
        local count = math.min(2, #conflict.fortifiedComponents)
        do
            local i = 0
            while i < count do
                local comp = conflict.fortifiedComponents[i + 1]
                options[tostring(i)] = {
                    entindex = comp.entindex,
                    item_name = comp.itemName,
                    gem_item = comp.record.gemItemName,
                    gem_name = comp.record.gemDisplayName,
                    bonuses = __TS__ObjectAssign({}, comp.record.bonuses)
                }
                i = i + 1
            end
        end
        CustomNetTables:SetTableValue(
            "gem_ui",
            tostring(playerId),
            {mode = "conflict", conflict_data = {result_item = conflict.resultItemName, options = options}, fortified_slots = fortifiedSlots}
        )
        return
    end
    local socket = self.pendingSockets:get(playerId)
    if socket and hero then
        local validGem = asValidItem(
            nil,
            EntIndexToHScript(socket.gemEntIndex)
        )
        local candidatesMap = {}
        local idx = 0
        if validGem then
            do
                local slot = 0
                while slot <= 5 do
                    do
                        local item = hero:GetItemInSlot(slot)
                        if not isFortifiableCandidate(nil, item, validGem) then
                            goto __continue154
                        end
                        candidatesMap[tostring(idx)] = {
                            entindex = item:entindex(),
                            item_name = item:GetAbilityName(),
                            slot = slot
                        }
                        idx = idx + 1
                    end
                    ::__continue154::
                    slot = slot + 1
                end
            end
        end
        if idx > 0 then
            CustomNetTables:SetTableValue(
                "gem_ui",
                tostring(playerId),
                {mode = "socket", socket_data = {gem_item = socket.gemName, gem_name = socket.gemDisplayName, candidates = candidatesMap}, fortified_slots = fortifiedSlots}
            )
            return
        end
        self.pendingSockets:delete(playerId)
    end
    CustomNetTables:SetTableValue(
        "gem_ui",
        tostring(playerId),
        {mode = "none", fortified_slots = fortifiedSlots}
    )
end
return ____exports
