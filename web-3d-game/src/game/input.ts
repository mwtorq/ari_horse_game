import { stepGaitDown, stepGaitUp, type GaitId } from "./gaits.ts";

export type GaitCommand = "up" | "down" | "halt";
export type ActionCommand =
  | "feed"
  | "mount"
  | "brush"
  | "lead"
  | "dismount"
  | "wash"
  | "pasture"
  | "interact"
  | "fastTurn"
  | "water"
  | "mine";

export type InputState = {
  turn: number;
  jump: boolean;
  lookDX: number;
  lookDY: number;
  pointerLocked: boolean;
  gaitCmds: GaitCommand[];
  actionCmds: ActionCommand[];
  sprint: boolean;
  moveZ: number; // on-foot forward
};

export function createInput(canvas: HTMLCanvasElement): {
  state: InputState;
  dispose: () => void;
} {
  const state: InputState = {
    turn: 0,
    jump: false,
    lookDX: 0,
    lookDY: 0,
    pointerLocked: false,
    gaitCmds: [],
    actionCmds: [],
    sprint: false,
    moveZ: 0,
  };

  const keys = new Set<string>();
  let jumpQueued = false;
  let keyTurn = 0;
  let stickTurn = 0;
  let lookTouchId: number | null = null;
  let lookLastX = 0;
  let lookLastY = 0;

  const queueGait = (cmd: GaitCommand) => {
    state.gaitCmds.push(cmd);
  };
  const queueAction = (cmd: ActionCommand) => {
    state.actionCmds.push(cmd);
  };

  const syncTurn = () => {
    const left = keys.has("ArrowLeft") || keys.has("KeyA") || keys.has("KeyQ");
    const right = keys.has("ArrowRight") || keys.has("KeyD") || keys.has("KeyE");
    // E is interact — don't use as steer when alone; Q/E fine steer only with Arrow/A/D preferred
    const left2 = keys.has("ArrowLeft") || keys.has("KeyA");
    const right2 = keys.has("ArrowRight") || keys.has("KeyD");
    keyTurn = (left2 ? 1 : 0) + (right2 ? -1 : 0);
    void left;
    void right;
    const fwd = keys.has("KeyW") || keys.has("KeyZ");
    const back = keys.has("KeyS");
    state.moveZ = (fwd ? 1 : 0) + (back ? -1 : 0);
    state.sprint = keys.has("ShiftLeft") || keys.has("ShiftRight");
  };

  const onKeyDown = (e: KeyboardEvent) => {
    if (
      e.code === "ArrowUp" ||
      e.code === "ArrowDown" ||
      e.code === "ArrowLeft" ||
      e.code === "ArrowRight" ||
      e.code === "Space"
    ) {
      e.preventDefault();
    }

    if (!keys.has(e.code)) {
      if (e.code === "ArrowUp") queueGait("up");
      if (e.code === "ArrowDown") queueGait("down");
      if (e.code === "KeyH") queueGait("halt");
      if (e.code === "KeyF") queueAction("feed");
      if (e.code === "KeyM") queueAction("mount");
      if (e.code === "KeyB") queueAction("brush");
      if (e.code === "KeyL") queueAction("lead");
      if (e.code === "KeyD") queueAction("dismount");
      if (e.code === "KeyC") queueAction("wash");
      if (e.code === "KeyP") queueAction("pasture");
      if (e.code === "KeyR") queueAction("water");
      if (e.code === "KeyE") queueAction("interact");
      if (e.code === "KeyT") queueAction("fastTurn");
      if (e.code === "KeyG") queueAction("mine");
    }

    keys.add(e.code);
    if (e.code === "Space") jumpQueued = true;
    syncTurn();
  };

  const onKeyUp = (e: KeyboardEvent) => {
    keys.delete(e.code);
    syncTurn();
  };

  let dragLook = false;
  let dragLastX = 0;
  let dragLastY = 0;

  const onClick = () => {
    if (!state.pointerLocked) canvas.requestPointerLock?.();
  };

  const onPointerLock = () => {
    state.pointerLocked = document.pointerLockElement === canvas;
  };

  const onMouseMove = (e: MouseEvent) => {
    if (state.pointerLocked) {
      state.lookDX += e.movementX;
      state.lookDY += e.movementY;
      return;
    }
    if (dragLook) {
      state.lookDX += e.clientX - dragLastX;
      state.lookDY += e.clientY - dragLastY;
      dragLastX = e.clientX;
      dragLastY = e.clientY;
    }
  };

  const onMouseDown = (e: MouseEvent) => {
    if (e.button !== 0) return;
    if (state.pointerLocked) return;
    dragLook = true;
    dragLastX = e.clientX;
    dragLastY = e.clientY;
  };
  const onMouseUp = () => {
    dragLook = false;
  };

  const touchRoot = document.getElementById("touch");
  const lookPad = document.getElementById("look-pad");
  const stickEl = document.getElementById("turn-stick");
  const knob = document.getElementById("turn-knob");
  const coarse =
    window.matchMedia("(pointer: coarse)").matches || window.innerWidth <= 900;
  if (coarse && touchRoot) touchRoot.classList.add("visible");

  let stickTouchId: number | null = null;

  const setStick = (clientX: number, clientY: number) => {
    if (!stickEl || !knob) return;
    const rect = stickEl.getBoundingClientRect();
    const cx = rect.left + rect.width / 2;
    const cy = rect.top + rect.height / 2;
    let dx = clientX - cx;
    let dy = clientY - cy;
    const max = rect.width * 0.38;
    const len = Math.hypot(dx, dy) || 1;
    if (len > max) {
      dx = (dx / len) * max;
      dy = (dy / len) * max;
    }
    knob.style.transform = `translate(${dx}px, ${dy}px)`;
    stickTurn = -dx / max;
  };

  const resetStick = () => {
    stickTurn = 0;
    if (knob) knob.style.transform = "translate(0, 0)";
  };

  stickEl?.addEventListener(
    "pointerdown",
    (e) => {
      e.preventDefault();
      stickTouchId = e.pointerId;
      stickEl.setPointerCapture(e.pointerId);
      setStick(e.clientX, e.clientY);
    },
    { passive: false },
  );
  stickEl?.addEventListener("pointermove", (e) => {
    if (e.pointerId !== stickTouchId) return;
    setStick(e.clientX, e.clientY);
  });
  const endStick = (e: PointerEvent) => {
    if (e.pointerId !== stickTouchId) return;
    stickTouchId = null;
    resetStick();
  };
  stickEl?.addEventListener("pointerup", endStick);
  stickEl?.addEventListener("pointercancel", endStick);

  lookPad?.addEventListener(
    "pointerdown",
    (e) => {
      e.preventDefault();
      lookTouchId = e.pointerId;
      lookLastX = e.clientX;
      lookLastY = e.clientY;
      lookPad.setPointerCapture(e.pointerId);
    },
    { passive: false },
  );
  lookPad?.addEventListener("pointermove", (e) => {
    if (e.pointerId !== lookTouchId) return;
    state.lookDX += e.clientX - lookLastX;
    state.lookDY += e.clientY - lookLastY;
    lookLastX = e.clientX;
    lookLastY = e.clientY;
  });
  const endLook = (e: PointerEvent) => {
    if (e.pointerId !== lookTouchId) return;
    lookTouchId = null;
  };
  lookPad?.addEventListener("pointerup", endLook);
  lookPad?.addEventListener("pointercancel", endLook);

  const bindBtn = (id: string, fn: () => void) => {
    const el = document.getElementById(id);
    el?.addEventListener("pointerdown", (e) => {
      e.preventDefault();
      fn();
    });
  };
  bindBtn("btn-gait-up", () => queueGait("up"));
  bindBtn("btn-gait-down", () => queueGait("down"));
  const bindHold = (id: string, code: string) => {
    const el = document.getElementById(id);
    el?.addEventListener("pointerdown", (e) => {
      e.preventDefault();
      keys.add(code);
      syncTurn();
      el.setPointerCapture(e.pointerId);
    });
    el?.addEventListener("pointerup", () => {
      keys.delete(code);
      syncTurn();
    });
    el?.addEventListener("pointercancel", () => {
      keys.delete(code);
      syncTurn();
    });
  };
  bindHold("btn-steer-l", "ArrowLeft");
  bindHold("btn-steer-r", "ArrowRight");

  bindBtn("btn-halt", () => queueGait("halt"));
  bindBtn("btn-jump", () => {
    jumpQueued = true;
  });
  bindBtn("btn-feed", () => queueAction("feed"));
  bindBtn("btn-water", () => queueAction("water"));
  bindBtn("btn-mount", () => queueAction("mount"));
  bindBtn("btn-brush", () => queueAction("brush"));
  bindBtn("btn-lead", () => queueAction("lead"));
  bindBtn("btn-dismount", () => queueAction("dismount"));
  bindBtn("btn-interact", () => queueAction("interact"));

  window.addEventListener("keydown", onKeyDown);
  window.addEventListener("keyup", onKeyUp);
  canvas.addEventListener("click", onClick);
  canvas.addEventListener("mousedown", onMouseDown);
  window.addEventListener("mouseup", onMouseUp);
  document.addEventListener("pointerlockchange", onPointerLock);
  window.addEventListener("mousemove", onMouseMove);

  const sample = () => {
    syncTurn();
    state.turn = clamp(keyTurn + stickTurn, -1, 1);
    if (jumpQueued) {
      state.jump = true;
      jumpQueued = false;
    }
  };

  const proxy = new Proxy(state, {
    get(target, prop, receiver) {
      if (
        prop === "turn" ||
        prop === "jump" ||
        prop === "gaitCmds" ||
        prop === "actionCmds" ||
        prop === "sprint" ||
        prop === "moveZ"
      ) {
        sample();
      }
      return Reflect.get(target, prop, receiver);
    },
  }) as InputState;

  return {
    state: proxy,
    dispose: () => {
      window.removeEventListener("keydown", onKeyDown);
      window.removeEventListener("keyup", onKeyUp);
      canvas.removeEventListener("click", onClick);
      canvas.removeEventListener("mousedown", onMouseDown);
      window.removeEventListener("mouseup", onMouseUp);
      document.removeEventListener("pointerlockchange", onPointerLock);
      window.removeEventListener("mousemove", onMouseMove);
    },
  };
}

function clamp(v: number, a: number, b: number) {
  return Math.max(a, Math.min(b, v));
}

export function consumeLook(state: InputState): { dx: number; dy: number } {
  const dx = state.lookDX;
  const dy = state.lookDY;
  state.lookDX = 0;
  state.lookDY = 0;
  return { dx, dy };
}

export function consumeJump(state: InputState): boolean {
  const j = state.jump;
  state.jump = false;
  return j;
}

export function consumeGaitCmds(state: InputState): GaitCommand[] {
  return state.gaitCmds.splice(0, state.gaitCmds.length);
}

export function consumeActionCmds(state: InputState): ActionCommand[] {
  return state.actionCmds.splice(0, state.actionCmds.length);
}

export function applyGaitCommand(current: GaitId, cmd: GaitCommand): GaitId {
  switch (cmd) {
    case "up":
      return stepGaitUp(current);
    case "down":
      return stepGaitDown(current);
    case "halt":
      return "halt";
  }
}
