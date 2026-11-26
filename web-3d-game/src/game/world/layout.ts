/**
 * Single source of truth for where everything sits on the map.
 * +X east, +Z south. Ranch core at origin.
 */
export const WORLD_HALF = 480;
/** Half-size of the original core map; the wilderness ring lies beyond it */
export const CORE_HALF = 150;
export const WATER_LEVEL = -0.35;

export const L = {
  barn: { x: 0, z: -8, w: 24, d: 30 },
  barnDoorZ: 7, // world z of barn front opening
  arena: { x: 0, z: 30, r: 15 },
  roundPen: { x: 20, z: -6, r: 8 },
  house: { x: -38, z: -22, yaw: 0 },
  plots: { x: -46, z: -36 },
  pasture: { x0: -40, x1: -14, z0: 2, z1: 20 },
  washRack: { x: 10, z: 12 },
  well: { x: -7, z: 11 },
  trough: { x: -10.5, z: 13 },
  hay: { x: -9, z: -21 },
  grain: { x: 7.5, z: -21 },
  tackRack: { x: -8, z: -18.6 },
  trailerSpot: { x: 16, z: 14 },
  creek: { x: -30, z: 40 },
  orchard: { x: 28, z: -36 },
  meadow: { x: 36, z: 8 },
  xc: { x: 34, z: 40 },
  ranchFence: 55,
  town: { x: -160, z: 30, r: 46 },
  townHomes: { x: -186, z: -48 },
  showGrounds: {
    jump: { x: 24, z: 82 },
    dressage: { x: -24, z: 82 },
    barrel: { x: 66, z: 80 },
  },
  racetrack: { x: 40, z: 122, rx: 30, rz: 13 },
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
  lake: { x: 250, z: -220, r: 70 },
  /** river centerline x at a given z: x + sin(z*k1)*a1 + sin(z*k2+1)*a2 */
  river: { x: 385, k1: 0.011, a1: 24, k2: 0.027, a2: 7 },
  /** northern mountain range begins south of this z */
  mountainsZ: -270,
} as const;

export function riverX(z: number) {
  const r = L.river;
  return r.x + Math.sin(z * r.k1) * r.a1 + Math.sin(z * r.k2 + 1) * r.a2;
}

/** Open wilderness areas (no gates) — named on the HUD and the map, discovery grants XP */
export const WILDS: { id: string; name: string; rect: { x0: number; x1: number; z0: number; z1: number }; locale: "forest" | "beach" | "farm" }[] = [
  { id: "wild_mountains", name: "Blue Ridge Mountains", rect: { x0: -480, x1: 480, z0: -480, z1: -285 }, locale: "forest" },
  { id: "wild_lake", name: "Mirror Lake", rect: { x0: 165, x1: 335, z0: -285, z1: -140 }, locale: "forest" },
  { id: "wild_river", name: "Rushing River Valley", rect: { x0: 340, x1: 480, z0: -285, z1: 480 }, locale: "forest" },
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
  { kind: "rect", x0: -18, x1: 18, z0: -26, z1: 18, fall: 6 }, // barn yard
  { kind: "circle", x: L.arena.x, z: L.arena.z, r: 18, fall: 6 },
  { kind: "circle", x: L.roundPen.x, z: L.roundPen.z, r: 10, fall: 5 },
  { kind: "circle", x: L.house.x, z: L.house.z, r: 13, fall: 6 },
  { kind: "circle", x: L.plots.x, z: L.plots.z, r: 8, fall: 5 },
  { kind: "rect", x0: -42, x1: -12, z0: 0, z1: 22, fall: 5 },
  { kind: "circle", x: L.meadow.x, z: L.meadow.z, r: 16, fall: 6 },
  { kind: "circle", x: L.orchard.x, z: L.orchard.z, r: 13, fall: 6 },
  { kind: "circle", x: L.xc.x, z: L.xc.z, r: 15, fall: 6 },
  { kind: "circle", x: L.town.x, z: L.town.z, r: 56, fall: 14 },
  { kind: "segment", ax: -50, az: 20, bx: -70, bz: 38, w: 6, fall: 6 }, // town road
  { kind: "segment", ax: -70, az: 38, bx: -100, bz: 34, w: 6, fall: 6 },
  { kind: "segment", ax: -100, az: 34, bx: -130, bz: 30, w: 6, fall: 6 },
  { kind: "rect", x0: L.townHomes.x - 36, x1: L.townHomes.x + 36, z0: L.townHomes.z - 16, z1: L.townHomes.z + 17, fall: 10 },
  { kind: "segment", ax: L.town.x - 9, az: L.town.z - 26, bx: L.townHomes.x + 8, bz: L.townHomes.z, w: 6, fall: 6 },
  { kind: "segment", ax: 2, az: 50, bx: 10, bz: 70, w: 6, fall: 6 }, // road south to show grounds
  { kind: "rect", x0: -54, x1: 90, z0: 62, z1: 102, fall: 8 }, // show grounds
  { kind: "rect", x0: 4, x1: 76, z0: 104, z1: 140, fall: 6 }, // racetrack
  { kind: "circle", x: L.farms.heather.x, z: L.farms.heather.z, r: 14, fall: 6 },
  { kind: "circle", x: L.farms.arianna.x, z: L.farms.arianna.z, r: 14, fall: 6 },
  { kind: "circle", x: L.farms.liz.x, z: L.farms.liz.z, r: 14, fall: 6 },
  { kind: "circle", x: L.mines.x, z: L.mines.z, r: 12, fall: 6 },
  { kind: "circle", x: L.farShows.highland.x, z: L.farShows.highland.z, r: 30, fall: 36 },
  { kind: "circle", x: L.farShows.riverside.x, z: L.farShows.riverside.z, r: 30, fall: 30 },
];

