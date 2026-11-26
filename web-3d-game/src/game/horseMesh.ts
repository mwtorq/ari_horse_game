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

export const PALETTES: Record<string, HorsePalette> = {
  /** Player star horse — bright Ride & Rescue chestnut */
  barbieChestnut: {
    coat: 0xe88848,
    dark: 0xc06030,
    mane: 0xfff0c8,
    muzzle: 0xd4a078,
  },
  dappleGrey: {
    coat: 0xf0e8e0,
    dark: 0xc0b8b0,
    mane: 0x6a5850,
    muzzle: 0xa89888,
  },
  bay: {
    coat: 0x8a4a28,
    dark: 0x4a2818,
    mane: 0x1a100c,
    muzzle: 0x6a4030,
  },
  chestnut: {
    coat: 0xd06838,
    dark: 0xa04820,
    mane: 0x6a2818,
    muzzle: 0xb07850,
  },
  black: {
    coat: 0x2a2428,
    dark: 0x121014,
    mane: 0x0a080a,
    muzzle: 0x3a3438,
  },
  palomino: {
    coat: 0xf0c878,
    dark: 0xd4a850,
    mane: 0xfff8e8,
    muzzle: 0xe0b888,
  },
  paint: {
    coat: 0xfff4e8,
    dark: 0x6a3828,
    mane: 0x2a1810,
    muzzle: 0xe0d0c0,
  },
  buckskin: {
    coat: 0xd8b068,
    dark: 0x3a2820,
    mane: 0x1a1410,
    muzzle: 0xb89060,
  },
};

const BREED_SCALE: Record<BreedKind, { body: number; neck: number; legs: number }> = {
  morgan: { body: 1, neck: 1, legs: 1 },
  thoroughbred: { body: 1.05, neck: 1.12, legs: 1.1 },
  quarter: { body: 1.08, neck: 0.95, legs: 0.95 },
  arabian: { body: 0.92, neck: 1.15, legs: 1.02 },
  paint: { body: 1.02, neck: 1, legs: 1 },
};

function mat(color: number, roughness = 0.48, metalness = 0.1) {
  return new THREE.MeshStandardMaterial({
    color,
    roughness,
    metalness,
    flatShading: false,
    envMapIntensity: 0.55,
  });
}

function leather(color: number = C.saddle) {
  return mat(color, 0.58, 0.14);
}

