/**
 * FALLBACK loft/bake generator only — do NOT use as primary hero art.
 * v7+ primary path: `scripts/import-cc0-models.mjs` (Quaternius / KayKit / Kenney CC0).
 * Kept for regenerating atlases or emergency procedural stand-ins.
 *
 * Usage: cd web-3d-game && node ../scripts/bake-ios-models.mjs
 */
import { mkdir, writeFile, copyFile } from "node:fs/promises";
import { createWriteStream } from "node:fs";
import { join, dirname } from "node:path";
import { fileURLToPath } from "node:url";
import { createRequire } from "node:module";
const __dirname = dirname(fileURLToPath(import.meta.url));
const root = join(__dirname, "..");
const webRoot = join(root, "web-3d-game");
const outIOS = join(root, "HorseGame", "Models");
const outWeb = join(webRoot, "public", "models");

const require = createRequire(join(webRoot, "package.json"));

// Minimal browser polyfills for three.js exporters under Node
if (typeof globalThis.Blob === "undefined") {
  globalThis.Blob = class Blob {
    constructor(parts = [], opts = {}) {
      this.parts = parts;
      this.type = opts.type || "";
    }
    async arrayBuffer() {
      const bufs = this.parts.map((p) => {
        if (p instanceof ArrayBuffer) return Buffer.from(p);
        if (ArrayBuffer.isView(p)) return Buffer.from(p.buffer, p.byteOffset, p.byteLength);
        return Buffer.from(String(p));
      });
      return Buffer.concat(bufs).buffer;
    }
  };
}
if (typeof globalThis.FileReader === "undefined") {
  globalThis.FileReader = class FileReader {
    constructor() {
      this.result = null;
      this.onload = null;
      this.onloadend = null;
      this.onerror = null;
      this.readyState = 0;
    }
    readAsArrayBuffer(blob) {
      this.readyState = 1;
      Promise.resolve()
        .then(async () => {
          this.result = await blob.arrayBuffer();
          this.readyState = 2;
          const ev = { target: this };
          this.onload?.(ev);
          this.onloadend?.(ev);
        })
        .catch((e) => {
          this.onerror?.(e);
          this.onloadend?.({ target: this });
        });
    }
  };
}
if (typeof globalThis.URL === "undefined") {
  globalThis.URL = { createObjectURL: () => "", revokeObjectURL: () => {} };
}

console.log("[bake] loading three…");
const THREE = await import(join(webRoot, "node_modules/three/build/three.module.js"));
const { GLTFExporter } = await import(join(webRoot, "node_modules/three/examples/jsm/exporters/GLTFExporter.js"));
const { OBJExporter } = await import(join(webRoot, "node_modules/three/examples/jsm/exporters/OBJExporter.js"));
const { USDZExporter } = await import(join(webRoot, "node_modules/three/examples/jsm/exporters/USDZExporter.js"));
console.log("[bake] three r" + (THREE.REVISION || "?"));

function densify(ctrl, count) {
  const out = [];
  const x0 = ctrl[0].x;
  const x1 = ctrl[ctrl.length - 1].x;
  for (let j = 0; j < count; j++) {
    const x = x0 + ((x1 - x0) * j) / (count - 1);
    out.push(sample(ctrl, x));
  }
  return out;
}

function sample(tab, x) {
  let i = 0;
  while (i < tab.length - 2 && !(x >= tab[i + 1].x || tab[i].x >= tab[i + 1].x)) {
    // stations decrease in x for horse body (chest→haunch); handle both orders
    i++;
  }
  // Find segment containing x (supports decreasing x like Horse3DNode)
  i = 0;
  if (tab[0].x > tab[tab.length - 1].x) {
    while (i < tab.length - 2 && x < tab[i + 1].x) i++;
  } else {
    while (i < tab.length - 2 && x > tab[i + 1].x) i++;
  }
  const a = tab[i];
  const b = tab[Math.min(i + 1, tab.length - 1)];
  const pa = tab[Math.max(0, i - 1)];
  const pb = tab[Math.min(tab.length - 1, i + 2)];
  const h = a.x - b.x;
  if (Math.abs(h) < 1e-5) return { ...a };
  const t = (a.x - x) / h;
  const t2 = t * t;
  const t3 = t2 * t;
  const herm = (col) => {
    const ma = ((col(b) - col(pa)) / (pa.x - b.x || 1e-5)) * h;
    const mb = ((col(pb) - col(a)) / (a.x - pb.x || 1e-5)) * h;
    return (
      (2 * t3 - 3 * t2 + 1) * col(a) +
      (t3 - 2 * t2 + t) * ma +
      (-2 * t3 + 3 * t2) * col(b) +
      (t3 - t2) * mb
    );
  };
  return {
    x,
    cy: herm((s) => s.cy),
    rx: Math.max(0.008, herm((s) => s.rx)),
    ry: Math.max(0.012, herm((s) => s.ry)),
    sag: Math.max(0, herm((s) => s.sag || 0)),
  };
}

