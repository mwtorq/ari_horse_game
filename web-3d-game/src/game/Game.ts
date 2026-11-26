import * as THREE from "three";
import RAPIER from "@dimforge/rapier3d-compat";
import { buildEnvironment } from "./environment.ts";
import {
  animateHorse,
  createHorseMesh,
  createPlayerAvatar,
  PALETTES,
  type HorseRig,
} from "./horseMesh.ts";
import {
  applyGaitCommand,
  consumeActionCmds,
  consumeGaitCmds,
  consumeJump,
  consumeLook,
  createInput,
  type InputState,
} from "./input.ts";
import { GAIT_LABEL, GAIT_SPEED, isLeadGait, type GaitId } from "./gaits.ts";
import { AmbientAudio } from "./audio.ts";
import { TrailFx } from "./particles.ts";
import { nearestPlace, type Place } from "./locations.ts";
import {
  activeHorse,
  addCoins,
  addItem,
  addXp,
  hasUnlock,
  invQty,
  loadPlayer,
  markExplored,
  savePlayer,
  takeItem,
  tickPlayerWorld,
  tryBreed,
  tryBuyHorse,
  tryTame,
  unlock,
  type PlayerState,
} from "./systems/playerState.ts";
import {
  brushHorse,
  feedHorse,
  firstEmptyStall,
  washHorse,
  waterHorse,
} from "./systems/horses.ts";
import { completeQuest, nextOpenQuest, questProgress } from "./systems/quests.ts";
import { CROP_SELL, itemById, itemsForShop, SHOP_LABELS } from "./systems/shops.ts";
import type { ShopId, ShopItem, ShowKind } from "./systems/types.ts";
import {
  fastGrowPlot,
  harvestPlot,
  nearestPlot,
  nutrientPlot,
  plantSeed,
  tickPlots,
  waterPlot,
} from "./systems/farming.ts";
import {
  gaitAllowedInShow,
  placeForShow,
  showAllowsGallop,
  showAllowsSprint,
  showRewards,
  tryStartShow,
  updateShow,
  WEEKLY_SHOW_ROTATION,
  type ShowSession,
} from "./systems/shows.ts";
const JUMP_IMPULSE = 9.5;
const TURN_RATE = 2.15;
const MESH_Y = 0.88;
const NEAR_HORSE = 4.2;
const FOOT_SPEED = 2.6;

export class Game {
  private renderer: THREE.WebGLRenderer;
  private scene = new THREE.Scene();
  private camera: THREE.PerspectiveCamera;
  private world!: RAPIER.World;
  private horseBody!: RAPIER.RigidBody;
  private horseCollider!: RAPIER.Collider;
  private rig!: HorseRig;
  private playerAvatar!: THREE.Group;
  private input!: { state: InputState; dispose: () => void };
  private audio = new AmbientAudio();
  private fx!: TrailFx;
  private horseYaw = 0;
  private camYaw = 0;
  private camPitch = 0.32;
  private camDist = 5.6;
  private phase = { t: 0 };
  private grounded = true;
  private clock = new THREE.Clock();
  private running = false;
  private facing = new THREE.Vector3(0, 0, 1);
  private tmp = new THREE.Vector3();
  private camTarget = new THREE.Vector3();
  private camDesired = new THREE.Vector3();
  private lookDesired = new THREE.Vector3();
  private meshQuat = new THREE.Quaternion();
  private canvas: HTMLCanvasElement;
  private gait: GaitId = "halt";
  private smoothSpeed = 0;
  private accum = 0;
  private readonly fixedDt = 1 / 60;
  private bodyBob = 0;
  private leadStride = 0;
  private toastTimer = 0;
  private player!: PlayerState;
  private leading = false;
  private show: ShowSession | null = null;
  private shopOpen: ShopId | null = null;
  private saveTimer = 0;
  private hemi!: THREE.HemisphereLight;
  private sun!: THREE.DirectionalLight;
  private horseWorldPos = new THREE.Vector3();
  private playerPos = new THREE.Vector3();
  private playerYaw = 0;
  private jumpPressed = false;
  private fastTurnPressed = false;

  constructor(canvas: HTMLCanvasElement) {
    this.canvas = canvas;
    this.renderer = new THREE.WebGLRenderer({
      canvas,
      antialias: true,
      powerPreference: "high-performance",
    });
    this.renderer.setPixelRatio(Math.min(window.devicePixelRatio, 1.75));
    this.renderer.setSize(window.innerWidth, window.innerHeight);
    this.renderer.shadowMap.enabled = true;
    this.renderer.shadowMap.type = THREE.PCFShadowMap;
    this.renderer.outputColorSpace = THREE.SRGBColorSpace;
    this.renderer.toneMapping = THREE.ACESFilmicToneMapping;
    this.renderer.toneMappingExposure = 1.35;

    this.camera = new THREE.PerspectiveCamera(
      50,
      window.innerWidth / window.innerHeight,
      0.15,
      320,
    );
  }

