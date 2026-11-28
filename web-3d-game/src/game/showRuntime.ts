import * as THREE from "three";
import type { DressageMove, HorseGait } from "./horseModel.ts";
import type { HorseRecord, ShowKind } from "./systems/types.ts";
import type { BarrelCourse, Course, DressageCourse, JumpCourse, RaceCourse } from "./world/courses.ts";
import { knockRails, resetRails, tickFenceRails } from "./world/courses.ts";
import { heightAt } from "./world/terrain.ts";

export type ShowFrame = {
  x: number;
  z: number;
  /** height of the horse's feet above ground */
  air: number;
  speed: number;
  gait: HorseGait;
  move: DressageMove;
  dt: number;
};

type DressageStep = { at: string; gait: HorseGait; move: DressageMove; text: string };

const DRESSAGE_TEST: DressageStep[] = [
  { at: "A", gait: "trot", move: "none", text: "Enter at A in working trot" },
  { at: "X", gait: "halt", move: "none", text: "Halt at X and salute" },
  { at: "C", gait: "trot", move: "collected", text: "Collected trot to C (press 1)" },
  { at: "M", gait: "canter", move: "none", text: "Canter at M" },
  { at: "F", gait: "trot", move: "passage", text: "Passage at F (press 2)" },
  { at: "E", gait: "trot", move: "piaffe", text: "Piaffe at E (press 3)" },
  { at: "B", gait: "canter", move: "pirouette", text: "Pirouette at B (press 4)" },
  { at: "X", gait: "halt", move: "none", text: "Finish: halt at X" },
];

export type Rival = { mesh: THREE.Object3D | null; ang: number; speed: number; lane: number; laps: number };

/** One live competition run on a real course */
export class ShowRun {
  kind: ShowKind;
  venue: string;
  course: Course;
  phase: "ready" | "countdown" | "running" | "done" = "ready";
  t = 0;
  faults = 0;
  points = 0;
  next = 0;
  message = "";
  finalScore = 0;
  place = 0;
  /** 3 / 2 / 1 / Go! during the start countdown (null when not counting) */
  countLabel: string | null = null;
  private side = 0;
  private barrelAng = 0;
  private barrelLast = 0;
  /** true once the horse is close enough to start counting the current barrel turn */
  private barrelEngaged = false;
  private prevZ = 0;
  private hasPrev = false;
  private stepHold = 0;
  private raceAng = 0;
  private raceLast = 0;
  private countT = 0;
  private lastCountN = -1;
  private started = false;
  rivals: Rival[] = [];
  readonly far: boolean;

  constructor(course: Course, far: boolean) {
    this.course = course;
    this.kind = course.kind;
    this.venue = course.venue;
    this.far = far;
    this.message = this.intro();
    if (course.kind === "jumping") course.fences.forEach((f, i) => (f.marker.visible = i === 0));
    if (course.kind === "racing")
      for (let i = 0; i < 3; i++) this.rivals.push({ mesh: null, ang: 0, speed: 13.5 + Math.random() * 2.5 + (far ? 1 : 0), lane: 1.2 + i * 1.9, laps: 0 });
  }

  private intro() {
    switch (this.kind) {
      case "jumping":
        return "Show jumping: canter the numbered fences in order. Hold Space for power and release at the takeoff ring. Gallop is locked.";
      case "dressage":
        return "Dressage test: ride to each letter in the gait asked. 1 collected · 2 passage · 3 piaffe · 4 pirouette. Sprint is locked.";
      case "barrel":
        return "Barrel racing: cross the timer line, circle all three barrels (T for a fast turn), and race home.";
      case "racing":
        return `Racing: ${(this.course as RaceCourse).laps} laps. Gallop with ↑ and Shift to sprint, but watch the energy.`;
    }
  }

  get allowGallop() {
    return this.kind === "barrel" || this.kind === "racing";
  }
  get allowSprint() {
    return this.kind === "barrel" || this.kind === "racing";
  }

