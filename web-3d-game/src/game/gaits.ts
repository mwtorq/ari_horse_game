/** Discrete riding gaits — arrows step these, physics chase the target speed */

export type GaitId = "halt" | "walk" | "trot" | "canter_left" | "canter_right";

export type CanterLead = "left" | "right" | null;

export const GAIT_LABEL: Record<GaitId, string> = {
  halt: "Halt",
  walk: "Walk",
  trot: "Trot",
  canter_left: "Canter · Left lead",
  canter_right: "Canter · Right lead",
};

/** Target horizontal speed (m/s) for each gait */
export const GAIT_SPEED: Record<GaitId, number> = {
  halt: 0,
  walk: 1.65,
  trot: 4.1,
  canter_left: 7.2,
  canter_right: 7.2,
};

/** Force used to chase the gait target */
export const GAIT_DRIVE: Record<GaitId, number> = {
  halt: 0,
  walk: 32,
  trot: 48,
  canter_left: 62,
  canter_right: 62,
};

const STEP_UP: Record<GaitId, GaitId> = {
  halt: "walk",
  walk: "trot",
  trot: "trot",
  canter_left: "canter_left",
  canter_right: "canter_right",
};

const STEP_DOWN: Record<GaitId, GaitId> = {
  halt: "halt",
  walk: "halt",
  trot: "walk",
  canter_left: "trot",
  canter_right: "trot",
};

export function stepGaitUp(g: GaitId): GaitId {
  return STEP_UP[g];
}

export function stepGaitDown(g: GaitId): GaitId {
  return STEP_DOWN[g];
}

export function canterLead(g: GaitId): CanterLead {
  if (g === "canter_left") return "left";
  if (g === "canter_right") return "right";
  return null;
}

export function isCanter(g: GaitId): boolean {
  return g === "canter_left" || g === "canter_right";
}
