import * as THREE from "three";
import {
  canvasTex,
  hairMaterial,
  hex,
  joint,
  limb,
  loft,
  mesh,
  softCapsule,
  smoothProfile,
  strand,
  v,
  vinyl,
  type Ring,
} from "./dollKit.ts";
import {
  HAIR_COLOR,
  PANTS,
  SHIRTS,
  SHOES,
  SKIN,
  type HairStyle,
  type PantsDef,
  type PlayerLook,
  type ShirtDef,
  type ShoesDef,
} from "./systems/appearance.ts";

/**
 * Fashion-doll person (Barbie-polished proportions, v12 catalog colors).
 * Faces +X, +Z is the figure's right. Root sits at the soles.
 */

export type Dress = {
  sex: "female" | "male";
  skin: number;
  lip: string;
  blush: string;
  hair: HairStyle | "elder_curls" | "cap";
  hairColor: number;
  hairShade: number;
  shirt: ShirtDef;
  pants: PantsDef;
  shoes: ShoesDef;
  age?: "adult" | "child" | "elder";
  eye?: string;
  apron?: number;
  hat?: number;
  helmet?: number;
};

export function dressFromLook(l: PlayerLook): Dress {
  const skin = SKIN[l.skin];
  const hc = HAIR_COLOR[l.hairColor];
  return {
    sex: l.sex,
    skin: skin.color,
    lip: skin.lip,
    blush: skin.blush,
    hair: l.hair,
    hairColor: hc.color,
    hairShade: hc.shade,
    shirt: SHIRTS[l.shirt],
    pants: PANTS[l.pants],
    shoes: SHOES[l.shoes],
    // soft brown / hazel — never block-disc blue Barbie orbs
    eye: l.skin === "dark" ? "#3d2818" : "#6b4a28",
  };
}

export type AvatarMode = "idle" | "walk" | "run" | "ride" | "swim" | "sit" | "reach" | "phone";

export type AvatarDrive = {
  mode: AvatarMode;
  /** ground speed m/s (walk/run) */
  speed?: number;
  /** horse gait phase 0..1 and gait id (ride) */
  gaitPhase?: number;
  gait?: string;
  /** 0..1 forward seat (two-point) */
  twoPoint?: number;
  /** -1..1 turning lean */
  lean?: number;
};

const H_FEMALE = 1.78;

function planarUV(g: THREE.BufferGeometry, scale: number) {
  const p = g.attributes.position as THREE.BufferAttribute;
  const uv: number[] = [];
  for (let i = 0; i < p.count; i++) uv.push((p.getZ(i) + p.getX(i) * 0.6) * scale, p.getY(i) * scale);
  g.setAttribute("uv", new THREE.Float32BufferAttribute(uv, 2));
}

function shirtTexture(s: ShirtDef): THREE.Texture | undefined {
  const base = hex(s.base);
  const acc = hex(s.accent);
  if (s.pattern === "plaid")
    return canvasTex(
      128,
      128,
      (g) => {
        g.fillStyle = base;
        g.fillRect(0, 0, 128, 128);
        g.globalAlpha = 0.55;
        g.fillStyle = acc;
        for (const o of [0, 64]) {
          g.fillRect(o + 8, 0, 22, 128);
          g.fillRect(0, o + 8, 128, 22);
        }
        g.globalAlpha = 0.35;
        g.fillStyle = "#ffffff";
        for (const o of [0, 64]) {
          g.fillRect(o + 44, 0, 3, 128);
          g.fillRect(0, o + 44, 128, 3);
        }
        g.globalAlpha = 1;
      },
      true,
    );
  if (s.pattern === "knit")
    return canvasTex(
      64,
      64,
      (g) => {
        g.fillStyle = base;
        g.fillRect(0, 0, 64, 64);
        g.strokeStyle = "rgba(0,0,0,0.14)";
        g.lineWidth = 2;
        for (let x = 4; x < 64; x += 8)
          for (let y = 0; y < 64; y += 8) {
            g.beginPath();
            g.moveTo(x - 3, y);
            g.lineTo(x, y + 6);
            g.lineTo(x + 3, y);
            g.stroke();
          }
      },
      true,
    );
  if (s.pattern === "quilt")
    return canvasTex(
      64,
      64,
      (g) => {
        g.fillStyle = base;
        g.fillRect(0, 0, 64, 64);
        g.fillStyle = "rgba(255,255,255,0.08)";
        for (let y = 0; y < 64; y += 16) g.fillRect(0, y + 2, 64, 10);
        g.fillStyle = "rgba(0,0,0,0.25)";
        for (let y = 0; y < 64; y += 16) g.fillRect(0, y, 64, 1.5);
      },
      true,
    );
  if (s.pattern === "silks")
    return canvasTex(
      64,
      64,
      (g) => {
        g.fillStyle = base;
        g.fillRect(0, 0, 64, 64);
        g.fillStyle = acc;
        g.beginPath();
        g.moveTo(32, 0);
        g.lineTo(64, 32);
        g.lineTo(32, 64);
        g.lineTo(0, 32);
        g.fill();
      },
      true,
    );
  return undefined;
}

/** Rearing-horse print for the tee / sweater chest */
function horsePrint(color: string) {
  return canvasTex(256, 256, (g) => {
    g.clearRect(0, 0, 256, 256);
    g.fillStyle = color;
    g.translate(128, 140);
    g.beginPath();
    // body
    g.ellipse(-6, 10, 56, 26, -0.7, 0, Math.PI * 2);
    g.fill();
    // neck + head
    g.beginPath();
    g.moveTo(18, -16);
    g.quadraticCurveTo(30, -70, 52, -88);
    g.lineTo(74, -76);
    g.lineTo(62, -64);
    g.quadraticCurveTo(48, -50, 44, -12);
    g.closePath();
    g.fill();
    // ears
    g.beginPath();
    g.moveTo(52, -88);
    g.lineTo(50, -104);
    g.lineTo(60, -90);
    g.fill();
    // forelegs raised
    g.lineWidth = 9;
    g.lineCap = "round";
    g.strokeStyle = color;
    g.beginPath();
    g.moveTo(28, -6);
    g.lineTo(56, -26);
    g.lineTo(64, -6);
    g.moveTo(20, 6);
    g.lineTo(50, 4);
    g.lineTo(54, 26);
    // hind legs planted
    g.moveTo(-44, 36);
    g.lineTo(-52, 92);
    g.moveTo(-28, 40);
    g.lineTo(-22, 94);
    g.stroke();
    // tail
    g.lineWidth = 7;
    g.beginPath();
    g.moveTo(-58, 24);
    g.quadraticCurveTo(-92, 40, -86, 84);
    g.stroke();
    g.setTransform(1, 0, 0, 1, 0, 0);
  });
}

/** Soft fabric shade — underside darken + side falloff so clothes read as cloth, not cardboard */
function fabricShade(under = 0.86, rim = 0.06): (ring: number, ang: number) => number {
  return (_ring, ang) => {
    if (ang < 0) return 1;
    const sa = Math.sin(ang);
    const ca = Math.cos(ang);
    return (0.94 + rim * ca - (1 - under) * Math.max(0, -sa)) * (0.97 + 0.03 * Math.sin(ang * 2));
  };
}

/** Soft cloth puff — visible fabric swell so shirts/pants read as cloth, not cardboard cylinders */
function fabricPuff(amount = 0.012): (ring: number, ang: number) => number {
  return (ring, ang) => {
    if (ang < 0) return 0;
    const fold = 0.5 + 0.35 * Math.cos(ang * 2) + 0.15 * Math.sin(ang * 3 + ring * 0.4);
    return amount * fold;
  };
}

/**
 * Joint filler as a short softCapsule (axis −Y), NOT a sphere.
 * Matches limb radius so elbows/knees/shoulders stay continuous instead of peg-doll balls.
 */
function jointFill(
  parent: THREE.Object3D,
  mat: THREE.Material,
  r: number,
  len = 0.05,
  radial = 36,
) {
  const m = mesh(softCapsule(len, r, r * 0.98, radial), mat, parent);
  m.position.y = len * 0.15;
  return m;
}

