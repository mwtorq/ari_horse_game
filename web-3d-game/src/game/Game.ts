import * as THREE from "three";
import { RoomEnvironment } from "three/examples/jsm/environments/RoomEnvironment.js";
import type { GameAudio, Locale } from "./audio.ts";
import { Avatar, dressFromLook, type AvatarMode } from "./avatar.ts";
import { HorseModel, type DressageMove, type HorseGait, type Lead } from "./horseModel.ts";
import type { ActionCmd, Input } from "./input.ts";
import { Menus } from "./menus.ts";
import { Physics, type Mover } from "./physics.ts";
import { ShowRun, showRewards } from "./showRuntime.ts";
import { OUTFIT_SLOTS, type PlayerLook } from "./systems/appearance.ts";
import { brushHorse, careGaitCap, feedHorse, firstEmptyStall, speedFactor, turnFactor, washHorse, waterHorse, wildTemperLabel, wildTrustScale, type FoodKind } from "./systems/horses.ts";
import { HAND_LOOKS, npcById, npcDress } from "./systems/npcs.ts";
import {
  absMinutes,
  activeHorse,
  addCoins,
  addItem,
  addXp,
  buffActive,
  bump,
  invQty,
  markExplored,
  newDay,
  ownedHorses,
  plotStage,
  recordShowScore,
  savePlayer,
  takeItem,
  tickWorld,
  tickPerson,
  restPerson,
  bumpStrength,
  wildHorses,
  seasonLabel,
  seasonOf,
  xpForLevel,
  type PlayerState,
} from "./systems/playerState.ts";
import { MAIN_QUESTS, SIDE_QUESTS, questProgressText } from "./systems/quests.ts";
import { CROP_COLOR, itemById, standPrice } from "./systems/shops.ts";
import type { CounterKey, HorseRecord } from "./systems/types.ts";
import { TrailFx } from "./particles.ts";
import type { UI } from "./ui.ts";
import { focus, type Interactable } from "./world/builders.ts";
import { knockRails, tickFenceRails, type JumpCourse } from "./world/courses.ts";
import { FAST_TRAVEL, L, REGIONS, WILDS, WORLD_HALF } from "./world/layout.ts";
import { heightAt, isWater, waterDepth } from "./world/terrain.ts";
import { buildWorld, DEBRIS_SPOTS, type Courses, type World } from "./world/world.ts";
import { grassHeightUniform } from "./world/nature.ts";

const GAITS: HorseGait[] = ["halt", "walk", "trot", "canter", "gallop"];
const GAIT_SPEED = [0, 1.7, 3.7, 6.6, 10.8];
const GAIT_TURN = [1.9, 1.7, 1.45, 1.2, 0.85];
const CAN_FULL = 4;
/** Max hay flakes / grain scoops you can carry from the barn */
const HAY_CARRY_MAX = 5;
const GRAIN_CARRY_MAX = 5;
/** trust % needed before a wild horse will let you mount */
const WILD_MOUNT = 40;
/** trust % needed before the barn Adopt sign will take them into a stall */
const WILD_ADOPT = 70;
/** real seconds between customers at your farm stand */
const STAND_EVERY = 30;
const G = 22;

type HorseState = "stall" | "pasture" | "led" | "tied" | "ridden" | "wild";

export type HorseActor = {
  rec: HorseRecord;
  model: HorseModel;
  pos: THREE.Vector3;
  yaw: number;
  state: HorseState;
  gait: number;
  speed: number;
  lead: Lead;
  move: DressageMove;
  jumpT: number;
  airT: number;
  airDur: number;
  turn: number;
  graze: boolean;
  wander: { x: number; z: number; t: number };
  styleKey: string;
};

type NpcActor = { id: string; avatar: Avatar; x: number; z: number; yaw: number; baseYaw: number };

export type GameOpts = {
  player: PlayerState;
  renderer: THREE.WebGLRenderer;
  audio: GameAudio;
  ui: UI;
  input: Input;
  onQuit: () => void;
};

function facing(yaw: number, out = new THREE.Vector3()) {
  return out.set(Math.cos(yaw), 0, -Math.sin(yaw));
}
function angDiff(a: number, b: number) {
  let d = a - b;
  while (d > Math.PI) d -= Math.PI * 2;
  while (d < -Math.PI) d += Math.PI * 2;
  return d;
}

export class Game {
  readonly p: PlayerState;
  readonly renderer: THREE.WebGLRenderer;
  readonly audio: GameAudio;
  readonly ui: UI;
  readonly input: Input;
  readonly scene = new THREE.Scene();
  readonly camera = new THREE.PerspectiveCamera(58, 1, 0.08, 520);
  world!: World;
  physics!: Physics;
  menus!: Menus;
  private onQuit: () => void;

  // player
  avatar!: Avatar;
  private playerMover!: Mover;
  readonly pos = new THREE.Vector3();
  yaw = 0;
  private moveSpeed = 0;
  private stepT = 0;
  mode: "foot" | "ride" = "foot";
  private swimming = false;

  // horses
  horses = new Map<string, HorseActor>();
  private horseMover!: Mover;
  private sprint = 100;
  private jumpCharge = -1;
  private fastTurnT = 0;
  private lastCountBanner: string | null = null;
  private rideDist = 0;
  private gallopT = 0;
  private swimT = 0;

  // npcs
  private npcs: NpcActor[] = [];
  private hands: NpcActor[] = [];
  private npcInteract: Interactable[] = [];

  // camera
  private camYaw = Math.PI / 2;
  private camPitch = 0.32;
  private camDist = 5.2;
  private camDistCur = 5.2;
  private lookIdle = 10;
  private camTarget = new THREE.Vector3();

  // misc
  show: ShowRun | null = null;
  private showRivals: { model: HorseModel; rider: Avatar }[] = [];
  private guide!: THREE.Mesh;
  private fx!: TrailFx;
  private crops: THREE.Group[] = [];
  private current: Interactable | null = null;
  // barn chores
  private stallDoorOpen: boolean[] = [];
  private hose = { held: false, crumbs: [] as THREE.Vector3[], mesh: null as THREE.Mesh | null, nozzle: null as THREE.Object3D | null };
  private hoseMat = new THREE.MeshStandardMaterial({ color: 0x2f8a4a, roughness: 0.45 });
  private spray: THREE.Mesh | null = null;
  private sprayT = 0;
  private sprayTo = new THREE.Vector3();
  private carry: { kind: string; obj: THREE.Object3D } | null = null;
  private later: { t: number; fn: () => void }[] = [];
  /** countdown to refresh stall feeders/troughs when Barn Auto-Care is owned */
  private autoCareVisT = 0;
  private runOn = false;
  private brushProp: THREE.Object3D | null = null;
  private brushT = 0;
  private t = 0;
  private saveT = 0;
  private saveSoon = -1;
  private hudT = 0;
  private placeName = "";
  private locale: Locale = "silent";
  private running = false;
  private raf = 0;
  private last = 0;
  miniBase: HTMLCanvasElement | null = null;
  private onVis = () => {
    if (document.visibilityState === "hidden") this.save(false);
  };
  private onHide = () => this.save(false);
  private onResize = () => this.resize();

  constructor(o: GameOpts) {
    this.p = o.player;
    this.renderer = o.renderer;
    this.audio = o.audio;
    this.ui = o.ui;
    this.input = o.input;
    this.onQuit = o.onQuit;
  }

  async init() {
    this.world = buildWorld(this.scene);
    this.applyFoundationLighting();
    this.setupLightPool();
    this.physics = await Physics.create(this.world.colliders);
    this.menus = new Menus(this);
    this.fx = new TrailFx(this.scene);
    this.world.setFarmName(this.p.farmName);

    // player
    this.buildAvatar();
    const sp = this.world.house.spawn;
    this.pos.set(sp.x, sp.y, sp.z);
    this.yaw = sp.yaw;
    this.playerMover = this.physics.addMover(sp.x, sp.y, sp.z, "person");
    this.horseMover = this.physics.addMover(0, -50, 0, "horse");
    this.physics.setMoverEnabled(this.horseMover, false);

    // world state from save
    this.applyRanchState();
    this.syncHorses();
    for (const h of ownedHorses(this.p)) if (h.stallIndex !== null) this.world.barn.stalls[h.stallIndex]?.setPlate(h.name);
    this.buildNpcs();
    this.buildShowEntries();
    this.buildCrops();
    this.syncResources();

    const guideMat = new THREE.MeshBasicMaterial({ color: 0xffe066, transparent: true, opacity: 0.85, depthTest: false });
    this.guide = new THREE.Mesh(new THREE.ConeGeometry(0.35, 0.9, 12), guideMat);
    this.guide.rotation.x = Math.PI;
    this.guide.visible = false;
    this.guide.renderOrder = 10;
    this.scene.add(this.guide);

    this.ui.onModalChange = (open) => (this.input.state.uiOpen = open);
    this.ui.onAction = (id) => this.doAction(id);
    this.ui.buildTouch((cmd) => this.input.push(cmd as never), (v) => this.input.setSteer(v));
    this.buildMinimapBase();
    this.ui.minimap.title = "Click to open the big map";
    this.ui.minimap.addEventListener("click", () => {
      if (!this.ui.modalOpen) this.menus.map();
    });
    addEventListener("resize", this.onResize);
    document.addEventListener("visibilitychange", this.onVis);
    addEventListener("pagehide", this.onHide);
    this.resize();
    this.camYaw = this.yaw;
  }

  // ---------------------------------------------------------------- setup

  /**
   * Phase-1 foundation look — soft IBL, gentler exposure, softer shadows + fog.
   * Lighting-only; does not touch gameplay / mesh construction.
   */
  private applyFoundationLighting() {
    // Soft ACES exposure — less clipped plastic highlight on coats/tack
    this.renderer.toneMappingExposure = 1.05;
    {
      const pmrem = new THREE.PMREMGenerator(this.renderer);
      // Blurrier room probe → softer specular (ranch satin, not toy mirror)
      this.scene.environment = pmrem.fromScene(new RoomEnvironment(), 0.16).texture;
      this.scene.environmentIntensity = 0.48;
      pmrem.dispose();
    }
    const sun = this.world.sky.sun;
    sun.shadow.bias = -0.00048;
    sun.shadow.normalBias = 0.048;
    sun.shadow.radius = 7.5;
    // Soften atmospheric fog after each sky/day tick (near/far are season-driven)
    const prevSky = this.world.sky.update;
    this.world.sky.update = (hour, focusPt, season) => {
      prevSky(hour, focusPt, season);
      this.scene.environmentIntensity *= 0.88;
      const fog = this.scene.fog;
      if (fog instanceof THREE.Fog) {
        fog.near = Math.max(48, fog.near * 0.76);
        fog.far = fog.far * 0.9;
      }
    };
  }

  buildAvatar() {
    const old = this.avatar;
    const look = this.currentLook();
    this.avatar = new Avatar(dressFromLook(look));
    if (old) {
      old.root.parent?.add(this.avatar.root);
      this.avatar.root.position.copy(old.root.position);
      this.avatar.root.rotation.copy(old.root.rotation);
      old.root.removeFromParent();
    } else this.scene.add(this.avatar.root);
    this.avatar.setHelmet(this.mode === "ride", 0x1e2a48);
    this.carry = null;
    if (this.hose?.nozzle) this.avatar.handR.add(this.hose.nozzle);
  }

  currentLook(): PlayerLook {
    const slot = this.p.outfitId ? OUTFIT_SLOTS[this.p.outfitId] : undefined;
    return { ...this.p.look, ...(slot ?? {}) };
  }

  applyRanchState() {
    const p = this.p;
    const w = this.world;
    for (const [id, g] of Object.entries(w.upgrades)) {
      const on = p.upgrades.includes(id);
      g.visible = on;
      this.physics.setTagEnabled(id, on);
    }
    w.trailer.visible = p.upgrades.includes("upgrade_trailer");
    const painted = p.upgrades.includes("upgrade_paint");
    p.weathered = painted ? 0 : 1;
    w.barn.setWeathered(p.weathered);
    for (const [id, m] of w.debris) m.visible = !p.debrisCleared.includes(id);
    w.weeds.visible = p.debrisCleared.length < DEBRIS_SPOTS.length;
    for (const r of REGIONS) {
      const open = this.regionOpen(r.id);
      const g = w.gates.get(r.id);
      if (g) g.visible = !open;
      this.physics.setTagEnabled(`gate_${r.id}`, !open);
    }
    w.places.setStandOpen(!!p.stand?.open);
    grassHeightUniform.value = p.lawnHeight ?? 1;
  }

  /** Physical visit is free from level 1 — barriers stay open. Fast travel still needs discovery. */
  regionOpen(id: string) {
    const r = REGIONS.find((x) => x.id === id);
    if (!r) return true;
    return this.p.level >= r.level || this.p.grants.includes(id);
  }

  /** Tack set for a horse mesh — null = bareback */
  horseTackId(rec: HorseRecord): string | null {
    if (rec.wild && !rec.owned) return null;
    if (rec.tackId === undefined) return rec.owned ? this.p.tackId : null;
    return rec.tackId;
  }

  private makeActor(rec: HorseRecord): HorseActor {
    const model = new HorseModel(rec.coat, rec.breed, this.horseTackId(rec));
    model.setStyle(rec.mane, rec.tail);
    if (rec.merHorse) model.applyMerForm();
    this.scene.add(model.root);
    const a: HorseActor = {
      rec,
      model,
      pos: new THREE.Vector3(),
      yaw: 0,
      state: rec.wild ? "wild" : rec.inPasture ? "pasture" : "stall",
      gait: 0,
      speed: 0,
      lead: "left",
      move: "none",
      jumpT: -1,
      airT: 0,
      airDur: 0,
      turn: 0,
      graze: false,
      wander: { x: 0, z: 0, t: 0 },
      styleKey: `${rec.mane}/${rec.tail}`,
    };
    model.onFootfall = () => {
      if (a.pos.distanceTo(this.pos) < 28) this.audio.hoof(this.world.surfaceAt(a.pos.x, a.pos.z), a.gait);
    };
    this.placeIdle(a);
    return a;
  }

  /** Create/remove horse actors to match the save */
  syncHorses() {
    const want = new Set(this.p.horses.filter((h) => h.owned || h.wild).map((h) => h.id));
    for (const [id, a] of this.horses) {
      if (!want.has(id) || (a.state === "wild" && a.rec.owned)) {
        a.model.dispose();
        a.model.root.removeFromParent();
        this.horses.delete(id);
      }
    }
    for (const h of this.p.horses) {
      if (!want.has(h.id) || this.horses.has(h.id)) continue;
      this.horses.set(h.id, this.makeActor(h));
    }
    for (const a of this.horses.values()) a.model.setTack(this.horseTackId(a.rec));
  }

  activeActor(): HorseActor | null {
    if (this.mode === "ride") {
      for (const a of this.horses.values()) if (a.state === "ridden") return a;
    }
    return this.horses.get(activeHorse(this.p).id) ?? null;
  }

  placeIdle(a: HorseActor) {
    const r = a.rec;
    if (a.state === "stall" && r.stallIndex !== null) {
      const s = this.world.barn.stalls[r.stallIndex]!;
      a.pos.set(s.x, heightAt(s.x, s.z), s.z);
      a.yaw = s.yaw;
      const w = s.wanderPoint();
      a.wander = { x: w.x, z: w.z, t: 2 + Math.random() * 3 };
    } else if (a.state === "pasture") {
      const P = L.pasture;
      const x = P.x0 + 3 + Math.random() * (P.x1 - P.x0 - 6);
      const z = P.z0 + 3 + Math.random() * (P.z1 - P.z0 - 6);
      a.pos.set(x, heightAt(x, z), z);
      a.yaw = Math.random() * 6;
    } else if (a.state === "wild") {
      const hx = a.rec.homeX ?? L.meadow.x + 80;
      const hz = a.rec.homeZ ?? L.meadow.z + 40;
      const ang = Math.random() * Math.PI * 2;
      const r = 4 + Math.random() * 10;
      const x = hx + Math.cos(ang) * r;
      const z = hz + Math.sin(ang) * r;
      a.pos.set(x, heightAt(x, z), z);
      a.yaw = Math.random() * 6;
      a.wander = { x, z, t: 2 + Math.random() * 4 };
    }
    a.model.root.position.copy(a.pos);
    a.model.root.rotation.y = a.yaw;
  }

  private buildNpcs() {
    for (const s of this.world.places.npcSpots) {
      const def = npcById(s.id);
      if (!def) continue;
      const av = new Avatar(npcDress(def.look));
      av.root.position.set(s.x, heightAt(s.x, s.z), s.z);
      av.root.rotation.y = s.yaw;
      this.scene.add(av.root);
      this.npcs.push({ id: s.id, avatar: av, x: s.x, z: s.z, yaw: s.yaw, baseYaw: s.yaw });
      const it: Interactable = { id: `npc_${s.id}`, kind: "npc", x: s.x, z: s.z, y: 2, r: 2.4, label: `Talk to ${def.name}`, data: { npc: s.id } };
      this.npcInteract.push(it);
    }
    this.syncHands();
  }

