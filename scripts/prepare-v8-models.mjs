/**
 * v8 model prep — higher-quality CC0 horse + seated weapon-free rider.
 * Uses @gltf-transform (reliable Node GLB I/O; three.js GLTFExporter is flaky here).
 */
import { NodeIO } from "/tmp/node_modules/@gltf-transform/core/dist/index.modern.js";
import { ALL_EXTENSIONS } from "/tmp/node_modules/@gltf-transform/extensions/dist/index.modern.js";
import { dedup, prune } from "/tmp/node_modules/@gltf-transform/functions/dist/index.modern.js";
import { copyFileSync, mkdirSync, writeFileSync, readFileSync, existsSync } from "node:fs";
import { join, dirname } from "node:path";
import { fileURLToPath } from "node:url";
import { createRequire } from "node:module";

const __dirname = dirname(fileURLToPath(import.meta.url));
const root = join(__dirname, "..");
const outIOS = join(root, "HorseGame", "Models");
const outWeb = join(root, "web-3d-game", "public", "models");
mkdirSync(outIOS, { recursive: true });
mkdirSync(outWeb, { recursive: true });

const require = createRequire(join(root, "web-3d-game", "package.json"));
// Prefer workspace-local gltf-transform if present
let NodeIOCls = NodeIO;
let ALL_EXT = ALL_EXTENSIONS;
let dedupFn = dedup;
let pruneFn = prune;
try {
  const core = await import("@gltf-transform/core");
  const ext = await import("@gltf-transform/extensions");
  const fn = await import("@gltf-transform/functions");
  NodeIOCls = core.NodeIO;
  ALL_EXT = ext.ALL_EXTENSIONS;
  dedupFn = fn.dedup;
  pruneFn = fn.prune;
} catch {
  /* use /tmp imports */
}

const io = new NodeIOCls().registerExtensions(ALL_EXT);

function bboxOfDoc(doc) {
  // Approximate from accessors — better: use scene after load in three. Skip; scale from known sizes.
  return null;
}

function disposeNamedNodes(doc, match) {
  const root = doc.getRoot();
  for (const node of [...root.listNodes()]) {
    const name = node.getName() || "";
    if (match(name)) {
      // Detach from parents
      for (const parent of root.listNodes()) {
        const kids = parent.listChildren();
        if (kids.includes(node)) parent.removeChild(node);
      }
      node.setMesh(null);
      node.dispose();
      console.log("[v8] removed node", name);
    }
  }
}

/** Rotate a bone node in local space (radians, XYZ Euler → quaternion-ish via matrix not available; setRotation). */
function setEulerYXZ(node, x, y, z) {
  // glTF rotation is quaternion [x,y,z,w]
  const c1 = Math.cos(x / 2), s1 = Math.sin(x / 2);
  const c2 = Math.cos(y / 2), s2 = Math.sin(y / 2);
  const c3 = Math.cos(z / 2), s3 = Math.sin(z / 2);
  // YXZ order
  const qx = s1 * c2 * c3 + c1 * s2 * s3;
  const qy = c1 * s2 * c3 - s1 * c2 * s3;
  const qz = c1 * c2 * s3 - s1 * s2 * c3;
  const qw = c1 * c2 * c3 + s1 * s2 * s3;
  node.setRotation([qx, qy, qz, qw]);
}

