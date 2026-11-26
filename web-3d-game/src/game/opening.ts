import * as THREE from "three";
import type { GameAudio } from "./audio.ts";
import { Avatar, dressFromLook } from "./avatar.ts";
import { HorseModel } from "./horseModel.ts";
import {
  BOY_HAIR,
  cleanFarmName,
  coatDef,
  DEFAULT_FARM_NAME,
  defaultLook,
  FARM_NAME_MAX,
  GAME_TITLE,
  GIRL_HAIR,
  HAIR_COLOR,
  MORGAN_COATS,
  PANTS,
  SHIRTS,
  SHOES,
  SKIN,
  STARTER_TACK,
  tackDef,
  type PlayerLook,
  type Sex,
} from "./systems/appearance.ts";
import { npcDress } from "./systems/npcs.ts";
import type { NewGameOpts } from "./systems/playerState.ts";
import { deleteProfile, formatPlayTime, lastProfileId, listProfiles, storageAvailable, type ProfileMeta } from "./systems/profiles.ts";
import { button, el, type UI } from "./ui.ts";

const COAT_LABEL: Record<string, string> = { morgan_tan: "Tan", morgan_black: "Black", morgan_brown: "Brown", morgan_white: "White", morgan_bay: "Bay" };
const wait = (ms: number) => new Promise<void>((r) => setTimeout(r, ms));

export type TitleChoice = { kind: "load"; id: string } | { kind: "new" };

// ------------------------------------------------------------------ title

export function titleScreen(ui: UI): Promise<TitleChoice> {
  return new Promise((resolve) => {
    const root = el("div", "title-screen", "", ui.root);
    const card = el("div", "title-card", "", root);
    el("div", "title-logo", GAME_TITLE, card);
    const profiles = listProfiles();
    const lastId = lastProfileId();
    const last = profiles.find((p) => p.id === lastId) ?? profiles[0];
    const done = (c: TitleChoice) => {
      root.remove();
      resolve(c);
    };
    if (!storageAvailable()) el("p", "warn", "This browser is blocking storage, so progress can't be saved. Private mode?", card);
    if (last) {
      const b = button("", () => done({ kind: "load", id: last.id }), "btn primary big", card);
      el("div", "", `Continue — ${last.name}`, b);
      el("div", "btn-sub", profileLine(last), b);
    }
    button("New profile", () => done({ kind: "new" }), last ? "btn big" : "btn primary big", card);
    if (profiles.length) {
      el("h3", "", "Profiles", card);
      const list = el("div", "profile-list", "", card);
      const render = () => {
        list.innerHTML = "";
        for (const p of listProfiles()) {
          const row = el("div", "profile", "", list);
          const info = el("div", "item-info", "", row);
          el("div", "item-name", p.name, info);
          el("div", "item-desc", profileLine(p), info);
          row.appendChild(button("Play", () => done({ kind: "load", id: p.id }), "btn primary"));
          row.appendChild(
            button("Delete", () => {
              if (confirm(`Delete ${p.name}'s profile? This can't be undone.`)) {
                deleteProfile(p.id);
                render();
              }
            }, "btn danger"),
          );
        }
      };
      render();
    }
    el("p", "title-foot", "Progress saves automatically to this browser.", card);
  });
}

function profileLine(p: ProfileMeta) {
  return `${p.farmName ?? DEFAULT_FARM_NAME} · ${p.horseName ? p.horseName + " · " : ""}Level ${p.level} · Day ${p.day} · ${formatPlayTime(p.playSeconds)} played`;
}

// ------------------------------------------------------------------ creator

function studio() {
  const scene = new THREE.Scene();
  scene.background = new THREE.Color(0xf6e8ee);
  scene.fog = new THREE.Fog(0xf6e8ee, 8, 22);
  const hemi = new THREE.HemisphereLight(0xffffff, 0xd8c0c8, 1.4);
  scene.add(hemi);
  const key = new THREE.DirectionalLight(0xfff4e8, 2.4);
  key.position.set(3, 6, 4);
  key.castShadow = true;
  key.shadow.mapSize.set(1024, 1024);
  key.shadow.bias = -0.0004;
  key.shadow.normalBias = 0.02;
  const sc = key.shadow.camera;
  sc.left = sc.bottom = -4;
  sc.right = sc.top = 4;
  scene.add(key);
  const floor = new THREE.Mesh(new THREE.CircleGeometry(6, 48), new THREE.MeshStandardMaterial({ color: 0xc8e0b0, roughness: 0.9 }));
  floor.rotation.x = -Math.PI / 2;
  floor.receiveShadow = true;
  scene.add(floor);
  return scene;
}