/** Painted fashion-doll face — soft almond hazel eyes, gentle lips (not block discs / not blue Barbie orbs) */
function faceTexture(d: Dress) {
  const skin = hex(d.skin);
  const brow = hex(d.hairShade);
  const female = d.sex === "female";
  const child = d.age === "child";
  const elder = d.age === "elder";
  const irisHex = d.eye ?? "#5a3a22";
  return canvasTex(1024, 512, (g) => {
    g.fillStyle = skin;
    g.fillRect(0, 0, 1024, 512);
    const cx = 512;
    const ey = 248;
    const ex = child ? 50 : 54;
    for (const s of [-1, 1]) {
      const grd = g.createRadialGradient(cx + s * 72, 298, 4, cx + s * 72, 298, 52);
      grd.addColorStop(0, d.blush);
      grd.addColorStop(1, "rgba(0,0,0,0)");
      g.fillStyle = grd;
      g.fillRect(cx + s * 72 - 56, 248, 112, 110);
    }
    const ew = child ? 34 : 32;
    const eh = child ? 20 : 17.5;
    for (const s of [-1, 1]) {
      const x = cx + s * ex;
      const sock = g.createRadialGradient(x, ey + 2, 2, x, ey, ew + 10);
      sock.addColorStop(0, "rgba(90,50,40,0.12)");
      sock.addColorStop(1, "rgba(0,0,0,0)");
      g.fillStyle = sock;
      g.beginPath();
      g.ellipse(x, ey + 2, ew + 8, eh + 10, 0, 0, Math.PI * 2);
      g.fill();
      g.fillStyle = "#fbf8f4";
      g.beginPath();
      g.moveTo(x - s * ew, ey);
      g.quadraticCurveTo(x - s * ew * 0.2, ey - eh * 1.05, x + s * ew * 0.15, ey - eh);
      g.quadraticCurveTo(x + s * ew * 0.85, ey - eh * 0.55, x + s * ew, ey + eh * 0.15);
      g.quadraticCurveTo(x + s * ew * 0.55, ey + eh * 1.05, x - s * ew * 0.1, ey + eh);
      g.quadraticCurveTo(x - s * ew * 0.85, ey + eh * 0.45, x - s * ew, ey);
      g.fill();
      g.save();
      g.beginPath();
      g.moveTo(x - s * ew, ey);
      g.quadraticCurveTo(x - s * ew * 0.2, ey - eh * 1.05, x + s * ew * 0.15, ey - eh);
      g.quadraticCurveTo(x + s * ew * 0.85, ey - eh * 0.55, x + s * ew, ey + eh * 0.15);
      g.quadraticCurveTo(x + s * ew * 0.55, ey + eh * 1.05, x - s * ew * 0.1, ey + eh);
      g.quadraticCurveTo(x - s * ew * 0.85, ey + eh * 0.45, x - s * ew, ey);
      g.clip();
      const ir = g.createRadialGradient(x - 1, ey + 1, 1.5, x, ey, 15);
      ir.addColorStop(0, "#2a1810");
      ir.addColorStop(0.28, irisHex);
      ir.addColorStop(0.7, "#3a2414");
      ir.addColorStop(1, "#1a1008");
      g.fillStyle = ir;
      g.beginPath();
      g.arc(x, ey + 0.5, 14.5, 0, Math.PI * 2);
      g.fill();
      g.strokeStyle = "rgba(20,10,6,0.45)";
      g.lineWidth = 2.2;
      g.beginPath();
      g.arc(x, ey + 0.5, 14.2, 0, Math.PI * 2);
      g.stroke();
      g.fillStyle = "#0a0604";
      g.beginPath();
      g.arc(x, ey + 0.5, 5.8, 0, Math.PI * 2);
      g.fill();
      g.restore();
      g.fillStyle = "rgba(255,255,255,0.92)";
      g.beginPath();
      g.arc(x + 3.5, ey - 3.5, 3.2, 0, Math.PI * 2);
      g.fill();
      g.beginPath();
      g.arc(x - 4, ey + 4.5, 1.4, 0, Math.PI * 2);
      g.fill();
      g.strokeStyle = "#2a1a14";
      g.lineWidth = female ? 3.6 : 2.6;
      g.lineCap = "round";
      g.beginPath();
      g.moveTo(x - s * (ew - 2), ey - eh * 0.15);
      g.quadraticCurveTo(x, ey - eh - 1.5, x + s * (ew - 1), ey + eh * 0.05);
      g.stroke();
      if (female) {
        g.lineWidth = 1.8;
        g.strokeStyle = "rgba(26,18,14,0.85)";
        for (let k = 0; k < 4; k++) {
          const t = k / 3;
          const ax = x + s * (ew * (-0.55 + t * 1.2));
          const ay = ey - eh * (0.75 - t * 0.35);
          g.beginPath();
          g.moveTo(ax, ay);
          g.quadraticCurveTo(ax + s * 4, ay - 5 - k * 0.6, ax + s * 7, ay - 3 - k);
          g.stroke();
        }
      }
      g.strokeStyle = "rgba(90,50,40,0.28)";
      g.lineWidth = 1.3;
      g.beginPath();
      g.moveTo(x - s * (ew - 4), ey + eh * 0.35);
      g.quadraticCurveTo(x, ey + eh + 1, x + s * (ew - 3), ey + eh * 0.2);
      g.stroke();
      g.strokeStyle = elder ? "#b8b0a8" : brow;
      g.lineWidth = female ? 3.4 : 5.5;
      g.beginPath();
      g.moveTo(x - s * 20, ey - 26);
      g.quadraticCurveTo(x + s * 2, ey - 36, x + s * 24, ey - 28);
      g.stroke();
      if (elder) {
        g.strokeStyle = "rgba(120,80,60,0.25)";
        g.lineWidth = 1.5;
        g.beginPath();
        g.moveTo(x + s * 28, ey + 2);
        g.lineTo(x + s * 38, ey - 2);
        g.moveTo(x + s * 28, ey + 8);
        g.lineTo(x + s * 38, ey + 8);
        g.stroke();
      }
    }
    g.strokeStyle = "rgba(120,70,50,0.28)";
    g.lineWidth = 2.2;
    g.beginPath();
    g.moveTo(cx - 7, 296);
    g.quadraticCurveTo(cx, 304, cx + 7, 296);
    g.stroke();
    const noseShade = g.createRadialGradient(cx, 292, 1, cx, 292, 16);
    noseShade.addColorStop(0, "rgba(120,70,50,0.1)");
    noseShade.addColorStop(1, "rgba(0,0,0,0)");
    g.fillStyle = noseShade;
    g.fillRect(cx - 16, 276, 32, 32);
    g.fillStyle = female ? d.lip : "rgba(150,80,70,0.5)";
    g.beginPath();
    g.moveTo(cx - 18, 328);
    g.quadraticCurveTo(cx - 7, 318, cx, 322);
    g.quadraticCurveTo(cx + 7, 318, cx + 18, 328);
    g.quadraticCurveTo(cx + 10, 338, cx, 340);
    g.quadraticCurveTo(cx - 10, 338, cx - 18, 328);
    g.fill();
    g.fillStyle = "rgba(255,220,210,0.35)";
    g.beginPath();
    g.ellipse(cx - 4, 326, 5, 2.2, -0.2, 0, Math.PI * 2);
    g.fill();
    g.strokeStyle = "rgba(60,20,20,0.35)";
    g.lineWidth = 1.3;
    g.beginPath();
    g.moveTo(cx - 16, 328);
    g.quadraticCurveTo(cx, 332, cx + 16, 328);
    g.stroke();
  });
}

/** Soft blend sphere / ellipsoid used at joints and feature volumes */
function ball(
  parent: THREE.Object3D,
  mat: THREE.Material,
  r: number,
  sx = 1,
  sy = 1,
  sz = 1,
  w = 28,
  h = 20,
) {
  const m = mesh(new THREE.SphereGeometry(r, w, h), mat, parent);
  m.scale.set(sx, sy, sz);
  return m;
}

/** Deterministic 0..1 jitter so strands vary without per-run randomness */
function hash(i: number) {
  const x = Math.sin(i * 127.1 + 311.7) * 43758.5453;
  return x - Math.floor(x);
}

type LockOpts = {
  x?: number;
  y?: number;
  z?: number;
  tx?: number;
  ty?: number;
  tz?: number;
  flatten?: number;
  wave?: number;
  taper?: number;
  radial?: number;
  /** ribbon is wide across Z (lateral) and thin front/back */
  wide?: boolean;
};

/** One hair ribbon strand hung from a root point (hangs along −Y, then tilted) */
function lock(parent: THREE.Object3D, mat: THREE.Material, len: number, thick: number, o: LockOpts = {}) {
  const g = strand(len, thick, { radial: o.radial ?? 16, flatten: o.flatten ?? 0.5, wave: o.wave, taper: o.taper });
  if (o.wide) g.rotateY(Math.PI / 2);
  const m = mesh(g, mat, parent);
  m.position.set(o.x ?? 0, o.y ?? 0, o.z ?? 0);
  m.rotation.set(o.tx ?? 0, o.ty ?? 0, o.tz ?? 0);
  return m;
}

export class Avatar {
  readonly root = new THREE.Group();
  readonly hips: THREE.Group;
  readonly spine: THREE.Group;
  readonly neck: THREE.Group;
  readonly head: THREE.Group;
  readonly shoulderL: THREE.Group;
  readonly shoulderR: THREE.Group;
  readonly elbowL: THREE.Group;
  readonly elbowR: THREE.Group;
  readonly handL: THREE.Group;
  readonly handR: THREE.Group;
  readonly thighL: THREE.Group;
  readonly thighR: THREE.Group;
  readonly kneeL: THREE.Group;
  readonly kneeR: THREE.Group;
  readonly ankleL: THREE.Group;
  readonly ankleR: THREE.Group;
  /** hip height above the soles (attach to a saddle seat at −hipY) */
  readonly hipY: number;
  private body = new THREE.Group();
  private hairSwing: THREE.Object3D[] = [];
  private helmet: THREE.Object3D | null = null;
  private phase = 0;
  private t = 0;
  private dress: Dress;
  private scale: number;
  phone: THREE.Group | null = null;

