import RAPIER from "@dimforge/rapier3d-compat";
import * as THREE from "three";
import type { Collider } from "./world/builders.ts";
import { heightfieldData } from "./world/terrain.ts";

export type Mover = {
  body: RAPIER.RigidBody;
  collider: RAPIER.Collider;
  ctrl: RAPIER.KinematicCharacterController;
  /** collider center height above the feet */
  lift: number;
  vy: number;
  grounded: boolean;
};

/** Thin wrapper over Rapier: static world + kinematic character movers + camera rays */
export class Physics {
  world!: RAPIER.World;
  private tagged = new Map<string, RAPIER.Collider[]>();
  private movers = new Set<number>();

  static async create(colliders: Collider[]) {
    await RAPIER.init();
    const p = new Physics();
    p.world = new RAPIER.World({ x: 0, y: -9.81, z: 0 });
    const hf = heightfieldData();
    const ground = p.world.createRigidBody(RAPIER.RigidBodyDesc.fixed());
    p.world.createCollider(RAPIER.ColliderDesc.heightfield(hf.nrows, hf.ncols, hf.heights, { x: hf.size, y: 1, z: hf.size }), ground);
    const fixed = p.world.createRigidBody(RAPIER.RigidBodyDesc.fixed());
    const q = new THREE.Quaternion();
    for (const c of colliders) {
      q.setFromEuler(new THREE.Euler(0, c.rotY ?? 0, c.tilt ?? 0, "YXZ"));
      const desc = RAPIER.ColliderDesc.cuboid(c.hx, c.hy, c.hz).setTranslation(c.x, c.y, c.z).setRotation({ x: q.x, y: q.y, z: q.z, w: q.w });
      const col = p.world.createCollider(desc, fixed);
      if (c.tag) {
        const list = p.tagged.get(c.tag) ?? [];
        list.push(col);
        p.tagged.set(c.tag, list);
      }
    }
    return p;
  }

  setTagEnabled(tag: string, on: boolean) {
    for (const c of this.tagged.get(tag) ?? []) c.setEnabled(on);
  }

  /** Capsule (person) or ball (horse barrel) character */
  addMover(x: number, y: number, z: number, shape: "person" | "horse"): Mover {
    const body = this.world.createRigidBody(RAPIER.RigidBodyDesc.kinematicPositionBased().setTranslation(x, y, z));
    const desc = shape === "person" ? RAPIER.ColliderDesc.capsule(0.5, 0.28) : RAPIER.ColliderDesc.capsule(0.35, 0.5).setRotation({ x: 0, y: 0, z: Math.SQRT1_2, w: Math.SQRT1_2 });
    const lift = shape === "person" ? 0.78 : 0.75;
    desc.setTranslation(0, 0, 0);
    const collider = this.world.createCollider(desc, body);
    body.setTranslation({ x, y: y + lift, z }, true);
    const ctrl = this.world.createCharacterController(0.03);
    ctrl.setUp({ x: 0, y: 1, z: 0 });
    ctrl.enableAutostep(shape === "person" ? 0.35 : 0.3, 0.2, false);
    ctrl.enableSnapToGround(0.45);
    ctrl.setMaxSlopeClimbAngle((52 * Math.PI) / 180);
    ctrl.setMinSlopeSlideAngle((40 * Math.PI) / 180);
    ctrl.setApplyImpulsesToDynamicBodies(false);
    this.movers.add(collider.handle);
    return { body, collider, ctrl, lift, vy: 0, grounded: true };
  }

  /** Horse capsule lies along its facing; keep it aligned with yaw */
  setMoverYaw(m: Mover, yaw: number) {
    const q = new THREE.Quaternion().setFromAxisAngle(new THREE.Vector3(0, 1, 0), yaw);
    m.body.setNextKinematicRotation({ x: q.x, y: q.y, z: q.z, w: q.w });
  }

  /** Move with collision + gravity. Returns feet position. */
  move(m: Mover, dx: number, dz: number, dt: number, out: THREE.Vector3, ignore: Mover[] = []) {
    m.vy = m.grounded && m.vy <= 0 ? -1.5 : m.vy - 22 * dt;
    const skip = new Set(ignore.map((o) => o.collider.handle));
    if (m.vy > 0) m.ctrl.disableSnapToGround();
    else m.ctrl.enableSnapToGround(0.45);
    m.ctrl.computeColliderMovement(m.collider, { x: dx, y: m.vy * dt, z: dz }, undefined, undefined, (c) => !skip.has(c.handle));
    const mv = m.ctrl.computedMovement();
    const t = m.body.translation();
    const nx = t.x + mv.x;
    const ny = t.y + mv.y;
    const nz = t.z + mv.z;
    m.body.setNextKinematicTranslation({ x: nx, y: ny, z: nz });
    m.grounded = m.ctrl.computedGrounded();
    if (m.grounded && m.vy < 0) m.vy = 0;
    out.set(nx, ny - m.lift, nz);
    return out;
  }

  teleport(m: Mover, x: number, y: number, z: number) {
    m.body.setTranslation({ x, y: y + m.lift, z }, true);
    m.body.setNextKinematicTranslation({ x, y: y + m.lift, z });
    m.vy = 0;
  }

  setMoverEnabled(m: Mover, on: boolean) {
    m.collider.setEnabled(on);
  }

  /** Distance along dir until a static hit (characters ignored) */
  rayStatic(from: THREE.Vector3, dir: THREE.Vector3, max: number): number {
    const ray = new RAPIER.Ray({ x: from.x, y: from.y, z: from.z }, { x: dir.x, y: dir.y, z: dir.z });
    const hit = this.world.castRay(ray, max, true, undefined, undefined, undefined, undefined, (c) => !this.movers.has(c.handle));
    return hit ? hit.timeOfImpact : max;
  }

  step(dt: number) {
    this.world.timestep = Math.min(dt, 1 / 30);
    this.world.step();
  }
}
