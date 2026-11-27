/**
 * v13 — web HorseModel + v11 fashion Avatar (plaid + helmet) hero.
 * Keep v12e dry photo turf. Soft HT light (form, not flat). Dense soft fluff.
 * Capture via scripts/capture-ios3d-v13.mjs — ship only if better than v11 + dry ground.
 */
import * as THREE from "three";
import { Avatar, dressFromLook } from "./game/avatar.ts";
import { HorseModel } from "./game/horseModel.ts";
import { defaultLook } from "./game/systems/appearance.ts";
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
// Soft Horse Tales — keep midtone form (not blown flat, not crushing key)
renderer.toneMappingExposure = 0.96;
renderer.outputColorSpace = THREE.SRGBColorSpace;

const scene = new THREE.Scene();
{
  const skyMat = new THREE.ShaderMaterial({
    side: THREE.BackSide,
    depthWrite: false,
    fog: false,
    uniforms: {
      // Soft painterly HT sky — muted blue aloft, warm haze horizon (no hard sun punch)
      top: { value: new THREE.Color(0x6a92c0) },
      horizon: { value: new THREE.Color(0xe8dfcc) },
      sunDir: { value: new THREE.Vector3(0.5, 0.72, 0.4).normalize() },
      sunColor: { value: new THREE.Color(0xffecd4) },
    },
    vertexShader: `varying vec3 vDir; void main(){ vDir=normalize(position); gl_Position=projectionMatrix*modelViewMatrix*vec4(position,1.0); }`,
    fragmentShader: `
      uniform vec3 top, horizon, sunDir, sunColor; varying vec3 vDir;
      void main(){
        float h = clamp(vDir.y, -0.1, 1.0);
        vec3 col = mix(horizon, top, pow(smoothstep(-0.05, 0.62, h), 0.92));
        float sd = max(dot(normalize(vDir), normalize(sunDir)), 0.0);
        // Soft glow only — no hard sun disc
        col += sunColor * (pow(sd, 48.0)*0.12 + pow(sd, 8.0)*0.08 + pow(sd, 2.0)*0.05);
        gl_FragColor = vec4(col, 1.0);
      }`,
  });
  scene.add(new THREE.Mesh(new THREE.SphereGeometry(220, 64, 32), skyMat));
}
scene.fog = new THREE.Fog(0xd4d8c8, 58, 118);

const cam = new THREE.PerspectiveCamera(40, innerWidth / innerHeight, 0.05, 250);

// Soft HT ranch daylight — warm key + cool fill + light rim (form without flattening)
scene.add(new THREE.HemisphereLight(0xfff0e0, 0x9aab70, 0.95));
scene.add(new THREE.AmbientLight(0xfff8ef, 0.36));
const key = new THREE.DirectionalLight(0xffe2bc, 0.88);
key.position.set(10, 16, 8);
key.castShadow = true;
key.shadow.mapSize.set(2048, 2048);
key.shadow.bias = -0.00025;
key.shadow.normalBias = 0.045;
key.shadow.radius = 22;
key.shadow.camera.left = key.shadow.camera.bottom = -22;
key.shadow.camera.right = key.shadow.camera.top = 22;
scene.add(key);
scene.add(new THREE.DirectionalLight(0xc4d4ec, 0.4).translateX(-12).translateY(10).translateZ(-6));
scene.add(new THREE.DirectionalLight(0xffd9a8, 0.28).translateX(4).translateY(6).translateZ(10));
const rim = new THREE.DirectionalLight(0xd8e8ff, 0.22);
rim.position.set(-6, 8, -10);
scene.add(rim);

