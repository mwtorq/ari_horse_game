using UnityEngine;

namespace CityLife
{
    /// <summary>
    /// A flock of pigeons on the city's brick squares and lawns' edges (B2372, for "city needs activity"). The scene build
    /// (CityLifeBuild.Pigeons) lists open places near benches and in the courts and makes the whole flock one mesh: one
    /// draw, no skeletons. This script keeps the flock at a place near you, and the shader CityLife/Pigeon moves the
    /// birds: they walk with nodding heads, peck, stand, step aside for the people who walk past, and all take off when
    /// you or your horse come close, to land on another square. After dark they are gone to roost.
    /// The flock appears or leaves only where you cannot see it. Devices with 3 GB or less, and any device while the heat
    /// guard runs the lighter setting, have half the birds.
    /// </summary>
    public class CityPigeons : MonoBehaviour
    {
        public const int Birds = 14;
        public CityLife life;
        [Tooltip("The middle of each place where the flock may feed, on the paving.")]
        public Vector3[] spots = new Vector3[0];
        public Renderer flock;
        /// <summary>How far round the middle of their place they wander, and how far off they are still drawn.</summary>
        public const float Roam = 2.1f, Shown = 60f;

        static readonly int AtId = Shader.PropertyToID("_PigeonAt"), DoId = Shader.PropertyToID("_PigeonDo");
        readonly Vector4[] at = new Vector4[16], act = new Vector4[16];

        enum Doing { Stand, Walk, Peck, Fly }
        struct Pigeon
        {
            public Vector3 pos, goal, from;
            public float yaw, until, step, peck, pace, leave, flown, length, coat;
            public Doing doing;
        }
        readonly Pigeon[] birds = new Pigeon[Birds];
        int spot = -1, count = Birds;
        float tickAt;
        bool lowMemory, aloft;
        System.Random rnd;

        float Rand(float a, float b) { if (rnd == null) rnd = new System.Random(2372); return a + (b - a) * (float)rnd.NextDouble(); }

        void Awake()
        {
            lowMemory = SystemInfo.systemMemorySize > 0 && SystemInfo.systemMemorySize <= 3200;
            Hide();
        }

        void OnDisable() { Hide(); }

        void Hide()
        {
            spot = -1; aloft = false;
            if (flock != null) flock.enabled = false;
        }

        void Update()
        {
            long t0 = DeviceFit.ScriptClock.Start();
            try { Tend(); } finally { DeviceFit.ScriptClock.Stop(DeviceFit.ScriptClock.Walkers, t0); }
        }

        void Tend()
        {
            var cam = Camera.main;
            if (cam == null || flock == null || spots.Length == 0) return;
            Vector3 me = cam.transform.position;
            if (Time.time >= tickAt)
            {
                tickAt = Time.time + 0.5f;
                Choose(cam, me);
            }
            if (spot < 0) return;
            float dt = Mathf.Min(Time.deltaTime, 0.05f);
            Frighten(dt);
            bool near = CityLife.Flat(flock.transform.position - me).sqrMagnitude < (Shown + 30f) * (Shown + 30f);
            flock.enabled = near;
            if (!near) return;
            aloft = false;
            for (int k = 0; k < count; k++) { Move(ref birds[k], k, dt); aloft |= birds[k].doing == Doing.Fly; }
            Send();
        }

        /// <summary>Gives the flock a place near you that you cannot see, or sends it home.</summary>
        void Choose(Camera cam, Vector3 me)
        {
            bool dark = global::World.WorldLamps.NightAmount() > 0.35f;
            if (spot >= 0)
            {
                Vector3 off = CityLife.Flat(flock.transform.position - me);
                bool seen = CityLife.Seen(cam, flock.transform.position + Vector3.up, Shown + 5f);
                if (!aloft && (off.sqrMagnitude > 85f * 85f || (dark || off.sqrMagnitude > 50f * 50f) && !seen)) Hide();
                else if (dark && !aloft && off.sqrMagnitude < Shown * Shown) TakeOff(-1);
                return;
            }
            if (dark || !life.InCity(me)) return;
            int best = -1; float bestD = (Shown + 12f) * (Shown + 12f);
            for (int i = 0; i < spots.Length; i++)
            {
                float d = CityLife.Flat(spots[i] - me).sqrMagnitude;
                if (d > bestD || d < 9f * 9f || d < (Shown - 4f) * (Shown - 4f) && CityLife.Seen(cam, spots[i] + Vector3.up * 0.3f, Shown) || !Free(spots[i])) continue;
                best = i; bestD = d;
            }
            if (best >= 0) Settle(best);
        }

