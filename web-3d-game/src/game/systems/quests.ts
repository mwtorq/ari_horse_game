import { npcById } from "./npcs.ts";
import type { CounterKey, QuestState } from "./types.ts";

type TrailTemplate = { title: string; blurb: string; key: CounterKey; target: number; coins: number; xp: number };

const TRAIL_POOL: TrailTemplate[] = [
  { title: "Morning Care", blurb: "Feed your horse (hay or grain).", key: "feed", target: 1, coins: 15, xp: 6 },
  { title: "Fresh Water", blurb: "Water your horse from the well or trough.", key: "water", target: 1, coins: 15, xp: 6 },
  { title: "Trail Ride", blurb: "Ride 500 meters.", key: "ride_m", target: 500, coins: 30, xp: 12 },
  { title: "Long Trail", blurb: "Ride 1200 meters.", key: "ride_m", target: 1200, coins: 55, xp: 22 },
  { title: "Hop Over", blurb: "Jump 4 times while riding.", key: "jumps", target: 4, coins: 25, xp: 10 },
  { title: "Spa Day", blurb: "Brush your horse twice.", key: "brush", target: 2, coins: 20, xp: 8 },
  { title: "Squeaky Clean", blurb: "Wash your horse at the wash rack.", key: "wash", target: 1, coins: 22, xp: 9 },
  { title: "Gardener", blurb: "Harvest a crop.", key: "harvest", target: 1, coins: 25, xp: 10 },
  { title: "Wind in the Mane", blurb: "Gallop for 20 seconds.", key: "gallop_s", target: 20, coins: 25, xp: 10 },
  { title: "Apple Snack", blurb: "Pick 2 orchard apples.", key: "apples", target: 2, coins: 18, xp: 7 },
  { title: "Show Day", blurb: "Compete in any show.", key: "shows", target: 1, coins: 40, xp: 18 },
  { title: "Turnout", blurb: "Turn a horse out to pasture.", key: "pasture", target: 1, coins: 15, xp: 6 },
];

function seeded(day: number, salt: number) {
  let x = (day * 2654435761 + salt * 40503) >>> 0;
  return () => {
    x ^= x << 13;
    x ^= x >>> 17;
    x ^= x << 5;
    return ((x >>> 0) % 10000) / 10000;
  };
}

export function issueTrailTasks(day: number, counters: Record<string, number>): QuestState[] {
  const rng = seeded(day, 7);
  const picks: TrailTemplate[] = [TRAIL_POOL[0]!, TRAIL_POOL[1]!];
  while (picks.length < 4) {
    const t = TRAIL_POOL[2 + Math.floor(rng() * (TRAIL_POOL.length - 2))]!;
    if (!picks.includes(t)) picks.push(t);
  }
  return picks.map((t, i) => ({
    id: `trail_${day}_${i}`,
    title: t.title,
    blurb: t.blurb,
    kind: "trail",
    objective: { type: "count", key: t.key, target: t.target },
    base: counters[t.key] ?? 0,
    progress: 0,
    done: false,
    rewardCoins: t.coins,
    rewardXp: t.xp,
    day,
  }));
}

/** One daily quest per townsperson; same NPC gives the same quest all day */
export function npcQuestFor(npcId: string, day: number, counters: Record<string, number>): QuestState | null {
  const npc = npcById(npcId);
  if (!npc || npc.quests.length === 0) return null;
  const hash = [...npcId].reduce((a, c) => a + c.charCodeAt(0), 0);
  const t = npc.quests[(day + hash) % npc.quests.length]!;
  const base = t.objective.type === "count" ? counters[t.objective.key] ?? 0 : 0;
  return {
    id: `npc_${npcId}_${day}`,
    title: t.title,
    blurb: t.blurb,
    giver: npcId,
    kind: t.objective.type === "show" ? "show_request" : "npc",
    objective: t.objective,
    base,
    progress: 0,
    done: false,
    rewardCoins: t.coins,
    rewardXp: t.xp,
    day,
    grants: t.grants,
  };
}

export function questTarget(q: QuestState): number {
  const o = q.objective;
  if (o.type === "count") return o.target;
  if (o.type === "deliver") return o.qty;
  if (o.type === "show") return o.minScore;
  return 1;
}

export function questProgressText(q: QuestState): string {
  if (q.done) return "✓ done";
  const o = q.objective;
  if (o.type === "count") {
    if (o.key === "ride_m") return `${Math.floor(q.progress)}/${o.target} m`;
    if (o.key === "gallop_s" || o.key === "swim_s") return `${Math.floor(q.progress)}/${o.target} s`;
    return `${Math.floor(q.progress)}/${o.target}`;
  }
  if (o.type === "deliver") return `${q.progress}/${o.qty} — return to ${npcById(q.giver ?? "")?.name ?? "giver"}`;
  if (o.type === "show") return q.progress > 0 ? `best ${Math.round(q.progress)}/${o.minScore}` : `score ${o.minScore}+`;
  return "";
}
