/**
 * Horse Tales v5 proof (deep pass) — dense meadow carpet, soft sky/clouds,
 * soft path blend, seated rider (no clip), ribbon mane, matte coat, volumetric barn.
 * Ban cuboid grass / sphere bushes / plastic clearcoat / hard dirt strips.
 */
import * as THREE from "three";
import { makeAvatar } from "./game/avatar.ts";
import { HorseModel } from "./game/horseModel.ts";
import { ROUGH, Textures, cloneTex, stdMat } from "./game/materials.ts";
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
renderer.toneMappingExposure = 1.05;
renderer.outputColorSpace = THREE.SRGBColorSpace;

const scene = new THREE.Scene();

// Soft sky + sun glow + atmospheric haze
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
        col = mix(col, horizon, (1.0 - smoothstep(0.0, 0.22, h)) * 0.28);
        gl_FragColor = vec4(col, 1.0);
      }`,
  });
  scene.add(new THREE.Mesh(new THREE.SphereGeometry(220, 64, 32), skyMat));
}
scene.fog = new THREE.Fog(0xe8efe4, 32, 88);

const cam = new THREE.PerspectiveCamera(40, innerWidth / innerHeight, 0.05, 250);

// Warm key + cool fill + rim + soft bounce + contact AO via low hemi
scene.add(new THREE.HemisphereLight(0xfff2e4, 0x6a7a40, 0.7));
scene.add(new THREE.AmbientLight(0xfff6ea, 0.36));
const key = new THREE.DirectionalLight(0xffe4b8, 1.4);
key.position.set(12, 18, 9);
key.castShadow = true;
key.shadow.mapSize.set(2048, 2048);
key.shadow.bias = -0.00025;
key.shadow.normalBias = 0.04;
key.shadow.radius = 8;
key.shadow.camera.left = key.shadow.camera.bottom = -20;
key.shadow.camera.right = key.shadow.camera.top = 20;
scene.add(key);
const fill = new THREE.DirectionalLight(0xa8c0e0, 0.62);
fill.position.set(-14, 9, -5);
scene.add(fill);
const rim = new THREE.DirectionalLight(0xfff4e8, 0.45);
rim.position.set(-5, 6, 12);
scene.add(rim);

function mat(color: number, opts: { map?: THREE.Texture; rough?: number; metal?: number; opacity?: number } = {}) {
  const m = stdMat(color, { map: opts.map, roughness: opts.rough ?? ROUGH.wood, metalness: opts.metal ?? 0 });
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

/** Soft feathered dirt path albedo (alpha edges blend into grass). */
function makeSoftPathTex() {
  const c = document.createElement("canvas");
  c.width = 256;
  c.height = 1024;
  const ctx = c.getContext("2d")!;
  const img = ctx.createImageData(256, 1024);
  for (let y = 0; y < 1024; y++) {
    for (let x = 0; x < 256; x++) {
      const nx = Math.abs(x - 128) / 128;
      // Soft edge: full dirt in center, transparent at sides
      const edge = Math.pow(Math.max(0, 1 - nx), 2.4);
      const mott = 0.88 + 0.12 * Math.sin(x * 0.11 + y * 0.04) * Math.cos(y * 0.07);
      const a = Math.min(255, Math.floor(edge * mott * 255));
      const i = (y * 256 + x) * 4;
      const grit = ((x * 17 + y * 31) % 17) - 8;
      img.data[i] = Math.min(255, 185 + grit);
      img.data[i + 1] = Math.min(255, 149 + grit * 0.7);
      img.data[i + 2] = Math.min(255, 105 + grit * 0.4);
      img.data[i + 3] = a;
    }
  }
  ctx.putImageData(img, 0, 0);
  const tex = new THREE.CanvasTexture(c);
  tex.colorSpace = THREE.SRGBColorSpace;
  tex.wrapS = THREE.ClampToEdgeWrapping;
  tex.wrapT = THREE.RepeatWrapping;
  tex.needsUpdate = true;
  return tex;
}

/** Soft white cloud billboard with soft alpha (hits near-white after ACES). */
function makeCloudTex() {
  const c = document.createElement("canvas");
  c.width = c.height = 512;
  const ctx = c.getContext("2d")!;
  ctx.clearRect(0, 0, 512, 512);
  const blobs: [number, number, number][] = [
    [220, 260, 140], [300, 240, 120], [160, 250, 100], [260, 200, 90],
    [340, 270, 85], [200, 300, 70], [280, 300, 75],
  ];
  for (const [x, y, r] of blobs) {
    const g = ctx.createRadialGradient(x, y, 0, x, y, r);
    g.addColorStop(0, "rgba(255,255,255,0.98)");
    g.addColorStop(0.45, "rgba(255,252,248,0.75)");
    g.addColorStop(1, "rgba(255,255,255,0)");
    ctx.fillStyle = g;
    ctx.beginPath();
    ctx.ellipse(x, y, r * 1.35, r * 0.72, 0, 0, Math.PI * 2);
    ctx.fill();
  }
  const tex = new THREE.CanvasTexture(c);
  tex.colorSpace = THREE.SRGBColorSpace;
  tex.needsUpdate = true;
  return tex;
}

// ---- Cloud cards: camera-relative soft white puffs (toneMapped off so RGB stays near-white) ----
const cloudRig = new THREE.Group();
cloudRig.name = "cloudRig";
scene.add(cloudRig);
{
  const cloudTex = makeCloudTex();
  const cloudMat = new THREE.MeshBasicMaterial({
    map: cloudTex,
    color: 0xffffff,
    transparent: true,
    opacity: 1,
    depthWrite: false,
    depthTest: false,
    side: THREE.DoubleSide,
    fog: false,
    toneMapped: false,
  });
  // Local offsets in front of camera (repositioned in placeCam)
  const specs: [number, number, number, number, number][] = [
    [-0.2, 0.55, -1.0, 1.6, 0.65],
    [0.55, 0.48, -1.15, 1.9, 0.7],
    [1.1, 0.62, -1.35, 1.4, 0.55],
    [-0.7, 0.7, -1.4, 1.3, 0.5],
    [0.3, 0.85, -1.6, 2.1, 0.75],
    [0.9, 0.4, -0.95, 1.2, 0.48],
  ];
  for (const [x, y, z, w, h] of specs) {
    const card = new THREE.Mesh(new THREE.PlaneGeometry(w, h), cloudMat);
    card.position.set(x, y, z);
    card.renderOrder = 10;
    cloudRig.add(card);
    const under = card.clone();
    under.position.x += 0.25;
    under.position.y -= 0.12;
    under.scale.set(0.75, 0.65, 1);
    cloudRig.add(under);
  }
}

// ---- Soft mottled ground + gentle rolls ----
{
  const meadowFar = makeMeadowCarpetTex();
  meadowFar.repeat.set(18, 18);
  const ground = new THREE.Mesh(
    new THREE.CircleGeometry(65, 96),
    new THREE.MeshStandardMaterial({ map: meadowFar, color: 0xc8d090, roughness: 0.95, metalness: 0 }),
  );
  ground.rotation.x = -Math.PI / 2;
  ground.receiveShadow = true;
  scene.add(ground);

  // Dense overlapping mottling — continuous soft carpet base (not a flat plane look)
  const mottles = [
    mat(0x7a9a48, { map: cloneTex(Textures.grass, 3, 3), rough: 0.95, opacity: 0.55 }),
    mat(0x5a7a38, { map: cloneTex(Textures.grass, 2.5, 2.5), rough: 0.95, opacity: 0.5 }),
    mat(0x8aaa52, { map: cloneTex(Textures.grass, 3.5, 3.5), rough: 0.94, opacity: 0.42 }),
    mat(0x9aba58, { rough: 0.94, opacity: 0.35 }),
  ];
  const rnd = seedRng(42);
  for (let i = 0; i < 120; i++) {
    const p = new THREE.Mesh(new THREE.CircleGeometry(0.9 + rnd() * 2.8, 24), mottles[i % 4]!);
    p.rotation.x = -Math.PI / 2;
    const near = rnd() < 0.7;
    const ext = near ? 16 : 42;
    p.position.set((rnd() - 0.5) * ext * 2, 0.008 + (i % 5) * 0.002, (rnd() - 0.5) * ext * 2);
    scene.add(p);
  }
}

// Distant soft hills + haze
for (const [x, z, s, c] of [
  [-45, 36, 20, 0x5a7a48], [50, 40, 22, 0x6a8a52], [-52, -28, 18, 0x4e6e40], [58, -26, 21, 0x628850],
  [0, 48, 26, 0x557844], [30, 55, 18, 0x6a8850],
] as [number, number, number, number][]) {
  const h = new THREE.Mesh(new THREE.SphereGeometry(s, 36, 22), mat(c, { map: cloneTex(Textures.grass, 4, 2), rough: 0.97 }));
  h.scale.set(2.4, 0.22, 1.7);
  h.position.set(x, -s * 0.08, z);
  scene.add(h);
}

// Soft-edge dirt path — feathered alpha texture (no hard brown strip)
{
  const pathTex = makeSoftPathTex();
  const pathMat = new THREE.MeshStandardMaterial({
    map: pathTex,
    transparent: true,
    opacity: 1,
    roughness: 0.92,
    metalness: 0,
    depthWrite: false,
    side: THREE.DoubleSide,
  });
  const path = new THREE.Mesh(new THREE.PlaneGeometry(3.4, 30), pathMat);
  path.rotation.x = -Math.PI / 2;
  path.position.set(2.2, 0.03, -2);
  path.receiveShadow = true;
  scene.add(path);
  // Soft dirt mottles along center (no hard edge)
  const soft = mat(0xb99569, { map: cloneTex(Textures.dirt, 2, 4), rough: 0.93, opacity: 0.4 });
  for (let i = 0; i < 24; i++) {
    const edge = new THREE.Mesh(new THREE.CircleGeometry(0.55 + (i % 3) * 0.2, 16), soft);
    edge.rotation.x = -Math.PI / 2;
    edge.position.set(2.2 + (seedRng(i + 3)() - 0.5) * 0.6, 0.032, -13 + i * 1.15);
    scene.add(edge);
  }
}

/** Soft meadow carpet albedo — painted overlapping blades covering the canvas */
function makeMeadowCarpetTex() {
  const c = document.createElement("canvas");
  c.width = c.height = 1024;
  const ctx = c.getContext("2d")!;
  ctx.fillStyle = "#5f8a38";
  ctx.fillRect(0, 0, 1024, 1024);
  // Soft mottling washes
  for (let i = 0; i < 80; i++) {
    const g = ctx.createRadialGradient(0, 0, 0, 0, 0, 80 + (i % 5) * 30);
    const cols = ["rgba(122,170,70,0.45)", "rgba(70,110,45,0.4)", "rgba(160,180,70,0.35)", "rgba(90,130,50,0.4)"];
    g.addColorStop(0, cols[i % 4]!);
    g.addColorStop(1, "rgba(0,0,0,0)");
    ctx.save();
    ctx.translate(Math.random() * 1024, Math.random() * 1024);
    ctx.fillStyle = g;
    ctx.beginPath();
    ctx.ellipse(0, 0, 90 + Math.random() * 80, 55 + Math.random() * 50, 0, 0, Math.PI * 2);
    ctx.fill();
    ctx.restore();
  }
  // Dense painted blade strokes — continuous carpet, high contrast so mipmaps still read
  ctx.lineCap = "round";
  for (let i = 0; i < 22000; i++) {
    const x = Math.random() * 1024;
    const y = Math.random() * 1024;
    const h = 10 + Math.random() * 22;
    const hue = 72 + Math.random() * 50;
    const light = 22 + Math.random() * 36;
    ctx.strokeStyle = `hsla(${hue},55%,${light}%,0.85)`;
    ctx.lineWidth = 1.6 + Math.random() * 2.4;
    ctx.beginPath();
    ctx.moveTo(x, y);
    ctx.quadraticCurveTo(x + (Math.random() - 0.5) * 8, y - h * 0.5, x + (Math.random() - 0.5) * 5, y - h);
    ctx.stroke();
  }
  // Tiny flower flecks
  for (let i = 0; i < 400; i++) {
    ctx.fillStyle = ["#ffd84a", "#fff8e8", "#e8dcc4", "#d08040"][i % 4]!;
    ctx.beginPath();
    ctx.arc(Math.random() * 1024, Math.random() * 1024, 1.2 + Math.random() * 2, 0, Math.PI * 2);
    ctx.fill();
  }
  const tex = new THREE.CanvasTexture(c);
  tex.colorSpace = THREE.SRGBColorSpace;
  tex.wrapS = tex.wrapT = THREE.RepeatWrapping;
  tex.repeat.set(6, 6);
  tex.anisotropy = 8;
  tex.generateMipmaps = true;
  tex.minFilter = THREE.LinearMipmapLinearFilter;
  tex.magFilter = THREE.LinearFilter;
  tex.needsUpdate = true;
  return tex;
}

/** Short wide blade — soft carpet accent, not tall triangular weed */
function makeBladeGeo() {
  const geo = new THREE.PlaneGeometry(0.28, 0.18, 1, 3);
  const pos = geo.attributes.position!;
  for (let i = 0; i < pos.count; i++) {
    const y = pos.getY(i);
    const t = (y + 0.09) / 0.18;
    // Almost no taper — reads as soft tuft, not spike
    pos.setX(i, pos.getX(i) * Math.max(0.55, 1 - t * 0.35));
  }
  geo.translate(0, 0.09, 0);
  geo.computeVertexNormals();
  return geo;
}

/** Dense meadow carpet — painted ground carpet + short soft tuft accents */
function buildMeadowCarpet() {
  // Primary continuous carpet (painted blades) — kills flat-plane look near camera
  const carpetTex = makeMeadowCarpetTex();
  const carpet = new THREE.Mesh(
    new THREE.CircleGeometry(22, 72),
    new THREE.MeshStandardMaterial({ map: carpetTex, roughness: 0.94, metalness: 0 }),
  );
  carpet.rotation.x = -Math.PI / 2;
  carpet.position.y = 0.015;
  carpet.receiveShadow = true;
  scene.add(carpet);

  const blade = makeBladeGeo();
  const matGrass = new THREE.MeshStandardMaterial({
    color: 0xffffff,
    roughness: 0.9,
    side: THREE.DoubleSide,
    depthWrite: true,
  });

  // Short accents only — painted carpet carries density (card blades alone always read "Roblox")
  const count = 18000;
  const mesh = new THREE.InstancedMesh(blade, matGrass, count);
  mesh.instanceMatrix.setUsage(THREE.StaticDrawUsage);
  const dummy = new THREE.Object3D();
  const color = new THREE.Color();
  const rnd = seedRng(99);
  let n = 0;
  while (n < count) {
    // Heavy bias into camera near field (pasture/ride look-at region)
    const band = rnd();
    let x: number, z: number;
    if (band < 0.55) {
      // Dense carpet under/around horse + camera foreground
      x = (rnd() - 0.5) * 12;
      z = (rnd() - 0.5) * 12 + 1.2;
    } else if (band < 0.82) {
      x = (rnd() - 0.5) * 22;
      z = (rnd() - 0.5) * 22;
    } else {
      x = (rnd() - 0.5) * 40;
      z = (rnd() - 0.5) * 40;
    }
    // Soft keep-out under horse — shorter, still present
    const distHorse = Math.hypot(x - 0.4, z - 1.6);
    // Soft path thinning (not a hard keep-out) so edges blend
    const pathDist = Math.abs(x - 2.2);
    let s = 0.55 + rnd() * 0.55;
    if (distHorse < 1.0) s *= 0.45;
    if (pathDist < 0.55 && Math.abs(z + 2) < 14) s *= 0.2 + pathDist * 0.9;
    else if (pathDist < 1.2 && Math.abs(z + 2) < 14) s *= 0.5 + pathDist * 0.35;
    dummy.position.set(x, 0.01, z);
    dummy.rotation.set((rnd() - 0.5) * 0.25, rnd() * Math.PI, (rnd() - 0.5) * 0.35);
    // Keep blades short — carpet texture carries density; accents add volume only
    dummy.scale.set(s * (1.0 + rnd() * 0.4), s * (0.45 + rnd() * 0.35), s);
    dummy.updateMatrix();
    mesh.setMatrixAt(n, dummy.matrix);
    // yellow-green → deep sage variation (Horse Tales meadow)
    color.setHSL(0.18 + rnd() * 0.12, 0.38 + rnd() * 0.28, 0.30 + rnd() * 0.22);
    mesh.setColorAt(n, color);
    n++;
  }
  mesh.count = n;
  mesh.castShadow = false;
  mesh.receiveShadow = true;
  if (mesh.instanceColor) mesh.instanceColor.needsUpdate = true;
  scene.add(mesh);

  // Cross-oriented second carpet for volume fill
  const crossCount = Math.floor(count * 0.7);
  const cross = new THREE.InstancedMesh(blade, matGrass.clone(), crossCount);
  let c = 0;
  while (c < crossCount) {
    const band = rnd();
    const ext = band < 0.6 ? 10 : band < 0.85 ? 18 : 34;
    const x = (rnd() - 0.5) * ext * 2;
    const z = (rnd() - 0.5) * ext * 2 + 0.8;
    dummy.position.set(x, 0.0, z);
    dummy.rotation.set((rnd() - 0.5) * 0.15, rnd() * Math.PI + Math.PI / 2, (rnd() - 0.5) * 0.25);
    const s = 0.6 + rnd() * 0.65;
    dummy.scale.set(s, s * (0.7 + rnd() * 0.5), s);
    dummy.updateMatrix();
    cross.setMatrixAt(c, dummy.matrix);
    color.setHSL(0.16 + rnd() * 0.14, 0.36 + rnd() * 0.26, 0.28 + rnd() * 0.2);
    cross.setColorAt(c, color);
    c++;
  }
  if (cross.instanceColor) cross.instanceColor.needsUpdate = true;
  cross.receiveShadow = true;
  scene.add(cross);

  // Tiny flower flecks (Horse Tales meadow accents — cream/gold/rust, no pink)
  const fGeo = new THREE.SphereGeometry(0.04, 8, 6);
  fGeo.scale(1, 0.55, 1);
  const fMat = new THREE.MeshStandardMaterial({ roughness: 0.55 });
  const flowers = new THREE.InstancedMesh(fGeo, fMat, 900);
  const fc = [0xffd84a, 0xffffff, 0xe8dcc4, 0xc4a574, 0xf2b030, 0xd08040];
  for (let i = 0; i < 900; i++) {
    const x = (rnd() - 0.5) * 16;
    const z = (rnd() - 0.5) * 16 + 1;
    if (Math.abs(x - 2.2) < 0.8 && Math.abs(z + 2) < 12) continue;
    dummy.position.set(x, 0.06 + rnd() * 0.08, z);
    dummy.scale.setScalar(0.6 + rnd() * 0.9);
    dummy.rotation.set(0, rnd() * Math.PI, 0);
    dummy.updateMatrix();
    flowers.setMatrixAt(i, dummy.matrix);
    color.set(fc[i % fc.length]!);
    flowers.setColorAt(i, color);
  }
  if (flowers.instanceColor) flowers.instanceColor.needsUpdate = true;
  scene.add(flowers);
}
buildMeadowCarpet();

function addShrub(x: number, z: number, scale = 1, seed = 2) {
  const rnd = seedRng(seed + ((x * 41) | 0));
  const g = new THREE.Group();
  const wood = mat(0x5a4030, { map: cloneTex(Textures.wood, 1, 1), rough: 0.85 });
  const leaves = [mat(0x4a7a34, { rough: 0.88 }), mat(0x5f8e40, { rough: 0.86 }), mat(0x3a652c, { rough: 0.9 })];
  for (let s = 0; s < 7; s++) {
    const stem = new THREE.Mesh(new THREE.CylinderGeometry(0.012 * scale, 0.024 * scale, 0.42 * scale, 6), wood);
    stem.position.set((rnd() - 0.5) * 0.28 * scale, 0.2 * scale, (rnd() - 0.5) * 0.28 * scale);
    stem.rotation.z = (rnd() - 0.5) * 0.5;
    stem.castShadow = true;
    g.add(stem);
  }
  for (let i = 0; i < 72; i++) {
    const leaf = new THREE.Mesh(
      new THREE.PlaneGeometry((0.15 + rnd() * 0.14) * scale, (0.11 + rnd() * 0.1) * scale),
      leaves[i % 3]!,
    );
    const a = rnd() * Math.PI * 2;
    const r = rnd() * 0.52 * scale;
    leaf.position.set(Math.cos(a) * r, 0.22 * scale + rnd() * 0.48 * scale, Math.sin(a) * r);
    leaf.rotation.set(rnd() * 0.8, a + rnd(), rnd() * 0.7);
    leaf.castShadow = true;
    g.add(leaf);
  }
  g.position.set(x, 0, z);
  scene.add(g);
}

function addTree(x: number, z: number, scale = 1, pine = false, seed = 3) {
  const rnd = seedRng(seed + ((x * 17) | 0));
  const g = new THREE.Group();
  const trunkGeo = new THREE.CylinderGeometry(0.12 * scale, 0.22 * scale, 2.7 * scale, 12, 6);
  trunkGeo.translate(0, 1.35 * scale, 0);
  const tp = trunkGeo.attributes.position!;
  for (let i = 0; i < tp.count; i++) {
    const t = tp.getY(i) / (2.7 * scale);
    tp.setX(i, tp.getX(i) + Math.sin(t * 2.2) * 0.06 * scale);
  }
  trunkGeo.computeVertexNormals();
  const trunk = new THREE.Mesh(trunkGeo, mat(0x6e5038, { map: cloneTex(Textures.wood, 1, 3), rough: 0.82 }));
  trunk.castShadow = true;
  g.add(trunk);
  if (pine) {
    const needle = mat(0x2f5a32, { rough: 0.9 });
    for (let tier = 0; tier < 5; tier++) {
      const y = (1.7 + tier * 0.72) * scale;
      const rad = (1.4 - tier * 0.22) * scale;
      for (let i = 0; i < 40; i++) {
        const a = (i / 40) * Math.PI * 2 + tier * 0.2;
        const card = new THREE.Mesh(new THREE.PlaneGeometry(0.4 * scale, 0.55 * scale), needle);
        card.position.set(Math.cos(a) * rad * 0.5, y, Math.sin(a) * rad * 0.5);
        card.lookAt(0, y - 0.25, 0);
        card.castShadow = true;
        g.add(card);
      }
    }
  } else {
    const leafMats = [mat(0x4a7a36, { rough: 0.88 }), mat(0x5f8e42, { rough: 0.86 }), mat(0x3a652c, { rough: 0.9 })];
    for (let b = 0; b < 10; b++) {
      const a = (b / 10) * Math.PI * 2;
      const branch = new THREE.Mesh(
        new THREE.CylinderGeometry(0.025 * scale, 0.05 * scale, 1.2 * scale, 6),
        mat(0x5a4030, { rough: 0.85 }),
      );
      branch.position.set(Math.cos(a) * 0.4 * scale, (2.2 + (b % 3) * 0.2) * scale, Math.sin(a) * 0.4 * scale);
      branch.rotation.z = Math.PI / 2 - 0.4;
      branch.rotation.y = a;
      g.add(branch);
    }
    for (let i = 0; i < 180; i++) {
      const a = rnd() * Math.PI * 2;
      const elev = 0.25 + rnd() * 0.95;
      const r = (0.3 + rnd() * 1.3) * scale;
      const leaf = new THREE.Mesh(
        new THREE.PlaneGeometry((0.26 + rnd() * 0.2) * scale, (0.18 + rnd() * 0.14) * scale),
        leafMats[i % 3]!,
      );
      leaf.position.set(
        Math.cos(a) * Math.sin(elev) * r,
        (2.35 + Math.cos(elev) * r * 0.9) * scale,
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

for (let i = 0; i < 28; i++) {
  const a = (i * 2.3) % (Math.PI * 2);
  const r = 6 + ((i * 43) % 160) / 10;
  addShrub(Math.cos(a) * r, Math.sin(a) * r, 0.85 + (i % 4) * 0.12, i + 70);
}
addTree(-14, 10, 1.3, true, 1);
addTree(16, 8, 1.4, false, 2);
addTree(-12, -11, 1.2, false, 3);
addTree(18, -9, 1.45, true, 4);
addTree(-20, 2, 1.25, false, 5);
addTree(12, 14, 1.15, true, 6);
addTree(8, -14, 1.3, false, 7);
addTree(-8, 16, 1.2, false, 8);

// House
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
  house.position.set(14, 0, -12);
  scene.add(house);
}

function buildBarn() {
  const barn = new THREE.Group();
  // Brighter barn siding with visible wood-grain albedo (not dark flat slabs)
  const siding = mat(0xc87858, { map: cloneTex(Textures.wood, 6, 5), rough: 0.7 });
  const wood = mat(0xb88860, { map: cloneTex(Textures.wood, 3, 3), rough: 0.72 });
  const straw = mat(0xd4b060, { rough: 0.95 });
  const strawLite = mat(0xe0c878, { rough: 0.94 });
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
  // Exterior board battens (readable wood grain / board lines, not flat slab)
  for (let i = 0; i < 14; i++) {
    const bat = new THREE.Mesh(new THREE.BoxGeometry(0.06, 5.3, 0.04), wood);
    bat.position.set(-5.3, 2.65, -7 + i * 1.05);
    barn.add(bat);
    const batR = bat.clone();
    batR.position.x = 5.3;
    barn.add(batR);
  }
  for (let i = 0; i < 12; i++) {
    const bat = new THREE.Mesh(new THREE.BoxGeometry(0.06, 5.3, 0.04), wood);
    bat.position.set(-5 + i * 0.9, 2.65, -7.8);
    barn.add(bat);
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

  // Loft opening + warm god-ray volume
  const loftGap = new THREE.Mesh(
    new THREE.PlaneGeometry(2.4, 1.5),
    new THREE.MeshBasicMaterial({ color: 0xfff0d0, transparent: true, opacity: 0.55, side: THREE.DoubleSide, fog: false }),
  );
  loftGap.position.set(0, 4.6, -7.7);
  barn.add(loftGap);
  // Soft volumetric god-ray cones (stacked translucent planes)
  const rayMat = new THREE.MeshBasicMaterial({
    color: 0xffe6b8, transparent: true, opacity: 0.12, depthWrite: false, side: THREE.DoubleSide, fog: false,
  });
  for (let i = 0; i < 5; i++) {
    const ray = new THREE.Mesh(new THREE.PlaneGeometry(1.2 + i * 0.55, 4.5 + i * 0.4), rayMat);
    ray.position.set(0, 3.2 - i * 0.35, -5.5 + i * 1.1);
    ray.rotation.x = 0.55;
    barn.add(ray);
  }
  const godRay = new THREE.SpotLight(0xffe0a8, 55, 20, 0.5, 0.55, 1.2);
  godRay.position.set(0, 5.2, -6.5);
  godRay.target.position.set(0, 0.4, 2);
  barn.add(godRay);
  barn.add(godRay.target);

  for (let i = 0; i < 6; i++) {
    const beam = new THREE.Mesh(new THREE.BoxGeometry(10.5, 0.22, 0.28), wood);
    beam.position.set(0, 5.0, -6 + i * 2.2);
    barn.add(beam);
  }

  for (let i = 0; i < 5; i++) {
    const z = i * 2.6 - 5.2;
    const part = new THREE.Mesh(new THREE.BoxGeometry(3.6, 1.55, 0.12), wood);
    part.position.set(-3.2, 0.85, z);
    barn.add(part);
    for (let b = 0; b < 6; b++) {
      const bar = new THREE.Mesh(new THREE.CylinderGeometry(0.028, 0.028, 1.95, 8), mat(0xd8d0c4, { rough: 0.5, metal: 0.12 }));
      bar.rotation.z = Math.PI / 2;
      bar.position.set(-1.35, 0.48 + b * 0.17, z);
      barn.add(bar);
    }
    const rail = new THREE.Mesh(new THREE.BoxGeometry(0.14, 1.25, 2.25), wood);
    rail.position.set(-1.35, 0.72, z);
    barn.add(rail);

    // Thin bedding mat (under strands — not the visible straw)
    const bed = new THREE.Mesh(new THREE.BoxGeometry(3.2, 0.06, 2.2), mat(0xa88848, { rough: 0.96 }));
    bed.position.set(-3.3, 0.12, z);
    barn.add(bed);

    // Volumetric straw — many ribbon strands with height variation (not flat yellow pad)
    for (let f = 0; f < 55; f++) {
      const flake = new THREE.Mesh(
        new THREE.PlaneGeometry(0.12 + (f % 5) * 0.06, 0.35 + (f % 4) * 0.12),
        f % 3 === 0 ? strawLite : straw,
      );
      flake.rotation.x = -Math.PI / 2 + (f % 7) * 0.15 - 0.2;
      flake.rotation.z = f * 0.37;
      flake.rotation.y = (f % 5) * 0.2;
      flake.position.set(
        -4.4 + (f % 7) * 0.32,
        0.16 + (f % 6) * 0.045 + ((f * 3) % 5) * 0.02,
        z - 0.85 + Math.floor(f / 7) * 0.28,
      );
      barn.add(flake);
    }
    // Lumpy hay pile volume
    const hayGeo = new THREE.SphereGeometry(0.5, 16, 12);
    const hp = hayGeo.attributes.position!;
    for (let vi = 0; vi < hp.count; vi++) {
      const vx = hp.getX(vi), vy = hp.getY(vi), vz = hp.getZ(vi);
      const k = 1 + Math.sin(vx * 6 + i) * 0.14 + Math.cos(vz * 5 + vi) * 0.12;
      hp.setXYZ(vi, vx * k * 1.35, vy * k * 0.75, vz * k * 1.15);
    }
    hayGeo.computeVertexNormals();
    const hay = new THREE.Mesh(hayGeo, straw);
    hay.position.set(-4.2, 0.4, z - 0.4);
    barn.add(hay);
    // Extra strand halo on hay pile
    for (let f = 0; f < 18; f++) {
      const flake = new THREE.Mesh(new THREE.PlaneGeometry(0.2, 0.4), strawLite);
      const a = (f / 18) * Math.PI * 2;
      flake.position.set(-4.2 + Math.cos(a) * 0.4, 0.45 + (f % 4) * 0.08, z - 0.4 + Math.sin(a) * 0.35);
      flake.rotation.set(0.4, a, 0.5);
      barn.add(flake);
    }
    const trough = new THREE.Mesh(new THREE.BoxGeometry(0.7, 0.35, 0.45), wood);
    trough.position.set(-4.1, 0.28, z + 0.7);
    barn.add(trough);
  }

  const loft = new THREE.Mesh(new THREE.BoxGeometry(10.5, 0.18, 7), wood);
  loft.position.set(0, 3.7, -3.5);
  barn.add(loft);
  for (let i = 0; i < 12; i++) {
    const bale = new THREE.Mesh(new THREE.BoxGeometry(0.95, 0.55, 0.55), straw);
    bale.position.set((i % 4) * 1.15 - 1.7, 4.15, -2.6 - Math.floor(i / 4) * 1.1);
    barn.add(bale);
  }
  for (let i = 0; i < 4; i++) {
    const saddle = new THREE.Mesh(new THREE.TorusGeometry(0.24, 0.07, 10, 20), mat(0x5a3820, { rough: 0.55 }));
    saddle.position.set(4.85, 1.55 + (i % 2) * 0.95, -3 + i * 1.6);
    saddle.rotation.y = Math.PI / 2;
    barn.add(saddle);
  }

  for (const z of [-4.5, 0, 4.5]) {
    const bulb = new THREE.PointLight(0xffd9a0, 18, 12, 2);
    bulb.position.set(0, 4.0, z);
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

// ---- Horse + seated rider ----
const horse = new HorseModel("morgan_bay", "morgan", "english_brown");
horse.root.traverse((o) => {
  const mesh = o as THREE.Mesh;
  // Hide solid crest ridge — outdoor silhouette must read as thin ribbon locks
  if (o.name === "maneRidge") {
    o.visible = false;
    return;
  }
  if (!mesh.isMesh) return;
  const mats = Array.isArray(mesh.material) ? mesh.material : [mesh.material];
  for (const m of mats) {
    const sm = m as THREE.MeshPhysicalMaterial;
    if (!sm.isMeshStandardMaterial) continue;
    sm.roughness = 0.86;
    sm.metalness = 0;
    sm.envMapIntensity = 0;
    sm.roughnessMap = null;
    if ("clearcoat" in sm) {
      sm.clearcoat = 0;
      sm.clearcoatRoughness = 1;
      sm.sheen = 0.1;
      sm.sheenRoughness = 0.92;
    }
    sm.needsUpdate = true;
  }
});
// Extra thin hanging mane ribbons (gaps between strands — kills block silhouette outdoors)
{
  const hairMat = new THREE.MeshStandardMaterial({
    color: 0x1a120e, roughness: 0.82, metalness: 0, side: THREE.DoubleSide,
  });
  const maneExtra = new THREE.Group();
  maneExtra.name = "maneExtraRibbons";
  for (let i = 0; i < 48; i++) {
    const t = i / 47;
    const strand = new THREE.Mesh(
      new THREE.PlaneGeometry(0.012 + (i % 3) * 0.004, 0.28 + (i % 5) * 0.06),
      hairMat,
    );
    strand.position.set(
      0.35 + t * 0.55,
      1.55 - t * 0.08 - (i % 4) * 0.02,
      (t - 0.5) * 0.16 + Math.sin(i * 1.7) * 0.02,
    );
    strand.rotation.z = -0.85 - t * 0.4 - (i % 3) * 0.08;
    strand.rotation.y = (t - 0.5) * 0.6;
    maneExtra.add(strand);
  }
  horse.root.add(maneExtra);
}
scene.add(horse.root);

const avatar = makeAvatar(defaultLook("female"));
avatar.setHelmet(true, 0x1e2a48);
// Seat IN saddle: hips sunk so thighs wrap barrel outside the flank
avatar.root.position.set(0.02, -avatar.hipY + 0.14, 0);
avatar.root.rotation.x = 0.02;
avatar.root.scale.setScalar(0.96);
horse.seat.add(avatar.root);

{
  const sh = new THREE.Mesh(
    new THREE.CircleGeometry(1.35, 32),
    new THREE.MeshBasicMaterial({ color: 0x1a2214, transparent: true, opacity: 0.42, depthWrite: false }),
  );
  sh.rotation.x = -Math.PI / 2;
  sh.position.set(0.4, 0.012, 1.6);
  scene.add(sh);
}

function placeCam() {
  if (view === "barn") {
    // Deeper in aisle — show stall straw volume + wood beams + god-ray
    horse.root.position.set(-11.2, 0, -0.5);
    horse.root.rotation.y = Math.PI * 0.92;
    cam.position.set(-9.2, 2.1, 6.5);
    cam.lookAt(-11.5, 1.45, -2.5);
    cam.fov = 46;
    scene.fog = new THREE.Fog(0x6a5440, 7, 22);
  } else if (view === "ride") {
    horse.root.position.set(0.6, 0, 2.4);
    horse.root.rotation.y = 0.35;
    // Three-quarter so mane ribbons + outside leg read clearly (not merged side block)
    cam.position.set(3.6, 1.6, 4.6);
    cam.lookAt(0.2, 1.25, 2.0);
    cam.fov = 38;
  } else {
    horse.root.position.set(0.5, 0, 1.6);
    horse.root.rotation.y = 0.35;
    // Low hero — meadow carpet fills foreground; open sky upper-right for clouds
    cam.position.set(3.8, 1.4, 4.2);
    cam.lookAt(0.2, 1.15, 1.4);
    cam.fov = 40;
  }
  cam.updateProjectionMatrix();
  // Pin soft white cloud puffs into the upper sky of the current camera frustum
  if (view !== "barn") {
    cloudRig.visible = true;
    const forward = new THREE.Vector3();
    cam.getWorldDirection(forward);
    const up = new THREE.Vector3(0, 1, 0);
    const right = new THREE.Vector3().crossVectors(forward, up).normalize();
    const trueUp = new THREE.Vector3().crossVectors(right, forward).normalize();
    cloudRig.position.copy(cam.position)
      .addScaledVector(forward, 14)
      .addScaledVector(trueUp, 3.2)
      .addScaledVector(right, 2.5);
    cloudRig.quaternion.copy(cam.quaternion);
    cloudRig.scale.setScalar(6.5);
  } else {
    cloudRig.visible = false;
  }
}
placeCam();

/** Force seated wrap — thighs outside barrel, no limb-through-horse */
function forceSeatPose() {
  // Sit ON saddle (hips above seat plane), not sunk through barrel
  avatar.root.scale.setScalar(0.9);
  avatar.root.position.set(0.02, -avatar.hipY * 0.9 + 0.26, 0);
  // Push thigh joints well outside horse barrel before folding (barrel ~±0.28)
  avatar.thighL.position.z = -0.42;
  avatar.thighR.position.z = 0.42;
  avatar.thighL.position.x = 0.08;
  avatar.thighR.position.x = 0.08;
  avatar.thighL.position.y = 0.02;
  avatar.thighR.position.y = 0.02;
  // Strong lateral wrap + forward fold — legs hug OUTSIDE flanks
  avatar.thighL.rotation.z = 1.25;
  avatar.thighR.rotation.z = 1.25;
  avatar.thighL.rotation.x = 0.95;
  avatar.thighR.rotation.x = -0.95;
  avatar.kneeL.rotation.z = -1.45;
  avatar.kneeR.rotation.z = -1.45;
  avatar.kneeL.rotation.x = 0.08;
  avatar.kneeR.rotation.x = -0.08;
  avatar.ankleL.rotation.z = 0.3;
  avatar.ankleR.rotation.z = 0.3;
}

avatar.update(0.016, { mode: "ride", gait: "halt", gaitPhase: 0, twoPoint: 0.2 });
forceSeatPose();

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
  avatar.update(dt, {
    mode: "ride",
    gait: gait as "halt" | "canter",
    gaitPhase: horse.gaitPhase,
    twoPoint: view === "ride" ? 0.4 : 0.2,
  });
  forceSeatPose();
  renderer.render(scene, cam);
});
(window as unknown as { __ready: boolean }).__ready = true;
addEventListener("resize", () => {
  cam.aspect = innerWidth / innerHeight;
  cam.updateProjectionMatrix();
  renderer.setSize(innerWidth, innerHeight);
});
