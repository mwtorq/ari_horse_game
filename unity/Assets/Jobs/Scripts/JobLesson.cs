using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Jobs
{
    /// <summary>
    /// The lessons of the riding instructor's assistant (user, Dec 27, 2026, B1810: "you hit the button and it is done. You need
    /// to instead do it with the person being trained - you need to do and they need to do the action"). Each task is a ride
    /// at the Equestrian Center: you ride it at the asked gait, following the gold coin, and your student Lily rides it too,
    /// close behind you on a lead or by herself after you while you watch. The task is done only when both of you have.
    /// Lily's horse is borrowed from the travelers' small pool, as the tour's tourists are, and ridden as the race's
    /// rivals are (TravelerHorse.racing), so she costs no memory of her own.
    /// </summary>
    public class JobLesson
    {
        public const string Student = "Lily";

        /// <summary>One ride: its way over the ground (world x, z), the gait (1 walk, 2 trot, 3 canter), whether she follows
        /// you or goes after you, and whether it ends in a halt.</summary>
        public class Ride
        {
            public Vector2[] way;
            public bool loop, follows, halt;
            public int gait;
            /// <summary>How far to the side of your line she rides (m, right of the way of travel is positive), so she
            /// can pass you while you stand and watch.</summary>
            public float lane;
            public string doing, begin;
        }

        // The rides miss every wall, rail, jump and trough of the Equestrian Center: Tools/world/lesson_rides.py checks them
        // against the model and the yard's props. The arena's ring is x 2865 to 2925, z 3626 to 3652, its gate at x 2895.
        public static readonly Ride[] Rides =
        {
            new Ride { gait = 1, follows = true, doing = "walk to the indoor arena",
                begin = "Walk your horse to the indoor arena. Lily rides close behind you.",
                way = new[] { new Vector2(2877.5f, 3585f), new Vector2(2878.3f, 3594f), new Vector2(2878.3f, 3606f), new Vector2(2879f, 3611f), new Vector2(2884f, 3613f),
                    new Vector2(2893f, 3613.5f), new Vector2(2895f, 3617f), new Vector2(2895f, 3622f), new Vector2(2895f, 3629.5f), new Vector2(2881f, 3630f) } },
            new Ride { gait = 2, loop = true, lane = 2.6f, doing = "trot the circle", begin = "Trot one full circle around the jump. Lily watches how you do it.",
                way = Circle(2880f, 3639f, 9f) },
            new Ride { gait = 1, halt = true, lane = -2.4f, doing = "walk, then halt", begin = "Walk up to the gold coin, halt, and stand still for 3 seconds.",
                way = new[] { new Vector2(2899f, 3629f), new Vector2(2915f, 3629f) } },
            new Ride { gait = 1, follows = true, doing = "walk over the poles", begin = "Walk straight over the poles. Lily follows you over.",
                way = new[] { new Vector2(2918f, 3638f), new Vector2(2888.5f, 3638f) } },
            new Ride { gait = 3, loop = true, lane = -2.4f, doing = "canter around the arena", begin = "Canter once around the arena. Lily watches how you do it.",
                way = new[] { new Vector2(2880f, 3649.6f), new Vector2(2867.6f, 3649.6f), new Vector2(2867.6f, 3628.4f), new Vector2(2895f, 3628.4f),
                    new Vector2(2922.4f, 3628.4f), new Vector2(2922.4f, 3649.6f) } },
        };
        /// <summary>The middle of the ground poles, which lie across the way of ride 3 (the "poles" actor).</summary>
        public static readonly Vector2 Poles = new Vector2(2903f, 3638f);
        public const float PolesYaw = 90f;
        static readonly Vector2 WaitsAt = new Vector2(2877.2f, 3579.5f);

        // Clockwise as seen from above, from the south side.
        static Vector2[] Circle(float x, float z, float r)
        {
            var p = new Vector2[24];
            for (int i = 0; i < p.Length; i++)
            {
                float a = (-90f - i * 360f / p.Length) * Mathf.Deg2Rad;
                p[i] = new Vector2(x + Mathf.Cos(a) * r, z + Mathf.Sin(a) * r);
            }
            return p;
        }

        // ------------------------------------------------------------------ a line to ride

        /// <summary>A ride's way with its corners rounded, measured along its length.</summary>
        class Line
        {
            readonly List<Vector2> p = new List<Vector2>();
            readonly List<float> at = new List<float>();
            public float Length => at[at.Count - 1];

            public Line(Ride r, float lane)
            {
                var pts = new List<Vector2>(r.way);
                for (int k = 0; k < 3 && pts.Count > 2; k++) pts = Round(pts, r.loop);
                if (r.loop) pts.Add(pts[0]);
                int n = pts.Count;
                for (int i = 0; i < n; i++)
                {
                    Vector2 a = i > 0 ? pts[i - 1] : r.loop ? pts[n - 2] : pts[0], b = i < n - 1 ? pts[i + 1] : r.loop ? pts[1] : pts[n - 1];
                    Vector2 d = (b - a).normalized;
                    p.Add(pts[i] + new Vector2(d.y, -d.x) * lane);
                    at.Add(i == 0 ? 0f : at[i - 1] + Vector2.Distance(p[i], p[i - 1]));
                }
            }

            // Corner cutting: each corner becomes two points a quarter of the way along its sides. An open way keeps its ends.
            static List<Vector2> Round(List<Vector2> a, bool loop)
            {
                var b = new List<Vector2>();
                int n = a.Count;
                if (!loop) b.Add(a[0]);
                for (int i = 0; i < (loop ? n : n - 1); i++)
                {
                    Vector2 u = a[i], v = a[(i + 1) % n];
                    if (loop || i > 0) b.Add(Vector2.Lerp(u, v, 0.25f));
                    if (loop || i < n - 2) b.Add(Vector2.Lerp(u, v, 0.75f));
                }
                if (!loop) b.Add(a[n - 1]);
                return b;
            }

            public Vector2 Point(float s)
            {
                s = Mathf.Clamp(s, 0f, Length);
                int i = 1;
                while (i < at.Count - 1 && at[i] < s) i++;
                return Vector2.Lerp(p[i - 1], p[i], Mathf.InverseLerp(at[i - 1], at[i], s));
            }

            /// <summary>How far along a rider now is: the nearest spot within reach just ahead of s, or s when there is none.</summary>
            public float Along(float s, Vector2 rider, float ahead, float reach)
            {
                float best = s, near = reach;
                for (float d = 0f; d <= ahead; d += 0.25f)
                {
                    float g = Vector2.Distance(Point(s + d), rider);
                    if (g < near) { near = g; best = Mathf.Min(s + d, Length); }
                }
                return best;
            }
        }

        // ------------------------------------------------------------------ the lesson

        enum Phase { Between, You, Her }
        Phase phase = Phase.Between;
        const float Gap = 5f, HaltSeconds = 3f, WatchWithin = 60f;

        readonly Transform player;
        Travelers.TravelerHorse horse;
        Ride ride;
        Line yours, hers;
        float yourS, herS, yourHalt, herHalt, triedAt = -10f, wantedAt, movedAt, saidAt;
        bool moved;                                   // the first lesson has begun: from then on she follows you between tasks
        TrackRider behind;                            // how she rides between tasks

        /// <summary>The shift box's second line while a ride is on: whose turn it is and how far along.</summary>
        public string Line2 { get; private set; }
        public bool On => ride != null;
        /// <summary>Where the gold coin hangs: the next bit of your line, or over Lily while she rides.</summary>
        public Vector3 Coin { get; private set; }

        static Vector2 Flat(Vector3 v) => new Vector2(v.x, v.z);
        static Vector3 Up(Vector2 v, float y = 0f) => new Vector3(v.x, y, v.y);

        public JobLesson(Transform player)
        {
            this.player = player;
            wantedAt = Time.time;
            Saddle();
        }

        /// <summary>Puts Lily on a free pool horse behind the start of the next ride. Tried again every second while none is free.</summary>
        void Saddle()
        {
            if (horse != null || Time.time < triedAt + 1f) return;
            triedAt = Time.time;
            var roads = Object.FindFirstObjectByType<Travelers.TravelerRoads>(FindObjectsInactive.Include);
            if (roads == null) return;
            foreach (var h in roads.Borrow())
            {
                try
                {
                    Vector2 at = moved ? Flat(player.position - player.forward * Gap) : WaitsAt, way = moved ? Flat(player.forward) : Vector2.up;
                    var t = Travelers.Traveler.Make(new System.Random(1810), h);
                    t.name = Student;
                    t.girl = true;
                    t.seed = 1810;
                    h.gameObject.SetActive(true);
                    h.Begin(new List<Vector3> { Up(at), Up(at + way * 3f) }, 0, true);
                    h.Seat(true);
                    t.Dress();
                    h.Pack(false, false, Color.black, Color.black);
                    h.racing = true;
                    h.racePace = 0f;
                    h.raceAim = Up(at + way * 3f);
                    horse = h;
                    behind = new TrackRider(h, Gap);
                    Debug.Log($"[Jobs] lesson: {Student} rides a {h.breed}");
                    return;
                }
                catch (System.Exception e) { Debug.LogWarning("[Jobs] lesson horse skipped: " + e.Message); h.Unseat(); h.gameObject.SetActive(false); }
            }
        }

        /// <summary>Starts a ride. False, with a line saying why, while Lily is not in the saddle yet.</summary>
        public bool Begin(int i, out string say)
        {
            // No horse is free for her (all three are out on the roads in sight): wait a little, and only then ride without her.
            if (horse == null && Time.time - wantedAt < 45f) { say = Student + " is still saddling up. One moment."; return false; }
            ride = Rides[i];
            yours = new Line(ride, 0f);
            hers = new Line(ride, ride.lane);
            yourS = herS = yourHalt = herHalt = 0f;
            moved = true;
            phase = Phase.You;
            movedAt = Time.time;
            say = ride.begin;
            return true;
        }

        /// <summary>One frame of the lesson. True when the ride has just been done by both of you. say is a line for the
        /// player, or null.</summary>
        public bool Tick(RanchHorse mount, out string say)
        {
            say = null;
            if (horse == null) Saddle();
            else if (!horse.gameObject.activeSelf) { horse = null; behind = null; wantedAt = Time.time; }
            Vector2 you = Flat(player.position);
            if (ride == null) { if (moved && behind != null) behind.Tick(player.position); return false; }

            bool yoursDone = phase == Phase.Her;
            if (!yoursDone)
            {
                bool right = mount != null && !mount.Backing && mount.Gait == ride.gait;
                float s = yours.Along(yourS, you, 5f, 4f);
                if (s > yourS)
                {
                    // Slowing to the halt at the end is part of the ride.
                    if (right || (ride.halt && s > yours.Length - 4f)) yourS = s;
                    else if (mount != null && mount.Gait > 0 && Time.time > saidAt + 4f)
                    {
                        saidAt = Time.time;
                        say = $"This one is at a {RanchHorse.GaitNames[ride.gait].ToLowerInvariant()}. {(mount.Gait > ride.gait ? "Slow down" : "Speed up")} and pick it up at the gold coin.";
                    }
                }
                if (ride.halt && yourS >= yours.Length - 3f)
                    yourHalt = mount != null && mount.Speed < 0.25f && Vector2.Distance(you, yours.Point(yours.Length)) < 6f ? yourHalt + Time.deltaTime : 0f;
                yoursDone = yourS >= yours.Length - 1f || (ride.halt && yourHalt > 0f);
                if (ride.halt) yoursDone = yourHalt >= HaltSeconds;
            }
            bool hersDone = horse == null ? yoursDone && Time.time - wantedAt >= 45f : Hers(you, yoursDone, ref say);
            if (yoursDone && phase == Phase.You)
            {
                phase = Phase.Her;
                movedAt = Time.time;
                if (!hersDone && !ride.follows) say = $"Well ridden. Now it's {Student}'s turn: stay and watch her.";
            }
            Coin = phase == Phase.You ? Up(yours.Point(Mathf.Min(yourS + 5f, yours.Length))) : horse != null ? horse.transform.position : Up(you);
            Line2 = phase == Phase.You ? $"Your turn: {ride.doing}, {Percent(yourS, yours, yourHalt)}" : $"{Student}'s turn: {ride.doing}, {Percent(herS, hers, herHalt)}";
            if (!yoursDone || !hersDone) return false;
            ride = null;
            phase = Phase.Between;
            if (behind != null) behind.Clear();
            return true;
        }

        string Percent(float s, Line l, float halted)
        {
            if (ride.halt && s >= l.Length - 3f) return $"halt {Mathf.Min(halted, HaltSeconds):0} of {HaltSeconds:0} seconds";
            return Mathf.RoundToInt(Mathf.Clamp01(s / l.Length) * 100f) + "%";
        }

        /// <summary>Rides Lily's part. True when she has done it.</summary>
        bool Hers(Vector2 you, bool yoursDone, ref string say)
        {
            Vector2 at = Flat(horse.transform.position);
            float gait = horse.gaits[Mathf.Clamp(ride.gait, 1, horse.gaits.Length - 1)];
            if (!ride.follows && !yoursDone)
            {
                // She waits beside your line, out of your way, until it is her turn.
                Vector2 spot = hers.Point(0f);
                Go(spot, Vector2.Distance(at, spot) > 1.5f ? horse.gaits[1] : 0f, you);
                return false;
            }
            float end = ride.follows ? hers.Length - Gap : hers.Length;
            float s = hers.Along(herS, at, 4f, 3f);
            if (s > herS + 0.01f) { herS = s; movedAt = Time.time; }
            if (herS >= end - 1f)
            {
                Go(hers.Point(hers.Length), 0f, you);
                if (!ride.halt) return true;
                if (horse.Speed < 0.1f) herHalt += Time.deltaTime;
                return herHalt >= HaltSeconds;
            }
            float most = ride.follows ? Mathf.Clamp((yourS - Gap - herS) * 0.8f, 0f, gait * 1.3f) : gait;
            if (yoursDone && ride.follows) most = gait;
            if (ride.halt) most = Mathf.Min(most, Mathf.Max(0.6f, (end - herS) * 0.7f));
            if (!ride.follows && Vector2.Distance(you, at) > WatchWithin)
            {
                most = 0f;
                movedAt = Time.time;
                if (Time.time > saidAt + 5f) { saidAt = Time.time; say = $"{Student} waits for you. Come back and watch her ride."; }
            }
            bool clear = Go(hers.Point(herS + Mathf.Clamp(horse.Speed * 0.8f, 2.2f, 5f)), most, you);
            if (!clear)
            {
                movedAt = Time.time;
                if (yoursDone && Time.time > saidAt + 5f) { saidAt = Time.time; say = $"You're in {Student}'s way. Give her some room."; }
            }
            // Never stuck: after ten seconds on the spot when she should be moving she is set back on her line.
            if (most < 0.1f) movedAt = Time.time;
            else if (Time.time - movedAt > 10f)
            {
                herS = Mathf.Min(herS + 1f, end);
                Vector2 p = hers.Point(herS), q = hers.Point(herS + 1f);
                horse.Stand(Up(p, horse.transform.position.y), Up(q - p));
                movedAt = Time.time;
            }
            return false;
        }

        /// <summary>Rides toward a spot at v m/s, easing in and out. She stops for you when you stand right in front of her: then false.</summary>
        bool Go(Vector2 to, float v, Vector2 you)
        {
            Vector2 at = Flat(horse.transform.position), fwd = Flat(horse.transform.forward).normalized, d = you - at;
            float ahead = Vector2.Dot(d, fwd), side = Mathf.Abs(d.x * fwd.y - d.y * fwd.x);
            bool clear = !(ahead > 0f && ahead < 3.6f + horse.Speed * 0.5f && side < 1.3f);
            if (!clear) v = 0f;
            horse.racing = true;
            horse.raceAim = Up(to);
            horse.racePace = Mathf.MoveTowards(horse.racePace, v, (v > horse.racePace ? 1.6f : 4f) * Time.deltaTime);
            return clear;
        }

        /// <summary>Gives the horse back to the pool.</summary>
        public void Stop()
        {
            ride = null;
            if (horse == null) return;
            horse.racing = false;
            horse.Unseat();
            horse.gameObject.SetActive(false);
            horse = null;
            behind = null;
        }
    }
}