  async start() {
    await RAPIER.init();
    this.world = new RAPIER.World({ x: 0, y: -18, z: 0 });
    this.world.timestep = this.fixedDt;

    this.player = loadPlayer();
    // Fresh morning: start dismounted at house; horse waits at barn
    this.player.mounted = false;

    const env = buildEnvironment(this.scene);
    this.fx = new TrailFx(this.scene);
    this.hemi = this.scene.children.find((c) => c instanceof THREE.HemisphereLight) as THREE.HemisphereLight;
    this.sun = this.scene.children.find(
      (c) => c instanceof THREE.DirectionalLight && (c as THREE.DirectionalLight).castShadow,
    ) as THREE.DirectionalLight;

    const groundBody = this.world.createRigidBody(RAPIER.RigidBodyDesc.fixed());
    this.world.createCollider(
      RAPIER.ColliderDesc.cuboid(env.groundSize / 2, 0.5, env.groundSize / 2)
        .setTranslation(0, -0.5, 0)
        .setFriction(1.0),
      groundBody,
    );

    for (const c of env.colliders) {
      const body = this.world.createRigidBody(
        RAPIER.RigidBodyDesc.fixed().setTranslation(c.x, c.y, c.z),
      );
      this.world.createCollider(
        RAPIER.ColliderDesc.cuboid(c.hx, c.hy, c.hz).setFriction(0.5).setRestitution(0),
        body,
      );
    }

    const ah = activeHorse(this.player);
    const palette = PALETTES[ah.coat] ?? PALETTES.lychee!;
    this.rig = createHorseMesh({
      palette,
      breed: (ah.breed as "arabian") ?? "arabian",
      withRider: true,
      withEnglishTack: true,
    });
    this.scene.add(this.rig.root);
    // Horse starts at barn
    this.horseWorldPos.set(0, 1.12, -6);
    this.horseYaw = -Math.PI / 2;

    this.playerAvatar = createPlayerAvatar();
    this.playerAvatar.scale.setScalar(1.05);
    this.scene.add(this.playerAvatar);
    this.playerPos.set(env.spawn.x, 0, env.spawn.z);
    this.playerYaw = env.spawn.yaw;
    this.camYaw = this.playerYaw;

    const spawnQ = new THREE.Quaternion().setFromAxisAngle(
      new THREE.Vector3(0, 1, 0),
      this.horseYaw,
    );
    const rbDesc = RAPIER.RigidBodyDesc.dynamic()
      .setTranslation(this.horseWorldPos.x, this.horseWorldPos.y, this.horseWorldPos.z)
      .setRotation({ x: spawnQ.x, y: spawnQ.y, z: spawnQ.z, w: spawnQ.w })
      .setLinearDamping(0.2)
      .setAngularDamping(8)
      .setCanSleep(false)
      .setCcdEnabled(true);
    this.horseBody = this.world.createRigidBody(rbDesc);
    this.horseCollider = this.world.createCollider(
      RAPIER.ColliderDesc.cuboid(0.55, 0.55, 0.22)
        .setFriction(0.9)
        .setRestitution(0)
        .setDensity(2.2),
      this.horseBody,
    );
    this.horseBody.setEnabledRotations(false, true, false, true);

    this.syncMountVisuals();

    this.input = createInput(this.canvas);
    this.bindShopUi();

    window.addEventListener("resize", this.onResize);
    const unlockAudio = () => {
      void this.audio.unlock();
      window.removeEventListener("pointerdown", unlockAudio);
      window.removeEventListener("keydown", unlockAudio);
    };
    window.addEventListener("pointerdown", unlockAudio);
    window.addEventListener("keydown", unlockAudio);

    document.getElementById("loader")?.classList.add("hidden");
    setTimeout(() => document.getElementById("prompt")?.classList.add("fade"), 14000);

    this.showToast("Good morning — feed & water Lychee at the barn (F / R).");
    this.running = true;
    this.clock.start();
    this.loop();
  }

  private bindShopUi() {
    document.getElementById("shop-close")?.addEventListener("click", () => this.closeShop());
    document.getElementById("shop-modal")?.addEventListener("click", (e) => {
      if (e.target === document.getElementById("shop-modal")) this.closeShop();
    });
  }

  private onResize = () => {
    this.camera.aspect = window.innerWidth / window.innerHeight;
    this.camera.updateProjectionMatrix();
    this.renderer.setSize(window.innerWidth, window.innerHeight);
  };

  private loop = () => {
    if (!this.running) return;
    requestAnimationFrame(this.loop);
    const dt = Math.min(this.clock.getDelta(), 0.05);
    const look = consumeLook(this.input.state);
    this.camYaw -= look.dx * 0.0038;
    this.camPitch = clamp(this.camPitch - look.dy * 0.0026, 0.12, 0.72);

    tickPlayerWorld(this.player, dt);
    tickPlots(this.player.farm);
    this.applyDaylight();

    this.accum += dt;
    let steps = 0;
    while (this.accum >= this.fixedDt && steps < 4) {
      this.physicsStep(this.fixedDt);
      this.accum -= this.fixedDt;
      steps++;
    }
    if (this.accum > this.fixedDt) this.accum = 0;
    this.renderStep(dt);
    this.renderer.render(this.scene, this.camera);

    this.saveTimer += dt;
    if (this.saveTimer > 8) {
      this.saveTimer = 0;
      savePlayer(this.player);
    }
  };

