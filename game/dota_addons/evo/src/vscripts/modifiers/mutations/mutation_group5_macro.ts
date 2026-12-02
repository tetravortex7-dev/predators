import { BaseModifier, dotaModifierFunction, registerModifier } from "../../lib/dota_ts_adapter";

const GROUP5_SCRIPT = "modifiers/mutations/mutation_group5_macro";

const apexHungerStacksByPlayer = new Map<PlayerID, number>();

export const GROUP5_MUTATION_MODIFIERS: readonly string[] = [
    "modifier_evo_mut_apex_hunger",
    "modifier_evo_mut_gold_rush",
    "modifier_evo_mut_parasitic_hive",
    "modifier_evo_mut_hive_minion",
];

export function linkGroup5MutationModifiers(): void {
    for (const modName of GROUP5_MUTATION_MODIFIERS) {
        LinkLuaModifier(modName, GROUP5_SCRIPT, LuaModifierMotionType.NONE);
    }
}

class BaseGroup5PermanentModifier extends BaseModifier {
    public IsHidden(): boolean {
        return false;
    }

    public IsDebuff(): boolean {
        return false;
    }

    public IsPurgable(): boolean {
        return false;
    }

    public RemoveOnDeath(): boolean {
        return false;
    }

    public GetAttributes(): ModifierAttribute {
        return ModifierAttribute.PERMANENT;
    }
}

@registerModifier("modifier_evo_mut_apex_hunger")
export class modifier_evo_mut_apex_hunger extends BaseGroup5PermanentModifier {
    public GetTexture(): string {
        return "slark_essence_shift";
    }

    public OnCreated(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!parent || parent.IsNull()) return;
        const pid = parent.GetPlayerOwnerID();
        if (PlayerResource.IsValidPlayerID(pid)) {
            const saved = apexHungerStacksByPlayer.get(pid) ?? 0;
            this.SetStackCount(saved);
        }
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_STRENGTH_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_AGILITY_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_STATS_INTELLECT_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_MODEL_SCALE"),
            dotaModifierFunction("MODIFIER_EVENT_ON_DEATH"),
        ];
    }

    public GetModifierBonusStats_Strength(): number {
        return this.GetStackCount() * 4;
    }

    public GetModifierBonusStats_Agility(): number {
        return this.GetStackCount() * 4;
    }

    public GetModifierBonusStats_Intellect(): number {
        return this.GetStackCount() * 4;
    }

    public GetModifierModelScale(): number {
        return Math.min(30, this.GetStackCount() * 3);
    }

    public OnDeath(event: ModifierInstanceEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!parent || parent.IsNull() || parent.IsIllusion()) return;
        const pid = parent.GetPlayerOwnerID();

        if (event.unit === parent && !parent.IsReincarnating()) {
            const next = Math.floor(this.GetStackCount() / 2);
            this.SetStackCount(next);
            if (PlayerResource.IsValidPlayerID(pid)) {
                apexHungerStacksByPlayer.set(pid, next);
            }
            return;
        }

        if (event.attacker !== parent || event.unit === parent) return;
        const victim = event.unit;
        if (!victim || victim.IsNull() || !victim.IsRealHero() || victim.IsIllusion()) return;
        if (victim.GetTeamNumber() === parent.GetTeamNumber()) return;

        const next = this.GetStackCount() + 1;
        this.SetStackCount(next);
        if (PlayerResource.IsValidPlayerID(pid)) {
            apexHungerStacksByPlayer.set(pid, next);
        }
        if (parent.IsHero()) {
            (parent as CDOTA_BaseNPC_Hero).CalculateStatBonus(true);
        }
    }
}

@registerModifier("modifier_evo_mut_gold_rush")
export class modifier_evo_mut_gold_rush extends BaseGroup5PermanentModifier {
    public GetTexture(): string {
        return "alchemist_goblins_greed";
    }

    public OnCreated(): void {
        if (!IsServer()) return;
        this.updateGoldBonus();
        this.StartIntervalThink(0.5);
    }

    public OnRefresh(): void {
        if (!IsServer()) return;
        this.updateGoldBonus();
    }

    public OnIntervalThink(): void {
        if (!IsServer()) return;
        this.updateGoldBonus();
    }

    private updateGoldBonus(): void {
        const parent = this.GetParent();
        if (!parent || parent.IsNull()) return;
        const pid = parent.GetPlayerOwnerID();
        if (!PlayerResource.IsValidPlayerID(pid)) return;
        const gold = PlayerResource.GetGold(pid);
        const pct = Math.min(35, Math.floor(gold / 300));
        if (this.GetStackCount() !== pct) {
            this.SetStackCount(pct);
        }
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [dotaModifierFunction("MODIFIER_PROPERTY_TOTALDAMAGEOUTGOING_PERCENTAGE")];
    }

    public GetModifierTotalDamageOutgoing_Percentage(): number {
        return this.GetStackCount();
    }
}

