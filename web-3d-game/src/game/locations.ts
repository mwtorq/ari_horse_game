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
    hint: "Stalls, tack, and the door to the arena",
    x: 0,
    z: -8,
    radius: 12,
  },
  {
    id: "arena",
    name: "Outdoor Arena",
    hint: "Sand ring for schooling · try left & right canter leads",
    x: 0,
    z: 24,
    radius: 18,
  },
  {
    id: "round_pen",
    name: "Round Pen",
    hint: "Quiet circle for walk–trot transitions",
    x: 18,
    z: -6,
    radius: 10,
  },
  {
    id: "farmhouse",
    name: "Farmhouse",
    hint: "Nina’s porch and kitchen — ride up the lane",
    x: -38,
    z: -18,
    radius: 14,
  },
  {
    id: "meadow",
    name: "Upper Meadow",
    hint: "Open grass and grazing paddock",
    x: 42,
    z: 12,
    radius: 16,
  },
  {
    id: "creek",
    name: "Willow Creek",
    hint: "Cool water and a shady crossing",
    x: -32,
    z: 38,
    radius: 14,
  },
  {
    id: "orchard",
    name: "Apple Orchard",
    hint: "Rows of trees along the south trail",
    x: 28,
    z: -36,
    radius: 14,
  },
  {
    id: "xc_field",
    name: "Cross-Country Field",
    hint: "Logs and coop jumps on the east loop",
    x: 36,
    z: 40,
    radius: 16,
  },
  {
    id: "trail",
    name: "Ranch Trail",
    hint: "Connecting paths around the property",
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
