import * as THREE from "three";
import { Textures, cloneTex } from "../materials.ts";
import { DEFAULT_FARM_NAME } from "../systems/appearance.ts";
import type { ShopId } from "../systems/types.ts";
import { localToWorld, type WorldBuilder } from "./builders.ts";
import { L, RANCH_GAPS, WATER_LEVEL } from "./layout.ts";
import { heightAt } from "./terrain.ts";

export type NpcSpot = { id: string; x: number; z: number; yaw: number };

export type ResourceNode = {
  id: string;
  res: "wood" | "herb" | "mushroom" | "crystal" | "ruby" | "sapphire" | "emerald" | "shell" | "apple";
  x: number;
  z: number;
  mesh: THREE.Object3D;
};

export type PlacesInfo = {
  npcSpots: NpcSpot[];
  resources: ResourceNode[];
  plotSpots: { x: number; z: number }[];
  /** world-space parent for crop meshes */
  cropRoot: THREE.Group;
  setFarmName: (name: string) => void;
};

const SHOP_LAYOUT: { shop: ShopId; npc: string; name: string; angle: number; r: number; color: number; accent: number }[] = [
  { shop: "treat", npc: "mary", name: "Mary’s Treats", angle: 50, r: 16, color: 0xffc8d8, accent: 0xe85a8a },
  { shop: "tack", npc: "gary", name: "Gary’s Tack", angle: 95, r: 16, color: 0xe8d0b0, accent: 0x8a5a32 },
  { shop: "clothes", npc: "ray", name: "Ray’s Boutique", angle: 140, r: 16, color: 0xd8d0f8, accent: 0x7a6ac8 },
  { shop: "equipment", npc: "mark", name: "Mark’s Equipment", angle: 185, r: 16, color: 0xd0d8e0, accent: 0x4a5a6a },
  { shop: "plant", npc: "frank", name: "Frank’s Garden", angle: 230, r: 16, color: 0xd8f0c8, accent: 0x4aaa48 },
  { shop: "horse_market", npc: "rosa", name: "Rosa’s Horses", angle: 280, r: 19, color: 0xf0e0c0, accent: 0xc49040 },
  { shop: "breeder", npc: "juan", name: "Juan’s Breeding Barn", angle: 320, r: 19, color: 0xf0d8c8, accent: 0xb06040 },
];