  constructor(dress: Dress) {
    this.dress = dress;
    const child = dress.age === "child";
    const male = dress.sex === "male";
    this.scale = child ? 0.64 : male ? 1.06 : 1;
    this.root.add(this.body);
    this.body.scale.setScalar(this.scale);
    // Fashion-Barbie proportions: ~58% leg length, tiny waist, longer limbs (silhouette-obvious)
    const hipY = male ? 1.0 : 1.06;
    this.hipY = hipY * this.scale;
    this.hips = joint(this.body, 0, hipY, 0, "hips");
    this.spine = joint(this.hips, 0, 0.1, 0, "spine");
    this.neck = joint(this.spine, 0, 0.34, 0, "neck");
    this.head = joint(this.neck, 0.005, 0.12, 0, "head");
    const sw = male ? 0.172 : 0.148;
    this.shoulderL = joint(this.spine, 0, 0.31, -sw, "shL");
    this.shoulderR = joint(this.spine, 0, 0.31, sw, "shR");
    this.elbowL = joint(this.shoulderL, 0, -0.28, 0, "elL");
    this.elbowR = joint(this.shoulderR, 0, -0.28, 0, "elR");
    this.handL = joint(this.elbowL, 0, -0.245, 0, "haL");
    this.handR = joint(this.elbowR, 0, -0.245, 0, "haR");
    const hw = male ? 0.078 : 0.092;
    this.thighL = joint(this.hips, 0, -0.02, -hw, "thL");
    this.thighR = joint(this.hips, 0, -0.02, hw, "thR");
    this.kneeL = joint(this.thighL, 0, -0.52, 0, "knL");
    this.kneeR = joint(this.thighR, 0, -0.52, 0, "knR");
    this.ankleL = joint(this.kneeL, 0, -0.48, 0, "anL");
    this.ankleR = joint(this.kneeR, 0, -0.48, 0, "anR");
    this.build();
    this.root.traverse((o) => {
      if ((o as THREE.Mesh).isMesh) {
        o.castShadow = true;
        o.receiveShadow = true;
      }
    });
    // keep faces clean of hair self-shadow (stylized look)
    for (const c of this.head.children) if ((c as THREE.Mesh).isMesh) c.receiveShadow = false;
  }

