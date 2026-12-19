import { cleanFarmName, defaultLook, type PlayerLook } from "./appearance.ts";
import { DayClock } from "./dayClock.ts";
import { newProfileId, readProfile, writeProfile } from "./profiles.ts";
import {
  STALL_COUNT,
  createBeginnerMarketHorse,
  createMarketHorse,
  createStarterHorse,
  createMerHorse,
  createWildHorse,
  createXpHorse,
  firstEmptyStall,
  autoCareStallHorse,
  isStalled,
  rollXpHorseCosts,
  tickNeeds,
} from "./horses.ts";
import { STABLEHANDS } from "./npcs.ts";
import { issueTrailTasks, questTarget } from "./quests.ts";
import { BREED_TIERS, SEED_GROW_MIN, itemById } from "./shops.ts";
import { MER_WILD_SPOTS, WILD_SPOTS } from "../world/layout.ts";
import type { CounterKey, CropPlot, HorseRecord, InventoryItem, PersonStats, QuestState, ShowKind, Stablehand } from "./types.ts";

export const MAX_LEVEL = 50;
export const PLOT_COUNT = 8;

export type PendingFoal = { foal: HorseRecord; due: number };

export type PlayerState = {
  profileId: string;
  name: string;
  /** player-chosen farm name (signs, story text, title screen) */
  farmName: string;
  look: PlayerLook;
  /** opening (NYC → inheritance → move) seen */
  introDone: boolean;
  /** 1 = inherited run-down, 0 = restored */
  weathered: number;
  debrisCleared: string[];
  /** 0.22 freshly mowed … 1.0 tall meadow (visual grass blades) */
  lawnHeight: number;
  playSeconds: number;
  coins: number;
  xp: number;
  level: number;
  inventory: InventoryItem[];
  /** regions granted by quests (level unlocks are computed) */
  grants: string[];
  horses: HorseRecord[];
  activeHorseId: string;
  outfitId: string;
  ownedOutfits: string[];
  tackId: string;
  ownedTack: string[];
  upgrades: string[];
  stablehands: Stablehand[];
  quests: QuestState[];
  plots: CropPlot[];
  clock: DayClock;
  counters: Record<string, number>;
  /** game-minute timestamps when buffs end (absolute minutes since day 1) */
  buffs: Record<string, number>;
  /** @deprecated use person.stamina — kept in sync for older code */
  stamina: number;
  person: PersonStats;
  explored: string[];
  /** index of the current main-story quest */
  mainStep: number;
  /** completed side quest ids */
  sideDone: string[];
  /** water left in the watering can (fills at the garden well) */
  canWater: number;
  /** your own farm stand, unlocked at level 3 */
  stand: { open: boolean; stock: { id: string; qty: number }[]; till: number; sold: number; notified: boolean };
  market: HorseRecord[];
  marketDay: number;
  harvestedToday: string[];
  pendingFoals: PendingFoal[];
  ribbons: { day: number; kind: ShowKind; venue: string; place: number; score: number }[];
  showsEnteredToday: string[];
  wildDay: number;
  /** horses Rosa offers for experience points */
  xpMarket: HorseRecord[];
  xpMarketDay: number;
  lastReport: string[];
};

export function absMinutes(p: PlayerState) {
  return (p.clock.dayIndex - 1) * 1440 + p.clock.hour * 60;
}

export function buffActive(p: PlayerState, id: string) {
  return (p.buffs[id] ?? 0) > absMinutes(p);
}

export function addBuff(p: PlayerState, id: string, minutes: number) {
  p.buffs[id] = Math.max(p.buffs[id] ?? 0, absMinutes(p)) + minutes;
}

/** XP needed to go from `level` to `level+1` — steep so XP is the scarce currency */
export function xpForLevel(level: number): number {
  return Math.floor(60 + level * level * 24 + level * 40);
}

let rngState = Date.now() % 100000;
export function rng() {
  rngState = (rngState * 16807) % 2147483647;
  return (rngState & 0xffffff) / 0x1000000;
}

export function emptyPlot(): CropPlot {
  return { seedId: null, grown: 0, need: 0, watered: false, nutrients: false, big: false, raked: false };
}