export function buildPlaces(wb: WorldBuilder): PlacesInfo {
  let setFarmName: (name: string) => void = () => {};
  const npcSpots: NpcSpot[] = [];
  const resources: ResourceNode[] = [];
  const dirt = new THREE.MeshStandardMaterial({ color: 0xffffff, roughness: 0.95, map: cloneTex(Textures.dirt, 2, 14) });
  const cobble = new THREE.MeshStandardMaterial({ color: 0xffffff, roughness: 0.9, map: cloneTex(Textures.stone, 10, 10) });

  // ---------- roads ----------
  const road = (pts: [number, number][], w = 4.5) => {
    for (let i = 0; i < pts.length - 1; i++) {
      const [ax, az] = pts[i]!;
      const [bx, bz] = pts[i + 1]!;
      wb.groundStrip(ax, az, bx, bz, w, dirt, 0.04 + i * 0.001);
      wb.surface("dirt", 3, (x, z) => distToSeg(x, z, ax, az, bx, bz) < w / 2);
    }
  };
  road([[L.house.x + 9, L.house.z], [-20, -14], [-4, 6]], 3.6); // house → barn yard
  road([[0, 8], [0, 15]], 5); // barn → arena
  road([[-14, 14], [-40, 20], [-56, 20], [-70, 38], [L.town.x + 12, L.town.z]], 5); // ranch → town
  road([[2, 46], [3, 58], [8, 66]], 5); // south gate → show grounds
  road([[8, 66], [8, 98], [40, 104]], 4.5); // → racetrack
  road([[-8, 92], [-40, 100], [-60, 106]], 4.5); // → beach
  road([[40, -18], [62, -19], [92, -14], [110, 12], [124, 18]], 4); // → forest/caves
  road([[92, -14], [110, -48], [118, -60]], 4); // → mines
  road([[-30, -30], [-48, -50], [-60, -58], [L.farms.heather.x, L.farms.heather.z]], 4); // → north farms
  road([[-60, -58], [-95, -30], [L.farms.arianna.x, L.farms.arianna.z]], 3.6);
  road([[-48, -50], [-44, -80], [L.farms.liz.x, L.farms.liz.z]], 3.6);

  // ---------- ranch perimeter with gaps ----------
  const F = L.ranchFence;
  const fenceWithGap = (ax: number, az: number, bx: number, bz: number, gap: [number, number], horizontal: boolean) => {
    if (horizontal) {
      wb.fence(ax, az, gap[0], az);
      wb.fence(gap[1], az, bx, bz);
    } else {
      wb.fence(ax, az, ax, gap[0]);
      wb.fence(ax, gap[1], bx, bz);
    }
  };
  fenceWithGap(-F, -F, F, -F, RANCH_GAPS.north, true);
  fenceWithGap(-F, F, F, F, RANCH_GAPS.south, true);
  fenceWithGap(-F, -F, -F, F, RANCH_GAPS.west, false);
  fenceWithGap(F, -F, F, F, RANCH_GAPS.east, false);
  // entrance arch on the west gap
  {
    const gz0 = RANCH_GAPS.west[0];
    const gz1 = RANCH_GAPS.west[1];
    const wood = wb.mat(0x7a5536, 0.85);
    const mid = (gz0 + gz1) / 2;
    for (const z of [mid - 4, mid + 4]) {
      wb.box(wb.group, 0.4, 5, 0.4, wood, -F, 2.5, z, { collide: true });
    }
    wb.box(wb.group, 0.5, 0.5, 9, wood, -F, 5, mid);
    const sp = wb.label(DEFAULT_FARM_NAME, -F, 5.9, mid, 1.1, "#b03a48");
    setFarmName = (n) => (sp.userData.setText as (t: string) => void)(n);
  }

  // ---------- home arena (rail rectangle) & round pen ----------
  // (built by courses.ts railArena from environment.ts)

  // ---------- farm plots ----------
  const plotSpots: { x: number; z: number }[] = [];
  const cropRoot = new THREE.Group();
  wb.group.add(cropRoot);
  {
    const soil = new THREE.MeshStandardMaterial({ color: 0x6a4a2c, roughness: 1, map: cloneTex(Textures.dirt, 1, 1) });
    const edge = wb.mat(0x9a6e48, 0.8);
    for (let row = 0; row < 2; row++)
      for (let col = 0; col < 4; col++) {
        const x = L.plots.x - 5.1 + col * 3.4;
        const z = L.plots.z - 1.7 + row * 3.4;
        const y = heightAt(x, z);
        const bed = new THREE.Mesh(new THREE.BoxGeometry(2.6, 0.25, 2.6), soil);
        bed.position.set(x, y + 0.12, z);
        bed.receiveShadow = true;
        wb.group.add(bed);
        for (const [w, d, ox, oz] of [[2.8, 0.12, 0, 1.35], [2.8, 0.12, 0, -1.35], [0.12, 2.8, 1.35, 0], [0.12, 2.8, -1.35, 0]] as [number, number, number, number][]) {
          const b = new THREE.Mesh(new THREE.BoxGeometry(w, 0.3, d), edge);
          b.position.set(x + ox, y + 0.15, z + oz);
          b.castShadow = true;
          wb.group.add(b);
        }
        for (let k = 0; k < 3; k++) {
          const furrow = new THREE.Mesh(new THREE.BoxGeometry(2.3, 0.05, 0.12), wb.mat(0x4a3220, 1));
          furrow.position.set(x, y + 0.26, z - 0.8 + k * 0.8);
          wb.group.add(furrow);
        }
        const idx = plotSpots.length;
        plotSpots.push({ x, z });
        wb.interact({ id: `plot_${idx}`, kind: "plot", x, z, y: y + 0.4, r: 1.7, label: `Garden plot ${idx + 1}`, data: { index: idx } });
      }
    // garden fence around plots with opening facing the house
    const gx0 = L.plots.x - 7.4;
    const gx1 = L.plots.x + 7.4;
    const gz0 = L.plots.z - 4;
    const gz1 = L.plots.z + 4;
    wb.fence(gx0, gz0, gx1, gz0, { height: 0.9, spacing: 1.8 });
    wb.fence(gx0, gz0, gx0, gz1, { height: 0.9, spacing: 1.8 });
    wb.fence(gx0, gz1, gx1 - 3, gz1, { height: 0.9, spacing: 1.8 });
    wb.fence(gx1, gz0, gx1, gz1, { height: 0.9, spacing: 1.8 });
    wb.signBoard("Garden", gx1 - 1.5, gz1 + 1.4, 0);
    // compost + tool shed
    const shed = new THREE.Group();
    const body = new THREE.Mesh(new THREE.BoxGeometry(2.2, 2.2, 1.8), wb.mat(0x9ad0c0, 0.7));
    body.position.y = 1.1;
    shed.add(body);
    const roof = new THREE.Mesh(new THREE.BoxGeometry(2.6, 0.12, 2.2), wb.mat(0x6a5560, 0.8));
    roof.position.y = 2.3;
    roof.rotation.x = 0.2;
    shed.add(roof);
    const door = new THREE.Mesh(new THREE.BoxGeometry(0.9, 1.7, 0.05), wb.mat(0xffffff, 0.6));
    door.position.set(0, 0.85, 0.92);
    shed.add(door);
    const sx = gx0 - 2;
    const sz = L.plots.z;
    shed.position.set(sx, heightAt(sx, sz), sz);
    shed.rotation.y = Math.PI / 2;
    shed.traverse((o) => ((o as THREE.Mesh).castShadow = true));
    wb.group.add(shed);
    wb.collider(sx, 1.1, sz, 0.9, 1.1, 1.1);
  }

  // ---------- orchard (free apples) ----------
  for (let row = 0; row < 3; row++)
    for (let col = 0; col < 4; col++) {
      const x = L.orchard.x - 7.5 + col * 5;
      const z = L.orchard.z - 5 + row * 5;
      const y = heightAt(x, z);
      const tree = new THREE.Group();
      const trunk = new THREE.Mesh(new THREE.CylinderGeometry(0.14, 0.2, 1.6, 8), wb.mat(0x6a4a32, 0.95));
      trunk.position.y = 0.8;
      tree.add(trunk);
      const crown = new THREE.Mesh(new THREE.IcosahedronGeometry(1.2, 2), wb.mat(0x5aaa4a, 0.85));
      crown.position.y = 2.1;
      crown.scale.set(1.1, 0.9, 1.1);
      tree.add(crown);
      const apples = new THREE.Group();
      for (let k = 0; k < 8; k++) {
        const a = (k / 8) * Math.PI * 2;
        const ap = new THREE.Mesh(new THREE.SphereGeometry(0.09, 8, 6), wb.mat(0xd83a3a, 0.4));
        ap.position.set(Math.cos(a) * 1.05, 1.7 + (k % 3) * 0.3, Math.sin(a) * 1.05);
        apples.add(ap);
      }
      tree.add(apples);
      tree.position.set(x, y, z);
      tree.traverse((o) => ((o as THREE.Mesh).castShadow = true));
      wb.group.add(tree);
      wb.collider(x, y + 0.8, z, 0.22, 0.8, 0.22);
      const id = `apple_${row}_${col}`;
      resources.push({ id, res: "apple", x, z, mesh: apples });
      wb.interact({ id, kind: "apple_tree", x, z, y: y + 1.8, r: 1.7, label: "Pick apples", data: { node: id } });
    }

  // ---------- town ----------
  const T = L.town;
  wb.groundDisc(T.x, T.z, 22, cobble, 0.05, 64);
  wb.surface("stone", 6, (x, z) => Math.hypot(x - T.x, z - T.z) < 22);
  // fountain
  {
    const g = new THREE.Group();
    const basin = new THREE.Mesh(new THREE.CylinderGeometry(3.2, 3.4, 0.7, 32, 1, true), wb.mat(0xf0ece4, 0.5, { side: THREE.DoubleSide }));
    basin.position.y = 0.35;
    g.add(basin);
    const rim = new THREE.Mesh(new THREE.TorusGeometry(3.25, 0.18, 8, 40), wb.mat(0xf8f4ee, 0.4));
    rim.rotation.x = Math.PI / 2;
    rim.position.y = 0.72;
    g.add(rim);
    const water = new THREE.Mesh(new THREE.CircleGeometry(3.15, 32), new THREE.MeshStandardMaterial({ color: 0x5ac8e0, roughness: 0.05, metalness: 0.2, transparent: true, opacity: 0.85 }));
    water.rotation.x = -Math.PI / 2;
    water.position.y = 0.55;
    g.add(water);
    const column = new THREE.Mesh(new THREE.CylinderGeometry(0.3, 0.45, 2.2, 16), wb.mat(0xf0ece4, 0.5));
    column.position.y = 1.1;
    g.add(column);
    const bowl = new THREE.Mesh(new THREE.SphereGeometry(1.0, 20, 10, 0, Math.PI * 2, Math.PI / 2, Math.PI / 2), wb.mat(0xf0ece4, 0.5, { side: THREE.DoubleSide }));
    bowl.position.y = 2.3;
    g.add(bowl);
    const jets: THREE.Mesh[] = [];
    for (let k = 0; k < 8; k++) {
      const drop = new THREE.Mesh(new THREE.SphereGeometry(0.08, 6, 5), new THREE.MeshStandardMaterial({ color: 0xbfefff, transparent: true, opacity: 0.8 }));
      g.add(drop);
      jets.push(drop);
    }
    g.position.set(T.x, heightAt(T.x, T.z), T.z);
    wb.group.add(g);
    wb.collider(T.x, 0.5, T.z, 3.3, 0.5, 3.3);
    wb.updaters.push((t) => {
      jets.forEach((d, k) => {
        const life = (t * 0.9 + k / jets.length) % 1;
        const a = (k / jets.length) * Math.PI * 2;
        const r = 0.3 + life * 1.9;
        d.position.set(Math.cos(a) * r, 2.5 + Math.sin(life * Math.PI) * 0.9 - life * 1.6, Math.sin(a) * r);
      });
    });
  }
  // notice board (weekly shows + town requests)
  {
    const x = T.x + 6;
    const z = T.z + 4;
    const g = new THREE.Group();
    const wood = wb.mat(0x7a5536, 0.85);
    for (const sx of [-1.1, 1.1]) {
      const p = new THREE.Mesh(new THREE.BoxGeometry(0.14, 2.6, 0.14), wood);
      p.position.set(sx, 1.3, 0);
      g.add(p);
    }
    const board = new THREE.Mesh(new THREE.BoxGeometry(2.2, 1.4, 0.08), wb.mat(0xc8a070, 0.9));
    board.position.y = 1.7;
    g.add(board);
    for (let k = 0; k < 5; k++) {
      const paper = new THREE.Mesh(new THREE.PlaneGeometry(0.45, 0.55), wb.mat([0xffffff, 0xfff4d0, 0xffe0ea][k % 3]!, 0.9));
      paper.position.set(-0.8 + k * 0.4, 1.7 + (k % 2) * 0.2 - 0.1, 0.05);
      paper.rotation.z = (k - 2) * 0.05;
      g.add(paper);
    }
    const roof = new THREE.Mesh(new THREE.BoxGeometry(2.6, 0.1, 0.6), wb.mat(0x8a6670, 0.8));
    roof.position.set(0, 2.65, 0);
    g.add(roof);
    g.position.set(x, heightAt(x, z), z);
    g.rotation.y = Math.atan2(T.x - x, T.z - z) + Math.PI;
    g.traverse((o) => ((o as THREE.Mesh).castShadow = true));
    wb.group.add(g);
    wb.collider(x, 1.3, z, 1.2, 1.3, 0.2, g.rotation.y);
    wb.interact({ id: "notice_board", kind: "notice_board", x, z, y: 1.8, r: 2.2, label: "Read the town notice board" });
  }
  // lamp posts + benches
  for (let k = 0; k < 8; k++) {
    const a = (k / 8) * Math.PI * 2 + 0.2;
    const x = T.x + Math.cos(a) * 9.5;
    const z = T.z + Math.sin(a) * 9.5;
    lampPost(wb, x, z);
    if (k % 2 === 0) bench(wb, T.x + Math.cos(a + 0.35) * 8, T.z + Math.sin(a + 0.35) * 8, -a + Math.PI / 2 - 0.35);
  }
  // shops
  for (const s of SHOP_LAYOUT) {
    const a = (s.angle * Math.PI) / 180;
    const x = T.x + Math.cos(a) * s.r;
    const z = T.z + Math.sin(a) * s.r;
    // face the plaza: local +Z → toward center
    const yaw = Math.atan2(T.x - x, T.z - z);
    const info = shopBuilding(wb, x, z, yaw, s.name, s.color, s.accent, s.shop);
    npcSpots.push({ id: s.npc, x: info.npc.x, z: info.npc.z, yaw: yaw });
    wb.interact({ id: `shop_${s.shop}`, kind: "shop", x: info.front.x, z: info.front.z, y: 1.3, r: 2.2, label: s.name, data: { shop: s.shop, npc: s.npc } });
  }
  // apartments (west) and a little subdivision (north-west)
  for (let k = 0; k < 3; k++) {
    const x = T.x - 34;
    const z = T.z - 12 + k * 12;
    apartment(wb, x, z, Math.PI / 2, [0xf6d8e0, 0xd8e8f6, 0xf6eed8][k]!);
  }
  for (let k = 0; k < 5; k++) {
    const x = T.x - 26 + k * 10;
    const z = T.z - 34;
    cottage(wb, x, z, 0, [0xfde2e4, 0xe2f0cb, 0xcde7f0, 0xfff1c1, 0xe8dff5][k]!);
  }
  road([[T.x, T.z - 20], [T.x, T.z - 30]], 4);
  road([[T.x - 30, T.z - 30], [T.x + 20, T.z - 30]], 4);
  road([[T.x - 20, T.z], [T.x - 30, T.z]], 4);

  // ---------- neighbor farms ----------
  const farmDefs: [keyof typeof L.farms, string, number][] = [
    ["heather", "heather", 0xf2b8c6],
    ["arianna", "arianna", 0xb8d8f2],
    ["liz", "liz", 0xf2e0b8],
  ];
  for (const [key, npc, color] of farmDefs) {
    const f = L.farms[key];
    cottage(wb, f.x - 4, f.z - 3, 0, color);
    // small red barn
    const bx = f.x + 6;
    const bz = f.z - 2;
    wb.box(wb.group, 6, 4, 5, wb.mat(0xc8505a, 0.75, { map: Textures.wood }), bx, heightAt(bx, bz) + 2, bz, { collide: true });
    const roof = new THREE.Mesh(new THREE.ConeGeometry(4.6, 2, 4), wb.mat(0x5a5560, 0.8));
    roof.rotation.y = Math.PI / 4;
    roof.scale.set(1, 1, 0.85);
    roof.position.set(bx, heightAt(bx, bz) + 5, bz);
    roof.castShadow = true;
    wb.group.add(roof);
    // crop rows
    for (let r = 0; r < 4; r++) {
      const rz = f.z + 6 + r * 1.4;
      const row = new THREE.Mesh(new THREE.BoxGeometry(10, 0.35, 0.5), wb.mat(0x5aa84e, 0.85));
      row.position.set(f.x, heightAt(f.x, rz) + 0.18, rz);
      wb.group.add(row);
    }
    wb.fence(f.x - 11, f.z - 9, f.x + 11, f.z - 9);
    wb.fence(f.x + 11, f.z - 9, f.x + 11, f.z + 12);
    npcSpots.push({ id: npc, x: f.x + 1, z: f.z + 3.5, yaw: 0 });
    wb.label(`${npc[0]!.toUpperCase()}${npc.slice(1)}’s Farm`, f.x - 4, 6.2 + heightAt(f.x, f.z), f.z - 3, 0.9);
  }

  // ---------- show grounds hosts (NPC positions) ----------
  const sg = L.showGrounds;
  npcSpots.push({ id: "hilary", x: sg.jump.x - 4, z: sg.jump.z - 20, yaw: 0 });
  npcSpots.push({ id: "abby", x: sg.dressage.x + 4, z: sg.dressage.z - 18, yaw: 0 });
  npcSpots.push({ id: "olivia", x: sg.barrel.x + 4, z: sg.barrel.z + 20, yaw: Math.PI });
  npcSpots.push({ id: "bob", x: L.racetrack.x + 6, z: L.racetrack.z - L.racetrack.rz - 6, yaw: 0 });
  // Stablehands waiting to be hired
  npcSpots.push({ id: "danny", x: T.x + Math.cos((185 * Math.PI) / 180) * 12 + 2, z: T.z + Math.sin((185 * Math.PI) / 180) * 12 + 2.5, yaw: 0 });
  npcSpots.push({ id: "joe", x: L.racetrack.x + 9, z: L.racetrack.z - L.racetrack.rz - 6, yaw: 0 });
  npcSpots.push({ id: "addie", x: sg.dressage.x + 7, z: sg.dressage.z - 18, yaw: 0 });
  npcSpots.push({ id: "caroline", x: sg.barrel.x + 7, z: sg.barrel.z + 20, yaw: Math.PI });
  for (const [k, p] of Object.entries({ jump: sg.jump, dressage: sg.dressage, barrel: sg.barrel })) {
    const zOff = k === "barrel" ? 21 : -21;
    wb.signBoard(
      k === "jump" ? "Show Jumping" : k === "dressage" ? "Dressage" : "Barrel Racing",
      p.x - 8,
      p.z + zOff,
      k === "barrel" ? Math.PI : 0,
      "Entries open daily",
    );
  }

  // ---------- beach ----------
  {
    const b = L.beach;
    const umbrellaCols = [0xff8ab0, 0x6ac8d8, 0xffe066, 0xc09aff];
    for (let k = 0; k < 6; k++) {
      const x = b.x - 25 + k * 9;
      const z = b.z - 4 + (k % 2) * 3;
      const y = heightAt(x, z);
      const pole = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.04, 2.4, 6), wb.mat(0xffffff, 0.5));
      pole.position.set(x, y + 1.2, z);
      wb.group.add(pole);
      const top = new THREE.Mesh(new THREE.ConeGeometry(1.5, 0.6, 12, 1, true), wb.mat(umbrellaCols[k % 4]!, 0.6, { side: THREE.DoubleSide }));
      top.position.set(x, y + 2.4, z);
      top.castShadow = true;
      wb.group.add(top);
      const towel = new THREE.Mesh(new THREE.PlaneGeometry(0.9, 1.8), wb.mat(umbrellaCols[(k + 1) % 4]!, 0.9));
      towel.rotation.x = -Math.PI / 2;
      towel.position.set(x + 1.2, y + 0.04, z + 0.5);
      wb.group.add(towel);
    }
    // lifeguard tower
    const lx = b.x + 12;
    const lz = b.z + 2;
    const ly = heightAt(lx, lz);
    for (const [ox, oz] of [[-0.8, -0.8], [0.8, -0.8], [-0.8, 0.8], [0.8, 0.8]]) {
      const leg = new THREE.Mesh(new THREE.BoxGeometry(0.15, 2.6, 0.15), wb.mat(0xffffff, 0.6));
      leg.position.set(lx + ox!, ly + 1.3, lz + oz!);
      wb.group.add(leg);
    }
    wb.box(wb.group, 2, 1.3, 2, wb.mat(0xe85a6a, 0.6), lx, ly + 3.2, lz);
    wb.collider(lx, ly + 1.3, lz, 1, 1.3, 1);
    // pier
    const px = b.x - 6;
    for (let k = 0; k < 10; k++) {
      const pz = L.oceanZ - 8 + k * 2;
      const plank = new THREE.Mesh(new THREE.BoxGeometry(2.4, 0.15, 2), new THREE.MeshStandardMaterial({ color: 0xffffff, map: cloneTex(Textures.planks, 1, 1), roughness: 0.8 }));
      plank.position.set(px, WATER_LEVEL + 0.65, pz);
      plank.castShadow = true;
      plank.receiveShadow = true;
      wb.group.add(plank);
      for (const sx of [-1.1, 1.1]) {
        const pile = new THREE.Mesh(new THREE.CylinderGeometry(0.12, 0.12, 2.5, 8), wb.mat(0x7a5536, 0.9));
        pile.position.set(px + sx, WATER_LEVEL - 0.3, pz);
        wb.group.add(pile);
      }
    }
    wb.collider(px, WATER_LEVEL + 0.65, L.oceanZ + 1, 1.2, 0.08, 10);
    wb.surface("wood", 8, (x, z) => Math.abs(x - px) < 1.2 && z > L.oceanZ - 9 && z < L.oceanZ + 11);
    for (let k = 0; k < 8; k++) {
      const x = b.x - 30 + k * 7 + Math.sin(k) * 2;
      const z = b.z + 4 + Math.cos(k * 1.7) * 2;
      const shell = new THREE.Mesh(new THREE.SphereGeometry(0.12, 8, 6, 0, Math.PI * 2, 0, Math.PI / 2), wb.mat([0xffd8e0, 0xfff0d8, 0xe0f0ff][k % 3]!, 0.5));
      shell.scale.set(1, 0.6, 1.2);
      shell.position.set(x, heightAt(x, z) + 0.02, z);
      wb.group.add(shell);
      const id = `shell_${k}`;
      resources.push({ id, res: "shell", x, z, mesh: shell });
      wb.interact({ id, kind: "resource", x, z, y: heightAt(x, z) + 0.3, r: 1.3, label: "Pick up seashell", data: { node: id } });
    }
    wb.signBoard("Silver Beach", b.x + 18, b.z - 12, 0, "Swim at your own risk");
  }

  // ---------- forest resources ----------
  {
    const fr = L.forest;
    const rng = mulberry(7);
    for (let k = 0; k < 8; k++) {
      const a = rng() * Math.PI * 2;
      const r = 6 + rng() * (fr.r - 8);
      const x = fr.x + Math.cos(a) * r;
      const z = fr.z + Math.sin(a) * r;
      const log = new THREE.Mesh(new THREE.CylinderGeometry(0.3, 0.35, 2.4, 10), wb.mat(0x7a5536, 0.95, { map: Textures.wood }));
      log.rotation.z = Math.PI / 2;
      log.rotation.y = rng() * Math.PI;
      log.position.set(x, heightAt(x, z) + 0.3, z);
      log.castShadow = true;
      wb.group.add(log);
      const id = `wood_${k}`;
      resources.push({ id, res: "wood", x, z, mesh: log });
      wb.interact({ id, kind: "resource", x, z, y: heightAt(x, z) + 0.6, r: 1.8, label: "Gather firewood", data: { node: id } });
    }
    for (let k = 0; k < 8; k++) {
      const a = rng() * Math.PI * 2;
      const r = 4 + rng() * (fr.r - 6);
      const x = fr.x + Math.cos(a) * r;
      const z = fr.z + Math.sin(a) * r;
      const herb = new THREE.Group();
      for (let j = 0; j < 5; j++) {
        const leaf = new THREE.Mesh(new THREE.SphereGeometry(0.16, 6, 5), wb.mat(0x3ab070, 0.8));
        leaf.scale.set(0.6, 1.4, 0.6);
        leaf.position.set(Math.cos(j) * 0.15, 0.2, Math.sin(j) * 0.15);
        leaf.rotation.z = Math.cos(j) * 0.5;
        herb.add(leaf);
      }
      const bloom = new THREE.Mesh(new THREE.SphereGeometry(0.07, 6, 5), wb.mat(0xb07aff, 0.5));
      bloom.position.y = 0.42;
      herb.add(bloom);
      herb.position.set(x, heightAt(x, z), z);
      wb.group.add(herb);
      const id = `herb_${k}`;
      resources.push({ id, res: "herb", x, z, mesh: herb });
      wb.interact({ id, kind: "resource", x, z, y: heightAt(x, z) + 0.4, r: 1.4, label: "Pick wild herbs", data: { node: id } });
    }
    for (let k = 0; k < 6; k++) {
      const a = rng() * Math.PI * 2;
      const r = 3 + rng() * (fr.r - 5);
      const x = fr.x + Math.cos(a) * r;
      const z = fr.z + Math.sin(a) * r;
      const m = new THREE.Group();
      for (let j = 0; j < 3; j++) {
        const stem = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.04, 0.16, 6), wb.mat(0xf8f0e0, 0.7));
        stem.position.set(j * 0.12 - 0.12, 0.08, (j % 2) * 0.1);
        m.add(stem);
        const cap = new THREE.Mesh(new THREE.SphereGeometry(0.09, 10, 6, 0, Math.PI * 2, 0, Math.PI / 2), wb.mat(0xe04848, 0.5));
        cap.position.set(j * 0.12 - 0.12, 0.15, (j % 2) * 0.1);
        m.add(cap);
      }
      m.position.set(x, heightAt(x, z), z);
      wb.group.add(m);
      const id = `mush_${k}`;
      resources.push({ id, res: "mushroom", x, z, mesh: m });
      wb.interact({ id, kind: "resource", x, z, y: heightAt(x, z) + 0.3, r: 1.3, label: "Collect mushrooms", data: { node: id } });
    }
  }

  // ---------- caves ----------
  {
    const c = L.caves;
    const rock = new THREE.MeshStandardMaterial({ color: 0x8a847c, roughness: 0.95, map: cloneTex(Textures.stone, 3, 2), side: THREE.DoubleSide });
    // tunnel (east into the cliff): walls + ceiling of rock
    const tx0 = c.x - 4;
    const tx1 = c.x + 14;
    const halfW = 3.2;
    for (const s of [-1, 1]) {
      const w = new THREE.Mesh(new THREE.BoxGeometry(tx1 - tx0, 5, 1.5), rock);
      w.position.set((tx0 + tx1) / 2, heightAt(c.x, c.z) + 2.5, c.z + s * (halfW + 0.75));
      w.castShadow = true;
      wb.group.add(w);
      wb.collider((tx0 + tx1) / 2, heightAt(c.x, c.z) + 2.5, c.z + s * (halfW + 0.75), (tx1 - tx0) / 2, 2.5, 0.75);
    }
    const ceil = new THREE.Mesh(new THREE.BoxGeometry(tx1 - tx0, 1.5, halfW * 2 + 3), rock);
    ceil.position.set((tx0 + tx1) / 2, heightAt(c.x, c.z) + 5.4, c.z);
    ceil.castShadow = true;
    wb.group.add(ceil);
    wb.collider((tx0 + tx1) / 2, heightAt(c.x, c.z) + 5.4, c.z, (tx1 - tx0) / 2, 0.75, halfW + 1.5);
    const back = new THREE.Mesh(new THREE.BoxGeometry(1.5, 5, halfW * 2 + 3), rock);
    back.position.set(tx1 + 0.75, heightAt(c.x, c.z) + 2.5, c.z);
    wb.group.add(back);
    wb.collider(tx1 + 0.75, heightAt(c.x, c.z) + 2.5, c.z, 0.75, 2.5, halfW + 1.5);
    // boulders framing the mouth
    for (const [ox, oz, s] of [[-4, -5, 2.4], [-4.5, 5, 2.2], [-3, 0, 0], [-2, -7, 1.6], [-2, 7.5, 1.8]] as [number, number, number][]) {
      if (!s) continue;
      const b = new THREE.Mesh(new THREE.DodecahedronGeometry(s, 1), rock);
      b.position.set(c.x + ox, heightAt(c.x + ox, c.z + oz) + s * 0.6, c.z + oz);
      b.castShadow = true;
      wb.group.add(b);
    }
    // stalactites
    for (let k = 0; k < 10; k++) {
      const st = new THREE.Mesh(new THREE.ConeGeometry(0.2, 1.1, 6), rock);
      st.rotation.x = Math.PI;
      st.position.set(tx0 + 2 + k * 1.6, heightAt(c.x, c.z) + 4.1, c.z + Math.sin(k * 2.1) * 2);
      wb.group.add(st);
    }
    const crystalCols = [0x9ad8ff, 0xd8a8ff, 0x8affd8];
    for (let k = 0; k < 6; k++) {
      const x = tx0 + 4 + k * 2;
      const z = c.z + (k % 2 ? -2.3 : 2.3);
      const g = new THREE.Group();
      for (let j = 0; j < 4; j++) {
        const cr = new THREE.Mesh(new THREE.OctahedronGeometry(0.22, 0), new THREE.MeshStandardMaterial({ color: crystalCols[k % 3], emissive: crystalCols[k % 3], emissiveIntensity: 0.55, roughness: 0.15, metalness: 0.1 }));
        cr.scale.set(0.7, 2.0, 0.7);
        cr.position.set(Math.cos(j * 1.6) * 0.18, 0.35, Math.sin(j * 1.6) * 0.18);
        cr.rotation.z = Math.cos(j) * 0.4;
        g.add(cr);
      }
      g.position.set(x, heightAt(c.x, c.z), z);
      wb.group.add(g);
      const id = `crystal_${k}`;
      resources.push({ id, res: "crystal", x, z, mesh: g });
      wb.interact({ id, kind: "resource", x, z, y: heightAt(c.x, c.z) + 0.6, r: 1.5, label: "Chip a crystal", data: { node: id } });
    }
    const glow = new THREE.PointLight(0x9ac8ff, 2.2, 16, 1.6);
    glow.position.set(c.x + 6, heightAt(c.x, c.z) + 3, c.z);
    wb.group.add(glow);
    wb.surface("stone", 8, (x, z) => x > tx0 - 1 && x < tx1 && Math.abs(z - c.z) < halfW + 0.5);
    wb.signBoard("Echo Caves", c.x - 8, c.z - 7, -Math.PI / 2);
  }

  // ---------- gem mines ----------
  {
    const m = L.mines;
    const y = heightAt(m.x, m.z);
    const timber = wb.mat(0x6a4a32, 0.9, { map: Textures.wood });
    const rock = new THREE.MeshStandardMaterial({ color: 0x7a6a5c, roughness: 0.95, map: cloneTex(Textures.stone, 3, 2) });
    // hill with entrance facing north (toward road)
    const hill = new THREE.Mesh(new THREE.SphereGeometry(11, 24, 14, 0, Math.PI * 2, 0, Math.PI / 2), rock);
    hill.scale.set(1.3, 0.75, 1);
    hill.position.set(m.x, y - 0.5, m.z - 14);
    hill.castShadow = true;
    hill.receiveShadow = true;
    wb.group.add(hill);
    wb.collider(m.x, y + 3, m.z - 14, 12, 3.5, 9);
    // timber portal
    for (const sx of [-1.8, 1.8]) wb.box(wb.group, 0.35, 3.2, 0.35, timber, m.x + sx, y + 1.6, m.z - 5, { collide: true });
    wb.box(wb.group, 4.2, 0.4, 0.4, timber, m.x, y + 3.3, m.z - 5);
    const dark = new THREE.Mesh(new THREE.PlaneGeometry(3.2, 3), wb.mat(0x0a0806, 1));
    dark.position.set(m.x, y + 1.5, m.z - 5.1);
    wb.group.add(dark);
    wb.label("Gem Mines", m.x, y + 4.3, m.z - 4.8, 0.8);
    // rails + cart
    for (const sx of [-0.5, 0.5]) {
      const rail = new THREE.Mesh(new THREE.BoxGeometry(0.06, 0.06, 10), wb.mat(0x5a5a60, 0.4, { metalness: 0.8 }));
      rail.position.set(m.x + sx, y + 0.08, m.z);
      wb.group.add(rail);
    }
    for (let k = 0; k < 10; k++) wb.box(wb.group, 1.4, 0.06, 0.2, timber, m.x, y + 0.03, m.z - 4.5 + k, { cast: false });
    const cart = new THREE.Group();
    const tub = new THREE.Mesh(new THREE.BoxGeometry(1.2, 0.7, 1.6), wb.mat(0x6a5040, 0.7, { metalness: 0.4 }));
    tub.position.y = 0.6;
    cart.add(tub);
    for (let k = 0; k < 6; k++) {
      const ore = new THREE.Mesh(new THREE.DodecahedronGeometry(0.18, 0), wb.mat([0xe04060, 0x4060e0, 0x40c070][k % 3]!, 0.3));
      ore.position.set((k % 3) * 0.3 - 0.3, 1.0, Math.floor(k / 3) * 0.4 - 0.2);
      cart.add(ore);
    }
    cart.position.set(m.x, y, m.z + 1);
    cart.traverse((o) => ((o as THREE.Mesh).castShadow = true));
    wb.group.add(cart);
    wb.collider(m.x, y + 0.6, m.z + 1, 0.6, 0.6, 0.8);
    // gem veins around the quarry
    const gemDefs: [ResourceNode["res"], number][] = [["ruby", 0xe0405a], ["sapphire", 0x4a6ae8], ["emerald", 0x3ac070]];
    for (let k = 0; k < 9; k++) {
      const a = Math.PI * (0.15 + (k / 8) * 0.7);
      const x = m.x + Math.cos(a + Math.PI) * 9;
      const z = m.z - 6 - Math.sin(a) * 3 + 2;
      const [res, colr] = gemDefs[k % 3]!;
      const g = new THREE.Group();
      const boulder = new THREE.Mesh(new THREE.DodecahedronGeometry(0.8, 0), rock);
      boulder.position.y = 0.5;
      g.add(boulder);
      for (let j = 0; j < 3; j++) {
        const gem = new THREE.Mesh(new THREE.OctahedronGeometry(0.18, 0), new THREE.MeshStandardMaterial({ color: colr, emissive: colr, emissiveIntensity: 0.35, roughness: 0.1, metalness: 0.3 }));
        gem.position.set(Math.cos(j * 2.1) * 0.55, 0.65 + j * 0.12, Math.sin(j * 2.1) * 0.55);
        g.add(gem);
      }
      g.position.set(x, heightAt(x, z), z);
      g.traverse((o) => ((o as THREE.Mesh).castShadow = true));
      wb.group.add(g);
      wb.collider(x, heightAt(x, z) + 0.5, z, 0.7, 0.5, 0.7);
      const id = `gem_${k}`;
      resources.push({ id, res, x, z, mesh: g });
      wb.interact({ id, kind: "resource", x, z, y: heightAt(x, z) + 1, r: 1.9, label: `Mine ${res}`, data: { node: id } });
    }
    for (let k = 0; k < 3; k++) lampPost(wb, m.x - 6 + k * 6, m.z + 5);
  }

  // ---------- far show grounds (trailer only) ----------
  for (const fs of Object.values(L.farShows)) {
    const ringR = 26;
    for (let k = 0; k < 24; k++) {
      const a0 = (k / 24) * Math.PI * 2;
      const a1 = ((k + 1) / 24) * Math.PI * 2;
      wb.fence(fs.x + Math.cos(a0) * ringR, fs.z + Math.sin(a0) * ringR, fs.x + Math.cos(a1) * ringR, fs.z + Math.sin(a1) * ringR, { color: 0xf0d8e0 });
    }
    wb.label(fs.name, fs.x, heightAt(fs.x, fs.z) + 7, fs.z - 20, 1.3, "#7a3a8a");
    // bunting poles
    for (let k = 0; k < 8; k++) {
      const a = (k / 8) * Math.PI * 2;
      const x = fs.x + Math.cos(a) * 23;
      const z = fs.z + Math.sin(a) * 23;
      const pole = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.06, 4, 6), wb.mat(0xffffff, 0.5));
      pole.position.set(x, heightAt(x, z) + 2, z);
      wb.group.add(pole);
      const flag = new THREE.Mesh(new THREE.PlaneGeometry(0.8, 0.5), wb.mat([0xff8ab0, 0x6ac8d8, 0xffe066][k % 3]!, 0.6, { side: THREE.DoubleSide }));
      flag.position.set(x + 0.4, heightAt(x, z) + 3.6, z);
      wb.group.add(flag);
    }
  }

  return { npcSpots, resources, plotSpots, cropRoot, setFarmName: (n) => setFarmName(n) };
}

