import * as THREE from "three";
import { C } from "./colors.ts";
import {
  createHorseMesh,
  PALETTES,
  type BreedKind,
  type HorsePalette,
} from "./horseMesh.ts";
import { Textures, stdMat } from "./materials.ts";

export type Collider = {
  x: number;
  y: number;
  z: number;
  hx: number;
  hy: number;
  hz: number;
};

export type EnvBuild = {
  group: THREE.Group;
  colliders: Collider[];
  groundSize: number;
  spawn: { x: number; y: number; z: number; yaw: number };
};

export function buildEnvironment(scene: THREE.Scene): EnvBuild {
  const group = new THREE.Group();
  const colliders: Collider[] = [];
  const groundSize = 200;

  // Bright cartoon ranch fog — soft lavender-blue haze
  scene.fog = new THREE.FogExp2(0xd0eef8, 0.0058);
  scene.background = new THREE.Color(C.skyTop);

  // Ride & Rescue lighting: high fill, warm sun, pink rim
  scene.add(new THREE.AmbientLight(0xfff0f8, 0.48));
  const hemi = new THREE.HemisphereLight(0xd8f0ff, 0x7acc58, 0.95);
  scene.add(hemi);
  const sun = new THREE.DirectionalLight(0xfff6d8, 1.55);
  sun.position.set(48, 72, 28);
  sun.castShadow = true;
  sun.shadow.mapSize.set(2048, 2048);
  sun.shadow.camera.near = 10;
  sun.shadow.camera.far = 180;
  sun.shadow.camera.left = -70;
  sun.shadow.camera.right = 70;
  sun.shadow.camera.top = 70;
  sun.shadow.camera.bottom = -70;
  sun.shadow.bias = -0.00018;
  scene.add(sun);
  const fill = new THREE.DirectionalLight(0xffc0e0, 0.42);
  fill.position.set(-40, 28, -20);
  scene.add(fill);
  const rim = new THREE.DirectionalLight(0xffe8a0, 0.35);
  rim.position.set(10, 18, -50);
  scene.add(rim);

  addSky(group);
  addTerrain(group);
  addGrass(group);
  addWildflowers(group);
  addTrees(group, colliders);

  // Core facilities
  const barn = buildBarn(colliders);
  barn.position.set(0, 0, -8);
  group.add(barn);

  addArena(group, colliders, 0, 24);
  addRoundPen(group, colliders, 18, -6);
  addFarmhouse(group, colliders, -38, -18);
  addMeadow(group, colliders, 42, 12);
  addCreek(group, colliders, -32, 38);
  addOrchard(group, colliders, 28, -36);
  addXcField(group, colliders, 36, 40);
  addTrailNetwork(group);
  addPropertyFence(group, colliders);
  addWaymarkers(group, colliders);

  scene.add(group);

  return {
    group,
    colliders,
    groundSize,
    // Face +Z (arena door). Mesh +X → (cos θ, 0, −sin θ); θ = −π/2 → +Z
    spawn: { x: 0, y: 1.12, z: -6, yaw: -Math.PI / 2 },
  };
}

function mat(color: number, roughness = 0.72) {
  return new THREE.MeshStandardMaterial({
    color,
    roughness,
    metalness: 0.06,
    envMapIntensity: 0.55,
  });
}

function addSky(group: THREE.Group) {
  const skyGeo = new THREE.SphereGeometry(220, 40, 20);
  const skyMat = new THREE.ShaderMaterial({
    side: THREE.BackSide,
    depthWrite: false,
    uniforms: {
      top: { value: new THREE.Color(0x4aa8f0) },
      mid: { value: new THREE.Color(0xb8e0ff) },
      bot: { value: new THREE.Color(0xffe8f4) },
    },
    vertexShader: `varying vec3 vPos; void main(){ vPos=normalize(position); gl_Position=projectionMatrix*modelViewMatrix*vec4(position,1.0); }`,
    fragmentShader: `uniform vec3 top,mid,bot; varying vec3 vPos; void main(){ float h=clamp(vPos.y*0.5+0.5,0.0,1.0); vec3 col=mix(bot,mid,smoothstep(0.0,0.42,h)); col=mix(col,top,smoothstep(0.32,1.0,h)); gl_FragColor=vec4(col,1.0); }`,
  });
  group.add(new THREE.Mesh(skyGeo, skyMat));

  const cloudMat = new THREE.MeshStandardMaterial({
    color: 0xffffff,
    transparent: true,
    opacity: 0.88,
    roughness: 0.95,
    flatShading: true,
  });
  for (let i = 0; i < 22; i++) {
    const cloud = new THREE.Group();
    for (let j = 0; j < 6; j++) {
      const p = new THREE.Mesh(new THREE.SphereGeometry(2.6 + j * 0.5, 8, 6), cloudMat);
      p.position.set(j * 2.0 - 3.2, (j % 2) * 0.55, (j % 3) - 1);
      cloud.add(p);
    }
    cloud.position.set((Math.random() - 0.5) * 180, 28 + Math.random() * 22, (Math.random() - 0.5) * 180);
    cloud.scale.setScalar(1.5 + Math.random() * 1.4);
    group.add(cloud);
  }
}

