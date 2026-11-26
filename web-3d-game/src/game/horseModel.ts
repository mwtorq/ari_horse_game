import * as THREE from "three";
import {
  canvasTex,
  coatMaterial,
  hairMaterial,
  hex,
  joint,
  limb,
  loft,
  mesh,
  strand,
  v,
  vinyl,
  type Ring,
} from "./dollKit.ts";
import { breedShape, coatDef, tackDef, type CoatDef, type TackDef } from "./systems/appearance.ts";
import type { ManeStyle, TailStyle } from "./systems/types.ts";

/**
 * Slender Barbie-polished Morgan: lofted body, multi-strand mane/tail, soft satin coat.
 * Faces +X, root at ground contact (hooves at y = 0 when standing square).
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

/** Body cross-sections: x, center y, half-width, half-height, belly sag — denser for smooth Barbie silhouette */
const BODY: [number, number, number, number, number][] = [
  [0.92, 1.12, 0.04, 0.07, 0],
  [0.86, 1.135, 0.1, 0.16, 0],
  [0.8, 1.15, 0.135, 0.24, 0.005],
  [0.72, 1.16, 0.155, 0.285, 0.012],
  [0.6, 1.175, 0.168, 0.308, 0.02],
  [0.46, 1.175, 0.178, 0.305, 0.028],
  [0.3, 1.17, 0.185, 0.298, 0.035],
  [0.12, 1.16, 0.19, 0.285, 0.042],
  [-0.06, 1.165, 0.19, 0.27, 0.038],
  [-0.24, 1.18, 0.186, 0.265, 0.022],
  [-0.4, 1.195, 0.184, 0.275, 0.008],
  [-0.54, 1.2, 0.178, 0.278, 0.0],
  [-0.66, 1.185, 0.16, 0.255, -0.008],
  [-0.76, 1.155, 0.125, 0.2, -0.004],
  [-0.84, 1.13, 0.08, 0.13, 0],
  [-0.88, 1.115, 0.04, 0.07, 0],
];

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
function bodyShell(x0: number, x1: number, aMax: (s: number) => number, off: (s: number, a: number) => number, segX = 16, segA = 20) {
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

/** Head cross-sections in head-local space (head axis = +X, top line ≈ y 0.1) */
const HEAD: [number, number, number, number][] = [
  // x, rx, ry, sag — refined Barbie muzzle, no boxy snout
  [-0.08, 0.065, 0.095, 0.028],
  [-0.01, 0.08, 0.11, 0.04],
  [0.06, 0.09, 0.118, 0.048],
  [0.14, 0.086, 0.102, 0.028],
  [0.22, 0.074, 0.088, 0.012],
  [0.3, 0.062, 0.076, 0.004],
  [0.38, 0.054, 0.068, 0.0],
  [0.46, 0.052, 0.064, 0.002],
  [0.52, 0.056, 0.064, 0.004],
  [0.57, 0.048, 0.054, 0.0],
  [0.61, 0.022, 0.028, 0.0],
];
function headAt(x: number) {
  for (let i = 0; i < HEAD.length - 1; i++) {
    const a = HEAD[i]!;
    const b = HEAD[i + 1]!;
    if (x >= a[0] && x <= b[0]) {
      const t = (x - a[0]) / (b[0] - a[0]);
      const rx = a[1] + (b[1] - a[1]) * t;
      const ry = a[2] + (b[2] - a[2]) * t;
      const top = x < 0.32 ? 0.1 : 0.1 - (x - 0.32) * 0.12;
      return { rx, ry, cy: top - ry, sag: a[3] + (b[3] - a[3]) * t };
    }
  }
  return { rx: 0.02, ry: 0.03, cy: 0.05, sag: 0 };
}

type GaitSpec = { freq: number; duty: number; aF: number; aH: number; kF: number; kH: number; off: [number, number, number, number]; lift: number; pitch: number; nod: number };

/** Leg order: LF, RF, LH, RH */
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
      s = { freq: 0, duty: 1, aF: 0, aH: 0, kF: 0, kH: 0, off: [0, 0, 0, 0], lift: 0, pitch: 0, nod: 0 };
  }
  if (move === "collected" && g !== "halt") {
    s.aF *= 0.7;
    s.aH *= 0.7;
    s.kF *= 1.25;
    s.kH *= 1.2;
    s.freq *= 0.9;
  } else if (move === "passage") {
    s = { freq: 1.0, duty: 0.34, aF: 0.2, aH: 0.16, kF: 1.95, kH: 1.3, off: [0.0, 0.5, 0.5, 0.0], lift: 0.07, pitch: 0.01, nod: 0.02 };
  } else if (move === "piaffe") {
    s = { freq: 1.12, duty: 0.42, aF: 0.06, aH: 0.05, kF: 1.85, kH: 1.25, off: [0.0, 0.5, 0.5, 0.0], lift: 0.04, pitch: -0.03, nod: 0.015 };
  } else if (move === "pirouette") {
    s.aF = 0.22;
    s.aH = 0.08;
    s.freq = 1.45;
    s.kF *= 1.2;
  }
  return s;
}