  private applyDaylight() {
    const d = this.player.clock.daylight();
    if (this.hemi) this.hemi.intensity = 0.35 + d * 0.55;
    if (this.sun) this.sun.intensity = 0.35 + d * 1.0;
    this.renderer.toneMappingExposure = 0.85 + d * 0.55;
  }

  private facingFromYaw(yaw: number, out: THREE.Vector3) {
    out.set(Math.cos(yaw), 0, -Math.sin(yaw));
    return out;
  }

  private nearHorse(): boolean {
    const hx = this.player.mounted
      ? this.horseBody.translation().x
      : this.horseWorldPos.x;
    const hz = this.player.mounted
      ? this.horseBody.translation().z
      : this.horseWorldPos.z;
    const px = this.player.mounted ? hx : this.playerPos.x;
    const pz = this.player.mounted ? hz : this.playerPos.z;
    return Math.hypot(px - hx, pz - hz) < NEAR_HORSE || this.player.mounted;
  }

  private syncMountVisuals() {
    if (this.player.mounted) {
      this.playerAvatar.visible = false;
      if (this.rig.rider) this.rig.rider.visible = true;
    } else {
      this.playerAvatar.visible = true;
      if (this.rig.rider) this.rig.rider.visible = false;
      this.playerAvatar.position.set(this.playerPos.x, 0, this.playerPos.z);
      this.playerAvatar.rotation.y = this.playerYaw;
    }
  }

  private physicsStep(dt: number) {
    const st = this.input.state;
    this.jumpPressed = false;
    this.fastTurnPressed = false;

    for (const cmd of consumeActionCmds(st)) {
      this.handleAction(cmd);
    }

    for (const cmd of consumeGaitCmds(st)) {
      if (!this.player.mounted) continue;
      let next = applyGaitCommand(this.gait, cmd);
      if (this.show) {
        next = gaitAllowedInShow(this.show.kind, next);
        if (!showAllowsGallop(this.show.kind) && next === "gallop") next = "canter";
      }
      this.gait = next;
    }

    if (this.player.mounted) {
      this.mountedPhysics(dt, st);
    } else {
      this.footPhysics(dt, st);
      // Keep horse parked
      this.horseBody.setLinvel({ x: 0, y: this.horseBody.linvel().y, z: 0 }, true);
      this.horseBody.setTranslation(
        { x: this.horseWorldPos.x, y: this.horseWorldPos.y, z: this.horseWorldPos.z },
        true,
      );
    }

    this.world.step();

    if (this.player.mounted) {
      const clean = new THREE.Quaternion().setFromAxisAngle(
        new THREE.Vector3(0, 1, 0),
        this.horseYaw,
      );
      this.horseBody.setRotation(
        { x: clean.x, y: clean.y, z: clean.z, w: clean.w },
        true,
      );
      const t = this.horseBody.translation();
      this.horseWorldPos.set(t.x, t.y, t.z);
    }
  }