/** Dense closed loft along +X — same topology as GeometryKit3D / Horse3DNode */
function loftGeo(stations, radial = 48, capEnds = true) {
  const R = radial;
  const positions = [];
  const normals = [];
  const colors = [];
  const uvs = [];
  const indices = [];

  for (let si = 0; si < stations.length; si++) {
    const s = stations[si];
    const u = si / (stations.length - 1);
    for (let r = 0; r < R; r++) {
      const a = (r / R) * Math.PI * 2;
      const ca = Math.cos(a);
      const sa = Math.sin(a);
      const sagY = (s.sag || 0) * Math.max(0, -sa);
      const py = s.cy + sa * s.ry - sagY;
      const pz = ca * s.rx;
      positions.push(s.x, py, pz);
      let nx = 0;
      let ny = sa / Math.max(0.001, s.ry);
      let nz = ca / Math.max(0.001, s.rx);
      const len = Math.max(0.001, Math.hypot(nx, ny, nz));
      nx /= len;
      ny /= len;
      nz /= len;
      normals.push(nx, ny, nz);
      const shade = 0.72 + 0.28 * Math.max(0, sa); // subtle muscle/underside AO
      colors.push(shade, shade * 0.97, shade * 0.94);
      uvs.push(u, r / R);
    }
  }

  for (let si = 1; si < stations.length; si++) {
    const prev = (si - 1) * R;
    const curr = si * R;
    for (let r = 0; r < R; r++) {
      const r2 = (r + 1) % R;
      const a = prev + r;
      const b = prev + r2;
      const c = curr + r;
      const d = curr + r2;
      indices.push(a, b, c, b, d, c);
    }
  }

  if (capEnds) {
    const first = stations[0];
    const last = stations[stations.length - 1];
    const startCenter = positions.length / 3;
    positions.push(first.x, first.cy, 0);
    normals.push(-1, 0, 0);
    colors.push(0.9, 0.88, 0.86);
    uvs.push(0, 0.5);
    for (let r = 0; r < R; r++) {
      indices.push(startCenter, r, (r + 1) % R);
    }
    const endCenter = positions.length / 3;
    const base = (stations.length - 1) * R;
    positions.push(last.x, last.cy, 0);
    normals.push(1, 0, 0);
    colors.push(0.9, 0.88, 0.86);
    uvs.push(1, 0.5);
    for (let r = 0; r < R; r++) {
      indices.push(endCenter, base + ((r + 1) % R), base + r);
    }
  }

  const geo = new THREE.BufferGeometry();
  geo.setAttribute("position", new THREE.Float32BufferAttribute(positions, 3));
  geo.setAttribute("normal", new THREE.Float32BufferAttribute(normals, 3));
  geo.setAttribute("color", new THREE.Float32BufferAttribute(colors, 3));
  geo.setAttribute("uv", new THREE.Float32BufferAttribute(uvs, 2));
  geo.setIndex(indices);
  geo.computeBoundingSphere();
  return geo;
}

function satinMat(color, roughness = 0.72) {
  return new THREE.MeshStandardMaterial({
    color,
    roughness,
    metalness: 0.02,
    vertexColors: true,
  });
}

function matteMat(color, roughness = 0.82) {
  return new THREE.MeshStandardMaterial({
    color,
    roughness,
    metalness: 0,
  });
}

