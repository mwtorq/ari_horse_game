/** Discrete riding gaits — ↑/↓ step these; ←/→ steer */

export type GaitId = "halt" | "walk" | "trot" | "canter" | "gallop";

export const GAIT_LABEL: Record<GaitId, string> = {
  halt: "Halt",
  walk: "Walk",
  trot: "Trot",
  canter: "Canter",
  gallop: "Gallop",
};

/** Target horizontal speed (m/s) — trail pacing with a true canter–gallop step */
export const GAIT_SPEED: Record<GaitId, number> = {
  halt: 0,
  walk: 1.45,
  trot: 3.4,
  canter: 5.6,
  gallop: 8.2,
};

export function stepGaitUp(g: GaitId): GaitId {
  if (g === "halt") return "walk";
  if (g === "walk") return "trot";
  if (g === "trot") return "canter";
  if (g === "canter") return "gallop";
  return "gallop";
}

export function stepGaitDown(g: GaitId): GaitId {
  if (g === "gallop") return "canter";
  if (g === "canter") return "trot";
  if (g === "trot") return "walk";
  if (g === "walk") return "halt";
  return "halt";
}

export function isCanter(g: GaitId): boolean {
  return g === "canter";
}

export function isGallop(g: GaitId): boolean {
  return g === "gallop";
}

export function isLeadGait(g: GaitId): boolean {
  return g === "canter" || g === "gallop";
}