        /// <summary>Nothing stands there just now: the flower beds, gardens and parked cars of the city come and go.</summary>
        static bool Free(Vector3 p) => !Physics.CheckBox(p + Vector3.up * 0.75f, new Vector3(Roam + 0.3f, 0.5f, Roam + 0.3f), Quaternion.identity, ~(1 << 2), QueryTriggerInteraction.Ignore);

        void Settle(int place)
        {
            spot = place;
            flock.transform.SetPositionAndRotation(spots[place], Quaternion.identity);
            count = lowMemory || DeviceFit.HeatGuard.Lighter ? Birds / 2 : Birds;
            for (int k = 0; k < Birds; k++)
            {
                ref var b = ref birds[k];
                b.pos = Place(k); b.yaw = Rand(0f, 6.283f); b.coat = Coat(k);
                b.doing = Doing.Stand; b.until = Time.time + Rand(0f, 2f); b.peck = 0f; b.step = 0f; b.leave = 0f;
            }
        }

        // dark, pale and brown birds among the blue-gray ones
        static float Coat(int k) => k % 14 == 5 ? 0.91f : k % 14 == 11 ? 0.97f : k % 3 == 1 ? 0.62f + 0.015f * k : 0.03f * k;

        /// <summary>A free place for bird k within the flock's ground.</summary>
        Vector3 Place(int k)
        {
            Vector3 p = spots[spot];
            for (int t = 0; t < 16; t++)
            {
                float a = Rand(0f, 6.283f), r = Roam * Mathf.Sqrt(Rand(0.01f, 1f));
                p = spots[spot] + new Vector3(Mathf.Sin(a) * r, 0f, Mathf.Cos(a) * r);
                bool clear = true;
                for (int o = 0; o < count && clear; o++)
                    if (o != k && (CityLife.Flat(birds[o].pos - p).sqrMagnitude < 0.36f * 0.36f || birds[o].doing != Doing.Stand && CityLife.Flat(birds[o].goal - p).sqrMagnitude < 0.36f * 0.36f)) clear = false;
                if (clear) break;
            }
            return p;
        }

        /// <summary>You or your horse close by: up they go. People on foot only make the nearest ones step away.</summary>
        void Frighten(float dt)
        {
            if (aloft) return;
            Vector3 you = life.PlayerPos;
            float fear = life.OnHorse ? 4.6f : 2.9f;
            for (int k = 0; k < count; k++)
                if (CityLife.Flat(birds[k].pos - you).sqrMagnitude < fear * fear && Mathf.Abs(birds[k].pos.y - you.y) < 3f) { TakeOff(k); return; }
            foreach (var w in life.walkers)
            {
                if (w == null || !w.gameObject.activeSelf) continue;
                Vector3 p = w.transform.position;
                if (CityLife.Flat(p - spots[spot]).sqrMagnitude > 16f) continue;
                for (int k = 0; k < count; k++)
                {
                    ref var b = ref birds[k];
                    Vector3 off = CityLife.Flat(b.pos - p);
                    if (off.sqrMagnitude > 1.15f * 1.15f || b.doing == Doing.Walk && b.pace > 0.7f) continue;
                    if (off.sqrMagnitude < 0.45f * 0.45f) { TakeOff(k); return; }
                    b.goal = b.pos + off.normalized * 1.1f;
                    if (CityLife.Flat(b.goal - spots[spot]).sqrMagnitude > (Roam + 0.3f) * (Roam + 0.3f)) { TakeOff(k); return; }
                    b.doing = Doing.Walk; b.pace = 0.9f; b.peck = 0f; b.until = Time.time + 3f;
                }
            }
        }

