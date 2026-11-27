/**
 * Horse Tales v4 proof frames — dense organic meshes, blade-card meadow,
 * matte coat, soft sky+clouds. Ban: sphere bushes, cuboid grass, plastic specular.
 */
import * as THREE from "three";
import { makeAvatar } from "./game/avatar.ts";
import { HorseModel } from "./game/horseModel.ts";
import { ROUGH, Textures, cloneTex, stdMat, satinMat } from "./game/materials.ts";
import { defaultLook } from "./game/systems/appearance.ts";

const q = new URLSearchParams(location.search);
const view = q.get("view") ?? "pasture";
const canvas = document.getElementById("c") as HTMLCanvasElement;

const renderer = new THREE.WebGLRenderer({ canvas, antialias: true, powerPreference: "high-performance" });
renderer.setPixelRatio(Math.min(2, devicePixelRatio));
renderer.setSize(innerWidth, innerHeight);
renderer.shadowMap.enabled = true;
renderer.shadowMap.type = THREE.PCFSoftShadowMap;
renderer.toneMapping = THREE.ACESFilmicToneMapping;
renderer.toneMappingExposure = 0.95;
renderer.outputColorSpace = THREE.SRGBColorSpace;

const scene = new THREE.Scene();

// Soft sky gradient + sun glow (never flat blue void / blown white)
{
  const skyMat = new THREE.ShaderMaterial({
    side: THREE.BackSide,
    depthWrite: false,
    fog: false,
    uniforms: {
      top: { value: new THREE.Color(0x4a9ad0) },
      horizon: { value: new THREE.Color(0xe8f0f6) },
      sunDir: { value: new THREE.Vector3(0.45, 0.75, 0.35).normalize() },
      sunColor: { value: new THREE.Color(0xfff2d8) },
    },
    vertexShader: `varying vec3 vDir; void main(){ vDir=normalize(position); gl_Position=projectionMatrix*modelViewMatrix*vec4(position,1.0); }`,
    fragmentShader: `
      uniform vec3 top, horizon, sunDir, sunColor; varying vec3 vDir;
      void main(){
        float h = clamp(vDir.y, -0.15, 1.0);
        vec3 col = mix(horizon, top, pow(smoothstep(-0.02, 0.55, h), 0.75));
        float sd = max(dot(normalize(vDir), normalize(sunDir)), 0.0);
        col += sunColor * (pow(sd, 80.0)*0.35 + pow(sd, 12.0)*0.18 + pow(sd, 3.0)*0.08);
        col = mix(col, horizon, (1.0 - smoothstep(0.0, 0.25, h)) * 0.2);
        // soft cloud bands
        float cloud = smoothstep(0.42, 0.62, h) * smoothstep(0.88, 0.70, h);
        cloud *= 0.45 + 0.55 * sin(vDir.x * 5.0 + vDir.z * 3.2);
        col = mix(col, vec3(0.96, 0.97, 0.98), cloud * 0.5);
        gl_FragColor = vec4(col, 1.0);
      }`,
  });
  scene.add(new THREE.Mesh(new THREE.SphereGeometry(200, 64, 32), skyMat));
}
scene.fog = new THREE.Fog(0xd5e6f2, 40, 105);

const cam = new THREE.PerspectiveCamera(40, innerWidth / innerHeight, 0.05, 240);

// Horse Tales: warm key + cool fill + soft rim
scene.add(new THREE.HemisphereLight(0xfff0e0, 0x8a9a58, 0.55));
scene.add(new THREE.AmbientLight(0xfff6ea, 0.28));
const key = new THREE.DirectionalLight(0xffe6c0, 1.65);
key.position.set(14, 20, 10);
key.castShadow = true;
key.shadow.mapSize.set(2048, 2048);
key.shadow.bias = -0.0003;
key.shadow.normalBias = 0.04;
key.shadow.radius = 7;
key.shadow.camera.left = key.shadow.camera.bottom = -22;
key.shadow.camera.right = key.shadow.camera.top = 22;
scene.add(key);
const fill = new THREE.DirectionalLight(0xb0c8e8, 0.55);
fill.position.set(-12, 8, -6);
scene.add(fill);
const rim = new THREE.DirectionalLight(0xfff4e0, 0.4);
rim.position.set(-6, 7, 14);
scene.add(rim);

