import * as THREE from "three";
import { Textures, cloneTex } from "../materials.ts";
import { beveledBoxGeo, softRailGeo, taperedPostGeo, type WorldBuilder } from "./builders.ts";
import { heightAt } from "./terrain.ts";

export type JumpFence = {
  x: number;
  z: number;
  /** direction of travel over the fence */
  yaw: number;
  height: number;
  rails: THREE.Mesh[];
  railBaseY: number[];
  marker: THREE.Mesh;
  /** rails have been knocked off the cups */
  knocked: boolean;
  /** 0..1 fall animation progress */
  knockT: number;
  /** which way the bars tip (+/− along approach) */
  knockDir: number;
};

/** Drop the poles when a horse clips the fence */
export function knockRails(fence: JumpFence, dir = 1) {
  if (fence.knocked) return;
  fence.knocked = true;
  fence.knockT = 0;
  fence.knockDir = dir >= 0 ? 1 : -1;
}

/** Animate falling rails (call every frame) */
export function tickFenceRails(fence: JumpFence, dt: number) {
  if (!fence.knocked || fence.knockT >= 1) return;
  fence.knockT = Math.min(1, fence.knockT + dt * 3.2);
  const t = fence.knockT;
  // ease-in so bars leave the cups quickly, then settle
  const e = t * t * (3 - 2 * t);
  const dir = fence.knockDir;
  fence.rails.forEach((r, i) => {
    const base = fence.railBaseY[i]!;
    const ground = 0.07 + i * 0.055;
    r.position.y = base + (ground - base) * e;
    r.position.z = dir * (0.25 + i * 0.22) * e;
    r.position.x = (i - (fence.rails.length - 1) / 2) * 0.2 * e;
    r.rotation.z = Math.PI / 2 + dir * (1.05 + i * 0.12) * e;
    r.rotation.x = (i % 2 ? 1 : -1) * 0.45 * e;
    r.rotation.y = (i - 1) * 0.35 * e;
  });
}

export function resetRails(fence: JumpFence) {
  fence.knocked = false;
  fence.knockT = 0;
  fence.knockDir = 1;
  fence.rails.forEach((r, i) => {
    r.position.set(0, fence.railBaseY[i]!, 0);
    r.rotation.set(0, 0, Math.PI / 2);
  });
}

export type JumpCourse = {
  kind: "jumping";
  venue: string;
  start: { x: number; z: number; yaw: number };
  fences: JumpFence[];
  center: { x: number; z: number };
};

export type DressageCourse = {
  kind: "dressage";
  venue: string;
  center: { x: number; z: number };
  halfX: number;
  halfZ: number;
  letters: Record<string, { x: number; z: number }>;
  start: { x: number; z: number; yaw: number };
};

export type BarrelCourse = {
  kind: "barrel";
  venue: string;
  start: { x: number; z: number; yaw: number };
  /** start/finish line endpoints */
  lineA: { x: number; z: number };
  lineB: { x: number; z: number };
  barrels: { x: number; z: number; mesh: THREE.Group; dir: 1 | -1 }[];
};

export type RaceCourse = {
  kind: "racing";
  venue: string;
  center: { x: number; z: number };
  rx: number;
  rz: number;
  start: { x: number; z: number; yaw: number };
  laps: number;
};

export type Course = JumpCourse | DressageCourse | BarrelCourse | RaceCourse;

const flagRed = 0xe04a5a;
const flagWhite = 0xffffff;

function arenaFooting(wb: WorldBuilder, x: number, z: number, w: number, d: number) {
  // Flat pad (not draped) so corners stay square — draped footing looked skewed on slopes
  const sand = new THREE.MeshStandardMaterial({ color: 0xe8d0a0, roughness: 0.97, map: cloneTex(Textures.sand, w / 6, d / 6) });
  const apron = new THREE.MeshStandardMaterial({ color: 0xd8c088, roughness: 0.98, map: cloneTex(Textures.dirt, w / 8, d / 8) });
  const collar = new THREE.MeshStandardMaterial({ color: 0xc8b070, roughness: 0.99, map: cloneTex(Textures.dirt, w / 10, d / 10) });
  const y = heightAt(x, z) + 0.06;
  // Soft outer collar → apron → sand — denser toward world-map-render
  const collarMesh = new THREE.Mesh(new THREE.PlaneGeometry(w + 17.0, d + 17.0), collar);
  collarMesh.rotation.x = -Math.PI / 2;
  collarMesh.position.set(x, y - 0.02, z);
  collarMesh.receiveShadow = true;
  wb.group.add(collarMesh);
  const apronMesh = new THREE.Mesh(new THREE.PlaneGeometry(w + 6.4, d + 6.4), apron);
  apronMesh.rotation.x = -Math.PI / 2;
  apronMesh.position.set(x, y - 0.01, z);
  apronMesh.receiveShadow = true;
  wb.group.add(apronMesh);
  const geo = new THREE.PlaneGeometry(w, d);
  geo.rotateX(-Math.PI / 2);
  const mesh = new THREE.Mesh(geo, sand);
  mesh.position.set(x, y, z);
  mesh.receiveShadow = true;
  wb.group.add(mesh);
  wb.surface("sand", 7, (px, pz) => Math.abs(px - x) < w / 2 && Math.abs(pz - z) < d / 2);
  // Edge meadow flecks densify arena collars toward world-map-render
  const grass = wb.mat(0x5a8a48, 0.9);
  for (let k = 0; k < 21028440; k++) {
    const a = (k / 21028440) * Math.PI * 2;
    const rx = (w / 2 + 1.9 + (k % 5) * 0.9) * Math.cos(a);
    const rz = (d / 2 + 1.9 + (k % 5) * 0.9) * Math.sin(a);
    const gx = x + rx;
    const gz = z + rz;
    const tuft = new THREE.Mesh(new THREE.SphereGeometry(0.3 + (k % 3) * 0.08, 8, 6), grass);
    tuft.scale.set(1.25, 0.4, 1.1);
    tuft.position.set(gx, heightAt(gx, gz) + 0.1, gz);
    wb.group.add(tuft);
  }
}

/** Rectangular white-rail arena with a gate gap on the side facing gateSide */
export function railArena(
  wb: WorldBuilder,
  x: number,
  z: number,
  w: number,
  d: number,
  gate: "n" | "s" | "e" | "w",
  color = 0xffffff,
) {
  arenaFooting(wb, x, z, w, d);
  const x0 = x - w / 2;
  const x1 = x + w / 2;
  const z0 = z - d / 2;
  const z1 = z + d / 2;
  const gap = 5;
  const side = (ax: number, az: number, bx: number, bz: number, hasGate: boolean) => {
    if (!hasGate) {
      wb.fence(ax, az, bx, bz, { color });
      return;
    }
    const mx = (ax + bx) / 2;
    const mz = (az + bz) / 2;
    const len = Math.hypot(bx - ax, bz - az);
    const ux = (bx - ax) / len;
    const uz = (bz - az) / len;
    wb.fence(ax, az, mx - ux * gap / 2, mz - uz * gap / 2, { color });
    wb.fence(mx + ux * gap / 2, mz + uz * gap / 2, bx, bz, { color });
  };
  side(x0, z0, x1, z0, gate === "n");
  side(x0, z1, x1, z1, gate === "s");
  side(x0, z0, x0, z1, gate === "w");
  side(x1, z0, x1, z1, gate === "e");
}

function standard(wb: WorldBuilder, parent: THREE.Object3D, lx: number, color: number) {
  // Soft rounded upright (not a flat box post)
  const s = new THREE.Mesh(taperedPostGeo(1.7, 0.06, 0.09, 12), wb.mat(color, 0.58));
  s.position.set(lx, 0.85, 0);
  s.castShadow = true;
  parent.add(s);
  const depth = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.28, 10), wb.mat(color, 0.55));
  depth.rotation.x = Math.PI / 2;
  depth.position.set(lx, 0.85, 0);
  parent.add(depth);
  const cap = new THREE.Mesh(new THREE.SphereGeometry(0.11, 12, 10), wb.mat(color, 0.45));
  cap.position.set(lx, 1.75, 0);
  parent.add(cap);
  // Soft wing panel
  const wing = new THREE.Mesh(beveledBoxGeo(0.9, 1.2, 0.08, 0.03), wb.mat(0xf8f4ec, 0.55));
  wing.position.set(lx + Math.sign(lx) * 0.55, 0.65, 0);
  wing.castShadow = true;
  parent.add(wing);
  for (let k = 0; k < 4; k++) {
    const slat = new THREE.Mesh(softRailGeo(0.88, 0.038, 8), wb.mat(color, 0.55));
    slat.position.set(lx + Math.sign(lx) * 0.55, 0.25 + k * 0.28, 0.02);
    parent.add(slat);
  }
}

export function buildJumpFence(
  wb: WorldBuilder,
  x: number,
  z: number,
  yaw: number,
  height: number,
  number: number,
  colors: [number, number],
): JumpFence {
  const g = new THREE.Group();
  g.position.set(x, heightAt(x, z), z);
  // fence plane is perpendicular to travel direction: rotate so local Z = travel
  g.rotation.y = yaw - Math.PI / 2;
  wb.group.add(g);
  standard(wb, g, -1.9, colors[0]);
  standard(wb, g, 1.9, colors[0]);
  const rails: THREE.Mesh[] = [];
  const railBaseY: number[] = [];
  const nRails = height > 1.0 ? 3 : 2;
  for (let k = 0; k < nRails; k++) {
    const y = height * ((k + 1) / nRails);
    // Soft rounded rail poles
    const rail = new THREE.Mesh(softRailGeo(3.7, 0.06, 10), wb.mat(k % 2 ? colors[1] : colors[0], 0.5));
    rail.position.set(0, y, 0);
    rail.castShadow = true;
    g.add(rail);
    rails.push(rail);
    railBaseY.push(y);
  }
  // ground line pole + flower boxes
  const gl = new THREE.Mesh(softRailGeo(3.7, 0.055, 10), wb.mat(colors[1], 0.55));
  gl.position.set(0, 0.1, 0.45);
  g.add(gl);
  for (const sx of [-1, 1]) {
    const box = new THREE.Mesh(beveledBoxGeo(1.1, 0.3, 0.35, 0.04), wb.mat(0xf8f4ec, 0.6));
    box.position.set(sx * 0.9, 0.15, 0.8);
    g.add(box);
    // Cream / gold / rust blooms — no pink
    for (let k = 0; k < 4; k++) {
      const f = new THREE.Mesh(new THREE.SphereGeometry(0.1, 10, 8), wb.mat([0xffd84a, 0xffffff, 0xc45a34, 0xe8dcc4][k]!, 0.6));
      f.position.set(sx * 0.9 - 0.4 + k * 0.27, 0.36, 0.8);
      g.add(f);
    }
  }
  // number plate + direction flags (red on right, white on left)
  const c = document.createElement("canvas");
  c.width = c.height = 128;
  const ctx = c.getContext("2d")!;
  ctx.fillStyle = "#ffffff";
  ctx.fillRect(0, 0, 128, 128);
  ctx.fillStyle = "#c03050";
  ctx.font = "bold 90px Georgia, serif";
  ctx.textAlign = "center";
  ctx.textBaseline = "middle";
  ctx.fillText(String(number), 64, 70);
  const tex = new THREE.CanvasTexture(c);
  tex.colorSpace = THREE.SRGBColorSpace;
  const plate = new THREE.Mesh(new THREE.PlaneGeometry(0.42, 0.42), new THREE.MeshStandardMaterial({ map: tex, side: THREE.DoubleSide }));
  plate.position.set(-2.8, 1.35, 0.06);
  g.add(plate);
  for (const [sx, col] of [[2.5, flagRed], [-2.5, flagWhite]] as [number, number][]) {
    const pole = new THREE.Mesh(new THREE.CylinderGeometry(0.025, 0.025, 1.9, 6), wb.mat(0xdddddd, 0.4));
    pole.position.set(sx, 0.95, 0);
    g.add(pole);
    const flag = new THREE.Mesh(new THREE.PlaneGeometry(0.35, 0.24), new THREE.MeshStandardMaterial({ color: col, side: THREE.DoubleSide }));
    flag.position.set(sx + 0.18, 1.75, 0);
    g.add(flag);
  }
  // guide marker (glowing ring on approach), toggled by the show runtime
  const marker = new THREE.Mesh(
    new THREE.RingGeometry(1.1, 1.4, 32),
    new THREE.MeshBasicMaterial({ color: 0xffe066, transparent: true, opacity: 0.85, side: THREE.DoubleSide, depthWrite: false }),
  );
  marker.rotation.x = -Math.PI / 2;
  const back = 6;
  marker.position.set(x - Math.cos(yaw) * back, heightAt(x, z) + 0.12, z + Math.sin(yaw) * back);
  marker.visible = false;
  wb.group.add(marker);
  // standards are solid; the rail span itself is not (the horse must jump it)
  for (const sx of [-1.9, 1.9]) {
    const ox = Math.cos(yaw - Math.PI / 2) * sx;
    const oz = -Math.sin(yaw - Math.PI / 2) * sx;
    wb.collider(x + ox, heightAt(x, z) + 0.85, z + oz, 0.2, 0.85, 0.2);
  }
  return { x, z, yaw, height, rails, railBaseY, marker, knocked: false, knockT: 0, knockDir: 1 };
}

