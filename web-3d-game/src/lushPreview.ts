/**
 * Horse Tales v8 proof — same CC0 GLBs as the iOS bundle.
 * Mounted rider (no weapons), coherent grounded barn, dense meadow.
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
// Horse Tales soft key / warm fill
scene.add(new THREE.HemisphereLight(0xfff4e8, 0x7a8a55, 0.85));
scene.add(new THREE.AmbientLight(0xfff8ef, 0.48));
const key = new THREE.DirectionalLight(0xffe8c8, 1.15);
key.position.set(10, 16, 8);
key.castShadow = true;
key.shadow.mapSize.set(2048, 2048);
key.shadow.bias = -0.00025;
key.shadow.normalBias = 0.04;
key.shadow.radius = 10;
key.shadow.camera.left = key.shadow.camera.bottom = -22;
key.shadow.camera.right = key.shadow.camera.top = 22;
scene.add(key);
scene.add(new THREE.DirectionalLight(0xc8d8f0, 0.42).translateX(-12).translateY(10).translateZ(-6));
scene.add(new THREE.DirectionalLight(0xffd9a8, 0.35).translateX(4).translateY(6).translateZ(10)); // warm rim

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
      const i = (y * 256 + x) * 4;
      img.data[i] = 185;
      img.data[i + 1] = 149;
      img.data[i + 2] = 105;
      img.data[i + 3] = Math.min(255, Math.floor(edge * 255));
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
  const path = new THREE.Mesh(
    new THREE.PlaneGeometry(3.4, 30),
    new THREE.MeshStandardMaterial({ map: makeSoftPathTex(), transparent: true, roughness: 0.92, depthWrite: false }),
  );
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

/** Coherent grounded barn — walls meet pitched roof; stall aisle; no floaters. */
function buildCoherentBarn() {
  const barn = new THREE.Group();
  barn.name = "barn";
  const siding = mat(0xb06a48, { map: cloneTex(Textures.wood, 5, 4), rough: 0.72 });
  const wood = mat(0x8a6238, { map: cloneTex(Textures.wood, 3, 3), rough: 0.75 });
  const shingle = mat(0x5a4030, { map: cloneTex(Textures.wood, 2, 1), rough: 0.8 });
  const floor = mat(0x9a7a55, { map: cloneTex(Textures.dirt, 4, 4), rough: 0.9 });
  const straw = mat(0xd4b060, { rough: 0.95 });

  const W = 11, D = 16, H = 4.6;
  const floorM = new THREE.Mesh(new THREE.BoxGeometry(W, 0.14, D), floor);
  floorM.position.y = 0.07;
  floorM.receiveShadow = true;
  barn.add(floorM);

  // Three walls + open south aisle
  const back = new THREE.Mesh(new THREE.BoxGeometry(W, H, 0.32), siding);
  back.position.set(0, H / 2, -D / 2);
  back.castShadow = true;
  barn.add(back);
  for (const x of [-W / 2, W / 2]) {
    const wall = new THREE.Mesh(new THREE.BoxGeometry(0.32, H, D), siding);
    wall.position.set(x, H / 2, 0);
    wall.castShadow = true;
    barn.add(wall);
  }

  // Horizontal plank bands (authored look, grounded on walls — not floating mid-air)
  for (let row = 0; row < 5; row++) {
    const y = 0.55 + row * 0.85;
    for (const z of [-D / 2 + 0.2]) {
      const band = new THREE.Mesh(new THREE.BoxGeometry(W - 0.4, 0.18, 0.12), wood);
      band.position.set(0, y, z);
      barn.add(band);
    }
    for (const x of [-W / 2 + 0.2, W / 2 - 0.2]) {
      const band = new THREE.Mesh(new THREE.BoxGeometry(0.12, 0.18, D - 0.4), wood);
      band.position.set(x, y, 0);
      barn.add(band);
    }
  }

  // Pitched roof resting ON wall tops + underside ceiling (no black void)
  const roofY = H + 0.05;
  const ceiling = new THREE.Mesh(new THREE.BoxGeometry(W - 0.2, 0.12, D - 0.2), mat(0x8a6a48, { rough: 0.88 }));
  ceiling.position.set(0, H - 0.05, 0);
  barn.add(ceiling);
  // Soft fill so roof reads (no black void)
  const roofFill = new THREE.PointLight(0xffe2b0, 28, 14, 2);
  roofFill.position.set(0, H - 0.5, 0);
  barn.add(roofFill);
  const roofL = new THREE.Mesh(new THREE.BoxGeometry(6.4, 0.28, D + 0.8), shingle);
  roofL.position.set(-2.55, roofY + 0.55, 0);
  roofL.rotation.z = 0.34;
  roofL.castShadow = true;
  barn.add(roofL);
  const roofR = roofL.clone();
  roofR.position.x = 2.55;
  roofR.rotation.z = -0.34;
  barn.add(roofR);
  const ridge = new THREE.Mesh(new THREE.BoxGeometry(0.35, 0.25, D + 0.9), wood);
  ridge.position.set(0, roofY + 1.15, 0);
  barn.add(ridge);

  // Gable fills (close the peak ends — grounded to walls)
  for (const z of [-D / 2, D / 2]) {
    const gable = new THREE.Mesh(new THREE.BoxGeometry(W - 0.2, 1.6, 0.28), siding);
    gable.position.set(0, H + 0.7, z);
    barn.add(gable);
  }

  // South posts + lintel (open aisle face)
  for (const x of [-W / 2 + 0.25, W / 2 - 0.25]) {
    const post = new THREE.Mesh(new THREE.BoxGeometry(0.35, H, 0.35), wood);
    post.position.set(x, H / 2, D / 2);
    barn.add(post);
  }
  const lintel = new THREE.Mesh(new THREE.BoxGeometry(W, 0.35, 0.4), wood);
  lintel.position.set(0, H - 0.1, D / 2);
  barn.add(lintel);

  // Stall aisle — 4 partitions with rails, bedding, troughs
  for (let i = 0; i < 4; i++) {
    const z = -5.5 + i * 3.2;
    const part = new THREE.Mesh(new THREE.BoxGeometry(3.8, 1.4, 0.14), wood);
    part.position.set(-2.8, 0.75, z);
    barn.add(part);
    for (let b = 0; b < 4; b++) {
      const rail = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.04, 2.0, 8), wood);
      rail.rotation.z = Math.PI / 2;
      rail.position.set(-0.9, 0.45 + b * 0.22, z);
      barn.add(rail);
    }
    const bed = new THREE.Mesh(new THREE.BoxGeometry(3.4, 0.08, 2.4), mat(0xc4a060, { rough: 0.95 }));
    bed.position.set(-3.0, 0.16, z + 1.1);
    barn.add(bed);
    for (let f = 0; f < 28; f++) {
      const flake = new THREE.Mesh(new THREE.PlaneGeometry(0.14, 0.35), straw);
      flake.rotation.x = -Math.PI / 2 + (f % 5) * 0.08;
      flake.position.set(-4.2 + (f % 6) * 0.28, 0.2 + (f % 4) * 0.03, z + 0.5 + Math.floor(f / 6) * 0.28);
      barn.add(flake);
    }
    const trough = new THREE.Mesh(new THREE.BoxGeometry(0.7, 0.35, 0.5), wood);
    trough.position.set(-3.8, 0.3, z + 1.8);
    barn.add(trough);
  }

  // Brighter warm interior (v9)
  const god = new THREE.SpotLight(0xffe4b8, 75, 22, 0.55, 0.5, 1.1);
  god.position.set(0, H - 0.3, -D / 2 + 1.5);
  god.target.position.set(0, 0.5, 2);
  barn.add(god);
  barn.add(god.target);
  for (const z of [-5, -1.5, 2.5, 5]) {
    const bulb = new THREE.PointLight(0xffe0a8, 32, 14, 1.8);
    bulb.position.set(0, H - 0.7, z);
    barn.add(bulb);
  }
  const aisleFill = new THREE.PointLight(0xfff0d0, 24, 16, 2);
  aisleFill.position.set(1.5, 2.2, 0);
  barn.add(aisleFill);

  barn.position.set(-10, 0, -6);
  scene.add(barn);
  return barn;
}