/** Thin ribbon strand as a tapered strip mesh (authored, not runtime plane card) */
function ribbonStrand(points, width = 0.02, segs = 8) {
  const positions = [];
  const normals = [];
  const indices = [];
  for (let i = 0; i < points.length; i++) {
    const p = points[i];
    const t = i / (points.length - 1);
    const w = width * (1 - t * 0.55);
    const prev = points[Math.max(0, i - 1)];
    const next = points[Math.min(points.length - 1, i + 1)];
    const tx = next.x - prev.x;
    const ty = next.y - prev.y;
    const tz = next.z - prev.z;
    const len = Math.max(1e-5, Math.hypot(tx, ty, tz));
    // side ≈ cross(tangent, up-ish)
    let sx = -tz / len;
    let sy = 0;
    let sz = tx / len;
    const sl = Math.max(1e-5, Math.hypot(sx, sy, sz));
    sx = (sx / sl) * w;
    sz = (sz / sl) * w;
    positions.push(p.x - sx, p.y, p.z - sz, p.x + sx, p.y, p.z + sz);
    normals.push(0, 1, 0, 0, 1, 0);
  }
  for (let i = 0; i < points.length - 1; i++) {
    const a = i * 2;
    indices.push(a, a + 1, a + 2, a + 1, a + 3, a + 2);
  }
  const geo = new THREE.BufferGeometry();
  geo.setAttribute("position", new THREE.Float32BufferAttribute(positions, 3));
  geo.setAttribute("normal", new THREE.Float32BufferAttribute(normals, 3));
  geo.setIndex(indices);
  geo.computeVertexNormals();
  return geo;
}