function mat(color: number, opts: { map?: THREE.Texture; rough?: number; metal?: number } = {}) {
  return stdMat(color, { map: opts.map, roughness: opts.rough ?? ROUGH.wood, metalness: opts.metal ?? 0 });
}

function seedRng(seed: number) {
  let a = seed >>> 0;
  return () => {
    a = (a + 0x6d2b79f5) >>> 0;
    let t = a;
    t = Math.imul(t ^ (t >>> 15), t | 1);
    t ^= t + Math.imul(t ^ (t >>> 7), t | 61);
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
}

// Soft cloud billboards — placed in outdoor sky frustum (right of barn)
{
  const cloudMat = new THREE.MeshBasicMaterial({
    color: 0xf4f7fa, transparent: true, opacity: 0.72, depthWrite: false, side: THREE.DoubleSide,
  });
  const placements: [number, number, number, number, number][] = [
    [10, 12, 2, 14, 4.5], [16, 14, -4, 12, 3.8], [20, 11, 6, 10, 3.2],
    [8, 15, 8, 11, 3.5], [22, 13, 0, 13, 4.0], [14, 16, 10, 9, 3.0],
  ];
  for (const [x, y, z, w, h] of placements) {
    const card = new THREE.Mesh(new THREE.PlaneGeometry(w, h), cloudMat);
    card.position.set(x, y, z);
    card.lookAt(3, 8, 8);
    scene.add(card);
    // Soft layered under-puff
    const under = card.clone();
    under.position.y -= 0.8;
    under.position.x += 1.2;
    under.scale.set(0.85, 0.7, 1);
    scene.add(under);
  }
}

// Ground
{
  const g = new THREE.Mesh(
    new THREE.CircleGeometry(60, 96),
    mat(0x6a8e42, { map: cloneTex(Textures.grass, 18, 18), rough: 0.94 }),
  );
  g.rotation.x = -Math.PI / 2;
  g.receiveShadow = true;
  scene.add(g);
}

// Distant hills (terrain scale — flattened)
for (const [x, z, s, c] of [
  [-42, 34, 18, 0x4a6a3a], [48, 38, 20, 0x557844], [-50, -26, 16, 0x3f6034], [56, -24, 19, 0x4e7240],
] as [number, number, number, number][]) {
  const h = new THREE.Mesh(
    new THREE.SphereGeometry(s, 32, 20),
    mat(c, { map: cloneTex(Textures.grass, 5, 2), rough: 0.96 }),
  );
  h.scale.set(2.2, 0.2, 1.6);
  h.position.set(x, -s * 0.1, z);
  scene.add(h);
}

/** Soft tapered blade card — tip points to zero width. NEVER BoxGeometry. */
function makeBladeGeo(w: number, h: number) {
  const geo = new THREE.PlaneGeometry(w, h, 1, 8);
  const pos = geo.attributes.position!;
  for (let i = 0; i < pos.count; i++) {
    const y = pos.getY(i);
    const t = (y + h / 2) / h; // 0 base → 1 tip
    const taper = Math.pow(1 - t, 1.35);
    pos.setX(i, pos.getX(i) * taper);
    pos.setZ(i, Math.sin(t * Math.PI) * w * 0.08);
  }
  geo.translate(0, h / 2, 0);
  geo.computeVertexNormals();
  return geo;
}

function addGrassClump(x: number, z: number, scale = 1, seed = 1) {
  const rnd = seedRng(seed + ((x * 97) | 0) + ((z * 31) | 0));
  const g = new THREE.Group();
  const mats = [
    mat(0x5a8a36, { rough: 0.94 }),
    mat(0x6f9a44, { rough: 0.92 }),
    mat(0x4a7630, { rough: 0.95 }),
    mat(0x8aaa50, { rough: 0.9 }),
    mat(0xa8b060, { rough: 0.9 }),
  ];
  const n = 36 + Math.floor(rnd() * 14);
  for (let i = 0; i < n; i++) {
    const h = (0.16 + rnd() * 0.38) * scale;
    const w = (0.05 + rnd() * 0.07) * scale; // thin blades, not fat rectangles
    const blade = new THREE.Mesh(makeBladeGeo(w, h), mats[i % 5]!);
    blade.position.set((rnd() - 0.5) * 0.6 * scale, 0, (rnd() - 0.5) * 0.6 * scale);
    blade.rotation.y = rnd() * Math.PI;
    blade.rotation.z = (rnd() - 0.5) * 0.35;
    blade.rotation.x = (rnd() - 0.5) * 0.15;
    g.add(blade);
  }
  g.position.set(x, 0, z);
  scene.add(g);
}

/** Leaf-card shrub — ban sphere bushes */
function addShrub(x: number, z: number, scale = 1, seed = 2) {
  const rnd = seedRng(seed + ((x * 41) | 0));
  const g = new THREE.Group();
  const wood = mat(0x5a4030, { map: cloneTex(Textures.wood, 1, 1), rough: 0.85 });
  const leaves = [
    mat(0x4a7a34, { rough: 0.88 }),
    mat(0x5f8e40, { rough: 0.86 }),
    mat(0x3a652c, { rough: 0.9 }),
  ];
  for (let s = 0; s < 8; s++) {
    const stem = new THREE.Mesh(new THREE.CylinderGeometry(0.012 * scale, 0.025 * scale, 0.45 * scale, 6), wood);
    stem.position.set((rnd() - 0.5) * 0.3 * scale, 0.22 * scale, (rnd() - 0.5) * 0.3 * scale);
    stem.rotation.z = (rnd() - 0.5) * 0.55;
    stem.rotation.x = (rnd() - 0.5) * 0.4;
    stem.castShadow = true;
    g.add(stem);
  }
  for (let i = 0; i < 56; i++) {
    const leaf = new THREE.Mesh(
      new THREE.PlaneGeometry((0.14 + rnd() * 0.14) * scale, (0.1 + rnd() * 0.1) * scale),
      leaves[i % 3]!,
    );
    const a = rnd() * Math.PI * 2;
    const r = rnd() * 0.5 * scale;
    leaf.position.set(Math.cos(a) * r, 0.2 * scale + rnd() * 0.45 * scale, Math.sin(a) * r);
    leaf.rotation.set(rnd() * 0.8, a + rnd(), rnd() * 0.7);
    leaf.castShadow = true;
    g.add(leaf);
  }
  g.position.set(x, 0, z);
  scene.add(g);
}

/** Tree: bent trunk + leaf cards / pine card tiers — no sphere canopy */
function addTree(x: number, z: number, scale = 1, pine = false, seed = 3) {
  const rnd = seedRng(seed + ((x * 17) | 0));
  const g = new THREE.Group();
  const trunkGeo = new THREE.CylinderGeometry(0.12 * scale, 0.22 * scale, 2.6 * scale, 12, 6);
  trunkGeo.translate(0, 1.3 * scale, 0);
  const tp = trunkGeo.attributes.position!;
  for (let i = 0; i < tp.count; i++) {
    const t = tp.getY(i) / (2.6 * scale);
    tp.setX(i, tp.getX(i) + Math.sin(t * 2.2) * 0.06 * scale);
  }
  trunkGeo.computeVertexNormals();
  const trunk = new THREE.Mesh(trunkGeo, mat(0x6e5038, { map: cloneTex(Textures.wood, 1, 3), rough: 0.82 }));
  trunk.castShadow = true;
  g.add(trunk);

  if (pine) {
    const needle = mat(0x2f5a32, { rough: 0.9 });
    for (let tier = 0; tier < 5; tier++) {
      const y = (1.65 + tier * 0.72) * scale;
      const rad = (1.4 - tier * 0.22) * scale;
      for (let i = 0; i < 32; i++) {
        const a = (i / 32) * Math.PI * 2 + tier * 0.25;
        const card = new THREE.Mesh(new THREE.PlaneGeometry(0.38 * scale, 0.55 * scale), needle);
        card.position.set(Math.cos(a) * rad * 0.5, y, Math.sin(a) * rad * 0.5);
        card.lookAt(0, y - 0.3, 0);
        card.castShadow = true;
        g.add(card);
      }
    }
  } else {
    const leafMats = [mat(0x4a7a36, { rough: 0.88 }), mat(0x5f8e42, { rough: 0.86 }), mat(0x3a652c, { rough: 0.9 })];
    for (let b = 0; b < 10; b++) {
      const a = (b / 10) * Math.PI * 2;
      const branch = new THREE.Mesh(
        new THREE.CylinderGeometry(0.025 * scale, 0.05 * scale, 1.15 * scale, 6),
        mat(0x5a4030, { rough: 0.85 }),
      );
      branch.position.set(Math.cos(a) * 0.4 * scale, (2.15 + (b % 3) * 0.22) * scale, Math.sin(a) * 0.4 * scale);
      branch.rotation.z = Math.PI / 2 - 0.4;
      branch.rotation.y = a;
      branch.castShadow = true;
      g.add(branch);
    }
    for (let i = 0; i < 140; i++) {
      const a = rnd() * Math.PI * 2;
      const elev = 0.25 + rnd() * 0.9;
      const r = (0.3 + rnd() * 1.25) * scale;
      const leaf = new THREE.Mesh(
        new THREE.PlaneGeometry((0.26 + rnd() * 0.2) * scale, (0.18 + rnd() * 0.14) * scale),
        leafMats[i % 3]!,
      );
      leaf.position.set(
        Math.cos(a) * Math.sin(elev) * r,
        (2.3 + Math.cos(elev) * r * 0.9) * scale,
        Math.sin(a) * Math.sin(elev) * r,
      );
      leaf.rotation.set(rnd() * 0.9, a + rnd(), rnd() * 0.8);
      leaf.castShadow = true;
      g.add(leaf);
    }
  }
  g.position.set(x, 0, z);
  scene.add(g);
}

function addFence(x0: number, z0: number, x1: number, z1: number) {
  const dx = x1 - x0, dz = z1 - z0;
  const len = Math.hypot(dx, dz);
  const n = Math.max(2, Math.ceil(len / 1.55));
  const wood = mat(0x8a6a48, { map: cloneTex(Textures.wood, 1, 1), rough: 0.75 });
  const rail = mat(0xf0ebe2, { rough: 0.7 });
  for (let i = 0; i <= n; i++) {
    const t = i / n;
    const post = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.085, 1.25, 8), wood);
    post.position.set(x0 + dx * t, 0.62, z0 + dz * t);
    post.castShadow = true;
    scene.add(post);
  }
  for (const y of [0.42, 0.88]) {
    const bar = new THREE.Mesh(new THREE.BoxGeometry(len, 0.07, 0.07), rail);
    bar.position.set((x0 + x1) / 2, y, (z0 + z1) / 2);
    bar.rotation.y = Math.atan2(dx, dz);
    bar.castShadow = true;
    scene.add(bar);
  }
}