  syncHands() {
    for (const h of this.hands) h.avatar.root.removeFromParent();
    this.hands = [];
    const hired = this.p.stablehands.filter((s) => s.hired);
    hired.forEach((s, i) => {
      const look = HAND_LOOKS[s.id];
      if (!look) return;
      const av = new Avatar(npcDress(look));
      const x = this.world.barn.aisleSpot.x + (i - 1.5) * 1.6;
      const z = this.world.barn.aisleSpot.z - 4 - i * 3;
      av.root.position.set(x, heightAt(x, z), z);
      this.scene.add(av.root);
      this.hands.push({ id: s.id, avatar: av, x, z, yaw: 0, baseYaw: Math.PI / 2 });
    });
  }

  private buildShowEntries() {
    const c = this.world.courses;
    const add = (key: keyof Courses, label: string) => {
      const s = c[key].start;
      this.world.interactables.push({ id: `show_${key}`, kind: "show_entry", x: s.x, z: s.z, y: heightAt(s.x, s.z) + 2, r: 3.2, label, data: { course: key } });
    };
    add("jumping", "Enter the Show Jumping class");
    add("dressage", "Enter the Dressage test");
    add("barrel", "Enter Barrel Racing");
    add("racing", "Enter the Flat Race");
    add("highland", "Enter the Highland Classic (jumping)");
    add("riverside", "Enter the Riverside Fair (jumping)");
  }

  private buildCrops() {
    const spots = this.world.places.plotSpots;
    for (let i = 0; i < spots.length; i++) {
      const g = new THREE.Group();
      g.position.set(spots[i]!.x, heightAt(spots[i]!.x, spots[i]!.z) + 0.1, spots[i]!.z);
      this.world.places.cropRoot.add(g);
      this.crops.push(g);
    }
    this.syncCrops();
  }

  syncCrops() {
    this.crops.forEach((g, i) => {
      g.clear();
      const pl = this.p.plots[i];
      if (!pl?.seedId) return;
      const stage = plotStage(pl);
      const color = CROP_COLOR[pl.seedId] ?? 0x7ad06a;
      const leaf = new THREE.MeshStandardMaterial({ color: 0x4a9a3a, roughness: 0.8 });
      const fruit = new THREE.MeshStandardMaterial({ color, roughness: 0.5 });
      const sc = (pl.big ? 1.5 : 1) * [0.3, 0.55, 0.8, 1][stage]!;
      for (let k = 0; k < 6; k++) {
        const sx = ((k % 3) - 1) * 0.6;
        const sz = (Math.floor(k / 3) - 0.5) * 0.7;
        const stem = new THREE.Mesh(new THREE.ConeGeometry(0.12 * sc, 0.6 * sc, 6), leaf);
        stem.position.set(sx, 0.3 * sc, sz);
        g.add(stem);
        if (stage >= 2) {
          const f = new THREE.Mesh(new THREE.SphereGeometry(0.1 * sc + 0.04, 8, 6), fruit);
          f.position.set(sx, 0.62 * sc, sz);
          g.add(f);
        }
      }
      if (pl.watered) {
        const wet = new THREE.Mesh(new THREE.CircleGeometry(1.2, 20), new THREE.MeshStandardMaterial({ color: 0x4a3420, roughness: 0.3, transparent: true, opacity: 0.5 }));
        wet.rotation.x = -Math.PI / 2;
        wet.position.y = 0.01;
        g.add(wet);
      }
    });
  }

  syncResources() {
    for (const r of this.world.places.resources) r.mesh.visible = !this.p.harvestedToday.includes(r.id);
  }

  private buildMinimapBase() {
    const N = 640;
    const c = document.createElement("canvas");
    c.width = c.height = N;
    const g = c.getContext("2d")!;
    const img = g.createImageData(N, N);
    for (let j = 0; j < N; j++)
      for (let i = 0; i < N; i++) {
        const x = -WORLD_HALF + ((i + 0.5) / N) * WORLD_HALF * 2;
        const z = -WORLD_HALF + ((j + 0.5) / N) * WORLD_HALF * 2;
        const h = heightAt(x, z);
        const s = isWater(x, z) ? "water" : this.world.surfaceAt(x, z);
        const col =
          s === "water" ? [90, 170, 210] : s === "sand" ? [228, 208, 150] : s === "dirt" ? [190, 160, 110] : s === "stone" ? (h > 46 ? [236, 240, 246] : [170, 170, 170]) : s === "wood" || s === "straw" ? [200, 150, 110] : [Math.min(200, 110 + h * 3), Math.min(220, 180 + h * 2), 100];
        const k = (j * N + i) * 4;
        img.data[k] = col[0]!;
        img.data[k + 1] = col[1]!;
        img.data[k + 2] = col[2]!;
        img.data[k + 3] = 255;
      }
    g.putImageData(img, 0, 0);
    this.miniBase = c;
  }

  // ---------------------------------------------------------------- loop

  start() {
    this.running = true;
    // compile every shader up front so the first look at a new area doesn't hitch
    this.renderer.compile(this.scene, this.camera);
    this.ui.showHudLayer(true);
    this.audio.setMusic(true, "home");
    this.last = performance.now();
    const loop = (now: number) => {
      if (!this.running) return;
      this.raf = requestAnimationFrame(loop);
      const realDt = Math.min(0.5, (now - this.last) / 1000);
      const dt = Math.min(0.05, realDt);
      this.last = now;
      this.frame(dt, realDt);
    };
    this.raf = requestAnimationFrame(loop);
  }

  stop() {
    this.running = false;
    cancelAnimationFrame(this.raf);
    removeEventListener("resize", this.onResize);
    document.removeEventListener("visibilitychange", this.onVis);
    removeEventListener("pagehide", this.onHide);
    this.ui.showHudLayer(false);
    this.ui.closeModal();
    this.audio.setMusic(false);
    this.audio.setLocale("silent");
  }

  resize() {
    const w = innerWidth;
    const h = innerHeight;
    this.renderer.setSize(w, h, false);
    this.camera.aspect = w / h;
    this.camera.updateProjectionMatrix();
  }

  private perfT = 0;
  private perfN = 0;
  /** Prefer ≥1.75–2× on capable GPUs for smooth edges; adaptive path can still drop on weak devices */
  private static readonly PIXEL_CAP = 2;
  private pixelRatio = Math.min(devicePixelRatio, Game.PIXEL_CAP);

  /** Drop render resolution on slow GPUs (Chromebooks), raise it again when there's headroom */
  private adaptResolution(dt: number) {
    this.perfT += dt;
    this.perfN++;
    if (this.perfT < 3) return;
    const avg = this.perfT / this.perfN;
    this.perfT = 0;
    this.perfN = 0;
    const hi = Math.min(devicePixelRatio, Game.PIXEL_CAP);
    let next = this.pixelRatio;
    if (avg > 1 / 30) next = Math.max(0.6, this.pixelRatio - 0.2);
    else if (avg < 1 / 55) next = Math.min(hi, this.pixelRatio + 0.15);
    if (Math.abs(next - this.pixelRatio) > 0.01) {
      this.pixelRatio = next;
      this.renderer.setPixelRatio(next);
      this.resize();
    }
  }

  private frame(dt: number, realDt = dt) {
    this.t += dt;
    this.adaptResolution(dt);
    const cmds = this.input.consume();
    const paused = this.ui.modalOpen;

    // the clock runs on real time (24 real minutes = 24 game hours), even with a menu open
    const { rolled } = tickWorld(this.p, realDt);
    // Midnight: automatically sleep through to morning (don't keep playing past 12:00)
    if (rolled) this.autoSleepAtMidnight();
    this.tickStand(realDt);
    const indoors = this.world.barn.insideTest(this.pos.x, this.pos.z) || this.world.house.insideTest(this.pos.x, this.pos.z) || !!this.world.places.shopAt(this.pos.x, this.pos.z);
    tickPerson(this.p, paused ? realDt * 0.4 : realDt, {
      moving: this.moveSpeed > 0.4,
      sprinting: this.mode === "foot" && (this.input.state.sprint || this.runOn) && this.moveSpeed > 0.4,
      swimming: this.swimming,
      season: seasonOf(this.p.clock.dayIndex),
      hour: this.p.clock.hour,
      indoors,
    });
    if (!paused) {
      this.p.playSeconds += dt;
      this.handleActions(cmds.actions);
      if (this.mode === "foot" && cmds.jumpPressed) this.footJump();
      if (this.mode === "ride") this.updateRide(dt, cmds);
      else this.updateFoot(dt);
      this.updateHorses(dt);
      this.updateShow(dt);
      this.updateChores(dt);
    } else if (cmds.actions.includes("pause")) this.ui.closeModal();

    this.updateNpcs(dt);
    this.updateCamera(dt, cmds.look, cmds.zoom, paused);
    this.physics.step(dt);
    focus.x = this.pos.x;
    focus.z = this.pos.z;
    for (const u of this.world.updaters) u(this.t, dt);
    this.world.sky.update(this.p.clock.hour, this.pos, seasonOf(this.p.clock.dayIndex));
    const night = 1 - this.world.sky.daylight();
    if (this.p.upgrades.includes("upgrade_lights"))
      this.world.upgrades.upgrade_lights!.traverse((o) => {
        if ((o as THREE.PointLight).isPointLight) (o as THREE.PointLight).intensity = night * 14;
      });
    this.fx.update(dt);

    this.hudT -= dt;
    if (this.hudT <= 0) {
      this.hudT = 0.12;
      this.updateHud();
      this.updatePlace();
      this.syncCarry();
      this.checkStory();
      this.syncActions();
    }
    if (!paused) {
      this.saveT += dt;
      if (this.saveT > 30) this.save(true);
      if (this.saveSoon > 0 && (this.saveSoon -= dt) <= 0) this.save(true);
    }
    this.updateLightPool();
    this.renderer.render(this.scene, this.camera);
  }

  // ---------------------------------------------------------------- on foot

  private updateFoot(dt: number) {
    const s = this.input.state;
    const look = facing(this.camYaw);
    const right = new THREE.Vector3(Math.sin(this.camYaw), 0, Math.cos(this.camYaw));
    const dir = new THREE.Vector3().addScaledVector(look, s.moveY).addScaledVector(right, s.moveX);
    const mag = Math.min(1, dir.length());
    const depth = waterDepth(this.pos.x, this.pos.z);
    if (!this.p.person) this.p.person = { stamina: 100, emotion: 80, temperature: 55, strength: 20 };
    const wantSprint = (s.sprint || this.runOn) && depth <= 0.9;
    // can only run while you have stamina; walk and jump still work when empty
    const canSprint = wantSprint && this.p.person.stamina > 3;
    if (wantSprint && mag > 0.05 && canSprint && !buffActive(this.p, "player_sprint")) {
      this.p.person.stamina = Math.max(0, this.p.person.stamina - dt * 9);
      if (this.p.person.stamina <= 3 && this.runOn) {
        this.runOn = false;
        this.ui.toast("Out of breath — walk a bit to catch your stamina.", "warn", 2500);
      }
    } else if (!wantSprint || mag < 0.05) {
      this.p.person.stamina = Math.min(100, this.p.person.stamina + dt * 14);
    }
    this.p.stamina = this.p.person.stamina;
    const sprint = canSprint;
    if (mag > 0.05) {
      dir.normalize();
      const want = Math.atan2(-dir.z, dir.x);
      this.yaw += angDiff(want, this.yaw) * Math.min(1, dt * 10);
    }
    const f = facing(this.yaw);
    const moveDir = mag > 0.05 ? dir : f;
    // Sample ahead — surge and leave swim mode early when heading to shore
    const ax = this.pos.x + moveDir.x * 1.6;
    const az = this.pos.z + moveDir.z * 1.6;
    const depthAhead = waterDepth(ax, az);
    const towardShore = depthAhead < depth - 0.12 || depthAhead < 0.85;
    const hasScuba = invQty(this.p, "scuba_gear") > 0;
    // Scuba unlocks deep underwater city swimming (B108)
    const scubaDeep = hasScuba && depth > 1.05;
    this.swimming = (depth > 1.05 || scubaDeep) && !(towardShore && depthAhead < 0.95 && !scubaDeep);
    let max = this.swimming ? (hasScuba ? 3.2 : 2.4) : sprint ? 7.4 : 3.3;
    if (depth > 0.35 && towardShore) max = Math.max(max, 4.6);
    if (buffActive(this.p, "player_speed")) max *= 1.3;
    if (buffActive(this.p, "player_sprint") && sprint) max *= 1.15;
    if (this.p.person.temperature < 28 || this.p.person.temperature > 85) max *= 0.85;
    max *= 0.92 + this.p.person.strength / 500;
    const target = mag * max;
    this.moveSpeed += (target - this.moveSpeed) * Math.min(1, dt * 8);
    const out = new THREE.Vector3();
    this.physics.move(this.playerMover, moveDir.x * this.moveSpeed * dt, moveDir.z * this.moveSpeed * dt, dt, out);
    if (this.swimming) out.y = Math.max(out.y, heightAt(out.x, out.z) + depth - 1.25);
    else if (depth > 0.2 && towardShore) out.y = Math.max(out.y, heightAt(out.x, out.z));
    this.pos.copy(out);
    this.avatar.root.position.copy(this.pos);
    this.avatar.root.rotation.y = this.yaw;
    const mode: AvatarMode = this.swimming ? "swim" : this.moveSpeed > 4.4 ? "run" : this.moveSpeed > 0.25 ? "walk" : "idle";
    this.avatar.update(dt, { mode, speed: this.moveSpeed });
    if (this.swimming) {
      this.swimT += dt;
      if (this.swimT > 1) {
        this.swimT = 0;
        this.msgs(bump(this.p, "swim_s", 1));
      }
    }
    if (this.moveSpeed > 0.4 && !this.swimming) {
      this.stepT -= dt * this.moveSpeed;
      if (this.stepT <= 0) {
        this.stepT = mode === "run" ? 1.45 : 0.95;
        this.audio.footstep(this.world.surfaceAt(this.pos.x, this.pos.z), mode === "run");
      }
    } else if (this.swimming && this.moveSpeed > 0.3) {
      this.stepT -= dt;
      if (this.stepT <= 0) {
        this.stepT = 0.9;
        this.audio.splash();
      }
    }
  }

  // ---------------------------------------------------------------- riding

