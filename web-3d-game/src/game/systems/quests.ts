import { NPCS } from "./npcs.ts";
import type { QuestState } from "./types.ts";

export type QuestBoard = QuestState[];

const TRAIL_DAILIES: Omit<QuestState, "dayIssued" | "done">[] = [
  {
    id: "trail_feed",
    title: "Morning Care",
    blurb: "Feed and water your active horse (well + grain are free at the barn).",
    kind: "daily",
    placeId: "barn_aisle",
    rewardCoins: 20,
    rewardXp: 15,
  },
  {
    id: "trail_brush",
    title: "Shine Coat",
    blurb: "Brush your horse until they gleam — press B near them.",
    kind: "daily",
    placeId: "wash_rack",
    rewardCoins: 18,
    rewardXp: 12,
  },
  {
    id: "trail_town",
    title: "Town Errand",
    blurb: "Ride the path into town and visit any shop.",
    kind: "daily",
    placeId: "town_center",
    rewardCoins: 25,
    rewardXp: 14,
  },
  {
    id: "trail_explore",
    title: "Wander Far",
    blurb: "Explore a newly unlocked place on the map.",
    kind: "explore",
    rewardCoins: 30,
    rewardXp: 20,
  },
];

export function issueDailyQuests(dayIndex: number, previous: QuestState[]): QuestState[] {
  // Keep unfinished non-daily quests; refresh dailies
  const keep = previous.filter((q) => q.kind !== "daily" && q.kind !== "npc" && !q.done);
  const trail = TRAIL_DAILIES.map((t) => ({
    ...t,
    id: `${t.id}_${dayIndex}`,
    done: false,
    dayIssued: dayIndex,
  }));
  // One NPC daily — rotate by day
  const npc = NPCS[dayIndex % NPCS.length]!;
  const pool = npc.dailyQuestPool[dayIndex % npc.dailyQuestPool.length]!;
  const npcQuest: QuestState = {
    id: `npc_${npc.id}_${dayIndex}`,
    title: `${npc.name}: ${pool.title}`,
    blurb: pool.blurb,
    npcId: npc.id,
    placeId: npc.placeId,
    kind: "npc",
    done: false,
    rewardCoins: pool.coins,
    rewardXp: pool.xp,
    dayIssued: dayIndex,
  };
  // Carry completed today markers not needed
  void keep;
  return [...trail.slice(0, 3), npcQuest];
}

export function completeQuest(quests: QuestState[], idPrefix: string): QuestState | null {
  const q = quests.find((x) => !x.done && (x.id === idPrefix || x.id.startsWith(idPrefix)));
  if (!q) return null;
  q.done = true;
  return q;
}

export function completeQuestByPlace(quests: QuestState[], placeId: string): QuestState | null {
  const q = quests.find((x) => !x.done && x.placeId === placeId && (x.kind === "daily" || x.kind === "npc"));
  if (!q) return null;
  q.done = true;
  return q;
}

export function nextOpenQuest(quests: QuestState[]): QuestState | null {
  return quests.find((q) => !q.done) ?? null;
}

export function questProgress(quests: QuestState[]): { done: number; total: number } {
  return { done: quests.filter((q) => q.done).length, total: quests.length };
}
