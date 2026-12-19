/**
 * Import CC0 / redistributable GLB heroes into HorseGame/Models + web-3d-game/public/models.
 * Primary art path — bake-ios-models.mjs remains a fallback generator only.
 *
 * Sources (see HorseGame/Models/ATTRIBUTION.md):
 *   - Quaternius Farm Animals (Horse) — CC0 via OpenGameArt
 *   - KayKit Adventurers (Rogue) — CC0
 *   - Quaternius Nature pack vol.3 (grass/trees) — CC0 via OpenGameArt
 *   - Kenney Fantasy Town Kit (wood walls/planks/stall) — CC0
 *
 * Usage: node scripts/import-cc0-models.mjs
 */
import { mkdir, writeFile, copyFile, readFile } from "node:fs/promises";
import { existsSync, readFileSync, createWriteStream } from "node:fs";
import { join, dirname } from "node:path";
import { fileURLToPath } from "node:url";
import { createRequire } from "node:module";

const __dirname = dirname(fileURLToPath(import.meta.url));
const root = join(__dirname, "..");
const webRoot = join(root, "web-3d-game");
const outIOS = join(root, "HorseGame", "Models");
const outWeb = join(webRoot, "public", "models");
const srcRoot = process.env.CC0_SRC || "/tmp/cc0-models";

const require = createRequire(join(webRoot, "package.json"));

