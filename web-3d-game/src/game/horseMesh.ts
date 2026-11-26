import * as THREE from "three";
import { C } from "./colors.ts";

export type HorseRig = {
  root: THREE.Group;
  legs: THREE.Group[];
  neck: THREE.Group;
  head: THREE.Group;
  tail: THREE.Group;
  mane: THREE.Group;
  rider: THREE.Group;
};

/** Stylized procedural Morgan-like horse + rider */
export function createHorseMesh(): HorseRig {
  const root = new THREE.Group();
  root.name = "horse";

  const coat = mat(C.horseCoat, 0.55, 0.35);
  const dark = mat(C.horseDark, 0.5, 0.4);
  const maneMat = mat(C.horseMane, 0.7, 0.25);
  const saddleMat = mat(C.saddle, 0.75, 0.2);

  // Body
  const torso = new THREE.Mesh(new THREE.CapsuleGeometry(0.42, 1.05, 6, 12), coat);
  torso.rotation.z = Math.PI / 2;
  torso.position.set(0, 1.15, 0);
  torso.castShadow = true;
  root.add(torso);

  const chest = new THREE.Mesh(new THREE.SphereGeometry(0.48, 12, 10), coat);
  chest.scale.set(1.05, 0.95, 1.15);
  chest.position.set(0.55, 1.2, 0);
  chest.castShadow = true;
  root.add(chest);

  const rump = new THREE.Mesh(new THREE.SphereGeometry(0.46, 12, 10), coat);
  rump.scale.set(1.1, 1, 1.1);
  rump.position.set(-0.55, 1.18, 0);
  rump.castShadow = true;
  root.add(rump);

  // Neck + head
  const neck = new THREE.Group();
  neck.position.set(0.85, 1.35, 0);
  const neckMesh = new THREE.Mesh(new THREE.CapsuleGeometry(0.18, 0.55, 4, 8), coat);
  neckMesh.rotation.z = -0.55;
  neckMesh.position.set(0.15, 0.28, 0);
  neckMesh.castShadow = true;
  neck.add(neckMesh);

  const head = new THREE.Group();
  head.position.set(0.45, 0.55, 0);
  const headMesh = new THREE.Mesh(new THREE.SphereGeometry(0.22, 10, 8), coat);
  headMesh.scale.set(1.35, 0.85, 0.75);
  headMesh.castShadow = true;
  head.add(headMesh);
  const muzzle = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.11, 0.28, 8), dark);
  muzzle.rotation.z = Math.PI / 2;
  muzzle.position.set(0.28, -0.02, 0);
  head.add(muzzle);
  const earL = new THREE.Mesh(new THREE.ConeGeometry(0.05, 0.14, 5), coat);
  earL.position.set(0.05, 0.22, 0.1);
  earL.rotation.z = -0.2;
  const earR = earL.clone();
  earR.position.z = -0.1;
  head.add(earL, earR);
  const eyeL = new THREE.Mesh(
    new THREE.SphereGeometry(0.035, 6, 6),
    new THREE.MeshStandardMaterial({ color: 0x1a1a1a, roughness: 0.3 }),
  );
  eyeL.position.set(0.12, 0.06, 0.14);
  const eyeR = eyeL.clone();
  eyeR.position.z = -0.14;
  head.add(eyeL, eyeR);
  neck.add(head);
  root.add(neck);

  // Mane
  const mane = new THREE.Group();
  for (let i = 0; i < 7; i++) {
    const tuft = new THREE.Mesh(new THREE.ConeGeometry(0.07, 0.28, 5), maneMat);
    tuft.position.set(0.05 + i * 0.08, 0.42 - i * 0.04, (i % 2) * 0.02 - 0.01);
    tuft.rotation.z = 0.4 + i * 0.05;
    mane.add(tuft);
  }
  neck.add(mane);

  // Tail
  const tail = new THREE.Group();
  tail.position.set(-0.95, 1.25, 0);
  const tailMesh = new THREE.Mesh(new THREE.ConeGeometry(0.12, 0.85, 6), maneMat);
  tailMesh.rotation.z = 0.55;
  tailMesh.position.set(-0.25, -0.2, 0);
  tailMesh.castShadow = true;
  tail.add(tailMesh);
  root.add(tail);

  // Saddle
  const saddle = new THREE.Mesh(new THREE.BoxGeometry(0.45, 0.12, 0.5), saddleMat);
  saddle.position.set(0.05, 1.52, 0);
  saddle.castShadow = true;
  root.add(saddle);

  // Legs
  const legs: THREE.Group[] = [];
  const legDefs: [number, number, number][] = [
    [0.45, 0, 0.18],
    [0.45, 0, -0.18],
    [-0.4, 0, 0.18],
    [-0.4, 0, -0.18],
  ];
  for (const [x, , z] of legDefs) {
    const leg = new THREE.Group();
    leg.position.set(x, 1.05, z);
    const upper = new THREE.Mesh(new THREE.CapsuleGeometry(0.08, 0.42, 3, 6), coat);
    upper.position.y = -0.28;
    upper.castShadow = true;
    const lower = new THREE.Mesh(new THREE.CapsuleGeometry(0.06, 0.38, 3, 6), dark);
    lower.position.y = -0.72;
    lower.castShadow = true;
    const hoof = new THREE.Mesh(new THREE.BoxGeometry(0.12, 0.08, 0.14), maneMat);
    hoof.position.y = -0.98;
    leg.add(upper, lower, hoof);
    root.add(leg);
    legs.push(leg);
  }

  // Rider
  const rider = new THREE.Group();
  rider.position.set(0.05, 1.58, 0);
  const hips = new THREE.Mesh(
    new THREE.SphereGeometry(0.14, 8, 6),
    mat(C.riderPants, 0.7, 0.35),
  );
  hips.scale.set(1, 0.7, 0.9);
  rider.add(hips);
  const torsoR = new THREE.Mesh(
    new THREE.CapsuleGeometry(0.14, 0.28, 4, 8),
    mat(C.riderShirt, 0.65, 0.4),
  );
  torsoR.position.y = 0.32;
  rider.add(torsoR);
  const headR = new THREE.Mesh(
    new THREE.SphereGeometry(0.12, 8, 6),
    mat(C.riderSkin, 0.55, 0.5),
  );
  headR.position.y = 0.58;
  rider.add(headR);
  const hair = new THREE.Mesh(
    new THREE.SphereGeometry(0.125, 8, 6),
    mat(0x6b3a28, 0.8, 0.3),
  );
  hair.scale.set(1.05, 0.9, 1.1);
  hair.position.set(0, 0.62, -0.02);
  rider.add(hair);
  const legRL = new THREE.Mesh(
    new THREE.CapsuleGeometry(0.055, 0.28, 3, 6),
    mat(C.riderPants, 0.7, 0.35),
  );
  legRL.position.set(0, 0.02, 0.14);
  legRL.rotation.x = 0.85;
  const legRR = legRL.clone();
  legRR.position.z = -0.14;
  legRR.rotation.x = -0.85;
  rider.add(legRL, legRR);
  root.add(rider);

  root.traverse((o) => {
    if ((o as THREE.Mesh).isMesh) {
      (o as THREE.Mesh).receiveShadow = true;
    }
  });

  return { root, legs, neck, head, tail, mane, rider };
}