  private build() {
    const d = this.dress;
    const male = d.sex === "male";
    const child = d.age === "child";
    const skin = vinyl(d.skin, { rough: 0.38, sheen: 0.34 });
    const shirtTex = shirtTexture(d.shirt);
    const shirt = vinyl(d.shirt.base, { rough: 0.68, sheen: 0.12, map: shirtTex });
    if (shirtTex) shirt.color.set(0xffffff);
    const pants = vinyl(d.pants.color, { rough: 0.74, sheen: 0.08 });
    const shirtCloth = shirt.clone();
    shirtCloth.vertexColors = true;
    const pantsCloth = pants.clone();
    pantsCloth.vertexColors = true;
    let limbShirt = shirt;
    if (shirtTex) {
      const lt = shirtTex.clone();
      lt.repeat.set(3, 4);
      lt.needsUpdate = true;
      limbShirt = shirt.clone();
      limbShirt.map = lt;
    }
    const shoeMat = vinyl(d.shoes.color || d.skin, { rough: 0.5 });
    const sleeved = d.shirt.sleeves !== "none";

    // ---- pelvis (hips local) — fashion-doll hip flare, soft fabric puff
    const hipW = male ? 0.128 : 0.152;
    const pelvisRings: Ring[] = [
      { c: v(0.0, -0.14, 0), rx: 0.02, ry: 0.03 },
      { c: v(0.0, -0.11, 0), rx: 0.092, ry: 0.066 },
      { c: v(0.0, -0.07, 0), rx: hipW - 0.01, ry: 0.094 },
      { c: v(-0.005, -0.02, 0), rx: hipW, ry: 0.105 },
      { c: v(0, 0.055, 0), rx: hipW - 0.008, ry: 0.094 },
      { c: v(0.005, 0.13, 0), rx: male ? 0.118 : 0.088, ry: 0.07 },
    ];
    const short = d.pants.length === "short";
    const pelvisGeo = loft(pelvisRings, {
      radial: 64,
      side: v(0, 0, 1),
      subdiv: 9,
      shade: fabricShade(0.82, 0.09),
      bump: fabricPuff(0.011),
    });
    const pelvisMesh = mesh(pelvisGeo, pantsCloth, this.hips);
    pelvisMesh.scale.set(1.04, 1, 1.05);
    if (d.pants.belt) {
      const belt = mesh(new THREE.TorusGeometry(1, 0.11, 14, 48), vinyl(d.pants.belt, { rough: 0.5 }), this.hips);
      belt.rotation.x = Math.PI / 2;
      belt.scale.set(male ? 0.124 : 0.112, 0.081, 0.12);
      belt.position.y = 0.125;
      const buckle = mesh(new THREE.CylinderGeometry(0.016, 0.016, 0.012, 20), vinyl(0xc8b070, { rough: 0.3 }), this.hips);
      buckle.rotation.z = Math.PI / 2;
      buckle.position.set(0.082, 0.125, 0);
      const buckleRing = mesh(new THREE.TorusGeometry(0.014, 0.003, 8, 24), vinyl(0xc8b070, { rough: 0.3 }), this.hips);
      buckleRing.rotation.y = Math.PI / 2;
      buckleRing.position.set(0.088, 0.125, 0);
    }

    // ---- torso — extreme Barbie hourglass (tiny waist vs hip/shoulder) + soft cloth puff
    const bust = male ? 0 : child ? 0 : 0.032;
    const chestW = male ? 0.158 : 0.132;
    const waist = male ? 0.108 : 0.048;
    const torsoRings: Ring[] = [
      { c: v(0.004, -0.02, 0), rx: male ? 0.116 : 0.078, ry: 0.062 },
      { c: v(0.004, 0.02, 0), rx: male ? 0.112 : 0.058, ry: 0.052 },
      { c: v(0.004, 0.05, 0), rx: waist + (male ? 0.002 : 0.004), ry: male ? 0.05 : 0.042 },
      { c: v(0.005, 0.075, 0), rx: waist, ry: male ? 0.052 : 0.04 },
      { c: v(0.005, 0.1, 0), rx: waist + 0.004, ry: male ? 0.054 : 0.044 },
      { c: v(0.008 + bust * 0.5, 0.145, 0), rx: chestW - 0.016, ry: 0.082 + bust },
      { c: v(0.007 + bust * 0.55, 0.185, 0), rx: chestW - 0.004, ry: 0.09 + bust * 0.95 },
      { c: v(0.006 + bust * 0.6, 0.22, 0), rx: chestW + 0.006, ry: 0.092 + bust * 0.85 },
      { c: v(0.002, 0.245, 0), rx: male ? 0.152 : 0.136, ry: 0.08 },
      { c: v(-0.002, 0.27, 0), rx: male ? 0.164 : 0.146, ry: 0.074 },
      { c: v(-0.004, 0.3, 0), rx: male ? 0.176 : 0.154, ry: 0.07 },
      { c: v(-0.006, 0.325, 0), rx: male ? 0.108 : 0.086, ry: 0.05 },
      { c: v(-0.004, 0.35, 0), rx: 0.042, ry: 0.038 },
    ];
    const clothOpts = {
      radial: 64,
      side: v(0, 0, 1),
      subdiv: 9,
      shade: fabricShade(0.84, 0.1),
      bump: fabricPuff(0.014),
    };
    const torsoGeo = loft(torsoRings, clothOpts);
    if (shirtTex) planarUV(torsoGeo, 3.2);
    const torsoMesh = mesh(torsoGeo, d.shirt.sleeves === "none" ? skin : shirtCloth, this.spine);
    if (d.shirt.sleeves !== "none") torsoMesh.scale.set(1.055, 1.0, 1.06);
    if (d.shirt.sleeves === "none") {
      const top = mesh(loft(torsoRings.slice(4, 9), { ...clothOpts, subdiv: 7 }), shirtCloth, this.spine);
      top.scale.set(1.035, 1, 1.04);
    }
    if (d.shirt.pattern === "print" || d.shirt.pattern === "knit") {
      const print = new THREE.Mesh(
        new THREE.PlaneGeometry(0.14, 0.14),
        new THREE.MeshStandardMaterial({ map: horsePrint(hex(d.shirt.accent)), transparent: true, roughness: 0.8 }),
      );
      print.position.set(0.094 + bust, 0.2, 0);
      print.rotation.y = Math.PI / 2;
      this.spine.add(print);
    }
    const showCollar = d.shirt.label.includes("show");
    if (showCollar) {
      for (const s of [-1, 1]) {
        const col = mesh(
          loft(
            [
              { c: v(0, 0, 0), rx: 0.028, ry: 0.008 },
              { c: v(0.022, 0.002, s * 0.01), rx: 0.025, ry: 0.0085 },
              { c: v(0.042, -0.002, s * 0.028), rx: 0.012, ry: 0.006 },
              { c: v(0.05, -0.004, s * 0.036), rx: 0.004, ry: 0.003 },
            ],
            { radial: 20, side: v(0, 1, 0), subdiv: 4 },
          ),
          vinyl(0xf4f0e8),
          this.spine,
        );
        col.position.set(0.04, 0.348, s * 0.02);
        col.rotation.set(s * 0.35, s * 0.45, -0.35);
      }
    }
    if (sleeved && !showCollar && d.shirt !== SHIRTS.hoodie) {
      // soft rolled crew collar
      const collar = mesh(new THREE.TorusGeometry(0.054, 0.014, 14, 40), shirt, this.spine);
      collar.position.set(-0.004, 0.355, 0);
      collar.rotation.x = Math.PI / 2;
      collar.scale.set(1, 0.95, 1);
    }
    if (d.shirt === SHIRTS.hoodie) {
      const hood = mesh(new THREE.TorusGeometry(0.075, 0.03, 18, 40), shirt, this.spine);
      hood.position.set(-0.03, 0.37, 0);
      hood.rotation.set(Math.PI / 2, 0.5, 0);
      hood.scale.set(1, 1.15, 1);
      for (const s of [-1, 1]) {
        const cord = mesh(softCapsule(0.1, 0.0045, 0.0045, 12), vinyl(0xe8dccc, { rough: 0.8 }), this.spine);
        cord.position.set(0.075, 0.355, s * 0.022);
        cord.rotation.z = -0.1;
        const tip = mesh(new THREE.SphereGeometry(0.0065, 12, 10), vinyl(0xe8dccc, { rough: 0.6 }), this.spine);
        tip.position.set(0.065, 0.255, s * 0.022);
      }
    }
    if (d.apron) {
      const ap = mesh(
        loft(
          [
            { c: v(0, 0.2, 0), rx: 0.006, ry: 0.1 },
            { c: v(0, 0, 0), rx: 0.007, ry: 0.112 },
            { c: v(0, -0.2, 0), rx: 0.006, ry: 0.108 },
          ],
          { radial: 24, side: v(0, 0, 1), subdiv: 4 },
        ),
        vinyl(d.apron, { rough: 0.85 }),
        this.spine,
      );
      ap.position.set(0.1, 0.05, 0);
    }

    // ---- neck + head (high-seg sphere, soft chin taper, 3D face features)
    const neck = mesh(limb(0.14, [[0, 0.04], [0.5, 0.037], [1, 0.035]], { radial: 32 }), skin, this.neck);
    neck.rotation.x = Math.PI;
    neck.position.y = -0.02;
    const headGeo = new THREE.SphereGeometry(0.1, 96, 64);
    {
      const p = headGeo.attributes.position as THREE.BufferAttribute;
      for (let i = 0; i < p.count; i++) {
        let x = p.getX(i);
        const y = p.getY(i);
        let z = p.getZ(i);
        if (y < 0) {
          const t = -y / 0.1;
          z *= 1 - 0.26 * t * t;
          if (x < 0) x *= 1 - 0.32 * t;
          else x *= 1 - 0.06 * t;
        }
        // soft cheek fullness
        if (y > -0.02 && y < 0.04) z *= 1.04;
        p.setXYZ(i, x * 1.0, y * 1.1, z * 0.88);
      }
      headGeo.computeVertexNormals();
    }
    const headMat = vinyl(0xffffff, { rough: 0.4, sheen: 0.35, map: faceTexture(d) });
    const headMesh = mesh(headGeo, headMat, this.head);
    const hs = child ? 1.28 : 1;
    headMesh.scale.setScalar(hs);
    // Fashion-Barbie head — slightly oversized vs body for doll silhouette
    this.head.scale.setScalar(1.42);
    this.buildFace(skin, hs);
    this.buildHair(hs);
    if (d.hat) {
      const hatMat = vinyl(d.hat, { rough: 0.7 });
      const brim = mesh(
        new THREE.LatheGeometry(
          [
            [0.08, 0.002],
            [0.12, 0.001],
            [0.15, 0.005],
            [0.164, 0.012],
            [0.168, 0.019],
            [0.16, 0.021],
            [0.14, 0.014],
            [0.11, 0.012],
            [0.08, 0.012],
          ].map(([r, y]) => new THREE.Vector2(r, y)),
          64,
        ),
        hatMat,
        this.head,
      );
      brim.position.y = 0.085;
      const crown = mesh(
        new THREE.LatheGeometry(
          [
            [0.0001, 0.094],
            [0.035, 0.092],
            [0.065, 0.084],
            [0.086, 0.064],
            [0.095, 0.03],
            [0.098, 0.004],
          ].map(([r, y]) => new THREE.Vector2(r, y)),
          48,
        ),
        hatMat,
        this.head,
      );
      crown.position.y = 0.088;
      const band = mesh(new THREE.TorusGeometry(0.096, 0.007, 10, 48), vinyl(0x2a1a14, { rough: 0.6 }), this.head);
      band.position.y = 0.094;
      band.rotation.x = Math.PI / 2;
    }

    // ---- arms: continuous softCapsule/limb lofts — NO shoulder/elbow ball spheres
    const sleeveMat = d.shirt.sleeves === "long" ? limbShirt : skin;
    for (const [sh, el, ha, side] of [
      [this.shoulderL, this.elbowL, this.handL, -1],
      [this.shoulderR, this.elbowR, this.handR, 1],
    ] as [THREE.Group, THREE.Group, THREE.Group, number][]) {
      const sr = male ? 0.044 : 0.036;
      const capMat = sleeved ? limbShirt : skin;
      // continuous shoulder loft (capsule, not sphere) blends into upper arm
      jointFill(sh, capMat, sr, 0.055, 40);
      mesh(
        limb(
          0.29,
          smoothProfile(
            [
              [0, sr],
              [0.16, male ? 0.042 : 0.034],
              [0.4, male ? 0.038 : 0.03],
              [0.7, male ? 0.03 : 0.026],
              [1, male ? 0.026 : 0.022],
            ],
            16,
          ),
          { radial: 44 },
        ),
        sleeveMat,
        sh,
      );
      if (d.shirt.sleeves === "short") {
        const sl = mesh(softCapsule(0.13, male ? 0.048 : 0.042, male ? 0.042 : 0.036, 40), limbShirt, sh);
        sl.position.y = 0.008;
        sl.scale.set(1.08, 1, 1.08);
        const hem = mesh(new THREE.TorusGeometry(male ? 0.042 : 0.036, 0.0055, 12, 40), limbShirt, sh);
        hem.rotation.x = Math.PI / 2;
        hem.position.y = -0.12;
      }
      const elR = male ? 0.027 : 0.023;
      const elMat = d.shirt.sleeves === "long" ? limbShirt : skin;
      jointFill(el, elMat, elR, 0.048, 40);
      mesh(
        limb(
          0.255,
          smoothProfile([[0, elR], [0.2, elR * 0.98], [0.45, 0.024], [0.75, 0.02], [1, 0.017]], 14),
          { radial: 40, forward: 0.003 },
        ),
        elMat,
        el,
      );
      if (d.shirt.sleeves === "long") {
        const cuff = mesh(softCapsule(0.048, 0.026, 0.024, 36), shirt, el);
        cuff.position.y = -0.215;
        cuff.scale.set(1.08, 1, 1.08);
        const cuffEdge = mesh(new THREE.TorusGeometry(0.022, 0.0045, 12, 36), shirt, el);
        cuffEdge.rotation.x = Math.PI / 2;
        cuffEdge.position.y = -0.215;
      }
      // wrist: softCapsule fill (not ball) + palm loft
      jointFill(ha, skin, 0.018, 0.036, 32);
      const palm = mesh(softCapsule(0.055, 0.016, 0.012, 28), skin, ha);
      palm.scale.set(1.35, 1, 0.72);
      palm.position.set(0.001, -0.028, 0);
      const knuckle = mesh(softCapsule(0.022, 0.014, 0.012, 24), skin, ha);
      knuckle.scale.set(1.55, 1, 0.85);
      knuckle.position.set(0.001, -0.058, 0);
      const flen = [0.04, 0.045, 0.041, 0.032];
      for (let i = 0; i < 4; i++) {
        const f = mesh(softCapsule(flen[i]!, 0.0052, 0.0042, 14), skin, ha);
        f.scale.z = 0.85;
        f.position.set(0.0135 - i * 0.009, -0.058, 0);
        f.rotation.z = 0.14 + (i === 3 ? 0.04 : 0);
      }
      const thumb = mesh(softCapsule(0.038, 0.007, 0.0048, 14), skin, ha);
      thumb.position.set(0.017, -0.028, -side * 0.006);
      thumb.rotation.z = 0.5;
    }

    // ---- legs: long Barbie thighs/shins, continuous softCapsule fills — NO knee/hip balls
    const legMat = short ? skin : pants;
    for (const [th, kn, an] of [
      [this.thighL, this.kneeL, this.ankleL],
      [this.thighR, this.kneeR, this.ankleR],
    ] as [THREE.Group, THREE.Group, THREE.Group][]) {
      const thighR0 = male ? 0.07 : 0.068;
      const hipFill = jointFill(th, legMat, thighR0, 0.06, 40);
      hipFill.position.set(0, 0.01, -Math.sign(th.position.z) * 0.01);
      hipFill.scale.set(0.98, 1, 0.92);
      mesh(
        limb(
          0.53,
          smoothProfile(
            [
              [0, thighR0],
              [0.15, thighR0 - 0.004],
              [0.35, male ? 0.058 : 0.054],
              [0.55, male ? 0.05 : 0.046],
              [0.8, male ? 0.042 : 0.038],
              [1, male ? 0.038 : 0.034],
            ],
            18,
          ),
          { radial: 48 },
        ),
        legMat,
        th,
      );
      if (short) {
        const hl = thighR0 - 0.006;
        const s = mesh(softCapsule(0.18, thighR0 + 0.008, hl, 40), pants, th);
        s.position.y = 0.01;
        s.scale.set(1.1, 1, 1.1);
        const hem = mesh(new THREE.TorusGeometry(hl, 0.006, 12, 40), pants, th);
        hem.rotation.x = Math.PI / 2;
        hem.position.y = -0.168;
      }
      const kneeR = male ? 0.038 : 0.034;
      jointFill(kn, legMat, kneeR, 0.055, 40);
      mesh(
        limb(
          0.49,
          smoothProfile(
            [
              [0, kneeR],
              [0.12, kneeR * 1.02],
              [0.28, kneeR * 1.05],
              [0.45, 0.036],
              [0.65, 0.03],
              [0.85, 0.024],
              [1, 0.02],
            ],
            18,
          ),
          { radial: 44, forward: -0.01 },
        ),
        legMat,
        kn,
      );
      if (d.pants.patch) {
        const patch = mesh(softCapsule(0.08, 0.04, 0.036, 28), vinyl(d.pants.patch, { rough: 0.85 }), kn);
        patch.scale.set(0.9, 1, 0.95);
        patch.position.set(0, -0.02, 0);
      }
      const sh = d.shoes;
      const shod = sh.height > 0;
      jointFill(an, shod ? shoeMat : d.pants.length === "long" ? pants : skin, 0.024, 0.04, 32);
      if (shod) {
        const bootLen = Math.min(0.45, sh.height);
        const tall = sh.height > 0.2;
        const boot = mesh(softCapsule(bootLen, tall ? 0.044 : 0.038, 0.03, 40), shoeMat, kn);
        boot.position.y = -0.46 + bootLen;
        boot.scale.set(1.06, 1, 1.06);
        const top = mesh(new THREE.TorusGeometry(tall ? 0.04 : 0.036, tall ? 0.006 : 0.007, 10, 36), shoeMat, kn);
        top.rotation.x = Math.PI / 2;
        top.position.y = -0.46 + bootLen - 0.002;
      }
      const footMat = shod ? vinyl(sh.color, { rough: 0.5, vertexColors: true }) : skin;
      const soleDark = sh.color > 0xd0d0d0 ? 0.78 : 0.4;
      const foot = mesh(
        loft(
          [
            { c: v(-0.058, 0.034, 0), rx: 0.017, ry: 0.024 },
            { c: v(-0.045, 0.035, 0), rx: 0.028, ry: 0.033 },
            { c: v(0.0, 0.035, 0), rx: 0.036, ry: 0.038 },
            { c: v(0.07, 0.025, 0), rx: 0.038, ry: 0.024 },
            { c: v(0.135, 0.018, 0), rx: 0.032, ry: 0.016 },
            { c: v(0.16, 0.016, 0), rx: 0.018, ry: 0.011 },
          ],
          {
            radial: 40,
            side: v(0, 0, 1),
            subdiv: 6,
            shade: shod
              ? (_ring, ang) => {
                  if (ang < 0) return 1;
                  const sa = Math.sin(ang);
                  const t = Math.min(1, Math.max(0, (-sa - 0.55) / 0.17));
                  return 1 - (1 - soleDark) * t;
                }
              : undefined,
          },
        ),
        footMat,
        an,
      );
      foot.position.set(-0.02, -0.035, 0);
      if (sh.heel) {
        const heel = mesh(new THREE.CylinderGeometry(0.022, 0.028, 0.035, 28), vinyl(0x2a1a10), an);
        heel.position.set(-0.05, -0.024, 0);
      }
      if (sh.laced) {
        const lm = vinyl(0xe8dccc, { rough: 0.7 });
        for (let k = 0; k < 3; k++) {
          const lx = 0.0 + k * 0.024;
          const lace = mesh(softCapsule(0.034, 0.0036, 0.0036, 10), lm, an);
          lace.rotation.x = Math.PI / 2;
          lace.position.set(lx, 0.0 + (0.038 - lx * 0.34) - 0.035 + 0.003, 0.017);
        }
        const tongue = mesh(softCapsule(0.028, 0.014, 0.01, 16), shoeMat, an);
        tongue.scale.set(1.2, 1, 0.55);
        tongue.position.set(0.012, 0.003, 0);
      }
    }
    if (d.age === "elder") this.spine.rotation.z = -0.12;
  }

