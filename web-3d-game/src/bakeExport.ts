/**
 * Browser bake: playable HorseModel + Avatar (ride pose) → GLB + OBJ on window.__bake.
 */
import * as THREE from "three";
import { GLTFExporter } from "three/examples/jsm/exporters/GLTFExporter.js";
import { OBJExporter } from "three/examples/jsm/exporters/OBJExporter.js";
import { Avatar, dressFromLook } from "./game/avatar.ts";
import { HorseModel } from "./game/horseModel.ts";
import { defaultLook } from "./game/systems/appearance.ts";

const logEl = document.getElementById("log");
const log = (s: string) => {
  if (logEl) logEl.textContent += `\n${s}`;
  console.log(s);
};

function exportGLB(root: THREE.Object3D): Promise<ArrayBuffer> {
  return new Promise((resolve, reject) => {
    new GLTFExporter().parse(
      root,
      (result) => {
        if (result instanceof ArrayBuffer) resolve(result);
        else reject(new Error("expected binary glb"));
      },
      (err) => reject(err),
      { binary: true, onlyVisible: true, embedImages: true },
    );
  });
}

/** Flatten materials to vertex colors / solid for OBJ (no canvas maps) */
function prepareForObj(root: THREE.Object3D) {
  const clone = root.clone(true);
  clone.traverse((o) => {
    const m = o as THREE.Mesh;
    if (!m.isMesh) return;
    const mats = Array.isArray(m.material) ? m.material : [m.material];
    const first = mats[0] as THREE.MeshStandardMaterial;
    const c = first?.color ? first.color.clone() : new THREE.Color(0x888888);
    if (first?.map) {
      // keep approximate tint
      c.multiplyScalar(0.95);
    }
    m.material = new THREE.MeshStandardMaterial({
      color: c,
      roughness: first?.roughness ?? 0.7,
      metalness: 0,
      vertexColors: !!m.geometry?.attributes?.color,
      side: THREE.DoubleSide,
    });
  });
  return clone;
}

async function main() {
  const horse = new HorseModel("morgan_bay", "morgan", "western_brown");
  for (let i = 0; i < 10; i++) {
    horse.update(0.05, {
      gait: "halt",
      lead: "left",
      speed: 0,
      turn: 0,
      jumpT: -1,
      swim: false,
      graze: false,
      move: "none",
    });
  }
  horse.root.updateMatrixWorld(true);
  const hb = new THREE.Box3().setFromObject(horse.root);
  horse.root.position.y -= hb.min.y;
  horse.root.updateMatrixWorld(true);

  const look = defaultLook("female");
  look.shirt = "plaid_red";
  look.pants = "jeans";
  look.shoes = "western";
  look.hair = "ponytail";
  const avatar = new Avatar(dressFromLook(look));
  for (let i = 0; i < 36; i++) {
    avatar.update(0.05, { mode: "ride", gaitPhase: 0, gait: "halt", twoPoint: 0.1, lean: 0 });
  }
  avatar.root.updateMatrixWorld(true);

  const horseBuf = await exportGLB(horse.root);
  const riderBuf = await exportGLB(avatar.root);
  const horseObj = new OBJExporter().parse(prepareForObj(horse.root));
  const riderObj = new OBJExporter().parse(prepareForObj(avatar.root));

  const seatLocal = horse.seat.position.clone();
  const meta = {
    seat: [+seatLocal.x.toFixed(4), +(seatLocal.y + horse.root.position.y).toFixed(4), +seatLocal.z.toFixed(4)],
    hipY: +avatar.hipY.toFixed(4),
    coat: "morgan_bay",
    tack: "western_brown",
    look: { shirt: look.shirt, pants: look.pants, shoes: look.shoes, hair: look.hair },
    note: "v11 web parity — HorseModel + Avatar. Parent rider to seat at (0,-hipY,0).",
  };

  (window as unknown as { __bake: Record<string, unknown> }).__bake = {
    horse: horseBuf,
    rider: riderBuf,
    horseObj,
    riderObj,
    meta,
    horseBytes: horseBuf.byteLength,
    riderBytes: riderBuf.byteLength,
  };
  log(JSON.stringify({ horseBytes: horseBuf.byteLength, riderBytes: riderBuf.byteLength, meta }));
  (window as unknown as { __ready: boolean }).__ready = true;
}

main().catch((e) => {
  console.error(e);
  log(String(e));
  (window as unknown as { __ready: boolean; __error: string }).__ready = true;
  (window as unknown as { __error: string }).__error = String(e);
});
