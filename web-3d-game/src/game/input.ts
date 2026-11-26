export type InputState = {
  forward: number;
  turn: number;
  jump: boolean;
  halt: boolean;
  lookDX: number;
  lookDY: number;
  pointerLocked: boolean;
};

export function createInput(canvas: HTMLCanvasElement): {
  state: InputState;
  dispose: () => void;
} {
  const state: InputState = {
    forward: 0,
    turn: 0,
    jump: false,
    halt: false,
    lookDX: 0,
    lookDY: 0,
    pointerLocked: false,
  };

  const keys = new Set<string>();
  let jumpQueued = false;

  const syncKeys = () => {
    const up = keys.has("KeyW") || keys.has("ArrowUp");
    const down = keys.has("KeyS") || keys.has("ArrowDown");
    const left = keys.has("KeyA") || keys.has("ArrowLeft");
    const right = keys.has("KeyD") || keys.has("ArrowRight");
    // keyboard overlays stick; stick applied separately each frame via setStick
    keyForward = (up ? 1 : 0) + (down ? -1 : 0);
    keyTurn = (left ? 1 : 0) + (right ? -1 : 0);
    state.halt = keys.has("ShiftLeft") || keys.has("ShiftRight") || haltHeld;
    if (jumpQueued || keys.has("Space")) {
      state.jump = true;
      jumpQueued = false;
    }
  };

  let keyForward = 0;
  let keyTurn = 0;
  let stickForward = 0;
  let stickTurn = 0;
  let haltHeld = false;
  let lookTouchId: number | null = null;
  let lookLastX = 0;
  let lookLastY = 0;

  const onKeyDown = (e: KeyboardEvent) => {
    keys.add(e.code);
    if (e.code === "Space") {
      e.preventDefault();
      jumpQueued = true;
    }
    syncKeys();
  };
  const onKeyUp = (e: KeyboardEvent) => {
    keys.delete(e.code);
    syncKeys();
  };

  const onClick = () => {
    if (!state.pointerLocked) {
      canvas.requestPointerLock?.();
    }
  };

  const onPointerLock = () => {
    state.pointerLocked = document.pointerLockElement === canvas;
  };

  const onMouseMove = (e: MouseEvent) => {
    if (!state.pointerLocked) return;
    state.lookDX += e.movementX;
    state.lookDY += e.movementY;
  };

  // Touch stick
  const stickEl = document.getElementById("move-stick");
  const knob = document.getElementById("move-knob");
  const lookPad = document.getElementById("look-pad");
  const btnJump = document.getElementById("btn-jump");
  const btnHalt = document.getElementById("btn-halt");
  const touchRoot = document.getElementById("touch");

  const coarse =
    window.matchMedia("(pointer: coarse)").matches || window.innerWidth <= 900;
  if (coarse && touchRoot) touchRoot.classList.add("visible");

  let stickTouchId: number | null = null;

  const setStickFromEvent = (clientX: number, clientY: number) => {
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
    stickForward = -dy / max;
  };

  const resetStick = () => {
    stickForward = 0;
    stickTurn = 0;
    if (knob) knob.style.transform = "translate(0, 0)";
  };

  stickEl?.addEventListener(
    "pointerdown",
    (e) => {
      e.preventDefault();
      stickTouchId = e.pointerId;
      stickEl.setPointerCapture(e.pointerId);
      setStickFromEvent(e.clientX, e.clientY);
    },
    { passive: false },
  );
  stickEl?.addEventListener("pointermove", (e) => {
    if (e.pointerId !== stickTouchId) return;
    setStickFromEvent(e.clientX, e.clientY);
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

  btnJump?.addEventListener("pointerdown", (e) => {
    e.preventDefault();
    jumpQueued = true;
  });
  btnHalt?.addEventListener("pointerdown", (e) => {
    e.preventDefault();
    haltHeld = true;
    state.halt = true;
  });
  btnHalt?.addEventListener("pointerup", () => {
    haltHeld = false;
  });
  btnHalt?.addEventListener("pointercancel", () => {
    haltHeld = false;
  });

  window.addEventListener("keydown", onKeyDown);
  window.addEventListener("keyup", onKeyUp);
  canvas.addEventListener("click", onClick);
  document.addEventListener("pointerlockchange", onPointerLock);
  window.addEventListener("mousemove", onMouseMove);

  const sample = () => {
    syncKeys();
    const f = clamp(keyForward + stickForward, -1, 1);
    const t = clamp(keyTurn + stickTurn, -1, 1);
    state.forward = f;
    state.turn = t;
  };

  // expose sample via polling in game loop by wrapping getters — mutate before read
  const orig = state;
  const proxy = new Proxy(orig, {
    get(target, prop, receiver) {
      if (
        prop === "forward" ||
        prop === "turn" ||
        prop === "halt" ||
        prop === "jump"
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
      document.removeEventListener("pointerlockchange", onPointerLock);
      window.removeEventListener("mousemove", onMouseMove);
    },
  };
}

function clamp(v: number, a: number, b: number) {
  return Math.max(a, Math.min(b, v));
}

/** Consume look deltas and jump flag for this frame */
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