function distToSeg(x: number, z: number, ax: number, az: number, bx: number, bz: number) {
  const abx = bx - ax;
  const abz = bz - az;
  const t = Math.max(0, Math.min(1, ((x - ax) * abx + (z - az) * abz) / (abx * abx + abz * abz)));
  return Math.hypot(x - (ax + abx * t), z - (az + abz * t));
}

export function mulberry(seed: number) {
  let a = seed;
  return () => {
    a |= 0;
    a = (a + 0x6d2b79f5) | 0;
    let t = Math.imul(a ^ (a >>> 15), 1 | a);
    t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
}

function lampPost(wb: WorldBuilder, x: number, z: number) {
  const y = heightAt(x, z);
  const pole = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.09, 3.2, 8), wb.mat(0x2a3a3a, 0.4, { metalness: 0.6 }));
  pole.position.set(x, y + 1.6, z);
  pole.castShadow = true;
  wb.group.add(pole);
  const lamp = new THREE.Mesh(new THREE.SphereGeometry(0.22, 12, 10), new THREE.MeshStandardMaterial({ color: 0xfff4d8, emissive: 0xffd890, emissiveIntensity: 0.9 }));
  lamp.position.set(x, y + 3.3, z);
  wb.group.add(lamp);
  wb.collider(x, y + 1.6, z, 0.1, 1.6, 0.1);
}

