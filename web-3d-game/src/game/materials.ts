import * as THREE from "three";

/** Soft painterly textures via canvas — no external assets */
function canvasTex(
  draw: (ctx: CanvasRenderingContext2D, size: number) => void,
  size = 512,
): THREE.CanvasTexture {
  const c = document.createElement("canvas");
  c.width = c.height = size;
  const ctx = c.getContext("2d")!;
  draw(ctx, size);
  const tex = new THREE.CanvasTexture(c);
  tex.colorSpace = THREE.SRGBColorSpace;
  tex.wrapS = tex.wrapT = THREE.RepeatWrapping;
  tex.anisotropy = 16;
  tex.magFilter = THREE.LinearFilter;
  tex.minFilter = THREE.LinearMipmapLinearFilter;
  tex.generateMipmaps = true;
  return tex;
}

const rr = (a: number, b: number) => a + Math.random() * (b - a);

/** Soft elliptical wash — preferred over hard pixel speckles */
function softBlob(
  ctx: CanvasRenderingContext2D,
  x: number,
  y: number,
  rx: number,
  ry: number,
  color: string,
) {
  const g = ctx.createRadialGradient(x, y, 0, x, y, Math.max(rx, ry));
  g.addColorStop(0, color);
  g.addColorStop(1, "rgba(0,0,0,0)");
  ctx.fillStyle = g;
  ctx.beginPath();
  ctx.ellipse(x, y, rx, ry, 0, 0, Math.PI * 2);
  ctx.fill();
}

/** softBlob that wraps across canvas edges so the texture tiles without visible seams */
function tileBlob(
  ctx: CanvasRenderingContext2D,
  s: number,
  x: number,
  y: number,
  rx: number,
  ry: number,
  color: string,
) {
  const r = Math.max(rx, ry);
  const xs = [0];
  const ys = [0];
  if (x < r) xs.push(s);
  if (x > s - r) xs.push(-s);
  if (y < r) ys.push(s);
  if (y > s - r) ys.push(-s);
  for (const ox of xs) for (const oy of ys) softBlob(ctx, x + ox, y + oy, rx, ry, color);
}

/** Thin curved stroke drawn with wraparound copies (grain, blades, veins) */
function tileStroke(
  ctx: CanvasRenderingContext2D,
  s: number,
  x0: number,
  y0: number,
  cx: number,
  cy: number,
  x1: number,
  y1: number,
  color: string,
  width: number,
) {
  ctx.strokeStyle = color;
  ctx.lineWidth = width;
  ctx.lineCap = "round";
  for (const ox of [-s, 0, s]) {
    for (const oy of [-s, 0, s]) {
      const minX = Math.min(x0, x1, cx) + ox;
      const maxX = Math.max(x0, x1, cx) + ox;
      const minY = Math.min(y0, y1, cy) + oy;
      const maxY = Math.max(y0, y1, cy) + oy;
      if (maxX < 0 || minX > s || maxY < 0 || minY > s) continue;
      ctx.beginPath();
      ctx.moveTo(x0 + ox, y0 + oy);
      ctx.quadraticCurveTo(cx + ox, cy + oy, x1 + ox, y1 + oy);
      ctx.stroke();
    }
  }
}

const rgba = (r: number, g: number, b: number, a: number) => `rgba(${r | 0},${g | 0},${b | 0},${a})`;

