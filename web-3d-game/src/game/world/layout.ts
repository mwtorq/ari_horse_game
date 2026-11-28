/**
 * Hub-and-spoke world map (Steve sketch 2026-11-27).
 * +X east, +Z south. Your ranch stays near origin (west spoke); town is the hub.
 * Corrected corners: desert SW, tundra SE, busy city NE, underwater NW.
 * Spec: docs/world-map-guide.md — no on-map region labels in the 3D world.
 */
export const WORLD_HALF = 480;
/** Half-size of the original core map; the wilderness ring lies beyond it */
export const CORE_HALF = 150;
export const WATER_LEVEL = -0.35;

export type Pond = { x: number; z: number; r: number };

export const L = {
  barn: { x: 0, z: -8, w: 24, d: 30 },
  barnDoorZ: 7, // world z of barn front opening
  arena: { x: 0, z: 30, r: 15 },
  roundPen: { x: 20, z: -6, r: 8 },
  house: { x: -38, z: -22, yaw: 0 },
  plots: { x: -46, z: -36 },
  pasture: { x0: -40, x1: -16, z0: 2, z1: 17 },
  /** inside the barn, in the west back room (old hay room) */
  washRack: { x: -7.4, z: -18.6 },
  well: { x: -7, z: 11 },
  trough: { x: -10.5, z: 13 },
  /** hay stack in the east back room, next to the grain */
  hay: { x: 8.4, z: -14.6 },
  grain: { x: 7.5, z: -21 },
  tackRack: { x: -8, z: -18.6 },
  gardenWell: { x: -36.5, z: -36 },
  farmStand: { x: -46, z: 27 },
  trailerSpot: { x: 16, z: 14 },
  /** small fenced-off ponds; the only fresh water besides the ocean beach */
  ponds: [
    { x: -30, z: 42, r: 7 },
    { x: 250, z: -220, r: 26 },
    { x: 240, z: 40, r: 15 },
    { x: -40, z: 300, r: 17 },
    { x: -330, z: -120, r: 14 },
  ],
  orchard: { x: 28, z: -36 },
  meadow: { x: 36, z: 8 },
  xc: { x: 34, z: 40 },
  ranchFence: 55,
  /**
   * Hub town — east of your farm so the ranch reads as the west spoke.
   * Large radius: all shops sit on a roomy ring with no stacking.
   */
  town: { x: 118, z: 12, r: 64 },
  townHomes: { x: 118, z: -70 },
  /** Show grounds #1 — east / NE of town toward busy city (jumping + dressage) */
  showGrounds: {
    jump: { x: 248, z: -40 },
    dressage: { x: 248, z: 20 },
    /** barrel racing sits with the racetrack on the west spoke (near desert SW) */
    barrel: { x: -72, z: 118 },
  },
  /** Bigger smoother oval west of town (between ranch and desert SW) */
  racetrack: { x: -48, z: 168, rx: 78, rz: 40 },
  /** Silver Beach spur near the south-west coast (pier / umbrellas) */
  beach: { x: -90, z: 210 },
  oceanZ: 250,
  /** Normal forest — NNW of town, between hub and underwater city (NW) */
  forest: { x: 40, z: -130, r: 38 },
  /** Dark forest — NE of town, toward busy city */
  darkForest: { x: 210, z: -90, r: 36 },
  /** Secret cave near normal forest → underwater city (NW) */
  caves: { x: -40, z: -195 },
  /** Mine — between town and dark forest (NE approach) */
  mines: { x: 190, z: -35 },
  /** Corner biomes (Steve correction: SW / SE / NE / NW) */
  desert: { x: -320, z: 300, r: 95 },
  tundra: { x: 320, z: 310, r: 90 },
  busyCity: { x: 340, z: -280, r: 88 },
  /** Underwater city/town — NW corner */
  underwater: { x: -180, z: -340, r: 72 },
  farms: {
    heather: { x: 40, z: -95 },
    arianna: { x: 175, z: -95 },
    liz: { x: 60, z: 85 },
    /** fourth neighbor spoke (scenic) */
    willow: { x: 175, z: 85 },
  },
  farShows: {
    highland: { x: -330, z: 280, name: "Highland Classic" },
    riverside: { x: 300, z: -300, name: "Riverside Fairgrounds" },
  },
  /** northern mountain range begins north of this z */
  mountainsZ: -400,
} as const;

