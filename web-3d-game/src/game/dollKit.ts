import * as THREE from "three";

/** One elliptical (or super-elliptical) ring of a lofted surface */
export type Ring = {
  c: THREE.Vector3;
  /** half-width along the lateral axis */
  rx: number;
  /** half-height along the "up" axis */
  ry: number;
  /** super-ellipse exponent: 2 = ellipse, >2 = squarer */
  n?: number;
  /** shift the ellipse down (−) / up (+) relative to c in the up axis — e.g. deeper belly */
  sag?: number;
};

export type LoftOpts = {
  radial?: number;
  /** lateral reference axis (kept perpendicular to the path) */
  side?: THREE.Vector3;
  capStart?: boolean;
  capEnd?: boolean;
  /** brightness multiplier per vertex (vertex colors), e.g. darker underside */
  shade?: (ring: number, angle: number, p: THREE.Vector3) => number;
  /** extra per-vertex offset along the normal */
  bump?: (ring: number, angle: number) => number;
  /** catmull-rom smoothing subdivisions between rings */
  subdiv?: number;
};

function lerpRing(a: Ring, b: Ring, t: number, c: THREE.Vector3): Ring {
  return {
    c,
    rx: a.rx + (b.rx - a.rx) * t,
    ry: a.ry + (b.ry - a.ry) * t,
    n: (a.n ?? 2) + ((b.n ?? 2) - (a.n ?? 2)) * t,
    sag: (a.sag ?? 0) + ((b.sag ?? 0) - (a.sag ?? 0)) * t,
  };
}

/** Smooth rings with a Catmull-Rom path through the ring centers */
export function smoothRings(rings: Ring[], subdiv: number): Ring[] {
  if (subdiv <= 1 || rings.length < 3) return rings;
  const curve = new THREE.CatmullRomCurve3(rings.map((r) => r.c), false, "centripetal");
  const out: Ring[] = [];
  const segs = rings.length - 1;
  for (let i = 0; i < segs; i++) {
    for (let k = 0; k < subdiv; k++) {
      const t = k / subdiv;
      const u = (i + t) / segs;
      const raw = t * t * (3 - 2 * t) * 0.35 + t * 0.65;
      out.push(lerpRing(rings[i]!, rings[i + 1]!, raw, curve.getPoint(u)));
    }
  }
  out.push({ ...rings[rings.length - 1]! });
  return out;
}

/**
 * Loft a closed tube through rings. One continuous indexed surface with
 * no seam duplicates so normals stay perfectly smooth (doll-like).
 */
export function loft(input: Ring[], opts: LoftOpts = {}): THREE.BufferGeometry {
  const rings = smoothRings(input, opts.subdiv ?? 3);
  const R = opts.radial ?? 18;
  const sideRef = (opts.side ?? new THREE.Vector3(0, 0, 1)).clone().normalize();
  const pos: number[] = [];
  const col: number[] = [];
  const idx: number[] = [];
  const t = new THREE.Vector3();
  const s = new THREE.Vector3();
  const u = new THREE.Vector3();
  const p = new THREE.Vector3();
  const useColor = !!opts.shade;
  for (let i = 0; i < rings.length; i++) {
    const r = rings[i]!;
    const prev = rings[Math.max(0, i - 1)]!.c;
    const next = rings[Math.min(rings.length - 1, i + 1)]!.c;
    t.subVectors(next, prev).normalize();
    s.copy(sideRef).addScaledVector(t, -sideRef.dot(t));
    if (s.lengthSq() < 1e-6) s.set(0, 0, 1);
    s.normalize();
    u.crossVectors(s, t).normalize();
    const n = r.n ?? 2;
    for (let k = 0; k < R; k++) {
      const a = (k / R) * Math.PI * 2;
      const ca = Math.cos(a);
      const sa = Math.sin(a);
      const ex = Math.sign(ca) * Math.pow(Math.abs(ca), 2 / n);
      const ey = Math.sign(sa) * Math.pow(Math.abs(sa), 2 / n);
      const b = opts.bump ? opts.bump(i, a) : 0;
      p.copy(r.c)
        .addScaledVector(s, ex * (r.rx + b))
        .addScaledVector(u, ey * (r.ry + b) - (r.sag ?? 0) * (ey < 0 ? -ey : 0));
      pos.push(p.x, p.y, p.z);
      if (useColor) {
        const v = opts.shade!(i, a, p);
        col.push(v, v, v);
      }
    }
  }
  for (let i = 0; i < rings.length - 1; i++) {
    for (let k = 0; k < R; k++) {
      const a = i * R + k;
      const b = i * R + ((k + 1) % R);
      const c = (i + 1) * R + k;
      const d = (i + 1) * R + ((k + 1) % R);
      idx.push(a, c, b, b, c, d);
    }
  }
  const addCap = (ringIdx: number, flip: boolean) => {
    const r = rings[ringIdx]!;
    const center = pos.length / 3;
    pos.push(r.c.x, r.c.y, r.c.z);
    if (useColor) {
      const v = opts.shade!(ringIdx, -1, r.c);
      col.push(v, v, v);
    }
    for (let k = 0; k < R; k++) {
      const a = ringIdx * R + k;
      const b = ringIdx * R + ((k + 1) % R);
      if (flip) idx.push(center, a, b);
      else idx.push(center, b, a);
    }
  };
  if (opts.capStart !== false) addCap(0, false);
  if (opts.capEnd !== false) addCap(rings.length - 1, true);
  const g = new THREE.BufferGeometry();
  g.setAttribute("position", new THREE.Float32BufferAttribute(pos, 3));
  if (useColor) g.setAttribute("color", new THREE.Float32BufferAttribute(col, 3));
  g.setIndex(idx);
  g.computeVertexNormals();
  return g;
}

