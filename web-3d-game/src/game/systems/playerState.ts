import { DayClock } from "./dayClock.ts";
import {
  createShopHorse,
  createStarterHorse,
  createWildHorse,
  firstEmptyStall,
  tickNeeds,
} from "./horses.ts";
import { NPCS, STABLEHANDS } from "./npcs.ts";
import { issueDailyQuests } from "./quests.ts";
import { createFarmPlots, type FarmState } from "./farming.ts";
import type {
  HorseRecord,
  InventoryItem,
  QuestState,
  Stablehand,
  UnlockId,
} from "./types.ts";

const SAVE_KEY = "emerald_pasture_v1";

export type PlayerState = {
  coins: number;
  xp: number;
  level: number;
  inventory: InventoryItem[];
  unlocks: UnlockId[];
  horses: HorseRecord[];
  activeHorseId: string;
  mounted: boolean;
  outfitId: string;
  tackId: string;
  hasTrailer: boolean;
  stablehands: Stablehand[];
  quests: QuestState[];
  farm: FarmState;
  clock: DayClock;
  lastNeedTickHour: number;
  weeklyShowKindIndex: number;
  playerBuffs: { sprintUntil: number; speedUntil: number };
  explored: string[];
};

export function xpForLevel(level: number): number {
  return Math.floor(40 + level * level * 18);
}

export function createNewPlayer(): PlayerState {
  const horses = [createStarterHorse(), ...[0, 1, 2].map(createWildHorse)];
  const clock = new DayClock();
  const quests = issueDailyQuests(clock.dayIndex, []);
  return {
    coins: 120,
    xp: 0,
    level: 1,
    inventory: [
      { id: "horse_treat", qty: 2 },
      { id: "seed_clover", qty: 1 },
    ],
    unlocks: ["home_ranch", "town_road"],
    horses,
    activeHorseId: "lychee",
    mounted: true,
    outfitId: "outfit_ranch",
    tackId: "english_pad",
    hasTrailer: false,
    stablehands: STABLEHANDS.map((s) => ({ ...s })),
    quests,
    farm: createFarmPlots(),
    clock,
    lastNeedTickHour: clock.hour,
    weeklyShowKindIndex: 0,
    playerBuffs: { sprintUntil: 0, speedUntil: 0 },
    explored: ["house", "barn_aisle"],
  };
}

export function activeHorse(p: PlayerState): HorseRecord {
  return p.horses.find((h) => h.id === p.activeHorseId) ?? p.horses[0]!;
}

export function ownedHorses(p: PlayerState): HorseRecord[] {
  return p.horses.filter((h) => h.owned);
}

export function addCoins(p: PlayerState, n: number) {
  p.coins = Math.max(0, p.coins + n);
}

export function addXp(p: PlayerState, n: number): string | null {
  p.xp += n;
  let leveled: string | null = null;
  while (p.level < 50 && p.xp >= xpForLevel(p.level)) {
    p.xp -= xpForLevel(p.level);
    p.level += 1;
    leveled = `Level ${p.level}!`;
    if (p.level === 3) unlock(p, "town_center");
    if (p.level === 5) unlock(p, "beach");
    if (p.level === 6) unlock(p, "forest");
    if (p.level === 8) unlock(p, "jump_arena");
    if (p.level === 9) unlock(p, "dressage_arena");
    if (p.level === 10) unlock(p, "barrel_arena");
    if (p.level === 12) unlock(p, "racetrack");
    if (p.level === 14) unlock(p, "caves");
    if (p.level === 16) unlock(p, "mines");
    if (p.level === 18) unlock(p, "north_farms");
    if (p.level === 20 && p.hasTrailer) unlock(p, "far_shows");
  }
  return leveled;
}

export function unlock(p: PlayerState, id: UnlockId) {
  if (!p.unlocks.includes(id)) p.unlocks.push(id);
}

