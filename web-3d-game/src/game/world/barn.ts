import * as THREE from "three";
import { DEFAULT_FARM_NAME } from "../systems/appearance.ts";
import { Textures, cloneTex } from "../materials.ts";
import { addBoardRhythm, beveledBoxGeo, localToWorld, taperedPostGeo, wallWithOpenings, type WorldBuilder } from "./builders.ts";
import { L } from "./layout.ts";

export type StallSlot = {
  index: number;
  /** where the horse stands (world) */
  x: number;
  z: number;
  /** yaw so the horse faces the aisle */
  yaw: number;
  /** where you stand to interact, in the aisle (world) */
  frontX: number;
  frontZ: number;
  setPlate: (text: string) => void;
  /** physics tag of the sliding door's collider */
  doorTag: string;
  setDoor: (open: boolean) => void;
  /** show/hide feed in the stall feeder; kind tints the pile */
  setFeed: (on: boolean, kind?: "hay" | "grain" | "carrot" | "apple" | "mash") => void;
  /** trough water level 0–1 */
  setWater: (level: number) => void;
  getWater: () => number;
  inside: (x: number, z: number) => boolean;
  /** keep a horse body inside the stall */
  clampPos: (x: number, z: number) => { x: number; z: number };
  /** random idle spot inside the stall */
  wanderPoint: () => { x: number; z: number };
  feeder: { x: number; z: number };
  trough: { x: number; z: number };
};

export type WaterTrough = {
  x: number;
  z: number;
  setWater: (level: number) => void;
  getWater: () => number;
};

export type BarnInfo = {
  stalls: StallSlot[];
  aisleSpot: { x: number; z: number; yaw: number };
  /** world position where the hose leaves the reel */
  hoseReel: { x: number; y: number; z: number };
  yardTrough: WaterTrough;
  insideTest: (x: number, z: number) => boolean;
  /** 0 = freshly painted, 1 = inherited run-down look */
  setWeathered: (t: number) => void;
  setFarmName: (name: string) => void;
};

/** Flat wall plaque that stays axis-aligned (not a billboard sprite). */
function wallPlaque(
  parent: THREE.Object3D,
  text: string,
  x: number,
  y: number,
  z: number,
  rotY: number,
  scale = 1,
) {
  const c = document.createElement("canvas");
  c.width = 512;
  c.height = 128;
  const ctx = c.getContext("2d")!;
  ctx.fillStyle = "#f6ead4";
  ctx.fillRect(0, 0, 512, 128);
  ctx.strokeStyle = "#7a5636";
  ctx.lineWidth = 10;
  ctx.strokeRect(5, 5, 502, 118);
  ctx.fillStyle = "#4a2e1e";
  ctx.textAlign = "center";
  ctx.textBaseline = "middle";
  let size = 52;
  do ctx.font = `bold ${size}px Georgia, serif`;
  while (ctx.measureText(text).width > 460 && (size -= 4) > 22);
  ctx.fillText(text, 256, 66);
  const tex = new THREE.CanvasTexture(c);
  tex.colorSpace = THREE.SRGBColorSpace;
  const board = new THREE.Mesh(
    new THREE.BoxGeometry(2.4 * scale, 0.6 * scale, 0.05),
    [
      new THREE.MeshStandardMaterial({ color: 0x7a5636, roughness: 0.85 }),
      new THREE.MeshStandardMaterial({ color: 0x7a5636, roughness: 0.85 }),
      new THREE.MeshStandardMaterial({ color: 0x7a5636, roughness: 0.85 }),
      new THREE.MeshStandardMaterial({ color: 0x7a5636, roughness: 0.85 }),
      new THREE.MeshStandardMaterial({ map: tex, roughness: 0.7 }),
      new THREE.MeshStandardMaterial({ color: 0x7a5636, roughness: 0.85 }),
    ],
  );
  board.position.set(x, y, z);
  board.rotation.set(0, rotY, 0);
  parent.add(board);
  return board;
}

/** Open corner feeder — food pile sits in the bowl so you can see it from the aisle. */
function openFeeder(parent: THREE.Object3D, mat: THREE.Material, lx: number, ly: number, lz: number) {
  const g = new THREE.Group();
  g.position.set(lx, ly, lz);
  const w = 0.95;
  const d = 0.55;
  const h = 0.38;
  const wallT = 0.045;
  const bottom = new THREE.Mesh(new THREE.BoxGeometry(w, 0.05, d), mat);
  bottom.position.y = 0.025;
  g.add(bottom);
  for (const [px, pz, sw, sd] of [
    [0, d / 2 - wallT / 2, w, wallT],
    [0, -d / 2 + wallT / 2, w, wallT],
    [w / 2 - wallT / 2, 0, wallT, d],
    [-w / 2 + wallT / 2, 0, wallT, d],
  ] as [number, number, number, number][]) {
    const wall = new THREE.Mesh(new THREE.BoxGeometry(sw, h, sd), mat);
    wall.position.set(px, h / 2, pz);
    g.add(wall);
  }
  // Food pile: soft lumpy mound (visible above the rim when full)
  const feedGroup = new THREE.Group();
  feedGroup.visible = false;
  const feedMat = new THREE.MeshStandardMaterial({ color: 0xd8b060, roughness: 0.92 });
  const mound = new THREE.Mesh(new THREE.SphereGeometry(0.28, 16, 12), feedMat);
  mound.scale.set(1.35, 0.55, 0.95);
  mound.position.set(0, 0.16, 0);
  feedGroup.add(mound);
  // Extra flakes / kernels for readable “food” detail
  for (let i = 0; i < 7; i++) {
    const flake = new THREE.Mesh(
      i % 2 === 0 ? new THREE.BoxGeometry(0.14, 0.035, 0.08) : new THREE.SphereGeometry(0.045, 10, 8),
      feedMat,
    );
    const a = (i / 7) * Math.PI * 2;
    flake.position.set(Math.cos(a) * 0.18, 0.12 + (i % 3) * 0.03, Math.sin(a) * 0.12);
    flake.rotation.set(Math.random() * 0.6, a, Math.random() * 0.4);
    feedGroup.add(flake);
  }
  g.add(feedGroup);
  parent.add(g);
  const tint: Record<string, number> = {
    hay: 0xc8b050,
    grain: 0xe0b048,
    carrot: 0xe87830,
    apple: 0xc05040,
    mash: 0xb89050,
  };
  return {
    group: g,
    setFeed: (on: boolean, kind: "hay" | "grain" | "carrot" | "apple" | "mash" = "hay") => {
      feedGroup.visible = on;
      feedMat.color.set(tint[kind] ?? 0xd8b060);
      // Hay sits higher/fluffier; grain sits lower and denser
      const loft = kind === "hay" ? 1 : kind === "mash" ? 0.85 : 0.7;
      mound.scale.set(1.35, 0.45 * loft + 0.12, 0.95);
      mound.position.y = 0.1 + 0.08 * loft;
    },
  };
}

