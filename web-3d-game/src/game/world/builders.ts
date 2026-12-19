import * as THREE from "three";
import { mergeGeometries } from "three/examples/jsm/utils/BufferGeometryUtils.js";
import { Textures } from "../materials.ts";
import { heightAt } from "./terrain.ts";
import { beveledBoxGeo, softRailGeo, taperedPostGeo } from "./worldGeo.ts";

export { addBoardRhythm, beveledBoxGeo, softRailGeo, taperedPostGeo } from "./worldGeo.ts";

export type Collider = {
  x: number;
  y: number;
  z: number;
  hx: number;
  hy: number;
  hz: number;
  /** Rotation about Y (radians) */
  rotY?: number;
  /** Pitch about the box's local Z, applied after rotY (ramps) */
  tilt?: number;
  /** Colliders sharing a tag can be removed together (gates) */
  tag?: string;
};

export type Interactable = {
  id: string;
  kind:
    | "well"
    | "trough"
    | "hay"
    | "grain"
    | "tack_rack"
    | "wash"
    | "wardrobe"
    | "bed"
    | "stall"
    | "pasture_gate"
    | "farm_stand"
    | "watering_can"
    | "plot"
    | "shop"
    | "npc"
    | "show_entry"
    | "notice_board"
    | "trailer"
    | "resource"
    | "apple_tree"
    | "fireplace"
    | "mailbox"
    | "debris"
    | "stall_door"
    | "feeder"
    | "stall_trough"
    | "hose"
    | "ranch_gate"
    | "region_gate"
    | "arena_gate"
    | "adopt_board"
    | "cave_passage"
    | "kelp";
  x: number;
  z: number;
  /** World Y of the item (for prompts / particles) */
  y: number;
  r: number;
  label: string;
  data?: Record<string, string | number>;
};

/** Where the player is (updated by the game each frame) — drives proximity effects like automatic doors */
export const focus = { x: 0, z: 0 };

/** Bake a group's static child meshes into one mesh per material (cuts draw calls for prop-heavy buildings) */
export function mergeStatic(g: THREE.Group, keep: Set<THREE.Object3D>) {
  const byMat = new Map<THREE.Material, THREE.BufferGeometry[]>();
  for (const o of [...g.children]) {
    const m = o as THREE.Mesh;
    if (!m.isMesh || keep.has(m) || Array.isArray(m.material)) continue;
    const mat = m.material as THREE.Material;
    if (mat.transparent) continue;
    m.updateMatrix();
    let geo = m.geometry.index ? m.geometry.toNonIndexed() : m.geometry.clone();
    geo.applyMatrix4(m.matrix);
    for (const k of Object.keys(geo.attributes)) if (k !== "position" && k !== "normal" && k !== "uv") geo.deleteAttribute(k);
    if (!geo.attributes.uv) geo.setAttribute("uv", new THREE.Float32BufferAttribute(new Float32Array(geo.attributes.position!.count * 2), 2));
    const list = byMat.get(mat) ?? [];
    list.push(geo);
    byMat.set(mat, list);
    g.remove(m);
  }
  for (const [mat, geos] of byMat) {
    const merged = mergeGeometries(geos, false);
    if (!merged) continue;
    const mesh = new THREE.Mesh(merged, mat);
    mesh.castShadow = true;
    mesh.receiveShadow = true;
    g.add(mesh);
  }
}

export type Surface = "grass" | "dirt" | "wood" | "sand" | "stone" | "water" | "straw";

export type SurfaceZone = {
  surface: Surface;
  test: (x: number, z: number) => boolean;
  /** higher wins */
  priority: number;
};

export class WorldBuilder {
  readonly group = new THREE.Group();
  readonly colliders: Collider[] = [];
  readonly interactables: Interactable[] = [];
  readonly surfaces: SurfaceZone[] = [];
  readonly updaters: ((t: number, dt: number) => void)[] = [];
  private matCache = new Map<string, THREE.MeshStandardMaterial>();

