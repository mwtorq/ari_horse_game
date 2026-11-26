import * as THREE from "three";

/** Soft painterly textures via canvas — no external assets */
function canvasTex(
  draw: (ctx: CanvasRenderingContext2D, size: number) => void,
  size = 256,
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

export const Textures = {
  grass: canvasTex((ctx, s) => {
    // Broad painterly meadow wash — blended greens, no noisy pixel blades
    const base = ctx.createLinearGradient(0, 0, s, s);
    base.addColorStop(0, "#5cb86a");
    base.addColorStop(0.35, "#6ec87a");
    base.addColorStop(0.65, "#52a85c");
    base.addColorStop(1, "#4a9852");
    ctx.fillStyle = base;
    ctx.fillRect(0, 0, s, s);
    for (let i = 0; i < 48; i++) {
      softBlob(
        ctx,
        Math.random() * s,
        Math.random() * s,
        18 + Math.random() * 36,
        14 + Math.random() * 28,
        `rgba(${70 + Math.random() * 50},${150 + Math.random() * 60},${70 + Math.random() * 40},${0.12 + Math.random() * 0.18})`,
      );
    }
    for (let i = 0; i < 28; i++) {
      softBlob(
        ctx,
        Math.random() * s,
        Math.random() * s,
        10 + Math.random() * 20,
        8 + Math.random() * 16,
        `rgba(${40 + Math.random() * 40},${110 + Math.random() * 50},${40 + Math.random() * 30},${0.1 + Math.random() * 0.12})`,
      );
    }
  }),
  dirt: canvasTex((ctx, s) => {
    const base = ctx.createLinearGradient(0, 0, s, s * 0.7);
    base.addColorStop(0, "#c4a070");
    base.addColorStop(0.5, "#b89268");
    base.addColorStop(1, "#a8805a");
    ctx.fillStyle = base;
    ctx.fillRect(0, 0, s, s);
    for (let i = 0; i < 36; i++) {
      softBlob(
        ctx,
        Math.random() * s,
        Math.random() * s,
        12 + Math.random() * 28,
        10 + Math.random() * 22,
        `rgba(${130 + Math.random() * 50},${90 + Math.random() * 40},${50 + Math.random() * 30},${0.12 + Math.random() * 0.16})`,
      );
    }
    for (let i = 0; i < 18; i++) {
      softBlob(
        ctx,
        Math.random() * s,
        Math.random() * s,
        8 + Math.random() * 14,
        6 + Math.random() * 12,
        `rgba(${90 + Math.random() * 40},${60 + Math.random() * 30},${35},${0.1})`,
      );
    }
  }),
  sand: canvasTex((ctx, s) => {
    const base = ctx.createLinearGradient(0, 0, s * 0.8, s);
    base.addColorStop(0, "#e8d8b0");
    base.addColorStop(0.45, "#decc9e");
    base.addColorStop(1, "#d2bc8a");
    ctx.fillStyle = base;
    ctx.fillRect(0, 0, s, s);
    for (let i = 0; i < 30; i++) {
      softBlob(
        ctx,
        Math.random() * s,
        Math.random() * s,
        16 + Math.random() * 32,
        12 + Math.random() * 24,
        `rgba(${220 + Math.random() * 25},${200 + Math.random() * 30},${150 + Math.random() * 30},${0.1 + Math.random() * 0.14})`,
      );
    }
    for (let i = 0; i < 16; i++) {
      softBlob(
        ctx,
        Math.random() * s,
        Math.random() * s,
        8 + Math.random() * 16,
        6 + Math.random() * 12,
        `rgba(${180},${150},${100},${0.08 + Math.random() * 0.1})`,
      );
    }
  }),
  wood: canvasTex((ctx, s) => {
    const base = ctx.createLinearGradient(0, 0, s, 0);
    base.addColorStop(0, "#8f6e48");
    base.addColorStop(0.5, "#7a5a3a");
    base.addColorStop(1, "#8a6842");
    ctx.fillStyle = base;
    ctx.fillRect(0, 0, s, s);
    for (let x = 0; x < s; x += 22) {
      softBlob(ctx, x + 8, s * 0.35, 10, s * 0.45, `rgba(60,40,20,${0.08 + Math.random() * 0.1})`);
      ctx.strokeStyle = `rgba(60,40,20,${0.12 + Math.random() * 0.12})`;
      ctx.lineWidth = 1.5;
      ctx.beginPath();
      ctx.moveTo(x, 0);
      ctx.bezierCurveTo(x + 4, s * 0.33, x - 3, s * 0.66, x + (Math.random() - 0.5) * 6, s);
      ctx.stroke();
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
        ctx.fillRect(x + 1, r * h + 1, s / 6 - 2, h - 2);
        ctx.fillStyle = "rgba(0,0,0,0.18)";
        ctx.fillRect(x, r * h + h - 3, s / 6, 3);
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
      ctx.fillRect(0, y + 1, s, s / rows - 2);
      for (let k = 0; k < 14; k++) {
        ctx.strokeStyle = `rgba(90,55,30,${0.08 + Math.random() * 0.1})`;
        ctx.beginPath();
        const yy = y + Math.random() * (s / rows);
        ctx.moveTo(0, yy);
        ctx.bezierCurveTo(s * 0.3, yy + 2, s * 0.6, yy - 2, s, yy + 1);
        ctx.stroke();
      }
      const seam = Math.random() * s;
      ctx.fillStyle = "rgba(60,35,20,0.5)";
      ctx.fillRect(seam, y, 2, s / rows);
    }
  }),
  stone: canvasTex((ctx, s) => {
    ctx.fillStyle = "#94908a";
    ctx.fillRect(0, 0, s, s);
    for (let i = 0; i < 36; i++) {
      softBlob(
        ctx,
        Math.random() * s,
        Math.random() * s,
        16 + Math.random() * 28,
        12 + Math.random() * 22,
        `rgba(${110 + Math.random() * 50},${108 + Math.random() * 45},${100 + Math.random() * 40},${0.18 + Math.random() * 0.2})`,
      );
    }
    for (let i = 0; i < 18; i++) {
      const x = Math.random() * s;
      const y = Math.random() * s;
      const r = 12 + Math.random() * 18;
      ctx.strokeStyle = "rgba(50,45,40,0.22)";
      ctx.lineWidth = 1.5;
      ctx.beginPath();
      ctx.ellipse(x, y, r, r * 0.7, Math.random() * 3, 0, Math.PI * 2);
      ctx.stroke();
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
        ctx.fillRect(c * (s / 4) + off + 2, r * h + 2, s / 4 - 4, h - 4);
      }
    }
  }),
  quilt: canvasTex((ctx, s) => {
    const cols = ["#f7b6c8", "#fbe3ea", "#b8e0e6", "#fff4d6"];
    const n = 6;
    for (let i = 0; i < n; i++)
      for (let j = 0; j < n; j++) {
        ctx.fillStyle = cols[(i + j * 2) % cols.length]!;
        ctx.fillRect((i * s) / n, (j * s) / n, s / n, s / n);
        ctx.strokeStyle = "rgba(255,255,255,0.8)";
        ctx.setLineDash([4, 4]);
        ctx.strokeRect((i * s) / n + 3, (j * s) / n + 3, s / n - 6, s / n - 6);
      }
  }),
  rug: canvasTex((ctx, s) => {
    ctx.fillStyle = "#c85a78";
    ctx.fillRect(0, 0, s, s);
    for (let r = 10; r < s / 2; r += 18) {
      ctx.strokeStyle = r % 36 === 10 ? "#f6d8a8" : "#8a3050";
      ctx.lineWidth = 6;
      ctx.strokeRect(r, r, s - r * 2, s - r * 2);
    }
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