  private updateRide(dt: number, cmds: ReturnType<Input["consume"]>) {
    const a = this.activeActor();
    if (!a) return this.dismount(true);
    const h = a.rec;
    const s = this.input.state;
    const holding = !!this.show?.holdingStart;
    const cap = Math.min(careGaitCap(h), this.show && !this.show.allowGallop ? 3 : 4);
    if (holding) {
      // 3-2-1 start: stay still at the gate
      a.gait = 0;
      a.speed = 0;
      a.move = "none";
      this.jumpCharge = -1;
    } else {
      let gaitKey = false;
      let gaitToast: string | null = null;
      for (const c of cmds.ride) {
        if (c === "up") {
          const next = Math.min(cap, a.gait + 1);
          if (next === a.gait && a.gait < 4) gaitToast = "Horse needs care for a faster gait";
          a.gait = next;
          gaitKey = true;
          gaitToast = gaitToast ?? GAITS[a.gait]![0]!.toUpperCase() + GAITS[a.gait]!.slice(1);
        } else if (c === "down") {
          a.gait = Math.max(0, a.gait - 1);
          gaitKey = true;
          gaitToast = GAITS[a.gait]![0]!.toUpperCase() + GAITS[a.gait]!.slice(1);
        } else if (c === "halt") {
          a.gait = 0;
          gaitKey = true;
          gaitToast = "Halt";
        } else if (c === "leadLeft" || c === "leadRight") {
          const lead: Lead = c === "leadLeft" ? "left" : "right";
          if (a.gait === 0) a.gait = 1;
          else if (a.gait < 3) a.gait = Math.min(cap, 3);
          a.lead = lead;
          gaitKey = true;
          gaitToast = `${lead[0]!.toUpperCase()}${lead.slice(1)} lead`;
        }
      }
      if (gaitToast) this.ui.toast(gaitToast);
      if (a.gait > cap) a.gait = cap;
      // Working gaits win on ↑↓/W/S/H/lead:
      // - collected stays (modifier on any gait)
      // - passage / piaffe / pirouette clear so they don't fight the new gait
      if (gaitKey && (a.move === "passage" || a.move === "piaffe" || a.move === "pirouette")) {
        a.move = "none";
      }
      // Pirouette is canter-family only; passage/piaffe need working trot
      if (a.move === "pirouette" && a.gait !== 3) a.move = "none";
      if ((a.move === "passage" || a.move === "piaffe") && a.gait !== 2) a.move = "none";
    }
    const depth = waterDepth(a.pos.x, a.pos.z);
    const swim = depth > 1.25;
    let target = GAIT_SPEED[a.gait]! * speedFactor(h);
    if (buffActive(this.p, "horse_speed")) target *= 1.15;
    // Collected shortens the *current* gait (any). Passage/piaffe = trot tempi; pirouette = canter-family.
    if (a.move === "collected") target *= 0.7;
    else if (a.move === "passage") target = Math.min(target, 1.6);
    else if (a.move === "piaffe") target = Math.min(target, 0.15);
    else if (a.move === "pirouette") target = Math.min(target, GAIT_SPEED[3]! * 0.35);
    const sprinting = s.sprint && a.gait === 4 && this.sprint > 1 && (!this.show || this.show.allowSprint);
    if (sprinting) {
      target *= 1.22;
      this.sprint = Math.max(0, this.sprint - dt * 14);
      h.needs.energy = Math.max(0, h.needs.energy - dt * 0.25);
    } else this.sprint = Math.min(100, this.sprint + dt * 7);
    if (swim) target = Math.min(target, 2.6);
    const airborne = a.airT > 0;
    // Gentler speed catch-up so gait / dressage changes don't hitch the horse forward
    if (!airborne) {
      const up = target > a.speed;
      const rate = a.move === "piaffe" || a.move === "pirouette" ? (up ? 1.05 : 1.55) : up ? 1.35 : 2.05;
      a.speed += (target - a.speed) * Math.min(1, dt * rate);
    }
    // steering
    this.fastTurnT = Math.max(0, this.fastTurnT - dt);
    const raceTurn =
      this.fastTurnT > 0 && this.show && (this.show.kind === "barrel" || this.show.kind === "racing");
    const turnMul = raceTurn ? 2.55 : 1;
    let rate = GAIT_TURN[a.gait]! * turnFactor(h) * turnMul;
    if (a.move === "pirouette") rate = 2.4;
    const steer = airborne ? s.steer * 0.25 : s.steer;
    a.yaw -= steer * rate * dt;
    a.turn += (steer - a.turn) * Math.min(1, dt * 6);
    if (a.gait >= 3 && Math.abs(steer) > 0.5) a.lead = steer < 0 ? "left" : "right";
    // jump: hold space to charge, release to jump (trot+ with enough pace)
    if (s.jumpHeld && !airborne && a.gait >= 2) {
      if (this.jumpCharge < 0) this.jumpCharge = 0;
      this.jumpCharge = Math.min(1, this.jumpCharge + dt * 1.45);
    }
    if ((cmds.jumpReleased || (!s.jumpHeld && this.jumpCharge >= 0)) && this.jumpCharge >= 0 && !airborne) {
      const power = this.jumpCharge;
      this.jumpCharge = -1;
      if (a.gait >= 2 && a.speed > 2.0) {
        const stat = 0.85 + h.stats.jumping / 220;
        // Higher takeoff + floatier hang so rails clear more cleanly
        const vy = 5.35 + power * 3.55 * stat + (buffActive(this.p, "horse_jump") ? 0.85 : 0);
        this.horseMover.vy = vy;
        this.horseMover.grounded = false;
        a.airT = 0.0001;
        // slightly longer air time than ballistic for a soft Barbie-arc feel
        a.airDur = (2.15 * vy) / G;
        // carry forward so the horse doesn't stall over the fence
        a.speed = Math.max(a.speed, GAIT_SPEED[a.gait]! * 0.92 + power * 1.1);
        this.audio.jumpWhoosh();
        this.msgs(bump(this.p, "jumps", 1));
      }
    }
    if (a.airT > 0) {
      a.airT += dt;
      a.jumpT = Math.min(1, a.airT / a.airDur);
      // hold a bit of pace in the air so clearance feels committed
      if (a.speed < GAIT_SPEED[Math.max(2, a.gait)]! * 0.75) a.speed += dt * 1.8;
      if (a.airT > 0.12 && this.horseMover.grounded) {
        a.airT = 0;
        a.jumpT = -1;
        a.speed *= 0.92;
        this.audio.hoof(this.world.surfaceAt(a.pos.x, a.pos.z), 4);
      }
    }
    const f = facing(a.yaw);
    const out = new THREE.Vector3();
    this.physics.setMoverYaw(this.horseMover, a.yaw);
    const before = a.pos.clone();
    this.physics.move(this.horseMover, f.x * a.speed * dt, f.z * a.speed * dt, dt, out);
    if (swim) out.y = Math.max(out.y, heightAt(out.x, out.z) + depth - 1.35);
    const moved = Math.hypot(out.x - before.x, out.z - before.z);
    if (moved < a.speed * dt * 0.3 && a.speed > 3 && !airborne) a.speed *= 0.9;
    a.pos.copy(out);
    this.rideDist += moved;
    if (this.rideDist > 10) {
      this.msgs(bump(this.p, "ride_m", Math.floor(this.rideDist)));
      this.rideDist %= 1;
    }
    if (a.gait === 4) {
      this.gallopT += dt;
      if (this.gallopT > 1) {
        this.gallopT = 0;
        this.msgs(bump(this.p, "gallop_s", 1));
      }
    }
    if (swim) {
      this.swimT += dt;
      if (this.swimT > 1) {
        this.swimT = 0;
        this.msgs(bump(this.p, "swim_s", 1));
      }
    }
    h.needs.energy = Math.max(0, h.needs.energy - dt * 0.02 * a.gait);
    a.model.root.position.copy(a.pos);
    a.model.root.rotation.y = a.yaw;
    a.model.update(dt, { gait: GAITS[a.gait]!, lead: a.lead, speed: a.speed, turn: a.turn, jumpT: a.jumpT, swim, graze: false, move: a.move });
    this.pos.copy(a.pos);
    this.yaw = a.yaw;
    // rider
    const two = a.airT > 0 ? 1 : a.gait >= 3 ? 0.4 : 0;
    this.avatar.update(dt, { mode: "ride", gaitPhase: a.model.gaitPhase, gait: GAITS[a.gait], twoPoint: two, lean: a.turn });
    const hl = new THREE.Vector3();
    const hr = new THREE.Vector3();
    this.avatar.handL.getWorldPosition(hl);
    this.avatar.handR.getWorldPosition(hr);
    a.model.handTarget = hl.add(hr).multiplyScalar(0.5);
    if (a.speed > 2 && !swim) this.fx.emit(a.pos, a.speed, f);
    this.ui.setMeter(this.jumpCharge >= 0 ? this.jumpCharge : null, [0.62, 0.88]);
    this.tickJumpFences(a, before, dt);
  }

  /** Knock rails when the horse clips a fence (shows + free schooling) */
  private tickJumpFences(a: HorseActor, before: THREE.Vector3, dt: number) {
    const courses: JumpCourse[] = [this.world.courses.jumping, this.world.courses.highland, this.world.courses.riverside];
    const air = a.pos.y - heightAt(a.pos.x, a.pos.z);
    const clearance = air + 0.55;
    for (const c of courses) {
      for (const fence of c.fences) {
        tickFenceRails(fence, dt);
        if (fence.knocked) continue;
        const fx = Math.cos(fence.yaw);
        const fz = -Math.sin(fence.yaw);
        const along0 = (before.x - fence.x) * fx + (before.z - fence.z) * fz;
        const along1 = (a.pos.x - fence.x) * fx + (a.pos.z - fence.z) * fz;
        const across = Math.abs(-(a.pos.x - fence.x) * fz + (a.pos.z - fence.z) * fx);
        // crossed the fence plane within the rail span
        if (along0 * along1 > 0 || across > 2.05) continue;
        if (clearance >= fence.height * 0.92) continue;
        knockRails(fence, Math.sign(along1 - along0) || 1);
        if (!this.show) this.ui.toast("Rail down!", "warn", 1800);
      }
    }
  }

  mount(target?: HorseActor) {
    if (this.mode === "ride") return;
    const a = target ?? this.nearestHorse(3.2) ?? this.activeActor();
    if (!a) return;
    if (a.pos.distanceTo(this.pos) > 3.2) return this.ui.toast(`Walk up to ${a.rec.name} to mount (M).`);
    if (a.state === "stall") return this.ui.toast(`Lead ${a.rec.name} out of the stall first.`);
    if (a.state === "pasture") return this.ui.toast(`Bring ${a.rec.name} in from the pasture first.`);
    if (a.rec.wild) {
      if (a.rec.bonded < WILD_MOUNT) {
        return this.ui.toast(`${a.rec.name} is still too shy — feed and pet them until trust reaches ${WILD_MOUNT}% (now ${Math.round(a.rec.bonded)}%).`, "warn");
      }
      // bareback for wild rides
      a.model.setTack(null);
    } else {
      this.focusHorse(a);
      a.model.setTack(this.horseTackId(a.rec));
    }
    this.dropHose();
    this.mode = "ride";
    a.state = "ridden";
    a.gait = 0;
    a.speed = 0;
    a.move = "none";
    this.physics.setMoverEnabled(this.playerMover, false);
    this.physics.setMoverEnabled(this.horseMover, true);
    this.physics.teleport(this.horseMover, a.pos.x, a.pos.y + 0.05, a.pos.z);
    a.model.seat.add(this.avatar.root);
    this.avatar.root.position.set(0, -this.avatar.hipY, 0);
    this.avatar.root.rotation.set(0, 0, 0);
    this.avatar.setHelmet(true, 0x1e2a48);
    this.audio.snort();
    this.camYaw = a.yaw;
    if (a.rec.wild) {
      const tip = a.rec.bonded >= WILD_ADOPT
        ? "Bring them to the barn Adopt sign for a stall."
        : `Keep petting (E) and feeding (F) — adopt at the barn at ${WILD_ADOPT}% trust.`;
      this.ui.toast(`You're riding wild ${a.rec.name} — ${tip}`, "good", 4000);
    }
  }

  dismount(force = false) {
    const a = this.activeActor();
    if (this.mode !== "ride") return;
    if (!force && a && (a.speed > 0.6 || a.airT > 0)) return this.ui.toast("Halt first (↓ until stopped), then D to dismount.");
    this.mode = "foot";
    this.avatar.root.removeFromParent();
    this.scene.add(this.avatar.root);
    this.avatar.setHelmet(false);
    const base = a ? a.pos : this.pos;
    const yaw = a ? a.yaw : this.yaw;
    const side = new THREE.Vector3(-Math.sin(yaw), 0, -Math.cos(yaw)).multiplyScalar(1.1);
    const x = base.x + side.x;
    const z = base.z + side.z;
    this.pos.set(x, heightAt(x, z), z);
    this.physics.setMoverEnabled(this.playerMover, true);
    this.physics.teleport(this.playerMover, x, this.pos.y + 0.1, z);
    this.physics.setMoverEnabled(this.horseMover, false);
    if (a) {
      a.state = a.rec.wild ? "wild" : "tied";
      a.gait = 0;
      a.speed = 0;
      a.model.handTarget = null;
      if (a.rec.wild) a.model.setTack(null);
    }
    this.jumpCharge = -1;
    this.sprayT = 0;
    if (this.spray) this.spray.visible = false;
    this.ui.setMeter(null);
  }

  // ---------------------------------------------------------------- horses (not ridden)

  private updateHorses(dt: number) {
    const act = this.activeActor();
    for (const a of this.horses.values()) {
      if (a.state === "ridden") continue;
      const key = `${a.rec.mane}/${a.rec.tail}`;
      if (key !== a.styleKey) {
        a.model.setStyle(a.rec.mane, a.rec.tail);
        a.styleKey = key;
      }
      const near = a.pos.distanceTo(this.pos) < 70;
      let gait: HorseGait = "halt";
      let speed = 0;
      let turn = 0;
      a.graze = false;
      if (a.state === "led" && a === act) {
        const back = facing(this.yaw).multiplyScalar(-1.6);
        const side = new THREE.Vector3(Math.sin(this.yaw), 0, Math.cos(this.yaw)).multiplyScalar(-0.9);
        const tx = this.pos.x + back.x + side.x;
        const tz = this.pos.z + back.z + side.z;
        const d = Math.hypot(tx - a.pos.x, tz - a.pos.z);
        if (d > 0.4) {
          const want = Math.atan2(-(tz - a.pos.z), tx - a.pos.x);
          const da = angDiff(want, a.yaw);
          a.yaw += da * Math.min(1, dt * 4);
          turn = Math.max(-1, Math.min(1, da));
          speed = Math.min(d * 1.8, d > 5 ? 4.2 : 2.0);
          gait = speed > 2.6 ? "trot" : "walk";
          const f = facing(a.yaw);
          const out = new THREE.Vector3();
          this.physics.setMoverEnabled(this.horseMover, true);
          this.physics.move(this.horseMover, f.x * speed * dt, f.z * speed * dt, dt, out, [this.playerMover]);
          a.pos.copy(out);
          if (d > 14) {
            this.physics.teleport(this.horseMover, tx, heightAt(tx, tz), tz);
            a.pos.set(tx, heightAt(tx, tz), tz);
          }
        }
      } else if (a.state === "stall" && a.rec.stallIndex !== null) {
        const s = this.world.barn.stalls[a.rec.stallIndex]!;
        const w = a.wander;
        w.t -= dt;
        if (w.t <= 0 || (w.x === 0 && w.z === 0)) {
          w.t = 3.5 + Math.random() * 5;
          const p = s.wanderPoint();
          w.x = p.x;
          w.z = p.z;
        }
        const d = Math.hypot(w.x - a.pos.x, w.z - a.pos.z);
        if (d > 0.4 && w.t < 2.8) {
          const want = Math.atan2(-(w.z - a.pos.z), w.x - a.pos.x);
          const da = angDiff(want, a.yaw);
          a.yaw += da * Math.min(1, dt * 2.2);
          turn = Math.max(-1, Math.min(1, da));
          speed = 0.7;
          gait = "walk";
          const f = facing(a.yaw);
          a.pos.x += f.x * speed * dt;
          a.pos.z += f.z * speed * dt;
        } else a.graze = Math.random() > 0.35;
        const c = s.clampPos(a.pos.x, a.pos.z);
        a.pos.x = c.x;
        a.pos.z = c.z;
        a.pos.y = heightAt(a.pos.x, a.pos.z);
        // sip from the stall trough when thirsty and water is there
        if (a.rec.needs.thirst < 55 && s.getWater() > 0.08 && Math.random() < dt * 0.12) {
          const sip = Math.min(0.22, s.getWater());
          s.setWater(s.getWater() - sip);
          waterHorse(a.rec, sip * 80);
        }
      } else if (a.state === "pasture" || a.state === "wild") {
        const w = a.wander;
        w.t -= dt;
        const center = a.state === "wild" ? { x: a.rec.homeX ?? a.pos.x, z: a.rec.homeZ ?? a.pos.z, r: 22 } : null;
        if (w.t <= 0) {
          w.t = 4 + Math.random() * 8;
          if (center) {
            const ang = Math.random() * Math.PI * 2;
            const r = Math.random() * center.r;
            w.x = center.x + Math.cos(ang) * r;
            w.z = center.z + Math.sin(ang) * r;
          } else {
            const P = L.pasture;
            w.x = P.x0 + 3 + Math.random() * (P.x1 - P.x0 - 6);
            w.z = P.z0 + 3 + Math.random() * (P.z1 - P.z0 - 6);
          }
        }
        let tx = w.x;
        let tz = w.z;
        let run = false;
        // Harder wilds bolt sooner / farther; gentle ones only flee a hard sprint
        if (a.state === "wild" && this.mode === "foot") {
          const shy = a.rec.tier >= 3 ? 0.78 : a.rec.tier === 2 ? 0.62 : 0.5;
          const fleeR = a.rec.tier >= 3 ? 8.5 : a.rec.tier === 2 ? 6.5 : 5.5;
          const sprint = a.rec.tier >= 3 ? 2.8 : a.rec.tier === 2 ? 3.5 : 4.2;
          if (a.pos.distanceTo(this.pos) < fleeR && this.moveSpeed > sprint && a.rec.bonded < shy * 100) {
            const push = a.rec.tier >= 3 ? 6 : 4;
            tx = a.pos.x + (a.pos.x - this.pos.x) * push;
            tz = a.pos.z + (a.pos.z - this.pos.z) * push;
            run = true;
          }
        }
        const d = Math.hypot(tx - a.pos.x, tz - a.pos.z);
        if (d > 0.8 && (run || w.t < 3)) {
          const want = Math.atan2(-(tz - a.pos.z), tx - a.pos.x);
          const da = angDiff(want, a.yaw);
          a.yaw += da * Math.min(1, dt * 2.5);
          turn = Math.max(-1, Math.min(1, da));
          speed = run ? 6.5 : 1.3;
          gait = run ? "canter" : "walk";
          const f = facing(a.yaw);
          a.pos.x += f.x * speed * dt;
          a.pos.z += f.z * speed * dt;
          a.pos.y = heightAt(a.pos.x, a.pos.z);
        } else a.graze = true;
      } else if (a.state === "tied" && a === act) {
        a.graze = this.world.surfaceAt(a.pos.x, a.pos.z) === "grass";
      }
      // only the led horse uses a physics mover — tied horses stay visual so you don't get wedged
      if (a.state === "led" && a === act) {
        this.physics.setMoverEnabled(this.horseMover, true);
      }
      if (!near) continue;
      a.model.root.position.copy(a.pos);
      a.model.root.rotation.y = a.yaw;
      a.model.handTarget = null;
      a.model.update(dt, { gait, lead: "left", speed, turn, jumpT: -1, swim: false, graze: a.graze, move: "none" });
    }
    if (act && act.state !== "led" && act.state !== "ridden") this.physics.setMoverEnabled(this.horseMover, false);
  }

  // ---------------------------------------------------------------- npcs

  private updateNpcs(dt: number) {
    for (const n of [...this.npcs, ...this.hands]) {
      const d = Math.hypot(n.x - this.pos.x, n.z - this.pos.z);
      if (d > 60) {
        n.avatar.root.visible = d < 140;
        continue;
      }
      n.avatar.root.visible = true;
      const want = d < 7 ? Math.atan2(-(this.pos.z - n.z), this.pos.x - n.x) : n.baseYaw;
      n.yaw += angDiff(want, n.yaw) * Math.min(1, dt * 3);
      n.avatar.root.rotation.y = n.yaw;
      n.avatar.update(dt, { mode: "idle" });
    }
  }

  // ---------------------------------------------------------------- camera

