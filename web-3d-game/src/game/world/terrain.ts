import { BUILD_PADS, CORE_HALF, L, WATER_LEVEL, WORLD_HALF, riverX, type FlatZone } from "./layout.ts";

function smooth01(t: number) {
  const c = Math.min(1, Math.max(0, t));
  return c * c * (3 - 2 * c);
}

function zoneDistance(z: FlatZone, x: number, zz: number): number {
  if (z.kind === "circle") return Math.max(0, Math.hypot(x - z.x, zz - z.z) - z.r);
  if (z.kind === "rect") {
    const dx = Math.max(z.x0 - x, 0, x - z.x1);
    const dz = Math.max(z.z0 - zz, 0, zz - z.z1);
    return Math.hypot(dx, dz);
  }
  const abx = z.bx - z.ax;
  const abz = z.bz - z.az;
  const t = Math.max(
    0,
    Math.min(1, ((x - z.ax) * abx + (zz - z.az) * abz) / (abx * abx + abz * abz)),
  );
  const px = z.ax + abx * t;
  const pz = z.az + abz * t;
  return Math.max(0, Math.hypot(x - px, zz - pz) - z.w / 2);
}

/** 0 = fully on a build pad, 1 = free terrain */
function padMask(x: number, z: number): number {
  let m = 1;
  for (const p of BUILD_PADS) {
    const d = zoneDistance(p, x, z);
    const k = p.fall <= 0 ? (d <= 0 ? 0 : 1) : smooth01(d / p.fall);
    if (k < m) m = k;
    if (m === 0) break;
  }
  return m;
}

function rawHills(x: number, z: number): number {
  return (
    Math.sin(x * 0.045) * Math.cos(z * 0.04) * 1.3 +
    Math.sin(x * 0.11 + z * 0.07) * 0.4 +
    Math.cos(z * 0.09 - x * 0.03) * 0.35 +
    Math.sin(x * 0.021 + 1.3) * Math.sin(z * 0.018) * 2.2
  );
}

/**
 * Ground height at (x, z). Used by the visible terrain mesh, the physics
 * heightfield, and every prop placement so all three agree exactly.
 */
export function heightAt(x: number, z: number): number {
  const ranchDist = Math.max(Math.abs(x), Math.abs(z)) - 50;
  // Inside the ranch fence keep hills gentle; outside, let them roll.
  const ranchSoft = 0.35 + 0.65 * smooth01(ranchDist / 25);
  let h = rawHills(x, z) * ranchSoft;

  // Wilderness beyond the original map: broad rolling hills
  const cheb = Math.max(Math.abs(x), Math.abs(z));
  const outer = smooth01((cheb - CORE_HALF) / 90);
  if (outer > 0) {
    h +=
      outer *
      (7.5 +
        (Math.sin(x * 0.0085 + 0.7) * Math.cos(z * 0.0072 - 0.4) * 7 + Math.sin(x * 0.019 - z * 0.013) * 3 + Math.cos(z * 0.023 + x * 0.004) * 2.2) * 0.55);
  }
  // Northern mountain range
  const mz = smooth01((-z + L.mountainsZ) / 140);
  if (mz > 0) {
    const ridge = 1 - Math.abs(Math.sin(x * 0.0105 + Math.sin(z * 0.01) * 1.3));
    h += mz * (16 + ridge * 40 + Math.sin(x * 0.031 + z * 0.02) * 6);
  }

  // Creek bed
  const creek = Math.exp(-((x - L.creek.x) ** 2 / 140 + (z - L.creek.z) ** 2 / 30));
  h -= creek * 1.6;

  // Beach slope down into the ocean
  // coastline bends south-west beyond the old map so the sea doesn't end in a straight edge
  const coastX = -20 - Math.max(0, z - 150) * 0.55 + Math.sin(z * 0.025) * Math.min(12, Math.max(0, z - 150) * 0.2);
  const beachK = smooth01((z - 100) / 26) * smooth01((coastX - x) / 20 + 0.5);
  h = h * (1 - beachK) + beachK * (0.15 - smooth01((z - L.oceanZ + 6) / 10) * 1.8);

  // Cave cliff rising east of the caves
  const cliff = smooth01((x - 132) / 6) * smooth01(1 - Math.abs(z - L.caves.z) / 30) * smooth01((190 - x) / 25);
  h += cliff * 7;

  // Mirror Lake
  const ld = Math.hypot(x - L.lake.x, (z - L.lake.z) * 1.25);
  const lk = 1 - smooth01((ld - L.lake.r * 0.7) / (L.lake.r * 0.45));
  if (lk > 0) h = h * (1 - lk) + lk * -3.2;

  // River running south out of the mountains
  const rk = (1 - smooth01((Math.abs(x - riverX(z)) - 6) / 12)) * smooth01((z + 380) / 60);
  if (rk > 0) h = h * (1 - rk) + rk * -2.4;

  // Edge of world berm
  const edge = cheb - (WORLD_HALF - 14);
  if (edge > 0 && !(z > 120 && x < 40)) h += edge * 1.2;

  const mask = padMask(x, z);
  return h * mask;
}

export function isWater(x: number, z: number): boolean {
  return heightAt(x, z) < WATER_LEVEL - 0.05;
}

export function waterDepth(x: number, z: number): number {
  return Math.max(0, WATER_LEVEL - heightAt(x, z));
}

export const TERRAIN_SIZE = WORLD_HALF * 2;
export const TERRAIN_SEGS = 480;

/**
 * Heights for Rapier's heightfield: (nrows+1)*(ncols+1) column-major,
 * row index i follows +Z, column index j follows +X.
 */
export function heightfieldData(): {
  nrows: number;
  ncols: number;
  heights: Float32Array;
  size: number;
} {
  const n = TERRAIN_SEGS;
  const heights = new Float32Array((n + 1) * (n + 1));
  for (let j = 0; j <= n; j++) {
    const x = -WORLD_HALF + (j / n) * TERRAIN_SIZE;
    for (let i = 0; i <= n; i++) {
      const z = -WORLD_HALF + (i / n) * TERRAIN_SIZE;
      heights[i + j * (n + 1)] = heightAt(x, z);
    }
  }
  return { nrows: n, ncols: n, heights, size: TERRAIN_SIZE };
}
