import * as THREE from "three";
import RAPIER from "@dimforge/rapier3d-compat";
import { buildEnvironment } from "./environment.ts";
import { animateHorse, createHorseMesh, PALETTES, type HorseRig } from "./horseMesh.ts";
import {
  applyGaitCommand,
  consumeGaitCmds,
  consumeJump,
  consumeLook,
  createInput,
  type InputState,
} from "./input.ts";
import { GAIT_LABEL, GAIT_SPEED, isLeadGait, type GaitId } from "./gaits.ts";
import { AmbientAudio } from "./audio.ts";
import { TrailFx } from "./particles.ts";
import { nearestPlace } from "./locations.ts";
import {
  completedCount,
  createAdventures,
  markVisited,
  nextAdventure,
  type Adventure,
} from "./adventures.ts";

const JUMP_IMPULSE = 9.5;
const TURN_RATE = 2.15; // rad/s — gentle trail steering
const MESH_Y = 0.88; // collider center → hoof level

export class Game {
  private renderer: THREE.WebGLRenderer;
  private scene = new THREE.Scene();
  private camera: THREE.PerspectiveCamera;
  private world!: RAPIER.World;
  private horseBody!: RAPIER.RigidBody;
  private horseCollider!: RAPIER.Collider;
  private rig!: HorseRig;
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
  /** Stride phase for canter/gallop physics rock (0..1) — separate from mesh anim phase */
  private leadStride = 0;
  private adventures: Adventure[] = createAdventures();
  private toastTimer = 0;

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
    // Soft fashion-doll look (Closet / Barbie toy lighting)
    this.renderer.toneMapping = THREE.ACESFilmicToneMapping;
    this.renderer.toneMappingExposure = 1.35;

