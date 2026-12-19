/**
 * Convert prepared v8 morgan/rider GLBs → OBJ (+ embedded textures as PNG when possible)
 * for SceneKit Model I/O (BundledModel3D loads obj/usdz, not glb).
 */
import { join, dirname } from "node:path";
import { writeFileSync, readFileSync, mkdirSync } from "node:fs";
import { fileURLToPath } from "node:url";
import { createRequire } from "node:module";
import { PNG } from "/tmp/node_modules/pngjs/lib/png.js";

const __dirname = dirname(fileURLToPath(import.meta.url));
const root = join(__dirname, "..");
const webRoot = join(root, "web-3d-game");
const outIOS = join(root, "HorseGame", "Models");
const outWeb = join(webRoot, "public", "models");
mkdirSync(outIOS, { recursive: true });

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
const { GLTFLoader } = await import(
  join(webRoot, "node_modules/three/examples/jsm/loaders/GLTFLoader.js")
);
const { OBJExporter } = await import(
  join(webRoot, "node_modules/three/examples/jsm/exporters/OBJExporter.js")
);

async function loadGLB(path) {
  const buf = readFileSync(path);
  const loader = new GLTFLoader();
  return new Promise((resolve, reject) => {
    loader.parse(buf.buffer.slice(buf.byteOffset, buf.byteOffset + buf.byteLength), "", resolve, reject);
  });
}

function bbox(root) {
  const box = new THREE.Box3().setFromObject(root);
  const size = new THREE.Vector3();
  box.getSize(size);
  return { min: box.min.clone(), max: box.max.clone(), size };
}

function writePNG(path, image) {
  if (!image) return false;
  const w = image.width;
  const h = image.height;
  if (!w || !h) return false;
  let data = image.data;
  if (!data && image.data === undefined) return false;
  if (!data) return false;
  const png = new PNG({ width: w, height: h });
  // Expect RGBA
  const src = data instanceof Uint8Array ? data : new Uint8Array(data);
  if (src.length >= w * h * 4) {
    png.data = Buffer.from(src.slice(0, w * h * 4));
  } else if (src.length >= w * h * 3) {
    for (let i = 0, j = 0; i < w * h; i++, j += 3) {
      const o = i * 4;
      png.data[o] = src[j];
      png.data[o + 1] = src[j + 1];
      png.data[o + 2] = src[j + 2];
      png.data[o + 3] = 255;
    }
  } else {
    return false;
  }
  writeFileSync(path, PNG.sync.write(png));
  return true;
}

async function convert(name, normalizeHorse = false) {
  const src = join(outIOS, `${name}.glb`);
  const gltf = await loadGLB(src);
  const scene = gltf.scene;
  scene.updateMatrixWorld(true);
  let b = bbox(scene);
  console.log(`[v8] ${name} raw size`, b.size.toArray().map((n) => +n.toFixed(3)));

  if (normalizeHorse) {
    const longest = Math.max(b.size.x, b.size.y, b.size.z);
    scene.scale.setScalar(2.1 / longest);
    scene.updateMatrixWorld(true);
    b = bbox(scene);
    scene.position.y -= b.min.y;
    scene.updateMatrixWorld(true);
  }

  // Extract albedo maps before baking
  const mtlLines = ["# v8 materials", "newmtl default", "Kd 0.6 0.5 0.4", "illum 1"];
  let texIdx = 0;
  const matNames = new Map();
  scene.traverse((o) => {
    if (!o.isMesh) return;
    const mats = Array.isArray(o.material) ? o.material : [o.material];
    for (const m of mats) {
      if (!m || matNames.has(m.uuid)) continue;
      const matName = `mat_${texIdx}`;
      matNames.set(m.uuid, matName);
      m.name = matName;
      const col = m.color || new THREE.Color(0.6, 0.5, 0.4);
      mtlLines.push(`newmtl ${matName}`);
      mtlLines.push(`Kd ${col.r.toFixed(3)} ${col.g.toFixed(3)} ${col.b.toFixed(3)}`);
      if (m.map?.image) {
        const fname = `${name}_${matName}.png`;
        if (writePNG(join(outIOS, fname), m.map.image)) {
          mtlLines.push(`map_Kd ${fname}`);
          writeFileSync(join(outWeb, fname), readFileSync(join(outIOS, fname)));
          console.log(`[v8] texture ${fname}`);
        } else {
          console.log(`[v8] skip tex for ${matName}`, Object.keys(m.map.image || {}));
        }
      }
      mtlLines.push("illum 1");
      texIdx++;
    }
  });

  // Bake world transforms into geometry
  scene.traverse((o) => {
    if (o.isMesh && o.geometry) {
      o.updateWorldMatrix(true, false);
      o.geometry = o.geometry.clone();
      o.geometry.applyMatrix4(o.matrixWorld);
      o.position.set(0, 0, 0);
      o.rotation.set(0, 0, 0);
      o.scale.set(1, 1, 1);
      o.updateMatrix();
    }
  });

  const exporter = new OBJExporter();
  let obj = exporter.parse(scene);
  // Ensure mtllib reference
  if (!obj.includes("mtllib")) {
    obj = `mtllib ${name}.mtl\n` + obj;
  } else {
    obj = obj.replace(/mtllib .*/, `mtllib ${name}.mtl`);
  }
  writeFileSync(join(outIOS, `${name}.obj`), obj);
  writeFileSync(join(outWeb, `${name}.obj`), obj);
  writeFileSync(join(outIOS, `${name}.mtl`), mtlLines.join("\n") + "\n");
  writeFileSync(join(outWeb, `${name}.mtl`), mtlLines.join("\n") + "\n");
  const b2 = bbox(scene);
  console.log(`[v8] ${name}.obj size`, b2.size.toArray().map((n) => +n.toFixed(3)));
}

// Ensure pngjs
try {
  await import("/tmp/node_modules/pngjs/lib/png.js");
} catch {
  const { execSync } = await import("node:child_process");
  execSync("npm install pngjs --prefix /tmp", { stdio: "inherit" });
}

await convert("morgan", true);
await convert("rider", false);
console.log("[v8] OBJ conversion done");
