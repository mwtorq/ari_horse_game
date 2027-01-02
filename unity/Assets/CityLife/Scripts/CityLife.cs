using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace CityLife
{
    /// <summary>
    /// Life on the city streets (B1050-B1053, user Dec 24 2026: "city needs activity! Too desolate. cars, people,
    /// horses, etc."). One manager for the whole city grid: cars drive the streets on the right, take turns at every
    /// crossing (each crossing has its own light cycle) and stop for anyone in their way; walkers go round the blocks
    /// on the sidewalks and cross at the corners when no car is close; and riders on horseback walk the streets near
    /// the curb, using the travelers' horses that are not out on the country roads.
    ///
    /// Everything comes from small pools built with the scene (CityLifeBuild): only the blocks around the player are
    /// filled, people and cars come and go out of view, and how many are out follows the clock (busiest at lunch and
    /// after work, a few at night). Phones and tablets with little memory get smaller pools. The street map (crossings,
    /// drivable streets, sidewalk corners) is measured in the editor and stored here.
    /// </summary>
    public class CityLife : MonoBehaviour
    {
        // ------------------------------------------------------------------ street map (CityLifeBuild)
        public Vector2 center;
        public float cell = 74f;
        [Tooltip("Asphalt top and sidewalk (paving) top, world y.")]
        public float roadY, walkY;
        [Tooltip("City area: x >= min.x, z >= min.y and x + z >= diagonal.")]
        public Vector2 min = new Vector2(2480f, 2430f);
        public float diagonal = 5850f;
        [Tooltip("Crossings, grid steps from the city center: world = center + (i + 0.5, j + 0.5) * cell.")]
        public Vector2Int[] nodes = new Vector2Int[0];
        [Tooltip("Drivable street pieces between neighboring crossings (indices into nodes).")]
        public int[] segA = new int[0], segB = new int[0];
        [Tooltip("Sidewalk corner points (world x, z) and the way into their block (unit x, z).")]
        public Vector2[] corners = new Vector2[0], cornerIn = new Vector2[0];
        /// <summary>Bus stops (B1059): where each shelter meets the curb, and the way buses at it face.</summary>
        [Tooltip("The inside of the bus you ride in (B1672), one for all buses.")]
        public BusInside busInside;
        public Vector2[] busStops = new Vector2[0], busStopDir = new Vector2[0];
        [Tooltip("Sidewalk pieces between corners: along a block side, or across a street.")]
        public int[] walkA = new int[0], walkB = new int[0];
        public bool[] walkCross = new bool[0];
        [Tooltip("Sidewalk pieces whose open middle is clear of furniture from end to end: walkers use it (B2198).")]
        public bool[] walkWide = new bool[0];
        [Tooltip("Narrow sidewalk pieces: how far from the middle of the street the wall beside them stands, in meters; 0 where there is room (B2368).")]
        public float[] walkWall = new float[0];

        public CityCar[] cars = new CityCar[0];
        public CityWalker[] walkers = new CityWalker[0];
        /// <summary>People on bicycles, by day and in dry weather (B2392). As many walkers fewer are out, so the street is no heavier to draw.</summary>
        public CityCar[] bikes = new CityCar[0];

        // ------------------------------------------------------------------ rules
        /// <summary>Cars keep this far right of the street's center line; riders a little nearer the curb, between the
        /// moving cars (mirrors at 3.43 m) and the parked ones (from 4.74 m, B2065; riders were at 4.5 m before).</summary>
        public const float LaneOff = 2.4f, RideOff = 4.1f;
        /// <summary>A bus at its stop: its right side 28 cm off the curb, which is 7 m from the street's middle (B2181).</summary>
        public const float BusOff = 5.45f;
        /// <summary>Cars stop this far back from a crossing's center (behind the walkers' crossing).</summary>
        public const float StopBack = 11f;
        /// <summary>Light cycle at every crossing (s): east-west green, all red, north-south green, all red.</summary>
        public const float Cycle = 30f, GreenTime = 12f, RedTime = 3f;
        /// <summary>The traffic signals (B2056) show amber for the last AmberTime of each green, and the walk heads show
        /// the walking person for the first WalkTime of the green beside them (walkers start only while it shows).</summary>
        public const float AmberTime = 3f, WalkTime = 5f;
        /// <summary>The real cars come out up to CarFar off and go in past CarGone; from CarFar on CityLife/FarTraffic draws the traffic (B2514).
        /// They reached 240 m before: the same cars now make the streets near you fuller.</summary>
        public const float CarNear = 70f, CarFar = 200f, CarGone = 220f, CarAway = 150f;
        /// <summary>Walkers come out on the streets you can look along: 66 to 100 m ahead, or 30 to 50 m off where you don't look.
        /// They go in past WalkGone when out of your sight, and past WalkAway behind the buildings. The same crowd was spread over
        /// every block within 110 m, so most of it walked where no one could see it (B2168).</summary>
        public const float WalkNear = 30f, WalkFar = 100f, WalkSeen = 66f, WalkSide = 50f, WalkGone = 62f, WalkAway = 50f, WalkMost = 135f;
        /// <summary>Those at your back go in past WalkBehind, and new ones come out there only while fewer than FewBehind are left; four
        /// in five who come out are on their way toward you. About half the crowd used to walk behind you (B2501): about
        /// twice as many of the same people are now within 60 m and in view.</summary>
        public const float WalkBehind = 42f, WalkToward = 0.8f;
        public const int FewBehind = 6;
        public const float RideNear = 80f, RideFar = 200f, RideGone = 270f;
        public const int MaxRiders = 2;
        public const float RideFrom = 7f, RideUntil = 19.5f;

        public static CityLife Instance { get; private set; }

        /// <summary>Something cars must not drive into: a person, a horse, a car or the player.</summary>
        public struct Obstacle { public Vector3 pos; public float r; public Object who; }
        public readonly List<Obstacle> Obstacles = new List<Obstacle>();

        List<int>[] carAdj, walkAdj;
        float[] nodeOffset;
        Dictionary<Vector2Int, int> nodeAt;
        static readonly int SignalTimeId = Shader.PropertyToID("_CitySignalTime"), FarCrowdId = Shader.PropertyToID("_CityFarCrowd"), FarTrafficId = Shader.PropertyToID("_CityTraffic");
        RanchPlayer player;
        Travelers.TravelerRoads travelers;
        readonly List<RanchHorse> horses = new List<RanchHorse>();
        readonly List<Travelers.TravelerHorse> riders = new List<Travelers.TravelerHorse>();
        readonly List<Travelers.Traveler> riderPeople = new List<Travelers.Traveler>();
        /// <summary>The city's mounted police officer, when one is out (one at a time, about one city rider in four).</summary>
        Travelers.TravelerHorse officer;
        static System.Collections.IList visitors;
        static bool visitorsLooked;

        /// <summary>The travelers' list of riders met off the country roads (TravelerTalk.Visitors): a city rider in it
        /// gets the Talk button, buying, selling, news and errands like a road traveler (B1058). Found by name, so the
        /// city still builds while that list is new.</summary>
        static System.Collections.IList Visitors
        {
            get
            {
                if (!visitorsLooked)
                {
                    visitorsLooked = true;
                    var f = typeof(Travelers.TravelerTalk).GetField("Visitors", System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.Static);
                    visitors = f != null ? f.GetValue(null) as System.Collections.IList : null;
                    if (visitors == null) Debug.Log("[CityLife] no TravelerTalk.Visitors yet: city riders can't be talked to");
                }
                return visitors;
            }
        }
        readonly System.Random rng = new System.Random();
        float tickAt, horsesAt;
        int carCap, walkerCap, bikeCap;
        bool inCity;

        void Awake()
        {
            Instance = this;
            Map();
            // Devices with 3 GB or less (the 9th gen iPad) get smaller pools.
            bool low = SystemInfo.systemMemorySize > 0 && SystemInfo.systemMemorySize <= 3200;
            lowMemory = low;
            carCap = Mathf.Min(cars.Length, low ? 10 : 17);   // 14 cars and 3 buses (2 buses in the first 10)
            walkerCap = Mathf.Min(walkers.Length, low ? 22 : 32);   // a quarter of them children (B1416)
            if (GetComponent<BusRide>() == null) gameObject.AddComponent<BusRide>();       // riding the bus (B1547)
            foreach (var c in cars) if (c != null) { c.life = this; c.gameObject.SetActive(false); }
            bikeCap = Mathf.Min(bikes.Length, low ? 2 : 3);
            foreach (var b in bikes) if (b != null) { b.life = this; b.gameObject.SetActive(false); }
            foreach (var w in walkers) if (w != null) { w.life = this; w.gameObject.SetActive(false); }
        }

        /// <summary>Which streets and sidewalks meet where (built once; also in the editor for the stills).</summary>
        void Map()
        {
            if (carAdj != null) return;
            int n = nodes.Length;
            carAdj = new List<int>[n];
            for (int i = 0; i < n; i++) carAdj[i] = new List<int>();
            for (int s = 0; s < segA.Length; s++) { carAdj[segA[s]].Add(s); carAdj[segB[s]].Add(s); }
            walkAdj = new List<int>[corners.Length];
            for (int i = 0; i < corners.Length; i++) walkAdj[i] = new List<int>();
            for (int e = 0; e < walkA.Length; e++) { walkAdj[walkA[e]].Add(e); walkAdj[walkB[e]].Add(e); }
            nodeOffset = new float[n];
            for (int i = 0; i < n; i++) nodeOffset[i] = Mathf.Repeat(nodes[i].x * 7.3f + nodes[i].y * 11.9f, Cycle);
            nodeAt = new Dictionary<Vector2Int, int>();
            for (int i = 0; i < n; i++) nodeAt[nodes[i]] = i;
        }

        /// <summary>Where this crossing is in its light cycle at time 0 (s); the traffic signals' lamps (B2056) carry it.</summary>
        public float Phase(int node) { Map(); return nodeOffset[node]; }

        /// <summary>True while people crossing from <paramref name="a"/> to <paramref name="b"/> may start (B2056): the walk
        /// head beside them shows the walking person, in the first part of the green for traffic going their way. A
        /// crossing away from any signalled corner is always open.</summary>
        public bool WalkOn(Vector3 a, Vector3 b)
        {
            Map();
            Vector3 m = (a + b) * 0.5f;
            var g = new Vector2Int(Mathf.RoundToInt((m.x - center.x) / cell - 0.5f), Mathf.RoundToInt((m.z - center.y) / cell - 0.5f));
            if (!nodeAt.TryGetValue(g, out int node) || carAdj[node].Count < 2) return true;
            float t = Mathf.Repeat(Time.time + nodeOffset[node], Cycle);
            if (Mathf.Abs(b.x - a.x) < Mathf.Abs(b.z - a.z)) t -= Cycle * 0.5f;
            return t >= 0f && t < WalkTime - 0.5f;
        }

        void OnDestroy() { if (Instance == this) Instance = null; }

        void Start()
        {
            player = FindFirstObjectByType<RanchPlayer>();
            travelers = FindFirstObjectByType<Travelers.TravelerRoads>(FindObjectsInactive.Include);
            Debug.Log($"[CityLife] {nodes.Length} crossings, {segA.Length} streets, {corners.Length} sidewalk corners, {walkA.Length} sidewalk pieces; pools: {cars.Length} cars, {walkers.Length} walkers");
        }

        // ------------------------------------------------------------------ map helpers

        public Vector3 NodePos(int n) => new Vector3(center.x + (nodes[n].x + 0.5f) * cell, roadY, center.y + (nodes[n].y + 0.5f) * cell);
        /// <summary>Which curb ramps each crossing has (B2172), a bit each: see <see cref="Ramp"/>. Found by CityLifeBuild.CurbRamps.</summary>
        public byte[] ramps = new byte[0];

        /// <summary>The curb ramp a point lies on, by the crossing nearest to it: which one of its eight (-1 for none), how
        /// far in from the curb's face (0 to 1.5 m) and how far into its sloped side (1 on the ramp itself). The sizes are
        /// those of _sidewalk_edge in Tools/world/build_town_art.py.</summary>
        public static int Ramp(Vector3 fromCrossing, out float inward, out float full)
        {
            float x = Mathf.Abs(fromCrossing.x), z = Mathf.Abs(fromCrossing.z);
            bool side = x > z;
            float along = side ? x : z;
            inward = (side ? z : x) - 7f;
            full = Mathf.Clamp01(Mathf.Min(along - 8.6f, 10f - along) / 0.2f);
            if (full <= 0f || inward < 0f || inward > 1.5f) return -1;
            return (fromCrossing.x > 0f ? 1 : 0) + (fromCrossing.z > 0f ? 2 : 0) + (side ? 4 : 0);
        }

        /// <summary>How far under the sidewalk's paving the ground is here: more than 0 only on a curb ramp.</summary>
        public float RampDip(Vector3 p)
        {
            if (ramps.Length == 0 || cell < 1f) return 0f;
            Map();
            var at = new Vector2Int(Mathf.RoundToInt((p.x - center.x) / cell - 0.5f), Mathf.RoundToInt((p.z - center.y) / cell - 0.5f));
            if (!nodeAt.TryGetValue(at, out int n) || n >= ramps.Length) return 0f;
            int ramp = Ramp(p - NodePos(n), out float inward, out float full);
            return ramp < 0 || (ramps[n] & (1 << ramp)) == 0 ? 0f : (walkY - roadY) * (1f - inward / 1.5f) * full;
        }

        /// <summary>People walk this far from the street's middle (B2198), past the trees and benches: toward the curb with the
        /// street on their right, toward the shops with the shops on their right.</summary>
        public const float WalkOuter = 10.9f, WalkInner = 11.8f;

        /// <summary>The crossing of the street grid nearest to p, whether or not cars use it.</summary>
        Vector3 Grid(Vector3 p) => new Vector3(center.x + (Mathf.Round((p.x - center.x) / cell - 0.5f) + 0.5f) * cell, walkY, center.y + (Mathf.Round((p.z - center.y) / cell - 0.5f) + 0.5f) * cell);

        /// <summary>The line down the sidewalk from corner c0 to c1 for someone walking that way, keeping right (B2198).</summary>
        public void SidewalkLine(int c0, int c1, out Vector3 a, out Vector3 b)
        {
            Map();
            a = CornerPos(c0); b = CornerPos(c1);
            Vector3 d = Flat(b - a).normalized;
            bool shops = ShopsOnRight(c0, c1);
            bool wide = false;
            foreach (int e in walkAdj[c0]) if (!walkCross[e] && OtherCorner(e, c0) == c1) { wide = e < walkWide.Length && walkWide[e]; break; }
            if (wide)
            {
                float off = shops ? WalkInner : WalkOuter;
                Vector3 g0 = Grid(a), g1 = Grid(b);
                a = g0 + new Vector3(a.x > g0.x ? off : -off, 0f, a.z > g0.z ? off : -off);
                b = g1 + new Vector3(b.x > g1.x ? off : -off, 0f, b.z > g1.z ? off : -off);
                return;
            }
            float inset = shops ? 0.95f : -0.15f;                           // the old line by the curb, two abreast
            a += new Vector3(cornerIn[c0].x, 0f, cornerIn[c0].y) * inset;
            b += new Vector3(cornerIn[c1].x, 0f, cornerIn[c1].y) * inset;
            float wall = WallBeside(c0, c1);
            if (wall <= 0f) return;
            // Shops right up to the walk (B2368): that line ran through their piers. Both lines fit between the wall and the curb.
            float near = Mathf.Min(8.27f, wall - 0.3f), keep = shops ? near : Mathf.Max(7.25f, Mathf.Min(7.49f, near - 0.5f));
            bool alongX = Mathf.Abs(d.x) > Mathf.Abs(d.z);
            a = FromStreet(a, alongX, keep, keep); b = FromStreet(b, alongX, keep, keep);
        }

        /// <summary>Whether the block is on the right of someone walking from corner c0 to c1.</summary>
        public bool ShopsOnRight(int c0, int c1)
        {
            Vector3 d = CornerPos(c1) - CornerPos(c0);
            Vector2 into = cornerIn[c0] + cornerIn[c1];
            return into.x * d.z - into.y * d.x > 0f;
        }

        /// <summary>How far from the street's middle the wall beside this narrow sidewalk piece stands (B2368); 0 where there is room.</summary>
        public float WallBeside(int c0, int c1)
        {
            Map();
            foreach (int e in walkAdj[c0]) if (!walkCross[e] && OtherCorner(e, c0) == c1) return e < walkWall.Length ? walkWall[e] : 0f;
            return 0f;
        }

        /// <summary>p moved across the sidewalk until it is between least and most meters from the middle of the street beside it.</summary>
        Vector3 FromStreet(Vector3 p, bool alongX, float least, float most)
        {
            Vector3 g = Grid(p);
            float off = alongX ? p.z - g.z : p.x - g.x, to = Mathf.Sign(off) * Mathf.Clamp(Mathf.Abs(off), least, most);
            if (alongX) p.z = g.z + to; else p.x = g.x + to;
            return p;
        }

        /// <summary>Someone who steps aside on a narrow sidewalk stays out of the wall and on the curb (B2368).</summary>
        public Vector3 OffTheWall(int c0, int c1, Vector3 p)
        {
            float wall = WallBeside(c0, c1);
            if (wall <= 0f) return p;
            Vector3 d = CornerPos(c1) - CornerPos(c0);
            return FromStreet(p, Mathf.Abs(d.x) > Mathf.Abs(d.z), 7.2f, Mathf.Max(7.2f, wall - 0.27f));
        }

        /// <summary>Straight over the crosswalk from corner c0 to c1, <paramref name="across"/> m from the middle of the street
        /// beside it and starting <paramref name="back"/> m from the middle of the street it crosses (the curb is at 7 m).</summary>
        public bool CrossingLine(int c0, int c1, float across, float back, out Vector3 a, out Vector3 b)
        {
            a = CornerPos(c0); b = CornerPos(c1);
            Vector3 g = Grid(a), u = a - g, d = b - a;
            if ((Grid(b) - g).sqrMagnitude > 1f || Mathf.Abs(u.x) < 5f || Mathf.Abs(u.z) < 5f) return false;
            bool alongX = Mathf.Abs(d.x) > Mathf.Abs(d.z);
            float way = Mathf.Sign(alongX ? d.x : d.z), side = Mathf.Sign(alongX ? u.z : u.x) * across;
            a = g + (alongX ? new Vector3(-way * back, 0f, side) : new Vector3(side, 0f, -way * back));
            b = g + (alongX ? new Vector3(way * 7.7f, 0f, side) : new Vector3(side, 0f, way * 7.7f));
            return true;
        }

        /// <summary>Between the curbs of the street someone crosses in the direction <paramref name="way"/>.</summary>
        public bool OnRoad(Vector3 p, Vector3 way)
        {
            Vector3 u = p - Grid(p);
            return Mathf.Abs(Mathf.Abs(way.x) > Mathf.Abs(way.z) ? u.x : u.z) < 7.28f;
        }

        public Vector3 CornerPos(int c) => new Vector3(corners[c].x, walkY, corners[c].y);
        public int Other(int seg, int node) => segA[seg] == node ? segB[seg] : segA[seg];
        public int OtherCorner(int e, int c) => walkA[e] == c ? walkB[e] : walkA[e];
        public List<int> Streets(int node) { Map(); return carAdj[node]; }
        public List<int> Walks(int corner) => walkAdj[corner];

        public bool InCity(Vector3 p) => p.x >= min.x && p.z >= min.y && p.x + p.z >= diagonal;

        /// <summary>True while traffic going along <paramref name="dir"/> may enter this crossing.</summary>
        public bool Green(int node, Vector3 dir)
        {
            Map();
            float t = Mathf.Repeat(Time.time + nodeOffset[node], Cycle);
            bool alongX = Mathf.Abs(dir.x) > Mathf.Abs(dir.z);
            float half = Cycle * 0.5f;
            if (!alongX) t -= half;
            return t >= 0f && t < GreenTime;
        }

        /// <summary>The crossing a car turns into next, coming from <paramref name="from"/>: mostly straight on,
        /// sometimes right or left, back only at a dead end.</summary>
        public int NextNode(int from, int at)
        {
            Map();
            var list = carAdj[at];
            if (list.Count == 0) return from;
            Vector3 inDir = (NodePos(at) - NodePos(from)).normalized;
            int best = -1; float bestScore = -1f;
            foreach (int s in list)
            {
                int o = Other(s, at);
                if (o == from && list.Count > 1) continue;
                Vector3 d = (NodePos(o) - NodePos(at)).normalized;
                float dot = Vector3.Dot(inDir, d);
                float weight = dot > 0.5f ? 0.6f : dot < -0.5f ? 0.02f : 0.22f;
                // Traffic turns into the street you are on more often than out of it, so the few cars there are pass you (B2168).
                if (SameStreet(NodePos(at), here) && SameStreet(NodePos(o), here)) weight *= Flat(NodePos(o) - here).sqrMagnitude < Flat(NodePos(at) - here).sqrMagnitude ? 3f : 1.5f;
                float score = weight * (float)rng.NextDouble() + weight * 0.25f;
                if (score > bestScore) { bestScore = score; best = o; }
            }
            return best < 0 ? from : best;
        }

        public int NextCorner(int from, int at, out bool cross)
        {
            Map();
            cross = false;
            var list = walkAdj[at];
            if (list.Count == 0) return from;
            int pick = -1; float bestScore = -1f;
            foreach (int e in list)
            {
                int o = OtherCorner(e, at);
                if (o == from && list.Count > 1) continue;
                float score = (float)rng.NextDouble() * (walkCross[e] ? 0.55f : 1f);
                if (score > bestScore) { bestScore = score; pick = e; }
            }
            if (pick < 0) return from;
            cross = walkCross[pick];
            return OtherCorner(pick, at);
        }

        /// <summary>A moving car within <paramref name="reach"/> of the line a to b.</summary>
        public bool CarClose(Vector3 a, Vector3 b, float reach) => Close(cars, a, b, reach) || Close(bikes, a, b, reach);

        static bool Close(CityCar[] some, Vector3 a, Vector3 b, float reach)
        {
            foreach (var c in some)
            {
                if (c == null || !c.gameObject.activeSelf) continue;
                Vector3 p = c.transform.position;
                // A car standing at its red light is no danger: walkers cross in front of it.
                if (Flat(Closest(a, b, p) - p).magnitude < reach && c.Speed > 0.5f) return true;
            }
            return false;
        }

        public static Vector3 Closest(Vector3 a, Vector3 b, Vector3 p)
        {
            Vector3 ab = b - a;
            float t = Mathf.Clamp01(Vector3.Dot(p - a, ab) / Mathf.Max(1e-4f, ab.sqrMagnitude));
            return a + ab * t;
        }

        public static Vector3 Flat(Vector3 v) { v.y = 0f; return v; }

        /// <summary>How far this spot is among the city's buildings: 0 out in the country, 1 from two blocks' edge inward (B2132).</summary>
        public float Within(Vector3 p)
        {
            float deep = Mathf.Min(Mathf.Min(p.x - min.x, p.z - min.y), (p.x + p.z - diagonal) * 0.7071f);
            return Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(-40f, 60f, deep));
        }

        /// <summary>How much of the day's street fill a spot gets (B2132): all of it between buildings, none on an open lawn,
        /// where the sky already lights the shade. It brings a stronger sun with it since B2302, and with under half of it the
        /// park's grass glared yellow-green (B2412). Felt out with eight level rays 12 m up.</summary>
        public float DayFill(Vector3 p)
        {
            float w = Within(p);
            if (w <= 0f) return 0f;
            int walls = 0;
            Vector3 from = new Vector3(p.x, Mathf.Max(p.y, walkY + 12f), p.z);
            for (int k = 0; k < 8; k++)
                if (Physics.Raycast(from, Quaternion.Euler(0f, k * 45f + 11f, 0f) * Vector3.forward, 48f, ~(1 << 2), QueryTriggerInteraction.Ignore)) walls++;
            return w * Mathf.InverseLerp(0f, 3f, walls);
        }

        /// <summary>How far along a lane (from <paramref name="start"/>, heading <paramref name="dir"/>) a bus should
        /// stop for a shelter beside it, or -1 for none on this street.</summary>
        /// <summary>The bus stop within <paramref name="reach"/> of p (on the sidewalk beside it), or -1.</summary>
        public int StopNear(Vector3 p, float reach)
        {
            float r2 = reach * reach;
            for (int i = 0; i < busStops.Length; i++)
            {
                float dx = busStops[i].x - p.x, dz = busStops[i].y - p.z;
                if (dx * dx + dz * dz < r2) return i;
            }
            return -1;
        }

        /// <summary>The bus stop on the street from crossing a to b, for buses driving that way, and how far past a's
        /// stop line the bus halts for it; -1 for none (B1547).</summary>
        public int StopOn(int a, int b, out float along)
        {
            Vector3 pa = NodePos(a), pb = NodePos(b), d = Flat(pb - pa).normalized;
            along = BusStopAlong(pa + d * StopBack + new Vector3(d.z, 0f, -d.x) * LaneOff, d, Vector3.Distance(pa, pb) - 2f * StopBack, out int stop);
            return stop;
        }

        public float BusStopAlong(Vector3 start, Vector3 dir, float len) => BusStopAlong(start, dir, len, out _);

        float BusStopAlong(Vector3 start, Vector3 dir, float len, out int stop)
        {
            stop = -1;
            for (int i = 0; i < busStops.Length; i++)
            {
                if (Vector2.Dot(busStopDir[i], new Vector2(dir.x, dir.z)) < 0.9f) continue;
                Vector3 v = new Vector3(busStops[i].x - start.x, 0f, busStops[i].y - start.z);
                float along = Vector3.Dot(v, dir);
                float side = Vector3.Dot(v, new Vector3(dir.z, 0f, -dir.x));
                if (along < 8f || along > len - 2f || side < 2f || side > 9f) continue;
                stop = i;
                return along - 3f;                                          // the doors either side of the shelter
            }
            return -1f;
        }

        public static bool Seen(Camera cam, Vector3 p, float far = 160f)
        {
            if (cam == null) return false;
            Vector3 v = cam.WorldToViewportPoint(p);
            return v.z > 0f && v.z < far && v.x > -0.1f && v.x < 1.1f && v.y > -0.1f && v.y < 1.1f;
        }

        /// <summary>You are on your horse.</summary>
        public bool OnHorse => player != null && player.Riding;

        public Vector3 PlayerPos
        {
            get
            {
                if (player == null) return Camera.main != null ? Camera.main.transform.position : Vector3.zero;
                return player.Riding && player.Mount != null ? player.Mount.transform.position : player.transform.position;
            }
        }

        // ------------------------------------------------------------------ how busy

        float Hour => RanchClock.Instance != null ? RanchClock.Instance.hour : 12f;

        /// <summary>Share of the pool out on the streets at an hour: a city is never quite empty.</summary>
        public static float Busy(float h, bool cars)
        {
            var s = World.WorldCrowd.Share(Mathf.Repeat(h, 24f));
            float day = Mathf.Lerp(s.x, s.y, 0.6f);
            // A city's evening goes on after the towns have gone home (B2520): still thinner by the hour, but at 10 PM only eight people
            // and six cars were out. From 6 PM it falls evenly to what the night has always had.
            float late = Mathf.Repeat(h - 18f, 24f);
            float evening = late > 9f ? 0f : cars ? Mathf.Lerp(0.80f, 0.35f, late / 9f) : Mathf.Lerp(0.65f, 0.2f, late / 9f);
            return Mathf.Clamp01(Mathf.Max(evening, cars ? 0.35f + day * 0.65f : 0.2f + day * 0.8f));
        }

        // ------------------------------------------------------------------ rain (B2503)

        /// <summary>It rains now, in the city as everywhere: a spring shower (Rider.SeasonFall), not snow.</summary>
        public static bool Raining { get; private set; }

        /// <summary>For the stills too, which run no clock.</summary>
        public void SetRain(bool rain)
        {
            Raining = rain;
            Soak(rain ? 1f : 0f);
        }

        /// <summary>The film of water over the streets (B2504, CityLife/WetStreet), off while they are dry.</summary>
        public GameObject wetStreets;
        /// <summary>How far off the film ends on a 3 GB device, in meters: it covers much of the screen.</summary>
        const float WetReach = 60f;
        float wet = -1f, wetAt;
        MeshRenderer[] wetParts;
        static readonly int WetId = Shader.PropertyToID("_CityWet");

        void Soak(float how)
        {
            wet = how;
            Shader.SetGlobalVector(WetId, new Vector4(wet, Raining ? 1f : 0f, lowMemory ? WetReach : 0f, 0f));
            if (wetStreets == null) return;
            if (wetStreets.activeSelf != wet > 0.01f) wetStreets.SetActive(wet > 0.01f);
            if (!lowMemory || wet <= 0.01f || viewer == null) return;
            // On a 3 GB device only the squares the film reaches into are drawn.
            wetParts ??= wetStreets.GetComponentsInChildren<MeshRenderer>(true);
            Vector3 eye = viewer.transform.position;
            foreach (var part in wetParts) if (part != null) part.enabled = part.bounds.SqrDistance(eye) < (WetReach + 20f) * (WetReach + 20f);
        }

        /// <summary>A shower wets the streets in half a minute; they dry in about three. Whoever arrives in the rain finds them wet.</summary>
        void TendWet()
        {
            float gone = Time.time - wetAt;
            wetAt = Time.time;
            if (wet < 0f || gone > 60f) Soak(Raining ? 1f : 0f);
            else Soak(Mathf.MoveTowards(wet, Raining ? 1f : 0f, gone / (Raining ? 30f : 180f)));
        }

        static bool RainNow()
        {
            var c = RanchClock.Instance;
            return c != null && Rider.Seasons.Now == Rider.Seasons.Season.Spring && RanchClock.Overcast > 0.15f
                && Rider.SeasonFall.RainToday(c.day) * Rider.SeasonFall.Shower(c.day, c.hour) > 0.06f;
        }

        // ------------------------------------------------------------------ the loop

        Camera viewer; float fillWant, fillAt; Vector3 fillFrom;
        void OnDisable() { RanchClock.StreetDay = 0f; Raining = false; Soak(0f); wet = -1f; }
        void Update() { long t0 = DeviceFit.ScriptClock.Start(); try { TimedUpdate(); } finally { DeviceFit.ScriptClock.Stop(DeviceFit.ScriptClock.CityTraffic, t0); } }      // B2042
        void TimedUpdate()
        {
            // The signals' lamps change with the same clock as the lights the cars obey (B2056).
            Shader.SetGlobalFloat(SignalTimeId, Time.time);
            // The day's fill light in the streets, by where the camera is: it goes along on the bus (B2132).
            if (viewer == null) viewer = Camera.main;
            if (viewer == null || !viewer.isActiveAndEnabled) { fillWant = 0f; RanchClock.StreetDay = 0f; }
            else
            {
                if (Time.time >= fillAt)
                {
                    fillAt = Time.time + 0.5f;
                    Vector3 eye = viewer.transform.position;
                    fillWant = DayFill(eye);
                    if (Flat(eye - fillFrom).sqrMagnitude > 900f) RanchClock.StreetDay = fillWant;      // you arrived from somewhere else
                    fillFrom = eye;
                }
                RanchClock.StreetDay = Mathf.MoveTowards(RanchClock.StreetDay, fillWant, Time.deltaTime * 0.35f);      // as an eye gets used to it
            }
            // Who cars must not drive into, every frame (a few dozen at most).
            Obstacles.Clear();
            if (!inCity && Time.time < tickAt) return;
            Vector3 me = here = PlayerPos;
            var cart = Jobs.HorseCart.Find();
            if (cart != null && cart.gameObject.activeSelf) Obstacles.Add(new Obstacle { pos = cart.transform.position, r = 1f, who = cart });      // cars wait for your cart too (B1812)
            if (player != null && !BusRide.Riding) Obstacles.Add(new Obstacle { pos = me, r = player.Riding ? 0.6f : 0.4f, who = player });
            foreach (var v in Vehicles.VehicleDrive.All)
                if (v != null && v.isActiveAndEnabled && Flat(v.transform.position - me).sqrMagnitude < 90000f)
                    Obstacles.Add(new Obstacle { pos = v.transform.position, r = 1.2f, who = v });
            foreach (var h in horses)
                if (h != null && h.isActiveAndEnabled && (player == null || h != player.Mount))
                    Obstacles.Add(new Obstacle { pos = h.transform.position, r = 0.6f, who = h });
            if (travelers != null)
                foreach (var th in travelers.pool)
                    if (th != null && th.gameObject.activeInHierarchy)
                        Obstacles.Add(new Obstacle { pos = th.transform.position + th.transform.forward * 0.4f, r = 0.65f, who = th });
            foreach (var w in walkers)
                if (w != null && w.gameObject.activeSelf) Obstacles.Add(new Obstacle { pos = w.transform.position, r = 0.4f, who = w });
            foreach (var c in cars)
                if (c != null && c.gameObject.activeSelf) Obstacles.Add(new Obstacle { pos = c.transform.position, r = c.halfWidth, who = c });
            int riding = 0;
            foreach (var b in bikes)
                if (b != null && b.gameObject.activeSelf) { riding++; Obstacles.Add(new Obstacle { pos = b.transform.position, r = b.halfWidth, who = b }); }

            if (Time.time < tickAt) return;
            tickAt = Time.time + 0.5f;
            bool was = inCity;
            inCity = InCity(me) || NearCity(me, 150f);
            if (!inCity)
            {
                if (was) ClearAll();
                return;
            }
            if (Time.time >= horsesAt)
            {
                horsesAt = Time.time + 6f;
                horses.Clear();
                foreach (var h in FindObjectsByType<RanchHorse>(FindObjectsSortMode.None))
                    if (Flat(h.transform.position - me).sqrMagnitude < 250f * 250f) horses.Add(h);
            }
            var cam = Camera.main;
            float hour = Hour;
            Tend<CityCar>(cars, carCap, Busy(hour, true), CarGone, cam, me, SpawnCar);
            Raining = RainNow();
            TendWet();
            bool cycling = hour >= 7f && hour < 19f && RanchClock.Overcast < 0.6f;
            Tend<CityCar>(bikes, bikeCap, cycling ? 1f : 0f, CarGone, cam, me, SpawnCar);
            Tend<CityWalker>(walkers, walkerCap, Mathf.Max(0f, Busy(hour, false) * WalkerShare - riding / Mathf.Max(1f, walkerCap)), WalkGone, cam, me, SpawnWalker);
            // The people in the far streets (B2196, CityLife/FarWalkers): as many of them out as the hour has here. 1 is nobody, 2 everybody.
            Shader.SetGlobalFloat(FarCrowdId, 1f + Mathf.Clamp01(Busy(hour, false)));
            Shader.SetGlobalFloat(FarTrafficId, 1f + Mathf.Clamp01(Busy(hour, true)));           // and the cars there (B2514, CityLife/FarTraffic)
            TendRiders(cam, me, hour);
            bool dark = hour >= 18.5f || hour < 6.5f;
            if ((dark ? 1 : 0) != glowState)
            {
                glowState = dark ? 1 : 0;
                foreach (var g in nightGlows) if (g != null) g.SetActive(dark);
            }
        }

        bool lowMemory;

        /// <summary>The pools of light under the bus shelters' roof lamps (B2045), on from 6:30 PM to 6:30 AM.</summary>
        public GameObject[] nightGlows = new GameObject[0];
        int glowState = -1;

        /// <summary>On a small device fewer people are on the sidewalks while a tour group rides with you (B1813), so the
        /// street is no heavier to draw: two walkers fewer for each tourist.</summary>
        float WalkerShare => lowMemory && walkerCap > 0 ? Mathf.Max(0.5f, 1f - 2f * Jobs.JobTourists.Count / walkerCap) : 1f;

        bool NearCity(Vector3 p, float m) => p.x >= min.x - m && p.z >= min.y - m && p.x + p.z >= diagonal - m;

        void ClearAll()
        {
            foreach (var c in cars) if (c != null) c.gameObject.SetActive(false);
            foreach (var b in bikes) if (b != null) b.gameObject.SetActive(false);
            foreach (var w in walkers) if (w != null) w.gameObject.SetActive(false);
            for (int i = riders.Count - 1; i >= 0; i--) Release(i);
            Soak(0f);
            wet = -1f;                          // as wet as the weather then, when you come back
        }

        void Tend<T>(T[] pool, int cap, float share, float gone, Camera cam, Vector3 me, System.Func<T, Vector3, Camera, bool> spawn) where T : Component
        {
            int want = Mathf.RoundToInt(cap * share), out_ = 0;
            for (int i = 0; i < pool.Length; i++)
            {
                var c = pool[i];
                if (c == null || !c.gameObject.activeSelf) continue;
                if (c is CityCar mine && mine.ride != null) { out_++; continue; }       // the player's bus is never put away (B1547)
                float d = Flat(c.transform.position - me).magnitude;
                bool seen = Seen(cam, c.transform.position + Vector3.up, 200f);
                bool onFoot = c is CityWalker;
                float off = onFoot && Behind(cam, me, c.transform.position) ? WalkBehind : gone, away = onFoot ? WalkAway : CarAway;
                if (d > away && !SameStreet(c.transform.position, me))
                {
                    off = Mathf.Min(off, away);
                    // In front of the camera, but is a building between? Across a park or a plaza they stay.
                    if (seen && Physics.Linecast(me + Vector3.up * 1.7f, c.transform.position + Vector3.up * 1.2f, ~0, QueryTriggerInteraction.Ignore)) seen = false;
                }
                bool over = out_ >= want || (c is CityWalker cw && cw.child && (Hour < 8f || Hour >= 19f));   // children are home by 7 PM
                if ((!seen && (d > off || over)) || d > (onFoot ? WalkMost : gone * 1.5f) || i >= cap) { c.gameObject.SetActive(false); continue; }
                out_++;
            }
            // Bring out at most two a tick, so a street fills over a few seconds rather than all at once.
            for (int k = 0, tries = 0; out_ < want && k < 2 && tries < 4; tries++)
            {
                T free = null;
                int n = Mathf.Min(cap, pool.Length), start = n > 0 ? rng.Next(n) : 0;
                for (int j = 0; j < n; j++)
                {
                    var c = pool[(start + j) % n];
                    if (c != null && !c.gameObject.activeSelf) { free = c; break; }
                }
                if (free == null) break;
                if (spawn(free, me, cam)) { out_++; k++; }
            }
        }

        bool SpawnCar(CityCar car, Vector3 me, Camera cam)
        {
            if (segA.Length == 0) return false;
            for (int tries = 0; tries < 36; tries++)
            {
                int s = rng.Next(segA.Length);
                bool fwd = rng.Next(2) == 0;
                int a = fwd ? segA[s] : segB[s], b = fwd ? segB[s] : segA[s];
                Vector3 pa = NodePos(a), pb = NodePos(b);
                Vector3 dir = (pb - pa).normalized, right = new Vector3(dir.z, 0f, -dir.x);
                float len = Vector3.Distance(pa, pb) - 2f * StopBack;
                float along = (float)rng.NextDouble() * len;
                Vector3 p = pa + dir * (StopBack + along) + right * (car.bike ? RideOff : LaneOff);
                float d = Flat(p - me).magnitude;
                if (d < CarNear || d > CarFar) continue;
                // First a street you can look along, out of your view; then anywhere a building stands between (B2168).
                bool same = SameStreet(p, me);
                if (!same && tries < 24) continue;
                if (Seen(cam, p + Vector3.up, 150f) && (same || !Physics.Linecast(me + Vector3.up * 1.7f, p + Vector3.up, ~0, QueryTriggerInteraction.Ignore))) continue;
                if (Crowded(p, 14f)) continue;
                car.gameObject.SetActive(true);
                car.Begin(a, b, along);
                return true;
            }
            return false;
        }

        /// <summary>Both on one street, or on the two that meet at a crossing: the city's streets run north-south and east-west.</summary>
        static bool SameStreet(Vector3 a, Vector3 b) => Mathf.Min(Mathf.Abs(a.x - b.x), Mathf.Abs(a.z - b.z)) < 20f;

        readonly List<int> walkHere = new List<int>();
        Vector3 here = new Vector3(1e6f, 0f, 1e6f);                     // where the player is

        /// <summary>At your back: on the other side of you from where the camera looks.</summary>
        static bool Behind(Camera cam, Vector3 me, Vector3 p) => cam != null && Vector3.Dot(Flat(cam.transform.forward), Flat(p - me)) < 0f;

        bool SpawnWalker(CityWalker w, Vector3 me, Camera cam)
        {
            if (walkA.Length == 0) return false;
            int behind = 0;
            foreach (var o in walkers) if (o != null && o.gameObject.activeSelf && Behind(cam, me, o.transform.position)) behind++;
            walkHere.Clear();
            for (int i = 0; i < walkA.Length; i++)
            {
                if (walkCross[i]) continue;
                Vector3 p0 = CornerPos(walkA[i]), p1 = CornerPos(walkB[i]);
                if (SameStreet(p0, me) && SameStreet(p1, me) && Flat(Vector3.Lerp(p0, p1, 0.5f) - me).sqrMagnitude < (WalkFar + 40f) * (WalkFar + 40f)) walkHere.Add(i);
            }
            bool here = walkHere.Count > 1;                 // in a park or at the city's edge: any sidewalk near by, as before
            for (int tries = 0; tries < 24; tries++)
            {
                int e = here ? walkHere[rng.Next(walkHere.Count)] : rng.Next(walkA.Length);
                if (walkCross[e]) continue;
                bool fwd = rng.Next(2) == 0;
                int a = fwd ? walkA[e] : walkB[e], b = fwd ? walkB[e] : walkA[e];
                float t = (float)rng.NextDouble();
                Vector3 p = Vector3.Lerp(CornerPos(a), CornerPos(b), t);
                float d = Flat(p - me).magnitude;
                if (d < WalkNear || d > WalkFar) continue;
                if (Seen(cam, p + Vector3.up, 200f) ? d < WalkSeen : here && d > WalkSide) continue;
                if (behind >= FewBehind && Behind(cam, me, p)) continue;
                bool crowded = false;
                foreach (var o in walkers) if (o != null && o.gameObject.activeSelf && Flat(o.transform.position - p).sqrMagnitude < 9f) crowded = true;
                if (crowded) continue;
                bool toward = Vector3.Dot(Flat(CornerPos(b) - CornerPos(a)), Flat(me - p)) > 0f;
                if (toward != rng.NextDouble() < WalkToward) { int x = a; a = b; b = x; t = 1f - t; }
                if (w.child)
                {
                    // Children are out only by day, and always with a parent (B1416).
                    if (Hour < 8f || Hour >= 19f) return false;
                    var parent = FreeWalker(false);
                    if (parent == null) return false;
                    parent.gameObject.SetActive(true);
                    parent.Begin(a, b, t);
                    w.gameObject.SetActive(true);
                    w.Follow(parent);
                    return true;
                }
                w.gameObject.SetActive(true);
                w.Begin(a, b, t);
                // About one grown-up in three out by day has a child along.
                if (Hour >= 8f && Hour < 19f && rng.Next(100) < 33)
                {
                    var kid = FreeWalker(true);
                    if (kid != null) { kid.gameObject.SetActive(true); kid.Follow(w); }
                }
                return true;
            }
            return false;
        }

        CityWalker FreeWalker(bool child)
        {
            int n = Mathf.Min(walkerCap, walkers.Length);
            if (n == 0) return null;
            int start = rng.Next(n);
            for (int j = 0; j < n; j++)
            {
                var w = walkers[(start + j) % n];
                if (w != null && w.child == child && !w.gameObject.activeSelf) return w;
            }
            return null;
        }

        /// <summary>A car out on the streets, other than <paramref name="not"/>, within r of p.</summary>
        public bool CarWithin(Vector3 p, float r, CityCar not)
        {
            foreach (var c in cars) if (c != null && c != not && c.gameObject.activeSelf && Flat(c.transform.position - p).sqrMagnitude < r * r) return true;
            foreach (var b in bikes) if (b != null && b != not && b.gameObject.activeSelf && Flat(b.transform.position - p).sqrMagnitude < r * r) return true;
            return false;
        }

        bool Crowded(Vector3 p, float r)
        {
            foreach (var c in cars) if (c != null && c.gameObject.activeSelf && Flat(c.transform.position - p).sqrMagnitude < r * r) return true;
            foreach (var b in bikes) if (b != null && b.gameObject.activeSelf && Flat(b.transform.position - p).sqrMagnitude < r * r) return true;
            return false;
        }

        // ------------------------------------------------------------------ bus stops (B1059)

        /// <summary>A bus has pulled up at the curb: one or two people near its doors get on, and now and then one or
        /// two step off and walk away along the sidewalk.</summary>
        public void BusStopped(CityCar bus)
        {
            Vector3 front = bus.transform.TransformPoint(new Vector3(bus.halfWidth + 0.45f, 0f, 4.9f));
            Vector3 rear = bus.transform.TransformPoint(new Vector3(bus.halfWidth + 0.45f, 0f, -0.4f));
            Vector3 mid = Vector3.Lerp(front, rear, 0.5f);
            int on = 0, wantOn = rng.Next(3);
            foreach (var w in walkers)
            {
                if (on >= wantOn) break;
                if (w == null || !w.gameObject.activeSelf || w.OnBusTrip || w.push != null) continue;      // a stroller (B2387) goes past the bus
                if (Flat(w.transform.position - mid).magnitude > (w.WaitingForBus ? 11f : 8f)) continue;
                // Not through the shelter: someone with a solid between them and the door lets this one go (B2198).
                Vector3 door = on % 2 == 0 ? front : rear;
                Vector3 chest = w.transform.position + Vector3.up * 1.1f, doorway = new Vector3(door.x, chest.y, door.z);
                if (Physics.Linecast(chest, doorway + Flat(chest - doorway).normalized * 0.4f, ~(1 << 2), QueryTriggerInteraction.Ignore)) continue;
                w.Board(door);
                on++;
            }
            // Off the bus: onto the nearest stretch of sidewalk beside it.
            int off = rng.Next(100) < 60 ? 1 + rng.Next(2) : 0;
            if (off == 0) return;
            int best = -1; float bestD = 14f, bestT = 0.5f;
            for (int e = 0; e < walkA.Length; e++)
            {
                if (walkCross[e]) continue;
                Vector3 p0 = CornerPos(walkA[e]), p1 = CornerPos(walkB[e]);
                Vector3 seg = Flat(p1 - p0);
                float l2 = seg.sqrMagnitude;
                if (l2 < 1f) continue;
                float t = Mathf.Clamp01(Vector3.Dot(Flat(rear - p0), seg) / l2);
                float d = Flat(p0 + seg * t - rear).magnitude;
                if (d < bestD) { bestD = d; best = e; bestT = t; }
            }
            if (best < 0) return;
            float pieceLen = Flat(CornerPos(walkB[best]) - CornerPos(walkA[best])).magnitude;
            for (int k = 0, n = 0; k < walkers.Length && n < off && k < walkerCap; k++)
            {
                var w = walkers[k];
                if (w == null || w.gameObject.activeSelf || w.child || w.push != null) continue;
                w.gameObject.SetActive(true);
                // From the back door away behind the shelter, from the front door away ahead of it, never through it (B2198).
                bool atFront = n % 2 == 1;
                bool withPiece = Vector3.Dot(Flat(CornerPos(walkB[best]) - CornerPos(walkA[best])), bus.transform.forward) > 0f;
                bool ahead = atFront == withPiece;
                float t = Mathf.Clamp01(bestT + (ahead ? 1f : -1f) * (atFront ? 10.3f : 5f) / Mathf.Max(1f, pieceLen));
                if (ahead) w.Alight(atFront ? front : rear, walkA[best], walkB[best], t);
                else w.Alight(atFront ? front : rear, walkB[best], walkA[best], 1f - t);
                n++;
            }
        }

        // ------------------------------------------------------------------ riders (B1052)

        void TendRiders(Camera cam, Vector3 me, float hour)
        {
            bool day = hour >= RideFrom && hour < RideUntil;
            for (int i = riders.Count - 1; i >= 0; i--)
            {
                var h = riders[i];
                if (h == null || !h.gameObject.activeSelf) { Release(i); continue; }
                var who = riderPeople[i];
                bool talking = who != null && Travelers.TravelerTalk.Talking == who;
                float d = Flat(h.transform.position - me).magnitude;
                bool seen = Seen(cam, h.transform.position + Vector3.up, 200f);
                if (!talking && !seen && (d > RideGone || !day || h.Arrived)) { Release(i); continue; }
                // Holds back for a car stopped across its way, or for the player standing in front of the horse.
                h.hold = h.Arrived || talking || Blocked(h);
                h.easy = d < 20f;
            }
            if (!day || riders.Count >= MaxRiders || travelers == null || segA.Length == 0) return;
            if (rng.Next(100) > 12) return;                                 // now and then, not all at once
            Travelers.TravelerHorse free = null;
            foreach (var th in travelers.pool) if (th != null && !th.gameObject.activeSelf) { free = th; break; }
            if (free == null) return;
            for (int tries = 0; tries < 10; tries++)
            {
                int s = rng.Next(segA.Length);
                bool fwd = rng.Next(2) == 0;
                int a = fwd ? segA[s] : segB[s], b = fwd ? segB[s] : segA[s];
                Vector3 pa = NodePos(a), pb = NodePos(b);
                Vector3 dir = (pb - pa).normalized, right = new Vector3(dir.z, 0f, -dir.x);
                Vector3 p = (pa + pb) * 0.5f + right * RideOff;
                float d = Flat(p - me).magnitude;
                if (d < RideNear || d > RideFar || Seen(cam, p + Vector3.up, 200f) || Crowded(p, 12f)) continue;
                var path = RidePath(a, b, 10 + rng.Next(8));
                path[0] = p;
                var t = Travelers.Traveler.Make(rng, free);
                bool police = officer == null && rng.Next(4) == 0;
                if (police) t.english = true;                               // a police saddle and bridle
                free.gameObject.SetActive(true);
                free.Begin(path, rng.Next(64), t.english);
                free.pace = 1;
                free.Seat(t.girl);
                t.Dress();
                riders.Add(free);
                riderPeople.Add(police ? null : t);                         // officers are on duty: no chat or trade
                if (t.horse == null) t.horse = free;
                if (police) { officer = free; Police(free); }
                else Visitors?.Add(t);
                Debug.Log($"[CityLife] {t.name} rides through the city at {p.x:0},{p.z:0}, {d:0} m away");
                return;
            }
        }

        /// <summary>Mounted police (B1059): a navy uniform, black helmet and tall black boots, in place of the
        /// traveler's own clothes.</summary>
        public static void Police(Travelers.TravelerHorse h)
        {
            var fig = h != null ? h.Rider : null;
            var app = fig != null ? fig.GetComponent<People.RiderAppearance>() : null;
            if (app == null) return;
            bool warm = Rider.Seasons.Now == Rider.Seasons.Season.Summer;
            string Have(string cat, params string[] want)
            {
                var c = app.Choices(cat);
                foreach (var w in want) if (c.Contains(w)) return w;
                return null;
            }
            // A navy uniform coat with a fluorescent vest over it, painted on the coat itself with POLICE across the back
            // (B2114, Tools/city/make_police_jacket.py). Without its picture: a light top tinted yellow and a panel (B1161).
            var jacket = Resources.Load<Texture2D>("CityLife/police_jacket_" + (Rider.Headwear.IsBoy(fig.gameObject) ? "M" : "F"));
            string coat = jacket != null ? Have("shirt", "oliveJacket", "navyShowCoat", "charcoalShowCoat") : null;
            if (coat == null) Debug.LogWarning("[CityLife] police jacket FAIL: no picture or no coat");
            app.shirt = coat ?? Have("shirt", warm ? "whiteTee" : "creamSweater", "whiteTee", "creamSweater", "skyTee") ?? app.shirt;
            app.hair = Have("hair", "bun", "prettyShort") ?? app.hair;                  // tied up under the helmet
            if (app.hairColor == "blonde" && app.skin == "black") app.hairColor = "black";
            app.pants = Have("pants", "navyBreeches", "blackBreeches") ?? app.pants;
            app.shoes = Have("shoes", "blackTallBoots") ?? app.shoes;
            app.Apply();
            Tint(app, "shirt", app.shirt, coat != null ? Color.white : HiVis);
            if (coat != null) Paint(app, app.shirt, jacket);
            // Dark navy breeches: the traveler's own (Traveler.Wear) had left their tan on them.
            Tint(app, "pants", app.pants, new Color(0.13f, 0.16f, 0.27f));
            // A bay, as most police horses are (B2211): the black coat read as a flat gray horse in build 3765's stills.
            h.Wear("Bay with a star and strip", "Bay", "Dark bay", "Brown", "Dark brown", "Chestnut", "Sorrel");
            // The horse: no packs, and a fluorescent saddle cloth under the saddle.
            try { h.Pack(false, false, Color.black, Color.black); } catch (System.Exception e) { Debug.LogWarning("[CityLife] police pack: " + e.Message); }
            GameObject cloth = null;
            foreach (var p in h.pads) if (p != null && (cloth == null || p.name.ToLowerInvariant().Contains("white"))) cloth = p;
            foreach (var p in h.pads) if (p != null) p.SetActive(p == cloth);
            if (cloth != null) foreach (var r in cloth.GetComponentsInChildren<Renderer>(true)) if (!PoliceCloth(r)) SetColor(r, coat != null ? new Color(0.11f, 0.14f, 0.25f) : HiVis);
            // Yellow bands on the bridle: the English bridle's browband and noseband colors (B1162).
            if (h.englishBands != null) foreach (var r in h.englishBands.GetComponentsInChildren<Renderer>(true)) SetColor(r, HiVis);
            // A navy POLICE panel across the back of the jacket (B1162), on the chest bone so it moves with the rider.
            try { if (coat != null) ClearPolice(); else Panel(h, fig); } catch (System.Exception e) { Debug.LogWarning("[CityLife] police panel: " + e.Message); }
            var black = new Color(0.05f, 0.05f, 0.06f);
            try { Rider.Headwear.Put(fig.gameObject, "helmet", black, black, 0.16f); }
            catch (System.Exception e) { Debug.LogWarning("[CityLife] police helmet: " + e.Message); }
            try { Rider.TallBoots.Fit(fig.gameObject); }
            catch (System.Exception e) { Debug.LogWarning("[CityLife] police boots: " + e.Message); }
            Debug.Log("[CityLife] a mounted police officer rides the city streets");
        }

        static Material clothMat, clothEdge;

        /// <summary>The police saddle cloth (B2147, Tools/city/make_police_cloth.py): navy quilting, a yellow stripe and POLICE in
        /// each back corner, with a yellow bound edge. The plain cloth repeats its weave 16 times a meter, so the picture's scale
        /// here lays it once over the whole cloth. False when the picture or the cloth's materials aren't there.</summary>
        static bool PoliceCloth(Renderer r)
        {
            var picture = Resources.Load<Texture2D>("CityLife/police_cloth");
            var mats = r.sharedMaterials;
            int face = -1, edge = -1;
            for (int i = 0; i < mats.Length; i++)
            {
                if (mats[i] == null) continue;
                if (mats[i] == clothMat || mats[i] == clothEdge) { r.SetPropertyBlock(null); return true; }     // wears it already
                if (mats[i].name.StartsWith("tack_pad_trim")) edge = i;
                else if (mats[i].name.StartsWith("tack_pad_")) face = i;
            }
            if (picture == null || face < 0) { Debug.LogWarning("[CityLife] police cloth FAIL: no picture or no cloth"); return false; }
            if (clothMat == null)
            {
                const float u0 = -7.70f, u1 = 3.34f, v0 = -7.74f, v1 = 7.74f;
                clothMat = new Material(mats[face]) { name = "PoliceCloth" };
                clothMat.SetTexture("_BaseMap", picture);
                clothMat.SetTextureScale("_BaseMap", new Vector2(1f / (u1 - u0), 1f / (v1 - v0)));
                clothMat.SetTextureOffset("_BaseMap", new Vector2(-u0 / (u1 - u0), -v0 / (v1 - v0)));
                clothMat.SetColor(BaseColorId, Color.white);
                clothMat.SetTexture("_BumpMap", null);               // its small weave would be stretched over the cloth
                clothMat.DisableKeyword("_NORMALMAP");
            }
            mats[face] = clothMat;
            if (edge >= 0)
            {
                if (clothEdge == null)
                {
                    clothEdge = new Material(mats[edge]) { name = "PoliceClothEdge" };
                    clothEdge.SetColor(BaseColorId, new Color(0.70f, 0.62f, 0.16f));
                }
                mats[edge] = clothEdge;
            }
            r.SetPropertyBlock(null);
            plain[r] = r.sharedMaterials;
            r.sharedMaterials = mats;
            return true;
        }
        static readonly Dictionary<Renderer, Material[]> plain = new Dictionary<Renderer, Material[]>();

        static readonly Color HiVis = new Color(0.80f, 0.86f, 0.25f);
        static readonly Dictionary<Texture2D, Material> jackets = new Dictionary<Texture2D, Material>();

        /// <summary>Puts a picture on a clothing pick's meshes (the next Apply puts the pick's own material back).</summary>
        static void Paint(People.RiderAppearance app, string id, Texture2D picture)
        {
            var names = new HashSet<string>();
            foreach (var o in app.options) if (o.category == "shirt" && o.id == id) foreach (var m in o.meshes) names.Add(m);
            foreach (var r in app.GetComponentsInChildren<Renderer>(true))
            {
                if (!names.Contains(r.gameObject.name) || r.sharedMaterial == null) continue;
                if (!jackets.TryGetValue(picture, out var mat) || mat == null)
                {
                    mat = new Material(r.sharedMaterial) { name = picture.name };
                    mat.SetTexture("_BaseMap", picture);
                    jackets[picture] = mat;
                }
                r.sharedMaterial = mat;
            }
        }
        static Material panelMat;
        static GameObject panel;

        static void Kill(Object o)
        {
            if (o == null) return;
            if (Application.isPlaying) Object.Destroy(o); else Object.DestroyImmediate(o);
        }

        /// <summary>For the editor stills: takes the POLICE panel off again.</summary>
        public static void ClearPolice() { Kill(panel); panel = null; }

        static void Panel(Travelers.TravelerHorse h, Transform fig)
        {
            Kill(panel);
            var an = fig.GetComponentInChildren<Animator>();
            Transform chest = an != null && an.isHuman ? an.GetBoneTransform(HumanBodyBones.Chest) : null;
            if (chest == null) foreach (var t in fig.GetComponentsInChildren<Transform>(true)) if (t.name == "spine_03") { chest = t; break; }
            if (chest == null) { Debug.Log("[CityLife] police panel: no chest bone on the rider"); return; }
            if (panelMat == null)
            {
                var tex = Resources.Load<Texture2D>("CityLife/police_panel");
                var sh = Shader.Find("Universal Render Pipeline/Lit");
                if (tex == null || sh == null) return;
                panelMat = new Material(sh) { name = "PolicePanel" };
                panelMat.SetTexture("_BaseMap", tex);
                panelMat.SetColor("_BaseColor", Color.white);
                panelMat.SetFloat("_Smoothness", 0.25f);
            }
            panel = GameObject.CreatePrimitive(PrimitiveType.Quad);
            panel.name = "PolicePanel";
            Kill(panel.GetComponent<Collider>());
            panel.GetComponent<MeshRenderer>().sharedMaterial = panelMat;
            Vector3 f = Flat(h.transform.forward).normalized;
            panel.transform.SetPositionAndRotation(chest.position - f * 0.17f + Vector3.up * 0.12f, Quaternion.LookRotation(f, Vector3.up));
            panel.transform.localScale = new Vector3(0.38f, 0.119f, 1f);   // across the shoulder blades, as on a real jacket
            panel.transform.SetParent(chest, true);
            Debug.Log($"[CityLife] police panel on {chest.name}");
        }

        static MaterialPropertyBlock tintBlock;
        static readonly int BaseColorId = Shader.PropertyToID("_BaseColor");

        static void SetColor(Renderer r, Color c)
        {
            tintBlock ??= new MaterialPropertyBlock();
            r.GetPropertyBlock(tintBlock);
            tintBlock.SetColor(BaseColorId, c);
            r.SetPropertyBlock(tintBlock);
        }

        /// <summary>Tints the meshes of one clothing pick (as Traveler.Wear finds them).</summary>
        static void Tint(People.RiderAppearance app, string category, string id, Color c)
        {
            var names = new HashSet<string>();
            foreach (var o in app.options) if (o.category == category && o.id == id) foreach (var m in o.meshes) names.Add(m);
            foreach (var r in app.GetComponentsInChildren<Renderer>(true)) if (names.Contains(r.gameObject.name)) SetColor(r, c);
        }

        bool Blocked(Travelers.TravelerHorse h)
        {
            Vector3 f = Flat(h.transform.forward).normalized, at = h.transform.position;
            foreach (var o in Obstacles)
            {
                if (o.who == h) continue;
                if (o.who is CityWalker) continue;                           // people step aside for a horse
                Vector3 v = Flat(o.pos - at);
                float ahead = Vector3.Dot(v, f);
                if (ahead < 0.5f || ahead > 4.5f) continue;
                if (Mathf.Abs(Vector3.Dot(v, new Vector3(f.z, 0f, -f.x))) > o.r + 0.6f) continue;
                if (o.who is CityCar c && c.Speed > 0.5f) continue;          // a moving car is about to pass
                return true;
            }
            return false;
        }

        /// <summary>A walk through the streets near the curb: from a to b, then on from crossing to crossing.</summary>
        List<Vector3> RidePath(int a, int b, int legs)
        {
            var pts = new List<Vector3>();
            int from = a, at = b;
            Vector3 d1 = (NodePos(b) - NodePos(a)).normalized;
            for (int k = 0; k < legs; k++)
            {
                int next = NextNode(from, at);
                Vector3 c = NodePos(at);
                Vector3 d2 = (NodePos(next) - c).normalized;
                Vector3 r1 = new Vector3(d1.z, 0f, -d1.x), r2 = new Vector3(d2.z, 0f, -d2.x);
                if (Vector3.Dot(d1, d2) > 0.5f) { pts.Add(c - d1 * 9f + r1 * RideOff); pts.Add(c + d2 * 9f + r2 * RideOff); }
                else if (Vector3.Dot(d1, d2) < -0.5f) { pts.Add(c + r1 * RideOff); pts.Add(c + r2 * RideOff); }
                else
                {
                    pts.Add(c - d1 * 9f + r1 * RideOff);
                    pts.Add(c + r1 * RideOff + r2 * RideOff);
                    pts.Add(c + d2 * 9f + r2 * RideOff);
                }
                from = at; at = next; d1 = d2;
            }
            pts.Insert(0, Vector3.zero);
            for (int i = 0; i < pts.Count; i++) pts[i] = new Vector3(pts[i].x, 0f, pts[i].z);
            return pts;
        }

        void Release(int i)
        {
            var h = riders[i];
            var who = riderPeople[i];
            riders.RemoveAt(i);
            riderPeople.RemoveAt(i);
            if (who != null)
            {
                Visitors?.Remove(who);
                Travelers.TravelerTalk.Left(who);
            }
            if (h != null && h == officer)
            {
                foreach (var p in h.pads) if (p != null) foreach (var r in p.GetComponentsInChildren<Renderer>(true))
                        {
                            r.SetPropertyBlock(null);
                            if (plain.TryGetValue(r, out var own)) { r.sharedMaterials = own; plain.Remove(r); }   // its own cloth again
                        }
                if (h.englishBands != null) foreach (var r in h.englishBands.GetComponentsInChildren<Renderer>(true)) r.SetPropertyBlock(null);
                Kill(panel);
                panel = null;
            }
            if (h == officer) officer = null;
            if (h == null) return;
            h.hold = false;
            h.follow = null;
            h.Unseat();
            h.gameObject.SetActive(false);
        }
    }
}
