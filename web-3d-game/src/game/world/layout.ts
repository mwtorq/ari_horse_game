/**
 * Hub-and-spoke world map (Steve sketch 2026-11-27).
 * +X east, +Z south. Your ranch stays near origin (west spoke); town is the hub.
 * Corrected corners: desert SW, tundra SE, busy city NE, underwater NW.
 * Spec: docs/world-map-guide.md — no on-map region labels in the 3D world.
 */
/**
 * VAST playable expanse (Steve 2026-11-27: prior 800 under-delivered — enormous world).
 * Seamless heightfield spans all interlocked MAP_TILES; town hub radius stays fixed.
 */
export const WORLD_HALF = 3600;
/** Half-size of the original core map; the wilderness ring lies beyond it */
export const CORE_HALF = 280;
export const WATER_LEVEL = -0.35;

/**
 * Interlocked map tiles / region plates (Steve: prefer multi-tile expanse over one cramped plate).
 * Seamless to ride — tiles overlap at edges; anchors define where content lives.
 */
export type MapTileId =
  | "hub_core"
  | "farm_heather"
  | "farm_arianna"
  | "farm_liz"
  | "farm_willow"
  | "shows_east"
  | "track_west"
  | "forest_nw"
  | "dark_forest_ne"
  | "cave_ridge"
  | "mine_ne"
  | "desert_sw"
  | "tundra_se"
  | "city_ne"
  | "underwater_nw"
  | "mountains_n";

export type MapTile = {
  id: MapTileId;
  /** Inclusive world AABB; neighboring tiles overlap so seams stay seamless */
  rect: { x0: number; x1: number; z0: number; z1: number };
};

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
    { x: 520, z: -700, r: 38 },
    { x: 700, z: 120, r: 22 },
    { x: -80, z: 900, r: 26 },
    { x: -980, z: -400, r: 20 },
    { x: 1200, z: 980, r: 28 },
    { x: -1200, z: 560, r: 22 },
  ],
  orchard: { x: 28, z: -36 },
  meadow: { x: 36, z: 8 },
  xc: { x: 34, z: 40 },
  ranchFence: 55,
  /**
   * Hub town — east of your farm so the ranch reads as the west spoke.
   * Steve: town size is good — keep this radius (roomy shops, no stacking). Do NOT enlarge.
   */
  town: { x: 118, z: 12, r: 64 },
  townHomes: { x: 118, z: -70 },
  /**
   * Show grounds #1 — east of town (not at the far busy city).
   * Steve: jumping + dressage packed tightly side-by-side; long meadow ride from the hub.
   */
  showGrounds: {
    /** Packed east pair — sized under town hub (town r:64 is the scale reference) */
    jump: { x: 720, z: -36 },
    dressage: { x: 752, z: -36 },
    /** Barrel racing packed tightly against the racetrack north edge */
    barrel: { x: -160, z: 520 },
  },
  /**
   * Racetrack — smoother oval but smaller than the town hub (Steve: track was too big).
   * Town diameter ≈ 128; track major axis stays clearly under that.
   */
  racetrack: { x: -160, z: 620, rx: 52, rz: 28 },
  /** Silver Beach spur toward the vast south-west coast */
  beach: { x: -420, z: 1100 },
  oceanZ: 1180,
  /**
   * Normal forest (NW) — bright olive mixed canopy, open glades.
   * Must read clearly distinct from darkForest (color / density / silhouette).
   */
  forest: { x: -180, z: -1280, r: 320 },
  /**
   * Dark forest (NE) — near-black dense pine spires, tighter packing.
   * Unmistakable vs normal forest in playable + overview.
   */
  darkForest: { x: 1180, z: -980, r: 280 },
  /**
   * Only secret cave (Steve: one cave) — far north ridge well beyond neighbor farms.
   * Passage still leads to the underwater city. (Moved farther — farm was too close.)
   */
  caves: { x: 40, z: -2200 },
  /**
   * Gem mine — closeish to the busy city (NE), still an enormous ride from the hub.
   */
  mines: { x: 2100, z: -1950 },
  /**
   * Corner biomes — desert SW must read clearly (Steve: desert was lost).
   * Pulled inward + larger so dunes stay visible on the vast map.
   */
  desert: { x: -2100, z: 2000, r: 560 },
  tundra: { x: 2500, z: 2300, r: 480 },
  /** Busy city far NE — multi-tile ride from the hub */
  busyCity: { x: 2800, z: -2550, r: 340 },
  /**
   * Underwater / mer-city — far NW, tiny cliff-notch basin, mostly cave-access.
   * Surface cue must stay subtle (Steve 23:26: NW cave still too big).
   */
  underwater: { x: -2550, z: -3000, r: 72 },
  /**
   * Four neighbor farm spokes (plus your ranch at origin = five farms total).
   * Each farm sits on its own interlocked tile — long rides between spokes.
   */
  farms: {
    heather: { x: -80, z: -720 },
    arianna: { x: 920, z: -640 },
    liz: { x: -120, z: 820 },
    willow: { x: 980, z: 760 },
  },
  farShows: {
    highland: { x: -1750, z: 1650, name: "Highland Classic" },
    riverside: { x: 2100, z: -1900, name: "Riverside Fairgrounds" },
  },
  /** northern mountain range begins north of this z */
  mountainsZ: -3100,
} as const;

