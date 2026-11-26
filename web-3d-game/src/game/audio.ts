/** Locale-aware Web Audio — bed + randomized one-shots by place */

export type AudioLocale =
  | "barn"
  | "ranch"
  | "town"
  | "beach"
  | "forest"
  | "cave"
  | "mine"
  | "arena"
  | "water";

export class AmbientAudio {
  private ctx: AudioContext | null = null;
  private master: GainNode | null = null;
  private started = false;
  private hoofTimer = 0;
  private gaitLevel = 0;
  private locale: AudioLocale = "ranch";
  private ambTimer = 0;
  private windGain: GainNode | null = null;
  private filter: BiquadFilterNode | null = null;

  async unlock() {
    if (this.started) return;
    const Ctx =
      window.AudioContext ||
      (window as unknown as { webkitAudioContext: typeof AudioContext }).webkitAudioContext;
    if (!Ctx) return;
    this.ctx = new Ctx();
    this.master = this.ctx.createGain();
    this.master.gain.value = 0.22;
    this.master.connect(this.ctx.destination);
    await this.ctx.resume();
    this.started = true;
    this.buildWind();
  }

  setLocale(locale: AudioLocale) {
    if (this.locale === locale) return;
    this.locale = locale;
    if (this.filter) {
      const f =
        locale === "cave" || locale === "mine"
          ? 220
          : locale === "beach"
            ? 900
            : locale === "town"
              ? 700
              : locale === "forest"
                ? 500
                : locale === "barn"
                  ? 380
                  : 420;
      this.filter.frequency.setTargetAtTime(f, this.ctx?.currentTime ?? 0, 0.4);
    }
    if (this.windGain) {
      const g =
        locale === "beach"
          ? 0.2
          : locale === "cave"
            ? 0.06
            : locale === "town"
              ? 0.1
              : 0.12;
      this.windGain.gain.setTargetAtTime(g, this.ctx?.currentTime ?? 0, 0.5);
    }
  }

  setGaitIntensity(speed: number) {
    this.gaitLevel = Math.min(1, speed / 12);
  }

  update(dt: number) {
    if (!this.ctx || !this.master) return;
    this.ambTimer -= dt;
    if (this.ambTimer <= 0) {
      this.ambTimer = 1.8 + Math.random() * 3.5;
      this.playLocaleOneShot();
    }
    if (this.gaitLevel < 0.05) return;
    this.hoofTimer -= dt;
    if (this.hoofTimer <= 0) {
      this.hoofTimer = 0.42 - this.gaitLevel * 0.28;
      this.playHoof();
    }
  }

  private buildWind() {
    if (!this.ctx || !this.master) return;
    const bufferSize = 2 * this.ctx.sampleRate;
    const buffer = this.ctx.createBuffer(1, bufferSize, this.ctx.sampleRate);
    const data = buffer.getChannelData(0);
    for (let i = 0; i < bufferSize; i++) data[i] = Math.random() * 2 - 1;
    const noise = this.ctx.createBufferSource();
    noise.buffer = buffer;
    noise.loop = true;
    this.filter = this.ctx.createBiquadFilter();
    this.filter.type = "lowpass";
    this.filter.frequency.value = 420;
    this.windGain = this.ctx.createGain();
    this.windGain.gain.value = 0.12;
    noise.connect(this.filter);
    this.filter.connect(this.windGain);
    this.windGain.connect(this.master);
    noise.start();
  }

  private playLocaleOneShot() {
    if (!this.ctx || !this.master) return;
    const t = this.ctx.currentTime;
    const o = this.ctx.createOscillator();
    const g = this.ctx.createGain();
    o.connect(g);
    g.connect(this.master);
    const L = this.locale;
    if (L === "beach") {
      o.type = "sine";
      o.frequency.setValueAtTime(180 + Math.random() * 40, t);
      g.gain.setValueAtTime(0.0001, t);
      g.gain.exponentialRampToValueAtTime(0.03, t + 0.05);
      g.gain.exponentialRampToValueAtTime(0.0001, t + 0.6);
      o.start(t);
      o.stop(t + 0.65);
    } else if (L === "forest") {
      o.type = "sine";
      o.frequency.setValueAtTime(1200 + Math.random() * 800, t);
      o.frequency.exponentialRampToValueAtTime(700, t + 0.12);
      g.gain.setValueAtTime(0.0001, t);
      g.gain.exponentialRampToValueAtTime(0.035, t + 0.02);
      g.gain.exponentialRampToValueAtTime(0.0001, t + 0.16);
      o.start(t);
      o.stop(t + 0.18);
    } else if (L === "town") {
      o.type = "triangle";
      o.frequency.setValueAtTime(440 + Math.random() * 200, t);
      g.gain.setValueAtTime(0.0001, t);
      g.gain.exponentialRampToValueAtTime(0.02, t + 0.01);
      g.gain.exponentialRampToValueAtTime(0.0001, t + 0.25);
      o.start(t);
      o.stop(t + 0.28);
    } else if (L === "cave" || L === "mine") {
      o.type = "sawtooth";
      o.frequency.setValueAtTime(60 + Math.random() * 30, t);
      g.gain.setValueAtTime(0.0001, t);
      g.gain.exponentialRampToValueAtTime(0.025, t + 0.04);
      g.gain.exponentialRampToValueAtTime(0.0001, t + 0.5);
      o.start(t);
      o.stop(t + 0.55);
    } else if (L === "barn") {
      o.type = "square";
      o.frequency.setValueAtTime(200 + Math.random() * 80, t);
      g.gain.setValueAtTime(0.0001, t);
      g.gain.exponentialRampToValueAtTime(0.015, t + 0.01);
      g.gain.exponentialRampToValueAtTime(0.0001, t + 0.12);
      o.start(t);
      o.stop(t + 0.14);
    } else if (L === "water") {
      o.type = "sine";
      o.frequency.setValueAtTime(320 + Math.random() * 60, t);
      g.gain.setValueAtTime(0.0001, t);
      g.gain.exponentialRampToValueAtTime(0.025, t + 0.03);
      g.gain.exponentialRampToValueAtTime(0.0001, t + 0.35);
      o.start(t);
      o.stop(t + 0.4);
    } else {
      o.type = "sine";
      o.frequency.setValueAtTime(900 + Math.random() * 500, t);
      g.gain.setValueAtTime(0.0001, t);
      g.gain.exponentialRampToValueAtTime(0.03, t + 0.02);
      g.gain.exponentialRampToValueAtTime(0.0001, t + 0.15);
      o.start(t);
      o.stop(t + 0.18);
    }
  }

  private playHoof() {
    if (!this.ctx || !this.master) return;
    const t = this.ctx.currentTime;
    const o = this.ctx.createOscillator();
    const g = this.ctx.createGain();
    const f = this.ctx.createBiquadFilter();
    f.type = "lowpass";
    f.frequency.value = this.locale === "beach" ? 220 : 280;
    o.type = "triangle";
    o.frequency.setValueAtTime(90 + Math.random() * 30, t);
    g.gain.setValueAtTime(0.0001, t);
    g.gain.exponentialRampToValueAtTime(0.05 * this.gaitLevel, t + 0.01);
    g.gain.exponentialRampToValueAtTime(0.0001, t + 0.08);
    o.connect(f);
    f.connect(g);
    g.connect(this.master);
    o.start(t);
    o.stop(t + 0.1);
  }
}
