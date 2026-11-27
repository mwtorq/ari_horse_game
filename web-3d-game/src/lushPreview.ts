/**
 * Horse Tales–quality proof frames for iOS SceneKit parity.
 * Hard bans: sphere bushes, cylinder horse body, peg-doll rider, blown-white sky.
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
renderer.toneMappingExposure = 0.92;
renderer.outputColorSpace = THREE.SRGBColorSpace;

const scene = new THREE.Scene();

// Soft cyan→horizon sky (never blown white)
{
  const skyGeo = new THREE.SphereGeometry(180, 48, 24);
  const skyMat = new THREE.ShaderMaterial({
    side: THREE.BackSide,
    depthWrite: false,
    uniforms: {
      top: { value: new THREE.Color(0x2a6fb8) },
      mid: { value: new THREE.Color(0x6aa8dc) },
      bot: { value: new THREE.Color(0xc8dff0) },
    },
    vertexShader: `varying vec3 vP; void main(){ vP=normalize(position); gl_Position=projectionMatrix*modelViewMatrix*vec4(position,1.0); }`,
    fragmentShader: `uniform vec3 top,mid,bot; varying vec3 vP; void main(){
      float h=clamp(vP.y*0.5+0.5,0.0,1.0);
      vec3 c=mix(bot,mid,smoothstep(0.05,0.38,h));
      c=mix(c,top,smoothstep(0.38,0.95,h));
      float cloud=smoothstep(0.48,0.68,h)*smoothstep(0.90,0.72,h);
      cloud*=0.5+0.5*sin(vP.x*5.5+vP.z*3.5);
      c=mix(c,vec3(0.93,0.95,0.97),cloud*0.45);
      gl_FragColor=vec4(c,1.0);
    }`,
  });
  scene.add(new THREE.Mesh(skyGeo, skyMat));
}
scene.fog = new THREE.Fog(0xb9d4ea, 45, 110);

const cam = new THREE.PerspectiveCamera(42, innerWidth / innerHeight, 0.05, 220);

// Horse Tales: warm key + cool fill + soft rim
scene.add(new THREE.HemisphereLight(0xd4e8ff, 0x5a6e40, 0.48));
const key = new THREE.DirectionalLight(0xffe2b8, 1.75);
key.position.set(12, 18, 9);
key.castShadow = true;
key.shadow.mapSize.set(2048, 2048);
key.shadow.bias = -0.0003;
key.shadow.normalBias = 0.035;
key.shadow.radius = 6;
key.shadow.camera.left = key.shadow.camera.bottom = -20;
key.shadow.camera.right = key.shadow.camera.top = 20;
scene.add(key);
const fill = new THREE.DirectionalLight(0x9bb8d8, 0.62);
fill.position.set(-10, 7, -6);
scene.add(fill);
const rim = new THREE.DirectionalLight(0xfff0d8, 0.55);
rim.position.set(-5, 6, 12);
scene.add(rim);

function mat(color: number, opts: { map?: THREE.Texture; rough?: number; metal?: number } = {}) {
  return stdMat(color, {
    map: opts.map,
    roughness: opts.rough ?? ROUGH.wood,
    metalness: opts.metal ?? 0,
  });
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

// Ground with painterly grass
{
  const g = new THREE.Mesh(
    new THREE.CircleGeometry(55, 80),
    mat(0x6e9240, { map: cloneTex(Textures.grass, 16, 16), rough: 0.92 }),
  );
  g.rotation.x = -Math.PI / 2;
  g.receiveShadow = true;
  scene.add(g);
}

// Distant hills — very flat elongated (terrain, not bushes)
for (const [x, z, s, c] of [
  [-38, 30, 16, 0x4e6e3e], [44, 34, 18, 0x5a7a46], [-46, -22, 14, 0x456838], [52, -20, 17, 0x567844],
] as [number, number, number, number][]) {
  const h = new THREE.Mesh(new THREE.SphereGeometry(s, 28, 18), mat(c, { map: cloneTex(Textures.grass, 4, 2), rough: 0.95 }));
  h.scale.set(2.1, 0.22, 1.55);
  h.position.set(x, -s * 0.12, z);
  scene.add(h);
}

/** Layered meadow grass: crossed wide blades + low undergrowth wedges (not needle sprites) */
function addGrassClump(x: number, z: number, scale = 1, seed = 1) {
  const rnd = seedRng(seed + ((x * 100) | 0) + ((z * 17) | 0));
  const g = new THREE.Group();
  const mats = [
    mat(0x5f8a38, { rough: 0.9 }),
    mat(0x7aa448, { rough: 0.88 }),
    mat(0x4e7630, { rough: 0.92 }),
  ];
  const n = 18 + Math.floor(rnd() * 10);
  for (let i = 0; i < n; i++) {
    const h = (0.18 + rnd() * 0.42) * scale;
    const w = (0.1 + rnd() * 0.14) * scale; // wider blades — not needle sprites
    const blade = new THREE.Mesh(new THREE.PlaneGeometry(w, h), mats[i % 3]!);
    blade.position.set((rnd() - 0.5) * 0.5 * scale, h / 2, (rnd() - 0.5) * 0.5 * scale);
    blade.rotation.y = rnd() * Math.PI;
    blade.rotation.z = (rnd() - 0.5) * 0.28;
    blade.castShadow = true;
    g.add(blade);
    if (i % 3 === 0) {
      const cross = blade.clone();
      cross.rotation.y += Math.PI / 2;
      g.add(cross);
    }
  }
  // Low undergrowth — soft flattened discs of leaf cards, not green boxes/prisms
  for (let i = 0; i < 8; i++) {
    const leaf = new THREE.Mesh(
      new THREE.PlaneGeometry((0.14 + rnd() * 0.1) * scale, (0.1 + rnd() * 0.08) * scale),
      mats[i % 3]!,
    );
    leaf.position.set((rnd() - 0.5) * 0.3 * scale, 0.04 * scale, (rnd() - 0.5) * 0.3 * scale);
    leaf.rotation.x = -Math.PI / 2 + (rnd() - 0.5) * 0.4;
    leaf.rotation.z = rnd() * Math.PI;
    g.add(leaf);
  }
  g.position.set(x, 0, z);
  scene.add(g);
}

