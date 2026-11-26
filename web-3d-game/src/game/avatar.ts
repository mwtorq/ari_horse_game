import * as THREE from "three";
import { canvasTex, hairMaterial, hex, joint, limb, loft, mesh, strand, v, vinyl, type Ring } from "./dollKit.ts";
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
    eye: l.skin === "dark" ? "#3a2416" : "#5a3a22",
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

const H_FEMALE = 1.68;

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

/** Painted doll face on the head sphere (front of SphereGeometry is u = 0.5) */
function faceTexture(d: Dress) {
  const skin = hex(d.skin);
  const brow = hex(d.hairShade);
  const female = d.sex === "female";
  const child = d.age === "child";
  const elder = d.age === "elder";
  return canvasTex(1024, 512, (g) => {
    g.fillStyle = skin;
    g.fillRect(0, 0, 1024, 512);
    const cx = 512;
    const ey = 252;
    const ex = child ? 54 : 58;
    // soft cheek blush
    for (const s of [-1, 1]) {
      const grd = g.createRadialGradient(cx + s * 78, 300, 2, cx + s * 78, 300, 38);
      grd.addColorStop(0, d.blush);
      grd.addColorStop(1, "rgba(0,0,0,0)");
      g.fillStyle = grd;
      g.fillRect(cx + s * 78 - 40, 260, 80, 80);
    }
    const ew = child ? 32 : 30;
    const eh = child ? 20 : 17;
    for (const s of [-1, 1]) {
      const x = cx + s * ex;
      // eye white
      g.fillStyle = "#fbf8f4";
      g.beginPath();
      g.ellipse(x, ey, ew, eh, 0, 0, Math.PI * 2);
      g.fill();
      // iris + pupil + catch-lights
      g.save();
      g.beginPath();
      g.ellipse(x, ey, ew, eh, 0, 0, Math.PI * 2);
      g.clip();
      const ir = g.createRadialGradient(x, ey + 2, 2, x, ey, 16);
      ir.addColorStop(0, "#1a0e08");
      ir.addColorStop(0.35, d.eye ?? "#5a3a22");
      ir.addColorStop(1, "#2a1a10");
      g.fillStyle = ir;
      g.beginPath();
      g.arc(x, ey + 1, 16, 0, Math.PI * 2);
      g.fill();
      g.fillStyle = "#0c0806";
      g.beginPath();
      g.arc(x, ey + 1, 6.5, 0, Math.PI * 2);
      g.fill();
      g.restore();
      g.fillStyle = "rgba(255,255,255,0.95)";
      g.beginPath();
      g.arc(x + 4, ey - 4, 3.6, 0, Math.PI * 2);
      g.fill();
      g.beginPath();
      g.arc(x - 4, ey + 5, 1.6, 0, Math.PI * 2);
      g.fill();
      // upper lid line + lashes
      g.strokeStyle = "#1a120e";
      g.lineWidth = female ? 4.5 : 3;
      g.lineCap = "round";
      g.beginPath();
      g.ellipse(x, ey + 1, ew + 1, eh + 1, 0, Math.PI * 1.05, Math.PI * 1.95);
      g.stroke();
      if (female) {
        g.lineWidth = 2.4;
        for (let k = 0; k < 3; k++) {
          const a = Math.PI * (1.62 + k * 0.12) * (s > 0 ? 1 : 1);
          const ax = x + s * Math.abs(Math.cos(a)) * (ew - 2) * (k === 2 ? 1 : 0.8);
          const ay = ey - eh * 0.8 + k * 2;
          g.beginPath();
          g.moveTo(ax, ay);
          g.lineTo(ax + s * 7, ay - 6);
          g.stroke();
        }
      }
      // lower lid hint
      g.strokeStyle = "rgba(90,50,40,0.35)";
      g.lineWidth = 1.5;
      g.beginPath();
      g.ellipse(x, ey, ew - 2, eh, 0, Math.PI * 0.15, Math.PI * 0.85);
      g.stroke();
      // brows
      g.strokeStyle = elder ? "#b8b0a8" : brow;
      g.lineWidth = female ? 4.5 : 7;
      g.beginPath();
      g.moveTo(x - s * 22, ey - 30);
      g.quadraticCurveTo(x + s * 2, ey - 42, x + s * 26, ey - 32);
      g.stroke();
      if (elder) {
        g.strokeStyle = "rgba(120,80,60,0.25)";
        g.lineWidth = 1.5;
        g.beginPath();
        g.moveTo(x + s * 30, ey + 2);
        g.lineTo(x + s * 40, ey - 2);
        g.moveTo(x + s * 30, ey + 8);
        g.lineTo(x + s * 40, ey + 8);
        g.stroke();
      }
    }
    // nose shading
    g.strokeStyle = "rgba(120,70,50,0.35)";
    g.lineWidth = 2.5;
    g.beginPath();
    g.moveTo(cx - 9, 300);
    g.quadraticCurveTo(cx, 306, cx + 9, 300);
    g.stroke();
    // lips
    g.fillStyle = female ? d.lip : "rgba(150,80,70,0.55)";
    g.beginPath();
    g.moveTo(cx - 20, 330);
    g.quadraticCurveTo(cx - 8, 322, cx, 326);
    g.quadraticCurveTo(cx + 8, 322, cx + 20, 330);
    g.quadraticCurveTo(cx, 344, cx - 20, 330);
    g.fill();
    g.strokeStyle = "rgba(60,20,20,0.45)";
    g.lineWidth = 1.6;
    g.beginPath();
    g.moveTo(cx - 19, 330);
    g.quadraticCurveTo(cx, 334, cx + 19, 330);
    g.stroke();
  });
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
    const hipY = 0.9;
    this.hipY = hipY * this.scale;
    this.hips = joint(this.body, 0, hipY, 0, "hips");
    this.spine = joint(this.hips, 0, 0.12, 0, "spine");
    this.neck = joint(this.spine, 0, 0.385, 0, "neck");
    this.head = joint(this.neck, 0.005, 0.135, 0, "head");
    const sw = male ? 0.182 : 0.163;
    this.shoulderL = joint(this.spine, 0, 0.345, -sw, "shL");
    this.shoulderR = joint(this.spine, 0, 0.345, sw, "shR");
    this.elbowL = joint(this.shoulderL, 0, -0.27, 0, "elL");
    this.elbowR = joint(this.shoulderR, 0, -0.27, 0, "elR");
    this.handL = joint(this.elbowL, 0, -0.235, 0, "haL");
    this.handR = joint(this.elbowR, 0, -0.235, 0, "haR");
    const hw = male ? 0.085 : 0.092;
    this.thighL = joint(this.hips, 0, -0.03, -hw, "thL");
    this.thighR = joint(this.hips, 0, -0.03, hw, "thR");
    this.kneeL = joint(this.thighL, 0, -0.43, 0, "knL");
    this.kneeR = joint(this.thighR, 0, -0.43, 0, "knR");
    this.ankleL = joint(this.kneeL, 0, -0.4, 0, "anL");
    this.ankleR = joint(this.kneeR, 0, -0.4, 0, "anR");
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
    const skin = vinyl(d.skin, { rough: 0.55 });
    const shirtTex = shirtTexture(d.shirt);
    const shirt = vinyl(d.shirt.base, { rough: 0.72, map: shirtTex });
    if (shirtTex) shirt.color.set(0xffffff);
    const pants = vinyl(d.pants.color, { rough: 0.78 });
    let limbShirt = shirt;
    if (shirtTex) {
      const lt = shirtTex.clone();
      lt.repeat.set(3, 4);
      lt.needsUpdate = true;
      limbShirt = shirt.clone();
      limbShirt.map = lt;
    }
    const shoeMat = vinyl(d.shoes.color || d.skin, { rough: 0.5 });

    // ---- pelvis (hips local) — loft along +Y, rx lateral, ry front/back
    const hipW = male ? 0.126 : 0.14;
    const pelvisRings: Ring[] = [
      { c: v(0.0, -0.13, 0), rx: 0.02, ry: 0.03 },
      { c: v(0.0, -0.1, 0), rx: 0.11, ry: 0.075 },
      { c: v(-0.005, -0.03, 0), rx: hipW, ry: 0.098 },
      { c: v(0, 0.05, 0), rx: hipW - 0.01, ry: 0.09 },
      { c: v(0.005, 0.14, 0), rx: male ? 0.122 : 0.102, ry: 0.075 },
    ];
    const short = d.pants.length === "short";
    const pelvisGeo = loft(pelvisRings, { radial: 32, side: v(0, 0, 1), subdiv: 4 });
    mesh(pelvisGeo, d.shirt.sleeves === "none" && d.pants.color === d.shirt.base ? pants : pants, this.hips);
    if (d.pants.belt) {
      const belt = mesh(new THREE.TorusGeometry(1, 0.11, 10, 36), vinyl(d.pants.belt, { rough: 0.5 }), this.hips);
      belt.scale.set(male ? 0.123 : 0.11, male ? 0.123 : 0.11, 0.08);
      belt.rotation.x = Math.PI / 2;
      belt.scale.set(male ? 0.124 : 0.112, 0.081, 0.12);
      belt.position.y = 0.125;
      const buckle = mesh(new THREE.CylinderGeometry(0.016, 0.016, 0.012, 16), vinyl(0xc8b070, { rough: 0.3 }), this.hips);
      buckle.rotation.z = Math.PI / 2;
      buckle.position.set(0.082, 0.125, 0);
      const buckleRing = mesh(new THREE.TorusGeometry(0.014, 0.003, 8, 20), vinyl(0xc8b070, { rough: 0.3 }), this.hips);
      buckleRing.rotation.y = Math.PI / 2;
      buckleRing.position.set(0.088, 0.125, 0);
    }

    // ---- torso (spine local) — narrow Barbie waist → chest → soft shoulders
    const bust = male ? 0 : child ? 0 : 0.016;
    const chestW = male ? 0.165 : 0.138;
    const torsoRings: Ring[] = [
      { c: v(0.004, -0.02, 0), rx: male ? 0.122 : 0.1, ry: 0.075 },
      { c: v(0.004, 0.05, 0), rx: male ? 0.12 : 0.092, ry: 0.07 },
      { c: v(0.005, 0.1, 0), rx: male ? 0.122 : 0.09, ry: 0.072 },
      { c: v(0.008 + bust * 0.5, 0.16, 0), rx: chestW - 0.012, ry: 0.086 + bust },
      { c: v(0.006 + bust * 0.6, 0.235, 0), rx: chestW, ry: 0.09 + bust * 0.8 },
      { c: v(-0.002, 0.29, 0), rx: male ? 0.175 : 0.155, ry: 0.08 },
      { c: v(-0.004, 0.325, 0), rx: male ? 0.19 : 0.168, ry: 0.076 },
      { c: v(-0.006, 0.36, 0), rx: male ? 0.12 : 0.098, ry: 0.058 },
      { c: v(-0.004, 0.39, 0), rx: 0.048, ry: 0.042 },
    ];
    const torsoGeo = loft(torsoRings, { radial: 32, side: v(0, 0, 1), subdiv: 4 });
    if (shirtTex) planarUV(torsoGeo, 3.2);
    mesh(torsoGeo, d.shirt.sleeves === "none" ? skin : shirt, this.spine);
    if (d.shirt.sleeves === "none") {
      const top = mesh(loft(torsoRings.slice(2, 5), { radial: 32, side: v(0, 0, 1), subdiv: 3 }), shirt, this.spine);
      top.scale.set(1.02, 1, 1.02);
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
    if (d.shirt.label.includes("show")) {
      // soft rounded collar points
      for (const s of [-1, 1]) {
        const col = mesh(
          loft(
            [
              { c: v(0, 0, 0), rx: 0.028, ry: 0.008 },
              { c: v(0.022, 0.002, s * 0.01), rx: 0.024, ry: 0.007 },
              { c: v(0.042, -0.002, s * 0.028), rx: 0.01, ry: 0.005 },
            ],
            { radial: 16, side: v(0, 1, 0), subdiv: 2 },
          ),
          vinyl(0xf4f0e8),
          this.spine,
        );
        col.position.set(0.04, 0.365, s * 0.02);
        col.rotation.set(s * 0.35, s * 0.45, -0.35);
      }
    }
    if (d.shirt === SHIRTS.hoodie) {
      const hood = mesh(new THREE.TorusGeometry(0.075, 0.03, 12, 28), shirt, this.spine);
      hood.position.set(-0.03, 0.37, 0);
      hood.rotation.set(Math.PI / 2, 0.5, 0);
      hood.scale.set(1, 1.15, 1);
    }
    if (d.apron) {
      const ap = mesh(
        loft(
          [
            { c: v(0, 0.2, 0), rx: 0.006, ry: 0.1 },
            { c: v(0, 0, 0), rx: 0.007, ry: 0.112 },
            { c: v(0, -0.2, 0), rx: 0.006, ry: 0.108 },
          ],
          { radial: 16, side: v(0, 0, 1), subdiv: 2 },
        ),
        vinyl(d.apron, { rough: 0.85 }),
        this.spine,
      );
      ap.position.set(0.1, 0.05, 0);
    }

    // ---- neck + head (smooth sphere, soft chin taper)
    const neck = mesh(limb(0.14, [[0, 0.04], [0.5, 0.038], [1, 0.035]], { radial: 20 }), skin, this.neck);
    neck.rotation.x = Math.PI;
    neck.position.y = -0.02;
    const headGeo = new THREE.SphereGeometry(0.1, 56, 40);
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
    const headMat = vinyl(0xffffff, { rough: 0.55, map: faceTexture(d) });
    const headMesh = mesh(headGeo, headMat, this.head);
    headMesh.scale.setScalar(child ? 1.22 : 1);
    this.head.scale.setScalar(1.14);
    const nose = mesh(new THREE.SphereGeometry(0.009, 16, 12), skin, this.head);
    nose.scale.set(0.9, 1.5, 0.85);
    nose.position.set(0.094 * (child ? 1.22 : 1), -0.018, 0);
    for (const s of [-1, 1]) {
      const ear = mesh(new THREE.SphereGeometry(0.022, 16, 12), skin, this.head);
      ear.scale.set(0.6, 1.2, 0.45);
      ear.position.set(-0.005, -0.004, s * 0.084 * (child ? 1.22 : 1));
    }
    this.buildHair(child ? 1.22 : 1);
    if (d.hat) {
      const brim = mesh(new THREE.CylinderGeometry(0.16, 0.16, 0.01, 36), vinyl(d.hat, { rough: 0.7 }), this.head);
      brim.position.y = 0.085;
      const crown = mesh(new THREE.CylinderGeometry(0.085, 0.1, 0.09, 32), vinyl(d.hat, { rough: 0.7 }), this.head);
      crown.position.y = 0.13;
    }

    // ---- arms (slender Barbie limbs + soft shoulder/elbow blends)
    const sleeveMat = d.shirt.sleeves === "long" ? shirt : skin;
    for (const [sh, el, ha, side] of [
      [this.shoulderL, this.elbowL, this.handL, -1],
      [this.shoulderR, this.elbowR, this.handR, 1],
    ] as [THREE.Group, THREE.Group, THREE.Group, number][]) {
      const cap = mesh(new THREE.SphereGeometry(male ? 0.048 : 0.042, 22, 16), sleeveMat, sh);
      cap.scale.set(1.05, 0.85, 1.0);
      const up = mesh(
        limb(0.27, [[0, male ? 0.044 : 0.038], [0.4, male ? 0.04 : 0.034], [0.75, 0.032], [1, 0.028]], { radial: 22 }),
        sleeveMat,
        sh,
      );
      if (d.shirt.sleeves === "long") up.material = limbShirt;
      if (d.shirt.sleeves === "short") {
        const sl = mesh(limb(0.12, [[0, male ? 0.048 : 0.042], [1, male ? 0.044 : 0.038]], { radial: 22 }), limbShirt, sh);
        sl.position.y = 0.005;
      }
      const elbowBall = mesh(new THREE.SphereGeometry(0.03, 20, 14), d.shirt.sleeves === "long" ? limbShirt : skin, el);
      elbowBall.scale.set(1, 1.05, 0.95);
      const fore = mesh(
        limb(0.235, [[0, 0.03], [0.35, 0.029], [0.8, 0.024], [1, 0.02]], { radial: 20, forward: 0.004 }),
        d.shirt.sleeves === "long" ? limbShirt : skin,
        el,
      );
      void fore;
      if (d.shirt.sleeves === "long") {
        const cuff = mesh(new THREE.CylinderGeometry(0.024, 0.024, 0.02, 18), shirt, el);
        cuff.position.y = -0.225;
      }
      const hand = mesh(new THREE.SphereGeometry(1, 22, 16), skin, ha);
      hand.scale.set(0.022, 0.042, 0.013);
      hand.position.set(0, -0.04, 0);
      const fingers = mesh(new THREE.SphereGeometry(1, 16, 12), skin, ha);
      fingers.scale.set(0.02, 0.028, 0.011);
      fingers.position.set(0.004, -0.078, 0);
      const thumb = mesh(limb(0.04, [[0, 0.007], [1, 0.005]], { radial: 12 }), skin, ha);
      thumb.position.set(0.014, -0.02, -side * 0.006);
      thumb.rotation.z = 0.5;
    }

    // ---- legs (long slender thighs, soft knee blends)
    for (const [th, kn, an] of [
      [this.thighL, this.kneeL, this.ankleL],
      [this.thighR, this.kneeR, this.ankleR],
    ] as [THREE.Group, THREE.Group, THREE.Group][]) {
      const thighR0 = male ? 0.072 : 0.074;
      const hipBlend = mesh(new THREE.SphereGeometry(thighR0 + 0.008, 22, 16), short ? skin : pants, th);
      hipBlend.scale.set(1.05, 0.7, 1.0);
      hipBlend.position.y = 0.02;
      const thigh = mesh(
        limb(0.43, [[0, thighR0], [0.2, thighR0 - 0.004], [0.55, 0.056], [0.85, 0.048], [1, 0.044]], { radial: 24 }),
        short ? skin : pants,
        th,
      );
      void thigh;
      if (short) {
        const s = mesh(limb(0.17, [[0, thighR0 + 0.005], [1, thighR0 - 0.004]], { radial: 22 }), pants, th);
        s.position.y = 0.01;
      }
      const knee = mesh(new THREE.SphereGeometry(0.044, 22, 16), short ? skin : pants, kn);
      knee.scale.set(1, 1.08, 0.95);
      const shin = mesh(
        limb(0.4, [[0, 0.043], [0.25, 0.046], [0.55, 0.038], [0.9, 0.028], [1, 0.026]], { radial: 22, forward: -0.012 }),
        short ? skin : pants,
        kn,
      );
      void shin;
      if (d.pants.patch) {
        const patch = mesh(new THREE.SphereGeometry(0.05, 16, 12), vinyl(d.pants.patch, { rough: 0.85 }), kn);
        patch.scale.set(0.95, 1.4, 0.96);
        patch.position.set(0, -0.02, 0);
      }
      const sh = d.shoes;
      if (sh.height > 0) {
        const bootLen = Math.min(0.39, sh.height);
        const boot = mesh(limb(bootLen, [[0, 0.04], [0.7, 0.033], [1, 0.032]], { radial: 20 }), shoeMat, kn);
        boot.position.y = -0.4 + bootLen;
        if (sh.height > 0.3) {
          const top = mesh(new THREE.TorusGeometry(0.04, 0.005, 8, 24), shoeMat, kn);
          top.rotation.x = Math.PI / 2;
          top.position.y = -0.4 + bootLen;
        }
      }
      const footMat = sh.height > 0 ? shoeMat : skin;
      const foot = mesh(
        loft(
          [
            { c: v(-0.045, 0.035, 0), rx: 0.028, ry: 0.033 },
            { c: v(0.0, 0.035, 0), rx: 0.036, ry: 0.038 },
            { c: v(0.07, 0.025, 0), rx: 0.038, ry: 0.024 },
            { c: v(0.135, 0.018, 0), rx: 0.032, ry: 0.016 },
            { c: v(0.16, 0.016, 0), rx: 0.018, ry: 0.011 },
          ],
          { radial: 20, side: v(0, 0, 1), subdiv: 3 },
        ),
        footMat,
        an,
      );
      foot.position.set(-0.02, -0.035, 0);
      if (sh.heel) {
        const heel = mesh(new THREE.CylinderGeometry(0.022, 0.028, 0.035, 14), vinyl(0x2a1a10), an);
        heel.position.set(-0.05, -0.024, 0);
      }
      if (sh.laced) {
        const lace = mesh(new THREE.CylinderGeometry(0.004, 0.004, 0.05, 10), vinyl(0xe8dccc), an);
        lace.rotation.z = Math.PI / 2 - 0.4;
        lace.position.set(0.04, -0.03, 0);
      }
      if (sh.height === 0 && d.shoes.color === 0) foot.material = skin;
    }
    if (d.age === "elder") this.spine.rotation.z = -0.12;
  }

  private buildHair(hs: number) {
    const d = this.dress;
    const mat = hairMaterial(d.hairColor);
    const hg = new THREE.Group();
    hg.scale.setScalar(hs);
    this.head.add(hg);
    const style = d.hair;
    const longCut = !(style === "short" || style === "short_pony" || style === "cap" || style === "elder_curls");
    // sculpted crown volume (Barbie solid hair mass)
    const crown = mesh(new THREE.SphereGeometry(0.11, 56, 32, 0, Math.PI * 2, 0, 0.88), mat, hg);
    crown.scale.set(1.06, 1.2, 0.94);
    crown.position.set(-0.004, 0.006, 0);
    const gap = longCut ? 0.92 : 1.05;
    const back = mesh(
      new THREE.SphereGeometry(0.112, 56, 32, Math.PI + gap, Math.PI * 2 - gap * 2, 0.78, longCut ? 1.2 : 0.92),
      mat,
      hg,
    );
    back.scale.set(1.05, 1.18, 0.94);
    back.position.set(-0.004, 0.002, 0);
    if (style === "bob" || style === "wavy_bob") {
      const bangs = mesh(new THREE.SphereGeometry(0.11, 48, 16, Math.PI - 0.95, 1.9, 0.72, 0.34), mat, hg);
      bangs.scale.set(1.06, 1.18, 0.95);
      bangs.position.set(-0.002, 0.002, 0);
    }
    const sway = (o: THREE.Object3D) => this.hairSwing.push(o);
    const wavy = style === "wavy_long" || style === "wavy_bob";
    const bump = wavy ? (i: number, a: number) => 0.01 * Math.sin(i * 1.4 + a * 2) : undefined;
    if (style === "long" || style === "wavy_long") {
      const fall = new THREE.Group();
      fall.position.set(-0.04, 0.01, 0);
      hg.add(fall);
      mesh(
        loft(
          [
            { c: v(-0.02, 0.06, 0), rx: 0.095, ry: 0.052 },
            { c: v(-0.055, -0.04, 0), rx: 0.11, ry: 0.052 },
            { c: v(-0.08, -0.16, 0), rx: 0.125, ry: 0.038 },
            { c: v(-0.092, -0.3, 0), rx: 0.12, ry: 0.028 },
            { c: v(-0.088, -0.4, 0), rx: 0.085, ry: 0.016 },
          ],
          { radial: 28, side: v(0, 0, 1), bump, subdiv: 5 },
        ),
        mat,
        fall,
      );
      // overlapping ribbon locks for sculpted ridges
      for (const s of [-1, 0, 1]) {
        const ribbon = mesh(strand(0.36, 0.028, { radial: 16, flatten: 0.42, wave: wavy ? 0.025 : 0.012, taper: 0.15 }), mat, fall);
        ribbon.position.set(-0.02, -0.02, s * 0.04);
        ribbon.rotation.set(0.1 * s, 0, 0.15);
      }
      sway(fall);
      for (const s of [-1, 1]) {
        const lock = new THREE.Group();
        lock.position.set(0.0, -0.02, s * 0.09);
        hg.add(lock);
        mesh(
          loft(
            [
              { c: v(0, 0.04, 0), rx: 0.022, ry: 0.036 },
              { c: v(0.012, -0.08, s * 0.012), rx: 0.024, ry: 0.036 },
              { c: v(0.032, -0.2, s * 0.032), rx: 0.018, ry: 0.03 },
              { c: v(0.038, -0.3, s * 0.038), rx: 0.006, ry: 0.014 },
            ],
            { radial: 20, side: v(1, 0, 0), bump, subdiv: 4 },
          ),
          mat,
          lock,
        );
      }
    }
    if (style === "bob" || style === "wavy_bob") {
      const pts: THREE.Vector2[] = [];
      for (let k = 0; k <= 10; k++) {
        const t = k / 10;
        const r = 0.114 + 0.016 * Math.sin(t * Math.PI * 0.9) + (wavy ? 0.007 * Math.sin(t * 9) : 0);
        pts.push(new THREE.Vector2(r, 0.04 - t * 0.18));
      }
      const skirt = mesh(new THREE.LatheGeometry(pts, 48, Math.PI / 2 + 0.95, Math.PI * 2 - 1.9), mat, hg);
      skirt.scale.set(1.04, 1, 0.93);
      skirt.position.x = -0.004;
    }
    if (style === "ponytail" || style === "short_pony") {
      const tie = mesh(new THREE.TorusGeometry(0.018, 0.007, 10, 20), vinyl(0x2a2a2a), hg);
      tie.position.set(-0.108, style === "ponytail" ? 0.04 : 0.0, 0);
      tie.rotation.y = Math.PI / 2;
      const tail = new THREE.Group();
      tail.position.copy(tie.position);
      hg.add(tail);
      const len = style === "ponytail" ? 0.32 : 0.12;
      const t = mesh(strand(len, 0.034, { radial: 18, flatten: 0.55, wave: 0.015, taper: 0.12 }), mat, tail);
      t.rotation.z = -0.12;
      // secondary volume strand
      if (style === "ponytail") {
        const t2 = mesh(strand(len * 0.92, 0.026, { radial: 16, flatten: 0.5, wave: 0.02, taper: 0.1 }), mat, tail);
        t2.position.set(0.01, 0, 0.015);
        t2.rotation.z = -0.18;
      }
      sway(tail);
    }
    if (style === "bun") {
      const bun = mesh(new THREE.SphereGeometry(0.054, 24, 18), mat, hg);
      bun.position.set(-0.075, 0.1, 0);
      const wrap = mesh(new THREE.TorusGeometry(0.042, 0.013, 10, 24), mat, hg);
      wrap.position.copy(bun.position);
      wrap.rotation.set(0.3, 0.6, 0);
    }
    if (style === "braid") {
      const braid = new THREE.Group();
      braid.position.set(-0.1, -0.04, 0);
      hg.add(braid);
      for (let k = 0; k < 9; k++) {
        const b = mesh(new THREE.SphereGeometry(0.026 - k * 0.0016, 16, 12), mat, braid);
        b.scale.set(0.9, 1.25, 1.1);
        b.position.set(-0.012 * Math.min(k, 3), -k * 0.04, (k % 2 ? 1 : -1) * 0.006);
      }
      const tie = mesh(new THREE.TorusGeometry(0.012, 0.005, 8, 16), vinyl(0xc04a5a), braid);
      tie.position.set(-0.036, -0.36, 0);
      tie.rotation.x = Math.PI / 2;
      sway(braid);
    }
    if (style === "pigtails") {
      for (const s of [-1, 1]) {
        const pt = new THREE.Group();
        pt.position.set(-0.035, -0.01, s * 0.1);
        hg.add(pt);
        const tie = mesh(new THREE.TorusGeometry(0.016, 0.006, 10, 16), vinyl(0xd06a8a), pt);
        tie.rotation.x = Math.PI / 2;
        const t = mesh(strand(0.22, 0.03, { radial: 16, flatten: 0.5, wave: 0.015 }), mat, pt);
        t.rotation.x = -s * 0.35;
        sway(pt);
      }
    }
    if (style === "short") {
      for (let k = 0; k < 8; k++) {
        const tuft = mesh(new THREE.SphereGeometry(0.028, 14, 12), mat, hg);
        const a = -0.7 + k * 0.2;
        tuft.position.set(0.05 - Math.abs(a) * 0.05, 0.1, a * 0.08);
        tuft.scale.set(1.35, 0.55, 1.05);
      }
    }
    if (style === "elder_curls") {
      for (let k = 0; k < 20; k++) {
        const c = mesh(new THREE.SphereGeometry(0.03, 14, 12), mat, hg);
        const a = (k / 20) * Math.PI * 2;
        if (Math.cos(a) > 0.6) continue;
        c.position.set(Math.cos(a) * 0.1, 0.02 + (k % 3) * 0.035, Math.sin(a) * 0.09);
      }
    }
    if (d.helmet !== undefined) this.setHelmet(true, d.helmet);
  }

  setHelmet(on: boolean, color = 0x1e2a48) {
    if (on && !this.helmet) {
      const g = new THREE.Group();
      const m = vinyl(color, { rough: 0.35, sheen: 0.2 });
      const shell = mesh(new THREE.SphereGeometry(0.122, 40, 24, 0, Math.PI * 2, 0, Math.PI / 2), m, g);
      shell.scale.set(1.05, 1.08, 0.95);
      const peak = mesh(new THREE.SphereGeometry(0.08, 24, 12, 0, Math.PI * 2, 0, Math.PI / 2), vinyl(0x141414, { rough: 0.6 }), g);
      peak.scale.set(0.8, 0.12, 1.1);
      peak.position.set(0.1, 0.0, 0);
      const strap = mesh(new THREE.TorusGeometry(0.1, 0.004, 8, 24, Math.PI), vinyl(0x1a1a1a), g);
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
      new THREE.MeshStandardMaterial({ color: 0xf4b8c8, roughness: 0.55 }),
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
    for (const h of this.hairSwing) {
      h.rotation.z += (swing * 0.6 - h.rotation.z) * Math.min(1, dt * 8);
      h.rotation.x += (swing * 0.3 - h.rotation.x) * Math.min(1, dt * 8);
    }
  }
}

export function makeAvatar(look: PlayerLook, extra: Partial<Dress> = {}) {
  return new Avatar({ ...dressFromLook(look), ...extra });
}

export const AVATAR_HEIGHT = H_FEMALE;
