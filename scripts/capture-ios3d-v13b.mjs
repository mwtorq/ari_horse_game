/**
 * v13b proofs — HorseModel + v11 plaid/helmet Avatar, dry photo turf, soft HT light, dense fluff.
 * Ship only if better than ios3d-v11b-pasture AND dry ground (no wet/pond).
 */
import { spawn } from "node:child_process";
import { mkdir, writeFile, copyFile, access } from "node:fs/promises";
import { join } from "node:path";
import { createRequire } from "node:module";

const require = createRequire(join(new URL(".", import.meta.url).pathname, "package.json"));
const { chromium } = require("playwright");

const outDir = process.env.PROOF_OUT || "/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media";
const root = new URL("../web-3d-game", import.meta.url).pathname;
const wait = (ms) => new Promise((r) => setTimeout(r, ms));

async function cdpShot(page, dest) {
  const client = await page.context().newCDPSession(page);
  const { data } = await client.send("Page.captureScreenshot", { format: "png", fromSurface: true });
  await writeFile(dest, Buffer.from(data, "base64"));
  await client.detach();
}

async function main() {
  const port = 5221;
  const child = spawn(
    "npx",
    ["vite", "--host", "127.0.0.1", "--port", String(port), "--strictPort"],
    { cwd: root, stdio: ["ignore", "pipe", "pipe"] },
  );
  let ready = false;
  const onData = (d) => {
    if (String(d).includes(String(port))) ready = true;
    process.stderr.write(d);
  };
  child.stdout.on("data", onData);
  child.stderr.on("data", onData);
  for (let i = 0; i < 120 && !ready; i++) await wait(250);
  if (!ready) {
    console.error("vite not ready");
    child.kill();
    process.exit(1);
  }

  const browser = await chromium.launch({ headless: true });
  await mkdir(outDir, { recursive: true });
  await mkdir("/opt/cursor/artifacts", { recursive: true });

  const shots = [
    { url: `http://127.0.0.1:${port}/lush-preview.html?view=pasture`, name: "ios3d-v13b-pasture.png" },
    { url: `http://127.0.0.1:${port}/lush-preview.html?view=barn`, name: "ios3d-v13b-barn.png" },
    { url: `http://127.0.0.1:${port}/lush-preview.html?view=ride`, name: "ios3d-v13b-ride.png" },
  ];

  for (const shot of shots) {
    const page = await browser.newPage({ viewport: { width: 1280, height: 720 } });
    page.on("pageerror", (e) => console.error("PAGEERROR", e.message));
    console.log("loading", shot.url);
    await page.goto(shot.url, { waitUntil: "domcontentloaded", timeout: 180000 });
    await page.waitForFunction(() => window.__ready === true, null, { timeout: 180000 });
    const err = await page.evaluate(() => window.__error || null);
    if (err) console.error("BOOTERR", err);
    if (shot.name.includes("pasture")) {
      const dump = await page.evaluate(() => {
        const scene = window.__scene;
        let ground = null;
        scene?.traverse?.((o) => {
          if (o.name === "meadowGround") ground = o;
        });
        const img = ground?.material?.map?.image;
        if (!img) return { ok: false, reason: "no map image" };
        const w = img.width || img.naturalWidth || 0;
        const h = img.height || img.naturalHeight || 0;
        const c = document.createElement("canvas");
        c.width = w;
        c.height = h;
        const ctx = c.getContext("2d");
        ctx.drawImage(img, 0, 0);
        const { data } = ctx.getImageData(0, 0, w, h);
        let min = 999,
          max = 0,
          sum = 0;
        const n = w * h;
        for (let i = 0; i < data.length; i += 4) {
          const v = (data[i] + data[i + 1] + data[i + 2]) / 3;
          if (v < min) min = v;
          if (v > max) max = v;
          sum += v;
        }
        return { ok: true, w, h, min, max, mean: sum / n, dataUrl: c.toDataURL("image/jpeg", 0.85) };
      });
      console.log("meadow tex", dump.ok, dump.w, dump.h, dump.min, dump.max, dump.mean, dump.reason || "");
      if (dump.ok && dump.dataUrl) {
        const b64 = dump.dataUrl.split(",")[1];
        const albedo = join(outDir, "ios3d-v13b-meadow-albedo.png");
        await writeFile(albedo, Buffer.from(b64, "base64"));
        await copyFile(albedo, join("/opt/cursor/artifacts", "ios3d-v13b-meadow-albedo.png"));
        console.log("wrote", albedo);
      }
    }
    await wait(4500);
    const dest = join(outDir, shot.name);
    await cdpShot(page, dest);
    await copyFile(dest, join("/opt/cursor/artifacts", shot.name));
    await access(dest);
    const { statSync } = await import("node:fs");
    console.log("wrote", dest, statSync(dest).size);
    await page.close();
  }

  await browser.close();
  child.kill("SIGTERM");
  process.exit(0);
}

main().catch((e) => {
  console.error(e);
  process.exit(1);
});
