import { MARKET_COATS } from "./appearance.ts";
import type { HorseNeeds, HorseRecord, HorseStats, ShowKind } from "./types.ts";

export const STALL_COUNT = 5;

export function clamp(v: number, a: number, b: number) {
  return Math.max(a, Math.min(b, v));
}

export function defaultNeeds(): HorseNeeds {
  return { hunger: 60, thirst: 60, cleanliness: 70, energy: 85, happiness: 70 };
}

export function makeStats(base: number, focus: ShowKind | null, rng: () => number): HorseStats {
  const r = (spread: number) => Math.round(clamp(base + (rng() - 0.5) * spread, 15, 99));
  const specialty = { jumping: r(20), dressage: r(20), barrel: r(20), racing: r(20) };
  if (focus) specialty[focus] = clamp(specialty[focus] + 22, 0, 99);
  return { jumping: r(18), speed: r(18), turn: r(18), obedience: r(18), calmness: r(18), specialty };
}

const NAMES = [
  "Maple", "Storm", "Clover", "Pepper", "Sunny", "Ash", "Comet", "Velvet", "Ridge", "Pearl", "Echo",
  "Willow", "Juniper", "Biscuit", "Hazel", "Mocha", "Sable", "Ginger", "Poppy", "Indigo", "Nova",
  "Bramble", "Dune", "Marigold", "Saffron", "Opal", "Cinder", "Blossom", "Rio", "Skye",
];
const COATS = MARKET_COATS;
const BREEDS = ["arabian", "thoroughbred", "quarter", "morgan", "paint"];

export function randomName(rng: () => number) {
  return NAMES[Math.floor(rng() * NAMES.length)]!;
}

export function createStarterHorse(
  name = "Clover",
  coat = "morgan_bay",
  sex: HorseRecord["sex"] = "mare",
): HorseRecord {
  return {
    id: "starter",
    name,
    coat,
    breed: "morgan",
    sex,
    stats: {
      jumping: 52,
      speed: 55,
      turn: 58,
      obedience: 62,
      calmness: 64,
      specialty: { jumping: 55, dressage: 60, barrel: 50, racing: 48 },
    },
    needs: defaultNeeds(),
    stallIndex: 0,
    owned: true,
    wild: false,
    inPasture: false,
    bonded: 45,
    mane: "natural",
    tail: "natural",
    fancy: 10,
    hayToday: false,
    tier: 1,
    tackId: "english_brown",
  };
}

/**
 * Wild horse. `tier` is tame difficulty: 1 easy · 2 wary · 3 hard (skittish / slow trust).
 * Harder horses have lower calmness and better athletic stats as a reward.
 */
export function createWildHorse(
  i: number,
  rng: () => number,
  home?: { x: number; z: number },
  difficulty?: 1 | 2 | 3,
): HorseRecord {
  const focus = (["jumping", "dressage", "barrel", "racing"] as ShowKind[])[i % 4]!;
  // Herd mix when unspecified: mostly approachable, some wary, a few legends
  const roll = rng();
  const tier: 1 | 2 | 3 = difficulty ?? (roll < 0.42 ? 1 : roll < 0.78 ? 2 : 3);
  const base = 38 + rng() * 12 + (tier - 1) * 10;
  const stats = makeStats(base, focus, rng);
  // Calmness drives trust gains — hard horses stay spooky
  if (tier === 1) stats.calmness = clamp(Math.round(55 + rng() * 30), 40, 92);
  else if (tier === 2) stats.calmness = clamp(Math.round(28 + rng() * 22), 18, 55);
  else stats.calmness = clamp(Math.round(8 + rng() * 18), 5, 32);
  // Harder wilds are athletically better once tamed
  if (tier >= 2) {
    const bump = tier === 3 ? 10 : 5;
    for (const k of ["jumping", "speed", "turn"] as const) stats[k] = clamp(stats[k] + bump, 20, 99);
  }
  return {
    id: `wild_${i}_${Math.floor(rng() * 1e6)}`,
    name: randomName(rng),
    coat: COATS[Math.floor(rng() * COATS.length)]!,
    breed: BREEDS[Math.floor(rng() * BREEDS.length)]!,
    sex: rng() < 0.5 ? "mare" : "stallion",
    stats,
    needs: { hunger: 60, thirst: 60, cleanliness: 45, energy: 90, happiness: 55 },
    stallIndex: null,
    owned: false,
    wild: true,
    inPasture: false,
    bonded: 0,
    mane: "natural",
    tail: "natural",
    fancy: 0,
    hayToday: false,
    tier,
    homeX: home?.x,
    homeZ: home?.z,
    tackId: null,
  };
}

