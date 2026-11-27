import * as THREE from "three";
import {
  canvasTex,
  coatMaterial,
  hex,
  joint,
  limb,
  loft,
  mergeGeos,
  mesh,
  plait,
  ribbon,
  smoothProfile,
  smoothRings,
  tint,
  v,
  vinyl,
  type Ring,
} from "./dollKit.ts";
import { breedShape, coatDef, tackDef, type CoatDef, type TackDef } from "./systems/appearance.ts";
import type { ManeStyle, TailStyle } from "./systems/types.ts";

/**
 * Slender Morgan: lofted body with blended muscle masses, ribbon-lock mane and tail,
 * soft satin coat, natural equine eyes. Faces +X, root at ground contact (hooves at y = 0 when standing square).
 */

export type Lead = "left" | "right";
export type HorseGait = "halt" | "walk" | "trot" | "canter" | "gallop";
export type DressageMove = "none" | "collected" | "passage" | "piaffe" | "pirouette";

export type HorseDrive = {
  gait: HorseGait;
  lead: Lead;
  /** actual ground speed (scales cadence a little) */
  speed: number;
  /** -1..1 turning (neck bend + body lean) */
  turn: number;
  /** 0..1 progress through a jump, or <0 when not jumping */
  jumpT: number;
  swim: boolean;
  graze: boolean;
  move: DressageMove;
};

type Leg = {
  upper: THREE.Group;
  mid: THREE.Group;
  fet: THREE.Group;
  front: boolean;
  left: boolean;
  rest: number;
  midRest: number;
  len: number;
  inStance: boolean;
};

const gauss = (x: number, m: number, s: number) => Math.exp(-(((x - m) / s) ** 2));
const sstep = (a: number, b: number, x: number) => {
  const t = Math.min(1, Math.max(0, (x - a) / (b - a)));
  return t * t * (3 - 2 * t);
};