const horseRoot = new THREE.Group();
scene.add(horseRoot);

async function boot() {
  buildCoherentBarn();

  const [morgan, rider, clump, tree, cloud] = await Promise.all([
    loadModel("morgan"),
    loadModel("rider"),
    loadModel("meadow_clump"),
    loadModel("tree"),
    loadModel("cloud_puff"),
  ]);
  matteCoat(morgan);

  // Ground horse feet
  {
    const b = new THREE.Box3().setFromObject(morgan);
    morgan.position.y -= b.min.y;
  }
  horseRoot.add(morgan);

  /** Place a limb box from point A → B (length along local Y). */
  function limbBetween(
    a: THREE.Vector3,
    b: THREE.Vector3,
    radius: number,
    material: THREE.Material,
  ): THREE.Mesh {
    const dir = new THREE.Vector3().subVectors(b, a);
    const len = Math.max(0.04, dir.length());
    const mid = new THREE.Vector3().addVectors(a, b).multiplyScalar(0.5);
    const mesh = new THREE.Mesh(new THREE.BoxGeometry(radius * 2, len, radius * 2), material);
    mesh.position.copy(mid);
    mesh.quaternion.setFromUnitVectors(new THREE.Vector3(0, 1, 0), dir.clone().normalize());
    return mesh;
  }

  /**
   * Seated astride ranch rider — origin = pelvis in saddle.
   * Horse +X forward: thighs wrap ±Z flanks, knees bent, feet in stirrups, hands on reins.
   */
  function buildSeatedAstrideRider(): THREE.Group {
    const g = new THREE.Group();
    g.name = "seatedRider";
    const skin = mat(0xd4a574, { rough: 0.62 });
    const shirt = mat(0x3a5a48, { rough: 0.68 });
    const pants = mat(0x3f2e1e, { rough: 0.74 });
    const boot = mat(0x241510, { rough: 0.78 });
    const hair = mat(0x2e1c12, { rough: 0.82 });
    const leather = mat(0x5a3820, { rough: 0.7 });

    // Pelvis sunk deep in saddle
    const hips = new THREE.Mesh(new THREE.BoxGeometry(0.26, 0.12, 0.24), pants);
    hips.position.set(0, -0.06, 0);
    g.add(hips);

    // Torso upright-forward (lean toward ears)
    const torso = new THREE.Mesh(new THREE.BoxGeometry(0.22, 0.32, 0.15), shirt);
    torso.position.set(0.04, 0.16, 0);
    torso.rotation.z = -0.22;
    g.add(torso);

    const head = new THREE.Mesh(new THREE.SphereGeometry(0.09, 16, 14), skin);
    head.position.set(0.1, 0.38, 0);
    g.add(head);
    const hairM = new THREE.Mesh(new THREE.SphereGeometry(0.095, 12, 10), hair);
    hairM.scale.set(1.05, 0.7, 1.1);
    hairM.position.set(0.08, 0.44, -0.02);
    g.add(hairM);

    // Hands on reins (forward)
    const shoulderL = new THREE.Vector3(0.04, 0.28, 0.11);
    const shoulderR = new THREE.Vector3(0.04, 0.28, -0.11);
    const elbowL = new THREE.Vector3(0.2, 0.14, 0.09);
    const elbowR = new THREE.Vector3(0.2, 0.14, -0.09);
    const handL = new THREE.Vector3(0.36, 0.06, 0.04);
    const handR = new THREE.Vector3(0.36, 0.06, -0.04);
    g.add(limbBetween(shoulderL, elbowL, 0.032, shirt));
    g.add(limbBetween(shoulderR, elbowR, 0.032, shirt));
    g.add(limbBetween(elbowL, handL, 0.028, skin));
    g.add(limbBetween(elbowR, handR, 0.028, skin));
    for (const h of [handL, handR]) {
      const palm = new THREE.Mesh(new THREE.BoxGeometry(0.05, 0.04, 0.04), skin);
      palm.position.copy(h);
      g.add(palm);
    }
    const bit = new THREE.Vector3(0.58, 0.0, 0);
    for (const h of [handL, handR]) g.add(limbBetween(h, bit, 0.007, leather));

    // Astride: wrap legs in the X–Y plane for a side-camera silhouette.
    // Horse +X forward; camera on +Z → silhouette is X/Y. Knees go DOWN the belly
    // (not ±Z into the camera), feet at stirrup height beside the girth.
    // Left/right distinction: small ±Z offset so both legs read, near leg slightly forward in Z.
    for (const side of [-1, 1] as const) {
      // Thigh: from hip down-forward along barrel side (mostly −Y, slight +X)
      const thigh = new THREE.Mesh(new THREE.BoxGeometry(0.13, 0.4, 0.13), pants);
      thigh.position.set(0.05, -0.24, side * 0.24);
      thigh.rotation.z = 1.05; // tip toward belly / ground
      thigh.rotation.x = side * 0.28;
      g.add(thigh);

      // Shin: continue down to stirrup
      const shin = new THREE.Mesh(new THREE.BoxGeometry(0.11, 0.34, 0.11), pants);
      shin.position.set(0.16, -0.52, side * 0.28);
      shin.rotation.z = 0.2;
      shin.rotation.x = side * 0.12;
      g.add(shin);

      const bootM = new THREE.Mesh(new THREE.BoxGeometry(0.18, 0.08, 0.1), boot);
      bootM.position.set(0.26, -0.68, side * 0.28);
      g.add(bootM);

      const stir = new THREE.Mesh(new THREE.TorusGeometry(0.055, 0.012, 6, 14), leather);
      stir.rotation.y = Math.PI / 2;
      stir.position.set(0.24, -0.66, side * 0.28);
      g.add(stir);
    }
    return g;
  }

  rider.visible = false;
  const seated = buildSeatedAstrideRider();

  const hbAlone = new THREE.Box3().setFromObject(morgan);
  const horseSize = new THREE.Vector3();
  hbAlone.getSize(horseSize);
  const horseCenter = new THREE.Vector3();
  hbAlone.getCenter(horseCenter);
  const backY = horseCenter.y + horseSize.y * 0.08;
  const seatLocal = new THREE.Vector3(horseCenter.x - horseSize.x * 0.03, backY, horseCenter.z);

  const saddle = new THREE.Mesh(new THREE.BoxGeometry(0.48, 0.07, 0.38), mat(0x4a3018, { rough: 0.78 }));
  saddle.position.copy(seatLocal);
  morgan.add(saddle);
  // Pommel / cantle read as tack
  const pommel = new THREE.Mesh(new THREE.BoxGeometry(0.12, 0.1, 0.2), mat(0x3a2410, { rough: 0.75 }));
  pommel.position.set(seatLocal.x + 0.16, seatLocal.y + 0.06, seatLocal.z);
  morgan.add(pommel);

  morgan.add(seated);
  seated.position.copy(seatLocal);
  seated.position.y -= 0.08; // hips deep in saddle
  seated.rotation.set(0.04, 0, 0);
  // no group scale — limb Y must stay literal so feet hang below barrel
  seated.updateMatrixWorld(true);
  {
    const rb = new THREE.Box3().setFromObject(seated);
    const footDrop = seatLocal.y - rb.min.y;
    console.log(
      "[mount] " +
        JSON.stringify({
          seat: seatLocal.toArray().map((n) => +n.toFixed(3)),
          riderWorldY: [+rb.min.y.toFixed(3), +rb.max.y.toFixed(3)],
          riderWorldZ: [+rb.min.z.toFixed(3), +rb.max.z.toFixed(3)],
          footDrop: +footDrop.toFixed(3),
          horseHalfZ: +(horseSize.z * 0.5).toFixed(3),
          astrideOK: footDrop > 0.35 && rb.max.z - rb.min.z > horseSize.z * 1.2,
        }),
    );
  }

  // Dense meadow
  const atlas = await new THREE.TextureLoader().loadAsync("/models/grass_blade_atlas.png");
  atlas.colorSpace = THREE.SRGBColorSpace;
  const bladeMat = new THREE.MeshStandardMaterial({
    map: atlas, transparent: true, alphaTest: 0.2, side: THREE.DoubleSide, roughness: 0.9, depthWrite: false,
  });
  const rnd = seedRng(99);
  const outdoor = new THREE.Group();
  outdoor.name = "outdoorFoliage";
  scene.add(outdoor);
  // Thinner meadow so horse legs / stirrups read (v9)
  for (let i = 0; i < 420; i++) {
    const c = clump.clone(true);
    const ext = rnd() < 0.7 ? 12 : 28;
    c.position.set((rnd() - 0.5) * ext * 2, 0, (rnd() - 0.5) * ext * 2 + 1);
    // Keep a clear ring around horse origin so legs aren't buried
    if (Math.hypot(c.position.x, c.position.z - 3.5) < 2.4) continue;
    c.scale.setScalar(0.45 + rnd() * 0.55);
    c.rotation.y = rnd() * Math.PI * 2;
    outdoor.add(c);
  }
  const BLADE_N = 14000;
  const bladeGeo = new THREE.PlaneGeometry(0.28, 0.32);
  bladeGeo.translate(0, 0.14, 0);
  const blades = new THREE.InstancedMesh(bladeGeo, bladeMat, BLADE_N);
  const dummy = new THREE.Object3D();
  let placed = 0;
  for (let i = 0; i < BLADE_N * 2 && placed < BLADE_N; i++) {
    const ext = rnd() < 0.72 ? 12 : 28;
    const x = (rnd() - 0.5) * ext * 2;
    const z = (rnd() - 0.5) * ext * 2 + 1;
    if (Math.hypot(x - 3.0, z - 5.0) < 2.2) continue; // clear around pasture horse
    if (Math.hypot(x - 1.0, z - 3.5) < 2.0) continue;
    dummy.position.set(x, 0, z);
    dummy.rotation.set(0, rnd() * Math.PI, (rnd() - 0.5) * 0.15);
    const s = 0.45 + rnd() * 0.55;
    dummy.scale.set(s, s * (0.65 + rnd() * 0.4), s);
    dummy.updateMatrix();
    blades.setMatrixAt(placed++, dummy.matrix);
  }
  blades.count = placed;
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
    t.position.set(x, 1.2 * s, z);
    t.scale.setScalar(s);
    const trunk = new THREE.Mesh(
      new THREE.CylinderGeometry(0.12 * s, 0.16 * s, 1.5 * s, 8),
      mat(0x5a3a22, { rough: 0.92 }),
    );
    trunk.position.set(x, 0.75 * s, z);
    outdoor.add(trunk);
    outdoor.add(t);
  }

  // Soft multi-lobe clouds (no debug bars / floating text)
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
        sm.color = new THREE.Color(0xf2f5f8);
        sm.emissive = new THREE.Color(0xeef2f6);
        sm.emissiveIntensity = 0.18;
      }
    });
    cloudRig.add(p);
  }

  function placeCam() {
    if (view === "barn") {
      // Side angle to read astride silhouette in aisle
      horseRoot.position.set(-10.0, 0, -5.0);
      horseRoot.rotation.y = Math.PI * 0.15;
      cam.position.set(-5.5, 1.45, -1.2);
      cam.lookAt(-10.2, 1.05, -5.0);
      cam.fov = 42;
      scene.fog = new THREE.Fog(0x7a6048, 12, 28);
      scene.background = new THREE.Color(0x5a4432);
      cloudRig.visible = false;
      blades.visible = false;
      outdoor.visible = false;
    } else if (view === "ride") {
      // Same silhouette language as pasture (side-¾, legs wrap belly)
      horseRoot.position.set(2.0, 0, 4.5);
      horseRoot.rotation.y = 0.2;
      cam.position.set(4.2, 1.2, 7.2);
      cam.lookAt(1.8, 0.95, 4.3);
      cam.fov = 34;
      cloudRig.visible = true;
    } else {
      horseRoot.position.set(2.0, 0, 5.0);
      horseRoot.rotation.y = 0.2;
      cam.position.set(4.2, 1.2, 7.6);
      cam.lookAt(1.8, 0.95, 4.8);
      cam.fov = 36;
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
    // Keep ride cam stable for proof silhouette (no slow spin)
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
