import * as THREE from "three";
import { mergeGeometries } from "three/examples/jsm/utils/BufferGeometryUtils.js";

/**
 * The move upstate: a pink hatchback on a two-lane country road through
 * autumn hills, filmed as four cinematic shots. The road runs along +x.
 * Scenery is built in chunks that recycle ahead of the car; every
 * procedural function is periodic over RING so recycled chunks line up.
 */

const CHUNK = 160;
const NCHUNK = 4;
const RING = CHUNK * NCHUNK;
const NEAR_W = 150;
const ROAD_HALF = 3.7;
const LANE_Z = 1.85;
const SPEED = 22;
const TAU = Math.PI * 2;
const smooth = THREE.MathUtils.smoothstep;
const v3 = new THREE.Vector3();

export const DRIVE_SHOTS = [4.4, 8.4, 12];

// ------------------------------------------------------------------ terrain functions

function vn(x: number, z: number, period: number) {
  const xi = Math.floor(x);
  const zi = Math.floor(z);
  const fx = x - xi;
  const fz = z - zi;
  const w = (a: number) => ((a % period) + period) % period;
  const h = (a: number, b: number) => {
    const s = Math.sin(w(a) * 127.1 + b * 311.7) * 43758.5453;
    return s - Math.floor(s);
  };
  const u = fx * fx * (3 - 2 * fx);
  const v = fz * fz * (3 - 2 * fz);
  const a = h(xi, zi);
  const b = h(xi + 1, zi);
  const c = h(xi, zi + 1);
  const d = h(xi + 1, zi + 1);
  return a + (b - a) * u + (c - a) * v + (a - b - c + d) * u * v;
}

function heightAt(x: number, z: number) {
  const az = Math.abs(z);
  const k = smooth(az, 11, 36);
  if (k <= 0) return 0;
  const p = (x / RING) * TAU;
  const s = z > 0 ? 1.7 : 0;
  const h =
    2.6 +
    2.4 * Math.sin(2 * p + s + az * 0.012) +
    1.6 * Math.sin(4 * p - az * 0.02 + 1.1 + s) +
    0.8 * Math.sin(11 * p + az * 0.05 + s * 2) +
    1.2 * Math.sin(az * 0.028 + s);
  return k * Math.max(0, h) * (0.55 + az / 90);
}

function forestAt(x: number, z: number) {
  return 0.65 * vn(x / 40, z / 40, RING / 40) + 0.35 * vn(x / 16, z / 16, RING / 16);
}

const C = (hex: number) => new THREE.Color(hex);
const MEADOW = C(0x86a04a);
const DRY = C(0xb3a35e);
const LUSH = C(0x5f8f3c);
const VERGE = C(0x6e9a42);
const FOREST_FLOOR = C(0x5d5a34);
const CANOPY = [C(0xc8642a), C(0xa83a22), C(0xd8a030), C(0x6a7a34), C(0x3e5a32), C(0x8a4a24)];

function groundColor(x: number, z: number, out: THREE.Color) {
  const az = Math.abs(z);
  const n1 = vn(x / 20, z / 20, RING / 20);
  const n2 = vn(x / 6.4, z / 6.4, RING / 6.4);
  out.copy(MEADOW).lerp(DRY, smooth(n1, 0.55, 0.85) * 0.7).lerp(LUSH, smooth(n2, 0.5, 0.9) * 0.35);
  const f = forestAt(x, z);
  if (az > 140) {
    const pick = CANOPY[Math.floor(vn(x / 8, z / 8, RING / 8) * CANOPY.length * 0.999)];
    out.lerp(pick, smooth(f, 0.4, 0.55) * 0.85);
  } else out.lerp(FOREST_FLOOR, smooth(f, 0.5, 0.62) * 0.7);
  if (az < 9) out.lerp(VERGE, smooth(9 - az, 0, 2));
  out.multiplyScalar(0.9 + n2 * 0.18);
  return out;
}

function rng(seed: number) {
  let s = seed % 2147483647 || 1;
  return () => {
    s = (s * 16807) % 2147483647;
    return (s - 1) / 2147483646;
  };
}

// ------------------------------------------------------------------ textures

function canvasTex(w: number, h: number, draw: (g: CanvasRenderingContext2D) => void, srgb = true) {
  const c = document.createElement("canvas");
  c.width = w;
  c.height = h;
  draw(c.getContext("2d")!);
  const t = new THREE.CanvasTexture(c);
  if (srgb) t.colorSpace = THREE.SRGBColorSpace;
  t.wrapS = t.wrapT = THREE.RepeatWrapping;
  return t;
}

function speckle(g: CanvasRenderingContext2D, w: number, h: number, n: number, light: string, dark: string) {
  for (let i = 0; i < n; i++) {
    g.fillStyle = Math.random() < 0.5 ? light : dark;
    g.fillRect(Math.random() * w, Math.random() * h, 1 + Math.random() * 2, 1 + Math.random() * 2);
  }
}

/** 40 m of two-lane road: u runs along the road, v across it */
function roadTexture() {
  return canvasTex(1024, 256, (g) => {
    g.fillStyle = "#45474d";
    g.fillRect(0, 0, 1024, 256);
    speckle(g, 1024, 256, 26000, "rgba(120,120,126,0.5)", "rgba(20,20,24,0.45)");
    for (let i = 0; i < 6; i++) {
      g.fillStyle = `rgba(30,30,34,${0.15 + Math.random() * 0.15})`;
      g.fillRect(Math.random() * 1000, 20 + Math.random() * 200, 40 + Math.random() * 120, 20 + Math.random() * 40);
    }
    for (const y of [64 - 18, 64 + 18, 192 - 18, 192 + 18]) {
      g.fillStyle = "rgba(0,0,0,0.12)";
      g.fillRect(0, y - 8, 1024, 16);
    }
    g.strokeStyle = "rgba(15,15,18,0.55)";
    g.lineWidth = 1.5;
    for (let i = 0; i < 9; i++) {
      let x = Math.random() * 1024;
      let y = Math.random() * 256;
      g.beginPath();
      g.moveTo(x, y);
      for (let k = 0; k < 6; k++) {
        x += (Math.random() - 0.3) * 18;
        y += (Math.random() - 0.5) * 14;
        g.lineTo(x, y);
      }
      g.stroke();
    }
    g.fillStyle = "rgba(244,244,236,0.92)";
    g.fillRect(0, 8, 1024, 6);
    g.fillRect(0, 242, 1024, 6);
    g.fillStyle = "rgba(240,196,40,0.95)";
    g.fillRect(0, 121, 1024, 4);
    for (let x = 0; x < 1024; x += 256) g.fillRect(x, 131, 77, 4);
  });
}

function gravelTexture() {
  return canvasTex(256, 64, (g) => {
    g.fillStyle = "#8d8474";
    g.fillRect(0, 0, 256, 64);
    speckle(g, 256, 64, 5000, "rgba(190,180,160,0.7)", "rgba(60,54,46,0.6)");
  });
}

type FieldKind = "stubble" | "plowed" | "pasture";

