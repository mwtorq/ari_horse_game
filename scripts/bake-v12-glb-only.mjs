/**
 * Re-bake morgan/rider GLB from live HorseModel+Avatar (no OBJ — USDZ is SceneKit path).
 */
import { spawn } from "node:child_process";
import { writeFileSync, copyFileSync, mkdirSync } from "node:fs";
import { join } from "node:path";
import { createRequire } from "node:module";

const require = createRequire(join(new URL(".", import.meta.url).pathname, "package.json"));
const { chromium } = require("playwright");

const root = new URL("../web-3d-game", import.meta.url).pathname;
const outIOS = join(root, "../HorseGame/Models");
const wait = (ms) => new Promise((r) => setTimeout(r, ms));

async function main() {
  mkdirSync(outIOS, { recursive: true });
  const port = 5220;
  const child = spawn("npx", ["vite", "--host", "127.0.0.1", "--port", String(port), "--strictPort"], {
    cwd: root,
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

  const browser = await chromium.launch({ headless: true });
  const page = await browser.newPage({ viewport: { width: 64, height: 64 } });
  page.on("pageerror", (e) => console.error("PAGEERROR", e.message));
  await page.goto(`http://127.0.0.1:${port}/bake-export.html`, { waitUntil: "domcontentloaded", timeout: 180000 });
  await page.waitForFunction(() => window.__ready === true, null, { timeout: 300000 });
  const err = await page.evaluate(() => window.__error || null);
  if (err) throw new Error(err);

  const payload = await page.evaluate(async () => {
    const b = window.__bake;
    const toB64 = async (buf) => {
      const bytes = new Uint8Array(buf);
      let s = "";
      const chunk = 0x8000;
      for (let i = 0; i < bytes.length; i += chunk) s += String.fromCharCode(...bytes.subarray(i, i + chunk));
      return btoa(s);
    };
    return {
      horseB64: await toB64(b.horse),
      riderB64: await toB64(b.rider),
      meta: b.meta,
      horseBytes: b.horseBytes,
      riderBytes: b.riderBytes,
    };
  });

  writeFileSync(join(outIOS, "morgan.glb"), Buffer.from(payload.horseB64, "base64"));
  writeFileSync(join(outIOS, "rider.glb"), Buffer.from(payload.riderB64, "base64"));
  writeFileSync(join(outIOS, "seat_anchor.json"), JSON.stringify(payload.meta, null, 2) + "\n");
  console.log("glb baked", payload.horseBytes, payload.riderBytes, payload.meta);

  await browser.close();
  child.kill("SIGTERM");
  process.exit(0);
}

main().catch((e) => {
  console.error(e);
  process.exit(1);
});