/** Open wilderness areas (no gates) — named on the HUD and the map, discovery grants XP */
export const WILDS: { id: string; name: string; rect: { x0: number; x1: number; z0: number; z1: number }; locale: "forest" | "beach" | "farm" }[] = [
  { id: "wild_mountains", name: "Blue Ridge Mountains", rect: { x0: -480, x1: 480, z0: -480, z1: -400 }, locale: "forest" },
  { id: "wild_lake", name: "Mirror Pond", rect: { x0: 165, x1: 335, z0: -285, z1: -140 }, locale: "forest" },
  { id: "wild_river", name: "Sunrise Ridge", rect: { x0: 340, x1: 480, z0: -285, z1: 480 }, locale: "forest" },
  { id: "wild_woods", name: "Whispering Woods", rect: { x0: -480, x1: -228, z0: -285, z1: 20 }, locale: "forest" },
  { id: "wild_prairie", name: "Wildflower Prairie", rect: { x0: 150, x1: 340, z0: 150, z1: 480 }, locale: "farm" },
  { id: "wild_meadows", name: "Sweetgrass Meadows", rect: { x0: 150, x1: 340, z0: -140, z1: 150 }, locale: "farm" },
  { id: "wild_coast", name: "Sunset Coast", rect: { x0: -480, x1: -130, z0: 90, z1: 480 }, locale: "beach" },
  { id: "wild_valley", name: "Hidden Valley", rect: { x0: -200, x1: 150, z0: 150, z1: 480 }, locale: "farm" },
  { id: "wild_hills", name: "Lonesome Hills", rect: { x0: -200, x1: 165, z0: -285, z1: -150 }, locale: "forest" },
];

/** Flat build pads (height forced to 0 inside, smooth falloff outside) */
export type FlatZone =
  | { kind: "circle"; x: number; z: number; r: number; fall: number }
  | { kind: "rect"; x0: number; x1: number; z0: number; z1: number; fall: number }
  | { kind: "segment"; ax: number; az: number; bx: number; bz: number; w: number; fall: number };

export const FLAT_ZONES: FlatZone[] = [
  { kind: "rect", x0: -60, x1: 60, z0: -60, z1: 60, fall: 0 }, // ranch is gently flat (see shaping below)
];

