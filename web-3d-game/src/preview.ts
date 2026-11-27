import * as THREE from "three";
import { Avatar, makeAvatar } from "./game/avatar.ts";
import { HorseModel, type HorseGait } from "./game/horseModel.ts";
import { ROUGH, Textures, cloneTex, stdMat } from "./game/materials.ts";
import { GIRL_HAIR, MORGAN_COATS, defaultLook, type PlayerLook } from "./game/systems/appearance.ts";
import { L } from "./game/world/layout.ts";
import { buildWorld } from "./game/world/world.ts";

/** Dev-only turntable: /model-preview.html?view=people|horses|ride&gait=walk */
const q = new URLSearchParams(location.search);
const view = q.get("view") ?? "people";
const gait = (q.get("gait") ?? "halt") as HorseGait;
const canvas = document.getElementById("c") as HTMLCanvasElement;
const renderer = new THREE.WebGLRenderer({ canvas, antialias: true });
renderer.setPixelRatio(Math.min(2, devicePixelRatio));
renderer.setSize(innerWidth, innerHeight);
renderer.shadowMap.enabled = true;
renderer.shadowMap.type = THREE.PCFSoftShadowMap;
renderer.toneMapping = THREE.ACESFilmicToneMapping;
renderer.toneMappingExposure = 1.05;
const scene = new THREE.Scene();
// OBVIOUS ranch turntable — warm sky + fog (not flat Minecraft blue/green)
scene.background = new THREE.Color(0xc4d6e4);
scene.fog = new THREE.Fog(0xc4d6e4, 14, 42);
const cam = new THREE.PerspectiveCamera(30, innerWidth / innerHeight, 0.05, 100);
scene.add(new THREE.HemisphereLight(0xfff2e4, 0x6a7a4a, 0.95));
const sun = new THREE.DirectionalLight(0xffe6c8, 2.2);
sun.position.set(4, 7, 5);
sun.castShadow = true;
sun.shadow.mapSize.set(2048, 2048);
sun.shadow.bias = -0.00048;
sun.shadow.normalBias = 0.048;
sun.shadow.radius = 6;
sun.shadow.camera.left = sun.shadow.camera.bottom = -5;
sun.shadow.camera.right = sun.shadow.camera.top = 5;
scene.add(sun);
const ground = new THREE.Mesh(
  new THREE.CircleGeometry(22, 64),
  stdMat(0xc4b070, { map: cloneTex(Textures.grass, 8, 8), roughness: ROUGH.ground, metalness: 0 }),
);
ground.rotation.x = -Math.PI / 2;
ground.receiveShadow = true;
scene.add(ground);
const apron = new THREE.Mesh(
  new THREE.CircleGeometry(6.5, 48),
  stdMat(0xb48a5c, { map: cloneTex(Textures.dirt, 4, 4), roughness: ROUGH.ground, metalness: 0 }),
);
apron.rotation.x = -Math.PI / 2;
apron.position.y = 0.01;
apron.receiveShadow = true;
scene.add(apron);