function buildMorgan() {
  const root = new THREE.Group();
  root.name = "morgan";

  // Body control stations (from Horse3DNode) — densified to 96 rings × 56 radial
  const bodyCtrl = [
    { x: 0.96, cy: 1.1, rx: 0.02, ry: 0.04, sag: 0 },
    { x: 0.9, cy: 1.12, rx: 0.055, ry: 0.1, sag: 0 },
    { x: 0.82, cy: 1.145, rx: 0.11, ry: 0.2, sag: 0 },
    { x: 0.72, cy: 1.165, rx: 0.155, ry: 0.275, sag: 0 },
    { x: 0.58, cy: 1.185, rx: 0.195, ry: 0.33, sag: 0 },
    { x: 0.42, cy: 1.195, rx: 0.215, ry: 0.35, sag: 0.045 },
    { x: 0.26, cy: 1.195, rx: 0.218, ry: 0.345, sag: 0.06 },
    { x: 0.1, cy: 1.188, rx: 0.212, ry: 0.325, sag: 0.052 },
    { x: -0.06, cy: 1.182, rx: 0.205, ry: 0.305, sag: 0.035 },
    { x: -0.22, cy: 1.19, rx: 0.2, ry: 0.295, sag: 0.02 },
    { x: -0.38, cy: 1.205, rx: 0.205, ry: 0.31, sag: 0 },
    { x: -0.52, cy: 1.215, rx: 0.215, ry: 0.33, sag: 0 },
    { x: -0.64, cy: 1.2, rx: 0.19, ry: 0.29, sag: 0 },
    { x: -0.74, cy: 1.165, rx: 0.145, ry: 0.22, sag: 0 },
    { x: -0.82, cy: 1.135, rx: 0.09, ry: 0.14, sag: 0 },
    { x: -0.88, cy: 1.115, rx: 0.04, ry: 0.07, sag: 0 },
    { x: -0.92, cy: 1.105, rx: 0.015, ry: 0.03, sag: 0 },
  ];
  const coat = satinMat(0x8a5a3c, 0.78);
  const body = new THREE.Mesh(loftGeo(densify(bodyCtrl, 96), 56, true), coat);
  body.name = "coat_body";
  body.castShadow = true;
  root.add(body);

  // Neck
  const neckCtrl = [
    { x: 0, cy: 0, rx: 0.12, ry: 0.13, sag: 0 },
    { x: 0.14, cy: 0.1, rx: 0.11, ry: 0.12, sag: 0 },
    { x: 0.28, cy: 0.22, rx: 0.1, ry: 0.11, sag: 0 },
    { x: 0.4, cy: 0.34, rx: 0.095, ry: 0.105, sag: 0 },
    { x: 0.5, cy: 0.44, rx: 0.09, ry: 0.1, sag: 0 },
    { x: 0.58, cy: 0.5, rx: 0.085, ry: 0.095, sag: 0 },
  ];
  const neck = new THREE.Mesh(loftGeo(densify(neckCtrl, 40), 40, true), coat);
  neck.name = "coat_neck";
  neck.position.set(0.52, 1.26, 0);
  neck.rotation.z = -0.98;
  neck.castShadow = true;
  root.add(neck);

  // Head
  const headCtrl = [
    { x: 0, cy: 0.02, rx: 0.072, ry: 0.095, sag: 0.02 },
    { x: 0.08, cy: 0.01, rx: 0.088, ry: 0.11, sag: 0.042 },
    { x: 0.18, cy: 0, rx: 0.092, ry: 0.115, sag: 0.05 },
    { x: 0.3, cy: -0.02, rx: 0.08, ry: 0.098, sag: 0.03 },
    { x: 0.42, cy: -0.04, rx: 0.068, ry: 0.08, sag: 0.015 },
    { x: 0.52, cy: -0.05, rx: 0.056, ry: 0.066, sag: 0.008 },
    { x: 0.6, cy: -0.04, rx: 0.042, ry: 0.05, sag: 0 },
    { x: 0.66, cy: -0.02, rx: 0.022, ry: 0.028, sag: 0 },
  ];
  const head = new THREE.Mesh(loftGeo(densify(headCtrl, 44), 40, true), coat);
  head.name = "coat_head";
  head.position.set(0.92, 1.6, 0);
  head.rotation.z = -0.28;
  head.castShadow = true;
  root.add(head);

  // Legs — vertical tapered cylinders (continuous volumes, grounded)
  const legMat = coat;
  const legOffsets = [
    [0.34, 0.105, true],
    [0.34, -0.105, true],
    [-0.38, 0.11, false],
    [-0.38, -0.11, false],
  ];
  for (const [lx, lz, front] of legOffsets) {
    const upperH = front ? 0.42 : 0.44;
    const upper = new THREE.Mesh(new THREE.CylinderGeometry(0.036, 0.048, upperH, 20, 6), legMat);
    upper.position.set(lx, 0.98 - upperH / 2, lz);
    upper.name = "coat_leg";
    upper.castShadow = true;
    root.add(upper);
    const lower = new THREE.Mesh(new THREE.CylinderGeometry(0.026, 0.032, 0.36, 16, 4), legMat);
    lower.position.set(lx, 0.98 - upperH - 0.18, lz);
    lower.castShadow = true;
    root.add(lower);
    const sock = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.034, 0.14, 14, 3), matteMat(0xf0f0f0, 0.9));
    sock.name = "sock";
    sock.position.set(lx, 0.20, lz);
    root.add(sock);
    const hoof = new THREE.Mesh(new THREE.SphereGeometry(0.038, 16, 12), matteMat(0x1e1e1e, 0.92));
    hoof.name = "hoof";
    hoof.scale.set(1.15, 0.45, 1.3);
    hoof.position.set(lx, 0.08, lz + 0.01);
    root.add(hoof);
  }

  // Mane — many thin ribbon strands (authored geometry, not one block)
  const maneMat = matteMat(0x1a120e, 0.74);
  const maneGroup = new THREE.Group();
  maneGroup.name = "mane";
  for (let layer = 0; layer < 4; layer++) {
    for (let i = 0; i < 42; i++) {
      const t = i / 41;
      const pts = [];
      const baseX = 0.55 + t * 0.4;
      const baseY = 1.55 - t * 0.05 - layer * 0.015;
      const baseZ = (t - 0.5) * 0.12 + (layer - 1.5) * 0.018;
      for (let k = 0; k <= 10; k++) {
        const u = k / 10;
        pts.push({
          x: baseX + u * 0.08,
          y: baseY - u * (0.22 + t * 0.16 + layer * 0.03) + Math.sin(u * 3 + i) * 0.012,
          z: baseZ + Math.sin(u * 4 + i * 0.3) * 0.01 * (1 - u * 0.3),
        });
      }
      const strand = new THREE.Mesh(ribbonStrand(pts, 0.012 + (i % 3) * 0.004), maneMat);
      strand.name = "mane_strand";
      maneGroup.add(strand);
    }
  }
  // Forelock
  for (let i = 0; i < 14; i++) {
    const pts = [];
    for (let k = 0; k <= 8; k++) {
      const u = k / 8;
      pts.push({
        x: 0.95 + u * 0.12,
        y: 1.72 - u * 0.18,
        z: (i - 6.5) * 0.01,
      });
    }
    maneGroup.add(new THREE.Mesh(ribbonStrand(pts, 0.01), maneMat));
  }
  root.add(maneGroup);

  // Tail — many thin strands
  const tailGroup = new THREE.Group();
  tailGroup.name = "tail";
  for (let i = 0; i < 36; i++) {
    const pts = [];
    const z0 = (i - 17.5) * 0.012;
    for (let k = 0; k <= 12; k++) {
      const u = k / 12;
      pts.push({
        x: -0.82 - u * 0.08,
        y: 1.16 - u * (0.55 + (i % 5) * 0.03) + Math.sin(u * 2.5 + i) * 0.02,
        z: z0 + Math.sin(u * 3 + i * 0.2) * 0.015,
      });
    }
    tailGroup.add(new THREE.Mesh(ribbonStrand(pts, 0.014 + (i % 4) * 0.004), maneMat));
  }
  root.add(tailGroup);

  // Saddle + pad (simple authored volumes)
  const pad = new THREE.Mesh(
    new THREE.BoxGeometry(0.34, 0.04, 0.38),
    matteMat(0x3a4a58, 0.7),
  );
  pad.position.set(0.04, 1.36, 0);
  root.add(pad);
  const seat = new THREE.Mesh(
    new THREE.BoxGeometry(0.28, 0.08, 0.32),
    satinMat(0x5a3820, 0.55),
  );
  seat.position.set(0.04, 1.42, 0);
  seat.name = "seat";
  root.add(seat);

  // Empty seat marker for parenting
  const seatAnchor = new THREE.Object3D();
  seatAnchor.name = "seatAnchor";
  seatAnchor.position.set(0.04, 1.42, 0);
  root.add(seatAnchor);

  return root;
}

