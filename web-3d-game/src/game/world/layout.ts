/**
 * Single source of truth for where everything sits on the map.
 * +X east, +Z south. Ranch core at origin.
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
  town: { x: -118, z: 24, r: 46 },
  townHomes: { x: -150, z: -44 },
  showGrounds: {
    // Farther south of the ranch so the ride out feels like a trip
    jump: { x: 24, z: 172 },
    dressage: { x: -24, z: 172 },
    barrel: { x: 66, z: 170 },
  },
  // Bigger oval — room to gallop a real lap (was rx:30 rz:13)
  racetrack: { x: 48, z: 238, rx: 56, rz: 28 },
  beach: { x: -70, z: 118 },
  oceanZ: 128,
  forest: { x: 95, z: -20, r: 30 },
  caves: { x: 128, z: 18 },
  mines: { x: 118, z: -70 },
  farms: {
    heather: { x: -80, z: -118 },
    arianna: { x: -118, z: -84 },
    liz: { x: -40, z: -142 },
  },
  farShows: {
    highland: { x: -330, z: -300, name: "Highland Classic" },
    riverside: { x: 290, z: 320, name: "Riverside Fairgrounds" },
  },
  /** northern mountain range begins south of this z */
  mountainsZ: -270,
} as const;

/** Open wilderness areas (no gates) — named on the HUD and the map, discovery grants XP */
export const WILDS: { id: string; name: string; rect: { x0: number; x1: number; z0: number; z1: number }; locale: "forest" | "beach" | "farm" }[] = [
  { id: "wild_mountains", name: "Blue Ridge Mountains", rect: { x0: -480, x1: 480, z0: -480, z1: -285 }, locale: "forest" },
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
  { kind: "circle", x: L.town.x, z: L.town.z, r: 56, fall: 14 },
  { kind: "segment", ax: -50, az: 22, bx: -72, bz: 24, w: 7, fall: 7 }, // town road
  { kind: "segment", ax: -72, az: 24, bx: L.town.x + 30, bz: L.town.z, w: 7, fall: 7 },
  { kind: "circle", x: L.farmStand.x, z: L.farmStand.z, r: 6, fall: 4 },
  { kind: "rect", x0: L.townHomes.x - 36, x1: L.townHomes.x + 36, z0: L.townHomes.z - 16, z1: L.townHomes.z + 17, fall: 10 },
  { kind: "segment", ax: L.town.x - 9, az: L.town.z - 26, bx: L.townHomes.x + 32, bz: L.townHomes.z, w: 6, fall: 6 },
  // Ranch yard paths (house ↔ barn ↔ arena) stay flat under dirt ribbons
  { kind: "segment", ax: L.house.x + 9, az: L.house.z, bx: -12.6, bz: -20.6, w: 5, fall: 5 },
  { kind: "segment", ax: -19, az: -21.4, bx: -4, bz: 10.5, w: 5, fall: 5 },
  { kind: "segment", ax: 0, az: 8, bx: 0, bz: L.arena.z, w: 7, fall: 6 },
  // South road → show grounds (extended after shows moved farther south)
  { kind: "segment", ax: 2, az: 46, bx: 8, bz: 100, w: 7, fall: 7 },
  { kind: "segment", ax: 8, az: 100, bx: 8, bz: 160, w: 7, fall: 7 },
  { kind: "segment", ax: 8, az: 160, bx: 20, bz: 185, w: 7, fall: 7 },
  { kind: "segment", ax: 8, az: 160, bx: L.showGrounds.jump.x, bz: L.showGrounds.jump.z, w: 6, fall: 6 },
  { kind: "segment", ax: 8, az: 160, bx: L.showGrounds.dressage.x, bz: L.showGrounds.dressage.z, w: 6, fall: 6 },
  { kind: "segment", ax: 20, az: 185, bx: L.showGrounds.barrel.x, bz: L.showGrounds.barrel.z, w: 6, fall: 6 },
  { kind: "segment", ax: 20, az: 185, bx: 40, bz: L.racetrack.z - L.racetrack.rz - 6, w: 6, fall: 6 },
  { kind: "rect", x0: -54, x1: 90, z0: 150, z1: 195, fall: 8 }, // show grounds
  { kind: "rect", x0: -20, x1: 116, z0: 200, z1: 278, fall: 8 }, // racetrack (enlarged oval)
  { kind: "circle", x: L.farms.heather.x, z: L.farms.heather.z, r: 14, fall: 6 },
  { kind: "circle", x: L.farms.arianna.x, z: L.farms.arianna.z, r: 14, fall: 6 },
  { kind: "circle", x: L.farms.liz.x, z: L.farms.liz.z, r: 14, fall: 6 },
  { kind: "circle", x: L.mines.x, z: L.mines.z, r: 12, fall: 6 },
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
  | "caves"
  | "mines";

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
    rect: { x0: -52, x1: 88, z0: 148, z1: 196 },
    gate: { ax: -6, az: 146, bx: 12, bz: 146 },
    requirement: "Open — ride or walk in",
    level: 1,
  },
  {
    id: "beach",
    name: "Silver Beach",
    rect: { x0: -120, x1: -25, z0: 100, z1: 150 },
    gate: { ax: -50, az: 98, bx: -30, bz: 98 },
    requirement: "Open — ride or walk in",
    level: 1,
  },
  {
    id: "north_farms",
    name: "North Farms",
    rect: { x0: -142, x1: -18, z0: -165, z1: -62 },
    gate: { ax: -82, az: -62, bx: -38, bz: -62 },
    requirement: "Open — ride or walk in",
    level: 1,
  },
  {
    id: "racetrack",
    name: "Bob’s Racetrack",
    rect: { x0: -16, x1: 112, z0: 202, z1: 274 },
    gate: { ax: 34, az: 201, bx: 62, bz: 201 },
    requirement: "Open — ride or walk in",
    level: 1,
  },
  {
    id: "forest",
    name: "Pine Forest",
    rect: { x0: 62, x1: 135, z0: -50, z1: 5 },
    gate: { ax: 60, az: -30, bx: 60, bz: -8 },
    requirement: "Open — ride or walk in",
    level: 1,
  },
  {
    id: "caves",
    name: "Echo Caves",
    rect: { x0: 110, x1: 145, z0: 5, z1: 35 },
    gate: { ax: 108, az: 8, bx: 108, bz: 30 },
    requirement: "Open — ride or walk in",
    level: 1,
  },
  {
    id: "mines",
    name: "Gem Mines",
    rect: { x0: 100, x1: 140, z0: -95, z1: -52 },
    gate: { ax: 100, az: -52, bx: 135, bz: -52 },
    requirement: "Open — ride or walk in",
    level: 1,
  },
];