  mat(
    color: number,
    roughness = 0.8,
    opts: { map?: THREE.Texture; metalness?: number; emissive?: number; side?: THREE.Side } = {},
  ): THREE.MeshStandardMaterial {
    const key = `${color}|${roughness}|${opts.map?.uuid ?? ""}|${opts.metalness ?? 0}|${opts.emissive ?? 0}|${opts.side ?? 0}`;
    let m = this.matCache.get(key);
    if (!m) {
      m = new THREE.MeshStandardMaterial({
        color,
        roughness,
        metalness: opts.metalness ?? 0.02,
        map: opts.map ?? null,
        emissive: opts.emissive ?? 0x000000,
        side: opts.side ?? THREE.FrontSide,
      });
      this.matCache.set(key, m);
    }
    return m;
  }

  collider(
    x: number,
    y: number,
    z: number,
    hx: number,
    hy: number,
    hz: number,
    rotY = 0,
    tag?: string,
  ) {
    this.colliders.push({ x, y, z, hx, hy, hz, rotY, tag });
  }

  /** Box mesh in world coords; optional collider. y is the box center. */
  box(
    parent: THREE.Object3D,
    w: number,
    h: number,
    d: number,
    material: THREE.Material,
    x: number,
    y: number,
    z: number,
    opts: { rotY?: number; collide?: boolean; cast?: boolean; tag?: string; world?: { x: number; z: number; rotY: number } } = {},
  ): THREE.Mesh {
    const m = new THREE.Mesh(new THREE.BoxGeometry(w, h, d), material);
    m.position.set(x, y, z);
    m.rotation.y = opts.rotY ?? 0;
    m.castShadow = opts.cast ?? true;
    m.receiveShadow = true;
    parent.add(m);
    if (opts.collide) {
      const wp = opts.world
        ? localToWorld(x, z, opts.world)
        : { x, z };
      const wy = opts.world ? y + (parent.position?.y ?? 0) : y;
      this.collider(
        wp.x,
        wy,
        wp.z,
        w / 2,
        h / 2,
        d / 2,
        (opts.rotY ?? 0) + (opts.world?.rotY ?? 0),
        opts.tag,
      );
    }
    return m;
  }

  interact(i: Interactable) {
    this.interactables.push(i);
  }

  surface(surface: Surface, priority: number, test: (x: number, z: number) => boolean) {
    this.surfaces.push({ surface, priority, test });
  }

  /**
   * Post-and-rail fence following the terrain. One oriented collider per span
   * so diagonal fences never block the space beside them.
   * Rounded tapered posts + soft round rails (not box posts).
   */
  fence(
    ax: number,
    az: number,
    bx: number,
    bz: number,
    opts: { color?: number; spacing?: number; tag?: string; height?: number; parent?: THREE.Object3D } = {},
  ) {
    const parent = opts.parent ?? this.group;
    // Cream wood rails — ranch neutral, never pink
    const railMat = this.mat(opts.color ?? 0xe8dcc4, 0.72);
    const postMat = this.mat(0x8a6a48, 0.82);
    const len = Math.hypot(bx - ax, bz - az);
    if (len < 0.01) return;
    const spacing = opts.spacing ?? 2.45;
    const n = Math.max(1, Math.round(len / spacing));
    const height = opts.height ?? 1.25;
    const ang = Math.atan2(bz - az, bx - ax);
    const postH = height + 0.22;
    // Fat rounded posts with obvious taper + root flare
    const postGeo = taperedPostGeo(postH, 0.055, 0.095, 14);
    for (let i = 0; i <= n; i++) {
      const t = i / n;
      const x = ax + (bx - ax) * t;
      const z = az + (bz - az) * t;
      const post = new THREE.Mesh(postGeo, postMat);
      post.position.set(x, heightAt(x, z) + postH / 2 - 0.06, z);
      post.castShadow = true;
      parent.add(post);
      const cap = new THREE.Mesh(new THREE.SphereGeometry(0.078, 12, 8), postMat);
      cap.position.set(x, heightAt(x, z) + postH - 0.02, z);
      cap.scale.set(1, 0.5, 1);
      parent.add(cap);
      if (i === n) break;
      const x2 = ax + (bx - ax) * ((i + 1) / n);
      const z2 = az + (bz - az) * ((i + 1) / n);
      const segLen = Math.hypot(x2 - x, z2 - z);
      const h1 = heightAt(x, z);
      const h2 = heightAt(x2, z2);
      const pitch = Math.atan2(h2 - h1, segLen);
      // Three tapered round rails — unmistakable vs box planks
      for (const ry of [height * 0.28, height * 0.55, height * 0.82]) {
        const rail = new THREE.Mesh(softRailGeo(segLen + 0.1, 0.048, 10), railMat);
        rail.position.set((x + x2) / 2, (h1 + h2) / 2 + ry, (z + z2) / 2);
        rail.rotation.set(0, -ang, pitch, "YXZ");
        rail.castShadow = true;
        parent.add(rail);
      }
      const cx = (x + x2) / 2;
      const cz = (z + z2) / 2;
      this.collider(cx, (h1 + h2) / 2 + height / 2, cz, segLen / 2 + 0.05, height / 2 + 0.1, 0.12, -ang, opts.tag);
    }
  }