function softCapsuleGeo(radius, height, radial = 16, heightSegs = 10) {
  // Continuous limb volume (capsule loft) — no ball joints
  const stations = [];
  const half = height / 2;
  for (let i = 0; i <= heightSegs; i++) {
    const t = i / heightSegs;
    const y = -half + t * height;
    let r = radius;
    if (t < 0.15) r = radius * Math.sin((t / 0.15) * (Math.PI / 2));
    else if (t > 0.85) r = radius * Math.sin(((1 - t) / 0.15) * (Math.PI / 2));
    stations.push({ x: y, cy: 0, rx: Math.max(0.004, r), ry: Math.max(0.004, r), sag: 0 });
  }
  const geo = loftGeo(stations, radial, true);
  // loft is along X; rotate usage at mesh level
  return geo;
}

function buildRider() {
  const root = new THREE.Group();
  root.name = "rider";
  const skin = satinMat(0xe8c4a8, 0.5);
  skin.vertexColors = false;
  const pants = satinMat(0xc4ad7a, 0.58);
  pants.vertexColors = false;
  const shirt = satinMat(0x9e3834, 0.52);
  shirt.vertexColors = false;
  const boot = satinMat(0x47291a, 0.48);
  boot.vertexColors = false;
  const hair = matteMat(0x3a2818, 0.65);
  const helmet = satinMat(0x1e2a48, 0.4);
  helmet.vertexColors = false;

  // Hips / pelvis — seated height relative to seatAnchor (y≈0 at seat)
  const hipY = 0.08;
  const pelvis = new THREE.Mesh(softCapsuleGeo(0.09, 0.22), pants);
  pelvis.rotation.z = Math.PI / 2;
  pelvis.position.set(0, hipY, 0);
  root.add(pelvis);

  // Thighs well OUTSIDE barrel (±0.48) — baked seated pose, no limb clip
  for (const side of [-1, 1]) {
    const thigh = new THREE.Mesh(new THREE.CylinderGeometry(0.048, 0.052, 0.32, 16, 4), pants);
    thigh.name = "thigh";
    thigh.position.set(0.1, hipY - 0.04, side * 0.48);
    thigh.rotation.z = 1.05;
    thigh.rotation.x = side * 0.55;
    root.add(thigh);
    const shin = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.044, 0.28, 14, 3), pants);
    shin.name = "shin";
    shin.position.set(0.28, hipY - 0.22, side * 0.5);
    shin.rotation.z = 0.15;
    root.add(shin);
    const bootM = new THREE.Mesh(new THREE.CylinderGeometry(0.036, 0.04, 0.2, 12, 3), boot);
    bootM.name = "boot";
    bootM.position.set(0.34, hipY - 0.42, side * 0.5);
    bootM.rotation.z = 0.2;
    root.add(bootM);
  }

  // Torso
  const torso = new THREE.Mesh(softCapsuleGeo(0.11, 0.36), shirt);
  torso.rotation.z = Math.PI / 2;
  torso.position.set(0, hipY + 0.28, 0);
  root.add(torso);

  // Arms
  for (const side of [-1, 1]) {
    const arm = new THREE.Mesh(softCapsuleGeo(0.032, 0.26), skin);
    arm.position.set(0.06, hipY + 0.4, side * 0.16);
    arm.rotation.z = 0.55;
    arm.rotation.x = side * 0.35;
    root.add(arm);
    const forearm = new THREE.Mesh(softCapsuleGeo(0.028, 0.22), skin);
    forearm.position.set(0.18, hipY + 0.28, side * 0.14);
    forearm.rotation.z = 1.0;
    root.add(forearm);
    // Palm + fingers
    const palm = new THREE.Mesh(new THREE.BoxGeometry(0.04, 0.055, 0.028), skin);
    palm.position.set(0.28, hipY + 0.2, side * 0.12);
    root.add(palm);
    for (let f = 0; f < 4; f++) {
      const finger = new THREE.Mesh(softCapsuleGeo(0.006, 0.032), skin);
      finger.position.set(0.3, hipY + 0.16, side * 0.12 + (f - 1.5) * 0.01);
      finger.rotation.z = 0.4;
      root.add(finger);
    }
  }

  // Head
  const head = new THREE.Mesh(new THREE.SphereGeometry(0.095, 32, 24), skin);
  head.scale.set(0.92, 1.06, 0.88);
  head.position.set(0, hipY + 0.55, 0);
  root.add(head);
  const helm = new THREE.Mesh(new THREE.SphereGeometry(0.1, 28, 20), helmet);
  helm.scale.set(1.05, 0.82, 1.05);
  helm.position.set(0, hipY + 0.58, -0.01);
  root.add(helm);

  // Eyes
  for (const side of [-1, 1]) {
    const white = new THREE.Mesh(new THREE.SphereGeometry(0.014, 12, 10), matteMat(0xf2f2f2));
    white.position.set(0.078, hipY + 0.56, side * 0.032);
    root.add(white);
    const iris = new THREE.Mesh(new THREE.SphereGeometry(0.008, 10, 8), matteMat(0x2a1e14));
    iris.position.set(0.088, hipY + 0.56, side * 0.032);
    root.add(iris);
  }
  const nose = new THREE.Mesh(new THREE.SphereGeometry(0.014, 12, 10), skin);
  nose.scale.set(0.65, 0.85, 0.55);
  nose.position.set(0.092, hipY + 0.54, 0);
  root.add(nose);

  // Hair pony
  for (let i = 0; i < 12; i++) {
    const lock = new THREE.Mesh(softCapsuleGeo(0.018, 0.26), hair);
    lock.position.set(-0.06 - i * 0.008, hipY + 0.42 - i * 0.015, -0.08);
    lock.rotation.z = 0.95;
    root.add(lock);
  }

  return root;
}

