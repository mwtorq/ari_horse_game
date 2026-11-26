/** Lightweight Web Audio ambient bed — no external assets */
export class AmbientAudio {
  private ctx: AudioContext | null = null;
  private master: GainNode | null = null;
  private started = false;
  private hoofTimer = 0;
  private gaitLevel = 0;

  async unlock() {
    if (this.started) return;
    const Ctx = window.AudioContext || (window as unknown as { webkitAudioContext: typeof AudioContext }).webkitAudioContext;
    if (!Ctx) return;
    this.ctx = new Ctx();
    this.master = this.ctx.createGain();
    this.master.gain.value = 0.22;
    this.master.connect(this.ctx.destination);
    await this.ctx.resume();
    this.started = true;
    this.buildWind();
    this.buildBirds();
  }

  setGaitIntensity(speed: number) {
    this.gaitLevel = Math.min(1, speed / 12);
  }

  update(dt: number) {
    if (!this.ctx || !this.master) return;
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
    const filter = this.ctx.createBiquadFilter();
    filter.type = "lowpass";
    filter.frequency.value = 420;
    const g = this.ctx.createGain();
    g.gain.value = 0.12;
    noise.connect(filter);
    filter.connect(g);
    g.connect(this.master);
    noise.start();
  }

  private buildBirds() {
    if (!this.ctx || !this.master) return;
    const chirp = () => {
      if (!this.ctx || !this.master) return;
      const t = this.ctx.currentTime;
      const o = this.ctx.createOscillator();
      const g = this.ctx.createGain();
      o.type = "sine";
      o.frequency.setValueAtTime(1400 + Math.random() * 900, t);
      o.frequency.exponentialRampToValueAtTime(900 + Math.random() * 400, t + 0.12);
      g.gain.setValueAtTime(0.0001, t);
      g.gain.exponentialRampToValueAtTime(0.04, t + 0.02);
      g.gain.exponentialRampToValueAtTime(0.0001, t + 0.18);
      o.connect(g);
      g.connect(this.master!);
      o.start(t);
      o.stop(t + 0.2);
      setTimeout(chirp, 2200 + Math.random() * 4500);
    };
    setTimeout(chirp, 1500);
  }

  private playHoof() {
    if (!this.ctx || !this.master) return;
    const t = this.ctx.currentTime;
    const o = this.ctx.createOscillator();
    const g = this.ctx.createGain();
    const f = this.ctx.createBiquadFilter();
    f.type = "lowpass";
    f.frequency.value = 280;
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
