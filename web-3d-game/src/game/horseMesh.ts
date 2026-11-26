import * as THREE from "three";
import { mergeGeometries } from "three/examples/jsm/utils/BufferGeometryUtils.js";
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
  lychee: {
    coat: 0xe8d2b4,
    dark: 0xd2bc9c,
    mane: 0xf4ebda,
    muzzle: 0xdcc6ae,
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

const BREED_SCALE: Record<BreedKind, { body: number; neck: number; legs: number }> = {
  morgan: { body: 0.98, neck: 1.08, legs: 1.05 },
  thoroughbred: { body: 1.0, neck: 1.12, legs: 1.1 },
  quarter: { body: 1.04, neck: 1.02, legs: 1.0 },
  arabian: { body: 0.95, neck: 1.16, legs: 1.08 },
  paint: { body: 1.0, neck: 1.06, legs: 1.04 },
};

function dollMat(color: number, roughness = 0.36): THREE.MeshPhysicalMaterial {
  return new THREE.MeshPhysicalMaterial({
    color,
    roughness,
    metalness: 0.04,
    clearcoat: 0.6,
    clearcoatRoughness: 0.3,
    envMapIntensity: 0.75,
    flatShading: false,
  });
}

function leather(color: number = C.saddle) {
  return new THREE.MeshStandardMaterial({ color, roughness: 0.62, metalness: 0.08 });
}

function add(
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

function placed(
  geo: THREE.BufferGeometry,
  pos: [number, number, number],
  rot?: [number, number, number],
  scale?: [number, number, number],
) {
  const g = geo.clone();
  const m = new THREE.Matrix4().compose(
    new THREE.Vector3(...pos),
    new THREE.Quaternion().setFromEuler(new THREE.Euler(...(rot ?? [0, 0, 0]))),
    new THREE.Vector3(...(scale ?? [1, 1, 1])),
  );
  g.applyMatrix4(m);
  return g;
}

/** Soft hair volume — elongated ellipsoid */
function fluff(
  parent: THREE.Object3D,
  mat: THREE.Material,
  pos: [number, number, number],
  scale: [number, number, number],
  rot?: [number, number, number],
) {
  return add(parent, new THREE.SphereGeometry(1, 16, 14), mat, pos, rot, scale);
}

/**
 * Closet-inspired cream horse + Barbie rider.
 * Merged torso, single neck capsule, soft mane volumes, clearcoat toy plastic.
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

  const coat = dollMat(palette.coat, 0.36);
  if (palette === PALETTES.dappleGrey) {
    coat.map = Textures.coatDapple;
    coat.map.repeat.set(2.5, 2.5);
    coat.color = new THREE.Color(0xffffff);
    coat.roughness = 0.4;
  }
  const dark = dollMat(palette.dark, 0.4);
  const maneMat = dollMat(palette.mane, 0.42);
  const maneDeep = dollMat(new THREE.Color(palette.mane).offsetHSL(0, 0, -0.1).getHex(), 0.48);
  const muzzleMat = dollMat(palette.muzzle, 0.4);
  const leatherMat = leather(0x3e2c22);
  const leatherDark = leather(0x2a1c14);
  const metalBit = new THREE.MeshStandardMaterial({
    color: 0xc0bcb0,
    roughness: 0.3,
    metalness: 0.55,
  });

  const body = new THREE.Group();
  root.add(body);

  const b = bs.body;
  // Merged continuous torso — one draw, one surface
  const torsoGeo = mergeGeometries(
    [
      placed(new THREE.SphereGeometry(0.3 * b, 24, 18), [0, 1.28, 0], undefined, [1.9, 0.95, 1.05]),
      placed(new THREE.SphereGeometry(0.28 * b, 20, 16), [0.5, 1.3, 0], undefined, [
        1.2,
        1.05,
        1.08,
      ]),
      placed(new THREE.SphereGeometry(0.3 * b, 20, 16), [-0.48, 1.28, 0], undefined, [
        1.25,
        1.08,
        1.12,
      ]),
      placed(new THREE.SphereGeometry(0.14, 16, 12), [0.2, 1.5, 0], undefined, [1.7, 0.48, 0.65]),
      placed(new THREE.SphereGeometry(0.22 * b, 16, 12), [0.02, 1.06, 0], undefined, [
        1.85,
        0.48,
        0.88,
      ]),
      placed(new THREE.SphereGeometry(0.18 * b, 16, 14), [0.62, 1.4, 0], undefined, [
        1.05,
        1.1,
        1.0,
      ]),
    ],
    false,
  )!;
  torsoGeo.computeVertexNormals();
  const torso = new THREE.Mesh(torsoGeo, coat);
  torso.castShadow = true;
  torso.receiveShadow = true;
  body.add(torso);

  // Neck — ONE capsule, deeply overlapping torso blend
  const neck = new THREE.Group();
  neck.position.set(0.6, 1.4, 0);
  body.add(neck);
  add(
    neck,
    new THREE.CapsuleGeometry(0.14 * bs.neck, 0.7 * bs.neck, 8, 20),
    coat,
    [0.24, 0.34, 0],
    [0, 0, -0.72],
  );
  add(
    neck,
    new THREE.SphereGeometry(0.15 * bs.neck, 16, 14),
    coat,
    [0.5, 0.66, 0],
    undefined,
    [1.05, 1.0, 0.95],
  );

  // Head — smooth volumes, features on surface
  const head = new THREE.Group();
  head.position.set(0.58 * bs.neck, 0.78 * bs.neck, 0);
  neck.add(head);

  add(head, new THREE.SphereGeometry(0.155, 18, 16), coat, [0, 0.02, 0], undefined, [
    1.35,
    0.95,
    0.85,
  ]);
  add(head, new THREE.SphereGeometry(0.09, 14, 12), coat, [0.16, -0.03, 0], undefined, [
    1.2,
    0.7,
    0.78,
  ]);
  add(
    head,
    new THREE.CapsuleGeometry(0.05, 0.16, 6, 12),
    muzzleMat,
    [0.3, -0.04, 0],
    [0, 0, Math.PI / 2],
  );
  add(head, new THREE.SphereGeometry(0.05, 12, 10), muzzleMat, [0.4, -0.05, 0]);
  add(head, new THREE.SphereGeometry(0.014, 8, 6), dollMat(0xb89880), [0.44, -0.06, 0.028]);
  add(head, new THREE.SphereGeometry(0.014, 8, 6), dollMat(0xb89880), [0.44, -0.06, -0.028]);

  const ear = new THREE.ConeGeometry(0.028, 0.11, 8);
  add(head, ear, coat, [0.02, 0.16, 0.07], [0.12, 0.08, -0.22]);
  add(head, ear.clone(), coat, [0.02, 0.16, -0.07], [-0.12, -0.08, -0.22]);

  // Large eyes flush on cheeks
  const eyeW = dollMat(0xfff8f0, 0.22);
  const eyeD = dollMat(0x1a100c, 0.18);
  for (const side of [1, -1]) {
    add(head, new THREE.SphereGeometry(0.036, 12, 10), eyeW, [0.1, 0.05, side * 0.105]);
    add(head, new THREE.SphereGeometry(0.022, 10, 8), eyeD, [0.118, 0.05, side * 0.11]);
    add(head, new THREE.SphereGeometry(0.009, 8, 6), dollMat(0xffffff, 0.1), [
      0.13,
      0.06,
      side * 0.118,
    ]);
  }

  // Mane — soft side cascade (ellipsoids, not blades)
  const mane = new THREE.Group();
  neck.add(mane);
  fluff(mane, maneMat, [0.12, 0.38, 0.02], [0.2, 0.07, 0.08]);
  fluff(mane, maneMat, [0.28, 0.5, 0.02], [0.18, 0.065, 0.075]);
  fluff(mane, maneDeep, [0.1, 0.28, 0.12], [0.1, 0.2, 0.1], [0.4, 0.5, 0.3]);
  fluff(mane, maneMat, [0.22, 0.36, 0.14], [0.11, 0.24, 0.11], [0.45, 0.45, 0.25]);
  fluff(mane, maneDeep, [0.34, 0.44, 0.13], [0.1, 0.22, 0.1], [0.5, 0.4, 0.2]);
  fluff(mane, maneMat, [0.42, 0.52, 0.11], [0.09, 0.18, 0.09], [0.55, 0.35, 0.15]);
  fluff(mane, maneDeep, [0.16, 0.18, 0.16], [0.09, 0.2, 0.1], [0.7, 0.5, 0.2]);
  fluff(mane, maneMat, [0.3, 0.26, 0.17], [0.1, 0.22, 0.11], [0.65, 0.45, 0.2]);
  fluff(head, maneMat, [0.06, 0.12, 0.04], [0.08, 0.12, 0.07], [0.5, 0.2, 0.8]);
  fluff(head, maneDeep, [0.08, 0.1, -0.02], [0.06, 0.1, 0.05], [0.4, -0.15, 0.85]);

  // Tail — soft hanging volumes
  const tail = new THREE.Group();
  tail.position.set(-0.7, 1.34, 0);
  body.add(tail);
  add(tail, new THREE.SphereGeometry(0.1, 14, 12), maneMat, [0.02, 0, 0]);
  fluff(tail, maneMat, [-0.2, -0.22, 0], [0.12, 0.28, 0.12], [0.2, 0, 0.5]);
  fluff(tail, maneDeep, [-0.34, -0.48, 0.03], [0.11, 0.3, 0.11], [0.15, 0.1, 0.55]);
  fluff(tail, maneMat, [-0.42, -0.68, -0.02], [0.09, 0.26, 0.09], [0.1, -0.05, 0.55]);
  fluff(tail, maneDeep, [-0.48, -0.82, 0.04], [0.08, 0.2, 0.08], [0.12, 0.08, 0.5]);

  // Legs
  const legs: THREE.Group[] = [];
  const legDefs: [number, number][] = [
    [0.35, 0.135],
    [0.35, -0.135],
    [-0.35, 0.135],
    [-0.35, -0.135],
  ];
  const legLen = bs.legs;
  for (const [x, z] of legDefs) {
    const leg = new THREE.Group();
    leg.position.set(x, 1.16, z);
    body.add(leg);
    add(leg, new THREE.SphereGeometry(0.095, 14, 12), coat, [0, 0.08, 0]);
    add(leg, new THREE.CapsuleGeometry(0.052, 0.4 * legLen, 6, 12), coat, [0, -0.22 * legLen, 0]);
    add(leg, new THREE.SphereGeometry(0.048, 10, 8), coat, [0, -0.45 * legLen, 0]);
    add(leg, new THREE.CapsuleGeometry(0.038, 0.36 * legLen, 6, 12), dark, [0, -0.7 * legLen, 0]);
    add(leg, new THREE.SphereGeometry(0.038, 8, 6), dark, [0, -0.92 * legLen, 0.01]);
    add(
      leg,
      new THREE.CylinderGeometry(0.034, 0.046, 0.07, 10),
      new THREE.MeshStandardMaterial({ color: 0x4a4036, roughness: 0.7 }),
      [0, -0.99 * legLen, 0.012],
    );
    legs.push(leg);
  }

  if (withTack) addMinimalSaddle(body, head, leatherMat, leatherDark, metalBit);

  let rider: THREE.Group | null = null;
  if (withRider) {
    rider = createRider();
    rider.position.set(0.02, 1.5, 0);
    rider.scale.set(1.05, 1.08, 1.05);
    body.add(rider);
  }

  if (breed === "paint" || palette === PALETTES.paint) {
    add(body, new THREE.SphereGeometry(0.2, 12, 10), dark, [0.1, 1.28, 0.2], undefined, [
      1.1,
      0.7,
      0.35,
    ]);
  }

  return { root, legs, neck, head, tail, mane, rider, body };
}

function addMinimalSaddle(
  body: THREE.Group,
  head: THREE.Group,
  leatherMat: THREE.Material,
  leatherDark: THREE.Material,
  metalBit: THREE.Material,
) {
  const saddle = new THREE.Group();
  saddle.position.set(0.02, 1.48, 0);
  body.add(saddle);
  add(saddle, new THREE.BoxGeometry(0.4, 0.07, 0.42), leatherMat, [0, 0.04, 0]);
  add(saddle, new THREE.SphereGeometry(0.15, 12, 10), leatherDark, [0, 0.09, 0], undefined, [
    1.15,
    0.5,
    0.95,
  ]);
  add(saddle, new THREE.BoxGeometry(0.46, 0.03, 0.5), dollMat(0xe8e0d8, 0.65), [0, -0.02, 0]);
  for (const side of [1, -1]) {
    add(saddle, new THREE.BoxGeometry(0.022, 0.4, 0.016), leatherDark, [
      0.03,
      -0.16,
      side * 0.22,
    ]);
    const iron = new THREE.Mesh(new THREE.TorusGeometry(0.055, 0.01, 5, 10), metalBit);
    iron.position.set(0.03, -0.38, side * 0.22);
    iron.rotation.x = Math.PI / 2;
    iron.castShadow = true;
    saddle.add(iron);
  }
  add(
    body,
    new THREE.TorusGeometry(0.36, 0.018, 5, 16, Math.PI),
    leatherDark,
    [0.02, 1.12, 0],
    [Math.PI / 2, 0, 0],
  );
  add(
    head,
    new THREE.TorusGeometry(0.15, 0.01, 5, 14),
    leatherMat,
    [0.04, 0.06, 0],
    [0.25, Math.PI / 2, 0],
  );
  add(
    head,
    new THREE.TorusGeometry(0.1, 0.009, 5, 12),
    leatherMat,
    [0.28, -0.03, 0],
    [0, Math.PI / 2, 0],
  );
  const reinL = new THREE.Mesh(
    new THREE.TubeGeometry(
      new THREE.CatmullRomCurve3([
        new THREE.Vector3(0.34, -0.04, 0.07),
        new THREE.Vector3(0.02, 0.08, 0.12),
        new THREE.Vector3(-0.48, 0.26, 0.14),
      ]),
      10,
      0.007,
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
}

/** On-foot player avatar (Closet Barbie proportions) */
export function createPlayerAvatar(): THREE.Group {
  return createRider();
}

function createRider(): THREE.Group {
  const rider = new THREE.Group();
  const skin = dollMat(0xc48a68, 0.36);
  const top = dollMat(0x3a3a44, 0.42);
  const pants = dollMat(0x2e2e38, 0.45);
  const boots = dollMat(0x2a201c, 0.55);
  const hairMat = dollMat(0x6ad4e4, 0.3);
  const hairShade = dollMat(0x3aa8bc, 0.38);

  add(rider, new THREE.SphereGeometry(0.11, 16, 14), pants, [0, 0.04, 0], undefined, [
    1.1,
    0.55,
    1.0,
  ]);
  add(rider, new THREE.SphereGeometry(0.048, 12, 10), pants, [0, 0.15, 0]);
  add(rider, new THREE.CapsuleGeometry(0.078, 0.28, 6, 14), top, [0, 0.4, 0]);
  add(rider, new THREE.SphereGeometry(0.095, 16, 14), top, [0, 0.54, 0], undefined, [
    1.4,
    0.55,
    0.95,
  ]);

  for (const side of [1, -1]) {
    add(rider, new THREE.SphereGeometry(0.04, 10, 8), top, [0.02, 0.52, side * 0.14]);
    add(
      rider,
      new THREE.CapsuleGeometry(0.03, 0.26, 4, 10),
      top,
      [0.08, 0.38, side * 0.17],
      [side * 0.85, 0.1, side * 0.28],
    );
    add(
      rider,
      new THREE.CapsuleGeometry(0.028, 0.24, 4, 10),
      skin,
      [0.16, 0.2, side * 0.24],
      [side * 0.45, 0.12, side * 0.18],
    );
    add(rider, new THREE.SphereGeometry(0.03, 8, 6), skin, [0.2, 0.1, side * 0.26]);
  }

  add(rider, new THREE.CylinderGeometry(0.036, 0.042, 0.12, 12), skin, [0, 0.68, 0]);
  add(rider, new THREE.SphereGeometry(0.12, 18, 16), skin, [0, 0.84, 0], undefined, [
    0.95,
    1.1,
    0.92,
  ]);

  // Face features — large enough to read
  const eyeW = dollMat(0xfff8f0, 0.28);
  const iris = dollMat(0x5a3828, 0.22);
  for (const side of [1, -1]) {
    add(rider, new THREE.SphereGeometry(0.03, 10, 8), eyeW, [0.1, 0.87, side * 0.048]);
    add(rider, new THREE.SphereGeometry(0.017, 8, 6), iris, [0.115, 0.87, side * 0.05]);
    add(rider, new THREE.SphereGeometry(0.008, 6, 5), dollMat(0x120c08, 0.15), [
      0.122,
      0.87,
      side * 0.052,
    ]);
    add(rider, new THREE.SphereGeometry(0.005, 6, 4), dollMat(0xffffff, 0.1), [
      0.126,
      0.88,
      side * 0.054,
    ]);
  }
  add(rider, new THREE.SphereGeometry(0.02, 8, 6), skin, [0.11, 0.8, 0], undefined, [
    0.7,
    0.55,
    0.5,
  ]);
  add(rider, new THREE.SphereGeometry(0.024, 8, 6), dollMat(0xe8708c, 0.35), [0.1, 0.74, 0]);
  add(rider, new THREE.SphereGeometry(0.03, 8, 6), dollMat(0xd89080, 0.4), [0.08, 0.8, 0.058]);
  add(rider, new THREE.SphereGeometry(0.03, 8, 6), dollMat(0xd89080, 0.4), [0.08, 0.8, -0.058]);

  // Teal sculpted bun
  fluff(rider, hairMat, [0, 0.9, -0.03], [0.13, 0.1, 0.13]);
  fluff(rider, hairMat, [0, 1.06, -0.03], [0.14, 0.12, 0.14]);
  fluff(rider, hairShade, [0, 1.16, -0.03], [0.1, 0.09, 0.1]);
  add(
    rider,
    new THREE.TorusGeometry(0.085, 0.042, 10, 18),
    hairShade,
    [0, 1.06, -0.03],
    [Math.PI / 2, 0, 0],
  );
  fluff(rider, hairMat, [0.02, 0.98, 0.1], [0.065, 0.07, 0.065]);
  fluff(rider, hairMat, [0.02, 0.98, -0.1], [0.065, 0.07, 0.065]);
  fluff(rider, hairShade, [0.09, 0.92, 0], [0.05, 0.045, 0.11]);
  fluff(rider, hairShade, [-0.04, 0.8, 0], [0.07, 0.08, 0.08]);

  for (const side of [1, -1]) {
    add(rider, new THREE.SphereGeometry(0.05, 12, 10), pants, [0.02, 0.0, side * 0.09]);
    add(
      rider,
      new THREE.CapsuleGeometry(0.042, 0.42, 5, 10),
      pants,
      [0.02, -0.2, side * 0.14],
      [side * 1.05, 0, 0],
    );
    add(rider, new THREE.SphereGeometry(0.04, 10, 8), pants, [0.02, -0.42, side * 0.3]);
    add(
      rider,
      new THREE.CapsuleGeometry(0.036, 0.38, 5, 10),
      pants,
      [0.02, -0.58, side * 0.34],
      [side * 0.25, 0, 0],
    );
    add(
      rider,
      new THREE.CapsuleGeometry(0.032, 0.12, 4, 8),
      boots,
      [0.04, -0.78, side * 0.36],
      [side * 0.15, 0, Math.PI / 2],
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
  const baseY = 1.16;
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
    rig.neck.rotation.z += (-0.12 + rock - roll - rig.neck.rotation.z) * blend;
    rig.head.rotation.x += (rock * 0.6 - rig.head.rotation.x) * blend;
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
    rig.neck.rotation.z += (-0.15 + rock - rig.neck.rotation.z) * blend;
    rig.head.rotation.x += (rock * 0.65 - 0.04 - rig.head.rotation.x) * blend;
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
  rig.neck.rotation.z += (neckBase + Math.sin(phase.t * 0.45) * 0.03 - rig.neck.rotation.z) * blend;
  rig.head.rotation.x += (Math.sin(phase.t * 0.55) * 0.025 - rig.head.rotation.x) * blend;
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