  /** 3D nose, lips, lids and glossy eye domes over the painted face */
  private buildFace(skin: THREE.MeshStandardMaterial, hs: number) {
    const d = this.dress;
    const female = d.sex === "female";
    const face = new THREE.Group();
    face.scale.setScalar(hs);
    this.head.add(face);
    // nose: bridge + tip + soft nostril wings
    const tip = ball(face, skin, 0.0085, 0.9, 1.15, 0.9, 20, 14);
    tip.position.set(0.0955, -0.021, 0);
    const bridge = mesh(softCapsule(0.024, 0.0036, 0.0058, 14), skin, face);
    bridge.position.set(0.0925, 0.0035, 0);
    bridge.rotation.z = 0.12;
    for (const s of [-1, 1]) {
      const wing = ball(face, skin, 0.0045, 0.9, 0.9, 1, 12, 10);
      wing.position.set(0.0915, -0.0235, s * 0.0068);
    }
    // lips
    const lipCol = new THREE.Color(female ? d.lip : "#a05a50").lerp(new THREE.Color(d.skin), female ? 0.08 : 0.35);
    const lipMat = new THREE.MeshStandardMaterial({ color: lipCol, roughness: 0.4, metalness: 0 });
    const up = ball(face, lipMat, 1, 1, 1, 1, 28, 16);
    up.scale.set(0.0032, 0.0032, 0.0135);
    up.position.set(0.0885, -0.0455, 0);
    const lo = ball(face, lipMat, 1, 1, 1, 1, 28, 16);
    lo.scale.set(0.0034, 0.004, 0.0115);
    lo.position.set(0.0884, -0.0507, 0);
    const bow = ball(face, lipMat, 1, 1, 1, 1, 18, 12);
    bow.scale.set(0.0022, 0.002, 0.0045);
    bow.position.set(0.089, -0.0478, 0);
    // eyes: lids, lashes, wet dome
    const dome = new THREE.MeshStandardMaterial({ color: 0xffffff, roughness: 0.06, metalness: 0, transparent: true, opacity: 0.2, depthWrite: false });
    const lidMat = vinyl(new THREE.Color(d.skin).multiplyScalar(0.96).getHex(), { rough: 0.55 });
    const lashMat = vinyl(female ? 0x140c0a : 0x2a1a14, { rough: 0.6 });
    for (const s of [-1, 1]) {
      const g = new THREE.Group();
      g.position.set(0.0928, 0.002, s * 0.0319);
      g.rotation.y = -s * 0.36;
      face.add(g);
      const dm = ball(g, dome, 1, 1, 1, 1, 28, 18);
      dm.scale.set(0.0036, 0.0145, 0.0205);
      dm.castShadow = false;
      const lid = ball(g, lidMat, 1, 1, 1, 1, 26, 14);
      lid.scale.set(0.0028, 0.0028, 0.0195);
      lid.position.set(-0.0006, 0.0115, 0);
      const lash = mesh(new THREE.TorusGeometry(0.021, female ? 0.0018 : 0.0011, 6, 28, Math.PI * 0.88), lashMat, g, false);
      lash.rotation.set(0, Math.PI / 2, Math.PI * 0.09);
      lash.position.set(0.0008, 0.0008, 0);
      lash.scale.set(1, 0.78, 1);
      if (female) {
        const lash2 = mesh(new THREE.TorusGeometry(0.023, 0.0012, 6, 24, Math.PI * 0.8), lashMat, g, false);
        lash2.rotation.set(0, Math.PI / 2, Math.PI * 0.12);
        lash2.position.set(0.0012, 0.0025, 0);
        lash2.scale.set(1, 0.7, 1);
      }
    }
    // ears
    for (const s of [-1, 1]) {
      const ear = ball(face, skin, 0.022, 0.6, 1.2, 0.45, 20, 14);
      ear.position.set(-0.005, -0.004, s * 0.084);
      const lobe = ball(face, skin, 0.0075, 0.9, 1, 0.8, 12, 10);
      lobe.position.set(-0.004, -0.024, s * 0.087);
    }
  }

