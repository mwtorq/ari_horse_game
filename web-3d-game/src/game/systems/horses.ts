import type { HorseNeeds, HorseRecord, HorseStats, ShowKind } from "./types.ts";

export function defaultNeeds(): HorseNeeds {
  return { hunger: 55, thirst: 55, cleanliness: 70, energy: 80, happiness: 70 };
}

export function defaultStats(bias?: Partial<HorseStats>): HorseStats {
  const specialty = {
    jumping: 40,
    dressage: 40,
    barrel: 40,
    racing: 40,
    ...(bias?.specialty ?? {}),
  };
  return {
    jumping: bias?.jumping ?? 45,
    speed: bias?.speed ?? 45,
    turn: bias?.turn ?? 45,
    obedience: bias?.obedience ?? 50,
    calmness: bias?.calmness ?? 50,
    specialty,
  };
}

export function createStarterHorse(): HorseRecord {
  return {
    id: "lychee",
    name: "Lychee",
    coat: "lychee",
    breed: "arabian",
    stats: defaultStats({
      jumping: 52,
      speed: 55,
      turn: 58,
      obedience: 60,
      calmness: 62,
      specialty: { jumping: 55, dressage: 60, barrel: 50, racing: 48 },
    }),
    needs: defaultNeeds(),
    stallIndex: 0,
    owned: true,
    wild: false,
    inPasture: false,
    bonded: 40,
  };
}

export function createWildHorse(i: number): HorseRecord {
  const coats = ["bay", "chestnut", "palomino", "dappleGrey", "buckskin", "paint", "black"];
  const specialties: ShowKind[] = ["jumping", "dressage", "barrel", "racing"];
  const focus = specialties[i % 4]!;
  const specialty = { jumping: 35, dressage: 35, barrel: 35, racing: 35 };
  specialty[focus] = 70;
  return {
    id: `wild_${i}`,
    name: ["Maple", "Storm", "Clover", "Pepper", "Sunny", "Ash"][i % 6]!,
    coat: coats[i % coats.length]!,
    breed: ["morgan", "quarter", "thoroughbred", "arabian", "paint"][i % 5]!,
    stats: defaultStats({
      jumping: 35 + (i % 5) * 8,
      speed: 40 + (i % 4) * 10,
      turn: 40 + (i % 3) * 12,
      obedience: 25 + (i % 5) * 5,
      calmness: 30 + (i % 6) * 6,
      specialty,
    }),
    needs: { hunger: 40, thirst: 40, cleanliness: 40, energy: 70, happiness: 50 },
    stallIndex: null,
    owned: false,
    wild: true,
    inPasture: true,
    bonded: 0,
  };
}

export function createShopHorse(tier: number): HorseRecord {
  const names = ["Comet", "Velvet", "Ridge", "Pearl", "Echo"];
  return {
    id: `shop_${tier}_${Date.now()}`,
    name: names[tier % names.length]!,
    coat: ["palomino", "bay", "lychee", "black", "chestnut"][tier % 5]!,
    breed: ["thoroughbred", "arabian", "quarter", "morgan", "paint"][tier % 5]!,
    stats: defaultStats({
      jumping: 50 + tier * 8,
      speed: 50 + tier * 9,
      turn: 48 + tier * 7,
      obedience: 45 + tier * 6,
      calmness: 45 + tier * 5,
      specialty: {
        jumping: 40 + tier * 10,
        dressage: 40 + tier * 8,
        barrel: 40 + tier * 9,
        racing: 40 + tier * 11,
      },
    }),
    needs: defaultNeeds(),
    stallIndex: null,
    owned: false,
    wild: false,
    inPasture: false,
    bonded: 10,
  };
}

