/** DOM HUD + modals. Everything is created here so index.html stays minimal. */

export function el<K extends keyof HTMLElementTagNameMap>(tag: K, cls = "", text = "", parent?: HTMLElement): HTMLElementTagNameMap[K] {
  const e = document.createElement(tag);
  if (cls) e.className = cls;
  if (text) e.textContent = text;
  if (parent) parent.appendChild(e);
  return e;
}

export function button(label: string, onClick: () => void, cls = "btn", parent?: HTMLElement) {
  const b = el("button", cls, label, parent);
  b.type = "button";
  b.addEventListener("click", (e) => {
    e.stopPropagation();
    onClick();
  });
  return b;
}

export type Bar = { label: string; value: number; color?: string };

export class UI {
  readonly root: HTMLElement;
  private hud: HTMLElement;
  private stats: HTMLElement;
  private xpFill: HTMLElement;
  private clock: HTMLElement;
  private quests: HTMLElement;
  private person: HTMLElement;
  private horse: HTMLElement;
  private gait: HTMLElement;
  private promptEl: HTMLElement;
  private toasts: HTMLElement;
  private banner: HTMLElement;
  private showHud: HTMLElement;
  private meter: HTMLElement;
  private meterFill: HTMLElement;
  private meterZone: HTMLElement;
  private savedEl: HTMLElement;
  private fadeEl: HTMLElement;
  private subs: HTMLElement;
  private modalEl: HTMLElement | null = null;
  private onModalClose: (() => void) | null = null;
  readonly minimap: HTMLCanvasElement;
  readonly touch: HTMLElement;
  private placeEl: HTMLElement;
  private actionBar: HTMLElement;
  private actionKey = "";
  /** called when an action-bar button or the interact prompt is tapped */
  onAction: ((id: string) => void) | null = null;
  onModalChange: ((open: boolean) => void) | null = null;

  constructor(parent: HTMLElement) {
    this.root = el("div", "ui", "", parent);
    this.hud = el("div", "hud hidden", "", this.root);
    const top = el("div", "hud-top", "", this.hud);
    this.stats = el("div", "hud-stats", "", top);
    const xp = el("div", "xp-bar", "", top);
    this.xpFill = el("div", "xp-fill", "", xp);
    this.clock = el("div", "hud-clock", "", top);
    this.placeEl = el("div", "hud-place", "", this.hud);
    this.quests = el("div", "hud-quests", "", this.hud);
    this.person = el("div", "hud-person", "", this.hud);
    this.horse = el("div", "hud-horse hidden", "", this.hud);
    this.gait = el("div", "hud-gait hidden", "", this.hud);
    this.promptEl = el("div", "hud-prompt hidden", "", this.hud);
    this.promptEl.addEventListener("click", () => this.onAction?.("interact"));
    this.actionBar = el("div", "action-bar", "", this.hud);
    this.toasts = el("div", "toasts", "", this.root);
    this.banner = el("div", "banner hidden", "", this.root);
    this.showHud = el("div", "show-hud hidden", "", this.hud);
    this.meter = el("div", "meter hidden", "", this.hud);
    const track = el("div", "meter-track", "", this.meter);
    this.meterZone = el("div", "meter-zone", "", track);
    this.meterFill = el("div", "meter-fill", "", track);
    el("div", "meter-label", "Hold Space for power · release at the takeoff ring", this.meter);
    this.savedEl = el("div", "saved hidden", "Saved", this.root);
    this.minimap = el("canvas", "minimap", "", this.hud);
    this.minimap.width = 180;
    this.minimap.height = 180;
    this.touch = el("div", "touch hidden", "", this.root);
    this.subs = el("div", "subs hidden", "", this.root);
    this.fadeEl = el("div", "fade", "", this.root);
  }

  showHudLayer(on: boolean) {
    this.hud.classList.toggle("hidden", !on);
  }

  setStats(coins: number, level: number, xp: number, xpNext: number, name: string) {
    this.stats.innerHTML = "";
    el("span", "stat name", name, this.stats);
    el("span", "stat coins", `🪙 ${coins}`, this.stats);
    el("span", "stat level", `Lv ${level}`, this.stats);
    this.xpFill.style.width = `${Math.min(100, (xp / Math.max(1, xpNext)) * 100)}%`;
    this.xpFill.title = `${xp} / ${xpNext} XP`;
  }

