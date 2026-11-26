import * as THREE from "three";
import { C } from "./colors.ts";

export type EnvBuild = {
  group: THREE.Group;
  /** Static collider boxes: cx, cy, cz, hx, hy, hz (half-extents) */
  colliders: { x: number; y: number; z: number; hx: number; hy: number; hz: number }[];
  groundSize: number;
};

export function buildEnvironment(scene: THREE.Scene): EnvBuild {
  const group = new THREE.Group();
  const colliders: EnvBuild["colliders"] = [];
  const groundSize = 120;

  // Soft fog atmosphere
  scene.fog = new THREE.Fog(C.fog, 45, 140);
  scene.background = new THREE.Color(C.skyTop);

  // Hemisphere + sun (painterly soft light)
  const hemi = new THREE.HemisphereLight(C.hemiSky, C.hemiGround, 0.85);
  scene.add(hemi);

  const sun = new THREE.DirectionalLight(C.sun, 1.15);
  sun.position.set(35, 55, 20);
  sun.castShadow = true;
  sun.shadow.mapSize.set(2048, 2048);
  sun.shadow.camera.near = 5;
  sun.shadow.camera.far = 140;
  sun.shadow.camera.left = -55;
  sun.shadow.camera.right = 55;
  sun.shadow.camera.top = 55;
  sun.shadow.camera.bottom = -55;
  sun.shadow.bias = -0.00025;
  sun.shadow.radius = 3;
  scene.add(sun);

  const fill = new THREE.DirectionalLight(0xa8d8ff, 0.25);
  fill.position.set(-20, 20, -30);
  scene.add(fill);

  // Sky dome gradient
  const skyGeo = new THREE.SphereGeometry(180, 32, 16);
  const skyMat = new THREE.ShaderMaterial({
    side: THREE.BackSide,
    depthWrite: false,
    uniforms: {
      top: { value: new THREE.Color(C.skyTop) },
      mid: { value: new THREE.Color(0xa8daf0) },
      bot: { value: new THREE.Color(C.skyHorizon) },
    },
    vertexShader: `
      varying vec3 vPos;
      void main() {
        vPos = normalize(position);
        gl_Position = projectionMatrix * modelViewMatrix * vec4(position, 1.0);
      }
    `,
    fragmentShader: `
      uniform vec3 top;
      uniform vec3 mid;
      uniform vec3 bot;
      varying vec3 vPos;
      void main() {
        float h = clamp(vPos.y * 0.5 + 0.5, 0.0, 1.0);
        vec3 col = mix(bot, mid, smoothstep(0.0, 0.45, h));
        col = mix(col, top, smoothstep(0.4, 1.0, h));
        gl_FragColor = vec4(col, 1.0);
      }
    `,
  });
  group.add(new THREE.Mesh(skyGeo, skyMat));

  // Soft clouds
  const cloudMat = new THREE.MeshStandardMaterial({
    color: 0xf5fbff,
    transparent: true,
    opacity: 0.72,
    roughness: 1,
    metalness: 0,
    flatShading: true,
  });
  for (let i = 0; i < 14; i++) {
    const cloud = new THREE.Group();
    const n = 3 + (i % 3);
    for (let j = 0; j < n; j++) {
      const p = new THREE.Mesh(
        new THREE.SphereGeometry(2.2 + (j % 3) * 0.8, 7, 6),
        cloudMat,
      );
      p.position.set(j * 2.2 - 2, (j % 2) * 0.6, (j % 3) - 1);
      cloud.add(p);
    }
    cloud.position.set(
      (Math.random() - 0.5) * 140,
      28 + Math.random() * 18,
      (Math.random() - 0.5) * 140,
    );
    cloud.scale.setScalar(1.2 + Math.random());
    group.add(cloud);
  }

  // Rolling terrain
  const seg = 96;
  const terrainGeo = new THREE.PlaneGeometry(groundSize, groundSize, seg, seg);
  terrainGeo.rotateX(-Math.PI / 2);
  const pos = terrainGeo.attributes.position!;
  for (let i = 0; i < pos.count; i++) {
    const x = pos.getX(i);
    const z = pos.getZ(i);
    const h =
      Math.sin(x * 0.07) * Math.cos(z * 0.06) * 1.1 +
      Math.sin(x * 0.15 + 1.7) * 0.35 +
      Math.cos(z * 0.12) * 0.4 -
      Math.exp(-(x * x + (z - 8) * (z - 8)) / 180) * 0.8; // gentle bowl near spawn
    // flatten arena center
    const d = Math.hypot(x, z);
    const flatten = smoothstep(18, 8, d);
    pos.setY(i, h * (1 - flatten * 0.85));
  }
  terrainGeo.computeVertexNormals();
  colorTerrain(terrainGeo);
  const terrain = new THREE.Mesh(
    terrainGeo,
    new THREE.MeshStandardMaterial({
      vertexColors: true,
      roughness: 0.92,
      metalness: 0.02,
      flatShading: false,
    }),
  );
  terrain.receiveShadow = true;
  terrain.castShadow = false;
  group.add(terrain);

  // Dirt path ring + to barn
  const pathMat = new THREE.MeshStandardMaterial({
    color: C.path,
    roughness: 0.95,
    metalness: 0,
  });
  const pathRing = new THREE.Mesh(
    new THREE.RingGeometry(10, 12.2, 64),
    pathMat,
  );
  pathRing.rotation.x = -Math.PI / 2;
  pathRing.position.y = 0.04;
  pathRing.receiveShadow = true;
  group.add(pathRing);

  const pathToBarn = new THREE.Mesh(new THREE.PlaneGeometry(3.2, 28), pathMat);
  pathToBarn.rotation.x = -Math.PI / 2;
  pathToBarn.position.set(0, 0.045, -22);
  pathToBarn.receiveShadow = true;
  group.add(pathToBarn);

  // Grass tufts (instanced)
  addGrassTufts(group);

  // Trees
  addTrees(group, colliders);

  // Pasture fences
  addFenceRect(group, colliders, -28, -28, 56, 56, 4);
  // Inner training ring
  addFenceCircle(group, colliders, 0, 0, 14, 24);

  // Barn + outbuildings
  addBarn(group, colliders, 0, -36);
  addShed(group, colliders, 14, -32);
  addWaterTrough(group, colliders, -8, -30);

  // Distant hills
  for (let i = 0; i < 8; i++) {
    const ang = (i / 8) * Math.PI * 2;
    const hill = new THREE.Mesh(
      new THREE.SphereGeometry(18 + (i % 3) * 6, 16, 10),
      new THREE.MeshStandardMaterial({
        color: i % 2 ? C.grassC : C.pine,
        roughness: 1,
        flatShading: true,
      }),
    );
    hill.scale.y = 0.35;
    hill.position.set(Math.cos(ang) * 85, -4, Math.sin(ang) * 85);
    group.add(hill);
  }

  // Rocks
  const rockMat = new THREE.MeshStandardMaterial({
    color: C.rock,
    roughness: 0.95,
    flatShading: true,
  });
  for (let i = 0; i < 18; i++) {
    const r = new THREE.Mesh(
      new THREE.DodecahedronGeometry(0.4 + Math.random() * 0.7, 0),
      rockMat,
    );
    const a = Math.random() * Math.PI * 2;
    const d = 16 + Math.random() * 30;
    r.position.set(Math.cos(a) * d, 0.2, Math.sin(a) * d);
    r.rotation.set(Math.random(), Math.random(), Math.random());
    r.castShadow = true;
    r.receiveShadow = true;
    group.add(r);
    colliders.push({
      x: r.position.x,
      y: 0.35,
      z: r.position.z,
      hx: 0.45,
      hy: 0.35,
      hz: 0.45,
    });
  }

  // Small pond
  const pond = new THREE.Mesh(
    new THREE.CircleGeometry(4.5, 32),
    new THREE.MeshStandardMaterial({
      color: C.water,
      roughness: 0.15,
      metalness: 0.35,
      transparent: true,
      opacity: 0.85,
    }),
  );
  pond.rotation.x = -Math.PI / 2;
  pond.position.set(-22, 0.06, 18);
  group.add(pond);
  const pondBank = new THREE.Mesh(
    new THREE.RingGeometry(4.5, 5.4, 32),
    new THREE.MeshStandardMaterial({ color: C.dirt, roughness: 1 }),
  );
  pondBank.rotation.x = -Math.PI / 2;
  pondBank.position.set(-22, 0.05, 18);
  group.add(pondBank);

  scene.add(group);
  return { group, colliders, groundSize };
}

