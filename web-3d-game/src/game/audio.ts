/**
 * Procedural Web Audio: locale ambience beds through a shared reverb,
 * surface-aware footsteps + hoofbeats (driven by the horse's footfall events),
 * horse vocals, UI cues, and the opening's city / phone / car sounds.
 */
import type { Surface } from "./world/builders.ts";

export type Locale = "farm" | "barn" | "house" | "town" | "beach" | "forest" | "cave" | "show" | "city" | "car" | "silent";

type Bed = { gain: GainNode; stop: () => void };

export class GameAudio {
  ctx: AudioContext | null = null;
  private master!: GainNode;
  private sfx!: GainNode;
  private amb!: GainNode;
  private music!: GainNode;
  private verb!: ConvolverNode;
  private verbSend!: GainNode;
  private noise!: AudioBuffer;
  private beds = new Map<Locale, Bed>();
  private locale: Locale = "silent";
  private timers: number[] = [];
  private musicOn = false;
  private musicTimer = 0;
  private ring: { stop: () => void } | null = null;
  private engine: { gain: GainNode; osc: OscillatorNode; stop: () => void } | null = null;
  volume = 0.8;

  /** Must be called from a user gesture */
  unlock() {
    if (this.ctx) {
      void this.ctx.resume();
      return;
    }
    const AC = window.AudioContext ?? (window as unknown as { webkitAudioContext: typeof AudioContext }).webkitAudioContext;
    if (!AC) return;
    const ctx = new AC();
    this.ctx = ctx;
    this.master = ctx.createGain();
    this.master.gain.value = this.volume;
    this.master.connect(ctx.destination);
    this.sfx = ctx.createGain();
    this.amb = ctx.createGain();
    this.music = ctx.createGain();
    this.music.gain.value = 0.18;
    this.amb.gain.value = 0.55;
    this.verb = ctx.createConvolver();
    this.verb.buffer = this.impulse(1.8, 2.5);
    this.verbSend = ctx.createGain();
    this.verbSend.gain.value = 0.18;
    this.sfx.connect(this.master);
    this.amb.connect(this.master);
    this.music.connect(this.master);
    this.sfx.connect(this.verbSend);
    this.music.connect(this.verbSend);
    this.verbSend.connect(this.verb);
    this.verb.connect(this.master);
    const len = ctx.sampleRate * 2;
    this.noise = ctx.createBuffer(1, len, ctx.sampleRate);
    const d = this.noise.getChannelData(0);
    for (let i = 0; i < len; i++) d[i] = Math.random() * 2 - 1;
  }

  private impulse(sec: number, decay: number) {
    const ctx = this.ctx!;
    const len = Math.floor(ctx.sampleRate * sec);
    const b = ctx.createBuffer(2, len, ctx.sampleRate);
    for (let c = 0; c < 2; c++) {
      const d = b.getChannelData(c);
      for (let i = 0; i < len; i++) d[i] = (Math.random() * 2 - 1) * Math.pow(1 - i / len, decay);
    }
    return b;
  }

  setVolume(v: number) {
    this.volume = v;
    if (this.ctx) this.master.gain.setTargetAtTime(v, this.ctx.currentTime, 0.1);
  }

  /** Room size per locale (reverb send) */
  private roomFor(l: Locale) {
    return l === "cave" ? 0.7 : l === "barn" ? 0.35 : l === "house" ? 0.25 : l === "city" ? 0.12 : 0.12;
  }

  setLocale(l: Locale) {
    if (!this.ctx || l === this.locale) return;
    this.locale = l;
    const t = this.ctx.currentTime;
    this.verbSend.gain.setTargetAtTime(this.roomFor(l), t, 0.5);
    for (const [k, b] of this.beds) if (k !== l) b.gain.gain.setTargetAtTime(0, t, 0.8);
    let bed = this.beds.get(l);
    if (!bed && l !== "silent") {
      bed = this.makeBed(l);
      this.beds.set(l, bed);
    }
    bed?.gain.gain.setTargetAtTime(1, t, 0.8);
  }