export const Textures = {
  grass: canvasTex((ctx, s) => {
    const k = s / 256;
    // OBVIOUS meadow shift: warm golden-sage ranch grass (not neon Minecraft green)
    ctx.fillStyle = "#9aaa58";
    ctx.fillRect(0, 0, s, s);
    // broad value drifts, then mid washes, then fine soft variation
    for (let i = 0; i < 26; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(40, 90) * k, rr(34, 76) * k, rgba(rr(52, 96), rr(150, 214), rr(66, 104), rr(0.12, 0.22)));
    for (let i = 0; i < 22; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(34, 80) * k, rr(28, 64) * k, rgba(rr(30, 56), rr(98, 142), rr(40, 70), rr(0.1, 0.2)));
    for (let i = 0; i < 90; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(10, 30) * k, rr(8, 24) * k, rgba(rr(110, 170), rr(190, 230), rr(80, 120), rr(0.07, 0.14)));
    for (let i = 0; i < 60; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(12, 34) * k, rr(10, 26) * k, rgba(rr(188, 214), rr(196, 214), rr(96, 130), rr(0.05, 0.1)));
    // sun-warmed golden patches, cool shaded hollows and clover specks for ranch-meadow variety
    for (let i = 0; i < 18; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(46, 100) * k, rr(38, 84) * k, rgba(rr(196, 224), rr(190, 216), rr(88, 124), rr(0.07, 0.14)));
    for (let i = 0; i < 16; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(40, 92) * k, rr(34, 78) * k, rgba(rr(30, 54), rr(86, 124), rr(78, 112), rr(0.08, 0.16)));
    for (let i = 0; i < 70; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(3, 8) * k, rr(3, 7) * k, rgba(rr(74, 120), rr(168, 214), rr(70, 108), rr(0.12, 0.22)));
    for (let i = 0; i < 14; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(1.5, 3) * k, rr(1.5, 3) * k, Math.random() < 0.6 ? rgba(255, 252, 224, rr(0.22, 0.4)) : rgba(255, 220, 90, rr(0.2, 0.34)));
    // faint blade strokes, low alpha so they read as meadow grain, not noise
    for (let i = 0; i < 900; i++) {
      const x = rr(0, s);
      const y = rr(0, s);
      const len = rr(7, 16) * k;
      const lean = rr(-3, 3) * k;
      const dark = Math.random() < 0.5;
      tileStroke(ctx, s, x, y, x + lean * 0.5, y - len * 0.55, x + lean, y - len,
        dark ? rgba(36, 104, 50, rr(0.06, 0.13)) : rgba(150, 214, 104, rr(0.06, 0.12)), rr(0.9, 1.6) * k);
    }
  }),
  dirt: canvasTex((ctx, s) => {
    const k = s / 256;
    ctx.fillStyle = "#b99569";
    ctx.fillRect(0, 0, s, s);
    for (let i = 0; i < 40; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(26, 70) * k, rr(20, 54) * k, rgba(rr(150, 206), rr(112, 156), rr(66, 104), rr(0.12, 0.22)));
    for (let i = 0; i < 40; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(20, 56) * k, rr(16, 44) * k, rgba(rr(88, 130), rr(60, 92), rr(34, 58), rr(0.1, 0.18)));
    for (let i = 0; i < 70; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(5, 12) * k, rr(4, 10) * k, rgba(rr(210, 236), rr(186, 214), rr(150, 180), rr(0.1, 0.2)));
    for (let i = 0; i < 40; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(4, 9) * k, rr(3, 7) * k, rgba(70, 50, 34, rr(0.12, 0.22)));
    for (let i = 0; i < 14; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(34, 80) * k, rr(26, 60) * k, rgba(rr(200, 228), rr(160, 188), rr(110, 138), rr(0.07, 0.13)));
    for (let i = 0; i < 12; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(28, 64) * k, rr(22, 52) * k, rgba(rr(96, 124), rr(104, 128), rr(60, 80), rr(0.06, 0.11)));
    for (let i = 0; i < 36; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(2, 5) * k, rr(2, 4) * k, rgba(rr(150, 190), rr(138, 172), rr(120, 150), rr(0.2, 0.34)));
    for (let i = 0; i < 90; i++) {
      const x = rr(0, s);
      const y = rr(0, s);
      const a = rr(0, Math.PI * 2);
      const l = rr(6, 18) * k;
      tileStroke(ctx, s, x, y, x + Math.cos(a) * l * 0.5 + 2, y + Math.sin(a) * l * 0.5 - 2, x + Math.cos(a) * l, y + Math.sin(a) * l,
        rgba(80, 56, 36, rr(0.06, 0.12)), rr(0.8, 1.4) * k);
    }
  }),
  sand: canvasTex((ctx, s) => {
    const k = s / 256;
    ctx.fillStyle = "#e0cfa2";
    ctx.fillRect(0, 0, s, s);
    for (let i = 0; i < 34; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(30, 76) * k, rr(24, 58) * k, rgba(rr(232, 252), rr(214, 236), rr(160, 196), rr(0.12, 0.22)));
    for (let i = 0; i < 28; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(24, 60) * k, rr(18, 46) * k, rgba(rr(176, 204), rr(148, 176), rr(100, 130), rr(0.08, 0.16)));
    // soft wind ripples
    for (let i = 0; i < 26; i++) {
      const y = rr(0, s);
      const x = rr(0, s);
      const l = rr(50, 120) * k;
      tileStroke(ctx, s, x, y, x + l * 0.5, y + rr(-6, 6) * k, x + l, y + rr(-3, 3) * k,
        Math.random() < 0.5 ? rgba(255, 246, 214, rr(0.1, 0.18)) : rgba(160, 130, 86, rr(0.06, 0.11)), rr(1.4, 2.6) * k);
    }
    for (let i = 0; i < 80; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(2.5, 6) * k, rr(2, 5) * k, rgba(rr(150, 190), rr(120, 150), rr(86, 110), rr(0.1, 0.18)));
  }),
  wood: canvasTex((ctx, s) => {
    const k = s / 256;
    ctx.fillStyle = "#7f6040";
    ctx.fillRect(0, 0, s, s);
    for (let i = 0; i < 18; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(14, 30) * k, rr(60, 140) * k, rgba(rr(92, 150), rr(68, 108), rr(40, 70), rr(0.12, 0.22)));
    for (let i = 0; i < 16; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(10, 24) * k, rr(60, 120) * k, rgba(rr(40, 64), rr(26, 42), rr(14, 26), rr(0.1, 0.18)));
    for (let i = 0; i < 12; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(20, 44) * k, rr(80, 170) * k, rgba(rr(150, 196), rr(112, 150), rr(70, 100), rr(0.07, 0.13)));
    for (let i = 0; i < 10; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(18, 40) * k, rr(70, 150) * k, rgba(rr(110, 140), rr(116, 140), rr(98, 118), rr(0.05, 0.1)));
    // long vertical grain lines
    for (let i = 0; i < 210; i++) {
      const x = rr(0, s);
      const w = rr(-4, 4) * k;
      tileStroke(ctx, s, x, 0, x + w, s * 0.5, x, s,
        Math.random() < 0.65 ? rgba(52, 34, 18, rr(0.08, 0.2)) : rgba(190, 150, 104, rr(0.06, 0.12)), rr(0.7, 1.7) * k);
    }
    // occasional knots with soft growth rings
    for (let i = 0; i < 4; i++) {
      const x = rr(0, s);
      const y = rr(0, s);
      tileBlob(ctx, s, x, y, 10 * k, 18 * k, "rgba(44,28,14,0.42)");
      tileBlob(ctx, s, x, y, 18 * k, 34 * k, "rgba(60,40,20,0.2)");
    }
  }),
  bark: canvasTex((ctx, s) => {
    const k = s / 256;
    ctx.fillStyle = "#6e5038";
    ctx.fillRect(0, 0, s, s);
    for (let i = 0; i < 26; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(12, 26) * k, rr(50, 120) * k, rgba(rr(110, 160), rr(86, 120), rr(60, 86), rr(0.14, 0.26)));
    for (let i = 0; i < 24; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(10, 22) * k, rr(50, 110) * k, rgba(rr(34, 52), rr(24, 36), rr(16, 26), rr(0.14, 0.24)));
    for (let i = 0; i < 120; i++) {
      const x = rr(0, s);
      const y = rr(0, s);
      const l = rr(30, 90) * k;
      tileStroke(ctx, s, x, y, x + rr(-5, 5) * k, y + l * 0.5, x + rr(-3, 3) * k, y + l, rgba(28, 18, 10, rr(0.16, 0.34)), rr(1.2, 2.6) * k);
    }
    for (let i = 0; i < 60; i++) {
      const x = rr(0, s);
      const y = rr(0, s);
      const l = rr(20, 60) * k;
      tileStroke(ctx, s, x + 2 * k, y, x + 2 * k, y + l * 0.5, x + 2 * k, y + l, rgba(176, 146, 108, rr(0.08, 0.16)), rr(0.8, 1.6) * k);
    }
  }),
  leaf: canvasTex((ctx, s) => {
    const k = s / 256;
    // near-white so instance color drives hue; darker clumps give the crown inner depth
    ctx.fillStyle = "#eef2e8";
    ctx.fillRect(0, 0, s, s);
    for (let i = 0; i < 34; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(18, 46) * k, rr(14, 36) * k, rgba(rr(120, 160), rr(150, 188), rr(110, 140), rr(0.14, 0.26)));
    for (let i = 0; i < 26; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(14, 38) * k, rr(12, 30) * k, rgba(255, rr(250, 255), rr(224, 244), rr(0.18, 0.3)));
    for (let i = 0; i < 160; i++) {
      const x = rr(0, s);
      const y = rr(0, s);
      const dark = Math.random() < 0.55;
      tileBlob(ctx, s, x, y, rr(4, 9) * k, rr(3, 7) * k, dark ? rgba(70, 104, 64, rr(0.14, 0.26)) : rgba(255, 255, 238, rr(0.14, 0.24)));
    }
  }),
  coatDapple: canvasTex((ctx, s) => {
    ctx.fillStyle = "#d8d2c8";
    ctx.fillRect(0, 0, s, s);
    for (let i = 0; i < 80; i++) {
      const x = Math.random() * s;
      const y = Math.random() * s;
      const r = 6 + Math.random() * 14;
      const g = ctx.createRadialGradient(x, y, 0, x, y, r);
      g.addColorStop(0, "rgba(120,115,110,0.4)");
      g.addColorStop(1, "rgba(120,115,110,0)");
      ctx.fillStyle = g;
      ctx.beginPath();
      ctx.arc(x, y, r, 0, Math.PI * 2);
      ctx.fill();
    }
  }, 128),
  siding: canvasTex((ctx, s) => {
    ctx.fillStyle = "#ffffff";
    ctx.fillRect(0, 0, s, s);
    const rows = 8;
    for (let r = 0; r < rows; r++) {
      const y = (r / rows) * s;
      const g = ctx.createLinearGradient(0, y, 0, y + s / rows);
      g.addColorStop(0, "rgba(0,0,0,0.0)");
      g.addColorStop(0.8, "rgba(0,0,0,0.06)");
      g.addColorStop(1, "rgba(0,0,0,0.22)");
      ctx.fillStyle = g;
      ctx.fillRect(0, y, s, s / rows);
    }
  }),
  shingles: canvasTex((ctx, s) => {
    ctx.fillStyle = "#ffffff";
    ctx.fillRect(0, 0, s, s);
    const rows = 8;
    const h = s / rows;
    for (let r = 0; r < rows; r++) {
      const off = (r % 2) * (s / 12);
      for (let c = -1; c < 7; c++) {
        const x = c * (s / 6) + off;
        const v = 0.85 + Math.random() * 0.15;
        ctx.fillStyle = `rgba(${255 * v},${255 * v},${255 * v},1)`;
        ctx.fillRect(x + 2, r * h + 2, s / 6 - 4, h - 4);
        ctx.fillStyle = "rgba(0,0,0,0.18)";
        ctx.fillRect(x, r * h + h - 6, s / 6, 6);
      }
    }
  }),
  planks: canvasTex((ctx, s) => {
    ctx.fillStyle = "#c79a68";
    ctx.fillRect(0, 0, s, s);
    const rows = 6;
    for (let r = 0; r < rows; r++) {
      const y = (r / rows) * s;
      const tone = 0.85 + Math.random() * 0.2;
      ctx.fillStyle = `rgba(${170 * tone},${120 * tone},${75 * tone},1)`;
      ctx.fillRect(0, y + 2, s, s / rows - 4);
      for (let k = 0; k < 28; k++) {
        ctx.lineWidth = 1.4;
        ctx.strokeStyle = `rgba(90,55,30,${0.08 + Math.random() * 0.1})`;
        ctx.beginPath();
        const yy = y + Math.random() * (s / rows);
        ctx.moveTo(0, yy);
        ctx.bezierCurveTo(s * 0.3, yy + 2, s * 0.6, yy - 2, s, yy + 1);
        ctx.stroke();
      }
      const seam = Math.random() * s;
      ctx.fillStyle = "rgba(60,35,20,0.5)";
      ctx.fillRect(seam, y, 4, s / rows);
    }
  }),
  stone: canvasTex((ctx, s) => {
    const k = s / 256;
    ctx.fillStyle = "#938f89";
    ctx.fillRect(0, 0, s, s);
    for (let i = 0; i < 40; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(30, 70) * k, rr(24, 56) * k, rgba(rr(118, 176), rr(114, 170), rr(104, 160), rr(0.16, 0.3)));
    for (let i = 0; i < 30; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(22, 54) * k, rr(18, 44) * k, rgba(rr(66, 98), rr(62, 94), rr(58, 90), rr(0.12, 0.24)));
    // warm iron stains and cool lichen
    for (let i = 0; i < 12; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(14, 34) * k, rr(12, 28) * k, rgba(rr(150, 176), rr(120, 140), rr(86, 104), rr(0.1, 0.18)));
    for (let i = 0; i < 10; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(8, 22) * k, rr(7, 18) * k, rgba(rr(110, 140), rr(150, 176), rr(90, 112), rr(0.1, 0.18)));
    for (let i = 0; i < 14; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(18, 46) * k, rr(14, 36) * k, rgba(rr(84, 112), rr(122, 150), rr(70, 92), rr(0.07, 0.13)));
    for (let i = 0; i < 10; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(26, 56) * k, rr(20, 44) * k, rgba(rr(206, 230), rr(200, 222), rr(184, 206), rr(0.07, 0.12)));
    for (let i = 0; i < 90; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(3, 8) * k, rr(3, 7) * k, Math.random() < 0.5 ? rgba(60, 56, 52, rr(0.1, 0.2)) : rgba(210, 206, 196, rr(0.1, 0.18)));
    for (let i = 0; i < 20; i++) {
      const x = rr(0, s);
      const y = rr(0, s);
      const l = rr(30, 80) * k;
      const a = rr(0, Math.PI);
      tileStroke(ctx, s, x, y, x + Math.cos(a) * l * 0.5 + rr(-6, 6) * k, y + Math.sin(a) * l * 0.5 + rr(-6, 6) * k, x + Math.cos(a) * l, y + Math.sin(a) * l,
        rgba(46, 42, 38, rr(0.1, 0.2)), rr(0.8, 1.5) * k);
    }
  }),
  brick: canvasTex((ctx, s) => {
    ctx.fillStyle = "#d8cfc4";
    ctx.fillRect(0, 0, s, s);
    const rows = 10;
    const h = s / rows;
    for (let r = 0; r < rows; r++) {
      const off = (r % 2) * (s / 8);
      for (let c = -1; c < 5; c++) {
        const v = 0.85 + Math.random() * 0.18;
        ctx.fillStyle = `rgb(${180 * v},${90 * v},${70 * v})`;
        ctx.fillRect(c * (s / 4) + off + 4, r * h + 4, s / 4 - 8, h - 8);
      }
    }
  }),
  quilt: canvasTex((ctx, s) => {
    // Ranch quilt: cream, sage, ochre, slate — no pink
    const cols = ["#efe6d4", "#7a9470", "#d2b48a", "#cfc6b4"];
    const n = 6;
    for (let i = 0; i < n; i++)
      for (let j = 0; j < n; j++) {
        ctx.fillStyle = cols[(i + j * 2) % cols.length]!;
        ctx.fillRect((i * s) / n, (j * s) / n, s / n, s / n);
        ctx.strokeStyle = "rgba(255,255,255,0.55)";
        ctx.setLineDash([8, 8]);
        ctx.strokeRect((i * s) / n + 6, (j * s) / n + 6, s / n - 12, s / n - 12);
      }
  }),
  rug: canvasTex((ctx, s) => {
    // Southwestern kilim: cream field, rust + sage borders (obviously not pink)
    const k = s / 256;
    ctx.fillStyle = "#e8dcc4";
    ctx.fillRect(0, 0, s, s);
    const bands = [
      [8 * k, "#8b4a2f", 14 * k],
      [22 * k, "#5a6e52", 10 * k],
      [36 * k, "#c4a574", 8 * k],
      [48 * k, "#3d342c", 6 * k],
      [58 * k, "#a05a38", 8 * k],
    ] as [number, string, number][];
    for (const [inset, col, w] of bands) {
      ctx.strokeStyle = col;
      ctx.lineWidth = w;
      ctx.strokeRect(inset, inset, s - inset * 2, s - inset * 2);
    }
    // Center diamond medallion
    ctx.fillStyle = "#6e4a32";
    ctx.beginPath();
    ctx.moveTo(s / 2, s * 0.28);
    ctx.lineTo(s * 0.68, s / 2);
    ctx.lineTo(s / 2, s * 0.72);
    ctx.lineTo(s * 0.32, s / 2);
    ctx.closePath();
    ctx.fill();
    ctx.fillStyle = "#d9c4a0";
    ctx.beginPath();
    ctx.moveTo(s / 2, s * 0.38);
    ctx.lineTo(s * 0.58, s / 2);
    ctx.lineTo(s / 2, s * 0.62);
    ctx.lineTo(s * 0.42, s / 2);
    ctx.closePath();
    ctx.fill();
  }),
};

export function cloneTex(t: THREE.Texture, rx: number, ry: number): THREE.Texture {
  const c = t.clone();
  c.needsUpdate = true;
  c.repeat.set(rx, ry);
  c.wrapS = c.wrapT = THREE.RepeatWrapping;
  return c;
}

export function stdMat(
  color: number,
  opts: {
    map?: THREE.Texture;
    roughness?: number;
    metalness?: number;
    repeat?: number;
  } = {},
) {
  const m = new THREE.MeshStandardMaterial({
    color,
    map: opts.map ?? null,
    roughness: opts.roughness ?? 0.85,
    metalness: opts.metalness ?? 0.04,
    envMapIntensity: 0.4,
  });
  if (opts.map && opts.repeat) {
    opts.map.repeat.set(opts.repeat, opts.repeat);
  }
  return m;
}
