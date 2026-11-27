/**
 * Horse Tales v7 proof — loads the SAME CC0-imported GLBs as the iOS bundle
 * (`public/models/*.glb` ← Quaternius / KayKit / Kenney via import-cc0-models.mjs).
 * Linux cannot capture SceneKit; this proxy must match device meshes.
 */
import * as THREE from "three";
import { GLTFLoader } from "three/examples/jsm/loaders/GLTFLoader.js";
import { ROUGH, Textures, cloneTex, stdMat } from "./game/materials.ts";

const q = new URLSearchParams(location.search);
const view = q.get("view") ?? "pasture";
const canvas = document.getElementById("c") as HTMLCanvasElement;

const renderer = new THREE.WebGLRenderer({ canvas, antialias: true, powerPreference: "high-performance" });
renderer.setPixelRatio(Math.min(2, devicePixelRatio));
renderer.setSize(innerWidth, innerHeight);
renderer.shadowMap.enabled = true;
renderer.shadowMap.type = THREE.PCFSoftShadowMap;
renderer.toneMapping = THREE.ACESFilmicToneMapping;
renderer.toneMappingExposure = 1.02;
renderer.outputColorSpace = THREE.SRGBColorSpace;

const scene = new THREE.Scene();
{
  const skyMat = new THREE.ShaderMaterial({
    side: THREE.BackSide,
    depthWrite: false,
    fog: false,
    uniforms: {
      top: { value: new THREE.Color(0x6bb0d0) },
      horizon: { value: new THREE.Color(0xf5ecdc) },
      sunDir: { value: new THREE.Vector3(0.55, 0.68, 0.35).normalize() },
      sunColor: { value: new THREE.Color(0xfff2d8) },
    },
    vertexShader: `varying vec3 vDir; void main(){ vDir=normalize(position); gl_Position=projectionMatrix*modelViewMatrix*vec4(position,1.0); }`,
    fragmentShader: `
      uniform vec3 top, horizon, sunDir, sunColor; varying vec3 vDir;
      void main(){
        float h = clamp(vDir.y, -0.1, 1.0);
        vec3 col = mix(horizon, top, pow(smoothstep(-0.02, 0.55, h), 0.72));
        float sd = max(dot(normalize(vDir), normalize(sunDir)), 0.0);
        col += sunColor * (pow(sd, 90.0)*0.45 + pow(sd, 14.0)*0.22 + pow(sd, 3.0)*0.12);
        gl_FragColor = vec4(col, 1.0);
      }`,
  });
  scene.add(new THREE.Mesh(new THREE.SphereGeometry(220, 64, 32), skyMat));
}
scene.fog = new THREE.Fog(0xe8efe4, 34, 90);

const cam = new THREE.PerspectiveCamera(40, innerWidth / innerHeight, 0.05, 250);
scene.add(new THREE.HemisphereLight(0xfff2e4, 0x6a7a40, 0.7));
scene.add(new THREE.AmbientLight(0xfff6ea, 0.36));
const key = new THREE.DirectionalLight(0xffe4b8, 1.35);
key.position.set(12, 18, 9);
key.castShadow = true;
key.shadow.mapSize.set(2048, 2048);
key.shadow.bias = -0.00025;
key.shadow.normalBias = 0.04;
key.shadow.radius = 8;
key.shadow.camera.left = key.shadow.camera.bottom = -20;
key.shadow.camera.right = key.shadow.camera.top = 20;
scene.add(key);
const fill = new THREE.DirectionalLight(0xa8c0e0, 0.6);
fill.position.set(-14, 9, -5);
scene.add(fill);