export const BUILD_PADS: FlatZone[] = [
  { kind: "rect", x0: -18, x1: 22, z0: -26, z1: 18, fall: 6 }, // barn yard + round-pen corner
  // Rectangular home arena footing (34×26) — use a rect pad so corners stay flat (circle left corners skewed)
  { kind: "rect", x0: L.arena.x - 20, x1: L.arena.x + 20, z0: L.arena.z - 16, z1: L.arena.z + 16, fall: 6 },
  { kind: "circle", x: L.roundPen.x, z: L.roundPen.z, r: 12, fall: 5 },
  { kind: "circle", x: L.house.x, z: L.house.z, r: 13, fall: 6 },
  { kind: "circle", x: L.plots.x, z: L.plots.z, r: 8, fall: 5 },
  { kind: "rect", x0: -42, x1: -12, z0: 0, z1: 22, fall: 5 },
  { kind: "circle", x: L.meadow.x, z: L.meadow.z, r: 16, fall: 6 },
  { kind: "circle", x: L.orchard.x, z: L.orchard.z, r: 13, fall: 6 },
  { kind: "circle", x: L.xc.x, z: L.xc.z, r: 15, fall: 6 },
  { kind: "circle", x: L.town.x, z: L.town.z, r: 72, fall: 16 },
  // Ranch → town road (east)
  { kind: "segment", ax: 40, az: 18, bx: 70, bz: 14, w: 7, fall: 7 },
  { kind: "segment", ax: 70, az: 14, bx: L.town.x - 40, bz: L.town.z, w: 7, fall: 7 },
  { kind: "circle", x: L.farmStand.x, z: L.farmStand.z, r: 6, fall: 4 },
  { kind: "rect", x0: L.townHomes.x - 40, x1: L.townHomes.x + 40, z0: L.townHomes.z - 18, z1: L.townHomes.z + 18, fall: 10 },
  { kind: "segment", ax: L.town.x, az: L.town.z - 40, bx: L.townHomes.x, bz: L.townHomes.z + 14, w: 6, fall: 6 },
  // Ranch yard paths (house ↔ barn ↔ arena) stay flat under dirt ribbons
  { kind: "segment", ax: L.house.x + 9, az: L.house.z, bx: -12.6, bz: -20.6, w: 5, fall: 5 },
  { kind: "segment", ax: -19, az: -21.4, bx: -4, bz: 10.5, w: 5, fall: 5 },
  { kind: "segment", ax: 0, az: 8, bx: 0, bz: L.arena.z, w: 7, fall: 6 },
  // West road → racetrack + barrel
  { kind: "segment", ax: -40, az: 40, bx: -55, bz: 100, w: 7, fall: 7 },
  { kind: "segment", ax: -55, az: 100, bx: L.showGrounds.barrel.x, bz: L.showGrounds.barrel.z, w: 6, fall: 6 },
  { kind: "segment", ax: -55, az: 100, bx: L.racetrack.x, bz: L.racetrack.z - L.racetrack.rz - 8, w: 7, fall: 7 },
  // East / NE road → show grounds (toward busy city)
  { kind: "segment", ax: L.town.x + 40, az: L.town.z, bx: 200, bz: -10, w: 7, fall: 7 },
  { kind: "segment", ax: 200, az: -10, bx: L.showGrounds.jump.x, bz: L.showGrounds.jump.z, w: 6, fall: 6 },
  { kind: "segment", ax: 200, az: -10, bx: L.showGrounds.dressage.x, bz: L.showGrounds.dressage.z, w: 6, fall: 6 },
  { kind: "rect", x0: 210, x1: 290, z0: -75, z1: 55, fall: 10 }, // show grounds
  { kind: "rect", x0: -140, x1: 40, z0: 110, z1: 230, fall: 10 }, // racetrack pad
  { kind: "circle", x: L.farms.heather.x, z: L.farms.heather.z, r: 14, fall: 6 },
  { kind: "circle", x: L.farms.arianna.x, z: L.farms.arianna.z, r: 14, fall: 6 },
  { kind: "circle", x: L.farms.liz.x, z: L.farms.liz.z, r: 14, fall: 6 },
  { kind: "circle", x: L.farms.willow.x, z: L.farms.willow.z, r: 14, fall: 6 },
  { kind: "circle", x: L.mines.x, z: L.mines.z, r: 14, fall: 6 },
  { kind: "circle", x: L.caves.x, z: L.caves.z, r: 14, fall: 6 },
  { kind: "circle", x: L.forest.x, z: L.forest.z, r: L.forest.r + 4, fall: 8 },
  { kind: "circle", x: L.darkForest.x, z: L.darkForest.z, r: L.darkForest.r + 4, fall: 8 },
  { kind: "circle", x: L.busyCity.x, z: L.busyCity.z, r: L.busyCity.r + 8, fall: 20 },
  { kind: "circle", x: L.desert.x, z: L.desert.z, r: 40, fall: 30 },
  { kind: "circle", x: L.tundra.x, z: L.tundra.z, r: 40, fall: 30 },
  { kind: "circle", x: L.underwater.x, z: L.underwater.z, r: L.underwater.r + 10, fall: 24 },
  { kind: "circle", x: L.farShows.highland.x, z: L.farShows.highland.z, r: 30, fall: 36 },
  { kind: "circle", x: L.farShows.riverside.x, z: L.farShows.riverside.z, r: 30, fall: 30 },
];

/** Named regions — free to ride/walk into from level 1; fast travel still needs discovery */
export type RegionId =
  | "show_grounds"
  | "beach"
  | "racetrack"
  | "north_farms"
  | "forest"
  | "dark_forest"
  | "caves"
  | "mines"
  | "desert"
  | "tundra"
  | "busy_city"
  | "underwater";

export type RegionDef = {
  id: RegionId;
  name: string;
  /** Area bounds used for discovery / map labels */
  rect: { x0: number; x1: number; z0: number; z1: number };
  /** Former gate segment (kept for map landmarks; barriers stay open) */
  gate: { ax: number; az: number; bx: number; bz: number };
  requirement: string;
  /** Minimum level to visit on foot/horse — all open at 1 */
  level: number;
};