  /** Instruction line for the HUD */
  hud(): string[] {
    const lines = [`${this.venue} — ${this.label()}`];
    if (this.phase === "ready") lines.push(this.kind === "barrel" ? "Cross the timer line to start the clock" : "Go when ready");
    else if (this.phase === "countdown") lines.push(this.countLabel ? `Starting in ${this.countLabel}` : "Get set…");
    else lines.push(`Time ${this.t.toFixed(1)} s · Faults ${this.faults}`);
    const c = this.course;
    if (this.phase === "running" || this.phase === "ready") {
      if (c.kind === "jumping") lines.push(`Next: fence ${this.next + 1} of ${c.fences.length}`);
      if (c.kind === "dressage") lines.push(DRESSAGE_TEST[this.next]?.text ?? "");
      if (c.kind === "barrel") lines.push(this.next < 3 ? `Barrel ${this.next + 1}: circle it ${c.barrels[this.next]!.dir > 0 ? "clockwise" : "counter-clockwise"}` : "Race home across the line!");
      if (c.kind === "racing" && this.phase === "running") lines.push(`Lap ${Math.min(c.laps, Math.floor(this.raceAng / (Math.PI * 2)) + 1)} / ${c.laps} · Position ${this.position()}`);
    }
    if (c.kind === "racing" || c.kind === "barrel") lines.push("T — fast turn");
    if (this.message) lines.push(this.message);
    return lines;
  }

  label() {
    return { jumping: "Show Jumping", dressage: "Dressage", barrel: "Barrel Racing", racing: "Flat Race" }[this.kind];
  }

  /** Where the next target is (for the guide arrow) */
  target(): { x: number; z: number } | null {
    const c = this.course;
    if (c.kind === "jumping") {
      const f = c.fences[this.next];
      return f ? { x: f.x, z: f.z } : null;
    }
    if (c.kind === "dressage") {
      const s = DRESSAGE_TEST[this.next];
      return s ? c.letters[s.at] ?? null : null;
    }
    if (c.kind === "barrel") {
      const b = c.barrels[this.next];
      return b ? { x: b.x, z: b.z } : { x: (c.lineA.x + c.lineB.x) / 2, z: c.lineA.z };
    }
    return null;
  }

  /** Called every frame. Returns true when the run just finished. */
  update(f: ShowFrame, horse: HorseRecord): boolean {
    if (this.phase === "done") return false;
    const c = this.course;
    if (this.phase === "ready") {
      if (c.kind === "barrel") {
        // Start when you cross the timer line into the arena (south → north, −Z)
        if (this.hasPrev && this.crossedLine(c, this.prevZ, f.z, f.x, "north")) {
          this.beginCountdown();
        }
      } else if (c.kind === "racing") {
        this.beginCountdown();
        this.raceLast = Math.atan2(f.z - c.center.z, f.x - c.center.x);
        for (const r of this.rivals) r.ang = this.raceLast;
      } else if (f.speed > 0.5 || c.kind === "dressage") this.begin();
      this.prevZ = f.z;
      this.hasPrev = true;
      return false;
    }
    if (this.phase === "countdown") {
      this.tickCountdown(f.dt);
      this.prevZ = f.z;
      this.hasPrev = true;
      return false;
    }
    this.t += f.dt;
    let done = false;
    if (c.kind === "jumping") done = this.updJump(c, f, horse);
    else if (c.kind === "dressage") done = this.updDressage(c, f, horse);
    else if (c.kind === "barrel") done = this.updBarrel(c, f);
    else done = this.updRace(c, f, horse);
    this.prevZ = f.z;
    this.hasPrev = true;
    return done;
  }

  /** True while the 3-2-1 start hold is active (horse should stay put) */
  get holdingStart() {
    return this.phase === "countdown";
  }

  private beginCountdown() {
    this.phase = "countdown";
    this.countT = 3;
    this.lastCountN = 3;
    this.countLabel = "3";
    this.message = "3…";
  }

  private tickCountdown(dt: number) {
    this.countT -= dt;
    if (this.countT > 0) {
      const n = Math.max(1, Math.ceil(this.countT));
      if (n !== this.lastCountN) {
        this.lastCountN = n;
        this.countLabel = String(n);
        this.message = `${n}…`;
      }
      return;
    }
    // Hold "Go!" briefly so the banner can show, then release the field
    if (this.countLabel !== "Go!") {
      this.countLabel = "Go!";
      this.message = "Go!";
      this.lastCountN = 0;
      return;
    }
    if (this.countT > -0.45) return;
    this.begin();
    if (this.kind === "barrel") this.message = "Clock's running — circle barrel 1!";
  }

  /** Timer-line crossing: north = into arena (−Z), south = home (+Z) */
  private crossedLine(c: BarrelCourse, z0: number, z1: number, x: number, dir: "north" | "south") {
    const midX = (c.lineA.x + c.lineB.x) / 2;
    const halfW = Math.abs(c.lineB.x - c.lineA.x) / 2 + 2;
    if (Math.abs(x - midX) > halfW) return false;
    const zLine = c.lineA.z;
    if (dir === "north") return z0 >= zLine && z1 < zLine;
    return z0 <= zLine && z1 > zLine;
  }

