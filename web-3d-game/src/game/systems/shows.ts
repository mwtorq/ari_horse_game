import type { GaitId } from "../gaits.ts";
import { horseReadyForShow, showScore } from "./horses.ts";
import type { HorseRecord, ShowKind } from "./types.ts";

export type ShowPhase = "idle" | "intro" | "running" | "result";

export type ShowSession = {
  kind: ShowKind;
  phase: ShowPhase;
  t: number;
  score: number;
  faults: number;
  message: string;
  /** Jumping: 0–1 timing meter */
  jumpMeter: number;
  jumpMeterDir: number;
  jumpWindow: boolean;
  jumpIndex: number;
  jumpCount: number;
  /** Dressage movement index */
  dressageStep: number;
  /** Barrel: which can 0–2 */
  barrelIndex: number;
  fastTurnReady: boolean;
  /** Race progress 0–1 */
  raceProgress: number;
};

export const DRESSAGE_MOVES = [
  "Collected Walk",
  "Collected Trot",
  "Collected Canter",
  "Passage",
  "Piaffe",
  "Pirouette",
] as const;

export const WEEKLY_SHOW_ROTATION: ShowKind[] = [
  "jumping",
  "dressage",
  "barrel",
  "racing",
];

export function createShow(kind: ShowKind): ShowSession {
  return {
    kind,
    phase: "intro",
    t: 0,
    score: 0,
    faults: 0,
    message: introText(kind),
    jumpMeter: 0.5,
    jumpMeterDir: 1,
    jumpWindow: false,
    jumpIndex: 0,
    jumpCount: 6,
    dressageStep: 0,
    barrelIndex: 0,
    fastTurnReady: false,
    raceProgress: 0,
  };
}

function introText(kind: ShowKind): string {
  switch (kind) {
    case "jumping":
      return "Jumping: guide the line — Space when the bar is in the green. Gallop locked.";
    case "dressage":
      return "Dressage: ride each movement (↑/↓ change collected gaits). Sprint locked.";
    case "barrel":
      return "Barrels: race the cloverleaf — press T for fast turn at each can.";
    case "racing":
      return "Racing: hold speed — ↑ for gallop, manage energy.";
  }
}

export function showAllowsGallop(kind: ShowKind): boolean {
  return kind !== "jumping" && kind !== "dressage";
}

export function showAllowsSprint(kind: ShowKind): boolean {
  // Sprint locked in jumping & dressage
  return kind === "barrel" || kind === "racing";
}

export function gaitAllowedInShow(kind: ShowKind, gait: GaitId): GaitId {
  if (kind === "jumping" && gait === "gallop") return "canter";
  if (kind === "dressage" && (gait === "gallop" || gait === "canter")) {
    // dressage uses collected canter as canter
    return gait === "gallop" ? "canter" : gait;
  }
  return gait;
}

export function tryStartShow(
  kind: ShowKind,
  horse: HorseRecord,
): { ok: true; session: ShowSession } | { ok: false; reason: string } {
  const ready = horseReadyForShow(horse);
  if (!ready.ok) return { ok: false, reason: ready.reason ?? "Horse not ready" };
  return { ok: true, session: createShow(kind) };
}

/** Per-frame show update; returns true when finished */
export function updateShow(
  s: ShowSession,
  dt: number,
  horse: HorseRecord,
  opts: {
    jumpPressed: boolean;
    fastTurnPressed: boolean;
    speed: number;
    gait: GaitId;
  },
): boolean {
  if (s.phase === "intro") {
    s.t += dt;
    if (s.t > 2.2) {
      s.phase = "running";
      s.t = 0;
      s.message = "Go!";
    }
    return false;
  }
  if (s.phase === "result") return true;
  if (s.phase !== "running") return false;

  s.t += dt;

  if (s.kind === "jumping") {
    s.jumpMeter += s.jumpMeterDir * dt * 1.35;
    if (s.jumpMeter > 1) {
      s.jumpMeter = 1;
      s.jumpMeterDir = -1;
    }
    if (s.jumpMeter < 0) {
      s.jumpMeter = 0;
      s.jumpMeterDir = 1;
    }
    s.jumpWindow = s.jumpMeter > 0.42 && s.jumpMeter < 0.72;
    if (opts.jumpPressed) {
      if (s.jumpWindow) {
        s.score += 12 + Math.round(horse.stats.jumping * 0.08);
        s.message = `Fence ${s.jumpIndex + 1} — clean!`;
      } else {
        s.faults += 1;
        s.score = Math.max(0, s.score - 6);
        s.message = "Rail down / early takeoff";
      }
      s.jumpIndex += 1;
      if (s.jumpIndex >= s.jumpCount) finish(s, horse);
    }
    // auto-advance slowly if stuck
    if (s.t > 90) finish(s, horse);
  } else if (s.kind === "dressage") {
    const stepTime = 4.5;
    const step = Math.min(DRESSAGE_MOVES.length - 1, Math.floor(s.t / stepTime));
    if (step !== s.dressageStep) {
      s.dressageStep = step;
      s.message = DRESSAGE_MOVES[step]!;
      // score based on calm gait choice
      const good =
        (step <= 1 && (opts.gait === "walk" || opts.gait === "trot")) ||
        (step === 2 && opts.gait === "canter") ||
        (step >= 3 && opts.gait !== "halt" && opts.gait !== "gallop");
      s.score += good ? 14 + Math.round(horse.stats.obedience * 0.06) : 4;
    }
    if (s.t > stepTime * DRESSAGE_MOVES.length) finish(s, horse);
  } else if (s.kind === "barrel") {
    s.fastTurnReady = true;
    if (opts.fastTurnPressed) {
      s.score += 16 + Math.round(horse.stats.turn * 0.1);
      s.barrelIndex += 1;
      s.message = `Barrel ${s.barrelIndex} — sharp turn!`;
      if (s.barrelIndex >= 3) finish(s, horse);
    }
    s.score += opts.speed * dt * 0.4;
    if (s.t > 60) finish(s, horse);
  } else if (s.kind === "racing") {
    s.raceProgress = Math.min(1, s.raceProgress + (opts.speed / 9) * dt * 0.12);
    s.score = Math.round(s.raceProgress * 80 + horse.stats.speed * 0.2);
    s.message = `Lap ${Math.floor(s.raceProgress * 100)}%`;
    if (s.raceProgress >= 1) finish(s, horse);
  }

  return false;
}

function finish(s: ShowSession, horse: HorseRecord) {
  s.phase = "result";
  const base = showScore(horse, s.kind);
  s.score = Math.round(s.score * 0.5 + base * 0.5 - s.faults * 5);
  s.message = `Final score ${s.score} · ${s.faults} faults`;
}

export function showRewards(score: number): { coins: number; xp: number } {
  return {
    coins: Math.max(10, Math.round(score * 0.45)),
    xp: Math.max(8, Math.round(score * 0.28)),
  };
}

export function placeForShow(kind: ShowKind): string {
  switch (kind) {
    case "jumping":
      return "jump_arena";
    case "dressage":
      return "dressage_arena";
    case "barrel":
      return "barrel_arena";
    case "racing":
      return "racetrack";
  }
}
