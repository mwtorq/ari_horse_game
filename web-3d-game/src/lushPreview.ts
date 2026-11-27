/**
 * v12f full-frame realism proof — HorseModel + fashion Avatar + HT light + textured barn.
 * Photo turf from v12e retained. Capture via scripts/capture-ios3d-v12f.mjs.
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
// Horse Tales filmic — warm, slightly lifted midtones (not flat grey ranch)
renderer.toneMappingExposure = 1.05;
renderer.outputColorSpace = THREE.SRGBColorSpace;

const scene = new THREE.Scene();
{
  const skyMat = new THREE.ShaderMaterial({
    side: THREE.BackSide,
    depthWrite: false,
    fog: false,
    uniforms: {
      top: { value: new THREE.Color(0x3a6ab8) },
      horizon: { value: new THREE.Color(0xe8dcc0) },
      sunDir: { value: new THREE.Vector3(0.62, 0.58, 0.42).normalize() },
      sunColor: { value: new THREE.Color(0xffd9a0) },
    },
    vertexShader: `varying vec3 vDir; void main(){ vDir=normalize(position); gl_Position=projectionMatrix*modelViewMatrix*vec4(position,1.0); }`,
    fragmentShader: `
      uniform vec3 top, horizon, sunDir, sunColor; varying vec3 vDir;
      void main(){
        float h = clamp(vDir.y, -0.1, 1.0);
        vec3 col = mix(horizon, top, pow(smoothstep(-0.02, 0.55, h), 0.78));
        float sd = max(dot(normalize(vDir), normalize(sunDir)), 0.0);
        col += sunColor * (pow(sd, 90.0)*0.42 + pow(sd, 14.0)*0.18 + pow(sd, 2.5)*0.1);
        gl_FragColor = vec4(col, 1.0);
      }`,
  });
  scene.add(new THREE.Mesh(new THREE.SphereGeometry(220, 64, 32), skyMat));
}
scene.fog = new THREE.Fog(0xd0c8b0, 48, 115);

const cam = new THREE.PerspectiveCamera(40, innerWidth / innerHeight, 0.05, 250);

// Horse Tales cinematic daylight — warm golden key, soft cool fill, hair rim
scene.add(new THREE.HemisphereLight(0xffe8d0, 0x7a9060, 1.15));
scene.add(new THREE.AmbientLight(0xfff4e8, 0.38));
const key = new THREE.DirectionalLight(0xffd4a0, 1.15);
key.position.set(14, 18, 10);
key.castShadow = true;
key.shadow.mapSize.set(2048, 2048);
key.shadow.bias = -0.00025;
key.shadow.normalBias = 0.04;
key.shadow.radius = 12;
key.shadow.camera.left = key.shadow.camera.bottom = -24;
key.shadow.camera.right = key.shadow.camera.top = 24;
scene.add(key);
scene.add(new THREE.DirectionalLight(0xa8c0e0, 0.42).translateX(-14).translateY(12).translateZ(-8)); // cool fill
scene.add(new THREE.DirectionalLight(0xffc888, 0.35).translateX(2).translateY(4).translateZ(12)); // warm bounce
const rim = new THREE.DirectionalLight(0xe8f0ff, 0.45);
rim.position.set(-8, 10, -12);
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

/** Horse Tales barn — plank-mapped siding, board rhythm, rectangular hay (no toy spheres). */
function buildCoherentBarn() {
  const barn = new THREE.Group();
  barn.name = "barn";
  const woodMap = cloneTex(Textures.planks, 2.4, 1.2);
  const woodMapTall = cloneTex(Textures.planks, 1.2, 3.2);
  const shingleMap = cloneTex(Textures.shingles, 4, 3);
  const dirtMap = cloneTex(Textures.dirt, 5, 6);
  const wood = mat(0xb08458, { rough: 0.88, map: woodMap });
  const siding = mat(0xa84838, { rough: 0.82, map: cloneTex(Textures.wood, 5, 1.4) });
  const sidingIn = mat(0xd8b48c, { rough: 0.9, map: woodMapTall });
  const shingle = mat(0x6a5a4a, { rough: 0.9, map: shingleMap });
  const floor = mat(0xffffff, { rough: 0.96, map: dirtMap });
  const straw = mat(0xe0c47a, { rough: 0.98 });
  const trim = mat(0xf0e8d8, { rough: 0.72 });
  const batten = mat(0x8a3a2e, { rough: 0.85, map: cloneTex(Textures.wood, 1, 4) });
  const W = 11,
    D = 16,
    H = 4.6;
  const floorM = new THREE.Mesh(new THREE.BoxGeometry(W - 0.3, 0.12, D - 0.3), floor);
  floorM.position.y = 0.06;
  floorM.receiveShadow = true;
  barn.add(floorM);
  // Rubber aisle strip
  const aisle = new THREE.Mesh(new THREE.BoxGeometry(4.2, 0.04, D - 0.8), mat(0x5a5650, { rough: 0.94 }));
  aisle.position.set(0.4, 0.13, 0);
  aisle.receiveShadow = true;
  barn.add(aisle);
  // Outer shell
  const back = new THREE.Mesh(new THREE.BoxGeometry(W, H, 0.28), siding);
  back.position.set(0, H / 2, -D / 2);
  back.castShadow = true;
  barn.add(back);
  for (const x of [-W / 2, W / 2]) {
    const wall = new THREE.Mesh(new THREE.BoxGeometry(0.28, H, D), siding);
    wall.position.set(x, H / 2, 0);
    wall.castShadow = true;
    barn.add(wall);
    // Inner warm lining
    const inner = new THREE.Mesh(new THREE.BoxGeometry(0.06, H - 0.2, D - 0.4), sidingIn);
    inner.position.set(x + (x < 0 ? 0.2 : -0.2), H / 2, 0);
    barn.add(inner);
  }
  // Vertical board rhythm (reads as real barn siding, not flat slab)
  for (let i = 0; i < 22; i++) {
    const bx = -W / 2 + 0.45 + i * 0.48;
    const board = new THREE.Mesh(new THREE.BoxGeometry(0.12, H - 0.35, 0.06), batten);
    board.position.set(bx, H / 2 - 0.05, -D / 2 + 0.18);
    barn.add(board);
  }
  for (const side of [-1, 1]) {
    for (let i = 0; i < 28; i++) {
      const bz = -D / 2 + 0.55 + i * 0.55;
      const board = new THREE.Mesh(new THREE.BoxGeometry(0.06, H - 0.35, 0.12), batten);
      board.position.set(side * (W / 2 - 0.18), H / 2 - 0.05, bz);
      barn.add(board);
    }
  }
  // Beams / ceiling joists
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
  // Open front posts + lintel
  for (const x of [-W / 2 + 0.3, W / 2 - 0.3]) {
    const post = new THREE.Mesh(new THREE.BoxGeometry(0.38, H, 0.38), trim);
    post.position.set(x, H / 2, D / 2);
    post.castShadow = true;
    barn.add(post);
  }
  const lintel = new THREE.Mesh(new THREE.BoxGeometry(W - 0.4, 0.32, 0.38), trim);
  lintel.position.set(0, H - 0.1, D / 2);
  barn.add(lintel);
  // Stalls — partitions, rails, rectangular bales (HARD BAN: sphere hay toys)
  for (let i = 0; i < 4; i++) {
    const z = -5.2 + i * 3.15;
    const part = new THREE.Mesh(new THREE.BoxGeometry(3.6, 1.5, 0.12), wood);
    part.position.set(-2.85, 0.8, z);
    barn.add(part);
    const backWall = new THREE.Mesh(new THREE.BoxGeometry(0.12, 1.5, 2.3), mat(0x7a5636, { rough: 0.88, map: woodMap }));
    backWall.position.set(-4.55, 0.8, z + 1.0);
    barn.add(backWall);
    for (let b = 0; b < 5; b++) {
      const rail = new THREE.Mesh(new THREE.CylinderGeometry(0.035, 0.035, 1.85, 8), trim);
      rail.rotation.z = Math.PI / 2;
      rail.position.set(-1.2, 0.45 + b * 0.2, z + 1.0);
      barn.add(rail);
    }
    const bed = new THREE.Mesh(new THREE.BoxGeometry(3.2, 0.08, 2.2), mat(0x5a3a22, { rough: 0.94 }));
    bed.position.set(-3.05, 0.14, z + 1.0);
    barn.add(bed);
    // Dense straw bedding flakes
    for (let f = 0; f < 36; f++) {
      const flake = new THREE.Mesh(new THREE.BoxGeometry(0.06 + (f % 3) * 0.02, 0.02, 0.28 + (f % 4) * 0.05), straw);
      flake.rotation.set((f % 5) * 0.12, f * 0.37, (f % 3) * 0.15);
      flake.position.set(-4.2 + (f % 7) * 0.32, 0.2 + (f % 4) * 0.02, z + 0.35 + Math.floor(f / 7) * 0.32);
      barn.add(flake);
    }
    // Rectangular hay bales (stacked)
    for (let h = 0; h < 2; h++) {
      const bale = new THREE.Mesh(new THREE.BoxGeometry(0.85, 0.42, 0.5), straw);
      bale.position.set(-4.15, 0.35 + h * 0.44, z + 0.55 + h * 0.08);
      bale.rotation.y = (h % 2) * 0.12;
      bale.castShadow = true;
      barn.add(bale);
    }
    const trough = new THREE.Mesh(new THREE.BoxGeometry(0.65, 0.32, 0.45), wood);
    trough.position.set(-3.6, 0.28, z + 1.65);
    barn.add(trough);
  }
  // Loft floor + stacked bales
  const loft = new THREE.Mesh(new THREE.BoxGeometry(9.0, 0.14, 5.5), wood);
  loft.position.set(0, 3.55, -3.2);
  barn.add(loft);
  for (let i = 0; i < 6; i++) {
    const bale = new THREE.Mesh(new THREE.BoxGeometry(0.9, 0.48, 0.55), straw);
    bale.position.set((i % 3) * 1.15 - 1.15, 3.95, -3.0 + Math.floor(i / 3) * 1.05);
    barn.add(bale);
  }
  // Windows — soft warm glass
  for (const x of [-2.6, 2.6]) {
    const win = new THREE.Mesh(
      new THREE.PlaneGeometry(1.15, 0.95),
      new THREE.MeshStandardMaterial({
        color: 0xc8e0f0,
        transparent: true,
        opacity: 0.35,
        roughness: 0.2,
        metalness: 0.15,
        side: THREE.DoubleSide,
      }),
    );
    win.position.set(x, 3.15, -D / 2 + 0.16);
    barn.add(win);
  }
  // Warm HT amber interior glow
  barn.add(new THREE.PointLight(0xffc878, 55, 20, 1.6).translateY(H - 0.6).translateZ(1));
  barn.add(new THREE.PointLight(0xffb060, 38, 12, 1.5).translateY(2.5).translateX(-2.6).translateZ(-1));
  barn.add(new THREE.PointLight(0xffd090, 32, 11, 1.5).translateY(2.3).translateX(2.4).translateZ(2));
  const god = new THREE.SpotLight(0xffe2b0, 90, 28, 0.48, 0.55, 1.0);
  god.position.set(0, H - 0.2, -D / 2 + 1.2);
  god.target.position.set(0, 0.6, 2.5);
  barn.add(god);
  barn.add(god.target);
  for (const z of [-5, -1.5, 2.5, 5.5]) {
    barn.add(new THREE.PointLight(0xffd090, 28, 14, 1.55).translateY(H - 0.8).translateZ(z));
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
  // v12e/v12f: no Minecraft grass cards — photo turf carries ground. Soft organic tufts only at contact.

  // Soft organic meadow tufts near horse (curved alpha — NOT rectangular cards)
  {
    const tuftGeo = new THREE.PlaneGeometry(0.55, 0.42);
    for (let i = 0; i < 28; i++) {
      const tex = paintOrganicGrassTuft(192, 20 + i * 7);
      const m = new THREE.MeshLambertMaterial({
        map: tex,
        transparent: true,
        alphaTest: 0.28,
        depthWrite: false,
        side: THREE.DoubleSide,
      });
      const card = new THREE.Mesh(tuftGeo, m);
      const ang = rnd() * Math.PI * 2;
      const rad = 1.1 + rnd() * 3.8;
      card.position.set(2.0 + Math.cos(ang) * rad, 0.18, 5.0 + Math.sin(ang) * rad * 0.85);
      card.rotation.y = rnd() * Math.PI;
      blades.add(card);
      const card2 = card.clone();
      card2.rotation.y += Math.PI * 0.5;
      blades.add(card2);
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

  // Fashion cowgirl — denser hair, western day outfit (not cardboard flannel stick)
  const look = defaultLook("female");
  look.shirt = "suede_fringe";
  look.pants = "jeans";
  look.shoes = "cowboy_red";
  look.hair = "ponytail";
  look.hairColor = "brown";
  look.skin = "light";
  const avatar = new Avatar(dressFromLook(look));
  horse.seat.add(avatar.root);
  avatar.root.position.set(0, -avatar.hipY + 0.06, 0);
  avatar.root.rotation.set(0, 0, 0);
  avatar.update(0.05, { mode: "ride", gaitPhase: 0, gait: "halt", twoPoint: 0, lean: 0 });
  for (let i = 0; i < 30; i++) {
    avatar.update(0.05, { mode: "ride", gaitPhase: 0, gait: "halt", twoPoint: 0.18, lean: 0.04 });
  }

  // Organic matte coat — dapple grain + kill all plastic clearcoat/specular
  const dapple = cloneTex(Textures.coatDapple, 4.2, 3.6);
  horse.root.traverse((o) => {
    const mesh = o as THREE.Mesh;
    if (!mesh.isMesh) return;
    const mats = Array.isArray(mesh.material) ? mesh.material : [mesh.material];
    for (const raw of mats) {
      if (!raw) continue;
      const m = raw as THREE.MeshPhysicalMaterial;
      const name = (mesh.name || "").toLowerCase();
      const isCoat = name.includes("coat") || name.includes("body") || !!m.vertexColors;
      const isHair = name.includes("mane") || name.includes("tail") || name.includes("hair");
      m.roughness = isHair ? 0.94 : 0.98;
      m.metalness = 0;
      m.clearcoat = 0;
      m.clearcoatRoughness = 1;
      if ("sheen" in m) m.sheen = 0;
      if ("specularIntensity" in m) m.specularIntensity = 0.05;
      m.envMapIntensity = 0;
      if (isCoat && !m.map) {
        m.map = dapple;
        m.color.multiplyScalar(0.92); // keep bay warmth under dapple
      }
      m.needsUpdate = true;
    }
  });
  // Fashion cloth — fabric roughness, soft sheen only on leather accents
  avatar.root.traverse((o) => {
    const mesh = o as THREE.Mesh;
    if (!mesh.isMesh || !mesh.material) return;
    for (const raw of Array.isArray(mesh.material) ? mesh.material : [mesh.material]) {
      if (!raw) continue;
      const m = raw as THREE.MeshPhysicalMaterial;
      const n = (mesh.name || "").toLowerCase();
      const isSkin = n.includes("skin") || n.includes("face") || n.includes("hand");
      const isHair = n.includes("hair");
      const isLeather = n.includes("boot") || n.includes("belt") || n.includes("hat");
      if (isSkin) {
        m.roughness = Math.max(m.roughness ?? 0.55, 0.62);
        m.clearcoat = 0.06;
        m.envMapIntensity = 0.12;
      } else if (isHair) {
        m.roughness = 0.88;
        m.clearcoat = 0;
        m.envMapIntensity = 0.04;
      } else if (isLeather) {
        m.roughness = 0.7;
        m.clearcoat = 0.08;
        m.envMapIntensity = 0.1;
      } else {
        // cloth / shirt / jeans
        m.roughness = Math.max(m.roughness ?? 0.7, 0.82);
        m.clearcoat = 0;
        m.envMapIntensity = 0.04;
      }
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
        v12f: true,
        seatWorldY: +seatWorld.y.toFixed(3),
        horseY: [+hb.min.y.toFixed(3), +hb.max.y.toFixed(3)],
        riderY: [+rb.min.y.toFixed(3), +rb.max.y.toFixed(3)],
        riderZ: [+rb.min.z.toFixed(3), +rb.max.z.toFixed(3)],
        footDrop: +(seatWorld.y - rb.min.y).toFixed(3),
        hipY: +avatar.hipY.toFixed(3),
      }),
  );

  (window as unknown as { __horse: HorseModel; __avatar: Avatar }).__horse = horse;
  (window as unknown as { __avatar: Avatar }).__avatar = avatar;

  const contactAO = new THREE.Mesh(
    new THREE.PlaneGeometry(1.85, 2.9),
    new THREE.MeshBasicMaterial({
      map: horseContactAOTex,
      transparent: true,
      opacity: 1,
      depthWrite: false,
    }),
  );
  contactAO.rotation.x = -Math.PI / 2;
  contactAO.position.set(0, 0.016, 0.05);
  contactAO.name = "hoofContactAO";
  horseRoot.add(contactAO);
  horse.root.castShadow = true;
  horse.root.traverse((o) => {
    if ((o as THREE.Mesh).isMesh) (o as THREE.Mesh).castShadow = true;
  });
  avatar.root.traverse((o) => {
    if ((o as THREE.Mesh).isMesh) (o as THREE.Mesh).castShadow = true;
  });

  function placeCam() {
    // Full-frame compositions — horse + rider + ground + sky/barn (not cropped mid-barrel)
    if (view === "barn") {
      // Horse centered in aisle; camera in open front looking in (avoid wall clip)
      horseRoot.position.set(-9.6, 0, -3.5);
      horseRoot.rotation.y = Math.PI * 0.55;
      cam.position.set(-9.2, 1.85, 5.8);
      cam.lookAt(-9.6, 1.35, -3.2);
      cam.fov = 42;
      scene.fog = new THREE.Fog(0xb88858, 14, 36);
      scene.background = new THREE.Color(0x6a4428);
      cloudRig.visible = false;
      blades.visible = false;
      outdoor.visible = false;
      pathGroup.visible = false;
      contactAO.visible = true;
    } else if (view === "ride") {
      horseRoot.position.set(2.0, 0, 4.5);
      horseRoot.rotation.y = 0.35;
      cam.position.set(6.2, 2.35, 9.4);
      cam.lookAt(1.6, 1.15, 4.0);
      cam.fov = 36;
      cloudRig.visible = true;
      pathGroup.visible = true;
      blades.visible = true;
    } else {
      horseRoot.position.set(2.0, 0, 5.0);
      horseRoot.rotation.y = 0.4;
      cam.position.set(7.0, 2.55, 10.2);
      cam.lookAt(1.4, 1.2, 4.2);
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