function fieldTexture(kind: FieldKind) {
  return canvasTex(256, 256, (g) => {
    const base = kind === "stubble" ? "#c9aa62" : kind === "plowed" ? "#6e5038" : "#7fae4a";
    g.fillStyle = base;
    g.fillRect(0, 0, 256, 256);
    if (kind === "pasture") {
      for (let i = 0; i < 260; i++) {
        g.fillStyle = Math.random() < 0.5 ? "rgba(96,150,58,0.5)" : "rgba(160,196,92,0.45)";
        g.beginPath();
        g.arc(Math.random() * 256, Math.random() * 256, 3 + Math.random() * 10, 0, TAU);
        g.fill();
      }
      speckle(g, 256, 256, 3000, "rgba(200,220,140,0.6)", "rgba(60,90,40,0.5)");
    } else {
      const step = kind === "stubble" ? 16 : 10;
      for (let y = 0; y < 256; y += step) {
        g.fillStyle = kind === "stubble" ? "rgba(150,120,60,0.55)" : "rgba(60,40,26,0.6)";
        g.fillRect(0, y, 256, kind === "stubble" ? 5 : 5);
      }
      speckle(g, 256, 256, 9000, kind === "stubble" ? "rgba(240,220,150,0.7)" : "rgba(150,110,80,0.6)", "rgba(70,50,30,0.5)");
    }
  });
}

function blobTexture() {
  return canvasTex(
    128,
    64,
    (g) => {
      const grd = g.createRadialGradient(64, 32, 4, 64, 32, 62);
      grd.addColorStop(0, "rgba(0,0,0,0.55)");
      grd.addColorStop(1, "rgba(0,0,0,0)");
      g.setTransform(1, 0, 0, 0.5, 0, 16);
      g.fillStyle = grd;
      g.fillRect(0, 0, 128, 128);
    },
    false,
  );
}

function cloudTexture() {
  return canvasTex(256, 128, (g) => {
    for (let i = 0; i < 16; i++) {
      const x = 40 + Math.random() * 176;
      const y = 60 + (Math.random() - 0.5) * 30 - Math.abs(x - 128) * 0.05;
      const r = 18 + Math.random() * 26;
      const grd = g.createRadialGradient(x, y, 0, x, y, r);
      grd.addColorStop(0, "rgba(255,255,255,0.85)");
      grd.addColorStop(1, "rgba(255,255,255,0)");
      g.fillStyle = grd;
      g.fillRect(0, 0, 256, 128);
    }
  });
}

/** Hazy Manhattan silhouette for the rear-view horizon */
function cityTexture() {
  return canvasTex(2048, 256, (g) => {
    let x = 0;
    while (x < 2048) {
      const w = 18 + Math.random() * 46;
      const tall = Math.abs(x - 1024) < 500;
      const h = (tall ? 70 : 20) + Math.random() * (tall ? 140 : 60);
      g.fillStyle = `rgba(${118 + Math.random() * 14},${126 + Math.random() * 14},${150 + Math.random() * 14},1)`;
      g.fillRect(x, 256 - h, w, h);
      x += w + Math.random() * 4;
    }
    g.fillStyle = "rgb(112,120,146)";
    g.fillRect(990, 40, 44, 216);
    g.fillRect(998, 22, 28, 20);
    g.fillRect(1006, 4, 12, 20);
    g.fillRect(1010, 0, 4, 6);
  });
}

function signTexture(farmName: string) {
  return canvasTex(512, 224, (g) => {
    g.fillStyle = "#11653a";
    g.beginPath();
    g.roundRect(0, 0, 512, 224, 22);
    g.fill();
    g.strokeStyle = "#f4f4ec";
    g.lineWidth = 7;
    g.beginPath();
    g.roundRect(10, 10, 492, 204, 16);
    g.stroke();
    g.fillStyle = "#f4f4ec";
    g.textAlign = "center";
    g.textBaseline = "middle";
    let size = 64;
    g.font = `bold ${size}px Arial, Helvetica, sans-serif`;
    while (g.measureText(farmName).width > 440 && size > 26) {
      size -= 2;
      g.font = `bold ${size}px Arial, Helvetica, sans-serif`;
    }
    g.fillText(farmName, 256, 82);
    g.font = "bold 46px Arial, Helvetica, sans-serif";
    g.fillText("2 MILES  →", 256, 160);
  });
}

// ------------------------------------------------------------------ car