export function hasUnlock(p: PlayerState, id: UnlockId): boolean {
  return p.unlocks.includes(id);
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

export function tickPlayerWorld(p: PlayerState, realDt: number) {
  const beforeDay = p.clock.dayIndex;
  p.clock.tick(realDt);
  // Approximate: realDt seconds → game minutes = realDt, so hours = realDt/60
  const gameHours = realDt / 60;
  if (gameHours > 0) {
    for (const h of p.horses) {
      if (h.owned) tickNeeds(h, gameHours, h.inPasture);
    }
    p.lastNeedTickHour = p.clock.hour;
  }
  if (p.clock.dayIndex !== beforeDay) {
    p.quests = issueDailyQuests(p.clock.dayIndex, p.quests);
    p.weeklyShowKindIndex =
      (p.weeklyShowKindIndex + (p.clock.dayIndex % 7 === 1 ? 1 : 0)) % 4;
  }
}

export function tryBuyHorse(p: PlayerState, tier: number): string {
  const stall = firstEmptyStall(p.horses);
  if (stall === null) return "No empty stall — sell or pasture a horse first.";
  const h = createShopHorse(tier);
  h.owned = true;
  h.stallIndex = stall;
  h.wild = false;
  p.horses.push(h);
  return `Welcome ${h.name} to stall ${stall + 1}!`;
}

export function tryTame(p: PlayerState, horseId: string): string {
  const h = p.horses.find((x) => x.id === horseId);
  if (!h || !h.wild) return "Nothing to tame here.";
  if (h.bonded < 40) return "Bond more — brush/feed while leading nearby.";
  const stall = firstEmptyStall(p.horses);
  if (stall === null) return "Need an empty stall to settle a newly tamed horse.";
  h.owned = true;
  h.wild = false;
  h.stallIndex = stall;
  h.inPasture = false;
  addXp(p, 35);
  addCoins(p, 15);
  return `Tamed ${h.name}! Settled in stall ${stall + 1}.`;
}

export function tryBreed(p: PlayerState, quality: "basic" | "quality" | "elite"): string {
  const owned = ownedHorses(p);
  if (owned.length < 2) return "Need at least two owned horses to breed.";
  const stall = firstEmptyStall(p.horses);
  if (stall === null) return "Need an empty stall for the foal.";
  const xpCost = quality === "basic" ? 20 : quality === "quality" ? 55 : 110;
  if (p.xp < xpCost && p.level < 5) {
    // allow if high level with low xp bank — still require some xp
  }
  if (p.xp < xpCost) return `Need ${xpCost} XP for this breeding.`;
  p.xp -= xpCost;
  const a = owned[0]!;
  const b = owned[1]!;
  const mult = quality === "basic" ? 0.55 : quality === "quality" ? 0.72 : 0.9;
  const foal: HorseRecord = {
    id: `foal_${Date.now()}`,
    name: `${a.name.slice(0, 3)}${b.name.slice(0, 3)}`,
    coat: a.coat,
    breed: a.breed,
    stats: {
      jumping: Math.min(99, Math.round((a.stats.jumping + b.stats.jumping) * 0.5 * mult + 15)),
      speed: Math.min(99, Math.round((a.stats.speed + b.stats.speed) * 0.5 * mult + 15)),
      turn: Math.min(99, Math.round((a.stats.turn + b.stats.turn) * 0.5 * mult + 15)),
      obedience: Math.min(99, Math.round((a.stats.obedience + b.stats.obedience) * 0.5 * mult + 12)),
      calmness: Math.min(99, Math.round((a.stats.calmness + b.stats.calmness) * 0.5 * mult + 12)),
      specialty: {
        jumping: Math.round((a.stats.specialty.jumping + b.stats.specialty.jumping) / 2),
        dressage: Math.round((a.stats.specialty.dressage + b.stats.specialty.dressage) / 2),
        barrel: Math.round((a.stats.specialty.barrel + b.stats.specialty.barrel) / 2),
        racing: Math.round((a.stats.specialty.racing + b.stats.specialty.racing) / 2),
      },
    },
    needs: { hunger: 70, thirst: 70, cleanliness: 80, energy: 90, happiness: 75 },
    stallIndex: stall,
    owned: true,
    wild: false,
    inPasture: false,
    bonded: 20,
  };
  p.horses.push(foal);
  addXp(p, quality === "elite" ? 60 : quality === "quality" ? 35 : 18);
  return `Foal ${foal.name} arrived in stall ${stall + 1}!`;
}

export function markExplored(p: PlayerState, placeId: string) {
  if (!p.explored.includes(placeId)) p.explored.push(placeId);
}

export function savePlayer(p: PlayerState) {
  const data = {
    coins: p.coins,
    xp: p.xp,
    level: p.level,
    inventory: p.inventory,
    unlocks: p.unlocks,
    horses: p.horses,
    activeHorseId: p.activeHorseId,
    mounted: p.mounted,
    outfitId: p.outfitId,
    tackId: p.tackId,
    hasTrailer: p.hasTrailer,
    stablehands: p.stablehands,
    quests: p.quests,
    farm: p.farm,
    clock: p.clock.serialize(),
    lastNeedTickHour: p.lastNeedTickHour,
    weeklyShowKindIndex: p.weeklyShowKindIndex,
    explored: p.explored,
  };
  try {
    localStorage.setItem(SAVE_KEY, JSON.stringify(data));
  } catch {
    /* ignore */
  }
}

export function loadPlayer(): PlayerState {
  try {
    const raw = localStorage.getItem(SAVE_KEY);
    if (!raw) return createNewPlayer();
    const data = JSON.parse(raw) as ReturnType<typeof serializeSnapshot>;
    const p = createNewPlayer();
    Object.assign(p, {
      coins: data.coins,
      xp: data.xp,
      level: data.level,
      inventory: data.inventory,
      unlocks: data.unlocks,
      horses: data.horses,
      activeHorseId: data.activeHorseId,
      mounted: data.mounted ?? true,
      outfitId: data.outfitId,
      tackId: data.tackId,
      hasTrailer: data.hasTrailer,
      stablehands: data.stablehands,
      quests: data.quests,
      farm: data.farm,
      lastNeedTickHour: data.lastNeedTickHour,
      weeklyShowKindIndex: data.weeklyShowKindIndex,
      explored: data.explored ?? [],
    });
    p.clock.load(data.clock);
    // refresh npc defs for hire flags
    for (const s of STABLEHANDS) {
      const existing = p.stablehands.find((x) => x.id === s.id);
      if (!existing) p.stablehands.push({ ...s });
    }
    void NPCS;
    return p;
  } catch {
    return createNewPlayer();
  }
}

function serializeSnapshot(p: PlayerState) {
  return {
    coins: p.coins,
    xp: p.xp,
    level: p.level,
    inventory: p.inventory,
    unlocks: p.unlocks,
    horses: p.horses,
    activeHorseId: p.activeHorseId,
    mounted: p.mounted,
    outfitId: p.outfitId,
    tackId: p.tackId,
    hasTrailer: p.hasTrailer,
    stablehands: p.stablehands,
    quests: p.quests,
    farm: p.farm,
    clock: p.clock.serialize(),
    lastNeedTickHour: p.lastNeedTickHour,
    weeklyShowKindIndex: p.weeklyShowKindIndex,
    explored: p.explored,
  };
}