/** Deterministic rng so mane/tail locks rebuild identically */
function rngSeed(seed: number) {
  let a = seed >>> 0;
  return () => {
    a = (a + 0x6d2b79f5) >>> 0;
    let t = a;
    t = Math.imul(t ^ (t >>> 15), t | 1);
    t ^= t + Math.imul(t ^ (t >>> 7), t | 61);
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
}

/**
 * Dense organic body control stations: x, center y, half-width, half-height.
 * Barbie-SHAPE ranch silhouette — continuous curves with chest flare, barrel
 * roundness, loin tuck, and haunch mass (not a uniform tube).
 */
const BODY_CTRL: [number, number, number, number][] = [
  [0.975, 1.1, 0.008, 0.016],
  [0.96, 1.104, 0.018, 0.034],
  [0.94, 1.112, 0.034, 0.058],
  [0.915, 1.122, 0.055, 0.088],
  [0.88, 1.134, 0.082, 0.132],
  [0.84, 1.145, 0.112, 0.185],
  [0.79, 1.156, 0.142, 0.248],
  [0.73, 1.168, 0.168, 0.298],
  [0.66, 1.178, 0.186, 0.328],
  [0.58, 1.186, 0.198, 0.342],
  [0.48, 1.19, 0.205, 0.346],
  [0.38, 1.191, 0.208, 0.344],
  [0.26, 1.19, 0.21, 0.338],
  [0.14, 1.186, 0.212, 0.328],
  [0.02, 1.183, 0.21, 0.312],
  [-0.1, 1.184, 0.206, 0.296],
  [-0.22, 1.19, 0.2, 0.286],
  [-0.34, 1.198, 0.196, 0.288],
  [-0.46, 1.205, 0.198, 0.298],
  [-0.56, 1.208, 0.2, 0.306],
  [-0.64, 1.2, 0.188, 0.285],
  [-0.72, 1.178, 0.162, 0.248],
  [-0.78, 1.155, 0.128, 0.198],
  [-0.83, 1.138, 0.092, 0.145],
  [-0.87, 1.122, 0.052, 0.088],
  [-0.89, 1.112, 0.026, 0.048],
  [-0.905, 1.106, 0.012, 0.024],
];

function hermite(tab: number[][], col: number, x: number) {
  let i = 0;
  while (i < tab.length - 2 && x < tab[i + 1]![0]!) i++;
  const a = tab[i]!;
  const b = tab[i + 1]!;
  const pa = tab[Math.max(0, i - 1)]!;
  const pb = tab[Math.min(tab.length - 1, i + 2)]!;
  const h = a[0]! - b[0]!;
  const t = (a[0]! - x) / h;
  const ma = ((b[col]! - pa[col]!) / (pa[0]! - b[0]!)) * h;
  const mb = ((pb[col]! - a[col]!) / (a[0]! - pb[0]!)) * h;
  const t2 = t * t;
  const t3 = t2 * t;
  return (2 * t3 - 3 * t2 + 1) * a[col]! + (t3 - 2 * t2 + t) * ma + (-2 * t3 + 3 * t2) * b[col]! + (t3 - t2) * mb;
}

/** Dense body stations: Hermite through organic controls + withers/croup lift, loin dip, girth belly sag, flank tuck */
const BODY_N = 72;
const BODY: [number, number, number, number, number][] = (() => {
  const out: [number, number, number, number, number][] = [];
  const x0 = BODY_CTRL[0]![0];
  const x1 = BODY_CTRL[BODY_CTRL.length - 1]![0];
  for (let j = 0; j < BODY_N; j++) {
    const x = x0 + ((x1 - x0) * j) / (BODY_N - 1);
    const end = Math.min(1, Math.min(x0 - x, x - x1) / 0.05);
    let cy = hermite(BODY_CTRL, 1, x);
    let rx = hermite(BODY_CTRL, 2, x);
    let ry = hermite(BODY_CTRL, 3, x);
    // Withers peak, soft loin dip, rounded croup — reads at paddock distance
    const lift = 0.022 * gauss(x, 0.52, 0.11) + 0.014 * gauss(x, -0.56, 0.12) - 0.016 * gauss(x, -0.18, 0.14);
    cy += lift * 0.55 * end;
    ry += lift * 0.55 * end;
    // Chest / barrel lateral swell so the silhouette isn't a pipe
    rx += (0.018 * gauss(x, 0.55, 0.14) + 0.012 * gauss(x, 0.15, 0.22) + 0.022 * gauss(x, -0.52, 0.14)) * end;
    rx = Math.max(0.006, rx);
    ry = Math.max(0.012, ry);
    const sag = Math.max(0, (0.068 * gauss(x, 0.18, 0.22) + 0.022 * gauss(x, -0.1, 0.3) - 0.018 * gauss(x, -0.55, 0.1)) * end);
    out.push([x, cy, rx, ry, sag]);
  }
  return out;
})();

function bodyAt(x: number) {
  for (let i = 0; i < BODY.length - 1; i++) {
    const a = BODY[i]!;
    const b = BODY[i + 1]!;
    if (x <= a[0] && x >= b[0]) {
      const t = (a[0] - x) / (a[0] - b[0]);
      return { cy: a[1] + (b[1] - a[1]) * t, rx: a[2] + (b[2] - a[2]) * t, ry: a[3] + (b[3] - a[3]) * t, sag: a[4] + (b[4] - a[4]) * t };
    }
  }
  const e = x > 0 ? BODY[0]! : BODY[BODY.length - 1]!;
  return { cy: e[1], rx: e[2], ry: e[3], sag: e[4] };
}

/** Point on the body surface: a = 0 at the spine top, ±π/2 at the sides (+ = right/+Z) */
function bodyPoint(x: number, a: number, off: number, out = new THREE.Vector3()) {
  const b = bodyAt(x);
  const up = Math.cos(a);
  const side = Math.sin(a);
  const ry = b.ry + off + (up < 0 ? b.sag * -up : 0);
  return out.set(x, b.cy + up * ry, side * (b.rx + off));
}

/** Shell draped on the body over x ∈ [x0,x1], a ∈ [-aMax(s), aMax(s)] */
function bodyShell(x0: number, x1: number, aMax: (s: number) => number, off: (s: number, a: number) => number, segX = 28, segA = 32) {
  const pos: number[] = [];
  const uv: number[] = [];
  const idx: number[] = [];
  const p = new THREE.Vector3();
  for (let i = 0; i <= segX; i++) {
    const s = i / segX;
    const x = x1 + (x0 - x1) * s;
    const am = aMax(s);
    for (let j = 0; j <= segA; j++) {
      const t = j / segA;
      const a = -am + 2 * am * t;
      bodyPoint(x, a, off(s, a), p);
      pos.push(p.x, p.y, p.z);
      uv.push(s, t);
    }
  }
  for (let i = 0; i < segX; i++)
    for (let j = 0; j < segA; j++) {
      const a = i * (segA + 1) + j;
      const b = a + 1;
      const c = a + segA + 1;
      const d = c + 1;
      idx.push(a, b, c, b, d, c);
    }
  const g = new THREE.BufferGeometry();
  g.setAttribute("position", new THREE.Float32BufferAttribute(pos, 3));
  g.setAttribute("uv", new THREE.Float32BufferAttribute(uv, 2));
  g.setIndex(idx);
  g.computeVertexNormals();
  return g;
}

/** Head cross-sections in head-local space (head axis = +X, top line ≈ y 0.1): x, rx, ry, jowl/chin sag */
const HEAD: [number, number, number, number][] = [
  [-0.09, 0.064, 0.094, 0.022],
  [-0.065, 0.07, 0.1, 0.03],
  [-0.035, 0.078, 0.11, 0.042],
  [0.0, 0.09, 0.12, 0.068],
  [0.035, 0.094, 0.124, 0.072],
  [0.07, 0.093, 0.12, 0.066],
  [0.11, 0.091, 0.114, 0.052],
  [0.15, 0.085, 0.104, 0.036],
  [0.2, 0.076, 0.094, 0.022],
  [0.26, 0.068, 0.084, 0.012],
  [0.32, 0.06, 0.074, 0.007],
  [0.38, 0.056, 0.067, 0.003],
  [0.44, 0.055, 0.063, 0.003],
  [0.49, 0.06, 0.065, 0.006],
  [0.53, 0.066, 0.064, 0.008],
  [0.565, 0.058, 0.056, 0.004],
  [0.59, 0.044, 0.046, 0.0],
  [0.61, 0.028, 0.032, 0.0],
  [0.625, 0.012, 0.014, 0.0],
];
const HEAD_X0 = HEAD[0]![0];
const HEAD_X1 = HEAD[HEAD.length - 1]![0];
function headAt(x: number) {
  const xc = Math.min(HEAD_X1, Math.max(HEAD_X0, x));
  for (let i = 0; i < HEAD.length - 1; i++) {
    const a = HEAD[i]!;
    const b = HEAD[i + 1]!;
    if (xc >= a[0] && xc <= b[0]) {
      const t = (xc - a[0]) / (b[0] - a[0]);
      const sm = t * t * (3 - 2 * t) * 0.4 + t * 0.6;
      const rx = a[1] + (b[1] - a[1]) * sm;
      const ry = a[2] + (b[2] - a[2]) * sm;
      const top = xc < 0.3 ? 0.1 : 0.1 - (xc - 0.3) * 0.12;
      return { rx, ry, cy: top - ry, sag: a[3] + (b[3] - a[3]) * sm };
    }
  }
  return { rx: 0.02, ry: 0.03, cy: 0.05, sag: 0 };
}

/** Ranch-palette ribbon / flower tones (no pink): rust, ochre, sage, cream */
const RIBBON_COLS = [0xb4492f, 0xd7a43c, 0x4e7a68];
const PETAL_COL = 0xf1e6cf;
const GOLD_COL = 0xd9a73a;

/** Fade an upper-limb coat toward the lower-leg "points" color via vertex color (no hard seam at the knee/hock) */
function pointsFade(g: THREE.BufferGeometry, y0: number, y1: number, base: number, pts: number, k: number) {
  const c0 = new THREE.Color(base);
  const c1 = new THREE.Color(pts);
  const ratio = [Math.min(3, c1.r / Math.max(0.02, c0.r)), Math.min(3, c1.g / Math.max(0.02, c0.g)), Math.min(3, c1.b / Math.max(0.02, c0.b))];
  const P = g.getAttribute("position") as THREE.BufferAttribute;
  const a = new Float32Array(P.count * 3);
  for (let i = 0; i < P.count; i++) {
    const t = sstep(y0, y1, P.getY(i));
    a[i * 3] = k * (1 + (ratio[0]! - 1) * t);
    a[i * 3 + 1] = k * (1 + (ratio[1]! - 1) * t);
    a[i * 3 + 2] = k * (1 + (ratio[2]! - 1) * t);
  }
  g.setAttribute("color", new THREE.BufferAttribute(a, 3));
  return g;
}

function paintGeo(g: THREE.BufferGeometry, color: number, k = 1) {
  const c = new THREE.Color(color);
  const n = (g.getAttribute("position") as THREE.BufferAttribute).count;
  const a = new Float32Array(n * 3);
  for (let i = 0; i < n; i++) {
    a[i * 3] = c.r * k;
    a[i * 3 + 1] = c.g * k;
    a[i * 3 + 2] = c.b * k;
  }
  g.setAttribute("color", new THREE.BufferAttribute(a, 3));
  return g;
}

type GaitSpec = { freq: number; duty: number; aF: number; aH: number; kF: number; kH: number; off: [number, number, number, number]; lift: number; pitch: number; nod: number };

const smooth = (t: number) => t * t * (3 - 2 * t);

const HALT_SPEC: GaitSpec = { freq: 0, duty: 1, aF: 0, aH: 0, kF: 0, kH: 0, off: [0, 0, 0, 0], lift: 0, pitch: 0, nod: 0 };

function copySpec(s: GaitSpec): GaitSpec {
  return { ...s, off: [s.off[0], s.off[1], s.off[2], s.off[3]] };
}

function lerpSpec(a: GaitSpec, b: GaitSpec, t: number): GaitSpec {
  const u = smooth(Math.min(1, Math.max(0, t)));
  const L = (x: number, y: number) => x + (y - x) * u;
  return {
    freq: L(a.freq, b.freq),
    duty: L(a.duty, b.duty),
    aF: L(a.aF, b.aF),
    aH: L(a.aH, b.aH),
    kF: L(a.kF, b.kF),
    kH: L(a.kH, b.kH),
    off: [L(a.off[0], b.off[0]), L(a.off[1], b.off[1]), L(a.off[2], b.off[2]), L(a.off[3], b.off[3])],
    lift: L(a.lift, b.lift),
    pitch: L(a.pitch, b.pitch),
    nod: L(a.nod, b.nod),
  };
}

/** Leg order: LF, RF, LH, RH — free-play gaits: walk/trot/canter/gallop + passage/piaffe/pirouette */
function gaitSpec(g: HorseGait, lead: Lead, move: DressageMove): GaitSpec {
  const L = lead === "left";
  let s: GaitSpec;
  switch (g) {
    case "walk":
      s = { freq: 0.95, duty: 0.62, aF: 0.3, aH: 0.27, kF: 0.95, kH: 0.7, off: [0.25, 0.75, 0.0, 0.5], lift: 0.008, pitch: 0.01, nod: 0.07 };
      break;
    case "trot":
      s = { freq: 1.42, duty: 0.42, aF: 0.36, aH: 0.32, kF: 1.35, kH: 0.95, off: [0.0, 0.5, 0.5, 0.0], lift: 0.035, pitch: 0.012, nod: 0.025 };
      break;
    case "canter":
      s = L
        ? { freq: 1.68, duty: 0.4, aF: 0.48, aH: 0.42, kF: 1.55, kH: 1.1, off: [0.45, 0.25, 0.25, 0.0], lift: 0.05, pitch: 0.075, nod: 0.09 }
        : { freq: 1.68, duty: 0.4, aF: 0.48, aH: 0.42, kF: 1.55, kH: 1.1, off: [0.25, 0.45, 0.0, 0.25], lift: 0.05, pitch: 0.075, nod: 0.09 };
      break;
    case "gallop":
      s = L
        ? { freq: 2.2, duty: 0.3, aF: 0.62, aH: 0.55, kF: 1.75, kH: 1.25, off: [0.5, 0.38, 0.1, 0.0], lift: 0.07, pitch: 0.06, nod: 0.07 }
        : { freq: 2.2, duty: 0.3, aF: 0.62, aH: 0.55, kF: 1.75, kH: 1.25, off: [0.38, 0.5, 0.0, 0.1], lift: 0.07, pitch: 0.06, nod: 0.07 };
      break;
    default:
      s = copySpec(HALT_SPEC);
  }
  if (move === "collected" && g !== "halt") {
    s = copySpec(s);
    s.aF *= 0.7;
    s.aH *= 0.7;
    s.kF *= 1.25;
    s.kH *= 1.2;
    s.freq *= 0.9;
  } else if (move === "passage") {
    // Elevated trot tempi — keep diagonal offsets so blend from working trot is small
    s = { freq: 1.0, duty: 0.34, aF: 0.2, aH: 0.16, kF: 1.95, kH: 1.3, off: [0.0, 0.5, 0.5, 0.0], lift: 0.07, pitch: 0.01, nod: 0.02 };
  } else if (move === "piaffe") {
    s = { freq: 1.12, duty: 0.42, aF: 0.06, aH: 0.05, kF: 1.85, kH: 1.25, off: [0.0, 0.5, 0.5, 0.0], lift: 0.04, pitch: -0.03, nod: 0.015 };
  } else if (move === "pirouette") {
    // Canter-family: shrink canter stride, keep lead offsets
    s = copySpec(s);
    s.aF = 0.22;
    s.aH = 0.08;
    s.freq = 1.45;
    s.kF *= 1.2;
    s.lift = Math.min(s.lift, 0.035);
  }
  return s;
}

export class HorseModel {
  readonly root = new THREE.Group();
  /** everything above the hooves — bobs and pitches */
  readonly body = new THREE.Group();
  /** rider hip joint attaches here */
  readonly seat = new THREE.Group();
  readonly neck: THREE.Group;
  readonly head: THREE.Group;
  /** bit ring (left/right) in head space, for reins */
  readonly bitL = new THREE.Object3D();
  readonly bitR = new THREE.Object3D();
  onFootfall: ((leg: number, front: boolean) => void) | null = null;
  private legs: Leg[] = [];
  private neckDense: Ring[] = [];
  private crestK = 1;
  private tail: THREE.Group[] = [];
  private mane: THREE.Group[] = [];
  private maneStatic: THREE.Object3D[] = [];
  private forelock: THREE.Group | null = null;
  private ears: THREE.Group[] = [];
  private lids: { up: THREE.Group; lo: THREE.Group; s: number }[] = [];
  private blinkK = 0;
  private coatMat!: THREE.MeshStandardMaterial;
  private coatPlain!: THREE.MeshStandardMaterial;
  private pointsMat!: THREE.MeshStandardMaterial;
  private sockMat!: THREE.MeshStandardMaterial;
  private hoofMat!: THREE.MeshStandardMaterial;
  private hairMat!: THREE.MeshStandardMaterial;
  private decoMat!: THREE.MeshStandardMaterial;
  private coatGroup = new THREE.Group();
  private tackGroup = new THREE.Group();
  private reinsGroup = new THREE.Group();
  private reins: { a: THREE.Object3D; seg: THREE.Mesh[] }[] = [];
  private styleGroup = new THREE.Group();
  private phase = 0;
  private t = Math.random() * 10;
  private blinkT = 2;
  private grazeK = 0;
  private coat: CoatDef;
  private breed: string;
  private tackId: string | null = null;
  /** world-space hand targets for the reins (set by the game when ridden) */
  handTarget: THREE.Vector3 | null = null;
  gaitPhase = 0;
  /** Cross-fade gait footfall specs so ↑↓ / dressage don't snap legs */
  private animKey = "halt|left|none";
  private animFrom = copySpec(HALT_SPEC);
  private animTo = copySpec(HALT_SPEC);
  private animSpec = copySpec(HALT_SPEC);
  private animBlend = 1;

  constructor(coatId: string, breed = "morgan", tack: string | null = null) {
    this.coat = coatDef(coatId);
    this.breed = breed;
    const shape = breedShape(breed);
    this.crestK = shape.crest * 1.18;
    this.root.add(this.body);
    // OBVIOUS fashion-horse silhouette: slightly taller / finer than stock Morgan box proportions
    this.root.scale.set(shape.height * 0.98, shape.height * 1.06, shape.height * 0.96);
    this.body.add(this.coatGroup, this.tackGroup, this.styleGroup);
    this.root.add(this.reinsGroup);
    this.neck = joint(this.body, 0.66, 1.3, 0, "neck");
    this.head = joint(this.neck, 0.44, 0.64, 0, "head");
    this.buildMaterials();
    this.buildBody();
    this.buildLegs();
    this.buildNeckHead();
    this.buildTail();
    this.seat.position.set(0.12, 1.6, 0);
    this.body.add(this.seat);
    this.setTack(tack);
    this.root.traverse((o) => {
      if ((o as THREE.Mesh).isMesh) {
        o.castShadow = true;
        o.receiveShadow = true;
      }
    });
  }

  /**
   * Mer-horse look (Steve example): full horse with **four equine legs**, unicorn horn,
   * and a mermaid/fish fluke trailing from the dock — not a hippocampus (front-legs-only).
   * Soft tapered meshes — not bubbly cartoon blobs.
   */
  applyMerForm() {
    // Keep all four legs visible (front + hind). Never hide hindquarters.
    for (const leg of this.legs) {
      leg.upper.visible = true;
      leg.mid.visible = true;
      leg.fet.visible = true;
    }

    // Golden spiral unicorn horn (forehead)
    const hornMat = new THREE.MeshStandardMaterial({ color: 0xd4b45a, roughness: 0.32, metalness: 0.55 });
    const hornGroup = new THREE.Group();
    hornGroup.name = "merHorn";
    hornGroup.position.set(0.12, 0.22, 0);
    hornGroup.rotation.z = -0.55;
    for (let i = 0; i < 5; i++) {
      const t = i / 4;
      const r0 = 0.048 - t * 0.036;
      const seg = new THREE.Mesh(new THREE.CylinderGeometry(r0 * 0.72, r0, 0.1, 12), hornMat);
      seg.position.set(0, 0.05 + i * 0.09, 0);
      seg.rotation.y = i * 0.55;
      seg.castShadow = true;
      hornGroup.add(seg);
    }
    const tip = new THREE.Mesh(new THREE.ConeGeometry(0.012, 0.06, 10), hornMat);
    tip.position.set(0, 0.52, 0);
    tip.castShadow = true;
    hornGroup.add(tip);
    this.head.add(hornGroup);

    // Iridescent fish midsection + fluke trailing behind the dock (hind legs remain)
    const scaleMat = new THREE.MeshStandardMaterial({
      color: 0xa8d4e0,
      roughness: 0.42,
      metalness: 0.28,
      side: THREE.DoubleSide,
    });
    const flukeMat = new THREE.MeshStandardMaterial({
      color: this.coat.mane,
      roughness: 0.48,
      metalness: 0.18,
      side: THREE.DoubleSide,
    });
    const goldEdge = new THREE.MeshStandardMaterial({ color: 0xc9a84a, roughness: 0.4, metalness: 0.45 });
    const flukeRoot = joint(this.body, -0.92, 0.92, 0, "merFluke");
    const mid = new THREE.Mesh(new THREE.CylinderGeometry(0.14, 0.26, 0.55, 16), scaleMat);
    mid.rotation.z = Math.PI / 2;
    mid.position.set(-0.28, -0.02, 0);
    mid.castShadow = true;
    flukeRoot.add(mid);
    const taper = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.14, 0.5, 14), flukeMat);
    taper.rotation.z = Math.PI / 2;
    taper.position.set(-0.72, -0.06, 0);
    taper.castShadow = true;
    flukeRoot.add(taper);
    for (const side of [-1, 1] as const) {
      const blade = new THREE.Mesh(new THREE.SphereGeometry(0.26, 16, 10), flukeMat);
      blade.scale.set(0.32, 0.1, 1.2);
      blade.position.set(-1.02, -0.04, side * 0.2);
      blade.rotation.y = side * 0.38;
      blade.castShadow = true;
      flukeRoot.add(blade);
      const edge = new THREE.Mesh(new THREE.TorusGeometry(0.18, 0.012, 6, 20, Math.PI), goldEdge);
      edge.scale.set(1.1, 0.35, 1);
      edge.position.set(-1.05, -0.04, side * 0.2);
      edge.rotation.set(Math.PI / 2, side * 0.2, side * 0.4);
      flukeRoot.add(edge);
    }
  }

  private buildMaterials() {
    const c = this.coat;
    this.coatMat = coatMaterial(c.body);
    // Horse Tales matte-satin — kill plastic specular at ranch distance
    this.coatMat.roughness = Math.max(this.coatMat.roughness, 0.95);
    this.coatMat.metalness = 0;
    if ("clearcoat" in this.coatMat) (this.coatMat as THREE.MeshPhysicalMaterial).clearcoat = 0;
    if ("sheen" in this.coatMat) (this.coatMat as THREE.MeshPhysicalMaterial).sheen = 0;
    this.coatMat.envMapIntensity = 0.08;
    this.coatPlain = this.coatMat.clone();
    this.coatPlain.vertexColors = false;
    this.pointsMat = this.coatPlain.clone();
    this.pointsMat.color.set(c.points ?? c.body);
    this.sockMat = this.coatPlain.clone();
    this.sockMat.color.set(0xf6f2ea);
    this.hoofMat = new THREE.MeshStandardMaterial({ color: c.hoof, roughness: 0.72, metalness: 0 });
    this.hairMat = new THREE.MeshStandardMaterial({
      color: c.mane,
      roughness: 0.94,
      metalness: 0,
      side: THREE.DoubleSide,
      vertexColors: true,
      envMapIntensity: 0.04,
      // Dense overlapping mane locks — offset to kill z-fight flicker
      polygonOffset: true,
      polygonOffsetFactor: 1,
      polygonOffsetUnits: 1,
    });
    this.decoMat = new THREE.MeshStandardMaterial({ color: 0xffffff, roughness: 0.55, metalness: 0, side: THREE.DoubleSide, vertexColors: true });
  }

  private shadeFn(p: THREE.Vector3, a: number) {
    const c = this.coat;
    // Soft satin: light topline, gentle underside, subtle muscle-side catch
    let v0 = a < 0 ? 0.97 : 0.82 + 0.16 * (Math.sin(a) * 0.5 + 0.5);
    v0 *= 0.96 + 0.06 * Math.max(0, Math.sin(a));
    // Soft contact darken near belly / inner legs reads as AO without flat plastic
    if (p.y < 1.05) v0 *= 0.92 + 0.08 * Math.min(1, (p.y - 0.7) / 0.35);
    if (c.dapple) {
      const n = Math.sin(p.x * 31) * Math.sin(p.y * 29 + 1.3) * Math.sin(p.z * 37 + 0.7);
      if (n > 0.18) v0 *= 1.12;
      if (p.y < 1.0 || p.x > 0.7) v0 *= 0.9;
    }
    return v0;
  }

  /** Muscle masses baked into the body loft — shoulder / haunch / barrel / stifle read as continuous skin, not tube+spheres */
  private bodyBump = (_i: number, _a: number, ctx: { c: THREE.Vector3; ex: number; ey: number }) => {
    const x = ctx.c.x;
    const ex = Math.abs(ctx.ex);
    const ey = ctx.ey;
    const lat2 = ex * ex;
    let b = 0;
    // Shoulder / scapula plate
    b += 0.048 * gauss(x, 0.5, 0.15) * lat2 * Math.max(0.15, 1 - 0.55 * Math.abs(ey - 0.18));
    b += 0.028 * gauss(x, 0.58, 0.07) * lat2 * Math.max(0, 1 - Math.abs(ey + 0.08) * 1.15);
    // Chest / pectoral forward of the girth
    b += 0.022 * gauss(x, 0.68, 0.1) * lat2 * Math.max(0, 1 - Math.abs(ey + 0.35) * 1.4);
    // Haunch / gluteal mass
    b += 0.055 * gauss(x, -0.54, 0.16) * lat2 * Math.max(0.15, 1 - 0.45 * Math.abs(ey - 0.08));
    b += 0.028 * gauss(x, -0.62, 0.09) * ex * Math.max(0, -ey);
    // Barrel spring-of-rib
    b += 0.02 * gauss(x, 0.08, 0.24) * lat2 * (0.55 + 0.45 * Math.max(0, -ey + 0.2));
    // Triceps / forearm blend over front leg
    b += 0.046 * gauss(x, 0.52, 0.11) * lat2 * Math.max(0, 1 - Math.abs(ey + 0.42) * 1.45);
    // Thigh / stifle blend over hind leg
    b += 0.052 * gauss(x, -0.55, 0.12) * lat2 * Math.max(0, 1 - Math.abs(ey + 0.32) * 1.45);
    // Soft topline crest over withers / mid-back
    b += 0.018 * gauss(x, 0.32, 0.16) * lat2 * Math.max(0, ey);
    // Spine groove + flank tuck so silhouette isn't sausage-round
    b -= 0.018 * gauss(x, -0.22, 0.28) * Math.max(0, (ey - 0.65) / 0.35);
    b -= 0.02 * gauss(x, -0.48, 0.1) * Math.max(0, -ey - 0.28);
    b -= 0.01 * gauss(x, 0.25, 0.18) * Math.max(0, -ey - 0.55);
    return b;
  };

  private buildBody() {
    const rings: Ring[] = BODY.map(([x, cy, rx, ry, sag]) => ({ c: v(x, cy, 0), rx, ry, sag, n: 2.02 }));
    const g = loft(rings, {
      radial: 96,
      // side = -Z so the ring "up" axis is +Y for this front-to-back path (belly sag drops, topline shades light)
      side: v(0, 0, -1),
      subdiv: 8,
      bump: this.bodyBump,
      shade: (_i, a, p) => this.shadeFn(p, a),
    });
    mesh(g, this.coatMat, this.coatGroup);
    if (this.coat.paint) {
      const white = this.sockMat.clone();
      white.side = THREE.DoubleSide;
      for (const [x0, x1, a0, a1] of [
        [0.35, -0.15, 0.9, 2.4],
        [-0.3, -0.7, 1.2, 2.6],
      ] as [number, number, number, number][]) {
        for (const s of [-1, 1]) {
          const patch = mesh(bodyShell(x0, x1, () => 1, () => 0.012, 16, 16), white, this.coatGroup);
          const pos = patch.geometry.attributes.position as THREE.BufferAttribute;
          const uv = patch.geometry.attributes.uv as THREE.BufferAttribute;
          const pnt = new THREE.Vector3();
          for (let k = 0; k < pos.count; k++) {
            const uvA = uv.getY(k);
            const sx = uv.getX(k);
            const x = x0 + (x1 - x0) * (1 - sx);
            const half = (a1 - a0) * 0.5 * Math.sin(Math.PI * (0.1 + 0.8 * (1 - sx))) * (1 + 0.16 * Math.sin(sx * 7.5 + s * 1.3) + 0.08 * Math.sin(sx * 17 + 2));
            const a = s * ((a0 + a1) / 2 + (uvA * 2 - 1) * half);
            bodyPoint(x, a, 0.012, pnt);
            pos.setXYZ(k, pnt.x, pnt.y, pnt.z);
          }
          patch.geometry.computeVertexNormals();
        }
      }
    }
  }

  private hoofGeo() {
    const prof: [number, number][] = [
      [0, -0.0425],
      [0.038, -0.0425],
      [0.054, -0.0405],
      [0.0595, -0.032],
      [0.0585, -0.016],
      [0.0545, 0.004],
      [0.0495, 0.022],
      [0.0455, 0.035],
      [0.0438, 0.0425],
      [0, 0.0425],
    ];
    const g = new THREE.LatheGeometry(
      prof.map(([r, y]) => new THREE.Vector2(r, y)),
      36,
    );
    const p = g.attributes.position as THREE.BufferAttribute;
    for (let i = 0; i < p.count; i++) {
      const y = p.getY(i);
      const k = 1 - (y + 0.0425) / 0.085;
      p.setX(i, p.getX(i) * 1.06 + k * 0.012);
      p.setZ(i, p.getZ(i) * 0.9);
    }
    g.computeVertexNormals();
    return g;
  }

  private buildLegs() {
    const c = this.coat;
    const rnd = rngSeed(4242);
    const defs: [number, number, number, boolean, boolean][] = [
      [0.53, 1.0, -0.093, true, true],
      [0.53, 1.0, 0.093, true, false],
      [-0.55, 1.05, -0.097, false, true],
      [-0.55, 1.05, 0.097, false, false],
    ];
    defs.forEach(([x, y, z, front, left], i) => {
      const upper = joint(this.body, x, y, z, `leg${i}`);
      const sock = c.socks[i]!;
      const lowerMat = sock ? this.sockMat : this.pointsMat;
      const skin = c.points !== null ? this.pointsMat : this.coatMat;
      let len: number;
      let mid: THREE.Group;
      let rest = 0;
      let midRest = 0;
      // limbs start 0.1 above the joint, buried in the body, so the flank bump blends them in
      const fade = (g: THREE.BufferGeometry, k: number) => (c.points !== null ? pointsFade(g, -0.2, -0.5, c.body, c.points, k) : tint(g, k));
      if (front) {
        mesh(
          fade(
            limb(
              0.63,
              smoothProfile(
                [
                  [0, 0.058],
                  [0.08, 0.078],
                  [0.16, 0.094],
                  [0.28, 0.098],
                  [0.4, 0.086],
                  [0.55, 0.068],
                  [0.72, 0.054],
                  [0.88, 0.049],
                  [1, 0.048],
                ],
                22,
              ),
              { radial: 52, flatten: 0.82 },
            ),
            0.92,
          ),
          this.coatMat,
          upper,
        ).position.y = 0.1;
        mid = joint(upper, 0, -0.5, 0, "knee");
        // OBVIOUS pass: zero ball-joints — continuous limb loft only (no doll spheres)
        mesh(
          tint(
            limb(0.36, smoothProfile([[0, 0.05], [0.12, 0.044], [0.35, 0.036], [0.65, 0.034], [1, 0.038]], 16), { radial: 48, flatten: 0.8 }),
            0.94,
          ),
          skin,
          mid,
        ).position.y = 0.01;
        len = 1.05;
      } else {
        rest = -0.255;
        midRest = 0.255;
        upper.rotation.z = rest;
        mesh(
          fade(
            limb(
              0.62,
              smoothProfile(
                [
                  [0, 0.078],
                  [0.09, 0.102],
                  [0.2, 0.116],
                  [0.34, 0.108],
                  [0.48, 0.086],
                  [0.64, 0.062],
                  [0.8, 0.05],
                  [0.92, 0.046],
                  [1, 0.045],
                ],
                22,
              ),
              { radial: 52, flatten: 0.74 },
            ),
            0.9,
          ),
          this.coatMat,
          upper,
        ).position.y = 0.1;
        mid = joint(upper, 0, -0.517, 0, "hock");
        mid.rotation.z = midRest;
        mesh(
          tint(
            limb(0.42, smoothProfile([[0, 0.052], [0.12, 0.044], [0.4, 0.036], [0.7, 0.035], [1, 0.039]], 16), { radial: 48, flatten: 0.82 }),
            0.94,
          ),
          skin,
          mid,
        ).position.y = 0.01;
        len = 1.12;
      }
      const fetY = front ? -0.35 : -0.4;
      if (sock) {
        const s = mesh(limb(0.16, smoothProfile([[0, 0.035], [0.18, 0.0405], [1, 0.0415]], 8), { radial: 30, flatten: 0.88 }), this.sockMat, mid);
        s.position.y = fetY + 0.16;
      }
      const fet = joint(mid, 0, fetY, 0, "fetlock");
      // Soft fetlock swelling via short limb — still no sphere
      mesh(
        tint(limb(0.05, smoothProfile([[0, 0.038], [0.5, 0.042], [1, 0.036]], 6), { radial: 28, flatten: 0.88 }), 0.95),
        lowerMat,
        fet,
      ).position.y = 0.02;
      const pastern = mesh(limb(0.095, smoothProfile([[0, 0.036], [0.5, 0.032], [1, 0.039]], 8), { radial: 26, flatten: 0.9 }), lowerMat, fet);
      pastern.rotation.z = 0.32;
      const hoof = mesh(this.hoofGeo(), this.hoofMat, fet);
      hoof.position.set(0.03, -0.13, 0);
      hoof.rotation.z = 0.05;
      const coronet = mesh(
        new THREE.LatheGeometry(
          [
            new THREE.Vector2(0.041, 0.028),
            new THREE.Vector2(0.0475, 0.036),
            new THREE.Vector2(0.0505, 0.046),
            new THREE.Vector2(0.0455, 0.054),
            new THREE.Vector2(0.038, 0.055),
          ],
          28,
        ),
        lowerMat,
        fet,
      );
      coronet.position.set(0.03, -0.13, 0);
      coronet.scale.z = 0.9;
      coronet.rotation.z = 0.05;
      // coronet + fetlock feathering: soft ribbon locks (one merged mesh per leg)
      const tufts: { g: THREE.BufferGeometry }[] = [];
      for (let k = 0; k < 20; k++) {
        const a = (k / 20) * Math.PI * 2 + rnd() * 0.1;
        const ca = Math.cos(a);
        const sa = Math.sin(a);
        const len2 = 0.032 + rnd() * 0.022;
        const pts: THREE.Vector3[] = [];
        for (let j = 0; j <= 4; j++) {
          const t = j / 4;
          const r = 0.0475 + 0.011 * t * t + (rnd() - 0.5) * 0.0015;
          pts.push(v(0.03 + ca * r, -0.082 - len2 * t, sa * r * 0.92));
        }
        tufts.push({ g: ribbon(pts, 0.0105, 0.0026, { side: v(-sa, 0, ca), radial: 5, taper: 0.35, swell: 0.1 }) });
      }
      for (let k = 0; k < 8; k++) {
        const z0 = (k / 7 - 0.5) * 0.034;
        const len2 = 0.075 + rnd() * 0.035;
        const pts: THREE.Vector3[] = [];
        for (let j = 0; j <= 5; j++) {
          const t = j / 5;
          pts.push(v(-0.034 - Math.sin(t * Math.PI * 0.8) * 0.02 - t * 0.004, 0.002 - t * len2, z0 * (1 + t * 0.35) + Math.sin(t * 5 + k) * 0.003));
        }
        tufts.push({ g: ribbon(pts, 0.0095, 0.003, { side: v(0, 0, 1), radial: 5, taper: 0.1 }) });
      }
      mesh(mergeGeos(tufts), lowerMat, fet);
      this.legs.push({ upper, mid, fet, front, left, rest, midRest, len, inStance: true });
    });
  }

  private neckBump(f: number, ex: number, ey: number) {
    const aex = Math.abs(ex);
    let b = 0;
    b += 0.018 * this.crestK * gauss(f, 0.45, 0.3) * Math.max(0, ey) ** 2;
    b += 0.012 * gauss(f, 0.06, 0.18) * aex;
    b += 0.008 * gauss(f, 0.25, 0.2) * aex * Math.max(0, 1 - Math.abs(ey));
    b -= 0.009 * gauss(f, 0.55, 0.22) * aex * Math.max(0, -ey);
    b -= 0.006 * gauss(f, 0.95, 0.1) * Math.max(0, -ey);
    return b;
  }

  private headBump = (_i: number, _a: number, ctx: { c: THREE.Vector3; ex: number; ey: number }) => {
    const x = ctx.c.x;
    const ex = Math.abs(ctx.ex);
    const ey = ctx.ey;
    let b = 0;
    b += 0.014 * gauss(x, 0.04, 0.06) * ex * ex * Math.max(0, 1 - Math.abs(ey + 0.15) * 1.1);
    b += 0.011 * gauss(x, 0.15, 0.045) * ex * Math.max(0, ey);
    b += 0.006 * gauss(x, 0.09, 0.08) * Math.max(0, ey);
    b += 0.009 * gauss(x, 0.575, 0.03) * ex * ex * Math.max(0, 1 - Math.abs(ey - 0.1));
    b += 0.007 * gauss(x, 0.56, 0.04) * Math.max(0, -ey);
    return b;
  };

  /** Point on the head surface at axial station x and angle φ from the top line (± = right/left) */
  private headDrape(x: number, phi: number, off = 0, out = new THREE.Vector3()) {
    const h = headAt(x);
    const cp = Math.cos(phi);
    return out.set(x, h.cy + cp * (h.ry + off + (cp < 0 ? h.sag * -cp : 0)), Math.sin(phi) * (h.rx + off));
  }

  /** Smooth neck cross-section frame at dense-ring parameter f (neck-local space) */
  private neckFrame(f: number) {
    const nr = this.neckDense;
    const L = nr.length;
    const i = Math.min(L - 2, Math.max(0, Math.floor(f)));
    const t = f - i;
    const a = nr[i]!;
    const b = nr[i + 1]!;
    const c = a.c.clone().lerp(b.c, t);
    const tan = nr[Math.min(L - 1, i + 2)]!.c.clone().sub(nr[Math.max(0, i - 1)]!.c).normalize();
    return { c, tan, up: v(-tan.y, tan.x, 0), rx: a.rx + (b.rx - a.rx) * t, ry: a.ry + (b.ry - a.ry) * t, fn: f / (L - 1) };
  }

  /** Surface point on the neck at ring parameter f, angle φ from the crest (+ = right side) */
  private neckSurf(f: number, phi: number, off: number, out = new THREE.Vector3()) {
    const fr = this.neckFrame(f);
    const cp = Math.cos(phi);
    const sp = Math.sin(phi);
    const bump = this.neckBump(fr.fn, sp, cp);
    return out
      .copy(fr.c)
      .addScaledVector(fr.up, cp * (fr.ry + bump + off))
      .addScaledVector(v(0, 0, 1), sp * (fr.rx + bump + off));
  }

  /** Basis at a neck surface point: x = along neck, z = outward normal */
  private neckSurfFrame(f: number, phi: number, off: number) {
    const fr = this.neckFrame(f);
    const p = this.neckSurf(f, phi, off);
    const n = fr.up.clone().multiplyScalar(Math.cos(phi)).addScaledVector(v(0, 0, 1), Math.sin(phi)).normalize();
    const yAx = new THREE.Vector3().crossVectors(n, fr.tan).normalize();
    return new THREE.Matrix4().makeBasis(fr.tan, yAx, n).setPosition(p);
  }

  /** Lock spine: drapes over the neck surface (φ0→φ1) then falls free for `extra` with soft gravity curl */
  private maneLock(f: number, phi0: number, phi1: number, off: number, extra: number, wave: number, ph: number) {
    const pts: THREE.Vector3[] = [];
    const fr = this.neckFrame(f);
    const steps = 9;
    for (let i = 0; i <= steps; i++) {
      const t = i / steps;
      const phi = phi0 + (phi1 - phi0) * t;
      const o = off + 0.008 * Math.sin(Math.PI * t * 0.85);
      const p = this.neckSurf(f, phi, o);
      p.addScaledVector(fr.tan, wave * Math.sin(t * Math.PI * 1.4 + ph) * t);
      pts.push(p);
    }
    if (extra > 0) {
      const dir = pts[steps]!.clone().sub(pts[steps - 1]!).normalize();
      const down = v(-0.28, -1, 0.22 * Math.sign(phi1 || 1)).normalize();
      let p = pts[steps]!.clone();
      const fall = 5;
      for (let j = 1; j <= fall; j++) {
        const u = j / fall;
        dir.lerp(down, 0.22 + 0.12 * u).normalize();
        p = p.clone().addScaledVector(dir, extra / fall);
        p.addScaledVector(fr.tan, wave * 0.55 * Math.sin(ph + j * 1.5) * u);
        pts.push(p);
      }
    }
    return pts;
  }

  private buildNeckHead() {
    const shape = breedShape(this.breed);
    const crest = shape.crest;
    const nl = shape.neck;
    const neckCtrl: Ring[] = [
      { c: v(-0.12, -0.1, 0), rx: 0.178, ry: 0.3 },
      { c: v(-0.05, -0.03 * nl, 0), rx: 0.168, ry: 0.275 },
      { c: v(0.02, 0.05 * nl, 0), rx: 0.152, ry: 0.248 },
      { c: v(0.1, 0.16 * nl, 0), rx: 0.13, ry: 0.218 * (0.92 + crest * 0.08) },
      { c: v(0.18, 0.28 * nl, 0), rx: 0.112, ry: 0.182 * (0.9 + crest * 0.1) },
      { c: v(0.26, 0.4 * nl, 0), rx: 0.095, ry: 0.148 },
      { c: v(0.34, 0.52 * nl, 0), rx: 0.082, ry: 0.118 },
      { c: v(0.4, 0.6 * nl, 0), rx: 0.072, ry: 0.1 },
      { c: v(0.45, 0.66 * nl, 0), rx: 0.066, ry: 0.088 },
      { c: v(0.5, 0.7 * nl, 0), rx: 0.06, ry: 0.078 },
    ].map((r) => ({ ...r, n: 2.05 }));
    this.neckDense = smoothRings(neckCtrl, 8);
    mesh(
      loft(this.neckDense, {
        radial: 72,
        side: v(0, 0, 1),
        subdiv: 3,
        bump: (_i, _a, ctx) => this.neckBump(ctx.f, ctx.ex, ctx.ey),
        shade: (_i, a, p) => this.shadeFn(p, a) * (a > Math.PI ? 0.96 : 1),
      }),
      this.coatMat,
      this.neck,
    );
    this.head.position.set(0.44, 0.64 * nl, 0);
    this.head.rotation.z = -0.92;
    const headRings: Ring[] = HEAD.map(([x]) => {
      const h = headAt(x);
      return { c: v(x, h.cy, 0), rx: h.rx, ry: h.ry, sag: h.sag, n: 2.05 };
    });
    mesh(
      loft(headRings, {
        radial: 72,
        side: v(0, 0, 1),
        subdiv: 7,
        bump: this.headBump,
        shade: (_i, a, p) => (1 - 0.12 * sstep(0.36, 0.56, p.x)) * (a < 0 ? 1 : 0.93 + 0.07 * Math.sin(a)),
      }),
      this.coatMat,
      this.head,
    );
    // Natural equine eye: recessed dark almond, mid-size for paddock readability (never blue doll orbs)
    const globeMat = new THREE.MeshStandardMaterial({ color: 0x2a1a12, roughness: 0.35, metalness: 0.02 });
    const irisMat = new THREE.MeshStandardMaterial({ color: 0x5c3a1e, roughness: 0.32, metalness: 0.04 });
    const pupilMat = new THREE.MeshStandardMaterial({ color: 0x050303, roughness: 0.15 });
    const glint = new THREE.MeshBasicMaterial({ color: 0xffffff });
    const rimMat = new THREE.MeshStandardMaterial({ color: 0x1a100c, roughness: 0.55 });
    this.lids = [];
    for (const s of [-1, 1]) {
      const eye = new THREE.Group();
      // Sit the globe slightly into the socket so it doesn't read as a marble stuck on the cheek
      eye.position.copy(this.headDrape(0.135, s * 1.02, -0.01));
      // Almond: wider front-back, shorter vertical — slightly larger for mid-distance, still natural
      eye.scale.set(1.28, 0.82, 1.02);
      // Face the eye outward (±Z in head space)
      eye.rotation.y = s * 0.15;
      this.head.add(eye);
      const R = 0.027;
      mesh(new THREE.SphereGeometry(R, 28, 20), globeMat, eye);
      // Disc iris on the outward face (local +Z for s>0, -Z for s<0) so the pupil reads in profile
      const face = new THREE.Group();
      face.rotation.y = s > 0 ? 0 : Math.PI;
      eye.add(face);
      const iris = mesh(new THREE.CircleGeometry(R * 0.92, 32), irisMat, face);
      iris.position.z = R * 0.92;
      // Horizontal oval pupil
      const pupil = mesh(new THREE.CircleGeometry(R * 0.55, 22), pupilMat, face);
      pupil.scale.set(1.7, 0.36, 1);
      pupil.position.z = R * 0.94;
      const gl = mesh(new THREE.CircleGeometry(R * 0.13, 12), glint, face);
      gl.position.set(R * 0.22, R * 0.18, R * 0.96);
      // Dark lid rim
      const rim = mesh(new THREE.TorusGeometry(R * 0.98, R * 0.09, 8, 32), rimMat, face);
      rim.position.z = R * 0.7;
      const up = new THREE.Group();
      eye.add(up);
      const lidUp = mesh(new THREE.SphereGeometry(R * 1.2, 22, 14, 0, Math.PI * 2, 0, Math.PI / 2), this.coatPlain, up);
      lidUp.castShadow = true;
      const lo = new THREE.Group();
      eye.add(lo);
      mesh(new THREE.SphereGeometry(R * 1.2, 22, 14, 0, Math.PI * 2, Math.PI / 2, Math.PI / 2), this.coatPlain, lo);
      this.lids.push({ up, lo, s });
    }
    // Natural head scale (no doll enlargement)
    this.head.scale.setScalar(1.0);
    // OBVIOUS ranch marking: bold cream star + stripe (reads across the paddock)
    {
      const blaze = new THREE.MeshStandardMaterial({ color: 0xf3ebe0, roughness: 0.62 });
      const star = mesh(new THREE.SphereGeometry(0.048, 18, 14), blaze, this.head);
      star.scale.set(0.5, 1.2, 0.32);
      star.position.copy(this.headDrape(0.2, 0, 0.014));
      const strip = mesh(new THREE.SphereGeometry(0.036, 14, 12), blaze, this.head);
      strip.scale.set(0.32, 0.5, 1.85);
      strip.position.copy(this.headDrape(0.4, 0, 0.01));
    }
    // ears: lofted leaf cups with inner lining, tips curl forward
    const earMat = new THREE.MeshStandardMaterial({ color: 0x2c201b, roughness: 0.85 });
    this.ears = [];
    for (const s of [-1, 1]) {
      const ear = joint(this.head, -0.02, 0.085, s * 0.05, "ear");
      const ys = [-0.01, 0.02, 0.058, 0.096, 0.13, 0.158, 0.174];
      const xs = [0, 0, 0.003, 0.01, 0.02, 0.03, 0.036];
      const rxs = [0.03, 0.034, 0.033, 0.027, 0.019, 0.01, 0.003];
      const rys = [0.03, 0.034, 0.031, 0.024, 0.016, 0.008, 0.003];
      const shell: Ring[] = ys.map((y, k) => ({ c: v(xs[k]!, y, 0), rx: rxs[k]!, ry: rys[k]!, n: 2.2 }));
      mesh(
        loft(shell, { radial: 28, side: v(0, 0, 1), subdiv: 4, shade: (_i, a) => (a < 0 ? 0.95 : 0.9 + 0.1 * Math.sin(a)) }),
        this.coatMat,
        ear,
      );
      const lining: Ring[] = ys.slice(1, 6).map((y, k) => ({ c: v(xs[k + 1]! + rys[k + 1]! * 0.55, y, 0), rx: rxs[k + 1]! * 0.66, ry: rys[k + 1]! * 0.36, n: 2.4 }));
      mesh(loft(lining, { radial: 18, side: v(0, 0, 1), subdiv: 3 }), earMat, ear);
      ear.rotation.z = 0.25;
      this.ears.push(ear);
    }
    // nostrils (sunk ellipsoids) + mouth line + chin
    const dark = new THREE.MeshStandardMaterial({ color: 0x1a1210, roughness: 0.7 });
    for (const s of [-1, 1]) {
      const n = mesh(new THREE.SphereGeometry(0.013, 14, 10), dark, this.head);
      n.scale.set(0.85, 1.35, 0.55);
      n.position.copy(this.headDrape(0.582, s * 1.12, -0.0035));
      n.rotation.set(0, s * 0.35, s * 0.25);
      const rim = mesh(tint(new THREE.SphereGeometry(0.0125, 14, 10), 0.9), this.coatMat, this.head);
      rim.scale.set(1.2, 0.5, 0.55);
      rim.position.copy(this.headDrape(0.574, s * 0.85, 0.001));
      const mp: THREE.Vector3[] = [];
      for (let k = 0; k <= 8; k++) {
        const t = k / 8;
        mp.push(this.headDrape(0.598 - t * 0.1, s * (2.3 + 0.05 * Math.sin(t * Math.PI) - t * 0.08), 0.0015));
      }
      mesh(ribbon(mp, 0.0024, 0.0021, { radial: 6, taper: 1, swell: 0, tone: [1, 1], squareness: 2 }), dark, this.head);
    }
    // face marking
    const white = this.sockMat;
    const f = this.coat.face;
    if (f !== "none") {
      const pts: Ring[] = [];
      const xs =
        f === "star"
          ? [0.085, 0.105, 0.125, 0.145, 0.165, 0.185, 0.2]
          : f === "snip"
            ? [0.5, 0.52, 0.54, 0.56, 0.58]
            : f === "stripe"
              ? [0.1, 0.18, 0.26, 0.34, 0.42, 0.5]
              : [0.08, 0.16, 0.24, 0.32, 0.4, 0.47, 0.53, 0.575, 0.598];
      xs.forEach((x, i) => {
        const h = headAt(x);
        const t = i / (xs.length - 1);
        const bell = Math.pow(Math.sin(Math.PI * (0.06 + 0.88 * t)), 0.75);
        const w = f === "star" ? 0.006 + 0.022 * bell : f === "snip" ? 0.008 + 0.024 * bell : f === "stripe" ? 0.011 + 0.003 * bell : x > 0.5 ? 0.034 : 0.016 + 0.014 * (x / 0.5);
        pts.push({ c: v(x, h.cy + h.ry + 0.0035, 0), rx: w, ry: 0.003 });
      });
      mesh(loft(pts, { radial: 20, side: v(0, 0, 1), subdiv: 3 }), white, this.head);
    }
    this.buildMane("natural");
    this.bitL.position.set(0.48, -0.04, -0.058);
    this.bitR.position.set(0.48, -0.04, 0.058);
    this.head.add(this.bitL, this.bitR);
  }

  private clearGroup(g: THREE.Group) {
    for (const c of [...g.children]) {
      g.remove(c);
      c.traverse((o) => {
        const m = o as THREE.Mesh;
        if (m.isMesh) m.geometry.dispose();
      });
    }
  }

  private disposeNode(o: THREE.Object3D) {
    o.parent?.remove(o);
    o.traverse((n) => {
      const m = n as THREE.Mesh;
      if (m.isMesh) m.geometry.dispose();
    });
  }

  /** Loop-and-streamer bow in a local frame (loops lie in XY, ribbon depth along Z) */
  private bowParts(col: number, size = 1, flip = 1): { g: THREE.BufferGeometry; m?: THREE.Matrix4 }[] {
    const parts: { g: THREE.BufferGeometry; m?: THREE.Matrix4 }[] = [];
    for (const sx of [-1, 1]) {
      const pts: THREE.Vector3[] = [];
      for (let k = 0; k <= 14; k++) {
        const a = Math.PI * (-0.82 + (k / 14) * 1.64);
        pts.push(v(sx * (0.017 * size + Math.cos(a) * 0.016 * size), Math.sin(a) * 0.014 * size, 0));
      }
      parts.push({ g: paintGeo(ribbon(pts, 0.0075 * size, 0.0028 * size, { side: v(0, 0, 1), radial: 6, taper: 1, swell: 0, tone: [1, 1], squareness: 3 }), col) });
    }
    const knot = new THREE.SphereGeometry(0.0085 * size, 12, 10);
    parts.push({ g: paintGeo(knot, col, 0.85) });
    for (const sx of [-1, 1]) {
      const pts: THREE.Vector3[] = [];
      for (let k = 0; k <= 7; k++) {
        const t = k / 7;
        pts.push(v(sx * (0.004 + 0.018 * t * t) * size, -0.006 * size - t * 0.1 * size * flip, 0.002 + Math.sin(t * 4 + sx) * 0.003 * size));
      }
      parts.push({ g: paintGeo(ribbon(pts, 0.0058 * size, 0.0016 * size, { side: v(1, 0, 0), radial: 6, taper: 0.55, swell: 0, tone: [1, 1] }), col, 0.95) });
    }
    return parts;
  }

  /** Flower rosette in a local frame (z = outward) */
  private rosetteParts(col: number): { g: THREE.BufferGeometry; m?: THREE.Matrix4 }[] {
    const parts: { g: THREE.BufferGeometry; m?: THREE.Matrix4 }[] = [];
    const q = new THREE.Quaternion();
    for (const [n, rad, size, c0, z] of [
      [7, 0.034, 0.022, PETAL_COL, 0.005],
      [6, 0.021, 0.018, col, 0.012],
    ] as [number, number, number, number, number][]) {
      for (let p = 0; p < n; p++) {
        const ang = (p / n) * Math.PI * 2 + n;
        const m = new THREE.Matrix4().compose(
          v(Math.cos(ang) * rad, Math.sin(ang) * rad, z),
          q.setFromEuler(new THREE.Euler(0, 0, ang)),
          v(size * 1.15, size * 0.62, size * 0.45),
        );
        parts.push({ g: paintGeo(new THREE.SphereGeometry(1, 10, 8), c0, 0.96 + 0.04 * (p % 2)), m });
      }
    }
    parts.push({ g: paintGeo(new THREE.SphereGeometry(0.014, 12, 10), GOLD_COL), m: new THREE.Matrix4().makeTranslation(0, 0, 0.018) });
    return parts;
  }

  buildMane(style: ManeStyle) {
    for (const m of this.mane) this.disposeNode(m);
    for (const m of this.maneStatic) this.disposeNode(m);
    if (this.forelock) this.disposeNode(this.forelock);
    this.mane = [];
    this.maneStatic = [];
    this.forelock = null;
    const rnd = rngSeed(777);
    const L = this.neckDense.length - 1;
    const fA = L * 0.03;
    const fB = L * 0.972;
    const natural = style === "natural";
    const plaited = style === "braided" || style === "ribbons";
    // OBVIOUS: denser mane stations — silhouette must read as flowing locks, not a ridge stick
    const NS = natural ? 68 : style === "rosettes" ? 34 : 20;
    const station = (k: number) => fA + ((fB - fA) * k) / (NS - 1);

    // crest ridge: fuller hair mass at the root of the mane
    {
      const rings: Ring[] = [];
      for (let k = 0; k <= 44; k++) {
        const fc = fA + ((fB - fA) * k) / 44;
        const p = this.neckSurf(fc, 0.0, -0.004);
        rings.push({ c: p, rx: natural ? 0.062 : 0.036, ry: natural ? 0.04 : 0.024, n: 2.15 });
      }
      const ridge = mesh(
        loft(rings, { radial: 24, side: v(0, 0, 1), subdiv: 3, shade: (i, a) => (0.72 + 0.1 * Math.sin(i * 0.5)) * (a < 0 ? 1 : 0.95 + 0.05 * Math.sin(a)) }),
        this.hairMat,
        this.neck,
      );
      ridge.name = "maneRidge";
      this.maneStatic.push(ridge);
    }

    const GROUPS = natural ? 12 : 8;
    const hairParts: { g: THREE.BufferGeometry }[][] = Array.from({ length: GROUPS }, () => []);
    const decoParts: { g: THREE.BufferGeometry; m?: THREE.Matrix4 }[][] = Array.from({ length: GROUPS }, () => []);
    const origins: THREE.Vector3[] = [];
    for (let j = 0; j < GROUPS; j++) origins.push(this.neckSurf(station(Math.floor((j * NS) / GROUPS)), 0, 0));

    for (let k = 0; k < NS; k++) {
      const fc = station(k);
      const frac = k / (NS - 1);
      const gi = Math.min(GROUPS - 1, Math.floor((k * GROUPS) / NS));
      const lf = 0.78 + 0.48 * Math.sin(Math.PI * (0.06 + 0.88 * frac));
      if (natural || style === "rosettes") {
        const layers: { p0: number; p1: number; ex: number; w: number }[] = natural
          ? [
              { p0: -0.06, p1: 0.7, ex: 0.02, w: 0.034 },
              { p0: -0.04, p1: 1.05, ex: 0.035, w: 0.042 },
              { p0: -0.02, p1: 1.45, ex: 0.055, w: 0.05 },
              { p0: 0.02, p1: 1.85, ex: 0.08, w: 0.056 },
              { p0: 0.06, p1: 2.25, ex: 0.11, w: 0.06 },
              { p0: 0.12, p1: 2.7, ex: 0.15, w: 0.064 },
              { p0: 0.18, p1: 3.05, ex: 0.2, w: 0.06 },
              { p0: 0.22, p1: 3.35, ex: 0.24, w: 0.055 },
              { p0: 0.0, p1: -1.0, ex: 0.045, w: 0.042 },
              { p0: 0.08, p1: -1.35, ex: 0.07, w: 0.04 },
              { p0: 0.14, p1: -1.65, ex: 0.095, w: 0.036 },
            ]
          : [
              { p0: 0, p1: 0.75, ex: 0.015, w: 0.03 },
              { p0: 0.05, p1: 1.15, ex: 0.03, w: 0.032 },
              { p0: 0.08, p1: 1.45, ex: 0.04, w: 0.034 },
            ];
        layers.forEach((ly, li) => {
          const p1 = ly.p1 * (ly.p1 < 0 ? 0.85 + 0.15 * lf : 0.8 + 0.32 * lf);
          const pts = this.maneLock(fc + (rnd() - 0.5) * 0.45, ly.p0, p1, 0.004 + 0.005 * (layers.length - li - 1) * 0.65, ly.ex * lf * (0.85 + 0.45 * rnd()), 0.006 + 0.01 * rnd(), rnd() * 6);
          const jit = 0.86 + 0.24 * rnd();
          hairParts[gi]!.push({
            g: ribbon(pts, ly.w * (0.88 + 0.38 * rnd()), 0.0072, { side: this.neckFrame(fc).tan, radial: 12, taper: 0.08, tone: [0.66, 1.16], jitter: jit, swell: 0.34, root: 0.42 }),
          });
        });
        if (style === "rosettes" && k % 3 === 1) {
          const fm = this.neckSurfFrame(fc, 0.3, 0.006);
          const col = RIBBON_COLS[(k / 3) % RIBBON_COLS.length | 0]!;
          const tmpM = fm.clone().multiply(new THREE.Matrix4().makeTranslation(0, 0, 0.004));
          for (const pt of this.rosetteParts(col)) decoParts[gi]!.push({ g: pt.g, m: pt.m ? tmpM.clone().multiply(pt.m) : tmpM.clone() });
        }
      } else {
        const pts = this.maneLock(fc, 0.0, 1.22, 0.015, 0.05, 0, 0);
        const rad = 0.0165 * (0.92 + 0.16 * rnd()) * (0.85 + 0.2 * lf);
        hairParts[gi]!.push({ g: plait(pts, rad, { turns: 3.4 + rnd() * 0.5, phase: rnd() * 6, radial: 7, tone: [0.74, 1.08], taper: 0.5 }) });
        const tip = pts[pts.length - 1]!;
        const prev = pts[pts.length - 3]!;
        const dirT = tip.clone().sub(prev).normalize();
        for (let q = 0; q < 4; q++) {
          const tp: THREE.Vector3[] = [];
          for (let j = 0; j <= 4; j++) {
            const t = j / 4;
            tp.push(tip.clone().addScaledVector(dirT, t * 0.05).add(v((q - 1.5) * 0.004 * t, -t * 0.03, (rnd() - 0.5) * 0.01 * t)));
          }
          hairParts[gi]!.push({ g: ribbon(tp, 0.005, 0.0028, { side: v(0, 0, 1), radial: 5, taper: 0.05, tone: [0.9, 1.15] }) });
        }
        const bandF = new THREE.Matrix4().makeTranslation(pts[pts.length - 3]!.x, pts[pts.length - 3]!.y, pts[pts.length - 3]!.z);
        decoParts[gi]!.push({ g: paintGeo(new THREE.SphereGeometry(rad * 0.78, 12, 10), style === "ribbons" ? RIBBON_COLS[k % 3]! : 0x3a281a, 0.9), m: bandF });
        if (style === "ribbons" && k % 2 === 0) {
          const fm = this.neckSurfFrame(fc, 0.5, 0.022);
          const col = RIBBON_COLS[(k / 2) % 3 | 0]!;
          for (const pt of this.bowParts(col, 1.3)) decoParts[gi]!.push({ g: pt.g, m: pt.m ? fm.clone().multiply(pt.m) : fm.clone() });
        }
      }
    }
    for (let j = 0; j < GROUPS; j++) {
      const gr = new THREE.Group();
      gr.name = "mane";
      gr.position.copy(origins[j]!);
      this.neck.add(gr);
      const T = new THREE.Matrix4().makeTranslation(-origins[j]!.x, -origins[j]!.y, -origins[j]!.z);
      if (hairParts[j]!.length) mesh(mergeGeos(hairParts[j]!.map((p) => ({ g: p.g, m: T }))), this.hairMat, gr);
      if (decoParts[j]!.length) mesh(mergeGeos(decoParts[j]!.map((p) => ({ g: p.g, m: p.m ? T.clone().multiply(p.m) : T }))), this.decoMat, gr);
      this.mane.push(gr);
    }

    // forelock draped over the forehead
    const fl = joint(this.head, -0.02, 0.1, 0, "forelock");
    const org = v(-0.02, 0.1, 0);
    const fHair: { g: THREE.BufferGeometry; m?: THREE.Matrix4 }[] = [];
    const fDeco: { g: THREE.BufferGeometry; m?: THREE.Matrix4 }[] = [];
    const T = new THREE.Matrix4().makeTranslation(-org.x, -org.y, -org.z);
    const lock = (phi0: number, phiS: number, len: number, w: number, extraDown: number) => {
      const pts: THREE.Vector3[] = [];
      const x0 = -0.035 + (rnd() - 0.5) * 0.02;
      for (let i = 0; i <= 9; i++) {
        const t = i / 9;
        const p = this.headDrape(x0 + len * Math.pow(t, 0.92), phi0 + phiS * Math.pow(t, 1.3), 0.007 + 0.006 * Math.sin(Math.PI * Math.min(1, t * 1.2)));
        p.y -= extraDown * t * t;
        p.z += Math.sin(t * 7 + phi0 * 9) * 0.004 * t;
        pts.push(p);
      }
      return ribbon(pts, w, 0.0075, { side: v(0, 0, 1), radial: 8, taper: 0.22, root: 0.5, tone: [0.7, 1.12], jitter: 0.9 + 0.2 * rnd(), swell: 0.2 });
    };
    if (natural) {
      const specs: [number, number, number, number, number][] = [
        [0.0, 0.08, 0.27, 0.036, 0.045],
        [0.12, 0.35, 0.26, 0.034, 0.05],
        [-0.12, -0.32, 0.26, 0.034, 0.048],
        [0.22, 0.65, 0.24, 0.033, 0.04],
        [-0.22, -0.6, 0.24, 0.033, 0.04],
        [0.38, 0.95, 0.21, 0.03, 0.032],
        [-0.4, -0.95, 0.21, 0.03, 0.032],
        [0.08, 0.42, 0.29, 0.028, 0.06],
        [-0.1, -0.38, 0.28, 0.028, 0.055],
        [0.52, 1.15, 0.16, 0.026, 0.022],
        [-0.54, -1.15, 0.16, 0.026, 0.022],
        [0.28, 0.78, 0.22, 0.029, 0.038],
        [-0.3, -0.75, 0.22, 0.029, 0.036],
      ];
      for (const [p0, ps, len, w, ed] of specs) fHair.push({ g: lock(p0, ps, len, w, ed) });
    } else if (plaited) {
      const pts: THREE.Vector3[] = [];
      for (let i = 0; i <= 9; i++) {
        const t = i / 9;
        const p = this.headDrape(-0.03 + 0.21 * t, 0.12 * t, 0.014);
        p.y -= 0.045 * t * t;
        pts.push(p);
      }
      fHair.push({ g: plait(pts, 0.014, { turns: 3, radial: 7, tone: [0.74, 1.08], taper: 0.5 }) });
      const end = pts[pts.length - 1]!;
      fDeco.push({ g: paintGeo(new THREE.SphereGeometry(0.0095, 12, 10), style === "ribbons" ? RIBBON_COLS[0]! : 0x3a281a, 0.9), m: new THREE.Matrix4().makeTranslation(end.x, end.y, end.z) });
      if (style === "ribbons") {
        const base = this.headDrape(-0.005, 0.0, 0.02);
        const fm = new THREE.Matrix4().makeBasis(v(1, 0, 0), v(0, 0, -1), v(0, 1, 0)).setPosition(base);
        for (const pt of this.bowParts(RIBBON_COLS[1]!, 0.9)) fDeco.push({ g: pt.g, m: pt.m ? fm.clone().multiply(pt.m) : fm.clone() });
      }
    } else {
      for (const [p0, ps, len, w, ed] of [
        [0.0, 0.0, 0.12, 0.022, 0.01],
        [0.2, 0.3, 0.1, 0.02, 0.01],
        [-0.2, -0.3, 0.1, 0.02, 0.01],
      ] as [number, number, number, number, number][])
        fHair.push({ g: lock(p0, ps, len, w, ed) });
      const base = this.headDrape(-0.01, 0.0, 0.016);
      const fm = new THREE.Matrix4().makeBasis(v(1, 0, 0), v(0, 0, -1), v(0, 1, 0)).setPosition(base);
      for (const pt of this.rosetteParts(RIBBON_COLS[0]!)) fDeco.push({ g: pt.g, m: pt.m ? fm.clone().multiply(pt.m) : fm.clone() });
    }
    mesh(mergeGeos(fHair.map((p) => ({ g: p.g, m: p.m ? T.clone().multiply(p.m) : T }))), this.hairMat, fl);
    if (fDeco.length) mesh(mergeGeos(fDeco.map((p) => ({ g: p.g, m: p.m ? T.clone().multiply(p.m) : T }))), this.decoMat, fl);
    this.forelock = fl;
  }

  private buildTail(style: TailStyle = "natural") {
    for (const t of this.tail) this.disposeNode(t);
    this.tail = [];
    const rnd = rngSeed(31337);
    const setY = 1.32 + breedShape(this.breed).tailSet * 0.06;
    let parent: THREE.Object3D = joint(this.body, -0.84, setY, 0, "tailRoot");
    this.tail.push(parent as THREE.Group);
    const braided = style === "braided";
    const ribboned = style === "ribbon";
    mesh(tint(limb(0.17, smoothProfile([[0, 0.056], [0.5, 0.045], [1, 0.037]], 8), { radial: 28 }), 0.92), this.coatMat, parent).rotation.z = -0.5;
    if (!braided) {
      // fuller dock cover so the tail head reads as a soft hair mass
      const cover: { g: THREE.BufferGeometry }[] = [];
      for (let i = 0; i < 14; i++) {
        const ang = i * 2.399;
        const pts: THREE.Vector3[] = [];
        const len = 0.2 + 0.05 * rnd();
        for (let j = 0; j <= 8; j++) {
          const t = j / 8;
          pts.push(v(-0.5 * len * t + Math.cos(ang) * 0.034 * (0.35 + t * 0.5), 0.012 - 0.9 * len * t, Math.sin(ang) * 0.04 * (0.35 + t * 0.65)));
        }
        cover.push({ g: ribbon(pts, 0.026, 0.015, { side: v(-Math.sin(ang), 0, Math.cos(ang)), radial: 8, taper: 0.45, root: 0.38, tone: [0.68, 1.08], jitter: 0.88 + 0.22 * rnd(), swell: 0.2 }) });
      }
      mesh(mergeGeos(cover), this.hairMat, parent);
    }
    const segs = 8;
    const segLen = 0.148;
    const radius = (k: number) => 0.029 - k * 0.0018;
    for (let k = 0; k < segs; k++) {
      const g = joint(parent, k === 0 ? -0.075 : 0, k === 0 ? -0.13 : -segLen, 0, "tail");
      const hair: { g: THREE.BufferGeometry; m?: THREE.Matrix4 }[] = [];
      const deco: { g: THREE.BufferGeometry; m?: THREE.Matrix4 }[] = [];
      if (braided) {
        const r = radius(k);
        const pts: THREE.Vector3[] = [];
        for (let j = 0; j <= 8; j++) pts.push(v(0, 0.008 - (j / 8) * (segLen + 0.014), 0));
        hair.push({ g: plait(pts, r, { turns: 2.3, phase: k * 2.3 * Math.PI * 2, radial: 7, tone: [0.74, 1.08], taper: radius(k + 1) / r }) });
        if (k % 2 === 1 || k === segs - 1) {
          deco.push({
            g: paintGeo(new THREE.TorusGeometry(r * 0.78, 0.0055, 7, 18), k === segs - 1 ? 0x3a281a : 0x3a281a, 0.9),
            m: new THREE.Matrix4().makeRotationX(Math.PI / 2).setPosition(0, -segLen * 0.5, 0),
          });
        }
        if (k === segs - 1) {
          for (let q = 0; q < 12; q++) {
            const a = (q / 12) * Math.PI * 2;
            const pts2: THREE.Vector3[] = [];
            const len = 0.08 + rnd() * 0.055;
            for (let j = 0; j <= 6; j++) {
              const t = j / 6;
              pts2.push(v(Math.cos(a) * 0.012 * (1 + t * 1.7), -segLen - 0.004 - t * len, Math.sin(a) * 0.012 * (1 + t * 1.7)));
            }
            hair.push({ g: ribbon(pts2, 0.008, 0.0032, { side: v(-Math.sin(a), 0, Math.cos(a)), radial: 6, taper: 0.05, tone: [0.9, 1.15] }) });
          }
        }
      } else {
        const last = k === segs - 1;
        const R = 0.038 + 0.072 * Math.pow(Math.sin(Math.PI * Math.min(1, ((k + 0.65) / segs) * 1.02)), 0.75);
        const N = last ? 28 : 22;
        for (let i = 0; i < N; i++) {
          const ang = i * 2.399 + k * 0.65;
          const rad = R * Math.sqrt((i + 0.5) / N);
          const x0 = Math.cos(ang) * rad * 0.88;
          const z0 = Math.sin(ang) * rad;
          const len = last ? 0.36 + 0.16 * rnd() : 0.32 + 0.08 * rnd();
          const ph = rnd() * 6.28;
          const wv = 0.005 + 0.009 * rnd() + k * 0.0014;
          const flare = 0.55 + 1.05 * (k / segs);
          const pts: THREE.Vector3[] = [];
          for (let j = 0; j <= 12; j++) {
            const t = j / 12;
            pts.push(
              v(
                x0 * (1 + 0.45 * t) - 0.012 * t * t * (last ? 3.2 : 1) + wv * Math.sin(t * Math.PI * 1.55 + ph) * t,
                -t * len,
                z0 * (1 + flare * t) + wv * 0.85 * Math.cos(t * Math.PI * 1.25 + ph) * t,
              ),
            );
          }
          const w = 0.022 + 0.014 * rnd();
          hair.push({
            g: ribbon(pts, w, w * 0.58, {
              side: v(-Math.sin(ang), 0, Math.cos(ang)),
              radial: 8,
              taper: last ? 0.04 : 0.22,
              root: 0.22,
              tone: [0.66, 1.16],
              jitter: 0.84 + 0.28 * rnd(),
              swell: 0.32,
              squareness: 2.05,
            }),
          });
        }
      }
      if (hair.length) mesh(mergeGeos(hair), this.hairMat, g);
      if (deco.length) mesh(mergeGeos(deco), this.decoMat, g);
      g.rotation.z = k === 0 ? -0.35 : braided ? 0.02 : 0.05;
      this.tail.push(g);
      parent = g;
    }
    if (ribboned) {
      const bowRoot = this.tail[1]!;
      const deco: { g: THREE.BufferGeometry; m?: THREE.Matrix4 }[] = [];
      for (const s of [-1, 1] as const) {
        const fm = s > 0 ? new THREE.Matrix4().makeTranslation(0.012, -0.03, 0.062) : new THREE.Matrix4().makeRotationY(Math.PI).setPosition(0.012, -0.03, -0.062);
        const col = RIBBON_COLS[s > 0 ? 0 : 1]!;
        for (const pt of this.bowParts(col, 2.0, 1.7)) deco.push({ g: pt.g, m: pt.m ? fm.clone().multiply(pt.m) : fm.clone() });
      }
      mesh(mergeGeos(deco), this.decoMat, bowRoot);
    }
  }

  setStyle(mane: ManeStyle, tail: TailStyle) {
    this.buildMane(mane);
    this.buildTail(tail);
    this.root.traverse((o) => {
      if ((o as THREE.Mesh).isMesh) o.castShadow = true;
    });
  }

  /** 0 clean … 1 muddy; also the show "fancy" gloss (soft Standard specular) */
  setCondition(dirt: number, shine: number) {
    const c = new THREE.Color(this.coat.body).lerp(new THREE.Color(0x6a5a44), dirt * 0.35);
    for (const m of [this.coatMat, this.coatPlain]) {
      m.color.copy(c);
      m.roughness = Math.max(0.88, 0.9 - shine * 0.06 + dirt * 0.12);
      m.metalness = 0;
    }
  }

  // ------------------------------------------------------------------ tack

  setTack(id: string | null) {
    this.tackId = id;
    this.clearGroup(this.tackGroup);
    this.clearGroup(this.reinsGroup);
    for (const l of this.legs) for (const c of [...l.mid.children]) if (c.name === "boot") l.mid.remove(c);
    for (const c of [...this.head.children]) if (c.name === "bridle") this.head.remove(c);
    for (const c of [...this.neck.children]) if (c.name === "bridle") this.neck.remove(c);
    this.reins = [];
    if (!id) return;
    const t = tackDef(id);
    if (t.style === "english") this.buildEnglish(t);
    else this.buildWestern(t);
    this.buildBridle(t);
    for (const l of this.legs) {
      const b = mesh(limb(0.2, smoothProfile([[0, 0.047], [0.4, 0.053], [1, 0.05]], 8), { radial: 32, flatten: 0.9 }), vinyl(t.boots, { rough: 0.6 }), l.mid);
      b.name = "boot";
      b.position.y = l.front ? -0.08 : -0.1;
    }
    this.root.traverse((o) => {
      if ((o as THREE.Mesh).isMesh) o.castShadow = true;
    });
  }

  private padTexture(t: TackDef) {
    return canvasTex(256, 256, (g) => {
      g.fillStyle = hex(t.pad);
      g.fillRect(0, 0, 256, 256);
      if (t.pattern === "quilt") {
        g.strokeStyle = "rgba(255,255,255,0.18)";
        g.lineWidth = 2;
        for (let k = -256; k < 512; k += 26) {
          g.beginPath();
          g.moveTo(k, 0);
          g.lineTo(k + 256, 256);
          g.moveTo(k + 256, 0);
          g.lineTo(k, 256);
          g.stroke();
        }
      } else if (t.pattern === "navajo") {
        const cols = [hex(t.padTrim), "#e8dcc0", "#2a2a2a", hex(t.padTrim)];
        for (let r = 0; r < 4; r++) {
          g.fillStyle = cols[r]!;
          g.fillRect(0, 30 + r * 52, 256, 12);
          for (let k = 0; k < 256; k += 32) {
            g.beginPath();
            g.moveTo(k, 60 + r * 52);
            g.lineTo(k + 16, 46 + r * 52);
            g.lineTo(k + 32, 60 + r * 52);
            g.fill();
          }
        }
      }
      g.strokeStyle = hex(t.padTrim);
      g.lineWidth = 14;
      g.strokeRect(0, 0, 256, 256);
    });
  }

  /** Rounded pad/saddle thickness: puffy in the middle, rolled down onto the coat at every border */
  private soft(base: (s: number, a: number) => number, aMax: (s: number) => number, floorS = 0) {
    return (s: number, a: number) => {
      const u = Math.min(1, Math.abs(a) / Math.max(0.001, aMax(s)));
      const edgeA = 1 - Math.pow(u, 3.2);
      const edgeS = floorS + (1 - floorS) * Math.pow(Math.sin(Math.PI * Math.min(1, Math.max(0, s))), 0.45);
      return 0.007 + Math.max(0, base(s, a) - 0.007) * edgeA * edgeS;
    };
  }

  private buildEnglish(t: TackDef) {
    const leather = vinyl(t.leather, { rough: 0.38, sheen: 0.2 });
    leather.side = THREE.DoubleSide;
    const padMat = new THREE.MeshStandardMaterial({ map: this.padTexture(t), roughness: 0.85, side: THREE.DoubleSide });
    const round = (s: number, base: number) => base * (0.7 + 0.3 * Math.pow(Math.sin(Math.PI * Math.min(1, Math.max(0, s * 1.15 - 0.07))), 0.7));
    const padA = (s: number) => round(s, 1.25);
    mesh(bodyShell(-0.2, 0.42, padA, this.soft(() => 0.024, padA)), padMat, this.tackGroup);
    // seat with raised pommel (front) + cantle (back)
    const seatA = (s: number) => 0.62 + 0.12 * Math.sin(Math.PI * s);
    mesh(
      bodyShell(-0.12, 0.3, seatA, this.soft((s) => 0.038 + 0.06 * Math.pow(Math.max(0, 1 - s * 4), 2) + 0.038 * Math.pow(Math.max(0, s * 4 - 3), 2), seatA, 0.85)),
      leather,
      this.tackGroup,
    );
    // flaps
    for (const sgn of [-1, 1]) {
      const flap = mesh(bodyShell(0.0, 0.3, () => 0.36, () => 0.03, 14, 14), leather, this.tackGroup);
      const pos = flap.geometry.attributes.position as THREE.BufferAttribute;
      const uv = flap.geometry.attributes.uv as THREE.BufferAttribute;
      const p = new THREE.Vector3();
      for (let k = 0; k < pos.count; k++) {
        const ux = uv.getX(k);
        const uy = uv.getY(k);
        const x = 0.3 - ux * 0.3;
        const a = sgn * (0.75 + uy * 0.7);
        const round2 = Math.pow(Math.sin(Math.PI * Math.min(1, Math.max(0, ux))), 0.45) * Math.pow(Math.sin(Math.PI * Math.min(1, Math.max(0, uy))), 0.45);
        bodyPoint(x, a, 0.009 + 0.02 * round2, p);
        pos.setXYZ(k, p.x, p.y, p.z);
      }
      flap.geometry.computeVertexNormals();
      // stirrup leather + iron
      const top = bodyPoint(0.2, sgn * 0.85, 0.04);
      const iron = new THREE.Vector3(0.27, 0.95, sgn * 0.27);
      this.strap(top, iron, 0.014, leather, this.tackGroup);
      const ir = mesh(new THREE.TorusGeometry(0.045, 0.0065, 10, 28), vinyl(0xc8c8cc, { rough: 0.2 }), this.tackGroup);
      ir.position.copy(iron).add(v(0, -0.04, 0));
      ir.scale.y = 1.12;
      ir.rotation.y = Math.PI / 2;
    }
    this.girth(0.36, leather);
    if (t.martingale) this.martingale(leather);
  }

  private buildWestern(t: TackDef) {
    const leather = vinyl(t.leather, { rough: 0.42, sheen: 0.2 });
    leather.side = THREE.DoubleSide;
    const padMat = new THREE.MeshStandardMaterial({ map: this.padTexture(t), roughness: 0.9, side: THREE.DoubleSide });
    const rnd = (s: number, base: number) => base * (0.78 + 0.22 * Math.pow(Math.sin(Math.PI * Math.min(1, Math.max(0, s))), 0.55));
    const padA = (s: number) => rnd(s, 1.3);
    mesh(bodyShell(-0.26, 0.42, padA, this.soft(() => 0.026, padA)), padMat, this.tackGroup);
    const skirtA = (s: number) => rnd(s, 1.05);
    mesh(bodyShell(-0.2, 0.36, skirtA, this.soft(() => 0.038, skirtA)), leather, this.tackGroup);
    const seatA = () => 0.6;
    mesh(
      bodyShell(-0.12, 0.3, seatA, this.soft((s) => 0.05 + 0.08 * Math.pow(Math.max(0, 1 - s * 4), 2) + 0.04 * Math.pow(Math.max(0, s * 4 - 3), 2), seatA, 0.85)),
      leather,
      this.tackGroup,
    );
    // horn: tapered stem + rounded cap
    const hornBase = bodyPoint(0.27, 0, 0.09);
    const horn = mesh(limb(0.08, smoothProfile([[0, 0.032], [0.5, 0.021], [1, 0.02]], 6), { radial: 20 }), leather, this.tackGroup);
    horn.position.copy(hornBase).add(v(0, 0.055, 0));
    const cap = mesh(new THREE.SphereGeometry(1, 22, 14), leather, this.tackGroup);
    cap.scale.set(0.042, 0.021, 0.042);
    cap.position.copy(hornBase).add(v(0, 0.065, 0));
    const wood = vinyl(0x8a5a32, { rough: 0.55 });
    for (const sgn of [-1, 1]) {
      const top = bodyPoint(0.16, sgn * 1.0, 0.045);
      const iron = new THREE.Vector3(0.24, 0.95, sgn * 0.28);
      this.strap(top, iron, 0.072, leather, this.tackGroup, 0.006);
      const st = mesh(new THREE.TorusGeometry(0.034, 0.0125, 10, 24), wood, this.tackGroup);
      st.position.copy(iron).add(v(0, -0.04, 0));
      st.scale.set(1, 1.15, 1.5);
      st.rotation.y = Math.PI / 2;
    }
    this.girth(0.34, leather);
    // breast collar
    const bc: Ring[] = [];
    for (let k = 0; k <= 12; k++) {
      const a = -1.25 + (k / 12) * 2.5;
      const x = 0.86 - Math.cos(a) * 0.06;
      const p = new THREE.Vector3(x - 0.04, 1.14 - Math.cos(a) * 0.02, Math.sin(a) * 0.19);
      bc.push({ c: p, rx: 0.024, ry: 0.0075 });
    }
    mesh(loft(bc, { radial: 14, side: v(0, 1, 0), subdiv: 3 }), leather, this.tackGroup);
  }

  private girth(x: number, mat: THREE.Material) {
    const pts: Ring[] = [];
    for (let k = 0; k <= 28; k++) {
      const a = Math.PI * 0.55 + (k / 28) * Math.PI * 0.9;
      pts.push({ c: bodyPoint(x, a, 0.01), rx: 0.034, ry: 0.0055 });
    }
    for (const s of [-1, 1]) {
      const p = pts.map((r) => ({ ...r, c: r.c.clone().setZ(r.c.z * s) }));
      mesh(loft(p, { radial: 14, side: v(1, 0, 0), subdiv: 3 }), mat, this.tackGroup);
    }
  }

  /** Flat lofted leather strap (radial 12, softly rounded edges) */
  private strap(a: THREE.Vector3, b: THREE.Vector3, w: number, mat: THREE.Material, parent: THREE.Object3D, thick = w * 0.2) {
    const dir = b.clone().sub(a);
    const side = Math.abs(dir.clone().normalize().x) > 0.85 ? v(0, 0, 1) : v(1, 0, 0);
    const rings: Ring[] = [];
    for (let k = 0; k <= 4; k++) {
      const t = k / 4;
      rings.push({ c: a.clone().lerp(b, t), rx: (w / 2) * (1 - 0.1 * Math.sin(Math.PI * t)), ry: thick, n: 2.6 });
    }
    return mesh(loft(rings, { radial: 12, side, subdiv: 1 }), mat, parent);
  }

  private martingale(mat: THREE.Material) {
    const girthBottom = bodyPoint(0.36, Math.PI, 0.01);
    const ring = new THREE.Vector3(0.86, 1.02, 0);
    this.strap(girthBottom, ring, 0.022, mat, this.tackGroup);
    const ns: Ring[] = [];
    const c0 = v(0.8, 1.3, 0);
    for (let k = 0; k <= 32; k++) {
      const a = (k / 32) * Math.PI * 2;
      ns.push({ c: v(c0.x - 0.8 * Math.cos(a) * 0.235, c0.y + 0.6 * Math.cos(a) * 0.235, Math.sin(a) * 0.15), rx: 0.015, ry: 0.0045 });
    }
    mesh(loft(ns, { radial: 12, side: v(0.6, 0.8, 0), subdiv: 3, capStart: false, capEnd: false }), mat, this.tackGroup);
    const r = mesh(new THREE.TorusGeometry(0.018, 0.004, 8, 18), vinyl(0xc8c8cc, { rough: 0.2 }), this.tackGroup);
    r.position.copy(ring);
  }

  private buildBridle(t: TackDef) {
    const leather = vinyl(t.leather, { rough: 0.4 });
    leather.side = THREE.DoubleSide;
    const g = new THREE.Group();
    g.name = "bridle";
    this.head.add(g);
    const band = (x: number, w: number, off = 0.006) => {
      const h = headAt(x);
      const rings: Ring[] = [
        { c: v(x - w / 2, h.cy, 0), rx: h.rx + off, ry: h.ry + off, sag: h.sag },
        { c: v(x + w / 2, h.cy, 0), rx: h.rx + off, ry: h.ry + off, sag: h.sag },
      ];
      return mesh(loft(rings, { radial: 40, side: v(0, 0, 1), subdiv: 1, capStart: false, capEnd: false }), leather, g);
    };
    band(-0.03, 0.025, 0.014);
    band(0.38, 0.03, 0.008);
    const bb: Ring[] = [];
    for (let k = 0; k <= 12; k++) {
      const a = -1.2 + (k / 12) * 2.4;
      bb.push({ c: v(0.03, 0.062 + Math.cos(a) * 0.05, Math.sin(a) * 0.088), rx: 0.011, ry: 0.0035 });
    }
    mesh(loft(bb, { radial: 12, side: v(1, 0, 0), subdiv: 3 }), leather, g);
    for (const s of [-1, 1]) {
      const a = v(-0.03, 0.0, s * 0.084);
      const b = v(0.47, -0.035, s * 0.062);
      this.strap(a, b, 0.015, leather, g);
      const ring = mesh(new THREE.TorusGeometry(0.02, 0.0042, 8, 22), vinyl(0xc8c8cc, { rough: 0.2 }), g);
      ring.position.copy(b);
    }
    // reins: sagging segments each side, re-aimed every frame
    const reinMat = vinyl(t.leather, { rough: 0.45 });
    for (const anchor of [this.bitL, this.bitR]) {
      const segs = [0, 1, 2].map(() => {
        const m = new THREE.Mesh(new THREE.CylinderGeometry(0.0055, 0.0055, 1, 10), reinMat);
        m.castShadow = true;
        this.reinsGroup.add(m);
        return m;
      });
      this.reins.push({ a: anchor, seg: segs });
    }
  }

  // ------------------------------------------------------------------ animation

  private legPose(l: Leg, u: number, s: GaitSpec, fi: number) {
    const A = l.front ? s.aF : s.aH;
    const K = l.front ? s.kF : s.kH;
    let up: number;
    let mid: number;
    let fet: number;
    const stance = u < s.duty;
    if (stance) {
      const k = u / s.duty;
      up = A - 2 * A * k;
      mid = l.front ? -0.04 : 0.05 * Math.sin(Math.PI * k);
      fet = 0.22 * Math.sin(Math.PI * k) * (A > 0.2 ? 1 : 0.5);
    } else {
      const k = (u - s.duty) / (1 - s.duty);
      up = -A + 2 * A * smooth(k);
      const flex = Math.sin(Math.PI * Math.pow(k, 0.85));
      mid = l.front ? -K * flex : K * 0.8 * flex;
      fet = -(l.front ? 0.9 : 0.7) * Math.sin(Math.PI * Math.min(1, k * 1.15));
    }
    if (stance && !l.inStance && this.onFootfall) this.onFootfall(fi, l.front);
    l.inStance = stance;
    return { up, mid, fet, stance };
  }

  update(dt: number, d: HorseDrive) {
    this.t += dt;
    const t = this.t;
    const ease = (o: THREE.Object3D, key: "x" | "y" | "z", target: number, k = 14) => {
      o.rotation[key] += (target - o.rotation[key]) * Math.min(1, dt * k);
    };
    const key = `${d.gait}|${d.lead}|${d.move}`;
    if (key !== this.animKey) {
      const next = gaitSpec(d.gait, d.lead, d.move);
      // Keep LF foot phase continuous when footfall offsets jump (canter↔trot etc.)
      this.phase = (this.phase + this.animSpec.off[0]! - next.off[0]! + 1) % 1;
      this.animFrom = copySpec(this.animSpec);
      this.animTo = next;
      this.animBlend = 0;
      this.animKey = key;
    }
    // ~0.3s ease between gait / dressage specs — kills hitchy offset snaps
    this.animBlend = Math.min(1, this.animBlend + dt / 0.3);
    this.animSpec = this.animBlend >= 1 ? copySpec(this.animTo) : lerpSpec(this.animFrom, this.animTo, this.animBlend);
    const s = this.animSpec;
    const blending = this.animBlend < 0.999;
    const legK = blending ? 11 : 15;
    const moving = d.gait !== "halt" || d.move === "piaffe" || d.move === "pirouette";
    let bodyY = 0;
    let pitch = 0;
    if (d.jumpT >= 0) {
      const j = d.jumpT;
      const take = j < 0.3;
      const land = j > 0.68;
      const poses = this.legs.map((l) => {
        if (l.front) {
          if (take) return { up: 0.6 + j * 2, mid: -1.6 - j * 2, fet: -0.6 };
          if (land) return { up: 0.35 - (j - 0.68) * 0.6, mid: -0.1, fet: 0.1 };
          return { up: 1.15, mid: -2.25, fet: -0.9 };
        }
        if (take) return { up: -0.35, mid: 0.25, fet: 0.2 };
        if (land) return { up: 0.5, mid: 0.9, fet: -0.5 };
        return { up: -0.75, mid: 0.2, fet: -0.2 };
      });
      this.legs.forEach((l, i) => {
        const p = poses[i]!;
        ease(l.upper, "z", l.rest + p.up, 14);
        ease(l.mid, "z", l.midRest + p.mid, 14);
        ease(l.fet, "z", p.fet, 14);
        l.inStance = false;
      });
      pitch = take ? 0.38 * (j / 0.3) : land ? -0.28 * Math.sin(((j - 0.68) / 0.32) * Math.PI) : 0.38 - ((j - 0.3) / 0.38) * 0.55;
      bodyY = take ? 0.05 : 0;
      ease(this.neck, "z", take ? -0.25 : land ? 0.15 : -0.35, 10);
    } else if (moving) {
      const cad = s.freq * (d.gait === "halt" ? 1 : Math.min(1.2, Math.max(0.82, 0.88 + d.speed * 0.018)));
      this.phase = (this.phase + cad * dt) % 1;
      this.gaitPhase = this.phase;
      let drop = 0;
      let stanceN = 0;
      this.legs.forEach((l, i) => {
        const u = (this.phase + s.off[i]! + 1) % 1;
        const p = this.legPose(l, u, s, i);
        ease(l.upper, "z", l.rest + p.up, legK);
        ease(l.mid, "z", l.midRest + p.mid, legK);
        ease(l.fet, "z", p.fet, legK);
        if (p.stance) {
          drop += l.len * (1 - Math.cos(p.up));
          stanceN++;
        }
      });
      bodyY = -(stanceN ? drop / stanceN : 0);
      const ph = this.phase * Math.PI * 2;
      const dressTrot = d.move === "passage" || d.move === "piaffe";
      if (d.gait === "trot" || dressTrot) bodyY += s.lift * Math.max(0, Math.cos(ph * 2));
      else if (d.gait === "canter" || d.gait === "gallop" || d.move === "pirouette") {
        bodyY += s.lift * Math.max(0, Math.sin(ph - 0.6));
        pitch = Math.sin(ph + 0.4) * s.pitch;
      } else bodyY += s.lift * Math.cos(ph * 2);
      // head nod (walk/canter) and steady frame (trot)
      const nod = Math.sin(ph * (d.gait === "walk" ? 2 : 1) + 0.6) * s.nod;
      const collect = d.move === "none" ? 0 : 0.18;
      ease(this.neck, "z", (d.gait === "gallop" ? -0.28 : d.gait === "canter" || d.move === "pirouette" ? -0.12 : -0.05) + nod + collect, blending ? 8 : 11);
      ease(this.head, "z", -0.92 + (d.move === "none" ? 0 : -0.25) - nod * 0.4, blending ? 8 : 11);
    } else {
      // halt: settle square, idle life
      this.legs.forEach((l) => {
        ease(l.upper, "z", l.rest, 6);
        ease(l.mid, "z", l.midRest, 6);
        ease(l.fet, "z", 0, 6);
        l.inStance = true;
      });
      // resting a hind leg now and then
      const rest = Math.sin(t * 0.13) > 0.6 ? 1 : 0;
      const rh = this.legs[3]!;
      ease(rh.mid, "z", rh.midRest + rest * 0.25, 3);
      ease(rh.fet, "z", -rest * 0.35, 3);
      this.grazeK += ((d.graze ? 1 : 0) - this.grazeK) * Math.min(1, dt * 1.6);
      ease(this.neck, "z", -0.02 + Math.sin(t * 0.7) * 0.02 - this.grazeK * 1.15, 6);
      ease(this.head, "z", -0.92 - this.grazeK * 0.35 + Math.sin(t * 0.9) * 0.03, 6);
      bodyY = Math.sin(t * 1.5) * 0.003;
    }
    if (d.swim) {
      bodyY -= 0.0;
      pitch += 0.12;
    }
    this.body.position.y += (bodyY - this.body.position.y) * Math.min(1, dt * (blending ? 12 : 16));
    ease(this.body, "z", pitch, blending ? 7 : 10);
    ease(this.body, "x", -d.turn * (d.gait === "halt" ? 0 : d.gait === "walk" ? 0.03 : 0.1), 6);
    ease(this.neck, "y", d.turn * 0.35, 6);
    // ears: forward when moving, flick at rest
    this.ears.forEach((e, i) => {
      const flick = Math.sin(t * 0.9 + i * 2.1) > 0.94 ? -0.6 : 0;
      ease(e, "x", (i ? -1 : 1) * (moving ? 0.05 : 0.15 + flick * 0.5), 8);
      ease(e, "z", moving ? 0.35 : 0.2 + flick, 8);
    });
    // blink
    this.blinkT -= dt;
    const closing = this.blinkT < 0.12;
    this.blinkK += ((closing ? 1 : 0) - this.blinkK) * Math.min(1, dt * 32);
    for (const l of this.lids) {
      l.up.rotation.x = -l.s * (1.0 - this.blinkK * 1.1);
      l.lo.rotation.x = l.s * (1.15 - this.blinkK * 0.3);
    }
    if (this.blinkT < 0) this.blinkT = 2.5 + Math.random() * 4;
    // tail — ease only (no hard high-freq flicks that read as jitter)
    const gallop = d.gait === "gallop" || d.gait === "canter";
    this.tail.forEach((g, i) => {
      if (i === 0) {
        ease(g, "z", d.gait === "gallop" ? -0.75 : d.gait === "canter" ? -0.45 : moving ? -0.18 : 0.0, 5);
        return;
      }
      const swish =
        Math.sin(t * (moving ? 2.2 : 1.2) - i * 0.6) * (moving ? 0.06 : 0.09) +
        Math.sin(t * 0.55 - i * 0.4) * (moving ? 0.025 : 0.04);
      ease(g, "x", swish, 7);
      ease(g, "z", (gallop ? -0.05 : -0.03) - (i === 1 ? 0.1 : 0), 6);
    });
    // mane sway — ease into targets (was hard-assigning rotation.x → pop on gait phase jumps)
    const sway = moving ? Math.sin(this.phase * Math.PI * 2) * (gallop ? 0.14 : 0.06) : Math.sin(t * 1.1) * 0.025;
    const stream = d.gait === "gallop" ? -0.14 : d.gait === "canter" ? -0.08 : 0;
    this.mane.forEach((m, i) => {
      ease(m, "x", sway * (0.35 + (i % 3) * 0.15), 8);
      ease(m, "z", stream, 5);
    });
    if (this.forelock) ease(this.forelock, "x", sway * 0.3, 8);
    this.updateReins();
  }

  private tmpA = new THREE.Vector3();
  private tmpB = new THREE.Vector3();
  private tmpM = new THREE.Vector3();
  private updateReins() {
    if (!this.reins.length) return;
    this.root.updateMatrixWorld(true);
    const inv = this.root.matrixWorld.clone().invert();
    for (const [i, r] of this.reins.entries()) {
      r.a.getWorldPosition(this.tmpA);
      if (this.handTarget) this.tmpB.copy(this.handTarget).add(v(0, 0, i ? 0.04 : -0.04));
      else {
        // looped over the neck in front of the withers
        this.tmpB.set(0.62, 1.48, i ? 0.08 : -0.08);
        this.tmpB.applyMatrix4(this.body.matrixWorld);
      }
      this.tmpA.applyMatrix4(inv);
      this.tmpB.applyMatrix4(inv);
      const sag = this.handTarget ? 0.04 : 0.12;
      const pts = [0, 0.33, 0.66, 1].map((k) => {
        const p = this.tmpM.copy(this.tmpA).lerp(this.tmpB, k).clone();
        p.y -= Math.sin(Math.PI * k) * sag;
        return p;
      });
      r.seg.forEach((m, k) => {
        const a = pts[k]!;
        const b = pts[k + 1]!;
        const len = a.distanceTo(b);
        m.position.copy(a).add(b).multiplyScalar(0.5);
        m.scale.set(1, Math.max(0.001, len), 1);
        m.quaternion.setFromUnitVectors(v(0, 1, 0), b.clone().sub(a).normalize());
      });
    }
  }

  get tack() {
    return this.tackId;
  }

  dispose() {
    this.root.traverse((o) => {
      const m = o as THREE.Mesh;
      if (m.isMesh) m.geometry.dispose();
    });
  }
}
