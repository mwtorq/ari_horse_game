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

export type LoftCtx = { c: THREE.Vector3; s: THREE.Vector3; u: THREE.Vector3; ex: number; ey: number; f: number };

export type LoftOpts = {
  radial?: number;
  /** lateral reference axis (kept perpendicular to the path) */
  side?: THREE.Vector3;
  capStart?: boolean;
  capEnd?: boolean;
  /** brightness multiplier per vertex (vertex colors), e.g. darker underside */
  shade?: (ring: number, angle: number, p: THREE.Vector3) => number;
  /** extra per-vertex offset along the normal; ctx exposes the ring frame (s = lateral, u = up axis) and unit-ellipse coords */
  bump?: (ring: number, angle: number, ctx: LoftCtx) => number;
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
  const rings = smoothRings(input, opts.subdiv ?? 7);
  const R = opts.radial ?? 40;
  const sideRef = (opts.side ?? new THREE.Vector3(0, 0, 1)).clone().normalize();
  const pos: number[] = [];
  const col: number[] = [];
  const idx: number[] = [];
  const t = new THREE.Vector3();
  const s = new THREE.Vector3();
  const u = new THREE.Vector3();
  const p = new THREE.Vector3();
  const useColor = !!opts.shade;
  const ctx: LoftCtx = { c: new THREE.Vector3(), s, u, ex: 0, ey: 0, f: 0 };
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
      let b = 0;
      if (opts.bump) {
        ctx.c.copy(r.c);
        ctx.ex = ex;
        ctx.ey = ey;
        ctx.f = i / (rings.length - 1);
        b = opts.bump(i, a, ctx);
      }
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

/** Merge geometries (optionally transformed) into one indexed position/normal/color buffer — one draw call for many locks */
export function mergeGeos(parts: { g: THREE.BufferGeometry; m?: THREE.Matrix4 }[]): THREE.BufferGeometry {
  const pos: number[] = [];
  const nor: number[] = [];
  const col: number[] = [];
  const idx: number[] = [];
  const anyColor = parts.some((p) => !!p.g.getAttribute("color"));
  const v3 = new THREE.Vector3();
  const nm = new THREE.Matrix3();
  for (const { g, m } of parts) {
    const base = pos.length / 3;
    const P = g.getAttribute("position") as THREE.BufferAttribute;
    const N = g.getAttribute("normal") as THREE.BufferAttribute | undefined;
    const C = g.getAttribute("color") as THREE.BufferAttribute | undefined;
    if (m) nm.getNormalMatrix(m);
    for (let i = 0; i < P.count; i++) {
      v3.fromBufferAttribute(P, i);
      if (m) v3.applyMatrix4(m);
      pos.push(v3.x, v3.y, v3.z);
      if (N) {
        v3.fromBufferAttribute(N, i);
        if (m) v3.applyMatrix3(nm).normalize();
        nor.push(v3.x, v3.y, v3.z);
      } else nor.push(0, 1, 0);
      if (anyColor) {
        if (C) col.push(C.getX(i), C.getY(i), C.getZ(i));
        else col.push(1, 1, 1);
      }
    }
    const I = g.getIndex();
    if (I) for (let i = 0; i < I.count; i++) idx.push(base + I.getX(i));
    else for (let i = 0; i < P.count; i++) idx.push(base + i);
    g.dispose();
  }
  const out = new THREE.BufferGeometry();
  out.setAttribute("position", new THREE.Float32BufferAttribute(pos, 3));
  out.setAttribute("normal", new THREE.Float32BufferAttribute(nor, 3));
  if (anyColor) out.setAttribute("color", new THREE.Float32BufferAttribute(col, 3));
  out.setIndex(idx);
  return out;
}

/** Constant vertex tint so lathe/sphere masses match the shaded loft body they blend into */
export function tint(g: THREE.BufferGeometry, k: number) {
  const n = (g.getAttribute("position") as THREE.BufferAttribute).count;
  const c = new Float32Array(n * 3).fill(k);
  g.setAttribute("color", new THREE.BufferAttribute(c, 3));
  return g;
}

/** Cubic-smooth a [t, radius] profile into n samples (feeds limb() for rounded muscle/joint swells) */
export function smoothProfile(radii: [number, number][], n: number): [number, number][] {
  const out: [number, number][] = [];
  const m = radii.length;
  const at = (i: number) => radii[Math.max(0, Math.min(m - 1, i))]!;
  for (let k = 0; k < n; k++) {
    const t = k / (n - 1);
    let i = 0;
    while (i < m - 2 && t > radii[i + 1]![0]) i++;
    const a = radii[i]!;
    const b = radii[i + 1]!;
    const u = b[0] === a[0] ? 0 : (t - a[0]) / (b[0] - a[0]);
    const p0 = at(i - 1)[1];
    const p1 = a[1];
    const p2 = b[1];
    const p3 = at(i + 2)[1];
    const u2 = u * u;
    const u3 = u2 * u;
    const r = 0.5 * (2 * p1 + (-p0 + p2) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u2 + (-p0 + 3 * p1 - 3 * p2 + p3) * u3);
    out.push([t, Math.max(0.002, r)]);
  }
  return out;
}

export type RibbonOpts = {
  /** width direction reference (default: lateral Z) */
  side?: THREE.Vector3;
  radial?: number;
  taper?: number;
  /** vertex brightness at root → tip */
  tone?: [number, number];
  /** per-lock brightness jitter */
  jitter?: number;
  squareness?: number;
  /** profile swell: 0 = constant width */
  swell?: number;
  /** width fraction at the root (<1 grows the lock out of its bundle instead of starting as a flat chip) */
  root?: number;
};

/**
 * Flowing hair lock: a flattened tube lofted through arbitrary spine points (many overlapping
 * ribbons read as combed hair). Vertex colors carry a root→tip gradient.
 */
export function ribbon(points: THREE.Vector3[], width: number, thick: number, o: RibbonOpts = {}): THREE.BufferGeometry {
  const n = points.length;
  const taper = o.taper ?? 0.1;
  const swell = o.swell ?? 0.2;
  const [t0, t1] = o.tone ?? [0.78, 1.08];
  const jit = o.jitter ?? 1;
  const rings: Ring[] = points.map((c, i) => {
    const t = i / (n - 1);
    const prof = 1 - swell + swell * Math.sin(Math.min(1, t * 1.7) * Math.PI * 0.5 + 0.35);
    const rootK = o.root === undefined ? 1 : o.root + (1 - o.root) * Math.min(1, t / 0.3) ** 0.8;
    const k = prof * rootK * (1 - (1 - taper) * Math.pow(t, 1.25));
    return { c, rx: Math.max(0.0015, width * k), ry: Math.max(0.0012, thick * (0.55 + 0.45 * k)), n: o.squareness ?? 2.4 };
  });
  return loft(rings, {
    radial: o.radial ?? 8,
    side: o.side ?? new THREE.Vector3(0, 0, 1),
    subdiv: 1,
    shade: (i, a) => {
      const t = i / (n - 1);
      const rim = a < 0 ? 1 : 0.94 + 0.06 * Math.sin(a);
      return (t0 + (t1 - t0) * t) * jit * rim;
    },
  });
}

/** Three-strand plait: strands wind helically around the spine (twisted bundle, not stacked beads) */
export function plait(
  spine: THREE.Vector3[],
  radius: number,
  o: { turns?: number; phase?: number; radial?: number; tone?: [number, number]; taper?: number } = {},
): THREE.BufferGeometry {
  const n = spine.length;
  const turns = o.turns ?? 3.2;
  const phase = o.phase ?? 0;
  const [t0, t1] = o.tone ?? [0.8, 1.05];
  const taper = o.taper ?? 0.55;
  const parts: { g: THREE.BufferGeometry }[] = [];
  const tan = new THREE.Vector3();
  const nrm = new THREE.Vector3();
  const bin = new THREE.Vector3();
  const frames: { n: THREE.Vector3; b: THREE.Vector3 }[] = [];
  for (let i = 0; i < n; i++) {
    tan.subVectors(spine[Math.min(n - 1, i + 1)]!, spine[Math.max(0, i - 1)]!).normalize();
    nrm.set(0, 0, 1).addScaledVector(tan, -tan.z);
    if (nrm.lengthSq() < 1e-6) nrm.set(1, 0, 0);
    nrm.normalize();
    bin.crossVectors(tan, nrm).normalize();
    frames.push({ n: nrm.clone(), b: bin.clone() });
  }
  for (let sIdx = 0; sIdx < 3; sIdx++) {
    const pts = spine.map((c, i) => {
      const t = i / (n - 1);
      const ang = phase + t * turns * Math.PI * 2 + (sIdx / 3) * Math.PI * 2;
      const rr = radius * 0.55 * (1 - (1 - taper) * t);
      const f = frames[i]!;
      return c.clone().addScaledVector(f.n, Math.cos(ang) * rr).addScaledVector(f.b, Math.sin(ang) * rr);
    });
    const rings: Ring[] = pts.map((c, i) => {
      const t = i / (n - 1);
      const r = radius * 0.5 * (1 - (1 - taper) * t) * (0.92 + 0.08 * Math.sin(i * 2.4 + sIdx));
      return { c, rx: r, ry: r * 0.9 };
    });
    parts.push({
      g: loft(rings, {
        radial: o.radial ?? 7,
        subdiv: 1,
        capStart: false,
        capEnd: sIdx === 0,
        shade: (i, a) => (t0 + (t1 - t0) * (i / (n - 1))) * (a < 0 ? 1 : 0.92 + 0.08 * Math.sin(a + sIdx * 2)),
      }),
    });
  }
  return mergeGeos(parts);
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
export function softCapsule(len: number, rTop: number, rBot: number, radial = 32) {
  // denser default radial + mid swell sample for doll-smooth limbs (API unchanged)
  return limb(len, [[0, rTop], [0.35, (rTop * 0.65 + rBot * 0.35)], [0.55, (rTop + rBot) * 0.52], [1, rBot]], { radial });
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

/** Satin-friendly roughness band — soft sheen, not mirror plastic / Minecraft flat */
export const SATIN = {
  vinylRough: 0.52,
  vinylSheen: 0.04,
  vinylClearRough: 0.62,
  // Horse Tales matte-satin — kill plastic specular on coat/mane
  coatRough: 0.95,
  coatClear: 0,
  coatClearRough: 1,
  hairRough: 0.92,
  hairClear: 0,
  hairClearRough: 1,
} as const;

/** Soft doll vinyl — fashion satin (ranch neutrals; clearcoat restrained so it is not plastic glare) */
export function vinyl(
  color: number,
  opts: { rough?: number; sheen?: number; vertexColors?: boolean; map?: THREE.Texture } = {},
) {
  return new THREE.MeshPhysicalMaterial({
    color,
    roughness: opts.rough ?? SATIN.vinylRough,
    metalness: 0,
    clearcoat: opts.sheen ?? SATIN.vinylSheen,
    clearcoatRoughness: SATIN.vinylClearRough,
    envMapIntensity: 0.35,
    vertexColors: opts.vertexColors ?? false,
    map: opts.map ?? null,
  });
}

/** Fine grain roughness map so coats catch soft specular without plastic glare */
function coatRoughnessMap() {
  return canvasTex(
    256,
    256,
    (g) => {
      const img = g.createImageData(256, 256);
      for (let i = 0; i < img.data.length; i += 4) {
        const x = (i / 4) % 256;
        const y = ((i / 4) / 256) | 0;
        const n =
          158 +
          ((Math.sin(x * 0.21 + y * 0.07) * 14 +
            Math.cos(x * 0.09 - y * 0.17) * 10 +
            Math.sin((x + y) * 0.33) * 6) |
            0);
        const v = Math.max(120, Math.min(210, n));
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

/** Horse coat: soft satin + fine grain (reads as brushed coat, not glossy toy plastic) */
export function coatMaterial(color: number, map?: THREE.Texture) {
  if (!_coatRough) {
    _coatRough = coatRoughnessMap();
    _coatRough.repeat.set(5, 5);
  }
  return new THREE.MeshPhysicalMaterial({
    color,
    roughness: SATIN.coatRough,
    metalness: 0,
    clearcoat: SATIN.coatClear,
    clearcoatRoughness: SATIN.coatClearRough,
    roughnessMap: _coatRough,
    // Near-zero env — matte ranch satin, not plastic toy glare
    envMapIntensity: 0.06,
    vertexColors: true,
    map: map ?? null,
  });
}

/** Soft hair volume — DoubleSide so ribbon locks don't read as jagged one-sided planes */
export function hairMaterial(color: number) {
  return new THREE.MeshPhysicalMaterial({
    color,
    roughness: SATIN.hairRough,
    metalness: 0,
    clearcoat: SATIN.hairClear,
    clearcoatRoughness: SATIN.hairClearRough,
    envMapIntensity: 0.04,
    side: THREE.DoubleSide,
    polygonOffset: true,
    polygonOffsetFactor: 2,
    polygonOffsetUnits: 2,
    depthWrite: true,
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
