/** Discrete riding gaits — Up/Down step these; Left/Right steer */

export type GaitId = "halt" | "walk" | "trot" | "canter";

export const GAIT_LABEL: Record<GaitId, string> = {
  halt: "Halt",
  walk: "Walk",
  trot: "Trot",
  canter: "Canter",
};

/** Target horizontal speed (m/s) — paced for trail adventure, not arcade rush */
export const GAIT_SPEED: Record<GaitId, number> = {
  halt: 0,
  walk: 1.45,
  trot: 3.55,
  canter: 6.1,
};

export function stepGaitUp(g: GaitId): GaitId {
  if (g === "halt") return "walk";
  if (g === "walk") return "trot";
  if (g === "trot") return "canter";
  return "canter";
}

export function stepGaitDown(g: GaitId): GaitId {
  if (g === "canter") return "trot";
  if (g === "trot") return "walk";
  if (g === "walk") return "halt";
  return "halt";
}

export function isCanter(g: GaitId): boolean {
  return g === "canter";
}
