/**
 * v10 — Bake KayKit Rogue Sit_Chair_Pose + astride into static pelvis-origin rider.
 * CC0 KayKit Character Pack — Adventurers. Ranch recolor of albedo.
 */
import { readFileSync, writeFileSync, copyFileSync, mkdirSync } from "node:fs";
import { join, dirname } from "node:path";
import { fileURLToPath } from "node:url";
import { PNG } from "/tmp/node_modules/pngjs/lib/png.js";
import { NodeIO, Document } from "/tmp/node_modules/@gltf-transform/core/dist/index.js";
import { ALL_EXTENSIONS } from "/tmp/node_modules/@gltf-transform/extensions/dist/index.js";

const __dirname = dirname(fileURLToPath(import.meta.url));
const root = join(__dirname, "..");
const webRoot = join(root, "web-3d-game");
const outIOS = join(root, "HorseGame/Models");
const outWeb = join(root, "web-3d-game/public/models");
const SRC =
  process.env.RIDER_SRC ||
  "/tmp/cc0-v10/kaykit/addons/kaykit_character_pack_adventures/Characters/gltf/Rogue.glb";
const ALBEDO =
  process.env.RIDER_ALBEDO ||
  "/tmp/cc0-v10/kaykit/addons/kaykit_character_pack_adventures/Characters/gltf/rogue_texture.png";

globalThis.self = globalThis;
globalThis.window = globalThis;
globalThis.document = {
  createElement: () => ({ getContext: () => null, width: 0, height: 0 }),
  createElementNS: () => ({}),
};

const THREE = await import(join(webRoot, "node_modules/three/build/three.module.js"));
const { GLTFLoader } = await import(join(webRoot, "node_modules/three/examples/jsm/loaders/GLTFLoader.js"));
const { OBJExporter } = await import(join(webRoot, "node_modules/three/examples/jsm/exporters/OBJExporter.js"));

mkdirSync(outIOS, { recursive: true });
mkdirSync(outWeb, { recursive: true });

const buf = readFileSync(SRC);
const gltf = await new Promise((res, rej) =>
  new GLTFLoader().parse(buf.buffer.slice(buf.byteOffset, buf.byteOffset + buf.byteLength), "", res, rej),
);
const scene = gltf.scene;
scene.traverse((o) => {
  const n = (o.name || "").toLowerCase();
  if (/(knife|crossbow|throwable|1h_|2h_|weapon|sword|axe|bow|shield|cape)/.test(n)) o.visible = false;
});

const clip =
  gltf.animations.find((a) => a.name === "Sit_Chair_Pose") ||
  gltf.animations.find((a) => /sit/i.test(a.name));
if (!clip) { console.error("No sit pose"); process.exit(1); }

const byName = new Map();
scene.traverse((o) => { if (o.name) byName.set(o.name, o); });
for (const track of clip.tracks) {
  const [nodeName, prop] = track.name.split(".");
  const node = byName.get(nodeName);
  if (!node) continue;
  if (prop === "quaternion" && track.values.length >= 4) node.quaternion.fromArray(track.values);
  else if (prop === "position" && track.values.length >= 3) node.position.fromArray(track.values);
  else if (prop === "scale" && track.values.length >= 3) node.scale.fromArray(track.values);
}
scene.updateMatrixWorld(true);

let skeleton = null;
scene.traverse((o) => { if (o.isSkinnedMesh && o.skeleton) skeleton = o.skeleton; });
function mulEuler(name, dx, dy, dz) {
  const b = skeleton.getBoneByName(name);
  if (!b) return;
  const q = new THREE.Quaternion().setFromEuler(new THREE.Euler(dx, dy, dz, "XYZ"));
  b.quaternion.multiply(q);
  b.updateMatrix();
}
mulEuler("upperlegl", 0.3, 0.55, 0.45);
mulEuler("upperlegr", 0.3, -0.55, -0.45);
mulEuler("lowerlegl", -0.38, 0, 0);
mulEuler("lowerlegr", -0.38, 0, 0);
mulEuler("spine", 0.14, 0, 0);
mulEuler("upperarml", 0.35, 0.28, 0.6);
mulEuler("upperarmr", 0.35, -0.28, -0.6);
skeleton.bones.forEach((b) => b.updateMatrixWorld(true));
skeleton.update();
scene.updateMatrixWorld(true);