console.log("[v8] preparing rider (KayKit Rogue → seated, no weapons)…");
{
  const doc = await io.read("/tmp/cc0-models/KayKit_Rogue.glb");
  disposeNamedNodes(doc, (n) =>
    /knife|crossbow|throwable|1h_|2h_|weapon|sword|axe|bow/i.test(n),
  );

  // Seat the skeleton: fold thighs forward, bend knees (KayKit Y-up, legs along −Y)
  const byName = new Map(doc.getRoot().listNodes().map((n) => [n.getName(), n]));
  const ul = byName.get("upperleg.l");
  const ur = byName.get("upperleg.r");
  const ll = byName.get("lowerleg.l");
  const lr = byName.get("lowerleg.r");
  // Thighs forward ~75°, shins back ~70° — crude sit
  if (ul) setEulerYXZ(ul, 1.25, 0.12, 0.15);
  if (ur) setEulerYXZ(ur, 1.25, -0.12, -0.15);
  if (ll) setEulerYXZ(ll, -1.15, 0, 0);
  if (lr) setEulerYXZ(lr, -1.15, 0, 0);
  const spine = byName.get("spine");
  if (spine) setEulerYXZ(spine, 0.12, 0, 0);
  const hips = byName.get("hips");
  if (hips) {
    const t = hips.getTranslation();
    hips.setTranslation([t[0], t[1] - 0.05, t[2] + 0.02]);
  }

  // Uniform scale so seated rider is ~0.85m tall from hip-ish — apply on Rig root
  const rootNode = byName.get("Rig") || byName.get("root");
  if (rootNode) {
    rootNode.setScale([0.38, 0.38, 0.38]);
  }

  // Ranch-neutral base color on materials (drop pink / neon)
  for (const mat of doc.getRoot().listMaterials()) {
    const name = (mat.getName() || "").toLowerCase();
    const base = mat.getBaseColorFactor() || [1, 1, 1, 1];
    const [r, g, b] = base;
    const pinkish = r > 0.55 && g < 0.55 && b > 0.45;
    if (pinkish) mat.setBaseColorFactor([0.77, 0.63, 0.48, 1]);
    else if (/hair|hood|cape/.test(name)) mat.setBaseColorFactor([0.23, 0.16, 0.11, 1]);
    else if (/boot|leather|belt/.test(name)) mat.setBaseColorFactor([0.23, 0.14, 0.09, 1]);
    else if (b > r && b > g) mat.setBaseColorFactor([0.24, 0.35, 0.47, 1]); // denim
    else if (r > g + 0.15) mat.setBaseColorFactor([0.42, 0.23, 0.16, 1]); // brick shirt
    else mat.setBaseColorFactor([0.54, 0.48, 0.36, 1]); // khaki
    mat.setMetallicFactor(0);
    mat.setRoughnessFactor(0.7);
  }

  await doc.transform(dedupFn(), pruneFn());
  const out = join(outIOS, "rider.glb");
  await io.write(out, doc);
  copyFileSync(out, join(outWeb, "rider.glb"));
  console.log("[v8] rider.glb", readFileSync(out).length);
}

console.log("[v8] preparing morgan (Realtime Rancher CC0 horse)…");
{
  const src = "/tmp/cc0-models/Horse_Realtime.glb";
  if (!existsSync(src)) throw new Error("missing Horse_Realtime.glb");
  const doc = await io.read(src);

  // Scale: source ~14.5 on Z length → target ~2.1. Also face +X.
  // Apply on scene roots
  const roots = doc.getRoot().listScenes()[0]?.listChildren() || doc.getRoot().listNodes().filter((n) => {
    // top-level-ish
    return true;
  });
  // Find nodes with no parent
  const all = doc.getRoot().listNodes();
  const children = new Set();
  for (const n of all) for (const c of n.listChildren()) children.add(c);
  const tops = all.filter((n) => !children.has(n));
  const s = 2.1 / 14.47;
  // Wrap: create a root group if needed — set scale on each top and rotate Y -90°
  for (const n of tops) {
    n.setScale([s, s, s]);
    // rotation Y = -PI/2
    const hy = -Math.PI / 4; // wait -PI/2
  }
  // Proper -90° Y
  const y = -Math.PI / 2;
  const qy = Math.sin(y / 2), qw = Math.cos(y / 2);
  for (const n of tops) {
    n.setRotation([0, qy, 0, qw]);
    n.setScale([s, s, s]);
  }

  for (const mat of doc.getRoot().listMaterials()) {
    mat.setMetallicFactor(0);
    mat.setRoughnessFactor(0.82);
    // Keep textures; nudge base toward bay if untextured
    const f = mat.getBaseColorFactor();
    if (!mat.getBaseColorTexture() && f) {
      mat.setBaseColorFactor([0.42, 0.26, 0.16, 1]);
    }
  }

  await doc.transform(dedupFn(), pruneFn());
  const out = join(outIOS, "morgan.glb");
  await io.write(out, doc);
  copyFileSync(out, join(outWeb, "morgan.glb"));
  console.log("[v8] morgan.glb", readFileSync(out).length);
}

// Seat anchor can't easily be added as empty in gltf-transform without a node —
// write a tiny sidecar JSON for loaders; Horse3DNode already has withers fallback.
writeFileSync(
  join(outIOS, "seat_anchor.json"),
  JSON.stringify({ morgan: { x: -0.05, y: 1.15, z: 0.0 }, note: "withers seat for Realtime Rancher horse @ ~2.1m length" }, null, 2),
);
copyFileSync(join(outIOS, "seat_anchor.json"), join(outWeb, "seat_anchor.json"));

const manifest = {
  version: 8,
  importedAt: new Date().toISOString(),
  primaryArt: "cc0-imported-v8",
  models: ["morgan", "rider", "meadow_clump", "tree", "cloud_puff"],
  horseSource: "Realtime Rancher 3D Model Pack (CC0) via OpenGameArt",
  riderSource: "KayKit Adventurers Rogue (CC0) — weapons stripped, seated bone pose",
  note: "v8 coherent mount + barn; bake-ios-models.mjs remains fallback only.",
};
writeFileSync(join(outIOS, "manifest.json"), JSON.stringify(manifest, null, 2));
writeFileSync(join(outWeb, "manifest.json"), JSON.stringify(manifest, null, 2));
console.log("[v8] done");
