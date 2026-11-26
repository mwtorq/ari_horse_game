import * as THREE from "three";
import { C } from "./colors.ts";
import type { GaitId } from "./gaits.ts";
import { isCanter, isGallop } from "./gaits.ts";
import { Textures } from "./materials.ts";

export type HorsePalette = {
  coat: number;
  dark: number;
  mane: number;
  muzzle: number;
};

export type BreedKind = "morgan" | "thoroughbred" | "quarter" | "arabian" | "paint";

export type HorseOptions = {
  palette?: HorsePalette;
  breed?: BreedKind;
  withRider?: boolean;
  withEnglishTack?: boolean;
  withWesternTack?: boolean;
  scale?: number;
};

export type HorseRig = {
  root: THREE.Group;
  legs: THREE.Group[];
  neck: THREE.Group;
  head: THREE.Group;
  tail: THREE.Group;
  mane: THREE.Group;
  rider: THREE.Group | null;
  body: THREE.Group;
};

export const PALETTES: Record<string, HorsePalette> = {
  /** Closet “Lychee” — soft matte cream */
  lychee: {
    coat: 0xf5ebe0,
    dark: 0xe0d4c4,
    mane: 0xfaf4e8,
    muzzle: 0xe8dcd0,
  },
  adventureChestnut: {
    coat: 0xc07038,
    dark: 0x8a4820,
    mane: 0x2a1810,
    muzzle: 0xb08058,
  },
  dappleGrey: {
    coat: 0xd8d2c8,
    dark: 0xa8a098,
    mane: 0x4a4038,
    muzzle: 0x8a8078,
  },
  bay: {
    coat: 0x6b3a20,
    dark: 0x3a1e10,
    mane: 0x14100c,
    muzzle: 0x5a3828,
  },
  chestnut: {
    coat: 0xb05830,
    dark: 0x8a3820,
    mane: 0x4a2010,
    muzzle: 0x9a6848,
  },
  black: {
    coat: 0x1e1a18,
    dark: 0x0e0c0a,
    mane: 0x0a0806,
    muzzle: 0x2a2420,
  },
  palomino: {
    coat: 0xdcb060,
    dark: 0xb89040,
    mane: 0xf0ead8,
    muzzle: 0xc8a070,
  },
  paint: {
    coat: 0xe8e0d4,
    dark: 0x5a3020,
    mane: 0x2a1810,
    muzzle: 0xc8b8a8,
  },
  buckskin: {
    coat: 0xc4a060,
    dark: 0x2a2018,
    mane: 0x1a1410,
    muzzle: 0xa88858,
  },
};

/** Closet Lychee silhouette — long neck, slender athletic body */
const BREED_SCALE: Record<BreedKind, { body: number; neck: number; legs: number }> = {
  morgan: { body: 0.98, neck: 1.12, legs: 1.06 },
  thoroughbred: { body: 1.0, neck: 1.15, legs: 1.1 },
  quarter: { body: 1.04, neck: 1.05, legs: 1.0 },
  arabian: { body: 0.94, neck: 1.22, legs: 1.08 },
  paint: { body: 1.0, neck: 1.1, legs: 1.04 },
};

/** Soft matte toy surface — Closet polish, not shiny plastic */
function mat(color: number, roughness = 0.72, metalness = 0.03) {
  return new THREE.MeshStandardMaterial({
    color,
    roughness,
    metalness,
    flatShading: false,
    envMapIntensity: 0.28,
  });
}

function leather(color: number = C.saddle) {
  return mat(color, 0.7, 0.08);
}

function addPart(
  parent: THREE.Object3D,
  geo: THREE.BufferGeometry,
  material: THREE.Material,
  pos: [number, number, number],
  rot?: [number, number, number],
  scale?: [number, number, number],
) {
  const m = new THREE.Mesh(geo, material);
  m.position.set(...pos);
  if (rot) m.rotation.set(...rot);
  if (scale) m.scale.set(...scale);
  m.castShadow = true;
  m.receiveShadow = true;
  parent.add(m);
  return m;
}

/**
 * Closet Lychee body — slender cream horse, continuous overlapping prims,
 * long side-draped mane. Tack is minimal (seat only); clothes/tack ignored.
 */