  cameraMode = 0;
  private updateCamera(dt: number, look: { dx: number; dy: number }, zoom: number, paused: boolean) {
    if (!paused) {
      this.camYaw -= look.dx * 0.0042;
      this.camPitch = Math.max(-0.15, Math.min(1.25, this.camPitch + look.dy * 0.0036));
      this.camDist = Math.max(2.0, Math.min(14, this.camDist + zoom * 0.004));
    }
    if (Math.abs(look.dx) + Math.abs(look.dy) > 0.5) this.lookIdle = 0;
    else this.lookIdle += dt;
    const riding = this.mode === "ride";
    const a = this.activeActor();
    const moving = riding ? (a?.speed ?? 0) > 1 : this.moveSpeed > 0.5;
    if (this.lookIdle > 1.6 && moving && riding) this.camYaw += angDiff(this.yaw, this.camYaw) * Math.min(1, dt * 1.6);
    const inside = this.world.house.insideTest(this.pos.x, this.pos.z) || this.world.barn.insideTest(this.pos.x, this.pos.z);
    let dist = riding ? this.camDist + 1.6 : this.camDist;
    if (inside) dist = Math.min(dist, 3.4);
    const target = this.camTarget.set(this.pos.x, this.pos.y + (riding ? 2.45 : 1.45), this.pos.z);
    const f = facing(this.camYaw);
    const dir = new THREE.Vector3(-f.x * Math.cos(this.camPitch), Math.sin(this.camPitch), -f.z * Math.cos(this.camPitch)).normalize();
    const hit = this.physics.rayStatic(target, dir, dist + 0.3);
    const allowed = Math.max(0.6, Math.min(dist, hit - 0.3));
    this.camDistCur += (allowed - this.camDistCur) * Math.min(1, dt * (allowed < this.camDistCur ? 20 : 4));
    const cam = target.clone().addScaledVector(dir, this.camDistCur);
    const gy = heightAt(cam.x, cam.z) + 0.35;
    if (cam.y < gy) cam.y = gy;
    this.camera.position.copy(cam);
    this.camera.lookAt(target);
    this.avatar.root.visible = this.camDistCur > 0.9;
  }

  // ---------------------------------------------------------------- actions & interactions

  private handleActions(actions: string[]) {
    for (const act of actions) {
      switch (act) {
        case "interact":
          this.useE();
          break;
        case "mount":
          if (this.mode !== "ride") this.mount();
          break;
        case "dismount":
          if (this.mode === "ride") {
            const a = this.activeActor();
            if (a && a.speed < 0.6 && a.airT === 0) this.dismount();
            else if (a) this.ui.toast("Halt first (↓ until stopped), then D to dismount.");
          }
          break;
        case "feed":
          this.feedNearest();
          break;
        case "water":
          this.waterNearest();
          break;
        case "brush":
          this.brushNearest();
          break;
        case "lead":
          this.toggleLead();
          break;
        case "fastTurn":
          // T = snappy turn during barrel racing or flat races
          if (
            this.mode === "ride" &&
            this.show &&
            (this.show.kind === "barrel" || this.show.kind === "racing") &&
            this.show.phase === "running"
          ) {
            this.fastTurnT = 0.9;
          }
          break;
        case "gait1":
        case "gait2":
        case "gait3":
        case "gait4":
        case "gait5":
        case "gait6":
        case "gait7": {
          const a = this.activeActor();
          if (this.mode !== "ride" || !a) break;
          const n = Number(act.slice(-1));
          const cap = Math.min(careGaitCap(a.rec), this.show && !this.show.allowGallop ? 3 : 4);
          // 1–4 working · 5 passage · 6 piaffe · 7 pirouette
          if (n >= 1 && n <= 4) {
            const want = Math.min(n, cap);
            if (want < n) {
              this.ui.toast(n >= 4 ? "Too tired for gallop — feed / rest first" : "Horse needs care before that gait", "warn");
            }
            a.gait = want;
            a.move = a.move === "collected" ? "collected" : "none";
            a.speed = Math.max(a.speed, GAIT_SPEED[a.gait]! * speedFactor(a.rec) * 0.55);
            this.ui.toast(GAITS[a.gait]![0]!.toUpperCase() + GAITS[a.gait]!.slice(1));
            break;
          }
          if (n === 5 || n === 6) {
            // Passage / piaffe — auto-select trot (user asked these as numbered free-play gaits)
            if (cap < 2) {
              this.ui.toast("Horse needs care before dressage tempi", "warn");
              break;
            }
            a.gait = 2;
            const mv: DressageMove = n === 5 ? "passage" : "piaffe";
            a.move = a.move === mv ? "none" : mv;
            this.ui.toast(a.move === "none" ? "Trot" : n === 5 ? "Passage" : "Piaffe");
            break;
          }
          if (n === 7) {
            if (cap < 3) {
              this.ui.toast("Horse needs care before canter / pirouette", "warn");
              break;
            }
            a.gait = 3;
            a.move = a.move === "pirouette" ? "none" : "pirouette";
            this.ui.toast(a.move === "none" ? "Canter" : "Pirouette");
            break;
          }
          break;
        }
        case "collected": {
          const a = this.activeActor();
          if (this.mode !== "ride" || !a || a.gait < 1) break;
          a.move = a.move === "collected" ? "none" : "collected";
          this.ui.toast(a.move === "collected" ? "Collected" : "Working");
          break;
        }
        case "map":
          this.menus.map();
          break;
        case "quests":
          this.menus.quests();
          break;
        case "bag":
          this.menus.bag();
          break;
        case "pause":
          this.menus.pause();
          break;
        case "camera":
          this.cameraMode = (this.cameraMode + 1) % 3;
          this.camDist = [5.2, 3.0, 9.0][this.cameraMode]!;
          break;
      }
    }
  }

  /** Horse within reach of the player (owned or wild) */
  nearestHorse(range = 3): HorseActor | null {
    let best: HorseActor | null = null;
    let bd = range;
    for (const a of this.horses.values()) {
      if (a.state === "ridden") return a;
      const d = a.pos.distanceTo(this.pos);
      if (d < bd) {
        bd = d;
        best = a;
      }
    }
    return best;
  }

  feedNearest() {
    const a = this.nearestHorse(3.2);
    if (!a) return this.ui.toast("Stand next to a horse to feed it (F).", "warn");
    if (a.rec.wild) return this.tame(a);
    const order: [string, FoodKind][] = a.rec.merHorse
      ? [
          ["kelp", "kelp"],
          ["mermaid_treat", "mermaid_treat"],
          ["coral_crunch", "coral_crunch"],
          ["horse_treat", "treat"],
          ["hay_flake", "hay"],
          ["grain_scoop", "grain"],
        ]
      : [
          ["hay_flake", "hay"],
          ["cut_grass", "hay"],
          ["grain_scoop", "grain"],
          ["crop_carrot", "carrot"],
          ["carrot", "carrot"],
          ["apple", "apple"],
          ["power_grain", "power_grain"],
          ["energy_mash", "energy_mash"],
          ["horse_treat", "treat"],
          ["sugar", "sugar"],
        ];
    const pick = order.find(([id]) => invQty(this.p, id) > 0);
    if (!pick) {
      return this.ui.toast(
        a.rec.merHorse ? "Mer-horses need kelp or mer treats." : "No food in your bag — take hay or grain in the barn (E).",
        "warn",
      );
    }
    takeItem(this.p, pick[0]);
    const msg = feedHorse(a.rec, pick[1]);
    this.audio.nicker();
    this.ui.toast(msg, "good");
    this.msgs(bump(this.p, "feed"));
    this.requestSave();
  }

  waterNearest() {
    const a = this.nearestHorse(3.2);
    if (!a || a.rec.wild) return this.ui.toast("Stand next to your horse to give water (R).", "warn");
    const yt = this.world.barn.yardTrough;
    // Nearest stall trough by horse position (works when led/tied, not only state==="stall")
    let bestStall: (typeof this.world.barn.stalls)[number] | null = null;
    let bestD = 4.2;
    for (const s of this.world.barn.stalls) {
      const d = Math.hypot(a.pos.x - s.trough.x, a.pos.z - s.trough.z);
      if (d < bestD) {
        bestD = d;
        bestStall = s;
      }
    }
    const nearYard = Math.hypot(a.pos.x - yt.x, a.pos.z - yt.z) < 4.5 || Math.hypot(this.pos.x - yt.x, this.pos.z - yt.z) < 4;
    if (invQty(this.p, "spring_water") > 0) {
      takeItem(this.p, "spring_water");
      waterHorse(a.rec, 60, true);
    } else if (invQty(this.p, "water_bucket") > 0) {
      takeItem(this.p, "water_bucket");
      waterHorse(a.rec, 45);
    } else if (bestStall && bestStall.getWater() >= 0.1) {
      const sip = Math.min(0.35, bestStall.getWater());
      bestStall.setWater(bestStall.getWater() - sip);
      waterHorse(a.rec, Math.max(25, sip * 90));
    } else if (nearYard && yt.getWater() >= 0.1) {
      const sip = Math.min(0.3, yt.getWater());
      yt.setWater(yt.getWater() - sip);
      waterHorse(a.rec, Math.max(25, sip * 90));
    } else if (bestStall) {
      return this.ui.toast("Stall trough is empty — take the hose (aisle reel) and press E at the trough.", "warn");
    } else if (nearYard) {
      return this.ui.toast("Yard trough is empty — fill a bucket at the well (E), then E at the trough.", "warn");
    } else {
      return this.ui.toast("Bring your horse to a trough, or fill a bucket at the well and press R.", "warn");
    }
    this.audio.pour();
    this.ui.toast(`${a.rec.name} drinks happily (${Math.round(a.rec.needs.thirst)}% thirst).`, "good");
    this.msgs(bump(this.p, "water"));
    this.requestSave();
  }

  brushNearest() {
    const a = this.nearestHorse(3.2);
    if (!a) return this.ui.toast("Stand next to a horse to pet or brush (B).", "warn");
    if (this.mode === "ride") return this.ui.toast("Dismount first.", "warn");
    if (a.rec.wild) return this.petWild(a);
    brushHorse(a.rec);
    if (invQty(this.p, "brush_kit") > 0) brushHorse(a.rec);
    a.rec.needs.happiness = Math.min(100, a.rec.needs.happiness + 8);
    this.showBrush();
    this.audio.brush();
    a.model.setCondition(1 - a.rec.needs.cleanliness / 100, a.rec.fancy / 100);
    this.ui.toast(`${a.rec.name} gleams (${Math.round(a.rec.needs.cleanliness)}% clean) and looks happier (${Math.round(a.rec.needs.happiness)}% happy).`, "good");
    this.msgs(bump(this.p, "brush"));
    if (this.p.person) this.p.person.emotion = Math.min(100, this.p.person.emotion + 2);
    this.requestSave();
  }

  /** Pet a wild horse — builds trust so you can mount and eventually adopt them */
  petWild(a: HorseActor) {
    if (a.pos.distanceTo(this.pos) > 3.2) return this.ui.toast(`Walk closer to pet ${a.rec.name}.`, "warn");
    if (a.rec.merHorse) {
      const deep = waterDepth(a.pos.x, a.pos.z) > 1.4 || Math.hypot(a.pos.x - L.underwater.x, a.pos.z - L.underwater.z) < L.underwater.r;
      if (!deep) return this.ui.toast(`${a.rec.name} is a mer-horse — approach them underwater.`, "warn");
    }
    const maxWalk = a.rec.tier >= 3 ? 2.4 : a.rec.tier === 2 ? 3.0 : 3.5;
    if (this.moveSpeed > maxWalk) return this.ui.toast("Slow down — walk calmly to pet a wild horse.", "warn");
    const raw = 8 + a.rec.stats.calmness * 0.1;
    const gain = raw * wildTrustScale(a.rec);
    a.rec.bonded = Math.min(100, a.rec.bonded + gain);
    a.rec.needs.happiness = Math.min(100, a.rec.needs.happiness + 6);
    this.showBrush();
    this.audio.nicker();
    const trust = Math.round(a.rec.bonded);
    const temper = wildTemperLabel(a.rec);
    if (trust >= WILD_ADOPT && trust - gain < WILD_ADOPT)
      this.ui.toast(`${a.rec.name} is ready to adopt — use the Adopt sign in the barn.`, "good", 4500);
    else if (trust >= WILD_MOUNT && trust - gain < WILD_MOUNT)
      this.ui.toast(`${a.rec.name} will let you mount now (M) — ${trust}% trust.`, "good", 4000);
    else this.ui.toast(`You pet ${temper} ${a.rec.name} — trust ${trust}%.`, "good");
    this.msgs(bump(this.p, "brush"));
    this.requestSave();
  }

  toggleLead() {
    if (this.mode === "ride") return;
    const near = this.nearestHorse(3.5);
    if (near && !near.rec.wild && near.rec.owned) this.focusHorse(near);
    const a = this.activeActor();
    if (!a) return;
    if (a.state === "led") {
      a.state = "tied";
      this.physics.teleport(this.horseMover, a.pos.x, a.pos.y, a.pos.z);
      return this.ui.toast(`${a.rec.name} stands quietly.`);
    }
    if (a.pos.distanceTo(this.pos) > 3.5) return this.ui.toast(`Walk up to ${a.rec.name} to take the lead rope (L).`);
    if (a.state === "stall" || a.state === "pasture") {
      a.rec.inPasture = false;
    }
    const si = a.rec.stallIndex;
    if (a.state === "stall" && si !== null && !this.stallDoorOpen[si]) {
      const door = this.world.interactables.find((i) => i.id === `stall_door_${si}`);
      if (door) this.toggleStallDoor(si, door);
    }
    a.state = "led";
    this.physics.setMoverEnabled(this.horseMover, true);
    this.physics.teleport(this.horseMover, a.pos.x, a.pos.y, a.pos.z);
    this.ui.toast(`Leading ${a.rec.name} — they'll follow you until you tap Stop leading.`);
  }

  /** Feed a wild horse to build trust (F). Adoption happens at the barn Adopt sign. */
  tame(a: HorseActor) {
    if (a.pos.distanceTo(this.pos) > 3.5) return this.ui.toast(`Walk closer to feed ${a.rec.name}.`, "warn");
    const maxRun = a.rec.tier >= 3 ? 2.6 : a.rec.tier === 2 ? 3.2 : 4;
    if (this.moveSpeed > maxRun) return this.ui.toast("Approach slowly — don't run at a wild horse.", "warn");
    // Mer-horses: tame only underwater (B109)
    if (a.rec.merHorse) {
      const deep = waterDepth(a.pos.x, a.pos.z) > 1.4 || Math.hypot(a.pos.x - L.underwater.x, a.pos.z - L.underwater.z) < L.underwater.r;
      if (!deep) return this.ui.toast(`${a.rec.name} is a mer-horse — they can only be tamed underwater.`, "warn");
      const merFoods = ["kelp", "mermaid_treat", "coral_crunch"];
      const mf = merFoods.find((id) => invQty(this.p, id) > 0);
      if (!mf) return this.ui.toast("Mer-horses want kelp or mer treats (gather kelp underwater, or buy from Mary once you own one).", "warn");
      takeItem(this.p, mf);
      const raw = 14 + a.rec.stats.calmness * 0.18 + (mf === "mermaid_treat" ? 12 : mf === "coral_crunch" ? 8 : 6);
      const gain = raw * wildTrustScale(a.rec);
      const before = a.rec.bonded;
      a.rec.bonded = Math.min(100, a.rec.bonded + gain);
      a.rec.needs.hunger = Math.min(100, a.rec.needs.hunger + 14);
      a.rec.needs.happiness = Math.min(100, a.rec.needs.happiness + 12);
      this.audio.nicker();
      const trust = Math.round(a.rec.bonded);
      if (before < WILD_ADOPT && a.rec.bonded >= WILD_ADOPT) {
        this.ui.toast(`${a.rec.name} is ready to adopt — use the Adopt sign in the barn aisle.`, "good", 5000);
      } else {
        this.ui.toast(`${a.rec.name} trusts you more (${trust}%). Keep offering kelp underwater.`, "good");
      }
      this.msgs(bump(this.p, "feed"));
      this.requestSave();
      return;
    }
    const foods = ["horse_treat", "apple", "carrot", "crop_carrot", "sugar", "hay_flake", "cut_grass", "grain_scoop"];
    const f = foods.find((id) => invQty(this.p, id) > 0);
    if (!f) return this.ui.toast("Wild horses like treats, apples, carrots, hay, or grain.", "warn");
    takeItem(this.p, f);
    const raw = 12 + a.rec.stats.calmness * 0.15 + (f === "horse_treat" ? 10 : f === "apple" || f === "carrot" || f === "crop_carrot" ? 4 : 2);
    const gain = raw * wildTrustScale(a.rec);
    const before = a.rec.bonded;
    a.rec.bonded = Math.min(100, a.rec.bonded + gain);
    a.rec.needs.hunger = Math.min(100, a.rec.needs.hunger + 10);
    a.rec.needs.happiness = Math.min(100, a.rec.needs.happiness + 8);
    this.audio.nicker();
    const trust = Math.round(a.rec.bonded);
    const temper = wildTemperLabel(a.rec);
    const hard = a.rec.tier >= 2 ? ` This ${temper} horse learns slowly.` : "";
    if (before < WILD_ADOPT && a.rec.bonded >= WILD_ADOPT) {
      this.ui.toast(`${a.rec.name} is ready to adopt — use the Adopt sign in the barn aisle for a stall.`, "good", 5000);
    } else if (a.rec.bonded >= WILD_ADOPT) {
      this.ui.toast(`${a.rec.name} trusts you (${trust}%). Head to the barn Adopt sign to give them a stall.${hard}`, "good");
    } else if (trust >= WILD_MOUNT) {
      this.ui.toast(`${a.rec.name} trusts you more (${trust}%). You can mount (M) — adopt at the barn at ${WILD_ADOPT}%.${hard}`, "good");
    } else {
      this.ui.toast(`${a.rec.name} trusts you more (${trust}%). Pet (E) and feed (F) until ${WILD_MOUNT}% to ride.${hard}`, "good");
    }
    this.requestSave();
  }