  private mountedPhysics(dt: number, st: InputState) {
    const manual = st.turn;
    const horse = activeHorse(this.player);
    let turnBoost = 1;
    if (this.show?.kind === "barrel" && this.fastTurnPressed) turnBoost = 3.2;
    turnBoost *= 0.7 + horse.stats.turn / 150;

    if (Math.abs(manual) > 0.04) {
      const turnScale =
        this.gait === "halt"
          ? 1.15
          : this.gait === "walk"
            ? 1.25
            : this.gait === "trot"
              ? 1.05
              : this.gait === "canter"
                ? 0.88
                : 0.72;
      this.horseYaw += manual * TURN_RATE * turnScale * turnBoost * dt;
    }

    const q = new THREE.Quaternion().setFromAxisAngle(
      new THREE.Vector3(0, 1, 0),
      this.horseYaw,
    );
    this.horseBody.setRotation({ x: q.x, y: q.y, z: q.z, w: q.w }, true);
    this.facingFromYaw(this.horseYaw, this.facing);

    const t = this.horseBody.translation();
    const ray = new RAPIER.Ray({ x: t.x, y: t.y + 0.35, z: t.z }, { x: 0, y: -1, z: 0 });
    const hit = this.world.castRay(ray, 1.4, true, undefined, undefined, this.horseCollider);
    this.grounded = hit !== null && hit.timeOfImpact < 1.15;

    const lv = this.horseBody.linvel();
    let target = GAIT_SPEED[this.gait];
    // Sprint (energy) — locked in jumping/dressage
    const canSprint =
      st.sprint &&
      this.gait !== "halt" &&
      (!this.show || showAllowsSprint(this.show.kind)) &&
      horse.needs.energy > 8;
    if (canSprint) {
      target *= 1.35;
      horse.needs.energy = Math.max(0, horse.needs.energy - 8 * dt);
    }
    // Hunger/thirst soft cap
    if (horse.needs.hunger < 25 || horse.needs.thirst < 25) target *= 0.7;

    const accel =
      this.gait === "halt" ? 9 : this.gait === "walk" ? 6 : this.gait === "trot" ? 5.2 : 3.5;
    this.smoothSpeed += (target - this.smoothSpeed) * (1 - Math.exp(-accel * dt));

    if (isLeadGait(this.gait) && this.smoothSpeed > 1.2) {
      const strideHz = this.gait === "canter" ? 1.55 : 2.05;
      this.leadStride = (this.leadStride + dt * strideHz) % 1;
    } else if (!isLeadGait(this.gait)) {
      this.leadStride = 0;
    }

    const jump = consumeJump(st);
    if (jump) this.jumpPressed = true;
    const vx = this.facing.x * this.smoothSpeed;
    const vz = this.facing.z * this.smoothSpeed;

    if (this.grounded) {
      let vy = lv.y * Math.exp(-10 * dt);
      if (Math.abs(vy) < 0.04) vy = 0;
      if (isLeadGait(this.gait) && this.smoothSpeed > 2) {
        const u = this.leadStride;
        if (this.gait === "canter") {
          const susp = u > 0.68 && u < 0.92 ? Math.sin(((u - 0.68) / 0.24) * Math.PI) : 0;
          vy += susp * 0.55;
        } else {
          vy += Math.max(0, Math.sin(u * Math.PI * 2)) * 0.35;
        }
      }
      this.horseBody.setLinvel({ x: vx, y: vy, z: vz }, true);
      if (jump && (!this.show || this.show.kind !== "jumping")) {
        this.horseBody.applyImpulse({ x: 0, y: JUMP_IMPULSE, z: 0 }, true);
        this.grounded = false;
        horse.needs.energy = Math.max(0, horse.needs.energy - 4);
      } else if (jump && this.show?.kind === "jumping" && this.show.jumpWindow) {
        this.horseBody.applyImpulse({ x: 0, y: JUMP_IMPULSE * 0.85, z: 0 }, true);
        this.grounded = false;
      }
    } else {
      this.horseBody.setLinvel({ x: vx, y: lv.y, z: vz }, true);
    }
    this.horseBody.setAngvel({ x: 0, y: 0, z: 0 }, true);
  }

  private footPhysics(dt: number, st: InputState) {
    if (Math.abs(st.turn) > 0.04) this.playerYaw += st.turn * 2.4 * dt;
    this.facingFromYaw(this.playerYaw, this.facing);
    let spd = FOOT_SPEED;
    const now = performance.now() / 1000;
    if (this.player.playerBuffs.speedUntil > now) spd *= 1.35;
    if (st.sprint || this.player.playerBuffs.sprintUntil > now) spd *= 1.45;
    const mz = st.moveZ;
    this.playerPos.x += this.facing.x * mz * spd * dt;
    this.playerPos.z += this.facing.z * mz * spd * dt;
    this.smoothSpeed = Math.abs(mz) * spd;
    this.gait = "halt";
    if (this.leading) {
      // Lead horse toward player slowly
      const hx = this.horseWorldPos.x;
      const hz = this.horseWorldPos.z;
      const dx = this.playerPos.x - hx;
      const dz = this.playerPos.z - hz;
      const d = Math.hypot(dx, dz);
      if (d > 2.2) {
        this.horseWorldPos.x += (dx / d) * 2.1 * dt;
        this.horseWorldPos.z += (dz / d) * 2.1 * dt;
        this.horseYaw = Math.atan2(-dz, dx);
      }
    }
    consumeJump(st); // discard jumps on foot
  }

