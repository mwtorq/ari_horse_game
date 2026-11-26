import { npcById } from "./npcs.ts";
import type { PlayerState } from "./playerState.ts";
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

/** A milestone checked against the player's state rather than tracked per day */
export type Milestone = { id: string; title: string; blurb: string; coins: number; xp: number; done: (p: PlayerState) => boolean; progress?: (p: PlayerState) => string };

const count = (p: PlayerState, k: CounterKey) => p.counters[k] ?? 0;
const talked = (p: PlayerState) => p.explored.filter((e) => e.startsWith("talk_")).length;
const owned = (p: PlayerState) => p.horses.filter((h) => h.owned).length;

/** The story, in order — one active at a time */
export const MAIN_QUESTS: Milestone[] = [
  { id: "m_cleanup", title: "Great-Grandma Nina's Farm", blurb: "Clear the 4 piles of junk around the yard (E).", coins: 0, xp: 0, done: (p) => count(p, "clear") >= 4, progress: (p) => `${Math.min(4, count(p, "clear"))}/4` },
  { id: "m_feed", title: "Breakfast Time", blurb: "Scoop grain in the Feed Room, open your horse's stall door, and fill the feeder.", coins: 20, xp: 10, done: (p) => count(p, "feed") >= 1 },
  { id: "m_water", title: "Fresh Water", blurb: "Take the hose from the end of the barn aisle and fill your horse's stall trough.", coins: 20, xp: 10, done: (p) => count(p, "water") >= 1 },
  { id: "m_ride", title: "First Ride", blurb: "Lead your horse out (stall menu), mount up (M), and ride 300 meters.", coins: 30, xp: 15, done: (p) => count(p, "ride_m") >= 300, progress: (p) => `${Math.min(300, Math.floor(count(p, "ride_m")))}/300 m` },
  { id: "m_town", title: "Into Town", blurb: "Follow the west road to Willow Creek Town.", coins: 25, xp: 15, done: (p) => p.explored.includes("town") },
  { id: "m_neighbors", title: "Meet the Shopkeepers", blurb: "Walk into the stores and talk to 3 shopkeepers.", coins: 30, xp: 20, done: (p) => talked(p) >= 3, progress: (p) => `${Math.min(3, talked(p))}/3` },
  { id: "m_level3", title: "Finding Your Feet", blurb: "You're level 3 — the farm stand and early gates are open. Quests still earn coins and XP.", coins: 50, xp: 0, done: (p) => p.level >= 3, progress: (p) => `Level ${p.level}/3` },
  { id: "m_show", title: "First Show", blurb: "Compete in any show at the show grounds.", coins: 60, xp: 30, done: (p) => count(p, "shows") >= 1 },
  { id: "m_paint", title: "Red Barn Again", blurb: "Buy Barn Paint & Repairs at Mark's Equipment to restore Great-Grandma Nina's barn.", coins: 40, xp: 30, done: (p) => p.upgrades.includes("upgrade_paint") },
  { id: "m_herd", title: "A Growing Herd", blurb: "Own a second horse — buy one at Rosa's or tame a wild one.", coins: 80, xp: 40, done: (p) => owned(p) >= 2, progress: (p) => `${owned(p)}/2 horses` },
  { id: "m_champion", title: "Blue Ribbon", blurb: "Win first place at any show.", coins: 150, xp: 80, done: (p) => p.ribbons.some((r) => r.place === 1) },
];

export const SIDE_QUESTS: Milestone[] = [
  { id: "s_explorer", title: "Explorer", blurb: "Discover 4 of the wild areas beyond the farmland.", coins: 80, xp: 40, done: (p) => p.explored.filter((e) => e.startsWith("wild_")).length >= 4, progress: (p) => `${p.explored.filter((e) => e.startsWith("wild_")).length}/4` },
  { id: "s_lake", title: "Mirror, Mirror", blurb: "Ride to Mirror Pond in the north-east.", coins: 40, xp: 20, done: (p) => p.explored.includes("wild_lake") },
  { id: "s_peaks", title: "Mountain Air", blurb: "Reach the Blue Ridge Mountains in the far north.", coins: 50, xp: 25, done: (p) => p.explored.includes("wild_mountains") },
  { id: "s_trail", title: "Long Hauler", blurb: "Ride 5,000 meters in total.", coins: 70, xp: 35, done: (p) => count(p, "ride_m") >= 5000, progress: (p) => `${Math.min(5000, Math.floor(count(p, "ride_m")))}/5000 m` },
  { id: "s_care", title: "Devoted Caretaker", blurb: "Feed your horses 15 times.", coins: 50, xp: 25, done: (p) => count(p, "feed") >= 15, progress: (p) => `${Math.min(15, count(p, "feed"))}/15` },
  { id: "s_garden", title: "Green Thumb", blurb: "Harvest 5 crops from your garden.", coins: 45, xp: 22, done: (p) => count(p, "harvest") >= 5, progress: (p) => `${Math.min(5, count(p, "harvest"))}/5` },
  { id: "s_gems", title: "Rock Hound", blurb: "Mine 3 gems in the Gem Mines.", coins: 60, xp: 30, done: (p) => count(p, "gather_gem") >= 3, progress: (p) => `${Math.min(3, count(p, "gather_gem"))}/3` },
  { id: "s_whisper", title: "Horse Whisperer", blurb: "Earn a wild horse's trust and bring it home.", coins: 80, xp: 40, done: (p) => count(p, "tame") >= 1 },
  { id: "s_social", title: "Friendly Face", blurb: "Chat with townsfolk 10 times.", coins: 35, xp: 18, done: (p) => count(p, "talk") >= 10, progress: (p) => `${Math.min(10, count(p, "talk"))}/10` },
];