export type NewGameOpts = {
  name: string;
  farmName: string;
  look: PlayerLook;
  horseName: string;
  coat: string;
  tack: string;
  horseSex: HorseRecord["sex"];
};

export function createNewPlayer(opts: Partial<NewGameOpts> = {}): PlayerState {
  const clock = new DayClock();
  clock.sleepUntil(8);
  const tack = opts.tack ?? "english_brown";
  const p: PlayerState = {
    profileId: newProfileId(),
    name: opts.name ?? "Ari",
    farmName: cleanFarmName(opts.farmName),
    look: opts.look ?? defaultLook("female"),
    introDone: false,
    weathered: 1,
    debrisCleared: [],
    lawnHeight: 1,
    playSeconds: 0,
    coins: 350,
    xp: 30,
    level: 1,
    inventory: [
      { id: "horse_treat", qty: 3 },
      { id: "seed_clover", qty: 2 },
      { id: "apple_snack", qty: 1 },
    ],
    grants: [],
    horses: [createStarterHorse(opts.horseName ?? "Clover", opts.coat ?? "morgan_bay", opts.horseSex ?? "mare")],
    activeHorseId: "starter",
    outfitId: "",
    ownedOutfits: ["outfit_hoodie"],
    /** Last-used tack for UI / new mounts; each horse also stores its own `tackId`. */
    tackId: tack,
    ownedTack: ["english_brown", "english_black", "western_brown", "western_black"],
    upgrades: [],
    stablehands: STABLEHANDS.map((s) => ({ ...s })),
    quests: [],
    plots: Array.from({ length: PLOT_COUNT }, emptyPlot),
    clock,
    counters: {},
    buffs: {},
    stamina: 100,
    person: { stamina: 100, emotion: 80, temperature: 55, strength: 20 },
    explored: ["house"],
    mainStep: 0,
    sideDone: [],
    canWater: 0,
    stand: { open: false, stock: [], till: 0, sold: 0, notified: false },
    market: [],
    marketDay: 0,
    harvestedToday: [],
    pendingFoals: [],
    ribbons: [],
    showsEnteredToday: [],
    wildDay: 0,
    xpMarket: [],
    xpMarketDay: -1,
    lastReport: [],
  };
  const starter = p.horses[0];
  if (starter) starter.tackId = tack;
  p.quests = [storyQuest(), ...issueTrailTasks(clock.dayIndex, p.counters)];
  refreshMarket(p);
  refreshWild(p);
  refreshXpMarket(p);
  return p;
}

/** First quest on the inherited farm */
export function storyQuest(): QuestState {
  return {
    id: "story_cleanup",
    title: "Great-Grandma Nina's Farm",
    blurb: "The farm is run-down. Clear the 4 piles of junk around the yard (E).",
    kind: "npc",
    giver: "mom",
    objective: { type: "count", key: "clear", target: 6 },
    base: 0,
    progress: 0,
    done: false,
    rewardCoins: 120,
    rewardXp: 40,
    day: 1,
  };
}

const COIN_MARKET_DAYS = 3;
const XP_MARKET_DAYS = 5;

export function refreshMarket(p: PlayerState) {
  const day = p.clock.dayIndex;
  if (p.marketDay !== 0 && day - p.marketDay < COIN_MARKET_DAYS && p.market.length >= 5) return;
  p.marketDay = day;
  // Always one beginner at 275 coins, plus enough extras for 5–10 total
  const total = 5 + Math.floor(rng() * 6); // 5–10
  const stock: HorseRecord[] = [createBeginnerMarketHorse(rng)];
  while (stock.length < total) {
    const tier = 1 + Math.floor(rng() * 4); // 1–4
    stock.push(createMarketHorse(tier, rng));
  }
  p.market = stock;
}

/** Each wild herd packs 5–10 horses; several herds across meadows */
export const WILD_HERD_SIZE_MIN = 5;
export const WILD_HERD_SIZE_MAX = 10;

