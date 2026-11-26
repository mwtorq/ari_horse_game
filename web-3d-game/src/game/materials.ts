import * as THREE from "three";

/**
 * Ranch foundation palette — ochre, sage, cream, terracotta accents.
 * No pink / purple glow. Shared by canvas textures and std/satin mats.
 */
export const RANCH = {
  sage: 0x7a9470,
  sageDeep: 0x5a6e52,
  meadow: 0x9aaa58,
  ochre: 0xc4a574,
  ochreDeep: 0xa88848,
  cream: 0xefe6d4,
  creamWarm: 0xe8dcc4,
  terracotta: 0xa05a38,
  rust: 0x8b4a2f,
  wood: 0x7f6040,
  woodLight: 0xb08458,
  dirt: 0xb99569,
  sand: 0xe0cfa2,
  bark: 0x6e5038,
  stone: 0x938f89,
  slate: 0x5a5560,
} as const;

/** Soft painterly textures via canvas — no external assets */
function canvasTex(
  draw: (ctx: CanvasRenderingContext2D, size: number) => void,
  size = 768,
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
    // Painterly ranch meadow — ochre base, sage hollows, cream sun (never flat lime)
    ctx.fillStyle = "#a89858";
    ctx.fillRect(0, 0, s, s);
    // broad ochre / gold value drifts
    for (let i = 0; i < 40; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(52, 120) * k, rr(44, 100) * k, rgba(rr(170, 220), rr(140, 190), rr(55, 100), rr(0.12, 0.22)));
    for (let i = 0; i < 32; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(44, 100) * k, rr(36, 86) * k, rgba(rr(90, 130), rr(110, 150), rr(50, 80), rr(0.1, 0.18)));
    // cream sun-warmed patches — blatant painterly washes
    for (let i = 0; i < 30; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(55, 130) * k, rr(46, 110) * k, rgba(rr(210, 245), rr(185, 220), rr(90, 140), rr(0.1, 0.2)));
    for (let i = 0; i < 22; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(40, 96) * k, rr(34, 80) * k, rgba(rr(230, 250), rr(220, 245), rr(170, 210), rr(0.07, 0.14)));
    // cool sage shaded hollows
    for (let i = 0; i < 26; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(48, 108) * k, rr(40, 90) * k, rgba(rr(55, 90), rr(95, 135), rr(70, 100), rr(0.1, 0.18)));
    // mid soft variation
    for (let i = 0; i < 120; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(12, 36) * k, rr(10, 28) * k, rgba(rr(120, 170), rr(140, 185), rr(60, 100), rr(0.07, 0.14)));
    for (let i = 0; i < 90; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(8, 24) * k, rr(6, 20) * k, rgba(rr(180, 220), rr(160, 200), rr(80, 120), rr(0.06, 0.12)));
    // clover / buttercup flecks (cream + soft gold — no pink)
    for (let i = 0; i < 100; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(2.5, 7) * k, rr(2.5, 6) * k, rgba(rr(90, 140), rr(130, 175), rr(55, 90), rr(0.12, 0.22)));
    for (let i = 0; i < 28; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(1.5, 3.5) * k, rr(1.5, 3.5) * k, Math.random() < 0.55 ? rgba(255, 250, 220, rr(0.22, 0.4)) : rgba(230, 185, 80, rr(0.2, 0.35)));
    // denser faint blade strokes — meadow grain, not noise
    for (let i = 0; i < 1600; i++) {
      const x = rr(0, s);
      const y = rr(0, s);
      const len = rr(6, 18) * k;
      const lean = rr(-3.5, 3.5) * k;
      const dark = Math.random() < 0.5;
      tileStroke(ctx, s, x, y, x + lean * 0.5, y - len * 0.55, x + lean, y - len,
        dark ? rgba(55, 80, 40, rr(0.05, 0.12)) : rgba(190, 175, 80, rr(0.05, 0.12)), rr(0.8, 1.5) * k);
    }
  }),
  dirt: canvasTex((ctx, s) => {
    const k = s / 256;
    // Warm packed earth — ochre base, cream dust, soft terracotta flecks
    ctx.fillStyle = "#b48a5c";
    ctx.fillRect(0, 0, s, s);
    for (let i = 0; i < 48; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(28, 78) * k, rr(22, 60) * k, rgba(rr(160, 210), rr(120, 165), rr(70, 110), rr(0.11, 0.2)));
    for (let i = 0; i < 48; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(22, 62) * k, rr(18, 48) * k, rgba(rr(80, 120), rr(55, 90), rr(32, 55), rr(0.1, 0.18)));
    // cream dust blooms
    for (let i = 0; i < 20; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(36, 90) * k, rr(28, 70) * k, rgba(rr(210, 240), rr(180, 210), rr(130, 165), rr(0.07, 0.14)));
    // terracotta / rust soft stains
    for (let i = 0; i < 14; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(24, 56) * k, rr(18, 44) * k, rgba(rr(140, 180), rr(70, 100), rr(40, 65), rr(0.06, 0.12)));
    // olive-sage damp patches
    for (let i = 0; i < 14; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(26, 60) * k, rr(20, 48) * k, rgba(rr(90, 120), rr(100, 130), rr(55, 80), rr(0.06, 0.11)));
    for (let i = 0; i < 90; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(4, 11) * k, rr(3, 9) * k, rgba(rr(200, 235), rr(175, 210), rr(140, 175), rr(0.09, 0.18)));
    for (let i = 0; i < 50; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(3, 8) * k, rr(2.5, 6) * k, rgba(65, 45, 30, rr(0.1, 0.2)));
    // pebble grit
    for (let i = 0; i < 55; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(1.5, 4.5) * k, rr(1.5, 4) * k, rgba(rr(140, 185), rr(125, 165), rr(100, 140), rr(0.18, 0.32)));
    for (let i = 0; i < 120; i++) {
      const x = rr(0, s);
      const y = rr(0, s);
      const a = rr(0, Math.PI * 2);
      const l = rr(5, 20) * k;
      tileStroke(ctx, s, x, y, x + Math.cos(a) * l * 0.5 + 2, y + Math.sin(a) * l * 0.5 - 2, x + Math.cos(a) * l, y + Math.sin(a) * l,
        rgba(75, 50, 32, rr(0.05, 0.11)), rr(0.7, 1.3) * k);
    }
  }),
  sand: canvasTex((ctx, s) => {
    const k = s / 256;
    ctx.fillStyle = "#e2d0a4";
    ctx.fillRect(0, 0, s, s);
    for (let i = 0; i < 40; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(32, 84) * k, rr(26, 64) * k, rgba(rr(235, 252), rr(218, 240), rr(170, 205), rr(0.11, 0.2)));
    for (let i = 0; i < 32; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(26, 66) * k, rr(20, 50) * k, rgba(rr(170, 200), rr(140, 170), rr(95, 125), rr(0.08, 0.15)));
    // cream highlights
    for (let i = 0; i < 16; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(40, 90) * k, rr(30, 70) * k, rgba(rr(245, 255), rr(235, 250), rr(200, 230), rr(0.06, 0.12)));
    // soft wind ripples
    for (let i = 0; i < 36; i++) {
      const y = rr(0, s);
      const x = rr(0, s);
      const l = rr(50, 130) * k;
      tileStroke(ctx, s, x, y, x + l * 0.5, y + rr(-6, 6) * k, x + l, y + rr(-3, 3) * k,
        Math.random() < 0.5 ? rgba(255, 246, 214, rr(0.09, 0.16)) : rgba(155, 125, 82, rr(0.05, 0.1)), rr(1.3, 2.5) * k);
    }
    for (let i = 0; i < 100; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(2, 5.5) * k, rr(1.8, 4.5) * k, rgba(rr(145, 185), rr(115, 145), rr(80, 105), rr(0.09, 0.16)));
  }),
  wood: canvasTex((ctx, s) => {
    const k = s / 256;
    // Weathered barn timber — warm brown with cream sapwood + soft terracotta stain
    ctx.fillStyle = "#7a5a3c";
    ctx.fillRect(0, 0, s, s);
    for (let i = 0; i < 24; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(14, 32) * k, rr(60, 150) * k, rgba(rr(100, 160), rr(72, 115), rr(42, 75), rr(0.12, 0.22)));
    for (let i = 0; i < 20; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(10, 26) * k, rr(60, 130) * k, rgba(rr(38, 62), rr(24, 42), rr(12, 26), rr(0.1, 0.18)));
    // cream / ochre sapwood streaks
    for (let i = 0; i < 16; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(18, 42) * k, rr(80, 180) * k, rgba(rr(160, 210), rr(125, 165), rr(80, 115), rr(0.07, 0.14)));
    for (let i = 0; i < 12; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(16, 36) * k, rr(70, 150) * k, rgba(rr(200, 230), rr(180, 210), rr(140, 175), rr(0.05, 0.1)));
    // soft terracotta weathering
    for (let i = 0; i < 10; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(20, 48) * k, rr(50, 120) * k, rgba(rr(150, 185), rr(80, 110), rr(50, 75), rr(0.05, 0.1)));
    // cool sage-gray weathered faces
    for (let i = 0; i < 12; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(16, 38) * k, rr(70, 150) * k, rgba(rr(105, 135), rr(110, 135), rr(90, 115), rr(0.05, 0.1)));
    // denser vertical grain
    for (let i = 0; i < 320; i++) {
      const x = rr(0, s);
      const w = rr(-5, 5) * k;
      tileStroke(ctx, s, x, 0, x + w, s * 0.5, x, s,
        Math.random() < 0.62 ? rgba(48, 30, 16, rr(0.07, 0.18)) : rgba(195, 155, 110, rr(0.05, 0.11)), rr(0.6, 1.6) * k);
    }
    // fine secondary grain
    for (let i = 0; i < 180; i++) {
      const x = rr(0, s);
      const w = rr(-2, 2) * k;
      tileStroke(ctx, s, x, 0, x + w, s * 0.5, x + w * 0.3, s,
        rgba(90, 60, 35, rr(0.04, 0.09)), rr(0.4, 0.9) * k);
    }
    // knots with soft growth rings
    for (let i = 0; i < 6; i++) {
      const x = rr(0, s);
      const y = rr(0, s);
      tileBlob(ctx, s, x, y, 10 * k, 18 * k, "rgba(44,28,14,0.4)");
      tileBlob(ctx, s, x, y, 18 * k, 34 * k, "rgba(60,40,20,0.18)");
      tileBlob(ctx, s, x, y, 26 * k, 48 * k, "rgba(120,90,55,0.08)");
    }
  }),
  bark: canvasTex((ctx, s) => {
    const k = s / 256;
    ctx.fillStyle = "#6a4c36";
    ctx.fillRect(0, 0, s, s);
    for (let i = 0; i < 30; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(12, 28) * k, rr(50, 125) * k, rgba(rr(110, 160), rr(86, 120), rr(60, 86), rr(0.13, 0.24)));
    for (let i = 0; i < 28; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(10, 24) * k, rr(50, 115) * k, rgba(rr(32, 50), rr(22, 36), rr(14, 26), rr(0.13, 0.22)));
    for (let i = 0; i < 10; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(14, 30) * k, rr(40, 90) * k, rgba(rr(100, 130), rr(110, 135), rr(80, 105), rr(0.06, 0.12)));
    for (let i = 0; i < 150; i++) {
      const x = rr(0, s);
      const y = rr(0, s);
      const l = rr(28, 95) * k;
      tileStroke(ctx, s, x, y, x + rr(-5, 5) * k, y + l * 0.5, x + rr(-3, 3) * k, y + l, rgba(28, 18, 10, rr(0.14, 0.3)), rr(1.1, 2.5) * k);
    }
    for (let i = 0; i < 70; i++) {
      const x = rr(0, s);
      const y = rr(0, s);
      const l = rr(18, 58) * k;
      tileStroke(ctx, s, x + 2 * k, y, x + 2 * k, y + l * 0.5, x + 2 * k, y + l, rgba(176, 146, 108, rr(0.07, 0.14)), rr(0.7, 1.5) * k);
    }
  }),
  leaf: canvasTex((ctx, s) => {
    const k = s / 256;
    // near-white so instance color drives hue; cream + sage clumps for canopy depth
    ctx.fillStyle = "#eef2e8";
    ctx.fillRect(0, 0, s, s);
    for (let i = 0; i < 40; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(18, 48) * k, rr(14, 38) * k, rgba(rr(110, 150), rr(140, 180), rr(100, 135), rr(0.12, 0.24)));
    for (let i = 0; i < 30; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(14, 40) * k, rr(12, 32) * k, rgba(255, rr(248, 255), rr(220, 240), rr(0.16, 0.28)));
    for (let i = 0; i < 12; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(20, 50) * k, rr(16, 40) * k, rgba(rr(180, 210), rr(160, 190), rr(70, 110), rr(0.06, 0.12)));
    for (let i = 0; i < 180; i++) {
      const x = rr(0, s);
      const y = rr(0, s);
      const dark = Math.random() < 0.55;
      tileBlob(ctx, s, x, y, rr(4, 9) * k, rr(3, 7) * k, dark ? rgba(65, 100, 60, rr(0.12, 0.24)) : rgba(255, 255, 238, rr(0.12, 0.22)));
    }
  }),
  coatDapple: canvasTex((ctx, s) => {
    ctx.fillStyle = "#d8d2c8";
    ctx.fillRect(0, 0, s, s);
    for (let i = 0; i < 100; i++) {
      const x = Math.random() * s;
      const y = Math.random() * s;
      const r = 5 + Math.random() * 16;
      const g = ctx.createRadialGradient(x, y, 0, x, y, r);
      g.addColorStop(0, "rgba(110,105,98,0.38)");
      g.addColorStop(1, "rgba(110,105,98,0)");
      ctx.fillStyle = g;
      ctx.beginPath();
      ctx.arc(x, y, r, 0, Math.PI * 2);
      ctx.fill();
    }
  }, 256),
  siding: canvasTex((ctx, s) => {
    ctx.fillStyle = "#f4efe6";
    ctx.fillRect(0, 0, s, s);
    const rows = 8;
    for (let r = 0; r < rows; r++) {
      const y = (r / rows) * s;
      const g = ctx.createLinearGradient(0, y, 0, y + s / rows);
      g.addColorStop(0, "rgba(180,160,120,0.04)");
      g.addColorStop(0.75, "rgba(0,0,0,0.05)");
      g.addColorStop(1, "rgba(60,45,30,0.18)");
      ctx.fillStyle = g;
      ctx.fillRect(0, y, s, s / rows);
      // soft board wear
      softBlob(ctx, rr(0, s), y + s / rows * 0.4, rr(40, 90), rr(8, 18), "rgba(200,180,140,0.06)");
    }
  }),
  shingles: canvasTex((ctx, s) => {
    ctx.fillStyle = "#ebe4d8";
    ctx.fillRect(0, 0, s, s);
    const rows = 8;
    const h = s / rows;
    for (let r = 0; r < rows; r++) {
      const off = (r % 2) * (s / 12);
      for (let c = -1; c < 7; c++) {
        const x = c * (s / 6) + off;
        const v = 0.82 + Math.random() * 0.18;
        // warm slate / cream variation (no purple)
        ctx.fillStyle = `rgba(${210 * v},${200 * v},${185 * v},1)`;
        ctx.fillRect(x + 2, r * h + 2, s / 6 - 4, h - 4);
        ctx.fillStyle = "rgba(50,42,34,0.16)";
        ctx.fillRect(x, r * h + h - 6, s / 6, 6);
      }
    }
  }),
  planks: canvasTex((ctx, s) => {
    const k = s / 256;
    ctx.fillStyle = "#c49a68";
    ctx.fillRect(0, 0, s, s);
    const rows = 6;
    for (let r = 0; r < rows; r++) {
      const y = (r / rows) * s;
      const tone = 0.82 + Math.random() * 0.22;
      ctx.fillStyle = `rgba(${175 * tone},${125 * tone},${78 * tone},1)`;
      ctx.fillRect(0, y + 2, s, s / rows - 4);
      // cream / ochre board variation
      softBlob(ctx, rr(0, s), y + s / rows * 0.5, rr(60, 140) * k, rr(10, 22) * k, rgba(rr(210, 240), rr(180, 210), rr(120, 160), rr(0.06, 0.12)));
      for (let g = 0; g < 40; g++) {
        ctx.lineWidth = 1.2;
        ctx.strokeStyle = `rgba(90,55,30,${0.06 + Math.random() * 0.1})`;
        ctx.beginPath();
        const yy = y + Math.random() * (s / rows);
        ctx.moveTo(0, yy);
        ctx.bezierCurveTo(s * 0.3, yy + 2, s * 0.6, yy - 2, s, yy + 1);
        ctx.stroke();
      }
      const seam = Math.random() * s;
      ctx.fillStyle = "rgba(60,35,20,0.45)";
      ctx.fillRect(seam, y, 3, s / rows);
    }
  }),
  stone: canvasTex((ctx, s) => {
    const k = s / 256;
    ctx.fillStyle = "#918d86";
    ctx.fillRect(0, 0, s, s);
    for (let i = 0; i < 48; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(30, 74) * k, rr(24, 58) * k, rgba(rr(118, 176), rr(114, 170), rr(104, 160), rr(0.14, 0.28)));
    for (let i = 0; i < 36; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(22, 56) * k, rr(18, 46) * k, rgba(rr(66, 98), rr(62, 94), rr(58, 90), rr(0.11, 0.22)));
    // warm iron / terracotta stains
    for (let i = 0; i < 16; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(14, 36) * k, rr(12, 30) * k, rgba(rr(150, 180), rr(110, 140), rr(80, 105), rr(0.09, 0.16)));
    // sage lichen
    for (let i = 0; i < 14; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(8, 24) * k, rr(7, 20) * k, rgba(rr(100, 135), rr(140, 170), rr(85, 110), rr(0.09, 0.16)));
    for (let i = 0; i < 16; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(18, 48) * k, rr(14, 38) * k, rgba(rr(84, 112), rr(122, 150), rr(70, 92), rr(0.06, 0.12)));
    // cream mineral bloom
    for (let i = 0; i < 12; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(26, 58) * k, rr(20, 46) * k, rgba(rr(210, 235), rr(205, 228), rr(190, 215), rr(0.06, 0.11)));
    for (let i = 0; i < 110; i++)
      tileBlob(ctx, s, rr(0, s), rr(0, s), rr(2.5, 7) * k, rr(2.5, 6) * k, Math.random() < 0.5 ? rgba(55, 52, 48, rr(0.09, 0.18)) : rgba(215, 210, 200, rr(0.09, 0.16)));
    for (let i = 0; i < 28; i++) {
      const x = rr(0, s);
      const y = rr(0, s);
      const l = rr(28, 85) * k;
      const a = rr(0, Math.PI);
      tileStroke(ctx, s, x, y, x + Math.cos(a) * l * 0.5 + rr(-6, 6) * k, y + Math.sin(a) * l * 0.5 + rr(-6, 6) * k, x + Math.cos(a) * l, y + Math.sin(a) * l,
        rgba(46, 42, 38, rr(0.08, 0.18)), rr(0.7, 1.4) * k);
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
        // terracotta ranch brick (warm, not pink)
        ctx.fillStyle = `rgb(${175 * v},${95 * v},${68 * v})`;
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

/** Default roughness band for ranch surfaces (less plastic than flat Minecraft mats) */
export const ROUGH = {
  satin: 0.48,
  fabric: 0.78,
  wood: 0.82,
  ground: 0.92,
  metal: 0.28,
} as const;

export function stdMat(
  color: number,
  opts: {
    map?: THREE.Texture;
    roughness?: number;
    metalness?: number;
    repeat?: number;
    envMapIntensity?: number;
  } = {},
) {
  const m = new THREE.MeshStandardMaterial({
    color,
    map: opts.map ?? null,
    roughness: opts.roughness ?? ROUGH.wood,
    metalness: opts.metalness ?? 0.03,
    envMapIntensity: opts.envMapIntensity ?? 0.32,
  });
  if (opts.map && opts.repeat) {
    opts.map.repeat.set(opts.repeat, opts.repeat);
  }
  return m;
}

/**
 * Soft satin surface — fashion-doll sheen without mirror plastic.
 * Prefer for coats, leather accents, and polished wood trim.
 */
export function satinMat(
  color: number,
  opts: {
    map?: THREE.Texture;
    roughness?: number;
    metalness?: number;
    envMapIntensity?: number;
  } = {},
) {
  return new THREE.MeshStandardMaterial({
    color,
    map: opts.map ?? null,
    roughness: opts.roughness ?? ROUGH.satin,
    metalness: opts.metalness ?? 0.02,
    envMapIntensity: opts.envMapIntensity ?? 0.38,
  });
}