function mat(color: number, roughness = 0.85) {
  return new THREE.MeshStandardMaterial({ color, roughness, metalness: 0.05 });
}

function colorTerrain(geo: THREE.BufferGeometry) {
  const pos = geo.attributes.position!;
  const colors = new Float32Array(pos.count * 3);
  const cA = new THREE.Color(C.grassA);
  const cB = new THREE.Color(C.grassB);
  const cC = new THREE.Color(C.grassC);
  const dirt = new THREE.Color(C.dirt);
  const tmp = new THREE.Color();
  for (let i = 0; i < pos.count; i++) {
    const x = pos.getX(i);
    const y = pos.getY(i);
    const z = pos.getZ(i);
    const n = (Math.sin(x * 0.3) + Math.cos(z * 0.25)) * 0.5 + 0.5;
    tmp.copy(cA).lerp(cB, n);
    if (y < 0.05) tmp.lerp(cC, 0.35);
    // path-ish darker strip
    const ring = Math.abs(Math.hypot(x, z) - 11);
    if (ring < 1.2) tmp.lerp(dirt, 1 - ring / 1.2);
    if (Math.abs(x) < 1.8 && z < -8 && z > -36) tmp.lerp(dirt, 0.7);
    colors[i * 3] = tmp.r;
    colors[i * 3 + 1] = tmp.g;
    colors[i * 3 + 2] = tmp.b;
  }
  geo.setAttribute("color", new THREE.BufferAttribute(colors, 3));
}