export const REGIONS: RegionDef[] = [
  {
    id: "show_grounds",
    name: "Show Grounds",
    rect: { x0: 210, x1: 290, z0: -75, z1: 55 },
    gate: { ax: 200, az: -20, bx: 200, bz: 10 },
    requirement: "Open — ride or walk in",
    level: 1,
  },
  {
    id: "beach",
    name: "Silver Beach",
    rect: { x0: -160, x1: -40, z0: 180, z1: 260 },
    gate: { ax: -100, az: 175, bx: -60, bz: 175 },
    requirement: "Open — ride or walk in",
    level: 1,
  },
  {
    id: "north_farms",
    name: "Neighbor Farms",
    rect: { x0: 20, x1: 200, z0: -120, z1: 100 },
    gate: { ax: 80, az: -40, bx: 100, bz: -40 },
    requirement: "Open — ride or walk in",
    level: 1,
  },
  {
    id: "racetrack",
    name: "Bob’s Racetrack",
    rect: { x0: -140, x1: 40, z0: 110, z1: 230 },
    gate: { ax: -70, az: 108, bx: -20, bz: 108 },
    requirement: "Open — ride or walk in",
    level: 1,
  },
  {
    id: "forest",
    name: "Pine Forest",
    rect: { x0: -10, x1: 90, z0: -175, z1: -85 },
    gate: { ax: 20, az: -80, bx: 55, bz: -80 },
    requirement: "Open — ride or walk in",
    level: 1,
  },
  {
    id: "dark_forest",
    name: "Dark Forest",
    rect: { x0: 160, x1: 260, z0: -135, z1: -45 },
    gate: { ax: 175, az: -40, bx: 210, bz: -40 },
    requirement: "Open — ride or walk in",
    level: 1,
  },
  {
    id: "caves",
    name: "Secret Cave",
    rect: { x0: -75, x1: -5, z0: -230, z1: -160 },
    gate: { ax: -55, az: -170, bx: -25, bz: -170 },
    requirement: "Open — ride or walk in",
    level: 1,
  },
  {
    id: "mines",
    name: "Gem Mines",
    rect: { x0: 155, x1: 225, z0: -65, z1: -5 },
    gate: { ax: 165, az: -5, bx: 205, bz: -5 },
    requirement: "Open — ride or walk in",
    level: 1,
  },
  {
    id: "desert",
    name: "Sunstone Desert",
    rect: { x0: -420, x1: -220, z0: 200, z1: 400 },
    gate: { ax: -200, az: 280, bx: -200, bz: 320 },
    requirement: "Open — ride or walk in",
    level: 1,
  },
  {
    id: "tundra",
    name: "Frostpine Tundra",
    rect: { x0: 220, x1: 420, z0: 210, z1: 410 },
    gate: { ax: 200, az: 280, bx: 200, bz: 320 },
    requirement: "Open — ride or walk in",
    level: 1,
  },
  {
    id: "busy_city",
    name: "Harbor City",
    rect: { x0: 250, x1: 430, z0: -380, z1: -190 },
    gate: { ax: 240, az: -280, bx: 240, bz: -240 },
    requirement: "Open — ride or walk in",
    level: 1,
  },
  {
    id: "underwater",
    name: "Underwater City",
    rect: { x0: -260, x1: -100, z0: -430, z1: -270 },
    gate: { ax: -200, az: -260, bx: -160, bz: -260 },
    requirement: "Cave passage or scuba",
    level: 1,
  },
];

/** Openings in the ranch perimeter fence (world coords along that side) */
export const RANCH_GAPS = {
  /** east gap → town road */
  east: [8, 22] as [number, number],
  south: [-6, 12] as [number, number], // x range → beach / track spur
  west: [17, 27] as [number, number], // z range (legacy west gate kept for pasture trails)
  north: [-58, -38] as [number, number], // x range → north farms
};

/** Depth-weight 0…1 of the pond basin at (x, z) — 1 in the middle, 0 on dry land */
export function pondK(x: number, z: number): number {
  let k = 0;
  for (const p of L.ponds as readonly Pond[]) {
    const d = Math.hypot(x - p.x, z - p.z);
    if (d > p.r * 1.3) continue;
    const t = Math.min(1, Math.max(0, (p.r - d) / (p.r * 0.45)));
    k = Math.max(k, t * t * (3 - 2 * t));
  }
  return k;
}

/** Quiet rural meadows where wild herds graze — all well outside the ranch fence */
export const WILD_SPOTS: { x: number; z: number; r: number }[] = [
  { x: 95, z: 55, r: 26 },
  { x: 200, z: -40, r: 28 },
  { x: 210, z: 90, r: 26 },
  { x: 280, z: -160, r: 30 },
  { x: -220, z: -80, r: 28 },
  { x: -280, z: 40, r: 26 },
  { x: -90, z: 200, r: 28 },
  { x: 40, z: 210, r: 26 },
  { x: -160, z: -200, r: 30 },
  { x: 120, z: -200, r: 26 },
  { x: -40, z: 260, r: 24 },
  { x: 200, z: 250, r: 28 },
  { x: 320, z: 40, r: 24 },
  { x: -320, z: -160, r: 26 },
];

/** Mer-horse wild homes — underwater only */
export const MER_WILD_SPOTS: { x: number; z: number; r: number }[] = [
  { x: L.underwater.x - 20, z: L.underwater.z + 10, r: 22 },
  { x: L.underwater.x + 25, z: L.underwater.z - 15, r: 20 },
  { x: L.underwater.x + 5, z: L.underwater.z + 30, r: 18 },
];