/** Interlocked region plates covering the vast map (overlap = seamless seams) */
export const MAP_TILES: MapTile[] = [
  { id: "hub_core", rect: { x0: -220, x1: 320, z0: -220, z1: 220 } },
  { id: "farm_heather", rect: { x0: -280, x1: 200, z0: -980, z1: -420 } },
  { id: "farm_arianna", rect: { x0: 620, x1: 1220, z0: -920, z1: -320 } },
  { id: "farm_liz", rect: { x0: -360, x1: 220, z0: 520, z1: 1120 } },
  { id: "farm_willow", rect: { x0: 680, x1: 1280, z0: 460, z1: 1060 } },
  { id: "shows_east", rect: { x0: 580, x1: 900, z0: -160, z1: 120 } },
  { id: "track_west", rect: { x0: -360, x1: 80, z0: 400, z1: 780 } },
  { id: "forest_nw", rect: { x0: -620, x1: 220, z0: -1900, z1: -700 } },
  { id: "dark_forest_ne", rect: { x0: 820, x1: 1580, z0: -1500, z1: -520 } },
  { id: "cave_ridge", rect: { x0: -220, x1: 300, z0: -2550, z1: -1750 } },
  { id: "mine_ne", rect: { x0: 1800, x1: 2450, z0: -2300, z1: -1650 } },
  { id: "desert_sw", rect: { x0: -WORLD_HALF, x1: -1200, z0: 1200, z1: WORLD_HALF } },
  { id: "tundra_se", rect: { x0: 1600, x1: WORLD_HALF, z0: 1400, z1: WORLD_HALF } },
  { id: "city_ne", rect: { x0: 2100, x1: WORLD_HALF, z0: -WORLD_HALF, z1: -1900 } },
  { id: "underwater_nw", rect: { x0: -WORLD_HALF, x1: -2000, z0: -WORLD_HALF, z1: -2500 } },
  { id: "mountains_n", rect: { x0: -WORLD_HALF, x1: WORLD_HALF, z0: -WORLD_HALF, z1: L.mountainsZ + 80 } },
];

