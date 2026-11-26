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
    for (let i = 0; i < 1200; i++) {
      ctx.fillStyle = `rgba(${40 + Math.random() * 80},${120 + Math.random() * 80},${40 + Math.random() * 40},${0.15 + Math.random() * 0.25})`;
      ctx.fillRect(Math.random() * s, Math.random() * s, 2, 4 + Math.random() * 6);
    }
  }),
  dirt: canvasTex((ctx, s) => {
    ctx.fillStyle = "#b0895b";
    ctx.fillRect(0, 0, s, s);
    for (let i = 0; i < 800; i++) {
      ctx.fillStyle = `rgba(${90 + Math.random() * 70},${60 + Math.random() * 40},${30},${0.2})`;
      ctx.beginPath();
      ctx.arc(Math.random() * s, Math.random() * s, 1 + Math.random() * 3, 0, Math.PI * 2);
      ctx.fill();
    }
  }),
  sand: canvasTex((ctx, s) => {
    ctx.fillStyle = "#d2bc8e";
    ctx.fillRect(0, 0, s, s);
    for (let i = 0; i < 600; i++) {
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
    for (let i = 0; i < 90; i++) {
      const x = Math.random() * s;
      const y = Math.random() * s;
      const r = 6 + Math.random() * 14;
      const g = ctx.createRadialGradient(x, y, 0, x, y, r);
      g.addColorStop(0, "rgba(120,115,110,0.45)");
      g.addColorStop(1, "rgba(120,115,110,0)");
      ctx.fillStyle = g;
      ctx.beginPath();
      ctx.arc(x, y, r, 0, Math.PI * 2);
      ctx.fill();
    }
  }, 128),
};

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
    map: opts.map,
    roughness: opts.roughness ?? 0.85,
    metalness: opts.metalness ?? 0.04,
    envMapIntensity: 0.4,
  });
  if (opts.map && opts.repeat) {
    opts.map.repeat.set(opts.repeat, opts.repeat);
  }
  return m;
}
