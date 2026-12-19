/**
 * Keyboard / mouse / touch input.
 * Riding: ↑ walk → trot → canter → gallop, ↓ slows one gait.
 * Free-play keys: 1 walk · 2 trot · 3 canter · 4 gallop · 5 passage · 6 piaffe · 7 pirouette · 0/8 collected.
 * ←/→ or A/D steer (canter lead follows the turn), Z/C pick a canter lead.
 * D dismounts (when halted). Wild taming: E pet · F feed · M mount.
 * T = fast turn during barrel racing / flat races. Mouse looks. Space jumps, Shift sprints.
 * On foot: WASD / arrows move relative to the camera.
 */

export type RideCmd = "up" | "down" | "leadLeft" | "leadRight" | "halt";
export type ActionCmd =
  | "interact"
  | "mount"
  | "dismount"
  | "feed"
  | "water"
  | "brush"
  | "lead"
  | "fastTurn"
  | "map"
  | "quests"
  | "bag"
  | "pause"
  /** Free-play gaits: 1 walk … 4 gallop · 5 passage · 6 piaffe · 7 pirouette */
  | "gait1"
  | "gait2"
  | "gait3"
  | "gait4"
  | "gait5"
  | "gait6"
  | "gait7"
  /** Collected modifier (any gait) */
  | "collected"
  | "camera";

export type InputState = {
  /** on-foot move axes (camera space): x right, y forward */
  moveX: number;
  moveY: number;
  /** riding steer −1 left … +1 right */
  steer: number;
  sprint: boolean;
  jumpHeld: boolean;
  lookDX: number;
  lookDY: number;
  zoom: number;
  ride: RideCmd[];
  actions: ActionCmd[];
  jumpPressed: boolean;
  jumpReleased: boolean;
  /** UI (modal) is capturing keys */
  uiOpen: boolean;
};

