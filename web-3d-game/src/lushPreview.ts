/**
 * v11 web-parity proof — same HorseModel + Avatar ride mount as the playable game.
 * No KayKit / no procedural box doll. Capture via scripts/capture-ios3d-v11.mjs.
 */
import * as THREE from "three";
import { Avatar, dressFromLook } from "./game/avatar.ts";
import { HorseModel } from "./game/horseModel.ts";
import { defaultLook } from "./game/systems/appearance.ts";
import { ROUGH, stdMat } from "./game/materials.ts";

const q = new URLSearchParams(location.search);
const view = q.get("view") ?? "pasture";
const canvas = document.getElementById("c") as HTMLCanvasElement;

const renderer = new THREE.WebGLRenderer({ canvas, antialias: true, powerPreference: "high-performance" });
renderer.setPixelRatio(Math.min(2, devicePixelRatio));
renderer.setSize(innerWidth, innerHeight);
renderer.shadowMap.enabled = true;
renderer.shadowMap.type = THREE.PCFSoftShadowMap;
renderer.toneMapping = THREE.ACESFilmicToneMapping;
renderer.toneMappingExposure = 0.88;
renderer.outputColorSpace = THREE.SRGBColorSpace;

const scene = new THREE.Scene();
{
  const skyMat = new THREE.ShaderMaterial({
    side: THREE.BackSide,
    depthWrite: false,
    fog: false,
    uniforms: {
      top: { value: new THREE.Color(0x4878c8) },
      horizon: { value: new THREE.Color(0xdbd1b8) },
      sunDir: { value: new THREE.Vector3(0.55, 0.68, 0.35).normalize() },
      sunColor: { value: new THREE.Color(0xffe8c0) },
    },
    vertexShader: `varying vec3 vDir; void main(){ vDir=normalize(position); gl_Position=projectionMatrix*modelViewMatrix*vec4(position,1.0); }`,
    fragmentShader: `
      uniform vec3 top, horizon, sunDir, sunColor; varying vec3 vDir;
      void main(){
        float h = clamp(vDir.y, -0.1, 1.0);
        vec3 col = mix(horizon, top, pow(smoothstep(-0.02, 0.55, h), 0.78));
        float sd = max(dot(normalize(vDir), normalize(sunDir)), 0.0);
        col += sunColor * (pow(sd, 110.0)*0.32 + pow(sd, 18.0)*0.14 + pow(sd, 3.0)*0.08);
        gl_FragColor = vec4(col, 1.0);
      }`,
  });
  scene.add(new THREE.Mesh(new THREE.SphereGeometry(220, 64, 32), skyMat));
}
scene.fog = new THREE.Fog(0xc8d2bc, 48, 105);

const cam = new THREE.PerspectiveCamera(40, innerWidth / innerHeight, 0.05, 250);

// Painterly Horse Tales daylight — soft key, cool fill (keep specular punch low)
scene.add(new THREE.HemisphereLight(0xfff2e4, 0xa8b878, 1.25));
scene.add(new THREE.AmbientLight(0xfff6ea, 0.55));
const key = new THREE.DirectionalLight(0xffe4c0, 0.55);
key.position.set(10, 16, 8);
key.castShadow = true;
key.shadow.mapSize.set(2048, 2048);
key.shadow.bias = -0.00025;
key.shadow.normalBias = 0.04;
key.shadow.radius = 14;
key.shadow.camera.left = key.shadow.camera.bottom = -22;
key.shadow.camera.right = key.shadow.camera.top = 22;
scene.add(key);
scene.add(new THREE.DirectionalLight(0xc8d8f0, 0.42).translateX(-12).translateY(10).translateZ(-6));
scene.add(new THREE.DirectionalLight(0xffd9a8, 0.28).translateX(4).translateY(6).translateZ(10));

