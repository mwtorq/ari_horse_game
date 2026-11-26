export type PlaceId =
  | "barn_aisle"
  | "arena"
  | "farmhouse"
  | "meadow"
  | "creek"
  | "orchard"
  | "trail"
  | "round_pen"
  | "xc_field";

export type Place = {
  id: PlaceId;
  name: string;
  hint: string;
  x: number;
  z: number;
  radius: number;
};

/** Named destinations across Emerald Pasture Ranch */
export const PLACES: Place[] = [
  {
    id: "barn_aisle",
    name: "Main Barn",
    hint: "Home base — check stalls, then ride out to help friends",
    x: 0,
    z: -8,
    radius: 12,
  },
  {
    id: "arena",
    name: "Outdoor Arena",
    hint: "Bright schooling ring · step up gaits with ↑",
    x: 0,
    z: 24,
    radius: 18,
  },
  {
    id: "round_pen",
    name: "Round Pen",
    hint: "A quiet circle to settle nerves before a rescue ride",
    x: 18,
    z: -6,
    radius: 10,
  },
  {
    id: "farmhouse",
    name: "Farmhouse",
    hint: "Nina’s porch — adventure tips start here",
    x: -38,
    z: -18,
    radius: 14,
  },
  {
    id: "meadow",
    name: "Upper Meadow",
    hint: "Sunny paddock — visit the grazing horses",
    x: 42,
    z: 12,
    radius: 16,
  },
  {
    id: "creek",
    name: "Willow Creek",
    hint: "Shady water — keep the crossing clear for everyone",
    x: -32,
    z: 38,
    radius: 14,
  },
  {
    id: "orchard",
    name: "Apple Orchard",
    hint: "Sweet trail under the trees — watch for strays",
    x: 28,
    z: -36,
    radius: 14,
  },
  {
    id: "xc_field",
    name: "Adventure Field",
    hint: "Bold trails and rustic jumps on the east loop",
    x: 36,
    z: 40,
    radius: 16,
  },
  {
    id: "trail",
    name: "Ranch Trail",
    hint: "Winding paths connecting every rescue stop",
    x: 12,
    z: 8,
    radius: 8,
  },
];

export function nearestPlace(x: number, z: number): Place | null {
  let best: Place | null = null;
  let bestD = Infinity;
  for (const p of PLACES) {
    const d = Math.hypot(x - p.x, z - p.z);
    if (d < p.radius && d < bestD) {
      best = p;
      bestD = d;
    }
  }
  return best;
}