{
  const R = 9, N = 20;
  for (let i = 0; i < N; i++) {
    const a0 = (i / N) * Math.PI * 2, a1 = ((i + 1) / N) * Math.PI * 2;
    addFence(Math.cos(a0) * R, Math.sin(a0) * R, Math.cos(a1) * R, Math.sin(a1) * R);
  }
}

for (let i = 0; i < 130; i++) {
  const a = (i * 1.618) % (Math.PI * 2);
  const r = 2.0 + ((i * 47) % 190) / 10;
  addGrassClump(Math.cos(a) * r, Math.sin(a) * r, 0.85 + (i % 5) * 0.08, i + 21);
}
for (let i = 0; i < 24; i++) {
  const a = (i * 2.4) % (Math.PI * 2);
  const r = 5.5 + ((i * 43) % 160) / 10;
  addShrub(Math.cos(a) * r, Math.sin(a) * r, 0.8 + (i % 4) * 0.12, i + 70);
}
addTree(-14, 10, 1.25, true, 1);
addTree(16, 8, 1.35, false, 2);
addTree(-12, -11, 1.15, false, 3);
addTree(18, -9, 1.4, true, 4);
addTree(-20, 2, 1.2, false, 5);
addTree(12, 14, 1.1, true, 6);
addTree(8, -14, 1.25, false, 7);

