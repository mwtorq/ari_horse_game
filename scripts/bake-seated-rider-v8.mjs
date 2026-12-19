/**
 * Bake KayKit Rogue into a static seated, weapon-free mesh for reliable mounting.
 * Skin pose → BufferGeometry (no skeleton), arms down, ranch tint.
 */
import { join, dirname } from "node:path";
import { readFileSync, writeFileSync, mkdirSync, copyFileSync } from "node:fs";
import { fileURLToPath } from "node:url";
import { NodeIO } from "/tmp/node_modules/@gltf-transform/core/dist/index.js";
import { ALL_EXTENSIONS } from "/tmp/node_modules/@gltf-transform/extensions/dist/index.js";
import { dedup, prune } from "/tmp/node_modules/@gltf-transform/functions/dist/index.js";

const __dirname = dirname(fileURLToPath(import.meta.url));
const root = join(__dirname, "..");
const webRoot = join(root, "web-3d-game");
const outIOS = join(root, "HorseGame", "Models");
const outWeb = join(webRoot, "public", "models");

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
    }
    readAsArrayBuffer(blob) {
      Promise.resolve()
        .then(async () => {
          this.result = await blob.arrayBuffer();
          this.onload?.({ target: this });
          this.onloadend?.({ target: this });
        })
        .catch(() => this.onloadend?.({ target: this }));
    }
  };
}
if (!globalThis.URL) globalThis.URL = {};
const blobs = new Map();
let bid = 0;
globalThis.URL.createObjectURL = (b) => {
  const u = `blob:n-${++bid}`;
  blobs.set(u, b);
  return u;
};
globalThis.URL.revokeObjectURL = (u) => blobs.delete(u);
// Patch fetch for blob: URLs so GLTFLoader can load textures
const _fetch = globalThis.fetch;
globalThis.fetch = async (url, opts) => {
  const u = String(url);
  if (u.startsWith("blob:") && blobs.has(u)) {
    const b = blobs.get(u);
    const ab = await b.arrayBuffer();
    return {
      ok: true,
      status: 200,
      arrayBuffer: async () => ab,
      blob: async () => b,
      text: async () => Buffer.from(ab).toString("utf8"),
    };
  }
  return _fetch(url, opts);
};

const THREE = await import(join(webRoot, "node_modules/three/build/three.module.js"));
const { GLTFLoader } = await import(
  join(webRoot, "node_modules/three/examples/jsm/loaders/GLTFLoader.js")
);
const { GLTFExporter } = await import(
  join(webRoot, "node_modules/three/examples/jsm/exporters/GLTFExporter.js")
);
const { OBJExporter } = await import(
  join(webRoot, "node_modules/three/examples/jsm/exporters/OBJExporter.js")
);

function eulerToQuat(x, y, z) {
  const c1 = Math.cos(x / 2),
    s1 = Math.sin(x / 2);
  const c2 = Math.cos(y / 2),
    s2 = Math.sin(y / 2);
  const c3 = Math.cos(z / 2),
    s3 = Math.sin(z / 2);
  return new THREE.Quaternion(
    s1 * c2 * c3 + c1 * s2 * s3,
    c1 * s2 * c3 - s1 * c2 * s3,
    c1 * c2 * s3 - s1 * s2 * c3,
    c1 * c2 * c3 + s1 * s2 * s3,
  );
}

function setBone(skeleton, name, euler) {
  const b = skeleton.getBoneByName(name);
  if (!b) {
    console.log("missing bone", name);
    return;
  }
  b.quaternion.copy(eulerToQuat(euler[0], euler[1], euler[2]));
  b.updateMatrix();
}

async function loadGLB(path) {
  const buf = readFileSync(path);
  const loader = new GLTFLoader();
  return new Promise((resolve, reject) => {
    loader.parse(buf.buffer.slice(buf.byteOffset, buf.byteOffset + buf.byteLength), "", resolve, reject);
  });
}

// Prefer original KayKit with our posing (fresh) over already-processed
const srcPath = existsFresh();
function existsFresh() {
  const kay = "/tmp/cc0-models/KayKit_Rogue.glb";
  try {
    readFileSync(kay);
    return kay;
  } catch {
    return join(outIOS, "rider.glb");
  }
}

console.log("[bake] loading", srcPath);
const gltf = await loadGLB(srcPath);
const scene = gltf.scene;

// Hide weapons / cape clutter
scene.traverse((o) => {
  const n = (o.name || "").toLowerCase();
  if (/(knife|crossbow|throwable|sword|weapon|1h_|2h_|cape)/.test(n)) {
    o.visible = false;
    console.log("[bake] hide", o.name);
  }
});

// Find skeleton from any skinned mesh
let skeleton = null;
scene.traverse((o) => {
  if (o.isSkinnedMesh && o.skeleton) skeleton = o.skeleton;
});
if (!skeleton) throw new Error("no skeleton");

