using System.Collections.Generic;
using UnityEngine;

namespace CityLife
{
    /// <summary>
    /// One car in city traffic (B1050). It drives on the right of the street from crossing to crossing, waits at the
    /// stop line while its light is red, takes bends slowly, and brakes for anyone ahead in its lane: you, your horse,
    /// riders, walkers crossing and other cars. Moves along its route exactly (no physics); the wheels turn and the
    /// front ones steer. The model faces +Z with its wheels on y = 0 and wheel objects named Wheel_*.
    /// </summary>
    public class CityCar : MonoBehaviour
    {
        public Transform[] wheels = new Transform[0];
        public bool[] front = new bool[0];
        public float wheelRadius = 0.37f, wheelbase = 2.7f;
        public float halfWidth = 0.95f, halfLength = 2.3f;
        /// <summary>Length of what it tows behind its back bumper (a horse trailer, B1979), so cars behind keep off it.</summary>
        public float tail;
        [Tooltip("Head and tail lamps, on from dusk to dawn (B1054).")]
        public GameObject lamps;
        [Tooltip("Brake lamps (B2058): the model's own red rear lamp glass, lit while the car slows or stands.")]
        public GameObject brakes;
        float brakeHold;
        [Tooltip("Turn signals (B2060): the model's own amber lamps on each side, blinking before and through a turn.")]
        public GameObject turnLeft, turnRight;
        [Tooltip("Engine and road sound, heard close by (the drive loop, CC0).")]
        public AudioSource engine;
        /// <summary>A city bus: slower, and it pulls up mid-block now and then to let riders on and off (B1057).</summary>
        public bool bus;
        /// <summary>Someone on a bicycle (B2392, <see cref="CityCyclist"/>): rides nearer the curb than the cars, out of their way.</summary>
        public bool bike;
        float Off => bike ? CityLife.RideOff : CityLife.LaneOff;
        /// <summary>A bus's windows lit from inside after dark (B1166): the body's glass slot swaps to an unlit warm glow.</summary>
        public MeshRenderer body;
        public int glassSlot = -1;
        public Material dayGlass, nightGlass;
        bool windowsLit;
        [System.NonSerialized] public CityLife life;
        /// <summary>Set while this bus is the player's (B1547): it says where to turn and where to stop.</summary>
        [System.NonSerialized] public BusRide ride;
        public int From => from;
        public int To => to;
        /// <summary>The crossing after <see cref="To"/>.</summary>
        public int Following => next;
        public bool Turning => turning;
        public float Along => s;
        /// <summary>Standing at a bus stop with its doors open.</summary>
        public bool AtStop => bus && dwell > 0f;
        /// <summary>Its stop on this street is behind it (or it has none here).</summary>
        public bool PastStop => turning || stopAt < 0f;
        /// <summary>How far it still rolls before it can stand still.</summary>
        public float StoppingRoom => Speed * Speed / (2f * Brake) + 2f;
        /// <summary>Whether the stop it stands at is this one.</summary>
        public bool StopsHere(int stop) => AtStop && !turning && life != null && life.StopOn(from, to, out _) == stop;

        public float Speed { get; private set; }
        [System.NonSerialized] public CityCar blockedBy;

        const float Accel = 2.2f, Brake = 4.5f, Hard = 8f;
        float cruise = 10f;
        int from, to, next;
        bool turning, committed;
        readonly List<Vector3> pts = new List<Vector3>();
        readonly List<float> cum = new List<float>();
        float s;
        Quaternion[] rest;
        float spin, steer, stuck, ignoreCars;
        Vector3 lastFwd;
        float lampsAt;
        float stopAt = -1f, dwell;
        // Where on this street the bus draws in to the curb (B2181): it leaves the lane over the 20 m before and comes
        // back to it over the 20 m after. -1 where it has no stop to make.
        float pullAt = -1f, pullFrom;
        const float PullRun = 20f;
        /// <summary>Coming out from the curb into the lane: cars behind give it room.</summary>
        public bool PullingOut { get; private set; }

        void Awake()
        {
            rest = new Quaternion[wheels.Length];
            for (int i = 0; i < wheels.Length; i++) rest[i] = wheels[i] != null ? wheels[i].localRotation : Quaternion.identity;
        }

