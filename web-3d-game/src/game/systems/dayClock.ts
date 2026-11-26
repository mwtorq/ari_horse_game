/**
 * 24 real minutes = 24 game hours (1 real second = 1 game minute).
 * Day index advances at midnight.
 */
export class DayClock {
  /** real seconds since midnight of the current day */
  private realSeconds = 6 * 60;
  dayIndex = 1;

  tick(dt: number): boolean {
    this.realSeconds += dt;
    let rolled = false;
    while (this.realSeconds >= 24 * 60) {
      this.realSeconds -= 24 * 60;
      this.dayIndex += 1;
      rolled = true;
    }
    return rolled;
  }

  get hour(): number {
    return this.realSeconds / 60;
  }

  get minute(): number {
    return Math.floor((this.hour % 1) * 60);
  }

  /** Jump forward to the next morning at `hour` (sleeping) */
  sleepUntil(hour: number) {
    if (this.hour >= hour) this.dayIndex += 1;
    this.realSeconds = hour * 60;
  }

  get weekday(): number {
    return (this.dayIndex - 1) % 7;
  }

  weekdayName(): string {
    return ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"][this.weekday]!;
  }

  label(season = ""): string {
    const h = Math.floor(this.hour);
    const m = this.minute.toString().padStart(2, "0");
    const ampm = h >= 12 ? "PM" : "AM";
    const h12 = ((h + 11) % 12) + 1;
    const sea = season ? ` · ${season}` : "";
    return `${this.weekdayName()} · Day ${this.dayIndex}${sea} · ${h12}:${m} ${ampm}`;
  }

  serialize() {
    return { realSeconds: this.realSeconds, dayIndex: this.dayIndex };
  }

  load(data: { realSeconds: number; dayIndex: number }) {
    this.realSeconds = data.realSeconds;
    this.dayIndex = data.dayIndex;
  }
}