function buildMeadowClump() {
  const root = new THREE.Group();
  root.name = "meadow_clump";
  const greens = [0x6a9a40, 0x5a8a38, 0x7aaa48, 0x8aba52, 0x4e7a30];
  // Dense overlapping short blade meshes (authored clump, instanced in world)
  for (let i = 0; i < 48; i++) {
    const h = 0.12 + (i % 7) * 0.025;
    const w = 0.04 + (i % 5) * 0.012;
    const blade = new THREE.Mesh(
      new THREE.PlaneGeometry(w, h, 1, 4),
      new THREE.MeshStandardMaterial({
        color: greens[i % greens.length],
        roughness: 0.9,
        side: THREE.FrontSide,
      }),
    );
    // Soft taper
    const pos = blade.geometry.attributes.position;
    for (let vi = 0; vi < pos.count; vi++) {
      const y = pos.getY(vi);
      const t = (y + h / 2) / h;
      pos.setX(vi, pos.getX(vi) * Math.max(0.4, 1 - t * 0.45));
    }
    blade.geometry.translate(0, h / 2, 0);
    blade.geometry.computeVertexNormals();
    const a = (i / 48) * Math.PI * 2;
    const r = (i % 8) * 0.04;
    blade.position.set(Math.cos(a) * r, 0, Math.sin(a) * r);
    blade.rotation.y = a + (i % 3) * 0.4;
    blade.rotation.z = ((i % 5) - 2) * 0.08;
    root.add(blade);
  }
  return root;
}