  private noiseSrc(loop = true) {
    const s = this.ctx!.createBufferSource();
    s.buffer = this.noise;
    s.loop = loop;
    s.playbackRate.value = 0.8 + Math.random() * 0.4;
    return s;
  }

  private makeBed(l: Locale): Bed {
    const ctx = this.ctx!;
    const g = ctx.createGain();
    g.gain.value = 0;
    g.connect(this.amb);
    const nodes: AudioScheduledSourceNode[] = [];
    const intervals: number[] = [];
    const wind = (freq: number, q: number, level: number, lfoHz = 0.07) => {
      const n = this.noiseSrc();
      const f = ctx.createBiquadFilter();
      f.type = "bandpass";
      f.frequency.value = freq;
      f.Q.value = q;
      const a = ctx.createGain();
      a.gain.value = level;
      const lfo = ctx.createOscillator();
      lfo.frequency.value = lfoHz;
      const lg = ctx.createGain();
      lg.gain.value = level * 0.6;
      lfo.connect(lg).connect(a.gain);
      n.connect(f).connect(a).connect(g);
      n.start();
      lfo.start();
      nodes.push(n, lfo);
    };
    const every = (ms: number, fn: () => void) => intervals.push(window.setInterval(() => this.locale === l && fn(), ms));
    switch (l) {
      case "farm":
      case "show":
        wind(500, 0.6, 0.05);
        every(1400, () => Math.random() < 0.55 && this.bird(g));
        every(9000, () => Math.random() < 0.3 && this.cow(g));
        if (l === "show") wind(900, 0.8, 0.03, 0.3);
        break;
      case "forest":
        wind(380, 0.5, 0.07, 0.05);
        every(800, () => Math.random() < 0.7 && this.bird(g));
        break;
      case "barn":
        wind(180, 0.7, 0.035);
        every(5200, () => Math.random() < 0.5 && this.creak(g));
        every(3000, () => Math.random() < 0.35 && this.snort(g, 0.15));
        break;
      case "house":
        wind(120, 0.8, 0.02);
        every(1000, () => Math.random() < 0.25 && this.tick(g));
        break;
      case "town":
        wind(600, 0.4, 0.04);
        every(700, () => Math.random() < 0.5 && this.murmur(g));
        every(2000, () => Math.random() < 0.4 && this.bird(g));
        break;
      case "beach": {
        const n = this.noiseSrc();
        const f = ctx.createBiquadFilter();
        f.type = "lowpass";
        f.frequency.value = 900;
        const a = ctx.createGain();
        a.gain.value = 0.0;
        const lfo = ctx.createOscillator();
        lfo.frequency.value = 0.11;
        const lg = ctx.createGain();
        lg.gain.value = 0.16;
        lfo.connect(lg).connect(a.gain);
        n.connect(f).connect(a).connect(g);
        n.start();
        lfo.start();
        nodes.push(n, lfo);
        every(3000, () => Math.random() < 0.4 && this.gull(g));
        break;
      }
      case "cave":
        wind(90, 1.2, 0.05, 0.03);
        every(900, () => Math.random() < 0.5 && this.drip(g));
        break;
      case "city":
        wind(140, 0.4, 0.12, 0.05);
        wind(700, 0.5, 0.03, 0.2);
        every(4200, () => Math.random() < 0.45 && this.horn(g));
        every(9000, () => Math.random() < 0.4 && this.siren(g));
        break;
      case "car":
        wind(90, 0.5, 0.16, 0.4);
        wind(1200, 0.4, 0.03, 0.1);
        break;
    }
    return {
      gain: g,
      stop: () => {
        nodes.forEach((n) => n.stop());
        intervals.forEach(clearInterval);
      },
    };
  }

