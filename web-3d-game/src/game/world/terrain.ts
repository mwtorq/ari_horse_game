import {
  BUILD_PADS,
  CORE_HALF,
  L,
  WATER_LEVEL,
  WORLD_HALF,
  beachEdgeK,
  inBusyCity,
  pondK,
  underwaterCliffK,
  underwaterK,
  type FlatZone,
} from "./layout.ts";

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
  // Northern mountain range (beyond underwater city)
  const mz = smooth01((-z + L.mountainsZ) / 140);
  if (mz > 0) {
    const ridge = 1 - Math.abs(Math.sin(x * 0.0105 + Math.sin(z * 0.01) * 1.3));
    h += mz * (16 + ridge * 40 + Math.sin(x * 0.031 + z * 0.02) * 6);
  }

  // Desert dunes (SW) — long rolling ridges; must read clearly on the vast map
  const dd = Math.hypot(x - L.desert.x, z - L.desert.z);
  if (dd < L.desert.r * 1.55) {
    const dk = smooth01(1 - dd / (L.desert.r * 1.55));
    const ridge =
      Math.sin(x * 0.028 + z * 0.012) * 5.2 +
      Math.cos(z * 0.033 - x * 0.018) * 3.4 +
      Math.sin((x + z) * 0.055) * 2.0;
    h += dk * (2.0 + Math.max(0, ridge));
  }

  // Tundra plateau + foothills (SE)
  const td = Math.hypot(x - L.tundra.x, z - L.tundra.z);
  if (td < L.tundra.r * 1.4) {
    const tk = smooth01(1 - td / (L.tundra.r * 1.4));
    const peak = Math.max(0, 1 - td / (L.tundra.r * 0.55));
    h += tk * (2.8 + Math.sin(x * 0.022) * 2.2 + peak * peak * 14);
  }

  // Busy city pad stays elevated (NE — no beach)
  if (inBusyCity(x, z)) {
    const ck = smooth01(1 - Math.hypot(x - L.busyCity.x, z - L.busyCity.z) / (L.busyCity.r + 30));
    h = h * (1 - ck * 0.7) + ck * 1.55;
  }

  // Dry land never dips below the water line — water only sits in ponds and the sea
  h = 0.3 + Math.log1p(Math.exp((h - 0.3) / 0.45)) * 0.45;

  // Pond basins
  const pk = pondK(x, z);
  if (pk > 0) h = h * (1 - pk) + pk * -1.7;

  // Underwater mer-city — tiny hidden basin (mostly cave access; no NW crater landmark)
  const uk = underwaterK(x, z);
  if (uk > 0) h = h * (1 - uk) + uk * -2.2;
  // Soft rock notch only — Steve 23:26: NW cave still too big
  const uck = underwaterCliffK(x, z);
  if (uck > 0) h += uck * (2.0 + Math.sin(x * 0.05) * 0.5);

  // Beaches on all map edges except busy city — and not through the mer-city cliff rim
  const beachK = beachEdgeK(x, z) * (1 - Math.min(1, underwaterCliffK(x, z) * 2 + underwaterK(x, z)));
  if (beachK > 0) {
    h = h * (1 - beachK) + beachK * (0.12 - smooth01(beachK) * 1.85);
  }

  // Cave cliff framing the secret passage — soft/low so mouth stays modest
  const cliff = smooth01((x - (L.caves.x + 8)) / 5) * smooth01(1 - Math.abs(z - L.caves.z) / 22) * smooth01((L.caves.x + 45 - x) / 20);
  h += cliff * 4.2;

  // Edge of world berm — leave beach edges open
  const edge = cheb - (WORLD_HALF - 14);
  if (edge > 0 && beachK < 0.35 && !inBusyCity(x, z)) h += edge * 1.2;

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
/** Keep heightfield resolution reasonable as WORLD_HALF grows */
export const TERRAIN_SEGS = 640;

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