  /** Flat textured decal lying on the terrain (path ribbons, pads) */
  groundStrip(
    ax: number,
    az: number,
    bx: number,
    bz: number,
    width: number,
    material: THREE.Material,
    lift = 0.06,
  ) {
    const len = Math.hypot(bx - ax, bz - az);
    // Dense along-length segs so paths hug hills without gaps or cliffs
    const segs = Math.max(4, Math.ceil(len / 1.15));
    const across = Math.max(4, Math.ceil(width / 0.85));
    const geo = new THREE.PlaneGeometry(width, len, across, segs);
    geo.rotateX(-Math.PI / 2);
    const ang = Math.atan2(bx - ax, bz - az);
    const pos = geo.attributes.position!;
    const cos = Math.cos(ang);
    const sin = Math.sin(ang);
    const mx = (ax + bx) / 2;
    const mz = (az + bz) / 2;
    // Soft edge feather: lower path lips so dirt blends into grass
    const halfW = width / 2;
    for (let i = 0; i < pos.count; i++) {
      const lx = pos.getX(i);
      const lz = pos.getZ(i);
      const edge = Math.min(1, Math.abs(lx) / halfW);
      const feather = edge * edge * edge;
      const wx = mx + lx * cos + lz * sin;
      const wz = mz - lx * sin + lz * cos;
      pos.setXYZ(i, wx, heightAt(wx, wz) + lift * (1 - feather * 0.72), wz);
    }
    geo.computeVertexNormals();
    const m = new THREE.Mesh(geo, material);
    m.receiveShadow = true;
    // Reduce z-fighting with terrain / overlapping path joins
    const mat = m.material as THREE.Material;
    mat.polygonOffset = true;
    mat.polygonOffsetFactor = -1;
    mat.polygonOffsetUnits = -2;
    this.group.add(m);
    return m;
  }

  /** Disc decal draped over terrain — radial feather at the lip */
  groundDisc(x: number, z: number, r: number, material: THREE.Material, lift = 0.05, segs = 48) {
    const geo = new THREE.CircleGeometry(r, segs, 0, Math.PI * 2);
    geo.rotateX(-Math.PI / 2);
    const pos = geo.attributes.position!;
    for (let i = 0; i < pos.count; i++) {
      const lx = pos.getX(i);
      const lz = pos.getZ(i);
      const rad = Math.hypot(lx, lz) / Math.max(r, 1e-4);
      const feather = rad * rad;
      const wx = x + lx;
      const wz = z + lz;
      pos.setXYZ(i, wx, heightAt(wx, wz) + lift * (1 - feather * 0.75), wz);
    }
    geo.computeVertexNormals();
    const m = new THREE.Mesh(geo, material);
    m.receiveShadow = true;
    this.group.add(m);
    return m;
  }

