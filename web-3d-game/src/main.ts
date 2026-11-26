import * as THREE from "three";
import "./style.css";
import { GameAudio } from "./game/audio.ts";
import { Game } from "./game/Game.ts";
import { createInput } from "./game/input.ts";
import { runCreator, runOpening, titleScreen } from "./game/opening.ts";
import { createNewPlayer, hydrate, loadPlayer, savePlayer, type PlayerState } from "./game/systems/playerState.ts";
import { listProfiles, setLastProfile, takeLegacySave } from "./game/systems/profiles.ts";
import { UI } from "./game/ui.ts";

const canvas = document.getElementById("game-canvas");
const app = document.getElementById("app");
if (!(canvas instanceof HTMLCanvasElement) || !app) throw new Error("Missing #game-canvas");

const renderer = new THREE.WebGLRenderer({ canvas, antialias: true, powerPreference: "high-performance", alpha: false });
renderer.setPixelRatio(Math.min(devicePixelRatio, 2));
renderer.setSize(innerWidth, innerHeight, false);
renderer.outputColorSpace = THREE.SRGBColorSpace;
renderer.toneMapping = THREE.ACESFilmicToneMapping;
renderer.toneMappingExposure = 1.18;
renderer.shadowMap.enabled = true;
renderer.shadowMap.type = THREE.PCFSoftShadowMap;

const ui = new UI(app);
const audio = new GameAudio();
const input = createInput(canvas);
const unlock = () => audio.unlock();
addEventListener("pointerdown", unlock);
addEventListener("keydown", unlock);

function migrateLegacy() {
  if (listProfiles().length) return;
  const data = takeLegacySave();
  if (!data || typeof data !== "object") return;
  try {
    const p = hydrate(data as Record<string, unknown>);
    p.introDone = true;
    savePlayer(p);
    setLastProfile(p.profileId);
  } catch {
    /* unreadable legacy save */
  }
}

async function play(player: PlayerState, firstArrival: boolean) {
  setLastProfile(player.profileId);
  await ui.fade(1, 300);
  const loading = document.createElement("div");
  loading.className = "loading";
  loading.textContent = `Arriving at ${player.farmName}…`;
  ui.root.appendChild(loading);
  await new Promise((r) => setTimeout(r, 30));
  let quit!: () => void;
  const done = new Promise<void>((r) => (quit = r));
  const game = new Game({ player, renderer, audio, ui, input, onQuit: () => quit() });
  await game.init();
  if (import.meta.env.DEV) (window as unknown as { __game: Game }).__game = game;
  loading.remove();
  game.start();
  if (firstArrival) game.arrive();
  game.save(false);
  await ui.fade(0, 900);
  await done;
  await ui.fade(1, 300);
  renderer.clear();
  await ui.fade(0, 300);
}

async function boot() {
  document.getElementById("loader")?.remove();
  migrateLegacy();
  for (;;) {
    const choice = await titleScreen(ui);
    if (choice.kind === "load") {
      const p = loadPlayer(choice.id);
      if (!p) {
        ui.toast("That profile couldn't be loaded.", "warn");
        continue;
      }
      await play(p, false);
      continue;
    }
    const res = await runCreator(renderer, ui);
    if (!res) continue;
    const player = createNewPlayer(res.opts);
    savePlayer(player);
    setLastProfile(player.profileId);
    if (res.story) {
      await ui.fade(1, 400);
      await runOpening(renderer, ui, audio, { ...res.opts });
    }
    player.introDone = true;
    savePlayer(player);
    await play(player, true);
  }
}

void boot().catch((err) => {
  console.error(err);
  const msg = document.createElement("div");
  msg.className = "loading";
  msg.textContent = "Something went wrong starting the game. Please reload.";
  ui.root.appendChild(msg);
});
