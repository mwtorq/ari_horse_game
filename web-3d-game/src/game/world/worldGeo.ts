import * as THREE from "three";

/** Soft box with heavy chamfered edges — cannot read as a Minecraft AABB slab */
export function beveledBoxGeo(w: number, h: number, d: number, bevel = 0.08, segs = 3): THREE.BufferGeometry {
  const hw = w / 2;
  const hh = h / 2;
  const hd = d / 2;
  // Push bevel hard so edges catch light as soft rounds, not knife corners
  const b = Math.min(bevel, hw * 0.42, hh * 0.42, hd * 0.42);
  const shape = new THREE.Shape();
  shape.moveTo(-hw + b, -hh);
  shape.lineTo(hw - b, -hh);
  shape.quadraticCurveTo(hw, -hh, hw, -hh + b);
  shape.lineTo(hw, hh - b);
  shape.quadraticCurveTo(hw, hh, hw - b, hh);
  shape.lineTo(-hw + b, hh);
  shape.quadraticCurveTo(-hw, hh, -hw, hh - b);
  shape.lineTo(-hw, -hh + b);
  shape.quadraticCurveTo(-hw, -hh, -hw + b, -hh);
  const geo = new THREE.ExtrudeGeometry(shape, {
    depth: d,
    bevelEnabled: true,
    bevelThickness: b * 0.7,
    bevelSize: b * 0.55,
    bevelSegments: Math.max(2, segs),
    curveSegments: 5,
  });
  geo.translate(0, 0, -hd);
  return geo;
}

/** Fence / porch post: clearly round tapered cylinder with root flare */
export function taperedPostGeo(height: number, rTop = 0.055, rBot = 0.085, radial = 14): THREE.BufferGeometry {
  const g = new THREE.CylinderGeometry(rTop, rBot, height, radial, 4);
  const p = g.attributes.position!;
  for (let i = 0; i < p.count; i++) {
    const y = p.getY(i);
    const t = (y + height / 2) / height; // 0 at base
    const flare = 1 + Math.pow(Math.max(0, 1 - t * 4.2), 2) * 0.55;
    p.setX(i, p.getX(i) * flare);
    p.setZ(i, p.getZ(i) * flare);
  }
  g.computeVertexNormals();
  return g;
}

/** Soft round rail with obvious end taper, length along local X */
export function softRailGeo(len: number, r = 0.048, radial = 10): THREE.BufferGeometry {
  // Tip is clearly thinner than mid — reads as turned wood, not a box plank
  const g = new THREE.CylinderGeometry(r * 0.62, r, len, radial, 3);
  g.rotateZ(Math.PI / 2);
  const p = g.attributes.position!;
  for (let i = 0; i < p.count; i++) {
    const x = p.getX(i);
    const t = Math.abs(x) / (len / 2); // 0 at center, 1 at ends
    const squash = 1 - t * t * 0.18;
    p.setY(i, p.getY(i) * squash);
    p.setZ(i, p.getZ(i) * squash);
  }
  g.computeVertexNormals();
  return g;
}

/** Thin vertical board battens for wall rhythm — rounded half-rounds, not flat boxes */
export function addBoardRhythm(
  parent: THREE.Object3D,
  mat: THREE.Material,
  opts: {
    cx: number;
    cz: number;
    length: number;
    height: number;
    /** wall runs along local X when 0, along local Z when π/2 */
    rot: number;
    boardW?: number;
    thick?: number;
    y0?: number;
    /** push battens outward along wall normal */
    out?: number;
  },
) {
  const boardW = opts.boardW ?? 0.38;
  const thick = opts.thick ?? 0.055;
  const y0 = opts.y0 ?? 0;
  const out = opts.out ?? 0.2;
  const dirX = Math.cos(opts.rot);
  const dirZ = -Math.sin(opts.rot);
  const nX = Math.sin(opts.rot);
  const nZ = Math.cos(opts.rot);
  const n = Math.max(3, Math.floor(opts.length / boardW));
  // Half-round batten: cylinder reads as rounded board face from any angle
  const boardGeo = new THREE.CylinderGeometry(thick * 0.55, thick * 0.62, opts.height * 0.97, 10, 1, false, 0, Math.PI);
  for (let i = 0; i < n; i++) {
    const t = -opts.length / 2 + boardW * 0.5 + i * boardW;
    // Every board — dense rhythm so walls never read as a flat slab
    const lx = opts.cx + dirX * t + nX * out;
    const lz = opts.cz + dirZ * t + nZ * out;
    const m = new THREE.Mesh(boardGeo, mat);
    m.position.set(lx, y0 + opts.height * 0.5, lz);
    m.rotation.y = opts.rot + Math.PI / 2;
    m.castShadow = true;
    parent.add(m);
  }
}
