interface EvoTeamScoreEntry {
    team_id: number;
    score: number;
    comeback_mult: number;
    players?: Record<string, number>;
}

interface EvoScoresNetPayload {
    target_score?: number;
    escalation_mult?: number;
    teams?: Record<string, EvoTeamScoreEntry>;
    player_scores?: Record<string, number>;
}

interface EvoMatchStateNetPayload {
    phase?: string;
    elapsed_time?: number;
    phase_end_time?: number;
    target_score?: number;
    escalation_mult?: number;
    announced_bosses?: Record<string, string>;
    fow_reveal_seconds?: number;
}

interface EvoFowVoteNetPayload {
    votes?: Record<string, number>;
    result_seconds?: number;
    is_full_match?: number;
    vote_count?: number;
}

interface EvoFountainPlayerState {
    on_fountain?: boolean;
    base_index?: number;
}

interface EvoDuelStateNetPayload {
    active?: boolean | 0 | 1;
    round_index?: number;
    time_remaining?: number;
    next_duel_in?: number;
    bets_open?: boolean | 0 | 1;
    is_tiebreaker?: boolean | 0 | 1;
    is_boss_duel?: boolean | 0 | 1;
    boss_id?: string;
    challenging_team?: number;
    player_a?: number;
    player_b?: number;
    player_records?: Record<string, { wins?: number; losses?: number }>;
}

interface EvoDuelResultNetPayload {
    round_index?: number;
    winner_id?: number;
    is_draw?: boolean | 0 | 1;
    reason?: string;
    score_reward?: number;
    gold_reward?: number;
    bet_payout?: number;
    expires_at?: number;
}

interface EvoDetectionSlotPayload {
    item_type?: string;
    charges?: number;
    cooldown_end?: number;
    cooldown_duration?: number;
    is_permanent?: boolean | 0 | 1;
}

interface EvoGemCandidateEntry {
    entindex: number;
    item_name: string;
    slot: number;
}

interface EvoGemConflictOptionEntry {
    entindex: number;
    item_name: string;
    gem_item: string;
    gem_name: string;
    bonuses: Record<string, number>;
}

interface EvoGemSlotBadge {
    gem_item: string;
    gem_name: string;
}

interface EvoGemUiNetPayload {
    mode: "none" | "socket" | "conflict";
    socket_data?: {
        gem_item: string;
        gem_name: string;
        candidates: Record<string, EvoGemCandidateEntry>;
    };
    conflict_data?: {
        result_item: string;
        options: Record<string, EvoGemConflictOptionEntry>;
    };
    fortified_slots: Record<string, EvoGemSlotBadge>;
}

interface EvoTeamMeta {
    teamId: number;
    color: string;
    icon: string;
    locKey: string;
    silhouetteWash: string;
}

interface CustomUIConfig {
    team_colors?: Record<number, string>;
    team_icons?: Record<number, string>;
    evo_team_meta?: Record<number, EvoTeamMeta>;
}

interface CustomNetTableDeclarations {
    match_state: {
        state: EvoMatchStateNetPayload;
        scores: EvoScoresNetPayload;
        fountains: Record<string, EvoFountainPlayerState>;
        fow_vote: EvoFowVoteNetPayload;
    };
    player_evo: Record<string, Record<string, unknown>>;
    spell_shop: Record<string, Record<string, unknown>>;
    shop_draft: Record<string, Record<string, unknown>>;
    duel_state: {
        state: EvoDuelStateNetPayload;
        last_result: EvoDuelResultNetPayload;
    };
    enemy_dossier: Record<string, Record<string, unknown>>;
    detection_slot: Record<string, EvoDetectionSlotPayload>;
    gem_ui: Record<string, EvoGemUiNetPayload>;
}