function addGrassTufts(group: THREE.Group) {
  const geo = new THREE.ConeGeometry(0.08, 0.35, 4);
  geo.translate(0, 0.175, 0);
  const m = new THREE.MeshStandardMaterial({
    color: C.grassB,
    roughness: 1,
    flatShading: true,
  });
  const count = 900;
  const mesh = new THREE.InstancedMesh(geo, m, count);
  const dummy = new THREE.Object3D();
  let i = 0;
  while (i < count) {
    const a = Math.random() * Math.PI * 2;
    const d = 3 + Math.random() * 45;
    const x = Math.cos(a) * d;
    const z = Math.sin(a) * d;
    if (Math.hypot(x, z) < 9.5 && Math.hypot(x, z) > 12.5 === false) {
      // skip dense path ring somewhat
    }
    dummy.position.set(x, 0, z);
    dummy.rotation.y = Math.random() * Math.PI;
    dummy.scale.setScalar(0.7 + Math.random() * 1.1);
    dummy.updateMatrix();
    mesh.setMatrixAt(i, dummy.matrix);
    i++;
  }
  mesh.castShadow = true;
  group.add(mesh);
}

function makeTree(pine: boolean): THREE.Group {
  const g = new THREE.Group();
  const trunk = new THREE.Mesh(
    new THREE.CylinderGeometry(0.12, 0.18, 1.4, 6),
    mat(C.woodDark, 0.95),
  );
  trunk.position.y = 0.7;
  trunk.castShadow = true;
  g.add(trunk);
  if (pine) {
    for (let i = 0; i < 3; i++) {
      const cone = new THREE.Mesh(
        new THREE.ConeGeometry(1.1 - i * 0.25, 1.6, 7),
        mat(C.pine, 0.9),
      );
      cone.position.y = 1.5 + i * 0.85;
      cone.castShadow = true;
      g.add(cone);
    }
  } else {
    const canopy = new THREE.Mesh(
      new THREE.SphereGeometry(1.35, 8, 6),
      mat(C.leaf, 0.88),
    );
    canopy.position.y = 2.2;
    canopy.scale.set(1.2, 0.9, 1.2);
    canopy.castShadow = true;
    g.add(canopy);
    const canopy2 = new THREE.Mesh(
      new THREE.SphereGeometry(0.9, 8, 6),
      mat(C.leafDark, 0.9),
    );
    canopy2.position.set(0.5, 2.0, 0.3);
    canopy2.castShadow = true;
    g.add(canopy2);
  }
  return g;
}

