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
  tex.anisotropy = 4;
  return tex;
}

export const Textures = {
  grass: canvasTex((ctx, s) => {
    const g = ctx.createLinearGradient(0, 0, s, s);
    g.addColorStop(0, "#3d9a48");
    g.addColorStop(0.5, "#58b04f");
    g.addColorStop(1, "#2f7a3a");
    ctx.fillStyle = g;
    ctx.fillRect(0, 0, s, s);
    for (let i = 0; i < 1000; i++) {
      ctx.fillStyle = `rgba(${40 + Math.random() * 80},${120 + Math.random() * 80},${40 + Math.random() * 40},${0.15 + Math.random() * 0.25})`;
      ctx.fillRect(Math.random() * s, Math.random() * s, 2, 4 + Math.random() * 6);
    }
  }),
  dirt: canvasTex((ctx, s) => {
    ctx.fillStyle = "#b0895b";
    ctx.fillRect(0, 0, s, s);
    for (let i = 0; i < 700; i++) {
      ctx.fillStyle = `rgba(${90 + Math.random() * 70},${60 + Math.random() * 40},${30},${0.2})`;
      ctx.beginPath();
      ctx.arc(Math.random() * s, Math.random() * s, 1 + Math.random() * 3, 0, Math.PI * 2);
      ctx.fill();
    }
  }),
  sand: canvasTex((ctx, s) => {
    ctx.fillStyle = "#d2bc8e";
    ctx.fillRect(0, 0, s, s);
    for (let i = 0; i < 500; i++) {
      ctx.fillStyle = `rgba(180,150,100,${0.15 + Math.random() * 0.2})`;
      ctx.fillRect(Math.random() * s, Math.random() * s, 2, 2);
    }
  }),
  wood: canvasTex((ctx, s) => {
    ctx.fillStyle = "#8b6a45";
    ctx.fillRect(0, 0, s, s);
    for (let x = 0; x < s; x += 18) {
      ctx.strokeStyle = `rgba(60,40,20,${0.25 + Math.random() * 0.2})`;
      ctx.beginPath();
      ctx.moveTo(x, 0);
      ctx.lineTo(x + (Math.random() - 0.5) * 8, s);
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
    ctx.fillStyle = "#8f8a84";
    ctx.fillRect(0, 0, s, s);
    for (let i = 0; i < 40; i++) {
      const x = Math.random() * s;
      const y = Math.random() * s;
      const r = 14 + Math.random() * 22;
      const v = 120 + Math.random() * 60;
      ctx.fillStyle = `rgb(${v},${v - 4},${v - 10})`;
      ctx.beginPath();
      ctx.ellipse(x, y, r, r * 0.7, Math.random() * 3, 0, Math.PI * 2);
      ctx.fill();
      ctx.strokeStyle = "rgba(50,45,40,0.55)";
      ctx.lineWidth = 2;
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