function addSmooth(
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

/** Graceful stylized horse — English tack optional, breed silhouette variants */
export function createHorseMesh(opts: HorseOptions = {}): HorseRig {
  const palette = opts.palette ?? PALETTES.dappleGrey!;
  const breed = opts.breed ?? "morgan";
  const bs = BREED_SCALE[breed];
  const withRider = opts.withRider ?? true;
  const withTack = opts.withEnglishTack ?? withRider;
  const s = opts.scale ?? 1;

  const root = new THREE.Group();
  root.name = "horse";
  root.scale.setScalar(s);

  const coat = mat(palette.coat, 0.42, 0.08);
  // Dapple map on greys — subtler coat breakup
  if (palette === PALETTES.dappleGrey) {
    coat.map = Textures.coatDapple;
    coat.map.repeat.set(2.5, 2.5);
    coat.color = new THREE.Color(0xffffff);
    coat.roughness = 0.4;
  }
  const dark = mat(palette.dark, 0.45, 0.08);
  const maneMat = mat(palette.mane, 0.65, 0.05);
  const muzzleMat = mat(palette.muzzle, 0.55, 0.06);
  const leatherMat = leather(0x8a4a28);
  const leatherDark = leather(0x5a3018);
  const metalBit = mat(0xffe8a0, 0.28, 0.82);

  const body = new THREE.Group();
  root.add(body);

  // Barrel — longer, less bulbous (graceful Morgan proportions)
  addSmooth(
    body,
    new THREE.CapsuleGeometry(0.32 * bs.body, 1.15 * bs.body, 10, 20),
    coat,
    [0, 1.28, 0],
    [0, 0, Math.PI / 2],
  );
  addSmooth(
    body,
    new THREE.SphereGeometry(0.36 * bs.body, 18, 14),
    coat,
    [0.58, 1.3, 0],
    undefined,
    [1.15, 0.95, 1.05],
  );
  addSmooth(
    body,
    new THREE.SphereGeometry(0.34 * bs.body, 18, 14),
    coat,
    [-0.58, 1.28, 0],
    undefined,
    [1.2, 1.02, 1.05],
  );
  // Withers
  addSmooth(
    body,
    new THREE.SphereGeometry(0.18, 12, 10),
    coat,
    [0.2, 1.52, 0],
    undefined,
    [1.7, 0.5, 0.65],
  );
  // Belly tuck
  addSmooth(
    body,
    new THREE.SphereGeometry(0.28 * bs.body, 14, 10),
    coat,
    [0, 1.05, 0],
    undefined,
    [1.8, 0.55, 0.9],
  );

  // Neck
  const neck = new THREE.Group();
  neck.position.set(0.78, 1.42, 0);
  body.add(neck);
  addSmooth(
    neck,
    new THREE.CapsuleGeometry(0.16 * bs.neck, 0.62 * bs.neck, 6, 12),
    coat,
    [0.18, 0.32, 0],
    [0, 0, -0.62],
  );
  addSmooth(
    neck,
    new THREE.SphereGeometry(0.2 * bs.neck, 12, 10),
    coat,
    [0.05, 0.12, 0],
    undefined,
    [1.1, 1.2, 0.9],
  );

  // Head
  const head = new THREE.Group();
  head.position.set(0.48 * bs.neck, 0.62 * bs.neck, 0);
  neck.add(head);
  addSmooth(
    head,
    new THREE.SphereGeometry(0.2, 14, 12),
    coat,
    [0, 0.02, 0],
    undefined,
    [1.4, 0.88, 0.72],
  );
  addSmooth(
    head,
    new THREE.CylinderGeometry(0.07, 0.1, 0.32, 12),
    muzzleMat,
    [0.3, -0.04, 0],
    [0, 0, Math.PI / 2],
  );
  addSmooth(head, new THREE.SphereGeometry(0.075, 10, 8), muzzleMat, [0.44, -0.05, 0]);
  // Ears
  const earGeo = new THREE.ConeGeometry(0.045, 0.16, 6);
  addSmooth(head, earGeo, coat, [0.02, 0.22, 0.09], [0.15, 0, -0.25]);
  addSmooth(head, earGeo.clone(), coat, [0.02, 0.22, -0.09], [-0.15, 0, -0.25]);
  // Eyes
  const eyeMat = new THREE.MeshStandardMaterial({
    color: 0x1a120e,
    roughness: 0.25,
    metalness: 0.15,
  });
  addSmooth(head, new THREE.SphereGeometry(0.032, 10, 8), eyeMat, [0.14, 0.05, 0.13]);
  addSmooth(head, new THREE.SphereGeometry(0.032, 10, 8), eyeMat, [0.14, 0.05, -0.13]);
  // Forelock
  addSmooth(
    head,
    new THREE.ConeGeometry(0.08, 0.22, 6),
    maneMat,
    [0.08, 0.16, 0],
    [0, 0, 0.9],
  );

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
  addSmooth(
    tail,
    new THREE.ConeGeometry(0.11, 0.95, 8),
    maneMat,
    [-0.28, -0.28, 0],
    [0, 0, 0.5],
  );
  addSmooth(
    tail,
    new THREE.ConeGeometry(0.08, 0.7, 7),
    maneMat,
    [-0.38, -0.45, 0.04],
    [0.1, 0, 0.55],
  );

  // Legs — longer, cleaner
  const legs: THREE.Group[] = [];
  const legDefs: [number, number, number, boolean][] = [
    [0.42, 0, 0.17, true],
    [0.42, 0, -0.17, true],
    [-0.38, 0, 0.17, false],
    [-0.38, 0, -0.17, false],
  ];
  const legLen = bs.legs;
  for (const [x, , z] of legDefs) {
    const leg = new THREE.Group();
    leg.position.set(x, 1.12, z);
    body.add(leg);
    addSmooth(
      leg,
      new THREE.CapsuleGeometry(0.075, 0.38 * legLen, 4, 10),
      coat,
      [0, -0.26 * legLen, 0],
    );
    addSmooth(
      leg,
      new THREE.CapsuleGeometry(0.055, 0.36 * legLen, 4, 10),
      dark,
      [0, -0.68 * legLen, 0],
    );
    addSmooth(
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
    // Simple halter for stalled horses
    addSmooth(
      head,
      new THREE.TorusGeometry(0.14, 0.012, 6, 16),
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

  // Paint blotches for paint breed
  if (breed === "paint" || palette === PALETTES.paint) {
    addSmooth(
      body,
      new THREE.SphereGeometry(0.28, 10, 8),
      dark,
      [0.2, 1.3, 0.28],
      undefined,
      [1.2, 0.9, 0.5],
    );
    addSmooth(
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
  // English saddle — flatter seat, cantle, pommel, knee rolls
  const saddle = new THREE.Group();
  saddle.position.set(0.05, 1.48, 0);
  body.add(saddle);
  addSmooth(
    saddle,
    new THREE.BoxGeometry(0.42, 0.08, 0.48),
    leatherMat,
    [0, 0.04, 0],
    undefined,
    [1, 1, 1],
  );
  // Seat pad
  addSmooth(
    saddle,
    new THREE.SphereGeometry(0.2, 12, 8),
    leatherDark,
    [0.02, 0.1, 0],
    undefined,
    [1.3, 0.35, 1.1],
  );
  // Cantle
  addSmooth(
    saddle,
    new THREE.BoxGeometry(0.12, 0.14, 0.42),
    leatherMat,
    [-0.18, 0.12, 0],
  );
  // Pommel
  addSmooth(
    saddle,
    new THREE.BoxGeometry(0.1, 0.12, 0.28),
    leatherMat,
    [0.2, 0.1, 0],
  );
  // Knee rolls
  addSmooth(
    saddle,
    new THREE.SphereGeometry(0.08, 8, 6),
    leatherDark,
    [0.12, 0.02, 0.22],
    undefined,
    [1.2, 0.6, 0.7],
  );
  addSmooth(
    saddle,
    new THREE.SphereGeometry(0.08, 8, 6),
    leatherDark,
    [0.12, 0.02, -0.22],
    undefined,
    [1.2, 0.6, 0.7],
  );
  // Girth
  addSmooth(
    body,
    new THREE.TorusGeometry(0.42, 0.025, 6, 24, Math.PI),
    leatherDark,
    [0.05, 1.15, 0],
    [Math.PI / 2, 0, 0],
  );
  // Stirrup leathers + irons
  for (const side of [1, -1]) {
    addSmooth(
      saddle,
      new THREE.BoxGeometry(0.03, 0.45, 0.02),
      leatherDark,
      [0.05, -0.2, side * 0.28],
    );
    const iron = new THREE.Mesh(
      new THREE.TorusGeometry(0.07, 0.012, 6, 12),
      metalBit,
    );
    iron.position.set(0.05, -0.42, side * 0.28);
    iron.rotation.x = Math.PI / 2;
    iron.castShadow = true;
    saddle.add(iron);
  }
  // Pink Barbie saddle pad under English saddle
  addSmooth(
    saddle,
    new THREE.BoxGeometry(0.52, 0.045, 0.58),
    mat(C.saddlePad, 0.45, 0.12),
    [0, -0.02, 0],
  );
  // White piping edge
  addSmooth(
    saddle,
    new THREE.BoxGeometry(0.56, 0.02, 0.62),
    mat(0xfff6fa, 0.5),
    [0, -0.04, 0],
  );

  // Bridle — crown, cheekpieces, noseband, reins
  addSmooth(
    head,
    new THREE.TorusGeometry(0.17, 0.014, 6, 20),
    leatherMat,
    [0.05, 0.08, 0],
    [0.3, Math.PI / 2, 0],
  );
  addSmooth(
    head,
    new THREE.TorusGeometry(0.12, 0.012, 6, 16),
    leatherMat,
    [0.28, -0.02, 0],
    [0, Math.PI / 2, 0],
  );
  // Cheek straps
  addSmooth(
    head,
    new THREE.BoxGeometry(0.28, 0.018, 0.018),
    leatherDark,
    [0.16, 0.02, 0.12],
    [0, 0.2, -0.35],
  );
  addSmooth(
    head,
    new THREE.BoxGeometry(0.28, 0.018, 0.018),
    leatherDark,
    [0.16, 0.02, -0.12],
    [0, -0.2, 0.35],
  );
  // Bit
  addSmooth(
    head,
    new THREE.CylinderGeometry(0.012, 0.012, 0.2, 8),
    metalBit,
    [0.38, -0.06, 0],
    [Math.PI / 2, 0, 0],
  );
  // Reins to rider hands
  const reinL = new THREE.Mesh(
    new THREE.TubeGeometry(
      new THREE.CatmullRomCurve3([
        new THREE.Vector3(0.4, -0.05, 0.1),
        new THREE.Vector3(0.1, 0.15, 0.18),
        new THREE.Vector3(-0.55, 0.35, 0.22),
      ]),
      12,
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
      12,
      0.01,
      5,
      false,
    ),
    leatherDark,
  );
  reinR.castShadow = true;
  head.add(reinR);

  // Standing martingale — neck strap, chest strap, attachment to noseband
  const breast = new THREE.Group();
  breast.position.set(0.55, 1.05, 0);
  body.add(breast);
  addSmooth(
    breast,
    new THREE.TorusGeometry(0.28, 0.016, 6, 20, Math.PI * 1.2),
    leatherMat,
    [0, 0.05, 0],
    [Math.PI / 2, 0.2, 0],
  );
  // Neck strap of martingale
  addSmooth(
    neck,
    new THREE.TorusGeometry(0.22, 0.014, 6, 16),
    leatherMat,
    [0.1, 0.15, 0],
    [0.4, Math.PI / 2, 0],
  );
  // Martingale fork to noseband
  addSmooth(
    neck,
    new THREE.CylinderGeometry(0.01, 0.01, 0.55, 6),
    leatherDark,
    [0.35, 0.15, 0],
    [0, 0, -1.0],
  );
  // Girth attachment strap
  addSmooth(
    body,
    new THREE.BoxGeometry(0.55, 0.02, 0.02),
    leatherDark,
    [0.25, 1.0, 0],
    [0, 0, 0.15],
  );
}

function createRider(leatherMat: THREE.Material): THREE.Group {
  const rider = new THREE.Group();
  const skin = mat(C.riderSkin, 0.45, 0.06);
  const shirt = mat(C.riderShirt, 0.48, 0.08);
  const breeches = mat(C.riderPants, 0.55, 0.05);
  const boots = mat(0xff6aa8, 0.42, 0.15);
  const hairMat = mat(C.riderHair, 0.55, 0.06);

  // Pelvis / seat
  addSmooth(rider, new THREE.SphereGeometry(0.13, 12, 10), breeches, [0, 0.08, 0], undefined, [
    1.05,
    0.7,
    0.95,
  ]);
  // Pink riding jacket torso
  addSmooth(
    rider,
    new THREE.CapsuleGeometry(0.13, 0.32, 6, 12),
    shirt,
    [0, 0.38, 0],
  );
  // Collar sparkle trim
  addSmooth(
    rider,
    new THREE.TorusGeometry(0.1, 0.012, 6, 14),
    mat(0xffe8a0, 0.3, 0.6),
    [0, 0.55, 0],
    [Math.PI / 2, 0, 0],
  );
  // Arms
  for (const side of [1, -1]) {
    addSmooth(
      rider,
      new THREE.CapsuleGeometry(0.04, 0.28, 4, 8),
      shirt,
      [0.08, 0.42, side * 0.18],
      [side * 0.9, 0, side * 0.4],
    );
    addSmooth(
      rider,
      new THREE.SphereGeometry(0.035, 8, 6),
      skin,
      [0.18, 0.28, side * 0.28],
    );
  }
  // Head
  addSmooth(rider, new THREE.SphereGeometry(0.11, 12, 10), skin, [0, 0.62, 0]);
  // Blonde Barbie hair — long waves from under helmet
  addSmooth(
    rider,
    new THREE.SphereGeometry(0.12, 12, 10),
    hairMat,
    [0, 0.62, -0.04],
    undefined,
    [1.15, 1.1, 1.25],
  );
  addSmooth(
    rider,
    new THREE.SphereGeometry(0.1, 10, 8),
    hairMat,
    [0, 0.42, -0.12],
    undefined,
    [1.4, 1.6, 0.9],
  );
  for (const side of [1, -1]) {
    addSmooth(
      rider,
      new THREE.SphereGeometry(0.07, 8, 6),
      hairMat,
      [0.02, 0.48, side * 0.12],
      undefined,
      [0.9, 1.5, 0.7],
    );
  }
  // Pink English helmet with gold band
  addSmooth(
    rider,
    new THREE.SphereGeometry(0.12, 12, 10),
    mat(0xff6aa8, 0.35, 0.25),
    [0, 0.7, 0],
    undefined,
    [1.05, 0.75, 1.1],
  );
  addSmooth(
    rider,
    new THREE.TorusGeometry(0.11, 0.012, 6, 14),
    mat(0xffe070, 0.3, 0.55),
    [0, 0.66, 0],
    [Math.PI / 2, 0, 0],
  );
  // Legs in stirrups
  for (const side of [1, -1]) {
    addSmooth(
      rider,
      new THREE.CapsuleGeometry(0.05, 0.32, 4, 8),
      breeches,
      [0.02, -0.05, side * 0.16],
      [side * 0.95, 0, 0],
    );
    addSmooth(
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

/** Returns subtle body bob (meters) — applied by Game, not by moving the physics root */
export function animateHorse(
  rig: HorseRig,
  gait: GaitId,
  speed: number,
  dt: number,
  phase: { t: number },
): number {
  // Legs: 0 FL, 1 FR, 2 HL, 3 HR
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
    // Left-lead canter: three beats + suspension (not a fast diagonal trot)
    // Beat 1 HR → Beat 2 HL+FR → Beat 3 FL → hang
    const cycle = ((phase.t % (Math.PI * 2)) + Math.PI * 2) % (Math.PI * 2);
    const u = cycle / (Math.PI * 2); // 0..1
    const swing = (start: number, end: number, t: number) => {
      if (t < start || t > end) return 0;
      const x = (t - start) / (end - start);
      return Math.sin(x * Math.PI);
    };
    const hr = swing(0.0, 0.26, u);
    const diag = swing(0.24, 0.52, u);
    const fl = swing(0.48, 0.7, u);
    const susp = swing(0.68, 0.98, u);

    const amp = 0.62;
    // Stance vs swing: planted legs stay near 0; swinging legs reach amp
    const targets = [
      fl * amp - susp * 0.08, // FL lead
      diag * amp * 0.9 - hr * 0.05, // FR
      diag * amp * 0.95, // HL
      hr * amp - fl * 0.06, // HR first beat
    ];
    rig.legs.forEach((leg, i) => {
      const lift = Math.max(0, targets[i]!) * 0.16 + susp * 0.05;
      leg.rotation.z += (targets[i]! - leg.rotation.z) * blend;
      leg.position.y += (baseY + lift - leg.position.y) * blend;
    });
    // Rolling 1-2-3 rock, then float — distinct from trot's even bounce
    bob =
      (hr * 0.028 + diag * 0.04 + fl * 0.055 + susp * 0.085) *
      (speed > 0.5 ? 1 : 0.35);
    const rock = Math.sin(u * Math.PI * 2 - 0.4) * 0.055;
    const roll = (diag - hr) * 0.03;
    rig.neck.rotation.z += (-0.14 + rock - roll - rig.neck.rotation.z) * blend;
    rig.head.rotation.x += (rock * 0.7 - rig.head.rotation.x) * blend;
    if (rig.rider) {
      rig.rider.position.y += (1.58 + bob * 0.95 - rig.rider.position.y) * blend;
      rig.rider.rotation.z += (-rock * 0.55 + roll - rig.rider.rotation.z) * blend;
    }
    const tailY = Math.sin(u * Math.PI * 2) * 0.22;
    const tailZ = 0.2 + susp * 0.16;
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
      Math.sin(phase.t * (gait === "trot" ? 2 : 1.15)) * amp * 0.028 * (speed > 0.3 ? 1 : 0);
  }

  if (rig.rider) {
    rig.rider.position.y += (1.58 + bob * 0.6 - rig.rider.position.y) * blend;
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