  private handleAction(cmd: string) {
    const horse = activeHorse(this.player);
    const place = this.currentPlace();

    if (cmd === "fastTurn") {
      this.fastTurnPressed = true;
      return;
    }

    if (cmd === "dismount") {
      if (!this.player.mounted) return;
      if (this.gait !== "halt" && this.smoothSpeed > 0.4) {
        this.showToast("Halt before dismounting (↓ or H).");
        return;
      }
      this.player.mounted = false;
      const t = this.horseBody.translation();
      this.horseWorldPos.set(t.x, t.y, t.z);
      this.playerPos.set(t.x + Math.cos(this.horseYaw) * -1.2, 0, t.z + Math.sin(this.horseYaw) * 1.2);
      this.playerYaw = this.horseYaw;
      this.smoothSpeed = 0;
      this.gait = "halt";
      this.syncMountVisuals();
      this.showToast("Dismounted.");
      return;
    }

    if (cmd === "mount") {
      if (this.player.mounted) return;
      if (!this.nearHorse()) {
        this.showToast("Get closer to your horse to mount.");
        return;
      }
      this.player.mounted = true;
      this.leading = false;
      this.horseBody.setTranslation(
        { x: this.horseWorldPos.x, y: this.horseWorldPos.y, z: this.horseWorldPos.z },
        true,
      );
      this.syncMountVisuals();
      this.showToast(`Mounted ${horse.name}.`);
      return;
    }

    if (!this.nearHorse() && (cmd === "feed" || cmd === "brush" || cmd === "lead" || cmd === "water" || cmd === "wash")) {
      this.showToast("Move near your horse first.");
      return;
    }

    if (cmd === "feed") {
      const special = invQty(this.player, "boost_grain") > 0;
      const treat = invQty(this.player, "horse_treat") > 0;
      if (special && takeItem(this.player, "boost_grain")) feedHorse(horse, "special");
      else if (treat && takeItem(this.player, "horse_treat")) feedHorse(horse, "treat");
      else feedHorse(horse, "grain"); // free grain at barn / anywhere for playability
      horse.bonded = Math.min(100, horse.bonded + 1);
      this.tryComplete("trail_feed");
      this.showToast(`Fed ${horse.name}.`);
      return;
    }

    if (cmd === "water") {
      const special = invQty(this.player, "boost_water") > 0 && takeItem(this.player, "boost_water");
      waterHorse(horse, !!special);
      this.tryComplete("trail_feed");
      this.showToast(`Watered ${horse.name}.`);
      return;
    }

    if (cmd === "brush") {
      brushHorse(horse);
      this.tryComplete("trail_brush");
      this.showToast(`Brushed ${horse.name}.`);
      return;
    }

    if (cmd === "wash") {
      washHorse(horse);
      this.showToast(`Washed ${horse.name}.`);
      return;
    }

    if (cmd === "lead") {
      if (this.player.mounted) {
        this.showToast("Dismount to lead.");
        return;
      }
      this.leading = !this.leading;
      this.showToast(this.leading ? "Leading…" : "Released lead.");
      // Tame wild if leading + bonded
      if (!this.leading && horse.wild) {
        const msg = tryTame(this.player, horse.id);
        this.showToast(msg);
      }
      return;
    }

    if (cmd === "pasture") {
      if (!place || place.id !== "pasture") {
        this.showToast("Take them to the Home Pasture.");
        return;
      }
      horse.inPasture = !horse.inPasture;
      if (horse.inPasture) horse.stallIndex = null;
      else {
        const s = firstEmptyStall(this.player.horses);
        horse.stallIndex = s;
      }
      this.showToast(horse.inPasture ? `${horse.name} turned out.` : `${horse.name} brought in.`);
      return;
    }

    if (cmd === "mine") {
      if (!place || (place.id !== "mines" && place.id !== "caves" && place.id !== "forest")) {
        this.showToast("Explore forest, caves, or mines to gather.");
        return;
      }
      const coins = place.id === "mines" ? 12 + Math.floor(Math.random() * 18) : place.id === "caves" ? 8 + Math.floor(Math.random() * 10) : 4 + Math.floor(Math.random() * 6);
      const xp = place.id === "mines" ? 8 : 5;
      addCoins(this.player, coins);
      const lvl = addXp(this.player, xp);
      this.showToast(`Found resources +${coins} coins` + (lvl ? ` · ${lvl}` : ""));
      this.tryComplete("trail_explore");
      return;
    }

    if (cmd === "interact") {
      this.interactHere();
    }
  }

  private tryComplete(idPrefix: string) {
    const q = completeQuest(this.player.quests, idPrefix);
    if (q) {
      addCoins(this.player, q.rewardCoins);
      const lvl = addXp(this.player, q.rewardXp);
      this.showToast(`Quest done: ${q.title} (+${q.rewardCoins}c)` + (lvl ? ` · ${lvl}` : ""));
    }
  }

  private currentPlace(): Place | null {
    const x = this.player.mounted ? this.horseBody.translation().x : this.playerPos.x;
    const z = this.player.mounted ? this.horseBody.translation().z : this.playerPos.z;
    return nearestPlace(x, z, this.player.unlocks);
  }