// House
{
  const house = new THREE.Group();
  const body = new THREE.Mesh(
    new THREE.BoxGeometry(5.5, 3.2, 6.2),
    mat(0xefe6d4, { map: cloneTex(Textures.wood, 2, 2), rough: 0.72 }),
  );
  body.position.y = 1.6;
  body.castShadow = true;
  house.add(body);
  const roofMat = mat(0xa05a38, { rough: 0.65 });
  const rl = new THREE.Mesh(new THREE.BoxGeometry(3.6, 0.25, 7), roofMat);
  rl.position.set(-1.4, 3.55, 0);
  rl.rotation.z = 0.38;
  house.add(rl);
  const rr = rl.clone();
  rr.position.x = 1.4;
  rr.rotation.z = -0.38;
  house.add(rr);
  const porch = new THREE.Mesh(new THREE.BoxGeometry(3.8, 0.12, 1.8), mat(0xb08458, { map: cloneTex(Textures.wood, 2, 1), rough: 0.75 }));
  porch.position.set(0, 0.08, 3.6);
  house.add(porch);
  for (const x of [-1.4, 1.4]) {
    const col = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.09, 2.2, 8), mat(0xefe6d4, { rough: 0.7 }));
    col.position.set(x, 1.2, 4.3);
    house.add(col);
  }
  const door = new THREE.Mesh(new THREE.BoxGeometry(0.9, 1.8, 0.08), mat(0x6e5038, { map: cloneTex(Textures.wood, 1, 2), rough: 0.7 }));
  door.position.set(0, 0.95, 3.12);
  house.add(door);
  for (const [x, y] of [[-1.6, 2.1], [1.6, 2.1], [-1.6, 1.2], [1.6, 1.2]] as [number, number][]) {
    const win = new THREE.Mesh(new THREE.BoxGeometry(0.7, 0.7, 0.06), satinMat(0x88b8d8, { roughness: 0.25, metalness: 0.12 }));
    win.position.set(x, y, 3.12);
    house.add(win);
  }
  house.position.set(14, 0, -12);
  scene.add(house);
}

