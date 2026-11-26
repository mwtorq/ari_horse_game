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
  /** Western Closet-style butterfly tack (overrides English when true) */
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
  /** Closet horse “Lychee” — cream / pale blonde */
  lychee: {
    coat: 0xf2e6d4,
    dark: 0xd4c4ac,
    mane: 0xf8f0dc,
    muzzle: 0xe0d0bc,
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

/** Graceful Closet / Ride & Rescue silhouettes */
const BREED_SCALE: Record<BreedKind, { body: number; neck: number; legs: number }> = {
  morgan: { body: 1, neck: 1.05, legs: 1.02 },
  thoroughbred: { body: 1.02, neck: 1.12, legs: 1.08 },
  quarter: { body: 1.06, neck: 0.98, legs: 0.98 },
  arabian: { body: 0.95, neck: 1.18, legs: 1.05 },
  paint: { body: 1.02, neck: 1.02, legs: 1 },
};

function mat(color: number, roughness = 0.55, metalness = 0.06) {
  return new THREE.MeshStandardMaterial({
    color,
    roughness,
    metalness,
    flatShading: false,
    envMapIntensity: 0.45,
  });
}

function leather(color: number = C.saddle) {
  return mat(color, 0.65, 0.1);
}

/** Butterfly wing canvas — turquoise / royal blue with soft veins */
function butterflyTex(): THREE.CanvasTexture {
  const c = document.createElement("canvas");
  c.width = c.height = 256;
  const ctx = c.getContext("2d")!;
  const g = ctx.createLinearGradient(0, 0, 256, 256);
  g.addColorStop(0, "#2ec8c8");
  g.addColorStop(0.45, "#3a7ad8");
  g.addColorStop(1, "#1a6098");
  ctx.fillStyle = g;
  ctx.fillRect(0, 0, 256, 256);
  ctx.strokeStyle = "rgba(10,20,40,0.55)";
  ctx.lineWidth = 2;
  for (let i = 0; i < 14; i++) {
    ctx.beginPath();
    ctx.moveTo(20 + i * 16, 10);
    ctx.quadraticCurveTo(128, 80 + i * 8, 236 - i * 10, 240);
    ctx.stroke();
  }
  for (let i = 0; i < 40; i++) {
    ctx.fillStyle = `rgba(255,255,255,${0.08 + Math.random() * 0.12})`;
    ctx.beginPath();
    ctx.arc(Math.random() * 256, Math.random() * 256, 2 + Math.random() * 6, 0, Math.PI * 2);
    ctx.fill();
  }
  const tex = new THREE.CanvasTexture(c);
  tex.colorSpace = THREE.SRGBColorSpace;
  tex.wrapS = tex.wrapT = THREE.RepeatWrapping;
  return tex;
}

const BUTTERFLY = butterflyTex();

function butterflyMat(roughness = 0.45) {
  return new THREE.MeshStandardMaterial({
    map: BUTTERFLY,
    color: 0xffffff,
    roughness,
    metalness: 0.12,
    envMapIntensity: 0.55,
  });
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
 * Closet “Lychee” — cream coat, graceful proportions, continuous overlapping
 * prims so neck/body/legs/head read as one connected mesh (no floating limbs).
 */
export function createHorseMesh(opts: HorseOptions = {}): HorseRig {
  const palette = opts.palette ?? PALETTES.lychee!;
  const breed = opts.breed ?? "arabian";
  const bs = BREED_SCALE[breed];
  const withRider = opts.withRider ?? true;
  const western = opts.withWesternTack ?? true;
  const withTack = western || (opts.withEnglishTack ?? withRider);
  const s = opts.scale ?? 1;

  const root = new THREE.Group();
  root.name = "horse";
  root.scale.setScalar(s);

  const coat = mat(palette.coat, 0.48, 0.05);
  if (palette === PALETTES.dappleGrey) {
    coat.map = Textures.coatDapple;
    coat.map.repeat.set(2.5, 2.5);
    coat.color = new THREE.Color(0xffffff);
    coat.roughness = 0.5;
  }
  const dark = mat(palette.dark, 0.52, 0.05);
  const maneMat = mat(palette.mane, 0.62, 0.03);
  const muzzleMat = mat(palette.muzzle, 0.58, 0.04);
  const leatherMat = leather(0x3a2a22);
  const leatherDark = leather(0x2a1c16);
  const metalBit = mat(0xc8c4b8, 0.32, 0.6);

  const body = new THREE.Group();
  root.add(body);

  // —— Continuous torso: overlapping capsules/spheres ——
  addPart(
    body,
    new THREE.CapsuleGeometry(0.3 * bs.body, 1.05 * bs.body, 8, 16),
    coat,
    [0, 1.26, 0],
    [0, 0, Math.PI / 2],
  );
  // Chest blends into neck root
  addPart(
    body,
    new THREE.SphereGeometry(0.34 * bs.body, 14, 12),
    coat,
    [0.52, 1.28, 0],
    undefined,
    [1.2, 1.0, 1.08],
  );
  // Haunches overlap barrel
  addPart(
    body,
    new THREE.SphereGeometry(0.33 * bs.body, 14, 12),
    coat,
    [-0.52, 1.26, 0],
    undefined,
    [1.25, 1.05, 1.1],
  );
  addPart(
    body,
    new THREE.SphereGeometry(0.16, 10, 8),
    coat,
    [0.22, 1.48, 0],
    undefined,
    [1.6, 0.48, 0.62],
  );
  // Belly tuck — overlaps barrel underside
  addPart(
    body,
    new THREE.SphereGeometry(0.26 * bs.body, 12, 10),
    coat,
    [0, 1.02, 0],
    undefined,
    [1.75, 0.5, 0.88],
  );

  // —— Neck: deep into chest, continuous into head ——
  const neck = new THREE.Group();
  neck.position.set(0.62, 1.36, 0); // seated into chest sphere
  body.add(neck);
  // Shoulder/neck junction filler (kills chest–neck gap)
  addPart(
    neck,
    new THREE.SphereGeometry(0.22 * bs.neck, 12, 10),
    coat,
    [-0.08, 0.02, 0],
    undefined,
    [1.15, 1.15, 1.05],
  );
  addPart(
    neck,
    new THREE.CapsuleGeometry(0.15 * bs.neck, 0.55 * bs.neck, 6, 12),
    coat,
    [0.22, 0.3, 0],
    [0, 0, -0.58],
  );
  addPart(
    neck,
    new THREE.SphereGeometry(0.18 * bs.neck, 10, 8),
    coat,
    [0.08, 0.1, 0],
    undefined,
    [1.05, 1.15, 0.95],
  );

  // —— Head: overlaps neck top ——
  const head = new THREE.Group();
  head.position.set(0.48 * bs.neck, 0.58 * bs.neck, 0);
  neck.add(head);
  addPart(
    head,
    new THREE.SphereGeometry(0.19, 12, 10),
    coat,
    [-0.02, 0.0, 0], // overlaps neck end
    undefined,
    [1.35, 0.9, 0.75],
  );
  addPart(
    head,
    new THREE.CylinderGeometry(0.065, 0.095, 0.3, 10),
    muzzleMat,
    [0.28, -0.04, 0],
    [0, 0, Math.PI / 2],
  );
  addPart(head, new THREE.SphereGeometry(0.07, 8, 6), muzzleMat, [0.42, -0.05, 0]);
  const earGeo = new THREE.ConeGeometry(0.04, 0.15, 6);
  addPart(head, earGeo, coat, [0.0, 0.2, 0.085], [0.12, 0, -0.22]);
  addPart(head, earGeo.clone(), coat, [0.0, 0.2, -0.085], [-0.12, 0, -0.22]);
  const eyeMat = mat(0x2a1a12, 0.28, 0.1);
  addPart(head, new THREE.SphereGeometry(0.028, 8, 6), eyeMat, [0.12, 0.04, 0.12]);
  addPart(head, new THREE.SphereGeometry(0.028, 8, 6), eyeMat, [0.12, 0.04, -0.12]);
  // Soft eye highlight
  addPart(head, new THREE.SphereGeometry(0.01, 6, 4), mat(0xffffff, 0.2), [0.14, 0.05, 0.125]);
  addPart(head, new THREE.SphereGeometry(0.01, 6, 4), mat(0xffffff, 0.2), [0.14, 0.05, -0.125]);

  // Flowing pale mane — draped to one side like Closet
  const mane = new THREE.Group();
  neck.add(mane);
  for (let i = 0; i < 11; i++) {
    const tuft = new THREE.Mesh(
      new THREE.ConeGeometry(0.05, 0.28 + (i % 3) * 0.05, 6),
      maneMat,
    );
    tuft.position.set(0.02 + i * 0.055, 0.36 - i * 0.03, 0.06 + (i % 2) * 0.02);
    tuft.rotation.z = 0.5 + i * 0.03;
    tuft.rotation.y = 0.35;
    tuft.castShadow = true;
    mane.add(tuft);
  }
  // Forelock
  addPart(head, new THREE.ConeGeometry(0.07, 0.2, 6), maneMat, [0.06, 0.14, 0.04], [0.1, 0.3, 0.85]);

  // Tail — continuous from dock into haunches
  const tail = new THREE.Group();
  tail.position.set(-0.78, 1.3, 0);
  body.add(tail);
  addPart(tail, new THREE.SphereGeometry(0.1, 8, 6), maneMat, [0.05, 0.02, 0]); // dock filler
  addPart(tail, new THREE.ConeGeometry(0.1, 0.95, 8), maneMat, [-0.28, -0.3, 0], [0, 0, 0.48]);
  addPart(
    tail,
    new THREE.ConeGeometry(0.07, 0.7, 7),
    maneMat,
    [-0.36, -0.48, 0.03],
    [0.08, 0, 0.52],
  );

  // —— Legs: sockets deep into barrel (no floating) ——
  const legs: THREE.Group[] = [];
  const legDefs: [number, number, boolean][] = [
    [0.4, 0.16, true],
    [0.4, -0.16, true],
    [-0.4, 0.16, false],
    [-0.4, -0.16, false],
  ];
  const legLen = bs.legs;
  const wrapMat = butterflyMat(0.5);
  for (const [x, z] of legDefs) {
    const leg = new THREE.Group();
    // Pivot high inside body so upper capsule overlaps barrel
    leg.position.set(x, 1.18, z);
    body.add(leg);
    // Shoulder/hip ball inside body
    addPart(leg, new THREE.SphereGeometry(0.11, 10, 8), coat, [0, 0.02, 0]);
    addPart(
      leg,
      new THREE.CapsuleGeometry(0.07, 0.36 * legLen, 4, 8),
      coat,
      [0, -0.24 * legLen, 0],
    );
    // Knee overlap
    addPart(
      leg,
      new THREE.SphereGeometry(0.065, 8, 6),
      coat,
      [0, -0.46 * legLen, 0],
    );
    addPart(
      leg,
      new THREE.CapsuleGeometry(0.05, 0.34 * legLen, 4, 8),
      dark,
      [0, -0.68 * legLen, 0],
    );
    // Hoof connected
    addPart(
      leg,
      new THREE.CylinderGeometry(0.048, 0.055, 0.09, 8),
      mat(0x3a3028, 0.8),
      [0, -0.94 * legLen, 0.01],
    );
    // Turquoise butterfly boots / wraps (Closet look)
    if (western) {
      addPart(
        leg,
        new THREE.CylinderGeometry(0.078, 0.072, 0.28 * legLen, 10),
        wrapMat,
        [0, -0.72 * legLen, 0],
      );
    }
    legs.push(leg);
  }

  if (withTack) {
    if (western) {
      addWesternButterflyTack(body, neck, head, leatherMat, leatherDark, metalBit);
    } else {
      addEnglishTack(body, neck, head, leatherMat, leatherDark, metalBit);
    }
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
    rider = createRider(leatherMat, western);
    // Seat in saddle — hips connected to saddle surface
    rider.position.set(0.02, 1.52, 0);
    rider.scale.set(0.92, 1.0, 0.92);
    body.add(rider);
  }

  if (breed === "paint" || palette === PALETTES.paint) {
    addPart(
      body,
      new THREE.SphereGeometry(0.26, 10, 8),
      dark,
      [0.18, 1.28, 0.26],
      undefined,
      [1.1, 0.85, 0.45],
    );
  }

  return { root, legs, neck, head, tail, mane, rider, body };
}

function addWesternButterflyTack(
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

  // Large butterfly wing pad under Western saddle
  const pad = butterflyMat(0.48);
  addPart(saddle, new THREE.BoxGeometry(0.55, 0.05, 0.72), pad, [0, -0.02, 0]);
  // Wing flare sides
  addPart(
    saddle,
    new THREE.SphereGeometry(0.28, 10, 8),
    pad,
    [0.05, 0.0, 0.32],
    undefined,
    [0.9, 0.25, 0.7],
  );
  addPart(
    saddle,
    new THREE.SphereGeometry(0.28, 10, 8),
    pad,
    [0.05, 0.0, -0.32],
    undefined,
    [0.9, 0.25, 0.7],
  );

  // Dark Western saddle tree
  addPart(saddle, new THREE.BoxGeometry(0.4, 0.1, 0.42), leatherMat, [0, 0.06, 0]);
  addPart(
    saddle,
    new THREE.SphereGeometry(0.14, 10, 8),
    leatherDark,
    [0.18, 0.14, 0],
    undefined,
    [0.9, 0.7, 0.85],
  ); // horn/pommel area
  addPart(saddle, new THREE.BoxGeometry(0.12, 0.16, 0.32), leatherMat, [-0.16, 0.14, 0]); // cantle
  addPart(
    saddle,
    new THREE.SphereGeometry(0.12, 8, 6),
    leatherDark,
    [0.0, 0.12, 0],
    undefined,
    [1.2, 0.45, 0.95],
  );

  // Stirrups
  for (const side of [1, -1]) {
    addPart(saddle, new THREE.BoxGeometry(0.03, 0.4, 0.02), leatherDark, [
      0.05,
      -0.18,
      side * 0.26,
    ]);
    const iron = new THREE.Mesh(new THREE.TorusGeometry(0.07, 0.014, 5, 10), metalBit);
    iron.position.set(0.05, -0.4, side * 0.26);
    iron.rotation.x = Math.PI / 2;
    iron.castShadow = true;
    saddle.add(iron);
  }

  // Y breastplate + chest butterfly ornament
  const breast = new THREE.Group();
  breast.position.set(0.55, 1.08, 0);
  body.add(breast);
  addPart(
    breast,
    new THREE.TorusGeometry(0.3, 0.018, 5, 16, Math.PI * 1.15),
    leatherMat,
    [0, 0.02, 0],
    [Math.PI / 2, 0.15, 0],
  );
  addPart(breast, new THREE.BoxGeometry(0.35, 0.025, 0.025), leatherDark, [0.05, -0.05, 0.12], [
    0,
    0,
    0.4,
  ]);
  addPart(breast, new THREE.BoxGeometry(0.35, 0.025, 0.025), leatherDark, [0.05, -0.05, -0.12], [
    0,
    0,
    -0.4,
  ]);
  addPart(
    breast,
    new THREE.SphereGeometry(0.09, 10, 8),
    butterflyMat(0.4),
    [0.22, 0.0, 0],
    undefined,
    [0.7, 0.55, 0.35],
  );

  // Bridle with turquoise browband
  addPart(
    head,
    new THREE.TorusGeometry(0.17, 0.014, 5, 16),
    leatherMat,
    [0.04, 0.08, 0],
    [0.3, Math.PI / 2, 0],
  );
  addPart(
    head,
    new THREE.TorusGeometry(0.12, 0.014, 5, 12),
    mat(C.turquoise, 0.4, 0.15),
    [0.02, 0.12, 0],
    [0.2, Math.PI / 2, 0],
  );
  addPart(
    head,
    new THREE.TorusGeometry(0.11, 0.012, 5, 12),
    leatherMat,
    [0.26, -0.02, 0],
    [0, Math.PI / 2, 0],
  );
  addPart(head, new THREE.BoxGeometry(0.26, 0.016, 0.016), leatherDark, [0.14, 0.02, 0.11], [
    0,
    0.15,
    -0.3,
  ]);
  addPart(head, new THREE.BoxGeometry(0.26, 0.016, 0.016), leatherDark, [0.14, 0.02, -0.11], [
    0,
    -0.15,
    0.3,
  ]);
  addPart(
    head,
    new THREE.CylinderGeometry(0.011, 0.011, 0.18, 8),
    metalBit,
    [0.36, -0.05, 0],
    [Math.PI / 2, 0, 0],
  );

  const reinL = new THREE.Mesh(
    new THREE.TubeGeometry(
      new THREE.CatmullRomCurve3([
        new THREE.Vector3(0.38, -0.04, 0.09),
        new THREE.Vector3(0.08, 0.12, 0.16),
        new THREE.Vector3(-0.5, 0.32, 0.2),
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
        new THREE.Vector3(0.38, -0.04, -0.09),
        new THREE.Vector3(0.08, 0.12, -0.16),
        new THREE.Vector3(-0.5, 0.32, -0.2),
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

  addPart(
    neck,
    new THREE.TorusGeometry(0.2, 0.014, 5, 12),
    leatherMat,
    [0.08, 0.12, 0],
    [0.35, Math.PI / 2, 0],
  );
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
  addPart(saddle, new THREE.BoxGeometry(0.5, 0.04, 0.55), mat(0xe8e0d0, 0.88), [0, -0.02, 0]);
  for (const side of [1, -1]) {
    addPart(saddle, new THREE.BoxGeometry(0.03, 0.45, 0.02), leatherDark, [
      0.05,
      -0.2,
      side * 0.28,
    ]);
  }
  addPart(
    head,
    new THREE.TorusGeometry(0.17, 0.014, 5, 16),
    leatherMat,
    [0.05, 0.08, 0],
    [0.3, Math.PI / 2, 0],
  );
  void neck;
  void metalBit;
}

/**
 * Slim Closet Barbie — continuous torso/limbs, blue bun, charcoal + butterfly
 * Western outfit. Seated hips overlap saddle.
 */
function createRider(leatherMat: THREE.Material, western: boolean): THREE.Group {
  const rider = new THREE.Group();
  const skin = mat(C.riderSkin, 0.48, 0.04);
  const vest = mat(C.riderShirt, 0.55, 0.05);
  const pants = mat(C.riderPants, 0.62, 0.04);
  const boots = mat(0x2a2220, 0.7, 0.06);
  const hairMat = mat(C.riderHair, 0.55, 0.05);
  const wing = butterflyMat(0.42);

  // Hips — connected seat
  addPart(rider, new THREE.SphereGeometry(0.12, 12, 10), pants, [0, 0.06, 0], undefined, [
    1.05,
    0.65,
    0.95,
  ]);
  // Waist → torso continuous
  addPart(rider, new THREE.SphereGeometry(0.09, 10, 8), pants, [0, 0.18, 0]);
  addPart(rider, new THREE.CapsuleGeometry(0.1, 0.28, 5, 10), vest, [0, 0.4, 0]);
  // Shoulders connected to torso
  addPart(rider, new THREE.SphereGeometry(0.11, 10, 8), vest, [0, 0.55, 0], undefined, [
    1.35,
    0.55,
    0.9,
  ]);

  if (western) {
    // Butterfly shoulder caps
    addPart(
      rider,
      new THREE.SphereGeometry(0.1, 10, 8),
      wing,
      [0.02, 0.56, 0.16],
      undefined,
      [0.7, 0.45, 0.55],
    );
    addPart(
      rider,
      new THREE.SphereGeometry(0.1, 10, 8),
      wing,
      [0.02, 0.56, -0.16],
      undefined,
      [0.7, 0.45, 0.55],
    );
  }

  // Arms — shoulder balls + capsules overlapping
  for (const side of [1, -1]) {
    addPart(rider, new THREE.SphereGeometry(0.045, 8, 6), vest, [0.02, 0.52, side * 0.16]);
    addPart(
      rider,
      new THREE.CapsuleGeometry(0.035, 0.26, 4, 8),
      vest,
      [0.08, 0.4, side * 0.2],
      [side * 0.85, 0, side * 0.35],
    );
    addPart(rider, new THREE.SphereGeometry(0.032, 8, 6), skin, [0.16, 0.28, side * 0.28]);
  }

  // Neck + head connected
  addPart(rider, new THREE.CylinderGeometry(0.04, 0.05, 0.1, 8), skin, [0, 0.64, 0]);
  addPart(rider, new THREE.SphereGeometry(0.105, 12, 10), skin, [0, 0.74, 0]);

  // Light blue bun + crystal crown
  addPart(
    rider,
    new THREE.SphereGeometry(0.1, 10, 8),
    hairMat,
    [0, 0.78, -0.02],
    undefined,
    [1.05, 0.95, 1.1],
  );
  addPart(rider, new THREE.SphereGeometry(0.09, 10, 8), hairMat, [0, 0.9, -0.02]);
  if (western) {
    addPart(
      rider,
      new THREE.ConeGeometry(0.07, 0.08, 6),
      mat(C.butterflyBlue, 0.3, 0.4),
      [0, 0.98, 0],
    );
    addPart(rider, new THREE.SphereGeometry(0.025, 6, 5), mat(0xa8e8ff, 0.25, 0.5), [0, 1.02, 0]);
  }

  // Legs — hips into thighs into flares (continuous)
  for (const side of [1, -1]) {
    addPart(rider, new THREE.SphereGeometry(0.055, 8, 6), pants, [0.02, 0.02, side * 0.1]);
    addPart(
      rider,
      new THREE.CapsuleGeometry(0.045, 0.28, 4, 8),
      pants,
      [0.02, -0.12, side * 0.14],
      [side * 0.9, 0, 0],
    );
    // Flare bottoms
    addPart(
      rider,
      new THREE.CylinderGeometry(0.08, 0.045, 0.22, 10),
      pants,
      [0.02, -0.32, side * 0.28],
      [side * 0.15, 0, 0],
    );
    if (western) {
      // Butterfly patches on outer flare
      addPart(
        rider,
        new THREE.SphereGeometry(0.07, 8, 6),
        wing,
        [0.02, -0.3, side * 0.36],
        undefined,
        [0.55, 0.7, 0.25],
      );
    }
    addPart(
      rider,
      new THREE.CapsuleGeometry(0.038, 0.16, 4, 8),
      boots,
      [0.02, -0.42, side * 0.32],
      [side * 0.15, 0, 0],
    );
  }

  void leatherMat;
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
            : 4.6; // gallop — faster 4-beat
  const speedFactor =
    gait === "halt" ? 0 : Math.min(1.1, 0.4 + speed / Math.max(0.8, GAIT_REF[gait]));
  phase.t += dt * cadence * speedFactor;

  const blend = 1 - Math.exp(-10 * dt);
  const baseY = 1.18;
  let bob = 0;

  if (gait === "halt") {
    rig.legs.forEach((leg) => {
      leg.rotation.z += (0 - leg.rotation.z) * blend;
      leg.position.y += (baseY - leg.position.y) * blend;
    });
  } else if (isCanter(gait)) {
    // True left-lead canter: HR → (HL+FR) → FL → suspension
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
    // Distinct footfalls — planted legs near 0, swinging reach amp
    const targets = [
      fl * amp - susp * 0.06, // FL lead
      diag * amp * 0.88 - hr * 0.04, // FR
      diag * amp * 0.92, // HL
      hr * amp - fl * 0.05, // HR first beat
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
      rig.rider.position.y += (1.52 + bob * 0.9 - rig.rider.position.y) * blend;
      rig.rider.rotation.z += (-rock * 0.5 + roll - rig.rider.rotation.z) * blend;
    }
    rig.tail.rotation.y += (Math.sin(u * Math.PI * 2) * 0.2 - rig.tail.rotation.y) * blend;
    rig.tail.rotation.z += (0.18 + susp * 0.16 - rig.tail.rotation.z) * blend;
    return bob;
  } else if (isGallop(gait)) {
    // 4-beat transverse gallop: HR → HL → FR → FL → hang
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
      fl * amp + hang * 0.1, // FL
      fr * amp + hang * 0.1, // FR
      hl * amp + hang * 0.08, // HL
      hr * amp + hang * 0.06, // HR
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
      rig.rider.position.y += (1.52 + bob * 1.05 - rig.rider.position.y) * blend;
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
    rig.rider.position.y += (1.52 + bob * 0.55 - rig.rider.position.y) * blend;
    const lean = -Math.sin(phase.t) * 0.018;
    rig.rider.rotation.z += (lean - rig.rider.rotation.z) * blend;
  }

  const neckBase = gait === "halt" ? -0.04 : -0.07;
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