export function runCreator(renderer: THREE.WebGLRenderer, ui: UI): Promise<{ opts: NewGameOpts; story: boolean } | null> {
  return new Promise((resolve) => {
    const scene = studio();
    const camera = new THREE.PerspectiveCamera(36, 1, 0.1, 60);
    const stage = new THREE.Group();
    scene.add(stage);
    let look: PlayerLook = defaultLook("female");
    let name = "";
    let farmName = "";
    let horseName = "";
    let coat: string = "morgan_bay";
    let tack: string = STARTER_TACK[0];
    let avatar: Avatar | null = null;
    let horse: HorseModel | null = null;
    let tab: "you" | "horse" = "you";
    let spin = 0.6;

    const rebuild = () => {
      if (avatar) avatar.root.removeFromParent();
      avatar = new Avatar(dressFromLook(look));
      avatar.root.position.set(0.9, 0, 1.5);
      avatar.root.rotation.y = 0.75;
      stage.add(avatar.root);
      if (horse) {
        horse.dispose();
        horse.root.removeFromParent();
      }
      horse = new HorseModel(coat, "morgan", tack);
      horse.root.position.set(-0.8, 0, -0.5);
      horse.root.rotation.y = 0.55;
      stage.add(horse.root);
    };
    rebuild();

    const root = el("div", "creator", "", ui.root);
    const panel = el("div", "creator-panel", "", root);
    const render = () => {
      panel.innerHTML = "";
      el("h2", "", "Create your profile", panel);
      const tabs = el("div", "tabs", "", panel);
      button("You", () => ((tab = "you"), render()), `tab ${tab === "you" ? "on" : ""}`, tabs);
      button("Your Morgan", () => ((tab = "horse"), render()), `tab ${tab === "horse" ? "on" : ""}`, tabs);
      const field = (label: string, value: string, ph: string, max: number, set: (v: string) => void) => {
        const l = el("label", "field", label, panel);
        const i = el("input", "", "", l);
        i.value = value;
        i.placeholder = ph;
        i.maxLength = max;
        i.oninput = () => set(i.value);
        i.addEventListener("keydown", (e) => e.stopPropagation());
      };
      const chips = (label: string, opts: [string, string, string?][], cur: string, set: (v: string) => void) => {
        const r = el("div", "pick-row", "", panel);
        el("span", "pick-label", label, r);
        for (const [id, text, color] of opts) {
          const b = button(text, () => {
            set(id);
            rebuild();
            render();
          }, `chip ${cur === id ? "on" : ""}`, r);
          if (color) {
            const sw = el("span", "chip-sw", "", b);
            sw.style.background = color;
            b.prepend(sw);
          }
        }
      };
      if (tab === "you") {
        field("Your name", name, "Ari", 16, (v) => (name = v));
        field("Farm name", farmName, DEFAULT_FARM_NAME, FARM_NAME_MAX, (v) => (farmName = v));
        chips("I am a", [["female", "Girl"], ["male", "Boy"]], look.sex, (v) => {
          const sex = v as Sex;
          if (sex !== look.sex) {
            const d = defaultLook(sex);
            look = { ...d, skin: look.skin, hairColor: look.hairColor };
          }
        });
        chips("Skin", (Object.keys(SKIN) as (keyof typeof SKIN)[]).map((k) => [k, SKIN[k].label, hexCss(SKIN[k].color)]), look.skin, (v) => (look.skin = v as PlayerLook["skin"]));
        chips("Hair", (look.sex === "male" ? BOY_HAIR : GIRL_HAIR).map((h) => [h.id, h.label]), look.hair, (v) => (look.hair = v as PlayerLook["hair"]));
        chips("Hair color", (Object.keys(HAIR_COLOR) as (keyof typeof HAIR_COLOR)[]).map((k) => [k, HAIR_COLOR[k].label, hexCss(HAIR_COLOR[k].color)]), look.hairColor, (v) => (look.hairColor = v as PlayerLook["hairColor"]));
        chips("Shirt", Object.entries(SHIRTS).filter(([, s]) => s.catalog).map(([k, s]) => [k, s.label, hexCss(s.base)]), look.shirt, (v) => (look.shirt = v as PlayerLook["shirt"]));
        chips("Pants", Object.entries(PANTS).filter(([, s]) => s.catalog).map(([k, s]) => [k, s.label, hexCss(s.color)]), look.pants, (v) => (look.pants = v as PlayerLook["pants"]));
        chips("Boots", Object.entries(SHOES).filter(([, s]) => s.catalog).map(([k, s]) => [k, s.label]), look.shoes, (v) => (look.shoes = v as PlayerLook["shoes"]));
        button("Next: your Morgan →", () => ((tab = "horse"), render()), "btn primary", panel);
      } else {
        field("Horse's name", horseName, "Clover", 16, (v) => (horseName = v));
        chips("Coat", MORGAN_COATS.map((c) => [c, COAT_LABEL[c] ?? c, hexCss(coatDef(c).body)]), coat, (v) => (coat = v));
        chips("Tack", STARTER_TACK.map((t) => [t, tackDef(t).style === "english" ? `English ${tackDef(t).leather === 0x1a1410 || t.endsWith("black") ? "black" : "brown"}` : `Western ${t.endsWith("black") ? "black" : "brown"}`, hexCss(tackDef(t).pad)]), tack, (v) => (tack = v));
        el("p", "hint", "English tack includes a martingale. You can buy more sets at Gary's Tack.", panel);
        const row = el("div", "btn-row", "", panel);
        button("← Back", () => ((tab = "you"), render()), "btn", row);
        button("Begin the story", () => finish(true), "btn primary", row);
        button("Skip story", () => finish(false), "btn", row);
      }
      button("Cancel", () => {
        cleanup();
        resolve(null);
      }, "btn ghost", panel);
    };
    const finish = (story: boolean) => {
      cleanup();
      resolve({ opts: { name: name.trim().slice(0, 16) || "Ari", farmName: cleanFarmName(farmName), look, horseName: horseName.trim().slice(0, 16) || "Clover", coat, tack }, story });
    };
    render();

    let raf = 0;
    let last = performance.now();
    const loop = (now: number) => {
      raf = requestAnimationFrame(loop);
      const dt = Math.min(0.05, (now - last) / 1000);
      last = now;
      const w = innerWidth;
      const h = innerHeight;
      renderer.setSize(w, h, false);
      camera.aspect = w / h;
      camera.updateProjectionMatrix();
      spin += dt * 0.25;
      const wide = w > 820;
      if (wide) camera.setViewOffset(w, h, w * 0.2, 0, w, h);
      else camera.setViewOffset(w, h, 0, h * 0.22, w, h);
      camera.position.set(Math.sin(spin) * 0.6 + 5.4, 1.75, Math.cos(spin) * 0.8 + 3.4);
      camera.lookAt(0, 1.0, 0.3);
      avatar?.update(dt, { mode: "idle" });
      horse?.update(dt, { gait: "halt", lead: "left", speed: 0, turn: 0, jumpT: -1, swim: false, graze: false, move: "none" });
      renderer.render(scene, camera);
    };
    raf = requestAnimationFrame(loop);
    const cleanup = () => {
      cancelAnimationFrame(raf);
      root.remove();
      horse?.dispose();
    };
  });
}