  private begin() {
    this.phase = "running";
    this.t = 0;
    this.started = true;
    this.barrelAng = 0;
    this.barrelLast = 0;
    this.barrelEngaged = false;
    this.next = 0;
    this.countLabel = null;
    this.message = "Go!";
  }

  private updJump(c: JumpCourse, f: ShowFrame, horse: HorseRecord) {
    for (const fen of c.fences) tickFenceRails(fen, f.dt);
    const fence = c.fences[this.next];
    if (!fence) return this.finish(horse);
    const fx = Math.cos(fence.yaw);
    const fz = -Math.sin(fence.yaw);
    const along = (f.x - fence.x) * fx + (f.z - fence.z) * fz;
    const across = Math.abs(-(f.x - fence.x) * fz + (f.z - fence.z) * fx);
    const side = Math.sign(along);
    // Clearance uses belly height ≈ air + 0.55 (root lift plus body underside)
    const clearance = f.air + 0.55;
    if (this.side < 0 && side > 0 && across < 2.2) {
      if (clearance > fence.height * 0.92) {
        this.points += 14;
        this.message = `Fence ${this.next + 1} clear!`;
      } else {
        this.faults += 4;
        this.message = `Rail down at fence ${this.next + 1}`;
        knockRails(fence, side || 1);
      }
      fence.marker.visible = false;
      this.next++;
      const nf = c.fences[this.next];
      if (nf) nf.marker.visible = true;
      this.side = 0;
    } else if (this.side < 0 && side > 0 && across < 5) {
      this.faults += 4;
      this.message = `Run-out at fence ${this.next + 1} — come around again`;
    }
    this.side = across < 6 ? side : 0;
    if (this.next >= c.fences.length) return this.finish(horse);
    if (this.t > 120) {
      this.faults += 8;
      return this.finish(horse);
    }
    return false;
  }

  private updDressage(c: DressageCourse, f: ShowFrame, horse: HorseRecord) {
    const step = DRESSAGE_TEST[this.next];
    if (!step) return this.finish(horse);
    const p = c.letters[step.at]!;
    const d = Math.hypot(f.x - p.x, f.z - p.z);
    if (d < 3.2) {
      const gaitOk = f.gait === step.gait || (step.move === "piaffe" && f.move === "piaffe");
      const moveOk = step.move === "none" ? f.move === "none" || f.move === "collected" : f.move === step.move;
      this.stepHold += f.dt;
      if (gaitOk && moveOk && this.stepHold > 0.6) {
        this.points += 12 + horse.stats.obedience * 0.05;
        this.message = `${step.at}: well ridden (+${Math.round(12 + horse.stats.obedience * 0.05)})`;
        this.next++;
        this.stepHold = 0;
      } else if (this.stepHold > 4) {
        this.points += 4;
        this.faults += 2;
        this.message = `${step.at}: movement not shown`;
        this.next++;
        this.stepHold = 0;
      }
    } else this.stepHold = 0;
    if (this.next >= DRESSAGE_TEST.length) return this.finish(horse);
    if (this.t > 150) return this.finish(horse);
    return false;
  }

  private updBarrel(c: BarrelCourse, f: ShowFrame) {
    if (this.next < 3) {
      const b = c.barrels[this.next]!;
      const a = Math.atan2(f.z - b.z, f.x - b.x);
      const d = Math.hypot(f.x - b.x, f.z - b.z);
      if (d < 0.85 && Math.abs(b.mesh.rotation.z) < 0.2) {
        this.faults += 1;
        this.message = "Tipped the barrel! +5 s";
        this.t += 5;
        b.mesh.rotation.z = 1.2;
      }
      if (d < 4.8) {
        if (!this.barrelEngaged) {
          // Snap the reference angle so the first frame doesn't invent a huge turn
          this.barrelEngaged = true;
          this.barrelLast = a;
          this.barrelAng = 0;
        } else {
          let da = a - this.barrelLast;
          while (da > Math.PI) da -= Math.PI * 2;
          while (da < -Math.PI) da += Math.PI * 2;
          // Only count turn in the required direction (dir +1 = clockwise = negative atan2)
          const signed = b.dir > 0 ? -da : da;
          if (signed > 0) this.barrelAng += signed;
          this.barrelLast = a;
          // ~3/4 turn clears a cloverleaf barrel
          if (this.barrelAng > Math.PI * 1.55) {
            this.next++;
            this.barrelAng = 0;
            this.barrelEngaged = false;
            this.points += 10;
            this.message = this.next < 3 ? `Barrel ${this.next} clear — next!` : "Home stretch — cross the timer line!";
          }
        }
      } else if (this.barrelEngaged && d > 6.5) {
        // Drifted away mid-turn — keep partial progress but require re-engage
        this.barrelEngaged = false;
      }
      return false;
    }
    // Finish: cross the timer line back out (north → south)
    if (this.hasPrev && this.crossedLine(c, this.prevZ, f.z, f.x, "south")) return this.finish(null);
    if (this.t > 90) return this.finish(null);
    return false;
  }

