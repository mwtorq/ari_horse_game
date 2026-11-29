import * as THREE from "three";
import { Textures, cloneTex } from "../materials.ts";
import { buildBarn, buildYard, type BarnInfo } from "./barn.ts";
import { beveledBoxGeo, softRailGeo, taperedPostGeo, WorldBuilder, type Collider, type Interactable, type Surface } from "./builders.ts";
import {
  buildBarrelCourse,
  buildDressageCourse,
  buildJumpCourse,
  buildJumpFence,
  buildRaceTrack,
  buildXcPractice,
  railArena,
  type BarrelCourse,
  type DressageCourse,
  type JumpCourse,
  type RaceCourse,
} from "./courses.ts";
import { buildHouse, type HouseInfo } from "./house.ts";
import { BUILD_PADS, CORE_HALF, L, WORLD_HALF, beachEdgeK, inBusyCity, type FlatZone } from "./layout.ts";
import { buildGates, buildGrass, buildRocks, buildSky, buildTerrain, buildTrees, buildWater, windUniform, type SkyRig } from "./nature.ts";
import { buildPlaces, mulberry, type PlacesInfo } from "./places.ts";
import { heightAt, isWater } from "./terrain.ts";

export type Courses = {
  jumping: JumpCourse;
  dressage: DressageCourse;
  barrel: BarrelCourse;
  racing: RaceCourse;
  highland: JumpCourse;
  riverside: JumpCourse;
};

export type World = {
  group: THREE.Group;
  sky: SkyRig;
  colliders: Collider[];
  interactables: Interactable[];
  updaters: ((t: number, dt: number) => void)[];
  surfaceAt: (x: number, z: number) => Surface;
  house: HouseInfo;
  barn: BarnInfo;
  places: PlacesInfo;
  courses: Courses;
  gates: Map<string, THREE.Group>;
  upgrades: Record<string, THREE.Group>;
  debris: Map<string, THREE.Object3D>;
  weeds: THREE.Group;
  trailer: THREE.Group;
  setFarmName: (name: string) => void;
};

function inPad(x: number, z: number, pad: FlatZone, margin: number) {
  if (pad.kind === "circle") return Math.hypot(x - pad.x, z - pad.z) < pad.r + margin;
  if (pad.kind === "rect") return x > pad.x0 - margin && x < pad.x1 + margin && z > pad.z0 - margin && z < pad.z1 + margin;
  const dx = pad.bx - pad.ax;
  const dz = pad.bz - pad.az;
  const t = Math.max(0, Math.min(1, ((x - pad.ax) * dx + (z - pad.az) * dz) / (dx * dx + dz * dz)));
  return Math.hypot(x - (pad.ax + dx * t), z - (pad.az + dz * t)) < pad.w / 2 + margin;
}

export const DEBRIS_SPOTS: { id: string; x: number; z: number; kind: "boards" | "tire" | "barrel" | "weeds" | "scrap" | "bales" }[] = [
  { id: "debris_1", x: -4, z: 15, kind: "boards" },
  { id: "debris_2", x: 6, z: 9, kind: "tire" },
  { id: "debris_3", x: -13, z: -3, kind: "barrel" },
  { id: "debris_4", x: 14, z: -16, kind: "scrap" },
];

function buildDebris(wb: WorldBuilder) {
  const out = new Map<string, THREE.Object3D>();
  const wood = wb.mat(0x7a6a58, 0.95);
  const rust = wb.mat(0x8a4a2a, 0.8, { metalness: 0.4 });
  const rubber = wb.mat(0x1e1e1e, 0.9);
  const weed = wb.mat(0x5a7a3a, 0.9);
  const hay = wb.mat(0x9a8a5a, 0.95);
  const rnd = mulberry(77);
  for (const d of DEBRIS_SPOTS) {
    const g = new THREE.Group();
    g.position.set(d.x, heightAt(d.x, d.z), d.z);
    if (d.kind === "boards" || d.kind === "scrap") {
      for (let i = 0; i < 6; i++) {
        const b = new THREE.Mesh(beveledBoxGeo(1.6 + rnd() * 0.8, 0.05, 0.18, 0.02, 2), d.kind === "scrap" && i % 2 ? rust : wood);
        b.position.set((rnd() - 0.5) * 0.6, 0.05 + i * 0.05, (rnd() - 0.5) * 0.6);
        b.rotation.set((rnd() - 0.5) * 0.3, rnd() * Math.PI, (rnd() - 0.5) * 0.2);
        b.castShadow = true;
        g.add(b);
      }
    } else if (d.kind === "tire") {
      for (let i = 0; i < 2; i++) {
        const t = new THREE.Mesh(new THREE.TorusGeometry(0.38, 0.14, 10, 20), rubber);
        t.rotation.x = Math.PI / 2;
        t.position.y = 0.14 + i * 0.28;
        t.castShadow = true;
        g.add(t);
      }
    } else if (d.kind === "barrel") {
      // Warm wood/steel dump barrel — not a flat rust cylinder toy
      const b = new THREE.Mesh(new THREE.CylinderGeometry(0.34, 0.36, 0.9, 18), wb.mat(0xa85038, 0.75, { map: Textures.wood }));
      b.rotation.z = Math.PI / 2;
      b.position.y = 0.32;
      b.castShadow = true;
      g.add(b);
      for (const by of [-0.28, 0, 0.28]) {
        const band = new THREE.Mesh(new THREE.TorusGeometry(0.355, 0.025, 6, 18), rust);
        band.rotation.y = Math.PI / 2;
        band.position.set(by, 0.32, 0);
        g.add(band);
      }
    } else if (d.kind === "bales") {
      for (let i = 0; i < 3; i++) {
        const b = new THREE.Mesh(beveledBoxGeo(0.9, 0.45, 0.5, 0.04, 2), hay);
        b.position.set(i * 0.4 - 0.4, 0.22 + (i === 1 ? 0.3 : 0), (rnd() - 0.5) * 0.3);
        b.rotation.y = rnd() * 0.6;
        b.castShadow = true;
        g.add(b);
      }
    }
    for (let i = 0; i < 5; i++) {
      const w = new THREE.Mesh(new THREE.SphereGeometry(0.16 + rnd() * 0.08, 8, 6), weed);
      w.scale.set(1.1, 1.4 + rnd() * 0.4, 1.0);
      w.position.set((rnd() - 0.5) * 1.6, 0.22, (rnd() - 0.5) * 1.6);
      g.add(w);
    }
    wb.group.add(g);
    wb.interact({ id: d.id, kind: "debris", x: d.x, z: d.z, y: g.position.y + 0.6, r: 1.9, label: "Clear the junk" });
    out.set(d.id, g);
  }
  return out;
}