export function createInput(canvas: HTMLCanvasElement) {
  const s: InputState = {
    moveX: 0,
    moveY: 0,
    steer: 0,
    sprint: false,
    jumpHeld: false,
    lookDX: 0,
    lookDY: 0,
    zoom: 0,
    ride: [],
    actions: [],
    jumpPressed: false,
    jumpReleased: false,
    uiOpen: false,
  };
  const keys = new Set<string>();
  let touchMove = { x: 0, y: 0 };
  let touchSteer = 0;
  let btnSteer = 0;

  const sync = () => {
    const l = keys.has("KeyA") || keys.has("ArrowLeft");
    const r = keys.has("KeyD") || keys.has("ArrowRight");
    const f = keys.has("KeyW") || keys.has("ArrowUp");
    const b = keys.has("KeyS") || keys.has("ArrowDown");
    s.moveX = (r ? 1 : 0) - (l ? 1 : 0) + touchMove.x;
    s.moveY = (f ? 1 : 0) - (b ? 1 : 0) + touchMove.y;
    s.steer = Math.max(-1, Math.min(1, (r ? 1 : 0) - (l ? 1 : 0) + touchSteer + btnSteer));
    s.sprint = keys.has("ShiftLeft") || keys.has("ShiftRight");
    s.jumpHeld = keys.has("Space");
  };

  const MAP: Record<string, ActionCmd> = {
    KeyE: "interact",
    Enter: "interact",
    KeyM: "mount",
    KeyF: "feed",
    KeyR: "water",
    KeyB: "brush",
    KeyL: "lead",
    KeyT: "fastTurn",
    KeyN: "map",
    KeyJ: "quests",
    KeyI: "bag",
    Escape: "pause",
    Digit1: "gait1",
    Digit2: "gait2",
    Digit3: "gait3",
    Digit4: "gait4",
    Digit5: "gait5",
    Digit6: "gait6",
    Digit7: "gait7",
    Digit0: "collected",
    Digit8: "collected",
    KeyV: "camera",
  };

  const onDown = (e: KeyboardEvent) => {
    const tag = (e.target as HTMLElement)?.tagName;
    if (tag === "INPUT" || tag === "TEXTAREA" || tag === "SELECT") return;
    if (["ArrowUp", "ArrowDown", "ArrowLeft", "ArrowRight", "Space"].includes(e.code)) e.preventDefault();
    if (s.uiOpen && e.code !== "Escape") return;
    if (!e.repeat) {
      if (e.code === "ArrowUp" || e.code === "KeyW") s.ride.push("up");
      if (e.code === "ArrowDown" || e.code === "KeyS") s.ride.push("down");
      if (e.code === "KeyZ") s.ride.push("leadLeft");
      if (e.code === "KeyC") s.ride.push("leadRight");
      if (e.code === "KeyH") s.ride.push("halt");
      // D = dismount (also steers right while riding; Game ignores dismount unless halted)
      if (e.code === "KeyD" || e.code === "KeyX") s.actions.push("dismount");
      if (e.code === "Space") s.jumpPressed = true;
      const a = MAP[e.code];
      if (a) s.actions.push(a);
    }
    keys.add(e.code);
    sync();
  };
  const onUp = (e: KeyboardEvent) => {
    keys.delete(e.code);
    if (e.code === "Space") s.jumpReleased = true;
    sync();
  };
  const onBlur = () => {
    keys.clear();
    sync();
  };

  // mouse look: drag (or pointer lock after a click on the canvas)
  let drag = false;
  let lx = 0;
  let ly = 0;
  const onMouseDown = (e: MouseEvent) => {
    if (e.button !== 0 && e.button !== 2) return;
    drag = true;
    lx = e.clientX;
    ly = e.clientY;
  };
  const onMouseMove = (e: MouseEvent) => {
    if (document.pointerLockElement === canvas) {
      s.lookDX += e.movementX;
      s.lookDY += e.movementY;
    } else if (drag) {
      s.lookDX += e.clientX - lx;
      s.lookDY += e.clientY - ly;
      lx = e.clientX;
      ly = e.clientY;
    }
  };
  const onMouseUp = () => {
    drag = false;
  };
  const onDbl = () => {
    if (!s.uiOpen) canvas.requestPointerLock?.();
  };
  const onWheel = (e: WheelEvent) => {
    s.zoom += Math.sign(e.deltaY);
  };
  const onCtx = (e: Event) => e.preventDefault();

  // touch: left half = move stick, right half = look
  const touches = new Map<number, { x: number; y: number; ox: number; oy: number; kind: "move" | "look" }>();
  const onTouchStart = (e: TouchEvent) => {
    for (const t of Array.from(e.changedTouches)) {
      const kind = t.clientX < innerWidth * 0.45 ? "move" : "look";
      touches.set(t.identifier, { x: t.clientX, y: t.clientY, ox: t.clientX, oy: t.clientY, kind });
    }
  };
  const onTouchMove = (e: TouchEvent) => {
    e.preventDefault();
    for (const t of Array.from(e.changedTouches)) {
      const tt = touches.get(t.identifier);
      if (!tt) continue;
      if (tt.kind === "look") {
        s.lookDX += (t.clientX - tt.x) * 1.4;
        s.lookDY += (t.clientY - tt.y) * 1.4;
      } else {
        const dx = (t.clientX - tt.ox) / 60;
        const dy = (t.clientY - tt.oy) / 60;
        touchMove = { x: Math.max(-1, Math.min(1, dx)), y: Math.max(-1, Math.min(1, -dy)) };
        touchSteer = touchMove.x;
        sync();
      }
      tt.x = t.clientX;
      tt.y = t.clientY;
    }
  };
  const onTouchEnd = (e: TouchEvent) => {
    for (const t of Array.from(e.changedTouches)) {
      const tt = touches.get(t.identifier);
      if (tt?.kind === "move") {
        touchMove = { x: 0, y: 0 };
        touchSteer = 0;
        sync();
      }
      touches.delete(t.identifier);
    }
  };

  addEventListener("keydown", onDown);
  addEventListener("keyup", onUp);
  addEventListener("blur", onBlur);
  canvas.addEventListener("mousedown", onMouseDown);
  addEventListener("mousemove", onMouseMove);
  addEventListener("mouseup", onMouseUp);
  canvas.addEventListener("dblclick", onDbl);
  canvas.addEventListener("wheel", onWheel, { passive: true });
  canvas.addEventListener("contextmenu", onCtx);
  canvas.addEventListener("touchstart", onTouchStart, { passive: true });
  canvas.addEventListener("touchmove", onTouchMove, { passive: false });
  canvas.addEventListener("touchend", onTouchEnd);
  canvas.addEventListener("touchcancel", onTouchEnd);

  /** Buttons in the HUD push the same commands */
  const push = (cmd: ActionCmd | RideCmd | "jump") => {
    if (cmd === "jump") {
      s.jumpPressed = true;
      setTimeout(() => (s.jumpReleased = true), 180);
    } else if (["up", "down", "leadLeft", "leadRight", "halt"].includes(cmd)) s.ride.push(cmd as RideCmd);
    else s.actions.push(cmd as ActionCmd);
  };

  const consume = () => {
    const out = {
      ride: s.ride.splice(0),
      actions: s.actions.splice(0),
      look: { dx: s.lookDX, dy: s.lookDY },
      zoom: s.zoom,
      jumpPressed: s.jumpPressed,
      jumpReleased: s.jumpReleased,
    };
    s.lookDX = s.lookDY = 0;
    s.zoom = 0;
    s.jumpPressed = s.jumpReleased = false;
    return out;
  };

  /** Hold-to-turn buttons on the riding pad */
  const setSteer = (v: number) => {
    btnSteer = v;
    sync();
  };

  return { state: s, consume, push, setSteer, isDown: (code: string) => keys.has(code) };
}

export type Input = ReturnType<typeof createInput>;