/** Shrub = woody stems + dense leaf cards. BAN sphere bushes. */
function addShrub(x: number, z: number, scale = 1, seed = 2) {
  const rnd = seedRng(seed + ((x * 40) | 0));
  const g = new THREE.Group();
  const wood = mat(0x5a4030, { map: cloneTex(Textures.wood, 1, 1), rough: 0.85 });
  const leafA = mat(0x4f7a38, { rough: 0.88 });
  const leafB = mat(0x6a9448, { rough: 0.86 });
  const leafC = mat(0x3d6530, { rough: 0.9 });
  for (let s = 0; s < 7; s++) {
    const stem = new THREE.Mesh(
      new THREE.CylinderGeometry(0.015 * scale, 0.028 * scale, 0.42 * scale, 6),
      wood,
    );
    stem.position.set((rnd() - 0.5) * 0.28 * scale, 0.2 * scale, (rnd() - 0.5) * 0.28 * scale);
    stem.rotation.z = (rnd() - 0.5) * 0.5;
    stem.rotation.x = (rnd() - 0.5) * 0.35;
    stem.castShadow = true;
    g.add(stem);
  }
  for (let i = 0; i < 48; i++) {
    const leaf = new THREE.Mesh(
      new THREE.PlaneGeometry((0.16 + rnd() * 0.14) * scale, (0.12 + rnd() * 0.1) * scale),
      i % 3 === 0 ? leafA : i % 3 === 1 ? leafB : leafC,
    );
    const a = rnd() * Math.PI * 2;
    const r = rnd() * 0.48 * scale;
    leaf.position.set(Math.cos(a) * r, 0.22 * scale + rnd() * 0.42 * scale, Math.sin(a) * r);
    leaf.rotation.set(rnd() * 0.7, a + rnd(), rnd() * 0.6);
    leaf.castShadow = true;
    g.add(leaf);
  }
  g.position.set(x, 0, z);
  scene.add(g);
}