function hexCss(c: number) {
  return `#${c.toString(16).padStart(6, "0")}`;
}

// ------------------------------------------------------------------ opening story

type StoryOpts = { name: string; farmName: string; horseName: string; coat: string; look: PlayerLook };

/** Little red barn + yard for the memory video and the then/now photos */
function memoryFarm(weathered: boolean) {
  const g = new THREE.Group();
  const ground = new THREE.Mesh(new THREE.PlaneGeometry(60, 60), new THREE.MeshStandardMaterial({ color: weathered ? 0x8a9a5a : 0x6cbf5a, roughness: 0.95 }));
  ground.rotation.x = -Math.PI / 2;
  ground.receiveShadow = true;
  g.add(ground);
  const red = weathered ? 0x8a7a70 : 0xb8323a;
  const trim = weathered ? 0xa8a090 : 0xf8f4ec;
  const barn = new THREE.Group();
  const body = new THREE.Mesh(new THREE.BoxGeometry(8, 5, 9), new THREE.MeshStandardMaterial({ color: red, roughness: 0.85 }));
  body.position.y = 2.5;
  body.castShadow = true;
  barn.add(body);
  const roofShape = new THREE.Shape();
  roofShape.moveTo(-4.4, 0);
  roofShape.lineTo(0, 3);
  roofShape.lineTo(4.4, 0);
  roofShape.closePath();
  const roof = new THREE.Mesh(new THREE.ExtrudeGeometry(roofShape, { depth: 9.6, bevelEnabled: false }), new THREE.MeshStandardMaterial({ color: weathered ? 0x4a4640 : 0x5a5f6a, roughness: 0.8 }));
  roof.position.set(0, 5, -4.8);
  roof.castShadow = true;
  barn.add(roof);
  const door = new THREE.Mesh(new THREE.PlaneGeometry(3, 3.6), new THREE.MeshStandardMaterial({ color: red, roughness: 0.8 }));
  door.position.set(0, 1.8, 4.51);
  barn.add(door);
  for (const r of [0.8, -0.8]) {
    const x = new THREE.Mesh(new THREE.BoxGeometry(0.18, 4.4, 0.05), new THREE.MeshStandardMaterial({ color: trim }));
    x.position.set(0, 1.8, 4.54);
    x.rotation.z = r;
    barn.add(x);
  }
  barn.rotation.y = 0.5;
  barn.position.set(-3, 0, -6);
  g.add(barn);
  // fence
  for (let i = 0; i < 9; i++) {
    const post = new THREE.Mesh(new THREE.BoxGeometry(0.15, 1.2, 0.15), new THREE.MeshStandardMaterial({ color: weathered ? 0x8a8070 : 0xffffff }));
    post.position.set(-8 + i * 2, 0.6, 3);
    if (weathered && i % 3 === 1) post.rotation.z = 0.3;
    g.add(post);
  }
  for (const y of [0.45, 0.95]) {
    const rail = new THREE.Mesh(new THREE.BoxGeometry(16, 0.1, 0.06), new THREE.MeshStandardMaterial({ color: weathered ? 0x8a8070 : 0xffffff }));
    rail.position.set(0, y, 3);
    if (weathered && y > 0.5) rail.rotation.z = 0.06;
    g.add(rail);
  }
  if (weathered) {
    const weed = new THREE.MeshStandardMaterial({ color: 0x6a7a3a });
    for (let i = 0; i < 40; i++) {
      const w = new THREE.Mesh(new THREE.ConeGeometry(0.15, 1 + Math.random(), 5), weed);
      w.position.set(-8 + Math.random() * 14, 0.5, -2 + Math.random() * 6);
      g.add(w);
    }
    const tire = new THREE.Mesh(new THREE.TorusGeometry(0.4, 0.15, 8, 16), new THREE.MeshStandardMaterial({ color: 0x1a1a1a }));
    tire.rotation.x = Math.PI / 2;
    tire.position.set(2, 0.15, 1);
    g.add(tire);
  } else {
    const flowers = new THREE.MeshStandardMaterial({ color: 0xff8ab0 });
    for (let i = 0; i < 18; i++) {
      const f = new THREE.Mesh(new THREE.SphereGeometry(0.15, 6, 5), flowers);
      f.position.set(-7 + i * 0.8, 0.2, 3.5);
      g.add(f);
    }
  }
  for (const [x, z] of [[9, -10], [12, -4], [-12, -12]] as [number, number][]) {
    const trunk = new THREE.Mesh(new THREE.CylinderGeometry(0.25, 0.35, 3, 8), new THREE.MeshStandardMaterial({ color: 0x6a4a30 }));
    trunk.position.set(x, 1.5, z);
    g.add(trunk);
    const crown = new THREE.Mesh(new THREE.SphereGeometry(2.2, 12, 10), new THREE.MeshStandardMaterial({ color: weathered ? 0x7a8a4a : 0x4a9a3a }));
    crown.position.set(x, 4, z);
    crown.castShadow = true;
    g.add(crown);
  }
  return g;
}