  /** Wild horses ready for the barn Adopt sign */
  adoptableWild(): HorseActor[] {
    return [...this.horses.values()].filter((a) => a.rec.wild && a.rec.bonded >= WILD_ADOPT);
  }

  /** Assign a tamed wild horse to an empty stall (from the barn Adopt sign) */
  adoptWild(a: HorseActor, stallHint?: number) {
    if (!a.rec.wild) return this.ui.toast(`${a.rec.name} is already yours.`);
    if (a.rec.bonded < WILD_ADOPT) {
      return this.ui.toast(`${a.rec.name} needs ${WILD_ADOPT}% trust first (now ${Math.round(a.rec.bonded)}%). Pet (E) and feed (F) more.`, "warn");
    }
    const stall = stallHint ?? firstEmptyStall(this.p.horses);
    if (stall === null) return this.ui.toast("All 5 stalls are full. Sell or move a horse first.", "warn");
    if (this.mode === "ride" && this.activeActor() === a) this.dismount(true);
    a.rec.wild = false;
    a.rec.owned = true;
    a.rec.stallIndex = stall;
    a.rec.bonded = Math.max(60, a.rec.bonded);
    a.rec.inPasture = false;
    a.state = "stall";
    this.audio.whinny();
    this.ui.toast(`${a.rec.name} is yours! Waiting in stall ${stall + 1}.`, "good", 4500);
    this.msgs(bump(this.p, "tame"));
    this.msgs(addXp(this.p, 30));
    if (this.p.person) this.p.person.emotion = Math.min(100, this.p.person.emotion + 15);
    this.placeIdle(a);
    // Newly adopted horses start bareback — assign tack in the Tack Room
    a.rec.tackId = null;
    a.model.setTack(null);
    this.world.barn.stalls[stall]!.setPlate(a.rec.name);
    this.focusHorse(a);
    this.requestSave();
  }

  /** Put the active horse in its stall (or a free one) */
  stableActive(slot?: number) {
    const a = this.activeActor();
    if (!a) return;
    if (this.mode === "ride") this.dismount(true);
    const idx = slot ?? a.rec.stallIndex ?? firstEmptyStall(this.p.horses);
    if (idx === null || idx === undefined) return this.ui.toast("No free stall.", "warn");
    a.rec.stallIndex = idx;
    a.rec.inPasture = false;
    a.state = "stall";
    this.placeIdle(a);
    this.physics.setMoverEnabled(this.horseMover, false);
  }

  /** Make another owned horse the active one and lead it */
  takeOut(id: string) {
    const cur = this.activeActor();
    if (cur && cur.rec.id !== id && (cur.state === "led" || cur.state === "tied" || cur.state === "ridden")) {
      if (this.mode === "ride") this.dismount(true);
      if (cur.rec.stallIndex === null) cur.rec.stallIndex = firstEmptyStall(this.p.horses);
      cur.state = "stall";
      this.placeIdle(cur);
    }
    this.p.activeHorseId = id;
    this.syncHorses();
    const a = this.activeActor();
    if (!a) return;
    a.rec.inPasture = false;
    a.state = "led";
    const x = this.pos.x - Math.cos(this.yaw) * 1.6;
    const z = this.pos.z + Math.sin(this.yaw) * 1.6;
    a.pos.set(x, heightAt(x, z), z);
    this.physics.setMoverEnabled(this.horseMover, true);
    this.physics.teleport(this.horseMover, x, a.pos.y, z);
    this.audio.nicker();
    this.ui.toast(`Leading ${a.rec.name}. Press M to mount.`);
  }

  turnOut(a: HorseActor) {
    if (this.mode === "ride" && a === this.activeActor()) this.dismount(true);
    a.rec.inPasture = true;
    a.state = "pasture";
    this.placeIdle(a);
    this.msgs(bump(this.p, "pasture"));
    this.ui.toast(`${a.rec.name} trots off to graze.`, "good");
    this.requestSave();
  }

  private interactables(): Interactable[] {
    return [...this.world.interactables, ...this.npcInteract];
  }

  private findInteractable(): Interactable | null {
    let best: Interactable | null = null;
    let bd = Infinity;
    const riding = this.mode === "ride";
    for (const it of this.interactables()) {
      const d = Math.hypot(it.x - this.pos.x, it.z - this.pos.z);
      const r = it.r + (riding ? 1.6 : 0);
      if (d > r || d >= bd) continue;
      if (it.kind === "debris" && this.p.debrisCleared.includes(it.id)) continue;
      if (it.kind === "resource" || it.kind === "apple_tree" || it.kind === "kelp") if (this.p.harvestedToday.includes(String(it.data?.node ?? it.id))) continue;
      if (it.kind === "trailer" && !this.p.upgrades.includes("upgrade_trailer")) continue;
      if (Math.abs(heightAt(it.x, it.z) + 1 - this.pos.y) > 4 && it.kind !== "npc") continue;
      bd = d;
      best = it;
    }
    return best;
  }

  private promptFor(it: Interactable): string {
    const riding = this.mode === "ride";
    const footOnly = ["watering_can", "farm_stand", "bed", "wardrobe", "fireplace", "plot", "debris", "resource", "apple_tree", "mailbox", "hay", "grain", "well", "tack_rack", "wash", "stall", "stall_door", "feeder", "stall_trough", "hose", "ranch_gate", "adopt_board", "pasture_gate", "region_gate", "arena_gate"];
    if (riding && footOnly.includes(it.kind)) return `Dismount (halt + D) to: ${it.label}`;
    if (it.kind === "ranch_gate") {
      const TOWN_LVL = 1;
      if (this.p.level < TOWN_LVL && !this.p.grants.includes("town")) return `E — Town road (Lv ${TOWN_LVL})`;
      if (!this.world.places.isTownGateOpen()) return `E — Open the town gate`;
      return this.p.explored.includes("town") ? `E — Fast travel to Willow Creek` : `E — Close the town gate`;
    }
    if (it.kind === "region_gate") {
      const rid = String(it.data?.region ?? "");
      const spotId = String(it.data?.travel ?? rid);
      const r = REGIONS.find((x) => x.id === rid);
      if (r && !this.regionOpen(rid)) return `E — ${r.name} locked (${r.requirement})`;
      if (this.p.explored.includes(spotId)) return `E — Fast travel to ${r?.name ?? "area"}`;
      return `E — ${r?.name ?? "Area"} is open — ride or walk in to discover`;
    }
    return `E — ${it.label}`;
  }

  interact(it: Interactable) {
    const riding = this.mode === "ride";
    const footOnly = ["watering_can", "farm_stand", "bed", "wardrobe", "fireplace", "plot", "debris", "resource", "apple_tree", "mailbox", "hay", "grain", "well", "tack_rack", "wash", "stall", "stall_door", "feeder", "stall_trough", "hose", "ranch_gate", "adopt_board", "pasture_gate", "region_gate", "arena_gate", "cave_passage", "kelp"];
    if (riding && footOnly.includes(it.kind)) return this.ui.toast("Dismount first (halt, then D).", "warn");
    const p = this.p;
    switch (it.kind) {
      case "well":
        if (it.id === "garden_well") {
          if (invQty(p, "watering_can") <= 0) return this.ui.toast("Grab the watering can on the crate by the garden first.", "warn");
          if (p.canWater >= CAN_FULL) return this.ui.toast("Your watering can is already full.");
          p.canWater = CAN_FULL;
          this.audio.pour();
          this.requestSave();
          return this.ui.toast(`Filled the watering can — enough for ${CAN_FULL} plots.`, "good");
        }
        if (invQty(p, "water_bucket") >= 4) return this.ui.toast("You're carrying 4 buckets already.");
        addItem(p, "water_bucket");
        this.audio.pour();
        return this.ui.toast("Filled a water bucket. Press R next to your horse.", "good");
      case "watering_can":
        if (invQty(p, "watering_can") > 0) return this.ui.toast("You already have the watering can.");
        addItem(p, "watering_can");
        this.syncGardenCan();
        this.audio.pick();
        this.requestSave();
        return this.ui.toast("Got the watering can! Fill it at the little well by the garden.", "good");
      case "farm_stand":
        return this.menus.farmStand();
      case "hay": {
        const have = invQty(p, "hay_flake");
        if (have >= HAY_CARRY_MAX) return this.ui.toast(`Your arms are full of hay (${HAY_CARRY_MAX} max).`);
        const take = Math.min(2, HAY_CARRY_MAX - have);
        addItem(p, "hay_flake", take);
        this.audio.pick();
        return this.ui.toast(`Took ${take} hay flake${take === 1 ? "" : "s"} (${have + take}/${HAY_CARRY_MAX}). Press F next to your horse.`, "good");
      }
      case "grain": {
        const have = invQty(p, "grain_scoop");
        if (have >= GRAIN_CARRY_MAX) return this.ui.toast(`You have plenty of grain (${GRAIN_CARRY_MAX} max).`);
        const take = Math.min(2, GRAIN_CARRY_MAX - have);
        addItem(p, "grain_scoop", take);
        this.audio.pick();
        return this.ui.toast(`Scooped ${take} grain (${have + take}/${GRAIN_CARRY_MAX}). Press F next to your horse.`, "good");
      }
      case "trough": {
        const yt = this.world.barn.yardTrough;
        if (this.hose.held) {
          yt.setWater(1);
          this.sprayAt(yt.x, 0.5, yt.z, 1.6);
          this.audio.pour();
          this.requestSave();
          return this.ui.toast("Hose fills the yard trough.", "good");
        }
        if (invQty(p, "water_bucket") > 0 || invQty(p, "spring_water") > 0) {
          const spring = invQty(p, "spring_water") > 0;
          takeItem(p, spring ? "spring_water" : "water_bucket");
          yt.setWater(1);
          this.audio.pour();
          this.sprayAt(yt.x, 0.5, yt.z, 1.4);
          this.requestSave();
          return this.ui.toast("You pour into the yard trough — it's full.", "good");
        }
        const a = this.nearestHorse(5.5) ?? this.activeActor();
        if (a && !a.rec.wild && Math.hypot(a.pos.x - yt.x, a.pos.z - yt.z) < 5.5) {
          if (yt.getWater() < 0.1) return this.ui.toast("Trough is empty — fill it with a water bucket from the well.", "warn");
          const sip = Math.min(0.35, yt.getWater());
          yt.setWater(yt.getWater() - sip);
          waterHorse(a.rec, Math.max(25, sip * 90));
          this.audio.pour();
          this.msgs(bump(p, "water"));
          this.requestSave();
          return this.ui.toast(`${a.rec.name} drinks from the trough.`, "good");
        }
        return this.ui.toast("Bring a water bucket (or the hose) to fill it, or lead your horse here to drink.");
      }
      case "stall_door":
        return this.toggleStallDoor(Number(it.data?.index ?? 0), it);
      case "ranch_gate": {
        const TOWN_LVL = 1;
        if (p.level < TOWN_LVL && !p.grants.includes("town")) {
          return this.ui.toast(`Town road unlocks at level ${TOWN_LVL} (you’re Lv ${p.level}).`, "warn");
        }
        // Closed → open leaves. Open + discovered → fast travel. Open + not found → tip / close.
        if (this.world.places.isTownGateOpen()) {
          if (!p.explored.includes("town")) {
            return this.ui.toast("Ride east into Willow Creek to discover it — then you can fast travel.", "info");
          }
          const err = this.fastTravel("town");
          if (err) return this.ui.toast(err, "warn");
          return;
        }
        const open = this.world.places.toggleTownGate();
        this.physics.setTagEnabled("ranch_gate_town", !open);
        it.label = p.explored.includes("town") ? "Fast travel to Willow Creek (or close gate)" : "Town gate";
        this.audio.door();
        return this.ui.toast(
          p.explored.includes("town")
            ? "Town gate open — press E to fast travel, or ride east."
            : "Town gate open — ride east to Willow Creek to discover it.",
          "good",
        );
      }
      case "cave_passage": {
        const dest = String(it.data?.dest ?? "underwater");
        if (dest === "underwater") {
          this.teleportPlayer(L.underwater.x, L.underwater.z + 18);
          markExplored(p, "underwater");
          markExplored(p, "caves");
          this.ui.toast("You slip through the secret cave into the underwater city.", "good", 4000);
        } else {
          this.teleportPlayer(L.caves.x - 8, L.caves.z);
          markExplored(p, "caves");
          this.ui.toast("You climb back through the cave to the pine forest.", "good", 3500);
        }
        this.requestSave();
        return;
      }
      case "kelp": {
        if (p.harvestedToday.includes(it.id)) return this.ui.toast("You already gathered from this kelp bed today.");
        addItem(p, "kelp", 2);
        p.harvestedToday.push(it.id);
        this.audio.pick();
        this.msgs(bump(p, "gather_herb"));
        this.requestSave();
        return this.ui.toast("Gathered fresh kelp — mer-horses love it.", "good");
      }
      case "region_gate": {
        const rid = String(it.data?.region ?? "");
        const spotId = String(it.data?.travel ?? rid);
        const r = REGIONS.find((x) => x.id === rid);
        if (!this.regionOpen(rid)) {
          return this.ui.toast(r ? `${r.name} locked — ${r.requirement}.` : "This gate is locked.", "warn");
        }
        if (!p.explored.includes(spotId)) {
          return this.ui.toast(
            `${r?.name ?? "This place"} is open — ride or walk in to discover it. Fast travel unlocks after.`,
            "info",
          );
        }
        const err = this.fastTravel(spotId);
        if (err) return this.ui.toast(err, "warn");
        return;
      }
      case "arena_gate": {
        if (!p.explored.includes("barn")) p.explored.push("barn");
        this.teleportPlayer(L.arena.x, L.arena.z);
        this.yaw = Math.PI;
        this.camYaw = Math.PI;
        this.ui.toast("Home arena — school jumps & barrels live here.", "good");
        this.requestSave();
        return;
      }
      case "feeder":
        return this.fillFeeder(Number(it.data?.index ?? 0));
      case "stall_trough":
        return this.fillTrough(Number(it.data?.index ?? 0));
      case "hose":
        return this.hose.held ? this.dropHose("You hang the hose back on its reel.") : this.takeHose();
      case "debris":
        return this.clearDebris(it.id);
      case "resource":
      case "apple_tree":
        return this.gather(it);
      case "fireplace":
        restPerson(p, "sleep");
        return this.ui.toast("You warm up by the fire.", "good");
      case "show_entry":
        return this.enterShow(String(it.data?.course) as keyof Courses);
      default:
        return this.menus.open(it);
    }
  }

  // ---------------------------------------------------------------- light pool

  /**
   * The world places many point lights (barn, house, shops, lamps). Each one in
   * the scene costs every pixel of every lit material, and changing their count
   * recompiles all shaders. Keep them as hidden anchors and drive a fixed pool
   * of two real lights from the nearest ones.
   */
  private lightAnchors: THREE.PointLight[] = [];
  private lightPool: THREE.PointLight[] = [];
  private setupLightPool() {
    this.scene.traverse((o) => {
      if ((o as THREE.PointLight).isPointLight) this.lightAnchors.push(o as THREE.PointLight);
    });
    for (const l of this.lightAnchors) l.visible = false;
    for (let i = 0; i < 2; i++) {
      const l = new THREE.PointLight(0xffffff, 0, 10, 1.5);
      this.scene.add(l);
      this.lightPool.push(l);
    }
  }
  private updateLightPool() {
    const at = this.camera.position;
    const wp = new THREE.Vector3();
    const live: { l: THREE.PointLight; d: number; p: THREE.Vector3 }[] = [];
    for (const l of this.lightAnchors) {
      if (l.intensity <= 0.01) continue;
      let shown = true;
      for (let o = l.parent; o; o = o.parent) if (!o.visible) shown = false;
      if (!shown) continue;
      l.getWorldPosition(wp);
      const d = wp.distanceTo(at);
      if (d > (l.distance || 30) + 8) continue;
      live.push({ l, d, p: wp.clone() });
    }
    live.sort((a, b) => a.d - b.d);
    this.lightPool.forEach((pl, i) => {
      const src = live[i];
      if (!src) return void (pl.intensity = 0);
      pl.position.copy(src.p);
      pl.color.copy(src.l.color);
      pl.intensity = src.l.intensity;
      pl.distance = src.l.distance;
      pl.decay = src.l.decay;
    });
  }

  // ---------------------------------------------------------------- garden, wash rack, farm stand

  syncGardenCan() {
    const can = this.world.group.getObjectByName("gardenCan");
    if (can) can.visible = invQty(this.p, "watering_can") <= 0;
  }

  /** Spray water from your hand at a point for a moment (watering, bathing) */
  sprayAt(x: number, y: number, z: number, seconds: number) {
    this.sprayTo.set(x, y, z);
    this.sprayT = seconds;
  }