function addTerrain(group: THREE.Group) {
  const seg = 100;
  const geo = new THREE.PlaneGeometry(200, 200, seg, seg);
  geo.rotateX(-Math.PI / 2);
  const pos = geo.attributes.position!;
  for (let i = 0; i < pos.count; i++) {
    const x = pos.getX(i);
    const z = pos.getZ(i);
    const flat =
      (Math.abs(x) < 14 && z > -24 && z < 8) || // barn yard
      Math.hypot(x, z - 24) < 17 || // arena
      Math.hypot(x - 18, z + 6) < 9 || // round pen
      Math.hypot(x + 38, z + 18) < 12 || // farmhouse
      Math.hypot(x - 42, z - 12) < 14 || // meadow
      Math.hypot(x + 32, z - 38) < 12 || // creek banks flattened lightly
      Math.hypot(x - 28, z + 36) < 12 || // orchard
      Math.hypot(x - 36, z - 40) < 14; // xc
    let h =
      Math.sin(x * 0.045) * Math.cos(z * 0.04) * 1.4 +
      Math.sin(x * 0.11 + z * 0.07) * 0.45 +
      Math.cos(z * 0.09) * 0.35;
    // Creek depression
    const creek = Math.exp(-((x + 32) * (x + 32) + (z - 38) * (z - 38)) / 90);
    h -= creek * 1.2;
    if (flat) h *= 0.08;
    pos.setY(i, h);
  }
  geo.computeVertexNormals();
  const colors = new Float32Array(pos.count * 3);
  const cA = new THREE.Color(C.grassA);
  const cB = new THREE.Color(C.grassB);
  const dirt = new THREE.Color(C.path);
  const sand = new THREE.Color(0xe8d4a0);
  const tmp = new THREE.Color();
  for (let i = 0; i < pos.count; i++) {
    const x = pos.getX(i);
    const z = pos.getZ(i);
    const n = (Math.sin(x * 0.2) + Math.cos(z * 0.18)) * 0.5 + 0.5;
    tmp.copy(cA).lerp(cB, n);
    if (Math.hypot(x, z - 24) < 16) tmp.copy(sand);
    if (Math.hypot(x - 18, z + 6) < 8) tmp.copy(sand);
    if (Math.abs(x) < 12 && z > -20 && z < 5) tmp.lerp(dirt, 0.55);
    // Lane to farmhouse
    if (x > -40 && x < -2 && Math.abs(z + 12) < 2.2) tmp.lerp(dirt, 0.75);
    // Trail strips
    if (Math.abs(Math.hypot(x - 20, z - 10) - 22) < 1.4) tmp.lerp(dirt, 0.6);
    colors[i * 3] = tmp.r;
    colors[i * 3 + 1] = tmp.g;
    colors[i * 3 + 2] = tmp.b;
  }
  geo.setAttribute("color", new THREE.BufferAttribute(colors, 3));
  const mesh = new THREE.Mesh(
    geo,
    new THREE.MeshStandardMaterial({
      vertexColors: true,
      roughness: 0.82,
      metalness: 0.04,
      map: Textures.grass,
    }),
  );
  // vertex colors * map — tone down map influence
  mesh.material.map!.repeat.set(40, 40);
  mesh.material.color = new THREE.Color(0xffffff);
  mesh.receiveShadow = true;
  group.add(mesh);

  // Distant hills
  for (let i = 0; i < 10; i++) {
    const ang = (i / 10) * Math.PI * 2;
    const hill = new THREE.Mesh(
      new THREE.SphereGeometry(22 + (i % 4) * 6, 16, 10),
      mat(i % 2 ? C.grassC : C.pine, 1),
    );
    hill.scale.y = 0.28;
    hill.position.set(Math.cos(ang) * 105, -5, Math.sin(ang) * 105);
    group.add(hill);
  }
}

function addGrass(group: THREE.Group) {
  const geo = new THREE.ConeGeometry(0.06, 0.34, 4);
  geo.translate(0, 0.17, 0);
  const mesh = new THREE.InstancedMesh(geo, mat(C.grassB, 0.9), 1400);
  const dummy = new THREE.Object3D();
  let n = 0;
  for (let i = 0; i < 2200 && n < 1400; i++) {
    const a = Math.random() * Math.PI * 2;
    const d = 6 + Math.random() * 70;
    const x = Math.cos(a) * d;
    const z = Math.sin(a) * d;
    if (Math.hypot(x, z - 24) < 16) continue;
    if (Math.abs(x) < 12 && z > -22 && z < 6) continue;
    dummy.position.set(x, 0, z);
    dummy.rotation.y = Math.random() * Math.PI;
    dummy.scale.setScalar(0.6 + Math.random() * 1.2);
    dummy.updateMatrix();
    mesh.setMatrixAt(n++, dummy.matrix);
  }
  mesh.count = n;
  group.add(mesh);
}

/** Candy-colored wildflower clusters — Ride & Rescue meadow feel */
function addWildflowers(group: THREE.Group) {
  const petals = [
    mat(C.flowerPink, 0.55),
    mat(C.flowerLav, 0.55),
    mat(C.flowerYel, 0.5),
    mat(0xfff8ff, 0.55),
  ];
  const geo = new THREE.SphereGeometry(0.07, 6, 5);
  const count = 900;
  const meshes = petals.map((m) => new THREE.InstancedMesh(geo, m, count));
  const dummy = new THREE.Object3D();
  const counts = [0, 0, 0, 0];
  for (let i = 0; i < 1600; i++) {
    const a = Math.random() * Math.PI * 2;
    const d = 8 + Math.random() * 72;
    const x = Math.cos(a) * d;
    const z = Math.sin(a) * d;
    if (Math.hypot(x, z - 24) < 16) continue;
    if (Math.abs(x) < 12 && z > -22 && z < 6) continue;
    const pi = i % petals.length;
    if (counts[pi]! >= count) continue;
    dummy.position.set(x, 0.12 + Math.random() * 0.08, z);
    dummy.scale.setScalar(0.7 + Math.random() * 1.1);
    dummy.updateMatrix();
    meshes[pi]!.setMatrixAt(counts[pi]!, dummy.matrix);
    counts[pi]!++;
  }
  meshes.forEach((m, i) => {
    m.count = counts[i]!;
    group.add(m);
  });
}