  private buildHair(hs: number) {
    const d = this.dress;
    const mat = hairMaterial(d.hairColor);
    const hg = new THREE.Group();
    hg.scale.setScalar(hs);
    this.head.add(hg);
    const style = d.hair;
    const longCut = !(style === "short" || style === "short_pony" || style === "cap" || style === "elder_curls");
    // Massive soft hair volume — silhouette-obvious at distance (not a thin skullcap)
    const crown = mesh(new THREE.SphereGeometry(0.138, 96, 56, 0, Math.PI * 2, 0, 0.95), mat, hg);
    crown.scale.set(1.18, 1.38, 1.08);
    crown.position.set(-0.006, 0.018, 0);
    const crown2 = mesh(new THREE.SphereGeometry(0.12, 64, 40, 0, Math.PI * 2, 0, 0.85), mat, hg);
    crown2.scale.set(1.22, 1.15, 1.12);
    crown2.position.set(0.01, 0.04, 0);
    const gap = longCut ? 0.88 : 1.0;
    const back = mesh(
      new THREE.SphereGeometry(0.14, 96, 56, Math.PI + gap, Math.PI * 2 - gap * 2, 0.7, longCut ? 1.4 : 1.05),
      mat,
      hg,
    );
    back.scale.set(1.14, 1.32, 1.05);
    back.position.set(-0.008, 0.0, 0);
    const under = mesh(new THREE.SphereGeometry(0.122, 56, 32, 0, Math.PI * 2, 0.5, 1.2), mat, hg);
    under.scale.set(1.1, 1.12, 1.0);
    under.position.set(-0.014, -0.015, 0);
    const sideShell = mesh(new THREE.SphereGeometry(0.11, 48, 28, 0, Math.PI * 2, 0.4, 1.0), mat, hg);
    sideShell.scale.set(0.85, 1.05, 1.35);
    sideShell.position.set(-0.02, -0.02, 0);
    const wavy = style === "wavy_long" || style === "wavy_bob";
    const bangStyle = longCut || style === "short_pony";
    if (bangStyle) this.hairBangs(hg, mat, style === "bun" ? 14 : 22, wavy);
    const sway = (o: THREE.Object3D) => this.hairSwing.push(o);
    const bump = wavy ? (i: number, a: number) => 0.01 * Math.sin(i * 1.4 + a * 2) : undefined;
    if (style === "long" || style === "wavy_long") {
      const fall = new THREE.Group();
      fall.position.set(-0.045, 0.01, 0);
      hg.add(fall);
      mesh(
        loft(
          [
            { c: v(-0.02, 0.08, 0), rx: 0.12, ry: 0.065 },
            { c: v(-0.06, -0.04, 0), rx: 0.14, ry: 0.062 },
            { c: v(-0.09, -0.18, 0), rx: 0.155, ry: 0.048 },
            { c: v(-0.105, -0.34, 0), rx: 0.145, ry: 0.036 },
            { c: v(-0.1, -0.48, 0), rx: 0.11, ry: 0.022 },
          ],
          { radial: 56, side: v(0, 0, 1), bump, subdiv: 9 },
        ),
        mat,
        fall,
      );
      // four dense ribbon layers — soft mass, not sparse strands
      const N = 24;
      for (let layer = 0; layer < 4; layer++) {
        for (let k = 0; k < N; k++) {
          const u = (k / (N - 1)) * 2 - 1;
          const r = hash(k * 3 + layer * 17);
          const len = 0.4 + (1 - Math.abs(u)) * 0.1 + r * 0.06 - layer * 0.022;
          lock(fall, mat, len, 0.032 + r * 0.008 - layer * 0.002, {
            x: 0.045 - 0.155 * Math.sqrt(1 - 0.65 * u * u) - layer * 0.006,
            y: 0.045 - layer * 0.014,
            z: u * (0.11 + layer * 0.008),
            tz: -0.12 - r * 0.04,
            tx: -u * (0.06 + r * 0.05),
            flatten: 0.52,
            wave: wavy ? 0.038 + r * 0.014 : 0.018 + r * 0.01,
            taper: 0.1,
            wide: true,
            radial: 22,
          });
        }
      }
      sway(fall);
      for (const s of [-1, 1]) {
        const lk = new THREE.Group();
        lk.position.set(0.0, -0.02, s * 0.105);
        hg.add(lk);
        mesh(
          loft(
            [
              { c: v(0, 0.05, 0), rx: 0.028, ry: 0.042 },
              { c: v(0.015, -0.09, s * 0.014), rx: 0.03, ry: 0.042 },
              { c: v(0.038, -0.22, s * 0.038), rx: 0.022, ry: 0.034 },
              { c: v(0.045, -0.36, s * 0.045), rx: 0.008, ry: 0.016 },
            ],
            { radial: 32, side: v(1, 0, 0), bump, subdiv: 7 },
          ),
          mat,
          lk,
        );
        for (let k = 0; k < 10; k++) {
          lock(lk, mat, 0.26 + k * 0.02, 0.014, {
            x: 0.01 + k * 0.006,
            y: 0.035 - k * 0.0035,
            z: s * (0.004 + k * 0.006),
            tz: 0.08 + k * 0.018,
            tx: -s * (0.09 + k * 0.045),
            flatten: 0.48,
            wave: wavy ? 0.028 : 0.014,
            taper: 0.1,
            radial: 16,
          });
        }
        sway(lk);
      }
    }
    if (style === "bob" || style === "wavy_bob") {
      const pts: THREE.Vector2[] = [];
      for (let k = 0; k <= 16; k++) {
        const t = k / 16;
        const r = 0.114 + 0.016 * Math.sin(t * Math.PI * 0.9) + (wavy ? 0.007 * Math.sin(t * 9) : 0);
        pts.push(new THREE.Vector2(r, 0.04 - t * 0.18));
      }
      const skirt = mesh(new THREE.LatheGeometry(pts, 96, Math.PI / 2 + 1.4, Math.PI * 2 - 2.8), mat, hg);
      skirt.scale.set(1.05, 1, 0.94);
      skirt.position.x = -0.004;
      const bobBack = new THREE.Group();
      hg.add(bobBack);
      for (let k = 0; k < 22; k++) {
        const u = (k / 21) * 2 - 1;
        const a = u * 1.2;
        const r = hash(k + 5);
        lock(bobBack, mat, 0.12 + r * 0.035, 0.019, {
          x: -Math.cos(a) * 0.129 * 1.03,
          y: 0.032,
          z: Math.sin(a) * 0.129 * 0.93,
          ty: 0,
          tz: -0.05,
          tx: -Math.sin(a) * 0.12,
          flatten: 0.6,
          wave: wavy ? 0.018 : 0.006,
          taper: 0.2,
          wide: true,
          radial: 16,
        });
      }
      for (const sd of [-1, 1])
        for (let k = 0; k < 9; k++) {
          const r = hash(k * 9 + sd * 4 + 50);
          lock(bobBack, mat, 0.15 + r * 0.03, 0.018, {
            x: -0.012 - k * 0.003,
            y: 0.045 - k * 0.003,
            z: sd * (0.098 + k * 0.0045),
            tz: 0.0,
            tx: -sd * (0.02 + k * 0.012),
            flatten: 0.55,
            wave: wavy ? 0.012 : 0.004,
            taper: 0.18,
            radial: 14,
          });
        }
      sway(bobBack);
    }
    if (style === "ponytail" || style === "short_pony") {
      const tieY = style === "ponytail" ? 0.04 : 0.0;
      const tie = mesh(new THREE.TorusGeometry(0.019, 0.0075, 12, 24), vinyl(0x2a2a2a), hg);
      tie.position.set(-0.108, tieY, 0);
      tie.rotation.y = Math.PI / 2;
      const knot = ball(hg, mat, 0.026, 0.9, 1, 1, 22, 16);
      knot.position.set(-0.104, tieY, 0);
      const tail = new THREE.Group();
      tail.position.copy(tie.position);
      hg.add(tail);
      const len = style === "ponytail" ? 0.32 : 0.12;
      const N = style === "ponytail" ? 14 : 8;
      for (let k = 0; k < N; k++) {
        const u = (k / (N - 1)) * 2 - 1;
        const r = hash(k * 7 + 2);
        lock(tail, mat, len * (0.86 + (1 - Math.abs(u)) * 0.14 + r * 0.06), 0.015 + r * 0.004, {
          x: -0.006 - (k % 2) * 0.005,
          y: (k % 3) * 0.002,
          z: u * 0.022,
          tz: -0.16 - r * 0.06,
          tx: -u * 0.2,
          flatten: 0.8,
          wave: 0.018 + r * 0.012,
          taper: 0.1,
          radial: 18,
        });
      }
      sway(tail);
    }
    if (style === "bun") {
      const bun = ball(hg, mat, 0.054, 1, 1, 1, 36, 26);
      bun.position.set(-0.075, 0.1, 0);
      for (let k = 0; k < 2; k++) {
        const wrap = mesh(new THREE.TorusGeometry(0.043 - k * 0.003, 0.0125, 12, 36), mat, hg);
        wrap.position.copy(bun.position);
        wrap.rotation.set(0.3 + k * 0.5, 0.6 - k * 0.9, k * 0.4);
      }
      const tie = mesh(new THREE.TorusGeometry(0.036, 0.004, 8, 28), vinyl(0x2a2a2a), hg);
      tie.position.copy(bun.position);
      tie.position.y -= 0.03;
      tie.rotation.x = Math.PI / 2 + 0.3;
    }
    if (style === "braid") {
      const braid = new THREE.Group();
      braid.position.set(-0.1, -0.04, 0);
      hg.add(braid);
      for (let k = 0; k < 13; k++) {
        const b = ball(braid, mat, 0.027 - k * 0.0011, 0.9, 1.22, 1.1, 20, 14);
        b.position.set(-0.012 * Math.min(k, 3), -k * 0.028, (k % 2 ? 1 : -1) * 0.007);
        b.rotation.z = (k % 2 ? 1 : -1) * 0.35;
      }
      for (let k = 0; k < 3; k++) {
        lock(braid, mat, 0.06, 0.009, {
          x: -0.036,
          y: -0.37,
          z: (k - 1) * 0.008,
          tz: -0.05,
          tx: (k - 1) * 0.22,
          flatten: 0.8,
          taper: 0.1,
          radial: 10,
        });
      }
      const tie = mesh(new THREE.TorusGeometry(0.0125, 0.0055, 8, 20), vinyl(0x6a4a32), braid);
      tie.position.set(-0.036, -0.368, 0);
      tie.rotation.x = Math.PI / 2;
      sway(braid);
    }
    if (style === "pigtails") {
      for (const s of [-1, 1]) {
        const pt = new THREE.Group();
        pt.position.set(-0.035, -0.01, s * 0.1);
        hg.add(pt);
        const tie = mesh(new THREE.TorusGeometry(0.017, 0.0065, 10, 20), vinyl(0x8a6a48), pt);
        tie.rotation.x = Math.PI / 2;
        const puff = ball(pt, mat, 0.024, 1, 0.8, 1, 20, 14);
        puff.position.y = 0.006;
        for (let k = 0; k < 10; k++) {
          const u = (k / 9) * 2 - 1;
          const r = hash(k * 5 + s * 3 + 9);
          lock(pt, mat, 0.2 + r * 0.03, 0.015, {
            x: u * 0.014,
            y: -0.004,
            z: s * (0.004 + (1 - Math.abs(u)) * 0.002),
            tx: -s * (0.32 + u * 0.05),
            tz: u * 0.12,
            flatten: 0.85,
            wave: 0.014 + r * 0.008,
            taper: 0.12,
            radial: 14,
          });
        }
        sway(pt);
      }
    }
    if (style === "short") {
      // swept fringe strands over the crown + nape and temple locks
      for (let k = 0; k < 16; k++) {
        const u = (k / 15) * 2 - 1;
        const r = hash(k + 31);
        lock(hg, mat, 0.075 + r * 0.012, 0.015, {
          x: 0.036 + (1 - Math.abs(u)) * 0.004,
          y: 0.13 - Math.abs(u) * 0.012,
          z: u * 0.078,
          tz: 1.0 - Math.abs(u) * 0.2,
          tx: -u * 0.4,
          flatten: 0.6,
          taper: 0.18,
          wide: true,
          radial: 14,
        });
      }
      for (const s of [-1, 1])
        for (let k = 0; k < 4; k++) {
          lock(hg, mat, 0.05 + k * 0.004, 0.0125, {
            x: -0.02 + k * 0.026,
            y: 0.075 - Math.abs(k - 1.5) * 0.004,
            z: s * (0.09 - k * 0.002),
            tz: 0.0,
            tx: -s * 0.12,
            flatten: 0.6,
            taper: 0.2,
            radial: 12,
          });
        }
      for (let k = 0; k < 11; k++) {
        const u = (k / 10) * 2 - 1;
        lock(hg, mat, 0.075, 0.0155, {
          x: -0.1 * Math.cos(u * 0.9),
          y: 0.03,
          z: u * 0.078,
          tz: -0.08,
          flatten: 0.6,
          taper: 0.2,
          wide: true,
          radial: 12,
        });
      }
    }
    if (style === "elder_curls") {
      for (let k = 0; k < 36; k++) {
        const a = (k / 36) * Math.PI * 2;
        if (Math.cos(a) > 0.6) continue;
        const c = ball(hg, mat, 0.028, 1, 1, 1, 22, 16);
        c.position.set(Math.cos(a) * 0.1, 0.015 + (k % 4) * 0.03, Math.sin(a) * 0.09);
      }
    }
    if (d.helmet !== undefined) this.setHelmet(true, d.helmet);
  }