// Riding pose: sit + arms forward/down (reins)
setBone(skeleton, "upperleg.l", [1.35, 0.1, 0.12]);
setBone(skeleton, "upperleg.r", [1.35, -0.1, -0.12]);
setBone(skeleton, "lowerleg.l", [-1.25, 0, 0]);
setBone(skeleton, "lowerleg.r", [-1.25, 0, 0]);
setBone(skeleton, "foot.l", [0.35, 0, 0]);
setBone(skeleton, "foot.r", [0.35, 0, 0]);
setBone(skeleton, "spine", [0.15, 0, 0]);
setBone(skeleton, "chest", [0.08, 0, 0]);
// Arms: drop from T-pose toward reins
setBone(skeleton, "upperarm.l", [0.35, 0.15, 1.15]);
setBone(skeleton, "upperarm.r", [0.35, -0.15, -1.15]);
setBone(skeleton, "lowerarm.l", [0.1, 0, 0.35]);
setBone(skeleton, "lowerarm.r", [0.1, 0, -0.35]);
skeleton.bones.forEach((b) => b.updateMatrixWorld(true));
scene.updateMatrixWorld(true);

// Apply skinning into static geometry
const bakedRoot = new THREE.Group();
bakedRoot.name = "rider";
const hip = skeleton.getBoneByName("hips");
const hipWorld = new THREE.Vector3();
if (hip) hip.getWorldPosition(hipWorld);

scene.traverse((o) => {
  if (!o.isMesh || !o.visible) return;
  if (/(knife|crossbow|throwable|sword|weapon|1h_|2h_|cape)/i.test(o.name || "")) return;

  o.updateMatrixWorld(true);
  let geo;
  if (o.isSkinnedMesh) {
    o.skeleton.bones.forEach((b) => b.updateMatrixWorld(true));
    o.computeBoundingSphere();
    // Manual skin bake
    const src = o.geometry;
    const pos = src.attributes.position;
    const skinIndex = src.attributes.skinIndex;
    const skinWeight = src.attributes.skinWeight;
    const normal = src.attributes.normal;
    const baked = src.clone();
    const outPos = baked.attributes.position;
    const outNrm = baked.attributes.normal;
    const boneMatrices = o.skeleton.boneMatrices;
    // Ensure boneMatrices updated
    o.skeleton.update();
    const bindMatrix = o.bindMatrix;
    const bindMatrixInverse = o.bindMatrixInverse;
    const vertex = new THREE.Vector3();
    const skinned = new THREE.Vector3();
    const temp = new THREE.Vector3();
    const nrm = new THREE.Vector3();
    const skinnedN = new THREE.Vector3();
    const boneMat = new THREE.Matrix4();
    const finalMat = new THREE.Matrix4();

    for (let i = 0; i < pos.count; i++) {
      vertex.fromBufferAttribute(pos, i);
      vertex.applyMatrix4(bindMatrix);
      skinned.set(0, 0, 0);
      skinnedN.set(0, 0, 0);
      if (normal) nrm.fromBufferAttribute(normal, i);

      for (let j = 0; j < 4; j++) {
        const weight = skinWeight.getComponent(i, j);
        if (weight === 0) continue;
        const idx = skinIndex.getComponent(i, j);
        boneMat.fromArray(boneMatrices, idx * 16);
        finalMat.multiplyMatrices(boneMat, bindMatrixInverse);
        temp.copy(vertex).applyMatrix4(finalMat).multiplyScalar(weight);
        skinned.add(temp);
        if (normal) {
          const ntemp = nrm.clone().transformDirection(finalMat).multiplyScalar(weight);
          skinnedN.add(ntemp);
        }
      }
      outPos.setXYZ(i, skinned.x, skinned.y, skinned.z);
      if (outNrm && normal) {
        skinnedN.normalize();
        outNrm.setXYZ(i, skinnedN.x, skinnedN.y, skinnedN.z);
      }
    }
    outPos.needsUpdate = true;
    if (outNrm) outNrm.needsUpdate = true;
    // Drop skin attrs
    baked.deleteAttribute("skinIndex");
    baked.deleteAttribute("skinWeight");
    geo = baked;
  } else {
    geo = o.geometry.clone();
    geo.applyMatrix4(o.matrixWorld);
  }

  // Ranch-tint material (flat, no pink)
  let color = new THREE.Color(0x8a7a5c);
  const srcMat = Array.isArray(o.material) ? o.material[0] : o.material;
  if (srcMat?.color) {
    const c = srcMat.color;
    if (c.r > 0.55 && c.g < 0.55 && c.b > 0.45) color.setRGB(0.77, 0.63, 0.48);
    else if (/hair|hood|head/i.test(o.name || "")) color.setRGB(0.23, 0.16, 0.11);
    else if (/leg|boot/i.test(o.name || "")) color.setRGB(0.23, 0.14, 0.09);
    else if (/arm|body/i.test(o.name || "")) color.setRGB(0.28, 0.42, 0.36); // sage ranch shirt
    else color.copy(c);
  }
  if (/head/i.test(o.name || "")) color.setRGB(0.82, 0.68, 0.55);
  const mat = new THREE.MeshStandardMaterial({
    color,
    roughness: 0.72,
    metalness: 0.02,
    map: srcMat?.map || null,
  });
  const mesh = new THREE.Mesh(geo, mat);
  mesh.name = o.name || "part";
  bakedRoot.add(mesh);
});