function addTrees(group: THREE.Group, colliders: Collider[]) {
  for (let i = 0; i < 70; i++) {
    const a = Math.random() * Math.PI * 2;
    const d = 30 + Math.random() * 55;
    const x = Math.cos(a) * d;
    const z = Math.sin(a) * d;
    if (nearFacility(x, z)) continue;
    const tree = makeTree(i % 3 === 0);
    tree.position.set(x, 0, z);
    tree.scale.setScalar(0.85 + Math.random() * 0.75);
    tree.rotation.y = Math.random() * Math.PI;
    group.add(tree);
    colliders.push({ x, y: 1, z, hx: 0.35, hy: 1.2, hz: 0.35 });
  }
}

function nearFacility(x: number, z: number) {
  return (
    (Math.abs(x) < 16 && z > -26 && z < 42) ||
    Math.hypot(x + 38, z + 18) < 16 ||
    Math.hypot(x - 42, z - 12) < 16 ||
    Math.hypot(x + 32, z - 38) < 14 ||
    Math.hypot(x - 28, z + 36) < 14 ||
    Math.hypot(x - 36, z - 40) < 16 ||
    Math.hypot(x - 18, z + 6) < 11
  );
}

function makeTree(pine: boolean) {
  const g = new THREE.Group();
  const trunk = new THREE.Mesh(
    new THREE.CylinderGeometry(0.12, 0.2, 1.5, 7),
    stdMat(C.woodDark, { map: Textures.wood, roughness: 0.95 }),
  );
  trunk.position.y = 0.75;
  trunk.castShadow = true;
  g.add(trunk);
  if (pine) {
    for (let i = 0; i < 3; i++) {
      const cone = new THREE.Mesh(new THREE.ConeGeometry(1.15 - i * 0.25, 1.55, 8), mat(C.pine));
      cone.position.y = 1.55 + i * 0.85;
      cone.castShadow = true;
      g.add(cone);
    }
  } else {
    const c = new THREE.Mesh(new THREE.SphereGeometry(1.35, 12, 10), mat(C.leaf));
    c.position.y = 2.25;
    c.scale.set(1.25, 0.95, 1.25);
    c.castShadow = true;
    g.add(c);
    const c2 = new THREE.Mesh(new THREE.SphereGeometry(0.85, 10, 8), mat(C.leafDark));
    c2.position.set(0.55, 2.05, 0.25);
    c2.castShadow = true;
    g.add(c2);
  }
  return g;
}

function pushBox(
  colliders: Collider[],
  x: number,
  y: number,
  z: number,
  hx: number,
  hy: number,
  hz: number,
) {
  colliders.push({ x, y, z, hx, hy, hz });
}

function wall(
  parent: THREE.Object3D,
  colliders: Collider[],
  material: THREE.Material,
  x: number,
  y: number,
  z: number,
  hx: number,
  hy: number,
  hz: number,
  worldOff: { x: number; z: number } = { x: 0, z: 0 },
) {
  const mesh = new THREE.Mesh(new THREE.BoxGeometry(hx * 2, hy * 2, hz * 2), material);
  mesh.position.set(x, y, z);
  mesh.castShadow = true;
  mesh.receiveShadow = true;
  parent.add(mesh);
  pushBox(colliders, x + worldOff.x, y, z + worldOff.z, hx, hy, hz);
}