export function createHorseMesh(opts: HorseOptions = {}): HorseRig {
  const palette = opts.palette ?? PALETTES.lychee!;
  const breed = opts.breed ?? "arabian";
  const bs = BREED_SCALE[breed];
  const withRider = opts.withRider ?? true;
  const withTack = opts.withEnglishTack ?? opts.withWesternTack ?? withRider;
  const s = opts.scale ?? 1;

  const root = new THREE.Group();
  root.name = "horse";
  root.scale.setScalar(s);

  // Matte cream coat
  const coat = mat(palette.coat, 0.78, 0.02);
  if (palette === PALETTES.dappleGrey) {
    coat.map = Textures.coatDapple;
    coat.map.repeat.set(2.5, 2.5);
    coat.color = new THREE.Color(0xffffff);
    coat.roughness = 0.72;
  }
  const dark = mat(palette.dark, 0.76, 0.02);
  const maneMat = mat(palette.mane, 0.82, 0.015);
  const muzzleMat = mat(palette.muzzle, 0.74, 0.02);
  const leatherMat = leather(0x4a3428);
  const leatherDark = leather(0x2e2018);
  const metalBit = mat(0xb8b4a8, 0.4, 0.45);

  const body = new THREE.Group();
  root.add(body);

  // Slender athletic barrel — continuous
  addPart(
    body,
    new THREE.CapsuleGeometry(0.27 * bs.body, 1.12 * bs.body, 10, 18),
    coat,
    [0, 1.28, 0],
    [0, 0, Math.PI / 2],
  );
  // Chest — deep overlap into neck
  addPart(
    body,
    new THREE.SphereGeometry(0.3 * bs.body, 16, 14),
    coat,
    [0.5, 1.3, 0],
    undefined,
    [1.25, 1.02, 1.05],
  );
  // Haunches
  addPart(
    body,
    new THREE.SphereGeometry(0.3 * bs.body, 16, 14),
    coat,
    [-0.5, 1.28, 0],
    undefined,
    [1.28, 1.05, 1.08],
  );
  // Withers ridge
  addPart(
    body,
    new THREE.SphereGeometry(0.14, 12, 10),
    coat,
    [0.18, 1.5, 0],
    undefined,
    [1.8, 0.42, 0.58],
  );
  // Soft belly
  addPart(
    body,
    new THREE.SphereGeometry(0.22 * bs.body, 12, 10),
    coat,
    [0, 1.05, 0],
    undefined,
    [1.9, 0.48, 0.85],
  );

  // Long arched neck — rooted deep in chest
  const neck = new THREE.Group();
  neck.position.set(0.58, 1.38, 0);
  body.add(neck);
  addPart(
    neck,
    new THREE.SphereGeometry(0.2 * bs.neck, 14, 12),
    coat,
    [-0.1, 0.0, 0],
    undefined,
    [1.2, 1.2, 1.1],
  );
  addPart(
    neck,
    new THREE.CapsuleGeometry(0.13 * bs.neck, 0.68 * bs.neck, 6, 14),
    coat,
    [0.28, 0.36, 0],
    [0, 0, -0.72],
  );
  addPart(
    neck,
    new THREE.SphereGeometry(0.16 * bs.neck, 12, 10),
    coat,
    [0.12, 0.14, 0],
    undefined,
    [1.05, 1.2, 0.95],
  );
  // Upper neck into head
  addPart(
    neck,
    new THREE.SphereGeometry(0.14 * bs.neck, 12, 10),
    coat,
    [0.42, 0.52, 0],
    undefined,
    [1.1, 1.05, 0.95],
  );

  // Fine head — large eyes, delicate muzzle
  const head = new THREE.Group();
  head.position.set(0.55 * bs.neck, 0.68 * bs.neck, 0);
  neck.add(head);
  addPart(
    head,
    new THREE.SphereGeometry(0.175, 14, 12),
    coat,
    [-0.04, 0.0, 0],
    undefined,
    [1.4, 0.92, 0.78],
  );
  addPart(
    head,
    new THREE.CylinderGeometry(0.055, 0.085, 0.28, 12),
    muzzleMat,
    [0.26, -0.04, 0],
    [0, 0, Math.PI / 2],
  );
  addPart(head, new THREE.SphereGeometry(0.06, 10, 8), muzzleMat, [0.4, -0.05, 0]);
  // Soft nostrils
  addPart(head, new THREE.SphereGeometry(0.018, 6, 5), mat(0xc8b8a8, 0.7), [0.42, -0.06, 0.03]);
  addPart(head, new THREE.SphereGeometry(0.018, 6, 5), mat(0xc8b8a8, 0.7), [0.42, -0.06, -0.03]);
  const earGeo = new THREE.ConeGeometry(0.035, 0.14, 6);
  addPart(head, earGeo, coat, [0.0, 0.18, 0.08], [0.1, 0, -0.2]);
  addPart(head, earGeo.clone(), coat, [0.0, 0.18, -0.08], [-0.1, 0, -0.2]);
  // Large expressive dark eyes
  const eyeMat = mat(0x1a100c, 0.25, 0.08);
  addPart(head, new THREE.SphereGeometry(0.038, 10, 8), eyeMat, [0.1, 0.04, 0.115]);
  addPart(head, new THREE.SphereGeometry(0.038, 10, 8), eyeMat, [0.1, 0.04, -0.115]);
  addPart(head, new THREE.SphereGeometry(0.012, 6, 5), mat(0xffffff, 0.15), [0.125, 0.055, 0.13]);
  addPart(head, new THREE.SphereGeometry(0.012, 6, 5), mat(0xffffff, 0.15), [0.125, 0.055, -0.13]);

  // Thick flowing mane — draped to one side (Closet Lychee)
  const mane = new THREE.Group();
  neck.add(mane);
  for (let i = 0; i < 14; i++) {
    const len = 0.32 + (i % 4) * 0.06;
    const tuft = new THREE.Mesh(new THREE.ConeGeometry(0.055, len, 7), maneMat);
    tuft.position.set(
      -0.02 + i * 0.048,
      0.4 - i * 0.028,
      0.08 + Math.sin(i * 0.4) * 0.03,
    );
    tuft.rotation.z = 0.55 + i * 0.025;
    tuft.rotation.y = 0.55;
    tuft.rotation.x = 0.15;
    tuft.castShadow = true;
    mane.add(tuft);
  }
  // Soft layered under-mane
  for (let i = 0; i < 8; i++) {
    const tuft = new THREE.Mesh(new THREE.ConeGeometry(0.045, 0.28, 6), maneMat);
    tuft.position.set(0.05 + i * 0.06, 0.28 - i * 0.02, 0.12);
    tuft.rotation.z = 0.85;
    tuft.rotation.y = 0.7;
    tuft.castShadow = true;
    mane.add(tuft);
  }
  // Forelock bangs
  addPart(head, new THREE.ConeGeometry(0.065, 0.22, 6), maneMat, [0.04, 0.12, 0.05], [0.15, 0.4, 0.9]);
  addPart(head, new THREE.ConeGeometry(0.05, 0.18, 6), maneMat, [0.08, 0.1, -0.02], [0, -0.2, 0.95]);

  // Full cream tail from dock
  const tail = new THREE.Group();
  tail.position.set(-0.72, 1.32, 0);
  body.add(tail);
  addPart(tail, new THREE.SphereGeometry(0.11, 10, 8), maneMat, [0.06, 0.0, 0]);
  addPart(tail, new THREE.ConeGeometry(0.12, 1.05, 9), maneMat, [-0.3, -0.32, 0], [0, 0, 0.45]);
  addPart(
    tail,
    new THREE.ConeGeometry(0.09, 0.85, 8),
    maneMat,
    [-0.38, -0.5, 0.04],
    [0.1, 0, 0.5],
  );
  addPart(
    tail,
    new THREE.ConeGeometry(0.07, 0.65, 7),
    maneMat,
    [-0.42, -0.55, -0.04],
    [-0.08, 0, 0.52],
  );

  // Slender legs — socketed deep into body
  const legs: THREE.Group[] = [];
  const legDefs: [number, number][] = [
    [0.38, 0.15],
    [0.38, -0.15],
    [-0.38, 0.15],
    [-0.38, -0.15],
  ];
  const legLen = bs.legs;
  for (const [x, z] of legDefs) {
    const leg = new THREE.Group();
    leg.position.set(x, 1.2, z);
    body.add(leg);
    addPart(leg, new THREE.SphereGeometry(0.1, 12, 10), coat, [0, 0.04, 0]);
    addPart(
      leg,
      new THREE.CapsuleGeometry(0.06, 0.4 * legLen, 4, 10),
      coat,
      [0, -0.26 * legLen, 0],
    );
    addPart(leg, new THREE.SphereGeometry(0.055, 10, 8), coat, [0, -0.48 * legLen, 0]);
    addPart(
      leg,
      new THREE.CapsuleGeometry(0.045, 0.36 * legLen, 4, 10),
      dark,
      [0, -0.72 * legLen, 0],
    );
    addPart(
      leg,
      new THREE.CylinderGeometry(0.042, 0.05, 0.085, 8),
      mat(0x4a4038, 0.85),
      [0, -0.98 * legLen, 0.01],
    );
    legs.push(leg);
  }

  if (withTack) {
    // Minimal saddle for seat — clothes/tack styling ignored
    addMinimalSaddle(body, neck, head, leatherMat, leatherDark, metalBit);
  }

  let rider: THREE.Group | null = null;
  if (withRider) {
    rider = createRider();
    rider.position.set(0.0, 1.5, 0);
    rider.scale.set(0.9, 1.0, 0.9);
    body.add(rider);
  }

  if (breed === "paint" || palette === PALETTES.paint) {
    addPart(
      body,
      new THREE.SphereGeometry(0.24, 10, 8),
      dark,
      [0.15, 1.28, 0.24],
      undefined,
      [1.1, 0.8, 0.4],
    );
  }

  return { root, legs, neck, head, tail, mane, rider, body };
}