function mat(color: number, opts: { rough?: number } = {}) {
  return stdMat(color, { roughness: opts.rough ?? ROUGH.wood, metalness: 0 });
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

/** Soft painted meadow albedo — continuous wash, no tiles/blocks. */
function paintMeadowAlbedo(size = 1024): THREE.CanvasTexture {
  const c = document.createElement("canvas");
  c.width = c.height = size;
  const g = c.getContext("2d")!;
  // Base gradient wash
  const base = g.createLinearGradient(0, 0, size, size);
  base.addColorStop(0, "#5f8240");
  base.addColorStop(0.4, "#6e8e48");
  base.addColorStop(0.7, "#7a944c");
  base.addColorStop(1, "#6a8644");
  g.fillStyle = base;
  g.fillRect(0, 0, size, size);
  const rnd = seedRng(91);
  for (let i = 0; i < 480; i++) {
    const x = rnd() * size;
    const y = rnd() * size;
    const r = 30 + rnd() * 140;
    const grd = g.createRadialGradient(x, y, 0, x, y, r);
    const hue = rnd();
    const col =
      hue < 0.35
        ? `rgba(${55 + rnd() * 30 | 0},${95 + rnd() * 40 | 0},${30 + rnd() * 22 | 0},0.42)`
        : hue < 0.65
          ? `rgba(${80 + rnd() * 35 | 0},${120 + rnd() * 40 | 0},${45 + rnd() * 22 | 0},0.34)`
          : `rgba(${110 + rnd() * 35 | 0},${100 + rnd() * 28 | 0},${48 + rnd() * 18 | 0},0.26)`;
    grd.addColorStop(0, col);
    grd.addColorStop(1, "rgba(0,0,0,0)");
    g.fillStyle = grd;
    g.beginPath();
    g.ellipse(x, y, r, r * (0.5 + rnd() * 0.6), rnd() * Math.PI, 0, Math.PI * 2);
    g.fill();
  }
  // Soft tuft suggestions painted into albedo (not 3D cards)
  for (let i = 0; i < 900; i++) {
    const x = rnd() * size;
    const y = rnd() * size;
    const r = 8 + rnd() * 22;
    const grd = g.createRadialGradient(x, y, 0, x, y, r);
    grd.addColorStop(0, `rgba(${60 + rnd() * 50 | 0},${110 + rnd() * 40 | 0},${40 + rnd() * 25 | 0},0.28)`);
    grd.addColorStop(1, "rgba(0,0,0,0)");
    g.fillStyle = grd;
    g.beginPath();
    g.ellipse(x, y, r, r * 0.55, rnd() * 1.2, 0, Math.PI * 2);
    g.fill();
  }
  for (let i = 0; i < 14000; i++) {
    g.fillStyle = `rgba(${55 + rnd() * 90 | 0},${85 + rnd() * 80 | 0},${35 + rnd() * 45 | 0},${0.03 + rnd() * 0.06})`;
    g.beginPath();
    g.arc(rnd() * size, rnd() * size, 0.6 + rnd() * 1.4, 0, Math.PI * 2);
    g.fill();
  }
  const tex = new THREE.CanvasTexture(c);
  tex.colorSpace = THREE.SRGBColorSpace;
  tex.wrapS = tex.wrapT = THREE.RepeatWrapping;
  tex.anisotropy = 8;
  return tex;
}

/**
 * Soft ground-cover tuft — low rounded mound + tiny feathered strokes.
 * MUST read as painted meadow fluff, never a vertical Minecraft card.
 */
function paintGrassClumpAlpha(size = 256): THREE.CanvasTexture {
  const c = document.createElement("canvas");
  c.width = c.height = size;
  const g = c.getContext("2d")!;
  g.clearRect(0, 0, size, size);
  const rnd = seedRng(17);
  const cx = size * 0.5;
  const cy = size * 0.62;
  // Soft elliptical mound (main mass)
  for (let i = 0; i < 5; i++) {
    const ox = (rnd() - 0.5) * size * 0.25;
    const oy = (rnd() - 0.5) * size * 0.12;
    const rx = size * (0.28 + rnd() * 0.18);
    const ry = size * (0.12 + rnd() * 0.1);
    const grd = g.createRadialGradient(cx + ox, cy + oy, 0, cx + ox, cy + oy, rx);
    const shade = rnd();
    const r = shade < 0.4 ? 75 : shade < 0.7 ? 95 : 115;
    const gg = shade < 0.4 ? 125 : shade < 0.7 ? 140 : 118;
    const bb = shade < 0.4 ? 48 : 55;
    grd.addColorStop(0, `rgba(${r},${gg},${bb},0.55)`);
    grd.addColorStop(0.55, `rgba(${r},${gg},${bb},0.22)`);
    grd.addColorStop(1, `rgba(${r},${gg},${bb},0)`);
    g.fillStyle = grd;
    g.beginPath();
    g.ellipse(cx + ox, cy + oy, rx, ry, rnd() * 0.4, 0, Math.PI * 2);
    g.fill();
  }
  // Short soft strokes only (no tall rectangle blades)
  g.lineCap = "round";
  for (let b = 0; b < 18; b++) {
    const x0 = cx + (rnd() - 0.5) * size * 0.45;
    const y0 = cy + size * 0.08;
    const h = size * (0.08 + rnd() * 0.14);
    g.strokeStyle = `rgba(${70 + rnd() * 50 | 0},${110 + rnd() * 40 | 0},${40 + rnd() * 25 | 0},${0.35 + rnd() * 0.35})`;
    g.lineWidth = 1.5 + rnd() * 2.5;
    g.beginPath();
    g.moveTo(x0, y0);
    g.quadraticCurveTo(x0 + (rnd() - 0.5) * 10, y0 - h * 0.5, x0 + (rnd() - 0.5) * 8, y0 - h);
    g.stroke();
  }
  const tex = new THREE.CanvasTexture(c);
  tex.colorSpace = THREE.SRGBColorSpace;
  return tex;
}

/** Soft circular dirt stamp with feathered alpha edge. */
function paintSoftDirtStamp(size = 256): THREE.CanvasTexture {
  const c = document.createElement("canvas");
  c.width = c.height = size;
  const g = c.getContext("2d")!;
  g.clearRect(0, 0, size, size);
  const cx = size / 2;
  const grd = g.createRadialGradient(cx, cx, size * 0.12, cx, cx, size * 0.48);
  grd.addColorStop(0, "rgba(170,130,80,0.85)");
  grd.addColorStop(0.45, "rgba(150,115,70,0.45)");
  grd.addColorStop(0.75, "rgba(140,105,65,0.15)");
  grd.addColorStop(1, "rgba(140,105,65,0)");
  g.fillStyle = grd;
  g.beginPath();
  g.arc(cx, cx, size * 0.48, 0, Math.PI * 2);
  g.fill();
  const tex = new THREE.CanvasTexture(c);
  tex.colorSpace = THREE.SRGBColorSpace;
  return tex;
}

function paintDirtAlbedo(size = 512): THREE.CanvasTexture {
  const c = document.createElement("canvas");
  c.width = c.height = size;
  const g = c.getContext("2d")!;
  g.fillStyle = "#b89568";
  g.fillRect(0, 0, size, size);
  const rnd = seedRng(44);
  for (let i = 0; i < 160; i++) {
    const x = rnd() * size;
    const y = rnd() * size;
    const r = 20 + rnd() * 70;
    const grd = g.createRadialGradient(x, y, 0, x, y, r);
    grd.addColorStop(0, `rgba(${140 + rnd() * 50 | 0},${100 + rnd() * 40 | 0},${55 + rnd() * 30 | 0},0.4)`);
    grd.addColorStop(1, "rgba(0,0,0,0)");
    g.fillStyle = grd;
    g.beginPath();
    g.ellipse(x, y, r, r * 0.7, rnd() * Math.PI, 0, Math.PI * 2);
    g.fill();
  }
  const tex = new THREE.CanvasTexture(c);
  tex.colorSpace = THREE.SRGBColorSpace;
  tex.wrapS = tex.wrapT = THREE.RepeatWrapping;
  return tex;
}

const meadowTex = paintMeadowAlbedo(1536);
meadowTex.repeat.set(1.6, 1.6);
const dirtTex = paintDirtAlbedo();
dirtTex.repeat.set(2, 2);
const softDirtStamp = paintSoftDirtStamp();

{
  // Large plane — NOT CircleGeometry (radial facets look Minecraft at grazing angles)
  const ground = new THREE.Mesh(
    new THREE.PlaneGeometry(120, 120, 1, 1),
    new THREE.MeshStandardMaterial({
      map: meadowTex,
      roughness: 1,
      metalness: 0,
    }),
  );
  ground.rotation.x = -Math.PI / 2;
  ground.receiveShadow = true;
  ground.name = "meadowGround";
  scene.add(ground);
}

/** Coherent grounded barn — walls meet pitched roof */
function buildCoherentBarn() {
  const barn = new THREE.Group();
  barn.name = "barn";
  const wood = mat(0x5a3a22, { rough: 0.88 });
  const siding = mat(0x4a3018, { rough: 0.9 });
  const shingle = mat(0x3a2818, { rough: 0.86 });
  const floor = mat(0x6e4a2e, { rough: 0.88 });
  const straw = mat(0xd4b060, { rough: 0.95 });
  const W = 11,
    D = 16,
    H = 4.6;
  const floorM = new THREE.Mesh(new THREE.BoxGeometry(W, 0.14, D), floor);
  floorM.position.y = 0.07;
  floorM.receiveShadow = true;
  barn.add(floorM);
  // Wood plank grain strips on aisle
  for (let i = 0; i < 14; i++) {
    const plank = new THREE.Mesh(
      new THREE.BoxGeometry(W - 0.6, 0.02, 0.55),
      mat(i % 2 === 0 ? 0x7a5638 : 0x6a4a2e, { rough: 0.9 }),
    );
    plank.position.set(0, 0.15, -D / 2 + 0.8 + i * 1.05);
    barn.add(plank);
  }
  const back = new THREE.Mesh(new THREE.BoxGeometry(W, H, 0.32), siding);
  back.position.set(0, H / 2, -D / 2);
  barn.add(back);
  for (const x of [-W / 2, W / 2]) {
    const wall = new THREE.Mesh(new THREE.BoxGeometry(0.32, H, D), siding);
    wall.position.set(x, H / 2, 0);
    barn.add(wall);
  }
  for (let row = 0; row < 5; row++) {
    const y = 0.55 + row * 0.85;
    const band = new THREE.Mesh(new THREE.BoxGeometry(W - 0.4, 0.18, 0.12), wood);
    band.position.set(0, y, -D / 2 + 0.2);
    barn.add(band);
  }
  const ceiling = new THREE.Mesh(new THREE.BoxGeometry(W - 0.2, 0.12, D - 0.2), mat(0x8a6a48, { rough: 0.88 }));
  ceiling.position.set(0, H - 0.05, 0);
  barn.add(ceiling);
  barn.add(new THREE.PointLight(0xffc878, 28, 16, 2).translateY(H - 0.5));
  barn.add(new THREE.PointLight(0xffb060, 20, 11, 1.8).translateY(2.4).translateX(-2.5));
  const roofL = new THREE.Mesh(new THREE.BoxGeometry(6.4, 0.28, D + 0.8), shingle);
  roofL.position.set(-2.55, H + 0.6, 0);
  roofL.rotation.z = 0.34;
  barn.add(roofL);
  const roofR = roofL.clone();
  roofR.position.x = 2.55;
  roofR.rotation.z = -0.34;
  barn.add(roofR);
  for (const z of [-D / 2, D / 2]) {
    const gable = new THREE.Mesh(new THREE.BoxGeometry(W - 0.2, 1.6, 0.28), siding);
    gable.position.set(0, H + 0.7, z);
    barn.add(gable);
  }
  for (const x of [-W / 2 + 0.25, W / 2 - 0.25]) {
    const post = new THREE.Mesh(new THREE.BoxGeometry(0.35, H, 0.35), wood);
    post.position.set(x, H / 2, D / 2);
    barn.add(post);
  }
  for (let i = 0; i < 4; i++) {
    const z = -5.5 + i * 3.2;
    const part = new THREE.Mesh(new THREE.BoxGeometry(3.8, 1.4, 0.14), wood);
    part.position.set(-2.8, 0.75, z);
    barn.add(part);
    const bed = new THREE.Mesh(new THREE.BoxGeometry(3.4, 0.08, 2.4), mat(0x5a3a22, { rough: 0.9 }));
    bed.position.set(-3.0, 0.16, z + 1.1);
    barn.add(bed);
    for (let f = 0; f < 48; f++) {
      const flake = new THREE.Mesh(new THREE.PlaneGeometry(0.08 + (f % 4) * 0.03, 0.4 + (f % 3) * 0.1), straw);
      flake.rotation.set(-Math.PI / 2 + (f % 5) * 0.08, f * 0.4, (f % 3) * 0.1);
      flake.position.set(-4.1 + (f % 6) * 0.28, 0.18 + (f % 5) * 0.03, z + 0.35 + Math.floor(f / 6) * 0.28);
      barn.add(flake);
    }
    const pile = new THREE.Mesh(new THREE.SphereGeometry(0.4, 12, 10), straw);
    pile.scale.set(1.4, 0.75, 1.15);
    pile.position.set(-4.2, 0.35, z + 0.6);
    barn.add(pile);
  }
  const god = new THREE.SpotLight(0xffd090, 55, 24, 0.55, 0.55, 1.1);
  god.position.set(0, H - 0.3, -D / 2 + 1.5);
  god.target.position.set(0, 0.5, 2);
  barn.add(god);
  barn.add(god.target);
  for (const z of [-5, -1.5, 2.5, 5]) {
    barn.add(new THREE.PointLight(0xffc878, 26, 14, 1.8).translateY(H - 0.7).translateZ(z));
  }
  barn.position.set(-10, 0, -6);
  scene.add(barn);
  return barn;
}

const horseRoot = new THREE.Group();
scene.add(horseRoot);

function denserMeadow() {
  const rnd = seedRng(42);
  const outdoor = new THREE.Group();
  outdoor.name = "outdoorFoliage";
  scene.add(outdoor);

  // Soft-edge dirt path — feathered alpha stamps only (never hard circles or cuboids)
  const pathGroup = new THREE.Group();
  pathGroup.name = "dirtPath";
  scene.add(pathGroup);
  const stampMat = new THREE.MeshBasicMaterial({
    map: softDirtStamp,
    transparent: true,
    depthWrite: false,
    opacity: 1,
  });
  for (let i = 0; i < 36; i++) {
    const t = i / 35;
    const x = -2 + t * 8;
    const z = -4 + t * 10;
    const stamp = new THREE.Mesh(new THREE.PlaneGeometry(2.2 + (i % 3) * 0.35, 2.0 + (i % 3) * 0.3), stampMat);
    stamp.rotation.x = -Math.PI / 2;
    stamp.position.set(x + (rnd() - 0.5) * 0.25, 0.014, z + (rnd() - 0.5) * 0.25);
    pathGroup.add(stamp);
  }

  // HARD BAN: no grass InstancedMesh / billboards / prism cards.
  // Meadow read comes only from painted albedo + soft dirt stamps.
  const blades = new THREE.Group();
  blades.name = "softGrassClumps";
  blades.visible = true;
  outdoor.add(blades);

  // Soft cloud lobes (painterly, not blown white)
  const cloudRig = new THREE.Group();
  scene.add(cloudRig);
  for (const [x, y, z, s] of [
    [6, 8.0, 3, 1.3],
    [11, 8.8, 0, 1.6],
    [16, 7.6, 5, 1.2],
    [8, 9.2, 7, 1.5],
    [20, 8.2, 1, 1.25],
    [-4, 9.0, 6, 1.35],
  ] as [number, number, number, number][]) {
    const g = new THREE.Group();
    for (const [ox, oy, oz, os] of [
      [0, 0, 0, 1],
      [0.7, 0.1, 0.2, 0.7],
      [-0.6, 0.05, -0.15, 0.65],
    ] as [number, number, number, number][]) {
      const p = new THREE.Mesh(
        new THREE.SphereGeometry(0.9 * os, 14, 10),
        new THREE.MeshStandardMaterial({
          color: 0xd0d8e4,
          transparent: true,
          opacity: 0.42,
          depthWrite: false,
          roughness: 1,
          emissive: 0xb8c4d0,
          emissiveIntensity: 0.06,
        }),
      );
      p.position.set(ox, oy, oz);
      g.add(p);
    }
    g.position.set(x, y, z);
    g.scale.set(s * 1.3, s * 0.55, s * 1.1);
    cloudRig.add(g);
  }
  return { outdoor, blades, cloudRig, pathGroup };
}

async function boot() {
  buildCoherentBarn();
  const { outdoor, blades, cloudRig, pathGroup } = denserMeadow();

  // Exact playable web horse + fashion rider
  const horse = new HorseModel("morgan_bay", "morgan", "western_brown");
  horse.update(0.016, {
    gait: "halt",
    lead: "left",
    speed: 0,
    turn: 0,
    jumpT: -1,
    swim: false,
    graze: false,
    move: "none",
  });

  const look = defaultLook("female");
  look.shirt = "plaid_red";
  look.pants = "jeans";
  look.shoes = "western";
  look.hair = "ponytail";
  look.hairColor = "brown";
  const avatar = new Avatar(dressFromLook(look));
  // Same mount attachment as Game.mount
  horse.seat.add(avatar.root);
  // Exact Game.mount offset; western pad sits above coat — lift a hair so torso clears barrel
  avatar.root.position.set(0, -avatar.hipY + 0.06, 0);
  avatar.root.rotation.set(0, 0, 0);
  avatar.update(0.05, { mode: "ride", gaitPhase: 0, gait: "halt", twoPoint: 0, lean: 0 });
  for (let i = 0; i < 30; i++) {
    avatar.update(0.05, { mode: "ride", gaitPhase: 0, gait: "halt", twoPoint: 0.15, lean: 0 });
  }

  // Matte-satin coat — kill plastic specular (keep Standard for vertex colors)
  horse.root.traverse((o) => {
    const mesh = o as THREE.Mesh;
    if (!mesh.isMesh) return;
    const mats = Array.isArray(mesh.material) ? mesh.material : [mesh.material];
    for (const mat of mats) {
      if (!mat) continue;
      const m = mat as THREE.MeshStandardMaterial;
      m.roughness = 0.95;
      m.metalness = 0;
      if ("clearcoat" in m) (m as THREE.MeshPhysicalMaterial).clearcoat = 0;
      if ("sheen" in m) (m as THREE.MeshPhysicalMaterial).sheen = 0;
      m.envMapIntensity = 0.05;
      m.needsUpdate = true;
    }
  });
  avatar.root.traverse((o) => {
    const m = (o as THREE.Mesh).material as THREE.MeshStandardMaterial | THREE.MeshStandardMaterial[] | undefined;
    if (!(o as THREE.Mesh).isMesh || !m) return;
    for (const mat of Array.isArray(m) ? m : [m]) {
      if (!mat) continue;
      mat.roughness = Math.max(mat.roughness ?? 0.55, 0.58);
      if ("clearcoat" in mat) (mat as THREE.MeshPhysicalMaterial).clearcoat = Math.min((mat as THREE.MeshPhysicalMaterial).clearcoat ?? 0, 0.04);
      mat.needsUpdate = true;
    }
  });

  horseRoot.add(horse.root);
  // Ground hooves (HorseModel scale can leave minY slightly negative)
  {
    const hb0 = new THREE.Box3().setFromObject(horse.root);
    horse.root.position.y -= hb0.min.y;
  }

  const hb = new THREE.Box3().setFromObject(horse.root);
  const rb = new THREE.Box3().setFromObject(avatar.root);
  const seatWorld = new THREE.Vector3();
  horse.seat.getWorldPosition(seatWorld);
  console.log(
    "[mount] " +
      JSON.stringify({
        webParity: true,
        seatWorldY: +seatWorld.y.toFixed(3),
        horseY: [+hb.min.y.toFixed(3), +hb.max.y.toFixed(3)],
        riderY: [+rb.min.y.toFixed(3), +rb.max.y.toFixed(3)],
        riderZ: [+rb.min.z.toFixed(3), +rb.max.z.toFixed(3)],
        footDrop: +(seatWorld.y - rb.min.y).toFixed(3),
        hipY: +avatar.hipY.toFixed(3),
      }),
  );

  // Expose for bake page
  (window as unknown as { __horse: HorseModel; __avatar: Avatar }).__horse = horse;
  (window as unknown as { __avatar: Avatar }).__avatar = avatar;

  // Contact darkening under hooves (soft AO disc — not a shadow cube)
  const contactAO = new THREE.Mesh(
    new THREE.CircleGeometry(0.95, 48),
    new THREE.MeshBasicMaterial({
      color: 0x2a2418,
      transparent: true,
      opacity: 0.32,
      depthWrite: false,
    }),
  );
  contactAO.rotation.x = -Math.PI / 2;
  contactAO.position.y = 0.018;
  contactAO.name = "hoofContactAO";
  horseRoot.add(contactAO);

  function placeCam() {
    if (view === "barn") {
      horseRoot.position.set(-10.0, 0, -5.0);
      horseRoot.rotation.y = Math.PI * 0.15;
      cam.position.set(-5.2, 1.55, -1.0);
      cam.lookAt(-10.0, 1.25, -5.0);
      cam.fov = 42;
      scene.fog = new THREE.Fog(0x8a6038, 10, 26);
      scene.background = new THREE.Color(0x4a3218);
      cloudRig.visible = false;
      blades.visible = false;
      outdoor.visible = false;
      pathGroup.visible = false;
      contactAO.visible = true;
    } else if (view === "ride") {
      horseRoot.position.set(2.0, 0, 4.5);
      horseRoot.rotation.y = 0.25;
      cam.position.set(4.6, 1.35, 7.4);
      cam.lookAt(1.9, 1.15, 4.4);
      cam.fov = 34;
      cloudRig.visible = true;
      pathGroup.visible = true;
    } else {
      horseRoot.position.set(2.0, 0, 5.0);
      horseRoot.rotation.y = 0.25;
      cam.position.set(4.6, 1.35, 7.8);
      cam.lookAt(1.9, 1.15, 4.9);
      cam.fov = 36;
      cloudRig.visible = true;
      pathGroup.visible = true;
    }
    cam.updateProjectionMatrix();
  }
  placeCam();

  renderer.setAnimationLoop(() => {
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