function buildBarn(colliders: Collider[]): THREE.Group {
  const barn = new THREE.Group();
  const wood = stdMat(C.wood, { map: Textures.wood, roughness: 0.78 });
  const woodDark = stdMat(C.woodDark, { map: Textures.wood, roughness: 0.82 });
  const red = mat(C.barnRed, 0.62);
  const trim = mat(C.barnTrim, 0.55);
  const roofMat = mat(C.barnRoof, 0.58);
  const straw = mat(0xe8d080, 0.88);
  const W = 24;
  const D = 30;
  const H = 7;
  const off = { x: 0, z: -8 };

  const floor = new THREE.Mesh(
    new THREE.BoxGeometry(W - 0.3, 0.16, D - 0.3),
    stdMat(C.dirt, { map: Textures.dirt, roughness: 0.95, repeat: 8 }),
  );
  floor.position.y = 0.05;
  floor.receiveShadow = true;
  barn.add(floor);

  const aisle = new THREE.Mesh(
    new THREE.BoxGeometry(4.4, 0.05, D - 2),
    stdMat(C.path, { map: Textures.dirt, roughness: 0.9, repeat: 4 }),
  );
  aisle.position.set(0, 0.14, 0);
  aisle.receiveShadow = true;
  barn.add(aisle);

  // Walls with +Z door — Barbie red front, warm wood sides, white trim band
  wall(barn, colliders, wood, 0, H / 2, -D / 2, W / 2, H / 2, 0.2, off);
  wall(barn, colliders, wood, -W / 2, H / 2, 0, 0.2, H / 2, D / 2, off);
  wall(barn, colliders, wood, W / 2, H / 2, 0, 0.2, H / 2, D / 2, off);
  const doorHalf = 2.4;
  const side = (W / 2 - doorHalf) / 2;
  wall(barn, colliders, red, -(doorHalf + side), H / 2, D / 2, side, H / 2, 0.2, off);
  wall(barn, colliders, red, doorHalf + side, H / 2, D / 2, side, H / 2, 0.2, off);
  wall(barn, colliders, red, 0, H - 0.9, D / 2, doorHalf + 0.5, 0.9, 0.2, off);
  // White trim along eaves / doorway frame
  const eave = new THREE.Mesh(new THREE.BoxGeometry(W + 0.4, 0.22, 0.28), trim);
  eave.position.set(0, H - 0.15, D / 2 + 0.15);
  barn.add(eave);
  for (const sx of [-doorHalf - 0.15, doorHalf + 0.15]) {
    const jamb = new THREE.Mesh(new THREE.BoxGeometry(0.18, 4.2, 0.22), trim);
    jamb.position.set(sx, 2.1, D / 2 + 0.12);
    barn.add(jamb);
  }

  // Open door leaves parked aside
  for (const sx of [-3.4, 3.4]) {
    const door = new THREE.Mesh(new THREE.BoxGeometry(2.1, 4.0, 0.14), red);
    door.position.set(sx, 2.0, D / 2 + 0.25);
    door.castShadow = true;
    barn.add(door);
    const knob = new THREE.Mesh(new THREE.SphereGeometry(0.08, 8, 6), mat(0xffd070, 0.35));
    knob.position.set(sx + (sx < 0 ? 0.8 : -0.8), 2.0, D / 2 + 0.35);
    barn.add(knob);
  }

  const roof = new THREE.Mesh(new THREE.ConeGeometry(17, 5, 4), roofMat);
  roof.position.set(0, H + 1.8, 0);
  roof.rotation.y = Math.PI / 4;
  roof.scale.set(1.2, 1, D / 18);
  roof.castShadow = true;
  barn.add(roof);

  // Beams + loft hints
  for (let i = -2; i <= 2; i++) {
    const beam = new THREE.Mesh(new THREE.BoxGeometry(W - 1.2, 0.28, 0.28), woodDark);
    beam.position.set(0, H - 0.5, i * 5.5);
    barn.add(beam);
  }

  // Warm pink-gold interior lights
  for (const z of [-10, 0, 10]) {
    const light = new THREE.PointLight(0xffd0c0, 1.85, 26, 2);
    light.position.set(0, 5.2, z);
    barn.add(light);
  }

  // Tack room (SW corner)
  wall(barn, colliders, woodDark, -8, 1.5, -11, 3, 1.5, 0.12, off);
  wall(barn, colliders, woodDark, -8, 1.5, -8, 0.12, 1.5, 1.6, off);
  const trunk = new THREE.Mesh(new THREE.BoxGeometry(1.4, 0.8, 0.7), woodDark);
  trunk.position.set(-8, 0.45, -10);
  barn.add(trunk);
  pushBox(colliders, -8, 0.45, -18, 0.75, 0.45, 0.4);

  // Feed room (SE)
  wall(barn, colliders, woodDark, 8, 1.5, -11, 3, 1.5, 0.12, off);
  const bags = new THREE.Mesh(new THREE.BoxGeometry(1.6, 1.0, 0.8), mat(0xc4a060));
  bags.position.set(8, 0.55, -10);
  barn.add(bags);
  pushBox(colliders, 8, 0.55, -18, 0.85, 0.55, 0.45);

  const stallSpecs: { palette: HorsePalette; breed: BreedKind }[] = [
    { palette: PALETTES.bay!, breed: "thoroughbred" },
    { palette: PALETTES.chestnut!, breed: "morgan" },
    { palette: PALETTES.black!, breed: "quarter" },
    { palette: PALETTES.palomino!, breed: "arabian" },
    { palette: PALETTES.paint!, breed: "paint" },
    { palette: PALETTES.buckskin!, breed: "quarter" },
    { palette: PALETTES.dappleGrey!, breed: "thoroughbred" },
    { palette: PALETTES.chestnut!, breed: "arabian" },
  ];

  let si = 0;
  for (const side of [-1, 1]) {
    for (let i = 0; i < 4; i++) {
      const z = -11 + i * 6.2;
      const x = side * 6.5;
      buildStall(barn, colliders, x, z, side, 3.5, 3.8, wood, woodDark, straw, off);
      const spec = stallSpecs[si++]!;
      const npc = createHorseMesh({
        palette: spec.palette,
        breed: spec.breed,
        withRider: false,
        withEnglishTack: false,
        scale: 0.92 + (si % 3) * 0.04,
      });
      npc.root.position.set(x, 0, z);
      npc.root.rotation.y = side > 0 ? Math.PI : 0;
      barn.add(npc.root);
    }
  }

  for (const [bx, bz] of [
    [-1.6, -13],
    [1.6, -12.5],
    [-2, 11],
    [2.2, 10.5],
  ] as [number, number][]) {
    const bale = new THREE.Mesh(new THREE.BoxGeometry(1.2, 0.7, 0.7), straw);
    bale.position.set(bx, 0.4, bz);
    bale.castShadow = true;
    barn.add(bale);
    pushBox(colliders, bx, 0.4, bz - 8, 0.65, 0.4, 0.4);
  }

  // Name plate — glossy pink board
  const sign = new THREE.Mesh(
    new THREE.PlaneGeometry(4.4, 0.85),
    new THREE.MeshStandardMaterial({ color: 0xff8ab8, roughness: 0.45, metalness: 0.12 }),
  );
  sign.position.set(0, 5.0, D / 2 + 0.25);
  barn.add(sign);
  const signTrim = new THREE.Mesh(
    new THREE.PlaneGeometry(4.7, 1.05),
    new THREE.MeshStandardMaterial({ color: 0xfff6fa, roughness: 0.5 }),
  );
  signTrim.position.set(0, 5.0, D / 2 + 0.22);
  barn.add(signTrim);
  sign.position.z = D / 2 + 0.28;

  return barn;
}