/** Open metal trough with rounded ends — water surface visible from above. */
function openTrough(
  parent: THREE.Object3D,
  mat: THREE.Material,
  waterMat: THREE.MeshStandardMaterial,
  lx: number,
  ly: number,
  lz: number,
  w: number,
  d: number,
  h: number,
) {
  const g = new THREE.Group();
  g.position.set(lx, ly, lz);
  const wallT = 0.055;
  const r = d / 2;
  const bodyLen = Math.max(0.05, w - d);
  const body = new THREE.Mesh(new THREE.CylinderGeometry(r, r, bodyLen, 18, 1, false, 0, Math.PI), mat);
  body.rotation.z = Math.PI / 2;
  body.rotation.x = Math.PI;
  body.position.y = h * 0.42;
  body.scale.set(1, h / Math.max(d, 0.01), 1);
  g.add(body);
  for (const sx of [-1, 1]) {
    const end = new THREE.Mesh(new THREE.SphereGeometry(r, 14, 10, 0, Math.PI * 2, 0, Math.PI / 2), mat);
    end.rotation.x = Math.PI;
    end.position.set(sx * (bodyLen / 2), h * 0.42, 0);
    end.scale.set(1, (h / Math.max(d, 0.01)) * 0.92, 1);
    g.add(end);
  }
  const rim = new THREE.Mesh(new THREE.TorusGeometry((w - wallT) / 2, wallT * 0.45, 6, 28), mat);
  rim.rotation.x = Math.PI / 2;
  rim.scale.set(1, d / Math.max(w, 0.01), 1);
  rim.position.y = h - 0.02;
  g.add(rim);
  // Water capsule sits inside the basin: footprint inset from walls; fill scales
  // local X (world Y after Rz) so height grows without overflowing the rim.
  const inset = wallT * 1.45;
  const waterR = Math.max(0.06, d / 2 - inset);
  const waterLen = Math.max(0.05, w - d - inset * 2);
  const water = new THREE.Mesh(new THREE.CapsuleGeometry(waterR, waterLen, 6, 12), waterMat);
  water.rotation.z = Math.PI / 2;
  // After Rz(π/2): local X → world −Y (height), local Y → world X (length), local Z → world Z (width).
  const floorY = 0.04;
  const rimClear = 0.1;
  const maxFill = Math.max(0.06, h - floorY - rimClear);
  const thin = 0.035;
  water.scale.set(thin / (2 * waterR), 1, 1);
  water.position.y = floorY + thin / 2;
  water.visible = false;
  g.add(water);
  parent.add(g);
  let waterLvl = 0;
  /** Logical fill used by gameplay (drinks / hose). Visual mesh chases this. */
  let waterWant = 0;
  return {
    group: g,
    setWater: (level: number) => {
      waterWant = Math.max(0, Math.min(1, level));
    },
    // Must return the logical level — returning the animating mesh level made
    // freshly filled troughs read as empty and drinks drain while still filling.
    getWater: () => waterWant,
    tick: (_t: number, dt: number) => {
      if (waterLvl === waterWant) return;
      waterLvl += Math.sign(waterWant - waterLvl) * Math.min(Math.abs(waterWant - waterLvl), dt * 1.4);
      water.visible = waterLvl > 0.02;
      const fill = Math.max(thin, waterLvl * maxFill);
      water.scale.x = fill / (2 * waterR);
      water.scale.y = 1;
      water.scale.z = 1;
      water.position.y = floorY + fill / 2;
    },
  };
}

const BW = 24;
const BD = 30;
const BH = 6.2;