/** Openings in the ranch perimeter fence (world coords along that side) */
export const RANCH_GAPS = {
  west: [17, 27] as [number, number], // z range → town road (gate opening on the dirt path)
  south: [-6, 12] as [number, number], // x range → show grounds / beach / track
  east: [-30, -8] as [number, number], // z range → forest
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
  { x: 160, z: -40, r: 28 },
  { x: 210, z: 90, r: 26 },
  { x: 280, z: -160, r: 30 },
  { x: -220, z: -80, r: 28 },
  { x: -280, z: 40, r: 26 },
  { x: -90, z: 200, r: 28 },
  { x: 40, z: 210, r: 26 },
  { x: -160, z: -200, r: 30 },
  { x: 120, z: -180, r: 26 },
  { x: -40, z: 260, r: 24 },
  { x: 200, z: 250, r: 28 },
  { x: 320, z: 40, r: 24 },
  { x: -320, z: -160, r: 26 },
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
  { id: "show_grounds", name: "Show Grounds", x: 8, z: L.showGrounds.jump.z - 18, region: "show_grounds" },
  { id: "beach", name: "Silver Beach", x: L.beach.x, z: L.beach.z - 6, region: "beach" },
  { id: "racetrack", name: "Bob’s Racetrack", x: L.racetrack.x, z: L.racetrack.z - L.racetrack.rz - 4, region: "racetrack" },
  { id: "north_farms", name: "North Farms", x: L.farms.heather.x, z: L.farms.heather.z + 4, region: "north_farms" },
  { id: "forest", name: "Pine Forest", x: L.forest.x - 10, z: L.forest.z, region: "forest" },
  { id: "caves", name: "Echo Caves", x: L.caves.x - 6, z: L.caves.z, region: "caves" },
  { id: "mines", name: "Gem Mines", x: L.mines.x, z: L.mines.z + 6, region: "mines" },
  { id: "wild_lake", name: "Mirror Pond", x: 250, z: -200 },
  { id: "wild_meadows", name: "Sweetgrass Meadows", x: 220, z: 40 },
  { id: "wild_prairie", name: "Wildflower Prairie", x: 240, z: 280 },
  { id: "wild_woods", name: "Whispering Woods", x: -280, z: -80 },
  { id: "wild_coast", name: "Sunset Coast", x: -200, z: 200 },
  { id: "wild_valley", name: "Hidden Valley", x: 20, z: 260 },
  { id: "wild_hills", name: "Lonesome Hills", x: -40, z: -200 },
  { id: "wild_mountains", name: "Blue Ridge Mountains", x: 0, z: -320 },
  { id: "wild_river", name: "Sunrise Ridge", x: 400, z: 80 },
];