@registerModifier("modifier_evo_mut_parasitic_hive")
export class modifier_evo_mut_parasitic_hive extends BaseGroup5PermanentModifier {
    private castCounter!: number;
    private lastCreepSpawnTime!: number;
    private activeMinions!: EntityIndex[];

    public GetTexture(): string {
        return "broodmother_spawn_spiderlings";
    }

    public OnCreated(): void {
        this.castCounter = 0;
        this.lastCreepSpawnTime = 0;
        this.activeMinions = [];
    }

    public OnRefresh(): void {
        this.castCounter = this.castCounter ?? 0;
        this.lastCreepSpawnTime = this.lastCreepSpawnTime ?? 0;
        if (!this.activeMinions) this.activeMinions = [];
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_EVENT_ON_ABILITY_EXECUTED"),
            dotaModifierFunction("MODIFIER_EVENT_ON_DEATH"),
        ];
    }

    public OnAbilityExecuted(event: ModifierAbilityEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!parent || parent.IsNull() || event.unit !== parent || parent.IsIllusion() || !parent.IsAlive()) return;
        const ability = event.ability;
        if (!ability || ability.IsNull() || ability.IsItem() || ability.IsToggle()) return;

        this.castCounter = (this.castCounter ?? 0) + 1;
        if (this.castCounter >= 3) {
            this.castCounter = 0;
            this.spawnHiveMinion(parent, parent.GetAbsOrigin());
        }
    }

    public OnDeath(event: ModifierInstanceEvent): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!parent || parent.IsNull() || event.attacker !== parent || event.unit === parent) return;
        if (parent.IsIllusion() || !parent.IsAlive()) return;

        const victim = event.unit;
        if (!victim || victim.IsNull() || victim.IsBuilding() || victim.IsIllusion()) return;
        if (victim.GetTeamNumber() === parent.GetTeamNumber()) return;

        const now = GameRules.GetDOTATime(false, false);
        if (!victim.IsRealHero() && now - (this.lastCreepSpawnTime ?? 0) < 2.5) return;
        this.lastCreepSpawnTime = now;
        this.spawnHiveMinion(parent, victim.GetAbsOrigin());
    }

    private spawnHiveMinion(parent: CDOTA_BaseNPC, origin: Vector): void {
        if (!this.activeMinions) this.activeMinions = [];
        const alive: EntityIndex[] = [];
        for (const idx of this.activeMinions) {
            const ent = EntIndexToHScript(idx);
            if (ent && !ent.IsNull() && IsValidEntity(ent) && ent.IsBaseNPC() && ent.IsAlive()) {
                alive.push(idx);
            }
        }
        this.activeMinions = alive;
        if (this.activeMinions.length >= 4) return;

        const offset = Vector(RandomFloat(-80, 80), RandomFloat(-80, 80), 0);
        const spawnPos = origin.__add(offset);
        const minion = CreateUnitByName(
            "npc_dota_broodmother_spiderite",
            spawnPos,
            true,
            parent,
            parent.GetOwner(),
            parent.GetTeamNumber()
        );
        if (!minion || minion.IsNull()) return;

        const hp = Math.max(120, Math.round(parent.GetMaxHealth() * 0.2));
        const dmg = Math.max(18, Math.round(parent.GetAverageTrueAttackDamage(undefined) * 0.2));
        minion.SetBaseMaxHealth(hp);
        minion.SetMaxHealth(hp);
        minion.SetHealth(hp);
        minion.SetBaseDamageMin(dmg);
        minion.SetBaseDamageMax(dmg);
        minion.SetBaseMoveSpeed(420);
        minion.SetControllableByPlayer(parent.GetPlayerOwnerID(), false);

        minion.AddNewModifier(parent, undefined, "modifier_kill", { duration: 10.0 });
        minion.AddNewModifier(parent, undefined, "modifier_evo_mut_hive_minion", { duration: 10.0 });
        this.activeMinions.push(minion.entindex());
    }
}

@registerModifier("modifier_evo_mut_hive_minion")
export class modifier_evo_mut_hive_minion extends BaseModifier {
    public IsHidden(): boolean {
        return true;
    }

    public IsPurgable(): boolean {
        return false;
    }

    public OnCreated(): void {
        if (!IsServer()) return;
        this.StartIntervalThink(0.6);
    }

    public OnIntervalThink(): void {
        if (!IsServer()) return;
        const parent = this.GetParent();
        if (!parent || parent.IsNull() || !parent.IsAlive()) return;
        if (parent.GetAggroTarget()) return;

        const enemies = FindUnitsInRadius(
            parent.GetTeamNumber(),
            parent.GetAbsOrigin(),
            undefined,
            900,
            UnitTargetTeam.ENEMY,
            UnitTargetType.HERO | UnitTargetType.BASIC,
            UnitTargetFlags.NONE,
            FindOrder.CLOSEST,
            false
        );
        if (enemies.length > 0 && enemies[0] && !enemies[0].IsNull()) {
            parent.MoveToTargetToAttack(enemies[0]);
        }
    }
}