  private interactHere() {
    const place = this.currentPlace();
    if (!place) {
      this.showToast("Nothing to use here.");
      return;
    }

    // Farm plots
    if (place.id === "farm_plots") {
      const x = this.player.mounted ? this.horseBody.translation().x : this.playerPos.x;
      const z = this.player.mounted ? this.horseBody.translation().z : this.playerPos.z;
      const plot = nearestPlot(this.player.farm, x, z);
      if (!plot) {
        this.showToast("Stand on a soil bed.");
        return;
      }
      if (plot.stage >= 3) {
        const h = harvestPlot(plot);
        if (h) {
          addItem(this.player, `harvest_${h.seedId}`, 1);
          this.showToast(`Harvested! Sell to Frank (+ready).`);
        }
        return;
      }
      if (!plot.seedId) {
        for (const seed of ["seed_clover", "seed_wheat", "seed_rose"]) {
          if (takeItem(this.player, seed)) {
            plantSeed(plot, seed);
            this.showToast(`Planted ${seed.replace("seed_", "")}.`);
            return;
          }
        }
        this.showToast("Buy seeds from Frank first.");
        return;
      }
      if (invQty(this.player, "fast_grow") > 0 && takeItem(this.player, "fast_grow")) {
        fastGrowPlot(plot);
        this.showToast("Fast grow elixir used.");
        return;
      }
      if (invQty(this.player, "nutrients") > 0 && takeItem(this.player, "nutrients")) {
        nutrientPlot(plot);
        this.showToast("Nutrients added.");
        return;
      }
      waterPlot(plot);
      this.showToast("Watered the plot.");
      return;
    }

    if (place.shop) {
      // Sell harvests at plant shop
      if (place.shop === "plants") {
        let sold = 0;
        for (const [seed, price] of Object.entries(CROP_SELL)) {
          const key = `harvest_${seed}`;
          while (invQty(this.player, key) > 0 && takeItem(this.player, key)) {
            addCoins(this.player, price);
            sold += price;
          }
        }
        if (sold > 0) {
          this.showToast(`Frank bought your crops for ${sold} coins.`);
          this.tryComplete("npc_frank");
        }
      }
      this.openShop(place.shop);
      this.tryComplete("trail_town");
      if (place.shop) this.tryComplete(`npc_`);
      return;
    }

    if (place.show) {
      this.startShow(place.show);
      return;
    }

    // Weekly show hint at home arena
    if (place.id === "arena") {
      const kind = WEEKLY_SHOW_ROTATION[this.player.weeklyShowKindIndex % 4]!;
      this.showToast(`Weekly focus: ${kind}. Travel to the proper arena (E).`);
      return;
    }

    if (place.id === "wash_rack") {
      washHorse(activeHorse(this.player));
      brushHorse(activeHorse(this.player));
      this.showToast("Washed & brushed at the rack.");
      this.tryComplete("trail_brush");
      return;
    }

    if (place.id === "beach") {
      this.showToast("Ocean breeze — swim splash! +happiness");
      activeHorse(this.player).needs.happiness = Math.min(
        100,
        activeHorse(this.player).needs.happiness + 8,
      );
      markExplored(this.player, "beach");
      if (!hasUnlock(this.player, "beach")) unlock(this.player, "beach");
      this.tryComplete("trail_explore");
      return;
    }

    this.showToast(`${place.name}: look around · E for shops/shows.`);
  }

  private openShop(shop: ShopId) {
    this.shopOpen = shop;
    const modal = document.getElementById("shop-modal");
    const title = document.getElementById("shop-title");
    const list = document.getElementById("shop-list");
    if (!modal || !list || !title) return;
    title.textContent = SHOP_LABELS[shop];
    list.innerHTML = "";
    for (const item of itemsForShop(shop)) {
      const row = document.createElement("div");
      row.className = "shop-row";
      row.innerHTML = `<div><strong>${item.name}</strong> · ${item.price}c<div class="meta">${item.desc}</div></div>`;
      const btn = document.createElement("button");
      btn.textContent = "Buy";
      btn.addEventListener("click", () => this.buyItem(item));
      row.appendChild(btn);
      list.appendChild(row);
    }
    modal.classList.remove("hidden");
  }

  private closeShop() {
    if (!this.shopOpen) {
      document.getElementById("shop-modal")?.classList.add("hidden");
      return;
    }
    this.shopOpen = null;
    document.getElementById("shop-modal")?.classList.add("hidden");
  }

  private buyItem(item: ShopItem) {
    if (this.player.coins < item.price) {
      this.showToast("Not enough coins.");
      return;
    }
    // Horse / hire / breed specials
    if (item.effect?.startsWith("buy_horse_")) {
      const tier = Number(item.effect.slice(-1));
      const msg = tryBuyHorse(this.player, tier);
      if (msg.startsWith("No empty")) {
        this.showToast(msg);
        return;
      }
      addCoins(this.player, -item.price);
      this.showToast(msg);
      return;
    }
    if (item.effect?.startsWith("hire_")) {
      const id = item.effect.replace("hire_", "") as "danny" | "joe" | "addie" | "caroline";
      const hand = this.player.stablehands.find((s) => s.id === id);
      if (hand?.hired) {
        this.showToast("Already hired.");
        return;
      }
      addCoins(this.player, -item.price);
      if (hand) hand.hired = true;
      this.showToast(`Hired ${hand?.name ?? id}!`);
      return;
    }
    if (item.effect?.startsWith("breed_")) {
      addCoins(this.player, -item.price);
      const q = item.effect.replace("breed_", "") as "basic" | "quality" | "elite";
      this.showToast(tryBreed(this.player, q));
      return;
    }
    if (item.effect === "unlock_trailer") {
      addCoins(this.player, -item.price);
      this.player.hasTrailer = true;
      unlock(this.player, "far_shows");
      this.showToast("Trailer purchased — far shows unlocked!");
      return;
    }
    if (item.kind === "outfit") {
      addCoins(this.player, -item.price);
      this.player.outfitId = item.id;
      this.showToast(`Wearing ${item.name}.`);
      return;
    }
    if (item.kind === "tack") {
      addCoins(this.player, -item.price);
      this.player.tackId = item.id;
      this.showToast(`Equipped ${item.name}.`);
      return;
    }
    if (item.effect === "player_sprint") {
      addCoins(this.player, -item.price);
      this.player.playerBuffs.sprintUntil = performance.now() / 1000 + 45;
      this.showToast("Sprint snack active!");
      return;
    }
    if (item.effect === "player_speed") {
      addCoins(this.player, -item.price);
      this.player.playerBuffs.speedUntil = performance.now() / 1000 + 60;
      this.showToast("Trail chips — faster on foot!");
      return;
    }
    addCoins(this.player, -item.price);
    addItem(this.player, item.id, 1);
    this.showToast(`Bought ${item.name}.`);
  }