  /** The horse on the wash rack (cross-tied), or null when none is standing on it */
  horseOnWashRack(): HorseActor | null {
    const a = this.activeActor();
    if (!a || a.state === "stall" || a.state === "pasture" || a.state === "ridden") return null;
    return Math.hypot(a.pos.x - L.washRack.x, a.pos.z - L.washRack.z) < 2.6 ? a : null;
  }

  private bath: {
    active: boolean;
    horse: HorseActor | null;
    t: number;
    startClean: number;
    resumeLed: boolean;
    suds: THREE.Points | null;
    sponge: THREE.Object3D | null;
  } = { active: false, horse: null, t: 0, startClean: 0, resumeLed: false, suds: null, sponge: null };

  bathe(a: HorseActor) {
    if (this.bath.active) return this.ui.toast("Already bathing — hang on a second.");
    const wasLed = a.state === "led";
    if (a.state === "led") {
      a.state = "tied";
      this.physics.setMoverEnabled(this.horseMover, false);
    }
    const y = heightAt(L.washRack.x, L.washRack.z);
    a.pos.set(L.washRack.x, y, L.washRack.z);
    // face the wash-room side door (−X)
    a.yaw = Math.PI;
    a.model.root.position.copy(a.pos);
    a.model.root.rotation.y = a.yaw;
    const startClean = a.rec.needs.cleanliness;
    const startDirt = Math.max(0.15, 1 - startClean / 100);
    a.model.setCondition(startDirt, a.rec.fancy / 100);
    this.bath.active = true;
    this.bath.horse = a;
    this.bath.t = 0;
    this.bath.startClean = startClean;
    this.bath.resumeLed = wasLed;
    this.ensureBathSuds();
    this.showSponge();
    this.audio.splash();
    this.sprayAt(L.washRack.x - 0.5, a.pos.y + 1.3, L.washRack.z, 1.0);
    this.later.push({ t: 1.0, fn: () => this.sprayAt(L.washRack.x + 0.4, a.pos.y + 1.2, L.washRack.z, 1.0) });
    this.ui.toast(`Bathing ${a.rec.name}…`, "info", 1800);
  }

  private ensureBathSuds() {
    if (this.bath.suds) return;
    const n = 48;
    const pos = new Float32Array(n * 3);
    const geo = new THREE.BufferGeometry();
    geo.setAttribute("position", new THREE.BufferAttribute(pos, 3));
    const pts = new THREE.Points(
      geo,
      new THREE.PointsMaterial({
        color: 0xe8f6ff,
        size: 0.22,
        transparent: true,
        opacity: 0.85,
        depthWrite: false,
        sizeAttenuation: true,
      }),
    );
    pts.visible = false;
    this.scene.add(pts);
    this.bath.suds = pts;
  }

  private showSponge() {
    if (!this.bath.sponge) {
      const g = new THREE.Group();
      const sponge = new THREE.Mesh(
        new THREE.BoxGeometry(0.12, 0.07, 0.16),
        new THREE.MeshStandardMaterial({ color: 0xffe060, roughness: 0.95 }),
      );
      g.add(sponge);
      const soap = new THREE.Mesh(
        new THREE.SphereGeometry(0.04, 8, 6),
        new THREE.MeshStandardMaterial({ color: 0xf4f8ff, roughness: 0.4, transparent: true, opacity: 0.7 }),
      );
      soap.position.set(0.02, 0.05, 0);
      g.add(soap);
      g.position.set(0, -0.08, 0.04);
      this.bath.sponge = g;
    }
    this.avatar.handR.add(this.bath.sponge);
    if (this.carry) this.carry.obj.visible = false;
  }

  private updateBath(dt: number) {
    if (!this.bath.active || !this.bath.horse) return;
    const a = this.bath.horse;
    this.bath.t += dt;
    // keep horse planted on the rack while scrubbing
    a.pos.set(L.washRack.x, heightAt(L.washRack.x, L.washRack.z), L.washRack.z);
    a.model.root.position.copy(a.pos);
    a.model.root.rotation.y = a.yaw;
    if (this.bath.sponge) {
      this.bath.sponge.position.z = 0.04 + Math.sin(this.t * 10) * 0.08;
      this.bath.sponge.position.y = -0.08 + Math.sin(this.t * 7) * 0.03;
      this.bath.sponge.rotation.z = Math.sin(this.t * 9) * 0.35;
    }
    // soap bubbles / spray flecks around the horse
    const suds = this.bath.suds;
    if (suds) {
      suds.visible = true;
      const pos = suds.geometry.attributes.position as THREE.BufferAttribute;
      for (let i = 0; i < pos.count; i++) {
        const ang = this.t * 1.7 + i * 0.9;
        const r = 0.4 + (i % 5) * 0.18;
        pos.setXYZ(
          i,
          a.pos.x + Math.cos(ang) * r + Math.sin(this.t * 3 + i) * 0.1,
          a.pos.y + 0.5 + (i % 7) * 0.18 + Math.sin(this.t * 5 + i) * 0.08,
          a.pos.z + Math.sin(ang) * r * 0.7,
        );
      }
      pos.needsUpdate = true;
    }
    // short rinse — coat clears over ~2.2s
    const progress = Math.min(1, this.bath.t / 2.2);
    a.rec.needs.cleanliness = this.bath.startClean + (100 - this.bath.startClean) * progress;
    const dirt = Math.max(0, (1 - progress) * Math.max(0.12, 1 - this.bath.startClean / 100));
    a.model.setCondition(dirt, a.rec.fancy / 100 + progress * 0.25);

    if (this.bath.t >= 2.2) {
      a.rec.needs.cleanliness = this.bath.startClean;
      washHorse(a.rec);
      a.model.setCondition(0, a.rec.fancy / 100);
      this.audio.splash();
      this.ui.toast(`${a.rec.name} is squeaky clean (${Math.round(a.rec.needs.cleanliness)}% clean)!`, "good", 3500);
      this.msgs(bump(this.p, "wash"));
      this.requestSave();
      // restore lead so you aren't stuck cross-tied on the pad
      if (this.bath.resumeLed) {
        a.state = "led";
        this.physics.setMoverEnabled(this.horseMover, true);
        this.physics.teleport(this.horseMover, a.pos.x, a.pos.y, a.pos.z);
      } else {
        a.state = "tied";
        this.physics.setMoverEnabled(this.horseMover, false);
      }
      this.bath.active = false;
      this.bath.horse = null;
      this.bath.t = 0;
      this.bath.resumeLed = false;
      if (this.bath.suds) this.bath.suds.visible = false;
      this.bath.sponge?.removeFromParent();
      if (this.carry) this.carry.obj.visible = true;
      this.renderer.domElement.focus?.();
    }
  }

  private standT = 0;
  private tickStand(realDt: number) {
    const st = this.p.stand;
    if (!st.notified && this.p.level >= 3) {
      st.notified = true;
      this.later.push({ t: 2, fn: () => this.ui.toast("Level 3 — you can open your own Farm Stand by the ranch road!", "good", 6000) });
    }
    if (!st.open || !st.stock.length) return;
    this.standT += realDt;
    if (this.standT < STAND_EVERY) return;
    this.standT = 0;
    const line = st.stock[Math.floor(Math.random() * st.stock.length)]!;
    const price = standPrice(line.id);
    line.qty -= 1;
    if (line.qty <= 0) st.stock = st.stock.filter((l) => l !== line);
    st.till += price;
    st.sold += 1;
    if (Math.hypot(this.pos.x - L.farmStand.x, this.pos.z - L.farmStand.z) < 60)
      this.ui.toast(`A customer bought ${itemById(line.id)?.name ?? line.id} at your stand (+${price} in the till).`, "info", 3500);
    this.requestSave();
  }

  // ---------------------------------------------------------------- context buttons

  /** Make an owned horse the active one (the one you lead, brush, mount) */
  private focusHorse(a: HorseActor) {
    const cur = this.activeActor();
    if (cur === a) return;
    if (cur && cur.state === "led") {
      cur.state = "tied";
      this.physics.setMoverEnabled(this.horseMover, false);
    }
    this.p.activeHorseId = a.rec.id;
  }

  private footJump() {
    if (this.swimming) {
      // Leap toward shore — Space works in water so banks are easy to clear
      const f = facing(this.yaw);
      this.playerMover.vy = 7.2;
      this.playerMover.grounded = false;
      const out = new THREE.Vector3();
      this.physics.move(this.playerMover, f.x * 1.1, f.z * 1.1, 1 / 60, out);
      this.pos.copy(out);
      this.avatar.root.position.copy(this.pos);
      return;
    }
    if (!this.playerMover.grounded) return;
    const boost = this.p.person ? this.p.person.strength / 80 : 0;
    this.playerMover.vy = 6.6 + boost;
    this.playerMover.grounded = false;
  }

  private carryingFood() {
    return ["grain_scoop", "hay_flake", "cut_grass", "crop_carrot", "carrot", "apple", "power_grain", "energy_mash", "horse_treat", "sugar"].some((id) => invQty(this.p, id) > 0);
  }

  private syncActions() {
    const list: { id: string; label: string; on?: boolean }[] = [];
    if (this.show) return this.ui.setActions([]);
    if (this.mode === "ride") {
      this.ui.setTouchRiding(true);
      const a = this.activeActor();
      const mv = a?.move ?? "none";
      const g = a?.gait ?? 0;
      return this.ui.setActions([
        { id: "gait1", label: "1 Walk", on: g === 1 && mv === "none" },
        { id: "gait2", label: "2 Trot", on: g === 2 && mv === "none" },
        { id: "gait3", label: "3 Canter", on: g === 3 && mv === "none" },
        { id: "gait4", label: "4 Gallop", on: g === 4 && mv === "none" },
        { id: "gait5", label: "5 Passage", on: mv === "passage" },
        { id: "gait6", label: "6 Piaffe", on: mv === "piaffe" },
        { id: "gait7", label: "7 Pirouette", on: mv === "pirouette" },
        { id: "collected", label: "0 Collect", on: mv === "collected" },
        { id: "dismount", label: "Dismount (D)" },
      ]);
    }
    this.ui.setTouchRiding(false);
    list.push({ id: "run", label: this.runOn ? "Walk" : "Run", on: this.runOn }, { id: "jump", label: "Jump" }, { id: "interact", label: "E", on: !!this.eTarget() });
    const cur = this.current;
    if (cur?.kind === "grain") list.push({ id: "grab", label: "Grab grain" });
    else if (cur?.kind === "hay") list.push({ id: "grab", label: "Grab hay" });
    const h = this.nearestHorse(3.2);
    if (h?.rec.wild) {
      list.push({ id: "pet", label: "Pet (E)" }, { id: "feed", label: "Feed (F)" });
      if (h.rec.bonded >= WILD_MOUNT) list.push({ id: "mount", label: "Mount (M)" });
    } else if (h && h.rec.owned) {
      if (h.state !== "stall" && h.state !== "pasture") list.push({ id: "mount", label: "Mount (M)" });
      list.push({ id: "brush", label: "Brush (B)" }, { id: "water", label: "Water (R)" });
      list.push(h.state === "led" ? { id: "lead", label: "Stop leading", on: true } : { id: "lead", label: "Lead (L)" });
      const inStall = h.state === "stall" && h.rec.stallIndex !== null && this.world.barn.stalls[h.rec.stallIndex]!.inside(this.pos.x, this.pos.z);
      if (this.carryingFood() && (inStall || cur?.kind === "feeder" || h.state !== "stall")) list.push({ id: "feed", label: "Feed (F)" });
    }
    this.ui.setActions(list);
  }

  doAction(id: string) {
    if (this.ui.modalOpen) return;
    switch (id) {
      case "interact":
        this.useE();
        break;
      case "run":
        this.runOn = !this.runOn;
        break;
      case "jump":
        if (this.mode === "foot") this.footJump();
        else this.input.push("jump");
        break;
      case "grab":
        if (this.current && (this.current.kind === "grain" || this.current.kind === "hay")) this.interact(this.current);
        break;
      case "mount": {
        const h = this.nearestHorse(3.2);
        if (h) this.mount(h);
        break;
      }
      case "dismount":
        this.dismount();
        break;
      case "brush": {
        const h = this.nearestHorse(3.2);
        if (h && h.rec.owned && !h.rec.wild) this.focusHorse(h);
        this.brushNearest();
        break;
      }
      case "pet": {
        this.brushNearest();
        break;
      }
      case "lead":
        this.toggleLead();
        break;
      case "feed": {
        const h = this.nearestHorse(3.2);
        const idx = h?.state === "stall" ? h.rec.stallIndex : null;
        if (idx !== null && idx !== undefined) this.fillFeeder(idx);
        else this.feedNearest();
        break;
      }
      case "water":
        this.waterNearest();
        break;
      case "gait1":
      case "gait2":
      case "gait3":
      case "gait4":
      case "gait5":
      case "gait6":
      case "gait7":
      case "collected":
        this.handleActions([id as ActionCmd]);
        break;
    }
    this.syncActions();
  }

  /** Ranch yard mowing: Push Mower from Mark, on foot, grass tall enough */
  private canMow(): boolean {
    if (this.mode !== "foot") return false;
    if (invQty(this.p, "lawn_mower") <= 0) return false;
    if ((this.p.lawnHeight ?? 1) < 0.38) return false;
    if (Math.abs(this.pos.x) > L.ranchFence - 2 || Math.abs(this.pos.z) > L.ranchFence - 2) return false;
    if (this.world.barn.insideTest(this.pos.x, this.pos.z) || this.world.house.insideTest(this.pos.x, this.pos.z)) return false;
    return true;
  }

  private doMow() {
    if (!this.canMow()) {
      if (invQty(this.p, "lawn_mower") <= 0) return this.ui.toast("Buy a Push Mower at Mark's Equipment in town.", "warn");
      if ((this.p.lawnHeight ?? 1) < 0.38) return this.ui.toast("The grass is already short — it grows back overnight.", "warn");
      return this.ui.toast("Mow the ranch yard grass while on foot.", "warn");
    }
    const before = this.p.lawnHeight ?? 1;
    this.p.lawnHeight = Math.max(0.22, before - 0.32);
    grassHeightUniform.value = this.p.lawnHeight;
    const qty = before > 0.75 ? 3 : 2;
    addItem(this.p, "cut_grass", qty);
    bumpStrength(this.p, 0.6);
    this.audio.pick();
    this.requestSave();
    const short = this.p.lawnHeight <= 0.25;
    return this.ui.toast(
      short
        ? `Mowed the lawn short — got ${qty} Cut Grass. Feed horses or sell to Mark. Grows back overnight.`
        : `Cut a swath — got ${qty} Cut Grass. Press E again to keep mowing.`,
      "good",
    );
  }

  /** What E would do on foot: nearby world prompt, else pet a wild / brush owned */
  private eTarget(): "prompt" | "brush" | "pet" | "mow" | null {
    if (this.current) return "prompt";
    if (this.mode !== "foot") return null;
    const h = this.nearestHorse(3.2);
    if (h) {
      if (h.rec.wild) return "pet";
      if (h.rec.owned) {
        if (h.state === "stall" && h.rec.stallIndex !== null && !this.world.barn.stalls[h.rec.stallIndex]!.inside(this.pos.x, this.pos.z)) {
          /* outside closed stall — fall through */
        } else return "brush";
      }
    }
    if (this.canMow()) return "mow";
    return null;
  }

  private useE() {
    const t = this.eTarget();
    if (t === "prompt") this.interact(this.current!);
    else if (t === "pet") this.doAction("pet");
    else if (t === "brush") this.doAction("brush");
    else if (t === "mow") this.doMow();
  }

  private showBrush() {
    if (!this.brushProp) {
      const g = new THREE.Group();
      const back = new THREE.Mesh(new THREE.BoxGeometry(0.07, 0.035, 0.17), new THREE.MeshStandardMaterial({ color: 0x9a6a3a, roughness: 0.6 }));
      g.add(back);
      const strap = new THREE.Mesh(new THREE.BoxGeometry(0.075, 0.012, 0.06), new THREE.MeshStandardMaterial({ color: 0x6a8a5a, roughness: 0.6 }));
      strap.position.y = 0.024;
      g.add(strap);
      const bristles = new THREE.Mesh(new THREE.BoxGeometry(0.064, 0.03, 0.16), new THREE.MeshStandardMaterial({ color: 0x3a2a20, roughness: 1 }));
      bristles.position.y = -0.032;
      g.add(bristles);
      g.position.set(0, -0.09, 0.03);
      this.brushProp = g;
    }
    this.avatar.handR.add(this.brushProp);
    if (this.carry) this.carry.obj.visible = false;
    this.brushT = 2.4;
  }

  private updateBrush(dt: number) {
    if (this.brushT <= 0 || !this.brushProp) return;
    this.brushT -= dt;
    this.brushProp.position.z = 0.03 + Math.sin(this.t * 14) * 0.06;
    if (this.brushT <= 0) {
      this.brushProp.removeFromParent();
      if (this.carry) this.carry.obj.visible = true;
    }
  }

  // ---------------------------------------------------------------- barn chores

  private stallHorse(idx: number): HorseActor | null {
    for (const a of this.horses.values()) if (a.state === "stall" && a.rec.stallIndex === idx && !a.rec.inPasture) return a;
    return null;
  }