function buildTree() {
  const root = new THREE.Group();
  root.name = "tree";
  const bark = satinMat(0x6e5038, 0.82);
  bark.vertexColors = false;
  const trunk = new THREE.Mesh(new THREE.CylinderGeometry(0.12, 0.22, 2.7, 14, 6), bark);
  trunk.position.y = 1.35;
  root.add(trunk);
  const leafCols = [0x4a7a36, 0x5f8e42, 0x3a652c];
  for (let i = 0; i < 120; i++) {
    const leaf = new THREE.Mesh(
      new THREE.PlaneGeometry(0.28, 0.2),
      new THREE.MeshStandardMaterial({
        color: leafCols[i % 3],
        roughness: 0.88,
        side: THREE.DoubleSide,
      }),
    );
    const a = Math.random() * Math.PI * 2;
    const elev = 0.25 + Math.random() * 0.95;
    const r = 0.3 + Math.random() * 1.2;
    leaf.position.set(
      Math.cos(a) * Math.sin(elev) * r,
      2.35 + Math.cos(elev) * r * 0.9,
      Math.sin(a) * Math.sin(elev) * r,
    );
    leaf.rotation.set(Math.random(), a, Math.random());
    root.add(leaf);
  }
  return root;
}

function buildCloudPuff() {
  const root = new THREE.Group();
  root.name = "cloud_puff";
  // Soft white volumes — single-sided opaque for stable GLB/USDZ export
  const mat = new THREE.MeshStandardMaterial({
    color: 0xffffff,
    roughness: 1,
    metalness: 0,
    emissive: 0xf8f6f2,
    emissiveIntensity: 0.35,
  });
  const blobs = [
    [0, 0, 0, 1.2],
    [0.9, 0.1, 0.2, 0.95],
    [-0.85, 0.05, -0.15, 0.9],
    [0.35, 0.25, -0.4, 0.7],
    [-0.3, 0.2, 0.45, 0.75],
    [0.15, -0.15, 0.1, 0.85],
  ];
  for (const [x, y, z, s] of blobs) {
    const m = new THREE.Mesh(new THREE.SphereGeometry(1, 24, 16), mat.clone());
    m.scale.set(s * 1.4, s * 0.7, s * 1.1);
    m.position.set(x, y, z);
    root.add(m);
  }
  return root;
}

/** Soft alpha grass billboard atlas (PNG) */
async function bakeGrassAtlas(dest) {
  // Pure procedural PNG without canvas deps — write a minimal RGBA via pngjs if available,
  // else a simple uncompressed TGA-like fallback using raw + sharp-free PPM and convert…
  // Use three's DataTexture path: write raw RGBA and encode PNG with 'pngjs' or manual.
  let PNG;
  try {
    PNG = (await import(join(webRoot, "node_modules/pngjs/lib/png.js"))).PNG;
  } catch {
    const { execSync } = await import("node:child_process");
    execSync("npm install pngjs --no-save", { cwd: webRoot, stdio: "inherit" });
    PNG = (await import(join(webRoot, "node_modules/pngjs/lib/png.js"))).PNG;
  }
  const size = 256;
  const png = new PNG({ width: size, height: size });
  // Clear transparent
  for (let i = 0; i < size * size * 4; i++) png.data[i] = 0;
  // Soft blade silhouettes
  for (let blade = 0; blade < 28; blade++) {
    const cx = 20 + (blade % 7) * 34 + (blade % 3) * 4;
    const base = size - 8;
    const h = 90 + (blade % 5) * 22;
    const w0 = 6 + (blade % 4) * 2;
    for (let y = 0; y < h; y++) {
      const t = y / h;
      const w = w0 * (1 - t * 0.85);
      const sway = Math.sin(t * 3 + blade) * 4 * t;
      const yy = base - y;
      for (let x = -w; x <= w; x++) {
        const xx = Math.round(cx + x + sway);
        if (xx < 0 || xx >= size || yy < 0 || yy >= size) continue;
        const edge = 1 - Math.abs(x) / Math.max(0.5, w);
        const a = Math.min(255, Math.floor(edge * (1 - t * 0.3) * 255));
        const i = (yy * size + xx) * 4;
        const g = 70 + (blade % 5) * 18 + Math.floor(t * 40);
        png.data[i] = 40 + (blade % 3) * 10;
        png.data[i + 1] = Math.min(255, g);
        png.data[i + 2] = 30 + (blade % 4) * 8;
        png.data[i + 3] = Math.max(png.data[i + 3], a);
      }
    }
  }
  await new Promise((resolve, reject) => {
    png.pack().pipe(createWriteStream(dest)).on("finish", resolve).on("error", reject);
  });
}