/** Open wilderness areas (no gates) — named on the HUD and the map, discovery grants XP */
export const WILDS: { id: string; name: string; rect: { x0: number; x1: number; z0: number; z1: number }; locale: "forest" | "beach" | "farm" }[] = [
  { id: "wild_mountains", name: "Blue Ridge Mountains", rect: { x0: -WORLD_HALF, x1: WORLD_HALF, z0: -WORLD_HALF, z1: L.mountainsZ }, locale: "forest" },
  { id: "wild_lake", name: "Mirror Pond", rect: { x0: 400, x1: 720, z0: -860, z1: -520 }, locale: "forest" },
  { id: "wild_river", name: "Sunrise Ridge", rect: { x0: 1400, x1: WORLD_HALF, z0: -1200, z1: WORLD_HALF }, locale: "forest" },
  { id: "wild_woods", name: "Whispering Woods", rect: { x0: -WORLD_HALF, x1: -900, z0: -1200, z1: 200 }, locale: "forest" },
  { id: "wild_prairie", name: "Wildflower Prairie", rect: { x0: 600, x1: 1600, z0: 600, z1: WORLD_HALF }, locale: "farm" },
  { id: "wild_meadows", name: "Sweetgrass Meadows", rect: { x0: 400, x1: 1300, z0: -400, z1: 480 }, locale: "farm" },
  { id: "wild_coast", name: "Sunset Coast", rect: { x0: -WORLD_HALF, x1: -480, z0: 400, z1: WORLD_HALF }, locale: "beach" },
  { id: "wild_valley", name: "Hidden Valley", rect: { x0: -700, x1: 500, z0: 600, z1: WORLD_HALF }, locale: "farm" },
  { id: "wild_hills", name: "Lonesome Hills", rect: { x0: -700, x1: 500, z0: -1200, z1: -520 }, locale: "forest" },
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
  // West/south road → racetrack + barrel (long meadow ride)
  { kind: "segment", ax: -40, az: 40, bx: -80, bz: 200, w: 8, fall: 8 },
  { kind: "segment", ax: -80, az: 200, bx: L.showGrounds.barrel.x, bz: L.showGrounds.barrel.z, w: 7, fall: 7 },
  { kind: "segment", ax: -80, az: 200, bx: L.racetrack.x, bz: L.racetrack.z - L.racetrack.rz - 10, w: 8, fall: 8 },
  // East road → show grounds (toward busy city) — long spoke
  { kind: "segment", ax: L.town.x + 40, az: L.town.z, bx: 320, bz: -20, w: 8, fall: 8 },
  { kind: "segment", ax: 320, az: -20, bx: L.showGrounds.jump.x, bz: L.showGrounds.jump.z, w: 7, fall: 7 },
  { kind: "segment", ax: 320, az: -20, bx: L.showGrounds.dressage.x, bz: L.showGrounds.dressage.z, w: 7, fall: 7 },
  { kind: "rect", x0: L.showGrounds.jump.x - 28, x1: L.showGrounds.dressage.x + 28, z0: -55, z1: 30, fall: 10 },
  { kind: "rect", x0: L.racetrack.x - 70, x1: L.racetrack.x + 70, z0: L.showGrounds.barrel.z - 28, z1: L.racetrack.z + L.racetrack.rz + 28, fall: 10 },
  { kind: "circle", x: L.farms.heather.x, z: L.farms.heather.z, r: 18, fall: 8 },
  { kind: "circle", x: L.farms.arianna.x, z: L.farms.arianna.z, r: 18, fall: 8 },
  { kind: "circle", x: L.farms.liz.x, z: L.farms.liz.z, r: 18, fall: 8 },
  { kind: "circle", x: L.farms.willow.x, z: L.farms.willow.z, r: 18, fall: 8 },
  { kind: "circle", x: L.mines.x, z: L.mines.z, r: 20, fall: 10 },
  { kind: "circle", x: L.caves.x, z: L.caves.z, r: 20, fall: 10 },
  { kind: "circle", x: L.forest.x, z: L.forest.z, r: L.forest.r + 8, fall: 16 },
  { kind: "circle", x: L.darkForest.x, z: L.darkForest.z, r: L.darkForest.r + 8, fall: 16 },
  { kind: "circle", x: L.busyCity.x, z: L.busyCity.z, r: L.busyCity.r + 12, fall: 36 },
  { kind: "circle", x: L.desert.x, z: L.desert.z, r: 120, fall: 70 },
  { kind: "circle", x: L.tundra.x, z: L.tundra.z, r: 100, fall: 65 },
  // Small inner pad only — no wide surface apron advertising the mer-city
  { kind: "circle", x: L.underwater.x, z: L.underwater.z, r: L.underwater.r * 0.55, fall: 18 },
  { kind: "circle", x: L.farShows.highland.x, z: L.farShows.highland.z, r: 40, fall: 48 },
  { kind: "circle", x: L.farShows.riverside.x, z: L.farShows.riverside.z, r: 40, fall: 40 },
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
    rect: { x0: L.showGrounds.jump.x - 36, x1: L.showGrounds.dressage.x + 36, z0: -60, z1: 36 },
    gate: { ax: L.showGrounds.jump.x - 40, az: -36, bx: L.showGrounds.jump.x - 40, bz: 16 },
    requirement: "Open — ride or walk in",
    level: 1,
  },
  {
    id: "beach",
    name: "Silver Beach",
    rect: { x0: L.beach.x - 100, x1: L.beach.x + 100, z0: L.beach.z - 80, z1: L.beach.z + 120 },
    gate: { ax: L.beach.x - 40, az: L.beach.z - 90, bx: L.beach.x + 40, bz: L.beach.z - 90 },
    requirement: "Open — ride or walk in",
    level: 1,
  },
  {
    id: "north_farms",
    name: "Neighbor Farms",
    rect: {
      x0: Math.min(L.farms.heather.x, L.farms.liz.x) - 80,
      x1: Math.max(L.farms.arianna.x, L.farms.willow.x) + 80,
      z0: Math.min(L.farms.heather.z, L.farms.arianna.z) - 80,
      z1: Math.max(L.farms.liz.z, L.farms.willow.z) + 80,
    },
    gate: { ax: L.town.x - 20, az: L.town.z - 80, bx: L.town.x + 20, bz: L.town.z - 80 },
    requirement: "Open — ride or walk in",
    level: 1,
  },
  {
    id: "racetrack",
    name: "Bob’s Racetrack",
    rect: { x0: L.racetrack.x - 70, x1: L.racetrack.x + 70, z0: L.showGrounds.barrel.z - 28, z1: L.racetrack.z + L.racetrack.rz + 28 },
    gate: { ax: L.racetrack.x - 28, az: L.showGrounds.barrel.z - 32, bx: L.racetrack.x + 28, bz: L.showGrounds.barrel.z - 32 },
    requirement: "Open — ride or walk in",
    level: 1,
  },
  {
    id: "forest",
    name: "Pine Forest",
    rect: { x0: L.forest.x - L.forest.r - 12, x1: L.forest.x + L.forest.r + 12, z0: L.forest.z - L.forest.r - 12, z1: L.forest.z + L.forest.r + 12 },
    gate: { ax: L.forest.x - 20, az: L.forest.z + L.forest.r + 22, bx: L.forest.x + 40, bz: L.forest.z + L.forest.r + 22 },
    requirement: "Open — ride or walk in",
    level: 1,
  },
  {
    id: "dark_forest",
    name: "Dark Forest",
    rect: { x0: L.darkForest.x - L.darkForest.r - 12, x1: L.darkForest.x + L.darkForest.r + 12, z0: L.darkForest.z - L.darkForest.r - 12, z1: L.darkForest.z + L.darkForest.r + 12 },
    gate: { ax: L.darkForest.x - 40, az: L.darkForest.z + L.darkForest.r + 22, bx: L.darkForest.x + 20, bz: L.darkForest.z + L.darkForest.r + 22 },
    requirement: "Open — ride or walk in",
    level: 1,
  },
  {
    id: "caves",
    name: "Secret Cave",
    rect: { x0: L.caves.x - 45, x1: L.caves.x + 35, z0: L.caves.z - 45, z1: L.caves.z + 40 },
    gate: { ax: L.caves.x - 25, az: L.caves.z + 45, bx: L.caves.x + 20, bz: L.caves.z + 45 },
    requirement: "Open — ride or walk in",
    level: 1,
  },
  {
    id: "mines",
    name: "Gem Mines",
    rect: { x0: L.mines.x - 40, x1: L.mines.x + 40, z0: L.mines.z - 45, z1: L.mines.z + 35 },
    gate: { ax: L.mines.x - 30, az: L.mines.z + 40, bx: L.mines.x + 25, bz: L.mines.z + 40 },
    requirement: "Open — ride or walk in",
    level: 1,
  },
  {
    id: "desert",
    name: "Sunstone Desert",
    rect: { x0: L.desert.x - L.desert.r - 20, x1: L.desert.x + L.desert.r + 20, z0: L.desert.z - L.desert.r - 20, z1: L.desert.z + L.desert.r + 20 },
    gate: { ax: L.desert.x + L.desert.r + 20, az: L.desert.z - 40, bx: L.desert.x + L.desert.r + 20, bz: L.desert.z + 40 },
    requirement: "Open — ride or walk in",
    level: 1,
  },
  {
    id: "tundra",
    name: "Frostpine Tundra",
    rect: { x0: L.tundra.x - L.tundra.r - 20, x1: L.tundra.x + L.tundra.r + 20, z0: L.tundra.z - L.tundra.r - 20, z1: L.tundra.z + L.tundra.r + 20 },
    gate: { ax: L.tundra.x - L.tundra.r - 20, az: L.tundra.z - 40, bx: L.tundra.x - L.tundra.r - 20, bz: L.tundra.z + 40 },
    requirement: "Open — ride or walk in",
    level: 1,
  },
  {
    id: "busy_city",
    name: "Harbor City",
    rect: { x0: L.busyCity.x - L.busyCity.r - 20, x1: L.busyCity.x + L.busyCity.r + 20, z0: L.busyCity.z - L.busyCity.r - 20, z1: L.busyCity.z + L.busyCity.r + 20 },
    gate: { ax: L.busyCity.x - L.busyCity.r - 30, az: L.busyCity.z + 40, bx: L.busyCity.x - L.busyCity.r - 30, bz: L.busyCity.z + 90 },
    requirement: "Open — ride or walk in",
    level: 1,
  },
  {
    id: "underwater",
    name: "Underwater City",
    rect: { x0: L.underwater.x - L.underwater.r - 20, x1: L.underwater.x + L.underwater.r + 20, z0: L.underwater.z - L.underwater.r - 20, z1: L.underwater.z + L.underwater.r + 20 },
    gate: { ax: L.underwater.x - 30, az: L.underwater.z + L.underwater.r + 30, bx: L.underwater.x + 30, bz: L.underwater.z + L.underwater.r + 30 },
    requirement: "Secret cave passage (scuba after discovery)",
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

/** Quiet rural meadows where wild herds graze — spread across interlocked tiles */
export const WILD_SPOTS: { x: number; z: number; r: number }[] = [
  { x: 160, z: 90, r: 32 },
  { x: 360, z: -80, r: 34 },
  { x: 420, z: 180, r: 30 },
  { x: 700, z: -280, r: 36 },
  { x: -420, z: -140, r: 32 },
  { x: -560, z: 80, r: 30 },
  { x: -240, z: 420, r: 34 },
  { x: 80, z: 480, r: 30 },
  { x: -360, z: -420, r: 36 },
  { x: 280, z: -480, r: 32 },
  { x: -100, z: 680, r: 28 },
  { x: 520, z: 620, r: 34 },
  { x: 900, z: 100, r: 30 },
  { x: -800, z: -360, r: 32 },
  { x: 1400, z: 400, r: 36 },
  { x: -1100, z: 700, r: 34 },
];

/** Mer-horse wild homes — underwater only (fit tiny NW basin) */
export const MER_WILD_SPOTS: { x: number; z: number; r: number }[] = [
  { x: L.underwater.x - 12, z: L.underwater.z + 6, r: 14 },
  { x: L.underwater.x + 14, z: L.underwater.z - 8, r: 12 },
  { x: L.underwater.x + 2, z: L.underwater.z + 16, r: 12 },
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
  { id: "wild_lake", name: "Mirror Pond", x: 560, z: -680 },
  { id: "wild_meadows", name: "Sweetgrass Meadows", x: 700, z: 80 },
  { id: "wild_prairie", name: "Wildflower Prairie", x: 900, z: 900 },
  { id: "wild_woods", name: "Whispering Woods", x: -1100, z: -200 },
  { id: "wild_coast", name: "Sunset Coast", x: -800, z: 900 },
  { id: "wild_valley", name: "Hidden Valley", x: 40, z: 900 },
  { id: "wild_hills", name: "Lonesome Hills", x: -80, z: -700 },
  { id: "wild_mountains", name: "Blue Ridge Mountains", x: 0, z: -2800 },
  { id: "wild_river", name: "Sunrise Ridge", x: 1600, z: 200 },
];

/** True inside the busy-city footprint (no beach along this stretch) */
export function inBusyCity(x: number, z: number): boolean {
  return Math.hypot(x - L.busyCity.x, z - L.busyCity.z) < L.busyCity.r + 30;
}

/** Perimeter beach mask — all edges except busy city NE (wider band on vast map) */
export function beachEdgeK(x: number, z: number): number {
  if (inBusyCity(x, z)) return 0;
  const half = WORLD_HALF - 8;
  const band = 120;
  const edge = Math.max(
    Math.max(0, Math.abs(x) - (half - band)) / band,
    Math.max(0, Math.abs(z) - (half - band)) / band,
  );
  // Also deepen the south-west Silver Beach cove
  const cove = Math.max(0, 1 - Math.hypot(x - L.beach.x, z - (L.oceanZ + 40)) / 160);
  return Math.min(1, Math.max(edge * edge, cove * 0.85));
}

/** Underwater city basin depth — tiny bowl (no NW crater landmark) */
export function underwaterK(x: number, z: number): number {
  const d = Math.hypot(x - L.underwater.x, z - L.underwater.z);
  if (d > L.underwater.r * 1.02) return 0;
  const t = Math.min(1, Math.max(0, (L.underwater.r * 0.92 - d) / (L.underwater.r * 0.5)));
  return t * t * (3 - 2 * t);
}

/** Soft rock notch around mer-city — barely readable from afar */
export function underwaterCliffK(x: number, z: number): number {
  const d = Math.hypot(x - L.underwater.x, z - L.underwater.z);
  const inner = L.underwater.r * 0.9;
  const outer = L.underwater.r * 1.12;
  if (d < inner || d > outer) return 0;
  const mid = (inner + outer) / 2;
  const half = (outer - inner) / 2;
  const t = 1 - Math.abs(d - mid) / half;
  return Math.max(0, t * t * (3 - 2 * t));
}
