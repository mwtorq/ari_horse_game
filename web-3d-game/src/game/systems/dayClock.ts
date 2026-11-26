/**
 * 24 real minutes = 24 game hours (1 real second ≈ 1 game minute).
 * Day index advances at midnight (hour wraps 0–23).
 */
export class DayClock {
  /** Accumulated real seconds since day 0 start */
  private realSeconds = 8 * 60; // start 8:00 AM game time
  dayIndex = 1;

  /** Advance by real dt seconds */
  tick(dt: number) {
    this.realSeconds += dt;
    const dayLen = 24 * 60; // real seconds per game day
    while (this.realSeconds >= dayLen) {
      this.realSeconds -= dayLen;
      this.dayIndex += 1;
    }
  }

  /** Game hour 0–23.999 */
  get hour(): number {
    return (this.realSeconds / 60) % 24;
  }

  get hourFloor(): number {
    return Math.floor(this.hour);
  }

  get minute(): number {
    return Math.floor((this.hour % 1) * 60);
  }

  label(): string {
    const h = this.hourFloor;
    const m = this.minute.toString().padStart(2, "0");
    const ampm = h >= 12 ? "PM" : "AM";
    const h12 = ((h + 11) % 12) + 1;
    return `Day ${this.dayIndex} · ${h12}:${m} ${ampm}`;
  }

  /** Soft sky tint factor: 0 night → 1 noon */
  daylight(): number {
    const h = this.hour;
    if (h < 5 || h > 21) return 0.15;
    if (h < 7) return 0.15 + ((h - 5) / 2) * 0.55;
    if (h < 18) return 0.7 + Math.sin(((h - 7) / 11) * Math.PI) * 0.3;
    return 0.7 - ((h - 18) / 3) * 0.55;
  }

  isMorningCareWindow(): boolean {
    return this.hour >= 6 && this.hour < 10;
  }

  serialize() {
    return { realSeconds: this.realSeconds, dayIndex: this.dayIndex };
  }

  load(data: { realSeconds: number; dayIndex: number }) {
    this.realSeconds = data.realSeconds;
    this.dayIndex = data.dayIndex;
  }
}