globalThis.self = globalThis;
globalThis.window = globalThis;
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
    }
    readAsArrayBuffer(blob) {
      Promise.resolve()
        .then(async () => {
          this.result = await blob.arrayBuffer();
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
if (!globalThis.URL) globalThis.URL = {};
globalThis.URL.createObjectURL = () => "blob:node";
globalThis.URL.revokeObjectURL = () => {};

const THREE = await import(join(webRoot, "node_modules/three/build/three.module.js"));
const { GLTFLoader } = await import(join(webRoot, "node_modules/three/examples/jsm/loaders/GLTFLoader.js"));
const { GLTFExporter } = await import(join(webRoot, "node_modules/three/examples/jsm/exporters/GLTFExporter.js"));
const { OBJLoader } = await import(join(webRoot, "node_modules/three/examples/jsm/loaders/OBJLoader.js"));
const { OBJExporter } = await import(join(webRoot, "node_modules/three/examples/jsm/exporters/OBJExporter.js"));

await mkdir(outIOS, { recursive: true });
await mkdir(outWeb, { recursive: true });

async function loadGLB(path) {
  const buf = readFileSync(path);
  const ab = buf.buffer.slice(buf.byteOffset, buf.byteOffset + buf.byteLength);
  return new Promise((resolve, reject) => {
    new GLTFLoader().parse(ab, "", (g) => resolve(g.scene), reject);
  });
}

function loadOBJ(path) {
  const text = readFileSync(path, "utf8");
  return new OBJLoader().parse(text);
}

function bbox(root) {
  const b = new THREE.Box3().setFromObject(root);
  return {
    size: b.getSize(new THREE.Vector3()),
    center: b.getCenter(new THREE.Vector3()),
    min: b.min.clone(),
    max: b.max.clone(),
  };
}

function groundAndCenter(root, { targetLength = null, targetHeight = null, axis = "z" } = {}) {
  const wrap = new THREE.Group();
  wrap.add(root);
  wrap.updateMatrixWorld(true);
  let b0 = bbox(wrap);
  // Center XZ, feet on y=0
  root.position.x -= b0.center.x;
  root.position.z -= b0.center.z;
  root.position.y -= b0.min.y;
  wrap.updateMatrixWorld(true);
  const b1 = bbox(wrap);
  let s = 1;
  if (targetLength != null) {
    const len = axis === "x" ? b1.size.x : b1.size.z;
    s = targetLength / Math.max(len, 0.001);
  } else if (targetHeight != null) {
    s = targetHeight / Math.max(b1.size.y, 0.001);
  }
  wrap.scale.setScalar(s);
  wrap.updateMatrixWorld(true);
  const b2 = bbox(wrap);
  wrap.position.y -= b2.min.y;
  wrap.updateMatrixWorld(true);
  return wrap;
}

function ranchTintMesh(root, mode = "horse") {
  root.traverse((o) => {
    if (!o.isMesh) return;
    o.castShadow = true;
    o.receiveShadow = true;
    const mats = Array.isArray(o.material) ? o.material : [o.material];
    const next = mats.map((m) => {
      const hex = m?.color?.getHex?.() ?? 0xffffff;
      const sm = new THREE.MeshStandardMaterial({
        metalness: 0,
        roughness: mode === "horse" ? 0.82 : 0.68,
        side: mode === "grass" ? THREE.DoubleSide : THREE.FrontSide,
      });
      const r = ((hex >> 16) & 255) / 255;
      const g = ((hex >> 8) & 255) / 255;
      const b = (hex & 255) / 255;
      const max = Math.max(r, g, b);
      const min = Math.min(r, g, b);
      const sat = max === 0 ? 0 : (max - min) / max;
      const pinkish = r > 0.55 && g < 0.55 && b > 0.45 && sat > 0.25;
      const name = `${o.name}|${sm.name || ""}`.toLowerCase();

      if (mode === "horse") {
        if (name.includes("mane") || name.includes("tail") || name.includes("hair")) {
          sm.color = new THREE.Color(0x1a1210);
        } else if (name.includes("hoof") || b < 0.15) {
          sm.color = new THREE.Color(0x1c1410);
        } else {
          // Bay Morgan ranch neutrals
          sm.color = new THREE.Color(0x6b4228);
        }
      } else if (mode === "rider") {
        if (pinkish || (r > 0.7 && g > 0.45 && b > 0.55)) {
          sm.color = new THREE.Color(0xc4a07a); // skin neutral
        } else if (name.includes("hair") || name.includes("hood")) {
          sm.color = new THREE.Color(0x3a2a1c);
        } else if (name.includes("boot") || name.includes("shoe") || name.includes("belt")) {
          sm.color = new THREE.Color(0x3a2418);
        } else if (name.includes("pant") || name.includes("leg") || name.includes("trouser")) {
          sm.color = new THREE.Color(0x3a4a62);
        } else if (max < 0.25) {
          sm.color = new THREE.Color(0x2a2218);
        } else if (b > r && b > g) {
          sm.color = new THREE.Color(0x3d5a78); // cool accent → denim/navy
        } else if (r > g + 0.15 && r > b + 0.15) {
          sm.color = new THREE.Color(0x6a3a2a); // red → brick plaid
        } else {
          sm.color = new THREE.Color(0x8a7a5c); // shirt khaki
        }
      } else if (mode === "grass") {
        sm.color = new THREE.Color([0x5f8a3a, 0x6e9a44, 0x4e7a32][Math.abs(o.id || 0) % 3]);
        sm.roughness = 0.95;
        sm.side = THREE.DoubleSide;
      } else if (mode === "tree") {
        if (g > r && g > b) sm.color = new THREE.Color(0x3f6a2e);
        else sm.color = new THREE.Color(0x5a3a22);
        sm.roughness = 0.9;
      } else if (mode === "wood") {
        sm.color = new THREE.Color(0x8a6238);
        sm.roughness = 0.78;
        sm.map = null;
      }
      sm.needsUpdate = true;
      return sm;
    });
    o.material = next.length === 1 ? next[0] : next;
  });
}

async function exportGLB(root, destBase) {
  const exporter = new GLTFExporter();
  const ab = await new Promise((resolve, reject) => {
    exporter.parse(
      root,
      (res) => resolve(res),
      (err) => reject(err),
      { binary: true, embedImages: true },
    );
  });
  const u8 = ab instanceof ArrayBuffer ? new Uint8Array(ab) : new Uint8Array(ab);
  // three.js GLTFExporter sometimes writes a header length that disagrees with the buffer
  new DataView(u8.buffer, u8.byteOffset, u8.byteLength).setUint32(8, u8.byteLength, true);
  const buf = Buffer.from(u8);
  await writeFile(`${destBase}.glb`, buf);
  // OBJ fallback for Model I/O
  try {
    const obj = new OBJExporter().parse(root);
    await writeFile(`${destBase}.obj`, obj);
  } catch (e) {
    console.warn("[import] OBJ export skipped", e.message);
  }
  return buf.length;
}

function addSeatAnchor(horseRoot) {
  horseRoot.updateMatrixWorld(true);
  const b = bbox(horseRoot);
  const seat = new THREE.Object3D();
  seat.name = "seatAnchor";
  // Mid-back withers for +X-facing horse
  seat.position.set(b.min.x + b.size.x * 0.48, b.min.y + b.size.y * 0.70, 0.02);
  horseRoot.add(seat);
  return seat;
}

console.log("[import] preparing morgan from Quaternius Horse…");
const horseSrc =
  existsSync(join(srcRoot, "Horse_Quaternius.glb"))
    ? await loadGLB(join(srcRoot, "Horse_Quaternius.glb"))
    : loadOBJ(join(srcRoot, "Farm Animals by @Quaternius/OBJ/Horse.obj"));
ranchTintMesh(horseSrc, "horse");
// Quaternius horse length is on Z; game loft convention faces +X (nose +X)
horseSrc.rotation.y = -Math.PI / 2;
const morgan = groundAndCenter(horseSrc, { targetLength: 2.05, axis: "x" });
morgan.name = "morgan";
addSeatAnchor(morgan);
const morganBytes = await exportGLB(morgan, join(outIOS, "morgan"));
await copyFile(join(outIOS, "morgan.glb"), join(outWeb, "morgan.glb"));
try {
  await copyFile(join(outIOS, "morgan.obj"), join(outWeb, "morgan.obj"));
} catch {}
console.log("[import] morgan.glb", morganBytes, "bytes", "bbox", bbox(morgan).size.toArray().map((n) => +n.toFixed(3)));

console.log("[import] preparing rider from KayKit Rogue…");
const riderSrc = await loadGLB(join(srcRoot, "KayKit_Rogue.glb"));
ranchTintMesh(riderSrc, "rider");
// KayKit adventurers: arms along X in bind pose. Rotate so facing = +X (horse forward)
// and arm-span lies on Z (lateral).
riderSrc.rotation.y = Math.PI / 2;
const rider = groundAndCenter(riderSrc, { targetHeight: 0.78 });
rider.name = "rider";
rider.scale.y *= 0.9;
rider.position.y = 0;
const riderBytes = await exportGLB(rider, join(outIOS, "rider"));
await copyFile(join(outIOS, "rider.glb"), join(outWeb, "rider.glb"));
try {
  await copyFile(join(outIOS, "rider.obj"), join(outWeb, "rider.obj"));
} catch {}
console.log("[import] rider.glb", riderBytes, "bytes", "bbox", bbox(rider).size.toArray().map((n) => +n.toFixed(3)));

console.log("[import] meadow clump from Quaternius grass…");
const clump = new THREE.Group();
clump.name = "meadow_clump";
for (const [name, ox, oz, s] of [
  ["Grass1", 0, 0, 1],
  ["Grass2", 0.35, 0.1, 0.9],
  ["Grass3", -0.25, 0.2, 1.1],
  ["Grass2", 0.1, -0.3, 0.85],
  ["Grass1", -0.35, -0.15, 0.95],
]) {
  const g = loadOBJ(join(srcRoot, `nature_v3/Nature pack vol.3/OBJ/${name}.obj`));
  ranchTintMesh(g, "grass");
  const piece = groundAndCenter(g, { targetHeight: 0.55 });
  piece.position.set(ox, 0, oz);
  piece.scale.multiplyScalar(s);
  piece.rotation.y = ox * 3 + oz * 5;
  clump.add(piece);
}
const clumpBytes = await exportGLB(clump, join(outIOS, "meadow_clump"));
await copyFile(join(outIOS, "meadow_clump.glb"), join(outWeb, "meadow_clump.glb"));
console.log("[import] meadow_clump.glb", clumpBytes);

console.log("[import] tree…");
const treeSrc = loadOBJ(join(srcRoot, "nature_v3/Nature pack vol.3/OBJ/Tree1.obj"));
ranchTintMesh(treeSrc, "tree");
const tree = groundAndCenter(treeSrc, { targetHeight: 4.2 });
tree.name = "tree";
const treeBytes = await exportGLB(tree, join(outIOS, "tree"));
await copyFile(join(outIOS, "tree.glb"), join(outWeb, "tree.glb"));
console.log("[import] tree.glb", treeBytes);

console.log("[import] cloud volume (soft multi-lobe, not a smear)…");
const cloud = new THREE.Group();
cloud.name = "cloud_puff";
const cloudMat = new THREE.MeshStandardMaterial({
  color: 0xf4f6f8,
  roughness: 1,
  metalness: 0,
  transparent: true,
  opacity: 0.78,
  depthWrite: false,
});
for (const [x, y, z, sx, sy, sz] of [
  [0, 0, 0, 1.4, 0.55, 1.0],
  [0.9, 0.1, 0.2, 1.0, 0.45, 0.8],
  [-0.85, 0.05, -0.15, 1.1, 0.5, 0.85],
  [0.2, 0.25, -0.5, 0.8, 0.4, 0.7],
  [-0.3, 0.15, 0.55, 0.9, 0.42, 0.75],
  [0.5, -0.05, 0.4, 0.7, 0.35, 0.6],
]) {
  const lobe = new THREE.Mesh(new THREE.SphereGeometry(1, 18, 14), cloudMat.clone());
  lobe.position.set(x, y, z);
  lobe.scale.set(sx, sy, sz);
  cloud.add(lobe);
}
const cloudBytes = await exportGLB(cloud, join(outIOS, "cloud_puff"));
await copyFile(join(outIOS, "cloud_puff.glb"), join(outWeb, "cloud_puff.glb"));
console.log("[import] cloud_puff.glb", cloudBytes);

// Kenney barn kit pieces
console.log("[import] Kenney barn kit pieces…");
const kenneyGLB = join(srcRoot, "kenney_town/Models/GLB format");
const barnPieces = [
  "wall-wood",
  "wall-wood-block",
  "wall-wood-half",
  "wall-wood-doorway-square",
  "wall-wood-corner",
  "planks",
  "planks-half",
  "planks-opening",
  "stall",
  "stall-bench",
  "roof-gable",
  "roof",
  "fence",
];
const barnDirIOS = join(outIOS, "barn_kit");
const barnDirWeb = join(outWeb, "barn_kit");
await mkdir(barnDirIOS, { recursive: true });
await mkdir(barnDirWeb, { recursive: true });
for (const name of barnPieces) {
  const src = join(kenneyGLB, `${name}.glb`);
  if (!existsSync(src)) {
    console.warn("[import] missing barn piece", name);
    continue;
  }
  const piece = await loadGLB(src);
  ranchTintMesh(piece, "wood");
  let wrapped;
  if (name.startsWith("roof")) {
    wrapped = groundAndCenter(piece, { targetHeight: 0.35 });
  } else if (name.startsWith("plank")) {
    wrapped = groundAndCenter(piece, { targetHeight: 0.08 });
  } else if (name.startsWith("stall")) {
    // Kenney stall is a wide market stall — shrink to horse-stall partition scale
    wrapped = groundAndCenter(piece, { targetHeight: 1.35 });
    const b = bbox(wrapped);
    const maxXZ = Math.max(b.size.x, b.size.z);
    if (maxXZ > 2.4) wrapped.scale.multiplyScalar(2.4 / maxXZ);
    wrapped.updateMatrixWorld(true);
  } else if (name === "fence") {
    wrapped = groundAndCenter(piece, { targetHeight: 1.1 });
  } else {
    wrapped = groundAndCenter(piece, { targetHeight: 2.2 });
  }
  wrapped.name = name;
  await exportGLB(wrapped, join(barnDirIOS, name));
  await copyFile(join(barnDirIOS, `${name}.glb`), join(barnDirWeb, `${name}.glb`));
  console.log("[import] barn_kit/" + name + ".glb");
}

// Improve grass atlas (keep denser soft blades)
{
  const { createCanvas } = await import("node:canvas").catch(() => ({ createCanvas: null }));
  // Fallback pure buffer PNG via sharp-less manual: keep existing atlas if canvas missing
  if (!createCanvas) {
    console.log("[import] canvas unavailable — keeping existing grass_blade_atlas.png if present");
  }
}

const manifest = {
  version: 7,
  importedAt: new Date().toISOString(),
  primaryArt: "cc0-imported",
  models: ["morgan", "rider", "meadow_clump", "tree", "cloud_puff"],
  barnKit: barnPieces,
  atlases: ["grass_blade_atlas.png"],
  formats: ["glb", "obj"],
  note: "v7 CC0 game-ready meshes — Quaternius horse, KayKit rider, Kenney barn kit. bake-ios-models.mjs is fallback only.",
};
await writeFile(join(outIOS, "manifest.json"), JSON.stringify(manifest, null, 2));
await writeFile(join(outWeb, "manifest.json"), JSON.stringify(manifest, null, 2));

console.log("[import] done — models in", outIOS, "and", outWeb);
