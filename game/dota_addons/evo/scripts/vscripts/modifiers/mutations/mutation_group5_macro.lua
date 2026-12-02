local ____lualib = require("lualib_bundle")
local Map = ____lualib.Map
local __TS__New = ____lualib.__TS__New
local __TS__Class = ____lualib.__TS__Class
local __TS__ClassExtends = ____lualib.__TS__ClassExtends
local __TS__DecorateLegacy = ____lualib.__TS__DecorateLegacy
local __TS__SourceMapTraceBack = ____lualib.__TS__SourceMapTraceBack
__TS__SourceMapTraceBack(debug.getinfo(1).short_src, {["10"] = 1,["11"] = 1,["12"] = 1,["13"] = 1,["14"] = 3,["15"] = 5,["16"] = 7,["17"] = 14,["18"] = 15,["19"] = 16,["21"] = 14,["22"] = 20,["23"] = 20,["24"] = 20,["25"] = 21,["26"] = 22,["27"] = 21,["28"] = 25,["29"] = 26,["30"] = 25,["31"] = 29,["32"] = 30,["33"] = 29,["34"] = 33,["35"] = 34,["36"] = 33,["37"] = 37,["38"] = 38,["39"] = 37,["40"] = 42,["41"] = 43,["42"] = 42,["43"] = 43,["44"] = 44,["45"] = 45,["46"] = 44,["47"] = 48,["48"] = 49,["51"] = 50,["52"] = 51,["55"] = 52,["56"] = 53,["57"] = 54,["58"] = 55,["60"] = 48,["61"] = 59,["62"] = 60,["63"] = 60,["64"] = 60,["65"] = 60,["66"] = 60,["67"] = 60,["68"] = 60,["69"] = 59,["70"] = 69,["71"] = 70,["72"] = 69,["73"] = 73,["74"] = 74,["75"] = 73,["76"] = 77,["77"] = 78,["78"] = 77,["79"] = 81,["80"] = 82,["81"] = 82,["82"] = 82,["83"] = 82,["84"] = 81,["85"] = 85,["86"] = 86,["89"] = 87,["90"] = 88,["93"] = 89,["94"] = 91,["95"] = 92,["96"] = 93,["97"] = 94,["98"] = 95,["102"] = 100,["105"] = 101,["106"] = 102,["109"] = 103,["112"] = 105,["113"] = 106,["114"] = 107,["115"] = 108,["117"] = 110,["118"] = 111,["120"] = 85,["121"] = 43,["122"] = 42,["123"] = 43,["125"] = 43,["126"] = 116,["127"] = 117,["128"] = 116,["129"] = 117,["130"] = 118,["131"] = 119,["132"] = 118,["133"] = 122,["134"] = 123,["137"] = 124,["138"] = 125,["139"] = 122,["140"] = 128,["141"] = 129,["144"] = 130,["145"] = 128,["146"] = 133,["147"] = 134,["150"] = 135,["151"] = 133,["152"] = 138,["153"] = 139,["154"] = 140,["157"] = 141,["158"] = 142,["161"] = 143,["162"] = 144,["163"] = 144,["164"] = 144,["165"] = 144,["166"] = 145,["167"] = 146,["169"] = 138,["170"] = 150,["171"] = 151,["172"] = 150,["173"] = 154,["174"] = 155,["175"] = 154,["176"] = 117,["177"] = 116,["178"] = 117,["180"] = 117,["181"] = 159,["182"] = 160,["183"] = 159,["184"] = 160,["185"] = 165,["186"] = 166,["187"] = 165,["188"] = 169,["189"] = 170,["190"] = 171,["191"] = 172,["192"] = 169,["193"] = 175,["194"] = 176,["195"] = 177,["196"] = 178,["197"] = 178,["199"] = 175,["200"] = 181,["201"] = 182,["202"] = 182,["203"] = 182,["204"] = 182,["205"] = 181,["206"] = 188,["207"] = 189,["210"] = 190,["211"] = 191,["214"] = 192,["215"] = 193,["218"] = 195,["219"] = 196,["220"] = 197,["221"] = 198,["222"] = 198,["223"] = 198,["224"] = 198,["226"] = 188,["227"] = 202,["228"] = 203,["231"] = 204,["232"] = 205,["235"] = 206,["238"] = 208,["239"] = 209,["242"] = 210,["245"] = 212,["246"] = 213,["249"] = 214,["250"] = 215,["251"] = 215,["252"] = 215,["253"] = 215,["254"] = 202,["255"] = 218,["256"] = 219,["257"] = 219,["259"] = 220,["260"] = 221,["261"] = 222,["262"] = 223,["263"] = 224,["266"] = 227,["267"] = 228,["270"] = 230,["271"] = 230,["272"] = 230,["273"] = 230,["274"] = 230,["275"] = 231,["276"] = 232,["277"] = 232,["278"] = 232,["279"] = 232,["280"] = 232,["281"] = 232,["282"] = 232,["283"] = 232,["284"] = 240,["287"] = 242,["288"] = 242,["289"] = 242,["290"] = 242,["291"] = 243,["292"] = 243,["293"] = 243,["294"] = 243,["295"] = 244,["296"] = 245,["297"] = 246,["298"] = 247,["299"] = 248,["300"] = 249,["301"] = 250,["302"] = 250,["303"] = 250,["304"] = 250,["305"] = 252,["306"] = 253,["307"] = 254,["308"] = 254,["309"] = 218,["310"] = 160,["311"] = 159,["312"] = 160,["314"] = 160,["315"] = 258,["316"] = 259,["317"] = 258,["318"] = 259,["319"] = 260,["320"] = 261,["321"] = 260,["322"] = 264,["323"] = 265,["324"] = 264,["325"] = 268,["326"] = 269,["329"] = 270,["330"] = 268,["331"] = 273,["332"] = 274,["335"] = 275,["336"] = 276,["339"] = 277,["342"] = 279,["343"] = 279,["344"] = 279,["345"] = 279,["346"] = 279,["347"] = 279,["348"] = 279,["349"] = 279,["350"] = 279,["351"] = 279,["352"] = 279,["353"] = 290,["354"] = 291,["356"] = 273,["357"] = 259,["358"] = 258,["359"] = 259,["361"] = 259});
local ____exports = {}
local ____dota_ts_adapter = require("lib.dota_ts_adapter")
local BaseModifier = ____dota_ts_adapter.BaseModifier
local dotaModifierFunction = ____dota_ts_adapter.dotaModifierFunction
local registerModifier = ____dota_ts_adapter.registerModifier
local GROUP5_SCRIPT = "modifiers/mutations/mutation_group5_macro"
local apexHungerStacksByPlayer = __TS__New(Map)
____exports.GROUP5_MUTATION_MODIFIERS = {"modifier_evo_mut_apex_hunger", "modifier_evo_mut_gold_rush", "modifier_evo_mut_parasitic_hive", "modifier_evo_mut_hive_minion"}
function ____exports.linkGroup5MutationModifiers(self)
    for ____, modName in ipairs(____exports.GROUP5_MUTATION_MODIFIERS) do
        LinkLuaModifier(modName, GROUP5_SCRIPT, 0)
    end
