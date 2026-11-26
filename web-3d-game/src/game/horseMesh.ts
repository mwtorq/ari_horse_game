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

/** Natural coat colors — console-game saturation, not neon */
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

/** Chunky GC-era breed silhouettes — thicker body, shorter legs */
const BREED_SCALE: Record<BreedKind, { body: number; neck: number; legs: number }> = {
  morgan: { body: 1.08, neck: 0.95, legs: 0.92 },
  thoroughbred: { body: 1.02, neck: 1.05, legs: 1.0 },
  quarter: { body: 1.14, neck: 0.9, legs: 0.88 },
  arabian: { body: 0.98, neck: 1.08, legs: 0.95 },
  paint: { body: 1.06, neck: 0.95, legs: 0.92 },
};

/** Soft-shaded low-poly — early-2000s adventure horse look */
function mat(color: number, roughness = 0.62, metalness = 0.05) {
  return new THREE.MeshStandardMaterial({
    color,
    roughness,
    metalness,
    flatShading: false,
    envMapIntensity: 0.4,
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
 * Chunky early-2000s console horse — rounded prim stacks, big barrel,
 * thick legs, oversized head (Ride & Rescue silhouette language).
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

  const coat = mat(palette.coat, 0.55, 0.04);
  if (palette === PALETTES.dappleGrey) {
    coat.map = Textures.coatDapple;
    coat.map.repeat.set(2, 2);
    coat.color = new THREE.Color(0xffffff);
    coat.roughness = 0.58;
  }
  const dark = mat(palette.dark, 0.58, 0.04);
  const maneMat = mat(palette.mane, 0.75, 0.02);
  const muzzleMat = mat(palette.muzzle, 0.65, 0.04);
  const leatherMat = leather(0x5c3a22);
  const leatherDark = leather(0x3a2414);
  const metalBit = mat(0xb8b0a0, 0.4, 0.55);

  const body = new THREE.Group();
  root.add(body);

  // Fat rounded barrel — signature console horse mass
  addPart(
    body,
    new THREE.SphereGeometry(0.42 * bs.body, 10, 8),
    coat,
    [0, 1.22, 0],
    undefined,
    [1.55, 1.05, 1.15],
  );
  addPart(
    body,
    new THREE.SphereGeometry(0.38 * bs.body, 10, 8),
    coat,
    [0.55, 1.24, 0],
    undefined,
    [1.1, 0.95, 1.05],
  );
  addPart(
    body,
    new THREE.SphereGeometry(0.4 * bs.body, 10, 8),
    coat,
    [-0.52, 1.2, 0],
    undefined,
    [1.15, 1.05, 1.1],
  );
  // Soft withers bump
  addPart(
    body,
    new THREE.SphereGeometry(0.2, 8, 6),
    coat,
    [0.25, 1.48, 0],
    undefined,
    [1.5, 0.55, 0.7],
  );

  // Thick arched neck
  const neck = new THREE.Group();
  neck.position.set(0.72, 1.38, 0);
  body.add(neck);
  addPart(
    neck,
    new THREE.SphereGeometry(0.22 * bs.neck, 8, 6),
    coat,
    [0.12, 0.18, 0],
    undefined,
    [1.3, 1.4, 1.0],
  );
  addPart(
    neck,
    new THREE.CapsuleGeometry(0.18 * bs.neck, 0.42 * bs.neck, 4, 8),
    coat,
    [0.28, 0.38, 0],
    [0, 0, -0.7],
  );

  // Oversized rounded head (console character read)
  const head = new THREE.Group();
  head.position.set(0.52 * bs.neck, 0.58 * bs.neck, 0);
  neck.add(head);
  addPart(
    head,
    new THREE.SphereGeometry(0.24, 10, 8),
    coat,
    [0, 0.02, 0],
    undefined,
    [1.35, 0.95, 0.85],
  );
  addPart(
    head,
    new THREE.SphereGeometry(0.12, 8, 6),
    muzzleMat,
    [0.32, -0.02, 0],
    undefined,
    [1.3, 0.85, 0.8],
  );
  addPart(head, new THREE.SphereGeometry(0.07, 6, 5), muzzleMat, [0.44, -0.04, 0]);
  // Triangular chunky ears
  const earGeo = new THREE.ConeGeometry(0.055, 0.18, 5);
  addPart(head, earGeo, coat, [0.0, 0.26, 0.1], [0.2, 0, -0.2]);
  addPart(head, earGeo.clone(), coat, [0.0, 0.26, -0.1], [-0.2, 0, -0.2]);
  const eyeMat = mat(0x1a120e, 0.35, 0.1);
  addPart(head, new THREE.SphereGeometry(0.038, 6, 5), eyeMat, [0.16, 0.06, 0.14]);
  addPart(head, new THREE.SphereGeometry(0.038, 6, 5), eyeMat, [0.16, 0.06, -0.14]);
  // Blocky forelock
  addPart(head, new THREE.ConeGeometry(0.1, 0.24, 5), maneMat, [0.06, 0.18, 0], [0, 0, 0.85]);

  // Mane — few large tufts (GC poly budget vibe)
  const mane = new THREE.Group();
  neck.add(mane);
  for (let i = 0; i < 6; i++) {
    const tuft = new THREE.Mesh(
      new THREE.ConeGeometry(0.08, 0.32 + (i % 2) * 0.06, 5),
      maneMat,
    );
    tuft.position.set(0.0 + i * 0.09, 0.42 - i * 0.04, ((i % 2) - 0.5) * 0.04);
    tuft.rotation.z = 0.65;
    tuft.castShadow = true;
    mane.add(tuft);
  }

  // Thick hanging tail
  const tail = new THREE.Group();
  tail.position.set(-0.88, 1.28, 0);
  body.add(tail);
  addPart(tail, new THREE.ConeGeometry(0.14, 1.05, 6), maneMat, [-0.3, -0.32, 0], [0, 0, 0.55]);
  addPart(
    tail,
    new THREE.ConeGeometry(0.1, 0.75, 5),
    maneMat,
    [-0.4, -0.5, 0.05],
    [0.12, 0, 0.6],
  );

  // Thick short legs — stumpy console proportions
  const legs: THREE.Group[] = [];
  const legDefs: [number, number][] = [
    [0.4, 0.2],
    [0.4, -0.2],
    [-0.4, 0.2],
    [-0.4, -0.2],
  ];
  const legLen = bs.legs;
  for (const [x, z] of legDefs) {
    const leg = new THREE.Group();
    leg.position.set(x, 1.08, z);
    body.add(leg);
    addPart(
      leg,
      new THREE.CapsuleGeometry(0.1, 0.32 * legLen, 3, 6),
      coat,
      [0, -0.22 * legLen, 0],
    );
    addPart(
      leg,
      new THREE.CapsuleGeometry(0.075, 0.3 * legLen, 3, 6),
      dark,
      [0, -0.58 * legLen, 0],
    );
    addPart(
      leg,
      new THREE.BoxGeometry(0.12, 0.1, 0.16),
      mat(0x2a2218, 0.85),
      [0.02, -0.88 * legLen, 0],
    );
    legs.push(leg);
  }

  if (withTack) {
    addEnglishTack(body, neck, head, leatherMat, leatherDark, metalBit);
  } else {
    addPart(
      head,
      new THREE.TorusGeometry(0.16, 0.018, 4, 10),
      leatherMat,
      [0.14, 0, 0],
      [0, Math.PI / 2, 0],
    );
  }

  let rider: THREE.Group | null = null;
  if (withRider) {
    rider = createRider(leatherMat);
    rider.position.set(0.0, 1.52, 0);
    rider.scale.set(0.92, 0.98, 0.92);
    body.add(rider);
  }

  if (breed === "paint" || palette === PALETTES.paint) {
    addPart(
      body,
      new THREE.SphereGeometry(0.3, 8, 6),
      dark,
      [0.15, 1.25, 0.3],
      undefined,
      [1.1, 0.85, 0.45],
    );
    addPart(
      body,
      new THREE.SphereGeometry(0.24, 8, 6),
      dark,
      [-0.35, 1.22, -0.28],
      undefined,
      [1, 0.75, 0.5],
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
  saddle.position.set(0.02, 1.42, 0);
  body.add(saddle);
  // Chunky English saddle blocks
  addPart(saddle, new THREE.BoxGeometry(0.48, 0.1, 0.52), leatherMat, [0, 0.04, 0]);
  addPart(
    saddle,
    new THREE.SphereGeometry(0.22, 8, 6),
    leatherDark,
    [0.0, 0.1, 0],
    undefined,
    [1.1, 0.55, 0.95],
  );
  addPart(saddle, new THREE.BoxGeometry(0.12, 0.14, 0.3), leatherMat, [-0.18, 0.12, 0]);
  addPart(saddle, new THREE.BoxGeometry(0.1, 0.12, 0.28), leatherMat, [0.2, 0.1, 0]);
  // Cream/white numnah — classic show pad, not hot pink
  addPart(saddle, new THREE.BoxGeometry(0.55, 0.04, 0.6), mat(C.saddlePad, 0.85), [0, -0.02, 0]);
  // Girth
  addPart(
    body,
    new THREE.TorusGeometry(0.45, 0.03, 4, 14, Math.PI),
    leatherDark,
    [0.02, 1.1, 0],
    [Math.PI / 2, 0, 0],
  );
  for (const side of [1, -1]) {
    addPart(saddle, new THREE.BoxGeometry(0.035, 0.42, 0.025), leatherDark, [
      0.05,
      -0.18,
      side * 0.3,
    ]);
    const iron = new THREE.Mesh(new THREE.TorusGeometry(0.075, 0.014, 4, 8), metalBit);
    iron.position.set(0.05, -0.4, side * 0.3);
    iron.rotation.x = Math.PI / 2;
    iron.castShadow = true;
    saddle.add(iron);
  }

  // Simple bridle
  addPart(
    head,
    new THREE.TorusGeometry(0.2, 0.016, 4, 12),
    leatherMat,
    [0.05, 0.08, 0],
    [0.3, Math.PI / 2, 0],
  );
  addPart(
    head,
    new THREE.TorusGeometry(0.14, 0.014, 4, 10),
    leatherMat,
    [0.3, -0.02, 0],
    [0, Math.PI / 2, 0],
  );
  addPart(head, new THREE.BoxGeometry(0.3, 0.02, 0.02), leatherDark, [0.16, 0.02, 0.13], [
    0,
    0.2,
    -0.35,
  ]);
  addPart(head, new THREE.BoxGeometry(0.3, 0.02, 0.02), leatherDark, [0.16, 0.02, -0.13], [
    0,
    -0.2,
    0.35,
  ]);
  addPart(
    head,
    new THREE.CylinderGeometry(0.014, 0.014, 0.22, 6),
    metalBit,
    [0.4, -0.05, 0],
    [Math.PI / 2, 0, 0],
  );

  const reinL = new THREE.Mesh(
    new THREE.TubeGeometry(
      new THREE.CatmullRomCurve3([
        new THREE.Vector3(0.42, -0.04, 0.1),
        new THREE.Vector3(0.1, 0.12, 0.2),
        new THREE.Vector3(-0.5, 0.32, 0.24),
      ]),
      8,
      0.012,
      4,
      false,
    ),
    leatherDark,
  );
  reinL.castShadow = true;
  head.add(reinL);
  const reinR = new THREE.Mesh(
    new THREE.TubeGeometry(
      new THREE.CatmullRomCurve3([
        new THREE.Vector3(0.42, -0.04, -0.1),
        new THREE.Vector3(0.1, 0.12, -0.2),
        new THREE.Vector3(-0.5, 0.32, -0.24),
      ]),
      8,
      0.012,
      4,
      false,
    ),
    leatherDark,
  );
  reinR.castShadow = true;
  head.add(reinR);

  // Simple breastplate
  const breast = new THREE.Group();
  breast.position.set(0.5, 1.02, 0);
  body.add(breast);
  addPart(
    breast,
    new THREE.TorusGeometry(0.3, 0.018, 4, 12, Math.PI * 1.2),
    leatherMat,
    [0, 0.05, 0],
    [Math.PI / 2, 0.2, 0],
  );
  addPart(
    neck,
    new THREE.TorusGeometry(0.24, 0.016, 4, 10),
    leatherMat,
    [0.1, 0.12, 0],
    [0.4, Math.PI / 2, 0],
  );
}

/**
 * Barbie-proportion rider: oversized head, slim torso, long blonde hair,
 * English kit in soft adventure colors (not a pink silhouette).
 */
function createRider(leatherMat: THREE.Material): THREE.Group {
  const rider = new THREE.Group();
  const skin = mat(C.riderSkin, 0.55, 0.04);
  const shirt = mat(C.riderShirt, 0.6, 0.04);
  const breeches = mat(C.riderPants, 0.7, 0.03);
  const boots = mat(0x2a1c14, 0.75, 0.06);
  const hairMat = mat(C.riderHair, 0.7, 0.03);

  addPart(rider, new THREE.SphereGeometry(0.14, 8, 6), breeches, [0, 0.08, 0], undefined, [
    1.1,
    0.65,
    1.0,
  ]);
  // Slim torso
  addPart(rider, new THREE.CapsuleGeometry(0.11, 0.28, 4, 8), shirt, [0, 0.36, 0]);
  for (const side of [1, -1]) {
    addPart(
      rider,
      new THREE.CapsuleGeometry(0.035, 0.26, 3, 6),
      shirt,
      [0.06, 0.4, side * 0.16],
      [side * 0.95, 0, side * 0.35],
    );
    addPart(rider, new THREE.SphereGeometry(0.032, 6, 5), skin, [0.16, 0.26, side * 0.26]);
  }

  // Big Barbie head
  addPart(rider, new THREE.SphereGeometry(0.135, 10, 8), skin, [0, 0.62, 0]);
  // Long blonde hair mass
  addPart(
    rider,
    new THREE.SphereGeometry(0.14, 8, 6),
    hairMat,
    [0, 0.62, -0.05],
    undefined,
    [1.15, 1.15, 1.3],
  );
  addPart(
    rider,
    new THREE.SphereGeometry(0.1, 8, 6),
    hairMat,
    [0, 0.4, -0.14],
    undefined,
    [1.5, 1.8, 0.9],
  );
  for (const side of [1, -1]) {
    addPart(
      rider,
      new THREE.SphereGeometry(0.08, 6, 5),
      hairMat,
      [0.02, 0.45, side * 0.12],
      undefined,
      [0.85, 1.6, 0.7],
    );
  }
  // Black English helmet (classic Ride & Rescue)
  addPart(
    rider,
    new THREE.SphereGeometry(0.14, 8, 6),
    mat(0x1a1a1a, 0.45, 0.15),
    [0, 0.72, 0],
    undefined,
    [1.05, 0.7, 1.1],
  );

  for (const side of [1, -1]) {
    addPart(
      rider,
      new THREE.CapsuleGeometry(0.045, 0.3, 3, 6),
      breeches,
      [0.02, -0.04, side * 0.15],
      [side * 0.95, 0, 0],
    );
    addPart(
      rider,
      new THREE.CapsuleGeometry(0.04, 0.2, 3, 6),
      boots,
      [0.02, -0.26, side * 0.3],
      [side * 0.2, 0, 0],
    );
  }
  void leatherMat;
  return rider;
}

/** Returns body bob — exaggerated console-game motion */
export function animateHorse(
  rig: HorseRig,
  gait: GaitId,
  speed: number,
  dt: number,
  phase: { t: number },
): number {
  const cadence =
    gait === "halt" ? 0 : gait === "walk" ? 3.2 : gait === "trot" ? 5.8 : 3.1;
  const speedFactor =
    gait === "halt" ? 0 : Math.min(1.15, 0.35 + speed / Math.max(0.8, GAIT_REF[gait]));
  phase.t += dt * cadence * speedFactor;

  const blend = 1 - Math.exp(-9 * dt);
  const baseY = 1.08;
  let bob = 0;

  if (gait === "halt") {
    rig.legs.forEach((leg) => {
      leg.rotation.z += (0 - leg.rotation.z) * blend;
      leg.position.y += (baseY - leg.position.y) * blend;
    });
  } else if (isCanter(gait)) {
    // Chunky 3-beat canter with big suspension hang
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

    const amp = 0.72;
    const targets = [
      fl * amp - susp * 0.1,
      diag * amp * 0.9 - hr * 0.06,
      diag * amp * 0.95,
      hr * amp - fl * 0.08,
    ];
    rig.legs.forEach((leg, i) => {
      const lift = Math.max(0, targets[i]!) * 0.2 + susp * 0.08;
      leg.rotation.z += (targets[i]! - leg.rotation.z) * blend;
      leg.position.y += (baseY + lift - leg.position.y) * blend;
    });
    bob =
      (hr * 0.04 + diag * 0.055 + fl * 0.07 + susp * 0.11) * (speed > 0.5 ? 1 : 0.35);
    const rock = Math.sin(u * Math.PI * 2 - 0.4) * 0.07;
    const roll = (diag - hr) * 0.04;
    rig.neck.rotation.z += (-0.16 + rock - roll - rig.neck.rotation.z) * blend;
    rig.head.rotation.x += (rock * 0.8 - rig.head.rotation.x) * blend;
    if (rig.rider) {
      rig.rider.position.y += (1.52 + bob * 1.1 - rig.rider.position.y) * blend;
      rig.rider.rotation.z += (-rock * 0.6 + roll - rig.rider.rotation.z) * blend;
    }
    const tailY = Math.sin(u * Math.PI * 2) * 0.28;
    const tailZ = 0.22 + susp * 0.2;
    rig.tail.rotation.y += (tailY - rig.tail.rotation.y) * blend;
    rig.tail.rotation.z += (tailZ - rig.tail.rotation.z) * blend;
    return bob;
  } else {
    // Walk / trot — bigger limb swings for readable console motion
    const amp = gait === "walk" ? 0.38 : 0.5;
    const offsets =
      gait === "trot" ? [0, Math.PI, Math.PI, 0] : [0, Math.PI * 0.5, Math.PI, Math.PI * 1.5];
    rig.legs.forEach((leg, i) => {
      const wave = Math.sin(phase.t + offsets[i]!);
      const targetRot = wave * amp;
      const lift = Math.max(0, wave) * amp * 0.12;
      leg.rotation.z += (targetRot - leg.rotation.z) * blend;
      leg.position.y += (baseY + lift - leg.position.y) * blend;
    });
    bob =
      Math.sin(phase.t * (gait === "trot" ? 2 : 1.1)) *
      amp *
      0.04 *
      (speed > 0.3 ? 1 : 0);
  }

  if (rig.rider) {
    rig.rider.position.y += (1.52 + bob * 0.7 - rig.rider.position.y) * blend;
    const lean = -Math.sin(phase.t) * 0.03;
    rig.rider.rotation.z += (lean - rig.rider.rotation.z) * blend;
  }

  const neckBase = gait === "halt" ? -0.05 : -0.08;
  const neckT = neckBase + Math.sin(phase.t * 0.4) * 0.05;
  rig.neck.rotation.z += (neckT - rig.neck.rotation.z) * blend;
  const headT = Math.sin(phase.t * 0.5) * 0.04;
  rig.head.rotation.x += (headT - rig.head.rotation.x) * blend;

  const tailY = Math.sin(phase.t * 0.75) * 0.22;
  const tailZ = 0.12 + Math.sin(phase.t) * 0.08;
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