/** Simple seat + bridle — not styled to Closet outfit */
function addMinimalSaddle(
  body: THREE.Group,
  neck: THREE.Group,
  head: THREE.Group,
  leatherMat: THREE.Material,
  leatherDark: THREE.Material,
  metalBit: THREE.Material,
) {
  const saddle = new THREE.Group();
  saddle.position.set(0.02, 1.45, 0);
  body.add(saddle);
  addPart(saddle, new THREE.BoxGeometry(0.44, 0.07, 0.46), leatherMat, [0, 0.04, 0]);
  addPart(
    saddle,
    new THREE.SphereGeometry(0.18, 10, 8),
    leatherDark,
    [0.0, 0.09, 0],
    undefined,
    [1.15, 0.5, 0.9],
  );
  addPart(saddle, new THREE.BoxGeometry(0.48, 0.03, 0.52), mat(0xe8e0d4, 0.85), [0, -0.02, 0]);
  for (const side of [1, -1]) {
    addPart(saddle, new THREE.BoxGeometry(0.028, 0.42, 0.02), leatherDark, [
      0.04,
      -0.18,
      side * 0.26,
    ]);
    const iron = new THREE.Mesh(new THREE.TorusGeometry(0.065, 0.012, 5, 10), metalBit);
    iron.position.set(0.04, -0.4, side * 0.26);
    iron.rotation.x = Math.PI / 2;
    iron.castShadow = true;
    saddle.add(iron);
  }
  addPart(
    body,
    new THREE.TorusGeometry(0.4, 0.022, 5, 16, Math.PI),
    leatherDark,
    [0.02, 1.12, 0],
    [Math.PI / 2, 0, 0],
  );
  addPart(
    head,
    new THREE.TorusGeometry(0.16, 0.012, 5, 14),
    leatherMat,
    [0.04, 0.07, 0],
    [0.3, Math.PI / 2, 0],
  );
  addPart(
    head,
    new THREE.TorusGeometry(0.11, 0.01, 5, 12),
    leatherMat,
    [0.26, -0.02, 0],
    [0, Math.PI / 2, 0],
  );
  const reinL = new THREE.Mesh(
    new THREE.TubeGeometry(
      new THREE.CatmullRomCurve3([
        new THREE.Vector3(0.36, -0.04, 0.08),
        new THREE.Vector3(0.05, 0.12, 0.15),
        new THREE.Vector3(-0.48, 0.3, 0.18),
      ]),
      10,
      0.009,
      5,
      false,
    ),
    leatherDark,
  );
  reinL.castShadow = true;
  head.add(reinL);
  const reinR = reinL.clone();
  reinR.scale.z = -1;
  head.add(reinR);
  void neck;
}

