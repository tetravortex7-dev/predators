import {
    BaseModifier,
    dotaModifierFunction,
    registerModifier,
} from "../lib/dota_ts_adapter";

@registerModifier("modifier_evo_boss_resilience")
export class modifier_evo_boss_resilience extends BaseModifier {
    private nearbyEnemies!: number;
    private lobbyTier!: number;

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

    public GetTexture(): string {
        return "roshan_spell_block";
    }

    public OnCreated(params: { lobby_tier?: number }): void {
        this.nearbyEnemies = 0;
        this.lobbyTier = Math.max(1, Math.floor(params?.lobby_tier ?? 1));
        this.SetHasCustomTransmitterData(true);
        if (!IsServer()) return;
        this.updateNearbyEnemyCount();
        this.SendBuffRefreshToClients();
        this.StartIntervalThink(0.5);
    }

    public OnRefresh(params: { lobby_tier?: number }): void {
        this.nearbyEnemies = this.nearbyEnemies ?? 0;
        if (params?.lobby_tier !== undefined) {
            this.lobbyTier = Math.max(1, Math.floor(params.lobby_tier));
        } else {
            this.lobbyTier = this.lobbyTier ?? 1;
        }
        if (!IsServer()) return;
        this.updateNearbyEnemyCount();
        this.SendBuffRefreshToClients();
    }

    public AddCustomTransmitterData(): { lobbyTier: number } {
        return { lobbyTier: this.lobbyTier ?? 1 };
    }

    public HandleCustomTransmitterData(data: { lobbyTier?: number }): void {
        this.lobbyTier = Math.max(1, Math.floor(data.lobbyTier ?? 1));
    }

    public OnIntervalThink(): void {
        if (!IsServer()) return;
        this.updateNearbyEnemyCount();
    }

    private updateNearbyEnemyCount(): void {
        const parent = this.GetParent();
        if (!parent || parent.IsNull() || !IsValidEntity(parent) || !parent.IsAlive()) {
            this.nearbyEnemies = 0;
            this.SetStackCount(0);
            return;
        }
        const heroes = FindUnitsInRadius(
            parent.GetTeamNumber(),
            parent.GetAbsOrigin(),
            undefined,
            900,
            UnitTargetTeam.ENEMY,
            UnitTargetType.HERO,
            UnitTargetFlags.NO_INVIS,
            FindOrder.ANY,
            false
        ).filter((h) => h && !h.IsNull() && IsValidEntity(h) && h.IsAlive() && h.IsRealHero());
        this.nearbyEnemies = heroes.length;
        this.SetStackCount(this.nearbyEnemies);
    }

    private getExtraTier(): number {
        return Math.max(0, (this.lobbyTier ?? 1) - 1);
    }

    public DeclareFunctions(): ModifierFunction[] {
        return [
            dotaModifierFunction("MODIFIER_PROPERTY_STATUS_RESISTANCE_STACKING"),
            dotaModifierFunction("MODIFIER_PROPERTY_PHYSICAL_ARMOR_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_MAGICAL_RESISTANCE_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_HEALTH_BONUS"),
            dotaModifierFunction("MODIFIER_PROPERTY_BASEDAMAGEOUTGOING_PERCENTAGE"),
            dotaModifierFunction("MODIFIER_PROPERTY_ATTACKSPEED_BONUS_CONSTANT"),
        ];
    }

    public GetModifierStatusResistanceStacking(): number {
        const count = this.GetStackCount();
        const extra = Math.max(0, count - 1) * 15;
        return Math.min(55, 15 + extra);
    }

    public GetModifierPhysicalArmorBonus(): number {
        const count = this.GetStackCount();
        return Math.max(0, count - 1) * 4 + this.getExtraTier() * 3;
    }

    public GetModifierMagicalResistanceBonus(): number {
        const count = this.GetStackCount();
        return Math.min(24, Math.max(0, count - 1) * 8);
    }

    public GetModifierHealthBonus(): number {
        return this.getExtraTier() * 650;
    }

    public GetModifierBaseDamageOutgoing_Percentage(): number {
        return this.getExtraTier() * 15;
    }

    public GetModifierAttackSpeedBonus_Constant(): number {
        return this.getExtraTier() * 14;
    }
}
