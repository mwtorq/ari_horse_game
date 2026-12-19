import { spawn } from "node:child_process";
import { writeFileSync, copyFileSync, mkdirSync } from "node:fs";
import { join } from "node:path";
import { createRequire } from "node:module";

const require = createRequire(join(new URL(".", import.meta.url).pathname, "package.json"));
const { chromium } = require("playwright");

const root = new URL("../web-3d-game", import.meta.url).pathname;
const outIOS = join(root, "../HorseGame/Models");
const outWeb = join(root, "public/models");
const wait = (ms) => new Promise((r) => setTimeout(r, ms));

async function main() {
  mkdirSync(outIOS, { recursive: true });
  mkdirSync(outWeb, { recursive: true });
  const port = 5213;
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
  page.on("console", (m) => console.log("C", m.text().slice(0, 400)));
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
      horseObj: b.horseObj,
      riderObj: b.riderObj,
      meta: b.meta,
      horseBytes: b.horseBytes,
      riderBytes: b.riderBytes,
    };
  });

  const horse = Buffer.from(payload.horseB64, "base64");
  const rider = Buffer.from(payload.riderB64, "base64");
  writeFileSync(join(outIOS, "morgan.glb"), horse);
  writeFileSync(join(outIOS, "rider.glb"), rider);
  writeFileSync(join(outIOS, "morgan.obj"), payload.horseObj);
  writeFileSync(join(outIOS, "rider.obj"), payload.riderObj);
  writeFileSync(join(outIOS, "morgan.mtl"), "# v11 web HorseModel\nnewmtl mat\nKd 0.55 0.3 0.15\nillum 1\n");
  writeFileSync(join(outIOS, "rider.mtl"), "# v11 web Avatar\nnewmtl mat\nKd 0.9 0.75 0.65\nillum 1\n");
  // Prefix mtllib
  writeFileSync(join(outIOS, "morgan.obj"), `mtllib morgan.mtl\nusemtl mat\n` + payload.horseObj.replace(/^mtllib.*\n/m, ""));
  writeFileSync(join(outIOS, "rider.obj"), `mtllib rider.mtl\nusemtl mat\n` + payload.riderObj.replace(/^mtllib.*\n/m, ""));

  for (const f of ["morgan.glb", "rider.glb", "morgan.obj", "rider.obj", "morgan.mtl", "rider.mtl"]) {
    copyFileSync(join(outIOS, f), join(outWeb, f));
  }
  writeFileSync(join(outIOS, "seat_anchor.json"), JSON.stringify(payload.meta, null, 2) + "\n");
  copyFileSync(join(outIOS, "seat_anchor.json"), join(outWeb, "seat_anchor.json"));
  console.log("baked", payload.horseBytes, payload.riderBytes, payload.meta);

  await browser.close();
  child.kill("SIGTERM");
}

main().catch((e) => {
  console.error(e);
  process.exit(1);
});