  /** Dense face-framing bangs — soft fringe mass, not sparse chips */
  private hairBangs(hg: THREE.Group, mat: THREE.Material, n: number, wavy: boolean) {
    for (let k = 0; k < n; k++) {
      const u = (k / Math.max(1, n - 1)) * 2 - 1;
      const r = hash(k * 11 + 4);
      const a = u * 0.92;
      lock(hg, mat, 0.058 + (1 - Math.abs(u)) * 0.014 + r * 0.008, 0.02, {
        x: 0.078 * Math.cos(a) + 0.016,
        y: 0.108 - Math.abs(u) * 0.008,
        z: 0.105 * Math.sin(a),
        tz: 0.68 + Math.abs(u) * 0.3,
        tx: -u * 0.3,
        flatten: 0.48,
        wave: wavy ? 0.014 : 0.006,
        taper: 0.18,
        wide: true,
        radial: 18,
      });
    }
  }

  setHelmet(on: boolean, color = 0x1e2a48) {
    if (on && !this.helmet) {
      const g = new THREE.Group();
      const m = vinyl(color, { rough: 0.35, sheen: 0.2 });
      const shell = mesh(new THREE.SphereGeometry(0.122, 64, 32, 0, Math.PI * 2, 0, Math.PI / 2), m, g);
      shell.scale.set(1.05, 1.08, 0.95);
      const peak = mesh(new THREE.SphereGeometry(0.08, 32, 16, 0, Math.PI * 2, 0, Math.PI / 2), vinyl(0x141414, { rough: 0.6 }), g);
      peak.scale.set(0.8, 0.12, 1.1);
      peak.position.set(0.1, 0.0, 0);
      const rim = mesh(new THREE.TorusGeometry(0.1255, 0.006, 12, 56), vinyl(0x141414, { rough: 0.5 }), g);
      rim.rotation.x = Math.PI / 2;
      rim.scale.set(1.05, 0.95, 1);
      const strap = mesh(new THREE.TorusGeometry(0.1, 0.004, 8, 32, Math.PI), vinyl(0x1a1a1a), g);
      strap.rotation.set(0, Math.PI / 2, Math.PI);
      strap.position.y = 0.01;
      g.position.set(-0.004, 0.02, 0);
      g.scale.setScalar(this.dress.age === "child" ? 1.22 : 1);
      this.head.add(g);
      this.helmet = g;
    }
    if (this.helmet) this.helmet.visible = on;
  }

  attachPhone(screen: THREE.Material) {
    const g = new THREE.Group();
    const body = new THREE.Mesh(
      new THREE.BoxGeometry(0.016, 0.15, 0.075),
      new THREE.MeshStandardMaterial({ color: 0xd8c8b8, roughness: 0.55 }),
    );
    g.add(body);
    for (const s of [-1, 1]) {
      const bump = new THREE.Mesh(new THREE.CylinderGeometry(0.008, 0.008, 0.016, 10), body.material);
      bump.rotation.z = Math.PI / 2;
      bump.position.set(0, s * 0.072, s * 0.034);
      g.add(bump);
    }
    const scr = new THREE.Mesh(new THREE.PlaneGeometry(0.066, 0.136), screen);
    scr.position.x = 0.0085;
    scr.rotation.set(0, Math.PI / 2, Math.PI);
    g.add(scr);
    g.position.set(0.02, -0.08, 0.02);
    this.handR.add(g);
    this.phone = g;
    return g;
  }