function buildStall(
  barn: THREE.Group,
  colliders: Collider[],
  cx: number,
  cz: number,
  side: number,
  w: number,
  d: number,
  wood: THREE.Material,
  woodDark: THREE.Material,
  straw: THREE.Material,
  off: { x: number; z: number },
) {
  const backX = cx + side * (d / 2);
  wall(barn, colliders, wood, backX, 1.45, cz, 0.12, 1.45, w / 2, off);
  wall(barn, colliders, wood, cx, 1.35, cz - w / 2, d / 2, 1.35, 0.1, off);
  wall(barn, colliders, wood, cx, 1.35, cz + w / 2, d / 2, 1.35, 0.1, off);
  const aisleX = cx - side * (d / 2);
  wall(barn, colliders, woodDark, aisleX, 0.75, cz, 0.1, 0.75, w / 2 - 0.2, off);
  const rail = new THREE.Mesh(new THREE.BoxGeometry(0.08, 0.08, w - 0.5), woodDark);
  rail.position.set(aisleX, 2.05, cz);
  barn.add(rail);
  for (let i = 0; i < 5; i++) {
    const bar = new THREE.Mesh(new THREE.CylinderGeometry(0.025, 0.025, 1.25, 6), woodDark);
    bar.position.set(aisleX, 1.45, cz - w / 2 + 0.45 + i * ((w - 0.9) / 4));
    barn.add(bar);
  }
  const bed = new THREE.Mesh(new THREE.BoxGeometry(d - 0.45, 0.08, w - 0.35), straw);
  bed.position.set(cx, 0.16, cz);
  barn.add(bed);
  const bucket = new THREE.Mesh(new THREE.CylinderGeometry(0.22, 0.18, 0.35, 10), mat(0x4a5560));
  bucket.position.set(cx + side * 1.0, 0.35, cz + 1.0);
  barn.add(bucket);
}

function addArena(group: THREE.Group, colliders: Collider[], cx: number, cz: number) {
  const sand = new THREE.Mesh(
    new THREE.CircleGeometry(16, 56),
    stdMat(0xc9b48a, { map: Textures.sand, roughness: 0.95, repeat: 10 }),
  );
  sand.rotation.x = -Math.PI / 2;
  sand.position.set(cx, 0.06, cz);
  sand.receiveShadow = true;
  group.add(sand);

  const path = new THREE.Mesh(
    new THREE.PlaneGeometry(5.5, 12),
    stdMat(C.path, { map: Textures.dirt, roughness: 0.92, repeat: 3 }),
  );
  path.rotation.x = -Math.PI / 2;
  path.position.set(cx, 0.055, cz - 14);
  path.receiveShadow = true;
  group.add(path);

  // Wide gate toward barn (−Z) so the doorway isn't blocked by arena rail AABBs
  addCircleFence(group, colliders, cx, cz, 16, 40, -Math.PI / 2, 0.55);

  // Dressage letters
  ["A", "B", "C", "E", "H", "K"].forEach((ch, i) => {
    const a = (i / 6) * Math.PI * 2;
    const m = new THREE.Mesh(
      new THREE.BoxGeometry(0.55, 0.75, 0.08),
      new THREE.MeshStandardMaterial({ color: 0xf5f0e6 }),
    );
    m.position.set(cx + Math.cos(a) * 17.2, 0.45, cz + Math.sin(a) * 17.2);
    m.lookAt(cx, 0.45, cz);
    group.add(m);
    void ch;
  });

  // Schooling jump
  const jump = new THREE.Group();
  for (const sx of [-2, 2]) {
    const post = new THREE.Mesh(new THREE.BoxGeometry(0.12, 1.5, 0.12), mat(C.woodDark));
    post.position.set(sx, 0.75, 0);
    post.castShadow = true;
    jump.add(post);
  }
  const rail = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.07, 4, 10), mat(C.flowerPink));
  rail.rotation.z = Math.PI / 2;
  rail.position.y = 0.65;
  jump.add(rail);
  const rail2 = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.06, 4, 10), mat(0xfff6fa));
  rail2.rotation.z = Math.PI / 2;
  rail2.position.y = 0.9;
  jump.add(rail2);
  jump.position.set(cx + 5, 0, cz + 4);
  group.add(jump);
  pushBox(colliders, cx + 5, 0.75, cz + 4, 2.1, 0.85, 0.25);
}

function addCircleFence(
  group: THREE.Group,
  colliders: Collider[],
  cx: number,
  cz: number,
  radius: number,
  posts: number,
  gateCenter: number,
  gateHalf: number,
) {
  // White painted arena rails — classic Ride & Rescue paddock look
  const railMat = mat(C.fence, 0.55);
  for (let i = 0; i < posts; i++) {
    const a0 = (i / posts) * Math.PI * 2;
    const a1 = ((i + 1) / posts) * Math.PI * 2;
    const amid = (a0 + a1) / 2;
    let dGate = amid - gateCenter;
    while (dGate > Math.PI) dGate -= Math.PI * 2;
    while (dGate < -Math.PI) dGate += Math.PI * 2;
    if (Math.abs(dGate) < gateHalf) continue;

    const x = cx + Math.cos(a0) * radius;
    const z = cz + Math.sin(a0) * radius;
    const post = new THREE.Mesh(new THREE.CylinderGeometry(0.09, 0.11, 1.35, 6), railMat);
    post.position.set(x, 0.67, z);
    post.castShadow = true;
    group.add(post);
    const x2 = cx + Math.cos(a1) * radius;
    const z2 = cz + Math.sin(a1) * radius;
    const dx = x2 - x;
    const dz = z2 - z;
    const len = Math.hypot(dx, dz);
    for (const y of [0.42, 0.92]) {
      const rail = new THREE.Mesh(new THREE.BoxGeometry(len, 0.08, 0.08), railMat);
      rail.position.set((x + x2) / 2, y, (z + z2) / 2);
      rail.rotation.y = -Math.atan2(dz, dx);
      group.add(rail);
    }
    pushBox(
      colliders,
      (x + x2) / 2,
      0.7,
      (z + z2) / 2,
      Math.max(0.2, Math.abs(dx) / 2 + 0.1),
      0.7,
      Math.max(0.2, Math.abs(dz) / 2 + 0.1),
    );
  }
}