  setClock(text: string, night: boolean) {
    this.clock.textContent = text;
    this.clock.classList.toggle("night", night);
  }

  setPlace(name: string) {
    if (this.placeEl.textContent !== name) {
      this.placeEl.textContent = name;
      this.placeEl.classList.remove("pop");
      void this.placeEl.offsetWidth;
      this.placeEl.classList.add("pop");
    }
  }

  setQuests(rows: { title: string; progress: string; done: boolean }[]) {
    this.quests.innerHTML = "";
    el("div", "hud-quests-title", "Today", this.quests);
    for (const r of rows.slice(0, 5)) {
      const row = el("div", `q ${r.done ? "done" : ""}`, "", this.quests);
      el("span", "q-title", r.title, row);
      el("span", "q-prog", r.progress, row);
    }
    el("div", "hud-hint", "J quests · N map · I bag · Esc menu", this.quests);
  }

  setPerson(name: string, bars: Bar[], withHorse = false) {
    this.person.classList.toggle("with-horse", withHorse);
    this.person.innerHTML = "";
    el("div", "horse-name", name, this.person);
    for (const b of bars) {
      const r = el("div", "bar-row", "", this.person);
      el("span", "bar-label", b.label, r);
      const t = el("div", "bar", "", r);
      const f = el("div", "bar-fill", "", t);
      f.style.width = `${Math.max(0, Math.min(100, b.value))}%`;
      f.style.background = b.color ?? (b.value < 30 ? "#e0605a" : b.value < 60 ? "#e8b84a" : "#5ab86a");
    }
  }

  setHorse(name: string | null, bars: Bar[] = [], note = "") {
    this.horse.classList.toggle("hidden", !name);
    if (!name) return;
    this.horse.innerHTML = "";
    el("div", "horse-name", name, this.horse);
    for (const b of bars) {
      const r = el("div", "bar-row", "", this.horse);
      el("span", "bar-label", b.label, r);
      const t = el("div", "bar", "", r);
      const f = el("div", "bar-fill", "", t);
      f.style.width = `${Math.max(0, Math.min(100, b.value))}%`;
      f.style.background = b.color ?? (b.value < 30 ? "#e0605a" : b.value < 60 ? "#e8b84a" : "#5ab86a");
    }
    if (note) el("div", "horse-note", note, this.horse);
  }

  setGait(text: string | null, mph = 0, stamina = 100, staminaLabel = "Energy") {
    this.gait.classList.toggle("hidden", text === null);
    if (text === null) return;
    this.gait.innerHTML = "";
    el("div", "gait-name", text, this.gait);
    el("div", "gait-speed", `${mph.toFixed(0)} mph`, this.gait);
    const t = el("div", "bar small", "", this.gait);
    const f = el("div", "bar-fill", "", t);
    f.style.width = `${stamina}%`;
    f.style.background = stamina < 25 ? "#e0605a" : "#6ac0e8";
    el("div", "gait-sub", staminaLabel, this.gait);
  }

  /** Context buttons (run, jump, mount, brush, lead, feed…) — rebuilt only when the set changes */
  setActions(list: { id: string; label: string; on?: boolean }[]) {
    const key = list.map((a) => `${a.id}:${a.label}:${a.on ? 1 : 0}`).join("|");
    if (key === this.actionKey) return;
    this.actionKey = key;
    this.actionBar.innerHTML = "";
    for (const a of list) {
      const b = button(a.label, () => this.onAction?.(a.id), `act-btn act-${a.id} ${a.on ? "on" : ""}`, this.actionBar);
      b.addEventListener("pointerdown", (e) => e.stopPropagation());
    }
  }

  /** Riding pad only shows while mounted (touch devices) */
  setTouchRiding(riding: boolean) {
    this.touch.classList.toggle("off", !riding);
  }

  prompt(text: string | null) {
    this.promptEl.classList.toggle("hidden", !text);
    if (text && this.promptEl.textContent !== text) this.promptEl.textContent = text;
  }

  toast(msg: string, kind: "info" | "good" | "warn" = "info", ms = 3200) {
    const t = el("div", `toast ${kind}`, msg, this.toasts);
    setTimeout(() => t.classList.add("out"), ms);
    setTimeout(() => t.remove(), ms + 500);
    while (this.toasts.children.length > 5) this.toasts.firstChild?.remove();
  }

