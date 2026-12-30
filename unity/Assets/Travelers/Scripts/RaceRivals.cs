using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Travelers
{
    /// <summary>
    /// Townsfolk who race the lap with you (user, Dec 25, 2026, B1583: "other townsfolk should race with you when you do
    /// a race competition"). Up to three line up beside you, start on "Go!", and gallop the whole oval in their own
    /// lanes, moving over rather than running into you or each other; whoever crosses the line first wins
    /// (RanchRace gives the prizes by the order at the line). Each has a lap time in mind and paces the ride to it,
    /// quicker and easier in turn along the way. Afterwards they walk on round the track and go home out of your sight.
    /// Horses and riders are borrowed from the travelers' small pool (TravelerRoads.Borrow), so a race loads nothing new.
    /// </summary>
    public class RaceRivals : MonoBehaviour
    {
        public class Rider
        {
            public string name;
            /// <summary>The horse's name, on its name tag (user, Dec 27, 2026: "Yes" to name tags on rival show
            /// horses, B1776). Yours is true when it is a horse you once sold, under the name you gave it.</summary>
            public string horseName = "";
            public bool yours;
            public float target;            // the lap time it rides for, in seconds
            public float finished = -1f;    // its time over the line, or -1
            internal TravelerHorse horse;
            internal float lane, wantLane, homeLane, gone, last, wave;
        }

        /// <summary>The riders of the race now on, or of the last one while they cool down.</summary>
        public static readonly List<Rider> Field = new List<Rider>();

        // Folk of the town and the farms round it who ride. Each looks the same in every race.
        static readonly (string name, bool girl)[] Townsfolk =
        {
            ("Heather", true), ("Arianna", true), ("Liz", true), ("Willow", true), ("Addie", true), ("Caroline", true), ("Danny", false), ("Joe", false),
        };
        // Each rider's own horse, the same in every race, picked from the rider's name.
        static readonly string[] HorseNames =
        {
            "Clover", "Dusty", "Maple", "Scout", "Pepper", "Banjo", "Juniper", "Rusty", "Daisy", "Comet", "Hickory", "Biscuit",
            "Sage", "Ranger", "Honey", "Tucker", "Meadow", "Copper", "Stormy", "Cricket", "Blue", "Sunny", "Dakota", "Ginger",
        };
        const float TagsFrom = 45f;
        GUIStyle tagStyle;

        static readonly float[] Lanes = { 2.5f, -2.5f, 4.9f };       // m from the middle of the track; you start in the middle
        const float LaneMost = 5.1f, HorseLong = 3.6f, HorseWide = 1.7f;
        const int Samples = 360;

        static RaceRivals instance;
        Vector3 center;
        float halfX, halfZ, lap, startPhi, way, startAt = -1f, over, yourGone, yourLast;
        readonly float[] along = new float[Samples + 1];
        Transform you;

        /// <summary>Lines up the field at the start. seconds and names are a championship's riders, or null for a
        /// casual race; best is your own best lap (0 = none), which the casual field is matched to. startsAt is the
        /// time of "Go!". Returns how many ride.</summary>
        public static int LineUp(Transform you, Vector3 center, float halfX, float halfZ, Vector3 line, Vector3 way, float startsAt, float best, string[] names, float[] seconds)
        {
            return LineUp(TravelerRoads.Instance, you, center, halfX, halfZ, line, way, startsAt, best, names, seconds);
        }

        /// <summary>The field on the line for the build's stills, in the editor.</summary>
        public static int StillLineUp(TravelerRoads roads, Vector3 center, Vector3 line, Vector3 way)
        {
            int n = LineUp(roads, null, center, 58f, 34f, line, way, 0f, 0f, null, null);
            if (instance != null) { DestroyImmediate(instance.gameObject); instance = null; }
            return n;
        }

        static int LineUp(TravelerRoads roads, Transform you, Vector3 center, float halfX, float halfZ, Vector3 line, Vector3 way, float startsAt, float best, string[] names, float[] seconds)
        {
            Clear();
            if (roads == null) return 0;
            if (instance == null) instance = new GameObject("Race Rivals").AddComponent<RaceRivals>();
            var r = instance;
            r.you = you;
            r.center = center;
            r.halfX = halfX;
            r.halfZ = halfZ;
            r.startAt = startsAt;
            r.over = startsAt + 150f;
            r.yourGone = r.yourLast = 0f;
            r.startPhi = Mathf.Atan2((line.z - center.z) / halfZ, (line.x - center.x) / halfX);
            // Which way round: the way of travel along the track at the line.
            var tangent = new Vector3(-Mathf.Sin(r.startPhi) * halfX, 0f, Mathf.Cos(r.startPhi) * halfZ);
            r.way = Vector3.Dot(tangent, way) >= 0f ? 1f : -1f;
            r.along[0] = 0f;
            for (int i = 1; i <= Samples; i++) r.along[i] = r.along[i - 1] + Vector3.Distance(r.Middle(i - 1), r.Middle(i));
            r.lap = r.along[Samples];
            var free = roads.Borrow();
            var folk = new List<(string name, bool girl)>(Townsfolk);
            var rng = new System.Random();
            // The quickest of a casual field laps about as fast as your best (and never beyond a fast horse's lap).
            float fast = Mathf.Clamp(best > 0f ? best * Random.Range(0.97f, 1.07f) : Random.Range(32f, 35f), 28.5f, 37f);
            for (int i = 0; i < free.Count && i < Lanes.Length; i++)
            {
                (string name, bool girl) who;
                float time;
                if (names != null && i < names.Length)
                {
                    int k = folk.FindIndex(f => f.name == names[i]);
                    who = k >= 0 ? folk[k] : (names[i], true);
                    time = seconds[i];
                }
                else
                {
                    who = folk[rng.Next(folk.Count)];
                    folk.Remove(who);
                    time = fast + (i == 0 ? 0f : i == 1 ? Random.Range(0.8f, 3f) : Random.Range(3f, 6.5f));
                }
                var rider = new Rider { name = who.name, target = time, horse = free[i], wave = Random.Range(0f, 6.28f) };
                Field.Add(rider);
                var t = Traveler.Make(rng, free[i]);
                int seed = 17;
                foreach (char c in who.name) seed = seed * 31 + c;
                seed = Mathf.Abs(seed % 999983) + 1;
                t.name = who.name;
                t.girl = who.girl;
                t.seed = seed;
                t.coat = seed % 64;
                t.english = seed % 2 == 0;
                t.kind = "trail rider";
                rider.horseName = HorseNames[seed % HorseNames.Length];
                // Very rarely a rival rides a horse you once sold: its tag then shows the name you gave it (B1776).
                int oldCoat = t.coat;
                var old = you != null ? Market.SoldHorses.InTheShow(Market.HorseLedger.Today, free[i].breed, free[i].coatNames, out oldCoat) : null;
                if (old != null && !Field.Exists(f => f.yours && f.horseName == old.name))
                {
                    t.coat = oldCoat;
                    rider.horseName = old.name;
                    rider.yours = true;
                    Debug.Log($"[Travelers] race: {who.name} rides {old.name}, a horse you sold");
                }
                rider.horse.gameObject.SetActive(true);
                rider.horse.Begin(new List<Vector3> { r.At(0f, Lanes[i]), r.At(3f, Lanes[i]) }, t.coat, t.english);
                rider.horse.Seat(t.girl);
                t.Dress();
                rider.horse.Pack(false, false, Color.white, Color.white);       // no bags or bedroll in a race
                rider.horse.racing = true;
                rider.horse.racePace = 0f;
            }
            // The lanes are drawn, so the quickest is not always on the same side.
            for (int i = 0; i < Field.Count; i++)
            {
                int j = Random.Range(i, Field.Count);
                (Field[i], Field[j]) = (Field[j], Field[i]);
            }
            for (int i = 0; i < Field.Count; i++)
            {
                var f = Field[i];
                f.homeLane = f.lane = f.wantLane = Lanes[i];
                f.horse.Stand(r.At(0f, f.lane), r.At(3f, f.lane) - r.At(0f, f.lane));
            }
            r.enabled = true;
            Debug.Log($"[Travelers] race: {Field.Count} rivals, " + string.Join(", ", Field.ConvertAll(f => $"{f.name} {f.target:0.0} s")));
            return Field.Count;
        }

        /// <summary>A small name tag over each rival horse near you: the horse's name and its rider's.</summary>
        void OnGUI()
        {
            if (Field.Count == 0 || RanchMap.IsOpen) return;
            var cam = Camera.main;
            if (cam == null) return;
            if (tagStyle == null) tagStyle = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = false };
            int u = Mathf.Max(11, RanchHud.FontBase / 44);
            tagStyle.fontSize = u;
            foreach (var f in Field)
            {
                if (f.horse == null || !f.horse.gameObject.activeInHierarchy || f.horseName.Length == 0) continue;
                Vector3 top = f.horse.transform.position + Vector3.up * 2.9f;
                if ((top - cam.transform.position).sqrMagnitude > TagsFrom * TagsFrom) continue;
                // By share of the view, not camera pixels: the camera's own size can differ from the game screen's.
                Vector3 sp = cam.WorldToViewportPoint(top);
                if (sp.z <= 0f || sp.x < 0f || sp.x > 1f || sp.y < 0f || sp.y > 1f) continue;
                if (!Ranch.RanchSight.Seen(cam, f.horse.transform.position, 2.9f)) continue;      // not through a wall (B1945)
                string text = f.horseName + "\n" + f.name;
                float w = Mathf.Max(tagStyle.CalcSize(new GUIContent(f.horseName)).x, tagStyle.CalcSize(new GUIContent(f.name)).x) + u * 1.2f, tall = u * 2.9f;
                var box = new Rect(sp.x * GameScreen.width - w / 2f, (1f - sp.y) * GameScreen.height - tall, w, tall);
                GUI.color = new Color(0f, 0f, 0f, 0.45f);
                RanchHud.Shape(box, Texture2D.whiteTexture);
                GUI.color = Color.white;
                RanchHud.Label(box, text, tagStyle);
            }
        }

        /// <summary>How many riders are ahead of you now: over the line before you, or farther round.</summary>
        public static int Ahead()
        {
            int n = 0;
            foreach (var f in Field) if (f.finished >= 0f || (instance != null && f.gone > instance.yourGone)) n++;
            return n;
        }

        /// <summary>How many crossed the line before you. Call as you cross it.</summary>
        public static int Beaten()
        {
            int n = 0;
            foreach (var f in Field) if (f.finished >= 0f) n++;
            return n;
        }

        /// <summary>Sends the riders home at once (a new race, or the scene ending).</summary>
        public static void Clear()
        {
            foreach (var f in Field) Home(f);
            Field.Clear();
            if (instance != null) instance.enabled = false;
        }

        static void Home(Rider f)
        {
            if (f.horse == null) return;
            f.horse.racing = false;
            f.horse.Unseat();
            f.horse.gameObject.SetActive(false);
            f.horse = null;
        }

        void OnDestroy() { if (instance == this) { instance = null; Field.Clear(); } }

        // ---------------------------------------------------------------- the track

        /// <summary>The middle of the track at one of the samples round it, from the line in the way of travel.</summary>
        Vector3 Middle(int i)
        {
            float phi = startPhi + way * i * 2f * Mathf.PI / Samples;
            return new Vector3(center.x + halfX * Mathf.Cos(phi), center.y, center.z + halfZ * Mathf.Sin(phi));
        }

        /// <summary>A spot this far round (m, along the middle) and this far out from the middle (m; negative is inside).</summary>
        Vector3 At(float dist, float lane)
        {
            dist = Mathf.Repeat(dist, lap);
            int lo = 0, hi = Samples;
            while (hi - lo > 1) { int m = (lo + hi) / 2; if (along[m] <= dist) lo = m; else hi = m; }
            float u = (lo + Mathf.InverseLerp(along[lo], along[hi], dist)) * 2f * Mathf.PI / Samples;
            float phi = startPhi + way * u;
            var p = new Vector3(center.x + halfX * Mathf.Cos(phi), center.y, center.z + halfZ * Mathf.Sin(phi));
            var outward = new Vector3(Mathf.Cos(phi) / halfX, 0f, Mathf.Sin(phi) / halfZ).normalized;
            return p + outward * lane;
        }

        /// <summary>How far round a spot is (0 to one lap) and how far out from the middle.</summary>
        void Where(Vector3 p, out float dist, out float lane)
        {
            int best = 0;
            float bestD = float.MaxValue;
            for (int i = 0; i < Samples; i++)
            {
                Vector3 d = Middle(i) - p;
                d.y = 0f;
                if (d.sqrMagnitude < bestD) { bestD = d.sqrMagnitude; best = i; }
            }
            Vector3 a = Middle(best), fwd = Middle(best + 1) - Middle(best - 1), off = p - a;
            fwd.y = off.y = 0f;
            fwd.Normalize();
            dist = Mathf.Repeat(along[best] + Vector3.Dot(off, fwd), lap);
            Vector3 outward = a - center;
            outward.y = 0f;
            Vector3 side = off - fwd * Vector3.Dot(off, fwd);
            lane = side.magnitude * (Vector3.Dot(side, outward) >= 0f ? 1f : -1f);
        }

        // ---------------------------------------------------------------- riding

        void Update()
        {
            if (Field.Count == 0) { enabled = false; return; }
            float dt = Time.deltaTime, clock = Time.time - startAt;
            if (dt <= 0f) return;
            float yourDist = 0f, yourLane = 100f;
            if (you != null)
            {
                Where(you.position, out yourDist, out yourLane);
                float step = Mathf.Repeat(yourDist - yourLast + lap * 0.5f, lap) - lap * 0.5f;
                if (Mathf.Abs(step) < 20f) yourGone += step;
                yourLast = yourDist;
            }
            var cam = Camera.main;
            bool anyone = false;
            foreach (var f in Field)
            {
                if (f.horse == null) continue;
                anyone = true;
                if (clock < 0f) { f.horse.racePace = 0f; continue; }
                Where(f.horse.transform.position, out float dist, out float lane);
                f.lane = lane;
                float moved = Mathf.Repeat(dist - f.last + lap * 0.5f, lap) - lap * 0.5f;      // signed, across the line too
                if (Mathf.Abs(moved) < 20f) f.gone += moved;
                f.last = dist;
                if (f.finished < 0f && f.gone >= lap) f.finished = clock;

                // Its own lane, or over from anyone it would run into.
                f.wantLane = f.homeLane;
                float pace;
                if (f.finished < 0f)
                {
                    // The pace that brings it home at its time, a little quicker and easier in turn until the last stretch.
                    float left = lap - f.gone, longer = (lap + Extra(f.lane)) / lap;
                    float wave = left > 60f ? 1f + 0.07f * Mathf.Sin(clock * 0.55f + f.wave) : 1f;
                    pace = Mathf.Clamp(left * longer / Mathf.Max(0.4f, f.target - clock) * wave, 6f, 14.5f);
                }
                else pace = Mathf.MoveTowards(f.horse.Speed, f.gone < lap + 45f ? 3.4f : 1.6f, 3f);   // pulls up, then walks on
                Avoid(f, dist, yourDist, yourLane, you != null, ref pace);
                foreach (var o in Field) if (o != f && o.horse != null) Avoid(f, dist, o.last, o.lane, true, ref pace);
                float reach = Mathf.Clamp(f.horse.Speed * 0.75f, 3f, 9f);
                float laneNow = Mathf.MoveTowards(f.lane, Mathf.Clamp(f.wantLane, -LaneMost, LaneMost), 1.6f);
                f.horse.raceAim = At(dist + reach, laneNow);
                f.horse.racePace = pace;

                // Home once the race is done and no one is looking.
                Vector3 to = f.horse.transform.position - (you != null ? you.position : center);
                bool seen = TravelerRoads.Seen(cam, f.horse.transform.position, to.magnitude);
                if ((f.finished >= 0f && clock > f.finished + 12f && !seen) || (Time.time > over && !seen) || clock > 400f) Home(f);
            }
            if (!anyone) { Field.Clear(); enabled = false; }
        }

        /// <summary>How much longer (m) a lap is in a lane this far out.</summary>
        static float Extra(float lane) => 2f * Mathf.PI * lane;

        void Avoid(Rider f, float dist, float otherDist, float otherLane, bool there, ref float pace)
        {
            if (!there) return;
            float ahead = Mathf.Repeat(otherDist - dist + lap * 0.5f, lap) - lap * 0.5f;
            if (ahead < -HorseLong || ahead > HorseLong + 5f) return;
            float gap = f.lane - otherLane;
            if (Mathf.Abs(f.wantLane - otherLane) >= HorseWide + 0.2f && Mathf.Abs(gap) >= HorseWide) return;
            // Over to the side it is already on, or the other way when the rail is there.
            float side = gap >= 0f ? 1f : -1f;
            float to = otherLane + side * (HorseWide + 0.4f);
            if (Mathf.Abs(to) > LaneMost && ahead > HorseLong) to = otherLane - side * (HorseWide + 0.4f);
            f.wantLane = Mathf.Clamp(to, -LaneMost, LaneMost);
            // No room yet: it sits in behind instead of running up the other's heels.
            if (ahead > 0f && ahead < HorseLong + 1f && Mathf.Abs(gap) < HorseWide * 0.8f) pace = Mathf.Min(pace, Mathf.Max(0f, f.horse.Speed - 1.5f));
        }
    }
}
