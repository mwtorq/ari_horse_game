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
import { GAIT_LABEL, GAIT_SPEED, type GaitId } from "./gaits.ts";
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
  private camDist = 7.0;
  private phase = { t: 0 };
  private grounded = true;
  private clock = new THREE.Clock();
  private running = false;
  private facing = new THREE.Vector3(0, 0, 1);
  private camFwd = new THREE.Vector3();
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
  private frameLookDX = 0;
  private frameLookDY = 0;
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
    this.renderer.toneMapping = THREE.ACESFilmicToneMapping;
    this.renderer.toneMappingExposure = 1.18;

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
      palette: PALETTES.dappleGrey,
      breed: "morgan",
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
    const look = consumeLook(this.input.state);
    this.frameLookDX = look.dx;
    this.frameLookDY = look.dy;
    // Apply camera look once per frame (not per physics substep)
    this.camYaw -= this.frameLookDX * 0.0038;
    this.camPitch = clamp(this.camPitch - this.frameLookDY * 0.0026, 0.12, 0.72);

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

  /** Camera forward on XZ — where the horse should go when moving */
  private cameraSteerDir(): THREE.Vector3 {
    // Camera world offset uses (cos camYaw, sin camYaw); into-shot is opposite.
    this.camFwd.set(-Math.cos(this.camYaw), 0, -Math.sin(this.camYaw));
    if (this.camFwd.lengthSq() < 1e-6) this.camFwd.set(0, 0, 1);
    else this.camFwd.normalize();
    return this.camFwd;
  }

  /** Match mesh +X after Y rotation θ */
  private facingFromYaw(yaw: number, out: THREE.Vector3) {
    out.set(Math.cos(yaw), 0, -Math.sin(yaw));
    return out;
  }

  private yawFromDir(dir: THREE.Vector3) {
    // Invert facingFromYaw: cos=x, −sin=z
    return Math.atan2(-dir.z, dir.x);
  }

  private physicsStep(dt: number) {
    const st = this.input.state;

    for (const cmd of consumeGaitCmds(st)) {
      this.gait = applyGaitCommand(this.gait, cmd);
    }

    const steer = this.cameraSteerDir();
    const targetYaw = this.yawFromDir(steer);

    // ←/→ (and A/D) steer; mouse look also aims the horse while moving.
    const manual = st.turn;

    if (this.gait !== "halt") {
      let yawErr = wrapAngle(targetYaw - this.horseYaw);
      // Arrow steer is primary; camera aim blends in
      yawErr = yawErr * 0.45 + manual * 1.1;
      const maxStep =
        TURN_RATE *
        (this.gait === "walk" ? 1.25 : this.gait === "trot" ? 1.05 : 0.9) *
        dt;
      this.horseYaw += clamp(yawErr, -maxStep, maxStep);
    } else if (Math.abs(manual) > 0.05) {
      this.horseYaw += manual * TURN_RATE * 1.1 * dt;
    } else if (Math.abs(this.frameLookDX) > 0.5) {
      const yawErr = wrapAngle(targetYaw - this.horseYaw);
      this.horseYaw += clamp(yawErr, -TURN_RATE * 0.45 * dt, TURN_RATE * 0.45 * dt);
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
    // Critically-ish damped speed chase — no impulse stacking
    const accel = this.gait === "halt" ? 8 : 5.5;
    this.smoothSpeed += (target - this.smoothSpeed) * (1 - Math.exp(-accel * dt));

    let vy = lv.y;
    if (this.grounded) {
      // Settle vertical bounce
      vy *= Math.exp(-12 * dt);
      if (Math.abs(vy) < 0.05) vy = 0;

      if (consumeJump(st) && this.gait !== "halt") {
        vy = JUMP_IMPULSE * 0.85;
        this.grounded = false;
      } else {
        consumeJump(st);
      }
    } else {
      consumeJump(st);
    }

    // Set horizontal velocity directly along facing (collisions still resolve in world.step)
    const vx = this.facing.x * this.smoothSpeed;
    const vz = this.facing.z * this.smoothSpeed;
    this.horseBody.setLinvel({ x: vx, y: vy, z: vz }, true);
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

function wrapAngle(a: number) {
  while (a > Math.PI) a -= Math.PI * 2;
  while (a < -Math.PI) a += Math.PI * 2;
  return a;
}