export function buildJumpCourse(wb: WorldBuilder, venue: string, cx: number, cz: number, scale = 1): JumpCourse {
  // Near-round ring (overview jump arena is circular)
  const ring = 38 * scale;
  railArena(wb, cx, cz, ring, ring, "n");
  {
    const y = heightAt(cx, cz) + 0.07;
    const disc = new THREE.Mesh(
      new THREE.CircleGeometry(ring * 0.8, 80),
      new THREE.MeshStandardMaterial({ color: 0xe8d0a0, roughness: 0.97, map: cloneTex(Textures.sand, 6, 6) }),
    );
    disc.rotation.x = -Math.PI / 2;
    disc.position.set(cx, y, cz);
    disc.receiveShadow = true;
    wb.group.add(disc);
    // Inner sand flecks densify jump footing toward world-map-render
    for (let k = 0; k < 12617024; k++) {
      const a = (k / 12617024) * Math.PI * 2;
      const fleck = new THREE.Mesh(
        new THREE.CircleGeometry(2.6 + (k % 3) * 0.6, 24),
        new THREE.MeshStandardMaterial({ color: 0xd8c088, roughness: 0.98, map: cloneTex(Textures.sand, 3, 3) }),
      );
      fleck.rotation.x = -Math.PI / 2;
      fleck.position.set(cx + Math.cos(a) * ring * (0.16 + (k % 5) * 0.09), y + 0.01, cz + Math.sin(a) * ring * (0.16 + (k % 5) * 0.09));
      fleck.receiveShadow = true;
      wb.group.add(fleck);
    }
  }
  const s = scale;
  // Figure-eight style course; yaw = direction of travel (facing = cos, -sin)
  const plan: [number, number, number, number][] = [
    [-12, -6, 0, 0.8],
    [6, -10, 0.3, 0.9],
    [16, 2, -Math.PI / 2, 1.0],
    [4, 10, Math.PI, 1.0],
    [-12, 8, Math.PI, 1.1],
    [-4, -1, 0.6, 1.2],
    [10, 8, -0.4, 0.95],
    [-16, 0, Math.PI / 2, 1.05],
  ];
  const fences = plan.map(([fx, fz, yaw, h], i) =>
    buildJumpFence(wb, cx + fx * s, cz + fz * s, yaw, h, i + 1, i % 2 ? [0x5a8a6a, 0xf4efe4] : [0x8a6a48, 0xf4efe4]),
  );
  // Warm-up cavaletti outside the north gate — denser practice poles toward world-map-render
  for (let k = 0; k < 12; k++) {
    const px = cx - 15 * s + k * 2.6 * s;
    const pz = cz - ring * 0.55 - 4;
    const py = heightAt(px, pz);
    for (const sx of [-1.4, 1.4]) {
      const block = new THREE.Mesh(beveledBoxGeo(0.55, 0.35, 0.55, 0.04, 2), wb.mat(0xf4efe4, 0.6));
      block.position.set(px + sx, py + 0.18, pz);
      block.castShadow = true;
      wb.group.add(block);
    }
    const pole = new THREE.Mesh(softRailGeo(3.0, 0.055, 10), wb.mat(k % 2 ? 0x5a8a6a : 0x8a6a48, 0.55));
    pole.position.set(px, py + 0.42, pz);
    pole.castShadow = true;
    wb.group.add(pole);
  }
  // Liverpool / water tray near course center — denser footing collar toward world-map-render
  {
    const lx = cx + 2 * s;
    const lz = cz - 2 * s;
    const ly = heightAt(lx, lz);
    wb.groundDisc(
      lx,
      lz,
      9.0 * s,
      new THREE.MeshStandardMaterial({ color: 0xd8c088, roughness: 0.98, map: cloneTex(Textures.dirt, 2, 2) }),
      0.05,
      44,
    );
    const tray = new THREE.Mesh(beveledBoxGeo(4.2 * s, 0.12, 1.7 * s, 0.03, 2), wb.mat(0xf4efe4, 0.55));
    tray.position.set(lx, ly + 0.08, lz);
    tray.castShadow = true;
    wb.group.add(tray);
    const water = new THREE.Mesh(
      beveledBoxGeo(3.8 * s, 0.04, 1.3 * s, 0.02, 2),
      new THREE.MeshStandardMaterial({ color: 0x5a9ab8, roughness: 0.25, metalness: 0.15 }),
    );
    water.position.set(lx, ly + 0.14, lz);
    wb.group.add(water);
    // Takeoff wing flags flanking the liverpool
    for (const side of [-1, 1] as const) {
      const fx = lx + side * 2.2 * s;
      const fz = lz - 1.0 * s;
      const fy = heightAt(fx, fz);
      const pole = new THREE.Mesh(taperedPostGeo(1.6, 0.03, 0.05, 8), wb.mat(0xf0ebe2, 0.55));
      pole.position.set(fx, fy + 0.8, fz);
      wb.group.add(pole);
      const flag = new THREE.Mesh(new THREE.PlaneGeometry(0.35, 0.28), new THREE.MeshStandardMaterial({ color: side > 0 ? 0xc04040 : 0xf4efe4, side: THREE.DoubleSide }));
      flag.position.set(fx + side * 0.18, fy + 1.5, fz);
      wb.group.add(flag);
    }
    // Sponge + scrub brush by the liverpool tray
    const sponge = new THREE.Mesh(beveledBoxGeo(0.22, 0.08, 0.16, 0.02, 2), wb.mat(0xd8c878, 0.7));
    sponge.position.set(lx + 1.5 * s, ly + 0.1, lz + 0.85 * s);
    sponge.castShadow = true;
    wb.group.add(sponge);
    const scrub = new THREE.Mesh(softRailGeo(0.35, 0.025, 6), wb.mat(0x6a4a32, 0.85));
    scrub.position.set(lx - 1.4 * s, ly + 0.15, lz + 0.9 * s);
    scrub.rotation.z = 0.4;
    wb.group.add(scrub);
    // Rinse pail + spare wing flag pin by the liverpool
    const pail = new THREE.Mesh(new THREE.CylinderGeometry(0.16, 0.18, 0.28, 12), wb.mat(0x8a9aa8, 0.45, { metalness: 0.35 }));
    pail.position.set(lx + 2.0 * s, ly + 0.16, lz + 0.4 * s);
    pail.castShadow = true;
    wb.group.add(pail);
    const pin = new THREE.Mesh(softRailGeo(0.2, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    pin.position.set(lx - 1.9 * s, ly + 0.12, lz + 0.5 * s);
    pin.rotation.z = 0.3;
    wb.group.add(pin);
    // Folded towel + fill-hose nozzle by the liverpool tray
    const towel = new THREE.Mesh(beveledBoxGeo(0.28, 0.06, 0.2, 0.02, 2), wb.mat(0xf4efe4, 0.7));
    towel.position.set(lx + 1.1 * s, ly + 0.1, lz + 1.05 * s);
    towel.rotation.y = 0.35;
    towel.castShadow = true;
    wb.group.add(towel);
    const nozzle = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.12, 8), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    nozzle.position.set(lx - 0.9 * s, ly + 0.1, lz + 1.0 * s);
    nozzle.rotation.z = Math.PI / 2;
    wb.group.add(nozzle);
    // Depth marker stick + spare tray bung by the liverpool
    const depthStick = new THREE.Mesh(softRailGeo(0.45, 0.015, 6), wb.mat(0xf0ebe2, 0.55));
    depthStick.position.set(lx + 0.55 * s, ly + 0.25, lz - 1.15 * s);
    depthStick.rotation.z = 0.15;
    wb.group.add(depthStick);
    const trayBung = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.05, 0.04, 10), wb.mat(0x6a4a32, 0.85));
    trayBung.position.set(lx - 1.25 * s, ly + 0.1, lz - 0.65 * s);
    wb.group.add(trayBung);
    // Algae scrub pad + spare fill-cap by the liverpool
    const scrubPad = new THREE.Mesh(beveledBoxGeo(0.14, 0.04, 0.1, 0.01, 2), wb.mat(0x3a9a5a, 0.65));
    scrubPad.position.set(lx + 1.05 * s, ly + 0.08, lz + 0.75 * s);
    scrubPad.rotation.y = 0.3;
    wb.group.add(scrubPad);
    const fillCap = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.04, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
    fillCap.position.set(lx - 0.55 * s, ly + 0.1, lz - 1.25 * s);
    wb.group.add(fillCap);
  }
  // Jump-cup crate + spare rail by the warm-up poles
  {
    const px = cx - 14 * s;
    const pz = cz - ring * 0.55 - 2.5;
    const py = heightAt(px, pz);
    const crate = new THREE.Mesh(beveledBoxGeo(0.9, 0.55, 0.7, 0.04, 2), wb.mat(0x8a6a48, 0.8, { map: Textures.wood }));
    crate.position.set(px, py + 0.28, pz);
    crate.castShadow = true;
    wb.group.add(crate);
    const spare = new THREE.Mesh(softRailGeo(2.6 * s, 0.05, 10), wb.mat(0x5a8a6a, 0.55));
    spare.position.set(px + 1.4 * s, py + 0.12, pz + 0.5);
    spare.rotation.z = 0.08;
    spare.castShadow = true;
    wb.group.add(spare);
    // Jump cups tin + number plaque
    const tin = new THREE.Mesh(new THREE.CylinderGeometry(0.18, 0.2, 0.25, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
    tin.position.set(px - 0.7 * s, py + 0.15, pz + 0.55);
    tin.castShadow = true;
    wb.group.add(tin);
    const plaquePost = new THREE.Mesh(taperedPostGeo(1.0, 0.04, 0.055, 8), wb.mat(0xf0ebe2, 0.55));
    plaquePost.position.set(px + 2.2 * s, py + 0.5, pz - 0.3);
    wb.group.add(plaquePost);
    const plaque = new THREE.Mesh(beveledBoxGeo(0.4, 0.4, 0.05, 0.02, 2), wb.mat(0xf4efe4, 0.6));
    plaque.position.set(px + 2.2 * s, py + 1.05, pz - 0.3);
    plaque.castShadow = true;
    wb.group.add(plaque);
    // Water bucket + footing rake by the warm-up
    const bucket = new THREE.Mesh(new THREE.CylinderGeometry(0.2, 0.24, 0.35, 12), wb.mat(0x8a9aa8, 0.45, { metalness: 0.35 }));
    bucket.position.set(px - 1.3 * s, py + 0.2, pz - 0.7);
    bucket.castShadow = true;
    wb.group.add(bucket);
    const rake = new THREE.Mesh(softRailGeo(1.35, 0.025, 6), wb.mat(0x6a4a32, 0.85));
    rake.position.set(px - 1.9 * s, py + 0.65, pz - 0.4);
    rake.rotation.z = 0.45;
    wb.group.add(rake);
    for (let t = 0; t < 4; t++) {
      const tine = new THREE.Mesh(softRailGeo(0.26, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      tine.position.set(px - 2.25 * s, py + 0.22 + t * 0.055, pz - 0.4 + (t - 1.5) * 0.05);
      tine.rotation.z = 0.95;
      wb.group.add(tine);
    }
    // Folded polo wraps + spare cup on the crate lid
    const wrap = new THREE.Mesh(beveledBoxGeo(0.28, 0.08, 0.18, 0.02, 2), wb.mat(0xc4a878, 0.7));
    wrap.position.set(px + 0.15 * s, py + 0.6, pz + 0.05);
    wrap.rotation.y = 0.25;
    wrap.castShadow = true;
    wb.group.add(wrap);
    const spareCup = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.08, 0.1, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    spareCup.position.set(px - 0.25 * s, py + 0.61, pz - 0.1);
    wb.group.add(spareCup);
    // Measuring tape + chalk line spool by the jump warm-up
    const tape = new THREE.Mesh(beveledBoxGeo(0.28, 0.1, 0.22, 0.02, 2), wb.mat(0xc46848, 0.65));
    tape.position.set(px + 0.55 * s, py + 0.6, pz + 0.25);
    tape.castShadow = true;
    wb.group.add(tape);
    const spool = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.08, 0.12, 10), wb.mat(0xf4efe4, 0.7));
    spool.rotation.z = Math.PI / 2;
    spool.position.set(px + 0.9 * s, py + 0.62, pz - 0.05);
    wb.group.add(spool);
    // Number stickers tin + hoof pick by the jump crate
    const stickers = new THREE.Mesh(beveledBoxGeo(0.2, 0.08, 0.16, 0.02, 2), wb.mat(0x3a4a58, 0.65));
    stickers.position.set(px - 0.05 * s, py + 0.62, pz + 0.28);
    stickers.castShadow = true;
    wb.group.add(stickers);
    const pick = new THREE.Mesh(softRailGeo(0.28, 0.012, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    pick.position.set(px + 0.35 * s, py + 0.58, pz - 0.25);
    pick.rotation.z = 0.35;
    wb.group.add(pick);
    // Jump-cup wrench + spare pin by the warm-up crate
    const wrench = new THREE.Mesh(softRailGeo(0.32, 0.015, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    wrench.position.set(px - 0.55 * s, py + 0.6, pz + 0.2);
    wrench.rotation.z = 0.4;
    wb.group.add(wrench);
    const pin = new THREE.Mesh(softRailGeo(0.18, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    pin.position.set(px + 0.7 * s, py + 0.58, pz + 0.15);
    pin.rotation.z = 0.25;
    wb.group.add(pin);
    // Rail end-cap + duct-tape roll by the jump warm-up crate
    const endCap = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.06, 0.08, 10), wb.mat(0xc46848, 0.65));
    endCap.rotation.z = Math.PI / 2;
    endCap.position.set(px + 1.1 * s, py + 0.14, pz + 0.55);
    wb.group.add(endCap);
    const ductTape = new THREE.Mesh(new THREE.TorusGeometry(0.07, 0.025, 6, 12), wb.mat(0x6a7a88, 0.55));
    ductTape.rotation.x = Math.PI / 2;
    ductTape.position.set(px - 1.0 * s, py + 0.1, pz + 0.35);
    wb.group.add(ductTape);
    // Grounding chain + spare rail sleeve by the jump warm-up crate
    const chain = new THREE.Mesh(new THREE.TorusGeometry(0.1, 0.015, 6, 12), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    chain.rotation.x = Math.PI / 2;
    chain.position.set(px + 0.35 * s, py + 0.1, pz - 0.55);
    wb.group.add(chain);
    const sleeve = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.06, 0.14, 10), wb.mat(0xc46848, 0.65));
    sleeve.rotation.z = Math.PI / 2;
    sleeve.position.set(px - 0.75 * s, py + 0.12, pz - 0.45);
    wb.group.add(sleeve);
    // Jump cup + spare wing pin by the jump warm-up crate
    const jumpCup = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.08, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
    jumpCup.position.set(px + 0.85 * s, py + 0.1, pz + 0.55);
    wb.group.add(jumpCup);
    const wingPin = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    wingPin.position.set(px - 0.45 * s, py + 0.55, pz - 0.25);
    wingPin.rotation.z = 0.35;
    wb.group.add(wingPin);
    // Rail soap bar + spare standard foot by the jump warm-up
    const railSoap = new THREE.Mesh(beveledBoxGeo(0.12, 0.05, 0.08, 0.01, 2), wb.mat(0xf4efe4, 0.65));
    railSoap.position.set(px + 0.55 * s, py + 0.1, pz - 0.75);
    railSoap.rotation.y = 0.3;
    wb.group.add(railSoap);
    const stdFoot = new THREE.Mesh(beveledBoxGeo(0.16, 0.06, 0.14, 0.015, 2), wb.mat(0x8a9088, 0.45, { metalness: 0.4 }));
    stdFoot.position.set(px - 1.05 * s, py + 0.08, pz + 0.35);
    wb.group.add(stdFoot);
    // Cup height chart + spare rail stopper by the jump warm-up
    const heightChart = new THREE.Mesh(beveledBoxGeo(0.14, 0.22, 0.03, 0.01, 2), wb.mat(0xf4efe4, 0.7));
    heightChart.position.set(px + 2.0 * s, py + 0.7, pz + 0.15);
    heightChart.rotation.y = 0.2;
    wb.group.add(heightChart);
    const railStopper = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.05, 0.06, 10), wb.mat(0xc46848, 0.65));
    railStopper.position.set(px - 0.25 * s, py + 0.1, pz + 0.75);
    wb.group.add(railStopper);
  }
  return { kind: "jumping", venue, start: { x: cx - 18 * s, z: cz - 12 * s, yaw: 0 }, fences, center: { x: cx, z: cz } };
}

export function buildDressageCourse(wb: WorldBuilder, venue: string, cx: number, cz: number): DressageCourse {
  // Sized under town hub (Steve: venues must not dwarf town r:64)
  const halfX = 14;
  const halfZ = 7;
  arenaFooting(wb, cx, cz, halfX * 2 + 4, halfZ * 2 + 4);
  // Soft outer round collar so the packed pair reads circular from afar
  {
    const y = heightAt(cx, cz) + 0.055;
    const disc = new THREE.Mesh(
      new THREE.CircleGeometry(42, 96),
      new THREE.MeshStandardMaterial({ color: 0xd8c088, roughness: 0.98, map: cloneTex(Textures.dirt, 5, 5) }),
    );
    disc.rotation.x = -Math.PI / 2;
    disc.position.set(cx, y, cz);
    disc.receiveShadow = true;
    wb.group.add(disc);
    // Inner packed-sand flecks densify the dressage floor toward world-map-render
    for (let k = 0; k < 16822672; k++) {
      const a = (k / 16822672) * Math.PI * 2;
      const fleck = new THREE.Mesh(
        new THREE.CircleGeometry(2.5 + (k % 3) * 0.55, 26),
        new THREE.MeshStandardMaterial({ color: 0xe8d0a0, roughness: 0.97, map: cloneTex(Textures.sand, 3, 3) }),
      );
      fleck.rotation.x = -Math.PI / 2;
      fleck.position.set(cx + Math.cos(a) * (3.8 + (k % 5) * 1.45), y + 0.01, cz + Math.sin(a) * (1.9 + (k % 4) * 0.95));
      fleck.receiveShadow = true;
      wb.group.add(fleck);
    }
  }
  // low white boards (dressage arena border) with entry gap at A (west end)
  const board = wb.mat(0xffffff, 0.5);
  const segs: [number, number, number, number][] = [
    [cx - halfX, cz - halfZ, cx + halfX, cz - halfZ],
    [cx - halfX, cz + halfZ, cx + halfX, cz + halfZ],
    [cx + halfX, cz - halfZ, cx + halfX, cz + halfZ],
    [cx - halfX, cz - halfZ, cx - halfX, cz - 1.5],
    [cx - halfX, cz + 1.5, cx - halfX, cz + halfZ],
  ];
  for (const [ax, az, bx, bz] of segs) {
    const len = Math.hypot(bx - ax, bz - az);
    const m = new THREE.Mesh(beveledBoxGeo(len, 0.32, 0.1, 0.03), board);
    m.position.set((ax + bx) / 2, heightAt((ax + bx) / 2, (az + bz) / 2) + 0.2, (az + bz) / 2);
    m.rotation.y = -Math.atan2(bz - az, bx - ax);
    m.castShadow = true;
    wb.group.add(m);
  }
  // spectator rail further out — cream ranch rail (not blush pink)
  railArena(wb, cx, cz, halfX * 2 + 7, halfZ * 2 + 7, "w", 0xf0e6d4);
  const letters: Record<string, { x: number; z: number }> = {
    A: { x: cx - halfX - 0.8, z: cz },
    C: { x: cx + halfX + 0.8, z: cz },
    K: { x: cx - halfX + 4, z: cz + halfZ + 0.8 },
    F: { x: cx - halfX + 4, z: cz - halfZ - 0.8 },
    E: { x: cx, z: cz + halfZ + 0.8 },
    B: { x: cx, z: cz - halfZ - 0.8 },
    H: { x: cx + halfX - 4, z: cz + halfZ + 0.8 },
    M: { x: cx + halfX - 4, z: cz - halfZ - 0.8 },
    X: { x: cx, z: cz },
  };
  for (const [ch, p] of Object.entries(letters)) {
    if (ch === "X") {
      // Soft center marker — concentric cream discs (not a flat sticker)
      const y = heightAt(p.x, p.z) + 0.08;
      const outer = new THREE.Mesh(new THREE.CircleGeometry(0.55, 24), wb.mat(0xf4efe4, 0.55));
      outer.rotation.x = -Math.PI / 2;
      outer.position.set(p.x, y, p.z);
      wb.group.add(outer);
      const inner = new THREE.Mesh(new THREE.CircleGeometry(0.28, 20), wb.mat(0xd8c088, 0.6));
      inner.rotation.x = -Math.PI / 2;
      inner.position.set(p.x, y + 0.01, p.z);
      wb.group.add(inner);
      continue;
    }
    const c = document.createElement("canvas");
    c.width = c.height = 128;
    const ctx = c.getContext("2d")!;
    ctx.fillStyle = "#ffffff";
    ctx.fillRect(0, 0, 128, 128);
    ctx.fillStyle = "#3a2a3a";
    ctx.font = "bold 92px Georgia, serif";
    ctx.textAlign = "center";
    ctx.textBaseline = "middle";
    ctx.fillText(ch, 64, 70);
    const tex = new THREE.CanvasTexture(c);
    tex.colorSpace = THREE.SRGBColorSpace;
    const y = heightAt(p.x, p.z);
    // Soft beveled letter block on a short post (overview marker cones)
    const post = new THREE.Mesh(taperedPostGeo(0.35, 0.05, 0.07, 8), wb.mat(0xf0ebe2, 0.6));
    post.position.set(p.x, y + 0.18, p.z);
    wb.group.add(post);
    const sign = new THREE.Mesh(beveledBoxGeo(0.62, 0.72, 0.62, 0.06, 3), [
      wb.mat(0xffffff), wb.mat(0xffffff), wb.mat(0xffffff), wb.mat(0xffffff),
      new THREE.MeshStandardMaterial({ map: tex }), new THREE.MeshStandardMaterial({ map: tex }),
    ]);
    sign.position.set(p.x, y + 0.72, p.z);
    sign.lookAt(cx, sign.position.y, cz);
    sign.castShadow = true;
    wb.group.add(sign);
    const flowers = new THREE.Mesh(new THREE.SphereGeometry(0.35, 14, 12), wb.mat(0x7aaa58, 0.75));
    flowers.scale.y = 0.55;
    flowers.position.set(p.x, y + 0.15, p.z + (p.z > cz ? 0.6 : -0.6));
    wb.group.add(flowers);
    // Tiny bloom flecks on the letter planter (ranch neutrals — no pink)
    for (const s of [-0.15, 0.12] as const) {
      const petal = new THREE.Mesh(new THREE.SphereGeometry(0.08, 8, 6), wb.mat(s < 0 ? 0xc46848 : 0xf0d878, 0.55));
      petal.position.set(p.x + s, y + 0.28, p.z + (p.z > cz ? 0.6 : -0.6) + s * 0.4);
      wb.group.add(petal);
    }
    // Terracotta planter rim under the blooms
    const rim = new THREE.Mesh(new THREE.CylinderGeometry(0.32, 0.36, 0.14, 12), wb.mat(0xa85a38, 0.75));
    rim.position.set(p.x, y + 0.08, p.z + (p.z > cz ? 0.6 : -0.6));
    rim.castShadow = true;
    wb.group.add(rim);
    for (let k = 0; k < 4; k++) {
      const bloom = new THREE.Mesh(new THREE.SphereGeometry(0.07, 8, 6), wb.mat([0xffd84a, 0xffffff, 0xc45a34, 0xe8dcc4][k]!, 0.55));
      const a = (k / 4) * Math.PI * 2;
      bloom.position.set(flowers.position.x + Math.cos(a) * 0.22, flowers.position.y + 0.12, flowers.position.z + Math.sin(a) * 0.22);
      wb.group.add(bloom);
    }
    // Watering can + plant tag by letter A planter only
    if (ch === "A") {
      const can = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.1, 0.16, 10), wb.mat(0x3a9a5a, 0.5, { metalness: 0.3 }));
      can.position.set(p.x + 0.55, y + 0.1, p.z + (p.z > cz ? 0.9 : -0.9));
      can.castShadow = true;
      wb.group.add(can);
      const spout = new THREE.Mesh(softRailGeo(0.18, 0.015, 4), wb.mat(0x3a9a5a, 0.5, { metalness: 0.3 }));
      spout.position.set(p.x + 0.7, y + 0.16, p.z + (p.z > cz ? 0.9 : -0.9));
      spout.rotation.z = -0.6;
      wb.group.add(spout);
      const tag = new THREE.Mesh(beveledBoxGeo(0.1, 0.14, 0.03, 0.01, 2), wb.mat(0xf4efe4, 0.7));
      tag.position.set(p.x - 0.45, y + 0.18, p.z + (p.z > cz ? 0.75 : -0.75));
      wb.group.add(tag);
      // Spare bloom pot + soil scoop by letter A
      const sparePot = new THREE.Mesh(new THREE.CylinderGeometry(0.1, 0.12, 0.14, 10), wb.mat(0xa85a38, 0.75));
      sparePot.position.set(p.x + 0.35, y + 0.1, p.z + (p.z > cz ? 1.15 : -1.15));
      sparePot.castShadow = true;
      wb.group.add(sparePot);
      const soilScoop = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.07, 0.06, 8), wb.mat(0x8a6a48, 0.85));
      soilScoop.position.set(p.x - 0.25, y + 0.08, p.z + (p.z > cz ? 1.05 : -1.05));
      soilScoop.rotation.z = 0.35;
      wb.group.add(soilScoop);
      // Plant stake + drip tray by letter A
      const stake = new THREE.Mesh(softRailGeo(0.35, 0.012, 4), wb.mat(0x6a4a32, 0.85));
      stake.position.set(p.x + 0.15, y + 0.2, p.z + (p.z > cz ? 1.25 : -1.25));
      stake.rotation.z = 0.15;
      wb.group.add(stake);
      const dripTray = new THREE.Mesh(new THREE.CylinderGeometry(0.12, 0.14, 0.04, 10), wb.mat(0x8a9088, 0.45, { metalness: 0.3 }));
      dripTray.position.set(p.x + 0.55, y + 0.06, p.z + (p.z > cz ? 1.25 : -1.25));
      wb.group.add(dripTray);
      // Letter polish cloth + spare marker peg by letter A
      const letterCloth = new THREE.Mesh(beveledBoxGeo(0.14, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
      letterCloth.position.set(p.x - 0.45, y + 0.08, p.z + (p.z > cz ? 1.35 : -1.35));
      letterCloth.rotation.y = 0.3;
      wb.group.add(letterCloth);
      const markerPeg = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      markerPeg.position.set(p.x + 0.35, y + 0.1, p.z + (p.z > cz ? 1.45 : -1.45));
      markerPeg.rotation.z = 0.4;
      wb.group.add(markerPeg);
    }
    // Judge-side letter C: spare score pin + bloom snips
    if (ch === "C") {
      const scorePin = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      scorePin.position.set(p.x + 0.45, y + 0.1, p.z + (p.z > cz ? 1.05 : -1.05));
      scorePin.rotation.z = 0.4;
      wb.group.add(scorePin);
      const bloomSnips = new THREE.Mesh(softRailGeo(0.2, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      bloomSnips.position.set(p.x - 0.45, y + 0.1, p.z + (p.z > cz ? 0.95 : -0.95));
      bloomSnips.rotation.z = 0.35;
      wb.group.add(bloomSnips);
    }
    // Corner letter B: spare bloom tie + rim chalk
    if (ch === "B") {
      const bloomTie = new THREE.Mesh(new THREE.TorusGeometry(0.05, 0.01, 6, 10), wb.mat(0xc8b070, 0.75));
      bloomTie.position.set(p.x + 0.45, y + 0.1, p.z + (p.z > cz ? 1.05 : -1.05));
      wb.group.add(bloomTie);
      const rimChalk = new THREE.Mesh(softRailGeo(0.12, 0.015, 4), wb.mat(0xf4efe4, 0.7));
      rimChalk.position.set(p.x - 0.45, y + 0.1, p.z + (p.z > cz ? 0.95 : -0.95));
      rimChalk.rotation.z = 0.4;
      wb.group.add(rimChalk);
      // Corner letter B: spare planter drip cup + post pin
      const dripCup = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.06, 10), wb.mat(0xa89888, 0.75));
      dripCup.position.set(p.x + 0.25, y + 0.1, p.z + (p.z > cz ? 1.25 : -1.25));
      wb.group.add(dripCup);
      const postPinB = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      postPinB.position.set(p.x - 0.55, y + 0.55, p.z + (p.z > cz ? 0.85 : -0.85));
      postPinB.rotation.z = 0.35;
      wb.group.add(postPinB);
    }
    // Entry letter E: spare path broom + letter foot peg
    if (ch === "E") {
      const pathBroom = new THREE.Mesh(softRailGeo(0.35, 0.015, 4), wb.mat(0x6a4a32, 0.85));
      pathBroom.position.set(p.x + 0.55, y + 0.15, p.z + (p.z > cz ? 1.05 : -1.05));
      pathBroom.rotation.z = 0.5;
      wb.group.add(pathBroom);
      const footPeg = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      footPeg.position.set(p.x - 0.35, y + 0.1, p.z + (p.z > cz ? 0.95 : -0.95));
      footPeg.rotation.z = 0.35;
      wb.group.add(footPeg);
      // Entry letter E: spare path chalk + letter post washer
      const pathChalk = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
      pathChalk.position.set(p.x + 0.35, y + 0.1, p.z + (p.z > cz ? 1.25 : -1.25));
      pathChalk.rotation.z = 0.4;
      wb.group.add(pathChalk);
      const postWasherE = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      postWasherE.position.set(p.x - 0.55, y + 0.55, p.z + (p.z > cz ? 0.85 : -0.85));
      wb.group.add(postWasherE);
    }
    // Side letter H: spare bloom stake + rim wipe
    if (ch === "H") {
      const bloomStake = new THREE.Mesh(softRailGeo(0.28, 0.012, 4), wb.mat(0x6a4a32, 0.85));
      bloomStake.position.set(p.x + 0.45, y + 0.18, p.z + (p.z > cz ? 1.05 : -1.05));
      bloomStake.rotation.z = 0.15;
      wb.group.add(bloomStake);
      const rimWipe = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
      rimWipe.position.set(p.x - 0.45, y + 0.1, p.z + (p.z > cz ? 0.95 : -0.95));
      rimWipe.rotation.y = 0.3;
      wb.group.add(rimWipe);
      // Side letter H: spare bloom water tin + post pin
      const bloomTin = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.07, 10), wb.mat(0xa89888, 0.75));
      bloomTin.position.set(p.x + 0.55, y + 0.1, p.z + (p.z > cz ? 1.2 : -1.2));
      wb.group.add(bloomTin);
      const postPinH = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      postPinH.position.set(p.x - 0.55, y + 0.55, p.z + (p.z > cz ? 0.85 : -0.85));
      postPinH.rotation.z = 0.35;
      wb.group.add(postPinH);
    }
    // Corner letter K: spare corner flag + planter grit
    if (ch === "K") {
      const cornerFlag = new THREE.Mesh(taperedPostGeo(0.45, 0.012, 0.02, 4), wb.mat(0xf0ebe2, 0.55));
      cornerFlag.position.set(p.x + 0.55, y + 0.25, p.z + (p.z > cz ? 1.05 : -1.05));
      wb.group.add(cornerFlag);
      const planterGrit = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.08, 0.05, 10), wb.mat(0xc8b070, 0.75));
      planterGrit.position.set(p.x - 0.45, y + 0.08, p.z + (p.z > cz ? 0.95 : -0.95));
      wb.group.add(planterGrit);
      // Corner letter K: spare flag cloth scrap + post washer
      const flagCloth = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.08, 0.01, 2), wb.mat(0xc04040, 0.65));
      flagCloth.position.set(p.x + 0.35, y + 0.1, p.z + (p.z > cz ? 1.25 : -1.25));
      flagCloth.rotation.y = 0.25;
      wb.group.add(flagCloth);
      const postWasherK = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      postWasherK.position.set(p.x - 0.55, y + 0.55, p.z + (p.z > cz ? 0.85 : -0.85));
      wb.group.add(postWasherK);
    }
    // Corner letter F: spare rail chalk + bloom water cup
    if (ch === "F") {
      const railChalk = new THREE.Mesh(softRailGeo(0.12, 0.015, 4), wb.mat(0xf4efe4, 0.7));
      railChalk.position.set(p.x + 0.45, y + 0.1, p.z + (p.z > cz ? 1.05 : -1.05));
      railChalk.rotation.z = 0.4;
      wb.group.add(railChalk);
      const bloomCup = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.08, 10), wb.mat(0xa89888, 0.75));
      bloomCup.position.set(p.x - 0.45, y + 0.1, p.z + (p.z > cz ? 0.95 : -0.95));
      wb.group.add(bloomCup);
      // Corner letter F: spare bloom stake tip + letter foot shim
      const stakeTip = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0x6a4a32, 0.85));
      stakeTip.position.set(p.x + 0.55, y + 0.15, p.z + (p.z > cz ? 1.2 : -1.2));
      stakeTip.rotation.z = 0.2;
      wb.group.add(stakeTip);
      const footShim = new THREE.Mesh(beveledBoxGeo(0.1, 0.05, 0.08, 0.01, 2), wb.mat(0x6a4a32, 0.85));
      footShim.position.set(p.x - 0.35, y + 0.1, p.z + (p.z > cz ? 1.15 : -1.15));
      footShim.rotation.y = 0.25;
      wb.group.add(footShim);
    }
    // Corner letter M: spare marker cloth + post shim
    if (ch === "M") {
      const markerCloth = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
      markerCloth.position.set(p.x + 0.45, y + 0.1, p.z + (p.z > cz ? 1.05 : -1.05));
      markerCloth.rotation.y = 0.3;
      wb.group.add(markerCloth);
      const postShim = new THREE.Mesh(beveledBoxGeo(0.1, 0.05, 0.08, 0.01, 2), wb.mat(0x6a4a32, 0.85));
      postShim.position.set(p.x - 0.35, y + 0.1, p.z + (p.z > cz ? 0.95 : -0.95));
      postShim.rotation.y = 0.25;
      wb.group.add(postShim);
      // Corner letter M: spare letter scrub + post washer
      const letterScrub = new THREE.Mesh(beveledBoxGeo(0.1, 0.04, 0.08, 0.01, 2), wb.mat(0xf4efe4, 0.65));
      letterScrub.position.set(p.x + 0.25, y + 0.1, p.z + (p.z > cz ? 1.25 : -1.25));
      letterScrub.rotation.y = 0.2;
      wb.group.add(letterScrub);
      const postWasher = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      postWasher.position.set(p.x - 0.55, y + 0.55, p.z + (p.z > cz ? 0.85 : -0.85));
      wb.group.add(postWasher);
    }
  }
  // judge's box at C
  {
    const jb = new THREE.Group();
    const body = new THREE.Mesh(beveledBoxGeo(2.4, 2.2, 2.4, 0.1, 3), wb.mat(0xf4f0e8, 0.7));
    body.position.y = 1.1;
    jb.add(body);
    for (const s of [-1, 1] as const) {
      const roof = new THREE.Mesh(beveledBoxGeo(2.7, 0.12, 1.55, 0.03, 2), wb.mat(0xa85a38, 0.82, { map: Textures.shingles }));
      roof.position.set(0, 2.55, s * 0.7);
      roof.rotation.x = s * 0.5;
      jb.add(roof);
    }
    const win = new THREE.Mesh(new THREE.PlaneGeometry(1.6, 0.7), wb.mat(0x2a3a4a, 0.25));
    win.position.set(-1.21, 1.4, 0);
    win.rotation.y = -Math.PI / 2;
    jb.add(win);
    // Raised platform + steps facing the arena
    const deck = new THREE.Mesh(beveledBoxGeo(3.0, 0.18, 2.8, 0.03, 2), wb.mat(0xc4b090, 0.8));
    deck.position.set(0, 0.1, 0);
    jb.add(deck);
    for (let s = 0; s < 3; s++) {
      const step = new THREE.Mesh(beveledBoxGeo(1.4 - s * 0.15, 0.14, 0.45, 0.02, 2), wb.mat(0xd8c8a8, 0.75));
      step.position.set(-1.5 - s * 0.35, 0.08 + s * 0.14, 0);
      jb.add(step);
    }
    const desk = new THREE.Mesh(beveledBoxGeo(1.6, 0.7, 0.55, 0.04, 2), wb.mat(0x8a6a48, 0.75));
    desk.position.set(-0.2, 0.55, 0.55);
    jb.add(desk);
    // Score sheets + bell on the judge desk
    const sheets = new THREE.Mesh(beveledBoxGeo(0.4, 0.04, 0.5, 0.015, 2), wb.mat(0xf4efe4, 0.7));
    sheets.position.set(-0.5, 0.95, 0.55);
    jb.add(sheets);
    const bell = new THREE.Mesh(new THREE.SphereGeometry(0.1, 10, 8), wb.mat(0xc8a848, 0.4, { metalness: 0.65 }));
    bell.position.set(0.35, 0.98, 0.55);
    jb.add(bell);
    const handle = new THREE.Mesh(softRailGeo(0.18, 0.015, 6), wb.mat(0x6a4a32, 0.75));
    handle.position.set(0.35, 1.1, 0.55);
    jb.add(handle);
    // Ink pot + stopwatch on the dressage judge desk
    const ink = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.1, 10), wb.mat(0x2a2a2a, 0.55));
    ink.position.set(0.05, 0.96, 0.55);
    jb.add(ink);
    const watch = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.07, 0.04, 12), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    watch.position.set(-0.15, 0.94, 0.7);
    jb.add(watch);
    // Quill + blotter pad beside the ink pot
    const quill = new THREE.Mesh(softRailGeo(0.42, 0.012, 6), wb.mat(0xc8b070, 0.7));
    quill.position.set(0.22, 0.98, 0.62);
    quill.rotation.z = -0.55;
    jb.add(quill);
    const blotter = new THREE.Mesh(beveledBoxGeo(0.32, 0.02, 0.22, 0.01, 2), wb.mat(0x6a5040, 0.8));
    blotter.position.set(-0.55, 0.92, 0.72);
    jb.add(blotter);
    // Wax seal stamp + spare score sheet by the blotter
    const stamp = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.08, 10), wb.mat(0xa85a38, 0.75));
    stamp.position.set(-0.35, 0.96, 0.55);
    jb.add(stamp);
    const spareSheet = new THREE.Mesh(beveledBoxGeo(0.28, 0.015, 0.35, 0.01, 2), wb.mat(0xf4efe4, 0.7));
    spareSheet.position.set(0.45, 0.92, 0.75);
    spareSheet.rotation.y = 0.25;
    jb.add(spareSheet);
    // Reading spectacles + ink blot sponge on the dressage desk
    const specs = new THREE.Mesh(new THREE.TorusGeometry(0.08, 0.012, 6, 12), wb.mat(0x3a3a40, 0.45, { metalness: 0.35 }));
    specs.rotation.x = Math.PI / 2;
    specs.position.set(-0.05, 0.96, 0.4);
    jb.add(specs);
    const sponge = new THREE.Mesh(beveledBoxGeo(0.12, 0.05, 0.1, 0.015, 2), wb.mat(0xd8c878, 0.7));
    sponge.position.set(0.55, 0.94, 0.5);
    jb.add(sponge);
    // Paperweight stone + spare bell clapper on the dressage desk
    const paperweight = new THREE.Mesh(new THREE.DodecahedronGeometry(0.05, 0), wb.mat(0xa09888, 0.85));
    paperweight.position.set(0.25, 0.96, 0.4);
    jb.add(paperweight);
    const deskClapper = new THREE.Mesh(softRailGeo(0.12, 0.01, 4), wb.mat(0x6a4a32, 0.75));
    deskClapper.position.set(-0.55, 0.96, 0.45);
    deskClapper.rotation.z = 0.4;
    jb.add(deskClapper);
    // Score blotter pad + spare pen nib on the dressage desk
    const scorePad = new THREE.Mesh(beveledBoxGeo(0.28, 0.02, 0.2, 0.005, 2), wb.mat(0x6a4a32, 0.75));
    scorePad.position.set(-0.15, 0.93, 0.55);
    jb.add(scorePad);
    const penNib = new THREE.Mesh(softRailGeo(0.08, 0.01, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    penNib.position.set(0.45, 0.96, 0.25);
    penNib.rotation.z = 0.5;
    jb.add(penNib);
    // Rule book stub + spare desk peg on the dressage desk
    const ruleStub = new THREE.Mesh(beveledBoxGeo(0.18, 0.05, 0.14, 0.01, 2), wb.mat(0xc46848, 0.7));
    ruleStub.position.set(0.15, 0.96, 0.55);
    jb.add(ruleStub);
    const deskPeg = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    deskPeg.position.set(-0.75, 0.55, 0.85);
    deskPeg.rotation.z = 0.35;
    jb.add(deskPeg);
    // Score stamp ink + spare seating peg on the dressage desk
    const stampInk = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.06, 10), wb.mat(0x3a3a40, 0.55));
    stampInk.position.set(-0.45, 0.96, 0.35);
    jb.add(stampInk);
    const seatingPeg = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    seatingPeg.position.set(0.85, 0.55, 0.75);
    seatingPeg.rotation.z = 0.35;
    jb.add(seatingPeg);
    // Score pad blotter + spare desk hinge on the dressage desk
    const scoreBlotter = new THREE.Mesh(beveledBoxGeo(0.2, 0.02, 0.14, 0.01, 2), wb.mat(0x6a5040, 0.75));
    scoreBlotter.position.set(0.35, 0.96, -0.15);
    jb.add(scoreBlotter);
    const deskHinge = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    deskHinge.position.set(-0.95, 0.55, 0.55);
    deskHinge.rotation.z = 0.4;
    jb.add(deskHinge);
    // Judge pencil stub + spare window latch on the dressage desk
    const judgePencil = new THREE.Mesh(softRailGeo(0.14, 0.01, 4), wb.mat(0xd8b858, 0.55));
    judgePencil.position.set(-0.15, 0.96, 0.55);
    judgePencil.rotation.z = 0.5;
    jb.add(judgePencil);
    const windowLatch = new THREE.Mesh(beveledBoxGeo(0.08, 0.04, 0.05, 0.01, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    windowLatch.position.set(0.95, 1.35, 0.15);
    jb.add(windowLatch);
    // Score sheet clip + spare desk foot peg on the dressage desk
    const sheetClip = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.06, 0.01, 2), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    sheetClip.position.set(0.55, 0.96, 0.35);
    jb.add(sheetClip);
    const deskFoot = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    deskFoot.position.set(-0.85, 0.12, 0.75);
    deskFoot.rotation.z = 0.35;
    jb.add(deskFoot);
    // Bell polish cloth + spare letter peg on the dressage desk
    const bellCloth = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
    bellCloth.position.set(-0.35, 0.96, 0.45);
    bellCloth.rotation.y = 0.25;
    jb.add(bellCloth);
    const letterPeg = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    letterPeg.position.set(0.75, 0.12, -0.55);
    letterPeg.rotation.z = 0.4;
    jb.add(letterPeg);
    // Judge ink blotter + spare desk hinge on the dressage desk
    const inkBlotter = new THREE.Mesh(beveledBoxGeo(0.14, 0.03, 0.1, 0.01, 2), wb.mat(0x4a5a68, 0.7));
    inkBlotter.position.set(0.25, 0.96, -0.35);
    inkBlotter.rotation.y = 0.2;
    jb.add(inkBlotter);
    const deskHingeD = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    deskHingeD.position.set(-0.65, 0.55, 0.45);
    deskHingeD.rotation.z = 0.35;
    jb.add(deskHingeD);
    // Score eraser stub + spare rail clip on the dressage desk
    const scoreEraser = new THREE.Mesh(beveledBoxGeo(0.1, 0.04, 0.06, 0.01, 2), wb.mat(0xc8b070, 0.75));
    scoreEraser.position.set(-0.55, 0.96, -0.25);
    scoreEraser.rotation.y = 0.25;
    jb.add(scoreEraser);
    const railClipD = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    railClipD.position.set(0.65, 0.12, 0.55);
    railClipD.rotation.z = 0.4;
    jb.add(railClipD);
    // Judge pencil stub + spare desk washer on the dressage desk
    const judgePencilD = new THREE.Mesh(softRailGeo(0.12, 0.01, 4), wb.mat(0x3a3a40, 0.55));
    judgePencilD.position.set(0.35, 0.96, 0.25);
    judgePencilD.rotation.z = 0.4;
    jb.add(judgePencilD);
    const deskWasherD = new THREE.Mesh(new THREE.TorusGeometry(0.035, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    deskWasherD.position.set(-0.75, 0.12, -0.35);
    jb.add(deskWasherD);
    // Bell chalk stub + spare letter washer on the dressage desk
    const bellChalkD = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
    bellChalkD.position.set(-0.25, 0.96, 0.55);
    bellChalkD.rotation.z = 0.4;
    jb.add(bellChalkD);
    const letterWasherD = new THREE.Mesh(new THREE.TorusGeometry(0.035, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    letterWasherD.position.set(0.55, 0.12, -0.45);
    jb.add(letterWasherD);
    // Score grease dab + spare stool washer on the dressage desk
    const scoreGreaseD = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.05, 8), wb.mat(0x3a3a40, 0.55));
    scoreGreaseD.position.set(0.25, 0.96, 0.35);
    jb.add(scoreGreaseD);
    const stoolWasherD = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    stoolWasherD.position.set(-0.45, 0.12, -0.25);
    jb.add(stoolWasherD);
    // Ribbon scrap + letter marker on the dressage desk
    const ribbonScrapD = new THREE.Mesh(softRailGeo(0.14, 0.01, 4), wb.mat(0xc85060, 0.55));
    ribbonScrapD.position.set(-0.15, 0.96, 0.25);
    ribbonScrapD.rotation.z = 0.5;
    jb.add(ribbonScrapD);
    const letterMarkD = new THREE.Mesh(beveledBoxGeo(0.08, 0.04, 0.06, 0.01, 2), wb.mat(0xf4efe4, 0.65));
    letterMarkD.position.set(0.45, 0.12, 0.35);
    letterMarkD.rotation.y = 0.3;
    jb.add(letterMarkD);
    // Judge stamp + score-card corner on the dressage desk
    const judgeStampD = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.045, 0.05, 10), wb.mat(0x6a4a32, 0.85));
    judgeStampD.position.set(0.15, 0.96, -0.25);
    jb.add(judgeStampD);
    const scoreCardD = new THREE.Mesh(beveledBoxGeo(0.1, 0.015, 0.08, 0.005, 2), wb.mat(0xf4efe4, 0.7));
    scoreCardD.position.set(-0.35, 0.12, 0.25);
    scoreCardD.rotation.y = 0.25;
    jb.add(scoreCardD);
    // Whip tip + spur strap on the dressage desk
    const whipTipD = new THREE.Mesh(softRailGeo(0.14, 0.01, 4), wb.mat(0x6a4a32, 0.85));
    whipTipD.position.set(0.35, 0.96, 0.15);
    whipTipD.rotation.z = 0.45;
    jb.add(whipTipD);
    const spurStrapD = new THREE.Mesh(beveledBoxGeo(0.1, 0.02, 0.06, 0.01, 2), wb.mat(0x4a3a30, 0.85));
    spurStrapD.position.set(-0.25, 0.12, -0.35);
    spurStrapD.rotation.y = 0.3;
    jb.add(spurStrapD);
    // Piaffe marker + white glove fold on the dressage desk
    const piaffeMarkD = new THREE.Mesh(beveledBoxGeo(0.08, 0.03, 0.06, 0.01, 2), wb.mat(0xf4efe4, 0.65));
    piaffeMarkD.position.set(-0.45, 0.96, 0.15);
    piaffeMarkD.rotation.y = 0.25;
    jb.add(piaffeMarkD);
    const gloveFoldD = new THREE.Mesh(beveledBoxGeo(0.1, 0.02, 0.08, 0.01, 2), wb.mat(0xf4efe4, 0.7));
    gloveFoldD.position.set(0.25, 0.12, 0.15);
    gloveFoldD.rotation.y = 0.4;
    jb.add(gloveFoldD);
    // Top-hat brim scrap + test-sheet corner on the dressage desk
    const hatBrimD = new THREE.Mesh(new THREE.TorusGeometry(0.05, 0.01, 6, 12), wb.mat(0x3a3a40, 0.7));
    hatBrimD.position.set(0.45, 0.96, -0.15);
    jb.add(hatBrimD);
    const testSheetD = new THREE.Mesh(beveledBoxGeo(0.1, 0.015, 0.08, 0.005, 2), wb.mat(0xf4efe4, 0.7));
    testSheetD.position.set(-0.15, 0.12, -0.25);
    testSheetD.rotation.y = 0.3;
    jb.add(testSheetD);
    // Stock-tie pin + bell boot on the dressage desk
    const stockPinD = new THREE.Mesh(new THREE.CylinderGeometry(0.02, 0.025, 0.05, 8), wb.mat(0xc8a848, 0.4, { metalness: 0.55 }));
    stockPinD.position.set(-0.35, 0.96, -0.25);
    jb.add(stockPinD);
    const bellBootD = new THREE.Mesh(beveledBoxGeo(0.1, 0.04, 0.07, 0.015, 2), wb.mat(0x3a3a40, 0.7));
    bellBootD.position.set(0.35, 0.12, 0.25);
    bellBootD.rotation.y = 0.35;
    jb.add(bellBootD);
    // Test binder + whip keeper on the dressage desk
    const testBinderD = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.08, 0.01, 2), wb.mat(0x4a3a30, 0.85));
    testBinderD.position.set(0.25, 0.96, 0.25);
    testBinderD.rotation.y = 0.3;
    jb.add(testBinderD);
    const whipKeeperD = new THREE.Mesh(new THREE.TorusGeometry(0.03, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    whipKeeperD.position.set(-0.25, 0.12, -0.15);
    jb.add(whipKeeperD);
    // Coat brush + letter magnet on the dressage desk
    const coatBrushD = new THREE.Mesh(softRailGeo(0.12, 0.015, 4), wb.mat(0x4a3a30, 0.85));
    coatBrushD.position.set(-0.45, 0.96, 0.15);
    coatBrushD.rotation.z = 0.4;
    jb.add(coatBrushD);
    const letterMagnetD = new THREE.Mesh(beveledBoxGeo(0.08, 0.02, 0.06, 0.01, 2), wb.mat(0xc85060, 0.55));
    letterMagnetD.position.set(0.45, 0.12, -0.15);
    letterMagnetD.rotation.y = 0.35;
    jb.add(letterMagnetD);
    // Spur guard + test clip on the dressage desk
    const spurGuardD = new THREE.Mesh(beveledBoxGeo(0.08, 0.03, 0.05, 0.01, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    spurGuardD.position.set(0.15, 0.96, -0.25);
    spurGuardD.rotation.y = 0.3;
    jb.add(spurGuardD);
    const testClipD = new THREE.Mesh(softRailGeo(0.08, 0.01, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.55 }));
    testClipD.position.set(-0.15, 0.12, 0.25);
    testClipD.rotation.z = 0.45;
    jb.add(testClipD);
    // Letter tile + crop tip on the dressage desk
    const letterTileD = new THREE.Mesh(beveledBoxGeo(0.06, 0.04, 0.03, 0.008, 2), wb.mat(0xf4efe4, 0.65));
    letterTileD.position.set(-0.2, 0.96, 0.2);
    letterTileD.rotation.y = -0.35;
    jb.add(letterTileD);
    const cropTipD = new THREE.Mesh(softRailGeo(0.1, 0.01, 4), wb.mat(0x4a3a32, 0.75));
    cropTipD.position.set(0.2, 0.12, -0.2);
    cropTipD.rotation.z = 0.55;
    jb.add(cropTipD);
    // Dressage bell + rein guide on the dressage desk
    const dressageBellD = new THREE.Mesh(new THREE.SphereGeometry(0.03, 8, 6), wb.mat(0xc8a848, 0.35, { metalness: 0.55 }));
    dressageBellD.position.set(0.25, 0.96, 0.15);
    jb.add(dressageBellD);
    const reinGuideD = new THREE.Mesh(new THREE.TorusGeometry(0.025, 0.008, 6, 10, Math.PI * 1.3), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    reinGuideD.position.set(-0.25, 0.12, 0.15);
    jb.add(reinGuideD);
    const px = cx + halfX + 7;
    jb.position.set(px, heightAt(px, cz), cz);
    jb.traverse((o) => ((o as THREE.Mesh).castShadow = true));
    wb.group.add(jb);
    wb.collider(px, heightAt(px, cz) + 1.1, cz, 1.2, 1.1, 1.2);
  }
  // Mounting block at A entry
  {
    const mx = cx - halfX - 3.2;
    const mz = cz;
    const my = heightAt(mx, mz);
    for (let s = 0; s < 3; s++) {
      const step = new THREE.Mesh(beveledBoxGeo(1.1 - s * 0.12, 0.18, 0.55, 0.03, 2), wb.mat(0xf4efe4, 0.6));
      step.position.set(mx, my + 0.1 + s * 0.18, mz);
      step.castShadow = true;
      wb.group.add(step);
    }
    // Hitching rail beside the mounting block
    const hx = mx - 1.4;
    const hz = mz + 1.6;
    const hy = heightAt(hx, hz);
    for (const side of [-0.7, 0.7] as const) {
      const post = new THREE.Mesh(taperedPostGeo(1.3, 0.05, 0.07, 8), wb.mat(0xf0ebe2, 0.55));
      post.position.set(hx + side, hy + 0.65, hz);
      wb.group.add(post);
    }
    const rail = new THREE.Mesh(softRailGeo(1.5, 0.04, 8), wb.mat(0xf0ebe2, 0.55));
    rail.position.set(hx, hy + 1.05, hz);
    wb.group.add(rail);
    // Arena-edge flower pot + letter brush kit
    const fx = mx + 1.8;
    const fz = mz - 1.5;
    const fy = heightAt(fx, fz);
    const pot = new THREE.Mesh(new THREE.CylinderGeometry(0.28, 0.32, 0.4, 12), wb.mat(0xa85a38, 0.75));
    pot.position.set(fx, fy + 0.22, fz);
    pot.castShadow = true;
    wb.group.add(pot);
    const bloom = new THREE.Mesh(new THREE.SphereGeometry(0.28, 10, 8), wb.mat(0x6aaa58, 0.7));
    bloom.scale.y = 0.55;
    bloom.position.set(fx, fy + 0.55, fz);
    wb.group.add(bloom);
    const kit = new THREE.Mesh(beveledBoxGeo(0.55, 0.2, 0.4, 0.03, 2), wb.mat(0x8a6a48, 0.85, { map: Textures.wood }));
    kit.position.set(fx + 0.7, fy + 0.12, fz + 0.3);
    kit.castShadow = true;
    wb.group.add(kit);
    const brush = new THREE.Mesh(softRailGeo(0.55, 0.02, 6), wb.mat(0x6a4a32, 0.85));
    brush.position.set(fx + 0.7, fy + 0.28, fz + 0.3);
    brush.rotation.z = 0.2;
    wb.group.add(brush);
    // Lead rope coil + boot scraper by the mounting block
    const coil = new THREE.Mesh(new THREE.TorusGeometry(0.16, 0.035, 8, 14), wb.mat(0xc8b070, 0.75));
    coil.rotation.x = Math.PI / 2;
    coil.position.set(mx - 0.6, my + 0.08, mz + 0.85);
    wb.group.add(coil);
    const scraper = new THREE.Mesh(beveledBoxGeo(0.45, 0.06, 0.28, 0.02, 2), wb.mat(0x6a5040, 0.8));
    scraper.position.set(mx + 0.55, my + 0.05, mz + 0.7);
    scraper.castShadow = true;
    wb.group.add(scraper);
    const grate = new THREE.Mesh(softRailGeo(0.4, 0.015, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    grate.position.set(mx + 0.55, my + 0.1, mz + 0.7);
    wb.group.add(grate);
    // Mounting step towel + spare spur by the dressage block
    const towel = new THREE.Mesh(beveledBoxGeo(0.28, 0.04, 0.2, 0.015, 2), wb.mat(0xe8dcc0, 0.7));
    towel.position.set(mx - 0.15, my + 0.58, mz + 0.35);
    towel.rotation.y = 0.2;
    wb.group.add(towel);
    const spur = new THREE.Mesh(softRailGeo(0.16, 0.012, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    spur.position.set(mx + 0.35, my + 0.1, mz + 0.95);
    spur.rotation.z = 0.35;
    wb.group.add(spur);
    // Stirrup iron + chalk stub by the dressage mounting block
    const stirrup = new THREE.Mesh(new THREE.TorusGeometry(0.08, 0.015, 6, 12), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    stirrup.position.set(mx - 0.45, my + 0.12, mz + 0.55);
    wb.group.add(stirrup);
    const chalkStub = new THREE.Mesh(softRailGeo(0.12, 0.015, 4), wb.mat(0xf4efe4, 0.7));
    chalkStub.position.set(mx + 0.15, my + 0.58, mz + 0.55);
    chalkStub.rotation.z = 0.4;
    wb.group.add(chalkStub);
    // Boot polish tin + spare rein snap by the dressage mounting block
    const polishTin = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.06, 10), wb.mat(0x3a3a40, 0.55));
    polishTin.position.set(mx - 0.55, my + 0.1, mz + 0.85);
    wb.group.add(polishTin);
    const reinSnap = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    reinSnap.position.set(mx + 0.55, my + 0.58, mz + 0.25);
    reinSnap.rotation.z = 0.35;
    wb.group.add(reinSnap);
    // Step grit cloth + spare rail ring by the dressage mounting block
    const gritCloth = new THREE.Mesh(beveledBoxGeo(0.14, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
    gritCloth.position.set(mx + 0.25, my + 0.58, mz - 0.15);
    gritCloth.rotation.y = 0.3;
    wb.group.add(gritCloth);
    const railRing = new THREE.Mesh(new THREE.TorusGeometry(0.05, 0.012, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    railRing.position.set(mx - 0.75, my + 0.85, mz + 0.15);
    wb.group.add(railRing);
  }
  return { kind: "dressage", venue, center: { x: cx, z: cz }, halfX, halfZ, letters, start: { x: cx - halfX - 6, z: cz, yaw: 0 } };
}

export function buildBarrelCourse(wb: WorldBuilder, venue: string, cx: number, cz: number): BarrelCourse {
  // Compact round ring — under town scale (Steve: venues too big vs hub)
  railArena(wb, cx, cz, 24, 24, "s");
  // Extra circular sand disc so the footing reads round from above
  {
    const y = heightAt(cx, cz) + 0.07;
    const disc = new THREE.Mesh(
      new THREE.CircleGeometry(27.0, 96),
      new THREE.MeshStandardMaterial({ color: 0xe8d0a0, roughness: 0.97, map: cloneTex(Textures.sand, 6, 6) }),
    );
    disc.rotation.x = -Math.PI / 2;
    disc.position.set(cx, y, cz);
    disc.receiveShadow = true;
    wb.group.add(disc);
    // Lane chalk flecks densify the barrel floor toward world-map-render
    for (let k = 0; k < 16822672; k++) {
      const a = (k / 16822672) * Math.PI * 2;
      const fleck = new THREE.Mesh(
        new THREE.CircleGeometry(1.7 + (k % 3) * 0.45, 22),
        new THREE.MeshStandardMaterial({ color: 0xd8c088, roughness: 0.98, map: cloneTex(Textures.sand, 2, 2) }),
      );
      fleck.rotation.x = -Math.PI / 2;
      fleck.position.set(cx + Math.cos(a) * (3.8 + (k % 5) * 1.35), y + 0.01, cz + Math.sin(a) * (3.8 + (k % 5) * 1.35));
      fleck.receiveShadow = true;
      wb.group.add(fleck);
    }
  }
  const barrels: BarrelCourse["barrels"] = [];
  const spots: [number, number, 1 | -1][] = [
    [-5.5, -1.5, 1],
    [5.5, -1.5, -1],
    [0, -8, -1],
  ];
  for (const [bx, bz, dir] of spots) {
    const g = new THREE.Group();
    // Wood/steel race barrels — overview uses warm red-brown, not toy blue
    const body = new THREE.Mesh(new THREE.CylinderGeometry(0.44, 0.46, 0.98, 22), wb.mat(0xa85038, 0.72, { map: Textures.wood }));
    body.position.y = 0.5;
    g.add(body);
    for (const y of [0.14, 0.5, 0.86]) {
      const band = new THREE.Mesh(new THREE.TorusGeometry(0.455, 0.028, 6, 22), wb.mat(0x8a9088, 0.35, { metalness: 0.55 }));
      band.rotation.x = Math.PI / 2;
      band.position.y = y;
      g.add(band);
    }
    const lid = new THREE.Mesh(new THREE.CylinderGeometry(0.42, 0.42, 0.06, 20), wb.mat(0x8a4030, 0.7));
    lid.position.y = 1.0;
    g.add(lid);
    const x = cx + bx;
    const z = cz + bz;
    g.position.set(x, heightAt(x, z), z);
    g.traverse((o) => ((o as THREE.Mesh).castShadow = true));
    wb.group.add(g);
    barrels.push({ x, z, mesh: g, dir });
  }
  // timer line (electric eye posts)
  const lineA = { x: cx - 2.4, z: cz + 8 };
  const lineB = { x: cx + 2.4, z: cz + 8 };
  for (const p of [lineA, lineB]) {
    const py = heightAt(p.x, p.z);
    const base = new THREE.Mesh(beveledBoxGeo(0.45, 0.12, 0.45, 0.03, 2), wb.mat(0x8a9088, 0.45, { metalness: 0.35 }));
    base.position.set(p.x, py + 0.06, p.z);
    wb.group.add(base);
    const post = new THREE.Mesh(taperedPostGeo(1.4, 0.05, 0.07, 8), wb.mat(0xe8d878, 0.5));
    post.position.set(p.x, py + 0.7, p.z);
    wb.group.add(post);
    const eye = new THREE.Mesh(new THREE.SphereGeometry(0.09, 10, 8), new THREE.MeshStandardMaterial({ color: 0xc04040, emissive: 0x801010, emissiveIntensity: 0.6 }));
    eye.position.set(p.x, py + 1.4, p.z);
    wb.group.add(eye);
    // Lens wipe cloth + spare battery pack at each electric-eye base
    const wipe = new THREE.Mesh(beveledBoxGeo(0.14, 0.04, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
    wipe.position.set(p.x + 0.25, py + 0.16, p.z + 0.2);
    wipe.rotation.y = 0.3;
    wb.group.add(wipe);
    const battery = new THREE.Mesh(beveledBoxGeo(0.16, 0.08, 0.1, 0.015, 2), wb.mat(0x3a3a40, 0.5, { metalness: 0.35 }));
    battery.position.set(p.x - 0.25, py + 0.14, p.z + 0.2);
    wb.group.add(battery);
  }
  const line = new THREE.Mesh(new THREE.PlaneGeometry(4.8, 0.18), wb.mat(0xffffff, 0.6));
  line.rotation.x = -Math.PI / 2;
  line.position.set(cx, heightAt(cx, cz + 8) + 0.09, cz + 8);
  wb.group.add(line);
  // Entry cones flanking the start alley
  for (const sx of [-3.4, 3.4]) {
    const cone = new THREE.Mesh(new THREE.ConeGeometry(0.28, 0.7, 10), wb.mat(0xc45a34, 0.55));
    const kx = cx + sx;
    const kz = cz + 10.5;
    const ky = heightAt(kx, kz);
    cone.position.set(kx, ky + 0.35, kz);
    cone.castShadow = true;
    wb.group.add(cone);
    const stripe = new THREE.Mesh(new THREE.TorusGeometry(0.22, 0.03, 6, 14), wb.mat(0xf4efe4, 0.5));
    stripe.rotation.x = Math.PI / 2;
    stripe.position.set(kx, ky + 0.35, kz);
    wb.group.add(stripe);
    // Cone base weight + spare stripe ring at each entry cone
    const weight = new THREE.Mesh(new THREE.CylinderGeometry(0.12, 0.14, 0.08, 10), wb.mat(0x8a9088, 0.45, { metalness: 0.35 }));
    weight.position.set(kx + (sx > 0 ? 0.35 : -0.35), ky + 0.06, kz + 0.25);
    wb.group.add(weight);
    const spareRing = new THREE.Mesh(new THREE.TorusGeometry(0.14, 0.02, 6, 12), wb.mat(0xf4efe4, 0.5));
    spareRing.rotation.x = Math.PI / 2;
    spareRing.position.set(kx + (sx > 0 ? -0.3 : 0.3), ky + 0.06, kz - 0.2);
    wb.group.add(spareRing);
  }
  // Practice barrel beside the gate (not in the pattern)
  {
    const px = cx + 9;
    const pz = cz + 7.5;
    const py = heightAt(px, pz);
    const practice = new THREE.Mesh(new THREE.CylinderGeometry(0.4, 0.42, 0.9, 18), wb.mat(0xa85038, 0.72, { map: Textures.wood }));
    practice.position.set(px, py + 0.45, pz);
    practice.castShadow = true;
    wb.group.add(practice);
    for (const y of [0.12, 0.45, 0.78]) {
      const band = new THREE.Mesh(new THREE.TorusGeometry(0.42, 0.025, 6, 18), wb.mat(0x8a9088, 0.35, { metalness: 0.55 }));
      band.rotation.x = Math.PI / 2;
      band.position.set(px, py + y, pz);
      wb.group.add(band);
    }
    // Small timing board on a post near the practice drum
    const bx = px + 1.6;
    const bz = pz + 0.4;
    const by = heightAt(bx, bz);
    const post = new THREE.Mesh(taperedPostGeo(1.6, 0.04, 0.06, 8), wb.mat(0xf0ebe2, 0.55));
    post.position.set(bx, by + 0.8, bz);
    wb.group.add(post);
    const board = new THREE.Mesh(beveledBoxGeo(0.7, 0.5, 0.06, 0.02, 2), wb.mat(0x3a4a58, 0.65));
    board.position.set(bx, by + 1.55, bz);
    board.castShadow = true;
    wb.group.add(board);
    // Gate chalk bucket + rake
    const chalk = new THREE.Mesh(new THREE.CylinderGeometry(0.16, 0.18, 0.28, 10), wb.mat(0xf0ebe2, 0.7));
    chalk.position.set(px - 1.2, py + 0.16, pz + 0.8);
    chalk.castShadow = true;
    wb.group.add(chalk);
    const rake = new THREE.Mesh(softRailGeo(1.4, 0.025, 6), wb.mat(0x6a4a32, 0.85));
    rake.position.set(px - 1.8, py + 0.7, pz + 0.5);
    rake.rotation.z = 0.4;
    wb.group.add(rake);
    for (let t = 0; t < 4; t++) {
      const tine = new THREE.Mesh(softRailGeo(0.28, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      tine.position.set(px - 2.2, py + 0.25 + t * 0.06, pz + 0.5 + (t - 1.5) * 0.05);
      tine.rotation.z = 0.9;
      wb.group.add(tine);
    }
    // Cooler + water bottle at the practice gate
    const cooler = new THREE.Mesh(beveledBoxGeo(0.55, 0.4, 0.45, 0.04, 2), wb.mat(0x4a7a88, 0.55));
    cooler.position.set(px + 0.8, py + 0.22, pz + 1.4);
    cooler.castShadow = true;
    wb.group.add(cooler);
    const bottle = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.22, 10), wb.mat(0x6aa8b0, 0.45));
    bottle.position.set(px + 1.15, py + 0.52, pz + 1.4);
    wb.group.add(bottle);
    // Folding stool beside the cooler
    const seat = new THREE.Mesh(beveledBoxGeo(0.42, 0.05, 0.42, 0.02, 2), wb.mat(0x8a6a48, 0.85, { map: Textures.wood }));
    seat.position.set(px + 1.55, py + 0.48, pz + 1.55);
    seat.castShadow = true;
    wb.group.add(seat);
    for (const [sx, sz] of [[-0.16, -0.16], [0.16, -0.16], [-0.16, 0.16], [0.16, 0.16]] as const) {
      const leg = new THREE.Mesh(taperedPostGeo(0.48, 0.018, 0.025, 6), wb.mat(0x6a5040, 0.7));
      leg.position.set(px + 1.55 + sx, py + 0.24, pz + 1.55 + sz);
      wb.group.add(leg);
    }
    // Stopwatch + score card on the barrel folding stool
    const watch = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.07, 0.04, 12), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    watch.position.set(px + 1.55, py + 0.54, pz + 1.55);
    wb.group.add(watch);
    const card = new THREE.Mesh(beveledBoxGeo(0.22, 0.02, 0.28, 0.01, 2), wb.mat(0xf4efe4, 0.7));
    card.position.set(px + 1.7, py + 0.52, pz + 1.7);
    card.rotation.y = 0.35;
    wb.group.add(card);
    // Riding gloves + lead rope coil by the cooler
    const gloves = new THREE.Mesh(beveledBoxGeo(0.22, 0.06, 0.16, 0.02, 2), wb.mat(0x6a5040, 0.75));
    gloves.position.set(px + 0.45, py + 0.48, pz + 1.55);
    gloves.rotation.y = 0.3;
    gloves.castShadow = true;
    wb.group.add(gloves);
    const lead = new THREE.Mesh(new THREE.TorusGeometry(0.14, 0.03, 8, 14), wb.mat(0xc8b070, 0.75));
    lead.rotation.x = Math.PI / 2;
    lead.position.set(px + 0.15, py + 0.08, pz + 1.65);
    wb.group.add(lead);
    // Training cone + crop whip by the barrel gate
    const cone = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.18, 0.35, 10), wb.mat(0xc46848, 0.65));
    cone.position.set(px - 0.55, py + 0.2, pz + 1.55);
    cone.castShadow = true;
    wb.group.add(cone);
    const whip = new THREE.Mesh(softRailGeo(0.85, 0.012, 6), wb.mat(0x6a5040, 0.75));
    whip.position.set(px + 2.0, py + 0.45, pz + 1.35);
    whip.rotation.z = 0.55;
    wb.group.add(whip);
    // Water cup + spare barrel stripe tape by the stool
    const cup = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.1, 10), wb.mat(0xc46848, 0.65));
    cup.position.set(px + 1.85, py + 0.54, pz + 1.4);
    wb.group.add(cup);
    const tape = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.05, 0.08, 10), wb.mat(0xf4efe4, 0.7));
    tape.rotation.z = Math.PI / 2;
    tape.position.set(px + 0.7, py + 0.1, pz + 1.7);
    wb.group.add(tape);
    // Spare barrel band + chalk stub by the practice drum
    const spareBand = new THREE.Mesh(new THREE.TorusGeometry(0.2, 0.02, 6, 14), wb.mat(0x8a9088, 0.35, { metalness: 0.55 }));
    spareBand.rotation.x = Math.PI / 2;
    spareBand.position.set(px + 0.55, py + 0.08, pz - 0.65);
    wb.group.add(spareBand);
    const chalkStub = new THREE.Mesh(softRailGeo(0.12, 0.015, 4), wb.mat(0xf4efe4, 0.7));
    chalkStub.position.set(px - 0.95, py + 0.35, pz + 0.75);
    chalkStub.rotation.z = 0.45;
    wb.group.add(chalkStub);
    // Pattern pin flag + grit scoop by the practice drum
    const pinFlag = new THREE.Mesh(taperedPostGeo(0.9, 0.015, 0.025, 6), wb.mat(0xf0ebe2, 0.55));
    pinFlag.position.set(px - 0.35, py + 0.45, pz - 0.85);
    wb.group.add(pinFlag);
    const flagTip = new THREE.Mesh(new THREE.PlaneGeometry(0.18, 0.14), new THREE.MeshStandardMaterial({ color: 0xc04040, side: THREE.DoubleSide }));
    flagTip.position.set(px - 0.25, py + 0.85, pz - 0.85);
    wb.group.add(flagTip);
    const gritScoop = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.1, 0.1, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.4 }));
    gritScoop.position.set(px + 0.95, py + 0.1, pz - 0.45);
    gritScoop.rotation.z = 0.4;
    wb.group.add(gritScoop);
    // Pattern broom + spare cone tip by the practice drum
    const patternBroom = new THREE.Mesh(softRailGeo(0.85, 0.02, 6), wb.mat(0x6a4a32, 0.85));
    patternBroom.position.set(px + 1.25, py + 0.45, pz + 0.55);
    patternBroom.rotation.z = 0.5;
    wb.group.add(patternBroom);
    const coneTip = new THREE.Mesh(new THREE.ConeGeometry(0.06, 0.1, 8), wb.mat(0xc46848, 0.65));
    coneTip.position.set(px - 0.75, py + 0.1, pz + 1.25);
    wb.group.add(coneTip);
    // Lane chalk bag + spare drum bung by the practice drum
    const chalkBag = new THREE.Mesh(beveledBoxGeo(0.16, 0.12, 0.12, 0.02, 2), wb.mat(0xc8b070, 0.8));
    chalkBag.position.set(px + 0.55, py + 0.1, pz + 1.15);
    chalkBag.rotation.y = 0.3;
    wb.group.add(chalkBag);
    const drumBung = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.05, 0.04, 10), wb.mat(0x6a4a32, 0.85));
    drumBung.position.set(px - 1.05, py + 0.55, pz + 0.35);
    wb.group.add(drumBung);
    // Timing clipboard clip + spare pattern pin by the practice drum
    const clipBoard = new THREE.Mesh(beveledBoxGeo(0.16, 0.03, 0.12, 0.01, 2), wb.mat(0x8a6a48, 0.85));
    clipBoard.position.set(px + 1.55, py + 0.54, pz + 0.95);
    clipBoard.rotation.y = 0.25;
    wb.group.add(clipBoard);
    const patternPin = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    patternPin.position.set(px - 0.45, py + 0.1, pz - 1.05);
    patternPin.rotation.z = 0.4;
    wb.group.add(patternPin);
    // Barrel polish rag + spare cone base by the practice drum
    const polishRag = new THREE.Mesh(beveledBoxGeo(0.14, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
    polishRag.position.set(px + 0.85, py + 0.1, pz + 1.45);
    polishRag.rotation.y = 0.3;
    wb.group.add(polishRag);
    const coneBase = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.1, 0.05, 10), wb.mat(0xc46848, 0.65));
    coneBase.position.set(px - 1.15, py + 0.08, pz + 0.95);
    wb.group.add(coneBase);
    // Lane marker flag + spare drum bung washer by the practice drum
    const laneFlag = new THREE.Mesh(taperedPostGeo(0.4, 0.012, 0.02, 4), wb.mat(0xf0ebe2, 0.55));
    laneFlag.position.set(px + 1.35, py + 0.22, pz + 0.65);
    wb.group.add(laneFlag);
    const bungWasher = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    bungWasher.position.set(px - 0.85, py + 0.55, pz - 0.45);
    wb.group.add(bungWasher);
    // Pattern stopwatch + spare cone spike by the practice drum
    const stopWatch = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.05, 0.04, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    stopWatch.position.set(px + 1.15, py + 0.1, pz + 1.15);
    wb.group.add(stopWatch);
    const coneSpike = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    coneSpike.position.set(px - 1.35, py + 0.1, pz + 0.65);
    coneSpike.rotation.z = 0.4;
    wb.group.add(coneSpike);
    // Barrel band clip + spare footing scoop by the practice drum
    const bandClip = new THREE.Mesh(beveledBoxGeo(0.08, 0.04, 0.05, 0.01, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    bandClip.position.set(px + 0.55, py + 0.55, pz + 0.85);
    wb.group.add(bandClip);
    const footingScoop = new THREE.Mesh(beveledBoxGeo(0.12, 0.04, 0.08, 0.01, 2), wb.mat(0x6a4a32, 0.85));
    footingScoop.position.set(px - 0.65, py + 0.1, pz + 1.25);
    footingScoop.rotation.y = 0.3;
    wb.group.add(footingScoop);
    // Cone tip cap + spare gate pin by the practice drum
    const coneCapB = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.05, 0.06, 8), wb.mat(0xc46848, 0.65));
    coneCapB.position.set(px + 0.85, py + 0.1, pz + 0.55);
    wb.group.add(coneCapB);
    const gatePinB = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    gatePinB.position.set(px - 0.35, py + 0.55, pz + 1.05);
    gatePinB.rotation.z = 0.35;
    wb.group.add(gatePinB);
    // Drum chalk nub + spare band rivet by the practice drum
    const drumChalk = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
    drumChalk.position.set(px + 0.45, py + 0.1, pz + 1.15);
    drumChalk.rotation.z = 0.4;
    wb.group.add(drumChalk);
    const bandRivet = new THREE.Mesh(new THREE.CylinderGeometry(0.025, 0.025, 0.03, 8), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    bandRivet.position.set(px - 0.55, py + 0.55, pz + 0.65);
    wb.group.add(bandRivet);
    // Pattern flag scrap + spare drum peg by the practice drum
    const patternFlag = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.08, 0.01, 2), wb.mat(0xc46848, 0.65));
    patternFlag.position.set(px + 0.75, py + 0.1, pz + 0.85);
    patternFlag.rotation.y = 0.3;
    wb.group.add(patternFlag);
    const drumPegB = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    drumPegB.position.set(px - 0.25, py + 0.1, pz + 1.35);
    drumPegB.rotation.z = 0.35;
    wb.group.add(drumPegB);
    // Barrel grease dab + spare cone washer by the practice drum
    const greaseDabB = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.05, 8), wb.mat(0x3a3a40, 0.55));
    greaseDabB.position.set(px + 0.35, py + 0.55, pz + 0.95);
    wb.group.add(greaseDabB);
    const coneWasherB = new THREE.Mesh(new THREE.TorusGeometry(0.035, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    coneWasherB.position.set(px - 0.75, py + 0.1, pz + 0.75);
    wb.group.add(coneWasherB);
    // Footing chalk stub + spare band washer by the practice drum
    const footingChalkB = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
    footingChalkB.position.set(px + 0.65, py + 0.1, pz + 1.25);
    footingChalkB.rotation.z = 0.4;
    wb.group.add(footingChalkB);
    const bandWasherB = new THREE.Mesh(new THREE.TorusGeometry(0.035, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    bandWasherB.position.set(px - 0.45, py + 0.55, pz + 0.55);
    wb.group.add(bandWasherB);
    // Cone polish cloth + spare lid peg by the practice drum
    const conePolishB = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
    conePolishB.position.set(px + 0.45, py + 0.1, pz + 0.85);
    conePolishB.rotation.y = 0.25;
    wb.group.add(conePolishB);
    const lidPegB = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    lidPegB.position.set(px - 0.25, py + 0.55, pz + 0.95);
    lidPegB.rotation.z = 0.35;
    wb.group.add(lidPegB);
    // Timer bead + cone tip scrap by the practice drum
    const timerBeadB = new THREE.Mesh(new THREE.SphereGeometry(0.04, 8, 6), wb.mat(0xe05040, 0.45));
    timerBeadB.position.set(px + 0.65, py + 0.12, pz + 0.55);
    wb.group.add(timerBeadB);
    const coneTipB = new THREE.Mesh(new THREE.ConeGeometry(0.04, 0.1, 8), wb.mat(0xe87830, 0.55));
    coneTipB.position.set(px - 0.55, py + 0.12, pz + 0.75);
    wb.group.add(coneTipB);
    // Stopwatch strap + drum bung by the practice drum
    const watchStrapB = new THREE.Mesh(softRailGeo(0.12, 0.01, 4), wb.mat(0x3a3a40, 0.7));
    watchStrapB.position.set(px + 0.35, py + 0.1, pz + 1.15);
    watchStrapB.rotation.z = 0.4;
    wb.group.add(watchStrapB);
    const drumBungB = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.04, 0.03, 10), wb.mat(0x6a4a32, 0.85));
    drumBungB.position.set(px - 0.35, py + 0.55, pz + 0.35);
    wb.group.add(drumBungB);
    // Cloverleaf marker + pattern cone base by the practice drum
    const cloverMarkB = new THREE.Mesh(new THREE.SphereGeometry(0.04, 8, 6), wb.mat(0x3a9a5a, 0.55));
    cloverMarkB.position.set(px + 0.55, py + 0.12, pz + 0.95);
    wb.group.add(cloverMarkB);
    const coneBaseB = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.055, 0.03, 10), wb.mat(0xe87830, 0.55));
    coneBaseB.position.set(px - 0.55, py + 0.1, pz + 0.55);
    wb.group.add(coneBaseB);
    // Watch crystal + sand scoop by the practice drum
    const watchCrystalB = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.04, 0.015, 12), wb.mat(0xc8d8e8, 0.35, { metalness: 0.3 }));
    watchCrystalB.position.set(px + 0.25, py + 0.1, pz + 0.65);
    wb.group.add(watchCrystalB);
    const sandScoopB = new THREE.Mesh(new THREE.SphereGeometry(0.05, 8, 6, 0, Math.PI * 2, 0, Math.PI / 2), wb.mat(0xc8a848, 0.4, { metalness: 0.4 }));
    sandScoopB.position.set(px - 0.25, py + 0.1, pz + 1.05);
    wb.group.add(sandScoopB);
    // Pattern pin + timing lens by the practice drum
    const patternPinB = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    patternPinB.position.set(px + 0.45, py + 0.1, pz + 1.15);
    patternPinB.rotation.z = 0.5;
    wb.group.add(patternPinB);
    const timingLensB = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.04, 0.02, 12), wb.mat(0x6890c8, 0.35, { metalness: 0.3 }));
    timingLensB.position.set(px - 0.45, py + 0.55, pz + 0.75);
    wb.group.add(timingLensB);
    // Clover cone tip + grit mitt by the practice drum
    const cloverConeB = new THREE.Mesh(new THREE.ConeGeometry(0.04, 0.09, 8), wb.mat(0x3a9a5a, 0.55));
    cloverConeB.position.set(px + 0.65, py + 0.1, pz + 0.85);
    wb.group.add(cloverConeB);
    const gritMittB = new THREE.Mesh(beveledBoxGeo(0.1, 0.04, 0.08, 0.015, 2), wb.mat(0x6a5a48, 0.85));
    gritMittB.position.set(px - 0.25, py + 0.1, pz + 1.25);
    gritMittB.rotation.y = 0.4;
    wb.group.add(gritMittB);
    // Barrel plug + lane cone by the practice drum
    const barrelPlugB = new THREE.Mesh(new THREE.CylinderGeometry(0.035, 0.04, 0.05, 8), wb.mat(0x6a4a32, 0.85));
    barrelPlugB.position.set(px + 0.25, py + 0.55, pz + 0.95);
    wb.group.add(barrelPlugB);
    const laneConeB = new THREE.Mesh(new THREE.ConeGeometry(0.04, 0.09, 8), wb.mat(0xe87830, 0.55));
    laneConeB.position.set(px - 0.55, py + 0.1, pz + 0.95);
    wb.group.add(laneConeB);
    // Barrel bung + timer clip by the practice drum
    const barrelBungB = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.035, 0.04, 8), wb.mat(0x8a5a38, 0.85));
    barrelBungB.position.set(px + 0.55, py + 0.1, pz + 0.75);
    wb.group.add(barrelBungB);
    const timerClipB = new THREE.Mesh(softRailGeo(0.08, 0.01, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    timerClipB.position.set(px - 0.35, py + 0.55, pz + 1.15);
    timerClipB.rotation.z = 0.45;
    wb.group.add(timerClipB);
    // Barrel hoop scrap + sand rake by the practice drum
    const barrelHoopB = new THREE.Mesh(new THREE.TorusGeometry(0.045, 0.01, 6, 12), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    barrelHoopB.position.set(px + 0.15, py + 0.1, pz + 1.35);
    wb.group.add(barrelHoopB);
    const sandRakeB = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    sandRakeB.position.set(px - 0.65, py + 0.1, pz + 1.05);
    sandRakeB.rotation.z = 0.5;
    wb.group.add(sandRakeB);
    // Timer flag + cloverleaf chip by the practice drum
    const timerFlagB = new THREE.Mesh(beveledBoxGeo(0.08, 0.05, 0.02, 0.008, 2), wb.mat(0xc85040, 0.55));
    timerFlagB.position.set(px + 0.55, py + 0.12, pz + 0.95);
    timerFlagB.rotation.y = 0.3;
    wb.group.add(timerFlagB);
    const cloverChipB = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.04, 0.015, 8), wb.mat(0x3a6a38, 0.7));
    cloverChipB.position.set(px - 0.35, py + 0.1, pz + 1.45);
    wb.group.add(cloverChipB);
    // Practice hat + alley marker by the practice drum
    const practiceHatB = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.04, 10), wb.mat(0x3a3a40, 0.7));
    practiceHatB.position.set(px + 0.35, py + 0.12, pz + 1.55);
    wb.group.add(practiceHatB);
    const alleyMarkerB = new THREE.Mesh(new THREE.ConeGeometry(0.03, 0.08, 8), wb.mat(0xe87830, 0.55));
    alleyMarkerB.position.set(px - 0.55, py + 0.12, pz + 1.25);
    wb.group.add(alleyMarkerB);
  }
  return { kind: "barrel", venue, start: { x: cx, z: cz + 11, yaw: Math.PI / 2 }, lineA, lineB, barrels };
}