  // ---------------------------------------------------------- one-shots
  private env(dst: AudioNode, attack: number, hold: number, release: number, peak = 1, at = 0) {
    const ctx = this.ctx!;
    const g = ctx.createGain();
    const t = ctx.currentTime + at;
    g.gain.setValueAtTime(0.0001, t);
    g.gain.exponentialRampToValueAtTime(peak, t + attack);
    g.gain.setValueAtTime(peak, t + attack + hold);
    g.gain.exponentialRampToValueAtTime(0.0001, t + attack + hold + release);
    g.connect(dst);
    return { g, t, end: t + attack + hold + release + 0.05 };
  }

  private tone(dst: AudioNode, type: OscillatorType, f0: number, f1: number, dur: number, peak: number, at = 0) {
    if (!this.ctx) return;
    const e = this.env(dst, 0.008, dur * 0.3, dur * 0.7, peak, at);
    const o = this.ctx.createOscillator();
    o.type = type;
    o.frequency.setValueAtTime(f0, e.t);
    o.frequency.exponentialRampToValueAtTime(Math.max(20, f1), e.t + dur);
    o.connect(e.g);
    o.start(e.t);
    o.stop(e.end);
  }

  private burst(dst: AudioNode, type: BiquadFilterType, freq: number, q: number, dur: number, peak: number, at = 0) {
    if (!this.ctx) return;
    const e = this.env(dst, 0.003, dur * 0.2, dur * 0.8, peak, at);
    const n = this.noiseSrc(false);
    const f = this.ctx.createBiquadFilter();
    f.type = type;
    f.frequency.value = freq;
    f.Q.value = q;
    n.connect(f).connect(e.g);
    n.start(e.t, Math.random());
    n.stop(e.end);
  }

  private bird(dst: AudioNode) {
    const base = 2600 + Math.random() * 1800;
    const n = 2 + Math.floor(Math.random() * 4);
    for (let i = 0; i < n; i++) this.tone(dst, "sine", base * (1 + Math.random() * 0.2), base * (0.8 + Math.random() * 0.5), 0.08, 0.05, i * 0.11);
  }
  private cow(dst: AudioNode) {
    this.tone(dst, "sawtooth", 140, 110, 1.1, 0.02);
  }
  private creak(dst: AudioNode) {
    this.tone(dst, "sawtooth", 220 + Math.random() * 120, 180, 0.6, 0.012);
  }
  private tick(dst: AudioNode) {
    this.burst(dst, "highpass", 3000, 1, 0.02, 0.03);
  }
  private murmur(dst: AudioNode) {
    this.burst(dst, "bandpass", 300 + Math.random() * 500, 3, 0.25, 0.03);
  }
  private gull(dst: AudioNode) {
    this.tone(dst, "triangle", 1400, 900, 0.35, 0.03);
    this.tone(dst, "triangle", 1300, 800, 0.3, 0.025, 0.4);
  }
  private drip(dst: AudioNode) {
    this.tone(dst, "sine", 1800 + Math.random() * 800, 600, 0.09, 0.06);
  }
  private horn(dst: AudioNode) {
    this.tone(dst, "square", 420, 410, 0.35, 0.02);
    if (Math.random() < 0.5) this.tone(dst, "square", 420, 410, 0.2, 0.02, 0.45);
  }
  private siren(dst: AudioNode) {
    for (let i = 0; i < 4; i++) this.tone(dst, "triangle", 700, 1000, 0.5, 0.012, i * 0.55);
  }

  // ---------------------------------------------------------- gameplay sfx
  footstep(surface: Surface, run: boolean) {
    if (!this.ctx) return;
    const v = run ? 0.28 : 0.18;
    switch (surface) {
      case "wood":
        this.burst(this.sfx, "bandpass", 420, 2, 0.07, v * 1.1);
        this.burst(this.sfx, "highpass", 2400, 1, 0.02, v * 0.3);
        break;
      case "stone":
        this.burst(this.sfx, "bandpass", 1600, 2, 0.05, v);
        break;
      case "sand":
        this.burst(this.sfx, "lowpass", 900, 0.6, 0.14, v * 0.9);
        break;
      case "water":
        this.burst(this.sfx, "bandpass", 1100, 0.8, 0.22, v * 1.2);
        break;
      case "straw":
        this.burst(this.sfx, "highpass", 2200, 0.7, 0.12, v * 0.7);
        break;
      case "dirt":
        this.burst(this.sfx, "lowpass", 600, 0.7, 0.08, v);
        break;
      default:
        this.burst(this.sfx, "bandpass", 1300, 0.6, 0.1, v * 0.7);
    }
  }

