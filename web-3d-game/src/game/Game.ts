import * as THREE from "three";
import RAPIER from "@dimforge/rapier3d-compat";
import { buildEnvironment } from "./environment.ts";
import {
  animateHorse,
  createHorseMesh,
  gaitFromSpeed,
  type HorseRig,
} from "./horseMesh.ts";
import {
  consumeJump,
  consumeLook,
  createInput,
  type InputState,
} from "./input.ts";
import { AmbientAudio } from "./audio.ts";
import { TrailFx } from "./particles.ts";

const MAX_FORCE = {
  walk: 36,
  trot: 55,
  canter: 78,
  gallop: 105,
};
const TURN_TORQUE = 18;
const JUMP_IMPULSE = 11;
const HALT_DRAG = 10;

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
  private yaw = 0;
  private camYaw = 0.35;
  private camPitch = 0.28;
  private camDist = 7.2;
  private phase = { t: 0 };
  private grounded = true;
  private clock = new THREE.Clock();
  private running = false;
  private facing = new THREE.Vector3(1, 0, 0);
  private tmp = new THREE.Vector3();
  private camTarget = new THREE.Vector3();
  private camPos = new THREE.Vector3();
  private desiredGaitForce = 0;
  private canvas: HTMLCanvasElement;

  constructor(canvas: HTMLCanvasElement) {
    this.canvas = canvas;
    this.renderer = new THREE.WebGLRenderer({
      canvas,
      antialias: true,
      powerPreference: "high-performance",
    });
    this.renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2));
    this.renderer.setSize(window.innerWidth, window.innerHeight);
    this.renderer.shadowMap.enabled = true;
    this.renderer.shadowMap.type = THREE.PCFShadowMap;
    this.renderer.outputColorSpace = THREE.SRGBColorSpace;
    this.renderer.toneMapping = THREE.ACESFilmicToneMapping;
    this.renderer.toneMappingExposure = 1.05;

    this.camera = new THREE.PerspectiveCamera(
      55,
      window.innerWidth / window.innerHeight,
      0.1,
      250,
    );
  }

  async start() {
    await RAPIER.init();
    this.world = new RAPIER.World({ x: 0, y: -18, z: 0 });

    const env = buildEnvironment(this.scene);
    this.fx = new TrailFx(this.scene);

    // Ground collider (flat approximation — good enough for pasture play)
    const groundBody = this.world.createRigidBody(RAPIER.RigidBodyDesc.fixed());
    this.world.createCollider(
      RAPIER.ColliderDesc.cuboid(env.groundSize / 2, 0.5, env.groundSize / 2).setTranslation(
        0,
        -0.5,
        0,
      ),
      groundBody,
    );

    for (const c of env.colliders) {
      const body = this.world.createRigidBody(
        RAPIER.RigidBodyDesc.fixed().setTranslation(c.x, c.y, c.z),
      );
      this.world.createCollider(
        RAPIER.ColliderDesc.cuboid(c.hx, c.hy, c.hz).setFriction(0.6),
        body,
      );
    }

    // Horse rigid body — capsule-ish cuboid, upright, physics-driven
    this.rig = createHorseMesh();
    this.scene.add(this.rig.root);

    // Face toward the barn (-Z) for a cinematic first view of the farm
    const faceBarn = new THREE.Quaternion().setFromAxisAngle(
      new THREE.Vector3(0, 1, 0),
      -Math.PI / 2,
    );
    const rbDesc = RAPIER.RigidBodyDesc.dynamic()
      .setTranslation(0, 1.2, 8)
      .setRotation({ x: faceBarn.x, y: faceBarn.y, z: faceBarn.z, w: faceBarn.w })
      .setLinearDamping(0.35)
      .setAngularDamping(2.5)
      .setCanSleep(false);
    this.horseBody = this.world.createRigidBody(rbDesc);
    const colDesc = RAPIER.ColliderDesc.cuboid(0.85, 0.7, 0.35)
      .setTranslation(0, 0.05, 0)
      .setFriction(1.2)
      .setRestitution(0.05)
      .setDensity(2.5);
    this.horseCollider = this.world.createCollider(colDesc, this.horseBody);
    // Lock tilt so horse stays upright (character-style)
    this.horseBody.setEnabledRotations(false, true, false, true);

    this.input = createInput(this.canvas);
    this.fx; // created

    window.addEventListener("resize", this.onResize);
    const unlock = () => {
      void this.audio.unlock();
      window.removeEventListener("pointerdown", unlock);
      window.removeEventListener("keydown", unlock);
    };
    window.addEventListener("pointerdown", unlock);
    window.addEventListener("keydown", unlock);

    const loader = document.getElementById("loader");
    loader?.classList.add("hidden");
    const prompt = document.getElementById("prompt");
    setTimeout(() => prompt?.classList.add("fade"), 8000);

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
    this.step(dt);
    this.renderer.render(this.scene, this.camera);
  };

  private step(dt: number) {
    const st = this.input.state;
    const look = consumeLook(st);
    this.camYaw -= look.dx * 0.0035;
    this.camPitch = clamp(this.camPitch - look.dy * 0.0028, 0.08, 0.72);

    // Turn horse with A/D; also slight camera-relative steer when moving
    if (Math.abs(st.turn) > 0.05) {
      this.horseBody.applyTorqueImpulse({ x: 0, y: st.turn * TURN_TORQUE * dt * 60, z: 0 }, true);
    }

    const rot = this.horseBody.rotation();
    const q = new THREE.Quaternion(rot.x, rot.y, rot.z, rot.w);
    this.facing.set(1, 0, 0).applyQuaternion(q).setY(0).normalize();
    this.yaw = Math.atan2(this.facing.z, this.facing.x);

    // Ground check via ray
    const t = this.horseBody.translation();
    const ray = new RAPIER.Ray({ x: t.x, y: t.y, z: t.z }, { x: 0, y: -1, z: 0 });
    const hit = this.world.castRay(ray, 1.35, true, undefined, undefined, this.horseCollider);
    this.grounded = hit !== null && hit.timeOfImpact < 1.15;

    const lv = this.horseBody.linvel();

    // Gait target force from input
    let throttle = st.forward;
    if (st.halt) throttle = 0;

    if (this.grounded) {
      if (st.halt || Math.abs(throttle) < 0.05) {
        // friction halt
        this.horseBody.setLinvel(
          { x: lv.x * (1 - HALT_DRAG * dt), y: lv.y, z: lv.z * (1 - HALT_DRAG * dt) },
          true,
        );
        this.desiredGaitForce = approach(this.desiredGaitForce, 0, dt * 40);
      } else {
        // accelerate toward gait bands
        const want =
          Math.abs(throttle) < 0.35
            ? MAX_FORCE.walk
            : Math.abs(throttle) < 0.6
              ? MAX_FORCE.trot
              : Math.abs(throttle) < 0.85
                ? MAX_FORCE.canter
                : MAX_FORCE.gallop;
        this.desiredGaitForce = approach(this.desiredGaitForce, want * Math.sign(throttle), dt * 55);
        const force = this.desiredGaitForce;
        this.horseBody.applyImpulse(
          {
            x: this.facing.x * force * dt,
            y: 0,
            z: this.facing.z * force * dt,
          },
          true,
        );
        // soft speed caps by gait intent
        const cap =
          Math.abs(throttle) < 0.35
            ? 3.2
            : Math.abs(throttle) < 0.6
              ? 6.2
              : Math.abs(throttle) < 0.85
                ? 10
                : 14;
        const hs = Math.hypot(lv.x, lv.z);
        if (hs > cap) {
          const s = cap / hs;
          this.horseBody.setLinvel({ x: lv.x * s, y: lv.y, z: lv.z * s }, true);
        }
      }

      if (consumeJump(st)) {
        this.horseBody.applyImpulse({ x: 0, y: JUMP_IMPULSE, z: 0 }, true);
        this.grounded = false;
      }
    } else {
      consumeJump(st); // ignore mid-air jump buffer
    }

    this.world.step();

    // Sync mesh
    const pos = this.horseBody.translation();
    const r = this.horseBody.rotation();
    this.rig.root.position.set(pos.x, pos.y - 0.95, pos.z);
    this.rig.root.quaternion.set(r.x, r.y, r.z, r.w);

    const speed = Math.hypot(this.horseBody.linvel().x, this.horseBody.linvel().z);
    animateHorse(this.rig, speed, dt, this.phase);

    // Camera — cinematic follow behind horse with free look orbit
    const orbitYaw = this.yaw + Math.PI + this.camYaw;
    const lookAt = this.camTarget.set(pos.x, pos.y + 1.1, pos.z);
    const dist = this.camDist + Math.min(2.5, speed * 0.12);
    this.camPos.set(
      lookAt.x + Math.cos(orbitYaw) * Math.cos(this.camPitch) * dist,
      lookAt.y + Math.sin(this.camPitch) * dist + 0.6,
      lookAt.z + Math.sin(orbitYaw) * Math.cos(this.camPitch) * dist,
    );
    this.camera.position.lerp(this.camPos, 1 - Math.pow(0.001, dt));
    this.camera.lookAt(lookAt);

    // FX + audio + HUD
    this.facing.set(1, 0, 0).applyQuaternion(this.rig.root.quaternion).setY(0).normalize();
    this.fx.emit(this.tmp.set(pos.x, 0, pos.z), speed, this.facing);
    this.fx.update(dt);
    this.audio.setGaitIntensity(speed);
    this.audio.update(dt);

    const gaitEl = document.getElementById("gait");
    const speedEl = document.getElementById("speed");
    if (gaitEl) gaitEl.textContent = gaitFromSpeed(speed);
    if (speedEl) speedEl.textContent = `${(speed * 2.237).toFixed(0)} mph`;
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

function approach(current: number, target: number, maxDelta: number) {
  if (current < target) return Math.min(current + maxDelta, target);
  return Math.max(current - maxDelta, target);
}