export function buildCar(color: number, rack: boolean, blob: THREE.Texture) {
  const car = new THREE.Group();
  const body = new THREE.Group();
  car.add(body);
  const paint = new THREE.MeshPhysicalMaterial({ color, roughness: 0.32, metalness: 0.15, clearcoat: 1, clearcoatRoughness: 0.08 });
  const glass = new THREE.MeshPhysicalMaterial({ color: 0x1c2733, roughness: 0.05, metalness: 0.2, clearcoat: 1 });
  const trimMat = new THREE.MeshStandardMaterial({ color: 0x1e1f22, roughness: 0.6 });
  const chrome = new THREE.MeshStandardMaterial({ color: 0xd8dce0, roughness: 0.2, metalness: 1 });
  const add = (m: THREE.Mesh, x: number, y: number, z: number) => {
    m.position.set(x, y, z);
    body.add(m);
    return m;
  };

  const s = new THREE.Shape();
  s.moveTo(-2.18, 0.32);
  s.lineTo(-1.78, 0.32);
  s.absarc(-1.36, 0.34, 0.42, Math.PI, 0, true);
  s.lineTo(0.94, 0.32);
  s.absarc(1.36, 0.34, 0.42, Math.PI, 0, true);
  s.lineTo(2.14, 0.32);
  s.quadraticCurveTo(2.27, 0.36, 2.25, 0.6);
  s.quadraticCurveTo(2.22, 0.86, 2.0, 0.94);
  s.lineTo(0.8, 1.02);
  s.lineTo(-2.0, 1.04);
  s.quadraticCurveTo(-2.2, 1.0, -2.22, 0.8);
  s.lineTo(-2.22, 0.5);
  s.quadraticCurveTo(-2.22, 0.34, -2.18, 0.32);
  const lower = new THREE.ExtrudeGeometry(s, { depth: 1.62, bevelEnabled: true, bevelThickness: 0.07, bevelSize: 0.06, bevelSegments: 4, curveSegments: 18 });
  lower.translate(0, 0, -0.81);
  add(new THREE.Mesh(lower, paint), 0, 0, 0);

  const g = new THREE.Shape();
  g.moveTo(0.86, 1.0);
  g.lineTo(0.12, 1.47);
  g.lineTo(-1.72, 1.5);
  g.lineTo(-2.08, 1.02);
  g.closePath();
  const cabin = new THREE.ExtrudeGeometry(g, { depth: 1.46, bevelEnabled: true, bevelThickness: 0.04, bevelSize: 0.03, bevelSegments: 2 });
  cabin.translate(0, 0, -0.73);
  add(new THREE.Mesh(cabin, glass), 0, 0, 0);

  const roof = new THREE.Mesh(new THREE.BoxGeometry(1.92, 0.07, 1.6), paint);
  add(roof, -0.8, 1.525, 0);
  const strut = (ax: number, ay: number, bx: number, by: number, w: number) => {
    const len = Math.hypot(bx - ax, by - ay);
    for (const side of [-1, 1]) {
      const m = add(new THREE.Mesh(new THREE.BoxGeometry(len, w, 0.06), paint), (ax + bx) / 2, (ay + by) / 2, side * 0.775);
      m.rotation.z = Math.atan2(by - ay, bx - ax);
    }
  };
  strut(0.86, 1.0, 0.12, 1.49, 0.08);
  strut(-0.55, 1.03, -0.5, 1.5, 0.1);
  strut(-1.72, 1.5, -2.08, 1.02, 0.16);

  // lights, grille, bumpers
  add(new THREE.Mesh(new THREE.BoxGeometry(0.06, 0.2, 0.86), trimMat), 2.26, 0.62, 0);
  add(new THREE.Mesh(new THREE.BoxGeometry(0.16, 0.16, 1.72), trimMat), 2.2, 0.38, 0);
  add(new THREE.Mesh(new THREE.BoxGeometry(0.16, 0.16, 1.72), trimMat), -2.22, 0.4, 0);
  const lamp = new THREE.MeshPhysicalMaterial({ color: 0xf8f8ff, emissive: 0xfff4dc, emissiveIntensity: 0.6, roughness: 0.05, clearcoat: 1 });
  const tail = new THREE.MeshStandardMaterial({ color: 0xb0101a, emissive: 0x900010, emissiveIntensity: 0.7, roughness: 0.2 });
  for (const z of [-0.62, 0.62]) {
    const hl = add(new THREE.Mesh(new THREE.SphereGeometry(1, 20, 12), lamp), 2.17, 0.8, z);
    hl.scale.set(0.06, 0.09, 0.21);
    add(new THREE.Mesh(new THREE.BoxGeometry(0.05, 0.14, 0.3), tail), -2.27, 0.86, z * 1.08);
    const mirror = add(new THREE.Mesh(new THREE.BoxGeometry(0.16, 0.11, 0.2), paint), 0.72, 1.1, z * 1.52);
    mirror.rotation.y = z > 0 ? 0.2 : -0.2;
  }
  const plate = new THREE.MeshStandardMaterial({ color: 0xf4f0e0, roughness: 0.5 });
  add(new THREE.Mesh(new THREE.BoxGeometry(0.02, 0.13, 0.36), plate), 2.3, 0.4, 0);
  add(new THREE.Mesh(new THREE.BoxGeometry(0.02, 0.13, 0.36), plate), -2.31, 0.62, 0);
  for (const side of [-1, 1]) {
    const z = side * 0.885;
    for (const x of [0.66, -0.58]) add(new THREE.Mesh(new THREE.BoxGeometry(0.012, 0.6, 0.01), trimMat), x, 0.68, z);
    for (const x of [0.25, -0.95]) add(new THREE.Mesh(new THREE.BoxGeometry(0.16, 0.035, 0.03), chrome), x, 0.9, z);
    add(new THREE.Mesh(new THREE.BoxGeometry(1.86, 0.07, 0.02), trimMat), 0, 0.37, z);
  }

  if (rack) {
    const rail = new THREE.MeshStandardMaterial({ color: 0x2a2a2e, roughness: 0.5, metalness: 0.6 });
    for (const z of [-0.62, 0.62]) add(new THREE.Mesh(new THREE.BoxGeometry(1.9, 0.05, 0.05), rail), -0.8, 1.6, z);
    for (const x of [-1.5, -0.1]) add(new THREE.Mesh(new THREE.BoxGeometry(0.05, 0.05, 1.3), rail), x, 1.62, 0);
    const card = new THREE.MeshStandardMaterial({ color: 0xc49a64, roughness: 0.85 });
    const tape = new THREE.MeshStandardMaterial({ color: 0xe2c896, roughness: 0.6 });
    const strap = new THREE.MeshStandardMaterial({ color: 0xd04a6a, roughness: 0.7 });
    const boxes: [number, number, number, number, number][] = [
      [-1.35, 0.58, 0.44, 1.0, 0.05],
      [-0.72, 0.62, 0.5, 1.1, -0.04],
      [-0.12, 0.52, 0.38, 0.86, 0.08],
    ];
    for (const [x, w, h, d, rot] of boxes) {
      const b = add(new THREE.Mesh(new THREE.BoxGeometry(w, h, d), card), x, 1.645 + h / 2, 0);
      b.rotation.y = rot;
      const t = new THREE.Mesh(new THREE.BoxGeometry(w + 0.004, 0.006, 0.12), tape);
      t.position.y = h / 2;
      b.add(t);
      const st = new THREE.Mesh(new THREE.BoxGeometry(0.05, h + 0.02, d + 0.02), strap);
      st.position.y = 0.005;
      b.add(st);
    }
  }

  const wheels: THREE.Group[] = [];
  const tire = new THREE.MeshStandardMaterial({ color: 0x1b1b1d, roughness: 0.92 });
  const rim = new THREE.MeshStandardMaterial({ color: 0x8e949c, roughness: 0.35, metalness: 0.9 });
  const tireGeo = new THREE.CylinderGeometry(0.34, 0.34, 0.24, 30);
  tireGeo.rotateX(Math.PI / 2);
  const rimGeo = new THREE.CylinderGeometry(0.2, 0.2, 0.25, 24);
  rimGeo.rotateX(Math.PI / 2);
  const spokeGeo = new THREE.BoxGeometry(0.05, 0.19, 0.03);
  for (const [x, z] of [[1.36, 0.8], [1.36, -0.8], [-1.36, 0.8], [-1.36, -0.8]] as [number, number][]) {
    const w = new THREE.Group();
    w.add(new THREE.Mesh(tireGeo, tire));
    w.add(new THREE.Mesh(rimGeo, rim));
    const out = Math.sign(z) * 0.128;
    for (let k = 0; k < 5; k++) {
      const sp = new THREE.Mesh(spokeGeo, rim);
      sp.rotation.z = (k / 5) * TAU;
      sp.position.set(Math.sin(-sp.rotation.z) * 0.1, Math.cos(sp.rotation.z) * 0.1, out);
      w.add(sp);
    }
    const hub = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.05, 0.03, 12).rotateX(Math.PI / 2), trimMat);
    hub.position.z = out;
    w.add(hub);
    w.position.set(x, 0.34, z);
    car.add(w);
    wheels.push(w);
  }
  car.traverse((m) => {
    if ((m as THREE.Mesh).isMesh) m.castShadow = true;
  });
  const shadow = new THREE.Mesh(
    new THREE.PlaneGeometry(5.2, 2.6).rotateX(-Math.PI / 2),
    new THREE.MeshBasicMaterial({ map: blob, transparent: true, depthWrite: false, color: 0x000000, opacity: 0.8 }),
  );
  shadow.position.y = 0.02;
  shadow.renderOrder = 1;
  car.add(shadow);
  return { car, body, wheels };
}

// ------------------------------------------------------------------ scenery chunk