function addTrees(
  group: THREE.Group,
  colliders: EnvBuild["colliders"],
) {
  for (let i = 0; i < 55; i++) {
    const a = Math.random() * Math.PI * 2;
    const d = 18 + Math.random() * 38;
    const x = Math.cos(a) * d;
    const z = Math.sin(a) * d;
    // keep barn area clearer
    if (z < -28 && Math.abs(x) < 18) continue;
    const tree = makeTree(i % 3 === 0);
    tree.position.set(x, 0, z);
    tree.scale.setScalar(0.85 + Math.random() * 0.7);
    tree.rotation.y = Math.random() * Math.PI;
    group.add(tree);
    colliders.push({
      x,
      y: 1,
      z,
      hx: 0.35,
      hy: 1.2,
      hz: 0.35,
    });
  }
}

function addFencePost(
  group: THREE.Group,
  x: number,
  z: number,
  wood: THREE.Material,
) {
  const post = new THREE.Mesh(new THREE.CylinderGeometry(0.08, 0.1, 1.35, 6), wood);
  post.position.set(x, 0.65, z);
  post.castShadow = true;
  group.add(post);
}

function addRail(
  group: THREE.Group,
  x1: number,
  z1: number,
  x2: number,
  z2: number,
  y: number,
  wood: THREE.Material,
) {
  const dx = x2 - x1;
  const dz = z2 - z1;
  const len = Math.hypot(dx, dz);
  const rail = new THREE.Mesh(new THREE.BoxGeometry(len, 0.08, 0.08), wood);
  rail.position.set((x1 + x2) / 2, y, (z1 + z2) / 2);
  rail.rotation.y = -Math.atan2(dz, dx);
  rail.castShadow = true;
  group.add(rail);
}

function addFenceRect(
  group: THREE.Group,
  colliders: EnvBuild["colliders"],
  x0: number,
  z0: number,
  w: number,
  d: number,
  spacing: number,
) {
  const wood = mat(C.wood, 0.9);
  const edges: [number, number, number, number][] = [
    [x0, z0, x0 + w, z0],
    [x0, z0 + d, x0 + w, z0 + d],
    [x0, z0, x0, z0 + d],
    [x0 + w, z0, x0 + w, z0 + d],
  ];
  for (const [ax, az, bx, bz] of edges) {
    const len = Math.hypot(bx - ax, bz - az);
    const n = Math.max(2, Math.floor(len / spacing));
    for (let i = 0; i <= n; i++) {
      const t = i / n;
      const x = ax + (bx - ax) * t;
      const z = az + (bz - az) * t;
      addFencePost(group, x, z, wood);
      if (i < n) {
        const x2 = ax + (bx - ax) * ((i + 1) / n);
        const z2 = az + (bz - az) * ((i + 1) / n);
        addRail(group, x, z, x2, z2, 0.45, wood);
        addRail(group, x, z, x2, z2, 0.95, wood);
      }
    }
    // collider wall
    const mx = (ax + bx) / 2;
    const mz = (az + bz) / 2;
    const hx = Math.abs(bx - ax) / 2 + 0.15;
    const hz = Math.abs(bz - az) / 2 + 0.15;
    colliders.push({
      x: mx,
      y: 0.7,
      z: mz,
      hx: Math.max(hx, 0.15),
      hy: 0.7,
      hz: Math.max(hz, 0.15),
    });
  }
}