        /// <summary>Starts on the street from crossing a to b, <paramref name="along"/> metres past a's stop line.</summary>
        public void Begin(int a, int b, float along)
        {
            from = a; to = b;
            cruise = bike ? Random.Range(4.2f, 5.6f) : bus ? Random.Range(7f, 8.5f) : Random.Range(8.5f, 11.5f);
            next = Next();
            Lane();
            s = Mathf.Clamp(along, 0f, Length - 0.5f);
            Speed = cruise * 0.7f;
            stuck = 0f; ignoreCars = 0f; blockedBy = null; committed = false;
            lampsAt = 0f;
            stopAt = pullAt = -1f; dwell = 0f;
            if (engine != null && engine.clip != null) { engine.time = Random.Range(0f, engine.clip.length * 0.9f); engine.Play(); }
            Place(true);
        }

        /// <summary>Where to go after the crossing ahead: the player's route when it is their bus, else as traffic does.</summary>
        int Next()
        {
            int n = ride != null ? ride.Next(from, to) : -1;
            if (n >= 0) return n;
            n = life.NextNode(from, to);
            // A bicycle would cross the cars' lanes in a left turn: it goes straight on or right where it can.
            for (int k = 0; bike && k < 8 && Vector3.Cross(Dir(from, to), Dir(to, n)).y < -0.5f; k++) n = life.NextNode(from, to);
            return n;
        }

        /// <summary>The route has changed (you got on, asked to stop, or got off): plan again from here.</summary>
        public void Reroute()
        {
            if (life == null || turning) return;                    // in a crossing: the next street plans afresh
            bool standing = dwell > 0f && stopAt >= 0f && Speed < 0.3f;
            if (standing)
            {
                // At the curb already: shut the doors, then off as soon as the lane is free (B2181).
                dwell = Mathf.Max(dwell, 6.2f);
                next = Next();
                return;
            }
            dwell = 0f;
            float at = -1f;
            if (bus && (ride == null || ride.StopsOn(from, to))) { life.StopOn(from, to, out at); if (at < s + StoppingRoom) at = -1f; }
            stopAt = at;
            if (at >= 0f) { if (at != pullAt) { pullAt = at; pullFrom = s + wheelbase * 0.5f; } }
            else if (pullAt >= 0f && Mathf.Abs(s - pullAt) >= PullRun) pullAt = -1f;     // halfway in: on through the bay and out again
            next = Next();
        }

        /// <summary>Lamps on from 6:30 PM to 6:30 AM; the engine louder and higher as the car speeds up.</summary>
        void LampsAndSound()
        {
            if (lamps != null && Time.time >= lampsAt)
            {
                lampsAt = Time.time + 1f;
                float h = Ranch.RanchClock.Instance != null ? Ranch.RanchClock.Instance.hour : 12f;
                bool on = h >= 18.5f || h < 6.5f;
                if (lamps.activeSelf != on) lamps.SetActive(on);
                if (body != null && glassSlot >= 0 && nightGlass != null && windowsLit != on)
                {
                    windowsLit = on;
                    var mats = body.sharedMaterials;
                    if (glassSlot < mats.Length) { mats[glassSlot] = on ? nightGlass : dayGlass; body.sharedMaterials = mats; }
                }
            }
            if (engine != null)
            {
                float t = Mathf.Clamp01(Speed / 12f);
                engine.volume = Mathf.Lerp(0.22f, 0.55f, t) * GameSound.SoundOut.BusVolume(GameSound.Bus.Actions);
                engine.pitch = Mathf.Lerp(0.7f, 1.15f, t);
            }
        }

        float Length => cum.Count > 0 ? cum[cum.Count - 1] : 0f;

        void SetPts()
        {
            cum.Clear();
            float t = 0f;
            for (int i = 0; i < pts.Count; i++)
            {
                if (i > 0) t += Vector3.Distance(pts[i - 1], pts[i]);
                cum.Add(t);
            }
        }

