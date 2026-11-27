/**
 * v12 proofs — soft organic meadow (no Minecraft/prism grass) + matte HorseModel/Avatar.
 * Self-reject if ground still reads blocky.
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
    { url: `http://127.0.0.1:${port}/lush-preview.html?view=pasture`, name: "ios3d-v12-pasture.png" },
    { url: `http://127.0.0.1:${port}/lush-preview.html?view=barn`, name: "ios3d-v12-barn.png" },
    { url: `http://127.0.0.1:${port}/lush-preview.html?view=ride`, name: "ios3d-v12-ride.png" },
  ];

  for (const shot of shots) {
    const page = await browser.newPage({ viewport: { width: 1280, height: 720 } });
    page.on("pageerror", (e) => console.error("PAGEERROR", e.message));
    console.log("loading", shot.url);
    await page.goto(shot.url, { waitUntil: "domcontentloaded", timeout: 180000 });
    await page.waitForFunction(() => window.__ready === true, null, { timeout: 180000 });
    const err = await page.evaluate(() => window.__error || null);
    if (err) console.error("BOOTERR", err);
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