/** Locked regions — gate barriers sit on their entrance paths */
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
  /** Rectangle the player cannot enter while locked */
  rect: { x0: number; x1: number; z0: number; z1: number };
  /** Gate barrier segment (physical) */
  gate: { ax: number; az: number; bx: number; bz: number };
  requirement: string;
  level: number;
};

export const REGIONS: RegionDef[] = [
  {
    id: "show_grounds",
    name: "Show Grounds",
    rect: { x0: -52, x1: 88, z0: 60, z1: 101 },
    gate: { ax: -6, az: 56, bx: 12, bz: 56 },
    requirement: "Reach level 2",
    level: 2,
  },
  {
    id: "beach",
    name: "Silver Beach",
    rect: { x0: -120, x1: -25, z0: 100, z1: 150 },
    gate: { ax: -50, az: 98, bx: -30, bz: 98 },
    requirement: "Reach level 3",
    level: 3,
  },
  {
    id: "north_farms",
    name: "North Farms",
    rect: { x0: -142, x1: -18, z0: -165, z1: -44 },
    gate: { ax: -60, az: -44, bx: -40, bz: -44 },
    requirement: "Reach level 4",
    level: 4,
  },
  {
    id: "racetrack",
    name: "Bob’s Racetrack",
    rect: { x0: 2, x1: 80, z0: 102, z1: 145 },
    gate: { ax: 30, az: 101, bx: 50, bz: 101 },
    requirement: "Reach level 5",
    level: 5,
  },
  {
    id: "forest",
    name: "Pine Forest",
    rect: { x0: 62, x1: 135, z0: -50, z1: 5 },
    gate: { ax: 60, az: -30, bx: 60, bz: -8 },
    requirement: "Reach level 6",
    level: 6,
  },
  {
    id: "caves",
    name: "Echo Caves",
    rect: { x0: 110, x1: 145, z0: 5, z1: 35 },
    gate: { ax: 108, az: 8, bx: 108, bz: 30 },
    requirement: "Reach level 9",
    level: 9,
  },
  {
    id: "mines",
    name: "Gem Mines",
    rect: { x0: 100, x1: 140, z0: -95, z1: -52 },
    gate: { ax: 100, az: -52, bx: 135, bz: -52 },
    requirement: "Reach level 12",
    level: 12,
  },
];

/** Openings in the ranch perimeter fence (world coords along that side) */
export const RANCH_GAPS = {
  west: [10, 30] as [number, number], // z range → town road
  south: [-6, 12] as [number, number], // x range → show grounds / beach / track
  east: [-30, -8] as [number, number], // z range → forest
  north: [-58, -38] as [number, number], // x range → north farms
};