end
local BaseGroup5PermanentModifier = __TS__Class()
BaseGroup5PermanentModifier.name = "BaseGroup5PermanentModifier"
__TS__ClassExtends(BaseGroup5PermanentModifier, BaseModifier)
function BaseGroup5PermanentModifier.prototype.IsHidden(self)
    return false
end
function BaseGroup5PermanentModifier.prototype.IsDebuff(self)
    return false
end
function BaseGroup5PermanentModifier.prototype.IsPurgable(self)
    return false
end
function BaseGroup5PermanentModifier.prototype.RemoveOnDeath(self)
    return false
end
function BaseGroup5PermanentModifier.prototype.GetAttributes(self)
    return 1
end
____exports.modifier_evo_mut_apex_hunger = __TS__Class()
local modifier_evo_mut_apex_hunger = ____exports.modifier_evo_mut_apex_hunger
modifier_evo_mut_apex_hunger.name = "modifier_evo_mut_apex_hunger"
__TS__ClassExtends(modifier_evo_mut_apex_hunger, BaseGroup5PermanentModifier)
function modifier_evo_mut_apex_hunger.prototype.GetTexture(self)
    return "slark_essence_shift"
end
function modifier_evo_mut_apex_hunger.prototype.OnCreated(self)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not parent or parent:IsNull() then
        return
    end
    local pid = parent:GetPlayerOwnerID()
    if PlayerResource:IsValidPlayerID(pid) then
        local saved = apexHungerStacksByPlayer:get(pid) or 0
        self:SetStackCount(saved)
    end