/** A fresh set of wild herds appears every 3 days (tamed ones are kept) */
export function refreshWild(p: PlayerState) {
  if (p.wildDay !== 0 && p.clock.dayIndex - p.wildDay < 3) return;
  p.wildDay = p.clock.dayIndex;
  p.horses = p.horses.filter((h) => !h.wild);
  const spots = [...WILD_SPOTS];
  for (let i = spots.length - 1; i > 0; i--) {
    const j = Math.floor(rng() * (i + 1));
    [spots[i], spots[j]] = [spots[j]!, spots[i]!];
  }
  // 3–4 herd meadows, each with 5–10 horses clustered together
  const herdCount = 3 + Math.floor(rng() * 2);
  let spawned = 0;
  for (let h = 0; h < herdCount; h++) {
    const s = spots[h % spots.length]!;
    const size = WILD_HERD_SIZE_MIN + Math.floor(rng() * (WILD_HERD_SIZE_MAX - WILD_HERD_SIZE_MIN + 1));
    for (let k = 0; k < size; k++) {
      const ang = rng() * Math.PI * 2;
      const r = 2.5 + rng() * Math.min(14, s.r * 0.55);
      p.horses.push(
        createWildHorse(spawned, rng, { x: s.x + Math.cos(ang) * r, z: s.z + Math.sin(ang) * r }),
      );
      spawned++;
    }
  }
  // Mer-horses — underwater herds only (B109)
  for (let h = 0; h < MER_WILD_SPOTS.length; h++) {
    const s = MER_WILD_SPOTS[h]!;
    const size = 2 + Math.floor(rng() * 3);
    for (let k = 0; k < size; k++) {
      const ang = rng() * Math.PI * 2;
      const r = 2 + rng() * Math.min(12, s.r * 0.5);
      p.horses.push(createMerHorse(spawned, rng, { x: s.x + Math.cos(ang) * r, z: s.z + Math.sin(ang) * r }));
      spawned++;
    }
  }
}

/** Give existing wild horses rural homes if they still huddle by the old ranch meadow */
export function ensureWildHomes(p: PlayerState) {
  const wild = p.horses.filter((h) => h.wild);
  if (!wild.length) {
    // First load / old saves with no wilds — seed a full herd set
    p.wildDay = 0;
    refreshWild(p);
    return;
  }
  const need = wild.filter((h) => h.homeX === undefined || h.homeZ === undefined || (Math.abs(h.homeX) < 60 && Math.abs(h.homeZ) < 60));
  const spots = [...WILD_SPOTS];
  for (let i = spots.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [spots[i], spots[j]] = [spots[j]!, spots[i]!];
  }
  need.forEach((h, i) => {
    const s = spots[i % spots.length]!;
    const ang = Math.random() * Math.PI * 2;
    const r = 2.5 + Math.random() * Math.min(14, s.r * 0.55);
    h.homeX = s.x + Math.cos(ang) * r;
    h.homeZ = s.z + Math.sin(ang) * r;
  });
  // Top up to at least one small herd if the countryside went empty
  const minTotal = WILD_HERD_SIZE_MIN * 3;
  while (p.horses.filter((h) => h.wild).length < minTotal) {
    const i = p.horses.filter((h) => h.wild).length;
    const s = spots[i % spots.length]!;
    const ang = Math.random() * Math.PI * 2;
    const r = 2.5 + Math.random() * Math.min(14, s.r * 0.55);
    p.horses.push(createWildHorse(i + 40, Math.random, { x: s.x + Math.cos(ang) * r, z: s.z + Math.sin(ang) * r }));
  }
}

export function activeHorse(p: PlayerState): HorseRecord {
  return p.horses.find((h) => h.id === p.activeHorseId && h.owned) ?? p.horses.find((h) => h.owned)!;
}

export function ownedHorses(p: PlayerState): HorseRecord[] {
  return p.horses.filter((h) => h.owned);
}

export function wildHorses(p: PlayerState): HorseRecord[] {
  return p.horses.filter((h) => h.wild);
}