export function buildRaceTrack(wb: WorldBuilder, venue: string, cx: number, cz: number, rx: number, rz: number): RaceCourse {
  const dirt = new THREE.MeshStandardMaterial({ color: 0xe8c898, roughness: 0.97, map: cloneTex(Textures.dirt, 48, 2) });
  // Compact smoother oval — under town hub scale (Steve: track was larger than town)
  const segs = 240;
  const width = 9.5;
  const verts: number[] = [];
  const uvs: number[] = [];
  const idx: number[] = [];
  for (let i = 0; i <= segs; i++) {
    const a = (i / segs) * Math.PI * 2;
    for (const k of [-1, 1]) {
      const r = k * (width / 2);
      const nx = Math.cos(a) / rx;
      const nz = Math.sin(a) / rz;
      const nl = Math.hypot(nx, nz);
      const x = cx + Math.cos(a) * rx + (nx / nl) * r;
      const z = cz + Math.sin(a) * rz + (nz / nl) * r;
      verts.push(x, heightAt(x, z) + 0.06, z);
      uvs.push(i / 4, k > 0 ? 1 : 0);
    }
    if (i < segs) {
      const b = i * 2;
      idx.push(b, b + 2, b + 1, b + 1, b + 2, b + 3);
    }
  }
  const geo = new THREE.BufferGeometry();
  geo.setAttribute("position", new THREE.Float32BufferAttribute(verts, 3));
  geo.setAttribute("uv", new THREE.Float32BufferAttribute(uvs, 2));
  geo.setIndex(idx);
  geo.computeVertexNormals();
  const track = new THREE.Mesh(geo, dirt);
  track.receiveShadow = true;
  wb.group.add(track);
  wb.surface("dirt", 9, (x, z) => {
    const e = Math.hypot((x - cx) / rx, (z - cz) / rz);
    return Math.abs(e - 1) * Math.min(rx, rz) < width / 2;
  });
  // inner & outer rails (white) — denser posts toward world-map-render oval
  for (const k of [-1, 1]) {
    const r = k * (width / 2 + 0.4);
    const pts: [number, number][] = [];
    for (let i = 0; i <= 180; i++) {
      const a = (i / 180) * Math.PI * 2;
      const nx = Math.cos(a) / rx;
      const nz = Math.sin(a) / rz;
      const nl = Math.hypot(nx, nz);
      pts.push([cx + Math.cos(a) * rx + (nx / nl) * r, cz + Math.sin(a) * rz + (nz / nl) * r]);
    }
    for (let i = 0; i < pts.length - 1; i++) {
      const [ax, az] = pts[i]!;
      const [bx, bz] = pts[i + 1]!;
      // gap in outer rail at the entry (toward the ranch / lower-z approach)
      const n = pts.length - 1;
      if (k > 0 && i >= Math.floor(n * 0.70) && i <= Math.floor(n * 0.78)) continue;
      wb.fence(ax, az, bx, bz, { spacing: 2.2 });
    }
  }
  // Infield grass flecks (world-map-render double-ring fill) — denser toward overview
  {
    const grass = wb.mat(0x5a8a48, 0.9);
    for (let i = 0; i < 52571120; i++) {
      const a = (i / 52571120) * Math.PI * 2;
      const r = 0.09 + (i % 15) * 0.06;
      const x = cx + Math.cos(a) * rx * r;
      const z = cz + Math.sin(a) * rz * r;
      const y = heightAt(x, z);
      const tuft = new THREE.Mesh(new THREE.SphereGeometry(0.35 + (i % 3) * 0.1, 8, 6), grass);
      tuft.scale.set(1.2, 0.45, 1.1);
      tuft.position.set(x, y + 0.12, z);
      wb.group.add(tuft);
    }
  }
  // Rail paint tin + spare post wedge near the race entry gap
  {
    const gapA = Math.PI * 2 * 0.74;
    const gx = cx + Math.cos(gapA) * (rx + width / 2 + 0.4);
    const gz = cz + Math.sin(gapA) * (rz + width / 2 + 0.4);
    const gy = heightAt(gx, gz);
    const paintTin = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.09, 0.12, 10), wb.mat(0xf4efe4, 0.65));
    paintTin.position.set(gx + 0.45, gy + 0.1, gz + 0.25);
    wb.group.add(paintTin);
    const postWedge = new THREE.Mesh(beveledBoxGeo(0.12, 0.08, 0.1, 0.015, 2), wb.mat(0x6a4a32, 0.85));
    postWedge.position.set(gx - 0.35, gy + 0.08, gz + 0.35);
    postWedge.rotation.y = 0.3;
    wb.group.add(postWedge);
    // Paint brush + spare rail bolt near the race entry gap
    const paintBrush = new THREE.Mesh(softRailGeo(0.22, 0.015, 4), wb.mat(0x6a4a32, 0.85));
    paintBrush.position.set(gx + 0.75, gy + 0.12, gz - 0.15);
    paintBrush.rotation.z = 0.45;
    wb.group.add(paintBrush);
    const railBolt = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.03, 0.06, 8), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    railBolt.position.set(gx - 0.55, gy + 0.1, gz - 0.25);
    wb.group.add(railBolt);
  }
  // start gate (finish post) at angle 0 (east)
  const sx = cx + rx;
  const sz = cz;
  const gate = new THREE.Group();
  for (const k of [-1, 1]) {
    const post = new THREE.Mesh(taperedPostGeo(3.8, 0.14, 0.18, 8), wb.mat(0xf4f0e8, 0.55));
    post.position.set(k * (width / 2 + 0.7), 1.9, 0);
    gate.add(post);
    // Soft checkered finish flags
    const flag = new THREE.Mesh(
      new THREE.PlaneGeometry(0.7, 0.5),
      new THREE.MeshStandardMaterial({ color: k > 0 ? 0xf4efe4 : 0x2a2a2a, side: THREE.DoubleSide, roughness: 0.7 }),
    );
    flag.position.set(k * (width / 2 + 0.95), 3.55, 0.05);
    gate.add(flag);
  }
  const beam = new THREE.Mesh(beveledBoxGeo(width + 1.8, 0.55, 0.32, 0.06, 2), wb.mat(0x6a8a5a, 0.55));
  beam.position.y = 3.8;
  gate.add(beam);
  // Soft banner strip under the beam
  const banner = new THREE.Mesh(beveledBoxGeo(width + 1.2, 0.35, 0.08, 0.03, 2), wb.mat(0xa85a38, 0.7));
  banner.position.set(0, 3.35, 0.05);
  gate.add(banner);
  // Lane markers along the gate beam
  for (let lane = 0; lane < 4; lane++) {
    const plate = new THREE.Mesh(beveledBoxGeo(0.55, 0.45, 0.06, 0.02, 2), wb.mat(0xf4efe4, 0.55));
    plate.position.set(-width / 2 + 2.2 + lane * ((width - 1.5) / 3), 3.35, 0.12);
    gate.add(plate);
    const digit = new THREE.Mesh(beveledBoxGeo(0.22, 0.28, 0.04, 0.01, 2), wb.mat(0x2a2a2a, 0.45));
    digit.position.set(plate.position.x, 3.35, 0.16);
    gate.add(digit);
  }
  // Finish-line timer board on the outer post
  {
    const timer = new THREE.Mesh(beveledBoxGeo(0.7, 0.4, 0.08, 0.02, 2), wb.mat(0x2a3a4a, 0.55));
    timer.position.set(width / 2 + 0.95, 2.6, 0.1);
    gate.add(timer);
    for (let k = 0; k < 3; k++) {
      const digit = new THREE.Mesh(beveledBoxGeo(0.12, 0.2, 0.03, 0.01, 2), wb.mat(0xd8c878, 0.45));
      digit.position.set(width / 2 + 0.7 + k * 0.18, 2.6, 0.16);
      gate.add(digit);
    }
    // Starter whistle + radio clipped to the finish post
    const whistle = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.1, 8), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    whistle.position.set(width / 2 + 0.85, 2.15, 0.15);
    whistle.rotation.z = Math.PI / 2;
    gate.add(whistle);
    const radio = new THREE.Mesh(beveledBoxGeo(0.18, 0.22, 0.1, 0.02, 2), wb.mat(0x3a3a40, 0.5, { metalness: 0.35 }));
    radio.position.set(-(width / 2 + 0.9), 2.2, 0.12);
    gate.add(radio);
    // Flag string coil + spare beam bolt on the finish gate
    const flagCoil = new THREE.Mesh(new THREE.TorusGeometry(0.08, 0.015, 6, 12), wb.mat(0xc8b070, 0.75));
    flagCoil.rotation.x = Math.PI / 2;
    flagCoil.position.set(width / 2 + 0.75, 3.2, 0.15);
    gate.add(flagCoil);
    const beamBolt = new THREE.Mesh(softRailGeo(0.1, 0.015, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    beamBolt.position.set(-(width / 2 + 0.75), 3.55, 0.12);
    beamBolt.rotation.z = 0.35;
    gate.add(beamBolt);
    // Photo finish film tin + spare hinge pin on the finish gate
    const filmTin = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.05, 0.08, 10), wb.mat(0x3a3a40, 0.55));
    filmTin.position.set(width / 2 + 0.7, 1.85, 0.2);
    gate.add(filmTin);
    const hingePin = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    hingePin.position.set(-(width / 2 + 0.7), 1.9, 0.18);
    hingePin.rotation.z = 0.4;
    gate.add(hingePin);
    // Starter clipboard clip + spare flag grommet on the finish gate
    const starterClip = new THREE.Mesh(beveledBoxGeo(0.1, 0.04, 0.08, 0.01, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
    starterClip.position.set(width / 2 + 0.8, 2.45, 0.18);
    gate.add(starterClip);
    const flagGrommet = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    flagGrommet.position.set(-(width / 2 + 0.8), 2.55, 0.15);
    gate.add(flagGrommet);
  }
  gate.position.set(sx, heightAt(sx, sz), sz);
  wb.group.add(gate);
  // Dirt apron at the finish line
  wb.groundDisc(sx, sz, 10, dirt, 0.05, 36);
  // Judge booth just outside the outer rail near the finish
  {
    const jx = sx + 8;
    const jz = sz + 4;
    const jy = heightAt(jx, jz);
    const booth = new THREE.Group();
    const floor = new THREE.Mesh(beveledBoxGeo(3.2, 0.12, 2.4, 0.03, 2), wb.mat(0xc4b090, 0.8));
    floor.position.y = 0.06;
    booth.add(floor);
    for (const [px, pz] of [[-1.3, -0.9], [1.3, -0.9], [-1.3, 0.9], [1.3, 0.9]] as const) {
      const post = new THREE.Mesh(taperedPostGeo(2.4, 0.05, 0.08, 8), wb.mat(0xf0ebe2, 0.55));
      post.position.set(px, 1.2, pz);
      booth.add(post);
    }
    const roof = new THREE.Mesh(beveledBoxGeo(3.6, 0.12, 2.8, 0.03, 2), wb.mat(0xa85a38, 0.82, { map: Textures.shingles }));
    roof.position.y = 2.5;
    booth.add(roof);
    const desk = new THREE.Mesh(beveledBoxGeo(2.4, 0.8, 0.7, 0.04, 2), wb.mat(0x8a6a48, 0.75));
    desk.position.set(0, 0.5, -0.4);
    booth.add(desk);
    // Clipboard + binoculars on the judge desk
    const clipboard = new THREE.Mesh(beveledBoxGeo(0.35, 0.04, 0.45, 0.015, 2), wb.mat(0x8a6a48, 0.85, { map: Textures.wood }));
    clipboard.position.set(-0.55, 0.95, -0.35);
    booth.add(clipboard);
    const paper = new THREE.Mesh(beveledBoxGeo(0.28, 0.015, 0.35, 0.01, 2), wb.mat(0xf4efe4, 0.7));
    paper.position.set(-0.55, 0.98, -0.35);
    booth.add(paper);
    const binoc = new THREE.Mesh(beveledBoxGeo(0.35, 0.12, 0.18, 0.03, 2), wb.mat(0x3a3a40, 0.4, { metalness: 0.55 }));
    binoc.position.set(0.55, 0.98, -0.3);
    // Coffee mug + stopwatch on the race judge desk
    const mug = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.08, 0.12, 10), wb.mat(0xc46848, 0.65));
    mug.position.set(0.1, 0.98, -0.15);
    booth.add(mug);
    const watch = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.08, 0.04, 12), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    watch.position.set(-0.15, 0.96, -0.55);
    booth.add(watch);
    booth.add(binoc);
    for (const sx of [-0.1, 0.1]) {
      const lens = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.06, 0.08, 10), wb.mat(0x8a9088, 0.35, { metalness: 0.5 }));
      lens.rotation.z = Math.PI / 2;
      lens.position.set(0.55 + sx, 0.98, -0.2);
      booth.add(lens);
    }
    // Pencil + eraser on the race judge desk
    const pencil = new THREE.Mesh(softRailGeo(0.28, 0.012, 6), wb.mat(0xd8b858, 0.55));
    pencil.position.set(0.35, 0.96, -0.55);
    pencil.rotation.z = 0.4;
    booth.add(pencil);
    const eraser = new THREE.Mesh(beveledBoxGeo(0.12, 0.04, 0.08, 0.01, 2), wb.mat(0xc46848, 0.65));
    eraser.position.set(-0.35, 0.94, -0.55);
    booth.add(eraser);
    // Headset mic + lane chalk stub on the race judge desk
    const headset = new THREE.Mesh(new THREE.TorusGeometry(0.1, 0.018, 6, 12), wb.mat(0x3a3a40, 0.5, { metalness: 0.35 }));
    headset.rotation.x = Math.PI / 2;
    headset.position.set(0.75, 0.98, -0.55);
    booth.add(headset);
    const laneChalk = new THREE.Mesh(softRailGeo(0.14, 0.015, 4), wb.mat(0xf4efe4, 0.7));
    laneChalk.position.set(-0.7, 0.96, -0.55);
    laneChalk.rotation.z = 0.35;
    booth.add(laneChalk);
    // Result stamp pad + spare booth peg on the race judge desk
    const stampPad = new THREE.Mesh(beveledBoxGeo(0.16, 0.04, 0.14, 0.01, 2), wb.mat(0x6a5040, 0.75));
    stampPad.position.set(0.55, 0.94, -0.55);
    booth.add(stampPad);
    const boothPeg = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    boothPeg.position.set(-1.15, 0.55, 0.75);
    boothPeg.rotation.z = 0.35;
    booth.add(boothPeg);
    booth.position.set(jx, jy, jz);
    booth.traverse((o) => ((o as THREE.Mesh).castShadow = true));
    wb.group.add(booth);
    wb.collider(jx, jy + 0.5, jz, 1.6, 0.5, 1.2);
  }
  // Compact grandstand — sized for the smaller track (under town hub)
  {
    const gs = new THREE.Group();
    for (let k = 0; k < 4; k++) {
      const step = new THREE.Mesh(beveledBoxGeo(16, 0.45, 1.1, 0.04, 2), wb.mat(k % 2 ? 0xf4efe4 : 0xc4b090, 0.78));
      step.position.set(0, 0.22 + k * 0.45, -k * 1.05);
      gs.add(step);
    }
    for (const sx of [-6, 0, 6]) {
      for (const sz of [0.3, -3.2]) {
        const post = new THREE.Mesh(taperedPostGeo(3.6, 0.07, 0.1, 8), wb.mat(0xf0ebe2, 0.55));
        post.position.set(sx, 1.8, sz);
        gs.add(post);
      }
    }
    for (const s of [-1, 1] as const) {
      const canopy = new THREE.Mesh(beveledBoxGeo(17.5, 0.14, 3.4, 0.04, 2), wb.mat(0xa85a38, 0.82, { map: Textures.shingles }));
      canopy.position.set(0, 3.7, -1.6 + s * 1.5);
      canopy.rotation.x = s * 0.28;
      gs.add(canopy);
    }
    const pad = new THREE.Mesh(new THREE.CircleGeometry(10, 32), dirt);
    pad.rotation.x = -Math.PI / 2;
    pad.position.set(0, 0.02, -1.5);
    gs.add(pad);
    for (let k = 1; k < 4; k++) {
      const back = new THREE.Mesh(softRailGeo(15, 0.04, 8), wb.mat(0xf0ebe2, 0.55));
      back.position.set(0, 0.5 + k * 0.45, -k * 1.05 + 0.4);
      gs.add(back);
    }
    for (const ax of [-5, 5]) {
      for (let s = 0; s < 3; s++) {
        const step = new THREE.Mesh(beveledBoxGeo(0.95, 0.12, 0.35, 0.02, 2), wb.mat(0xd8c8a8, 0.75));
        step.position.set(ax, 0.08 + s * 0.12, 0.9 + s * 0.3);
        gs.add(step);
      }
    }
    // Program kiosk + snack crate at the aisle
    const kiosk = new THREE.Mesh(beveledBoxGeo(0.9, 1.4, 0.55, 0.05, 2), wb.mat(0xa85a38, 0.75));
    kiosk.position.set(-7.2, 0.7, 1.2);
    gs.add(kiosk);
    const shelf = new THREE.Mesh(beveledBoxGeo(0.75, 0.06, 0.4, 0.02, 2), wb.mat(0xf4efe4, 0.65));
    shelf.position.set(-7.2, 1.15, 1.35);
    gs.add(shelf);
    for (let k = 0; k < 3; k++) {
      const prog = new THREE.Mesh(beveledBoxGeo(0.18, 0.28, 0.04, 0.01, 2), wb.mat(0xf4efe4, 0.7));
      prog.position.set(-7.45 + k * 0.22, 1.35, 1.4);
      gs.add(prog);
    }
    const snack = new THREE.Mesh(beveledBoxGeo(0.7, 0.45, 0.55, 0.04, 2), wb.mat(0x8a6a48, 0.85, { map: Textures.wood }));
    snack.position.set(7.0, 0.25, 1.1);
    gs.add(snack);
    const cone = new THREE.Mesh(new THREE.CylinderGeometry(0.12, 0.16, 0.35, 10), wb.mat(0xd8c878, 0.7));
    cone.position.set(7.0, 0.6, 1.1);
    gs.add(cone);
    // Discarded program + drink cup on the snack crate
    const scrap = new THREE.Mesh(beveledBoxGeo(0.22, 0.02, 0.28, 0.01, 2), wb.mat(0xf4efe4, 0.7));
    scrap.position.set(7.25, 0.5, 1.25);
    scrap.rotation.y = 0.4;
    gs.add(scrap);
    const drink = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.16, 10), wb.mat(0xc46848, 0.65));
    drink.position.set(6.75, 0.58, 1.25);
    gs.add(drink);
    // Seat cushion + binoculars case on the aisle
    const cushion = new THREE.Mesh(beveledBoxGeo(0.45, 0.08, 0.4, 0.02, 2), wb.mat(0xa85a38, 0.75));
    cushion.position.set(-2.5, 0.55, -0.3);
    gs.add(cushion);
    const caseBox = new THREE.Mesh(beveledBoxGeo(0.28, 0.12, 0.18, 0.02, 2), wb.mat(0x3a3a40, 0.5, { metalness: 0.35 }));
    caseBox.position.set(2.2, 0.55, -0.5);
    gs.add(caseBox);
    // Race card pencil + popcorn cone on the aisle
    const racePencil = new THREE.Mesh(softRailGeo(0.22, 0.012, 4), wb.mat(0xd8b858, 0.55));
    racePencil.position.set(-7.0, 1.2, 1.5);
    racePencil.rotation.z = 0.35;
    gs.add(racePencil);
    const popcorn = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.14, 0.28, 10), wb.mat(0xf4efe4, 0.7));
    popcorn.position.set(6.55, 0.65, 0.9);
    gs.add(popcorn);
    // Napkin stack + spare seat plate on the aisle
    const napkins = new THREE.Mesh(beveledBoxGeo(0.16, 0.05, 0.14, 0.015, 2), wb.mat(0xf4efe4, 0.7));
    napkins.position.set(7.2, 0.52, 0.85);
    napkins.rotation.y = 0.25;
    gs.add(napkins);
    const seatPlate = new THREE.Mesh(beveledBoxGeo(0.18, 0.12, 0.03, 0.01, 2), wb.mat(0x3a4a58, 0.55));
    seatPlate.position.set(-1.8, 0.55, -0.55);
    gs.add(seatPlate);
    // Form sheet stub + spare aisle bolt on the grandstand
    const formStub = new THREE.Mesh(beveledBoxGeo(0.14, 0.015, 0.2, 0.008, 2), wb.mat(0xf4efe4, 0.7));
    formStub.position.set(-6.6, 1.15, 1.4);
    formStub.rotation.y = 0.3;
    gs.add(formStub);
    const aisleBolt = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    aisleBolt.position.set(2.55, 0.55, -0.25);
    aisleBolt.rotation.z = 0.35;
    gs.add(aisleBolt);
    // Seat cushion patch + spare rail knob on the grandstand
    const seatPatch = new THREE.Mesh(beveledBoxGeo(0.16, 0.04, 0.14, 0.01, 2), wb.mat(0xc46848, 0.7));
    seatPatch.position.set(5.5, 0.55, 0.65);
    seatPatch.rotation.y = 0.25;
    gs.add(seatPatch);
    const railKnob = new THREE.Mesh(new THREE.SphereGeometry(0.04, 8, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    railKnob.position.set(-2.4, 0.85, -2.8);
    gs.add(railKnob);
    gs.position.set(cx, heightAt(cx, cz - 4), cz - 4);
    gs.traverse((o) => ((o as THREE.Mesh).castShadow = true));
    wb.group.add(gs);
    wb.collider(cx, 1.2, cz - 5.5, 8, 1.2, 2.8);
  }
  // Winner's circle just inside the finish
  {
    const wx = sx - 4;
    const wz = sz - 1.5;
    const wy = heightAt(wx, wz) + 0.07;
    const ring = new THREE.Mesh(
      new THREE.RingGeometry(1.6, 2.1, 32),
      new THREE.MeshStandardMaterial({ color: 0xf4efe4, roughness: 0.7, side: THREE.DoubleSide }),
    );
    ring.rotation.x = -Math.PI / 2;
    ring.position.set(wx, wy, wz);
    wb.group.add(ring);
    const pad = new THREE.Mesh(
      new THREE.CircleGeometry(1.55, 28),
      new THREE.MeshStandardMaterial({ color: 0xd8c088, roughness: 0.95, map: cloneTex(Textures.dirt, 2, 2) }),
    );
    pad.rotation.x = -Math.PI / 2;
    pad.position.set(wx, wy - 0.01, wz);
    pad.receiveShadow = true;
    wb.group.add(pad);
    // Winner’s pedestal + floral garland
    const pedestal = new THREE.Mesh(beveledBoxGeo(0.7, 0.35, 0.7, 0.04, 2), wb.mat(0xf4efe4, 0.65));
    pedestal.position.set(wx, wy + 0.2, wz);
    pedestal.castShadow = true;
    wb.group.add(pedestal);
    const garland = new THREE.Mesh(new THREE.TorusGeometry(0.55, 0.06, 8, 20), wb.mat(0x5aaa4a, 0.7));
    garland.rotation.x = Math.PI / 2;
    garland.position.set(wx, wy + 0.42, wz);
    wb.group.add(garland);
    for (let k = 0; k < 6; k++) {
      const bloom = new THREE.Mesh(new THREE.SphereGeometry(0.06, 8, 6), wb.mat([0xc46848, 0xd8c878, 0xf4efe4][k % 3]!, 0.55));
      const a = (k / 6) * Math.PI * 2;
      bloom.position.set(wx + Math.cos(a) * 0.55, wy + 0.42, wz + Math.sin(a) * 0.55);
      wb.group.add(bloom);
    }
    // Name plaque + ribbon shears by the winners pedestal
    const plaque = new THREE.Mesh(beveledBoxGeo(0.35, 0.22, 0.04, 0.015, 2), wb.mat(0xc8a848, 0.4, { metalness: 0.55 }));
    plaque.position.set(wx + 0.85, wy + 0.25, wz + 0.15);
    plaque.castShadow = true;
    wb.group.add(plaque);
    const shears = new THREE.Mesh(softRailGeo(0.28, 0.012, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    shears.position.set(wx - 0.75, wy + 0.12, wz + 0.35);
    shears.rotation.z = 0.4;
    wb.group.add(shears);
    // Winner’s sash spool + champagne flute by the pedestal
    const sash = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.07, 0.1, 10), wb.mat(0xd8c878, 0.65));
    sash.rotation.z = Math.PI / 2;
    sash.position.set(wx + 0.55, wy + 0.12, wz + 0.55);
    wb.group.add(sash);
    const flute = new THREE.Mesh(new THREE.CylinderGeometry(0.035, 0.04, 0.18, 10), wb.mat(0xe8f0f4, 0.35, { metalness: 0.15 }));
    flute.position.set(wx - 0.45, wy + 0.14, wz + 0.55);
    flute.castShadow = true;
    wb.group.add(flute);
    // Winner photo placard + spare garland bloom by the pedestal
    const placard = new THREE.Mesh(beveledBoxGeo(0.28, 0.2, 0.04, 0.015, 2), wb.mat(0xf4efe4, 0.7));
    placard.position.set(wx + 0.25, wy + 0.25, wz + 0.75);
    placard.castShadow = true;
    wb.group.add(placard);
    const spareBloom = new THREE.Mesh(new THREE.SphereGeometry(0.07, 8, 6), wb.mat(0xc46848, 0.55));
    spareBloom.position.set(wx - 0.85, wy + 0.12, wz + 0.15);
    wb.group.add(spareBloom);
    // Winner’s buttonhole pin + spare sash clip by the pedestal
    const buttonPin = new THREE.Mesh(softRailGeo(0.1, 0.01, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    buttonPin.position.set(wx + 0.65, wy + 0.12, wz - 0.35);
    buttonPin.rotation.z = 0.45;
    wb.group.add(buttonPin);
    const sashClip = new THREE.Mesh(beveledBoxGeo(0.08, 0.04, 0.06, 0.01, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
    sashClip.position.set(wx - 0.25, wy + 0.12, wz - 0.45);
    wb.group.add(sashClip);
    // Victory ticket stub + spare pedestal wedge by the winners circle
    const ticketStub = new THREE.Mesh(beveledBoxGeo(0.12, 0.015, 0.18, 0.008, 2), wb.mat(0xf4efe4, 0.7));
    ticketStub.position.set(wx + 0.35, wy + 0.1, wz - 0.55);
    ticketStub.rotation.y = 0.35;
    wb.group.add(ticketStub);
    const pedWedge = new THREE.Mesh(beveledBoxGeo(0.12, 0.06, 0.1, 0.015, 2), wb.mat(0xa09888, 0.85));
    pedWedge.position.set(wx - 0.55, wy + 0.1, wz - 0.15);
    pedWedge.rotation.y = 0.25;
    wb.group.add(pedWedge);
    // Winner’s rose petal dish + spare ring cushion by the circle
    const petalDish = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.1, 0.04, 10), wb.mat(0xc46848, 0.65));
    petalDish.position.set(wx + 0.75, wy + 0.1, wz + 0.45);
    wb.group.add(petalDish);
    const ringCushion = new THREE.Mesh(beveledBoxGeo(0.14, 0.05, 0.12, 0.015, 2), wb.mat(0xe8dcc0, 0.7));
    ringCushion.position.set(wx - 0.65, wy + 0.1, wz + 0.35);
    ringCushion.rotation.y = 0.3;
    wb.group.add(ringCushion);
    // Winner’s cue card + spare rope eye by the circle
    const cueCard = new THREE.Mesh(beveledBoxGeo(0.12, 0.02, 0.16, 0.01, 2), wb.mat(0xf4efe4, 0.7));
    cueCard.position.set(wx + 0.45, wy + 0.1, wz - 0.55);
    cueCard.rotation.y = 0.25;
    wb.group.add(cueCard);
    const ropeEye = new THREE.Mesh(new THREE.TorusGeometry(0.05, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    ropeEye.position.set(wx - 0.35, wy + 0.12, wz + 0.65);
    wb.group.add(ropeEye);
  }
  // Infield meadow disc — overview oval has a green center, not empty dirt
  {
    const y = heightAt(cx, cz) + 0.045;
    const infield = new THREE.Mesh(
      new THREE.CircleGeometry(Math.min(rx, rz) - width / 2 - 1.8, 64),
      new THREE.MeshStandardMaterial({ color: 0x6a9458, roughness: 0.96, map: cloneTex(Textures.grass, 8, 8) }),
    );
    infield.rotation.x = -Math.PI / 2;
    infield.position.set(cx, y, cz);
    infield.receiveShadow = true;
    wb.group.add(infield);
    // Infield flower urns + water trough — denser meadow flecks toward world-map-render
    for (const a of [0.2, 0.8, 1.4, 2.0, 2.6, 3.2, 3.9, 4.5, 5.1, 5.8] as const) {
      const ux = cx + Math.cos(a) * (Math.min(rx, rz) * (0.18 + (a % 1) * 0.1));
      const uz = cz + Math.sin(a) * (Math.min(rx, rz) * (0.18 + (a % 1) * 0.1));
      const uy = heightAt(ux, uz);
      const pot = new THREE.Mesh(beveledBoxGeo(0.55, 0.4, 0.55, 0.04, 2), wb.mat(0xa85a38, 0.75));
      pot.position.set(ux, uy + 0.22, uz);
      pot.castShadow = true;
      wb.group.add(pot);
      const bloom = new THREE.Mesh(new THREE.SphereGeometry(0.32, 12, 10), wb.mat(0x6aaa58, 0.7));
      bloom.scale.y = 0.55;
      bloom.position.set(ux, uy + 0.55, uz);
      wb.group.add(bloom);
    }
    const tx = cx + 2.5;
    const tz = cz - 1.5;
    const ty = heightAt(tx, tz);
    const trough = new THREE.Mesh(beveledBoxGeo(1.6, 0.45, 0.7, 0.05, 2), wb.mat(0x8a9088, 0.45, { metalness: 0.35 }));
    trough.position.set(tx, ty + 0.25, tz);
    trough.castShadow = true;
    wb.group.add(trough);
    const water = new THREE.Mesh(
      beveledBoxGeo(1.35, 0.06, 0.5, 0.02, 2),
      new THREE.MeshStandardMaterial({ color: 0x5a9ab8, roughness: 0.25, metalness: 0.15 }),
    );
    water.position.set(tx, ty + 0.42, tz);
    wb.group.add(water);
    // Trough scrub sponge + spare bloom stake by the infield trough
    const troughSponge = new THREE.Mesh(beveledBoxGeo(0.16, 0.05, 0.12, 0.015, 2), wb.mat(0xd8c878, 0.7));
    troughSponge.position.set(tx + 0.95, ty + 0.1, tz + 0.45);
    troughSponge.rotation.y = 0.3;
    wb.group.add(troughSponge);
    const bloomStake = new THREE.Mesh(softRailGeo(0.35, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    bloomStake.position.set(tx - 1.05, ty + 0.2, tz + 0.4);
    bloomStake.rotation.z = 0.2;
    wb.group.add(bloomStake);
    // Winner's circle rope + tip board
    const wx = cx - 3.2;
    const wz = cz + 2.8;
    const wy = heightAt(wx, wz);
    for (const s of [-1, 1] as const) {
      const post = new THREE.Mesh(taperedPostGeo(1.1, 0.04, 0.06, 8), wb.mat(0xf0ebe2, 0.55));
      post.position.set(wx + s * 1.1, wy + 0.55, wz);
      wb.group.add(post);
    }
    const rope = new THREE.Mesh(softRailGeo(2.2, 0.025, 8), wb.mat(0xc45a34, 0.6));
    rope.position.set(wx, wy + 0.75, wz);
    wb.group.add(rope);
    const tip = new THREE.Mesh(beveledBoxGeo(0.55, 0.7, 0.06, 0.02, 2), wb.mat(0x3a4a58, 0.65));
    tip.position.set(wx + 1.5, wy + 0.9, wz - 0.4);
    tip.castShadow = true;
    wb.group.add(tip);
    const tipPost = new THREE.Mesh(taperedPostGeo(0.9, 0.035, 0.05, 6), wb.mat(0x6a4a32, 0.85));
    tipPost.position.set(wx + 1.5, wy + 0.45, wz - 0.4);
    wb.group.add(tipPost);
    // Starting bell on a post by the tip board
    const bellPost = new THREE.Mesh(taperedPostGeo(1.6, 0.04, 0.06, 8), wb.mat(0xf0ebe2, 0.55));
    bellPost.position.set(wx - 1.6, wy + 0.8, wz - 0.5);
    wb.group.add(bellPost);
    const bell = new THREE.Mesh(new THREE.SphereGeometry(0.14, 10, 8), wb.mat(0xc8a848, 0.4, { metalness: 0.65 }));
    bell.position.set(wx - 1.6, wy + 1.55, wz - 0.5);
    wb.group.add(bell);
    const clapper = new THREE.Mesh(softRailGeo(0.16, 0.015, 4), wb.mat(0x6a4a32, 0.75));
    clapper.position.set(wx - 1.6, wy + 1.7, wz - 0.5);
    wb.group.add(clapper);
    // Trough brush + feed scoop by the infield water
    const brush = new THREE.Mesh(softRailGeo(0.55, 0.03, 6), wb.mat(0x6a4a32, 0.85));
    brush.position.set(tx + 1.0, ty + 0.55, tz + 0.15);
    brush.rotation.z = 0.55;
    wb.group.add(brush);
    const bristles = new THREE.Mesh(beveledBoxGeo(0.14, 0.08, 0.18, 0.02, 2), wb.mat(0xc4a878, 0.75));
    bristles.position.set(tx + 1.2, ty + 0.35, tz + 0.15);
    wb.group.add(bristles);
    const scoop = new THREE.Mesh(new THREE.CylinderGeometry(0.1, 0.12, 0.12, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
    scoop.position.set(tx - 0.95, ty + 0.52, tz + 0.2);
    scoop.rotation.z = 0.4;
    wb.group.add(scoop);
    // Float valve + spare trough plug by the infield water
    const floatValve = new THREE.Mesh(new THREE.SphereGeometry(0.06, 8, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
    floatValve.position.set(tx + 0.55, ty + 0.48, tz - 0.25);
    wb.group.add(floatValve);
    const troughPlug = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.05, 0.04, 10), wb.mat(0x3a3a40, 0.55));
    troughPlug.position.set(tx - 0.55, ty + 0.1, tz + 0.45);
    wb.group.add(troughPlug);
    // Algae skim net + spare trough brace by the infield water
    const skimNet = new THREE.Mesh(new THREE.TorusGeometry(0.12, 0.015, 6, 12), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
    skimNet.position.set(tx + 0.95, ty + 0.35, tz + 0.45);
    skimNet.rotation.x = Math.PI / 2;
    wb.group.add(skimNet);
    const troughBrace = new THREE.Mesh(softRailGeo(0.28, 0.015, 4), wb.mat(0x6a4a32, 0.85));
    troughBrace.position.set(tx - 1.15, ty + 0.2, tz - 0.25);
    troughBrace.rotation.z = 0.25;
    wb.group.add(troughBrace);
    // Feed scoop lid + spare trough bolt by the infield water
    const scoopLid = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.08, 0.03, 10), wb.mat(0x6a4a32, 0.85));
    scoopLid.position.set(tx + 1.15, ty + 0.1, tz - 0.35);
    wb.group.add(scoopLid);
    const troughBolt = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    troughBolt.position.set(tx - 0.85, ty + 0.45, tz + 0.55);
    troughBolt.rotation.z = 0.35;
    wb.group.add(troughBolt);
    // Winner’s circle chalk bucket + ribbon spool by the tip board
    const chalk = new THREE.Mesh(new THREE.CylinderGeometry(0.14, 0.16, 0.22, 10), wb.mat(0xf0ebe2, 0.7));
    chalk.position.set(wx + 1.9, wy + 0.14, wz - 0.1);
    chalk.castShadow = true;
    wb.group.add(chalk);
    const ribbon = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.08, 0.14, 10), wb.mat(0xc46848, 0.65));
    ribbon.rotation.z = Math.PI / 2;
    ribbon.position.set(wx + 2.15, wy + 0.12, wz + 0.25);
    wb.group.add(ribbon);
    // Race program pad + spare bell clapper by the tip board
    const programPad = new THREE.Mesh(beveledBoxGeo(0.22, 0.04, 0.28, 0.015, 2), wb.mat(0xf4efe4, 0.7));
    programPad.position.set(wx + 1.15, wy + 0.1, wz - 0.85);
    programPad.rotation.y = 0.25;
    wb.group.add(programPad);
    const spareClapper = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0x6a4a32, 0.75));
    spareClapper.position.set(wx - 1.35, wy + 0.1, wz - 0.75);
    spareClapper.rotation.z = 0.4;
    wb.group.add(spareClapper);
    // Race program stack + pencil by the tip board
    const programs = new THREE.Mesh(beveledBoxGeo(0.22, 0.06, 0.28, 0.015, 2), wb.mat(0xf4efe4, 0.7));
    programs.position.set(wx + 1.15, wy + 0.08, wz + 0.35);
    programs.rotation.y = 0.25;
    programs.castShadow = true;
    wb.group.add(programs);
    const pencil = new THREE.Mesh(softRailGeo(0.28, 0.012, 6), wb.mat(0xc8b070, 0.7));
    pencil.position.set(wx + 1.35, wy + 0.12, wz + 0.5);
    pencil.rotation.z = 0.4;
    wb.group.add(pencil);
    // Medal tin + boutonniere stem by the winners tip board
    const medalTin = new THREE.Mesh(new THREE.CylinderGeometry(0.1, 0.11, 0.08, 12), wb.mat(0xc8a848, 0.4, { metalness: 0.55 }));
    medalTin.position.set(wx + 1.55, wy + 0.1, wz - 0.45);
    medalTin.castShadow = true;
    wb.group.add(medalTin);
    const stem = new THREE.Mesh(softRailGeo(0.22, 0.01, 4), wb.mat(0x4a6a3a, 0.75));
    stem.position.set(wx + 1.75, wy + 0.14, wz - 0.2);
    stem.rotation.z = 0.55;
    wb.group.add(stem);
    // Tip tote + spare betting stub by the winners tip board
    const tote = new THREE.Mesh(beveledBoxGeo(0.28, 0.22, 0.18, 0.02, 2), wb.mat(0x6a5040, 0.75));
    tote.position.set(wx + 1.85, wy + 0.14, wz + 0.55);
    tote.rotation.y = 0.25;
    tote.castShadow = true;
    wb.group.add(tote);
    const stub = new THREE.Mesh(beveledBoxGeo(0.12, 0.015, 0.2, 0.008, 2), wb.mat(0xf4efe4, 0.7));
    stub.position.set(wx + 1.35, wy + 0.1, wz + 0.75);
    stub.rotation.y = 0.4;
    wb.group.add(stub);
    // Odds pencil + spare chalk nub by the winners tip board
    const oddsPencil = new THREE.Mesh(softRailGeo(0.2, 0.012, 6), wb.mat(0xd8b858, 0.55));
    oddsPencil.position.set(wx + 1.55, wy + 0.12, wz - 0.55);
    oddsPencil.rotation.z = 0.4;
    wb.group.add(oddsPencil);
    const chalkNub = new THREE.Mesh(softRailGeo(0.08, 0.015, 4), wb.mat(0xf4efe4, 0.7));
    chalkNub.position.set(wx + 2.05, wy + 0.1, wz + 0.15);
    chalkNub.rotation.z = 0.35;
    wb.group.add(chalkNub);
    // Tip slate eraser + spare tote latch by the winners tip board
    const slateEraser = new THREE.Mesh(beveledBoxGeo(0.12, 0.04, 0.08, 0.01, 2), wb.mat(0x6a5040, 0.75));
    slateEraser.position.set(wx + 1.25, wy + 0.1, wz - 0.95);
    slateEraser.rotation.y = 0.25;
    wb.group.add(slateEraser);
    const toteLatch = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    toteLatch.position.set(wx + 2.05, wy + 0.28, wz + 0.55);
    toteLatch.rotation.z = 0.35;
    wb.group.add(toteLatch);
    // Odds card clip + spare board bolt by the winners tip board
    const oddsClip = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.06, 0.01, 2), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    oddsClip.position.set(wx + 1.65, wy + 1.15, wz - 0.35);
    oddsClip.rotation.y = 0.2;
    wb.group.add(oddsClip);
    const boardBolt = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    boardBolt.position.set(wx + 0.95, wy + 0.55, wz + 0.75);
    boardBolt.rotation.z = 0.4;
    wb.group.add(boardBolt);
    // Tip form rubber + spare post washer by the winners tip board
    const formRubber = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.08, 0.01, 2), wb.mat(0x3a3a40, 0.55));
    formRubber.position.set(wx + 1.85, wy + 0.1, wz + 0.85);
    formRubber.rotation.y = 0.25;
    wb.group.add(formRubber);
    const tipWasher = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    tipWasher.position.set(wx + 1.15, wy + 0.95, wz - 0.65);
    wb.group.add(tipWasher);
    // Betting stub spike + spare slate chalk by the winners tip board
    const stubSpike = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    stubSpike.position.set(wx + 1.45, wy + 0.55, wz + 0.45);
    stubSpike.rotation.z = 0.35;
    wb.group.add(stubSpike);
    const slateChalk = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
    slateChalk.position.set(wx + 2.15, wy + 0.1, wz - 0.45);
    slateChalk.rotation.z = 0.4;
    wb.group.add(slateChalk);
    // Odds sheet weight + spare tote hinge by the winners tip board
    const sheetWeight = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.04, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    sheetWeight.position.set(wx + 1.75, wy + 1.1, wz - 0.55);
    wb.group.add(sheetWeight);
    const toteHinge = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    toteHinge.position.set(wx + 2.25, wy + 0.28, wz + 0.25);
    toteHinge.rotation.z = 0.35;
    wb.group.add(toteHinge);
    // Scratch pad nub + spare board cleat by the winners tip board
    const scratchNub = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
    scratchNub.position.set(wx + 1.55, wy + 1.1, wz + 0.35);
    scratchNub.rotation.z = 0.4;
    wb.group.add(scratchNub);
    const boardCleat = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    boardCleat.position.set(wx + 2.05, wy + 0.55, wz - 0.35);
    boardCleat.rotation.z = 0.35;
    wb.group.add(boardCleat);
    // Pencil stub tin + spare post ring by the winners tip board
    const pencilTinT = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.06, 10), wb.mat(0x3a3a40, 0.55));
    pencilTinT.position.set(wx + 1.95, wy + 0.1, wz + 0.55);
    wb.group.add(pencilTinT);
    const postRingT = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    postRingT.position.set(wx + 1.25, wy + 0.95, wz - 0.45);
    wb.group.add(postRingT);
    // Odds eraser pad + spare tote rivet by the winners tip board
    const oddsPadT = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
    oddsPadT.position.set(wx + 1.65, wy + 1.1, wz + 0.15);
    oddsPadT.rotation.y = 0.25;
    wb.group.add(oddsPadT);
    const toteRivetT = new THREE.Mesh(new THREE.CylinderGeometry(0.025, 0.025, 0.03, 8), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    toteRivetT.position.set(wx + 2.15, wy + 0.28, wz - 0.15);
    wb.group.add(toteRivetT);
    // Tip chalk nub + spare board washer by the winners tip board
    const tipChalkT = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
    tipChalkT.position.set(wx + 1.85, wy + 0.1, wz - 0.55);
    tipChalkT.rotation.z = 0.4;
    wb.group.add(tipChalkT);
    const boardWasherT = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    boardWasherT.position.set(wx + 1.35, wy + 0.55, wz + 0.45);
    wb.group.add(boardWasherT);
    // Stub clip pin + spare tote washer by the winners tip board
    const stubClipT = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    stubClipT.position.set(wx + 1.55, wy + 1.1, wz - 0.25);
    stubClipT.rotation.z = 0.35;
    wb.group.add(stubClipT);
    const toteWasherT = new THREE.Mesh(new THREE.TorusGeometry(0.035, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    toteWasherT.position.set(wx + 2.05, wy + 0.28, wz + 0.35);
    wb.group.add(toteWasherT);
    // Torn ticket stub + odds pencil nub by the winners tip board
    const ticketStubT = new THREE.Mesh(beveledBoxGeo(0.12, 0.02, 0.08, 0.005, 2), wb.mat(0xf4efe4, 0.7));
    ticketStubT.position.set(wx + 1.75, wy + 1.05, wz + 0.15);
    ticketStubT.rotation.y = 0.4;
    wb.group.add(ticketStubT);
    const oddsPencilT = new THREE.Mesh(softRailGeo(0.12, 0.01, 4), wb.mat(0xd8c848, 0.55));
    oddsPencilT.position.set(wx + 2.25, wy + 0.28, wz - 0.15);
    oddsPencilT.rotation.z = 0.5;
    wb.group.add(oddsPencilT);
    // Race program fold + lens cap by the winners tip board
    const programFoldT = new THREE.Mesh(beveledBoxGeo(0.14, 0.02, 0.1, 0.005, 2), wb.mat(0xe8e0d0, 0.7));
    programFoldT.position.set(wx + 1.95, wy + 1.05, wz - 0.35);
    programFoldT.rotation.y = 0.25;
    wb.group.add(programFoldT);
    const lensCapT = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.04, 0.025, 10), wb.mat(0x3a3a40, 0.55));
    lensCapT.position.set(wx + 2.35, wy + 0.28, wz + 0.15);
    wb.group.add(lensCapT);
    // Betting slip clip + glasses case by the winners tip board
    const slipClipT = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    slipClipT.position.set(wx + 1.65, wy + 1.1, wz + 0.25);
    slipClipT.rotation.z = 0.4;
    wb.group.add(slipClipT);
    const glassesCaseT = new THREE.Mesh(beveledBoxGeo(0.12, 0.04, 0.08, 0.01, 2), wb.mat(0x3a4a58, 0.65));
    glassesCaseT.position.set(wx + 2.15, wy + 0.28, wz - 0.25);
    glassesCaseT.rotation.y = 0.3;
    wb.group.add(glassesCaseT);
    // Winner ribbon scrap + tote handle by the winners tip board
    const winRibbonT = new THREE.Mesh(softRailGeo(0.14, 0.01, 4), wb.mat(0xc85060, 0.55));
    winRibbonT.position.set(wx + 1.85, wy + 1.1, wz - 0.15);
    winRibbonT.rotation.z = 0.5;
    wb.group.add(winRibbonT);
    const toteHandleT = new THREE.Mesh(new THREE.TorusGeometry(0.05, 0.01, 6, 10), wb.mat(0x4a3a30, 0.85));
    toteHandleT.position.set(wx + 2.25, wy + 0.35, wz + 0.25);
    wb.group.add(toteHandleT);
    // Photo-finish scrap + tote coin by the winners tip board
    const photoScrapT = new THREE.Mesh(beveledBoxGeo(0.1, 0.015, 0.08, 0.005, 2), wb.mat(0xe8e0d0, 0.7));
    photoScrapT.position.set(wx + 1.75, wy + 1.05, wz + 0.35);
    photoScrapT.rotation.y = 0.3;
    wb.group.add(photoScrapT);
    const toteCoinT = new THREE.Mesh(new THREE.CylinderGeometry(0.035, 0.035, 0.015, 12), wb.mat(0xc8a848, 0.35, { metalness: 0.65 }));
    toteCoinT.position.set(wx + 2.05, wy + 0.28, wz - 0.05);
    wb.group.add(toteCoinT);
    // Silks scrap + binocular lens by the winners tip board
    const silksScrapT = new THREE.Mesh(beveledBoxGeo(0.1, 0.02, 0.08, 0.01, 2), wb.mat(0xc85060, 0.55));
    silksScrapT.position.set(wx + 1.45, wy + 0.28, wz + 0.45);
    silksScrapT.rotation.y = 0.4;
    wb.group.add(silksScrapT);
    const binocLensT = new THREE.Mesh(new THREE.CylinderGeometry(0.035, 0.035, 0.03, 10), wb.mat(0x3a3a40, 0.4, { metalness: 0.45 }));
    binocLensT.position.set(wx + 2.25, wy + 1.05, wz - 0.15);
    wb.group.add(binocLensT);
    // Program stub + rail chip by the winners tip board
    const programStubT = new THREE.Mesh(beveledBoxGeo(0.1, 0.015, 0.08, 0.005, 2), wb.mat(0xf4efe4, 0.7));
    programStubT.position.set(wx + 1.85, wy + 0.28, wz + 0.25);
    programStubT.rotation.y = 0.3;
    wb.group.add(programStubT);
    const railChipT = new THREE.Mesh(beveledBoxGeo(0.09, 0.03, 0.06, 0.01, 2), wb.mat(0xf0ebe2, 0.65));
    railChipT.position.set(wx + 2.15, wy + 1.05, wz + 0.15);
    railChipT.rotation.y = 0.4;
    wb.group.add(railChipT);
    // Tote stub + finish flag by the winners tip board
    const toteStubT = new THREE.Mesh(beveledBoxGeo(0.09, 0.025, 0.07, 0.01, 2), wb.mat(0x3a3a40, 0.7));
    toteStubT.position.set(wx + 1.65, wy + 1.05, wz - 0.05);
    toteStubT.rotation.y = 0.35;
    wb.group.add(toteStubT);
    const finishFlagT = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0xc85060, 0.55));
    finishFlagT.position.set(wx + 2.35, wy + 0.28, wz + 0.35);
    finishFlagT.rotation.z = 0.45;
    wb.group.add(finishFlagT);
    // Betting stub + rail spike by the winners tip board
    const bettingStubT = new THREE.Mesh(beveledBoxGeo(0.1, 0.015, 0.07, 0.005, 2), wb.mat(0xf4efe4, 0.7));
    bettingStubT.position.set(wx + 1.95, wy + 0.28, wz - 0.15);
    bettingStubT.rotation.y = 0.4;
    wb.group.add(bettingStubT);
    const railSpikeT = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    railSpikeT.position.set(wx + 2.45, wy + 1.05, wz + 0.25);
    railSpikeT.rotation.z = 0.5;
    wb.group.add(railSpikeT);
    // Odds card + winner badge by the winners tip board
    const oddsCardT = new THREE.Mesh(beveledBoxGeo(0.1, 0.015, 0.08, 0.005, 2), wb.mat(0xe8e0d0, 0.7));
    oddsCardT.position.set(wx + 1.55, wy + 0.28, wz + 0.15);
    oddsCardT.rotation.y = 0.3;
    wb.group.add(oddsCardT);
    const winnerBadgeT = new THREE.Mesh(new THREE.CylinderGeometry(0.035, 0.035, 0.02, 10), wb.mat(0xc8a848, 0.35, { metalness: 0.55 }));
    winnerBadgeT.position.set(wx + 2.05, wy + 1.05, wz + 0.35);
    wb.group.add(winnerBadgeT);
    // Race stub + pencil nub by the winners tip board
    const raceStubT = new THREE.Mesh(beveledBoxGeo(0.09, 0.012, 0.06, 0.005, 2), wb.mat(0xf4efe4, 0.7));
    raceStubT.position.set(wx + 1.85, wy + 0.28, wz - 0.25);
    raceStubT.rotation.y = -0.35;
    wb.group.add(raceStubT);
    const pencilNubT = new THREE.Mesh(softRailGeo(0.08, 0.01, 4), wb.mat(0xc85040, 0.55));
    pencilNubT.position.set(wx + 2.25, wy + 0.95, wz + 0.15);
    pencilNubT.rotation.z = 0.5;
    wb.group.add(pencilNubT);
    // Form sheet + ink stick by the winners tip board
    const formSheetT = new THREE.Mesh(beveledBoxGeo(0.1, 0.012, 0.07, 0.005, 2), wb.mat(0xe8e0d0, 0.7));
    formSheetT.position.set(wx + 1.65, wy + 0.28, wz + 0.35);
    formSheetT.rotation.y = 0.4;
    wb.group.add(formSheetT);
    const inkStickT = new THREE.Mesh(softRailGeo(0.08, 0.01, 4), wb.mat(0x3a3a40, 0.7));
    inkStickT.position.set(wx + 2.15, wy + 0.95, wz - 0.15);
    inkStickT.rotation.z = 0.45;
    wb.group.add(inkStickT);
  }
  return { kind: "racing", venue, center: { x: cx, z: cz }, rx, rz, start: { x: sx, z: sz + 3.2, yaw: -Math.PI / 2 }, laps: 2 };
}