  hoof(surface: Surface, gaitLevel: number) {
    if (!this.ctx) return;
    const v = 0.22 + gaitLevel * 0.06;
    switch (surface) {
      case "wood":
      case "stone":
        this.tone(this.sfx, "sine", 260, 120, 0.06, v * 0.6);
        this.burst(this.sfx, "bandpass", surface === "stone" ? 2600 : 1600, 3, 0.04, v * 0.7);
        break;
      case "sand":
        this.burst(this.sfx, "lowpass", 500, 0.7, 0.12, v * 0.8);
        break;
      case "water":
        this.burst(this.sfx, "bandpass", 900, 0.7, 0.3, v);
        break;
      default:
        this.tone(this.sfx, "sine", 150, 70, 0.08, v * 0.7);
        this.burst(this.sfx, "lowpass", 800, 0.8, 0.07, v * 0.5);
    }
  }

  snort(dst?: AudioNode, level = 0.3) {
    if (!this.ctx) return;
    this.burst(dst ?? this.sfx, "bandpass", 700, 1.2, 0.35, level);
  }

  whinny() {
    if (!this.ctx) return;
    const ctx = this.ctx;
    const e = this.env(this.sfx, 0.05, 0.6, 0.6, 0.12);
    const car = ctx.createOscillator();
    car.type = "sawtooth";
    const vib = ctx.createOscillator();
    vib.frequency.value = 9;
    const vg = ctx.createGain();
    vg.gain.value = 40;
    vib.connect(vg).connect(car.frequency);
    car.frequency.setValueAtTime(900, e.t);
    car.frequency.linearRampToValueAtTime(1300, e.t + 0.2);
    car.frequency.exponentialRampToValueAtTime(420, e.t + 1.2);
    const f = ctx.createBiquadFilter();
    f.type = "bandpass";
    f.frequency.value = 1400;
    f.Q.value = 1.2;
    car.connect(f).connect(e.g);
    car.start(e.t);
    vib.start(e.t);
    car.stop(e.end);
    vib.stop(e.end);
  }

  nicker() {
    for (let i = 0; i < 5; i++) this.tone(this.sfx, "sawtooth", 180, 150, 0.06, 0.05, i * 0.07);
  }

  chime() {
    [784, 988, 1175].forEach((f, i) => this.tone(this.sfx, "triangle", f, f, 0.35, 0.12, i * 0.09));
  }
  coin() {
    this.tone(this.sfx, "square", 1320, 1320, 0.07, 0.06);
    this.tone(this.sfx, "square", 1760, 1760, 0.12, 0.06, 0.07);
  }
  levelUp() {
    [523, 659, 784, 1047].forEach((f, i) => this.tone(this.sfx, "triangle", f, f, 0.3, 0.14, i * 0.12));
  }
  denied() {
    this.tone(this.sfx, "square", 220, 180, 0.18, 0.06);
  }
  splash() {
    this.burst(this.sfx, "bandpass", 800, 0.6, 0.6, 0.35);
  }
  pour() {
    this.burst(this.sfx, "bandpass", 1200, 1.5, 1.2, 0.12);
  }
  brush() {
    for (let i = 0; i < 4; i++) this.burst(this.sfx, "highpass", 3000, 0.8, 0.12, 0.08, i * 0.18);
  }
  chop() {
    this.burst(this.sfx, "bandpass", 500, 2, 0.08, 0.3);
  }
  pick() {
    this.tone(this.sfx, "square", 2200, 1800, 0.05, 0.08);
    this.burst(this.sfx, "highpass", 4000, 1, 0.05, 0.1);
  }
  jumpWhoosh() {
    this.burst(this.sfx, "bandpass", 600, 0.5, 0.45, 0.12);
  }
  rail() {
    this.tone(this.sfx, "triangle", 300, 120, 0.3, 0.2);
    this.burst(this.sfx, "bandpass", 1500, 4, 0.2, 0.15, 0.05);
  }
  door() {
    this.tone(this.sfx, "sawtooth", 160, 90, 0.5, 0.04);
  }
  saved() {
    this.tone(this.sfx, "sine", 1200, 1200, 0.06, 0.03);
  }