export function buildBarn(wb: WorldBuilder): BarnInfo {
  let drawSign: (name: string) => void = () => {};
  const frame = { x: L.barn.x, z: L.barn.z, rotY: 0, baseY: 0 };
  const g = new THREE.Group();
  g.position.set(frame.x, 0, frame.z);
  wb.group.add(g);
  const col = (lx: number, y: number, lz: number, hx: number, hy: number, hz: number) => {
    const p = localToWorld(lx, lz, frame);
    wb.collider(p.x, y, p.z, hx, hy, hz, 0);
  };

  // Terracotta barn red — ranch neutral, never pink/blush
  const red = new THREE.MeshStandardMaterial({ color: 0xa84838, roughness: 0.74, map: cloneTex(Textures.wood, 6, 1) });
  const redIn = new THREE.MeshStandardMaterial({ color: 0xd8b48c, roughness: 0.85, map: cloneTex(Textures.wood, 6, 1) });
  const trim = new THREE.MeshStandardMaterial({ color: 0xf5efe4, roughness: 0.52 });
  const wood = new THREE.MeshStandardMaterial({ color: 0xb08458, roughness: 0.8, map: cloneTex(Textures.wood, 2, 1) });
  const darkWood = new THREE.MeshStandardMaterial({ color: 0x7a5636, roughness: 0.82, map: cloneTex(Textures.wood, 2, 1) });
  const straw = wb.mat(0xe0c47a, 0.95);
  const metal = wb.mat(0x3a4048, 0.4, { metalness: 0.7 });
  const roofMat = new THREE.MeshStandardMaterial({ color: 0x6a5a4a, roughness: 0.82, map: cloneTex(Textures.shingles, 6, 4), side: THREE.DoubleSide });

  // Floor: packed dirt, rubber-mat aisle
  const floor = new THREE.Mesh(new THREE.BoxGeometry(BW - 0.4, 0.1, BD - 0.4), new THREE.MeshStandardMaterial({ color: 0xffffff, roughness: 0.95, map: cloneTex(Textures.dirt, 6, 8) }));
  floor.position.y = 0.04;
  floor.receiveShadow = true;
  g.add(floor);
  const aisle = new THREE.Mesh(new THREE.BoxGeometry(5, 0.04, BD - 0.6), wb.mat(0x5a5650, 0.9));
  aisle.position.set(0, 0.1, 0);
  aisle.receiveShadow = true;
  g.add(aisle);

  // Walls
  const wallG = new THREE.Group();
  g.add(wallG);
  const doorW = 5.2;
  const doorH = 4.4;
  wallWithOpenings(wb, wallG, frame, red, { cx: 0, cz: BD / 2, length: BW + 0.3, height: BH, thick: 0.3, rot: 0, openings: [{ at: 0, width: doorW, bottom: 0, top: doorH }] });
  wallWithOpenings(wb, wallG, frame, red, { cx: 0, cz: -BD / 2, length: BW + 0.3, height: BH, thick: 0.3, rot: 0, openings: [] });
  const SIDE_DOOR_Z = -12.5;
  const sideDoorW = 2.8;
  const sideDoorH = 3.3;
  for (const sx of [-1, 1]) {
    const wins = [-9, -3, 3, 9].map((z) => ({ at: -z, width: 1.2, bottom: 2.4, top: 3.4 }));
    if (sx < 0) wins.push({ at: -SIDE_DOOR_Z, width: sideDoorW, bottom: 0, top: sideDoorH });
    wallWithOpenings(wb, wallG, frame, red, { cx: (sx * BW) / 2, cz: 0, length: BD - 0.3, height: BH, thick: 0.3, rot: Math.PI / 2, openings: wins });
    for (const z of [-9, -3, 3, 9]) {
      const glass = new THREE.Mesh(new THREE.PlaneGeometry(1.2, 1.0), new THREE.MeshStandardMaterial({ color: 0xbfe0f0, transparent: true, opacity: 0.35, side: THREE.DoubleSide }));
      glass.position.set((sx * BW) / 2, 2.9, z);
      glass.rotation.y = Math.PI / 2;
      g.add(glass);
      for (const [w, h, dy, dz] of [[0.1, 1.2, 0, 0.65], [0.1, 1.2, 0, -0.65], [0.1, 0.1, 0.55, 0], [0.1, 0.1, -0.55, 0]] as [number, number, number, number][]) {
        const f = new THREE.Mesh(new THREE.BoxGeometry(0.4, dz === 0 ? 0.1 : h, dz === 0 ? 1.4 : w), trim);
        f.position.set((sx * BW) / 2, 2.9 + dy, z + dz);
        g.add(f);
      }
    }
  }
  // Dense rounded board rhythm — walls cannot read as flat Minecraft slabs
  const batten = new THREE.MeshStandardMaterial({ color: 0x8a3a2e, roughness: 0.8, map: cloneTex(Textures.wood, 1, 4) });
  for (const s of [-1, 1]) {
    addBoardRhythm(g, batten, {
      cx: s * (doorW / 2 + (BW - doorW) / 4),
      cz: BD / 2,
      length: (BW - doorW) / 2 - 0.4,
      height: BH - 0.3,
      rot: 0,
      out: 0.22,
      y0: 0.1,
      boardW: 0.36,
      thick: 0.07,
    });
  }
  addBoardRhythm(g, batten, { cx: 0, cz: -BD / 2, length: BW - 0.8, height: BH - 0.3, rot: 0, out: -0.22, y0: 0.1, boardW: 0.36, thick: 0.07 });
  for (const sx of [-1, 1]) {
    addBoardRhythm(g, batten, {
      cx: (sx * BW) / 2,
      cz: 0,
      length: BD - 1.2,
      height: BH - 0.3,
      rot: Math.PI / 2,
      out: sx * 0.22,
      y0: 0.1,
      boardW: 0.36,
      thick: 0.07,
    });
  }
  // Inner wall lining (lighter wood so the inside reads warm and bright)
  for (const [x, z, w, d] of [[0, BD / 2 - 0.17, BW - 0.4, 0.02], [0, -BD / 2 + 0.17, BW - 0.4, 0.02]] as [number, number, number, number][]) {
    if (z > 0) {
      for (const s of [-1, 1]) {
        const seg = new THREE.Mesh(new THREE.BoxGeometry((BW - doorW) / 2 - 0.2, BH, 0.02), redIn);
        seg.position.set(s * (doorW / 2 + ((BW - doorW) / 2 - 0.2) / 2), BH / 2, z);
        g.add(seg);
      }
    } else {
      const seg = new THREE.Mesh(new THREE.BoxGeometry(w, BH, d), redIn);
      seg.position.set(x, BH / 2, z);
      g.add(seg);
    }
  }
  // Fat rounded corner posts — obvious organic silhouette vs AABB corners
  for (const sx of [-1, 1])
    for (const sz of [-1, 1]) {
      const cb = new THREE.Mesh(taperedPostGeo(BH, 0.18, 0.26, 16), trim);
      cb.position.set((sx * BW) / 2, BH / 2, (sz * BD) / 2);
      cb.castShadow = true;
      g.add(cb);
      const cap = new THREE.Mesh(new THREE.SphereGeometry(0.24, 12, 10), trim);
      cap.position.set((sx * BW) / 2, BH + 0.02, (sz * BD) / 2);
      cap.scale.set(1, 0.42, 1);
      g.add(cap);
    }
  for (const sx of [-1, 1]) {
    const jamb = new THREE.Mesh(new THREE.BoxGeometry(0.22, doorH, 0.4), trim);
    jamb.position.set((sx * doorW) / 2, doorH / 2, BD / 2);
    g.add(jamb);
    // sliding door leaf parked beside the opening
    const leaf = new THREE.Group();
    const panel = new THREE.Mesh(new THREE.BoxGeometry(doorW / 2, doorH - 0.1, 0.12), red);
    leaf.add(panel);
    const frameParts: [number, number, number, number, number][] = [
      [0, (doorH - 0.1) / 2 - 0.08, doorW / 2, 0.16, 0],
      [0, -(doorH - 0.1) / 2 + 0.08, doorW / 2, 0.16, 0],
      [-doorW / 4 + 0.08, 0, 0.16, doorH - 0.1, 0],
      [doorW / 4 - 0.08, 0, 0.16, doorH - 0.1, 0],
    ];
    for (const [x, y, w, h] of frameParts) {
      const p = new THREE.Mesh(new THREE.BoxGeometry(w, h, 0.16), trim);
      p.position.set(x, y, 0.02);
      leaf.add(p);
    }
    const diag = Math.hypot(doorW / 2 - 0.3, doorH - 0.4);
    for (const s of [-1, 1]) {
      const d = new THREE.Mesh(new THREE.BoxGeometry(diag, 0.14, 0.16), trim);
      d.rotation.z = s * Math.atan2(doorH - 0.4, doorW / 2 - 0.3);
      d.position.z = 0.02;
      leaf.add(d);
    }
    leaf.position.set(sx * (doorW / 2 + doorW / 4 + 0.1), (doorH - 0.1) / 2 + 0.05, BD / 2 + 0.25);
    leaf.traverse((o) => ((o as THREE.Mesh).castShadow = true));
    g.add(leaf);
  }
  const track = new THREE.Mesh(new THREE.BoxGeometry(doorW * 2.2, 0.12, 0.12), metal);
  track.position.set(0, doorH + 0.15, BD / 2 + 0.3);
  g.add(track);
  const header = new THREE.Mesh(new THREE.BoxGeometry(doorW + 0.4, 0.24, 0.4), trim);
  header.position.set(0, doorH + 0.02, BD / 2);
  g.add(header);

  // Gambrel roof — soft thickness + beveled eaves (not a paper-thin slab)
  const half = BW / 2 + 0.6;
  const profile = new THREE.Shape();
  profile.moveTo(-half, 0);
  profile.lineTo(-half * 0.62, 2.6);
  profile.lineTo(0, 4.3);
  profile.lineTo(half * 0.62, 2.6);
  profile.lineTo(half, 0);
  profile.lineTo(half - 0.32, -0.08);
  profile.lineTo(half * 0.62 - 0.18, 2.35);
  profile.lineTo(0, 3.95);
  profile.lineTo(-half * 0.62 + 0.18, 2.35);
  profile.lineTo(-half + 0.32, -0.08);
  profile.closePath();
  const roofGeo = new THREE.ExtrudeGeometry(profile, {
    depth: BD + 1.4,
    bevelEnabled: true,
    bevelThickness: 0.12,
    bevelSize: 0.1,
    bevelSegments: 4,
    curveSegments: 5,
  });
  roofGeo.translate(0, 0, -(BD + 1.4) / 2);
  const roof = new THREE.Mesh(roofGeo, roofMat);
  roof.position.y = BH - 0.05;
  roof.castShadow = true;
  roof.receiveShadow = true;
  g.add(roof);
  for (const side of [-1, 1]) {
    const fascia = new THREE.Mesh(beveledBoxGeo(0.18, 0.28, BD + 1.5, 0.055), trim);
    fascia.position.set(side * (half - 0.05), BH - 0.12, 0);
    fascia.castShadow = true;
    g.add(fascia);
  }
  // Gable fill (front & back)
  const gable = new THREE.Shape();
  gable.moveTo(-BW / 2, 0);
  gable.lineTo(-BW / 2 * 0.62, 2.5);
  gable.lineTo(0, 4.1);
  gable.lineTo(BW / 2 * 0.62, 2.5);
  gable.lineTo(BW / 2, 0);
  gable.closePath();
  const gableGeo = new THREE.ExtrudeGeometry(gable, { depth: 0.25, bevelEnabled: false });
  for (const sz of [-1, 1]) {
    const gm = new THREE.Mesh(gableGeo, red);
    gm.position.set(0, BH, sz * (BD / 2) - 0.125);
    gm.castShadow = true;
    g.add(gm);
  }
  // Hayloft door with trim on front gable
  {
    const hd = new THREE.Mesh(new THREE.BoxGeometry(2.4, 2.0, 0.1), red);
    hd.position.set(0, BH + 1.4, BD / 2 + 0.2);
    g.add(hd);
    for (const [w, h, x, y] of [[2.6, 0.16, 0, 1.0], [2.6, 0.16, 0, -1.0], [0.16, 2.1, -1.22, 0], [0.16, 2.1, 1.22, 0]] as [number, number, number, number][]) {
      const t = new THREE.Mesh(new THREE.BoxGeometry(w, h, 0.14), trim);
      t.position.set(x, BH + 1.4 + y, BD / 2 + 0.26);
      g.add(t);
    }
    const d1 = new THREE.Mesh(new THREE.BoxGeometry(3.0, 0.12, 0.14), trim);
    d1.rotation.z = Math.atan2(2, 2.4);
    d1.position.set(0, BH + 1.4, BD / 2 + 0.27);
    g.add(d1);
    const d2 = d1.clone();
    d2.rotation.z = -d1.rotation.z;
    g.add(d2);
    // Name sign
    const c = document.createElement("canvas");
    c.width = 512;
    c.height = 128;
    const ctx = c.getContext("2d")!;
    const tex = new THREE.CanvasTexture(c);
    tex.colorSpace = THREE.SRGBColorSpace;
    drawSign = (name: string) => {
      ctx.fillStyle = "#fdf8f2";
      ctx.fillRect(0, 0, 512, 128);
      ctx.fillStyle = "#b03a48";
      ctx.textAlign = "center";
      ctx.textBaseline = "middle";
      let size = 64;
      do ctx.font = `bold ${size}px Georgia, serif`;
      while (ctx.measureText(name).width > 480 && (size -= 4) > 24);
      ctx.fillText(name, 256, 68);
      tex.needsUpdate = true;
    };
    drawSign(DEFAULT_FARM_NAME);
    const sign = new THREE.Mesh(new THREE.PlaneGeometry(4.6, 1.15), new THREE.MeshStandardMaterial({ map: tex, roughness: 0.7 }));
    sign.position.set(0, doorH + 0.9, BD / 2 + 0.17);
    g.add(sign);
  }
  // Cupola with horse weathervane
  {
    const cup = new THREE.Group();
    const base = new THREE.Mesh(new THREE.BoxGeometry(1.6, 1.2, 1.6), trim);
    cup.add(base);
    for (const [x, z, r] of [[0, 0.81, 0], [0, -0.81, 0], [0.81, 0, Math.PI / 2], [-0.81, 0, Math.PI / 2]] as [number, number, number][]) {
      const louver = new THREE.Mesh(new THREE.PlaneGeometry(1.0, 0.7), wb.mat(0x5a3a2a, 0.9));
      louver.position.set(x, 0, z);
      louver.rotation.y = r;
      cup.add(louver);
    }
    const top = new THREE.Mesh(new THREE.ConeGeometry(1.25, 1.0, 4), roofMat);
    top.rotation.y = Math.PI / 4;
    top.position.y = 1.1;
    cup.add(top);
    const rod = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.03, 1.4, 6), metal);
    rod.position.y = 2.2;
    cup.add(rod);
    const vane = new THREE.Shape();
    vane.moveTo(-0.5, 0);
    vane.bezierCurveTo(-0.4, 0.25, 0.1, 0.3, 0.3, 0.25);
    vane.lineTo(0.5, 0.5);
    vane.lineTo(0.55, 0.3);
    vane.lineTo(0.42, 0.1);
    vane.lineTo(0.3, -0.25);
    vane.lineTo(0.2, -0.25);
    vane.lineTo(0.2, -0.05);
    vane.lineTo(-0.3, -0.05);
    vane.lineTo(-0.35, -0.25);
    vane.lineTo(-0.45, -0.25);
    vane.closePath();
    const vm = new THREE.Mesh(new THREE.ExtrudeGeometry(vane, { depth: 0.03, bevelEnabled: false }), metal);
    vm.position.set(0, 2.6, 0);
    cup.add(vm);
    cup.position.set(0, BH + 4.3 + 0.5, 0);
    cup.traverse((o) => ((o as THREE.Mesh).castShadow = true));
    g.add(cup);
    wb.updaters.push((t) => {
      vm.rotation.y = Math.sin(t * 0.13) * 0.6;
    });
  }
  // Camera ceiling (invisible) so the camera stays under the loft inside
  col(0, BH + 0.1, 0, BW / 2, 0.1, BD / 2);

  // Beams + lanterns
  for (let i = -2; i <= 2; i++) {
    const beam = new THREE.Mesh(new THREE.BoxGeometry(BW - 0.6, 0.3, 0.3), darkWood);
    beam.position.set(0, BH - 0.2, i * 6);
    beam.castShadow = true;
    g.add(beam);
  }
  const lanternMat = new THREE.MeshStandardMaterial({ color: 0xfff2d0, emissive: 0xffd8a0, emissiveIntensity: 1.4 });
  for (const z of [-9, -3, 3, 9]) {
    const lan = new THREE.Mesh(new THREE.CylinderGeometry(0.16, 0.2, 0.36, 10), lanternMat);
    lan.position.set(0, BH - 0.9, z);
    g.add(lan);
    const chain = new THREE.Mesh(new THREE.CylinderGeometry(0.015, 0.015, 0.6, 4), metal);
    chain.position.set(0, BH - 0.45, z);
    g.add(chain);
  }
  for (const z of [-7, 6]) {
    const light = new THREE.PointLight(0xffe4c4, 3.2, 22, 1.4);
    light.position.set(0, BH - 1.1, z);
    g.add(light);
  }

  // ---------- Stalls (5) ----------
  const stalls: StallSlot[] = [];
  const stallW = 4.2;
  const stallD = 4.6;
  const aisleHalf = 2.5;
  const specs: { side: number; z: number }[] = [
    { side: -1, z: -1.8 },
    { side: -1, z: 2.6 },
    { side: -1, z: 7.0 },
    { side: 1, z: 2.6 },
    { side: 1, z: 7.0 },
  ];
  specs.forEach((sp, idx) => {
    const cx = sp.side * (aisleHalf + stallD / 2);
    const cz = sp.z;
    // side partitions: solid lower wood, bars above
    for (const dz of [-stallW / 2, stallW / 2]) {
      const pz = cz + dz;
      const p = new THREE.Mesh(new THREE.BoxGeometry(stallD, 1.4, 0.1), wood);
      p.position.set(cx, 0.75, pz);
      p.castShadow = true;
      p.receiveShadow = true;
      g.add(p);
      col(cx, 1.1, pz, stallD / 2, 1.1, 0.08);
      for (let k = 0; k < 10; k++) {
        const bar = new THREE.Mesh(new THREE.CylinderGeometry(0.02, 0.02, 0.8, 5), metal);
        bar.position.set(cx - stallD / 2 + 0.25 + k * ((stallD - 0.5) / 9), 1.85, pz);
        g.add(bar);
      }
      const rail = new THREE.Mesh(new THREE.BoxGeometry(stallD, 0.06, 0.08), metal);
      rail.position.set(cx, 2.27, pz);
      g.add(rail);
    }
    // back wall: solid boards to the rail, bars above
    {
      const bx = sp.side * (aisleHalf + stallD);
      const back = new THREE.Mesh(new THREE.BoxGeometry(0.12, 1.4, stallW + 0.1), wood);
      back.position.set(bx, 0.75, cz);
      back.castShadow = true;
      back.receiveShadow = true;
      g.add(back);
      for (let k = 0; k < 9; k++) {
        const bar = new THREE.Mesh(new THREE.CylinderGeometry(0.02, 0.02, 0.8, 5), metal);
        bar.position.set(bx, 1.85, cz - stallW / 2 + 0.25 + k * ((stallW - 0.5) / 8));
        g.add(bar);
      }
      const brail = new THREE.Mesh(new THREE.BoxGeometry(0.08, 0.06, stallW), metal);
      brail.position.set(bx, 2.27, cz);
      g.add(brail);
      col(bx, 1.1, cz, 0.08, 1.1, stallW / 2);
    }
    // front (aisle side): fixed panel on the -Z half, sliding door on the +Z half
    const fx = sp.side * aisleHalf;
    const fixedLen = stallW / 2 - 0.1;
    const fixedZ = cz - stallW / 2 + fixedLen / 2;
    const front = new THREE.Mesh(new THREE.BoxGeometry(0.1, 1.3, fixedLen), darkWood);
    front.position.set(fx, 0.7, fixedZ);
    front.castShadow = true;
    g.add(front);
    col(fx, 1.1, fixedZ, 0.08, 1.1, fixedLen / 2);
    for (let k = 0; k < 6; k++) {
      const bar = new THREE.Mesh(new THREE.CylinderGeometry(0.02, 0.02, 0.85, 5), metal);
      bar.position.set(fx, 1.78, fixedZ - fixedLen / 2 + 0.15 + k * ((fixedLen - 0.3) / 5));
      g.add(bar);
    }
    const topRail = new THREE.Mesh(new THREE.BoxGeometry(0.08, 0.06, stallW), metal);
    topRail.position.set(fx, 2.22, cz);
    g.add(topRail);
    const track = new THREE.Mesh(new THREE.BoxGeometry(0.06, 0.08, stallW + 0.2), metal);
    track.position.set(fx - sp.side * 0.14, 2.3, cz);
    g.add(track);
    const doorLen = stallW / 2 + 0.1;
    const doorZ = cz + stallW / 2 - doorLen / 2;
    const door = new THREE.Group();
    const dPanel = new THREE.Mesh(new THREE.BoxGeometry(0.08, 1.3, doorLen), darkWood);
    dPanel.position.y = 0.7;
    dPanel.castShadow = true;
    door.add(dPanel);
    for (let k = 0; k < 7; k++) {
      const bar = new THREE.Mesh(new THREE.CylinderGeometry(0.02, 0.02, 0.85, 5), metal);
      bar.position.set(0, 1.78, -doorLen / 2 + 0.12 + k * ((doorLen - 0.24) / 6));
      door.add(bar);
    }
    const dRail = new THREE.Mesh(new THREE.BoxGeometry(0.06, 0.06, doorLen), metal);
    dRail.position.y = 2.22;
    door.add(dRail);
    const latch = new THREE.Mesh(new THREE.BoxGeometry(0.1, 0.06, 0.22), wb.mat(0xd8c070, 0.3, { metalness: 0.8 }));
    latch.position.set(-sp.side * 0.08, 1.2, doorLen / 2 - 0.16);
    door.add(latch);
    door.position.set(fx - sp.side * 0.14, 0, doorZ);
    g.add(door);
    const doorTag = `stall_door_${idx}`;
    const dw = localToWorld(fx, doorZ, frame);
    wb.collider(dw.x, 1.1, dw.z, 0.08, 1.1, doorLen / 2, 0, doorTag);
    let doorT = 0;
    let doorWant = 0;
    wb.updaters.push((_t, dt) => {
      if (doorT === doorWant) return;
      doorT += Math.sign(doorWant - doorT) * Math.min(Math.abs(doorWant - doorT), dt * 2.2);
      door.position.z = doorZ - doorT * (doorLen - 0.15);
    });
    // Open corner feeder by the horse's head — food pile is visible from above / the aisle
    const backX = sp.side * (aisleHalf + stallD);
    const feederPos = { x: backX - sp.side * 1.15, z: cz + stallW / 2 - 0.32 };
    const feederMetal = wb.mat(0x4a5a68, 0.42, { metalness: 0.45 });
    const feederRig = openFeeder(g, feederMetal, feederPos.x, 0.78, feederPos.z);
    feederRig.group.traverse((o) => {
      if ((o as THREE.Mesh).isMesh) {
        (o as THREE.Mesh).castShadow = true;
        (o as THREE.Mesh).receiveShadow = true;
      }
    });
    const troughPos = { x: sp.side * (aisleHalf + 1.7), z: cz - stallW / 2 + 0.38 };
    const troughMetal = wb.mat(0x8a959e, 0.35, { metalness: 0.6 });
    const waterMat = new THREE.MeshStandardMaterial({ color: 0x4aa8d0, roughness: 0.05, metalness: 0.1, transparent: true, opacity: 0.85 });
    const troughRig = openTrough(g, troughMetal, waterMat, troughPos.x, 0.08, troughPos.z, 1.1, 0.5, 0.34);
    troughRig.group.traverse((o) => {
      if ((o as THREE.Mesh).isMesh) (o as THREE.Mesh).castShadow = true;
    });
    const tw = localToWorld(troughPos.x, troughPos.z, frame);
    wb.collider(tw.x, 0.25, tw.z, 0.55, 0.17, 0.25, 0);
    wb.updaters.push(troughRig.tick);
    const bed = new THREE.Mesh(new THREE.BoxGeometry(stallD - 0.2, 0.08, stallW - 0.2), straw);
    bed.position.set(cx, 0.12, cz);
    bed.receiveShadow = true;
    g.add(bed);
    // name plate on the fixed front panel, facing the aisle square-on
    const c = document.createElement("canvas");
    c.width = 256;
    c.height = 64;
    const tex = new THREE.CanvasTexture(c);
    tex.colorSpace = THREE.SRGBColorSpace;
    const plate = new THREE.Mesh(
      new THREE.BoxGeometry(0.04, 0.28, 1.1),
      [
        new THREE.MeshStandardMaterial({ map: tex, roughness: 0.6 }),
        new THREE.MeshStandardMaterial({ color: 0x7a5636, roughness: 0.8 }),
        new THREE.MeshStandardMaterial({ color: 0x7a5636, roughness: 0.8 }),
        new THREE.MeshStandardMaterial({ color: 0x7a5636, roughness: 0.8 }),
        new THREE.MeshStandardMaterial({ color: 0x7a5636, roughness: 0.8 }),
        new THREE.MeshStandardMaterial({ color: 0x7a5636, roughness: 0.8 }),
      ],
    );
    // Box +X face carries the text; left stalls need that face toward +X (aisle), right toward -X
    plate.position.set(fx - sp.side * 0.08, 1.45, fixedZ);
    plate.rotation.set(0, sp.side > 0 ? Math.PI : 0, 0);
    g.add(plate);
    const setPlate = (text: string) => {
      const ctx = c.getContext("2d")!;
      ctx.fillStyle = "#f6ead4";
      ctx.fillRect(0, 0, 256, 64);
      ctx.strokeStyle = "#7a5636";
      ctx.lineWidth = 6;
      ctx.strokeRect(3, 3, 250, 58);
      ctx.fillStyle = "#4a2e1e";
      ctx.font = "bold 30px Georgia, serif";
      ctx.textAlign = "center";
      ctx.textBaseline = "middle";
      ctx.fillText(text || `Stall ${idx + 1} · empty`, 128, 34);
      tex.needsUpdate = true;
    };
    setPlate("");
    // horse stands crosswise at the back, head by the feeder, leaving room to walk in
    const hw = localToWorld(backX - sp.side * 1.15, cz - 0.2, frame);
    const fw = localToWorld(sp.side * (aisleHalf - 1.0), cz, frame);
    const plateSpot = localToWorld(sp.side * (aisleHalf - 0.9), fixedZ, frame);
    const doorSpot = localToWorld(sp.side * (aisleHalf - 0.9), doorZ, frame);
    const fs = localToWorld(feederPos.x - sp.side * 0.9, feederPos.z - 0.6, frame);
    const ts = localToWorld(troughPos.x, troughPos.z + 0.8, frame);
    const fwd = localToWorld(feederPos.x, feederPos.z, frame);
    const margin = 0.85;
    const xMin = Math.min(sp.side * aisleHalf + sp.side * margin, sp.side * (aisleHalf + stallD) - sp.side * margin);
    const xMax = Math.max(sp.side * aisleHalf + sp.side * margin, sp.side * (aisleHalf + stallD) - sp.side * margin);
    const zMin = cz - stallW / 2 + margin;
    const zMax = cz + stallW / 2 - margin;
    const clampLocal = (lx: number, lz: number) => ({
      x: Math.max(xMin, Math.min(xMax, lx)),
      z: Math.max(zMin, Math.min(zMax, lz)),
    });
    stalls.push({
      index: idx,
      x: hw.x,
      z: hw.z,
      yaw: -Math.PI / 2,
      frontX: fw.x,
      frontZ: fw.z,
      setPlate,
      doorTag,
      setDoor: (open) => (doorWant = open ? 1 : 0),
      setFeed: (on, kind) => feederRig.setFeed(on, kind),
      setWater: troughRig.setWater,
      getWater: troughRig.getWater,
      inside: (x, z) => {
        const lx = x - frame.x;
        const lz = z - frame.z;
        return Math.abs(lx) > aisleHalf && Math.abs(lx) < aisleHalf + stallD && Math.sign(lx) === sp.side && Math.abs(lz - cz) < stallW / 2;
      },
      clampPos: (x, z) => {
        const c = clampLocal(x - frame.x, z - frame.z);
        return { x: c.x + frame.x, z: c.z + frame.z };
      },
      wanderPoint: () => {
        const lx = xMin + Math.random() * (xMax - xMin);
        const lz = zMin + Math.random() * (zMax - zMin);
        return { x: lx + frame.x, z: lz + frame.z };
      },
      feeder: { x: fwd.x, z: fwd.z },
      trough: { x: tw.x, z: tw.z },
    });
    wb.interact({ id: `stall_${idx}`, kind: "stall", x: plateSpot.x, z: plateSpot.z, y: 1.2, r: 1.1, label: `Stall ${idx + 1}`, data: { index: idx } });
    wb.interact({ id: `stall_door_${idx}`, kind: "stall_door", x: doorSpot.x, z: doorSpot.z, y: 1.2, r: 1.6, label: "Open stall door", data: { index: idx } });
    wb.interact({ id: `feeder_${idx}`, kind: "feeder", x: fs.x, z: fs.z, y: 1.0, r: 1.1, label: "Put food in the feeder", data: { index: idx } });
    wb.interact({ id: `stall_trough_${idx}`, kind: "stall_trough", x: ts.x, z: ts.z, y: 0.5, r: 2.2, label: "Fill / drink at trough", data: { index: idx } });
  });
  wb.surface("straw", 6, (x, z) => {
    const lx = x - frame.x;
    const lz = z - frame.z;
    return Math.abs(lx) > aisleHalf && Math.abs(lx) < aisleHalf + stallD && lz > -4 && lz < 9.2;
  });

  // ---------- Back rooms ----------
  // partitions at z = -5 (solid) and aisle-side walls with doorways
  for (const sx of [-1, 1]) {
    const pcx = sx * (aisleHalf + (BW / 2 - aisleHalf) / 2);
    const plen = BW / 2 - aisleHalf;
    const part = new THREE.Mesh(new THREE.BoxGeometry(plen, 2.8, 0.14), wood);
    part.position.set(pcx, 1.4, -4.2);
    part.castShadow = true;
    g.add(part);
    col(pcx, 1.4, -4.2, plen / 2, 1.4, 0.08);
    // aisle wall from z=-15 to -4.2 with doorway centered at z=-8
    const segs: [number, number][] = [[-14.8, -9.6], [-6.4, -4.2]];
    for (const [z0, z1] of segs) {
      const len = z1 - z0;
      const w = new THREE.Mesh(new THREE.BoxGeometry(0.14, 2.8, len), wood);
      w.position.set(sx * aisleHalf, 1.4, (z0 + z1) / 2);
      w.castShadow = true;
      g.add(w);
      col(sx * aisleHalf, 1.4, (z0 + z1) / 2, 0.08, 1.4, len / 2);
    }
    const lintel = new THREE.Mesh(new THREE.BoxGeometry(0.16, 0.6, 3.4), wood);
    lintel.position.set(sx * aisleHalf, 2.5, -8);
    g.add(lintel);
  }
  // Room signs — flat on the aisle walls, not floating billboards
  // wallPlaque text is on the +X face: rotY 0 → faces +X, π → faces −X, −π/2 → faces +Z
  wallPlaque(g, "Tack & Wash Rack", -aisleHalf - 0.08, 2.55, -8, 0, 0.85);
  wallPlaque(g, "Feed & Hay", aisleHalf + 0.08, 2.55, -8, Math.PI, 0.8);
  // side door from the house path straight into the wash room
  {
    for (const dz of [-sideDoorW / 2, sideDoorW / 2]) {
      const jamb = new THREE.Mesh(new THREE.BoxGeometry(0.4, sideDoorH, 0.2), trim);
      jamb.position.set(-BW / 2, sideDoorH / 2, SIDE_DOOR_Z + dz);
      g.add(jamb);
    }
    const head = new THREE.Mesh(new THREE.BoxGeometry(0.4, 0.22, sideDoorW + 0.4), trim);
    head.position.set(-BW / 2, sideDoorH + 0.05, SIDE_DOOR_Z);
    g.add(head);
    // sliding leaf parked open along the outside wall
    const leaf = new THREE.Group();
    const panel = new THREE.Mesh(new THREE.BoxGeometry(0.12, sideDoorH - 0.1, sideDoorW), red);
    leaf.add(panel);
    for (const [h, d, ly, lz, rx] of [
      [0.16, sideDoorW, (sideDoorH - 0.1) / 2 - 0.08, 0, 0],
      [0.16, sideDoorW, -(sideDoorH - 0.1) / 2 + 0.08, 0, 0],
      [sideDoorH - 0.1, 0.16, 0, -sideDoorW / 2 + 0.08, 0],
      [sideDoorH - 0.1, 0.16, 0, sideDoorW / 2 - 0.08, 0],
      [Math.hypot(sideDoorW - 0.3, sideDoorH - 0.4), 0.14, 0, 0, Math.atan2(sideDoorW - 0.3, sideDoorH - 0.4)],
    ] as [number, number, number, number, number][]) {
      const t = new THREE.Mesh(new THREE.BoxGeometry(0.06, h, d), trim);
      t.position.set(-0.08, ly, lz);
      t.rotation.x = rx;
      leaf.add(t);
    }
    leaf.position.set(-BW / 2 - 0.3, (sideDoorH - 0.1) / 2 + 0.05, SIDE_DOOR_Z + sideDoorW + 0.1);
    g.add(leaf);
    const track = new THREE.Mesh(new THREE.BoxGeometry(0.12, 0.12, sideDoorW * 2.3), metal);
    track.position.set(-BW / 2 - 0.3, sideDoorH + 0.15, SIDE_DOOR_Z + sideDoorW * 0.55);
    g.add(track);
  }
  // pasture turnout board just inside the front door — upright posts, square board
  {
    const sx = -4.6;
    const sz = 13.9;
    const posts = wb.mat(0x7a5536, 0.85);
    for (const dx of [-0.7, 0.7]) {
      const p = new THREE.Mesh(taperedPostGeo(1.7, 0.038, 0.052, 8), posts);
      p.position.set(sx + dx, 0.85, sz);
      g.add(p);
    }
    wallPlaque(g, "Pasture · turnout", sx, 1.45, sz + 0.06, -Math.PI / 2, 0.85);
  }
  wb.interact({ id: "pasture_gate", kind: "pasture_gate", x: L.barn.x - 4.6, z: L.barn.z + 12.5, y: 1.2, r: 1.8, label: "Turn out / bring in from pasture" });

  // Adopt wild horses — opposite side of the aisle from the pasture board
  {
    const sx = 4.6;
    const sz = 13.9;
    const posts = wb.mat(0x7a5536, 0.85);
    for (const dx of [-0.7, 0.7]) {
      const p = new THREE.Mesh(taperedPostGeo(1.7, 0.038, 0.052, 8), posts);
      p.position.set(sx + dx, 0.85, sz);
      g.add(p);
    }
    wallPlaque(g, "Adopt · wild horses", sx, 1.45, sz + 0.06, -Math.PI / 2, 0.85);
  }
  wb.interact({
    id: "adopt_board",
    kind: "adopt_board",
    x: L.barn.x + 4.6,
    z: L.barn.z + 12.5,
    y: 1.2,
    r: 1.8,
    label: "Adopt a tamed wild horse",
  });

  // West back: hay stack + tack rack
  {
    const hl = { x: L.hay.x - frame.x, z: L.hay.z - frame.z };
    const baleGeo = new THREE.BoxGeometry(1.1, 0.5, 0.55);
    for (let lvl = 0; lvl < 3; lvl++)
      for (let i = 0; i < 4 - lvl; i++)
        for (let j = 0; j < 2; j++) {
          const b = new THREE.Mesh(baleGeo, straw);
          b.position.set(hl.x - 1.6 + i * 1.12 + lvl * 0.56, 0.3 + lvl * 0.5, hl.z - 0.9 + j * 0.58);
          b.castShadow = true;
          b.receiveShadow = true;
          g.add(b);
          for (const tz of [-0.15, 0.15]) {
            const twine = new THREE.Mesh(new THREE.BoxGeometry(1.12, 0.51, 0.02), wb.mat(0xb89a50, 0.9));
            twine.position.copy(b.position);
            twine.position.z += tz;
            g.add(twine);
          }
        }
    col(hl.x, 0.8, hl.z - 0.6, 2.4, 0.8, 0.7);
    const loose = new THREE.Mesh(new THREE.SphereGeometry(0.8, 12, 8), straw);
    loose.scale.set(1.3, 0.45, 1);
    loose.position.set(hl.x + 0.4, 0.2, hl.z + 1.2);
    g.add(loose);
    wb.interact({ id: "hay", kind: "hay", x: L.hay.x + 0.4, z: L.hay.z + 1.6, y: 0.6, r: 1.8, label: "Grab hay (free, hold up to 5)" });

    const tl = { x: L.tackRack.x - frame.x, z: L.tackRack.z - frame.z };
    // wall-mounted saddle racks + bridle hooks on the partition (facing south)
    for (let k = 0; k < 3; k++) {
      const rx = tl.x - 1.6 + k * 1.6;
      const arm = new THREE.Mesh(new THREE.BoxGeometry(0.12, 0.12, 0.6), darkWood);
      arm.position.set(rx, 1.3, tl.z - 0.1 - 1.2);
      arm.position.z = -4.2 - 0.4;
      g.add(arm);
      const saddle = new THREE.Mesh(new THREE.SphereGeometry(0.35, 14, 10, 0, Math.PI * 2, 0, Math.PI / 2), wb.mat([0x6a3a24, 0x3a2a20, 0xe8d8c8][k]!, 0.5));
      saddle.scale.set(0.9, 0.6, 1.2);
      saddle.position.set(rx, 1.38, -4.2 - 0.45);
      g.add(saddle);
      const pad = new THREE.Mesh(new THREE.BoxGeometry(0.75, 0.04, 0.85), wb.mat([0xc4a878, 0x6a8a5a, 0xf5efe4][k]!, 0.8));
      pad.position.set(rx, 1.3, -4.2 - 0.45);
      g.add(pad);
      const hook = new THREE.Mesh(new THREE.TorusGeometry(0.12, 0.02, 6, 12), metal);
      hook.position.set(rx + 0.6, 1.9, -4.2 - 0.1);
      g.add(hook);
      const bridle = new THREE.Mesh(new THREE.TorusGeometry(0.2, 0.025, 6, 16), wb.mat(0x4a2e1e, 0.6));
      bridle.position.set(rx + 0.6, 1.65, -4.2 - 0.12);
      bridle.scale.y = 1.5;
      g.add(bridle);
    }
    const trunk = new THREE.Mesh(new THREE.BoxGeometry(1.2, 0.6, 0.6), darkWood);
    trunk.position.set(tl.x + 2.4, 0.35, -4.2 - 0.5);
    g.add(trunk);
    col(tl.x + 2.4, 0.35, -4.2 - 0.5, 0.6, 0.35, 0.3);
    const brushBox = new THREE.Mesh(beveledBoxGeo(0.5, 0.25, 0.3, 0.03), wb.mat(0xc47848, 0.6));
    brushBox.position.set(tl.x + 2.4, 0.78, -4.2 - 0.5);
    g.add(brushBox);
    wb.interact({ id: "tack_rack", kind: "tack_rack", x: L.tackRack.x, z: -4.2 + frame.z - 1.6, y: 1.3, r: 2.0, label: "Change tack / grab brushes" });
  }
  // East back: grain bin + sacks + hydrant
  {
    const gl = { x: L.grain.x - frame.x, z: L.grain.z - frame.z };
    const bin = new THREE.Group();
    const body = new THREE.Mesh(new THREE.BoxGeometry(1.8, 0.9, 0.9), darkWood);
    body.position.y = 0.45;
    bin.add(body);
    const lid = new THREE.Mesh(new THREE.BoxGeometry(1.86, 0.08, 0.96), wood);
    lid.position.set(0, 0.95, -0.25);
    lid.rotation.x = -0.9;
    lid.position.y = 1.15;
    bin.add(lid);
    const grain = new THREE.Mesh(new THREE.BoxGeometry(1.7, 0.05, 0.8), wb.mat(0xd8b060, 0.95));
    grain.position.y = 0.82;
    bin.add(grain);
    const scoop = new THREE.Mesh(new THREE.CylinderGeometry(0.1, 0.12, 0.2, 10, 1, true), metal);
    scoop.rotation.z = Math.PI / 2;
    scoop.position.set(0.5, 0.9, 0.1);
    bin.add(scoop);
    bin.position.set(gl.x, 0, gl.z);
    bin.traverse((o) => ((o as THREE.Mesh).castShadow = true));
    g.add(bin);
    col(gl.x, 0.5, gl.z, 0.9, 0.5, 0.45);
    for (let k = 0; k < 4; k++) {
      const sack = new THREE.Mesh(new THREE.SphereGeometry(0.35, 10, 8), wb.mat(0xe8d8b0, 0.95));
      sack.scale.set(1, 1.3, 0.75);
      sack.position.set(gl.x + 1.6 + (k % 2) * 0.7, 0.42 + Math.floor(k / 2) * 0.6, gl.z + 0.2);
      g.add(sack);
    }
    col(gl.x + 1.95, 0.6, gl.z + 0.2, 0.7, 0.6, 0.35);
    wb.interact({ id: "grain", kind: "grain", x: L.grain.x, z: L.grain.z + 1.3, y: 0.9, r: 1.8, label: "Scoop grain (free, hold up to 5)" });
  }

  // Wheelbarrow + fork parked in the front corner, out of the aisle
  {
    const wb0 = { x: -9.2, z: 12.4, yaw: 0.35 };
    const barrow = new THREE.Group();
    const tubMat = wb.mat(0x4a9a6a, 0.5, { side: THREE.DoubleSide });
    const tubGeo = new THREE.CylinderGeometry(0.55, 0.36, 0.42, 16, 1, true);
    const tub = new THREE.Mesh(tubGeo, tubMat);
    tub.scale.set(1.25, 1, 0.8);
    tub.position.set(0, 0.62, 0);
    barrow.add(tub);
    const bottom = new THREE.Mesh(new THREE.CircleGeometry(0.36, 16), tubMat);
    bottom.rotation.x = -Math.PI / 2;
    bottom.scale.set(1.25, 0.8, 1);
    bottom.position.set(0, 0.415, 0);
    barrow.add(bottom);
    const rim = new THREE.Mesh(new THREE.TorusGeometry(0.55, 0.03, 6, 20), tubMat);
    rim.rotation.x = Math.PI / 2;
    rim.scale.set(1.25, 0.8, 1);
    rim.position.y = 0.83;
    barrow.add(rim);
    const steel = wb.mat(0x3a4048, 0.4, { metalness: 0.7 });
    for (const sz of [-0.24, 0.24]) {
      const arm = new THREE.Mesh(new THREE.BoxGeometry(1.7, 0.05, 0.05), steel);
      arm.position.set(-0.25, 0.5, sz);
      arm.rotation.z = 0.12;
      barrow.add(arm);
      const grip = new THREE.Mesh(new THREE.CylinderGeometry(0.035, 0.035, 0.22, 8), wb.mat(0x222222, 0.8));
      grip.rotation.z = Math.PI / 2;
      grip.position.set(-1.15, 0.6, sz);
      barrow.add(grip);
      const leg = new THREE.Mesh(new THREE.BoxGeometry(0.04, 0.42, 0.04), steel);
      leg.position.set(-0.55, 0.22, sz);
      barrow.add(leg);
    }
    const tire = new THREE.Mesh(new THREE.TorusGeometry(0.17, 0.065, 10, 18), wb.mat(0x222222, 0.8));
    tire.position.set(0.72, 0.23, 0);
    barrow.add(tire);
    const hub = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.06, 0.16, 10), steel);
    hub.rotation.x = Math.PI / 2;
    hub.position.copy(tire.position);
    barrow.add(hub);
    const muck = new THREE.Mesh(new THREE.SphereGeometry(0.4, 12, 8), straw);
    muck.scale.set(1.2, 0.35, 0.8);
    muck.position.y = 0.78;
    barrow.add(muck);
    barrow.position.set(wb0.x, 0.08, wb0.z);
    barrow.rotation.y = wb0.yaw;
    barrow.traverse((o) => ((o as THREE.Mesh).castShadow = true));
    g.add(barrow);
    const bw = localToWorld(wb0.x, wb0.z, frame);
    wb.collider(bw.x, 0.45, bw.z, 0.95, 0.45, 0.5, frame.rotY + wb0.yaw);
    const fork = new THREE.Mesh(new THREE.CylinderGeometry(0.025, 0.025, 1.6, 6), wood);
    fork.position.set(-11.6, 0.85, 11.0);
    fork.rotation.x = 0.2;
    g.add(fork);
  }

  // Hose reel + spigot on the back wall at the end of the aisle
  const reelL = { x: 1.3, z: -BD / 2 + 0.45 };
  {
    const reel = new THREE.Group();
    const green = wb.mat(0x2f8a4a, 0.55);
    const drum = new THREE.Mesh(new THREE.CylinderGeometry(0.32, 0.32, 0.34, 20), green);
    drum.rotation.x = Math.PI / 2;
    reel.add(drum);
    for (const dz of [-0.2, 0.2]) {
      const flange = new THREE.Mesh(new THREE.CylinderGeometry(0.44, 0.44, 0.04, 24), wb.mat(0xd8dce0, 0.4, { metalness: 0.5 }));
      flange.rotation.x = Math.PI / 2;
      flange.position.z = dz;
      reel.add(flange);
    }
    const coils = new THREE.Mesh(new THREE.TorusGeometry(0.36, 0.06, 8, 24), green);
    reel.add(coils);
    const bracket = new THREE.Mesh(new THREE.BoxGeometry(0.12, 0.9, 0.3), metal);
    bracket.position.set(0, -0.2, -0.22);
    reel.add(bracket);
    reel.position.set(reelL.x, 1.3, reelL.z);
    reel.traverse((o) => ((o as THREE.Mesh).castShadow = true));
    g.add(reel);
    const spigot = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.04, 0.3, 8), wb.mat(0xb08a3a, 0.3, { metalness: 0.8 }));
    spigot.rotation.x = Math.PI / 2;
    spigot.position.set(reelL.x - 0.75, 0.9, -BD / 2 + 0.3);
    g.add(spigot);
    const knob = new THREE.Mesh(new THREE.TorusGeometry(0.07, 0.02, 6, 12), wb.mat(0xc83a3a, 0.5));
    knob.position.set(reelL.x - 0.75, 1.02, -BD / 2 + 0.38);
    g.add(knob);
    wallPlaque(g, "Hose", reelL.x, 2.15, reelL.z + 0.12, -Math.PI / 2, 0.55);
    col(reelL.x, 1.0, reelL.z, 0.45, 1.0, 0.3);
    wb.interact({ id: "hose", kind: "hose", x: L.barn.x + reelL.x, z: L.barn.z + reelL.z + 1.2, y: 1.3, r: 1.6, label: "Take the hose" });
  }

  const insideTest = (x: number, z: number) =>
    Math.abs(x - frame.x) < BW / 2 && Math.abs(z - frame.z) < BD / 2;
  wb.surface("dirt", 4, insideTest);

  const aisleW = localToWorld(0, 10, frame);
  const fresh = { red: red.color.clone(), trim: trim.color.clone(), roof: roofMat.color.clone() };
  const aged = { red: new THREE.Color(0x7a6a58), trim: new THREE.Color(0xa8a090), roof: new THREE.Color(0x4a4038) };
  const setWeathered = (t: number) => {
    red.color.copy(fresh.red).lerp(aged.red, t);
    trim.color.copy(fresh.trim).lerp(aged.trim, t);
    roofMat.color.copy(fresh.roof).lerp(aged.roof, t);
  };
  return {
    stalls,
    aisleSpot: { x: aisleW.x, z: aisleW.z, yaw: -Math.PI / 2 },
    hoseReel: { x: L.barn.x + reelL.x, y: 1.3, z: L.barn.z + reelL.z + 0.3 },
    yardTrough: { x: L.trough.x, z: L.trough.z, setWater: () => {}, getWater: () => 0 },
    insideTest,
    setWeathered,
    setFarmName: (n) => drawSign(n),
  };
}