export function refreshXpMarket(p: PlayerState) {
  const day = p.clock.dayIndex;
  if (p.xpMarketDay !== 0 && p.xpMarketDay !== -1 && day - p.xpMarketDay < XP_MARKET_DAYS && p.xpMarket.length === 3) return;
  p.xpMarketDay = day;
  const [a, b, c] = rollXpHorseCosts(rng);
  // Three stronger horses, 55–300 XP, rotate every 5 days
  p.xpMarket = [createXpHorse(0, a, rng), createXpHorse(1, b, rng), createXpHorse(2, c, rng)];
}

export function spendXp(p: PlayerState, n: number): boolean {
  if (p.xp < n) return false;
  p.xp -= n;
  return true;
}

export function addCoins(p: PlayerState, n: number) {
  p.coins = Math.max(0, Math.round(p.coins + n));
}

export function addXp(p: PlayerState, n: number): string[] {
  const msgs: string[] = [];
  if (p.level >= MAX_LEVEL) return msgs;
  p.xp += Math.round(n);
  while (p.level < MAX_LEVEL && p.xp >= xpForLevel(p.level)) {
    p.xp -= xpForLevel(p.level);
    p.level += 1;
    msgs.push(`Level ${p.level}!`);
  }
  if (p.level >= MAX_LEVEL) p.xp = 0;
  return msgs;
}

export function invQty(p: PlayerState, id: string): number {
  return p.inventory.find((i) => i.id === id)?.qty ?? 0;
}

export function addItem(p: PlayerState, id: string, qty = 1) {
  const row = p.inventory.find((i) => i.id === id);
  if (row) row.qty += qty;
  else p.inventory.push({ id, qty });
}

export function takeItem(p: PlayerState, id: string, qty = 1): boolean {
  const row = p.inventory.find((i) => i.id === id);
  if (!row || row.qty < qty) return false;
  row.qty -= qty;
  if (row.qty <= 0) p.inventory = p.inventory.filter((i) => i.id !== id);
  return true;
}

export function hasTool(p: PlayerState, id: string) {
  return invQty(p, id) > 0;
}

/** Bump a counter and advance any matching quests; returns completion messages */
export function bump(p: PlayerState, key: CounterKey, amount = 1): string[] {
  p.counters[key] = (p.counters[key] ?? 0) + amount;
  return checkQuests(p);
}

export function checkQuests(p: PlayerState): string[] {
  const msgs: string[] = [];
  for (const q of p.quests) {
    if (q.done) continue;
    const o = q.objective;
    if (o.type === "count") {
      q.progress = Math.min(o.target, (p.counters[o.key] ?? 0) - q.base);
      if (q.progress >= o.target) msgs.push(...completeQuest(p, q));
    } else if (o.type === "deliver") {
      q.progress = Math.min(o.qty, invQty(p, o.item));
    }
  }
  return msgs;
}

export function recordShowScore(p: PlayerState, kind: ShowKind, score: number): string[] {
  const msgs: string[] = [];
  for (const q of p.quests) {
    if (q.done || q.objective.type !== "show" || q.objective.kind !== kind) continue;
    q.progress = Math.max(q.progress, score);
    if (score >= q.objective.minScore) msgs.push(...completeQuest(p, q));
  }
  return msgs;
}

/** Try to hand in a delivery quest at its giver */
export function tryDeliver(p: PlayerState, npcId: string): string[] | null {
  const q = p.quests.find((x) => !x.done && x.giver === npcId && x.objective.type === "deliver");
  if (!q || q.objective.type !== "deliver") return null;
  if (invQty(p, q.objective.item) < q.objective.qty) return null;
  takeItem(p, q.objective.item, q.objective.qty);
  return completeQuest(p, q);
}

export function completeQuest(p: PlayerState, q: QuestState): string[] {
  q.done = true;
  q.progress = questTarget(q);
  addCoins(p, q.rewardCoins);
  const msgs = [`Quest complete: ${q.title}  +${q.rewardCoins} coins  +${q.rewardXp} XP`];
  msgs.push(...addXp(p, q.rewardXp));
  if (q.grants && !p.grants.includes(q.grants)) {
    p.grants.push(q.grants);
    msgs.push(`New area unlocked by quest!`);
  }
  return msgs;
}

export type DayReport = string[];

