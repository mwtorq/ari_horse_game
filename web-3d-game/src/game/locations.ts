import type { UnlockId } from "./systems/types.ts";

export type PlaceId =
  | "house"
  | "barn_aisle"
  | "wash_rack"
  | "pasture"
  | "arena"
  | "farmhouse"
  | "farm_plots"
  | "meadow"
  | "creek"
  | "orchard"
  | "trail"
  | "round_pen"
  | "xc_field"
  | "town_road"
  | "town_center"
  | "treat_shop"
  | "tack_shop"
  | "clothes_shop"
  | "equipment_shop"
  | "plant_shop"
  | "horse_market"
  | "breeder"
  | "beach"
  | "forest"
  | "caves"
  | "mines"
  | "farm_heather"
  | "farm_arianna"
  | "farm_liz"
  | "racetrack"
  | "dressage_arena"
  | "jump_arena"
  | "barrel_arena";

export type Place = {
  id: PlaceId;
  name: string;
  hint: string;
  x: number;
  z: number;
  radius: number;
  unlock?: UnlockId;
  locale: "barn" | "ranch" | "town" | "beach" | "forest" | "cave" | "mine" | "arena" | "water";
  shop?: "treats" | "tack" | "clothes" | "equipment" | "plants" | "horses" | "breeder";
  show?: "jumping" | "dressage" | "barrel" | "racing";
};