type Shared = {
  crownGeo: THREE.BufferGeometry;
  coneGeo: THREE.BufferGeometry;
  trunkGeo: THREE.BufferGeometry;
  leafMat: THREE.Material;
  needleMat: THREE.Material;
  barkMat: THREE.Material;
  groundMat: THREE.Material;
  roadMat: THREE.Material;
  gravelMat: THREE.Material;
  fieldMats: Record<FieldKind, THREE.Material>;
  white: THREE.Material;
  red: THREE.Material;
  metalRoof: THREE.Material;
  steel: THREE.Material;
  wood: THREE.Material;
  bale: THREE.Material;
  wire: THREE.LineBasicMaterial;
  windowMat: THREE.Material;
  silo: THREE.Material;
  brick: THREE.Material;
};

type Rect = { x0: number; x1: number; z0: number; z1: number };
const inRect = (r: Rect, x: number, z: number, m = 0) => x > r.x0 - m && x < r.x1 + m && z > r.z0 - m && z < r.z1 + m;

function minHeight(x: number, z: number, hw: number, hd: number) {
  return Math.min(heightAt(x - hw, z - hd), heightAt(x + hw, z - hd), heightAt(x - hw, z + hd), heightAt(x + hw, z + hd), heightAt(x, z));
}

function conform(geo: THREE.BufferGeometry, ox: number, oz: number, lift: number) {
  const p = geo.attributes.position as THREE.BufferAttribute;
  for (let i = 0; i < p.count; i++) p.setY(i, heightAt(ox + p.getX(i), oz + p.getZ(i)) + lift);
  geo.computeVertexNormals();
}

function buildFarm(sh: Shared, fx: number, fz: number, side: number) {
  const g = new THREE.Group();
  const facing = -side;
  // barn
  const barn = new THREE.Group();
  const gs = new THREE.Shape();
  const prof: [number, number][] = [[-5, 0], [5, 0], [5, 4.2], [3.5, 6.8], [0, 8.2], [-3.5, 6.8], [-5, 4.2]];
  gs.moveTo(prof[0][0], prof[0][1]);
  for (const [x, y] of prof.slice(1)) gs.lineTo(x, y);
  gs.closePath();
  const barnGeo = new THREE.ExtrudeGeometry(gs, { depth: 14, bevelEnabled: false });
  barnGeo.translate(0, -1.5, -7);
  barn.add(new THREE.Mesh(barnGeo, sh.red));
  for (const [a, b] of [[[5, 2.7], [3.5, 5.3]], [[3.5, 5.3], [0, 6.7]]] as [number, number][][]) {
    const dx = b[0] - a[0];
    const dy = b[1] - a[1];
    const len = Math.hypot(dx, dy);
    const nx = dy / len;
    const ny = -dx / len;
    for (const m of [1, -1]) {
      const slab = new THREE.Mesh(new THREE.BoxGeometry(len + 0.35, 0.16, 14.8), sh.metalRoof);
      slab.position.set(m * ((a[0] + b[0]) / 2 + nx * 0.08), (a[1] + b[1]) / 2 + ny * 0.08, 0);
      slab.rotation.z = m * Math.atan2(dy, dx);
      barn.add(slab);
    }
  }
  const endZ = facing * 7.02;
  const door = new THREE.Mesh(new THREE.PlaneGeometry(3.4, 3.8), sh.red);
  door.position.set(0, 1.9 - 1.5, endZ);
  door.rotation.y = facing > 0 ? 0 : Math.PI;
  barn.add(door);
  const trim = (w: number, h: number, x: number, y: number, rz = 0) => {
    const t = new THREE.Mesh(new THREE.BoxGeometry(w, h, 0.08), sh.white);
    t.position.set(x, y - 1.5, endZ + facing * 0.03);
    t.rotation.z = rz;
    barn.add(t);
  };
  trim(3.6, 0.16, 0, 3.8);
  trim(0.16, 3.8, -1.75, 1.9);
  trim(0.16, 3.8, 1.75, 1.9);
  trim(0.14, 5.0, 0, 1.9, Math.atan2(3.4, 3.8));
  trim(0.14, 5.0, 0, 1.9, -Math.atan2(3.4, 3.8));
  trim(1.6, 0.14, 0, 5.4);
  trim(1.6, 0.14, 0, 6.6);
  trim(0.14, 1.3, -0.75, 6.0);
  trim(0.14, 1.3, 0.75, 6.0);
  const by = minHeight(fx, fz, 5, 7);
  barn.position.set(fx, by, fz);
  g.add(barn);

  // silo
  const sx = fx + 8;
  const sz = fz + side * 2;
  const sy = minHeight(sx, sz, 2, 2) - 1;
  const silo = new THREE.Mesh(new THREE.CylinderGeometry(2.1, 2.1, 14, 28), sh.silo);
  silo.position.set(sx, sy + 7, sz);
  g.add(silo);
  const dome = new THREE.Mesh(new THREE.SphereGeometry(2.16, 28, 12, 0, TAU, 0, Math.PI / 2), sh.steel);
  dome.position.set(sx, sy + 14, sz);
  g.add(dome);
  for (let k = 1; k < 7; k++) {
    const ring = new THREE.Mesh(new THREE.TorusGeometry(2.12, 0.05, 6, 32), sh.steel);
    ring.rotation.x = Math.PI / 2;
    ring.position.set(sx, sy + k * 2, sz);
    g.add(ring);
  }

  // farmhouse
  const hx = fx - 17;
  const hz = fz + side * 3;
  const hy = minHeight(hx, hz, 4.5, 3.5) - 0.6;
  const house = new THREE.Group();
  const hb = new THREE.Mesh(new THREE.BoxGeometry(9, 5.4, 7), sh.white);
  hb.position.y = 2.7;
  house.add(hb);
  const rs = new THREE.Shape();
  rs.moveTo(-3.9, 0);
  rs.lineTo(3.9, 0);
  rs.lineTo(0, 2.6);
  rs.closePath();
  const roofGeo = new THREE.ExtrudeGeometry(rs, { depth: 9.8, bevelEnabled: false });
  roofGeo.translate(0, 0, -4.9);
  const roof = new THREE.Mesh(roofGeo, sh.metalRoof);
  roof.rotation.y = Math.PI / 2;
  roof.position.y = 5.4;
  house.add(roof);
  const chim = new THREE.Mesh(new THREE.BoxGeometry(0.8, 2.6, 0.8), sh.brick);
  chim.position.set(2.6, 6.8, 0.8);
  house.add(chim);
  const fz2 = facing * 3.52;
  for (const [x, y] of [[-2.8, 1.9], [2.8, 1.9], [-2.8, 4.2], [0, 4.2], [2.8, 4.2]] as [number, number][]) {
    const fr = new THREE.Mesh(new THREE.BoxGeometry(1.2, 1.5, 0.08), sh.white);
    fr.position.set(x, y + 0.6, fz2);
    house.add(fr);
    const w = new THREE.Mesh(new THREE.BoxGeometry(1.0, 1.3, 0.1), sh.windowMat);
    w.position.set(x, y + 0.6, fz2 + facing * 0.02);
    house.add(w);
  }
  const hdoor = new THREE.Mesh(new THREE.BoxGeometry(1.1, 2.2, 0.1), sh.red);
  hdoor.position.set(0, 1.7, fz2 + facing * 0.02);
  house.add(hdoor);
  const porch = new THREE.Mesh(new THREE.BoxGeometry(9.4, 0.18, 2.4), sh.metalRoof);
  porch.position.set(0, 3.3, facing * 4.7);
  porch.rotation.x = facing * 0.18;
  house.add(porch);
  const deck = new THREE.Mesh(new THREE.BoxGeometry(9.2, 0.25, 2.4), sh.wood);
  deck.position.set(0, 0.62, facing * 4.7);
  house.add(deck);
  for (const x of [-4.3, -1.5, 1.5, 4.3]) {
    const post = new THREE.Mesh(new THREE.BoxGeometry(0.16, 2.6, 0.16), sh.white);
    post.position.set(x, 1.95, facing * 5.75);
    house.add(post);
  }
  house.position.set(hx, hy, hz);
  g.add(house);

  // driveway + mailbox
  const dwLen = Math.abs(hz) - 5 - ROAD_HALF - 1.2;
  const dwGeo = new THREE.PlaneGeometry(3.4, dwLen, 2, Math.ceil(dwLen / 2)).rotateX(-Math.PI / 2);
  const dwZ = side * (ROAD_HALF + 1.2 + dwLen / 2);
  conform(dwGeo, hx + 6, dwZ, 0.09);
  const dw = new THREE.Mesh(dwGeo, sh.gravelMat);
  dw.position.set(hx + 6, 0, dwZ);
  dw.receiveShadow = true;
  g.add(dw);
  const mpost = new THREE.Mesh(new THREE.BoxGeometry(0.1, 1.1, 0.1), sh.wood);
  mpost.position.set(hx + 3.8, 0.55, side * 5.6);
  g.add(mpost);
  const mbox = new THREE.Mesh(new THREE.CylinderGeometry(0.17, 0.17, 0.5, 14, 1, false, 0, Math.PI).rotateZ(Math.PI / 2), sh.steel);
  mbox.position.set(hx + 3.8, 1.15, side * 5.6);
  g.add(mbox);
  const mbase = new THREE.Mesh(new THREE.BoxGeometry(0.5, 0.17, 0.34), sh.steel);
  mbase.position.set(hx + 3.8, 1.07, side * 5.6);
  g.add(mbase);

  // white board fence along the road edge of the paddock
  const fenceZ = side * 13;
  const posts: THREE.Matrix4[] = [];
  for (let x = hx - 24; x <= fx + 40; x += 2.6) if (Math.abs(x - (hx + 6)) > 2.4) posts.push(new THREE.Matrix4().makeTranslation(x, 0.62 + heightAt(x, fenceZ), fenceZ));
  const pm = new THREE.InstancedMesh(new THREE.BoxGeometry(0.14, 1.3, 0.14), sh.white, posts.length);
  posts.forEach((m, i) => pm.setMatrixAt(i, m));
  pm.castShadow = true;
  g.add(pm);
  for (const [a, b] of [[hx - 24, hx + 3.6], [hx + 8.4, fx + 40]]) {
    for (const y of [0.45, 0.85, 1.2]) {
      const rail = new THREE.Mesh(new THREE.BoxGeometry(b - a, 0.12, 0.05), sh.white);
      rail.position.set((a + b) / 2, y, fenceZ + side * 0.09);
      rail.castShadow = true;
      g.add(rail);
    }
  }
  g.traverse((m) => {
    if ((m as THREE.Mesh).isMesh && m !== dw) {
      m.castShadow = true;
      m.receiveShadow = true;
    }
  });
  return { group: g, footprint: { x0: hx - 26, x1: fx + 42, z0: Math.min(fz - side * 22, fz + side * 12), z1: Math.max(fz - side * 22, fz + side * 12) } as Rect };
}