    this.camera = new THREE.PerspectiveCamera(
      50,
      window.innerWidth / window.innerHeight,
      0.15,
      220,
    );
  }

  async start() {
    await RAPIER.init();
    this.world = new RAPIER.World({ x: 0, y: -18, z: 0 });
    this.world.timestep = this.fixedDt;

    const env = buildEnvironment(this.scene);
    this.fx = new TrailFx(this.scene);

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

    this.rig = createHorseMesh({
      palette: PALETTES.lychee,
      breed: "arabian",
      withRider: true,
      withEnglishTack: true,
    });
    this.scene.add(this.rig.root);

    // yaw convention: Three.js Y-rot of mesh +X → (cos θ, 0, −sin θ)
    this.horseYaw = env.spawn.yaw;
    const spawnQ = new THREE.Quaternion().setFromAxisAngle(
      new THREE.Vector3(0, 1, 0),
      this.horseYaw,
    );
    // Camera behind horse: offset (cos camYaw, sin camYaw) = −facing
    // facing(+Z) with θ=−π/2 → camYaw=−π/2 places camera on −Z side
    this.camYaw = this.horseYaw;

    const rbDesc = RAPIER.RigidBodyDesc.dynamic()
      .setTranslation(env.spawn.x, env.spawn.y, env.spawn.z)
      .setRotation({ x: spawnQ.x, y: spawnQ.y, z: spawnQ.z, w: spawnQ.w })
      .setLinearDamping(0.2)
      .setAngularDamping(8)
      .setCanSleep(false)
      .setCcdEnabled(true);
    this.horseBody = this.world.createRigidBody(rbDesc);
    // Slimmer collider reduces wall snags / pops
    this.horseCollider = this.world.createCollider(
      RAPIER.ColliderDesc.cuboid(0.55, 0.55, 0.22)
        .setTranslation(0, 0, 0)
        .setFriction(0.9)
        .setRestitution(0)
        .setDensity(2.2),
      this.horseBody,
    );
    this.horseBody.setEnabledRotations(false, true, false, true);
    this.horseBody.setEnabledTranslations(true, true, true, true);

    this.input = createInput(this.canvas);

    window.addEventListener("resize", this.onResize);
    const unlock = () => {
      void this.audio.unlock();
      window.removeEventListener("pointerdown", unlock);
      window.removeEventListener("keydown", unlock);
    };
    window.addEventListener("pointerdown", unlock);
    window.addEventListener("keydown", unlock);

    document.getElementById("loader")?.classList.add("hidden");
    setTimeout(() => document.getElementById("prompt")?.classList.add("fade"), 12000);

    this.rig.root.position.set(env.spawn.x, env.spawn.y - MESH_Y, env.spawn.z);
    this.rig.root.quaternion.copy(spawnQ);
    this.meshQuat.copy(spawnQ);

    this.running = true;
    this.clock.start();
    this.loop();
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
    // Mouse / look pad → camera only. Never steers or accelerates the horse.
    const look = consumeLook(this.input.state);
    this.camYaw -= look.dx * 0.0038;
    this.camPitch = clamp(this.camPitch - look.dy * 0.0026, 0.12, 0.72);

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
  };

  /** Match mesh +X after Y rotation θ */
  private facingFromYaw(yaw: number, out: THREE.Vector3) {
    out.set(Math.cos(yaw), 0, -Math.sin(yaw));
    return out;
  }

  private physicsStep(dt: number) {
    const st = this.input.state;

    for (const cmd of consumeGaitCmds(st)) {
      this.gait = applyGaitCommand(this.gait, cmd);
    }

    // Keys (and touch steer UI) only — mouse never contributes to turn.
    const manual = st.turn;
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
                : 0.72; // gallop — wider turning radius
      this.horseYaw += manual * TURN_RATE * turnScale * dt;
    }

    const q = new THREE.Quaternion().setFromAxisAngle(
      new THREE.Vector3(0, 1, 0),
      this.horseYaw,
    );
    this.horseBody.setRotation({ x: q.x, y: q.y, z: q.z, w: q.w }, true);
    this.facingFromYaw(this.horseYaw, this.facing);

    const t = this.horseBody.translation();
    const ray = new RAPIER.Ray({ x: t.x, y: t.y + 0.35, z: t.z }, { x: 0, y: -1, z: 0 });
    const hit = this.world.castRay(
      ray,
      1.4,
      true,
      undefined,
      undefined,
      this.horseCollider,
    );
    this.grounded = hit !== null && hit.timeOfImpact < 1.15;

    const lv = this.horseBody.linvel();
    const target = GAIT_SPEED[this.gait];
    // Slower accel into canter/gallop so the step-up feels distinct (not a snap)
    const accel =
      this.gait === "halt"
        ? 9
        : this.gait === "walk"
          ? 6
          : this.gait === "trot"
            ? 5.2
            : this.gait === "canter"
              ? 3.8
              : 3.2;
    this.smoothSpeed += (target - this.smoothSpeed) * (1 - Math.exp(-accel * dt));

    // Canter/gallop stride clock for physics rock (mesh anim keeps its own phase)
    if (isLeadGait(this.gait) && this.smoothSpeed > 1.2) {
      const strideHz = this.gait === "canter" ? 1.55 : 2.05;
      this.leadStride = (this.leadStride + dt * strideHz) % 1;
    } else if (!isLeadGait(this.gait)) {
      this.leadStride = 0;
    }

    const jump = consumeJump(st);
    const vx = this.facing.x * this.smoothSpeed;
    const vz = this.facing.z * this.smoothSpeed;

    if (this.grounded) {
      let vy = lv.y * Math.exp(-10 * dt);
      if (Math.abs(vy) < 0.04) vy = 0;

      // Canter: 3-beat rock — soft lift on suspension third of stride (stable, not bounce-spam)
      // Gallop: flatter 4-beat float with quicker cadence
      if (isLeadGait(this.gait) && this.smoothSpeed > 2) {
        const u = this.leadStride;
        if (this.gait === "canter") {
          // Suspension window ~0.68–0.92 of stride
          const susp = u > 0.68 && u < 0.92 ? Math.sin(((u - 0.68) / 0.24) * Math.PI) : 0;
          vy += susp * 0.55;
        } else {
          const float = Math.max(0, Math.sin(u * Math.PI * 2));
          vy += float * 0.35;
        }
      }

      this.horseBody.setLinvel({ x: vx, y: vy, z: vz }, true);
      if (jump) {
        this.horseBody.applyImpulse({ x: 0, y: JUMP_IMPULSE, z: 0 }, true);
        this.grounded = false;
      }
    } else {
      // Preserve vertical velocity mid-air; only drive horizontal gait speed
      this.horseBody.setLinvel({ x: vx, y: lv.y, z: vz }, true);
    }
    this.horseBody.setAngvel({ x: 0, y: 0, z: 0 }, true);

    this.world.step();

    // Keep upright; preserve our authored yaw (don't adopt solver euler — sign flip)
    const clean = new THREE.Quaternion().setFromAxisAngle(
      new THREE.Vector3(0, 1, 0),
      this.horseYaw,
    );
    this.horseBody.setRotation(
      { x: clean.x, y: clean.y, z: clean.z, w: clean.w },
      true,
    );
  }

  private renderStep(dt: number) {
    const pos = this.horseBody.translation();
    const r = this.horseBody.rotation();

    // Direct sync — laggy lerp was a major jitter source
    this.meshQuat.set(r.x, r.y, r.z, r.w);
    this.rig.root.quaternion.copy(this.meshQuat);

    const speed = Math.hypot(this.horseBody.linvel().x, this.horseBody.linvel().z);
    this.bodyBob = animateHorse(this.rig, this.gait, speed, dt, this.phase);
    this.rig.root.position.set(pos.x, pos.y - MESH_Y + this.bodyBob, pos.z);

    // Smooth camera follow (spring toward desired), look-at slightly smoothed
    const dist = this.camDist + Math.min(1.8, this.smoothSpeed * 0.12);
    this.camDesired.set(
      pos.x + Math.cos(this.camYaw) * Math.cos(this.camPitch) * dist,
      pos.y + Math.sin(this.camPitch) * dist + 0.85,
      pos.z + Math.sin(this.camYaw) * Math.cos(this.camPitch) * dist,
    );
    this.lookDesired.set(pos.x, pos.y + 1.05, pos.z);

    const camAlpha = 1 - Math.exp(-8 * dt);
    this.camera.position.lerp(this.camDesired, camAlpha);
    this.camTarget.lerp(this.lookDesired, camAlpha);
    this.camera.lookAt(this.camTarget);

    this.facingFromYaw(this.horseYaw, this.facing);
    this.fx.emit(this.tmp.set(pos.x, 0, pos.z), speed, this.facing);
    this.fx.update(dt);
    this.audio.setGaitIntensity(this.smoothSpeed);
    this.audio.update(dt);

    const gaitEl = document.getElementById("gait");
    const speedEl = document.getElementById("speed");
    if (gaitEl) gaitEl.textContent = GAIT_LABEL[this.gait];
    if (speedEl) speedEl.textContent = `${(speed * 2.237).toFixed(0)} mph`;

    const place = nearestPlace(pos.x, pos.z);
    const placeName = document.getElementById("place-name");
    const placeHint = document.getElementById("place-hint");
    const placeRoot = document.getElementById("place");
    if (place && placeName && placeHint) {
      placeName.textContent = place.name;
      placeHint.textContent = place.hint;
      placeRoot?.style.setProperty("opacity", "0.95");
      const newly = markVisited(this.adventures, place.id);
      if (newly) this.showToast(`Rescued the day: ${newly.title}`);
    } else if (placeRoot) {
      placeRoot.style.opacity = "0.35";
      if (placeName) placeName.textContent = "Emerald Pasture Ranch";
      if (placeHint) {
        placeHint.textContent = "Follow the trails · help friends across the ranch";
      }
    }

    const next = nextAdventure(this.adventures);
    const advTitle = document.getElementById("adventure-title");
    const advBlurb = document.getElementById("adventure-blurb");
    const advProg = document.getElementById("adventure-progress");
    const done = completedCount(this.adventures);
    if (advProg) advProg.textContent = `${done} / ${this.adventures.length} helped`;
    if (next) {
      if (advTitle) advTitle.textContent = next.title;
      if (advBlurb) advBlurb.textContent = next.blurb;
    } else {
      if (advTitle) advTitle.textContent = "All trails helped!";
      if (advBlurb) {
        advBlurb.textContent =
          "You checked every corner of the ranch — ride free and enjoy the day.";
      }
    }

    if (this.toastTimer > 0) {
      this.toastTimer -= dt;
      if (this.toastTimer <= 0) {
        document.getElementById("toast")?.classList.add("hidden");
      }
    }
  }

  private showToast(msg: string) {
    const el = document.getElementById("toast");
    if (!el) return;
    el.textContent = msg;
    el.classList.remove("hidden");
    this.toastTimer = 2.8;
  }

  dispose() {
    this.running = false;
    this.input?.dispose();
    window.removeEventListener("resize", this.onResize);
    this.renderer.dispose();
  }
}

function clamp(v: number, a: number, b: number) {
  return Math.max(a, Math.min(b, v));
}