  private startShow(kind: ShowKind) {
    if (!this.player.mounted) {
      this.showToast("Mount up before entering a show.");
      return;
    }
    const need =
      kind === "jumping"
        ? "jump_arena"
        : kind === "dressage"
          ? "dressage_arena"
          : kind === "barrel"
            ? "barrel_arena"
            : "racetrack";
    if (!hasUnlock(this.player, need) && kind !== "racing") {
      // still allow if place unlocked via level
    }
    if (placeForShow(kind) && !hasUnlock(this.player, need as never) && this.player.level < 8) {
      // soft gate already via locations unlock
    }
    const res = tryStartShow(kind, activeHorse(this.player));
    if (!res.ok) {
      this.showToast(res.reason);
      return;
    }
    this.show = res.session;
    this.gait = kind === "jumping" ? "canter" : kind === "dressage" ? "walk" : "trot";
    document.getElementById("show-banner")?.classList.remove("hidden");
    this.updateShowBanner();
    if (kind === "jumping") document.getElementById("jump-meter")?.classList.remove("hidden");
  }

  private updateShowBanner() {
    const el = document.getElementById("show-banner");
    if (!el || !this.show) return;
    el.textContent = this.show.message;
  }

  private renderStep(dt: number) {
    // Show update
    if (this.show && this.show.phase !== "idle") {
      const done = updateShow(this.show, dt, activeHorse(this.player), {
        jumpPressed: this.jumpPressed,
        fastTurnPressed: this.fastTurnPressed,
        speed: this.smoothSpeed,
        gait: this.gait,
      });
      this.updateShowBanner();
      if (this.show.kind === "jumping") {
        const bar = document.getElementById("jump-meter-bar");
        if (bar) bar.style.width = `${this.show.jumpMeter * 100}%`;
      }
      if (done || this.show.phase === "result") {
        if (this.show.phase === "result") {
          const r = showRewards(this.show.score);
          addCoins(this.player, r.coins);
          const lvl = addXp(this.player, r.xp);
          this.showToast(
            `${this.show.kind} score ${this.show.score} · +${r.coins}c +${r.xp}xp` +
              (lvl ? ` · ${lvl}` : ""),
          );
          this.tryComplete("npc_");
          activeHorse(this.player).needs.energy = Math.max(
            5,
            activeHorse(this.player).needs.energy - 12,
          );
          // training bonus from hired hands
          for (const h of this.player.stablehands) {
            if (h.hired && h.showFocus === this.show.kind) {
              activeHorse(this.player).stats.specialty[this.show.kind] = Math.min(
                99,
                activeHorse(this.player).stats.specialty[this.show.kind] + 1.5,
              );
            }
          }
          setTimeout(() => {
            this.show = null;
            document.getElementById("show-banner")?.classList.add("hidden");
            document.getElementById("jump-meter")?.classList.add("hidden");
          }, 2200);
          this.show.phase = "idle";
        }
      }
    }

    if (this.player.mounted) {
      const pos = this.horseBody.translation();
      const r = this.horseBody.rotation();
      this.meshQuat.set(r.x, r.y, r.z, r.w);
      this.rig.root.quaternion.copy(this.meshQuat);
      const speed = Math.hypot(this.horseBody.linvel().x, this.horseBody.linvel().z);
      this.bodyBob = animateHorse(this.rig, this.gait, speed, dt, this.phase);
      this.rig.root.position.set(pos.x, pos.y - MESH_Y + this.bodyBob, pos.z);
      this.updateCamera(dt, pos.x, pos.y, pos.z, speed);
      this.fx.emit(this.tmp.set(pos.x, 0, pos.z), speed, this.facing);
    } else {
      this.rig.root.position.set(
        this.horseWorldPos.x,
        this.horseWorldPos.y - MESH_Y,
        this.horseWorldPos.z,
      );
      this.rig.root.rotation.y = this.horseYaw;
      animateHorse(this.rig, "halt", 0, dt, this.phase);
      this.playerAvatar.position.set(this.playerPos.x, 0, this.playerPos.z);
      this.playerAvatar.rotation.y = this.playerYaw;
      this.updateCamera(dt, this.playerPos.x, 1.0, this.playerPos.z, this.smoothSpeed);
      this.fx.emit(this.tmp.set(this.playerPos.x, 0, this.playerPos.z), 0, this.facing);
    }
    this.fx.update(dt);
    this.audio.setGaitIntensity(this.player.mounted ? this.smoothSpeed : 0);
    this.audio.update(dt);

    this.updateHud(dt);
  }