function mat(color: number, opts: { rough?: number; map?: THREE.Texture } = {}) {
  return stdMat(color, { roughness: opts.rough ?? ROUGH.wood, metalness: 0, map: opts.map, envMapIntensity: 0.08 });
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

/** High-res meadow albedo — greens/yellows/browns + noise + clover/flower mottling (never flat fill). */
/** Dry matte meadow — olive/sage + brown grit (HARD BAN: glossy pond / wet green water). */
function paintMeadowAlbedo(size = 2048): THREE.CanvasTexture {
  const c = document.createElement("canvas");
  c.width = c.height = size;
  const g = c.getContext("2d")!;
  const rnd = seedRng(91);
  // Dry opaque turf base — muted olive, not lime pond
  const base = g.createLinearGradient(0, 0, size, size);
  base.addColorStop(0, "#4a6234");
  base.addColorStop(0.2, "#556c38");
  base.addColorStop(0.4, "#5e743c");
  base.addColorStop(0.6, "#516834");
  base.addColorStop(0.8, "#5a703a");
  base.addColorStop(1, "#475e30");
  g.fillStyle = base;
  g.fillRect(0, 0, size, size);
  // Dry patches — sage / ochre / dirt brown (no bright wet radials)
  for (let i = 0; i < 700; i++) {
    const x = rnd() * size;
    const y = rnd() * size;
    const r = 20 + rnd() * 90;
    const hue = rnd();
    const col =
      hue < 0.35
        ? `rgba(${55 + rnd() * 25 | 0},${75 + rnd() * 30 | 0},${35 + rnd() * 15 | 0},0.55)`
        : hue < 0.65
          ? `rgba(${70 + rnd() * 30 | 0},${85 + rnd() * 28 | 0},${40 + rnd() * 18 | 0},0.45)`
          : `rgba(${95 + rnd() * 35 | 0},${78 + rnd() * 25 | 0},${42 + rnd() * 18 | 0},0.42)`;
    g.fillStyle = col;
    g.beginPath();
    g.ellipse(x, y, r, r * (0.5 + rnd() * 0.55), rnd() * Math.PI, 0, Math.PI * 2);
    g.fill();
  }
  // Dense dry blade strokes — opaque grit, not soft wet sheen
  g.lineCap = "round";
  for (let i = 0; i < 32000; i++) {
    const x = rnd() * size;
    const y = rnd() * size;
    const h = 3 + rnd() * 9;
    const shade = rnd();
    const r = shade < 0.5 ? 48 + rnd() * 30 | 0 : 70 + rnd() * 35 | 0;
    const gg = shade < 0.5 ? 68 + rnd() * 35 | 0 : 90 + rnd() * 30 | 0;
    const b = 28 + rnd() * 22 | 0;
    g.strokeStyle = `rgba(${r},${gg},${b},${0.28 + rnd() * 0.4})`;
    g.lineWidth = 0.9 + rnd() * 2.2;
    g.beginPath();
    g.moveTo(x, y);
    g.quadraticCurveTo(x + (rnd() - 0.5) * 5, y - h * 0.5, x + (rnd() - 0.5) * 4, y - h);
    g.stroke();
  }
  // Dry soil grit
  for (let i = 0; i < 18000; i++) {
    g.fillStyle = `rgba(${80 + rnd() * 50 | 0},${65 + rnd() * 40 | 0},${35 + rnd() * 25 | 0},${0.08 + rnd() * 0.15})`;
    g.fillRect(rnd() * size, rnd() * size, 1 + rnd() * 2, 1);
  }
  // Clover — muted, not neon wet
  for (let i = 0; i < 500; i++) {
    const x = rnd() * size;
    const y = rnd() * size;
    for (let k = 0; k < 2 + (rnd() * 2) | 0; k++) {
      g.fillStyle = `rgba(${70 + rnd() * 30 | 0},${105 + rnd() * 30 | 0},${55 + rnd() * 20 | 0},${0.2 + rnd() * 0.2})`;
      g.beginPath();
      g.ellipse(x + (rnd() - 0.5) * 8, y + (rnd() - 0.5) * 8, 1.5 + rnd() * 2.5, 1.2 + rnd() * 2, rnd(), 0, Math.PI * 2);
      g.fill();
    }
  }
  // Soft dry flower dots (low chroma)
  for (let i = 0; i < 220; i++) {
    const x = rnd() * size;
    const y = rnd() * size;
    g.fillStyle = rnd() < 0.6 ? `rgba(230,220,170,${0.25 + rnd() * 0.25})` : `rgba(210,195,150,${0.2 + rnd() * 0.2})`;
    g.beginPath();
    g.arc(x, y, 1 + rnd() * 1.8, 0, Math.PI * 2);
    g.fill();
  }
  // Desaturate + slight darken — kill wet pond punch
  {
    const img = g.getImageData(0, 0, size, size);
    const d = img.data;
    for (let i = 0; i < d.length; i += 4) {
      const r = d[i], gg = d[i + 1], b = d[i + 2];
      const gray = 0.3 * r + 0.55 * gg + 0.15 * b;
      d[i] = Math.min(255, gray * 0.35 + r * 0.55);
      d[i + 1] = Math.min(255, gray * 0.25 + gg * 0.65);
      d[i + 2] = Math.min(255, gray * 0.4 + b * 0.45);
      // slight dry darken
      d[i] = (d[i] * 0.92) | 0;
      d[i + 1] = (d[i + 1] * 0.9) | 0;
      d[i + 2] = (d[i + 2] * 0.88) | 0;
    }
    g.putImageData(img, 0, 0);
  }
  const tex = new THREE.CanvasTexture(c);
  tex.colorSpace = THREE.SRGBColorSpace;
  tex.wrapS = tex.wrapT = THREE.RepeatWrapping;
  tex.anisotropy = 16;
  return tex;
}

/**
 * Organic grass tuft alpha — curved irregular blade fan.
 * HARD BAN: rectangular Minecraft cards / solid cuboid blades.
 */
function paintOrganicGrassTuft(size = 256, seed = 17): THREE.CanvasTexture {
  const c = document.createElement("canvas");
  c.width = c.height = size;
  const g = c.getContext("2d")!;
  g.clearRect(0, 0, size, size);
  const rnd = seedRng(seed);
  const cx = size * 0.5;
  const baseY = size * 0.92;
  // Soft root mound
  for (let i = 0; i < 4; i++) {
    const ox = (rnd() - 0.5) * size * 0.2;
    const rx = size * (0.22 + rnd() * 0.14);
    const ry = size * (0.08 + rnd() * 0.06);
    const grd = g.createRadialGradient(cx + ox, baseY, 0, cx + ox, baseY, rx);
    grd.addColorStop(0, `rgba(${70 + rnd() * 40 | 0},${115 + rnd() * 35 | 0},${40 + rnd() * 20 | 0},0.5)`);
    grd.addColorStop(1, "rgba(0,0,0,0)");
    g.fillStyle = grd;
    g.beginPath();
    g.ellipse(cx + ox, baseY - ry * 0.3, rx, ry, 0, 0, Math.PI * 2);
    g.fill();
  }
  // Curved organic blades (tapered stroke silhouettes)
  g.lineCap = "round";
  g.lineJoin = "round";
  for (let b = 0; b < 34; b++) {
    const lean = (rnd() - 0.5) * 1.15;
    const h = size * (0.28 + rnd() * 0.58);
    const x0 = cx + (rnd() - 0.5) * size * 0.42;
    const shade = rnd();
    const r = shade < 0.35 ? 60 : shade < 0.7 ? 85 : 110;
    const gg = shade < 0.35 ? 110 : shade < 0.7 ? 135 : 120;
    const bb = shade < 0.35 ? 40 : 52;
    g.strokeStyle = `rgba(${r},${gg},${bb},${0.4 + rnd() * 0.45})`;
    g.lineWidth = 1.2 + rnd() * 3.4;
    g.beginPath();
    g.moveTo(x0, baseY);
    const midX = x0 + lean * size * 0.12;
    const tipX = x0 + lean * size * 0.22 + (rnd() - 0.5) * 8;
    g.quadraticCurveTo(midX, baseY - h * 0.55, tipX, baseY - h);
    g.stroke();
    // Soft tip fade overlay
    if (rnd() > 0.45) {
      g.strokeStyle = `rgba(${r + 20},${gg + 15},${bb},${0.2 + rnd() * 0.25})`;
      g.lineWidth = 0.8 + rnd() * 1.5;
      g.beginPath();
      g.moveTo(midX, baseY - h * 0.4);
      g.quadraticCurveTo(tipX, baseY - h * 0.75, tipX + (rnd() - 0.5) * 4, baseY - h * 1.02);
      g.stroke();
    }
  }
  const tex = new THREE.CanvasTexture(c);
  tex.colorSpace = THREE.SRGBColorSpace;
  return tex;
}

/** Dense soft meadow carpet fluff — irregular oval mass + packed curved strokes (for flat placement). */
function paintMeadowCarpetFluff(size = 256, seed = 33): THREE.CanvasTexture {
  const c = document.createElement("canvas");
  c.width = c.height = size;
  const g = c.getContext("2d")!;
  g.clearRect(0, 0, size, size);
  const rnd = seedRng(seed);
  const cx = size * 0.5;
  const cy = size * 0.55;
  // Soft irregular mass
  for (let i = 0; i < 8; i++) {
    const ox = (rnd() - 0.5) * size * 0.35;
    const oy = (rnd() - 0.5) * size * 0.28;
    const rx = size * (0.22 + rnd() * 0.28);
    const ry = size * (0.16 + rnd() * 0.22);
    const grd = g.createRadialGradient(cx + ox, cy + oy, 0, cx + ox, cy + oy, Math.max(rx, ry));
    const r = 50 + rnd() * 35 | 0;
    const gg = 78 + rnd() * 35 | 0;
    const b = 32 + rnd() * 18 | 0;
    grd.addColorStop(0, `rgba(${r},${gg},${b},0.62)`);
    grd.addColorStop(0.55, `rgba(${r},${gg},${b},0.28)`);
    grd.addColorStop(1, `rgba(${r},${gg},${b},0)`);
    g.fillStyle = grd;
    g.beginPath();
    g.ellipse(cx + ox, cy + oy, rx, ry, rnd() * Math.PI, 0, Math.PI * 2);
    g.fill();
  }
  // Packed short curved strokes filling the oval
  g.lineCap = "round";
  for (let b = 0; b < 70; b++) {
    const x0 = cx + (rnd() - 0.5) * size * 0.7;
    const y0 = cy + (rnd() - 0.5) * size * 0.55;
    const h = size * (0.06 + rnd() * 0.16);
    g.strokeStyle = `rgba(${50 + rnd() * 60 | 0},${95 + rnd() * 55 | 0},${30 + rnd() * 30 | 0},${0.4 + rnd() * 0.45})`;
    g.lineWidth = 1.2 + rnd() * 2.8;
    g.beginPath();
    g.moveTo(x0, y0);
    g.quadraticCurveTo(x0 + (rnd() - 0.5) * 10, y0 - h * 0.5, x0 + (rnd() - 0.5) * 8, y0 - h);
    g.stroke();
  }
  const tex = new THREE.CanvasTexture(c);
  tex.colorSpace = THREE.SRGBColorSpace;
  return tex;
}

/** Irregular elongated dirt stamp — soft feathered edge into grass (NOT a hard circle). */
function paintFeatheredDirtStamp(size = 320): THREE.CanvasTexture {
  const c = document.createElement("canvas");
  c.width = c.height = size;
  const g = c.getContext("2d")!;
  g.clearRect(0, 0, size, size);
  const rnd = seedRng(63);
  const cx = size / 2;
  const cy = size / 2;
  // Irregular organic blob via many overlapping ellipses
  for (let i = 0; i < 28; i++) {
    const ang = (i / 28) * Math.PI * 2 + rnd() * 0.4;
    const dist = size * (0.04 + rnd() * 0.18);
    const x = cx + Math.cos(ang) * dist * (0.6 + rnd() * 0.8);
    const y = cy + Math.sin(ang) * dist * (0.45 + rnd() * 0.7);
    const rx = size * (0.22 + rnd() * 0.2);
    const ry = size * (0.14 + rnd() * 0.16);
    const grd = g.createRadialGradient(x, y, 0, x, y, Math.max(rx, ry));
    grd.addColorStop(0, `rgba(${155 + rnd() * 30 | 0},${115 + rnd() * 25 | 0},${65 + rnd() * 20 | 0},${0.55 + rnd() * 0.3})`);
    grd.addColorStop(0.55, `rgba(${145 + rnd() * 25 | 0},${108 + rnd() * 20 | 0},${60 + rnd() * 15 | 0},0.28)`);
    grd.addColorStop(1, "rgba(140,105,65,0)");
    g.fillStyle = grd;
    g.beginPath();
    g.ellipse(x, y, rx, ry, ang * 0.3, 0, Math.PI * 2);
    g.fill();
  }
  // Grain
  for (let i = 0; i < 400; i++) {
    g.fillStyle = `rgba(${120 + rnd() * 60 | 0},${90 + rnd() * 40 | 0},${50 + rnd() * 30 | 0},${0.08 + rnd() * 0.12})`;
    g.fillRect(cx + (rnd() - 0.5) * size * 0.7, cy + (rnd() - 0.5) * size * 0.55, 1 + rnd() * 2, 1);
  }
  const tex = new THREE.CanvasTexture(c);
  tex.colorSpace = THREE.SRGBColorSpace;
  return tex;
}

/** Horse-shaped contact AO from above — torso + neck taper + leg bars + hoof pads (not a blob). */
function paintHorseContactAO(size = 256): THREE.CanvasTexture {
  const c = document.createElement("canvas");
  c.width = c.height = size;
  const g = c.getContext("2d")!;
  g.clearRect(0, 0, size, size);
  const cx = size * 0.5;
  const cy = size * 0.52;
  const softEllipse = (x: number, y: number, rx: number, ry: number, a0: number, a1: number) => {
    const grd = g.createRadialGradient(x, y, 0, x, y, Math.max(rx, ry));
    grd.addColorStop(0, `rgba(14,11,7,${a0})`);
    grd.addColorStop(0.5, `rgba(14,11,7,${a1})`);
    grd.addColorStop(1, "rgba(14,11,7,0)");
    g.fillStyle = grd;
    g.beginPath();
    g.ellipse(x, y, rx, ry, 0, 0, Math.PI * 2);
    g.fill();
  };
  // Torso (elongated along Z / vertical in texture)
  softEllipse(cx, cy, size * 0.16, size * 0.28, 0.72, 0.32);
  // Neck / shoulder taper toward head (top of texture)
  softEllipse(cx, cy - size * 0.28, size * 0.1, size * 0.14, 0.55, 0.22);
  // Hip mass
  softEllipse(cx, cy + size * 0.22, size * 0.14, size * 0.12, 0.5, 0.2);
  // Leg bars connecting body to hooves
  for (const [fx, fz0, fz1] of [
    [-0.2, -0.12, -0.34],
    [0.2, -0.12, -0.34],
    [-0.18, 0.14, 0.36],
    [0.18, 0.14, 0.36],
  ] as [number, number, number][]) {
    for (let k = 0; k < 6; k++) {
      const t = k / 5;
      softEllipse(cx + fx * size, cy + (fz0 + (fz1 - fz0) * t) * size, size * 0.045, size * 0.05, 0.45, 0.15);
    }
  }
  // Hoof pads — distinct dark discs
  for (const [fx, fz] of [
    [-0.34, -0.4],
    [0.34, -0.4],
    [-0.32, 0.42],
    [0.32, 0.42],
  ] as [number, number][]) {
    softEllipse(cx + fx * size, cy + fz * size, size * 0.1, size * 0.075, 0.9, 0.35);
  }
  const tex = new THREE.CanvasTexture(c);
  tex.colorSpace = THREE.SRGBColorSpace;
  return tex;
}

function paintDirtAlbedo(size = 768): THREE.CanvasTexture {
  const c = document.createElement("canvas");
  c.width = c.height = size;
  const g = c.getContext("2d")!;
  g.fillStyle = "#a88858";
  g.fillRect(0, 0, size, size);
  const rnd = seedRng(44);
  for (let i = 0; i < 80; i++) {
    const x = rnd() * size;
    const y = rnd() * size;
    const r = 18 + rnd() * 90;
    const grd = g.createRadialGradient(x, y, 0, x, y, r);
    grd.addColorStop(0, `rgba(${130 + rnd() * 55 | 0},${95 + rnd() * 45 | 0},${50 + rnd() * 30 | 0},0.42)`);
    grd.addColorStop(1, "rgba(0,0,0,0)");
    g.fillStyle = grd;
    g.beginPath();
    g.ellipse(x, y, r, r * (0.55 + rnd() * 0.5), rnd() * Math.PI, 0, Math.PI * 2);
    g.fill();
  }
  for (let i = 0; i < 8000; i++) {
    g.fillStyle = `rgba(${100 + rnd() * 80 | 0},${75 + rnd() * 55 | 0},${40 + rnd() * 35 | 0},${0.04 + rnd() * 0.08})`;
    g.fillRect(rnd() * size, rnd() * size, 1, 1);
  }
  const tex = new THREE.CanvasTexture(c);
  tex.colorSpace = THREE.SRGBColorSpace;
  tex.wrapS = tex.wrapT = THREE.RepeatWrapping;
  return tex;
}

const horseContactAOTex = paintHorseContactAO();
const texLoader = new THREE.TextureLoader();

/** Load CC0 photoreal dry lawn — NOT procedural streaky paint (v12e hard ban). */
async function buildPhotoTurf() {
  const load = (url: string) =>
    new Promise<THREE.Texture>((resolve, reject) => {
      texLoader.load(url, resolve, undefined, reject);
    });
  const [grassMap, roughMap, dirtMap] = await Promise.all([
    load("/textures/turf/grass_dry_color.jpg"),
    load("/textures/turf/grass_roughness.jpg"),
    load("/textures/turf/dirt_color.jpg"),
  ]);
  for (const m of [grassMap, roughMap, dirtMap]) {
    m.colorSpace = m === roughMap ? THREE.NoColorSpace : THREE.SRGBColorSpace;
    m.wrapS = m.wrapT = THREE.RepeatWrapping;
    m.anisotropy = 16;
    m.needsUpdate = true;
  }
  // World UV: ~2K texels across ~12–14m → turf under horse, not a scrolling river
  grassMap.repeat.set(9, 9);
  roughMap.repeat.copy(grassMap.repeat);
  dirtMap.repeat.set(6, 6);

  // Fully opaque dry matte — Lambert = no specular (HARD BAN: wet/pond sheen)
  const dryTurf = (map: THREE.Texture, _rough?: THREE.Texture | number) =>
    new THREE.MeshLambertMaterial({
      map,
      color: 0xffffff,
      transparent: false,
      opacity: 1,
      depthWrite: true,
    });

  const ground = new THREE.Mesh(new THREE.PlaneGeometry(120, 120, 1, 1), dryTurf(grassMap, roughMap));
  ground.rotation.x = -Math.PI / 2;
  ground.receiveShadow = true;
  ground.name = "meadowGround";
  scene.add(ground);

  // Hero patch — higher texel density, same photo turf (opaque)
  const heroMap = grassMap.clone();
  heroMap.repeat.set(3.2, 3.2);
  heroMap.needsUpdate = true;
  const heroRough = roughMap.clone();
  heroRough.repeat.copy(heroMap.repeat);
  heroRough.needsUpdate = true;
  const hero = new THREE.Mesh(new THREE.PlaneGeometry(16, 16, 1, 1), dryTurf(heroMap, heroRough));
  hero.rotation.x = -Math.PI / 2;
  hero.position.set(2.2, 0.005, 5.0);
  hero.receiveShadow = true;
  hero.name = "meadowHeroPatch";
  scene.add(hero);

  (window as unknown as { __turfDirt: THREE.Texture }).__turfDirt = dirtMap;
  (window as unknown as { __turfReady: boolean }).__turfReady = true;
}

/** HT barn — real wood-grain planks (not orange boxes); dense straw volume. */
function buildCoherentBarn() {
  const barn = new THREE.Group();
  barn.name = "barn";
  const woodMap = cloneTex(Textures.planks, 2.8, 1.4);
  const woodMapTall = cloneTex(Textures.planks, 1.4, 3.6);
  const woodGrain = cloneTex(Textures.wood, 4.5, 1.6);
  const shingleMap = cloneTex(Textures.shingles, 4, 3);
  const dirtMap = cloneTex(Textures.dirt, 5, 6);
  // Weathered barn brown — HARD BAN orange toy slabs / terracotta punch
  const wood = mat(0x7a5a3e, { rough: 0.92, map: woodMap });
  const siding = mat(0x4a3220, { rough: 0.9, map: woodGrain });
  const sidingIn = mat(0x8a6e52, { rough: 0.94, map: woodMapTall });
  const shingle = mat(0x4a3e32, { rough: 0.94, map: shingleMap });
  const floor = mat(0xffffff, { rough: 0.96, map: dirtMap });
  const straw = mat(0xb89850, { rough: 0.99 });
  const strawLite = mat(0xc4a860, { rough: 0.99 });
  const trim = mat(0xc8bca8, { rough: 0.82, map: cloneTex(Textures.wood, 1.2, 1.2) });
  const batten = mat(0x3e2a18, { rough: 0.92, map: cloneTex(Textures.wood, 1, 4) });
  const W = 11,
    D = 16,
    H = 4.6;
  const floorM = new THREE.Mesh(new THREE.BoxGeometry(W - 0.3, 0.12, D - 0.3), floor);
  floorM.position.y = 0.06;
  floorM.receiveShadow = true;
  barn.add(floorM);
  const aisle = new THREE.Mesh(new THREE.BoxGeometry(4.2, 0.04, D - 0.8), mat(0x6a6460, { rough: 0.95 }));
  aisle.position.set(0.4, 0.13, 0);
  aisle.receiveShadow = true;
  barn.add(aisle);
  const back = new THREE.Mesh(new THREE.BoxGeometry(W, H, 0.28), siding);
  back.position.set(0, H / 2, -D / 2);
  back.castShadow = true;
  barn.add(back);
  for (const x of [-W / 2, W / 2]) {
    const wall = new THREE.Mesh(new THREE.BoxGeometry(0.28, H, D), siding);
    wall.position.set(x, H / 2, 0);
    wall.castShadow = true;
    barn.add(wall);
    const inner = new THREE.Mesh(new THREE.BoxGeometry(0.06, H - 0.2, D - 0.4), sidingIn);
    inner.position.set(x + (x < 0 ? 0.2 : -0.2), H / 2, 0);
    barn.add(inner);
  }
  // Dense vertical board rhythm with wood grain
  for (let i = 0; i < 24; i++) {
    const bx = -W / 2 + 0.4 + i * 0.44;
    const board = new THREE.Mesh(new THREE.BoxGeometry(0.11, H - 0.3, 0.05), batten);
    board.position.set(bx, H / 2 - 0.05, -D / 2 + 0.18);
    barn.add(board);
  }
  for (const side of [-1, 1]) {
    for (let i = 0; i < 30; i++) {
      const bz = -D / 2 + 0.5 + i * 0.52;
      const board = new THREE.Mesh(new THREE.BoxGeometry(0.05, H - 0.3, 0.11), batten);
      board.position.set(side * (W / 2 - 0.18), H / 2 - 0.05, bz);
      barn.add(board);
    }
  }
  for (let i = 0; i < 8; i++) {
    const beam = new THREE.Mesh(new THREE.BoxGeometry(W - 0.6, 0.18, 0.22), wood);
    beam.position.set(0, H - 0.35, -D / 2 + 1.2 + i * 1.8);
    barn.add(beam);
  }
  const roofL = new THREE.Mesh(new THREE.BoxGeometry(6.5, 0.26, D + 0.9), shingle);
  roofL.position.set(-2.55, H + 0.55, 0);
  roofL.rotation.z = 0.34;
  roofL.castShadow = true;
  barn.add(roofL);
  const roofR = roofL.clone();
  roofR.position.x = 2.55;
  roofR.rotation.z = -0.34;
  barn.add(roofR);
  const ridge = new THREE.Mesh(new THREE.BoxGeometry(0.35, 0.22, D + 1), wood);
  ridge.position.set(0, H + 1.1, 0);
  barn.add(ridge);
  for (const z of [-D / 2, D / 2]) {
    const gable = new THREE.Mesh(new THREE.BoxGeometry(W - 0.15, 1.55, 0.26), siding);
    gable.position.set(0, H + 0.65, z);
    barn.add(gable);
  }
  for (const x of [-W / 2 + 0.3, W / 2 - 0.3]) {
    const post = new THREE.Mesh(new THREE.BoxGeometry(0.38, H, 0.38), trim);
    post.position.set(x, H / 2, D / 2);
    post.castShadow = true;
    barn.add(post);
  }
  const lintel = new THREE.Mesh(new THREE.BoxGeometry(W - 0.4, 0.32, 0.38), trim);
  lintel.position.set(0, H - 0.1, D / 2);
  barn.add(lintel);

  /** Soft straw volume — thin tapered planes packed dense (not orange crate boxes). */
  const addStrawVolume = (cx: number, cy: number, cz: number, count: number, spread = 0.9) => {
    for (let f = 0; f < count; f++) {
      const len = 0.14 + (f % 6) * 0.03;
      const flake = new THREE.Mesh(
        new THREE.PlaneGeometry(0.018 + (f % 3) * 0.008, len),
        f % 3 === 0 ? strawLite : straw,
      );
      const ang = f * 0.53;
      const rr = ((f % 13) / 13) * 0.55 * spread;
      flake.rotation.set(-Math.PI / 2 + (f % 9) * 0.12 - 0.35, ang, (f % 7) * 0.25 - 0.4);
      flake.position.set(cx + Math.cos(ang) * rr, cy + ((f % 12) / 12) * 0.28 * spread, cz + Math.sin(ang) * rr * 0.9);
      barn.add(flake);
    }
  };

  for (let i = 0; i < 4; i++) {
    const z = -5.2 + i * 3.15;
    const part = new THREE.Mesh(new THREE.BoxGeometry(3.6, 1.5, 0.12), wood);
    part.position.set(-2.85, 0.8, z);
    barn.add(part);
    const backWall = new THREE.Mesh(new THREE.BoxGeometry(0.12, 1.5, 2.3), wood);
    backWall.position.set(-4.55, 0.8, z + 1.0);
    barn.add(backWall);
    for (let b = 0; b < 5; b++) {
      const rail = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.03, 1.85, 8), trim);
      rail.rotation.z = Math.PI / 2;
      rail.position.set(-1.2, 0.45 + b * 0.2, z + 1.0);
      barn.add(rail);
    }
    const bed = new THREE.Mesh(new THREE.BoxGeometry(3.2, 0.08, 2.2), mat(0x5a3a22, { rough: 0.95, map: dirtMap }));
    bed.position.set(-3.05, 0.14, z + 1.0);
    barn.add(bed);
    // Dense bedding carpet
    addStrawVolume(-3.2, 0.18, z + 1.0, 160, 1.4);
    // Soft piled straw mound (dense flake volume, not orange crate)
    addStrawVolume(-4.1, 0.2, z + 0.55, 220, 0.85);
    const trough = new THREE.Mesh(new THREE.BoxGeometry(0.65, 0.32, 0.45), wood);
    trough.position.set(-3.6, 0.28, z + 1.65);
    barn.add(trough);
  }
  const loft = new THREE.Mesh(new THREE.BoxGeometry(9.0, 0.14, 5.5), wood);
  loft.position.set(0, 3.55, -3.2);
  barn.add(loft);
  // Loft straw piles as flake volumes
  for (let i = 0; i < 4; i++) {
    addStrawVolume((i % 2) * 2.2 - 1.1, 3.7, -3.0 + Math.floor(i / 2) * 1.2, 180, 0.9);
  }
  for (const x of [-2.6, 2.6]) {
    const win = new THREE.Mesh(
      new THREE.PlaneGeometry(1.15, 0.95),
      new THREE.MeshStandardMaterial({
        color: 0xc8e0f0,
        transparent: true,
        opacity: 0.32,
        roughness: 0.25,
        metalness: 0.1,
        side: THREE.DoubleSide,
      }),
    );
    win.position.set(x, 3.15, -D / 2 + 0.16);
    barn.add(win);
  }
  // Richer soft HT amber interior — layered aisle + stall glow (warm, not blown orange)
  barn.add(new THREE.PointLight(0xffd8a8, 48, 20, 1.55).translateY(H - 0.55).translateZ(1.2));
  barn.add(new THREE.PointLight(0xffc878, 34, 12, 1.5).translateY(2.6).translateX(-2.8).translateZ(-1.2));
  barn.add(new THREE.PointLight(0xffd8a0, 30, 11, 1.5).translateY(2.4).translateX(2.6).translateZ(2.2));
  barn.add(new THREE.PointLight(0xffe0b8, 26, 10, 1.55).translateY(2.2).translateX(-1.5).translateZ(4));
  barn.add(new THREE.PointLight(0xffd4a0, 22, 9, 1.55).translateY(2.0).translateX(1.8).translateZ(-3.5));
  // Soft doorway fill from open south
  barn.add(new THREE.PointLight(0xffecd0, 38, 14, 1.4).translateY(2.8).translateZ(D / 2 - 1.5));
  const god = new THREE.SpotLight(0xffe8c8, 70, 28, 0.55, 0.7, 1.0);
  god.position.set(0, H - 0.15, -D / 2 + 1.0);
  god.target.position.set(0, 0.55, 2.8);
  barn.add(god);
  barn.add(god.target);
  // Second softer shaft down the aisle
  const god2 = new THREE.SpotLight(0xfff0d8, 40, 22, 0.65, 0.75, 1.1);
  god2.position.set(1.5, H - 0.4, D / 2 - 0.5);
  god2.target.position.set(-1, 0.4, -2);
  barn.add(god2);
  barn.add(god2.target);
  for (const z of [-5.5, -2.5, 0.5, 3.5, 6]) {
    barn.add(new THREE.PointLight(0xffd090, 24, 12, 1.55).translateY(H - 0.75).translateZ(z));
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

  // Photo dirt path — opaque dry dirt (no beige smear / no alpha water blend on turf)
  const pathGroup = new THREE.Group();
  pathGroup.name = "dirtPath";
  scene.add(pathGroup);
  {
    const dirtMap = (window as unknown as { __turfDirt?: THREE.Texture }).__turfDirt;
    if (dirtMap) {
      const dm = dirtMap.clone();
      dm.repeat.set(4, 1.2);
      dm.needsUpdate = true;
      const pathMat = new THREE.MeshStandardMaterial({
        map: dm,
        color: 0xffffff,
        roughness: 0.98,
        metalness: 0,
        envMapIntensity: 0,
        transparent: false,
        opacity: 1,
      });
      const ribbon = new THREE.Mesh(new THREE.PlaneGeometry(11, 1.4, 1, 1), pathMat);
      ribbon.rotation.x = -Math.PI / 2;
      ribbon.position.set(3.6, 0.012, 2.2);
      ribbon.rotation.z = -0.55;
      ribbon.receiveShadow = true;
      pathGroup.add(ribbon);
      // Soft shoulder blend: slightly wider darker dirt at lower Y — still opaque, just darker color
      const shoulder = new THREE.Mesh(
        new THREE.PlaneGeometry(11.6, 2.0, 1, 1),
        new THREE.MeshStandardMaterial({
          map: dm,
          color: 0xb8a070,
          roughness: 1,
          metalness: 0,
          envMapIntensity: 0,
          transparent: false,
        }),
      );
      shoulder.rotation.x = -Math.PI / 2;
      shoulder.position.set(3.6, 0.008, 2.2);
      shoulder.rotation.z = -0.55;
      shoulder.receiveShadow = true;
      pathGroup.add(shoulder);
    }
  }

  // Meadow detail: soft curved ribbon tufts + flowers (HARD BAN: rectangular cards / green sticker circles)
  const blades = new THREE.Group();
  blades.name = "softGrassClumps";
  blades.visible = true;
  outdoor.add(blades);
  // Dense soft meadow — carpet-first (HARD BAN: sparse vertical billboards / Minecraft cards)
  {
    // Packed ground carpet under/around horse — primary meadow read
    const carpetGeo = new THREE.PlaneGeometry(0.95, 0.78);
    for (let i = 0; i < 140; i++) {
      const tex = paintMeadowCarpetFluff(192, 33 + i * 7);
      const m = new THREE.MeshLambertMaterial({
        map: tex,
        transparent: true,
        alphaTest: 0.18,
        depthWrite: false,
        side: THREE.DoubleSide,
        color: 0x9aab70,
      });
      const fluff = new THREE.Mesh(carpetGeo, m);
      fluff.rotation.x = -Math.PI / 2;
      // Grid-ish jitter pack so density reads continuous, not sparse dots
      const gx = (i % 12) - 5.5;
      const gz = Math.floor(i / 12) - 5.5;
      fluff.position.set(
        2.0 + gx * 0.55 + (rnd() - 0.5) * 0.35,
        0.01 + rnd() * 0.01,
        5.0 + gz * 0.5 + (rnd() - 0.5) * 0.3,
      );
      fluff.rotation.z = rnd() * Math.PI;
      fluff.scale.set(0.85 + rnd() * 0.55, 0.85 + rnd() * 0.55, 1);
      blades.add(fluff);
    }
    // Outer ring carpet for depth
    for (let i = 0; i < 60; i++) {
      const tex = paintMeadowCarpetFluff(160, 200 + i * 11);
      const m = new THREE.MeshLambertMaterial({
        map: tex,
        transparent: true,
        alphaTest: 0.2,
        depthWrite: false,
        side: THREE.DoubleSide,
        color: 0x8a9a62,
      });
      const fluff = new THREE.Mesh(carpetGeo, m);
      fluff.rotation.x = -Math.PI / 2;
      const ang = rnd() * Math.PI * 2;
      const rad = 4.2 + rnd() * 3.8;
      fluff.position.set(2.0 + Math.cos(ang) * rad, 0.011, 5.0 + Math.sin(ang) * rad * 0.9);
      fluff.rotation.z = rnd() * Math.PI;
      fluff.scale.setScalar(1.0 + rnd() * 0.6);
      blades.add(fluff);
    }
    // Few short soft tufts only (not sparse tall billboards)
    const tuftGeo = new THREE.PlaneGeometry(0.32, 0.22);
    for (let i = 0; i < 36; i++) {
      const tex = paintOrganicGrassTuft(160, 19 + i * 6);
      const m = new THREE.MeshLambertMaterial({
        map: tex,
        transparent: true,
        alphaTest: 0.32,
        depthWrite: false,
        side: THREE.DoubleSide,
        color: 0xa0b078,
      });
      const card = new THREE.Mesh(tuftGeo, m);
      const ang = rnd() * Math.PI * 2;
      const rad = 0.7 + rnd() * 3.2;
      card.position.set(2.0 + Math.cos(ang) * rad, 0.1 + rnd() * 0.04, 5.0 + Math.sin(ang) * rad * 0.9);
      card.rotation.y = rnd() * Math.PI;
      card.scale.setScalar(0.55 + rnd() * 0.35);
      blades.add(card);
    }
  }

  // Fence ring for full-frame ranch depth
  const fenceMat = mat(0x8a6a48, { rough: 0.9, map: cloneTex(Textures.wood, 1, 2) });
  const fence = new THREE.Group();
  fence.name = "pastureFence";
  outdoor.add(fence);
  for (let i = 0; i < 16; i++) {
    const a = (i / 16) * Math.PI * 2;
    const r = 11.5;
    const px = 2.0 + Math.cos(a) * r;
    const pz = 4.5 + Math.sin(a) * r;
    const post = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.1, 1.15, 8), fenceMat);
    post.position.set(px, 0.55, pz);
    post.castShadow = true;
    fence.add(post);
    const a2 = ((i + 1) / 16) * Math.PI * 2;
    const px2 = 2.0 + Math.cos(a2) * r;
    const pz2 = 4.5 + Math.sin(a2) * r;
    for (const hy of [0.35, 0.7]) {
      const rail = new THREE.Mesh(new THREE.BoxGeometry(0.08, 0.07, r * 0.42), fenceMat);
      rail.position.set((px + px2) / 2, hy, (pz + pz2) / 2);
      rail.lookAt(px2, hy, pz2);
      fence.add(rail);
    }
  }

  // Soft distant tree masses (painterly canopy, not sticks)
  const canopy = mat(0x5a7840, { rough: 0.95 });
  const bark = mat(0x5a3a22, { rough: 0.9 });
  for (const [tx, tz, s] of [
    [14, -2, 1.4],
    [18, 6, 1.7],
    [-6, 14, 1.5],
    [12, 16, 1.3],
    [-14, 8, 1.6],
    [22, 2, 1.2],
  ] as [number, number, number][]) {
    const tree = new THREE.Group();
    const trunk = new THREE.Mesh(new THREE.CylinderGeometry(0.12 * s, 0.18 * s, 1.6 * s, 8), bark);
    trunk.position.y = 0.8 * s;
    trunk.castShadow = true;
    tree.add(trunk);
    for (const [ox, oy, oz, os] of [
      [0, 2.0, 0, 1],
      [0.55, 1.7, 0.2, 0.72],
      [-0.5, 1.75, -0.15, 0.68],
      [0.15, 2.45, 0.1, 0.55],
    ] as [number, number, number, number][]) {
      const lobe = new THREE.Mesh(new THREE.SphereGeometry(0.85 * os * s, 12, 10), canopy);
      lobe.position.set(ox * s, oy * s, oz * s);
      lobe.scale.set(1.15, 0.85, 1.1);
      lobe.castShadow = true;
      tree.add(lobe);
    }
    tree.position.set(tx, 0, tz);
    outdoor.add(tree);
  }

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
          color: 0xd8dce8,
          transparent: true,
          opacity: 0.48,
          depthWrite: false,
          roughness: 1,
          emissive: 0xc0c8d4,
          emissiveIntensity: 0.08,
        }),
      );
      p.position.set(ox, oy, oz);
      g.add(p);
    }
    g.position.set(x, y, z);
    g.scale.set(s * 1.3, s * 0.55, s * 1.1);
    cloudRig.add(g);
  }
  return { outdoor, blades, cloudRig, pathGroup, fence };
}

