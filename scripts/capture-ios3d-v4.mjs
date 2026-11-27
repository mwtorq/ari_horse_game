import { spawn } from "node:child_process";
import { mkdir, writeFile, copyFile, access } from "node:fs/promises";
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
  const child = spawn("npx", ["vite", "--host", "127.0.0.1", "--port", "5186"], {
    cwd: root, stdio: ["ignore", "pipe", "pipe"],
  });
  let ready = false;
  const onData = (d) => { if (String(d).includes("5186")) ready = true; };
  child.stdout.on("data", onData);
  child.stderr.on("data", onData);
  for (let i = 0; i < 100 && !ready; i++) await wait(250);

  const browser = await chromium.launch({ headless: true });
  await mkdir(outDir, { recursive: true });
  await mkdir("/opt/cursor/artifacts", { recursive: true });

  const shots = [
    ["pasture", "ios3d-v4-pasture.png"],
    ["barn", "ios3d-v4-barn.png"],
    ["ride", "ios3d-v4-ride.png"],
  ];

  for (const [view, name] of shots) {
    const page = await browser.newPage({ viewport: { width: 1280, height: 720 } });
    page.on("pageerror", (e) => console.error("PAGEERROR", e.message));
    const url = `http://127.0.0.1:5186/lush-preview.html?view=${view}`;
    console.log("loading", url);
    await page.goto(url, { waitUntil: "domcontentloaded", timeout: 180000 });
    await page.waitForFunction(() => window.__ready === true, null, { timeout: 120000 });
    await wait(3000);
    const dest = join(outDir, name);
    await cdpShot(page, dest);
    await copyFile(dest, join("/opt/cursor/artifacts", name));
    await access(dest);
    const { statSync } = await import("node:fs");
    console.log("wrote", dest, statSync(dest).size);
    await page.close();
  }

  await browser.close();
  child.kill("SIGTERM");
  process.exit(0);
}

main().catch((e) => { console.error(e); process.exit(1); });