/** Well, trough, wash rack, pasture gate, trailer spot — barn-yard interactables */
export function buildYard(wb: WorldBuilder): { trough: WaterTrough } {
  const stone = new THREE.MeshStandardMaterial({ color: 0xffffff, roughness: 0.95, map: cloneTex(Textures.stone, 3, 1) });
  const wood = new THREE.MeshStandardMaterial({ color: 0x9a6e48, roughness: 0.8, map: cloneTex(Textures.wood, 1, 1) });
  const roofMat = new THREE.MeshStandardMaterial({ color: 0x6a655c, roughness: 0.8, map: cloneTex(Textures.shingles, 1, 1), side: THREE.DoubleSide });
  const metal = wb.mat(0x3a4048, 0.4, { metalness: 0.7 });

  // Stone well with crank and bucket
  {
    const { x, z } = L.well;
    const g = new THREE.Group();
    g.position.set(x, 0, z);
    wb.group.add(g);
    const ring = new THREE.Mesh(new THREE.CylinderGeometry(0.95, 1.0, 0.9, 20, 1, true), stone);
    ring.position.y = 0.45;
    ring.material.side = THREE.DoubleSide;
    ring.castShadow = true;
    g.add(ring);
    const lip = new THREE.Mesh(new THREE.TorusGeometry(0.95, 0.1, 8, 24), stone);
    lip.rotation.x = Math.PI / 2;
    lip.position.y = 0.9;
    g.add(lip);
    const water = new THREE.Mesh(new THREE.CircleGeometry(0.88, 20), new THREE.MeshStandardMaterial({ color: 0x2a6a8a, roughness: 0.1, metalness: 0.3 }));
    water.rotation.x = -Math.PI / 2;
    water.position.y = 0.35;
    g.add(water);
    for (const sx of [-1, 1]) {
      const post = new THREE.Mesh(taperedPostGeo(2.2, 0.05, 0.07, 10), wood);
      post.position.set(sx * 0.9, 1.1, 0);
      post.castShadow = true;
      g.add(post);
    }
    const axle = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.08, 1.9, 10), wood);
    axle.rotation.z = Math.PI / 2;
    axle.position.y = 1.65;
    g.add(axle);
    const crank = new THREE.Group();
    const arm = new THREE.Mesh(new THREE.BoxGeometry(0.05, 0.35, 0.05), metal);
    arm.position.y = -0.17;
    crank.add(arm);
    const handle = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.03, 0.2, 6), wood);
    handle.rotation.z = Math.PI / 2;
    handle.position.set(0.1, -0.33, 0);
    crank.add(handle);
    crank.position.set(1.0, 1.65, 0);
    g.add(crank);
    const rope = new THREE.Mesh(new THREE.CylinderGeometry(0.015, 0.015, 0.7, 4), wb.mat(0xc8a878, 0.9));
    rope.position.set(0, 1.3, 0);
    g.add(rope);
    const bucket = new THREE.Mesh(new THREE.CylinderGeometry(0.17, 0.13, 0.26, 12), wood);
    bucket.position.set(0, 0.92, 0);
    g.add(bucket);
    const roof = new THREE.Mesh(new THREE.ConeGeometry(1.5, 0.9, 4, 1, true), roofMat);
    roof.rotation.y = Math.PI / 4;
    roof.position.y = 2.6;
    roof.castShadow = true;
    g.add(roof);
    wb.collider(x, 0.6, z, 1.05, 0.6, 1.05);
    wb.interact({ id: "well", kind: "well", x: x + 1.6, z, y: 1.0, r: 1.7, label: "Draw water from the well (free)" });
    let spin = 0;
    wb.updaters.push((_t, dt) => {
      spin += dt * 0.4;
      crank.rotation.x = Math.sin(spin) * 0.1;
    });
  }
  // Water trough (open tub — fills from a bucket, empties as horses drink)
  let yardTrough: WaterTrough = { x: L.trough.x, z: L.trough.z, setWater: () => {}, getWater: () => 0 };
  {
    const { x, z } = L.trough;
    const g = new THREE.Group();
    g.position.set(x, 0, z);
    wb.group.add(g);
    const tubMat = wb.mat(0xa8b2ba, 0.35, { metalness: 0.6 });
    const waterMat = new THREE.MeshStandardMaterial({ color: 0x4a9ac0, roughness: 0.08, metalness: 0.2, transparent: true, opacity: 0.85 });
    const rig = openTrough(g, tubMat, waterMat, 0, 0.05, 0, 2.4, 0.9, 0.55);
    rig.group.traverse((o) => {
      if ((o as THREE.Mesh).isMesh) (o as THREE.Mesh).castShadow = true;
    });
    wb.updaters.push(rig.tick);
    // start partly full so the yard trough is usable right away
    rig.setWater(0.7);
    yardTrough = { x, z, setWater: rig.setWater, getWater: rig.getWater };
    wb.collider(x, 0.35, z, 1.2, 0.35, 0.45);
    wb.interact({ id: "trough", kind: "trough", x, z: z + 1.2, y: 0.7, r: 2.0, label: "Yard trough — fill or let horse drink" });
  }
  // Wash rack
  {
    const { x, z } = L.washRack;
    const g = new THREE.Group();
    g.position.set(x, 0, z);
    wb.group.add(g);
    const pad = new THREE.Mesh(new THREE.BoxGeometry(5, 0.1, 3.4), wb.mat(0xc0c4c8, 0.6));
    pad.position.y = 0.08;
    pad.receiveShadow = true;
    g.add(pad);
    for (const sz of [-1.7, 1.7]) {
      const post = new THREE.Mesh(taperedPostGeo(2.2, 0.055, 0.08, 12), wb.mat(0xf5f0e6, 0.55));
      post.position.set(0, 1.1, sz);
      post.castShadow = true;
      g.add(post);
      wb.collider(x, 1.1, z + sz, 0.1, 1.1, 0.1);
      const tie = new THREE.Mesh(new THREE.CylinderGeometry(0.015, 0.015, 1.5, 4), wb.mat(0x6a8a5a, 0.6));
      tie.rotation.x = Math.PI / 2;
      tie.position.set(0, 1.5, sz * 0.55);
      g.add(tie);
    }
    const reel = new THREE.Mesh(new THREE.TorusGeometry(0.35, 0.08, 8, 18), wb.mat(0x3a8a5a, 0.5));
    reel.position.set(2.2, 0.8, -1.4);
    reel.rotation.y = Math.PI / 2;
    g.add(reel);
    const bucket = new THREE.Mesh(new THREE.CylinderGeometry(0.2, 0.16, 0.3, 12), wb.mat(0xc47848, 0.55));
    bucket.position.set(-1.8, 0.25, 1.2);
    g.add(bucket);
    const sponge = new THREE.Mesh(new THREE.BoxGeometry(0.2, 0.08, 0.12), wb.mat(0xffe060, 0.9));
    sponge.position.set(-1.8, 0.44, 1.2);
    g.add(sponge);
    wb.label("Wash & Groom", x, 2.8, z, 0.6);
    const drain = new THREE.Mesh(new THREE.CircleGeometry(0.18, 12), wb.mat(0x55595e, 0.4, { metalness: 0.6 }));
    drain.rotation.x = -Math.PI / 2;
    drain.position.y = 0.14;
    g.add(drain);
    wb.interact({ id: "wash", kind: "wash", x, z, y: 1, r: 2.8, label: "Wash rack — lead your horse on, then bathe" });
    wb.surface("stone", 6, (px, pz) => Math.abs(px - x) < 2.5 && Math.abs(pz - z) < 1.7);
  }
  // Trailer parking pad
  {
    const { x, z } = L.trailerSpot;
    wb.groundRect(x, z, 4.5, 8.5, wb.mat(0xa8a49c, 0.9), 0.04);
  }
  void wood;
  return { trough: yardTrough };
}