/** Places you can fast-travel to after discovering them by riding/walking there */
export type FastTravelSpot = {
  id: string;
  name: string;
  x: number;
  z: number;
  /** optional region tag (for map grouping; visit is always open at level 1) */
  region?: RegionId;
  /** always available from the start (no discovery needed) */
  starter?: boolean;
};

export const FAST_TRAVEL: FastTravelSpot[] = [
  { id: "house", name: "Farmhouse", x: L.house.x + 8, z: L.house.z + 6, starter: true },
  { id: "barn", name: "Barn yard", x: 2, z: 12, starter: true },
  { id: "town", name: "Willow Creek Town", x: L.town.x, z: L.town.z + 10 },
  { id: "show_grounds", name: "Show Grounds", x: L.showGrounds.jump.x - 20, z: L.showGrounds.jump.z, region: "show_grounds" },
  { id: "beach", name: "Silver Beach", x: L.beach.x, z: L.beach.z - 6, region: "beach" },
  { id: "racetrack", name: "Bob’s Racetrack", x: L.racetrack.x, z: L.racetrack.z - L.racetrack.rz - 4, region: "racetrack" },
  { id: "north_farms", name: "Neighbor Farms", x: L.farms.heather.x, z: L.farms.heather.z + 4, region: "north_farms" },
  { id: "forest", name: "Pine Forest", x: L.forest.x - 10, z: L.forest.z, region: "forest" },
  { id: "dark_forest", name: "Dark Forest", x: L.darkForest.x, z: L.darkForest.z - 10, region: "dark_forest" },
  { id: "caves", name: "Secret Cave", x: L.caves.x - 6, z: L.caves.z, region: "caves" },
  { id: "mines", name: "Gem Mines", x: L.mines.x, z: L.mines.z + 6, region: "mines" },
  { id: "desert", name: "Sunstone Desert", x: L.desert.x + 40, z: L.desert.z - 40, region: "desert" },
  { id: "tundra", name: "Frostpine Tundra", x: L.tundra.x - 40, z: L.tundra.z - 40, region: "tundra" },
  { id: "busy_city", name: "Harbor City", x: L.busyCity.x - 40, z: L.busyCity.z + 40, region: "busy_city" },
  { id: "underwater", name: "Underwater City", x: L.underwater.x + 20, z: L.underwater.z + 20, region: "underwater" },
  { id: "wild_lake", name: "Mirror Pond", x: 250, z: -200 },
  { id: "wild_meadows", name: "Sweetgrass Meadows", x: 220, z: 40 },
  { id: "wild_prairie", name: "Wildflower Prairie", x: 240, z: 280 },
  { id: "wild_woods", name: "Whispering Woods", x: -280, z: -80 },
  { id: "wild_coast", name: "Sunset Coast", x: -200, z: 200 },
  { id: "wild_valley", name: "Hidden Valley", x: 20, z: 260 },
  { id: "wild_hills", name: "Lonesome Hills", x: -40, z: -200 },
  { id: "wild_mountains", name: "Blue Ridge Mountains", x: 0, z: -420 },
  { id: "wild_river", name: "Sunrise Ridge", x: 400, z: 80 },
];

/** True inside the busy-city footprint (no beach along this stretch) */
export function inBusyCity(x: number, z: number): boolean {
  return Math.hypot(x - L.busyCity.x, z - L.busyCity.z) < L.busyCity.r + 30;
}

/** Perimeter beach mask — all edges except busy city NE */
export function beachEdgeK(x: number, z: number): number {
  if (inBusyCity(x, z)) return 0;
  const half = WORLD_HALF - 8;
  const edge = Math.max(
    Math.max(0, Math.abs(x) - (half - 55)) / 55,
    Math.max(0, Math.abs(z) - (half - 55)) / 55,
  );
  // Also deepen the south-west Silver Beach cove
  const cove = Math.max(0, 1 - Math.hypot(x - L.beach.x, z - (L.oceanZ + 20)) / 90);
  return Math.min(1, Math.max(edge * edge, cove * 0.85));
}

/** Underwater city lagoon depth weight */
export function underwaterK(x: number, z: number): number {
  const d = Math.hypot(x - L.underwater.x, z - L.underwater.z);
  if (d > L.underwater.r * 1.35) return 0;
  const t = Math.min(1, Math.max(0, (L.underwater.r - d) / (L.underwater.r * 0.55)));
  return t * t * (3 - 2 * t);
}