  toggleStallDoor(idx: number, it: Interactable) {
    const s = this.world.barn.stalls[idx]!;
    const open = !this.stallDoorOpen[idx];
    if (!open && Math.abs(Math.abs(this.pos.x - L.barn.x) - 2.5) < 0.55 && Math.abs(this.pos.z - it.z) < 1.3) return this.ui.toast("Step clear of the doorway first.");
    this.stallDoorOpen[idx] = open;
    s.setDoor(open);
    this.physics.setTagEnabled(s.doorTag, !open);
    it.label = open ? "Close stall door" : "Open stall door";
    this.audio.door();
  }

  /** Keep stall troughs full and feeders stocked when Barn Auto-Care is installed. */
  private syncAutoCareVisuals(dt: number) {
    if (!this.p.upgrades.includes("upgrade_autocare")) return;
    this.autoCareVisT -= dt;
    if (this.autoCareVisT > 0) return;
    this.autoCareVisT = 2.2;
    for (const a of this.horses.values()) {
      if (!a.rec.owned || a.rec.stallIndex === null || a.rec.inPasture) continue;
      const s = this.world.barn.stalls[a.rec.stallIndex];
      if (!s) continue;
      if (s.getWater() < 0.85) s.setWater(1);
      s.setFeed(true, a.rec.hayToday ? "hay" : "grain");
    }
  }

  fillFeeder(idx: number) {
    const a = this.stallHorse(idx);
    if (!a) return this.ui.toast(`Stall ${idx + 1} is empty — nobody to feed here.`);
    const order: [string, FoodKind][] = [
      ["grain_scoop", "grain"],
      ["hay_flake", "hay"],
      ["cut_grass", "hay"],
      ["crop_carrot", "carrot"],
      ["carrot", "carrot"],
      ["apple", "apple"],
      ["power_grain", "power_grain"],
      ["energy_mash", "energy_mash"],
    ];
    const pick = order.find(([id]) => invQty(this.p, id) > 0);
    if (!pick) return this.ui.toast("Your hands are empty — scoop grain in the Feed Room or grab hay in the Tack & Hay room (E).", "warn");
    takeItem(this.p, pick[0]);
    const s = this.world.barn.stalls[idx]!;
    const look =
      pick[1] === "grain" || pick[1] === "power_grain"
        ? "grain"
        : pick[1] === "carrot"
          ? "carrot"
          : pick[1] === "apple"
            ? "apple"
            : pick[1] === "energy_mash"
              ? "mash"
              : "hay";
    s.setFeed(true, look);
    this.later.push({ t: 45, fn: () => s.setFeed(false) });
    const msg = feedHorse(a.rec, pick[1]);
    this.audio.pick();
    this.audio.nicker();
    this.ui.toast(msg, "good");
    this.msgs(bump(this.p, "feed"));
    this.requestSave();
  }

  fillTrough(idx: number) {
    const s = this.world.barn.stalls[idx]!;
    if (this.hose.held) {
      if (s.getWater() >= 0.95) return this.ui.toast("This trough is already full.");
      s.setWater(1);
      this.sprayT = 2.2;
      this.sprayTo.set(s.trough.x, 0.4, s.trough.z);
      this.audio.pour();
      this.requestSave();
      return this.ui.toast(`Stall ${idx + 1}'s trough fills with water.`, "good");
    }
    const a = this.stallHorse(idx) ?? this.activeActor();
    if (!a || a.rec.wild) return this.ui.toast("Grab the hose to fill this trough, or bring a horse to drink.", "warn");
    if (s.getWater() < 0.1) return this.ui.toast("Trough is empty — grab the hose from the aisle reel first.", "warn");
    if (Math.hypot(a.pos.x - s.trough.x, a.pos.z - s.trough.z) > 4.5) return this.ui.toast(`Bring ${a.rec.name} closer to the trough.`, "warn");
    const sip = Math.min(0.4, s.getWater());
    s.setWater(s.getWater() - sip);
    waterHorse(a.rec, sip * 90);
    this.audio.pour();
    this.msgs(bump(this.p, "water"));
    this.requestSave();
    this.ui.toast(`${a.rec.name} drinks from the stall trough.`, "good");
  }

  private setHoseLabel(label: string) {
    const it = this.world.interactables.find((i) => i.id === "hose");
    if (it) it.label = label;
  }

  private takeHose() {
    const h = this.hose;
    const r = this.world.barn.hoseReel;
    h.held = true;
    h.crumbs = [new THREE.Vector3(r.x, 0.13, r.z + 0.25)];
    const nozzle = new THREE.Group();
    const body = new THREE.Mesh(new THREE.CylinderGeometry(0.022, 0.032, 0.2, 10), new THREE.MeshStandardMaterial({ color: 0xf0c020, roughness: 0.4 }));
    body.rotation.x = Math.PI / 2;
    body.position.z = 0.08;
    nozzle.add(body);
    const grip = new THREE.Mesh(new THREE.BoxGeometry(0.03, 0.1, 0.03), new THREE.MeshStandardMaterial({ color: 0x2a2a2a, roughness: 0.6 }));
    grip.position.y = -0.04;
    nozzle.add(grip);
    nozzle.position.set(0, -0.08, 0.02);
    this.avatar.handR.add(nozzle);
    h.nozzle = nozzle;
    this.setHoseLabel("Hang the hose back up");
    this.ui.toast("Got the hose! Walk it into a stall and press E at the little trough.", "good");
  }

  private dropHose(msg?: string) {
    const h = this.hose;
    if (!h.held) return;
    h.held = false;
    h.nozzle?.removeFromParent();
    h.nozzle = null;
    if (h.mesh) {
      h.mesh.removeFromParent();
      h.mesh.geometry.dispose();
      h.mesh = null;
    }
    h.crumbs = [];
    this.setHoseLabel("Take the hose");
    if (msg) this.ui.toast(msg);
  }

  private updateChores(dt: number) {
    for (const l of this.later) l.t -= dt;
    const due = this.later.filter((l) => l.t <= 0);
    if (due.length) {
      this.later = this.later.filter((l) => l.t > 0);
      for (const l of due) l.fn();
    }
    this.syncAutoCareVisuals(dt);
    this.updateHose();
    this.updateBrush(dt);
    this.updateBath(dt);
    if (this.sprayT > 0) {
      this.sprayT -= dt;
      if (!this.spray) {
        this.spray = new THREE.Mesh(
          new THREE.CylinderGeometry(0.018, 0.05, 1, 8, 1, true),
          new THREE.MeshStandardMaterial({ color: 0x9ad8f0, transparent: true, opacity: 0.6, roughness: 0.05 }),
        );
        this.scene.add(this.spray);
      }
      const from = new THREE.Vector3();
      (this.hose.nozzle ?? this.avatar.handR).getWorldPosition(from);
      const d = this.sprayTo.clone().sub(from);
      const len = d.length();
      this.spray.visible = this.sprayT > 0 && len > 0.05;
      this.spray.position.copy(from).addScaledVector(d, 0.5);
      this.spray.scale.set(1, len, 1);
      this.spray.quaternion.setFromUnitVectors(new THREE.Vector3(0, 1, 0), d.normalize());
    } else if (this.spray) this.spray.visible = false;
  }

  private updateHose() {
    const h = this.hose;
    if (!h.held) return;
    if (this.mode === "ride") return this.dropHose("The hose reeled itself back in.");
    const here = new THREE.Vector3(this.pos.x, heightAt(this.pos.x, this.pos.z) + 0.13, this.pos.z);
    const c = h.crumbs;
    if (c.length > 1 && here.distanceTo(c[c.length - 2]!) < 0.7) c.pop();
    else if (here.distanceTo(c[c.length - 1]!) > 0.9) c.push(here.clone());
    let len = here.distanceTo(c[c.length - 1]!);
    for (let i = 1; i < c.length; i++) len += c[i]!.distanceTo(c[i - 1]!);
    if (len > 90) return this.dropHose("The hose won't stretch any farther — it reeled back in.");
    const r = this.world.barn.hoseReel;
    const hand = new THREE.Vector3();
    this.avatar.handR.getWorldPosition(hand);
    const raw = [new THREE.Vector3(r.x, r.y - 0.25, r.z), new THREE.Vector3(r.x, 0.5, r.z + 0.12), ...c, here, hand];
    const pts: THREE.Vector3[] = [];
    for (const v of raw) if (!pts.length || v.distanceTo(pts[pts.length - 1]!) > 0.12) pts.push(v);
    if (pts.length < 2) return;
    const curve = new THREE.CatmullRomCurve3(pts, false, "centripetal");
    const geo = new THREE.TubeGeometry(curve, Math.min(260, pts.length * 6), 0.026, 6, false);
    if (h.mesh) {
      h.mesh.geometry.dispose();
      h.mesh.geometry = geo;
    } else {
      h.mesh = new THREE.Mesh(geo, this.hoseMat);
      h.mesh.castShadow = true;
      h.mesh.frustumCulled = false;
      this.scene.add(h.mesh);
    }
  }

  /** Show what the player is carrying in their right hand */
  private syncCarry() {
    const want = this.mode !== "foot" || this.hose.held ? null : invQty(this.p, "grain_scoop") > 0 ? "grain" : invQty(this.p, "hay_flake") > 0 ? "hay" : null;
    if ((this.carry?.kind ?? null) === want) return;
    this.carry?.obj.removeFromParent();
    this.carry = null;
    if (!want) return;
    const obj = new THREE.Group();
    if (want === "hay") {
      const flake = new THREE.Mesh(new THREE.BoxGeometry(0.34, 0.12, 0.24), new THREE.MeshStandardMaterial({ color: 0xe0c47a, roughness: 0.95 }));
      flake.position.set(0, -0.08, 0.1);
      obj.add(flake);
    } else {
      const scoop = new THREE.Mesh(new THREE.CylinderGeometry(0.075, 0.065, 0.14, 14, 1, true), new THREE.MeshStandardMaterial({ color: 0xb8bec4, metalness: 0.7, roughness: 0.35, side: THREE.DoubleSide }));
      scoop.rotation.x = Math.PI / 2;
      scoop.position.set(0, -0.06, 0.12);
      obj.add(scoop);
      const grain = new THREE.Mesh(new THREE.CircleGeometry(0.07, 14), new THREE.MeshStandardMaterial({ color: 0xd8b060, roughness: 0.95 }));
      grain.position.set(0, -0.02, 0.12);
      grain.rotation.x = -Math.PI / 2;
      obj.add(grain);
    }
    this.avatar.handR.add(obj);
    this.carry = { kind: want, obj };
  }

  /** Advance the main story chain and award side quests as their conditions are met */
  private checkStory() {
    const p = this.p;
    const step = MAIN_QUESTS[p.mainStep];
    if (step && step.done(p)) {
      p.mainStep++;
      if (step.coins) addCoins(p, step.coins);
      if (step.coins || step.xp) this.ui.toast(`Main quest complete: ${step.title}${step.coins ? `  +${step.coins} coins` : ""}${step.xp ? `  +${step.xp} XP` : ""}`, "good", 4500);
      if (step.xp) this.msgs(addXp(p, step.xp));
      const next = MAIN_QUESTS[p.mainStep];
      if (next) this.ui.toast(`Next: ${next.title} — ${next.blurb}`, "info", 5000);
      this.requestSave();
    }
    for (const q of SIDE_QUESTS) {
      if (p.sideDone.includes(q.id) || !q.done(p)) continue;
      p.sideDone.push(q.id);
      addCoins(p, q.coins);
      this.ui.toast(`Side quest complete: ${q.title}  +${q.coins} coins  +${q.xp} XP`, "good", 4500);
      this.msgs(addXp(p, q.xp));
      this.requestSave();
    }
  }

  clearDebris(id: string) {
    if (this.p.debrisCleared.includes(id)) return;
    this.p.debrisCleared.push(id);
    this.world.debris.get(id)!.visible = false;
    bumpStrength(this.p, 1.2);
    if (this.p.person) {
      this.p.person.emotion = Math.min(100, this.p.person.emotion + 3);
    }
    this.audio.chop();
    this.msgs(bump(this.p, "clear"));
    const left = DEBRIS_SPOTS.length - this.p.debrisCleared.length;
    if (left > 0) this.ui.toast(`Cleared! ${left} pile${left === 1 ? "" : "s"} left.`, "good");
    else {
      this.world.weeds.visible = false;
      this.ui.toast("The yard is clean again. Mark's Equipment in town sells barn paint.", "good", 5000);
    }
    this.requestSave();
  }

  private gather(it: Interactable) {
    const node = String(it.data?.node ?? it.id);
    const r = this.world.places.resources.find((x) => x.id === node);
    if (!r) return;
    const p = this.p;
    const gem = r.res === "ruby" || r.res === "sapphire" || r.res === "emerald" || r.res === "crystal";
    if (gem && invQty(p, "pickaxe") <= 0) return this.ui.toast("You need a pickaxe from Mark's Equipment.", "warn");
    let qty = 1;
    if (r.res === "wood" && invQty(p, "axe") > 0) qty = 2;
    if (r.res === "apple") qty = 2;
    addItem(p, r.res, qty);
    p.harvestedToday.push(node);
    r.mesh.visible = false;
    if (r.res === "wood" || gem) this.audio.chop();
    else this.audio.pick();
    const key: Record<string, CounterKey> = {
      wood: "gather_wood",
      herb: "gather_herb",
      mushroom: "gather_herb",
      crystal: "gather_crystal",
      ruby: "gather_gem",
      sapphire: "gather_gem",
      emerald: "gather_gem",
      shell: "gather_shell",
      apple: "apples",
    };
    this.msgs(bump(p, key[r.res]!, qty));
    this.ui.toast(`+${qty} ${r.res}`, "good");
    this.requestSave();
  }

  // ---------------------------------------------------------------- shows

  enterShow(key: keyof Courses) {
    if (this.show) return;
    const p = this.p;
    if (this.mode !== "ride") return this.ui.toast("Mount up to enter (M).", "warn");
    const a = this.activeActor()!;
    const ready = a.rec.needs.hunger < 30 ? "too hungry" : a.rec.needs.thirst < 30 ? "too thirsty" : a.rec.needs.energy < 25 ? "too tired" : "";
    if (ready) return this.ui.toast(`${a.rec.name} is ${ready} to compete. Care for them first.`, "warn");
    const entryKey = `${key}`;
    if (p.showsEnteredToday.includes(entryKey)) return this.ui.toast("You've already ridden this class today. Come back tomorrow!", "warn");
    const course = this.world.courses[key];
    const far = key === "highland" || key === "riverside";
    p.showsEnteredToday.push(entryKey);
    this.show = new ShowRun(course, far);
    const s = course.start;
    a.pos.set(s.x, heightAt(s.x, s.z), s.z);
    a.yaw = s.yaw;
    a.gait = 0;
    a.speed = 0;
    this.physics.teleport(this.horseMover, s.x, a.pos.y + 0.05, s.z);
    this.camYaw = s.yaw;
    this.audio.setMusic(true, "show");
    this.audio.chime();
    this.ui.bannerText(this.show.label(), 2500);
    this.ui.toast(this.show.message, "info", 6000);
    if (course.kind === "racing") {
      for (let i = 0; i < 3; i++) {
        const coats = ["chestnut", "morgan_black", "dappleGrey"];
        const m = new HorseModel(coats[i]!, "thoroughbred", "english_race");
        const r = new Avatar(npcDress({ male: i === 1, skin: i === 2 ? 0x5a3828 : 0xf2d0b8, hair: i === 1 ? "short" : "bun", hairColor: 0x3a2416, shirt: "silks", pants: "breeches_white", shoes: "paddock" }));
        m.seat.add(r.root);
        r.root.position.y = -r.hipY;
        r.setHelmet(true, [0xe04a5a, 0x3a7ac8, 0x6ac04a][i]!);
        this.scene.add(m.root);
        this.showRivals.push({ model: m, rider: r });
      }
    }
  }

  private updateShow(dt: number) {
    const s = this.show;
    if (!s) {
      this.guide.visible = false;
      return;
    }
    const a = this.activeActor();
    if (!a || this.mode !== "ride") {
      this.endShow(true);
      return;
    }
    const done = s.update({ x: a.pos.x, z: a.pos.z, air: a.pos.y - heightAt(a.pos.x, a.pos.z), speed: a.speed, gait: GAITS[a.gait]!, move: a.move, dt }, a.rec);
    this.ui.setShowHud(s.hud());
    if (s.phase === "countdown" && s.countLabel && s.countLabel !== this.lastCountBanner) {
      this.lastCountBanner = s.countLabel;
      this.ui.bannerText(s.countLabel, s.countLabel === "Go!" ? 900 : 1100);
      this.audio.chime();
    } else if (s.phase !== "countdown") this.lastCountBanner = null;
    const tgt = s.target();
    this.guide.visible = !!tgt && s.phase !== "done" && s.phase !== "countdown";
    if (tgt) this.guide.position.set(tgt.x, heightAt(tgt.x, tgt.z) + 3.2 + Math.sin(this.t * 4) * 0.2, tgt.z);
    const tmp = new THREE.Vector3();
    s.rivals.forEach((r, i) => {
      const rv = this.showRivals[i];
      if (!rv) return;
      s.rivalPos(r, tmp);
      const c = this.world.courses.racing;
      const ang = Math.atan2(tmp.z - c.center.z, tmp.x - c.center.x);
      rv.model.root.position.copy(tmp);
      rv.model.root.rotation.y = -(ang + Math.PI / 2);
      rv.model.update(dt, { gait: "gallop", lead: "left", speed: r.speed, turn: -0.15, jumpT: -1, swim: false, graze: false, move: "none" });
      rv.rider.update(dt, { mode: "ride", gaitPhase: rv.model.gaitPhase, gait: "gallop", twoPoint: 1, lean: -0.1 });
    });
    if (done) this.finishShow(s, a);
  }

