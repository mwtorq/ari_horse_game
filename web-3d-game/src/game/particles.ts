import * as THREE from "three";

/** Cheap dust puffs + grass kick when moving */
export class TrailFx {
  private dust: THREE.Points;
  private dustVel: Float32Array;
  private dustLife: Float32Array;
  private grass: THREE.Points;
  private grassVel: Float32Array;
  private grassLife: Float32Array;
  private tmp = new THREE.Vector3();

  constructor(scene: THREE.Scene) {
    const dustCount = 80;
    const dustPos = new Float32Array(dustCount * 3);
    this.dustVel = new Float32Array(dustCount * 3);
    this.dustLife = new Float32Array(dustCount);
    const dustGeo = new THREE.BufferGeometry();
    dustGeo.setAttribute("position", new THREE.BufferAttribute(dustPos, 3));
    this.dust = new THREE.Points(
      dustGeo,
      new THREE.PointsMaterial({
        color: 0xcbb892,
        size: 0.35,
        transparent: true,
        opacity: 0.45,
        depthWrite: false,
        sizeAttenuation: true,
      }),
    );
    scene.add(this.dust);

    const gCount = 60;
    const gPos = new Float32Array(gCount * 3);
    this.grassVel = new Float32Array(gCount * 3);
    this.grassLife = new Float32Array(gCount);
    const gGeo = new THREE.BufferGeometry();
    gGeo.setAttribute("position", new THREE.BufferAttribute(gPos, 3));
    this.grass = new THREE.Points(
      gGeo,
      new THREE.PointsMaterial({
        color: 0x6bbb55,
        size: 0.2,
        transparent: true,
        opacity: 0.7,
        depthWrite: false,
        sizeAttenuation: true,
      }),
    );
    scene.add(this.grass);

    for (let i = 0; i < dustCount; i++) this.dustLife[i] = 0;
    for (let i = 0; i < gCount; i++) this.grassLife[i] = 0;
  }

  emit(origin: THREE.Vector3, speed: number, facing: THREE.Vector3) {
    if (speed < 1.5) return;
    const rate = speed > 8 ? 3 : speed > 4 ? 2 : 1;
    for (let n = 0; n < rate; n++) this.spawnDust(origin, facing);
    if (speed > 3) this.spawnGrass(origin, facing);
  }

  private spawnDust(origin: THREE.Vector3, facing: THREE.Vector3) {
    const pos = this.dust.geometry.attributes.position as THREE.BufferAttribute;
    let idx = 0;
    let best = 1;
    for (let i = 0; i < this.dustLife.length; i++) {
      if (this.dustLife[i]! < best) {
        best = this.dustLife[i]!;
        idx = i;
      }
    }
    const back = this.tmp.copy(facing).multiplyScalar(-0.6);
    pos.setXYZ(
      idx,
      origin.x + back.x + (Math.random() - 0.5) * 0.4,
      0.12,
      origin.z + back.z + (Math.random() - 0.5) * 0.4,
    );
    this.dustVel[idx * 3] = (Math.random() - 0.5) * 0.8 + back.x;
    this.dustVel[idx * 3 + 1] = 0.4 + Math.random() * 0.5;
    this.dustVel[idx * 3 + 2] = (Math.random() - 0.5) * 0.8 + back.z;
    this.dustLife[idx] = 1;
    pos.needsUpdate = true;
  }

  private spawnGrass(origin: THREE.Vector3, facing: THREE.Vector3) {
    const pos = this.grass.geometry.attributes.position as THREE.BufferAttribute;
    let idx = 0;
    let best = 1;
    for (let i = 0; i < this.grassLife.length; i++) {
      if (this.grassLife[i]! < best) {
        best = this.grassLife[i]!;
        idx = i;
      }
    }
    pos.setXYZ(
      idx,
      origin.x + (Math.random() - 0.5) * 0.5,
      0.05,
      origin.z + (Math.random() - 0.5) * 0.5,
    );
    this.grassVel[idx * 3] = -facing.x * 0.3 + (Math.random() - 0.5);
    this.grassVel[idx * 3 + 1] = 1.2 + Math.random();
    this.grassVel[idx * 3 + 2] = -facing.z * 0.3 + (Math.random() - 0.5);
    this.grassLife[idx] = 1;
    pos.needsUpdate = true;
  }

  update(dt: number) {
    this.step(
      this.dust,
      this.dustVel,
      this.dustLife,
      dt,
      0.9,
      this.dust.material as THREE.PointsMaterial,
    );
    this.step(
      this.grass,
      this.grassVel,
      this.grassLife,
      dt,
      2.2,
      this.grass.material as THREE.PointsMaterial,
      true,
    );
  }

  private step(
    points: THREE.Points,
    vel: Float32Array,
    life: Float32Array,
    dt: number,
    gravity: number,
    mat: THREE.PointsMaterial,
    bounce = false,
  ) {
    const pos = points.geometry.attributes.position as THREE.BufferAttribute;
    let alive = 0;
    for (let i = 0; i < life.length; i++) {
      if (life[i]! <= 0) continue;
      life[i]! -= dt * 1.4;
      const ix = i * 3;
      vel[ix + 1]! -= gravity * dt;
      pos.setX(i, pos.getX(i) + vel[ix]! * dt);
      pos.setY(i, pos.getY(i) + vel[ix + 1]! * dt);
      pos.setZ(i, pos.getZ(i) + vel[ix + 2]! * dt);
      if (bounce && pos.getY(i) < 0.02) {
        pos.setY(i, 0.02);
        vel[ix + 1]! *= -0.2;
      }
      if (life[i]! > 0) alive++;
      else pos.setY(i, -10);
    }
    pos.needsUpdate = true;
    mat.opacity = alive > 0 ? (points === this.dust ? 0.4 : 0.65) : 0;
  }
}