function buildBarn() {
  const barn = new THREE.Group();
  const siding = mat(0x8b3a2e, { map: cloneTex(Textures.wood, 3, 2), rough: 0.72 });
  const wood = mat(0x7f6040, { map: cloneTex(Textures.wood, 1, 1), rough: 0.74 });
  const straw = mat(0xc4a050, { rough: 0.95 });
  const floor = mat(0x9a7a55, { map: cloneTex(Textures.dirt, 4, 4), rough: 0.9 });

  const floorM = new THREE.Mesh(new THREE.BoxGeometry(11, 0.12, 16), floor);
  floorM.position.y = 0.06;
  floorM.receiveShadow = true;
  barn.add(floorM);

  const back = new THREE.Mesh(new THREE.BoxGeometry(11, 5.5, 0.35), siding);
  back.position.set(0, 2.75, -8);
  back.castShadow = true;
  barn.add(back);
  for (const x of [-5.5, 5.5]) {
    const w = new THREE.Mesh(new THREE.BoxGeometry(0.35, 5.5, 16), siding);
    w.position.set(x, 2.75, 0);
    w.castShadow = true;
    barn.add(w);
  }
  const shingle = mat(0x6e5038, { map: cloneTex(Textures.wood, 2, 1), rough: 0.78 });
  const roofL = new THREE.Mesh(new THREE.BoxGeometry(6.5, 0.3, 17), shingle);
  roofL.position.set(-2.7, 5.7, 0);
  roofL.rotation.z = 0.36;
  barn.add(roofL);
  const roofR = roofL.clone();
  roofR.position.x = 2.7;
  roofR.rotation.z = -0.36;
  barn.add(roofR);

  for (let i = 0; i < 6; i++) {
    const beam = new THREE.Mesh(new THREE.BoxGeometry(10.5, 0.18, 0.22), wood);
    beam.position.set(0, 5.0, -6 + i * 2.2);
    barn.add(beam);
  }

  for (let i = 0; i < 5; i++) {
    const z = i * 2.6 - 5.2;
    const part = new THREE.Mesh(new THREE.BoxGeometry(3.6, 1.55, 0.12), wood);
    part.position.set(-3.2, 0.85, z);
    barn.add(part);
    for (let b = 0; b < 6; b++) {
      const bar = new THREE.Mesh(new THREE.CylinderGeometry(0.028, 0.028, 1.95, 8), mat(0xd8d0c4, { rough: 0.5, metal: 0.15 }));
      bar.rotation.z = Math.PI / 2;
      bar.position.set(-1.35, 0.48 + b * 0.17, z);
      barn.add(bar);
    }
    const rail = new THREE.Mesh(new THREE.BoxGeometry(0.14, 1.25, 2.25), wood);
    rail.position.set(-1.35, 0.72, z);
    barn.add(rail);
    const bed = new THREE.Mesh(new THREE.BoxGeometry(3.2, 0.1, 2.2), straw);
    bed.position.set(-3.3, 0.14, z);
    barn.add(bed);
    // Straw flakes as planes — never cuboid grass
    for (let f = 0; f < 12; f++) {
      const flake = new THREE.Mesh(new THREE.PlaneGeometry(0.22 + (f % 3) * 0.08, 0.4 + (f % 2) * 0.1), straw);
      flake.rotation.x = -Math.PI / 2 + (f % 4) * 0.1;
      flake.rotation.z = f * 0.5;
      flake.position.set(-3.5 + (f % 4) * 0.35, 0.2 + (f % 3) * 0.03, z - 0.5 + Math.floor(f / 4) * 0.35);
      barn.add(flake);
    }
    const hay = new THREE.Mesh(new THREE.BoxGeometry(0.85, 0.5, 0.65), straw);
    hay.position.set(-4.15, 0.38, z - 0.35);
    barn.add(hay);
    const trough = new THREE.Mesh(new THREE.BoxGeometry(0.7, 0.35, 0.45), wood);
    trough.position.set(-4.1, 0.28, z + 0.7);
    barn.add(trough);
    const water = new THREE.Mesh(new THREE.BoxGeometry(0.55, 0.06, 0.32), satinMat(0x3a7aab, { roughness: 0.2, metalness: 0.25 }));
    water.position.set(-4.1, 0.42, z + 0.7);
    barn.add(water);
  }

  const loft = new THREE.Mesh(new THREE.BoxGeometry(10.5, 0.18, 7), wood);
  loft.position.set(0, 3.7, -3.5);
  barn.add(loft);
  for (let i = 0; i < 10; i++) {
    const bale = new THREE.Mesh(new THREE.BoxGeometry(0.95, 0.55, 0.55), straw);
    bale.position.set((i % 5) * 1.15 - 2.3, 4.15, -2.8 - Math.floor(i / 5) * 1.15);
    barn.add(bale);
  }
  for (let i = 0; i < 4; i++) {
    const saddle = new THREE.Mesh(new THREE.TorusGeometry(0.24, 0.07, 10, 20), mat(0x5a3820, { rough: 0.55 }));
    saddle.position.set(4.85, 1.55 + (i % 2) * 0.95, -3 + i * 1.6);
    saddle.rotation.y = Math.PI / 2;
    barn.add(saddle);
  }

  for (const z of [-4.5, 0, 4.5]) {
    const bulb = new THREE.PointLight(0xffd9a0, 20, 13, 2);
    bulb.position.set(0, 4.1, z);
    barn.add(bulb);
  }

  for (const x of [-5.2, 5.2]) {
    const post = new THREE.Mesh(new THREE.BoxGeometry(0.35, 5.0, 0.35), mat(0xefe6d4, { rough: 0.65 }));
    post.position.set(x, 2.5, 8);
    barn.add(post);
  }
  const lintel = new THREE.Mesh(new THREE.BoxGeometry(11, 0.35, 0.4), mat(0xefe6d4, { rough: 0.65 }));
  lintel.position.set(0, 5.0, 8);
  barn.add(lintel);

  barn.position.set(-10, 0, -6);
  scene.add(barn);
}
buildBarn();