function bakeSkinned(skinned) {
  skinned.skeleton.update();
  const src = skinned.geometry;
  const pos = src.attributes.position;
  const skinIndex = src.attributes.skinIndex;
  const skinWeight = src.attributes.skinWeight;
  const normal = src.attributes.normal;
  const baked = new THREE.BufferGeometry();
  for (const name of Object.keys(src.attributes)) {
    if (name === "skinIndex" || name === "skinWeight") continue;
    baked.setAttribute(name, src.attributes[name].clone());
  }
  if (src.index) baked.setIndex(src.index.clone());
  const outPos = baked.attributes.position;
  const outNrm = baked.attributes.normal;
  const boneMatrices = skinned.skeleton.boneMatrices;
  const bindMatrix = skinned.bindMatrix;
  const vertex = new THREE.Vector3(), skinnedV = new THREE.Vector3(), temp = new THREE.Vector3();
  const nrm = new THREE.Vector3(), skinnedN = new THREE.Vector3(), boneMat = new THREE.Matrix4();
  for (let i = 0; i < pos.count; i++) {
    vertex.fromBufferAttribute(pos, i).applyMatrix4(bindMatrix);
    skinnedV.set(0, 0, 0); skinnedN.set(0, 0, 0);
    if (normal) nrm.fromBufferAttribute(normal, i);
    for (let j = 0; j < 4; j++) {
      const w = skinWeight.getComponent(i, j); if (!w) continue;
      boneMat.fromArray(boneMatrices, skinIndex.getComponent(i, j) * 16);
      temp.copy(vertex).applyMatrix4(boneMat).multiplyScalar(w); skinnedV.add(temp);
      if (normal) skinnedN.add(nrm.clone().transformDirection(boneMat).multiplyScalar(w));
    }
    outPos.setXYZ(i, skinnedV.x, skinnedV.y, skinnedV.z);
    if (outNrm && normal) { skinnedN.normalize(); outNrm.setXYZ(i, skinnedN.x, skinnedN.y, skinnedN.z); }
  }
  outPos.needsUpdate = true; if (outNrm) outNrm.needsUpdate = true;
  return baked;
}

// Ranch recolor: greens → warm plaid reds, leather/dark legs → jeans blue
const srcPng = PNG.sync.read(readFileSync(ALBEDO));
const ranchPng = new PNG({ width: srcPng.width, height: srcPng.height });
for (let i = 0; i < srcPng.data.length; i += 4) {
  let R = srcPng.data[i], G = srcPng.data[i + 1], B = srcPng.data[i + 2], A = srcPng.data[i + 3];
  // greenish adventurer cloth → warm ranch plaid
  if (G > R + 8 && G > B + 5 && G > 40) {
    const lum = (R + G + B) / 3;
    R = Math.min(255, lum * 1.15 + 40);
    G = Math.min(255, lum * 0.55 + 15);
    B = Math.min(255, lum * 0.45 + 10);
  }
  // cool grays / dark pants → jeans
  else if (Math.abs(R - G) < 18 && Math.abs(G - B) < 18 && R < 120 && R > 30) {
    R = Math.min(255, R * 0.7);
    G = Math.min(255, G * 0.85 + 10);
    B = Math.min(255, B * 1.25 + 25);
  }
  ranchPng.data[i] = R; ranchPng.data[i + 1] = G; ranchPng.data[i + 2] = B; ranchPng.data[i + 3] = A;
}
writeFileSync(join(outIOS, "rider_albedo.png"), PNG.sync.write(ranchPng));
copyFileSync(join(outIOS, "rider_albedo.png"), join(outWeb, "rider_albedo.png"));

const albedoMap = new THREE.DataTexture(Uint8Array.from(ranchPng.data), ranchPng.width, ranchPng.height, THREE.RGBAFormat);
albedoMap.needsUpdate = true; albedoMap.colorSpace = THREE.SRGBColorSpace; albedoMap.flipY = false;

const bakedRoot = new THREE.Group();
bakedRoot.name = "rider";
scene.traverse((o) => {
  if (!o.isSkinnedMesh || !o.visible) return;
  const geo = bakeSkinned(o);
  const mat = new THREE.MeshStandardMaterial({ color: 0xffffff, map: albedoMap, roughness: 0.7, metalness: 0.02 });
  const mesh = new THREE.Mesh(geo, mat);
  mesh.name = o.name;
  bakedRoot.add(mesh);
});

let box = new THREE.Box3().setFromObject(bakedRoot);
let size = new THREE.Vector3(); box.getSize(size);
console.log("baked", size.toArray().map((n) => +n.toFixed(3)));

const hips = skeleton.getBoneByName("hips");
const hipsWorld = new THREE.Vector3(); hips.getWorldPosition(hipsWorld);
const cx = (box.min.x + box.max.x) / 2, cz = (box.min.z + box.max.z) / 2;
let pelvisY = hipsWorld.y;
if (pelvisY < box.min.y || pelvisY > box.max.y) pelvisY = box.min.y + size.y * 0.42;
bakedRoot.traverse((o) => { if (o.isMesh) o.geometry.translate(-cx, -pelvisY, -cz); });
box = new THREE.Box3().setFromObject(bakedRoot); box.getSize(size);
const s = 0.95 / size.y;
bakedRoot.traverse((o) => { if (o.isMesh) o.geometry.scale(s, s, s); });
box = new THREE.Box3().setFromObject(bakedRoot);
const pelvis = box.min.y + (box.max.y - box.min.y) * 0.4;
bakedRoot.traverse((o) => { if (o.isMesh) o.geometry.translate(0, -pelvis, 0); });
// center xz
box = new THREE.Box3().setFromObject(bakedRoot);
const cx2 = (box.min.x + box.max.x) / 2, cz2 = (box.min.z + box.max.z) / 2;
bakedRoot.traverse((o) => { if (o.isMesh) o.geometry.translate(-cx2, 0, -cz2); });
box = new THREE.Box3().setFromObject(bakedRoot); box.getSize(size);
console.log("final", size.toArray().map((n) => +n.toFixed(3)), "y", +box.min.y.toFixed(3), "→", +box.max.y.toFixed(3));