function lightScene(scene: THREE.Scene, sky: number, sunI = 2.4) {
  scene.background = new THREE.Color(sky);
  scene.add(new THREE.HemisphereLight(0xffffff, 0x6a8a50, 1.1));
  const sun = new THREE.DirectionalLight(0xfff0d8, sunI);
  sun.position.set(8, 12, 6);
  sun.castShadow = true;
  sun.shadow.mapSize.set(1024, 1024);
  sun.shadow.bias = -0.0004;
  const sc = sun.shadow.camera;
  sc.left = sc.bottom = -15;
  sc.right = sc.top = 15;
  scene.add(sun);
}

function photo(renderer: THREE.WebGLRenderer, weathered: boolean): string {
  const scene = new THREE.Scene();
  lightScene(scene, weathered ? 0xb8c0c8 : 0x9ad0f0, weathered ? 1.4 : 2.4);
  scene.add(memoryFarm(weathered));
  const cam = new THREE.PerspectiveCamera(45, 4 / 3, 0.1, 100);
  cam.position.set(6, 3.2, 12);
  cam.lookAt(-2, 2, -4);
  const rt = new THREE.WebGLRenderTarget(480, 360);
  rt.texture.colorSpace = THREE.SRGBColorSpace;
  renderer.setRenderTarget(rt);
  renderer.render(scene, cam);
  const buf = new Uint8Array(480 * 360 * 4);
  renderer.readRenderTargetPixels(rt, 0, 0, 480, 360, buf);
  renderer.setRenderTarget(null);
  rt.dispose();
  const c = document.createElement("canvas");
  c.width = 480;
  c.height = 360;
  const g = c.getContext("2d")!;
  const img = g.createImageData(480, 360);
  for (let y = 0; y < 360; y++) img.data.set(buf.subarray((359 - y) * 480 * 4, (360 - y) * 480 * 4), y * 480 * 4);
  g.putImageData(img, 0, 0);
  if (!weathered) {
    g.fillStyle = "rgba(255,210,150,0.18)";
    g.fillRect(0, 0, 480, 360);
  }
  return c.toDataURL("image/jpeg", 0.85);
}

