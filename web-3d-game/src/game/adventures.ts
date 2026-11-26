/** Legacy trail helpers — deep game uses systems/quests.ts */

export type Adventure = {
  id: string;
  title: string;
  blurb: string;
  placeId: string;
  done: boolean;
};

export function createAdventures(): Adventure[] {
  return [];
}

export function markVisited(
  _adventures: Adventure[],
  _placeId: string,
): Adventure | null {
  return null;
}

export function nextAdventure(adventures: Adventure[]): Adventure | null {
  return adventures.find((a) => !a.done) ?? null;
}

export function completedCount(adventures: Adventure[]): number {
  return adventures.filter((a) => a.done).length;
}