  /** Rectangle decal draped over terrain */
  groundRect(x: number, z: number, w: number, d: number, material: THREE.Material, lift = 0.05, rotY = 0) {
    const geo = new THREE.PlaneGeometry(w, d, Math.ceil(w / 2), Math.ceil(d / 2));
    geo.rotateX(-Math.PI / 2);
    const pos = geo.attributes.position!;
    const c = Math.cos(rotY);
    const s = Math.sin(rotY);
    for (let i = 0; i < pos.count; i++) {
      const lx = pos.getX(i);
      const lz = pos.getZ(i);
      const wx = x + lx * c + lz * s;
      const wz = z - lx * s + lz * c;
      pos.setXYZ(i, wx, heightAt(wx, wz) + lift, wz);
    }
    geo.computeVertexNormals();
    const m = new THREE.Mesh(geo, material);
    m.receiveShadow = true;
    this.group.add(m);
    return m;
  }

  /** Floating name sign (canvas sprite) */
  label(text: string, x: number, y: number, z: number, scale = 1, color = "#5a3a2a") {
    const c = document.createElement("canvas");
    c.width = 512;
    c.height = 128;
    const g = c.getContext("2d")!;
    const tex = new THREE.CanvasTexture(c);
    tex.colorSpace = THREE.SRGBColorSpace;
    const draw = (t: string) => {
      g.clearRect(0, 0, 512, 128);
      g.fillStyle = "rgba(255,250,240,0.92)";
      roundRect(g, 6, 14, 500, 100, 40);
      g.fill();
      g.strokeStyle = "rgba(140,90,55,0.85)";
      g.lineWidth = 6;
      g.stroke();
      g.fillStyle = color;
      g.textAlign = "center";
      g.textBaseline = "middle";
      let size = 54;
      do g.font = `bold ${size}px 'Trebuchet MS', sans-serif`;
      while (g.measureText(t).width > 460 && (size -= 4) > 22);
      g.fillText(t, 256, 66);
      tex.needsUpdate = true;
    };
    draw(text);
    const sp = new THREE.Sprite(new THREE.SpriteMaterial({ map: tex, depthWrite: false, transparent: true }));
    sp.scale.set(3.2 * scale, 0.8 * scale, 1);
    sp.position.set(x, y, z);
    sp.userData.setText = draw;
    this.group.add(sp);
    return sp;
  }

  /** Painted wooden sign board with text, standing on two posts */
  signBoard(text: string, x: number, z: number, rotY: number, sub = "") {
    const g = new THREE.Group();
    const wood = this.mat(0x7a5536, 0.85, { map: Textures.wood });
    for (const sx of [-0.7, 0.7]) {
      const p = new THREE.Mesh(taperedPostGeo(2.0, 0.04, 0.055, 8), wood);
      p.position.set(sx, 1.0, 0);
      p.castShadow = true;
      g.add(p);
    }
    const c = document.createElement("canvas");
    c.width = 512;
    c.height = 256;
    const ctx = c.getContext("2d")!;
    ctx.fillStyle = "#efe2c8";
    ctx.fillRect(0, 0, 512, 256);
    ctx.strokeStyle = "#7a5536";
    ctx.lineWidth = 14;
    ctx.strokeRect(7, 7, 498, 242);
    ctx.fillStyle = "#4a2e1e";
    ctx.textAlign = "center";
    ctx.font = "bold 58px 'Trebuchet MS', sans-serif";
    ctx.fillText(text, 256, sub ? 110 : 140);
    if (sub) {
      ctx.font = "36px 'Trebuchet MS', sans-serif";
      ctx.fillText(sub, 256, 180);
    }
    const tex = new THREE.CanvasTexture(c);
    tex.colorSpace = THREE.SRGBColorSpace;
    const board = new THREE.Mesh(
      beveledBoxGeo(1.85, 0.95, 0.1, 0.04, 2),
      [wood, wood, wood, wood, new THREE.MeshStandardMaterial({ map: tex, roughness: 0.8 }), wood],
    );
    board.position.set(0, 1.55, 0.06);
    board.castShadow = true;
    g.add(board);
    // Soft pitched terracotta canopy over venue signs
    for (const s of [-1, 1] as const) {
      const roof = new THREE.Mesh(beveledBoxGeo(2.1, 0.08, 0.35, 0.03, 2), this.mat(0xa85a38, 0.82, { map: Textures.shingles }));
      roof.position.set(0, 2.15, s * 0.14);
      roof.rotation.x = s * 0.4;
      g.add(roof);
    }
    g.position.set(x, heightAt(x, z), z);
    g.rotation.y = rotY;
    this.group.add(g);
    this.collider(x, heightAt(x, z) + 0.9, z, 0.85, 0.9, 0.12, rotY);
    return g;
  }
}