function skylineTexture() {
  const c = document.createElement("canvas");
  c.width = 1024;
  c.height = 512;
  const g = c.getContext("2d")!;
  const grad = g.createLinearGradient(0, 0, 0, 512);
  grad.addColorStop(0, "#2a2a5a");
  grad.addColorStop(0.55, "#d86a7a");
  grad.addColorStop(1, "#f4b878");
  g.fillStyle = grad;
  g.fillRect(0, 0, 1024, 512);
  let x = 0;
  while (x < 1024) {
    const w = 30 + Math.random() * 70;
    const h = 120 + Math.random() * 300;
    g.fillStyle = `rgb(${30 + Math.random() * 20},${30 + Math.random() * 20},${50 + Math.random() * 30})`;
    g.fillRect(x, 512 - h, w, h);
    for (let wy = 512 - h + 8; wy < 500; wy += 14)
      for (let wx = x + 5; wx < x + w - 6; wx += 10) if (Math.random() < 0.35) {
        g.fillStyle = `rgba(255,${200 + Math.random() * 50},140,0.9)`;
        g.fillRect(wx, wy, 5, 7);
      }
    x += w + 2;
  }
  const t = new THREE.CanvasTexture(c);
  t.colorSpace = THREE.SRGBColorSpace;
  return t;
}

