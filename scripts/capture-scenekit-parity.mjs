import { createServer } from "node:http";
import { createReadStream, existsSync } from "node:fs";
import { mkdir, copyFile } from "node:fs/promises";
import { extname, join, resolve } from "node:path";
import { fileURLToPath } from "node:url";
import { chromium } from "playwright";

const __dirname = fileURLToPath(new URL(".", import.meta.url));
const repo = resolve(__dirname, "..");
const preview = join(__dirname, "scenekit-parity-preview.html");
const threeMod = join(repo, "web-3d-game/node_modules/three/build/three.module.js");
const outDir = process.env.PROOF_OUT || "/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media";

const mime = {
  ".html": "text/html",
  ".js": "text/javascript",
  ".mjs": "text/javascript",
};

async function main() {
  if (!existsSync(threeMod)) throw new Error("three module missing — npm install in web-3d-game");
  const server = createServer((req, res) => {
    const url = req.url?.split("?")[0] || "/";
    let file;
    if (url === "/" || url.startsWith("/preview")) file = preview;
    else if (url.startsWith("/node_modules/three/")) file = join(repo, "web-3d-game", url.slice(1));
    else {
      res.writeHead(404); res.end("missing"); return;
    }
    if (!existsSync(file)) { res.writeHead(404); res.end("missing file"); return; }
    res.writeHead(200, { "Content-Type": mime[extname(file)] || "application/octet-stream" });
    createReadStream(file).pipe(res);
  });
  await new Promise((r) => server.listen(5198, "127.0.0.1", r));

  const browser = await chromium.launch({ headless: true });
  await mkdir(outDir, { recursive: true });
  const shots = [
    ["pasture", "ios3d-pasture-immersive.png"],
    ["barn", "ios3d-barn-immersive.png"],
    ["ride", "ios3d-ride-immersive.png"],
  ];
  for (const [shot, name] of shots) {
    const page = await browser.newPage({ viewport: { width: 1280, height: 720 } });
    await page.goto(`http://127.0.0.1:5198/preview?shot=${shot}`, { waitUntil: "networkidle", timeout: 60000 });
    await page.waitForFunction(() => window.__ready === true, null, { timeout: 30000 });
    await page.waitForTimeout(800);
    const dest = join(outDir, name);
    await page.screenshot({ path: dest, type: "png" });
    // also stash under artifacts for PR walkthrough
    await mkdir("/opt/cursor/artifacts", { recursive: true });
    await copyFile(dest, join("/opt/cursor/artifacts", name));
    console.log("wrote", dest);
    await page.close();
  }
  await browser.close();
  server.close();
}

main().catch((e) => { console.error(e); process.exit(1); });