end
function modifier_evo_mut_apex_hunger.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
        dotaModifierFunction(nil, "MODIFIER_PROPERTY_MODEL_SCALE"),
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_DEATH")
    }
end
function modifier_evo_mut_apex_hunger.prototype.GetModifierBonusStats_Strength(self)
    return self:GetStackCount() * 4
end
function modifier_evo_mut_apex_hunger.prototype.GetModifierBonusStats_Agility(self)
    return self:GetStackCount() * 4
end
function modifier_evo_mut_apex_hunger.prototype.GetModifierBonusStats_Intellect(self)
    return self:GetStackCount() * 4
end
function modifier_evo_mut_apex_hunger.prototype.GetModifierModelScale(self)
    return math.min(
        30,
        self:GetStackCount() * 3
    )
end
function modifier_evo_mut_apex_hunger.prototype.OnDeath(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not parent or parent:IsNull() or parent:IsIllusion() then
        return
    end
    local pid = parent:GetPlayerOwnerID()
    if event.unit == parent and not parent:IsReincarnating() then
        local next = math.floor(self:GetStackCount() / 2)
        self:SetStackCount(next)
        if PlayerResource:IsValidPlayerID(pid) then
            apexHungerStacksByPlayer:set(pid, next)
        end
        return
    end
    if event.attacker ~= parent or event.unit == parent then
        return
    end
    local victim = event.unit
    if not victim or victim:IsNull() or not victim:IsRealHero() or victim:IsIllusion() then
        return
    end
    if victim:GetTeamNumber() == parent:GetTeamNumber() then
        return
    end
    local next = self:GetStackCount() + 1
    self:SetStackCount(next)
    if PlayerResource:IsValidPlayerID(pid) then
        apexHungerStacksByPlayer:set(pid, next)
    end
    if parent:IsHero() then
        parent:CalculateStatBonus(true)
    end
end
modifier_evo_mut_apex_hunger = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_mut_apex_hunger")},
    modifier_evo_mut_apex_hunger
)
____exports.modifier_evo_mut_apex_hunger = modifier_evo_mut_apex_hunger
____exports.modifier_evo_mut_gold_rush = __TS__Class()
local modifier_evo_mut_gold_rush = ____exports.modifier_evo_mut_gold_rush
modifier_evo_mut_gold_rush.name = "modifier_evo_mut_gold_rush"
__TS__ClassExtends(modifier_evo_mut_gold_rush, BaseGroup5PermanentModifier)
function modifier_evo_mut_gold_rush.prototype.GetTexture(self)
    return "alchemist_goblins_greed"
end
function modifier_evo_mut_gold_rush.prototype.OnCreated(self)
    if not IsServer() then
        return
    end
    self:updateGoldBonus()
    self:StartIntervalThink(0.5)
end
function modifier_evo_mut_gold_rush.prototype.OnRefresh(self)
    if not IsServer() then
        return
    end
    self:updateGoldBonus()