/**
 * Closet Barbie body — slim waist, long legs, warm brown skin, teal sculpted bun.
 * Outfit is plain/minimal (clothes ignored).
 */
function createRider(): THREE.Group {
  const rider = new THREE.Group();
  // Warm medium-dark skin from Closet
  const skin = mat(0xc48a68, 0.65, 0.03);
  const top = mat(0x4a4a50, 0.7, 0.03);
  const pants = mat(0x3a3a42, 0.72, 0.03);
  const boots = mat(0x2a2220, 0.75, 0.05);
  // Vibrant teal / blue-green hair
  const hairMat = mat(0x5ec8d8, 0.55, 0.06);

  // Hips → waist → torso continuous (Barbie slim)
  addPart(rider, new THREE.SphereGeometry(0.11, 12, 10), pants, [0, 0.05, 0], undefined, [
    1.0,
    0.6,
    0.9,
  ]);
  addPart(rider, new THREE.SphereGeometry(0.07, 10, 8), pants, [0, 0.16, 0]); // tiny waist
  addPart(rider, new THREE.CapsuleGeometry(0.085, 0.26, 5, 10), top, [0, 0.38, 0]);
  addPart(rider, new THREE.SphereGeometry(0.095, 12, 10), top, [0, 0.52, 0], undefined, [
    1.3,
    0.5,
    0.85,
  ]);

  // Arms connected at shoulders
  for (const side of [1, -1]) {
    addPart(rider, new THREE.SphereGeometry(0.04, 8, 6), top, [0.02, 0.5, side * 0.14]);
    addPart(
      rider,
      new THREE.CapsuleGeometry(0.03, 0.28, 4, 8),
      top,
      [0.06, 0.38, side * 0.18],
      [side * 0.9, 0, side * 0.3],
    );
    addPart(
      rider,
      new THREE.CapsuleGeometry(0.028, 0.22, 4, 8),
      skin,
      [0.14, 0.22, side * 0.26],
      [side * 0.5, 0, side * 0.2],
    );
    addPart(rider, new THREE.SphereGeometry(0.028, 8, 6), skin, [0.18, 0.12, side * 0.28]);
  }

  // Neck + head continuous
  addPart(rider, new THREE.CylinderGeometry(0.035, 0.042, 0.09, 10), skin, [0, 0.62, 0]);
  // Petite stylized head
  addPart(rider, new THREE.SphereGeometry(0.1, 14, 12), skin, [0, 0.74, 0]);
  // Large stylized eyes
  const eyeWhite = mat(0xf8f4f0, 0.4);
  const iris = mat(0x3a2818, 0.3);
  addPart(rider, new THREE.SphereGeometry(0.022, 8, 6), eyeWhite, [0.06, 0.75, 0.07]);
  addPart(rider, new THREE.SphereGeometry(0.022, 8, 6), eyeWhite, [0.06, 0.75, -0.07]);
  addPart(rider, new THREE.SphereGeometry(0.012, 6, 5), iris, [0.075, 0.75, 0.072]);
  addPart(rider, new THREE.SphereGeometry(0.012, 6, 5), iris, [0.075, 0.75, -0.072]);
  // Small nose / lips hint
  addPart(rider, new THREE.SphereGeometry(0.018, 6, 5), skin, [0.09, 0.72, 0], undefined, [
    0.7,
    0.6,
    0.5,
  ]);
  addPart(rider, new THREE.SphereGeometry(0.015, 6, 5), mat(0xc07070, 0.5), [0.08, 0.68, 0]);

  // Sculpted teal bun — thick coiled mass on top
  addPart(
    rider,
    new THREE.SphereGeometry(0.095, 12, 10),
    hairMat,
    [0, 0.78, -0.02],
    undefined,
    [1.08, 0.9, 1.05],
  );
  addPart(rider, new THREE.SphereGeometry(0.1, 12, 10), hairMat, [0, 0.92, -0.02]);
  addPart(
    rider,
    new THREE.TorusGeometry(0.07, 0.035, 8, 14),
    hairMat,
    [0, 0.94, -0.02],
    [Math.PI / 2, 0, 0],
  );
  // Side coils
  addPart(rider, new THREE.SphereGeometry(0.05, 8, 6), hairMat, [0.02, 0.86, 0.08]);
  addPart(rider, new THREE.SphereGeometry(0.05, 8, 6), hairMat, [0.02, 0.86, -0.08]);
  // Soft fringe at forehead
  addPart(
    rider,
    new THREE.SphereGeometry(0.04, 8, 6),
    hairMat,
    [0.06, 0.8, 0],
    undefined,
    [0.9, 0.5, 1.2],
  );

  // Long legs — Barbie proportion (thigh+calf longer than torso)
  for (const side of [1, -1]) {
    addPart(rider, new THREE.SphereGeometry(0.05, 10, 8), pants, [0.02, 0.0, side * 0.09]);
    addPart(
      rider,
      new THREE.CapsuleGeometry(0.042, 0.36, 4, 8),
      pants,
      [0.02, -0.16, side * 0.13],
      [side * 0.95, 0, 0],
    );
    addPart(rider, new THREE.SphereGeometry(0.04, 8, 6), pants, [0.02, -0.36, side * 0.26]);
    addPart(
      rider,
      new THREE.CapsuleGeometry(0.038, 0.32, 4, 8),
      pants,
      [0.02, -0.5, side * 0.3],
      [side * 0.2, 0, 0],
    );
    addPart(
      rider,
      new THREE.CapsuleGeometry(0.035, 0.14, 4, 8),
      boots,
      [0.02, -0.68, side * 0.32],
      [side * 0.1, 0, 0],
    );
  }

  return rider;
}