  /** Phone ringtone until stopRing() */
  startRing() {
    if (!this.ctx || this.ring) return;
    const play = () => {
      for (let i = 0; i < 2; i++) {
        this.tone(this.sfx, "sine", 1046, 1046, 0.12, 0.09, i * 0.18);
        this.tone(this.sfx, "sine", 1318, 1318, 0.12, 0.07, i * 0.18 + 0.06);
      }
      this.burst(this.sfx, "bandpass", 180, 4, 0.5, 0.12);
    };
    play();
    const id = window.setInterval(play, 1600);
    this.ring = { stop: () => clearInterval(id) };
  }
  stopRing() {
    this.ring?.stop();
    this.ring = null;
  }

  /** Car engine hum during the move */
  startEngine() {
    if (!this.ctx || this.engine) return;
    const ctx = this.ctx;
    const g = ctx.createGain();
    g.gain.value = 0;
    g.gain.setTargetAtTime(0.06, ctx.currentTime, 0.5);
    const osc = ctx.createOscillator();
    osc.type = "sawtooth";
    osc.frequency.value = 55;
    const f = ctx.createBiquadFilter();
    f.type = "lowpass";
    f.frequency.value = 240;
    osc.connect(f).connect(g).connect(this.sfx);
    osc.start();
    this.engine = { gain: g, osc, stop: () => osc.stop() };
  }
  engineSpeed(k: number) {
    if (this.engine && this.ctx) this.engine.osc.frequency.setTargetAtTime(45 + k * 40, this.ctx.currentTime, 0.3);
  }
  stopEngine() {
    if (!this.engine || !this.ctx) return;
    this.engine.gain.gain.setTargetAtTime(0, this.ctx.currentTime, 0.4);
    const e = this.engine;
    setTimeout(() => e.stop(), 1500);
    this.engine = null;
  }

  /** Gentle procedural acoustic-ish loop (pluck arpeggios over a pad) */
  setMusic(on: boolean, mood: "home" | "show" | "story" = "home") {
    if (!this.ctx) return;
    if (on === this.musicOn) return;
    this.musicOn = on;
    clearInterval(this.musicTimer);
    if (!on) return;
    const prog =
      mood === "show"
        ? [[392, 494, 587], [440, 523, 659], [349, 440, 523], [392, 494, 587]]
        : mood === "story"
          ? [[220, 262, 330], [175, 220, 262], [196, 247, 294], [165, 208, 247]]
          : [[262, 330, 392], [220, 262, 330], [175, 220, 262], [196, 247, 294]];
    let bar = 0;
    const playBar = () => {
      const chord = prog[bar % prog.length]!;
      chord.forEach((f) => this.tone(this.music, "sine", f / 2, f / 2, 2.4, 0.05));
      for (let i = 0; i < 8; i++) {
        const f = chord[(i * 2 + (i > 3 ? 1 : 0)) % 3]! * (i % 4 === 3 ? 2 : 1);
        this.tone(this.music, "triangle", f, f * 0.999, 0.35, 0.07, i * 0.3);
      }
      bar++;
    };
    playBar();
    this.musicTimer = window.setInterval(playBar, 2400);
  }

  dispose() {
    this.timers.forEach(clearInterval);
    for (const b of this.beds.values()) b.stop();
    void this.ctx?.close();
  }
}