/** Tree: trunk + branches + leaf-card canopy only (no sphere foliage). */
function addTree(x: number, z: number, scale = 1, pine = false, seed = 3) {
  const rnd = seedRng(seed + ((x * 13) | 0) + ((z * 7) | 0));
  const g = new THREE.Group();
  const trunk = new THREE.Mesh(
    new THREE.CylinderGeometry(0.12 * scale, 0.22 * scale, 2.6 * scale, 12),
    mat(0x6e5038, { map: cloneTex(Textures.wood, 1, 3), rough: 0.82 }),
  );
  trunk.position.y = 1.3 * scale;
  trunk.castShadow = true;
  g.add(trunk);
  if (pine) {
    const needle = mat(0x2f5a32, { rough: 0.9 });
    for (let tier = 0; tier < 5; tier++) {
      const y = (1.7 + tier * 0.7) * scale;
      const rad = (1.35 - tier * 0.22) * scale;
      // Cone shell approximated with many leaf cards around ring
      for (let i = 0; i < 28; i++) {
        const a = (i / 28) * Math.PI * 2 + tier * 0.2;
        const card = new THREE.Mesh(new THREE.PlaneGeometry(0.35 * scale, 0.55 * scale), needle);
        card.position.set(Math.cos(a) * rad * 0.55, y, Math.sin(a) * rad * 0.55);
        card.lookAt(0, y - 0.2, 0);
        card.castShadow = true;
        g.add(card);
      }
      // Inner fill cards
      for (let i = 0; i < 12; i++) {
        const a = rnd() * Math.PI * 2;
        const card = new THREE.Mesh(new THREE.PlaneGeometry(0.28 * scale, 0.4 * scale), needle);
        card.position.set(Math.cos(a) * rad * 0.25, y + 0.1 * scale, Math.sin(a) * rad * 0.25);
        card.rotation.set(rnd(), a, rnd());
        g.add(card);
      }
    }
  } else {
    const leafMats = [
      mat(0x4a7a36, { rough: 0.88 }),
      mat(0x5f8e42, { rough: 0.86 }),
      mat(0x3a652c, { rough: 0.9 }),
    ];
    // Branch armature
    for (let b = 0; b < 8; b++) {
      const a = (b / 8) * Math.PI * 2;
      const branch = new THREE.Mesh(
        new THREE.CylinderGeometry(0.03 * scale, 0.055 * scale, 1.1 * scale, 6),
        mat(0x5a4030, { rough: 0.85 }),
      );
      branch.position.set(Math.cos(a) * 0.35 * scale, (2.2 + (b % 3) * 0.25) * scale, Math.sin(a) * 0.35 * scale);
      branch.rotation.z = Math.PI / 2 - 0.45;
      branch.rotation.y = a;
      branch.castShadow = true;
      g.add(branch);
    }
    // Dense leaf cards forming canopy volume
    for (let i = 0; i < 120; i++) {
      const a = rnd() * Math.PI * 2;
      const elev = rnd() * Math.PI * 0.55;
      const r = (0.35 + rnd() * 1.15) * scale;
      const leaf = new THREE.Mesh(
        new THREE.PlaneGeometry((0.28 + rnd() * 0.22) * scale, (0.2 + rnd() * 0.16) * scale),
        leafMats[i % 3]!,
      );
      leaf.position.set(
        Math.cos(a) * Math.sin(elev) * r,
        (2.35 + Math.cos(elev) * r * 0.85) * scale,
        Math.sin(a) * Math.sin(elev) * r,
      );
      leaf.rotation.set(rnd() * 0.8, a + rnd(), rnd() * 0.7);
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
  const rail = mat(0xf0ebe2, { rough: 0.68 });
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

for (let i = 0; i < 110; i++) {
  const a = (i * 1.7) % (Math.PI * 2);
  const r = 2.2 + ((i * 37) % 170) / 10;
  addGrassClump(Math.cos(a) * r, Math.sin(a) * r, 0.8 + (i % 5) * 0.08, i + 11);
}
for (let i = 0; i < 22; i++) {
  const a = (i * 2.3) % (Math.PI * 2);
  const r = 5 + ((i * 41) % 150) / 10;
  addShrub(Math.cos(a) * r, Math.sin(a) * r, 0.75 + (i % 4) * 0.12, i + 50);
}
addTree(-14, 10, 1.2, true, 1);
addTree(16, 8, 1.3, false, 2);
addTree(-12, -11, 1.1, false, 3);
addTree(18, -9, 1.35, true, 4);
addTree(-20, 2, 1.15, false, 5);
addTree(12, 14, 1.05, true, 6);
addTree(8, -14, 1.2, false, 7);

// House with windows / door / chimney
{
  const house = new THREE.Group();
  const body = new THREE.Mesh(new THREE.BoxGeometry(5.5, 3.2, 6.2), mat(0xefe6d4, { map: cloneTex(Textures.wood, 2, 2), rough: 0.72 }));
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
    const win = new THREE.Mesh(new THREE.BoxGeometry(0.7, 0.7, 0.06), satinMat(0x88b8d8, { roughness: 0.2, metalness: 0.15 }));
    win.position.set(x, y, 3.12);
    house.add(win);
  }
  const chim = new THREE.Mesh(new THREE.BoxGeometry(0.55, 1.4, 0.55), mat(0x8a7a6a, { rough: 0.85 }));
  chim.position.set(1.6, 4.4, -1.2);
  house.add(chim);
  house.position.set(14, 0, -12);
  scene.add(house);
}

function buildBarn() {
  const barn = new THREE.Group();
  const siding = mat(0x8b3a2e, { map: cloneTex(Textures.wood, 3, 2), rough: 0.7 });
  const wood = mat(0x7f6040, { map: cloneTex(Textures.wood, 1, 1), rough: 0.72 });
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

  // Ceiling beams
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
      const bar = new THREE.Mesh(
        new THREE.CylinderGeometry(0.028, 0.028, 1.95, 8),
        mat(0xd8d0c4, { rough: 0.5, metal: 0.18 }),
      );
      bar.rotation.z = Math.PI / 2;
      bar.position.set(-1.35, 0.48 + b * 0.17, z);
      barn.add(bar);
    }
    const rail = new THREE.Mesh(new THREE.BoxGeometry(0.14, 1.25, 2.25), wood);
    rail.position.set(-1.35, 0.72, z);
    barn.add(rail);
    // Straw bedding volume
    const bed = new THREE.Mesh(new THREE.BoxGeometry(3.2, 0.14, 2.2), straw);
    bed.position.set(-3.3, 0.15, z);
    barn.add(bed);
    for (let h = 0; h < 4; h++) {
      const flake = new THREE.Mesh(new THREE.BoxGeometry(0.35 + (h % 2) * 0.15, 0.08, 0.4), straw);
      flake.position.set(-3.0 + (h % 2) * 0.5, 0.24, z - 0.5 + h * 0.3);
      flake.rotation.y = h * 0.4;
      barn.add(flake);
    }
    const hay = new THREE.Mesh(new THREE.BoxGeometry(0.9, 0.55, 0.7), straw);
    hay.position.set(-4.15, 0.4, z - 0.35);
    barn.add(hay);
    const trough = new THREE.Mesh(new THREE.BoxGeometry(0.7, 0.35, 0.45), wood);
    trough.position.set(-4.1, 0.28, z + 0.7);
    barn.add(trough);
    const water = new THREE.Mesh(new THREE.BoxGeometry(0.55, 0.06, 0.32), satinMat(0x3a7aab, { roughness: 0.15, metalness: 0.3 }));
    water.position.set(-4.1, 0.42, z + 0.7);
    barn.add(water);
    const plate = new THREE.Mesh(new THREE.BoxGeometry(0.55, 0.2, 0.04), mat(0xefe6d4, { rough: 0.6 }));
    plate.position.set(-1.28, 1.45, z);
    barn.add(plate);
  }

  const loft = new THREE.Mesh(new THREE.BoxGeometry(10.5, 0.18, 7), wood);
  loft.position.set(0, 3.7, -3.5);
  barn.add(loft);
  for (let i = 0; i < 10; i++) {
    const bale = new THREE.Mesh(new THREE.BoxGeometry(0.95, 0.55, 0.55), straw);
    bale.position.set((i % 5) * 1.15 - 2.3, 4.15, -2.8 - Math.floor(i / 5) * 1.15);
    barn.add(bale);
  }

  // Tack wall: saddles, bridles, blankets
  for (let i = 0; i < 4; i++) {
    const saddle = new THREE.Mesh(new THREE.TorusGeometry(0.24, 0.07, 10, 20), mat(0x5a3820, { rough: 0.52 }));
    saddle.position.set(4.85, 1.55 + (i % 2) * 0.95, -3 + i * 1.6);
    saddle.rotation.y = Math.PI / 2;
    barn.add(saddle);
    const blanket = new THREE.Mesh(new THREE.BoxGeometry(0.08, 0.55, 0.7), mat(i % 2 ? 0x3a5080 : 0x8a4030, { rough: 0.7 }));
    blanket.position.set(5.05, 1.2 + (i % 2) * 0.95, -3 + i * 1.6);
    barn.add(blanket);
  }
  const shelf = new THREE.Mesh(new THREE.BoxGeometry(0.35, 0.08, 9), wood);
  shelf.position.set(4.55, 1.55, 0);
  barn.add(shelf);

  for (const z of [-4.5, 0, 4.5]) {
    const bulb = new THREE.PointLight(0xffd9a0, 22, 14, 2);
    bulb.position.set(0, 4.15, z);
    barn.add(bulb);
    const fixture = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.12, 0.15, 10), mat(0xfff0d0, { rough: 0.35 }));
    fixture.position.copy(bulb.position);
    barn.add(fixture);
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
  return barn;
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