export function animateHorse(
  rig: HorseRig,
  gait: GaitId,
  speed: number,
  dt: number,
  phase: { t: number },
): number {
  const cadence =
    gait === "halt"
      ? 0
      : gait === "walk"
        ? 3.6
        : gait === "trot"
          ? 6.4
          : gait === "canter"
            ? 3.35
            : 4.6;
  const speedFactor =
    gait === "halt" ? 0 : Math.min(1.1, 0.4 + speed / Math.max(0.8, GAIT_REF[gait]));
  phase.t += dt * cadence * speedFactor;

  const blend = 1 - Math.exp(-10 * dt);
  const baseY = 1.2;
  let bob = 0;

  if (gait === "halt") {
    rig.legs.forEach((leg) => {
      leg.rotation.z += (0 - leg.rotation.z) * blend;
      leg.position.y += (baseY - leg.position.y) * blend;
    });
  } else if (isCanter(gait)) {
    const cycle = ((phase.t % (Math.PI * 2)) + Math.PI * 2) % (Math.PI * 2);
    const u = cycle / (Math.PI * 2);
    const swing = (start: number, end: number, t: number) => {
      if (t < start || t > end) return 0;
      const x = (t - start) / (end - start);
      return Math.sin(x * Math.PI);
    };
    const hr = swing(0.0, 0.24, u);
    const diag = swing(0.22, 0.5, u);
    const fl = swing(0.46, 0.68, u);
    const susp = swing(0.66, 0.96, u);
    const amp = 0.58;
    const targets = [
      fl * amp - susp * 0.06,
      diag * amp * 0.88 - hr * 0.04,
      diag * amp * 0.92,
      hr * amp - fl * 0.05,
    ];
    rig.legs.forEach((leg, i) => {
      const lift = Math.max(0, targets[i]!) * 0.15 + susp * 0.055;
      leg.rotation.z += (targets[i]! - leg.rotation.z) * blend;
      leg.position.y += (baseY + lift - leg.position.y) * blend;
    });
    bob =
      (hr * 0.022 + diag * 0.036 + fl * 0.048 + susp * 0.09) * (speed > 0.5 ? 1 : 0.35);
    const rock = Math.sin(u * Math.PI * 2 - 0.55) * 0.05;
    const roll = (diag - hr) * 0.032;
    rig.neck.rotation.z += (-0.13 + rock - roll - rig.neck.rotation.z) * blend;
    rig.head.rotation.x += (rock * 0.65 - rig.head.rotation.x) * blend;
    if (rig.rider) {
      rig.rider.position.y += (1.5 + bob * 0.9 - rig.rider.position.y) * blend;
      rig.rider.rotation.z += (-rock * 0.5 + roll - rig.rider.rotation.z) * blend;
    }
    rig.tail.rotation.y += (Math.sin(u * Math.PI * 2) * 0.2 - rig.tail.rotation.y) * blend;
    rig.tail.rotation.z += (0.18 + susp * 0.16 - rig.tail.rotation.z) * blend;
    return bob;
  } else if (isGallop(gait)) {
    const cycle = ((phase.t % (Math.PI * 2)) + Math.PI * 2) % (Math.PI * 2);
    const u = cycle / (Math.PI * 2);
    const swing = (start: number, end: number, t: number) => {
      if (t < start || t > end) return 0;
      const x = (t - start) / (end - start);
      return Math.sin(x * Math.PI);
    };
    const hr = swing(0.0, 0.2, u);
    const hl = swing(0.15, 0.38, u);
    const fr = swing(0.34, 0.55, u);
    const fl = swing(0.5, 0.72, u);
    const hang = swing(0.7, 0.98, u);
    const amp = 0.68;
    const targets = [
      fl * amp + hang * 0.1,
      fr * amp + hang * 0.1,
      hl * amp + hang * 0.08,
      hr * amp + hang * 0.06,
    ];
    rig.legs.forEach((leg, i) => {
      const lift = Math.max(0, targets[i]!) * 0.18 + hang * 0.07;
      leg.rotation.z += (targets[i]! - leg.rotation.z) * blend;
      leg.position.y += (baseY + lift - leg.position.y) * blend;
    });
    bob =
      (hr * 0.02 + hl * 0.03 + fr * 0.04 + fl * 0.05 + hang * 0.1) *
      (speed > 0.5 ? 1 : 0.3);
    const rock = Math.sin(u * Math.PI * 2) * 0.06;
    rig.neck.rotation.z += (-0.16 + rock - rig.neck.rotation.z) * blend;
    rig.head.rotation.x += (rock * 0.7 - 0.05 - rig.head.rotation.x) * blend;
    if (rig.rider) {
      rig.rider.position.y += (1.5 + bob * 1.05 - rig.rider.position.y) * blend;
      rig.rider.rotation.z += (-rock * 0.55 - rig.rider.rotation.z) * blend;
    }
    rig.tail.rotation.y += (Math.sin(u * Math.PI * 2) * 0.28 - rig.tail.rotation.y) * blend;
    rig.tail.rotation.z += (0.22 + hang * 0.2 - rig.tail.rotation.z) * blend;
    return bob;
  } else {
    const amp = gait === "walk" ? 0.26 : 0.36;
    const offsets =
      gait === "trot" ? [0, Math.PI, Math.PI, 0] : [0, Math.PI * 0.5, Math.PI, Math.PI * 1.5];
    rig.legs.forEach((leg, i) => {
      const wave = Math.sin(phase.t + offsets[i]!);
      const targetRot = wave * amp;
      const lift = Math.max(0, wave) * amp * 0.07;
      leg.rotation.z += (targetRot - leg.rotation.z) * blend;
      leg.position.y += (baseY + lift - leg.position.y) * blend;
    });
    bob =
      Math.sin(phase.t * (gait === "trot" ? 2 : 1.15)) *
      amp *
      0.026 *
      (speed > 0.3 ? 1 : 0);
  }

  if (rig.rider) {
    rig.rider.position.y += (1.5 + bob * 0.55 - rig.rider.position.y) * blend;
    const lean = -Math.sin(phase.t) * 0.018;
    rig.rider.rotation.z += (lean - rig.rider.rotation.z) * blend;
  }

  const neckBase = gait === "halt" ? -0.04 : -0.08;
  rig.neck.rotation.z += (neckBase + Math.sin(phase.t * 0.45) * 0.035 - rig.neck.rotation.z) * blend;
  rig.head.rotation.x += (Math.sin(phase.t * 0.55) * 0.028 - rig.head.rotation.x) * blend;
  rig.tail.rotation.y += (Math.sin(phase.t * 0.8) * 0.16 - rig.tail.rotation.y) * blend;
  rig.tail.rotation.z += (0.1 + Math.sin(phase.t) * 0.055 - rig.tail.rotation.z) * blend;

  return bob;
}

const GAIT_REF: Record<GaitId, number> = {
  halt: 1,
  walk: 1.45,
  trot: 3.4,
  canter: 5.6,
  gallop: 8.2,
};