/** Runs at each new day (midnight rollover or after sleeping) */
export function newDay(p: PlayerState): DayReport {
  const report: string[] = [];
  const day = p.clock.dayIndex;
  p.quests = [...p.quests.filter((q) => !q.done && q.kind !== "trail" && (q.id.startsWith("story") || q.day >= day - 1)), ...issueTrailTasks(day, p.counters)];
  p.harvestedToday = [];
  p.showsEnteredToday = [];
  refreshMarket(p);
  refreshWild(p);
  refreshXpMarket(p);
  for (const h of p.horses) {
    h.hayToday = false;
    h.fancy = Math.max(0, h.fancy - 25);
    if (p.upgrades.includes("upgrade_comfort") && h.owned) {
      h.needs.happiness = Math.min(100, h.needs.happiness + 10);
      h.needs.energy = Math.min(100, h.needs.energy + 15);
    }
  }
  // foals
  const due = p.pendingFoals.filter((f) => f.due <= day);
  for (const f of due) {
    const stall = firstEmptyStall(p.horses);
    if (stall === null) {
      report.push(`${f.foal.name} is waiting at Juan's — free a stall!`);
      continue;
    }
    f.foal.stallIndex = stall;
    p.horses.push(f.foal);
    report.push(`A foal was born! ${f.foal.name} is in stall ${stall + 1}.`);
  }
  p.pendingFoals = p.pendingFoals.filter((f) => !due.includes(f) || !p.horses.includes(f.foal));
  // Barn Auto-Care System — one machine covers every stalled horse (grain + hay + water)
  if (p.upgrades.includes("upgrade_autocare")) {
    let cared = 0;
    for (const h of ownedHorses(p)) {
      if (autoCareStallHorse(h)) cared++;
    }
    if (cared) report.push(`Barn Auto-Care fed, hayed, and watered ${cared} stalled horse${cared === 1 ? "" : "s"}.`);
  }
  // stablehands work the morning shift
  const hired = p.stablehands.filter((s) => s.hired);
  for (const s of hired) {
    if (p.coins >= s.wage) addCoins(p, -s.wage);
    else {
      report.push(`${s.name} wasn't paid and skipped work.`);
      continue;
    }
    const diligence = s.workEthic / 100;
    const care = s.horseCare / 100;
    const owned = ownedHorses(p);
    const capacity = Math.max(1, Math.round(1 + (s.speed / 100) * 4));
    let fed = 0;
    for (const h of owned.slice(0, capacity)) {
      if (rng() < diligence) {
        h.needs.hunger = Math.min(100, h.needs.hunger + 25 + care * 20);
        h.needs.thirst = Math.min(100, h.needs.thirst + 30 + care * 20);
        fed++;
      }
      if (rng() < care) h.needs.cleanliness = Math.min(100, h.needs.cleanliness + 15);
      h.needs.happiness = Math.min(100, h.needs.happiness + (s.calmness / 100) * 6);
      h.stats.specialty[s.showFocus] = Math.min(99, h.stats.specialty[s.showFocus] + 0.4 + diligence * 0.6);
      if (s.showFocus === "jumping") h.stats.jumping = Math.min(99, h.stats.jumping + 0.2 * diligence);
      if (s.showFocus === "racing") h.stats.speed = Math.min(99, h.stats.speed + 0.2 * diligence);
      if (s.showFocus === "dressage") h.stats.obedience = Math.min(99, h.stats.obedience + 0.2 * diligence);
      if (s.showFocus === "barrel") h.stats.turn = Math.min(99, h.stats.turn + 0.2 * diligence);
    }
    report.push(`${s.name} cared for ${fed}/${Math.min(capacity, owned.length)} horses and trained ${s.showFocus === "barrel" ? "barrels" : s.showFocus}.`);
  }
  // crops keep growing overnight (handled by tickWorld minutes)
  p.lastReport = report;
  return report;
}