  /** Pose + animate. All angles are about each joint's local axes. */
  update(dt: number, drive: AvatarDrive) {
    this.t += dt;
    const t = this.t;
    const z = (o: THREE.Object3D, a: number, k = 12) => {
      o.rotation.z += (a - o.rotation.z) * Math.min(1, dt * k);
    };
    const x = (o: THREE.Object3D, a: number, k = 12) => {
      o.rotation.x += (a - o.rotation.x) * Math.min(1, dt * k);
    };
    const yv = (o: THREE.Object3D, a: number, k = 12) => {
      o.position.y += (a - o.position.y) * Math.min(1, dt * k);
    };
    const hipBase = 0.9;
    const elderStoop = this.dress.age === "elder" ? -0.12 : 0;
    this.body.rotation.set(0, 0, 0);
    let swing = 0;
    switch (drive.mode) {
      case "walk":
      case "run": {
        const sp = Math.max(0.1, drive.speed ?? 1.2);
        const run = drive.mode === "run";
        const stride = run ? 2.3 : 1.35;
        this.phase += ((sp / (stride * this.scale)) * Math.PI * 2) * dt;
        const ph = this.phase;
        const A = run ? 0.78 : 0.42;
        z(this.thighL, Math.sin(ph) * A, 20);
        z(this.thighR, -Math.sin(ph) * A, 20);
        x(this.thighL, 0, 20);
        x(this.thighR, 0, 20);
        z(this.kneeL, -(0.08 + Math.max(0, Math.cos(ph)) * (run ? 1.3 : 0.75)), 20);
        z(this.kneeR, -(0.08 + Math.max(0, -Math.cos(ph)) * (run ? 1.3 : 0.75)), 20);
        z(this.ankleL, Math.max(0, -Math.sin(ph)) * 0.25 - 0.05, 20);
        z(this.ankleR, Math.max(0, Math.sin(ph)) * 0.25 - 0.05, 20);
        z(this.shoulderL, -Math.sin(ph) * (run ? 0.7 : 0.32), 20);
        z(this.shoulderR, Math.sin(ph) * (run ? 0.7 : 0.32), 20);
        x(this.shoulderL, -0.08);
        x(this.shoulderR, 0.08);
        z(this.elbowL, run ? 1.25 : 0.2 + Math.max(0, -Math.sin(ph)) * 0.25, 20);
        z(this.elbowR, run ? 1.25 : 0.2 + Math.max(0, Math.sin(ph)) * 0.25, 20);
        yv(this.hips, hipBase - (run ? 0.03 : 0.012) + Math.abs(Math.cos(ph)) * (run ? 0.05 : 0.022), 30);
        z(this.spine, (run ? -0.16 : -0.03) + elderStoop);
        this.spine.rotation.y = Math.sin(ph) * (run ? 0.12 : 0.07);
        this.hips.rotation.y = -Math.sin(ph) * 0.06;
        x(this.head, 0);
        swing = Math.sin(ph * 2) * (run ? 0.25 : 0.1);
        break;
      }
      case "ride": {
        const ph = (drive.gaitPhase ?? 0) * Math.PI * 2;
        const gait = drive.gait ?? "halt";
        const tp = drive.twoPoint ?? 0;
        let lift = 0;
        if (gait === "trot") lift = Math.max(0, Math.sin(ph * 2)) * 0.06; // posting
        else if (gait === "canter") lift = Math.sin(ph) * 0.02;
        else if (gait === "walk") lift = Math.sin(ph * 2) * 0.006;
        yv(this.hips, hipBase + lift + tp * 0.1, 25);
        z(this.thighL, 0.75 - tp * 0.2);
        z(this.thighR, 0.75 - tp * 0.2);
        x(this.thighL, 0.32);
        x(this.thighR, -0.32);
        z(this.kneeL, -1.2 - tp * 0.35);
        z(this.kneeR, -1.2 - tp * 0.35);
        z(this.ankleL, 0.2);
        z(this.ankleR, 0.2);
        z(this.spine, -0.06 - tp * 0.55 + (gait === "canter" ? Math.sin(ph) * 0.05 : 0) + elderStoop);
        this.spine.rotation.y = 0;
        this.hips.rotation.y = 0;
        this.spine.rotation.x = -(drive.lean ?? 0) * 0.12;
        z(this.shoulderL, 0.55 + tp * 0.35);
        z(this.shoulderR, 0.55 + tp * 0.35);
        x(this.shoulderL, 0.12);
        x(this.shoulderR, -0.12);
        z(this.elbowL, 0.95 - tp * 0.2);
        z(this.elbowR, 0.95 - tp * 0.2);
        x(this.head, 0);
        swing = Math.sin(ph * 2) * 0.12;
        break;
      }
      case "swim": {
        this.phase += dt * 3;
        const ph = this.phase;
        this.body.rotation.z = -1.25;
        yv(this.hips, hipBase, 8);
        z(this.thighL, Math.sin(ph * 2) * 0.35);
        z(this.thighR, -Math.sin(ph * 2) * 0.35);
        z(this.kneeL, -0.3);
        z(this.kneeR, -0.3);
        z(this.shoulderL, 2.4 + Math.sin(ph) * 0.9, 8);
        z(this.shoulderR, 2.4 + Math.sin(ph + Math.PI) * 0.9, 8);
        z(this.elbowL, 0.3);
        z(this.elbowR, 0.3);
        z(this.spine, 0);
        x(this.head, 0);
        this.head.rotation.z = 0.9;
        swing = Math.sin(ph) * 0.2;
        break;
      }
      case "sit":
      case "phone": {
        yv(this.hips, hipBase, 10);
        z(this.thighL, 1.5);
        z(this.thighR, 1.5);
        x(this.thighL, 0.05);
        x(this.thighR, -0.05);
        z(this.kneeL, -1.45);
        z(this.kneeR, -1.45);
        z(this.ankleL, 0);
        z(this.ankleR, 0);
        z(this.spine, 0.12);
        this.spine.rotation.y = 0;
        this.hips.rotation.y = 0;
        if (drive.mode === "phone") {
          z(this.shoulderL, 0.55);
          z(this.shoulderR, 0.7);
          x(this.shoulderL, 0.32);
          x(this.shoulderR, -0.4);
          z(this.elbowL, 1.75);
          z(this.elbowR, 1.85);
          this.handR.rotation.set(0.0, -0.3, -0.25);
          z(this.head, -0.32);
          this.head.rotation.y = 0.12;
        } else {
          z(this.shoulderL, 0.1);
          z(this.shoulderR, 0.1);
          z(this.elbowL, 0.9);
          z(this.elbowR, 0.9);
          z(this.head, Math.sin(t * 0.5) * 0.05);
        }
        break;
      }
      case "reach": {
        yv(this.hips, hipBase, 10);
        for (const o of [this.thighL, this.thighR, this.kneeL, this.kneeR]) z(o, 0);
        z(this.shoulderR, 1.25);
        z(this.elbowR, 0.25);
        z(this.shoulderL, 0.15);
        z(this.elbowL, 0.3);
        z(this.spine, -0.12);
        x(this.head, 0);
        z(this.head, -0.15);
        break;
      }
      default: {
        // idle: breathing + weight shift
        const br = Math.sin(t * 1.6);
        yv(this.hips, hipBase + br * 0.002, 6);
        z(this.thighL, 0.02 + Math.sin(t * 0.4) * 0.02, 6);
        z(this.thighR, -0.02 - Math.sin(t * 0.4) * 0.02, 6);
        x(this.thighL, 0.03, 6);
        x(this.thighR, -0.03, 6);
        z(this.kneeL, -0.04, 6);
        z(this.kneeR, -0.02, 6);
        z(this.ankleL, 0.02, 6);
        z(this.ankleR, 0.02, 6);
        z(this.shoulderL, 0.05, 6);
        z(this.shoulderR, 0.05, 6);
        x(this.shoulderL, -0.1, 6);
        x(this.shoulderR, 0.1, 6);
        z(this.elbowL, 0.18, 6);
        z(this.elbowR, 0.18, 6);
        z(this.spine, br * 0.01 + elderStoop, 6);
        this.spine.rotation.y *= 0.9;
        this.hips.rotation.y *= 0.9;
        z(this.head, Math.sin(t * 0.3) * 0.04, 4);
        this.head.rotation.y = Math.sin(t * 0.21) * 0.25;
        swing = Math.sin(t * 1.2) * 0.04;
      }
    }
    if (drive.mode !== "swim") this.head.rotation.z *= 1;
    // Soft follow — avoid snappy hair when gait/body swing jumps
    for (const h of this.hairSwing) {
      h.rotation.z += (swing * 0.55 - h.rotation.z) * Math.min(1, dt * 5.5);
      h.rotation.x += (swing * 0.25 - h.rotation.x) * Math.min(1, dt * 5.5);
    }
  }
}

export function makeAvatar(look: PlayerLook, extra: Partial<Dress> = {}) {
  return new Avatar({ ...dressFromLook(look), ...extra });
}

export const AVATAR_HEIGHT = H_FEMALE;