function mat(color: number, opts: { map?: THREE.Texture; rough?: number; opacity?: number } = {}) {
  const m = stdMat(color, { map: opts.map, roughness: opts.rough ?? ROUGH.wood, metalness: 0 });
  if (opts.opacity != null && opts.opacity < 1) {
    m.transparent = true;
    m.opacity = opts.opacity;
    m.depthWrite = opts.opacity > 0.9;
  }
  return m;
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

function makeSoftPathTex() {
  const c = document.createElement("canvas");
  c.width = 256;
  c.height = 1024;
  const ctx = c.getContext("2d")!;
  const img = ctx.createImageData(256, 1024);
  for (let y = 0; y < 1024; y++) {
    for (let x = 0; x < 256; x++) {
      const nx = Math.abs(x - 128) / 128;
      const edge = Math.pow(Math.max(0, 1 - nx), 2.4);
      const a = Math.min(255, Math.floor(edge * 255));
      const i = (y * 256 + x) * 4;
      img.data[i] = 185;
      img.data[i + 1] = 149;
      img.data[i + 2] = 105;
      img.data[i + 3] = a;
    }
  }
  ctx.putImageData(img, 0, 0);
  const tex = new THREE.CanvasTexture(c);
  tex.colorSpace = THREE.SRGBColorSpace;
  return tex;
}

// Soft-tint ground + hills
{
  const ground = new THREE.Mesh(
    new THREE.CircleGeometry(65, 96),
    mat(0x6a8a40, { map: cloneTex(Textures.grass, 24, 24), rough: 0.95 }),
  );
  ground.rotation.x = -Math.PI / 2;
  ground.receiveShadow = true;
  scene.add(ground);
  const rnd = seedRng(7);
  for (let i = 0; i < 90; i++) {
    const p = new THREE.Mesh(
      new THREE.CircleGeometry(1 + rnd() * 2.5, 20),
      mat([0x7a9a48, 0x5a7a38, 0x8aaa52, 0x9aaa58][i % 4]!, { rough: 0.95, opacity: 0.38 }),
    );
    p.rotation.x = -Math.PI / 2;
    p.position.set((rnd() - 0.5) * 40, 0.01, (rnd() - 0.5) * 40);
    scene.add(p);
  }
}
for (const [x, z, s, c] of [
  [-45, 36, 20, 0x5a7a48], [50, 40, 22, 0x6a8a52], [-52, -28, 18, 0x4e6e40],
  [0, 48, 26, 0x557844], [30, -36, 16, 0x6a8a40], [-20, -42, 19, 0x5e7a45],
] as [number, number, number, number][]) {
  const h = new THREE.Mesh(new THREE.SphereGeometry(s, 28, 18), mat(c, { rough: 0.97 }));
  h.scale.set(2.4, 0.22, 1.7);
  h.position.set(x, -s * 0.08, z);
  scene.add(h);
}
{
  const pathMat = new THREE.MeshStandardMaterial({
    map: makeSoftPathTex(), transparent: true, roughness: 0.92, depthWrite: false,
  });
  const path = new THREE.Mesh(new THREE.PlaneGeometry(3.4, 30), pathMat);
  path.rotation.x = -Math.PI / 2;
  path.position.set(2.2, 0.03, -2);
  scene.add(path);
}

const loader = new GLTFLoader();
async function loadModel(name: string, folder = ""): Promise<THREE.Group> {
  const path = folder ? `/models/${folder}/${name}.glb` : `/models/${name}.glb`;
  const gltf = await loader.loadAsync(path);
  const root = gltf.scene;
  root.traverse((o) => {
    const m = o as THREE.Mesh;
    if (!m.isMesh) return;
    m.castShadow = true;
    m.receiveShadow = true;
    const mats = Array.isArray(m.material) ? m.material : [m.material];
    for (const mat of mats) {
      const sm = mat as THREE.MeshStandardMaterial;
      if (!sm.isMeshStandardMaterial) continue;
      sm.roughness = Math.max(sm.roughness ?? 0.7, 0.72);
      sm.metalness = 0;
      if ("clearcoat" in sm) (sm as THREE.MeshPhysicalMaterial).clearcoat = 0;
      sm.needsUpdate = true;
    }
  });
  return root;
}

function matteCoat(root: THREE.Object3D) {
  root.traverse((o) => {
    const m = o as THREE.Mesh;
    if (!m.isMesh) return;
    const mats = Array.isArray(m.material) ? m.material : [m.material];
    for (const mat of mats) {
      const sm = mat as THREE.MeshPhysicalMaterial;
      if (!sm.isMeshStandardMaterial) continue;
      sm.roughness = 0.82;
      sm.metalness = 0;
      sm.envMapIntensity = 0;
      if ("clearcoat" in sm) {
        sm.clearcoat = 0;
        sm.clearcoatRoughness = 1;
      }
      sm.needsUpdate = true;
    }
  });
}

async function buildBarnFromKit() {
  const barn = new THREE.Group();
  const wood = mat(0xb88860, { map: cloneTex(Textures.wood, 3, 3), rough: 0.72 });
  const straw = mat(0xd4b060, { rough: 0.95 });
  const floor = mat(0x9a7a55, { map: cloneTex(Textures.dirt, 4, 4), rough: 0.9 });
  const floorM = new THREE.Mesh(new THREE.BoxGeometry(11, 0.12, 16), floor);
  floorM.position.y = 0.06;
  barn.add(floorM);

  const kitNames = [
    "wall-wood", "wall-wood-block", "wall-wood-half", "wall-wood-doorway-square",
    "wall-wood-corner", "planks", "planks-half", "stall", "stall-bench", "roof-gable", "roof",
  ];
  const kit: Record<string, THREE.Group> = {};
  await Promise.all(
    kitNames.map(async (n) => {
      try {
        kit[n] = await loadModel(n, "barn_kit");
      } catch {
        /* missing piece ok */
      }
    }),
  );

  const place = (
    name: string,
    x: number,
    y: number,
    z: number,
    yaw = 0,
    s = 1,
    pitchZ = 0,
  ) => {
    const src = kit[name];
    if (!src) return false;
    const p = src.clone(true);
    p.position.set(x, y, z);
    p.rotation.y = yaw;
    p.rotation.z = pitchZ;
    p.scale.setScalar(s);
    barn.add(p);
    return true;
  };

  let used = false;
  // Wood-plank shell — panel rows, not one flat wall
  for (let i = -2; i <= 2; i++) {
    used = place(i === 0 ? "wall-wood-block" : "wall-wood", i * 2.05, 0, -7.8, 0, 1.05) || used;
  }
  for (let i = -3; i <= 3; i++) {
    used = place("wall-wood", 5.2, 0, i * 2.05, Math.PI / 2, 1.0) || used;
    used = place("wall-wood", -5.2, 0, i * 2.05, -Math.PI / 2, 1.0) || used;
  }
  for (let i = -2; i <= 2; i++) place("planks", i * 1.7, 0.9, -7.55, 0, 1.15);
  place("wall-wood-doorway-square", 0, 0, 7.2, Math.PI, 1.15);
  // Pitched roof planes (textured wood boxes) — Kenney roof tiles are tiny wedges;
  // use continuous plank sheets so they don't read as floating shards from pasture.
  const shingle = mat(0x6e5038, { map: cloneTex(Textures.wood, 2, 1), rough: 0.78 });
  const roofL = new THREE.Mesh(new THREE.BoxGeometry(6.4, 0.22, 16.5), shingle);
  roofL.position.set(-2.6, 5.35, 0);
  roofL.rotation.z = 0.34;
  barn.add(roofL);
  const roofR = roofL.clone();
  roofR.position.x = 2.6;
  roofR.rotation.z = -0.34;
  barn.add(roofR);
  // Decorative Kenney gable ends only (kept near wall tops)
  place("roof-gable", 0, 4.85, -7.6, 0, 1.2);
  place("roof-gable", 0, 4.85, 7.2, Math.PI, 1.2);
  for (let i = -2; i <= 2; i++) {
    place("planks", i * 1.6, 3.55, -7.5, 0, 1.1);
  }

  if (!used) {
    const siding = mat(0xc87858, { map: cloneTex(Textures.wood, 6, 5), rough: 0.7 });
    const back = new THREE.Mesh(new THREE.BoxGeometry(11, 5.5, 0.35), siding);
    back.position.set(0, 2.75, -8);
    barn.add(back);
    for (const x of [-5.5, 5.5]) {
      const w = new THREE.Mesh(new THREE.BoxGeometry(0.35, 5.5, 16), siding);
      w.position.set(x, 2.75, 0);
      barn.add(w);
    }
  }

  for (let i = 0; i < 5; i++) {
    const z = i * 2.5 - 5.0;
    place("stall", -3.0, 0, z, Math.PI / 2, 0.85);
    place("stall-bench", -3.5, 0, z + 0.45, 0, 0.9);
    for (let f = 0; f < 40; f++) {
      const flake = new THREE.Mesh(new THREE.PlaneGeometry(0.14, 0.4), straw);
      flake.rotation.x = -Math.PI / 2 + (f % 5) * 0.1;
      flake.position.set(-4.2 + (f % 6) * 0.3, 0.16 + (f % 5) * 0.04, z - 0.7 + Math.floor(f / 6) * 0.3);
      barn.add(flake);
    }
    const hay = new THREE.Mesh(new THREE.SphereGeometry(0.45, 14, 10), straw);
    hay.scale.set(1.3, 0.7, 1.1);
    hay.position.set(-4.15, 0.38, z - 0.35);
    barn.add(hay);
  }

  const god = new THREE.SpotLight(0xffe0a8, 50, 18, 0.5, 0.55, 1.2);
  god.position.set(0, 5.2, -6.5);
  god.target.position.set(0, 0.4, 2);
  barn.add(god);
  barn.add(god.target);
  for (const z of [-4.5, 0, 4.5]) {
    const bulb = new THREE.PointLight(0xffd9a0, 16, 12, 2);
    bulb.position.set(0, 4.0, z);
    barn.add(bulb);
  }
  barn.position.set(-10, 0, -6);
  scene.add(barn);
}

const horseRoot = new THREE.Group();
scene.add(horseRoot);

async function boot() {
  await buildBarnFromKit();
  const [morgan, rider, clump, tree, cloud] = await Promise.all([
    loadModel("morgan"),
    loadModel("rider"),
    loadModel("meadow_clump"),
    loadModel("tree"),
    loadModel("cloud_puff"),
  ]);
  matteCoat(morgan);
  horseRoot.add(morgan);

  const seat = morgan.getObjectByName("seatAnchor") ?? morgan.getObjectByName("seat");
  // Parent to horse; KayKit origin = feet → place feet on seatAnchor
  morgan.updateMatrixWorld(true);
  // Hide adventurer weapons — ranch kid, not dungeon raid
  rider.traverse((o) => {
    const n = (o.name || "").toLowerCase();
    if (/(weapon|bow|cross|sword|axe|shield|quiver|arrow)/.test(n)) o.visible = false;
  });
  morgan.add(rider);
  if (seat) {
    rider.position.set(seat.position.x, seat.position.y, seat.position.z);
  } else {
    rider.position.set(-0.04, 1.07, 0.02);
  }

  // ~6–8× denser meadow clumps + grass atlas carpet
  const atlas = await new THREE.TextureLoader().loadAsync("/models/grass_blade_atlas.png");
  atlas.colorSpace = THREE.SRGBColorSpace;
  const bladeMat = new THREE.MeshStandardMaterial({
    map: atlas,
    transparent: true,
    alphaTest: 0.2,
    side: THREE.DoubleSide,
    roughness: 0.9,
    depthWrite: false,
  });
  const rnd = seedRng(99);
  const CLUMPS = 1400;
  for (let i = 0; i < CLUMPS; i++) {
    const c = clump.clone(true);
    const near = rnd() < 0.7;
    const ext = near ? 11 : 30;
    c.position.set((rnd() - 0.5) * ext * 2, 0, (rnd() - 0.5) * ext * 2 + 1);
    const s = 0.55 + rnd() * 0.75;
    c.scale.setScalar(s);
    c.rotation.y = rnd() * Math.PI * 2;
    scene.add(c);
  }
  const BLADE_N = 48000;
  const bladeGeo = new THREE.PlaneGeometry(0.32, 0.42);
  bladeGeo.translate(0, 0.2, 0);
  const blades = new THREE.InstancedMesh(bladeGeo, bladeMat, BLADE_N);
  const dummy = new THREE.Object3D();
  for (let i = 0; i < BLADE_N; i++) {
    const ext = rnd() < 0.72 ? 12 : 32;
    dummy.position.set((rnd() - 0.5) * ext * 2, 0, (rnd() - 0.5) * ext * 2 + 1);
    dummy.rotation.set(0, rnd() * Math.PI, (rnd() - 0.5) * 0.2);
    const s = 0.55 + rnd() * 0.85;
    dummy.scale.set(s, s * (0.7 + rnd() * 0.5), s);
    dummy.updateMatrix();
    blades.setMatrixAt(i, dummy.matrix);
  }
  scene.add(blades);

  tree.traverse((o) => {
    const m = o as THREE.Mesh;
    if (!m.isMesh) return;
    m.material = new THREE.MeshStandardMaterial({ color: 0x3f6a2e, roughness: 0.9, metalness: 0 });
  });
  for (const [x, z, s] of [
    [-14, 10, 1.3], [16, 8, 1.4], [-12, -11, 1.2], [18, -9, 1.45], [12, 14, 1.15], [-18, 2, 1.25],
  ] as [number, number, number][]) {
    const t = tree.clone(true);
    t.position.set(x, 0, z);
    t.scale.setScalar(s);
    // Simple bark trunk under Quaternius canopy
    const trunk = new THREE.Mesh(
      new THREE.CylinderGeometry(0.12 * s, 0.16 * s, 1.5 * s, 8),
      mat(0x5a3a22, { rough: 0.92 }),
    );
    trunk.position.set(x, 0.75 * s, z);
    scene.add(trunk);
    scene.add(t);
  }

  // Separated multi-lobe cloud volumes
  const cloudRig = new THREE.Group();
  scene.add(cloudRig);
  for (const [x, y, z, s] of [
    [6, 8.0, 3, 1.3], [11, 8.8, 0, 1.6], [16, 7.6, 5, 1.2], [8, 9.2, 7, 1.5],
    [20, 8.2, 1, 1.25], [-4, 9.0, 6, 1.35], [14, 7.4, -4, 1.2], [24, 8.5, 4, 1.4],
  ] as [number, number, number, number][]) {
    const p = cloud.clone(true);
    p.position.set(x, y, z);
    p.scale.set(s * 1.3, s * 0.55, s * 1.1);
    p.traverse((o) => {
      const m = o as THREE.Mesh;
      if (!m.isMesh) return;
      const sm = m.material as THREE.MeshStandardMaterial;
      if (sm?.isMeshStandardMaterial) {
        sm.transparent = true;
        sm.opacity = 0.78;
        sm.depthWrite = false;
        sm.toneMapped = false;
        sm.emissive = new THREE.Color(0xeef2f6);
        sm.emissiveIntensity = 0.18;
        sm.color = new THREE.Color(0xf2f5f8);
      }
    });
    cloudRig.add(p);
  }

  function placeCam() {
    if (view === "barn") {
      horseRoot.position.set(-11.2, 0, 2.0);
      horseRoot.rotation.y = Math.PI * 0.15;
      cam.position.set(-8.0, 2.4, 7.5);
      cam.lookAt(-11.0, 1.35, 1.2);
      cam.fov = 44;
      scene.fog = new THREE.Fog(0x6a5440, 7, 22);
      cloudRig.visible = false;
    } else if (view === "ride") {
      horseRoot.position.set(0.4, 0, 2.2);
      horseRoot.rotation.y = 0.55;
      cam.position.set(2.8, 1.7, 4.2);
      cam.lookAt(0.3, 1.35, 2.0);
      cam.fov = 36;
      cloudRig.visible = true;
    } else {
      horseRoot.position.set(0.4, 0, 1.5);
      horseRoot.rotation.y = 0.45;
      cam.position.set(3.2, 1.55, 4.0);
      cam.lookAt(0.2, 1.25, 1.3);
      cam.fov = 40;
      cloudRig.visible = true;
    }
    cam.updateProjectionMatrix();
  }
  placeCam();

  let last = performance.now();
  renderer.setAnimationLoop(() => {
    const now = performance.now();
    const dt = Math.min(0.05, (now - last) / 1000);
    last = now;
    if (view === "ride") horseRoot.rotation.y += dt * 0.08;
    renderer.render(scene, cam);
  });
  (window as unknown as { __ready: boolean }).__ready = true;
}

boot().catch((e) => {
  console.error(e);
  (window as unknown as { __ready: boolean; __error: string }).__ready = true;
  (window as unknown as { __error: string }).__error = String(e);
});

addEventListener("resize", () => {
  cam.aspect = innerWidth / innerHeight;
  cam.updateProjectionMatrix();
  renderer.setSize(innerWidth, innerHeight);
});