end
function modifier_evo_mut_gold_rush.prototype.OnIntervalThink(self)
    if not IsServer() then
        return
    end
    self:updateGoldBonus()
end
function modifier_evo_mut_gold_rush.prototype.updateGoldBonus(self)
    local parent = self:GetParent()
    if not parent or parent:IsNull() then
        return
    end
    local pid = parent:GetPlayerOwnerID()
    if not PlayerResource:IsValidPlayerID(pid) then
        return
    end
    local gold = PlayerResource:GetGold(pid)
    local pct = math.min(
        35,
        math.floor(gold / 300)
    )
    if self:GetStackCount() ~= pct then
        self:SetStackCount(pct)
    end
end
function modifier_evo_mut_gold_rush.prototype.DeclareFunctions(self)
    return {dotaModifierFunction(nil, "MODIFIER_PROPERTY_TOTALDAMAGEOUTGOING_PERCENTAGE")}
end
function modifier_evo_mut_gold_rush.prototype.GetModifierTotalDamageOutgoing_Percentage(self)
    return self:GetStackCount()
end
modifier_evo_mut_gold_rush = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_mut_gold_rush")},
    modifier_evo_mut_gold_rush
)
____exports.modifier_evo_mut_gold_rush = modifier_evo_mut_gold_rush
____exports.modifier_evo_mut_parasitic_hive = __TS__Class()
local modifier_evo_mut_parasitic_hive = ____exports.modifier_evo_mut_parasitic_hive
modifier_evo_mut_parasitic_hive.name = "modifier_evo_mut_parasitic_hive"
__TS__ClassExtends(modifier_evo_mut_parasitic_hive, BaseGroup5PermanentModifier)
function modifier_evo_mut_parasitic_hive.prototype.GetTexture(self)
    return "broodmother_spawn_spiderlings"
end
function modifier_evo_mut_parasitic_hive.prototype.OnCreated(self)
    self.castCounter = 0
    self.lastCreepSpawnTime = 0
    self.activeMinions = {}
end
function modifier_evo_mut_parasitic_hive.prototype.OnRefresh(self)
    self.castCounter = self.castCounter or 0
    self.lastCreepSpawnTime = self.lastCreepSpawnTime or 0
    if not self.activeMinions then
        self.activeMinions = {}
    end
end
function modifier_evo_mut_parasitic_hive.prototype.DeclareFunctions(self)
    return {
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_ABILITY_EXECUTED"),
        dotaModifierFunction(nil, "MODIFIER_EVENT_ON_DEATH")
    }
