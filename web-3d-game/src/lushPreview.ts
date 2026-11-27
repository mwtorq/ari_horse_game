/**
 * v11 web-parity proof — same HorseModel + Avatar ride mount as the playable game.
 * No KayKit / no procedural box doll. Capture via scripts/capture-ios3d-v11.mjs.
 */
import * as THREE from "three";
import { Avatar, dressFromLook } from "./game/avatar.ts";
import { HorseModel } from "./game/horseModel.ts";
import { defaultLook } from "./game/systems/appearance.ts";
import { ROUGH, stdMat } from "./game/materials.ts";

const q = new URLSearchParams(location.search);
const view = q.get("view") ?? "pasture";
const canvas = document.getElementById("c") as HTMLCanvasElement;

const renderer = new THREE.WebGLRenderer({ canvas, antialias: true, powerPreference: "high-performance" });
renderer.setPixelRatio(Math.min(2, devicePixelRatio));
renderer.setSize(innerWidth, innerHeight);
renderer.shadowMap.enabled = true;
renderer.shadowMap.type = THREE.PCFSoftShadowMap;
renderer.toneMapping = THREE.ACESFilmicToneMapping;
renderer.toneMappingExposure = 0.98;
renderer.outputColorSpace = THREE.SRGBColorSpace;

const scene = new THREE.Scene();
{
  const skyMat = new THREE.ShaderMaterial({
    side: THREE.BackSide,
    depthWrite: false,
    fog: false,
    uniforms: {
      top: { value: new THREE.Color(0x4878c8) },
      horizon: { value: new THREE.Color(0xdbd1b8) },
      sunDir: { value: new THREE.Vector3(0.55, 0.68, 0.35).normalize() },
      sunColor: { value: new THREE.Color(0xffe8c0) },
    },
    vertexShader: `varying vec3 vDir; void main(){ vDir=normalize(position); gl_Position=projectionMatrix*modelViewMatrix*vec4(position,1.0); }`,
    fragmentShader: `
      uniform vec3 top, horizon, sunDir, sunColor; varying vec3 vDir;
      void main(){
        float h = clamp(vDir.y, -0.1, 1.0);
        vec3 col = mix(horizon, top, pow(smoothstep(-0.02, 0.55, h), 0.78));
        float sd = max(dot(normalize(vDir), normalize(sunDir)), 0.0);
        col += sunColor * (pow(sd, 110.0)*0.32 + pow(sd, 18.0)*0.14 + pow(sd, 3.0)*0.08);
        gl_FragColor = vec4(col, 1.0);
      }`,
  });
  scene.add(new THREE.Mesh(new THREE.SphereGeometry(220, 64, 32), skyMat));
}
scene.fog = new THREE.Fog(0xc8d2bc, 48, 105);

const cam = new THREE.PerspectiveCamera(40, innerWidth / innerHeight, 0.05, 250);

// Horse Tales / web nature soft ranch daylight
scene.add(new THREE.HemisphereLight(0xfff0e0, 0xb8a868, 1.05));
scene.add(new THREE.AmbientLight(0xfff8ef, 0.42));
const key = new THREE.DirectionalLight(0xffe8c8, 1.12);
key.position.set(10, 16, 8);
key.castShadow = true;
key.shadow.mapSize.set(2048, 2048);
key.shadow.bias = -0.00025;
key.shadow.normalBias = 0.04;
key.shadow.radius = 10;
key.shadow.camera.left = key.shadow.camera.bottom = -22;
key.shadow.camera.right = key.shadow.camera.top = 22;
scene.add(key);
scene.add(new THREE.DirectionalLight(0xc8d8f0, 0.38).translateX(-12).translateY(10).translateZ(-6));
scene.add(new THREE.DirectionalLight(0xffd9a8, 0.32).translateX(4).translateY(6).translateZ(10));

function mat(color: number, opts: { rough?: number } = {}) {
  return stdMat(color, { roughness: opts.rough ?? ROUGH.wood, metalness: 0 });
}

