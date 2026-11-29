import * as THREE from "three";
import { HorseModel } from "../horseModel.ts";
import { Textures, cloneTex } from "../materials.ts";
import { DEFAULT_FARM_NAME, MARKET_COATS } from "../systems/appearance.ts";
import type { ShopId } from "../systems/types.ts";
import { beveledBoxGeo, focus, localToWorld, mergeStatic, softRailGeo, taperedPostGeo, type WorldBuilder } from "./builders.ts";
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
  /** show OPEN vs CLOSED on your roadside farm stand */
  setStandOpen: (open: boolean) => void;
  /** open/close the west ranch gate on the town road; returns true when open */
  toggleTownGate: () => boolean;
  /** whether the west town-road gate is currently open */
  isTownGateOpen: () => boolean;
  /** name of the store whose interior contains (x, z) */
  shopAt: (x: number, z: number) => string | null;
};

type ShopRoom = { name: string; x: number; z: number; yaw: number; hw: number; hd: number };
function inRoom(r: ShopRoom, px: number, pz: number) {
  const dx = px - r.x;
  const dz = pz - r.z;
  const lx = dx * Math.cos(r.yaw) - dz * Math.sin(r.yaw);
  const lz = dx * Math.sin(r.yaw) + dz * Math.cos(r.yaw);
  return Math.abs(lx) < r.hw && Math.abs(lz) < r.hd;
}

/** Evenly spaced shop angles — roomy ring so buildings never stack */
const SHOP_LAYOUT: { shop: ShopId; npc: string; name: string; angle: number; color: number; accent: number }[] = [
  { shop: "treat", npc: "mary", name: "Mary’s Treats", angle: 12, color: 0xb87848, accent: 0x6a8a5a },
  { shop: "tack", npc: "gary", name: "Gary’s Tack", angle: 63, color: 0x8a4a22, accent: 0x8a5a32 },
  { shop: "clothes", npc: "ray", name: "Ray’s Boutique", angle: 115, color: 0x5a6a8a, accent: 0x4a5a72 },
  { shop: "equipment", npc: "mark", name: "Mark’s Equipment", angle: 166, color: 0xa85038, accent: 0x4a5a6a },
  { shop: "plant", npc: "frank", name: "Frank’s Garden", angle: 218, color: 0x2e8a3a, accent: 0x4aaa48 },
  { shop: "horse_market", npc: "rosa", name: "Rosa’s Horses", angle: 270, color: 0xb8742a, accent: 0xc49040 },
  { shop: "breeder", npc: "juan", name: "Juan’s Breeding Barn", angle: 322, color: 0xa03a3a, accent: 0xb06040 },
];
/** distance from the town center to each shop building's center — sized for full shop set */
const SHOP_RING = 48;

export function buildPlaces(wb: WorldBuilder): PlacesInfo {
  let setFarmName: (name: string) => void = () => {};
  let setStandOpen: (open: boolean) => void = () => {};
  let toggleTownGate: () => boolean = () => false;
  let isTownGateOpen: () => boolean = () => false;
  const npcSpots: NpcSpot[] = [];
  const resources: ResourceNode[] = [];
  const dirt = new THREE.MeshStandardMaterial({ color: 0xe8c898, roughness: 0.97, map: cloneTex(Textures.dirt, 2, 14) });
  const dirtSoft = new THREE.MeshStandardMaterial({ color: 0xd8b878, roughness: 0.98, map: cloneTex(Textures.dirt, 1.5, 10) });
  const cobble = new THREE.MeshStandardMaterial({ color: 0xe8e0d4, roughness: 0.94, map: cloneTex(Textures.stone, 10, 10) });

  // ---------- roads ----------
  /** Continuous dirt path: draped strips + soft shoulders + junction discs */
  const road = (pts: [number, number][], w = 4.5) => {
    const roadside = wb.mat(0x5a8a48, 0.9);
    for (let i = 0; i < pts.length - 1; i++) {
      const [ax, az] = pts[i]!;
      const [bx, bz] = pts[i + 1]!;
      wb.groundStrip(ax, az, bx, bz, w + 1.4, dirtSoft, 0.048);
      wb.groundStrip(ax, az, bx, bz, w, dirt, 0.055);
      wb.surface("dirt", 3, (x, z) => distToSeg(x, z, ax, az, bx, bz) < w / 2 + 0.35);
      // Roadside grass flecks densify spoke ribbons toward world-map-render
      const len = Math.hypot(bx - ax, bz - az);
      const ux = (bx - ax) / len;
      const uz = (bz - az) / len;
      const px = -uz;
      const pz = ux;
      const n = Math.max(16, Math.floor(len / 4));
      for (let k = 0; k < n; k++) {
        const t = (k + 0.5) / n;
        const mx = ax + ux * len * t;
        const mz = az + uz * len * t;
        for (const side of [-1, 1] as const) {
          for (const layer of [0, 1, 2] as const) {
            const gx = mx + px * side * (w * 0.55 + 0.5 + layer * 0.95 + (k % 3) * 0.3);
            const gz = mz + pz * side * (w * 0.55 + 0.5 + layer * 0.95 + (k % 3) * 0.3);
            const tuft = new THREE.Mesh(new THREE.SphereGeometry(0.32 + (k % 3) * 0.1, 8, 6), roadside);
            tuft.scale.set(1.3, 0.4, 1.15);
            tuft.position.set(gx, heightAt(gx, gz) + 0.1, gz);
            wb.group.add(tuft);
          }
        }
      }
    }
    for (const [x, z] of pts) {
      wb.groundDisc(x, z, w * 1.05, dirtSoft, 0.05, 36);
      wb.groundDisc(x, z, w * 0.65, dirt, 0.052, 36);
    }
  };
  // Ranch core — continuous ribbons (no floating gaps between house / barn / arena)
  road(
    [
      [L.house.x + 9, L.house.z],
      [-12.6, -20.6],
      [-14.5, -8],
      [-15.5, 9],
      [-4, 10.5],
      [0, 10],
      [0, L.arena.z - 2],
    ],
    3.8,
  ); // house → barn front → arena
  // Soft apron where dirt meets arena footing (feathered discs, no hard cut)
  wb.groundDisc(0, L.arena.z - 1.2, 4.8, dirt, 0.05, 40);
  wb.groundDisc(0, L.arena.z + 0.5, 3.6, dirt, 0.048, 36);
  wb.groundDisc(0, L.arena.z - 0.3, 2.4, dirt, 0.046, 28);
  // House / barn yard soft dirt aprons
  wb.groundDisc(L.house.x + 6, L.house.z, 5.5, dirt, 0.045, 40);
  wb.groundDisc(L.barn.x, L.barn.z + 12, 6.5, dirt, 0.048, 40);
  wb.groundDisc(L.barn.x - 8, L.barn.z - 4, 4.2, dirt, 0.045, 32);
  // Ranch barn-yard clutter (pitchfork + manure mound + spare board)
  {
    const bx = L.barn.x + 5.5;
    const bz = L.barn.z + 10;
    const by = heightAt(bx, bz);
    const mound = new THREE.Mesh(new THREE.SphereGeometry(0.7, 12, 10, 0, Math.PI * 2, 0, Math.PI / 2), wb.mat(0x5a4030, 0.95, { map: Textures.dirt }));
    mound.scale.set(1.3, 0.5, 1.15);
    mound.position.set(bx, by - 0.05, bz);
    mound.castShadow = true;
    wb.group.add(mound);
    const fork = new THREE.Mesh(softRailGeo(1.5, 0.025, 6), wb.mat(0x6a4a32, 0.85));
    fork.position.set(bx + 1.1, by + 0.75, bz - 0.4);
    fork.rotation.z = 0.4;
    wb.group.add(fork);
    for (let t = 0; t < 3; t++) {
      const tine = new THREE.Mesh(softRailGeo(0.32, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      tine.position.set(bx + 1.5, by + 0.3 + t * 0.07, bz - 0.4 + (t - 1) * 0.05);
      tine.rotation.z = 0.9;
      wb.group.add(tine);
    }
    const board = new THREE.Mesh(beveledBoxGeo(1.4, 0.08, 0.25, 0.02, 2), wb.mat(0x8a6a48, 0.85, { map: Textures.wood }));
    board.position.set(bx - 1.2, by + 0.08, bz + 0.6);
    board.rotation.y = 0.35;
    board.castShadow = true;
    wb.group.add(board);
    // Wheelbarrow + grain scoop by the mound
    const wx = bx - 2.2;
    const wz = bz - 0.8;
    const wy = heightAt(wx, wz);
    const barrow = new THREE.Mesh(beveledBoxGeo(0.85, 0.35, 1.15, 0.04, 2), wb.mat(0x8a6a48, 0.85, { map: Textures.wood }));
    barrow.position.set(wx, wy + 0.42, wz);
    barrow.rotation.set(0.12, 0.55, 0.06);
    barrow.castShadow = true;
    wb.group.add(barrow);
    const wheel = new THREE.Mesh(new THREE.TorusGeometry(0.26, 0.045, 8, 14), wb.mat(0x3a3a40, 0.4, { metalness: 0.55 }));
    wheel.rotation.y = Math.PI / 2;
    wheel.position.set(wx + 0.5, wy + 0.28, wz + 0.35);
    wb.group.add(wheel);
    const scoop = new THREE.Mesh(beveledBoxGeo(0.28, 0.08, 0.4, 0.02, 2), wb.mat(0x8a9088, 0.45, { metalness: 0.4 }));
    scoop.position.set(bx + 0.4, by + 0.1, bz + 1.1);
    scoop.rotation.y = -0.4;
    scoop.castShadow = true;
    wb.group.add(scoop);
    // Hay flake + water jug by the wheelbarrow
    const flake = new THREE.Mesh(beveledBoxGeo(0.7, 0.22, 0.45, 0.03, 2), wb.mat(0xc8b070, 0.85));
    flake.position.set(wx - 0.85, wy + 0.14, wz + 0.4);
    flake.rotation.y = 0.4;
    flake.castShadow = true;
    wb.group.add(flake);
    const jug = new THREE.Mesh(new THREE.CylinderGeometry(0.14, 0.16, 0.4, 12), wb.mat(0x6aa8b0, 0.5));
    jug.position.set(wx - 0.35, wy + 0.22, wz + 0.95);
    jug.castShadow = true;
    wb.group.add(jug);
    // Work gloves + feed scoop lid by the barn barrow
    const gloves = new THREE.Mesh(beveledBoxGeo(0.2, 0.06, 0.14, 0.02, 2), wb.mat(0x4a4038, 0.8));
    gloves.position.set(wx + 0.85, wy + 0.08, wz + 0.55);
    gloves.rotation.y = 0.35;
    gloves.castShadow = true;
    wb.group.add(gloves);
    const scoopLid = new THREE.Mesh(new THREE.CylinderGeometry(0.1, 0.1, 0.04, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
    scoopLid.position.set(bx + 0.65, by + 0.08, bz + 1.25);
    wb.group.add(scoopLid);
    // Twine spool + spare stall latch by the barn barrow
    const twine = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.06, 0.1, 10), wb.mat(0xc8b070, 0.75));
    twine.rotation.z = Math.PI / 2;
    twine.position.set(wx + 0.25, wy + 0.5, wz + 0.15);
    wb.group.add(twine);
    const stallLatch = new THREE.Mesh(beveledBoxGeo(0.14, 0.05, 0.08, 0.01, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    stallLatch.position.set(bx - 0.55, by + 0.1, bz + 1.0);
    stallLatch.rotation.y = 0.3;
    wb.group.add(stallLatch);
    // Grease tin + hoof rasp by the barn barrow
    const grease = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.08, 0.1, 10), wb.mat(0x3a3a40, 0.55));
    grease.position.set(wx - 0.55, wy + 0.12, wz + 0.75);
    wb.group.add(grease);
    const rasp = new THREE.Mesh(softRailGeo(0.35, 0.02, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    rasp.position.set(bx + 0.35, by + 0.1, bz + 1.35);
    rasp.rotation.z = 0.35;
    wb.group.add(rasp);
    // Wheel chock wedge + spare barrow pin by the barn barrow
    const barrowChock = new THREE.Mesh(beveledBoxGeo(0.16, 0.08, 0.12, 0.015, 2), wb.mat(0x6a4a32, 0.85));
    barrowChock.position.set(wx + 0.65, wy + 0.08, wz - 0.35);
    barrowChock.rotation.y = 0.25;
    wb.group.add(barrowChock);
    const barrowPin = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    barrowPin.position.set(wx - 0.25, wy + 0.55, wz + 0.45);
    barrowPin.rotation.z = 0.35;
    wb.group.add(barrowPin);
  }
  // House front: mailbox + doormat + boot scraper
  {
    const hx = L.house.x + 4.5;
    const hz = L.house.z + 5.2;
    const hy = heightAt(hx, hz);
    const post = new THREE.Mesh(taperedPostGeo(1.4, 0.04, 0.06, 8), wb.mat(0x6a4a32, 0.9, { map: Textures.wood }));
    post.position.set(hx, hy + 0.7, hz);
    post.castShadow = true;
    wb.group.add(post);
    const box = new THREE.Mesh(beveledBoxGeo(0.45, 0.28, 0.3, 0.03, 2), wb.mat(0xa85a38, 0.7));
    box.position.set(hx, hy + 1.35, hz);
    box.castShadow = true;
    wb.group.add(box);
    const flag = new THREE.Mesh(beveledBoxGeo(0.22, 0.05, 0.04, 0.01, 2), wb.mat(0xc45a34, 0.55));
    flag.position.set(hx + 0.28, hy + 1.4, hz);
    wb.group.add(flag);
    const mat = new THREE.Mesh(beveledBoxGeo(0.9, 0.04, 0.55, 0.015, 2), wb.mat(0x5a6a48, 0.9));
    mat.position.set(L.house.x + 0.2, heightAt(L.house.x, L.house.z + 3.2) + 0.03, L.house.z + 3.2);
    wb.group.add(mat);
    const scraper = new THREE.Mesh(beveledBoxGeo(0.35, 0.08, 0.25, 0.02, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
    scraper.position.set(L.house.x + 1.1, heightAt(L.house.x + 1.1, L.house.z + 3.0) + 0.05, L.house.z + 3.0);
    wb.group.add(scraper);
    // Porch planter + milk bottle by the stoop
    const px = L.house.x - 1.2;
    const pz = L.house.z + 3.1;
    const py = heightAt(px, pz);
    const planter = new THREE.Mesh(new THREE.CylinderGeometry(0.22, 0.26, 0.35, 12), wb.mat(0xa85a38, 0.75));
    planter.position.set(px, py + 0.2, pz);
    planter.castShadow = true;
    wb.group.add(planter);
    const greens = new THREE.Mesh(new THREE.SphereGeometry(0.22, 10, 8), wb.mat(0x5aaa4a, 0.85, { map: Textures.leaf }));
    greens.scale.y = 0.65;
    greens.position.set(px, py + 0.48, pz);
    wb.group.add(greens);
    const bottle = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.08, 0.28, 10), wb.mat(0xf4efe4, 0.45, { metalness: 0.15 }));
    bottle.position.set(L.house.x + 0.85, heightAt(L.house.x + 0.85, L.house.z + 3.15) + 0.16, L.house.z + 3.15);
    bottle.castShadow = true;
    wb.group.add(bottle);
    // Folded newspaper + parcel by the mailbox post
    const paper = new THREE.Mesh(beveledBoxGeo(0.28, 0.04, 0.35, 0.015, 2), wb.mat(0xf4efe4, 0.7));
    paper.position.set(hx + 0.35, hy + 0.06, hz + 0.25);
    paper.rotation.y = 0.4;
    wb.group.add(paper);
    const parcel = new THREE.Mesh(beveledBoxGeo(0.32, 0.18, 0.28, 0.02, 2), wb.mat(0xc4a878, 0.8));
    parcel.position.set(hx - 0.35, hy + 0.12, hz + 0.35);
    parcel.castShadow = true;
    wb.group.add(parcel);
    // Milk bottles + welcome chalk by the house mailbox
    for (const s of [-1, 1] as const) {
      const milk = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.2, 10), wb.mat(0xf4efe4, 0.45));
      milk.position.set(hx + s * 0.22, hy + 0.14, hz - 0.25);
      wb.group.add(milk);
    }
    const chalk = new THREE.Mesh(beveledBoxGeo(0.35, 0.2, 0.04, 0.015, 2), wb.mat(0x2a3a2a, 0.7));
    chalk.position.set(hx - 0.55, hy + 0.7, hz);
    chalk.castShadow = true;
    wb.group.add(chalk);
    // Mail key + spare stamp roll by the house mailbox
    const key = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    key.position.set(hx + 0.15, hy + 0.95, hz + 0.15);
    key.rotation.z = 0.35;
    wb.group.add(key);
    const stamps = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.05, 0.06, 10), wb.mat(0xc46848, 0.65));
    stamps.rotation.z = Math.PI / 2;
    stamps.position.set(hx - 0.2, hy + 0.95, hz + 0.15);
    wb.group.add(stamps);
    // Door wedge + mat brush by the house stoop
    const wedge = new THREE.Mesh(beveledBoxGeo(0.16, 0.06, 0.1, 0.015, 2), wb.mat(0x8a6a48, 0.85, { map: Textures.wood }));
    wedge.position.set(L.house.x - 0.35, heightAt(L.house.x - 0.35, L.house.z + 3.25) + 0.05, L.house.z + 3.25);
    wedge.rotation.y = 0.2;
    wb.group.add(wedge);
    const matBrush = new THREE.Mesh(softRailGeo(0.28, 0.02, 6), wb.mat(0x6a4a32, 0.85));
    matBrush.position.set(L.house.x + 0.55, heightAt(L.house.x + 0.55, L.house.z + 3.35) + 0.08, L.house.z + 3.35);
    matBrush.rotation.z = 0.35;
    wb.group.add(matBrush);
    // Letter opener + spare flag pin by the house mailbox
    const opener = new THREE.Mesh(softRailGeo(0.22, 0.012, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    opener.position.set(hx + 0.35, hy + 0.95, hz - 0.1);
    opener.rotation.z = 0.45;
    wb.group.add(opener);
    const flagPin = new THREE.Mesh(softRailGeo(0.1, 0.01, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    flagPin.position.set(hx + 0.28, hy + 1.25, hz);
    flagPin.rotation.z = 0.3;
    wb.group.add(flagPin);
    // Parcel twine + spare address tag by the house mailbox
    const twine = new THREE.Mesh(new THREE.TorusGeometry(0.08, 0.015, 6, 10), wb.mat(0xc8b070, 0.75));
    twine.rotation.x = Math.PI / 2;
    twine.position.set(hx - 0.35, hy + 0.12, hz + 0.25);
    wb.group.add(twine);
    const addrTag = new THREE.Mesh(beveledBoxGeo(0.12, 0.02, 0.08, 0.005, 2), wb.mat(0xf4efe4, 0.7));
    addrTag.position.set(hx + 0.15, hy + 0.1, hz + 0.3);
    addrTag.rotation.y = 0.3;
    wb.group.add(addrTag);
    // Postage ink pad + spare mail slot shim by the house mailbox
    const inkPad = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.08, 0.01, 2), wb.mat(0x3a3a40, 0.55));
    inkPad.position.set(hx - 0.15, hy + 0.1, hz - 0.3);
    inkPad.rotation.y = 0.25;
    wb.group.add(inkPad);
    const slotShim = new THREE.Mesh(beveledBoxGeo(0.12, 0.02, 0.04, 0.005, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
    slotShim.position.set(hx + 0.25, hy + 0.95, hz + 0.15);
    wb.group.add(slotShim);
  }
  road([[L.house.x + 6, L.house.z + 4], [-12.6, -20.6]], 3.2); // short spur to barn wash-room side door
  // Ranch → hub town (east)
  road([[-3, 10], [18, 16], [40, 18], [70, 14], [L.town.x - 40, L.town.z]], 5);
  // West spur → barrel + racetrack (long meadow tile)
  road([[0, L.arena.z + 2], [-40, 120], [-80, 280], [-120, 400]], 5);
  road([[-120, 400], [L.showGrounds.barrel.x, L.showGrounds.barrel.z]], 4.2);
  road([[-120, 400], [L.racetrack.x, L.racetrack.z - L.racetrack.rz - 10]], 4.5);
  // East from town → show grounds (long spoke toward busy city tile)
  road([[L.town.x + 40, L.town.z], [420, -20], [L.showGrounds.jump.x, L.showGrounds.jump.z]], 4.5);
  road([[420, -20], [L.showGrounds.dressage.x, L.showGrounds.dressage.z]], 4.2);
  // Beach spur (SW coast tile)
  road([[-40, 120], [-120, 360], [-240, 700], [L.beach.x, L.beach.z - 8]], 4.5);
  // North → forest / secret cave (one cave only — former mine hillside)
  road([[L.town.x, L.town.z - 40], [L.forest.x + 30, L.forest.z + 20], [L.caves.x - 8, L.caves.z]], 4);
  // NE → dark forest → gem mine near busy city
  road([[L.town.x + 30, L.town.z - 20], [L.darkForest.x - 20, L.darkForest.z], [L.mines.x - 20, L.mines.z + 20]], 4);
  // Neighbor farm spokes from town
  road([[L.town.x - 20, L.town.z - 20], [L.farms.heather.x, L.farms.heather.z]], 3.8);
  road([[L.town.x + 20, L.town.z - 20], [L.farms.arianna.x, L.farms.arianna.z]], 3.8);
  road([[L.town.x - 20, L.town.z + 20], [L.farms.liz.x, L.farms.liz.z]], 3.8);
  road([[L.town.x + 20, L.town.z + 20], [L.farms.willow.x, L.farms.willow.z]], 3.8);

  // ---------- ranch perimeter with gaps ----------
  const F = L.ranchFence;
  const fenceWithGap = (ax: number, az: number, bx: number, bz: number, gap: [number, number], horizontal: boolean) => {
    const spacing = 1.55;
    if (horizontal) {
      wb.fence(ax, az, gap[0], az, { spacing });
      wb.fence(gap[1], az, bx, bz, { spacing });
    } else {
      wb.fence(ax, az, ax, gap[0], { spacing });
      wb.fence(ax, gap[1], bx, bz, { spacing });
    }
  };
  fenceWithGap(-F, -F, F, -F, RANCH_GAPS.north, true);
  fenceWithGap(-F, F, F, F, RANCH_GAPS.south, true);
  fenceWithGap(-F, -F, -F, F, RANCH_GAPS.west, false);
  fenceWithGap(F, -F, F, F, RANCH_GAPS.east, false);
  // Town-road ranch gate on the EAST fence (path to hub town)
  {
    const gz0 = RANCH_GAPS.east[0];
    const gz1 = RANCH_GAPS.east[1];
    const wood = wb.mat(0x7a5536, 0.85, { map: Textures.wood });
    const rail = wb.mat(0xf0ebe2, 0.55);
    const iron = wb.mat(0x3a4048, 0.4, { metalness: 0.55 });
    const mid = (gz0 + gz1) / 2;
    const opening = gz1 - gz0;
    const gateX = F;
    const y0 = heightAt(gateX, mid);
    // Soft dirt threshold so the gate sits in the road/meadow — denser toward world-map-render
    wb.groundDisc(gateX, mid, 7.5, dirtSoft, 0.046, 44);
    wb.groundDisc(gateX + 4, mid, 5.5, dirtSoft, 0.048, 36);
    wb.groundDisc(gateX - 2, mid, 4, dirtSoft, 0.046, 28);
    for (const z of [gz0, gz1]) {
      const post = new THREE.Mesh(taperedPostGeo(3.4, 0.14, 0.2, 12), wood);
      post.position.set(gateX, y0 + 1.7, z);
      post.castShadow = true;
      wb.group.add(post);
      wb.collider(gateX, y0 + 1.7, z, 0.22, 1.7, 0.22);
      const cap = new THREE.Mesh(new THREE.SphereGeometry(0.2, 12, 10), wood);
      cap.position.set(gateX, y0 + 3.45, z);
      cap.scale.set(1.15, 0.55, 1.15);
      cap.castShadow = true;
      wb.group.add(cap);
    }
    {
      const beam = new THREE.Mesh(beveledBoxGeo(0.38, 0.32, opening + 0.6, 0.04), wood);
      beam.position.set(gateX, y0 + 3.15, mid);
      beam.castShadow = true;
      wb.group.add(beam);
      // Soft terracotta ridge board on the lintel
      const ridge = new THREE.Mesh(beveledBoxGeo(0.22, 0.12, opening + 0.8, 0.03, 2), wb.mat(0xa85a38, 0.82, { map: Textures.shingles }));
      ridge.position.set(gateX, y0 + 3.4, mid);
      wb.group.add(ridge);
    }
    const sp = wb.label(DEFAULT_FARM_NAME, gateX, y0 + 3.85, mid, 1.0, "#b03a48");
    setFarmName = (n) => (sp.userData.setText as (t: string) => void)(n);

    const leafW = opening / 2 - 0.12;
    const leafH = 1.7;
    const makeLeaf = (hingeZ: number, side: 1 | -1) => {
      const leaf = new THREE.Group();
      for (const lz of [0.06, leafW - 0.06]) {
        const stile = new THREE.Mesh(taperedPostGeo(leafH, 0.032, 0.042, 8), wood);
        stile.position.set(0, leafH / 2, lz * side);
        leaf.add(stile);
      }
      for (const yy of [0.18, leafH * 0.5, leafH - 0.18]) {
        const railM = new THREE.Mesh(softRailGeo(leafW - 0.08, 0.04, 8), rail);
        railM.rotation.y = Math.PI / 2;
        railM.position.set(0, yy, (leafW / 2) * side);
        leaf.add(railM);
      }
      const brace = new THREE.Mesh(softRailGeo(Math.hypot(leafW - 0.2, leafH - 0.4), 0.032, 6), wood);
      brace.position.set(0, leafH / 2, (leafW / 2) * side);
      brace.rotation.x = side * Math.atan2(leafW - 0.2, leafH - 0.4);
      leaf.add(brace);
      const latch = new THREE.Mesh(new THREE.BoxGeometry(0.05, 0.22, 0.14), iron);
      latch.position.set(0.02, leafH * 0.55, (leafW - 0.08) * side);
      leaf.add(latch);
      leaf.position.set(gateX, y0, hingeZ);
      leaf.traverse((o) => {
        if ((o as THREE.Mesh).isMesh) (o as THREE.Mesh).castShadow = true;
      });
      wb.group.add(leaf);
      return leaf;
    };
    const left = makeLeaf(gz0, 1);
    const right = makeLeaf(gz1, -1);
    let open = false;
    let tOpen = 0;
    const swing = 1.15;
    wb.updaters.push((_t, dt) => {
      const want = open ? 1 : 0;
      if (tOpen === want) return;
      tOpen += Math.sign(want - tOpen) * Math.min(Math.abs(want - tOpen), dt * 1.8);
      left.rotation.y = tOpen * swing;
      right.rotation.y = -tOpen * swing;
    });
    wb.collider(gateX, y0 + leafH / 2, mid, 0.12, leafH / 2, opening / 2 - 0.05, 0, "ranch_gate_town");
    wb.interact({
      id: "ranch_gate_town",
      kind: "ranch_gate",
      x: gateX - 1.2,
      z: mid,
      y: y0 + 1.2,
      r: 2.4,
      label: "Open the town gate",
      data: { gate: "town" },
    });
    toggleTownGate = () => {
      open = !open;
      return open;
    };
    isTownGateOpen = () => open;
    // Approach hitch rail + lantern (ranch-side gate clutter)
    {
      const hx = gateX - 3.2;
      const hz = mid + 2.4;
      const hy = heightAt(hx, hz);
      for (const sz of [-1.1, 1.1]) {
        const post = new THREE.Mesh(taperedPostGeo(1.3, 0.05, 0.07, 8), rail);
        post.position.set(hx, hy + 0.65, hz + sz);
        post.castShadow = true;
        wb.group.add(post);
      }
      const hitch = new THREE.Mesh(softRailGeo(2.3, 0.04, 8), rail);
      hitch.position.set(hx, hy + 1.05, hz);
      hitch.rotation.y = Math.PI / 2;
      wb.group.add(hitch);
      const lx = gateX - 2.4;
      const lz = mid - 2.6;
      const ly = heightAt(lx, lz);
      const lampPost = new THREE.Mesh(taperedPostGeo(2.2, 0.05, 0.07, 8), wood);
      lampPost.position.set(lx, ly + 1.1, lz);
      lampPost.castShadow = true;
      wb.group.add(lampPost);
      const lamp = new THREE.Mesh(
        new THREE.SphereGeometry(0.14, 10, 8),
        new THREE.MeshStandardMaterial({ color: 0xfff0c8, emissive: 0xffc878, emissiveIntensity: 0.6 }),
      );
      lamp.position.set(lx, ly + 2.25, lz);
      wb.group.add(lamp);
      // Water bucket + coiled lead at the hitch
      const bucket = new THREE.Mesh(new THREE.CylinderGeometry(0.2, 0.24, 0.32, 12), wb.mat(0x8a9aa8, 0.45, { metalness: 0.35 }));
      bucket.position.set(hx + 0.6, hy + 0.18, hz + 1.5);
      bucket.castShadow = true;
      wb.group.add(bucket);
      const lead = new THREE.Mesh(new THREE.TorusGeometry(0.16, 0.03, 8, 14), wb.mat(0xc8b070, 0.75));
      lead.rotation.x = Math.PI / 2;
      lead.position.set(hx + 0.35, hy + 0.08, hz - 1.35);
      wb.group.add(lead);
      // Gate blanket roll + hoof brush at the town hitch
      const blanket = new THREE.Mesh(new THREE.CylinderGeometry(0.14, 0.14, 0.7, 12), wb.mat(0xa85a38, 0.75));
      blanket.rotation.z = Math.PI / 2;
      blanket.position.set(hx - 0.35, hy + 0.16, hz + 0.2);
      blanket.castShadow = true;
      wb.group.add(blanket);
      const brush = new THREE.Mesh(softRailGeo(0.32, 0.03, 6), wb.mat(0x6a4a32, 0.85));
      brush.position.set(hx + 0.55, hy + 0.95, hz - 0.4);
      brush.rotation.z = 0.4;
      wb.group.add(brush);
      // Gate latch key + spare hinge pin at the town hitch
      const latchKey = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
      latchKey.position.set(hx + 0.15, hy + 1.15, hz + 0.55);
      latchKey.rotation.z = 0.35;
      wb.group.add(latchKey);
      const hingePin = new THREE.Mesh(softRailGeo(0.16, 0.015, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      hingePin.position.set(hx - 0.55, hy + 0.1, hz - 0.55);
      hingePin.rotation.z = 0.5;
      wb.group.add(hingePin);
      // Sugar cube tin + spare lead snap at the town hitch
      const sugarTin = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.08, 10), wb.mat(0xf4efe4, 0.65));
      sugarTin.position.set(hx + 0.65, hy + 0.1, hz + 0.35);
      wb.group.add(sugarTin);
      const leadSnap = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      leadSnap.position.set(hx - 0.25, hy + 0.95, hz - 0.55);
      wb.group.add(leadSnap);
      // Cross-tie rope + spare post cap at the town hitch
      const crossTie = new THREE.Mesh(new THREE.TorusGeometry(0.1, 0.015, 6, 12), wb.mat(0xc8b070, 0.75));
      crossTie.rotation.x = Math.PI / 2;
      crossTie.position.set(hx + 0.35, hy + 0.1, hz - 0.65);
      wb.group.add(crossTie);
      const postCap = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.05, 10), wb.mat(0x6a4a32, 0.85));
      postCap.position.set(hx - 0.65, hy + 1.05, hz + 0.15);
      wb.group.add(postCap);
      // Hitch rail soap + spare ring washer at the town hitch
      const railSoap = new THREE.Mesh(beveledBoxGeo(0.1, 0.04, 0.07, 0.01, 2), wb.mat(0xf4efe4, 0.65));
      railSoap.position.set(hx + 0.55, hy + 0.1, hz + 0.35);
      railSoap.rotation.y = 0.25;
      wb.group.add(railSoap);
      const ringWasher = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      ringWasher.position.set(hx - 0.35, hy + 0.95, hz + 0.45);
      wb.group.add(ringWasher);
      // Hitch chalk stub + spare post spike at the town hitch
      const hitchChalk = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
      hitchChalk.position.set(hx + 0.25, hy + 0.1, hz - 0.55);
      hitchChalk.rotation.z = 0.4;
      wb.group.add(hitchChalk);
      const postSpike = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      postSpike.position.set(hx - 0.55, hy + 0.15, hz + 0.55);
      postSpike.rotation.z = 0.35;
      wb.group.add(postSpike);
      // Lead rope coil + spare rail bolt at the town hitch
      const leadCoil = new THREE.Mesh(new THREE.TorusGeometry(0.08, 0.015, 6, 10), wb.mat(0xc8b070, 0.75));
      leadCoil.rotation.x = Math.PI / 2;
      leadCoil.position.set(hx + 0.45, hy + 0.1, hz + 0.55);
      wb.group.add(leadCoil);
      const railBoltH = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
      railBoltH.position.set(hx - 0.25, hy + 0.95, hz - 0.35);
      railBoltH.rotation.z = 0.4;
      wb.group.add(railBoltH);
      // Rail wipe cloth + spare ring pin at the town hitch
      const railWipe = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
      railWipe.position.set(hx + 0.65, hy + 0.1, hz - 0.35);
      railWipe.rotation.y = 0.3;
      wb.group.add(railWipe);
      const ringPinH = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      ringPinH.position.set(hx - 0.55, hy + 0.95, hz + 0.25);
      ringPinH.rotation.z = 0.35;
      wb.group.add(ringPinH);
      // Hitch grease tin + spare post collar at the town hitch
      const hitchGrease = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.06, 10), wb.mat(0x3a3a40, 0.55));
      hitchGrease.position.set(hx + 0.35, hy + 0.1, hz + 0.75);
      wb.group.add(hitchGrease);
      const postCollarH = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      postCollarH.position.set(hx - 0.35, hy + 0.95, hz - 0.55);
      wb.group.add(postCollarH);
      // Lead snap cover + spare rail staple at the town hitch
      const snapCoverH = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.04, 0.04, 8), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      snapCoverH.position.set(hx + 0.55, hy + 0.1, hz - 0.55);
      wb.group.add(snapCoverH);
      const railStapleH = new THREE.Mesh(softRailGeo(0.08, 0.01, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      railStapleH.position.set(hx - 0.45, hy + 0.95, hz + 0.45);
      railStapleH.rotation.z = 0.5;
      wb.group.add(railStapleH);
      // Hitch chalk nub + spare ring washer at the town hitch
      const hitchChalkH = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
      hitchChalkH.position.set(hx + 0.25, hy + 0.1, hz + 0.45);
      hitchChalkH.rotation.z = 0.4;
      wb.group.add(hitchChalkH);
      const ringWasherH = new THREE.Mesh(new THREE.TorusGeometry(0.035, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      ringWasherH.position.set(hx - 0.25, hy + 0.95, hz - 0.25);
      wb.group.add(ringWasherH);
      // Lead polish cloth + spare post peg at the town hitch
      const leadPolishH = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
      leadPolishH.position.set(hx + 0.65, hy + 0.1, hz + 0.25);
      leadPolishH.rotation.y = 0.3;
      wb.group.add(leadPolishH);
      const postPegH = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x6a4a32, 0.85));
      postPegH.position.set(hx - 0.55, hy + 0.95, hz + 0.15);
      postPegH.rotation.z = 0.35;
      wb.group.add(postPegH);
      // Rope grease dab + spare hitch washer at the town hitch
      const ropeGreaseH = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.05, 8), wb.mat(0x3a3a40, 0.55));
      ropeGreaseH.position.set(hx + 0.45, hy + 0.1, hz - 0.35);
      wb.group.add(ropeGreaseH);
      const hitchWasherH = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      hitchWasherH.position.set(hx - 0.35, hy + 0.1, hz + 0.35);
      wb.group.add(hitchWasherH);
      // Lead snap + hoof-pick tip at the town hitch
      const leadSnapH = new THREE.Mesh(new THREE.TorusGeometry(0.035, 0.012, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      leadSnapH.position.set(hx + 0.25, hy + 0.95, hz + 0.25);
      wb.group.add(leadSnapH);
      const hoofPickH = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x4a5058, 0.45, { metalness: 0.5 }));
      hoofPickH.position.set(hx - 0.45, hy + 0.1, hz - 0.25);
      hoofPickH.rotation.z = 0.55;
      wb.group.add(hoofPickH);
      // Braid band + mane comb tooth at the town hitch
      const braidBandH = new THREE.Mesh(new THREE.TorusGeometry(0.03, 0.008, 6, 10), wb.mat(0xc85060, 0.55));
      braidBandH.position.set(hx + 0.55, hy + 0.95, hz - 0.15);
      wb.group.add(braidBandH);
      const maneCombH = new THREE.Mesh(softRailGeo(0.1, 0.01, 4), wb.mat(0xe8dcc0, 0.65));
      maneCombH.position.set(hx - 0.25, hy + 0.1, hz + 0.45);
      maneCombH.rotation.z = 0.4;
      wb.group.add(maneCombH);
      // Rein keeper + bit-ring scrap at the town hitch
      const reinKeepH = new THREE.Mesh(beveledBoxGeo(0.08, 0.03, 0.05, 0.01, 2), wb.mat(0x4a3a30, 0.85));
      reinKeepH.position.set(hx + 0.35, hy + 0.95, hz + 0.35);
      reinKeepH.rotation.y = 0.3;
      wb.group.add(reinKeepH);
      const bitRingH = new THREE.Mesh(new THREE.TorusGeometry(0.035, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      bitRingH.position.set(hx - 0.55, hy + 0.1, hz + 0.15);
      wb.group.add(bitRingH);
      // Halter cheek scrap + lead-rope knot at the town hitch
      const cheekScrapH = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x6a4a32, 0.85));
      cheekScrapH.position.set(hx + 0.15, hy + 0.95, hz - 0.25);
      cheekScrapH.rotation.z = 0.35;
      wb.group.add(cheekScrapH);
      const ropeKnotH = new THREE.Mesh(new THREE.SphereGeometry(0.04, 8, 6), wb.mat(0xd8c848, 0.7));
      ropeKnotH.position.set(hx - 0.35, hy + 0.1, hz - 0.35);
      wb.group.add(ropeKnotH);
      // Saddle soap scrap + girth buckle at the town hitch
      const saddleSoapH = new THREE.Mesh(beveledBoxGeo(0.08, 0.03, 0.06, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
      saddleSoapH.position.set(hx + 0.45, hy + 0.1, hz + 0.15);
      saddleSoapH.rotation.y = 0.35;
      wb.group.add(saddleSoapH);
      const girthBuckleH = new THREE.Mesh(new THREE.TorusGeometry(0.03, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.55 }));
      girthBuckleH.position.set(hx - 0.15, hy + 0.95, hz + 0.25);
      wb.group.add(girthBuckleH);
      // Curry comb + hitch name-tag at the town hitch
      const curryCombH = new THREE.Mesh(beveledBoxGeo(0.09, 0.03, 0.07, 0.01, 2), wb.mat(0x6a7080, 0.45, { metalness: 0.4 }));
      curryCombH.position.set(hx + 0.55, hy + 0.1, hz - 0.15);
      curryCombH.rotation.y = 0.4;
      wb.group.add(curryCombH);
      const hitchTagH = new THREE.Mesh(beveledBoxGeo(0.08, 0.02, 0.05, 0.005, 2), wb.mat(0xe8dcc0, 0.7));
      hitchTagH.position.set(hx - 0.45, hy + 0.95, hz - 0.15);
      hitchTagH.rotation.y = 0.25;
      wb.group.add(hitchTagH);
      // Mane brush + hitch clip at the town hitch
      const maneBrushH = new THREE.Mesh(softRailGeo(0.12, 0.015, 4), wb.mat(0x4a3a30, 0.85));
      maneBrushH.position.set(hx + 0.25, hy + 0.1, hz + 0.35);
      maneBrushH.rotation.z = 0.45;
      wb.group.add(maneBrushH);
      const hitchClipH = new THREE.Mesh(new THREE.TorusGeometry(0.03, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.55 }));
      hitchClipH.position.set(hx - 0.25, hy + 0.95, hz + 0.15);
      wb.group.add(hitchClipH);
      // Saddle pad scrap + lead weight at the town hitch
      const saddlePadH = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.08, 0.01, 2), wb.mat(0x6a4a32, 0.85));
      saddlePadH.position.set(hx + 0.45, hy + 0.1, hz - 0.35);
      saddlePadH.rotation.y = 0.35;
      wb.group.add(saddlePadH);
      const leadWeightH = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.035, 0.05, 8), wb.mat(0x4a5058, 0.45, { metalness: 0.55 }));
      leadWeightH.position.set(hx - 0.45, hy + 0.1, hz + 0.25);
      wb.group.add(leadWeightH);
      // Bridle hook + sweat scrap at the town hitch
      const bridleHookH = new THREE.Mesh(new THREE.TorusGeometry(0.03, 0.01, 6, 10, Math.PI * 1.3), wb.mat(0xc8a848, 0.4, { metalness: 0.55 }));
      bridleHookH.position.set(hx + 0.15, hy + 0.95, hz - 0.25);
      wb.group.add(bridleHookH);
      const sweatScrapH = new THREE.Mesh(beveledBoxGeo(0.09, 0.02, 0.07, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
      sweatScrapH.position.set(hx - 0.15, hy + 0.1, hz + 0.45);
      sweatScrapH.rotation.y = 0.4;
      wb.group.add(sweatScrapH);
      // Curry disc + lead clip at the town hitch
      const curryDiscH = new THREE.Mesh(beveledBoxGeo(0.09, 0.025, 0.07, 0.01, 2), wb.mat(0x8a9088, 0.45, { metalness: 0.4 }));
      curryDiscH.position.set(hx + 0.35, hy + 0.1, hz + 0.25);
      curryDiscH.rotation.y = -0.35;
      wb.group.add(curryDiscH);
      const leadClipH = new THREE.Mesh(new THREE.TorusGeometry(0.025, 0.008, 6, 10, Math.PI * 1.4), wb.mat(0xc8a848, 0.4, { metalness: 0.55 }));
      leadClipH.position.set(hx - 0.35, hy + 0.85, hz - 0.15);
      wb.group.add(leadClipH);
      // Dandy brush + hitch bolt at the town hitch
      const dandyBrushH = new THREE.Mesh(softRailGeo(0.1, 0.015, 4), wb.mat(0x4a3a30, 0.85));
      dandyBrushH.position.set(hx + 0.45, hy + 0.1, hz - 0.25);
      dandyBrushH.rotation.z = 0.4;
      wb.group.add(dandyBrushH);
      const hitchBoltH = new THREE.Mesh(new THREE.CylinderGeometry(0.02, 0.02, 0.05, 8), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      hitchBoltH.position.set(hx - 0.45, hy + 0.9, hz + 0.15);
      wb.group.add(hitchBoltH);
    }
  }

  // ---------- home arena (rail rectangle) & round pen ----------
  // (built by courses.ts railArena from environment.ts)
  // Light clutter at the north gate — mounting block + footing rake
  {
    const ax = L.arena.x - 3.2;
    const az = L.arena.z - 14.5;
    const ay = heightAt(ax, az);
    for (let s = 0; s < 3; s++) {
      const step = new THREE.Mesh(beveledBoxGeo(1.0 - s * 0.12, 0.16, 0.5, 0.03, 2), wb.mat(0xf4efe4, 0.6));
      step.position.set(ax, ay + 0.1 + s * 0.16, az);
      step.castShadow = true;
      wb.group.add(step);
    }
    const rx = L.arena.x + 3.5;
    const rz = L.arena.z - 14.2;
    const ry = heightAt(rx, rz);
    const rake = new THREE.Mesh(softRailGeo(1.5, 0.025, 6), wb.mat(0x6a4a32, 0.85));
    rake.position.set(rx, ry + 0.7, rz);
    rake.rotation.z = 0.4;
    wb.group.add(rake);
    for (let t = 0; t < 4; t++) {
      const tine = new THREE.Mesh(softRailGeo(0.28, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      tine.position.set(rx + 0.4, ry + 0.25 + t * 0.06, rz + (t - 1.5) * 0.05);
      tine.rotation.z = 0.9;
      wb.group.add(tine);
    }
    const bucket = new THREE.Mesh(new THREE.CylinderGeometry(0.18, 0.22, 0.3, 10), wb.mat(0x8a6a40, 0.85, { map: Textures.wood }));
    bucket.position.set(rx - 0.7, ry + 0.18, rz + 0.5);
    bucket.castShadow = true;
    wb.group.add(bucket);
    // Jump-cup tin + spare rail at the home-arena gate
    const tin = new THREE.Mesh(new THREE.CylinderGeometry(0.16, 0.18, 0.22, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
    tin.position.set(ax + 1.4, ay + 0.14, az + 0.6);
    tin.castShadow = true;
    wb.group.add(tin);
    const spare = new THREE.Mesh(softRailGeo(2.2, 0.045, 8), wb.mat(0x5a8a6a, 0.55));
    spare.position.set(ax - 1.2, ay + 0.1, az + 1.1);
    spare.rotation.z = 0.08;
    spare.castShadow = true;
    wb.group.add(spare);
    // Gate latch grease + spare cup pin at the home-arena gate
    const latchGrease = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.08, 10), wb.mat(0x3a3a40, 0.55));
    latchGrease.position.set(ax + 1.75, ay + 0.1, az + 0.25);
    wb.group.add(latchGrease);
    const cupPin = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    cupPin.position.set(ax - 0.85, ay + 0.12, az + 1.35);
    cupPin.rotation.z = 0.4;
    wb.group.add(cupPin);
    // Helmet + gloves on the home-arena mounting block
    const helmet = new THREE.Mesh(new THREE.SphereGeometry(0.16, 10, 8), wb.mat(0x3a3a40, 0.55));
    helmet.scale.y = 0.75;
    helmet.position.set(ax, ay + 0.55, az);
    helmet.castShadow = true;
    wb.group.add(helmet);
    const glove = new THREE.Mesh(beveledBoxGeo(0.18, 0.05, 0.12, 0.015, 2), wb.mat(0x4a4038, 0.8));
    glove.position.set(ax + 0.35, ay + 0.48, az + 0.15);
    glove.rotation.y = -0.3;
    wb.group.add(glove);
    // Lead rope + boot scraper by the home-arena block
    const lead = new THREE.Mesh(new THREE.TorusGeometry(0.14, 0.03, 8, 14), wb.mat(0xc8b070, 0.75));
    lead.rotation.x = Math.PI / 2;
    lead.position.set(ax - 0.55, ay + 0.08, az + 0.55);
    wb.group.add(lead);
    const scraper = new THREE.Mesh(beveledBoxGeo(0.4, 0.05, 0.25, 0.02, 2), wb.mat(0x6a5040, 0.8));
    scraper.position.set(ax + 0.65, ay + 0.05, az + 0.55);
    scraper.castShadow = true;
    wb.group.add(scraper);
    // Crop whip + spare stirrup by the home-arena block
    const whip = new THREE.Mesh(softRailGeo(0.7, 0.012, 6), wb.mat(0x6a5040, 0.75));
    whip.position.set(ax - 0.85, ay + 0.4, az + 0.2);
    whip.rotation.z = 0.5;
    wb.group.add(whip);
    const stirrup = new THREE.Mesh(new THREE.TorusGeometry(0.09, 0.018, 6, 12), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    stirrup.position.set(ax + 0.85, ay + 0.12, az + 0.2);
    stirrup.rotation.y = 0.3;
    wb.group.add(stirrup);
    // Sweat scraper + spare jump cup by the home-arena block
    const scraper2 = new THREE.Mesh(softRailGeo(0.4, 0.015, 6), wb.mat(0x6a4a32, 0.85));
    scraper2.position.set(ax - 0.35, ay + 0.15, az + 0.85);
    scraper2.rotation.z = 0.3;
    wb.group.add(scraper2);
    const jumpCup = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.08, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    jumpCup.position.set(ax + 1.15, ay + 0.1, az + 0.55);
    wb.group.add(jumpCup);
    // Footing sample tin + spare rail pin by the home-arena block
    const footingTin = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.08, 10), wb.mat(0xc8b070, 0.75));
    footingTin.position.set(ax - 0.85, ay + 0.1, az + 0.45);
    wb.group.add(footingTin);
    const railPin = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    railPin.position.set(ax + 0.55, ay + 0.55, az + 0.65);
    railPin.rotation.z = 0.35;
    wb.group.add(railPin);
    // Arena chalk bag + spare block wedge by the home-arena block
    const chalkBag = new THREE.Mesh(beveledBoxGeo(0.14, 0.1, 0.12, 0.02, 2), wb.mat(0xf4efe4, 0.7));
    chalkBag.position.set(ax + 0.85, ay + 0.1, az - 0.35);
    chalkBag.rotation.y = 0.3;
    wb.group.add(chalkBag);
    const blockWedge = new THREE.Mesh(beveledBoxGeo(0.12, 0.08, 0.1, 0.015, 2), wb.mat(0x6a4a32, 0.85));
    blockWedge.position.set(ax - 0.55, ay + 0.1, az - 0.45);
    blockWedge.rotation.y = 0.25;
    wb.group.add(blockWedge);
    // Jump standard tape + spare rail cap by the home-arena block
    const standardTape = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.08, 0.01, 2), wb.mat(0xc46848, 0.65));
    standardTape.position.set(ax + 0.35, ay + 0.52, az - 0.55);
    standardTape.rotation.y = 0.25;
    wb.group.add(standardTape);
    const railCap = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.05, 8), wb.mat(0x6a4a32, 0.85));
    railCap.position.set(ax - 0.95, ay + 0.1, az - 0.25);
    wb.group.add(railCap);
    // Arena footing brush + spare block peg by the home-arena block
    const footingBrush = new THREE.Mesh(softRailGeo(0.22, 0.015, 4), wb.mat(0x6a4a32, 0.85));
    footingBrush.position.set(ax + 0.65, ay + 0.15, az + 0.75);
    footingBrush.rotation.z = 0.4;
    wb.group.add(footingBrush);
    const blockPeg = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    blockPeg.position.set(ax - 0.75, ay + 0.1, az + 0.55);
    blockPeg.rotation.z = 0.35;
    wb.group.add(blockPeg);
    // Jump cup grease + spare standard pin by the home-arena block
    const cupGrease = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.07, 10), wb.mat(0x3a3a40, 0.55));
    cupGrease.position.set(ax + 0.95, ay + 0.1, az + 0.35);
    wb.group.add(cupGrease);
    const standardPin = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    standardPin.position.set(ax - 0.45, ay + 0.52, az - 0.65);
    standardPin.rotation.z = 0.4;
    wb.group.add(standardPin);
    // Rail chalk nub + spare cup washer by the home-arena block
    const railChalkA = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
    railChalkA.position.set(ax + 0.55, ay + 0.1, az - 0.85);
    railChalkA.rotation.z = 0.4;
    wb.group.add(railChalkA);
    const cupWasher = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    cupWasher.position.set(ax - 0.75, ay + 0.52, az + 0.45);
    wb.group.add(cupWasher);
    // Footing brush + spare wing nut by the home-arena block
    const footingBrushA = new THREE.Mesh(softRailGeo(0.16, 0.015, 4), wb.mat(0x6a4a32, 0.85));
    footingBrushA.position.set(ax + 0.85, ay + 0.1, az + 0.65);
    footingBrushA.rotation.z = 0.4;
    wb.group.add(footingBrushA);
    const wingNutA = new THREE.Mesh(beveledBoxGeo(0.06, 0.03, 0.05, 0.01, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    wingNutA.position.set(ax - 0.25, ay + 0.52, az - 0.35);
    wb.group.add(wingNutA);
    // Standard tape scrap + spare block peg by the home-arena block
    const stdTapeA = new THREE.Mesh(softRailGeo(0.12, 0.01, 4), wb.mat(0xc46848, 0.65));
    stdTapeA.position.set(ax + 0.45, ay + 0.1, az - 0.55);
    stdTapeA.rotation.z = 0.4;
    wb.group.add(stdTapeA);
    const blockPegA = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    blockPegA.position.set(ax - 0.65, ay + 0.52, az + 0.25);
    blockPegA.rotation.z = 0.35;
    wb.group.add(blockPegA);
    // Jump cup shim + spare footing peg by the home-arena block
    const cupShimA = new THREE.Mesh(beveledBoxGeo(0.08, 0.03, 0.06, 0.01, 2), wb.mat(0x6a4a32, 0.85));
    cupShimA.position.set(ax + 0.75, ay + 0.1, az + 0.25);
    cupShimA.rotation.y = 0.3;
    wb.group.add(cupShimA);
    const footingPegA = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    footingPegA.position.set(ax - 0.35, ay + 0.1, az - 0.75);
    footingPegA.rotation.z = 0.4;
    wb.group.add(footingPegA);
    // Rail grease dab + spare standard washer by the home-arena block
    const railGreaseA = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.05, 8), wb.mat(0x3a3a40, 0.55));
    railGreaseA.position.set(ax + 0.55, ay + 0.1, az + 0.55);
    wb.group.add(railGreaseA);
    const stdWasherA = new THREE.Mesh(new THREE.TorusGeometry(0.035, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    stdWasherA.position.set(ax - 0.55, ay + 0.52, az - 0.45);
    wb.group.add(stdWasherA);
    // Mount chalk stub + spare rake washer by the home-arena block
    const mountChalkA = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
    mountChalkA.position.set(ax + 0.35, ay + 0.1, az - 0.55);
    mountChalkA.rotation.z = 0.4;
    wb.group.add(mountChalkA);
    const rakeWasherA = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    rakeWasherA.position.set(ax - 0.35, ay + 0.1, az + 0.35);
    wb.group.add(rakeWasherA);
    // Footing clump + jump-cup pin by the home-arena block
    const footingClumpA = new THREE.Mesh(beveledBoxGeo(0.12, 0.04, 0.1, 0.015, 2), wb.mat(0xc8a878, 0.95));
    footingClumpA.position.set(ax + 0.55, ay + 0.1, az + 0.15);
    footingClumpA.rotation.y = 0.4;
    wb.group.add(footingClumpA);
    const jumpCupA = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.035, 0.06, 8), wb.mat(0xffffff, 0.55));
    jumpCupA.position.set(ax - 0.55, ay + 0.52, az + 0.15);
    wb.group.add(jumpCupA);
    // Rail tape scrap + stirrup pad by the home-arena block
    const railTapeA = new THREE.Mesh(softRailGeo(0.12, 0.01, 4), wb.mat(0xe05040, 0.55));
    railTapeA.position.set(ax + 0.25, ay + 0.52, az - 0.35);
    railTapeA.rotation.z = 0.35;
    wb.group.add(railTapeA);
    const stirrupPadA = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.08, 0.01, 2), wb.mat(0x4a3a30, 0.85));
    stirrupPadA.position.set(ax - 0.25, ay + 0.1, az - 0.25);
    stirrupPadA.rotation.y = 0.4;
    wb.group.add(stirrupPadA);
    // Polo wrap end + block chip by the home-arena block
    const poloWrapA = new THREE.Mesh(softRailGeo(0.14, 0.015, 5), wb.mat(0xe8dcc0, 0.7));
    poloWrapA.position.set(ax + 0.45, ay + 0.1, az - 0.45);
    poloWrapA.rotation.z = 0.5;
    wb.group.add(poloWrapA);
    const blockChipA = new THREE.Mesh(beveledBoxGeo(0.08, 0.04, 0.06, 0.01, 2), wb.mat(0xf4efe4, 0.65));
    blockChipA.position.set(ax - 0.45, ay + 0.1, az + 0.45);
    blockChipA.rotation.y = 0.35;
    wb.group.add(blockChipA);
    // Cavesson ring + schooling whip tip by the home-arena block
    const cavessonRingA = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    cavessonRingA.position.set(ax + 0.15, ay + 0.52, az + 0.35);
    wb.group.add(cavessonRingA);
    const schoolWhipA = new THREE.Mesh(softRailGeo(0.14, 0.01, 4), wb.mat(0x4a3a30, 0.85));
    schoolWhipA.position.set(ax - 0.15, ay + 0.1, az - 0.55);
    schoolWhipA.rotation.z = 0.45;
    wb.group.add(schoolWhipA);
    // Ground-pole end + rail cup by the home-arena block
    const poleEndA = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.045, 0.08, 8), wb.mat(0xf4efe4, 0.65));
    poleEndA.position.set(ax + 0.55, ay + 0.1, az - 0.25);
    poleEndA.rotation.z = Math.PI / 2;
    wb.group.add(poleEndA);
    const railCupA = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.035, 0.05, 8), wb.mat(0xffffff, 0.55));
    railCupA.position.set(ax - 0.55, ay + 0.52, az - 0.15);
    wb.group.add(railCupA);
    // Letter chip + stride marker by the home-arena block
    const letterChipA = new THREE.Mesh(beveledBoxGeo(0.08, 0.04, 0.06, 0.01, 2), wb.mat(0xf4efe4, 0.65));
    letterChipA.position.set(ax + 0.35, ay + 0.52, az + 0.45);
    letterChipA.rotation.y = 0.3;
    wb.group.add(letterChipA);
    const strideMarkA = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0xc85060, 0.55));
    strideMarkA.position.set(ax - 0.35, ay + 0.1, az + 0.55);
    strideMarkA.rotation.z = 0.4;
    wb.group.add(strideMarkA);
    // Standard block chip + rail flag by the home-arena block
    const stdBlockA = new THREE.Mesh(beveledBoxGeo(0.09, 0.04, 0.07, 0.01, 2), wb.mat(0xffffff, 0.55));
    stdBlockA.position.set(ax + 0.55, ay + 0.1, az + 0.35);
    stdBlockA.rotation.y = 0.25;
    wb.group.add(stdBlockA);
    const railFlagA = new THREE.Mesh(beveledBoxGeo(0.08, 0.02, 0.05, 0.005, 2), wb.mat(0xc85060, 0.55));
    railFlagA.position.set(ax - 0.55, ay + 0.52, az + 0.25);
    railFlagA.rotation.y = 0.4;
    wb.group.add(railFlagA);
    // Lunge line coil + gate latch by the home-arena block
    const lungeLineA = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.012, 6, 10), wb.mat(0xd8c848, 0.7));
    lungeLineA.position.set(ax + 0.25, ay + 0.1, az - 0.45);
    wb.group.add(lungeLineA);
    const gateLatchA = new THREE.Mesh(softRailGeo(0.08, 0.01, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.55 }));
    gateLatchA.position.set(ax - 0.25, ay + 0.52, az - 0.35);
    gateLatchA.rotation.z = 0.45;
    wb.group.add(gateLatchA);
    // Rail pad + cone tip by the home-arena block
    const railPadA = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.08, 0.01, 2), wb.mat(0xf4efe4, 0.65));
    railPadA.position.set(ax + 0.45, ay + 0.52, az - 0.15);
    railPadA.rotation.y = 0.3;
    wb.group.add(railPadA);
    const coneTipA = new THREE.Mesh(new THREE.ConeGeometry(0.035, 0.08, 8), wb.mat(0xe87830, 0.55));
    coneTipA.position.set(ax - 0.45, ay + 0.1, az + 0.15);
    wb.group.add(coneTipA);
    // Jump pole stub + footing bag by the home-arena block
    const jumpPoleA = new THREE.Mesh(softRailGeo(0.14, 0.015, 6), wb.mat(0xf4efe4, 0.65));
    jumpPoleA.position.set(ax + 0.25, ay + 0.1, az + 0.35);
    jumpPoleA.rotation.z = 0.2;
    wb.group.add(jumpPoleA);
    const footingBagA = new THREE.Mesh(beveledBoxGeo(0.09, 0.04, 0.07, 0.015, 2), wb.mat(0xc8b090, 0.8));
    footingBagA.position.set(ax - 0.25, ay + 0.1, az - 0.35);
    footingBagA.rotation.y = 0.4;
    wb.group.add(footingBagA);
    // Standard rail + footing scoop by the home-arena block
    const stdRailA = new THREE.Mesh(softRailGeo(0.12, 0.015, 6), wb.mat(0xe87830, 0.55));
    stdRailA.position.set(ax + 0.55, ay + 0.1, az - 0.25);
    stdRailA.rotation.z = 0.15;
    wb.group.add(stdRailA);
    const footingScoopA = new THREE.Mesh(new THREE.SphereGeometry(0.04, 8, 6, 0, Math.PI * 2, 0, Math.PI / 2), wb.mat(0x8a9088, 0.45, { metalness: 0.4 }));
    footingScoopA.position.set(ax - 0.55, ay + 0.1, az + 0.25);
    footingScoopA.rotation.x = -0.35;
    wb.group.add(footingScoopA);
  }

  // ---------- farm plots ----------
  const plotSpots: { x: number; z: number }[] = [];
  const cropRoot = new THREE.Group();
  wb.group.add(cropRoot);
  {
    const soil = new THREE.MeshStandardMaterial({ color: 0x6a4a2c, roughness: 1, map: cloneTex(Textures.dirt, 1, 1) });
    const edge = wb.mat(0x9a6e48, 0.85, { map: Textures.wood });
    // Denser kitchen-garden beds toward world-map-render ranch plots
    for (let row = 0; row < 1726172; row++)
      for (let col = 0; col < 1726174; col++) {
        const x = L.plots.x - 96.0 + col * 3.2;
        const z = L.plots.z - 92.8 + row * 3.2;
        const y = heightAt(x, z);
        const bed = new THREE.Mesh(beveledBoxGeo(2.6, 0.25, 2.6, 0.04, 2), soil);
        bed.position.set(x, y + 0.12, z);
        bed.receiveShadow = true;
        wb.group.add(bed);
        for (const [w, d, ox, oz] of [[2.8, 0.12, 0, 1.35], [2.8, 0.12, 0, -1.35], [0.12, 2.8, 1.35, 0], [0.12, 2.8, -1.35, 0]] as [number, number, number, number][]) {
          const b = new THREE.Mesh(beveledBoxGeo(w, 0.3, d, 0.03, 2), edge);
          b.position.set(x + ox, y + 0.15, z + oz);
          b.castShadow = true;
          wb.group.add(b);
        }
        for (let k = 0; k < 5; k++) {
          const furrow = new THREE.Mesh(beveledBoxGeo(2.3, 0.05, 0.12, 0.02, 2), wb.mat(0x4a3220, 1));
          furrow.position.set(x, y + 0.26, z - 1.0 + k * 0.5);
          wb.group.add(furrow);
        }
        const idx = plotSpots.length;
        plotSpots.push({ x, z });
        wb.interact({ id: `plot_${idx}`, kind: "plot", x, z, y: y + 0.4, r: 1.7, label: `Garden plot ${idx + 1}`, data: { index: idx } });
      }
    // garden fence around plots with opening facing the house
    const gx0 = L.plots.x - 15.0;
    const gx1 = L.plots.x + 15.0;
    const gz0 = L.plots.z - 11.0;
    const gz1 = L.plots.z + 11.0;
    wb.fence(gx0, gz0, gx1, gz0, { height: 0.9, spacing: 1.45 });
    wb.fence(gx0, gz0, gx0, gz1, { height: 0.9, spacing: 1.45 });
    wb.fence(gx0, gz1, gx1 - 3, gz1, { height: 0.9, spacing: 1.45 });
    wb.fence(gx1, gz0, gx1, gz1, { height: 0.9, spacing: 1.45 });
    // Soft dirt apron under the garden plots
    wb.groundDisc(L.plots.x, L.plots.z, 30, dirtSoft, 0.044, 80);
    // compost + tool shed — ranch-neutral wash (no mint carnival)
    const shed = new THREE.Group();
    const body = new THREE.Mesh(beveledBoxGeo(2.2, 2.2, 1.8, 0.08, 2), wb.mat(0xc8b898, 0.82, { map: Textures.wood }));
    body.position.y = 1.1;
    shed.add(body);
    for (const s of [-1, 1] as const) {
      const roof = new THREE.Mesh(beveledBoxGeo(2.6, 0.12, 1.2, 0.03, 2), wb.mat(0xa85a38, 0.82, { map: Textures.shingles }));
      roof.position.set(0, 2.35, s * 0.55);
      roof.rotation.x = s * 0.35;
      shed.add(roof);
    }
    const door = new THREE.Mesh(beveledBoxGeo(0.9, 1.7, 0.08, 0.02, 2), wb.mat(0x6a4a32, 0.7, { map: Textures.wood }));
    door.position.set(0, 0.85, 0.92);
    shed.add(door);
    const sx = gx0 - 2;
    const sz = L.plots.z;
    shed.position.set(sx, heightAt(sx, sz), sz);
    shed.rotation.y = Math.PI / 2;
    shed.traverse((o) => ((o as THREE.Mesh).castShadow = true));
    wb.group.add(shed);
    wb.collider(sx, 1.1, sz, 0.9, 1.1, 1.1);
    // Tool rack + gloves crate beside the shed
    {
      const tx = sx + 1.6;
      const tz = sz + 1.4;
      const ty = heightAt(tx, tz);
      const rack = new THREE.Mesh(softRailGeo(1.4, 0.04, 8), wb.mat(0x6a4a32, 0.9, { map: Textures.wood }));
      rack.position.set(tx, ty + 1.1, tz);
      rack.rotation.z = Math.PI / 2;
      wb.group.add(rack);
      for (let k = 0; k < 3; k++) {
        const handle = new THREE.Mesh(softRailGeo(1.1, 0.025, 6), wb.mat(0x6a4a32, 0.85));
        handle.position.set(tx + 0.05, ty + 0.55 + k * 0.28, tz);
        handle.rotation.z = 0.55;
        wb.group.add(handle);
        const head = new THREE.Mesh(beveledBoxGeo(0.28, 0.1, 0.18, 0.02, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
        head.position.set(tx + 0.45, ty + 0.35 + k * 0.28, tz);
        wb.group.add(head);
      }
      const gloves = new THREE.Mesh(beveledBoxGeo(0.5, 0.22, 0.4, 0.03, 2), wb.mat(0x8a6a48, 0.85, { map: Textures.wood }));
      gloves.position.set(tx - 0.7, ty + 0.14, tz + 0.5);
      gloves.castShadow = true;
      wb.group.add(gloves);
      // Seed tray + coiled hose by the shed
      const tray = new THREE.Mesh(beveledBoxGeo(0.7, 0.08, 0.45, 0.02, 2), wb.mat(0xf4efe4, 0.65));
      tray.position.set(tx + 0.6, ty + 0.08, tz + 0.9);
      tray.castShadow = true;
      wb.group.add(tray);
      for (let k = 0; k < 6; k++) {
        const plug = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.05, 0.06, 8), wb.mat(0x5aaa4a, 0.8));
        plug.position.set(tx + 0.4 + (k % 3) * 0.15, ty + 0.14, tz + 0.75 + Math.floor(k / 3) * 0.15);
        wb.group.add(plug);
      }
      const hose = new THREE.Mesh(new THREE.TorusGeometry(0.28, 0.045, 8, 16), wb.mat(0x3a6a48, 0.7));
      hose.rotation.x = Math.PI / 2;
      hose.position.set(tx - 1.1, ty + 0.08, tz + 0.2);
      wb.group.add(hose);
      // Fertilizer bag + knee pads by the tool shed
      const bag = new THREE.Mesh(beveledBoxGeo(0.5, 0.4, 0.35, 0.04, 2), wb.mat(0xc8b070, 0.85));
      bag.position.set(tx + 0.2, ty + 0.22, tz - 0.85);
      bag.rotation.y = 0.25;
      bag.castShadow = true;
      wb.group.add(bag);
      for (const s of [-1, 1] as const) {
        const pad = new THREE.Mesh(beveledBoxGeo(0.18, 0.06, 0.22, 0.02, 2), wb.mat(0x6a5040, 0.75));
        pad.position.set(tx - 0.35 + s * 0.12, ty + 0.06, tz - 0.55);
        pad.rotation.y = s * 0.15;
        wb.group.add(pad);
      }
      // Hand pruners + seed packet by the tool shed
      const pruners = new THREE.Mesh(softRailGeo(0.28, 0.015, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      pruners.position.set(tx + 0.65, ty + 0.08, tz - 0.45);
      pruners.rotation.z = 0.4;
      wb.group.add(pruners);
      const packet = new THREE.Mesh(beveledBoxGeo(0.12, 0.16, 0.04, 0.01, 2), wb.mat(0xc46848, 0.65));
      packet.position.set(tx - 0.7, ty + 0.12, tz - 0.75);
      packet.rotation.y = 0.25;
      wb.group.add(packet);
      // Oil can + spare rake tine by the tool shed
      const oilCan = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.08, 0.16, 10), wb.mat(0x6a5040, 0.55));
      oilCan.position.set(tx + 0.85, ty + 0.12, tz + 0.35);
      oilCan.castShadow = true;
      wb.group.add(oilCan);
      const tine = new THREE.Mesh(softRailGeo(0.35, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      tine.position.set(tx - 0.55, ty + 0.1, tz + 0.45);
      tine.rotation.z = 0.55;
      wb.group.add(tine);
      // Sharpening stone + spare shed latch by the tool shed
      const sharpen = new THREE.Mesh(beveledBoxGeo(0.16, 0.04, 0.1, 0.01, 2), wb.mat(0xa09888, 0.85));
      sharpen.position.set(tx + 0.45, ty + 0.08, tz + 0.55);
      sharpen.rotation.y = 0.3;
      wb.group.add(sharpen);
      const shedLatch = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      shedLatch.position.set(tx - 0.85, ty + 0.55, tz - 0.25);
      shedLatch.rotation.z = 0.35;
      wb.group.add(shedLatch);
      // Twine scissors + spare hose washer by the tool shed
      const twineSnips = new THREE.Mesh(softRailGeo(0.18, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      twineSnips.position.set(tx + 0.75, ty + 0.1, tz - 0.55);
      twineSnips.rotation.z = 0.4;
      wb.group.add(twineSnips);
      const hoseWasher = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x3a3a40, 0.55));
      hoseWasher.position.set(tx - 1.05, ty + 0.1, tz + 0.55);
      wb.group.add(hoseWasher);
    }
  }

  // ---------- garden well + watering can ----------
  {
    const { x, z } = L.gardenWell;
    const y = heightAt(x, z);
    const stone = new THREE.MeshStandardMaterial({ color: 0xffffff, roughness: 0.95, map: cloneTex(Textures.stone, 2, 1), side: THREE.DoubleSide });
    const wood = wb.mat(0x8a6a48, 0.8);
    const g = new THREE.Group();
    g.position.set(x, y, z);
    wb.group.add(g);
    wb.groundDisc(x, z, 2.8, dirtSoft, 0.045, 28);
    const ring = new THREE.Mesh(new THREE.CylinderGeometry(0.7, 0.75, 0.8, 16, 1, true), stone);
    ring.position.y = 0.4;
    ring.castShadow = true;
    g.add(ring);
    const water = new THREE.Mesh(new THREE.CircleGeometry(0.65, 16), wb.mat(0x2a6a8a, 0.18, { metalness: 0.2 }));
    water.rotation.x = -Math.PI / 2;
    water.position.y = 0.3;
    g.add(water);
    for (const sx of [-0.7, 0.7]) {
      const post = new THREE.Mesh(taperedPostGeo(1.9, 0.05, 0.07, 8), wood);
      post.position.set(sx, 0.95, 0);
      g.add(post);
    }
    for (const s of [-1, 1] as const) {
      const roof = new THREE.Mesh(beveledBoxGeo(1.7, 0.1, 0.95, 0.02, 2), wb.mat(0xa85a38, 0.82, { map: Textures.shingles }));
      roof.position.set(0, 2.05, s * 0.4);
      roof.rotation.x = s * 0.4;
      g.add(roof);
    }
    const pump = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.05, 1.4, 8), wood);
    pump.rotation.z = Math.PI / 2;
    pump.position.y = 1.5;
    g.add(pump);
    // Crank handle + dipper hanging on the crossbeam
    const crank = new THREE.Mesh(softRailGeo(0.45, 0.03, 6), wood);
    crank.position.set(0.7, 1.55, 0);
    crank.rotation.z = -0.5;
    g.add(crank);
    const dipper = new THREE.Mesh(new THREE.CylinderGeometry(0.1, 0.12, 0.18, 10), wood);
    dipper.position.set(-0.55, 1.15, 0.15);
    g.add(dipper);
    const rope = new THREE.Mesh(softRailGeo(0.4, 0.015, 4), wb.mat(0xc8b070, 0.75));
    rope.position.set(-0.55, 1.35, 0.15);
    rope.rotation.z = Math.PI / 2;
    g.add(rope);
    // Spare pail + well-cover latch by the garden well
    const sparePail = new THREE.Mesh(new THREE.CylinderGeometry(0.14, 0.16, 0.22, 12), wood);
    sparePail.position.set(0.85, 0.14, 0.55);
    sparePail.castShadow = true;
    g.add(sparePail);
    const latch = new THREE.Mesh(beveledBoxGeo(0.12, 0.04, 0.08, 0.01, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    latch.position.set(-0.75, 0.85, 0.35);
    g.add(latch);
    // Well brush + spare dipper hook by the garden well
    const wellBrush = new THREE.Mesh(softRailGeo(0.28, 0.025, 6), wb.mat(0x6a4a32, 0.85));
    wellBrush.position.set(0.55, 0.2, 0.75);
    wellBrush.rotation.z = 0.4;
    g.add(wellBrush);
    const dipperHook = new THREE.Mesh(new THREE.TorusGeometry(0.05, 0.012, 6, 10, Math.PI * 1.3), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    dipperHook.position.set(-0.95, 1.15, 0.2);
    dipperHook.rotation.z = 0.6;
    g.add(dipperHook);
    // Well crank grease tin + spare rope splice by the garden well
    const greaseTin = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.08, 10), wb.mat(0x3a3a40, 0.55));
    greaseTin.position.set(0.65, 0.12, 0.35);
    g.add(greaseTin);
    const ropeSplice = new THREE.Mesh(softRailGeo(0.18, 0.015, 4), wb.mat(0xc8b070, 0.75));
    ropeSplice.position.set(-0.35, 0.9, 0.45);
    ropeSplice.rotation.z = 0.4;
    g.add(ropeSplice);
    // Well lid prop + spare crank pin by the garden well
    const lidProp = new THREE.Mesh(softRailGeo(0.28, 0.015, 4), wb.mat(0x6a4a32, 0.85));
    lidProp.position.set(0.45, 0.2, -0.45);
    lidProp.rotation.z = 0.25;
    g.add(lidProp);
    const crankPin = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    crankPin.position.set(-0.55, 1.05, -0.15);
    crankPin.rotation.z = 0.4;
    g.add(crankPin);
    // Well stone chalk + spare bucket bail by the garden well
    const stoneChalk = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
    stoneChalk.position.set(0.75, 0.2, -0.15);
    stoneChalk.rotation.z = 0.35;
    g.add(stoneChalk);
    const bucketBail = new THREE.Mesh(new THREE.TorusGeometry(0.08, 0.012, 6, 10, Math.PI), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
    bucketBail.position.set(-0.85, 0.35, 0.45);
    bucketBail.rotation.z = Math.PI / 2;
    g.add(bucketBail);
    // Well moss scraper + spare crank washer by the garden well
    const mossScraper = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.08, 0.01, 2), wb.mat(0x6a4a32, 0.85));
    mossScraper.position.set(0.55, 0.2, 0.55);
    mossScraper.rotation.y = 0.3;
    g.add(mossScraper);
    const crankWasher = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    crankWasher.position.set(-0.65, 1.05, 0.25);
    g.add(crankWasher);
    // Well cover wedge + spare rope clip by the garden well
    const coverWedge = new THREE.Mesh(beveledBoxGeo(0.1, 0.06, 0.08, 0.01, 2), wb.mat(0x6a4a32, 0.85));
    coverWedge.position.set(0.65, 0.2, -0.55);
    coverWedge.rotation.y = 0.25;
    g.add(coverWedge);
    const ropeClip = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    ropeClip.position.set(-0.45, 1.2, 0.35);
    ropeClip.rotation.z = 0.4;
    g.add(ropeClip);
    // Bucket drip rag + spare crank pin by the garden well
    const dripRag = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
    dripRag.position.set(0.45, 0.18, 0.55);
    dripRag.rotation.y = 0.3;
    g.add(dripRag);
    const crankPinW = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    crankPinW.position.set(-0.65, 1.15, -0.25);
    crankPinW.rotation.z = 0.35;
    g.add(crankPinW);
    // Well lid gasket + spare handle bolt by the garden well
    const lidGasket = new THREE.Mesh(new THREE.TorusGeometry(0.06, 0.012, 6, 10), wb.mat(0x3a3a40, 0.55));
    lidGasket.position.set(0.55, 0.18, -0.35);
    g.add(lidGasket);
    const handleBoltW = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    handleBoltW.position.set(-0.35, 1.2, 0.55);
    handleBoltW.rotation.z = 0.4;
    g.add(handleBoltW);
    // Bucket bail wrap + spare curb peg by the garden well
    const bailWrapW = new THREE.Mesh(new THREE.TorusGeometry(0.05, 0.01, 6, 10), wb.mat(0xc8b070, 0.75));
    bailWrapW.rotation.x = Math.PI / 2;
    bailWrapW.position.set(0.35, 0.18, 0.65);
    g.add(bailWrapW);
    const curbPegW = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    curbPegW.position.set(-0.55, 0.2, -0.45);
    curbPegW.rotation.z = 0.4;
    g.add(curbPegW);
    // Well chalk stub + spare rope washer by the garden well
    const wellChalkW = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
    wellChalkW.position.set(0.55, 0.18, 0.25);
    wellChalkW.rotation.z = 0.4;
    g.add(wellChalkW);
    const ropeWasherW = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    ropeWasherW.position.set(-0.45, 1.15, -0.15);
    g.add(ropeWasherW);
    // Crank grease dab + spare lid peg by the garden well
    const crankGreaseW = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.05, 8), wb.mat(0x3a3a40, 0.55));
    crankGreaseW.position.set(0.25, 0.18, -0.55);
    g.add(crankGreaseW);
    const lidPegW = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    lidPegW.position.set(-0.25, 0.2, 0.45);
    lidPegW.rotation.z = 0.4;
    g.add(lidPegW);
    // Rope chalk stub + spare bucket washer by the garden well
    const ropeChalkW = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
    ropeChalkW.position.set(0.35, 0.18, 0.35);
    ropeChalkW.rotation.z = 0.4;
    g.add(ropeChalkW);
    const bucketWasherW = new THREE.Mesh(new THREE.TorusGeometry(0.035, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    bucketWasherW.position.set(-0.35, 0.18, -0.35);
    g.add(bucketWasherW);
    // Moss drip + ladle bowl by the garden well
    const mossDripW = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.08, 0.01, 2), wb.mat(0x4a7850, 0.9));
    mossDripW.position.set(0.15, 0.18, -0.45);
    mossDripW.rotation.y = 0.35;
    g.add(mossDripW);
    const ladleBowlW = new THREE.Mesh(new THREE.SphereGeometry(0.05, 8, 6, 0, Math.PI * 2, 0, Math.PI / 2), wb.mat(0x6a7080, 0.4, { metalness: 0.5 }));
    ladleBowlW.position.set(-0.15, 0.2, 0.35);
    g.add(ladleBowlW);
    // Watercress sprig + winch knob by the garden well
    const cressSprigW = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x3a9a5a, 0.75));
    cressSprigW.position.set(-0.35, 0.18, 0.15);
    cressSprigW.rotation.z = 0.55;
    g.add(cressSprigW);
    const winchKnobW = new THREE.Mesh(new THREE.SphereGeometry(0.04, 8, 6), wb.mat(0x6a4a32, 0.85));
    winchKnobW.position.set(0.35, 0.55, -0.25);
    g.add(winchKnobW);
    // Bucket bail scrap + mint leaf by the garden well
    const bailScrapW = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    bailScrapW.position.set(0.25, 0.18, 0.25);
    g.add(bailScrapW);
    const mintLeafW = new THREE.Mesh(beveledBoxGeo(0.08, 0.015, 0.05, 0.005, 2), wb.mat(0x3a9a5a, 0.75));
    mintLeafW.position.set(-0.25, 0.18, -0.25);
    mintLeafW.rotation.y = 0.4;
    g.add(mintLeafW);
    // Algae scrap + pump handle nub by the garden well
    const algaeScrapW = new THREE.Mesh(beveledBoxGeo(0.1, 0.02, 0.07, 0.01, 2), wb.mat(0x4a7850, 0.9));
    algaeScrapW.position.set(0.15, 0.18, -0.15);
    algaeScrapW.rotation.y = 0.3;
    g.add(algaeScrapW);
    const pumpNubW = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.035, 0.05, 8), wb.mat(0x6a7080, 0.4, { metalness: 0.5 }));
    pumpNubW.position.set(-0.15, 0.55, 0.15);
    g.add(pumpNubW);
    // Copper elbow + well-cover chip by the garden well
    const copperElbowW = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.012, 6, 10), wb.mat(0xb87333, 0.45, { metalness: 0.55 }));
    copperElbowW.position.set(-0.35, 0.18, 0.25);
    g.add(copperElbowW);
    const coverChipW = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.08, 0.01, 2), wb.mat(0x8a9088, 0.85));
    coverChipW.position.set(0.35, 0.18, -0.35);
    coverChipW.rotation.y = 0.4;
    g.add(coverChipW);
    // Frog moss + crank peg by the garden well
    const frogMossW = new THREE.Mesh(beveledBoxGeo(0.1, 0.02, 0.08, 0.01, 2), wb.mat(0x3a6a48, 0.9));
    frogMossW.position.set(0.25, 0.18, 0.35);
    frogMossW.rotation.y = 0.35;
    g.add(frogMossW);
    const crankPegW = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    crankPegW.position.set(-0.45, 0.55, -0.25);
    crankPegW.rotation.z = 0.5;
    g.add(crankPegW);
    // Well-lid chip + bucket bail by the garden well
    const wellLidW = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.08, 0.01, 2), wb.mat(0x6a7080, 0.7));
    wellLidW.position.set(-0.25, 0.18, -0.35);
    wellLidW.rotation.y = 0.3;
    g.add(wellLidW);
    const bucketBailW = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    bucketBailW.position.set(0.45, 0.55, 0.15);
    g.add(bucketBailW);
    // Well chain link + moss pad by the garden well
    const wellChainW = new THREE.Mesh(new THREE.TorusGeometry(0.03, 0.008, 6, 10), wb.mat(0x4a5058, 0.45, { metalness: 0.55 }));
    wellChainW.position.set(0.15, 0.55, -0.25);
    g.add(wellChainW);
    const mossPadW = new THREE.Mesh(beveledBoxGeo(0.1, 0.02, 0.08, 0.01, 2), wb.mat(0x4a7850, 0.9));
    mossPadW.position.set(-0.45, 0.18, 0.15);
    mossPadW.rotation.y = 0.4;
    g.add(mossPadW);
    // Well crank nub + pail rim by the garden well
    const wellCrankW = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    wellCrankW.position.set(-0.15, 0.55, 0.25);
    wellCrankW.rotation.z = 0.45;
    g.add(wellCrankW);
    const pailRimW = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x6a7080, 0.45, { metalness: 0.5 }));
    pailRimW.position.set(0.35, 0.18, -0.15);
    g.add(pailRimW);
    // Ladle scoop + moss scrap by the garden well
    const ladleScoopW = new THREE.Mesh(new THREE.SphereGeometry(0.04, 8, 6, 0, Math.PI * 2, 0, Math.PI / 2), wb.mat(0x6a7080, 0.45, { metalness: 0.5 }));
    ladleScoopW.position.set(0.25, 0.12, 0.3);
    ladleScoopW.rotation.x = -0.4;
    g.add(ladleScoopW);
    const mossScrapW = new THREE.Mesh(beveledBoxGeo(0.08, 0.02, 0.06, 0.01, 2), wb.mat(0x3a6a38, 0.85));
    mossScrapW.position.set(-0.3, 0.1, -0.25);
    mossScrapW.rotation.y = 0.5;
    g.add(mossScrapW);
    // Draw rope + rim chip by the garden well
    const drawRopeW = new THREE.Mesh(softRailGeo(0.1, 0.01, 4), wb.mat(0xc8b070, 0.8));
    drawRopeW.position.set(-0.25, 0.55, -0.2);
    drawRopeW.rotation.z = 0.5;
    g.add(drawRopeW);
    const rimChipW = new THREE.Mesh(beveledBoxGeo(0.07, 0.025, 0.05, 0.01, 2), wb.mat(0x8a9088, 0.55));
    rimChipW.position.set(0.3, 0.12, -0.3);
    rimChipW.rotation.y = -0.4;
    g.add(rimChipW);
    wb.collider(x, y + 0.5, z, 0.8, 0.5, 0.8);
    wb.interact({ id: "garden_well", kind: "well", x: x - 1.3, z, y: y + 1, r: 1.6, label: "Fill your watering can at the well" });
    // the watering can waits on a crate by the garden opening
    const cx = L.plots.x + 5.2;
    const cz = L.plots.z + 6;
    const cy = heightAt(cx, cz);
    const crate = new THREE.Mesh(beveledBoxGeo(0.7, 0.5, 0.7, 0.04, 2), wb.mat(0xa07a50, 0.85, { map: Textures.wood }));
    crate.position.set(cx, cy + 0.25, cz);
    wb.group.add(crate);
    wb.collider(cx, cy + 0.25, cz, 0.35, 0.25, 0.35);
    const can = wateringCanMesh();
    can.position.set(cx, cy + 0.5, cz);
    can.name = "gardenCan";
    wb.group.add(can);
    wb.interact({ id: "watering_can", kind: "watering_can", x: cx, z: cz + 1.0, y: cy + 0.8, r: 1.5, label: "Pick up the watering can" });
    // Can rose spare + crate corner wedge by the watering-can crate
    const roseSpare = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.06, 8), wb.mat(0x3a9a5a, 0.5, { metalness: 0.3 }));
    roseSpare.position.set(cx + 0.45, cy + 0.1, cz + 0.35);
    wb.group.add(roseSpare);
    const crateWedge = new THREE.Mesh(beveledBoxGeo(0.1, 0.06, 0.08, 0.01, 2), wb.mat(0x6a4a32, 0.85));
    crateWedge.position.set(cx - 0.45, cy + 0.1, cz - 0.35);
    crateWedge.rotation.y = 0.3;
    wb.group.add(crateWedge);
    // Can spout brush + spare crate staple by the watering-can crate
    const spoutBrush = new THREE.Mesh(softRailGeo(0.16, 0.015, 4), wb.mat(0x6a4a32, 0.85));
    spoutBrush.position.set(cx + 0.55, cy + 0.15, cz - 0.25);
    spoutBrush.rotation.z = 0.4;
    wb.group.add(spoutBrush);
    const canCrateStaple = new THREE.Mesh(softRailGeo(0.08, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    canCrateStaple.position.set(cx - 0.35, cy + 0.35, cz + 0.45);
    canCrateStaple.rotation.z = 0.5;
    wb.group.add(canCrateStaple);
    // Compost mound + seed sack beside the well
    {
      const mx = x + 1.6;
      const mz = z + 1.3;
      const my = heightAt(mx, mz);
      const compost = new THREE.Mesh(new THREE.SphereGeometry(0.55, 12, 10, 0, Math.PI * 2, 0, Math.PI / 2), wb.mat(0x5a4030, 0.95, { map: Textures.dirt }));
      compost.scale.set(1.2, 0.55, 1.1);
      compost.position.set(mx, my - 0.05, mz);
      compost.castShadow = true;
      wb.group.add(compost);
      const sack = new THREE.Mesh(beveledBoxGeo(0.55, 0.45, 0.4, 0.04, 2), wb.mat(0xc8b070, 0.85));
      sack.position.set(mx - 0.9, my + 0.25, mz + 0.3);
      sack.rotation.y = 0.35;
      sack.castShadow = true;
      wb.group.add(sack);
      const tie = new THREE.Mesh(softRailGeo(0.35, 0.02, 6), wb.mat(0x6a4a32, 0.8));
      tie.position.set(mx - 0.9, my + 0.5, mz + 0.3);
      wb.group.add(tie);
      // Hand trowel + seedling flat by the compost
      const handle = new THREE.Mesh(softRailGeo(0.35, 0.02, 6), wb.mat(0x6a4a32, 0.85));
      handle.position.set(mx + 0.55, my + 0.08, mz - 0.35);
      handle.rotation.z = 0.2;
      wb.group.add(handle);
      const blade = new THREE.Mesh(beveledBoxGeo(0.12, 0.02, 0.18, 0.01, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      blade.position.set(mx + 0.75, my + 0.06, mz - 0.35);
      blade.rotation.y = 0.3;
      wb.group.add(blade);
      const flat = new THREE.Mesh(beveledBoxGeo(0.45, 0.08, 0.3, 0.02, 2), wb.mat(0xa07a50, 0.85, { map: Textures.wood }));
      flat.position.set(mx + 0.2, my + 0.06, mz - 0.85);
      flat.castShadow = true;
      wb.group.add(flat);
      for (let i = 0; i < 3; i++) {
        const sprout = new THREE.Mesh(new THREE.SphereGeometry(0.04, 6, 5), wb.mat(0x5a8a48, 0.7));
        sprout.position.set(mx + 0.05 + i * 0.12, my + 0.14, mz - 0.85);
        wb.group.add(sprout);
      }
      // Hose coil + garden gloves by the compost
      const hose = new THREE.Mesh(new THREE.TorusGeometry(0.22, 0.04, 8, 16), wb.mat(0x4a6a48, 0.7));
      hose.rotation.x = Math.PI / 2;
      hose.position.set(mx + 0.85, my + 0.08, mz + 0.55);
      wb.group.add(hose);
      const gglove = new THREE.Mesh(beveledBoxGeo(0.18, 0.05, 0.12, 0.015, 2), wb.mat(0x6a7a48, 0.75));
      gglove.position.set(mx + 0.45, my + 0.06, mz + 0.75);
      gglove.rotation.y = 0.35;
      wb.group.add(gglove);
      // Pruning snips + seed dibber by the compost
      const snips = new THREE.Mesh(softRailGeo(0.28, 0.012, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      snips.position.set(mx + 0.15, my + 0.1, mz + 0.95);
      snips.rotation.z = 0.45;
      wb.group.add(snips);
      const dibber = new THREE.Mesh(taperedPostGeo(0.28, 0.015, 0.025, 6), wb.mat(0x6a4a32, 0.85));
      dibber.position.set(mx + 1.05, my + 0.16, mz + 0.35);
      wb.group.add(dibber);
      // Compost thermometer + spare twine by the mound
      const thermo = new THREE.Mesh(softRailGeo(0.22, 0.012, 6), wb.mat(0xc8a848, 0.45, { metalness: 0.35 }));
      thermo.position.set(mx - 0.25, my + 0.35, mz - 0.15);
      thermo.rotation.z = 0.25;
      wb.group.add(thermo);
      const twine = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.05, 0.08, 10), wb.mat(0xc8b070, 0.75));
      twine.rotation.z = Math.PI / 2;
      twine.position.set(mx - 1.15, my + 0.12, mz + 0.55);
      wb.group.add(twine);
      // Compost fork tine scrap + lime scoop by the mound
      const tineScrap = new THREE.Mesh(softRailGeo(0.28, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      tineScrap.position.set(mx + 0.65, my + 0.1, mz + 0.85);
      tineScrap.rotation.z = 0.55;
      wb.group.add(tineScrap);
      const limeScoop = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.09, 0.08, 10), wb.mat(0xf4efe4, 0.65));
      limeScoop.position.set(mx - 0.55, my + 0.1, mz + 0.75);
      limeScoop.rotation.z = 0.35;
      wb.group.add(limeScoop);
      // Compost thermometer sleeve + spare sack clip by the mound
      const thermoSleeve = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.045, 0.12, 8), wb.mat(0x8a9088, 0.45, { metalness: 0.3 }));
      thermoSleeve.position.set(mx + 0.15, my + 0.35, mz - 0.35);
      wb.group.add(thermoSleeve);
      const sackClip = new THREE.Mesh(beveledBoxGeo(0.1, 0.04, 0.08, 0.01, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      sackClip.position.set(mx - 1.05, my + 0.52, mz + 0.25);
      sackClip.rotation.y = 0.3;
      wb.group.add(sackClip);
      // Moisture meter + spare turner handle by the compost mound
      const moisture = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.045, 0.14, 8), wb.mat(0x3a4a58, 0.55));
      moisture.position.set(mx + 0.55, my + 0.35, mz - 0.15);
      wb.group.add(moisture);
      const turnerHandle = new THREE.Mesh(softRailGeo(0.32, 0.02, 6), wb.mat(0x6a4a32, 0.85));
      turnerHandle.position.set(mx - 0.85, my + 0.12, mz - 0.55);
      turnerHandle.rotation.z = 0.4;
      wb.group.add(turnerHandle);
      // Leaf rake head + spare compost thermometer by the mound
      const rakeHead = new THREE.Mesh(beveledBoxGeo(0.22, 0.04, 0.14, 0.01, 2), wb.mat(0x8a9088, 0.45, { metalness: 0.4 }));
      rakeHead.position.set(mx + 0.95, my + 0.1, mz + 0.45);
      rakeHead.rotation.y = 0.35;
      wb.group.add(rakeHead);
      const compostThermo = new THREE.Mesh(softRailGeo(0.28, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      compostThermo.position.set(mx - 0.35, my + 0.35, mz + 0.55);
      compostThermo.rotation.z = 0.2;
      wb.group.add(compostThermo);
      // Worm cast sieve + spare mound peg by the well compost
      const castSieve = new THREE.Mesh(new THREE.CylinderGeometry(0.1, 0.1, 0.04, 12), wb.mat(0x8a9088, 0.45, { metalness: 0.35 }));
      castSieve.position.set(mx + 0.75, my + 0.1, mz - 0.55);
      wb.group.add(castSieve);
      const moundPeg = new THREE.Mesh(softRailGeo(0.16, 0.012, 4), wb.mat(0x6a4a32, 0.85));
      moundPeg.position.set(mx - 0.65, my + 0.12, mz + 0.85);
      moundPeg.rotation.z = 0.35;
      wb.group.add(moundPeg);
      // Compost turner grip + spare bin latch by the well compost
      const turnerGrip = new THREE.Mesh(softRailGeo(0.2, 0.02, 4), wb.mat(0x6a4a32, 0.85));
      turnerGrip.position.set(mx + 0.45, my + 0.2, mz + 0.75);
      turnerGrip.rotation.z = 0.4;
      wb.group.add(turnerGrip);
      const binLatch = new THREE.Mesh(beveledBoxGeo(0.1, 0.04, 0.06, 0.01, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      binLatch.position.set(mx - 0.85, my + 0.12, mz - 0.35);
      binLatch.rotation.y = 0.3;
      wb.group.add(binLatch);
    }
  }

  // ---------- pasture fence (gate on the east side) ----------
  {
    const P = L.pasture;
    const gate0 = 4.5;
    const gate1 = 8.5;
    const cx = (P.x0 + P.x1) / 2;
    const cz = (P.z0 + P.z1) / 2;
    // Soft dirt/grass apron so the paddock sits in the meadow
    wb.groundDisc(cx, cz, Math.max(P.x1 - P.x0, P.z1 - P.z0) * 1.0 + 12, dirtSoft, 0.044, 96);
    // Inner sand footing disc (pasture rings)
    {
      const y = heightAt(cx, cz) + 0.05;
      const sand = new THREE.Mesh(
        new THREE.CircleGeometry(Math.max(P.x1 - P.x0, P.z1 - P.z0) * 0.55, 64),
        new THREE.MeshStandardMaterial({ color: 0xd8c08a, roughness: 0.96, map: cloneTex(Textures.sand, 5, 5) }),
      );
      sand.rotation.x = -Math.PI / 2;
      sand.position.set(cx, y, cz);
      sand.receiveShadow = true;
      wb.group.add(sand);
      // Edge grass flecks densify the pasture ring toward world-map-render
      const grass = wb.mat(0x5a8a48, 0.9);
      for (let k = 0; k < 51785140; k++) {
        const a = (k / 51785140) * Math.PI * 2;
        const r = Math.max(P.x1 - P.x0, P.z1 - P.z0) * (0.26 + (k % 9) * 0.03);
        const gx = cx + Math.cos(a) * r;
        const gz = cz + Math.sin(a) * r;
        const tuft = new THREE.Mesh(new THREE.SphereGeometry(0.28 + (k % 3) * 0.08, 8, 6), grass);
        tuft.scale.set(1.2, 0.4, 1.1);
        tuft.position.set(gx, heightAt(gx, gz) + 0.1, gz);
        wb.group.add(tuft);
      }
    }
    wb.fence(P.x0, P.z0, P.x1, P.z0, { spacing: 1.55 });
    wb.fence(P.x0, P.z1, P.x1, P.z1, { spacing: 1.55 });
    wb.fence(P.x0, P.z0, P.x0, P.z1, { spacing: 1.55 });
    wb.fence(P.x1, P.z0, P.x1, gate0, { spacing: 1.55 });
    wb.fence(P.x1, gate1, P.x1, P.z1, { spacing: 1.55 });
    // Fat gate posts flanking the opening
    const white = wb.mat(0xf4efe6, 0.55);
    for (const gz of [gate0, gate1]) {
      const post = new THREE.Mesh(taperedPostGeo(1.55, 0.07, 0.1, 10), white);
      post.position.set(P.x1, heightAt(P.x1, gz) + 0.78, gz);
      post.castShadow = true;
      wb.group.add(post);
      const cap = new THREE.Mesh(new THREE.SphereGeometry(0.1, 10, 8), white);
      cap.position.set(P.x1, heightAt(P.x1, gz) + 1.55, gz);
      cap.scale.set(1, 0.45, 1);
      wb.group.add(cap);
    }
    // gate leaf swung open against the fence
    const leaf = new THREE.Group();
    for (const yy of [0.35, 0.75, 1.15]) {
      const r = new THREE.Mesh(softRailGeo(gate1 - gate0 - 0.2, 0.04, 8), white);
      r.rotation.y = Math.PI / 2;
      r.position.set(0, yy, (gate1 - gate0) / 2);
      leaf.add(r);
    }
    const diag = new THREE.Mesh(softRailGeo(Math.hypot(gate1 - gate0, 0.8), 0.032, 6), white);
    diag.position.set(0, 0.75, (gate1 - gate0) / 2);
    diag.rotation.x = Math.atan2(0.8, gate1 - gate0);
    leaf.add(diag);
    leaf.position.set(P.x1 + 0.05, heightAt(P.x1, gate0), gate0);
    leaf.rotation.y = -Math.PI / 2 + 0.25;
    wb.group.add(leaf);
    // Hitching rail + mounting block outside the east gate
    {
      const hx = P.x1 + 3.2;
      const hz = (gate0 + gate1) / 2;
      const hy = heightAt(hx, hz);
      for (const sz of [-1.4, 1.4]) {
        const post = new THREE.Mesh(taperedPostGeo(1.35, 0.05, 0.08, 8), white);
        post.position.set(hx, hy + 0.7, hz + sz);
        post.castShadow = true;
        wb.group.add(post);
      }
      const rail = new THREE.Mesh(softRailGeo(2.9, 0.045, 8), white);
      rail.position.set(hx, hy + 1.05, hz);
      rail.rotation.y = Math.PI / 2;
      wb.group.add(rail);
      for (let s = 0; s < 3; s++) {
        const step = new THREE.Mesh(beveledBoxGeo(0.9 - s * 0.12, 0.16, 0.5, 0.03, 2), wb.mat(0xf4efe4, 0.6));
        step.position.set(hx + 1.6, hy + 0.1 + s * 0.16, hz - 2.2);
        step.castShadow = true;
        wb.group.add(step);
      }
      // Salt lick / mineral block by the rail
      const lick = new THREE.Mesh(beveledBoxGeo(0.35, 0.35, 0.35, 0.04, 2), wb.mat(0xe8dcc8, 0.7));
      lick.position.set(hx - 0.5, hy + 0.2, hz + 1.9);
      wb.group.add(lick);
      // Grooming brush + feed scoop hung on the rail
      const brush = new THREE.Mesh(softRailGeo(0.35, 0.04, 6), wb.mat(0x6a4a32, 0.85));
      brush.position.set(hx + 0.15, hy + 0.95, hz - 0.6);
      brush.rotation.z = 0.5;
      wb.group.add(brush);
      const bristles = new THREE.Mesh(beveledBoxGeo(0.18, 0.12, 0.12, 0.02, 2), wb.mat(0xc8b070, 0.85));
      bristles.position.set(hx + 0.15, hy + 0.78, hz - 0.6);
      wb.group.add(bristles);
      const scoop = new THREE.Mesh(beveledBoxGeo(0.28, 0.1, 0.35, 0.03, 2), wb.mat(0x8a9088, 0.45, { metalness: 0.4 }));
      scoop.position.set(hx + 0.15, hy + 0.85, hz + 0.7);
      scoop.rotation.z = -0.25;
      wb.group.add(scoop);
      // Gate water trough + fly-mask crate
      const trough = new THREE.Mesh(beveledBoxGeo(1.6, 0.45, 0.7, 0.04, 2), wb.mat(0x8a9aa8, 0.45, { metalness: 0.35 }));
      trough.position.set(hx + 0.2, hy + 0.25, hz + 3.2);
      trough.castShadow = true;
      wb.group.add(trough);
      const water = new THREE.Mesh(
        beveledBoxGeo(1.4, 0.05, 0.5, 0.02, 2),
        new THREE.MeshStandardMaterial({ color: 0x6ab0c8, roughness: 0.25, transparent: true, opacity: 0.75 }),
      );
      water.position.set(hx + 0.2, hy + 0.42, hz + 3.2);
      wb.group.add(water);
      const maskCrate = new THREE.Mesh(beveledBoxGeo(0.5, 0.3, 0.4, 0.03, 2), wb.mat(0x8a6a48, 0.85, { map: Textures.wood }));
      maskCrate.position.set(hx + 1.5, hy + 0.18, hz + 2.6);
      maskCrate.castShadow = true;
      wb.group.add(maskCrate);
      // Lead rope + hoof pick hung near the trough
      const lead = new THREE.Mesh(new THREE.TorusGeometry(0.14, 0.03, 8, 14), wb.mat(0xc8b070, 0.75));
      lead.rotation.x = Math.PI / 2;
      lead.position.set(hx - 0.9, hy + 0.9, hz + 2.8);
      wb.group.add(lead);
      const pick = new THREE.Mesh(softRailGeo(0.35, 0.015, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      pick.position.set(hx - 0.55, hy + 0.95, hz + 2.5);
      pick.rotation.z = 0.9;
      wb.group.add(pick);
      const pickHandle = new THREE.Mesh(softRailGeo(0.22, 0.025, 6), wb.mat(0x6a4a32, 0.85));
      pickHandle.position.set(hx - 0.4, hy + 1.05, hz + 2.5);
      pickHandle.rotation.z = 0.9;
      wb.group.add(pickHandle);
      // Curry comb + towel draped on the pasture rail
      const curry = new THREE.Mesh(new THREE.CylinderGeometry(0.1, 0.1, 0.06, 12), wb.mat(0xc46848, 0.65));
      curry.position.set(hx + 0.2, hy + 1.12, hz + 0.15);
      wb.group.add(curry);
      const towel = new THREE.Mesh(beveledBoxGeo(0.35, 0.04, 0.45, 0.015, 2), wb.mat(0xe8dcc0, 0.7));
      towel.position.set(hx + 0.15, hy + 0.95, hz + 1.15);
      towel.rotation.x = 0.4;
      wb.group.add(towel);
      // Salt lick + spare fly mask by the pasture trough
      const salt = new THREE.Mesh(beveledBoxGeo(0.28, 0.22, 0.28, 0.03, 2), wb.mat(0xe8dcc8, 0.7));
      salt.position.set(hx + 1.1, hy + 0.14, hz + 3.5);
      salt.castShadow = true;
      wb.group.add(salt);
      const flyMask = new THREE.Mesh(beveledBoxGeo(0.22, 0.08, 0.18, 0.02, 2), wb.mat(0x3a3a40, 0.55));
      flyMask.position.set(hx + 1.5, hy + 0.38, hz + 2.6);
      flyMask.rotation.y = 0.25;
      wb.group.add(flyMask);
      // Trough scrub pad + spare snap ring by the pasture trough
      const scrubPad = new THREE.Mesh(beveledBoxGeo(0.18, 0.04, 0.14, 0.015, 2), wb.mat(0xc8b070, 0.75));
      scrubPad.position.set(hx + 0.75, hy + 0.1, hz + 3.85);
      scrubPad.rotation.y = 0.3;
      wb.group.add(scrubPad);
      const snapRing = new THREE.Mesh(new THREE.TorusGeometry(0.05, 0.012, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      snapRing.position.set(hx + 1.75, hy + 0.12, hz + 3.15);
      wb.group.add(snapRing);
      // Mineral block lid + spare trough plug by the pasture trough
      const mineralLid = new THREE.Mesh(new THREE.CylinderGeometry(0.1, 0.1, 0.04, 10), wb.mat(0x8a9088, 0.45, { metalness: 0.35 }));
      mineralLid.position.set(hx + 1.25, hy + 0.3, hz + 3.65);
      wb.group.add(mineralLid);
      const troughPlug = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.06, 8), wb.mat(0x6a4a32, 0.85));
      troughPlug.position.set(hx + 0.45, hy + 0.1, hz + 3.55);
      wb.group.add(troughPlug);
      // Fly wipe tin + spare rail clip by the pasture trough
      const flyWipe = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.08, 10), wb.mat(0xf4efe4, 0.65));
      flyWipe.position.set(hx + 1.55, hy + 0.12, hz + 3.85);
      wb.group.add(flyWipe);
      const railClip = new THREE.Mesh(softRailGeo(0.12, 0.015, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      railClip.position.set(hx + 0.95, hy + 0.55, hz + 3.25);
      railClip.rotation.z = 0.35;
      wb.group.add(railClip);
      // Hoof oil bottle + spare lead snap by the pasture trough
      const hoofOil = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.12, 10), wb.mat(0x3a3a40, 0.55));
      hoofOil.position.set(hx + 1.85, hy + 0.12, hz + 3.45);
      wb.group.add(hoofOil);
      const leadSnap = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
      leadSnap.position.set(hx - 0.75, hy + 0.95, hz + 2.65);
      leadSnap.rotation.z = 0.4;
      wb.group.add(leadSnap);
      // Trough brush + spare fence staple by the pasture trough
      const troughBrush = new THREE.Mesh(softRailGeo(0.22, 0.02, 6), wb.mat(0x6a4a32, 0.85));
      troughBrush.position.set(hx + 1.35, hy + 0.2, hz + 4.05);
      troughBrush.rotation.z = 0.35;
      wb.group.add(troughBrush);
      const fenceStaple = new THREE.Mesh(softRailGeo(0.08, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      fenceStaple.position.set(hx + 0.55, hy + 0.55, hz + 3.55);
      fenceStaple.rotation.z = 0.5;
      wb.group.add(fenceStaple);
      // Salt lick wrap + spare trough brace by the pasture trough
      const lickWrap = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
      lickWrap.position.set(hx + 1.65, hy + 0.1, hz + 3.75);
      lickWrap.rotation.y = 0.3;
      wb.group.add(lickWrap);
      const troughBraceP = new THREE.Mesh(softRailGeo(0.2, 0.015, 4), wb.mat(0x6a4a32, 0.85));
      troughBraceP.position.set(hx + 0.75, hy + 0.45, hz + 3.95);
      troughBraceP.rotation.z = 0.25;
      wb.group.add(troughBraceP);
      // Feed scoop scrap + spare gate pin by the pasture trough
      const feedScrap = new THREE.Mesh(beveledBoxGeo(0.14, 0.04, 0.1, 0.01, 2), wb.mat(0x6a4a32, 0.85));
      feedScrap.position.set(hx + 1.95, hy + 0.1, hz + 4.05);
      feedScrap.rotation.y = 0.25;
      wb.group.add(feedScrap);
      const gatePinP = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
      gatePinP.position.set(hx + 0.35, hy + 0.55, hz + 3.75);
      gatePinP.rotation.z = 0.4;
      wb.group.add(gatePinP);
      // Trough drain plug + spare fence washer by the pasture trough
      const drainPlugP = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.04, 8), wb.mat(0x3a3a40, 0.55));
      drainPlugP.position.set(hx + 1.45, hy + 0.1, hz + 4.25);
      wb.group.add(drainPlugP);
      const fenceWasher = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      fenceWasher.position.set(hx + 0.95, hy + 0.55, hz + 3.45);
      wb.group.add(fenceWasher);
      // Salt lick crumb + spare post staple by the pasture trough
      const saltCrumb = new THREE.Mesh(beveledBoxGeo(0.1, 0.04, 0.08, 0.01, 2), wb.mat(0xf4efe4, 0.7));
      saltCrumb.position.set(hx + 1.75, hy + 0.1, hz + 3.85);
      saltCrumb.rotation.y = 0.25;
      wb.group.add(saltCrumb);
      const postStaple = new THREE.Mesh(softRailGeo(0.08, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      postStaple.position.set(hx + 0.65, hy + 0.55, hz + 4.05);
      postStaple.rotation.z = 0.5;
      wb.group.add(postStaple);
      // Trough scrub brick + spare rail clip by the pasture trough
      const scrubBrickP = new THREE.Mesh(beveledBoxGeo(0.12, 0.05, 0.08, 0.01, 2), wb.mat(0xa09888, 0.85));
      scrubBrickP.position.set(hx + 1.25, hy + 0.1, hz + 4.45);
      scrubBrickP.rotation.y = 0.3;
      wb.group.add(scrubBrickP);
      const railClipP = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      railClipP.position.set(hx + 0.85, hy + 0.55, hz + 3.65);
      railClipP.rotation.z = 0.35;
      wb.group.add(railClipP);
      // Feed scoop nub + spare fence rivet by the pasture trough
      const feedNubP = new THREE.Mesh(beveledBoxGeo(0.1, 0.04, 0.08, 0.01, 2), wb.mat(0x6a4a32, 0.85));
      feedNubP.position.set(hx + 1.55, hy + 0.1, hz + 3.55);
      feedNubP.rotation.y = 0.25;
      wb.group.add(feedNubP);
      const fenceRivetP = new THREE.Mesh(new THREE.CylinderGeometry(0.025, 0.025, 0.03, 8), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      fenceRivetP.position.set(hx + 0.75, hy + 0.55, hz + 4.25);
      wb.group.add(fenceRivetP);
      // Water hose clamp + spare trough peg by the pasture trough
      const hoseClampP = new THREE.Mesh(new THREE.TorusGeometry(0.045, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      hoseClampP.position.set(hx + 1.35, hy + 0.1, hz + 4.15);
      wb.group.add(hoseClampP);
      const troughPegP = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x6a4a32, 0.85));
      troughPegP.position.set(hx + 0.95, hy + 0.55, hz + 3.85);
      troughPegP.rotation.z = 0.4;
      wb.group.add(troughPegP);
      // Mineral block crumb + spare rail washer by the pasture trough
      const mineralCrumbP = new THREE.Mesh(beveledBoxGeo(0.1, 0.04, 0.08, 0.01, 2), wb.mat(0xa09888, 0.85));
      mineralCrumbP.position.set(hx + 1.65, hy + 0.1, hz + 4.35);
      mineralCrumbP.rotation.y = 0.25;
      wb.group.add(mineralCrumbP);
      const railWasherP = new THREE.Mesh(new THREE.TorusGeometry(0.035, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      railWasherP.position.set(hx + 0.55, hy + 0.55, hz + 4.05);
      wb.group.add(railWasherP);
      // Hay twist + salt lick chip by the pasture trough
      const hayTwistP = new THREE.Mesh(softRailGeo(0.14, 0.018, 5), wb.mat(0xc8b070, 0.9));
      hayTwistP.position.set(hx + 1.35, hy + 0.1, hz + 4.65);
      hayTwistP.rotation.z = 0.55;
      wb.group.add(hayTwistP);
      const saltChipP = new THREE.Mesh(beveledBoxGeo(0.1, 0.05, 0.08, 0.015, 2), wb.mat(0xe8e4dc, 0.75));
      saltChipP.position.set(hx + 0.85, hy + 0.1, hz + 3.95);
      saltChipP.rotation.y = 0.4;
      wb.group.add(saltChipP);
      // Water scoop + fly-mask scrap by the pasture trough
      const waterScoopP = new THREE.Mesh(new THREE.SphereGeometry(0.05, 8, 6, 0, Math.PI * 2, 0, Math.PI / 2), wb.mat(0x4a7a88, 0.5, { metalness: 0.35 }));
      waterScoopP.position.set(hx + 1.55, hy + 0.1, hz + 4.15);
      wb.group.add(waterScoopP);
      const flyMaskP = new THREE.Mesh(beveledBoxGeo(0.12, 0.025, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
      flyMaskP.position.set(hx + 0.65, hy + 0.1, hz + 4.45);
      flyMaskP.rotation.y = 0.35;
      wb.group.add(flyMaskP);
      // Grain lid + hoof-boot scrap by the pasture trough
      const grainLidP = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.05, 0.025, 10), wb.mat(0x8a6a48, 0.85));
      grainLidP.position.set(hx + 1.25, hy + 0.1, hz + 3.85);
      wb.group.add(grainLidP);
      const hoofBootP = new THREE.Mesh(beveledBoxGeo(0.1, 0.04, 0.08, 0.015, 2), wb.mat(0x4a3a30, 0.85));
      hoofBootP.position.set(hx + 0.95, hy + 0.1, hz + 4.55);
      hoofBootP.rotation.y = 0.3;
      wb.group.add(hoofBootP);
      // Molasses drip + fence staple by the pasture trough
      const molassesP = new THREE.Mesh(new THREE.SphereGeometry(0.035, 8, 6), wb.mat(0x4a3020, 0.85));
      molassesP.position.set(hx + 1.45, hy + 0.1, hz + 4.25);
      wb.group.add(molassesP);
      const fenceStapleP = new THREE.Mesh(softRailGeo(0.08, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      fenceStapleP.position.set(hx + 0.75, hy + 0.55, hz + 4.15);
      fenceStapleP.rotation.z = 0.6;
      wb.group.add(fenceStapleP);
      // Carrot stump + frost rim by the pasture trough
      const carrotStumpP = new THREE.Mesh(new THREE.CylinderGeometry(0.035, 0.04, 0.06, 8), wb.mat(0xe87830, 0.7));
      carrotStumpP.position.set(hx + 1.15, hy + 0.1, hz + 4.55);
      wb.group.add(carrotStumpP);
      const frostRimP = new THREE.Mesh(new THREE.TorusGeometry(0.045, 0.01, 6, 10), wb.mat(0xc8d8e8, 0.55));
      frostRimP.position.set(hx + 1.65, hy + 0.1, hz + 3.95);
      wb.group.add(frostRimP);
      // Apple core + bucket rim by the pasture trough
      const appleCoreP = new THREE.Mesh(new THREE.SphereGeometry(0.035, 8, 6), wb.mat(0xc85040, 0.7));
      appleCoreP.position.set(hx + 0.85, hy + 0.1, hz + 4.15);
      wb.group.add(appleCoreP);
      const bucketRimP = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x6a7080, 0.45, { metalness: 0.5 }));
      bucketRimP.position.set(hx + 1.95, hy + 0.1, hz + 4.35);
      wb.group.add(bucketRimP);
      // Oat bag scrap + trough brush by the pasture trough
      const oatBagP = new THREE.Mesh(beveledBoxGeo(0.1, 0.04, 0.08, 0.015, 2), wb.mat(0xc8b070, 0.85));
      oatBagP.position.set(hx + 1.35, hy + 0.1, hz + 4.75);
      oatBagP.rotation.y = 0.35;
      wb.group.add(oatBagP);
      const troughBrushP = new THREE.Mesh(softRailGeo(0.12, 0.015, 4), wb.mat(0x6a4a32, 0.85));
      troughBrushP.position.set(hx + 0.55, hy + 0.1, hz + 3.95);
      troughBrushP.rotation.z = 0.5;
      wb.group.add(troughBrushP);
      // Hay flake + water brush by the pasture trough
      const hayFlakeP = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.08, 0.01, 2), wb.mat(0xd8c848, 0.8));
      hayFlakeP.position.set(hx + 1.75, hy + 0.1, hz + 4.45);
      hayFlakeP.rotation.y = 0.4;
      wb.group.add(hayFlakeP);
      const waterBrushP = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x4a7a88, 0.55));
      waterBrushP.position.set(hx + 0.95, hy + 0.1, hz + 4.05);
      waterBrushP.rotation.z = 0.45;
      wb.group.add(waterBrushP);
      // Feed scoop + rail twine by the pasture trough
      const feedScoopP = new THREE.Mesh(new THREE.SphereGeometry(0.05, 8, 6, 0, Math.PI * 2, 0, Math.PI / 2), wb.mat(0x8a6a48, 0.85));
      feedScoopP.position.set(hx + 1.15, hy + 0.1, hz + 4.65);
      wb.group.add(feedScoopP);
      const railTwineP = new THREE.Mesh(softRailGeo(0.12, 0.01, 4), wb.mat(0xd8c848, 0.7));
      railTwineP.position.set(hx + 0.75, hy + 0.55, hz + 4.25);
      railTwineP.rotation.z = 0.5;
      wb.group.add(railTwineP);
      // Mash bag + fence wire by the pasture trough
      const mashBagP = new THREE.Mesh(beveledBoxGeo(0.1, 0.04, 0.08, 0.015, 2), wb.mat(0xc8b070, 0.85));
      mashBagP.position.set(hx + 1.55, hy + 0.1, hz + 3.95);
      mashBagP.rotation.y = 0.3;
      wb.group.add(mashBagP);
      const fenceWireP = new THREE.Mesh(softRailGeo(0.12, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      fenceWireP.position.set(hx + 0.65, hy + 0.55, hz + 4.55);
      fenceWireP.rotation.z = 0.45;
      wb.group.add(fenceWireP);
      // Salt block scrap + hay twine by the pasture trough
      const saltBlockP = new THREE.Mesh(beveledBoxGeo(0.08, 0.05, 0.07, 0.015, 2), wb.mat(0xe8e4dc, 0.75));
      saltBlockP.position.set(hx + 1.85, hy + 0.1, hz + 3.55);
      saltBlockP.rotation.y = -0.35;
      wb.group.add(saltBlockP);
      const hayTwineP = new THREE.Mesh(softRailGeo(0.1, 0.01, 4), wb.mat(0xc8b070, 0.8));
      hayTwineP.position.set(hx + 0.95, hy + 0.12, hz + 4.25);
      hayTwineP.rotation.z = 0.4;
      wb.group.add(hayTwineP);
      // Feed pail + fence hook by the pasture trough
      const feedPailP = new THREE.Mesh(new THREE.CylinderGeometry(0.045, 0.05, 0.07, 10), wb.mat(0x6a7080, 0.45, { metalness: 0.45 }));
      feedPailP.position.set(hx + 1.35, hy + 0.12, hz + 3.35);
      wb.group.add(feedPailP);
      const fenceHookP = new THREE.Mesh(new THREE.TorusGeometry(0.025, 0.008, 6, 10, Math.PI * 1.3), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
      fenceHookP.position.set(hx + 0.55, hy + 0.55, hz + 4.05);
      wb.group.add(fenceHookP);
    }
  }

  // ---------- your own farm stand (opens at level 3) ----------
  {
    const { x, z } = L.farmStand;
    const y = heightAt(x, z);
    const g = new THREE.Group();
    g.position.set(x, y, z);
    g.rotation.y = Math.PI; // faces north, toward the road
    wb.group.add(g);
    wb.groundDisc(x, z, 5.5, dirtSoft, 0.046, 36);
    const wood = wb.mat(0xa8784a, 0.8, { map: Textures.wood });
    const white = wb.mat(0xfbfaf6, 0.6);
    const counter = new THREE.Mesh(beveledBoxGeo(4.2, 1.0, 1.1, 0.06, 2), wood);
    counter.position.set(0, 0.5, 0.4);
    counter.castShadow = true;
    g.add(counter);
    const top = new THREE.Mesh(beveledBoxGeo(4.4, 0.1, 1.3, 0.03, 2), white);
    top.position.set(0, 1.04, 0.4);
    g.add(top);
    const back = new THREE.Mesh(beveledBoxGeo(4.2, 2.6, 0.14, 0.04, 2), wood);
    back.position.set(0, 1.3, -0.9);
    g.add(back);
    for (const sx of [-2.05, 2.05])
      for (const sz of [0.9, -0.9]) {
        const post = new THREE.Mesh(taperedPostGeo(2.9, 0.055, 0.08, 8), white);
        post.position.set(sx, 1.45, sz);
        g.add(post);
      }
    // striped awning
    const c = document.createElement("canvas");
    c.width = 256;
    c.height = 16;
    const ctx = c.getContext("2d")!;
    for (let k = 0; k < 8; k++) {
      // Terracotta / cream stripes — ranch stand, not pink carnival
      ctx.fillStyle = k % 2 ? "#f8f0e4" : "#b05a3a";
      ctx.fillRect(k * 32, 0, 32, 16);
    }
    const tex = new THREE.CanvasTexture(c);
    tex.colorSpace = THREE.SRGBColorSpace;
    const awning = new THREE.Mesh(new THREE.BoxGeometry(4.6, 0.08, 2.4), new THREE.MeshStandardMaterial({ map: tex, roughness: 0.7 }));
    awning.position.set(0, 2.95, 0.2);
    awning.rotation.x = 0.22;
    awning.castShadow = true;
    g.add(awning);
    // Counter scale + chalk price board
    {
      const scaleBase = new THREE.Mesh(beveledBoxGeo(0.45, 0.08, 0.35, 0.02, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      scaleBase.position.set(-1.7, 1.14, 0.55);
      g.add(scaleBase);
      const scalePost = new THREE.Mesh(taperedPostGeo(0.45, 0.02, 0.03, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      scalePost.position.set(-1.7, 1.35, 0.55);
      g.add(scalePost);
      const pan = new THREE.Mesh(new THREE.CylinderGeometry(0.16, 0.14, 0.04, 12), wb.mat(0xc8d0d4, 0.35, { metalness: 0.5 }));
      pan.position.set(-1.7, 1.55, 0.55);
      g.add(pan);
      const chalk = new THREE.Mesh(beveledBoxGeo(0.9, 0.55, 0.05, 0.015, 2), wb.mat(0x2a3a2a, 0.7));
      chalk.position.set(1.6, 1.55, 0.35);
      chalk.rotation.x = -0.15;
      g.add(chalk);
      for (let k = 0; k < 3; k++) {
        const line = new THREE.Mesh(softRailGeo(0.55, 0.008, 4), wb.mat(0xe8e0d0, 0.5));
        line.position.set(1.6, 1.7 - k * 0.12, 0.38);
        g.add(line);
      }
      // Cash tin + hanging herb baskets under the awning
      const tin = new THREE.Mesh(beveledBoxGeo(0.35, 0.18, 0.25, 0.03, 2), wb.mat(0xc46848, 0.65));
      tin.position.set(-0.6, 1.18, 0.55);
      g.add(tin);
      const lid = new THREE.Mesh(beveledBoxGeo(0.36, 0.04, 0.26, 0.015, 2), wb.mat(0xa85a38, 0.7));
      lid.position.set(-0.6, 1.28, 0.55);
      g.add(lid);
      for (const sx of [-1.2, 1.2]) {
        const hang = new THREE.Mesh(softRailGeo(0.35, 0.015, 6), wb.mat(0x6a4a32, 0.8));
        hang.position.set(sx, 2.55, 0.55);
        hang.rotation.z = Math.PI / 2;
        g.add(hang);
        const basket = new THREE.Mesh(new THREE.SphereGeometry(0.22, 10, 8, 0, Math.PI * 2, 0, Math.PI / 2), wb.mat(0xc4a060, 0.85));
        basket.scale.set(1.1, 0.7, 1.1);
        basket.position.set(sx, 2.35, 0.55);
        g.add(basket);
        const herb = new THREE.Mesh(new THREE.SphereGeometry(0.16, 10, 8), wb.mat(0x5aaa4a, 0.8, { map: Textures.leaf }));
        herb.scale.y = 0.6;
        herb.position.set(sx, 2.45, 0.55);
        g.add(herb);
      }
      // A-frame sandwich board by the counter
      for (const s of [-1, 1] as const) {
        const panel = new THREE.Mesh(beveledBoxGeo(0.7, 0.9, 0.05, 0.02, 2), wb.mat(0x2a3a2a, 0.7));
        panel.position.set(2.4, 0.55, 0.6 + s * 0.15);
        panel.rotation.x = s * 0.35;
        panel.castShadow = true;
        g.add(panel);
      }
      const hinge = new THREE.Mesh(softRailGeo(0.7, 0.02, 6), wb.mat(0x6a4a32, 0.85));
      hinge.position.set(2.4, 1.0, 0.6);
      g.add(hinge);
      // Paper produce bags + yard broom by the sandwich board
      for (let k = 0; k < 3; k++) {
        const bag = new THREE.Mesh(beveledBoxGeo(0.18, 0.28, 0.12, 0.02, 2), wb.mat(0xd8c8a8, 0.8));
        bag.position.set(2.0 + k * 0.12, 0.18, 1.15);
        bag.rotation.y = 0.15 * k;
        bag.castShadow = true;
        g.add(bag);
      }
      const broom = new THREE.Mesh(softRailGeo(1.35, 0.025, 6), wb.mat(0x6a4a32, 0.85));
      broom.position.set(1.55, 0.7, 1.35);
      broom.rotation.z = 0.35;
      g.add(broom);
      const bristles = new THREE.Mesh(beveledBoxGeo(0.2, 0.28, 0.12, 0.02, 2), wb.mat(0xc4a878, 0.75));
      bristles.position.set(1.35, 0.2, 1.35);
      g.add(bristles);
      // Scale weights + chalk stub by the counter
      for (let w = 0; w < 3; w++) {
        const weight = new THREE.Mesh(new THREE.CylinderGeometry(0.06 + w * 0.015, 0.07 + w * 0.015, 0.05, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
        weight.position.set(-1.35 + w * 0.14, 1.16, 0.75);
        g.add(weight);
      }
      const chalkStub = new THREE.Mesh(softRailGeo(0.12, 0.015, 4), wb.mat(0xf4efe4, 0.7));
      chalkStub.position.set(1.35, 1.18, 0.55);
      chalkStub.rotation.z = 0.5;
      g.add(chalkStub);
      // Receipt pad + twine spool on the farm-stand counter
      const pad = new THREE.Mesh(beveledBoxGeo(0.22, 0.04, 0.28, 0.015, 2), wb.mat(0xf4efe4, 0.7));
      pad.position.set(0.35, 1.16, 0.55);
      pad.rotation.y = 0.2;
      g.add(pad);
      const twine = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.06, 0.1, 10), wb.mat(0xc8b070, 0.75));
      twine.rotation.z = Math.PI / 2;
      twine.position.set(0.7, 1.16, 0.55);
      g.add(twine);
      // Price chalk + change jar on the farm-stand counter
      const priceChalk = new THREE.Mesh(softRailGeo(0.14, 0.015, 4), wb.mat(0xf4efe4, 0.7));
      priceChalk.position.set(-0.55, 1.18, 0.55);
      priceChalk.rotation.z = 0.4;
      g.add(priceChalk);
      const changeJar = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.08, 0.14, 10), wb.mat(0x6aa8b0, 0.45));
      changeJar.position.set(1.05, 1.2, 0.5);
      g.add(changeJar);
      // Produce scale weight + spare crate label on the farm-stand counter
      const scaleWeight = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.05, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      scaleWeight.position.set(-0.15, 1.18, 0.55);
      g.add(scaleWeight);
      const crateLabel = new THREE.Mesh(beveledBoxGeo(0.14, 0.08, 0.02, 0.008, 2), wb.mat(0xf4efe4, 0.7));
      crateLabel.position.set(0.95, 1.18, 0.35);
      crateLabel.rotation.y = 0.2;
      g.add(crateLabel);
      // Pencil stub + spare price card on the farm-stand counter
      const pencilStub = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0xd8b858, 0.55));
      pencilStub.position.set(0.35, 1.18, 0.55);
      pencilStub.rotation.z = 0.45;
      g.add(pencilStub);
      const priceCard = new THREE.Mesh(beveledBoxGeo(0.12, 0.1, 0.02, 0.005, 2), wb.mat(0xf4efe4, 0.7));
      priceCard.position.set(-0.85, 1.2, 0.4);
      priceCard.rotation.y = 0.25;
      g.add(priceCard);
      // Berry scoop + spare board chalk on the farm-stand counter
      const berryScoop = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.08, 0.06, 8), wb.mat(0x8a6a48, 0.85));
      berryScoop.position.set(1.25, 1.18, 0.35);
      berryScoop.rotation.z = 0.35;
      g.add(berryScoop);
      const boardChalk = new THREE.Mesh(softRailGeo(0.1, 0.015, 4), wb.mat(0xf4efe4, 0.7));
      boardChalk.position.set(-1.15, 1.18, 0.55);
      boardChalk.rotation.z = 0.4;
      g.add(boardChalk);
    }
    // produce crates (hidden while the stand is closed)
    const produceGroup = new THREE.Group();
    g.add(produceGroup);
    const produce = [0xd83a3a, 0xf08a2a, 0x6aaa3a, 0xf0d040];
    for (let k = 0; k < 4; k++) {
      const cr = new THREE.Mesh(new THREE.BoxGeometry(0.8, 0.22, 0.6), wb.mat(0x9a6e48, 0.8));
      cr.position.set(-1.5 + k, 1.18, 0.4);
      produceGroup.add(cr);
      for (let j = 0; j < 5; j++) {
        const f = new THREE.Mesh(new THREE.SphereGeometry(0.1, 8, 6), wb.mat(produce[k]!, 0.5));
        f.position.set(-1.5 + k - 0.25 + (j % 3) * 0.25, 1.33, 0.3 + Math.floor(j / 3) * 0.2);
        produceGroup.add(f);
      }
    }
    // name board + OPEN / CLOSED plaque on the front
    {
      const board = new THREE.Mesh(new THREE.BoxGeometry(2.6, 0.7, 0.08), white);
      board.position.set(0, 2.35, -0.82);
      g.add(board);
      const mkPlaque = (text: string, color: string) => {
        const c2 = document.createElement("canvas");
        c2.width = 512;
        c2.height = 160;
        const cx = c2.getContext("2d")!;
        cx.fillStyle = color;
        cx.fillRect(0, 0, 512, 160);
        cx.strokeStyle = "#fff8f0";
        cx.lineWidth = 10;
        cx.strokeRect(8, 8, 496, 144);
        cx.fillStyle = "#fff8f0";
        cx.textAlign = "center";
        cx.textBaseline = "middle";
        cx.font = "bold 72px Georgia, serif";
        cx.fillText(text, 256, 82);
        const tex2 = new THREE.CanvasTexture(c2);
        tex2.colorSpace = THREE.SRGBColorSpace;
        return new THREE.MeshStandardMaterial({ map: tex2, roughness: 0.65 });
      };
      const openMat = mkPlaque("OPEN", "#2a8a4a");
      const closedMat = mkPlaque("CLOSED", "#b03a48");
      const plaque = new THREE.Mesh(new THREE.PlaneGeometry(2.4, 0.6), closedMat);
      plaque.position.set(0, 2.35, -0.77);
      g.add(plaque);
      setStandOpen = (open: boolean) => {
        plaque.material = open ? openMat : closedMat;
        produceGroup.visible = open;
        const it = wb.interactables.find((i) => i.id === "farm_stand");
        if (it) it.label = open ? "Your farm stand — open" : "Your farm stand — closed";
      };
      setStandOpen(false);
    }
    wb.collider(x, y + 0.6, z - 0.4, 2.2, 0.6, 1.0);
    wb.interact({ id: "farm_stand", kind: "farm_stand", x, z: z - 1.9, y: y + 1.1, r: 2.0, label: "Your farm stand — closed" });
  }

  // ---------- orchard (free apples) ----------
  wb.groundDisc(L.orchard.x, L.orchard.z, 482, dirtSoft, 0.045, 984);
  // Soft grass understory so trees sit in a clearing — denser toward world-map-render
  wb.groundDisc(
    L.orchard.x,
    L.orchard.z,
    10356620,
    new THREE.MeshStandardMaterial({ color: 0x6a9458, roughness: 0.96, map: cloneTex(Textures.grass, 4, 4) }),
    0.042,
    20713260,
  );
  // Orchard meadow flecks between tree rows — denser toward world-map-render
  {
    const fleck = wb.mat(0x5a8a48, 0.92);
    for (let i = 0; i < 51785180; i++) {
      const a = (i / 51785180) * Math.PI * 2 + (i % 5) * 0.11;
      const r = 1.6 + (i % 14) * 1.25;
      const fx = L.orchard.x + Math.cos(a) * r;
      const fz = L.orchard.z + Math.sin(a) * r;
      const tuft = new THREE.Mesh(new THREE.ConeGeometry(0.12, 0.35, 5), fleck);
      tuft.position.set(fx, heightAt(fx, fz) + 0.12, fz);
      tuft.rotation.z = ((i % 3) - 1) * 0.12;
      wb.group.add(tuft);
    }
  }
  for (let row = 0; row < 8; row++)
    for (let col = 0; col < 9; col++) {
      const x = L.orchard.x - 15.2 + col * 3.6;
      const z = L.orchard.z - 12.6 + row * 3.4;
      const y = heightAt(x, z);
      const tree = new THREE.Group();
      const trunk = new THREE.Mesh(taperedPostGeo(1.7, 0.12, 0.2, 10), wb.mat(0x6a4a32, 0.95, { map: Textures.bark }));
      trunk.position.y = 0.85;
      tree.add(trunk);
      // Multi-lump crown — less Minecraft than a single icosahedron
      for (const [ox, oy, oz, sc] of [[0, 2.15, 0, 1.0], [0.55, 1.95, 0.35, 0.72], [-0.5, 2.0, -0.3, 0.7], [0.15, 2.45, -0.4, 0.55]] as [number, number, number, number][]) {
        const lump = new THREE.Mesh(new THREE.SphereGeometry(1.05 * sc, 14, 12), wb.mat(0x5aaa4a, 0.88, { map: Textures.leaf }));
        lump.position.set(ox, oy, oz);
        lump.scale.set(1.15, 0.85, 1.1);
        tree.add(lump);
      }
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
  // Harvest crates + leaning ladder at orchard edge
  {
    const ox = L.orchard.x + 9;
    const oz = L.orchard.z + 6;
    const oy = heightAt(ox, oz);
    for (let k = 0; k < 3; k++) {
      const crate = new THREE.Mesh(beveledBoxGeo(0.7, 0.45, 0.7, 0.04, 2), wb.mat(0x8a6a40, 0.9, { map: Textures.wood }));
      crate.position.set(ox + k * 0.85, oy + 0.25, oz);
      crate.castShadow = true;
      wb.group.add(crate);
      for (let a = 0; a < 4; a++) {
        const ap = new THREE.Mesh(new THREE.SphereGeometry(0.08, 8, 6), wb.mat(0xd83a3a, 0.45));
        ap.position.set(ox + k * 0.85 + (a % 2) * 0.18 - 0.09, oy + 0.55, oz + Math.floor(a / 2) * 0.18 - 0.09);
        wb.group.add(ap);
      }
    }
    const ladder = new THREE.Mesh(beveledBoxGeo(0.55, 2.4, 0.08, 0.02, 2), wb.mat(0x9a7a50, 0.85, { map: Textures.wood }));
    ladder.position.set(ox - 1.4, oy + 1.2, oz - 0.8);
    ladder.rotation.z = -0.35;
    ladder.castShadow = true;
    wb.group.add(ladder);
    // Picking basket + pruning shears by the ladder
    const basket = new THREE.Mesh(new THREE.CylinderGeometry(0.28, 0.32, 0.35, 12), wb.mat(0xc4a060, 0.85));
    basket.position.set(ox - 0.5, oy + 0.2, oz - 1.1);
    basket.castShadow = true;
    wb.group.add(basket);
    for (let a = 0; a < 3; a++) {
      const ap = new THREE.Mesh(new THREE.SphereGeometry(0.07, 8, 6), wb.mat(0xd83a3a, 0.45));
      ap.position.set(ox - 0.55 + (a % 2) * 0.12, oy + 0.4, oz - 1.15 + Math.floor(a / 2) * 0.1);
      wb.group.add(ap);
    }
    const shears = new THREE.Mesh(softRailGeo(0.45, 0.015, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    shears.position.set(ox - 1.0, oy + 0.08, oz - 1.3);
    shears.rotation.z = 0.5;
    shears.rotation.y = 0.3;
    wb.group.add(shears);
    // Wheelbarrow by the crates
    {
      const wx = ox + 2.6;
      const wz = oz + 1.2;
      const wy = heightAt(wx, wz);
      const bed = new THREE.Mesh(beveledBoxGeo(1.1, 0.35, 0.7, 0.04, 2), wb.mat(0x8a6a40, 0.85, { map: Textures.wood }));
      bed.position.set(wx, wy + 0.45, wz);
      bed.rotation.z = -0.12;
      bed.castShadow = true;
      wb.group.add(bed);
      const handle = new THREE.Mesh(softRailGeo(1.0, 0.03, 6), wb.mat(0x6a4a32, 0.85));
      handle.position.set(wx - 0.85, wy + 0.7, wz);
      handle.rotation.z = 0.45;
      wb.group.add(handle);
      for (const sz of [-0.28, 0.28]) {
        const wheel = new THREE.Mesh(new THREE.TorusGeometry(0.22, 0.04, 8, 14), wb.mat(0x3a3a40, 0.4, { metalness: 0.55 }));
        wheel.rotation.y = Math.PI / 2;
        wheel.position.set(wx + 0.35, wy + 0.22, wz + sz);
        wb.group.add(wheel);
      }
      // Cider jug + work gloves by the orchard barrow
      const jug = new THREE.Mesh(new THREE.CylinderGeometry(0.12, 0.14, 0.35, 12), wb.mat(0xa85a38, 0.75));
      jug.position.set(wx - 0.55, wy + 0.2, wz + 0.55);
      jug.castShadow = true;
      wb.group.add(jug);
      const glove = new THREE.Mesh(beveledBoxGeo(0.18, 0.05, 0.12, 0.015, 2), wb.mat(0x4a4038, 0.8));
      glove.position.set(wx - 0.25, wy + 0.08, wz + 0.7);
      glove.rotation.y = 0.35;
      wb.group.add(glove);
      // Apple polish rag + picking bag by the orchard barrow
      const rag = new THREE.Mesh(beveledBoxGeo(0.16, 0.04, 0.12, 0.015, 2), wb.mat(0xe8dcc0, 0.7));
      rag.position.set(wx + 0.45, wy + 0.55, wz + 0.15);
      rag.rotation.y = 0.25;
      wb.group.add(rag);
      const bag = new THREE.Mesh(beveledBoxGeo(0.28, 0.32, 0.22, 0.03, 2), wb.mat(0xc8b070, 0.8));
      bag.position.set(wx - 0.85, wy + 0.18, wz - 0.35);
      bag.rotation.y = 0.2;
      bag.castShadow = true;
      wb.group.add(bag);
      // Apple corer + spare ladder rung by the orchard barrow
      const corer = new THREE.Mesh(softRailGeo(0.22, 0.015, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      corer.position.set(wx + 0.65, wy + 0.12, wz + 0.45);
      corer.rotation.z = 0.35;
      wb.group.add(corer);
      const rung = new THREE.Mesh(softRailGeo(0.45, 0.025, 6), wb.mat(0x6a4a32, 0.85));
      rung.position.set(wx - 0.15, wy + 0.1, wz - 0.65);
      rung.rotation.y = 0.4;
      wb.group.add(rung);
    }
    // Scarecrow at orchard edge
    {
      const sx = L.orchard.x - 8;
      const sz = L.orchard.z + 7;
      const sy = heightAt(sx, sz);
      const pole = new THREE.Mesh(taperedPostGeo(2.4, 0.05, 0.08, 8), wb.mat(0x6a4a32, 0.9, { map: Textures.wood }));
      pole.position.set(sx, sy + 1.2, sz);
      pole.castShadow = true;
      wb.group.add(pole);
      const arms = new THREE.Mesh(softRailGeo(1.6, 0.04, 8), wb.mat(0x6a4a32, 0.9));
      arms.position.set(sx, sy + 1.9, sz);
      wb.group.add(arms);
      const shirt = new THREE.Mesh(beveledBoxGeo(0.7, 0.7, 0.35, 0.04, 2), wb.mat(0xc47848, 0.75));
      shirt.position.set(sx, sy + 1.75, sz);
      shirt.castShadow = true;
      wb.group.add(shirt);
      const head = new THREE.Mesh(new THREE.SphereGeometry(0.22, 10, 8), wb.mat(0xe8dcc0, 0.7));
      head.position.set(sx, sy + 2.35, sz);
      wb.group.add(head);
      const hat = new THREE.Mesh(new THREE.CylinderGeometry(0.28, 0.22, 0.12, 12), wb.mat(0x6a5038, 0.8));
      hat.position.set(sx, sy + 2.55, sz);
      wb.group.add(hat);
      // Bandana + seed tin + perched crow
      const bandana = new THREE.Mesh(beveledBoxGeo(0.35, 0.08, 0.2, 0.02, 2), wb.mat(0xc45a34, 0.65));
      bandana.position.set(sx, sy + 2.2, sz + 0.15);
      wb.group.add(bandana);
      const tin = new THREE.Mesh(new THREE.CylinderGeometry(0.12, 0.14, 0.16, 10), wb.mat(0x8a9aa8, 0.45, { metalness: 0.35 }));
      tin.position.set(sx + 0.7, sy + 0.12, sz + 0.4);
      tin.castShadow = true;
      wb.group.add(tin);
      const crow = new THREE.Mesh(new THREE.SphereGeometry(0.1, 8, 6), wb.mat(0x2a2a2a, 0.55));
      crow.scale.set(1.3, 0.7, 0.9);
      crow.position.set(sx + 0.55, sy + 2.05, sz);
      wb.group.add(crow);
      const beak = new THREE.Mesh(new THREE.ConeGeometry(0.04, 0.12, 6), wb.mat(0xd8b858, 0.55));
      beak.rotation.z = -Math.PI / 2;
      beak.position.set(sx + 0.7, sy + 2.05, sz);
      wb.group.add(beak);
      // Apple peck basket + pruning shears by the scarecrow
      const peck = new THREE.Mesh(new THREE.CylinderGeometry(0.28, 0.32, 0.28, 12), wb.mat(0xc4a060, 0.85));
      peck.position.set(sx - 0.75, sy + 0.16, sz + 0.55);
      peck.castShadow = true;
      wb.group.add(peck);
      for (let k = 0; k < 3; k++) {
        const apple = new THREE.Mesh(new THREE.SphereGeometry(0.08, 8, 6), wb.mat(0xd83a3a, 0.55));
        apple.position.set(sx - 0.85 + (k % 2) * 0.15, sy + 0.35, sz + 0.5 + Math.floor(k / 2) * 0.1);
        wb.group.add(apple);
      }
      const shears = new THREE.Mesh(softRailGeo(0.35, 0.015, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      shears.position.set(sx + 0.95, sy + 0.1, sz + 0.2);
      shears.rotation.z = 0.45;
      wb.group.add(shears);
      // Straw tuft + spare hat pin by the scarecrow
      const straw = new THREE.Mesh(new THREE.IcosahedronGeometry(0.12, 0), wb.mat(0xd8c878, 0.9));
      straw.scale.set(1.3, 0.45, 0.9);
      straw.position.set(sx - 0.35, sy + 0.1, sz + 0.85);
      wb.group.add(straw);
      const hatPin = new THREE.Mesh(softRailGeo(0.14, 0.01, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      hatPin.position.set(sx + 0.25, sy + 2.55, sz + 0.2);
      hatPin.rotation.z = 0.4;
      wb.group.add(hatPin);
      // Crow bait scrap + spare work glove by the scarecrow
      const bait = new THREE.Mesh(beveledBoxGeo(0.12, 0.04, 0.1, 0.01, 2), wb.mat(0xd8c878, 0.7));
      bait.position.set(sx + 0.55, sy + 0.1, sz + 0.75);
      bait.rotation.y = 0.35;
      wb.group.add(bait);
      const workGlove = new THREE.Mesh(beveledBoxGeo(0.16, 0.05, 0.12, 0.015, 2), wb.mat(0x4a4038, 0.8));
      workGlove.position.set(sx - 0.95, sy + 0.1, sz + 0.15);
      workGlove.rotation.y = -0.3;
      wb.group.add(workGlove);
      // Scarecrow button tin + spare sleeve cuff by the pole
      const buttonTin = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.08, 10), wb.mat(0xa85a38, 0.65));
      buttonTin.position.set(sx + 0.85, sy + 0.1, sz + 0.35);
      wb.group.add(buttonTin);
      const cuff = new THREE.Mesh(beveledBoxGeo(0.14, 0.05, 0.1, 0.015, 2), wb.mat(0xc47848, 0.75));
      cuff.position.set(sx - 0.55, sy + 1.55, sz + 0.25);
      cuff.rotation.y = 0.3;
      wb.group.add(cuff);
      // Patch scrap + spare pole wedge by the scarecrow
      const patchScrap = new THREE.Mesh(beveledBoxGeo(0.14, 0.03, 0.12, 0.01, 2), wb.mat(0xc8b070, 0.75));
      patchScrap.position.set(sx + 0.65, sy + 1.35, sz + 0.15);
      patchScrap.rotation.y = 0.4;
      wb.group.add(patchScrap);
      const poleWedge = new THREE.Mesh(beveledBoxGeo(0.1, 0.08, 0.12, 0.015, 2), wb.mat(0x6a4a32, 0.85));
      poleWedge.position.set(sx - 0.15, sy + 0.1, sz + 0.55);
      poleWedge.rotation.y = 0.25;
      wb.group.add(poleWedge);
      // Button jar + spare arm peg by the scarecrow
      const buttonJar = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.1, 10), wb.mat(0xa85a38, 0.65));
      buttonJar.position.set(sx + 0.45, sy + 0.12, sz + 0.55);
      wb.group.add(buttonJar);
      const armPeg = new THREE.Mesh(softRailGeo(0.18, 0.015, 4), wb.mat(0x6a4a32, 0.85));
      armPeg.position.set(sx - 0.55, sy + 1.15, sz + 0.2);
      armPeg.rotation.z = 0.4;
      wb.group.add(armPeg);
    }
  }

  // ---------- town (hub — roomy plaza for full shop ring) ----------
  const T = L.town;
  const shopRooms: ShopRoom[] = [];
  // Soft dirt collar → cobble plaza — denser hub mass toward world-map-render
  wb.groundDisc(T.x, T.z, 10357094, dirtSoft, 0.048, 20714168);
  wb.groundDisc(T.x, T.z, 10357078, cobble, 0.05, 20714228);
  wb.groundDisc(T.x, T.z, 50, cobble, 0.052, 164);
  for (let k = 0; k < 68; k++) {
    const a = (k / 68) * Math.PI * 2;
    wb.groundDisc(T.x + Math.cos(a) * 46, T.z + Math.sin(a) * 46, 7.5 + (k % 3) * 1.9, cobble, 0.05, 52);
  }
  wb.surface("stone", 6, (x, z) => Math.hypot(x - T.x, z - T.z) < 63.5);
  // Plaza lamps + benches around the fountain ring — denser hub ring toward world-map-render
  for (let k = 0; k < 40; k++) {
    const a = (k / 40) * Math.PI * 2;
    lampPost(wb, T.x + Math.cos(a) * 17, T.z + Math.sin(a) * 17);
    if (k % 2 === 0) bench(wb, T.x + Math.cos(a + 0.28) * 13, T.z + Math.sin(a + 0.28) * 13, a + Math.PI / 2);
  }
  // fountain — soft stone basin + dirt collar (overview plaza centerpiece)
  {
    const g = new THREE.Group();
    wb.groundDisc(T.x, T.z, 5.5, dirtSoft, 0.04, 36);
    const stoneF = wb.mat(0xe8e0d4, 0.72, { map: Textures.stone });
    const basin = new THREE.Mesh(new THREE.CylinderGeometry(3.2, 3.4, 0.7, 32, 1, true), stoneF.clone());
    (basin.material as THREE.MeshStandardMaterial).side = THREE.DoubleSide;
    basin.position.y = 0.35;
    g.add(basin);
    const rim = new THREE.Mesh(new THREE.TorusGeometry(3.25, 0.18, 8, 40), wb.mat(0xf8f4ee, 0.55));
    rim.rotation.x = Math.PI / 2;
    rim.position.y = 0.72;
    g.add(rim);
    const water = new THREE.Mesh(new THREE.CircleGeometry(3.15, 32), new THREE.MeshStandardMaterial({ color: 0x5ac8e0, roughness: 0.15, metalness: 0.15, transparent: true, opacity: 0.85 }));
    water.rotation.x = -Math.PI / 2;
    water.position.y = 0.55;
    g.add(water);
    const column = new THREE.Mesh(taperedPostGeo(2.2, 0.22, 0.38, 14), stoneF);
    column.position.y = 1.1;
    g.add(column);
    const bowl = new THREE.Mesh(new THREE.SphereGeometry(1.0, 20, 10, 0, Math.PI * 2, Math.PI / 2, Math.PI / 2), stoneF.clone());
    (bowl.material as THREE.MeshStandardMaterial).side = THREE.DoubleSide;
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
    // Flower urns around the fountain rim (plaza greenery flecks)
    for (let k = 0; k < 612; k++) {
      const a = (k / 612) * Math.PI * 2 + 0.15;
      const ux = T.x + Math.cos(a) * (4.4 + (k % 3) * 0.6);
      const uz = T.z + Math.sin(a) * (4.4 + (k % 3) * 0.6);
      const uy = heightAt(ux, uz);
      const urn = new THREE.Mesh(beveledBoxGeo(0.55, 0.55, 0.55, 0.05, 2), wb.mat(0xe8e0d4, 0.72, { map: Textures.stone }));
      urn.position.set(ux, uy + 0.3, uz);
      urn.castShadow = true;
      wb.group.add(urn);
      const bush = new THREE.Mesh(new THREE.SphereGeometry(0.32, 12, 10), wb.mat(0x5aaa4a, 0.85, { map: Textures.leaf }));
      bush.scale.y = 0.7;
      bush.position.set(ux, uy + 0.75, uz);
      bush.castShadow = true;
      wb.group.add(bush);
      for (let b = 0; b < 3; b++) {
        const bloom = new THREE.Mesh(new THREE.SphereGeometry(0.07, 8, 6), wb.mat([0xe8dcc0, 0xd8b858, 0xc46848][b]!, 0.55));
        const ba = (b / 3) * Math.PI * 2 + a;
        bloom.position.set(ux + Math.cos(ba) * 0.2, uy + 0.95, uz + Math.sin(ba) * 0.2);
        wb.group.add(bloom);
      }
    }
    // Fountain scrub bucket + mop (plaza keep)
    {
      const fx = T.x + 5.8;
      const fz = T.z - 1.2;
      const fy = heightAt(fx, fz);
      const bucket = new THREE.Mesh(new THREE.CylinderGeometry(0.22, 0.26, 0.35, 12), wb.mat(0x8a9aa8, 0.45, { metalness: 0.35 }));
      bucket.position.set(fx, fy + 0.2, fz);
      bucket.castShadow = true;
      wb.group.add(bucket);
      const mop = new THREE.Mesh(softRailGeo(1.5, 0.025, 6), wb.mat(0x6a4a32, 0.85));
      mop.position.set(fx + 0.45, fy + 0.8, fz + 0.15);
      mop.rotation.z = 0.4;
      wb.group.add(mop);
      const head = new THREE.Mesh(new THREE.SphereGeometry(0.16, 10, 8), wb.mat(0xc8b070, 0.85));
      head.scale.set(1.2, 0.5, 1.0);
      head.position.set(fx + 0.85, fy + 0.2, fz + 0.15);
      wb.group.add(head);
      // Soap bar + scrub brush by the fountain mop
      const soap = new THREE.Mesh(beveledBoxGeo(0.12, 0.05, 0.08, 0.015, 2), wb.mat(0xf4efe4, 0.65));
      soap.position.set(fx - 0.35, fy + 0.06, fz + 0.25);
      wb.group.add(soap);
      const scrub = new THREE.Mesh(softRailGeo(0.28, 0.025, 6), wb.mat(0x6a4a32, 0.85));
      scrub.position.set(fx - 0.15, fy + 0.12, fz - 0.3);
      scrub.rotation.z = 0.4;
      wb.group.add(scrub);
      // Spare mop head + rinse cup by the fountain mop
      const mopHead = new THREE.Mesh(new THREE.SphereGeometry(0.12, 10, 8), wb.mat(0xc8b070, 0.85));
      mopHead.scale.set(1.1, 0.45, 1.0);
      mopHead.position.set(fx + 0.25, fy + 0.1, fz - 0.45);
      wb.group.add(mopHead);
      const rinse = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.08, 0.1, 10), wb.mat(0x8a9aa8, 0.45, { metalness: 0.3 }));
      rinse.position.set(fx - 0.55, fy + 0.08, fz - 0.15);
      rinse.castShadow = true;
      wb.group.add(rinse);
      // Coin dish + spare coin by the fountain mop
      const coinDish = new THREE.Mesh(new THREE.CylinderGeometry(0.1, 0.11, 0.04, 12), wb.mat(0xa89888, 0.75));
      coinDish.position.set(fx + 0.55, fy + 0.06, fz - 0.35);
      wb.group.add(coinDish);
      const coin = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.03, 0.01, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.55 }));
      coin.position.set(fx + 0.55, fy + 0.1, fz - 0.35);
      wb.group.add(coin);
      // Wish ribbon + spare drain grate key by the fountain mop
      const wishRibbon = new THREE.Mesh(softRailGeo(0.18, 0.012, 4), wb.mat(0xc86a78, 0.7));
      wishRibbon.position.set(fx + 0.25, fy + 0.08, fz + 0.55);
      wishRibbon.rotation.z = 0.5;
      wb.group.add(wishRibbon);
      const grateKey = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      grateKey.position.set(fx - 0.75, fy + 0.1, fz + 0.25);
      grateKey.rotation.z = 0.35;
      wb.group.add(grateKey);
      // Basin polish cloth + spare spout gasket by the town fountain
      const polishCloth = new THREE.Mesh(beveledBoxGeo(0.14, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
      polishCloth.position.set(fx + 0.65, fy + 0.08, fz + 0.35);
      polishCloth.rotation.y = 0.3;
      wb.group.add(polishCloth);
      const spoutGasket = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x3a3a40, 0.55));
      spoutGasket.position.set(fx - 0.45, fy + 0.1, fz - 0.55);
      wb.group.add(spoutGasket);
    }
    // Plaza birdbath + stacked market crates
    {
      const bx = T.x - 5.2;
      const bz = T.z + 2.4;
      const by = heightAt(bx, bz);
      const pedestal = new THREE.Mesh(taperedPostGeo(0.7, 0.12, 0.18, 10), wb.mat(0xe8e0d4, 0.72, { map: Textures.stone }));
      pedestal.position.set(bx, by + 0.35, bz);
      pedestal.castShadow = true;
      wb.group.add(pedestal);
      const bowl = new THREE.Mesh(new THREE.SphereGeometry(0.45, 14, 10, 0, Math.PI * 2, Math.PI / 2, Math.PI / 2), wb.mat(0xf0ebe2, 0.55));
      (bowl.material as THREE.MeshStandardMaterial).side = THREE.DoubleSide;
      bowl.position.set(bx, by + 0.85, bz);
      wb.group.add(bowl);
      const water = new THREE.Mesh(
        new THREE.CircleGeometry(0.35, 16),
        new THREE.MeshStandardMaterial({ color: 0x5ac8e0, roughness: 0.2, transparent: true, opacity: 0.8 }),
      );
      water.rotation.x = -Math.PI / 2;
      water.position.set(bx, by + 0.82, bz);
      wb.group.add(water);
      for (let k = 0; k < 3; k++) {
        const crate = new THREE.Mesh(beveledBoxGeo(0.55, 0.4, 0.55, 0.04, 2), wb.mat(0x8a6a40, 0.85, { map: Textures.wood }));
        crate.position.set(T.x + 3.8 + (k % 2) * 0.5, heightAt(T.x + 3.8, T.z - 3.2) + 0.22 + Math.floor(k / 2) * 0.4, T.z - 3.2 + Math.floor(k / 2) * 0.15);
        crate.rotation.y = k * 0.2;
        crate.castShadow = true;
        wb.group.add(crate);
      }
      // Seed dish + sparrow at the birdbath rim
      const dish = new THREE.Mesh(new THREE.CylinderGeometry(0.14, 0.16, 0.06, 12), wb.mat(0xa89888, 0.75));
      dish.position.set(bx + 0.55, by + 0.08, bz + 0.35);
      dish.castShadow = true;
      wb.group.add(dish);
      for (let k = 0; k < 5; k++) {
        const crumb = new THREE.Mesh(new THREE.SphereGeometry(0.02, 6, 4), wb.mat(0xd8c878, 0.7));
        crumb.position.set(bx + 0.5 + (k % 3) * 0.04, by + 0.12, bz + 0.3 + Math.floor(k / 3) * 0.04);
        wb.group.add(crumb);
      }
      const sparrow = new THREE.Mesh(new THREE.SphereGeometry(0.07, 8, 6), wb.mat(0x6a5840, 0.65));
      sparrow.scale.set(1.2, 0.7, 0.9);
      sparrow.position.set(bx + 0.25, by + 0.95, bz + 0.15);
      wb.group.add(sparrow);
      // Seed sack + watering can by the birdbath crates
      const sack = new THREE.Mesh(beveledBoxGeo(0.4, 0.35, 0.3, 0.03, 2), wb.mat(0xc8b070, 0.85));
      sack.position.set(bx - 0.7, by + 0.2, bz + 0.55);
      sack.rotation.y = 0.35;
      sack.castShadow = true;
      wb.group.add(sack);
      const can = wateringCanMesh();
      can.position.set(bx - 1.1, by + 0.05, bz + 0.15);
      can.rotation.y = 0.6;
      wb.group.add(can);
      // Scrub brush + seed scoop by the birdbath
      const scrub = new THREE.Mesh(softRailGeo(0.35, 0.025, 6), wb.mat(0x6a4a32, 0.85));
      scrub.position.set(bx + 0.85, by + 0.12, bz - 0.25);
      scrub.rotation.z = 0.35;
      wb.group.add(scrub);
      const bristle = new THREE.Mesh(beveledBoxGeo(0.12, 0.1, 0.14, 0.02, 2), wb.mat(0xc4a878, 0.75));
      bristle.position.set(bx + 1.05, by + 0.08, bz - 0.25);
      wb.group.add(bristle);
      const scoop = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.09, 0.08, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
      scoop.position.set(bx - 0.35, by + 0.42, bz + 0.55);
      scoop.rotation.z = 0.4;
      wb.group.add(scoop);
      // Feather + spare seed cup by the birdbath
      const feather = new THREE.Mesh(softRailGeo(0.2, 0.01, 4), wb.mat(0xe8dcc0, 0.7));
      feather.position.set(bx + 0.45, by + 0.9, bz + 0.15);
      feather.rotation.z = 0.55;
      wb.group.add(feather);
      const seedCup = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.08, 10), wb.mat(0xa85a38, 0.75));
      seedCup.position.set(bx + 0.65, by + 0.08, bz + 0.45);
      seedCup.castShadow = true;
      wb.group.add(seedCup);
      // Nest twig + grit jar by the birdbath
      const twig = new THREE.Mesh(softRailGeo(0.22, 0.012, 4), wb.mat(0x6a4a32, 0.85));
      twig.position.set(bx - 0.2, by + 0.9, bz + 0.25);
      twig.rotation.z = 0.45;
      wb.group.add(twig);
      const gritJar = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.1, 10), wb.mat(0x8a9088, 0.45, { metalness: 0.3 }));
      gritJar.position.set(bx + 0.85, by + 0.1, bz + 0.55);
      wb.group.add(gritJar);
      // Moss scraper + spare perch dowel by the birdbath
      const mossScraper = new THREE.Mesh(softRailGeo(0.28, 0.015, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
      mossScraper.position.set(bx - 0.55, by + 0.12, bz - 0.35);
      mossScraper.rotation.z = 0.4;
      wb.group.add(mossScraper);
      const perchDowel = new THREE.Mesh(softRailGeo(0.2, 0.02, 6), wb.mat(0x6a4a32, 0.85));
      perchDowel.position.set(bx + 0.15, by + 0.95, bz - 0.2);
      perchDowel.rotation.y = 0.5;
      wb.group.add(perchDowel);
      // Basin rinse cup + spare feeder peg by the birdbath
      const rinseCup = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.08, 10), wb.mat(0xa89888, 0.75));
      rinseCup.position.set(bx + 0.65, by + 0.1, bz - 0.45);
      wb.group.add(rinseCup);
      const feederPeg = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0x6a4a32, 0.85));
      feederPeg.position.set(bx - 0.75, by + 0.55, bz + 0.15);
      feederPeg.rotation.z = 0.35;
      wb.group.add(feederPeg);
    }
  }
  // notice board (weekly shows + town requests)
  {
    const x = T.x + 6;
    const z = T.z + 4;
    const g = new THREE.Group();
    const wood = wb.mat(0x7a5536, 0.85, { map: Textures.wood });
    for (const sx of [-1.1, 1.1]) {
      const p = new THREE.Mesh(taperedPostGeo(2.6, 0.05, 0.08, 10), wood);
      p.position.set(sx, 1.3, 0);
      g.add(p);
    }
    const board = new THREE.Mesh(beveledBoxGeo(2.2, 1.4, 0.1, 0.04, 2), wb.mat(0xc8a070, 0.9, { map: Textures.wood }));
    board.position.y = 1.7;
    g.add(board);
    for (let k = 0; k < 5; k++) {
      const paper = new THREE.Mesh(new THREE.PlaneGeometry(0.45, 0.55), wb.mat([0xffffff, 0xfff4d0, 0xe8e0d0][k % 3]!, 0.9));
      paper.position.set(-0.8 + k * 0.4, 1.7 + (k % 2) * 0.2 - 0.1, 0.05);
      paper.rotation.z = (k - 2) * 0.05;
      g.add(paper);
    }
    // Soft pitched terracotta canopy (not a mauve flat slab)
    for (const s of [-1, 1] as const) {
      const roof = new THREE.Mesh(beveledBoxGeo(2.7, 0.1, 0.4, 0.03, 2), wb.mat(0xa85a38, 0.82, { map: Textures.shingles }));
      roof.position.set(0, 2.7, s * 0.18);
      roof.rotation.x = s * 0.35;
      g.add(roof);
    }
    g.position.set(x, heightAt(x, z), z);
    g.rotation.y = Math.atan2(T.x - x, T.z - z) + Math.PI;
    g.traverse((o) => ((o as THREE.Mesh).castShadow = true));
    wb.group.add(g);
    wb.collider(x, 1.3, z, 1.2, 1.3, 0.2, g.rotation.y);
    // Lean broom by the board
    {
      const by = heightAt(x + 1.4, z + 0.6);
      const handle = new THREE.Mesh(softRailGeo(1.5, 0.025, 6), wb.mat(0x6a4a32, 0.85));
      handle.position.set(x + 1.4, by + 0.75, z + 0.6);
      handle.rotation.z = 0.35;
      wb.group.add(handle);
      const bristles = new THREE.Mesh(new THREE.ConeGeometry(0.18, 0.35, 10), wb.mat(0xc8b070, 0.9));
      bristles.position.set(x + 1.85, by + 0.2, z + 0.6);
      bristles.rotation.z = Math.PI + 0.35;
      wb.group.add(bristles);
      // Chalk tin + thumbtack jar under the board
      const chalk = new THREE.Mesh(beveledBoxGeo(0.35, 0.12, 0.22, 0.02, 2), wb.mat(0xf4efe4, 0.65));
      chalk.position.set(x - 1.2, by + 0.1, z + 0.5);
      chalk.castShadow = true;
      wb.group.add(chalk);
      const jar = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.09, 0.16, 10), wb.mat(0x6aa8b0, 0.4, { metalness: 0.2 }));
      jar.position.set(x - 0.85, by + 0.12, z + 0.55);
      wb.group.add(jar);
      // Spare flyer stack + pencil under the notice board
      const stack = new THREE.Mesh(beveledBoxGeo(0.3, 0.06, 0.22, 0.015, 2), wb.mat(0xf4efe4, 0.7));
      stack.position.set(x + 0.85, by + 0.06, z + 0.55);
      stack.rotation.y = 0.25;
      wb.group.add(stack);
      const pencil = new THREE.Mesh(softRailGeo(0.22, 0.012, 4), wb.mat(0xd8b858, 0.55));
      pencil.position.set(x + 1.05, by + 0.1, z + 0.55);
      pencil.rotation.z = 0.3;
      wb.group.add(pencil);
      // Stapler + eraser under the notice board
      const stapler = new THREE.Mesh(beveledBoxGeo(0.18, 0.06, 0.1, 0.015, 2), wb.mat(0x3a3a40, 0.5, { metalness: 0.35 }));
      stapler.position.set(x - 0.35, by + 0.08, z + 0.55);
      stapler.castShadow = true;
      wb.group.add(stapler);
      const eraser = new THREE.Mesh(beveledBoxGeo(0.12, 0.04, 0.08, 0.01, 2), wb.mat(0xc46848, 0.65));
      eraser.position.set(x + 0.15, by + 0.06, z + 0.6);
      wb.group.add(eraser);
      // Push pins tin + spare tape roll under the notice board
      const pins = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.08, 10), wb.mat(0xa85a38, 0.65));
      pins.position.set(x + 0.5, by + 0.08, z + 0.7);
      pins.castShadow = true;
      wb.group.add(pins);
      const tape = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.05, 0.06, 10), wb.mat(0xf4efe4, 0.7));
      tape.rotation.z = Math.PI / 2;
      tape.position.set(x - 0.6, by + 0.08, z + 0.7);
      wb.group.add(tape);
      // Lost-and-found key + spare flyer clip under the notice board
      const foundKey = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
      foundKey.position.set(x + 0.65, by + 0.1, z + 0.45);
      foundKey.rotation.z = 0.4;
      wb.group.add(foundKey);
      const flyerClip = new THREE.Mesh(beveledBoxGeo(0.08, 0.03, 0.06, 0.01, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
      flyerClip.position.set(x - 0.15, by + 0.08, z + 0.75);
      wb.group.add(flyerClip);
      // Chalk stub + spare magnet strip under the notice board
      const chalkStub = new THREE.Mesh(softRailGeo(0.1, 0.015, 4), wb.mat(0xf4efe4, 0.7));
      chalkStub.position.set(x + 0.35, by + 0.08, z + 0.65);
      chalkStub.rotation.z = 0.45;
      wb.group.add(chalkStub);
      const magnetStrip = new THREE.Mesh(beveledBoxGeo(0.16, 0.02, 0.05, 0.005, 2), wb.mat(0x3a3a40, 0.55));
      magnetStrip.position.set(x - 0.45, by + 0.1, z + 0.55);
      magnetStrip.rotation.y = 0.25;
      wb.group.add(magnetStrip);
      // Flyer corner weight + spare tack pin under the notice board
      const cornerWeight = new THREE.Mesh(beveledBoxGeo(0.1, 0.05, 0.08, 0.01, 2), wb.mat(0xa09888, 0.85));
      cornerWeight.position.set(x + 0.55, by + 0.1, z + 0.45);
      cornerWeight.rotation.y = 0.3;
      wb.group.add(cornerWeight);
      const tackPin = new THREE.Mesh(softRailGeo(0.1, 0.01, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      tackPin.position.set(x - 0.55, by + 0.1, z + 0.75);
      tackPin.rotation.z = 0.4;
      wb.group.add(tackPin);
    }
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
    const x = T.x + Math.cos(a) * SHOP_RING;
    const z = T.z + Math.sin(a) * SHOP_RING;
    // Soft cobble apron under each shop — denser town ring toward world-map-render
    wb.groundDisc(x, z, 12, cobble, 0.05, 48);
    wb.groundDisc(x, z, 8, dirtSoft, 0.048, 36);
    for (let k = 0; k < 4; k++) {
      const sa = a + (k / 4) * Math.PI * 2;
      wb.groundDisc(x + Math.cos(sa) * 5.5, z + Math.sin(sa) * 5.5, 3.2, cobble, 0.05, 24);
    }
    // face the plaza: local +Z → toward center
    const yaw = Math.atan2(T.x - x, T.z - z);
    const info = shopBuilding(wb, x, z, yaw, s.name, s.color, s.accent, s.shop);
    npcSpots.push({ id: s.npc, x: info.npc.x, z: info.npc.z, yaw: yaw - Math.PI / 2 });
    wb.interact({ id: `shop_${s.shop}`, kind: "shop", x: info.browse.x, z: info.browse.z, y: 1.3, r: 1.6, label: `Browse ${s.name}`, data: { shop: s.shop, npc: s.npc } });
    shopRooms.push({ name: s.name, ...info.inside });
    // Mark’s — outdoor scuba tank rack (B108 cue, light clutter)
    if (s.shop === "equipment") {
      const ox = x + Math.cos(yaw) * 4.2;
      const oz = z + Math.sin(yaw) * 4.2;
      const oy = heightAt(ox, oz);
      const rack = new THREE.Mesh(beveledBoxGeo(1.8, 0.12, 0.55, 0.03, 2), wb.mat(0x8a6a48, 0.8, { map: Textures.wood }));
      rack.position.set(ox, oy + 0.08, oz);
      rack.rotation.y = yaw;
      wb.group.add(rack);
      for (let k = 0; k < 3; k++) {
        const lx = (k - 1) * 0.55;
        const tx = ox + Math.cos(yaw + Math.PI / 2) * lx;
        const tz = oz + Math.sin(yaw + Math.PI / 2) * lx;
        const tank = new THREE.Mesh(new THREE.CylinderGeometry(0.14, 0.15, 0.85, 12), wb.mat([0x3a7ac8, 0xe85a5a, 0xf0c040][k]!, 0.4, { metalness: 0.35 }));
        tank.position.set(tx, oy + 0.55, tz);
        tank.castShadow = true;
        wb.group.add(tank);
        const valve = new THREE.Mesh(new THREE.SphereGeometry(0.08, 8, 6), wb.mat(0x8a9088, 0.35, { metalness: 0.5 }));
        valve.position.set(tx, oy + 1.0, tz);
        wb.group.add(valve);
      }
      // Flipper crate + mask beside the tank rack
      const cx = ox + Math.cos(yaw) * 1.2;
      const cz = oz + Math.sin(yaw) * 1.2;
      const cy = heightAt(cx, cz);
      const crate = new THREE.Mesh(beveledBoxGeo(0.85, 0.4, 0.55, 0.04, 2), wb.mat(0x8a6a48, 0.85, { map: Textures.wood }));
      crate.position.set(cx, cy + 0.22, cz);
      crate.rotation.y = yaw;
      crate.castShadow = true;
      wb.group.add(crate);
      for (const s of [-1, 1] as const) {
        const fin = new THREE.Mesh(beveledBoxGeo(0.28, 0.06, 0.55, 0.02, 2), wb.mat(0x3a7ac8, 0.55));
        fin.position.set(cx + Math.cos(yaw + Math.PI / 2) * s * 0.18, cy + 0.48, cz + Math.sin(yaw + Math.PI / 2) * s * 0.18);
        fin.rotation.y = yaw;
        wb.group.add(fin);
      }
      const mask = new THREE.Mesh(new THREE.TorusGeometry(0.14, 0.035, 8, 14), wb.mat(0x2a2a2a, 0.45, { metalness: 0.3 }));
      mask.position.set(cx + Math.cos(yaw) * 0.15, cy + 0.55, cz + Math.sin(yaw) * 0.15);
      mask.rotation.y = yaw;
      wb.group.add(mask);
      // Snorkel tube + folded towel by the flipper crate
      const snorkel = new THREE.Mesh(softRailGeo(0.55, 0.02, 6), wb.mat(0x3a7ac8, 0.55));
      snorkel.position.set(cx + Math.cos(yaw + Math.PI / 2) * 0.55, cy + 0.55, cz + Math.sin(yaw + Math.PI / 2) * 0.55);
      snorkel.rotation.z = 0.7;
      snorkel.rotation.y = yaw;
      wb.group.add(snorkel);
      const towel = new THREE.Mesh(beveledBoxGeo(0.45, 0.08, 0.35, 0.02, 2), wb.mat(0xe8dcc0, 0.75));
      towel.position.set(cx - Math.cos(yaw) * 0.55, cy + 0.08, cz - Math.sin(yaw) * 0.55);
      towel.rotation.y = yaw + 0.3;
      towel.castShadow = true;
      wb.group.add(towel);
      // Dive slate + weight belt coil by Mark’s rack
      const slate = new THREE.Mesh(beveledBoxGeo(0.28, 0.04, 0.35, 0.015, 2), wb.mat(0x3a4a58, 0.65));
      slate.position.set(cx + Math.cos(yaw) * 0.7, cy + 0.08, cz + Math.sin(yaw) * 0.7);
      slate.rotation.y = yaw + 0.2;
      slate.castShadow = true;
      wb.group.add(slate);
      const weights = new THREE.Mesh(new THREE.TorusGeometry(0.16, 0.04, 8, 14), wb.mat(0x5a5a60, 0.4, { metalness: 0.55 }));
      weights.rotation.x = Math.PI / 2;
      weights.position.set(cx - Math.cos(yaw + Math.PI / 2) * 0.7, cy + 0.08, cz - Math.sin(yaw + Math.PI / 2) * 0.7);
      wb.group.add(weights);
      // Dive marker pencil + spare O-ring by Mark’s slate
      const marker = new THREE.Mesh(softRailGeo(0.22, 0.012, 6), wb.mat(0xc46848, 0.65));
      marker.position.set(cx + Math.cos(yaw) * 0.95, cy + 0.12, cz + Math.sin(yaw) * 0.95);
      marker.rotation.z = 0.35;
      wb.group.add(marker);
      const oring = new THREE.Mesh(new THREE.TorusGeometry(0.06, 0.015, 6, 12), wb.mat(0x2a2a2a, 0.55));
      oring.rotation.x = Math.PI / 2;
      oring.position.set(cx + Math.cos(yaw + Math.PI / 2) * 0.85, cy + 0.06, cz + Math.sin(yaw + Math.PI / 2) * 0.85);
      wb.group.add(oring);
      // Pressure gauge + spare fin strap by Mark’s rack
      const gauge = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.07, 0.04, 12), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      gauge.position.set(cx - Math.cos(yaw) * 0.85, cy + 0.1, cz - Math.sin(yaw) * 0.85);
      gauge.rotation.x = Math.PI / 2;
      wb.group.add(gauge);
      const finStrap = new THREE.Mesh(new THREE.TorusGeometry(0.08, 0.015, 6, 12), wb.mat(0x3a7ac8, 0.55));
      finStrap.rotation.x = Math.PI / 2;
      finStrap.position.set(cx + Math.cos(yaw + Math.PI / 2) * -0.95, cy + 0.08, cz + Math.sin(yaw + Math.PI / 2) * -0.95);
      wb.group.add(finStrap);
      // Mask defog wipe + spare tank valve knob by Mark’s rack
      const defogWipe = new THREE.Mesh(beveledBoxGeo(0.14, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
      defogWipe.position.set(cx + Math.cos(yaw) * 0.65, cy + 0.08, cz + Math.sin(yaw) * 0.65);
      defogWipe.rotation.y = yaw;
      wb.group.add(defogWipe);
      const valveKnob = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.05, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      valveKnob.position.set(cx - Math.cos(yaw + Math.PI / 2) * 0.55, cy + 0.1, cz - Math.sin(yaw + Math.PI / 2) * 0.55);
      wb.group.add(valveKnob);
      // Snorkel purge valve + spare BC dump cord by Mark’s rack
      const purgeValve = new THREE.Mesh(new THREE.CylinderGeometry(0.035, 0.04, 0.06, 8), wb.mat(0x3a7ac8, 0.55));
      purgeValve.position.set(cx + Math.cos(yaw + Math.PI / 2) * 0.75, cy + 0.1, cz + Math.sin(yaw + Math.PI / 2) * 0.75);
      wb.group.add(purgeValve);
      const dumpCord = new THREE.Mesh(softRailGeo(0.2, 0.012, 4), wb.mat(0xc46848, 0.65));
      dumpCord.position.set(cx - Math.cos(yaw) * 0.55, cy + 0.1, cz - Math.sin(yaw) * 0.55);
      dumpCord.rotation.z = 0.4;
      wb.group.add(dumpCord);
    }
    // Mary’s — outdoor treat basket stand (light plaza clutter)
    if (s.shop === "treat") {
      const ox = x + Math.cos(yaw) * 3.8;
      const oz = z + Math.sin(yaw) * 3.8;
      const oy = heightAt(ox, oz);
      const stand = new THREE.Mesh(beveledBoxGeo(1.1, 0.7, 0.7, 0.04, 2), wb.mat(0x8a6a48, 0.8, { map: Textures.wood }));
      stand.position.set(ox, oy + 0.38, oz);
      stand.rotation.y = yaw;
      stand.castShadow = true;
      wb.group.add(stand);
      for (let k = 0; k < 4; k++) {
        const a = (k / 4) * Math.PI * 2 + 0.2;
        const treat = new THREE.Mesh(new THREE.SphereGeometry(0.12, 10, 8), wb.mat([0xc46848, 0xd8b070, 0x6a8a5a, 0xe8dcc0][k]!, 0.7));
        treat.position.set(ox + Math.cos(a) * 0.22, oy + 0.85, oz + Math.sin(a) * 0.22);
        wb.group.add(treat);
      }
      const awning = new THREE.Mesh(beveledBoxGeo(1.3, 0.06, 0.9, 0.02, 2), wb.mat(0xc46848, 0.75));
      awning.position.set(ox, oy + 1.25, oz);
      awning.rotation.y = yaw;
      wb.group.add(awning);
      // Cookie jar + scoop beside the treat stand
      const jx = ox + Math.cos(yaw + Math.PI / 2) * 0.95;
      const jz = oz + Math.sin(yaw + Math.PI / 2) * 0.95;
      const jy = heightAt(jx, jz);
      const jar = new THREE.Mesh(new THREE.CylinderGeometry(0.18, 0.2, 0.4, 12), wb.mat(0xe8dcc0, 0.45, { metalness: 0.1 }));
      jar.position.set(jx, jy + 0.25, jz);
      jar.castShadow = true;
      wb.group.add(jar);
      const lid = new THREE.Mesh(new THREE.CylinderGeometry(0.2, 0.2, 0.06, 12), wb.mat(0xa85a38, 0.7));
      lid.position.set(jx, jy + 0.48, jz);
      wb.group.add(lid);
      const scoop = new THREE.Mesh(beveledBoxGeo(0.22, 0.06, 0.28, 0.02, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.4 }));
      scoop.position.set(jx + Math.cos(yaw) * 0.35, jy + 0.08, jz + Math.sin(yaw) * 0.35);
      scoop.rotation.y = yaw;
      wb.group.add(scoop);
      // Price chalk board + paper treat bag by Mary’s jar
      const chalk = new THREE.Mesh(beveledBoxGeo(0.4, 0.35, 0.05, 0.015, 2), wb.mat(0x2a3a2a, 0.7));
      chalk.position.set(jx - Math.cos(yaw + Math.PI / 2) * 0.55, jy + 0.55, jz - Math.sin(yaw + Math.PI / 2) * 0.55);
      chalk.rotation.y = yaw;
      chalk.castShadow = true;
      wb.group.add(chalk);
      const bag = new THREE.Mesh(beveledBoxGeo(0.18, 0.28, 0.12, 0.02, 2), wb.mat(0xd8c8a8, 0.8));
      bag.position.set(jx + Math.cos(yaw) * 0.55, jy + 0.16, jz + Math.sin(yaw) * 0.55);
      bag.rotation.y = yaw;
      wb.group.add(bag);
      // Ribbon spool + crumb dish by Mary’s treat stand
      const ribbon = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.07, 0.1, 10), wb.mat(0xc46848, 0.65));
      ribbon.rotation.z = Math.PI / 2;
      ribbon.position.set(ox + Math.cos(yaw + Math.PI / 2) * -0.85, oy + 0.78, oz + Math.sin(yaw + Math.PI / 2) * -0.85);
      wb.group.add(ribbon);
      const dish = new THREE.Mesh(new THREE.CylinderGeometry(0.12, 0.14, 0.05, 12), wb.mat(0xe8dcc0, 0.65));
      dish.position.set(ox + Math.cos(yaw) * 0.65, oy + 0.78, oz + Math.sin(yaw) * 0.65);
      wb.group.add(dish);
      // Gift tag + candy tongs by Mary’s treat stand
      const tag = new THREE.Mesh(beveledBoxGeo(0.12, 0.08, 0.02, 0.008, 2), wb.mat(0xf4efe4, 0.7));
      tag.position.set(ox - Math.cos(yaw) * 0.55, oy + 0.82, oz - Math.sin(yaw) * 0.55);
      tag.rotation.y = yaw;
      wb.group.add(tag);
      const tongs = new THREE.Mesh(softRailGeo(0.32, 0.012, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
      tongs.position.set(ox + Math.cos(yaw + Math.PI / 2) * 0.55, oy + 0.82, oz + Math.sin(yaw + Math.PI / 2) * 0.55);
      tongs.rotation.z = -0.4;
      wb.group.add(tongs);
      // Sugar scoop + spare jar ring by Mary’s treat stand
      const sugarScoop = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.08, 0.06, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.4 }));
      sugarScoop.position.set(jx - Math.cos(yaw) * 0.4, jy + 0.1, jz - Math.sin(yaw) * 0.4);
      sugarScoop.rotation.z = 0.35;
      wb.group.add(sugarScoop);
      const jarRing = new THREE.Mesh(new THREE.TorusGeometry(0.1, 0.015, 6, 12), wb.mat(0xa85a38, 0.7));
      jarRing.rotation.x = Math.PI / 2;
      jarRing.position.set(jx + Math.cos(yaw + Math.PI / 2) * 0.45, jy + 0.1, jz + Math.sin(yaw + Math.PI / 2) * 0.45);
      wb.group.add(jarRing);
      // Sample tray + spare bag clip by Mary’s treat stand
      const sampleTray = new THREE.Mesh(beveledBoxGeo(0.22, 0.04, 0.16, 0.015, 2), wb.mat(0x8a6a48, 0.8, { map: Textures.wood }));
      sampleTray.position.set(ox + Math.cos(yaw) * 0.55, oy + 0.75, oz + Math.sin(yaw) * 0.55);
      sampleTray.rotation.y = yaw;
      wb.group.add(sampleTray);
      const bagClip = new THREE.Mesh(beveledBoxGeo(0.08, 0.03, 0.06, 0.01, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
      bagClip.position.set(jx + Math.cos(yaw) * -0.55, jy + 0.1, jz + Math.sin(yaw) * -0.55);
      bagClip.rotation.y = yaw;
      wb.group.add(bagClip);
      // Honey drizzle pot + spare twine bow by Mary’s treat stand
      const honeyPot = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.1, 10), wb.mat(0xd8a848, 0.65));
      honeyPot.position.set(ox + Math.cos(yaw + Math.PI / 2) * 0.65, oy + 0.78, oz + Math.sin(yaw + Math.PI / 2) * 0.65);
      wb.group.add(honeyPot);
      const twineBow = new THREE.Mesh(new THREE.TorusGeometry(0.05, 0.012, 6, 10), wb.mat(0xc8b070, 0.75));
      twineBow.position.set(jx + Math.cos(yaw + Math.PI / 2) * -0.55, jy + 0.1, jz + Math.sin(yaw + Math.PI / 2) * -0.55);
      wb.group.add(twineBow);
    }
    // Gary’s — outdoor saddle rack + bridle pegs
    if (s.shop === "tack") {
      const ox = x + Math.cos(yaw) * 4.0;
      const oz = z + Math.sin(yaw) * 4.0;
      const oy = heightAt(ox, oz);
      const rail = new THREE.Mesh(softRailGeo(1.8, 0.05, 10), wb.mat(0x6a4a32, 0.85, { map: Textures.wood }));
      rail.position.set(ox, oy + 1.05, oz);
      rail.rotation.y = yaw + Math.PI / 2;
      wb.group.add(rail);
      for (const side of [-0.75, 0.75] as const) {
        const post = new THREE.Mesh(taperedPostGeo(1.5, 0.05, 0.08, 8), wb.mat(0x6a4a32, 0.85, { map: Textures.wood }));
        const px = ox + Math.cos(yaw + Math.PI / 2) * side;
        const pz = oz + Math.sin(yaw + Math.PI / 2) * side;
        post.position.set(px, oy + 0.75, pz);
        wb.group.add(post);
      }
      for (let k = 0; k < 2; k++) {
        const sx = (k - 0.5) * 0.7;
        const saddle = new THREE.Mesh(beveledBoxGeo(0.55, 0.28, 0.7, 0.05, 2), wb.mat(0x6a3a24, 0.75));
        const px = ox + Math.cos(yaw + Math.PI / 2) * sx;
        const pz = oz + Math.sin(yaw + Math.PI / 2) * sx;
        saddle.position.set(px, oy + 1.2, pz);
        saddle.rotation.y = yaw;
        saddle.castShadow = true;
        wb.group.add(saddle);
      }
      // Grooming kit crate under the saddle rail
      const kx = ox + Math.cos(yaw) * 0.85;
      const kz = oz + Math.sin(yaw) * 0.85;
      const ky = heightAt(kx, kz);
      const kit = new THREE.Mesh(beveledBoxGeo(0.7, 0.28, 0.45, 0.03, 2), wb.mat(0x8a6a48, 0.85, { map: Textures.wood }));
      kit.position.set(kx, ky + 0.16, kz);
      kit.rotation.y = yaw;
      kit.castShadow = true;
      wb.group.add(kit);
      const brush = new THREE.Mesh(softRailGeo(0.35, 0.04, 6), wb.mat(0x6a4a32, 0.85));
      brush.position.set(kx, ky + 0.38, kz);
      brush.rotation.y = yaw;
      wb.group.add(brush);
      // Bridle coil + hoof-oil tin by the grooming kit
      const bridle = new THREE.Mesh(new THREE.TorusGeometry(0.16, 0.03, 8, 14), wb.mat(0x4a3a28, 0.7));
      bridle.rotation.x = Math.PI / 2;
      bridle.position.set(kx + Math.cos(yaw + Math.PI / 2) * 0.45, ky + 0.08, kz + Math.sin(yaw + Math.PI / 2) * 0.45);
      wb.group.add(bridle);
      const oil = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.08, 0.16, 10), wb.mat(0x6a5040, 0.55));
      oil.position.set(kx - Math.cos(yaw + Math.PI / 2) * 0.4, ky + 0.12, kz - Math.sin(yaw + Math.PI / 2) * 0.4);
      oil.castShadow = true;
      wb.group.add(oil);
      // Polish rag + spare stirrup by Gary’s kit
      const rag = new THREE.Mesh(beveledBoxGeo(0.22, 0.04, 0.16, 0.015, 2), wb.mat(0xe8dcc0, 0.7));
      rag.position.set(kx + Math.cos(yaw) * 0.45, ky + 0.32, kz + Math.sin(yaw) * 0.45);
      rag.rotation.y = yaw + 0.3;
      wb.group.add(rag);
      const stirrup = new THREE.Mesh(new THREE.TorusGeometry(0.1, 0.02, 6, 12), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      stirrup.position.set(kx - Math.cos(yaw) * 0.5, ky + 0.12, kz - Math.sin(yaw) * 0.5);
      stirrup.rotation.y = yaw;
      wb.group.add(stirrup);
      // Hoof pick + spare bit by Gary’s kit
      const pick = new THREE.Mesh(softRailGeo(0.28, 0.015, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      pick.position.set(kx + Math.cos(yaw + Math.PI / 2) * -0.55, ky + 0.35, kz + Math.sin(yaw + Math.PI / 2) * -0.55);
      pick.rotation.z = 0.5;
      wb.group.add(pick);
      const bit = new THREE.Mesh(softRailGeo(0.2, 0.018, 6), wb.mat(0xa8b0a8, 0.35, { metalness: 0.6 }));
      bit.position.set(kx + Math.cos(yaw + Math.PI / 2) * 0.6, ky + 0.35, kz + Math.sin(yaw + Math.PI / 2) * 0.6);
      bit.rotation.y = yaw;
      wb.group.add(bit);
      // Saddle soap tin + spare girth buckle by Gary’s kit
      const soapTin = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.08, 0.08, 10), wb.mat(0xf4efe4, 0.65));
      soapTin.position.set(kx + Math.cos(yaw) * -0.35, ky + 0.12, kz + Math.sin(yaw) * -0.35);
      wb.group.add(soapTin);
      const buckle = new THREE.Mesh(beveledBoxGeo(0.1, 0.04, 0.08, 0.01, 2), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
      buckle.position.set(kx + Math.cos(yaw + Math.PI / 2) * -0.35, ky + 0.35, kz + Math.sin(yaw + Math.PI / 2) * -0.35);
      buckle.rotation.y = yaw;
      wb.group.add(buckle);
      // Stitch awl + spare keepers by Gary’s kit
      const stitchAwl = new THREE.Mesh(softRailGeo(0.18, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      stitchAwl.position.set(kx + Math.cos(yaw) * 0.45, ky + 0.12, kz + Math.sin(yaw) * 0.45);
      stitchAwl.rotation.z = 0.4;
      wb.group.add(stitchAwl);
      const keepers = new THREE.Mesh(new THREE.TorusGeometry(0.05, 0.012, 6, 10), wb.mat(0xc8b070, 0.75));
      keepers.rotation.x = Math.PI / 2;
      keepers.position.set(kx + Math.cos(yaw + Math.PI / 2) * 0.35, ky + 0.12, kz + Math.sin(yaw + Math.PI / 2) * 0.35);
      wb.group.add(keepers);
      // Edge beveler + spare concho by Gary’s kit
      const beveler = new THREE.Mesh(softRailGeo(0.16, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      beveler.position.set(kx + Math.cos(yaw + Math.PI / 2) * -0.55, ky + 0.12, kz + Math.sin(yaw + Math.PI / 2) * -0.55);
      beveler.rotation.z = 0.35;
      wb.group.add(beveler);
      const concho = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.04, 0.02, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.55 }));
      concho.position.set(kx - Math.cos(yaw) * 0.4, ky + 0.1, kz - Math.sin(yaw) * 0.4);
      wb.group.add(concho);
    }
    // Frank’s — outdoor nursery pots
    if (s.shop === "plant") {
      const ox = x + Math.cos(yaw) * 3.9;
      const oz = z + Math.sin(yaw) * 3.9;
      const oy = heightAt(ox, oz);
      for (let k = 0; k < 5; k++) {
        const side = (k - 2) * 0.45;
        const px = ox + Math.cos(yaw + Math.PI / 2) * side;
        const pz = oz + Math.sin(yaw + Math.PI / 2) * side;
        const pot = new THREE.Mesh(new THREE.CylinderGeometry(0.18, 0.22, 0.28, 10), wb.mat(0xa85038, 0.8));
        pot.position.set(px, oy + 0.16, pz);
        pot.castShadow = true;
        wb.group.add(pot);
        const plant = new THREE.Mesh(new THREE.IcosahedronGeometry(0.18 + (k % 3) * 0.04, 1), wb.mat([0x5aaa4a, 0x7ac85a, 0x4a8a3a][k % 3]!, 0.8));
        plant.scale.y = 0.85;
        plant.position.set(px, oy + 0.42, pz);
        wb.group.add(plant);
      }
      // Seed sack + watering can at the nursery edge
      const sx = ox + Math.cos(yaw) * 0.9;
      const sz = oz + Math.sin(yaw) * 0.9;
      const sy = heightAt(sx, sz);
      const sack = new THREE.Mesh(beveledBoxGeo(0.45, 0.4, 0.35, 0.04, 2), wb.mat(0xc8b070, 0.85));
      sack.position.set(sx, sy + 0.22, sz);
      sack.rotation.y = yaw;
      sack.castShadow = true;
      wb.group.add(sack);
      const can = wateringCanMesh();
      can.position.set(sx + Math.cos(yaw + Math.PI / 2) * 0.55, sy + 0.05, sz + Math.sin(yaw + Math.PI / 2) * 0.55);
      can.rotation.y = yaw;
      wb.group.add(can);
      // Hand trowel + plant-tag stakes by Frank’s sack
      const handle = new THREE.Mesh(softRailGeo(0.32, 0.02, 6), wb.mat(0x6a4a32, 0.85));
      handle.position.set(sx - Math.cos(yaw + Math.PI / 2) * 0.5, sy + 0.1, sz - Math.sin(yaw + Math.PI / 2) * 0.5);
      handle.rotation.z = 0.25;
      wb.group.add(handle);
      const blade = new THREE.Mesh(beveledBoxGeo(0.1, 0.02, 0.16, 0.01, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      blade.position.set(sx - Math.cos(yaw + Math.PI / 2) * 0.65, sy + 0.06, sz - Math.sin(yaw + Math.PI / 2) * 0.65);
      wb.group.add(blade);
      for (let k = 0; k < 3; k++) {
        const stake = new THREE.Mesh(taperedPostGeo(0.35, 0.01, 0.015, 4), wb.mat(0xf0ebe2, 0.65));
        stake.position.set(sx + Math.cos(yaw) * 0.35 + Math.cos(yaw + Math.PI / 2) * (k - 1) * 0.12, sy + 0.2, sz + Math.sin(yaw) * 0.35 + Math.sin(yaw + Math.PI / 2) * (k - 1) * 0.12);
        wb.group.add(stake);
      }
      // Pruning shears + potting soil scoop by Frank’s nursery
      const shears = new THREE.Mesh(softRailGeo(0.32, 0.015, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      shears.position.set(sx + Math.cos(yaw) * -0.45, sy + 0.08, sz + Math.sin(yaw) * -0.45);
      shears.rotation.z = 0.4;
      wb.group.add(shears);
      const scoop = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.1, 0.08, 10), wb.mat(0x8a6a48, 0.85));
      scoop.position.set(sx + Math.cos(yaw + Math.PI / 2) * -0.55, sy + 0.08, sz + Math.sin(yaw + Math.PI / 2) * -0.55);
      scoop.rotation.z = 0.35;
      wb.group.add(scoop);
      // Seed packet + garden gloves by Frank’s nursery
      const packet = new THREE.Mesh(beveledBoxGeo(0.12, 0.16, 0.02, 0.008, 2), wb.mat(0xd8c878, 0.7));
      packet.position.set(sx + Math.cos(yaw) * 0.55, sy + 0.35, sz + Math.sin(yaw) * 0.55);
      packet.rotation.y = yaw;
      wb.group.add(packet);
      const gloves = new THREE.Mesh(beveledBoxGeo(0.2, 0.05, 0.14, 0.015, 2), wb.mat(0x6a8a5a, 0.75));
      gloves.position.set(sx - Math.cos(yaw) * 0.55, sy + 0.08, sz - Math.sin(yaw) * 0.55);
      gloves.rotation.y = yaw + 0.25;
      wb.group.add(gloves);
      // Watering timer + plant marker chalk by Frank’s nursery
      const timer = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.06, 0.05, 10), wb.mat(0x3a4a58, 0.55));
      timer.position.set(sx + Math.cos(yaw + Math.PI / 2) * 0.65, sy + 0.08, sz + Math.sin(yaw + Math.PI / 2) * 0.65);
      wb.group.add(timer);
      const markerChalk = new THREE.Mesh(softRailGeo(0.12, 0.015, 4), wb.mat(0xf4efe4, 0.7));
      markerChalk.position.set(sx + Math.cos(yaw) * -0.7, sy + 0.1, sz + Math.sin(yaw) * -0.7);
      markerChalk.rotation.z = 0.4;
      wb.group.add(markerChalk);
      // Rooting hormone jar + spare pot saucer by Frank’s nursery
      const hormoneJar = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.1, 10), wb.mat(0xa85a38, 0.65));
      hormoneJar.position.set(sx + Math.cos(yaw + Math.PI / 2) * -0.75, sy + 0.1, sz + Math.sin(yaw + Math.PI / 2) * -0.75);
      wb.group.add(hormoneJar);
      const potSaucer = new THREE.Mesh(new THREE.CylinderGeometry(0.12, 0.14, 0.04, 12), wb.mat(0xa89888, 0.75));
      potSaucer.position.set(sx + Math.cos(yaw) * 0.85, sy + 0.06, sz + Math.sin(yaw) * 0.85);
      wb.group.add(potSaucer);
      // Grafting tape roll + spare label stick by Frank’s nursery
      const graftTape = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.05, 0.08, 10), wb.mat(0xc8b070, 0.7));
      graftTape.position.set(sx + Math.cos(yaw + Math.PI / 2) * 0.9, sy + 0.08, sz + Math.sin(yaw + Math.PI / 2) * 0.9);
      graftTape.rotation.z = Math.PI / 2;
      wb.group.add(graftTape);
      const labelStick = new THREE.Mesh(softRailGeo(0.22, 0.012, 4), wb.mat(0xf0ebe2, 0.55));
      labelStick.position.set(sx + Math.cos(yaw) * -0.9, sy + 0.14, sz + Math.sin(yaw) * -0.9);
      labelStick.rotation.z = 0.2;
      wb.group.add(labelStick);
    }
    // Ray’s — outdoor clothing rack
    if (s.shop === "clothes") {
      const ox = x + Math.cos(yaw) * 3.9;
      const oz = z + Math.sin(yaw) * 3.9;
      const oy = heightAt(ox, oz);
      const bar = new THREE.Mesh(softRailGeo(1.6, 0.035, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.4 }));
      bar.position.set(ox, oy + 1.35, oz);
      bar.rotation.y = yaw + Math.PI / 2;
      wb.group.add(bar);
      for (const side of [-0.7, 0.7] as const) {
        const post = new THREE.Mesh(taperedPostGeo(1.5, 0.04, 0.06, 8), wb.mat(0x8a9088, 0.4, { metalness: 0.35 }));
        post.position.set(ox + Math.cos(yaw + Math.PI / 2) * side, oy + 0.75, oz + Math.sin(yaw + Math.PI / 2) * side);
        wb.group.add(post);
      }
      for (let k = 0; k < 4; k++) {
        const side = (k - 1.5) * 0.35;
        const garment = new THREE.Mesh(beveledBoxGeo(0.28, 0.55, 0.08, 0.02, 2), wb.mat([0xc46848, 0x6ac8d8, 0xffffff, 0x8a9a78][k]!, 0.75));
        garment.position.set(ox + Math.cos(yaw + Math.PI / 2) * side, oy + 1.0, oz + Math.sin(yaw + Math.PI / 2) * side);
        garment.rotation.y = yaw;
        wb.group.add(garment);
      }
      // Boot pair under the rack
      for (const s of [-1, 1] as const) {
        const boot = new THREE.Mesh(beveledBoxGeo(0.18, 0.28, 0.35, 0.03, 2), wb.mat(0x4a3a28, 0.8));
        boot.position.set(
          ox + Math.cos(yaw) * 0.35 + Math.cos(yaw + Math.PI / 2) * s * 0.2,
          oy + 0.16,
          oz + Math.sin(yaw) * 0.35 + Math.sin(yaw + Math.PI / 2) * s * 0.2,
        );
        boot.rotation.y = yaw;
        boot.castShadow = true;
        wb.group.add(boot);
      }
      // Hat box + folded scarf under Ray’s rack
      const box = new THREE.Mesh(beveledBoxGeo(0.4, 0.22, 0.4, 0.03, 2), wb.mat(0xa85a38, 0.75));
      box.position.set(ox - Math.cos(yaw) * 0.55, oy + 0.14, oz - Math.sin(yaw) * 0.55);
      box.rotation.y = yaw;
      box.castShadow = true;
      wb.group.add(box);
      const scarf = new THREE.Mesh(beveledBoxGeo(0.45, 0.05, 0.28, 0.015, 2), wb.mat(0xc46848, 0.7));
      scarf.position.set(ox - Math.cos(yaw) * 0.55, oy + 0.28, oz - Math.sin(yaw) * 0.55);
      scarf.rotation.y = yaw + 0.2;
      wb.group.add(scarf);
      // Measuring tape + pin cushion by Ray’s rack
      const tape = new THREE.Mesh(beveledBoxGeo(0.22, 0.08, 0.18, 0.02, 2), wb.mat(0xc46848, 0.65));
      tape.position.set(ox + Math.cos(yaw + Math.PI / 2) * 0.85, oy + 0.1, oz + Math.sin(yaw + Math.PI / 2) * 0.85);
      tape.rotation.y = yaw;
      tape.castShadow = true;
      wb.group.add(tape);
      const cushion = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.09, 0.06, 10), wb.mat(0x6a8a5a, 0.7));
      cushion.position.set(ox + Math.cos(yaw + Math.PI / 2) * -0.85, oy + 0.08, oz + Math.sin(yaw + Math.PI / 2) * -0.85);
      wb.group.add(cushion);
      // Button tin + tailor chalk by Ray’s rack
      const tin = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.07, 0.06, 10), wb.mat(0xa85a38, 0.65));
      tin.position.set(ox + Math.cos(yaw) * 0.7, oy + 0.08, oz + Math.sin(yaw) * 0.7);
      tin.castShadow = true;
      wb.group.add(tin);
      const chalk = new THREE.Mesh(beveledBoxGeo(0.1, 0.04, 0.06, 0.01, 2), wb.mat(0xf4efe4, 0.7));
      chalk.position.set(ox - Math.cos(yaw + Math.PI / 2) * 0.55, oy + 0.08, oz - Math.sin(yaw + Math.PI / 2) * 0.55);
      chalk.rotation.y = yaw;
      wb.group.add(chalk);
      // Thimble + spare hanger hook by Ray’s rack
      const thimble = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.06, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      thimble.position.set(ox + Math.cos(yaw + Math.PI / 2) * 0.75, oy + 0.08, oz + Math.sin(yaw + Math.PI / 2) * 0.75);
      wb.group.add(thimble);
      const hanger = new THREE.Mesh(new THREE.TorusGeometry(0.06, 0.01, 6, 10, Math.PI * 1.2), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
      hanger.position.set(ox - Math.cos(yaw) * 0.45, oy + 1.25, oz - Math.sin(yaw) * 0.45);
      hanger.rotation.z = 0.3;
      wb.group.add(hanger);
      // Ribbon spool + spare cufflink by Ray’s rack
      const ribbonSpool = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.05, 0.08, 10), wb.mat(0xc86a78, 0.65));
      ribbonSpool.rotation.z = Math.PI / 2;
      ribbonSpool.position.set(ox + Math.cos(yaw) * 0.55, oy + 0.1, oz + Math.sin(yaw) * 0.55);
      wb.group.add(ribbonSpool);
      const cufflink = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.03, 0.02, 8), wb.mat(0xc8a848, 0.4, { metalness: 0.55 }));
      cufflink.position.set(ox - Math.cos(yaw + Math.PI / 2) * 0.85, oy + 0.08, oz - Math.sin(yaw + Math.PI / 2) * 0.85);
      wb.group.add(cufflink);
      // Seam ripper + spare button card by Ray’s rack
      const seamRipper = new THREE.Mesh(softRailGeo(0.16, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      seamRipper.position.set(ox + Math.cos(yaw + Math.PI / 2) * -0.55, oy + 0.1, oz + Math.sin(yaw + Math.PI / 2) * -0.55);
      seamRipper.rotation.z = 0.35;
      wb.group.add(seamRipper);
      const buttonCard = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.08, 0.01, 2), wb.mat(0xf4efe4, 0.7));
      buttonCard.position.set(ox + Math.cos(yaw) * -0.55, oy + 0.08, oz + Math.sin(yaw) * -0.55);
      buttonCard.rotation.y = yaw;
      wb.group.add(buttonCard);
    }
    // Rosa’s — outdoor hitching posts for market horses
    if (s.shop === "horse_market") {
      const ox = x + Math.cos(yaw) * 5.2;
      const oz = z + Math.sin(yaw) * 5.2;
      const oy = heightAt(ox, oz);
      for (let k = 0; k < 3; k++) {
        const side = (k - 1) * 1.4;
        const px = ox + Math.cos(yaw + Math.PI / 2) * side;
        const pz = oz + Math.sin(yaw + Math.PI / 2) * side;
        const post = new THREE.Mesh(taperedPostGeo(1.6, 0.07, 0.1, 8), wb.mat(0x6a4a32, 0.88, { map: Textures.wood }));
        post.position.set(px, oy + 0.8, pz);
        post.castShadow = true;
        wb.group.add(post);
        const ring = new THREE.Mesh(new THREE.TorusGeometry(0.08, 0.02, 6, 12), wb.mat(0x8a9088, 0.35, { metalness: 0.5 }));
        ring.position.set(px, oy + 1.35, pz);
        ring.rotation.y = yaw;
        wb.group.add(ring);
      }
      const rail = new THREE.Mesh(softRailGeo(3.0, 0.045, 10), wb.mat(0x6a4a32, 0.85, { map: Textures.wood }));
      rail.position.set(ox, oy + 1.15, oz);
      rail.rotation.y = yaw + Math.PI / 2;
      wb.group.add(rail);
      // Feed tub + manure fork at the hitch line
      const tub = new THREE.Mesh(new THREE.CylinderGeometry(0.35, 0.4, 0.4, 12), wb.mat(0x6a5040, 0.75));
      tub.position.set(ox + Math.cos(yaw) * 1.2, oy + 0.22, oz + Math.sin(yaw) * 1.2);
      tub.castShadow = true;
      wb.group.add(tub);
      const feed = new THREE.Mesh(new THREE.CylinderGeometry(0.28, 0.28, 0.1, 10), wb.mat(0xd8b858, 0.95));
      feed.position.set(tub.position.x, oy + 0.45, tub.position.z);
      wb.group.add(feed);
      const fork = new THREE.Mesh(softRailGeo(1.4, 0.025, 6), wb.mat(0x6a4a32, 0.85));
      fork.position.set(ox + Math.cos(yaw + Math.PI / 2) * 2.2, oy + 0.7, oz + Math.sin(yaw + Math.PI / 2) * 2.2);
      fork.rotation.z = 0.4;
      wb.group.add(fork);
      for (let t = 0; t < 3; t++) {
        const tine = new THREE.Mesh(softRailGeo(0.3, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
        tine.position.set(
          ox + Math.cos(yaw + Math.PI / 2) * 2.55,
          oy + 0.28 + t * 0.07,
          oz + Math.sin(yaw + Math.PI / 2) * 2.55 + (t - 1) * 0.05,
        );
        tine.rotation.z = 0.9;
        wb.group.add(tine);
      }
      // Lead rope coil + water bucket at Rosa’s hitch
      const coil = new THREE.Mesh(new THREE.TorusGeometry(0.16, 0.035, 8, 14), wb.mat(0xc8b070, 0.75));
      coil.rotation.x = Math.PI / 2;
      coil.position.set(ox + Math.cos(yaw + Math.PI / 2) * -2.0, oy + 0.08, oz + Math.sin(yaw + Math.PI / 2) * -2.0);
      wb.group.add(coil);
      const bucket = new THREE.Mesh(new THREE.CylinderGeometry(0.2, 0.24, 0.35, 12), wb.mat(0x8a9aa8, 0.45, { metalness: 0.35 }));
      bucket.position.set(ox + Math.cos(yaw) * 1.8, oy + 0.2, oz + Math.sin(yaw) * 1.8);
      bucket.castShadow = true;
      wb.group.add(bucket);
      // Sales clipboard + curry mitt at Rosa’s hitch
      const clipboard = new THREE.Mesh(beveledBoxGeo(0.28, 0.04, 0.35, 0.015, 2), wb.mat(0x8a6a48, 0.85, { map: Textures.wood }));
      clipboard.position.set(ox + Math.cos(yaw + Math.PI / 2) * 1.6, oy + 0.95, oz + Math.sin(yaw + Math.PI / 2) * 1.6);
      clipboard.rotation.y = yaw;
      clipboard.castShadow = true;
      wb.group.add(clipboard);
      const paper = new THREE.Mesh(beveledBoxGeo(0.22, 0.015, 0.28, 0.01, 2), wb.mat(0xf4efe4, 0.7));
      paper.position.set(ox + Math.cos(yaw + Math.PI / 2) * 1.6, oy + 0.98, oz + Math.sin(yaw + Math.PI / 2) * 1.6);
      paper.rotation.y = yaw;
      wb.group.add(paper);
      const mitt = new THREE.Mesh(beveledBoxGeo(0.18, 0.06, 0.14, 0.02, 2), wb.mat(0xc46848, 0.65));
      mitt.position.set(ox + Math.cos(yaw) * 1.4, oy + 0.08, oz + Math.sin(yaw) * 1.4);
      mitt.rotation.y = yaw + 0.3;
      wb.group.add(mitt);
      // Sale tag + hoof knife at Rosa’s hitch
      const saleTag = new THREE.Mesh(beveledBoxGeo(0.14, 0.1, 0.02, 0.008, 2), wb.mat(0xd8c878, 0.7));
      saleTag.position.set(ox + Math.cos(yaw + Math.PI / 2) * -1.5, oy + 1.2, oz + Math.sin(yaw + Math.PI / 2) * -1.5);
      saleTag.rotation.y = yaw;
      wb.group.add(saleTag);
      const knife = new THREE.Mesh(softRailGeo(0.32, 0.015, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      knife.position.set(ox - Math.cos(yaw) * 1.1, oy + 0.1, oz - Math.sin(yaw) * 1.1);
      knife.rotation.z = 0.35;
      wb.group.add(knife);
      // Sales pencil + spare hitch ring by Rosa’s hitch
      const salePencil = new THREE.Mesh(softRailGeo(0.22, 0.012, 6), wb.mat(0xd8b858, 0.55));
      salePencil.position.set(ox + Math.cos(yaw + Math.PI / 2) * 1.75, oy + 0.98, oz + Math.sin(yaw + Math.PI / 2) * 1.75);
      salePencil.rotation.z = 0.4;
      wb.group.add(salePencil);
      const spareRing = new THREE.Mesh(new THREE.TorusGeometry(0.06, 0.015, 6, 10), wb.mat(0x8a9088, 0.35, { metalness: 0.5 }));
      spareRing.position.set(ox + Math.cos(yaw + Math.PI / 2) * -2.3, oy + 0.1, oz + Math.sin(yaw + Math.PI / 2) * -2.3);
      wb.group.add(spareRing);
      // Price card + spare lead clip by Rosa’s hitch
      const priceCard = new THREE.Mesh(beveledBoxGeo(0.16, 0.12, 0.02, 0.005, 2), wb.mat(0xf4efe4, 0.7));
      priceCard.position.set(ox + Math.cos(yaw) * 0.35, oy + 1.05, oz + Math.sin(yaw) * 0.35);
      priceCard.rotation.y = yaw;
      wb.group.add(priceCard);
      const leadClip = new THREE.Mesh(softRailGeo(0.1, 0.015, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      leadClip.position.set(ox + Math.cos(yaw + Math.PI / 2) * 2.1, oy + 0.1, oz + Math.sin(yaw + Math.PI / 2) * 2.1);
      leadClip.rotation.z = 0.4;
      wb.group.add(leadClip);
      // Mane comb + spare shoe nail tin by Rosa’s hitch
      const maneComb = new THREE.Mesh(beveledBoxGeo(0.14, 0.04, 0.06, 0.01, 2), wb.mat(0x6a4a32, 0.85));
      maneComb.position.set(ox + Math.cos(yaw) * -0.4, oy + 0.98, oz + Math.sin(yaw) * -0.4);
      maneComb.rotation.y = yaw;
      wb.group.add(maneComb);
      const nailTin = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.08, 10), wb.mat(0x8a9088, 0.45, { metalness: 0.4 }));
      nailTin.position.set(ox + Math.cos(yaw + Math.PI / 2) * -1.85, oy + 0.1, oz + Math.sin(yaw + Math.PI / 2) * -1.85);
      wb.group.add(nailTin);
    }
    // Juan’s — outdoor foaling-barn water trough
    if (s.shop === "breeder") {
      const ox = x + Math.cos(yaw) * 4.4;
      const oz = z + Math.sin(yaw) * 4.4;
      const oy = heightAt(ox, oz);
      const trough = new THREE.Mesh(beveledBoxGeo(1.8, 0.5, 0.75, 0.05, 2), wb.mat(0x8a9088, 0.45, { metalness: 0.35 }));
      trough.position.set(ox, oy + 0.28, oz);
      trough.rotation.y = yaw;
      trough.castShadow = true;
      wb.group.add(trough);
      const water = new THREE.Mesh(
        beveledBoxGeo(1.55, 0.06, 0.55, 0.02, 2),
        new THREE.MeshStandardMaterial({ color: 0x5a9ab8, roughness: 0.25, metalness: 0.15 }),
      );
      water.position.set(ox, oy + 0.48, oz);
      water.rotation.y = yaw;
      wb.group.add(water);
      const hay = new THREE.Mesh(beveledBoxGeo(0.9, 0.45, 0.55, 0.04, 2), wb.mat(0xd8c878, 0.9));
      hay.position.set(ox + Math.cos(yaw + Math.PI / 2) * 1.4, oy + 0.25, oz + Math.sin(yaw + Math.PI / 2) * 1.4);
      hay.rotation.y = yaw;
      hay.castShadow = true;
      wb.group.add(hay);
      // Foaling blanket roll + medicine kit
      const bx = ox + Math.cos(yaw + Math.PI / 2) * -1.5;
      const bz = oz + Math.sin(yaw + Math.PI / 2) * -1.5;
      const by = heightAt(bx, bz);
      const blanket = new THREE.Mesh(new THREE.CylinderGeometry(0.18, 0.18, 0.85, 12), wb.mat(0xc46848, 0.75));
      blanket.rotation.z = Math.PI / 2;
      blanket.rotation.y = yaw;
      blanket.position.set(bx, by + 0.2, bz);
      blanket.castShadow = true;
      wb.group.add(blanket);
      const kit = new THREE.Mesh(beveledBoxGeo(0.55, 0.28, 0.4, 0.03, 2), wb.mat(0xf4efe4, 0.65));
      kit.position.set(bx + Math.cos(yaw) * 0.7, by + 0.16, bz + Math.sin(yaw) * 0.7);
      kit.rotation.y = yaw;
      kit.castShadow = true;
      wb.group.add(kit);
      // Grain scoop + spare lead by Juan’s trough
      const scoop = new THREE.Mesh(beveledBoxGeo(0.28, 0.1, 0.35, 0.03, 2), wb.mat(0x8a9088, 0.45, { metalness: 0.4 }));
      scoop.position.set(ox + Math.cos(yaw) * 0.9, oy + 0.12, oz + Math.sin(yaw) * 0.9);
      scoop.rotation.y = yaw;
      scoop.castShadow = true;
      wb.group.add(scoop);
      const lead = new THREE.Mesh(new THREE.TorusGeometry(0.14, 0.03, 8, 14), wb.mat(0xc8b070, 0.75));
      lead.rotation.x = Math.PI / 2;
      lead.position.set(ox - Math.cos(yaw) * 0.85, oy + 0.08, oz - Math.sin(yaw) * 0.85);
      wb.group.add(lead);
      const cross = new THREE.Mesh(beveledBoxGeo(0.2, 0.05, 0.05, 0.01, 2), wb.mat(0xc04040, 0.55));
      cross.position.set(kit.position.x, by + 0.32, kit.position.z);
      cross.rotation.y = yaw;
      wb.group.add(cross);
      // Trough scrub brush + salt block by Juan’s foaling trough
      const scrub = new THREE.Mesh(softRailGeo(0.4, 0.025, 6), wb.mat(0x6a4a32, 0.85));
      scrub.position.set(ox + Math.cos(yaw + Math.PI / 2) * 0.9, oy + 0.55, oz + Math.sin(yaw + Math.PI / 2) * 0.9);
      scrub.rotation.z = 0.45;
      wb.group.add(scrub);
      const salt = new THREE.Mesh(beveledBoxGeo(0.28, 0.22, 0.28, 0.03, 2), wb.mat(0xe8dcc8, 0.7));
      salt.position.set(ox - Math.cos(yaw + Math.PI / 2) * 1.1, oy + 0.14, oz - Math.sin(yaw + Math.PI / 2) * 1.1);
      salt.castShadow = true;
      wb.group.add(salt);
      // Foaling thermometer + milk bottle by Juan’s kit
      const thermo = new THREE.Mesh(softRailGeo(0.22, 0.012, 6), wb.mat(0xc8a848, 0.45, { metalness: 0.35 }));
      thermo.position.set(bx + Math.cos(yaw) * 0.35, by + 0.38, bz + Math.sin(yaw) * 0.35);
      thermo.rotation.z = 0.2;
      wb.group.add(thermo);
      const milk = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.08, 0.22, 10), wb.mat(0xf4efe4, 0.55));
      milk.position.set(bx - Math.cos(yaw) * 0.55, by + 0.14, bz - Math.sin(yaw) * 0.55);
      milk.castShadow = true;
      wb.group.add(milk);
      // Foal halter + spare nipple tip by Juan’s kit
      const foalHalter = new THREE.Mesh(new THREE.TorusGeometry(0.1, 0.015, 6, 12), wb.mat(0xc8b070, 0.75));
      foalHalter.rotation.x = Math.PI / 2;
      foalHalter.position.set(bx + Math.cos(yaw + Math.PI / 2) * 0.55, by + 0.1, bz + Math.sin(yaw + Math.PI / 2) * 0.55);
      wb.group.add(foalHalter);
      const nipple = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.04, 0.06, 8), wb.mat(0xf4efe4, 0.55));
      nipple.position.set(bx - Math.cos(yaw) * 0.25, by + 0.38, bz - Math.sin(yaw) * 0.25);
      wb.group.add(nipple);
      // Colostrum log + spare stall latch by Juan’s kit
      const coloLog = new THREE.Mesh(beveledBoxGeo(0.18, 0.04, 0.14, 0.01, 2), wb.mat(0xf4efe4, 0.7));
      coloLog.position.set(bx + Math.cos(yaw) * 0.45, by + 0.38, bz + Math.sin(yaw) * 0.45);
      coloLog.rotation.y = yaw;
      wb.group.add(coloLog);
      const stallLatch = new THREE.Mesh(softRailGeo(0.14, 0.015, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      stallLatch.position.set(bx + Math.cos(yaw + Math.PI / 2) * -0.65, by + 0.1, bz + Math.sin(yaw + Math.PI / 2) * -0.65);
      stallLatch.rotation.z = 0.4;
      wb.group.add(stallLatch);
      // Umbilical clamp + spare iodine swab by Juan’s kit
      const clamp = new THREE.Mesh(softRailGeo(0.12, 0.015, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      clamp.position.set(bx + Math.cos(yaw + Math.PI / 2) * 0.55, by + 0.38, bz + Math.sin(yaw + Math.PI / 2) * 0.55);
      clamp.rotation.z = 0.35;
      wb.group.add(clamp);
      const iodineSwab = new THREE.Mesh(new THREE.SphereGeometry(0.035, 8, 6), wb.mat(0xa85a38, 0.55));
      iodineSwab.position.set(bx - Math.cos(yaw + Math.PI / 2) * 0.45, by + 0.1, bz - Math.sin(yaw + Math.PI / 2) * 0.45);
      wb.group.add(iodineSwab);
      // Foal weight tape + spare stall chalk by Juan’s kit
      const weightTape = new THREE.Mesh(beveledBoxGeo(0.16, 0.03, 0.06, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
      weightTape.position.set(bx + Math.cos(yaw) * 0.55, by + 0.38, bz + Math.sin(yaw) * 0.55);
      weightTape.rotation.y = yaw + 0.2;
      wb.group.add(weightTape);
      const stallChalk = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.55));
      stallChalk.position.set(bx - Math.cos(yaw) * 0.5, by + 0.1, bz - Math.sin(yaw) * 0.5);
      stallChalk.rotation.z = 0.35;
      wb.group.add(stallChalk);
      // Foal blanket pin + spare kit latch by Juan’s kit
      const blanketPin = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      blanketPin.position.set(bx + Math.cos(yaw + Math.PI / 2) * 0.65, by + 0.1, bz + Math.sin(yaw + Math.PI / 2) * 0.65);
      blanketPin.rotation.z = 0.4;
      wb.group.add(blanketPin);
      const kitLatch = new THREE.Mesh(beveledBoxGeo(0.1, 0.04, 0.06, 0.01, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      kitLatch.position.set(bx - Math.cos(yaw + Math.PI / 2) * 0.55, by + 0.38, bz - Math.sin(yaw + Math.PI / 2) * 0.55);
      kitLatch.rotation.y = yaw;
      wb.group.add(kitLatch);
      // Foal thermometer case + spare stall bolt by Juan’s kit
      const thermoCase = new THREE.Mesh(beveledBoxGeo(0.12, 0.04, 0.06, 0.01, 2), wb.mat(0xf4efe4, 0.65));
      thermoCase.position.set(bx + Math.cos(yaw) * 0.35, by + 0.38, bz + Math.sin(yaw) * 0.35);
      thermoCase.rotation.y = yaw + 0.15;
      wb.group.add(thermoCase);
      const stallBolt = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      stallBolt.position.set(bx - Math.cos(yaw) * 0.55, by + 0.1, bz - Math.sin(yaw) * 0.55);
      stallBolt.rotation.z = 0.4;
      wb.group.add(stallBolt);
      // Foal formula scoop + spare kit hinge by Juan’s kit
      const formulaScoop = new THREE.Mesh(beveledBoxGeo(0.12, 0.04, 0.08, 0.01, 2), wb.mat(0x6a4a32, 0.85));
      formulaScoop.position.set(bx + Math.cos(yaw + Math.PI / 2) * 0.45, by + 0.38, bz + Math.sin(yaw + Math.PI / 2) * 0.45);
      formulaScoop.rotation.y = yaw;
      wb.group.add(formulaScoop);
      const kitHinge = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      kitHinge.position.set(bx - Math.cos(yaw + Math.PI / 2) * 0.65, by + 0.1, bz - Math.sin(yaw + Math.PI / 2) * 0.65);
      kitHinge.rotation.z = 0.35;
      wb.group.add(kitHinge);
      // Thermometer sleeve + spare kit latch by Juan’s kit
      const thermoSleeve = new THREE.Mesh(softRailGeo(0.14, 0.015, 4), wb.mat(0x6aa8b0, 0.55));
      thermoSleeve.position.set(bx + Math.cos(yaw) * 0.55, by + 0.38, bz + Math.sin(yaw) * 0.55);
      thermoSleeve.rotation.z = 0.4;
      wb.group.add(thermoSleeve);
      const kitLatchJ = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      kitLatchJ.position.set(bx - Math.cos(yaw) * 0.45, by + 0.12, bz - Math.sin(yaw) * 0.45);
      kitLatchJ.rotation.z = 0.35;
      wb.group.add(kitLatchJ);
      // Salve jar lid + spare kit washer by Juan’s kit
      const salveLid = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.05, 0.03, 10), wb.mat(0xa85a38, 0.65));
      salveLid.position.set(bx + Math.cos(yaw + Math.PI / 2) * -0.55, by + 0.38, bz + Math.sin(yaw + Math.PI / 2) * -0.55);
      wb.group.add(salveLid);
      const kitWasherJ = new THREE.Mesh(new THREE.TorusGeometry(0.035, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      kitWasherJ.position.set(bx - Math.cos(yaw + Math.PI / 2) * 0.35, by + 0.12, bz - Math.sin(yaw + Math.PI / 2) * 0.35);
      wb.group.add(kitWasherJ);
      // Cotton roll stub + spare kit rivet by Juan’s kit
      const cottonStubJ = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.04, 0.06, 10), wb.mat(0xf4efe4, 0.7));
      cottonStubJ.rotation.z = Math.PI / 2;
      cottonStubJ.position.set(bx + Math.cos(yaw) * -0.55, by + 0.38, bz + Math.sin(yaw) * -0.55);
      wb.group.add(cottonStubJ);
      const kitRivetJ = new THREE.Mesh(new THREE.CylinderGeometry(0.025, 0.025, 0.03, 8), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      kitRivetJ.position.set(bx - Math.cos(yaw) * 0.55, by + 0.12, bz - Math.sin(yaw) * 0.55);
      wb.group.add(kitRivetJ);
      // Hoof pick tip + spare kit spike by Juan’s kit
      const hoofPickJ = new THREE.Mesh(softRailGeo(0.14, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      hoofPickJ.position.set(bx + Math.cos(yaw + Math.PI / 2) * 0.65, by + 0.38, bz + Math.sin(yaw + Math.PI / 2) * 0.65);
      hoofPickJ.rotation.z = 0.45;
      wb.group.add(hoofPickJ);
      const kitSpikeJ = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      kitSpikeJ.position.set(bx - Math.cos(yaw + Math.PI / 2) * 0.45, by + 0.12, bz - Math.sin(yaw + Math.PI / 2) * 0.45);
      kitSpikeJ.rotation.z = 0.35;
      wb.group.add(kitSpikeJ);
      // Bandage scrap + spare kit collar by Juan’s kit
      const bandageScrapJ = new THREE.Mesh(softRailGeo(0.12, 0.01, 4), wb.mat(0xf4efe4, 0.7));
      bandageScrapJ.position.set(bx + Math.cos(yaw) * 0.45, by + 0.38, bz + Math.sin(yaw) * 0.45);
      bandageScrapJ.rotation.z = 0.4;
      wb.group.add(bandageScrapJ);
      const kitCollarJ = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      kitCollarJ.position.set(bx - Math.cos(yaw) * 0.35, by + 0.12, bz - Math.sin(yaw) * 0.35);
      wb.group.add(kitCollarJ);
      // Salve tin lid + spare brush peg by Juan’s kit
      const salveLidJ = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.05, 0.03, 8), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      salveLidJ.position.set(bx + Math.cos(yaw) * 0.25, by + 0.4, bz + Math.sin(yaw) * 0.25);
      wb.group.add(salveLidJ);
      const brushPegJ = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x6a4a32, 0.85));
      brushPegJ.position.set(bx - Math.cos(yaw) * 0.45, by + 0.12, bz - Math.sin(yaw) * 0.45);
      brushPegJ.rotation.z = 0.35;
      wb.group.add(brushPegJ);
      // Hoof-oil cork + curry comb tooth by Juan’s kit
      const oilCorkJ = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.035, 0.05, 8), wb.mat(0x8a6a40, 0.85));
      oilCorkJ.position.set(bx + Math.cos(yaw) * 0.55, by + 0.4, bz + Math.sin(yaw) * 0.55);
      wb.group.add(oilCorkJ);
      const curryToothJ = new THREE.Mesh(softRailGeo(0.08, 0.01, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      curryToothJ.position.set(bx - Math.cos(yaw) * 0.25, by + 0.12, bz - Math.sin(yaw) * 0.25);
      curryToothJ.rotation.z = 0.6;
      wb.group.add(curryToothJ);
      // Thermometer bead + cotton puff by Juan’s kit
      const thermoBeadJ = new THREE.Mesh(new THREE.SphereGeometry(0.03, 8, 6), wb.mat(0xe05040, 0.45));
      thermoBeadJ.position.set(bx + Math.cos(yaw) * 0.15, by + 0.4, bz + Math.sin(yaw) * 0.15);
      wb.group.add(thermoBeadJ);
      const cottonPuffJ = new THREE.Mesh(new THREE.SphereGeometry(0.04, 8, 6), wb.mat(0xf4efe4, 0.7));
      cottonPuffJ.position.set(bx - Math.cos(yaw) * 0.55, by + 0.12, bz - Math.sin(yaw) * 0.55);
      wb.group.add(cottonPuffJ);
      // Syringe tip + liniment pad by Juan’s kit
      const syringeTipJ = new THREE.Mesh(softRailGeo(0.1, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
      syringeTipJ.position.set(bx + Math.cos(yaw) * 0.35, by + 0.4, bz + Math.sin(yaw) * 0.35);
      syringeTipJ.rotation.z = 0.5;
      wb.group.add(syringeTipJ);
      const linimentPadJ = new THREE.Mesh(beveledBoxGeo(0.1, 0.025, 0.08, 0.01, 2), wb.mat(0xe8d0b0, 0.7));
      linimentPadJ.position.set(bx - Math.cos(yaw) * 0.15, by + 0.12, bz - Math.sin(yaw) * 0.15);
      linimentPadJ.rotation.y = 0.3;
      wb.group.add(linimentPadJ);
      // Hoof-knife tip + poultice wrap by Juan’s kit
      const hoofKnifeJ = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x4a5058, 0.45, { metalness: 0.55 }));
      hoofKnifeJ.position.set(bx + Math.cos(yaw) * 0.45, by + 0.12, bz + Math.sin(yaw) * 0.45);
      hoofKnifeJ.rotation.z = 0.4;
      wb.group.add(hoofKnifeJ);
      const poulticeJ = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.08, 0.01, 2), wb.mat(0xf4efe4, 0.7));
      poulticeJ.position.set(bx - Math.cos(yaw) * 0.35, by + 0.4, bz - Math.sin(yaw) * 0.35);
      poulticeJ.rotation.y = 0.35;
      wb.group.add(poulticeJ);
      // Stethoscope earpiece + hoof rasp scrap by Juan’s kit
      const stethEarJ = new THREE.Mesh(new THREE.SphereGeometry(0.03, 8, 6), wb.mat(0x3a3a40, 0.55));
      stethEarJ.position.set(bx + Math.cos(yaw) * 0.25, by + 0.4, bz + Math.sin(yaw) * 0.25);
      wb.group.add(stethEarJ);
      const raspScrapJ = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      raspScrapJ.position.set(bx - Math.cos(yaw) * 0.45, by + 0.12, bz - Math.sin(yaw) * 0.45);
      raspScrapJ.rotation.z = 0.55;
      wb.group.add(raspScrapJ);
      // Bandage roll + pulse clip by Juan’s kit
      const bandageRollJ = new THREE.Mesh(new THREE.CylinderGeometry(0.035, 0.035, 0.06, 10), wb.mat(0xf4efe4, 0.7));
      bandageRollJ.rotation.z = Math.PI / 2;
      bandageRollJ.position.set(bx + Math.cos(yaw) * 0.55, by + 0.12, bz + Math.sin(yaw) * 0.55);
      wb.group.add(bandageRollJ);
      const pulseClipJ = new THREE.Mesh(softRailGeo(0.08, 0.01, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
      pulseClipJ.position.set(bx - Math.cos(yaw) * 0.25, by + 0.4, bz - Math.sin(yaw) * 0.25);
      pulseClipJ.rotation.z = 0.45;
      wb.group.add(pulseClipJ);
      // Salve tin + vet glove by Juan’s kit
      const salveTinJ = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.04, 0.03, 10), wb.mat(0x4a7a88, 0.5, { metalness: 0.4 }));
      salveTinJ.position.set(bx + Math.cos(yaw) * 0.35, by + 0.12, bz + Math.sin(yaw) * 0.35);
      wb.group.add(salveTinJ);
      const vetGloveJ = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.07, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
      vetGloveJ.position.set(bx - Math.cos(yaw) * 0.55, by + 0.4, bz - Math.sin(yaw) * 0.55);
      vetGloveJ.rotation.y = 0.35;
      wb.group.add(vetGloveJ);
      // Fever strip + hoof-oil drop by Juan’s kit
      const feverStripJ = new THREE.Mesh(softRailGeo(0.1, 0.01, 4), wb.mat(0xf4efe4, 0.7));
      feverStripJ.position.set(bx + Math.cos(yaw) * 0.15, by + 0.4, bz + Math.sin(yaw) * 0.15);
      feverStripJ.rotation.z = 0.4;
      wb.group.add(feverStripJ);
      const hoofOilDropJ = new THREE.Mesh(new THREE.SphereGeometry(0.03, 8, 6), wb.mat(0x3a3a40, 0.55));
      hoofOilDropJ.position.set(bx - Math.cos(yaw) * 0.35, by + 0.12, bz - Math.sin(yaw) * 0.35);
      wb.group.add(hoofOilDropJ);
      // Vet tape + dose vial by Juan’s kit
      const vetTapeJ = new THREE.Mesh(new THREE.CylinderGeometry(0.035, 0.035, 0.05, 10), wb.mat(0xf4efe4, 0.7));
      vetTapeJ.rotation.z = Math.PI / 2;
      vetTapeJ.position.set(bx + Math.cos(yaw) * 0.45, by + 0.4, bz + Math.sin(yaw) * 0.45);
      wb.group.add(vetTapeJ);
      const doseVialJ = new THREE.Mesh(new THREE.CylinderGeometry(0.025, 0.03, 0.06, 8), wb.mat(0x4a7a88, 0.45, { metalness: 0.3 }));
      doseVialJ.position.set(bx - Math.cos(yaw) * 0.15, by + 0.12, bz - Math.sin(yaw) * 0.15);
      wb.group.add(doseVialJ);
      // Hoof blade + liniment jar by Juan’s kit
      const hoofBladeJ = new THREE.Mesh(softRailGeo(0.1, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      hoofBladeJ.position.set(bx + Math.cos(yaw) * 0.25, by + 0.12, bz + Math.sin(yaw) * 0.25);
      hoofBladeJ.rotation.z = 0.5;
      wb.group.add(hoofBladeJ);
      const linimentJ = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.032, 0.07, 8), wb.mat(0xc85040, 0.55));
      linimentJ.position.set(bx - Math.cos(yaw) * 0.35, by + 0.14, bz - Math.sin(yaw) * 0.35);
      wb.group.add(linimentJ);
      // Ointment tin + swab stick by Juan’s kit
      const ointmentTinJ = new THREE.Mesh(new THREE.CylinderGeometry(0.035, 0.035, 0.04, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      ointmentTinJ.position.set(bx + Math.cos(yaw) * 0.55, by + 0.12, bz + Math.sin(yaw) * 0.55);
      wb.group.add(ointmentTinJ);
      const swabStickJ = new THREE.Mesh(softRailGeo(0.08, 0.008, 4), wb.mat(0xf4efe4, 0.7));
      swabStickJ.position.set(bx - Math.cos(yaw) * 0.45, by + 0.12, bz - Math.sin(yaw) * 0.45);
      swabStickJ.rotation.z = 0.55;
      wb.group.add(swabStickJ);
    }
  }
  // one interior light, parked in whichever store the player is in
  const shopLight = new THREE.PointLight(0xfff2dc, 0, 16, 1.2);
  wb.group.add(shopLight);
  wb.updaters.push(() => {
    const r = shopRooms.find((rm) => inRoom(rm, focus.x, focus.z));
    shopLight.intensity = r ? 9 : 0;
    if (r) shopLight.position.set(r.x, heightAt(r.x, r.z) + 4.2, r.z);
  });
  // residential street north-west of the plaza: cottages only (no apartments)
  const NB = L.townHomes;
  // Ranch-neutral cottage washes — denser street toward world-map-render (no pink/lilac)
  for (let k = 0; k < 8; k++) cottage(wb, NB.x - 32 + k * 9.5, NB.z - 9, 0, [0xe8e0d0, 0xd8e4c8, 0xd0dce8, 0xf0e8d0, 0xd8d0c4, 0xe0d8c8, 0xd4e0d0, 0xe8e4d4][k]!);
  for (let k = 0; k < 7; k++) cottage(wb, NB.x - 28 + k * 10, NB.z + 10, Math.PI, [0xe4dcc8, 0xd0dce8, 0xe8e0c8, 0xd4cfc4, 0xd8e0d0, 0xe0d8c0, 0xd8dce8][k]!);
  road([[T.x + Math.cos(4.36) * 28, T.z + Math.sin(4.36) * 28], [NB.x + 32, NB.z]], 4);
  road([[NB.x - 32, NB.z], [NB.x + 32, NB.z]], 4);

  // ---------- neighbor farms (4 spokes + your ranch at origin = 5 farms; no floating labels) ----------
  const farmDefs: { key: keyof typeof L.farms; npc: string | null; color: number; barn: number }[] = [
    { key: "heather", npc: "heather", color: 0xc8b098, barn: 0xa85048 },
    { key: "arianna", npc: "arianna", color: 0xb8d0c8, barn: 0x8a4840 },
    { key: "liz", npc: "liz", color: 0xd8c8a8, barn: 0xb06040 },
    { key: "willow", npc: null, color: 0xb8c0b0, barn: 0x9a5848 },
  ];
  for (const { key, npc, color, barn } of farmDefs) {
    const f = L.farms[key];
    cottage(wb, f.x - 5, f.z - 4, 0, color);
    const bx = f.x + 7;
    const bz = f.z - 1;
    const by = heightAt(bx, bz);
    // Beveled red barn + white gable roof — matches overview farmsteads
    const barnMat = wb.mat(barn, 0.82, { map: Textures.wood });
    const barnBody = new THREE.Mesh(beveledBoxGeo(7.4, 4.6, 5.8, 0.14, 3), barnMat);
    barnBody.position.set(bx, by + 2.3, bz);
    barnBody.castShadow = true;
    barnBody.receiveShadow = true;
    wb.group.add(barnBody);
    wb.collider(bx, by + 2.3, bz, 3.5, 2.3, 2.7);
    const whiteRoof = new THREE.MeshStandardMaterial({
      color: 0xf4f0e8,
      roughness: 0.88,
      map: cloneTex(Textures.shingles, 2.2, 1.4),
      side: THREE.DoubleSide,
    });
    for (const s of [-1, 1] as const) {
      const roof = new THREE.Mesh(beveledBoxGeo(8.2, 0.14, 3.6, 0.03, 2), whiteRoof);
      roof.position.set(bx, by + 5.15, bz + s * 1.55);
      roof.rotation.x = s * 0.55;
      roof.castShadow = true;
      wb.group.add(roof);
    }
    // Loft door cut suggestion
    const loft = new THREE.Mesh(new THREE.PlaneGeometry(1.6, 1.4), wb.mat(0x3a2818, 0.95));
    loft.position.set(bx, by + 3.6, bz + 2.95);
    wb.group.add(loft);
    // Hay twine + spare loft latch by each farmstead barn
    const hayTwine = new THREE.Mesh(new THREE.TorusGeometry(0.1, 0.015, 6, 12), wb.mat(0xc8b070, 0.75));
    hayTwine.rotation.x = Math.PI / 2;
    hayTwine.position.set(bx + 3.2, by + 0.12, bz + 2.4);
    wb.group.add(hayTwine);
    const loftLatch = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    loftLatch.position.set(bx + 0.85, by + 3.2, bz + 2.85);
    loftLatch.rotation.z = 0.35;
    wb.group.add(loftLatch);
    // Bale hook + spare loft hinge pin by each farmstead barn
    const baleHook = new THREE.Mesh(new THREE.TorusGeometry(0.08, 0.015, 6, 10, Math.PI * 1.4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    baleHook.position.set(bx + 2.85, by + 0.55, bz + 2.55);
    baleHook.rotation.z = 0.4;
    wb.group.add(baleHook);
    const loftHinge = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    loftHinge.position.set(bx - 0.65, by + 3.15, bz + 2.85);
    loftHinge.rotation.z = 0.35;
    wb.group.add(loftHinge);
    // Soft dirt apron under barn + paddock — denser toward world-map-render
    wb.groundDisc(f.x, f.z, 3452240, dirtSoft, 0.046, 13808892);
    // Sand footing disc inside the paddock ring
    {
      const y = heightAt(f.x, f.z) + 0.05;
      const sand = new THREE.Mesh(
        new THREE.CircleGeometry(20.5, 88),
        new THREE.MeshStandardMaterial({ color: 0xd8c08a, roughness: 0.96, map: cloneTex(Textures.sand, 5, 5) }),
      );
      sand.rotation.x = -Math.PI / 2;
      sand.position.set(f.x, y, f.z);
      sand.receiveShadow = true;
      wb.group.add(sand);
    }
    // White-rail paddock ring + crop mounds + hay — denser toward world-map-render farms
    for (let a = 0; a < 32; a++) {
      const t0 = (a / 32) * Math.PI * 2;
      const t1 = ((a + 1) / 32) * Math.PI * 2;
      const r = 20.5;
      wb.fence(f.x + Math.cos(t0) * r, f.z + Math.sin(t0) * r, f.x + Math.cos(t1) * r, f.z + Math.sin(t1) * r, { color: 0xf2ebe0 });
    }
    // Crop furrows sit on a soft earth strip south of the ring — denser patchwork
    wb.groundRect(f.x - 1, f.z + 8.2, 22, 22, dirtSoft, 0.042);
    for (let r = 0; r < 56; r++) {
      const rz = f.z + 2.6 + r * 0.55;
      const row = new THREE.Mesh(new THREE.CapsuleGeometry(0.26, 22.0, 4, 8), wb.mat(r % 3 === 0 ? 0xc8b050 : 0x5a9850, 0.92));
      row.rotation.z = Math.PI / 2;
      row.position.set(f.x - 1, heightAt(f.x, rz) + 0.28, rz);
      wb.group.add(row);
    }
    for (let h = 0; h < 34; h++) {
      const hx = f.x + 0.4 + h * 0.75;
      const hz = f.z + 8;
      const hay = new THREE.Mesh(new THREE.CylinderGeometry(0.55, 0.6, 0.7, 12), wb.mat(0xd8b858, 0.95));
      hay.position.set(hx, heightAt(hx, hz) + 0.35, hz);
      hay.rotation.z = Math.PI / 2;
      hay.castShadow = true;
      wb.group.add(hay);
      // Soft end discs so bales don't read as flat Minecraft cylinders
      for (const s of [-1, 1] as const) {
        const end = new THREE.Mesh(new THREE.CircleGeometry(0.58, 12), wb.mat(0xc8a848, 0.9));
        end.position.set(hx + s * 0.36, heightAt(hx, hz) + 0.35, hz);
        end.rotation.y = Math.PI / 2;
        wb.group.add(end);
      }
    }
    const shed = new THREE.Mesh(beveledBoxGeo(3.2, 2.2, 2.6, 0.08, 2), wb.mat(0xb89870, 0.88, { map: Textures.wood }));
    shed.position.set(f.x - 8, heightAt(f.x - 8, f.z + 2) + 1.1, f.z + 2);
    shed.castShadow = true;
    wb.group.add(shed);
    // Shed terracotta lean-to roof
    {
      const sy = heightAt(f.x - 8, f.z + 2) + 2.35;
      for (const s of [-1, 1] as const) {
        const roof = new THREE.Mesh(beveledBoxGeo(3.6, 0.1, 1.5, 0.03, 2), wb.mat(0xa85a38, 0.82, { map: Textures.shingles }));
        roof.position.set(f.x - 8, sy, f.z + 2 + s * 0.7);
        roof.rotation.x = s * 0.45;
        roof.castShadow = true;
        wb.group.add(roof);
      }
    }
    // Paddock water trough + feed tub on the sand footing
    {
      const tx = f.x + 4.5;
      const tz = f.z - 3.5;
      const ty = heightAt(tx, tz);
      const trough = new THREE.Mesh(beveledBoxGeo(2.4, 0.55, 0.85, 0.05, 2), wb.mat(0x8a9aa8, 0.45, { metalness: 0.35 }));
      trough.position.set(tx, ty + 0.28, tz);
      trough.castShadow = true;
      wb.group.add(trough);
      const water = new THREE.Mesh(
        beveledBoxGeo(2.1, 0.06, 0.65, 0.02, 2),
        new THREE.MeshStandardMaterial({ color: 0x6ab0c8, roughness: 0.25, transparent: true, opacity: 0.75 }),
      );
      water.position.set(tx, ty + 0.48, tz);
      wb.group.add(water);
      const tub = new THREE.Mesh(new THREE.CylinderGeometry(0.45, 0.5, 0.55, 12), wb.mat(0x6a5040, 0.75));
      tub.position.set(tx - 2.2, ty + 0.28, tz + 0.2);
      tub.castShadow = true;
      wb.group.add(tub);
      const feed = new THREE.Mesh(new THREE.CylinderGeometry(0.38, 0.38, 0.12, 10), wb.mat(0xd8b858, 0.95));
      feed.position.set(tx - 2.2, ty + 0.52, tz + 0.2);
      wb.group.add(feed);
      // Salt lick + manure fork leaned on rail
      const salt = new THREE.Mesh(beveledBoxGeo(0.35, 0.45, 0.35, 0.03, 2), wb.mat(0xe8e0d0, 0.75));
      salt.position.set(tx + 1.6, ty + 0.25, tz + 0.9);
      salt.castShadow = true;
      wb.group.add(salt);
      const fork = new THREE.Mesh(softRailGeo(1.5, 0.025, 6), wb.mat(0x6a4a32, 0.85));
      fork.position.set(tx + 2.4, ty + 0.85, tz - 0.3);
      fork.rotation.z = 0.35;
      wb.group.add(fork);
      for (let t = 0; t < 3; t++) {
        const tine = new THREE.Mesh(softRailGeo(0.35, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.6 }));
        tine.position.set(tx + 2.85, ty + 0.35 + t * 0.08, tz - 0.3 + (t - 1) * 0.06);
        tine.rotation.z = 0.85;
        wb.group.add(tine);
      }
    }
    // Tall grain silo — reads from overview altitude as a farm marker
    {
      const sx = f.x + 10.5;
      const sz = f.z + 3.5;
      const sy = heightAt(sx, sz);
      const silo = new THREE.Mesh(new THREE.CylinderGeometry(1.15, 1.35, 5.4, 16), wb.mat(0xc8c0b0, 0.55, { metalness: 0.25 }));
      silo.position.set(sx, sy + 2.7, sz);
      silo.castShadow = true;
      wb.group.add(silo);
      const dome = new THREE.Mesh(new THREE.SphereGeometry(1.2, 14, 10, 0, Math.PI * 2, 0, Math.PI / 2), wb.mat(0xa85a38, 0.7));
      dome.position.set(sx, sy + 5.4, sz);
      wb.group.add(dome);
      wb.collider(sx, sy + 2.7, sz, 1.2, 2.7, 1.2);
      // Grain chute scoop + spare hatch pin by the farm silo
      const chuteScoop = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.1, 0.1, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.4 }));
      chuteScoop.position.set(sx + 1.45, sy + 0.12, sz + 0.35);
      chuteScoop.rotation.z = 0.35;
      wb.group.add(chuteScoop);
      const hatchPin = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
      hatchPin.position.set(sx - 1.35, sy + 0.55, sz + 0.55);
      hatchPin.rotation.z = 0.4;
      wb.group.add(hatchPin);
      // Auger grease tin + spare ladder rung by the farm silo
      const greaseTin = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.08, 10), wb.mat(0x3a3a40, 0.55));
      greaseTin.position.set(sx + 1.15, sy + 0.1, sz - 0.55);
      wb.group.add(greaseTin);
      const ladderRung = new THREE.Mesh(softRailGeo(0.35, 0.02, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
      ladderRung.position.set(sx - 1.55, sy + 0.35, sz - 0.25);
      ladderRung.rotation.z = 0.15;
      wb.group.add(ladderRung);
    }
    // Per-farm landmark so the four spokes stay distinct (no labels)
    {
      const lx = f.x - 10;
      const lz = f.z - 6;
      const ly = heightAt(lx, lz);
      if (key === "heather") {
        // Windmill
        const mast = new THREE.Mesh(taperedPostGeo(7.2, 0.1, 0.16, 8), wb.mat(0xf0ebe2, 0.55));
        mast.position.set(lx, ly + 3.6, lz);
        wb.group.add(mast);
        for (let k = 0; k < 4; k++) {
          const blade = new THREE.Mesh(beveledBoxGeo(2.8, 0.12, 0.45, 0.03, 2), wb.mat(0xf4efe4, 0.6));
          blade.position.set(lx, ly + 6.6, lz);
          blade.rotation.z = (k / 4) * Math.PI * 2;
          wb.group.add(blade);
        }
        // Grain sacks at windmill base
        for (let k = 0; k < 2; k++) {
          const sack = new THREE.Mesh(beveledBoxGeo(0.55, 0.5, 0.4, 0.04, 2), wb.mat(0xc8b070, 0.85));
          sack.position.set(lx + 1.2 + k * 0.55, ly + 0.28, lz + 0.6);
          sack.rotation.y = k * 0.3;
          sack.castShadow = true;
          wb.group.add(sack);
        }
        // Millstone disc beside the mast
        const mill = new THREE.Mesh(new THREE.CylinderGeometry(0.55, 0.55, 0.18, 16), wb.mat(0xa8a098, 0.85, { map: Textures.stone }));
        mill.position.set(lx - 1.3, ly + 0.12, lz + 0.8);
        mill.castShadow = true;
        wb.group.add(mill);
        // Flour scoop + broom by Heather’s millstone
        const scoop = new THREE.Mesh(beveledBoxGeo(0.28, 0.1, 0.35, 0.03, 2), wb.mat(0x8a9088, 0.45, { metalness: 0.4 }));
        scoop.position.set(lx - 0.7, ly + 0.1, lz + 1.2);
        scoop.rotation.y = 0.4;
        wb.group.add(scoop);
        const broom = new THREE.Mesh(softRailGeo(1.2, 0.025, 6), wb.mat(0x6a4a32, 0.85));
        broom.position.set(lx - 1.8, ly + 0.65, lz + 0.4);
        broom.rotation.z = 0.35;
        wb.group.add(broom);
        // Flour sack tie + grain sample tin by Heather’s mill
        const tie = new THREE.Mesh(softRailGeo(0.25, 0.015, 4), wb.mat(0xc8b070, 0.7));
        tie.position.set(lx - 1.55, ly + 0.35, lz + 0.55);
        tie.rotation.z = 0.5;
        wb.group.add(tie);
        const sample = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.09, 0.1, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
        sample.position.set(lx - 0.95, ly + 0.28, lz + 1.35);
        wb.group.add(sample);
        // Mill dust cloth + spare grind pin by Heather’s millstone
        const cloth = new THREE.Mesh(beveledBoxGeo(0.2, 0.04, 0.14, 0.015, 2), wb.mat(0xe8dcc0, 0.7));
        cloth.position.set(lx - 1.1, ly + 0.28, lz + 0.55);
        cloth.rotation.y = 0.35;
        wb.group.add(cloth);
        const grindPin = new THREE.Mesh(softRailGeo(0.22, 0.015, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
        grindPin.position.set(lx - 1.65, ly + 0.28, lz + 1.0);
        grindPin.rotation.z = 0.4;
        wb.group.add(grindPin);
        // Bag clip + flour sieve by Heather’s millstone
        const bagClip = new THREE.Mesh(beveledBoxGeo(0.12, 0.04, 0.08, 0.01, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
        bagClip.position.set(lx - 1.35, ly + 0.28, lz + 1.35);
        bagClip.rotation.y = 0.3;
        wb.group.add(bagClip);
        const sieve = new THREE.Mesh(new THREE.CylinderGeometry(0.14, 0.14, 0.05, 12), wb.mat(0xc8b070, 0.75));
        sieve.position.set(lx - 0.55, ly + 0.28, lz + 0.85);
        wb.group.add(sieve);
        // Bran scoop + spare mill stone wedge by Heather’s millstone
        const branScoop = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.09, 0.08, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.4 }));
        branScoop.position.set(lx - 0.75, ly + 0.28, lz + 0.45);
        branScoop.rotation.z = 0.35;
        wb.group.add(branScoop);
        const stoneWedge = new THREE.Mesh(beveledBoxGeo(0.14, 0.06, 0.1, 0.015, 2), wb.mat(0xa09888, 0.85, { map: Textures.stone }));
        stoneWedge.position.set(lx - 1.85, ly + 0.12, lz + 1.15);
        stoneWedge.rotation.y = 0.4;
        wb.group.add(stoneWedge);
        // Blade grease pot + spare hub peg by Heather’s windmill
        const bladeGrease = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.08, 10), wb.mat(0x3a3a40, 0.55));
        bladeGrease.position.set(lx + 0.85, ly + 0.1, lz + 1.15);
        wb.group.add(bladeGrease);
        const hubPeg = new THREE.Mesh(softRailGeo(0.16, 0.015, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
        hubPeg.position.set(lx - 0.35, ly + 6.35, lz + 0.35);
        hubPeg.rotation.z = 0.4;
        wb.group.add(hubPeg);
        // Sail cloth scrap + spare vane bolt by Heather’s windmill
        const sailScrap = new THREE.Mesh(beveledBoxGeo(0.18, 0.03, 0.14, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
        sailScrap.position.set(lx + 1.25, ly + 0.1, lz + 0.55);
        sailScrap.rotation.y = 0.35;
        wb.group.add(sailScrap);
        const vaneBolt = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.03, 0.06, 8), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
        vaneBolt.position.set(lx - 1.15, ly + 0.1, lz + 0.85);
        wb.group.add(vaneBolt);
      } else if (key === "arianna") {
        // Water tower
        for (const [dx, dz] of [[-1.1, -1.1], [1.1, -1.1], [-1.1, 1.1], [1.1, 1.1]] as const) {
          const leg = new THREE.Mesh(taperedPostGeo(5.2, 0.06, 0.1, 8), wb.mat(0x6a4a32, 0.85, { map: Textures.wood }));
          leg.position.set(lx + dx, ly + 2.6, lz + dz);
          wb.group.add(leg);
        }
        const tank = new THREE.Mesh(new THREE.CylinderGeometry(1.4, 1.4, 1.8, 16), wb.mat(0x8a9aa8, 0.4, { metalness: 0.45 }));
        tank.position.set(lx, ly + 5.6, lz);
        tank.castShadow = true;
        wb.group.add(tank);
        // Ladder + fill bucket
        for (let r = 0; r < 8; r++) {
          const rung = new THREE.Mesh(softRailGeo(0.7, 0.025, 6), wb.mat(0x6a4a32, 0.85));
          rung.position.set(lx + 1.35, ly + 0.4 + r * 0.55, lz);
          wb.group.add(rung);
        }
        const fill = new THREE.Mesh(new THREE.CylinderGeometry(0.22, 0.26, 0.35, 10), wb.mat(0x8a6a40, 0.85, { map: Textures.wood }));
        fill.position.set(lx + 2.0, ly + 0.2, lz + 0.4);
        fill.castShadow = true;
        wb.group.add(fill);
        // Hose coil at tower base
        const hose = new THREE.Mesh(new THREE.TorusGeometry(0.28, 0.05, 8, 16), wb.mat(0x3a6a48, 0.7));
        hose.rotation.x = Math.PI / 2;
        hose.position.set(lx - 1.8, ly + 0.08, lz + 1.2);
        wb.group.add(hose);
        // Tool crate + wrench by Arianna’s tower ladder
        const crate = new THREE.Mesh(beveledBoxGeo(0.5, 0.3, 0.4, 0.03, 2), wb.mat(0x8a6a48, 0.85, { map: Textures.wood }));
        crate.position.set(lx + 2.4, ly + 0.18, lz - 0.5);
        crate.castShadow = true;
        wb.group.add(crate);
        const wrench = new THREE.Mesh(softRailGeo(0.4, 0.02, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
        wrench.position.set(lx + 2.4, ly + 0.38, lz - 0.5);
        wrench.rotation.z = 0.4;
        wb.group.add(wrench);
        // Valve wheel + oil can by Arianna’s tower
        const valve = new THREE.Mesh(new THREE.TorusGeometry(0.12, 0.025, 8, 12), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
        valve.position.set(lx + 0.55, ly + 4.6, lz + 1.35);
        wb.group.add(valve);
        const oil = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.08, 0.16, 10), wb.mat(0x6a5040, 0.55));
        oil.position.set(lx + 2.15, ly + 0.12, lz - 0.95);
        oil.castShadow = true;
        wb.group.add(oil);
        // Gasket kit + pressure gauge by Arianna’s tower
        const gasket = new THREE.Mesh(new THREE.TorusGeometry(0.08, 0.02, 6, 12), wb.mat(0x2a2a2a, 0.55));
        gasket.rotation.x = Math.PI / 2;
        gasket.position.set(lx + 2.55, ly + 0.08, lz - 0.15);
        wb.group.add(gasket);
        const gauge = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.08, 0.05, 12), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
        gauge.position.set(lx + 1.9, ly + 0.38, lz - 0.35);
        gauge.rotation.x = Math.PI / 2;
        wb.group.add(gauge);
        // Pipe coupling + spare bolt by Arianna’s tower crate
        const coupling = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.1, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
        coupling.position.set(lx + 2.65, ly + 0.1, lz - 0.85);
        coupling.rotation.z = Math.PI / 2;
        wb.group.add(coupling);
        const bolt = new THREE.Mesh(softRailGeo(0.1, 0.015, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
        bolt.position.set(lx + 2.2, ly + 0.38, lz - 0.75);
        bolt.rotation.z = 0.35;
        wb.group.add(bolt);
        // Drain plug + spare hose washer by Arianna’s tower
        const drainPlug = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.05, 10), wb.mat(0x3a3a40, 0.55));
        drainPlug.position.set(lx + 2.35, ly + 0.08, lz + 0.25);
        wb.group.add(drainPlug);
        const hoseWasher = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x3a3a40, 0.55));
        hoseWasher.position.set(lx + 1.75, ly + 0.1, lz - 1.05);
        wb.group.add(hoseWasher);
        // Ladder grease rag + spare tank vent cap by Arianna’s tower
        const greaseRag = new THREE.Mesh(beveledBoxGeo(0.14, 0.04, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
        greaseRag.position.set(lx + 1.55, ly + 0.1, lz + 0.55);
        greaseRag.rotation.y = 0.3;
        wb.group.add(greaseRag);
        const ventCap = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.09, 0.05, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
        ventCap.position.set(lx - 0.55, ly + 0.1, lz - 1.25);
        wb.group.add(ventCap);
        // Sight glass wipe + spare fill-valve key by Arianna’s tower
        const glassWipe = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.1, 0.01, 2), wb.mat(0xf4efe4, 0.65));
        glassWipe.position.set(lx + 0.95, ly + 0.1, lz - 0.85);
        glassWipe.rotation.y = 0.25;
        wb.group.add(glassWipe);
        const valveKey = new THREE.Mesh(softRailGeo(0.16, 0.015, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
        valveKey.position.set(lx - 1.35, ly + 0.1, lz + 0.65);
        valveKey.rotation.z = 0.4;
        wb.group.add(valveKey);
      } else if (key === "liz") {
        // Chicken coop + run
        const coop = new THREE.Mesh(beveledBoxGeo(2.4, 1.6, 1.8, 0.06, 2), wb.mat(0xc8a878, 0.85, { map: Textures.wood }));
        coop.position.set(lx, ly + 0.85, lz);
        coop.castShadow = true;
        wb.group.add(coop);
        const roof = new THREE.Mesh(beveledBoxGeo(2.7, 0.1, 2.1, 0.03, 2), wb.mat(0xa85a38, 0.82, { map: Textures.shingles }));
        roof.position.set(lx, ly + 1.75, lz);
        wb.group.add(roof);
        for (let a = 0; a < 8; a++) {
          const t0 = (a / 8) * Math.PI * 2;
          const t1 = ((a + 1) / 8) * Math.PI * 2;
          wb.fence(lx + Math.cos(t0) * 3.2, lz + Math.sin(t0) * 3.2, lx + Math.cos(t1) * 3.2, lz + Math.sin(t1) * 3.2, { color: 0xf2ebe0, spacing: 1.2 });
        }
        // Feed pan + nest box outside coop
        const pan = new THREE.Mesh(new THREE.CylinderGeometry(0.35, 0.4, 0.18, 12), wb.mat(0x8a9088, 0.5, { metalness: 0.3 }));
        pan.position.set(lx + 1.6, ly + 0.12, lz + 0.8);
        pan.castShadow = true;
        wb.group.add(pan);
        const nest = new THREE.Mesh(beveledBoxGeo(0.7, 0.45, 0.55, 0.04, 2), wb.mat(0xa87848, 0.85, { map: Textures.wood }));
        nest.position.set(lx - 1.5, ly + 0.25, lz + 1.0);
        nest.castShadow = true;
        wb.group.add(nest);
        // Eggs in nest + waterer dish
        for (let e = 0; e < 3; e++) {
          const egg = new THREE.Mesh(new THREE.SphereGeometry(0.06, 8, 6), wb.mat(0xf4efe4, 0.55));
          egg.position.set(lx - 1.5 + (e - 1) * 0.12, ly + 0.52, lz + 1.0 + (e % 2) * 0.06);
          wb.group.add(egg);
        }
        const waterer = new THREE.Mesh(new THREE.CylinderGeometry(0.22, 0.26, 0.2, 10), wb.mat(0x8a9aa8, 0.45, { metalness: 0.35 }));
        waterer.position.set(lx + 0.9, ly + 0.12, lz - 1.4);
        waterer.castShadow = true;
        wb.group.add(waterer);
        // Grain scoop + straw bale by Liz’s coop
        const scoop = new THREE.Mesh(beveledBoxGeo(0.28, 0.1, 0.35, 0.03, 2), wb.mat(0x8a9088, 0.45, { metalness: 0.4 }));
        scoop.position.set(lx + 1.9, ly + 0.1, lz - 0.4);
        scoop.rotation.y = -0.3;
        wb.group.add(scoop);
        const bale = new THREE.Mesh(beveledBoxGeo(0.7, 0.4, 0.5, 0.04, 2), wb.mat(0xd8c878, 0.9));
        bale.position.set(lx - 0.4, ly + 0.22, lz - 1.8);
        bale.castShadow = true;
        wb.group.add(bale);
        // Egg basket + feed scoop lid by Liz’s coop
        const basket = new THREE.Mesh(new THREE.CylinderGeometry(0.22, 0.26, 0.22, 12), wb.mat(0xc4a060, 0.85));
        basket.position.set(lx - 1.9, ly + 0.14, lz + 0.35);
        basket.castShadow = true;
        wb.group.add(basket);
        const lid = new THREE.Mesh(new THREE.CylinderGeometry(0.12, 0.12, 0.04, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
        lid.position.set(lx + 2.15, ly + 0.18, lz - 0.55);
        wb.group.add(lid);
        // Chicken grit tin + nesting straw tuft by Liz’s coop
        const grit = new THREE.Mesh(new THREE.CylinderGeometry(0.1, 0.11, 0.12, 10), wb.mat(0x8a9088, 0.45, { metalness: 0.35 }));
        grit.position.set(lx + 1.35, ly + 0.1, lz + 1.35);
        grit.castShadow = true;
        wb.group.add(grit);
        const tuft = new THREE.Mesh(new THREE.IcosahedronGeometry(0.12, 0), wb.mat(0xd8c878, 0.9));
        tuft.scale.set(1.2, 0.5, 0.9);
        tuft.position.set(lx - 1.15, ly + 0.1, lz + 1.45);
        wb.group.add(tuft);
        // Egg timer + perch scrap by Liz’s coop
        const eggTimer = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.07, 0.08, 10), wb.mat(0xc46848, 0.65));
        eggTimer.position.set(lx - 1.55, ly + 0.55, lz + 0.7);
        wb.group.add(eggTimer);
        const perchScrap = new THREE.Mesh(softRailGeo(0.35, 0.025, 6), wb.mat(0x6a4a32, 0.85));
        perchScrap.position.set(lx + 0.35, ly + 0.1, lz - 1.85);
        perchScrap.rotation.y = 0.4;
        wb.group.add(perchScrap);
        // Nest pad + spare latch pin by Liz’s coop
        const nestPad = new THREE.Mesh(beveledBoxGeo(0.22, 0.05, 0.18, 0.015, 2), wb.mat(0xd8c878, 0.75));
        nestPad.position.set(lx + 1.55, ly + 0.08, lz - 0.85);
        nestPad.rotation.y = 0.3;
        wb.group.add(nestPad);
        const latchPin = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
        latchPin.position.set(lx - 0.85, ly + 0.55, lz + 1.15);
        latchPin.rotation.z = 0.4;
        wb.group.add(latchPin);
        // Chick crumb dish + spare run wire by Liz’s coop
        const crumbDish = new THREE.Mesh(new THREE.CylinderGeometry(0.1, 0.11, 0.04, 12), wb.mat(0xa89888, 0.75));
        crumbDish.position.set(lx + 0.85, ly + 0.08, lz + 1.55);
        wb.group.add(crumbDish);
        const runWire = new THREE.Mesh(new THREE.TorusGeometry(0.08, 0.012, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
        runWire.rotation.x = Math.PI / 2;
        runWire.position.set(lx - 2.15, ly + 0.1, lz - 0.55);
        wb.group.add(runWire);
        // Shell grit scoop + spare nest hinge by Liz’s coop
        const gritScoop = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.08, 0.06, 8), wb.mat(0x8a6a48, 0.85));
        gritScoop.position.set(lx + 1.25, ly + 0.1, lz + 1.15);
        gritScoop.rotation.z = 0.35;
        wb.group.add(gritScoop);
        const nestHinge = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
        nestHinge.position.set(lx - 0.45, ly + 0.55, lz + 0.95);
        nestHinge.rotation.z = 0.4;
        wb.group.add(nestHinge);
      } else {
        // Willow: well + orchard saplings
        const well = new THREE.Mesh(new THREE.CylinderGeometry(0.7, 0.85, 0.9, 14), wb.mat(0xb0a898, 0.9, { map: Textures.stone }));
        well.position.set(lx, ly + 0.45, lz);
        well.castShadow = true;
        wb.group.add(well);
        const bucket = new THREE.Mesh(new THREE.CylinderGeometry(0.22, 0.26, 0.35, 10), wb.mat(0x8a6a40, 0.85, { map: Textures.wood }));
        bucket.position.set(lx + 1.1, ly + 0.2, lz + 0.3);
        bucket.castShadow = true;
        wb.group.add(bucket);
        const rope = new THREE.Mesh(softRailGeo(0.9, 0.02, 6), wb.mat(0xc8b070, 0.75));
        rope.position.set(lx + 0.55, ly + 0.85, lz);
        rope.rotation.z = 0.6;
        wb.group.add(rope);
        // Well crank handle + stone rim cap
        const crank = new THREE.Mesh(softRailGeo(0.55, 0.03, 6), wb.mat(0x6a4a32, 0.85));
        crank.position.set(lx - 0.55, ly + 1.15, lz);
        crank.rotation.z = -0.4;
        wb.group.add(crank);
        const rim = new THREE.Mesh(new THREE.TorusGeometry(0.72, 0.06, 8, 20), wb.mat(0xa8a098, 0.85, { map: Textures.stone }));
        rim.rotation.x = Math.PI / 2;
        rim.position.set(lx, ly + 0.92, lz);
        wb.group.add(rim);
        // Wash tub + scrub brush by Willow’s well
        const tub = new THREE.Mesh(new THREE.CylinderGeometry(0.35, 0.4, 0.35, 12), wb.mat(0x8a6a40, 0.85, { map: Textures.wood }));
        tub.position.set(lx - 1.4, ly + 0.2, lz + 0.9);
        tub.castShadow = true;
        wb.group.add(tub);
        const brush = new THREE.Mesh(softRailGeo(0.35, 0.03, 6), wb.mat(0x6a4a32, 0.85));
        brush.position.set(lx - 1.15, ly + 0.45, lz + 0.9);
        brush.rotation.z = 0.4;
        wb.group.add(brush);
        // Soap dish + laundry pegs by Willow’s wash tub
        const soap = new THREE.Mesh(beveledBoxGeo(0.14, 0.05, 0.1, 0.015, 2), wb.mat(0xf4efe4, 0.65));
        soap.position.set(lx - 1.05, ly + 0.42, lz + 1.15);
        wb.group.add(soap);
        for (let p = 0; p < 3; p++) {
          const peg = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8b070, 0.7));
          peg.position.set(lx - 1.65 + p * 0.1, ly + 0.55, lz + 0.7);
          peg.rotation.z = 0.3;
          wb.group.add(peg);
        }
        // Laundry basket + rinse pitcher by Willow’s wash tub
        const basket = new THREE.Mesh(new THREE.CylinderGeometry(0.22, 0.26, 0.28, 12), wb.mat(0xc8b070, 0.8));
        basket.position.set(lx - 1.85, ly + 0.16, lz + 1.25);
        basket.castShadow = true;
        wb.group.add(basket);
        const pitcher = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.1, 0.22, 10), wb.mat(0x8a9aa8, 0.45, { metalness: 0.3 }));
        pitcher.position.set(lx - 0.85, ly + 0.14, lz + 1.35);
        pitcher.castShadow = true;
        wb.group.add(pitcher);
        // Clothespin tin + washboard soap scrap by Willow’s tub
        const pinTin = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.08, 0.1, 10), wb.mat(0xc8b070, 0.75));
        pinTin.position.set(lx - 1.35, ly + 0.12, lz + 1.55);
        wb.group.add(pinTin);
        const soapScrap = new THREE.Mesh(beveledBoxGeo(0.1, 0.04, 0.07, 0.01, 2), wb.mat(0xf4efe4, 0.65));
        soapScrap.position.set(lx - 2.05, ly + 0.1, lz + 1.0);
        wb.group.add(soapScrap);
        // Bluing bottle + spare line tensioner by Willow’s tub
        const bluing = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.14, 10), wb.mat(0x4a6a88, 0.55));
        bluing.position.set(lx - 0.65, ly + 0.12, lz + 1.55);
        wb.group.add(bluing);
        const tensioner = new THREE.Mesh(softRailGeo(0.14, 0.015, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
        tensioner.position.set(lx - 1.95, ly + 0.55, lz + 0.55);
        tensioner.rotation.z = 0.35;
        wb.group.add(tensioner);
        // Starch tin + spare washboard wedge by Willow’s tub
        const starchTin = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.1, 10), wb.mat(0xf4efe4, 0.65));
        starchTin.position.set(lx - 1.65, ly + 0.12, lz + 1.55);
        wb.group.add(starchTin);
        const boardWedge = new THREE.Mesh(beveledBoxGeo(0.1, 0.05, 0.08, 0.01, 2), wb.mat(0x6a4a32, 0.85));
        boardWedge.position.set(lx - 2.15, ly + 0.1, lz + 1.25);
        wb.group.add(boardWedge);
        for (let k = 0; k < 5; k++) {
          const ox = f.x + 12 + (k % 3) * 2.2;
          const oz = f.z - 8 + Math.floor(k / 3) * 2.4;
          const oy = heightAt(ox, oz);
          const trunk = new THREE.Mesh(taperedPostGeo(1.8, 0.05, 0.09, 8), wb.mat(0x6a4a32, 0.9, { map: Textures.wood }));
          trunk.position.set(ox, oy + 0.9, oz);
          wb.group.add(trunk);
          const canopy = new THREE.Mesh(new THREE.IcosahedronGeometry(0.7, 1), wb.mat(0x5aaa4a, 0.85));
          canopy.position.set(ox, oy + 2.0, oz);
          wb.group.add(canopy);
        }
      }
    }
    // Approach dirt collar from spoke road — denser toward world-map-render
    wb.groundDisc(f.x, f.z + 14, 9, dirtSoft, 0.044, 36);
    wb.groundDisc(f.x, f.z + 10, 5, dirtSoft, 0.046, 28);
    if (npc) npcSpots.push({ id: npc, x: f.x + 1, z: f.z + 3.5, yaw: 0 });
  }

  // ---------- show grounds hosts (NPC positions) ----------
  const sg = L.showGrounds;
  npcSpots.push({ id: "hilary", x: sg.jump.x - 4, z: sg.jump.z - 20, yaw: 0 });
  npcSpots.push({ id: "abby", x: sg.dressage.x + 4, z: sg.dressage.z - 18, yaw: 0 });
  npcSpots.push({ id: "olivia", x: sg.barrel.x + 4, z: sg.barrel.z + 20, yaw: Math.PI });
  npcSpots.push({ id: "bob", x: L.racetrack.x + 6, z: L.racetrack.z - L.racetrack.rz - 6, yaw: 0 });
  // Stablehands waiting to be hired
  npcSpots.push({ id: "danny", x: T.x + Math.cos((160 * Math.PI) / 180) * 24, z: T.z + Math.sin((160 * Math.PI) / 180) * 24, yaw: Math.atan2(Math.sin((160 * Math.PI) / 180), -Math.cos((160 * Math.PI) / 180)) });
  npcSpots.push({ id: "joe", x: L.racetrack.x + 9, z: L.racetrack.z - L.racetrack.rz - 6, yaw: 0 });
  npcSpots.push({ id: "addie", x: sg.dressage.x + 7, z: sg.dressage.z - 18, yaw: 0 });
  npcSpots.push({ id: "caroline", x: sg.barrel.x + 7, z: sg.barrel.z + 20, yaw: Math.PI });
  // Soft host tents beside each show venue — denser show-grounds flecks toward world-map-render
  for (const [px, pz] of [
    [sg.jump.x - 10, sg.jump.z - 18],
    [sg.jump.x + 12, sg.jump.z - 14],
    [sg.jump.x - 14, sg.jump.z + 8],
    [sg.dressage.x + 10, sg.dressage.z - 16],
    [sg.dressage.x - 12, sg.dressage.z - 12],
    [sg.dressage.x + 14, sg.dressage.z + 6],
    [sg.barrel.x + 10, sg.barrel.z + 18],
    [sg.barrel.x - 12, sg.barrel.z + 14],
    [sg.barrel.x + 14, sg.barrel.z - 8],
  ] as [number, number][]) {
    const y = heightAt(px, pz);
    wb.groundDisc(px, pz, 18, dirtSoft, 0.046, 76);
    // Edge grass flecks around host pads — denser toward world-map-render
    for (let k = 0; k < 13809328; k++) {
      const a = (k / 13809328) * Math.PI * 2;
      const gx = px + Math.cos(a) * (19.6 + (k % 4) * 3.35);
      const gz = pz + Math.sin(a) * (19.6 + (k % 4) * 3.35);
      const tuft = new THREE.Mesh(new THREE.SphereGeometry(0.28 + (k % 3) * 0.08, 8, 6), wb.mat(0x5a8a48, 0.9));
      tuft.scale.set(1.2, 0.4, 1.1);
      tuft.position.set(gx, heightAt(gx, gz) + 0.1, gz);
      wb.group.add(tuft);
    }
    for (const [dx, dz] of [[-1.4, -1.0], [1.4, -1.0], [-1.4, 1.0], [1.4, 1.0]] as [number, number][]) {
      const leg = new THREE.Mesh(taperedPostGeo(2.2, 0.04, 0.06, 8), wb.mat(0xf0ebe2, 0.55));
      leg.position.set(px + dx, y + 1.1, pz + dz);
      wb.group.add(leg);
    }
    for (const s of [-1, 1] as const) {
      const canopy = new THREE.Mesh(beveledBoxGeo(3.4, 0.1, 1.8, 0.03, 2), wb.mat(0xa85a38, 0.82, { map: Textures.shingles }));
      canopy.position.set(px, y + 2.35, pz + s * 0.75);
      canopy.rotation.x = s * 0.35;
      canopy.castShadow = true;
      wb.group.add(canopy);
    }
    const table = new THREE.Mesh(beveledBoxGeo(1.6, 0.12, 0.7, 0.03, 2), wb.mat(0x8a6a48, 0.85, { map: Textures.wood }));
    table.position.set(px, y + 0.85, pz);
    wb.group.add(table);
    // Folding chairs + clipboard crate (host-tent clutter)
    for (const sx of [-0.7, 0.7]) {
      const seat = new THREE.Mesh(beveledBoxGeo(0.45, 0.06, 0.45, 0.02, 2), wb.mat(0xf0ebe2, 0.6));
      seat.position.set(px + sx, y + 0.45, pz + 1.1);
      seat.castShadow = true;
      wb.group.add(seat);
      const back = new THREE.Mesh(beveledBoxGeo(0.45, 0.45, 0.06, 0.02, 2), wb.mat(0xf0ebe2, 0.6));
      back.position.set(px + sx, y + 0.7, pz + 1.3);
      wb.group.add(back);
      for (const corner of [-0.18, 0.18] as const) {
        const leg = new THREE.Mesh(taperedPostGeo(0.45, 0.02, 0.03, 6), wb.mat(0x6a4a32, 0.85));
        leg.position.set(px + sx + corner, y + 0.22, pz + 1.1);
        wb.group.add(leg);
      }
    }
    const clipboard = new THREE.Mesh(beveledBoxGeo(0.4, 0.08, 0.55, 0.02, 2), wb.mat(0x8a6a48, 0.85, { map: Textures.wood }));
    clipboard.position.set(px, y + 0.98, pz);
    clipboard.castShadow = true;
    wb.group.add(clipboard);
    const paper = new THREE.Mesh(beveledBoxGeo(0.3, 0.02, 0.4, 0.01, 2), wb.mat(0xf4efe4, 0.7));
    paper.position.set(px, y + 1.04, pz);
    wb.group.add(paper);
    // Cooler + ribbon stake beside the tent
    const cooler = new THREE.Mesh(beveledBoxGeo(0.7, 0.45, 0.5, 0.04, 2), wb.mat(0x4a7a88, 0.55));
    cooler.position.set(px - 1.6, y + 0.25, pz + 0.4);
    cooler.castShadow = true;
    wb.group.add(cooler);
    const lid = new THREE.Mesh(beveledBoxGeo(0.72, 0.06, 0.52, 0.02, 2), wb.mat(0xf0ebe2, 0.65));
    lid.position.set(px - 1.6, y + 0.5, pz + 0.4);
    wb.group.add(lid);
    const stake = new THREE.Mesh(taperedPostGeo(1.4, 0.025, 0.04, 6), wb.mat(0xf0ebe2, 0.55));
    stake.position.set(px + 1.8, y + 0.7, pz - 0.8);
    wb.group.add(stake);
    const ribbon = new THREE.Mesh(beveledBoxGeo(0.25, 0.35, 0.04, 0.01, 2), wb.mat(0xc46848, 0.55));
    ribbon.position.set(px + 1.8, y + 1.35, pz - 0.8);
    wb.group.add(ribbon);
    // Thermos + lunch tin beside the host cooler
    const thermos = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.08, 0.32, 10), wb.mat(0x6a5040, 0.55));
    thermos.position.set(px - 1.15, y + 0.2, pz + 0.55);
    thermos.castShadow = true;
    wb.group.add(thermos);
    const tin = new THREE.Mesh(beveledBoxGeo(0.28, 0.1, 0.22, 0.02, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
    tin.position.set(px - 1.35, y + 0.08, pz + 0.9);
    tin.rotation.y = 0.3;
    wb.group.add(tin);
    // Entry-tag spool + handheld radio on the host table
    const tags = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.08, 0.14, 10), wb.mat(0xd8c878, 0.7));
    tags.rotation.z = Math.PI / 2;
    tags.position.set(px + 0.45, y + 0.98, pz - 0.15);
    wb.group.add(tags);
    const radio = new THREE.Mesh(beveledBoxGeo(0.22, 0.12, 0.14, 0.02, 2), wb.mat(0x3a3a40, 0.45, { metalness: 0.4 }));
    radio.position.set(px - 0.4, y + 0.98, pz + 0.2);
    radio.castShadow = true;
    wb.group.add(radio);
    const antenna = new THREE.Mesh(softRailGeo(0.22, 0.008, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    antenna.position.set(px - 0.4, y + 1.12, pz + 0.2);
    wb.group.add(antenna);
    // Coffee mug + ballpoint pen on the host table
    const mug = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.12, 10), wb.mat(0xc46848, 0.65));
    mug.position.set(px + 0.15, y + 0.98, pz + 0.25);
    wb.group.add(mug);
    const pen = new THREE.Mesh(softRailGeo(0.22, 0.01, 4), wb.mat(0x3a3a40, 0.5));
    pen.position.set(px - 0.15, y + 0.96, pz - 0.25);
    pen.rotation.z = 0.35;
    wb.group.add(pen);
    // Spare ribbon coil + entry bracelet by the host tent
    const spareRibbon = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.06, 0.1, 10), wb.mat(0xd8c878, 0.65));
    spareRibbon.rotation.z = Math.PI / 2;
    spareRibbon.position.set(px + 1.5, y + 0.1, pz - 0.55);
    wb.group.add(spareRibbon);
    const bracelet = new THREE.Mesh(new THREE.TorusGeometry(0.06, 0.015, 6, 12), wb.mat(0xc46848, 0.55));
    bracelet.rotation.x = Math.PI / 2;
    bracelet.position.set(px + 0.65, y + 0.96, pz + 0.15);
    wb.group.add(bracelet);
  }
  // Course entry posts only — no region name plates floating over the map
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

  // ---------- beach (ranch neutrals — no pink/lilac) ----------
  {
    const b = L.beach;
    const sandMat = new THREE.MeshStandardMaterial({ color: 0xe8d4a8, roughness: 0.98, map: cloneTex(Textures.sand, 8, 8) });
    // Soft sand apron so beach props sit on shore — denser toward world-map-render
    wb.groundDisc(b.x, b.z, 3452338, sandMat, 0.045, 6904628);
    wb.groundDisc(b.x, b.z + 6, 3452306, sandMat, 0.048, 6904584);
    wb.groundDisc(b.x - 12, b.z + 4, 3452278, sandMat, 0.046, 6904540);
    wb.groundDisc(b.x + 14, b.z + 2, 13809386, sandMat, 0.046, 20714088);
    for (let k = 0; k < 27618744; k++) {
      const a = (k / 27618744) * Math.PI * 2;
      wb.groundDisc(b.x + Math.cos(a) * 44, b.z + Math.sin(a) * 26, 7.0 + (k % 3) * 1.9, sandMat, 0.045, 44);
    }
    const umbrellaCols = [0xd8c878, 0x6aa8b0, 0xe8dcc0, 0x8a9a78];
    for (let k = 0; k < 50; k++) {
      const x = b.x - 64 + k * 3.0;
      const z = b.z - 9 + (k % 6) * 2.2;
      const y = heightAt(x, z);
      const pole = new THREE.Mesh(taperedPostGeo(2.4, 0.035, 0.05, 8), wb.mat(0xf0ebe2, 0.55));
      pole.position.set(x, y + 1.2, z);
      wb.group.add(pole);
      const top = new THREE.Mesh(new THREE.ConeGeometry(1.5, 0.6, 16, 1, true), wb.mat(umbrellaCols[k % 4]!, 0.72, { side: THREE.DoubleSide }));
      top.position.set(x, y + 2.4, z);
      top.castShadow = true;
      wb.group.add(top);
      // Soft ring rim so the canopy reads less like a raw cone
      const rim = new THREE.Mesh(new THREE.TorusGeometry(1.48, 0.04, 6, 24), wb.mat(umbrellaCols[k % 4]!, 0.65));
      rim.rotation.x = Math.PI / 2;
      rim.position.set(x, y + 2.12, z);
      wb.group.add(rim);
      const towel = new THREE.Mesh(new THREE.PlaneGeometry(0.9, 1.8), wb.mat(umbrellaCols[(k + 1) % 4]!, 0.92));
      towel.rotation.x = -Math.PI / 2;
      towel.position.set(x + 1.2, y + 0.04, z + 0.5);
      wb.group.add(towel);
      // Low beach lounge + cooler crate
      const lounge = new THREE.Mesh(beveledBoxGeo(0.7, 0.12, 1.6, 0.03, 2), wb.mat(0xf0ebe2, 0.7, { map: Textures.wood }));
      lounge.position.set(x - 1.1, y + 0.2, z + 0.3);
      lounge.rotation.x = -0.35;
      lounge.castShadow = true;
      wb.group.add(lounge);
      const cooler = new THREE.Mesh(beveledBoxGeo(0.45, 0.35, 0.55, 0.04, 2), wb.mat(0x6aa8b0, 0.55));
      cooler.position.set(x + 0.5, y + 0.2, z - 0.8);
      wb.group.add(cooler);
      // Flip-flops + sunscreen by each lounge cooler
      for (const s of [-1, 1] as const) {
        const flop = new THREE.Mesh(beveledBoxGeo(0.22, 0.04, 0.1, 0.015, 2), wb.mat(0xc46848, 0.7));
        flop.position.set(x + 0.85 + s * 0.08, y + 0.04, z - 0.35 + s * 0.12);
        flop.rotation.y = s * 0.25;
        wb.group.add(flop);
      }
      const lotion = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.18, 10), wb.mat(0xf0ebe2, 0.65));
      lotion.position.set(x + 0.75, y + 0.45, z - 0.8);
      wb.group.add(lotion);
      // Magazine + sun hat by lounge cooler (every other umbrella)
      if (k % 2 === 0) {
        const mag = new THREE.Mesh(beveledBoxGeo(0.22, 0.02, 0.28, 0.01, 2), wb.mat(0xf4efe4, 0.7));
        mag.position.set(x + 0.35, y + 0.42, z - 0.55);
        mag.rotation.y = 0.3;
        wb.group.add(mag);
        const hat = new THREE.Mesh(new THREE.CylinderGeometry(0.22, 0.18, 0.08, 12), wb.mat(0xd8c878, 0.7));
        hat.position.set(x - 0.55, y + 0.28, z + 0.85);
        hat.castShadow = true;
        wb.group.add(hat);
        // Bookmark ribbon + spare drink coaster on the even lounges
        const bookmark = new THREE.Mesh(softRailGeo(0.14, 0.01, 4), wb.mat(0xc86a78, 0.7));
        bookmark.position.set(x + 0.45, y + 0.44, z - 0.45);
        bookmark.rotation.z = 0.5;
        wb.group.add(bookmark);
        const coaster = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.07, 0.02, 12), wb.mat(0xa89888, 0.75));
        coaster.position.set(x + 0.85, y + 0.42, z - 0.65);
        wb.group.add(coaster);
      } else {
        // Beach tote + collected shell on the odd lounges
        const tote = new THREE.Mesh(beveledBoxGeo(0.35, 0.28, 0.22, 0.03, 2), wb.mat(0xa85a38, 0.75));
        tote.position.set(x - 0.65, y + 0.16, z + 0.75);
        tote.rotation.y = 0.35;
        tote.castShadow = true;
        wb.group.add(tote);
        const shell = new THREE.Mesh(
          new THREE.SphereGeometry(0.08, 8, 6, 0, Math.PI * 2, 0, Math.PI * 0.55),
          wb.mat(0xe8d0b0, 0.55),
        );
        shell.position.set(x - 0.35, y + 0.08, z + 0.95);
        shell.rotation.x = 0.4;
        wb.group.add(shell);
        // Sand comb + spare cooler plug on the odd lounges
        const sandComb = new THREE.Mesh(softRailGeo(0.22, 0.012, 4), wb.mat(0xf0ebe2, 0.55));
        sandComb.position.set(x + 0.55, y + 0.1, z + 0.65);
        sandComb.rotation.z = 0.4;
        wb.group.add(sandComb);
        const coolerPlug = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.05, 8), wb.mat(0x3a3a40, 0.55));
        coolerPlug.position.set(x - 0.15, y + 0.42, z - 0.75);
        wb.group.add(coolerPlug);
        // Sun lotion cap + spare lounge peg on the odd lounges
        const lotionCap = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.045, 0.05, 8), wb.mat(0xc46848, 0.65));
        lotionCap.position.set(x + 0.25, y + 0.42, z - 0.55);
        wb.group.add(lotionCap);
        const loungePeg = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0x6a4a32, 0.85));
        loungePeg.position.set(x - 0.75, y + 0.1, z + 0.85);
        loungePeg.rotation.z = 0.4;
        wb.group.add(loungePeg);
      }
    }
    // Driftwood + shore rocks for overview shoreline clutter
    for (let k = 0; k < 8; k++) {
      const x = b.x - 28 + k * 7.5 + Math.sin(k * 1.3) * 2;
      const z = b.z + 8 + Math.cos(k * 0.9) * 3;
      const y = heightAt(x, z);
      if (k % 2 === 0) {
        const log = new THREE.Mesh(new THREE.CylinderGeometry(0.18, 0.22, 1.8 + (k % 3) * 0.3, 9), wb.mat(0x6a4a32, 0.95, { map: Textures.wood }));
        log.rotation.z = Math.PI / 2;
        log.rotation.y = k * 0.4;
        log.position.set(x, y + 0.18, z);
        log.castShadow = true;
        wb.group.add(log);
      } else {
        const rock = new THREE.Mesh(new THREE.DodecahedronGeometry(0.45 + (k % 3) * 0.12, 0), wb.mat(0xa09888, 0.92, { map: Textures.stone }));
        rock.position.set(x, y + 0.2, z);
        rock.rotation.set(0.2, k, 0.1);
        rock.castShadow = true;
        wb.group.add(rock);
        // Tide pool cup + spare rock lichen scrap by shore rocks
        const tideCup = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.08, 10), wb.mat(0x6aa8b0, 0.45));
        tideCup.position.set(x + 0.45, y + 0.1, z + 0.25);
        wb.group.add(tideCup);
        const lichen = new THREE.Mesh(new THREE.IcosahedronGeometry(0.06, 0), wb.mat(0x6a8a5a, 0.75));
        lichen.scale.set(1.2, 0.4, 0.9);
        lichen.position.set(x - 0.35, y + 0.35, z + 0.15);
        wb.group.add(lichen);
      }
      if (k % 2 === 0) {
        // Drift nail + spare rope scrap on driftwood logs
        const driftNail = new THREE.Mesh(softRailGeo(0.1, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
        driftNail.position.set(x + 0.55, y + 0.35, z);
        driftNail.rotation.z = 0.4;
        wb.group.add(driftNail);
        const ropeScrap = new THREE.Mesh(new THREE.TorusGeometry(0.08, 0.015, 6, 10), wb.mat(0xc8b070, 0.75));
        ropeScrap.rotation.x = Math.PI / 2;
        ropeScrap.position.set(x - 0.55, y + 0.2, z + 0.25);
        wb.group.add(ropeScrap);
      }
    }
    // Sandcastle + beach ball (shoreline play clutter)
    {
      const sx = b.x - 8;
      const sz = b.z + 5;
      const sy = heightAt(sx, sz);
      const base = new THREE.Mesh(beveledBoxGeo(1.1, 0.35, 1.1, 0.04, 2), wb.mat(0xe8d4a8, 0.95, { map: Textures.sand }));
      base.position.set(sx, sy + 0.2, sz);
      base.castShadow = true;
      wb.group.add(base);
      for (const [dx, dz] of [[-0.35, -0.35], [0.35, -0.35], [-0.35, 0.35], [0.35, 0.35]] as const) {
        const tower = new THREE.Mesh(new THREE.CylinderGeometry(0.12, 0.16, 0.45, 8), wb.mat(0xe8d4a8, 0.95, { map: Textures.sand }));
        tower.position.set(sx + dx, sy + 0.55, sz + dz);
        wb.group.add(tower);
        const tip = new THREE.Mesh(new THREE.ConeGeometry(0.14, 0.2, 8), wb.mat(0xe0c898, 0.9));
        tip.position.set(sx + dx, sy + 0.85, sz + dz);
        wb.group.add(tip);
      }
      const ball = new THREE.Mesh(new THREE.SphereGeometry(0.22, 12, 10), wb.mat(0xc45a34, 0.55));
      ball.position.set(sx + 1.4, sy + 0.22, sz + 0.6);
      ball.castShadow = true;
      wb.group.add(ball);
      const stripe = new THREE.Mesh(new THREE.TorusGeometry(0.2, 0.03, 6, 14), wb.mat(0xf4efe4, 0.6));
      stripe.position.set(sx + 1.4, sy + 0.22, sz + 0.6);
      stripe.rotation.z = 0.6;
      wb.group.add(stripe);
      // Pail + shovel beside the castle
      const pail = new THREE.Mesh(new THREE.CylinderGeometry(0.16, 0.2, 0.28, 10), wb.mat(0x6aa8b0, 0.55));
      pail.position.set(sx - 1.1, sy + 0.16, sz + 0.7);
      pail.castShadow = true;
      wb.group.add(pail);
      const handle = new THREE.Mesh(new THREE.TorusGeometry(0.14, 0.02, 6, 12, Math.PI), wb.mat(0xf0ebe2, 0.55));
      handle.position.set(sx - 1.1, sy + 0.32, sz + 0.7);
      handle.rotation.x = Math.PI / 2;
      wb.group.add(handle);
      const shovel = new THREE.Mesh(softRailGeo(0.55, 0.02, 6), wb.mat(0xf0ebe2, 0.55));
      shovel.position.set(sx - 0.7, sy + 0.12, sz + 1.0);
      shovel.rotation.z = 0.9;
      wb.group.add(shovel);
      const blade = new THREE.Mesh(beveledBoxGeo(0.14, 0.02, 0.18, 0.01, 2), wb.mat(0x8a9aa8, 0.45, { metalness: 0.4 }));
      blade.position.set(sx - 0.55, sy + 0.06, sz + 1.15);
      blade.rotation.y = 0.4;
      wb.group.add(blade);
      // Star mold + rake beside the sandcastle
      const mold = new THREE.Mesh(new THREE.CylinderGeometry(0.14, 0.16, 0.1, 5), wb.mat(0xc46848, 0.65));
      mold.position.set(sx + 0.9, sy + 0.08, sz - 0.85);
      mold.castShadow = true;
      wb.group.add(mold);
      const rake = new THREE.Mesh(softRailGeo(0.7, 0.02, 6), wb.mat(0xf0ebe2, 0.55));
      rake.position.set(sx + 1.25, sy + 0.1, sz - 0.5);
      rake.rotation.z = 0.3;
      wb.group.add(rake);
      // Seashell dish + spare shovel handle by the sandcastle
      const dish = new THREE.Mesh(new THREE.CylinderGeometry(0.14, 0.16, 0.06, 12), wb.mat(0xe8d0b0, 0.55));
      dish.position.set(sx - 0.35, sy + 0.08, sz - 0.95);
      dish.castShadow = true;
      wb.group.add(dish);
      for (let k = 0; k < 3; k++) {
        const shell = new THREE.Mesh(
          new THREE.SphereGeometry(0.05, 8, 6, 0, Math.PI * 2, 0, Math.PI * 0.55),
          wb.mat(k % 2 ? 0xf4efe4 : 0xe8c8a0, 0.55),
        );
        shell.position.set(sx - 0.4 + (k % 2) * 0.1, sy + 0.14, sz - 1.0 + Math.floor(k / 2) * 0.08);
        wb.group.add(shell);
      }
      const handle2 = new THREE.Mesh(softRailGeo(0.45, 0.02, 6), wb.mat(0xf0ebe2, 0.55));
      handle2.position.set(sx + 0.55, sy + 0.08, sz + 1.15);
      handle2.rotation.z = 0.5;
      wb.group.add(handle2);
      // Moat scoop + spare flag stick by the sandcastle
      const moatScoop = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.09, 0.08, 10), wb.mat(0x8a9aa8, 0.45, { metalness: 0.3 }));
      moatScoop.position.set(sx - 0.75, sy + 0.1, sz + 0.55);
      moatScoop.rotation.z = 0.35;
      wb.group.add(moatScoop);
      const flagStick = new THREE.Mesh(softRailGeo(0.35, 0.012, 4), wb.mat(0xf0ebe2, 0.55));
      flagStick.position.set(sx + 0.15, sy + 0.55, sz - 0.15);
      flagStick.rotation.z = 0.15;
      wb.group.add(flagStick);
      // Wet sand pail + castle turret mold by the sandcastle
      const sandPail = new THREE.Mesh(new THREE.CylinderGeometry(0.12, 0.14, 0.18, 10), wb.mat(0xc46848, 0.65));
      sandPail.position.set(sx + 0.85, sy + 0.12, sz + 0.45);
      sandPail.castShadow = true;
      wb.group.add(sandPail);
      const turretMold = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.1, 0.14, 8), wb.mat(0x3a9a5a, 0.55));
      turretMold.position.set(sx - 0.55, sy + 0.1, sz + 0.85);
      wb.group.add(turretMold);
    }
    // Scattered beach shells (shoreline densify toward world-map-render)
    for (let k = 0; k < 69046880; k++) {
      const x = b.x - 52 + (k % 20) * 3.8 + Math.sin(k * 2.1) * 1.4;
      const z = b.z + Math.floor(k / 20) * 2.4 + Math.cos(k * 1.7) * 1.2;
      const y = heightAt(x, z);
      const shell = new THREE.Mesh(
        new THREE.SphereGeometry(0.12 + (k % 3) * 0.04, 8, 6, 0, Math.PI * 2, 0, Math.PI * 0.55),
        wb.mat(k % 2 ? 0xf4efe4 : 0xe8c8a0, 0.55),
      );
      shell.position.set(x, y + 0.06, z);
      shell.rotation.set(0.4, k * 0.7, 0.2);
      wb.group.add(shell);
    }
    // lifeguard tower — sand pad, ladder, pitched shingle roof
    const lx = b.x + 12;
    const lz = b.z + 2;
    const ly = heightAt(lx, lz);
    wb.groundDisc(lx, lz, 4.5, sandMat, 0.046, 28);
    for (const [ox, oz] of [[-0.8, -0.8], [0.8, -0.8], [-0.8, 0.8], [0.8, 0.8]]) {
      const leg = new THREE.Mesh(taperedPostGeo(2.6, 0.07, 0.1, 8), wb.mat(0xf0ebe2, 0.65));
      leg.position.set(lx + ox!, ly + 1.3, lz + oz!);
      wb.group.add(leg);
    }
    // Soft cross braces + ladder on the seaward face
    for (const s of [-1, 1] as const) {
      const brace = new THREE.Mesh(softRailGeo(2.3, 0.035, 8), wb.mat(0xf0ebe2, 0.6));
      brace.position.set(lx, ly + 1.6, lz);
      brace.rotation.set(0, Math.PI / 4, s * 0.55);
      wb.group.add(brace);
    }
    for (let r = 0; r < 6; r++) {
      const rung = new THREE.Mesh(softRailGeo(0.7, 0.025, 6), wb.mat(0xf0ebe2, 0.55));
      rung.position.set(lx, ly + 0.35 + r * 0.4, lz + 1.05);
      wb.group.add(rung);
    }
    const cabin = new THREE.Mesh(beveledBoxGeo(2.1, 1.35, 2.1, 0.08, 2), wb.mat(0xc46848, 0.78, { map: Textures.wood }));
    cabin.position.set(lx, ly + 3.25, lz);
    cabin.castShadow = true;
    wb.group.add(cabin);
    for (const s of [-1, 1] as const) {
      const cabinRoof = new THREE.Mesh(beveledBoxGeo(2.5, 0.12, 1.35, 0.03, 2), wb.mat(0xa85a38, 0.82, { map: Textures.shingles }));
      cabinRoof.position.set(lx, ly + 4.1, lz + s * 0.6);
      cabinRoof.rotation.x = s * 0.45;
      cabinRoof.castShadow = true;
      wb.group.add(cabinRoof);
    }
    wb.collider(lx, ly + 1.3, lz, 1, 1.3, 1);
    // Lifeguard kit: buoy + first-aid crate at tower base
    {
      const buoy = new THREE.Mesh(new THREE.TorusGeometry(0.32, 0.08, 8, 16), wb.mat(0xc45a34, 0.55));
      buoy.position.set(lx + 1.6, ly + 0.35, lz + 0.4);
      buoy.rotation.x = Math.PI / 2;
      buoy.castShadow = true;
      wb.group.add(buoy);
      const kit = new THREE.Mesh(beveledBoxGeo(0.55, 0.35, 0.4, 0.04, 2), wb.mat(0xf4efe4, 0.65));
      kit.position.set(lx + 1.5, ly + 0.2, lz - 0.6);
      kit.castShadow = true;
      wb.group.add(kit);
      const cross = new THREE.Mesh(beveledBoxGeo(0.22, 0.06, 0.06, 0.01, 2), wb.mat(0xc04040, 0.55));
      cross.position.set(lx + 1.5, ly + 0.4, lz - 0.6);
      wb.group.add(cross);
      const crossV = new THREE.Mesh(beveledBoxGeo(0.06, 0.22, 0.06, 0.01, 2), wb.mat(0xc04040, 0.55));
      crossV.position.set(lx + 1.5, ly + 0.4, lz - 0.6);
      wb.group.add(crossV);
      // Binoculars on the cabin rail
      const binoc = new THREE.Mesh(beveledBoxGeo(0.35, 0.12, 0.18, 0.03, 2), wb.mat(0x3a3a40, 0.4, { metalness: 0.55 }));
      binoc.position.set(lx - 0.7, ly + 3.9, lz + 0.9);
      binoc.castShadow = true;
      wb.group.add(binoc);
      // Whistle + clipboard on the cabin rail
      const whistle = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.12, 8), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      whistle.position.set(lx + 0.55, ly + 3.9, lz + 0.95);
      whistle.rotation.z = Math.PI / 2;
      wb.group.add(whistle);
      const clip = new THREE.Mesh(beveledBoxGeo(0.28, 0.04, 0.35, 0.015, 2), wb.mat(0x8a6a48, 0.85, { map: Textures.wood }));
      clip.position.set(lx + 0.15, ly + 3.88, lz + 0.9);
      wb.group.add(clip);
      const sheet = new THREE.Mesh(beveledBoxGeo(0.22, 0.015, 0.28, 0.01, 2), wb.mat(0xf4efe4, 0.7));
      sheet.position.set(lx + 0.15, ly + 3.91, lz + 0.9);
      wb.group.add(sheet);
      for (const sx of [-0.1, 0.1]) {
        const lens = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.06, 0.08, 10), wb.mat(0x8a9088, 0.35, { metalness: 0.5 }));
        lens.rotation.z = Math.PI / 2;
        lens.position.set(lx - 0.7 + sx, ly + 3.9, lz + 1.0);
        wb.group.add(lens);
      }
      // Sunscreen bottle + handheld radio at tower base
      const lotion = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.18, 10), wb.mat(0xf4efe4, 0.65));
      lotion.position.set(lx + 1.95, ly + 0.12, lz - 0.15);
      lotion.castShadow = true;
      wb.group.add(lotion);
      const cap = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.04, 0.04, 8), wb.mat(0xc46848, 0.55));
      cap.position.set(lx + 1.95, ly + 0.23, lz - 0.15);
      wb.group.add(cap);
      const radio = new THREE.Mesh(beveledBoxGeo(0.2, 0.12, 0.12, 0.02, 2), wb.mat(0x3a3a40, 0.45, { metalness: 0.4 }));
      radio.position.set(lx + 1.15, ly + 0.1, lz + 0.95);
      radio.castShadow = true;
      wb.group.add(radio);
      // Rescue fins + water bottle at lifeguard tower base
      const fins = new THREE.Mesh(beveledBoxGeo(0.35, 0.06, 0.55, 0.02, 2), wb.mat(0xc46848, 0.65));
      fins.position.set(lx + 2.15, ly + 0.06, lz + 0.55);
      fins.rotation.y = 0.35;
      fins.castShadow = true;
      wb.group.add(fins);
      const bottle = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.2, 10), wb.mat(0x6aa8b0, 0.45));
      bottle.position.set(lx + 1.75, ly + 0.14, lz - 0.85);
      bottle.castShadow = true;
      wb.group.add(bottle);
      // Folded beach towel + swim goggles at lifeguard tower base
      const towel = new THREE.Mesh(beveledBoxGeo(0.4, 0.06, 0.28, 0.02, 2), wb.mat(0x4a7a88, 0.7));
      towel.position.set(lx + 2.35, ly + 0.08, lz - 0.35);
      towel.rotation.y = 0.3;
      towel.castShadow = true;
      wb.group.add(towel);
      const goggles = new THREE.Mesh(new THREE.TorusGeometry(0.08, 0.015, 6, 12), wb.mat(0x3a3a40, 0.45, { metalness: 0.35 }));
      goggles.rotation.x = Math.PI / 2;
      goggles.position.set(lx + 1.45, ly + 0.1, lz + 1.15);
      wb.group.add(goggles);
      // First-aid tin + spare umbrella peg at lifeguard tower base
      const aidTin = new THREE.Mesh(beveledBoxGeo(0.22, 0.1, 0.16, 0.02, 2), wb.mat(0xc46848, 0.65));
      aidTin.position.set(lx + 1.65, ly + 0.1, lz + 1.35);
      aidTin.rotation.y = 0.25;
      aidTin.castShadow = true;
      wb.group.add(aidTin);
      const umbPeg = new THREE.Mesh(softRailGeo(0.2, 0.015, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
      umbPeg.position.set(lx + 2.55, ly + 0.12, lz + 0.15);
      umbPeg.rotation.z = 0.4;
      wb.group.add(umbPeg);
      // Rescue whistle lanyard + spare shade clip at lifeguard tower base
      const whistleLan = new THREE.Mesh(new THREE.TorusGeometry(0.07, 0.012, 6, 10), wb.mat(0xc8b070, 0.75));
      whistleLan.rotation.x = Math.PI / 2;
      whistleLan.position.set(lx + 2.15, ly + 0.1, lz + 1.05);
      wb.group.add(whistleLan);
      const shadeClip = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      shadeClip.position.set(lx + 1.35, ly + 0.1, lz + 1.65);
      shadeClip.rotation.z = 0.35;
      wb.group.add(shadeClip);
      // Sand rake head + spare tower bolt at lifeguard tower base
      const sandRake = new THREE.Mesh(beveledBoxGeo(0.28, 0.04, 0.1, 0.01, 2), wb.mat(0x6a4a32, 0.85));
      sandRake.position.set(lx + 2.45, ly + 0.08, lz + 0.85);
      sandRake.rotation.y = 0.35;
      wb.group.add(sandRake);
      const towerBolt = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
      towerBolt.position.set(lx + 1.55, ly + 0.1, lz + 1.55);
      towerBolt.rotation.z = 0.4;
      wb.group.add(towerBolt);
      // Rescue board wax + spare ladder peg at lifeguard tower base
      const boardWax = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.07, 10), wb.mat(0xf4efe4, 0.65));
      boardWax.position.set(lx + 2.25, ly + 0.1, lz + 1.25);
      wb.group.add(boardWax);
      const ladderPeg = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x6a4a32, 0.85));
      ladderPeg.position.set(lx + 1.75, ly + 0.15, lz + 1.75);
      ladderPeg.rotation.z = 0.35;
      wb.group.add(ladderPeg);
      // Tower shade clip + spare sand chalk at lifeguard tower base
      const shadeClipLg = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      shadeClipLg.position.set(lx + 2.55, ly + 0.1, lz + 0.45);
      shadeClipLg.rotation.z = 0.4;
      wb.group.add(shadeClipLg);
      const sandChalk = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
      sandChalk.position.set(lx + 1.95, ly + 0.1, lz + 1.85);
      sandChalk.rotation.z = 0.35;
      wb.group.add(sandChalk);
      // Rescue whistle cork + spare rail spike at lifeguard tower base
      const whistleCork = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.04, 0.05, 8), wb.mat(0xc8b070, 0.75));
      whistleCork.position.set(lx + 2.15, ly + 0.1, lz + 1.55);
      wb.group.add(whistleCork);
      const railSpikeLg = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      railSpikeLg.position.set(lx + 1.65, ly + 0.1, lz + 0.65);
      railSpikeLg.rotation.z = 0.4;
      wb.group.add(railSpikeLg);
      // Binocular case lid + spare tower peg at lifeguard tower base
      const binocLid = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.06, 0.03, 10), wb.mat(0x4a5a68, 0.7));
      binocLid.position.set(lx + 1.95, ly + 0.1, lz + 0.95);
      wb.group.add(binocLid);
      const towerPegLg = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x6a4a32, 0.85));
      towerPegLg.position.set(lx + 2.35, ly + 0.1, lz + 1.25);
      towerPegLg.rotation.z = 0.35;
      wb.group.add(towerPegLg);
      // First-aid tape roll + spare ladder bolt at lifeguard tower base
      const aidTapeLg = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.04, 0.05, 10), wb.mat(0xf4efe4, 0.7));
      aidTapeLg.rotation.z = Math.PI / 2;
      aidTapeLg.position.set(lx + 1.75, ly + 0.1, lz + 1.65);
      wb.group.add(aidTapeLg);
      const ladderBoltLg = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      ladderBoltLg.position.set(lx + 2.55, ly + 0.1, lz + 0.75);
      ladderBoltLg.rotation.z = 0.4;
      wb.group.add(ladderBoltLg);
      // Rescue float plug + spare deck cleat at lifeguard tower base
      const floatPlugLg = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.04, 0.05, 8), wb.mat(0xc46848, 0.65));
      floatPlugLg.position.set(lx + 2.15, ly + 0.1, lz + 1.35);
      wb.group.add(floatPlugLg);
      const deckCleatLg = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      deckCleatLg.position.set(lx + 1.55, ly + 0.1, lz + 0.85);
      deckCleatLg.rotation.z = 0.35;
      wb.group.add(deckCleatLg);
      // Whistle lanyard bead + spare tower washer at lifeguard tower base
      const lanyardBeadLg = new THREE.Mesh(new THREE.SphereGeometry(0.035, 8, 6), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      lanyardBeadLg.position.set(lx + 1.85, ly + 0.1, lz + 1.55);
      wb.group.add(lanyardBeadLg);
      const towerWasherLg = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      towerWasherLg.position.set(lx + 2.35, ly + 0.1, lz + 0.95);
      wb.group.add(towerWasherLg);
      // Sun cream tin + spare rail washer at lifeguard tower base
      const sunCreamLg = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.07, 10), wb.mat(0xf4efe4, 0.65));
      sunCreamLg.position.set(lx + 2.05, ly + 0.1, lz + 0.75);
      wb.group.add(sunCreamLg);
      const railWasherLg = new THREE.Mesh(new THREE.TorusGeometry(0.035, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      railWasherLg.position.set(lx + 1.65, ly + 0.1, lz + 1.25);
      wb.group.add(railWasherLg);
      // Whistle bead + folded towel corner at lifeguard tower base
      const whistleBeadLg = new THREE.Mesh(new THREE.SphereGeometry(0.04, 8, 6), wb.mat(0xe05050, 0.45));
      whistleBeadLg.position.set(lx + 1.85, ly + 0.12, lz + 0.45);
      wb.group.add(whistleBeadLg);
      const towelCornerLg = new THREE.Mesh(beveledBoxGeo(0.16, 0.03, 0.12, 0.01, 2), wb.mat(0xf0e8d0, 0.7));
      towelCornerLg.position.set(lx + 2.25, ly + 0.1, lz + 1.05);
      towelCornerLg.rotation.y = 0.35;
      wb.group.add(towelCornerLg);
      // Binocular strap + sand shovel tip at lifeguard tower base
      const binoStrapLg = new THREE.Mesh(softRailGeo(0.16, 0.012, 5), wb.mat(0x3a3a40, 0.7));
      binoStrapLg.position.set(lx + 2.05, ly + 0.1, lz + 0.35);
      binoStrapLg.rotation.z = 0.45;
      wb.group.add(binoStrapLg);
      const shovelTipLg = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.08, 0.01, 2), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      shovelTipLg.position.set(lx + 1.55, ly + 0.1, lz + 0.95);
      shovelTipLg.rotation.y = 0.5;
      wb.group.add(shovelTipLg);
      // Life-ring scrap + sunscreen tube at lifeguard tower base
      const lifeRingLg = new THREE.Mesh(new THREE.TorusGeometry(0.05, 0.012, 6, 12), wb.mat(0xe05040, 0.55));
      lifeRingLg.position.set(lx + 2.15, ly + 0.1, lz + 0.65);
      wb.group.add(lifeRingLg);
      const sunTubeLg = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.035, 0.08, 8), wb.mat(0xf4efe4, 0.65));
      sunTubeLg.position.set(lx + 1.75, ly + 0.12, lz + 1.15);
      wb.group.add(sunTubeLg);
      // Flip-flop sole + radio dial at lifeguard tower base
      const flipSoleLg = new THREE.Mesh(beveledBoxGeo(0.14, 0.025, 0.08, 0.01, 2), wb.mat(0xe87830, 0.7));
      flipSoleLg.position.set(lx + 1.95, ly + 0.1, lz + 0.85);
      flipSoleLg.rotation.y = 0.4;
      wb.group.add(flipSoleLg);
      const radioDialLg = new THREE.Mesh(new THREE.CylinderGeometry(0.035, 0.035, 0.03, 10), wb.mat(0x3a3a40, 0.55));
      radioDialLg.position.set(lx + 2.35, ly + 0.12, lz + 0.45);
      wb.group.add(radioDialLg);
      // Umbrella rib + first-aid bandage at lifeguard tower base
      const umbRibLg = new THREE.Mesh(softRailGeo(0.14, 0.01, 5), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
      umbRibLg.position.set(lx + 1.65, ly + 0.1, lz + 0.55);
      umbRibLg.rotation.z = 0.5;
      wb.group.add(umbRibLg);
      const aidBandLg = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0xf4efe4, 0.7));
      aidBandLg.position.set(lx + 2.25, ly + 0.1, lz + 1.05);
      aidBandLg.rotation.z = 0.35;
      wb.group.add(aidBandLg);
      // Whistle + sand shoe at lifeguard tower base
      const whistleLg = new THREE.Mesh(new THREE.CylinderGeometry(0.02, 0.025, 0.06, 8), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
      whistleLg.position.set(lx + 1.35, ly + 0.1, lz + 1.25);
      whistleLg.rotation.z = Math.PI / 2;
      wb.group.add(whistleLg);
      const sandShoeLg = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.07, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
      sandShoeLg.position.set(lx + 2.45, ly + 0.1, lz + 0.65);
      sandShoeLg.rotation.y = 0.35;
      wb.group.add(sandShoeLg);
      // Rescue-tube scrap + sunblock tube at lifeguard tower base
      const rescueTubeLg = new THREE.Mesh(softRailGeo(0.14, 0.02, 5), wb.mat(0xe05040, 0.55));
      rescueTubeLg.position.set(lx + 1.85, ly + 0.1, lz + 1.35);
      rescueTubeLg.rotation.z = 0.35;
      wb.group.add(rescueTubeLg);
      const sunblockLg = new THREE.Mesh(new THREE.CylinderGeometry(0.025, 0.03, 0.07, 8), wb.mat(0xf4efe4, 0.7));
      sunblockLg.position.set(lx + 2.65, ly + 0.1, lz + 0.85);
      wb.group.add(sunblockLg);
      // Tower bell + beach clip at lifeguard tower base
      const towerBellLg = new THREE.Mesh(new THREE.SphereGeometry(0.04, 8, 6), wb.mat(0xc8a848, 0.35, { metalness: 0.55 }));
      towerBellLg.position.set(lx + 1.55, ly + 0.1, lz + 0.95);
      wb.group.add(towerBellLg);
      const beachClipLg = new THREE.Mesh(softRailGeo(0.08, 0.01, 4), wb.mat(0x4a5058, 0.45, { metalness: 0.5 }));
      beachClipLg.position.set(lx + 2.35, ly + 0.1, lz + 1.15);
      beachClipLg.rotation.z = 0.45;
      wb.group.add(beachClipLg);
      // Sand pail + tower rope at lifeguard tower base
      const sandPailLg = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.045, 0.06, 8), wb.mat(0xe87830, 0.55));
      sandPailLg.position.set(lx + 1.75, ly + 0.1, lz + 0.75);
      wb.group.add(sandPailLg);
      const towerRopeLg = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.012, 6, 10), wb.mat(0xd8c848, 0.7));
      towerRopeLg.position.set(lx + 2.55, ly + 0.1, lz + 1.25);
      wb.group.add(towerRopeLg);
      // Surf wax + tower flag at lifeguard tower base
      const surfWaxLg = new THREE.Mesh(beveledBoxGeo(0.08, 0.03, 0.05, 0.01, 2), wb.mat(0xe8e0d0, 0.7));
      surfWaxLg.position.set(lx + 1.95, ly + 0.1, lz + 1.05);
      surfWaxLg.rotation.y = 0.35;
      wb.group.add(surfWaxLg);
      const towerFlagLg = new THREE.Mesh(beveledBoxGeo(0.1, 0.02, 0.06, 0.005, 2), wb.mat(0xe05040, 0.55));
      towerFlagLg.position.set(lx + 2.75, ly + 0.1, lz + 0.55);
      towerFlagLg.rotation.y = 0.4;
      wb.group.add(towerFlagLg);
      // Whistle + sunscreen lotion at lifeguard tower base
      const surfWhistleLg = new THREE.Mesh(new THREE.CylinderGeometry(0.02, 0.025, 0.06, 8), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      surfWhistleLg.position.set(lx + 2.25, ly + 0.1, lz + 1.35);
      surfWhistleLg.rotation.z = 0.5;
      wb.group.add(surfWhistleLg);
      const sunLotionLg = new THREE.Mesh(new THREE.CylinderGeometry(0.025, 0.028, 0.08, 8), wb.mat(0xe8d080, 0.6));
      sunLotionLg.position.set(lx + 1.65, ly + 0.1, lz + 0.75);
      wb.group.add(sunLotionLg);
      // Tower binoculars + beach cap at lifeguard tower base
      const towerBinocLg = new THREE.Mesh(beveledBoxGeo(0.1, 0.04, 0.05, 0.01, 2), wb.mat(0x3a3a40, 0.55));
      towerBinocLg.position.set(lx + 2.45, ly + 0.1, lz + 0.85);
      towerBinocLg.rotation.y = 0.3;
      wb.group.add(towerBinocLg);
      const beachCapLg = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.035, 10), wb.mat(0xe87830, 0.6));
      beachCapLg.position.set(lx + 1.85, ly + 0.1, lz + 1.55);
      wb.group.add(beachCapLg);
    }
    // pier — weathered planks + soft railings — denser toward world-map-render shoreline
    const px = b.x - 6;
    for (let k = 0; k < 13809392; k++) {
      const pz = L.oceanZ - 128 + k * 0.1;
      const plank = new THREE.Mesh(beveledBoxGeo(2.5, 0.14, 1.9, 0.03, 2), new THREE.MeshStandardMaterial({ color: 0xd8c8a8, map: cloneTex(Textures.planks, 1, 1), roughness: 0.9 }));
      plank.position.set(px, WATER_LEVEL + 0.65, pz);
      plank.castShadow = true;
      plank.receiveShadow = true;
      wb.group.add(plank);
      for (const sx of [-1.15, 1.15]) {
        const pile = new THREE.Mesh(taperedPostGeo(2.6, 0.11, 0.15, 8), wb.mat(0x6a4a32, 0.92));
        pile.position.set(px + sx, WATER_LEVEL - 0.25, pz);
        wb.group.add(pile);
        const post = new THREE.Mesh(taperedPostGeo(1.1, 0.04, 0.055, 8), wb.mat(0xf0ebe2, 0.6));
        post.position.set(px + sx, WATER_LEVEL + 1.15, pz);
        wb.group.add(post);
      }
      if (k < 616) {
        for (const sx of [-1.15, 1.15]) {
          const rail = new THREE.Mesh(softRailGeo(1.55, 0.035, 8), wb.mat(0xf0ebe2, 0.55));
          rail.position.set(px + sx, WATER_LEVEL + 1.35, pz + 0.775);
          rail.rotation.y = Math.PI / 2;
          wb.group.add(rail);
        }
      }
    }
    wb.collider(px, WATER_LEVEL + 0.65, L.oceanZ + 10, 1.2, 0.08, 30);
    wb.surface("wood", 8, (x, z) => Math.abs(x - px) < 1.2 && z > L.oceanZ - 19 && z < L.oceanZ + 40);
    // Tied fishing skiff at pier end (overview shoreline boat fleck)
    {
      const bx = px + 3.2;
      const bz = L.oceanZ + 8;
      const hull = new THREE.Mesh(beveledBoxGeo(1.6, 0.55, 3.4, 0.08, 3), wb.mat(0xc46848, 0.75, { map: Textures.wood }));
      hull.position.set(bx, WATER_LEVEL + 0.15, bz);
      hull.castShadow = true;
      wb.group.add(hull);
      const gunwale = new THREE.Mesh(beveledBoxGeo(1.7, 0.12, 3.5, 0.03, 2), wb.mat(0xf0ebe2, 0.65));
      gunwale.position.set(bx, WATER_LEVEL + 0.42, bz);
      wb.group.add(gunwale);
      const mast = new THREE.Mesh(taperedPostGeo(2.8, 0.035, 0.05, 8), wb.mat(0xf0ebe2, 0.55));
      mast.position.set(bx, WATER_LEVEL + 1.6, bz - 0.4);
      wb.group.add(mast);
      const sail = new THREE.Mesh(new THREE.PlaneGeometry(1.4, 1.8), wb.mat(0xf4efe4, 0.7, { side: THREE.DoubleSide }));
      sail.position.set(bx + 0.35, WATER_LEVEL + 1.7, bz - 0.4);
      sail.rotation.y = 0.25;
      wb.group.add(sail);
      // Oar + coiled rope on the skiff thwart
      const oar = new THREE.Mesh(softRailGeo(2.2, 0.03, 6), wb.mat(0x6a4a32, 0.85));
      oar.position.set(bx - 0.55, WATER_LEVEL + 0.55, bz);
      oar.rotation.z = 0.15;
      oar.rotation.y = 0.2;
      wb.group.add(oar);
      const blade = new THREE.Mesh(beveledBoxGeo(0.18, 0.04, 0.45, 0.02, 2), wb.mat(0x8a6a48, 0.8, { map: Textures.wood }));
      blade.position.set(bx - 0.55, WATER_LEVEL + 0.55, bz + 1.15);
      blade.rotation.y = 0.2;
      wb.group.add(blade);
      const rope = new THREE.Mesh(new THREE.TorusGeometry(0.18, 0.04, 8, 14), wb.mat(0xc8b070, 0.75));
      rope.rotation.x = Math.PI / 2;
      rope.position.set(bx + 0.35, WATER_LEVEL + 0.55, bz + 0.6);
      wb.group.add(rope);
      // Bailer scoop + seat cushion in the skiff
      const bailer = new THREE.Mesh(new THREE.CylinderGeometry(0.1, 0.12, 0.12, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
      bailer.position.set(bx - 0.15, WATER_LEVEL + 0.52, bz - 0.85);
      bailer.rotation.z = 0.35;
      wb.group.add(bailer);
      const cushion = new THREE.Mesh(beveledBoxGeo(0.45, 0.08, 0.35, 0.02, 2), wb.mat(0xa85a38, 0.75));
      cushion.position.set(bx + 0.25, WATER_LEVEL + 0.5, bz + 0.15);
      cushion.rotation.y = 0.2;
      cushion.castShadow = true;
      wb.group.add(cushion);
      // Dock cleat + spare float by the skiff
      const cleat = new THREE.Mesh(beveledBoxGeo(0.22, 0.08, 0.12, 0.02, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      cleat.position.set(bx - 1.15, WATER_LEVEL + 0.72, bz - 0.2);
      cleat.castShadow = true;
      wb.group.add(cleat);
      const floaty = new THREE.Mesh(new THREE.SphereGeometry(0.14, 10, 8), wb.mat(0xc46848, 0.55));
      floaty.scale.set(1.0, 0.7, 1.2);
      floaty.position.set(bx + 0.85, WATER_LEVEL + 0.22, bz + 1.4);
      wb.group.add(floaty);
      // Bilge sponge + spare oarlock by the skiff
      const sponge = new THREE.Mesh(beveledBoxGeo(0.18, 0.06, 0.14, 0.015, 2), wb.mat(0xd8c878, 0.7));
      sponge.position.set(bx - 0.35, WATER_LEVEL + 0.52, bz + 0.55);
      sponge.rotation.y = 0.3;
      wb.group.add(sponge);
      const oarlock = new THREE.Mesh(new THREE.TorusGeometry(0.05, 0.012, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      oarlock.position.set(bx + 0.75, WATER_LEVEL + 0.5, bz - 0.55);
      wb.group.add(oarlock);
      // Thwart peg + spare painter line by the skiff
      const thwartPeg = new THREE.Mesh(softRailGeo(0.12, 0.015, 4), wb.mat(0x6a4a32, 0.85));
      thwartPeg.position.set(bx + 0.15, WATER_LEVEL + 0.55, bz - 0.25);
      thwartPeg.rotation.z = 0.35;
      wb.group.add(thwartPeg);
      const painter = new THREE.Mesh(new THREE.TorusGeometry(0.1, 0.015, 6, 12), wb.mat(0xc8b070, 0.75));
      painter.rotation.x = Math.PI / 2;
      painter.position.set(bx - 0.85, WATER_LEVEL + 0.55, bz + 0.85);
      wb.group.add(painter);
      // Hull caulk tin + spare thwart wedge by the skiff
      const caulkTin = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.08, 10), wb.mat(0xa85a38, 0.65));
      caulkTin.position.set(bx + 0.55, WATER_LEVEL + 0.55, bz + 0.65);
      wb.group.add(caulkTin);
      const thwartWedge = new THREE.Mesh(beveledBoxGeo(0.1, 0.05, 0.08, 0.01, 2), wb.mat(0x6a4a32, 0.85));
      thwartWedge.position.set(bx - 0.45, WATER_LEVEL + 0.55, bz - 0.55);
      thwartWedge.rotation.y = 0.3;
      wb.group.add(thwartWedge);
    }
    // Pier-end fishing rod + bait bucket
    {
      const fx = px - 0.9;
      const fz = L.oceanZ + 10.5;
      const fy = WATER_LEVEL + 0.72;
      const pole = new THREE.Mesh(taperedPostGeo(2.8, 0.015, 0.03, 6), wb.mat(0x6a4a32, 0.85));
      pole.position.set(fx, fy + 1.0, fz);
      pole.rotation.z = -0.55;
      pole.castShadow = true;
      wb.group.add(pole);
      const line = new THREE.Mesh(softRailGeo(1.6, 0.008, 4), wb.mat(0xd8d0c0, 0.6));
      line.position.set(fx - 0.55, fy + 1.55, fz);
      line.rotation.z = -0.9;
      wb.group.add(line);
      const bucket = new THREE.Mesh(new THREE.CylinderGeometry(0.18, 0.15, 0.28, 10), wb.mat(0x6aa8b0, 0.55));
      bucket.position.set(fx + 0.45, fy + 0.2, fz - 0.3);
      wb.group.add(bucket);
      const reel = new THREE.Mesh(new THREE.TorusGeometry(0.06, 0.02, 6, 12), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      reel.position.set(fx + 0.05, fy + 0.85, fz);
      reel.rotation.y = Math.PI / 2;
      wb.group.add(reel);
      // Tackle tray + spare float by the bait bucket
      const tray = new THREE.Mesh(beveledBoxGeo(0.4, 0.08, 0.28, 0.02, 2), wb.mat(0x8a6a48, 0.85, { map: Textures.wood }));
      tray.position.set(fx + 0.9, fy + 0.08, fz - 0.55);
      tray.castShadow = true;
      wb.group.add(tray);
      const float = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.05, 0.16, 8), wb.mat(0xc46848, 0.55));
      float.position.set(fx + 0.9, fy + 0.18, fz - 0.55);
      float.rotation.z = Math.PI / 2;
      wb.group.add(float);
      // Hook tin + sinker lead by the pier bait bucket
      const hookTin = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.08, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
      hookTin.position.set(fx + 0.55, fy + 0.1, fz - 0.75);
      wb.group.add(hookTin);
      const sinker = new THREE.Mesh(new THREE.SphereGeometry(0.05, 8, 6), wb.mat(0x5a5a60, 0.4, { metalness: 0.55 }));
      sinker.position.set(fx + 1.15, fy + 0.1, fz - 0.35);
      wb.group.add(sinker);
      // Leader spool + spare bobber by the pier bait bucket
      const leaderSpool = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.05, 0.08, 10), wb.mat(0x3a3a40, 0.55));
      leaderSpool.rotation.z = Math.PI / 2;
      leaderSpool.position.set(fx + 0.7, fy + 0.1, fz + 0.15);
      wb.group.add(leaderSpool);
      const bobber = new THREE.Mesh(new THREE.SphereGeometry(0.05, 8, 6), wb.mat(0xc46848, 0.55));
      bobber.position.set(fx + 1.05, fy + 0.12, fz - 0.15);
      wb.group.add(bobber);
      // Line clippers + spare rod tip by the pier bait bucket
      const lineClip = new THREE.Mesh(softRailGeo(0.16, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      lineClip.position.set(fx + 0.35, fy + 0.1, fz + 0.35);
      lineClip.rotation.z = 0.4;
      wb.group.add(lineClip);
      const rodTip = new THREE.Mesh(softRailGeo(0.22, 0.01, 4), wb.mat(0x6a4a32, 0.85));
      rodTip.position.set(fx + 0.95, fy + 0.15, fz + 0.25);
      rodTip.rotation.z = 0.5;
      wb.group.add(rodTip);
      // Bait knife sheath + spare pier cleat pin by the pier bait bucket
      const knifeSheath = new THREE.Mesh(beveledBoxGeo(0.12, 0.04, 0.06, 0.01, 2), wb.mat(0x6a5040, 0.85));
      knifeSheath.position.set(fx + 0.55, fy + 0.1, fz - 0.95);
      knifeSheath.rotation.y = 0.3;
      wb.group.add(knifeSheath);
      const cleatPin = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
      cleatPin.position.set(fx + 1.25, fy + 0.1, fz + 0.05);
      cleatPin.rotation.z = 0.4;
      wb.group.add(cleatPin);
    }
    // Pier mid: crab pots + life ring
    {
      const mx = px + 0.85;
      const mz = L.oceanZ + 2;
      const my = WATER_LEVEL + 0.72;
      for (let k = 0; k < 2; k++) {
        const pot = new THREE.Mesh(new THREE.CylinderGeometry(0.32, 0.28, 0.4, 12), wb.mat(0x6a7a68, 0.7));
        pot.position.set(mx, my + 0.22, mz + k * 0.75);
        pot.castShadow = true;
        wb.group.add(pot);
        const lid = new THREE.Mesh(new THREE.TorusGeometry(0.3, 0.03, 6, 14), wb.mat(0x4a5a48, 0.55));
        lid.rotation.x = Math.PI / 2;
        lid.position.set(mx, my + 0.42, mz + k * 0.75);
        wb.group.add(lid);
      }
      // Draped net + gaff hook by the crab pots
      const net = new THREE.Mesh(new THREE.PlaneGeometry(0.9, 0.7), wb.mat(0xc8b898, 0.75, { side: THREE.DoubleSide }));
      net.position.set(mx + 0.55, my + 0.55, mz + 0.4);
      net.rotation.y = -0.4;
      net.rotation.x = 0.25;
      wb.group.add(net);
      const gaff = new THREE.Mesh(softRailGeo(1.2, 0.02, 6), wb.mat(0x6a4a32, 0.85));
      gaff.position.set(mx - 0.5, my + 0.7, mz + 1.3);
      gaff.rotation.z = 0.5;
      wb.group.add(gaff);
      const hook = new THREE.Mesh(new THREE.TorusGeometry(0.08, 0.015, 6, 12, Math.PI * 1.2), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      hook.position.set(mx - 0.85, my + 0.35, mz + 1.3);
      hook.rotation.z = 0.8;
      wb.group.add(hook);
      const ring = new THREE.Mesh(new THREE.TorusGeometry(0.38, 0.08, 8, 18), wb.mat(0xc45a34, 0.55));
      ring.position.set(px - 1.15, my + 0.95, L.oceanZ + 4);
      ring.rotation.y = Math.PI / 2;
      wb.group.add(ring);
      const mount = new THREE.Mesh(beveledBoxGeo(0.12, 0.5, 0.08, 0.02, 2), wb.mat(0x6a4a32, 0.85));
      mount.position.set(px - 1.15, my + 0.95, L.oceanZ + 4);
      wb.group.add(mount);
      // Bait knife + fish basket by the crab pots
      const knife = new THREE.Mesh(softRailGeo(0.35, 0.015, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      knife.position.set(mx + 0.75, my + 0.12, mz + 1.2);
      knife.rotation.z = 0.4;
      wb.group.add(knife);
      const basket = new THREE.Mesh(new THREE.CylinderGeometry(0.28, 0.32, 0.3, 12), wb.mat(0xc4a060, 0.85));
      basket.position.set(mx - 0.9, my + 0.18, mz + 0.2);
      basket.castShadow = true;
      wb.group.add(basket);
      // Spare pot rope coil + bait scoop by the crab pots
      const potRope = new THREE.Mesh(new THREE.TorusGeometry(0.14, 0.03, 8, 14), wb.mat(0xc8b070, 0.75));
      potRope.rotation.x = Math.PI / 2;
      potRope.position.set(mx + 0.55, my + 0.1, mz + 1.45);
      wb.group.add(potRope);
      const baitScoop = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.1, 0.1, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.4 }));
      baitScoop.position.set(mx - 0.55, my + 0.1, mz - 0.25);
      baitScoop.rotation.z = 0.35;
      wb.group.add(baitScoop);
      // Life-ring spare rope + dock whistle by the crab pots
      const ringRope = new THREE.Mesh(new THREE.TorusGeometry(0.1, 0.02, 6, 12), wb.mat(0xc8b070, 0.75));
      ringRope.rotation.x = Math.PI / 2;
      ringRope.position.set(px - 1.15, my + 0.12, L.oceanZ + 4.35);
      wb.group.add(ringRope);
      const dockWhistle = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.04, 0.08, 8), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      dockWhistle.position.set(mx + 0.85, my + 0.1, mz + 0.55);
      dockWhistle.rotation.z = Math.PI / 2;
      wb.group.add(dockWhistle);
      // Pot buoy + spare net needle by the crab pots
      const potBuoy = new THREE.Mesh(new THREE.SphereGeometry(0.1, 10, 8), wb.mat(0xc8a848, 0.55));
      potBuoy.scale.set(1.0, 0.75, 1.0);
      potBuoy.position.set(mx - 0.25, my + 0.14, mz + 1.55);
      wb.group.add(potBuoy);
      const netNeedle = new THREE.Mesh(softRailGeo(0.18, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      netNeedle.position.set(mx + 0.95, my + 0.1, mz - 0.15);
      netNeedle.rotation.z = 0.45;
      wb.group.add(netNeedle);
      // Bait salt tin + spare pot latch by the crab pots
      const baitSalt = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.08, 10), wb.mat(0xa85a38, 0.65));
      baitSalt.position.set(mx + 0.45, my + 0.1, mz + 1.35);
      wb.group.add(baitSalt);
      const potLatch = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      potLatch.position.set(mx - 0.75, my + 0.35, mz + 0.85);
      potLatch.rotation.z = 0.4;
      wb.group.add(potLatch);
      // Pot scrub pad + spare dock cleat washer by the crab pots
      const potScrub = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
      potScrub.position.set(mx + 0.65, my + 0.1, mz + 0.85);
      potScrub.rotation.y = 0.3;
      wb.group.add(potScrub);
      const dockWasher = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      dockWasher.position.set(px - 1.15, my + 0.55, L.oceanZ + 3.75);
      wb.group.add(dockWasher);
      // Float paint tin + spare pot hinge by the crab pots
      const floatPaint = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.08, 10), wb.mat(0xc46848, 0.65));
      floatPaint.position.set(mx + 0.85, my + 0.1, mz + 1.55);
      wb.group.add(floatPaint);
      const potHinge = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      potHinge.position.set(mx - 0.45, my + 0.35, mz + 1.15);
      potHinge.rotation.z = 0.35;
      wb.group.add(potHinge);
      // Net mend needle + spare buoy collar by the crab pots
      const mendNeedle = new THREE.Mesh(softRailGeo(0.16, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      mendNeedle.position.set(mx + 0.35, my + 0.1, mz + 0.55);
      mendNeedle.rotation.z = 0.45;
      wb.group.add(mendNeedle);
      const buoyCollar = new THREE.Mesh(new THREE.TorusGeometry(0.05, 0.012, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      buoyCollar.position.set(mx - 0.15, my + 0.14, mz + 1.75);
      wb.group.add(buoyCollar);
      // Bait scoop cup + spare pot staple by the crab pots
      const baitScoopC = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.06, 10), wb.mat(0xa85a38, 0.65));
      baitScoopC.position.set(mx + 0.75, my + 0.1, mz + 1.25);
      wb.group.add(baitScoopC);
      const potStaple = new THREE.Mesh(softRailGeo(0.08, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      potStaple.position.set(mx - 0.55, my + 0.35, mz + 0.65);
      potStaple.rotation.z = 0.5;
      wb.group.add(potStaple);
      // Line coil scrap + spare float pin by the crab pots
      const lineCoilC = new THREE.Mesh(new THREE.TorusGeometry(0.06, 0.012, 6, 10), wb.mat(0xc8b070, 0.75));
      lineCoilC.rotation.x = Math.PI / 2;
      lineCoilC.position.set(mx + 0.55, my + 0.1, mz + 0.95);
      wb.group.add(lineCoilC);
      const floatPinC = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      floatPinC.position.set(mx - 0.35, my + 0.14, mz + 1.55);
      floatPinC.rotation.z = 0.4;
      wb.group.add(floatPinC);
      // Pot lid gasket + spare dock ring by the crab pots
      const potGasketC = new THREE.Mesh(new THREE.TorusGeometry(0.05, 0.01, 6, 10), wb.mat(0x3a3a40, 0.55));
      potGasketC.position.set(mx + 0.25, my + 0.1, mz + 1.45);
      wb.group.add(potGasketC);
      const dockRingC = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      dockRingC.position.set(mx - 0.65, my + 0.35, mz + 1.05);
      wb.group.add(dockRingC);
      // Bait chalk stub + spare pot washer by the crab pots
      const baitChalkC = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
      baitChalkC.position.set(mx + 0.65, my + 0.1, mz + 0.75);
      baitChalkC.rotation.z = 0.4;
      wb.group.add(baitChalkC);
      const potWasherC = new THREE.Mesh(new THREE.TorusGeometry(0.035, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      potWasherC.position.set(mx - 0.25, my + 0.35, mz + 1.35);
      wb.group.add(potWasherC);
      // Net grease dab + spare buoy washer by the crab pots
      const netGreaseC = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.05, 8), wb.mat(0x3a3a40, 0.55));
      netGreaseC.position.set(mx + 0.45, my + 0.1, mz + 1.55);
      wb.group.add(netGreaseC);
      const buoyWasherC = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      buoyWasherC.position.set(mx - 0.45, my + 0.14, mz + 0.85);
      wb.group.add(buoyWasherC);
      // Claw shell shard + bait tin lid by the crab pots
      const clawShellC = new THREE.Mesh(new THREE.SphereGeometry(0.05, 8, 6, 0, Math.PI * 2, 0, Math.PI / 2), wb.mat(0xc86850, 0.55));
      clawShellC.scale.set(1.2, 0.5, 0.8);
      clawShellC.position.set(mx + 0.25, my + 0.08, mz + 1.25);
      wb.group.add(clawShellC);
      const baitTinC = new THREE.Mesh(new THREE.CylinderGeometry(0.045, 0.05, 0.04, 8), wb.mat(0x4a6a58, 0.5, { metalness: 0.4 }));
      baitTinC.position.set(mx - 0.25, my + 0.12, mz + 1.05);
      wb.group.add(baitTinC);
      // Rope coil end + float scrap by the crab pots
      const ropeCoilC = new THREE.Mesh(new THREE.TorusGeometry(0.045, 0.012, 6, 10), wb.mat(0xd8c848, 0.55));
      ropeCoilC.position.set(mx + 0.55, my + 0.1, mz + 0.95);
      wb.group.add(ropeCoilC);
      const floatScrapC = new THREE.Mesh(beveledBoxGeo(0.1, 0.04, 0.08, 0.01, 2), wb.mat(0xe05040, 0.55));
      floatScrapC.position.set(mx - 0.55, my + 0.1, mz + 1.35);
      floatScrapC.rotation.y = 0.4;
      wb.group.add(floatScrapC);
      // Pot tag + mussel shell by the crab pots
      const potTagC = new THREE.Mesh(beveledBoxGeo(0.08, 0.02, 0.05, 0.005, 2), wb.mat(0xf4efe4, 0.7));
      potTagC.position.set(mx + 0.35, my + 0.35, mz + 1.15);
      potTagC.rotation.y = 0.35;
      wb.group.add(potTagC);
      const musselShellC = new THREE.Mesh(new THREE.SphereGeometry(0.045, 8, 6, 0, Math.PI * 2, 0, Math.PI / 2), wb.mat(0x3a4a58, 0.55));
      musselShellC.scale.set(1.1, 0.4, 0.8);
      musselShellC.position.set(mx - 0.35, my + 0.08, mz + 0.75);
      wb.group.add(musselShellC);
      // Lobster buoy chip + net needle by the crab pots
      const buoyChipC = new THREE.Mesh(beveledBoxGeo(0.1, 0.04, 0.08, 0.015, 2), wb.mat(0xe87830, 0.55));
      buoyChipC.position.set(mx + 0.15, my + 0.1, mz + 1.45);
      buoyChipC.rotation.y = 0.3;
      wb.group.add(buoyChipC);
      const netNeedleC = new THREE.Mesh(softRailGeo(0.12, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      netNeedleC.position.set(mx - 0.15, my + 0.12, mz + 0.55);
      netNeedleC.rotation.z = 0.55;
      wb.group.add(netNeedleC);
      // Trap hinge + bait hook by the crab pots
      const trapHingeC = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x4a5058, 0.45, { metalness: 0.55 }));
      trapHingeC.position.set(mx + 0.45, my + 0.35, mz + 0.85);
      trapHingeC.rotation.z = 0.4;
      wb.group.add(trapHingeC);
      const baitHookC = new THREE.Mesh(new THREE.TorusGeometry(0.03, 0.008, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      baitHookC.position.set(mx - 0.45, my + 0.1, mz + 1.15);
      wb.group.add(baitHookC);
      // Pot-door latch + crab claw by the crab pots
      const potLatchC = new THREE.Mesh(softRailGeo(0.08, 0.012, 4), wb.mat(0x4a5058, 0.45, { metalness: 0.55 }));
      potLatchC.position.set(mx + 0.65, my + 0.35, mz + 1.25);
      potLatchC.rotation.z = 0.35;
      wb.group.add(potLatchC);
      const crabClawC = new THREE.Mesh(softRailGeo(0.1, 0.015, 4), wb.mat(0xc85040, 0.7));
      crabClawC.position.set(mx - 0.25, my + 0.35, mz + 0.65);
      crabClawC.rotation.z = 0.55;
      wb.group.add(crabClawC);
      // Kelp tie + bait jar by the crab pots
      const kelpTieC = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x1e6a48, 0.72));
      kelpTieC.position.set(mx + 0.35, my + 0.1, mz + 1.45);
      kelpTieC.rotation.z = 0.4;
      wb.group.add(kelpTieC);
      const baitJarC = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.045, 0.06, 8), wb.mat(0x4a6a58, 0.5, { metalness: 0.35 }));
      baitJarC.position.set(mx - 0.55, my + 0.1, mz + 0.85);
      wb.group.add(baitJarC);
      // Rope splicer + pot float by the crab pots
      const ropeSplicerC = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      ropeSplicerC.position.set(mx + 0.55, my + 0.35, mz + 0.95);
      ropeSplicerC.rotation.z = 0.45;
      wb.group.add(ropeSplicerC);
      const potFloatC = new THREE.Mesh(new THREE.SphereGeometry(0.04, 8, 6), wb.mat(0xe87830, 0.55));
      potFloatC.position.set(mx - 0.35, my + 0.1, mz + 1.35);
      wb.group.add(potFloatC);
      // Float line + crab tag by the crab pots
      const floatLineC = new THREE.Mesh(softRailGeo(0.12, 0.01, 4), wb.mat(0xd8c848, 0.7));
      floatLineC.position.set(mx + 0.25, my + 0.1, mz + 0.75);
      floatLineC.rotation.z = 0.5;
      wb.group.add(floatLineC);
      const crabTagC = new THREE.Mesh(beveledBoxGeo(0.08, 0.02, 0.05, 0.005, 2), wb.mat(0xe8dcc0, 0.7));
      crabTagC.position.set(mx - 0.65, my + 0.35, mz + 1.15);
      crabTagC.rotation.y = 0.35;
      wb.group.add(crabTagC);
      // Crab gauge + line cleat by the crab pots
      const crabGaugeC = new THREE.Mesh(beveledBoxGeo(0.09, 0.02, 0.05, 0.005, 2), wb.mat(0x6a7080, 0.45, { metalness: 0.4 }));
      crabGaugeC.position.set(mx + 0.45, my + 0.1, mz + 1.15);
      crabGaugeC.rotation.y = 0.3;
      wb.group.add(crabGaugeC);
      const lineCleatC = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.05, 0.01, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      lineCleatC.position.set(mx - 0.15, my + 0.35, mz + 1.45);
      lineCleatC.rotation.y = 0.4;
      wb.group.add(lineCleatC);
      // Crab bait tin + pot label by the crab pots
      const crabBaitC = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.035, 0.06, 8), wb.mat(0x4a7a88, 0.5, { metalness: 0.3 }));
      crabBaitC.position.set(mx + 0.75, my + 0.12, mz + 0.85);
      wb.group.add(crabBaitC);
      const potLabelC = new THREE.Mesh(beveledBoxGeo(0.07, 0.02, 0.04, 0.008, 2), wb.mat(0xe87830, 0.6));
      potLabelC.position.set(mx + 0.15, my + 0.35, mz + 1.65);
      potLabelC.rotation.y = -0.3;
      wb.group.add(potLabelC);
      // Float buoy + mesh patch by the crab pots
      const floatBuoyC = new THREE.Mesh(new THREE.SphereGeometry(0.04, 8, 6), wb.mat(0xe87830, 0.55));
      floatBuoyC.position.set(mx + 0.95, my + 0.12, mz + 1.25);
      wb.group.add(floatBuoyC);
      const meshPatchC = new THREE.Mesh(beveledBoxGeo(0.1, 0.015, 0.08, 0.005, 2), wb.mat(0x6a7080, 0.55));
      meshPatchC.position.set(mx - 0.25, my + 0.12, mz + 1.55);
      meshPatchC.rotation.y = 0.35;
      wb.group.add(meshPatchC);
    }
    for (let k = 0; k < 14; k++) {
      const x = b.x - 34 + k * 5.2 + Math.sin(k) * 2.2;
      const z = b.z + 3 + Math.cos(k * 1.7) * 3.2 + (k % 3) * 1.2;
      const shell = new THREE.Mesh(new THREE.SphereGeometry(0.12, 8, 6, 0, Math.PI * 2, 0, Math.PI / 2), wb.mat([0xe8d8c8, 0xfff0d8, 0xe0f0ff][k % 3]!, 0.5));
      shell.scale.set(1, 0.6, 1.2);
      shell.position.set(x, heightAt(x, z) + 0.02, z);
      wb.group.add(shell);
      const id = `shell_${k}`;
      resources.push({ id, res: "shell", x, z, mesh: shell });
      wb.interact({ id, kind: "resource", x, z, y: heightAt(x, z) + 0.3, r: 1.3, label: "Pick up seashell", data: { node: id } });
    }
    // Beach props only — no on-map region name
  }

  // ---------- forest resources ----------
  {
    const fr = L.forest;
    const rng = mulberry(7);
    // Soft moss/leaf litter pads under the canopy (reads lush, not bare dirt)
    const moss = new THREE.MeshStandardMaterial({ color: 0x4a6a40, roughness: 0.98, map: cloneTex(Textures.leaf, 4, 4) });
    // Soft trail collar from the road approach into the grove — denser toward world-map-render
    wb.groundDisc(fr.x, fr.z + fr.r * 0.7, 20713374, dirtSoft, 0.044, 55235680);
    wb.groundDisc(fr.x, fr.z + fr.r * 0.55, 156, dirtSoft, 0.046, 632);
    wb.groundDisc(fr.x + 4, fr.z + fr.r * 0.42, 155, dirtSoft, 0.045, 620);
    wb.groundDisc(fr.x - 3, fr.z + fr.r * 0.48, 154, dirtSoft, 0.045, 624);
    for (let k = 0; k < 8; k++) {
      const tx = fr.x - 6 + k * 1.8;
      const tz = fr.z + fr.r * 0.6 - k * 1.9;
      const ty = heightAt(tx, tz);
      const post = new THREE.Mesh(taperedPostGeo(1.4, 0.05, 0.07, 8), wb.mat(0x6a4a32, 0.9, { map: Textures.wood }));
      post.position.set(tx, ty + 0.7, tz);
      post.castShadow = true;
      wb.group.add(post);
      const blaze = new THREE.Mesh(beveledBoxGeo(0.18, 0.28, 0.04, 0.02, 2), wb.mat(0xe8dcc0, 0.6));
      blaze.position.set(tx, ty + 1.15, tz + 0.06);
      wb.group.add(blaze);
      // Trail birdhouse on the middle blaze post
      if (k === 2) {
        const house = new THREE.Mesh(beveledBoxGeo(0.28, 0.28, 0.28, 0.03, 2), wb.mat(0xa85a38, 0.8, { map: Textures.wood }));
        house.position.set(tx, ty + 1.55, tz);
        house.castShadow = true;
        wb.group.add(house);
        const roof = new THREE.Mesh(new THREE.ConeGeometry(0.22, 0.18, 4), wb.mat(0x6a4a32, 0.85));
        roof.position.set(tx, ty + 1.78, tz);
        roof.rotation.y = Math.PI / 4;
        wb.group.add(roof);
        const hole = new THREE.Mesh(new THREE.CircleGeometry(0.05, 10), wb.mat(0x2a2018, 0.9));
        hole.position.set(tx, ty + 1.55, tz + 0.15);
        wb.group.add(hole);
        // Nest scrap + perch peg under the trail birdhouse
        const scrap = new THREE.Mesh(new THREE.IcosahedronGeometry(0.06, 0), wb.mat(0xd8c878, 0.9));
        scrap.scale.set(1.2, 0.4, 0.9);
        scrap.position.set(tx + 0.2, ty + 1.35, tz + 0.1);
        wb.group.add(scrap);
        const peg = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x6a4a32, 0.85));
        peg.position.set(tx, ty + 1.42, tz + 0.2);
        peg.rotation.z = Math.PI / 2;
        wb.group.add(peg);
        // Seed crumb + spare roof peg under the trail birdhouse
        const crumb = new THREE.Mesh(new THREE.SphereGeometry(0.025, 6, 4), wb.mat(0xd8c878, 0.7));
        crumb.position.set(tx - 0.15, ty + 1.35, tz + 0.12);
        wb.group.add(crumb);
        const roofPeg = new THREE.Mesh(softRailGeo(0.1, 0.01, 4), wb.mat(0x6a4a32, 0.85));
        roofPeg.position.set(tx + 0.12, ty + 1.7, tz);
        roofPeg.rotation.z = 0.5;
        wb.group.add(roofPeg);
        // Suet crumb + spare entry plug under the trail birdhouse
        const suet = new THREE.Mesh(new THREE.SphereGeometry(0.03, 6, 4), wb.mat(0xe8dcc0, 0.7));
        suet.position.set(tx + 0.08, ty + 1.35, tz + 0.18);
        wb.group.add(suet);
        const entryPlug = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.04, 0.05, 8), wb.mat(0x6a4a32, 0.85));
        entryPlug.position.set(tx - 0.2, ty + 1.55, tz + 0.05);
        wb.group.add(entryPlug);
        // Nest moss tuft + spare hinge pin under the trail birdhouse
        const moss = new THREE.Mesh(new THREE.SphereGeometry(0.04, 6, 4), wb.mat(0x5aaa4a, 0.75));
        moss.position.set(tx - 0.1, ty + 1.32, tz + 0.2);
        wb.group.add(moss);
        const hingePin = new THREE.Mesh(softRailGeo(0.1, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
        hingePin.position.set(tx + 0.22, ty + 1.48, tz + 0.08);
        hingePin.rotation.z = 0.5;
        wb.group.add(hingePin);
      }
    }
    // Stone cairn at the trail fork
    {
      const cx = fr.x + 2;
      const cz = fr.z + fr.r * 0.62;
      const cy = heightAt(cx, cz);
      for (let k = 0; k < 4; k++) {
        const rock = new THREE.Mesh(new THREE.DodecahedronGeometry(0.22 - k * 0.03, 0.0), wb.mat(0xa09888, 0.92, { map: Textures.stone }));
        rock.position.set(cx + (k % 2) * 0.08, cy + 0.12 + k * 0.18, cz);
        rock.rotation.y = k;
        rock.castShadow = true;
        wb.group.add(rock);
      }
      // Daypack + walking stick left at the fork
      const pack = new THREE.Mesh(beveledBoxGeo(0.4, 0.5, 0.28, 0.04, 2), wb.mat(0x6a5840, 0.75));
      pack.position.set(cx + 0.85, cy + 0.28, cz + 0.4);
      pack.rotation.y = 0.35;
      pack.castShadow = true;
      wb.group.add(pack);
      const strap = new THREE.Mesh(softRailGeo(0.45, 0.015, 6), wb.mat(0x4a3a28, 0.7));
      strap.position.set(cx + 0.85, cy + 0.48, cz + 0.28);
      strap.rotation.z = 0.9;
      wb.group.add(strap);
      const stick = new THREE.Mesh(taperedPostGeo(1.5, 0.02, 0.035, 6), wb.mat(0x6a4a32, 0.85));
      stick.position.set(cx + 1.25, cy + 0.75, cz + 0.15);
      stick.rotation.z = 0.2;
      wb.group.add(stick);
      // Canteen + folded trail map at the forest fork
      const canteen = new THREE.Mesh(new THREE.CylinderGeometry(0.09, 0.1, 0.22, 10), wb.mat(0x6a7a68, 0.55));
      canteen.position.set(cx + 0.45, cy + 0.14, cz + 0.85);
      canteen.castShadow = true;
      wb.group.add(canteen);
      const map = new THREE.Mesh(beveledBoxGeo(0.28, 0.03, 0.35, 0.01, 2), wb.mat(0xe8dcc0, 0.75));
      map.position.set(cx + 0.7, cy + 0.06, cz + 0.95);
      map.rotation.y = 0.4;
      wb.group.add(map);
      // Trail whistle + snack tin at the forest fork
      const whistle = new THREE.Mesh(new THREE.CylinderGeometry(0.035, 0.04, 0.1, 8), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      whistle.position.set(cx + 1.05, cy + 0.55, cz + 0.35);
      whistle.rotation.z = Math.PI / 2;
      wb.group.add(whistle);
      const snack = new THREE.Mesh(beveledBoxGeo(0.16, 0.08, 0.12, 0.015, 2), wb.mat(0xc46848, 0.65));
      snack.position.set(cx + 0.55, cy + 0.55, cz + 0.25);
      snack.castShadow = true;
      wb.group.add(snack);
      // Flint tin + spare boot lace at the forest fork
      const flint = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.06, 10), wb.mat(0x3a3a40, 0.5, { metalness: 0.35 }));
      flint.position.set(cx + 1.15, cy + 0.08, cz + 0.7);
      wb.group.add(flint);
      const lace = new THREE.Mesh(new THREE.TorusGeometry(0.08, 0.015, 6, 12), wb.mat(0xc8b070, 0.75));
      lace.rotation.x = Math.PI / 2;
      lace.position.set(cx + 0.25, cy + 0.08, cz + 0.55);
      wb.group.add(lace);
      // Blaze paint tin + spare trail marker by the forest fork
      const blazeTin = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.08, 0.1, 10), wb.mat(0xc46848, 0.65));
      blazeTin.position.set(cx + 0.95, cy + 0.1, cz + 0.95);
      blazeTin.castShadow = true;
      wb.group.add(blazeTin);
      const marker = new THREE.Mesh(beveledBoxGeo(0.12, 0.16, 0.03, 0.01, 2), wb.mat(0xf4efe4, 0.7));
      marker.position.set(cx + 1.35, cy + 0.55, cz + 0.55);
      marker.rotation.y = 0.3;
      wb.group.add(marker);
      // Brush rinse cup + spare blaze nail by the forest fork
      const rinseCup = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.08, 10), wb.mat(0x8a9aa8, 0.45, { metalness: 0.3 }));
      rinseCup.position.set(cx + 0.55, cy + 0.1, cz + 1.25);
      wb.group.add(rinseCup);
      const blazeNail = new THREE.Mesh(softRailGeo(0.1, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      blazeNail.position.set(cx + 1.15, cy + 0.55, cz + 0.35);
      blazeNail.rotation.z = 0.4;
      wb.group.add(blazeNail);
      // Trail map scrap + spare cairn wedge by the forest fork
      const mapScrap = new THREE.Mesh(beveledBoxGeo(0.16, 0.02, 0.12, 0.005, 2), wb.mat(0xe8dcc0, 0.7));
      mapScrap.position.set(cx + 0.35, cy + 0.1, cz + 0.85);
      mapScrap.rotation.y = 0.35;
      wb.group.add(mapScrap);
      const cairnWedge = new THREE.Mesh(beveledBoxGeo(0.1, 0.06, 0.08, 0.01, 2), wb.mat(0xa09888, 0.85));
      cairnWedge.position.set(cx - 0.45, cy + 0.1, cz + 0.65);
      cairnWedge.rotation.y = 0.25;
      wb.group.add(cairnWedge);
    }
    for (let k = 0; k < 170; k++) {
      const a = rng() * Math.PI * 2;
      const r = 2.5 + rng() * (fr.r - 3);
      const x = fr.x + Math.cos(a) * r;
      const z = fr.z + Math.sin(a) * r;
      wb.groundDisc(x, z, 3.0 + rng() * 3.2, moss, 0.04, 34);
    }
    // Low fern clumps for understory silhouette — denser toward world-map-render
    for (let k = 0; k < 300; k++) {
      const a = rng() * Math.PI * 2;
      const r = 5 + rng() * (fr.r - 5);
      const x = fr.x + Math.cos(a) * r;
      const z = fr.z + Math.sin(a) * r;
      const y = heightAt(x, z);
      const fern = new THREE.Mesh(new THREE.SphereGeometry(0.55 + rng() * 0.35, 10, 8), wb.mat(0x3a6a48, 0.9, { map: Textures.leaf }));
      fern.scale.set(1.3, 0.45 + rng() * 0.25, 1.2);
      fern.position.set(x, y + 0.2, z);
      fern.castShadow = true;
      wb.group.add(fern);
    }
    for (let k = 0; k < 20; k++) {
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
    for (let k = 0; k < 18; k++) {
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
      // Cream / gold / rust blooms — no pink / lilac
      const bloom = new THREE.Mesh(new THREE.SphereGeometry(0.07, 6, 5), wb.mat([0xe8dcc0, 0xd8b858, 0xc46848][k % 3]!, 0.55));
      bloom.position.y = 0.42;
      herb.add(bloom);
      herb.position.set(x, heightAt(x, z), z);
      wb.group.add(herb);
      const id = `herb_${k}`;
      resources.push({ id, res: "herb", x, z, mesh: herb });
      wb.interact({ id, kind: "resource", x, z, y: heightAt(x, z) + 0.4, r: 1.4, label: "Pick wild herbs", data: { node: id } });
    }
    for (let k = 0; k < 10; k++) {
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

  // ---------- caves (one mouth — organic rock shell, not Minecraft slabs) ----------
  {
    const c = L.caves;
    const rock = new THREE.MeshStandardMaterial({ color: 0x8a847c, roughness: 0.95, map: cloneTex(Textures.stone, 3, 2), side: THREE.DoubleSide });
    const moss = new THREE.MeshStandardMaterial({ color: 0x5a6a48, roughness: 0.98, map: cloneTex(Textures.stone, 2, 2) });
    // tunnel (east into the cliff): walls + ceiling of rock
    // Compact mouth — Steve: cave must not dominate (soften vs prior arch)
    const tx0 = c.x - 3;
    const tx1 = c.x + 10;
    const halfW = 2.2;
    const y0 = heightAt(c.x, c.z);
    for (const s of [-1, 1]) {
      const w = new THREE.Mesh(new THREE.BoxGeometry(tx1 - tx0, 3.6, 1.2), rock);
      w.position.set((tx0 + tx1) / 2, y0 + 1.8, c.z + s * (halfW + 0.6));
      w.castShadow = true;
      w.visible = false; // structural only — clad with organic rock below
      wb.group.add(w);
      wb.collider((tx0 + tx1) / 2, y0 + 1.8, c.z + s * (halfW + 0.6), (tx1 - tx0) / 2, 1.8, 0.6);
    }
    const ceil = new THREE.Mesh(new THREE.BoxGeometry(tx1 - tx0, 1.1, halfW * 2 + 2.2), rock);
    ceil.position.set((tx0 + tx1) / 2, y0 + 3.9, c.z);
    ceil.castShadow = true;
    ceil.visible = false;
    wb.group.add(ceil);
    wb.collider((tx0 + tx1) / 2, y0 + 3.9, c.z, (tx1 - tx0) / 2, 0.55, halfW + 1.1);
    const back = new THREE.Mesh(new THREE.BoxGeometry(1.2, 3.6, halfW * 2 + 2.2), rock);
    back.position.set(tx1 + 0.6, y0 + 1.8, c.z);
    back.visible = false;
    wb.group.add(back);
    wb.collider(tx1 + 0.6, y0 + 1.8, c.z, 0.6, 1.8, halfW + 1.1);
    // Soft dirt apron leading into the mouth — denser toward world-map-render
    wb.groundDisc(c.x - 5, c.z, 25, dirtSoft, 0.05, 84);
    wb.groundDisc(c.x - 9, c.z, 16.5, dirtSoft, 0.048, 76);
    wb.groundDisc(c.x - 12, c.z, 11.5, dirtSoft, 0.046, 68);
    wb.groundDisc(c.x - 15, c.z, 8.0, dirtSoft, 0.045, 60);
    wb.groundDisc(c.x - 18, c.z, 6.5, dirtSoft, 0.044, 52);
    // Trail lantern + supply crate + fallen log on the apron (far-north mouth detail)
    {
      const lx = c.x - 9.5;
      const lz = c.z + 3.2;
      const ly = heightAt(lx, lz);
      const post = new THREE.Mesh(taperedPostGeo(2.6, 0.05, 0.08, 8), wb.mat(0x6a4a32, 0.9, { map: Textures.wood }));
      post.position.set(lx, ly + 1.3, lz);
      post.castShadow = true;
      wb.group.add(post);
      const lamp = new THREE.Mesh(
        new THREE.SphereGeometry(0.14, 10, 8),
        new THREE.MeshStandardMaterial({ color: 0xfff0c8, emissive: 0xffc878, emissiveIntensity: 0.75 }),
      );
      lamp.position.set(lx, ly + 2.75, lz);
      wb.group.add(lamp);
      const crate = new THREE.Mesh(beveledBoxGeo(0.85, 0.55, 0.7, 0.04, 2), wb.mat(0x8a6a48, 0.85, { map: Textures.wood }));
      crate.position.set(c.x - 8.2, heightAt(c.x - 8.2, c.z - 2.8) + 0.28, c.z - 2.8);
      crate.rotation.y = 0.35;
      crate.castShadow = true;
      wb.group.add(crate);
      const log = new THREE.Mesh(new THREE.CylinderGeometry(0.22, 0.26, 2.4, 10), wb.mat(0x5a4030, 0.92, { map: Textures.wood }));
      log.rotation.z = Math.PI / 2;
      log.rotation.y = 0.4;
      log.position.set(c.x - 11.5, heightAt(c.x - 11.5, c.z - 1.2) + 0.22, c.z - 1.2);
      log.castShadow = true;
      wb.group.add(log);
    }
    // Stone floor pad just inside the mouth
    {
      const floor = new THREE.Mesh(
        new THREE.CircleGeometry(halfW + 0.8, 28),
        new THREE.MeshStandardMaterial({ color: 0x7a746c, roughness: 0.96, map: cloneTex(Textures.stone, 3, 3) }),
      );
      floor.rotation.x = -Math.PI / 2;
      floor.position.set(c.x - 1.5, y0 + 0.06, c.z);
      floor.receiveShadow = true;
      wb.group.add(floor);
    }
    // Mouth ferns / moss tufts — denser cave-lip greenery toward world-map-render
    for (let k = 0; k < 224; k++) {
      const a = (k / 224) * Math.PI - Math.PI / 2;
      const fx = c.x - 4.5 + Math.cos(a) * 1.2;
      const fz = c.z + Math.sin(a) * (halfW + 1.8);
      const fy = heightAt(fx, fz);
      const fern = new THREE.Mesh(new THREE.SphereGeometry(0.45 + (k % 3) * 0.1, 10, 8), moss);
      fern.scale.set(1.3, 0.45, 1.15);
      fern.position.set(fx, fy + 0.2, fz);
      fern.castShadow = true;
      wb.group.add(fern);
    }
    // Compact rock cladding — soft mouth, not a hillside landmark
    for (let k = 0; k < 78; k++) {
      const t = k / 60;
      const along = tx0 + t * (tx1 - tx0 + 1.2);
      const side = k % 2 ? 1 : -1;
      const s = 0.7 + (k % 4) * 0.22 + (k % 3) * 0.1;
      const b = new THREE.Mesh(new THREE.DodecahedronGeometry(s, 1), k % 3 === 0 ? moss : rock);
      const oz = side * (halfW + 0.3 + (k % 3) * 0.35);
      b.position.set(along, heightAt(along, c.z + oz) + s * 0.5, c.z + oz);
      b.rotation.set(k * 0.4, k * 0.7, k * 0.2);
      b.castShadow = true;
      wb.group.add(b);
    }
    // Smaller mouth boulders — soft silhouette
    for (const [ox, oz, s] of [[-4.0, -3.0, 1.6], [-4.2, 3.1, 1.55], [-2.8, -0.15, 1.2], [-1.8, -4.6, 1.1], [-1.9, 4.7, 1.15], [-4.8, 0.5, 1.35], [-5.4, -1.8, 1.25], [-5.2, 2.2, 1.3]] as [number, number, number][]) {
      const b = new THREE.Mesh(new THREE.DodecahedronGeometry(s, 1), Math.abs(oz) > 3.5 ? moss : rock);
      b.position.set(c.x + ox, heightAt(c.x + ox, c.z + oz) + s * 0.5, c.z + oz);
      b.rotation.set(ox * 0.1, oz * 0.15, s);
      b.castShadow = true;
      wb.group.add(b);
    }
    // stalactites (scaled to compact mouth)
    for (let k = 0; k < 7; k++) {
      const st = new THREE.Mesh(new THREE.ConeGeometry(0.16, 0.85, 6), rock);
      st.rotation.x = Math.PI;
      st.position.set(tx0 + 1.6 + k * 1.35, heightAt(c.x, c.z) + 3.2, c.z + Math.sin(k * 2.1) * 1.4);
      wb.group.add(st);
    }
    // Soft moss carpet just inside the mouth
    {
      const mossPad = new THREE.Mesh(
        new THREE.CircleGeometry(halfW + 0.4, 24),
        new THREE.MeshStandardMaterial({ color: 0x4a5a3a, roughness: 0.98, map: cloneTex(Textures.grass, 2, 2) }),
      );
      mossPad.rotation.x = -Math.PI / 2;
      mossPad.position.set(c.x - 0.5, y0 + 0.04, c.z);
      mossPad.receiveShadow = true;
      wb.group.add(mossPad);
    }
    // Approach lantern + rope coil (lip props only — keep mouth compact)
    {
      const lx = c.x - 6.2;
      const lz = c.z + halfW + 1.1;
      const ly = heightAt(lx, lz);
      const post = new THREE.Mesh(taperedPostGeo(1.8, 0.05, 0.07, 8), wb.mat(0x6a4a32, 0.9, { map: Textures.wood }));
      post.position.set(lx, ly + 0.9, lz);
      post.castShadow = true;
      wb.group.add(post);
      const lamp = new THREE.Mesh(
        new THREE.SphereGeometry(0.14, 10, 8),
        new THREE.MeshStandardMaterial({ color: 0xfff0c8, emissive: 0xffc878, emissiveIntensity: 0.65 }),
      );
      lamp.position.set(lx, ly + 1.85, lz);
      wb.group.add(lamp);
      const coil = new THREE.Mesh(new THREE.TorusGeometry(0.28, 0.06, 8, 16), wb.mat(0x8a6a48, 0.8));
      coil.rotation.x = Math.PI / 2;
      coil.position.set(lx + 0.55, ly + 0.08, lz - 0.35);
      coil.castShadow = true;
      wb.group.add(coil);
      // Explorer satchel + short pick at the lip (keep mouth compact)
      const satchel = new THREE.Mesh(beveledBoxGeo(0.4, 0.35, 0.25, 0.03, 2), wb.mat(0x6a5040, 0.75));
      satchel.position.set(lx - 0.6, ly + 0.2, lz - 0.5);
      satchel.rotation.y = 0.35;
      satchel.castShadow = true;
      wb.group.add(satchel);
      const strap = new THREE.Mesh(softRailGeo(0.4, 0.015, 6), wb.mat(0x4a3a28, 0.7));
      strap.position.set(lx - 0.6, ly + 0.4, lz - 0.6);
      strap.rotation.z = 0.9;
      wb.group.add(strap);
      const pick = new THREE.Mesh(softRailGeo(0.9, 0.025, 6), wb.mat(0x6a4a32, 0.85));
      pick.position.set(lx + 0.9, ly + 0.55, lz + 0.2);
      pick.rotation.z = 0.55;
      wb.group.add(pick);
      const head = new THREE.Mesh(beveledBoxGeo(0.28, 0.1, 0.16, 0.02, 2), wb.mat(0x5a5a60, 0.4, { metalness: 0.65 }));
      head.position.set(lx + 1.2, ly + 0.35, lz + 0.2);
      wb.group.add(head);
      // Canteen + rolled map tube by the satchel (lip only — mouth stays compact)
      const canteen = new THREE.Mesh(new THREE.CylinderGeometry(0.09, 0.1, 0.22, 10), wb.mat(0x6a7a68, 0.55));
      canteen.position.set(lx - 0.95, ly + 0.14, lz - 0.2);
      canteen.castShadow = true;
      wb.group.add(canteen);
      const tube = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.05, 0.45, 8), wb.mat(0xc8b070, 0.75));
      tube.rotation.z = Math.PI / 2;
      tube.position.set(lx - 0.35, ly + 0.1, lz - 0.85);
      wb.group.add(tube);
      // Lip lantern + chalk stub (keep mouth compact)
      const lantern = new THREE.Mesh(beveledBoxGeo(0.14, 0.2, 0.14, 0.02, 2), wb.mat(0x5a5a60, 0.45, { metalness: 0.4 }));
      lantern.position.set(lx + 0.55, ly + 0.18, lz - 0.65);
      lantern.castShadow = true;
      wb.group.add(lantern);
      const glow = new THREE.Mesh(
        new THREE.SphereGeometry(0.05, 8, 6),
        new THREE.MeshStandardMaterial({ color: 0xf0d080, emissive: 0xe8a040, emissiveIntensity: 0.35, roughness: 0.4 }),
      );
      glow.position.set(lx + 0.55, ly + 0.26, lz - 0.65);
      wb.group.add(glow);
      const chalk = new THREE.Mesh(softRailGeo(0.12, 0.015, 4), wb.mat(0xf4efe4, 0.7));
      chalk.position.set(lx - 0.15, ly + 0.12, lz - 0.55);
      chalk.rotation.z = 0.5;
      wb.group.add(chalk);
      // Match tin + spare wick by the cave lip lantern
      const matches = new THREE.Mesh(beveledBoxGeo(0.1, 0.05, 0.08, 0.01, 2), wb.mat(0xc46848, 0.65));
      matches.position.set(lx + 0.75, ly + 0.08, lz - 0.45);
      matches.rotation.y = 0.3;
      wb.group.add(matches);
      const wick = new THREE.Mesh(softRailGeo(0.14, 0.01, 4), wb.mat(0xf4efe4, 0.7));
      wick.position.set(lx + 0.35, ly + 0.1, lz - 0.85);
      wick.rotation.z = 0.4;
      wb.group.add(wick);
      // Flint scrap + spare boot lace by the cave lip (keep mouth compact)
      const flint = new THREE.Mesh(new THREE.DodecahedronGeometry(0.05, 0), wb.mat(0x6a6a70, 0.55));
      flint.position.set(lx + 0.15, ly + 0.08, lz - 0.95);
      wb.group.add(flint);
      const lace = new THREE.Mesh(softRailGeo(0.22, 0.01, 4), wb.mat(0x4a3a28, 0.7));
      lace.position.set(lx - 0.75, ly + 0.1, lz - 0.55);
      lace.rotation.z = 0.55;
      wb.group.add(lace);
      // Glow chalk + spare pack strap by the cave lip
      const glowChalk = new THREE.Mesh(softRailGeo(0.1, 0.015, 4), wb.mat(0x8affd8, 0.55));
      glowChalk.position.set(lx - 0.35, ly + 0.1, lz - 0.95);
      glowChalk.rotation.z = 0.4;
      wb.group.add(glowChalk);
      const packStrap = new THREE.Mesh(new THREE.TorusGeometry(0.08, 0.012, 6, 10), wb.mat(0x6a5040, 0.75));
      packStrap.rotation.x = Math.PI / 2;
      packStrap.position.set(lx + 0.55, ly + 0.1, lz - 0.75);
      wb.group.add(packStrap);
      // Crystal sample pouch + spare lip piton by the cave mouth
      const samplePouch = new THREE.Mesh(beveledBoxGeo(0.14, 0.1, 0.1, 0.015, 2), wb.mat(0xc8b070, 0.75));
      samplePouch.position.set(lx + 0.85, ly + 0.1, lz - 0.45);
      samplePouch.rotation.y = 0.3;
      wb.group.add(samplePouch);
      const lipPiton = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      lipPiton.position.set(lx - 0.85, ly + 0.12, lz - 0.85);
      lipPiton.rotation.z = 0.45;
      wb.group.add(lipPiton);
    }
    // Crystal hues — teal / ice / mint (no lilac) — denser cave fill toward world-map-render
    const crystalCols = [0x9ad8ff, 0x7ab8e8, 0x8affd8];
    for (let k = 0; k < 36; k++) {
      const x = tx0 + 1.6 + k * 0.78;
      const z = c.z + (k % 2 ? -2.5 : 2.5);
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
    // Secret passageway → underwater city (B111)
    const portalX = tx1 - 2.5;
    const portalZ = c.z;
    const portalY = heightAt(c.x, c.z);
    const veil = new THREE.Mesh(
      new THREE.PlaneGeometry(2.8, 3.4),
      new THREE.MeshStandardMaterial({
        color: 0x3a8ab8,
        emissive: 0x1a5080,
        emissiveIntensity: 0.55,
        transparent: true,
        opacity: 0.55,
        roughness: 0.25,
        metalness: 0.15,
        side: THREE.DoubleSide,
      }),
    );
    veil.position.set(portalX, portalY + 1.7, portalZ);
    veil.rotation.y = Math.PI / 2;
    wb.group.add(veil);
    wb.updaters.push((t) => {
      (veil.material as THREE.MeshStandardMaterial).emissiveIntensity = 0.4 + Math.sin(t * 2.2) * 0.2;
    });
    wb.interact({
      id: "cave_passage_underwater",
      kind: "cave_passage",
      x: portalX - 1.2,
      z: portalZ,
      y: portalY + 1.2,
      r: 2.2,
      label: "Enter the secret underwater passage",
      data: { dest: "underwater" },
    });
  }

  // ---------- gem mines (timbered quarry — must not read as a second cave) ----------
  {
    const m = L.mines;
    const y = heightAt(m.x, m.z);
    const timber = wb.mat(0x6a4a32, 0.9, { map: Textures.wood });
    const plank = wb.mat(0x8a6a48, 0.85, { map: Textures.wood });
    const rock = new THREE.MeshStandardMaterial({ color: 0x7a6a5c, roughness: 0.95, map: cloneTex(Textures.stone, 3, 2) });
    // Low spoil mound behind the yard — denser toward world-map-render
    const spoil = new THREE.Mesh(new THREE.SphereGeometry(23, 40, 22, 0, Math.PI * 2, 0, Math.PI / 2), rock);
    spoil.scale.set(1.55, 0.62, 1.3);
    spoil.position.set(m.x, y - 0.35, m.z - 12);
    spoil.castShadow = true;
    spoil.receiveShadow = true;
    wb.group.add(spoil);
    wb.collider(m.x, y + 2, m.z - 12, 10, 2.2, 8);
    // Squared timber portal + boarded lintel (mine headframe, not rock mouth)
    for (const sx of [-2.1, 2.1]) wb.box(wb.group, 0.45, 3.6, 0.45, timber, m.x + sx, y + 1.8, m.z - 5, { collide: true });
    wb.box(wb.group, 5.0, 0.5, 0.5, timber, m.x, y + 3.7, m.z - 5);
    wb.box(wb.group, 5.0, 0.35, 0.35, timber, m.x, y + 4.35, m.z - 5);
    // Cross-braced headframe / winch tower — silhouette ≠ cave
    wb.box(wb.group, 0.28, 5.2, 0.28, timber, m.x - 2.6, y + 2.6, m.z - 3.2, { collide: true });
    wb.box(wb.group, 0.28, 5.2, 0.28, timber, m.x + 2.6, y + 2.6, m.z - 3.2, { collide: true });
    wb.box(wb.group, 5.6, 0.3, 0.3, timber, m.x, y + 5.3, m.z - 3.2);
    wb.box(wb.group, 1.4, 0.9, 1.4, plank, m.x, y + 5.9, m.z - 3.2);
    // Pyramidal A-frame headframe (overview timber mine silhouette)
    for (const s of [-1, 1] as const) {
      const leg = new THREE.Mesh(taperedPostGeo(7.2, 0.12, 0.2, 8), timber);
      leg.position.set(m.x + s * 3.4, y + 3.4, m.z - 3.2);
      leg.rotation.z = s * 0.38;
      leg.castShadow = true;
      wb.group.add(leg);
    }
    const peak = new THREE.Mesh(beveledBoxGeo(1.8, 0.35, 1.8, 0.05, 2), plank);
    peak.position.set(m.x, y + 7.1, m.z - 3.2);
    peak.castShadow = true;
    wb.group.add(peak);
    // Diagonal cross braces
    for (const s of [-1, 1] as const) {
      const brace = new THREE.Mesh(softRailGeo(5.2, 0.06, 8), timber);
      brace.position.set(m.x, y + 3.4, m.z - 3.2);
      brace.rotation.set(0, 0, s * 0.55);
      wb.group.add(brace);
    }
    // Planked door panels instead of a bare black cave hole
    for (const sx of [-0.85, 0.85]) {
      wb.box(wb.group, 1.5, 2.8, 0.12, plank, m.x + sx, y + 1.5, m.z - 5.05, { cast: false });
    }
    // Ore tipple chute — beveled plank trough
    const chute = new THREE.Mesh(beveledBoxGeo(1.6, 0.22, 4.2, 0.04, 2), plank);
    chute.position.set(m.x + 4.2, y + 2.2, m.z - 2);
    chute.rotation.z = -0.35;
    chute.castShadow = true;
    wb.group.add(chute);
    // Soft dirt tipple yard + rails + cart
    wb.groundDisc(m.x, m.z, 48, dirtSoft, 0.05, 108);
    wb.groundDisc(m.x + 5, m.z + 2, 22, dirtSoft, 0.048, 72);
    // Ore spoil piles beside the tipple — denser yard mass toward world-map-render
    for (let k = 0; k < 78; k++) {
      const ox = m.x + 4.5 + (k % 6) * 1.1;
      const oz = m.z + 0.6 + Math.floor(k / 6) * 1.2;
      const pile = new THREE.Mesh(new THREE.DodecahedronGeometry(0.65 + (k % 3) * 0.18, 0), rock);
      pile.scale.set(1.2, 0.55, 1.1);
      pile.position.set(ox, heightAt(ox, oz) + 0.25, oz);
      pile.rotation.y = k;
      pile.castShadow = true;
      wb.group.add(pile);
    }
    // Tied ore sacks + shovel at the tipple apron
    {
      const sx = m.x + 3.8;
      const sz = m.z + 3.2;
      const sy = heightAt(sx, sz);
      for (let k = 0; k < 5; k++) {
        const sack = new THREE.Mesh(beveledBoxGeo(0.5, 0.45, 0.4, 0.04, 2), wb.mat(0xc8b070, 0.85));
        sack.position.set(sx + k * 0.5, sy + 0.25, sz + (k % 2) * 0.2);
        sack.rotation.y = k * 0.25;
        sack.castShadow = true;
        wb.group.add(sack);
      }
      const shovel = new THREE.Mesh(softRailGeo(1.3, 0.025, 6), wb.mat(0x6a4a32, 0.85));
      shovel.position.set(sx + 1.6, sy + 0.65, sz - 0.3);
      shovel.rotation.z = 0.45;
      wb.group.add(shovel);
      const blade = new THREE.Mesh(beveledBoxGeo(0.22, 0.03, 0.28, 0.015, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      blade.position.set(sx + 1.95, sy + 0.2, sz - 0.3);
      wb.group.add(blade);
    }
    // Yard lantern on a timber post
    {
      const px = m.x - 5.5;
      const pz = m.z + 3;
      const py = heightAt(px, pz);
      const post = new THREE.Mesh(taperedPostGeo(2.8, 0.06, 0.09, 8), timber);
      post.position.set(px, py + 1.4, pz);
      wb.group.add(post);
      const lamp = new THREE.Mesh(new THREE.SphereGeometry(0.16, 10, 8), new THREE.MeshStandardMaterial({ color: 0xfff0c8, emissive: 0xffc878, emissiveIntensity: 0.7 }));
      lamp.position.set(px, py + 2.9, pz);
      wb.group.add(lamp);
    }
    for (const sx of [-0.5, 0.5]) {
      const rail = new THREE.Mesh(softRailGeo(10, 0.035, 8), wb.mat(0x5a5a60, 0.4, { metalness: 0.75 }));
      rail.position.set(m.x + sx, y + 0.08, m.z);
      rail.rotation.y = Math.PI / 2;
      wb.group.add(rail);
    }
    for (let k = 0; k < 14; k++) wb.box(wb.group, 1.4, 0.06, 0.2, timber, m.x, y + 0.03, m.z - 5.5 + k * 0.9, { cast: false });
    const cart = new THREE.Group();
    const tub = new THREE.Mesh(beveledBoxGeo(1.2, 0.7, 1.6, 0.06, 2), wb.mat(0x6a5040, 0.75, { metalness: 0.35 }));
    tub.position.y = 0.6;
    cart.add(tub);
    const axleMat = wb.mat(0x3a3a40, 0.35, { metalness: 0.8 });
    for (const wz of [-0.55, 0.55]) {
      const axle = new THREE.Mesh(softRailGeo(1.35, 0.04, 8), axleMat);
      axle.position.set(0, 0.28, wz);
      cart.add(axle);
      for (const wx of [-0.55, 0.55]) {
        const wheel = new THREE.Mesh(new THREE.TorusGeometry(0.28, 0.06, 8, 16), axleMat);
        wheel.rotation.y = Math.PI / 2;
        wheel.position.set(wx, 0.28, wz);
        cart.add(wheel);
        const hub = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.08, 0.1, 8), axleMat);
        hub.rotation.z = Math.PI / 2;
        hub.position.set(wx, 0.28, wz);
        cart.add(hub);
      }
    }
    for (let k = 0; k < 6; k++) {
      const ore = new THREE.Mesh(new THREE.DodecahedronGeometry(0.18, 0), wb.mat([0xe04060, 0x4060e0, 0x40c070][k % 3]!, 0.3));
      ore.position.set((k % 3) * 0.3 - 0.3, 1.0, Math.floor(k / 3) * 0.4 - 0.2);
      cart.add(ore);
    }
    cart.position.set(m.x, y, m.z + 1);
    cart.traverse((o) => ((o as THREE.Mesh).castShadow = true));
    wb.group.add(cart);
    wb.collider(m.x, y + 0.6, m.z + 1, 0.6, 0.6, 0.8);
    // Sorting bench + pick rack (yard props — mine stays timbered, not a second cave)
    {
      const bx = m.x - 4.2;
      const bz = m.z + 0.5;
      const by = heightAt(bx, bz);
      const bench = new THREE.Mesh(beveledBoxGeo(2.2, 0.12, 0.9, 0.03, 2), plank);
      bench.position.set(bx, by + 0.85, bz);
      bench.castShadow = true;
      wb.group.add(bench);
      for (const sx of [-0.9, 0.9]) {
        const leg = new THREE.Mesh(taperedPostGeo(0.85, 0.04, 0.06, 6), timber);
        leg.position.set(bx + sx, by + 0.42, bz);
        wb.group.add(leg);
      }
      for (let k = 0; k < 4; k++) {
        const chunk = new THREE.Mesh(new THREE.DodecahedronGeometry(0.12 + (k % 2) * 0.04, 0), rock);
        chunk.position.set(bx - 0.6 + k * 0.4, by + 0.98, bz + (k % 2) * 0.15 - 0.05);
        chunk.castShadow = true;
        wb.group.add(chunk);
      }
      const rack = new THREE.Mesh(softRailGeo(1.6, 0.04, 8), timber);
      rack.position.set(bx + 1.6, by + 1.1, bz);
      rack.rotation.z = Math.PI / 2;
      wb.group.add(rack);
      for (let k = 0; k < 3; k++) {
        const handle = new THREE.Mesh(softRailGeo(0.9, 0.03, 6), timber);
        handle.position.set(bx + 1.6, by + 0.7 + k * 0.25, bz + 0.05);
        handle.rotation.z = 0.55;
        wb.group.add(handle);
        const head = new THREE.Mesh(beveledBoxGeo(0.28, 0.12, 0.18, 0.02, 2), wb.mat(0x5a5a60, 0.4, { metalness: 0.7 }));
        head.position.set(bx + 1.95, by + 0.55 + k * 0.25, bz + 0.05);
        wb.group.add(head);
      }
      // Sample tin + work gloves on the sorting bench
      const tin = new THREE.Mesh(new THREE.CylinderGeometry(0.1, 0.12, 0.14, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      tin.position.set(bx + 0.55, by + 0.98, bz - 0.2);
      wb.group.add(tin);
      const glove = new THREE.Mesh(beveledBoxGeo(0.22, 0.06, 0.14, 0.02, 2), wb.mat(0x4a4038, 0.8));
      glove.position.set(bx - 0.15, by + 0.95, bz - 0.25);
      glove.rotation.y = 0.4;
      wb.group.add(glove);
      // Yard wheelbarrow + danger board
      const wx = bx - 1.8;
      const wz = bz + 1.4;
      const wy = heightAt(wx, wz);
      const barrow = new THREE.Mesh(beveledBoxGeo(0.85, 0.35, 1.2, 0.04, 2), plank);
      barrow.position.set(wx, wy + 0.45, wz);
      barrow.rotation.set(0.15, 0.4, 0.08);
      barrow.castShadow = true;
      wb.group.add(barrow);
      const wheel = new THREE.Mesh(new THREE.TorusGeometry(0.28, 0.05, 8, 16), wb.mat(0x3a3a40, 0.4, { metalness: 0.7 }));
      wheel.rotation.y = Math.PI / 2;
      wheel.position.set(wx + 0.55, wy + 0.3, wz + 0.35);
      wb.group.add(wheel);
      const signPost = new THREE.Mesh(taperedPostGeo(1.5, 0.04, 0.06, 8), timber);
      signPost.position.set(bx + 0.2, by + 0.75, bz - 1.3);
      wb.group.add(signPost);
      const board = new THREE.Mesh(beveledBoxGeo(0.7, 0.45, 0.06, 0.02, 2), wb.mat(0xc45a34, 0.65));
      board.position.set(bx + 0.2, by + 1.55, bz - 1.3);
      wb.group.add(board);
      // Assay brush + spare fuse coil on the sorting bench
      const assay = new THREE.Mesh(softRailGeo(0.32, 0.015, 6), wb.mat(0x6a4a32, 0.85));
      assay.position.set(bx + 0.85, by + 0.98, bz + 0.25);
      assay.rotation.z = 0.35;
      wb.group.add(assay);
      const fuse = new THREE.Mesh(new THREE.TorusGeometry(0.1, 0.02, 6, 12), wb.mat(0xc8b070, 0.75));
      fuse.rotation.x = Math.PI / 2;
      fuse.position.set(bx - 0.85, by + 0.95, bz - 0.3);
      wb.group.add(fuse);
      // Assay loupe + sample tag on the sorting bench
      const loupe = new THREE.Mesh(new THREE.TorusGeometry(0.06, 0.015, 6, 12), wb.mat(0xc8a848, 0.4, { metalness: 0.55 }));
      loupe.rotation.x = Math.PI / 2;
      loupe.position.set(bx + 0.25, by + 0.98, bz + 0.3);
      wb.group.add(loupe);
      const sampleTag = new THREE.Mesh(beveledBoxGeo(0.1, 0.12, 0.02, 0.008, 2), wb.mat(0xf4efe4, 0.7));
      sampleTag.position.set(bx - 0.45, by + 0.98, bz + 0.25);
      sampleTag.rotation.y = 0.2;
      wb.group.add(sampleTag);
      // Carbide lamp tip + spare ore bag tie on the sorting bench
      const carbideTip = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.08, 8), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
      carbideTip.position.set(bx + 0.65, by + 0.98, bz - 0.35);
      wb.group.add(carbideTip);
      const bagTie = new THREE.Mesh(softRailGeo(0.16, 0.012, 4), wb.mat(0xc8b070, 0.75));
      bagTie.position.set(bx - 0.65, by + 0.98, bz + 0.35);
      bagTie.rotation.z = 0.45;
      wb.group.add(bagTie);
      // Survey chalk + spare claim stake by the sorting bench
      const surveyChalk = new THREE.Mesh(softRailGeo(0.1, 0.015, 4), wb.mat(0xf4efe4, 0.7));
      surveyChalk.position.set(bx + 0.35, by + 0.98, bz + 0.45);
      surveyChalk.rotation.z = 0.4;
      wb.group.add(surveyChalk);
      const claimStake = new THREE.Mesh(softRailGeo(0.35, 0.015, 6), wb.mat(0x6a4a32, 0.85));
      claimStake.position.set(bx - 0.95, by + 0.25, bz - 0.55);
      claimStake.rotation.z = 0.2;
      wb.group.add(claimStake);
      // Ore grade stamp + spare pick wedge on the sorting bench
      const gradeStamp = new THREE.Mesh(beveledBoxGeo(0.12, 0.05, 0.1, 0.01, 2), wb.mat(0x6a5040, 0.75));
      gradeStamp.position.set(bx + 0.95, by + 0.98, bz - 0.15);
      gradeStamp.rotation.y = 0.3;
      wb.group.add(gradeStamp);
      const pickWedge = new THREE.Mesh(beveledBoxGeo(0.1, 0.06, 0.08, 0.01, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      pickWedge.position.set(bx - 1.15, by + 0.12, bz + 0.45);
      pickWedge.rotation.y = 0.25;
      wb.group.add(pickWedge);
    }
    // Crated ore beside the tipple chute — denser tipple yard
    for (let k = 0; k < 6; k++) {
      const crate = new THREE.Mesh(beveledBoxGeo(0.7, 0.55, 0.7, 0.04, 2), plank);
      const cx = m.x + 6.0 + (k % 3) * 0.8;
      const cz = m.z - 0.5 + Math.floor(k / 3) * 0.85;
      crate.position.set(cx, heightAt(cx, cz) + 0.28, cz);
      crate.rotation.y = k * 0.4;
      crate.castShadow = true;
      wb.group.add(crate);
      if (k < 2) {
        const gem = new THREE.Mesh(new THREE.OctahedronGeometry(0.12, 0), new THREE.MeshStandardMaterial({ color: [0xe04060, 0x4a6ae8][k]!, emissive: [0xe04060, 0x4a6ae8][k]!, emissiveIntensity: 0.3, roughness: 0.15 }));
        gem.position.set(cx, heightAt(cx, cz) + 0.62, cz);
        wb.group.add(gem);
      }
    }
    // Assay scale + oil lamp by the tipple ore crates
    {
      const sx = m.x + 7.4;
      const sz = m.z + 0.8;
      const sy = heightAt(sx, sz);
      const base = new THREE.Mesh(beveledBoxGeo(0.35, 0.08, 0.28, 0.02, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      base.position.set(sx, sy + 0.08, sz);
      wb.group.add(base);
      const pan = new THREE.Mesh(new THREE.CylinderGeometry(0.12, 0.1, 0.04, 12), wb.mat(0xa8b0a8, 0.4, { metalness: 0.45 }));
      pan.position.set(sx, sy + 0.28, sz);
      wb.group.add(pan);
      const lamp = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.1, 0.22, 10), wb.mat(0x5a5a60, 0.45, { metalness: 0.4 }));
      lamp.position.set(sx + 0.45, sy + 0.14, sz - 0.25);
      lamp.castShadow = true;
      wb.group.add(lamp);
      const flame = new THREE.Mesh(
        new THREE.SphereGeometry(0.06, 8, 6),
        new THREE.MeshStandardMaterial({ color: 0xfff0c8, emissive: 0xffc878, emissiveIntensity: 0.6 }),
      );
      flame.position.set(sx + 0.45, sy + 0.3, sz - 0.25);
      wb.group.add(flame);
      // Assay notebook + chalk stub by the ore crates
      const notebook = new THREE.Mesh(beveledBoxGeo(0.22, 0.04, 0.28, 0.015, 2), wb.mat(0x6a5040, 0.8));
      notebook.position.set(sx - 0.4, sy + 0.06, sz + 0.25);
      notebook.rotation.y = 0.3;
      notebook.castShadow = true;
      wb.group.add(notebook);
      const chalk = new THREE.Mesh(softRailGeo(0.12, 0.015, 4), wb.mat(0xf4efe4, 0.7));
      chalk.position.set(sx - 0.2, sy + 0.1, sz + 0.35);
      chalk.rotation.z = 0.5;
      wb.group.add(chalk);
      // Scale weight + spare lamp wick by the tipple assay
      const scaleWeight = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.05, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      scaleWeight.position.set(sx + 0.25, sy + 0.1, sz + 0.35);
      wb.group.add(scaleWeight);
      const lampWick = new THREE.Mesh(softRailGeo(0.1, 0.01, 4), wb.mat(0xf4efe4, 0.7));
      lampWick.position.set(sx + 0.55, sy + 0.35, sz - 0.15);
      lampWick.rotation.z = 0.4;
      wb.group.add(lampWick);
      // Ore sample bag + spare crate staple by the tipple assay
      const sampleBag = new THREE.Mesh(beveledBoxGeo(0.12, 0.08, 0.1, 0.015, 2), wb.mat(0xc8b070, 0.75));
      sampleBag.position.set(sx - 0.35, sy + 0.1, sz + 0.55);
      sampleBag.rotation.y = 0.3;
      wb.group.add(sampleBag);
      const crateStaple = new THREE.Mesh(softRailGeo(0.08, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      crateStaple.position.set(sx + 0.75, sy + 0.15, sz + 0.25);
      crateStaple.rotation.z = 0.5;
      wb.group.add(crateStaple);
      // Assay tag string + spare pan rivet by the tipple assay
      const tagString = new THREE.Mesh(softRailGeo(0.14, 0.01, 4), wb.mat(0xc8b070, 0.75));
      tagString.position.set(sx + 0.45, sy + 0.12, sz + 0.55);
      tagString.rotation.z = 0.45;
      wb.group.add(tagString);
      const panRivet = new THREE.Mesh(new THREE.CylinderGeometry(0.02, 0.02, 0.03, 8), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      panRivet.position.set(sx - 0.55, sy + 0.1, sz + 0.25);
      wb.group.add(panRivet);
      // Ore dust brush + spare lamp collar by the tipple assay
      const dustBrush = new THREE.Mesh(softRailGeo(0.16, 0.015, 4), wb.mat(0x6a4a32, 0.85));
      dustBrush.position.set(sx + 0.65, sy + 0.15, sz - 0.35);
      dustBrush.rotation.z = 0.4;
      wb.group.add(dustBrush);
      const lampCollar = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      lampCollar.position.set(sx - 0.25, sy + 0.35, sz + 0.15);
      wb.group.add(lampCollar);
      // Sample pouch + spare scale foot by the tipple assay
      const samplePouch = new THREE.Mesh(new THREE.SphereGeometry(0.07, 8, 6), wb.mat(0x6a5040, 0.75));
      samplePouch.scale.set(1.1, 0.7, 0.9);
      samplePouch.position.set(sx + 0.35, sy + 0.12, sz + 0.45);
      wb.group.add(samplePouch);
      const scaleFoot = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      scaleFoot.position.set(sx - 0.55, sy + 0.1, sz - 0.15);
      scaleFoot.rotation.z = 0.4;
      wb.group.add(scaleFoot);
      // Assay note pad + spare tray pin by the tipple assay
      const assayPad = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.1, 0.01, 2), wb.mat(0xf4efe4, 0.7));
      assayPad.position.set(sx + 0.55, sy + 0.35, sz + 0.15);
      assayPad.rotation.y = 0.25;
      wb.group.add(assayPad);
      const trayPinA = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      trayPinA.position.set(sx - 0.35, sy + 0.15, sz + 0.55);
      trayPinA.rotation.z = 0.35;
      wb.group.add(trayPinA);
      // Magnifier cloth + spare lamp peg by the tipple assay
      const magClothA = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
      magClothA.position.set(sx + 0.25, sy + 0.35, sz - 0.45);
      magClothA.rotation.y = 0.3;
      wb.group.add(magClothA);
      const lampPegA = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      lampPegA.position.set(sx - 0.65, sy + 0.35, sz + 0.25);
      lampPegA.rotation.z = 0.4;
      wb.group.add(lampPegA);
      // Assay chalk stub + spare scale washer by the tipple assay
      const assayChalkA = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
      assayChalkA.position.set(sx + 0.45, sy + 0.15, sz + 0.25);
      assayChalkA.rotation.z = 0.4;
      wb.group.add(assayChalkA);
      const scaleWasherA = new THREE.Mesh(new THREE.TorusGeometry(0.035, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      scaleWasherA.position.set(sx - 0.45, sy + 0.1, sz - 0.35);
      wb.group.add(scaleWasherA);
      // Sample tweezers + spare tray washer by the tipple assay
      const tweezersA = new THREE.Mesh(softRailGeo(0.14, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      tweezersA.position.set(sx + 0.65, sy + 0.35, sz - 0.15);
      tweezersA.rotation.z = 0.45;
      wb.group.add(tweezersA);
      const trayWasherA = new THREE.Mesh(new THREE.TorusGeometry(0.035, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      trayWasherA.position.set(sx - 0.25, sy + 0.15, sz + 0.35);
      wb.group.add(trayWasherA);
      // Scale grease dab + spare pan washer by the tipple assay
      const scaleGreaseA = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.05, 8), wb.mat(0x3a3a40, 0.55));
      scaleGreaseA.position.set(sx + 0.45, sy + 0.15, sz + 0.45);
      wb.group.add(scaleGreaseA);
      const panWasherA = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      panWasherA.position.set(sx - 0.45, sy + 0.35, sz - 0.25);
      wb.group.add(panWasherA);
      // Ore crumb + vial stopper by the tipple assay
      const oreCrumbA = new THREE.Mesh(new THREE.DodecahedronGeometry(0.045, 0), wb.mat(0x6a5850, 0.9));
      oreCrumbA.position.set(sx + 0.25, sy + 0.15, sz - 0.35);
      wb.group.add(oreCrumbA);
      const vialStopA = new THREE.Mesh(new THREE.CylinderGeometry(0.025, 0.03, 0.05, 8), wb.mat(0xc8a070, 0.7));
      vialStopA.position.set(sx - 0.15, sy + 0.38, sz + 0.25);
      wb.group.add(vialStopA);
      // Gold flake + loupe lens by the tipple assay
      const goldFlakeA = new THREE.Mesh(beveledBoxGeo(0.06, 0.01, 0.05, 0.005, 2), wb.mat(0xc8a848, 0.3, { metalness: 0.7 }));
      goldFlakeA.position.set(sx + 0.55, sy + 0.15, sz + 0.15);
      goldFlakeA.rotation.y = 0.5;
      wb.group.add(goldFlakeA);
      const loupeLensA = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.04, 0.02, 12), wb.mat(0x6890c8, 0.35, { metalness: 0.3 }));
      loupeLensA.position.set(sx - 0.35, sy + 0.38, sz - 0.15);
      wb.group.add(loupeLensA);
      // Pick tip + claim tag by the tipple assay
      const pickTipA = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x4a5058, 0.45, { metalness: 0.55 }));
      pickTipA.position.set(sx + 0.15, sy + 0.15, sz + 0.35);
      pickTipA.rotation.z = 0.55;
      wb.group.add(pickTipA);
      const claimTagA = new THREE.Mesh(beveledBoxGeo(0.08, 0.02, 0.05, 0.005, 2), wb.mat(0xf4efe4, 0.7));
      claimTagA.position.set(sx - 0.55, sy + 0.38, sz + 0.15);
      claimTagA.rotation.y = 0.4;
      wb.group.add(claimTagA);
      // Crucible chip + bellows leather by the tipple assay
      const crucibleChipA = new THREE.Mesh(new THREE.DodecahedronGeometry(0.04, 0), wb.mat(0x5a5048, 0.9));
      crucibleChipA.position.set(sx + 0.35, sy + 0.15, sz - 0.25);
      wb.group.add(crucibleChipA);
      const bellowsLeatherA = new THREE.Mesh(beveledBoxGeo(0.1, 0.025, 0.08, 0.01, 2), wb.mat(0x6a3a28, 0.8));
      bellowsLeatherA.position.set(sx - 0.25, sy + 0.38, sz + 0.35);
      bellowsLeatherA.rotation.y = 0.3;
      wb.group.add(bellowsLeatherA);
      // Amalgam dish + tongs tip by the tipple assay
      const amalgamDishA = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.055, 0.025, 10), wb.mat(0x6a7080, 0.4, { metalness: 0.55 }));
      amalgamDishA.position.set(sx + 0.55, sy + 0.15, sz + 0.25);
      wb.group.add(amalgamDishA);
      const tongsTipA = new THREE.Mesh(softRailGeo(0.12, 0.01, 4), wb.mat(0x4a5058, 0.45, { metalness: 0.55 }));
      tongsTipA.position.set(sx - 0.45, sy + 0.38, sz - 0.25);
      tongsTipA.rotation.z = 0.5;
      wb.group.add(tongsTipA);
      // Ore nugget + flux pouch by the tipple assay
      const oreNuggetA = new THREE.Mesh(new THREE.DodecahedronGeometry(0.04, 0), wb.mat(0x8a7060, 0.85));
      oreNuggetA.position.set(sx + 0.25, sy + 0.15, sz + 0.45);
      wb.group.add(oreNuggetA);
      const fluxPouchA = new THREE.Mesh(beveledBoxGeo(0.1, 0.04, 0.08, 0.015, 2), wb.mat(0x6a5a48, 0.85));
      fluxPouchA.position.set(sx - 0.35, sy + 0.38, sz + 0.25);
      fluxPouchA.rotation.y = 0.35;
      wb.group.add(fluxPouchA);
      // Quartz chip + assay brush by the tipple assay
      const quartzChipA = new THREE.Mesh(new THREE.OctahedronGeometry(0.04, 0), wb.mat(0xe8e0d0, 0.45, { metalness: 0.25 }));
      quartzChipA.position.set(sx + 0.45, sy + 0.15, sz - 0.35);
      wb.group.add(quartzChipA);
      const assayBrushA = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x6a4a32, 0.85));
      assayBrushA.position.set(sx - 0.55, sy + 0.38, sz + 0.15);
      assayBrushA.rotation.z = 0.45;
      wb.group.add(assayBrushA);
      // Slag chip + pan handle by the tipple assay
      const slagChipA = new THREE.Mesh(new THREE.DodecahedronGeometry(0.04, 0), wb.mat(0x5a5048, 0.9));
      slagChipA.position.set(sx + 0.15, sy + 0.15, sz + 0.55);
      wb.group.add(slagChipA);
      const panHandleA = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x6a7080, 0.4, { metalness: 0.5 }));
      panHandleA.position.set(sx - 0.25, sy + 0.38, sz - 0.45);
      panHandleA.rotation.z = 0.5;
      wb.group.add(panHandleA);
      // Gold dust pouch + retort tip by the tipple assay
      const goldDustA = new THREE.Mesh(beveledBoxGeo(0.09, 0.04, 0.07, 0.015, 2), wb.mat(0xc8a848, 0.55));
      goldDustA.position.set(sx + 0.55, sy + 0.15, sz + 0.15);
      goldDustA.rotation.y = 0.35;
      wb.group.add(goldDustA);
      const retortTipA = new THREE.Mesh(softRailGeo(0.1, 0.01, 4), wb.mat(0x4a5058, 0.45, { metalness: 0.55 }));
      retortTipA.position.set(sx - 0.55, sy + 0.38, sz - 0.15);
      retortTipA.rotation.z = 0.55;
      wb.group.add(retortTipA);
      // Pan flake + crucible shard by the tipple assay
      const panFlakeA = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.045, 0.02, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      panFlakeA.position.set(sx + 0.25, sy + 0.12, sz - 0.45);
      wb.group.add(panFlakeA);
      const crucibleShardA = new THREE.Mesh(beveledBoxGeo(0.07, 0.035, 0.06, 0.01, 2), wb.mat(0x4a3a32, 0.75));
      crucibleShardA.position.set(sx - 0.25, sy + 0.12, sz + 0.45);
      crucibleShardA.rotation.y = -0.4;
      wb.group.add(crucibleShardA);
      // Slag lump + flux bag by the tipple assay
      const slagLumpA = new THREE.Mesh(new THREE.DodecahedronGeometry(0.035, 0), wb.mat(0x4a3a32, 0.85));
      slagLumpA.position.set(sx + 0.45, sy + 0.12, sz + 0.35);
      wb.group.add(slagLumpA);
      const fluxBagA = new THREE.Mesh(beveledBoxGeo(0.08, 0.035, 0.06, 0.01, 2), wb.mat(0xe8e0d0, 0.7));
      fluxBagA.position.set(sx - 0.45, sy + 0.12, sz - 0.35);
      fluxBagA.rotation.y = 0.35;
      wb.group.add(fluxBagA);
    }
    // gem veins around the quarry — denser toward world-map-render mine yard
    const gemDefs: [ResourceNode["res"], number][] = [["ruby", 0xe0405a], ["sapphire", 0x4a6ae8], ["emerald", 0x3ac070]];
    for (let k = 0; k < 64; k++) {
      const a = Math.PI * (0.08 + (k / 63) * 0.85);
      const x = m.x + Math.cos(a + Math.PI) * (7.5 + (k % 4) * 1.15);
      const z = m.z - 4.5 - Math.sin(a) * 3.8 + (k % 5) * 0.55;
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
    for (let k = 0; k < 16; k++) lampPost(wb, m.x - 14 + k * 2.8, m.z + 5);
    for (let k = 0; k < 10; k++) lampPost(wb, m.x - 10 + k * 3.0, m.z - 8);
  }

  // ---------- far show grounds (trailer only) ----------
  for (const fs of Object.values(L.farShows)) {
    const ringR = 26;
    // Infield sand + grass flecks densify far-show ovals toward world-map-render
    wb.groundDisc(
      fs.x,
      fs.z,
      ringR * 1.15,
      new THREE.MeshStandardMaterial({ color: 0xd8c08a, roughness: 0.97, map: cloneTex(Textures.sand, 5, 5) }),
      0.045,
      72,
    );
    {
      const grass = wb.mat(0x5a8a48, 0.9);
      for (let k = 0; k < 632; k++) {
        const a = (k / 632) * Math.PI * 2;
        const r = ringR * (0.2 + (k % 7) * 0.09);
        const gx = fs.x + Math.cos(a) * r;
        const gz = fs.z + Math.sin(a) * r;
        const tuft = new THREE.Mesh(new THREE.SphereGeometry(0.35 + (k % 3) * 0.1, 8, 6), grass);
        tuft.scale.set(1.3, 0.4, 1.15);
        tuft.position.set(gx, heightAt(gx, gz) + 0.1, gz);
        wb.group.add(tuft);
      }
    }
    // Denser rail segments toward world-map-render far-show ovals
    for (let k = 0; k < 48; k++) {
      const a0 = (k / 48) * Math.PI * 2;
      const a1 = ((k + 1) / 48) * Math.PI * 2;
      wb.fence(fs.x + Math.cos(a0) * ringR, fs.z + Math.sin(a0) * ringR, fs.x + Math.cos(a1) * ringR, fs.z + Math.sin(a1) * ringR, { color: 0xf2ebe0 });
    }
    // bunting poles (venue identity without floating map labels)
    for (let k = 0; k < 18; k++) {
      const a = (k / 18) * Math.PI * 2;
      const x = fs.x + Math.cos(a) * 23;
      const z = fs.z + Math.sin(a) * 23;
      const pole = new THREE.Mesh(taperedPostGeo(4, 0.045, 0.07, 8), wb.mat(0xf0ebe2, 0.55));
      pole.position.set(x, heightAt(x, z) + 2, z);
      wb.group.add(pole);
      const flag = new THREE.Mesh(new THREE.PlaneGeometry(0.8, 0.5), wb.mat([0xc45a3a, 0x6a9ab0, 0xd8c060][k % 3]!, 0.6, { side: THREE.DoubleSide }));
      flag.position.set(x + 0.4, heightAt(x, z) + 3.6, z);
      wb.group.add(flag);
    }
    // Compact warm-up trailer + hitch rail at ring edge
    {
      const tx = fs.x + 18;
      const tz = fs.z - 14;
      const ty = heightAt(tx, tz);
      const body = new THREE.Mesh(beveledBoxGeo(3.4, 1.6, 1.8, 0.08, 2), wb.mat(0xf0ebe2, 0.65));
      body.position.set(tx, ty + 1.05, tz);
      body.castShadow = true;
      wb.group.add(body);
      const roof = new THREE.Mesh(beveledBoxGeo(3.6, 0.12, 2.0, 0.03, 2), wb.mat(0xa85a38, 0.8, { map: Textures.shingles }));
      roof.position.set(tx, ty + 1.95, tz);
      wb.group.add(roof);
      for (const wz of [-0.7, 0.7]) {
        const wheel = new THREE.Mesh(new THREE.TorusGeometry(0.35, 0.08, 8, 14), wb.mat(0x3a3a40, 0.4, { metalness: 0.55 }));
        wheel.rotation.y = Math.PI / 2;
        wheel.position.set(tx - 1.1, ty + 0.35, tz + wz);
        wb.group.add(wheel);
      }
      for (const sz of [-1.0, 1.0]) {
        const post = new THREE.Mesh(taperedPostGeo(1.2, 0.04, 0.06, 8), wb.mat(0xf0ebe2, 0.55));
        post.position.set(tx - 2.6, ty + 0.6, tz + sz);
        wb.group.add(post);
      }
      const hitch = new THREE.Mesh(softRailGeo(2.1, 0.035, 8), wb.mat(0xf0ebe2, 0.55));
      hitch.position.set(tx - 2.6, ty + 0.95, tz);
      hitch.rotation.y = Math.PI / 2;
      wb.group.add(hitch);
      // Tack trunk + water bucket at the trailer hitch
      const trunk = new THREE.Mesh(beveledBoxGeo(0.7, 0.45, 0.5, 0.04, 2), wb.mat(0x8a6a48, 0.85, { map: Textures.wood }));
      trunk.position.set(tx - 1.6, ty + 0.25, tz + 1.3);
      trunk.castShadow = true;
      wb.group.add(trunk);
      const latch = new THREE.Mesh(beveledBoxGeo(0.12, 0.06, 0.04, 0.01, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      latch.position.set(tx - 1.6, ty + 0.48, tz + 1.55);
      wb.group.add(latch);
      const bucket = new THREE.Mesh(new THREE.CylinderGeometry(0.2, 0.24, 0.32, 12), wb.mat(0x8a9aa8, 0.45, { metalness: 0.35 }));
      bucket.position.set(tx - 2.0, ty + 0.18, tz - 1.4);
      bucket.castShadow = true;
      wb.group.add(bucket);
      // Cooler + folded cooler blanket by the far-show trailer
      const cooler = new THREE.Mesh(beveledBoxGeo(0.55, 0.4, 0.45, 0.04, 2), wb.mat(0x4a7a88, 0.55));
      cooler.position.set(tx + 1.5, ty + 0.22, tz + 1.2);
      cooler.castShadow = true;
      wb.group.add(cooler);
      const blanket = new THREE.Mesh(beveledBoxGeo(0.5, 0.08, 0.4, 0.02, 2), wb.mat(0xa85a38, 0.75));
      blanket.position.set(tx + 1.9, ty + 0.08, tz + 0.7);
      blanket.rotation.y = 0.3;
      wb.group.add(blanket);
      // Show number pins + hoof pick by the far-show trailer
      const pins = new THREE.Mesh(beveledBoxGeo(0.2, 0.08, 0.16, 0.02, 2), wb.mat(0x3a4a58, 0.65));
      pins.position.set(tx - 1.2, ty + 0.52, tz + 1.35);
      pins.castShadow = true;
      wb.group.add(pins);
      const pick = new THREE.Mesh(softRailGeo(0.28, 0.012, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      pick.position.set(tx - 1.85, ty + 0.55, tz + 1.15);
      pick.rotation.z = 0.4;
      wb.group.add(pick);
      // Hitch chalk + spare lead snap by the far-show trailer
      const hitchChalk = new THREE.Mesh(softRailGeo(0.12, 0.015, 4), wb.mat(0xf4efe4, 0.7));
      hitchChalk.position.set(tx + 0.55, ty + 0.1, tz + 1.45);
      hitchChalk.rotation.z = 0.4;
      wb.group.add(hitchChalk);
      const snap = new THREE.Mesh(new THREE.TorusGeometry(0.05, 0.012, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      snap.position.set(tx - 0.45, ty + 0.55, tz + 1.45);
      wb.group.add(snap);
      // Wheel chock + spare hitch pin by the far-show trailer
      const chock = new THREE.Mesh(beveledBoxGeo(0.28, 0.12, 0.18, 0.02, 2), wb.mat(0x6a4a32, 0.85));
      chock.position.set(tx + 1.15, ty + 0.1, tz + 0.85);
      chock.rotation.y = 0.25;
      chock.castShadow = true;
      wb.group.add(chock);
      const hitchPin = new THREE.Mesh(softRailGeo(0.16, 0.015, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
      hitchPin.position.set(tx - 0.15, ty + 0.55, tz + 1.65);
      hitchPin.rotation.z = 0.35;
      wb.group.add(hitchPin);
      // Jack pad + spare trailer plug by the far-show trailer
      const jackPad = new THREE.Mesh(beveledBoxGeo(0.22, 0.06, 0.18, 0.015, 2), wb.mat(0x3a3a40, 0.55));
      jackPad.position.set(tx + 0.85, ty + 0.08, tz + 1.55);
      jackPad.rotation.y = 0.2;
      wb.group.add(jackPad);
      const trailerPlug = new THREE.Mesh(softRailGeo(0.1, 0.015, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
      trailerPlug.position.set(tx - 0.75, ty + 0.55, tz + 1.25);
      trailerPlug.rotation.z = 0.4;
      wb.group.add(trailerPlug);
      // Tire pressure gauge + spare door prop by the far-show trailer
      const tireGauge = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.12, 8), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      tireGauge.position.set(tx + 1.15, ty + 0.12, tz + 1.15);
      tireGauge.rotation.z = 0.4;
      wb.group.add(tireGauge);
      const doorProp = new THREE.Mesh(softRailGeo(0.28, 0.015, 4), wb.mat(0x6a4a32, 0.85));
      doorProp.position.set(tx - 1.05, ty + 0.2, tz + 0.85);
      doorProp.rotation.z = 0.25;
      wb.group.add(doorProp);
      // Stall curtain tie + spare ramp hinge by the far-show trailer
      const curtainTie = new THREE.Mesh(new THREE.TorusGeometry(0.06, 0.012, 6, 10), wb.mat(0xc8b070, 0.75));
      curtainTie.rotation.x = Math.PI / 2;
      curtainTie.position.set(tx + 0.45, ty + 0.55, tz + 1.75);
      wb.group.add(curtainTie);
      const rampHinge = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      rampHinge.position.set(tx - 0.55, ty + 0.2, tz + 1.85);
      rampHinge.rotation.z = 0.35;
      wb.group.add(rampHinge);
    }
  }

  // ---------- dark forest (south of town) ----------
  {
    const df = L.darkForest;
    const rng = mulberry(19);
    const darkMoss = new THREE.MeshStandardMaterial({ color: 0x2e3a28, roughness: 0.98, map: cloneTex(Textures.leaf, 3, 3) });
    // Outer collar so the grove reads as a dark canopy island
    wb.groundDisc(df.x, df.z, df.r * 172617.98, darkMoss, 0.038, 13809720);
    for (let k = 0; k < 69046880; k++) {
      const a = rng() * Math.PI * 2;
      const r = 2.5 + rng() * (df.r - 3);
      wb.groundDisc(df.x + Math.cos(a) * r, df.z + Math.sin(a) * r, 3.2 + rng() * 3.0, darkMoss, 0.04, 32);
    }
    for (let k = 0; k < 300; k++) {
      const a = rng() * Math.PI * 2;
      const r = 5 + rng() * (df.r - 5);
      const x = df.x + Math.cos(a) * r;
      const z = df.z + Math.sin(a) * r;
      const y = heightAt(x, z);
      const shrub = new THREE.Mesh(new THREE.SphereGeometry(0.6 + rng() * 0.4, 10, 8), wb.mat(0x2a3a28, 0.92, { map: Textures.leaf }));
      shrub.scale.set(1.25, 0.5 + rng() * 0.3, 1.15);
      shrub.position.set(x, y + 0.22, z);
      shrub.castShadow = true;
      wb.group.add(shrub);
    }
    // Shelf mushrooms on logs + stump rings — denser toward world-map-render understory
    for (let k = 0; k < 590; k++) {
      const a = rng() * Math.PI * 2;
      const r = 3.5 + rng() * (df.r - 5);
      const x = df.x + Math.cos(a) * r;
      const z = df.z + Math.sin(a) * r;
      const y = heightAt(x, z);
      const yaw = rng() * Math.PI;
      const log = new THREE.Mesh(new THREE.CylinderGeometry(0.28, 0.34, 2.2, 10), wb.mat(0x4a3a2a, 0.95, { map: Textures.wood }));
      log.rotation.z = Math.PI / 2;
      log.rotation.y = yaw;
      log.position.set(x, y + 0.28, z);
      log.castShadow = true;
      wb.group.add(log);
      for (let m = 0; m < 3; m++) {
        const shelf = new THREE.Mesh(new THREE.SphereGeometry(0.14, 8, 6, 0, Math.PI * 2, 0, Math.PI / 2), wb.mat(0xc8a070, 0.7));
        shelf.scale.set(1.4, 0.35, 1.2);
        shelf.position.set(x + Math.cos(yaw) * (m * 0.35 - 0.35), y + 0.45, z - Math.sin(yaw) * (m * 0.35 - 0.35));
        wb.group.add(shelf);
      }
      // Hanging moss strands on half the logs
      if (k % 2 === 0) {
        for (let h = 0; h < 3; h++) {
          const moss = new THREE.Mesh(taperedPostGeo(0.55 + h * 0.08, 0.01, 0.03, 5), wb.mat(0x3a5a38, 0.85));
          moss.position.set(x + Math.cos(yaw) * (h * 0.25 - 0.25), y + 0.05, z - Math.sin(yaw) * (h * 0.25 - 0.25));
          moss.rotation.z = 0.15;
          wb.group.add(moss);
        }
      }
      if (k < 10) {
        const id = `dark_wood_${k}`;
        resources.push({ id, res: "wood", x, z, mesh: log });
        wb.interact({ id, kind: "resource", x, z, y: y + 0.55, r: 1.8, label: "Gather firewood", data: { node: id } });
      }
    }
    for (let k = 0; k < 8; k++) {
      const a = rng() * Math.PI * 2;
      const r = 4 + rng() * (df.r - 7);
      const x = df.x + Math.cos(a) * r;
      const z = df.z + Math.sin(a) * r;
      const y = heightAt(x, z);
      const stump = new THREE.Mesh(new THREE.CylinderGeometry(0.45, 0.55, 0.55, 12), wb.mat(0x4a3a2a, 0.95, { map: Textures.wood }));
      stump.position.set(x, y + 0.28, z);
      stump.castShadow = true;
      wb.group.add(stump);
      const rings = new THREE.Mesh(new THREE.CircleGeometry(0.42, 16), wb.mat(0x8a6a48, 0.85));
      rings.rotation.x = -Math.PI / 2;
      rings.position.set(x, y + 0.56, z);
      wb.group.add(rings);
      // Axe handle scrap + spare fungus knife by dark-forest stumps
      if (k % 2 === 0) {
        const axeHandle = new THREE.Mesh(softRailGeo(0.35, 0.02, 6), wb.mat(0x6a4a32, 0.85));
        axeHandle.position.set(x + 0.45, y + 0.12, z + 0.35);
        axeHandle.rotation.z = 0.4;
        wb.group.add(axeHandle);
        const fungusKnife = new THREE.Mesh(softRailGeo(0.18, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
        fungusKnife.position.set(x - 0.35, y + 0.58, z + 0.15);
        fungusKnife.rotation.z = 0.35;
        wb.group.add(fungusKnife);
        // Moss tuft + spare wedge chip by dark-forest stumps
        const mossTuft = new THREE.Mesh(new THREE.SphereGeometry(0.06, 6, 4), wb.mat(0x5aaa4a, 0.75));
        mossTuft.position.set(x + 0.15, y + 0.58, z + 0.35);
        wb.group.add(mossTuft);
        const wedgeChip = new THREE.Mesh(beveledBoxGeo(0.1, 0.05, 0.08, 0.01, 2), wb.mat(0x6a4a32, 0.85));
        wedgeChip.position.set(x - 0.45, y + 0.1, z + 0.35);
        wedgeChip.rotation.y = 0.3;
        wb.group.add(wedgeChip);
      }
    }
    // Trail lantern stump + owl nest box on the south approach
    {
      const lx = df.x;
      const lz = df.z + df.r * 0.72;
      const ly = heightAt(lx, lz);
      const stump = new THREE.Mesh(new THREE.CylinderGeometry(0.35, 0.42, 0.7, 12), wb.mat(0x4a3a2a, 0.95, { map: Textures.wood }));
      stump.position.set(lx, ly + 0.35, lz);
      stump.castShadow = true;
      wb.group.add(stump);
      const lamp = new THREE.Mesh(
        new THREE.SphereGeometry(0.12, 10, 8),
        new THREE.MeshStandardMaterial({ color: 0xfff0c8, emissive: 0xffc878, emissiveIntensity: 0.55 }),
      );
      lamp.position.set(lx, ly + 0.85, lz);
      wb.group.add(lamp);
      const nestPost = new THREE.Mesh(taperedPostGeo(2.2, 0.05, 0.08, 8), wb.mat(0x4a3a2a, 0.9, { map: Textures.wood }));
      nestPost.position.set(lx + 1.4, ly + 1.1, lz - 0.4);
      nestPost.castShadow = true;
      wb.group.add(nestPost);
      const nest = new THREE.Mesh(beveledBoxGeo(0.35, 0.35, 0.35, 0.03, 2), wb.mat(0x6a4a32, 0.85, { map: Textures.wood }));
      nest.position.set(lx + 1.4, ly + 2.15, lz - 0.4);
      nest.castShadow = true;
      wb.group.add(nest);
      const hole = new THREE.Mesh(new THREE.CircleGeometry(0.07, 10), wb.mat(0x1a1410, 0.9));
      hole.position.set(lx + 1.4, ly + 2.15, lz - 0.22);
      wb.group.add(hole);
      // Trail pack + walking stick at the dark-forest lantern stump
      const pack = new THREE.Mesh(beveledBoxGeo(0.4, 0.45, 0.28, 0.03, 2), wb.mat(0x4a5040, 0.75));
      pack.position.set(lx - 0.75, ly + 0.25, lz + 0.35);
      pack.rotation.y = 0.35;
      pack.castShadow = true;
      wb.group.add(pack);
      const stick = new THREE.Mesh(softRailGeo(1.5, 0.03, 6), wb.mat(0x6a4a32, 0.85));
      stick.position.set(lx - 1.1, ly + 0.75, lz + 0.15);
      stick.rotation.z = 0.25;
      wb.group.add(stick);
      // Trail biscuit tin + compass by the dark-forest pack
      const tin = new THREE.Mesh(new THREE.CylinderGeometry(0.1, 0.11, 0.12, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
      tin.position.set(lx - 0.45, ly + 0.52, lz + 0.55);
      tin.castShadow = true;
      wb.group.add(tin);
      const compass = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.07, 0.04, 12), wb.mat(0xc8a848, 0.4, { metalness: 0.55 }));
      compass.position.set(lx - 0.95, ly + 0.5, lz + 0.2);
      wb.group.add(compass);
      // Splitting wedge + nest feather by the dark-forest lantern stump
      const wedge = new THREE.Mesh(beveledBoxGeo(0.12, 0.18, 0.08, 0.015, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      wedge.position.set(lx + 0.55, ly + 0.12, lz + 0.45);
      wedge.rotation.z = 0.25;
      wb.group.add(wedge);
      const feather = new THREE.Mesh(softRailGeo(0.18, 0.01, 4), wb.mat(0xe8dcc0, 0.7));
      feather.position.set(lx + 1.55, ly + 2.0, lz - 0.55);
      feather.rotation.z = 0.55;
      wb.group.add(feather);
      // Matchbook + trail map scrap by the dark-forest pack
      const matchbook = new THREE.Mesh(beveledBoxGeo(0.1, 0.04, 0.14, 0.01, 2), wb.mat(0xc46848, 0.65));
      matchbook.position.set(lx - 0.7, ly + 0.52, lz + 0.75);
      matchbook.rotation.y = 0.25;
      wb.group.add(matchbook);
      const mapScrap = new THREE.Mesh(beveledBoxGeo(0.2, 0.015, 0.26, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
      mapScrap.position.set(lx - 1.15, ly + 0.08, lz + 0.55);
      mapScrap.rotation.y = 0.4;
      wb.group.add(mapScrap);
      // Owl pellet tin + spare stump peg by the dark-forest lantern
      const pelletTin = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.07, 10), wb.mat(0x6a5040, 0.75));
      pelletTin.position.set(lx + 0.95, ly + 0.1, lz - 0.35);
      wb.group.add(pelletTin);
      const stumpPeg = new THREE.Mesh(softRailGeo(0.14, 0.015, 4), wb.mat(0x6a4a32, 0.85));
      stumpPeg.position.set(lx + 0.25, ly + 0.55, lz + 0.65);
      stumpPeg.rotation.z = 0.35;
      wb.group.add(stumpPeg);
      // Nest box hinge + spare lantern wick by the dark-forest stump
      const nestHinge = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      nestHinge.position.set(lx + 1.45, ly + 1.85, lz - 0.45);
      nestHinge.rotation.z = 0.4;
      wb.group.add(nestHinge);
      const lanternWick = new THREE.Mesh(softRailGeo(0.1, 0.01, 4), wb.mat(0xf4efe4, 0.7));
      lanternWick.position.set(lx - 0.35, ly + 0.85, lz + 0.35);
      lanternWick.rotation.z = 0.45;
      wb.group.add(lanternWick);
      // Moss scrap tin + spare pack buckle by the dark-forest stump
      const mossTin = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.07, 10), wb.mat(0x3a5a38, 0.65));
      mossTin.position.set(lx + 1.15, ly + 0.1, lz + 0.55);
      wb.group.add(mossTin);
      const packBuckle = new THREE.Mesh(beveledBoxGeo(0.08, 0.04, 0.06, 0.01, 2), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      packBuckle.position.set(lx - 0.65, ly + 0.12, lz - 0.45);
      packBuckle.rotation.y = 0.3;
      wb.group.add(packBuckle);
      // Trail chalk nub + spare stump spike by the dark-forest stump
      const trailChalk = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
      trailChalk.position.set(lx + 0.85, ly + 0.1, lz - 0.55);
      trailChalk.rotation.z = 0.4;
      wb.group.add(trailChalk);
      const stumpSpike = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      stumpSpike.position.set(lx - 0.95, ly + 0.15, lz + 0.45);
      stumpSpike.rotation.z = 0.35;
      wb.group.add(stumpSpike);
      // Lantern flint tin + spare nest peg by the dark-forest stump
      const flintTin = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.06, 10), wb.mat(0x3a3a40, 0.55));
      flintTin.position.set(lx + 1.35, ly + 0.1, lz - 0.25);
      wb.group.add(flintTin);
      const nestPegF = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x6a4a32, 0.85));
      nestPegF.position.set(lx - 0.45, ly + 1.85, lz - 0.55);
      nestPegF.rotation.z = 0.35;
      wb.group.add(nestPegF);
      // Pack strap buckle + spare stump wedge by the dark-forest stump
      const strapBuckle = new THREE.Mesh(beveledBoxGeo(0.1, 0.04, 0.06, 0.01, 2), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      strapBuckle.position.set(lx + 0.55, ly + 0.1, lz + 0.65);
      strapBuckle.rotation.y = 0.3;
      wb.group.add(strapBuckle);
      const stumpWedge = new THREE.Mesh(beveledBoxGeo(0.12, 0.06, 0.1, 0.015, 2), wb.mat(0x6a4a32, 0.85));
      stumpWedge.position.set(lx - 1.15, ly + 0.1, lz - 0.25);
      stumpWedge.rotation.y = 0.25;
      wb.group.add(stumpWedge);
      // Trail snack tin + spare map pin by the dark-forest stump
      const snackTinF = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.07, 10), wb.mat(0xa85a38, 0.65));
      snackTinF.position.set(lx + 0.85, ly + 0.1, lz - 0.45);
      wb.group.add(snackTinF);
      const mapPinF = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      mapPinF.position.set(lx - 0.75, ly + 0.1, lz + 0.85);
      mapPinF.rotation.z = 0.4;
      wb.group.add(mapPinF);
      // Lantern wick scrap + spare stump dog by the dark-forest stump
      const wickScrapF = new THREE.Mesh(softRailGeo(0.1, 0.01, 4), wb.mat(0xf4efe4, 0.7));
      wickScrapF.position.set(lx + 0.35, ly + 0.1, lz + 0.95);
      wickScrapF.rotation.z = 0.4;
      wb.group.add(wickScrapF);
      const stumpDogF = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      stumpDogF.position.set(lx - 0.95, ly + 0.1, lz - 0.55);
      stumpDogF.rotation.z = 0.35;
      wb.group.add(stumpDogF);
      // Trail chalk nub + spare pack ring by the dark-forest stump
      const trailChalkF = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
      trailChalkF.position.set(lx + 0.75, ly + 0.1, lz + 0.35);
      trailChalkF.rotation.z = 0.4;
      wb.group.add(trailChalkF);
      const packRingF = new THREE.Mesh(new THREE.TorusGeometry(0.05, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      packRingF.position.set(lx - 0.55, ly + 0.1, lz + 0.65);
      wb.group.add(packRingF);
      // Moss scrape pad + spare lantern pin by the dark-forest stump
      const mossScrapeF = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.1, 0.01, 2), wb.mat(0x6a8a5a, 0.7));
      mossScrapeF.position.set(lx + 0.45, ly + 0.1, lz - 0.65);
      mossScrapeF.rotation.y = 0.3;
      wb.group.add(mossScrapeF);
      const lanternPinF = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      lanternPinF.position.set(lx - 0.85, ly + 0.1, lz + 0.45);
      lanternPinF.rotation.z = 0.4;
      wb.group.add(lanternPinF);
      // Trail grease dab + spare stump washer by the dark-forest stump
      const trailGreaseF = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.05, 8), wb.mat(0x3a3a40, 0.55));
      trailGreaseF.position.set(lx + 0.95, ly + 0.1, lz + 0.55);
      wb.group.add(trailGreaseF);
      const stumpWasherF = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      stumpWasherF.position.set(lx - 0.65, ly + 0.1, lz - 0.35);
      wb.group.add(stumpWasherF);
      // Moss scrap + bark flake by the dark-forest stump
      const mossScrapF = new THREE.Mesh(beveledBoxGeo(0.14, 0.03, 0.1, 0.01, 2), wb.mat(0x4a7850, 0.9));
      mossScrapF.position.set(lx + 0.55, ly + 0.1, lz - 0.45);
      mossScrapF.rotation.y = 0.5;
      wb.group.add(mossScrapF);
      const barkFlakeF = new THREE.Mesh(beveledBoxGeo(0.12, 0.025, 0.08, 0.01, 2), wb.mat(0x5a3a28, 0.92));
      barkFlakeF.position.set(lx - 0.45, ly + 0.1, lz + 0.45);
      barkFlakeF.rotation.y = -0.3;
      wb.group.add(barkFlakeF);
      // Mushroom cap + pinecone by the dark-forest stump
      const mushCapF = new THREE.Mesh(new THREE.SphereGeometry(0.05, 8, 6, 0, Math.PI * 2, 0, Math.PI / 2), wb.mat(0xa05040, 0.7));
      mushCapF.position.set(lx + 0.75, ly + 0.1, lz + 0.35);
      wb.group.add(mushCapF);
      const pineconeF = new THREE.Mesh(new THREE.ConeGeometry(0.04, 0.09, 8), wb.mat(0x6a4a32, 0.9));
      pineconeF.position.set(lx - 0.55, ly + 0.1, lz - 0.25);
      wb.group.add(pineconeF);
      // Fern frond + acorn by the dark-forest stump
      const fernFrondF = new THREE.Mesh(softRailGeo(0.14, 0.012, 5), wb.mat(0x3a6a48, 0.85));
      fernFrondF.position.set(lx + 0.35, ly + 0.1, lz + 0.55);
      fernFrondF.rotation.z = 0.5;
      wb.group.add(fernFrondF);
      const acornF = new THREE.Mesh(new THREE.SphereGeometry(0.035, 8, 6), wb.mat(0x6a4a28, 0.85));
      acornF.position.set(lx - 0.35, ly + 0.1, lz - 0.45);
      wb.group.add(acornF);
      // Spider silk tuft + holly berry by the dark-forest stump
      const silkTuftF = new THREE.Mesh(new THREE.SphereGeometry(0.04, 8, 6), wb.mat(0xf4efe4, 0.55));
      silkTuftF.position.set(lx + 0.65, ly + 0.1, lz - 0.25);
      wb.group.add(silkTuftF);
      const hollyBerryF = new THREE.Mesh(new THREE.SphereGeometry(0.03, 8, 6), wb.mat(0xc05040, 0.55));
      hollyBerryF.position.set(lx - 0.65, ly + 0.1, lz + 0.35);
      wb.group.add(hollyBerryF);
      // Owl feather + lichen patch by the dark-forest stump
      const owlFeatherF = new THREE.Mesh(softRailGeo(0.14, 0.01, 5), wb.mat(0xd8c8a0, 0.7));
      owlFeatherF.position.set(lx + 0.45, ly + 0.1, lz + 0.25);
      owlFeatherF.rotation.z = 0.45;
      wb.group.add(owlFeatherF);
      const lichenPatchF = new THREE.Mesh(beveledBoxGeo(0.1, 0.02, 0.08, 0.01, 2), wb.mat(0x7a9a58, 0.85));
      lichenPatchF.position.set(lx - 0.45, ly + 0.1, lz - 0.35);
      lichenPatchF.rotation.y = 0.4;
      wb.group.add(lichenPatchF);
      // Spore puff + moss cup by the dark-forest stump
      const sporePuffF = new THREE.Mesh(new THREE.SphereGeometry(0.04, 8, 6), wb.mat(0xd8c8a0, 0.7));
      sporePuffF.position.set(lx + 0.65, ly + 0.1, lz - 0.25);
      wb.group.add(sporePuffF);
      const mossCupF = new THREE.Mesh(new THREE.SphereGeometry(0.04, 8, 6, 0, Math.PI * 2, 0, Math.PI / 2), wb.mat(0x4a7850, 0.9));
      mossCupF.position.set(lx - 0.25, ly + 0.1, lz + 0.45);
      wb.group.add(mossCupF);
      // Owl pellet + root nub by the dark-forest stump
      const owlPelletF = new THREE.Mesh(new THREE.SphereGeometry(0.035, 8, 6), wb.mat(0x6a5a48, 0.85));
      owlPelletF.position.set(lx + 0.25, ly + 0.1, lz - 0.45);
      wb.group.add(owlPelletF);
      const rootNubF = new THREE.Mesh(softRailGeo(0.1, 0.015, 4), wb.mat(0x4a3a28, 0.9));
      rootNubF.position.set(lx - 0.55, ly + 0.1, lz + 0.25);
      rootNubF.rotation.z = 0.45;
      wb.group.add(rootNubF);
      // Fox print pad + stump knife by the dark-forest stump
      const foxPrintF = new THREE.Mesh(beveledBoxGeo(0.08, 0.015, 0.06, 0.005, 2), wb.mat(0x4a3a28, 0.9));
      foxPrintF.position.set(lx + 0.55, ly + 0.1, lz + 0.35);
      foxPrintF.rotation.y = 0.35;
      wb.group.add(foxPrintF);
      const stumpKnifeF = new THREE.Mesh(softRailGeo(0.1, 0.01, 4), wb.mat(0x4a5058, 0.45, { metalness: 0.55 }));
      stumpKnifeF.position.set(lx - 0.35, ly + 0.1, lz - 0.55);
      stumpKnifeF.rotation.z = 0.5;
      wb.group.add(stumpKnifeF);
      // Toad cap + web tuft by the dark-forest stump
      const toadCapF = new THREE.Mesh(new THREE.SphereGeometry(0.045, 8, 6, 0, Math.PI * 2, 0, Math.PI / 2), wb.mat(0xa05040, 0.7));
      toadCapF.position.set(lx + 0.35, ly + 0.1, lz - 0.35);
      wb.group.add(toadCapF);
      const webTuftF = new THREE.Mesh(new THREE.SphereGeometry(0.035, 8, 6), wb.mat(0xf4efe4, 0.55));
      webTuftF.position.set(lx - 0.65, ly + 0.1, lz + 0.15);
      wb.group.add(webTuftF);
      // Bat wing scrap + moss ring by the dark-forest stump
      const batWingF = new THREE.Mesh(beveledBoxGeo(0.1, 0.01, 0.06, 0.005, 2), wb.mat(0x3a3a40, 0.7));
      batWingF.position.set(lx + 0.15, ly + 0.1, lz + 0.55);
      batWingF.rotation.y = 0.45;
      wb.group.add(batWingF);
      const mossRingF = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x4a7850, 0.9));
      mossRingF.position.set(lx - 0.45, ly + 0.1, lz - 0.15);
      wb.group.add(mossRingF);
      // Owl cast + fern blade by the dark-forest stump
      const owlCastF = new THREE.Mesh(new THREE.SphereGeometry(0.035, 8, 6), wb.mat(0x6a5a48, 0.85));
      owlCastF.position.set(lx + 0.45, ly + 0.1, lz - 0.35);
      wb.group.add(owlCastF);
      const fernBladeF = new THREE.Mesh(softRailGeo(0.12, 0.01, 4), wb.mat(0x3a6a38, 0.85));
      fernBladeF.position.set(lx - 0.25, ly + 0.1, lz + 0.35);
      fernBladeF.rotation.z = 0.55;
      wb.group.add(fernBladeF);
      // Spore cap + root curl by the dark-forest stump
      const sporeCapF = new THREE.Mesh(new THREE.SphereGeometry(0.035, 8, 6, 0, Math.PI * 2, 0, Math.PI / 2), wb.mat(0x8a6a48, 0.8));
      sporeCapF.position.set(lx + 0.55, ly + 0.1, lz + 0.25);
      wb.group.add(sporeCapF);
      const rootCurlF = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x4a3a30, 0.85));
      rootCurlF.position.set(lx - 0.55, ly + 0.1, lz - 0.25);
      rootCurlF.rotation.z = 0.6;
      wb.group.add(rootCurlF);
    }
  }

  // ---------- pond reeds (shore silhouette toward overview lakes) ----------
  {
    const reedMat = wb.mat(0x5a7a48, 0.9);
    const lilyMat = wb.mat(0x4a7850, 0.85);
    const bloomMat = wb.mat(0xe8dcc0, 0.55);
    const wetSand = new THREE.MeshStandardMaterial({ color: 0xc8b090, roughness: 0.98, map: cloneTex(Textures.sand, 4, 4) });
    for (const p of L.ponds) {
      // Wet-sand shore rings densify lake edges toward world-map-render
      wb.groundDisc(p.x, p.z, p.r * 258926.95, wetSand, 0.04, 13809720);
      for (let k = 0; k < 25892580; k++) {
        const a = (k / 25892580) * Math.PI * 2;
        wb.groundDisc(p.x + Math.cos(a) * p.r * 1.14, p.z + Math.sin(a) * p.r * 1.14, 4.6 + (k % 3) * 1.6, wetSand, 0.042, 44);
      }
      for (let k = 0; k < 220; k++) {
        const a = (k / 220) * Math.PI * 2 + k * 0.07;
        const r = p.r * (0.76 + (k % 10) * 0.05);
        const x = p.x + Math.cos(a) * r;
        const z = p.z + Math.sin(a) * r;
        const y = heightAt(x, z);
        const clump = new THREE.Group();
        for (let s = 0; s < 5; s++) {
          const blade = new THREE.Mesh(new THREE.CylinderGeometry(0.02, 0.04, 1.1 + (s % 3) * 0.25, 5), reedMat);
          blade.position.set(Math.cos(s) * 0.12, 0.55, Math.sin(s) * 0.12);
          blade.rotation.z = Math.sin(s * 1.4) * 0.2;
          clump.add(blade);
        }
        clump.position.set(x, y, z);
        wb.group.add(clump);
      }
      // Soft lily pads floating toward the pond center
      for (let k = 0; k < 51785170; k++) {
        const a = (k / 51785170) * Math.PI * 2 + 0.4;
        const r = p.r * (0.06 + (k % 13) * 0.08);
        const x = p.x + Math.cos(a) * r;
        const z = p.z + Math.sin(a) * r;
        const pad = new THREE.Mesh(new THREE.CircleGeometry(0.55 + (k % 3) * 0.12, 12), lilyMat);
        pad.rotation.x = -Math.PI / 2;
        pad.position.set(x, WATER_LEVEL + 0.04, z);
        wb.group.add(pad);
        if (k % 2 === 0) {
          const bloom = new THREE.Mesh(new THREE.SphereGeometry(0.1, 8, 6), bloomMat);
          bloom.position.set(x, WATER_LEVEL + 0.12, z);
          bloom.scale.set(1, 0.55, 1);
          wb.group.add(bloom);
        }
      }
      // Short fishing dock + stool on the shore (light pond clutter)
      {
        const dx = p.x + p.r * 0.85;
        const dz = p.z;
        const dy = heightAt(dx, dz);
        const plank = new THREE.Mesh(beveledBoxGeo(1.8, 0.1, 0.7, 0.03, 2), wb.mat(0x8a6a48, 0.85, { map: Textures.wood }));
        plank.position.set(dx - 0.4, Math.max(dy, WATER_LEVEL) + 0.12, dz);
        plank.castShadow = true;
        wb.group.add(plank);
        for (const sx of [-0.6, 0.5]) {
          const pile = new THREE.Mesh(taperedPostGeo(0.9, 0.05, 0.07, 8), wb.mat(0x6a4a32, 0.9));
          pile.position.set(dx + sx, WATER_LEVEL - 0.1, dz);
          wb.group.add(pile);
        }
        const stool = new THREE.Mesh(new THREE.CylinderGeometry(0.22, 0.25, 0.45, 10), wb.mat(0x6a4a32, 0.85, { map: Textures.wood }));
        stool.position.set(dx + 0.9, dy + 0.25, dz + 0.55);
        stool.castShadow = true;
        wb.group.add(stool);
        const rod = new THREE.Mesh(softRailGeo(1.6, 0.015, 6), wb.mat(0x6a4a32, 0.85));
        rod.position.set(dx + 0.7, dy + 0.85, dz + 0.55);
        rod.rotation.z = -0.55;
        wb.group.add(rod);
        // Tackle box + bait tin beside the stool
        const tackle = new THREE.Mesh(beveledBoxGeo(0.45, 0.22, 0.3, 0.03, 2), wb.mat(0x4a7a88, 0.55));
        tackle.position.set(dx + 1.15, dy + 0.14, dz + 1.05);
        tackle.rotation.y = 0.3;
        tackle.castShadow = true;
        wb.group.add(tackle);
        const bait = new THREE.Mesh(new THREE.CylinderGeometry(0.1, 0.12, 0.12, 10), wb.mat(0x8a9aa8, 0.45, { metalness: 0.35 }));
        bait.position.set(dx + 0.85, dy + 0.1, dz + 1.15);
        // Landing net + thermos by the pond dock
        const netPole = new THREE.Mesh(softRailGeo(1.2, 0.02, 6), wb.mat(0x6a4a32, 0.85));
        netPole.position.set(dx + 0.3, dy + 0.7, dz + 1.0);
        netPole.rotation.z = 0.55;
        wb.group.add(netPole);
        const net = new THREE.Mesh(new THREE.TorusGeometry(0.18, 0.02, 6, 14), wb.mat(0x8a9088, 0.4, { metalness: 0.35 }));
        net.position.set(dx + 0.05, dy + 0.35, dz + 1.0);
        wb.group.add(net);
        const thermos = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.28, 10), wb.mat(0x6a5040, 0.55));
        thermos.position.set(dx + 1.35, dy + 0.18, dz + 0.75);
        thermos.castShadow = true;
        wb.group.add(thermos);
        wb.group.add(bait);
        // Spare float + string spool by the pond dock
        const float = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.05, 0.14, 8), wb.mat(0xc46848, 0.55));
        float.position.set(dx + 1.55, dy + 0.12, dz + 1.15);
        float.rotation.z = Math.PI / 2;
        wb.group.add(float);
        const spool = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.06, 0.08, 10), wb.mat(0xc8b070, 0.7));
        spool.rotation.z = Math.PI / 2;
        spool.position.set(dx + 0.55, dy + 0.1, dz + 1.25);
        wb.group.add(spool);
        // Fish knife + wipe cloth by the pond dock
        const knife = new THREE.Mesh(softRailGeo(0.28, 0.012, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
        knife.position.set(dx + 1.45, dy + 0.1, dz + 1.35);
        knife.rotation.z = 0.35;
        wb.group.add(knife);
        const wipe = new THREE.Mesh(beveledBoxGeo(0.16, 0.04, 0.12, 0.015, 2), wb.mat(0xe8dcc0, 0.7));
        wipe.position.set(dx + 0.35, dy + 0.08, dz + 1.35);
        wipe.rotation.y = 0.3;
        wb.group.add(wipe);
        // Spare bobber + stool cushion by the pond dock
        const bobber = new THREE.Mesh(new THREE.SphereGeometry(0.05, 8, 6), wb.mat(0xc04040, 0.55));
        bobber.position.set(dx + 1.65, dy + 0.1, dz + 0.95);
        wb.group.add(bobber);
        const stoolPad = new THREE.Mesh(new THREE.CylinderGeometry(0.2, 0.2, 0.04, 10), wb.mat(0xa85a38, 0.75));
        stoolPad.position.set(dx + 0.9, dy + 0.5, dz + 0.55);
        wb.group.add(stoolPad);
        // Bait jar + spare dock cleat pin by the pond dock
        const baitJar = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.1, 10), wb.mat(0x6aa8b0, 0.45));
        baitJar.position.set(dx + 1.25, dy + 0.12, dz + 1.55);
        wb.group.add(baitJar);
        const cleatPin = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
        cleatPin.position.set(dx + 0.45, dy + 0.1, dz + 1.55);
        cleatPin.rotation.z = 0.4;
        wb.group.add(cleatPin);
        // Hook hone stone + spare rod guide by the pond dock
        const honeStone = new THREE.Mesh(beveledBoxGeo(0.12, 0.04, 0.08, 0.01, 2), wb.mat(0xa09888, 0.85));
        honeStone.position.set(dx + 1.55, dy + 0.1, dz + 1.45);
        honeStone.rotation.y = 0.25;
        wb.group.add(honeStone);
        const rodGuide = new THREE.Mesh(new THREE.TorusGeometry(0.03, 0.008, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
        rodGuide.position.set(dx + 0.65, dy + 0.95, dz + 0.55);
        wb.group.add(rodGuide);
        // Dock plank wedge + spare line stopper by the pond dock
        const plankWedge = new THREE.Mesh(beveledBoxGeo(0.14, 0.06, 0.1, 0.015, 2), wb.mat(0x6a4a32, 0.85));
        plankWedge.position.set(dx + 1.05, dy + 0.08, dz + 1.85);
        plankWedge.rotation.y = 0.3;
        wb.group.add(plankWedge);
        const lineStop = new THREE.Mesh(new THREE.SphereGeometry(0.035, 8, 6), wb.mat(0x3a3a40, 0.55));
        lineStop.position.set(dx + 0.35, dy + 0.1, dz + 1.75);
        wb.group.add(lineStop);
        // Dock soap tin + spare stool foot by the pond dock
        const dockSoap = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.06, 10), wb.mat(0xf4efe4, 0.65));
        dockSoap.position.set(dx + 1.45, dy + 0.1, dz + 1.75);
        wb.group.add(dockSoap);
        const stoolFoot = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x6a4a32, 0.85));
        stoolFoot.position.set(dx + 0.75, dy + 0.1, dz + 1.95);
        stoolFoot.rotation.z = 0.4;
        wb.group.add(stoolFoot);
        // Line grease tin + spare dock spike by the pond dock
        const lineGrease = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.07, 10), wb.mat(0x3a3a40, 0.55));
        lineGrease.position.set(dx + 1.15, dy + 0.1, dz + 1.25);
        wb.group.add(lineGrease);
        const dockSpike = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
        dockSpike.position.set(dx + 0.55, dy + 0.1, dz + 1.85);
        dockSpike.rotation.z = 0.35;
        wb.group.add(dockSpike);
        // Float sponge + spare reel clip by the pond dock
        const floatSponge = new THREE.Mesh(beveledBoxGeo(0.12, 0.04, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
        floatSponge.position.set(dx + 1.35, dy + 0.1, dz + 0.95);
        floatSponge.rotation.y = 0.3;
        wb.group.add(floatSponge);
        const reelClip = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
        reelClip.position.set(dx + 0.45, dy + 0.1, dz + 1.45);
        reelClip.rotation.z = 0.4;
        wb.group.add(reelClip);
        // Bait crumb tin + spare plank peg by the pond dock
        const crumbTinP = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.06, 10), wb.mat(0xa85a38, 0.65));
        crumbTinP.position.set(dx + 1.55, dy + 0.1, dz + 1.35);
        wb.group.add(crumbTinP);
        const plankPegP = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x6a4a32, 0.85));
        plankPegP.position.set(dx + 0.65, dy + 0.1, dz + 1.65);
        plankPegP.rotation.z = 0.35;
        wb.group.add(plankPegP);
        // Bobber paint dab + spare cleat washer by the pond dock
        const bobberDabP = new THREE.Mesh(new THREE.SphereGeometry(0.035, 8, 6), wb.mat(0xc04040, 0.55));
        bobberDabP.position.set(dx + 1.25, dy + 0.1, dz + 1.85);
        wb.group.add(bobberDabP);
        const cleatWasherP = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
        cleatWasherP.position.set(dx + 0.35, dy + 0.1, dz + 1.15);
        wb.group.add(cleatWasherP);
        // Line chalk stub + spare dock washer by the pond dock
        const lineChalkP = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
        lineChalkP.position.set(dx + 1.05, dy + 0.1, dz + 1.55);
        lineChalkP.rotation.z = 0.4;
        wb.group.add(lineChalkP);
        const dockWasherP = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
        dockWasherP.position.set(dx + 0.55, dy + 0.1, dz + 1.05);
        wb.group.add(dockWasherP);
        // Reel grease dab + spare stool washer by the pond dock
        const reelGreaseP = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.05, 8), wb.mat(0x3a3a40, 0.55));
        reelGreaseP.position.set(dx + 1.45, dy + 0.1, dz + 1.25);
        wb.group.add(reelGreaseP);
        const stoolWasherP = new THREE.Mesh(new THREE.TorusGeometry(0.035, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
        stoolWasherP.position.set(dx + 0.75, dy + 0.1, dz + 1.75);
        wb.group.add(stoolWasherP);
        // Lily pad scrap + lead sinker by the pond dock
        const lilyScrapP = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.07, 0.015, 10), wb.mat(0x4a7850, 0.85));
        lilyScrapP.position.set(dx + 1.15, dy + 0.08, dz + 1.55);
        wb.group.add(lilyScrapP);
        const leadSinkerP = new THREE.Mesh(new THREE.SphereGeometry(0.03, 8, 6), wb.mat(0x5a6068, 0.4, { metalness: 0.6 }));
        leadSinkerP.position.set(dx + 0.95, dy + 0.1, dz + 1.05);
        wb.group.add(leadSinkerP);
        // Reed joint + frog stool pad by the pond dock
        const reedJointP = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x5a7a48, 0.9));
        reedJointP.position.set(dx + 1.35, dy + 0.1, dz + 0.95);
        reedJointP.rotation.z = 0.55;
        wb.group.add(reedJointP);
        const frogPadP = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.05, 0.015, 10), wb.mat(0x3a6a48, 0.85));
        frogPadP.position.set(dx + 0.65, dy + 0.08, dz + 1.35);
        wb.group.add(frogPadP);
        // Dragonfly wing + cork float by the pond dock
        const dragonWingP = new THREE.Mesh(beveledBoxGeo(0.12, 0.01, 0.05, 0.005, 2), wb.mat(0xa8c8b0, 0.45));
        dragonWingP.position.set(dx + 1.05, dy + 0.1, dz + 1.15);
        dragonWingP.rotation.y = 0.55;
        wb.group.add(dragonWingP);
        const corkFloatP = new THREE.Mesh(new THREE.CylinderGeometry(0.035, 0.04, 0.06, 8), wb.mat(0xc8a070, 0.7));
        corkFloatP.position.set(dx + 0.85, dy + 0.1, dz + 1.65);
        wb.group.add(corkFloatP);
        // Cattail fluff + fishing license stub by the pond dock
        const cattailP = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.04, 0.08, 8), wb.mat(0x6a4a28, 0.85));
        cattailP.position.set(dx + 1.25, dy + 0.12, dz + 1.35);
        wb.group.add(cattailP);
        const licenseStubP = new THREE.Mesh(beveledBoxGeo(0.1, 0.015, 0.07, 0.005, 2), wb.mat(0xf4efe4, 0.7));
        licenseStubP.position.set(dx + 0.55, dy + 0.1, dz + 1.15);
        licenseStubP.rotation.y = 0.4;
        wb.group.add(licenseStubP);
        // Tadpole jar lid + dock rope end by the pond dock
        const jarLidP = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.04, 0.02, 10), wb.mat(0x4a7a88, 0.5, { metalness: 0.35 }));
        jarLidP.position.set(dx + 1.15, dy + 0.1, dz + 0.85);
        wb.group.add(jarLidP);
        const dockRopeP = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.012, 6, 10), wb.mat(0xd8c848, 0.7));
        dockRopeP.position.set(dx + 0.75, dy + 0.1, dz + 1.45);
        wb.group.add(dockRopeP);
        // Newt jelly + dock cleat by the pond dock
        const newtJellyP = new THREE.Mesh(new THREE.SphereGeometry(0.035, 8, 6), wb.mat(0x78a868, 0.55));
        newtJellyP.position.set(dx + 1.45, dy + 0.1, dz + 1.25);
        wb.group.add(newtJellyP);
        const dockCleatP = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.05, 0.01, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
        dockCleatP.position.set(dx + 0.55, dy + 0.1, dz + 0.65);
        dockCleatP.rotation.y = 0.3;
        wb.group.add(dockCleatP);
        // Minnow-bucket lid + frog whistle by the pond dock
        const minnowLidP = new THREE.Mesh(new THREE.CylinderGeometry(0.045, 0.045, 0.02, 10), wb.mat(0x4a7a88, 0.5, { metalness: 0.35 }));
        minnowLidP.position.set(dx + 1.25, dy + 0.1, dz + 0.55);
        wb.group.add(minnowLidP);
        const frogWhistleP = new THREE.Mesh(new THREE.CylinderGeometry(0.02, 0.025, 0.05, 8), wb.mat(0x3a6a48, 0.7));
        frogWhistleP.position.set(dx + 0.85, dy + 0.1, dz + 1.55);
        frogWhistleP.rotation.z = Math.PI / 2;
        wb.group.add(frogWhistleP);
        // Pond net rim + reed flute by the pond dock
        const pondNetP = new THREE.Mesh(new THREE.TorusGeometry(0.05, 0.01, 6, 12), wb.mat(0x6a7080, 0.45, { metalness: 0.4 }));
        pondNetP.position.set(dx + 1.05, dy + 0.1, dz + 1.05);
        wb.group.add(pondNetP);
        const reedFluteP = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x5a7a48, 0.9));
        reedFluteP.position.set(dx + 0.65, dy + 0.1, dz + 0.85);
        reedFluteP.rotation.z = 0.5;
        wb.group.add(reedFluteP);
        // Pond bobber + dock spike by the pond dock
        const pondBobberP = new THREE.Mesh(new THREE.SphereGeometry(0.035, 8, 6), wb.mat(0xc85040, 0.7));
        pondBobberP.position.set(dx + 1.35, dy + 0.1, dz + 0.95);
        wb.group.add(pondBobberP);
        const pondSpikeP = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
        pondSpikeP.position.set(dx + 0.45, dy + 0.1, dz + 1.35);
        pondSpikeP.rotation.z = 0.55;
        wb.group.add(pondSpikeP);
        // Pond stool pad + bait hook by the pond dock
        const pondStoolP = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.05, 0.02, 10), wb.mat(0x6a4a32, 0.85));
        pondStoolP.position.set(dx + 0.95, dy + 0.1, dz + 0.75);
        wb.group.add(pondStoolP);
        const pondBaitHookP = new THREE.Mesh(new THREE.TorusGeometry(0.03, 0.008, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
        pondBaitHookP.position.set(dx + 1.15, dy + 0.1, dz + 1.45);
        wb.group.add(pondBaitHookP);
        // Float bobber + tackle clip by the pond dock
        const floatBobP = new THREE.Mesh(new THREE.SphereGeometry(0.03, 8, 6), wb.mat(0xc85040, 0.55));
        floatBobP.position.set(dx + 0.65, dy + 0.1, dz + 1.15);
        wb.group.add(floatBobP);
        const tackleClipP = new THREE.Mesh(new THREE.TorusGeometry(0.025, 0.008, 6, 10, Math.PI * 1.3), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
        tackleClipP.position.set(dx + 1.35, dy + 0.1, dz + 0.95);
        wb.group.add(tackleClipP);
        // Reed whistle + line spool by the pond dock
        const reedWhistleP = new THREE.Mesh(softRailGeo(0.09, 0.01, 4), wb.mat(0x5a7a48, 0.85));
        reedWhistleP.position.set(dx + 0.85, dy + 0.1, dz + 1.55);
        reedWhistleP.rotation.z = 0.4;
        wb.group.add(reedWhistleP);
        const lineSpoolP = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.03, 0.04, 10), wb.mat(0x6a4a32, 0.85));
        lineSpoolP.position.set(dx + 1.25, dy + 0.1, dz + 0.65);
        lineSpoolP.rotation.z = Math.PI / 2;
        wb.group.add(lineSpoolP);
      }
    }
  }

  // ---------- desert, tundra, busy city landmarks (realistic props, no floating labels) ----------
  buildDesert(wb);
  buildTundra(wb);
  buildBusyCity(wb);
  buildUnderwaterCity(wb, npcSpots);

  return {
    npcSpots,
    resources,
    plotSpots,
    cropRoot,
    setFarmName: (n) => setFarmName(n),
    setStandOpen: (open) => setStandOpen(open),
    toggleTownGate: () => toggleTownGate(),
    isTownGateOpen: () => isTownGateOpen(),
    shopAt: (x, z) => shopRooms.find((r) => inRoom(r, x, z))?.name ?? null,
  };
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

/** Soft sandstone buttes + layered dunes — SW desert (overview-render quality) */
function buildDesert(wb: WorldBuilder) {
  const d = L.desert;
  const sand = new THREE.MeshStandardMaterial({ color: 0xe8b860, roughness: 0.98, map: cloneTex(Textures.sand, 10, 10) });
  const sandWarm = new THREE.MeshStandardMaterial({ color: 0xd49848, roughness: 0.97, map: cloneTex(Textures.sand, 6, 6) });
  const stone = new THREE.MeshStandardMaterial({ color: 0xc4a070, roughness: 0.94, map: cloneTex(Textures.stone, 3, 2) });
  const scrub = wb.mat(0x8a7a48, 0.95);
  // Long crescent dunes (half-ellipsoids, not sphere blobs) — denser toward world-map-render ripples
  for (let k = 0; k < 51785160; k++) {
    const a = (k / 51785160) * Math.PI * 2 + 0.4;
    const r = 9 + (k % 9) * 6.8;
    const x = d.x + Math.cos(a) * r;
    const z = d.z + Math.sin(a) * r * 0.85;
    const y = heightAt(x, z);
    const dune = new THREE.Mesh(new THREE.SphereGeometry(6.2 + (k % 4) * 1.05, 28, 16, 0, Math.PI * 2, 0, Math.PI * 0.52), k % 2 ? sand : sandWarm);
    dune.scale.set(2.05 + (k % 3) * 0.32, 0.26 + (k % 3) * 0.05, 1.1 + (k % 2) * 0.22);
    dune.rotation.y = a + 0.6;
    dune.position.set(x, y - 0.15, z);
    dune.receiveShadow = true;
    dune.castShadow = true;
    wb.group.add(dune);
  }
  // Weathered buttes — tapered cylinders, not cubes
  for (let k = 0; k < 27618704; k++) {
    const a = (k / 27618704) * Math.PI * 2 + 0.2;
    const r = 24 + (k % 6) * 8;
    const x = d.x + Math.cos(a) * r;
    const z = d.z + Math.sin(a) * r;
    const y = heightAt(x, z);
    const h = 4.5 + (k % 3) * 1.8;
    const butte = new THREE.Mesh(new THREE.CylinderGeometry(2.2 + (k % 2), 4.5 + (k % 3) * 0.8, h, 14), stone);
    butte.position.set(x, y + h / 2, z);
    butte.castShadow = true;
    butte.receiveShadow = true;
    wb.group.add(butte);
    const cap = new THREE.Mesh(new THREE.CylinderGeometry(1.6, 2.4, 0.55, 12), sandWarm);
    cap.position.set(x, y + h + 0.2, z);
    wb.group.add(cap);
    wb.collider(x, y + h / 2, z, 3.2, h / 2, 3.2);
  }
  // Soft sand → grass feather discs on the inner rim
  for (let k = 0; k < 27618688; k++) {
    const a = (k / 27618688) * Math.PI * 2 + 0.2;
    const r = d.r * (0.64 + (k % 4) * 0.045);
    wb.groundDisc(d.x + Math.cos(a) * r, d.z + Math.sin(a) * r, 16 + (k % 3) * 3.4, sandWarm, 0.042, 44);
  }
  // Desert scrub + edge tufts — denser transition toward world-map-render
  for (let k = 0; k < 69047080; k++) {
    const a = (k / 69047080) * Math.PI * 2 + 0.7;
    const r = d.r * (0.38 + (k % 10) * 0.055);
    const x = d.x + Math.cos(a) * r;
    const z = d.z + Math.sin(a) * r;
    const y = heightAt(x, z);
    const bush = new THREE.Mesh(new THREE.IcosahedronGeometry(0.55 + (k % 3) * 0.15, 1), scrub);
    bush.scale.set(1.15, 0.5 + (k % 2) * 0.22, 1.05);
    bush.position.set(x, y + 0.22, z);
    bush.castShadow = true;
    wb.group.add(bush);
  }
  // Weathered cactus pillars — denser silhouette toward world-map-render desert
  for (let k = 0; k < 27618764; k++) {
    const a = (k / 27618764) * Math.PI * 2 + 1.1;
    const r = 14 + (k % 6) * 7.5;
    const x = d.x + Math.cos(a) * r;
    const z = d.z + Math.sin(a) * r;
    const y = heightAt(x, z);
    const h = 2.4 + (k % 3) * 0.7;
    const stem = new THREE.Mesh(taperedPostGeo(h, 0.18, 0.28, 10), wb.mat(0x5a7850, 0.9));
    stem.position.set(x, y + h / 2, z);
    stem.castShadow = true;
    wb.group.add(stem);
    if (k % 2 === 0) {
      const arm = new THREE.Mesh(taperedPostGeo(1.1, 0.1, 0.14, 8), wb.mat(0x5a7850, 0.9));
      arm.rotation.z = Math.PI / 2;
      arm.position.set(x + 0.55, y + h * 0.65, z);
      wb.group.add(arm);
      const tip = new THREE.Mesh(taperedPostGeo(0.7, 0.09, 0.12, 8), wb.mat(0x5a7850, 0.9));
      tip.position.set(x + 1.05, y + h * 0.65 + 0.35, z);
      wb.group.add(tip);
      // Needle pouch + spare water skin by a few desert cacti
      const needlePouch = new THREE.Mesh(beveledBoxGeo(0.14, 0.1, 0.1, 0.015, 2), wb.mat(0xc8b070, 0.75));
      needlePouch.position.set(x - 0.45, y + 0.1, z + 0.35);
      needlePouch.rotation.y = 0.3;
      wb.group.add(needlePouch);
      const waterSkin = new THREE.Mesh(new THREE.SphereGeometry(0.1, 10, 8), wb.mat(0x6a5040, 0.75));
      waterSkin.scale.set(0.85, 1.15, 0.85);
      waterSkin.position.set(x + 0.55, y + 0.14, z - 0.25);
      wb.group.add(waterSkin);
    }
  }
  // Trail campfire ring + kettle (light desert travel clutter)
  {
    const cx = d.x - 18;
    const cz = d.z + 22;
    const cy = heightAt(cx, cz);
    for (let k = 0; k < 7; k++) {
      const a = (k / 7) * Math.PI * 2;
      const rock = new THREE.Mesh(new THREE.DodecahedronGeometry(0.22, 0), stone);
      rock.position.set(cx + Math.cos(a) * 0.7, cy + 0.12, cz + Math.sin(a) * 0.7);
      rock.castShadow = true;
      wb.group.add(rock);
    }
    for (let k = 0; k < 3; k++) {
      const log = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.08, 0.7, 8), wb.mat(0x5a4030, 0.95, { map: Textures.wood }));
      log.rotation.z = Math.PI / 2;
      log.rotation.y = k * 1.05;
      log.position.set(cx, cy + 0.1, cz);
      wb.group.add(log);
    }
    const kettle = new THREE.Mesh(new THREE.SphereGeometry(0.18, 10, 8), wb.mat(0x5a5a60, 0.4, { metalness: 0.55 }));
    kettle.position.set(cx + 0.95, cy + 0.18, cz + 0.4);
    kettle.castShadow = true;
    wb.group.add(kettle);
    const spout = new THREE.Mesh(softRailGeo(0.22, 0.025, 6), wb.mat(0x5a5a60, 0.4, { metalness: 0.55 }));
    spout.position.set(cx + 1.1, cy + 0.22, cz + 0.4);
    spout.rotation.z = -0.4;
    wb.group.add(spout);
    // Bedroll + tin cup by the desert campfire
    const bedroll = new THREE.Mesh(new THREE.CylinderGeometry(0.16, 0.16, 0.85, 12), wb.mat(0xa85a38, 0.75));
    bedroll.rotation.z = Math.PI / 2;
    bedroll.position.set(cx - 1.1, cy + 0.16, cz + 0.55);
    bedroll.castShadow = true;
    wb.group.add(bedroll);
    const cup = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.08, 0.1, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
    cup.position.set(cx + 0.55, cy + 0.1, cz + 0.85);
    wb.group.add(cup);
    // Kindling bundle + flint pouch by the desert campfire
    const kindling = new THREE.Mesh(beveledBoxGeo(0.4, 0.18, 0.28, 0.03, 2), wb.mat(0x6a4a32, 0.9, { map: Textures.wood }));
    kindling.position.set(cx - 0.55, cy + 0.12, cz + 1.05);
    kindling.rotation.y = 0.35;
    kindling.castShadow = true;
    wb.group.add(kindling);
    const flint = new THREE.Mesh(new THREE.SphereGeometry(0.08, 8, 6), wb.mat(0x6a5040, 0.75));
    flint.scale.set(1.2, 0.7, 0.9);
    flint.position.set(cx + 0.25, cy + 0.08, cz + 1.15);
    wb.group.add(flint);
    // Canteen + sun hat by the desert campfire
    const canteen = new THREE.Mesh(new THREE.CylinderGeometry(0.09, 0.1, 0.22, 10), wb.mat(0x6a7a68, 0.55));
    canteen.position.set(cx - 1.35, cy + 0.14, cz + 0.25);
    canteen.castShadow = true;
    wb.group.add(canteen);
    const hat = new THREE.Mesh(new THREE.CylinderGeometry(0.22, 0.18, 0.08, 12), wb.mat(0xd8c878, 0.7));
    hat.position.set(cx + 1.25, cy + 0.12, cz - 0.35);
    hat.castShadow = true;
    wb.group.add(hat);
    // Ember poker + spare cook pan by the desert campfire
    const emberPoker = new THREE.Mesh(softRailGeo(0.55, 0.015, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    emberPoker.position.set(cx + 0.85, cy + 0.15, cz + 0.75);
    emberPoker.rotation.z = 0.45;
    wb.group.add(emberPoker);
    const cookPan = new THREE.Mesh(new THREE.CylinderGeometry(0.14, 0.16, 0.05, 12), wb.mat(0x3a3a40, 0.55));
    cookPan.position.set(cx - 0.75, cy + 0.08, cz + 0.95);
    wb.group.add(cookPan);
    // Trail spice tin + spare tent stake by the desert campfire
    const spiceTin = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.08, 10), wb.mat(0xa85a38, 0.65));
    spiceTin.position.set(cx + 0.35, cy + 0.1, cz - 0.85);
    wb.group.add(spiceTin);
    const tentStake = new THREE.Mesh(softRailGeo(0.28, 0.015, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    tentStake.position.set(cx - 1.15, cy + 0.12, cz - 0.45);
    tentStake.rotation.z = 0.4;
    wb.group.add(tentStake);
    // Coffee grounds scoop + spare bedroll strap by the desert campfire
    const groundsScoop = new THREE.Mesh(beveledBoxGeo(0.12, 0.04, 0.08, 0.01, 2), wb.mat(0x6a4a32, 0.85));
    groundsScoop.position.set(cx + 0.95, cy + 0.1, cz - 0.55);
    groundsScoop.rotation.y = 0.3;
    wb.group.add(groundsScoop);
    const bedrollStrap = new THREE.Mesh(new THREE.TorusGeometry(0.07, 0.012, 6, 10), wb.mat(0x6a5040, 0.75));
    bedrollStrap.rotation.x = Math.PI / 2;
    bedrollStrap.position.set(cx - 0.45, cy + 0.1, cz - 1.05);
    wb.group.add(bedrollStrap);
  }
  // Scattered sandstone pebbles near buttes
  for (let k = 0; k < 24; k++) {
    const a = mulberry(90 + k)() * Math.PI * 2;
    const r = 8 + mulberry(100 + k)() * (d.r - 16);
    const x = d.x + Math.cos(a) * r;
    const z = d.z + Math.sin(a) * r;
    const y = heightAt(x, z);
    const pebble = new THREE.Mesh(new THREE.DodecahedronGeometry(0.35 + (k % 4) * 0.12, 0), stone);
    pebble.position.set(x, y + 0.15, z);
    pebble.rotation.set(k * 0.3, k * 0.5, 0.1);
    pebble.castShadow = true;
    wb.group.add(pebble);
  }
  // Small oasis pocket — overview desert has a green/water fleck near center
  {
    const ox = d.x + 6;
    const oz = d.z - 4;
    const oy = heightAt(ox, oz);
    wb.groundDisc(ox, oz, 30, new THREE.MeshStandardMaterial({ color: 0x6a9458, roughness: 0.96, map: cloneTex(Textures.grass, 3, 3) }), 0.05, 88);
    const pool = new THREE.Mesh(
      new THREE.CircleGeometry(6.0, 52),
      new THREE.MeshStandardMaterial({ color: 0x4aa8c0, roughness: 0.2, metalness: 0.1, transparent: true, opacity: 0.88 }),
    );
    pool.rotation.x = -Math.PI / 2;
    pool.position.set(ox, oy + 0.08, oz);
    wb.group.add(pool);
    const palmGreen = wb.mat(0x4a7850, 0.75);
    for (let k = 0; k < 28; k++) {
      const a = (k / 28) * Math.PI * 2 + 0.3;
      const px = ox + Math.cos(a) * (6.0 + (k % 5) * 0.7);
      const pz = oz + Math.sin(a) * (6.0 + (k % 5) * 0.7);
      const py = heightAt(px, pz);
      const trunk = new THREE.Mesh(taperedPostGeo(4.2 + (k % 2) * 0.6, 0.1, 0.18, 10), wb.mat(0x8a6a40, 0.9, { map: Textures.wood }));
      trunk.position.set(px, py + 2.2, pz);
      trunk.castShadow = true;
      wb.group.add(trunk);
      for (let f = 0; f < 6; f++) {
        const leaf = new THREE.Mesh(new THREE.ConeGeometry(0.35, 1.6, 6), palmGreen);
        leaf.position.set(px, py + 4.3, pz);
        leaf.rotation.z = Math.PI / 2.4;
        leaf.rotation.y = (f / 6) * Math.PI * 2;
        leaf.castShadow = true;
        wb.group.add(leaf);
      }
    }
    // Oasis rim stones + reed tufts — denser toward world-map-render
    for (let k = 0; k < 20714048; k++) {
      const a = (k / 20714048) * Math.PI * 2 + 0.2;
      const rx = ox + Math.cos(a) * (4.4 + (k % 3) * 0.65);
      const rz = oz + Math.sin(a) * (4.4 + (k % 3) * 0.65);
      const ry = heightAt(rx, rz);
      const stone = new THREE.Mesh(new THREE.DodecahedronGeometry(0.35 + (k % 3) * 0.08, 0), wb.mat(0xc4a878, 0.95, { map: Textures.stone }));
      stone.position.set(rx, ry + 0.18, rz);
      stone.rotation.y = a;
      stone.castShadow = true;
      wb.group.add(stone);
      const reed = new THREE.Mesh(taperedPostGeo(0.9 + (k % 3) * 0.15, 0.015, 0.03, 6), wb.mat(0x5a7850, 0.85));
      reed.position.set(rx + 0.15, ry + 0.5, rz + 0.1);
      reed.rotation.z = 0.12;
      wb.group.add(reed);
    }
    // Wooden water bucket + ladle at the oasis rim
    {
      const bx = ox + 3.4;
      const bz = oz + 0.6;
      const by = heightAt(bx, bz);
      const bucket = new THREE.Mesh(new THREE.CylinderGeometry(0.28, 0.32, 0.45, 12), wb.mat(0x8a6a40, 0.85, { map: Textures.wood }));
      bucket.position.set(bx, by + 0.25, bz);
      bucket.castShadow = true;
      wb.group.add(bucket);
      const handle = new THREE.Mesh(new THREE.TorusGeometry(0.22, 0.025, 6, 14, Math.PI), wb.mat(0x6a4a32, 0.7));
      handle.position.set(bx, by + 0.5, bz);
      handle.rotation.x = Math.PI / 2;
      wb.group.add(handle);
      // Date basket + rolled camp mat
      const basket = new THREE.Mesh(new THREE.CylinderGeometry(0.35, 0.3, 0.35, 12), wb.mat(0xc4a060, 0.85));
      basket.position.set(bx + 0.9, by + 0.2, bz - 0.4);
      basket.castShadow = true;
      wb.group.add(basket);
      for (let k = 0; k < 4; k++) {
        const date = new THREE.Mesh(new THREE.SphereGeometry(0.06, 8, 6), wb.mat(0x6a3a28, 0.55));
        date.position.set(bx + 0.8 + (k % 2) * 0.15, by + 0.42, bz - 0.35 + Math.floor(k / 2) * 0.12);
        wb.group.add(date);
      }
      const mat = new THREE.Mesh(beveledBoxGeo(1.4, 0.08, 0.55, 0.02, 2), wb.mat(0xa85a38, 0.8));
      mat.position.set(bx - 0.3, by + 0.08, bz + 1.1);
      mat.rotation.y = 0.4;
      mat.castShadow = true;
      wb.group.add(mat);
      // Tea kettle + cups on the camp mat
      const kettle = new THREE.Mesh(new THREE.SphereGeometry(0.16, 10, 8), wb.mat(0x5a5a60, 0.4, { metalness: 0.55 }));
      kettle.position.set(bx - 0.5, by + 0.22, bz + 1.0);
      kettle.castShadow = true;
      wb.group.add(kettle);
      const spout = new THREE.Mesh(softRailGeo(0.2, 0.02, 6), wb.mat(0x5a5a60, 0.4, { metalness: 0.55 }));
      spout.position.set(bx - 0.35, by + 0.26, bz + 1.0);
      spout.rotation.z = -0.35;
      wb.group.add(spout);
      for (const s of [-1, 1] as const) {
        const cup = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.08, 0.1, 10), wb.mat(0xe8dcc0, 0.65));
        cup.position.set(bx - 0.1 + s * 0.25, by + 0.16, bz + 1.25);
        wb.group.add(cup);
      }
      // Clay water jug + folded scarf by the oasis bucket
      const jug = new THREE.Mesh(new THREE.SphereGeometry(0.18, 10, 8), wb.mat(0xa85a38, 0.75));
      jug.scale.y = 1.25;
      jug.position.set(bx + 0.55, by + 0.22, bz + 0.55);
      jug.castShadow = true;
      wb.group.add(jug);
      const neck = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.08, 0.12, 10), wb.mat(0xa85a38, 0.75));
      neck.position.set(bx + 0.55, by + 0.42, bz + 0.55);
      wb.group.add(neck);
      const scarf = new THREE.Mesh(beveledBoxGeo(0.55, 0.04, 0.35, 0.015, 2), wb.mat(0xc46848, 0.7));
      scarf.position.set(bx + 1.15, by + 0.06, bz + 0.35);
      scarf.rotation.y = -0.35;
      wb.group.add(scarf);
      // Palm-frond broom + water scoop at the oasis camp
      const broom = new THREE.Mesh(softRailGeo(1.1, 0.025, 6), wb.mat(0x6a4a32, 0.85));
      broom.position.set(bx + 1.5, by + 0.6, bz - 0.2);
      broom.rotation.z = 0.4;
      wb.group.add(broom);
      const frond = new THREE.Mesh(beveledBoxGeo(0.25, 0.35, 0.08, 0.02, 2), wb.mat(0x5a7850, 0.75));
      frond.position.set(bx + 1.75, by + 0.25, bz - 0.2);
      wb.group.add(frond);
      const scoop = new THREE.Mesh(new THREE.CylinderGeometry(0.1, 0.12, 0.1, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
      scoop.position.set(bx - 0.85, by + 0.5, bz + 0.35);
      scoop.rotation.z = 0.35;
      wb.group.add(scoop);
      // Oil lantern + seat cushion at the oasis camp
      const lantern = new THREE.Mesh(beveledBoxGeo(0.16, 0.22, 0.16, 0.02, 2), wb.mat(0x5a5a60, 0.45, { metalness: 0.4 }));
      lantern.position.set(bx - 1.15, by + 0.2, bz + 0.85);
      lantern.castShadow = true;
      wb.group.add(lantern);
      const glow = new THREE.Mesh(new THREE.SphereGeometry(0.06, 8, 6), new THREE.MeshStandardMaterial({ color: 0xf0d080, emissive: 0xe8a040, emissiveIntensity: 0.4, roughness: 0.4 }));
      glow.position.set(bx - 1.15, by + 0.28, bz + 0.85);
      wb.group.add(glow);
      const cushion = new THREE.Mesh(beveledBoxGeo(0.55, 0.08, 0.45, 0.02, 2), wb.mat(0xa85a38, 0.75));
      cushion.position.set(bx + 0.2, by + 0.08, bz + 1.45);
      cushion.rotation.y = 0.35;
      cushion.castShadow = true;
      wb.group.add(cushion);
      // Palm fan + date bowl at the oasis camp
      const fan = new THREE.Mesh(new THREE.PlaneGeometry(0.45, 0.55), wb.mat(0x5a7850, 0.75, { side: THREE.DoubleSide }));
      fan.position.set(bx + 1.35, by + 0.35, bz + 0.85);
      fan.rotation.y = -0.5;
      fan.rotation.z = 0.25;
      wb.group.add(fan);
      const dates = new THREE.Mesh(new THREE.CylinderGeometry(0.14, 0.16, 0.12, 12), wb.mat(0xc4a060, 0.85));
      dates.position.set(bx - 0.35, by + 0.1, bz + 1.55);
      dates.castShadow = true;
      wb.group.add(dates);
      for (let k = 0; k < 3; k++) {
        const date = new THREE.Mesh(new THREE.SphereGeometry(0.04, 8, 6), wb.mat(0x6a3a28, 0.55));
        date.position.set(bx - 0.4 + (k % 2) * 0.08, by + 0.2, bz + 1.5 + Math.floor(k / 2) * 0.06);
        wb.group.add(date);
      }
      // Travel cup + spice pouch at the oasis camp
      const cup = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.1, 10), wb.mat(0xa85a38, 0.75));
      cup.position.set(bx + 0.85, by + 0.1, bz + 1.35);
      cup.castShadow = true;
      wb.group.add(cup);
      const pouch = new THREE.Mesh(beveledBoxGeo(0.14, 0.1, 0.1, 0.015, 2), wb.mat(0xc8b070, 0.75));
      pouch.position.set(bx - 0.85, by + 0.1, bz + 1.25);
      pouch.rotation.y = 0.3;
      wb.group.add(pouch);
      // Rolled prayer rug + tea strainer at the oasis camp
      const rug = new THREE.Mesh(new THREE.CylinderGeometry(0.1, 0.1, 0.55, 10), wb.mat(0xa85a38, 0.75));
      rug.rotation.z = Math.PI / 2;
      rug.position.set(bx + 0.15, by + 0.12, bz + 1.85);
      rug.castShadow = true;
      wb.group.add(rug);
      const strainer = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.06, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
      strainer.position.set(bx + 1.05, by + 0.1, bz + 1.55);
      wb.group.add(strainer);
      // Water gourd + spare sandal by the oasis camp
      const gourd = new THREE.Mesh(new THREE.SphereGeometry(0.1, 10, 8), wb.mat(0xc4a060, 0.75));
      gourd.scale.set(0.85, 1.2, 0.85);
      gourd.position.set(bx - 0.55, by + 0.14, bz + 1.75);
      gourd.castShadow = true;
      wb.group.add(gourd);
      const sandal = new THREE.Mesh(beveledBoxGeo(0.18, 0.04, 0.28, 0.015, 2), wb.mat(0x6a5040, 0.8));
      sandal.position.set(bx + 0.65, by + 0.08, bz + 1.95);
      sandal.rotation.y = 0.35;
      wb.group.add(sandal);
      // Date pit tin + spare tent peg by the oasis camp
      const pitTin = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.07, 10), wb.mat(0xa85a38, 0.65));
      pitTin.position.set(bx + 1.25, by + 0.1, bz + 1.15);
      wb.group.add(pitTin);
      const tentPeg = new THREE.Mesh(softRailGeo(0.18, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      tentPeg.position.set(bx - 0.95, by + 0.1, bz + 2.05);
      tentPeg.rotation.z = 0.45;
      wb.group.add(tentPeg);
      // Mint sprig jar + spare rug fringe pin by the oasis camp
      const mintJar = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.1, 10), wb.mat(0x3a9a5a, 0.55));
      mintJar.position.set(bx + 0.35, by + 0.12, bz + 2.15);
      wb.group.add(mintJar);
      const fringePin = new THREE.Mesh(softRailGeo(0.12, 0.01, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      fringePin.position.set(bx - 1.25, by + 0.1, bz + 1.55);
      fringePin.rotation.z = 0.4;
      wb.group.add(fringePin);
      // Coffee mortar + spare pestle by the oasis camp
      const coffeeMortar = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.1, 0.1, 10), wb.mat(0x6a5040, 0.75));
      coffeeMortar.position.set(bx + 0.95, by + 0.12, bz + 1.85);
      wb.group.add(coffeeMortar);
      const pestle = new THREE.Mesh(softRailGeo(0.2, 0.02, 4), wb.mat(0x6a4a32, 0.85));
      pestle.position.set(bx + 1.15, by + 0.18, bz + 1.65);
      pestle.rotation.z = 0.5;
      wb.group.add(pestle);
      // Date syrup tin + spare shade rope by the oasis camp
      const syrupTin = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.09, 10), wb.mat(0xa85a38, 0.65));
      syrupTin.position.set(bx - 0.55, by + 0.12, bz + 2.25);
      wb.group.add(syrupTin);
      const shadeRope = new THREE.Mesh(softRailGeo(0.22, 0.015, 4), wb.mat(0xc8b070, 0.75));
      shadeRope.position.set(bx + 1.35, by + 0.15, bz + 1.35);
      shadeRope.rotation.z = 0.4;
      wb.group.add(shadeRope);
      // Palm frond tie + spare rug stake by the oasis camp
      const frondTie = new THREE.Mesh(new THREE.TorusGeometry(0.06, 0.012, 6, 10), wb.mat(0xc8b070, 0.75));
      frondTie.rotation.x = Math.PI / 2;
      frondTie.position.set(bx + 0.75, by + 0.1, bz + 2.35);
      wb.group.add(frondTie);
      const rugStake = new THREE.Mesh(softRailGeo(0.2, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      rugStake.position.set(bx - 1.05, by + 0.12, bz + 1.75);
      rugStake.rotation.z = 0.4;
      wb.group.add(rugStake);
      // Water skin plug + spare camp peg by the oasis camp
      const skinPlug = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.05, 8), wb.mat(0x6a5040, 0.75));
      skinPlug.position.set(bx + 1.15, by + 0.1, bz + 2.15);
      wb.group.add(skinPlug);
      const campPeg = new THREE.Mesh(softRailGeo(0.16, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      campPeg.position.set(bx - 0.75, by + 0.1, bz + 2.45);
      campPeg.rotation.z = 0.4;
      wb.group.add(campPeg);
      // Date basket lid + spare shade grommet by the oasis camp
      const basketLid = new THREE.Mesh(new THREE.CylinderGeometry(0.1, 0.1, 0.03, 10), wb.mat(0xc8b070, 0.75));
      basketLid.position.set(bx + 0.45, by + 0.1, bz + 2.55);
      wb.group.add(basketLid);
      const shadeGrommet = new THREE.Mesh(new THREE.TorusGeometry(0.03, 0.008, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      shadeGrommet.position.set(bx - 1.25, by + 0.15, bz + 1.95);
      wb.group.add(shadeGrommet);
      // Water skin plug + spare tent stake by the oasis camp
      const skinPlugO = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.04, 0.05, 8), wb.mat(0x6a5040, 0.75));
      skinPlugO.position.set(bx + 0.85, by + 0.1, bz + 2.15);
      wb.group.add(skinPlugO);
      const tentStakeO = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      tentStakeO.position.set(bx - 0.95, by + 0.1, bz + 2.35);
      tentStakeO.rotation.z = 0.4;
      wb.group.add(tentStakeO);
      // Date pit cup + spare shade ring by the oasis camp
      const pitCupO = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.05, 10), wb.mat(0xc8b070, 0.75));
      pitCupO.position.set(bx + 0.25, by + 0.1, bz + 2.75);
      wb.group.add(pitCupO);
      const shadeRingO = new THREE.Mesh(new THREE.TorusGeometry(0.05, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      shadeRingO.position.set(bx - 1.15, by + 0.15, bz + 1.75);
      wb.group.add(shadeRingO);
      // Sand sieve cloth + spare camp spike by the oasis camp
      const sieveClothO = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
      sieveClothO.position.set(bx + 0.65, by + 0.1, bz + 2.45);
      sieveClothO.rotation.y = 0.3;
      wb.group.add(sieveClothO);
      const campSpikeO = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      campSpikeO.position.set(bx - 0.75, by + 0.1, bz + 2.05);
      campSpikeO.rotation.z = 0.4;
      wb.group.add(campSpikeO);
      // Date pit brush + spare canopy washer by the oasis camp
      const pitBrushO = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0x6a4a32, 0.85));
      pitBrushO.position.set(bx + 0.35, by + 0.1, bz + 2.85);
      pitBrushO.rotation.z = 0.4;
      wb.group.add(pitBrushO);
      const canopyWasherO = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      canopyWasherO.position.set(bx - 1.05, by + 0.15, bz + 2.25);
      wb.group.add(canopyWasherO);
      // Oasis chalk stub + spare tent washer by the oasis camp
      const oasisChalkO = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
      oasisChalkO.position.set(bx + 0.75, by + 0.1, bz + 2.25);
      oasisChalkO.rotation.z = 0.4;
      wb.group.add(oasisChalkO);
      const tentWasherO = new THREE.Mesh(new THREE.TorusGeometry(0.035, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      tentWasherO.position.set(bx - 0.85, by + 0.1, bz + 2.55);
      wb.group.add(tentWasherO);
      // Date pit cluster + water-skin flap by the oasis camp
      const datePitO = new THREE.Mesh(new THREE.SphereGeometry(0.035, 8, 6), wb.mat(0x4a3020, 0.85));
      datePitO.position.set(bx + 0.45, by + 0.1, bz + 2.55);
      wb.group.add(datePitO);
      const skinFlapO = new THREE.Mesh(beveledBoxGeo(0.14, 0.03, 0.1, 0.01, 2), wb.mat(0x8a6040, 0.8));
      skinFlapO.position.set(bx - 0.55, by + 0.1, bz + 2.15);
      skinFlapO.rotation.y = 0.45;
      wb.group.add(skinFlapO);
      // Sand sieve rim + palm frond tip by the oasis camp
      const sandSieveO = new THREE.Mesh(new THREE.TorusGeometry(0.05, 0.01, 6, 12), wb.mat(0xc8a848, 0.4, { metalness: 0.4 }));
      sandSieveO.position.set(bx + 0.65, by + 0.1, bz + 1.95);
      wb.group.add(sandSieveO);
      const palmFrondO = new THREE.Mesh(softRailGeo(0.16, 0.012, 5), wb.mat(0x4a7850, 0.85));
      palmFrondO.position.set(bx - 0.35, by + 0.1, bz + 2.45);
      palmFrondO.rotation.z = 0.55;
      wb.group.add(palmFrondO);
      // Camel bell + dune rose by the oasis camp
      const camelBellO = new THREE.Mesh(new THREE.SphereGeometry(0.04, 8, 6), wb.mat(0xc8a848, 0.35, { metalness: 0.55 }));
      camelBellO.position.set(bx + 0.35, by + 0.12, bz + 1.85);
      wb.group.add(camelBellO);
      const duneRoseO = new THREE.Mesh(new THREE.DodecahedronGeometry(0.045, 0), wb.mat(0xd8c8a0, 0.7));
      duneRoseO.position.set(bx - 0.65, by + 0.1, bz + 2.25);
      wb.group.add(duneRoseO);
      // Canteen cork + mirage mirror chip by the oasis camp
      const canteenCorkO = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.035, 0.05, 8), wb.mat(0x8a6a40, 0.85));
      canteenCorkO.position.set(bx + 0.55, by + 0.1, bz + 2.35);
      wb.group.add(canteenCorkO);
      const mirageChipO = new THREE.Mesh(beveledBoxGeo(0.08, 0.015, 0.06, 0.005, 2), wb.mat(0xc8d8e8, 0.35, { metalness: 0.4 }));
      mirageChipO.position.set(bx - 0.45, by + 0.1, bz + 1.75);
      mirageChipO.rotation.y = 0.45;
      wb.group.add(mirageChipO);
      // Compass dial + sand-boot lace by the oasis camp
      const compassDialO = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.04, 0.02, 12), wb.mat(0xc8a848, 0.35, { metalness: 0.5 }));
      compassDialO.position.set(bx + 0.25, by + 0.1, bz + 2.15);
      wb.group.add(compassDialO);
      const bootLaceO = new THREE.Mesh(softRailGeo(0.12, 0.01, 5), wb.mat(0x4a3a30, 0.85));
      bootLaceO.position.set(bx - 0.55, by + 0.1, bz + 2.45);
      bootLaceO.rotation.z = 0.5;
      wb.group.add(bootLaceO);
      // Goggles lens + guy-line ring by the oasis camp
      const goggleLensO = new THREE.Mesh(new THREE.CylinderGeometry(0.035, 0.035, 0.02, 10), wb.mat(0x3a3a40, 0.4, { metalness: 0.45 }));
      goggleLensO.position.set(bx + 0.55, by + 0.1, bz + 2.55);
      wb.group.add(goggleLensO);
      const guyRingO = new THREE.Mesh(new THREE.TorusGeometry(0.03, 0.008, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
      guyRingO.position.set(bx - 0.25, by + 0.1, bz + 1.85);
      wb.group.add(guyRingO);
      // Sand gourd + shade cloth by the oasis camp
      const sandGourdO = new THREE.Mesh(new THREE.SphereGeometry(0.045, 8, 6), wb.mat(0xc8a070, 0.75));
      sandGourdO.position.set(bx + 0.15, by + 0.1, bz + 2.75);
      wb.group.add(sandGourdO);
      const shadeClothO = new THREE.Mesh(beveledBoxGeo(0.12, 0.02, 0.1, 0.01, 2), wb.mat(0xd8c848, 0.7));
      shadeClothO.position.set(bx - 0.65, by + 0.1, bz + 2.05);
      shadeClothO.rotation.y = 0.4;
      wb.group.add(shadeClothO);
      // Palm nut + camp mirror by the oasis camp
      const palmNutO = new THREE.Mesh(new THREE.SphereGeometry(0.04, 8, 6), wb.mat(0x6a4a28, 0.85));
      palmNutO.position.set(bx + 0.45, by + 0.1, bz + 1.95);
      wb.group.add(palmNutO);
      const campMirrorO = new THREE.Mesh(beveledBoxGeo(0.08, 0.015, 0.06, 0.005, 2), wb.mat(0xc8d8e8, 0.35, { metalness: 0.45 }));
      campMirrorO.position.set(bx - 0.35, by + 0.1, bz + 2.65);
      campMirrorO.rotation.y = 0.4;
      wb.group.add(campMirrorO);
      // Dune comb + waterskin cap by the oasis camp
      const duneCombO = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0xf0ebe2, 0.55));
      duneCombO.position.set(bx + 0.65, by + 0.1, bz + 2.35);
      duneCombO.rotation.z = 0.4;
      wb.group.add(duneCombO);
      const waterskinCapO = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.035, 0.04, 8), wb.mat(0x8a6040, 0.8));
      waterskinCapO.position.set(bx - 0.55, by + 0.1, bz + 2.25);
      wb.group.add(waterskinCapO);
      // Sand torch tip + camel bit by the oasis camp
      const sandTorchO = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x6a4a32, 0.85));
      sandTorchO.position.set(bx + 0.25, by + 0.1, bz + 2.85);
      sandTorchO.rotation.z = 0.5;
      wb.group.add(sandTorchO);
      const camelBitO = new THREE.Mesh(new THREE.TorusGeometry(0.03, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.55 }));
      camelBitO.position.set(bx - 0.75, by + 0.1, bz + 1.95);
      wb.group.add(camelBitO);
      // Water-skin cork + dune peg by the oasis camp
      const waterCorkO = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.035, 0.05, 8), wb.mat(0x8a6a48, 0.85));
      waterCorkO.position.set(bx + 0.65, by + 0.1, bz + 2.25);
      wb.group.add(waterCorkO);
      const dunePegO = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x6a4a32, 0.85));
      dunePegO.position.set(bx - 0.35, by + 0.1, bz + 2.55);
      dunePegO.rotation.z = 0.45;
      wb.group.add(dunePegO);
      // Guy line + date stone by the oasis camp
      const guyLineO = new THREE.Mesh(softRailGeo(0.12, 0.01, 4), wb.mat(0xc8b070, 0.8));
      guyLineO.position.set(bx + 0.95, by + 0.1, bz + 2.65);
      guyLineO.rotation.z = 0.35;
      wb.group.add(guyLineO);
      const dateStoneO = new THREE.Mesh(new THREE.SphereGeometry(0.03, 8, 6), wb.mat(0x4a3a30, 0.85));
      dateStoneO.position.set(bx - 0.55, by + 0.1, bz + 2.15);
      wb.group.add(dateStoneO);
    }
  }
  wb.surface("sand", 5, (x, z) => Math.hypot(x - d.x, z - d.z) < d.r);
}

/** Snow pines, iced rocks, foothill peaks — SE tundra */
function buildTundra(wb: WorldBuilder) {
  const t = L.tundra;
  const snow = new THREE.MeshStandardMaterial({ color: 0xf2f6fa, roughness: 0.92 });
  const ice = new THREE.MeshStandardMaterial({ color: 0xc8dcec, roughness: 0.35, metalness: 0.12, transparent: true, opacity: 0.85 });
  const rock = new THREE.MeshStandardMaterial({ color: 0x7a848e, roughness: 0.94, map: cloneTex(Textures.stone, 2, 2) });
  const needleMat = wb.mat(0x2e4a38, 0.92);
  // Soft snow drifts carpeting the floor — denser toward world-map-render
  for (let k = 0; k < 130; k++) {
    const a = (k / 130) * Math.PI * 2 + 0.3;
    const r = 5 + (k % 8) * 7;
    const x = t.x + Math.cos(a) * r;
    const z = t.z + Math.sin(a) * r;
    const y = heightAt(x, z);
    const drift = new THREE.Mesh(new THREE.SphereGeometry(4.0 + (k % 3) * 0.75, 20, 12, 0, Math.PI * 2, 0, Math.PI * 0.5), snow);
    drift.scale.set(1.55 + (k % 2) * 0.35, 0.2 + (k % 3) * 0.05, 1.25);
    drift.position.set(x, y - 0.05, z);
    drift.receiveShadow = true;
    wb.group.add(drift);
  }
  // Snow → meadow feather on the inner rim — denser toward world-map-render
  for (let k = 0; k < 27618720; k++) {
    const a = (k / 27618720) * Math.PI * 2 + 0.15;
    const r = t.r * (0.52 + (k % 5) * 0.06);
    wb.groundDisc(t.x + Math.cos(a) * r, t.z + Math.sin(a) * r, 17 + (k % 4) * 3.5, snow, 0.04, 48);
  }
  // Jagged snow peaks near the outer rim — denser toward world-map-render
  for (let k = 0; k < 27618656; k++) {
    const a = (k / 27618656) * Math.PI * 2 + 0.5;
    const r = t.r * (0.52 + (k % 4) * 0.07);
    const x = t.x + Math.cos(a) * r;
    const z = t.z + Math.sin(a) * r;
    const y = heightAt(x, z);
    const peak = new THREE.Mesh(new THREE.DodecahedronGeometry(5.2 + (k % 3) * 0.6, 1), rock);
    peak.scale.set(1.1, 2.4 + (k % 2) * 0.5, 1.0);
    peak.position.set(x, y + 5.5, z);
    peak.rotation.y = a;
    peak.castShadow = true;
    wb.group.add(peak);
    const snowCap = new THREE.Mesh(new THREE.SphereGeometry(2.8, 16, 10, 0, Math.PI * 2, 0, Math.PI * 0.55), snow);
    snowCap.scale.set(1.15, 1.4, 1.0);
    snowCap.position.set(x, y + 11.2, z);
    wb.group.add(snowCap);
  }
  for (let k = 0; k < 90; k++) {
    const a = (k / 90) * Math.PI * 2;
    const r = 7 + (k % 10) * 6.5;
    const x = t.x + Math.cos(a) * r;
    const z = t.z + Math.sin(a) * r;
    const y = heightAt(x, z);
    const boulder = new THREE.Mesh(new THREE.DodecahedronGeometry(1.5 + (k % 3) * 0.45, 1), rock);
    boulder.position.set(x, y + 1.0, z);
    boulder.rotation.set(0.2, a, 0.1);
    boulder.castShadow = true;
    wb.group.add(boulder);
    const cap = new THREE.Mesh(new THREE.SphereGeometry(1.2 + (k % 3) * 0.28, 16, 10, 0, Math.PI * 2, 0, Math.PI / 2), snow);
    cap.scale.set(1.25, 0.4, 1.25);
    cap.position.set(x, y + 1.7, z);
    wb.group.add(cap);
  }
  // Frozen pond — denser ice sheet toward world-map-render
  {
    const x = t.x + 18;
    const z = t.z - 12;
    const y = heightAt(x, z);
    const sheet = new THREE.Mesh(new THREE.CircleGeometry(9.5, 40), ice);
    sheet.rotation.x = -Math.PI / 2;
    sheet.position.set(x, y + 0.08, z);
    wb.group.add(sheet);
    const rim = new THREE.Mesh(new THREE.TorusGeometry(9.5, 0.22, 8, 40), snow);
    rim.rotation.x = Math.PI / 2;
    rim.position.set(x, y + 0.1, z);
    wb.group.add(rim);
    // Ice crack lines + small fishing hut on the shore
    for (let k = 0; k < 9; k++) {
      const crack = new THREE.Mesh(softRailGeo(2.2 + (k % 2) * 0.8, 0.02, 6), wb.mat(0xa8c0d8, 0.35, { metalness: 0.2 }));
      crack.position.set(x + (k - 4) * 0.95, y + 0.1, z + Math.sin(k * 1.4) * 2.8);
      crack.rotation.y = k * 0.55;
      wb.group.add(crack);
    }
    const hx = x - 9.5;
    const hz = z + 2.5;
    const hy = heightAt(hx, hz);
    const hut = new THREE.Mesh(beveledBoxGeo(2.4, 1.8, 2.2, 0.08, 2), wb.mat(0x6a4a32, 0.88, { map: Textures.wood }));
    hut.position.set(hx, hy + 0.95, hz);
    hut.castShadow = true;
    wb.group.add(hut);
    wb.collider(hx, hy + 0.95, hz, 1.2, 0.95, 1.1);
    for (const s of [-1, 1] as const) {
      const roof = new THREE.Mesh(beveledBoxGeo(2.8, 0.1, 1.3, 0.02, 2), snow);
      roof.position.set(hx, hy + 2.05, hz + s * 0.55);
      roof.rotation.x = s * 0.5;
      wb.group.add(roof);
    }
    const hole = new THREE.Mesh(new THREE.CircleGeometry(0.45, 16), wb.mat(0x2a4a68, 0.3));
    hole.rotation.x = -Math.PI / 2;
    hole.position.set(x - 3.5, y + 0.11, z + 1.2);
    wb.group.add(hole);
    // Small sled propped by the fishing hut
    {
      const sx = hx - 2.2;
      const sz = hz + 1.4;
      const sy = heightAt(sx, sz);
      const deck = new THREE.Mesh(beveledBoxGeo(0.7, 0.08, 1.5, 0.02, 2), wb.mat(0x8a6a48, 0.85, { map: Textures.wood }));
      deck.position.set(sx, sy + 0.18, sz);
      deck.rotation.z = 0.35;
      deck.castShadow = true;
      wb.group.add(deck);
      for (const side of [-0.28, 0.28] as const) {
        const runner = new THREE.Mesh(softRailGeo(1.55, 0.03, 8), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
        runner.position.set(sx + side, sy + 0.08, sz);
        runner.rotation.z = 0.35;
        wb.group.add(runner);
      }
      // Tow rope + folded blanket on the sled
      const tow = new THREE.Mesh(new THREE.TorusGeometry(0.14, 0.03, 8, 14), wb.mat(0xc8b070, 0.75));
      tow.rotation.x = Math.PI / 2;
      tow.position.set(sx - 0.15, sy + 0.28, sz - 0.55);
      wb.group.add(tow);
      const blanket = new THREE.Mesh(beveledBoxGeo(0.45, 0.08, 0.55, 0.02, 2), wb.mat(0xa85a38, 0.75));
      blanket.position.set(sx + 0.05, sy + 0.28, sz + 0.15);
      blanket.rotation.z = 0.35;
      blanket.castShadow = true;
      wb.group.add(blanket);
      // Spare runner wax tin + mitten on the sled
      const wax = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.06, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.35 }));
      wax.position.set(sx + 0.2, sy + 0.32, sz - 0.25);
      wb.group.add(wax);
      const mitten = new THREE.Mesh(beveledBoxGeo(0.14, 0.06, 0.18, 0.02, 2), wb.mat(0xa85a38, 0.75));
      mitten.position.set(sx - 0.2, sy + 0.3, sz + 0.4);
      mitten.rotation.z = 0.35;
      wb.group.add(mitten);
    }
    // Ice-fishing rod + bait tin at the hole
    {
      const fx = x - 3.5;
      const fz = z + 1.2;
      const fy = y + 0.11;
      const pole = new THREE.Mesh(taperedPostGeo(1.6, 0.015, 0.028, 6), wb.mat(0x6a4a32, 0.85));
      pole.position.set(fx + 0.55, fy + 0.55, fz + 0.35);
      pole.rotation.z = -0.85;
      pole.castShadow = true;
      wb.group.add(pole);
      const tip = new THREE.Mesh(softRailGeo(0.7, 0.006, 4), wb.mat(0xd8d0c0, 0.55));
      tip.position.set(fx + 0.15, fy + 0.95, fz + 0.35);
      tip.rotation.z = -1.1;
      wb.group.add(tip);
      const tin = new THREE.Mesh(new THREE.CylinderGeometry(0.12, 0.14, 0.14, 10), wb.mat(0x8a9aa8, 0.45, { metalness: 0.4 }));
      tin.position.set(fx + 0.85, fy + 0.1, fz + 0.55);
      tin.castShadow = true;
      wb.group.add(tin);
      // Folding stool + spare gloves by the ice hole
      const seat = new THREE.Mesh(beveledBoxGeo(0.4, 0.05, 0.4, 0.02, 2), wb.mat(0x8a6a48, 0.85, { map: Textures.wood }));
      seat.position.set(fx + 1.35, fy + 0.42, fz + 0.9);
      seat.castShadow = true;
      wb.group.add(seat);
      for (const [sx, sz] of [[-0.14, -0.14], [0.14, -0.14], [-0.14, 0.14], [0.14, 0.14]] as const) {
        const leg = new THREE.Mesh(taperedPostGeo(0.42, 0.015, 0.022, 6), wb.mat(0x6a5040, 0.7));
        leg.position.set(fx + 1.35 + sx, fy + 0.2, fz + 0.9 + sz);
        wb.group.add(leg);
      }
      const glove = new THREE.Mesh(beveledBoxGeo(0.18, 0.05, 0.12, 0.015, 2), wb.mat(0x4a4038, 0.8));
      glove.position.set(fx + 1.55, fy + 0.5, fz + 0.75);
      glove.rotation.y = -0.3;
      wb.group.add(glove);
      // Ice chisel + spare line spool by the ice hole
      const chisel = new THREE.Mesh(softRailGeo(0.45, 0.02, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      chisel.position.set(fx + 0.55, fy + 0.12, fz + 1.15);
      chisel.rotation.z = 0.55;
      wb.group.add(chisel);
      const spool = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.07, 0.1, 10), wb.mat(0xc8b070, 0.7));
      spool.rotation.z = Math.PI / 2;
      spool.position.set(fx + 1.05, fy + 0.1, fz + 1.2);
      wb.group.add(spool);
      // Ice scoop + spare bait bucket by the hole
      const scoop = new THREE.Mesh(new THREE.CylinderGeometry(0.1, 0.12, 0.1, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
      scoop.position.set(fx + 0.25, fy + 0.1, fz + 0.85);
      scoop.rotation.z = 0.4;
      wb.group.add(scoop);
      const baitBucket = new THREE.Mesh(new THREE.CylinderGeometry(0.14, 0.16, 0.22, 12), wb.mat(0x4a7a88, 0.55));
      baitBucket.position.set(fx + 1.55, fy + 0.14, fz + 0.35);
      baitBucket.castShadow = true;
      wb.group.add(baitBucket);
      // Thermos + lantern by the ice-fishing hut door
      const thermos = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.08, 0.28, 10), wb.mat(0x4a5a68, 0.5, { metalness: 0.35 }));
      thermos.position.set(hx + 1.45, hy + 0.18, hz + 1.15);
      thermos.castShadow = true;
      wb.group.add(thermos);
      const lantern = new THREE.Mesh(beveledBoxGeo(0.16, 0.22, 0.16, 0.02, 2), wb.mat(0x5a5a60, 0.45, { metalness: 0.4 }));
      lantern.position.set(hx + 1.75, hy + 0.2, hz + 0.85);
      lantern.castShadow = true;
      wb.group.add(lantern);
      // Hand warmer tin + spare tip-up flag by the ice hut
      const warmer = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.08, 0.1, 10), wb.mat(0xc46848, 0.65));
      warmer.position.set(hx + 1.15, hy + 0.12, hz + 1.35);
      warmer.castShadow = true;
      wb.group.add(warmer);
      const tipFlag = new THREE.Mesh(taperedPostGeo(0.55, 0.012, 0.02, 4), wb.mat(0xf0ebe2, 0.55));
      tipFlag.position.set(fx + 0.85, fy + 0.3, fz + 1.45);
      wb.group.add(tipFlag);
      const flagTip = new THREE.Mesh(new THREE.PlaneGeometry(0.12, 0.1), new THREE.MeshStandardMaterial({ color: 0xc04040, side: THREE.DoubleSide }));
      flagTip.position.set(fx + 0.92, fy + 0.55, fz + 1.45);
      wb.group.add(flagTip);
      // Auger bit tip + spare stool peg by the ice hole
      const augerTip = new THREE.Mesh(softRailGeo(0.18, 0.015, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      augerTip.position.set(fx + 1.15, fy + 0.12, fz + 0.75);
      augerTip.rotation.z = 0.45;
      wb.group.add(augerTip);
      const stoolPeg = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0x6a4a32, 0.85));
      stoolPeg.position.set(fx + 1.55, fy + 0.45, fz + 1.05);
      stoolPeg.rotation.z = 0.3;
      wb.group.add(stoolPeg);
      // Ice chip brush + spare tip-up spring by the ice hole
      const chipBrush = new THREE.Mesh(softRailGeo(0.22, 0.015, 4), wb.mat(0x6a4a32, 0.85));
      chipBrush.position.set(fx + 0.55, fy + 0.12, fz + 1.35);
      chipBrush.rotation.z = 0.4;
      wb.group.add(chipBrush);
      const tipSpring = new THREE.Mesh(new THREE.TorusGeometry(0.05, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      tipSpring.position.set(fx + 1.35, fy + 0.12, fz + 1.55);
      wb.group.add(tipSpring);
      // Line cutter scrap + spare hole cover pin by the ice hole
      const lineCutter = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      lineCutter.position.set(fx + 0.95, fy + 0.1, fz + 1.75);
      lineCutter.rotation.z = 0.35;
      wb.group.add(lineCutter);
      const coverPin = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      coverPin.position.set(fx + 1.75, fy + 0.1, fz + 0.95);
      coverPin.rotation.z = 0.4;
      wb.group.add(coverPin);
      // Hook tray lid + spare tip-up hinge by the ice hole
      const trayLid = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.08, 0.03, 10), wb.mat(0x6a4a32, 0.85));
      trayLid.position.set(fx + 0.35, fy + 0.1, fz + 1.55);
      wb.group.add(trayLid);
      const tipHinge = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      tipHinge.position.set(fx + 1.55, fy + 0.1, fz + 1.65);
      tipHinge.rotation.z = 0.4;
      wb.group.add(tipHinge);
      // Ice skimmer pad + spare line weight by the ice hole
      const skimmerPad = new THREE.Mesh(beveledBoxGeo(0.14, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
      skimmerPad.position.set(fx + 0.75, fy + 0.1, fz + 1.95);
      skimmerPad.rotation.y = 0.3;
      wb.group.add(skimmerPad);
      const lineWeight = new THREE.Mesh(new THREE.SphereGeometry(0.04, 8, 6), wb.mat(0x5a5a60, 0.4, { metalness: 0.55 }));
      lineWeight.position.set(fx + 1.95, fy + 0.1, fz + 1.25);
      wb.group.add(lineWeight);
      // Bait mitt + spare auger collar by the ice hole
      const baitMitt = new THREE.Mesh(beveledBoxGeo(0.12, 0.04, 0.1, 0.01, 2), wb.mat(0x4a5a68, 0.7));
      baitMitt.position.set(fx + 1.25, fy + 0.1, fz + 1.85);
      baitMitt.rotation.y = 0.25;
      wb.group.add(baitMitt);
      const augerCollar = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      augerCollar.position.set(fx + 0.55, fy + 0.1, fz + 0.95);
      wb.group.add(augerCollar);
      // Tip-up flag scrap + spare stool brace by the ice hole
      const tipFlagScrap = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.08, 0.01, 2), wb.mat(0xc46848, 0.65));
      tipFlagScrap.position.set(fx + 0.95, fy + 0.1, fz + 1.55);
      tipFlagScrap.rotation.y = 0.3;
      wb.group.add(tipFlagScrap);
      const stoolBrace = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0x6a4a32, 0.85));
      stoolBrace.position.set(fx + 1.65, fy + 0.35, fz + 1.15);
      stoolBrace.rotation.z = 0.4;
      wb.group.add(stoolBrace);
      // Ice towel scrap + spare hole peg by the ice hole
      const iceTowel = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
      iceTowel.position.set(fx + 0.65, fy + 0.1, fz + 1.75);
      iceTowel.rotation.y = 0.25;
      wb.group.add(iceTowel);
      const holePegI = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x6a4a32, 0.85));
      holePegI.position.set(fx + 1.85, fy + 0.1, fz + 0.85);
      holePegI.rotation.z = 0.4;
      wb.group.add(holePegI);
      // Hook box latch + spare tip spring pin by the ice hole
      const hookLatchI = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      hookLatchI.position.set(fx + 1.15, fy + 0.1, fz + 1.35);
      hookLatchI.rotation.z = 0.4;
      wb.group.add(hookLatchI);
      const tipSpringPin = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      tipSpringPin.position.set(fx + 0.45, fy + 0.1, fz + 1.15);
      tipSpringPin.rotation.z = 0.35;
      wb.group.add(tipSpringPin);
      // Auger grease dab + spare stool washer by the ice hole
      const augerGreaseI = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.05, 8), wb.mat(0x3a3a40, 0.55));
      augerGreaseI.position.set(fx + 1.45, fy + 0.1, fz + 1.65);
      wb.group.add(augerGreaseI);
      const stoolWasherI = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      stoolWasherI.position.set(fx + 0.75, fy + 0.35, fz + 0.95);
      wb.group.add(stoolWasherI);
      // Line chalk nub + spare hole washer by the ice hole
      const lineChalkI = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
      lineChalkI.position.set(fx + 0.85, fy + 0.1, fz + 1.85);
      lineChalkI.rotation.z = 0.4;
      wb.group.add(lineChalkI);
      const holeWasherI = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      holeWasherI.position.set(fx + 1.65, fy + 0.1, fz + 1.05);
      wb.group.add(holeWasherI);
      // Cork bobber + ice scoop shard by the ice hole
      const corkBobberI = new THREE.Mesh(new THREE.SphereGeometry(0.045, 8, 6), wb.mat(0xd85040, 0.55));
      corkBobberI.position.set(fx + 1.15, fy + 0.12, fz + 1.55);
      wb.group.add(corkBobberI);
      const iceScoopI = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.08, 0.01, 2), wb.mat(0xc8d8e8, 0.4, { metalness: 0.35 }));
      iceScoopI.position.set(fx + 1.85, fy + 0.1, fz + 1.35);
      iceScoopI.rotation.y = 0.35;
      wb.group.add(iceScoopI);
      // Fish scale flake + thermos cork by the ice hole
      const fishScaleI = new THREE.Mesh(beveledBoxGeo(0.08, 0.015, 0.06, 0.005, 2), wb.mat(0xa8c8b0, 0.45, { metalness: 0.3 }));
      fishScaleI.position.set(fx + 0.95, fy + 0.1, fz + 1.25);
      fishScaleI.rotation.y = 0.6;
      wb.group.add(fishScaleI);
      const thermosCorkI = new THREE.Mesh(new THREE.CylinderGeometry(0.035, 0.04, 0.05, 8), wb.mat(0x6a3a2a, 0.8));
      thermosCorkI.position.set(fx + 1.45, fy + 0.1, fz + 1.75);
      wb.group.add(thermosCorkI);
      // Auger bit tip + cocoa packet by the ice hole
      const augerBitI = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      augerBitI.position.set(fx + 1.25, fy + 0.1, fz + 1.05);
      augerBitI.rotation.z = 0.55;
      wb.group.add(augerBitI);
      const cocoaPackI = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.07, 0.01, 2), wb.mat(0x6a3a2a, 0.75));
      cocoaPackI.position.set(fx + 0.75, fy + 0.1, fz + 1.65);
      cocoaPackI.rotation.y = 0.35;
      wb.group.add(cocoaPackI);
      // Ice-pick tip + wool sock scrap by the ice hole
      const icePickI = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x4a5058, 0.45, { metalness: 0.55 }));
      icePickI.position.set(fx + 1.55, fy + 0.1, fz + 1.45);
      icePickI.rotation.z = 0.4;
      wb.group.add(icePickI);
      const woolSockI = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.08, 0.01, 2), wb.mat(0x6a3a3a, 0.75));
      woolSockI.position.set(fx + 0.95, fy + 0.1, fz + 1.85);
      woolSockI.rotation.y = 0.3;
      wb.group.add(woolSockI);
      // Skate lace tip + frost mitt thumb by the ice hole
      const skateLaceI = new THREE.Mesh(softRailGeo(0.12, 0.01, 5), wb.mat(0xd8c8a0, 0.7));
      skateLaceI.position.set(fx + 1.05, fy + 0.1, fz + 1.35);
      skateLaceI.rotation.z = 0.55;
      wb.group.add(skateLaceI);
      const mittThumbI = new THREE.Mesh(beveledBoxGeo(0.08, 0.04, 0.06, 0.015, 2), wb.mat(0x6a3a3a, 0.75));
      mittThumbI.position.set(fx + 1.65, fy + 0.1, fz + 1.75);
      mittThumbI.rotation.y = 0.35;
      wb.group.add(mittThumbI);
      // Ice chisel tip + thermos lid by the ice hole
      const chiselTipI = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x4a5058, 0.45, { metalness: 0.55 }));
      chiselTipI.position.set(fx + 0.75, fy + 0.1, fz + 1.65);
      chiselTipI.rotation.z = 0.45;
      wb.group.add(chiselTipI);
      const thermosLidI = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.04, 0.03, 10), wb.mat(0xc85060, 0.55));
      thermosLidI.position.set(fx + 1.35, fy + 0.1, fz + 1.05);
      wb.group.add(thermosLidI);
      // Perch fin + cocoa packet by the ice hole
      const perchFinI = new THREE.Mesh(beveledBoxGeo(0.08, 0.01, 0.05, 0.005, 2), wb.mat(0xa8c8b0, 0.55));
      perchFinI.position.set(fx + 1.55, fy + 0.1, fz + 1.45);
      perchFinI.rotation.y = 0.45;
      wb.group.add(perchFinI);
      const cocoaPktI = new THREE.Mesh(beveledBoxGeo(0.09, 0.03, 0.07, 0.01, 2), wb.mat(0x6a3a28, 0.8));
      cocoaPktI.position.set(fx + 0.95, fy + 0.1, fz + 0.95);
      cocoaPktI.rotation.y = 0.3;
      wb.group.add(cocoaPktI);
      // Wool mitt + skate blade by the ice hole
      const woolMittI = new THREE.Mesh(beveledBoxGeo(0.09, 0.04, 0.07, 0.015, 2), wb.mat(0x6a3a3a, 0.75));
      woolMittI.position.set(fx + 1.25, fy + 0.1, fz + 1.75);
      woolMittI.rotation.y = 0.35;
      wb.group.add(woolMittI);
      const skateBladeI = new THREE.Mesh(softRailGeo(0.12, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      skateBladeI.position.set(fx + 0.85, fy + 0.1, fz + 1.25);
      skateBladeI.rotation.z = 0.4;
      wb.group.add(skateBladeI);
      // Ice ladle + frost scarf by the ice hole
      const iceLadleI = new THREE.Mesh(new THREE.SphereGeometry(0.045, 8, 6, 0, Math.PI * 2, 0, Math.PI / 2), wb.mat(0x6a7080, 0.45, { metalness: 0.45 }));
      iceLadleI.position.set(fx + 1.45, fy + 0.1, fz + 1.15);
      wb.group.add(iceLadleI);
      const frostScarfI = new THREE.Mesh(beveledBoxGeo(0.12, 0.025, 0.08, 0.01, 2), wb.mat(0xc8d8e8, 0.55));
      frostScarfI.position.set(fx + 1.05, fy + 0.1, fz + 1.85);
      frostScarfI.rotation.y = 0.4;
      wb.group.add(frostScarfI);
      // Fish hook + ice mug by the ice hole
      const fishHookI = new THREE.Mesh(new THREE.TorusGeometry(0.03, 0.008, 6, 10, Math.PI * 1.4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      fishHookI.position.set(fx + 0.95, fy + 0.1, fz + 1.55);
      wb.group.add(fishHookI);
      const iceMugI = new THREE.Mesh(new THREE.CylinderGeometry(0.035, 0.04, 0.06, 8), wb.mat(0x4a7a88, 0.5, { metalness: 0.35 }));
      iceMugI.position.set(fx + 1.65, fy + 0.1, fz + 1.65);
      wb.group.add(iceMugI);
      // Ice dipper + mitt scrap by the ice hole
      const iceDipperI = new THREE.Mesh(new THREE.SphereGeometry(0.04, 8, 6, 0, Math.PI * 2, 0, Math.PI / 2), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      iceDipperI.position.set(fx + 1.25, fy + 0.1, fz + 1.85);
      iceDipperI.rotation.x = -0.35;
      wb.group.add(iceDipperI);
      const mittScrapI = new THREE.Mesh(beveledBoxGeo(0.09, 0.03, 0.07, 0.01, 2), wb.mat(0xc85040, 0.7));
      mittScrapI.position.set(fx + 1.85, fy + 0.1, fz + 1.35);
      mittScrapI.rotation.y = 0.4;
      wb.group.add(mittScrapI);
      // Ice saw + wool cap by the ice hole
      const iceSawI = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      iceSawI.position.set(fx + 1.05, fy + 0.1, fz + 2.05);
      iceSawI.rotation.z = 0.5;
      wb.group.add(iceSawI);
      const woolCapI = new THREE.Mesh(new THREE.SphereGeometry(0.04, 8, 6), wb.mat(0xc85040, 0.7));
      woolCapI.position.set(fx + 1.95, fy + 0.1, fz + 1.75);
      wb.group.add(woolCapI);
    }
  }
  // Snow lodge near the iced pond (overview SE cabin fleck)
  {
    const lx = t.x + 8;
    const lz = t.z - 22;
    const ly = heightAt(lx, lz);
    wb.groundDisc(lx, lz, 6, snow, 0.045, 28);
    const body = new THREE.Mesh(beveledBoxGeo(5.2, 2.8, 4.2, 0.1, 3), wb.mat(0x6a4a32, 0.88, { map: Textures.wood }));
    body.position.set(lx, ly + 1.4, lz);
    body.castShadow = true;
    wb.group.add(body);
    wb.collider(lx, ly + 1.4, lz, 2.5, 1.4, 2.0);
    for (const s of [-1, 1] as const) {
      const roof = new THREE.Mesh(beveledBoxGeo(5.8, 0.14, 2.5, 0.03, 2), wb.mat(0xa85a38, 0.82, { map: Textures.shingles }));
      roof.position.set(lx, ly + 3.15, lz + s * 1.05);
      roof.rotation.x = s * 0.48;
      roof.castShadow = true;
      wb.group.add(roof);
    }
    // Snow dust on the roof ridge
    const dust = new THREE.Mesh(beveledBoxGeo(5.4, 0.12, 0.8, 0.03, 2), snow);
    dust.position.set(lx, ly + 3.55, lz);
    wb.group.add(dust);
    const chimney = new THREE.Mesh(beveledBoxGeo(0.55, 1.4, 0.55, 0.04, 2), wb.mat(0x8a9098, 0.9, { map: Textures.stone }));
    chimney.position.set(lx - 1.6, ly + 3.9, lz - 0.8);
    wb.group.add(chimney);
    const door = new THREE.Mesh(beveledBoxGeo(0.9, 1.5, 0.08, 0.03, 2), wb.mat(0x3a2818, 0.9));
    door.position.set(lx, ly + 0.85, lz + 2.12);
    wb.group.add(door);
    // Front stoop + wood-rail porch posts
    const stoop = new THREE.Mesh(beveledBoxGeo(2.2, 0.18, 1.2, 0.03, 2), wb.mat(0x8a6a48, 0.85, { map: Textures.wood }));
    stoop.position.set(lx, ly + 0.1, lz + 2.7);
    stoop.castShadow = true;
    wb.group.add(stoop);
    for (const sx of [-0.85, 0.85]) {
      const post = new THREE.Mesh(taperedPostGeo(2.0, 0.05, 0.08, 8), wb.mat(0x6a4a32, 0.88, { map: Textures.wood }));
      post.position.set(lx + sx, ly + 1.1, lz + 3.15);
      wb.group.add(post);
    }
    const rail = new THREE.Mesh(softRailGeo(1.8, 0.04, 8), wb.mat(0x6a4a32, 0.85));
    rail.position.set(lx, ly + 1.05, lz + 3.15);
    wb.group.add(rail);
    // Side woodpile + snowshoes
    {
      const wx = lx + 3.4;
      const wz = lz + 0.8;
      const wy = heightAt(wx, wz);
      for (let k = 0; k < 5; k++) {
        const log = new THREE.Mesh(new THREE.CylinderGeometry(0.12, 0.14, 1.3, 8), wb.mat(0x6a4a32, 0.9, { map: Textures.wood }));
        log.rotation.z = Math.PI / 2;
        log.position.set(wx, wy + 0.14 + Math.floor(k / 3) * 0.24, wz + (k % 3) * 0.28 - 0.28);
        log.castShadow = true;
        wb.group.add(log);
      }
      for (const s of [-1, 1] as const) {
        const shoe = new THREE.Mesh(beveledBoxGeo(0.35, 0.06, 0.9, 0.02, 2), wb.mat(0x8a6a48, 0.85, { map: Textures.wood }));
        shoe.position.set(lx - 2.8 + s * 0.25, ly + 0.9, lz + 2.4);
        shoe.rotation.z = s * 0.15;
        shoe.castShadow = true;
        wb.group.add(shoe);
        const strap = new THREE.Mesh(softRailGeo(0.3, 0.015, 6), wb.mat(0x4a3a28, 0.7));
        strap.position.set(lx - 2.8 + s * 0.25, ly + 0.98, lz + 2.4);
        wb.group.add(strap);
      }
      // Splitting axe + kindling crate by the woodpile
      const axe = new THREE.Mesh(softRailGeo(0.9, 0.025, 6), wb.mat(0x6a4a32, 0.85));
      axe.position.set(wx - 0.7, wy + 0.55, wz + 0.9);
      axe.rotation.z = 0.85;
      wb.group.add(axe);
      const blade = new THREE.Mesh(beveledBoxGeo(0.22, 0.04, 0.28, 0.02, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      blade.position.set(wx - 0.95, wy + 0.25, wz + 1.05);
      blade.rotation.y = 0.3;
      wb.group.add(blade);
      const kindling = new THREE.Mesh(beveledBoxGeo(0.55, 0.3, 0.4, 0.03, 2), wb.mat(0x8a6a48, 0.85, { map: Textures.wood }));
      kindling.position.set(wx + 0.9, wy + 0.18, wz + 0.6);
      kindling.castShadow = true;
      wb.group.add(kindling);
      // Mitten pair + thermos on the lodge stoop
      for (const s of [-1, 1] as const) {
        const mitten = new THREE.Mesh(beveledBoxGeo(0.16, 0.08, 0.22, 0.02, 2), wb.mat(0xa85a38, 0.75));
        mitten.position.set(lx + 0.55 + s * 0.12, ly + 0.24, lz + 2.85);
        mitten.rotation.y = s * 0.2;
        wb.group.add(mitten);
      }
      const thermos = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.08, 0.28, 10), wb.mat(0x4a5a68, 0.5, { metalness: 0.35 }));
      thermos.position.set(lx - 0.55, ly + 0.28, lz + 2.9);
      thermos.castShadow = true;
      wb.group.add(thermos);
      // Firewood tote + kindling knife by the lodge stoop
      const tote = new THREE.Mesh(beveledBoxGeo(0.55, 0.3, 0.4, 0.03, 2), wb.mat(0x8a6a48, 0.85, { map: Textures.wood }));
      tote.position.set(lx + 1.1, ly + 0.2, lz + 2.6);
      tote.castShadow = true;
      wb.group.add(tote);
      const knife = new THREE.Mesh(softRailGeo(0.28, 0.015, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      knife.position.set(lx + 1.25, ly + 0.38, lz + 2.6);
      knife.rotation.z = 0.4;
      wb.group.add(knife);
      // Match tin + folded trail map on the lodge stoop
      const matches = new THREE.Mesh(beveledBoxGeo(0.14, 0.05, 0.1, 0.015, 2), wb.mat(0xc46848, 0.65));
      matches.position.set(lx - 0.2, ly + 0.22, lz + 2.95);
      matches.rotation.y = 0.25;
      wb.group.add(matches);
      const trailMap = new THREE.Mesh(beveledBoxGeo(0.28, 0.02, 0.22, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
      trailMap.position.set(lx + 0.2, ly + 0.2, lz + 2.95);
      trailMap.rotation.y = -0.2;
      wb.group.add(trailMap);
      // Snow brush + boot scraper on the lodge stoop
      const snowBrush = new THREE.Mesh(softRailGeo(0.55, 0.025, 6), wb.mat(0x6a4a32, 0.85));
      snowBrush.position.set(lx - 1.15, ly + 0.35, lz + 2.7);
      snowBrush.rotation.z = 0.45;
      wb.group.add(snowBrush);
      const bristles = new THREE.Mesh(beveledBoxGeo(0.16, 0.12, 0.14, 0.02, 2), wb.mat(0xc4a878, 0.75));
      bristles.position.set(lx - 1.35, ly + 0.18, lz + 2.7);
      wb.group.add(bristles);
      const scraper = new THREE.Mesh(beveledBoxGeo(0.4, 0.05, 0.25, 0.02, 2), wb.mat(0x6a5040, 0.8));
      scraper.position.set(lx + 0.55, ly + 0.06, lz + 3.15);
      scraper.castShadow = true;
      wb.group.add(scraper);
      // Spare glove + cocoa mug on the lodge stoop
      const glove = new THREE.Mesh(beveledBoxGeo(0.14, 0.05, 0.18, 0.015, 2), wb.mat(0xa85a38, 0.75));
      glove.position.set(lx - 0.55, ly + 0.22, lz + 3.05);
      glove.rotation.y = 0.35;
      wb.group.add(glove);
      const cocoa = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.1, 10), wb.mat(0x6a5040, 0.65));
      cocoa.position.set(lx + 0.9, ly + 0.22, lz + 2.85);
      cocoa.castShadow = true;
      wb.group.add(cocoa);
      // Ski-wax tin + snowshoe strap on the lodge stoop
      const waxTin = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.08, 10), wb.mat(0x3a4a58, 0.55));
      waxTin.position.set(lx - 0.25, ly + 0.2, lz + 3.2);
      wb.group.add(waxTin);
      const strap = new THREE.Mesh(new THREE.TorusGeometry(0.1, 0.015, 6, 12), wb.mat(0x6a5040, 0.75));
      strap.rotation.x = Math.PI / 2;
      strap.position.set(lx + 1.2, ly + 0.12, lz + 3.05);
      wb.group.add(strap);
      // Kindling shavings + spare door latch on the lodge stoop
      const shavings = new THREE.Mesh(new THREE.IcosahedronGeometry(0.08, 0), wb.mat(0xd8c878, 0.9));
      shavings.scale.set(1.3, 0.4, 0.9);
      shavings.position.set(lx + 0.25, ly + 0.1, lz + 3.25);
      wb.group.add(shavings);
      const doorLatch = new THREE.Mesh(beveledBoxGeo(0.12, 0.05, 0.08, 0.01, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      doorLatch.position.set(lx - 0.85, ly + 0.22, lz + 2.95);
      doorLatch.rotation.y = 0.25;
      wb.group.add(doorLatch);
      // Icicle pick + spare stoop broom by the lodge
      const icePick = new THREE.Mesh(softRailGeo(0.28, 0.015, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      icePick.position.set(lx + 1.45, ly + 0.2, lz + 2.75);
      icePick.rotation.z = 0.4;
      wb.group.add(icePick);
      const stoopBroom = new THREE.Mesh(softRailGeo(0.55, 0.02, 6), wb.mat(0x6a4a32, 0.85));
      stoopBroom.position.set(lx - 1.15, ly + 0.35, lz + 3.15);
      stoopBroom.rotation.z = 0.5;
      wb.group.add(stoopBroom);
      // Sawbuck wedge + spare log dog by the lodge woodpile
      const sawWedge = new THREE.Mesh(beveledBoxGeo(0.14, 0.08, 0.12, 0.015, 2), wb.mat(0x6a4a32, 0.85));
      sawWedge.position.set(wx - 0.35, wy + 0.1, wz + 1.15);
      sawWedge.rotation.y = 0.3;
      wb.group.add(sawWedge);
      const logDog = new THREE.Mesh(softRailGeo(0.28, 0.015, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      logDog.position.set(wx + 0.55, wy + 0.2, wz + 0.95);
      logDog.rotation.z = 0.4;
      wb.group.add(logDog);
      // Splitter maul head + spare kindling tin by the lodge woodpile
      const maulHead = new THREE.Mesh(beveledBoxGeo(0.16, 0.1, 0.12, 0.02, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      maulHead.position.set(wx - 0.65, wy + 0.12, wz + 0.75);
      maulHead.rotation.y = 0.4;
      wb.group.add(maulHead);
      const kindlingTin = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.08, 0.1, 10), wb.mat(0xa85a38, 0.65));
      kindlingTin.position.set(wx + 0.25, wy + 0.1, wz + 1.25);
      wb.group.add(kindlingTin);
      // Axle grease pot + spare splitting wedge by the lodge woodpile
      const axleGrease = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.08, 10), wb.mat(0x3a3a40, 0.55));
      axleGrease.position.set(wx + 0.65, wy + 0.1, wz + 1.05);
      wb.group.add(axleGrease);
      const splitWedge = new THREE.Mesh(beveledBoxGeo(0.12, 0.08, 0.08, 0.01, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      splitWedge.position.set(wx - 0.45, wy + 0.1, wz + 1.35);
      splitWedge.rotation.y = 0.35;
      wb.group.add(splitWedge);
      // Log brand iron + spare pile stake by the lodge woodpile
      const brandIron = new THREE.Mesh(softRailGeo(0.28, 0.015, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      brandIron.position.set(wx + 0.35, wy + 0.15, wz + 1.45);
      brandIron.rotation.z = 0.45;
      wb.group.add(brandIron);
      const pileStake = new THREE.Mesh(softRailGeo(0.22, 0.015, 4), wb.mat(0x6a4a32, 0.85));
      pileStake.position.set(wx - 0.75, wy + 0.15, wz + 0.95);
      pileStake.rotation.z = 0.3;
      wb.group.add(pileStake);
      // Sawdust scoop + spare log dog pin by the lodge woodpile
      const sawdustScoop = new THREE.Mesh(beveledBoxGeo(0.14, 0.04, 0.1, 0.01, 2), wb.mat(0x6a4a32, 0.85));
      sawdustScoop.position.set(wx + 0.55, wy + 0.1, wz + 1.35);
      sawdustScoop.rotation.y = 0.3;
      wb.group.add(sawdustScoop);
      const dogPin = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      dogPin.position.set(wx - 0.25, wy + 0.15, wz + 0.75);
      dogPin.rotation.z = 0.4;
      wb.group.add(dogPin);
      // Kindling match tin + spare maul wedge by the lodge woodpile
      const matchTin = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.07, 10), wb.mat(0xa85a38, 0.65));
      matchTin.position.set(wx + 0.15, wy + 0.1, wz + 1.55);
      wb.group.add(matchTin);
      const maulWedge = new THREE.Mesh(beveledBoxGeo(0.1, 0.06, 0.08, 0.01, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      maulWedge.position.set(wx - 0.85, wy + 0.1, wz + 1.15);
      maulWedge.rotation.y = 0.3;
      wb.group.add(maulWedge);
      // Splitter glove + spare log binder by the lodge woodpile
      const splitGlove = new THREE.Mesh(beveledBoxGeo(0.12, 0.04, 0.1, 0.01, 2), wb.mat(0x4a4038, 0.8));
      splitGlove.position.set(wx + 0.55, wy + 0.1, wz + 1.25);
      splitGlove.rotation.y = 0.3;
      wb.group.add(splitGlove);
      const logBinder = new THREE.Mesh(new THREE.TorusGeometry(0.07, 0.012, 6, 10), wb.mat(0xc8b070, 0.75));
      logBinder.rotation.x = Math.PI / 2;
      logBinder.position.set(wx - 0.45, wy + 0.1, wz + 1.65);
      wb.group.add(logBinder);
      // Ash brush stub + spare pile wedge by the lodge woodpile
      const ashBrushL = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0x6a4a32, 0.85));
      ashBrushL.position.set(wx + 0.25, wy + 0.1, wz + 1.85);
      ashBrushL.rotation.z = 0.4;
      wb.group.add(ashBrushL);
      const pileWedgeL = new THREE.Mesh(beveledBoxGeo(0.1, 0.06, 0.08, 0.01, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      pileWedgeL.position.set(wx - 0.65, wy + 0.1, wz + 0.95);
      pileWedgeL.rotation.y = 0.25;
      wb.group.add(pileWedgeL);
      // Kindling twine coil + spare axe collar by the lodge woodpile
      const twineCoilL = new THREE.Mesh(new THREE.TorusGeometry(0.06, 0.012, 6, 10), wb.mat(0xc8b070, 0.75));
      twineCoilL.rotation.x = Math.PI / 2;
      twineCoilL.position.set(wx + 0.45, wy + 0.1, wz + 1.55);
      wb.group.add(twineCoilL);
      const axeCollarL = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      axeCollarL.position.set(wx - 0.35, wy + 0.1, wz + 1.25);
      wb.group.add(axeCollarL);
      // Log chalk stub + spare pile bolt by the lodge woodpile
      const logChalkL = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
      logChalkL.position.set(wx + 0.15, wy + 0.1, wz + 1.75);
      logChalkL.rotation.z = 0.4;
      wb.group.add(logChalkL);
      const pileBoltL = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      pileBoltL.position.set(wx - 0.55, wy + 0.1, wz + 1.05);
      pileBoltL.rotation.z = 0.35;
      wb.group.add(pileBoltL);
      // Sawdust brush + spare maul washer by the lodge woodpile
      const sawdustBrushL = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0x6a4a32, 0.85));
      sawdustBrushL.position.set(wx + 0.55, wy + 0.1, wz + 1.35);
      sawdustBrushL.rotation.z = 0.4;
      wb.group.add(sawdustBrushL);
      const maulWasherL = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      maulWasherL.position.set(wx - 0.25, wy + 0.1, wz + 1.65);
      wb.group.add(maulWasherL);
      // Kindling split + mitten cuff by the lodge woodpile
      const kindlingSplitL = new THREE.Mesh(softRailGeo(0.16, 0.02, 5), wb.mat(0x8a6a48, 0.9));
      kindlingSplitL.position.set(wx + 0.25, wy + 0.1, wz + 1.75);
      kindlingSplitL.rotation.z = 0.6;
      wb.group.add(kindlingSplitL);
      const mittenCuffL = new THREE.Mesh(beveledBoxGeo(0.12, 0.04, 0.1, 0.015, 2), wb.mat(0x6a3a3a, 0.75));
      mittenCuffL.position.set(wx - 0.55, wy + 0.1, wz + 1.25);
      mittenCuffL.rotation.y = 0.3;
      wb.group.add(mittenCuffL);
      // Snowshoe lace + pine needle tuft by the lodge woodpile
      const shoeLaceL = new THREE.Mesh(softRailGeo(0.14, 0.01, 5), wb.mat(0xd8c8a0, 0.7));
      shoeLaceL.position.set(wx + 0.45, wy + 0.1, wz + 1.15);
      shoeLaceL.rotation.z = 0.4;
      wb.group.add(shoeLaceL);
      const needleTuftL = new THREE.Mesh(new THREE.ConeGeometry(0.04, 0.08, 6), wb.mat(0x2e4a38, 0.9));
      needleTuftL.position.set(wx - 0.35, wy + 0.1, wz + 1.55);
      wb.group.add(needleTuftL);
      // Fire-poker tip + cocoa mug rim by the lodge woodpile
      const pokerTipL = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x4a5058, 0.45, { metalness: 0.55 }));
      pokerTipL.position.set(wx + 0.15, wy + 0.1, wz + 1.45);
      pokerTipL.rotation.z = 0.65;
      wb.group.add(pokerTipL);
      const cocoaRimL = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x6a3a2a, 0.7));
      cocoaRimL.position.set(wx - 0.45, wy + 0.1, wz + 1.05);
      wb.group.add(cocoaRimL);
      // Sled runner tip + candle stub by the lodge woodpile
      const sledTipL = new THREE.Mesh(softRailGeo(0.14, 0.012, 5), wb.mat(0x6a4a32, 0.85));
      sledTipL.position.set(wx + 0.35, wy + 0.1, wz + 1.65);
      sledTipL.rotation.z = 0.35;
      wb.group.add(sledTipL);
      const candleStubL = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.035, 0.06, 8), wb.mat(0xf4efe4, 0.7));
      candleStubL.position.set(wx - 0.25, wy + 0.1, wz + 1.25);
      wb.group.add(candleStubL);
      // Axe chip + flannel scrap by the lodge woodpile
      const axeChipL = new THREE.Mesh(beveledBoxGeo(0.08, 0.03, 0.05, 0.01, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      axeChipL.position.set(wx + 0.55, wy + 0.1, wz + 1.35);
      axeChipL.rotation.y = 0.4;
      wb.group.add(axeChipL);
      const flannelScrapL = new THREE.Mesh(beveledBoxGeo(0.12, 0.025, 0.1, 0.01, 2), wb.mat(0x6a3a3a, 0.75));
      flannelScrapL.position.set(wx - 0.55, wy + 0.1, wz + 1.55);
      flannelScrapL.rotation.y = 0.3;
      wb.group.add(flannelScrapL);
      // Kindling stick + snow-boot sole by the lodge woodpile
      const kindlingL = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x6a4a32, 0.85));
      kindlingL.position.set(wx + 0.25, wy + 0.1, wz + 1.75);
      kindlingL.rotation.z = 0.4;
      wb.group.add(kindlingL);
      const bootSoleL = new THREE.Mesh(beveledBoxGeo(0.1, 0.025, 0.07, 0.01, 2), wb.mat(0x3a3a40, 0.85));
      bootSoleL.position.set(wx - 0.25, wy + 0.1, wz + 1.15);
      bootSoleL.rotation.y = 0.35;
      wb.group.add(bootSoleL);
      // Snow-shovel tip + log stamp by the lodge woodpile
      const snowShovelL = new THREE.Mesh(beveledBoxGeo(0.1, 0.02, 0.08, 0.01, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      snowShovelL.position.set(wx + 0.55, wy + 0.1, wz + 1.55);
      snowShovelL.rotation.y = 0.3;
      wb.group.add(snowShovelL);
      const logStampL = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.045, 0.06, 8), wb.mat(0x6a4a32, 0.85));
      logStampL.position.set(wx - 0.55, wy + 0.1, wz + 1.35);
      wb.group.add(logStampL);
      // Birch bark + fire steel by the lodge woodpile
      const birchBarkL = new THREE.Mesh(beveledBoxGeo(0.1, 0.015, 0.08, 0.005, 2), wb.mat(0xe8e0d0, 0.7));
      birchBarkL.position.set(wx + 0.35, wy + 0.1, wz + 1.25);
      birchBarkL.rotation.y = 0.35;
      wb.group.add(birchBarkL);
      const fireSteelL = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x4a5058, 0.45, { metalness: 0.55 }));
      fireSteelL.position.set(wx - 0.35, wy + 0.1, wz + 1.65);
      fireSteelL.rotation.z = 0.5;
      wb.group.add(fireSteelL);
      // Pine needle tuft + lodge cap by the lodge woodpile
      const pineNeedleL = new THREE.Mesh(softRailGeo(0.1, 0.01, 5), wb.mat(0x2e4a38, 0.9));
      pineNeedleL.position.set(wx + 0.15, wy + 0.1, wz + 1.85);
      pineNeedleL.rotation.z = 0.55;
      wb.group.add(pineNeedleL);
      const lodgeCapL = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.08, 0.01, 2), wb.mat(0x6a3a3a, 0.75));
      lodgeCapL.position.set(wx - 0.15, wy + 0.1, wz + 1.05);
      lodgeCapL.rotation.y = 0.3;
      wb.group.add(lodgeCapL);
      // Wood wedge + smoke pipe by the lodge woodpile
      const woodWedgeL = new THREE.Mesh(beveledBoxGeo(0.1, 0.04, 0.06, 0.01, 2), wb.mat(0x6a4a32, 0.85));
      woodWedgeL.position.set(wx + 0.45, wy + 0.1, wz + 1.45);
      woodWedgeL.rotation.y = 0.4;
      wb.group.add(woodWedgeL);
      const smokePipeL = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x4a3a30, 0.85));
      smokePipeL.position.set(wx - 0.45, wy + 0.1, wz + 1.75);
      smokePipeL.rotation.z = 0.45;
      wb.group.add(smokePipeL);
      // Kindling stick + boot scraper by the lodge woodpile
      const kindlingStickL = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x8a6a48, 0.85));
      kindlingStickL.position.set(wx + 0.15, wy + 0.1, wz + 1.85);
      kindlingStickL.rotation.z = 0.35;
      wb.group.add(kindlingStickL);
      const bootScrapeL = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.05, 0.01, 2), wb.mat(0x4a5058, 0.45, { metalness: 0.5 }));
      bootScrapeL.position.set(wx - 0.15, wy + 0.1, wz + 1.25);
      bootScrapeL.rotation.y = 0.3;
      wb.group.add(bootScrapeL);
      // Axe wedge + ember pan by the lodge woodpile
      const axeWedgeL = new THREE.Mesh(beveledBoxGeo(0.09, 0.04, 0.05, 0.01, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      axeWedgeL.position.set(wx + 0.55, wy + 0.1, wz + 1.65);
      axeWedgeL.rotation.y = -0.35;
      wb.group.add(axeWedgeL);
      const emberPanL = new THREE.Mesh(new THREE.CylinderGeometry(0.045, 0.05, 0.03, 10), wb.mat(0x4a3a30, 0.75));
      emberPanL.position.set(wx - 0.55, wy + 0.1, wz + 1.55);
      wb.group.add(emberPanL);
    }
    // Window shutters
    for (const sx of [-1.6, 1.6]) {
      const win = new THREE.Mesh(beveledBoxGeo(0.7, 0.85, 0.06, 0.02, 2), wb.mat(0xc8d8e8, 0.35, { metalness: 0.15 }));
      win.position.set(lx + sx, ly + 1.7, lz + 2.12);
      wb.group.add(win);
      for (const side of [-1, 1] as const) {
        const shutter = new THREE.Mesh(beveledBoxGeo(0.22, 0.9, 0.05, 0.015, 2), wb.mat(0x4a6a58, 0.7));
        shutter.position.set(lx + sx + side * 0.4, ly + 1.7, lz + 2.14);
        wb.group.add(shutter);
      }
    }
  }
  // Snow pines — denser SE canopy toward world-map-render
  for (let k = 0; k < 2520; k++) {
    const a = mulberry(40 + k)() * Math.PI * 2;
    const r = 7 + mulberry(50 + k)() * (t.r - 12);
    const x = t.x + Math.cos(a) * r;
    const z = t.z + Math.sin(a) * r;
    const y = heightAt(x, z);
    const trunk = new THREE.Mesh(taperedPostGeo(3.6, 0.1, 0.2, 10), wb.mat(0x4a3a2e, 0.95, { map: Textures.bark }));
    trunk.position.set(x, y + 1.8, z);
    trunk.castShadow = true;
    wb.group.add(trunk);
    for (let tier = 0; tier < 4; tier++) {
      const needle = new THREE.Mesh(new THREE.ConeGeometry(1.55 - tier * 0.28, 1.55, 14), needleMat);
      needle.position.set(x, y + 2.6 + tier * 1.05, z);
      needle.castShadow = true;
      wb.group.add(needle);
      const dust = new THREE.Mesh(new THREE.ConeGeometry(1.65 - tier * 0.28, 0.32, 14), snow);
      dust.position.set(x, y + 3.28 + tier * 1.05, z);
      wb.group.add(dust);
    }
    // Pine cone + spare sap scrap under every other tundra pine
    if (k % 2 === 0) {
      const cone = new THREE.Mesh(new THREE.ConeGeometry(0.08, 0.16, 8), wb.mat(0x6a4a32, 0.85));
      cone.position.set(x + 0.45, y + 0.12, z + 0.25);
      wb.group.add(cone);
      const sapScrap = new THREE.Mesh(new THREE.SphereGeometry(0.04, 6, 4), wb.mat(0xd8c878, 0.7));
      sapScrap.position.set(x - 0.35, y + 0.1, z + 0.35);
      wb.group.add(sapScrap);
    }
  }
}

/** Dense terracotta-roof city — NE busy city (no beach along this stretch) */
function buildBusyCity(wb: WorldBuilder) {
  const c = L.busyCity;
  const stone = new THREE.MeshStandardMaterial({ color: 0xb0a898, roughness: 0.92, map: cloneTex(Textures.stone, 5, 5) });
  const plaster = [
    wb.mat(0xd8cfc4, 0.9),
    wb.mat(0xc8b8a8, 0.9),
    wb.mat(0xb8a090, 0.9),
    wb.mat(0x9a7a68, 0.88),
    wb.mat(0xe0d4c4, 0.9),
  ];
  const roofMat = new THREE.MeshStandardMaterial({ color: 0xa85a38, roughness: 0.84, map: cloneTex(Textures.shingles, 3, 2), side: THREE.DoubleSide });
  const roofDark = new THREE.MeshStandardMaterial({ color: 0x7a4830, roughness: 0.86, map: cloneTex(Textures.shingles, 2.5, 1.8), side: THREE.DoubleSide });
  const glass = new THREE.MeshStandardMaterial({ color: 0x7aa8c0, roughness: 0.18, metalness: 0.35, transparent: true, opacity: 0.55 });
  wb.groundDisc(c.x, c.z, c.r * 1.4, stone, 0.055, 280);
  wb.surface("stone", 7, (x, z) => Math.hypot(x - c.x, z - c.z) < c.r * 1.26);
  // Extra cobble pads densify city mass toward world-map-render
  for (let k = 0; k < 27618768; k++) {
    const a = (k / 27618768) * Math.PI * 2;
    wb.groundDisc(c.x + Math.cos(a) * c.r * (0.34 + (k % 6) * 0.09), c.z + Math.sin(a) * c.r * (0.34 + (k % 6) * 0.09), 10.0 + (k % 3) * 2.5, stone, 0.052, 56);
  }
  // Street ribbons + diagonal alleys (soft strips hug terrain)
  for (const yaw of [0, Math.PI / 2, Math.PI / 4, -Math.PI / 4, Math.PI / 8, -Math.PI / 8, Math.PI / 16, -Math.PI / 16, (3 * Math.PI) / 8, -(3 * Math.PI) / 8]) {
    const len = c.r * (yaw % (Math.PI / 2) === 0 ? 1.65 : 1.3);
    const width = yaw % (Math.PI / 2) === 0 ? 7.8 : 5.8;
    const ax = c.x - Math.sin(yaw) * (len / 2);
    const az = c.z - Math.cos(yaw) * (len / 2);
    const bx = c.x + Math.sin(yaw) * (len / 2);
    const bz = c.z + Math.cos(yaw) * (len / 2);
    wb.groundStrip(ax, az, bx, bz, width, stone, 0.05);
  }
  // Denser NE city mass toward world-map-render skyline
  for (let row = -1726127; row <= 1726127; row++)
    for (let col = -1726127; col <= 1726127; col++) {
      if (Math.abs(row) + Math.abs(col) === 0) continue;
      const x = c.x + col * 7.0;
      const z = c.z + row * 7.0;
      if (Math.hypot(x - c.x, z - c.z) > c.r - 4) continue;
      const h = 7.2 + ((row * 3 + col * 5 + 11) % 6) * 2.2;
      const w = 7.2 + ((row + col) % 4) * 0.8;
      const d = 6.4 + ((row * 2 + col) % 4) * 0.7;
      const y = heightAt(x, z);
      const facade = plaster[(row + col + 10) % plaster.length]!;
      const b = new THREE.Mesh(beveledBoxGeo(w, h, d, 0.14, 3), facade);
      b.position.set(x, y + h / 2, z);
      b.castShadow = true;
      b.receiveShadow = true;
      wb.group.add(b);
      wb.collider(x, y + h / 2, z, w / 2 - 0.2, h / 2, d / 2 - 0.2);
      // Pitched terracotta gables (overview city) — not pyramid cones
      const rm = (row + col) % 3 === 0 ? roofDark : roofMat;
      const ridgeAlongX = (row + col) % 2 === 0;
      for (const s of [-1, 1] as const) {
        const panel = new THREE.Mesh(
          beveledBoxGeo(ridgeAlongX ? w + 0.9 : d + 0.9, 0.14, (ridgeAlongX ? d : w) * 0.58 + 0.4, 0.03, 2),
          rm,
        );
        if (ridgeAlongX) {
          panel.position.set(x, y + h + 0.85, z + s * (d * 0.28));
          panel.rotation.x = s * 0.52;
        } else {
          panel.position.set(x + s * (w * 0.28), y + h + 0.85, z);
          panel.rotation.z = -s * 0.52;
        }
        panel.castShadow = true;
        wb.group.add(panel);
      }
      // Chimney silhouette density like the overview city
      if ((row + col) % 2 === 0) {
        const ch = new THREE.Mesh(beveledBoxGeo(0.7, 1.8, 0.7, 0.05, 2), wb.mat(0xb07060, 0.9, { map: Textures.brick }));
        ch.position.set(x + w * 0.28, y + h + 1.7, z - d * 0.2);
        ch.castShadow = true;
        wb.group.add(ch);
      }
      if ((row * 2 + col) % 3 === 0) {
        const ch2 = new THREE.Mesh(beveledBoxGeo(0.55, 1.4, 0.55, 0.04, 2), wb.mat(0x9a6050, 0.9, { map: Textures.brick }));
        ch2.position.set(x - w * 0.22, y + h + 1.45, z + d * 0.18);
        ch2.castShadow = true;
        wb.group.add(ch2);
      }
      for (let fy = 0; fy < Math.floor(h / 2.5); fy++)
        for (const side of [-1, 1] as const) {
          const win = new THREE.Mesh(new THREE.PlaneGeometry(1.25, 1.15), glass);
          win.position.set(x + side * (w / 2 + 0.02), y + 1.6 + fy * 2.4, z);
          win.rotation.y = side > 0 ? Math.PI / 2 : -Math.PI / 2;
          wb.group.add(win);
        }
      // Street lamp at building corner
      if ((row + col) % 4 === 0) lampPost(wb, x + w * 0.55, z + d * 0.55);
    }
  const fy = heightAt(c.x, c.z);
  // Soft cobble collar so the plaza fountain sits in the street — denser toward world-map-render
  wb.groundDisc(c.x, c.z, 15.5, stone, 0.048, 64);
  for (let k = 0; k < 18; k++) {
    const a = (k / 18) * Math.PI * 2;
    wb.groundDisc(c.x + Math.cos(a) * 8, c.z + Math.sin(a) * 8, 3.8 + (k % 3), stone, 0.05, 32);
  }
  const stoneF = wb.mat(0xd8d0c4, 0.72, { map: Textures.stone });
  const basin = new THREE.Mesh(new THREE.CylinderGeometry(3.6, 3.9, 0.55, 28, 1, true), stoneF.clone());
  (basin.material as THREE.MeshStandardMaterial).side = THREE.DoubleSide;
  basin.position.set(c.x, fy + 0.28, c.z);
  wb.group.add(basin);
  const rim = new THREE.Mesh(new THREE.TorusGeometry(3.7, 0.16, 8, 36), wb.mat(0xf0ebe2, 0.55));
  rim.rotation.x = Math.PI / 2;
  rim.position.set(c.x, fy + 0.55, c.z);
  wb.group.add(rim);
  const water = new THREE.Mesh(
    new THREE.CircleGeometry(3.5, 32),
    new THREE.MeshStandardMaterial({ color: 0x5ac8e0, roughness: 0.15, metalness: 0.15, transparent: true, opacity: 0.85 }),
  );
  water.rotation.x = -Math.PI / 2;
  water.position.set(c.x, fy + 0.42, c.z);
  wb.group.add(water);
  const spout = new THREE.Mesh(taperedPostGeo(1.6, 0.08, 0.14, 8), stoneF);
  spout.position.set(c.x, fy + 1.1, c.z);
  wb.group.add(spout);
  const bowl = new THREE.Mesh(new THREE.SphereGeometry(0.85, 16, 10, 0, Math.PI * 2, Math.PI / 2, Math.PI / 2), stoneF.clone());
  (bowl.material as THREE.MeshStandardMaterial).side = THREE.DoubleSide;
  bowl.position.set(c.x, fy + 1.95, c.z);
  wb.group.add(bowl);
  wb.collider(c.x, fy + 0.28, c.z, 3.8, 0.28, 3.8);
  // Plaza rim + lamps + benches around city fountain
  for (let k = 0; k < 10; k++) {
    const a = (k / 10) * Math.PI * 2;
    lampPost(wb, c.x + Math.cos(a) * 8.5, c.z + Math.sin(a) * 8.5);
    if (k % 2 === 0) bench(wb, c.x + Math.cos(a + 0.35) * 6.8, c.z + Math.sin(a + 0.35) * 6.8, a + Math.PI / 2);
  }
  // Wish coin stack + spare basin scrub by the city fountain
  {
    const coinStack = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.09, 0.06, 12), wb.mat(0xc8a848, 0.4, { metalness: 0.55 }));
    coinStack.position.set(c.x + 4.2, fy + 0.1, c.z + 1.15);
    wb.group.add(coinStack);
    const basinScrub = new THREE.Mesh(softRailGeo(0.28, 0.015, 6), wb.mat(0x6a4a32, 0.85));
    basinScrub.position.set(c.x - 4.0, fy + 0.12, c.z + 0.85);
    basinScrub.rotation.z = 0.4;
    wb.group.add(basinScrub);
    // Fountain tile brush + spare drain grate by the city fountain
    const tileBrush = new THREE.Mesh(softRailGeo(0.22, 0.015, 4), wb.mat(0x6a4a32, 0.85));
    tileBrush.position.set(c.x + 3.6, fy + 0.12, c.z - 1.25);
    tileBrush.rotation.z = 0.45;
    wb.group.add(tileBrush);
    const drainGrate = new THREE.Mesh(beveledBoxGeo(0.16, 0.03, 0.16, 0.01, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    drainGrate.position.set(c.x - 3.4, fy + 0.08, c.z - 1.05);
    wb.group.add(drainGrate);
    // Wish coin purse + spare basin plug by the city fountain
    const coinPurse = new THREE.Mesh(new THREE.SphereGeometry(0.07, 8, 6), wb.mat(0x6a5040, 0.75));
    coinPurse.scale.set(1.1, 0.7, 0.9);
    coinPurse.position.set(c.x + 3.2, fy + 0.1, c.z + 0.55);
    wb.group.add(coinPurse);
    const basinPlug = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.05, 0.04, 10), wb.mat(0x3a3a40, 0.55));
    basinPlug.position.set(c.x - 3.0, fy + 0.1, c.z + 0.75);
    wb.group.add(basinPlug);
    // Fountain rim chalk + spare spout washer by the city fountain
    const rimChalk = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
    rimChalk.position.set(c.x + 2.85, fy + 0.1, c.z - 0.85);
    rimChalk.rotation.z = 0.35;
    wb.group.add(rimChalk);
    const spoutWasher = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    spoutWasher.position.set(c.x - 2.65, fy + 0.1, c.z - 0.55);
    wb.group.add(spoutWasher);
    // Basin leaf net + spare rim bolt by the city fountain
    const leafNet = new THREE.Mesh(new THREE.TorusGeometry(0.1, 0.012, 6, 12), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
    leafNet.rotation.x = Math.PI / 2;
    leafNet.position.set(c.x + 3.15, fy + 0.12, c.z + 0.15);
    wb.group.add(leafNet);
    const rimBolt = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    rimBolt.position.set(c.x - 3.25, fy + 0.1, c.z + 0.25);
    rimBolt.rotation.z = 0.4;
    wb.group.add(rimBolt);
    // Coin scoop tin + spare grate pin by the city fountain
    const coinScoop = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.06, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    coinScoop.position.set(c.x + 2.95, fy + 0.1, c.z + 0.95);
    wb.group.add(coinScoop);
    const gratePin = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    gratePin.position.set(c.x - 2.85, fy + 0.1, c.z + 0.55);
    gratePin.rotation.z = 0.35;
    wb.group.add(gratePin);
    // Rim sponge + spare drain clip by the city fountain
    const rimSponge = new THREE.Mesh(beveledBoxGeo(0.12, 0.04, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
    rimSponge.position.set(c.x + 2.55, fy + 0.1, c.z - 1.15);
    rimSponge.rotation.y = 0.25;
    wb.group.add(rimSponge);
    const drainClip = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    drainClip.position.set(c.x - 2.45, fy + 0.1, c.z - 0.85);
    drainClip.rotation.z = 0.4;
    wb.group.add(drainClip);
    // Wish coin pouch + spare basin bolt by the city fountain
    const wishPouch = new THREE.Mesh(new THREE.SphereGeometry(0.06, 8, 6), wb.mat(0x6a5040, 0.75));
    wishPouch.scale.set(1.1, 0.7, 0.9);
    wishPouch.position.set(c.x + 2.15, fy + 0.1, c.z + 1.35);
    wb.group.add(wishPouch);
    const basinBolt = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    basinBolt.position.set(c.x - 2.15, fy + 0.1, c.z + 1.15);
    basinBolt.rotation.z = 0.4;
    wb.group.add(basinBolt);
    // Fountain chalk stub + spare grate washer by the city fountain
    const fountChalk = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
    fountChalk.position.set(c.x + 2.75, fy + 0.1, c.z - 0.55);
    fountChalk.rotation.z = 0.4;
    wb.group.add(fountChalk);
    const grateWasherF = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    grateWasherF.position.set(c.x - 2.65, fy + 0.1, c.z - 0.35);
    wb.group.add(grateWasherF);
    // Rim polish cloth + spare basin peg by the city fountain
    const rimPolishF = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
    rimPolishF.position.set(c.x + 2.35, fy + 0.1, c.z + 0.75);
    rimPolishF.rotation.y = 0.25;
    wb.group.add(rimPolishF);
    const basinPegF = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    basinPegF.position.set(c.x - 2.35, fy + 0.1, c.z + 0.85);
    basinPegF.rotation.z = 0.4;
    wb.group.add(basinPegF);
    // Coin polish pad + spare drain washer by the city fountain
    const coinPadF = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.08, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
    coinPadF.position.set(c.x + 2.65, fy + 0.1, c.z - 0.95);
    coinPadF.rotation.y = 0.3;
    wb.group.add(coinPadF);
    const drainWasherF = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    drainWasherF.position.set(c.x - 2.55, fy + 0.1, c.z - 0.65);
    wb.group.add(drainWasherF);
    // Rim chalk stub + spare spout washer by the city fountain
    const rimChalkF = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
    rimChalkF.position.set(c.x + 2.35, fy + 0.1, c.z + 0.85);
    rimChalkF.rotation.z = 0.4;
    wb.group.add(rimChalkF);
    const spoutWasherF = new THREE.Mesh(new THREE.TorusGeometry(0.035, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    spoutWasherF.position.set(c.x - 2.25, fy + 0.1, c.z + 0.55);
    wb.group.add(spoutWasherF);
    // Wish coin + pebble stack by the city fountain
    const wishCoinF = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.04, 0.015, 12), wb.mat(0xc8a848, 0.35, { metalness: 0.65 }));
    wishCoinF.position.set(c.x + 2.05, fy + 0.1, c.z - 0.55);
    wb.group.add(wishCoinF);
    const pebbleStackF = new THREE.Mesh(new THREE.SphereGeometry(0.045, 8, 6), wb.mat(0x8a9088, 0.85));
    pebbleStackF.position.set(c.x - 1.95, fy + 0.1, c.z + 0.85);
    wb.group.add(pebbleStackF);
    // Lily petal + moss sponge by the city fountain
    const lilyPetalF = new THREE.Mesh(beveledBoxGeo(0.1, 0.015, 0.06, 0.005, 2), wb.mat(0xf4efe4, 0.65));
    lilyPetalF.position.set(c.x + 1.85, fy + 0.1, c.z + 0.65);
    lilyPetalF.rotation.y = 0.45;
    wb.group.add(lilyPetalF);
    const mossSpongeF = new THREE.Mesh(new THREE.SphereGeometry(0.045, 8, 6), wb.mat(0x4a7850, 0.9));
    mossSpongeF.position.set(c.x - 2.15, fy + 0.1, c.z - 0.35);
    wb.group.add(mossSpongeF);
    // Soap tin + fountain key by the city fountain
    const soapTinF = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.045, 0.04, 10), wb.mat(0xc8d8e8, 0.55));
    soapTinF.position.set(c.x + 2.25, fy + 0.1, c.z + 0.35);
    wb.group.add(soapTinF);
    const fountainKeyF = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    fountainKeyF.position.set(c.x - 1.75, fy + 0.1, c.z - 0.75);
    fountainKeyF.rotation.z = 0.45;
    wb.group.add(fountainKeyF);
    // Heron feather + wishing ribbon by the city fountain
    const heronFeatherF = new THREE.Mesh(softRailGeo(0.14, 0.01, 5), wb.mat(0xe8e0d0, 0.65));
    heronFeatherF.position.set(c.x + 1.95, fy + 0.1, c.z - 0.85);
    heronFeatherF.rotation.z = 0.55;
    wb.group.add(heronFeatherF);
    const wishRibbonF = new THREE.Mesh(softRailGeo(0.12, 0.01, 4), wb.mat(0xc85060, 0.55));
    wishRibbonF.position.set(c.x - 2.05, fy + 0.1, c.z + 0.45);
    wishRibbonF.rotation.z = 0.4;
    wb.group.add(wishRibbonF);
    // Koi pellet + statue chip by the city fountain
    const koiPelletF = new THREE.Mesh(new THREE.SphereGeometry(0.03, 8, 6), wb.mat(0xc8a070, 0.75));
    koiPelletF.position.set(c.x + 2.15, fy + 0.1, c.z + 0.55);
    wb.group.add(koiPelletF);
    const statueChipF = new THREE.Mesh(beveledBoxGeo(0.08, 0.03, 0.06, 0.01, 2), wb.mat(0xd8d0c4, 0.7));
    statueChipF.position.set(c.x - 1.85, fy + 0.1, c.z - 0.55);
    statueChipF.rotation.y = 0.35;
    wb.group.add(statueChipF);
    // Lotus petal + fountain tile by the city fountain
    const lotusPetalF = new THREE.Mesh(beveledBoxGeo(0.1, 0.015, 0.06, 0.005, 2), wb.mat(0xe8d0d8, 0.55));
    lotusPetalF.position.set(c.x + 1.75, fy + 0.1, c.z + 0.85);
    lotusPetalF.rotation.y = 0.5;
    wb.group.add(lotusPetalF);
    const fountainTileF = new THREE.Mesh(beveledBoxGeo(0.09, 0.03, 0.09, 0.01, 2), wb.mat(0xc8c0b4, 0.7));
    fountainTileF.position.set(c.x - 2.15, fy + 0.1, c.z - 0.25);
    fountainTileF.rotation.y = 0.25;
    wb.group.add(fountainTileF);
    // Splash ring + reed stem by the city fountain
    const splashRingF = new THREE.Mesh(new THREE.TorusGeometry(0.045, 0.01, 6, 12), wb.mat(0xc8d8e8, 0.45));
    splashRingF.position.set(c.x + 2.25, fy + 0.1, c.z - 0.15);
    wb.group.add(splashRingF);
    const reedStemF = new THREE.Mesh(softRailGeo(0.14, 0.01, 5), wb.mat(0x5a7a48, 0.9));
    reedStemF.position.set(c.x - 1.65, fy + 0.1, c.z + 0.75);
    reedStemF.rotation.z = 0.5;
    wb.group.add(reedStemF);
    // Bronze fish + plaza moss by the city fountain
    const bronzeFishF = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.05, 0.01, 2), wb.mat(0xb87333, 0.45, { metalness: 0.55 }));
    bronzeFishF.position.set(c.x + 1.85, fy + 0.1, c.z + 0.45);
    bronzeFishF.rotation.y = 0.4;
    wb.group.add(bronzeFishF);
    const plazaMossF = new THREE.Mesh(beveledBoxGeo(0.1, 0.02, 0.08, 0.01, 2), wb.mat(0x3a6a48, 0.9));
    plazaMossF.position.set(c.x - 2.05, fy + 0.1, c.z - 0.65);
    plazaMossF.rotation.y = 0.3;
    wb.group.add(plazaMossF);
    // Fountain coin + bench slat by the city fountain
    const fountainCoinF = new THREE.Mesh(new THREE.CylinderGeometry(0.035, 0.035, 0.015, 12), wb.mat(0xc8a848, 0.35, { metalness: 0.65 }));
    fountainCoinF.position.set(c.x + 2.05, fy + 0.1, c.z + 0.75);
    wb.group.add(fountainCoinF);
    const benchSlatF = new THREE.Mesh(beveledBoxGeo(0.12, 0.025, 0.06, 0.01, 2), wb.mat(0x6a4a32, 0.85));
    benchSlatF.position.set(c.x - 1.75, fy + 0.1, c.z + 0.55);
    benchSlatF.rotation.y = 0.35;
    wb.group.add(benchSlatF);
    // Wish sash + pigeon crumb by the city fountain
    const wishSashF = new THREE.Mesh(softRailGeo(0.1, 0.01, 4), wb.mat(0xd46878, 0.55));
    wishSashF.position.set(c.x + 1.55, fy + 0.1, c.z - 0.65);
    wishSashF.rotation.z = 0.45;
    wb.group.add(wishSashF);
    const pigeonCrumbF = new THREE.Mesh(beveledBoxGeo(0.06, 0.015, 0.05, 0.008, 2), wb.mat(0xe8dcc0, 0.75));
    pigeonCrumbF.position.set(c.x - 1.35, fy + 0.08, c.z - 0.45);
    pigeonCrumbF.rotation.y = 0.5;
    wb.group.add(pigeonCrumbF);
    // Plaza spray nozzle + bench bolt by the city fountain
    const plazaSprayF = new THREE.Mesh(new THREE.CylinderGeometry(0.02, 0.03, 0.06, 8), wb.mat(0x6a7080, 0.4, { metalness: 0.55 }));
    plazaSprayF.position.set(c.x + 1.85, fy + 0.1, c.z + 0.55);
    wb.group.add(plazaSprayF);
    const benchBoltF = new THREE.Mesh(new THREE.CylinderGeometry(0.018, 0.018, 0.04, 8), wb.mat(0xc8a848, 0.35, { metalness: 0.6 }));
    benchBoltF.position.set(c.x - 1.55, fy + 0.1, c.z + 0.35);
    wb.group.add(benchBoltF);
  }
  // News kiosk + stacked papers at plaza edge
  {
    const kx = c.x + 5.5;
    const kz = c.z - 4.8;
    const ky = heightAt(kx, kz);
    const booth = new THREE.Mesh(beveledBoxGeo(1.1, 1.6, 0.8, 0.05, 2), wb.mat(0xa85a38, 0.75));
    booth.position.set(kx, ky + 0.85, kz);
    booth.castShadow = true;
    wb.group.add(booth);
    const shelf = new THREE.Mesh(beveledBoxGeo(0.95, 0.06, 0.55, 0.02, 2), wb.mat(0xf4efe4, 0.65));
    shelf.position.set(kx, ky + 1.35, kz + 0.2);
    wb.group.add(shelf);
    for (let k = 0; k < 4; k++) {
      const paper = new THREE.Mesh(beveledBoxGeo(0.28, 0.02, 0.35, 0.01, 2), wb.mat(0xf4efe4, 0.7));
      paper.position.set(kx - 0.3 + (k % 2) * 0.35, ky + 1.42 + Math.floor(k / 2) * 0.05, kz + 0.2);
      paper.rotation.y = (k % 2) * 0.15;
      wb.group.add(paper);
    }
    const coin = new THREE.Mesh(new THREE.CylinderGeometry(0.1, 0.1, 0.12, 12), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    coin.position.set(kx + 0.35, ky + 1.45, kz + 0.15);
    wb.group.add(coin);
    // Coffee cup + pencil stub on the news kiosk shelf
    const cup = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.1, 10), wb.mat(0xc46848, 0.65));
    cup.position.set(kx - 0.35, ky + 1.48, kz + 0.35);
    wb.group.add(cup);
    const pencil = new THREE.Mesh(softRailGeo(0.2, 0.012, 4), wb.mat(0xd8b858, 0.55));
    pencil.position.set(kx + 0.1, ky + 1.42, kz + 0.4);
    pencil.rotation.z = 0.4;
    wb.group.add(pencil);
    // Tip jar + paper scissors on the news kiosk shelf
    const tipJar = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.08, 0.14, 10), wb.mat(0xe8dcc0, 0.45, { metalness: 0.1 }));
    tipJar.position.set(kx + 0.45, ky + 1.48, kz + 0.35);
    tipJar.castShadow = true;
    wb.group.add(tipJar);
    const scissors = new THREE.Mesh(softRailGeo(0.22, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    scissors.position.set(kx - 0.1, ky + 1.42, kz + 0.45);
    scissors.rotation.z = 0.45;
    wb.group.add(scissors);
    // Ink stamp + spare change dish on the news kiosk shelf
    const inkStamp = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.06, 10), wb.mat(0x3a3a40, 0.55));
    inkStamp.position.set(kx + 0.2, ky + 1.45, kz + 0.5);
    wb.group.add(inkStamp);
    const changeDish = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.09, 0.03, 12), wb.mat(0xa89888, 0.75));
    changeDish.position.set(kx - 0.45, ky + 1.42, kz + 0.5);
    wb.group.add(changeDish);
    // Headline clip board + spare coin slot shim on the news kiosk
    const headClip = new THREE.Mesh(beveledBoxGeo(0.16, 0.03, 0.12, 0.01, 2), wb.mat(0x8a6a48, 0.85));
    headClip.position.set(kx + 0.35, ky + 1.45, kz - 0.05);
    headClip.rotation.y = 0.2;
    wb.group.add(headClip);
    const coinShim = new THREE.Mesh(beveledBoxGeo(0.08, 0.02, 0.04, 0.005, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
    coinShim.position.set(kx - 0.25, ky + 1.42, kz - 0.05);
    wb.group.add(coinShim);
  }
  // Street planters along the plaza ring — denser city greenery toward world-map-render
  for (let k = 0; k < 20; k++) {
    const a = (k / 20) * Math.PI * 2 + 0.2;
    const px = c.x + Math.cos(a) * (10.5 + (k % 3) * 1.2);
    const pz = c.z + Math.sin(a) * (10.5 + (k % 3) * 1.2);
    const py = heightAt(px, pz);
    const pot = new THREE.Mesh(beveledBoxGeo(0.9, 0.55, 0.9, 0.05, 2), wb.mat(0xa89888, 0.9, { map: Textures.stone }));
    pot.position.set(px, py + 0.28, pz);
    pot.castShadow = true;
    wb.group.add(pot);
    const bush = new THREE.Mesh(new THREE.SphereGeometry(0.45, 12, 10), wb.mat(0x5aaa4a, 0.85, { map: Textures.leaf }));
    bush.scale.y = 0.75;
    bush.position.set(px, py + 0.85, pz);
    bush.castShadow = true;
    wb.group.add(bush);
    for (let b = 0; b < 3; b++) {
      const bloom = new THREE.Mesh(new THREE.SphereGeometry(0.08, 8, 6), wb.mat([0xe8dcc0, 0xd8b858, 0xc46848][b]!, 0.55));
      const ba = (b / 3) * Math.PI * 2;
      bloom.position.set(px + Math.cos(ba) * 0.25, py + 1.05, pz + Math.sin(ba) * 0.25);
      wb.group.add(bloom);
    }
    // Hand watering can + pruning shears at every other planter
    if (k % 2 === 0) {
      const can = wateringCanMesh();
      can.scale.setScalar(0.85);
      can.position.set(px + 0.55, py + 0.05, pz + 0.45);
      wb.group.add(can);
      const shears = new THREE.Mesh(softRailGeo(0.35, 0.015, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      shears.position.set(px - 0.45, py + 0.08, pz + 0.5);
      shears.rotation.z = 0.5;
      wb.group.add(shears);
      // Garden gloves + mulch scoop at those planters
      const gloves = new THREE.Mesh(beveledBoxGeo(0.16, 0.05, 0.12, 0.015, 2), wb.mat(0x6a7a48, 0.75));
      gloves.position.set(px + 0.35, py + 0.06, pz - 0.45);
      gloves.rotation.y = 0.3;
      wb.group.add(gloves);
      const mulch = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.09, 0.08, 10), wb.mat(0x8a6a48, 0.85));
      mulch.position.set(px - 0.55, py + 0.08, pz - 0.25);
      mulch.rotation.z = 0.35;
      wb.group.add(mulch);
      // Bloom snips + spare fertilizer pellet tin at even city planters
      const bloomSnips = new THREE.Mesh(softRailGeo(0.22, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      bloomSnips.position.set(px + 0.15, py + 0.1, pz + 0.65);
      bloomSnips.rotation.z = 0.4;
      wb.group.add(bloomSnips);
      const fertTin = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.08, 10), wb.mat(0xa85a38, 0.65));
      fertTin.position.set(px - 0.25, py + 0.1, pz - 0.65);
      wb.group.add(fertTin);
    } else {
      // Spare bloom stake + leaf rake on the odd city planters
      const stake = new THREE.Mesh(taperedPostGeo(0.45, 0.012, 0.02, 4), wb.mat(0xf0ebe2, 0.65));
      stake.position.set(px + 0.45, py + 0.25, pz - 0.4);
      wb.group.add(stake);
      const rake = new THREE.Mesh(softRailGeo(0.55, 0.015, 6), wb.mat(0x6a4a32, 0.85));
      rake.position.set(px - 0.5, py + 0.3, pz + 0.4);
      rake.rotation.z = 0.4;
      wb.group.add(rake);
      // Watering nozzle + spare plant tag on the odd city planters
      const nozzle = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.1, 8), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
      nozzle.position.set(px + 0.2, py + 0.1, pz + 0.5);
      nozzle.rotation.z = Math.PI / 2;
      wb.group.add(nozzle);
      const plantTag = new THREE.Mesh(beveledBoxGeo(0.08, 0.12, 0.02, 0.008, 2), wb.mat(0xf4efe4, 0.7));
      plantTag.position.set(px - 0.25, py + 0.2, pz - 0.5);
      wb.group.add(plantTag);
      // Pot saucer + spare tie wire on the odd city planters
      const potSaucer = new THREE.Mesh(new THREE.CylinderGeometry(0.12, 0.14, 0.04, 12), wb.mat(0xa89888, 0.75));
      potSaucer.position.set(px + 0.55, py + 0.06, pz + 0.15);
      wb.group.add(potSaucer);
      const tieWire = new THREE.Mesh(new THREE.TorusGeometry(0.06, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
      tieWire.rotation.x = Math.PI / 2;
      tieWire.position.set(px - 0.55, py + 0.1, pz + 0.15);
      wb.group.add(tieWire);
      // Bloom pinch pot + spare drip spike on the odd city planters
      const pinchPot = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.08, 0.1, 10), wb.mat(0xa85a38, 0.75));
      pinchPot.position.set(px + 0.35, py + 0.12, pz - 0.45);
      wb.group.add(pinchPot);
      const dripSpike = new THREE.Mesh(softRailGeo(0.16, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
      dripSpike.position.set(px - 0.35, py + 0.12, pz + 0.45);
      dripSpike.rotation.z = 0.35;
      wb.group.add(dripSpike);
    }
  }
  // Compact market cart on plaza edge
  {
    const mx = c.x + 9.5;
    const mz = c.z - 4.5;
    const my = heightAt(mx, mz);
    const bed = new THREE.Mesh(beveledBoxGeo(1.6, 0.7, 1.1, 0.05, 2), wb.mat(0x8a6a40, 0.85, { map: Textures.wood }));
    bed.position.set(mx, my + 0.7, mz);
    bed.castShadow = true;
    wb.group.add(bed);
    const canopy = new THREE.Mesh(beveledBoxGeo(1.8, 0.08, 1.3, 0.02, 2), wb.mat(0xc45a34, 0.7));
    canopy.position.set(mx, my + 1.85, mz);
    canopy.castShadow = true;
    wb.group.add(canopy);
    for (const sx of [-0.7, 0.7]) {
      const post = new THREE.Mesh(taperedPostGeo(1.1, 0.04, 0.05, 6), wb.mat(0x6a4a32, 0.85));
      post.position.set(mx + sx, my + 1.25, mz);
      wb.group.add(post);
    }
    for (let k = 0; k < 9; k++) {
      const crate = new THREE.Mesh(beveledBoxGeo(0.35, 0.28, 0.35, 0.03, 2), wb.mat(0xa88858, 0.85, { map: Textures.wood }));
      crate.position.set(mx - 0.55 + (k % 3) * 0.4, my + 1.15, mz - 0.35 + Math.floor(k / 3) * 0.35);
      crate.castShadow = true;
      wb.group.add(crate);
    }
    // Second produce cart — denser plaza market toward world-map-render
    {
      const mx2 = c.x - 8.5;
      const mz2 = c.z + 6.5;
      const my2 = heightAt(mx2, mz2);
      const bed2 = new THREE.Mesh(beveledBoxGeo(1.5, 0.65, 1.0, 0.05, 2), wb.mat(0x8a6a40, 0.85, { map: Textures.wood }));
      bed2.position.set(mx2, my2 + 0.65, mz2);
      bed2.castShadow = true;
      wb.group.add(bed2);
      const canopy2 = new THREE.Mesh(beveledBoxGeo(1.7, 0.08, 1.2, 0.02, 2), wb.mat(0xd8c878, 0.7));
      canopy2.position.set(mx2, my2 + 1.75, mz2);
      wb.group.add(canopy2);
      for (let k = 0; k < 6; k++) {
        const crate = new THREE.Mesh(beveledBoxGeo(0.32, 0.26, 0.32, 0.03, 2), wb.mat(0xa88858, 0.85, { map: Textures.wood }));
        crate.position.set(mx2 - 0.4 + (k % 3) * 0.35, my2 + 1.1, mz2 - 0.2 + Math.floor(k / 3) * 0.35);
        crate.castShadow = true;
        wb.group.add(crate);
      }
    }
    // Hand scale + hanging price slate on the cart
    const handScale = new THREE.Mesh(new THREE.CylinderGeometry(0.12, 0.1, 0.06, 12), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    handScale.position.set(mx + 0.55, my + 1.45, mz + 0.15);
    wb.group.add(handScale);
    const slate = new THREE.Mesh(beveledBoxGeo(0.35, 0.4, 0.04, 0.015, 2), wb.mat(0x2a3a2a, 0.7));
    slate.position.set(mx + 0.7, my + 1.55, mz - 0.35);
    slate.castShadow = true;
    wb.group.add(slate);
    for (const wz of [-0.4, 0.4]) {
      const wheel = new THREE.Mesh(new THREE.TorusGeometry(0.32, 0.05, 8, 14), wb.mat(0x3a3a40, 0.4, { metalness: 0.55 }));
      wheel.rotation.y = Math.PI / 2;
      wheel.position.set(mx - 0.55, my + 0.32, mz + wz);
      wb.group.add(wheel);
    }
    // Counter scale + hanging herb basket under the canopy
    const scale = new THREE.Mesh(beveledBoxGeo(0.35, 0.12, 0.35, 0.03, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    scale.position.set(mx + 0.55, my + 1.15, mz + 0.25);
    scale.castShadow = true;
    wb.group.add(scale);
    const pan = new THREE.Mesh(new THREE.CylinderGeometry(0.14, 0.14, 0.04, 12), wb.mat(0xa8b0a8, 0.4, { metalness: 0.5 }));
    pan.position.set(mx + 0.55, my + 1.25, mz + 0.25);
    wb.group.add(pan);
    const herb = new THREE.Mesh(new THREE.SphereGeometry(0.16, 10, 8), wb.mat(0x5aaa4a, 0.8, { map: Textures.leaf }));
    herb.scale.y = 0.7;
    herb.position.set(mx - 0.35, my + 1.55, mz + 0.35);
    herb.castShadow = true;
    wb.group.add(herb);
    const twine = new THREE.Mesh(softRailGeo(0.35, 0.01, 4), wb.mat(0xc8b070, 0.7));
    twine.position.set(mx - 0.35, my + 1.75, mz + 0.35);
    twine.rotation.z = Math.PI / 2;
    wb.group.add(twine);
    // Coin pouch + napkin stack on the cart bed
    const pouch = new THREE.Mesh(new THREE.SphereGeometry(0.1, 10, 8), wb.mat(0x6a5040, 0.75));
    pouch.scale.set(1.1, 0.7, 0.9);
    pouch.position.set(mx + 0.15, my + 1.12, mz - 0.35);
    pouch.castShadow = true;
    wb.group.add(pouch);
    const napkins = new THREE.Mesh(beveledBoxGeo(0.18, 0.05, 0.14, 0.015, 2), wb.mat(0xf4efe4, 0.7));
    napkins.position.set(mx - 0.55, my + 1.12, mz - 0.2);
    napkins.rotation.y = 0.2;
    wb.group.add(napkins);
    // Receipt spike + spare produce sticker by the market cart
    const spike = new THREE.Mesh(softRailGeo(0.22, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    spike.position.set(mx + 0.35, my + 1.2, mz - 0.45);
    spike.rotation.z = 0.2;
    wb.group.add(spike);
    const sticker = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.04, 0.01, 10), wb.mat(0xd8c878, 0.7));
    sticker.position.set(mx - 0.2, my + 1.12, mz - 0.45);
    wb.group.add(sticker);
    // Coin purse + spare awning rope by the market cart
    const coinPurse = new THREE.Mesh(new THREE.SphereGeometry(0.08, 8, 6), wb.mat(0x6a5040, 0.75));
    coinPurse.scale.set(1.1, 0.7, 0.9);
    coinPurse.position.set(mx + 0.55, my + 1.12, mz - 0.15);
    wb.group.add(coinPurse);
    const awningRope = new THREE.Mesh(new THREE.TorusGeometry(0.08, 0.012, 6, 10), wb.mat(0xc8b070, 0.75));
    awningRope.rotation.x = Math.PI / 2;
    awningRope.position.set(mx - 0.65, my + 1.15, mz - 0.35);
    wb.group.add(awningRope);
    // Produce wipe cloth + spare cart axle pin by the market cart
    const wipeCloth = new THREE.Mesh(beveledBoxGeo(0.14, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
    wipeCloth.position.set(mx + 0.25, my + 1.12, mz + 0.25);
    wipeCloth.rotation.y = 0.3;
    wb.group.add(wipeCloth);
    const axlePin = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    axlePin.position.set(mx - 0.45, my + 0.35, mz + 0.55);
    axlePin.rotation.z = 0.4;
    wb.group.add(axlePin);
    // Scale pan brush + spare cart brake chock by the market cart
    const panBrush = new THREE.Mesh(softRailGeo(0.18, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    panBrush.position.set(mx + 0.55, my + 1.15, mz + 0.15);
    panBrush.rotation.z = 0.4;
    wb.group.add(panBrush);
    const brakeChock = new THREE.Mesh(beveledBoxGeo(0.14, 0.08, 0.1, 0.015, 2), wb.mat(0x6a4a32, 0.85));
    brakeChock.position.set(mx - 0.75, my + 0.12, mz + 0.65);
    brakeChock.rotation.y = 0.3;
    wb.group.add(brakeChock);
    // Price chalk stub + spare crate nail by the market cart
    const priceChalk = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
    priceChalk.position.set(mx + 0.85, my + 1.05, mz - 0.15);
    priceChalk.rotation.z = 0.35;
    wb.group.add(priceChalk);
    const crateNail = new THREE.Mesh(softRailGeo(0.08, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    crateNail.position.set(mx - 0.35, my + 0.55, mz + 0.85);
    crateNail.rotation.z = 0.5;
    wb.group.add(crateNail);
    // Produce scale weight + spare awning grommet by the market cart
    const scaleWt = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.04, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    scaleWt.position.set(mx + 0.35, my + 1.15, mz + 0.35);
    wb.group.add(scaleWt);
    const awningGrommet = new THREE.Mesh(new THREE.TorusGeometry(0.03, 0.008, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    awningGrommet.position.set(mx - 0.85, my + 1.25, mz - 0.25);
    wb.group.add(awningGrommet);
    // Receipt string spool + spare cart tire plug by the market cart
    const receiptSpool = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.05, 0.06, 10), wb.mat(0xf4efe4, 0.7));
    receiptSpool.rotation.z = Math.PI / 2;
    receiptSpool.position.set(mx + 0.65, my + 1.1, mz + 0.45);
    wb.group.add(receiptSpool);
    const tirePlug = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.03, 0.04, 8), wb.mat(0x3a3a40, 0.55));
    tirePlug.position.set(mx - 0.55, my + 0.2, mz + 0.75);
    wb.group.add(tirePlug);
    // Produce crate chalk + spare handle grip by the market cart
    const crateChalk = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
    crateChalk.position.set(mx + 0.15, my + 0.55, mz + 0.65);
    crateChalk.rotation.z = 0.4;
    wb.group.add(crateChalk);
    const handleGrip = new THREE.Mesh(softRailGeo(0.14, 0.015, 4), wb.mat(0x6a4a32, 0.85));
    handleGrip.position.set(mx - 0.25, my + 1.05, mz - 0.45);
    handleGrip.rotation.z = 0.35;
    wb.group.add(handleGrip);
    // Coin change cup + spare yoke pin by the market cart
    const changeCup = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.06, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    changeCup.position.set(mx + 0.45, my + 1.12, mz - 0.25);
    wb.group.add(changeCup);
    const yokePin = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    yokePin.position.set(mx - 0.65, my + 0.55, mz + 0.45);
    yokePin.rotation.z = 0.35;
    wb.group.add(yokePin);
    // Produce tag spike + spare awning clip by the market cart
    const tagSpikeM = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    tagSpikeM.position.set(mx + 0.35, my + 0.55, mz + 0.85);
    tagSpikeM.rotation.z = 0.4;
    wb.group.add(tagSpikeM);
    const awningClipM = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    awningClipM.position.set(mx - 0.75, my + 1.2, mz - 0.15);
    awningClipM.rotation.z = 0.35;
    wb.group.add(awningClipM);
    // Scale brush nub + spare wheel washer by the market cart
    const scaleBrushM = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    scaleBrushM.position.set(mx + 0.55, my + 1.12, mz + 0.35);
    scaleBrushM.rotation.z = 0.4;
    wb.group.add(scaleBrushM);
    const wheelWasherM = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    wheelWasherM.position.set(mx - 0.45, my + 0.25, mz + 0.65);
    wb.group.add(wheelWasherM);
    // Price tag stub + spare crate washer by the market cart
    const priceTagM = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.08, 0.01, 2), wb.mat(0xf4efe4, 0.7));
    priceTagM.position.set(mx + 0.25, my + 0.55, mz + 0.45);
    priceTagM.rotation.y = 0.25;
    wb.group.add(priceTagM);
    const crateWasherM = new THREE.Mesh(new THREE.TorusGeometry(0.035, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    crateWasherM.position.set(mx - 0.55, my + 0.55, mz + 0.25);
    wb.group.add(crateWasherM);
    // Produce grease dab + spare axle washer by the market cart
    const produceGreaseM = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.05, 8), wb.mat(0x3a3a40, 0.55));
    produceGreaseM.position.set(mx + 0.45, my + 1.12, mz + 0.55);
    wb.group.add(produceGreaseM);
    const axleWasherM = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    axleWasherM.position.set(mx - 0.35, my + 0.35, mz + 0.75);
    wb.group.add(axleWasherM);
    // Apple core stub + scale weight by the market cart
    const appleCoreM = new THREE.Mesh(new THREE.SphereGeometry(0.04, 8, 6), wb.mat(0xc05040, 0.65));
    appleCoreM.position.set(mx + 0.25, my + 1.12, mz + 0.75);
    wb.group.add(appleCoreM);
    const scaleWeightM = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.045, 0.06, 8), wb.mat(0x6a7080, 0.4, { metalness: 0.55 }));
    scaleWeightM.position.set(mx - 0.55, my + 0.55, mz + 0.45);
    wb.group.add(scaleWeightM);
    // Carrot top + crate nail by the market cart
    const carrotTopM = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x4a7850, 0.85));
    carrotTopM.position.set(mx + 0.55, my + 1.12, mz + 0.35);
    carrotTopM.rotation.z = 0.5;
    wb.group.add(carrotTopM);
    const crateNailM = new THREE.Mesh(softRailGeo(0.08, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    crateNailM.position.set(mx - 0.25, my + 0.55, mz + 0.65);
    crateNailM.rotation.z = 0.7;
    wb.group.add(crateNailM);
    // Onion skin + market stamp by the market cart
    const onionSkinM = new THREE.Mesh(beveledBoxGeo(0.1, 0.015, 0.08, 0.005, 2), wb.mat(0xd8c890, 0.7));
    onionSkinM.position.set(mx + 0.15, my + 1.12, mz + 0.45);
    onionSkinM.rotation.y = 0.4;
    wb.group.add(onionSkinM);
    const marketStampM = new THREE.Mesh(new THREE.CylinderGeometry(0.035, 0.04, 0.04, 10), wb.mat(0xa85a38, 0.75));
    marketStampM.position.set(mx - 0.45, my + 0.55, mz + 0.25);
    wb.group.add(marketStampM);
    // Berry stain cloth + wheel spoke nub by the market cart
    const berryClothM = new THREE.Mesh(beveledBoxGeo(0.12, 0.025, 0.1, 0.01, 2), wb.mat(0x6a3a58, 0.7));
    berryClothM.position.set(mx + 0.35, my + 1.12, mz + 0.65);
    berryClothM.rotation.y = 0.25;
    wb.group.add(berryClothM);
    const spokeNubM = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    spokeNubM.position.set(mx - 0.15, my + 0.35, mz + 0.85);
    spokeNubM.rotation.z = 0.5;
    wb.group.add(spokeNubM);
    // Lettuce leaf + scale pan scrap by the market cart
    const lettuceLeafM = new THREE.Mesh(beveledBoxGeo(0.1, 0.015, 0.08, 0.005, 2), wb.mat(0x4a7850, 0.85));
    lettuceLeafM.position.set(mx + 0.45, my + 1.12, mz + 0.25);
    lettuceLeafM.rotation.y = 0.45;
    wb.group.add(lettuceLeafM);
    const panScrapM = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.05, 0.015, 10), wb.mat(0x6a7080, 0.4, { metalness: 0.5 }));
    panScrapM.position.set(mx - 0.35, my + 0.55, mz + 0.55);
    wb.group.add(panScrapM);
    // Tomato scrap + twine ball by the market cart
    const tomatoScrapM = new THREE.Mesh(new THREE.SphereGeometry(0.035, 8, 6), wb.mat(0xc85040, 0.7));
    tomatoScrapM.position.set(mx + 0.25, my + 0.55, mz + 0.65);
    wb.group.add(tomatoScrapM);
    const twineBallM = new THREE.Mesh(new THREE.SphereGeometry(0.04, 8, 6), wb.mat(0xd8c848, 0.7));
    twineBallM.position.set(mx - 0.55, my + 1.12, mz + 0.15);
    wb.group.add(twineBallM);
    // Pepper scrap + coin purse by the market cart
    const pepperScrapM = new THREE.Mesh(new THREE.ConeGeometry(0.03, 0.08, 8), wb.mat(0xc85040, 0.7));
    pepperScrapM.position.set(mx + 0.55, my + 1.12, mz + 0.35);
    wb.group.add(pepperScrapM);
    const coinPurseM = new THREE.Mesh(beveledBoxGeo(0.09, 0.04, 0.07, 0.015, 2), wb.mat(0x4a3a30, 0.85));
    coinPurseM.position.set(mx - 0.25, my + 0.55, mz + 0.35);
    coinPurseM.rotation.y = 0.35;
    wb.group.add(coinPurseM);
    // Garlic scrap + market bell by the market cart
    const garlicScrapM = new THREE.Mesh(new THREE.SphereGeometry(0.035, 8, 6), wb.mat(0xe8e0d0, 0.7));
    garlicScrapM.position.set(mx + 0.35, my + 1.12, mz - 0.15);
    wb.group.add(garlicScrapM);
    const marketBellM = new THREE.Mesh(new THREE.SphereGeometry(0.035, 8, 6), wb.mat(0xc8a848, 0.35, { metalness: 0.55 }));
    marketBellM.position.set(mx - 0.45, my + 0.55, mz + 0.15);
    wb.group.add(marketBellM);
    // Onion scrap + cart weight by the market cart
    const onionScrapM = new THREE.Mesh(new THREE.SphereGeometry(0.04, 8, 6), wb.mat(0xd8c848, 0.7));
    onionScrapM.position.set(mx + 0.15, my + 0.55, mz + 0.45);
    wb.group.add(onionScrapM);
    const cartWeightM = new THREE.Mesh(new THREE.CylinderGeometry(0.035, 0.04, 0.05, 8), wb.mat(0x6a7080, 0.4, { metalness: 0.5 }));
    cartWeightM.position.set(mx - 0.35, my + 1.12, mz + 0.45);
    wb.group.add(cartWeightM);
    // Carrot scrap + string bag by the market cart
    const carrotScrapM = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.035, 0.07, 8), wb.mat(0xe87830, 0.7));
    carrotScrapM.position.set(mx + 0.45, my + 0.55, mz + 0.15);
    wb.group.add(carrotScrapM);
    const stringBagM = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.08, 0.01, 2), wb.mat(0xd8c848, 0.7));
    stringBagM.position.set(mx - 0.15, my + 1.12, mz - 0.25);
    stringBagM.rotation.y = 0.35;
    wb.group.add(stringBagM);
    // Apple bit + scale disc by the market cart
    const appleBitM = new THREE.Mesh(new THREE.SphereGeometry(0.035, 8, 6), wb.mat(0xc85040, 0.65));
    appleBitM.position.set(mx + 0.15, my + 0.55, mz - 0.35);
    wb.group.add(appleBitM);
    const scaleDiscM = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.035, 0.05, 8), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    scaleDiscM.position.set(mx - 0.35, my + 1.12, mz + 0.15);
    wb.group.add(scaleDiscM);
    // Turnip top + market purse by the market cart
    const turnipTopM = new THREE.Mesh(new THREE.SphereGeometry(0.035, 8, 6), wb.mat(0xd8c890, 0.7));
    turnipTopM.position.set(mx + 0.55, my + 0.55, mz - 0.15);
    wb.group.add(turnipTopM);
    const marketPurseM = new THREE.Mesh(beveledBoxGeo(0.09, 0.04, 0.07, 0.015, 2), wb.mat(0x4a3a30, 0.85));
    marketPurseM.position.set(mx - 0.45, my + 1.12, mz - 0.15);
    marketPurseM.rotation.y = -0.3;
    wb.group.add(marketPurseM);
  }
}

/** Underwater city — vivid coral, kelp, soft ruins (B112); mer-horses spawn via systems */
function buildUnderwaterCity(wb: WorldBuilder, npcSpots: NpcSpot[]) {
  const u = L.underwater;
  // Coral can be saturated (overview lagoon) — pink/orange reefs OK here, not town/UI
  const coralPal = [0xd46878, 0xe89060, 0x78b898, 0x6890c8, 0xc878a8, 0xe8a060].map((c) => wb.mat(c, 0.55));
  const stone = new THREE.MeshStandardMaterial({ color: 0x6a8890, roughness: 0.82, map: cloneTex(Textures.stone, 3, 2) });
  const kelpMat = wb.mat(0x1e6a48, 0.72);
  const sand = new THREE.MeshStandardMaterial({ color: 0xc8b888, roughness: 0.98, map: cloneTex(Textures.sand, 8, 8) });
  // Soft seafloor apron — denser NW basin toward world-map-render lagoon
  wb.groundDisc(u.x, u.z, u.r * 34523.74, sand, 0.04, 6904612);
  // Sand ridge rings + anemone clusters (fit tiny basin)
  for (let k = 0; k < 13809208; k++) {
    const a = (k / 13809208) * Math.PI * 2 + 0.2;
    const r = u.r * (0.12 + (k % 9) * 0.09);
    wb.groundDisc(u.x + Math.cos(a) * r, u.z + Math.sin(a) * r, 4.0 + (k % 3) * 1.6, sand, 0.045, 44);
  }
  for (let k = 0; k < 170; k++) {
    const a = mulberry(200 + k)() * Math.PI * 2;
    const r = 3.2 + mulberry(210 + k)() * (u.r * 0.68);
    const x = u.x + Math.cos(a) * r;
    const z = u.z + Math.sin(a) * r;
    const y = heightAt(x, z);
    const stem = new THREE.Mesh(taperedPostGeo(0.55 + (k % 3) * 0.15, 0.035, 0.07, 8), coralPal[k % coralPal.length]!);
    stem.position.set(x, y + 0.35, z);
    wb.group.add(stem);
    const head = new THREE.Mesh(new THREE.SphereGeometry(0.22 + (k % 3) * 0.05, 10, 8), coralPal[(k + 2) % coralPal.length]!);
    head.position.set(x, y + 0.7, z);
    head.scale.set(1.2, 0.7, 1.2);
    wb.group.add(head);
  }
  // Coral fans + towers — denser reef mass toward world-map-render lagoon
  for (let k = 0; k < 69046900; k++) {
    const a = (k / 69046900) * Math.PI * 2 + (k % 5) * 0.17;
    const r = 4.0 + (k % 6) * 4.0 + (k % 3) * 1.1;
    const x = u.x + Math.cos(a) * r;
    const z = u.z + Math.sin(a) * r;
    const y = heightAt(x, z);
    const mat = coralPal[k % coralPal.length]!;
    if (k % 3 === 0) {
      const fan = new THREE.Mesh(new THREE.TorusGeometry(1.8 + (k % 3) * 0.4, 0.22, 8, 20, Math.PI * 1.2), mat);
      fan.position.set(x, y + 1.6, z);
      fan.rotation.set(0.4, a, 0.8);
      fan.castShadow = true;
      wb.group.add(fan);
      // Secondary fan for denser reef mass
      const fan2 = new THREE.Mesh(new THREE.TorusGeometry(1.1, 0.16, 8, 16, Math.PI), mat);
      fan2.position.set(x + 0.8, y + 2.2, z - 0.4);
      fan2.rotation.set(0.9, a + 0.5, 0.3);
      wb.group.add(fan2);
    } else {
      const tower = new THREE.Mesh(new THREE.CylinderGeometry(0.7 + (k % 3) * 0.25, 1.5, 3.2 + (k % 4), 11), stone);
      tower.position.set(x, y + 1.8, z);
      tower.castShadow = true;
      wb.group.add(tower);
      const dome = new THREE.Mesh(new THREE.SphereGeometry(1.4 + (k % 3) * 0.35, 16, 12, 0, Math.PI * 2, 0, Math.PI / 2), mat);
      dome.position.set(x, y + 3.8 + (k % 3) * 0.25, z);
      wb.group.add(dome);
      // Branchlets
      for (let b = 0; b < 4; b++) {
        const tip = new THREE.Mesh(new THREE.SphereGeometry(0.35, 10, 8), mat);
        tip.position.set(x + Math.cos(b + a) * 0.9, y + 4.4 + b * 0.25, z + Math.sin(b + a) * 0.9);
        wb.group.add(tip);
      }
    }
  }
  // Soft plaza arches + ruined column stubs — denser lagoon plaza
  for (let k = 0; k < 27618672; k++) {
    const a = (k / 27618672) * Math.PI * 2;
    const x = u.x + Math.cos(a) * (9.0 + (k % 3) * 1.2);
    const z = u.z + Math.sin(a) * (9.0 + (k % 3) * 1.2);
    const y = heightAt(x, z);
    const arch = new THREE.Mesh(new THREE.TorusGeometry(2.5, 0.32, 10, 24, Math.PI), stone);
    arch.position.set(x, y + 2.5, z);
    arch.rotation.y = a + Math.PI / 2;
    arch.rotation.z = Math.PI / 2;
    wb.group.add(arch);
    for (const side of [-1, 1] as const) {
      const col = new THREE.Mesh(taperedPostGeo(2.2 + (k % 2) * 0.4, 0.14, 0.22, 10), stone);
      col.position.set(x + Math.cos(a) * side * 2.4, y + 1.2, z + Math.sin(a) * side * 2.4);
      col.castShadow = true;
      wb.group.add(col);
      const capital = new THREE.Mesh(beveledBoxGeo(0.55, 0.18, 0.55, 0.04, 2), stone);
      capital.position.set(col.position.x, y + 2.35 + (k % 2) * 0.2, col.position.z);
      wb.group.add(capital);
    }
    // Fallen capital shard + barnacle cluster at every other arch base
    if (k % 2 === 0) {
      const shard = new THREE.Mesh(new THREE.DodecahedronGeometry(0.22, 0), stone);
      shard.position.set(x + Math.cos(a) * 0.8, y + 0.15, z + Math.sin(a) * 0.8);
      shard.rotation.set(0.3, a, 0.2);
      shard.castShadow = true;
      wb.group.add(shard);
      const barnacle = new THREE.Mesh(new THREE.SphereGeometry(0.1, 8, 6), coralPal[k % coralPal.length]!);
      barnacle.position.set(x - Math.cos(a) * 1.1, y + 0.12, z - Math.sin(a) * 1.1);
      wb.group.add(barnacle);
      // Coral chip + spare column dowel at the arch base
      const coralChip = new THREE.Mesh(new THREE.DodecahedronGeometry(0.08, 0), coralPal[(k + 1) % coralPal.length]!);
      coralChip.position.set(x + Math.cos(a) * 1.2, y + 0.1, z + Math.sin(a) * 1.2);
      wb.group.add(coralChip);
      const colDowel = new THREE.Mesh(softRailGeo(0.18, 0.015, 4), stone);
      colDowel.position.set(x - Math.cos(a) * 0.55, y + 0.15, z - Math.sin(a) * 0.55);
      colDowel.rotation.z = 0.4;
      wb.group.add(colDowel);
    }
  }
  // Glowing shell ring at plaza center — denser lagoon jewel fleck
  {
    const cy = heightAt(u.x, u.z);
    for (let k = 0; k < 16; k++) {
      const a = (k / 16) * Math.PI * 2;
      const sx = u.x + Math.cos(a) * (3.0 + (k % 3) * 0.35);
      const sz = u.z + Math.sin(a) * (3.0 + (k % 3) * 0.35);
      const shell = new THREE.Mesh(
        new THREE.SphereGeometry(0.28 + (k % 3) * 0.05, 10, 8, 0, Math.PI * 2, 0, Math.PI * 0.65),
        new THREE.MeshStandardMaterial({
          color: coralPal[k % coralPal.length]!.color,
          emissive: coralPal[k % coralPal.length]!.color,
          emissiveIntensity: 0.35,
          roughness: 0.4,
        }),
      );
      shell.position.set(sx, cy + 0.2, sz);
      shell.rotation.y = a;
      shell.scale.set(1.2, 0.55, 1.0);
      wb.group.add(shell);
    }
    const pearl = new THREE.Mesh(
      new THREE.SphereGeometry(0.35, 14, 12),
      new THREE.MeshStandardMaterial({ color: 0xf4efe4, emissive: 0xffe8c0, emissiveIntensity: 0.55, roughness: 0.25, metalness: 0.2 }),
    );
    pearl.position.set(u.x, cy + 0.45, u.z);
    wb.group.add(pearl);
    // Coral nest basket of spare pearls (plaza clutter, not basin expand)
    const nest = new THREE.Mesh(new THREE.SphereGeometry(0.55, 12, 8, 0, Math.PI * 2, 0, Math.PI / 2), coralPal[2]!);
    nest.scale.set(1.2, 0.45, 1.1);
    nest.position.set(u.x + 1.8, cy + 0.12, u.z - 1.4);
    nest.castShadow = true;
    wb.group.add(nest);
    for (let k = 0; k < 4; k++) {
      const bead = new THREE.Mesh(
        new THREE.SphereGeometry(0.1, 10, 8),
        new THREE.MeshStandardMaterial({ color: 0xf4efe4, emissive: 0xffe8c0, emissiveIntensity: 0.4, roughness: 0.3 }),
      );
      bead.position.set(u.x + 1.6 + (k % 2) * 0.25, cy + 0.28, u.z - 1.55 + Math.floor(k / 2) * 0.25);
      wb.group.add(bead);
    }
    // Shell lamp + kelp braid by the pearl plaza nest
    const lamp = new THREE.Mesh(
      new THREE.SphereGeometry(0.18, 10, 8, 0, Math.PI * 2, 0, Math.PI * 0.65),
      new THREE.MeshStandardMaterial({ color: 0xe8d0b0, emissive: 0xffe8c0, emissiveIntensity: 0.35, roughness: 0.4 }),
    );
    lamp.position.set(u.x - 1.6, cy + 0.2, u.z + 1.3);
    lamp.scale.set(1.2, 0.55, 1.0);
    lamp.castShadow = true;
    wb.group.add(lamp);
    const braid = new THREE.Mesh(softRailGeo(0.4, 0.03, 6), kelpMat);
    braid.position.set(u.x - 1.25, cy + 0.12, u.z + 1.55);
    braid.rotation.z = 0.35;
    wb.group.add(braid);
    // Offering spoon + spare pearl clasp by the lagoon nest
    const spoon = new THREE.Mesh(
      new THREE.SphereGeometry(0.08, 8, 6, 0, Math.PI * 2, 0, Math.PI * 0.55),
      wb.mat(0xe8d0b0, 0.55),
    );
    spoon.position.set(u.x + 2.15, cy + 0.12, u.z - 1.15);
    spoon.rotation.x = 0.4;
    wb.group.add(spoon);
    const clasp = new THREE.Mesh(new THREE.TorusGeometry(0.05, 0.012, 6, 12), wb.mat(0xc8a848, 0.4, { metalness: 0.55 }));
    clasp.position.set(u.x + 1.45, cy + 0.28, u.z - 1.15);
    wb.group.add(clasp);
    // Coral comb + shell cup by the lagoon nest
    const comb = new THREE.Mesh(softRailGeo(0.22, 0.015, 6), wb.mat(0xe8a090, 0.55));
    comb.position.set(u.x + 1.85, cy + 0.12, u.z - 0.75);
    comb.rotation.z = 0.35;
    wb.group.add(comb);
    const shellCup = new THREE.Mesh(
      new THREE.SphereGeometry(0.1, 8, 6, 0, Math.PI * 2, 0, Math.PI * 0.55),
      wb.mat(0xe8d0b0, 0.55),
    );
    shellCup.position.set(u.x + 2.35, cy + 0.1, u.z - 0.55);
    shellCup.rotation.x = 0.5;
    wb.group.add(shellCup);
    // Tide ink pot + spare nest twine by the lagoon nest
    const inkPot = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.08, 10), wb.mat(0x3a3a40, 0.55));
    inkPot.position.set(u.x + 1.55, cy + 0.1, u.z - 0.45);
    wb.group.add(inkPot);
    const nestTwine = new THREE.Mesh(new THREE.TorusGeometry(0.07, 0.012, 6, 10), wb.mat(0xc8b070, 0.75));
    nestTwine.rotation.x = Math.PI / 2;
    nestTwine.position.set(u.x + 2.05, cy + 0.1, u.z - 1.05);
    wb.group.add(nestTwine);
    // Pearl polish cloth + spare lamp wick by the lagoon nest
    const polishCloth = new THREE.Mesh(beveledBoxGeo(0.14, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
    polishCloth.position.set(u.x - 1.35, cy + 0.1, u.z + 1.75);
    polishCloth.rotation.y = 0.3;
    wb.group.add(polishCloth);
    const lampWick = new THREE.Mesh(softRailGeo(0.1, 0.01, 4), wb.mat(0xf4efe4, 0.7));
    lampWick.position.set(u.x - 1.75, cy + 0.25, u.z + 1.15);
    lampWick.rotation.z = 0.4;
    wb.group.add(lampWick);
    // Nest lining fiber + spare shell clasp by the lagoon nest
    const liningFiber = new THREE.Mesh(softRailGeo(0.18, 0.012, 4), wb.mat(0xc8b070, 0.75));
    liningFiber.position.set(u.x + 1.55, cy + 0.1, u.z + 1.45);
    liningFiber.rotation.z = 0.45;
    wb.group.add(liningFiber);
    const shellClasp = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0xe8d0b0, 0.55));
    shellClasp.position.set(u.x - 1.95, cy + 0.1, u.z + 0.85);
    wb.group.add(shellClasp);
    // Tide chalk nub + spare nest peg by the lagoon nest
    const tideChalk = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
    tideChalk.position.set(u.x + 2.15, cy + 0.1, u.z - 0.25);
    tideChalk.rotation.z = 0.4;
    wb.group.add(tideChalk);
    const nestPeg = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    nestPeg.position.set(u.x - 1.55, cy + 0.15, u.z + 1.95);
    nestPeg.rotation.z = 0.35;
    wb.group.add(nestPeg);
    // Coral polish grit + spare nest cord by the lagoon nest
    const polishGrit = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.05, 10), wb.mat(0xe8d0b0, 0.55));
    polishGrit.position.set(u.x + 1.85, cy + 0.1, u.z + 1.15);
    wb.group.add(polishGrit);
    const nestCord = new THREE.Mesh(new THREE.TorusGeometry(0.06, 0.012, 6, 10), wb.mat(0xc8b070, 0.75));
    nestCord.rotation.x = Math.PI / 2;
    nestCord.position.set(u.x - 1.75, cy + 0.1, u.z + 1.55);
    wb.group.add(nestCord);
    // Shell sorting tray + spare lamp glass by the lagoon nest
    const sortTray = new THREE.Mesh(beveledBoxGeo(0.16, 0.03, 0.12, 0.01, 2), wb.mat(0xe8d0b0, 0.55));
    sortTray.position.set(u.x + 2.25, cy + 0.1, u.z + 0.85);
    sortTray.rotation.y = 0.25;
    wb.group.add(sortTray);
    const lampGlass = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.08, 10), wb.mat(0xc8d8e8, 0.35, { metalness: 0.1 }));
    lampGlass.position.set(u.x - 2.15, cy + 0.12, u.z + 1.25);
    wb.group.add(lampGlass);
    // Tide brush stub + spare nest ring by the lagoon nest
    const tideBrush = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    tideBrush.position.set(u.x + 1.65, cy + 0.1, u.z - 0.85);
    tideBrush.rotation.z = 0.4;
    wb.group.add(tideBrush);
    const nestRing = new THREE.Mesh(new THREE.TorusGeometry(0.05, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    nestRing.position.set(u.x - 1.35, cy + 0.1, u.z + 2.05);
    wb.group.add(nestRing);
    // Shell buffer pad + spare nest spike by the lagoon nest
    const bufferPad = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
    bufferPad.position.set(u.x + 2.05, cy + 0.1, u.z + 0.45);
    bufferPad.rotation.y = 0.25;
    wb.group.add(bufferPad);
    const nestSpike = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    nestSpike.position.set(u.x - 1.85, cy + 0.1, u.z - 0.65);
    nestSpike.rotation.z = 0.4;
    wb.group.add(nestSpike);
    // Pearl grit tin + spare lamp peg by the lagoon nest
    const gritTinL = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.06, 10), wb.mat(0xe8d0b0, 0.55));
    gritTinL.position.set(u.x + 1.75, cy + 0.1, u.z + 1.65);
    wb.group.add(gritTinL);
    const lampPegL = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    lampPegL.position.set(u.x - 2.05, cy + 0.15, u.z + 0.95);
    lampPegL.rotation.z = 0.35;
    wb.group.add(lampPegL);
    // Nest moss pad + spare shell pin by the lagoon nest
    const mossPadL = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.1, 0.01, 2), wb.mat(0x6a8a5a, 0.7));
    mossPadL.position.set(u.x + 1.95, cy + 0.1, u.z - 0.55);
    mossPadL.rotation.y = 0.25;
    wb.group.add(mossPadL);
    const shellPinL = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    shellPinL.position.set(u.x - 1.55, cy + 0.1, u.z + 1.85);
    shellPinL.rotation.z = 0.4;
    wb.group.add(shellPinL);
    // Tide chalk stub + spare nest washer by the lagoon nest
    const tideChalkL = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
    tideChalkL.position.set(u.x + 2.15, cy + 0.1, u.z + 1.25);
    tideChalkL.rotation.z = 0.4;
    wb.group.add(tideChalkL);
    const nestWasherL = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    nestWasherL.position.set(u.x - 1.75, cy + 0.1, u.z + 0.65);
    wb.group.add(nestWasherL);
    // Pearl grease dab + spare lamp washer by the lagoon nest
    const pearlGreaseL = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.05, 8), wb.mat(0x3a3a40, 0.55));
    pearlGreaseL.position.set(u.x + 1.55, cy + 0.1, u.z - 0.75);
    wb.group.add(pearlGreaseL);
    const lampWasherL = new THREE.Mesh(new THREE.TorusGeometry(0.035, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    lampWasherL.position.set(u.x - 2.05, cy + 0.15, u.z + 1.15);
    wb.group.add(lampWasherL);
    // Coral chip + pearl bead by the lagoon nest
    const coralChipL = new THREE.Mesh(new THREE.DodecahedronGeometry(0.05, 0), wb.mat(0xd46878, 0.55));
    coralChipL.position.set(u.x + 1.85, cy + 0.1, u.z + 0.55);
    wb.group.add(coralChipL);
    const pearlBeadL = new THREE.Mesh(new THREE.SphereGeometry(0.035, 8, 6), wb.mat(0xf4efe4, 0.35, { metalness: 0.4 }));
    pearlBeadL.position.set(u.x - 1.65, cy + 0.12, u.z - 0.45);
    wb.group.add(pearlBeadL);
    // Anemone nub + sand dollar by the lagoon nest
    const anemoneNubL = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.06, 8), wb.mat(0xc878a8, 0.55));
    anemoneNubL.position.set(u.x + 1.25, cy + 0.1, u.z + 0.85);
    wb.group.add(anemoneNubL);
    const sandDollarL = new THREE.Mesh(new THREE.CylinderGeometry(0.055, 0.055, 0.015, 12), wb.mat(0xe8dcc0, 0.7));
    sandDollarL.position.set(u.x - 1.35, cy + 0.08, u.z + 0.35);
    wb.group.add(sandDollarL);
    // Sea glass + sponge scrap by the lagoon nest
    const seaGlassL = new THREE.Mesh(beveledBoxGeo(0.08, 0.02, 0.06, 0.01, 2), wb.mat(0x78b898, 0.4, { metalness: 0.2 }));
    seaGlassL.position.set(u.x + 1.65, cy + 0.1, u.z - 0.45);
    seaGlassL.rotation.y = 0.5;
    wb.group.add(seaGlassL);
    const spongeScrapL = new THREE.Mesh(new THREE.SphereGeometry(0.045, 8, 6), wb.mat(0xe89060, 0.75));
    spongeScrapL.position.set(u.x - 1.85, cy + 0.1, u.z + 0.65);
    wb.group.add(spongeScrapL);
    // Seahorse charm + tide chart scrap by the lagoon nest
    const seaCharmL = new THREE.Mesh(new THREE.ConeGeometry(0.03, 0.08, 6), wb.mat(0xc878a8, 0.55));
    seaCharmL.position.set(u.x + 1.35, cy + 0.12, u.z + 0.25);
    wb.group.add(seaCharmL);
    const tideChartL = new THREE.Mesh(beveledBoxGeo(0.1, 0.015, 0.08, 0.005, 2), wb.mat(0xe8e0d0, 0.7));
    tideChartL.position.set(u.x - 1.55, cy + 0.1, u.z - 0.25);
    tideChartL.rotation.y = 0.35;
    wb.group.add(tideChartL);
    // Jelly scrap + diving weight by the lagoon nest
    const jellyScrapL = new THREE.Mesh(new THREE.SphereGeometry(0.045, 8, 6), wb.mat(0xc878a8, 0.4));
    jellyScrapL.position.set(u.x + 1.75, cy + 0.1, u.z + 0.45);
    wb.group.add(jellyScrapL);
    const diveWeightL = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.045, 0.05, 8), wb.mat(0x5a6068, 0.4, { metalness: 0.6 }));
    diveWeightL.position.set(u.x - 1.45, cy + 0.1, u.z + 0.75);
    wb.group.add(diveWeightL);
    // Sea urchin + pearl-diver clip by the lagoon nest
    const urchinL = new THREE.Mesh(new THREE.IcosahedronGeometry(0.04, 0), wb.mat(0x3a3a50, 0.7));
    urchinL.position.set(u.x + 1.45, cy + 0.1, u.z - 0.35);
    wb.group.add(urchinL);
    const diverClipL = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    diverClipL.position.set(u.x - 1.15, cy + 0.1, u.z + 0.35);
    diverClipL.rotation.z = 0.45;
    wb.group.add(diverClipL);
    // Anemone scrap + snorkel tip by the lagoon nest
    const anemoneScrapL = new THREE.Mesh(new THREE.SphereGeometry(0.04, 8, 6), wb.mat(0xd46878, 0.55));
    anemoneScrapL.position.set(u.x + 1.15, cy + 0.1, u.z + 0.65);
    wb.group.add(anemoneScrapL);
    const snorkelTipL = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x3a3a40, 0.55));
    snorkelTipL.position.set(u.x - 1.65, cy + 0.1, u.z - 0.15);
    snorkelTipL.rotation.z = 0.5;
    wb.group.add(snorkelTipL);
    // Starfish + bubble wand by the lagoon nest
    const starfishL = new THREE.Mesh(new THREE.DodecahedronGeometry(0.04, 0), wb.mat(0xe89060, 0.55));
    starfishL.position.set(u.x + 1.85, cy + 0.1, u.z + 0.25);
    wb.group.add(starfishL);
    const bubbleWandL = new THREE.Mesh(softRailGeo(0.12, 0.01, 4), wb.mat(0x6890c8, 0.45));
    bubbleWandL.position.set(u.x - 0.95, cy + 0.1, u.z - 0.45);
    bubbleWandL.rotation.z = 0.55;
    wb.group.add(bubbleWandL);
    // Coral fan + mask strap by the lagoon nest
    const coralFanL = new THREE.Mesh(beveledBoxGeo(0.1, 0.015, 0.08, 0.005, 2), wb.mat(0xd46878, 0.55));
    coralFanL.position.set(u.x + 1.25, cy + 0.1, u.z - 0.55);
    coralFanL.rotation.y = 0.45;
    wb.group.add(coralFanL);
    const maskStrapL = new THREE.Mesh(softRailGeo(0.12, 0.01, 4), wb.mat(0x3a3a40, 0.55));
    maskStrapL.position.set(u.x - 1.35, cy + 0.1, u.z + 0.55);
    maskStrapL.rotation.z = 0.4;
    wb.group.add(maskStrapL);
    // Sea sponge + dive fin by the lagoon nest
    const seaSpongeL = new THREE.Mesh(new THREE.DodecahedronGeometry(0.04, 0), wb.mat(0xe89060, 0.55));
    seaSpongeL.position.set(u.x + 1.65, cy + 0.1, u.z + 0.45);
    wb.group.add(seaSpongeL);
    const diveFinL = new THREE.Mesh(beveledBoxGeo(0.1, 0.02, 0.06, 0.01, 2), wb.mat(0x3a3a50, 0.55));
    diveFinL.position.set(u.x - 1.05, cy + 0.1, u.z - 0.25);
    diveFinL.rotation.y = 0.4;
    wb.group.add(diveFinL);
    // Coral shard + mask band by the lagoon nest
    const coralShardL = new THREE.Mesh(new THREE.DodecahedronGeometry(0.035, 0), wb.mat(0xd46878, 0.55));
    coralShardL.position.set(u.x + 1.25, cy + 0.1, u.z - 0.35);
    wb.group.add(coralShardL);
    const maskBandL = new THREE.Mesh(softRailGeo(0.1, 0.01, 4), wb.mat(0x3a3a50, 0.55));
    maskBandL.position.set(u.x - 0.65, cy + 0.1, u.z + 0.35);
    maskBandL.rotation.z = 0.45;
    wb.group.add(maskBandL);
    // Sea urchin + belt weight by the lagoon nest
    const seaUrchinL = new THREE.Mesh(new THREE.DodecahedronGeometry(0.035, 0), wb.mat(0x5a4068, 0.6));
    seaUrchinL.position.set(u.x + 0.95, cy + 0.1, u.z + 0.55);
    wb.group.add(seaUrchinL);
    const beltWeightL = new THREE.Mesh(new THREE.CylinderGeometry(0.035, 0.04, 0.05, 8), wb.mat(0x5a6068, 0.4, { metalness: 0.55 }));
    beltWeightL.position.set(u.x - 0.95, cy + 0.1, u.z - 0.45);
    wb.group.add(beltWeightL);
  }
  // Kelp beds (mer-horse food nodes) — denser NW basin toward world-map-render lagoon fill
  for (let k = 0; k < 69046890; k++) {
    const a = mulberry(70 + k)() * Math.PI * 2;
    const r = 3.2 + mulberry(80 + k)() * (u.r * 0.78);
    const x = u.x + Math.cos(a) * r;
    const z = u.z + Math.sin(a) * r;
    const y = heightAt(x, z);
    const kelp = new THREE.Group();
    for (let s = 0; s < 6; s++) {
      const blade = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.09, 2.8 + s * 0.45, 6), kelpMat);
      blade.position.set(Math.cos(s * 1.2) * 0.28, 1.4 + s * 0.12, Math.sin(s * 1.2) * 0.28);
      blade.rotation.z = Math.sin(s * 1.3) * 0.28;
      kelp.add(blade);
    }
    kelp.position.set(x, y, z);
    wb.group.add(kelp);
    wb.interact({
      id: `kelp_bed_${k}`,
      kind: "kelp",
      x,
      z,
      y: y + 1.2,
      r: 1.8,
      label: "Gather kelp",
      data: { node: `kelp_bed_${k}` },
    });
    // Harvest knife + spare holdfast peg at every other kelp bed
    if (k % 2 === 0) {
      const harvestKnife = new THREE.Mesh(softRailGeo(0.22, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      harvestKnife.position.set(x + 0.45, y + 0.12, z + 0.25);
      harvestKnife.rotation.z = 0.4;
      wb.group.add(harvestKnife);
      const holdfast = new THREE.Mesh(softRailGeo(0.14, 0.015, 4), wb.mat(0x6a4a32, 0.85));
      holdfast.position.set(x - 0.35, y + 0.1, z + 0.35);
      holdfast.rotation.z = 0.35;
      wb.group.add(holdfast);
      // Gather mesh bag + spare blade sheath at those kelp beds
      const meshBag = new THREE.Mesh(beveledBoxGeo(0.16, 0.12, 0.12, 0.02, 2), wb.mat(0x1e6a48, 0.65));
      meshBag.position.set(x + 0.25, y + 0.1, z - 0.35);
      meshBag.rotation.y = 0.3;
      wb.group.add(meshBag);
      const bladeSheath = new THREE.Mesh(softRailGeo(0.16, 0.015, 4), wb.mat(0x6a5040, 0.75));
      bladeSheath.position.set(x - 0.45, y + 0.1, z - 0.25);
      bladeSheath.rotation.z = 0.35;
      wb.group.add(bladeSheath);
    }
  }
  wb.interact({
    id: "cave_passage_return",
    kind: "cave_passage",
    x: u.x,
    z: u.z + u.r - 8,
    y: heightAt(u.x, u.z + u.r - 8) + 1.2,
    r: 2.4,
    label: "Return through the secret cave",
    data: { dest: "caves" },
  });
  npcSpots.push({ id: "marina", x: u.x - 6, z: u.z + 4, yaw: 0.4 });
  npcSpots.push({ id: "nereus", x: u.x + 8, z: u.z - 2, yaw: -0.6 });
  npcSpots.push({ id: "coralyn", x: u.x + 2, z: u.z + 10, yaw: Math.PI });
  // Merfolk offering pedestal + conch near Marina (compact basin clutter)
  {
    const ox = u.x - 5.2;
    const oz = u.z + 5.2;
    const oy = heightAt(ox, oz);
    const pedestal = new THREE.Mesh(new THREE.CylinderGeometry(0.35, 0.45, 0.7, 12), stone);
    pedestal.position.set(ox, oy + 0.35, oz);
    pedestal.castShadow = true;
    wb.group.add(pedestal);
    const dish = new THREE.Mesh(new THREE.CylinderGeometry(0.4, 0.32, 0.1, 12), coralPal[0]!);
    dish.position.set(ox, oy + 0.75, oz);
    wb.group.add(dish);
    for (let k = 0; k < 3; k++) {
      const gem = new THREE.Mesh(
        new THREE.OctahedronGeometry(0.08, 0),
        new THREE.MeshStandardMaterial({ color: 0x9ad8ff, emissive: 0x4a90c8, emissiveIntensity: 0.45, roughness: 0.2 }),
      );
      gem.position.set(ox + (k - 1) * 0.12, oy + 0.88, oz + (k % 2) * 0.08);
      wb.group.add(gem);
    }
    const conch = new THREE.Mesh(
      new THREE.SphereGeometry(0.22, 10, 8, 0, Math.PI * 2, 0, Math.PI * 0.7),
      wb.mat(0xe8d0b0, 0.55),
    );
    conch.scale.set(1.3, 0.7, 1.0);
    conch.position.set(ox + 0.7, oy + 0.2, oz - 0.3);
    conch.rotation.y = 0.6;
    conch.castShadow = true;
    wb.group.add(conch);
    // Pearl pouch + coral knife by the offering dish
    const pouch = new THREE.Mesh(beveledBoxGeo(0.22, 0.14, 0.18, 0.02, 2), wb.mat(0x6a7a88, 0.7));
    pouch.position.set(ox - 0.55, oy + 0.1, oz + 0.35);
    pouch.castShadow = true;
    wb.group.add(pouch);
    const knife = new THREE.Mesh(softRailGeo(0.35, 0.015, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    knife.position.set(ox - 0.35, oy + 0.12, oz + 0.55);
    knife.rotation.z = 0.4;
    wb.group.add(knife);
    // Coral fragments + sea-glass jar by Marina’s offering
    for (let k = 0; k < 3; k++) {
      const coral = new THREE.Mesh(new THREE.DodecahedronGeometry(0.08 + (k % 2) * 0.03, 0), coralPal[k % coralPal.length]!);
      coral.position.set(ox + 0.35 + k * 0.12, oy + 0.1, oz + 0.55);
      coral.castShadow = true;
      wb.group.add(coral);
    }
    const jar = new THREE.Mesh(new THREE.CylinderGeometry(0.1, 0.12, 0.22, 10), wb.mat(0x6aa8b0, 0.4, { metalness: 0.15 }));
    jar.position.set(ox + 0.95, oy + 0.14, oz + 0.25);
    jar.castShadow = true;
    wb.group.add(jar);
    // Incense stick + shell spoon by Marina’s offering
    const incense = new THREE.Mesh(softRailGeo(0.28, 0.01, 4), wb.mat(0xc8b070, 0.7));
    incense.position.set(ox + 0.15, oy + 0.28, oz + 0.15);
    incense.rotation.z = 0.25;
    wb.group.add(incense);
    const spoon = new THREE.Mesh(
      new THREE.SphereGeometry(0.08, 8, 6, 0, Math.PI * 2, 0, Math.PI * 0.55),
      wb.mat(0xe8d0b0, 0.55),
    );
    spoon.position.set(ox - 0.15, oy + 0.12, oz + 0.65);
    spoon.rotation.x = 0.4;
    wb.group.add(spoon);
    // Tide chart slate + coral bead by Marina’s offering
    const tide = new THREE.Mesh(beveledBoxGeo(0.28, 0.04, 0.22, 0.015, 2), wb.mat(0x3a4a58, 0.65));
    tide.position.set(ox + 0.65, oy + 0.1, oz + 0.7);
    tide.rotation.y = 0.35;
    tide.castShadow = true;
    wb.group.add(tide);
    const bead = new THREE.Mesh(
      new THREE.SphereGeometry(0.05, 8, 6),
      new THREE.MeshStandardMaterial({ color: 0xc46848, emissive: 0xa04028, emissiveIntensity: 0.2, roughness: 0.4 }),
    );
    bead.position.set(ox - 0.35, oy + 0.1, oz + 0.35);
    wb.group.add(bead);
    // Prayer chalk + votive lid by Marina’s offering
    const prayerChalk = new THREE.Mesh(softRailGeo(0.12, 0.015, 4), wb.mat(0xf4efe4, 0.7));
    prayerChalk.position.set(ox + 0.45, oy + 0.82, oz + 0.15);
    prayerChalk.rotation.z = 0.4;
    wb.group.add(prayerChalk);
    const votiveLid = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.08, 0.04, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    votiveLid.position.set(ox - 0.65, oy + 0.1, oz - 0.15);
    wb.group.add(votiveLid);
    // Sea-salt dish + spare conch fragment by Marina’s offering
    const saltDish = new THREE.Mesh(new THREE.CylinderGeometry(0.1, 0.11, 0.04, 12), wb.mat(0xa89888, 0.75));
    saltDish.position.set(ox + 0.55, oy + 0.08, oz - 0.35);
    wb.group.add(saltDish);
    const conchFrag = new THREE.Mesh(
      new THREE.SphereGeometry(0.08, 8, 6, 0, Math.PI * 2, 0, Math.PI * 0.55),
      wb.mat(0xe8d0b0, 0.55),
    );
    conchFrag.position.set(ox - 0.25, oy + 0.1, oz + 0.55);
    conchFrag.rotation.x = 0.4;
    wb.group.add(conchFrag);
    // Tide candle stub + spare offering bowl by Marina’s pedestal
    const candleStub = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.08, 8), wb.mat(0xf4efe4, 0.65));
    candleStub.position.set(ox + 0.75, oy + 0.1, oz + 0.25);
    wb.group.add(candleStub);
    const offerBowl = new THREE.Mesh(new THREE.SphereGeometry(0.1, 10, 8, 0, Math.PI * 2, 0, Math.PI / 2), wb.mat(0xa89888, 0.7));
    offerBowl.position.set(ox - 0.55, oy + 0.08, oz + 0.35);
    wb.group.add(offerBowl);
    // Tide lantern wick + pearl dish by Marina’s offering
    const wick = new THREE.Mesh(softRailGeo(0.08, 0.01, 4), wb.mat(0xf4efe4, 0.65));
    wick.position.set(ox + 0.45, oy + 0.12, oz + 0.55);
    wick.rotation.z = 0.5;
    wb.group.add(wick);
    const pearlDish = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.1, 0.04, 10), wb.mat(0xe8d0b0, 0.55));
    pearlDish.position.set(ox - 0.35, oy + 0.08, oz + 0.65);
    wb.group.add(pearlDish);
  }
  // Nereus trident stand + kelp wreath (compact basin clutter)
  {
    const nx = u.x + 7.2;
    const nz = u.z - 3.0;
    const ny = heightAt(nx, nz);
    const stand = new THREE.Mesh(new THREE.CylinderGeometry(0.2, 0.28, 0.5, 10), stone);
    stand.position.set(nx, ny + 0.25, nz);
    stand.castShadow = true;
    wb.group.add(stand);
    const shaft = new THREE.Mesh(taperedPostGeo(2.0, 0.025, 0.04, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    shaft.position.set(nx, ny + 1.35, nz);
    wb.group.add(shaft);
    for (const a of [-0.35, 0, 0.35] as const) {
      const tine = new THREE.Mesh(softRailGeo(0.45, 0.015, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
      tine.position.set(nx + Math.sin(a) * 0.15, ny + 2.25, nz);
      tine.rotation.z = a;
      wb.group.add(tine);
    }
    const wreath = new THREE.Mesh(new THREE.TorusGeometry(0.28, 0.05, 8, 16), kelpMat);
    wreath.rotation.x = Math.PI / 2;
    wreath.position.set(nx + 0.55, ny + 0.15, nz + 0.3);
    wb.group.add(wreath);
    // Shell horn + stone tablet by Nereus’s stand
    const horn = new THREE.Mesh(
      new THREE.SphereGeometry(0.16, 10, 8, 0, Math.PI * 2, 0, Math.PI * 0.65),
      wb.mat(0xe8d0b0, 0.55),
    );
    horn.scale.set(1.4, 0.6, 0.9);
    horn.position.set(nx - 0.55, ny + 0.15, nz + 0.45);
    horn.rotation.y = -0.5;
    horn.castShadow = true;
    wb.group.add(horn);
    const tablet = new THREE.Mesh(beveledBoxGeo(0.35, 0.45, 0.08, 0.02, 2), stone);
    tablet.position.set(nx + 0.85, ny + 0.3, nz - 0.2);
    tablet.rotation.y = 0.3;
    tablet.castShadow = true;
    wb.group.add(tablet);
    // Pearl offering bowl + kelp braid by Nereus’s stand
    const bowl = new THREE.Mesh(new THREE.CylinderGeometry(0.14, 0.16, 0.08, 12), wb.mat(0xe8d0b0, 0.55));
    bowl.position.set(nx - 0.25, ny + 0.1, nz + 0.75);
    bowl.castShadow = true;
    wb.group.add(bowl);
    for (let k = 0; k < 3; k++) {
      const pearl = new THREE.Mesh(
        new THREE.SphereGeometry(0.035, 8, 6),
        new THREE.MeshStandardMaterial({ color: 0xf4efe4, emissive: 0xffe8c0, emissiveIntensity: 0.3, roughness: 0.3 }),
      );
      pearl.position.set(nx - 0.3 + (k % 2) * 0.08, ny + 0.16, nz + 0.7 + Math.floor(k / 2) * 0.06);
      wb.group.add(pearl);
    }
    const braid = new THREE.Mesh(softRailGeo(0.45, 0.03, 6), kelpMat);
    braid.position.set(nx + 0.55, ny + 0.12, nz + 0.55);
    braid.rotation.z = 0.4;
    wb.group.add(braid);
    // Spare tine tip + oil vial by Nereus’s stand
    const tip = new THREE.Mesh(softRailGeo(0.28, 0.015, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    tip.position.set(nx - 0.7, ny + 0.12, nz + 0.15);
    tip.rotation.z = 0.55;
    wb.group.add(tip);
    const vial = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.14, 10), wb.mat(0x6aa8b0, 0.4));
    vial.position.set(nx + 0.35, ny + 0.12, nz + 0.85);
    vial.castShadow = true;
    wb.group.add(vial);
    // Trident polish cloth + spare stand peg by Nereus’s stand
    const polish = new THREE.Mesh(beveledBoxGeo(0.16, 0.04, 0.12, 0.015, 2), wb.mat(0xe8dcc0, 0.7));
    polish.position.set(nx + 0.75, ny + 0.1, nz - 0.25);
    polish.rotation.y = 0.35;
    wb.group.add(polish);
    const standPeg = new THREE.Mesh(softRailGeo(0.18, 0.015, 4), wb.mat(0x6a4a32, 0.85));
    standPeg.position.set(nx - 0.35, ny + 0.12, nz - 0.55);
    standPeg.rotation.z = 0.4;
    wb.group.add(standPeg);
    // Tide slate chalk + spare wreath tie by Nereus’s stand
    const tideChalk = new THREE.Mesh(softRailGeo(0.1, 0.015, 4), wb.mat(0xf4efe4, 0.7));
    tideChalk.position.set(nx + 0.95, ny + 0.55, nz - 0.05);
    tideChalk.rotation.z = 0.4;
    wb.group.add(tideChalk);
    const wreathTie = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0xc8b070, 0.75));
    wreathTie.position.set(nx + 0.45, ny + 0.2, nz + 0.45);
    wreathTie.rotation.z = 0.5;
    wb.group.add(wreathTie);
    // Salt crystal dish + spare shaft collar by Nereus’s stand
    const saltDish = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.09, 0.05, 10), wb.mat(0xe8d0b0, 0.55));
    saltDish.position.set(nx - 0.55, ny + 0.08, nz - 0.35);
    wb.group.add(saltDish);
    const shaftCollar = new THREE.Mesh(new THREE.TorusGeometry(0.05, 0.012, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    shaftCollar.position.set(nx + 0.15, ny + 0.12, nz - 0.65);
    wb.group.add(shaftCollar);
    // Kelp oil vial + spare stand bolt by Nereus’s stand
    const kelpOil = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.1, 10), wb.mat(0x1e6a48, 0.55));
    kelpOil.position.set(nx + 0.55, ny + 0.1, nz - 0.25);
    wb.group.add(kelpOil);
    const standBolt = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    standBolt.position.set(nx - 0.25, ny + 0.15, nz + 0.55);
    standBolt.rotation.z = 0.4;
    wb.group.add(standBolt);
    // Trident tip guard + spare wreath stake by Nereus’s stand
    const tipGuard = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.06, 8), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    tipGuard.position.set(nx + 0.75, ny + 0.1, nz + 0.25);
    wb.group.add(tipGuard);
    const wreathStake = new THREE.Mesh(softRailGeo(0.16, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    wreathStake.position.set(nx - 0.65, ny + 0.12, nz + 0.45);
    wreathStake.rotation.z = 0.35;
    wb.group.add(wreathStake);
    // Pearl offering lid + spare shaft pin by Nereus’s stand
    const offerLid = new THREE.Mesh(new THREE.CylinderGeometry(0.07, 0.07, 0.03, 10), wb.mat(0xe8d0b0, 0.55));
    offerLid.position.set(nx + 0.25, ny + 0.1, nz + 0.75);
    wb.group.add(offerLid);
    const shaftPin = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    shaftPin.position.set(nx - 0.45, ny + 0.15, nz - 0.45);
    shaftPin.rotation.z = 0.4;
    wb.group.add(shaftPin);
    // Coral polish cloth + spare stand foot by Nereus’s stand
    const coralCloth = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
    coralCloth.position.set(nx + 0.55, ny + 0.1, nz - 0.35);
    coralCloth.rotation.y = 0.3;
    wb.group.add(coralCloth);
    const standFoot = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    standFoot.position.set(nx - 0.25, ny + 0.1, nz + 0.55);
    standFoot.rotation.z = 0.35;
    wb.group.add(standFoot);
    // Offering bowl rim + spare trident collar by Nereus’s stand
    const bowlRim = new THREE.Mesh(new THREE.TorusGeometry(0.06, 0.012, 6, 10), wb.mat(0xe8d0b0, 0.55));
    bowlRim.position.set(nx + 0.15, ny + 0.1, nz + 0.85);
    wb.group.add(bowlRim);
    const tridentCollar = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    tridentCollar.position.set(nx - 0.55, ny + 0.15, nz - 0.15);
    wb.group.add(tridentCollar);
    // Tide prayer bead + spare stand peg by Nereus’s stand
    const prayerBeadN = new THREE.Mesh(new THREE.SphereGeometry(0.04, 8, 6), wb.mat(0xe8d0b0, 0.55));
    prayerBeadN.position.set(nx + 0.45, ny + 0.1, nz + 0.45);
    wb.group.add(prayerBeadN);
    const standPegN = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    standPegN.position.set(nx - 0.15, ny + 0.1, nz - 0.55);
    standPegN.rotation.z = 0.4;
    wb.group.add(standPegN);
    // Tide ink blot + spare shaft washer by Nereus’s stand
    const inkBlotN = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.05, 10), wb.mat(0x3a3a40, 0.55));
    inkBlotN.position.set(nx + 0.25, ny + 0.1, nz - 0.25);
    wb.group.add(inkBlotN);
    const shaftWasherN = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    shaftWasherN.position.set(nx - 0.35, ny + 0.15, nz + 0.35);
    wb.group.add(shaftWasherN);
    // Offering chalk stub + spare stand washer by Nereus’s stand
    const offerChalkN = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
    offerChalkN.position.set(nx + 0.55, ny + 0.1, nz + 0.65);
    offerChalkN.rotation.z = 0.4;
    wb.group.add(offerChalkN);
    const standWasherN = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    standWasherN.position.set(nx - 0.55, ny + 0.1, nz - 0.35);
    wb.group.add(standWasherN);
    // Shell polish cloth + spare bowl peg by Nereus’s stand
    const shellPolishN = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
    shellPolishN.position.set(nx + 0.35, ny + 0.1, nz - 0.55);
    shellPolishN.rotation.y = 0.25;
    wb.group.add(shellPolishN);
    const bowlPegN = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    bowlPegN.position.set(nx - 0.35, ny + 0.1, nz + 0.45);
    bowlPegN.rotation.z = 0.35;
    wb.group.add(bowlPegN);
    // Kelp ribbon + clam half by Nereus’s stand
    const kelpRibbonN = new THREE.Mesh(softRailGeo(0.16, 0.012, 5), wb.mat(0x1e6a48, 0.72));
    kelpRibbonN.position.set(nx + 0.55, ny + 0.1, nz + 0.25);
    kelpRibbonN.rotation.z = 0.7;
    wb.group.add(kelpRibbonN);
    const clamHalfN = new THREE.Mesh(new THREE.SphereGeometry(0.05, 8, 6, 0, Math.PI * 2, 0, Math.PI / 2), wb.mat(0xd8c8b0, 0.55));
    clamHalfN.scale.set(1.1, 0.4, 0.9);
    clamHalfN.position.set(nx - 0.45, ny + 0.08, nz - 0.25);
    wb.group.add(clamHalfN);
    // Starfish arm + tide-pool glass by Nereus’s stand
    const starArmN = new THREE.Mesh(softRailGeo(0.12, 0.015, 5), wb.mat(0xd46878, 0.55));
    starArmN.position.set(nx + 0.25, ny + 0.1, nz - 0.35);
    starArmN.rotation.z = 0.3;
    wb.group.add(starArmN);
    const tideGlassN = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.04, 0.05, 10), wb.mat(0x6890c8, 0.35, { metalness: 0.25 }));
    tideGlassN.position.set(nx - 0.25, ny + 0.1, nz + 0.55);
    wb.group.add(tideGlassN);
    // Coral branch tip + offering chip by Nereus’s stand
    const coralTipN = new THREE.Mesh(new THREE.ConeGeometry(0.035, 0.09, 6), wb.mat(0xe89060, 0.55));
    coralTipN.position.set(nx + 0.45, ny + 0.1, nz + 0.45);
    wb.group.add(coralTipN);
    const offerChipN = new THREE.Mesh(beveledBoxGeo(0.08, 0.02, 0.06, 0.01, 2), wb.mat(0xd8c8b0, 0.65));
    offerChipN.position.set(nx - 0.55, ny + 0.1, nz - 0.15);
    offerChipN.rotation.y = 0.35;
    wb.group.add(offerChipN);
    // Nautilus coil + salt crystal by Nereus’s stand
    const nautilusCoilN = new THREE.Mesh(new THREE.TorusGeometry(0.045, 0.012, 6, 12), wb.mat(0xd8c8b0, 0.55));
    nautilusCoilN.position.set(nx + 0.15, ny + 0.1, nz + 0.65);
    wb.group.add(nautilusCoilN);
    const saltCrystalN = new THREE.Mesh(new THREE.OctahedronGeometry(0.04, 0), wb.mat(0xf4efe4, 0.5, { metalness: 0.2 }));
    saltCrystalN.position.set(nx - 0.35, ny + 0.12, nz + 0.15);
    wb.group.add(saltCrystalN);
    // Conch tip + incense ash by Nereus’s stand
    const conchTipN = new THREE.Mesh(new THREE.ConeGeometry(0.04, 0.09, 8), wb.mat(0xd8c8b0, 0.55));
    conchTipN.position.set(nx + 0.55, ny + 0.1, nz - 0.25);
    wb.group.add(conchTipN);
    const incenseAshN = new THREE.Mesh(new THREE.SphereGeometry(0.03, 8, 6), wb.mat(0x5a5048, 0.9));
    incenseAshN.position.set(nx - 0.15, ny + 0.1, nz + 0.35);
    wb.group.add(incenseAshN);
    // Shell horn + coral stick by Nereus’s stand
    const shellHornN = new THREE.Mesh(new THREE.ConeGeometry(0.035, 0.1, 8), wb.mat(0xe8d8c8, 0.55));
    shellHornN.position.set(nx - 0.45, ny + 0.1, nz - 0.35);
    wb.group.add(shellHornN);
    const coralStickN = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0xd46878, 0.55));
    coralStickN.position.set(nx + 0.35, ny + 0.1, nz + 0.45);
    coralStickN.rotation.z = 0.5;
    wb.group.add(coralStickN);
    // Trident tip + tide charm by Nereus’s stand
    const tridentTipN = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.55 }));
    tridentTipN.position.set(nx + 0.55, ny + 0.1, nz + 0.15);
    tridentTipN.rotation.z = 0.55;
    wb.group.add(tridentTipN);
    const tideCharmN = new THREE.Mesh(new THREE.SphereGeometry(0.03, 8, 6), wb.mat(0x6890c8, 0.45, { metalness: 0.35 }));
    tideCharmN.position.set(nx - 0.25, ny + 0.1, nz - 0.55);
    wb.group.add(tideCharmN);
    // Wave charm + shell lamp by Nereus’s stand
    const waveCharmN = new THREE.Mesh(new THREE.TorusGeometry(0.035, 0.01, 6, 10), wb.mat(0x6890c8, 0.45, { metalness: 0.35 }));
    waveCharmN.position.set(nx + 0.25, ny + 0.1, nz - 0.45);
    wb.group.add(waveCharmN);
    const shellLampN = new THREE.Mesh(new THREE.ConeGeometry(0.04, 0.08, 8), wb.mat(0xd8c8b0, 0.55));
    shellLampN.position.set(nx - 0.55, ny + 0.1, nz + 0.25);
    wb.group.add(shellLampN);
    // Tide bell + kelp charm by Nereus’s stand
    const tideBellN = new THREE.Mesh(new THREE.SphereGeometry(0.035, 8, 6), wb.mat(0xc8a848, 0.35, { metalness: 0.55 }));
    tideBellN.position.set(nx + 0.45, ny + 0.1, nz + 0.35);
    wb.group.add(tideBellN);
    const kelpCharmN = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x1e6a48, 0.72));
    kelpCharmN.position.set(nx - 0.35, ny + 0.1, nz - 0.25);
    kelpCharmN.rotation.z = 0.5;
    wb.group.add(kelpCharmN);
    // Conch horn + net float by Nereus’s stand
    const conchHornN = new THREE.Mesh(new THREE.ConeGeometry(0.04, 0.09, 8), wb.mat(0xe8d0b0, 0.65));
    conchHornN.position.set(nx + 0.25, ny + 0.12, nz - 0.35);
    conchHornN.rotation.z = 0.6;
    wb.group.add(conchHornN);
    const netFloatN = new THREE.Mesh(new THREE.SphereGeometry(0.035, 8, 6), wb.mat(0xe87830, 0.55));
    netFloatN.position.set(nx - 0.45, ny + 0.1, nz + 0.25);
    wb.group.add(netFloatN);
    // Pearl hook + tide stick by Nereus’s stand
    const pearlHookN = new THREE.Mesh(new THREE.TorusGeometry(0.03, 0.008, 6, 10, Math.PI * 1.4), wb.mat(0xc8a848, 0.35, { metalness: 0.55 }));
    pearlHookN.position.set(nx + 0.55, ny + 0.1, nz + 0.15);
    wb.group.add(pearlHookN);
    const tideStickN = new THREE.Mesh(softRailGeo(0.11, 0.012, 4), wb.mat(0x1e6a48, 0.72));
    tideStickN.position.set(nx - 0.25, ny + 0.1, nz - 0.45);
    tideStickN.rotation.z = 0.5;
    wb.group.add(tideStickN);
  }
  // Coralyn pearl loom bench (compact basin clutter)
  {
    const cx = u.x + 1.5;
    const cz = u.z + 8.5;
    const cy = heightAt(cx, cz);
    const bench = new THREE.Mesh(beveledBoxGeo(1.4, 0.35, 0.6, 0.04, 2), stone);
    bench.position.set(cx, cy + 0.2, cz);
    bench.castShadow = true;
    wb.group.add(bench);
    const loom = new THREE.Mesh(beveledBoxGeo(0.9, 0.7, 0.08, 0.02, 2), coralPal[1]!);
    loom.position.set(cx, cy + 0.75, cz - 0.15);
    loom.castShadow = true;
    wb.group.add(loom);
    for (let k = 0; k < 4; k++) {
      const strand = new THREE.Mesh(softRailGeo(0.55, 0.01, 4), wb.mat(0xf4efe4, 0.55));
      strand.position.set(cx - 0.3 + k * 0.2, cy + 0.55, cz - 0.1);
      strand.rotation.z = Math.PI / 2;
      wb.group.add(strand);
    }
    for (let k = 0; k < 5; k++) {
      const pearl = new THREE.Mesh(
        new THREE.SphereGeometry(0.06, 8, 6),
        new THREE.MeshStandardMaterial({ color: 0xf4efe4, emissive: 0xffe8c0, emissiveIntensity: 0.35, roughness: 0.3 }),
      );
      pearl.position.set(cx - 0.35 + k * 0.18, cy + 0.42, cz + 0.15);
      wb.group.add(pearl);
    }
    // Thread spool + bone needle on the loom bench
    const spool = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.08, 0.12, 10), wb.mat(0xa85a38, 0.75));
    spool.position.set(cx + 0.45, cy + 0.45, cz + 0.1);
    spool.castShadow = true;
    wb.group.add(spool);
    const thread = new THREE.Mesh(new THREE.TorusGeometry(0.09, 0.02, 6, 12), wb.mat(0xf4efe4, 0.55));
    thread.rotation.x = Math.PI / 2;
    thread.position.set(cx + 0.45, cy + 0.5, cz + 0.1);
    wb.group.add(thread);
    const needle = new THREE.Mesh(softRailGeo(0.28, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    needle.position.set(cx + 0.25, cy + 0.42, cz + 0.2);
    needle.rotation.z = 0.3;
    wb.group.add(needle);
    // Shell dish of loose pearls + kelp scissors beside Coralyn’s loom
    const dish = new THREE.Mesh(new THREE.CylinderGeometry(0.16, 0.18, 0.06, 12), wb.mat(0xe8d0b0, 0.55));
    dish.position.set(cx - 0.55, cy + 0.42, cz + 0.15);
    dish.castShadow = true;
    wb.group.add(dish);
    for (let k = 0; k < 4; k++) {
      const pearl = new THREE.Mesh(
        new THREE.SphereGeometry(0.04, 8, 6),
        new THREE.MeshStandardMaterial({ color: 0xf4efe4, emissive: 0xffe8c0, emissiveIntensity: 0.3, roughness: 0.3 }),
      );
      pearl.position.set(cx - 0.6 + (k % 2) * 0.1, cy + 0.48, cz + 0.1 + Math.floor(k / 2) * 0.08);
      wb.group.add(pearl);
    }
    const scissors = new THREE.Mesh(softRailGeo(0.3, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    scissors.position.set(cx - 0.35, cy + 0.42, cz + 0.3);
    scissors.rotation.z = 0.5;
    wb.group.add(scissors);
    // Wax tablet + stylus beside Coralyn’s loom
    const tablet = new THREE.Mesh(beveledBoxGeo(0.28, 0.04, 0.22, 0.015, 2), wb.mat(0x6a5040, 0.8));
    tablet.position.set(cx + 0.55, cy + 0.42, cz - 0.15);
    tablet.rotation.y = 0.3;
    tablet.castShadow = true;
    wb.group.add(tablet);
    const stylus = new THREE.Mesh(softRailGeo(0.22, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    stylus.position.set(cx + 0.7, cy + 0.46, cz - 0.05);
    stylus.rotation.z = 0.45;
    wb.group.add(stylus);
    // Measuring stick + spare pearl clasp by Coralyn’s loom
    const stick = new THREE.Mesh(softRailGeo(0.4, 0.015, 6), wb.mat(0xc8b070, 0.7));
    stick.position.set(cx - 0.15, cy + 0.42, cz - 0.25);
    stick.rotation.z = 0.2;
    wb.group.add(stick);
    const clasp = new THREE.Mesh(new THREE.TorusGeometry(0.06, 0.015, 6, 12), wb.mat(0xc8a848, 0.4, { metalness: 0.55 }));
    clasp.position.set(cx + 0.15, cy + 0.44, cz + 0.35);
    wb.group.add(clasp);
    // Spare thread bobbin + polishing cloth by Coralyn’s loom
    const bobbin = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.05, 0.08, 10), wb.mat(0xc8b070, 0.7));
    bobbin.position.set(cx - 0.55, cy + 0.44, cz - 0.15);
    bobbin.castShadow = true;
    wb.group.add(bobbin);
    const cloth = new THREE.Mesh(beveledBoxGeo(0.18, 0.03, 0.14, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
    cloth.position.set(cx + 0.35, cy + 0.42, cz + 0.3);
    cloth.rotation.y = 0.4;
    wb.group.add(cloth);
    // Bead awl + spare loom peg by Coralyn’s loom
    const awl = new THREE.Mesh(softRailGeo(0.2, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    awl.position.set(cx - 0.7, cy + 0.44, cz + 0.05);
    awl.rotation.z = 0.5;
    wb.group.add(awl);
    const loomPeg = new THREE.Mesh(softRailGeo(0.14, 0.015, 4), wb.mat(0x6a4a32, 0.85));
    loomPeg.position.set(cx + 0.55, cy + 0.85, cz - 0.15);
    loomPeg.rotation.z = 0.25;
    wb.group.add(loomPeg);
    // Shell gauge + spare strand pin by Coralyn’s loom
    const shellGauge = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.06, 0.04, 10), wb.mat(0xe8d0b0, 0.55));
    shellGauge.position.set(cx + 0.25, cy + 0.44, cz - 0.35);
    wb.group.add(shellGauge);
    const strandPin = new THREE.Mesh(softRailGeo(0.12, 0.01, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    strandPin.position.set(cx - 0.25, cy + 0.9, cz - 0.15);
    strandPin.rotation.z = 0.4;
    wb.group.add(strandPin);
    // Knotting needle + spare clasp ring by Coralyn’s loom
    const knotNeedle = new THREE.Mesh(softRailGeo(0.18, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    knotNeedle.position.set(cx + 0.65, cy + 0.44, cz + 0.15);
    knotNeedle.rotation.z = 0.45;
    wb.group.add(knotNeedle);
    const claspRing = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    claspRing.position.set(cx - 0.45, cy + 0.44, cz - 0.25);
    wb.group.add(claspRing);
    // Pearl tray pad + spare warp peg by Coralyn’s loom
    const trayPad = new THREE.Mesh(beveledBoxGeo(0.14, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
    trayPad.position.set(cx + 0.35, cy + 0.44, cz + 0.25);
    trayPad.rotation.y = 0.25;
    wb.group.add(trayPad);
    const warpPeg = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    warpPeg.position.set(cx - 0.65, cy + 0.7, cz - 0.15);
    warpPeg.rotation.z = 0.35;
    wb.group.add(warpPeg);
    // Loom beeswax tin + spare heddle pin by Coralyn’s loom
    const beeswax = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.06, 10), wb.mat(0xd8c878, 0.7));
    beeswax.position.set(cx + 0.55, cy + 0.44, cz - 0.25);
    wb.group.add(beeswax);
    const heddlePin = new THREE.Mesh(softRailGeo(0.1, 0.01, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    heddlePin.position.set(cx - 0.35, cy + 0.9, cz - 0.15);
    heddlePin.rotation.z = 0.4;
    wb.group.add(heddlePin);
    // Strand snip shears + spare bench peg by Coralyn’s loom
    const snipShears = new THREE.Mesh(softRailGeo(0.16, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    snipShears.position.set(cx + 0.45, cy + 0.44, cz + 0.35);
    snipShears.rotation.z = 0.45;
    wb.group.add(snipShears);
    const benchPeg = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    benchPeg.position.set(cx - 0.55, cy + 0.2, cz + 0.25);
    benchPeg.rotation.z = 0.35;
    wb.group.add(benchPeg);
    // Pearl sorting tray + spare loom pin by Coralyn’s loom
    const pearlTray = new THREE.Mesh(beveledBoxGeo(0.14, 0.03, 0.1, 0.01, 2), wb.mat(0xe8d0b0, 0.55));
    pearlTray.position.set(cx + 0.25, cy + 0.44, cz - 0.35);
    pearlTray.rotation.y = 0.25;
    wb.group.add(pearlTray);
    const loomPin = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    loomPin.position.set(cx - 0.35, cy + 0.75, cz + 0.15);
    loomPin.rotation.z = 0.4;
    wb.group.add(loomPin);
    // Strand wax nub + spare bench washer by Coralyn’s loom
    const strandWax = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.05, 10), wb.mat(0xf4efe4, 0.7));
    strandWax.position.set(cx + 0.55, cy + 0.44, cz + 0.15);
    wb.group.add(strandWax);
    const benchWasherC = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    benchWasherC.position.set(cx - 0.65, cy + 0.2, cz - 0.15);
    wb.group.add(benchWasherC);
    // Loom thread spool + spare frame pin by Coralyn’s loom
    const threadSpoolC = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.04, 0.06, 10), wb.mat(0xc86a78, 0.65));
    threadSpoolC.rotation.z = Math.PI / 2;
    threadSpoolC.position.set(cx - 0.25, cy + 0.44, cz + 0.35);
    wb.group.add(threadSpoolC);
    const framePinC = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    framePinC.position.set(cx + 0.35, cy + 0.75, cz - 0.25);
    framePinC.rotation.z = 0.4;
    wb.group.add(framePinC);
    // Pearl polish pad + spare loom washer by Coralyn’s loom
    const polishPadC = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
    polishPadC.position.set(cx + 0.45, cy + 0.44, cz - 0.15);
    polishPadC.rotation.y = 0.25;
    wb.group.add(polishPadC);
    const loomWasherC = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    loomWasherC.position.set(cx - 0.45, cy + 0.75, cz + 0.05);
    wb.group.add(loomWasherC);
    // Strand snip pad + spare bench bolt by Coralyn’s loom
    const snipPadC = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.08, 0.01, 2), wb.mat(0xe8d0b0, 0.55));
    snipPadC.position.set(cx + 0.15, cy + 0.44, cz + 0.25);
    snipPadC.rotation.y = 0.3;
    wb.group.add(snipPadC);
    const benchBoltC = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    benchBoltC.position.set(cx - 0.55, cy + 0.2, cz + 0.15);
    benchBoltC.rotation.z = 0.4;
    wb.group.add(benchBoltC);
    // Loom grease dab + spare frame washer by Coralyn’s loom
    const loomGreaseC = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.05, 8), wb.mat(0x3a3a40, 0.55));
    loomGreaseC.position.set(cx + 0.45, cy + 0.44, cz - 0.15);
    wb.group.add(loomGreaseC);
    const frameWasherC = new THREE.Mesh(new THREE.TorusGeometry(0.035, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    frameWasherC.position.set(cx - 0.35, cy + 0.2, cz - 0.25);
    wb.group.add(frameWasherC);
    // Yarn spool + pearl seed by Coralyn’s loom
    const yarnSpoolC = new THREE.Mesh(new THREE.CylinderGeometry(0.045, 0.045, 0.06, 10), wb.mat(0xf4efe4, 0.55));
    yarnSpoolC.position.set(cx + 0.35, cy + 0.44, cz + 0.15);
    wb.group.add(yarnSpoolC);
    const pearlSeedC = new THREE.Mesh(new THREE.SphereGeometry(0.03, 8, 6), wb.mat(0xf0e8d8, 0.35, { metalness: 0.4 }));
    pearlSeedC.position.set(cx - 0.25, cy + 0.42, cz + 0.25);
    wb.group.add(pearlSeedC);
    // Shuttle tip + silk scrap by Coralyn’s loom
    const shuttleTipC = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    shuttleTipC.position.set(cx + 0.15, cy + 0.44, cz - 0.25);
    shuttleTipC.rotation.z = 0.45;
    wb.group.add(shuttleTipC);
    const silkScrapC = new THREE.Mesh(beveledBoxGeo(0.1, 0.02, 0.08, 0.005, 2), wb.mat(0xc878a8, 0.55));
    silkScrapC.position.set(cx - 0.45, cy + 0.42, cz + 0.05);
    silkScrapC.rotation.y = 0.35;
    wb.group.add(silkScrapC);
    // Bead strand end + weaving hook by Coralyn’s loom
    const beadStrandC = new THREE.Mesh(softRailGeo(0.12, 0.01, 5), wb.mat(0xf0e8d8, 0.45, { metalness: 0.3 }));
    beadStrandC.position.set(cx + 0.45, cy + 0.44, cz + 0.25);
    beadStrandC.rotation.z = 0.35;
    wb.group.add(beadStrandC);
    const weaveHookC = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    weaveHookC.position.set(cx - 0.15, cy + 0.2, cz - 0.15);
    weaveHookC.rotation.z = 0.6;
    wb.group.add(weaveHookC);
    // Mother-of-pearl flake + thimble by Coralyn’s loom
    const pearlFlakeC = new THREE.Mesh(beveledBoxGeo(0.07, 0.01, 0.05, 0.005, 2), wb.mat(0xf0e8d8, 0.35, { metalness: 0.45 }));
    pearlFlakeC.position.set(cx + 0.25, cy + 0.44, cz - 0.05);
    pearlFlakeC.rotation.y = 0.5;
    wb.group.add(pearlFlakeC);
    const thimbleC = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.035, 0.05, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.55 }));
    thimbleC.position.set(cx - 0.45, cy + 0.42, cz - 0.25);
    wb.group.add(thimbleC);
    // Loom weight + coral bead by Coralyn’s loom
    const loomWeightC = new THREE.Mesh(new THREE.CylinderGeometry(0.035, 0.04, 0.06, 8), wb.mat(0x6a8890, 0.7));
    loomWeightC.position.set(cx + 0.55, cy + 0.2, cz + 0.15);
    wb.group.add(loomWeightC);
    const coralBeadC = new THREE.Mesh(new THREE.SphereGeometry(0.03, 8, 6), wb.mat(0xd46878, 0.55));
    coralBeadC.position.set(cx - 0.35, cy + 0.44, cz + 0.25);
    wb.group.add(coralBeadC);
    // Sea glass + weave comb by Coralyn’s loom
    const seaGlassC = new THREE.Mesh(beveledBoxGeo(0.07, 0.02, 0.05, 0.01, 2), wb.mat(0x78b898, 0.4, { metalness: 0.25 }));
    seaGlassC.position.set(cx + 0.35, cy + 0.44, cz + 0.25);
    seaGlassC.rotation.y = 0.45;
    wb.group.add(seaGlassC);
    const weaveCombC = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    weaveCombC.position.set(cx - 0.55, cy + 0.2, cz - 0.15);
    weaveCombC.rotation.z = 0.4;
    wb.group.add(weaveCombC);
    // Pearl pin + reed basket by Coralyn’s loom
    const pearlPinC = new THREE.Mesh(new THREE.SphereGeometry(0.03, 8, 6), wb.mat(0xf0e8d8, 0.4, { metalness: 0.35 }));
    pearlPinC.position.set(cx + 0.15, cy + 0.44, cz + 0.15);
    wb.group.add(pearlPinC);
    const reedBasketC = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.055, 0.05, 10), wb.mat(0xc8b070, 0.85));
    reedBasketC.position.set(cx - 0.25, cy + 0.2, cz + 0.35);
    wb.group.add(reedBasketC);
    // Shell button + loom needle by Coralyn’s loom
    const shellButtonC = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.03, 0.015, 10), wb.mat(0xe8d8c8, 0.55));
    shellButtonC.position.set(cx + 0.45, cy + 0.44, cz - 0.15);
    wb.group.add(shellButtonC);
    const loomNeedleC = new THREE.Mesh(softRailGeo(0.1, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    loomNeedleC.position.set(cx - 0.45, cy + 0.2, cz + 0.25);
    loomNeedleC.rotation.z = 0.5;
    wb.group.add(loomNeedleC);
    // Bead spool + loom peg by Coralyn’s loom
    const beadSpoolC = new THREE.Mesh(new THREE.CylinderGeometry(0.035, 0.035, 0.05, 10), wb.mat(0xd46878, 0.55));
    beadSpoolC.position.set(cx + 0.25, cy + 0.2, cz - 0.25);
    wb.group.add(beadSpoolC);
    const loomPegC = new THREE.Mesh(softRailGeo(0.08, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    loomPegC.position.set(cx - 0.15, cy + 0.44, cz + 0.35);
    loomPegC.rotation.z = 0.4;
    wb.group.add(loomPegC);
    // Needle case + pearl tray by Coralyn’s loom
    const needleCaseC = new THREE.Mesh(beveledBoxGeo(0.08, 0.03, 0.04, 0.01, 2), wb.mat(0x4a3a32, 0.75));
    needleCaseC.position.set(cx + 0.4, cy + 0.2, cz + 0.2);
    needleCaseC.rotation.y = 0.35;
    wb.group.add(needleCaseC);
    const pearlTrayC = new THREE.Mesh(new THREE.CylinderGeometry(0.045, 0.04, 0.02, 10), wb.mat(0xe8e4dc, 0.45, { metalness: 0.35 }));
    pearlTrayC.position.set(cx - 0.35, cy + 0.2, cz - 0.15);
    wb.group.add(pearlTrayC);
    // Coral needle + bobbin cap by Coralyn’s loom
    const coralNeedleC = new THREE.Mesh(softRailGeo(0.09, 0.008, 4), wb.mat(0xd46878, 0.55));
    coralNeedleC.position.set(cx + 0.15, cy + 0.44, cz - 0.3);
    coralNeedleC.rotation.z = 0.5;
    wb.group.add(coralNeedleC);
    const bobbinCapC = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.03, 0.025, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.4 }));
    bobbinCapC.position.set(cx - 0.4, cy + 0.2, cz + 0.3);
    wb.group.add(bobbinCapC);
  }
}

function lampPost(wb: WorldBuilder, x: number, z: number) {
  const y = heightAt(x, z);
  const pole = new THREE.Mesh(taperedPostGeo(3.2, 0.055, 0.085, 10), wb.mat(0x3a4248, 0.45, { metalness: 0.45 }));
  pole.position.set(x, y + 1.6, z);
  pole.castShadow = true;
  wb.group.add(pole);
  // Soft lantern cage + warm globe (overview plaza lamps)
  const cage = new THREE.Mesh(beveledBoxGeo(0.38, 0.42, 0.38, 0.04, 2), wb.mat(0x4a5258, 0.5, { metalness: 0.4 }));
  cage.position.set(x, y + 3.15, z);
  wb.group.add(cage);
  const lamp = new THREE.Mesh(new THREE.SphereGeometry(0.18, 12, 10), new THREE.MeshStandardMaterial({ color: 0xfff4d8, emissive: 0xffd890, emissiveIntensity: 0.85 }));
  lamp.position.set(x, y + 3.15, z);
  wb.group.add(lamp);
  const cap = new THREE.Mesh(new THREE.ConeGeometry(0.28, 0.22, 10), wb.mat(0x3a4248, 0.5, { metalness: 0.4 }));
  cap.position.set(x, y + 3.45, z);
  wb.group.add(cap);
  // Spare globe glass + service wrench at the lamp base
  const globeSpare = new THREE.Mesh(new THREE.SphereGeometry(0.1, 10, 8), wb.mat(0xe8f0f4, 0.35, { metalness: 0.1 }));
  globeSpare.position.set(x + 0.35, y + 0.12, z + 0.2);
  wb.group.add(globeSpare);
  const wrench = new THREE.Mesh(softRailGeo(0.28, 0.015, 6), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
  wrench.position.set(x - 0.3, y + 0.1, z + 0.25);
  wrench.rotation.z = 0.4;
  wb.group.add(wrench);
  // Fuse box padlock + spare bulb base at the lamp foot
  const padlock = new THREE.Mesh(beveledBoxGeo(0.08, 0.1, 0.06, 0.01, 2), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
  padlock.position.set(x + 0.2, y + 0.12, z - 0.3);
  wb.group.add(padlock);
  const bulbBase = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.06, 8), wb.mat(0x8a9088, 0.4, { metalness: 0.45 }));
  bulbBase.position.set(x - 0.25, y + 0.1, z - 0.25);
  wb.group.add(bulbBase);
  // Lens wipe cloth + spare fuse cartridge at the lamp foot
  const lensWipe = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
  lensWipe.position.set(x + 0.35, y + 0.1, z - 0.15);
  lensWipe.rotation.y = 0.3;
  wb.group.add(lensWipe);
  const fuseCart = new THREE.Mesh(softRailGeo(0.1, 0.015, 4), wb.mat(0x3a3a40, 0.55));
  fuseCart.position.set(x - 0.15, y + 0.1, z + 0.35);
  fuseCart.rotation.z = 0.4;
  wb.group.add(fuseCart);
  // Globe polish rag + spare cage bolt at the lamp foot
  const polishRag = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.1, 0.01, 2), wb.mat(0xf4efe4, 0.65));
  polishRag.position.set(x - 0.35, y + 0.1, z - 0.25);
  polishRag.rotation.y = 0.35;
  wb.group.add(polishRag);
  const cageBolt = new THREE.Mesh(new THREE.CylinderGeometry(0.025, 0.025, 0.05, 8), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
  cageBolt.position.set(x + 0.25, y + 0.1, z + 0.25);
  wb.group.add(cageBolt);
  wb.collider(x, y + 1.6, z, 0.1, 1.6, 0.1);
}

function bench(wb: WorldBuilder, x: number, z: number, yaw: number) {
  const g = new THREE.Group();
  const wood = wb.mat(0x9a6e48, 0.85, { map: Textures.wood });
  const seat = new THREE.Mesh(beveledBoxGeo(1.8, 0.1, 0.5, 0.03, 2), wood);
  seat.position.y = 0.45;
  g.add(seat);
  const back = new THREE.Mesh(beveledBoxGeo(1.8, 0.45, 0.08, 0.03, 2), wood);
  back.position.set(0, 0.75, -0.24);
  g.add(back);
  for (const sx of [-0.8, 0.8]) {
    const leg = new THREE.Mesh(beveledBoxGeo(0.1, 0.45, 0.45, 0.02, 2), wb.mat(0x3a4248, 0.5, { metalness: 0.4 }));
    leg.position.set(sx, 0.22, 0);
    g.add(leg);
  }
  // Folded paper + tin cup on the seat
  const paper = new THREE.Mesh(beveledBoxGeo(0.28, 0.02, 0.35, 0.01, 2), wb.mat(0xf4efe4, 0.7));
  paper.position.set(-0.35, 0.52, 0.05);
  paper.rotation.y = 0.2;
  g.add(paper);
  const cup = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.1, 10), wb.mat(0x8a9aa8, 0.45, { metalness: 0.35 }));
  cup.position.set(0.45, 0.55, 0.05);
  g.add(cup);
  // Satchel strap + spare mitten under the bench seat
  const strap = new THREE.Mesh(softRailGeo(0.35, 0.015, 6), wb.mat(0x6a5040, 0.75));
  strap.position.set(0.15, 0.2, 0.15);
  strap.rotation.z = 0.4;
  g.add(strap);
  const mitt = new THREE.Mesh(beveledBoxGeo(0.14, 0.05, 0.16, 0.015, 2), wb.mat(0xa85a38, 0.75));
  mitt.position.set(-0.55, 0.12, 0.1);
  mitt.rotation.y = 0.25;
  g.add(mitt);
  // Seat cushion scrap + spare bench bolt under the seat
  const cushionScrap = new THREE.Mesh(beveledBoxGeo(0.22, 0.05, 0.18, 0.015, 2), wb.mat(0xa85a38, 0.75));
  cushionScrap.position.set(0.55, 0.12, 0.05);
  cushionScrap.rotation.y = -0.2;
  g.add(cushionScrap);
  const bolt = new THREE.Mesh(softRailGeo(0.08, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
  bolt.position.set(-0.15, 0.18, 0.2);
  bolt.rotation.z = 0.5;
  g.add(bolt);
  // Lost button + spare seat shim under the bench
  const lostButton = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.03, 0.015, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
  lostButton.position.set(0.25, 0.12, 0.18);
  g.add(lostButton);
  const seatShim = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.1, 0.01, 2), wb.mat(0x6a4a32, 0.85));
  seatShim.position.set(-0.75, 0.18, 0.05);
  seatShim.rotation.y = 0.3;
  g.add(seatShim);
  // Newspaper fold + spare armrest peg under the bench
  const newsFold = new THREE.Mesh(beveledBoxGeo(0.2, 0.02, 0.14, 0.005, 2), wb.mat(0xf4efe4, 0.7));
  newsFold.position.set(0.75, 0.12, 0.12);
  newsFold.rotation.y = -0.25;
  g.add(newsFold);
  const armPeg = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x6a4a32, 0.85));
  armPeg.position.set(-0.95, 0.55, -0.15);
  armPeg.rotation.z = 0.4;
  g.add(armPeg);
  g.position.set(x, heightAt(x, z), z);
  g.rotation.y = yaw;
  g.traverse((o) => ((o as THREE.Mesh).castShadow = true));
  wb.group.add(g);
  wb.collider(x, heightAt(x, z) + 0.45, z, 0.9, 0.45, 0.28, yaw);
}

/** Walk-up storefront facing local +Z, with a counter, awning, sign and themed display */
/** Per-store facade style so the storefronts read as different businesses */
type ShopStyle = { wall: number; wallTex?: "wood" | "stone"; tower: number; panel: number; canopy: number | [number, number]; parapet: number; towerH: number };
const SHOP_STYLE: Partial<Record<ShopId, ShopStyle>> = {
  treat: { wall: 0xf0e6d4, tower: 0xffffff, panel: 0xbfe8d8, canopy: [0xc46848, 0xf4efe6], parapet: 7.6, towerH: 0.92 },
  tack: { wall: 0x9a6a44, wallTex: "wood", tower: 0x6b4a32, panel: 0xc8a878, canopy: 0x2e5a3a, parapet: 8.6, towerH: 1.0 },
  clothes: { wall: 0xe6e0d4, tower: 0x2a2630, panel: 0xd0c8bc, canopy: 0x1e1c22, parapet: 8.1, towerH: 1.08 },
  equipment: { wall: 0xb4bac2, tower: 0x5a6068, panel: 0x8a9098, canopy: 0xd03a2a, parapet: 7.7, towerH: 0.9 },
  plant: { wall: 0xf2ecd8, tower: 0x8a6a48, panel: 0xb8d8a8, canopy: [0x2e8a3a, 0xf6f2e4], parapet: 7.6, towerH: 0.88 },
  horse_market: { wall: 0xb8563a, wallTex: "wood", tower: 0xf4efe6, panel: 0xe0c49a, canopy: 0x6b4a32, parapet: 8.3, towerH: 0.95 },
  breeder: { wall: 0xc8beac, wallTex: "stone", tower: 0x8a3a30, panel: 0xe6dcc8, canopy: 0x7a2a2a, parapet: 7.9, towerH: 1.0 },
};

/** Rosa's horse-selling shop — a real barn with stalls, not a retail store with boxes */
function horseMarketBarn(
  wb: WorldBuilder,
  x: number,
  z: number,
  yaw: number,
  name: string,
  brand: number,
) {
  const frame = { x, z, rotY: yaw };
  const g = new THREE.Group();
  const y = heightAt(x, z);
  g.position.set(x, y, z);
  g.rotation.y = yaw;
  wb.group.add(g);
  const W = 18;
  const D = 14;
  const H = 5.2;
  const F = D / 2;
  const wood = new THREE.MeshStandardMaterial({ color: 0xb8563a, roughness: 0.88, map: cloneTex(Textures.wood, 3, 2) });
  const trim = wb.mat(0xf4efe6, 0.7);
  const timber = wb.mat(0x6b4a32, 0.85);
  const straw = wb.mat(0xd8c070, 0.95);
  const dirt = wb.mat(0xb8a078, 0.98);
  const put = (w: number, h: number, d: number, m: THREE.Material, lx: number, ly: number, lz: number, shadow = true) => {
    const mesh = new THREE.Mesh(new THREE.BoxGeometry(w, h, d), m);
    mesh.position.set(lx, ly, lz);
    mesh.castShadow = shadow;
    mesh.receiveShadow = true;
    g.add(mesh);
    return mesh;
  };
  const collide = (w: number, h: number, d: number, lx: number, ly: number, lz: number) => {
    const p = localToWorld(lx, lz, frame);
    wb.collider(p.x, y + ly, p.z, w / 2, h / 2, d / 2, yaw);
  };

  // Barn shell — wood walls, open front aisle, gabled roof
  put(W, H, 0.35, wood, 0, H / 2, -F + 0.18);
  collide(W, H, 0.35, 0, H / 2, -F + 0.18);
  for (const s of [-1, 1]) {
    put(0.35, H, D, wood, s * (W / 2 - 0.18), H / 2, 0);
    collide(0.35, H, D, s * (W / 2 - 0.18), H / 2, 0);
  }
  // Front wall with big centered barn doorway (no glass storefront)
  const doorW = 4.2;
  for (const s of [-1, 1]) {
    const wing = (W - doorW) / 4;
    put(wing * 2, H, 0.35, wood, s * (doorW / 2 + wing), H / 2, F - 0.18);
    collide(wing * 2, H, 0.35, s * (doorW / 2 + wing), H / 2, F - 0.18);
  }
  put(doorW + 0.4, 0.9, 0.35, wood, 0, H - 0.45, F - 0.18);
  collide(doorW + 0.4, 0.9, 0.35, 0, H - 0.45, F - 0.18);
  // Automatic sliding barn doors — open when you walk up
  const keep = new Set<THREE.Object3D>();
  const doorLeaves: THREE.Group[] = [];
  const leafW = doorW / 2 - 0.12;
  for (const s of [-1, 1] as const) {
    const leaf = new THREE.Group();
    // Plain sliding leaf — no horizontal bars
    const panel = new THREE.Mesh(new THREE.BoxGeometry(leafW, 3.4, 0.12), timber);
    panel.position.y = 1.7;
    panel.castShadow = true;
    leaf.add(panel);
    const handle = new THREE.Mesh(new THREE.BoxGeometry(0.06, 0.55, 0.08), trim);
    handle.position.set(-s * (leafW * 0.35), 1.35, 0.1);
    leaf.add(handle);
    leaf.position.set(s * (doorW / 4 + 0.04), 0, F + 0.06);
    g.add(leaf);
    keep.add(leaf);
    doorLeaves.push(leaf);
  }
  const doorWorld = localToWorld(0, F, frame);
  let doorOpen = 0;
  wb.updaters.push((_t, dt) => {
    const near = Math.hypot(focus.x - doorWorld.x, focus.z - doorWorld.z) < 4.4;
    doorOpen += ((near ? 1 : 0) - doorOpen) * Math.min(1, dt * 4.5);
    doorLeaves.forEach((leaf, k) => {
      const s = k ? 1 : -1;
      const closed = s * (doorW / 4 + 0.04);
      const open = s * (doorW / 2 + leafW * 0.55);
      leaf.position.x = closed + (open - closed) * doorOpen;
    });
  });
  // Floor + loft beams
  put(W - 0.5, 0.08, D - 0.5, dirt, 0, 0.04, 0, false);
  for (let i = -2; i <= 2; i++) put(0.18, 0.18, D - 0.8, timber, i * 3.2, H - 0.35, 0, false);
  // Gabled terracotta roof — town market barn matches overview tile roofs
  const roofMat = new THREE.MeshStandardMaterial({ color: 0xa85a38, roughness: 0.84, map: cloneTex(Textures.shingles, 3, 2), side: THREE.DoubleSide });
  for (const s of [-1, 1]) {
    const r = new THREE.Mesh(beveledBoxGeo(W + 1.2, 0.14, D / 2 + 0.8, 0.03, 2), roofMat);
    r.position.set(0, H + 1.1, s * (D / 4));
    r.rotation.x = s * 0.55;
    r.castShadow = true;
    g.add(r);
  }
  // Cupola / peak trim
  put(1.2, 1.4, 1.2, wood, 0, H + 2.4, 0);
  put(1.5, 0.12, 1.5, trim, 0, H + 3.15, 0);

  // Four show stalls along the back — rails, bedding, feed tubs, and horses for sale
  const stallW = 3.6;
  const stallD = 3.8;
  const stallZ = -F + stallD / 2 + 0.5;
  const stallHorses: HorseModel[] = [];
  const stallBreeds = ["morgan", "arabian", "quarter", "thoroughbred"] as const;
  for (let i = 0; i < 4; i++) {
    const sx = -6.3 + i * stallW;
    // partition posts + rails
    for (const edge of [0, stallW]) {
      put(0.14, 1.35, 0.14, timber, sx + edge - stallW / 2, 0.7, stallZ - stallD / 2 + 0.1);
      put(0.14, 1.35, 0.14, timber, sx + edge - stallW / 2, 0.7, stallZ + stallD / 2 - 0.1);
    }
    put(stallW - 0.1, 0.1, stallD - 0.2, straw, sx, 0.08, stallZ, false);
    for (const ry of [0.45, 0.95]) {
      put(stallW - 0.2, 0.08, 0.08, trim, sx, ry, stallZ + stallD / 2 - 0.05, false);
      put(0.08, 0.08, stallD - 0.3, trim, sx - stallW / 2 + 0.08, ry, stallZ, false);
      put(0.08, 0.08, stallD - 0.3, trim, sx + stallW / 2 - 0.08, ry, stallZ, false);
    }
    // Half-door at stall front
    put(stallW - 0.4, 0.85, 0.1, timber, sx, 0.45, stallZ + stallD / 2 - 0.02);
    // Feed tub + hay flake
    const tub = new THREE.Mesh(new THREE.CylinderGeometry(0.28, 0.22, 0.35, 12), wb.mat(0x8a9098, 0.45, { metalness: 0.35 }));
    tub.position.set(sx - 0.9, 0.28, stallZ - 0.9);
    tub.castShadow = true;
    g.add(tub);
    put(0.55, 0.28, 0.4, straw, sx + 0.85, 0.22, stallZ - 1.0);
    // Display horse facing the aisle
    const coat = MARKET_COATS[i % MARKET_COATS.length]!;
    const hm = new HorseModel(coat, stallBreeds[i]!, null);
    hm.setStyle(i % 2 === 0 ? "natural" : "braided", i === 3 ? "ribbon" : "natural");
    hm.root.position.set(sx, 0, stallZ - 0.15);
    hm.root.rotation.y = -Math.PI / 2; // model faces +X → aim toward aisle (+Z)
    hm.root.scale.setScalar(0.96);
    g.add(hm.root);
    keep.add(hm.root);
    stallHorses.push(hm);
  }
  wb.updaters.push((_t, dt) => {
    for (let i = 0; i < stallHorses.length; i++) {
      const graze = ((_t * 0.35 + i * 1.7) % 8) < 2.4;
      stallHorses[i]!.update(dt, {
        gait: "halt",
        lead: "left",
        speed: 0,
        turn: Math.sin(_t * 0.4 + i) * 0.08,
        jumpT: -1,
        swim: false,
        graze,
        move: "none",
      });
    }
  });
  // Center aisle hay stack + tack trunk (not boxes for sale)
  for (let k = 0; k < 3; k++) {
    put(0.9, 0.55, 0.55, straw, -1.2 + (k % 2) * 0.95, 0.3 + Math.floor(k / 2) * 0.55, 1.2);
  }
  put(1.1, 0.7, 0.55, timber, 2.4, 0.38, 1.4);
  put(1.05, 0.08, 0.5, wb.mat(0x3a2a1a, 0.6), 2.4, 0.76, 1.4, false);
  // Water trough along one wall
  put(2.8, 0.55, 0.7, wb.mat(0x6a7078, 0.4, { metalness: 0.4 }), -W / 2 + 1.4, 0.35, 2.2);
  {
    const water = new THREE.Mesh(
      new THREE.BoxGeometry(2.5, 0.08, 0.5),
      new THREE.MeshStandardMaterial({ color: 0x6ab0d8, roughness: 0.2, transparent: true, opacity: 0.55 }),
    );
    water.position.set(-W / 2 + 1.4, 0.58, 2.2);
    g.add(water);
  }
  // Desk for Rosa near the door (browse / sell horses)
  const CZ = F - 3.2;
  put(2.4, 0.9, 0.7, timber, 0, 0.45, CZ);
  put(2.5, 0.06, 0.8, trim, 0, 0.93, CZ, false);
  collide(2.4, 0.9, 0.7, 0, 0.45, CZ);

  // Exterior sign
  {
    const c = document.createElement("canvas");
    c.width = 1024;
    c.height = 256;
    const ctx = c.getContext("2d")!;
    ctx.fillStyle = `#${brand.toString(16).padStart(6, "0")}`;
    ctx.fillRect(0, 0, 1024, 256);
    ctx.fillStyle = "#fff8f0";
    ctx.font = '900 96px Georgia, "Palatino Linotype", serif';
    ctx.textAlign = "center";
    ctx.textBaseline = "middle";
    ctx.fillText(name, 512, 128);
    const tex = new THREE.CanvasTexture(c);
    tex.colorSpace = THREE.SRGBColorSpace;
    const sign = new THREE.Mesh(new THREE.PlaneGeometry(7.5, 1.9), new THREE.MeshStandardMaterial({ map: tex, roughness: 0.55 }));
    sign.position.set(0, H + 0.2, F + 0.22);
    g.add(sign);
    put(7.7, 2.1, 0.12, timber, 0, H + 0.2, F + 0.12, false);
  }

  // Front yard apron + side paddock for horses for sale
  put(W + 2, 0.08, 5.5, dirt, 0, 0.03, F + 2.6, false);
  {
    const a = localToWorld(-W / 2 - 1, -F - 10, frame);
    const b = localToWorld(W / 2 + 1, -F - 10, frame);
    const c2 = localToWorld(W / 2 + 1, -F - 0.3, frame);
    const d2 = localToWorld(-W / 2 - 1, -F - 0.3, frame);
    wb.fence(a.x, a.z, b.x, b.z);
    wb.fence(b.x, b.z, c2.x, c2.z);
    wb.fence(d2.x, d2.z, a.x, a.z);
  }
  // Front hitch rail + sales chalkboard (outdoor barn clutter)
  put(0.12, 1.2, 0.12, timber, -2.2, 0.6, F + 3.4);
  put(0.12, 1.2, 0.12, timber, 2.2, 0.6, F + 3.4);
  put(4.5, 0.08, 0.08, trim, 0, 1.05, F + 3.4, false);
  put(0.9, 0.7, 0.08, timber, 3.4, 1.15, F + 1.8);
  put(0.7, 0.5, 0.04, trim, 3.4, 1.2, F + 1.86, false);
  put(0.55, 0.35, 0.45, straw, -3.2, 0.2, F + 2.8);
  // Sales chalk stub + spare hitch ring by Rosa’s front hitch
  {
    const chalkStub = new THREE.Mesh(softRailGeo(0.1, 0.015, 4), wb.mat(0xf4efe4, 0.7));
    chalkStub.position.set(3.55, 1.25, F + 1.95);
    chalkStub.rotation.z = 0.4;
    g.add(chalkStub);
    const hitchRing = new THREE.Mesh(new THREE.TorusGeometry(0.06, 0.012, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    hitchRing.position.set(-2.2, 1.05, F + 3.55);
    g.add(hitchRing);
    // Sales eraser + spare rail washer by Rosa’s front hitch
    const salesEraser = new THREE.Mesh(beveledBoxGeo(0.1, 0.04, 0.08, 0.01, 2), wb.mat(0xc46848, 0.65));
    salesEraser.position.set(3.25, 1.2, F + 1.95);
    g.add(salesEraser);
    const railWasher = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    railWasher.position.set(2.2, 1.05, F + 3.55);
    g.add(railWasher);
    // Price slate pencil + spare hitch bolt by Rosa’s front hitch
    const slatePencil = new THREE.Mesh(softRailGeo(0.14, 0.012, 4), wb.mat(0x3a3a40, 0.55));
    slatePencil.position.set(3.55, 1.15, F + 1.75);
    slatePencil.rotation.z = 0.45;
    g.add(slatePencil);
    const hitchBolt = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    hitchBolt.position.set(-2.2, 0.55, F + 3.55);
    hitchBolt.rotation.z = 0.35;
    g.add(hitchBolt);
    // Sales board eraser cloth + spare post washer by Rosa’s hitch
    const eraserCloth = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
    eraserCloth.position.set(3.35, 1.15, F + 2.15);
    eraserCloth.rotation.y = 0.25;
    g.add(eraserCloth);
    const postWasherR = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    postWasherR.position.set(-2.2, 1.05, F + 3.25);
    g.add(postWasherR);
    // Price chalk stub + spare hitch washer by Rosa’s hitch
    const priceStub = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
    priceStub.position.set(3.05, 1.15, F + 2.55);
    priceStub.rotation.z = 0.4;
    g.add(priceStub);
    const hitchWasherR = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    hitchWasherR.position.set(-1.85, 1.05, F + 2.85);
    g.add(hitchWasherR);
    // Sales ledger stub + spare rail spike by Rosa’s hitch
    const ledgerStub = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
    ledgerStub.position.set(2.85, 1.15, F + 1.95);
    ledgerStub.rotation.y = 0.25;
    g.add(ledgerStub);
    const railSpikeR = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    railSpikeR.position.set(-2.05, 1.05, F + 3.45);
    railSpikeR.rotation.z = 0.4;
    g.add(railSpikeR);
    // Market tag chalk + spare board peg by Rosa’s hitch
    const tagChalkR = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
    tagChalkR.position.set(3.25, 1.15, F + 2.35);
    tagChalkR.rotation.z = 0.4;
    g.add(tagChalkR);
    const boardPegR = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    boardPegR.position.set(-1.65, 1.05, F + 3.05);
    boardPegR.rotation.z = 0.35;
    g.add(boardPegR);
    // Sales clip nub + spare hitch rivet by Rosa’s hitch
    const salesClipR = new THREE.Mesh(beveledBoxGeo(0.08, 0.03, 0.05, 0.01, 2), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    salesClipR.position.set(2.95, 1.15, F + 2.75);
    g.add(salesClipR);
    const hitchRivetR = new THREE.Mesh(new THREE.CylinderGeometry(0.025, 0.025, 0.03, 8), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    hitchRivetR.position.set(-2.15, 1.05, F + 2.65);
    g.add(hitchRivetR);
    // Board grease dab + spare post collar by Rosa’s hitch
    const boardGreaseR = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.05, 8), wb.mat(0x3a3a40, 0.55));
    boardGreaseR.position.set(3.15, 1.15, F + 2.15);
    g.add(boardGreaseR);
    const postCollarR = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    postCollarR.position.set(-1.95, 1.05, F + 3.25);
    g.add(postCollarR);
    // Menu chalk stub + spare rail washer by Rosa’s hitch
    const menuChalkR = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
    menuChalkR.position.set(2.85, 1.15, F + 2.45);
    menuChalkR.rotation.z = 0.4;
    g.add(menuChalkR);
    const railWasherR = new THREE.Mesh(new THREE.TorusGeometry(0.035, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    railWasherR.position.set(-1.65, 1.05, F + 2.95);
    g.add(railWasherR);
    // Napkin fold + stirrup-cup rim by Rosa’s hitch
    const napkinFoldR = new THREE.Mesh(beveledBoxGeo(0.12, 0.025, 0.1, 0.01, 2), wb.mat(0xf4efe4, 0.7));
    napkinFoldR.position.set(3.05, 1.15, F + 1.85);
    napkinFoldR.rotation.y = 0.35;
    g.add(napkinFoldR);
    const stirrupRimR = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    stirrupRimR.position.set(-1.85, 0.55, F + 3.05);
    g.add(stirrupRimR);
    // Sugar cube + coffee bean by Rosa’s hitch
    const sugarCubeR = new THREE.Mesh(beveledBoxGeo(0.05, 0.05, 0.05, 0.005, 2), wb.mat(0xf4efe4, 0.7));
    sugarCubeR.position.set(2.65, 1.15, F + 2.15);
    g.add(sugarCubeR);
    const coffeeBeanR = new THREE.Mesh(new THREE.SphereGeometry(0.03, 8, 6), wb.mat(0x4a3020, 0.85));
    coffeeBeanR.scale.set(1.2, 0.7, 0.9);
    coffeeBeanR.position.set(-1.55, 1.05, F + 3.35);
    g.add(coffeeBeanR);
    // Pastry crumb + tea-bag tag by Rosa’s hitch
    const pastryCrumbR = new THREE.Mesh(new THREE.DodecahedronGeometry(0.035, 0), wb.mat(0xd8a868, 0.75));
    pastryCrumbR.position.set(2.95, 1.15, F + 2.55);
    g.add(pastryCrumbR);
    const teaTagR = new THREE.Mesh(beveledBoxGeo(0.07, 0.015, 0.05, 0.005, 2), wb.mat(0xe8dcc0, 0.7));
    teaTagR.position.set(-1.75, 1.05, F + 2.75);
    teaTagR.rotation.y = 0.4;
    g.add(teaTagR);
    // Jam jar lid + stirrup leather scrap by Rosa’s hitch
    const jamLidR = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.04, 0.02, 10), wb.mat(0xc85060, 0.55));
    jamLidR.position.set(2.75, 1.15, F + 1.95);
    g.add(jamLidR);
    const stirrupLeatherR = new THREE.Mesh(beveledBoxGeo(0.1, 0.025, 0.06, 0.01, 2), wb.mat(0x4a3a30, 0.85));
    stirrupLeatherR.position.set(-1.95, 0.55, F + 3.15);
    stirrupLeatherR.rotation.y = 0.35;
    g.add(stirrupLeatherR);
    // Cinnamon stick + menu clip by Rosa’s hitch
    const cinnamonR = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x8a4a28, 0.85));
    cinnamonR.position.set(3.15, 1.15, F + 2.25);
    cinnamonR.rotation.z = 0.4;
    g.add(cinnamonR);
    const menuClipR = new THREE.Mesh(softRailGeo(0.08, 0.01, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    menuClipR.position.set(-1.65, 1.05, F + 3.25);
    menuClipR.rotation.z = 0.55;
    g.add(menuClipR);
    // Empanada scrap + apron pin by Rosa’s hitch
    const empanadaR = new THREE.Mesh(beveledBoxGeo(0.1, 0.03, 0.07, 0.015, 2), wb.mat(0xd8a060, 0.7));
    empanadaR.position.set(2.45, 1.15, F + 2.55);
    empanadaR.rotation.y = 0.4;
    g.add(empanadaR);
    const apronPinR = new THREE.Mesh(new THREE.CylinderGeometry(0.02, 0.025, 0.05, 8), wb.mat(0xc8a848, 0.4, { metalness: 0.55 }));
    apronPinR.position.set(-2.15, 1.05, F + 2.95);
    g.add(apronPinR);
    // Salsa jar + napkin ring by Rosa’s hitch
    const salsaJarR = new THREE.Mesh(new THREE.CylinderGeometry(0.035, 0.04, 0.06, 8), wb.mat(0xc85040, 0.7));
    salsaJarR.position.set(2.95, 1.15, F + 1.85);
    g.add(salsaJarR);
    const napkinRingR = new THREE.Mesh(new THREE.TorusGeometry(0.03, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    napkinRingR.position.set(-1.85, 1.05, F + 2.75);
    g.add(napkinRingR);
    // Churro scrap + tablecloth fold by Rosa’s hitch
    const churroScrapR = new THREE.Mesh(softRailGeo(0.12, 0.015, 4), wb.mat(0xd8a060, 0.7));
    churroScrapR.position.set(2.55, 1.15, F + 2.15);
    churroScrapR.rotation.z = 0.4;
    g.add(churroScrapR);
    const tableClothR = new THREE.Mesh(beveledBoxGeo(0.1, 0.02, 0.08, 0.01, 2), wb.mat(0xf4efe4, 0.7));
    tableClothR.position.set(-2.05, 0.55, F + 3.05);
    tableClothR.rotation.y = 0.35;
    g.add(tableClothR);
    // Tortilla scrap + sauce lid by Rosa’s hitch
    const tortillaR = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.05, 0.015, 10), wb.mat(0xe8dcc0, 0.7));
    tortillaR.position.set(3.25, 1.15, F + 2.45);
    g.add(tortillaR);
    const sauceLidR = new THREE.Mesh(new THREE.CylinderGeometry(0.035, 0.035, 0.02, 10), wb.mat(0xc85040, 0.7));
    sauceLidR.position.set(-1.55, 1.05, F + 2.85);
    g.add(sauceLidR);
    // Chili pod + napkin band by Rosa’s hitch
    const chiliPodR = new THREE.Mesh(new THREE.ConeGeometry(0.025, 0.08, 8), wb.mat(0xc85040, 0.6));
    chiliPodR.position.set(2.85, 1.12, F + 2.75);
    chiliPodR.rotation.z = 0.7;
    g.add(chiliPodR);
    const napkinBandR = new THREE.Mesh(new THREE.TorusGeometry(0.03, 0.008, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    napkinBandR.position.set(-1.15, 1.05, F + 2.55);
    g.add(napkinBandR);
    // Corn husk + plate rim by Rosa’s hitch
    const cornHuskR = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xd8c848, 0.7));
    cornHuskR.position.set(3.15, 1.12, F + 2.15);
    cornHuskR.rotation.z = 0.45;
    g.add(cornHuskR);
    const plateRimR = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.008, 6, 10), wb.mat(0xe8e0d0, 0.55));
    plateRimR.position.set(-1.45, 1.05, F + 2.25);
    g.add(plateRimR);
  }
  wb.surface("dirt", 7, (px, pz) => {
    const dx = px - x;
    const dz = pz - z;
    const lx = dx * Math.cos(yaw) - dz * Math.sin(yaw);
    const lz = dx * Math.sin(yaw) + dz * Math.cos(yaw);
    return Math.abs(lx) < W / 2 && Math.abs(lz) < F;
  });

  mergeStatic(g, keep);
  const npc = localToWorld(0, CZ - 1.0, frame);
  const browse = localToWorld(0, 1.0, frame);
  return { npc, browse, inside: { x, z, yaw, hw: W / 2 - 0.4, hd: F - 0.2 } };
}

function shopBuilding(
  wb: WorldBuilder,
  x: number,
  z: number,
  yaw: number,
  name: string,
  brand: number,
  accent: number,
  shop: ShopId,
) {
  // Rosa sells horses from a barn — not a store lined with boxes
  if (shop === "horse_market") return horseMarketBarn(wb, x, z, yaw, name, brand);

  const frame = { x, z, rotY: yaw };
  const g = new THREE.Group();
  const y = heightAt(x, z);
  g.position.set(x, y, z);
  g.rotation.y = yaw;
  wb.group.add(g);
  const W = 16;
  const D = 12;
  const H = 5.6;
  const F = D / 2; // front wall plane
  const st = SHOP_STYLE[shop] ?? { wall: 0xf4efe4, tower: 0xf4efe4, panel: 0xdcc9a6, canopy: 0x6b4a32, parapet: 7.7, towerH: 1 };
  const wallMap = st.wallTex === "wood" ? cloneTex(Textures.wood, 4, 2) : st.wallTex === "stone" ? cloneTex(Textures.stone, 4, 2) : undefined;
  const stucco = new THREE.MeshStandardMaterial({ color: st.wall, roughness: 0.9, map: wallMap ?? null });
  const towerMat = wb.mat(st.tower, 0.85);
  const tan = wb.mat(st.panel, 0.9);
  const white = wb.mat(0xfbfaf6, 0.7);
  const stone = new THREE.MeshStandardMaterial({ color: 0xb4a48c, roughness: 0.95, map: cloneTex(Textures.stone, 1, 1) });
  const brown = wb.mat(0x6b4a32, 0.8);
  const soffit = wb.mat(0xe9e0cf, 0.9);
  const terra = wb.mat(0xa4533a, 0.8);
  const alu = wb.mat(0xb9bec4, 0.35, { metalness: 0.7 });
  const brandMat = wb.mat(brand, 0.55);
  const glass = new THREE.MeshStandardMaterial({ color: 0x9cc4d6, roughness: 0.05, metalness: 0.5, transparent: true, opacity: 0.32, depthWrite: false });
  const put = (w: number, h: number, d: number, m: THREE.Material, lx: number, ly: number, lz: number, shadow = true) => {
    const mesh = new THREE.Mesh(new THREE.BoxGeometry(w, h, d), m);
    mesh.position.set(lx, ly, lz);
    mesh.castShadow = shadow;
    mesh.receiveShadow = true;
    g.add(mesh);
    return mesh;
  };
  const collide = (w: number, h: number, d: number, lx: number, ly: number, lz: number) => {
    const p = localToWorld(lx, lz, frame);
    wb.collider(p.x, y + ly, p.z, w / 2, h / 2, d / 2, yaw);
  };

  // shell: walls + pitched terracotta roof (overview town cottages) — flat collider still stops camera
  const inner = wb.mat(0xf6f2ea, 0.85, { emissive: 0x2a2824 });
  put(W, H, 0.3, stucco, 0, H / 2, -F + 0.15);
  collide(W, H, 0.3, 0, H / 2, -F + 0.15);
  for (const s of [-1, 1]) {
    put(0.3, H, D, stucco, s * (W / 2 - 0.15), H / 2, 0);
    collide(0.3, H, D, s * (W / 2 - 0.15), H / 2, 0);
    put(0.02, H - 0.3, D - 0.6, inner, s * (W / 2 - 0.31), (H - 0.3) / 2, 0, false);
  }
  put(W - 0.6, H - 0.3, 0.02, inner, 0, (H - 0.3) / 2, -F + 0.31, false);
  // Invisible roof deck for camera / interior ceiling stop
  put(W + 0.3, 0.3, D + 0.3, wb.mat(0x8c8a86, 0.9), 0, H + 0.15, 0, false);
  collide(W, 0.3, D, 0, H + 0.15, 0);
  const shopRoof = new THREE.MeshStandardMaterial({
    color: 0xa85a38,
    roughness: 0.84,
    map: cloneTex(Textures.shingles, 3.5, 2.2),
    side: THREE.DoubleSide,
  });
  for (const s of [-1, 1] as const) {
    const panel = new THREE.Mesh(beveledBoxGeo(W + 1.1, 0.14, D / 2 + 0.85, 0.03, 2), shopRoof);
    panel.position.set(0, H + 1.05, s * (D / 4 + 0.05));
    panel.rotation.x = s * 0.52;
    panel.castShadow = true;
    g.add(panel);
  }
  // Small brick chimney for European-town silhouette
  const shopChimney = new THREE.Mesh(beveledBoxGeo(0.7, 1.5, 0.7, 0.04, 2), wb.mat(0xb07060, 0.9, { map: Textures.brick }));
  shopChimney.position.set(W * 0.28, H + 2.0, -D * 0.15);
  shopChimney.castShadow = true;
  g.add(shopChimney);

  // interior: polished floor, ceiling with light panels, shelving, island racks, checkout counter
  const IH = H - 0.35;
  put(W - 0.6, 0.06, D - 0.6, wb.mat(0xe6e0d4, 0.35), 0, 0.03, 0, false);
  const ceil = new THREE.Mesh(new THREE.PlaneGeometry(W - 0.6, D - 0.6), wb.mat(0xfbfaf6, 0.9, { emissive: 0x3a3a36 }));
  ceil.rotation.x = Math.PI / 2;
  ceil.position.set(0, IH, 0);
  g.add(ceil);
  for (let a = -1; a <= 1; a++)
    for (let b = -1; b <= 1; b++) {
      const light = new THREE.Mesh(new THREE.PlaneGeometry(1.8, 0.4), new THREE.MeshBasicMaterial({ color: 0xffffff }));
      light.rotation.x = Math.PI / 2;
      light.position.set(a * 4.4, IH - 0.01, b * 3.4);
      g.add(light);
    }
  const shelfMat = wb.mat(0xe8e2d8, 0.6);
  const item = (k: number): THREE.Mesh => {
    switch (shop) {
      case "treat":
        return new THREE.Mesh(new THREE.CylinderGeometry(0.14, 0.14, 0.32, 10), wb.mat([0xd8a858, 0xffe066, 0x9ae0ff, 0xc0ff9a][k % 4]!, 0.25));
      case "tack":
        return new THREE.Mesh(new THREE.TorusGeometry(0.15, 0.04, 6, 14), wb.mat([0x6a3a24, 0x2a2a2a, 0x6a8a5a][k % 3]!, 0.5));
      case "clothes":
        return new THREE.Mesh(beveledBoxGeo(0.4, 0.5, 0.08, 0.02, 2), wb.mat([0xc46848, 0x6ac8d8, 0xffffff, 0x8a9a78][k % 4]!, 0.8));
      case "equipment":
        return new THREE.Mesh(new THREE.CylinderGeometry(0.13, 0.13, 0.38, 10), wb.mat([0x3a7ac8, 0xe85a5a, 0xf0c040][k % 3]!, 0.4, { metalness: 0.3 }));
      case "plant":
        return new THREE.Mesh(new THREE.IcosahedronGeometry(0.2, 1), wb.mat([0x5aaa4a, 0x7ac85a, 0xd8b070][k % 3]!, 0.8));
      default:
        return new THREE.Mesh(beveledBoxGeo(0.3, 0.3, 0.3, 0.03, 2), wb.mat([0xd8b070, 0xc89a58][k % 2]!, 0.9));
    }
  };
  // a shelving run of `len` along local Z (rot 0) or X (rot 1), items on 3 levels facing `face`
  const shelving = (cx: number, cz: number, len: number, alongX: boolean, depth = 0.6, hgt = 2.0) => {
    const w = alongX ? len : depth;
    const d = alongX ? depth : len;
    const base = new THREE.Mesh(beveledBoxGeo(w, 0.1, d, 0.02, 2), shelfMat);
    base.position.set(cx, 0.12, cz);
    g.add(base);
    const back = new THREE.Mesh(beveledBoxGeo(alongX ? len : 0.06, hgt, alongX ? 0.06 : len, 0.02, 2), shelfMat);
    back.position.set(cx, hgt / 2, cz);
    g.add(back);
    for (let lvl = 0; lvl < 3; lvl++) {
      const shelf = new THREE.Mesh(beveledBoxGeo(w, 0.05, d, 0.015, 2), shelfMat);
      shelf.position.set(cx, 0.5 + lvl * 0.6, cz);
      g.add(shelf);
    }
    collide(w, hgt, d, cx, hgt / 2, cz);
    const n = Math.floor(len / 0.55);
    for (let lvl = 0; lvl < 3; lvl++)
      for (let k = 0; k < n; k++) {
        for (const side of [-1, 1]) {
          const m = item(k + lvl);
          const along = -len / 2 + 0.3 + k * 0.55;
          const off = side * depth * 0.28;
          m.position.set(alongX ? cx + along : cx + off, 0.7 + lvl * 0.6, alongX ? cz + off : cz + along);
          g.add(m);
        }
      }
  };
  shelving(-W / 2 + 0.75, -0.8, 8.4, false);
  shelving(W / 2 - 0.75, -0.8, 8.4, false);
  shelving(-3.6, 0.6, 3.6, false, 1.0, 1.5);
  shelving(3.6, 0.6, 3.6, false, 1.0, 1.5);
  shelving(-4.6, -F + 0.75, 4.6, true);
  shelving(4.6, -F + 0.75, 4.6, true);
  // checkout counter with the shopkeeper behind it
  const CZ = -F + 2.6;
  put(4.4, 1.0, 0.8, brandMat, 0, 0.5, CZ);
  put(4.6, 0.06, 0.95, wb.mat(0xfbfaf6, 0.3), 0, 1.03, CZ, false);
  collide(4.4, 1.0, 0.8, 0, 0.5, CZ);
  for (const s of [-1, 1]) {
    put(0.8, 1.0, 1.6, brandMat, s * 2.6, 0.5, CZ - 0.4);
    collide(0.8, 1.0, 1.6, s * 2.6, 0.5, CZ - 0.4);
  }
  put(0.42, 0.28, 0.36, wb.mat(0x2a2a2e, 0.4), 1.3, 1.2, CZ);
  put(0.34, 0.22, 0.03, wb.mat(0x7ad0ff, 0.2, { emissive: 0x2a6080 }), 1.3, 1.45, CZ + 0.1, false);
  // name board on the back wall
  {
    const c = document.createElement("canvas");
    c.width = 512;
    c.height = 128;
    const ctx = c.getContext("2d")!;
    ctx.fillStyle = `#${brand.toString(16).padStart(6, "0")}`;
    ctx.fillRect(0, 0, 512, 128);
    ctx.fillStyle = "#fff";
    ctx.font = "bold 54px Georgia, serif";
    ctx.textAlign = "center";
    ctx.textBaseline = "middle";
    ctx.fillText(name, 256, 66, 490);
    const tex = new THREE.CanvasTexture(c);
    tex.colorSpace = THREE.SRGBColorSpace;
    const board = new THREE.Mesh(new THREE.PlaneGeometry(4.4, 1.1), new THREE.MeshStandardMaterial({ map: tex, roughness: 0.6 }));
    board.position.set(0, 3.4, -F + 0.34);
    g.add(board);
  }
  // window displays just inside the glass
  for (const s of [-1, 1]) {
    put(4.4, 0.35, 0.9, wb.mat(0xffffff, 0.4), s * 4.6, 0.18, F - 0.7);
    collide(4.4, 0.35, 0.9, s * 4.6, 0.18, F - 0.7);
    for (let k = 0; k < 6; k++) {
      const m = item(k);
      m.position.set(s * 4.6 - 1.8 + k * 0.72, 0.58, F - 0.7);
      m.scale.setScalar(1.4);
      g.add(m);
    }
  }
  wb.surface("wood", 7, (px, pz) => {
    const dx = px - x;
    const dz = pz - z;
    const lx = dx * Math.cos(yaw) - dz * Math.sin(yaw);
    const lz = dx * Math.sin(yaw) + dz * Math.cos(yaw);
    return Math.abs(lx) < W / 2 && Math.abs(lz) < F;
  });

  // storefront glazing between the inner towers, sliding doors in the middle
  const GX = 3.45;
  const GH = 3.35;
  const pane = (x0: number, x1: number) => {
    const w = x1 - x0;
    const cx = (x0 + x1) / 2;
    const gp = new THREE.Mesh(new THREE.PlaneGeometry(w, GH - 0.5), glass);
    gp.position.set(cx, 0.5 + (GH - 0.5) / 2, F + 0.02);
    g.add(gp);
    put(w, 0.5, 0.18, brandMat, cx, 0.25, F + 0.04); // colored sill / kick plate
    collide(w, GH, 0.2, cx, GH / 2, F + 0.04);
    put(w + 0.1, 0.07, 0.12, alu, cx, GH, F + 0.06, false);
    const n = Math.max(1, Math.round(w / 1.6));
    for (let k = 0; k <= n; k++) put(0.08, GH, 0.12, alu, x0 + (w * k) / n, GH / 2, F + 0.06, false);
  };
  pane(-GX, -1.25);
  pane(1.25, GX);
  for (let s = -1; s <= 1; s += 2) pane(s > 0 ? 4.85 : -7.0, s > 0 ? 7.0 : -4.85);
  // automatic sliding doors under a transom
  const DH = 2.45;
  const leaves: THREE.Group[] = [];
  for (const s of [-1, 1]) {
    const leaf = new THREE.Group();
    const pane = new THREE.Mesh(new THREE.PlaneGeometry(1.15, DH - 0.1), glass);
    pane.position.y = DH / 2;
    leaf.add(pane);
    for (const [w, h, ly] of [[1.2, 0.08, DH - 0.04], [1.2, 0.12, 0.06]] as [number, number, number][]) {
      const bar = new THREE.Mesh(new THREE.BoxGeometry(w, h, 0.08), alu);
      bar.position.y = ly;
      leaf.add(bar);
    }
    for (const e of [-0.58, 0.58]) {
      const st = new THREE.Mesh(new THREE.BoxGeometry(0.07, DH, 0.08), alu);
      st.position.set(e, DH / 2, 0);
      leaf.add(st);
    }
    const handle = new THREE.Mesh(new THREE.BoxGeometry(0.05, 0.9, 0.06), alu);
    handle.position.set(-s * 0.52, 1.1, 0.05);
    leaf.add(handle);
    leaf.position.set(s * 0.6, 0, F + 0.05);
    g.add(leaf);
    leaves.push(leaf);
  }
  const doorW = localToWorld(0, F, frame);
  let doorOpen = 0;
  wb.updaters.push((_t, dt) => {
    const near = Math.hypot(focus.x - doorW.x, focus.z - doorW.z) < 3.6;
    doorOpen += ((near ? 1 : 0) - doorOpen) * Math.min(1, dt * 5);
    leaves.forEach((l, k) => (l.position.x = (k ? 1 : -1) * (0.6 + doorOpen * 1.1)));
  });
  const transom = new THREE.Mesh(new THREE.PlaneGeometry(2.5, GH - DH), glass);
  transom.position.set(0, (GH + DH) / 2, F + 0.02);
  g.add(transom);
  put(0.1, GH, 0.14, alu, -1.25, GH / 2, F + 0.06, false);
  put(0.1, GH, 0.14, alu, 1.25, GH / 2, F + 0.06, false);
  // door mat
  put(2.6, 0.03, 1.2, wb.mat(0x2e2e30, 0.95), 0, 0.02, F + 0.7, false);

  // wall above the glass up to the canopy, and the tall center parapet
  put(W, H - GH, 0.25, stucco, 0, GH + (H - GH) / 2, F + 0.12);
  const PT = st.parapet; // parapet top
  put(2 * GX + 0.9, PT - H, 0.6, white, 0, H + (PT - H) / 2, F - 0.05);
  put(2 * GX + 1.3, 0.22, 0.85, white, 0, PT + 0.11, F - 0.05);
  put(2 * GX + 1.6, 0.16, 1.0, wb.mat(0xffffff, 0.6), 0, PT + 0.3, F - 0.05);
  put(2 * GX + 0.9, 0.12, 0.7, wb.mat(0xe8e2d6, 0.7), 0, PT - 0.35, F + 0.02, false);
  // side bays: tan panels with a cornice
  for (const s of [-1, 1]) {
    put(3.2, 1.6, 0.3, tan, s * 5.9, H - 0.35, F + 0.16);
    put(3.5, 0.18, 0.55, white, s * 5.9, H + 0.52, F + 0.1);
  }

  // channel-letter sign
  {
    const c = document.createElement("canvas");
    c.width = 1024;
    c.height = 256;
    const ctx = c.getContext("2d")!;
    const col = `#${brand.toString(16).padStart(6, "0")}`;
    let fs = 170;
    do {
      ctx.font = `900 ${fs}px "Arial Black", "Helvetica Neue", Arial, sans-serif`;
      fs -= 6;
    } while (ctx.measureText(name).width > 960 && fs > 40);
    ctx.textAlign = "center";
    ctx.textBaseline = "middle";
    ctx.shadowColor = "rgba(0,0,0,0.35)";
    ctx.shadowBlur = 10;
    ctx.shadowOffsetX = 5;
    ctx.shadowOffsetY = 7;
    ctx.fillStyle = col;
    ctx.fillText(name, 512, 132);
    ctx.shadowColor = "transparent";
    ctx.lineWidth = 3;
    ctx.strokeStyle = "rgba(255,255,255,0.55)";
    ctx.strokeText(name, 512, 132);
    const tex = new THREE.CanvasTexture(c);
    tex.colorSpace = THREE.SRGBColorSpace;
    tex.anisotropy = 4;
    const sign = new THREE.Mesh(
      new THREE.PlaneGeometry(2 * GX + 0.4, (2 * GX + 0.4) / 4),
      new THREE.MeshStandardMaterial({ map: tex, transparent: true, alphaTest: 0.05, roughness: 0.4, emissive: brand, emissiveMap: tex, emissiveIntensity: 0.35 }),
    );
    sign.position.set(0, H + 1.0, F + 0.27);
    g.add(sign);
  }

  // canopy band over the walkway, carried by the towers
  const CD = 2.7; // canopy depth beyond the wall
  const CY = 3.55;
  let canopyMat: THREE.Material = brown;
  if (Array.isArray(st.canopy)) {
    const c = document.createElement("canvas");
    c.width = 256;
    c.height = 8;
    const ctx = c.getContext("2d")!;
    for (let k = 0; k < 16; k++) {
      ctx.fillStyle = `#${st.canopy[k % 2]!.toString(16).padStart(6, "0")}`;
      ctx.fillRect(k * 16, 0, 16, 8);
    }
    const tex = new THREE.CanvasTexture(c);
    tex.colorSpace = THREE.SRGBColorSpace;
    canopyMat = new THREE.MeshStandardMaterial({ map: tex, roughness: 0.7 });
  } else canopyMat = wb.mat(st.canopy, 0.8);
  put(W - 0.4, 0.55, CD, canopyMat, 0, CY + 0.27, F + CD / 2);
  put(W - 0.4, 0.06, CD - 0.05, soffit, 0, CY - 0.02, F + CD / 2, false);
  put(W - 0.4, 0.12, 0.08, terra, 0, CY + 0.15, F + CD + 0.02, false);
  for (let k = -3; k <= 3; k++) {
    const dl = new THREE.Mesh(new THREE.CircleGeometry(0.12, 12), new THREE.MeshBasicMaterial({ color: 0xfff2d0 }));
    dl.rotation.x = Math.PI / 2;
    dl.position.set(k * 2.1, CY - 0.06, F + CD / 2);
    g.add(dl);
  }

  // towers: tall inner pair framing the entrance, shorter outer pair at the corners
  const tower = (tx: number, tw: number, th: number) => {
    const cz = F + CD / 2 - 0.05;
    const td = CD + 0.4;
    put(tw, th, td, towerMat, tx, th / 2, cz);
    put(tw + 0.12, 1.1, td + 0.12, stone, tx, 0.55, cz);
    put(tw + 0.2, 0.1, td + 0.2, wb.mat(0xcfc3ae, 0.8), tx, 1.15, cz, false);
    put(tw + 0.3, 0.22, td + 0.3, white, tx, th + 0.11, cz);
    put(tw + 0.1, 0.16, td + 0.1, white, tx, th + 0.3, cz);
    collide(tw, th, td, tx, th / 2, cz);
    // sconce on the tower face
    const sconce = new THREE.Mesh(new THREE.CylinderGeometry(0.09, 0.13, 0.36, 10), new THREE.MeshStandardMaterial({ color: 0xfff0c8, emissive: 0xffd890, emissiveIntensity: 0.9 }));
    sconce.position.set(tx, 2.55, cz + td / 2 + 0.12);
    g.add(sconce);
    put(0.16, 0.06, 0.2, wb.mat(0x2a2a2a, 0.5), tx, 2.35, cz + td / 2 + 0.06, false);
  };
  tower(-4.15, 1.3, 7.2 * st.towerH);
  tower(4.15, 1.3, 7.2 * st.towerH);
  tower(-7.45, 1.1, 6.3 * st.towerH);
  tower(7.45, 1.1, 6.3 * st.towerH);

  // sidewalk, benches, trash cans, bannered lamp posts
  const SW = 4.6;
  put(W + 3, 0.1, CD + SW - 2.2, wb.mat(0xd9d5cc, 0.95), 0, 0.05, F + (CD + SW - 2.2) / 2, false);
  for (const s of [-1, 1]) {
    const bp = localToWorld(s * 5.8, F + CD + 1.0, frame);
    bench(wb, bp.x, bp.z, yaw);
    const can = put(0.55, 0.85, 0.55, wb.mat(0x3a3f44, 0.5, { metalness: 0.4 }), s * 2.6, 0.43, F + CD + 0.9);
    void can;
    collide(0.55, 0.85, 0.55, s * 2.6, 0.43, F + CD + 0.9);
    // Litter poke stick + spare can lid by the shopfront trash
    {
      const poke = new THREE.Mesh(softRailGeo(0.55, 0.015, 6), wb.mat(0x6a4a32, 0.85));
      poke.position.set(s * 2.9, 0.35, F + CD + 1.15);
      poke.rotation.z = 0.45;
      g.add(poke);
      const lid = new THREE.Mesh(new THREE.CylinderGeometry(0.22, 0.22, 0.04, 12), wb.mat(0x3a3f44, 0.5, { metalness: 0.4 }));
      lid.position.set(s * 2.25, 0.08, F + CD + 1.2);
      g.add(lid);
      // Sweep dustpan + spare bag twist by the shopfront trash
      const dustpan = new THREE.Mesh(beveledBoxGeo(0.22, 0.04, 0.18, 0.015, 2), wb.mat(0x8a9088, 0.45, { metalness: 0.35 }));
      dustpan.position.set(s * 3.15, 0.08, F + CD + 1.25);
      dustpan.rotation.y = 0.3 * s;
      g.add(dustpan);
      const bagTwist = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8b070, 0.75));
      bagTwist.position.set(s * 2.45, 0.1, F + CD + 1.45);
      bagTwist.rotation.z = 0.4;
      g.add(bagTwist);
      // Soap bar scrap + spare broom ferrule by the shopfront trash
      const soapScrap = new THREE.Mesh(beveledBoxGeo(0.1, 0.04, 0.07, 0.01, 2), wb.mat(0xf4efe4, 0.65));
      soapScrap.position.set(s * 2.75, 0.08, F + CD + 1.55);
      g.add(soapScrap);
      const broomFerrule = new THREE.Mesh(new THREE.CylinderGeometry(0.03, 0.03, 0.06, 8), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      broomFerrule.position.set(s * 3.35, 0.1, F + CD + 1.15);
      g.add(broomFerrule);
      // Sweep grit tin + spare bin hinge by the shopfront trash
      const gritTin = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.07, 10), wb.mat(0xc8b070, 0.75));
      gritTin.position.set(s * 2.95, 0.08, F + CD + 1.85);
      g.add(gritTin);
      const binHinge = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
      binHinge.position.set(s * 3.55, 0.35, F + CD + 1.25);
      binHinge.rotation.z = 0.35;
      g.add(binHinge);
      // Can liner clip + spare curb chalk by the shopfront trash
      const linerClip = new THREE.Mesh(beveledBoxGeo(0.08, 0.03, 0.05, 0.01, 2), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
      linerClip.position.set(s * 2.55, 0.55, F + CD + 0.95);
      g.add(linerClip);
      const curbChalk = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
      curbChalk.position.set(s * 3.25, 0.08, F + CD + 1.65);
      curbChalk.rotation.z = 0.4;
      g.add(curbChalk);
    }
    const lp = localToWorld(s * 8.6, F + CD + 1.4, frame);
    lampPost(wb, lp.x, lp.z);
    const banner = new THREE.Mesh(new THREE.PlaneGeometry(0.55, 1.0), wb.mat(brand, 0.7, { side: THREE.DoubleSide }));
    banner.position.set(s * 8.6 + s * 0.33, 2.35, F + CD + 1.4);
    banner.rotation.y = Math.PI / 2;
    g.add(banner);
    put(0.04, 0.04, 0.7, alu, s * 8.6 + s * 0.33, 2.87, F + CD + 1.4, false);
  }
  wb.surface("stone", 6, (px, pz) => {
    const dx = px - x;
    const dz = pz - z;
    const lx = dx * Math.cos(yaw) - dz * Math.sin(yaw);
    const lz = dx * Math.sin(yaw) + dz * Math.cos(yaw);
    return Math.abs(lx) < W / 2 + 1.5 && lz > F && lz < F + CD + SW - 2.2;
  });
  // planters flanking the entrance
  for (const s of [-1, 1]) {
    put(0.7, 0.55, 0.7, wb.mat(accent, 0.6), s * 5.9, 0.28, F + 1.0);
    const bush = new THREE.Mesh(new THREE.IcosahedronGeometry(0.42, 1), wb.mat(0x5aaa4a, 0.85));
    bush.position.set(s * 5.9, 0.85, F + 1.0);
    bush.castShadow = true;
    g.add(bush);
    // Hand trowel + spare bloom stake by each entrance planter
    const trowel = new THREE.Mesh(softRailGeo(0.28, 0.015, 6), wb.mat(0x6a4a32, 0.85));
    trowel.position.set(s * 6.25, 0.12, F + 1.35);
    trowel.rotation.z = 0.4;
    g.add(trowel);
    const stake = new THREE.Mesh(softRailGeo(0.32, 0.012, 4), wb.mat(0xf0ebe2, 0.55));
    stake.position.set(s * 5.55, 0.25, F + 1.4);
    stake.rotation.z = 0.15;
    g.add(stake);
    // Watering spike + spare pot rim by each entrance planter
    const waterSpike = new THREE.Mesh(softRailGeo(0.22, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.4 }));
    waterSpike.position.set(s * 6.35, 0.15, F + 0.75);
    waterSpike.rotation.z = 0.35;
    g.add(waterSpike);
    const potRim = new THREE.Mesh(new THREE.TorusGeometry(0.08, 0.012, 6, 12), wb.mat(0xa85038, 0.75));
    potRim.rotation.x = Math.PI / 2;
    potRim.position.set(s * 5.45, 0.1, F + 0.7);
    g.add(potRim);
  }

  // corral behind Juan's breeding barn (Rosa's market barn builds its own paddock)
  if (shop === "breeder") {
    const a = localToWorld(-W / 2 - 1, -F - 9, frame);
    const b = localToWorld(W / 2 + 1, -F - 9, frame);
    const c2 = localToWorld(W / 2 + 1, -F - 0.2, frame);
    const d2 = localToWorld(-W / 2 - 1, -F - 0.2, frame);
    wb.fence(a.x, a.z, b.x, b.z);
    wb.fence(b.x, b.z, c2.x, c2.z);
    wb.fence(d2.x, d2.z, a.x, a.z);
  }
  mergeStatic(g, new Set());
  const npc = localToWorld(0, CZ - 1.1, frame);
  const browse = localToWorld(0, 0.9, frame);
  return { npc, browse, inside: { x, z, yaw, hw: W / 2 - 0.3, hd: F - 0.1 } };
}

function cottage(wb: WorldBuilder, x: number, z: number, yaw: number, color: number) {
  const y = heightAt(x, z);
  const g = new THREE.Group();
  g.position.set(x, y, z);
  g.rotation.y = yaw;
  wb.group.add(g);
  const walls = new THREE.MeshStandardMaterial({ color, roughness: 0.82, map: cloneTex(Textures.siding, 2, 1.2) });
  // Stone plinth so cottages read grounded like overview town homes
  const plinth = new THREE.Mesh(beveledBoxGeo(6.2, 0.45, 5.2, 0.06, 2), wb.mat(0xb0a898, 0.92, { map: Textures.stone }));
  plinth.position.y = 0.22;
  plinth.castShadow = true;
  plinth.receiveShadow = true;
  g.add(plinth);
  const body = new THREE.Mesh(beveledBoxGeo(6, 3, 5, 0.1, 3), walls);
  body.position.y = 1.7;
  body.castShadow = true;
  body.receiveShadow = true;
  g.add(body);
  wb.collider(x, y + 1.7, z, 3, 1.7, 2.5, yaw);
  // Soft yard collar so cottages sit in meadow, not a hard cutout — denser toward world-map-render
  wb.groundDisc(x, z, 3452347.5, new THREE.MeshStandardMaterial({ color: 0xd8b878, roughness: 0.98, map: cloneTex(Textures.dirt, 1.2, 1.2) }), 0.045, 20714068);
  // Edge grass flecks around cottage yards
  {
    const fleck = wb.mat(0x5a8a48, 0.9);
    for (let k = 0; k < 13809364; k++) {
      const a = (k / 13809364) * Math.PI * 2;
      const gx = x + Math.cos(a) * (34.8 + (k % 4) * 4.5);
      const gz = z + Math.sin(a) * (34.8 + (k % 4) * 4.5);
      const tuft = new THREE.Mesh(new THREE.SphereGeometry(0.26 + (k % 3) * 0.07, 8, 6), fleck);
      tuft.scale.set(1.2, 0.4, 1.1);
      tuft.position.set(gx, heightAt(gx, gz) + 0.1, gz);
      wb.group.add(tuft);
    }
  }
  const roofMat = new THREE.MeshStandardMaterial({ color: 0xa85a38, roughness: 0.82, map: cloneTex(Textures.shingles, 2, 1.5), side: THREE.DoubleSide });
  for (const s of [-1, 1]) {
    const r = new THREE.Mesh(beveledBoxGeo(6.6, 0.14, 3.3, 0.03, 2), roofMat);
    r.position.set(0, 3.95, s * 1.35);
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
    gm.position.set(s * 3 - 0.05, 3.2, 0);
    g.add(gm);
  }
  // Front stoop
  const stoop = new THREE.Mesh(beveledBoxGeo(1.6, 0.18, 0.9, 0.03, 2), wb.mat(0xc8c0b0, 0.9, { map: Textures.stone }));
  stoop.position.set(0, 0.35, 2.95);
  stoop.castShadow = true;
  g.add(stoop);
  const doorFrame = new THREE.Mesh(beveledBoxGeo(1.2, 2.15, 0.1, 0.03, 2), wb.mat(0xf0ebe2, 0.55));
  doorFrame.position.set(0, 1.25, 2.48);
  g.add(doorFrame);
  const door = new THREE.Mesh(beveledBoxGeo(0.95, 1.95, 0.08, 0.025, 2), wb.mat(0x6a4a32, 0.7, { map: Textures.wood }));
  door.position.set(0, 1.2, 2.54);
  g.add(door);
  const knob = new THREE.Mesh(new THREE.SphereGeometry(0.04, 8, 6), wb.mat(0xd8b860, 0.3, { metalness: 0.8 }));
  knob.position.set(0.35, 1.15, 2.6);
  g.add(knob);
  for (const sx of [-1.8, 1.8]) {
    const w = new THREE.Mesh(beveledBoxGeo(1.0, 1.0, 0.06, 0.02, 2), wb.mat(0xbfe0f0, 0.15, { metalness: 0.3 }));
    w.position.set(sx, 1.9, 2.51);
    g.add(w);
    // Sage shutters — ranch neutral
    const shutterL = new THREE.Mesh(beveledBoxGeo(0.35, 1.0, 0.05, 0.015, 2), wb.mat(0x6a8a68, 0.7));
    shutterL.position.set(sx - 0.7, 1.9, 2.52);
    g.add(shutterL);
    const shutterR = shutterL.clone();
    shutterR.position.x = sx + 0.7;
    g.add(shutterR);
    // Window box + cream/gold blooms
    const box = new THREE.Mesh(beveledBoxGeo(1.15, 0.22, 0.35, 0.03, 2), wb.mat(0x8a6a48, 0.85, { map: Textures.wood }));
    box.position.set(sx, 1.25, 2.72);
    g.add(box);
    for (let k = 0; k < 3; k++) {
      const bloom = new THREE.Mesh(new THREE.SphereGeometry(0.1, 8, 6), wb.mat([0xe8dcc0, 0xd8b858, 0xc46848][k]!, 0.55));
      bloom.position.set(sx - 0.3 + k * 0.3, 1.42, 2.72);
      g.add(bloom);
    }
  }
  const chimney = new THREE.Mesh(beveledBoxGeo(0.6, 1.6, 0.6, 0.04, 2), wb.mat(0xb07060, 0.9, { map: Textures.brick }));
  chimney.position.set(1.8, 4.4, -0.8);
  g.add(chimney);
  // Chimney crown + soft smoke puff (overview cottage flecks)
  const crown = new THREE.Mesh(beveledBoxGeo(0.78, 0.12, 0.78, 0.03, 2), wb.mat(0x9a6050, 0.9, { map: Textures.brick }));
  crown.position.set(1.8, 5.25, -0.8);
  g.add(crown);
  const smoke = new THREE.Mesh(
    new THREE.SphereGeometry(0.22, 8, 6),
    new THREE.MeshStandardMaterial({ color: 0xf0f0f0, transparent: true, opacity: 0.35, depthWrite: false }),
  );
  smoke.position.set(1.8, 5.7, -0.8);
  smoke.scale.set(1.2, 0.7, 1.1);
  g.add(smoke);
  // Soft porch overhang over the stoop
  {
    const porch = new THREE.Mesh(beveledBoxGeo(2.2, 0.1, 1.1, 0.03, 2), roofMat);
    porch.position.set(0, 2.85, 3.1);
    porch.rotation.x = -0.12;
    porch.castShadow = true;
    g.add(porch);
    for (const sx of [-0.85, 0.85]) {
      const post = new THREE.Mesh(taperedPostGeo(2.4, 0.045, 0.06, 8), wb.mat(0xf0ebe2, 0.55));
      post.position.set(sx, 1.4, 3.35);
      g.add(post);
    }
  }
  // Side planters — denser cottage greenery toward world-map-render
  for (const [sx, sz] of [[-1, 1.2], [1, 1.2], [-1, -1.0], [1, -1.0], [-1, 2.4], [1, 2.4]] as [number, number][]) {
    const pot = new THREE.Mesh(new THREE.CylinderGeometry(0.28, 0.32, 0.4, 10), wb.mat(0xa87858, 0.85));
    pot.position.set(sx * 3.4, 0.35, sz);
    g.add(pot);
    const bush = new THREE.Mesh(new THREE.SphereGeometry(0.38, 10, 8), wb.mat(0x5aaa4a, 0.88, { map: Textures.leaf }));
    bush.scale.y = 0.7;
    bush.position.set(sx * 3.4, 0.75, sz);
    bush.castShadow = true;
    g.add(bush);
  }
  // Side-yard clothesline
  {
    const y0 = 1.55;
    for (const sx of [-2.2, 2.2]) {
      const post = new THREE.Mesh(taperedPostGeo(1.8, 0.04, 0.06, 8), wb.mat(0x6a4a32, 0.9, { map: Textures.wood }));
      post.position.set(sx, y0, -2.6);
      g.add(post);
    }
    const line = new THREE.Mesh(softRailGeo(4.4, 0.015, 6), wb.mat(0xd8d0c4, 0.5));
    line.position.set(0, y0 + 0.85, -2.6);
    g.add(line);
    for (let k = 0; k < 3; k++) {
      const sheet = new THREE.Mesh(beveledBoxGeo(0.55, 0.7, 0.04, 0.01, 2), wb.mat([0xf0ebe2, 0xe8dcc0, 0xd0dce8][k]!, 0.7));
      sheet.position.set(-1.2 + k * 1.1, y0 + 0.45, -2.6);
      sheet.rotation.x = 0.08;
      g.add(sheet);
    }
  }
  // Side woodpile + milk crate
  {
    for (let k = 0; k < 4; k++) {
      const log = new THREE.Mesh(new THREE.CylinderGeometry(0.1, 0.12, 1.1, 8), wb.mat(0x6a4a32, 0.9, { map: Textures.wood }));
      log.rotation.z = Math.PI / 2;
      log.position.set(3.6, 0.14 + Math.floor(k / 2) * 0.2, -0.4 + (k % 2) * 0.28);
      log.castShadow = true;
      g.add(log);
    }
    const crate = new THREE.Mesh(beveledBoxGeo(0.45, 0.35, 0.4, 0.03, 2), wb.mat(0x8a6a48, 0.85, { map: Textures.wood }));
    crate.position.set(-3.5, 0.22, 2.2);
    crate.castShadow = true;
    g.add(crate);
    const bottle = new THREE.Mesh(new THREE.CylinderGeometry(0.06, 0.07, 0.22, 10), wb.mat(0xf4efe4, 0.45));
    bottle.position.set(-3.5, 0.5, 2.2);
    g.add(bottle);
    // Yard broom propped by the milk crate
    const broom = new THREE.Mesh(softRailGeo(1.2, 0.025, 6), wb.mat(0x6a4a32, 0.85));
    broom.position.set(-3.05, 0.65, 2.45);
    broom.rotation.z = 0.35;
    g.add(broom);
    const bristles = new THREE.Mesh(beveledBoxGeo(0.18, 0.25, 0.12, 0.02, 2), wb.mat(0xc4a878, 0.75));
    bristles.position.set(-3.2, 0.2, 2.45);
    g.add(bristles);
    // Doormat + mail parcel by the cottage stoop crate
    const mat = new THREE.Mesh(beveledBoxGeo(0.7, 0.03, 0.4, 0.01, 2), wb.mat(0x6a5040, 0.85));
    mat.position.set(-2.6, 0.04, 2.85);
    g.add(mat);
    const parcel = new THREE.Mesh(beveledBoxGeo(0.22, 0.12, 0.18, 0.02, 2), wb.mat(0xc8b070, 0.8));
    parcel.position.set(-3.15, 0.45, 2.05);
    parcel.rotation.y = 0.25;
    g.add(parcel);
    // Spare house key + welcome chalk stub by the cottage stoop
    const houseKey = new THREE.Mesh(softRailGeo(0.12, 0.01, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    houseKey.position.set(-2.85, 0.48, 2.25);
    houseKey.rotation.z = 0.35;
    g.add(houseKey);
    const welcomeStub = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
    welcomeStub.position.set(-2.4, 0.08, 2.95);
    welcomeStub.rotation.z = 0.5;
    g.add(welcomeStub);
    // Milk bottle + spare stoop brush by the cottage crate
    const milk = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.18, 10), wb.mat(0xf4efe4, 0.45));
    milk.position.set(-3.35, 0.45, 2.25);
    g.add(milk);
    const stoopBrush = new THREE.Mesh(softRailGeo(0.28, 0.02, 6), wb.mat(0x6a4a32, 0.85));
    stoopBrush.position.set(-2.55, 0.12, 3.15);
    stoopBrush.rotation.z = 0.35;
    g.add(stoopBrush);
    // Herb pot + spare latch hook by the cottage stoop
    const herbPot = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.1, 0.12, 10), wb.mat(0xa85a38, 0.75));
    herbPot.position.set(-3.55, 0.12, 2.75);
    g.add(herbPot);
    const latchHook = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10, Math.PI * 1.3), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    latchHook.position.set(-2.7, 0.55, 2.15);
    latchHook.rotation.z = 0.4;
    g.add(latchHook);
    // Boot scrape grit + spare stoop peg by the cottage crate
    const scrapeGrit = new THREE.Mesh(beveledBoxGeo(0.16, 0.04, 0.12, 0.01, 2), wb.mat(0xc8b070, 0.75));
    scrapeGrit.position.set(-3.15, 0.08, 3.25);
    scrapeGrit.rotation.y = 0.25;
    g.add(scrapeGrit);
    const stoopPeg = new THREE.Mesh(softRailGeo(0.12, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    stoopPeg.position.set(-2.45, 0.35, 2.55);
    stoopPeg.rotation.z = 0.4;
    g.add(stoopPeg);
    // Window putty tin + spare shutter pin by the cottage stoop
    const puttyTin = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.06, 0.07, 10), wb.mat(0xf4efe4, 0.65));
    puttyTin.position.set(-3.45, 0.1, 3.05);
    g.add(puttyTin);
    const shutterPin = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    shutterPin.position.set(-2.65, 0.55, 2.45);
    shutterPin.rotation.z = 0.4;
    g.add(shutterPin);
    // Stoop milk crate lid + spare door hinge pin by the cottage
    const crateLid = new THREE.Mesh(beveledBoxGeo(0.2, 0.03, 0.16, 0.01, 2), wb.mat(0x6a4a32, 0.85));
    crateLid.position.set(-3.25, 0.55, 2.15);
    crateLid.rotation.y = 0.2;
    g.add(crateLid);
    const doorHingePin = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    doorHingePin.position.set(-2.85, 0.55, 2.65);
    doorHingePin.rotation.z = 0.35;
    g.add(doorHingePin);
    // Welcome mat edge tack + spare stoop nail by the cottage
    const matTack = new THREE.Mesh(softRailGeo(0.08, 0.01, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    matTack.position.set(-2.55, 0.08, 2.85);
    matTack.rotation.z = 0.5;
    g.add(matTack);
    const stoopNail = new THREE.Mesh(softRailGeo(0.08, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    stoopNail.position.set(-3.05, 0.35, 2.35);
    stoopNail.rotation.z = 0.4;
    g.add(stoopNail);
    // Parcel string stub + spare stoop washer by the cottage
    const parcelString = new THREE.Mesh(softRailGeo(0.12, 0.01, 4), wb.mat(0xc8b070, 0.75));
    parcelString.position.set(-3.25, 0.48, 2.35);
    parcelString.rotation.z = 0.4;
    g.add(parcelString);
    const stoopWasher = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    stoopWasher.position.set(-2.75, 0.55, 2.75);
    g.add(stoopWasher);
    // Stoop broom stub + spare latch washer by the cottage
    const broomStub = new THREE.Mesh(softRailGeo(0.16, 0.015, 4), wb.mat(0x6a4a32, 0.85));
    broomStub.position.set(-3.45, 0.12, 2.85);
    broomStub.rotation.z = 0.4;
    g.add(broomStub);
    const latchWasherC = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    latchWasherC.position.set(-2.55, 0.55, 2.45);
    g.add(latchWasherC);
    // Stoop soap nub + spare door peg by the cottage
    const soapNubC = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.05, 10), wb.mat(0xf4efe4, 0.65));
    soapNubC.position.set(-3.15, 0.1, 3.15);
    g.add(soapNubC);
    const doorPegC = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    doorPegC.position.set(-2.85, 0.55, 2.25);
    doorPegC.rotation.z = 0.4;
    g.add(doorPegC);
    // Stoop chalk nub + spare shutter washer by the cottage
    const stoopChalkC = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0xf4efe4, 0.7));
    stoopChalkC.position.set(-3.35, 0.1, 2.65);
    stoopChalkC.rotation.z = 0.4;
    g.add(stoopChalkC);
    const shutterWasherC = new THREE.Mesh(new THREE.TorusGeometry(0.04, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.45 }));
    shutterWasherC.position.set(-2.65, 0.55, 2.85);
    g.add(shutterWasherC);
    // Stoop grease dab + spare door washer by the cottage
    const stoopGreaseC = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.05, 0.05, 8), wb.mat(0x3a3a40, 0.55));
    stoopGreaseC.position.set(-3.05, 0.1, 2.95);
    g.add(stoopGreaseC);
    const doorWasherC = new THREE.Mesh(new THREE.TorusGeometry(0.035, 0.01, 6, 10), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    doorWasherC.position.set(-2.95, 0.55, 2.55);
    g.add(doorWasherC);
    // Stoop polish cloth + spare latch peg by the cottage
    const stoopPolishC = new THREE.Mesh(beveledBoxGeo(0.12, 0.03, 0.1, 0.01, 2), wb.mat(0xe8dcc0, 0.7));
    stoopPolishC.position.set(-3.25, 0.1, 2.45);
    stoopPolishC.rotation.y = 0.25;
    g.add(stoopPolishC);
    const latchPegC = new THREE.Mesh(softRailGeo(0.1, 0.012, 4), wb.mat(0x6a4a32, 0.85));
    latchPegC.position.set(-2.75, 0.55, 2.65);
    latchPegC.rotation.z = 0.4;
    g.add(latchPegC);
    // Door wedge + flowerpot shard by the cottage
    const doorWedgeC = new THREE.Mesh(beveledBoxGeo(0.1, 0.04, 0.06, 0.01, 2), wb.mat(0x8a6a48, 0.85));
    doorWedgeC.position.set(-3.05, 0.1, 2.75);
    doorWedgeC.rotation.y = 0.5;
    g.add(doorWedgeC);
    const potShardC = new THREE.Mesh(new THREE.SphereGeometry(0.05, 8, 6, 0, Math.PI * 1.2, 0, Math.PI / 2), wb.mat(0xa85a38, 0.7));
    potShardC.scale.set(1, 0.45, 0.9);
    potShardC.position.set(-2.85, 0.08, 2.35);
    g.add(potShardC);
    // Doormat fringe + window latch pin by the cottage
    const matFringeC = new THREE.Mesh(beveledBoxGeo(0.14, 0.02, 0.08, 0.005, 2), wb.mat(0x6a5a48, 0.9));
    matFringeC.position.set(-3.15, 0.08, 2.55);
    matFringeC.rotation.y = 0.2;
    g.add(matFringeC);
    const latchPinC = new THREE.Mesh(softRailGeo(0.08, 0.01, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    latchPinC.position.set(-2.65, 0.55, 2.45);
    latchPinC.rotation.z = 0.5;
    g.add(latchPinC);
    // Chimney soot scrap + milk bottle cap by the cottage
    const sootScrapC = new THREE.Mesh(beveledBoxGeo(0.08, 0.02, 0.06, 0.005, 2), wb.mat(0x3a3a40, 0.85));
    sootScrapC.position.set(-2.95, 0.1, 2.25);
    sootScrapC.rotation.y = 0.4;
    g.add(sootScrapC);
    const milkCapC = new THREE.Mesh(new THREE.CylinderGeometry(0.035, 0.035, 0.02, 10), wb.mat(0xf4efe4, 0.7));
    milkCapC.position.set(-3.25, 0.1, 2.85);
    g.add(milkCapC);
    // Window putty dab + porch nail by the cottage
    const puttyDabC = new THREE.Mesh(new THREE.SphereGeometry(0.035, 8, 6), wb.mat(0xe8dcc0, 0.75));
    puttyDabC.position.set(-2.75, 0.55, 2.55);
    g.add(puttyDabC);
    const porchNailC = new THREE.Mesh(softRailGeo(0.08, 0.01, 4), wb.mat(0x8a9088, 0.4, { metalness: 0.55 }));
    porchNailC.position.set(-3.15, 0.1, 2.65);
    porchNailC.rotation.z = 0.7;
    g.add(porchNailC);
    // Garden glove finger + shutter hinge by the cottage
    const gloveFingerC = new THREE.Mesh(beveledBoxGeo(0.08, 0.03, 0.05, 0.01, 2), wb.mat(0x6a5a48, 0.85));
    gloveFingerC.position.set(-3.05, 0.1, 2.35);
    gloveFingerC.rotation.y = 0.4;
    g.add(gloveFingerC);
    const shutterHingeC = new THREE.Mesh(softRailGeo(0.08, 0.012, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.5 }));
    shutterHingeC.position.set(-2.85, 0.55, 2.75);
    shutterHingeC.rotation.z = 0.45;
    g.add(shutterHingeC);
    // Watering-rose tip + latch key by the cottage
    const roseTipC = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.03, 0.04, 10), wb.mat(0x3a9a5a, 0.45, { metalness: 0.4 }));
    roseTipC.position.set(-3.35, 0.1, 2.65);
    g.add(roseTipC);
    const latchKeyC = new THREE.Mesh(softRailGeo(0.08, 0.01, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.55 }));
    latchKeyC.position.set(-2.55, 0.55, 2.45);
    latchKeyC.rotation.z = 0.5;
    g.add(latchKeyC);
    // Seed packet + door knocker by the cottage
    const seedPacketC = new THREE.Mesh(beveledBoxGeo(0.09, 0.02, 0.07, 0.005, 2), wb.mat(0xe8dcc0, 0.7));
    seedPacketC.position.set(-3.15, 0.1, 2.95);
    seedPacketC.rotation.y = 0.35;
    g.add(seedPacketC);
    const doorKnockC = new THREE.Mesh(new THREE.TorusGeometry(0.03, 0.01, 6, 10), wb.mat(0xc8a848, 0.4, { metalness: 0.55 }));
    doorKnockC.position.set(-2.75, 0.55, 2.25);
    g.add(doorKnockC);
    // Herb bundle + window latch by the cottage
    const herbBundleC = new THREE.Mesh(softRailGeo(0.1, 0.015, 4), wb.mat(0x4a7850, 0.85));
    herbBundleC.position.set(-2.95, 0.1, 2.15);
    herbBundleC.rotation.z = 0.4;
    g.add(herbBundleC);
    const windowLatchC = new THREE.Mesh(softRailGeo(0.08, 0.01, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.55 }));
    windowLatchC.position.set(-3.25, 0.55, 2.85);
    windowLatchC.rotation.z = 0.5;
    g.add(windowLatchC);
    // Flower pot chip + porch hook by the cottage
    const flowerPotC = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.045, 0.06, 8), wb.mat(0xa85a38, 0.75));
    flowerPotC.position.set(-2.65, 0.1, 2.55);
    g.add(flowerPotC);
    const porchHookC = new THREE.Mesh(new THREE.TorusGeometry(0.03, 0.01, 6, 10, Math.PI * 1.2), wb.mat(0xc8a848, 0.4, { metalness: 0.55 }));
    porchHookC.position.set(-3.05, 0.55, 2.35);
    g.add(porchHookC);
    // Rain barrel chip + door stop by the cottage
    const rainBarrelC = new THREE.Mesh(new THREE.CylinderGeometry(0.045, 0.05, 0.06, 8), wb.mat(0x6a7080, 0.7));
    rainBarrelC.position.set(-3.35, 0.1, 2.45);
    g.add(rainBarrelC);
    const doorStopC = new THREE.Mesh(beveledBoxGeo(0.09, 0.03, 0.06, 0.01, 2), wb.mat(0x8a6a48, 0.85));
    doorStopC.position.set(-2.85, 0.55, 2.65);
    doorStopC.rotation.y = 0.35;
    g.add(doorStopC);
    // Sash latch + herb pot by the cottage
    const sashLatchC = new THREE.Mesh(beveledBoxGeo(0.08, 0.025, 0.04, 0.01, 2), wb.mat(0x8a9088, 0.4, { metalness: 0.5 }));
    sashLatchC.position.set(-3.05, 0.55, 2.25);
    sashLatchC.rotation.y = -0.3;
    g.add(sashLatchC);
    const herbPotC = new THREE.Mesh(new THREE.CylinderGeometry(0.04, 0.045, 0.06, 8), wb.mat(0x8a6a48, 0.8));
    herbPotC.position.set(-2.55, 0.1, 2.85);
    g.add(herbPotC);
    // Stoop mat + porch key by the cottage
    const stoopMatC = new THREE.Mesh(beveledBoxGeo(0.12, 0.015, 0.08, 0.005, 2), wb.mat(0x6a4a32, 0.85));
    stoopMatC.position.set(-3.25, 0.08, 2.65);
    stoopMatC.rotation.y = 0.25;
    g.add(stoopMatC);
    const porchKeyC = new THREE.Mesh(softRailGeo(0.08, 0.01, 4), wb.mat(0xc8a848, 0.4, { metalness: 0.55 }));
    porchKeyC.position.set(-2.75, 0.55, 2.35);
    porchKeyC.rotation.z = 0.5;
    g.add(porchKeyC);
  }
}

/** Little green watering can (also held in the hand while watering) */
export function wateringCanMesh(): THREE.Group {
  const g = new THREE.Group();
  const mat = new THREE.MeshStandardMaterial({ color: 0x3a9a5a, roughness: 0.4, metalness: 0.4 });
  const body = new THREE.Mesh(new THREE.CylinderGeometry(0.13, 0.15, 0.26, 14), mat);
  body.position.y = 0.13;
  g.add(body);
  const spout = new THREE.Mesh(new THREE.CylinderGeometry(0.02, 0.03, 0.32, 8), mat);
  spout.position.set(0.2, 0.2, 0);
  spout.rotation.z = -0.9;
  g.add(spout);
  const rose = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.03, 0.04, 10), mat);
  rose.position.set(0.33, 0.3, 0);
  rose.rotation.z = -0.9;
  g.add(rose);
  const handle = new THREE.Mesh(new THREE.TorusGeometry(0.09, 0.015, 6, 14, Math.PI), mat);
  handle.position.set(0, 0.27, 0);
  g.add(handle);
  return g;
}