        /// <summary>The whole flock leaves, the startled bird first, for another open place 20 to 75 m off.</summary>
        void TakeOff(int first)
        {
            Vector3 you = life.PlayerPos, here = spots[spot];
            int to = -1; float best = float.MaxValue;
            for (int i = 0; i < spots.Length && first >= 0; i++)                     // at dusk (-1) they go to roost instead
            {
                float d = CityLife.Flat(spots[i] - here).magnitude;
                if (i == spot || d < 18f || d > 75f || CityLife.Flat(spots[i] - you).sqrMagnitude < 15f * 15f) continue;
                // ahead of them rather than past you, and nothing tall in the way
                float cost = d + (Vector3.Dot(CityLife.Flat(spots[i] - here).normalized, CityLife.Flat(here - you).normalized) < -0.2f ? 60f : 0f);
                if (cost >= best || !Free(spots[i]) || Physics.Linecast(here + Vector3.up * 5f, spots[i] + Vector3.up * 5f, ~(1 << 2), QueryTriggerInteraction.Ignore)) continue;
                best = cost; to = i;
            }
            Vector3 lead = first >= 0 ? birds[first].pos : here;
            int from = spot;
            if (to >= 0) spot = to;
            for (int k = 0; k < count; k++)
            {
                ref var b = ref birds[k];
                b.from = b.pos;
                // Nowhere to land: up over the roofs, and the flock is gone once it is out of sight.
                b.goal = to >= 0 ? Place(k) : here + CityLife.Flat(here - you).normalized * 55f + new Vector3(Rand(-5f, 5f), 42f, Rand(-5f, 5f));
                b.leave = Time.time + CityLife.Flat(b.pos - lead).magnitude * 0.1f + Rand(0f, 0.15f);
                b.length = Mathf.Max(2.2f, (b.goal - b.from).magnitude / Rand(8.5f, 10f));
                b.flown = 0f; b.peck = 0f; b.doing = Doing.Fly;
            }
            aloft = true;
            gone = to < 0;
        }
        bool gone;

        void Move(ref Pigeon b, int k, float dt)
        {
            switch (b.doing)
            {
                case Doing.Fly:
                    if (Time.time < b.leave) return;
                    b.flown += dt / b.length;
                    b.step += dt * Mathf.Lerp(52f, 34f, Mathf.Clamp01(b.flown * 4f));                // wings beat fastest as they climb
                    if (b.flown >= 1f)
                    {
                        if (gone) { b.flown = 1f; b.pos = b.goal; if (k == count - 1) Hide(); return; }
                        b.pos = b.goal; b.doing = Doing.Stand; b.step = 0f; b.until = Time.time + Rand(0.4f, 2f);
                        return;
                    }
                    float u = b.flown, smooth = u * u * (3f - 2f * u);
                    Vector3 p = Vector3.Lerp(b.from, b.goal, Mathf.Lerp(u, smooth, 0.6f));
                    if (!gone) p.y += Mathf.Sin(Mathf.PI * (1f - Mathf.Pow(1f - u, 1.4f))) * 4.4f;          // up steeply, down in a long glide
                    p += new Vector3(Mathf.Sin(u * 5f + k), 0f, Mathf.Cos(u * 4f + k * 1.7f)) * (Mathf.Sin(Mathf.PI * u) * 0.9f);
                    Vector3 way = CityLife.Flat(p - b.pos);
                    if (way.sqrMagnitude > 1e-6f) b.yaw = Turn(b.yaw, Mathf.Atan2(way.x, way.z), 7f * dt);
                    b.pos = p;
                    return;
                case Doing.Walk:
                    Vector3 to = CityLife.Flat(b.goal - b.pos);
                    if (to.sqrMagnitude < 0.0016f || Time.time > b.until) { b.step = 0f; Next(ref b, k); return; }
                    b.yaw = Turn(b.yaw, Mathf.Atan2(to.x, to.z), 6f * dt);
                    Vector3 f = new Vector3(Mathf.Sin(b.yaw), 0f, Mathf.Cos(b.yaw));
                    float go = b.pace * Mathf.Clamp01(Vector3.Dot(f, to.normalized));
                    // not through another bird: stop short and think again
                    for (int o = 0; o < count; o++)
                    {
                        if (o == k || birds[o].doing == Doing.Fly) continue;
                        Vector3 off = CityLife.Flat(birds[o].pos - b.pos);
                        if (off.sqrMagnitude > 0.3f * 0.3f || Vector3.Dot(off, f) < 0f) continue;
                        b.step = 0f; b.doing = Doing.Stand; b.until = Time.time + Rand(0.2f, 0.8f);
                        return;
                    }
                    b.pos += f * (go * dt);
                    b.step = Mathf.Max(0.01f, b.step + go * dt * 52f);                                 // a step is 6 cm
                    return;
                case Doing.Peck:
                    float left = b.until - Time.time;
                    b.peck = left <= 0f ? 0f : Mathf.MoveTowards(b.peck, Mathf.Min(left * 5f, 1f) * (0.72f + 0.28f * Mathf.Sin(Time.time * 11f + k * 2.1f)), 6f * dt);
                    if (left <= 0f) Next(ref b, k);
                    return;
                default:
                    if (Time.time > b.until) Next(ref b, k);
                    return;
            }
        }