export function localToWorld(lx: number, lz: number, t: { x: number; z: number; rotY: number }) {
  const c = Math.cos(t.rotY);
  const s = Math.sin(t.rotY);
  return { x: t.x + lx * c + lz * s, z: t.z - lx * s + lz * c };
}

export function roundRect(g: CanvasRenderingContext2D, x: number, y: number, w: number, h: number, r: number) {
  g.beginPath();
  g.moveTo(x + r, y);
  g.arcTo(x + w, y, x + w, y + h, r);
  g.arcTo(x + w, y + h, x, y + h, r);
  g.arcTo(x, y + h, x, y, r);
  g.arcTo(x, y, x + w, y, r);
  g.closePath();
}

/**
 * Wall panel along local X with rectangular openings (doors/windows).
 * Emits meshes + oriented colliders. Coordinates are in the `frame` space.
 */
export function wallWithOpenings(
  wb: WorldBuilder,
  parent: THREE.Object3D,
  frame: { x: number; z: number; rotY: number; baseY: number },
  material: THREE.Material,
  opts: {
    /** wall center in frame-local coords */
    cx: number;
    cz: number;
    length: number;
    height: number;
    thick: number;
    /** wall runs along local X when 0, along local Z when π/2 */
    rot: number;
    openings: { at: number; width: number; bottom: number; top: number }[];
  },
) {
  const { cx, cz, length, height, thick, rot } = opts;
  const pieces: { a: number; b: number; y0: number; y1: number }[] = [];
  const sorted = [...opts.openings].sort((p, q) => p.at - q.at);
  let cursor = -length / 2;
  for (const o of sorted) {
    const a = o.at - o.width / 2;
    const b = o.at + o.width / 2;
    if (a > cursor) pieces.push({ a: cursor, b: a, y0: 0, y1: height });
    if (o.bottom > 0) pieces.push({ a, b, y0: 0, y1: o.bottom });
    if (o.top < height) pieces.push({ a, b, y0: o.top, y1: height });
    cursor = b;
  }
  if (cursor < length / 2) pieces.push({ a: cursor, b: length / 2, y0: 0, y1: height });
  const dirX = Math.cos(rot);
  const dirZ = -Math.sin(rot);
  for (const p of pieces) {
    const w = p.b - p.a;
    const h = p.y1 - p.y0;
    if (w < 0.01 || h < 0.01) continue;
    const mid = (p.a + p.b) / 2;
    const lx = cx + dirX * mid;
    const lz = cz + dirZ * mid;
    const ly = frame.baseY + (p.y0 + p.y1) / 2;
    // Beveled wall panels — soft edges catch light; no AABB Minecraft slabs
    const bevel = Math.min(0.1, w * 0.12, h * 0.08, thick * 0.45);
    const mesh = new THREE.Mesh(beveledBoxGeo(w, h, thick, bevel, 3), material);
    mesh.position.set(lx, (p.y0 + p.y1) / 2, lz);
    mesh.rotation.y = rot;
    mesh.castShadow = true;
    mesh.receiveShadow = true;
    parent.add(mesh);
    const wp = localToWorld(lx, lz, frame);
    wb.collider(wp.x, ly, wp.z, w / 2, h / 2, thick / 2 + 0.02, rot + frame.rotY);
  }
}
