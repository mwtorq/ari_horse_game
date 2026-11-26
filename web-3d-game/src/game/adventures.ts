import type { PlaceId } from "./locations.ts";

/** Barbie Horse Adventures: Ride and Rescue–inspired trail tasks */
export type Adventure = {
  id: string;
  title: string;
  blurb: string;
  placeId: PlaceId;
  done: boolean;
};

export function createAdventures(): Adventure[] {
  return [
    {
      id: "check_stalls",
      title: "Barn Check",
      blurb: "Visit the main barn and make sure every stall looks cozy.",
      placeId: "barn_aisle",
      done: false,
    },
    {
      id: "school_ring",
      title: "School in the Ring",
      blurb: "Ride out to the outdoor arena and pick up a steady trot.",
      placeId: "arena",
      done: false,
    },
    {
      id: "porch_visit",
      title: "Call on the Farmhouse",
      blurb: "Follow the lane to Nina’s porch — someone may need a hand.",
      placeId: "farmhouse",
      done: false,
    },
    {
      id: "meadow_foals",
      title: "Meadow Watch",
      blurb: "Check the upper meadow — the grazing horses love a friendly visit.",
      placeId: "meadow",
      done: false,
    },
    {
      id: "creek_rescue",
      title: "Creek Crossing",
      blurb: "Ride to Willow Creek and make sure the crossing is safe.",
      placeId: "creek",
      done: false,
    },
    {
      id: "orchard_path",
      title: "Orchard Trail",
      blurb: "Wander the apple orchard path and keep an eye out for strays.",
      placeId: "orchard",
      done: false,
    },
    {
      id: "xc_brave",
      title: "Brave the Field",
      blurb: "Explore the cross-country field — hop the trails, not the fences… yet.",
      placeId: "xc_field",
      done: false,
    },
  ];
}

export function markVisited(
  adventures: Adventure[],
  placeId: PlaceId,
): Adventure | null {
  const hit = adventures.find((a) => a.placeId === placeId && !a.done);
  if (!hit) return null;
  hit.done = true;
  return hit;
}

export function nextAdventure(adventures: Adventure[]): Adventure | null {
  return adventures.find((a) => !a.done) ?? null;
}

export function completedCount(adventures: Adventure[]): number {
  return adventures.filter((a) => a.done).length;
}