function addRoundPen(group: THREE.Group, colliders: Collider[], cx: number, cz: number) {
  const sand = new THREE.Mesh(
    new THREE.CircleGeometry(8, 40),
    stdMat(0xc9b48a, { map: Textures.sand, roughness: 0.95, repeat: 5 }),
  );
  sand.rotation.x = -Math.PI / 2;
  sand.position.set(cx, 0.05, cz);
  sand.receiveShadow = true;
  group.add(sand);
  addCircleFence(group, colliders, cx, cz, 8, 24, Math.PI, 0.35);
  // Path from barn
  const path = new THREE.Mesh(
    new THREE.PlaneGeometry(3, 10),
    stdMat(C.path, { map: Textures.dirt, roughness: 0.92, repeat: 2 }),
  );
  path.rotation.x = -Math.PI / 2;
  path.position.set(cx - 6, 0.04, cz);
  path.rotation.z = 0.3;
  group.add(path);
}

function addFarmhouse(group: THREE.Group, colliders: Collider[], cx: number, cz: number) {
  const wood = stdMat(0xfff0f4, { roughness: 0.7 });
  const trim = mat(C.flowerPink, 0.55);
  const roof = mat(0xff7ab0, 0.58);

  // Main house
  const body = new THREE.Mesh(new THREE.BoxGeometry(12, 5.5, 9), wood);
  body.position.set(cx, 2.75, cz);
  body.castShadow = true;
  body.receiveShadow = true;
  group.add(body);
  pushBox(colliders, cx, 2.75, cz, 6.1, 2.8, 4.6);

  // Door opening on +X (toward barn) — cut as visual recess
  const door = new THREE.Mesh(new THREE.BoxGeometry(0.12, 2.4, 1.2), trim);
  door.position.set(cx + 6.05, 1.3, cz);
  group.add(door);

  // Porch
  const porch = new THREE.Mesh(new THREE.BoxGeometry(3.5, 0.25, 7), mat(C.wood, 0.9));
  porch.position.set(cx + 7.5, 0.2, cz);
  porch.receiveShadow = true;
  group.add(porch);
  for (const pz of [-2.8, 2.8]) {
    const col = new THREE.Mesh(new THREE.CylinderGeometry(0.12, 0.14, 2.6, 8), trim);
    col.position.set(cx + 8.5, 1.4, cz + pz);
    col.castShadow = true;
    group.add(col);
    pushBox(colliders, cx + 8.5, 1.4, cz + pz, 0.15, 1.3, 0.15);
  }
  const porchRoof = new THREE.Mesh(new THREE.BoxGeometry(4, 0.2, 8), roof);
  porchRoof.position.set(cx + 7.6, 2.85, cz);
  group.add(porchRoof);

  // Pitched roof
  const roofMesh = new THREE.Mesh(new THREE.ConeGeometry(9, 3.2, 4), roof);
  roofMesh.position.set(cx, 6.8, cz);
  roofMesh.rotation.y = Math.PI / 4;
  roofMesh.scale.set(1.1, 1, 0.85);
  roofMesh.castShadow = true;
  group.add(roofMesh);

  // Chimney
  const chim = new THREE.Mesh(new THREE.BoxGeometry(0.9, 2.2, 0.9), mat(0x8a6a5a));
  chim.position.set(cx - 3, 7.2, cz - 2);
  group.add(chim);

  // Windows
  const glass = new THREE.MeshStandardMaterial({
    color: 0x9ec8e8,
    roughness: 0.2,
    metalness: 0.3,
    transparent: true,
    opacity: 0.75,
  });
  for (const [wx, wz] of [
    [cx - 2, cz + 4.55],
    [cx + 2, cz + 4.55],
    [cx - 2, cz - 4.55],
    [cx + 2, cz - 4.55],
  ] as [number, number][]) {
    const w = new THREE.Mesh(new THREE.PlaneGeometry(1.4, 1.4), glass);
    w.position.set(wx, 3.2, wz);
    if (Math.abs(wz - cz) > 4) w.rotation.y = wz > cz ? 0 : Math.PI;
    group.add(w);
  }

  // Interior floor visible through door (simple room)
  const interior = new THREE.Mesh(
    new THREE.BoxGeometry(10, 0.1, 7),
    mat(0xc4a878, 0.9),
  );
  interior.position.set(cx, 0.2, cz);
  group.add(interior);
  const table = new THREE.Mesh(new THREE.CylinderGeometry(0.7, 0.75, 0.7, 12), trim);
  table.position.set(cx - 1, 0.55, cz);
  group.add(table);

  // Warm house light
  const lamp = new THREE.PointLight(0xffd0e0, 1.4, 18, 2);
  lamp.position.set(cx, 3.5, cz);
  group.add(lamp);

  // Lane
  const lane = new THREE.Mesh(
    new THREE.PlaneGeometry(4, 36),
    stdMat(C.path, { map: Textures.dirt, roughness: 0.92, repeat: 6 }),
  );
  lane.rotation.x = -Math.PI / 2;
  lane.position.set(cx + 18, 0.04, cz + 4);
  lane.rotation.z = -0.55;
  group.add(lane);

  // Garden fence scrap
  addFenceSegment(group, colliders, cx - 8, cz + 8, cx + 2, cz + 8);
}