  private updRace(c: RaceCourse, f: ShowFrame, horse: HorseRecord) {
    const a = Math.atan2(f.z - c.center.z, f.x - c.center.x);
    let da = a - this.raceLast;
    while (da > Math.PI) da -= Math.PI * 2;
    while (da < -Math.PI) da += Math.PI * 2;
    // Wider tolerance on the bigger oval so lap progress stays smooth (B107)
    this.raceAng += Math.abs(da) < 0.85 ? Math.abs(da) : 0;
    this.raceLast = a;
    const per = Math.PI * 2 * Math.sqrt((c.rx * c.rx + c.rz * c.rz) / 2);
    for (const r of this.rivals) {
      const surge = 1 + Math.sin(this.t * 0.4 + r.lane) * 0.06;
      r.laps += (r.speed * surge * f.dt) / per;
      r.ang = r.laps * Math.PI * 2;
    }
    if (this.raceAng >= c.laps * Math.PI * 2) return this.finish(horse);
    if (this.t > 200) return this.finish(horse);
    return false;
  }

  position() {
    const me = this.raceAng / (Math.PI * 2);
    return 1 + this.rivals.filter((r) => r.laps > me).length;
  }

  private finish(horse: HorseRecord | null) {
    this.phase = "done";
    const c = this.course;
    let score = 0;
    if (c.kind === "jumping") {
      const tFault = Math.max(0, Math.floor((this.t - 70) / 4));
      score = 100 - this.faults * 4 - tFault + (horse ? horse.stats.jumping * 0.1 : 0);
      this.message = `${this.faults} faults · ${this.t.toFixed(1)} s`;
    } else if (c.kind === "dressage") {
      score = (this.points / (DRESSAGE_TEST.length * 15)) * 100;
      this.message = `${score.toFixed(1)}% · ${this.faults} errors`;
    } else if (c.kind === "barrel") {
      score = 100 - Math.max(0, this.t - 16) * 3;
      this.message = `Time ${this.t.toFixed(2)} s${this.faults ? ` (${this.faults} barrel down)` : ""}`;
    } else {
      this.place = this.position();
      score = [0, 100, 82, 66, 50][this.place] ?? 40;
      this.message = `Finished ${["", "1st", "2nd", "3rd", "4th"][this.place]} · ${this.t.toFixed(1)} s`;
    }
    this.finalScore = Math.max(5, Math.min(110, Math.round(score)));
    if (c.kind !== "racing") this.place = this.finalScore >= 88 ? 1 : this.finalScore >= 74 ? 2 : this.finalScore >= 60 ? 3 : 4;
    this.cleanup();
    return true;
  }

  cleanup() {
    const c = this.course;
    if (c.kind === "jumping")
      for (const f of c.fences) {
        f.marker.visible = false;
        resetRails(f);
      }
    if (c.kind === "barrel") for (const b of c.barrels) b.mesh.rotation.z = 0;
    void this.started;
  }

  /** Rival world position on the oval */
  rivalPos(r: Rival, out: THREE.Vector3) {
    const c = this.course as RaceCourse;
    const a = this.raceLastStart() + r.ang;
    const x = c.center.x + Math.cos(a) * (c.rx + r.lane - 3);
    const z = c.center.z + Math.sin(a) * (c.rz + r.lane - 3);
    return out.set(x, heightAt(x, z), z);
  }

  private startAng: number | null = null;
  private raceLastStart() {
    if (this.startAng === null) {
      const c = this.course as RaceCourse;
      this.startAng = Math.atan2(c.start.z - c.center.z, c.start.x - c.center.x);
    }
    return this.startAng;
  }
}

export function showRewards(place: number, score: number, far: boolean) {
  const mult = far ? 1.8 : 1;
  const coins = Math.round(([0, 120, 80, 50, 25][place] ?? 15) * mult + score * 0.3);
  const xp = Math.round(([0, 60, 40, 28, 16][place] ?? 10) * mult);
  return { coins, xp };
}