function seedRng(seed: number) {
  let a = seed >>> 0;
  return () => {
    a = (a + 0x6d2b79f5) >>> 0;
    let t = a;
    t = Math.imul(t ^ (t >>> 15), t | 1);
    t ^= t + Math.imul(t ^ (t >>> 7), t | 61);
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
}

// Ground plane — richer emerald carpet with warm ochre undertone
{
  const ground = new THREE.Mesh(
    new THREE.CircleGeometry(48, 64),
    new THREE.MeshStandardMaterial({ color: 0x6e8a42, roughness: 0.94, metalness: 0 }),
  );
  ground.rotation.x = -Math.PI / 2;
  ground.receiveShadow = true;
  scene.add(ground);
}

/** Coherent grounded barn — walls meet pitched roof */
function buildCoherentBarn() {
  const barn = new THREE.Group();
  barn.name = "barn";
  const wood = mat(0x5a3a22, { rough: 0.88 });
  const siding = mat(0x4a3018, { rough: 0.9 });
  const shingle = mat(0x3a2818, { rough: 0.86 });
  const floor = mat(0x8a6a48, { rough: 0.95 });
  const straw = mat(0xd4b060, { rough: 0.95 });
  const W = 11,
    D = 16,
    H = 4.6;
  const floorM = new THREE.Mesh(new THREE.BoxGeometry(W, 0.14, D), floor);
  floorM.position.y = 0.07;
  floorM.receiveShadow = true;
  barn.add(floorM);
  const back = new THREE.Mesh(new THREE.BoxGeometry(W, H, 0.32), siding);
  back.position.set(0, H / 2, -D / 2);
  barn.add(back);
  for (const x of [-W / 2, W / 2]) {
    const wall = new THREE.Mesh(new THREE.BoxGeometry(0.32, H, D), siding);
    wall.position.set(x, H / 2, 0);
    barn.add(wall);
  }
  for (let row = 0; row < 5; row++) {
    const y = 0.55 + row * 0.85;
    const band = new THREE.Mesh(new THREE.BoxGeometry(W - 0.4, 0.18, 0.12), wood);
    band.position.set(0, y, -D / 2 + 0.2);
    barn.add(band);
  }
  const ceiling = new THREE.Mesh(new THREE.BoxGeometry(W - 0.2, 0.12, D - 0.2), mat(0x8a6a48, { rough: 0.88 }));
  ceiling.position.set(0, H - 0.05, 0);
  barn.add(ceiling);
  barn.add(new THREE.PointLight(0xffc878, 42, 16, 2).translateY(H - 0.5));
  barn.add(new THREE.PointLight(0xffb060, 28, 11, 1.8).translateY(2.4).translateX(-2.5));
  const roofL = new THREE.Mesh(new THREE.BoxGeometry(6.4, 0.28, D + 0.8), shingle);
  roofL.position.set(-2.55, H + 0.6, 0);
  roofL.rotation.z = 0.34;
  barn.add(roofL);
  const roofR = roofL.clone();
  roofR.position.x = 2.55;
  roofR.rotation.z = -0.34;
  barn.add(roofR);
  for (const z of [-D / 2, D / 2]) {
    const gable = new THREE.Mesh(new THREE.BoxGeometry(W - 0.2, 1.6, 0.28), siding);
    gable.position.set(0, H + 0.7, z);
    barn.add(gable);
  }
  for (const x of [-W / 2 + 0.25, W / 2 - 0.25]) {
    const post = new THREE.Mesh(new THREE.BoxGeometry(0.35, H, 0.35), wood);
    post.position.set(x, H / 2, D / 2);
    barn.add(post);
  }
  for (let i = 0; i < 4; i++) {
    const z = -5.5 + i * 3.2;
    const part = new THREE.Mesh(new THREE.BoxGeometry(3.8, 1.4, 0.14), wood);
    part.position.set(-2.8, 0.75, z);
    barn.add(part);
    const bed = new THREE.Mesh(new THREE.BoxGeometry(3.4, 0.08, 2.4), mat(0xc4a060, { rough: 0.95 }));
    bed.position.set(-3.0, 0.16, z + 1.1);
    barn.add(bed);
    for (let f = 0; f < 20; f++) {
      const flake = new THREE.Mesh(new THREE.PlaneGeometry(0.14, 0.35), straw);
      flake.rotation.x = -Math.PI / 2;
      flake.position.set(-4.0 + (f % 5) * 0.3, 0.2, z + 0.5 + Math.floor(f / 5) * 0.3);
      barn.add(flake);
    }
  }
  const god = new THREE.SpotLight(0xffd090, 95, 24, 0.55, 0.5, 1.1);
  god.position.set(0, H - 0.3, -D / 2 + 1.5);
  god.target.position.set(0, 0.5, 2);
  barn.add(god);
  barn.add(god.target);
  for (const z of [-5, -1.5, 2.5, 5]) {
    barn.add(new THREE.PointLight(0xffc070, 40, 14, 1.8).translateY(H - 0.7).translateZ(z));
  }
  barn.position.set(-10, 0, -6);
  scene.add(barn);
  return barn;
}

const horseRoot = new THREE.Group();
scene.add(horseRoot);

function denserMeadow() {
  const rnd = seedRng(42);
  const outdoor = new THREE.Group();
  outdoor.name = "outdoorFoliage";
  scene.add(outdoor);
  // Dense golden/sage blades (web nature language)
  const BLADE_N = 36000;
  const bladeGeo = new THREE.PlaneGeometry(0.15, 0.62, 1, 4);
  bladeGeo.translate(0, 0.30, 0);
  const bladeMat = new THREE.MeshStandardMaterial({
    color: 0x6e8a38,
    side: THREE.DoubleSide,
    roughness: 0.94,
    metalness: 0,
  });
  const blades = new THREE.InstancedMesh(bladeGeo, bladeMat, BLADE_N);
  const dummy = new THREE.Object3D();
  let placed = 0;
  for (let i = 0; i < BLADE_N * 2 && placed < BLADE_N; i++) {
    const ext = rnd() < 0.75 ? 13 : 30;
    const x = (rnd() - 0.5) * ext * 2;
    const z = (rnd() - 0.5) * ext * 2 + 1;
    if (Math.hypot(x - 2.0, z - 5.0) < 1.8) continue;
    dummy.position.set(x, 0, z);
    dummy.rotation.set(0, rnd() * Math.PI, (rnd() - 0.5) * 0.12);
    const s = 0.58 + rnd() * 0.72;
    const tint = rnd();
    dummy.scale.set(s, s * (0.75 + rnd() * 0.55), s);
    dummy.updateMatrix();
    blades.setMatrixAt(placed, dummy.matrix);
    blades.setColorAt(
      placed,
      new THREE.Color(tint < 0.4 ? 0x5f8234 : tint < 0.75 ? 0x8a9a40 : 0xa89850),
    );
    placed++;
  }
  blades.count = placed;
  if (blades.instanceColor) blades.instanceColor.needsUpdate = true;
  scene.add(blades);

  // Soft cloud lobes
  const cloudRig = new THREE.Group();
  scene.add(cloudRig);
  for (const [x, y, z, s] of [
    [6, 8.0, 3, 1.3],
    [11, 8.8, 0, 1.6],
    [16, 7.6, 5, 1.2],
    [8, 9.2, 7, 1.5],
    [20, 8.2, 1, 1.25],
    [-4, 9.0, 6, 1.35],
  ] as [number, number, number, number][]) {
    const g = new THREE.Group();
    for (const [ox, oy, oz, os] of [
      [0, 0, 0, 1],
      [0.7, 0.1, 0.2, 0.7],
      [-0.6, 0.05, -0.15, 0.65],
    ] as [number, number, number, number][]) {
      const p = new THREE.Mesh(
        new THREE.SphereGeometry(0.9 * os, 14, 10),
        new THREE.MeshStandardMaterial({
          color: 0xd8e0ea,
          transparent: true,
          opacity: 0.52,
          depthWrite: false,
          roughness: 1,
          emissive: 0xc8d2dc,
          emissiveIntensity: 0.08,
        }),
      );
      p.position.set(ox, oy, oz);
      g.add(p);
    }
    g.position.set(x, y, z);
    g.scale.set(s * 1.3, s * 0.55, s * 1.1);
    cloudRig.add(g);
  }
  return { outdoor, blades, cloudRig };
}

async function boot() {
  buildCoherentBarn();
  const { outdoor, blades, cloudRig } = denserMeadow();

  // Exact playable web horse + fashion rider
  const horse = new HorseModel("morgan_bay", "morgan", "western_brown");
  horse.update(0.016, {
    gait: "halt",
    lead: "left",
    speed: 0,
    turn: 0,
    jumpT: -1,
    swim: false,
    graze: false,
    move: "none",
  });

  const look = defaultLook("female");
  look.shirt = "plaid_red";
  look.pants = "jeans";
  look.shoes = "western";
  look.hair = "ponytail";
  look.hairColor = "brown";
  const avatar = new Avatar(dressFromLook(look));
  // Same mount attachment as Game.mount
  horse.seat.add(avatar.root);
  // Exact Game.mount offset; western pad sits above coat — lift a hair so torso clears barrel
  avatar.root.position.set(0, -avatar.hipY + 0.06, 0);
  avatar.root.rotation.set(0, 0, 0);
  avatar.update(0.05, { mode: "ride", gaitPhase: 0, gait: "halt", twoPoint: 0, lean: 0 });
  for (let i = 0; i < 30; i++) {
    avatar.update(0.05, { mode: "ride", gaitPhase: 0, gait: "halt", twoPoint: 0.15, lean: 0 });
  }

  horseRoot.add(horse.root);
  // Ground hooves (HorseModel scale can leave minY slightly negative)
  {
    const hb0 = new THREE.Box3().setFromObject(horse.root);
    horse.root.position.y -= hb0.min.y;
  }

  const hb = new THREE.Box3().setFromObject(horse.root);
  const rb = new THREE.Box3().setFromObject(avatar.root);
  const seatWorld = new THREE.Vector3();
  horse.seat.getWorldPosition(seatWorld);
  console.log(
    "[mount] " +
      JSON.stringify({
        webParity: true,
        seatWorldY: +seatWorld.y.toFixed(3),
        horseY: [+hb.min.y.toFixed(3), +hb.max.y.toFixed(3)],
        riderY: [+rb.min.y.toFixed(3), +rb.max.y.toFixed(3)],
        riderZ: [+rb.min.z.toFixed(3), +rb.max.z.toFixed(3)],
        footDrop: +(seatWorld.y - rb.min.y).toFixed(3),
        hipY: +avatar.hipY.toFixed(3),
      }),
  );

  // Expose for bake page
  (window as unknown as { __horse: HorseModel; __avatar: Avatar }).__horse = horse;
  (window as unknown as { __avatar: Avatar }).__avatar = avatar;

  function placeCam() {
    if (view === "barn") {
      horseRoot.position.set(-10.0, 0, -5.0);
      horseRoot.rotation.y = Math.PI * 0.15;
      cam.position.set(-5.2, 1.55, -1.0);
      cam.lookAt(-10.0, 1.25, -5.0);
      cam.fov = 42;
      scene.fog = new THREE.Fog(0x8a6038, 10, 26);
      scene.background = new THREE.Color(0x4a3218);
      cloudRig.visible = false;
      blades.visible = false;
      outdoor.visible = false;
    } else if (view === "ride") {
      horseRoot.position.set(2.0, 0, 4.5);
      horseRoot.rotation.y = 0.25;
      cam.position.set(4.6, 1.35, 7.4);
      cam.lookAt(1.9, 1.15, 4.4);
      cam.fov = 34;
      cloudRig.visible = true;
    } else {
      horseRoot.position.set(2.0, 0, 5.0);
      horseRoot.rotation.y = 0.25;
      cam.position.set(4.6, 1.35, 7.8);
      cam.lookAt(1.9, 1.15, 4.9);
      cam.fov = 36;
      cloudRig.visible = true;
    }
    cam.updateProjectionMatrix();
  }
  placeCam();

  renderer.setAnimationLoop(() => {
    renderer.render(scene, cam);
  });
  (window as unknown as { __ready: boolean }).__ready = true;
}

boot().catch((e) => {
  console.error(e);
  (window as unknown as { __ready: boolean; __error: string }).__ready = true;
  (window as unknown as { __error: string }).__error = String(e);
});

addEventListener("resize", () => {
  cam.aspect = innerWidth / innerHeight;
  cam.updateProjectionMatrix();
  renderer.setSize(innerWidth, innerHeight);
});
