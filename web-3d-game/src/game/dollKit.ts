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
  const curve = new THREE.CatmullRomCurve3(
    rings.map((r) => r.c),
    false,
    "centripetal",
  );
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
  const rings = smoothRings(input, opts.subdiv ?? 5);
  const R = opts.radial ?? 28;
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
export function limb(
  len: number,
  radii: [number, number][],
  opts: { radial?: number; flatten?: number; forward?: number } = {},
) {
  const pts: THREE.Vector2[] = [];
  const first = radii[0]!;
  const last = radii[radii.length - 1]!;
  // rounded top cap — more segments for doll-smooth silhouettes
  for (let k = 0; k <= 6; k++) {
    const a = (k / 6) * (Math.PI / 2);
    pts.push(new THREE.Vector2(first[1] * Math.sin(a), first[1] * Math.cos(a) * 0.92));
  }
  for (const [t, r] of radii) pts.push(new THREE.Vector2(r, -t * len));
  for (let k = 1; k <= 6; k++) {
    const a = (k / 6) * (Math.PI / 2);
    pts.push(new THREE.Vector2(last[1] * Math.cos(a), -len - last[1] * Math.sin(a) * 0.92));
  }
  const g = new THREE.LatheGeometry(pts, opts.radial ?? 22);
  if (opts.flatten) g.scale(1, 1, opts.flatten);
  if (opts.forward) {
    const p = g.attributes.position as THREE.BufferAttribute;
    for (let i = 0; i < p.count; i++) {
      const y = -p.getY(i) / len;
      p.setX(i, p.getX(i) + Math.sin(Math.min(1, Math.max(0, y)) * Math.PI) * opts.forward);
    }
    g.computeVertexNormals();
  }
  return g;
}

/**
 * Soft flowing hair/mane lock: flattened tapered lathe tube (Barbie ribbon strand).
 * Hangs along −Y; rotate after parenting.
 */
export function strand(
  len: number,
  thick: number,
  opts: { radial?: number; flatten?: number; wave?: number; taper?: number } = {},
) {
  const taper = opts.taper ?? 0.1;
  const wave = opts.wave ?? 0;
  const pts: THREE.Vector2[] = [];
  // denser profile for Barbie ribbon-lock silhouette
  for (let k = 0; k <= 14; k++) {
    const t = k / 14;
    const r = thick * (1 - t * (1 - taper)) * (0.82 + 0.18 * Math.sin(t * Math.PI));
    pts.push(new THREE.Vector2(Math.max(0.002, r), -t * len));
  }
  const g = new THREE.LatheGeometry(pts, opts.radial ?? 26);
  if (opts.flatten ?? 0.36) g.scale(1, 1, opts.flatten ?? 0.36);
  if (wave) {
    const p = g.attributes.position as THREE.BufferAttribute;
    for (let i = 0; i < p.count; i++) {
      const y = -p.getY(i) / len;
      p.setX(i, p.getX(i) + Math.sin(y * Math.PI * 2.4) * wave * y);
      p.setZ(i, p.getZ(i) + Math.sin(y * Math.PI * 1.7 + 0.5) * wave * 0.6 * y);
    }
    g.computeVertexNormals();
  }
  return g;
}

/** Soft capsule along −Y (rounded limb segment without hard cylinder ends) */
export function softCapsule(len: number, rTop: number, rBot: number, radial = 22) {
  return limb(len, [[0, rTop], [0.5, (rTop + rBot) * 0.5], [1, rBot]], { radial });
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

/** Soft satin skin/cloth — mild sheen, no plastic clearcoat glare */
export function vinyl(
  color: number,
  opts: { rough?: number; sheen?: number; vertexColors?: boolean; map?: THREE.Texture } = {},
) {
  return new THREE.MeshStandardMaterial({
    color,
    roughness: opts.rough ?? 0.52,
    metalness: 0,
    vertexColors: opts.vertexColors ?? false,
    map: opts.map ?? null,
  });
}

/** Fine grain roughness map so coats catch soft specular without plastic glare */
function coatRoughnessMap() {
  return canvasTex(
    128,
    128,
    (g) => {
      const img = g.createImageData(128, 128);
      for (let i = 0; i < img.data.length; i += 4) {
        const n = 148 + ((Math.sin(i * 0.37) * 12 + Math.cos(i * 0.11) * 8) | 0);
        const v = Math.max(110, Math.min(200, n));
        img.data[i] = v;
        img.data[i + 1] = v;
        img.data[i + 2] = v;
        img.data[i + 3] = 255;
      }
      g.putImageData(img, 0, 0);
    },
    true,
  );
}

let _coatRough: THREE.Texture | null = null;

/** Satin horse coat: MeshStandardMaterial, soft specular, subtle roughness grain */
export function coatMaterial(color: number, map?: THREE.Texture) {
  if (!_coatRough) {
    _coatRough = coatRoughnessMap();
    _coatRough.repeat.set(4, 4);
  }
  return new THREE.MeshStandardMaterial({
    color,
    roughness: 0.48,
    metalness: 0,
    roughnessMap: _coatRough,
    vertexColors: true,
    map: map ?? null,
  });
}

/** Soft hair volume material (mane / doll hair) */
export function hairMaterial(color: number) {
  return new THREE.MeshStandardMaterial({
    color,
    roughness: 0.58,
    metalness: 0,
    side: THREE.DoubleSide,
  });
}

export function canvasTex(w: number, h: number, draw: (g: CanvasRenderingContext2D) => void, repeat = false) {
  const c = document.createElement("canvas");
  c.width = w;
  c.height = h;
  draw(c.getContext("2d")!);
  const t = new THREE.CanvasTexture(c);
  t.colorSpace = THREE.SRGBColorSpace;
  t.anisotropy = 8;
  if (repeat) t.wrapS = t.wrapT = THREE.RepeatWrapping;
  return t;
}

export function hex(c: number) {
  return `#${c.toString(16).padStart(6, "0")}`;
}