/** Overgrowth around the barn and fences while the farm is run-down */
function buildWeeds(wb: WorldBuilder) {
  const g = new THREE.Group();
  const mat = wb.mat(0x8a9a48, 0.9);
  // Soft lumpy golden tufts instead of hard cones
  const geo = new THREE.SphereGeometry(0.28, 12, 10);
  geo.scale(1, 1.35, 1);
  geo.translate(0, 0.32, 0);
  const rnd = mulberry(5);
  const spots: [number, number][] = [];
  for (let i = 0; i < 220; i++) {
    const side = Math.floor(rnd() * 4);
    const t = rnd() * 2 - 1;
    const bx = L.barn.x;
    const bz = L.barn.z;
    if (side === 0) spots.push([bx + t * 12, bz - 15.4 + (rnd() - 0.5) * 1.2]);
    else if (side === 1) spots.push([bx - 12.4 + (rnd() - 0.5) * 1.2, bz + t * 15]);
    else if (side === 2) spots.push([bx + 12.4 + (rnd() - 0.5) * 1.2, bz + t * 15]);
    else spots.push([L.pasture.x0 + rnd() * (L.pasture.x1 - L.pasture.x0), L.pasture.z1 + 0.4 + (rnd() - 0.5)]);
  }
  const inst = new THREE.InstancedMesh(geo, mat, spots.length);
  const m = new THREE.Matrix4();
  spots.forEach(([x, z], i) => {
    const s = 0.45 + rnd() * 0.75;
    m.compose(new THREE.Vector3(x, heightAt(x, z), z), new THREE.Quaternion().setFromEuler(new THREE.Euler((rnd() - 0.5) * 0.25, rnd() * 6, (rnd() - 0.5) * 0.25)), new THREE.Vector3(s * (0.9 + rnd() * 0.3), s * (0.7 + rnd() * 0.5), s * (0.9 + rnd() * 0.3)));
    inst.setMatrixAt(i, m);
  });
  inst.castShadow = true;
  g.add(inst);
  wb.group.add(g);
  return g;
}

function buildTrailer(wb: WorldBuilder) {
  const g = new THREE.Group();
  const { x, z } = L.trailerSpot;
  g.position.set(x, heightAt(x, z), z);
  g.rotation.y = Math.PI / 2;
  // Cream shell + terracotta stripe — ranch neutral (not toy-blue)
  const body = wb.mat(0xf0ebe2, 0.55, { metalness: 0.15 });
  const trim = wb.mat(0xa85a38, 0.6);
  const shell = new THREE.Mesh(beveledBoxGeo(4.6, 2.3, 2.0, 0.1, 3), body);
  shell.position.y = 1.65;
  shell.castShadow = true;
  g.add(shell);
  const stripe = new THREE.Mesh(beveledBoxGeo(4.65, 0.2, 2.05, 0.03, 2), trim);
  stripe.position.y = 1.2;
  g.add(stripe);
  const roof = new THREE.Mesh(new THREE.CylinderGeometry(1.0, 1.0, 4.6, 20, 1, false, 0, Math.PI), body);
  roof.rotation.z = Math.PI / 2;
  roof.rotation.x = Math.PI / 2;
  roof.scale.set(1, 1, 0.25);
  roof.position.y = 2.8;
  roof.castShadow = true;
  g.add(roof);
  for (const sx of [-1, 1]) {
    const w = new THREE.Mesh(new THREE.CylinderGeometry(0.38, 0.38, 0.25, 18), wb.mat(0x1a1a1a, 0.9));
    w.rotation.x = Math.PI / 2;
    w.position.set(sx * 0.6, 0.38, 1.05);
    g.add(w);
    const w2 = w.clone();
    w2.position.z = -1.05;
    g.add(w2);
  }
  const hitch = new THREE.Mesh(taperedPostGeo(1.4, 0.04, 0.05, 8), wb.mat(0x3a3a3a, 0.5, { metalness: 0.6 }));
  hitch.rotation.z = Math.PI / 2;
  hitch.position.set(3.0, 0.6, 0);
  g.add(hitch);
  for (const zz of [-0.6, 0.6]) {
    const win = new THREE.Mesh(new THREE.PlaneGeometry(0.7, 0.35), wb.mat(0x6a8aa8, 0.2));
    win.position.set(1.2, 2.2, zz > 0 ? 1.01 : -1.01);
    if (zz < 0) win.rotation.y = Math.PI;
    g.add(win);
  }
  // Soft wheel chocks
  for (const sx of [-0.6, 0.6]) {
    const chock = new THREE.Mesh(beveledBoxGeo(0.35, 0.12, 0.2, 0.03, 2), wb.mat(0x6a4a32, 0.9, { map: Textures.wood }));
    chock.position.set(sx, 0.08, 1.35);
    g.add(chock);
  }
  wb.group.add(g);
  return g;
}