{
  const path = new THREE.Mesh(
    new THREE.BoxGeometry(2.6, 0.05, 24),
    mat(0xb99569, { map: cloneTex(Textures.dirt, 2, 8), rough: 0.9 }),
  );
  path.position.set(2, 0.03, -4);
  path.receiveShadow = true;
  scene.add(path);
}

// Dense lofted Morgan + fashion avatar (ported game meshes)
const horse = new HorseModel("morgan_bay", "morgan", "english_brown");
horse.root.traverse((o) => {
  const mesh = o as THREE.Mesh;
  if (!mesh.isMesh) return;
  const mats = Array.isArray(mesh.material) ? mesh.material : [mesh.material];
  for (const m of mats) {
    const sm = m as THREE.MeshPhysicalMaterial;
    if (!sm.isMeshStandardMaterial) continue;
    // Force Horse Tales matte/satin — kill Physical clearcoat plastic
    sm.roughness = 0.82;
    sm.metalness = 0;
    sm.envMapIntensity = 0;
    sm.roughnessMap = null;
    if ("clearcoat" in sm) {
      sm.clearcoat = 0;
      sm.clearcoatRoughness = 1;
      sm.sheen = 0.15;
      sm.sheenRoughness = 0.85;
      sm.sheenColor?.set?.(0x6b3a22);
    }
    sm.needsUpdate = true;
  }
});
key.intensity = 1.25;
scene.add(horse.root);
const avatar = makeAvatar(defaultLook("female"));
avatar.setHelmet(true);
avatar.root.position.y = -avatar.hipY;
horse.seat.add(avatar.root);