async function boot() {
  await buildPhotoTurf();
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

  // v11 fashion hero — red plaid + jeans + western boots + ride helmet (Game.mount parity)
  // HARD BAN: placeholder cowgirl / suede dolls
  const look = defaultLook("female");
  look.shirt = "plaid_red";
  look.pants = "jeans";
  look.shoes = "western";
  look.hair = "ponytail";
  look.hairColor = "brown";
  look.skin = "light";
  const avatar = new Avatar(dressFromLook(look));
  // Same as Game.ts ride — navy helmet covers mannequin face read
  avatar.setHelmet(true, 0x1e2a48);
  horse.seat.add(avatar.root);
  avatar.root.position.set(0, -avatar.hipY + 0.06, 0);
  avatar.root.rotation.set(0, 0, 0);
  avatar.update(0.05, { mode: "ride", gaitPhase: 0, gait: "halt", twoPoint: 0, lean: 0 });
  for (let i = 0; i < 30; i++) {
    avatar.update(0.05, { mode: "ride", gaitPhase: 0, gait: "halt", twoPoint: 0.15, lean: 0 });
  }

  // Matte organic coat verify — roughness 1, zero clearcoat/env/specular (HARD BAN: plastic sheen)
  const dapple = cloneTex(Textures.coatDapple, 3.8, 3.2);
  let coatMats = 0;
  horse.root.traverse((o) => {
    const mesh = o as THREE.Mesh;
    if (!mesh.isMesh) return;
    const mats = Array.isArray(mesh.material) ? mesh.material : [mesh.material];
    for (const raw of mats) {
      if (!raw) continue;
      const m = raw as THREE.MeshPhysicalMaterial;
      const name = (mesh.name || o.name || "").toLowerCase();
      const isHair = name.includes("mane") || name.includes("tail") || name.includes("forelock") || name.includes("hair");
      const isEye = name.includes("eye") || name.includes("iris") || name.includes("pupil");
      if (isEye) continue;
      m.roughness = 1;
      m.metalness = 0;
      m.clearcoat = 0;
      m.clearcoatRoughness = 1;
      if ("sheen" in m) m.sheen = 0;
      if ("specularIntensity" in m) m.specularIntensity = 0;
      m.envMapIntensity = 0;
      if (isHair) {
        m.side = THREE.DoubleSide;
        m.polygonOffset = true;
        m.polygonOffsetFactor = 1;
        m.polygonOffsetUnits = 1;
      } else {
        // Coat body — always carry soft dapple grain under bay color
        if (!m.map) m.map = dapple;
        coatMats++;
      }
      m.needsUpdate = true;
    }
  });
  console.log("[coat] matteVerified roughness=1 clearcoat=0 coatParts=" + coatMats);
  // Fashion cloth — keep plaid readable; soft vinyl skin under helmet
  avatar.root.traverse((o) => {
    const mesh = o as THREE.Mesh;
    if (!mesh.isMesh || !mesh.material) return;
    for (const raw of Array.isArray(mesh.material) ? mesh.material : [mesh.material]) {
      if (!raw) continue;
      const m = raw as THREE.MeshPhysicalMaterial;
      m.roughness = Math.max(m.roughness ?? 0.55, 0.72);
      if ("clearcoat" in m) m.clearcoat = Math.min(m.clearcoat ?? 0, 0.04);
      m.envMapIntensity = 0.06;
      m.needsUpdate = true;
    }
  });

  horseRoot.add(horse.root);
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
        v13: true,
        plaidHelmet: true,
        seatWorldY: +seatWorld.y.toFixed(3),
        horseY: [+hb.min.y.toFixed(3), +hb.max.y.toFixed(3)],
        riderY: [+rb.min.y.toFixed(3), +rb.max.y.toFixed(3)],
        footDrop: +(seatWorld.y - rb.min.y).toFixed(3),
        hipY: +avatar.hipY.toFixed(3),
      }),
  );

  (window as unknown as { __horse: HorseModel; __avatar: Avatar }).__horse = horse;
  (window as unknown as { __avatar: Avatar }).__avatar = avatar;

  // Soft horse-shaped contact AO — low opacity (HARD BAN: dark blob stamps)
  const contactAO = new THREE.Mesh(
    new THREE.PlaneGeometry(1.7, 2.6),
    new THREE.MeshBasicMaterial({
      map: horseContactAOTex,
      transparent: true,
      opacity: 0.28,
      depthWrite: false,
    }),
  );
  contactAO.rotation.x = -Math.PI / 2;
  contactAO.position.set(0, 0.014, 0.04);
  contactAO.name = "hoofContactAO";
  horseRoot.add(contactAO);
  horse.root.castShadow = true;
  horse.root.traverse((o) => {
    if ((o as THREE.Mesh).isMesh) {
      (o as THREE.Mesh).castShadow = true;
      (o as THREE.Mesh).receiveShadow = true;
    }
  });
  avatar.root.traverse((o) => {
    if ((o as THREE.Mesh).isMesh) (o as THREE.Mesh).castShadow = true;
  });

  function placeCam() {
    // Hero framing closer to v11 — horse readable, dry turf + fluff visible
    if (view === "barn") {
      horseRoot.position.set(-9.6, 0, -3.5);
      horseRoot.rotation.y = Math.PI * 0.45;
      cam.position.set(-6.4, 1.75, 2.8);
      cam.lookAt(-9.4, 1.3, -3.2);
      cam.fov = 40;
      scene.fog = new THREE.Fog(0xa88868, 12, 32);
      scene.background = new THREE.Color(0x5a4028);
      cloudRig.visible = false;
      blades.visible = false;
      outdoor.visible = false;
      pathGroup.visible = false;
      contactAO.visible = true;
    } else if (view === "ride") {
      horseRoot.position.set(2.0, 0, 4.5);
      horseRoot.rotation.y = 0.28;
      cam.position.set(5.2, 2.15, 8.0);
      cam.lookAt(1.8, 1.05, 4.2);
      cam.fov = 36;
      cloudRig.visible = true;
      pathGroup.visible = true;
      blades.visible = true;
    } else {
      horseRoot.position.set(2.0, 0, 5.0);
      horseRoot.rotation.y = 0.3;
      cam.position.set(5.4, 2.25, 8.4);
      cam.lookAt(1.8, 1.0, 4.6);
      cam.fov = 38;
      cloudRig.visible = true;
      pathGroup.visible = true;
      blades.visible = true;
    }
    cam.updateProjectionMatrix();
  }
  placeCam();

  renderer.setAnimationLoop(() => {
    renderer.render(scene, cam);
  });
  (window as unknown as { __ready: boolean; __scene: THREE.Scene }).__ready = true;
  (window as unknown as { __scene: THREE.Scene }).__scene = scene;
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