end
function modifier_evo_mut_parasitic_hive.prototype.OnAbilityExecuted(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not parent or parent:IsNull() or event.unit ~= parent or parent:IsIllusion() or not parent:IsAlive() then
        return
    end
    local ability = event.ability
    if not ability or ability:IsNull() or ability:IsItem() or ability:IsToggle() then
        return
    end
    self.castCounter = (self.castCounter or 0) + 1
    if self.castCounter >= 3 then
        self.castCounter = 0
        self:spawnHiveMinion(
            parent,
            parent:GetAbsOrigin()
        )
    end
end
function modifier_evo_mut_parasitic_hive.prototype.OnDeath(self, event)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not parent or parent:IsNull() or event.attacker ~= parent or event.unit == parent then
        return
    end
    if parent:IsIllusion() or not parent:IsAlive() then
        return
    end
    local victim = event.unit
    if not victim or victim:IsNull() or victim:IsBuilding() or victim:IsIllusion() then
        return
    end
    if victim:GetTeamNumber() == parent:GetTeamNumber() then
        return
    end
    local now = GameRules:GetDOTATime(false, false)
    if not victim:IsRealHero() and now - (self.lastCreepSpawnTime or 0) < 2.5 then
        return
    end
    self.lastCreepSpawnTime = now
    self:spawnHiveMinion(
        parent,
        victim:GetAbsOrigin()
    )
end
function modifier_evo_mut_parasitic_hive.prototype.spawnHiveMinion(self, parent, origin)
    if not self.activeMinions then
        self.activeMinions = {}
    end
    local alive = {}
    for ____, idx in ipairs(self.activeMinions) do
        local ent = EntIndexToHScript(idx)
        if ent and not ent:IsNull() and IsValidEntity(ent) and ent:IsBaseNPC() and ent:IsAlive() then
            alive[#alive + 1] = idx
        end
    end
    self.activeMinions = alive
    if #self.activeMinions >= 4 then
        return
    end
    local offset = Vector(
        RandomFloat(-80, 80),
        RandomFloat(-80, 80),
        0
    )
    local spawnPos = origin:__add(offset)
    local minion = CreateUnitByName(
        "npc_dota_broodmother_spiderite",
        spawnPos,
        true,
        parent,
        parent:GetOwner(),
        parent:GetTeamNumber()
    )
    if not minion or minion:IsNull() then
        return
    end
    local hp = math.max(
        120,
        math.floor(parent:GetMaxHealth() * 0.2 + 0.5)
    )
    local dmg = math.max(
        18,
        math.floor(parent:GetAverageTrueAttackDamage(nil) * 0.2 + 0.5)
    )
    minion:SetBaseMaxHealth(hp)
    minion:SetMaxHealth(hp)
    minion:SetHealth(hp)
    minion:SetBaseDamageMin(dmg)
    minion:SetBaseDamageMax(dmg)
    minion:SetBaseMoveSpeed(420)
    minion:SetControllableByPlayer(
        parent:GetPlayerOwnerID(),
        false
    )
    minion:AddNewModifier(parent, nil, "modifier_kill", {duration = 10})
    minion:AddNewModifier(parent, nil, "modifier_evo_mut_hive_minion", {duration = 10})
    local ____self_activeMinions_0 = self.activeMinions
    ____self_activeMinions_0[#____self_activeMinions_0 + 1] = minion:entindex()
end
modifier_evo_mut_parasitic_hive = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_mut_parasitic_hive")},
    modifier_evo_mut_parasitic_hive
)
____exports.modifier_evo_mut_parasitic_hive = modifier_evo_mut_parasitic_hive
____exports.modifier_evo_mut_hive_minion = __TS__Class()
local modifier_evo_mut_hive_minion = ____exports.modifier_evo_mut_hive_minion
modifier_evo_mut_hive_minion.name = "modifier_evo_mut_hive_minion"
__TS__ClassExtends(modifier_evo_mut_hive_minion, BaseModifier)
function modifier_evo_mut_hive_minion.prototype.IsHidden(self)
    return true
end
function modifier_evo_mut_hive_minion.prototype.IsPurgable(self)
    return false
end
function modifier_evo_mut_hive_minion.prototype.OnCreated(self)
    if not IsServer() then
        return
    end
    self:StartIntervalThink(0.6)
end
function modifier_evo_mut_hive_minion.prototype.OnIntervalThink(self)
    if not IsServer() then
        return
    end
    local parent = self:GetParent()
    if not parent or parent:IsNull() or not parent:IsAlive() then
        return
    end
    if parent:GetAggroTarget() then
        return
    end
    local enemies = FindUnitsInRadius(
        parent:GetTeamNumber(),
        parent:GetAbsOrigin(),
        nil,
        900,
        2,
        bit.bor(1, 18),
        0,
        1,
        false
    )
    if #enemies > 0 and enemies[1] and not enemies[1]:IsNull() then
        parent:MoveToTargetToAttack(enemies[1])
    end
end
modifier_evo_mut_hive_minion = __TS__DecorateLegacy(
    {registerModifier(nil, "modifier_evo_mut_hive_minion")},
    modifier_evo_mut_hive_minion
)
____exports.modifier_evo_mut_hive_minion = modifier_evo_mut_hive_minion
return ____exports