{
  const sh = new THREE.Mesh(
    new THREE.CircleGeometry(1.2, 32),
    new THREE.MeshBasicMaterial({ color: 0x152018, transparent: true, opacity: 0.35, depthWrite: false }),
  );
  sh.rotation.x = -Math.PI / 2;
  sh.position.set(0.5, 0.012, 2.0);
  scene.add(sh);
}

function placeCam() {
  if (view === "barn") {
    horse.root.position.set(-10.5, 0, 1.2);
    horse.root.rotation.y = Math.PI;
    avatar.update(0, { mode: "ride", gait: "halt", gaitPhase: 0 });
    cam.position.set(-10.0, 2.3, 9.2);
    cam.lookAt(-11.2, 1.55, -2.5);
    cam.fov = 48;
    scene.fog = new THREE.Fog(0x6a5440, 9, 26);
  } else if (view === "ride") {
    horse.root.position.set(0.8, 0, 2.8);
    horse.root.rotation.y = 0.5;
    cam.position.set(3.4, 1.75, 5.6);
    cam.lookAt(0.4, 1.35, 2.2);
    cam.fov = 36;
  } else {
    horse.root.position.set(0.4, 0, 1.6);
    horse.root.rotation.y = 0.65;
    cam.position.set(3.4, 1.95, 5.0);
    cam.lookAt(0.2, 1.3, 1.4);
    cam.fov = 38;
  }
  cam.updateProjectionMatrix();
}
placeCam();

let last = performance.now();
renderer.setAnimationLoop(() => {
  const now = performance.now();
  const dt = Math.min(0.05, (now - last) / 1000);
  last = now;
  const gait = view === "ride" ? "canter" : "halt";
  horse.update(dt, {
    gait: gait as "halt" | "canter",
    lead: "left",
    speed: view === "ride" ? 4 : 0,
    turn: 0,
    jumpT: -1,
    swim: false,
    graze: false,
    move: "none",
  });
  avatar.update(dt, { mode: "ride", gait: gait as "halt" | "canter", gaitPhase: horse.gaitPhase });
  renderer.render(scene, cam);
});
(window as unknown as { __ready: boolean }).__ready = true;
addEventListener("resize", () => {
  cam.aspect = innerWidth / innerHeight;
  cam.updateProjectionMatrix();
  renderer.setSize(innerWidth, innerHeight);
});