function bench(wb: WorldBuilder, x: number, z: number, yaw: number) {
  const g = new THREE.Group();
  const wood = wb.mat(0x9a6e48, 0.8);
  const seat = new THREE.Mesh(new THREE.BoxGeometry(1.8, 0.08, 0.5), wood);
  seat.position.y = 0.45;
  g.add(seat);
  const back = new THREE.Mesh(new THREE.BoxGeometry(1.8, 0.45, 0.06), wood);
  back.position.set(0, 0.75, -0.24);
  g.add(back);
  for (const sx of [-0.8, 0.8]) {
    const leg = new THREE.Mesh(new THREE.BoxGeometry(0.08, 0.45, 0.45), wb.mat(0x2a3a3a, 0.4, { metalness: 0.6 }));
    leg.position.set(sx, 0.22, 0);
    g.add(leg);
  }
  g.position.set(x, heightAt(x, z), z);
  g.rotation.y = yaw;
  g.traverse((o) => ((o as THREE.Mesh).castShadow = true));
  wb.group.add(g);
  wb.collider(x, heightAt(x, z) + 0.45, z, 0.9, 0.45, 0.28, yaw);
}

/** Walk-up storefront facing local +Z, with a counter, awning, sign and themed display */
function shopBuilding(
  wb: WorldBuilder,
  x: number,
  z: number,
  yaw: number,
  name: string,
  color: number,
  accent: number,
  shop: ShopId,
) {
  const frame = { x, z, rotY: yaw };
  const g = new THREE.Group();
  const y = heightAt(x, z);
  g.position.set(x, y, z);
  g.rotation.y = yaw;
  wb.group.add(g);
  const W = 7;
  const D = 5;
  const H = 3.6;
  const walls = new THREE.MeshStandardMaterial({ color, roughness: 0.75, map: cloneTex(Textures.siding, 2, 1.2) });
  const trim = wb.mat(0xffffff, 0.5);
  // back + sides
  const put = (w: number, h: number, d: number, m: THREE.Material, lx: number, ly: number, lz: number, collide = true) => {
    const mesh = new THREE.Mesh(new THREE.BoxGeometry(w, h, d), m);
    mesh.position.set(lx, ly, lz);
    mesh.castShadow = true;
    mesh.receiveShadow = true;
    g.add(mesh);
    if (collide) {
      const p = localToWorld(lx, lz, frame);
      wb.collider(p.x, y + ly, p.z, w / 2, h / 2, d / 2, yaw);
    }
    return mesh;
  };
  put(W, H, 0.2, walls, 0, H / 2, -D / 2);
  put(0.2, H, D, walls, -W / 2, H / 2, 0);
  put(0.2, H, D, walls, W / 2, H / 2, 0);
  // front: pillars + low counter, open above for the walk-up window
  put(1.0, H, 0.25, walls, -W / 2 + 0.5, H / 2, D / 2);
  put(1.0, H, 0.25, walls, W / 2 - 0.5, H / 2, D / 2);
  put(W - 2, 0.6, 0.25, walls, 0, H - 0.3, D / 2, false);
  const counter = put(W - 2, 1.05, 0.7, wb.mat(0xffffff, 0.5), 0, 0.525, D / 2 - 0.1);
  void counter;
  put(W - 1.8, 0.08, 0.85, wb.mat(accent, 0.4), 0, 1.09, D / 2 - 0.1, false);
  // floor + interior back shelves
  put(W - 0.3, 0.06, D - 0.3, new THREE.MeshStandardMaterial({ color: 0xffffff, map: cloneTex(Textures.planks, 2, 2) }), 0, 0.03, 0, false);
  for (let k = 0; k < 3; k++) put(W - 1, 0.06, 0.5, wb.mat(0xe8d8c0, 0.7), 0, 1.0 + k * 0.7, -D / 2 + 0.4, false);
  // roof: gable along X
  const roofMat = new THREE.MeshStandardMaterial({ color: 0x8a6670, roughness: 0.8, map: cloneTex(Textures.shingles, 2, 1.5), side: THREE.DoubleSide });
  for (const s of [-1, 1]) {
    const r = new THREE.Mesh(new THREE.BoxGeometry(W + 0.8, 0.12, D / 2 / Math.cos(0.5) + 0.5), roofMat);
    r.position.set(0, H + Math.tan(0.5) * (D / 4) - 0.05, (s * D) / 4 + s * 0.15);
    r.rotation.x = s * 0.5;
    r.castShadow = true;
    g.add(r);
  }
  const gable = new THREE.Shape();
  gable.moveTo(-D / 2, 0);
  gable.lineTo(D / 2, 0);
  gable.lineTo(0, Math.tan(0.5) * (D / 2));
  gable.closePath();
  const gg = new THREE.ExtrudeGeometry(gable, { depth: 0.2, bevelEnabled: false });
  for (const s of [-1, 1]) {
    const gm = new THREE.Mesh(gg, walls);
    gm.rotation.y = Math.PI / 2;
    gm.position.set(s * (W / 2) - 0.1, H, 0);
    g.add(gm);
  }
  // striped awning
  const c = document.createElement("canvas");
  c.width = 256;
  c.height = 32;
  const ctx = c.getContext("2d")!;
  const ac = `#${accent.toString(16).padStart(6, "0")}`;
  for (let k = 0; k < 8; k++) {
    ctx.fillStyle = k % 2 ? "#ffffff" : ac;
    ctx.fillRect(k * 32, 0, 32, 32);
  }
  const atex = new THREE.CanvasTexture(c);
  atex.colorSpace = THREE.SRGBColorSpace;
  const awning = new THREE.Mesh(new THREE.PlaneGeometry(W - 1.6, 1.6), new THREE.MeshStandardMaterial({ map: atex, side: THREE.DoubleSide, roughness: 0.7 }));
  awning.position.set(0, H - 0.75, D / 2 + 0.75);
  awning.rotation.x = -Math.PI / 2 + 0.45;
  awning.castShadow = true;
  g.add(awning);
  // sign
  const sc = document.createElement("canvas");
  sc.width = 512;
  sc.height = 112;
  const sctx = sc.getContext("2d")!;
  sctx.fillStyle = "#fffaf2";
  sctx.fillRect(0, 0, 512, 112);
  sctx.strokeStyle = ac;
  sctx.lineWidth = 10;
  sctx.strokeRect(5, 5, 502, 102);
  sctx.fillStyle = ac;
  sctx.font = "bold 50px Georgia, serif";
  sctx.textAlign = "center";
  sctx.textBaseline = "middle";
  sctx.fillText(name, 256, 60);
  const stex = new THREE.CanvasTexture(sc);
  stex.colorSpace = THREE.SRGBColorSpace;
  const sign = new THREE.Mesh(new THREE.PlaneGeometry(4.4, 0.95), new THREE.MeshStandardMaterial({ map: stex, roughness: 0.6 }));
  sign.position.set(0, H + 0.62, D / 2 + 0.08);
  g.add(sign);
  const signBack = new THREE.Mesh(new THREE.BoxGeometry(4.6, 1.1, 0.1), trim);
  signBack.position.set(0, H + 0.62, D / 2 + 0.01);
  g.add(signBack);
  // themed display
  const disp = new THREE.Group();
  g.add(disp);
  const onShelf = (k: number, mesh: THREE.Mesh) => {
    mesh.position.set(-W / 2 + 1 + (k % 6) * 1.0, 1.15 + Math.floor(k / 6) * 0.7, -D / 2 + 0.45);
    mesh.castShadow = true;
    disp.add(mesh);
  };
  for (let k = 0; k < 12; k++) {
    let mesh: THREE.Mesh;
    switch (shop) {
      case "treat":
        mesh = new THREE.Mesh(new THREE.CylinderGeometry(0.16, 0.16, 0.36, 12), new THREE.MeshStandardMaterial({ color: [0xff9ac0, 0xffe066, 0x9ae0ff, 0xc0ff9a][k % 4], transparent: true, opacity: 0.85, roughness: 0.1 }));
        break;
      case "tack":
        mesh = new THREE.Mesh(new THREE.TorusGeometry(0.16, 0.035, 6, 14), wb.mat([0x6a3a24, 0x2a2a2a, 0xe85a8a][k % 3]!, 0.5));
        break;
      case "clothes":
        mesh = new THREE.Mesh(new THREE.BoxGeometry(0.4, 0.5, 0.08), wb.mat([0xff8ab0, 0x6ac8d8, 0xffffff, 0xc09aff][k % 4]!, 0.8));
        break;
      case "equipment":
        mesh = new THREE.Mesh(new THREE.CylinderGeometry(0.15, 0.15, 0.4, 12), wb.mat([0x3a7ac8, 0xe85a5a][k % 2]!, 0.4, { metalness: 0.3 }));
        break;
      case "plant":
        mesh = new THREE.Mesh(new THREE.IcosahedronGeometry(0.2, 1), wb.mat([0x5aaa4a, 0x7ac85a, 0xff8ab0][k % 3]!, 0.8));
        break;
      default:
        mesh = new THREE.Mesh(new THREE.BoxGeometry(0.3, 0.3, 0.3), wb.mat(0xd8b070, 0.9));
    }
    onShelf(k, mesh);
  }
  // corral for horse market / breeder
  if (shop === "horse_market" || shop === "breeder") {
    const a = localToWorld(-W / 2 - 1, -D / 2 - 6, frame);
    const b = localToWorld(W / 2 + 1, -D / 2 - 6, frame);
    const c2 = localToWorld(W / 2 + 1, -D / 2 - 0.2, frame);
    const d2 = localToWorld(-W / 2 - 1, -D / 2 - 0.2, frame);
    wb.fence(a.x, a.z, b.x, b.z);
    wb.fence(b.x, b.z, c2.x, c2.z);
    wb.fence(d2.x, d2.z, a.x, a.z);
  }
  // planters at the pillars
  for (const s of [-1, 1]) {
    const pot = new THREE.Mesh(new THREE.CylinderGeometry(0.3, 0.22, 0.5, 12), wb.mat(accent, 0.6));
    pot.position.set(s * (W / 2 + 0.2), 0.25, D / 2 + 0.6);
    g.add(pot);
    const bush = new THREE.Mesh(new THREE.IcosahedronGeometry(0.42, 1), wb.mat(0x5aaa4a, 0.85));
    bush.position.set(s * (W / 2 + 0.2), 0.75, D / 2 + 0.6);
    g.add(bush);
  }
  const npc = localToWorld(0, D / 2 - 1.2, frame);
  const front = localToWorld(0, D / 2 + 1.5, frame);
  return { npc, front };
}