        Vector3 Dir(int a, int b) => CityLife.Flat(life.NodePos(b) - life.NodePos(a)).normalized;
        static Vector3 Right(Vector3 d) => new Vector3(d.z, 0f, -d.x);

        /// <summary>The straight run from the stop line behind <c>from</c> to the stop line before <c>to</c>.</summary>
        void Lane()
        {
            turning = false;
            Vector3 d = Dir(from, to), r = Right(d);
            Vector3 a = life.NodePos(from), b = life.NodePos(to);
            pts.Clear();
            pts.Add(a + d * CityLife.StopBack + r * Off);
            pts.Add(b - d * CityLife.StopBack + r * Off);
            SetPts();
            // At the bus shelters along the street (B1059).
            stopAt = bus && (ride == null || ride.StopsOn(from, to)) ? life.BusStopAlong(pts[0], d, Length) : -1f;
            pullAt = stopAt; pullFrom = 0f;
        }

        /// <summary>How far right of its lane a bus is at <paramref name="d"/> metres along the street: 0 in the lane, up
        /// to the curb at its stop (B2181). It swings out early and settles slowly, so the nose stays off the sidewalk.</summary>
        float Pull(float d)
        {
            if (pullAt < 0f || turning) return 0f;
            float run = Mathf.Min(PullRun, d < pullAt ? pullAt - pullFrom : Length - pullAt);
            float u = 1f - Mathf.Clamp01(Mathf.Abs(d - pullAt) / Mathf.Max(1f, run));
            float w = 1f - u;
            return (CityLife.BusOff - CityLife.LaneOff) * (1f - w * w * w * (1f + 3f * u));
        }

        /// <summary>Whether the lane beside a bus at the curb is free to pull out into: nobody alongside or coming up.</summary>
        bool LaneClear()
        {
            Vector3 f = Dir(from, to), r = Right(f), lane = transform.position - r * Pull(s);
            foreach (var o in life.Obstacles)
            {
                if (o.who == this) continue;
                Vector3 v = CityLife.Flat(o.pos - lane);
                if (Mathf.Abs(Vector3.Dot(v, r)) > halfWidth + o.r) continue;
                var oc = o.who as CityCar;
                float along = Vector3.Dot(v, f), half = oc != null ? oc.halfLength : 1.5f, coming = oc != null ? Mathf.Min(oc.Speed * 2.5f, 16f) : 0f;
                if (along > -(halfLength + half + 1.5f + coming) && along < halfLength + half + 1f) return false;
            }
            return true;
        }

        /// <summary>Through the crossing <c>to</c>, from this street's stop line onto the street toward <c>next</c>.</summary>
        void Turn()
        {
            turning = true;
            Vector3 d1 = Dir(from, to), d2 = Dir(to, next), r1 = Right(d1), r2 = Right(d2);
            Vector3 c = life.NodePos(to);
            Vector3 p0 = c - d1 * CityLife.StopBack + r1 * Off;
            Vector3 p2 = c + d2 * CityLife.StopBack + r2 * Off;
            float dot = Vector3.Dot(d1, d2);
            pts.Clear();
            if (dot > 0.5f) { pts.Add(p0); pts.Add(p2); }
            else if (dot < -0.5f)
            {
                // A dead end: a wide turn round in the crossing.
                Vector3 m = c + r1 * (Off + 2f);
                for (int i = 0; i <= 10; i++)
                {
                    float t = i / 10f;
                    pts.Add(Bez(Bez(p0, m + d1 * 6f, t), Bez(m + d1 * 6f, p2, t), t));
                }
            }
            else
            {
                Vector3 k = c + r1 * Off + r2 * Off;    // where the two lane lines meet
                for (int i = 0; i <= 10; i++) pts.Add(Bez(Bez(p0, k, i / 10f), Bez(k, p2, i / 10f), i / 10f));
            }
            SetPts();
        }

        static Vector3 Bez(Vector3 a, Vector3 b, float t) => Vector3.LerpUnclamped(a, b, t);