  private finishShow(s: ShowRun, a: HorseActor) {
    const p = this.p;
    const weekly = p.clock.weekday === 5;
    const r = showRewards(s.place, s.finalScore, s.far);
    const coins = Math.round(r.coins * (weekly ? 1.5 : 1));
    addCoins(p, coins);
    const msgs = addXp(p, r.xp);
    msgs.push(...recordShowScore(p, s.kind, s.finalScore));
    p.ribbons.push({ day: p.clock.dayIndex, kind: s.kind, venue: s.venue, place: s.place, score: s.finalScore });
    msgs.push(...bump(p, "shows"));
    a.rec.needs.energy = Math.max(0, a.rec.needs.energy - 12);
    a.rec.stats.specialty[s.kind] = Math.min(99, a.rec.stats.specialty[s.kind] + 1);
    this.audio.levelUp();
    const ribbon = ["", "🥇 Blue ribbon — 1st place!", "🥈 Red ribbon — 2nd", "🥉 Yellow ribbon — 3rd", "White ribbon — 4th"][s.place] ?? "Thanks for riding";
    this.menus.result(s, ribbon, coins, r.xp, weekly);
    this.msgs(msgs);
    this.endShow(false);
    this.requestSave();
  }

  endShow(abandon: boolean) {
    if (!this.show) return;
    if (abandon) this.show.cleanup();
    this.show = null;
    this.ui.setShowHud(null);
    this.guide.visible = false;
    this.audio.setMusic(true, "home");
    for (const r of this.showRivals) {
      r.model.dispose();
      r.model.root.removeFromParent();
    }
    this.showRivals = [];
  }

  // ---------------------------------------------------------------- day, save, hud

  sleep() {
    const p = this.p;
    const h = p.clock.hour;
    if (h > 6 && h < 19) return this.ui.toast("It's too early to sleep. Come back after 7 PM.", "warn");
    this.doSleep(h, false);
  }

  /** Clock hit midnight while awake — fade out, rest until 7 AM, morning report */
  private autoSleepAtMidnight() {
    if (this.sleeping) return;
    this.ui.closeModal();
    this.ui.toast("It's midnight — you head to bed.", "good", 2800);
    // Hour is ~0 just after the day rolled; grow crops for a full night's rest
    this.doSleep(0, true);
  }

  private sleeping = false;
  private doSleep(fromHour: number, forcedMidnight: boolean) {
    if (this.sleeping) return;
    this.sleeping = true;
    if (this.mode === "ride") this.dismount(true);
    void this.ui.fade(1, 700).then(() => {
      const p = this.p;
      const mins = forcedMidnight ? 8 * 60 : ((24 - fromHour + 7) % 24) * 60;
      for (const hr of ownedHorses(p)) hr.needs.energy = Math.min(100, hr.needs.energy + 40);
      const before = p.clock.dayIndex;
      p.clock.sleepUntil(7);
      for (const pl of p.plots) if (pl.seedId) pl.grown = Math.min(pl.need, pl.grown + mins * (pl.watered ? 1.5 : 1) * (pl.nutrients ? 1.3 : 1));
      restPerson(p, "sleep");
      // Midnight already advanced dayIndex via tick — still show morning report
      if (forcedMidnight || p.clock.dayIndex !== before) this.dayRolled(true);
      this.save(true);
      this.sleeping = false;
      void this.ui.fade(0, 900);
    });
  }

  private dayRolled(slept: boolean) {
    const before = seasonOf(Math.max(1, this.p.clock.dayIndex - 1));
    const report = newDay(this.p);
    for (const pl of this.p.plots) pl.watered = false;
    // Meadow grows overnight after a mow
    this.p.lawnHeight = Math.min(1, (this.p.lawnHeight ?? 1) + 0.38);
    this.syncHorses();
    this.syncResources();
    this.syncCrops();
    this.applyRanchState();
    for (const a of this.horses.values()) if (a.state === "wild") this.placeIdle(a);
    const now = seasonOf(this.p.clock.dayIndex);
    if (now !== before) this.ui.toast(`${seasonLabel(this.p.clock.dayIndex)} has arrived on the farm.`, "good", 5000);
    this.menus.morning(report, slept);
  }

  requestSave() {
    this.saveSoon = 1.5;
  }

  save(indicator: boolean) {
    this.saveT = 0;
    this.saveSoon = -1;
    const ok = savePlayer(this.p);
    if (ok && indicator) this.ui.saved();
    return ok;
  }

  quit() {
    this.save(false);
    this.stop();
    this.onQuit();
  }

  msgs(list: string[]) {
    for (const m of list) {
      const lvl = m.startsWith("Level");
      this.ui.toast(m, "good", lvl ? 5000 : 3600);
      if (lvl) {
        this.audio.levelUp();
        this.applyRanchState();
      } else this.audio.coin();
    }
    if (list.length) this.requestSave();
  }

  private updatePlace() {
    const x = this.pos.x;
    const z = this.pos.z;
    let name = "Countryside";
    let loc: Locale = "farm";
    if (this.world.house.insideTest(x, z)) {
      name = "Farmhouse";
      loc = "house";
    } else if (this.world.barn.insideTest(x, z)) {
      name = `${this.p.farmName} Barn`;
      loc = "barn";
      markExplored(this.p, "barn");
    } else if (this.world.places.shopAt(x, z)) {
      name = this.world.places.shopAt(x, z)!;
      loc = "house";
    } else if (Math.hypot(x - L.town.x, z - L.town.z) < L.town.r + 8) {
      name = "Willow Creek Town";
      loc = "town";
      markExplored(this.p, "town");
    } else if (Math.abs(x) < L.ranchFence && Math.abs(z) < L.ranchFence) name = this.p.farmName;
    else {
      const r = REGIONS.find((rg) => x > rg.rect.x0 && x < rg.rect.x1 && z > rg.rect.z0 && z < rg.rect.z1);
      if (r) {
        name = r.name;
        loc =
          r.id === "beach" || r.id === "underwater"
            ? "beach"
            : r.id === "forest" || r.id === "dark_forest"
              ? "forest"
              : r.id === "caves" || r.id === "mines"
                ? "cave"
                : r.id === "show_grounds" || r.id === "racetrack"
                  ? "show"
                  : "farm";
        if (markExplored(this.p, r.id)) {
          this.ui.toast(`Discovered ${r.name}! +20 XP`, "good");
          this.msgs(addXp(this.p, 20));
        }
      } else {
        const w = WILDS.find((rg) => x > rg.rect.x0 && x < rg.rect.x1 && z > rg.rect.z0 && z < rg.rect.z1);
        if (w) {
          name = w.name;
          loc = w.locale;
          if (markExplored(this.p, w.id)) {
            this.ui.toast(`Discovered ${w.name}! +20 XP`, "good");
            this.msgs(addXp(this.p, 20));
          }
        }
      }
    }
    if (name !== this.placeName) {
      this.placeName = name;
      this.ui.setPlace(name);
    }
    if (loc !== this.locale) {
      this.locale = loc;
      this.audio.setLocale(loc);
    }
  }

  private updateHud() {
    const p = this.p;
    this.ui.setStats(p.coins, p.level, p.xp, xpForLevel(p.level), p.name);
    this.ui.setClock(p.clock.label(seasonLabel(p.clock.dayIndex)), this.world.sky.daylight() < 0.4);
    if (!p.person) p.person = { stamina: 100, emotion: 80, temperature: 55, strength: 20 };
    delete (p.person as { energy?: number }).energy;
    const g = p.person;
    const tempColor = g.temperature < 30 ? "#6aa0e8" : g.temperature > 78 ? "#e86040" : "#5ab86a";
    const nearHorse = !!(this.mode === "ride" ? this.activeActor() : this.nearestHorse(6));
    this.ui.setPerson(p.name.split(" ")[0] || "You", [
      { label: "Stamina", value: g.stamina, color: g.stamina < 20 ? "#e0605a" : g.stamina < 45 ? "#e8b060" : "#6ac0e8" },
      { label: "Mood", value: g.emotion, color: g.emotion < 35 ? "#c070a0" : "#e88ab0" },
      { label: "Temp", value: g.temperature, color: tempColor },
      { label: "Strength", value: g.strength, color: "#c8a060" },
    ], nearHorse);
    this.ui.setQuests(p.quests.filter((q) => !q.done).slice(0, 5).map((q) => ({ title: q.title, progress: questProgressText(q), done: q.done })));
    const a = this.mode === "ride" ? this.activeActor() : this.nearestHorse(6);
    if (a) {
      const n = a.rec.needs;
      const bars = a.rec.wild
        ? [{ label: "Trust", value: a.rec.bonded, color: "#e88ab0" }]
        : [
            { label: "Food", value: n.hunger },
            { label: "Water", value: n.thirst },
            { label: "Clean", value: n.cleanliness },
            { label: "Energy", value: n.energy },
            { label: "Happy", value: n.happiness },
          ];
      const note = a.rec.wild
        ? `Wild · ${wildTemperLabel(a.rec)} — E pet · F feed${a.rec.bonded >= WILD_MOUNT ? " · M mount" : ""}${a.rec.bonded >= WILD_ADOPT ? " · barn Adopt" : ""} · walk calmly`
        : this.mode === "ride"
          ? "D dismount (halt first)"
          : "F feed · R water · B brush · L lead · M mount · D dismount";
      this.ui.setHorse(`${a.rec.name}${a.rec.wild ? " (wild)" : ""}`, bars, note);
    } else this.ui.setHorse(null);
    if (this.mode === "ride") {
      const r = this.activeActor()!;
      const gname = r.move !== "none" ? `${GAITS[r.gait]} · ${r.move}` : r.gait >= 3 ? `${GAITS[r.gait]} (${r.lead} lead)` : GAITS[r.gait]!;
      this.ui.setGait(gname[0]!.toUpperCase() + gname.slice(1), r.speed * 2.237, this.sprint, "Sprint (Shift)");
    } else this.ui.setGait(null);
    this.current = this.findInteractable();
    const act = this.activeActor();
    let prompt = this.current ? this.promptFor(this.current) : null;
    const near = this.nearestHorse(3.2);
    if (!prompt && this.mode === "foot" && near?.rec.wild) {
      const t = Math.round(near.rec.bonded);
      if (near.rec.bonded >= WILD_ADOPT)
        prompt = `E pet · F feed · M mount ${near.rec.name} (${t}%) — barn Adopt sign for a stall`;
      else if (near.rec.bonded >= WILD_MOUNT)
        prompt = `E pet · F feed · M mount ${near.rec.name} (${t}% — adopt at barn at ${WILD_ADOPT}%)`;
      else prompt = `E pet · F feed ${near.rec.name} (${t}% trust — mount at ${WILD_MOUNT}%)`;
    } else if (!prompt && this.mode === "foot" && act && act.pos.distanceTo(this.pos) < 3 && act.state !== "stall" && act.state !== "pasture")
      prompt = `E brush · F feed · M mount ${act.rec.name} · L ${act.state === "led" ? "stop leading" : "lead"}`;
    if (!prompt && this.mode === "ride" && act && act.speed < 0.6) prompt = "D — dismount";
    if (!prompt && this.canMow()) prompt = "E — Mow the grass (Push Mower)";
    else if (!prompt && this.mode === "foot" && invQty(this.p, "lawn_mower") > 0 && (this.p.lawnHeight ?? 1) < 0.38 && Math.abs(this.pos.x) < L.ranchFence && Math.abs(this.pos.z) < L.ranchFence && !this.world.barn.insideTest(this.pos.x, this.pos.z) && !this.world.house.insideTest(this.pos.x, this.pos.z))
      prompt = "Lawn is short — grass grows back overnight";
    this.ui.prompt(prompt);
    this.drawMinimap();
  }

  private drawMinimap() {
    const c = this.ui.minimap;
    const g = c.getContext("2d")!;
    const N = c.width;
    g.clearRect(0, 0, N, N);
    g.save();
    g.beginPath();
    g.arc(N / 2, N / 2, N / 2 - 2, 0, Math.PI * 2);
    g.clip();
    const span = 150;
    const scale = N / span;
    const base = this.miniBase!;
    const k = base.width / (WORLD_HALF * 2);
    const sx = (this.pos.x - span / 2 + WORLD_HALF) * k;
    const sz = (this.pos.z - span / 2 + WORLD_HALF) * k;
    g.imageSmoothingEnabled = true;
    g.drawImage(base, sx, sz, span * k, span * k, 0, 0, N, N);
    const toMap = (x: number, z: number) => [N / 2 + (x - this.pos.x) * scale, N / 2 + (z - this.pos.z) * scale] as const;
    for (const r of REGIONS) {
      if (this.regionOpen(r.id)) continue;
      const [x0, z0] = toMap(r.rect.x0, r.rect.z0);
      const [x1, z1] = toMap(r.rect.x1, r.rect.z1);
      g.fillStyle = "rgba(60,40,70,0.35)";
      g.fillRect(x0, z0, x1 - x0, z1 - z0);
    }
    const dot = (x: number, z: number, col: string, r = 3) => {
      const [mx, mz] = toMap(x, z);
      g.fillStyle = col;
      g.beginPath();
      g.arc(mx, mz, r, 0, Math.PI * 2);
      g.fill();
    };
    for (const n of this.npcs) dot(n.x, n.z, "#7a5ac8", 2.5);
    for (const a of this.horses.values()) dot(a.pos.x, a.pos.z, a.rec.wild ? "#e8a040" : "#c0506a", 3);
    for (const it of this.world.interactables) if (it.kind === "shop") dot(it.x, it.z, "#ffd84a", 3);
    if (this.show) {
      const t = this.show.target();
      if (t) dot(t.x, t.z, "#ffe066", 4);
    }
    g.restore();
    g.save();
    g.translate(N / 2, N / 2);
    g.rotate(-this.yaw + Math.PI / 2);
    g.fillStyle = "#fff";
    g.strokeStyle = "#b03a48";
    g.lineWidth = 2;
    g.beginPath();
    g.moveTo(0, -8);
    g.lineTo(5, 6);
    g.lineTo(-5, 6);
    g.closePath();
    g.fill();
    g.stroke();
    g.restore();
    g.strokeStyle = "rgba(255,255,255,0.9)";
    g.lineWidth = 3;
    g.beginPath();
    g.arc(N / 2, N / 2, N / 2 - 2, 0, Math.PI * 2);
    g.stroke();
    g.fillStyle = "#fff";
    g.font = "bold 12px sans-serif";
    g.fillText("N", N / 2 - 4, 14);
  }

  /** First arrival after the move: stand in the yard facing the barn */
  arrive() {
    this.teleportPlayer(-3, 21);
    this.yaw = Math.PI / 2;
    this.camYaw = this.yaw;
    const h = activeHorse(this.p);
    this.ui.bannerText(`Welcome to ${this.p.farmName}`, 4200);
    setTimeout(() => this.ui.toast(`${h.name} is waiting in stall ${(h.stallIndex ?? 0) + 1}. Walk into the barn and press E at the stall.`, "info", 7000), 2500);
    setTimeout(() => this.ui.toast("The yard is a mess. Clear the 4 junk piles (E) to start restoring the farm.", "info", 7000), 6000);
    setTimeout(() => this.ui.toast("There's a letter in the mailbox by the house.", "info", 6000), 10000);
  }

  teleportPlayer(x: number, z: number) {
    const y = heightAt(x, z);
    this.pos.set(x, y, z);
    this.physics.teleport(this.playerMover, x, y + 0.1, z);
    this.avatar.root.position.copy(this.pos);
  }

  /** Travel to a discovered place. Returns an error message, or null on success. */
  fastTravel(id: string): string | null {
    const spot = FAST_TRAVEL.find((s) => s.id === id);
    if (!spot) return "Unknown place.";
    if (!spot.starter && !this.p.explored.includes(spot.id)) {
      return "Discover that place by riding or walking there first, then you can fast travel back.";
    }
    if (this.show) return "Finish the show first.";
    if (this.mode === "ride") {
      const a = this.activeActor();
      if (a && (a.speed > 0.6 || a.airT > 0)) return "Halt and dismount before fast traveling.";
      this.dismount(true);
    }
    this.dropHose?.();
    // led horses come along
    const led = [...this.horses.values()].find((a) => a.state === "led");
    this.teleportPlayer(spot.x, spot.z);
    this.yaw = 0;
    this.camYaw = 0;
    if (led) {
      const lx = spot.x - 1.5;
      const lz = spot.z - 1.2;
      led.pos.set(lx, heightAt(lx, lz), lz);
      this.physics.setMoverEnabled(this.horseMover, true);
      this.physics.teleport(this.horseMover, lx, led.pos.y, lz);
    }
    this.ui.toast(`Traveled to ${spot.name}.`, "good");
    this.requestSave();
    return null;
  }

  /** Starter spots + places the player has physically discovered */
  travelUnlocked() {
    return FAST_TRAVEL.filter((s) => s.starter || this.p.explored.includes(s.id));
  }

  /** Expose for menus */
  get hourNow() {
    return this.p.clock.hour;
  }
  get minutesNow() {
    return absMinutes(this.p);
  }
  get wild() {
    return wildHorses(this.p);
  }
}
