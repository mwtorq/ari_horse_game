import * as THREE from "three";

/** Soft box with chamfered edges — reads less Minecraft than BoxGeometry */
export function beveledBoxGeo(w: number, h: number, d: number, bevel = 0.04, segs = 2): THREE.BufferGeometry {
  const hw = w / 2;
  const hh = h / 2;
  const hd = d / 2;
  const b = Math.min(bevel, hw * 0.45, hh * 0.45, hd * 0.45);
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
    bevelThickness: b * 0.55,
    bevelSize: b * 0.45,
    bevelSegments: segs,
    curveSegments: 4,
  });
  geo.translate(0, 0, -hd);
  return geo;
}

/** Fence / porch post: tapered cylinder with slight root flare */
export function taperedPostGeo(height: number, rTop = 0.055, rBot = 0.075, radial = 10): THREE.BufferGeometry {
  const g = new THREE.CylinderGeometry(rTop, rBot, height, radial, 3);
  const p = g.attributes.position!;
  for (let i = 0; i < p.count; i++) {
    const y = p.getY(i);
    const t = (y + height / 2) / height; // 0 at base
    const flare = 1 + Math.pow(Math.max(0, 1 - t * 5), 2) * 0.35;
    p.setX(i, p.getX(i) * flare);
    p.setZ(i, p.getZ(i) * flare);
  }
  g.computeVertexNormals();
  return g;
}

/** Soft round rail (slight end taper), length along local X */
export function softRailGeo(len: number, r = 0.045, radial = 8): THREE.BufferGeometry {
  const g = new THREE.CylinderGeometry(r * 0.92, r, len, radial, 1);
  g.rotateZ(Math.PI / 2);
  return g;
}

/** Thin vertical board battens for wall rhythm (visual only) */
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
  const boardW = opts.boardW ?? 0.22;
  const thick = opts.thick ?? 0.035;
  const y0 = opts.y0 ?? 0;
  const out = opts.out ?? 0.16;
  const dirX = Math.cos(opts.rot);
  const dirZ = -Math.sin(opts.rot);
  const nX = Math.sin(opts.rot);
  const nZ = Math.cos(opts.rot);
  const n = Math.max(2, Math.floor(opts.length / boardW));
  for (let i = 0; i < n; i++) {
    const t = -opts.length / 2 + boardW * 0.5 + i * boardW;
    if (i % 2 === 0) continue;
    const lx = opts.cx + dirX * t + nX * out;
    const lz = opts.cz + dirZ * t + nZ * out;
    const m = new THREE.Mesh(new THREE.BoxGeometry(boardW * 0.42, opts.height * 0.96, thick), mat);
    m.position.set(lx, y0 + opts.height * 0.5, lz);
    m.rotation.y = opts.rot;
    m.castShadow = true;
    parent.add(m);
  }
}
