import * as THREE from "three";
import { Textures, cloneTex } from "../materials.ts";
import { addBoardRhythm, beveledBoxGeo, localToWorld, taperedPostGeo, wallWithOpenings, type WorldBuilder } from "./builders.ts";
import { L } from "./layout.ts";

export const HOUSE = {
  w: 11, // along local X
  d: 9, // along local Z
  floorY: 0.45,
  wallH: 3.0,
  thick: 0.22,
};

export type HouseInfo = {
  spawn: { x: number; y: number; z: number; yaw: number };
  doorWorld: { x: number; z: number };
  insideTest: (x: number, z: number) => boolean;
};

export function buildHouse(wb: WorldBuilder): HouseInfo {
  const frame = { x: L.house.x, z: L.house.z, rotY: L.house.yaw, baseY: 0 };
  const g = new THREE.Group();
  g.position.set(frame.x, 0, frame.z);
  g.rotation.y = frame.rotY;
  wb.group.add(g);
  const W = HOUSE.w;
  const D = HOUSE.d;
  const F = HOUSE.floorY;
  const H = HOUSE.wallH;
  const T = HOUSE.thick;

  const siding = new THREE.MeshStandardMaterial({
    // Warm ranch cream — not blush pink
    color: 0xf2ebe0,
    roughness: 0.72,
    map: cloneTex(Textures.siding, 3, 1.5),
    envMapIntensity: 0.35,
  });
  const sidingInside = new THREE.MeshStandardMaterial({ color: 0xfaf6ee, roughness: 0.88, envMapIntensity: 0.25 });
  const trim = wb.mat(0xfffaf4, 0.48);
  const shutter = wb.mat(0x6a4a32, 0.55); // weathered barn-wood shutters (obvious vs teal/sage)
  const stone = new THREE.MeshStandardMaterial({
    color: 0xb4aea4,
    roughness: 0.92,
    map: cloneTex(Textures.stone, 4, 0.6),
    envMapIntensity: 0.3,
  });
  const floorMat = new THREE.MeshStandardMaterial({
    color: 0xffffff,
    roughness: 0.6,
    map: cloneTex(Textures.planks, 3, 3),
    envMapIntensity: 0.4,
  });
  const roofMat = new THREE.MeshStandardMaterial({
    // Terracotta ranch roof — reads immediately vs prior sage/slate
    color: 0xb05a3a,
    roughness: 0.8,
    map: cloneTex(Textures.shingles, 4, 3),
    side: THREE.DoubleSide,
    envMapIntensity: 0.28,
  });
  const wood = wb.mat(0x9a6e48, 0.75);
  const darkWood = wb.mat(0x6a4a32, 0.75);
  const glass = new THREE.MeshPhysicalMaterial({
    color: 0xcfe8f5,
    roughness: 0.05,
    metalness: 0,
    transparent: true,
    opacity: 0.28,
    clearcoat: 1,
    side: THREE.DoubleSide,
    depthWrite: false,
  });

  // ---------- foundation & floor ----------
  const fnd = new THREE.Mesh(beveledBoxGeo(W + 0.3, F, D + 0.3, 0.06), stone);
  fnd.position.set(0, F / 2, 0);
  fnd.receiveShadow = true;
  fnd.castShadow = true;
  g.add(fnd);
  pushLocal(wb, frame, 0, F / 2, 0, (W + 0.3) / 2, F / 2, (D + 0.3) / 2);
  const floor = new THREE.Mesh(new THREE.BoxGeometry(W - T, 0.04, D - T), floorMat);
  floor.position.set(0, F + 0.02, 0);
  floor.receiveShadow = true;
  g.add(floor);

  // ---------- walls (outer siding shell + inner paint) ----------
  const doorW = 1.3;
  const doorH = 2.25;
  const win = (at: number) => ({ at, width: 1.2, bottom: 0.95, top: 2.25 });
  const wallDefs = [
    // +X front (door)
    { cx: W / 2, cz: 0, length: D, rot: Math.PI / 2, openings: [{ at: 0, width: doorW, bottom: 0, top: doorH }, win(-2.8), win(2.8)] },
    // -X back (chimney side)
    { cx: -W / 2, cz: 0, length: D, rot: Math.PI / 2, openings: [win(-2.8)] },
    // -Z north
    { cx: 0, cz: -D / 2, length: W, rot: 0, openings: [win(-3.4), win(1.6)] },
    // +Z south
    { cx: 0, cz: D / 2, length: W, rot: 0, openings: [win(-3.2), win(1.0)] },
  ];
  const wallFrame = { ...frame, baseY: F };
  const wallGroup = new THREE.Group();
  wallGroup.position.y = F;
  g.add(wallGroup);
  for (const wd of wallDefs) {
    // openings are measured along the wall's local axis; rot=π/2 maps local +X to world -Z
    const openings = wd.openings.map((o) => ({ ...o, at: wd.rot !== 0 ? -o.at : o.at }));
    wallWithOpenings(wb, wallGroup, wallFrame, siding, {
      cx: wd.cx,
      cz: wd.cz,
      length: wd.length + (wd.rot === 0 ? T : -T),
      height: H,
      thick: T,
      rot: wd.rot,
      openings,
    });
    // inner paint skin (visual only)
    const inset = 0.12;
    const icx = wd.cx === 0 ? 0 : wd.cx - Math.sign(wd.cx) * inset;
    const icz = wd.cz === 0 ? 0 : wd.cz - Math.sign(wd.cz) * inset;
    const skin = new THREE.Group();
    const tmp = { ...wb, collider: () => {} } as unknown as WorldBuilder;
    wallWithOpenings(tmp, skin, wallFrame, sidingInside, {
      cx: icx,
      cz: icz,
      length: wd.length - T * 2,
      height: H,
      thick: 0.02,
      rot: wd.rot,
      openings,
    });
    skin.traverse((o) => {
      if ((o as THREE.Mesh).isMesh) (o as THREE.Mesh).castShadow = false;
    });
    wallGroup.add(skin);

    // window frames, glass, shutters, flower boxes
    for (const o of openings) {
      if (o.bottom === 0) continue;
      const along = new THREE.Vector3(Math.cos(wd.rot), 0, -Math.sin(wd.rot));
      const normal = new THREE.Vector3(Math.sign(wd.cx) || 0, 0, Math.sign(wd.cz) || 0);
      const center = new THREE.Vector3(wd.cx, (o.bottom + o.top) / 2, wd.cz).addScaledVector(along, o.at);
      const pane = new THREE.Mesh(new THREE.PlaneGeometry(o.width, o.top - o.bottom), glass);
      pane.position.copy(center);
      pane.rotation.y = wd.rot;
      wallGroup.add(pane);
      const fw = 0.08;
      const parts: [number, number, number, number][] = [
        [0, (o.top - o.bottom) / 2 + fw / 2, o.width + fw * 2, fw],
        [0, -(o.top - o.bottom) / 2 - fw / 2, o.width + fw * 2.6, fw * 1.6],
        [-o.width / 2 - fw / 2, 0, fw, o.top - o.bottom],
        [o.width / 2 + fw / 2, 0, fw, o.top - o.bottom],
        [0, 0, o.width, 0.05],
        [0, 0, 0.05, o.top - o.bottom],
      ];
      for (const [ax, ay, w, h] of parts) {
        const m = new THREE.Mesh(new THREE.BoxGeometry(w, h, T + 0.08), trim);
        m.position.copy(center).addScaledVector(along, ax);
        m.position.y += ay;
        m.rotation.y = wd.rot;
        m.castShadow = true;
        wallGroup.add(m);
      }
      for (const side of [-1, 1]) {
        const sh = new THREE.Mesh(new THREE.BoxGeometry(0.55, o.top - o.bottom + 0.1, 0.05), shutter);
        sh.position.copy(center).addScaledVector(along, side * (o.width / 2 + 0.36)).addScaledVector(normal, T / 2 + 0.04);
        sh.rotation.y = wd.rot;
        sh.castShadow = true;
        wallGroup.add(sh);
        for (let k = 0; k < 4; k++) {
          const slat = new THREE.Mesh(new THREE.BoxGeometry(0.48, 0.03, 0.02), wb.mat(0x6a5a42, 0.6));
          slat.position.copy(sh.position).addScaledVector(normal, 0.03);
          slat.position.y += -0.45 + k * 0.3;
          slat.rotation.y = wd.rot;
          wallGroup.add(slat);
        }
      }
      const boxM = new THREE.Mesh(new THREE.BoxGeometry(o.width + 0.1, 0.22, 0.3), wood);
      boxM.position.copy(center).addScaledVector(normal, T / 2 + 0.17);
      boxM.position.y = o.bottom - 0.2;
      boxM.rotation.y = wd.rot;
      boxM.castShadow = true;
      wallGroup.add(boxM);
      // Ranch meadow blooms — cream / gold / rust (no pink / purple)
      const flowerCols = [0xffd84a, 0xffffff, 0xe8dcc4, 0xc45a34, 0xf2b030];
      for (let k = 0; k < 10; k++) {
        const fl = new THREE.Mesh(new THREE.SphereGeometry(0.08, 10, 8), wb.mat(flowerCols[k % flowerCols.length]!, 0.6));
        fl.position.copy(boxM.position).addScaledVector(along, -o.width / 2 + 0.1 + k * (o.width / 9.5));
        fl.position.y += 0.17 + (k % 2) * 0.05;
        wallGroup.add(fl);
        const leaf = new THREE.Mesh(new THREE.SphereGeometry(0.1, 8, 6), wb.mat(0x6a9a4e, 0.8));
        leaf.position.copy(fl.position);
        leaf.position.y -= 0.07;
        leaf.scale.set(1.3, 0.6, 1.3);
        wallGroup.add(leaf);
      }
    }
  }
  // Fat rounded corner posts + dense board rhythm on cream siding
  for (const sx of [-1, 1])
    for (const sz of [-1, 1]) {
      const cb = new THREE.Mesh(taperedPostGeo(H, 0.1, 0.14, 14), trim);
      cb.position.set((sx * W) / 2, F + H / 2, (sz * D) / 2);
      cb.castShadow = true;
      g.add(cb);
      const cap = new THREE.Mesh(new THREE.SphereGeometry(0.12, 10, 8), trim);
      cap.position.set((sx * W) / 2, F + H - 0.02, (sz * D) / 2);
      cap.scale.set(1, 0.45, 1);
      g.add(cap);
    }
  const batten = wb.mat(0xddd4c4, 0.68);
  for (const wd of wallDefs) {
    if (wd.openings.some((o) => o.bottom === 0 && o.width > 1)) continue;
    const out = wd.cx !== 0 ? Math.sign(wd.cx) * (T / 2 + 0.06) : Math.sign(wd.cz) * (T / 2 + 0.06);
    addBoardRhythm(wallGroup, batten, {
      cx: wd.cx,
      cz: wd.cz,
      length: wd.length - 0.6,
      height: H - 0.2,
      rot: wd.rot,
      out,
      y0: 0.05,
      boardW: 0.32,
      thick: 0.06,
    });
  }
  for (const s of [-1, 1]) {
    addBoardRhythm(wallGroup, batten, {
      cx: W / 2,
      cz: s * (doorW / 2 + (D - doorW) / 4),
      length: (D - doorW) / 2 - 0.3,
      height: H - 0.2,
      rot: Math.PI / 2,
      out: T / 2 + 0.06,
      y0: 0.05,
      boardW: 0.32,
      thick: 0.06,
    });
  }
  // Door frame + open door leaf (swung inward against the wall)
  {
    const fx = W / 2;
    for (const z of [-doorW / 2 - 0.06, doorW / 2 + 0.06]) {
      const j = new THREE.Mesh(new THREE.BoxGeometry(T + 0.1, doorH, 0.12), trim);
      j.position.set(fx, F + doorH / 2, z);
      g.add(j);
    }
    const head = new THREE.Mesh(new THREE.BoxGeometry(T + 0.1, 0.14, doorW + 0.36), trim);
    head.position.set(fx, F + doorH + 0.07, 0);
    g.add(head);
    const leafPivot = new THREE.Group();
    leafPivot.position.set(fx - T / 2, F, -doorW / 2);
    leafPivot.rotation.y = -Math.PI * 0.52;
    const leaf = new THREE.Mesh(beveledBoxGeo(0.06, doorH - 0.04, doorW - 0.04, 0.02), wb.mat(0x6a8a5a, 0.55));
    leaf.position.set(0, (doorH - 0.04) / 2, (doorW - 0.04) / 2);
    leaf.castShadow = true;
    leafPivot.add(leaf);
    const knob = new THREE.Mesh(new THREE.SphereGeometry(0.05, 10, 8), wb.mat(0xd8b860, 0.3, { metalness: 0.8 }));
    knob.position.set(0.06, 1.0, doorW - 0.18);
    leafPivot.add(knob);
    g.add(leafPivot);
    const wreath = new THREE.Mesh(new THREE.TorusGeometry(0.22, 0.07, 8, 18), wb.mat(0x4a8a48, 0.8));
    wreath.position.set(fx + T / 2 + 0.05, F + doorH + 0.45, 0);
    wreath.rotation.y = Math.PI / 2;
    g.add(wreath);
  }

  // ---------- ceiling + gable roof ----------
  const ceiling = new THREE.Mesh(new THREE.BoxGeometry(W - T, 0.08, D - T), wb.mat(0xfffaf0, 0.95));
  ceiling.position.set(0, F + H + 0.04, 0);
  g.add(ceiling);
  pushLocal(wb, frame, 0, F + H + 0.05, 0, W / 2, 0.06, D / 2);
  for (let i = -2; i <= 2; i++) {
    const beam = new THREE.Mesh(new THREE.BoxGeometry(0.16, 0.18, D - T), darkWood);
    beam.position.set(i * 2.1, F + H - 0.09, 0);
    g.add(beam);
  }
  const pitch = 0.62;
  const over = 0.72;
  const halfSpan = D / 2 + over;
  const rise = Math.tan(pitch) * (D / 2);
  const slopeLen = halfSpan / Math.cos(pitch);
  const roofTop = F + H + rise;
  for (const side of [-1, 1]) {
    const plane = new THREE.Mesh(beveledBoxGeo(W + over * 2, 0.26, slopeLen, 0.08), roofMat);
    plane.position.set(0, roofTop - Math.sin(pitch) * slopeLen * 0.5 + 0.1, (side * Math.cos(pitch) * slopeLen) / 2);
    plane.rotation.x = side * pitch;
    plane.castShadow = true;
    plane.receiveShadow = true;
    g.add(plane);
    const fascia = new THREE.Mesh(beveledBoxGeo(W + over * 2 + 0.08, 0.28, 0.12, 0.045), trim);
    fascia.position.set(0, roofTop - rise - Math.tan(pitch) * over + 0.02, side * halfSpan);
    g.add(fascia);
    const soffit = new THREE.Mesh(beveledBoxGeo(W + over * 1.6, 0.06, 0.38, 0.02), trim);
    soffit.position.set(0, roofTop - rise - Math.tan(pitch) * (over * 0.45) - 0.06, side * (D / 2 + over * 0.45));
    soffit.rotation.x = side * pitch * 0.35;
    g.add(soffit);
  }
  const ridge = new THREE.Mesh(beveledBoxGeo(W + over * 2 + 0.1, 0.18, 0.34, 0.06), wb.mat(0x8a5a42, 0.75));
  ridge.position.set(0, roofTop + 0.16, 0);
  g.add(ridge);
  // Gable triangles
  const gableShape = new THREE.Shape();
  gableShape.moveTo(-D / 2, 0);
  gableShape.lineTo(D / 2, 0);
  gableShape.lineTo(0, rise);
  gableShape.closePath();
  const gableGeo = new THREE.ExtrudeGeometry(gableShape, { depth: T, bevelEnabled: false });
  for (const sx of [-1, 1]) {
    const gm = new THREE.Mesh(gableGeo, siding);
    gm.rotation.y = Math.PI / 2;
    gm.position.set(sx * (W / 2) - T / 2, F + H, 0);
    gm.castShadow = true;
    g.add(gm);
    const vent = new THREE.Mesh(new THREE.CircleGeometry(0.35, 20), trim);
    vent.position.set(sx * (W / 2 + T / 2 + 0.01), F + H + rise * 0.45, 0);
    vent.rotation.y = (sx * Math.PI) / 2;
    g.add(vent);
  }

  // ---------- chimney (stone, outside -X wall) ----------
  const chimZ = 1.2;
  const chimH = roofTop + 1.4;
  const chim = new THREE.Mesh(beveledBoxGeo(1.1, chimH, 1.5, 0.06, 2), new THREE.MeshStandardMaterial({ color: 0xc4b8ac, roughness: 0.95, map: cloneTex(Textures.stone, 1, 4) }));
  chim.position.set(-W / 2 - 0.55, chimH / 2, chimZ);
  chim.castShadow = true;
  g.add(chim);
  pushLocal(wb, frame, -W / 2 - 0.55, chimH / 2, chimZ, 0.55, chimH / 2, 0.75);
  const cap = new THREE.Mesh(beveledBoxGeo(1.3, 0.14, 1.7, 0.03, 2), stone);
  cap.position.set(-W / 2 - 0.55, chimH + 0.07, chimZ);
  g.add(cap);
  const smoke: THREE.Mesh[] = [];
  const smokeMat = new THREE.MeshStandardMaterial({ color: 0xf0f0f0, transparent: true, opacity: 0.35, depthWrite: false });
  for (let i = 0; i < 6; i++) {
    const s = new THREE.Mesh(new THREE.SphereGeometry(0.3, 8, 6), smokeMat);
    g.add(s);
    smoke.push(s);
  }

  // ---------- porch (+X) ----------
  const porchD = 2.8;
  const porchX0 = W / 2;
  const deck = new THREE.Mesh(beveledBoxGeo(porchD, 0.12, D - 0.6, 0.03, 2), new THREE.MeshStandardMaterial({ color: 0xffffff, roughness: 0.7, map: cloneTex(Textures.planks, 1.5, 4) }));
  deck.position.set(porchX0 + porchD / 2, F - 0.06, 0);
  deck.receiveShadow = true;
  deck.castShadow = true;
  g.add(deck);
  const deckBase = new THREE.Mesh(beveledBoxGeo(porchD, F - 0.12, D - 0.6, 0.04, 2), stone);
  deckBase.position.set(porchX0 + porchD / 2, (F - 0.12) / 2, 0);
  g.add(deckBase);
  pushLocal(wb, frame, porchX0 + porchD / 2, F / 2, 0, porchD / 2, F / 2, (D - 0.6) / 2);
  // Steps are visual only; one invisible ramp underneath carries the character up at any frame rate
  {
    const x0 = porchX0 + porchD;
    const x1 = x0 + 0.02 + 2 * 0.36;
    const ang = Math.atan2(F, x1 - x0);
    const len = Math.hypot(F, x1 - x0) + 0.16;
    const th = 0.05;
    const mid = localToWorld((x0 + x1) / 2 - Math.sin(ang) * th, 0, frame);
    wb.colliders.push({ x: mid.x, y: F / 2 - Math.cos(ang) * th, z: mid.z, hx: len / 2, hy: th, hz: 1.0, rotY: frame.rotY, tilt: -ang });
  }
  for (let i = 0; i < 2; i++) {
    const stepTop = F - 0.15 * (i + 1);
    const sx = porchX0 + porchD + 0.2 + i * 0.36;
    const st = new THREE.Mesh(beveledBoxGeo(0.36, stepTop, 2.0, 0.03, 2), wood);
    st.position.set(sx, stepTop / 2, 0);
    st.castShadow = true;
    st.receiveShadow = true;
    if (stepTop > 0.02) g.add(st);
  }
  // Fat tapered porch posts + round tapered rails
  const postX = porchX0 + porchD - 0.15;
  for (const pz of [-(D / 2 - 0.45), -1.15, 1.15, D / 2 - 0.45]) {
    const p = new THREE.Mesh(taperedPostGeo(H, 0.07, 0.1, 14), trim);
    p.position.set(postX, F + H / 2, pz);
    p.castShadow = true;
    g.add(p);
    const cap = new THREE.Mesh(new THREE.SphereGeometry(0.095, 12, 8), trim);
    cap.position.set(postX, F + H - 0.02, pz);
    cap.scale.set(1, 0.48, 1);
    g.add(cap);
    pushLocal(wb, frame, postX, F + H / 2, pz, 0.1, H / 2, 0.1);
  }
  const railRuns: [number, number, number, number][] = [
    [postX, -(D / 2 - 0.45), postX, -1.15],
    [postX, 1.15, postX, D / 2 - 0.45],
    [porchX0 + 0.1, -(D / 2 - 0.45), postX, -(D / 2 - 0.45)],
    [porchX0 + 0.1, D / 2 - 0.45, postX, D / 2 - 0.45],
  ];
  for (const [x1, z1, x2, z2] of railRuns) {
    const len = Math.hypot(x2 - x1, z2 - z1);
    const along = Math.abs(x2 - x1) > Math.abs(z2 - z1);
    const ang = Math.atan2(z2 - z1, x2 - x1);
    for (const ry of [0.92, 0.12]) {
      const r = new THREE.Mesh(new THREE.CylinderGeometry(0.028, 0.042, len, 10), trim);
      r.rotation.z = Math.PI / 2;
      r.rotation.y = -ang;
      r.position.set((x1 + x2) / 2, F + ry, (z1 + z2) / 2);
      g.add(r);
    }
    const nb = Math.floor(len / 0.18);
    for (let k = 1; k < nb; k++) {
      const tt = k / nb;
      const b = new THREE.Mesh(taperedPostGeo(0.8, 0.014, 0.018, 6), trim);
      b.position.set(x1 + (x2 - x1) * tt, F + 0.52, z1 + (z2 - z1) * tt);
      g.add(b);
    }
    pushLocal(wb, frame, (x1 + x2) / 2, F + 0.5, (z1 + z2) / 2, along ? len / 2 : 0.06, 0.5, along ? 0.06 : len / 2);
  }
  // Porch roof (shed) — soft beveled plate
  {
    const pr = new THREE.Mesh(beveledBoxGeo(porchD + 0.7, 0.14, D + 0.3, 0.04), roofMat);
    pr.position.set(porchX0 + (porchD + 0.7) / 2, F + H + 0.05 - 0.16, 0);
    pr.rotation.z = -0.13;
    pr.castShadow = true;
    g.add(pr);
  }
  // Rocking chair + planters on porch
  {
    const chair = new THREE.Group();
    const seat = new THREE.Mesh(beveledBoxGeo(0.55, 0.06, 0.55, 0.02, 2), wood);
    seat.position.y = 0.45;
    chair.add(seat);
    const back = new THREE.Mesh(beveledBoxGeo(0.06, 0.7, 0.55, 0.02, 2), wood);
    back.position.set(-0.26, 0.8, 0);
    back.rotation.z = 0.12;
    chair.add(back);
    for (const z of [-0.26, 0.26]) {
      const rocker = new THREE.Mesh(new THREE.TorusGeometry(0.6, 0.025, 4, 16, 1.1), darkWood);
      rocker.rotation.z = Math.PI + 1;
      rocker.position.set(0, 0.62, z);
      rocker.rotation.set(0, 0, -Math.PI / 2 - 0.55);
      chair.add(rocker);
      for (const x of [-0.24, 0.24]) {
        const leg = new THREE.Mesh(taperedPostGeo(0.42, 0.015, 0.025, 6), wood);
        leg.position.set(x, 0.22, z);
        chair.add(leg);
      }
    }
    chair.position.set(porchX0 + 1.1, F, -2.8);
    chair.rotation.y = -0.4;
    chair.traverse((o) => ((o as THREE.Mesh).castShadow = true));
    g.add(chair);
    pushLocal(wb, frame, porchX0 + 1.1, F + 0.5, -2.8, 0.35, 0.5, 0.35);
    for (const pz of [-1.5, 1.5]) {
      const pot = new THREE.Mesh(new THREE.CylinderGeometry(0.25, 0.18, 0.4, 14), wb.mat(0xc87a5a, 0.8));
      pot.position.set(postX - 0.35, F + 0.2, pz);
      g.add(pot);
      const bush = new THREE.Mesh(new THREE.IcosahedronGeometry(0.32, 1), wb.mat(0x5aa84e, 0.85));
      bush.position.set(postX - 0.35, F + 0.58, pz);
      g.add(bush);
      for (let k = 0; k < 8; k++) {
        const f = new THREE.Mesh(new THREE.SphereGeometry(0.06, 8, 6), wb.mat(k % 2 ? 0xffd84a : 0xc45a34, 0.6));
        const a = (k / 8) * Math.PI * 2;
        f.position.set(postX - 0.35 + Math.cos(a) * 0.26, F + 0.66 + (k % 2) * 0.08, pz + Math.sin(a) * 0.26);
        g.add(f);
      }
    }
  }

  // ---------- interior furniture ----------
  const quilt = new THREE.MeshStandardMaterial({ color: 0xffffff, roughness: 0.9, map: cloneTex(Textures.quilt, 2, 2) });
  // Bed: head against north wall
  {
    const bx = -3.4;
    const bz = -D / 2 + 1.25;
    const bed = new THREE.Group();
    const frameM = new THREE.Mesh(beveledBoxGeo(1.7, 0.32, 2.2, 0.04, 2), wood);
    frameM.position.y = 0.28;
    bed.add(frameM);
    const mattress = new THREE.Mesh(beveledBoxGeo(1.6, 0.22, 2.05, 0.03, 2), wb.mat(0xfffaf4, 0.9));
    mattress.position.y = 0.55;
    bed.add(mattress);
    const blanket = new THREE.Mesh(beveledBoxGeo(1.66, 0.08, 1.45, 0.02, 2), quilt);
    blanket.position.set(0, 0.68, 0.32);
    bed.add(blanket);
    for (const px of [-0.4, 0.4]) {
      const pillow = new THREE.Mesh(new THREE.SphereGeometry(0.3, 14, 10), wb.mat(0xf5efe4, 0.85));
      pillow.scale.set(1.15, 0.38, 0.7);
      pillow.position.set(px, 0.74, -0.75);
      bed.add(pillow);
    }
    const headboard = new THREE.Mesh(beveledBoxGeo(1.8, 1.2, 0.1, 0.03, 2), darkWood);
    headboard.position.set(0, 0.7, -1.1);
    bed.add(headboard);
    const footboard = new THREE.Mesh(beveledBoxGeo(1.8, 0.7, 0.08, 0.02, 2), darkWood);
    footboard.position.set(0, 0.45, 1.1);
    bed.add(footboard);
    bed.position.set(bx, F, bz);
    bed.traverse((o) => {
      if ((o as THREE.Mesh).isMesh) {
        (o as THREE.Mesh).castShadow = true;
        (o as THREE.Mesh).receiveShadow = true;
      }
    });
    g.add(bed);
    pushLocal(wb, frame, bx, F + 0.4, bz, 0.9, 0.4, 1.12);
    const wp = localToWorld(bx + 1.2, bz + 0.6, frame);
    wb.interact({ id: "bed", kind: "bed", x: wp.x, z: wp.z, y: F + 0.6, r: 1.9, label: "Sleep until morning" });
    // nightstand + lamp
    const ns = new THREE.Mesh(beveledBoxGeo(0.5, 0.55, 0.45, 0.03, 2), wood);
    ns.position.set(bx + 1.25, F + 0.275, bz - 0.8);
    ns.castShadow = true;
    g.add(ns);
    pushLocal(wb, frame, bx + 1.25, F + 0.3, bz - 0.8, 0.25, 0.3, 0.23);
    const lampBase = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.1, 0.3, 12), wb.mat(0xe0c080, 0.4, { metalness: 0.5 }));
    lampBase.position.set(bx + 1.25, F + 0.7, bz - 0.8);
    g.add(lampBase);
    const shade = new THREE.Mesh(new THREE.CylinderGeometry(0.12, 0.2, 0.22, 16, 1, true), new THREE.MeshStandardMaterial({ color: 0xfff0d8, emissive: 0xffc890, emissiveIntensity: 0.6, side: THREE.DoubleSide }));
    shade.position.set(bx + 1.25, F + 0.94, bz - 0.8);
    g.add(shade);
  }
  // Wardrobe against west wall (south part)
  {
    const wx = -W / 2 + 0.45;
    const wz = 2.8;
    const wd = new THREE.Group();
    const body = new THREE.Mesh(beveledBoxGeo(0.65, 2.2, 1.6, 0.04), wb.mat(0xf2ebe0, 0.6));
    body.position.y = 1.1;
    wd.add(body);
    for (const dz of [-0.4, 0.4]) {
      const door = new THREE.Mesh(beveledBoxGeo(0.04, 1.9, 0.76, 0.015, 2), wb.mat(0xc4a878, 0.5));
      door.position.set(0.34, 1.15, dz);
      wd.add(door);
      const knob = new THREE.Mesh(new THREE.SphereGeometry(0.035, 8, 6), wb.mat(0xd8b860, 0.3, { metalness: 0.8 }));
      knob.position.set(0.38, 1.15, dz > 0 ? 0.06 : -0.06);
      wd.add(knob);
    }
    const crown = new THREE.Mesh(beveledBoxGeo(0.72, 0.1, 1.7, 0.02, 2), trim);
    crown.position.y = 2.25;
    wd.add(crown);
    wd.position.set(wx, F, wz);
    wd.traverse((o) => ((o as THREE.Mesh).castShadow = true));
    g.add(wd);
    pushLocal(wb, frame, wx, F + 1.1, wz, 0.34, 1.1, 0.82);
    const wp = localToWorld(wx + 1.0, wz, frame);
    wb.interact({ id: "wardrobe", kind: "wardrobe", x: wp.x, z: wp.z, y: F + 1.2, r: 1.6, label: "Change clothes" });
    // mirror beside wardrobe
    const mirror = new THREE.Mesh(new THREE.PlaneGeometry(0.7, 1.5), new THREE.MeshStandardMaterial({ color: 0xdfeef5, metalness: 0.9, roughness: 0.05 }));
    mirror.position.set(-W / 2 + T / 2 + 0.13, F + 1.3, 1.4);
    mirror.rotation.y = Math.PI / 2;
    g.add(mirror);
  }
  // Fireplace (west wall, in front of the chimney)
  let fireLight: THREE.PointLight;
  {
    const fx = -W / 2 + 0.35;
    const fz = chimZ - 2.6;
    const brick = new THREE.MeshStandardMaterial({ color: 0xffffff, roughness: 0.9, map: cloneTex(Textures.brick, 1, 1) });
    const surround = new THREE.Mesh(beveledBoxGeo(0.5, 1.5, 1.8, 0.04, 2), brick);
    surround.position.set(fx, F + 0.75, fz);
    g.add(surround);
    const hole = new THREE.Mesh(beveledBoxGeo(0.06, 0.8, 0.9, 0.02, 2), wb.mat(0x1a1210, 1));
    hole.position.set(fx + 0.23, F + 0.45, fz);
    g.add(hole);
    const mantel = new THREE.Mesh(beveledBoxGeo(0.6, 0.1, 2.0, 0.025, 2), darkWood);
    mantel.position.set(fx + 0.05, F + 1.55, fz);
    g.add(mantel);
    pushLocal(wb, frame, fx, F + 0.8, fz, 0.3, 0.8, 0.9);
    const flame = new THREE.Mesh(new THREE.ConeGeometry(0.18, 0.45, 10), new THREE.MeshBasicMaterial({ color: 0xffa040 }));
    flame.position.set(fx + 0.15, F + 0.32, fz);
    g.add(flame);
    const flame2 = new THREE.Mesh(new THREE.ConeGeometry(0.1, 0.3, 8), new THREE.MeshBasicMaterial({ color: 0xffe080 }));
    flame2.position.set(fx + 0.17, F + 0.28, fz + 0.12);
    g.add(flame2);
    fireLight = new THREE.PointLight(0xff9a50, 1.6, 7, 2);
    fireLight.position.set(fx + 0.7, F + 0.6, fz);
    g.add(fireLight);
    const wp = localToWorld(fx + 1.2, fz, frame);
    wb.interact({ id: "fireplace", kind: "fireplace", x: wp.x, z: wp.z, y: F + 0.6, r: 1.4, label: "Warm up by the fire" });
    wb.updaters.push((t) => {
      const f = 1 + Math.sin(t * 13) * 0.12 + Math.sin(t * 7.3) * 0.1;
      fireLight.intensity = 1.6 * f;
      flame.scale.set(1, f, 1);
      flame2.scale.set(1, 2 - f, 1);
    });
  }
  // Kitchen along south wall
  {
    const kz = D / 2 - 0.4;
    const counter = new THREE.Mesh(beveledBoxGeo(3.6, 0.9, 0.62, 0.04, 2), wb.mat(0xf6f0e6, 0.6));
    counter.position.set(1.2, F + 0.45, kz);
    counter.castShadow = true;
    g.add(counter);
    const top = new THREE.Mesh(beveledBoxGeo(3.7, 0.05, 0.68, 0.02, 2), wb.mat(0xd8c8b8, 0.3));
    top.position.set(1.2, F + 0.92, kz);
    g.add(top);
    pushLocal(wb, frame, 1.2, F + 0.47, kz, 1.85, 0.47, 0.34);
    const sink = new THREE.Mesh(beveledBoxGeo(0.6, 0.06, 0.4, 0.02, 2), wb.mat(0xc8d0d8, 0.2, { metalness: 0.7 }));
    sink.position.set(1.0, F + 0.94, kz);
    g.add(sink);
    for (let k = 0; k < 4; k++) {
      const burner = new THREE.Mesh(new THREE.CylinderGeometry(0.1, 0.1, 0.02, 14), wb.mat(0x2a2a2a, 0.5));
      burner.position.set(2.2 + (k % 2) * 0.32, F + 0.95, kz - 0.12 + Math.floor(k / 2) * 0.24);
      g.add(burner);
    }
    const fruit = new THREE.Mesh(new THREE.CylinderGeometry(0.2, 0.14, 0.1, 14), wb.mat(0xe8d0b0, 0.6));
    fruit.position.set(-0.2, F + 0.99, kz);
    g.add(fruit);
    for (let k = 0; k < 4; k++) {
      const ap = new THREE.Mesh(new THREE.SphereGeometry(0.06, 8, 6), wb.mat(k % 2 ? 0xd84040 : 0x9ad040, 0.4));
      ap.position.set(-0.25 + (k % 2) * 0.1, F + 1.07, kz - 0.05 + Math.floor(k / 2) * 0.1);
      g.add(ap);
    }
  }
  // Table + chairs
  {
    const tx = 1.0;
    const tz = -1.6;
    const top = new THREE.Mesh(new THREE.CylinderGeometry(0.7, 0.7, 0.06, 24), wood);
    top.position.set(tx, F + 0.76, tz);
    top.castShadow = true;
    g.add(top);
    const leg = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.12, 0.74, 10), darkWood);
    leg.position.set(tx, F + 0.37, tz);
    g.add(leg);
    pushLocal(wb, frame, tx, F + 0.4, tz, 0.6, 0.4, 0.6);
    const vase = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.08, 0.2, 12), wb.mat(0x8ac8d0, 0.2));
    vase.position.set(tx, F + 0.89, tz);
    g.add(vase);
    for (let k = 0; k < 3; k++) {
      const f = new THREE.Mesh(new THREE.SphereGeometry(0.06, 8, 6), wb.mat(k % 2 ? 0xffd84a : 0xc45a34, 0.5));
      f.position.set(tx + (k - 1) * 0.06, F + 1.05 + (k % 2) * 0.05, tz);
      g.add(f);
    }
    for (const side of [-1, 1]) {
      const chair = new THREE.Group();
      const seat = new THREE.Mesh(beveledBoxGeo(0.45, 0.05, 0.45, 0.015, 2), wood);
      seat.position.y = 0.46;
      chair.add(seat);
      const back = new THREE.Mesh(beveledBoxGeo(0.05, 0.55, 0.45, 0.015, 2), wood);
      back.position.set(-0.21, 0.75, 0);
      chair.add(back);
      for (const lx of [-0.19, 0.19])
        for (const lz of [-0.19, 0.19]) {
          const l = new THREE.Mesh(taperedPostGeo(0.46, 0.015, 0.025, 6), darkWood);
          l.position.set(lx, 0.23, lz);
          chair.add(l);
        }
      chair.position.set(tx + side * 1.0, F, tz);
      chair.rotation.y = side > 0 ? Math.PI : 0;
      chair.traverse((o) => ((o as THREE.Mesh).castShadow = true));
      g.add(chair);
      pushLocal(wb, frame, tx + side * 1.0, F + 0.4, tz, 0.25, 0.4, 0.25);
    }
  }
  // Rug
  {
    const rug = new THREE.Mesh(new THREE.PlaneGeometry(2.6, 1.8), new THREE.MeshStandardMaterial({ color: 0xffffff, roughness: 0.95, map: Textures.rug }));
    rug.rotation.x = -Math.PI / 2;
    rug.position.set(-1.2, F + 0.045, 0.9);
    rug.receiveShadow = true;
    g.add(rug);
    const horsePic = new THREE.Mesh(new THREE.PlaneGeometry(0.9, 0.65), wb.mat(0xf2d6b8, 0.6));
    horsePic.position.set(1.6, F + 1.9, -D / 2 + T / 2 + 0.14);
    g.add(horsePic);
    const picFrame = new THREE.Mesh(beveledBoxGeo(1.0, 0.75, 0.03, 0.01, 2), darkWood);
    picFrame.position.set(1.6, F + 1.9, -D / 2 + T / 2 + 0.12);
    g.add(picFrame);
  }
  // Ceiling lamp
  const ceilingLight = new THREE.PointLight(0xffe2b8, 2.2, 12, 1.6);
  ceilingLight.position.set(0, F + H - 0.35, 0);
  g.add(ceilingLight);
  const bulb = new THREE.Mesh(new THREE.SphereGeometry(0.16, 14, 10), new THREE.MeshStandardMaterial({ color: 0xfff6e0, emissive: 0xffe2b0, emissiveIntensity: 1.2 }));
  bulb.position.copy(ceilingLight.position);
  g.add(bulb);

  // ---------- yard: mailbox, stepping stones, garden fence ----------
  {
    const mx = W / 2 + porchD + 3.2;
    const mz = -3.2;
    const post = new THREE.Mesh(taperedPostGeo(1.1, 0.04, 0.055, 8), wood);
    post.position.set(mx, 0.55, mz);
    g.add(post);
    // Soft beveled mailbox (not a half-cylinder toy)
    const box = new THREE.Mesh(beveledBoxGeo(0.55, 0.32, 0.28, 0.04, 2), wb.mat(0xb05a3a, 0.55));
    box.position.set(mx, 1.15, mz);
    g.add(box);
    const lid = new THREE.Mesh(beveledBoxGeo(0.58, 0.08, 0.32, 0.02, 2), wb.mat(0xa05038, 0.55));
    lid.position.set(mx, 1.34, mz);
    g.add(lid);
    const flag = new THREE.Mesh(beveledBoxGeo(0.06, 0.22, 0.28, 0.015, 2), wb.mat(0xc46848, 0.5));
    flag.position.set(mx + 0.32, 1.28, mz);
    g.add(flag);
    pushLocal(wb, frame, mx, 0.6, mz, 0.18, 0.6, 0.25);
    const wp = localToWorld(mx, mz, frame);
    wb.interact({ id: "mailbox", kind: "mailbox", x: wp.x, z: wp.z, y: 1.2, r: 1.5, label: "Check the mail" });
    // Soft dirt path under stepping stones
    {
      const path = localToWorld(W / 2 + porchD + 3.2, -0.1, frame);
      wb.groundDisc(path.x, path.z, 3.2, new THREE.MeshStandardMaterial({ color: 0xd8b878, roughness: 0.98, map: cloneTex(Textures.dirt, 1.5, 1.5) }), 0.042, 24);
    }
    for (let k = 0; k < 11; k++) {
      const s = new THREE.Mesh(beveledBoxGeo(0.72, 0.06, 0.55, 0.03, 2), stone);
      s.position.set(W / 2 + porchD + 1.0 + k * 0.85, 0.04, (k % 2) * 0.25 - 0.1);
      s.receiveShadow = true;
      g.add(s);
    }
  }

  // Smoke drift
  wb.updaters.push((t) => {
    smoke.forEach((s, i) => {
      const life = (t * 0.25 + i / smoke.length) % 1;
      s.position.set(-W / 2 - 0.55 + life * 1.2, chimH + 0.3 + life * 3.5, chimZ + Math.sin(t + i) * 0.2);
      s.scale.setScalar(0.5 + life * 1.8);
      (s.material as THREE.MeshStandardMaterial).opacity = 0.35;
      s.visible = life < 0.95;
    });
  });

  const insideTest = (x: number, z: number) => {
    const lx = x - frame.x;
    const lz = z - frame.z;
    return Math.abs(lx) < W / 2 && Math.abs(lz) < D / 2;
  };
  wb.surface("wood", 5, (x, z) => {
    const lx = x - frame.x;
    const lz = z - frame.z;
    return lx > -W / 2 && lx < W / 2 + porchD + 1.2 && Math.abs(lz) < D / 2;
  });

  const spawnLocal = localToWorld(-1.9, -D / 2 + 1.6, frame);
  const door = localToWorld(W / 2 + porchD + 1, 0, frame);
  return {
    spawn: { x: spawnLocal.x, y: F + 0.05, z: spawnLocal.z, yaw: -0.25 },
    doorWorld: door,
    insideTest,
  };
}

function pushLocal(
  wb: WorldBuilder,
  frame: { x: number; z: number; rotY: number },
  lx: number,
  y: number,
  lz: number,
  hx: number,
  hy: number,
  hz: number,
) {
  const p = localToWorld(lx, lz, frame);
  wb.collider(p.x, y, p.z, hx, hy, hz, frame.rotY);
}