function apartment(wb: WorldBuilder, x: number, z: number, yaw: number, color: number) {
  const y = heightAt(x, z);
  const g = new THREE.Group();
  g.position.set(x, y, z);
  g.rotation.y = yaw;
  wb.group.add(g);
  const walls = new THREE.MeshStandardMaterial({ color, roughness: 0.8, map: cloneTex(Textures.brick, 3, 3) });
  const body = new THREE.Mesh(new THREE.BoxGeometry(9, 8, 6), walls);
  body.position.y = 4;
  body.castShadow = true;
  body.receiveShadow = true;
  g.add(body);
  wb.collider(x, y + 4, z, 4.5, 4, 3, yaw);
  for (let fl = 0; fl < 3; fl++)
    for (let k = 0; k < 4; k++) {
      const w = new THREE.Mesh(new THREE.PlaneGeometry(1.1, 1.3), wb.mat(0xbfe0f0, 0.15, { metalness: 0.3 }));
      w.position.set(-3.2 + k * 2.15, 1.6 + fl * 2.5, 3.01);
      g.add(w);
      const sill = new THREE.Mesh(new THREE.BoxGeometry(1.3, 0.1, 0.2), wb.mat(0xffffff, 0.5));
      sill.position.set(-3.2 + k * 2.15, 0.9 + fl * 2.5, 3.08);
      g.add(sill);
    }
  const door = new THREE.Mesh(new THREE.PlaneGeometry(1.4, 2.2), wb.mat(0x6aa9ad, 0.5));
  door.position.set(0, 1.1, 3.02);
  g.add(door);
  const cornice = new THREE.Mesh(new THREE.BoxGeometry(9.4, 0.4, 6.4), wb.mat(0xffffff, 0.5));
  cornice.position.y = 8.1;
  g.add(cornice);
}

