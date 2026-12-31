using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Travelers
{
    /// <summary>
    /// Travelers on horseback on the country roads (B790; user, Dec 23 2026: "Random quantity and distribution ... Do
    /// NOT flood the countryside with people on horseback"). Each game day draws how many travelers are on the roads
    /// that day (3 to 7) and how many may be near you at once (1 or 2). A traveler rides out of sight onto a road
    /// 150-330 m from you, never in a town, a farm, a venue or your ranch, and walks or trots along it; at the edge of a
    /// town or the end of the road it turns back. Out from 7 AM; by 7:30 PM they are gone (each leaves once out of
    /// view). Far from you (450 m) and out of view, a traveler rides on out of the game, which frees its horse and
    /// rider for the next one, so no more than two horses and riders are ever loaded for this (iPad memory).
    /// Now and then (about one ride-out in five, when no one else is out and two may be near you) two travelers ride
    /// together: the second a few lengths behind and a little to the side, at the first one's pace; they rest, wait
    /// and leave together, and talking to either stops both. A pair uses both places near you and two of the horses.
    /// In the evening (6 PM to 7:30 PM) about one in four travelers still out riding alone makes camp by the road
    /// instead (TravelerCamp) and stays until you are far away or 10 PM, leaving unseen; one camp at a time.
    /// The talking, trading and errands are TravelerTalk.
    /// </summary>
    public class TravelerRoads : MonoBehaviour
    {
        public TravelerHorse[] pool = new TravelerHorse[0];

        public const int MaxOut = 2;
        public const float NearMin = 150f, NearMax = 330f, FarAway = 450f;
        public const float OutFrom = 7f, OutUntil = 19.5f;
        const float RanchRadius = 320f, PlaceMargin = 35f;
        /// <summary>Chance (percent) that a ride-out with room for two is a pair.</summary>
        public const int PairChance = 20;

        public static TravelerRoads Instance { get; private set; }
        public readonly List<Traveler> Out = new List<Traveler>();
        // Pairs riding together: follower to leader, and leader to follower.
        readonly Dictionary<Traveler, Traveler> leaderOf = new Dictionary<Traveler, Traveler>();
        readonly Dictionary<Traveler, Traveler> followerOf = new Dictionary<Traveler, Traveler>();

        /// <summary>The traveler this one rides behind, or null.</summary>
        public Traveler LeaderOf(Traveler t) => t != null && leaderOf.TryGetValue(t, out var l) ? l : null;
        /// <summary>The traveler riding behind this one, or null.</summary>
        public Traveler FollowerOf(Traveler t) => t != null && followerOf.TryGetValue(t, out var f) ? f : null;
        /// <summary>The other one of a pair, or null for a traveler riding alone.</summary>
        public Traveler PartnerOf(Traveler t) => LeaderOf(t) ?? FollowerOf(t);

        void Unpair(Traveler t)
        {
            if (t == null) return;
            var other = PartnerOf(t);
            leaderOf.Remove(t);
            followerOf.Remove(t);
            if (other != null) { leaderOf.Remove(other); followerOf.Remove(other); }
            foreach (var x in new[] { t, other })
                if (x != null && x.horse != null) x.horse.follow = null;
        }

        /// <summary>True when a partner is still out with a horse of its own.</summary>
        bool Present(Traveler t) => t != null && t.horse != null && t.horse.gameObject.activeInHierarchy && Out.Contains(t);

        TravelerCamp camp;
        World.WorldZones zones;
        RanchPlayer player;
        readonly List<Vector2[]> roads = new List<Vector2[]>();
        readonly List<float> lengths = new List<float>();
        float totalLength, nextSpawn, tickAt;
        int day = -1, leftToday, capToday;
        System.Random rng;

        void Awake()
        {
            Instance = this;
            rng = new System.Random(System.Environment.TickCount);
            foreach (var h in pool) if (h != null) h.gameObject.SetActive(false);
        }

        void OnDestroy() { if (Instance == this) Instance = null; }

        void Start()
        {
            zones = FindFirstObjectByType<World.WorldZones>();
            player = FindFirstObjectByType<RanchPlayer>();
            if (zones == null) return;
            for (int k = 0; k < zones.roadStarts.Length; k++)
            {
                int a = zones.roadStarts[k], b = k + 1 < zones.roadStarts.Length ? zones.roadStarts[k + 1] : zones.roadPoints.Length;
                if (b - a < 2) continue;
                var pts = new Vector2[b - a];
                float len = 0f;
                for (int i = a; i < b; i++)
                {
                    pts[i - a] = zones.roadPoints[i];
                    if (i > a) len += Vector2.Distance(zones.roadPoints[i - 1], zones.roadPoints[i]);
                }
                if (len < 120f) continue;                 // spurs and lanes in town are not for travelers
                roads.Add(pts);
                lengths.Add(len);
                totalLength += len;
            }
            nextSpawn = Time.time + Random.Range(20f, 60f);
            camp = TravelerCamp.Make();
            if (roads.Count > 0) RoadRig.Make(this);          // a truck hauling a horse trailer now and then (B1979)
            Debug.Log($"[Travelers] {roads.Count} roads, {totalLength / 1000f:0.0} km, pool {pool.Length}");
        }

        float Hour => RanchClock.Instance != null ? RanchClock.Instance.hour : 12f;
        int Day => RanchClock.Instance != null ? RanchClock.Instance.day : 1;

        void Update()
        {
            if (Time.time < tickAt) return;
            tickAt = Time.time + 0.5f;
            if (player == null || zones == null || pool.Length == 0) return;
            if (Day != day)
            {
                day = Day;
                leftToday = rng.Next(3, 8);
                capToday = rng.Next(1, 3);
            }
            Vector3 me = player.transform.position;
            float hour = Hour;
            bool daytime = hour >= OutFrom && hour < OutUntil;
            var cam = Camera.main;
            // Leave: far and out of view, or evening, or the road ran out, always unseen.
            for (int i = Out.Count - 1; i >= 0; i--)
            {
                if (i >= Out.Count) continue;                       // a pair left together
                var t = Out[i];
                var h = t.horse;
                if (h == null) { if (camp != null && TravelerCamp.Has(t)) camp.Strike(); Unpair(t); Out.RemoveAt(i); continue; }
                // Riding behind a companion: the leader decides when to rest, turn and leave.
                var lead = LeaderOf(t);
                if (lead != null)
                {
                    if (Present(lead)) continue;
                    Unpair(t);                                      // the leader is gone: ride on alone
                }
                var mate = FollowerOf(t);
                if (mate != null && !Present(mate)) { Unpair(t); mate = null; }
                float d = Flat(h.transform.position - me).magnitude;
                bool seen = Seen(cam, h.transform.position, d);
                bool busy = Busy(t, hour, d);
                // Camping by the road (TravelerCamp): until you are far away or it is 10 PM, then away unseen.
                if (camp != null && TravelerCamp.Has(t))
                {
                    bool campSeen = seen || camp.FireSeen(cam, me);
                    if (camp.Tick(t, campSeen))
                    {
                        if (!busy && !campSeen && camp.Done(hour, d)) { camp.Strike(); Leave(i); }
                        continue;
                    }
                }
                // In the evening, now and then a traveler riding alone makes camp instead of riding off.
                if (camp != null && camp.Owner == null && mate == null && t.campRoll != 2 && !t.turning && !busy &&
                    hour >= TravelerCamp.From && hour < TravelerCamp.Until && d < TravelerCamp.Keep - 40f)
                {
                    if (t.campRoll == 0) t.campRoll = rng.Next(100) < TravelerCamp.Chance ? 1 : 2;
                    if (t.campRoll == 1 && camp.TryStart(t, rng, this)) { t.campRoll = 2; continue; }
                }
                if (mate != null)
                {
                    float md = Flat(mate.horse.transform.position - me).magnitude;
                    seen = seen || Seen(cam, mate.horse.transform.position, md);
                    busy = busy || Busy(mate, hour, md);
                    d = Mathf.Min(d, md);
                }
                // The end of the road, or the edge of a town or farm: stop a moment, then turn back (once per 25 s,
                // so a rider just turned at a town's edge does not turn again before clearing it).
                if (Time.time >= t.turnedAt + 25f && (h.Arrived || NearPlace(h.transform.position, 0f)))
                {
                    if (!seen && d > 90f) { Leave(i); continue; }
                    if (!t.turning) { t.turning = true; t.turnAt = Time.time + Random.Range(2f, 5f); h.hold = true; }
                }
                if (t.turning && Time.time >= t.turnAt)
                {
                    t.turning = false; t.turnedAt = Time.time; h.hold = false; h.TurnBack();
                    // The companion turns with them and keeps to the middle side of the road on the way back.
                    if (mate != null) { mate.horse.TurnBack(); mate.horse.followSide = -mate.horse.followSide; }
                }
                // Life on the road: now and then a traveler pulls up and lets the horse graze for a while, and one
                // who rides at a walk takes a stretch at a trot (the mail rider trots all the way).
                if (!t.turning && TravelerTalk.Talking != t && (mate == null || TravelerTalk.Talking != mate))
                {
                    float now = Time.time;
                    if (t.restAt <= 0f) { t.restAt = now + Random.Range(90f, 240f); t.trotAt = now + Random.Range(40f, 150f); }
                    if (now >= t.restAt && !NearPlace(h.transform.position, 20f))
                    {
                        t.restUntil = now + Random.Range(14f, 32f);
                        t.restAt = t.restUntil + Random.Range(150f, 360f);
                    }
                    if (t.pace == 1 && now >= t.trotAt)
                    {
                        t.trotUntil = now + Random.Range(18f, 40f);
                        t.trotAt = t.trotUntil + Random.Range(80f, 220f);
                    }
                    h.pace = t.pace == 2 || now < t.trotUntil ? 2 : 1;
                }
                if (busy) continue;
                if (!seen && (d > FarAway || !daytime)) Leave(i);
            }
            if (!daytime || Out.Count >= Mathf.Min(capToday, MaxOut) || leftToday <= 0 || Time.time < nextSpawn) return;
            if (Spawn(me, cam)) { leftToday--; nextSpawn = Time.time + Random.Range(70f, 200f); }
            else nextSpawn = Time.time + 6f;
        }

        bool Busy(Traveler t, float hour, float d) =>
            TravelerTalk.Talking == t || (t.errand != null && t.errand.accepted && !t.errand.done && hour < OutUntil + 0.5f && d < 1500f);

        void Leave(int i)
        {
            var t = Out[i];
            if (camp != null && TravelerCamp.Has(t)) camp.Strike();
            var mate = FollowerOf(t);
            Unpair(t);
            Out.RemoveAt(i);
            Gone(t);
            // A pair leaves together.
            if (mate != null) { int j = Out.IndexOf(mate); if (j >= 0) Out.RemoveAt(j); Gone(mate); }
        }

        /// <summary>Horses for a race (RaceRivals): the pool's free ones, after any traveler who is out of sight and has
        /// no business with you has ridden off home. They stay the race's until they are switched off again.</summary>
        public List<TravelerHorse> Borrow()
        {
            var cam = Camera.main;
            Vector3 me = player != null ? player.transform.position : transform.position;
            for (int i = Out.Count - 1; i >= 0; i--)
            {
                if (i >= Out.Count || Out[i].horse == null) continue;
                Vector3 at = Out[i].horse.transform.position;
                float d = Flat(at - me).magnitude;
                var mate = PartnerOf(Out[i]);
                if (!Seen(cam, at, d) && !Busy(Out[i], Hour, d) && mate == null && !TravelerCamp.Has(Out[i])) Leave(i);
            }
            var free = new List<TravelerHorse>();
            foreach (var h in pool) if (h != null && !h.gameObject.activeSelf) free.Add(h);
            return free;
        }

        static void Gone(Traveler t)
        {
            if (t.horse != null)
            {
                t.horse.follow = null;
                t.horse.Unseat();
                t.horse.gameObject.SetActive(false);
            }
            TravelerTalk.Left(t);
        }

        bool Spawn(Vector3 me, Camera cam)
        {
            TravelerHorse free = null;
            foreach (var h in pool) if (h != null && !h.gameObject.activeSelf) { free = h; break; }
            if (free == null || roads.Count == 0) return false;
            for (int tries = 0; tries < 30; tries++)
            {
                // A spot on the roads, every metre of road as likely as any other.
                float pick = (float)rng.NextDouble() * totalLength;
                int r = 0;
                while (r < lengths.Count - 1 && pick > lengths[r]) { pick -= lengths[r]; r++; }
                var pts = roads[r];
                int seg = 0;
                float along = pick;
                while (seg < pts.Length - 2 && along > Vector2.Distance(pts[seg], pts[seg + 1])) { along -= Vector2.Distance(pts[seg], pts[seg + 1]); seg++; }
                Vector2 a = pts[seg], b = pts[seg + 1];
                float segLen = Mathf.Max(0.01f, Vector2.Distance(a, b));
                Vector2 p2 = Vector2.Lerp(a, b, Mathf.Clamp01(along / segLen));
                var p = new Vector3(p2.x, me.y, p2.y);
                float d = Flat(p - me).magnitude;
                if (d < NearMin || d > NearMax) continue;
                if (NearPlace(p, PlaceMargin) || !TravelerHorse.OnLand(p)) continue;
                p.y = TravelerHorse.Ground(p, me.y);
                if (p.y < 0.6f) continue;                                    // not on the beach or in the water
                if (Seen(cam, p + Vector3.up, d)) continue;
                bool crowded = false;
                foreach (var o in Out) if (o.horse != null && Flat(o.horse.transform.position - p).magnitude < 120f) crowded = true;
                if (crowded) continue;
                // Which way along the road: a coin toss.
                bool forward = rng.Next(2) == 0;
                var path = new List<Vector3>();
                if (forward) { path.Add(p); for (int i = seg + 1; i < pts.Length; i++) path.Add(new Vector3(pts[i].x, 0f, pts[i].y)); }
                else { path.Add(p); for (int i = seg; i >= 0; i--) path.Add(new Vector3(pts[i].x, 0f, pts[i].y)); }
                KeepRight(path);
                // Now and then someone you met on an earlier day rides this way again (TravelerMemory).
                var t = Traveler.Make(rng, free, TravelerMemory.PickReturning(rng, Day, OutNames()));
                // Very rarely they ride a horse you once sold, and say its name when you talk (Market.SoldHorses, B1776).
                var old = Market.SoldHorses.OnTheRoad(Day, free.breed, free.coatNames, out int oldCoat);
                if (old != null)
                {
                    t.coat = oldCoat;
                    t.about = ((t.about ?? "") + $" This horse is {old.name}. I'm told it was yours once.").Trim();
                    Debug.Log($"[Travelers] {t.name} rides {old.name}, a horse you sold");
                }
                free.gameObject.SetActive(true);
                free.Begin(path, t.coat, t.english);
                free.pace = t.pace;
                free.Seat(t.girl);
                t.Dress();
                Out.Add(t);
                Debug.Log($"[Travelers] {t.name} ({t.kind}{(t.returning ? ", met " + t.known.met + "x before" : "")}) rides out on road {r} at {p.x:0},{p.z:0}, {d:0} m away; {leftToday - 1} more today");
                // Now and then a companion rides along, when no one else is out and two may be near you.
                if (Out.Count == 1 && Mathf.Min(capToday, MaxOut) >= 2 && leftToday >= 2 && rng.Next(100) < PairChance)
                    Companion(t, path, cam, me);
                return true;
            }
            return false;
        }

        /// <summary>A second traveler on the same road, the same way, 3-5 m behind the first and 0.8-1.2 m toward the
        /// middle of the road (so both stay on it), matching the first one's pace.</summary>
        void Companion(Traveler lead, List<Vector3> path, Camera cam, Vector3 me)
        {
            if (path.Count < 2 || lead.horse == null) return;
            TravelerHorse free = null;
            foreach (var h in pool) if (h != null && h != lead.horse && !h.gameObject.activeSelf) { free = h; break; }
            if (free == null) return;
            Vector3 dir = path[1] - path[0];
            dir.y = 0f;
            if (dir.sqrMagnitude < 1e-4f) return;
            dir.Normalize();
            Vector3 right = new Vector3(dir.z, 0f, -dir.x);
            float back = 3f + (float)rng.NextDouble() * 2f;
            float side = -(0.8f + (float)rng.NextDouble() * 0.4f);              // the leader keeps right; this one rides nearer the middle
            Vector3 at = path[0] - dir * back + right * side;
            if (!TravelerHorse.OnLand(at)) return;
            at.y = TravelerHorse.Ground(at, path[0].y);
            float d = Flat(at - me).magnitude;
            if (at.y < 0.6f || Seen(cam, at + Vector3.up, d)) return;
            var start = new List<Vector3>(path);
            start[0] = at;
            var t = Traveler.Make(rng, free, TravelerMemory.PickReturning(rng, Day, OutNames()));
            for (int k = 0; k < 4 && t.name == lead.name; k++) t = Traveler.Make(rng, free);
            t.pace = lead.pace;
            free.gameObject.SetActive(true);
            free.Begin(start, t.coat, t.english);
            free.pace = t.pace;
            free.Seat(t.girl);
            t.Dress();
            free.followBack = back;
            free.followSide = side;
            free.follow = lead.horse;
            Out.Add(t);
            leaderOf[t] = lead;
            followerOf[lead] = t;
            leftToday--;
            Debug.Log($"[Travelers] {t.name} ({t.kind}) rides along with {lead.name}, {back:0.0} m behind, {-side:0.0} m to the side");
        }

        /// <summary>The names of the travelers out now (one who is out does not come back as a second rider).</summary>
        List<string> OutNames()
        {
            var names = new List<string>();
            foreach (var o in Out) if (o != null && !string.IsNullOrEmpty(o.name)) names.Add(o.name);
            return names;
        }

        /// <summary>Keeps to the right-hand side of the road, 1.6 m off its middle, so two travelers pass.</summary>
        static void KeepRight(List<Vector3> path)
        {
            if (path.Count < 2) return;
            var moved = new Vector3[path.Count];
            for (int i = 0; i < path.Count; i++)
            {
                Vector3 dir = i + 1 < path.Count ? path[i + 1] - path[i] : path[i] - path[i - 1];
                dir.y = 0f;
                if (dir.sqrMagnitude < 1e-4f) { moved[i] = path[i]; continue; }
                dir.Normalize();
                moved[i] = path[i] + new Vector3(dir.z, 0f, -dir.x) * 1.6f;
            }
            for (int i = 0; i < path.Count; i++) path[i] = moved[i];
        }

        /// <summary>A spot on the country roads, every meter of road as likely as any other: the road's points, the
        /// index of the point before the spot, and the spot itself (at your height; set it on the land yourself).</summary>
        internal bool RoadSpot(System.Random r, Vector3 me, out Vector2[] pts, out int seg, out Vector3 p)
        {
            pts = null; seg = 0; p = me;
            if (roads.Count == 0) return false;
            float pick = (float)r.NextDouble() * totalLength;
            int k = 0;
            while (k < lengths.Count - 1 && pick > lengths[k]) { pick -= lengths[k]; k++; }
            pts = roads[k];
            float along = pick;
            while (seg < pts.Length - 2 && along > Vector2.Distance(pts[seg], pts[seg + 1])) { along -= Vector2.Distance(pts[seg], pts[seg + 1]); seg++; }
            Vector2 a = pts[seg], b = pts[seg + 1];
            Vector2 p2 = Vector2.Lerp(a, b, Mathf.Clamp01(along / Mathf.Max(0.01f, Vector2.Distance(a, b))));
            p = new Vector3(p2.x, me.y, p2.y);
            return true;
        }

        /// <summary>Distance (flat, m) from a spot to the middle of the nearest country road.</summary>
        internal float RoadDistance(Vector3 p)
        {
            var q = new Vector2(p.x, p.z);
            float best = float.MaxValue;
            foreach (var pts in roads)
                for (int i = 0; i + 1 < pts.Length; i++)
                {
                    Vector2 a = pts[i], ab = pts[i + 1] - a;
                    float l = ab.sqrMagnitude;
                    float u = l > 1e-6f ? Mathf.Clamp01(Vector2.Dot(q - a, ab) / l) : 0f;
                    best = Mathf.Min(best, (a + ab * u - q).sqrMagnitude);
                }
            return best < float.MaxValue ? Mathf.Sqrt(best) : float.MaxValue;
        }

        /// <summary>True in or near a town, farm, venue or other place, or on your ranch.</summary>
        internal bool NearPlace(Vector3 p, float margin)
        {
            if (Flat(p).magnitude < RanchRadius + margin) return true;
            foreach (var z in zones.places)
            {
                float dx = p.x - z.x, dz = p.z - z.z, r = z.y + margin + 10f;     // x, z center; y radius
                if (dx * dx + dz * dz < r * r) return true;
            }
            return false;
        }

        internal static bool Seen(Camera cam, Vector3 p, float distance)
        {
            if (cam == null) return distance < 200f;
            if (distance > 380f) return false;                      // too small to notice coming or going
            Vector3 v = cam.WorldToViewportPoint(p + Vector3.up * 1.2f);
            return v.z > 0f && v.x > -0.15f && v.x < 1.15f && v.y > -0.15f && v.y < 1.15f;
        }

        static Vector3 Flat(Vector3 v) { v.y = 0f; return v; }
    }
}
