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
    g.addColorStop(0, "#58d05a");
    g.addColorStop(0.45, "#8aea5e");
    g.addColorStop(1, "#3cb848");
    ctx.fillStyle = g;
    ctx.fillRect(0, 0, s, s);
    for (let i = 0; i < 900; i++) {
      ctx.fillStyle = `rgba(${60 + Math.random() * 100},${180 + Math.random() * 60},${50 + Math.random() * 40},${0.12 + Math.random() * 0.22})`;
      ctx.fillRect(Math.random() * s, Math.random() * s, 2, 3 + Math.random() * 5);
    }
    // Tiny wildflower flecks
    for (let i = 0; i < 80; i++) {
      const colors = ["#ff7ab8", "#ffe060", "#d0a0ff", "#fff8ff"];
      ctx.fillStyle = colors[i % colors.length]!;
      ctx.beginPath();
      ctx.arc(Math.random() * s, Math.random() * s, 1.2 + Math.random(), 0, Math.PI * 2);
      ctx.fill();
    }
  }),
  dirt: canvasTex((ctx, s) => {
    ctx.fillStyle = "#d4a86e";
    ctx.fillRect(0, 0, s, s);
    for (let i = 0; i < 700; i++) {
      ctx.fillStyle = `rgba(${160 + Math.random() * 60},${110 + Math.random() * 40},${50},${0.18})`;
      ctx.beginPath();
      ctx.arc(Math.random() * s, Math.random() * s, 1 + Math.random() * 3, 0, Math.PI * 2);
      ctx.fill();
    }
  }),
  sand: canvasTex((ctx, s) => {
    ctx.fillStyle = "#e8d4a0";
    ctx.fillRect(0, 0, s, s);
    for (let i = 0; i < 500; i++) {
      ctx.fillStyle = `rgba(220,190,130,${0.15 + Math.random() * 0.2})`;
      ctx.fillRect(Math.random() * s, Math.random() * s, 2, 2);
    }
  }),
  wood: canvasTex((ctx, s) => {
    ctx.fillStyle = "#c49868";
    ctx.fillRect(0, 0, s, s);
    for (let x = 0; x < s; x += 18) {
      ctx.strokeStyle = `rgba(100,60,30,${0.2 + Math.random() * 0.2})`;
      ctx.beginPath();
      ctx.moveTo(x, 0);
      ctx.lineTo(x + (Math.random() - 0.5) * 8, s);
      ctx.stroke();
    }
  }),
  coatDapple: canvasTex((ctx, s) => {
    ctx.fillStyle = "#f0e8e0";
    ctx.fillRect(0, 0, s, s);
    for (let i = 0; i < 70; i++) {
      const x = Math.random() * s;
      const y = Math.random() * s;
      const r = 6 + Math.random() * 14;
      const g = ctx.createRadialGradient(x, y, 0, x, y, r);
      g.addColorStop(0, "rgba(150,140,135,0.4)");
      g.addColorStop(1, "rgba(150,140,135,0)");
      ctx.fillStyle = g;
      ctx.beginPath();
      ctx.arc(x, y, r, 0, Math.PI * 2);
      ctx.fill();
    }
  }, 128),
};

/** Toy-bright standard material — slightly glossy like early-2000s adventure games */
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
    roughness: opts.roughness ?? 0.72,
    metalness: opts.metalness ?? 0.06,
    envMapIntensity: 0.55,
  });
  if (opts.map && opts.repeat) {
    opts.map.repeat.set(opts.repeat, opts.repeat);
  }
  return m;
}