        Vector3 At(float d)
        {
            if (pts.Count == 0) return transform.position;
            if (d <= 0f) return pts[0];
            for (int i = 1; i < pts.Count; i++)
                if (d <= cum[i])
                {
                    float seg = cum[i] - cum[i - 1];
                    return Vector3.Lerp(pts[i - 1], pts[i], seg > 1e-4f ? (d - cum[i - 1]) / seg : 1f);
                }
            Vector3 last = pts[pts.Count - 1], dir = (last - pts[pts.Count - 2]).normalized;
            return last + dir * (d - Length);
        }

        int slot = -1;
        float viewCheckAt;
        bool farCar;
        float lastGap = float.MaxValue;
        CityCar lastBy;

        void Update() { long t0 = DeviceFit.ScriptClock.Start(); try { TimedUpdate(); } finally { DeviceFit.ScriptClock.Stop(DeviceFit.ScriptClock.Cars, t0); } }      // B2042
        void TimedUpdate()
        {
            float dt = Time.deltaTime;
            if (dt <= 0f || life == null || pts.Count < 2) return;
            float want = turning ? Mathf.Lerp(4.5f, cruise, Mathf.Clamp01(Vector3.Dot(Dir(from, to), Dir(to, next)))) : cruise;
            if (!turning)
            {
                // The light at the crossing ahead: stop at the line on red, unless too close to stop (amber). The front
                // stops just behind the painted stop line, clear of the crosswalk (B2056; the middle stopped there
                // before, with the hood over the walkers' bars).
                float left = Length - s;
                float line = left - Mathf.Max(0f, halfLength - 0.2f);
                bool green = life.Green(to, Dir(from, to));
                if (green && line < 1f) committed = true;
                if (!green && !committed && line > Speed * Speed / (2f * Hard) - 0.5f)
                    want = Mathf.Min(want, Mathf.Sqrt(2f * Brake * Mathf.Max(0f, line)));
                // Slow ahead of a bend.
                float bend = Vector3.Dot(Dir(from, to), Dir(to, next));
                if (bend < 0.5f) want = Mathf.Min(want, Mathf.Sqrt(4.5f * 4.5f + 2f * Brake * Mathf.Max(0f, left)));
            }
            // A bus at its stop: draw up, wait about 7 s (less than cars behind wait before they pull round), go on.
            if (bus && stopAt >= 0f && !turning)
            {
                float toStop = stopAt - s;
                if (toStop <= 0.4f && Speed < 0.3f)
                {
                    if (dwell == 0f) life.BusStopped(this);       // people get on and off (B1059)
                    dwell += dt;
                    want = 0f;
                    // off again once the lane beside it is free (B2181), or after half a minute in any case
                    if (dwell > 7f && (ride == null || ride.MayGo) && (dwell > 30f || LaneClear())) { stopAt = -1f; dwell = 0f; }
                }
                else if (toStop > -0.5f) want = Mathf.Min(want, Mathf.Sqrt(2f * Brake * Mathf.Max(0f, toStop)));
                else stopAt = -1f;
            }
            // Anyone in the way. A car more than 70 m from the camera looks on one frame in two (B2043: Android spent
            // 34 ms a frame in scripts at the Bandshell) and counts down what it has driven in between.
            if (slot < 0) slot = (GetInstanceID() & 0x7fffffff) % 2;
            var eye = Camera.main;
            if (Time.time >= viewCheckAt)
            {
                viewCheckAt = Time.time + 0.4f;
                float d2 = eye != null ? CityLife.Flat(eye.transform.position - transform.position).sqrMagnitude : 0f;
                farCar = eye != null && (d2 > 4900f || (d2 > 1600f && !CityLife.Seen(eye, transform.position + Vector3.up, 200f)));
            }
            PullingOut = bus && !turning && pullAt >= 0f && stopAt < 0f && s > pullAt - 1f && Pull(s) > 0.05f;
            bool far = ride == null && farCar;
            float gap; CityCar by;
            if (far && (Time.frameCount + slot) % 2 != 0) { gap = lastGap < float.MaxValue ? lastGap - Speed * dt : lastGap; by = lastBy; }
            else gap = Ahead(out by);
            lastGap = gap; lastBy = by;
            if (gap < float.MaxValue)
            {
                want = Mathf.Min(want, Mathf.Sqrt(2f * Brake * Mathf.Max(0f, gap - 2.5f)));
                if (gap < 3f) want = 0f;
            }
            blockedBy = by;
            // Two cars waiting on each other in a crossing (a left turn against oncoming traffic): the one that has
            // waited longer goes first; and nobody waits for ever.
            if (Speed < 0.2f && by != null) stuck += dt; else stuck = Mathf.Max(0f, stuck - dt);
            if (by != null && by.blockedBy == this && stuck > 1.5f && stuck >= by.stuck) ignoreCars = 2.5f;
            if (stuck > 9f && by != null) { ignoreCars = 2.5f; stuck = 0f; }
            if (ignoreCars > 0f) ignoreCars -= dt;
            float rate = want > Speed ? (bike ? 1.3f : Accel) : gap < 6f ? Hard : Brake;
            // The brake lamps (B2058): on while the driver brakes and while the car stands, held a moment so a short
            // dab doesn't flicker them; off again once it pulls away.
            bool braking = want < Speed - 0.3f || (Speed < 0.4f && want < 0.6f);
            brakeHold = braking ? 0.35f : brakeHold - dt;
            if (brakes != null && brakes.activeSelf != brakeHold > 0f) brakes.SetActive(brakeHold > 0f);
            // The turn signals (B2060): for the last 35 m before a left or right turn at the crossing, and through it.
            if (turnLeft != null && turnRight != null)
            {
                int side = 0;
                if (turning || Length - s < 35f)
                {
                    Vector3 d1 = Dir(from, to), d2 = Dir(to, next);
                    if (Mathf.Abs(Vector3.Dot(d1, d2)) < 0.5f) side = Vector3.Cross(d1, d2).y > 0f ? 1 : -1;
                }
                // A bus signals right as it pulls in to its stop and while it stands there (B2083), then left as it
                // waits to pull out and comes back into the lane (B2181).
                if (bus && !turning && stopAt >= 0f && stopAt - s < 25f) side = dwell > 6f && (ride == null || ride.MayGo) ? -1 : 1;
                else if (PullingOut) side = -1;
                if (turnRight.activeSelf != side > 0) turnRight.SetActive(side > 0);
                if (turnLeft.activeSelf != side < 0) turnLeft.SetActive(side < 0);
            }
            Speed = Mathf.MoveTowards(Speed, want, rate * dt);
            s += Speed * dt;
            while (s >= Length)
            {
                s -= Length;
                if (turning) { from = to; to = next; committed = false; Lane(); next = Next(); }
                else Turn();
            }
            Place(false);
            LampsAndSound();
        }