/** Advance needs/crops for real dt seconds (1 s = 1 game minute) */
export function tickWorld(p: PlayerState, realDt: number): { rolled: boolean } {
  const rolled = p.clock.tick(realDt);
  const gameHours = realDt / 60;
  const autoCare = p.upgrades.includes("upgrade_autocare");
  const autoWater = autoCare || p.upgrades.includes("upgrade_waterer");
  for (const h of p.horses) {
    if (!h.owned) continue;
    const stalled = isStalled(h);
    tickNeeds(h, gameHours, autoWater && stalled);
    if (autoCare && stalled) autoCareStallHorse(h);
    if (h.inPasture && p.upgrades.includes("upgrade_shelter")) h.needs.happiness = Math.min(100, h.needs.happiness + gameHours * 1.5);
  }
  growPlots(p, realDt);
  return { rolled };
}

export function growPlots(p: PlayerState, minutes: number) {
  for (const pl of p.plots) {
    if (!pl.seedId || pl.grown >= pl.need) continue;
    const rate = 1 * (pl.watered ? 1.5 : 1) * (pl.nutrients ? 1.3 : 1);
    pl.grown = Math.min(pl.need, pl.grown + minutes * rate);
  }
}

export function plantSeed(p: PlayerState, idx: number, seedId: string): string {
  const pl = p.plots[idx];
  if (!pl) return "No plot here.";
  if (pl.seedId) return "Something is already growing here.";
  if (!takeItem(p, seedId)) return "You don't have that seed.";
  pl.seedId = seedId;
  pl.grown = 0;
  pl.need = SEED_GROW_MIN[seedId] ?? 180;
  pl.watered = false;
  pl.nutrients = false;
  pl.big = false;
  return `Planted ${itemById(seedId)?.name ?? "seeds"}.`;
}

export function harvestPlot(p: PlayerState, idx: number): string {
  const pl = p.plots[idx]!;
  if (!pl.seedId || pl.grown < pl.need) return "Not ready yet.";
  const crop = pl.seedId.replace("seed_", "crop_");
  const qty = 1 + (pl.raked ? 1 : 0) + (pl.big ? 2 : 0);
  addItem(p, crop, qty);
  const name = itemById(crop)?.name ?? crop;
  p.plots[idx] = emptyPlot();
  return `Harvested ${qty}× ${name}!`;
}

export function plotStage(pl: CropPlot): 0 | 1 | 2 | 3 {
  if (!pl.seedId) return 0;
  const t = pl.grown / pl.need;
  if (t >= 1) return 3;
  if (t >= 0.45) return 2;
  return 1;
}

export function tryBreed(p: PlayerState, tierId: string, mareId: string, stallionId: string): string {
  const tier = BREED_TIERS.find((t) => t.id === tierId);
  if (!tier) return "Unknown breeding.";
  const a = p.horses.find((h) => h.id === mareId && h.owned);
  const b = p.horses.find((h) => h.id === stallionId && h.owned);
  if (!a || !b || a === b) return "Choose a mare and a stallion you own.";
  if (a.sex !== "mare" || b.sex !== "stallion") return "Breeding needs one mare and one stallion.";
  if (p.level < tier.level) return `Reach level ${tier.level} for ${tier.name}.`;
  if (p.coins < tier.coins) return `Need ${tier.coins} coins.`;
  if (p.xp < tier.xp) return `Need ${tier.xp} XP banked (you have ${p.xp}).`;
  for (const [res, q] of Object.entries(tier.resources)) if (invQty(p, res) < q) return `Need ${q}× ${itemById(res)?.name ?? res}.`;
  const occupied = ownedHorses(p).filter((h) => h.stallIndex !== null).length + p.pendingFoals.length;
  if (occupied >= STALL_COUNT) return "All 5 stalls are full — make room for the foal first.";
  addCoins(p, -tier.coins);
  p.xp -= tier.xp;
  for (const [res, q] of Object.entries(tier.resources)) takeItem(p, res, q);
  const mix = (x: number, y: number) => Math.round(Math.min(99, (x + y) / 2 + (rng() - 0.4) * 10 + tier.statBonus));
  const foal: HorseRecord = {
    id: `foal_${Date.now()}`,
    name: `${a.name.slice(0, 3)}${b.name.slice(-3).toLowerCase()}`,
    coat: rng() < 0.5 ? a.coat : b.coat,
    breed: rng() < 0.5 ? a.breed : b.breed,
    sex: rng() < 0.5 ? "mare" : "stallion",
    stats: {
      jumping: mix(a.stats.jumping, b.stats.jumping),
      speed: mix(a.stats.speed, b.stats.speed),
      turn: mix(a.stats.turn, b.stats.turn),
      obedience: mix(a.stats.obedience, b.stats.obedience),
      calmness: mix(a.stats.calmness, b.stats.calmness),
      specialty: {
        jumping: mix(a.stats.specialty.jumping, b.stats.specialty.jumping),
        dressage: mix(a.stats.specialty.dressage, b.stats.specialty.dressage),
        barrel: mix(a.stats.specialty.barrel, b.stats.specialty.barrel),
        racing: mix(a.stats.specialty.racing, b.stats.specialty.racing),
      },
    },
    needs: { hunger: 80, thirst: 80, cleanliness: 90, energy: 90, happiness: 85 },
    stallIndex: null,
    owned: true,
    wild: false,
    inPasture: false,
    bonded: 40,
    mane: "natural",
    tail: "natural",
    fancy: 20,
    hayToday: false,
    tier: Math.max(a.tier, b.tier) + (tier.id === "elite" ? 1 : 0),
  };
  p.pendingFoals.push({ foal, due: p.clock.dayIndex + 1 });
  const xpMsg = addXp(p, tier.id === "elite" ? 80 : tier.id === "quality" ? 40 : 15);
  return `${tier.name} booked! ${foal.name} will be born tomorrow morning.${xpMsg.length ? " " + xpMsg.join(" ") : ""}`;
}