function buildChunk(sh: Shared, index: number) {
  const cx = -CHUNK * 1.5 + index * CHUNK + CHUNK / 2;
  const r = rng(9173 + index * 7919);
  const group = new THREE.Group();

  // ground
  const gGeo = new THREE.PlaneGeometry(CHUNK, NEAR_W * 2, 80, 150).rotateX(-Math.PI / 2);
  const pos = gGeo.attributes.position as THREE.BufferAttribute;
  const cols = new Float32Array(pos.count * 3);
  const col = new THREE.Color();
  for (let i = 0; i < pos.count; i++) {
    const x = cx + pos.getX(i);
    const z = pos.getZ(i);
    pos.setY(i, heightAt(x, z));
    groundColor(x, z, col).toArray(cols, i * 3);
  }
  gGeo.setAttribute("color", new THREE.BufferAttribute(cols, 3));
  gGeo.computeVertexNormals();
  const ground = new THREE.Mesh(gGeo, sh.groundMat);
  ground.position.x = cx;
  ground.receiveShadow = true;
  group.add(ground);

  const road = new THREE.Mesh(new THREE.PlaneGeometry(CHUNK, ROAD_HALF * 2).rotateX(-Math.PI / 2), sh.roadMat);
  road.position.set(cx, 0.03, 0);
  road.receiveShadow = true;
  group.add(road);
  for (const s of [-1, 1]) {
    const sh2 = new THREE.Mesh(new THREE.PlaneGeometry(CHUNK, 1.4).rotateX(-Math.PI / 2), sh.gravelMat);
    sh2.position.set(cx, 0.025, s * (ROAD_HALF + 0.7));
    sh2.receiveShadow = true;
    group.add(sh2);
  }

  // farm and fields
  const blocked: Rect[] = [];
  const farmSide = index % 2 === 0 ? 1 : -1;
  if (index !== 1) {
    const farm = buildFarm(sh, cx + (r() - 0.5) * 30, farmSide * (30 + r() * 6), farmSide);
    group.add(farm.group);
    blocked.push(farm.footprint);
  }
  const kinds: FieldKind[] = ["stubble", "plowed", "pasture"];
  const fields: (Rect & { kind: FieldKind })[] = [];
  for (const side of [-1, 1]) {
    for (let k = 0; k < 2; k++) {
      const w = 40 + r() * 40;
      const x0 = cx - 78 + r() * (156 - w);
      const zNear = 15 + r() * 4;
      const zFar = zNear + 26 + r() * 40;
      const rect = { x0, x1: x0 + w, z0: side > 0 ? zNear : -zFar, z1: side > 0 ? zFar : -zNear, kind: kinds[Math.floor(r() * 3)] };
      if (blocked.some((b) => !(rect.x1 < b.x0 || rect.x0 > b.x1 || rect.z1 < b.z0 || rect.z0 > b.z1))) continue;
      if (fields.some((b) => !(rect.x1 + 6 < b.x0 || rect.x0 - 6 > b.x1 || rect.z1 < b.z0 || rect.z0 > b.z1))) continue;
      fields.push(rect);
    }
  }
  const bales: THREE.Matrix4[] = [];
  for (const f of fields) {
    const w = f.x1 - f.x0;
    const d = f.z1 - f.z0;
    const geo = new THREE.PlaneGeometry(w, d, Math.ceil(w / 2), Math.ceil(d / 2)).rotateX(-Math.PI / 2);
    const fcx = (f.x0 + f.x1) / 2;
    const fcz = (f.z0 + f.z1) / 2;
    conform(geo, fcx, fcz, 0.1);
    const uv = geo.attributes.uv as THREE.BufferAttribute;
    for (let i = 0; i < uv.count; i++) uv.setXY(i, uv.getX(i) * (w / 9), uv.getY(i) * (d / 9));
    const m = new THREE.Mesh(geo, sh.fieldMats[f.kind]);
    m.position.set(fcx, 0, fcz);
    m.receiveShadow = true;
    group.add(m);
    blocked.push(f);
    if (f.kind === "stubble") {
      const n = 5 + Math.floor(r() * 8);
      for (let i = 0; i < n; i++) {
        const x = f.x0 + 3 + r() * (w - 6);
        const z = f.z0 + 3 + r() * (d - 6);
        const q = new THREE.Quaternion().setFromEuler(new THREE.Euler(Math.PI / 2, r() * TAU, 0, "YXZ"));
        bales.push(new THREE.Matrix4().compose(new THREE.Vector3(x, heightAt(x, z) + 0.72, z), q, new THREE.Vector3(1, 1, 1)));
      }
    }
  }
  if (bales.length) {
    const bm = new THREE.InstancedMesh(new THREE.CylinderGeometry(0.75, 0.75, 1.25, 20), sh.bale, bales.length);
    bales.forEach((m, i) => bm.setMatrixAt(i, m));
    bm.castShadow = bm.receiveShadow = true;
    group.add(bm);
  }

  // trees
  type T = { x: number; y: number; z: number; s: number; h: number };
  const dec: T[] = [];
  const con: T[] = [];
  for (let n = 0; n < 1500 && dec.length < 230; n++) {
    const x = cx - 80 + r() * 160;
    const side = r() < 0.5 ? -1 : 1;
    const az = 12 + Math.pow(r(), 1.3) * (NEAR_W - 14);
    if (side > 0 && az < 18) continue;
    const z = side * az;
    if (blocked.some((b) => inRect(b, x, z, 3))) continue;
    const f = forestAt(x, z);
    const edge = fields.some((b) => inRect(b, x, z, 6)) && r() < 0.5;
    if (f < 0.5 && !edge && r() > 0.03) continue;
    const y = heightAt(x, z);
    const conifer = vn(x / 30, z / 30, RING / 30) > 0.62 || (az > 70 && r() < 0.3);
    const t = { x, y, z, s: 0.8 + r() * 0.7, h: 0.8 + r() * 0.5 };
    (conifer ? con : dec).push(t);
  }
  const mtx = new THREE.Matrix4();
  const q = new THREE.Quaternion();
  const v = new THREE.Vector3();
  const sc = new THREE.Vector3();
  const trunks = new THREE.InstancedMesh(sh.trunkGeo, sh.barkMat, dec.length + con.length);
  const crowns = new THREE.InstancedMesh(sh.crownGeo, sh.leafMat, dec.length * 2);
  const cones = new THREE.InstancedMesh(sh.coneGeo, sh.needleMat, Math.max(1, con.length));
  const leaf = new THREE.Color();
  dec.forEach((t, i) => {
    const trunkH = 2.6 * t.h * t.s;
    q.setFromAxisAngle(new THREE.Vector3(0, 1, 0), r() * TAU);
    trunks.setMatrixAt(i, mtx.compose(v.set(t.x, t.y - 0.2, t.z), q, sc.set(t.s, trunkH, t.s)));
    const rad = 2.6 * t.s;
    const pick = CANOPY[Math.floor(r() * CANOPY.length)];
    for (let k = 0; k < 2; k++) {
      const ox = k ? (r() - 0.5) * rad * 0.8 : 0;
      const oz = k ? (r() - 0.5) * rad * 0.8 : 0;
      const rr = k ? rad * 0.7 : rad;
      crowns.setMatrixAt(i * 2 + k, mtx.compose(v.set(t.x + ox, t.y + trunkH + rr * 0.55 + k * rad * 0.35, t.z + oz), q, sc.set(rr, rr * 1.12, rr)));
      leaf.copy(pick).offsetHSL((r() - 0.5) * 0.03, 0, (r() - 0.5) * 0.08);
      crowns.setColorAt(i * 2 + k, leaf);
    }
  });
  con.forEach((t, i) => {
    q.setFromAxisAngle(new THREE.Vector3(0, 1, 0), r() * TAU);
    const s = 1.7 * t.s;
    trunks.setMatrixAt(dec.length + i, mtx.compose(v.set(t.x, t.y - 0.2, t.z), q, sc.set(t.s * 0.8, 2.4 * t.s, t.s * 0.8)));
    cones.setMatrixAt(i, mtx.compose(v.set(t.x, t.y + 1.2 * t.s, t.z), q, sc.set(s, s * (1.6 + t.h), s)));
    leaf.setHSL(0.36 + (r() - 0.5) * 0.04, 0.35, 0.2 + r() * 0.06);
    cones.setColorAt(i, leaf);
  });
  if (!con.length) cones.count = 0;
  for (const m of [trunks, crowns, cones]) {
    m.castShadow = true;
    m.receiveShadow = true;
    group.add(m);
  }

  // utility poles + sagging wires on the left, guardrail on some chunks
  const poleZ = -7.6;
  const poleGeo = new THREE.CylinderGeometry(0.13, 0.18, 9.4, 8);
  const armGeo = new THREE.BoxGeometry(0.14, 0.14, 2.2);
  for (let k = 0; k < 4; k++) {
    const x = cx - 80 + k * 40;
    const p = new THREE.Mesh(poleGeo, sh.wood);
    p.position.set(x, 4.7, poleZ);
    const arm = new THREE.Mesh(armGeo, sh.wood);
    arm.position.set(x, 8.9, poleZ);
    p.castShadow = arm.castShadow = true;
    group.add(p, arm);
  }
  for (const dz of [-0.9, 0, 0.9]) {
    const pts: THREE.Vector3[] = [];
    for (let x = 0; x <= CHUNK; x += 2) {
      const u = (x % 40) / 40;
      pts.push(new THREE.Vector3(cx - 80 + x, 9.05 - 0.85 * (1 - (2 * u - 1) ** 2), poleZ + dz));
    }
    group.add(new THREE.Line(new THREE.BufferGeometry().setFromPoints(pts), sh.wire));
  }
  if (r() < 0.65) {
    const a = cx - 60 + r() * 30;
    const len = 50 + r() * 40;
    const n = Math.floor(len / 3.8);
    const gp = new THREE.InstancedMesh(new THREE.BoxGeometry(0.1, 0.8, 0.14), sh.steel, n);
    for (let i = 0; i < n; i++) gp.setMatrixAt(i, mtx.makeTranslation(a + i * 3.8, 0.4, -5.55));
    const beam = new THREE.Mesh(new THREE.BoxGeometry(len, 0.3, 0.06), sh.steel);
    beam.position.set(a + len / 2 - 1.9, 0.62, -5.45);
    gp.castShadow = beam.castShadow = true;
    group.add(gp, beam);
  }
  return { group, cx, shift: 0 };
}