  bannerText(text: string | null, ms = 0) {
    this.banner.classList.toggle("hidden", !text);
    if (text) this.banner.textContent = text;
    if (text && ms) setTimeout(() => this.banner.classList.add("hidden"), ms);
  }

  setShowHud(lines: string[] | null) {
    this.showHud.classList.toggle("hidden", !lines);
    if (!lines) return;
    this.showHud.innerHTML = "";
    for (const l of lines) el("div", "show-line", l, this.showHud);
  }

  /** Jump power/timing meter: power 0..1, zone = ideal window */
  setMeter(power: number | null, zone: [number, number] = [0.7, 0.9]) {
    this.meter.classList.toggle("hidden", power === null);
    if (power === null) return;
    this.meterFill.style.width = `${power * 100}%`;
    this.meterZone.style.left = `${zone[0] * 100}%`;
    this.meterZone.style.width = `${(zone[1] - zone[0]) * 100}%`;
  }

  saved() {
    this.savedEl.classList.remove("hidden", "flash");
    void this.savedEl.offsetWidth;
    this.savedEl.classList.add("flash");
  }

  subtitle(text: string | null, speaker = "") {
    this.subs.classList.toggle("hidden", !text);
    if (!text) return;
    this.subs.innerHTML = "";
    if (speaker) el("span", "sub-speaker", speaker + ": ", this.subs);
    el("span", "", text, this.subs);
  }

  fade(to: 0 | 1, ms = 600): Promise<void> {
    this.fadeEl.style.transition = `opacity ${ms}ms ease`;
    this.fadeEl.style.opacity = String(to);
    this.fadeEl.style.pointerEvents = to ? "auto" : "none";
    return new Promise((r) => setTimeout(r, ms));
  }

  get modalOpen() {
    return !!this.modalEl;
  }

  /** Opens a modal; build() fills the body. Returns the body element. */
  modal(title: string, build: (body: HTMLElement, close: () => void) => void, onClose?: () => void, wide = false): HTMLElement {
    this.closeModal();
    const back = el("div", "modal-back", "", this.root);
    const card = el("div", `modal ${wide ? "wide" : ""}`, "", back);
    const head = el("div", "modal-head", "", card);
    el("h2", "", title, head);
    button("✕", () => this.closeModal(), "modal-x", head);
    const body = el("div", "modal-body", "", card);
    back.addEventListener("click", (e) => {
      if (e.target === back) this.closeModal();
    });
    this.modalEl = back;
    this.onModalClose = onClose ?? null;
    this.onModalChange?.(true);
    build(body, () => this.closeModal());
    if (document.pointerLockElement) document.exitPointerLock();
    return body;
  }

  closeModal() {
    if (!this.modalEl) return;
    this.modalEl.remove();
    this.modalEl = null;
    const cb = this.onModalClose;
    this.onModalClose = null;
    cb?.();
    this.onModalChange?.(false);
    // return keyboard focus so Space jump / WASD work again after menus
    (document.querySelector("canvas") as HTMLCanvasElement | null)?.focus?.();
  }

  /** Touch controls (shown on coarse pointers) */
  buildTouch(push: (cmd: string) => void, steer?: (v: number) => void) {
    this.touch.innerHTML = "";
    const coarse = matchMedia("(pointer: coarse)").matches;
    this.touch.classList.toggle("hidden", !coarse);
    const pad = el("div", "touch-pad", "", this.touch);
    for (const [label, cmd] of [
      ["↑", "up"],
      ["↓", "down"],
      ["Jump", "jump"],
      ["1 Walk", "gait1"],
      ["2 Trot", "gait2"],
      ["3 Canter", "gait3"],
      ["4 Gallop", "gait4"],
      ["5 Passage", "gait5"],
      ["6 Piaffe", "gait6"],
      ["7 Pirouette", "gait7"],
      ["0 Collect", "collected"],
      ["Dismount", "dismount"],
      ["Menu", "pause"],
    ] as [string, string][])
      button(label, () => push(cmd), "touch-btn", pad);
    for (const [label, v] of [
      ["◀ Turn", -1],
      ["Turn ▶", 1],
    ] as [string, number][]) {
      const b = button(label, () => {}, "touch-btn turn-btn", pad);
      b.addEventListener("pointerdown", (e) => {
        e.stopPropagation();
        steer?.(v);
      });
      for (const ev of ["pointerup", "pointerleave", "pointercancel"]) b.addEventListener(ev, () => steer?.(0));
    }
  }
}
