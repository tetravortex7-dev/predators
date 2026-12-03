import { BossBrain } from "./boss_brain_types";
import { CHAOS_KNIGHT_BOSS_BRAIN } from "./chaos_knight/ai";
import { NEVERMORE_BOSS_BRAIN } from "./nevermore/ai";

const BRAIN_REGISTRY: ReadonlyMap<string, BossBrain> = new Map<string, BossBrain>([
    [CHAOS_KNIGHT_BOSS_BRAIN.bossId, CHAOS_KNIGHT_BOSS_BRAIN],
    [NEVERMORE_BOSS_BRAIN.bossId, NEVERMORE_BOSS_BRAIN],
]);

export function getBossBrain(bossId: string): BossBrain | undefined {
    return BRAIN_REGISTRY.get(bossId);
}