function addMeadow(group: THREE.Group, colliders: Collider[], cx: number, cz: number) {
  // Grazing paddock — open gate on west side toward the trail
  const hw = 14;
  const hd = 12;
  addFenceSegment(group, colliders, cx - hw, cz - hd, cx + hw, cz - hd);
  addFenceSegment(group, colliders, cx - hw, cz + hd, cx + hw, cz + hd);
  addFenceSegment(group, colliders, cx + hw, cz - hd, cx + hw, cz + hd);
  // West side with gate gap in the middle
  addFenceSegment(group, colliders, cx - hw, cz - hd, cx - hw, cz - 2.5);
  addFenceSegment(group, colliders, cx - hw, cz + 2.5, cx - hw, cz + hd);
  const path = new THREE.Mesh(
    new THREE.PlaneGeometry(4, 16),
    stdMat(C.path, { map: Textures.dirt, roughness: 0.92, repeat: 3 }),
  );
  path.rotation.x = -Math.PI / 2;
  path.position.set(cx - hw - 4, 0.045, cz);
  group.add(path);

  // Grazing NPC horses (free in paddock)
  const grazers: { p: HorsePalette; b: BreedKind; ox: number; oz: number }[] = [
    { p: PALETTES.bay!, b: "quarter", ox: -4, oz: 2 },
    { p: PALETTES.palomino!, b: "morgan", ox: 5, oz: -3 },
    { p: PALETTES.black!, b: "thoroughbred", ox: 2, oz: 5 },
  ];
  for (const g of grazers) {
    const h = createHorseMesh({
      palette: g.p,
      breed: g.b,
      withRider: false,
      withEnglishTack: false,
      scale: 0.95,
    });
    h.root.position.set(cx + g.ox, 0, cz + g.oz);
    h.root.rotation.y = Math.random() * Math.PI * 2;
    // Grazing head down
    h.neck.rotation.z = 0.55;
    group.add(h.root);
  }
}

function addCreek(group: THREE.Group, colliders: Collider[], cx: number, cz: number) {
  const waterMat = new THREE.MeshStandardMaterial({
    color: C.water,
    roughness: 0.12,
    metalness: 0.4,
    transparent: true,
    opacity: 0.82,
  });
  const water = new THREE.Mesh(new THREE.PlaneGeometry(28, 8), waterMat);
  water.rotation.x = -Math.PI / 2;
  water.position.set(cx, 0.02, cz);
  water.rotation.z = 0.4;
  group.add(water);

  // Banks
  const bankMat = stdMat(C.dirt, { map: Textures.dirt, roughness: 0.95, repeat: 4 });
  for (const side of [-1, 1]) {
    const bank = new THREE.Mesh(new THREE.PlaneGeometry(30, 3), bankMat);
    bank.rotation.x = -Math.PI / 2;
    bank.position.set(cx, 0.04, cz + side * 4.5);
    bank.rotation.z = 0.4;
    group.add(bank);
  }

  // Crossing stones (low colliders)
  for (let i = 0; i < 5; i++) {
    const stone = new THREE.Mesh(
      new THREE.DodecahedronGeometry(0.55 + Math.random() * 0.25, 0),
      mat(C.rock, 0.95),
    );
    stone.position.set(cx - 4 + i * 2.2, 0.15, cz + (i % 2) * 0.4);
    stone.castShadow = true;
    group.add(stone);
    pushBox(colliders, stone.position.x, 0.2, stone.position.z, 0.45, 0.25, 0.45);
  }

  // Willows
  for (const [tx, tz] of [
    [cx - 8, cz + 6],
    [cx + 6, cz - 5],
    [cx - 2, cz + 8],
  ] as [number, number][]) {
    const willow = makeTree(false);
    willow.scale.setScalar(1.4);
    willow.position.set(tx, 0, tz);
    group.add(willow);
    pushBox(colliders, tx, 1, tz, 0.4, 1.2, 0.4);
  }
}

function addOrchard(group: THREE.Group, colliders: Collider[], cx: number, cz: number) {
  for (let row = 0; row < 4; row++) {
    for (let col = 0; col < 5; col++) {
      const x = cx - 8 + col * 4;
      const z = cz - 6 + row * 4;
      const tree = makeTree(false);
      tree.scale.setScalar(0.7 + (col % 3) * 0.1);
      tree.position.set(x, 0, z);
      group.add(tree);
      pushBox(colliders, x, 1, z, 0.3, 1.1, 0.3);
      // Apples
      if ((row + col) % 2 === 0) {
        const apple = new THREE.Mesh(
          new THREE.SphereGeometry(0.08, 6, 6),
          mat(0xc0453a, 0.5),
        );
        apple.position.set(x + 0.4, 1.8, z);
        group.add(apple);
      }
    }
  }
  const path = new THREE.Mesh(
    new THREE.PlaneGeometry(3.5, 22),
    stdMat(C.path, { map: Textures.dirt, roughness: 0.92, repeat: 4 }),
  );
  path.rotation.x = -Math.PI / 2;
  path.position.set(cx - 12, 0.04, cz);
  group.add(path);
}