        void Next(ref Pigeon b, int k)
        {
            float q = Rand(0f, 1f);
            b.peck = 0f;
            if (q < 0.45f) { b.doing = Doing.Peck; b.until = Time.time + Rand(0.7f, 2.6f); }
            else if (q < 0.85f)
            {
                b.goal = Place(k);
                // a few steps, not right across
                Vector3 d = CityLife.Flat(b.goal - b.pos);
                if (d.magnitude > 1.1f) b.goal = b.pos + d.normalized * Rand(0.4f, 1.1f);
                b.doing = Doing.Walk; b.pace = Rand(0.28f, 0.45f); b.step = 0.01f; b.until = Time.time + 5f;
            }
            else { b.doing = Doing.Stand; b.until = Time.time + Rand(0.6f, 2.5f); }
        }

        static float Turn(float from, float to, float most) =>
            from + Mathf.Clamp(Mathf.DeltaAngle(from * Mathf.Rad2Deg, to * Mathf.Rad2Deg) * Mathf.Deg2Rad, -most, most);

        void Send()
        {
            Vector3 mid = Vector3.zero;
            for (int k = 0; k < 16; k++)
            {
                if (k >= count) { act[k] = new Vector4(0f, 0f, -1f, 0f); continue; }
                ref var b = ref birds[k];
                bool up = b.doing == Doing.Fly && Time.time >= b.leave;
                at[k] = new Vector4(b.pos.x, b.pos.y, b.pos.z, b.yaw);
                act[k] = new Vector4(b.peck, up || b.doing == Doing.Walk ? b.step % 6.2831853f + 0.001f : 0f, up ? 1f : 0f, b.coat);
                mid += b.pos;
            }
            flock.transform.position = mid / count;                          // the mesh's box goes along, for what the camera can see
            Shader.SetGlobalVectorArray(AtId, at);
            Shader.SetGlobalVectorArray(DoId, act);
        }

        /// <summary>For the CI stills: the flock at its place nearest <paramref name="p"/>, in the middle of feeding.</summary>
        public void Pose(Vector3 p)
        {
            if (Shader.GetGlobalFloat("_CityNight") > 0.35f) return;
            int best = -1; float d0 = 70f * 70f;
            for (int i = 0; i < spots.Length; i++)
            {
                float d = CityLife.Flat(spots[i] - p).sqrMagnitude;
                if (d < d0 && Free(spots[i])) { d0 = d; best = i; }
            }
            if (best < 0 || flock == null) return;
            Settle(best);
            for (int k = 0; k < count; k++)
            {
                ref var b = ref birds[k];
                b.doing = k % 3 == 2 ? Doing.Walk : Doing.Stand;
                b.goal = b.pos; b.step = 0.5f + k; b.peck = k % 3 == 0 ? 1f : 0f;
            }
            flock.enabled = true;
            Send();
        }

        public void Clear() { Hide(); }
    }
}