const avatars: Avatar[] = [];
const horses: HorseModel[] = [];
if (view === "people") {
  const looks: PlayerLook[] = GIRL_HAIR.map((h, i) => ({
    ...defaultLook("female"),
    hair: h.id,
    hairColor: (["brown", "black", "blonde"] as const)[i % 3],
    skin: i === 5 ? "dark" : "light",
    shirt: (["plaid_red", "plaid_blue", "tee_horse", "sweater_horse"] as const)[i % 4],
    pants: (["jeans", "jods", "shorts"] as const)[i % 3],
    shoes: i % 2 ? "western" : "paddock",
  }));
  looks.push({ ...defaultLook("male") }, { ...defaultLook("male"), hair: "short_pony", skin: "dark", hairColor: "black", shirt: "tee_horse", pants: "shorts", shoes: "paddock" });
  looks.forEach((l, i) => {
    const a = makeAvatar(l);
    a.root.position.set(0, 0, (i - (looks.length - 1) / 2) * 0.55);
    a.root.rotation.y = 0.35;
    scene.add(a.root);
    avatars.push(a);
  });
  cam.position.set(7.5, 1.5, 0);
  cam.lookAt(0, 0.95, 0);
} else if (view === "face") {
  const a = makeAvatar({ ...defaultLook("female"), hair: (q.get("hair") as PlayerLook["hair"]) ?? "ponytail" });
  a.root.rotation.y = Number(q.get("yaw") ?? 0.4);
  scene.add(a.root);
  avatars.push(a);
  cam.position.set(1.0, 1.58, 0);
  cam.fov = 22;
  cam.updateProjectionMatrix();
  cam.lookAt(0, 1.5, 0);
} else if (view === "eye") {
  // Tight equine-eye close-up for art QA
  const h = new HorseModel(q.get("coat") ?? "morgan_bay", "morgan", null);
  h.root.rotation.y = Number(q.get("ang") ?? 1.15);
  scene.add(h.root);
  horses.push(h);
  h.update(0, { gait: "halt", lead: "left", speed: 0, turn: 0, jumpT: -1, swim: false, graze: false, move: "none" });
  scene.background = new THREE.Color(0xb8c8d4);
  cam.fov = 22;
  cam.updateProjectionMatrix();
  h.root.updateMatrixWorld(true);
  const look = new THREE.Vector3();
  // Prefer the outward (+Z local) eye group on the near side of the yawed horse
  const eyeGroups = h.head.children.filter((c) => (c as THREE.Group).isGroup && c.children.length >= 3);
  const eyeNode = eyeGroups[1] ?? eyeGroups[0] ?? h.head;
  eyeNode.getWorldPosition(look);
  cam.position.set(look.x + 0.28, look.y + 0.02, look.z + 0.22);
  cam.lookAt(look);
} else if (view === "ranch" || view === "barncam") {
  // Immersive ranch / barn proof frames (SceneKit port visual bar)
  buildWorld(scene);
  const h = new HorseModel("morgan_bay", "morgan", "english_brown");
  const pastureX = (L.pasture.x0 + L.pasture.x1) / 2;
  const pastureZ = (L.pasture.z0 + L.pasture.z1) / 2;
  const hx = view === "barncam" ? L.barn.x + 6 : pastureX;
  const hz = view === "barncam" ? L.barn.z + 4 : pastureZ;
  h.root.position.set(hx, 0, hz);
  h.root.rotation.y = view === "barncam" ? -0.8 : 0.4;
  scene.add(h.root);
  horses.push(h);
  const a = makeAvatar(defaultLook("female"));
  a.setHelmet(true);
  a.root.position.y = -a.hipY;
  h.seat.add(a.root);
  avatars.push(a);
  if (view === "barncam") {
    cam.position.set(L.barn.x + 22, 9.5, L.barn.z + 28);
    cam.lookAt(L.barn.x + 2, 2.0, L.barn.z);
    cam.fov = 42;
    cam.updateProjectionMatrix();
  } else {
    cam.position.set(pastureX + 12, 7.5, pastureZ + 18);
    cam.lookAt(pastureX, 1.4, pastureZ);
  }
  scene.fog = new THREE.Fog(0xc4d6e4, 40, 120);
} else {
  const coats = view === "ride" ? ["morgan_bay"] : [...MORGAN_COATS];
  coats.forEach((c, i) => {
    const h = new HorseModel(c, "morgan", i % 2 ? "western_brown" : "english_brown");
    h.root.position.set(0, 0, (i - (coats.length - 1) / 2) * 1.2);
    scene.add(h.root);
    horses.push(h);
    if (view === "ride") {
      const a = makeAvatar(defaultLook("female"));
      a.setHelmet(true);
      a.root.position.y = -a.hipY;
      h.seat.add(a.root);
      avatars.push(a);
    }
  });
  cam.position.set(1.5, 1.6, 7.5);
  cam.lookAt(0, 1.0, 0);
}

let last = performance.now();
let ang = Number(q.get("ang") ?? 0);
const spin = q.get("spin") === "1";
renderer.setAnimationLoop(() => {
  const now = performance.now();
  const dt = Math.min(0.05, (now - last) / 1000);
  last = now;
  for (const h of horses) {
    h.update(dt, { gait, lead: "left", speed: 3, turn: 0, jumpT: -1, swim: false, graze: false, move: "none" });
    if (spin) h.root.rotation.y += dt * 0.4;
    else h.root.rotation.y = ang;
  }
  for (const a of avatars) {
    if (view === "ride") {
      const h = horses[0]!;
      a.update(dt, { mode: "ride", gait, gaitPhase: h.gaitPhase });
      a.handL.getWorldPosition((h.handTarget ??= new THREE.Vector3()));
    } else a.update(dt, { mode: (q.get("mode") as never) ?? "idle", speed: 1.3 });
  }
  if (spin) ang += dt * 0.4;
  renderer.render(scene, cam);
});
addEventListener("resize", () => {
  renderer.setSize(innerWidth, innerHeight);
  cam.aspect = innerWidth / innerHeight;
  cam.updateProjectionMatrix();
});
