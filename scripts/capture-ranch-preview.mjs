import { spawn } from "node:child_process";
import { mkdir, writeFile, copyFile } from "node:fs/promises";
import { join } from "node:path";
import { chromium } from "playwright";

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
  const child = spawn("npx", ["vite", "--host", "127.0.0.1", "--port", "5179"], {
    cwd: root, stdio: ["ignore", "pipe", "pipe"],
  });
  let ready = false;
  const onData = (d) => { if (String(d).includes("5179")) ready = true; };
  child.stdout.on("data", onData);
  child.stderr.on("data", onData);
  for (let i = 0; i < 80 && !ready; i++) await wait(250);

  const browser = await chromium.launch({ headless: true });
  await mkdir(outDir, { recursive: true });
  await mkdir("/opt/cursor/artifacts", { recursive: true });

  const shots = [
    ["ranch", "ios3d-pasture-immersive.png"],
    ["barncam", "ios3d-barn-immersive.png"],
    ["ride&gait=canter", "ios3d-ride-immersive.png"],
  ];

  for (const [view, name] of shots) {
    const page = await browser.newPage({ viewport: { width: 1280, height: 720 } });
    const url = `http://127.0.0.1:5179/model-preview.html?view=${view}`;
    console.log("loading", url);
    await page.goto(url, { waitUntil: "domcontentloaded", timeout: 180000 });
    await wait(view.startsWith("ranch") || view.startsWith("barn") ? 8000 : 3000);
    const dest = join(outDir, name);
    await cdpShot(page, dest);
    await copyFile(dest, join("/opt/cursor/artifacts", name));
    const { statSync } = await import("node:fs");
    console.log("wrote", dest, statSync(dest).size);
    await page.close();
  }

  await browser.close();
  child.kill("SIGTERM");
  process.exit(0);
}

main().catch((e) => { console.error(e); process.exit(1); });