const MER_NAMES = ["Pearl", "Tide", "Coral", "Maris", "Kelpie", "Azure", "Sirena", "Cascade"];
const MER_COATS = ["mer_pearl", "mer_tide", "mer_reef"];

/** Mer-horse — only found / tamable underwater (B109) */
export function createMerHorse(i: number, rng: () => number, home?: { x: number; z: number }): HorseRecord {
  const h = createWildHorse(i + 900, rng, home, 2);
  h.id = `mer_${i}_${Math.floor(rng() * 1e6)}`;
  h.name = MER_NAMES[Math.floor(rng() * MER_NAMES.length)]!;
  h.coat = MER_COATS[Math.floor(rng() * MER_COATS.length)]!;
  h.breed = "merhorse";
  h.merHorse = true;
  h.stats.calmness = clamp(Math.round(35 + rng() * 25), 25, 70);
  h.stats.specialty.racing = clamp(h.stats.specialty.racing + 8, 20, 95);
  return h;
}

/** Trust gain scale when feeding/petting wild horses (harder tiers learn slower) */
export function wildTrustScale(h: HorseRecord): number {
  if (h.tier >= 3) return 0.38;
  if (h.tier === 2) return 0.62;
  return 1;
}

export function wildTemperLabel(h: HorseRecord): string {
  if (h.tier >= 3) return "skittish";
  if (h.tier === 2) return "wary";
  return "gentle";
}

/** Rosa's always-available beginner mount — fixed 275 coins, soft stats */
export function createBeginnerMarketHorse(rng: () => number): HorseRecord {
  const focus = (["jumping", "dressage", "barrel", "racing"] as ShowKind[])[Math.floor(rng() * 4)]!;
  const h = createMarketHorse(0, rng, focus);
  h.id = `mkt_beginner_${Math.floor(rng() * 1e9)}`;
  h.bonded = 35;
  h.fancy = 12;
  h.listPrice = 275;
  // keep stats gentle for a first buy
  const soft = (v: number) => clamp(Math.round(v * 0.85), 28, 58);
  h.stats = {
    jumping: soft(h.stats.jumping),
    speed: soft(h.stats.speed),
    turn: soft(h.stats.turn),
    obedience: soft(h.stats.obedience + 8),
    calmness: soft(h.stats.calmness + 10),
    specialty: {
      jumping: soft(h.stats.specialty.jumping),
      dressage: soft(h.stats.specialty.dressage),
      barrel: soft(h.stats.specialty.barrel),
      racing: soft(h.stats.specialty.racing),
    },
  };
  return h;
}

/**
 * XP horses at Rosa's — stronger than coin stock.
 * slot 0..2 maps to rising XP (55–300) and rising stats.
 */
export function createXpHorse(slot: number, xpCost: number, rng: () => number): HorseRecord {
  const tier = clamp(2 + slot, 2, 5);
  const h = createMarketHorse(tier, rng);
  h.id = `xp_${slot}_${Math.floor(rng() * 1e9)}`;
  h.bonded = 40;
  h.xpCost = xpCost;
  h.fancy = 28 + slot * 8;
  // Extra polish on top of tier so XP buys feel clearly better
  const bump = 6 + slot * 4 + Math.round((xpCost - 55) / 50);
  for (const k of ["jumping", "speed", "turn", "obedience", "calmness"] as const) {
    h.stats[k] = clamp(h.stats[k] + bump, 20, 99);
  }
  for (const k of ["jumping", "dressage", "barrel", "racing"] as const) {
    h.stats.specialty[k] = clamp(h.stats.specialty[k] + bump, 20, 99);
  }
  return h;
}