function mat(color: number, roughness: number, metalness: number) {
  return new THREE.MeshStandardMaterial({
    color,
    roughness,
    metalness,
    flatShading: false,
  });
}

export type GaitName = "Halt" | "Walk" | "Trot" | "Canter" | "Gallop";

export function gaitFromSpeed(speed: number): GaitName {
  if (speed < 0.4) return "Halt";
  if (speed < 2.8) return "Walk";
  if (speed < 5.5) return "Trot";
  if (speed < 9.0) return "Canter";
  return "Gallop";
}

/** Procedural leg cycle driven by distance traveled */
export function animateHorse(
  rig: HorseRig,
  speed: number,
  dt: number,
  phase: { t: number },
) {
  const gait = gaitFromSpeed(speed);
  const cadence =
    gait === "Halt"
      ? 0
      : gait === "Walk"
        ? 4.2
        : gait === "Trot"
          ? 7.5
          : gait === "Canter"
            ? 6.2
            : 8.5;
  phase.t += dt * cadence * Math.min(1, speed / 3 + 0.15);

  const amp =
    gait === "Halt"
      ? 0
      : gait === "Walk"
        ? 0.35
        : gait === "Trot"
          ? 0.48
          : gait === "Canter"
            ? 0.55
            : 0.62;

  // Diagonal pairs for walk/trot; canter/gallop lead feel
  const offsets =
    gait === "Canter" || gait === "Gallop"
      ? [0, 0.15, Math.PI * 0.55, Math.PI * 0.7]
      : [0, Math.PI, Math.PI, 0];

  rig.legs.forEach((leg, i) => {
    const a = Math.sin(phase.t + offsets[i]!) * amp;
    leg.rotation.z = a;
    leg.position.y = 1.05 + Math.max(0, Math.sin(phase.t + offsets[i]!)) * amp * 0.12;
  });

  const bob = Math.sin(phase.t * 2) * amp * 0.04 * (speed > 0.3 ? 1 : 0);
  rig.root.children.forEach((c) => {
    if (c === rig.legs[0] || c === rig.legs[1] || c === rig.legs[2] || c === rig.legs[3])
      return;
  });
  // subtle body pitch via neck/tail
  rig.neck.rotation.z = -0.08 + Math.sin(phase.t * 0.5) * amp * 0.08;
  rig.head.rotation.x = Math.sin(phase.t * 0.7) * amp * 0.06;
  rig.tail.rotation.y = Math.sin(phase.t * 0.9) * amp * 0.35;
  rig.tail.rotation.z = 0.15 + Math.sin(phase.t) * amp * 0.12;
  rig.rider.position.y = 1.58 + bob;
  rig.rider.rotation.z = -Math.sin(phase.t) * amp * 0.04;

  return gait;
}