const exportRoot = bakedRoot.clone(true);
exportRoot.traverse((o) => {
  if (o.isMesh) o.material = new THREE.MeshStandardMaterial({ color: 0xffffff, roughness: 0.7, metalness: 0.02 });
});
const obj = new OBJExporter().parse(exportRoot);
writeFileSync(join(outIOS, "rider.obj"), `mtllib rider.mtl\nusemtl mat_0\n` + obj.replace(/^mtllib.*\n/m, ""));
copyFileSync(join(outIOS, "rider.obj"), join(outWeb, "rider.obj"));
writeFileSync(join(outIOS, "rider.mtl"), `# v10 KayKit Rogue seated astride ranch\nnewmtl mat_0\nKd 1 1 1\nmap_Kd rider_albedo.png\nillum 1\n`);
copyFileSync(join(outIOS, "rider.mtl"), join(outWeb, "rider.mtl"));

const objText = readFileSync(join(outIOS, "rider.obj"), "utf8");
const v = [], vn = [], vt = [], faces = [];
for (const line of objText.split("\n")) {
  const p = line.trim().split(/\s+/);
  if (p[0] === "v") v.push([+p[1], +p[2], +p[3]]);
  else if (p[0] === "vn") vn.push([+p[1], +p[2], +p[3]]);
  else if (p[0] === "vt") vt.push([+p[1], +(p[2] || 0)]);
  else if (p[0] === "f") {
    const idxs = p.slice(1).map((tok) => {
      const [vi, vti, vni] = tok.split("/").map((x) => (x === "" ? 0 : +x));
      return { vi: vi - 1, vti: vti ? vti - 1 : -1, vni: vni ? vni - 1 : -1 };
    });
    for (let i = 1; i < idxs.length - 1; i++) faces.push([idxs[0], idxs[i], idxs[i + 1]]);
  }
}
const keyMap = new Map();
const outPos = [], outNrm = [], outUv = [], indices = [];
function weld(vert) {
  const key = `${vert.vi}/${vert.vti}/${vert.vni}`;
  if (keyMap.has(key)) return keyMap.get(key);
  const i = outPos.length / 3;
  const pv = v[vert.vi]; outPos.push(pv[0], pv[1], pv[2]);
  if (vert.vni >= 0) { const n = vn[vert.vni]; outNrm.push(n[0], n[1], n[2]); } else outNrm.push(0, 1, 0);
  if (vert.vti >= 0) { const t = vt[vert.vti]; outUv.push(t[0], t[1]); } else outUv.push(0, 0);
  keyMap.set(key, i); return i;
}
for (const tri of faces) indices.push(weld(tri[0]), weld(tri[1]), weld(tri[2]));

const doc = new Document();
const buffer = doc.createBuffer();
const posAcc = doc.createAccessor().setType("VEC3").setArray(new Float32Array(outPos)).setBuffer(buffer);
const nrmAcc = doc.createAccessor().setType("VEC3").setArray(new Float32Array(outNrm)).setBuffer(buffer);
const uvAcc = doc.createAccessor().setType("VEC2").setArray(new Float32Array(outUv)).setBuffer(buffer);
const idxAcc = doc.createAccessor().setType("SCALAR").setArray(new Uint32Array(indices)).setBuffer(buffer);
const tex = doc.createTexture("albedo").setMimeType("image/png").setImage(readFileSync(join(outIOS, "rider_albedo.png")));
const gmat = doc.createMaterial("rider").setBaseColorTexture(tex).setBaseColorFactor([1, 1, 1, 1]).setMetallicFactor(0.02).setRoughnessFactor(0.7);
const prim = doc.createPrimitive().setAttribute("POSITION", posAcc).setAttribute("NORMAL", nrmAcc).setAttribute("TEXCOORD_0", uvAcc).setIndices(idxAcc).setMode(4).setMaterial(gmat);
doc.createScene("Scene").addChild(doc.createNode("rider").setMesh(doc.createMesh("rider").addPrimitive(prim)));
const glb = await new NodeIO().registerExtensions(ALL_EXTENSIONS).writeBinary(doc);
writeFileSync(join(outIOS, "rider.glb"), glb);
copyFileSync(join(outIOS, "rider.glb"), join(outWeb, "rider.glb"));
console.log("wrote rider.glb", glb.byteLength, "verts", outPos.length / 3);
