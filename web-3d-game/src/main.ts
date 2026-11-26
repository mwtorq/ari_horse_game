import "./style.css";
import { Game } from "./game/Game.ts";

const canvas = document.getElementById("game-canvas");
if (!(canvas instanceof HTMLCanvasElement)) {
  throw new Error("Missing #game-canvas");
}

const game = new Game(canvas);
void game.start().catch((err) => {
  console.error(err);
  const loader = document.getElementById("loader");
  if (loader) loader.textContent = "Could not start the ride. Check console.";
});