  private updateCamera(dt: number, x: number, y: number, z: number, speed: number) {
    const dist = this.camDist + Math.min(1.8, speed * 0.12);
    this.camDesired.set(
      x + Math.cos(this.camYaw) * Math.cos(this.camPitch) * dist,
      y + Math.sin(this.camPitch) * dist + 0.85,
      z + Math.sin(this.camYaw) * Math.cos(this.camPitch) * dist,
    );
    this.lookDesired.set(x, y + 1.05, z);
    const camAlpha = 1 - Math.exp(-8 * dt);
    this.camera.position.lerp(this.camDesired, camAlpha);
    this.camTarget.lerp(this.lookDesired, camAlpha);
    this.camera.lookAt(this.camTarget);
  }

  private updateHud(dt: number) {
    const horse = activeHorse(this.player);
    const place = this.currentPlace();
    if (place) {
      this.audio.setLocale(place.locale);
      markExplored(this.player, place.id);
      // Progress unlocks by exploring the road / leveling
      if (place.id === "town_road") unlock(this.player, "town_center");
      if (place.id === "beach" && this.player.level >= 4) unlock(this.player, "beach");
      if (place.id === "forest" && this.player.level >= 5) unlock(this.player, "forest");
    }

    const setText = (id: string, t: string) => {
      const el = document.getElementById(id);
      if (el) el.textContent = t;
    };
    setText("coins", `Coins ${this.player.coins}`);
    setText("xp", `XP ${this.player.xp}`);
    setText("level", `Lv ${this.player.level}/50`);
    setText("clock", this.player.clock.label());
    setText("gait", this.player.mounted ? GAIT_LABEL[this.gait] : "On foot");
    setText(
      "speed",
      `${(this.smoothSpeed * 2.237).toFixed(0)} mph`,
    );
    setText("horse-name", `${horse.name}${horse.inPasture ? " · pasture" : ""}`);
    setText(
      "horse-needs",
      `Hunger ${horse.needs.hunger.toFixed(0)} · Thirst ${horse.needs.thirst.toFixed(0)} · Energy ${horse.needs.energy.toFixed(0)} · Clean ${horse.needs.cleanliness.toFixed(0)}`,
    );
    setText(
      "horse-stats",
      `Jump ${horse.stats.jumping.toFixed(0)} · Spd ${horse.stats.speed.toFixed(0)} · Turn ${horse.stats.turn.toFixed(0)} · Obed ${horse.stats.obedience.toFixed(0)}`,
    );

    const placeName = document.getElementById("place-name");
    const placeHint = document.getElementById("place-hint");
    if (place && placeName && placeHint) {
      placeName.textContent = place.name;
      placeHint.textContent = place.hint;
      // NPC daily auto-complete on visit
      const q = this.player.quests.find(
        (x) => !x.done && x.placeId === place.id && (x.kind === "npc" || x.kind === "daily"),
      );
      if (q && (q.kind === "npc" || q.id.includes("town") || q.id.includes("explore"))) {
        // visit-type completion for place-based npc intros
        if (q.blurb.toLowerCase().includes("visit") || q.blurb.toLowerCase().includes("ride")) {
          q.done = true;
          addCoins(this.player, q.rewardCoins);
          addXp(this.player, q.rewardXp);
          this.showToast(`Quest: ${q.title}`);
        }
      }
    }

    const next = nextOpenQuest(this.player.quests);
    const prog = questProgress(this.player.quests);
    setText("adventure-progress", `${prog.done} / ${prog.total} today`);
    if (next) {
      setText("adventure-title", next.title);
      setText("adventure-blurb", next.blurb);
    } else {
      setText("adventure-title", "Day clear!");
      setText("adventure-blurb", "Free roam · shows · gather · farm · town.");
    }

    // Context action buttons
    const ctx = document.getElementById("context-actions");
    const near = this.nearHorse();
    if (ctx) {
      if (near || place?.shop || place?.show || place?.id === "farm_plots" || place?.id === "wash_rack") {
        ctx.classList.remove("hidden");
      } else ctx.classList.add("hidden");
    }
    const show = (id: string, on: boolean) => {
      document.getElementById(id)?.classList.toggle("hidden", !on);
    };
    show("btn-feed", near && !this.player.mounted);
    show("btn-water", near && !this.player.mounted);
    show("btn-brush", near && !this.player.mounted);
    show("btn-lead", near && !this.player.mounted);
    show("btn-mount", near && !this.player.mounted);
    show(
      "btn-dismount",
      this.player.mounted && this.gait === "halt" && this.smoothSpeed < 0.5,
    );

    void itemById;
    if (this.toastTimer > 0) {
      this.toastTimer -= dt;
      if (this.toastTimer <= 0) document.getElementById("toast")?.classList.add("hidden");
    }
  }

  private showToast(msg: string) {
    const el = document.getElementById("toast");
    if (!el) return;
    el.textContent = msg;
    el.classList.remove("hidden");
    this.toastTimer = 3.0;
  }

  dispose() {
    this.running = false;
    savePlayer(this.player);
    this.input?.dispose();
    window.removeEventListener("resize", this.onResize);
    this.renderer.dispose();
  }
}

function clamp(v: number, a: number, b: number) {
  return Math.max(a, Math.min(b, v));
}