// ------------------------------------------------------------------ the scene

const SKY_VERT = /* glsl */ `
varying vec3 vDir;
void main() {
  vDir = position;
  gl_Position = projectionMatrix * modelViewMatrix * vec4(position, 1.0);
}`;
const SKY_FRAG = /* glsl */ `
uniform vec3 sunDir;
uniform vec3 top;
uniform vec3 horizon;
uniform vec3 sunCol;
varying vec3 vDir;
void main() {
  vec3 d = normalize(vDir);
  float h = d.y;
  vec3 c = mix(horizon, top, pow(smoothstep(0.0, 0.55, h), 0.75));
  float s = max(dot(d, sunDir), 0.0);
  c += sunCol * (pow(s, 6.0) * 0.28 + pow(s, 90.0) * 0.7);
  c += vec3(1.0, 0.96, 0.86) * smoothstep(0.9994, 0.9997, s) * 3.0;
  gl_FragColor = vec4(c, 1.0);
  #include <tonemapping_fragment>
  #include <colorspace_fragment>
}`;

export type Drive = {
  scene: THREE.Scene;
  camera: THREE.PerspectiveCamera;
  engine: number;
  update(dt: number, aspect: number): void;
  dispose(): void;
};

export function buildDrive(renderer: THREE.WebGLRenderer, farmName: string): Drive {
  const scene = new THREE.Scene();
  const horizon = new THREE.Color(0xf0d2b4);
  scene.fog = new THREE.Fog(horizon, 140, 1500);
  const sunDir = new THREE.Vector3(0.75, 0.32, -0.58).normalize();

  const skyMat = new THREE.ShaderMaterial({
    vertexShader: SKY_VERT,
    fragmentShader: SKY_FRAG,
    side: THREE.BackSide,
    depthWrite: false,
    uniforms: {
      sunDir: { value: sunDir },
      top: { value: new THREE.Color(0x5d8fd0) },
      horizon: { value: horizon },
      sunCol: { value: new THREE.Color(0xffc27a) },
    },
  });
  const sky = new THREE.Mesh(new THREE.SphereGeometry(3000, 32, 16), skyMat);
  sky.frustumCulled = false;
  scene.add(sky);
  const pmrem = new THREE.PMREMGenerator(renderer);
  const envScene = new THREE.Scene();
  envScene.add(new THREE.Mesh(new THREE.SphereGeometry(10, 32, 16), skyMat));
  const env = pmrem.fromScene(envScene, 0.03).texture;
  scene.environment = env;
  scene.environmentIntensity = 0.55;

  scene.add(new THREE.HemisphereLight(0xc4d8f0, 0x6a7040, 0.95));
  const sun = new THREE.DirectionalLight(0xffdcb0, 2.9);
  sun.castShadow = true;
  sun.shadow.mapSize.set(2048, 2048);
  sun.shadow.bias = -0.0003;
  sun.shadow.normalBias = 0.03;
  const scam = sun.shadow.camera;
  scam.left = scam.bottom = -42;
  scam.right = scam.top = 42;
  scam.near = 1;
  scam.far = 220;
  scene.add(sun, sun.target);

  const aniso = renderer.capabilities.getMaxAnisotropy();
  const roadTex = roadTexture();
  roadTex.repeat.set(CHUNK / 40, 1);
  roadTex.anisotropy = aniso;
  const gravelTex = gravelTexture();
  gravelTex.repeat.set(CHUNK / 8, 1);
  gravelTex.anisotropy = aniso;
  const fieldMat = (k: FieldKind) => {
    const t = fieldTexture(k);
    t.anisotropy = aniso;
    return new THREE.MeshStandardMaterial({ map: t, roughness: 1, polygonOffset: true, polygonOffsetFactor: -2, polygonOffsetUnits: -2 });
  };

  const crownGeo = new THREE.IcosahedronGeometry(1, 2);
  {
    const p = crownGeo.attributes.position as THREE.BufferAttribute;
    const colors = new Float32Array(p.count * 3);
    for (let i = 0; i < p.count; i++) {
      v3.fromBufferAttribute(p, i);
      const n = 0.82 + 0.3 * vn(v3.x * 2.3 + 10, v3.z * 2.3 + v3.y * 1.7, 1000);
      v3.multiplyScalar(n);
      p.setXYZ(i, v3.x, v3.y, v3.z);
      const ao = 0.55 + 0.45 * smooth(v3.y, -1, 0.9);
      colors.set([ao, ao, ao], i * 3);
    }
    crownGeo.setAttribute("color", new THREE.BufferAttribute(colors, 3));
    crownGeo.computeVertexNormals();
  }
  const coneParts = [0, 1, 2].map((k) => new THREE.ConeGeometry(1 - k * 0.22, 1.1 - k * 0.15, 9).translate(0, 0.55 + k * 0.55, 0));
  const coneGeo = mergeGeometries(coneParts)!;
  {
    const p = coneGeo.attributes.position as THREE.BufferAttribute;
    const colors = new Float32Array(p.count * 3);
    for (let i = 0; i < p.count; i++) {
      const ao = 0.6 + 0.4 * smooth(p.getY(i), 0, 2.2);
      colors.set([ao, ao, ao], i * 3);
    }
    coneGeo.setAttribute("color", new THREE.BufferAttribute(colors, 3));
  }
  const trunkGeo = new THREE.CylinderGeometry(0.1, 0.17, 1, 6).translate(0, 0.5, 0);

  const sh: Shared = {
    crownGeo,
    coneGeo,
    trunkGeo,
    leafMat: new THREE.MeshStandardMaterial({ vertexColors: true, roughness: 0.9 }),
    needleMat: new THREE.MeshStandardMaterial({ vertexColors: true, roughness: 0.9 }),
    barkMat: new THREE.MeshStandardMaterial({ color: 0x5a4434, roughness: 1 }),
    groundMat: new THREE.MeshStandardMaterial({ vertexColors: true, roughness: 1 }),
    roadMat: new THREE.MeshStandardMaterial({ map: roadTex, roughness: 0.82 }),
    gravelMat: new THREE.MeshStandardMaterial({ map: gravelTex, roughness: 1, polygonOffset: true, polygonOffsetFactor: -1 }),
    fieldMats: { stubble: fieldMat("stubble"), plowed: fieldMat("plowed"), pasture: fieldMat("pasture") },
    white: new THREE.MeshStandardMaterial({ color: 0xf4f1ea, roughness: 0.7 }),
    red: new THREE.MeshStandardMaterial({ color: 0xa82a2a, roughness: 0.8 }),
    metalRoof: new THREE.MeshStandardMaterial({ color: 0x5c6068, roughness: 0.45, metalness: 0.5 }),
    steel: new THREE.MeshStandardMaterial({ color: 0xb4b8bc, roughness: 0.35, metalness: 0.8 }),
    wood: new THREE.MeshStandardMaterial({ color: 0x6a5038, roughness: 0.95 }),
    bale: new THREE.MeshStandardMaterial({ color: 0xd4b464, roughness: 1 }),
    wire: new THREE.LineBasicMaterial({ color: 0x222222 }),
    windowMat: new THREE.MeshPhysicalMaterial({ color: 0x24344a, roughness: 0.08, metalness: 0.3, clearcoat: 1 }),
    silo: new THREE.MeshStandardMaterial({ color: 0xcfc6b6, roughness: 0.8 }),
    brick: new THREE.MeshStandardMaterial({ color: 0x8a4a3a, roughness: 0.9 }),
  };

  const chunks = Array.from({ length: NCHUNK }, (_, i) => buildChunk(sh, i));
  for (const c of chunks) scene.add(c.group);

  // distant terrain under and beyond the chunks (hills fade into haze)
  {
    const geo = new THREE.PlaneGeometry(4400, 3200, 220, 160).rotateX(-Math.PI / 2);
    const p = geo.attributes.position as THREE.BufferAttribute;
    const cols = new Float32Array(p.count * 3);
    const col = new THREE.Color();
    for (let i = 0; i < p.count; i++) {
      const x = p.getX(i) + 600;
      const z = p.getZ(i);
      const az = Math.abs(z);
      p.setY(i, heightAt(x, z) - (1 - smooth(az, 130, 150)) * 1.6);
      groundColor(x, z, col).toArray(cols, i * 3);
    }
    geo.setAttribute("color", new THREE.BufferAttribute(cols, 3));
    geo.computeVertexNormals();
    const far = new THREE.Mesh(geo, sh.groundMat);
    far.position.x = 600;
    far.receiveShadow = true;
    scene.add(far);
  }

  const blob = blobTexture();
  const city = new THREE.Mesh(
    new THREE.PlaneGeometry(1000, 125),
    new THREE.MeshBasicMaterial({ map: cityTexture(), transparent: true, opacity: 0.5, fog: false, depthWrite: false, color: 0xe8e0ec }),
  );
  city.position.set(-1350, 48, -40);
  city.rotation.y = Math.PI / 2;
  scene.add(city);

  const cloudTex = cloudTexture();
  const cr = rng(42);
  for (let i = 0; i < 26; i++) {
    const s = new THREE.Sprite(new THREE.SpriteMaterial({ map: cloudTex, fog: false, depthWrite: false, opacity: 0.75 + cr() * 0.2, color: 0xfff2e6 }));
    const w = 160 + cr() * 240;
    s.scale.set(w, w * (0.32 + cr() * 0.15), 1);
    s.position.set(-900 + cr() * 2400, 150 + cr() * 160, (cr() < 0.5 ? -1 : 1) * (200 + cr() * 900));
    scene.add(s);
  }

  const mine = buildCar(0xf4a8c0, true, blob);
  mine.car.position.set(0, 0.03, LANE_Z);
  scene.add(mine.car);
  const other = buildCar(0x3a6ea8, false, blob);
  other.car.rotation.y = Math.PI;
  other.car.position.set(442, 0.03, -LANE_Z);
  scene.add(other.car);

  const signGroup = new THREE.Group();
  const panel = new THREE.Mesh(new THREE.PlaneGeometry(4.8, 2.1), new THREE.MeshStandardMaterial({ map: signTexture(farmName), roughness: 0.5 }));
  panel.position.y = 3.6;
  signGroup.add(panel);
  const back = new THREE.Mesh(new THREE.PlaneGeometry(4.8, 2.1), sh.steel);
  back.rotation.y = Math.PI;
  back.position.set(0, 3.6, -0.02);
  signGroup.add(back);
  for (const x of [-1.6, 1.6]) {
    const post = new THREE.Mesh(new THREE.BoxGeometry(0.12, 4.6, 0.12), sh.steel);
    post.position.set(x, 2.3, -0.08);
    signGroup.add(post);
  }
  signGroup.traverse((m) => (m.castShadow = true));
  signGroup.rotation.y = -Math.PI / 2;
  signGroup.position.set(-9999, 0, 7);
  scene.add(signGroup);

  const camera = new THREE.PerspectiveCamera(45, 1, 0.1, 6000);
  const camPos = new THREE.Vector3();
  const look = new THREE.Vector3();
  let t = 0;
  let signPlaced = false;

  const drive: Drive = {
    scene,
    camera,
    engine: 0.62,
    update(dt, aspect) {
      t += dt;
      const car = mine.car;
      car.position.x += SPEED * dt;
      for (const w of mine.wheels) w.rotation.z -= (SPEED / 0.34) * dt;
      mine.body.position.y = Math.sin(t * 9.3) * 0.006 + Math.sin(t * 2.1) * 0.004;
      mine.body.rotation.x = Math.sin(t * 1.3) * 0.006;
      mine.body.rotation.z = Math.sin(t * 0.9) * 0.004;
      other.car.position.x -= 24 * dt;
      for (const w of other.wheels) w.rotation.z -= (24 / 0.34) * dt;
      if (other.car.position.x < car.position.x - 200) other.car.position.x = car.position.x + 700;
      for (const c of chunks) {
        if (c.cx + c.shift + CHUNK / 2 < car.position.x - 240) {
          c.shift += RING;
          c.group.position.x = c.shift;
        }
      }
      const x = car.position.x;
      const z = car.position.z;
      if (t < DRIVE_SHOTS[0]) {
        const u = t / DRIVE_SHOTS[0];
        camPos.set(x + 9 - u * 2.5, 1.15 + u * 0.3, z - 5.2);
        look.set(x - 3, 1.0, z - 0.6);
      } else if (t < DRIVE_SHOTS[1]) {
        const u = (t - DRIVE_SHOTS[0]) / (DRIVE_SHOTS[1] - DRIVE_SHOTS[0]);
        const e = u * u * (3 - 2 * u);
        camPos.set(x - 48 + e * 34, 56 - e * 24, z + 9 - e * 3);
        look.set(x + 30, 0, z - 2);
      } else if (t < DRIVE_SHOTS[2]) {
        const u = (t - DRIVE_SHOTS[1]) / (DRIVE_SHOTS[2] - DRIVE_SHOTS[1]);
        camPos.set(x - 1.6 + u * 2.8, 1.15, z + 8.4);
        look.set(x + 0.6, 0.85, z);
      } else {
        if (!signPlaced) {
          signPlaced = true;
          signGroup.position.x = x + 66;
        }
        const u = Math.min(1, (t - DRIVE_SHOTS[2]) / 4);
        camPos.set(x - 10 + u * 1.5, 2.8 - u * 0.4, z - 1.7);
        look.set(x + 24, 1.5, z + 1.4);
      }
      camera.position.copy(camPos);
      camera.lookAt(look);
      camera.aspect = aspect;
      camera.updateProjectionMatrix();
      sky.position.copy(camPos);
      sun.target.position.set(x + 10, 0, z);
      sun.position.copy(sun.target.position).addScaledVector(sunDir, 120);
      drive.engine = 0.64 + Math.sin(t * 0.45) * 0.05;
    },
    dispose() {
      scene.traverse((o) => {
        const m = o as THREE.Mesh;
        m.geometry?.dispose();
        const mats = Array.isArray(m.material) ? m.material : m.material ? [m.material] : [];
        for (const mat of mats) {
          for (const v of Object.values(mat)) if (v instanceof THREE.Texture) v.dispose();
          mat.dispose();
        }
      });
      env.dispose();
      pmrem.dispose();
    },
  };
  return drive;
}

