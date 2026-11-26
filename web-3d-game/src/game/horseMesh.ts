import * as THREE from "three";
import { C } from "./colors.ts";
import type { GaitId } from "./gaits.ts";
import { isCanter } from "./gaits.ts";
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
  /** Scale multiplier for breed silhouette */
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

/** Natural coat colors — early-2000s adventure saturation, not neon */
export const PALETTES: Record<string, HorsePalette> = {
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

/** Graceful breed silhouettes — normal horse proportions */
const BREED_SCALE: Record<BreedKind, { body: number; neck: number; legs: number }> = {
  morgan: { body: 1, neck: 1, legs: 1 },
  thoroughbred: { body: 1.05, neck: 1.12, legs: 1.1 },
  quarter: { body: 1.08, neck: 0.95, legs: 0.95 },
  arabian: { body: 0.92, neck: 1.15, legs: 1.02 },
  paint: { body: 1.02, neck: 1, legs: 1 },
};

function mat(color: number, roughness = 0.58, metalness = 0.06) {
  return new THREE.MeshStandardMaterial({
    color,
    roughness,
    metalness,
    flatShading: false,
    envMapIntensity: 0.42,
  });
}

function leather(color: number = C.saddle) {
  return mat(color, 0.68, 0.1);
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
 * Graceful Ride & Rescue horse — smooth stylized mesh, normal proportions
 * (no fat barrel / thick legs / oversized head).
 */
export function createHorseMesh(opts: HorseOptions = {}): HorseRig {
  const palette = opts.palette ?? PALETTES.adventureChestnut!;
  const breed = opts.breed ?? "morgan";
  const bs = BREED_SCALE[breed];
  const withRider = opts.withRider ?? true;
  const withTack = opts.withEnglishTack ?? withRider;
  const s = opts.scale ?? 1;

  const root = new THREE.Group();
  root.name = "horse";
  root.scale.setScalar(s);

  const coat = mat(palette.coat, 0.52, 0.05);
  if (palette === PALETTES.dappleGrey) {
    coat.map = Textures.coatDapple;
    coat.map.repeat.set(2.5, 2.5);
    coat.color = new THREE.Color(0xffffff);
    coat.roughness = 0.5;
  }
  const dark = mat(palette.dark, 0.55, 0.05);
  const maneMat = mat(palette.mane, 0.72, 0.03);
  const muzzleMat = mat(palette.muzzle, 0.62, 0.04);
  const leatherMat = leather(0x5c3a22);
  const leatherDark = leather(0x3a2414);
  const metalBit = mat(0xc0c4c8, 0.35, 0.65);

  const body = new THREE.Group();
  root.add(body);

  // Barrel — longer, elegant capsule (Morgan silhouette)
  addPart(
    body,
    new THREE.CapsuleGeometry(0.32 * bs.body, 1.15 * bs.body, 8, 16),
    coat,
    [0, 1.28, 0],
    [0, 0, Math.PI / 2],
  );
  addPart(
    body,
    new THREE.SphereGeometry(0.36 * bs.body, 14, 12),
    coat,
    [0.58, 1.3, 0],
    undefined,
    [1.15, 0.95, 1.05],
  );
  addPart(
    body,
    new THREE.SphereGeometry(0.34 * bs.body, 14, 12),
    coat,
    [-0.58, 1.28, 0],
    undefined,
    [1.2, 1.02, 1.05],
  );
  addPart(
    body,
    new THREE.SphereGeometry(0.18, 10, 8),
    coat,
    [0.2, 1.52, 0],
    undefined,
    [1.7, 0.5, 0.65],
  );
  addPart(
    body,
    new THREE.SphereGeometry(0.28 * bs.body, 12, 10),
    coat,
    [0, 1.05, 0],
    undefined,
    [1.8, 0.55, 0.9],
  );

  // Neck
  const neck = new THREE.Group();
  neck.position.set(0.78, 1.42, 0);
  body.add(neck);
  addPart(
    neck,
    new THREE.CapsuleGeometry(0.16 * bs.neck, 0.62 * bs.neck, 5, 10),
    coat,
    [0.18, 0.32, 0],
    [0, 0, -0.62],
  );
  addPart(
    neck,
    new THREE.SphereGeometry(0.2 * bs.neck, 10, 8),
    coat,
    [0.05, 0.12, 0],
    undefined,
    [1.1, 1.2, 0.9],
  );

  // Head — normal equine proportions
  const head = new THREE.Group();
  head.position.set(0.48 * bs.neck, 0.62 * bs.neck, 0);
  neck.add(head);
  addPart(
    head,
    new THREE.SphereGeometry(0.2, 12, 10),
    coat,
    [0, 0.02, 0],
    undefined,
    [1.4, 0.88, 0.72],
  );
  addPart(
    head,
    new THREE.CylinderGeometry(0.07, 0.1, 0.32, 10),
    muzzleMat,
    [0.3, -0.04, 0],
    [0, 0, Math.PI / 2],
  );
  addPart(head, new THREE.SphereGeometry(0.075, 8, 6), muzzleMat, [0.44, -0.05, 0]);
  const earGeo = new THREE.ConeGeometry(0.045, 0.16, 6);
  addPart(head, earGeo, coat, [0.02, 0.22, 0.09], [0.15, 0, -0.25]);
  addPart(head, earGeo.clone(), coat, [0.02, 0.22, -0.09], [-0.15, 0, -0.25]);
  const eyeMat = mat(0x1a120e, 0.3, 0.12);
  addPart(head, new THREE.SphereGeometry(0.032, 8, 6), eyeMat, [0.14, 0.05, 0.13]);
  addPart(head, new THREE.SphereGeometry(0.032, 8, 6), eyeMat, [0.14, 0.05, -0.13]);
  addPart(head, new THREE.ConeGeometry(0.08, 0.22, 6), maneMat, [0.08, 0.16, 0], [0, 0, 0.9]);

  // Mane along crest
  const mane = new THREE.Group();
  neck.add(mane);
  for (let i = 0; i < 9; i++) {
    const tuft = new THREE.Mesh(
      new THREE.ConeGeometry(0.055, 0.26 + (i % 3) * 0.04, 6),
      maneMat,
    );
    tuft.position.set(0.02 + i * 0.07, 0.38 - i * 0.035, ((i % 2) - 0.5) * 0.03);
    tuft.rotation.z = 0.55 + i * 0.04;
    tuft.castShadow = true;
    mane.add(tuft);
  }

  // Tail
  const tail = new THREE.Group();
  tail.position.set(-0.92, 1.32, 0);
  body.add(tail);
  addPart(tail, new THREE.ConeGeometry(0.11, 0.95, 8), maneMat, [-0.28, -0.28, 0], [0, 0, 0.5]);
  addPart(
    tail,
    new THREE.ConeGeometry(0.08, 0.7, 7),
    maneMat,
    [-0.38, -0.45, 0.04],
    [0.1, 0, 0.55],
  );

  // Legs — longer, cleaner
  const legs: THREE.Group[] = [];
  const legDefs: [number, number][] = [
    [0.42, 0.17],
    [0.42, -0.17],
    [-0.38, 0.17],
    [-0.38, -0.17],
  ];
  const legLen = bs.legs;
  for (const [x, z] of legDefs) {
    const leg = new THREE.Group();
    leg.position.set(x, 1.12, z);
    body.add(leg);
    addPart(
      leg,
      new THREE.CapsuleGeometry(0.075, 0.38 * legLen, 4, 8),
      coat,
      [0, -0.26 * legLen, 0],
    );
    addPart(
      leg,
      new THREE.CapsuleGeometry(0.055, 0.36 * legLen, 4, 8),
      dark,
      [0, -0.68 * legLen, 0],
    );
    addPart(
      leg,
      new THREE.CylinderGeometry(0.05, 0.06, 0.1, 8),
      mat(0x2a2218, 0.85),
      [0, -0.95 * legLen, 0.01],
    );
    legs.push(leg);
  }

  if (withTack) {
    addEnglishTack(body, neck, head, leatherMat, leatherDark, metalBit);
  } else {
    addPart(
      head,
      new THREE.TorusGeometry(0.14, 0.012, 5, 14),
      leatherMat,
      [0.12, 0, 0],
      [0, Math.PI / 2, 0],
    );
  }

  let rider: THREE.Group | null = null;
  if (withRider) {
    rider = createRider(leatherMat);
    rider.position.set(0.02, 1.55, 0);
    rider.scale.set(0.95, 1.02, 0.95);
    body.add(rider);
  }

  if (breed === "paint" || palette === PALETTES.paint) {
    addPart(
      body,
      new THREE.SphereGeometry(0.28, 10, 8),
      dark,
      [0.2, 1.3, 0.28],
      undefined,
      [1.2, 0.9, 0.5],
    );
    addPart(
      body,
      new THREE.SphereGeometry(0.22, 10, 8),
      dark,
      [-0.35, 1.28, -0.25],
      undefined,
      [1, 0.8, 0.55],
    );
  }

  return { root, legs, neck, head, tail, mane, rider, body };
}

function addEnglishTack(
  body: THREE.Group,
  neck: THREE.Group,
  head: THREE.Group,
  leatherMat: THREE.Material,
  leatherDark: THREE.Material,
  metalBit: THREE.Material,
) {
  const saddle = new THREE.Group();
  saddle.position.set(0.05, 1.48, 0);
  body.add(saddle);
  addPart(saddle, new THREE.BoxGeometry(0.42, 0.08, 0.48), leatherMat, [0, 0.04, 0]);
  addPart(
    saddle,
    new THREE.SphereGeometry(0.2, 10, 8),
    leatherDark,
    [0.02, 0.1, 0],
    undefined,
    [1.15, 0.55, 0.9],
  );
  addPart(saddle, new THREE.BoxGeometry(0.1, 0.12, 0.28), leatherMat, [-0.18, 0.12, 0]);
  addPart(saddle, new THREE.BoxGeometry(0.1, 0.12, 0.28), leatherMat, [0.2, 0.1, 0]);
  addPart(
    saddle,
    new THREE.SphereGeometry(0.08, 8, 6),
    leatherDark,
    [0.12, 0.02, 0.22],
    undefined,
    [1.2, 0.6, 0.7],
  );
  addPart(
    saddle,
    new THREE.SphereGeometry(0.08, 8, 6),
    leatherDark,
    [0.12, 0.02, -0.22],
    undefined,
    [1.2, 0.6, 0.7],
  );
  // Cream show pad
  addPart(saddle, new THREE.BoxGeometry(0.5, 0.04, 0.55), mat(C.saddlePad, 0.88), [0, -0.02, 0]);
  addPart(
    body,
    new THREE.TorusGeometry(0.42, 0.025, 5, 18, Math.PI),
    leatherDark,
    [0.05, 1.15, 0],
    [Math.PI / 2, 0, 0],
  );
  for (const side of [1, -1]) {
    addPart(saddle, new THREE.BoxGeometry(0.03, 0.45, 0.02), leatherDark, [
      0.05,
      -0.2,
      side * 0.28,
    ]);
    const iron = new THREE.Mesh(new THREE.TorusGeometry(0.07, 0.012, 5, 10), metalBit);
    iron.position.set(0.05, -0.42, side * 0.28);
    iron.rotation.x = Math.PI / 2;
    iron.castShadow = true;
    saddle.add(iron);
  }

  addPart(
    head,
    new THREE.TorusGeometry(0.17, 0.014, 5, 16),
    leatherMat,
    [0.05, 0.08, 0],
    [0.3, Math.PI / 2, 0],
  );
  addPart(
    head,
    new THREE.TorusGeometry(0.12, 0.012, 5, 14),
    leatherMat,
    [0.28, -0.02, 0],
    [0, Math.PI / 2, 0],
  );
  addPart(head, new THREE.BoxGeometry(0.28, 0.018, 0.018), leatherDark, [0.16, 0.02, 0.12], [
    0,
    0.2,
    -0.35,
  ]);
  addPart(head, new THREE.BoxGeometry(0.28, 0.018, 0.018), leatherDark, [0.16, 0.02, -0.12], [
    0,
    -0.2,
    0.35,
  ]);
  addPart(
    head,
    new THREE.CylinderGeometry(0.012, 0.012, 0.2, 8),
    metalBit,
    [0.38, -0.06, 0],
    [Math.PI / 2, 0, 0],
  );

  const reinL = new THREE.Mesh(
    new THREE.TubeGeometry(
      new THREE.CatmullRomCurve3([
        new THREE.Vector3(0.4, -0.05, 0.1),
        new THREE.Vector3(0.1, 0.15, 0.18),
        new THREE.Vector3(-0.55, 0.35, 0.22),
      ]),
      10,
      0.01,
      5,
      false,
    ),
    leatherDark,
  );
  reinL.castShadow = true;
  head.add(reinL);
  const reinR = new THREE.Mesh(
    new THREE.TubeGeometry(
      new THREE.CatmullRomCurve3([
        new THREE.Vector3(0.4, -0.05, -0.1),
        new THREE.Vector3(0.1, 0.15, -0.18),
        new THREE.Vector3(-0.55, 0.35, -0.22),
      ]),
      10,
      0.01,
      5,
      false,
    ),
    leatherDark,
  );
  reinR.castShadow = true;
  head.add(reinR);

  const breast = new THREE.Group();
  breast.position.set(0.55, 1.05, 0);
  body.add(breast);
  addPart(
    breast,
    new THREE.TorusGeometry(0.28, 0.016, 5, 16, Math.PI * 1.2),
    leatherMat,
    [0, 0.05, 0],
    [Math.PI / 2, 0.2, 0],
  );
  addPart(
    neck,
    new THREE.TorusGeometry(0.22, 0.014, 5, 14),
    leatherMat,
    [0.1, 0.15, 0],
    [0.4, Math.PI / 2, 0],
  );
  addPart(
    neck,
    new THREE.CylinderGeometry(0.01, 0.01, 0.55, 6),
    leatherDark,
    [0.35, 0.15, 0],
    [0, 0, -1.0],
  );
  addPart(body, new THREE.BoxGeometry(0.55, 0.02, 0.02), leatherDark, [0.25, 1.0, 0], [
    0,
    0,
    0.15,
  ]);
}

/**
 * Barbie as rider — blonde, English kit, soft adventure colors.
 * Normal human scale (not a doll caricature on the horse).
 */
function createRider(leatherMat: THREE.Material): THREE.Group {
  const rider = new THREE.Group();
  const skin = mat(C.riderSkin, 0.5, 0.04);
  const shirt = mat(C.riderShirt, 0.58, 0.04);
  const breeches = mat(C.riderPants, 0.68, 0.03);
  const boots = mat(0x2a1c14, 0.72, 0.06);
  const hairMat = mat(C.riderHair, 0.68, 0.03);

  addPart(rider, new THREE.SphereGeometry(0.13, 10, 8), breeches, [0, 0.08, 0], undefined, [
    1.05,
    0.7,
    0.95,
  ]);
  addPart(rider, new THREE.CapsuleGeometry(0.13, 0.32, 5, 10), shirt, [0, 0.38, 0]);
  for (const side of [1, -1]) {
    addPart(
      rider,
      new THREE.CapsuleGeometry(0.04, 0.28, 4, 8),
      shirt,
      [0.08, 0.42, side * 0.18],
      [side * 0.9, 0, side * 0.4],
    );
    addPart(rider, new THREE.SphereGeometry(0.035, 8, 6), skin, [0.18, 0.28, side * 0.28]);
  }

  addPart(rider, new THREE.SphereGeometry(0.11, 12, 10), skin, [0, 0.62, 0]);
  // Long blonde hair under helmet
  addPart(
    rider,
    new THREE.SphereGeometry(0.115, 10, 8),
    hairMat,
    [0, 0.64, -0.02],
    undefined,
    [1.08, 1.05, 1.15],
  );
  addPart(
    rider,
    new THREE.SphereGeometry(0.08, 8, 6),
    hairMat,
    [0, 0.5, -0.08],
    undefined,
    [1.3, 1.4, 0.8],
  );
  for (const side of [1, -1]) {
    addPart(
      rider,
      new THREE.SphereGeometry(0.06, 8, 6),
      hairMat,
      [0.02, 0.48, side * 0.1],
      undefined,
      [0.85, 1.4, 0.65],
    );
  }
  // Black English helmet
  addPart(
    rider,
    new THREE.SphereGeometry(0.12, 10, 8),
    mat(0x1a1a1a, 0.42, 0.18),
    [0, 0.7, 0],
    undefined,
    [1.05, 0.75, 1.1],
  );

  for (const side of [1, -1]) {
    addPart(
      rider,
      new THREE.CapsuleGeometry(0.05, 0.32, 4, 8),
      breeches,
      [0.02, -0.05, side * 0.16],
      [side * 0.95, 0, 0],
    );
    addPart(
      rider,
      new THREE.CapsuleGeometry(0.045, 0.22, 4, 8),
      boots,
      [0.02, -0.28, side * 0.32],
      [side * 0.2, 0, 0],
    );
  }
  void leatherMat;
  return rider;
}

/** Smooth gait motion — readable but not exaggerated caricature */
export function animateHorse(
  rig: HorseRig,
  gait: GaitId,
  speed: number,
  dt: number,
  phase: { t: number },
): number {
  const cadence =
    gait === "halt" ? 0 : gait === "walk" ? 3.6 : gait === "trot" ? 6.4 : 3.4;
  const speedFactor =
    gait === "halt" ? 0 : Math.min(1.1, 0.4 + speed / Math.max(0.8, GAIT_REF[gait]));
  phase.t += dt * cadence * speedFactor;

  const blend = 1 - Math.exp(-10 * dt);
  const baseY = 1.12;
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
    const hr = swing(0.0, 0.26, u);
    const diag = swing(0.24, 0.52, u);
    const fl = swing(0.48, 0.7, u);
    const susp = swing(0.68, 0.98, u);

    const amp = 0.58;
    const targets = [
      fl * amp - susp * 0.08,
      diag * amp * 0.9 - hr * 0.05,
      diag * amp * 0.95,
      hr * amp - fl * 0.06,
    ];
    rig.legs.forEach((leg, i) => {
      const lift = Math.max(0, targets[i]!) * 0.15 + susp * 0.05;
      leg.rotation.z += (targets[i]! - leg.rotation.z) * blend;
      leg.position.y += (baseY + lift - leg.position.y) * blend;
    });
    bob =
      (hr * 0.028 + diag * 0.04 + fl * 0.055 + susp * 0.08) * (speed > 0.5 ? 1 : 0.35);
    const rock = Math.sin(u * Math.PI * 2 - 0.4) * 0.05;
    const roll = (diag - hr) * 0.03;
    rig.neck.rotation.z += (-0.14 + rock - roll - rig.neck.rotation.z) * blend;
    rig.head.rotation.x += (rock * 0.65 - rig.head.rotation.x) * blend;
    if (rig.rider) {
      rig.rider.position.y += (1.55 + bob * 0.9 - rig.rider.position.y) * blend;
      rig.rider.rotation.z += (-rock * 0.5 + roll - rig.rider.rotation.z) * blend;
    }
    const tailY = Math.sin(u * Math.PI * 2) * 0.22;
    const tailZ = 0.2 + susp * 0.15;
    rig.tail.rotation.y += (tailY - rig.tail.rotation.y) * blend;
    rig.tail.rotation.z += (tailZ - rig.tail.rotation.z) * blend;
    return bob;
  } else {
    const amp = gait === "walk" ? 0.28 : 0.38;
    const offsets =
      gait === "trot" ? [0, Math.PI, Math.PI, 0] : [0, Math.PI * 0.5, Math.PI, Math.PI * 1.5];
    rig.legs.forEach((leg, i) => {
      const wave = Math.sin(phase.t + offsets[i]!);
      const targetRot = wave * amp;
      const lift = Math.max(0, wave) * amp * 0.08;
      leg.rotation.z += (targetRot - leg.rotation.z) * blend;
      leg.position.y += (baseY + lift - leg.position.y) * blend;
    });
    bob =
      Math.sin(phase.t * (gait === "trot" ? 2 : 1.15)) *
      amp *
      0.028 *
      (speed > 0.3 ? 1 : 0);
  }

  if (rig.rider) {
    rig.rider.position.y += (1.55 + bob * 0.6 - rig.rider.position.y) * blend;
    const lean = -Math.sin(phase.t) * 0.02;
    rig.rider.rotation.z += (lean - rig.rider.rotation.z) * blend;
  }

  const neckBase = gait === "halt" ? -0.04 : -0.07;
  const neckT = neckBase + Math.sin(phase.t * 0.45) * 0.04;
  rig.neck.rotation.z += (neckT - rig.neck.rotation.z) * blend;
  const headT = Math.sin(phase.t * 0.55) * 0.03;
  rig.head.rotation.x += (headT - rig.head.rotation.x) * blend;

  const tailY = Math.sin(phase.t * 0.8) * 0.18;
  const tailZ = 0.1 + Math.sin(phase.t) * 0.06;
  rig.tail.rotation.y += (tailY - rig.tail.rotation.y) * blend;
  rig.tail.rotation.z += (tailZ - rig.tail.rotation.z) * blend;

  return bob;
}

const GAIT_REF: Record<GaitId, number> = {
  halt: 1,
  walk: 1.45,
  trot: 3.55,
  canter: 6.1,
};