async function exportAll(name, object3d) {
  const gltfExporter = new GLTFExporter();
  const objExporter = new OBJExporter();
  const usdzExporter = new USDZExporter();

  // GLB
  const glb = await gltfExporter.parseAsync(object3d, { binary: true });
  const glbBuf = Buffer.from(glb);
  await writeFile(join(outIOS, `${name}.glb`), glbBuf);
  await writeFile(join(outWeb, `${name}.glb`), glbBuf);

  // OBJ (+ embedded-ish materials via exporter string)
  const objStr = objExporter.parse(object3d);
  await writeFile(join(outIOS, `${name}.obj`), objStr);
  await writeFile(join(outWeb, `${name}.obj`), objStr);

  // USDZ (best for SceneKit / RealityKit on device)
  try {
    const clone = object3d.clone(true);
    clone.traverse((o) => {
      if (!o.isMesh) return;
      const mats = Array.isArray(o.material) ? o.material : [o.material];
      for (const m of mats) {
        if (!m) continue;
        m.side = THREE.FrontSide;
        m.transparent = false;
        m.opacity = 1;
      }
    });
    const usdz = await usdzExporter.parse(clone);
    if (usdz) {
      const usdzBuf = Buffer.from(usdz);
      await writeFile(join(outIOS, `${name}.usdz`), usdzBuf);
      await writeFile(join(outWeb, `${name}.usdz`), usdzBuf);
    }
  } catch (e) {
    console.warn(`USDZ export failed for ${name}:`, e.message || e);
  }

  console.log(
    `baked ${name}: verts≈`,
    (() => {
      let n = 0;
      object3d.traverse((o) => {
        if (o.isMesh && o.geometry) n += o.geometry.attributes.position?.count || 0;
      });
      return n;
    })(),
  );
}

async function main() {
  console.log("[bake] mkdir", outIOS);
  await mkdir(outIOS, { recursive: true });
  await mkdir(outWeb, { recursive: true });

  console.log("[bake] build morgan…");
  const morgan = buildMorgan();
  console.log("[bake] export morgan…");
  await exportAll("morgan", morgan);
  console.log("[bake] build rider…");
  await exportAll("rider", buildRider());
  console.log("[bake] meadow/tree/cloud…");
  await exportAll("meadow_clump", buildMeadowClump());
  await exportAll("tree", buildTree());
  await exportAll("cloud_puff", buildCloudPuff());

  const atlasPath = join(outIOS, "grass_blade_atlas.png");
  await bakeGrassAtlas(atlasPath);
  await copyFile(atlasPath, join(outWeb, "grass_blade_atlas.png"));

  // Manifest for loaders
  const manifest = {
    version: 6,
    bakedAt: new Date().toISOString(),
    models: ["morgan", "rider", "meadow_clump", "tree", "cloud_puff"],
    atlases: ["grass_blade_atlas.png"],
    formats: ["glb", "obj", "usdz"],
    note: "Dense lofted BufferGeometry authored via scripts/bake-ios-models.mjs — not runtime SCNBox.",
  };
  await writeFile(join(outIOS, "manifest.json"), JSON.stringify(manifest, null, 2));
  await writeFile(join(outWeb, "manifest.json"), JSON.stringify(manifest, null, 2));
  console.log("done →", outIOS, "and", outWeb);
}

console.log("[bake] starting main…");
try {
  await main();
  console.log("[bake] finished ok");
} catch (e) {
  console.error(e);
  process.exitCode = 1;
}