export function createMarketHorse(tier: number, rng: () => number, focusForce?: ShowKind): HorseRecord {
  const focus =
    focusForce ?? (["jumping", "dressage", "barrel", "racing"] as ShowKind[])[Math.floor(rng() * 4)]!;
  return {
    id: `mkt_${tier}_${Math.floor(rng() * 1e9)}`,
    name: randomName(rng),
    coat: COATS[Math.floor(rng() * COATS.length)]!,
    breed: BREEDS[Math.floor(rng() * BREEDS.length)]!,
    sex: (["mare", "stallion", "gelding"] as const)[Math.floor(rng() * 3)]!,
    stats: makeStats(42 + tier * 12, focus, rng),
    needs: defaultNeeds(),
    stallIndex: null,
    owned: false,
    wild: false,
    inPasture: false,
    bonded: 15,
    mane: "natural",
    tail: "natural",
    fancy: 20,
    hayToday: false,
    tier,
  };
}

export function marketPrice(h: HorseRecord) {
  if (h.listPrice != null) return h.listPrice;
  const s = h.stats;
  const avg = (s.jumping + s.speed + s.turn + s.obedience + s.calmness) / 5;
  return Math.round(80 + avg * avg * 0.09 + h.tier * 60);
}

/** Three XP prices spaced across 55–300 */
export function rollXpHorseCosts(rng: () => number): [number, number, number] {
  const lo = 55 + Math.floor(rng() * 40); // 55–94
  const mid = 120 + Math.floor(rng() * 80); // 120–199
  const hi = 220 + Math.floor(rng() * 81); // 220–300
  return [lo, mid, hi];
}

/** Decay needs over game-hours. */
export function tickNeeds(h: HorseRecord, gameHours: number, autoWater: boolean) {
  if (!h.owned) return;
  const grazing = h.inPasture;
  h.needs.hunger = clamp(h.needs.hunger - (grazing ? 1.4 : 3.0) * gameHours, 0, 100);
  h.needs.thirst = clamp(h.needs.thirst - (autoWater ? 1.0 : 3.6) * gameHours, 0, 100);
  h.needs.cleanliness = clamp(h.needs.cleanliness - (grazing ? 2.2 : 1.2) * gameHours, 0, 100);
  h.needs.energy = clamp(h.needs.energy + (grazing ? 2.5 : 1.2) * gameHours, 0, 100);
  h.needs.happiness = clamp(h.needs.happiness + (grazing ? 1.5 : -0.4) * gameHours, 0, 100);
  if (h.needs.hunger < 25 || h.needs.thirst < 25) {
    h.needs.happiness = clamp(h.needs.happiness - 4 * gameHours, 0, 100);
    h.needs.energy = clamp(h.needs.energy - 3 * gameHours, 0, 100);
  }
}

export type FoodKind =
  | "hay"
  | "grain"
  | "treat"
  | "carrot"
  | "sugar"
  | "power_grain"
  | "energy_mash"
  | "apple"
  | "kelp"
  | "mermaid_treat"
  | "coral_crunch";

export function feedHorse(h: HorseRecord, food: FoodKind): string {
  const add: Record<FoodKind, number> = {
    hay: 26,
    grain: 34,
    treat: 8,
    carrot: 10,
    sugar: 4,
    power_grain: 45,
    energy_mash: 25,
    apple: 10,
    kelp: 28,
    mermaid_treat: 16,
    coral_crunch: 14,
  };
  h.needs.hunger = clamp(h.needs.hunger + add[food], 0, 100);
  const mer = food === "kelp" || food === "mermaid_treat" || food === "coral_crunch";
  const happy = food === "treat" || food === "sugar" || food === "carrot" || food === "apple" || mer ? 9 : 3;
  h.needs.happiness = clamp(h.needs.happiness + happy + (mer && h.merHorse ? 6 : 0), 0, 100);
  h.bonded = clamp(h.bonded + (happy > 5 ? 3 : 1) + (mer && h.merHorse ? 4 : 0), 0, 100);
  if (food === "hay") h.hayToday = true;
  if (food === "energy_mash") h.needs.energy = clamp(h.needs.energy + 35, 0, 100);
  if (food === "power_grain") h.needs.energy = clamp(h.needs.energy + 15, 0, 100);
  if (mer && h.merHorse) h.needs.energy = clamp(h.needs.energy + 8, 0, 100);
  return `${h.name} ate the ${food.replace(/_/g, " ")}.`;
}