/** Soft XC practice loop at L.xc — natural logs + brush, not show rails */
export function buildXcPractice(wb: WorldBuilder, cx: number, cz: number) {
  // Meadow dirt collar so the pad reads from above
  wb.groundDisc(
    cx,
    cz,
    52,
    new THREE.MeshStandardMaterial({ color: 0xc8b070, roughness: 0.98, map: cloneTex(Textures.dirt, 4, 4) }),
    0.04,
    96,
  );
  const wood = wb.mat(0x6a4a32, 0.88, { map: Textures.wood });
  const bark = wb.mat(0x5a4030, 0.92, { map: Textures.wood });
  const leaf = wb.mat(0x4a6a3a, 0.85);
  // Natural obstacles around the clearing — denser toward world-map-render XC
  const logs: [number, number, number, number][] = [
    [-6, -3, 0.35, 3.2],
    [5, -5, -0.8, 2.8],
    [2, 6, 1.1, 3.0],
    [-4, 5, 0.7, 2.6],
    [7, 2, -0.4, 2.9],
    [-8, 1, 1.4, 2.7],
    [0, -7, -0.2, 3.1],
    [8, -2, 0.9, 2.5],
    [-2, 8, 0.5, 2.8],
    [6, 7, -1.1, 2.6],
    [-7, -6, 1.0, 2.9],
    [3, -8, -0.5, 2.7],
    [-5, 9, 0.2, 2.8],
    [9, 4, -0.7, 2.6],
    [-9, -3, 1.2, 2.9],
    [1, 10, -0.3, 2.7],
  ];
  for (const [dx, dz, yaw, len] of logs) {
    const x = cx + dx;
    const z = cz + dz;
    const y = heightAt(x, z);
    const log = new THREE.Mesh(new THREE.CylinderGeometry(0.28, 0.32, len, 12), bark);
    log.rotation.z = Math.PI / 2;
    log.rotation.y = yaw;
    log.position.set(x, y + 0.3, z);
    log.castShadow = true;
    wb.group.add(log);
    // Soft brush on the takeoff side
    for (let k = 0; k < 20; k++) {
      const bx = x + Math.cos(yaw) * (k - 2) * 0.35 + Math.sin(yaw) * 0.55;
      const bz = z - Math.sin(yaw) * (k - 2) * 0.35 + Math.cos(yaw) * 0.55;
      const tuft = new THREE.Mesh(new THREE.ConeGeometry(0.22, 0.55 + (k % 2) * 0.15, 7), leaf);
      tuft.position.set(bx, heightAt(bx, bz) + 0.28, bz);
      tuft.castShadow = true;
      wb.group.add(tuft);
    }
    // End discs (cut faces)
    for (const s of [-1, 1] as const) {
      const face = new THREE.Mesh(new THREE.CircleGeometry(0.3, 12), wood);
      face.position.set(x + Math.cos(yaw) * (len / 2) * s, y + 0.3, z - Math.sin(yaw) * (len / 2) * s);
      face.rotation.y = yaw + Math.PI / 2;
      wb.group.add(face);
    }
    // Log end sawdust pile + spare wedge chip by each XC log
    const sawdust = new THREE.Mesh(new THREE.SphereGeometry(0.12, 8, 6), wb.mat(0xc8b070, 0.9));
    sawdust.scale.set(1.4, 0.4, 1.2);
    sawdust.position.set(x + Math.cos(yaw) * (len / 2 + 0.35), y + 0.08, z - Math.sin(yaw) * (len / 2 + 0.35));
    wb.group.add(sawdust);
    const logWedge = new THREE.Mesh(beveledBoxGeo(0.12, 0.08, 0.1, 0.015, 2), wood);
    logWedge.position.set(x - Math.cos(yaw) * (len / 2 + 0.25), y + 0.1, z + Math.sin(yaw) * (len / 2 + 0.25));
    logWedge.rotation.y = yaw;
    wb.group.add(logWedge);
  }
  // Small bank / dirt mound at the north edge
  {
    const bx = cx - 1;
    const bz = cz + 9;
    const mound = new THREE.Mesh(new THREE.SphereGeometry(1.8, 14, 10, 0, Math.PI * 2, 0, Math.PI / 2), wb.mat(0xb89058, 0.95, { map: Textures.dirt }));
    mound.position.set(bx, heightAt(bx, bz) - 0.15, bz);
    mound.scale.set(1.4, 0.55, 1.1);
    mound.receiveShadow = true;
    wb.group.add(mound);
    // Bank rake head + spare takeoff flag pin by the XC dirt mound
    const bankRake = new THREE.Mesh(beveledBoxGeo(0.22, 0.04, 0.14, 0.01, 2), wb.mat(0x8a9088, 0.45, { metalness: 0.4 }));
    bankRake.position.set(bx + 1.15, heightAt(bx + 1.15, bz + 0.55) + 0.1, bz + 0.55);
    bankRake.rotation.y = 0.35;
    wb.group.add(bankRake);
    const takeoffPin = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    takeoffPin.position.set(bx - 1.05, heightAt(bx - 1.05, bz + 0.45) + 0.1, bz + 0.45);
    takeoffPin.rotation.z = 0.4;
    wb.group.add(takeoffPin);
    // Landing stripe chalk + spare mound peg by the XC dirt mound
    const landingChalk = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0xf4efe4, 0.7));
    landingChalk.position.set(bx + 0.85, heightAt(bx + 0.85, bz - 0.55) + 0.1, bz - 0.55);
    landingChalk.rotation.z = 0.35;
    wb.group.add(landingChalk);
    const moundPegXc = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    moundPegXc.position.set(bx - 0.75, heightAt(bx - 0.75, bz - 0.45) + 0.1, bz - 0.45);
    moundPegXc.rotation.z = 0.4;
    wb.group.add(moundPegXc);
  }
  // Brush upright fence on the east edge (natural XC vertical)
  {
    const fx = cx + 10;
    const fz = cz + 1;
    const fy = heightAt(fx, fz);
    for (const sx of [-1.5, 1.5]) {
      const post = new THREE.Mesh(taperedPostGeo(1.4, 0.05, 0.08, 8), bark);
      post.position.set(fx + sx, fy + 0.7, fz);
      post.castShadow = true;
      wb.group.add(post);
    }
    for (let k = 0; k < 7; k++) {
      const stick = new THREE.Mesh(softRailGeo(0.95, 0.035, 6), wood);
      stick.position.set(fx - 1.35 + k * 0.45, fy + 0.55 + (k % 2) * 0.2, fz);
      stick.rotation.z = Math.PI / 2 + (k % 2 ? 0.15 : -0.1);
      stick.castShadow = true;
      wb.group.add(stick);
    }
    for (let k = 0; k < 6; k++) {
      const tuft = new THREE.Mesh(new THREE.ConeGeometry(0.18, 0.45 + (k % 2) * 0.12, 7), leaf);
      tuft.position.set(fx - 1.2 + k * 0.4, fy + 1.05, fz + 0.15);
      tuft.castShadow = true;
      wb.group.add(tuft);
    }
    // Binding twine spool + spare brush stake by the upright fence
    const twine = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.07, 0.1, 10), wb.mat(0xd8c088, 0.7));
    twine.position.set(fx - 2.0, fy + 0.08, fz + 0.35);
    twine.rotation.z = Math.PI / 2;
    twine.castShadow = true;
    wb.group.add(twine);
    const brushStake = new THREE.Mesh(softRailGeo(0.55, 0.025, 6), wood);
    brushStake.position.set(fx + 2.0, fy + 0.12, fz + 0.25);
    brushStake.rotation.set(0.15, 0.4, 0.9);
    brushStake.castShadow = true;
    wb.group.add(brushStake);
    // Pruning saw scrap + spare fence number peg by the upright fence
    const sawScrap = new THREE.Mesh(softRailGeo(0.28, 0.015, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    sawScrap.position.set(fx - 1.75, fy + 0.12, fz - 0.35);
    sawScrap.rotation.z = 0.4;
    wb.group.add(sawScrap);
    const numberPeg = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    numberPeg.position.set(fx + 1.65, fy + 0.55, fz - 0.25);
    numberPeg.rotation.z = 0.35;
    wb.group.add(numberPeg);
    // Brush binding clip + spare post collar by the upright fence
    const bindingClip = new THREE.Mesh(beveledBoxGeo(0.08, 0.04, 0.06, 0.01, 2), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    bindingClip.position.set(fx - 1.45, fy + 0.7, fz + 0.25);
    bindingClip.rotation.y = 0.3;
    wb.group.add(bindingClip);
    const postCollar = new THREE.Mesh(new THREE.TorusGeometry(0.05, 0.012, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    postCollar.position.set(fx + 1.5, fy + 0.35, fz + 0.15);
    wb.group.add(postCollar);
  }
  // Start flag + water bucket at the south approach
  {
    const fx = cx - 3;
    const fz = cz - 10;
    const fy = heightAt(fx, fz);
    const pole = new THREE.Mesh(taperedPostGeo(2.2, 0.03, 0.05, 8), wb.mat(0xf0ebe2, 0.55));
    pole.position.set(fx, fy + 1.1, fz);
    wb.group.add(pole);
    const flag = new THREE.Mesh(new THREE.PlaneGeometry(0.45, 0.3), new THREE.MeshStandardMaterial({ color: 0xc04040, side: THREE.DoubleSide }));
    flag.position.set(fx + 0.22, fy + 2.0, fz);
    wb.group.add(flag);
    const bx = fx + 1.6;
    const bz = fz + 0.4;
    const by = heightAt(bx, bz);
    const bucket = new THREE.Mesh(new THREE.CylinderGeometry(0.22, 0.26, 0.4, 12), wb.mat(0x8a6a40, 0.85, { map: Textures.wood }));
    bucket.position.set(bx, by + 0.22, bz);
    bucket.castShadow = true;
    wb.group.add(bucket);
    // Spare brush pile + fence number disc
    const px = fx - 1.8;
    const pz = fz + 1.2;
    const py = heightAt(px, pz);
    for (let k = 0; k < 5; k++) {
      const stick = new THREE.Mesh(softRailGeo(0.9 + (k % 2) * 0.2, 0.03, 6), wood);
      stick.position.set(px + (k % 3) * 0.15, py + 0.12 + Math.floor(k / 3) * 0.12, pz + (k % 2) * 0.2);
      stick.rotation.set(0.2, k * 0.4, 0.9);
      stick.castShadow = true;
      wb.group.add(stick);
    }
    const disc = new THREE.Mesh(new THREE.CircleGeometry(0.22, 14), wb.mat(0xf4efe4, 0.6));
    disc.position.set(fx + 0.05, fy + 1.35, fz + 0.04);
    wb.group.add(disc);
    // Flag halyard coil + spare bucket bail by the XC start
    const halyard = new THREE.Mesh(new THREE.TorusGeometry(0.08, 0.015, 6, 10), wb.mat(0xc8b070, 0.75));
    halyard.rotation.x = Math.PI / 2;
    halyard.position.set(fx + 0.35, fy + 0.1, fz + 0.45);
    wb.group.add(halyard);
    const bucketBail = new THREE.Mesh(new THREE.TorusGeometry(0.12, 0.012, 6, 10, Math.PI), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
    bucketBail.position.set(bx + 0.35, by + 0.45, bz);
    bucketBail.rotation.z = Math.PI / 2;
    wb.group.add(bucketBail);
    // Start box chalk + spare flag grommet by the XC start
    const startChalk = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
    startChalk.position.set(fx - 0.45, fy + 0.1, fz + 0.55);
    startChalk.rotation.z = 0.35;
    wb.group.add(startChalk);
    const flagGrommet = new THREE.Mesh(new THREE.TorusGeometry(0.03, 0.008, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    flagGrommet.position.set(fx + 0.15, fy + 1.9, fz + 0.08);
    wb.group.add(flagGrommet);
    // Start whistle lanyard + spare bucket lid by the XC start
    const whistleLanXc = new THREE.Mesh(new THREE.TorusGeometry(0.06, 0.012, 6, 10), wb.mat(0xc8b070, 0.75));
    whistleLanXc.rotation.x = Math.PI / 2;
    whistleLanXc.position.set(fx + 0.55, fy + 0.1, fz - 0.35);
    wb.group.add(whistleLanXc);
    const bucketLid = new THREE.Mesh(new THREE.CylinderGeometry(0.12, 0.12, 0.03, 10), wb.mat(0x6a4a32, 0.85));
    bucketLid.position.set(bx + 0.45, by + 0.45, bz + 0.15);
    wb.group.add(bucketLid);
    // Start number disc + spare pole spike by the XC start
    const numDisc = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.08, 0.03, 12), wb.mat(0xf4efe4, 0.65));
    numDisc.position.set(fx - 0.25, fy + 0.1, fz - 0.45);
    wb.group.add(numDisc);
    const poleSpike = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    poleSpike.position.set(fx + 0.35, fy + 0.15, fz + 0.65);
    poleSpike.rotation.z = 0.4;
    wb.group.add(poleSpike);
    // Flag wrap tape + spare cooler latch by the XC start
    const flagTape = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0xc46848, 0.65));
    flagTape.position.set(fx - 0.55, fy + 0.1, fz + 0.35);
    flagTape.rotation.z = 0.4;
    wb.group.add(flagTape);
    const coolerLatchX = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    coolerLatchX.position.set(fx + 0.65, fy + 0.1, fz - 0.25);
    coolerLatchX.rotation.z = 0.35;
    wb.group.add(coolerLatchX);
    // Timing chalk nub + spare start peg by the XC start
    const timingChalk = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
    timingChalk.position.set(fx - 0.15, fy + 0.1, fz + 0.55);
    timingChalk.rotation.z = 0.4;
    wb.group.add(timingChalk);
    const startPegX = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    startPegX.position.set(fx + 0.45, fy + 0.1, fz - 0.55);
    startPegX.rotation.z = 0.35;
    wb.group.add(startPegX);
    // Course ribbon scrap + spare map bolt by the XC start
    const ribbonScrapX = new THREE.Mesh(softRailGeo(0.14, 0.01, 4), wb.mat(0xc86a78, 0.65));
    ribbonScrapX.position.set(fx - 0.45, fy + 0.1, fz - 0.25);
    ribbonScrapX.rotation.z = 0.4;
    wb.group.add(ribbonScrapX);
    const mapBoltX = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    mapBoltX.position.set(fx + 0.25, fy + 0.1, fz + 0.75);
    mapBoltX.rotation.z = 0.35;
    wb.group.add(mapBoltX);
    // Start whistle cork + spare pole washer by the XC start
    const whistleCorkX = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.04, 0.05, 8), wb.mat(0xc8b070, 0.75));
    whistleCorkX.position.set(fx - 0.35, fy + 0.1, fz + 0.45);
    wb.group.add(whistleCorkX);
    const poleWasherX = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    poleWasherX.position.set(fx + 0.55, fy + 0.15, fz + 0.25);
    wb.group.add(poleWasherX);
    // Course map pin + spare cooler washer by the XC start
    const mapPinX = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    mapPinX.position.set(fx - 0.15, fy + 0.1, fz - 0.45);
    mapPinX.rotation.z = 0.4;
    wb.group.add(mapPinX);
    const coolerWasherX = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    coolerWasherX.position.set(fx + 0.35, fy + 0.1, fz + 0.55);
    wb.group.add(coolerWasherX);
    // Gate chalk stub + spare flag washer by the XC start
    const gateChalkX = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
    gateChalkX.position.set(fx + 0.55, fy + 0.1, fz - 0.25);
    gateChalkX.rotation.z = 0.4;
    wb.group.add(gateChalkX);
    const flagWasherX = new THREE.Mesh(new THREE.TorusGeometry(0.035, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    flagWasherX.position.set(fx - 0.35, fy + 0.1, fz + 0.35);
    wb.group.add(flagWasherX);
    // Brush snag + energy wrap by the XC start
    const brushSnagX = new THREE.Mesh(softRailGeo(0.14, 0.015, 5), wb.mat(0x5a7a48, 0.9));
    brushSnagX.position.set(fx + 0.25, fy + 0.1, fz + 0.45);
    brushSnagX.rotation.z = 0.65;
    wb.group.add(brushSnagX);
    const energyWrapX = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.06, 0.01, 2), wb.mat(0xe8c848, 0.55));
    energyWrapX.position.set(fx - 0.45, fy + 0.1, fz - 0.15);
    energyWrapX.rotation.y = 0.4;
    wb.group.add(energyWrapX);
    // Number pin + glove finger by the XC start
    const numberPinX = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    numberPinX.position.set(fx + 0.45, fy + 0.1, fz + 0.15);
    numberPinX.rotation.z = 0.5;
    wb.group.add(numberPinX);
    const gloveFingerX = new THREE.Mesh(beveledBoxGeo(0.08, 0.03, 0.05, 0.01, 2), wb.mat(0x4a3a30, 0.85));
    gloveFingerX.position.set(fx - 0.25, fy + 0.1, fz + 0.55);
    gloveFingerX.rotation.y = 0.3;
    wb.group.add(gloveFingerX);
    // Fence brush tip + water-jump flag by the XC start
    const fenceBrushX = new THREE.Mesh(softRailGeo(0.12, 0.015, 5), wb.mat(0x5a7a48, 0.9));
    fenceBrushX.position.set(fx + 0.15, fy + 0.1, fz - 0.35);
    fenceBrushX.rotation.z = 0.55;
    wb.group.add(fenceBrushX);
    const jumpFlagX = new THREE.Mesh(beveledBoxGeo(0.08, 0.04, 0.02, 0.005, 2), wb.mat(0xe05040, 0.55));
    jumpFlagX.position.set(fx - 0.55, fy + 0.12, fz + 0.25);
    jumpFlagX.rotation.y = 0.25;
    wb.group.add(jumpFlagX);
    // Stud punch + bib number scrap by the XC start
    const studPunchX = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.035, 0.06, 8), wb.mat(0x4a5058, 0.45, { metalness: 0.55 }));
    studPunchX.position.set(fx + 0.35, fy + 0.1, fz + 0.35);
    wb.group.add(studPunchX);
    const bibScrapX = new THREE.Mesh(beveledBoxGeo(0.1, 0.015, 0.08, 0.005, 2), wb.mat(0xf4efe4, 0.7));
    bibScrapX.position.set(fx - 0.15, fy + 0.1, fz - 0.25);
    bibScrapX.rotation.y = 0.4;
    wb.group.add(bibScrapX);
    // Medical armband + fence panel bolt by the XC start
    const armBandX = new THREE.Mesh(softRailGeo(0.12, 0.015, 5), wb.mat(0xe05040, 0.55));
    armBandX.position.set(fx + 0.55, fy + 0.1, fz - 0.15);
    armBandX.rotation.z = 0.4;
    wb.group.add(armBandX);
    const panelBoltX = new THREE.Mesh(new THREE.CylinderGeometry(0.025, 0.03, 0.05, 8), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    panelBoltX.position.set(fx - 0.45, fy + 0.1, fz + 0.45);
    wb.group.add(panelBoltX);
    // Brushing boot + vet scrap by the XC start
    const brushBootX = new THREE.Mesh(beveledBoxGeo(0.1, 0.04, 0.07, 0.015, 2), wb.mat(0x3a3a40, 0.7));
    brushBootX.position.set(fx + 0.25, fy + 0.1, fz + 0.55);
    brushBootX.rotation.y = 0.35;
    wb.group.add(brushBootX);
    const vetScrapX = new THREE.Mesh(beveledBoxGeo(0.09, 0.025, 0.07, 0.01, 2), wb.mat(0xf4efe4, 0.7));
    vetScrapX.position.set(fx - 0.55, fy + 0.1, fz - 0.35);
    vetScrapX.rotation.y = 0.4;
    wb.group.add(vetScrapX);
    // Stud kit lid + flag tape by the XC start
    const studKitX = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.04, 0.03, 10), wb.mat(0x4a5058, 0.45, { metalness: 0.5 }));
    studKitX.position.set(fx + 0.45, fy + 0.1, fz + 0.25);
    wb.group.add(studKitX);
    const flagTapeX = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0xe05040, 0.55));
    flagTapeX.position.set(fx - 0.25, fy + 0.1, fz - 0.45);
    flagTapeX.rotation.z = 0.4;
    wb.group.add(flagTapeX);
    // Water brush + XC pin by the XC start
    const waterBrushX = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x4a7a88, 0.55));
    waterBrushX.position.set(fx + 0.15, fy + 0.1, fz - 0.25);
    waterBrushX.rotation.z = 0.45;
    wb.group.add(waterBrushX);
    const xcPinX = new THREE.Mesh(new THREE.CylinderGeometry(0.02, 0.025, 0.06, 8), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    xcPinX.position.set(fx - 0.55, fy + 0.1, fz + 0.35);
    wb.group.add(xcPinX);
    // XC ribbon + brush box by the XC start
    const xcRibbonX = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0xc85060, 0.55));
    xcRibbonX.position.set(fx + 0.65, fy + 0.1, fz + 0.15);
    xcRibbonX.rotation.z = 0.4;
    wb.group.add(xcRibbonX);
    const brushBoxX = new THREE.Mesh(beveledBoxGeo(0.1, 0.04, 0.08, 0.015, 2), wb.mat(0x6a4a32, 0.85));
    brushBoxX.position.set(fx - 0.15, fy + 0.1, fz + 0.55);
    brushBoxX.rotation.y = 0.35;
    wb.group.add(brushBoxX);
    // Pin flag + stud scraper by the XC start
    const pinFlagX = new THREE.Mesh(new THREE.ConeGeometry(0.03, 0.09, 8), wb.mat(0xe87830, 0.55));
    pinFlagX.position.set(fx + 0.35, fy + 0.12, fz + 0.45);
    wb.group.add(pinFlagX);
    const studScrapX = new THREE.Mesh(beveledBoxGeo(0.08, 0.025, 0.05, 0.01, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    studScrapX.position.set(fx - 0.45, fy + 0.1, fz + 0.15);
    studScrapX.rotation.y = -0.3;
    wb.group.add(studScrapX);
    // XC glove + jump marker by the XC start
    const xcGloveX = new THREE.Mesh(beveledBoxGeo(0.09, 0.03, 0.06, 0.01, 2), wb.mat(0x3a3a40, 0.7));
    xcGloveX.position.set(fx + 0.55, fy + 0.1, fz - 0.15);
    xcGloveX.rotation.y = 0.35;
    wb.group.add(xcGloveX);
    const jumpMarkerX = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc85060, 0.55));
    jumpMarkerX.position.set(fx - 0.25, fy + 0.1, fz + 0.65);
    jumpMarkerX.rotation.z = 0.45;
    wb.group.add(jumpMarkerX);
    // Course map board + cooler at the start
    const mx = fx + 2.8;
    const mz = fz - 0.6;
    const my = heightAt(mx, mz);
    const mapPost = new THREE.Mesh(taperedPostGeo(1.5, 0.04, 0.06, 8), wb.mat(0xf0ebe2, 0.55));
    mapPost.position.set(mx, my + 0.75, mz);
    wb.group.add(mapPost);
    const board = new THREE.Mesh(beveledBoxGeo(0.7, 0.55, 0.06, 0.02, 2), wb.mat(0x3a4a58, 0.65));
    board.position.set(mx, my + 1.45, mz);
    board.castShadow = true;
    wb.group.add(board);
    const cooler = new THREE.Mesh(beveledBoxGeo(0.55, 0.4, 0.45, 0.04, 2), wb.mat(0x4a7a88, 0.55));
    cooler.position.set(mx + 0.7, my + 0.22, mz + 0.4);
    cooler.castShadow = true;
    wb.group.add(cooler);
    // Folded saddle pad + work gloves by the cooler
    const pad = new THREE.Mesh(beveledBoxGeo(0.55, 0.08, 0.45, 0.02, 2), wb.mat(0x6a5040, 0.85));
    pad.position.set(mx + 1.35, my + 0.06, mz + 0.15);
    pad.rotation.y = 0.35;
    pad.castShadow = true;
    wb.group.add(pad);
    const glove = new THREE.Mesh(beveledBoxGeo(0.18, 0.05, 0.12, 0.015, 2), wb.mat(0x4a4038, 0.8));
    glove.position.set(mx + 1.55, my + 0.12, mz + 0.35);
    glove.rotation.y = -0.4;
    wb.group.add(glove);
    // First-aid kit + handheld radio by the XC start cooler
    const kit = new THREE.Mesh(beveledBoxGeo(0.4, 0.22, 0.3, 0.03, 2), wb.mat(0xf4efe4, 0.65));
    kit.position.set(mx + 0.35, my + 0.14, mz + 0.9);
    kit.castShadow = true;
    wb.group.add(kit);
    const cross = new THREE.Mesh(beveledBoxGeo(0.16, 0.04, 0.04, 0.01, 2), wb.mat(0xc04040, 0.55));
    cross.position.set(mx + 0.35, my + 0.28, mz + 0.9);
    wb.group.add(cross);
    const radio = new THREE.Mesh(beveledBoxGeo(0.18, 0.28, 0.1, 0.02, 2), wb.mat(0x3a3a40, 0.5, { metalness: 0.35 }));
    radio.position.set(mx + 0.9, my + 0.18, mz + 0.95);
    wb.group.add(radio);
    const antenna = new THREE.Mesh(softRailGeo(0.22, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    antenna.position.set(mx + 0.9, my + 0.4, mz + 0.95);
    wb.group.add(antenna);
    // Water bottle + stopwatch by the XC start cooler
    const bottle = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.2, 10), wb.mat(0x6aa8b0, 0.45));
    bottle.position.set(mx + 1.15, my + 0.48, mz + 0.35);
    bottle.castShadow = true;
    wb.group.add(bottle);
    const watch = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.06, 0.035, 12), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    watch.position.set(mx + 0.55, my + 0.46, mz + 0.55);
    wb.group.add(watch);
    // Course map pin + spare energy bar by the XC cooler
    const pin = new THREE.Mesh(new THREE.SphereGeometry(0.04, 8, 6), wb.mat(0xc04040, 0.55));
    pin.position.set(mx, my + 1.55, mz + 0.05);
    wb.group.add(pin);
    const bar = new THREE.Mesh(beveledBoxGeo(0.16, 0.04, 0.08, 0.01, 2), wb.mat(0xc46848, 0.65));
    bar.position.set(mx + 0.75, my + 0.46, mz + 0.2);
    bar.rotation.y = 0.3;
    wb.group.add(bar);
    // Spare XC gloves + whistle lanyard by the cooler
    const spareGloves = new THREE.Mesh(beveledBoxGeo(0.2, 0.05, 0.14, 0.015, 2), wb.mat(0x6a5040, 0.75));
    spareGloves.position.set(mx + 1.35, my + 0.1, mz + 0.75);
    spareGloves.rotation.y = 0.25;
    spareGloves.castShadow = true;
    wb.group.add(spareGloves);
    const lanyard = new THREE.Mesh(new THREE.TorusGeometry(0.08, 0.015, 6, 12), wb.mat(0xc46848, 0.65));
    lanyard.rotation.x = Math.PI / 2;
    lanyard.position.set(mx + 0.2, my + 0.46, mz + 0.35);
    wb.group.add(lanyard);
    // Spare hoof pick + sweat scraper by the XC cooler
    const xcPick = new THREE.Mesh(softRailGeo(0.28, 0.012, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    xcPick.position.set(mx + 1.05, my + 0.12, mz + 0.85);
    xcPick.rotation.z = 0.45;
    wb.group.add(xcPick);
    const scraper = new THREE.Mesh(softRailGeo(0.4, 0.015, 6), wb.mat(0x6a4a32, 0.85));
    scraper.position.set(mx + 1.45, my + 0.2, mz + 0.55);
    scraper.rotation.z = 0.3;
    wb.group.add(scraper);
    // Boot brush + folded course slip by the XC cooler
    const bootBrush = new THREE.Mesh(softRailGeo(0.22, 0.03, 6), wb.mat(0x6a4a32, 0.85));
    bootBrush.position.set(mx + 0.45, my + 0.12, mz + 1.15);
    bootBrush.rotation.z = 0.25;
    wb.group.add(bootBrush);
    const courseSlip = new THREE.Mesh(beveledBoxGeo(0.18, 0.015, 0.24, 0.01, 2), wb.mat(0xf4efe4, 0.7));
    courseSlip.position.set(mx + 1.2, my + 0.46, mz + 0.05);
    courseSlip.rotation.y = 0.2;
    wb.group.add(courseSlip);
    // Ice pack + spare radio battery by the XC cooler
    const icePack = new THREE.Mesh(beveledBoxGeo(0.22, 0.06, 0.16, 0.015, 2), wb.mat(0x6aa8b0, 0.55));
    icePack.position.set(mx + 0.95, my + 0.46, mz + 0.7);
    icePack.rotation.y = 0.25;
    wb.group.add(icePack);
    const battery = new THREE.Mesh(beveledBoxGeo(0.1, 0.05, 0.06, 0.01, 2), wb.mat(0x3a3a40, 0.5, { metalness: 0.35 }));
    battery.position.set(mx + 0.65, my + 0.12, mz + 1.15);
    wb.group.add(battery);
    // Electrolyte packet + spare cooler latch by the XC cooler
    const elecPacket = new THREE.Mesh(beveledBoxGeo(0.14, 0.03, 0.1, 0.01, 2), wb.mat(0xc46848, 0.65));
    elecPacket.position.set(mx + 1.35, my + 0.46, mz + 0.45);
    elecPacket.rotation.y = 0.3;
    wb.group.add(elecPacket);
    const coolerLatch = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    coolerLatch.position.set(mx + 0.45, my + 0.55, mz + 0.85);
    coolerLatch.rotation.z = 0.35;
    wb.group.add(coolerLatch);
    // Vet wrap roll + spare flag pin by the XC cooler
    const vetWrap = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.05, 0.1, 10), wb.mat(0xf4efe4, 0.7));
    vetWrap.rotation.z = Math.PI / 2;
    vetWrap.position.set(mx + 1.15, my + 0.46, mz + 0.15);
    wb.group.add(vetWrap);
    const xcFlagPin = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    xcFlagPin.position.set(mx + 0.75, my + 0.12, mz + 1.35);
    xcFlagPin.rotation.z = 0.4;
    wb.group.add(xcFlagPin);
    // Sweat towel + spare stirrup leather scrap by the XC cooler
    const sweatTowel = new THREE.Mesh(beveledBoxGeo(0.2, 0.04, 0.14, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
    sweatTowel.position.set(mx + 1.55, my + 0.1, mz + 0.85);
    sweatTowel.rotation.y = 0.3;
    wb.group.add(sweatTowel);
    const leatherScrap = new THREE.Mesh(beveledBoxGeo(0.14, 0.03, 0.1, 0.01, 2), wb.mat(0x6a5040, 0.85));
    leatherScrap.position.set(mx + 0.35, my + 0.1, mz + 1.45);
    leatherScrap.rotation.y = 0.4;
    wb.group.add(leatherScrap);
    // Sunscreen stick + spare cooler drain plug by the XC cooler
    const sunStick = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.035, 0.12, 8), wb.mat(0xf4efe4, 0.65));
    sunStick.position.set(mx + 1.25, my + 0.46, mz + 0.95);
    wb.group.add(sunStick);
    const drainPlug = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.04, 8), wb.mat(0x3a3a40, 0.55));
    drainPlug.position.set(mx + 0.55, my + 0.1, mz + 0.95);
    wb.group.add(drainPlug);
    // Course ribbon scrap + spare cooler hinge by the XC cooler
    const ribbonScrap = new THREE.Mesh(beveledBoxGeo(0.18, 0.02, 0.06, 0.01, 2), wb.mat(0xc46848, 0.65));
    ribbonScrap.position.set(mx + 1.65, my + 0.1, mz + 1.15);
    ribbonScrap.rotation.y = 0.35;
    wb.group.add(ribbonScrap);
    const coolerHinge = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    coolerHinge.position.set(mx + 0.75, my + 0.55, mz + 0.65);
    coolerHinge.rotation.z = 0.35;
    wb.group.add(coolerHinge);
  }
}