/** Decay needs over game time (call with game-hours elapsed) */
export function tickNeeds(h: HorseRecord, gameHours: number, inPasture: boolean) {
  if (!h.owned) return;
  const rate = inPasture ? 0.7 : 1;
  h.needs.hunger = clamp(h.needs.hunger - 3.2 * gameHours * rate, 0, 100);
  h.needs.thirst = clamp(h.needs.thirst - 4.0 * gameHours * rate, 0, 100);
  h.needs.cleanliness = clamp(h.needs.cleanliness - 1.5 * gameHours, 0, 100);
  if (inPasture) {
    h.needs.happiness = clamp(h.needs.happiness + 1.2 * gameHours, 0, 100);
    h.needs.energy = clamp(h.needs.energy + 2.0 * gameHours, 0, 100);
  } else {
    h.needs.energy = clamp(h.needs.energy + 0.8 * gameHours, 0, 100);
  }
  if (h.needs.hunger < 25 || h.needs.thirst < 25) {
    h.needs.happiness = clamp(h.needs.happiness - 4 * gameHours, 0, 100);
    h.needs.energy = clamp(h.needs.energy - 3 * gameHours, 0, 100);
  }
}

export function feedHorse(h: HorseRecord, quality: "grain" | "hay" | "treat" | "special") {
  const add =
    quality === "grain" ? 28 : quality === "hay" ? 18 : quality === "treat" ? 12 : 40;
  h.needs.hunger = clamp(h.needs.hunger + add, 0, 100);
  h.needs.happiness = clamp(h.needs.happiness + (quality === "treat" ? 8 : 4), 0, 100);
  if (quality === "hay") h.stats.speed = Math.min(99, h.stats.speed + 0.15);
  if (quality === "special") {
    h.needs.energy = clamp(h.needs.energy + 15, 0, 100);
    h.stats.speed = Math.min(99, h.stats.speed + 0.4);
  }
}

export function waterHorse(h: HorseRecord, special = false) {
  h.needs.thirst = clamp(h.needs.thirst + (special ? 45 : 35), 0, 100);
  h.needs.happiness = clamp(h.needs.happiness + (special ? 6 : 3), 0, 100);
  if (special) h.stats.calmness = Math.min(99, h.stats.calmness + 0.3);
}

export function brushHorse(h: HorseRecord) {
  h.needs.cleanliness = clamp(h.needs.cleanliness + 22, 0, 100);
  h.needs.happiness = clamp(h.needs.happiness + 6, 0, 100);
  h.bonded = clamp(h.bonded + 2, 0, 100);
}

export function washHorse(h: HorseRecord) {
  h.needs.cleanliness = clamp(h.needs.cleanliness + 40, 0, 100);
  h.needs.happiness = clamp(h.needs.happiness + 10, 0, 100);
  h.bonded = clamp(h.bonded + 3, 0, 100);
}

export function firstEmptyStall(horses: HorseRecord[]): number | null {
  const used = new Set(horses.filter((h) => h.owned && h.stallIndex !== null).map((h) => h.stallIndex));
  for (let i = 0; i < 5; i++) if (!used.has(i)) return i;
  return null;
}

export function horseReadyForShow(h: HorseRecord): { ok: boolean; reason?: string } {
  if (h.needs.hunger < 35) return { ok: false, reason: "Horse is too hungry — feed first" };
  if (h.needs.thirst < 35) return { ok: false, reason: "Horse is thirsty — water first" };
  if (h.needs.energy < 25) return { ok: false, reason: "Horse is exhausted" };
  return { ok: true };
}

export function raceScore(h: HorseRecord): number {
  const s = h.stats;
  const base = s.speed * 0.5 + s.specialty.racing * 0.25 + s.obedience * 0.15 + h.needs.energy * 0.1;
  return Math.round(base);
}

export function showScore(h: HorseRecord, kind: ShowKind): number {
  if (kind === "racing") return raceScore(h);
  const s = h.stats;
  const base =
    kind === "jumping"
      ? s.jumping * 0.45 + s.obedience * 0.25 + s.calmness * 0.15 + s.specialty.jumping * 0.15
      : kind === "dressage"
        ? s.obedience * 0.35 + s.calmness * 0.3 + s.turn * 0.15 + s.specialty.dressage * 0.2
        : s.turn * 0.4 + s.speed * 0.3 + s.obedience * 0.15 + s.specialty.barrel * 0.15;
  const care =
    (h.needs.hunger + h.needs.thirst + h.needs.cleanliness + h.needs.happiness) / 400;
  return Math.round(base * (0.75 + care * 0.5));
}

function clamp(v: number, a: number, b: number) {
  return Math.max(a, Math.min(b, v));
}
