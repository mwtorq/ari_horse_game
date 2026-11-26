import type { CropPlot } from "./types.ts";
import { CROP_SELL } from "./shops.ts";

export type FarmState = {
  plots: CropPlot[];
};

const GROW_MS: Record<string, number> = {
  seed_clover: 90_000, // 1.5 real min ≈ fast crop for playability
  seed_wheat: 120_000,
  seed_rose: 150_000,
};

export function createFarmPlots(): FarmState {
  const plots: CropPlot[] = [];
  let n = 0;
  for (let row = 0; row < 2; row++) {
    for (let col = 0; col < 3; col++) {
      plots.push({
        id: `plot_${n++}`,
        x: -42 + col * 3.2,
        z: -28 + row * 3.2,
        seedId: null,
        plantedAtMs: 0,
        growMs: 0,
        stage: 0,
      });
    }
  }
  return { plots };
}

export function plantSeed(plot: CropPlot, seedId: string): boolean {
  if (plot.seedId) return false;
  plot.seedId = seedId;
  plot.plantedAtMs = performance.now();
  plot.growMs = GROW_MS[seedId] ?? 100_000;
  plot.stage = 1;
  return true;
}

export function tickPlots(farm: FarmState) {
  const now = performance.now();
  for (const p of farm.plots) {
    if (!p.seedId || p.stage >= 3) continue;
    const t = (now - p.plantedAtMs) / p.growMs;
    if (t >= 1) p.stage = 3;
    else if (t >= 0.66) p.stage = 2;
    else if (t >= 0.33) p.stage = 1;
  }
}

export function waterPlot(plot: CropPlot) {
  if (!plot.seedId || plot.stage >= 3) return;
  plot.growMs = Math.max(20_000, plot.growMs * 0.85);
}

export function nutrientPlot(plot: CropPlot) {
  if (!plot.seedId || plot.stage >= 3) return;
  plot.growMs = Math.max(15_000, plot.growMs * 0.75);
}

export function fastGrowPlot(plot: CropPlot) {
  if (!plot.seedId || plot.stage >= 3) return;
  const now = performance.now();
  const remain = plot.growMs - (now - plot.plantedAtMs);
  plot.plantedAtMs = now - (plot.growMs - remain * 0.5);
}

export function harvestPlot(plot: CropPlot): { seedId: string; sell: number } | null {
  if (!plot.seedId || plot.stage < 3) return null;
  const seedId = plot.seedId;
  const sell = CROP_SELL[seedId] ?? 15;
  plot.seedId = null;
  plot.stage = 0;
  plot.plantedAtMs = 0;
  plot.growMs = 0;
  return { seedId, sell };
}

export function nearestPlot(farm: FarmState, x: number, z: number, radius = 3.5): CropPlot | null {
  let best: CropPlot | null = null;
  let bestD = Infinity;
  for (const p of farm.plots) {
    const d = Math.hypot(x - p.x, z - p.z);
    if (d < radius && d < bestD) {
      best = p;
      bestD = d;
    }
  }
  return best;
}