// ---------------------------------------------------------------------------
// Organic lofted Morgan + fashion rider (full game meshes — not proof cylinders)
// ---------------------------------------------------------------------------
const horse = new HorseModel("morgan_bay", "morgan", "english_brown");
horse.root.position.set(0.5, 0, 2.0);
horse.root.rotation.y = 0.7;
// Soften plastic coat sheen for ranch light
horse.root.traverse((o) => {
  const m = (o as THREE.Mesh).material;
  if (m && (m as THREE.MeshStandardMaterial).isMeshStandardMaterial) {
    const sm = m as THREE.MeshStandardMaterial;
    sm.roughness = Math.max(sm.roughness ?? 0.5, 0.55);
    sm.metalness = Math.min(sm.metalness ?? 0, 0.04);
    sm.envMapIntensity = Math.min(sm.envMapIntensity ?? 0.4, 0.25);
  }
});
scene.add(horse.root);
const avatar = makeAvatar(defaultLook("female"));
avatar.setHelmet(true);
avatar.root.position.y = -avatar.hipY;
horse.seat.add(avatar.root);

{
  const sh = new THREE.Mesh(
    new THREE.CircleGeometry(1.15, 28),
    new THREE.MeshBasicMaterial({ color: 0x152018, transparent: true, opacity: 0.32, depthWrite: false }),
  );
  sh.rotation.x = -Math.PI / 2;
  sh.position.set(0.5, 0.015, 2.0);
  scene.add(sh);
}

function placeCam() {
  if (view === "barn") {
    horse.root.position.set(-10.5, 0, 1.5);
    horse.root.rotation.y = Math.PI;
    avatar.update(0, { mode: "ride", gait: "halt", gaitPhase: 0 });
    cam.position.set(-10.2, 2.4, 9.5);
    cam.lookAt(-11.5, 1.6, -2);
    cam.fov = 50;
    scene.fog = new THREE.Fog(0x6a5440, 10, 28);
  } else if (view === "ride") {
    // Three-quarter chase — avoid dead-rear sphere-haunch silhouette
    horse.root.position.set(1.0, 0, 3.0);
    horse.root.rotation.y = 0.55;
    cam.position.set(3.2, 1.85, 6.0);
    cam.lookAt(0.6, 1.35, 2.4);
    cam.fov = 36;
  } else {
    horse.root.position.set(0.5, 0, 2.0);
    horse.root.rotation.y = 0.7;
    cam.position.set(3.6, 2.1, 5.4);
    cam.lookAt(0.3, 1.35, 1.8);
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