        /// <summary>Distance to the nearest thing ahead in this car's lane (float.MaxValue for none).</summary>
        float Ahead(out CityCar car)
        {
            car = null;
            Vector3 pos = transform.position;
            Vector3 f = CityLife.Flat(At(s + 3f) - At(s)).normalized;
            if (f.sqrMagnitude < 0.5f) f = transform.forward;
            Vector3 r = Right(f);
            float look = 8f + Speed * Speed / (2f * Brake) + Speed * 0.8f;
            float best = float.MaxValue;
            // Along a bend, check where the car is going: a point a little way along the route.
            Vector3 aim = CityLife.Flat(At(s + Mathf.Min(look, 10f)) - pos).normalized;
            // A bus on its way in to the curb or out again also looks along the line it is heading for.
            float shift = 0f;
            if (bus && !turning && pullAt >= 0f) { aim = f; shift = (s > pullAt - 1f && stopAt < 0f ? 0f : Pull(Mathf.Min(s + 12f, pullAt))) - Pull(s); }
            foreach (var o in life.Obstacles)
            {
                if (o.who == this) continue;
                var oc = o.who as CityCar;
                if (oc != null && ignoreCars > 0f) continue;
                Vector3 v = CityLife.Flat(o.pos - pos);
                float ahead = Vector3.Dot(v, f) - halfLength;
                if (ahead < -0.5f || ahead > look) continue;
                float lat = Mathf.Abs(Vector3.Dot(v, r));
                // Someone waiting on the sidewalk beside the bus's stop isn't in its way: the curb is 7 m out (B2181).
                if (bus && oc == null && !turning && pullAt >= 0f && CityLife.LaneOff + Pull(s) + Vector3.Dot(v, r) > 7.05f) continue;
                float lat2 = Mathf.Abs(Vector3.Dot(v, Right(aim)) - shift);
                float reach = halfWidth + o.r + (oc != null && oc.bike && !bus ? 0.05f : 0.35f) + (oc != null && oc.PullingOut ? 0.9f : 0f);
                if (Mathf.Min(lat, lat2) > reach) continue;
                // An oncoming car in its own lane is not in the way.
                if (oc != null && Vector3.Dot(oc.transform.forward, f) < -0.7f && lat > halfWidth) continue;
                if (oc != null) ahead -= oc.halfLength + (Vector3.Dot(oc.transform.forward, f) > 0.5f ? oc.tail : 0f);
                if (ahead < best) { best = ahead; car = oc; }
            }
            // Riders: pass them slowly.
            foreach (var o in life.Obstacles)
            {
                if (!(o.who is Travelers.TravelerHorse)) continue;
                Vector3 v = CityLife.Flat(o.pos - pos);
                if (v.sqrMagnitude < 144f && Vector3.Dot(v, f) > -3f) best = Mathf.Min(best, 2.5f + 5.5f * 5.5f / (2f * Brake));
            }
            return best;
        }