function cottage(wb: WorldBuilder, x: number, z: number, yaw: number, color: number) {
  const y = heightAt(x, z);
  const g = new THREE.Group();
  g.position.set(x, y, z);
  g.rotation.y = yaw;
  wb.group.add(g);
  const walls = new THREE.MeshStandardMaterial({ color, roughness: 0.78, map: cloneTex(Textures.siding, 2, 1.2) });
  const body = new THREE.Mesh(new THREE.BoxGeometry(6, 3, 5), walls);
  body.position.y = 1.5;
  body.castShadow = true;
  body.receiveShadow = true;
  g.add(body);
  wb.collider(x, y + 1.5, z, 3, 1.5, 2.5, yaw);
  const roofMat = new THREE.MeshStandardMaterial({ color: 0x8a6670, roughness: 0.8, map: cloneTex(Textures.shingles, 2, 1.5), side: THREE.DoubleSide });
  for (const s of [-1, 1]) {
    const r = new THREE.Mesh(new THREE.BoxGeometry(6.6, 0.12, 3.3), roofMat);
    r.position.set(0, 3.75, s * 1.35);
    r.rotation.x = s * 0.6;
    r.castShadow = true;
    g.add(r);
  }
  const gable = new THREE.Shape();
  gable.moveTo(-2.5, 0);
  gable.lineTo(2.5, 0);
  gable.lineTo(0, 1.75);
  gable.closePath();
  const gg = new THREE.ExtrudeGeometry(gable, { depth: 0.1, bevelEnabled: false });
  for (const s of [-1, 1]) {
    const gm = new THREE.Mesh(gg, walls);
    gm.rotation.y = Math.PI / 2;
    gm.position.set(s * 3 - 0.05, 3, 0);
    g.add(gm);
  }
  const door = new THREE.Mesh(new THREE.PlaneGeometry(1.0, 2.0), wb.mat(0xffffff, 0.5));
  door.position.set(0, 1.0, 2.51);
  g.add(door);
  for (const sx of [-1.8, 1.8]) {
    const w = new THREE.Mesh(new THREE.PlaneGeometry(1.0, 1.0), wb.mat(0xbfe0f0, 0.15, { metalness: 0.3 }));
    w.position.set(sx, 1.7, 2.51);
    g.add(w);
    const shutterL = new THREE.Mesh(new THREE.PlaneGeometry(0.35, 1.0), wb.mat(0x6aa9ad, 0.6));
    shutterL.position.set(sx - 0.7, 1.7, 2.52);
    g.add(shutterL);
    const shutterR = shutterL.clone();
    shutterR.position.x = sx + 0.7;
    g.add(shutterR);
  }
  const chimney = new THREE.Mesh(new THREE.BoxGeometry(0.6, 1.6, 0.6), wb.mat(0xb07060, 0.9, { map: Textures.brick }));
  chimney.position.set(1.8, 4.2, -0.8);
  g.add(chimney);
}