/** Named destinations — interlocking ranch → town → wilds map */
export const PLACES: Place[] = [
  {
    id: "house",
    name: "Your House",
    hint: "Home — you wake here each morning",
    x: -38,
    z: -22,
    radius: 8,
    unlock: "home_ranch",
    locale: "ranch",
  },
  {
    id: "barn_aisle",
    name: "Main Barn",
    hint: "5 stalls · free well, grain & hay · care your horses",
    x: 0,
    z: -8,
    radius: 12,
    unlock: "home_ranch",
    locale: "barn",
  },
  {
    id: "wash_rack",
    name: "Wash & Groom",
    hint: "Brush, wash, fancy mane & tail",
    x: 8,
    z: -14,
    radius: 6,
    unlock: "home_ranch",
    locale: "barn",
  },
  {
    id: "pasture",
    name: "Home Pasture",
    hint: "Turn horses out · they rest happier here",
    x: -18,
    z: 8,
    radius: 14,
    unlock: "home_ranch",
    locale: "ranch",
  },
  {
    id: "farm_plots",
    name: "Your Farm Plots",
    hint: "Plant seeds · water · harvest for Frank",
    x: -42,
    z: -28,
    radius: 10,
    unlock: "home_ranch",
    locale: "ranch",
  },
  {
    id: "arena",
    name: "Home Schooling Ring",
    hint: "Practice gaits · ↑ ladder includes Gallop",
    x: 0,
    z: 24,
    radius: 16,
    unlock: "home_ranch",
    locale: "arena",
  },
  {
    id: "round_pen",
    name: "Round Pen",
    hint: "Quiet circle before shows",
    x: 18,
    z: -6,
    radius: 9,
    unlock: "home_ranch",
    locale: "arena",
  },
  {
    id: "farmhouse",
    name: "Porch Outlook",
    hint: "Look toward town road",
    x: -30,
    z: -18,
    radius: 8,
    unlock: "home_ranch",
    locale: "ranch",
  },
  {
    id: "meadow",
    name: "Upper Meadow",
    hint: "Wild horses sometimes graze here",
    x: 42,
    z: 12,
    radius: 16,
    unlock: "home_ranch",
    locale: "ranch",
  },
  {
    id: "creek",
    name: "Willow Creek",
    hint: "Fresh water crossing",
    x: -32,
    z: 38,
    radius: 14,
    unlock: "home_ranch",
    locale: "water",
  },
  {
    id: "orchard",
    name: "Apple Orchard",
    hint: "Shade trail · forage apples",
    x: 28,
    z: -36,
    radius: 14,
    unlock: "home_ranch",
    locale: "forest",
  },
  {
    id: "xc_field",
    name: "Adventure Field",
    hint: "Rustic jumps on the east loop",
    x: 36,
    z: 40,
    radius: 16,
    unlock: "home_ranch",
    locale: "ranch",
  },
  {
    id: "trail",
    name: "Ranch Trail",
    hint: "Paths linking home, pasture & town road",
    x: 12,
    z: 8,
    radius: 8,
    unlock: "home_ranch",
    locale: "ranch",
  },
  {
    id: "town_road",
    name: "Town Road",
    hint: "Follow into Emerald Town",
    x: -55,
    z: 20,
    radius: 12,
    unlock: "town_road",
    locale: "ranch",
  },
  {
    id: "town_center",
    name: "Emerald Town",
    hint: "Shops · apartments · daily townsfolk quests",
    x: -78,
    z: 40,
    radius: 18,
    unlock: "town_center",
    locale: "town",
  },
  {
    id: "treat_shop",
    name: "Mary’s Treats",
    hint: "Horse treats · human snacks · boost feeds",
    x: -86,
    z: 36,
    radius: 7,
    unlock: "town_center",
    locale: "town",
    shop: "treats",
  },
  {
    id: "tack_shop",
    name: "Gary’s Tack",
    hint: "Saddles, pads & bridles",
    x: -70,
    z: 34,
    radius: 7,
    unlock: "town_center",
    locale: "town",
    shop: "tack",
  },
  {
    id: "clothes_shop",
    name: "Ray’s Clothes",
    hint: "Outfits for every show",
    x: -88,
    z: 48,
    radius: 7,
    unlock: "town_center",
    locale: "town",
    shop: "clothes",
  },
  {
    id: "equipment_shop",
    name: "Mark’s Equipment",
    hint: "Jumps · barrels · trailer · hire stablehands",
    x: -68,
    z: 50,
    radius: 7,
    unlock: "town_center",
    locale: "town",
    shop: "equipment",
  },
  {
    id: "plant_shop",
    name: "Frank’s Plants",
    hint: "Seeds & tools · sell harvests here",
    x: -92,
    z: 42,
    radius: 7,
    unlock: "town_center",
    locale: "town",
    shop: "plants",
  },
  {
    id: "horse_market",
    name: "Rosa’s Horses",
    hint: "Buy schooling & show prospects",
    x: -74,
    z: 58,
    radius: 8,
    unlock: "town_center",
    locale: "town",
    shop: "horses",
  },
  {
    id: "breeder",
    name: "Juan’s Breeding",
    hint: "Breed better lines — costs coins & XP",
    x: -62,
    z: 58,
    radius: 8,
    unlock: "town_center",
    locale: "town",
    shop: "breeder",
  },
  {
    id: "beach",
    name: "Silver Beach",
    hint: "Swim · free roam sand · ocean air",
    x: -40,
    z: 85,
    radius: 22,
    unlock: "beach",
    locale: "beach",
  },
  {
    id: "forest",
    name: "Pine Forest",
    hint: "Forage wood & herbs · watch for trails",
    x: 70,
    z: -20,
    radius: 22,
    unlock: "forest",
    locale: "forest",
  },
  {
    id: "caves",
    name: "Echo Caves",
    hint: "Cool stone · rare finds deeper in",
    x: 85,
    z: 25,
    radius: 14,
    unlock: "caves",
    locale: "cave",
  },
  {
    id: "mines",
    name: "Gem Mines",
    hint: "Mine gems for coins & XP",
    x: 95,
    z: 45,
    radius: 12,
    unlock: "mines",
    locale: "mine",
  },
  {
    id: "farm_heather",
    name: "Heather’s Farm",
    hint: "Neighbor farm · daily favors",
    x: -60,
    z: -40,
    radius: 12,
    unlock: "north_farms",
    locale: "ranch",
  },
  {
    id: "farm_arianna",
    name: "Arianna’s Farm",
    hint: "South fence line & pastures",
    x: -75,
    z: -15,
    radius: 12,
    unlock: "north_farms",
    locale: "ranch",
  },
  {
    id: "farm_liz",
    name: "Liz’s Farm",
    hint: "Orchard gate & quiet lanes",
    x: -50,
    z: -55,
    radius: 12,
    unlock: "north_farms",
    locale: "ranch",
  },
  {
    id: "racetrack",
    name: "Bob’s Racetrack",
    hint: "Flat racing · sprint allowed",
    x: 55,
    z: 75,
    radius: 18,
    unlock: "racetrack",
    locale: "arena",
    show: "racing",
  },
  {
    id: "dressage_arena",
    name: "Abby’s Dressage",
    hint: "Passage · piaffe · pirouette · collected work",
    x: -15,
    z: 70,
    radius: 14,
    unlock: "dressage_arena",
    locale: "arena",
    show: "dressage",
  },
  {
    id: "jump_arena",
    name: "Hilary’s Jumping",
    hint: "Follow the line · jump bar timing · gallop locked",
    x: 20,
    z: 70,
    radius: 14,
    unlock: "jump_arena",
    locale: "arena",
    show: "jumping",
  },
  {
    id: "barrel_arena",
    name: "Olivia’s Barrels",
    hint: "Cloverleaf · T = fast turn",
    x: 40,
    z: 65,
    radius: 14,
    unlock: "barrel_arena",
    locale: "arena",
    show: "barrel",
  },
];

export function nearestPlace(
  x: number,
  z: number,
  unlocked: UnlockId[],
): Place | null {
  let best: Place | null = null;
  let bestD = Infinity;
  for (const p of PLACES) {
    if (p.unlock && !unlocked.includes(p.unlock)) continue;
    const d = Math.hypot(x - p.x, z - p.z);
    if (d < p.radius && d < bestD) {
      best = p;
      bestD = d;
    }
  }
  return best;
}

export function placeById(id: string): Place | undefined {
  return PLACES.find((p) => p.id === id);
}