        void Place(bool snap)
        {
            Vector3 p = At(s);
            Vector3 ahead = At(s + 1.5f), behind = At(s - 1.2f);
            Vector3 fwd = CityLife.Flat(ahead - behind);
            if (fwd.sqrMagnitude < 1e-4f) fwd = transform.forward;
            fwd.Normalize();
            if (bus && !turning && pullAt >= 0f)
            {
                // Each axle follows the line in to the curb; the body lies along the two.
                float h = wheelbase * 0.5f, front = Pull(s + h), back = Pull(s - h);
                Vector3 right = Right(fwd);
                p += right * ((front + back) * 0.5f);
                fwd = (fwd * wheelbase + right * (front - back)).normalized;
            }
            p.y = life.roadY;
            var rot = Quaternion.LookRotation(fwd, Vector3.up);
            float dt = Mathf.Max(Time.deltaTime, 1e-4f);
            if (!snap) rot = Quaternion.Slerp(transform.rotation, rot, 1f - Mathf.Exp(-14f * dt));
            // Steering for the front wheels, from how fast the heading turns.
            float yawRate = snap || lastFwd == Vector3.zero ? 0f : Vector3.SignedAngle(lastFwd, fwd, Vector3.up) * Mathf.Deg2Rad / dt;
            lastFwd = fwd;
            float wantSteer = Speed > 0.5f ? Mathf.Atan(wheelbase * yawRate / Speed) * Mathf.Rad2Deg : steer;
            // a bus's wheels sit at the body's edge: past about 22 degrees the tire would stand out of its arch (B2086)
            float maxSteer = bike ? 0f : bus ? 22f : 32f;
            steer = Mathf.Lerp(steer, Mathf.Clamp(wantSteer, -maxSteer, maxSteer), 1f - Mathf.Exp(-8f * dt));
            transform.SetPositionAndRotation(p, rot);
            spin = Mathf.Repeat(spin + Speed * dt / Mathf.Max(0.1f, wheelRadius) * Mathf.Rad2Deg, 360f);
            for (int i = 0; i < wheels.Length; i++)
            {
                if (wheels[i] == null) continue;
                bool f = i < front.Length && front[i];
                wheels[i].localRotation = rest[i] * (f ? Quaternion.Euler(0f, steer, 0f) : Quaternion.identity) * Quaternion.Euler(spin, 0f, 0f);
            }
        }

        /// <summary>For the CI stills: stands the car on its lane, <paramref name="along"/> metres past the stop line.</summary>
        public void Pose(CityLife l, int a, int b, float along)
        {
            life = l;
            if (rest == null || rest.Length != wheels.Length) Awake();
            from = a; to = b; next = l.NextNode(a, b);
            Lane();
            pullAt = -1f;
            s = along;
            Speed = 0f;
            Place(true);
        }
    }
}
