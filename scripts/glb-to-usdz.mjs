/**
 * Convert bundled GLB (web HorseModel / Avatar) → USDZ for SceneKit.
 * USDZ preserves vertex colors + baseColor textures that OBJ drops.
 * Runs in Playwright (Three.js texture decode needs a browser).
 */
import { spawn } from "node:child_process";
import { readFileSync, writeFileSync, mkdirSync, existsSync } from "node:fs";
import { join, dirname } from "node:path";
import { fileURLToPath } from "node:url";
import { createRequire } from "node:module";

const __dirname = dirname(fileURLToPath(import.meta.url));
const root = join(__dirname, "..");
const webRoot = join(root, "web-3d-game");
const outIOS = join(root, "HorseGame/Models");
const outWeb = join(webRoot, "public/models");
const require = createRequire(join(root, "scripts/package.json"));
const { chromium } = require("playwright");

const wait = (ms) => new Promise((r) => setTimeout(r, ms));
mkdirSync(outIOS, { recursive: true });
mkdirSync(outWeb, { recursive: true });

// Minimal HTML that loads three from vite and converts ArrayBuffers → USDZ
const htmlPath = join(webRoot, "usdz-export.html");
writeFileSync(
  htmlPath,
  `<!doctype html>
<html><body>
<script type="module">
import * as THREE from "three";
import { GLTFLoader } from "three/examples/jsm/loaders/GLTFLoader.js";
import { USDZExporter } from "three/examples/jsm/exporters/USDZExporter.js";

window.__ready = false;
window.__error = null;
window.convert = async (horseB64, riderB64) => {
  const fromB64 = (b64) => {
    const bin = atob(b64);
    const bytes = new Uint8Array(bin.length);
    for (let i = 0; i < bin.length; i++) bytes[i] = bin.charCodeAt(i);
    return bytes.buffer;
  };
  const toB64 = (buf) => {
    const bytes = new Uint8Array(buf);
    let s = "";
    const chunk = 0x8000;
    for (let i = 0; i < bytes.length; i += chunk) s += String.fromCharCode(...bytes.subarray(i, i + chunk));
    return btoa(s);
  };
  const loader = new GLTFLoader();
  const exporter = new USDZExporter();
  const prep = (scene) => {
    scene.traverse((obj) => {
      if (!obj.isMesh) return;
      const mats = Array.isArray(obj.material) ? obj.material : [obj.material];
      for (let i = 0; i < mats.length; i++) {
        const m = mats[i];
        if (!m) continue;
        if (m.isMeshBasicMaterial) {
          const std = new THREE.MeshStandardMaterial({
            color: m.color?.clone?.() ?? new THREE.Color(0xffffff),
            map: m.map ?? null,
            transparent: m.transparent,
            opacity: m.opacity,
            side: m.side,
            roughness: 0.72,
            metalness: 0.02,
            vertexColors: !!obj.geometry?.attributes?.color,
          });
          mats[i] = std;
        } else if (obj.geometry?.attributes?.color) {
          m.vertexColors = true;
          m.needsUpdate = true;
        }
      }
      obj.material = Array.isArray(obj.material) ? mats : mats[0];
    });
  };
  const one = async (ab) => {
    const gltf = await loader.parseAsync(ab, "");
    prep(gltf.scene);
    const usdz = await exporter.parseAsync(gltf.scene, {
      maxTextureSize: 1024,
      includeAnchoringProperties: false,
      onlyVisible: true,
      quickLookCompatible: true,
    });
    return toB64(usdz);
  };
  return {
    horse: await one(fromB64(horseB64)),
    rider: await one(fromB64(riderB64)),
  };
};
window.__ready = true;
</script>
</body></html>
`,
);

async function main() {
  const port = 5217;
  const child = spawn("npx", ["vite", "--host", "127.0.0.1", "--port", String(port), "--strictPort"], {
    cwd: webRoot,
    stdio: ["ignore", "pipe", "pipe"],
  });
  let ready = false;
  const on = (d) => {
    if (String(d).includes(String(port))) ready = true;
    process.stderr.write(d);
  };
  child.stdout.on("data", on);
  child.stderr.on("data", on);
  for (let i = 0; i < 120 && !ready; i++) await wait(250);
  if (!ready) throw new Error("vite not ready");

  const horseB64 = readFileSync(join(outIOS, "morgan.glb")).toString("base64");
  const riderB64 = readFileSync(join(outIOS, "rider.glb")).toString("base64");

  const browser = await chromium.launch({ headless: true });
  const page = await browser.newPage();
  page.on("pageerror", (e) => console.error("PAGEERROR", e.message));
  await page.goto(`http://127.0.0.1:${port}/usdz-export.html`, { waitUntil: "domcontentloaded", timeout: 120000 });
  await page.waitForFunction(() => window.__ready === true, null, { timeout: 120000 });

  console.log("converting… horse", horseB64.length, "rider", riderB64.length);
  const result = await page.evaluate(
    async ({ horseB64, riderB64 }) => window.convert(horseB64, riderB64),
    { horseB64, riderB64 },
  );

  for (const [name, b64] of [
    ["morgan", result.horse],
    ["rider", result.rider],
  ]) {
    const buf = Buffer.from(b64, "base64");
    writeFileSync(join(outIOS, `${name}.usdz`), buf);
    writeFileSync(join(outWeb, `${name}.usdz`), buf);
    console.log("wrote", name + ".usdz", buf.length);
  }

  await browser.close();
  child.kill("SIGTERM");
  // leave helper html — useful for re-bakes; gitignore if needed
  if (existsSync(htmlPath)) {
    // keep committed only if small; it's a helper for the script
  }
}

main().catch((e) => {
  console.error(e);
  process.exit(1);
});