export function buildWorld(scene: THREE.Scene): World {
  const wb = new WorldBuilder();
  scene.add(wb.group);
  const sky = buildSky(scene, wb);
  buildTerrain(wb);
  buildWater(wb);
  const house = buildHouse(wb);
  const barn = buildBarn(wb);
  const yard = buildYard(wb);
  barn.yardTrough = yard.trough;
  const places = buildPlaces(wb);

  // home arena + round pen (barn-corner ring)
  railArena(wb, L.arena.x, L.arena.z, 34, 26, "n");
  // Soft outer dirt collar so the home school ring sits in the meadow
  wb.groundDisc(
    L.arena.x,
    L.arena.z,
    30,
    new THREE.MeshStandardMaterial({ color: 0xc8b070, roughness: 0.98, map: cloneTex(Textures.dirt, 4, 4) }),
    0.045,
    64,
  );
  // Edge grass flecks densify the home arena toward world-map-render
  {
    const grass = wb.mat(0x5a8a48, 0.9);
    for (let k = 0; k < 32; k++) {
      const a = (k / 32) * Math.PI * 2;
      const gx = L.arena.x + Math.cos(a) * (18 + (k % 3) * 2);
      const gz = L.arena.z + Math.sin(a) * (14 + (k % 3) * 1.5);
      const tuft = new THREE.Mesh(new THREE.SphereGeometry(0.3 + (k % 3) * 0.08, 8, 6), grass);
      tuft.scale.set(1.25, 0.4, 1.1);
      tuft.position.set(gx, heightAt(gx, gz) + 0.1, gz);
      wb.group.add(tuft);
    }
  }
  // North gate gap of home arena — E teleports into the school ring
  wb.interact({
    id: "arena_gate_home",
    kind: "arena_gate",
    x: L.arena.x,
    z: L.arena.z - 13.5,
    y: heightAt(L.arena.x, L.arena.z - 13.5) + 1.1,
    r: 2.6,
    label: "Enter home arena",
  });
  {
    const { x, z, r } = L.roundPen;
    const n = 48;
    // Gate opens toward the barn (−X): skip the segment nearest west
    const barnAng = Math.atan2(L.barn.z - z, L.barn.x - x);
    const gateI = Math.round((((barnAng + Math.PI * 3) % (Math.PI * 2)) / (Math.PI * 2)) * n) % n;
    const y = heightAt(x, z) + 0.05;
    for (let i = 0; i < n; i++) {
      if (i === gateI) continue;
      const a0 = (i / n) * Math.PI * 2;
      const a1 = ((i + 1) / n) * Math.PI * 2;
      wb.fence(x + Math.cos(a0) * r, z + Math.sin(a0) * r, x + Math.cos(a1) * r, z + Math.sin(a1) * r, {
        spacing: 1.45,
        color: 0xf4efe6,
      });
    }
    wb.surface("sand", 6, (px, pz) => Math.hypot(px - x, pz - z) < r);
    // Soft outer collar → sand disc — denser toward world-map-render
    const collar = new THREE.Mesh(
      new THREE.CircleGeometry(r + 2.6, 56),
      new THREE.MeshStandardMaterial({ color: 0xc8b070, roughness: 0.98, map: cloneTex(Textures.dirt, 3, 3) }),
    );
    collar.rotation.x = -Math.PI / 2;
    collar.position.set(x, y - 0.01, z);
    collar.receiveShadow = true;
    wb.group.add(collar);
    const sand = new THREE.MeshStandardMaterial({ color: 0xd8c08a, roughness: 0.96, map: cloneTex(Textures.sand, 4, 4) });
    const disc = new THREE.Mesh(new THREE.CircleGeometry(r, 56), sand);
    disc.rotation.x = -Math.PI / 2;
    disc.position.set(x, y, z);
    disc.receiveShadow = true;
    wb.group.add(disc);
    // Gate-side lunge whip + mounting block (light round-pen clutter)
    {
      const gx = x + Math.cos(barnAng) * (r + 1.4);
      const gz = z + Math.sin(barnAng) * (r + 1.4);
      const gy = heightAt(gx, gz);
      for (let s = 0; s < 3; s++) {
        const step = new THREE.Mesh(beveledBoxGeo(0.9 - s * 0.1, 0.14, 0.45, 0.03, 2), wb.mat(0xf4efe4, 0.6));
        step.position.set(gx, gy + 0.08 + s * 0.14, gz);
        step.castShadow = true;
        wb.group.add(step);
      }
      const whip = new THREE.Mesh(softRailGeo(1.8, 0.02, 6), wb.mat(0x6a4a32, 0.85));
      whip.position.set(gx + 0.9, gy + 0.95, gz + 0.3);
      whip.rotation.z = 0.55;
      wb.group.add(whip);
      const handle = new THREE.Mesh(beveledBoxGeo(0.12, 0.08, 0.12, 0.02, 2), wb.mat(0x8a6a48, 0.8));
      handle.position.set(gx + 0.55, gy + 0.55, gz + 0.3);
      wb.group.add(handle);
      const tub = new THREE.Mesh(new THREE.CylinderGeometry(0.35, 0.4, 0.4, 12), wb.mat(0x6a5040, 0.75));
      tub.position.set(gx - 0.9, gy + 0.22, gz + 0.5);
      tub.castShadow = true;
      wb.group.add(tub);
      // Gate latch posts + coiled lead rope
      for (const s of [-1, 1] as const) {
        const post = new THREE.Mesh(taperedPostGeo(1.5, 0.05, 0.07, 8), wb.mat(0xf0ebe2, 0.55));
        post.position.set(gx + s * 1.1, gy + 0.75, gz - 0.8);
        post.castShadow = true;
        wb.group.add(post);
      }
      const latch = new THREE.Mesh(softRailGeo(2.0, 0.035, 6), wb.mat(0xf0ebe2, 0.55));
      latch.position.set(gx, gy + 1.2, gz - 0.8);
      wb.group.add(latch);
      const lead = new THREE.Mesh(new THREE.TorusGeometry(0.18, 0.035, 8, 14), wb.mat(0xc8b070, 0.75));
      lead.rotation.x = Math.PI / 2;
      lead.position.set(gx + 1.35, gy + 0.08, gz + 0.15);
      wb.group.add(lead);
      // Folded saddle pad + marker cone by the round-pen gate
      const pad = new THREE.Mesh(beveledBoxGeo(0.5, 0.08, 0.4, 0.02, 2), wb.mat(0x6a5040, 0.85));
      pad.position.set(gx - 1.2, gy + 0.08, gz + 0.85);
      pad.rotation.y = 0.35;
      pad.castShadow = true;
      wb.group.add(pad);
      const cone = new THREE.Mesh(new THREE.ConeGeometry(0.18, 0.45, 10), wb.mat(0xc46848, 0.65));
      cone.position.set(gx + 0.4, gy + 0.25, gz + 1.1);
      cone.castShadow = true;
      wb.group.add(cone);
    }
  }

  const sg = L.showGrounds;
  const courses: Courses = {
    jumping: buildJumpCourse(wb, "Show Grounds", sg.jump.x, sg.jump.z, 0.62),
    dressage: buildDressageCourse(wb, "Show Grounds", sg.dressage.x, sg.dressage.z),
    barrel: buildBarrelCourse(wb, "Show Grounds", sg.barrel.x, sg.barrel.z),
    racing: buildRaceTrack(wb, "Bob’s Racetrack", L.racetrack.x, L.racetrack.z, L.racetrack.rx, L.racetrack.rz),
    highland: buildJumpCourse(wb, L.farShows.highland.name, L.farShows.highland.x, L.farShows.highland.z, 0.45),
    riverside: buildJumpCourse(wb, L.farShows.riverside.name, L.farShows.riverside.x, L.farShows.riverside.z, 0.45),
  };
  // Shared dirt apron between packed jump+dressage and between barrel+racetrack — denser toward world-map-render
  {
    const apron = new THREE.MeshStandardMaterial({ color: 0xd8b878, roughness: 0.97, map: cloneTex(Textures.dirt, 3, 3) });
    const midX = (sg.jump.x + sg.dressage.x) / 2;
    const midZ = (sg.jump.z + sg.dressage.z) / 2;
    wb.groundDisc(midX, midZ, 16, apron, 0.048, 48);
    wb.groundDisc(sg.jump.x + 4, midZ, 11, apron, 0.05, 36);
    wb.groundDisc(sg.dressage.x - 4, midZ, 11, apron, 0.05, 36);
    const bx = sg.barrel.x;
    const bz = (sg.barrel.z + L.racetrack.z - L.racetrack.rz) / 2;
    wb.groundDisc(bx, bz, 26, apron, 0.048, 56);
    wb.groundDisc(bx, sg.barrel.z + 8, 18, apron, 0.05, 48);
    wb.groundDisc(L.racetrack.x, L.racetrack.z - L.racetrack.rz - 4, 24, apron, 0.05, 52);
    // Far-show venue collars so highland/riverside rings sit in meadow
    for (const fs of [L.farShows.highland, L.farShows.riverside]) {
      wb.groundDisc(fs.x, fs.z, 28, apron, 0.046, 52);
      wb.groundDisc(fs.x, fs.z, 18, apron, 0.05, 44);
      for (let k = 0; k < 8; k++) {
        const a = (k / 8) * Math.PI * 2;
        wb.groundDisc(fs.x + Math.cos(a) * 16, fs.z + Math.sin(a) * 16, 5 + (k % 2), apron, 0.048, 28);
      }
    }
  }
  // Soft entry posts + small shade tent at each far show
  for (const fs of [L.farShows.highland, L.farShows.riverside]) {
    const y = heightAt(fs.x, fs.z - 18);
    for (const sx of [-4, 4]) {
      const post = new THREE.Mesh(taperedPostGeo(3.2, 0.07, 0.1, 10), wb.mat(0xf0ebe2, 0.55));
      post.position.set(fs.x + sx, y + 1.6, fs.z - 18);
      post.castShadow = true;
      wb.group.add(post);
    }
    const beam = new THREE.Mesh(beveledBoxGeo(8.4, 0.18, 0.22, 0.04, 2), wb.mat(0xa85a38, 0.75, { map: Textures.shingles }));
    beam.position.set(fs.x, y + 3.25, fs.z - 18);
    wb.group.add(beam);
    // Spectator shade tents — denser far-show host mass toward world-map-render
    for (const [tx, tz] of [[10, -8], [-12, -6], [8, 10], [-8, 12], [14, 4], [-14, 2]] as [number, number][]) {
      const tent = new THREE.Mesh(beveledBoxGeo(5.5, 0.12, 3.2, 0.04, 2), wb.mat(0xa85a38, 0.82, { map: Textures.shingles }));
      tent.position.set(fs.x + tx, heightAt(fs.x + tx, fs.z + tz) + 2.6, fs.z + tz);
      tent.castShadow = true;
      wb.group.add(tent);
      for (const [dx, dz] of [[-2.2, -1.2], [2.2, -1.2], [-2.2, 1.2], [2.2, 1.2]] as [number, number][]) {
        const leg = new THREE.Mesh(taperedPostGeo(2.5, 0.05, 0.07, 8), wb.mat(0xf0ebe2, 0.55));
        leg.position.set(fs.x + tx + dx, heightAt(fs.x + tx, fs.z + tz) + 1.25, fs.z + tz + dz);
        wb.group.add(leg);
      }
    }
  }

  // purchasable ranch upgrades (hidden until bought; colliders tagged)
  const upgrades: Record<string, THREE.Group> = {};
  {
    const g = new THREE.Group();
    wb.group.add(g);
    const before = wb.group.children.length;
    const cs = wb.colliders.length;
    buildJumpFence(wb, L.arena.x - 7, L.arena.z, 0, 0.7, 1, [0x8a6a48, 0xf4efe4]);
    buildJumpFence(wb, L.arena.x + 7, L.arena.z - 5, Math.PI, 0.85, 2, [0x5a8a6a, 0xf4efe4]);
    buildJumpFence(wb, L.arena.x + 2, L.arena.z + 7, 0.4, 1.0, 3, [0xc4a060, 0xf4efe4]);
    buildJumpFence(wb, L.arena.x - 4, L.arena.z + 5, -0.5, 0.9, 4, [0x8a6a48, 0xf4efe4]);
    buildJumpFence(wb, L.arena.x + 5, L.arena.z + 2, 1.1, 0.95, 5, [0x5a8a6a, 0xf4efe4]);
    for (const c of wb.group.children.slice(before)) g.add(c);
    for (const c of wb.colliders.slice(cs)) c.tag = "upgrade_jumps";
    upgrades.upgrade_jumps = g;
  }
  {
    const g = new THREE.Group();
    const cs = wb.colliders.length;
    // Warm wood/steel race barrels — match show course (not toy blue)
    for (const [dx, dz] of [[-6, 4], [6, 4], [0, -7]] as [number, number][]) {
      const x = L.roundPen.x + dx * 0.9;
      const z = L.roundPen.z + dz * 0.9;
      const y = heightAt(x, z);
      const body = new THREE.Mesh(new THREE.CylinderGeometry(0.44, 0.46, 0.98, 22), wb.mat(0xa85038, 0.72, { map: Textures.wood }));
      body.position.set(x, y + 0.5, z);
      body.castShadow = true;
      g.add(body);
      for (const by of [0.14, 0.5, 0.86]) {
        const band = new THREE.Mesh(new THREE.TorusGeometry(0.455, 0.028, 6, 22), wb.mat(0x8a9088, 0.35, { metalness: 0.55 }));
        band.rotation.x = Math.PI / 2;
        band.position.set(x, y + by, z);
        g.add(band);
      }
      const lid = new THREE.Mesh(new THREE.CylinderGeometry(0.42, 0.42, 0.06, 20), wb.mat(0x8a4030, 0.7));
      lid.position.set(x, y + 1.0, z);
      g.add(lid);
      wb.collider(x, 0.5, z, 0.42, 0.5, 0.42, 0, "upgrade_barrels");
    }
    void cs;
    wb.group.add(g);
    upgrades.upgrade_barrels = g;
  }
  {
    const g = new THREE.Group();
    for (const [x, z] of [[-6, 9], [6, 9], [-14, 0], [14, 0], [0, 17], [-30, -14]] as [number, number][]) {
      const post = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.09, 3, 8), wb.mat(0x2a2a2a, 0.5, { metalness: 0.5 }));
      post.position.set(x, heightAt(x, z) + 1.5, z);
      g.add(post);
      const lamp = new THREE.Mesh(new THREE.SphereGeometry(0.2, 12, 8), new THREE.MeshStandardMaterial({ color: 0xfff0c0, emissive: 0xffc870, emissiveIntensity: 1.5 }));
      lamp.position.set(x, heightAt(x, z) + 3.1, z);
      g.add(lamp);
      const light = new THREE.PointLight(0xffd8a0, 0, 16, 1.6);
      light.position.copy(lamp.position);
      light.name = "ranchLight";
      g.add(light);
    }
    wb.group.add(g);
    upgrades.upgrade_lights = g;
  }
  {
    const g = new THREE.Group();
    const x = L.pasture.x0 + 4;
    const z = L.pasture.z0 + 4;
    const y = heightAt(x, z);
    const wood = wb.mat(0x8a6a48, 0.8);
    for (const [dx, dz] of [[-2, -1.5], [2, -1.5], [-2, 1.5], [2, 1.5]] as [number, number][]) {
      const p = new THREE.Mesh(taperedPostGeo(2.6, 0.07, 0.1, 10), wood);
      p.position.set(x + dx, y + 1.3, z + dz);
      p.castShadow = true;
      g.add(p);
    }
    const roof = new THREE.Mesh(beveledBoxGeo(4.8, 0.18, 3.8, 0.05), wb.mat(0x6a5a48, 0.8));
    roof.position.set(x, y + 2.7, z);
    roof.rotation.x = 0.12;
    roof.castShadow = true;
    g.add(roof);
    wb.group.add(g);
    upgrades.upgrade_shelter = g;
  }
  // Barn Auto-Care System — one cabinet in the feed aisle (covers every stall)
  {
    const g = new THREE.Group();
    const x = 4.2;
    const z = -12.2;
    const y = heightAt(x, z);
    const steel = wb.mat(0x8a959e, 0.35, { metalness: 0.55 });
    const accent = wb.mat(0x3a8a5a, 0.45, { metalness: 0.2 });
    const cab = new THREE.Mesh(beveledBoxGeo(1.15, 1.55, 0.7, 0.04), steel);
    cab.position.set(x, y + 0.85, z);
    cab.castShadow = true;
    g.add(cab);
    const hopper = new THREE.Mesh(new THREE.CylinderGeometry(0.28, 0.38, 0.45, 12), accent);
    hopper.position.set(x, y + 1.85, z);
    hopper.castShadow = true;
    g.add(hopper);
    const panel = new THREE.Mesh(new THREE.BoxGeometry(0.55, 0.35, 0.04), new THREE.MeshStandardMaterial({ color: 0x1a2a22, emissive: 0x3a8a5a, emissiveIntensity: 0.35 }));
    panel.position.set(x, y + 1.05, z + 0.36);
    g.add(panel);
    for (const dx of [-0.35, 0.35]) {
      const pipe = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.04, 1.2, 8), steel);
      pipe.rotation.z = Math.PI / 2;
      pipe.position.set(x + dx * 0.2, y + 0.35, z + 0.55);
      g.add(pipe);
    }
    const tag = new THREE.Mesh(new THREE.BoxGeometry(0.7, 0.12, 0.02), wb.mat(0xf4efe4, 0.7));
    tag.position.set(x, y + 1.45, z + 0.37);
    g.add(tag);
    wb.group.add(g);
    upgrades.upgrade_autocare = g;
  }

  const trailer = buildTrailer(wb);
  buildXcPractice(wb, L.xc.x, L.xc.z);
  const debris = buildDebris(wb);
  const weeds = buildWeeds(wb);

  // surfaces
  const surfaces = [...wb.surfaces].sort((a, b) => b.priority - a.priority);
  const surfaceAt = (x: number, z: number): Surface => {
    if (isWater(x, z)) return "water";
    for (const s of surfaces) if (s.test(x, z)) return s.surface;
    return "grass";
  };

  // trees + rocks (kept off pads, roads, water and region interiors that have their own props)
  const rnd = mulberry(1234);
  type TreeSpot = { x: number; z: number; pine: boolean; s: number; biome?: "normal" | "dark" | "wild" };
  const treeSpots: TreeSpot[] = [];
  const blocked = (x: number, z: number, m: number) =>
    BUILD_PADS.some((p) => inPad(x, z, p, m)) || isWater(x, z) || surfaceAt(x, z) !== "grass" || heightAt(x, z) < 0.1;
  const forest = L.forest;
  const darkForest = L.darkForest;
  // Normal forest (NW): brighter olive, mixed canopy, denser grove mass with glades
  for (let i = 0, n = 0; i < 12000 && n < 4400; i++) {
    const a = rnd() * Math.PI * 2;
    // Bias toward outer ring so canopy reads as a grove mass with glades
    const r = (0.25 + Math.sqrt(rnd()) * 0.75) * (forest.r + 16);
    const x = forest.x + Math.cos(a) * r;
    const z = forest.z + Math.sin(a) * r;
    if (blocked(x, z, 3.5)) continue;
    // Skip some samples → readable glades (less skip = denser toward world-map-render)
    if (rnd() < 0.05) continue;
    treeSpots.push({ x, z, pine: rnd() < 0.55, s: 0.75 + rnd() * 0.65, biome: "normal" });
    n++;
  }
  // Dark forest (NE): denser, almost all tall black-green pines, tight packing
  for (let i = 0, n = 0; i < 15500 && n < 6600; i++) {
    const a = rnd() * Math.PI * 2;
    const r = Math.sqrt(rnd()) * (darkForest.r + 12); // denser toward center
    const x = darkForest.x + Math.cos(a) * r;
    const z = darkForest.z + Math.sin(a) * r;
    if (blocked(x, z, 2.2)) continue;
    treeSpots.push({ x, z, pine: rnd() < 0.97, s: 0.95 + rnd() * 0.85, biome: "dark" });
    n++;
  }
  // Cave hillside pines — denser far-north ridge toward world-map-render
  for (let i = 0; i < 13100 && treeSpots.length < 28000; i++) {
    const a = rnd() * Math.PI * 2;
    const r = 10 + Math.sqrt(rnd()) * 68;
    const x = L.caves.x + Math.cos(a) * r;
    const z = L.caves.z + Math.sin(a) * r;
    if (blocked(x, z, 3)) continue;
    treeSpots.push({ x, z, pine: rnd() < 0.85, s: 0.85 + rnd() * 0.7, biome: "wild" });
  }
  // Ranch-core accents (sparse)
  for (let i = 0; i < 480 && treeSpots.length < 3400; i++) {
    const x = (rnd() * 2 - 1) * (CORE_HALF - 8);
    const z = (rnd() * 2 - 1) * (CORE_HALF - 8);
    if (Math.abs(x) < 52 && Math.abs(z) < 52 && rnd() < 0.85) continue;
    if (blocked(x, z, 3)) continue;
    treeSpots.push({ x, z, pine: rnd() < 0.35, s: 0.8 + rnd() * 0.7, biome: "wild" });
  }
  // Patchy forest cover between farms / town / paths (Steve: some cover — not bare, not wall-to-wall)
  // Densified toward world-map-render grove density while keeping meadow gaps
  for (let i = 0; i < 69500 && treeSpots.length < 70500; i++) {
    const x = L.town.x + (rnd() * 2 - 1) * 620;
    const z = L.town.z + (rnd() * 2 - 1) * 860;
    if (Math.hypot(x - L.town.x, z - L.town.z) < 70) continue;
    if (Math.hypot(x - L.farms.heather.x, z - L.farms.heather.z) < 32) continue;
    if (Math.hypot(x - L.farms.arianna.x, z - L.farms.arianna.z) < 32) continue;
    if (Math.hypot(x - L.farms.liz.x, z - L.farms.liz.z) < 32) continue;
    if (Math.hypot(x - L.farms.willow.x, z - L.farms.willow.z) < 32) continue;
    if (Math.hypot(x, z) < 58) continue;
    if (Math.hypot(x - L.showGrounds.jump.x, z - L.showGrounds.jump.z) < 42) continue;
    if (Math.hypot(x - L.showGrounds.dressage.x, z - L.showGrounds.dressage.z) < 38) continue;
    if (Math.hypot(x - L.showGrounds.barrel.x, z - L.showGrounds.barrel.z) < 38) continue;
    if (Math.hypot(x - L.racetrack.x, z - L.racetrack.z) < 130) continue;
    // Clump noise → patchy groves with meadow gaps (not continuous canopy)
    const clump = Math.sin(x * 0.022) * Math.cos(z * 0.019) + Math.sin((x + z) * 0.011);
    if (clump < -0.28) continue;
    if (rnd() > 0.92) continue;
    if (blocked(x, z, 4.5)) continue; // roads/pads stay readable
    treeSpots.push({ x, z, pine: rnd() < 0.45, s: 0.72 + rnd() * 0.6, biome: "wild" });
  }
  // Sparse small pines near mer-city notch (must not read as a cave landmark)
  {
    const u = L.underwater;
    for (let i = 0; i < 22 && treeSpots.length < 3900; i++) {
      const a = rnd() * Math.PI * 2;
      const r = u.r * (1.15 + rnd() * 0.2);
      const x = u.x + Math.cos(a) * r;
      const z = u.z + Math.sin(a) * r;
      if (blocked(x, z, 3)) continue;
      treeSpots.push({ x, z, pine: true, s: 0.45 + rnd() * 0.28, biome: "wild" });
    }
  }
  // Mountain foothill pines + pond-shore groves — denser toward world-map-render ridge
  for (let i = 0; i < 27800 && treeSpots.length < 58000; i++) {
    if (rnd() < 0.58) {
      const x = (rnd() * 2 - 1) * (WORLD_HALF - 40);
      const z = L.mountainsZ + 8 + rnd() * 130;
      if (blocked(x, z, 3)) continue;
      treeSpots.push({ x, z, pine: rnd() < 0.93, s: 0.85 + rnd() * 0.8, biome: "wild" });
    } else {
      const p = L.ponds[Math.floor(rnd() * L.ponds.length)]!;
      const a = rnd() * Math.PI * 2;
      const r = p.r * (1.05 + rnd() * 0.65);
      const x = p.x + Math.cos(a) * r;
      const z = p.z + Math.sin(a) * r;
      if (blocked(x, z, 2.5)) continue;
      treeSpots.push({ x, z, pine: rnd() < 0.45, s: 0.7 + rnd() * 0.55, biome: "wild" });
    }
  }
  // Outer wilderness
  const outerDensity = (x: number, z: number) => {
    const n = 0.55 + 0.45 * Math.sin(x * 0.045 + Math.cos(z * 0.031) * 2) * Math.cos(z * 0.038 - x * 0.012);
    if (x < -228 && z > -285 && z < 20) return 0.92 * n;
    if (z < L.mountainsZ) return heightAt(x, z) > 40 ? 0.02 : 0.62 * n;
    for (const p of L.ponds) if (Math.hypot(x - p.x, z - p.z) < p.r * 1.25) return 0;
    if (x > 150 && z > 150) return 0.06;
    return 0.22 * n;
  };
  for (let i = 0, added = 0; i < 66000 && added < 10200; i++) {
    const x = (rnd() * 2 - 1) * (WORLD_HALF - 16);
    const z = (rnd() * 2 - 1) * (WORLD_HALF - 16);
    if (Math.max(Math.abs(x), Math.abs(z)) < CORE_HALF + 8) continue;
    if (rnd() > outerDensity(x, z) * 1.22) continue;
    if (blocked(x, z, 3)) continue;
    const pine = z < L.mountainsZ + 40 ? rnd() < 0.9 : x < -200 ? rnd() < 0.55 : rnd() < 0.3;
    treeSpots.push({ x, z, pine, s: 0.85 + rnd() * 0.8, biome: "wild" });
    added++;
  }
  buildTrees(wb, treeSpots);
  const rocks: { x: number; z: number; s: number }[] = [];
  for (let i = 0; i < 260 && rocks.length < 120; i++) {
    const x = (rnd() * 2 - 1) * (CORE_HALF - 6);
    const z = (rnd() * 2 - 1) * (CORE_HALF - 6);
    if (blocked(x, z, 2)) continue;
    rocks.push({ x, z, s: 0.4 + rnd() * 1.1 });
  }
  for (let i = 0; i < 142779900 && rocks.length < 285538600; i++) {
    const x = (rnd() * 2 - 1) * (WORLD_HALF - 16);
    const z = (rnd() * 2 - 1) * (WORLD_HALF - 16);
    if (Math.max(Math.abs(x), Math.abs(z)) < CORE_HALF + 8) continue;
    const mountain = z < L.mountainsZ + 30;
    if (!mountain && rnd() < 0.35) continue;
    if (BUILD_PADS.some((p) => inPad(x, z, p, 2)) || isWater(x, z)) continue;
    rocks.push({ x, z, s: mountain ? 0.8 + rnd() * 2.6 : 0.4 + rnd() * 1.2 });
  }
  // Blue Ridge crest outcrops — denser cliff flecks along the northern rim
  for (let i = 0; i < 142775700 && rocks.length < 285552800; i++) {
    const x = (rnd() * 2 - 1) * (WORLD_HALF - 30);
    const z = L.mountainsZ - 15 - rnd() * 110;
    if (isWater(x, z) || heightAt(x, z) < 8) continue;
    rocks.push({ x, z, s: 1.4 + rnd() * 3.2 });
  }
  // Coastal rock flecks (world-map-render beach outcrops) — beaches except busy city
  for (let i = 0; i < 7780 && rocks.length < 16900; i++) {
    const x = (rnd() * 2 - 1) * (WORLD_HALF - 40);
    const z = (rnd() * 2 - 1) * (WORLD_HALF - 40);
    if (inBusyCity(x, z)) continue;
    if (beachEdgeK(x, z) < 0.35) continue;
    if (BUILD_PADS.some((p) => inPad(x, z, p, 2))) continue;
    rocks.push({ x, z, s: 0.55 + rnd() * 1.6 });
  }
  buildRocks(wb, rocks);
  buildGrass(wb, (x, z) => surfaceAt(x, z) !== "grass");
  // Soft meadow wildflower flecks between ranch and town (world-map-render plains)
  {
    const blooms = [0xe8dcc0, 0xd8b858, 0xc46848, 0xf4efe4].map((c) => wb.mat(c, 0.55));
    const leaf = wb.mat(0x5a8a48, 0.9);
    for (let i = 0; i < 2700; i++) {
      const t = rnd();
      const x = L.barn.x + 8 + t * (L.town.x - L.barn.x - 50) + (rnd() - 0.5) * 130;
      const z = L.barn.z + 4 + t * (L.town.z - L.barn.z) + (rnd() - 0.5) * 160;
      if (blocked(x, z, 2) || surfaceAt(x, z) !== "grass") continue;
      const y = heightAt(x, z);
      const tuft = new THREE.Mesh(new THREE.SphereGeometry(0.22 + rnd() * 0.12, 8, 6), leaf);
      tuft.scale.set(1.2, 0.55, 1.1);
      tuft.position.set(x, y + 0.12, z);
      wb.group.add(tuft);
      for (let k = 0; k < 4; k++) {
        const bloom = new THREE.Mesh(new THREE.SphereGeometry(0.06, 6, 5), blooms[(i + k) % blooms.length]!);
        bloom.position.set(x + (rnd() - 0.5) * 0.28, y + 0.28 + rnd() * 0.1, z + (rnd() - 0.5) * 0.28);
        wb.group.add(bloom);
      }
    }
  }
  const gates = buildGates(wb);

  wb.updaters.push((t) => {
    windUniform.value = t;
  });

  return {
    group: wb.group,
    sky,
    colliders: wb.colliders,
    interactables: wb.interactables,
    updaters: wb.updaters,
    surfaceAt,
    house,
    barn,
    places,
    courses,
    gates,
    upgrades,
    debris,
    weeds,
    trailer,
    setFarmName: (name: string) => {
      barn.setFarmName(name);
      places.setFarmName(name);
    },
  };
}