function addFenceCircle(
  group: THREE.Group,
  colliders: EnvBuild["colliders"],
  cx: number,
  cz: number,
  radius: number,
  posts: number,
) {
  const wood = mat(C.wood, 0.9);
  const pts: [number, number][] = [];
  for (let i = 0; i < posts; i++) {
    const a = (i / posts) * Math.PI * 2;
    pts.push([cx + Math.cos(a) * radius, cz + Math.sin(a) * radius]);
  }
  // gate opening
  for (let i = 0; i < posts; i++) {
    // Leave a south-facing gate opening (skip first segment)
    if (i === 0) continue;
    const [x, z] = pts[i]!;
    addFencePost(group, x, z, wood);
    const next = (i + 1) % posts;
    if (next === 0) continue;
    const [x2, z2] = pts[next]!;
    addRail(group, x, z, x2, z2, 0.45, wood);
    addRail(group, x, z, x2, z2, 0.95, wood);
    const dx = x2 - x;
    const dz = z2 - z;
    // Approximate segment with a thicker AABB so curved rails still block
    colliders.push({
      x: (x + x2) / 2,
      y: 0.7,
      z: (z + z2) / 2,
      hx: Math.max(0.25, Math.abs(dx) / 2 + 0.2),
      hy: 0.7,
      hz: Math.max(0.25, Math.abs(dz) / 2 + 0.2),
    });
  }
}

function addBarn(
  group: THREE.Group,
  colliders: EnvBuild["colliders"],
  x: number,
  z: number,
) {
  const body = new THREE.Mesh(
    new THREE.BoxGeometry(12, 6, 8),
    mat(C.barnRed, 0.8),
  );
  body.position.set(x, 3, z);
  body.castShadow = true;
  body.receiveShadow = true;
  group.add(body);

  const roof = new THREE.Mesh(
    new THREE.ConeGeometry(9, 3.5, 4),
    mat(C.barnRoof, 0.85),
  );
  roof.position.set(x, 7.2, z);
  roof.rotation.y = Math.PI / 4;
  roof.castShadow = true;
  group.add(roof);

  const door = new THREE.Mesh(
    new THREE.BoxGeometry(2.8, 3.5, 0.15),
    mat(C.woodDark, 0.9),
  );
  door.position.set(x, 1.75, z + 4.05);
  group.add(door);

  // loft window
  const win = new THREE.Mesh(
    new THREE.PlaneGeometry(1.2, 1.2),
    new THREE.MeshStandardMaterial({ color: 0x87c8e8, roughness: 0.4, metalness: 0.2 }),
  );
  win.position.set(x, 4.8, z + 4.05);
  group.add(win);

  colliders.push({ x, y: 3, z, hx: 6.2, hy: 3.2, hz: 4.2 });
}

function addShed(
  group: THREE.Group,
  colliders: EnvBuild["colliders"],
  x: number,
  z: number,
) {
  const body = new THREE.Mesh(new THREE.BoxGeometry(5, 3, 4), mat(C.wood, 0.88));
  body.position.set(x, 1.5, z);
  body.castShadow = true;
  group.add(body);
  const roof = new THREE.Mesh(
    new THREE.BoxGeometry(5.6, 0.25, 4.6),
    mat(C.barnRoof, 0.9),
  );
  roof.position.set(x, 3.2, z);
  roof.rotation.z = 0.08;
  roof.castShadow = true;
  group.add(roof);
  colliders.push({ x, y: 1.5, z, hx: 2.6, hy: 1.6, hz: 2.1 });
}

function addWaterTrough(
  group: THREE.Group,
  colliders: EnvBuild["colliders"],
  x: number,
  z: number,
) {
  const trough = new THREE.Mesh(
    new THREE.BoxGeometry(2.4, 0.7, 0.9),
    mat(C.woodDark, 0.85),
  );
  trough.position.set(x, 0.35, z);
  trough.castShadow = true;
  group.add(trough);
  const water = new THREE.Mesh(
    new THREE.BoxGeometry(2.1, 0.1, 0.7),
    new THREE.MeshStandardMaterial({
      color: C.water,
      roughness: 0.2,
      metalness: 0.3,
    }),
  );
  water.position.set(x, 0.62, z);
  group.add(water);
  colliders.push({ x, y: 0.35, z, hx: 1.25, hy: 0.4, hz: 0.5 });
}

function smoothstep(edge0: number, edge1: number, x: number) {
  const t = Math.max(0, Math.min(1, (x - edge0) / (edge1 - edge0)));
  return t * t * (3 - 2 * t);
}