export function markExplored(p: PlayerState, id: string): boolean {
  if (p.explored.includes(id)) return false;
  p.explored.push(id);
  return true;
}

export function serialize(p: PlayerState) {
  const { clock, ...rest } = p;
  return { v: 4, ...rest, clock: clock.serialize() };
}

export function hydrate(data: Record<string, unknown>): PlayerState {
  const p = createNewPlayer();
  const { clock, ...rest } = data as { clock?: { realSeconds: number; dayIndex: number } } & Record<string, unknown>;
  Object.assign(p, rest);
  if (clock) p.clock.load(clock);
  for (const s of STABLEHANDS) if (!p.stablehands.find((x) => x.id === s.id)) p.stablehands.push({ ...s });
  while (p.plots.length < PLOT_COUNT) p.plots.push(emptyPlot());
  if (!p.look) p.look = defaultLook("female");
  p.farmName = cleanFarmName(p.farmName);
  if (!p.horses.some((h) => h.owned)) p.horses.unshift(createStarterHorse());
  for (const h of p.horses) if (h.coat === "lychee") h.coat = "cream";
  // Per-horse tack: migrate older saves that only had global tackId
  for (const h of p.horses) {
    if (h.tackId === undefined) h.tackId = h.owned && !h.wild ? (p.tackId || "english_brown") : null;
  }
  if (!p.xpMarket) p.xpMarket = [];
  if (p.xpMarketDay === undefined) p.xpMarketDay = -1;
  if (typeof p.lawnHeight !== "number" || Number.isNaN(p.lawnHeight)) p.lawnHeight = 1;
  p.lawnHeight = Math.min(1, Math.max(0.22, p.lawnHeight));
  // Migrate older Rosa stock (daily 4-horse list / cheap XP mounts)
  if (!p.market?.length || p.market.length < 5 || !p.market.some((h) => h.listPrice != null)) p.marketDay = 0;
  if (!p.xpMarket.length || p.xpMarket.length !== 3 || p.xpMarket.some((h) => (h.xpCost ?? 0) < 55)) p.xpMarketDay = -1;
  refreshMarket(p);
  refreshXpMarket(p);
  ensureWildHomes(p);
  return p;
}

/** Autosave into the active profile. Returns false when storage is unavailable. */
export function savePlayer(p: PlayerState): boolean {
  const horse = p.horses.find((h) => h.id === p.activeHorseId) ?? p.horses[0];
  return writeProfile(
    { id: p.profileId, name: p.name, horseName: horse?.name ?? "", farmName: p.farmName, level: p.level, day: p.clock.dayIndex, playSeconds: Math.round(p.playSeconds) },
    serialize(p),
  );
}

