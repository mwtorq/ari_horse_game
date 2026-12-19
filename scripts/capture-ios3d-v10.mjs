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
  const port = 5210;
  const child = spawn(
    "npx",
    ["vite", "--host", "127.0.0.1", "--port", String(port), "--strictPort"],
    { cwd: root, stdio: ["ignore", "pipe", "pipe"] },
  );
  let ready = false;
  const onData = (d) => {
    const s = String(d);
    if (s.includes(String(port))) ready = true;
    process.stderr.write(s);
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

  for (const [view, name] of [
    ["pasture", "ios3d-v10-pasture.png"],
    ["barn", "ios3d-v10-barn.png"],
    ["ride", "ios3d-v10-ride.png"],
  ]) {
    const page = await browser.newPage({ viewport: { width: 1280, height: 720 } });
    page.on("pageerror", (e) => console.error("PAGEERROR", e.message));
    page.on("console", (m) => {
      const t = m.text();
      if (m.type() === "error" || t.includes("[mount]")) console.log("CONSOLE", t.slice(0, 400));
    });
    const url = `http://127.0.0.1:${port}/lush-preview.html?view=${view}`;
    console.log("loading", url);
    await page.goto(url, { waitUntil: "domcontentloaded", timeout: 180000 });
    await page.waitForFunction(() => window.__ready === true, null, { timeout: 180000 });
    const err = await page.evaluate(() => window.__error || null);
    if (err) console.error("boot error", err);
    await wait(5000);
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

main().catch((e) => {
  console.error(e);
  process.exit(1);
});
