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
renderer.toneMappingExposure = 0.92;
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
scene.fog = new THREE.Fog(0xc8d2bc, 62, 120);

const cam = new THREE.PerspectiveCamera(40, innerWidth / innerHeight, 0.05, 250);

// Painterly Horse Tales daylight — warm key soft, cool fill, rim; no specular punch
scene.add(new THREE.HemisphereLight(0xfff0e0, 0x9aab70, 1.35));
scene.add(new THREE.AmbientLight(0xfff8ef, 0.62));
const key = new THREE.DirectionalLight(0xffe2bc, 0.28);
key.position.set(10, 16, 8);
key.castShadow = true;
key.shadow.mapSize.set(2048, 2048);
key.shadow.bias = -0.00025;
key.shadow.normalBias = 0.04;
key.shadow.radius = 18;
key.shadow.camera.left = key.shadow.camera.bottom = -22;
key.shadow.camera.right = key.shadow.camera.top = 22;
scene.add(key);
scene.add(new THREE.DirectionalLight(0xc4d4ec, 0.48).translateX(-12).translateY(10).translateZ(-6)); // cool fill
scene.add(new THREE.DirectionalLight(0xffd9a8, 0.22).translateX(4).translateY(6).translateZ(10)); // warm bounce
const rim = new THREE.DirectionalLight(0xd8e8ff, 0.2);
rim.position.set(-6, 8, -10);
scene.add(rim);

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
  for (let i = 0; i < 280; i++) {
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

const meadowTex = paintMeadowAlbedo(2048);
// World tiling: high texel density so meadow doesn't crush to blur at ranch distance
meadowTex.repeat.set(11, 11);
meadowTex.needsUpdate = true;
const meadowHeroTex = paintMeadowAlbedo(2048);
// Hero patch under horse: ~2048 texels across ~16m → detail reads in pasture/ride stills
meadowHeroTex.repeat.set(4.2, 4.2);
meadowHeroTex.offset.set(0.2, 0.15);
meadowHeroTex.needsUpdate = true;
const dirtTex = paintDirtAlbedo();
dirtTex.repeat.set(4.5, 4.5);
dirtTex.needsUpdate = true;
const horseContactAOTex = paintHorseContactAO();

{
  // Dry matte turf — roughness 1, no env (HARD BAN: glossy pond / green water)
  const dryTurf = (map: THREE.Texture) =>
    new THREE.MeshStandardMaterial({
      map,
      color: 0xffffff,
      roughness: 1,
      metalness: 0,
      envMapIntensity: 0,
      flatShading: false,
    });
  // Large plane — NOT CircleGeometry (radial facets look Minecraft at grazing angles)
  const ground = new THREE.Mesh(new THREE.PlaneGeometry(120, 120, 1, 1), dryTurf(meadowTex));
  ground.rotation.x = -Math.PI / 2;
  ground.receiveShadow = true;
  ground.name = "meadowGround";
  scene.add(ground);
  // Near-camera hero meadow — opaque dry turf
  const hero = new THREE.Mesh(new THREE.PlaneGeometry(14, 14, 1, 1), dryTurf(meadowHeroTex));
  hero.rotation.x = -Math.PI / 2;
  hero.position.set(2.2, 0.006, 5.0);
  hero.receiveShadow = true;
  hero.name = "meadowHeroPatch";
  scene.add(hero);
  // Ultra-near foreground strip
  const foreTex = meadowHeroTex.clone();
  foreTex.repeat.set(5.5, 5.5);
  foreTex.needsUpdate = true;
  const fore = new THREE.Mesh(new THREE.PlaneGeometry(8, 6, 1, 1), dryTurf(foreTex));
  fore.rotation.x = -Math.PI / 2;
  fore.position.set(3.2, 0.009, 6.6);
  fore.receiveShadow = true;
  fore.name = "meadowForePatch";
  scene.add(fore);
}

/** Coherent grounded barn — walls meet pitched roof */
function buildCoherentBarn() {
  const barn = new THREE.Group();
  barn.name = "barn";
  const wood = mat(0x6a4528, { rough: 0.9 });
  const siding = mat(0x5a3820, { rough: 0.92 });
  const shingle = mat(0x4a3220, { rough: 0.88 });
  const floor = mat(0x8a5a35, { rough: 0.9 });
  const straw = mat(0xe0bc68, { rough: 0.96 });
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
  barn.add(new THREE.PointLight(0xffd090, 38, 18, 1.8).translateY(H - 0.5));
  barn.add(new THREE.PointLight(0xffb868, 28, 12, 1.6).translateY(2.4).translateX(-2.5));
  barn.add(new THREE.PointLight(0xffc878, 22, 10, 1.7).translateY(2.2).translateX(2.2));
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
  const god = new THREE.SpotLight(0xffe0a8, 72, 26, 0.5, 0.6, 1.0);
  god.position.set(0, H - 0.3, -D / 2 + 1.5);
  god.target.position.set(0, 0.5, 2);
  barn.add(god);
  barn.add(god.target);
  for (const z of [-5, -1.5, 2.5, 5]) {
    barn.add(new THREE.PointLight(0xffd090, 34, 15, 1.6).translateY(H - 0.7).translateZ(z));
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

  // Soft-edge dirt path — packed brown grit ribbon (HARD BAN: beige smear / hard circle)
  const pathGroup = new THREE.Group();
  pathGroup.name = "dirtPath";
  scene.add(pathGroup);
  {
    const pathCanvas = document.createElement("canvas");
    pathCanvas.width = 1024;
    pathCanvas.height = 256;
    const pg = pathCanvas.getContext("2d")!;
    pg.clearRect(0, 0, 1024, 256);
    const pr = seedRng(88);
    // Packed darker core (ochre-brown, not washed beige)
    for (let i = 0; i < 220; i++) {
      const x = 36 + (i / 159) * 952;
      const y = 128 + Math.sin(i * 0.4) * 10 + (pr() - 0.5) * 12;
      const rx = 14 + pr() * 10;
      const ry = 36 + pr() * 22;
      const grd = pg.createRadialGradient(x, y, 0, x, y, Math.max(rx, ry));
      grd.addColorStop(0, `rgba(${78 + pr() * 18 | 0},${55 + pr() * 14 | 0},${32 + pr() * 10 | 0},0.99)`);
      grd.addColorStop(0.35, `rgba(${92 + pr() * 18 | 0},${65 + pr() * 14 | 0},${36 + pr() * 10 | 0},0.9)`);
      grd.addColorStop(0.65, `rgba(${125 + pr() * 20 | 0},${90 + pr() * 16 | 0},${48 + pr() * 12 | 0},0.4)`);
      grd.addColorStop(1, "rgba(100,72,40,0)");
      pg.fillStyle = grd;
      pg.beginPath();
      pg.ellipse(x, y, rx, ry, (pr() - 0.5) * 0.4, 0, Math.PI * 2);
      pg.fill();
    }
    // Dense grit / pebbles / dry grass flecks
    for (let i = 0; i < 14000; i++) {
      const x = 40 + pr() * 940;
      const y = 50 + pr() * 160;
      const dark = pr() > 0.55;
      pg.fillStyle = dark
        ? `rgba(${55 + pr() * 40 | 0},${40 + pr() * 30 | 0},${25 + pr() * 20 | 0},${0.35 + pr() * 0.4})`
        : `rgba(${130 + pr() * 40 | 0},${100 + pr() * 30 | 0},${55 + pr() * 25 | 0},${0.25 + pr() * 0.3})`;
      pg.beginPath();
      pg.ellipse(x, y, 0.6 + pr() * 2.0, 0.4 + pr() * 1.2, pr(), 0, Math.PI * 2);
      pg.fill();
    }
    const pathTex = new THREE.CanvasTexture(pathCanvas);
    pathTex.colorSpace = THREE.SRGBColorSpace;
    const pathMat = new THREE.MeshStandardMaterial({
      map: pathTex,
      transparent: true,
      depthWrite: false,
      roughness: 1,
      metalness: 0,
      envMapIntensity: 0,
    });
    // Narrower ribbon — path, not a wide smear under the horse
    const ribbon = new THREE.Mesh(new THREE.PlaneGeometry(11, 1.55, 1, 1), pathMat);
    ribbon.rotation.x = -Math.PI / 2;
    ribbon.position.set(3.6, 0.014, 2.2);
    ribbon.rotation.z = -0.55;
    pathGroup.add(ribbon);
  }

  // Meadow detail: soft curved ribbon tufts + flowers (HARD BAN: rectangular cards / green sticker circles)
  const blades = new THREE.Group();
  blades.name = "softGrassClumps";
  blades.visible = true;
  outdoor.add(blades);
  // Dense soft organic carpet fluff — overlapping flat irregular patches (HARD BAN: upright Minecraft cards)
  const carpetMats = [33, 51, 77, 99, 121].map(
    (seed) =>
      new THREE.MeshBasicMaterial({
        map: paintMeadowCarpetFluff(256, seed),
        transparent: true,
        depthWrite: false,
        side: THREE.DoubleSide,
        opacity: 0.95,
      }),
  );
  const placeFluff = (x: number, z: number, s: number) => {
    const mat = carpetMats[(Math.abs((x * 13 + z * 29) | 0) % carpetMats.length)!]!;
    const card = new THREE.Mesh(new THREE.PlaneGeometry(0.95 * s, 0.78 * s), mat);
    card.rotation.x = -Math.PI / 2;
    card.rotation.z = rnd() * Math.PI * 2;
    card.position.set(x, 0.04 + rnd() * 0.015, z);
    blades.add(card);
  };
  // Overlapping carpet around horse / camera / path — continuous meadow fluff
  for (let i = 0; i < 1600; i++) {
    const ang = i * 0.23;
    const rad = 0.15 + (i % 130) * 0.055;
    placeFluff(2.1 + Math.cos(ang) * rad + (rnd() - 0.5) * 0.15, 4.8 + Math.sin(ang) * rad * 0.88, 0.7 + rnd() * 0.7);
  }
  for (let i = 0; i < 1000; i++) {
    placeFluff(-3 + rnd() * 12, -4 + rnd() * 14, 0.65 + rnd() * 0.75);
  }
  for (let i = 0; i < 220; i++) {
    const tt = i / 159;
    placeFluff(3.6 + tt * 4 + (i % 2 === 0 ? 0.85 : -0.85), 2.2 + tt * 5, 0.7 + rnd() * 0.5);
  }

  // Soft flower / clover dots
  for (let i = 0; i < 280; i++) {
    const kind = rnd();
    const col = kind < 0.4 ? 0xfff3c0 : kind < 0.7 ? 0xffe08a : kind < 0.88 ? 0xb8e090 : 0xffc8d0;
    const dot = new THREE.Mesh(
      new THREE.CircleGeometry(0.02 + rnd() * 0.035, 10),
      new THREE.MeshBasicMaterial({ color: col, transparent: true, opacity: 0.85, depthWrite: false }),
    );
    dot.rotation.x = -Math.PI / 2;
    dot.position.set(-2 + rnd() * 10, 0.03, -3 + rnd() * 12);
    outdoor.add(dot);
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

  // Matte-satin coat/mane — force roughness high so stills aren't plastic toys
  horse.root.traverse((o) => {
    const mesh = o as THREE.Mesh;
    if (!mesh.isMesh) return;
    const mats = Array.isArray(mesh.material) ? mesh.material : [mesh.material];
    for (const mat of mats) {
      if (!mat) continue;
      const m = mat as THREE.MeshStandardMaterial;
      m.roughness = 1;
      m.metalness = 0;
      if ("clearcoat" in m) (m as THREE.MeshPhysicalMaterial).clearcoat = 0;
      if ("sheen" in m) (m as THREE.MeshPhysicalMaterial).sheen = 0;
      if ("specularIntensity" in m) (m as THREE.MeshPhysicalMaterial).specularIntensity = 0;
      m.envMapIntensity = 0;
      m.needsUpdate = true;
    }
  });
  avatar.root.traverse((o) => {
    const m = (o as THREE.Mesh).material as THREE.MeshStandardMaterial | THREE.MeshStandardMaterial[] | undefined;
    if (!(o as THREE.Mesh).isMesh || !m) return;
    for (const mat of Array.isArray(m) ? m : [m]) {
      if (!mat) continue;
      mat.roughness = Math.max(mat.roughness ?? 0.55, 0.72);
      if ("clearcoat" in mat) (mat as THREE.MeshPhysicalMaterial).clearcoat = 0;
      mat.envMapIntensity = 0.05;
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

  // Horse-shaped contact AO (elongated body + hoof pads — not a hard circle / green blob)
  const contactAO = new THREE.Mesh(
    new THREE.PlaneGeometry(1.85, 2.9),
    new THREE.MeshBasicMaterial({
      map: horseContactAOTex,
      transparent: true,
      opacity: 0.85,
      depthWrite: false,
    }),
  );
  contactAO.rotation.x = -Math.PI / 2;
  contactAO.position.set(0, 0.016, 0.05);
  contactAO.name = "hoofContactAO";
  (contactAO.material as THREE.MeshBasicMaterial).opacity = 1;
  horseRoot.add(contactAO);
  // Soft cast shadow helper under horse (key light may under-punch in stills)
  horse.root.castShadow = true;
  horse.root.traverse((o) => {
    if ((o as THREE.Mesh).isMesh) (o as THREE.Mesh).castShadow = true;
  });
  avatar.root.traverse((o) => {
    if ((o as THREE.Mesh).isMesh) (o as THREE.Mesh).castShadow = true;
  });

  function placeCam() {
    if (view === "barn") {
      horseRoot.position.set(-10.0, 0, -5.0);
      horseRoot.rotation.y = Math.PI * 0.15;
      cam.position.set(-5.2, 1.55, -1.0);
      cam.lookAt(-10.0, 1.25, -5.0);
      cam.fov = 42;
      scene.fog = new THREE.Fog(0xa07040, 9, 24);
      scene.background = new THREE.Color(0x5a3a1c);
      cloudRig.visible = false;
      blades.visible = false;
      outdoor.visible = false;
      pathGroup.visible = false;
      contactAO.visible = true;
    } else if (view === "ride") {
      horseRoot.position.set(2.0, 0, 4.5);
      horseRoot.rotation.y = 0.25;
      cam.position.set(4.3, 2.55, 7.2);
      cam.lookAt(2.0, 0.5, 4.2);
      cam.fov = 38;
      cloudRig.visible = true;
      pathGroup.visible = true;
    } else {
      horseRoot.position.set(2.0, 0, 5.0);
      horseRoot.rotation.y = 0.25;
      // Higher cam / lower look — meadow albedo + contact AO must read in stills
      cam.position.set(4.4, 2.85, 7.6);
      cam.lookAt(2.0, 0.4, 4.7);
      cam.fov = 40;
      cloudRig.visible = true;
      pathGroup.visible = true;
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