const smooth = (t: number) => t * t * (3 - 2 * t);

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
  private neckRings: Ring[] = [];
  private tail: THREE.Group[] = [];
  private mane: THREE.Group[] = [];
  private ears: THREE.Group[] = [];
  private eyes: THREE.Mesh[] = [];
  private coatMat!: THREE.MeshStandardMaterial;
  private coatPlain!: THREE.MeshStandardMaterial;
  private pointsMat!: THREE.MeshStandardMaterial;
  private sockMat!: THREE.MeshStandardMaterial;
  private hoofMat!: THREE.MeshStandardMaterial;
  private hairMat!: THREE.MeshStandardMaterial;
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

  constructor(coatId: string, breed = "morgan", tack: string | null = null) {
    this.coat = coatDef(coatId);
    this.breed = breed;
    const shape = breedShape(breed);
    this.root.add(this.body);
    this.root.scale.setScalar(shape.height);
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

  private buildMaterials() {
    const c = this.coat;
    this.coatMat = coatMaterial(c.body);
    this.coatPlain = this.coatMat.clone();
    this.coatPlain.vertexColors = false;
    this.pointsMat = this.coatPlain.clone();
    this.pointsMat.color.set(c.points ?? c.body);
    this.sockMat = this.coatPlain.clone();
    this.sockMat.color.set(0xf6f2ea);
    this.hoofMat = new THREE.MeshStandardMaterial({ color: c.hoof, roughness: 0.55, metalness: 0.05 });
    this.hairMat = hairMaterial(c.mane);
  }

  private shadeFn(p: THREE.Vector3, a: number) {
    const c = this.coat;
    let v0 = a < 0 ? 0.95 : 0.84 + 0.16 * (Math.sin(a) * 0.5 + 0.5);
    if (c.dapple) {
      const n = Math.sin(p.x * 31) * Math.sin(p.y * 29 + 1.3) * Math.sin(p.z * 37 + 0.7);
      if (n > 0.18) v0 *= 1.14;
      if (p.y < 1.0 || p.x > 0.7) v0 *= 0.9;
    }
    return v0;
  }

  private buildBody() {
    const rings: Ring[] = BODY.map(([x, cy, rx, ry, sag]) => ({ c: v(x, cy, 0), rx, ry, sag, n: 2.05 }));
    const g = loft(rings, {
      radial: 52,
      side: v(0, 0, 1),
      subdiv: 6,
      shade: (_i, a, p) => this.shadeFn(p, a),
    });
    mesh(g, this.coatMat, this.coatGroup);
    // soft shoulder / haunch / barrel blend masses so limbs read as continuous skin
    for (const [x, y, z, sx, sy, sz] of [
      [0.55, 1.12, -0.14, 0.14, 0.16, 0.1],
      [0.55, 1.12, 0.14, 0.14, 0.16, 0.1],
      [0.42, 1.05, -0.16, 0.11, 0.12, 0.08],
      [0.42, 1.05, 0.16, 0.11, 0.12, 0.08],
      [-0.52, 1.18, -0.15, 0.16, 0.18, 0.12],
      [-0.52, 1.18, 0.15, 0.16, 0.18, 0.12],
      [-0.38, 1.08, -0.17, 0.12, 0.14, 0.09],
      [-0.38, 1.08, 0.17, 0.12, 0.14, 0.09],
      [0.08, 0.98, 0, 0.2, 0.1, 0.18],
    ] as [number, number, number, number, number, number][]) {
      const mass = mesh(new THREE.SphereGeometry(1, 32, 24), this.coatPlain, this.coatGroup);
      mass.scale.set(sx, sy, sz);
      mass.position.set(x, y, z);
    }
    if (this.coat.paint) {
      const white = this.sockMat.clone();
      white.side = THREE.DoubleSide;
      for (const [x0, x1, a0, a1] of [
        [0.35, -0.15, 0.9, 2.4],
        [-0.3, -0.7, 1.2, 2.6],
      ] as [number, number, number, number][]) {
        for (const s of [-1, 1]) {
          const patch = mesh(bodyShell(x0, x1, () => 1, () => 0.004, 10, 10), white, this.coatGroup);
          // re-seat the shell around the patch's own center angle
          const pos = patch.geometry.attributes.position as THREE.BufferAttribute;
          const pnt = new THREE.Vector3();
          for (let k = 0; k < pos.count; k++) {
            const uvA = (patch.geometry.attributes.uv as THREE.BufferAttribute).getY(k);
            const sx = (patch.geometry.attributes.uv as THREE.BufferAttribute).getX(k);
            const x = x0 + (x1 - x0) * (1 - sx);
            const half = (a1 - a0) * 0.5 * Math.sin(Math.PI * (0.1 + 0.8 * (1 - sx)));
            const a = s * ((a0 + a1) / 2 + (uvA * 2 - 1) * half);
            bodyPoint(x, a, 0.004, pnt);
            pos.setXYZ(k, pnt.x, pnt.y, pnt.z);
          }
          patch.geometry.computeVertexNormals();
        }
      }
    }
  }

  private buildLegs() {
    const c = this.coat;
    const defs: [number, number, number, boolean, boolean][] = [
      [0.53, 1.0, -0.105, true, true],
      [0.53, 1.0, 0.105, true, false],
      [-0.55, 1.05, -0.105, false, true],
      [-0.55, 1.05, 0.105, false, false],
    ];
    defs.forEach(([x, y, z, front, left], i) => {
      const upper = joint(this.body, x, y, z, `leg${i}`);
      const sock = c.socks[i]!;
      const lowerMat = sock ? this.sockMat : this.pointsMat;
      let len: number;
      let mid: THREE.Group;
      let rest = 0;
      let midRest = 0;
      // soft stump blend into body so the leg doesn't look bolted on
      const stump = mesh(new THREE.SphereGeometry(front ? 0.095 : 0.11, 22, 16), this.coatPlain, upper);
      stump.scale.set(1.05, 0.7, 0.85);
      stump.position.y = 0.02;
      if (front) {
        mesh(
          limb(0.53, [[0, 0.098], [0.18, 0.086], [0.55, 0.058], [0.85, 0.05], [1, 0.046]], { radial: 26, flatten: 0.82 }),
          this.coatPlain,
          upper,
        );
        if (c.points !== null)
          mesh(limb(0.2, [[0, 0.049], [1, 0.043]], { radial: 22, flatten: 0.86 }), this.pointsMat, upper).position.y = -0.3;
        mid = joint(upper, 0, -0.5, 0, "knee");
        const knee = mesh(new THREE.SphereGeometry(0.046, 20, 16), c.points !== null ? this.pointsMat : this.coatPlain, mid);
        knee.scale.set(1.0, 1.15, 0.88);
        mesh(
          limb(0.35, [[0, 0.044], [0.45, 0.036], [1, 0.037]], { radial: 22, flatten: 0.86 }),
          c.points !== null ? this.pointsMat : this.coatPlain,
          mid,
        ).position.y = 0.02;
        len = 1.0;
      } else {
        rest = -0.255;
        midRest = 0.255;
        upper.rotation.z = rest;
        mesh(
          limb(0.52, [[0, 0.12], [0.2, 0.098], [0.6, 0.058], [0.88, 0.048], [1, 0.045]], { radial: 26, flatten: 0.78 }),
          this.coatPlain,
          upper,
        );
        mid = joint(upper, 0, -0.517, 0, "hock");
        mid.rotation.z = midRest;
        const hock = mesh(new THREE.SphereGeometry(0.048, 20, 16), c.points !== null ? this.pointsMat : this.coatPlain, mid);
        hock.scale.set(1.08, 1.08, 0.82);
        const point = mesh(new THREE.SphereGeometry(0.032, 16, 14), c.points !== null ? this.pointsMat : this.coatPlain, mid);
        point.position.set(-0.04, 0.02, 0);
        mesh(
          limb(0.4, [[0, 0.046], [0.45, 0.037], [1, 0.038]], { radial: 22, flatten: 0.86 }),
          c.points !== null ? this.pointsMat : this.coatPlain,
          mid,
        ).position.y = 0.02;
        len = 1.05;
      }
      const fetY = front ? -0.33 : -0.38;
      if (sock) {
        const s = mesh(limb(0.16, [[0, 0.039], [1, 0.041]], { radial: 20, flatten: 0.88 }), this.sockMat, mid);
        s.position.y = fetY + 0.16;
      }
      const fet = joint(mid, 0, fetY, 0, "fetlock");
      const fb = mesh(new THREE.SphereGeometry(0.042, 18, 14), lowerMat, fet);
      fb.scale.set(1.05, 1.0, 0.9);
      const pastern = mesh(limb(0.095, [[0, 0.036], [1, 0.039]], { radial: 18, flatten: 0.9 }), lowerMat, fet);
      pastern.rotation.z = 0.32;
      const hoof = mesh(new THREE.CylinderGeometry(0.046, 0.058, 0.08, 28), this.hoofMat, fet);
      hoof.position.set(0.03, -0.13, 0);
      hoof.rotation.z = 0.05;
      // soft coronet feathering (small ribbon tufts, not a hard torus block)
      for (let k = 0; k < 5; k++) {
        const a = (k / 5) * Math.PI * 2;
        const tuft = mesh(strand(0.05, 0.012, { radial: 14, flatten: 0.55, wave: 0.008 }), lowerMat, fet);
        tuft.position.set(0.03 + Math.cos(a) * 0.02, -0.08, Math.sin(a) * 0.028);
        tuft.rotation.set(0.9, a, 0.15);
      }
      this.legs.push({ upper, mid, fet, front, left, rest, midRest, len, inStance: true });
    });
  }

  private buildNeckHead() {
    const shape = breedShape(this.breed);
    const crest = shape.crest;
    const nl = shape.neck;
    const neckRings: Ring[] = [
      { c: v(-0.12, -0.1, 0), rx: 0.185, ry: 0.29 },
      { c: v(-0.02, 0.02 * nl, 0), rx: 0.16, ry: 0.255 },
      { c: v(0.08, 0.14 * nl, 0), rx: 0.132, ry: 0.22 * (0.92 + crest * 0.08) },
      { c: v(0.18, 0.28 * nl, 0), rx: 0.11, ry: 0.178 * (0.9 + crest * 0.1) },
      { c: v(0.28, 0.42 * nl, 0), rx: 0.09, ry: 0.14 },
      { c: v(0.36, 0.54 * nl, 0), rx: 0.078, ry: 0.112 },
      { c: v(0.42, 0.62 * nl, 0), rx: 0.07, ry: 0.095 },
      { c: v(0.48, 0.68 * nl, 0), rx: 0.064, ry: 0.082 },
    ];
    this.neckRings = neckRings;
    mesh(
      loft(neckRings, {
        radial: 44,
        side: v(0, 0, 1),
        subdiv: 6,
        shade: (_i, a, p) => this.shadeFn(p, a) * (a > Math.PI ? 0.96 : 1),
      }),
      this.coatMat,
      this.neck,
    );
    this.head.position.set(0.44, 0.64 * nl, 0);
    this.head.rotation.z = -0.92;
    const headRings: Ring[] = HEAD.map(([x]) => {
      const h = headAt(Math.min(0.61, Math.max(-0.08, x)));
      return { c: v(x, h.cy, 0), rx: h.rx, ry: h.ry, sag: h.sag, n: 2.1 };
    });
    mesh(
      loft(headRings, {
        radial: 40,
        side: v(0, 0, 1),
        subdiv: 6,
        shade: (_i, a, p) => (p.x > 0.45 ? 0.9 : 1) * (a < 0 ? 1 : 0.92 + 0.08 * Math.sin(a)),
      }),
      this.coatMat,
      this.head,
    );
    for (const s of [-1, 1]) {
      const jowl = mesh(new THREE.SphereGeometry(1, 28, 20), this.coatPlain, this.head);
      jowl.scale.set(0.088, 0.088, 0.032);
      jowl.position.set(0.06, -0.035, s * 0.07);
    }
    // soft muzzle pad so the nose reads round, not cut off
    const muzzlePad = mesh(new THREE.SphereGeometry(1, 28, 20), this.coatPlain, this.head);
    muzzlePad.scale.set(0.055, 0.048, 0.07);
    muzzlePad.position.set(0.56, 0.01, 0);
    // soft glossy eyes (Standard + low roughness — no clearcoat plastic)
    const eyeMat = new THREE.MeshStandardMaterial({ color: 0x1a120e, roughness: 0.18, metalness: 0.15 });
    const glint = new THREE.MeshBasicMaterial({ color: 0xffffff });
    const lidMat = new THREE.MeshStandardMaterial({ color: 0x141010, roughness: 0.65 });
    for (const s of [-1, 1]) {
      const e = mesh(new THREE.SphereGeometry(0.032, 22, 16), eyeMat, this.head);
      e.scale.set(1.15, 0.95, 0.75);
      e.position.set(0.16, 0.045, s * 0.074);
      this.eyes.push(e);
      const gl = mesh(new THREE.SphereGeometry(0.006, 10, 8), glint, e);
      gl.position.set(0.012, 0.012, s * 0.02);
      const lid = mesh(new THREE.TorusGeometry(0.032, 0.0045, 8, 22, Math.PI), lidMat, e);
      lid.rotation.set(s * 0.25, 0, 0);
      lid.position.set(0, 0.002, s * 0.004);
    }
    for (const s of [-1, 1]) {
      const ear = joint(this.head, -0.02, 0.085, s * 0.05, "ear");
      const shell = mesh(limb(0.14, [[0, 0.032], [0.35, 0.034], [0.7, 0.022], [1, 0.004]], { radial: 26, flatten: 0.52 }), this.coatPlain, ear);
      shell.rotation.z = Math.PI;
      shell.rotation.x = -s * 0.25;
      const rim = mesh(new THREE.SphereGeometry(0.028, 20, 14), this.coatPlain, ear);
      rim.scale.set(0.55, 0.7, 0.35);
      rim.position.set(0.01, -0.01, 0);
      const inner = mesh(
        limb(0.11, [[0, 0.02], [1, 0.003]], { radial: 22, flatten: 0.38 }),
        new THREE.MeshStandardMaterial({ color: 0x2a1e1a, roughness: 0.9 }),
        ear,
      );
      inner.rotation.z = Math.PI;
      inner.rotation.x = -s * 0.25;
      inner.position.x = 0.012;
      ear.rotation.z = 0.25;
      this.ears.push(ear);
    }
    // nostrils + mouth
    const dark = new THREE.MeshStandardMaterial({ color: 0x1a1210, roughness: 0.7 });
    for (const s of [-1, 1]) {
      const n = mesh(new THREE.SphereGeometry(0.014, 10, 8), dark, this.head);
      n.scale.set(0.7, 1.2, 0.5);
      n.position.set(0.565, 0.025, s * 0.036);
    }
    const mouth = mesh(new THREE.TorusGeometry(0.04, 0.003, 4, 14, Math.PI * 0.8), dark, this.head);
    mouth.position.set(0.53, -0.03, 0);
    mouth.rotation.set(Math.PI / 2, 0, Math.PI * 0.6);
    // face marking
    const white = this.sockMat;
    const f = this.coat.face;
    if (f !== "none") {
      const pts: Ring[] = [];
      const xs = f === "star" ? [0.1, 0.15, 0.2] : f === "snip" ? [0.5, 0.54, 0.57] : f === "stripe" ? [0.12, 0.25, 0.38, 0.5] : [0.08, 0.2, 0.34, 0.46, 0.55, 0.585];
      for (const x of xs) {
        const h = headAt(x);
        const w = f === "star" ? 0.024 + (x === 0.15 ? 0.008 : 0) : f === "stripe" ? 0.012 : x > 0.5 ? 0.03 : 0.022;
        pts.push({ c: v(x, h.cy + h.ry + 0.0015, 0), rx: w, ry: 0.003 });
      }
      mesh(loft(pts, { radial: 16, side: v(0, 0, 1), subdiv: 3 }), white, this.head);
    }
    // forelock + mane
    this.buildMane("natural");
    // bit anchor (mouth corners)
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

  buildMane(style: ManeStyle) {
    for (const m of this.mane) m.parent?.remove(m);
    this.mane = [];
    const crestPts: THREE.Vector3[] = [];
    const nr = this.neckRings;
    const N = 20;
    for (let k = 0; k <= N; k++) {
      const f = 0.12 + (k / N) * (nr.length - 1.15);
      const i = Math.min(nr.length - 2, Math.floor(f));
      const t = f - i;
      const a = nr[i]!;
      const b = nr[i + 1]!;
      const c = a.c.clone().lerp(b.c, t);
      const ry = a.ry + (b.ry - a.ry) * t;
      const tan = b.c.clone().sub(a.c).normalize();
      const upBack = v(-tan.y, tan.x, 0);
      crestPts.push(c.addScaledVector(upBack, ry - 0.012));
    }
    const pink = new THREE.MeshStandardMaterial({ color: 0xe85a8a, roughness: 0.45 });
    const blue = new THREE.MeshStandardMaterial({ color: 0x3a6ad8, roughness: 0.45 });
    const gold = new THREE.MeshStandardMaterial({ color: 0xf0c040, roughness: 0.4, metalness: 0.35 });

    // crest ridge + side-swept shelf (Barbie sculpted fall)
    {
      const root = new THREE.Group();
      root.name = "maneRoot";
      this.neck.add(root);
      const thick = style === "natural" ? 0.045 : 0.022;
      mesh(
        loft(
          crestPts.map((c) => ({ c: c.clone().setZ(0.02), rx: thick, ry: thick * 0.72 })),
          { radial: 24, side: v(0, 0, 1), subdiv: 5 },
        ),
        this.hairMat,
        root,
      );
      if (style === "natural") {
        mesh(
          loft(
            crestPts.map((c, i) => ({
              c: c.clone().add(v(0.025, -0.05 - i * 0.005, 0.055)),
              rx: 0.055,
              ry: 0.032,
            })),
            { radial: 22, side: v(0, 0, 1), subdiv: 4 },
          ),
          this.hairMat,
          root,
        );
      }
      this.mane.push(root);
    }

    for (let k = 1; k < crestPts.length; k++) {
      const p = crestPts[k]!;
      const g = joint(this.neck, p.x, p.y, 0.014, "mane");
      if (style === "natural") {
        // denser multi-ribbon locks swept to one side (Barbie closet volume)
        const len = 0.44 + Math.sin(k * 2.3) * 0.07 + (k < 10 ? 0.18 : 0.07);
        const layers = [
          { len: len, thick: 0.052, rot: [-0.1 - (k % 3) * 0.04, 0.45, 0.55 + Math.sin(k * 1.7) * 0.08] as [number, number, number], wave: 0.035, pos: [0, 0, 0] as [number, number, number] },
          { len: len * 0.94, thick: 0.04, rot: [-0.18, 0.32, 0.68] as [number, number, number], wave: 0.028, pos: [0.012, -0.012, 0.022] as [number, number, number] },
          { len: len * 0.82, thick: 0.034, rot: [-0.05, 0.55, 0.48] as [number, number, number], wave: 0.04, pos: [-0.008, -0.02, 0.035] as [number, number, number] },
          { len: len * 0.72, thick: 0.028, rot: [-0.22, 0.4, 0.62] as [number, number, number], wave: 0.032, pos: [0.018, -0.028, 0.018] as [number, number, number] },
        ];
        for (const L of layers) {
          if (k % 4 === 1 && L === layers[3]) continue;
          const lock = mesh(strand(L.len, L.thick, { radial: 22, flatten: 0.32, wave: L.wave, taper: 0.08 }), this.hairMat, g);
          lock.rotation.set(L.rot[0], L.rot[1], L.rot[2]);
          lock.position.set(L.pos[0], L.pos[1], L.pos[2]);
        }
      } else if (style === "braided") {
        // twisted three-strand braid rope (not bead spheres)
        this.addTwistedBraid(g, 0.16, 0.018, v(0.01, -0.01, 0.02), [-0.35, 0.15, 0.2]);
      } else if (style === "ribbons") {
        // braids with big hanging pink ribbon bows
        const knot = mesh(new THREE.SphereGeometry(0.024, 10, 8), this.hairMat, g);
        knot.position.set(0, -0.015, 0.015);
        if (k % 2 === 0) {
          for (const s of [-1, 1] as const) {
            const loop = mesh(new THREE.SphereGeometry(0.028, 10, 8), pink, g);
            loop.scale.set(0.55, 0.75, 1.35);
            loop.position.set(0.01, -0.01, 0.04 + s * 0.03);
          }
          const streamer = mesh(strand(0.16, 0.012, { radial: 14, flatten: 0.35, wave: 0.015 }), pink, g);
          streamer.position.set(0.02, -0.04, 0.05);
          streamer.rotation.set(-0.6, 0, 0.25);
        }
      } else {
        // rosettes — show-ring flower clusters along the crest
        const knot = mesh(new THREE.SphereGeometry(0.02, 10, 8), this.hairMat, g);
        knot.position.set(0, -0.01, 0.012);
        if (k % 3 === 1) {
          const flower = new THREE.Group();
          g.add(flower);
          flower.position.set(0.02, -0.02, 0.045);
          for (let p = 0; p < 6; p++) {
            const petal = mesh(new THREE.SphereGeometry(0.018, 8, 6), k % 6 === 1 ? blue : pink, flower);
            petal.scale.set(0.55, 0.35, 1);
            const ang = (p / 6) * Math.PI * 2;
            petal.position.set(Math.cos(ang) * 0.022, Math.sin(ang) * 0.022, 0);
          }
          const center = mesh(new THREE.SphereGeometry(0.012, 8, 6), gold, flower);
          center.position.z = 0.01;
        }
      }
      this.mane.push(g);
    }

    const fl = joint(this.head, -0.01, 0.1, 0, "forelock");
    if (style === "natural") {
      for (const [len, thick, rot, pos] of [
        [0.28, 0.04, [0, 0, 2.05], [0, 0, 0]],
        [0.24, 0.034, [0.15, 0.22, 1.88], [0.02, -0.01, 0.025]],
        [0.22, 0.03, [-0.1, -0.15, 2.15], [0.01, -0.015, -0.02]],
        [0.2, 0.026, [0.08, 0.1, 1.95], [-0.01, -0.02, 0.015]],
      ] as [number, number, [number, number, number], [number, number, number]][]) {
        const lock = mesh(strand(len, thick, { radial: 20, flatten: 0.36, wave: 0.024 }), this.hairMat, fl);
        lock.rotation.set(rot[0], rot[1], rot[2]);
        lock.position.set(pos[0], pos[1], pos[2]);
      }
    } else if (style === "braided") {
      this.addTwistedBraid(fl, 0.14, 0.016, v(-0.02, 0.04, 0.04), [0.4, -0.2, 1.2]);
    } else if (style === "ribbons") {
      const knot = mesh(new THREE.SphereGeometry(0.022, 10, 8), this.hairMat, fl);
      knot.position.set(-0.02, 0.05, 0.05);
      for (const s of [-1, 1] as const) {
        const loop = mesh(new THREE.SphereGeometry(0.025, 10, 8), pink, fl);
        loop.scale.set(0.5, 0.7, 1.2);
        loop.position.set(-0.02, 0.05 + s * 0.02, 0.07);
      }
    } else {
      const flower = new THREE.Group();
      fl.add(flower);
      flower.position.set(-0.02, 0.06, 0.06);
      for (let p = 0; p < 6; p++) {
        const petal = mesh(new THREE.SphereGeometry(0.016, 8, 6), pink, flower);
        petal.scale.set(0.55, 0.35, 1);
        const ang = (p / 6) * Math.PI * 2;
        petal.position.set(Math.cos(ang) * 0.02, Math.sin(ang) * 0.02, 0);
      }
      mesh(new THREE.SphereGeometry(0.01, 8, 6), gold, flower).position.z = 0.01;
    }
    this.mane.push(fl);
  }

  /** Three twisted ribbon strands that read as a rope braid */
  private addTwistedBraid(
    parent: THREE.Object3D,
    len: number,
    thick: number,
    at: THREE.Vector3,
    rot: [number, number, number],
  ) {
    const braid = new THREE.Group();
    braid.position.copy(at);
    braid.rotation.set(rot[0], rot[1], rot[2]);
    parent.add(braid);
    for (let s = 0; s < 3; s++) {
      const lock = mesh(
        strand(len, thick * 0.72, { radial: 16, flatten: 0.55, wave: 0.012 + s * 0.004, taper: 0.22 }),
        this.hairMat,
        braid,
      );
      const a = (s / 3) * Math.PI * 2;
      lock.position.set(Math.cos(a) * thick * 0.55, 0, Math.sin(a) * thick * 0.55);
      lock.rotation.y = a;
      lock.rotation.z = 0.08 * Math.sin(a);
    }
    // soft tip taper
    const tip = mesh(limb(len * 0.22, [[0, thick * 0.55], [1, thick * 0.12]], { radial: 16, flatten: 0.6 }), this.hairMat, braid);
    tip.position.y = -len * 0.92;
  }

  private buildTail(style: TailStyle = "natural") {
    for (const t of this.tail) t.parent?.remove(t);
    this.tail = [];
    const setY = 1.32 + breedShape(this.breed).tailSet * 0.06;
    let parent: THREE.Object3D = joint(this.body, -0.84, setY, 0, "tailRoot");
    this.tail.push(parent as THREE.Group);
    const dock = mesh(limb(0.16, [[0, 0.052], [1, 0.036]], { radial: 24 }), this.coatPlain, parent);
    dock.rotation.z = -0.5;
    const pink = new THREE.MeshStandardMaterial({ color: 0xe85a8a, roughness: 0.5 });
    const braided = style === "braided";
    const ribboned = style === "ribbon";
    const segs = braided ? 8 : 8;
    for (let k = 0; k < segs; k++) {
      const g = joint(parent, k === 0 ? -0.075 : 0, k === 0 ? -0.13 : -0.155, 0, "tail");
      if (braided) {
        // rope-strand braid segments (twisted ribbons, not beads)
        const r = 0.03 - k * 0.0012;
        this.addTwistedBraid(g, 0.17, r, v(0, -0.02, 0), [0.05, k * 0.4, 0.02]);
      } else {
        // fuller flowing bundles — 7 ribbon strands per segment
        const r0 = 0.06 + Math.sin((k / segs) * Math.PI * 0.85) * 0.065;
        const tip = k === segs - 1;
        const lats = [-1.35, -0.85, -0.4, 0, 0.4, 0.85, 1.35];
        for (const lat of lats) {
          const k0 = Math.abs(lat) < 0.1 ? 1 : 0.52 + 0.22 * (1 - Math.abs(lat) / 1.35);
          const seg = mesh(
            strand(0.2 + (Math.abs(lat) < 0.1 ? 0.025 : 0), r0 * 0.52 * k0, {
              radial: 22,
              flatten: 0.4,
              wave: 0.022 + k * 0.004,
              taper: tip ? 0.06 : 0.28,
            }),
            this.hairMat,
            g,
          );
          seg.position.z = lat * r0 * 0.42;
          seg.rotation.x = lat * 0.06 * (k / segs);
          seg.rotation.z = tip ? 0.08 * Math.sin(lat) : 0;
        }
      }
      g.rotation.z = k === 0 ? -0.35 : braided ? 0.02 : 0.05;
      this.tail.push(g);
      parent = g;
    }
    if (ribboned) {
      // big pink bow at the dock — impossible to miss
      const bowRoot = this.tail[1]!;
      for (const s of [-1, 1] as const) {
        const loop = mesh(new THREE.SphereGeometry(0.055, 12, 10), pink, bowRoot);
        loop.scale.set(0.55, 0.85, 1.4);
        loop.position.set(0.02, -0.02, s * 0.055);
      }
      const knot = mesh(new THREE.SphereGeometry(0.028, 10, 8), pink, bowRoot);
      knot.position.set(0.03, -0.02, 0);
      for (const s of [-1, 1] as const) {
        const streamer = mesh(strand(0.28, 0.016, { radial: 16, flatten: 0.3, wave: 0.02 }), pink, bowRoot);
        streamer.position.set(0.02, -0.06, s * 0.03);
        streamer.rotation.set(-0.85, s * 0.2, s * 0.15);
      }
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
      m.roughness = 0.52 - shine * 0.18 + dirt * 0.28;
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
      const b = mesh(limb(0.2, [[0, 0.05], [1, 0.05]], { radial: 18, flatten: 0.9 }), vinyl(t.boots, { rough: 0.6 }), l.mid);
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

  private buildEnglish(t: TackDef) {
    const leather = vinyl(t.leather, { rough: 0.38, sheen: 0.2 });
    leather.side = THREE.DoubleSide;
    const padMat = new THREE.MeshStandardMaterial({ map: this.padTexture(t), roughness: 0.85, side: THREE.DoubleSide });
    const round = (s: number, base: number) => base * (0.7 + 0.3 * Math.sin(Math.PI * Math.min(1, Math.max(0, s * 1.15 - 0.07))));
    mesh(bodyShell(-0.2, 0.42, (s) => round(s, 1.25), () => 0.012), padMat, this.tackGroup);
    // seat with raised pommel (front) + cantle (back)
    mesh(
      bodyShell(-0.12, 0.3, (s) => 0.62 + 0.12 * Math.sin(Math.PI * s), (s) => 0.035 + 0.06 * Math.pow(Math.max(0, 1 - s * 4), 2) + 0.035 * Math.pow(Math.max(0, s * 4 - 3), 2)),
      leather,
      this.tackGroup,
    );
    // flaps
    for (const sgn of [-1, 1]) {
      const flap = mesh(
        bodyShell(0.0, 0.3, () => 0.36, (_s, a) => 0.03 + Math.abs(a) * 0.0, 8, 8),
        leather,
        this.tackGroup,
      );
      const pos = flap.geometry.attributes.position as THREE.BufferAttribute;
      const uv = flap.geometry.attributes.uv as THREE.BufferAttribute;
      const p = new THREE.Vector3();
      for (let k = 0; k < pos.count; k++) {
        const x = 0.3 - uv.getX(k) * 0.3;
        const a = sgn * (0.75 + uv.getY(k) * 0.7);
        bodyPoint(x, a, 0.03, p);
        pos.setXYZ(k, p.x, p.y, p.z);
      }
      flap.geometry.computeVertexNormals();
      // stirrup leather + iron
      const top = bodyPoint(0.2, sgn * 0.85, 0.04);
      const iron = new THREE.Vector3(0.27, 0.95, sgn * 0.27);
      this.strap(top, iron, 0.012, leather, this.tackGroup);
      const ir = mesh(new THREE.TorusGeometry(0.045, 0.006, 6, 16), vinyl(0xc8c8cc, { rough: 0.2 }), this.tackGroup);
      ir.position.copy(iron).add(v(0, -0.04, 0));
      ir.rotation.x = 0;
      ir.rotation.y = Math.PI / 2;
    }
    this.girth(0.36, leather);
    if (t.martingale) this.martingale(leather);
  }

  private buildWestern(t: TackDef) {
    const leather = vinyl(t.leather, { rough: 0.42, sheen: 0.2 });
    leather.side = THREE.DoubleSide;
    const padMat = new THREE.MeshStandardMaterial({ map: this.padTexture(t), roughness: 0.9, side: THREE.DoubleSide });
    mesh(bodyShell(-0.26, 0.42, () => 1.3, () => 0.014), padMat, this.tackGroup);
    // skirt
    mesh(bodyShell(-0.2, 0.36, () => 1.05, () => 0.03), leather, this.tackGroup);
    // seat
    mesh(
      bodyShell(-0.12, 0.3, () => 0.6, (s) => 0.05 + 0.09 * Math.pow(Math.max(0, 1 - s * 4), 2) + 0.04 * Math.pow(Math.max(0, s * 4 - 3), 2)),
      leather,
      this.tackGroup,
    );
    // horn
    const hornBase = bodyPoint(0.3, 0, 0.12);
    const horn = mesh(new THREE.CylinderGeometry(0.018, 0.025, 0.1, 10), leather, this.tackGroup);
    horn.position.copy(hornBase).add(v(0, 0.04, 0));
    const cap = mesh(new THREE.CylinderGeometry(0.04, 0.035, 0.018, 14), leather, this.tackGroup);
    cap.position.copy(hornBase).add(v(0, 0.095, 0));
    for (const sgn of [-1, 1]) {
      const top = bodyPoint(0.16, sgn * 1.0, 0.045);
      const iron = new THREE.Vector3(0.24, 0.95, sgn * 0.28);
      // fender
      const fender = mesh(new THREE.BoxGeometry(0.16, top.y - iron.y, 0.012), leather, this.tackGroup);
      fender.position.set((top.x + iron.x) / 2, (top.y + iron.y) / 2, (top.z + iron.z) / 2);
      fender.rotation.x = sgn * -0.12;
      const box = mesh(new THREE.BoxGeometry(0.1, 0.07, 0.07), vinyl(0x8a5a32, { rough: 0.6 }), this.tackGroup);
      box.position.copy(iron).add(v(0, -0.04, 0));
    }
    this.girth(0.34, leather);
    // breast collar
    const bc: Ring[] = [];
    for (let k = 0; k <= 10; k++) {
      const a = -1.25 + (k / 10) * 2.5;
      const x = 0.86 - Math.cos(a) * 0.06;
      const p = new THREE.Vector3(x - 0.04, 1.14 - Math.cos(a) * 0.02, Math.sin(a) * 0.19);
      bc.push({ c: p, rx: 0.025, ry: 0.008 });
    }
    mesh(loft(bc, { radial: 18, side: v(0, 1, 0), subdiv: 3 }), leather, this.tackGroup);
  }

  private girth(x: number, mat: THREE.Material) {
    const pts: Ring[] = [];
    for (let k = 0; k <= 28; k++) {
      const a = Math.PI * 0.55 + (k / 28) * Math.PI * 0.9;
      pts.push({ c: bodyPoint(x, a, 0.008), rx: 0.035, ry: 0.006 });
    }
    for (const s of [-1, 1]) {
      const p = pts.map((r) => ({ ...r, c: r.c.clone().setZ(r.c.z * s) }));
      mesh(loft(p, { radial: 18, side: v(1, 0, 0), subdiv: 3 }), mat, this.tackGroup);
    }
  }

  private strap(a: THREE.Vector3, b: THREE.Vector3, w: number, mat: THREE.Material, parent: THREE.Object3D) {
    const len = a.distanceTo(b);
    const m = mesh(new THREE.BoxGeometry(w, len, w * 0.3), mat, parent);
    m.position.copy(a).add(b).multiplyScalar(0.5);
    m.quaternion.setFromUnitVectors(v(0, 1, 0), b.clone().sub(a).normalize());
    return m;
  }

  private martingale(mat: THREE.Material) {
    const girthBottom = bodyPoint(0.36, Math.PI, 0.01);
    const ring = new THREE.Vector3(0.86, 1.02, 0);
    this.strap(girthBottom, ring, 0.02, mat, this.tackGroup);
    // neck strap looping the base of the neck
    const ns: Ring[] = [];
    const c0 = v(0.8, 1.3, 0);
    for (let k = 0; k <= 24; k++) {
      const a = (k / 24) * Math.PI * 2;
      ns.push({ c: v(c0.x - 0.8 * Math.cos(a) * 0.235, c0.y + 0.6 * Math.cos(a) * 0.235, Math.sin(a) * 0.15), rx: 0.016, ry: 0.005 });
    }
    mesh(loft(ns, { radial: 16, side: v(0.6, 0.8, 0), subdiv: 3, capStart: false, capEnd: false }), mat, this.tackGroup);
    const r = mesh(new THREE.TorusGeometry(0.018, 0.004, 6, 12), vinyl(0xc8c8cc, { rough: 0.2 }), this.tackGroup);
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
      const rings: Ring[] = [{ c: v(x - w / 2, h.cy, 0), rx: h.rx + off, ry: h.ry + off, sag: h.sag }, { c: v(x + w / 2, h.cy, 0), rx: h.rx + off, ry: h.ry + off, sag: h.sag }];
      return mesh(loft(rings, { radial: 24, side: v(0, 0, 1), subdiv: 1, capStart: false, capEnd: false }), leather, g);
    };
    band(-0.03, 0.025, 0.012); // crown / throatlatch line
    band(0.38, 0.03); // noseband
    // browband across the forehead in front of the ears
    const bb: Ring[] = [];
    for (let k = 0; k <= 8; k++) {
      const a = -1.2 + (k / 8) * 2.4;
      bb.push({ c: v(0.03, 0.06 + Math.cos(a) * 0.05, Math.sin(a) * 0.085), rx: 0.012, ry: 0.004 });
    }
    mesh(loft(bb, { radial: 16, side: v(1, 0, 0), subdiv: 3 }), leather, g);
    for (const s of [-1, 1]) {
      const a = v(-0.03, 0.0, s * 0.082);
      const b = v(0.47, -0.035, s * 0.06);
      this.strap(a, b, 0.016, leather, g);
      const ring = mesh(new THREE.TorusGeometry(0.02, 0.004, 6, 14), vinyl(0xc8c8cc, { rough: 0.2 }), g);
      ring.position.copy(b);
    }
    // reins: two sagging segments each side, re-aimed every frame
    const reinMat = vinyl(t.leather, { rough: 0.45 });
    for (const anchor of [this.bitL, this.bitR]) {
      const segs = [0, 1, 2].map(() => {
        const m = new THREE.Mesh(new THREE.CylinderGeometry(0.006, 0.006, 1, 6), reinMat);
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
    const s = gaitSpec(d.gait, d.lead, d.move);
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
        ease(l.upper, "z", l.rest + p.up, 16);
        ease(l.mid, "z", l.midRest + p.mid, 16);
        ease(l.fet, "z", p.fet, 16);
        l.inStance = false;
      });
      pitch = take ? 0.38 * (j / 0.3) : land ? -0.28 * Math.sin(((j - 0.68) / 0.32) * Math.PI) : 0.38 - ((j - 0.3) / 0.38) * 0.55;
      bodyY = take ? 0.05 : 0;
      ease(this.neck, "z", take ? -0.25 : land ? 0.15 : -0.35, 10);
    } else if (moving) {
      const cad = s.freq * (d.gait === "halt" ? 1 : Math.min(1.25, Math.max(0.8, 0.85 + d.speed * 0.02)));
      this.phase = (this.phase + cad * dt) % 1;
      this.gaitPhase = this.phase;
      let drop = 0;
      let stanceN = 0;
      this.legs.forEach((l, i) => {
        const u = (this.phase + s.off[i]! + 1) % 1;
        const p = this.legPose(l, u, s, i);
        ease(l.upper, "z", l.rest + p.up, 26);
        ease(l.mid, "z", l.midRest + p.mid, 26);
        ease(l.fet, "z", p.fet, 26);
        if (p.stance) {
          drop += l.len * (1 - Math.cos(p.up));
          stanceN++;
        }
      });
      bodyY = -(stanceN ? drop / stanceN : 0);
      const ph = this.phase * Math.PI * 2;
      if (d.gait === "trot" || d.move === "passage" || d.move === "piaffe") bodyY += s.lift * Math.max(0, Math.cos(ph * 2));
      else if (d.gait === "canter" || d.gait === "gallop") {
        bodyY += s.lift * Math.max(0, Math.sin(ph - 0.6));
        pitch = Math.sin(ph + 0.4) * s.pitch;
      } else bodyY += s.lift * Math.cos(ph * 2);
      // head nod (walk/canter) and steady frame (trot)
      const nod = Math.sin(ph * (d.gait === "walk" ? 2 : 1) + 0.6) * s.nod;
      const collect = d.move === "none" ? 0 : 0.18;
      ease(this.neck, "z", (d.gait === "gallop" ? -0.28 : d.gait === "canter" ? -0.12 : -0.05) + nod + collect, 12);
      ease(this.head, "z", -0.92 + (d.move === "none" ? 0 : -0.25) - nod * 0.4, 12);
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
    this.body.position.y += (bodyY - this.body.position.y) * Math.min(1, dt * 22);
    ease(this.body, "z", pitch, 10);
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
    for (const e of this.eyes) e.scale.y = closing ? 0.15 : 0.95;
    if (this.blinkT < 0) this.blinkT = 2.5 + Math.random() * 4;
    // tail
    const gallop = d.gait === "gallop" || d.gait === "canter";
    this.tail.forEach((g, i) => {
      if (i === 0) {
        ease(g, "z", gallop ? 0.55 : moving ? 0.2 : 0.0, 5);
        return;
      }
      const swish = Math.sin(t * (moving ? 3 : 1.4) - i * 0.6) * (moving ? 0.07 : 0.12) + (Math.sin(t * 0.23) > 0.85 ? Math.sin(t * 9 - i) * 0.35 : 0);
      ease(g, "x", swish, 10);
      ease(g, "z", (gallop ? 0.12 : -0.03) - (i === 1 ? 0.12 : 0), 6);
    });
    // mane sway
    const sway = moving ? Math.sin(this.phase * Math.PI * 4) * (gallop ? 0.2 : 0.08) : Math.sin(t * 1.3) * 0.03;
    this.mane.forEach((m, i) => {
      m.rotation.x = sway * (0.6 + (i % 3) * 0.2);
      m.rotation.z = gallop ? 0.25 : 0;
    });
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