/** NYC → Mom's call → photos → the move upstate. Resolves when finished or skipped. */
export async function runOpening(renderer: THREE.WebGLRenderer, ui: UI, audio: GameAudio, o: StoryOpts) {
  let skipped = false;
  const skipBtn = button("Skip ▸▸", () => (skipped = true), "skip-btn", ui.root);
  const sleep = async (ms: number) => {
    const end = performance.now() + ms;
    while (performance.now() < end && !skipped) await wait(50);
  };
  let raf = 0;
  let frame: (dt: number) => void = () => {};
  let last = performance.now();
  const loop = (now: number) => {
    raf = requestAnimationFrame(loop);
    const dt = Math.min(0.05, (now - last) / 1000);
    last = now;
    renderer.setSize(innerWidth, innerHeight, false);
    frame(dt);
  };
  raf = requestAnimationFrame(loop);
  const say = async (speaker: string, text: string, ms = 3600) => {
    if (skipped) return;
    ui.subtitle(text, speaker);
    await sleep(ms);
  };
  const horseColor = (COAT_LABEL[o.coat] ?? "bay").toLowerCase();

  // ---------------- memory video (phone screen render target)
  const memScene = new THREE.Scene();
  lightScene(memScene, 0x9ad0f0);
  memScene.add(memoryFarm(false));
  const lesson = new HorseModel("lesson_brown", "quarter", "western_brown");
  memScene.add(lesson.root);
  const child = new Avatar({ ...dressFromLook({ ...o.look, shirt: "tee_horse", pants: "jeans", shoes: "western" }), age: "child" });
  child.setHelmet(true, 0xf4a8c0);
  lesson.seat.add(child.root);
  child.root.position.y = -child.hipY;
  const nina = new Avatar({
    ...npcDress({ male: false, skin: 0xf2d0b8, hair: "elder_curls", hairColor: 0xd8d4ce, shirt: { base: 0xc89aa8, pattern: "knit", accent: 0xf0e6d4 }, pants: 0x6a6a7a, shoes: "paddock", elder: true }),
  });
  memScene.add(nina.root);
  const memCam = new THREE.PerspectiveCamera(50, 0.5, 0.1, 100);
  const memRT = new THREE.WebGLRenderTarget(256, 512);
  memRT.texture.colorSpace = THREE.SRGBColorSpace;
  const screenMat = new THREE.MeshBasicMaterial({ map: memRT.texture, color: 0xfff0e0 });
  let memT = 0;
  const renderMemory = (dt: number) => {
    memT += dt;
    const a = memT * 0.18;
    const x = Math.cos(a) * 5;
    const z = Math.sin(a) * 3 + 2;
    lesson.root.position.set(x, 0, z);
    lesson.root.rotation.y = -a - Math.PI / 2;
    lesson.update(dt, { gait: "walk", lead: "left", speed: 1.0, turn: -0.2, jumpT: -1, swim: false, graze: false, move: "none" });
    child.update(dt, { mode: "ride", gaitPhase: lesson.gaitPhase, gait: "walk" });
    const nx = Math.cos(a - 0.22) * 6.2;
    const nz = Math.sin(a - 0.22) * 4.2 + 2;
    nina.root.position.set(nx, 0, nz);
    nina.root.rotation.y = -a - Math.PI / 2;
    nina.update(dt, { mode: "walk", speed: 1.0 });
    memCam.position.set(Math.sin(memT * 1.3) * 0.08, 1.6 + Math.sin(memT * 1.9) * 0.05, 11);
    memCam.lookAt(x * 0.6, 1.3, z * 0.4);
    renderer.setRenderTarget(memRT);
    renderer.render(memScene, memCam);
    renderer.setRenderTarget(null);
  };

  // ---------------- NYC apartment
  const apt = new THREE.Scene();
  apt.background = new THREE.Color(0x1a1a2a);
  apt.add(new THREE.HemisphereLight(0xfff0e8, 0x6a5a6a, 1.5));
  const lamp = new THREE.PointLight(0xffd8a8, 9, 10, 1.4);
  lamp.position.set(-1.6, 1.7, 1.2);
  lamp.castShadow = true;
  apt.add(lamp);
  const win = new THREE.DirectionalLight(0xd8a0c0, 0.8);
  win.position.set(4, 3, -3);
  apt.add(win);
  const wallMat = new THREE.MeshStandardMaterial({ color: 0xf4ece6, roughness: 0.9, side: THREE.BackSide });
  const room = new THREE.Mesh(new THREE.BoxGeometry(7, 3.2, 7), wallMat);
  room.position.y = 1.6;
  room.receiveShadow = true;
  apt.add(room);
  const floor = new THREE.Mesh(new THREE.PlaneGeometry(7, 7), new THREE.MeshStandardMaterial({ color: 0xb08a68, roughness: 0.6 }));
  floor.rotation.x = -Math.PI / 2;
  floor.position.y = 0.01;
  floor.receiveShadow = true;
  apt.add(floor);
  const rug = new THREE.Mesh(new THREE.CircleGeometry(1.4, 40), new THREE.MeshStandardMaterial({ color: 0xe8b8c8, roughness: 0.95 }));
  rug.rotation.x = -Math.PI / 2;
  rug.position.set(0.6, 0.02, 0);
  apt.add(rug);
  const city = new THREE.Mesh(new THREE.PlaneGeometry(4.4, 2.2), new THREE.MeshBasicMaterial({ map: skylineTexture() }));
  city.position.set(3.48, 1.7, 0);
  city.rotation.y = -Math.PI / 2;
  apt.add(city);
  for (const zz of [-2.25, 0, 2.25]) {
    const mull = new THREE.Mesh(new THREE.BoxGeometry(0.06, 2.3, 0.08), new THREE.MeshStandardMaterial({ color: 0xffffff }));
    mull.position.set(3.45, 1.7, zz * 0.98);
    apt.add(mull);
  }
  const sofaMat = new THREE.MeshStandardMaterial({ color: 0x7a8aa8, roughness: 0.9 });
  const sofa = new THREE.Group();
  const seat = new THREE.Mesh(new THREE.BoxGeometry(0.9, 0.42, 2.2), sofaMat);
  seat.position.y = 0.21;
  const back = new THREE.Mesh(new THREE.BoxGeometry(0.25, 0.9, 2.2), sofaMat);
  back.position.set(-0.45, 0.45, 0);
  const armL = new THREE.Mesh(new THREE.BoxGeometry(0.9, 0.62, 0.22), sofaMat);
  armL.position.set(0, 0.31, -1.1);
  const armR = armL.clone();
  armR.position.z = 1.1;
  sofa.add(seat, back, armL, armR);
  sofa.traverse((m) => ((m as THREE.Mesh).castShadow = (m as THREE.Mesh).receiveShadow = true));
  sofa.position.set(-1.9, 0, 0);
  apt.add(sofa);
  const pillow = new THREE.Mesh(new THREE.SphereGeometry(0.25, 16, 12), new THREE.MeshStandardMaterial({ color: 0xf4a8c0 }));
  pillow.scale.set(0.6, 1, 1.2);
  pillow.position.set(-2.1, 0.6, 0.75);
  apt.add(pillow);
  const table = new THREE.Mesh(new THREE.CylinderGeometry(0.5, 0.5, 0.06, 32), new THREE.MeshStandardMaterial({ color: 0xffffff, roughness: 0.4 }));
  table.position.set(-0.6, 0.45, 0);
  apt.add(table);
  const mug = new THREE.Mesh(new THREE.CylinderGeometry(0.05, 0.045, 0.1, 16), new THREE.MeshStandardMaterial({ color: 0xf4b8c8 }));
  mug.position.set(-0.5, 0.53, 0.15);
  apt.add(mug);
  const lampPole = new THREE.Mesh(new THREE.CylinderGeometry(0.02, 0.02, 1.6, 8), new THREE.MeshStandardMaterial({ color: 0x3a3a3a }));
  lampPole.position.set(-1.6, 0.8, 1.45);
  const shade = new THREE.Mesh(new THREE.CylinderGeometry(0.18, 0.28, 0.3, 20, 1, true), new THREE.MeshStandardMaterial({ color: 0xfff0d8, emissive: 0xffc890, emissiveIntensity: 0.8, side: THREE.DoubleSide }));
  shade.position.set(-1.6, 1.7, 1.45);
  apt.add(lampPole, shade);

  const me = new Avatar(dressFromLook({ ...o.look, shirt: "hoodie", pants: "jeans", shoes: "sneakers" }));
  me.root.position.set(-1.85, 0.48 - me.hipY, 0);
  me.root.rotation.y = 0;
  apt.add(me.root);
  me.attachPhone(screenMat);
  const cam = new THREE.PerspectiveCamera(42, 1, 0.02, 50);
  let camT = 0;
  const phoneWorld = new THREE.Vector3();
  let aptFrame = (dt: number) => {
    camT += dt;
    renderMemory(dt);
    me.update(dt, { mode: "phone" });
    me.phone?.getWorldPosition(phoneWorld);
    const k = Math.min(1, camT / 12);
    const e = k * k * (3 - 2 * k);
    const from = new THREE.Vector3(-2.75, 1.5, 0.6);
    const to = new THREE.Vector3(phoneWorld.x - 0.42, phoneWorld.y + 0.26, phoneWorld.z + 0.16);
    cam.position.lerpVectors(from, to, e);
    const look = new THREE.Vector3(-1.6, 0.9, 0).lerp(phoneWorld, e);
    cam.lookAt(look);
    cam.aspect = innerWidth / innerHeight;
    cam.updateProjectionMatrix();
    renderer.render(apt, cam);
  };
  frame = (dt) => aptFrame(dt);
  audio.setLocale("city");
  audio.setMusic(true, "story");
  await ui.fade(0, 1200);
  await say("", "New York City.", 2800);
  await say("", "An old video on my phone: me at five, on the brown lesson horse at Great-Grandma Nina's farm.", 4600);
  await say("Great-Grandma Nina (video)", `Heels down, sweetheart! Look at you go!`, 3400);
  await say("", "I watch it whenever I miss the smell of hay.", 3400);

  // ---------------- the call
  if (!skipped) {
    ui.subtitle(null);
    audio.setMusic(false);
    audio.startRing();
    const call = el("div", "call-card", "", ui.root);
    el("div", "call-who", "Mom ❤", call);
    el("div", "call-sub", "incoming call…", call);
    let answered = false;
    button("Answer", () => (answered = true), "btn primary", call);
    const until = performance.now() + 7000;
    while (!answered && !skipped && performance.now() < until) await wait(60);
    audio.stopRing();
    call.remove();
    aptFrame = (dt) => {
      camT += dt;
      renderMemory(dt * 0.0);
      me.update(dt, { mode: "phone" });
      cam.position.set(0.4, 1.35, 1.1);
      cam.lookAt(-1.75, 1.15, 0);
      cam.aspect = innerWidth / innerHeight;
      cam.updateProjectionMatrix();
      renderer.render(apt, cam);
    };
  }
  await say("Mom", "Hi sweetheart. Are you sitting down?", 3000);
  await say(o.name, "I'm on the couch. Mom, what's wrong?", 3000);
  await say("Mom", "Great-Grandma Nina passed away early this morning. Peacefully, in her sleep.", 4400);
  await say(o.name, "Oh, Mom…", 2400);
  await say("Mom", "She was ninety-eight, and she talked about you right up to the end. Her little cowgirl in the pink helmet.", 5000);
  await say("Mom", `Honey… she left you the farm. ${o.farmName}. All of it.`, 4200);
  await say("Mom", `And ${o.horseName}, her ${horseColor} Morgan, is still in the barn. Waiting for you.`, 4400);
  await say(o.name, "Me? The whole farm?", 2600);
  await say("Mom", "I'm sending you some pictures. It isn't quite how you remember it.", 3800);
  ui.subtitle(null);

  // ---------------- photos from Mom
  if (!skipped) {
    audio.chime();
    const then = photo(renderer, false);
    const now = photo(renderer, true);
    const card = el("div", "photo-card", "", ui.root);
    el("div", "photo-head", "Mom sent 2 photos", card);
    const row = el("div", "photo-row", "", card);
    for (const [src, cap] of [
      [then, "Then — the summer you were five"],
      [now, `Now — ${o.farmName} today`],
    ]) {
      const f = el("figure", "", "", row);
      const img = el("img", "", "", f);
      img.src = src!;
      el("figcaption", "", cap!, f);
    }
    await sleep(1200);
    await say("Mom", "The barn lost its red, and the yard's a mess since her knees gave out.", 4200);
    await say("Mom", "But Nina always said you'd be the one to bring it back.", 3800);
    await say(o.name, "Then I'm coming home, Mom. I'm moving to the farm.", 3800);
    card.remove();
    ui.subtitle(null);
  }

  // ---------------- the move upstate
  await ui.fade(1, 700);
  const road = new THREE.Scene();
  lightScene(road, 0xf4c8a8, 2.0);
  road.fog = new THREE.Fog(0xf4c8a8, 30, 140);
  const ground = new THREE.Mesh(new THREE.PlaneGeometry(400, 400), new THREE.MeshStandardMaterial({ color: 0x7ab85a }));
  ground.rotation.x = -Math.PI / 2;
  road.add(ground);
  const asphalt = new THREE.Mesh(new THREE.PlaneGeometry(400, 6), new THREE.MeshStandardMaterial({ color: 0x4a4a52, roughness: 0.9 }));
  asphalt.rotation.x = -Math.PI / 2;
  asphalt.position.y = 0.02;
  road.add(asphalt);
  const dashes: THREE.Mesh[] = [];
  for (let i = 0; i < 40; i++) {
    const d = new THREE.Mesh(new THREE.PlaneGeometry(2, 0.15), new THREE.MeshBasicMaterial({ color: 0xffe066 }));
    d.rotation.x = -Math.PI / 2;
    d.position.set(-200 + i * 10, 0.03, 0);
    road.add(d);
    dashes.push(d);
  }
  const trees: THREE.Object3D[] = [];
  for (let i = 0; i < 60; i++) {
    const t = new THREE.Group();
    const trunk = new THREE.Mesh(new THREE.CylinderGeometry(0.2, 0.3, 2, 6), new THREE.MeshStandardMaterial({ color: 0x6a4a30 }));
    trunk.position.y = 1;
    const crown = new THREE.Mesh(new THREE.SphereGeometry(1.6 + Math.random(), 10, 8), new THREE.MeshStandardMaterial({ color: 0x3a8a3a + Math.floor(Math.random() * 0x101010) }));
    crown.position.y = 3;
    crown.castShadow = true;
    t.add(trunk, crown);
    t.position.set(-200 + Math.random() * 400, 0, (Math.random() < 0.5 ? -1 : 1) * (6 + Math.random() * 30));
    road.add(t);
    trees.push(t);
  }
  const skyline = new THREE.Mesh(new THREE.PlaneGeometry(120, 30), new THREE.MeshBasicMaterial({ map: skylineTexture(), transparent: true, opacity: 0.8, fog: false }));
  skyline.position.set(-90, 12, -60);
  road.add(skyline);
  const car = new THREE.Group();
  const paint = new THREE.MeshPhysicalMaterial({ color: 0xf4a8c0, roughness: 0.3, clearcoat: 1 });
  const cbody = new THREE.Mesh(new THREE.BoxGeometry(4.2, 0.8, 1.8), paint);
  cbody.position.y = 0.7;
  const cab = new THREE.Mesh(new THREE.BoxGeometry(2.2, 0.7, 1.6), new THREE.MeshStandardMaterial({ color: 0x9ac0d8, roughness: 0.1, metalness: 0.3 }));
  cab.position.set(-0.2, 1.4, 0);
  car.add(cbody, cab);
  for (const [x, z] of [[1.3, 0.9], [1.3, -0.9], [-1.3, 0.9], [-1.3, -0.9]] as [number, number][]) {
    const w = new THREE.Mesh(new THREE.CylinderGeometry(0.36, 0.36, 0.25, 16), new THREE.MeshStandardMaterial({ color: 0x1a1a1a }));
    w.rotation.x = Math.PI / 2;
    w.position.set(x, 0.36, z);
    car.add(w);
  }
  for (let i = 0; i < 3; i++) {
    const box = new THREE.Mesh(new THREE.BoxGeometry(0.7, 0.45, 0.6), new THREE.MeshStandardMaterial({ color: 0xc8a070 }));
    box.position.set(-0.8 + i * 0.75, 2.0, (i % 2) * 0.2 - 0.1);
    car.add(box);
  }
  car.traverse((m) => ((m as THREE.Mesh).castShadow = true));
  car.position.z = 1.5;
  road.add(car);
  const rcam = new THREE.PerspectiveCamera(50, 1, 0.1, 400);
  let rt = 0;
  frame = (dt) => {
    rt += dt;
    const sp = 18;
    for (const d of dashes) {
      d.position.x -= sp * dt;
      if (d.position.x < -200) d.position.x += 400;
    }
    for (const t of trees) {
      t.position.x -= sp * dt;
      if (t.position.x < -200) t.position.x += 400;
    }
    skyline.position.x -= dt * 2.5;
    (skyline.material as THREE.MeshBasicMaterial).opacity = Math.max(0, 0.8 - rt * 0.07);
    car.position.y = Math.sin(rt * 14) * 0.015;
    rcam.position.set(6 - rt * 0.15, 2.6, 8);
    rcam.lookAt(-1, 1, 0);
    rcam.aspect = innerWidth / innerHeight;
    rcam.updateProjectionMatrix();
    audio.engineSpeed(0.6 + Math.sin(rt * 0.5) * 0.1);
    renderer.render(road, rcam);
  };
  if (!skipped) {
    audio.setLocale("car");
    audio.startEngine();
    await ui.fade(0, 800);
    await say("", "Two weeks later. One car, three boxes, and a whole new life.", 4200);
    await say("", "Goodbye, city. Hello, upstate.", 3600);
    await say("", `Next stop: ${o.farmName}.`, 3000);
    audio.stopEngine();
  }
  ui.subtitle(null);
  await ui.fade(1, 700);
  cancelAnimationFrame(raf);
  skipBtn.remove();
  document.querySelectorAll(".call-card, .photo-card").forEach((n) => n.remove());
  audio.stopRing();
  audio.stopEngine();
  lesson.dispose();
  memRT.dispose();
}