export function loadPlayer(profileId: string): PlayerState | null {
  const data = readProfile(profileId);
  if (!data || typeof data !== "object") return null;
  try {
    const p = hydrate(data as Record<string, unknown>);
    p.profileId = profileId;
    return p;
  } catch {
    return null;
  }
}

export type Season = "spring" | "summer" | "fall" | "winter";

/** 7 game days per season, year loops every 28 days — always spring on day 1 */
export function seasonOf(dayIndex: number): Season {
  const i = Math.floor(((Math.max(1, dayIndex) - 1) % 28) / 7);
  return (["spring", "summer", "fall", "winter"] as const)[i]!;
}

export function seasonLabel(dayIndex: number): string {
  return { spring: "Spring", summer: "Summer", fall: "Fall", winter: "Winter" }[seasonOf(dayIndex)];
}

export function defaultPerson(): PersonStats {
  return { stamina: 100, emotion: 80, temperature: 55, strength: 20 };
}

/** Keep the flat stamina field mirroring person.stamina */
export function syncPersonStamina(p: PlayerState) {
  if (!p.person) p.person = defaultPerson();
  // drop legacy energy field from older saves
  delete (p.person as { energy?: number }).energy;
  p.stamina = p.person.stamina;
}

export function bumpStrength(p: PlayerState, amount = 0.4) {
  if (!p.person) p.person = defaultPerson();
  p.person.strength = Math.min(100, p.person.strength + amount);
}

/** Drain/recover person stats for real dt seconds (1 s ≈ 1 game minute) */
export function tickPerson(p: PlayerState, realDt: number, opts: { moving: boolean; sprinting: boolean; swimming: boolean; season: Season; hour: number; indoors: boolean }) {
  if (!p.person) p.person = defaultPerson();
  delete (p.person as { energy?: number }).energy;
  const g = p.person;
  // stamina is drained/recovered in foot movement; keep the flat field in sync
  p.stamina = g.stamina;
  // emotion drifts toward a cozy baseline; extreme temps pull it down
  const moodTarget = 78;
  g.emotion += (moodTarget - g.emotion) * Math.min(1, realDt * 0.05);
  // temperature from season, time of day, water, indoors
  let ambient = 55;
  if (opts.season === "summer") ambient = 72;
  else if (opts.season === "fall") ambient = 50;
  else if (opts.season === "winter") ambient = 28;
  else ambient = 58; // spring
  if (opts.hour < 6 || opts.hour > 20) ambient -= opts.season === "winter" ? 12 : 6;
  if (opts.hour > 11 && opts.hour < 16 && opts.season === "summer") ambient += 10;
  if (opts.indoors) ambient = 55 + (opts.season === "winter" ? 5 : opts.season === "summer" ? -5 : 0);
  if (opts.swimming) ambient = opts.season === "winter" ? 18 : 40;
  g.temperature += (ambient - g.temperature) * Math.min(1, realDt * 0.15);
  if (g.temperature < 25 || g.temperature > 82) {
    g.emotion = Math.max(0, g.emotion - realDt * 0.08);
  }
  void opts.moving;
  void opts.sprinting;
}

export function restPerson(p: PlayerState, kind: "sleep" | "snack" | "meal" | "drink" = "sleep") {
  if (!p.person) p.person = defaultPerson();
  const g = p.person;
  if (kind === "sleep") {
    g.stamina = 100;
    g.emotion = Math.min(100, g.emotion + 25);
    g.temperature = 55;
  } else if (kind === "meal") {
    g.stamina = Math.min(100, g.stamina + 40);
    g.emotion = Math.min(100, g.emotion + 10);
  } else if (kind === "snack") {
    g.stamina = Math.min(100, g.stamina + 25);
    g.emotion = Math.min(100, g.emotion + 4);
  } else {
    g.stamina = Math.min(100, g.stamina + 35);
    g.temperature = Math.min(70, Math.max(40, g.temperature));
  }
  p.stamina = g.stamina;
}