/**
 * Tapered limb hanging down −Y from the origin (joint at top).
 * radii: [t 0..1 along length, radius]. Ends close smoothly.
 */
export function limb(len: number, radii: [number, number][], opts: { radial?: number; flatten?: number; forward?: number } = {}) {
  const pts: THREE.Vector2[] = [];
  const first = radii[0]!;
  const last = radii[radii.length - 1]!;
  // rounded top cap
  for (let k = 0; k <= 4; k++) {
    const a = (k / 4) * (Math.PI / 2);
    pts.push(new THREE.Vector2(first[1] * Math.sin(a), first[1] * Math.cos(a) * 0.9));
  }
  for (const [t, r] of radii) pts.push(new THREE.Vector2(r, -t * len));
  for (let k = 1; k <= 4; k++) {
    const a = (k / 4) * (Math.PI / 2);
    pts.push(new THREE.Vector2(last[1] * Math.cos(a), -len - last[1] * Math.sin(a) * 0.9));
  }
  const g = new THREE.LatheGeometry(pts, opts.radial ?? 14);
  if (opts.flatten) g.scale(1, 1, opts.flatten);
  if (opts.forward) {
    // bow the limb forward (+X) along its length, e.g. calf/forearm curve
    const p = g.attributes.position as THREE.BufferAttribute;
    for (let i = 0; i < p.count; i++) {
      const y = -p.getY(i) / len;
      p.setX(i, p.getX(i) + Math.sin(Math.min(1, Math.max(0, y)) * Math.PI) * opts.forward);
    }
    g.computeVertexNormals();
  }
  return g;
}

/** Group pivot helper: joint at given local position */
export function joint(parent: THREE.Object3D, x: number, y: number, z: number, name = ""): THREE.Group {
  const g = new THREE.Group();
  g.name = name;
  g.position.set(x, y, z);
  parent.add(g);
  return g;
}

export function mesh(geo: THREE.BufferGeometry, mat: THREE.Material, parent?: THREE.Object3D, cast = true) {
  const m = new THREE.Mesh(geo, mat);
  m.castShadow = cast;
  m.receiveShadow = true;
  if (parent) parent.add(m);
  return m;
}

export function v(x: number, y: number, z: number) {
  return new THREE.Vector3(x, y, z);
}

/** Soft "doll vinyl" material: smooth satin sheen, never chunky-plastic */
export function vinyl(color: number, opts: { rough?: number; sheen?: number; vertexColors?: boolean; map?: THREE.Texture } = {}) {
  return new THREE.MeshPhysicalMaterial({
    color,
    roughness: opts.rough ?? 0.42,
    metalness: 0,
    sheen: opts.sheen ?? 0.45,
    sheenRoughness: 0.5,
    sheenColor: new THREE.Color(0xffffff),
    clearcoat: 0.14,
    clearcoatRoughness: 0.45,
    vertexColors: opts.vertexColors ?? false,
    map: opts.map ?? null,
  });
}

/** Satin coat for horses: soft Barbie-toy gloss with muscle highlights */
export function coatMaterial(color: number, map?: THREE.Texture) {
  return new THREE.MeshPhysicalMaterial({
    color,
    roughness: 0.34,
    metalness: 0,
    sheen: 0.75,
    sheenRoughness: 0.38,
    sheenColor: new THREE.Color(color).lerp(new THREE.Color(0xffffff), 0.55),
    clearcoat: 0.38,
    clearcoatRoughness: 0.28,
    vertexColors: true,
    map: map ?? null,
  });
}

export function canvasTex(w: number, h: number, draw: (g: CanvasRenderingContext2D) => void, repeat = false) {
  const c = document.createElement("canvas");
  c.width = w;
  c.height = h;
  draw(c.getContext("2d")!);
  const t = new THREE.CanvasTexture(c);
  t.colorSpace = THREE.SRGBColorSpace;
  t.anisotropy = 4;
  if (repeat) t.wrapS = t.wrapT = THREE.RepeatWrapping;
  return t;
}

export function hex(c: number) {
  return `#${c.toString(16).padStart(6, "0")}`;
}