export function waterHorse(h: HorseRecord, amount = 40, special = false) {
  h.needs.thirst = clamp(h.needs.thirst + amount, 0, 100);
  h.needs.happiness = clamp(h.needs.happiness + (special ? 6 : 2), 0, 100);
  if (special) h.stats.calmness = Math.min(99, h.stats.calmness + 0.3);
}

/** True when a horse is parked in a barn stall (not turned out). */
export function isStalled(h: HorseRecord): boolean {
  return h.owned && h.stallIndex !== null && !h.inPasture;
}

/**
 * Barn Auto-Care System: grain + hay + water for a stalled horse.
 * Returns true if any care was applied (for morning reports).
 */
export function autoCareStallHorse(h: HorseRecord): boolean {
  if (!isStalled(h)) return false;
  let did = false;
  if (h.needs.hunger < 88) {
    feedHorse(h, "grain");
    did = true;
  }
  if (!h.hayToday || h.needs.hunger < 92) {
    feedHorse(h, "hay");
    did = true;
  }
  if (h.needs.thirst < 88) {
    waterHorse(h, 55);
    did = true;
  }
  return did;
}

export function brushHorse(h: HorseRecord) {
  h.needs.cleanliness = clamp(h.needs.cleanliness + 20, 0, 100);
  h.needs.happiness = clamp(h.needs.happiness + 5, 0, 100);
  h.bonded = clamp(h.bonded + 2, 0, 100);
  h.fancy = clamp(h.fancy + 8, 0, 100);
}

export function washHorse(h: HorseRecord) {
  h.needs.cleanliness = 100;
  h.needs.happiness = clamp(h.needs.happiness + 8, 0, 100);
  h.bonded = clamp(h.bonded + 3, 0, 100);
  h.fancy = clamp(h.fancy + 15, 0, 100);
}

export function firstEmptyStall(horses: HorseRecord[]): number | null {
  const used = new Set(horses.filter((h) => h.owned && h.stallIndex !== null).map((h) => h.stallIndex));
  for (let i = 0; i < STALL_COUNT; i++) if (!used.has(i)) return i;
  return null;
}

export function readiness(h: HorseRecord): { ok: boolean; reason?: string } {
  if (h.needs.hunger < 30) return { ok: false, reason: `${h.name} is too hungry — feed hay or grain first.` };
  if (h.needs.thirst < 30) return { ok: false, reason: `${h.name} is thirsty — bring water from the well.` };
  if (h.needs.energy < 20) return { ok: false, reason: `${h.name} is exhausted — rest in the stall or pasture.` };
  return { ok: true };
}

/** Max gait allowed by care state (0 halt … 4 gallop) */
export function careGaitCap(h: HorseRecord): number {
  if (h.needs.hunger < 15 || h.needs.thirst < 15 || h.needs.energy < 10) return 1;
  if (h.needs.hunger < 30 || h.needs.thirst < 30 || h.needs.energy < 20) return 2;
  return 4;
}

/** Multiplier on locomotion speed from stats + care */
export function speedFactor(h: HorseRecord): number {
  const care = (h.needs.energy + h.needs.happiness) / 200;
  return 0.85 + h.stats.speed / 400 + care * 0.1 + (h.hayToday ? 0.05 : 0);
}

export function turnFactor(h: HorseRecord): number {
  return 0.8 + h.stats.turn / 250;
}

export function careScore(h: HorseRecord) {
  return (h.needs.hunger + h.needs.thirst + h.needs.cleanliness + h.needs.happiness) / 400;
}