bakedRoot.updateMatrixWorld(true);
// Rebase so hips sit at origin (seat attach point)
{
  // Approximate hips from bounding box: seated pelvis ~ 55% up from min after bake... 
  // Better: use recorded hipWorld before bake — but bake was in bind+pose space at identity root
  const box = new THREE.Box3().setFromObject(bakedRoot);
  const size = new THREE.Vector3();
  box.getSize(size);
  console.log("[bake] bbox before rebase", size.toArray().map((n) => +n.toFixed(3)), "min", box.min.toArray().map((n) => +n.toFixed(3)));
  // Place so pelvis (≈ box.min.y + size.y * 0.42 for seated) at y=0
  const pelvisY = box.min.y + size.y * 0.48;
  bakedRoot.position.y -= pelvisY;
  bakedRoot.position.x -= (box.min.x + box.max.x) / 2;
  bakedRoot.position.z -= (box.min.z + box.max.z) / 2;
  bakedRoot.updateMatrixWorld(true);
  // Bake offset into geometry
  bakedRoot.traverse((o) => {
    if (o.isMesh) {
      o.geometry.applyMatrix4(bakedRoot.matrixWorld);
      o.position.set(0, 0, 0);
      o.rotation.set(0, 0, 0);
      o.scale.set(1, 1, 1);
      o.updateMatrix();
    }
  });
  bakedRoot.position.set(0, 0, 0);
  bakedRoot.updateMatrixWorld(true);
  const box2 = new THREE.Box3().setFromObject(bakedRoot);
  const size2 = new THREE.Vector3();
  box2.getSize(size2);
  console.log("[bake] final size", size2.toArray().map((n) => +n.toFixed(3)), "minY", +box2.min.y.toFixed(3), "maxY", +box2.max.y.toFixed(3));
}

// Target height ~0.55 seated (waist-up dominant)
{
  const box = new THREE.Box3().setFromObject(bakedRoot);
  const h = box.max.y - box.min.y;
  const target = 0.72;
  if (h > 0.01) {
    const s = target / h;
    bakedRoot.scale.setScalar(s);
    bakedRoot.updateMatrixWorld(true);
    bakedRoot.traverse((o) => {
      if (o.isMesh) {
        o.geometry.applyMatrix4(bakedRoot.matrixWorld);
        o.position.set(0, 0, 0);
        o.scale.set(1, 1, 1);
        o.updateMatrix();
      }
    });
    bakedRoot.scale.set(1, 1, 1);
    bakedRoot.position.set(0, 0, 0);
  }
  const box3 = new THREE.Box3().setFromObject(bakedRoot);
  // Keep pelvis at y≈0: shift so center-mass of torso near 0
  const pelvis = box3.min.y + (box3.max.y - box3.min.y) * 0.42;
  bakedRoot.traverse((o) => {
    if (o.isMesh) {
      o.geometry.translate(0, -pelvis, 0);
    }
  });
  const box4 = new THREE.Box3().setFromObject(bakedRoot);
  console.log(
    "[bake] scaled size",
    new THREE.Vector3().subVectors(box4.max, box4.min).toArray().map((n) => +n.toFixed(3)),
    "minY",
    +box4.min.y.toFixed(3),
  );
}

// Export via gltf-transform path: write with three exporter then re-read
// Prefer writing OBJ for iOS + GLB via gltf-transform from scratch is hard.
// Use three GLTFExporter carefully — then fix with gltf-transform if needed.
const exporter = new GLTFExporter();
const glb = await new Promise((resolve, reject) => {
  exporter.parse(
    bakedRoot,
    (res) => resolve(Buffer.from(res)),
    reject,
    { binary: true, onlyVisible: true },
  );
});
writeFileSync(join(outIOS, "rider.glb"), glb);
writeFileSync(join(outWeb, "rider.glb"), glb);
console.log("[bake] rider.glb bytes", glb.length);

const objExp = new OBJExporter();
const obj = objExp.parse(bakedRoot);
writeFileSync(join(outIOS, "rider.obj"), `mtllib rider.mtl\nusemtl mat_0\n` + obj.replace(/^mtllib.*\n/m, ""));
writeFileSync(join(outWeb, "rider.obj"), readFileSync(join(outIOS, "rider.obj")));
writeFileSync(
  join(outIOS, "rider.mtl"),
  `# v8 seated rider\nnewmtl mat_0\nKd 0.35 0.48 0.40\nillum 1\nmap_Kd rider_albedo.png\n`,
);
copyFileSync(join(outIOS, "rider.mtl"), join(outWeb, "rider.mtl"));

// Validate load
const check = await loadGLB(join(outIOS, "rider.glb"));
const b = new THREE.Box3().setFromObject(check.scene);
console.log("[bake] reload size", new THREE.Vector3().subVectors(b.max, b.min).toArray().map((n) => +n.toFixed(3)));
console.log("[bake] done");