function addXcField(group: THREE.Group, colliders: Collider[], cx: number, cz: number) {
  // Log jump
  const log = new THREE.Mesh(
    new THREE.CylinderGeometry(0.45, 0.5, 4.5, 10),
    stdMat(C.woodDark, { map: Textures.wood, roughness: 0.95 }),
  );
  log.rotation.z = Math.PI / 2;
  log.position.set(cx - 4, 0.4, cz);
  log.castShadow = true;
  group.add(log);
  pushBox(colliders, cx - 4, 0.45, cz, 2.3, 0.5, 0.4);

  // Coop
  const coop = new THREE.Group();
  const face = new THREE.Mesh(new THREE.BoxGeometry(3.2, 1.1, 0.25), mat(C.wood));
  face.position.y = 0.55;
  coop.add(face);
  const top = new THREE.Mesh(new THREE.BoxGeometry(3.4, 0.15, 1.2), mat(C.woodDark));
  top.position.set(0, 1.15, 0.3);
  top.rotation.x = -0.35;
  coop.add(top);
  coop.position.set(cx + 6, 0, cz + 6);
  group.add(coop);
  pushBox(colliders, cx + 6, 0.6, cz + 6, 1.7, 0.65, 0.5);

  // Brush jump
  const brush = new THREE.Mesh(new THREE.BoxGeometry(3.5, 0.9, 0.6), mat(C.leafDark));
  brush.position.set(cx + 2, 0.45, cz - 8);
  group.add(brush);
  pushBox(colliders, cx + 2, 0.45, cz - 8, 1.8, 0.5, 0.35);

  // Flags
  for (const side of [-1, 1]) {
    const pole = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.04, 2.2, 6), mat(0xeeeeee));
    pole.position.set(cx - 4 + side * 2.6, 1.1, cz);
    group.add(pole);
    const flag = new THREE.Mesh(
      new THREE.PlaneGeometry(0.5, 0.35),
      mat(side < 0 ? C.flowerPink : 0xffffff),
    );
    flag.position.set(cx - 4 + side * 2.6 + side * 0.25, 1.9, cz);
    group.add(flag);
  }
}

function addTrailNetwork(group: THREE.Group) {
  const dirt = stdMat(C.path, { map: Textures.dirt, roughness: 0.92, repeat: 5 });
  const trails: { x: number; z: number; w: number; d: number; rot: number }[] = [
    { x: 10, z: 8, w: 3.5, d: 28, rot: 0.4 },
    { x: 22, z: -15, w: 3.2, d: 24, rot: -0.9 },
    { x: -15, z: 15, w: 3.2, d: 30, rot: 1.1 },
    { x: 15, z: 32, w: 3.2, d: 26, rot: -0.3 },
    { x: -20, z: -5, w: 3.5, d: 22, rot: 0.2 },
  ];
  for (const t of trails) {
    const path = new THREE.Mesh(new THREE.PlaneGeometry(t.w, t.d), dirt);
    path.rotation.x = -Math.PI / 2;
    path.position.set(t.x, 0.042, t.z);
    path.rotation.z = t.rot;
    path.receiveShadow = true;
    group.add(path);
  }
}

function addWaymarkers(group: THREE.Group, colliders: Collider[]) {
  const spots: [number, number, string][] = [
    // Keep clear of the barn→arena doorway centerline (x≈0, z≈7–12)
    [4.5, 9, "Arena →"],
    [-20, -12, "← House"],
    [20, 0, "Round pen →"],
    [30, 20, "Meadow →"],
    [-20, 25, "← Creek"],
    [20, -25, "Orchard →"],
    [25, 35, "XC →"],
  ];
  for (const [x, z, label] of spots) {
    const post = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.1, 1.6, 6), mat(C.woodDark));
    post.position.set(x, 0.8, z);
    post.castShadow = true;
    group.add(post);
    const board = new THREE.Mesh(
      new THREE.BoxGeometry(1.4, 0.45, 0.08),
      new THREE.MeshStandardMaterial({ color: 0xffb0d0, roughness: 0.5, metalness: 0.08 }),
    );
    board.position.set(x, 1.5, z);
    group.add(board);
    pushBox(colliders, x, 0.9, z, 0.35, 0.9, 0.25);
    void label;
  }
}

function addFenceSegment(
  group: THREE.Group,
  colliders: Collider[],
  x1: number,
  z1: number,
  x2: number,
  z2: number,
) {
  const railMat = mat(C.fence, 0.55);
  const dx = x2 - x1;
  const dz = z2 - z1;
  const len = Math.hypot(dx, dz);
  const n = Math.max(2, Math.floor(len / 3.5));
  for (let i = 0; i <= n; i++) {
    const t = i / n;
    const x = x1 + dx * t;
    const z = z1 + dz * t;
    const post = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.1, 1.25, 6), railMat);
    post.position.set(x, 0.62, z);
    post.castShadow = true;
    group.add(post);
    if (i < n) {
      const x2b = x1 + dx * ((i + 1) / n);
      const z2b = z1 + dz * ((i + 1) / n);
      for (const y of [0.4, 0.9]) {
        const rail = new THREE.Mesh(
          new THREE.BoxGeometry(Math.hypot(x2b - x, z2b - z), 0.07, 0.07),
          railMat,
        );
        rail.position.set((x + x2b) / 2, y, (z + z2b) / 2);
        rail.rotation.y = -Math.atan2(z2b - z, x2b - x);
        group.add(rail);
      }
    }
  }
  pushBox(
    colliders,
    (x1 + x2) / 2,
    0.65,
    (z1 + z2) / 2,
    Math.max(Math.abs(dx) / 2, 0.15),
    0.65,
    Math.max(Math.abs(dz) / 2, 0.15),
  );
}

function addPropertyFence(group: THREE.Group, colliders: Collider[]) {
  // Soft outer boundary — leave gaps at corners for feel of open ranch
  addFenceSegment(group, colliders, -55, -55, 55, -55);
  addFenceSegment(group, colliders, -55, 55, 55, 55);
  addFenceSegment(group, colliders, -55, -55, -55, 55);
  addFenceSegment(group, colliders, 55, -55, 55, 55);
}
