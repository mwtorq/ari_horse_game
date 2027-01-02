using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEngine;

namespace CityLife.EditorTools
{
    /// <summary>
    /// Builds city life into the ranch scene (B1050-B1053): measures the city's street map from the world's city
    /// blocks (Assets/World/Data/props.json) and the colliders already in the scene, then builds the pools of cars
    /// (the parked-car models in all their paints) and city walkers (Rocketbox background bodies in city clothes), parked
    /// out of sight below the ranch and switched off. City.CityLife brings them out around the player.
    /// Called from RanchSceneBuilder after the world, its cast and the city's job places, theater and landmarks exist.
    /// </summary>
    public static class CityLifeBuild
    {
        const string PropsFile = "Assets/World/Data/props.json";
        const string WorldFile = "Assets/World/Data/world.json";
        const string VehPrefabs = "Assets/World/Generated/Prefabs/Town_";
        const int CarPool = 14, WalkerPool = 32;
        const float Cell = 74f;
        const float SideIn = 29.4f;                 // sidewalk walk line from the block center (paving edge at 30)
        /// <summary>The cars in traffic: three yellow cabs (B1055) and one each of the rest. The SUV and the pickup were the
        /// only two shapes on the road until B2170 added a sedan, a hatchback, a minivan and a wagon.</summary>
        static readonly string[] TrafficCars = { "Car_taxi", "Sedan_silver", "Hatch_blue", "Car_taxi", "Van_maroon", "Sedan_black", "Wagon_forest", "Car_taxi", "Hatch_red", "Car_navy" };
        static readonly string[] TruckPaints = { "white", "forest", "red", "gray", "navy", "tan" };
        // 24 different grown-ups, five of them in office suits, with a child after every three (B1416), so the first 22 (3 GB
        // devices) hold as many children for their size as all 32. Before B2159 it was 12 grown-ups, seven in office suits, each
        // there twice. The standing crowd (CastPlacer.Spread) already draws on all of these bodies, so none is added just for this.
        static readonly string[] Bodies = { "Female_Adult_05", "Male_Adult_08", "Female_Adult_01", "Female_Child_02",
            "Business_Male_02", "Female_Adult_17", "Male_Adult_10", "Male_Child_02", "Business_Female_02", "Male_Adult_17",
            "Female_Adult_14", "Female_Child_01", "Male_Adult_02", "Female_Adult_02", "Male_Adult_16", "Male_Child_01",
            "Business_Female_03", "Male_Adult_14", "Female_Adult_03", "Female_Child_02", "Male_Adult_13", "Female_Adult_09",
            "Male_Adult_01", "Male_Child_02", "Business_Male_01", "Female_Adult_13", "Male_Adult_04", "Female_Child_01",
            "Female_Adult_07", "Male_Adult_03", "Business_Female_01", "Male_Child_01" };
        // One of each carried thing for certain, early in the pool; the rest is by chance.
        static readonly Dictionary<int, string> Carries = new Dictionary<int, string> { { 0, "bag_kraft" }, { 2, "cup" }, { 4, "brief" },
            { 5, "stroller_navy" }, { 9, "stroller_sand" } };        // a mother and a father with a baby in a stroller (B2387)

        [Serializable] class Prop { public string m; public float x, y, z, r; }
        [Serializable] class Landmark { public string name, model; public float x, z; public int blocks; }
        [Serializable] class PropFile { public Prop[] props; public Landmark[] landmarks; }

        public static void AddToScene(Transform world)
        {
            if (!File.Exists(PropsFile) || !File.Exists(WorldFile)) { Debug.LogWarning("[CityLife] no world data"); return; }
            var data = JsonUtility.FromJson<PropFile>(File.ReadAllText(PropsFile));
            var m = System.Text.RegularExpressions.Regex.Match(File.ReadAllText(WorldFile),
                "\"city\"\\s*:\\s*\\[\\s*(-?[0-9.eE+-]+)\\s*,\\s*(-?[0-9.eE+-]+)");
            if (!m.Success || data.props == null) { Debug.LogWarning("[CityLife] no city in world.json"); return; }
            var inv = System.Globalization.CultureInfo.InvariantCulture;
            var center = new Vector2(float.Parse(m.Groups[1].Value, inv), float.Parse(m.Groups[2].Value, inv));

            // City blocks on the 74 m grid, and the heights of the asphalt and the paving.
            var blocks = new HashSet<Vector2Int>();
            float roadY = 0f, walkY = 0f; bool any = false;
            foreach (var p in data.props)
            {
                if (p.m != "CityBlock") continue;
                blocks.Add(Grid(center, p.x, p.z));
                if (!any) { roadY = p.y + 0.05f; walkY = p.y + 0.2f; any = true; }
            }
            // The cells with no paved block: small parks, Central Park's four and the canal's three. The streets round them had
            // no traffic, parked cars, crosswalks or walkers at all (B2245).
            Green.Clear();
            greenCenter = center;
            foreach (var p in data.props)
                if (p.m == "CityLawnBlock" || p.m == "CityLawnCorner" || p.m.StartsWith("CityCanal", StringComparison.Ordinal))
                    Green[Grid(center, p.x, p.z)] = p.m == "CityLawnBlock" ? Cover.Lawn : p.m == "CityLawnCorner" ? Cover.Park : Cover.Canal;
            if (!any) { Debug.LogWarning("[CityLife] no city blocks"); return; }
            // Blocks joined into one place (2 x 2 landmarks, the City Arena, the City Horse Market): no street between them.
            var group = new Dictionary<Vector2Int, int>();
            int gid = 0;
            void Group(Vector2Int sw) { gid++; for (int a = 0; a < 2; a++) for (int b = 0; b < 2; b++) group[sw + new Vector2Int(a, b)] = gid; }
            foreach (var l in data.landmarks ?? new Landmark[0])
                if (l.blocks >= 2) Group(new Vector2Int(Mathf.RoundToInt((l.x - center.x) / Cell - 0.5f), Mathf.RoundToInt((l.z - center.y) / Cell - 0.5f)));
            Group(new Vector2Int(-5, 5));                                   // City Arena
            Group(new Vector2Int(-5, -6));                                  // City Horse Market (2 x 2 from Dec 24)
            bool Joined(Vector2Int a, Vector2Int b) => group.TryGetValue(a, out int ga) && group.TryGetValue(b, out int gb) && ga == gb;

            Physics.SyncTransforms();
            var life = new GameObject("CityLife");
            life.transform.position = new Vector3(0f, -80f, 30f);          // the pools wait below the ranch, switched off
            var cl = life.AddComponent<CityLife>();
            cl.center = center; cl.cell = Cell; cl.roadY = roadY; cl.walkY = walkY;

            // ---------------------------------------------------------------- streets (B1050)
            var nodeIndex = new Dictionary<Vector2Int, int>();
            var nodes = new List<Vector2Int>();
            var segs = new List<(int a, int b)>();
            Vector3 NodeWorld(Vector2Int n) => new Vector3(center.x + (n.x + 0.5f) * Cell, roadY, center.y + (n.y + 0.5f) * Cell);
            var nodeClear = new Dictionary<Vector2Int, bool>();
            bool NodeOk(Vector2Int n)
            {
                if (!nodeClear.TryGetValue(n, out bool ok))
                    nodeClear[n] = ok = !Roofed(NodeWorld(n)) && Clear(NodeWorld(n) + Vector3.up * 1.35f, new Vector3(5.5f, 0.85f, 5.5f), Quaternion.identity);
                return ok;
            }
            int Node(Vector2Int n)
            {
                if (!nodeIndex.TryGetValue(n, out int k)) { k = nodes.Count; nodes.Add(n); nodeIndex[n] = k; }
                return k;
            }
            var cells = new HashSet<Vector2Int>(blocks.Concat(Green.Keys));
            int minI = cells.Min(b => b.x) - 1, maxI = cells.Max(b => b.x), minJ = cells.Min(b => b.y) - 1, maxJ = cells.Max(b => b.y);
            int blockedStreets = 0, greenStreets = 0;
            bool IsGreen(Vector2Int a, Vector2Int b) => Green.ContainsKey(a) || Green.ContainsKey(b);
            // The streets between blocks first, as before, so whatever stands along them stays where it was; then the green cells'.
            for (int round = 0; round < 2; round++)
            for (int i = minI; i <= maxI; i++)
            for (int j = minJ; j <= maxJ; j++)
            {
                var n = new Vector2Int(i, j);
                // East along x to (i+1, j): between blocks (i+1, j) and (i+1, j+1). South along z to (i, j+1): between (i, j+1) and (i+1, j+1).
                for (int dir = 0; dir < 2; dir++)
                {
                    var o = dir == 0 ? new Vector2Int(i + 1, j) : new Vector2Int(i, j + 1);
                    var b1 = dir == 0 ? new Vector2Int(i + 1, j) : new Vector2Int(i, j + 1);
                    var b2 = new Vector2Int(i + 1, j + 1);
                    if (!cells.Contains(b1) || !cells.Contains(b2) || Joined(b1, b2) || IsGreen(b1, b2) != (round == 1)) continue;
                    if (CoverAt(b1) == Cover.Park && CoverAt(b2) == Cover.Park) continue;       // Central Park is one lawn
                    Vector3 pa = NodeWorld(n), pb = NodeWorld(o);
                    var rot = Quaternion.LookRotation(pb - pa);
                    if (!NodeOk(n) || !NodeOk(o) || Roofed(pa, pb) || !Clear((pa + pb) * 0.5f + Vector3.up * 1.35f, new Vector3(5.5f, 0.85f, Cell * 0.5f - 7f), rot)) { blockedStreets++; continue; }
                    segs.Add((Node(n), Node(o)));
                    if (round == 1) greenStreets++;
                }
            }
            // Keep the biggest joined-up network, so no car is ever shut in a corner of its own.
            var keep = Biggest(nodes.Count, segs);
            var remap = new Dictionary<int, int>();
            var finalNodes = new List<Vector2Int>();
            for (int k = 0; k < nodes.Count; k++) if (keep.Contains(k)) { remap[k] = finalNodes.Count; finalNodes.Add(nodes[k]); }
            var finalSegs = segs.Where(s => keep.Contains(s.a) && keep.Contains(s.b)).ToList();
            cl.nodes = finalNodes.ToArray();
            cl.segA = finalSegs.Select(s => remap[s.a]).ToArray();
            cl.segB = finalSegs.Select(s => remap[s.b]).ToArray();

            // ---------------------------------------------------------------- sidewalks (B1051)
            var corners = new List<Vector2>();
            var cornerIn = new List<Vector2>();
            var cornerAt = new Dictionary<(Vector2Int, int, int), int>();
            var walks = new List<(int a, int b, bool cross)>();
            var walls = new Dictionary<(int, int), float>();                    // the wall beside a narrow sidewalk (B2368)
            int CornerOf(Vector2Int blk, int sx, int sz)
            {
                if (cornerAt.TryGetValue((blk, sx, sz), out int k)) return k;
                k = -1;
                Vector2 bc = center + new Vector2(blk.x, blk.y) * Cell;
                foreach (float ins in new[] { SideIn, 28.6f, 27.9f })
                {
                    var p = bc + new Vector2(sx, sz) * ins;
                    var w = new Vector3(p.x, walkY, p.y);
                    if (!Roofed(w) && Clear(w + Vector3.up * 1.05f, new Vector3(0.34f, 0.65f, 0.34f), Quaternion.identity))
                    {
                        k = corners.Count;
                        corners.Add(p);
                        cornerIn.Add(-new Vector2(sx, sz).normalized);
                        break;
                    }
                }
                cornerAt[(blk, sx, sz)] = k;
                return k;
            }
            foreach (var blk in blocks.Concat(Green.Keys))
            {
                Vector2 bc = center + new Vector2(blk.x, blk.y) * Cell;
                var cover = CoverAt(blk);
                // The four sides: along x at z = +-SideIn, along z at x = +-SideIn.
                for (int sd = -1; sd <= 1; sd += 2)
                {
                    for (int axis = 0; axis < 2; axis++)
                    {
                        if (cover == Cover.Canal && axis == 1) continue;                       // the water runs out through these two sides
                        if (cover == Cover.Park && CoverAt(blk + (axis == 0 ? new Vector2Int(0, sd) : new Vector2Int(sd, 0))) == Cover.Park) continue;
                        int c0 = axis == 0 ? CornerOf(blk, -1, sd) : CornerOf(blk, sd, -1);
                        int c1 = axis == 0 ? CornerOf(blk, 1, sd) : CornerOf(blk, sd, 1);
                        if (c0 < 0 || c1 < 0) continue;
                        var mid = axis == 0 ? new Vector3(bc.x, walkY + 1.1f, bc.y + sd * SideIn) : new Vector3(bc.x + sd * SideIn, walkY + 1.1f, bc.y);
                        var half = axis == 0 ? new Vector3(SideIn - 1.4f, 0.65f, 0.34f) : new Vector3(0.34f, 0.65f, SideIn - 1.4f);
                        if (Roofed(new Vector3(corners[c0].x, walkY, corners[c0].y), new Vector3(corners[c1].x, walkY, corners[c1].y)) || !Clear(mid, half, Quaternion.identity)) continue;
                        walks.Add((c0, c1, false));
                        walls[(c0, c1)] = WallFrom(mid, axis == 0 ? new Vector3(0f, 0f, sd) : new Vector3(sd, 0f, 0f));
                    }
                }
                // Across the street to the east and the south neighbours, at both corners.
                foreach (var (nb, ax) in new[] { (blk + new Vector2Int(1, 0), 0), (blk + new Vector2Int(0, 1), 1) })
                {
                    if (!cells.Contains(nb) || Joined(blk, nb)) continue;
                    if (cover == Cover.Park && CoverAt(nb) == Cover.Park)
                    {
                        // No street here: the sidewalk along Central Park's side runs straight on.
                        for (int sd = -1; sd <= 1; sd += 2)
                        {
                            if (CoverAt(blk + (ax == 0 ? new Vector2Int(0, sd) : new Vector2Int(sd, 0))) == Cover.Park) continue;
                            int on0 = ax == 0 ? CornerOf(blk, 1, sd) : CornerOf(blk, sd, 1), on1 = ax == 0 ? CornerOf(nb, -1, sd) : CornerOf(nb, sd, -1);
                            if (on0 >= 0 && on1 >= 0) walks.Add((on0, on1, false));
                        }
                        continue;
                    }
                    for (int sd = -1; sd <= 1; sd += 2)
                    {
                        int c0 = ax == 0 ? CornerOf(blk, 1, sd) : CornerOf(blk, sd, 1);
                        int c1 = ax == 0 ? CornerOf(nb, -1, sd) : CornerOf(nb, sd, -1);
                        if (c0 < 0 || c1 < 0) continue;
                        Vector3 a = new Vector3(corners[c0].x, roadY + 1.2f, corners[c0].y), b = new Vector3(corners[c1].x, roadY + 1.2f, corners[c1].y);
                        if (!Clear((a + b) * 0.5f, new Vector3(0.5f, 0.7f, Vector3.Distance(a, b) * 0.5f - 1f), Quaternion.LookRotation(b - a))) continue;
                        walks.Add((c0, c1, true));
                    }
                }
            }
            // Only corners that lead somewhere.
            var used = new HashSet<int>();
            foreach (var w in walks) { used.Add(w.a); used.Add(w.b); }
            var cmap = new Dictionary<int, int>();
            var fc = new List<Vector2>(); var fi = new List<Vector2>();
            for (int k = 0; k < corners.Count; k++) if (used.Contains(k)) { cmap[k] = fc.Count; fc.Add(corners[k]); fi.Add(cornerIn[k]); }
            cl.corners = fc.ToArray();
            cl.cornerIn = fi.ToArray();
            cl.walkA = walks.Select(w => cmap[w.a]).ToArray();
            cl.walkB = walks.Select(w => cmap[w.b]).ToArray();
            cl.walkCross = walks.Select(w => w.cross).ToArray();
            cl.walkWall = walks.Select(w => !w.cross && walls.TryGetValue((w.a, w.b), out float at) ? at : 0f).ToArray();

            // ---------------------------------------------------------------- the curb at the job hitch rails
            int cleared = ClearRails(world);
            if (cleared > 0) Debug.Log($"[CityLife] {cleared} parked cars moved off the curb at the job hitch rails");
            Debug.Log($"[CityLife] Main Street downtown: {MainStreet(cl, world)}");
            Debug.Log($"[CityLife] small parks: {CityLawnParks.Build(life.transform, world, data.props.Where(p => p.m == "CityLawnBlock").Select(p => new Vector3(p.x, p.y, p.z)), data.props.Where(p => p.m == "CityLawnCorner").Select(p => (float?)p.y).FirstOrDefault())}");

            // ---------------------------------------------------------------- bus stops
            int shelters = BusStops(cl, life.transform);
            cl.nightGlows = life.GetComponentsInChildren<Transform>(true).Where(t => t.name == "NightGlow").Select(t => t.gameObject).ToArray();
            Debug.Log($"[CityLife] shelter lamps: {cl.nightGlows.Length / 2} shelters lit at night (a pool of light out to the curb and lit back glass each)");
            Debug.Log($"[CityLife] traffic signals: {Signals(cl, life.transform)} poles at the crossings, each with its lamps in step with the lights the cars obey");
            Debug.Log($"[CityLife] street lamps between the corners: {MidBlockLamps(cl, life.transform)}");
            Debug.Log($"[CityLife] shop window light: {ShopSpill(cl, life.transform, data.props)} patches on the sidewalks after dark");
            Debug.Log($"[CityLife] roof warning lights: {RoofLights(cl, life.transform, world, data.props)}");
            int props = StreetProps(cl, life.transform);
            Debug.Log($"[CityLife] signal cabinets: {SignalCabinets(cl, life.transform)}");
            Debug.Log($"[CityLife] sidewalk benches: {SidewalkBenches(cl, life.transform)} benches, each with a planter beside it");
            Debug.Log($"[CityLife] sidewalk variety: {SidewalkVariety(cl, life.transform)} bike racks and cafe tables");
            Debug.Log($"[CityLife] crosswalks: {Crosswalks(cl, life.transform)} painted across the streets");
            Debug.Log($"[CityLife] curb ramps: {CurbRamps(cl, life.transform, world)}");
            Debug.Log($"[CityLife] street details: {StreetDetails(cl, life.transform)} manhole covers, utility hatches and stains");
            Debug.Log($"[CityLife] steam: {Steam(life.transform)}");
            Debug.Log($"[CityLife] street grime: {StreetGrime(cl, life.transform)} gutters, wheel paths and drain grates");
            Debug.Log($"[CityLife] sidewalk wear: {SidewalkWear(cl, life.transform, data.props)}");
            Debug.Log($"[CityLife] road wear: {RoadWear(cl, life.transform)}");
            WetStreets(cl, life.transform);
            Debug.Log($"[CityLife] street trees: {StreetTrees(cl, life.transform, data.props.Where(p => p.m == "CanalEnd").Select(p => new Vector3(p.x, p.y, p.z)).ToArray())} in pits along the sidewalks and the canal");
            Debug.Log($"[CityLife] flags: {Flags(cl, life.transform, data.props)}");
            Debug.Log($"[CityLife] street furniture: {props} hydrants, trash cans, mailboxes and newspaper boxes");
            Debug.Log($"[CityLife] lot gardens: {LotGardens(cl, life.transform, data.props)}");
            Debug.Log($"[CityLife] open sidewalks: {OpenSidewalks(cl)}");
            Debug.Log($"[CityLife] people far off: {FarWalkers(cl, life.transform)}");
            Debug.Log($"[CityLife] street musician: {CityBuskerBuild.Make(cl, life.transform, (s, r) => Beside(cl, s, r) == Walk.Wide)}");
            Debug.Log($"[CityLife] pretzel carts: {PretzelCarts(cl, life.transform)}");       // before the pigeons, which keep clear of them
            Debug.Log($"[CityLife] pigeons: {Pigeons(cl, life.transform)}");
            Debug.Log($"[CityLife] gardens and street trees far off: {FarGreen(cl, life.transform)}");
            Debug.Log($"[CityLife] shop window displays: {WindowDisplays(cl, life.transform, data.props)}");
            ParkedCars(cl, life.transform, world);
            Debug.Log($"[CityLife] parking signs: {CurbSigns(cl, life.transform)}");
            Debug.Log($"[CityLife] lamp baskets: {LampBaskets(cl, life.transform)}");

            // ---------------------------------------------------------------- pools
            // Buses go in among the cars (at 3rd, 8th and 13th), since the game uses the pool from the front: two of
            // them on 3 GB devices, which take the first 10.
            var pool = BuildCars(life.transform).ToList();
            var buses = BuildBuses(life.transform);
            cl.busInside = BusInsideBuild.Make(life.transform);
            for (int k = 0; k < buses.Length; k++) pool.Insert(Mathf.Min(pool.Count, 2 + 5 * k), buses[k]);
            cl.cars = pool.ToArray();
            int zones = CitySound(life.transform, center, blocks);
            cl.walkers = BuildWalkers(life.transform);
            Debug.Log($"[CityLife] dogs on a leash: {Dogs(cl, life.transform)}");
            cl.bikes = CityBikeBuild.Make(life.transform, BikeColors());
            CafeGuests(cl, life.transform, world);
            LampGround(cl);                                 // after every lamp is in its list
            int kids = PlayKids(world);
            var footShade = Shader.Find("CityLife/FootShade");
            if (footShade != null && footShade.isSupported)
            {
                var feet = new GameObject("City feet").AddComponent<CityFeet>();
                feet.transform.SetParent(life.transform, false);
                feet.life = cl;
                feet.shade = new Material(footShade) { name = "City_FootShade" };
            }
            else Debug.LogWarning("[CityLife] shade under feet FAIL: the CityLife/FootShade shader did not compile");
            int moved = OffTheStreets(cl);
            BusRideShots.Check(cl);
            Debug.Log($"[CityLife] street map: {blocks.Count} blocks, {cl.nodes.Length} crossings, {cl.segA.Length} streets ({greenStreets} of them round the {Green.Count} parks and canal blocks{(greenStreets < Green.Count * 2 ? " (FAIL: most should be open)" : "")}, {blockedStreets} streets blocked by buildings or joined blocks), " +
                      $"{cl.corners.Length} sidewalk corners, {walks.Count(w => !w.cross)} sidewalk sides, {walks.Count(w => w.cross)} street crossings; " +
                      $"{cl.cars.Length} cars and buses, {cl.walkers.Length} walkers, {zones} city sound zones, {shelters} bus shelters, {kids} children and parents at the park, library and museum; road y {roadY:0.00}, sidewalk y {walkY:0.00}");
        }

        enum Cover { Block, Lawn, Park, Canal }
        /// <summary>The cells without a paved block (B2245).</summary>
        static readonly Dictionary<Vector2Int, Cover> Green = new Dictionary<Vector2Int, Cover>();
        static Vector2 greenCenter;
        static Cover CoverAt(Vector2Int cell) => Green.TryGetValue(cell, out var c) ? c : Cover.Block;

        enum Walk { Wide, Narrow, None }
        /// <summary>What lies beside a street on its <paramref name="r"/> side (B2245): a city block's sidewalk, 5.5 m and more; the
        /// 3 m sidewalk round a park's lawn; or nothing to stand on, where the street passes the canal's water.</summary>
        static Walk Beside(CityLife cl, int seg, Vector3 r)
        {
            Vector3 a = cl.NodePos(cl.segA[seg]), b = cl.NodePos(cl.segB[seg]), p = (a + b) * 0.5f + r.normalized * (Cell * 0.5f);
            var cover = CoverAt(Grid(greenCenter, p.x, p.z));
            return cover == Cover.Block ? Walk.Wide : cover != Cover.Canal ? Walk.Narrow : Mathf.Abs(b.z - a.z) > Mathf.Abs(b.x - a.x) ? Walk.None : Walk.Wide;
        }

        /// <summary>Which sides of the blocks people can walk down the middle of (B2198): the 2 m between the trees and benches
        /// and the shops' tables clear from corner to corner, on the paving all the way. Elsewhere they keep to the strip
        /// by the curb, as everyone did before.</summary>
        static string OpenSidewalks(CityLife cl)
        {
            string narrow = NarrowSidewalks(cl);
            cl.walkWide = new bool[cl.walkA.Length];
            int sides = 0, wide = 0, taken = 0;
            for (int e = 0; e < cl.walkA.Length; e++)
            {
                if (cl.walkCross[e]) continue;
                sides++;
                cl.walkWide[e] = true;                                      // so that SidewalkLine gives the middle lines
                cl.SidewalkLine(cl.walkA[e], cl.walkB[e], out Vector3 a, out Vector3 b);
                cl.SidewalkLine(cl.walkB[e], cl.walkA[e], out Vector3 b2, out Vector3 a2);
                float len = CityLife.Flat(b - a).magnitude;
                Vector3 d = CityLife.Flat(b - a).normalized, mid = (a + b + a2 + b2) * 0.25f;
                bool ok = len > 20f && Clear(new Vector3(mid.x, cl.walkY + 1.05f, mid.z), new Vector3(0.85f, 0.75f, len * 0.5f), Quaternion.LookRotation(d, Vector3.up));
                if (!ok) taken++;
                int steps = Mathf.CeilToInt(len / 5f);
                bool Paved(Vector3 p) => Physics.Raycast(new Vector3(p.x, cl.walkY + 1f, p.z), Vector3.down, out RaycastHit hit, 2f, ~(1 << 2), QueryTriggerInteraction.Ignore) && Mathf.Abs(hit.point.y - cl.walkY) < 0.06f;
                for (int k = 0; ok && k <= steps; k++)
                    ok = Paved(Vector3.Lerp(a, b, k / (float)steps)) && Paved(Vector3.Lerp(a2, b2, k / (float)steps));
                cl.walkWide[e] = ok;
                if (ok) wide++;
            }
            string line = $"{wide} of {sides} sidewalk sides have their middle free for walkers, {taken} have something standing there; {narrow}";
            return wide * 3 < sides ? line + " (FAIL: most should be free)" : line;
        }

        /// <summary>How far from the middle of the street the wall beside a sidewalk stands, where it is so near that the walkers' line by
        /// the shops would run into it (B2368: 17 cm into the piers of every building 27 m long); 0 where there is room.
        /// <paramref name="mid"/> is the middle of the walk line, <paramref name="toStreet"/> points at the street. Lamps and trees don't count.</summary>
        static float WallFrom(Vector3 mid, Vector3 toStreet)
        {
            const float Start = 0.35f, Thin = 0.05f, Reach = 1.4f;
            Vector3 along = new Vector3(toStreet.z, 0f, -toStreet.x);
            var half = new Vector3(SideIn - 1.4f, 0.7f, Thin);
            float near = float.MaxValue;
            foreach (var hit in Physics.BoxCastAll(mid + toStreet * Start, half, -toStreet, Quaternion.LookRotation(toStreet, Vector3.up), Reach, ~(1 << 2), QueryTriggerInteraction.Ignore))
            {
                if (hit.distance <= 0f || hit.collider is TerrainCollider || hit.collider.GetComponentInParent<Animator>() != null) continue;
                Vector3 size = hit.collider.bounds.size;
                if (Mathf.Abs(Vector3.Dot(size, along)) < 5f) continue;
                near = Mathf.Min(near, hit.distance);
            }
            float from = Cell * 0.5f - SideIn - Start + Thin + near;
            return from < 8.57f ? from : 0f;
        }

        /// <summary>Both lines of every narrow sidewalk, tried with a body's width against the walls beside them (B2368).</summary>
        static string NarrowSidewalks(CityLife cl)
        {
            int narrow = 0, bad = 0; string first = "";
            for (int e = 0; e < cl.walkA.Length; e++)
            {
                if (cl.walkCross[e] || cl.walkWall[e] <= 0f) continue;
                narrow++;
                for (int way = 0; way < 2; way++)
                {
                    cl.SidewalkLine(way == 0 ? cl.walkA[e] : cl.walkB[e], way == 0 ? cl.walkB[e] : cl.walkA[e], out Vector3 a, out Vector3 b);
                    Vector3 d = CityLife.Flat(b - a), m = (a + b) * 0.5f;
                    m.y = cl.walkY + 1.1f;
                    int n = Physics.OverlapBoxNonAlloc(m, new Vector3(0.24f, 0.65f, d.magnitude * 0.5f - 1.4f), Hits, Quaternion.LookRotation(d, Vector3.up), ~(1 << 2), QueryTriggerInteraction.Ignore);
                    bool inWall = false;
                    for (int k = 0; k < n; k++)
                        if (!(Hits[k] is TerrainCollider) && Mathf.Abs(Vector3.Dot(Hits[k].bounds.size, d.normalized)) > 5f && Hits[k].GetComponentInParent<Animator>() == null) inWall = true;
                    if (!inWall) continue;
                    bad++;
                    if (first == "") first = m.ToString("F1");
                }
            }
            return $"{narrow} narrow sides where walkers keep between the shops and the curb" + (bad > 0 ? $" (FAIL: {bad} lines run into a wall, the first at {first})" : "");
        }

        /// <summary>Half the asphalt's width: the paving edge is 30 m from a block's center, the street's center 37 m.</summary>
        const float RoadHalf = 7f;

        /// <summary>People who would still stand on a street's asphalt after <see cref="OffTheStreets"/>: the build
        /// fails on any (RanchBuild, after the stills; B1451).</summary>
        public static readonly List<string> StreetStanders = new List<string>();

        /// <summary>
        /// Nobody stands about on the asphalt (user, Dec 25, 2026, B1451: "3 people standing in the street?"): every
        /// person who stays round a spot (PersonWander: the cast, the city's standing groups, the children and their
        /// parents) whose spot is on a street steps back onto the paving beside it, 1.2 m in from the curb. The city's
        /// walkers only step into a street at a crossing. Returns how many moved; any still on a street go in
        /// <see cref="StreetStanders"/>.
        /// </summary>
        static int OffTheStreets(CityLife cl)
        {
            StreetStanders.Clear();
            int moved = 0;
            foreach (var pw in UnityEngine.Object.FindObjectsByType<People.PersonWander>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                if (pw == null || pw.GetComponent<CityWalker>() != null) continue;
                var t = pw.transform;
                Vector3 p = t.position;
                if (!cl.InCity(p)) continue;
                bool was = false;
                for (int pass = 0; pass < 2; pass++)
                    for (int k = 0; k < cl.segA.Length; k++)
                    {
                        Vector3 a = cl.NodePos(cl.segA[k]), b = cl.NodePos(cl.segB[k]);
                        bool alongX = Mathf.Abs(a.z - b.z) < 0.5f;
                        float lo = alongX ? Mathf.Min(a.x, b.x) : Mathf.Min(a.z, b.z), hi = alongX ? Mathf.Max(a.x, b.x) : Mathf.Max(a.z, b.z);
                        float along = alongX ? p.x : p.z, line = alongX ? a.z : a.x, across = (alongX ? p.z : p.x) - line;
                        if (along < lo - RoadHalf || along > hi + RoadHalf || Mathf.Abs(across) >= RoadHalf + 0.3f) continue;
                        float to = line + (across >= 0f ? 1f : -1f) * (RoadHalf + 1.2f);
                        if (alongX) p.z = to; else p.x = to;
                        was = true;
                    }
                if (!was) continue;
                if (Mathf.Abs(t.position.y - cl.roadY) < 0.4f) p.y = cl.walkY;
                Debug.Log($"[CityLife] {pw.name} stood on a street at ({t.position.x:0.0}, {t.position.z:0.0}): moved onto the paving at ({p.x:0.0}, {p.z:0.0})");
                t.position = p;
                moved++;
            }
            // The check: nobody's spot is left on the asphalt.
            foreach (var pw in UnityEngine.Object.FindObjectsByType<People.PersonWander>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                if (pw == null || pw.GetComponent<CityWalker>() != null || !cl.InCity(pw.transform.position)) continue;
                Vector3 p = pw.transform.position;
                for (int k = 0; k < cl.segA.Length; k++)
                {
                    Vector3 a = cl.NodePos(cl.segA[k]), b = cl.NodePos(cl.segB[k]);
                    bool alongX = Mathf.Abs(a.z - b.z) < 0.5f;
                    float lo = alongX ? Mathf.Min(a.x, b.x) : Mathf.Min(a.z, b.z), hi = alongX ? Mathf.Max(a.x, b.x) : Mathf.Max(a.z, b.z);
                    float along = alongX ? p.x : p.z, across = (alongX ? p.z - a.z : p.x - a.x);
                    if (along >= lo - RoadHalf && along <= hi + RoadHalf && Mathf.Abs(across) < RoadHalf)
                    { StreetStanders.Add($"{pw.name} at ({p.x:0.0}, {p.z:0.0})"); break; }
                }
            }
            Debug.Log($"[CityLife] people off the streets: {moved} moved onto the paving, {StreetStanders.Count} still on a street");
            return moved;
        }

        static Vector2Int Grid(Vector2 c, float x, float z) => new Vector2Int(Mathf.RoundToInt((x - c.x) / Cell), Mathf.RoundToInt((z - c.y) / Cell));

        /// <summary>Nothing solid in the box: no building, wall, post or prop. People standing about don't count
        /// (they step aside), nor the ground, triggers or anything on the Ignore Raycast layer.</summary>
        static bool Clear(Vector3 c, Vector3 half, Quaternion rot) => ClearIgnoringPeople(c, half, rot);

        /// <summary>Under a building's roof (B2198): open floor inside a hall passes <see cref="Clear"/>, so a crossing with its
        /// traffic signals stood in the arena's cafe. Anything overhead at least 8 m each way counts; an awning or a mast
        /// arm does not. With a second point, every 6 m of the way there is tried.</summary>
        static bool Roofed(Vector3 a, Vector3? to = null)
        {
            Vector3 b = to ?? a;
            int steps = Mathf.Max(1, Mathf.CeilToInt(Vector3.Distance(a, b) / 6f));
            bool was = Physics.queriesHitBackfaces;
            Physics.queriesHitBackfaces = true;
            try
            {
                for (int k = 0; k <= steps; k++)
                    foreach (var h in Physics.RaycastAll(Vector3.Lerp(a, b, k / (float)steps) + Vector3.up * 0.6f, Vector3.up, 90f, ~(1 << 2), QueryTriggerInteraction.Ignore))
                        if (!(h.collider is TerrainCollider) && h.collider.bounds.size.x > 8f && h.collider.bounds.size.z > 8f) return true;
                return false;
            }
            finally { Physics.queriesHitBackfaces = was; }
        }

        static readonly Collider[] Hits = new Collider[64];

        static bool ClearIgnoringPeople(Vector3 c, Vector3 half, Quaternion rot)
        {
            int n = Physics.OverlapBoxNonAlloc(c, half, Hits, rot, ~(1 << 2), QueryTriggerInteraction.Ignore);
            for (int i = 0; i < n; i++)
            {
                var h = Hits[i];
                if (h == null || h is TerrainCollider) continue;
                if (h.GetComponentInParent<Animator>() != null) continue;    // people, horses, cats
                return false;
            }
            return true;
        }

        static HashSet<int> Biggest(int count, List<(int a, int b)> segs)
        {
            var adj = new List<int>[count];
            for (int i = 0; i < count; i++) adj[i] = new List<int>();
            foreach (var s in segs) { adj[s.a].Add(s.b); adj[s.b].Add(s.a); }
            var seen = new int[count];
            HashSet<int> best = new HashSet<int>();
            for (int i = 0; i < count; i++)
            {
                if (seen[i] != 0 || adj[i].Count == 0) continue;
                var comp = new HashSet<int>();
                var q = new Queue<int>(); q.Enqueue(i); seen[i] = 1;
                while (q.Count > 0) { int k = q.Dequeue(); comp.Add(k); foreach (int o in adj[k]) if (seen[o] == 0) { seen[o] = 1; q.Enqueue(o); } }
                if (comp.Count > best.Count) best = comp;
            }
            return best;
        }

        // ------------------------------------------------------------------ cars

        static int brakeCars, turnCars;
        /// <summary>Which lenses of the cars' shared lamp atlas are red and which amber (Tools/city/make_lamp_kinds.py).</summary>
        const string LampKindsPath = "Assets/CityLife/Art/Lamp_Kinds.png";
        static readonly Dictionary<(Texture, bool), Material> brakeLook = new Dictionary<(Texture, bool), Material>();

        /// <summary>Brake lamps (B2058): a copy of the car model's own rear lamp glass (its optics material, the faces at the
        /// back), lifted 5 mm off the body and drawn by CityLife/BrakeGlow, which lights the red lenses of the lamp atlas
        /// and cuts the rest away, so only the red lenses glow and exactly on the model's lamps. Off until CityCar brakes or
        /// stands.</summary>
        static GameObject BrakeLamps(Transform car) => LampCopy(car, "BrakeLamps", false, 0, 0f);

        /// <summary>Turn signals (B2060): the model's lamp glass on one side (right when <paramref name="side"/> is 1, left
        /// when -1), front and back, drawn by the same shader in its amber mode, which lights only the amber of the lamp
        /// texture and blinks it (each car at its own beat, <paramref name="beat"/>). Off until CityCar is about to turn.</summary>
        internal static GameObject TurnLamps(Transform car, int side, float beat) => LampCopy(car, side > 0 ? "TurnRight" : "TurnLeft", true, side, beat);

        static GameObject LampCopy(Transform car, string name, bool amber, int side, float beat)
        {
            var shader = Shader.Find("CityLife/BrakeGlow");
            if (shader == null || !shader.isSupported) { Debug.LogWarning("[CityLife] brake lamps FAIL: the CityLife/BrakeGlow shader did not compile"); return null; }
            var kinds = AssetDatabase.LoadAssetAtPath<Texture2D>(LampKindsPath);
            if (kinds == null) { Debug.LogWarning("[CityLife] brake lamps FAIL: " + LampKindsPath + " is missing (Tools/city/make_lamp_kinds.py)"); return null; }
            var v = new List<Vector3>(); var uv = new List<Vector2>(); var beats = new List<Vector2>(); var tri = new List<int>();
            Material glow = null;
            foreach (var mf in car.GetComponentsInChildren<MeshFilter>(true))
            {
                var mr = mf.GetComponent<MeshRenderer>(); var mesh = mf.sharedMesh;
                if (mr == null || mesh == null || mf.name.StartsWith("Wheel_")) continue;
                var mats = mr.sharedMaterials;
                var toCar = car.worldToLocalMatrix * mf.transform.localToWorldMatrix;
                var verts = mesh.vertices; var uvs = mesh.uv; var norms = mesh.normals;
                if (uvs.Length != verts.Length) continue;
                for (int sm = 0; sm < mesh.subMeshCount && sm < mats.Length; sm++)
                {
                    if (mats[sm] == null || !mats[sm].name.Contains("Optics") || mats[sm].mainTexture == null) continue;
                    var tex = mats[sm].mainTexture;
                    if (!tex.name.EndsWith("_Optics_col")) continue;                                   // the lens kinds fit this lamp atlas only
                    if (!brakeLook.TryGetValue((tex, amber), out glow))
                    {
                        glow = new Material(shader) { name = amber ? "CityCar_TurnLamp" : "CityCar_BrakeLamp" };
                        glow.SetTexture("_BaseMap", tex);
                        glow.SetTexture("_Kinds", kinds);
                        glow.SetFloat("_Amber", amber ? 1f : 0f);
                        brakeLook[(tex, amber)] = glow;
                    }
                    var idx = mesh.GetTriangles(sm);
                    float rear = float.MaxValue, front = float.MinValue;
                    foreach (int i in idx) { float z = toCar.MultiplyPoint3x4(verts[i]).z; rear = Mathf.Min(rear, z); front = Mathf.Max(front, z); }
                    for (int k = 0; k + 2 < idx.Length; k += 3)
                    {
                        Vector3 a = toCar.MultiplyPoint3x4(verts[idx[k]]), b = toCar.MultiplyPoint3x4(verts[idx[k + 1]]), c = toCar.MultiplyPoint3x4(verts[idx[k + 2]]);
                        Vector3 mid = (a + b + c) / 3f;
                        if (!amber && mid.z > rear + 0.35f) continue;                                  // brakes: the lamps at the back
                        if (amber && (mid.x * side < 0.2f || (mid.z > rear + 0.35f && mid.z < front - 0.45f))) continue;   // one side, front and back
                        int at = v.Count;
                        for (int j = 0; j < 3; j++)
                        {
                            int i = idx[k + j];
                            Vector3 n = norms.Length == verts.Length ? toCar.MultiplyVector(norms[i]).normalized : Vector3.back;
                            v.Add(toCar.MultiplyPoint3x4(verts[i]) + n * 0.005f);
                            uv.Add(uvs[i]);
                            beats.Add(new Vector2(beat, 0f));
                        }
                        tri.Add(at); tri.Add(at + 1); tri.Add(at + 2);
                    }
                }
            }
            if (tri.Count == 0 || glow == null) return null;
            var mesh2 = new Mesh { name = "CityCar_" + name };
            mesh2.SetVertices(v); mesh2.SetUVs(0, uv); mesh2.SetUVs(1, beats); mesh2.SetTriangles(tri, 0);
            mesh2.RecalculateNormals(); mesh2.RecalculateBounds();
            var go = new GameObject(name);
            go.transform.SetParent(car, false);
            go.AddComponent<MeshFilter>().sharedMesh = mesh2;
            var r = go.AddComponent<MeshRenderer>();
            r.sharedMaterial = glow;
            r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            r.receiveShadows = false;
            go.SetActive(false);
            return go;
        }

        [Serializable] class LampSpots { public float[] red, amber; }

        /// <summary>Brake lamps (side 0) or one side's turn signals for the city bus (B2083). Its model has no lamp atlas,
        /// so these are small plates just off the model's own red and amber lamps (Tools/city/build_bus_outside.py),
        /// drawn by the cars' CityLife/BrakeGlow look with the color of one spot inside a red or an amber lens of the
        /// cars' atlas (Data/lamp_spots.json, Tools/city/make_lamp_kinds.py). Off until CityCar switches them on.</summary>
        static GameObject BusGlowLamps(Transform bus, string name, bool amber, int side, float beat)
        {
            const string atlasPath = "Assets/Opening/Art/Textures/Car_Optics_col.jpg", spotsPath = "Assets/CityLife/Data/lamp_spots.json";
            var shader = Shader.Find("CityLife/BrakeGlow");
            var kinds = AssetDatabase.LoadAssetAtPath<Texture2D>(LampKindsPath);
            var tex = AssetDatabase.LoadAssetAtPath<Texture2D>(atlasPath);
            if (shader == null || !shader.isSupported || kinds == null || tex == null || !File.Exists(spotsPath))
            { Debug.LogWarning("[CityLife] bus lamps FAIL: the BrakeGlow shader, " + LampKindsPath + ", " + atlasPath + " or " + spotsPath + " is missing"); return null; }
            var spots = JsonUtility.FromJson<LampSpots>(File.ReadAllText(spotsPath));
            float[] spot = amber ? spots.amber : spots.red;
            if (spot == null || spot.Length < 2) { Debug.LogWarning("[CityLife] bus lamps FAIL: no spot in " + spotsPath); return null; }
            if (!brakeLook.TryGetValue((tex, amber), out Material glow))
            {
                glow = new Material(shader) { name = amber ? "CityCar_TurnLamp" : "CityCar_BrakeLamp" };
                glow.SetTexture("_BaseMap", tex);
                glow.SetTexture("_Kinds", kinds);
                glow.SetFloat("_Amber", amber ? 1f : 0f);
                brakeLook[(tex, amber)] = glow;
            }
            var v = new List<Vector3>(); var uv = new List<Vector2>(); var beats = new List<Vector2>(); var tri = new List<int>();
            // a plate facing back (z below 0) or ahead, 7 mm off the lamp it lights
            void Plate(float x, float y, float z, float w, float h)
            {
                int at = v.Count;
                float hw = w * 0.5f, hh = h * 0.5f;
                v.Add(new Vector3(x - hw, y - hh, z)); v.Add(new Vector3(x - hw, y + hh, z)); v.Add(new Vector3(x + hw, y + hh, z)); v.Add(new Vector3(x + hw, y - hh, z));
                for (int q = 0; q < 4; q++) { uv.Add(new Vector2(spot[0], spot[1])); beats.Add(new Vector2(beat, 0f)); }
                if (z < 0f) tri.AddRange(new[] { at, at + 1, at + 2, at, at + 2, at + 3 });
                else tri.AddRange(new[] { at, at + 2, at + 1, at, at + 3, at + 2 });
            }
            if (!amber)
                for (int sd = -1; sd <= 1; sd += 2)
                {
                    Plate(sd * 0.99f, 1.27f, -6.024f, 0.13f, 0.27f);                  // the red lamp at each corner
                    Plate(sd * 0.85f, 2.96f, -6.014f, 0.2f, 0.05f);                   // the high red bars
                }
            else
            {
                Plate(side * 0.99f, 1.6f, -6.024f, 0.13f, 0.18f);                     // the amber lamp at the back
                Plate(side * 0.955f, 0.99f, 6.029f, 0.085f, 0.15f);                   // and beside the headlamp
            }
            var mesh = new Mesh { name = "CityBus_" + name };
            mesh.SetVertices(v); mesh.SetUVs(0, uv); mesh.SetUVs(1, beats); mesh.SetTriangles(tri, 0);
            mesh.RecalculateNormals(); mesh.RecalculateBounds();
            var go = new GameObject(name);
            go.transform.SetParent(bus, false);
            go.AddComponent<MeshFilter>().sharedMesh = mesh;
            var r = go.AddComponent<MeshRenderer>();
            r.sharedMaterial = glow;
            r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            r.receiveShadows = false;
            go.SetActive(false);
            return go;
        }

        static CityCar[] BuildCars(Transform root)
        {
            brakeCars = 0; turnCars = 0; int driven = 0;
            poolMesh = null; poolMat = null; glareMat = null;
            var list = new List<CityCar>();
            for (int k = 0; k < CarPool; k++)
            {
                bool truck = k % 3 == 2;
                string paint = truck ? TruckPaints[(k / 3) % TruckPaints.Length] : TrafficCars[(k - k / 3) % TrafficCars.Length];
                // Two of the pickups are heavy-duty ones hauling a horse trailer (B1979, user, Dec 30, 2026: "For horse
                // trailers, incorporate more heavy duty trucks hauling them").
                bool hauls = truck && (k == 5 || k == 11);
                // One has dual rear wheels, the other single ones (user: "Not all trucks should be dually").
                // Two more are delivery trucks (B2528): the heavy-duty one's cab with a box behind it.
                bool boxed = k == 2 || k == 8;
                string model = boxed ? "VehTruckHD_white" : (hauls ? (k == 5 ? "VehTruckHD_" : "VehTruckHS_") : truck ? "VehTruck_" : "Veh") + paint;
                var prefab = VehicleModel(model);
                if (prefab == null) continue;
                var go = (GameObject)PrefabUtility.InstantiatePrefab(prefab, root);
                PrefabUtility.UnpackPrefabInstance(go, PrefabUnpackMode.Completely, InteractionMode.AutomatedAction);
                go.name = "CityCar_" + (k + 1) + "_" + model;
                go.transform.localPosition = new Vector3(k * 7f, 0f, 0f);
                go.transform.localRotation = Quaternion.identity;
                foreach (var c in go.GetComponentsInChildren<Collider>(true)) UnityEngine.Object.DestroyImmediate(c);
                if (boxed) boxed = CityTruckBuild.Convert(go.transform, k == 2 ? 0 : 2);
                var car = go.AddComponent<CityCar>();
                var wheels = go.GetComponentsInChildren<Transform>(true).Where(t => t.name.StartsWith("Wheel_")).OrderBy(t => t.name, StringComparer.Ordinal).ToList();
                car.wheels = wheels.ToArray();
                car.front = wheels.Select(w => w.name.StartsWith("Wheel_F")).ToArray();
                // Size from the body, in the car's own space (it stands unturned here).
                var rs = go.GetComponentsInChildren<Renderer>(true);
                if (rs.Length > 0)
                {
                    var box = rs[0].bounds;
                    foreach (var r in rs) box.Encapsulate(r.bounds);
                    Vector3 local = box.center - go.transform.position;
                    car.halfWidth = Mathf.Clamp(box.extents.x, 0.7f, 1.3f);
                    car.halfLength = Mathf.Clamp(box.extents.z, 1.6f, 3.2f);
                    var bc = go.AddComponent<BoxCollider>();
                    bc.center = local;
                    bc.size = box.size;
                    var wr = wheels.Count > 0 ? wheels[0].GetComponentInChildren<Renderer>(true) : null;
                    if (wr != null) car.wheelRadius = Mathf.Clamp(wr.bounds.extents.y, 0.25f, 0.6f);
                    float zf = wheels.Where(w => w.name.StartsWith("Wheel_F")).Select(w => w.localPosition.z).DefaultIfEmpty(1.4f).Average();
                    float zr = wheels.Where(w => !w.name.StartsWith("Wheel_F")).Select(w => w.localPosition.z).DefaultIfEmpty(-1.3f).Average();
                    car.wheelbase = Mathf.Clamp(Mathf.Abs(zf - zr), 2f, 4f);
                }
                if (rs.Length > 0)
                {
                    var box = rs[0].bounds;
                    foreach (var r in rs) box.Encapsulate(r.bounds);
                    car.lamps = Lamps(go.transform, box.center - go.transform.position, box.extents);
                }
                car.brakes = BrakeLamps(go.transform);
                if (car.brakes != null) brakeCars++;
                car.turnLeft = TurnLamps(go.transform, -1, k * 0.37f);
                car.turnRight = TurnLamps(go.transform, 1, k * 0.37f);
                if (car.turnLeft != null && car.turnRight != null) turnCars++;
                if (hauls && rs.Length > 0) Hitch(go, car, rs);
                CleanWheels(go.transform);
                if (rs.Length > 0) Plates(go.transform, rs, k);
                if (AtTheWheel(go.transform, k, model, model.StartsWith("VehTruckH"))) driven++;
                if (model.EndsWith("_taxi") && car.lamps != null) CabLight(go.transform, car.lamps.transform);
                // Soft shade under it (B2108), 1 cm over the crosswalk paint, as the parked cars have.
                UnderBody(go.transform, new Vector3(0f, 0.04f, boxed ? CityTruckBuild.Middle : 0f), boxed ? new Vector2(2.1f, CityTruckBuild.HalfLong * 2f - 0.3f) : truck ? new Vector2(1.9f, 5.2f) : new Vector2(1.8f, 4.5f));
                if (boxed)
                {
                    // Longer than the clamps above allow, and its middle is not the cab's: everything moves so the car's own point is in the middle.
                    car.halfWidth = CityTruckBuild.HalfWide + 0.05f; car.halfLength = CityTruckBuild.HalfLong; car.wheelbase = 4.24f;
                    Vector3 shift = Vector3.back * CityTruckBuild.Middle;
                    foreach (Transform t in go.transform) t.localPosition += shift;
                    var solid = go.GetComponent<BoxCollider>();
                    if (solid != null) { solid.center = new Vector3(0f, 1.75f, 0f); solid.size = new Vector3(2.4f, 2.8f, CityTruckBuild.HalfLong * 2f); }
                }
                car.engine = Engine(go);
                var rb = go.AddComponent<Rigidbody>();
                rb.isKinematic = true;
                rb.useGravity = false;
                foreach (var t in go.GetComponentsInChildren<Transform>(true)) t.gameObject.layer = 2;
                go.SetActive(false);
                list.Add(car);
            }
            Debug.Log($"[CityLife] {list.Count} cars built, {brakeCars} with brake lamps, {turnCars} with turn signals, {driven} with a driver, {passengers} passengers");
            if (driven < list.Count) Debug.LogWarning($"[CityLife] car drivers FAIL: {list.Count - driven} cars have nobody at the wheel");
            return list.ToArray();
        }

        /// <summary>Hitches a horse trailer behind a traffic pickup: the model the player's own rig uses, on the tow
        /// ball just behind the back bumper, following the truck through turns (Trailer.TowedTrailer).</summary>
        static void Hitch(GameObject go, CityCar car, Renderer[] truckParts)
        {
            var tp = AssetDatabase.LoadAssetAtPath<GameObject>("Assets/Trailer/Resources/Trailer/HorseTrailer.fbx");
            if (tp == null) { Debug.LogWarning("[CityLife] no horse trailer model"); return; }
            var box = truckParts[0].bounds;
            foreach (var r in truckParts) box.Encapsulate(r.bounds);
            float back = box.min.z - go.transform.position.z;                 // the back bumper, in the truck's own space
            var tr = (GameObject)PrefabUtility.InstantiatePrefab(tp, go.transform);
            PrefabUtility.UnpackPrefabInstance(tr, PrefabUnpackMode.Completely, InteractionMode.AutomatedAction);
            tr.name = "HorseTrailer";
            tr.transform.localPosition = new Vector3(0f, 0f, back - 0.15f);
            tr.transform.localRotation = Quaternion.identity;
            foreach (var c in tr.GetComponentsInChildren<Collider>(true)) UnityEngine.Object.DestroyImmediate(c);
            var tb = tr.AddComponent<BoxCollider>();
            tb.center = new Vector3(0f, 1.55f, -3.5f);
            tb.size = new Vector3(2.0f, 2.2f, 4.0f);
            var tow = tr.AddComponent<Trailer.TowedTrailer>();
            tow.tow = go.transform;
            tow.hitchBack = 0.15f - back;
            var axles = tr.GetComponentsInChildren<Transform>(true).Where(t => t.name.StartsWith("Axle")).ToArray();
            tow.axles = axles;
            if (axles.Length > 0) tow.axleBack = Mathf.Abs(axles.Average(t => tr.transform.InverseTransformPoint(t.position).z));
            car.tail = 5.7f;                                                    // tongue and body behind the bumper
            Debug.Log($"[CityLife] {go.name} hauls a horse trailer, tow ball {tow.hitchBack:0.00} m back, axles {tow.axleBack:0.00} m behind it");
        }

        static Material headMat, tailMat, busHead, busTail;

        static Mesh busBeams;

        /// <summary>Four round lamps on the bus's nose, looking ahead.</summary>
        static Mesh BusBeams()
        {
            const int Sides = 16;
            var v = new List<Vector3>(); var uv = new List<Vector2>(); var t = new List<int>();
            foreach (float x in new[] { -0.805f, -0.635f, 0.635f, 0.805f })
            {
                int at = v.Count;
                var mid = new Vector3(x, 0.99f, 6.0295f);
                v.Add(mid); uv.Add(new Vector2(0.5f, 0.5f));
                for (int k = 0; k < Sides; k++)
                {
                    float q = Mathf.PI * 2f * k / Sides;
                    v.Add(mid + new Vector3(Mathf.Cos(q), Mathf.Sin(q), 0f) * 0.068f);
                    uv.Add(new Vector2(0.5f + Mathf.Cos(q) * 0.49f, 0.5f + Mathf.Sin(q) * 0.49f));
                    t.AddRange(new[] { at, at + 1 + k, at + 1 + (k + 1) % Sides });           // seen from ahead of the bus
                }
            }
            var mesh = new Mesh { name = "CityBus_Beams" };
            mesh.SetVertices(v); mesh.SetUVs(0, uv); mesh.SetTriangles(t, 0);
            mesh.RecalculateNormals(); mesh.RecalculateBounds();
            return mesh;
        }

        /// <summary>A lit sealed-beam headlamp seen from ahead (B2345): the white-hot bulb, its light spread in the reflector, the fluted
        /// glass and a darker rim. Each beam was one flat cream disc.</summary>
        static Texture2D BeamPicture()
        {
            const string dir = "Assets/CityLife/Generated", path = dir + "/Bus_Beam.png";
            if (!File.Exists(path))
            {
                Directory.CreateDirectory(dir);
                const int N = 64;
                var tex = new Texture2D(N, N, TextureFormat.RGBA32, false);
                var px = new Color[N * N];
                for (int y = 0; y < N; y++)
                    for (int x = 0; x < N; x++)
                    {
                        float a = (x + 0.5f) / N * 2f - 1f, b = (y + 0.5f) / N * 2f - 1f, d = Mathf.Sqrt(a * a + b * b);
                        float flute = 0.90f + 0.10f * Mathf.Cos(a * 30f);
                        float k = (0.50f + 0.50f * Mathf.Exp(-d * d * 7f)) * Mathf.Lerp(flute, 1f, Mathf.Exp(-d * d * 12f));
                        k *= Mathf.Lerp(1f, 0.42f, Mathf.InverseLerp(0.80f, 0.97f, d));
                        px[y * N + x] = new Color(k, k * Mathf.Lerp(0.93f, 1f, k), k * Mathf.Lerp(0.78f, 1f, k), 1f);
                    }
                tex.SetPixels(px); tex.Apply();
                File.WriteAllBytes(path, tex.EncodeToPNG());
                UnityEngine.Object.DestroyImmediate(tex);
                AssetDatabase.ImportAsset(path);
                if (AssetImporter.GetAtPath(path) is TextureImporter ti) { ti.wrapMode = TextureWrapMode.Clamp; ti.SaveAndReimport(); }
            }
            return AssetDatabase.LoadAssetAtPath<Texture2D>(path);
        }

        /// <summary>Head and tail lamps (B1054), switched on after dark by CityCar. They were glowing cards at the corners of
        /// the car, 25 cm in front of the headlamps (B2170): now each car's own lenses are lit, with their glass and
        /// reflectors showing.</summary>
        static GameObject Lamps(Transform car, Vector3 c, Vector3 e, bool bus = false)
        {
            var unlit = Shader.Find("Universal Render Pipeline/Unlit");
            if (unlit == null) return null;
            var root = new GameObject("Lamps").transform;
            root.SetParent(car, false);
            if (bus)                                                                    // its model has no lamp glass: cards on the flat ends
            {
                if (busHead == null)
                {
                    busHead = new Material(unlit) { name = "CityBus_HeadLamp" };
                    busHead.SetColor("_BaseColor", new Color(1.9f, 1.8f, 1.56f));     // as bright as the cars' lamps, so they glare a little
                    var beam = BeamPicture();
                    if (beam != null) busHead.SetTexture("_BaseMap", beam);
                    busTail = new Material(unlit) { name = "CityBus_TailLamp" };
                    busTail.SetColor("_BaseColor", new Color(0.85f, 0.05f, 0.04f));
                }
                // B2275: the two round beams each side, lit in their bowls, and the red lamps at the back. They were bright
                // rectangles 5 cm in front of the bus, over the turn signals. Places from Tools/city/build_bus_outside.py.
                if (busBeams == null) busBeams = BusBeams();
                var beams = new GameObject("Beams");
                beams.transform.SetParent(root, false);
                beams.transform.localPosition = c;
                beams.AddComponent<MeshFilter>().sharedMesh = busBeams;
                var br = beams.AddComponent<MeshRenderer>();
                br.sharedMaterial = busHead;
                br.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                br.receiveShadows = false;
                BusMarkers(root, c, unlit);
                BusSpill(root, c);
                for (int side = -1; side <= 1; side += 2)
                    Quad(root, busTail, c + new Vector3(side * 0.99f, 1.27f, -6.021f), 0f, new Vector2(0.13f, 0.27f));
            }
            else if (!Lenses(car, root, unlit, true) || !Lenses(car, root, unlit, false)) Debug.LogWarning($"[CityLife] car lamps FAIL: no lenses found on {car.name}");
            // The headlights' light on the road ahead (B2059): on with the lamps, from dusk to dawn.
            var pool = PoolMesh();
            if (pool != null)
            {
                var pg = new GameObject("HeadlightPool");
                pg.transform.SetParent(root, false);
                pg.transform.localPosition = new Vector3(c.x, 0.04f, c.z + e.z + 0.1f);
                pg.AddComponent<MeshFilter>().sharedMesh = pool;
                var pr = pg.AddComponent<MeshRenderer>();
                pr.sharedMaterial = poolMat;
                pr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                pr.receiveShadows = false;
                pr.lightProbeUsage = UnityEngine.Rendering.LightProbeUsage.Off;
            }
            Glare(root, c, bus);
            root.gameObject.SetActive(false);
            return root.gameObject;
        }

        static Mesh markerMesh, busSpillMesh;
        static Material markerAmber, markerRed, busSpillMat;

        /// <summary>A bus's small marker lamps and the way each shines (B2477), on the lenses that Tools/city/build_bus_outside.py
        /// gives it: five amber ones over the route sign, one on each side at the front, red ones at the back.</summary>
        static readonly (Vector3 at, Vector3 way, Vector2 size, bool red)[] MarkerLamps =
        {
            (new Vector3(-0.92f, 3.055f, 6.0215f), Vector3.forward, new Vector2(0.084f, 0.027f), false),
            (new Vector3(-0.165f, 3.055f, 6.0215f), Vector3.forward, new Vector2(0.084f, 0.027f), false),
            (new Vector3(0f, 3.055f, 6.0215f), Vector3.forward, new Vector2(0.084f, 0.027f), false),
            (new Vector3(0.165f, 3.055f, 6.0215f), Vector3.forward, new Vector2(0.084f, 0.027f), false),
            (new Vector3(0.92f, 3.055f, 6.0215f), Vector3.forward, new Vector2(0.084f, 0.027f), false),
            (new Vector3(-1.2655f, 1.47f, 5.74f), Vector3.left, new Vector2(0.108f, 0.04f), false), (new Vector3(1.2655f, 1.47f, 5.74f), Vector3.right, new Vector2(0.108f, 0.04f), false),
            (new Vector3(-1.2655f, 1.47f, -5.72f), Vector3.left, new Vector2(0.108f, 0.04f), true), (new Vector3(1.2655f, 1.47f, -5.72f), Vector3.right, new Vector2(0.108f, 0.04f), true),
            (new Vector3(-0.85f, 2.96f, -6.0065f), Vector3.back, new Vector2(0.2f, 0.046f), true), (new Vector3(0.85f, 2.96f, -6.0065f), Vector3.back, new Vector2(0.2f, 0.046f), true),
        };

        static void BusMarkers(Transform root, Vector3 c, Shader unlit)
        {
            if (markerMesh == null || markerAmber == null)
            {
                markerAmber = new Material(unlit) { name = "CityBus_MarkerAmber" };
                markerAmber.SetColor("_BaseColor", new Color(1.5f, 0.52f, 0.03f));
                markerRed = new Material(unlit) { name = "CityBus_MarkerRed" };
                markerRed.SetColor("_BaseColor", new Color(0.95f, 0.05f, 0.04f));
                var v = new List<Vector3>(); var n = new List<Vector3>(); var t = new[] { new List<int>(), new List<int>() };
                foreach (var (at, way, size, red) in MarkerLamps)
                {
                    Vector3 right = Vector3.Cross(Vector3.up, -way) * (size.x * 0.5f), up = Vector3.up * (size.y * 0.5f);
                    int i = v.Count;
                    v.AddRange(new[] { at - right - up, at + right - up, at + right + up, at - right + up });
                    for (int k = 0; k < 4; k++) n.Add(way);
                    t[red ? 1 : 0].AddRange(new[] { i, i + 2, i + 1, i, i + 3, i + 2 });           // clockwise seen from where it shines
                }
                markerMesh = new Mesh { name = "CityBus_Markers", subMeshCount = 2 };
                markerMesh.SetVertices(v); markerMesh.SetNormals(n); markerMesh.SetTriangles(t[0], 0); markerMesh.SetTriangles(t[1], 1);
                markerMesh.RecalculateBounds();
            }
            OnBus(root, "Markers", c, markerMesh, markerAmber, markerRed);
        }

        /// <summary>The light of the bus's windows and doors on the street beside it (B2477), drawn by CityLife/BusSpill. The bus
        /// stood lit from end to end on a street that showed none of it.</summary>
        static void BusSpill(Transform root, Vector3 c)
        {
            if (busSpillMesh == null || busSpillMat == null)
            {
                var shader = Shader.Find("CityLife/BusSpill");
                if (shader == null || !shader.isSupported) { Debug.LogWarning("[CityLife] bus window light FAIL: the CityLife/BusSpill shader did not compile"); return; }
                busSpillMat = GroundLight(shader, "CityBus_WindowLight");
                var asphalt = AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/World/Art/Textures/Town/city_asphalt_diff.jpg");
                if (asphalt != null) busSpillMat.SetTexture("_Road", asphalt);
                const float Side = 1.27f, Wide = 5.1f, Long = 7.4f;
                const int Across = 17, Rows = 6;                                       // 30 cm a step, so the curb's edge is close to where it lifts
                var v = new List<Vector3>(); var uv = new List<Vector2>(); var side = new List<Vector2>(); var t = new List<int>();
                foreach (float sd in new[] { -1f, 1f })
                {
                    int first = v.Count;
                    for (int a = 0; a <= Across; a++)
                        for (int r = 0; r <= Rows; r++)
                        {
                            float o = Wide * a / Across, z = Mathf.Lerp(-Long, Long, r / (float)Rows);
                            v.Add(new Vector3(sd * (Side + o), 0f, z)); uv.Add(new Vector2(o, z)); side.Add(new Vector2(sd > 0f ? 1f : 0f, 0f));
                            if (a == Across || r == Rows) continue;
                            int i = first + a * (Rows + 1) + r, j = i + Rows + 1;
                            t.AddRange(new[] { i, i + 1, j, j, i + 1, j + 1 });
                        }
                }
                busSpillMesh = new Mesh { name = "CityBus_WindowLight" };
                busSpillMesh.SetVertices(v); busSpillMesh.SetUVs(0, uv); busSpillMesh.SetUVs(1, side); busSpillMesh.SetTriangles(t, 0);
                busSpillMesh.RecalculateNormals(); busSpillMesh.RecalculateBounds();
                var box = busSpillMesh.bounds; box.Expand(new Vector3(0f, 0.6f, 0f)); busSpillMesh.bounds = box;      // the shader lifts it over the curb
            }
            OnBus(root, "WindowLight", new Vector3(c.x, 0.04f, c.z), busSpillMesh, busSpillMat);
        }

        static void OnBus(Transform root, string name, Vector3 at, Mesh mesh, params Material[] mats)
        {
            var go = new GameObject(name) { layer = 2 };
            go.transform.SetParent(root, false);
            go.transform.localPosition = at;
            go.AddComponent<MeshFilter>().sharedMesh = mesh;
            var r = go.AddComponent<MeshRenderer>();
            r.sharedMaterials = mats;
            r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            r.receiveShadows = false;
            r.lightProbeUsage = UnityEngine.Rendering.LightProbeUsage.Off;
            r.reflectionProbeUsage = UnityEngine.Rendering.ReflectionProbeUsage.Off;
        }

        static Material glareMat;

        /// <summary>The halo an eye sees around lit lamps (B2408), one mesh for the four of a car or bus, drawn by
        /// CityLife/LampGlare. A car's lamps are where its lit lenses are, a bus's where BusBeams and its tail lamps are.</summary>
        static void Glare(Transform root, Vector3 c, bool bus)
        {
            if (glareMat == null)
            {
                var shader = Shader.Find("CityLife/LampGlare");
                if (shader == null || !shader.isSupported) { Debug.LogWarning("[CityLife] lamp glare FAIL: the CityLife/LampGlare shader did not compile"); return; }
                glareMat = new Material(shader) { name = "CityCar_LampGlare" };
            }
            var lamps = new List<(Vector3 at, bool red)>();
            var v = new List<Vector3>(); var n = new List<Vector3>(); var uv = new List<Vector2>(); var kind = new List<Vector2>(); var t = new List<int>();
            void Halo(Vector3 at, Vector3 way, Vector2 what)
            {
                int k = v.Count;
                foreach (var corner in new[] { new Vector2(-1f, -1f), new Vector2(-1f, 1f), new Vector2(1f, 1f), new Vector2(1f, -1f) })
                { v.Add(at); n.Add(way); uv.Add(corner); kind.Add(what); }
                t.AddRange(new[] { k, k + 1, k + 2, k, k + 2, k + 3 });
            }
            if (bus)
                foreach (float side in new[] { -1f, 1f }) { lamps.Add((c + new Vector3(side * 0.72f, 0.99f, 6.04f), false)); lamps.Add((c + new Vector3(side * 0.99f, 1.27f, -6.03f), true)); }
            else
                foreach (var mf in root.GetComponentsInChildren<MeshFilter>(true))
                {
                    bool red = mf.name == "TailLamps";
                    if (!red && mf.name != "HeadLamps") continue;
                    foreach (bool left in new[] { true, false })
                    {
                        var own = mf.sharedMesh.vertices.Where(q => q.x < c.x == left).ToArray();
                        if (own.Length == 0) continue;
                        // across from the middle of the glass, as far out as the glass goes
                        lamps.Add((new Vector3(own.Average(q => q.x), own.Average(q => q.y), red ? own.Min(q => q.z) : own.Max(q => q.z)), red));
                    }
                }
            if (lamps.Count == 0) { Debug.LogWarning($"[CityLife] lamp glare FAIL: no lamps on {root.parent.name}"); return; }
            foreach (var (at, red) in lamps) Halo(at, red ? Vector3.back : Vector3.forward, new Vector2(red ? 0.38f : 0.62f, red ? 1f : 0f));
            if (bus) foreach (var (at, way, _, red) in MarkerLamps) Halo(c + at + way * 0.005f, way, new Vector2(0.17f, red ? 3f : 2f));
            var mesh = new Mesh { name = "LampGlare" };
            mesh.SetVertices(v); mesh.SetNormals(n); mesh.SetUVs(0, uv); mesh.SetUVs(1, kind); mesh.SetTriangles(t, 0);
            mesh.RecalculateBounds();
            var box = mesh.bounds; box.Expand(2.5f); mesh.bounds = box;                 // the shader spreads each lamp's points out
            var go = new GameObject("LampGlare") { layer = 2 };
            go.transform.SetParent(root, false);
            go.AddComponent<MeshFilter>().sharedMesh = mesh;
            var r = go.AddComponent<MeshRenderer>();
            r.sharedMaterial = glareMat;
            r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            r.receiveShadows = false;
            r.lightProbeUsage = UnityEngine.Rendering.LightProbeUsage.Off;
            r.reflectionProbeUsage = UnityEngine.Rendering.ReflectionProbeUsage.Off;
        }

        /// <summary>A copy of the car's headlamp or tail lamp glass, 3 mm off it, drawn bright in the lamp picture itself.</summary>
        static bool Lenses(Transform car, Transform root, Shader unlit, bool ahead)
        {
            var v = new List<Vector3>(); var uv = new List<Vector2>(); var tri = new List<int>();
            Texture picture = null;
            foreach (var mf in car.GetComponentsInChildren<MeshFilter>(true))
            {
                var mr = mf.GetComponent<MeshRenderer>(); var mesh = mf.sharedMesh;
                if (mr == null || mesh == null || mf.name.StartsWith("Wheel_")) continue;
                var mats = mr.sharedMaterials;
                var toCar = car.worldToLocalMatrix * mf.transform.localToWorldMatrix;
                var verts = mesh.vertices; var uvs = mesh.uv;
                if (uvs.Length != verts.Length) continue;
                for (int sm = 0; sm < mesh.subMeshCount && sm < mats.Length; sm++)
                {
                    if (mats[sm] == null || !mats[sm].name.Contains("Optics") || mats[sm].mainTexture == null) continue;
                    var idx = mesh.GetTriangles(sm);
                    for (int k = 0; k + 2 < idx.Length; k += 3)
                    {
                        Vector3 a = toCar.MultiplyPoint3x4(verts[idx[k]]), b = toCar.MultiplyPoint3x4(verts[idx[k + 1]]), c = toCar.MultiplyPoint3x4(verts[idx[k + 2]]);
                        Vector3 mid = (a + b + c) / 3f, n = Vector3.Cross(b - a, c - a).normalized;
                        // The lenses at that end, over the bumper (fog lamps stay off), and not the clearance lamps on a roof.
                        if (ahead ? mid.z < 1f || n.z < 0.05f : mid.z > -1f || n.z > -0.05f) continue;
                        if (mid.y < 0.55f || mid.y > 1.35f || Mathf.Abs(mid.x) < 0.2f) continue;
                        picture = mats[sm].mainTexture;
                        foreach (int i in new[] { idx[k], idx[k + 1], idx[k + 2] })
                        { tri.Add(v.Count); v.Add(toCar.MultiplyPoint3x4(verts[i]) + n * 0.003f); uv.Add(uvs[i]); }
                    }
                }
            }
            if (tri.Count == 0) return false;
            var look = ahead ? headMat : tailMat;
            if (look == null)
            {
                look = new Material(unlit) { name = ahead ? "CityCar_HeadLamp" : "CityCar_TailLamp" };
                look.SetColor("_BaseColor", ahead ? new Color(2.1f, 1.95f, 1.6f) : new Color(1.15f, 0.2f, 0.16f));
                look.SetTexture("_BaseMap", picture);
                if (ahead) headMat = look; else tailMat = look;
            }
            var lens = new Mesh { name = ahead ? "HeadLamps" : "TailLamps" };
            lens.SetVertices(v); lens.SetUVs(0, uv); lens.SetTriangles(tri, 0);
            lens.RecalculateNormals(); lens.RecalculateBounds();
            var go = new GameObject(lens.name);
            go.transform.SetParent(root, false);
            go.AddComponent<MeshFilter>().sharedMesh = lens;
            var r = go.AddComponent<MeshRenderer>();
            r.sharedMaterial = look;
            r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            r.receiveShadows = false;
            return true;
        }

        static Mesh poolMesh;
        static Material poolMat;

        /// <summary>The patch of headlight on the road (B2059): 15 m long ahead of the bumper, 2 m wide at the bumper and
        /// 6.8 m at its far end, flat, drawn by CityLife/LightPool. One mesh for every car.</summary>
        static Mesh PoolMesh()
        {
            if (poolMesh != null && poolMat != null) return poolMesh;
            var shader = Shader.Find("CityLife/LightPool");
            if (shader == null || !shader.isSupported) { Debug.LogWarning("[CityLife] headlight pools FAIL: the CityLife/LightPool shader did not compile"); return null; }
            poolMat = new Material(shader) { name = "CityCar_HeadlightPool" };
            var asphalt = AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/World/Art/Textures/Town/city_asphalt_diff.jpg");
            if (asphalt != null) poolMat.SetTexture("_Road", asphalt);                       // the stones it lights (B2304)
            else Debug.LogWarning("[CityLife] headlight pools: the asphalt picture is missing, so they stay plain");
            var v = new List<Vector3>(); var uv = new List<Vector2>(); var t = new List<int>();
            const int rows = 6;
            for (int k = 0; k <= rows; k++)
            {
                float f = k / (float)rows, hw = Mathf.Lerp(1.0f, 3.4f, f);
                v.Add(new Vector3(-hw, 0f, 15f * f)); uv.Add(new Vector2(-1f, f));
                v.Add(new Vector3(hw, 0f, 15f * f)); uv.Add(new Vector2(1f, f));
                if (k > 0) { int a = 2 * (k - 1); t.AddRange(new[] { a, a + 2, a + 1, a + 1, a + 2, a + 3 }); }
            }
            poolMesh = new Mesh { name = "CityCar_HeadlightPool" };
            poolMesh.SetVertices(v); poolMesh.SetUVs(0, uv); poolMesh.SetTriangles(t, 0);
            poolMesh.RecalculateNormals(); poolMesh.RecalculateBounds();
            return poolMesh;
        }

        static void Quad(Transform parent, Material mat, Vector3 at, float yaw, Vector2 size)
        {
            var q = GameObject.CreatePrimitive(PrimitiveType.Quad);
            UnityEngine.Object.DestroyImmediate(q.GetComponent<Collider>());
            q.name = mat.name;
            q.transform.SetParent(parent, false);
            q.transform.localPosition = at;
            q.transform.localRotation = Quaternion.Euler(0f, yaw, 0f);
            q.transform.localScale = new Vector3(size.x, size.y, 1f);
            var r = q.GetComponent<MeshRenderer>();
            r.sharedMaterial = mat;
            r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            r.receiveShadows = false;
        }

        static readonly Dictionary<Mesh, Mesh> cleanBodies = new Dictionary<Mesh, Mesh>();

        /// <summary>The car pack's body meshes carry little slivers of painted metal inside the wheels' spokes, which stood
        /// still while the wheels turned (B2141). Traffic and parked cars share one copy of each body without them.</summary>
        internal static void CleanWheels(Transform car)
        {
            var hubs = car.GetComponentsInChildren<Renderer>(true).Where(r => r.name.StartsWith("Wheel_")).Select(r => car.InverseTransformPoint(r.bounds.center)).ToList();
            if (hubs.Count == 0) return;
            foreach (var mf in car.GetComponentsInChildren<MeshFilter>(true))
            {
                var mesh = mf.sharedMesh;
                if (mesh == null || !mf.name.EndsWith("Body")) continue;
                if (!cleanBodies.TryGetValue(mesh, out var clean))
                {
                    var at = car.worldToLocalMatrix * mf.transform.localToWorldMatrix;
                    var inHub = mesh.vertices.Select(v =>
                    {
                        Vector3 p = at.MultiplyPoint3x4(v);
                        return hubs.Any(h => p.x * h.x > 0f && Mathf.Abs(p.x) > Mathf.Abs(h.x) - 0.01f && new Vector2(p.z - h.z, p.y - h.y).sqrMagnitude < 0.3f * 0.3f);
                    }).ToArray();
                    clean = UnityEngine.Object.Instantiate(mesh);
                    clean.name = mesh.name + "_CleanWheels";
                    int cut = 0;
                    for (int s = 0; s < mesh.subMeshCount; s++)
                    {
                        var all = mesh.GetTriangles(s); var keep = new List<int>(all.Length);
                        for (int i = 0; i < all.Length; i += 3)
                            if (inHub[all[i]] && inHub[all[i + 1]] && inHub[all[i + 2]]) cut++;
                            else { keep.Add(all[i]); keep.Add(all[i + 1]); keep.Add(all[i + 2]); }
                        clean.SetTriangles(keep, s);
                    }
                    if (cut == 0) { UnityEngine.Object.DestroyImmediate(clean); clean = mesh; }
                    Debug.Log($"[CityLife] {mesh.name}: {cut} slivers taken out of the wheels");
                    cleanBodies[mesh] = clean;
                }
                mf.sharedMesh = clean;
            }
        }

        static readonly string[] DriverNames = { "Male_Adult_09", "Female_Adult_15", "Male_Adult_17", "Female_Adult_02" };
        static MeshFilter[] driverParts;
        static int passengers;
        static Material taxiDoor, taxiRoof, clearGlass;
        static readonly Dictionary<string, Material> driverLook = new Dictionary<string, Material>();

        /// <summary>The driver of a car in traffic (B2141): one of four people from Art/Car_Drivers.fbx
        /// (Tools/city/build_car_drivers.py), posed with both hands on the wheel, in the pictures the townsfolk already
        /// use, drawn to about 45 m. Cabs also get their roof sign and door lettering.</summary>
        static bool AtTheWheel(Transform car, int k, string make, bool heavy)
        {
            bool taxi = make.EndsWith("_taxi");
            if (driverParts == null)
            {
                var model = AssetDatabase.LoadAssetAtPath<GameObject>("Assets/CityLife/Art/Car_Drivers.fbx");
                driverParts = model != null ? model.GetComponentsInChildren<MeshFilter>(true) : new MeshFilter[0];
                var riders = AssetDatabase.LoadAssetAtPath<GameObject>("Assets/CityLife/Art/Car_Passengers.fbx");
                if (riders != null) driverParts = driverParts.Concat(riders.GetComponentsInChildren<MeshFilter>(true)).ToArray();
                else Debug.LogWarning("[CityLife] car passengers FAIL: no Car_Passengers.fbx");
                var signs = AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/CityLife/Art/Taxi_Signs.png");
                var lit = Shader.Find("Universal Render Pipeline/Lit");
                if (signs != null && lit != null)
                {
                    Material Sign(string name)
                    {
                        var m = new Material(lit) { name = name };
                        m.SetTexture("_BaseMap", signs);
                        m.SetFloat("_Smoothness", 0.4f);
                        m.SetFloat("_AlphaClip", 1f); m.SetFloat("_Cutoff", 0.5f); m.EnableKeyword("_ALPHATEST_ON");
                        m.renderQueue = (int)UnityEngine.Rendering.RenderQueue.AlphaTest;
                        return m;
                    }
                    taxiDoor = Sign("CityCab_Doors");
                    taxiRoof = Sign("CityCab_Roof");                                   // lit from inside, seen most after dark
                    taxiRoof.SetTexture("_EmissionMap", signs);
                    taxiRoof.SetColor("_EmissionColor", new Color(0.34f, 0.31f, 0.24f));
                    taxiRoof.EnableKeyword("_EMISSION");
                    taxiRoof.globalIlluminationFlags = MaterialGlobalIlluminationFlags.None;
                }
            }
            MeshRenderer Part(Transform parent, string name, Material mat)
            {
                var part = driverParts.FirstOrDefault(f => f != null && f.name == name);
                if (part == null || mat == null) return null;
                var go = UnityEngine.Object.Instantiate(part.gameObject, parent);
                go.name = name;
                go.transform.localPosition = Vector3.zero;
                var mr = go.GetComponent<MeshRenderer>();
                mr.sharedMaterials = Enumerable.Repeat(mat, Mathf.Max(1, part.sharedMesh.subMeshCount)).ToArray();
                mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                return mr;
            }
            if (taxi) { Part(car, "Taxi_Doors", taxiDoor); Part(car, "Taxi_Roof", taxiRoof); }
            int drives = (k * 3 + k / 4) % DriverNames.Length;
            // The people were posed for the SUV. The pickup's cab is 23.5 cm farther forward and the heavy-duty one's is higher
            // too; the lower cars seat them lower and farther back, under the roof, and the minivan well forward (B2170).
            // What sinks under the cabin's floor there is out of sight.
            string kind = make.Split('_')[0];
            Vector3 front = heavy ? new Vector3(-0.03f, 0.205f, 0.33f) : kind == "VehTruck" ? new Vector3(0f, 0f, 0.235f)
                               : kind == "VehSedan" || kind == "VehWagon" ? new Vector3(0f, -0.285f, -0.18f) : kind == "VehHatch" ? new Vector3(0.04f, -0.3f, -0.1f)
                               : kind == "VehVan" ? new Vector3(0.02f, 0.03f, 0.48f) : Vector3.zero;
            bool Seat(string role, string who, Vector3 at, float far)
            {
                var person = AssetDatabase.LoadAssetAtPath<GameObject>($"{People.EditorTools.PeopleBuilder.PrefabDir}/Background_{who}.prefab");
                if (person == null) return false;
                var seat = new GameObject(role == "Driver" ? role : "Passenger").transform;
                seat.SetParent(car, false);
                seat.localPosition = at;
                var shown = new List<Renderer>();
                foreach (string part in new[] { "body", "head", "opacity" })
                {
                    string key = who + "_" + part;
                    if (!driverLook.TryGetValue(key, out var mat))
                        driverLook[key] = mat = person.GetComponentsInChildren<Renderer>(true).SelectMany(r => r.sharedMaterials).FirstOrDefault(m => m != null && m.name.Contains("_" + part));
                    var mr = Part(seat, role + "_" + key, mat);
                    if (mr != null) shown.Add(mr);
                }
                if (shown.Count < 2) { UnityEngine.Object.DestroyImmediate(seat.gameObject); return false; }      // a body and a head at least
                var lod = seat.gameObject.AddComponent<LODGroup>();
                lod.SetLODs(new[] { new LOD(far, shown.ToArray()) });
                lod.RecalculateBounds();
                return true;
            }
            if (!Seat("Driver", DriverNames[drives], front, 0.011f)) return false;
            // About two cars in three carry somebody else too (B2510): a grown-up beside the driver, children in the back, and a cab's fare
            // in the back. Every car had its driver alone in it. The bodies were made in the SUV's front passenger seat; the back
            // seat is this far behind the front one (measured in the models), and the right side is where they already sit.
            float back = kind == "VehVan" ? 1.2f : kind == "VehTruck" ? 0.6f : kind == "VehSedan" || kind == "VehWagon" ? 0.88f : 0.8f;
            bool low = kind == "VehSedan" || kind == "VehWagon" || kind == "VehHatch";
            Vector3 rear = front - Vector3.forward * back, child = rear + Vector3.up * (low ? 0.07f : 0f), left = Vector3.left * 0.84f;
            string other = DriverNames[(drives + 1 + k % 3) % DriverNames.Length];
            int load = (k * 5 + k / 3) % 6;
            int wanted = 0, seated = 0;
            void Ride(string who, Vector3 at) { wanted++; if (Seat("Rider", who, at, 0.016f)) seated++; }
            if (taxi) { if (load != 0) Ride(other, rear); }
            else if (heavy) { if (k % 2 == 1) Ride(other, front); }
            else if (load == 1 || load == 4) Ride(other, front);
            else if (load == 2) { Ride(other, front); Ride("Female_Child_01", child); }
            else if (load == 3) { Ride("Male_Child_02", child); if (kind != "VehTruck") Ride("Female_Child_01", child + left); }
            passengers += seated;
            if (seated < wanted) Debug.LogWarning($"[CityLife] car passengers FAIL: {wanted - seated} missing in {make}");
            // Glass a little clearer than the parked cars', or nobody could be seen behind it.
            foreach (var r in car.GetComponentsInChildren<Renderer>(true))
            {
                if (r.sharedMaterials.Length != 1 || r.sharedMaterial == null || !r.sharedMaterial.name.EndsWith("_Glass")) continue;
                if (clearGlass == null)
                {
                    clearGlass = new Material(r.sharedMaterial) { name = "CityCar_ClearGlass" };
                    var c = clearGlass.GetColor("_BaseColor"); c.a = 0.46f;
                    clearGlass.SetColor("_BaseColor", c);
                }
                r.sharedMaterial = clearGlass;
            }
            return true;
        }

        static Material cabLight;
        static Mesh cabGlow;

        /// <summary>The cab's roof sign lit from inside after dark (B2486): its own plastic faces again, 1.5 mm out, in the
        /// picture of the lit sign (Tools/city/build_car_drivers.py), with a small warm halo ahead and behind. It lives under
        /// the car's lamps, so it is on with them. The sign kept its faint daytime glow all night and stood there dark.</summary>
        static void CabLight(Transform car, Transform root)
        {
            var roof = car.GetComponentsInChildren<MeshFilter>(true).FirstOrDefault(f => f.name == "Taxi_Roof");
            var picture = AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/CityLife/Art/Taxi_Light.png");
            var unlit = Shader.Find("Universal Render Pipeline/Unlit");
            if (roof == null || picture == null || unlit == null) { Debug.LogWarning("[CityLife] cab light FAIL: the roof sign, Taxi_Light.png or the Unlit shader is missing"); return; }
            if (cabLight == null)
            {
                cabLight = new Material(unlit) { name = "CityCab_RoofLight" };
                cabLight.SetTexture("_BaseMap", picture);
                cabLight.SetColor("_BaseColor", new Color(1.15f, 1.12f, 1.05f));
            }
            var from = roof.sharedMesh;
            var to = root.worldToLocalMatrix * roof.transform.localToWorldMatrix;
            var uv = from.uv;
            var v = from.vertices.Select(q => to.MultiplyPoint3x4(q)).ToArray();
            var n = from.normals.Select(q => to.MultiplyVector(q).normalized).ToArray();
            var tri = new List<int>();
            var all = from.triangles;
            for (int i = 0; i < all.Length; i += 3)                                    // not the dark base under it
                if (uv[all[i]].x > 0.255f && uv[all[i + 1]].x > 0.255f && uv[all[i + 2]].x > 0.255f) tri.AddRange(new[] { all[i], all[i + 1], all[i + 2] });
            if (tri.Count == 0) { Debug.LogWarning("[CityLife] cab light FAIL: no lit face found on the roof sign"); return; }
            var box = new Bounds(v[tri[0]], Vector3.zero);
            foreach (int i in tri) box.Encapsulate(v[i]);
            var mesh = new Mesh { name = "Taxi_RoofLight" };
            mesh.vertices = v.Select((q, i) => q + n[i] * 0.0015f).ToArray();
            mesh.normals = n; mesh.uv = uv; mesh.triangles = tri.ToArray();
            mesh.RecalculateBounds();
            OnBus(root, "CabLight", Vector3.zero, mesh, cabLight);
            if (glareMat == null) return;
            if (cabGlow == null)
            {
                var at = new List<Vector3>(); var way = new List<Vector3>(); var corner = new List<Vector2>(); var kind = new List<Vector2>(); var t = new List<int>();
                foreach (float end in new[] { 1f, -1f })
                {
                    int k = at.Count;
                    foreach (var c in new[] { new Vector2(-1f, -1f), new Vector2(-1f, 1f), new Vector2(1f, 1f), new Vector2(1f, -1f) })
                    { at.Add(box.center + Vector3.forward * (end * box.extents.z)); way.Add(Vector3.forward * end); corner.Add(c); kind.Add(new Vector2(0.42f, 4f)); }
                    t.AddRange(new[] { k, k + 1, k + 2, k, k + 2, k + 3 });
                }
                cabGlow = new Mesh { name = "Taxi_RoofGlow" };
                cabGlow.SetVertices(at); cabGlow.SetNormals(way); cabGlow.SetUVs(0, corner); cabGlow.SetUVs(1, kind); cabGlow.SetTriangles(t, 0);
                cabGlow.RecalculateBounds();
                var wide = cabGlow.bounds; wide.Expand(1.6f); cabGlow.bounds = wide;     // the shader spreads the points out
            }
            OnBus(root, "CabGlow", Vector3.zero, cabGlow, glareMat);
        }

        static Material plateMat;

        /// <summary>License plates front and back (B2049), one of four invented plates from CityLife/Art/Car_Plates.png
        /// (Tools/city/make_plates.py). Each is a 30 x 15 cm card set 5 mm off the body where the body's own surface is
        /// at plate height in the middle of the bumper, so it never floats off the car or sinks into it.</summary>
        internal static void Plates(Transform car, Renderer[] body, int k)
        {
            if (plateMat == null)
            {
                var tex = AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/CityLife/Art/Car_Plates.png");
                var lit = Shader.Find("Universal Render Pipeline/Lit");
                if (tex == null || lit == null) { Debug.LogWarning("[CityLife] car plates FAIL: Car_Plates.png missing"); return; }
                plateMat = new Material(lit) { name = "City_CarPlates" };
                plateMat.SetTexture("_BaseMap", tex);
                plateMat.SetFloat("_Smoothness", 0.35f);
            }
            if (!Bumper(car, body, true, out float front, out float yF) | !Bumper(car, body, false, out float back, out float yB))
                Debug.LogWarning($"[CityLife] car plates FAIL: no flat place for a plate on {car.name}");
            if (float.IsNaN(front) && float.IsNaN(back)) return;
            Rect cell = new Rect((k % 2) * 0.5f, ((k / 2) % 2) * 0.5f, 0.5f, 0.5f);
            void Card(string name, float z, float y, bool atFront)
            {
                Vector3 r = new Vector3(0.15f, 0f, 0f), u = new Vector3(0f, 0.075f, 0f);
                Vector3 c = new Vector3(0f, y, z + (atFront ? 0.005f : -0.005f));
                if (atFront) r = -r;                                                   // read from in front of the car
                var mesh = new Mesh { name = "City_" + name };
                mesh.vertices = new[] { c - r - u, c + r - u, c + r + u, c - r + u };
                mesh.uv = new[] { new Vector2(cell.xMin, cell.yMin), new Vector2(cell.xMax, cell.yMin), new Vector2(cell.xMax, cell.yMax), new Vector2(cell.xMin, cell.yMax) };
                Vector3 nrm = atFront ? Vector3.forward : Vector3.back;
                mesh.normals = new[] { nrm, nrm, nrm, nrm };
                // front face toward the viewer (Cross(b - a, c - a) points at them)
                bool toward = Vector3.Dot(Vector3.Cross(mesh.vertices[1] - mesh.vertices[0], mesh.vertices[2] - mesh.vertices[0]), nrm) > 0f;
                mesh.triangles = toward ? new[] { 0, 1, 2, 0, 2, 3 } : new[] { 0, 2, 1, 0, 3, 2 };
                mesh.RecalculateBounds();
                var go = new GameObject(name);
                go.transform.SetParent(car, false);
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                var mr = go.AddComponent<MeshRenderer>();
                mr.sharedMaterial = plateMat;
                mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            }
            if (!float.IsNaN(front)) Card("Plate_Front", front, yF, true);
            if (!float.IsNaN(back)) Card("Plate_Back", back, yB, false);
        }

        /// <summary>Where the body's own surface is behind a plate (B2198): looked for through its triangles at nine points of
        /// the plate and five heights, taking the flattest. The SUV has no mesh corner near the middle of its bumper, so its
        /// plate went by the size of everything on the car, the headlights' light on the road included, and hung in the air
        /// some meters ahead of it.</summary>
        static bool Bumper(Transform car, Renderer[] body, bool ahead, out float z, out float y)
        {
            z = float.NaN; y = 0.55f;
            var heights = new[] { 0.55f, 0.5f, 0.6f, 0.45f, 0.65f };
            var at = new float[heights.Length * 9];
            float sign = ahead ? 1f : -1f;
            for (int i = 0; i < at.Length; i++) at[i] = float.MinValue;
            foreach (var r in body)
            {
                var mf = r != null ? r.GetComponent<MeshFilter>() : null;
                if (mf == null || mf.sharedMesh == null || mf.GetComponentsInParent<Transform>(true).Any(q => q.name.StartsWith("Wheel"))) continue;
                Matrix4x4 m = car.worldToLocalMatrix * mf.transform.localToWorldMatrix;
                using var data = MeshUtility.AcquireReadOnlyMeshData(mf.sharedMesh);           // reads models that are not readable too
                using var raw = new Unity.Collections.NativeArray<Vector3>(data[0].vertexCount, Unity.Collections.Allocator.Temp);
                data[0].GetVertices(raw);
                var v = new Vector3[raw.Length];
                for (int i = 0; i < v.Length; i++) { v[i] = m.MultiplyPoint3x4(raw[i]); v[i].z *= sign; }
                for (int sub = 0; sub < data[0].subMeshCount; sub++)
                {
                    using var tri = new Unity.Collections.NativeArray<int>(data[0].GetSubMesh(sub).indexCount, Unity.Collections.Allocator.Temp);
                    data[0].GetIndices(tri, sub);
                    for (int i = 0; i + 2 < tri.Length; i += 3)
                    {
                        Vector3 a = v[tri[i]], b = v[tri[i + 1]], c = v[tri[i + 2]];
                        if (Mathf.Max(a.x, Mathf.Max(b.x, c.x)) < -0.15f || Mathf.Min(a.x, Mathf.Min(b.x, c.x)) > 0.15f) continue;
                        if (Mathf.Max(a.y, Mathf.Max(b.y, c.y)) < 0.37f || Mathf.Min(a.y, Mathf.Min(b.y, c.y)) > 0.73f) continue;
                        float area = (b.x - a.x) * (c.y - a.y) - (c.x - a.x) * (b.y - a.y);
                        if (Mathf.Abs(area) < 1e-9f) continue;
                        for (int q = 0; q < at.Length; q++)
                        {
                            float px = (q % 3 - 1) * 0.14f, py = heights[q / 9] + (q / 3 % 3 - 1) * 0.065f;
                            float wb = ((px - a.x) * (c.y - a.y) - (c.x - a.x) * (py - a.y)) / area, wc = ((b.x - a.x) * (py - a.y) - (px - a.x) * (b.y - a.y)) / area;
                            if (wb < -1e-4f || wc < -1e-4f || wb + wc > 1.0001f) continue;
                            at[q] = Mathf.Max(at[q], a.z + (b.z - a.z) * wb + (c.z - a.z) * wc);
                        }
                    }
                }
            }
            float best = float.MaxValue;
            for (int h = 0; h < heights.Length; h++)
            {
                float lo = float.MaxValue, hi = float.MinValue;
                for (int q = h * 9; q < h * 9 + 9; q++) { lo = Mathf.Min(lo, at[q]); hi = Mathf.Max(hi, at[q]); }
                if (lo < 0.5f || hi - lo >= best) continue;                               // open there, or a flatter place found already
                best = hi - lo; z = hi * sign; y = heights[h];
            }
            return best < 0.25f;
        }

        /// <summary>The engine heard from the street: the drive loop (CC0, Sound/Vehicle), 3D, fading out by 40 m.</summary>
        static AudioSource Engine(GameObject car)
        {
            var clip = Resources.Load<AudioClip>("Sound/Vehicle/drive_loop");
            if (clip == null) return null;
            var src = car.AddComponent<AudioSource>();
            src.clip = clip;
            src.loop = true;
            src.playOnAwake = false;
            src.spatialBlend = 1f;
            src.rolloffMode = AudioRolloffMode.Linear;
            src.minDistance = 4f;
            src.maxDistance = 40f;
            src.dopplerLevel = 0.3f;
            src.volume = 0.3f;
            src.priority = 200;
            return src;
        }

        // ------------------------------------------------------------------ buses (B1057)

        const int BusPool = 3;

        /// <summary>City buses, the same bus as the Bus Terminal's bays (build_landmarks.city_bus), built here from
        /// boxes in the town's own materials: a skirted body with a white roof and waist stripe, a glazed band with
        /// window pillars, two doors on the curb side, a route sign, bumpers, lamps, mirrors and four turning wheels.
        /// Faces +Z, wheels on y = 0. Driven by CityCar with bus = true (slower, stops at the curb now and then).</summary>
        static CityCar[] BuildBuses(Transform root)
        {
            var list = new List<CityCar>();
            string[] paints = { "t_blue", "t_red", "t_green" };
            Color[] fallback = { new Color(0.16f, 0.3f, 0.6f), new Color(0.62f, 0.12f, 0.1f), new Color(0.15f, 0.42f, 0.24f) };
            for (int k = 0; k < BusPool; k++)
            {
                var go = new GameObject("CityBus_" + (k + 1));
                go.transform.SetParent(root, false);
                go.transform.localPosition = new Vector3(k * 16f, 0f, -20f);
                var body = new Boxes();
                string paint = paints[k % paints.Length];
                // The modeled bus (B1984, Tools/city/build_bus_outside.py); the boxes below stand in only if its files are missing.
                var modeled = BusModel(go.transform, fallback[k % fallback.Length]);
                const float L = 12f, Wd = 2.5f;
                // Blender (x along the bus, nose at -x; y to the curb; z up) to Unity (nose +z; curb +x; y up).
                void B(string mat, float x, float y, float z, float sx, float sy, float sz) => body.Add(mat, new Vector3(y, z, -x), new Vector3(sy, sz, sx));
                B("g_black", 0, 0, 0.5f, L - 0.6f, Wd - 0.3f, 0.3f);
                B(paint, 0, 0, 1.15f, L, Wd, 1.1f);
                B("t_white", 0, 0, 1.72f, L + 0.02f, Wd + 0.02f, 0.08f);
                B("t_glass", 0.2f, 0, 2.3f, L - 0.9f, Wd - 0.04f, 1.05f);
                B(paint, L / 2 - 0.25f, 0, 2.3f, 0.5f, Wd, 1.1f);
                B("t_white", 0, 0, 2.98f, L, Wd, 0.32f);
                B("t_white", 1.0f, 0, 3.22f, 4.0f, 1.6f, 0.18f);
                // The inside you see from the window seat (B1547): wall panels below the windows and the ceiling, hidden
                // in the body and roof from outside. The glass faces out, so from a seat you look straight through it.
                foreach (float sd in new[] { -1f, 1f }) B("t_white", 0, sd * (Wd / 2 - 0.08f), 1.36f, L - 1f, 0.03f, 0.7f);
                B("t_white", 0, 0, 2.86f, L - 1f, Wd - 0.12f, 0.03f);
                for (int sd = -1; sd <= 1; sd += 2)
                {
                    for (int q = 0; q < 8; q++) B(paint, -L / 2 + 1.2f + q * 1.4f, sd * (Wd / 2 - 0.01f), 2.3f, 0.12f, 0.03f, 1.06f);
                    foreach (float wx in new[] { -3.6f, 3.9f }) body.Cylinder("g_black", new Vector3(sd * (Wd / 2 - 0.1f), 0.52f, -wx), 0.64f, 0.23f, 24);   // wheel arches
                    B("t_iron", -L / 2 - 0.12f, sd * 1.4f, 2.5f, 0.05f, 0.22f, 0.4f);
                    B("lamp_bulb", -L / 2 - 0.02f, sd * 0.85f, 0.95f, 0.04f, 0.4f, 0.2f);
                    B("g_orange", -L / 2 - 0.02f, sd * 1.12f, 0.95f, 0.04f, 0.12f, 0.2f);
                    B("t_red", L / 2 + 0.02f, sd * 0.95f, 1.2f, 0.04f, 0.3f, 0.4f);
                }
                foreach (float dx in new[] { -4.9f, 0.4f })
                {
                    B("g_black", dx, Wd / 2 + 0.015f, 1.75f, 1.3f, 0.03f, 2.3f);
                    foreach (float q in new[] { -0.32f, 0.32f }) B("t_glass", dx + q, Wd / 2 + 0.035f, 1.9f, 0.56f, 0.02f, 1.7f);
                }
                B("t_glass", -L / 2 - 0.03f, 0, 2.25f, 0.05f, Wd - 0.3f, 1.15f);
                B("g_black", -L / 2 - 0.02f, 0, 3.0f, 0.06f, Wd - 0.5f, 0.3f);
                B("g_orange", -L / 2 - 0.06f, -0.5f, 3.0f, 0.02f, 0.5f, 0.2f);
                B("lamp_bulb", -L / 2 - 0.06f, 0.3f, 3.0f, 0.02f, 0.9f, 0.12f);
                B("t_iron", -L / 2 - 0.1f, 0, 0.6f, 0.2f, Wd + 0.04f, 0.25f);
                B("t_iron", L / 2 + 0.1f, 0, 0.6f, 0.2f, Wd + 0.04f, 0.25f);
                B("t_white", -L / 2 - 0.21f, 0, 0.62f, 0.02f, 0.6f, 0.16f);
                B("t_glass", L / 2 + 0.02f, 0, 2.35f, 0.04f, Wd - 0.5f, 0.8f);
                B("g_black", L / 2 + 0.02f, 0, 1.35f, 0.04f, 1.6f, 0.6f);
                var bodyGo = modeled != null ? modeled : body.Build("CityBus_Body", go.transform, paint, fallback[k % fallback.Length]);
                // Wheels: a tire and a hub each, on their own pivots so they turn.
                var wheels = new List<Transform>();
                foreach (float wx in new[] { -3.6f, 3.9f })
                    for (int sd = -1; sd <= 1; sd += 2)
                    {
                        var w = new GameObject((wx < 0 ? "Wheel_F" : "Wheel_R") + (sd < 0 ? "L" : "R")).transform;
                        w.SetParent(go.transform, false);
                        w.localPosition = new Vector3(sd * (modeled != null ? 1.05f : 1.12f), 0.52f, -wx);      // inside the modeled body's wheel wells (B2184)
                        wheels.Add(w);
                        if (modeled != null) { BusWheel(w); continue; }
                        var tire = new Boxes();
                        tire.Cylinder("g_black", Vector3.zero, 0.52f, 0.34f, 18);
                        tire.Cylinder("t_iron", new Vector3(sd * 0.16f, 0f, 0f), 0.28f, 0.03f, 12);
                        tire.Build("Tire", w, paint, fallback[0]);
                    }
                wheels.Sort((a, b) => string.CompareOrdinal(a.name, b.name));
                var car = go.AddComponent<CityCar>();
                car.bus = true;
                car.wheels = wheels.ToArray();
                car.front = wheels.Select(w => w.name.StartsWith("Wheel_F")).ToArray();
                car.wheelRadius = 0.52f;
                car.wheelbase = 7.5f;
                car.halfWidth = 1.27f;
                car.halfLength = 6.2f;
                var bc = go.AddComponent<BoxCollider>();
                bc.center = new Vector3(0f, 1.7f, 0f);
                bc.size = new Vector3(2.5f, 3.2f, 12.3f);
                car.lamps = Lamps(go.transform, new Vector3(0f, 0f, 0f), new Vector3(1.25f, 1.6f, 6.05f), true);
                if (modeled != null)
                {
                    // Brake lamps and turn signals on the modeled bus (B2083): it braked and turned with dark lamps.
                    car.brakes = BusGlowLamps(go.transform, "BrakeLamps", false, 0, 0f);
                    car.turnLeft = BusGlowLamps(go.transform, "TurnLeft", true, -1, 0.61f);
                    car.turnRight = BusGlowLamps(go.transform, "TurnRight", true, 1, 0.61f);
                }
                car.engine = Engine(go);
                UnderBody(go.transform, new Vector3(0f, 0.04f, 0f), new Vector2(2.5f, 12.1f));
                if (car.engine != null) { car.engine.maxDistance = 55f; }
                car.body = bodyGo.GetComponent<MeshRenderer>();
                var slots = car.body.sharedMaterials;
                for (int i = 0; i < slots.Length; i++) if (slots[i] == TownMat("t_glass", null)) { car.glassSlot = i; car.dayGlass = slots[i]; }
                car.nightGlass = BusNightGlass();
                if (modeled != null) { car.glassSlot = 2; car.dayGlass = slots[2]; car.nightGlass = busGlassLit; }
                var rb = go.AddComponent<Rigidbody>();
                rb.isKinematic = true;
                rb.useGravity = false;
                foreach (var t in go.GetComponentsInChildren<Transform>(true)) t.gameObject.layer = 2;
                go.SetActive(false);
                list.Add(car);
            }
            Debug.Log($"[CityLife] {list.Count} buses built, {list.Count(c => c.brakes != null)} with brake lamps, {list.Count(c => c.turnLeft != null && c.turnRight != null)} with turn signals");
            return list.ToArray();
        }

        /// <summary>Boxes and cylinders gathered into one mesh with a submesh per material.</summary>
        class Boxes
        {
            readonly Dictionary<string, (List<Vector3> v, List<Vector3> n, List<int> t)> parts = new Dictionary<string, (List<Vector3>, List<Vector3>, List<int>)>();

            (List<Vector3> v, List<Vector3> n, List<int> t) Part(string mat)
            {
                if (!parts.TryGetValue(mat, out var p)) parts[mat] = p = (new List<Vector3>(), new List<Vector3>(), new List<int>());
                return p;
            }

            public void Add(string mat, Vector3 c, Vector3 size)
            {
                var p = Part(mat);
                Vector3 h = size * 0.5f;
                Vector3[] dirs = { Vector3.right, Vector3.left, Vector3.up, Vector3.down, Vector3.forward, Vector3.back };
                foreach (var n in dirs)
                {
                    Vector3 a = Mathf.Abs(n.y) > 0.5f ? Vector3.right : Vector3.up;
                    Vector3 u = Vector3.Cross(n, a).normalized, w = Vector3.Cross(n, u);
                    Vector3 hn = Vector3.Scale(n, h), hu = Vector3.Scale(u, h), hw = Vector3.Scale(w, h);
                    hu = new Vector3(Mathf.Abs(hu.x) * Mathf.Sign(u.x), Mathf.Abs(hu.y) * Mathf.Sign(u.y), Mathf.Abs(hu.z) * Mathf.Sign(u.z));
                    int i0 = p.v.Count;
                    p.v.Add(c + hn - hu - hw); p.v.Add(c + hn + hu - hw); p.v.Add(c + hn + hu + hw); p.v.Add(c + hn - hu + hw);
                    for (int k = 0; k < 4; k++) p.n.Add(n);
                    p.t.AddRange(new[] { i0, i0 + 1, i0 + 2, i0, i0 + 2, i0 + 3 });      // facing out, the way the normal points
                }
            }

            /// <summary>A wheel-like cylinder whose axis runs along x.</summary>
            public void Cylinder(string mat, Vector3 c, float r, float width, int sides)
            {
                var p = Part(mat);
                float hw = width * 0.5f;
                for (int i = 0; i < sides; i++)
                {
                    float a0 = i * Mathf.PI * 2f / sides, a1 = (i + 1) * Mathf.PI * 2f / sides;
                    Vector3 d0 = new Vector3(0f, Mathf.Cos(a0), Mathf.Sin(a0)), d1 = new Vector3(0f, Mathf.Cos(a1), Mathf.Sin(a1));
                    int i0 = p.v.Count;                                   // tread
                    p.v.Add(c + d0 * r + Vector3.right * hw); p.v.Add(c + d1 * r + Vector3.right * hw);
                    p.v.Add(c + d1 * r - Vector3.right * hw); p.v.Add(c + d0 * r - Vector3.right * hw);
                    p.n.Add(d0); p.n.Add(d1); p.n.Add(d1); p.n.Add(d0);
                    p.t.AddRange(new[] { i0, i0 + 2, i0 + 1, i0, i0 + 3, i0 + 2 });
                    foreach (float sx in new[] { 1f, -1f })               // the two faces
                    {
                        int j = p.v.Count;
                        Vector3 f = Vector3.right * (sx * hw);
                        p.v.Add(c + f); p.v.Add(c + f + d0 * r); p.v.Add(c + f + d1 * r);
                        for (int k = 0; k < 3; k++) p.n.Add(Vector3.right * sx);
                        if (sx > 0f) p.t.AddRange(new[] { j, j + 1, j + 2 }); else p.t.AddRange(new[] { j, j + 2, j + 1 });
                    }
                }
            }

            public GameObject Build(string name, Transform parent, string paint, Color paintColor)
            {
                var mesh = new Mesh { name = name };
                var v = new List<Vector3>(); var n = new List<Vector3>();
                var mats = new List<Material>();
                var keys = parts.Keys.ToList();
                foreach (var k in keys) { v.AddRange(parts[k].v); n.AddRange(parts[k].n); }
                if (v.Count > 65000) mesh.indexFormat = UnityEngine.Rendering.IndexFormat.UInt32;
                mesh.SetVertices(v); mesh.SetNormals(n);
                // Box-projected UVs in meters (sides: along the bus and up; ends: across and up; top: across and along), so
                // a texture can show through the bus windows at night (B1166).
                var uv = new List<Vector2>(v.Count);
                for (int i = 0; i < v.Count; i++)
                {
                    Vector3 q = v[i], nn = n[i];
                    if (Mathf.Abs(nn.x) > 0.5f) uv.Add(new Vector2(q.z * Mathf.Sign(nn.x), q.y));
                    // The ends look down the length of the bus: map them onto the texture's second seat row, which
                    // has no passengers, so the windshield shows the aisle lights and seat backs rather than faces.
                    else if (Mathf.Abs(nn.z) > 0.5f) uv.Add(new Vector2(1.5f + (q.x + 1.25f) * 0.48f, q.y));
                    else uv.Add(new Vector2(q.x, q.z));
                }
                mesh.SetUVs(0, uv);
                mesh.subMeshCount = keys.Count;
                int at = 0;
                for (int s = 0; s < keys.Count; s++)
                {
                    var p = parts[keys[s]];
                    mesh.SetTriangles(p.t.Select(i => i + at).ToList(), s);
                    at += p.v.Count;
                    mats.Add(TownMat(keys[s], keys[s] == paint ? paintColor : (Color?)null));
                }
                mesh.RecalculateBounds();
                var go = new GameObject(name);
                go.transform.SetParent(parent, false);
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                var mr = go.AddComponent<MeshRenderer>();
                mr.sharedMaterials = mats.ToArray();
                return go;
            }
        }

        static readonly Dictionary<string, Material> townMats = new Dictionary<string, Material>();

        /// <summary>The town's own material by its Blender name (World/Generated/Materials/Town_&lt;name&gt;.mat), or a
        /// plain lit stand-in of about the same color when the world build made no such material.</summary>
        static Material TownMat(string name, Color? want)
        {
            if (townMats.TryGetValue(name, out var m) && m != null) return m;
            if (name == "sh_glass")
            {
                // The shelters' panels: see-through glass with a faint green-gray tint (B1986; they were an opaque pale
                // gray), so the bench, the people waiting and the street show through.
                m = new Material(Shader.Find("Universal Render Pipeline/Lit")) { name = "BusShelter_Glass" };
                m.SetColor("_BaseColor", new Color(0.62f, 0.72f, 0.74f, 0.34f));
                m.SetFloat("_Smoothness", 0.88f);
                m.SetFloat("_Surface", 1f); m.SetFloat("_Blend", 0f);
                m.SetFloat("_SrcBlend", (float)UnityEngine.Rendering.BlendMode.SrcAlpha);
                m.SetFloat("_DstBlend", (float)UnityEngine.Rendering.BlendMode.OneMinusSrcAlpha);
                m.SetFloat("_ZWrite", 0f); m.EnableKeyword("_SURFACE_TYPE_TRANSPARENT");
                m.SetOverrideTag("RenderType", "Transparent"); m.renderQueue = (int)UnityEngine.Rendering.RenderQueue.Transparent;
                townMats[name] = m;
                return m;
            }
            if (name == "t_glass")
            {
                // The bus's own tinted glass: dark and glossy, so the band of windows reads as glass and not pale paint.
                m = new Material(Shader.Find("Universal Render Pipeline/Lit")) { name = "CityBus_Glass" };
                m.SetColor("_BaseColor", new Color(0.09f, 0.12f, 0.14f));
                m.SetFloat("_Smoothness", 0.55f);                 // glossier reflects the whole sky and reads pale
                m.SetFloat("_Metallic", 0f);
                m.SetFloat("_EnvironmentReflections", 0f);
                m.EnableKeyword("_ENVIRONMENTREFLECTIONS_OFF");
                townMats[name] = m;
                return m;
            }
            m = AssetDatabase.LoadAssetAtPath<Material>("Assets/World/Generated/Materials/Town_" + name + ".mat");
            if (m == null)
            {
                var lit = Shader.Find("Universal Render Pipeline/Lit");
                Color c = want ?? (name == "t_white" ? new Color(0.86f, 0.86f, 0.84f) : name == "t_glass" ? new Color(0.2f, 0.26f, 0.3f)
                    : name == "t_iron" ? new Color(0.45f, 0.46f, 0.48f) : name == "lamp_bulb" ? new Color(1f, 0.95f, 0.8f)
                    : name == "g_orange" ? new Color(0.9f, 0.5f, 0.1f) : name == "t_red" ? new Color(0.6f, 0.1f, 0.08f) : new Color(0.08f, 0.08f, 0.08f));
                m = new Material(lit) { name = "CityBus_" + name };
                m.SetColor("_BaseColor", c);
                m.SetFloat("_Smoothness", name == "t_glass" ? 0.85f : 0.4f);
                Debug.Log("[CityLife] no Town_" + name + " material; using a plain one");
            }
            townMats[name] = m;
            return m;
        }

        // ------------------------------------------------------------------ parked cars (B2065)

        /// <summary>The cars along the curbs besides the pickups, in turn (B2170: six shapes, no two alike in a row).</summary>
        static readonly string[] ParkedKinds = { "Sedan_silver", "Car_navy", "Hatch_white", "Sedan_navy", "Van_silver", "Wagon_gray", "Car_black",
            "Hatch_red", "Sedan_white", "Car_maroon", "Wagon_tan", "Van_sage", "Hatch_blue", "Car_white" };
        const int ParkedPool = 30;                                          // 40 at first; 30 asked by the performance thread (Jan 1)
        /// <summary>A parked car's middle is this far from the street's middle: 0.2 m off the curb (7 m out), half a
        /// car (1.03 m with its mirrors) in from there. Moving cars' mirrors are at 3.43 m, city riders at 4.1 m.</summary>
        const float ParkOff = RoadHalf - 0.2f - 1.03f;

        /// <summary>Parked cars along the curbs (B2065): every place a car may stand, and the pool CityParking moves to
        /// the places near you. Places run along both curbs of a street, facing the way traffic goes on that side, from
        /// 6 m past the crosswalk at one end to 6 m short of the one at the other (no parking within 20 ft of a
        /// crosswalk), on about four sides in five, with a gap left here and there. None within 12.5 m of a bus stop,
        /// 4.6 m (15 ft) of a fire hydrant, at the jobs' hitch rails, by one of the world's own parked cars, where there
        /// is no sidewalk beside the lane (the city's outer edge), or where anything solid or anyone stands.</summary>
        /// <summary>Whether a spot beside traffic heading <paramref name="d"/> lies where a bus draws in to a stop on that
        /// side: from <paramref name="back"/> m before the stop to <paramref name="ahead"/> m past it (B2181).</summary>
        static bool InBusBay(CityLife cl, Vector2 at, Vector3 d, float back, float ahead)
        {
            for (int i = 0; i < cl.busStops.Length; i++)
            {
                Vector2 dir = cl.busStopDir[i], v = at - cl.busStops[i];
                if (Vector2.Dot(dir, new Vector2(d.x, d.z)) < 0.9f) continue;
                float along = Vector2.Dot(v, dir);
                if (along > -back && along < ahead && Mathf.Abs(Vector2.Dot(v, new Vector2(dir.y, -dir.x))) < 5f) return true;
            }
            return false;
        }

        static void ParkedCars(CityLife cl, Transform root, Transform world)
        {
            var low = new[] { "Car", "Truck", "Sedan", "Hatch", "Van", "Wagon" }.ToDictionary(n => n, n => AssetDatabase.LoadAssetAtPath<GameObject>("Assets/World/Art/Models/Vehicles/" + n + "Low.fbx"));
            var shade = Shader.Find("CityLife/UnderShadow");
            if (low.Values.Any(l => l == null) || shade == null || !shade.isSupported)
            {
                Debug.LogWarning($"[CityLife] parked cars FAIL: {(shade == null || !shade.isSupported ? "the CityLife/UnderShadow shader did not compile" : string.Join(", ", low.Where(l => l.Value == null).Select(l => l.Key + "Low.fbx")) + " missing")}; the curbs stay empty");
                return;
            }
            var holder = new GameObject("Parked cars").transform;
            holder.SetParent(root, false);
            holder.position = Vector3.zero;
            var parking = holder.gameObject.AddComponent<CityParking>();
            parking.life = cl;

            // ---- the places
            var all = new List<Transform>();
            foreach (var rootGo in world.gameObject.scene.GetRootGameObjects()) all.AddRange(rootGo.GetComponentsInChildren<Transform>(true));
            var hydrants = all.Where(t => t.name.StartsWith("StreetHydrant_")).Select(t => new Vector2(t.position.x, t.position.z)).ToArray();
            var worldCars = all.Where(t => IsParked(t) && t.GetComponentInParent<CityLife>() == null && !(t.parent != null && IsParked(t.parent)))
                               .Select(t => new Vector2(t.position.x, t.position.z)).ToArray();
            var spots = new List<Vector3>(); var yaws = new List<float>();
            var rnd = new System.Random(2065);
            const float pitch = 5.2f, halfLen = pitch * 0.5f, from = 9.6f + 6f;             // the crosswalk bars end 9.6 m from the crossing
            int sides = 0, noWalk = 0, blocked = 0, ruled = 0;
            var half = new Vector3(1.03f, 0.7f, halfLen + 0.3f);
            bool GroundAt(Vector3 p, float want)
            {
                return Physics.Raycast(p + Vector3.up * 1.2f, Vector3.down, out RaycastHit h, 2.4f, ~(1 << 2), QueryTriggerInteraction.Ignore) && Mathf.Abs(h.point.y - want) < 0.08f;
            }
            for (int s = 0; s < cl.segA.Length; s++)
                for (int side = -1; side <= 1; side += 2)
                {
                    bool use = rnd.NextDouble() < 0.8;
                    float start = (float)rnd.NextDouble() * 3f;
                    Vector3 pa = cl.NodePos(side > 0 ? cl.segA[s] : cl.segB[s]), pb = cl.NodePos(side > 0 ? cl.segB[s] : cl.segA[s]);
                    Vector3 d = CityLife.Flat(pb - pa).normalized, r = new Vector3(d.z, 0f, -d.x);    // traffic runs a to b on the r side
                    float len = Vector3.Distance(pa, pb);
                    if (!use || len < 2f * from + pitch) continue;
                    var rot = Quaternion.LookRotation(d, Vector3.up);
                    bool any = false;
                    for (float t = from + start; t + pitch <= len - from; )
                    {
                        if (rnd.NextDouble() > 0.8) { t += 5.5f + (float)rnd.NextDouble() * 2f; continue; }      // an empty place
                        Vector3 c = pa + d * (t + halfLen) + r * ParkOff;
                        c.y = cl.roadY;
                        t += pitch + 0.9f + (float)rnd.NextDouble() * 0.8f;
                        var c2 = new Vector2(c.x, c.z);
                        if (InBusBay(cl, c2, d, 20.5f, 14.5f) || hydrants.Any(h => (h - c2).sqrMagnitude < (4.6f + halfLen) * (4.6f + halfLen)) ||
                            Rails.Any(q => (q - c2).sqrMagnitude < 8.5f * 8.5f) || worldCars.Any(w => (w - c2).sqrMagnitude < 6.5f * 6.5f)) { ruled++; continue; }
                        // Asphalt under it and a sidewalk beside it.
                        if (!GroundAt(c, cl.roadY) || !GroundAt(c + r * (RoadHalf + 0.8f - ParkOff), cl.walkY)) { noWalk++; continue; }
                        // Nothing solid and nobody in the place (people count here: a car must not arrive on one).
                        if (Physics.OverlapBoxNonAlloc(c + Vector3.up * (half.y + 0.15f), half, Hits, rot, ~(1 << 2), QueryTriggerInteraction.Ignore) > 0) { blocked++; continue; }
                        spots.Add(c); yaws.Add(rot.eulerAngles.y);
                        any = true;
                    }
                    if (any) sides++;
                }
            string repairs = CityRepairBuild.Make(cl, root, spots, yaws);      // takes two places in a row here and there, before anything else knows of them
            Debug.Log($"[CityLife] street repairs: {repairs}");
            string carriages = CityCarriageBuild.Make(cl, root, spots, yaws);     // and two in a row beside Central Park
            Debug.Log($"[CityLife] carriages: {carriages}");
            string trucks = CityTruckBuild.Make(cl, root, spots, yaws);          // and two in a row for a delivery truck (B2528)
            Debug.Log($"[CityLife] delivery trucks: {trucks}");
            LaneMarks(cl, root, spots, yaws, halfLen);
            parking.spots = spots.ToArray();
            parking.yaws = yaws.ToArray();

            // ---- the pool
            var cars = new List<GameObject>(); var halves = new List<Vector3>();
            float lodSize = 0f;
            int kinds = 0;
            for (int k = 0; k < ParkedPool; k++)
            {
                bool truck = k % 10 == 2 || k % 10 == 6 || k % 10 == 9;
                string model = truck ? "VehTruck_" + TruckPaints[(k / 3) % TruckPaints.Length] : "Veh" + ParkedKinds[kinds++ % ParkedKinds.Length];
                var full = VehicleModel(model);
                if (full == null) continue;
                var car = new GameObject("ParkedCar_" + (k + 1) + "_" + model);
                car.transform.SetParent(holder, false);
                var near = (GameObject)PrefabUtility.InstantiatePrefab(full, car.transform);
                PrefabUtility.UnpackPrefabInstance(near, PrefabUnpackMode.Completely, InteractionMode.AutomatedAction);
                near.name = "Model";
                near.transform.localPosition = Vector3.zero; near.transform.localRotation = Quaternion.identity;
                foreach (var c in near.GetComponentsInChildren<Collider>(true)) UnityEngine.Object.DestroyImmediate(c);
                foreach (var g in near.GetComponentsInChildren<LODGroup>(true)) UnityEngine.Object.DestroyImmediate(g);   // one LOD group, the car's own
                var box = new Bounds(Vector3.zero, Vector3.zero); bool boxed = false;
                foreach (var r in near.GetComponentsInChildren<Renderer>(true)) { if (!boxed) { box = r.bounds; boxed = true; } else box.Encapsulate(r.bounds); }
                if (!boxed) { UnityEngine.Object.DestroyImmediate(car); continue; }
                Vector3 mid = box.center - car.transform.position;
                CleanWheels(near.transform);
                Plates(near.transform, near.GetComponentsInChildren<Renderer>(true), k + 3);
                var nearR = near.GetComponentsInChildren<Renderer>(true).ToList();
                var paints = nearR.SelectMany(r => r.sharedMaterials).Where(m => m != null).ToArray();
                var far = UnityEngine.Object.Instantiate(low[model.Substring(3).Split('_')[0]], car.transform);
                far.name = "ModelFar";                                                 // keeps the model file's own turn, as the garage's cars do
                foreach (var c in far.GetComponentsInChildren<Collider>(true)) UnityEngine.Object.DestroyImmediate(c);
                var farR = far.GetComponentsInChildren<Renderer>(true).ToList();
                foreach (var r in farR)
                {
                    // The light copy keeps the model's own material names ("Car_Body"); the painted ones end "..._Car_Body_navy".
                    var shared = r.sharedMaterials;
                    for (int m = 0; m < shared.Length; m++)
                    {
                        string own = shared[m] != null ? "_" + shared[m].name.Split(' ')[0] : null;
                        var pm = own == null ? null : paints.FirstOrDefault(x => (x.name + "_").Contains(own + "_"));
                        if (pm != null) shared[m] = pm;
                    }
                    r.sharedMaterials = shared;
                    r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;      // the dark patch below stands in
                }
                var ur = UnderBody(car.transform, new Vector3(mid.x, 0.035f, mid.z), new Vector2(box.size.x - 0.15f, box.size.z - 0.1f));
                nearR.Add(ur); farR.Add(ur);
                // Full model to about 15 m, the light copy to about 45 m (at a 60 degree view and LOD bias 1; 45 m asked
                // by the performance thread), then the cards of FarCars. A LOD's screen height is measured against the group's size.
                var lods = car.AddComponent<LODGroup>();
                lods.fadeMode = LODFadeMode.None;
                lods.SetLODs(new[] { new LOD(0.28f, nearR.ToArray()), new LOD(0.08f, farR.ToArray()) });
                lods.RecalculateBounds();
                lods.localReferencePoint = new Vector3(0f, 0.75f, 0f);              // FarCars measures from the same point
                float view = 2f * Mathf.Tan(30f * Mathf.Deg2Rad);
                lods.SetLODs(new[] { new LOD(lods.size / (15f * view), nearR.ToArray()), new LOD(lods.size / (ParkedTo * view), farR.ToArray()) });
                lodSize = Mathf.Max(lodSize, lods.size);
                var solid = car.AddComponent<BoxCollider>();
                solid.center = new Vector3(mid.x, box.size.y * 0.5f + 0.05f, mid.z);
                solid.size = new Vector3(box.size.x - 0.12f, box.size.y - 0.1f, box.size.z);        // the body, not the mirrors' tips
                car.SetActive(false);
                cars.Add(car);
                halves.Add(new Vector3(box.extents.x, 0.7f, box.extents.z + 0.15f));
            }
            parking.cars = cars.ToArray();
            parking.halves = halves.ToArray();
            parking.anySort = true;
            parking.farCopies = true;
            FarCars(cl, root, parking);
            FarTraffic(cl, root);
            if (lodSize > 0f) { parking.lodSize = lodSize; parking.lodEnd = lodSize / (ParkedTo * 2f * Mathf.Tan(30f * Mathf.Deg2Rad)); }
            Debug.Log($"[CityLife] parked cars: {spots.Count} places along {sides} curbs ({ruled} ruled out by bus stops, hydrants, hitch rails or the world's own parked cars, " +
                      $"{noWalk} with no sidewalk beside them, {blocked} with something standing there), a pool of {cars.Count} cars and pickups " +
                      $"(full model to about 15 m, light copy to about 45 m, no shadows past the full model, one script for all)");
        }

        /// <summary>The white paint of the curb lanes (B2423): a line along the street side of the parking places with a tick to the
        /// gutter between one place and the next, and at every bus stop a 28 m box with BUS STOP in it, read by whoever drives up.
        /// The roads were 14 m of bare asphalt with a double yellow line. Picture: Tools/city/make_road_marks.py; the crosswalks' own
        /// kind of material, so cracks, oil and the cars' shade lie over it. Lines stand 4.74 m from the street's middle: a
        /// parked car's mirrors end at 4.74 m and city bicycles run at 4.1 m.</summary>
        static void LaneMarks(CityLife cl, Transform root, List<Vector3> spots, List<float> yaws, float halfLen)
        {
            var tex = AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/CityLife/Art/Road_Marks.png");
            var walks = root.Find("Crosswalks");
            if (tex == null || walks == null) { Debug.LogWarning("[CityLife] lane marks FAIL: Road_Marks.png or the crosswalks' paint missing"); return; }
            var v = new List<Vector3>(); var n = new List<Vector3>(); var uv = new List<Vector2>(); var t = new List<int>();
            var rnd = new System.Random(2423);
            const float Edge = 4.74f, Gutter = 6.62f;                          // from the street's middle
            // along: the picture's u (a line) or v (a word) axis; the other axis is a quarter turn to its right
            void Quad(Vector3 mid, Vector3 right, Vector3 up, float u0, float v0, float u1, float v1)
            {
                int i = v.Count;
                mid.y = cl.roadY + 0.03f;
                v.Add(mid - right - up); v.Add(mid - right + up); v.Add(mid + right + up); v.Add(mid + right - up);
                uv.Add(new Vector2(u0, v0)); uv.Add(new Vector2(u0, v1)); uv.Add(new Vector2(u1, v1)); uv.Add(new Vector2(u1, v0));
                for (int q = 0; q < 4; q++) n.Add(Vector3.up);
                t.AddRange(new[] { i, i + 1, i + 2, i, i + 2, i + 3 });
            }
            void Line(Vector3 a, Vector3 b, int worn)
            {
                Vector3 d = CityLife.Flat(b - a); float len = d.magnitude; d /= len;
                Vector3 left = new Vector3(-d.z, 0f, d.x) * 0.08f;
                int pieces = Mathf.Max(1, Mathf.CeilToInt(len / 4f));
                float each = len / pieces, u = each / 4f;
                for (int q = 0; q < pieces; q++)
                {
                    float row = Mathf.Clamp(worn + rnd.Next(-1, 2), 0, 7), u0 = (float)rnd.NextDouble() * (1f - u);
                    Quad(a + d * (each * (q + 0.5f)), d * (each * 0.5f), left, u0, 0.5f + row / 16f + 0.002f, u0 + u, 0.5f + (row + 1f) / 16f - 0.002f);
                }
            }
            int runs = 0, ticks = 0, boxes = 0;
            for (int i = 0; i < spots.Count;)
            {
                Vector3 d = Quaternion.Euler(0f, yaws[i], 0f) * Vector3.forward, r = new Vector3(d.z, 0f, -d.x);
                Vector3 line = -r * (ParkOff - Edge), curb = r * (Gutter - ParkOff);
                int j = i + 1;
                while (j < spots.Count && Mathf.Abs(Mathf.DeltaAngle(yaws[j], yaws[i])) < 1f && Vector3.Distance(spots[j], spots[j - 1]) < 2f * halfLen + 2f
                       && Mathf.Abs(Vector3.Dot(spots[j] - spots[i], r)) < 0.1f && Vector3.Dot(spots[j] - spots[j - 1], d) > 0f) j++;
                int worn = 1 + rnd.Next(5);
                Vector3 first = spots[i] - d * (halfLen + 0.55f), last = spots[j - 1] + d * (halfLen + 0.55f);
                Line(first + line - d * 0.05f, last + line + d * 0.05f, worn);
                Line(first + line, first + curb, worn); Line(last + line, last + curb, worn); ticks += 2;
                for (int k = i + 1; k < j; k++) { Vector3 mid = (spots[k - 1] + spots[k]) * 0.5f; Line(mid + line, mid + curb, worn); ticks++; }
                runs++;
                i = j;
            }
            for (int i = 0; i < cl.busStops.Length; i++)
            {
                // the stop's point is 7.2 m from the street's middle, on the curb
                Vector3 d = new Vector3(cl.busStopDir[i].x, 0f, cl.busStopDir[i].y), r = new Vector3(d.z, 0f, -d.x);
                Vector3 mid = new Vector3(cl.busStops[i].x, 0f, cl.busStops[i].y) - r * 7.2f;
                int worn = 2 + rnd.Next(4);
                Vector3 a = mid - d * 17f, b = mid + d * 11f;
                Line(a + r * Edge - d * 0.05f, b + r * Edge + d * 0.05f, worn);
                Line(a + r * Edge, a + r * Gutter, worn); Line(b + r * Edge, b + r * Gutter, worn);
                Vector3 lane = mid + r * 5.72f;
                Quad(lane - d * 14f, r * 0.84f, d * 1.2f, 0f, 0f, 0.5f, 0.5f);          // BUS, then STOP past it, as a driver comes to them
                Quad(lane - d * 9.8f, r * 0.84f, d * 1.2f, 0.5f, 0f, 1f, 0.5f);
                boxes++;
            }
            if (v.Count == 0) return;
            var mesh = new Mesh { name = "City_LaneMarks", indexFormat = UnityEngine.Rendering.IndexFormat.UInt32 };
            mesh.SetVertices(v); mesh.SetNormals(n); mesh.SetUVs(0, uv); mesh.SetTriangles(t, 0);
            mesh.RecalculateBounds();
            var go = new GameObject("Lane marks");
            go.transform.SetParent(root, false);
            go.transform.position = Vector3.zero;
            go.layer = 2;
            go.AddComponent<MeshFilter>().sharedMesh = mesh;
            var mr = go.AddComponent<MeshRenderer>();
            var mat = new Material(walks.GetComponent<MeshRenderer>().sharedMaterial) { name = "City_Lane_Marks" };
            mat.SetTexture("_BaseMap", tex);
            mat.SetColor("_BaseColor", Color.white);
            mr.sharedMaterial = mat;
            mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            Debug.Log($"[CityLife] lane marks: {runs} runs of parking places with {ticks} ticks, {boxes} bus stop boxes, {t.Count / 3} triangles");
        }

        // ------------------------------------------------------------------ hitch rails (B1163)

        /// <summary>The city jobs' hitch rails (Ida's Horse Feed, Vera's Vet Clinic, the Police Station), asked for by
        /// the jobs thread: no parked car within 4.5 m, so a tied horse is never hidden behind one.</summary>
        static readonly Vector2[] Rails = { new Vector2(3303.0f, 3245.6f), new Vector2(3278.0f, 3232.4f), new Vector2(3226.0f, 3393.0f), new Vector2(3220.0f, 3393.0f) };

        /// <summary>How far a parked car is drawn for real (m, at a 60 degree view and LOD bias 1; asked by the performance thread).</summary>
        const float ParkedTo = 45f;

        [Serializable] class FarCarPaints { public string[] names; public float[] colors; }

        /// <summary>
        /// The parked cars from there on, all the way down the street (B2195): past 45 m every curb in the city was empty. Each
        /// place is one card of 2 triangles with a picture of its own car from the side you see it from (the sheet and its paint
        /// colors: Tools/city/bake_far_cars.py), which CityLife/FarCars folds away while the real one is shown. Each place has a
        /// car of its own here, one of the pool's, shared out so that as few as possible of the same kind stand near one another.
        /// </summary>
        static void FarCars(CityLife cl, Transform root, CityParking parking)
        {
            const string sheet = "Assets/CityLife/Art/Far_Cars.png", paintFile = "Assets/CityLife/Data/far_cars.json";
            var kinds = new[] { "Car", "Truck", "Sedan", "Hatch", "Van", "Wagon" };               // the rows of the sheet
            // ---- which car stands where: "Sedan_navy" and so on, as the pool has them
            var looks = new List<string>(); var have = new List<int>(); var poolSorts = new int[parking.cars.Length];
            for (int k = 0; k < parking.cars.Length; k++)
            {
                string look = parking.cars[k].name; look = look.Substring(look.IndexOf("_Veh") + 4);
                int id = looks.IndexOf(look);
                if (id < 0) { id = looks.Count; looks.Add(look); have.Add(0); }
                have[id]++; poolSorts[k] = id;
            }
            var spots = parking.spots;
            var sorts = new int[spots.Length];
            var rnd = new System.Random(2195);
            var near = new float[looks.Count];
            for (int i = 0; i < spots.Length; i++)
            {
                for (int q = 0; q < near.Length; q++) near[q] = (float)rnd.NextDouble() * 0.6f;
                for (int j = 0; j < i; j++) if (CityLife.Flat(spots[j] - spots[i]).sqrMagnitude < 75f * 75f) near[sorts[j]] += 1f / have[sorts[j]];
                int best = 0;
                for (int q = 1; q < near.Length; q++) if (near[q] < near[best]) best = q;
                sorts[i] = best;
            }
            parking.placeSorts = sorts; parking.poolSorts = poolSorts;

            var shader = Shader.Find("CityLife/FarCars");
            var importer = AssetImporter.GetAtPath(sheet) as TextureImporter;
            if (importer != null && (importer.maxTextureSize != 2048 || importer.wrapMode != TextureWrapMode.Clamp || importer.alphaIsTransparency))
            {
                importer.maxTextureSize = 2048; importer.wrapMode = TextureWrapMode.Clamp; importer.alphaIsTransparency = false; importer.mipmapEnabled = true;
                importer.SaveAndReimport();
            }
            var picture = AssetDatabase.LoadAssetAtPath<Texture2D>(sheet);
            if (shader == null || !shader.isSupported || picture == null || !File.Exists(paintFile)) { Debug.LogWarning("[CityLife] far cars FAIL: the shader, the sheet or far_cars.json is missing"); return; }
            var paints = JsonUtility.FromJson<FarCarPaints>(File.ReadAllText(paintFile));
            var mat = new Material(shader) { name = "City_FarCars" };
            mat.SetTexture("_BaseMap", picture);
            mat.SetFloat("_RealTo", ParkedTo);
            var chunks = new Dictionary<Vector2Int, FarPatch>();
            int unpainted = 0;
            for (int i = 0; i < spots.Length; i++)
            {
                string look = looks[sorts[i]];
                int kind = Array.IndexOf(kinds, look.Split('_')[0]), paint = Array.IndexOf(paints.names, look);
                if (kind < 0 || paint < 0) { unpainted++; continue; }
                var key = new Vector2Int(Mathf.FloorToInt((spots[i].x - cl.center.x) / 444f), Mathf.FloorToInt((spots[i].z - cl.center.y) / 444f));
                if (!chunks.TryGetValue(key, out var c)) chunks[key] = c = new FarPatch();
                int at = c.v.Count;
                for (int k = 0; k < 4; k++)
                {
                    c.v.Add(spots[i] + Vector3.up * 0.75f);
                    c.uv.Add(new Vector2(k % 2, k / 2));
                    c.pivot.Add(new Vector4(parking.yaws[i] * Mathf.Deg2Rad, kind, i % 2, 0f));                 // i % 2: a place that only strong devices fill
                    c.card.Add(new Vector4(paints.colors[paint * 3], paints.colors[paint * 3 + 1], paints.colors[paint * 3 + 2], 0f));
                }
                c.t.AddRange(new[] { at, at + 2, at + 1, at + 1, at + 2, at + 3 });
            }
            if (unpainted > 0) Debug.LogWarning($"[CityLife] far cars FAIL: {unpainted} places have a car that the sheet lacks");
            var holder = new GameObject("Parked cars far off").transform;
            holder.SetParent(root, false);
            holder.position = Vector3.zero;
            foreach (var kv in chunks)
            {
                var c = kv.Value;
                var mesh = new Mesh { name = "City_FarCars_" + kv.Key.x + "_" + kv.Key.y };
                if (c.v.Count > 65000) mesh.indexFormat = UnityEngine.Rendering.IndexFormat.UInt32;
                mesh.SetVertices(c.v); mesh.SetUVs(0, c.uv); mesh.SetUVs(1, c.pivot); mesh.SetUVs(2, c.card); mesh.SetTriangles(c.t, 0);
                mesh.RecalculateBounds();
                var b = mesh.bounds; b.Expand(new Vector3(8f, 6f, 8f)); mesh.bounds = b;       // the cards open out from the cars' middles
                var go = new GameObject("FarCars_" + kv.Key.x + "_" + kv.Key.y) { layer = 2 };
                go.transform.SetParent(holder, false);
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                var mr = go.AddComponent<MeshRenderer>();
                mr.sharedMaterial = mat;
                mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                mr.receiveShadows = false;
            }
            Debug.Log($"[CityLife] parked cars far off: {spots.Length - unpainted} cards in {chunks.Count} meshes, {looks.Count} different cars");
        }

        /// <summary>
        /// Flower baskets on the lamps between the city's corners (B2527, Tools/city/build_lamp_baskets.py): two to a lamp, on the ends
        /// of its crossbar, on two lamps in three, red and white along one street and purple and white along the next. Their undersides
        /// are 2 m over the sidewalk. The plants take the gardens' leaf sheet and turn with the seasons. A pool, as the sign lamps.
        /// </summary>
        static string LampBaskets(CityLife cl, Transform root)
        {
            const string art = "Assets/CityLife/Art/";
            const int Pool = 12;
            const float Shown = 55f;
            var model = AssetDatabase.LoadAssetAtPath<GameObject>(art + "Lamp_Baskets.fbx");
            var picture = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "Lamp_Baskets_col.jpg");
            var sheet = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "Garden_Leaf.png");
            var lit = Shader.Find("Universal Render Pipeline/Lit");
            MeshFilter Find(string name) => model != null ? model.GetComponentsInChildren<MeshFilter>(true).FirstOrDefault(f => f.name == name) : null;
            var lamps = root.GetComponentsInChildren<Transform>(true).Where(t => t.name.StartsWith("StreetLamp_Mid_")).ToArray();
            if (picture == null || sheet == null || lit == null || Find("Basket_0_Hull") == null || Find("Basket_1_Hull") == null || Find("Basket_0_Leaves") == null || Find("Basket_1_Leaves") == null || lamps.Length == 0)
            { Debug.LogWarning("[CityLife] lamp baskets FAIL: Lamp_Baskets files missing, or no lamps between the corners"); return "none"; }
            var spots = new List<Vector3>(); var yaws = new List<float>(); var sorts = new List<int>();
            int odd = 0;
            for (int k = 0; k < lamps.Length; k++)
            {
                if (k % 3 == 2) continue;
                // The crossbar is the widest part of the lamp, and the streets run along x and z.
                var parts = lamps[k].GetComponentsInChildren<MeshRenderer>(true);
                if (parts.Length == 0) continue;
                var box = parts[0].bounds;
                foreach (var q in parts) box.Encapsulate(q.bounds);
                if (Mathf.Abs(box.extents.x - box.extents.z) < 0.05f) { odd++; continue; }
                bool alongX = box.extents.x > box.extents.z;
                Vector3 p = lamps[k].position;
                spots.Add(p); yaws.Add(alongX ? 0f : 90f);
                // one color to a street: by the line the street runs on
                sorts.Add(Mathf.Abs(Mathf.RoundToInt((alongX ? p.z - cl.center.y : p.x - cl.center.x) / Cell - 0.5f)) % 2);
            }
            if (spots.Count == 0) { Debug.LogWarning("[CityLife] lamp baskets FAIL: no lamp with a crossbar"); return "none"; }

            var hull = new Material(lit) { name = "Lamp_Basket" };
            hull.SetTexture("_BaseMap", picture); hull.SetFloat("_Smoothness", 0.12f);
            var leaf = new Material(lit) { name = "Garden_Leaves_Lamp" };             // Seasons knows the gardens' leaves by the start of the name
            leaf.SetTexture("_BaseMap", sheet); leaf.SetFloat("_Smoothness", 0.06f);
            leaf.SetFloat("_Cull", 0f); leaf.doubleSidedGI = true;
            leaf.SetFloat("_AlphaClip", 1f); leaf.SetFloat("_Cutoff", 0.4f);
            leaf.EnableKeyword("_ALPHATEST_ON");
            leaf.SetOverrideTag("RenderType", "TransparentCutout");
            leaf.renderQueue = (int)UnityEngine.Rendering.RenderQueue.AlphaTest;

            var holder = new GameObject("Lamp baskets").transform;
            holder.SetParent(root, false);
            holder.position = Vector3.zero;
            var pool = new List<GameObject>(); var poolSorts = new List<int>();
            float view = 2f * Mathf.Tan(30f * Mathf.Deg2Rad), size = 0f;
            for (int k = 0; k < Pool; k++)
            {
                var at = new GameObject("LampBaskets_" + k).transform;
                at.SetParent(holder, false);
                var seen = new List<Renderer>();
                foreach (var (part, look) in new[] { ("Hull", hull), ("Leaves", leaf) })
                {
                    var go = UnityEngine.Object.Instantiate(Find($"Basket_{k % 2}_{part}").gameObject, at);
                    go.name = part;
                    go.transform.localPosition = Vector3.zero;
                    var mr = go.GetComponent<MeshRenderer>();
                    mr.sharedMaterial = look;
                    mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.On;
                    seen.Add(mr);
                }
                var lods = at.gameObject.AddComponent<LODGroup>();
                lods.fadeMode = LODFadeMode.None;
                lods.SetLODs(new[] { new LOD(0.01f, seen.ToArray()) });
                lods.RecalculateBounds();
                lods.SetLODs(new[] { new LOD(Mathf.Min(0.9f, lods.size / (Shown * view)), seen.ToArray()) });
                size = Mathf.Max(size, lods.size);
                at.gameObject.SetActive(false);
                pool.Add(at.gameObject); poolSorts.Add(k % 2);
            }
            var mover = holder.gameObject.AddComponent<CityParking>();
            mover.life = cl;
            mover.spots = spots.ToArray(); mover.yaws = yaws.ToArray();
            mover.cars = pool.ToArray();
            mover.halves = Enumerable.Repeat(new Vector3(0.5f, 0.2f, 0.2f), pool.Count).ToArray();
            mover.indoors = true;                                                       // they hang over the walk: nothing there to test for
            mover.placeSorts = sorts.ToArray(); mover.poolSorts = poolSorts.ToArray();
            mover.lodSize = size; mover.lodEnd = size / (Shown * view);
            return $"{spots.Count} of {lamps.Length} lamps{(odd > 0 ? $", {odd} whose crossbar was not found" : "")}, a pool of {pool.Count}";
        }

        /// <summary>
        /// Parking signs along the curbs (B2521, Tools/city/build_curb_signs.py): two steel posts to a sidewalk, just behind the
        /// curb and outside the walkers' line, their plates turned toward the traffic that comes. Where cars park, a post allows two
        /// hours, or keeps the curb clear for the street sweeper; where none may, it says so or keeps the place for trucks. Every
        /// place has its own sign, out of a pool that a <see cref="CityParking"/> moves to the posts round you.
        /// </summary>
        static string CurbSigns(CityLife cl, Transform root)
        {
            const string art = "Assets/CityLife/Art/Curb_Signs";
            const float Shown = 50f, Out = 7.22f;
            var model = AssetDatabase.LoadAssetAtPath<GameObject>(art + ".fbx");
            var col = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "_col.jpg");
            var lit = Shader.Find("Universal Render Pipeline/Lit");
            var kinds = model != null ? Enumerable.Range(0, 4).Select(k => model.GetComponentsInChildren<MeshFilter>(true).FirstOrDefault(f => f.name == "Curb_Sign_" + k)).ToArray() : new MeshFilter[1];
            if (kinds.Any(k => k == null) || col == null || lit == null) { Debug.LogWarning("[CityLife] parking signs FAIL: Curb_Signs files missing"); return "none"; }
            var parked = cl.GetComponentsInChildren<CityParking>(true).FirstOrDefault(q => q.farCopies && q.anySort);
            if (parked == null) { Debug.LogWarning("[CityLife] parking signs FAIL: no parked cars to go by"); return "none"; }
            var people = UnityEngine.Object.FindObjectsByType<Animator>(FindObjectsInactive.Include, FindObjectsSortMode.None).Select(a => a.transform.position).ToArray();
            var spots = new List<Vector3>(); var yaws = new List<float>(); var sorts = new List<int>();
            var rnd = new System.Random(2521);
            int left = 0;
            Physics.SyncTransforms();
            for (int s = 0; s < cl.segA.Length; s++)
                foreach (int side in new[] { -1, 1 })
                    foreach (int half in new[] { -1, 1 })
                    {
                        double along = rnd.NextDouble(), pick = rnd.NextDouble(), turn = rnd.NextDouble();
                        Vector3 pa = cl.NodePos(cl.segA[s]), pb = cl.NodePos(cl.segB[s]);
                        Vector3 d = CityLife.Flat(pb - pa).normalized, r = new Vector3(d.z, 0f, -d.x) * side;
                        if (Beside(cl, s, r) != Walk.Wide) continue;                     // on a narrow one people walk nearer the curb
                        bool put = false;
                        for (int k = 0; k < 4 && !put; k++)
                        {
                            Vector3 c = (pa + pb) * 0.5f + d * (half * (float)(7.0 + (along * 12.0 + k * 3.0) % 12.0)) + r * Out;
                            c.y = cl.walkY;
                            if (!Clear(c + Vector3.up * 1.45f, new Vector3(0.18f, 1.2f, 0.18f), Quaternion.LookRotation(d))) continue;
                            if (!Physics.Raycast(c + Vector3.up * 0.2f, Vector3.down, out RaycastHit floor, 1f, ~(1 << 2), QueryTriggerInteraction.Ignore) || Mathf.Abs(floor.point.y - cl.walkY) > 0.04f) continue;
                            if (cl.busStops.Any(b => (b - new Vector2(c.x, c.z)).sqrMagnitude < 100f)) continue;
                            if (people.Any(q => CityLife.Flat(q - c).sqrMagnitude < 1.5f)) continue;
                            bool cars = parked.spots.Any(q => CityLife.Flat(q - c).sqrMagnitude < 25f);
                            // The traffic on this side goes along d * side: the plates face it, turned a third of the way to the street.
                            Vector3 face = -d * (side * 0.82f) - r * 0.57f;
                            spots.Add(c);
                            yaws.Add(Mathf.Atan2(face.x, face.z) * Mathf.Rad2Deg + (float)(turn * 16.0 - 8.0));
                            sorts.Add(cars ? (pick < 0.6 ? 0 : 1) : pick < 0.7 ? 2 : 3);
                            put = true;
                        }
                        if (!put) left++;
                    }
            if (spots.Count < 40) Debug.LogWarning($"[CityLife] parking signs FAIL: room for only {spots.Count}");
            if (spots.Count == 0) return "none";

            var mat = new Material(lit) { name = "Curb_Signs" };
            mat.SetTexture("_BaseMap", col); mat.SetFloat("_Smoothness", 0.42f);
            var holder = new GameObject("Parking signs").transform;
            holder.SetParent(root, false);
            holder.position = Vector3.zero;
            // the sorts mixed through the pool, as a 3 GB device uses only its first half
            int[] pattern = { 0, 1, 2, 0, 1, 2, 0, 3 };
            var pool = new List<GameObject>(); var poolSorts = new List<int>();
            float view = 2f * Mathf.Tan(30f * Mathf.Deg2Rad), size = 0f;
            for (int k = 0; k < 24; k++)
            {
                int kind = pattern[k % pattern.Length];
                var at = new GameObject("ParkingSign_" + k).transform;
                at.SetParent(holder, false);
                var go = UnityEngine.Object.Instantiate(kinds[kind].gameObject, at);
                go.name = kinds[kind].name;
                go.transform.localPosition = Vector3.zero;
                var mr = go.GetComponent<MeshRenderer>();
                mr.sharedMaterial = mat;
                mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.On;
                var post = at.gameObject.AddComponent<CapsuleCollider>();
                post.center = new Vector3(0f, 1.38f, 0f); post.height = 2.76f; post.radius = 0.04f;
                var lods = at.gameObject.AddComponent<LODGroup>();
                lods.fadeMode = LODFadeMode.None;
                lods.SetLODs(new[] { new LOD(0.05f, new Renderer[] { mr }) });
                lods.RecalculateBounds();
                lods.SetLODs(new[] { new LOD(Mathf.Min(0.9f, lods.size / (Shown * view)), new Renderer[] { mr }) });
                size = Mathf.Max(size, lods.size);
                at.gameObject.SetActive(false);
                pool.Add(at.gameObject); poolSorts.Add(kind);
            }
            var mover = holder.gameObject.AddComponent<CityParking>();
            mover.life = cl;
            mover.spots = spots.ToArray(); mover.yaws = yaws.ToArray();
            mover.cars = pool.ToArray();
            mover.halves = Enumerable.Repeat(new Vector3(0.1f, 1.1f, 0.1f), pool.Count).ToArray();
            mover.placeSorts = sorts.ToArray(); mover.poolSorts = poolSorts.ToArray();
            mover.lodSize = size; mover.lodEnd = size / (Shown * view);
            return $"{spots.Count} posts ({string.Join(", ", Enumerable.Range(0, 4).Select(k => sorts.Count(q => q == k)))} of the four kinds), {left} places had no room, a pool of {pool.Count}";
        }

        /// <summary>
        /// The moving cars past where the real ones are (B2514): the pool of cars reaches about 200 m, and from there on every
        /// avenue lay empty, without one headlight at night. Each car is a card of the parked cars' sheet and a card for the
        /// glare of its lamps. CityLife/FarTraffic finds their places from the time alone: groups start at each green and drive
        /// from crossing to crossing in step with the signals. One mesh, two materials, no script.
        /// </summary>
        static void FarTraffic(CityLife cl, Transform root)
        {
            const string sheet = "Assets/CityLife/Art/Far_Cars.png", paintFile = "Assets/CityLife/Data/far_cars.json";
            var kinds = new[] { "Car", "Truck", "Sedan", "Hatch", "Van", "Wagon" };               // the rows of the sheet
            var shader = Shader.Find("CityLife/FarTraffic");
            var picture = AssetDatabase.LoadAssetAtPath<Texture2D>(sheet);
            if (shader == null || !shader.isSupported || picture == null || !File.Exists(paintFile)) { Debug.LogWarning("[CityLife] far traffic FAIL: the shader, the sheet or far_cars.json is missing"); return; }
            var paints = JsonUtility.FromJson<FarCarPaints>(File.ReadAllText(paintFile));
            var ways = new[] { new Vector2Int(0, 1), new Vector2Int(1, 0), new Vector2Int(0, -1), new Vector2Int(-1, 0) };       // as the shader turns them
            var at = new Dictionary<Vector2Int, int>();
            for (int k = 0; k < cl.nodes.Length; k++) at[cl.nodes[k]] = k;
            var joined = new HashSet<(Vector2Int, Vector2Int)>();
            for (int s = 0; s < cl.segA.Length; s++) { joined.Add((cl.nodes[cl.segA[s]], cl.nodes[cl.segB[s]])); joined.Add((cl.nodes[cl.segB[s]], cl.nodes[cl.segA[s]])); }
            var v = new List<Vector3>(); var uv = new List<Vector4>(); var way = new List<Vector4>(); var car = new List<Vector4>(); var paint = new List<Vector4>();
            var cards = new List<int>(); var glares = new List<int>();
            var rnd = new System.Random(2514);
            int streets = 0, made = 0;
            for (int q = 0; q < ways.Length; q++)
                foreach (var first in cl.nodes)
                {
                    if (joined.Contains((first - ways[q], first))) continue;                            // not where a street begins
                    int blocks = 0;
                    for (var n = first; joined.Contains((n, n + ways[q])); n += ways[q]) blocks++;
                    if (blocks < 4) continue;                                                       // too short to be seen that far along
                    streets++;
                    // From one crossing's green to the next one's, and when the first one's comes (CityLife.Green).
                    float gap = Mathf.Repeat(cl.Phase(at[first]) - cl.Phase(at[first + ways[q]]), CityLife.Cycle);
                    if (gap < 5f) gap += CityLife.Cycle;
                    float green = (ways[q].x == 0 ? CityLife.Cycle * 0.5f : 0f) - cl.Phase(at[first]);
                    int groups = Mathf.CeilToInt(blocks * gap / CityLife.Cycle) + 1;
                    for (int g = 0; g < groups; g++)
                    {
                        float back = 0f;
                        for (int place = 0; place < 5; place++)
                        {
                            if (rnd.NextDouble() < 0.2) continue;
                            int look = rnd.Next(paints.names.Length);
                            int kind = Array.IndexOf(kinds, paints.names[look].Split('_')[0]);
                            var color = new Vector4(paints.colors[look * 3], paints.colors[look * 3 + 1], paints.colors[look * 3 + 2], 0f);
                            if (rnd.NextDouble() < 0.2) { kind = 0; color = new Vector4(0.70f, 0.37f, 0.012f, 0f); }      // a cab
                            if (kind < 0) continue;
                            float busy = (float)rnd.NextDouble();
                            var w = new Vector4(blocks, gap, green + g * CityLife.Cycle + place * 1.7f, groups * CityLife.Cycle);
                            for (int part = 0; part < 2; part++)
                            {
                                int o = v.Count;
                                for (int k = 0; k < 4; k++)
                                {
                                    v.Add(cl.NodePos(at[first])); uv.Add(new Vector4(k % 2, k / 2, q, busy)); way.Add(w);
                                    car.Add(new Vector4(back, kind, made % 2, part)); paint.Add(color);
                                }
                                (part == 0 ? cards : glares).AddRange(new[] { o, o + 2, o + 1, o + 1, o + 2, o + 3 });
                            }
                            back += 7f;
                            made++;
                        }
                    }
                }
            if (made == 0) { Debug.LogWarning("[CityLife] far traffic FAIL: no street of four blocks or more"); return; }
            var mesh = new Mesh { name = "City_FarTraffic", subMeshCount = 2 };
            if (v.Count > 65000) mesh.indexFormat = UnityEngine.Rendering.IndexFormat.UInt32;
            mesh.SetVertices(v); mesh.SetUVs(0, uv); mesh.SetUVs(1, way); mesh.SetUVs(2, car); mesh.SetUVs(3, paint);
            mesh.SetTriangles(cards, 0); mesh.SetTriangles(glares, 1);
            var box = new Bounds(cl.NodePos(0), Vector3.one * 10f);                          // the cars leave their points: the whole network
            for (int k = 0; k < cl.nodes.Length; k++) box.Encapsulate(cl.NodePos(k));
            box.Expand(20f);
            mesh.bounds = box;
            Material Made(string name, float part)
            {
                var m = new Material(shader) { name = name };
                m.SetTexture("_BaseMap", picture);
                m.SetFloat("_Part", part);
                m.SetFloat("_From", CityLife.CarFar);
                m.SetFloat("_Dst", part > 0.5f ? 1f : 0f);                                            // BlendMode.One or Zero
                m.SetFloat("_Deep", part > 0.5f ? 0f : 1f);
                if (part > 0.5f) { m.SetOverrideTag("RenderType", "Transparent"); m.renderQueue = (int)UnityEngine.Rendering.RenderQueue.Transparent + 20; }
                return m;
            }
            var go = new GameObject("Traffic far off") { layer = 2 };
            go.transform.SetParent(root, false);
            go.transform.position = Vector3.zero;
            go.AddComponent<MeshFilter>().sharedMesh = mesh;
            var mr = go.AddComponent<MeshRenderer>();
            mr.sharedMaterials = new[] { Made("City_FarTraffic", 0f), Made("City_FarTraffic_Lamps", 1f) };
            mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            mr.receiveShadows = false;
            Debug.Log($"[CityLife] traffic far off: {made} cars on {streets} lanes, {v.Count} points");
        }

        static bool IsParked(Transform t) => new[] { "VehCar", "VehTruck", "VehSedan", "VehHatch", "VehVan", "VehWagon" }.Any(n => t.name.Contains(n));

        static int ClearRails(Transform world)
        {
            // Measured to the car's center: a car is about 4.6 m long, so 4 m of clear curb past its end is 6.5 m.
            var gone = new List<GameObject>();
            var nearest = new float[Rails.Length];
            for (int k = 0; k < nearest.Length; k++) nearest[k] = float.MaxValue;
            int seen = 0;
            var all = new List<Transform>();
            foreach (var rootGo in world.gameObject.scene.GetRootGameObjects()) all.AddRange(rootGo.GetComponentsInChildren<Transform>(true));
            foreach (var t in all)
            {
                if (!IsParked(t) || t.GetComponentInParent<CityLife>() != null) continue;
                if (t.parent != null && IsParked(t.parent)) continue;
                seen++;
                var p = new Vector2(t.position.x, t.position.z);
                bool hit = false;
                for (int k = 0; k < Rails.Length; k++)
                {
                    float d = (p - Rails[k]).magnitude;
                    nearest[k] = Mathf.Min(nearest[k], d);
                    if (d < 6.5f) hit = true;
                }
                if (hit) gone.Add(t.gameObject);
            }
            foreach (var g in gone) UnityEngine.Object.DestroyImmediate(g);
            Debug.Log($"[CityLife] hitch rails: {seen} parked cars in the scene, nearest to each rail " +
                      string.Join(", ", nearest.Select(n => n < 1e6f ? n.ToString("0.0") + " m" : "none")) + $"; {gone.Count} moved");
            return gone.Count;
        }

        // ------------------------------------------------------------------ bus shelters (B1059)

        /// <summary>Bus shelters on about one street in three, mid-block on the right-hand sidewalk for one way of
        /// travel: a glazed back and sides, a roof, a bench and a blue stop sign by the curb. One shared mesh; each
        /// one only where the sidewalk is clear and leaves the walkers' line (29.4 m from the block's center) open.</summary>
        static int BusStops(CityLife cl, Transform root)
        {
            var holder = new GameObject("Bus shelters").transform;
            holder.SetParent(root, false);
            holder.position = Vector3.zero;
            var model = ShelterModel(holder);
            model.SetActive(false);
            propFeet.Clear();                                       // for SidewalkWear: the shelters first, the furniture after them
            var rnd = new System.Random(1059);
            var stops = new List<Vector2>(); var dirs = new List<Vector2>();
            for (int s = 0; s < cl.segA.Length; s++)
            {
                if (rnd.Next(3) != 0) continue;
                bool fwd = rnd.Next(2) == 0;
                Vector3 pa = cl.NodePos(fwd ? cl.segA[s] : cl.segB[s]), pb = cl.NodePos(fwd ? cl.segB[s] : cl.segA[s]);
                Vector3 d = CityLife.Flat(pb - pa).normalized, r = new Vector3(d.z, 0f, -d.x);
                if (Beside(cl, s, r) != Walk.Wide) continue;                // no room for a shelter by a park's 3 m sidewalk (B2245)
                Vector3 c = Vector3.Lerp(pa, pb, 0.5f) + d * (float)(rnd.NextDouble() * 10.0 - 5.0) + r * 9.6f;
                c.y = cl.walkY;
                var rot = Quaternion.LookRotation(-r, Vector3.up);          // open side toward the street
                if (!Clear(c + Vector3.up * 1.4f, new Vector3(2.6f, 1.2f, 1.0f), rot)) continue;
                // Out in the open, never under a roof: the cathedral's open front had one standing among its pews, where
                // the box test above found no wall to hit (B2034; user: "Walk through bus station at cathedral").
                if (Physics.Raycast(c + Vector3.up * 0.5f, Vector3.up, 40f, ~(1 << 2), QueryTriggerInteraction.Ignore)) continue;
                var go = UnityEngine.Object.Instantiate(model, holder);
                go.name = "BusShelter_" + stops.Count;
                go.transform.SetPositionAndRotation(c, rot);
                propFeet.Add(("Shelter", c, rot));
                go.SetActive(true);
                Vector3 curb = c - r * 2.4f;
                stops.Add(new Vector2(curb.x, curb.z));
                dirs.Add(new Vector2(d.x, d.z));
            }
            cl.busStops = stops.ToArray();
            cl.busStopDir = dirs.ToArray();
            // The lamp under each roof really lights the bench and whoever waits there (B2223): one more spot for the few
            // lights WorldLamps moves to the nearest lamps, a small one as on a porch, with no halo of its own.
            var lamps = UnityEngine.Object.FindFirstObjectByType<global::World.WorldLamps>(FindObjectsInactive.Include);
            if (lamps == null || lamps.lamps == null) Debug.LogWarning("[CityLife] shelter lights FAIL: no WorldLamps");
            else
            {
                var at = new List<Vector3>();
                foreach (Transform t in holder) if (t.gameObject.activeSelf) at.Add(t.TransformPoint(new Vector3(0f, 0f, 0.3f)));
                var heads = lamps.heads != null && lamps.heads.Length == lamps.lamps.Length ? lamps.heads : new float[lamps.lamps.Length];
                lamps.lamps = lamps.lamps.Concat(at).ToArray();
                lamps.heads = heads.Concat(at.Select(_ => -2.15f)).ToArray();
                EditorUtility.SetDirty(lamps);
                Debug.Log($"[CityLife] shelter lights: {at.Count} shelters lit by the street lamps' moving lights");
            }
            return stops.Count;
        }

        /// <summary>Sidewalk furniture (B1986, Tools/city/build_street_props.py): a fire hydrant, a trash can, a mailbox or
        /// a newspaper box here and there on both sidewalks of every street, behind the walkers' line, away from the
        /// crossings and the bus shelters, and only where the paving is clear of doors, steps, rails and people. Each is
        /// solid, so nobody walks through one.</summary>
        static int StreetProps(CityLife cl, Transform root)
        {
            const string art = "Assets/CityLife/Art/";
            var model = AssetDatabase.LoadAssetAtPath<GameObject>(art + "Street_Props.fbx");
            var col = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "Street_Props_col.jpg");
            var lit = Shader.Find("Universal Render Pipeline/Lit");
            if (model == null || col == null || lit == null) { Debug.LogWarning("[CityLife] street furniture FAIL: Street_Props files missing"); return 0; }
            var mat = new Material(lit) { name = "Street_Props" };
            mat.SetTexture("_BaseMap", col);
            mat.SetFloat("_Smoothness", 0.3f);
            streetMat = mat;
            // name, collider radius, height, turned to face the street
            var kinds = new (string name, float r, float h, bool turn)[] { ("Prop_Hydrant", 0.17f, 0.7f, true), ("Prop_Bin", 0.32f, 0.94f, false), ("Prop_Mailbox", 0.3f, 1.35f, false), ("Prop_News", 0.26f, 1.28f, false) };
            streetParts = model.GetComponentsInChildren<MeshFilter>(true);
            var holder = new GameObject("Street furniture").transform;
            holder.SetParent(root, false);
            holder.position = Vector3.zero;
            var people = UnityEngine.Object.FindObjectsByType<Animator>(FindObjectsInactive.Include, FindObjectsSortMode.None).Select(a => a.transform.position).ToArray();
            var rnd = new System.Random(1986);
            int made = MainStreetProps(cl, holder, people);
            for (int s = 0; s < cl.segA.Length; s++)
                for (int spot = 0; spot < 4; spot++)
                {
                    // Two to a sidewalk: one in each half of the block.
                    int side = spot < 2 ? -1 : 1, half = spot % 2 == 0 ? -1 : 1;
                    int kind = rnd.Next(kinds.Length); double along = rnd.NextDouble(), skip = rnd.NextDouble();
                    if (skip > 0.85) continue;
                    Vector3 pa = cl.NodePos(cl.segA[s]), pb = cl.NodePos(cl.segB[s]);
                    Vector3 d = CityLife.Flat(pb - pa).normalized, r = new Vector3(d.z, 0f, -d.x) * side;
                    Vector3 c = Vector3.Lerp(pa, pb, 0.5f) + d * (half * (float)(5.0 + along * 19.0)) + r * 9.4f;
                    c.y = cl.walkY;
                    if (Beside(cl, s, r) == Walk.None) continue;
                    var k = kinds[kind];
                    var rot = Quaternion.LookRotation(k.turn ? -r : r, Vector3.up);
                    if (!Clear(c + Vector3.up * 1.1f, new Vector3(0.9f, 1.0f, 0.9f), rot)) continue;
                    if (cl.busStops.Any(b => (b - new Vector2(c.x, c.z)).sqrMagnitude < 64f)) continue;
                    if (people.Any(q => CityLife.Flat(q - c).sqrMagnitude < 4f)) continue;
                    if (PlaceProp(k.name, k.r, k.h, c, rot, holder, k.name.Replace("Prop_", "Street") + "_" + made) != null) made++;
                }
            TrashDay(cl, holder, people);
            return made;
        }

        /// <summary>The traffic signals' control cabinets (B2529, Tools/city/build_signal_cabinet.py): one near each crossing, in line with the
        /// hydrants and mailboxes, its door to the buildings so that whoever opens it sees the signals. About one in three is
        /// painted with horses. Each is solid and drawn to about 75 m.</summary>
        static string SignalCabinets(CityLife cl, Transform root)
        {
            const string art = "Assets/CityLife/Art/Signal_Cabinet";
            var model = AssetDatabase.LoadAssetAtPath<GameObject>(art + ".fbx");
            var col = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "_col.jpg");
            var lit = Shader.Find("Universal Render Pipeline/Lit");
            var kinds = Enumerable.Range(0, 2).Select(k => model != null ? model.GetComponentsInChildren<MeshFilter>(true).FirstOrDefault(f => f.name == "Cabinet_" + k) : null).ToArray();
            if (kinds.Any(k => k == null) || col == null || lit == null) { Debug.LogWarning("[CityLife] signal cabinets FAIL: Signal_Cabinet files missing"); return "none"; }
            var look = new Material(lit) { name = "Signal_Cabinet" };
            look.SetTexture("_BaseMap", col); look.SetFloat("_Smoothness", 0.38f);
            var holder = new GameObject("Signal cabinets").transform;
            holder.SetParent(root, false);
            holder.position = Vector3.zero;
            var people = UnityEngine.Object.FindObjectsByType<Animator>(FindObjectsInactive.Include, FindObjectsSortMode.None).Select(a => a.transform.position).ToArray();
            var rnd = new System.Random(2529);
            var done = new HashSet<int>();
            int made = 0, painted = 0;
            float view = 2f * Mathf.Tan(30f * Mathf.Deg2Rad);
            Physics.SyncTransforms();
            foreach (int s in Enumerable.Range(0, cl.segA.Length).OrderBy(_ => rnd.Next()))
                foreach (bool first in new[] { true, false })
                {
                    int node = first ? cl.segA[s] : cl.segB[s];
                    if (done.Contains(node)) continue;
                    Vector3 pa = cl.NodePos(node), pb = cl.NodePos(first ? cl.segB[s] : cl.segA[s]);
                    Vector3 d = CityLife.Flat(pb - pa).normalized;
                    foreach (int side in new[] { -1, 1 })
                    {
                        Vector3 r = new Vector3(d.z, 0f, -d.x) * side;
                        if (Beside(cl, s, r) != Walk.Wide) continue;
                        bool placed = false;
                        foreach (float from in new[] { 15.4f, 17.2f, 19f })                // past the curb ramps and the signal's pole
                        {
                            Vector3 c = pa + d * from + r * 9.45f;
                            c.y = cl.walkY;
                            var rot = Quaternion.LookRotation(r, Vector3.up);
                            if (!Clear(c + Vector3.up * 1.1f, new Vector3(0.85f, 1.0f, 0.75f), rot)) continue;
                            if (cl.busStops.Any(b => (b - new Vector2(c.x, c.z)).sqrMagnitude < 64f)) continue;
                            if (people.Any(q => CityLife.Flat(q - c).sqrMagnitude < 4f)) continue;
                            bool paved = true;
                            foreach (float e in new[] { -0.42f, 0.42f })
                                paved &= Physics.Raycast(c + rot * new Vector3(e, 1f, 0f), Vector3.down, out RaycastHit hit, 2f, ~(1 << 2), QueryTriggerInteraction.Ignore) && Mathf.Abs(hit.point.y - cl.walkY) < 0.03f;
                            if (!paved) continue;
                            int kind = rnd.NextDouble() < 0.34 ? 1 : 0;
                            var at = new GameObject("StreetCabinet_" + made).transform;
                            at.SetParent(holder, false);
                            at.SetPositionAndRotation(c, rot);
                            propFeet.Add(("Cabinet", c, rot));
                            var go = UnityEngine.Object.Instantiate(kinds[kind].gameObject, at);
                            go.name = "Model";
                            go.transform.localPosition = Vector3.zero;
                            var mr = go.GetComponent<MeshRenderer>();
                            mr.sharedMaterial = look;
                            var lod = at.gameObject.AddComponent<LODGroup>();
                            lod.fadeMode = LODFadeMode.None;
                            lod.SetLODs(new[] { new LOD(0.01f, new Renderer[] { mr }) });
                            lod.RecalculateBounds();
                            lod.SetLODs(new[] { new LOD(lod.size / (75f * view), new Renderer[] { mr }) });
                            var solid = at.gameObject.AddComponent<BoxCollider>();
                            solid.center = new Vector3(0f, 0.785f, 0f); solid.size = new Vector3(0.9f, 1.57f, 0.6f);
                            Physics.SyncTransforms();
                            made++; painted += kind; placed = true;
                            break;
                        }
                        if (placed) { done.Add(node); break; }
                    }
                }
            if (made == 0) Debug.LogWarning("[CityLife] signal cabinets FAIL: no place found");
            return $"{made} at {cl.nodes.Length} crossings, {painted} of them painted";
        }

        /// <summary>Trash day (B2488, Tools/city/build_curb_trash.py): three tied black bags and a bundle of flattened boxes on about one
        /// city sidewalk in three, in line with the hydrants and mailboxes, behind the walkers and never by a park, a bus stop,
        /// a door or a landmark's people. Each pile is solid and drawn to about 65 m.</summary>
        static void TrashDay(CityLife cl, Transform holder, Vector3[] people)
        {
            const string art = "Assets/CityLife/Art/Curb_Trash";
            var model = AssetDatabase.LoadAssetAtPath<GameObject>(art + ".fbx");
            var col = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "_col.jpg");
            var nor = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "_nor.jpg");
            var lit = Shader.Find("Universal Render Pipeline/Lit");
            var parts = model != null ? model.GetComponentsInChildren<MeshFilter>(true) : new MeshFilter[0];
            var near = parts.FirstOrDefault(f => f.name == "Curb_Trash"); var far = parts.FirstOrDefault(f => f.name == "Curb_Trash_Far");
            if (near == null || far == null || col == null || nor == null || lit == null) { Debug.LogWarning("[CityLife] trash day FAIL: Curb_Trash files missing"); return; }
            Material Made(string name, float smooth)
            {
                var m = new Material(lit) { name = name };
                m.SetTexture("_BaseMap", col); m.SetFloat("_Smoothness", smooth);
                m.SetTexture("_BumpMap", nor); m.EnableKeyword("_NORMALMAP");
                return m;
            }
            Material plastic = Made("Trash_Plastic", 0.62f), cardboard = Made("Trash_Cardboard", 0.08f);
            Renderer Part(MeshFilter part, Transform at, bool shadow)
            {
                var go = UnityEngine.Object.Instantiate(part.gameObject, at);
                go.name = part.name;
                go.transform.localPosition = Vector3.zero;
                var mr = go.GetComponent<MeshRenderer>();
                // the boxes stand in front of the bags: of the model's two pieces, theirs is the one farther ahead
                var mesh = part.sharedMesh; var to = part.transform.localToWorldMatrix;
                float Ahead(int k) => to.MultiplyPoint3x4(mesh.GetSubMesh(k).bounds.center).z;
                if (mesh.subMeshCount != 2) Debug.LogWarning($"[CityLife] trash day FAIL: {part.name} has {mesh.subMeshCount} pieces, not 2");
                bool boxesFirst = mesh.subMeshCount > 1 && Ahead(0) > Ahead(1);
                mr.sharedMaterials = Enumerable.Range(0, mesh.subMeshCount).Select(k => k == 0 == boxesFirst ? cardboard : plastic).ToArray();
                mr.shadowCastingMode = shadow ? UnityEngine.Rendering.ShadowCastingMode.On : UnityEngine.Rendering.ShadowCastingMode.Off;
                return mr;
            }
            var rnd = new System.Random(2488);
            int piles = 0;
            Physics.SyncTransforms();
            for (int s = 0; s < cl.segA.Length; s++)
                foreach (int side in new[] { -1, 1 })
                {
                    double pick = rnd.NextDouble(), along = rnd.NextDouble(), turn = rnd.NextDouble();
                    if (pick > 0.36) continue;
                    Vector3 pa = cl.NodePos(cl.segA[s]), pb = cl.NodePos(cl.segB[s]);
                    Vector3 d = CityLife.Flat(pb - pa).normalized, r = new Vector3(d.z, 0f, -d.x) * side;
                    if (Beside(cl, s, r) != Walk.Wide) continue;
                    for (int k = 0; k < 5; k++)
                    {
                        float at = (float)((along + k * 0.2) % 1.0) * 40f - 20f;
                        Vector3 c = Vector3.Lerp(pa, pb, 0.5f) + d * at + r * 9.5f;
                        c.y = cl.walkY;
                        var rot = Quaternion.LookRotation(-r, Vector3.up) * Quaternion.Euler(0f, (float)(turn * 24.0 - 12.0), 0f);
                        if (!Clear(c + Vector3.up * 1.1f, new Vector3(1.05f, 1.0f, 0.8f), rot)) continue;
                        if (cl.busStops.Any(b => (b - new Vector2(c.x, c.z)).sqrMagnitude < 81f)) continue;
                        if (people.Any(q => CityLife.Flat(q - c).sqrMagnitude < 9f)) continue;
                        // on the paving with both ends, and not where a block's sidewalk gives way to a landmark's own ground
                        bool paved = true;
                        foreach (float e in new[] { -0.7f, 0.7f })
                            paved &= Physics.Raycast(c + rot * new Vector3(e, 1f, 0f), Vector3.down, out RaycastHit hit, 2f, ~(1 << 2), QueryTriggerInteraction.Ignore) && Mathf.Abs(hit.point.y - cl.walkY) < 0.04f;
                        if (!paved) continue;
                        var pile = new GameObject("StreetTrash_" + piles).transform;
                        pile.SetParent(holder, false);
                        pile.SetPositionAndRotation(c, rot);
                        propFeet.Add(("Trash", c, rot));
                        var group = pile.gameObject.AddComponent<LODGroup>();
                        group.fadeMode = LODFadeMode.None;
                        group.SetLODs(new[] { new LOD(0.07f, new[] { Part(near, pile, true) }), new LOD(0.018f, new[] { Part(far, pile, false) }) });
                        group.RecalculateBounds();
                        var solid = pile.gameObject.AddComponent<BoxCollider>();
                        solid.center = new Vector3(0f, 0.28f, 0.05f); solid.size = new Vector3(1.4f, 0.56f, 0.8f);
                        Physics.SyncTransforms();
                        piles++;
                        break;
                    }
                }
            Debug.Log($"[CityLife] trash day: {piles} piles of bags and boxes at the curb");
        }

        // Window bays along the two sides of each plain city building's ground floor (build_town_art.py CITY_MODELS).
        static readonly Dictionary<string, Vector2Int> ShopBays = new Dictionary<string, Vector2Int>
        {
            { "CityLow1", new Vector2Int(6, 4) }, { "CityLow2", new Vector2Int(8, 4) }, { "CityLow3", new Vector2Int(4, 4) },
            { "CityMid1", new Vector2Int(6, 6) }, { "CityMid2", new Vector2Int(8, 6) }, { "CityMid3", new Vector2Int(6, 4) },
            { "CityTower1", new Vector2Int(8, 8) }, { "CityTower2", new Vector2Int(6, 6) }, { "CityTower3", new Vector2Int(8, 6) },
        };

        /// <summary>What the shop behind a window sells: 1 clothes, 2 things for the home, 0 food and books (B2230).</summary>
        static int Sells(string model, int side, int window, int windows) =>
            (model.Sum(ch => (int)ch) + side + (side == 0 || side == 3 ? windows - 1 - window : window)) % 3;

        /// <summary>
        /// What stands in the shop windows of the plain city buildings (B2175): kitchen goods, travel and books, clothes on
        /// stands, and things for the home (Tools/city/build_window_displays.py), in place of the plain boxes, green cones and
        /// faceted dress forms the buildings had built in. A small pool is moved to the windows near you by a
        /// <see cref="CityParking"/>; farther off the picture of the stocked shop behind the glass is enough.
        /// </summary>
        static string WindowDisplays(CityLife cl, Transform root, Prop[] props)
        {
            const string art = "Assets/CityLife/Art/";
            const int Pool = 18;
            const float Bay = 3.4f, Floor = 0.55f, Shown = 34f;                  // the shops' floor over the building's foot (_shopfronts)
            var model = AssetDatabase.LoadAssetAtPath<GameObject>(art + "Window_Displays.fbx");
            var col = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "Window_Displays_col.jpg");
            var lit = Shader.Find("Universal Render Pipeline/Lit");
            var kinds = model != null ? model.GetComponentsInChildren<MeshFilter>(true).OrderBy(f => f.name).ToArray() : new MeshFilter[0];
            if (kinds.Length == 0 || col == null || lit == null) { Debug.LogWarning("[CityLife] shop window displays FAIL: Window_Displays files missing"); return "none"; }

            var hits = new RaycastHit[32];
            var spots = new List<Vector3>(); var yaws = new List<float>(); var sorts = new List<int>();
            // What a shop has in its windows follows what it sells (B2193): 1 clothes, 2 things for the home, 0 the rest. Each window has a
            // shop of its own (B2230), worked out as build_town_art.shop_window does; on sides 0 and 3 it counts the windows from the other end.
            int Shows(string kind) => kind.Contains("Clothes") ? 1 : kind.EndsWith("Home") ? 2 : 0;
            foreach (var p in props)
            {
                if (p.m == null || !ShopBays.TryGetValue(p.m, out var bays)) continue;
                for (int side = 0; side < 4; side++)
                {
                    bool ends = side > 1;
                    int n = (ends ? bays.y : bays.x) / 2;
                    float along = (ends ? bays.y : bays.x) * Bay, face = (ends ? bays.x : bays.y) * Bay * 0.5f;
                    float yaw = p.r + (ends ? 90f : 0f) + (side % 2 == 0 ? 0f : 180f);
                    var rot = Quaternion.Euler(0f, yaw, 0f);
                    Vector3 o = rot * Vector3.forward, a = rot * Vector3.right;
                    for (int w = 0; w < n; w++)
                    {
                        // The middle of the window, half way between the glass and the picture of the shop behind it.
                        Vector3 at = new Vector3(p.x, p.y + Floor, p.z) + o * (face - 0.5f) + a * (-along * 0.5f + Bay + w * 2f * Bay);
                        Vector3 outside = at + o * 1.9f; outside.y = cl.walkY + 1.6f;
                        bool paved = false, blocked = false;                     // a window against the next building shows nothing
                        int got = Physics.RaycastNonAlloc(outside, Vector3.down, hits, 2.2f, ~(1 << 2), QueryTriggerInteraction.Ignore);
                        for (int q = 0; q < got; q++)
                        {
                            if (hits[q].collider.GetComponentInParent<Animator>() != null) continue;
                            float up = hits[q].point.y - cl.walkY;
                            if (Mathf.Abs(up) < 0.08f) paved = true; else if (up > 1.2f) blocked = true;
                        }
                        if (!paved || blocked) continue;
                        spots.Add(at); yaws.Add(yaw); sorts.Add(Sells(p.m, side, w, n));
                    }
                }
            }
            if (spots.Count == 0) { Debug.LogWarning("[CityLife] shop window displays FAIL: no window found"); return "none"; }

            var mat = new Material(lit) { name = "Window_Displays" };
            mat.SetTexture("_BaseMap", col);
            mat.SetFloat("_Smoothness", 0.2f);
            // Lit with the shop after dark, like the picture behind them, or they would stand as black shapes before it.
            var lamps = UnityEngine.Object.FindFirstObjectByType<global::World.WorldLamps>(FindObjectsInactive.Include);
            if (lamps != null) lamps.signs = (lamps.signs ?? new Material[0]).Append(mat).ToArray();
            else Debug.LogWarning("[CityLife] shop window displays FAIL: no WorldLamps to light them at night");

            var holder = new GameObject("Shop window displays").transform;
            holder.SetParent(root, false);
            holder.position = Vector3.zero;
            var pool = new List<GameObject>(); var poolSorts = new List<int>();
            float view = 2f * Mathf.Tan(30f * Mathf.Deg2Rad), size = 0f;
            for (int k = 0; k < Pool; k++)
            {
                var mine = kinds.Where(f => Shows(f.name) == k % 3).ToArray();       // a third of the pool for each sort of shop
                if (mine.Length == 0) { Debug.LogWarning("[CityLife] shop window displays FAIL: none of sort " + k % 3); continue; }
                var kind = mine[k / 3 % mine.Length];
                var at = new GameObject("WindowDisplay_" + k).transform;
                at.SetParent(holder, false);
                var go = UnityEngine.Object.Instantiate(kind.gameObject, at);
                go.name = kind.name;
                go.transform.localPosition = Vector3.zero;
                var mr = go.GetComponent<MeshRenderer>();
                mr.sharedMaterial = mat;
                mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                var lods = at.gameObject.AddComponent<LODGroup>();
                lods.fadeMode = LODFadeMode.None;
                lods.SetLODs(new[] { new LOD(0.05f, new Renderer[] { mr }) });
                lods.RecalculateBounds();
                lods.SetLODs(new[] { new LOD(Mathf.Min(0.9f, lods.size / (Shown * view)), new Renderer[] { mr }) });
                size = Mathf.Max(size, lods.size);
                at.gameObject.SetActive(false);
                pool.Add(at.gameObject);
                poolSorts.Add(k % 3);
            }
            var mover = holder.gameObject.AddComponent<CityParking>();
            mover.life = cl;
            mover.spots = spots.ToArray();
            mover.yaws = yaws.ToArray();
            mover.cars = pool.ToArray();
            mover.halves = Enumerable.Repeat(new Vector3(1.4f, 0.7f, 0.33f), pool.Count).ToArray();
            mover.indoors = true;
            mover.placeSorts = sorts.ToArray(); mover.poolSorts = poolSorts.ToArray();
            mover.lodSize = size; mover.lodEnd = size / (Shown * view);
            return $"{spots.Count} windows, {kinds.Length} displays, a pool of {pool.Count}";
        }

        /// <summary>A material of CityLife/ShopSpill: lamplight that falls on the city's own paving and shows its bricks, squares and
        /// joints (B2343).</summary>
        static Material GroundLight(Shader shader, string name)
        {
            var m = new Material(shader) { name = name };
            const string town = "Assets/World/Art/Textures/Town/";
            var brick = AssetDatabase.LoadAssetAtPath<Texture2D>(town + "city_court_diff.jpg");
            var pave = AssetDatabase.LoadAssetAtPath<Texture2D>(town + "city_pave_diff.jpg");
            if (brick != null) m.SetTexture("_Brick", brick);
            if (pave != null) m.SetTexture("_Pave", pave);
            if (brick == null || pave == null) Debug.LogWarning("[CityLife] light on the paving FAIL: a paving picture is missing, so it stays plain");
            return m;
        }

        /// <summary>After dark the shop windows of the plain city buildings throw warm light on the sidewalk in front of them
        /// (B2161): a patch of CityLife/ShopSpill before every window that has paving outside, in one mesh for each 222 m of the
        /// city. Each is named NightGlow, so <see cref="CityLife.nightGlows"/> shows it from dusk to dawn only.</summary>
        static int ShopSpill(CityLife cl, Transform root, Prop[] props)
        {
            var shader = Shader.Find("CityLife/ShopSpill");
            if (shader == null || !shader.isSupported) { Debug.LogWarning("[CityLife] shop window light FAIL: the CityLife/ShopSpill shader did not compile"); return 0; }
            const float Bay = 3.4f, Out = 3.3f;
            var mat = GroundLight(shader, "City_ShopSpill");
            var holder = new GameObject("Shop window light").transform;
            holder.SetParent(root, false);
            holder.position = Vector3.zero;
            var chunks = new Dictionary<Vector2Int, (List<Vector3> v, List<Vector2> uv, List<int> t)>();
            var hits = new RaycastHit[32];
            int made = 0;
            var signs = new List<(Vector3 at, Quaternion rot)>(); var awnings = new List<(Vector3 at, Quaternion rot)>();
            var neon = new List<(Vector3 at, Quaternion rot, int sells)>();
            foreach (var p in props)
            {
                if (p.m == null || !ShopBays.TryGetValue(p.m, out var bays)) continue;
                var c = new Vector3(p.x, cl.walkY + 0.03f, p.z);
                for (int side = 0; side < 4; side++)
                {
                    bool ends = side > 1;                                         // the two sides along the model's depth
                    int n = (ends ? bays.y : bays.x) / 2;
                    float along = (ends ? bays.y : bays.x) * Bay, face = (ends ? bays.x : bays.y) * Bay * 0.5f + 0.27f;
                    var rot = Quaternion.Euler(0f, p.r + (ends ? 90f : 0f) + (side % 2 == 0 ? 0f : 180f), 0f);
                    Vector3 o = rot * Vector3.forward, a = rot * Vector3.right;
                    for (int w = 0; w < n; w++)
                    {
                        Vector3 foot = c + o * face + a * (-along * 0.5f + Bay + w * 2f * Bay);
                        bool paved = false, blocked = false;
                        int got = Physics.RaycastNonAlloc(foot + o * 1.4f + Vector3.up * 1.6f, Vector3.down, hits, 2.2f, ~(1 << 2), QueryTriggerInteraction.Ignore);
                        for (int q = 0; q < got; q++)
                        {
                            if (hits[q].collider.GetComponentInParent<Animator>() != null) continue;
                            float up = hits[q].point.y - cl.walkY;
                            if (Mathf.Abs(up) < 0.08f) paved = true; else if (up > 0.5f) blocked = true;
                        }
                        if (!paved || blocked) continue;
                        // The name boards on the three sides without awnings get lamps (B2443).
                        neon.Add((new Vector3(p.x, p.y, p.z) + o * (face - 0.33f) + a * (-along * 0.5f + Bay + w * 2f * Bay), rot, Sells(p.m, side, w, n)));
                        (side > 0 ? signs : awnings).Add((new Vector3(p.x, p.y, p.z) + o * (face - 0.02f) + a * (-along * 0.5f + Bay + w * 2f * Bay), rot));
                        var key = new Vector2Int(Mathf.FloorToInt((foot.x - cl.center.x) / 222f), Mathf.FloorToInt((foot.z - cl.center.y) / 222f));
                        if (!chunks.TryGetValue(key, out var k)) chunks[key] = k = (new List<Vector3>(), new List<Vector2>(), new List<int>());
                        // Three strips out from the wall, so the picture does not bend where the patch widens.
                        const int Rows = 3;
                        for (int r = 0; r <= Rows; r++)
                        {
                            float f = r / (float)Rows, hw = Mathf.Lerp(2.5f, 3.3f, f);
                            int at = k.v.Count;
                            k.v.Add(foot + o * (Out * f) - a * hw); k.uv.Add(new Vector2(-1f, f));
                            k.v.Add(foot + o * (Out * f) + a * hw); k.uv.Add(new Vector2(1f, f));
                            if (r > 0) k.t.AddRange(new[] { at - 2, at, at - 1, at - 1, at, at + 1 });
                        }
                        made++;
                    }
                }
            }
            var glows = new List<GameObject>();
            foreach (var kv in chunks)
            {
                var mesh = new Mesh { name = "City_ShopSpill_" + kv.Key.x + "_" + kv.Key.y };
                if (kv.Value.v.Count > 65000) mesh.indexFormat = UnityEngine.Rendering.IndexFormat.UInt32;
                mesh.SetVertices(kv.Value.v); mesh.SetUVs(0, kv.Value.uv); mesh.SetTriangles(kv.Value.t, 0);
                mesh.RecalculateBounds();
                var go = new GameObject("NightGlow") { layer = 2 };
                go.transform.SetParent(holder, false);
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                var mr = go.AddComponent<MeshRenderer>();
                mr.sharedMaterial = mat;
                mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                mr.receiveShadows = false;
                go.SetActive(false);
                glows.Add(go);
            }
            cl.nightGlows = cl.nightGlows.Concat(glows).ToArray();
            Debug.Log($"[CityLife] lamps over the shop signs: {SignLamps(cl, holder, signs, awnings)}");
            Debug.Log($"[CityLife] neon signs: {Neon(cl, holder, neon)}");
            return made;
        }

        /// <summary>Red warning lights for aircraft on every city building of 60 m and more (B2494): one on the tip of a spire or a mast, or one
        /// on each corner of the highest roof, found on the building's own model. One mesh for the whole city, drawn by CityLife/LampGlare
        /// from dusk to dawn. The night skyline was all window light.</summary>
        static string RoofLights(CityLife cl, Transform root, Transform world, Prop[] props)
        {
            if (glareMat == null)
            {
                var shader = Shader.Find("CityLife/LampGlare");
                if (shader == null || !shader.isSupported) { Debug.LogWarning("[CityLife] roof warning lights FAIL: the CityLife/LampGlare shader did not compile"); return "none"; }
                glareMat = new Material(shader) { name = "CityCar_LampGlare" };
            }
            var standing = world.gameObject.scene.GetRootGameObjects().SelectMany(g => g.GetComponentsInChildren<Transform>(true)).Where(t => cl.InCity(t.position)).ToLookup(t => t.name);
            var v = new List<Vector3>(); var n = new List<Vector3>(); var uv = new List<Vector2>(); var kind = new List<Vector2>(); var tri = new List<int>();
            int towers = 0, lamps = 0;
            foreach (var p in props)
            {
                if (p.m == null || !(p.m.StartsWith("City") || p.m.StartsWith("LM_") || p.m.StartsWith("Lm"))) continue;
                var at = standing[p.m].FirstOrDefault(t => Mathf.Abs(t.position.x - p.x) < 1f && Mathf.Abs(t.position.z - p.z) < 1f);
                if (at == null) continue;
                var parts = at.GetComponentsInChildren<MeshRenderer>(true).Where(r => r.bounds.max.y > cl.walkY + 60f).Select(r => r.GetComponent<MeshFilter>()).Where(f => f != null && f.sharedMesh != null).ToArray();
                if (parts.Length == 0) continue;
                float top = parts.Max(f => f.GetComponent<MeshRenderer>().bounds.max.y);
                var high = new List<Vector3>();
                foreach (var f in parts)
                {
                    var m = f.transform.localToWorldMatrix;
                    foreach (var q in f.sharedMesh.vertices) { var w = m.MultiplyPoint3x4(q); if (w.y > top - 3f) high.Add(w); }
                }
                if (high.Count == 0) continue;
                top = high.Max(q => q.y);                                            // the model's own top: a turned part's box can stand over it
                high.RemoveAll(q => q.y < top - 0.25f);
                if (top < cl.walkY + 60f) continue;
                var mid = new Vector3(high.Average(q => q.x), top, high.Average(q => q.z));
                var spots = new List<Vector3>();
                if (high.Max(q => CityLife.Flat(q - mid).magnitude) < 1.6f) spots.Add(mid);
                else
                    foreach (var way in new[] { new Vector3(1f, 0f, 1f), new Vector3(1f, 0f, -1f), new Vector3(-1f, 0f, -1f), new Vector3(-1f, 0f, 1f) })
                    {
                        var out_ = Quaternion.Euler(0f, p.r, 0f) * way;
                        var corner = high.OrderByDescending(q => Vector3.Dot(q - mid, out_)).First();
                        corner += CityLife.Flat(mid - corner).normalized * 0.15f;                            // on the wall's top, not past its edge
                        if (!spots.Any(q => CityLife.Flat(q - corner).sqrMagnitude < 4f)) spots.Add(corner);
                    }
                towers++;
                foreach (var spot in spots)
                {
                    int k = v.Count;
                    foreach (var c in new[] { new Vector2(-1f, -1f), new Vector2(-1f, 1f), new Vector2(1f, 1f), new Vector2(1f, -1f) })
                    { v.Add(spot + Vector3.up * 0.12f); n.Add(Vector3.up); uv.Add(c); kind.Add(new Vector2(0.9f, 5f)); }
                    tri.AddRange(new[] { k, k + 1, k + 2, k, k + 2, k + 3 });
                    lamps++;
                }
            }
            if (lamps == 0) { Debug.LogWarning("[CityLife] roof warning lights FAIL: no building of 60 m found"); return "none"; }
            var mesh = new Mesh { name = "City_RoofLights" };
            mesh.SetVertices(v); mesh.SetNormals(n); mesh.SetUVs(0, uv); mesh.SetUVs(1, kind); mesh.SetTriangles(tri, 0);
            mesh.RecalculateBounds();
            var box = mesh.bounds; box.Expand(30f); mesh.bounds = box;                 // the shader spreads each lamp's points out
            var go = new GameObject("NightGlow") { layer = 2 };
            go.transform.SetParent(root, false);
            go.transform.position = Vector3.zero;
            go.AddComponent<MeshFilter>().sharedMesh = mesh;
            var mr = go.AddComponent<MeshRenderer>();
            mr.sharedMaterial = glareMat;
            mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            mr.receiveShadows = false;
            mr.lightProbeUsage = UnityEngine.Rendering.LightProbeUsage.Off;
            mr.reflectionProbeUsage = UnityEngine.Rendering.ReflectionProbeUsage.Off;
            go.SetActive(false);
            cl.nightGlows = cl.nightGlows.Append(go).ToArray();
            return $"{lamps} on {towers} buildings of 60 m and more";
        }

        /// <summary>A neon sign in about one shop window in three (B2493, Tools/city/make_neon.py), 6 cm behind the middle pane: a coffee cup or a
        /// horseshoe where food and books are sold, a boot or a hat for clothes, a horseshoe for the home. One mesh for each 222 m of the
        /// city, on from dusk to dawn, drawn by CityLife/Neon.</summary>
        static string Neon(CityLife cl, Transform holder, List<(Vector3 at, Quaternion rot, int sells)> windows)
        {
            var shader = Shader.Find("CityLife/Neon");
            var picture = AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/CityLife/Art/Neon_Signs.png");
            if (shader == null || !shader.isSupported || picture == null) { Debug.LogWarning("[CityLife] neon signs FAIL: the CityLife/Neon shader or Neon_Signs.png is missing"); return "none"; }
            var mat = new Material(shader) { name = "City_Neon" };
            mat.SetTexture("_BaseMap", picture);
            // the cells of the picture: 0 horseshoe, 1 boot above, 2 hat, 3 cup below
            var choice = new[] { new[] { 3, 3, 0 }, new[] { 1, 2, 1 }, new[] { 0, 0, 3 } };
            var rnd = new System.Random(2493);
            var chunks = new Dictionary<Vector2Int, (List<Vector3> v, List<Vector2> uv, List<Vector2> power, List<int> t)>();
            int made = 0;
            foreach (var (at, rot, sells) in windows)
            {
                double pick = rnd.NextDouble(); int which = rnd.Next(3); float power = 0.75f + 0.25f * (float)rnd.NextDouble(), up = 1.74f + 0.12f * (float)rnd.NextDouble();
                if (pick > 0.34) continue;
                int cell = choice[sells][which];
                var key = new Vector2Int(Mathf.FloorToInt((at.x - cl.center.x) / 222f), Mathf.FloorToInt((at.z - cl.center.y) / 222f));
                if (!chunks.TryGetValue(key, out var k)) chunks[key] = k = (new List<Vector3>(), new List<Vector2>(), new List<Vector2>(), new List<int>());
                const float Half = 0.38f;                                            // the tubes fill about two thirds of it, the halo the rest
                // seen from the street the picture's left is the wall's own right
                Vector3 left = rot * Vector3.right * Half, c = at + Vector3.up * up;
                float u0 = cell % 2 * 0.5f + 0.002f, u1 = u0 + 0.496f, v0 = (cell < 2 ? 0.5f : 0f) + 0.002f, v1 = v0 + 0.496f;
                int first = k.v.Count;
                k.v.Add(c + left - Vector3.up * Half); k.uv.Add(new Vector2(u0, v0));
                k.v.Add(c + left + Vector3.up * Half); k.uv.Add(new Vector2(u0, v1));
                k.v.Add(c - left + Vector3.up * Half); k.uv.Add(new Vector2(u1, v1));
                k.v.Add(c - left - Vector3.up * Half); k.uv.Add(new Vector2(u1, v0));
                for (int q = 0; q < 4; q++) k.power.Add(new Vector2(power, 0f));
                k.t.AddRange(new[] { first, first + 1, first + 2, first, first + 2, first + 3 });      // clockwise seen from the street
                made++;
            }
            var glows = new List<GameObject>();
            foreach (var kv in chunks)
            {
                var mesh = new Mesh { name = "City_Neon_" + kv.Key.x + "_" + kv.Key.y };
                mesh.SetVertices(kv.Value.v); mesh.SetUVs(0, kv.Value.uv); mesh.SetUVs(1, kv.Value.power); mesh.SetTriangles(kv.Value.t, 0);
                mesh.RecalculateBounds();
                var go = new GameObject("NightGlow") { layer = 2 };
                go.transform.SetParent(holder, false);
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                var r = go.AddComponent<MeshRenderer>();
                r.sharedMaterial = mat;
                r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                r.receiveShadows = false;
                r.lightProbeUsage = UnityEngine.Rendering.LightProbeUsage.Off;
                r.reflectionProbeUsage = UnityEngine.Rendering.ReflectionProbeUsage.Off;
                go.SetActive(false);
                glows.Add(go);
            }
            cl.nightGlows = cl.nightGlows.Concat(glows).ToArray();
            return $"{made} of {windows.Count} shop windows, {glows.Count} meshes";
        }

        /// <summary>Three small lamps on curved arms over the name board of each shop window (B2443), on the sides of the plain city
        /// buildings that have no awnings. The boards were nearly black at night. Their light on the boards is CityLife/SignWash, one
        /// mesh for each 222 m, on from dusk to dawn; the lamps themselves are a pool of 12 sets that a <see cref="CityParking"/>
        /// moves to the boards near you. The canvas awnings on the front get the shop's light the same way (B2448). Each place is the wall's face at the window's middle, at the building's foot.</summary>
        static string SignLamps(CityLife cl, Transform root, List<(Vector3 at, Quaternion rot)> signs, List<(Vector3 at, Quaternion rot)> awnings)
        {
            const int Pool = 12;
            const float Shown = 36f, Top = 3.365f, Wide = 1.65f;                 // the arms start between the board and the header's top edge
            var shader = Shader.Find("CityLife/SignWash");
            var lit = Shader.Find("Universal Render Pipeline/Lit"); var unlit = Shader.Find("Universal Render Pipeline/Unlit");
            if (shader == null || !shader.isSupported || lit == null || unlit == null) { Debug.LogWarning("[CityLife] shop sign lamps FAIL: the CityLife/SignWash shader did not compile"); return "none"; }
            if (signs.Count == 0) { Debug.LogWarning("[CityLife] shop sign lamps FAIL: no name board found"); return "none"; }

            var wash = new Material(shader) { name = "City_SignWash" };
            var glows = new List<GameObject>();
            foreach (var patch in signs.Select(q => (q.at, q.rot, cloth: false)).Concat(awnings.Select(q => (q.at, q.rot, cloth: true)))
                         .GroupBy(q => new Vector2Int(Mathf.FloorToInt((q.at.x - cl.center.x) / 222f), Mathf.FloorToInt((q.at.z - cl.center.y) / 222f))))
            {
                var v = new List<Vector3>(); var uv = new List<Vector3>(); var t = new List<int>();
                foreach (var q in patch)
                {
                    Vector3 o = q.rot * Vector3.forward, a = q.rot * Vector3.right;
                    // Four corners by how far along, how far up and how far out, in the order that faces the one who looks at it.
                    void Card(float wide, float y0, float out0, float y1, float out1, float v0, float v1, float times, bool flip = false)
                    {
                        int at = v.Count;
                        foreach (var (x, y, z, k) in new[] { (-wide, y0, out0, v0), (wide, y0, out0, v0), (wide, y1, out1, v1), (-wide, y1, out1, v1) })
                        { v.Add(q.at + o * z + a * x + Vector3.up * y); uv.Add(new Vector3(x, k, times)); }
                        t.AddRange(flip ? new[] { at, at + 2, at + 1, at, at + 3, at + 2 } : new[] { at, at + 1, at + 2, at, at + 2, at + 3 });
                    }
                    if (!q.cloth) { Card(3.4f, 1.3f, 0.08f, 3.4f, 0.08f, 1.3f, 3.4f, 0f); continue; }
                    // The awning's shape is _city_awning's in build_town_art.py: 1.42 m out, 3.44 m high at the wall and 2.92 at its front bar.
                    Card(2.63f, 2.932f, 1.455f, 3.465f, 0.02f, 1f, 0f, 4f);                           // the top, over the cloth
                    Card(2.60f, 2.83f, 1.40f, 3.35f, 0.02f, 1f, 0f, 9f, true);                        // the underside, below where it sags
                    Card(2.63f, 2.735f, 1.455f, 2.932f, 1.455f, 1f, 1f, 5f);                          // the hanging edge
                    foreach (float end in new[] { -2.65f, 2.65f })                                    // and its two ends
                    {
                        int at = v.Count;
                        foreach (var (y, z) in new[] { (2.88f, 0.02f), (2.88f, 1.42f), (2.93f, 1.42f), (3.45f, 0.02f) })
                        { v.Add(q.at + o * z + a * end + Vector3.up * y); uv.Add(new Vector3(0f, z / 1.42f, 4f)); }
                        t.AddRange(end < 0f ? new[] { at, at + 1, at + 2, at, at + 2, at + 3 } : new[] { at, at + 2, at + 1, at, at + 3, at + 2 });
                    }
                }
                var mesh = new Mesh { name = "City_SignWash_" + patch.Key.x + "_" + patch.Key.y };
                mesh.SetVertices(v); mesh.SetUVs(0, uv); mesh.SetTriangles(t, 0);
                mesh.RecalculateBounds();
                var go = new GameObject("NightGlow") { layer = 2 };
                go.transform.SetParent(root, false);
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                var mr = go.AddComponent<MeshRenderer>();
                mr.sharedMaterial = wash;
                mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                mr.receiveShadows = false;
                go.SetActive(false);
                glows.Add(go);
            }

            // One set of three: a round plate on the wall, an arm that rises and bends over, a bell shade and the bulb in it.
            CityPlayground.Kit iron = new CityPlayground.Kit(), bulb = new CityPlayground.Kit(), hot = new CityPlayground.Kit();   // hot: the lit bulb, a skin over the glass one
            Vector3 aim = new Vector3(0f, -0.857f, -0.515f);
            for (int k = -1; k <= 1; k++)
            {
                Vector3 foot = new Vector3(k * Wide, Top, 0f);
                iron.Tube(new[] { foot, foot + Vector3.forward * 0.014f }, 0.033f, 12);
                var arm = new List<Vector3>();
                foreach (var q in new[] { new Vector2(0.010f, 0f), new Vector2(0.07f, 0.012f), new Vector2(0.125f, 0.06f), new Vector2(0.175f, 0.14f), new Vector2(0.245f, 0.205f), new Vector2(0.335f, 0.225f), new Vector2(0.415f, 0.205f), new Vector2(0.450f, 0.165f) })
                    arm.Add(foot + new Vector3(0f, q.y, q.x));
                iron.Tube(arm, 0.0095f, 8);
                Vector3 neck = arm[arm.Count - 1];
                Bell(iron, neck, aim, new[] { new Vector2(0.0f, -0.012f), new Vector2(0.020f, -0.010f), new Vector2(0.026f, 0.012f), new Vector2(0.032f, 0.035f), new Vector2(0.062f, 0.060f), new Vector2(0.085f, 0.095f), new Vector2(0.092f, 0.125f),
                                              new Vector2(0.088f, 0.125f), new Vector2(0.080f, 0.096f), new Vector2(0.056f, 0.064f), new Vector2(0.0f, 0.052f) }, 16);
                Bell(bulb, neck, aim, new[] { new Vector2(0.0f, 0.054f), new Vector2(0.022f, 0.062f), new Vector2(0.030f, 0.082f), new Vector2(0.022f, 0.102f), new Vector2(0.0f, 0.110f) }, 10);
                Bell(hot, neck, aim, new[] { new Vector2(0.023f, 0.060f), new Vector2(0.032f, 0.082f), new Vector2(0.024f, 0.103f), new Vector2(0.0f, 0.112f) }, 10);
            }
            var paint = new Material(lit) { name = "Sign_Lamp" };
            paint.SetColor("_BaseColor", new Color(0.13f, 0.14f, 0.13f)); paint.SetFloat("_Smoothness", 0.45f);
            var lamp = new Material(unlit) { name = "Sign_Lamp_Bulb" };
            lamp.SetColor("_BaseColor", new Color(2.6f, 2.1f, 1.4f));
            var off = new Material(lit) { name = "Sign_Lamp_Glass" };
            off.SetColor("_BaseColor", new Color(0.72f, 0.71f, 0.67f)); off.SetFloat("_Smoothness", 0.6f);

            var holder = new GameObject("Shop sign lamps").transform;
            holder.SetParent(root, false);
            holder.position = Vector3.zero;
            float view = 2f * Mathf.Tan(30f * Mathf.Deg2Rad), size = 1f;
            int each = (iron.t.Count + bulb.t.Count) / 3;
            var set = new GameObject("SignLamps").transform;                     // the pool shares this one's meshes
            set.SetParent(holder, false);
            iron.Add(set, "Arms", paint);
            bulb.Add(set, "Bulbs", off);
            var shine = new GameObject("NightGlow") { layer = 2 };
            shine.transform.SetParent(set, false);
            hot.Add(shine.transform, "Lit", lamp);
            shine.SetActive(false);
            var pool = new List<GameObject>();
            for (int k = 0; k < Pool; k++)
            {
                var at = UnityEngine.Object.Instantiate(set.gameObject, holder).transform;
                at.name = "SignLamps_" + k;
                glows.Add(at.Find("NightGlow").gameObject);
                var rs = at.GetComponentsInChildren<MeshRenderer>(true);
                foreach (var r in rs) r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                var lods = at.gameObject.AddComponent<LODGroup>();
                lods.fadeMode = LODFadeMode.None;
                lods.SetLODs(new[] { new LOD(0.05f, rs) });
                lods.RecalculateBounds();
                size = lods.size;
                lods.SetLODs(new[] { new LOD(Mathf.Min(0.9f, size / (Shown * view)), rs) });
                at.gameObject.SetActive(false);
                pool.Add(at.gameObject);
            }
            UnityEngine.Object.DestroyImmediate(set.gameObject);
            var mover = holder.gameObject.AddComponent<CityParking>();
            mover.life = cl;
            mover.spots = signs.Select(q => q.at).ToArray();
            mover.yaws = signs.Select(q => q.rot.eulerAngles.y).ToArray();
            mover.cars = pool.ToArray();
            mover.halves = Enumerable.Repeat(new Vector3(1.7f, 0.2f, 0.2f), pool.Count).ToArray();
            mover.indoors = true;
            mover.lodSize = size; mover.lodEnd = size / (Shown * view);
            cl.nightGlows = cl.nightGlows.Concat(glows).ToArray();
            return $"{signs.Count} name boards and {awnings.Count} awnings lit, {each} triangles a set, a pool of {pool.Count}";
        }

        /// <summary>A round body turned about an axis from a point: each of the profile's points is how wide and how far along.</summary>
        static void Bell(CityPlayground.Kit kit, Vector3 at, Vector3 axis, Vector2[] profile, int sides)
        {
            Vector3 a = Vector3.right, b = Vector3.Cross(axis, a).normalized;
            for (int i = 0; i + 1 < profile.Length; i++)
            {
                Vector2 p = profile[i], q = profile[i + 1], e = (q - p).normalized;
                int s = kit.v.Count;
                for (int j = 0; j <= sides; j++)
                {
                    float w = j * Mathf.PI * 2f / sides;
                    Vector3 o = a * Mathf.Cos(w) + b * Mathf.Sin(w), n = o * e.y - axis * e.x;
                    kit.v.Add(at + axis * p.y + o * p.x); kit.n.Add(n); kit.uv.Add(new Vector2(j / (float)sides, i * 0.1f));
                    kit.v.Add(at + axis * q.y + o * q.x); kit.n.Add(n); kit.uv.Add(new Vector2(j / (float)sides, i * 0.1f + 0.1f));
                }
                for (int j = 0; j < sides; j++)
                {
                    int k = s + j * 2;
                    // Wound so that the face looks the way its normal does.
                    Vector3 face = Vector3.Cross(kit.v[k + 1] - kit.v[k], kit.v[k + 3] - kit.v[k]);
                    if (face.sqrMagnitude < 1e-12f) face = Vector3.Cross(kit.v[k + 3] - kit.v[k], kit.v[k + 2] - kit.v[k]);
                    if (Vector3.Dot(face, kit.n[k] + kit.n[k + 2]) > 0f) { kit.t.AddRange(new[] { k, k + 1, k + 3, k, k + 3, k + 2 }); }
                    else { kit.t.AddRange(new[] { k, k + 3, k + 1, k, k + 2, k + 3 }); }
                }
            }
        }

        /// <summary>Hands World.WorldLamps the shader that lights the ground under a lamp, and tells it which lamps stand on the city's
        /// level streets, where that light may reach far (B2453). After every lamp is in its list.</summary>
        static void LampGround(CityLife cl)
        {
            var lamps = UnityEngine.Object.FindFirstObjectByType<global::World.WorldLamps>(FindObjectsInactive.Include);
            var shader = Shader.Find("CityLife/LampGround");
            if (lamps == null || lamps.lamps == null || shader == null || !shader.isSupported) { Debug.LogWarning("[CityLife] lamp light on the ground FAIL: no WorldLamps or the CityLife/LampGround shader did not compile"); return; }
            lamps.ground = shader;
            lamps.level = lamps.lamps.Select(q => cl.InCity(q) && q.y > cl.roadY - 0.1f && q.y < cl.walkY + 0.1f).ToArray();
            EditorUtility.SetDirty(lamps);
            Debug.Log($"[CityLife] lamp light on the ground: {lamps.level.Count(l => l)} of {lamps.lamps.Length} lamps on level city streets");
        }

        /// <summary>A street lamp halfway along the downtown blocks (B2116). The world's own lamps stand on two corners of each block,
        /// so the middle of every block was black at night. One for each stretch of street within 620 m of the middle of
        /// downtown, on alternating sides, added to the lamps World.WorldLamps lights after dark.</summary>
        static int MidBlockLamps(CityLife cl, Transform root)
        {
            var prefab = AssetDatabase.LoadAssetAtPath<GameObject>("Assets/World/Generated/Prefabs/Town_StreetLamp.prefab");
            var lamps = UnityEngine.Object.FindFirstObjectByType<global::World.WorldLamps>(FindObjectsInactive.Include);
            if (prefab == null || lamps == null || lamps.lamps == null || cl.segA.Length == 0) { Debug.LogWarning("[CityLife] street lamps FAIL: no Town_StreetLamp prefab or no WorldLamps"); return 0; }
            var holder = new GameObject("City street lamps").transform;
            holder.SetParent(root, false);
            holder.position = Vector3.zero;
            Vector3 middle = Vector3.zero;
            for (int s = 0; s < cl.segA.Length; s++) middle += (cl.NodePos(cl.segA[s]) + cl.NodePos(cl.segB[s])) * (0.5f / cl.segA.Length);
            var people = UnityEngine.Object.FindObjectsByType<Animator>(FindObjectsInactive.Include, FindObjectsSortMode.None).Select(a => a.transform.position).ToArray();
            var at = new List<Vector3>();
            for (int s = 0; s < cl.segA.Length; s++)
            {
                Vector3 pa = cl.NodePos(cl.segA[s]), pb = cl.NodePos(cl.segB[s]);
                Vector3 mid = Vector3.Lerp(pa, pb, 0.5f), d = CityLife.Flat(pb - pa).normalized;
                if (CityLife.Flat(mid - middle).sqrMagnitude > 620f * 620f || CityLife.Flat(pb - pa).magnitude < 50f) continue;
                int first = s % 2 == 0 ? 1 : -1;
                bool done = false;
                for (int k = 0; k < 10 && !done; k++)                      // the middle first, then a little either way, then across the street
                {
                    Vector3 r = new Vector3(d.z, 0f, -d.x) * (k < 5 ? first : -first);
                    Vector3 c = mid + d * (new[] { 0f, 2.5f, -2.5f, 5f, -5f }[k % 5]) + r * 7.9f;
                    c.y = cl.walkY;
                    if (Beside(cl, s, r) == Walk.None) continue;
                    if (!Clear(c + Vector3.up * 1.9f, new Vector3(0.45f, 1.7f, 0.45f), Quaternion.identity)) continue;
                    if (cl.busStops.Any(b => (b - new Vector2(c.x, c.z)).sqrMagnitude < 36f)) continue;
                    if (people.Any(q => CityLife.Flat(q - c).sqrMagnitude < 1.5f)) continue;
                    if (lamps.lamps.Any(q => CityLife.Flat(q - c).sqrMagnitude < 81f)) continue;       // not beside a shop's own lamp (B2238)
                    var lamp = (GameObject)PrefabUtility.InstantiatePrefab(prefab);
                    lamp.name = "StreetLamp_Mid_" + at.Count;
                    lamp.transform.SetParent(holder, false);
                    lamp.transform.SetPositionAndRotation(c, Quaternion.LookRotation(r, Vector3.up) * prefab.transform.localRotation);
                    if (lamp.GetComponentInChildren<Collider>() == null)
                    {
                        var post = lamp.AddComponent<CapsuleCollider>();
                        post.center = new Vector3(0f, 1.7f, 0f); post.height = 3.4f; post.radius = 0.12f;
                    }
                    at.Add(c);
                    done = true;
                }
            }
            if (at.Count == 0) return 0;
            int had = lamps.lamps.Length;
            lamps.lamps = lamps.lamps.Concat(at).ToArray();
            if (lamps.heads != null && lamps.heads.Length == had) lamps.heads = lamps.heads.Concat(at.Select(_ => 0f)).ToArray();
            EditorUtility.SetDirty(lamps);
            Physics.SyncTransforms();
            return at.Count;
        }

        /// <summary>Park benches along the city sidewalks (B2039), each with a concrete planter and a clipped shrub beside
        /// it: on about two sidewalks in five, at the curb, the back to the street and the seat toward the walkers, where
        /// the paving is clear. Each bench is named as one and has solid seat, back and end boxes, so it gets the Sit button
        /// (B1444) and nobody walks through it (B1434).</summary>
        static int SidewalkBenches(CityLife cl, Transform root)
        {
            if (streetParts == null || streetMat == null || !streetParts.Any(f => f != null && f.name == "Prop_Bench")) { Debug.LogWarning("[CityLife] sidewalk benches FAIL: no Prop_Bench in Street_Props.fbx"); return 0; }
            var holder = new GameObject("Sidewalk benches").transform;
            holder.SetParent(root, false);
            holder.position = Vector3.zero;
            var people = UnityEngine.Object.FindObjectsByType<Animator>(FindObjectsInactive.Include, FindObjectsSortMode.None).Select(a => a.transform.position).ToArray();
            var rnd = new System.Random(2038);
            int made = 0;
            for (int s = 0; s < cl.segA.Length; s++)
                for (int side = -1; side <= 1; side += 2)
                {
                    if (rnd.NextDouble() > 0.4) continue;
                    double along = rnd.NextDouble();
                    Vector3 pa = cl.NodePos(cl.segA[s]), pb = cl.NodePos(cl.segB[s]);
                    Vector3 d = CityLife.Flat(pb - pa).normalized, r = new Vector3(d.z, 0f, -d.x) * side;
                    var ground = Beside(cl, s, r);
                    if (ground == Walk.None) continue;
                    Vector3 c = Vector3.Lerp(pa, pb, 0.5f) + d * (float)(along * 24.0 - 12.0) + r * (ground == Walk.Narrow ? 9.25f : 9.5f);
                    c.y = cl.walkY;
                    Vector3 pot = c + d * 1.55f;
                    var rot = Quaternion.LookRotation(r, Vector3.up);                      // model front (-z) toward the walkers
                    if (!Clear(c + Vector3.up * 0.6f, new Vector3(1.0f, 0.5f, 0.45f), rot)) continue;
                    if (!Clear(pot + Vector3.up * 0.7f, new Vector3(0.6f, 0.6f, 0.6f), rot)) continue;
                    if (cl.busStops.Any(b => (b - new Vector2(c.x, c.z)).sqrMagnitude < 100f)) continue;
                    if (people.Any(q => CityLife.Flat(q - c).sqrMagnitude < 6f || CityLife.Flat(q - pot).sqrMagnitude < 2f)) continue;
                    var bench = PlaceProp("Prop_Bench", 0.1f, 0.2f, c, rot, holder, "StreetBench_" + made);
                    if (bench == null) continue;
                    // Solids that match the model: the seat (top 0.46 m), the leaning back and the two iron ends.
                    BenchSolids(bench);
                    BenchPlaces(bench, bench.forward * -1f, 0.01f);
                    var planter = PlaceProp("Prop_Planter", 0.52f, 1.1f, pot, rot, holder, "StreetPlanter_" + made);
                    if (planter != null)
                    {
                        UnityEngine.Object.DestroyImmediate(planter.GetComponent<CapsuleCollider>());
                        var b = planter.gameObject.AddComponent<BoxCollider>(); b.center = new Vector3(0f, 0.26f, 0f); b.size = new Vector3(1.02f, 0.52f, 1.02f);
                    }
                    made++;
                }
            // Two more on the brick strip along the playground's far side (CityLawnParks.CentralPaving), facing the children (B2351).
            int watch = 0;
            foreach (float x in new[] { -2.5f, 1.3f })
            {
                Vector3 c = new Vector3(CityLawnParks.Central.x + CityLawnParks.PlayEast + x, 0f, CityLawnParks.Central.y - CityLawnParks.PlayBenches);
                if (!Ground(ref c) || !Clear(c + Vector3.up * 0.6f, new Vector3(1.0f, 0.5f, 0.45f), Quaternion.identity)) continue;
                var bench = PlaceProp("Prop_Bench", 0.1f, 0.2f, c, Quaternion.Euler(0f, 180f, 0f), holder, "PlayBench_" + watch);
                if (bench == null) continue;
                BenchSolids(bench);
                BenchPlaces(bench, bench.forward * -1f, 0.01f);
                watch++;
            }
            if (watch < 2) Debug.LogWarning($"[CityLife] sidewalk benches FAIL: {watch} of 2 benches beside the playground");
            // A stroller stands between the two (B2387), facing away from the playground.
            Vector3 by = new Vector3(CityLawnParks.Central.x + CityLawnParks.PlayEast - 0.6f, 0f, CityLawnParks.Central.y - CityLawnParks.PlayBenches + 0.85f);
            var aside = Quaternion.Euler(0f, 186f, 0f);
            Vector3 stood = by + aside * new Vector3(0f, 0f, 0.5f);
            if (watch == 2 && Ground(ref by) && Clear(new Vector3(stood.x, by.y + 0.65f, stood.z), new Vector3(0.3f, 0.5f, 0.5f), aside))
            {
                var cart = CityCarryBuild.Stroller(holder, "sand", 0, out _, out _);
                if (cart != null) { cart.name = "PlayStroller"; cart.SetPositionAndRotation(by, aside); watch++; }
            }
            if (watch == 2) Debug.LogWarning("[CityLife] strollers FAIL: no room between the playground's benches");
            watch = Mathf.Min(watch, 2);
            return made + watch;
        }

        const float BenchSeat = 0.47f;

        /// <summary>The two places to sit on a bench, near its ends, facing the way its front does (B2351): for the Sit button and
        /// for whoever rests there (CityCafe). ahead: how far the seat's middle is in front of the bench's own.</summary>
        static void BenchPlaces(Transform bench, Vector3 front, float ahead)
        {
            front = CityLife.Flat(front).normalized;
            Vector3 across = Vector3.Cross(Vector3.up, front);
            for (int k = -1; k <= 1; k += 2)
            {
                Vector3 at = bench.position + across * (k * 0.45f) + front * ahead + Vector3.up * BenchSeat;
                var face = Quaternion.LookRotation(front, Vector3.up);
                // Not where a sitter would be inside a post or a wall beside the bench (as SeatCheck looks, B1444).
                if (Physics.OverlapBox(at + Vector3.up * 0.55f, new Vector3(0.14f, 0.35f, 0.14f), face, ~0, QueryTriggerInteraction.Ignore)
                    .Any(c => !c.transform.IsChildOf(bench) && c.GetComponent<CharacterController>() == null)) { Debug.Log($"[CityLife] bench place left out, something stands in it: {bench.name} at {at}"); continue; }
                var place = new GameObject("SeatSpot").transform;
                place.SetParent(bench, false);
                place.SetPositionAndRotation(at, face);
                var spot = place.gameObject.AddComponent<global::World.SeatSpot>();
                spot.width = 0.6f; spot.depth = 0.42f; spot.height = BenchSeat; spot.back = true; spot.model = bench;
            }
        }

        /// <summary>The same for the world's own benches in the city: the small parks' and the ring around the Central Park fountain
        /// (after CityLawnParks has moved them). Their backs, the high part of the model, say which way they face.</summary>
        static int ParkBenchPlaces(CityLife cl, Transform world)
        {
            int n = 0;
            foreach (var t in world.gameObject.scene.GetRootGameObjects().SelectMany(g => g.GetComponentsInChildren<Transform>(true)).Where(t => t.name == "Bench").ToList())
            {
                if (t.parent != null && t.parent.name.Contains("Bench") || !cl.InCity(t.position) || t.GetComponentInChildren<global::World.SeatSpot>(true) != null) continue;
                Vector3 back = Vector3.zero, all = Vector3.zero; int high = 0, every = 0;
                foreach (var mf in t.GetComponentsInChildren<MeshFilter>(true))
                {
                    if (mf.sharedMesh == null) continue;
                    foreach (var v in mf.sharedMesh.vertices)
                    {
                        Vector3 p = mf.transform.TransformPoint(v) - t.position;
                        all += p; every++;
                        if (p.y > 0.72f) { back += p; high++; }
                    }
                }
                if (high == 0) { Debug.LogWarning($"[CityLife] bench places FAIL: no back on {t.name} at {t.position}"); continue; }
                BenchPlaces(t, all / every - back / high, 0.04f);
                n++;
            }
            return n;
        }

        /// <summary>Solids that match the bench model: the seat (top 0.46 m), the leaning back and the two iron ends.</summary>
        static void BenchSolids(Transform bench)
        {
            UnityEngine.Object.DestroyImmediate(bench.GetComponent<CapsuleCollider>());
            void Solid(Vector3 at, Vector3 size) { var b = bench.gameObject.AddComponent<BoxCollider>(); b.center = at; b.size = size; }
            Solid(new Vector3(0f, 0.23f, -0.01f), new Vector3(1.72f, 0.46f, 0.5f));
            Solid(new Vector3(0f, 0.7f, 0.29f), new Vector3(1.72f, 0.46f, 0.08f));
            Solid(new Vector3(-0.8f, 0.55f, 0f), new Vector3(0.06f, 0.2f, 0.52f));
            Solid(new Vector3(0.8f, 0.55f, 0f), new Vector3(0.06f, 0.2f, 0.52f));
        }

        /// <summary>More for the sidewalks (B2041): steel bike racks at the curb, and outside the buildings a cafe table or
        /// two with two chairs each, against the wall where the walkers don't go. The chairs are named as chairs and are
        /// solid, so each gets the Sit button (B1444).</summary>
        static int SidewalkVariety(CityLife cl, Transform root)
        {
            if (streetParts == null || streetMat == null || !streetParts.Any(f => f != null && f.name == "Prop_Rack")) { Debug.LogWarning("[CityLife] sidewalk variety FAIL: no Prop_Rack in Street_Props.fbx"); return 0; }
            var holder = new GameObject("Sidewalk variety").transform;
            holder.SetParent(root, false);
            holder.position = Vector3.zero;
            var people = UnityEngine.Object.FindObjectsByType<Animator>(FindObjectsInactive.Include, FindObjectsSortMode.None).Select(a => a.transform.position).ToArray();
            var rnd = new System.Random(2041);
            int racks = 0, cafes = 0, boards = 0, bikes = 0, shades = 0, bare = 0;
            var hues = new System.Random(2130);                                // its own draws, as the bicycles'
            var ride = new System.Random(2120);                                // its own draws, so racks and cafes stay where they were
            void Box(Transform t, Vector3 at, Vector3 size) { var b = t.gameObject.AddComponent<BoxCollider>(); b.center = at; b.size = size; }
            for (int s = 0; s < cl.segA.Length; s++)
                for (int side = -1; side <= 1; side += 2)
                {
                    Vector3 pa = cl.NodePos(cl.segA[s]), pb = cl.NodePos(cl.segB[s]);
                    Vector3 d = CityLife.Flat(pb - pa).normalized, r = new Vector3(d.z, 0f, -d.x) * side;
                    Vector3 mid = Vector3.Lerp(pa, pb, 0.5f);
                    var ground = Beside(cl, s, r);
                    if (ground == Walk.None) continue;
                    // A bike rack at the curb, along the street.
                    if (rnd.NextDouble() < 0.3)
                    {
                        Vector3 c = mid + d * (float)(rnd.NextDouble() * 30.0 - 15.0) + r * (ground == Walk.Narrow ? 9.25f : 9.5f);
                        c.y = cl.walkY;
                        var rot = Quaternion.LookRotation(r, Vector3.up);
                        // Where a bench or a mailbox stands too close for bicycles, the rack moves along the curb to where there is
                        // room (B2226: build 3765's still showed an empty rack jammed against a bench).
                        bool room = false;
                        Vector3 first = c;
                        for (int k = 0; k < 9 && !room; k++)
                        {
                            c = first + d * ((k + 1) / 2 * (k % 2 == 0 ? 2.2f : -2.2f));
                            if (Mathf.Abs(Vector3.Dot(c - mid, d)) > 19f) continue;
                            room = Clear(c + Vector3.up * 0.62f, new Vector3(1.95f, 0.55f, 0.52f), rot) && !people.Any(q => CityLife.Flat(q - c).sqrMagnitude < 9f)
                                   && !cl.busStops.Any(b => (b - new Vector2(c.x, c.z)).sqrMagnitude < 64f);
                        }
                        if (!room) bare++;
                        else
                        {
                            var rack = PlaceProp("Prop_Rack", 0.1f, 0.2f, c, rot, holder, "StreetRack_" + racks);
                            if (rack != null)
                            {
                                UnityEngine.Object.DestroyImmediate(rack.GetComponent<CapsuleCollider>());
                                foreach (float hx in new[] { -0.8f, 0f, 0.8f }) Box(rack, new Vector3(hx, 0.42f, 0f), new Vector3(0.66f, 0.84f, 0.06f));
                                // A bicycle beside the first hoop, one on the other side of the last, or both (B2120). Each stands
                                // 17 cm off the hoops, so its near pedal reaches into the hoop's opening and nothing touches.
                                for (int end = -1; end <= 1; end += 2)
                                {
                                    // Two kinds, parked facing either way (B2467): a city bicycle with a basket and a trail bicycle.
                                    bool here = ride.NextDouble() < 0.72, trail = ride.NextDouble() < 0.45, flip = ride.NextDouble() < 0.5; int paint = ride.Next(trail ? 1 : 0, trail ? 6 : 4);
                                    if (!here) continue;
                                    var bike = new GameObject("StreetBike_" + bikes).transform;
                                    bike.SetParent(holder, false);
                                    bike.SetPositionAndRotation(c + rot * new Vector3(end * 0.8f + (flip ? -0.05f : 0.05f), 0f, -end * 0.17f), flip ? rot * Quaternion.Euler(0f, 180f, 0f) : rot);
                                    if (!CurbKit(trail ? "Trail" : "Bike", bike, paint, flip ? -end : end)) { UnityEngine.Object.DestroyImmediate(bike.gameObject); continue; }
                                    Box(bike, new Vector3(0.02f, 0.52f, 0f), new Vector3(1.7f, 1.0f, 0.12f));
                                    propFeet.Add(("Bike", bike.position, bike.rotation));
                                    bikes++;
                                }
                                racks++;
                            }
                        }
                    }
                    // A cafe table or two against a building: find its wall out past the sidewalk.
                    if (rnd.NextDouble() < 0.35 && ground == Walk.Wide)
                    {
                        Vector3 from = mid + d * (float)(rnd.NextDouble() * 24.0 - 12.0) + r * 10.5f;
                        from.y = cl.walkY + 1.2f;
                        if (!Physics.Raycast(from, r, out RaycastHit wall, 12f, ~(1 << 2), QueryTriggerInteraction.Ignore)) continue;
                        if (wall.collider.bounds.size.y < 4f || Mathf.Abs(wall.normal.y) > 0.3f) continue;       // a building, not a tree or a sign
                        Vector3 outward = CityLife.Flat(wall.normal).normalized;
                        int put = 0; Vector3 lastTable = default;
                        // A store with its own canvas awning over the walk has no room for an umbrella under it (B2130).
                        bool awning = false;
                        for (var w = wall.collider.transform; w != null && !awning; w = w.parent) awning = w.name.StartsWith("Shop_");
                        int hue = hues.Next(UmbrellaHues.Length);
                        for (int k = 0, m = 1 + rnd.Next(2); k < m; k++)
                        {
                            Vector3 c = wall.point + outward * 1.3f + Vector3.Cross(Vector3.up, outward) * ((k - (m - 1) * 0.5f) * 2.2f);
                            c.y = cl.walkY;
                            var rot = Quaternion.LookRotation(outward, Vector3.up);
                            if (!Clear(c + Vector3.up * 0.5f, new Vector3(0.95f, 0.45f, 0.5f), rot)) continue;
                            if (people.Any(q => CityLife.Flat(q - c).sqrMagnitude < 4f)) continue;
                            var table = PlaceProp("Prop_Table", 0.36f, 0.75f, c, rot, holder, "CafeTable_" + cafes);
                            if (table == null) continue;
                            Vector3 across = Vector3.Cross(Vector3.up, outward);
                            if (!awning && Clear(c + Vector3.up * 2.35f, new Vector3(1.0f, 0.28f, 1.0f), rot) && Umbrella(table, hue)) shades++;
                            for (int ch = -1; ch <= 1; ch += 2)
                            {
                                // Each chair beside the table, facing it, its back away from it.
                                Vector3 at = c + across * (ch * 0.62f);
                                var chair = PlaceProp("Prop_Chair", 0.1f, 0.2f, at, Quaternion.LookRotation(across * ch, Vector3.up), holder, "CafeChair_" + cafes + "_" + (ch < 0 ? "a" : "b"));
                                if (chair == null) continue;
                                UnityEngine.Object.DestroyImmediate(chair.GetComponent<CapsuleCollider>());
                                Box(chair, new Vector3(0f, 0.22f, 0f), new Vector3(0.4f, 0.44f, 0.4f));
                                Box(chair, new Vector3(0f, 0.66f, 0.19f), new Vector3(0.38f, 0.42f, 0.05f));       // its back, to 84 cm (B2076)
                                // Its exact place to sit, facing the table, which a guest can take (B2130, CityCafe).
                                var place = new GameObject("SeatSpot").transform;
                                place.SetParent(chair, false);
                                place.localPosition = new Vector3(0f, 0.46f, 0f);
                                place.localRotation = Quaternion.Euler(0f, 180f, 0f);
                                var spot = place.gameObject.AddComponent<global::World.SeatSpot>();
                                spot.width = 0.42f; spot.depth = 0.4f; spot.height = 0.46f; spot.back = true; spot.model = chair;
                            }
                            cafes++; put++; lastTable = c;
                        }
                        // The cafe's chalk menu board (B2085), past the last chair and nearer the wall, its two faces up
                        // and down the sidewalk.
                        if (put > 0)
                        {
                            Vector3 along = Vector3.Cross(Vector3.up, outward);
                            Vector3 bp = lastTable + along * 1.5f - outward * 0.45f;
                            var brot = Quaternion.LookRotation(along, Vector3.up);
                            if (Clear(bp + Vector3.up * 0.55f, new Vector3(0.32f, 0.45f, 0.26f), brot) && !people.Any(q => CityLife.Flat(q - bp).sqrMagnitude < 2f))
                            {
                                var board = PlaceProp("Prop_Board", 0.2f, 1f, bp, brot, holder, "CafeBoard_" + boards);
                                if (board != null)
                                {
                                    UnityEngine.Object.DestroyImmediate(board.GetComponent<CapsuleCollider>());
                                    Box(board, new Vector3(0f, 0.5f, 0f), new Vector3(0.56f, 1f, 0.42f));
                                    boards++;
                                }
                            }
                        }
                    }
                }
            Debug.Log($"[CityLife] cafes: {cafes} tables, {shades} under umbrellas, {boards} menu boards; bike racks: {racks}, with {bikes} bicycles, {bare} left out for want of room");
            return racks + cafes;
        }

        // Plain canvas colors, as cafes have them: natural, bottle green, brick, navy.
        static readonly Color[] UmbrellaHues = { new Color(0.93f, 0.88f, 0.77f), new Color(0.20f, 0.38f, 0.28f), new Color(0.62f, 0.25f, 0.19f), new Color(0.22f, 0.30f, 0.43f) };
        static MeshFilter[] umbrellaParts;
        static Material umbrellaFrame;
        static Material[] umbrellaCanvas;

        /// <summary>A canvas umbrella on a pole through the cafe table (B2130, Tools/city/build_cafe_umbrella.py): the full
        /// one to about 30 m, a plain one past that, gone past about 75 m. Only its pole is solid.</summary>
        static bool Umbrella(Transform table, int hue)
        {
            if (umbrellaParts == null)
            {
                const string art = "Assets/CityLife/Art/";
                var model = AssetDatabase.LoadAssetAtPath<GameObject>(art + "Cafe_Umbrella.fbx");
                var col = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "Cafe_Umbrella_col.jpg");
                var lit = Shader.Find("Universal Render Pipeline/Lit");
                umbrellaParts = model != null && col != null && lit != null ? model.GetComponentsInChildren<MeshFilter>(true) : new MeshFilter[0];
                if (umbrellaParts.Length < 2) { umbrellaParts = new MeshFilter[0]; Debug.LogWarning("[CityLife] cafe umbrellas FAIL: Cafe_Umbrella files missing"); }
                else
                {
                    Material Make(string name, Color c, float smooth)
                    {
                        var m = new Material(lit) { name = name };
                        m.SetTexture("_BaseMap", col);
                        m.SetColor("_BaseColor", c);
                        m.SetFloat("_Smoothness", smooth);
                        return m;
                    }
                    umbrellaFrame = Make("Umbrella_Frame", Color.white, 0.3f);
                    umbrellaCanvas = UmbrellaHues.Select((c, i) => Make("Umbrella_Canvas_" + i, c, 0.08f)).ToArray();
                }
            }
            if (umbrellaParts.Length == 0) return false;
            var at = new GameObject("CafeUmbrella").transform;
            at.SetParent(table, false);
            at.localRotation = Quaternion.Euler(0f, 22.5f, 0f);                                  // a straight side to the wall, not a corner
            Renderer Part(string name, bool shadow)
            {
                var part = umbrellaParts.FirstOrDefault(f => f != null && f.name == name);
                if (part == null) return null;
                var go = UnityEngine.Object.Instantiate(part.gameObject, at);
                go.name = name;
                go.transform.localPosition = Vector3.zero;
                var mr = go.GetComponent<MeshRenderer>();
                // The models come in without materials. The frame is the part with the pole, 2.6 m tall; the canvas is 2.1 m
                // across and nowhere taller than that, so the order the file lists them in does not matter.
                var mesh = part.sharedMesh;
                float Long(int k) { Vector3 z = mesh.GetSubMesh(k).bounds.size; return Mathf.Max(z.x, z.y, z.z); }
                int frame = 0;
                for (int k = 1; k < mesh.subMeshCount; k++) if (Long(k) > Long(frame)) frame = k;
                mr.sharedMaterials = Enumerable.Range(0, mesh.subMeshCount).Select(k => k == frame && mesh.subMeshCount > 1 ? umbrellaFrame : umbrellaCanvas[hue]).ToArray();
                mr.shadowCastingMode = shadow ? UnityEngine.Rendering.ShadowCastingMode.On : UnityEngine.Rendering.ShadowCastingMode.Off;
                return mr;
            }
            var near = Part("Umbrella", true); var far = Part("Umbrella_Far", false);
            if (near == null || far == null) { Debug.LogWarning("[CityLife] cafe umbrellas FAIL: a part is missing in Cafe_Umbrella.fbx"); UnityEngine.Object.DestroyImmediate(at.gameObject); return false; }
            var group = at.gameObject.AddComponent<LODGroup>();
            group.fadeMode = LODFadeMode.None;
            group.SetLODs(new[] { new LOD(0.08f, new[] { near }), new LOD(0.031f, new[] { far }) });
            group.RecalculateBounds();
            var pole = at.gameObject.AddComponent<CapsuleCollider>();
            pole.radius = 0.025f; pole.height = 2.6f; pole.center = new Vector3(0f, 1.3f, 0f);
            return true;
        }

        // Who sits at the cafes, used from the front (half of them on 3 GB devices).
        static readonly string[] GuestBodies = { "Female_Adult_02", "Business_Male_02", "Female_Adult_17", "Male_Adult_17", "Business_Female_03", "Business_Female_01", "Male_Adult_09", "Female_Adult_13" };
        static readonly string[] InSkirts = { "Female_Adult_02", "Business_Female_03" };

        /// <summary>The guests at the cafe tables (B2130) and on the benches (B2351): a pool of eight, and the places they may
        /// take: both chairs at some tables, one at others, and about a third of the tables empty; one end of about two
        /// benches in three, and both benches at the playground.</summary>
        static void CafeGuests(CityLife cl, Transform root, Transform world)
        {
            Physics.SyncTransforms();
            Debug.Log($"[CityLife] park benches with places to sit: {ParkBenchPlaces(cl, world)}");
            var holder = new GameObject("CafeGuests").transform;
            holder.SetParent(root, false);
            var cafe = holder.gameObject.AddComponent<CityCafe>();
            cafe.life = cl;
            var chairs = new List<global::World.SeatSpot>();
            foreach (var spot in root.GetComponentsInChildren<global::World.SeatSpot>(true))
            {
                var chair = spot.transform.parent;
                if (chair == null || !chair.name.StartsWith("CafeChair_")) continue;
                var bits = chair.name.Split('_');
                if (bits.Length < 3 || !int.TryParse(bits[1], out int table)) continue;
                int kind = (table * 7 + 1) % 5;                                       // 0 and 1: both chairs, 2: one, 3: the other, 4: nobody
                if (kind <= 1 || (kind == 2 && bits[2] == "a") || (kind == 3 && bits[2] == "b")) chairs.Add(spot);
            }
            var backs = chairs.Select(_ => Vector2.zero).ToList();
            int tables = chairs.Count, bn = 0;
            foreach (var bench in UnityEngine.Object.FindObjectsByType<global::World.SeatSpot>(FindObjectsInactive.Include, FindObjectsSortMode.None)
                         .Where(s => s.height == BenchSeat && s.model != null && s.model.name.Contains("Bench") && cl.InCity(s.transform.position))
                         .GroupBy(s => s.model).OrderBy(g => g.Key.position.x).ThenBy(g => g.Key.position.z))
            {
                bool play = bench.Key.name.StartsWith("PlayBench_"), own = bench.Key.name != "Bench";
                int kind = bn++ % 3;
                if (kind == 2 && !play || bench.Count() < 2) continue;                              // and never the only place on a bench
                chairs.Add(bench.OrderBy(s => Vector3.Dot(s.transform.position - bench.Key.position, s.transform.right)).ElementAt((bn / 3) % 2));
                backs.Add(own ? new Vector2(0.225f, 0.475f) : new Vector2(0.275f, 0.445f));       // where a hand lies on the top of each kind's back
            }
            int onBenches = chairs.Count - tables;
            // Waiting for the bus (B2383): somebody on the bench of one shelter in three, two people in the next, and nobody in the third.
            int stop = 0;
            foreach (var shelter in root.GetComponentsInChildren<Transform>(true).Where(t => t.name.StartsWith("BusShelter_") && t.gameObject.activeSelf && t.parent != null && t.parent.name == "Bus shelters"))
            {
                int kind = stop++ % 3;
                var seats = shelter.GetComponentsInChildren<global::World.SeatSpot>(true).OrderBy(s => s.transform.localPosition.x).ToArray();
                if (kind == 2 || seats.Length < 3) continue;
                foreach (int k in kind == 0 ? new[] { stop % 2 * 2 } : new[] { 0, 2 }) { chairs.Add(seats[k]); backs.Add(new Vector2(-1f, 0f)); }
            }
            int inShelters = chairs.Count - tables - onBenches;
            if (inShelters == 0) Debug.LogWarning("[CityLife] cafe guests FAIL: no shelter bench to wait on");
            var lawn = chairs.Select(_ => 0).ToList();
            foreach (var (spot, way) in cartPlaces.Where(p => p.spot != null)) { chairs.Add(spot); backs.Add(Vector2.zero); lawn.Add(way); }
            int atCarts = chairs.Count - tables - onBenches - inShelters;
            foreach (var (spot, way) in Picnics(cl, root)) { chairs.Add(spot); backs.Add(Vector2.zero); lawn.Add(way); }
            cafe.chairs = chairs.ToArray();
            cafe.benchBack = backs.ToArray();
            cafe.picnic = lawn.ToArray();
            if (onBenches == 0) Debug.LogWarning("[CityLife] cafe guests FAIL: no bench to rest on");
            var guests = new List<Animator>();
            foreach (string body in GuestBodies)
            {
                var prefab = AssetDatabase.LoadAssetAtPath<GameObject>($"{People.EditorTools.PeopleBuilder.PrefabDir}/Background_{body}.prefab");
                if (prefab == null) { Debug.LogWarning("[CityLife] cafe guests: no " + body); continue; }
                var p = (GameObject)PrefabUtility.InstantiatePrefab(prefab, holder);
                PrefabUtility.UnpackPrefabInstance(p, PrefabUnpackMode.Completely, InteractionMode.AutomatedAction);
                p.name = "CafeGuest_" + (guests.Count + 1) + "_" + body;
                foreach (var mb in p.GetComponents<MonoBehaviour>())
                {
                    if (mb == null) continue;
                    string n = mb.GetType().FullName;
                    if (n == "People.PersonWander" || n == "People.PersonInfo" || n == "People.MerWander") UnityEngine.Object.DestroyImmediate(mb);
                }
                foreach (var c in p.GetComponentsInChildren<Collider>(true)) UnityEngine.Object.DestroyImmediate(c);
                foreach (var t in p.GetComponentsInChildren<Transform>(true)) t.gameObject.layer = 2;
                People.EditorTools.CastPlacer.Outfit(p, "v" + (1 + guests.Count % 2));        // not the clothes the same walker has
                var tint = p.AddComponent<People.PersonTint>();
                tint.hair = (guests.Count * 2 % 5) / 2f - 1f;
                var an = p.GetComponent<Animator>();
                an.applyRootMotion = false;
                an.cullingMode = AnimatorCullingMode.AlwaysAnimate;                            // CityCafe stops it while nobody can see it
                p.SetActive(false);
                guests.Add(an);
            }
            cafe.guests = guests.ToArray();
            cafe.skirts = guests.Select(g => InSkirts.Any(b => g.name.EndsWith(b))).ToArray();
            cafe.suits = guests.Select(g => g.name.Contains("_Business_")).ToArray();
            if (guests.Count == 0 || chairs.Count == 0) Debug.LogWarning($"[CityLife] cafe guests FAIL: {guests.Count} guests, {chairs.Count} chairs");
            else Debug.Log($"[CityLife] cafe guests: a pool of {guests.Count} for {tables} chairs, {onBenches} benches, {inShelters} places in bus shelters and {atCarts} at pretzel carts and {chairs.Count - tables - onBenches - inShelters - atCarts} on picnic blankets");
        }

        static readonly List<(global::World.SeatSpot spot, int way)> cartPlaces = new List<(global::World.SeatSpot, int)>();

        /// <summary>Pretzel carts on the city's brick squares (B2384, Tools/city/build_pretzel_cart.py), which were wide and empty: one on
        /// about every third block that has the room, just inside the sidewalk and facing it, under one of the cafe's umbrellas, with a
        /// place behind it for the seller and, at two carts in three, one in front for a customer (CityCafe.Stand).</summary>
        static string PretzelCarts(CityLife cl, Transform root)
        {
            cartPlaces.Clear();
            const string art = "Assets/CityLife/Art/Pretzel_Cart";
            var model = AssetDatabase.LoadAssetAtPath<GameObject>(art + ".fbx");
            var picture = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "_col.jpg");
            MeshFilter Part(string name) => model == null ? null : model.GetComponentsInChildren<MeshFilter>(true).FirstOrDefault(f => f.name == name);
            MeshFilter cart = Part("Cart"), panes = Part("Cart_Glass");
            if (cart == null || panes == null || picture == null) { Debug.LogWarning("[CityLife] pretzel carts FAIL: Pretzel_Cart.fbx or Pretzel_Cart_col.jpg is missing"); return "none"; }
            Mesh Flat(MeshFilter f)
            {
                var one = new Mesh { name = "City_Pretzel_" + f.name };
                one.CombineMeshes(new[] { new CombineInstance { mesh = f.sharedMesh, transform = f.transform.localToWorldMatrix } }, true, true);
                return one;
            }
            Mesh solid = Flat(cart), clear = Flat(panes);
            var look = new Material(Shader.Find("Universal Render Pipeline/Lit")) { name = "City_Pretzel_Cart" };
            look.SetTexture("_BaseMap", picture);
            look.SetColor("_BaseColor", Color.white);
            look.SetFloat("_Smoothness", 0.42f);
            var glass = AssetDatabase.LoadAssetAtPath<Material>("Assets/World/Generated/Materials/Town_c_shopglass.mat");
            if (glass == null) Debug.LogWarning("[CityLife] pretzel carts FAIL: no Town_c_shopglass, so the case has no glass");
            var holder = new GameObject("Pretzel carts").transform;
            holder.SetParent(root, false);
            Physics.SyncTransforms();
            var rnd = new System.Random(2384);
            var cells = new HashSet<Vector2Int>();
            int made = 0, tried = 0;
            for (int e = 0; e < cl.walkA.Length; e++)
            {
                if (cl.walkCross[e]) continue;
                Vector3 m = Vector3.Lerp(cl.CornerPos(cl.walkA[e]), cl.CornerPos(cl.walkB[e]), 0.5f);
                var key = Grid(cl.center, m.x, m.z);
                if (!cells.Add(key) || ((key.x + key.y * 2) % 3 + 3) % 3 != 0) continue;
                tried++;
                for (int k = 0; k < 24; k++)
                {
                    // Beside one of the block's four sides, 20.5 m out: the customer stands 21.6 m out, inside the walkers' lines (25.2 m).
                    int side = rnd.Next(4);
                    var turn = Quaternion.Euler(0f, side * 90f, 0f);
                    var p = new Vector3(cl.center.x + key.x * Cell, cl.walkY, cl.center.y + key.y * Cell) + turn * new Vector3((float)(rnd.NextDouble() * 36.0 - 18.0), 0f, 20.5f);
                    if (!Physics.Raycast(p + Vector3.up * 1.2f, Vector3.down, out RaycastHit floor, 2f, ~(1 << 2), QueryTriggerInteraction.Ignore) || floor.normal.y < 0.99f || floor.collider is TerrainCollider) continue;
                    p.y = floor.point.y;
                    bool level = true;
                    foreach (var (x, z) in new[] { (0.9f, 1.5f), (-0.9f, 1.5f), (0.9f, -1.3f), (-0.9f, -1.3f) })
                        if (!Physics.Raycast(p + turn * new Vector3(x, 1f, z), Vector3.down, out RaycastHit there, 1.5f, ~(1 << 2), QueryTriggerInteraction.Ignore) || Mathf.Abs(there.point.y - p.y) > 0.012f) { level = false; break; }
                    if (!level || Roofed(p) || !Clear(p + turn * new Vector3(0f, 1.5f, 0.1f), new Vector3(1.5f, 1.4f, 1.9f), turn)) continue;
                    var c = new GameObject("PretzelCart_" + made).transform;
                    c.SetParent(holder, false);
                    c.SetPositionAndRotation(p, turn);
                    MeshRenderer Show(string name, Mesh mesh, Material mat, bool shade)
                    {
                        var go = new GameObject(name);
                        go.transform.SetParent(c, false);
                        go.AddComponent<MeshFilter>().sharedMesh = mesh;
                        var r = go.AddComponent<MeshRenderer>();
                        r.sharedMaterial = mat;
                        r.shadowCastingMode = shade ? UnityEngine.Rendering.ShadowCastingMode.On : UnityEngine.Rendering.ShadowCastingMode.Off;
                        return r;
                    }
                    var shown = new List<Renderer> { Show("Cart", solid, look, true) };
                    if (glass != null) shown.Add(Show("Cart_Glass", clear, glass, false));
                    var lod = c.gameObject.AddComponent<LODGroup>();
                    lod.fadeMode = LODFadeMode.None;
                    lod.SetLODs(new[] { new LOD(0.022f, shown.ToArray()) });
                    lod.RecalculateBounds();
                    var low = c.gameObject.AddComponent<BoxCollider>(); low.center = new Vector3(0.05f, 0.47f, 0f); low.size = new Vector3(1.5f, 0.94f, 0.78f);
                    var high = c.gameObject.AddComponent<BoxCollider>(); high.center = new Vector3(-0.18f, 1.2f, 0.01f); high.size = new Vector3(0.8f, 0.52f, 0.5f);
                    var pole = new GameObject("Shade").transform;
                    pole.SetParent(c, false);
                    pole.localPosition = new Vector3(0f, 0f, -0.47f);
                    if (!Umbrella(pole, made % 2 == 0 ? 2 : 0) && made == 0) Debug.LogWarning("[CityLife] pretzel carts FAIL: no umbrella");
                    void Place(Vector3 at, float yaw, int way)
                    {
                        var go = new GameObject(way == 3 ? "CartSeller" : "CartCustomer") { layer = 2 };
                        go.transform.SetParent(c, false);
                        go.transform.localPosition = at;
                        go.transform.localRotation = Quaternion.Euler(0f, yaw, 0f);
                        var body = go.AddComponent<BoxCollider>();
                        body.center = new Vector3(0f, 0.9f, 0f); body.size = new Vector3(0.5f, 1.8f, 0.4f);
                        body.enabled = false;
                        var spot = go.AddComponent<global::World.SeatSpot>();
                        spot.width = 0.5f; spot.depth = 0.5f; spot.height = 0f; spot.back = false; spot.model = c;
                        spot.enabled = false;                                                    // a place to stand, no seat
                        cartPlaces.Add((spot, way));
                    }
                    Place(new Vector3(-0.1f, 0f, -0.88f), 8f, 3);
                    if (made % 3 != 2) Place(new Vector3(0.05f, 0f, 1.1f), 184f, 4);
                    made++;
                    Physics.SyncTransforms();
                    break;
                }
            }
            if (made < 8) Debug.LogWarning($"[CityLife] pretzel carts FAIL: only {made} found room");
            return $"{made} on the brick squares, of {tried} blocks tried";
        }

        /// <summary>Picnic blankets on the parks' lawns (B2377, Tools/city/build_picnic.py), with two places each for the cafe's
        /// guests: a few around Central Park, one of them by the playground, and one in about two of three small parks. Each lies on
        /// level lawn clear of trees, walks and everything that stands there; CityCafe shows it while somebody sits on it. Gives the
        /// places and how each one sits (CityCafe.picnic).</summary>
        static List<(global::World.SeatSpot spot, int way)> Picnics(CityLife cl, Transform root)
        {
            var places = new List<(global::World.SeatSpot, int)>();
            const string art = "Assets/CityLife/Art/Picnic";
            var model = AssetDatabase.LoadAssetAtPath<GameObject>(art + ".fbx");
            var picture = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "_col.jpg");
            var cloths = new List<Mesh>();
            if (model != null)
                foreach (var f in model.GetComponentsInChildren<MeshFilter>(true).OrderBy(f => f.name))
                {
                    var one = new Mesh { name = "City_" + f.name };
                    one.CombineMeshes(new[] { new CombineInstance { mesh = f.sharedMesh, transform = f.transform.localToWorldMatrix } }, true, true);
                    cloths.Add(one);
                }
            if (cloths.Count < 2 || picture == null) { Debug.LogWarning("[CityLife] picnics FAIL: Picnic.fbx or Picnic_col.jpg is missing"); return places; }
            var cloth = new Material(Shader.Find("Universal Render Pipeline/Lit")) { name = "City_Picnic" };
            cloth.SetTexture("_BaseMap", picture);
            cloth.SetColor("_BaseColor", Color.white);
            cloth.SetFloat("_Smoothness", 0.12f);
            cloth.enableInstancing = true;
            // The land's own trees have no solids here, so their places are asked for.
            var trees = new List<Vector2>();
            foreach (var land in UnityEngine.Object.FindObjectsByType<Terrain>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                if (land.terrainData == null) continue;
                Vector3 zero = land.transform.position, size = land.terrainData.size;
                if (!cl.InCity(zero + size * 0.5f) && !cl.InCity(zero) && !cl.InCity(zero + new Vector3(size.x, 0f, 0f)) && !cl.InCity(zero + new Vector3(0f, 0f, size.z)) && !cl.InCity(zero + new Vector3(size.x, 0f, size.z))) continue;
                foreach (var t in land.terrainData.treeInstances) trees.Add(new Vector2(zero.x + t.position.x * size.x, zero.z + t.position.z * size.z));
            }
            var spots = new List<(Vector3 at, float yaw)>();
            var mid = new Vector3(CityLawnParks.Central.x, 0f, CityLawnParks.Central.y);
            foreach (var (x, z, yaw) in new[] { (46.5f, -11.2f, 314f), (21f, -44f, 20f), (-20f, -42f, 335f), (-24f, 44f, 160f), (19f, 42f, 200f), (48f, 20f, 250f), (37f, -30f, 300f), (-47f, 22f, 110f) })
                spots.Add((mid + new Vector3(x, 0f, z), yaw));
            int inCentral = spots.Count, n = 0;
            foreach (var park in CityLawnParks.Gardens)
            {
                int k = n++;
                if (k % 3 == 2) continue;
                float sx = k % 2 == 0 ? 1f : -1f, sz = k % 4 < 2 ? 1f : -1f;
                spots.Add((park + new Vector3(sx * 15.4f, 0f, sz * 15.4f), Mathf.Atan2(-sx, -sz) * Mathf.Rad2Deg + (k * 37 % 50 - 25)));      // toward the garden in the middle
            }
            var holder = new GameObject("Picnics").transform;
            holder.SetParent(root, false);
            int made = 0, left = 0;
            for (int i = 0; i < spots.Count; i++)
            {
                var (at, yaw) = spots[i];
                var turn = Quaternion.Euler(0f, yaw, 0f);
                // Level ground under the middle and all four corners, and nothing over it: no tree within reach of its trunk and roots.
                float low = 999f, high = -999f; bool lawn = true;
                foreach (var (u, v) in new[] { (0f, 0f), (1.05f, 0.85f), (-1.05f, 0.85f), (1.05f, -0.85f), (-1.05f, -0.85f) })
                {
                    var p = at + turn * new Vector3(u, 0f, v);
                    if (!Ground(ref p)) { lawn = false; break; }
                    low = Mathf.Min(low, p.y); high = Mathf.Max(high, p.y);
                }
                var c = new Vector3(at.x, high + 0.72f, at.z);
                if (!lawn || high - low > 0.05f || !Clear(c, new Vector3(1.35f, 0.66f, 1.25f), turn)
                    || trees.Any(t => (t - new Vector2(at.x, at.z)).sqrMagnitude < 2.4f * 2.4f) || i < inCentral && CityLawnParks.OnCentralPaving(at.x, at.z))
                { left++; continue; }
                var b = new GameObject("Picnic_" + made).transform;
                b.SetParent(holder, false);
                b.SetPositionAndRotation(new Vector3(at.x, (low + high) * 0.5f, at.z), turn);
                b.gameObject.AddComponent<MeshFilter>().sharedMesh = cloths[made % 2];
                var mr = b.gameObject.AddComponent<MeshRenderer>();
                mr.sharedMaterial = cloth;
                mr.enabled = false;                                                              // CityCafe.Spread
                for (int k = 0; k < 2; k++)
                {
                    bool west = k == 0;                                                          // as posed in the preview: one each side of the basket
                    var place = new GameObject("PicnicPlace").transform;
                    place.SetParent(b, false);
                    place.localPosition = new Vector3(west ? -0.58f : 0.62f, 0.02f, west ? -0.30f : -0.22f);
                    place.localRotation = Quaternion.Euler(0f, west ? 20f : -16f, 0f);
                    place.gameObject.layer = 2;
                    var solid = place.gameObject.AddComponent<BoxCollider>();
                    solid.center = new Vector3(0f, 0.45f, 0.1f); solid.size = new Vector3(0.5f, 0.9f, 0.7f);
                    solid.enabled = false;
                    var spot = place.gameObject.AddComponent<global::World.SeatSpot>();
                    spot.width = 0.5f; spot.depth = 0.5f; spot.height = 0f; spot.back = false; spot.model = b;
                    spot.enabled = false;                                                        // the ground is no seat: no Sit button
                    places.Add((spot, (west ? 1 : -1) * ((made + k) % 2 == 0 ? 1 : 2)));
                }
                made++;
            }
            // No blades through the cloth.
            var grass = UnityEngine.Object.FindFirstObjectByType<global::World.WorldGrass>(FindObjectsInactive.Include);
            if (grass != null)
            {
                grass.streetEdges = (grass.streetEdges ?? new Vector4[0]).Concat(holder.Cast<Transform>().Select(b => new Vector4(b.position.x - 0.95f, b.position.z - 0.95f, b.position.x + 0.95f, b.position.z + 0.95f))).ToArray();
                EditorUtility.SetDirty(grass);
            }
            if (made < 10) Debug.LogWarning($"[CityLife] picnics FAIL: only {made} blankets found room");
            Debug.Log($"[CityLife] picnics: {made} blankets on the parks' lawns, {left} places had no room");
            return places;
        }

        /// <summary>Street trees along the city sidewalks (B1986): the town's street tree (TreeStreet: a clear trunk to
        /// 2.3 m, a crown 4 m wide), one to a sidewalk on most blocks, in a square pit of bare earth cut in the paving
        /// under a slotted iron grate (B2127, Tools/city/build_street_tree.py; the grate is gone past about 45 m),
        /// behind the walkers' line and only where the paving is clear. Named and built as the town's are, so the camera
        /// knows their crowns (CameraView.Canopy) and they are gone past about 300 m.</summary>
        static int StreetTrees(CityLife cl, Transform root, Vector3[] canal)
        {
            Material streetLeaf = null;
            string path = global::World.EditorTools.WorldBuilder.RanchTree("TreeStreet");
            var lit = Shader.Find("Universal Render Pipeline/Lit");
            if (lit == null || AssetDatabase.LoadAssetAtPath<GameObject>(path) == null) { Debug.LogWarning("[CityLife] street trees FAIL: no TreeStreet model"); return 0; }
            var holder = new GameObject("City street trees").transform;
            holder.SetParent(root, false);
            holder.position = Vector3.zero;
            var soil = new Material(lit) { name = "City_TreePit" };
            var earth = AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/Ranch/Art/Textures/garden_soil_diff.jpg");
            soil.SetTexture("_BaseMap", earth);
            soil.SetColor("_BaseColor", earth != null ? new Color(0.72f, 0.7f, 0.68f) : new Color(0.2f, 0.16f, 0.12f));
            var grateModel = AssetDatabase.LoadAssetAtPath<GameObject>("Assets/CityLife/Art/Tree_Grate.fbx");
            var grateMesh = grateModel != null ? grateModel.GetComponentInChildren<MeshFilter>() : null;
            if (grateMesh == null) Debug.LogWarning("[CityLife] street trees FAIL: Tree_Grate.fbx missing, pits stay open");
            var iron = new Material(lit) { name = "City_TreeGrate" };
            iron.SetColor("_BaseColor", new Color(0.19f, 0.18f, 0.17f));
            iron.SetFloat("_Smoothness", 0.28f);
            iron.SetFloat("_Metallic", 0.3f);
            soil.SetFloat("_Smoothness", 0.05f);
            var pit = new Mesh { name = "City_TreePit" };
            pit.SetVertices(new[] { new Vector3(-0.65f, 0.02f, -0.65f), new Vector3(-0.65f, 0.02f, 0.65f), new Vector3(0.65f, 0.02f, 0.65f), new Vector3(0.65f, 0.02f, -0.65f) });
            pit.SetNormals(new[] { Vector3.up, Vector3.up, Vector3.up, Vector3.up });
            pit.SetUVs(0, new[] { new Vector2(0f, 0f), new Vector2(0f, 1f), new Vector2(1f, 1f), new Vector2(1f, 0f) });
            pit.SetTriangles(new[] { 0, 1, 2, 0, 2, 3 }, 0);
            pit.RecalculateBounds();
            // The dark soil of a tree's pit and the iron grate over it.
            void LayPit(Transform tree)
            {
                var ground = new GameObject("Pit");
                ground.transform.SetParent(tree, false);
                ground.AddComponent<MeshFilter>().sharedMesh = pit;
                var pr = ground.AddComponent<MeshRenderer>();
                pr.sharedMaterial = soil;
                pr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                if (grateMesh != null)
                {
                    var grate = new GameObject("Grate").transform;
                    grate.SetParent(tree, false);
                    grate.localPosition = new Vector3(0f, 0.02f, 0f);
                    var part = new GameObject("Iron").transform;
                    part.SetParent(grate, false);
                    part.localRotation = grateMesh.transform.localRotation;
                    part.localScale = grateMesh.transform.lossyScale;
                    part.gameObject.AddComponent<MeshFilter>().sharedMesh = grateMesh.sharedMesh;
                    var gr = part.gameObject.AddComponent<MeshRenderer>();
                    gr.sharedMaterial = iron;
                    gr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                    var gl = grate.gameObject.AddComponent<LODGroup>();
                    gl.fadeMode = LODFadeMode.None;
                    gl.SetLODs(new[] { new LOD(0.045f, new Renderer[] { gr }) });
                    gl.RecalculateBounds();
                }
            }
            // The street trees' own green (B2200).
            void StreetLeaves(Renderer[] seen)
            {
                foreach (var leafy in seen)
                {
                    var own = leafy.sharedMaterials;
                    for (int q = 0; q < own.Length; q++)
                    {
                        if (own[q] == null || own[q].name != "leaf_cards") continue;
                        // The seasons and both looks know it by the start of its name.
                        if (streetLeaf == null) { streetLeaf = new Material(own[q]) { name = "leaf_cards_street" }; streetLeaf.SetColor("_BaseColor", own[q].GetColor("_BaseColor") * Rider.Seasons.StreetLeafTint); }
                        own[q] = streetLeaf;
                    }
                    leafy.sharedMaterials = own;
                }
            }
            // Main Street's trees (WorldTown.StreetTrees) get the same grates, in place of raised black slabs, and the same green (B2238).
            foreach (var q in mainGrates)
            {
                var at = new GameObject("TreePit").transform;
                at.SetParent(holder, false);
                at.position = new Vector3(q.x, cl.walkY, q.z);
                LayPit(at);
            }
            foreach (var t in UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsInactive.Include, FindObjectsSortMode.None))
                if (t.name == "TreeStreet" && cl.InCity(t.position) && t.GetComponentInParent<CityLife>() == null) StreetLeaves(t.GetComponentsInChildren<Renderer>(true));
            void Plant(Vector3 c, Quaternion rot, float turn, float size)
            {
                var tree = new GameObject("TreeStreet").transform;
                tree.SetParent(holder, false);
                tree.SetPositionAndRotation(c, rot);
                LayPit(tree);
                var model = global::World.EditorTools.WorldBuilder.TreeModel(path);
                model.name = "Model";
                model.transform.SetParent(tree, false);
                model.transform.localPosition = Vector3.zero;
                model.transform.localRotation = Quaternion.Euler(0f, turn * 360f, 0f) * model.transform.localRotation;
                model.transform.localScale *= Mathf.Lerp(0.86f, 1.14f, size);   // no two of a height side by side (B2317)
                var seen = model.GetComponentsInChildren<Renderer>();
                StreetLeaves(seen);
                var lod = tree.gameObject.AddComponent<LODGroup>();
                lod.fadeMode = LODFadeMode.None;
                lod.SetLODs(new[] { new LOD(0.02f, seen) });
                lod.RecalculateBounds();
                var trunk = tree.gameObject.AddComponent<CapsuleCollider>();
                trunk.center = new Vector3(0f, 1.5f, 0f);
                trunk.height = 3f;
                trunk.radius = 0.18f;
            }
            var rnd = new System.Random(1988);
            int made = 0;
            for (int s = 0; s < cl.segA.Length; s++)
                for (int side = -1; side <= 1; side += 2)
                {
                    double along = rnd.NextDouble(), skip = rnd.NextDouble(), turn = rnd.NextDouble(), size = rnd.NextDouble();
                    int half = rnd.Next(2) == 0 ? -1 : 1;
                    if (skip > 0.65) continue;
                    Vector3 pa = cl.NodePos(cl.segA[s]), pb = cl.NodePos(cl.segB[s]);
                    Vector3 d = CityLife.Flat(pb - pa).normalized, r = new Vector3(d.z, 0f, -d.x) * side;
                    Vector3 c = Vector3.Lerp(pa, pb, 0.5f) + d * (half * (float)(9.0 + along * 4.0)) + r * 9.0f;
                    c.y = cl.walkY;
                    if (Beside(cl, s, r) == Walk.None) continue;
                    var rot = Quaternion.LookRotation(d, Vector3.up);
                    if (!Clear(c + Vector3.up * 1.6f, new Vector3(1.0f, 1.5f, 1.0f), rot)) continue;
                    if (cl.busStops.Any(b => (b - new Vector2(c.x, c.z)).sqrMagnitude < 49f)) continue;
                    // No branches over the curb where a bus draws in (B2181). Traffic on this side runs along d or against it.
                    if (InBusBay(cl, new Vector2(c.x, c.z), d * side, 15f, 7f)) continue;
                    Plant(c, rot, (float)turn, (float)size);
                    made++;
                }
            // A row along each of the canal's quays (B2243), which were bare paving: 20 m from the water's middle, so 6 m is left to
            // walk by the lamps and benches at the railing.
            int quay = 0;
            foreach (var e in canal)
                for (int side = -1; side <= 1; side += 2)
                    for (int k = -2; k <= 2; k++)
                    {
                        float turn = (float)rnd.NextDouble(), size = (float)rnd.NextDouble();
                        var c = e + new Vector3(k * 11f, 0f, side * 20.5f);
                        if (!Clear(c + Vector3.up * 1.6f, new Vector3(1.0f, 1.5f, 1.0f), Quaternion.identity)) continue;
                        Plant(c, Quaternion.identity, turn, size);
                        made++; quay++;
                    }
            if (canal.Length > 0) Debug.Log($"[CityLife] canal trees: {quay} along the quays{(quay < canal.Length * 7 ? " (FAIL: most should find room)" : "")}");
            return made;
        }

        [Serializable] class GardenPlan { public float[] trees, benches, hedges; public float bowl; }
        [Serializable] class GardenPlans { public GardenPlan A, B, C; }

        /// <summary>
        /// Small gardens on the city's empty building lots (B2155). A city block has four lots of 24 m, and many blocks leave
        /// one or more without a building: bare paving, the empty gray ground in the street stills. Each such lot gets one of
        /// two gardens (Tools/city/build_pocket_gardens.py): lawn beds with hedges round a flower bowl, or raised beds along a
        /// walk, with street trees and benches. Their paths run down the lot's two middle lines, where the doors of the
        /// buildings beside it are, and they end 1 m short of the lot, clear of the walkers' line. Blocks with a landmark or a
        /// shop keep their open ground. A small pool is moved to the lots near you by a <see cref="CityParking"/>, so the whole
        /// city costs no more than the gardens round you.
        /// </summary>
        static string LotGardens(CityLife cl, Transform root, Prop[] props)
        {
            const string art = "Assets/CityLife/Art/", dataFile = "Assets/CityLife/Data/pocket_gardens.json", town = "Assets/World/Art/Textures/Town/";
            const float Lot = 15f, Half = 11.2f;
            const int Pool = 20;                                                // no more than 19 lots lie within reach anywhere in the city
            var lit = Shader.Find("Universal Render Pipeline/Lit");
            var model = AssetDatabase.LoadAssetAtPath<GameObject>(art + "Pocket_Gardens.fbx");
            string treePath = global::World.EditorTools.WorldBuilder.RanchTree("TreeStreet");
            if (lit == null || model == null || !File.Exists(dataFile) || AssetDatabase.LoadAssetAtPath<GameObject>(treePath) == null) { Debug.LogWarning("[CityLife] lot gardens FAIL: a model or pocket_gardens.json is missing"); return "none"; }
            var plans = JsonUtility.FromJson<GardenPlans>(File.ReadAllText(dataFile));
            var parts = model.GetComponentsInChildren<MeshFilter>(true);

            // ---- the lots
            var built = new Dictionary<Vector2Int, int>();                      // buildings on a block, or -1 with anything else on it
            foreach (var p in props)
            {
                if (p.m == null || p.m == "CityBlock" || p.m == "StreetLamp") continue;
                var b = Grid(cl.center, p.x, p.z);
                built.TryGetValue(b, out int n);
                bool house = p.m.StartsWith("CityLow") || p.m.StartsWith("CityMid") || p.m.StartsWith("CityTower");
                built[b] = n < 0 || !house ? -1 : n + 1;
            }
            var people = UnityEngine.Object.FindObjectsByType<Animator>(FindObjectsInactive.Include, FindObjectsSortMode.None).Select(a => a.transform.position).ToArray();
            var spots = new List<Vector3>(); var yaws = new List<float>();
            var rnd = new System.Random(2155);
            int taken = 0, peopled = 0, parks = 0;
            foreach (var p in props)
            {
                if (p.m != "CityBlock") continue;
                bool any = built.TryGetValue(Grid(cl.center, p.x, p.z), out int houses);
                if (any && houses <= 0) continue;
                // A block with nothing at all on it gets four gardens, a small park (B2207), but not where a hall, a stadium or
                // a fairground that spans several blocks reaches in.
                if (!any && props.Any(q => q.m != null && q.m != "StreetLamp" && !q.m.StartsWith("City") && Mathf.Abs(q.x - p.x) < 45f && Mathf.Abs(q.z - p.z) < 45f)) continue;
                if (!any) parks++;
                for (int k = 0; k < 4; k++)
                {
                    float yaw = rnd.Next(4) * 90f;
                    var c = new Vector3(p.x + (k % 2 == 0 ? -Lot : Lot), cl.walkY, p.z + (k < 2 ? -Lot : Lot));
                    if (!Clear(c + Vector3.up * 1.0f, new Vector3(Half + 0.3f, 0.75f, Half + 0.3f), Quaternion.identity)) { taken++; continue; }
                    if (people.Any(q => Mathf.Abs(q.x - c.x) < Half + 1.5f && Mathf.Abs(q.z - c.z) < Half + 1.5f)) { peopled++; continue; }
                    spots.Add(c); yaws.Add(yaw);
                }
            }
            // Lots left open on a block that has a landmark, shops or a fountain as well as plain buildings (B2350): these blocks were passed
            // over whole, and the two bare lots beside the Downtown Tower lie at the very middle of the city.
            int mixed = 0;
            var turn = new System.Random(2350);
            foreach (var p in props)
            {
                if (p.m != "CityBlock" || !built.TryGetValue(Grid(cl.center, p.x, p.z), out int there) || there > 0) continue;
                var on = props.Where(q => q.m != null && q.m != "CityBlock" && q.m != "StreetLamp" && Mathf.Abs(q.x - p.x) < 30f && Mathf.Abs(q.z - p.z) < 30f).ToArray();
                if (!on.Any(q => q.m.StartsWith("CityLow") || q.m.StartsWith("CityMid") || q.m.StartsWith("CityTower"))) continue;
                for (int k = 0; k < 4; k++)
                {
                    float yaw = turn.Next(4) * 90f;
                    var c = new Vector3(p.x + (k % 2 == 0 ? -Lot : Lot), cl.walkY, p.z + (k < 2 ? -Lot : Lot));
                    if (on.Any(q => Mathf.Abs(q.x - c.x) < Half + 1f && Mathf.Abs(q.z - c.z) < Half + 1f) || Roofed(c)) continue;
                    if (!Clear(c + Vector3.up * 1.0f, new Vector3(Half + 0.3f, 0.75f, Half + 0.3f), Quaternion.identity)) continue;
                    if (people.Any(q => Mathf.Abs(q.x - c.x) < Half + 1.5f && Mathf.Abs(q.z - c.z) < Half + 1.5f)) { peopled++; continue; }
                    spots.Add(c); yaws.Add(yaw); mixed++;
                }
            }
            foreach (var c in CityLawnParks.Gardens)                             // and the brick square in each small park (B2241)
            {
                float yaw = rnd.Next(4) * 90f;
                if (people.Any(q => Mathf.Abs(q.x - c.x) < Half + 1.5f && Mathf.Abs(q.z - c.z) < Half + 1.5f) || !Clear(c + Vector3.up * 1.2f, new Vector3(Half + 0.3f, 0.75f, Half + 0.3f), Quaternion.identity)) { peopled++; continue; }
                spots.Add(c); yaws.Add(yaw);
            }

            // ---- the pool
            Material Look(string name, string tex, string nor, Color color)
            {
                var t = AssetDatabase.LoadAssetAtPath<Texture2D>(tex);
                if (t == null) Debug.LogWarning("[CityLife] lot gardens FAIL: no " + tex);
                var m = new Material(lit) { name = name };
                m.SetTexture("_BaseMap", t);
                m.SetColor("_BaseColor", color);
                m.SetFloat("_Smoothness", 0.06f);
                var n = nor != null ? AssetDatabase.LoadAssetAtPath<Texture2D>(nor) : null;
                if (n != null) { m.SetTexture("_BumpMap", n); m.EnableKeyword("_NORMALMAP"); }
                return m;
            }
            var looks = new Dictionary<string, Material>
            {
                { "Stone", Look("Garden_Stone", town + "city_curb_diff.jpg", town + "city_curb_nor.jpg", Color.white) },
                { "Lawn", Look("Garden_Lawn", town + "town_lawn_diff.jpg", null, Color.white) },
                { "Hedge", Look("Garden_Hedge", art + "Garden_Hedge.jpg", art + "Garden_Hedge_nor.jpg", Color.white) },
                { "Soil", Look("Garden_Soil", "Assets/Ranch/Art/Textures/garden_soil_diff.jpg", null, new Color(0.72f, 0.7f, 0.68f)) },
                { "Leaves", Look("Garden_Leaves", art + "Garden_Leaf.png", null, Color.white) },
            };
            var leaf = looks["Leaves"];
            leaf.SetFloat("_Cull", 0f);                                         // a sprig is one sheet, seen from both sides
            leaf.doubleSidedGI = true;
            leaf.SetFloat("_AlphaClip", 1f);
            leaf.SetFloat("_Cutoff", 0.4f);
            leaf.EnableKeyword("_ALPHATEST_ON");
            leaf.SetOverrideTag("RenderType", "TransparentCutout");
            leaf.renderQueue = (int)UnityEngine.Rendering.RenderQueue.AlphaTest;

            var holder = new GameObject("Lot gardens").transform;
            holder.SetParent(root, false);
            holder.position = Vector3.zero;
            var mover = holder.gameObject.AddComponent<CityParking>();
            mover.life = cl;
            int feet = propFeet.Count;
            var pool = new List<GameObject>();
            float view = 2f * Mathf.Tan(30f * Mathf.Deg2Rad), size = 0f;
            // One of the pool: a garden's parts, hedges, benches and trees. nearTo, farTo: how far the full and the light model show (m).
            GameObject Make(string name, string kind, GardenPlan plan, Transform under, float nearTo, float farTo, float treeSize)
            {
                bool lawn = kind == "Garden_A";
                var at = new GameObject(name).transform;
                at.SetParent(under, false);
                at.localPosition = Vector3.zero;
                var near = new List<Renderer>(); var far = new List<Renderer>();
                foreach (var f in parts)
                {
                    if (!f.name.StartsWith(kind + "_")) continue;
                    string part = f.name.Substring(f.name.LastIndexOf('_') + 1);
                    if (!looks.TryGetValue(part, out var look)) continue;
                    bool light = f.name.Contains("_Far_");
                    var go = UnityEngine.Object.Instantiate(f.gameObject, at);
                    go.name = f.name;
                    go.transform.localPosition = Vector3.zero;
                    var mr = go.GetComponent<MeshRenderer>();
                    mr.sharedMaterial = look;
                    mr.shadowCastingMode = !light && (part == "Hedge" || part == "Stone") ? UnityEngine.Rendering.ShadowCastingMode.On : UnityEngine.Rendering.ShadowCastingMode.Off;
                    (light ? far : near).Add(mr);
                    if (light && lawn && (part == "Stone" || part == "Lawn")) go.AddComponent<MeshCollider>().sharedMesh = f.sharedMesh;      // the beds can be walked on
                }
                if (near.Count == 0 || far.Count == 0) { Debug.LogWarning("[CityLife] lot gardens FAIL: no " + kind + " in Pocket_Gardens.fbx"); UnityEngine.Object.DestroyImmediate(at.gameObject); return null; }
                // The full model to about 32 m, the light copy to about 90 m, then nothing (at a 60 degree view and LOD bias 1).
                var lods = at.gameObject.AddComponent<LODGroup>();
                lods.fadeMode = LODFadeMode.None;
                lods.SetLODs(new[] { new LOD(0.5f, near.ToArray()), new LOD(0.1f, far.ToArray()) });
                lods.RecalculateBounds();
                lods.localReferencePoint = new Vector3(0f, 0.5f, 0f);              // FarGreen measures from the same point
                lods.SetLODs(new[] { new LOD(Mathf.Min(0.95f, lods.size / (nearTo * view)), near.ToArray()), new LOD(lods.size / (farTo * view), far.ToArray()) });
                size = Mathf.Max(size, lods.size);
                for (int h = 0; h + 4 < plan.hedges.Length; h += 5)              // x, z, across, along, top
                {
                    var b = at.gameObject.AddComponent<BoxCollider>();
                    b.center = new Vector3(plan.hedges[h], plan.hedges[h + 4] * 0.5f, plan.hedges[h + 1]);
                    b.size = new Vector3(plan.hedges[h + 2], plan.hedges[h + 4], plan.hedges[h + 3]);
                }
                if (plan.bowl > 0f)
                {
                    var b = at.gameObject.AddComponent<CapsuleCollider>();
                    b.radius = plan.bowl * 0.85f; b.height = 1.9f; b.center = new Vector3(0f, 0.05f, 0f);
                }
                for (int b = 0; b + 2 < plan.benches.Length; b += 3)
                {
                    var bench = PlaceProp("Prop_Bench", 0.1f, 0.2f, new Vector3(plan.benches[b], 0f, plan.benches[b + 1]), Quaternion.Euler(0f, plan.benches[b + 2], 0f), at, "GardenBench_" + b / 3);
                    if (bench != null) BenchSolids(bench);
                }
                for (int t = 0; t + 1 < plan.trees.Length; t += 2)
                {
                    var tree = new GameObject("TreeStreet").transform;
                    tree.SetParent(at, false);
                    tree.localPosition = new Vector3(plan.trees[t], lawn ? 0.1f : 0.3f, plan.trees[t + 1]);
                    var crown = global::World.EditorTools.WorldBuilder.TreeModel(treePath);
                    crown.name = "Model";
                    crown.transform.SetParent(tree, false);
                    crown.transform.localPosition = Vector3.zero;
                    crown.transform.localRotation = Quaternion.Euler(0f, (float)rnd.NextDouble() * 360f, 0f) * crown.transform.localRotation;
                    crown.transform.localScale *= treeSize * Mathf.Lerp(0.88f, 1.08f, (float)rnd.NextDouble());
                    var tl = tree.gameObject.AddComponent<LODGroup>();
                    tl.fadeMode = LODFadeMode.None;
                    tl.SetLODs(new[] { new LOD(0.05f, crown.GetComponentsInChildren<Renderer>()) });
                    tl.RecalculateBounds();
                    tl.localReferencePoint = new Vector3(0f, 3.6f, 0f);
                    tl.SetLODs(new[] { new LOD(tl.size / (farTo * view), crown.GetComponentsInChildren<Renderer>()) });
                    var trunk = tree.gameObject.AddComponent<CapsuleCollider>();
                    trunk.center = new Vector3(0f, 1.5f, 0f); trunk.height = 3f; trunk.radius = 0.18f;
                }
                at.gameObject.SetActive(false);
                return at.gameObject;
            }
            for (int k = 0; k < Pool; k++)
            {
                var one = Make("CityGarden_" + k, k % 2 == 0 ? "Garden_A" : "Garden_B", k % 2 == 0 ? plans.A : plans.B, holder, 32f, GardenTo, 1f);
                if (one != null) pool.Add(one);
            }
            string strips = PlazaBeds(cl, root, props, people, (k, under) => Make("CityPlazaBed_" + k, "Garden_C", plans.C, under, 24f, PlazaTo, 0.8f));
            propFeet.RemoveRange(feet, propFeet.Count - feet);                   // the pool's benches have no place of their own
            mover.spots = spots.ToArray();
            mover.yaws = yaws.ToArray();
            mover.cars = pool.ToArray();
            mover.halves = Enumerable.Repeat(new Vector3(Half, 0.7f, Half), pool.Count).ToArray();
            mover.radius = 16f;
            mover.farCopies = true;
            // Which of the two gardens a lot gets is settled here, so the far copy (FarGreen) shows the same one.
            mover.placeSorts = Enumerable.Range(0, spots.Count).Select(i => i / 2 % 2).ToArray();
            mover.poolSorts = pool.Select(g => int.Parse(g.name.Substring("CityGarden_".Length)) % 2).ToArray();
            if (size > 0f) { mover.lodSize = size; mover.lodEnd = size / (GardenTo * view); }
            return $"{spots.Count} empty lots get one ({taken} lots built on, {peopled} where people stand, {parks} blocks that stood empty, {mixed} beside a landmark or shops), a pool of {pool.Count}; planted beds round the landmarks: {strips}";
        }

        /// <summary>
        /// Planted beds on the paving round the city's landmarks (B2207): a hall or tower alone on its block stood on bare brick, the
        /// emptiest ground in build 3765's stills. Up to two on each side, along the outer edge of the brick: two stone beds
        /// with a tree, a low hedge and flowers, and a bench between them that faces the street. The middle of each side stays open for
        /// the way in, and 1.1 m behind the beds for walking along the wall. None goes where anything stands (steps, porches,
        /// people), under a roof, or before the doors that cars and engines use.
        /// </summary>
        static string PlazaBeds(CityLife cl, Transform root, Prop[] props, Vector3[] people, Func<int, Transform, GameObject> make)
        {
            const float Out = 23.1f, Along = 12.2f, Long = 4.6f, Deep = 1.05f;      // from the block's middle; half a bed's length and depth
            const int Pool = 18;                                                // about as many as lie within reach anywhere in the city
            var drives = new[] { "Garage", "Fire", "BusDepot", "Police", "Hospital", "Gate", "TVTower" };
            var blocks = props.Where(p => p.m == "CityBlock").ToArray();
            var spots = new List<Vector3>(); var yaws = new List<float>();
            int halls = 0, taken = 0;
            foreach (var p in props)
            {
                // A plain tower alone in the middle of its block gets them too (B2350): the 15 of them stand round the city's center, each
                // in 10 m of bare brick, where a garden does not fit.
                if (p.m == null || !(p.m.StartsWith("LM_") || p.m.StartsWith("Lm") || p.m.StartsWith("CityTower")) || drives.Any(w => p.m.Contains(w))) continue;
                if (!blocks.Any(b => Mathf.Abs(b.x - p.x) < 1f && Mathf.Abs(b.z - p.z) < 1f)) continue;       // in the middle of a block of its own
                halls++;
                for (int k = 0; k < 8; k++)
                {
                    float yaw = k / 2 * 90f;
                    var rot = Quaternion.Euler(0f, yaw, 0f);
                    Vector3 front = rot * Vector3.forward;
                    var c = new Vector3(p.x, cl.walkY, p.z) + front * Out + rot * Vector3.right * (k % 2 == 0 ? -Along : Along);
                    bool open = Clear(c - front * 0.6f + Vector3.up * 1f, new Vector3(Long + 0.1f, 0.75f, Deep + 0.55f), rot)
                                && Clear(c + Vector3.up * 3.9f, new Vector3(Long, 1.1f, 1.3f), rot) && !Roofed(c)            // the crowns
                                && Physics.Raycast(c + Vector3.up, Vector3.down, out RaycastHit floor, 1.3f, ~(1 << 2), QueryTriggerInteraction.Ignore) && Mathf.Abs(floor.point.y - cl.walkY) < 0.06f
                                && !people.Any(q => { var o = Quaternion.Inverse(rot) * (q - c); return Mathf.Abs(o.x) < Long + 0.8f && Mathf.Abs(o.z) < Deep + 0.8f; });
                    if (!open) { taken++; continue; }
                    spots.Add(c); yaws.Add(yaw);
                }
            }
            // The same beds down the brick courts between the plain buildings (B2212), which were bare from the bus window: one
            // along the middle of each gap, where a wall stands beside it and 2 m stay free on both sides for the shops' doors.
            var rnd = new System.Random(2212);
            int courts = 0, round = spots.Count;
            foreach (var b in blocks)
            {
                if (!props.Any(p => p.m != null && (p.m.StartsWith("CityLow") || p.m.StartsWith("CityMid") || p.m.StartsWith("CityTower")) && Mathf.Abs(p.x - b.x) < 29f && Mathf.Abs(p.z - b.z) < 29f)) continue;
                courts++;
                var mid = new Vector3(b.x, cl.walkY, b.z);
                for (int k = 0; k < 4; k++)
                {
                    Vector3 away = Quaternion.Euler(0f, k * 90f, 0f) * Vector3.forward, side = new Vector3(away.z, 0f, -away.x);
                    // How far the wall is on one side of the gap (0 = none within 9 m), this far out from the block's middle.
                    float Wall(float a, float sign) => Physics.Raycast(mid + away * a + Vector3.up * 1.1f, side * sign, out RaycastHit hit, 9f, ~(1 << 2), QueryTriggerInteraction.Ignore) && Vector3.Dot(hit.normal, -side * sign) > 0.98f ? hit.distance : 0f;
                    var c = mid + away * 14.5f;
                    var rot = Quaternion.LookRotation(rnd.Next(2) == 0 ? side : -side, Vector3.up);
                    bool Nobody(Vector3 at, float far) => !people.Any(q => CityLife.Flat(q - at).sqrMagnitude < far * far && Mathf.Abs(q.y - at.y) < 3f);
                    if ((Wall(14.5f, 1f) > 0f || Wall(14.5f, -1f) > 0f) && Nobody(c, Long + 1f) && !Roofed(c)
                        && Clear(c + Vector3.up * 1f, new Vector3(Long + 0.6f, 0.75f, Deep + 2f), rot) && Clear(c + Vector3.up * 3.9f, new Vector3(Long, 1.1f, 1.5f), rot))
                    {
                        spots.Add(c); yaws.Add(rot.eulerAngles.y);
                    }
                }
            }
            var holder = new GameObject("City plaza beds").transform;
            holder.SetParent(root, false);
            holder.position = Vector3.zero;
            var pool = new List<GameObject>();
            for (int k = 0; k < Pool; k++) { var one = make(k, holder); if (one != null) pool.Add(one); }
            var mover = holder.gameObject.AddComponent<CityParking>();
            mover.life = cl;
            mover.spots = spots.ToArray();
            mover.yaws = yaws.ToArray();
            mover.cars = pool.ToArray();
            mover.halves = Enumerable.Repeat(new Vector3(Long, 0.7f, Deep), pool.Count).ToArray();
            mover.radius = 6f;
            float size = pool.Count > 0 ? pool.Max(g => g.GetComponent<LODGroup>().size) : 0f;
            if (size > 0f) { mover.lodSize = size; mover.lodEnd = size / (PlazaTo * 2f * Mathf.Tan(30f * Mathf.Deg2Rad)); }
            return $"{round} round {halls} landmarks and lone towers ({taken} places taken) and {spots.Count - round} in the courts of {courts} blocks, a pool of {pool.Count}" + (round < halls * 2 || pool.Count < Pool ? " (FAIL: most sides should have room)" : "");
        }

        /// <summary>How far the lot gardens, the street trees and the landmarks' planted beds are drawn for real (m, at a 60 degree view and LOD bias 1).</summary>
        const float GardenTo = 90f, StreetTreeTo = 120f, PlazaTo = 50f;

        /// <summary>
        /// The same gardens and street trees from there on, to the far end of the city (B2194): past 90 m the lots were bare brick
        /// and past 300 m the streets had no tree at all. Each garden is a picture of its beds on the ground, four strips for its
        /// sides and a card for each tree, 18 triangles; each street tree is one card, where the full tree of 1,544 triangles
        /// used to be drawn to 300 m. One mesh for each 444 m of the city, one material (CityLife/FarGreen), which folds a garden or
        /// a tree away while the real one is shown. Pictures, one for each season: Tools/city/bake_far_gardens.py.
        /// </summary>
        static string FarGreen(CityLife cl, Transform root)
        {
            const string dataFile = "Assets/CityLife/Data/pocket_gardens.json", sheet = "Assets/Rider/Resources/Seasons/city_far_green_summer_atlas.png";
            const float Side = 24f, Tall = 3f, Tree = 7.6f, Cell = 0.5f, Strip = 0.0625f;       // meters and shares of the picture (bake_far_gardens.py)
            var shader = Shader.Find("CityLife/FarGreen");
            var picture = AssetDatabase.LoadAssetAtPath<Texture2D>(sheet);
            var lots = root.Find("Lot gardens"); var trees = root.Find("City street trees");
            var mover = lots != null ? lots.GetComponent<CityParking>() : null;
            if (shader == null || !shader.isSupported || picture == null || mover == null || trees == null || !File.Exists(dataFile)) { Debug.LogWarning("[CityLife] far gardens FAIL: the shader, the picture or the gardens are missing"); return "none"; }
            var plans = JsonUtility.FromJson<GardenPlans>(File.ReadAllText(dataFile));
            var mat = new Material(shader) { name = "Garden_Far" };
            mat.SetTexture("_BaseMap", picture);
            mat.SetVector("_RealTo", new Vector4(GardenTo, StreetTreeTo, PlazaTo, 0f));

            var chunks = new Dictionary<Vector2Int, FarPatch>();
            FarPatch At(Vector3 p)
            {
                var key = new Vector2Int(Mathf.FloorToInt((p.x - cl.center.x) / 444f), Mathf.FloorToInt((p.z - cl.center.y) / 444f));
                if (!chunks.TryGetValue(key, out var c)) chunks[key] = c = new FarPatch();
                return c;
            }
            var rnd = new System.Random(2194);
            // sort: 0 a garden, 1 a garden that only strong devices get, 2 a street tree, 3 a landmark's planted bed, 4 one that only strong devices get
            void Card(FarPatch c, Vector3 foot, float scale, int sort)
            {
                float tone = Mathf.Lerp(0.88f, 1.1f, (float)rnd.NextDouble());
                bool flip = rnd.Next(2) == 0;
                int at = c.v.Count;
                for (int k = 0; k < 4; k++)
                {
                    float x = k % 2, y = k / 2;
                    c.v.Add(foot); c.n.Add(Vector3.up);
                    c.uv.Add(new Vector2((flip ? 1f - x : x) * Cell, 1f - Cell + y * Cell));
                    c.pivot.Add(new Vector4(foot.x, foot.y + 3.6f, foot.z, sort));
                    c.card.Add(new Vector4((x - 0.5f) * Tree * scale, y * Tree * scale, tone, 1f));
                }
                c.t.AddRange(new[] { at, at + 2, at + 1, at + 1, at + 2, at + 3 });
            }
            void Sheet(FarPatch c, Vector3 mid, Vector3 a, Vector3 up, Vector3 n, Rect uv, Vector3 pivot, int sort)       // a: to the picture's right edge, up: to its top
            {
                int at = c.v.Count;
                for (int k = 0; k < 4; k++)
                {
                    float x = k % 2, y = k / 2;
                    c.v.Add(mid + a * (x * 2f - 1f) + up * (y * 2f - 1f)); c.n.Add(n);
                    c.uv.Add(new Vector2(uv.x + x * uv.width, uv.y + y * uv.height));
                    c.pivot.Add(new Vector4(pivot.x, pivot.y, pivot.z, sort));
                    c.card.Add(new Vector4(0f, 0f, 1f, 0f));
                }
                c.t.AddRange(new[] { at, at + 2, at + 1, at + 1, at + 2, at + 3 });
            }
            for (int i = 0; i < mover.spots.Length; i++)
            {
                bool lawn = mover.placeSorts[i] == 0;
                int sort = i % 2;
                Vector3 p = mover.spots[i], pivot = p + Vector3.up * 0.5f;
                var rot = Quaternion.Euler(0f, mover.yaws[i], 0f);
                Vector3 X = rot * Vector3.right, Z = rot * Vector3.forward;
                var c = At(p);
                // From above: the picture's right is -x and its top is -z.
                Sheet(c, p + Vector3.up * (lawn ? 0.16f : 0.36f), -X * Side * 0.5f, -Z * Side * 0.5f, Vector3.up, lawn ? new Rect(Cell, Cell, Cell, Cell) : new Rect(Cell, 0f, Cell, Cell), pivot, sort);
                // The sides, where the hedges and the beds' stone edges stand.
                float ends = lawn ? 10.4f : 10.6f, sides = lawn ? 10.4f : 6.4f;
                var view = new Rect(0f, Cell - Strip * (lawn ? 1f : 2f), Cell, Strip);
                var flank = lawn ? view : new Rect(0f, Cell - Strip * 3f, Cell, Strip);
                Vector3 half = Vector3.up * Tall * 0.5f;
                for (int e = -1; e <= 1; e += 2)
                {
                    Sheet(c, p + half + Z * (e * ends), -X * Side * 0.5f, half, (Z * e + Vector3.up).normalized, view, pivot, sort);
                    Sheet(c, p + half + X * (e * sides), Z * Side * 0.5f, half, (X * e + Vector3.up).normalized, flank, pivot, sort);
                }
                var at = (lawn ? plans.A : plans.B).trees;
                for (int t = 0; t + 1 < at.Length; t += 2) Card(c, p + rot * new Vector3(at[t], lawn ? 0.1f : 0.3f, at[t + 1]), 0.98f, sort);
            }
            // The landmarks' planted beds (B2207), from the same pictures: a length of the other garden's stone beds.
            var beds = root.Find("City plaza beds");
            var bedded = beds != null ? beds.GetComponent<CityParking>() : null;
            for (int i = 0; bedded != null && i < bedded.spots.Length; i++)
            {
                int sort = 3 + i % 2;
                Vector3 p = bedded.spots[i], pivot = p + Vector3.up * 0.5f;
                var rot = Quaternion.Euler(0f, bedded.yaws[i], 0f);
                Vector3 X = rot * Vector3.right, Z = rot * Vector3.forward, half = Vector3.up * Tall * 0.5f;
                var c = At(p);
                for (int e = -1; e <= 1; e += 2)
                {
                    Vector3 mid = p + X * (e * 2.8f);
                    Sheet(c, mid + Vector3.up * 0.4f, Z * 1.05f, -X * 1.8f, Vector3.up, new Rect(0.6055f, 0.3f, 0.0438f, 0.075f), pivot, sort);
                    var wall = new Rect(0.05f, Cell - Strip * 3f, 0.075f, Strip);
                    var end = new Rect(0.05f, Cell - Strip * 3f, 0.0438f, Strip);
                    for (int f = -1; f <= 1; f += 2)
                    {
                        Sheet(c, mid + half + Z * (f * 1.05f), -X * 1.8f, half, (Z * f + Vector3.up).normalized, wall, pivot, sort);
                        Sheet(c, mid + half + X * (f * 1.8f), Z * 1.05f, half, (X * f + Vector3.up).normalized, end, pivot, sort);
                    }
                    Card(c, mid + Z * 0.25f + Vector3.up * 0.3f, 0.78f, sort);
                }
            }
            // The real street trees stop where these begin.
            float wide = 2f * Mathf.Tan(30f * Mathf.Deg2Rad);
            int lined = 0;
            foreach (Transform tree in trees)
            {
                var lod = tree.GetComponent<LODGroup>();
                var crown = tree.Find("Model");
                if (lod == null || crown == null) continue;
                lod.localReferencePoint = new Vector3(0f, 3.6f, 0f);
                var levels = lod.GetLODs();
                levels[levels.Length - 1].screenRelativeTransitionHeight = lod.size / (StreetTreeTo * wide);
                lod.SetLODs(levels);
                // As tall as the real one (the model is 7.28 m from its root to its top), so no tree changes size where the card takes over.
                var leafy = crown.GetComponentInChildren<Renderer>();
                float tall = leafy != null ? Mathf.Clamp(leafy.bounds.size.y / 7.28f, 0.8f, 1.2f) : 0.96f;
                Card(At(tree.position), tree.position, tall, 2);
                lined++;
            }

            var holder = new GameObject("City green far off").transform;
            holder.SetParent(root, false);
            holder.position = Vector3.zero;
            int tris = 0;
            foreach (var kv in chunks)
            {
                var c = kv.Value;
                var mesh = new Mesh { name = "City_FarGreen_" + kv.Key.x + "_" + kv.Key.y };
                if (c.v.Count > 65000) mesh.indexFormat = UnityEngine.Rendering.IndexFormat.UInt32;
                mesh.SetVertices(c.v); mesh.SetNormals(c.n); mesh.SetUVs(0, c.uv); mesh.SetUVs(1, c.pivot); mesh.SetUVs(2, c.card); mesh.SetTriangles(c.t, 0);
                mesh.RecalculateBounds();
                var b = mesh.bounds; b.Expand(new Vector3(8f, 18f, 8f)); mesh.bounds = b;       // the cards open out from the trees' feet
                var go = new GameObject("FarGreen_" + kv.Key.x + "_" + kv.Key.y) { layer = 2 };
                go.transform.SetParent(holder, false);
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                var mr = go.AddComponent<MeshRenderer>();
                mr.sharedMaterial = mat;
                mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                mr.receiveShadows = false;
                tris += c.t.Count / 3;
            }
            return $"{mover.spots.Length} gardens, {(bedded != null ? bedded.spots.Length : 0)} planted beds and {lined} street trees in {chunks.Count} meshes, {tris} triangles";
        }

        /// <summary>
        /// People in the far streets (B2196): the 32 walkers stay within 110 m of you, so from a tower or down a long street the
        /// city was deserted. From 62 to 101 m on, each at a distance of their own (B2353), every sidewalk has people on it: cards of 2 triangles with the crowd's own
        /// bodies in eight steps of a walk (Tools/city/bake_far_walkers.py), which CityLife/FarWalkers walks round their block,
        /// or up and down where a block's sidewalk is not open all the way round. Nothing of this runs on the processor, and nobody
        /// can be met there: the real walkers take over as you come near. About one in six is a child.
        /// </summary>
        static string FarWalkers(CityLife cl, Transform root)
        {
            const string sheet = "Assets/CityLife/Art/Far_Walkers.png";
            const int Rows = 25;                                                // bodies on the sheet: the first 25 different ones of Bodies
            var importer = AssetImporter.GetAtPath(sheet) as TextureImporter;
            if (importer != null && (importer.wrapMode != TextureWrapMode.Clamp || importer.alphaIsTransparency || importer.textureCompression != TextureImporterCompression.CompressedHQ))
            {
                importer.wrapMode = TextureWrapMode.Clamp; importer.alphaIsTransparency = false; importer.mipmapEnabled = true;
                importer.textureCompression = TextureImporterCompression.CompressedHQ;             // a person is 25 x 40 pixels here
                importer.SaveAndReimport();
            }
            var shader = Shader.Find("CityLife/FarWalkers");
            var picture = AssetDatabase.LoadAssetAtPath<Texture2D>(sheet);
            if (shader == null || !shader.isSupported || picture == null) { Debug.LogWarning("[CityLife] far walkers FAIL: the shader or the sheet is missing"); return "none"; }
            var mat = new Material(shader) { name = "City_FarWalkers" };
            mat.SetTexture("_BaseMap", picture);
            mat.SetVector("_Shown", new Vector4(62f, 94f, 440f, 520f));
            var bodies = Bodies.Distinct().Take(Rows).ToArray();
            var kids = Enumerable.Range(0, bodies.Length).Where(b => bodies[b].Contains("_Child_")).ToArray();
            var grown = Enumerable.Range(0, bodies.Length).Except(kids).ToArray();

            // ---- the sidewalks: a block with all four sides open is one loop
            var sides = new Dictionary<Vector2Int, List<int>>();
            for (int e = 0; e < cl.walkA.Length; e++)
            {
                if (cl.walkCross[e]) continue;
                Vector3 m = Vector3.Lerp(cl.CornerPos(cl.walkA[e]), cl.CornerPos(cl.walkB[e]), 0.5f);
                var key = Grid(cl.center, m.x, m.z);
                if (!sides.TryGetValue(key, out var list)) sides[key] = list = new List<int>();
                list.Add(e);
            }
            var rnd = new System.Random(2196);
            var chunks = new Dictionary<Vector2Int, FarPatch>();
            int made = 0, loops = 0;
            // track: a loop's middle and half width (w = 0), or a stretch's start and its way to the end
            void Person(Vector4 track, float half, float length)
            {
                var key = new Vector2Int(Mathf.FloorToInt((track.x - cl.center.x) / 444f), Mathf.FloorToInt((track.y - cl.center.y) / 444f));
                if (!chunks.TryGetValue(key, out var c)) chunks[key] = c = new FarPatch();
                bool kid = kids.Length > 0 && rnd.NextDouble() < 0.17;
                int body = kid ? kids[rnd.Next(kids.Length)] : grown[rnd.Next(grown.Length)];
                float speed = Mathf.Lerp(1.05f, 1.45f, (float)rnd.NextDouble()) * (rnd.Next(2) == 0 ? -1f : 1f), start = (float)rnd.NextDouble() * length;
                float beside = Mathf.Lerp(-0.45f, 0.45f, (float)rnd.NextDouble()), rank = (float)rnd.NextDouble();
                int at = c.v.Count;
                for (int k = 0; k < 4; k++)
                {
                    c.v.Add(half > 0f ? new Vector3(track.x, cl.walkY, track.y) : new Vector3(track.x + track.z * 0.5f, cl.walkY, track.y + track.w * 0.5f));
                    c.uv.Add(new Vector2(k % 2, k / 2));
                    c.pivot.Add(half > 0f ? new Vector4(half, 0f, 0f, 1f) : new Vector4(track.z, track.w, length, 0f));
                    c.card.Add(new Vector4(speed, start, beside, body + rank * 0.98f));
                }
                c.t.AddRange(new[] { at, at + 2, at + 1, at + 1, at + 2, at + 3 });
                made++;
            }
            foreach (var kv in sides)
            {
                var ends = kv.Value.SelectMany(e => new[] { cl.CornerPos(cl.walkA[e]), cl.CornerPos(cl.walkB[e]) }).ToArray();
                if (kv.Value.Count == 4)
                {
                    float x0 = ends.Min(q => q.x), x1 = ends.Max(q => q.x), z0 = ends.Min(q => q.z), z1 = ends.Max(q => q.z);
                    float half = Mathf.Min(x1 - x0, z1 - z0) * 0.5f;
                    if (half > 20f && Mathf.Abs((x1 - x0) - (z1 - z0)) < 1.5f)
                    {
                        loops++;
                        int n = 12 + rnd.Next(8);                                // 7 to 12 still left long empty sidewalks (B2353)
                        bool wide = kv.Value.All(e => cl.walkWide[e]);
                        for (int q = 0; q < n; q++)
                        {
                            float line = wide ? Cell * 0.5f - (q % 2 == 0 ? CityLife.WalkOuter : CityLife.WalkInner) : half + 0.12f;      // the real walkers' lines (B2198); clear of the shops on narrow sidewalks
                            Person(new Vector4((x0 + x1) * 0.5f, (z0 + z1) * 0.5f, 0f, 0f), line, line * 8f);
                        }
                        continue;
                    }
                }
                foreach (int e in kv.Value)
                {
                    cl.SidewalkLine(cl.walkA[e], cl.walkB[e], out Vector3 a, out Vector3 b0);
                    Vector3 ab = CityLife.Flat(b0 - a);
                    int n = 2 + rnd.Next(2);
                    for (int q = 0; q < n; q++) Person(new Vector4(a.x, a.z, ab.x, ab.z), 0f, ab.magnitude);
                }
            }
            var holder = new GameObject("City people far off").transform;
            holder.SetParent(root, false);
            holder.position = Vector3.zero;
            foreach (var kv in chunks)
            {
                var c = kv.Value;
                var mesh = new Mesh { name = "City_FarWalkers_" + kv.Key.x + "_" + kv.Key.y };
                mesh.SetVertices(c.v); mesh.SetUVs(0, c.uv); mesh.SetUVs(1, c.pivot); mesh.SetUVs(2, c.card); mesh.SetTriangles(c.t, 0);
                mesh.RecalculateBounds();
                var b = mesh.bounds; b.Expand(new Vector3(64f, 6f, 64f)); mesh.bounds = b;     // they walk round their block
                var go = new GameObject("FarWalkers_" + kv.Key.x + "_" + kv.Key.y) { layer = 2 };
                go.transform.SetParent(holder, false);
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                var mr = go.AddComponent<MeshRenderer>();
                mr.sharedMaterial = mat;
                mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                mr.receiveShadows = false;
            }
            return $"{made} people on {sides.Count} blocks ({loops} walked all the way round) in {chunks.Count} meshes, {bodies.Length} bodies, {kids.Length} of them children";
        }

        class FarPatch
        {
            public readonly List<Vector3> v = new List<Vector3>(), n = new List<Vector3>();
            public readonly List<Vector2> uv = new List<Vector2>();
            public readonly List<Vector4> pivot = new List<Vector4>(), card = new List<Vector4>();
            public readonly List<int> t = new List<int>();
        }

        /// <summary>For the stills: the parked cars and the lot gardens round a point (nothing moves them in the editor).</summary>
        [Serializable] class PigeonShape { public float[] v; public float[] n; public float[] c; public float[] part; public int[] t; }

        /// <summary>Dogs on a leash beside some of the walkers (B2379): CityDogs makes them from the adoption center's own bodies when you
        /// come to the city, so the scene holds only the webbing of their collars and leashes.</summary>
        static string Dogs(CityLife cl, Transform root)
        {
            var go = new GameObject("City dogs") { layer = 2 };
            go.transform.SetParent(root, false);
            var dogs = go.AddComponent<CityDogs>();
            dogs.life = cl;
            var lit = Shader.Find("Universal Render Pipeline/Lit");
            dogs.webbing = new[] { ("Red", new Color(0.55f, 0.07f, 0.06f)), ("Navy", new Color(0.09f, 0.13f, 0.26f)), ("Tan", new Color(0.42f, 0.27f, 0.15f)) }.Select(c =>
            {
                var m = new Material(lit) { name = "City_Leash_" + c.Item1 };
                m.SetColor("_BaseColor", c.Item2);
                m.SetFloat("_Smoothness", 0.25f);
                return m;
            }).ToArray();
            int free = cl.walkers == null ? 0 : cl.walkers.Count(w => w != null && !w.child && w.push == null && w.GetComponent<CityCarry>() == null);
            return $"up to three, for {free} grown-up walkers with a free hand";
        }

        /// <summary>Dogs beside walkers that are already posed for a still, skinned into plain meshes as Bake does for people.</summary>
        static void PoseDogs(CityLife cl, Vector3 at, List<GameObject> baked, List<SkinnedMeshRenderer> hidden)
        {
            try
            {
                var dogs = cl.GetComponentInChildren<CityDogs>(true);
                if (dogs == null) return;
                int n = 0;
                foreach (var pet in dogs.Pose(at))
                {
                    foreach (var smr in pet.GetComponentsInChildren<SkinnedMeshRenderer>())
                    {
                        var mesh = new Mesh();
                        smr.BakeMesh(mesh, true);
                        var go = new GameObject("baked " + smr.name);
                        go.transform.SetPositionAndRotation(smr.transform.position, smr.transform.rotation);
                        go.AddComponent<MeshFilter>().sharedMesh = mesh;
                        go.AddComponent<MeshRenderer>().sharedMaterials = smr.sharedMaterials;
                        smr.enabled = false;
                        baked.Add(go);                                     // the dog itself goes with ClearStreet, so its skin is not turned on again
                    }
                    n++;
                }
                Debug.Log($"[CityLife] {n} dogs posed for the street stills");
                if (n == 0) Debug.LogWarning("[CityLife] dogs on a leash FAIL: none could be made for the still");
            }
            catch (Exception e) { Debug.LogWarning("[CityLife] dogs on a leash FAIL: " + e); }
        }

        /// <summary>The city's pigeons (B2372): the flock as one mesh from Tools/city/make_pigeon.py's numbers, and the open
        /// places where it feeds, 2 to 3 m in front of benches and in the brick courts.</summary>
        static string Pigeons(CityLife cl, Transform root)
        {
            const string file = "Assets/CityLife/Data/pigeon.json";
            var shader = Shader.Find("CityLife/Pigeon");
            if (shader == null || !shader.isSupported || !File.Exists(file)) { Debug.LogWarning("[CityLife] pigeons FAIL: the shader or pigeon.json is missing"); return "none"; }
            var s = JsonUtility.FromJson<PigeonShape>(File.ReadAllText(file));
            int corners = s.part.Length;
            var v = new List<Vector3>(); var n = new List<Vector3>(); var c = new List<Color>(); var uv = new List<Vector2>(); var t = new List<int>();
            for (int b = 0; b < CityPigeons.Birds; b++)
            {
                for (int i = 0; i < corners; i++)
                {
                    v.Add(new Vector3(s.v[i * 3], s.v[i * 3 + 1], s.v[i * 3 + 2]));
                    n.Add(new Vector3(s.n[i * 3], s.n[i * 3 + 1], s.n[i * 3 + 2]));
                    c.Add(new Color(s.c[i * 4], s.c[i * 4 + 1], s.c[i * 4 + 2], s.c[i * 4 + 3]));
                    uv.Add(new Vector2(b, s.part[i]));
                }
                foreach (int i in s.t) t.Add(b * corners + i);
            }
            var mesh = new Mesh { name = "City_Pigeons" };
            mesh.SetVertices(v); mesh.SetNormals(n); mesh.SetColors(c); mesh.SetUVs(0, uv); mesh.SetTriangles(t, 0);
            mesh.bounds = new Bounds(new Vector3(0f, 1f, 0f), new Vector3(36f, 14f, 36f));               // the birds, wherever in the flock they are
            var go = new GameObject("City pigeons") { layer = 2 };
            go.transform.SetParent(root, false);
            go.transform.position = Vector3.zero;
            var bird = new GameObject("Flock") { layer = 2 };
            bird.transform.SetParent(go.transform, false);
            bird.AddComponent<MeshFilter>().sharedMesh = mesh;
            var r = bird.AddComponent<MeshRenderer>();
            r.sharedMaterial = new Material(shader) { name = "City_Pigeons" };
            r.reflectionProbeUsage = UnityEngine.Rendering.ReflectionProbeUsage.Off;
            r.enabled = false;

            Physics.SyncTransforms();
            var spots = new List<Vector3>();
            bool Try(Vector3 p)
            {
                if (spots.Any(q => (q - p).sqrMagnitude < 14f * 14f)) return false;
                // off the sidewalks, where people would put them up again and again: the walkers' lines are 25.2 m out and more
                var cell = Grid(cl.center, p.x, p.z);
                if (Mathf.Max(Mathf.Abs(p.x - cl.center.x - cell.x * Cell), Mathf.Abs(p.z - cl.center.y - cell.y * Cell)) > 22f) return false;
                if (!Physics.Raycast(p + Vector3.up * 1.2f, Vector3.down, out RaycastHit floor, 2f, ~(1 << 2), QueryTriggerInteraction.Ignore) || floor.normal.y < 0.99f) return false;
                p.y = floor.point.y;
                const float R = CityPigeons.Roam + 0.3f;
                for (int k = 0; k < 8; k++)                                 // level all around: nobody's feet in the air over a curb
                {
                    var q = p + Quaternion.Euler(0f, k * 45f, 0f) * Vector3.forward * R;
                    if (!Physics.Raycast(q + Vector3.up, Vector3.down, out RaycastHit there, 1.5f, ~(1 << 2), QueryTriggerInteraction.Ignore) || Mathf.Abs(there.point.y - p.y) > 0.012f) return false;
                }
                if (Roofed(p) || !Clear(p + Vector3.up * 0.75f, new Vector3(R, 0.5f, R), Quaternion.identity)) return false;
                spots.Add(p);
                return true;
            }
            int benches = 0, courts = 0;
            foreach (var seat in root.gameObject.scene.GetRootGameObjects().SelectMany(g => g.GetComponentsInChildren<global::World.SeatSpot>(true)))
                if (seat.model != null && seat.model.name.Contains("Bench") && cl.InCity(seat.transform.position))
                    foreach (float far in new[] { 3.1f, 4.2f })
                        if (Try(CityLife.Flat(seat.transform.position + seat.transform.forward * far) + Vector3.up * (seat.transform.position.y - 0.47f))) { benches++; break; }
            var rnd = new System.Random(2372);
            var cells = new HashSet<Vector2Int>();
            for (int e = 0; e < cl.walkA.Length; e++)
            {
                if (cl.walkCross[e]) continue;
                Vector3 m = Vector3.Lerp(cl.CornerPos(cl.walkA[e]), cl.CornerPos(cl.walkB[e]), 0.5f);
                var key = Grid(cl.center, m.x, m.z);
                if (!cells.Add(key)) continue;
                for (int k = 0; k < 14; k++)                                // inside the walkers' lines, which end 25.2 m out
                {
                    var p = new Vector3(cl.center.x + key.x * Cell + (float)(rnd.NextDouble() * 44.0 - 22.0), cl.walkY, cl.center.y + key.y * Cell + (float)(rnd.NextDouble() * 44.0 - 22.0));
                    if (Try(p)) { courts++; break; }
                }
            }
            var flock = go.AddComponent<CityPigeons>();
            flock.life = cl;
            flock.spots = spots.ToArray();
            flock.flock = r;
            return $"a flock of {CityPigeons.Birds} ({mesh.triangles.Length / 3} triangles, one draw) with {spots.Count} places to feed, {benches} at benches and {courts} in the courts" + (spots.Count < 60 ? " (FAIL: too few)" : "");
        }

        static void FillStreet(CityLife cl, Vector3 at) { foreach (var p in cl.GetComponentsInChildren<CityParking>(true)) p.FillAround(at, 95f); Physics.SyncTransforms(); foreach (var p in cl.GetComponentsInChildren<CityPigeons>(true)) p.Pose(at); CityCarriageBuild.Pose(cl); }
        static void ClearStreet(CityLife cl) { CityCarriageBuild.Clear(cl); foreach (var p in cl.GetComponentsInChildren<CityParking>(true)) p.ClearAll(); foreach (var p in cl.GetComponentsInChildren<CityPigeons>(true)) p.Clear(); foreach (var p in cl.GetComponentsInChildren<CityDogs>(true)) p.Clear(); }

        /// <summary>Crosswalk paint in eight steps of wear, one row each, see-through where it is worn off (B2278;
        /// Tools/city/make_crosswalk_paint.py).</summary>
        static Texture2D WornPaint()
        {
            const string path = "Assets/CityLife/Art/Crosswalk_Paint.png";
            var tex = AssetDatabase.LoadAssetAtPath<Texture2D>(path);
            if (tex == null) Debug.LogWarning("[CityLife] crosswalks FAIL: " + path + " missing, plain paint instead");
            return tex;
        }

        static readonly List<Vector3> covers = new List<Vector3>();

        /// <summary>Flags on poles over the shops of about one brick or concrete building in four (B2394), on its front, between two windows
        /// of the second floor: one over the middle or a pair. All the cloth is one mesh, which Flag.shader hangs and stirs, and all the
        /// poles another. None where something else hangs or a street tree's crown would touch it.</summary>
        static string Flags(CityLife cl, Transform root, Prop[] props)
        {
            var shader = Shader.Find("CityLife/Flag");
            var picture = AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/CityLife/Art/Street_Flag.jpg");
            var lit = Shader.Find("Universal Render Pipeline/Lit");
            if (shader == null || !shader.isSupported || picture == null || lit == null) { Debug.LogWarning("[CityLife] flags FAIL: the CityLife/Flag shader did not compile or Street_Flag.jpg is missing"); return "none"; }
            const float Bay = 3.4f, Up = 4.9f, Heading = 0.98f;      // the poles lean out at 45 degrees; the cloth is 4 by 6 feet
            const int Nu = 12, Nv = 12;
            var trees = root.GetComponentsInChildren<Transform>(true).Where(t => t.name == "TreeStreet").Select(t => t.position).ToArray();
            var v = new List<Vector3>(); var n = new List<Vector3>(); var uv = new List<Vector2>(); var own = new List<Vector2>(); var tri = new List<int>();
            CityPlayground.Kit metal = new CityPlayground.Kit(), iron = new CityPlayground.Kit(), gold = new CityPlayground.Kit();
            int hung = 0, blocked = 0;
            foreach (var p in props)
            {
                if (p.m == null || !ShopBays.TryGetValue(p.m, out var bays) || p.m.StartsWith("CityTower")) continue;
                var rnd = new System.Random(Mathf.RoundToInt(p.x) * 7919 + Mathf.RoundToInt(p.z) * 104729);
                if (rnd.NextDouble() > 0.27) continue;
                var rot = Quaternion.Euler(0f, p.r, 0f);
                Vector3 o = rot * Vector3.forward, a = rot * Vector3.right;
                foreach (int step in rnd.NextDouble() < 0.35 ? new[] { -1, 1 } : new[] { 0 })
                {
                    Vector3 wall = new Vector3(p.x, p.y + Up, p.z) + o * (bays.y * Bay * 0.5f) + a * (step * Bay);
                    Vector3 mid = wall + o * 1.0f + Vector3.up * 0.4f;             // from 40 cm out: the building's solid box ends 30 cm out (B2441)
                    Vector3 foot = wall + o * 1.2f; foot.y = cl.walkY;
                    bool open = Ground(ref foot) && Mathf.Abs(foot.y - cl.walkY) < 0.25f && Clear(mid, new Vector3(0.6f, 1.05f, 0.6f), rot)
                        && !trees.Any(t => CityLife.Flat(t - mid).sqrMagnitude < 2.7f * 2.7f);
                    if (!open) { blocked++; continue; }
                    Vector3 way = (o + Vector3.up).normalized, heel = wall + way * Heading;
                    var mine = new Vector2((float)rnd.NextDouble(), 0f);
                    int at = v.Count;
                    for (int j = 0; j <= Nv; j++)
                        for (int i = 0; i <= Nu; i++) { v.Add(heel); n.Add(o); uv.Add(new Vector2(i / (float)Nu, j / (float)Nv)); own.Add(mine); }
                    for (int j = 0; j < Nv; j++)
                        for (int i = 0; i < Nu; i++) { int q = at + j * (Nu + 1) + i; tri.AddRange(new[] { q, q + 1, q + Nu + 2, q, q + Nu + 2, q + Nu + 1 }); }
                    iron.Box(wall + o * 0.012f, new Vector3(0.11f, 0.20f, 0.024f), rot);
                    iron.Tube(new[] { wall, wall + way * 0.20f }, 0.024f, 10);
                    metal.Tube(new[] { wall + way * 0.02f, wall + way * 2.12f }, 0.0145f, 8);
                    // A gilt ball: three short rings round its middle.
                    for (int b = 0; b < 5; b++)
                    {
                        float x = -0.036f + b * 0.018f;
                        gold.Tube(new[] { wall + way * (2.145f + x - 0.009f), wall + way * (2.145f + x + 0.009f) }, Mathf.Sqrt(Mathf.Max(0.0002f, 0.0016f - x * x)), 12);
                    }
                    hung++;
                }
            }
            if (hung == 0) { Debug.LogWarning("[CityLife] flags FAIL: no place for one"); return "none"; }
            var mesh = new Mesh { name = "City_Flags", indexFormat = UnityEngine.Rendering.IndexFormat.UInt32 };
            mesh.SetVertices(v); mesh.SetNormals(n); mesh.SetUVs(0, uv); mesh.SetUVs(1, own); mesh.SetTriangles(tri, 0);
            mesh.RecalculateBounds();
            var box = mesh.bounds; box.Expand(5f); mesh.bounds = box;                  // the cloth unfolds in the shader
            var cloth = new Material(shader) { name = "City_Flags" };
            cloth.SetTexture("_BaseMap", picture);
            var holder = new GameObject("Flags") { layer = 2 }.transform;
            holder.SetParent(root, false);
            holder.position = Vector3.zero;
            holder.gameObject.AddComponent<MeshFilter>().sharedMesh = mesh;
            holder.gameObject.AddComponent<MeshRenderer>().sharedMaterial = cloth;
            Material Look(string name, Color c, float smooth, float metallic) { var m = new Material(lit) { name = name }; m.SetColor("_BaseColor", c); m.SetFloat("_Smoothness", smooth); m.SetFloat("_Metallic", metallic); return m; }
            metal.Add(holder, "FlagPoles", Look("Flag_Pole", new Color(0.77f, 0.77f, 0.76f), 0.55f, 0.6f));
            iron.Add(holder, "FlagBrackets", Look("Flag_Bracket", new Color(0.19f, 0.19f, 0.20f), 0.4f, 0f));
            gold.Add(holder, "FlagBalls", Look("Flag_Ball", new Color(0.70f, 0.56f, 0.28f), 0.6f, 0.8f));
            return $"{hung} over the shops, {blocked} places taken";
        }

        /// <summary>Steam from about one manhole cover in nine (B2390), all in one mesh: see Steam.shader.</summary>
        static string Steam(Transform root)
        {
            var shader = Shader.Find("CityLife/Steam");
            var clumps = AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/CityLife/Art/Steam_Noise.png");
            if (shader == null || clumps == null || covers.Count == 0) { Debug.LogWarning("[CityLife] steam FAIL: no shader, picture or manhole covers"); return "none"; }
            var rnd = new System.Random(2390);
            var v = new List<Vector3>(); var uv = new List<Vector2>(); var own = new List<Vector2>(); var t = new List<int>();
            foreach (var c in covers)
            {
                if (rnd.NextDouble() > 0.115) continue;
                int at = v.Count;
                var mine = new Vector2(3.0f + 1.2f * (float)rnd.NextDouble(), (float)rnd.NextDouble());
                foreach (var q in new[] { new Vector2(-1f, 0f), new Vector2(1f, 0f), new Vector2(1f, 1f), new Vector2(-1f, 1f) }) { v.Add(c); uv.Add(q); own.Add(mine); }
                t.AddRange(new[] { at, at + 1, at + 2, at, at + 2, at + 3 });
            }
            var mesh = new Mesh { name = "City_Steam" };
            mesh.SetVertices(v); mesh.SetUVs(0, uv); mesh.SetUVs(1, own); mesh.SetTriangles(t, 0);
            mesh.RecalculateBounds();
            var b = mesh.bounds; b.Expand(new Vector3(6f, 10f, 6f)); mesh.bounds = b;                  // the cards unfold in the shader
            var mat = new Material(shader) { name = "City_Steam" };
            mat.SetTexture("_Noise", clumps);
            var go = new GameObject("Steam") { layer = 2 };
            go.transform.SetParent(root, false);
            go.transform.position = Vector3.zero;
            go.AddComponent<MeshFilter>().sharedMesh = mesh;
            var mr = go.AddComponent<MeshRenderer>();
            mr.sharedMaterial = mat;
            mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            mr.receiveShadows = false;
            return $"{v.Count / 4} of {covers.Count} manhole covers";
        }

        /// <summary>The small things a real street has (B2037): iron manhole covers in the lanes, steel utility hatches in
        /// the sidewalk and dark stains here and there on both. Flat cut-out pieces of one generated texture, 1 cm over the
        /// surface, in one mesh for the whole city; nothing solid, nothing to trip on.</summary>
        static int StreetDetails(CityLife cl, Transform root)
        {
            var lit = Shader.Find("Universal Render Pipeline/Lit");
            var tex = DetailAtlas();
            if (lit == null || tex == null || cl.segA.Length == 0) return 0;
            var v = new List<Vector3>(); var n = new List<Vector3>(); var uv = new List<Vector2>(); var t = new List<int>();
            void Piece(Vector3 c, Vector3 along, float size, int cell)
            {
                Vector3 across = new Vector3(along.z, 0f, -along.x);
                Vector3 h = along * (size * 0.5f), w = across * (size * 0.5f);
                float u0 = (cell % 2) * 0.5f, v0 = (cell / 2) * 0.5f;
                int at = v.Count;
                v.Add(c - h - w); v.Add(c - h + w); v.Add(c + h + w); v.Add(c + h - w);
                uv.Add(new Vector2(u0, v0)); uv.Add(new Vector2(u0 + 0.5f, v0)); uv.Add(new Vector2(u0 + 0.5f, v0 + 0.5f)); uv.Add(new Vector2(u0, v0 + 0.5f));
                for (int q = 0; q < 4; q++) n.Add(Vector3.up);
                t.AddRange(new[] { at, at + 1, at + 2, at, at + 2, at + 3, at, at + 2, at + 1, at, at + 3, at + 2 });
            }
            var rnd = new System.Random(2036);
            int count = 0;
            covers.Clear();
            for (int s = 0; s < cl.segA.Length; s++)
            {
                Vector3 pa = cl.NodePos(cl.segA[s]), pb = cl.NodePos(cl.segB[s]);
                Vector3 d = CityLife.Flat(pb - pa).normalized, r = new Vector3(d.z, 0f, -d.x);
                Vector3 mid = Vector3.Lerp(pa, pb, 0.5f);
                Vector3 turn = Quaternion.Euler(0f, (float)rnd.NextDouble() * 360f, 0f) * d;
                // A manhole cover or two in a lane, clear of the crosswalks.
                for (int k = 0, m = 1 + rnd.Next(2); k < m; k++)
                {
                    Vector3 c = mid + d * (float)(rnd.NextDouble() * 36.0 - 18.0) + r * (CityLife.LaneOff * (rnd.Next(2) == 0 ? -1f : 1f) + (float)(rnd.NextDouble() - 0.5));
                    c.y = cl.roadY + 0.012f;
                    Piece(c, turn, 0.8f, 0); count++;
                    covers.Add(c);
                }
                // A stain on the asphalt where cars wait, now and then.
                if (rnd.NextDouble() < 0.6)
                {
                    Vector3 c = mid + d * (float)(rnd.NextDouble() * 30.0 - 15.0) + r * (CityLife.LaneOff * (rnd.Next(2) == 0 ? -1f : 1f));
                    c.y = cl.roadY + 0.011f;
                    Piece(c, d, 1.4f + (float)rnd.NextDouble() * 0.8f, 2); count++;
                }
                // On both sidewalks: a utility hatch and a stain or two.
                for (int side = -1; side <= 1; side += 2)
                {
                    var ground = Beside(cl, s, r * side);
                    if (ground == Walk.None) continue;
                    bool narrow = ground == Walk.Narrow;
                    if (rnd.NextDouble() < 0.7)
                    {
                        Vector3 c = mid + d * (float)(rnd.NextDouble() * 40.0 - 20.0) + r * side * (8.2f + (float)rnd.NextDouble() * (narrow ? 1.3f : 2.5f));
                        c.y = cl.walkY + 0.01f;
                        Piece(c, d, 0.7f, 1); count++;
                    }
                    for (int k = 0, m = rnd.Next(3); k < m; k++)
                    {
                        Vector3 c = mid + d * (float)(rnd.NextDouble() * 50.0 - 25.0) + r * side * (8f + (float)rnd.NextDouble() * (narrow ? 1.2f : 12f));
                        c.y = cl.walkY + 0.009f;
                        Piece(c, Quaternion.Euler(0f, (float)rnd.NextDouble() * 360f, 0f) * d, 0.6f + (float)rnd.NextDouble() * 0.9f, 3); count++;
                    }
                }
            }
            var mesh = new Mesh { name = "City_StreetDetails", indexFormat = UnityEngine.Rendering.IndexFormat.UInt32 };
            mesh.SetVertices(v); mesh.SetNormals(n); mesh.SetUVs(0, uv); mesh.SetTriangles(t, 0);
            mesh.RecalculateBounds();
            var go = new GameObject("Street details");
            go.transform.SetParent(root, false);
            go.transform.position = Vector3.zero;
            go.AddComponent<MeshFilter>().sharedMesh = mesh;
            var mat = new Material(lit) { name = "City_StreetDetails" };
            mat.SetTexture("_BaseMap", tex);
            mat.SetColor("_BaseColor", Color.white);
            mat.SetFloat("_Smoothness", 0.2f);
            mat.SetFloat("_AlphaClip", 1f);
            mat.SetFloat("_Cutoff", 0.5f);
            mat.EnableKeyword("_ALPHATEST_ON");
            mat.SetOverrideTag("RenderType", "TransparentCutout");
            mat.renderQueue = (int)UnityEngine.Rendering.RenderQueue.AlphaTest;
            var mr = go.AddComponent<MeshRenderer>();
            mr.sharedMaterial = mat;
            mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            go.layer = 2;
            return count;
        }

        /// <summary>Where the street meets the curb and where the wheels run (B2048): a dark band of dirt in the gutter along
        /// both curbs with an iron drain grate now and then, and darker, smoother wheel paths down each lane. Soft-edged
        /// strips of one generated texture, blended over the asphalt a few mm above it, in one mesh; no solids, no shadow.
        /// Stopped short of each crossing so the crosswalks stay clean.</summary>
        static int StreetGrime(CityLife cl, Transform root)
        {
            var lit = Shader.Find("Universal Render Pipeline/Lit");
            var tex = GrimeAtlas();
            if (lit == null || tex == null || cl.segA.Length == 0) return 0;
            var v = new List<Vector3>(); var n = new List<Vector3>(); var uv = new List<Vector2>(); var t = new List<int>();
            void Strip(Vector3 a, Vector3 b, float width, float y, Rect cell, float uLen)
            {
                Vector3 d = CityLife.Flat(b - a).normalized, r = new Vector3(d.z, 0f, -d.x) * (width * 0.5f);
                a.y = b.y = y;
                int at = v.Count;
                v.Add(a - r); v.Add(a + r); v.Add(b + r); v.Add(b - r);
                float len = Vector3.Distance(a, b) / uLen;
                uv.Add(new Vector2(cell.xMin, 0f)); uv.Add(new Vector2(cell.xMax, 0f)); uv.Add(new Vector2(cell.xMax, len)); uv.Add(new Vector2(cell.xMin, len));
                for (int q = 0; q < 4; q++) n.Add(Vector3.up);
                t.AddRange(new[] { at, at + 2, at + 1, at, at + 3, at + 2 });
            }
            var rnd = new System.Random(2048);
            // The wheel path's cell is first, beside nothing bright: in build 3748 the grate's light iron bled into it in
            // the far, smaller copies of the texture, and the paths showed as pale even stripes down the street (B2082).
            var wheel = new Rect(0f, 0f, 0.25f, 1f); var gutter = new Rect(0.25f, 0f, 0.25f, 1f);
            var drains = new List<(Vector3 at, Vector3 along, bool curb)>();
            // A wheel path thins to nothing over its last 5 m, so it does not start with a square end.
            void WheelPath(Vector3 a, Vector3 b, float width, float y)
            {
                Vector3 d = CityLife.Flat(b - a).normalized;
                float len = CityLife.Flat(b - a).magnitude, fade = Mathf.Min(5f, len * 0.3f);
                Vector3 r = new Vector3(d.z, 0f, -d.x) * (width * 0.5f);
                a.y = b.y = y;
                var pts = new[] { (a, 0.12f), (a + d * fade, 1f), (b - d * fade, 1f), (b, 0.12f) };
                int at = v.Count;
                foreach (var (p, k) in pts)
                {
                    float along = Vector3.Dot(p - a, d) / 9f;
                    v.Add(p - r * k); v.Add(p + r * k);
                    uv.Add(new Vector2(wheel.xMin, along)); uv.Add(new Vector2(wheel.xMax, along));
                    n.Add(Vector3.up); n.Add(Vector3.up);
                }
                for (int q = 0; q < 3; q++)
                {
                    int i = at + q * 2;
                    t.AddRange(new[] { i, i + 3, i + 1, i, i + 2, i + 3 });
                }
            }
            int count = 0;
            for (int s = 0; s < cl.segA.Length; s++)
            {
                Vector3 pa = cl.NodePos(cl.segA[s]), pb = cl.NodePos(cl.segB[s]);
                Vector3 d = CityLife.Flat(pb - pa).normalized, r = new Vector3(d.z, 0f, -d.x);
                float len = CityLife.Flat(pb - pa).magnitude;
                if (len < 24f) continue;
                Vector3 a = pa + d * 9f, b = pb - d * 9f;                           // clear of the crossings and crosswalks
                for (int side = -1; side <= 1; side += 2)
                {
                    // run each gutter so its curb side is the strip's right-hand side (the texture's dark edge)
                    if (side > 0) Strip(a + r * 6.72f, b + r * 6.72f, 0.56f, cl.roadY + 0.006f, gutter, 6f);
                    else Strip(b - r * 6.72f, a - r * 6.72f, 0.56f, cl.roadY + 0.006f, gutter, 6f);
                    count++;
                    // the wheel paths of the lane on this side, a pair, a car's track apart
                    foreach (float w in new[] { -0.78f, 0.78f })
                    { WheelPath(a + r * (side * CityLife.LaneOff + w), b + r * (side * CityLife.LaneOff + w), 1.05f, cl.roadY + 0.005f); count++; }
                    // the oil that cars drip down the middle of the lane while they wait at the crossing ahead (B2335)
                    {
                        Vector3 mid = r * (side * CityLife.LaneOff), stop = (side > 0 ? b : a) + mid, back = side > 0 ? -d : d;
                        WheelPath(stop + back * Mathf.Min(len - 18f, 12f + 12f * (float)rnd.NextDouble()), stop, 1.1f, cl.roadY + 0.005f); count++;
                    }
                    // a drain grate in the gutter, one or two a block
                    for (int k = 0, m = 1 + rnd.Next(2); k < m; k++)
                    {
                        Vector3 c = Vector3.Lerp(a, b, (float)(0.15 + rnd.NextDouble() * 0.7)) + r * side * 6.68f;
                        drains.Add((c, side > 0 ? d : -d, Beside(cl, s, r * side) != Walk.None)); count++;
                    }
                }
            }
            var mesh = new Mesh { name = "City_StreetGrime", indexFormat = UnityEngine.Rendering.IndexFormat.UInt32 };
            mesh.SetVertices(v); mesh.SetNormals(n); mesh.SetUVs(0, uv); mesh.SetTriangles(t, 0);
            mesh.RecalculateBounds();
            var go = new GameObject("Street grime");
            go.transform.SetParent(root, false);
            go.transform.position = Vector3.zero;
            go.AddComponent<MeshFilter>().sharedMesh = mesh;
            var mat = new Material(lit) { name = "City_StreetGrime" };
            mat.SetTexture("_BaseMap", tex);
            mat.SetColor("_BaseColor", Color.white);
            mat.SetFloat("_Smoothness", 0f);
            // no shine of its own: at a low angle the strips caught the sky and read lighter than the asphalt (B2082)
            mat.SetFloat("_SpecularHighlights", 0f); mat.EnableKeyword("_SPECULARHIGHLIGHTS_OFF");
            mat.SetFloat("_EnvironmentReflections", 0f); mat.EnableKeyword("_ENVIRONMENTREFLECTIONS_OFF");
            // blended over the asphalt: URP Lit as transparent, alpha blend, no depth write
            mat.SetFloat("_Surface", 1f); mat.SetFloat("_Blend", 0f);
            mat.SetFloat("_SrcBlend", (float)UnityEngine.Rendering.BlendMode.SrcAlpha);
            mat.SetFloat("_DstBlend", (float)UnityEngine.Rendering.BlendMode.OneMinusSrcAlpha);
            mat.SetFloat("_ZWrite", 0f);
            mat.EnableKeyword("_SURFACE_TYPE_TRANSPARENT");
            mat.SetOverrideTag("RenderType", "Transparent");
            mat.renderQueue = (int)UnityEngine.Rendering.RenderQueue.Transparent - 50;
            var mr = go.AddComponent<MeshRenderer>();
            mr.sharedMaterial = mat;
            mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            go.layer = 2;
            Drains(cl, root, drains);
            GutterLeaves(cl, root, mat);
            return count;
        }

        /// <summary>Fallen leaves and now and then a paper scrap against the curbs (B2523, Tools/city/make_gutter_leaves.py): the streets
        /// were swept clean from end to end. Flat strips 1.6 m long, six to eleven to a gutter, in the same way over the asphalt as the
        /// street's dirt and just above it; one mesh for the whole city.</summary>
        static void GutterLeaves(CityLife cl, Transform root, Material dirt)
        {
            var tex = AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/CityLife/Art/Gutter_Leaves.png");
            if (tex == null) { Debug.LogWarning("[CityLife] gutter leaves FAIL: Gutter_Leaves.png missing"); return; }
            var v = new List<Vector3>(); var n = new List<Vector3>(); var uv = new List<Vector2>(); var t = new List<int>();
            var rnd = new System.Random(2523);
            for (int s = 0; s < cl.segA.Length; s++)
                foreach (int side in new[] { -1, 1 })
                {
                    Vector3 pa = cl.NodePos(cl.segA[s]), pb = cl.NodePos(cl.segB[s]);
                    Vector3 d = CityLife.Flat(pb - pa).normalized, r = new Vector3(d.z, 0f, -d.x) * side;
                    float from = 12f, room = CityLife.Flat(pb - pa).magnitude - 2f * from;
                    int strips = 6 + rnd.Next(6);
                    for (int k = 0; k < strips && room > 10f; k++)
                    {
                        // each in its own stretch of the gutter, so that no two lie on one another
                        float at = from + room * (k + 0.18f + 0.64f * (float)rnd.NextDouble()) / strips, pick = (float)rnd.NextDouble();
                        int row = pick < 0.40f ? 0 : pick < 0.58f ? 1 : pick < 0.70f ? 2 : 3;
                        bool flip = rnd.Next(2) == 0;
                        Vector3 c = pa + d * at; c.y = cl.roadY + 0.009f;
                        int o = v.Count;
                        for (int q = 0; q < 4; q++)
                        {
                            bool far = q == 1 || q == 2, curb = q >= 2;                     // the strip's top edge lies against the curb
                            v.Add(c + d * (far ? 0.8f : -0.8f) + r * (curb ? 6.985f : 6.585f));
                            n.Add(Vector3.up);
                            uv.Add(new Vector2(far != flip ? 1f : 0f, 1f - (row + (curb ? 0.004f : 0.996f)) * 0.25f));
                        }
                        // seen from above, whichever side of the street it is on
                        if (Vector3.Cross(v[o + 1] - v[o], v[o + 2] - v[o]).y > 0f) t.AddRange(new[] { o, o + 1, o + 2, o, o + 2, o + 3 });
                        else t.AddRange(new[] { o, o + 2, o + 1, o, o + 3, o + 2 });
                    }
                }
            var mesh = new Mesh { name = "City_GutterLeaves" };
            if (v.Count > 65000) mesh.indexFormat = UnityEngine.Rendering.IndexFormat.UInt32;
            mesh.SetVertices(v); mesh.SetNormals(n); mesh.SetUVs(0, uv); mesh.SetTriangles(t, 0);
            mesh.RecalculateBounds();
            var mat = new Material(dirt) { name = "City_GutterLeaves" };
            mat.SetTexture("_BaseMap", tex);
            mat.renderQueue = dirt.renderQueue + 1;
            var go = new GameObject("Gutter leaves") { layer = 2 };
            go.transform.SetParent(root, false);
            go.transform.position = Vector3.zero;
            go.AddComponent<MeshFilter>().sharedMesh = mesh;
            var mr = go.AddComponent<MeshRenderer>();
            mr.sharedMaterial = mat;
            mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            Debug.Log($"[CityLife] gutter leaves: {v.Count / 4} strips");
        }

        /// <summary>A storm drain of cast iron at each place in the gutter (B2420): a slotted grate 1 m long, and where there is a
        /// curb the inlet in its face with an iron lintel bent back over the curb. They were a near-black patch in the gutter dirt's
        /// picture, which read as a hole, above all at night; now the bars take the street lamps' light. Pictures by
        /// Tools/city/make_drain_grate.py. <c>along</c> has the curb on its right.</summary>
        static void Drains(CityLife cl, Transform root, List<(Vector3 at, Vector3 along, bool curb)> places)
        {
            var lit = Shader.Find("Universal Render Pipeline/Lit");
            var pic = AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/CityLife/Art/Drain_Grate.jpg");
            var nor = AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/CityLife/Art/Drain_Grate_nor.jpg");
            if (lit == null || pic == null || nor == null) { Debug.LogWarning("[CityLife] storm drains FAIL: Drain_Grate.jpg or its normal map missing"); return; }
            var mat = new Material(lit) { name = "City_DrainIron" };
            mat.SetTexture("_BaseMap", pic);
            mat.SetColor("_BaseColor", Color.white);
            mat.SetTexture("_BumpMap", nor); mat.EnableKeyword("_NORMALMAP");
            mat.SetFloat("_Metallic", 0f); mat.SetFloat("_Smoothness", 0.34f);
            // The strip from the street to the back of the iron on the curb: meters to the curb's side of the grate's street edge,
            // height over the road, and how far across the picture. The curb's face is 7 m from the street's middle, 12 cm high,
            // its worn edge 3 cm over and 3 cm up (build_town_art.py _sidewalk_edge); everything lies 4 to 9 mm off it.
            var flat = new[] { (0f, 0.009f, 0f), (0.5f, 0.009f, 0.5f) };
            var bent = new[] { (0.566f, 0.006f, 0.5f), (0.566f, 0.122f, 0.6172f), (0.597f, 0.155f, 0.6563f), (0.747f, 0.155f, 0.8125f) };
            var groups = places.GroupBy(p => new Vector2Int(Mathf.FloorToInt((p.at.x - cl.center.x) / 222f), Mathf.FloorToInt((p.at.z - cl.center.y) / 222f)));
            int meshes = 0;
            foreach (var group in groups)
            {
                var v = new List<Vector3>(); var n = new List<Vector3>(); var uv = new List<Vector2>(); var t = new List<int>();
                foreach (var (at, along, curb) in group)
                {
                    Vector3 over = new Vector3(along.z, 0f, -along.x);                         // toward the curb
                    Vector3 from = new Vector3(at.x, cl.roadY, at.z) - over * 0.25f;
                    void Sheet((float x, float y, float u) p, (float x, float y, float u) q)
                    {
                        int i = v.Count;
                        Vector3 a = from + over * p.x + Vector3.up * p.y, b = from + over * q.x + Vector3.up * q.y, half = along * 0.5f;
                        v.AddRange(new[] { a - half, a + half, b + half, b - half });
                        uv.AddRange(new[] { new Vector2(p.u, 0f), new Vector2(p.u, 1f), new Vector2(q.u, 1f), new Vector2(q.u, 0f) });
                        Vector3 up = Vector3.Cross(along, b - a).normalized;
                        for (int k = 0; k < 4; k++) n.Add(up);
                        t.AddRange(new[] { i, i + 1, i + 2, i, i + 2, i + 3 });
                    }
                    Sheet(flat[0], flat[1]);
                    if (curb) for (int k = 1; k < bent.Length; k++) Sheet(bent[k - 1], bent[k]);
                }
                var mesh = new Mesh { name = "City_Drains" };
                mesh.SetVertices(v); mesh.SetNormals(n); mesh.SetUVs(0, uv); mesh.SetTriangles(t, 0);
                mesh.RecalculateTangents(); mesh.RecalculateBounds();
                var go = new GameObject("Storm drains");
                go.transform.SetParent(root, false);
                go.transform.position = Vector3.zero;
                go.layer = 2;
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                var mr = go.AddComponent<MeshRenderer>();
                mr.sharedMaterial = mat;
                mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                meshes++;
            }
            Debug.Log($"[CityLife] storm drains: {places.Count}, {places.Count(p => p.curb)} with an inlet in the curb, {meshes} meshes");
        }

        /// <summary>Cracks, tar seams, crazed asphalt, utility patches, trenches and oil on the streets (B2125), scattered so
        /// no two blocks match. The asphalt picture itself had one long crack that came back every 6 m. Drawn by
        /// World/StreetWear from Art/Street_Cracks.png (Tools/city/make_street_ground.py: eight pieces of 6 x 3 m, two across
        /// and four up), one mesh per 222 m square like the sidewalks' wear.</summary>
        static string RoadWear(CityLife cl, Transform root)
        {
            FreshWear("Assets/CityLife/Art/Street_Cracks.png");
            var tex = AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/CityLife/Art/Street_Cracks.png");
            var shader = Shader.Find("World/StreetWear");
            if (tex == null || shader == null) { Debug.LogWarning("[CityLife] road wear FAIL: Street_Cracks.png or World/StreetWear missing"); return "none"; }
            var mat = new Material(shader) { name = "City_RoadWear" };
            mat.SetTexture("_BaseMap", tex);
            var chunks = new Dictionary<Vector2Int, (List<Vector3> v, List<Vector2> uv, List<Color32> c, List<int> t)>();
            var rnd = new System.Random(2124);
            int pieces = 0;
            // One piece, its 6 m side along dir; turned end for end at random, and a little bigger or smaller.
            void Piece(int cell, Vector3 at, Vector3 dir, float scale = 0f, byte show = 255)
            {
                if (scale <= 0f) scale = 0.85f + (float)rnd.NextDouble() * 0.25f;
                if (rnd.Next(2) == 0) dir = -dir;
                var key = new Vector2Int(Mathf.FloorToInt((at.x - cl.center.x) / 222f), Mathf.FloorToInt((at.z - cl.center.y) / 222f));
                if (!chunks.TryGetValue(key, out var k)) chunks[key] = k = (new List<Vector3>(), new List<Vector2>(), new List<Color32>(), new List<int>());
                Vector3 u = dir * (3f * scale), w = new Vector3(-dir.z, 0f, dir.x) * (1.5f * scale);
                at.y = cl.roadY + 0.007f;
                float u0 = cell % 2 * 0.5f, v0 = cell / 2 * 0.25f;
                int i = k.v.Count;
                k.v.AddRange(new[] { at - u - w, at - u + w, at + u + w, at + u - w });
                k.uv.AddRange(new[] { new Vector2(u0 + 0.001f, v0 + 0.001f), new Vector2(u0 + 0.001f, v0 + 0.249f), new Vector2(u0 + 0.499f, v0 + 0.249f), new Vector2(u0 + 0.499f, v0 + 0.001f) });
                for (int q = 0; q < 4; q++) k.c.Add(new Color32(128, 128, 126, show));
                k.t.AddRange(new[] { i, i + 1, i + 2, i, i + 2, i + 3 });
                pieces++;
            }
            // How often each piece turns up: cracks and seams most, patches and trenches now and then.
            int[] bag = { 0, 0, 0, 1, 1, 1, 2, 3, 4, 5, 6, 6 };
            const float slot = 7.4f;
            for (int s = 0; s < cl.segA.Length; s++)
            {
                Vector3 pa = cl.NodePos(cl.segA[s]), pb = cl.NodePos(cl.segB[s]);
                Vector3 d = CityLife.Flat(pb - pa).normalized, r = new Vector3(d.z, 0f, -d.x);
                float len = CityLife.Flat(pb - pa).magnitude;
                if (len < 24f) continue;
                foreach (float side in new[] { -1f, 1f })
                {
                    int last = -1;
                    for (float along = 12.5f; along < len - 12.5f; along += slot)
                    {
                        if (rnd.NextDouble() < 0.3) continue;
                        int cell;
                        do cell = bag[rnd.Next(bag.Length)]; while (cell == last);
                        last = cell;
                        float off = CityLife.LaneOff + ((float)rnd.NextDouble() - 0.5f) * (cell == 0 ? 0.2f : 1.6f);
                        Vector3 at = pa + d * (along + ((float)rnd.NextDouble() - 0.5f) * 1.2f) + r * (side * off);
                        Piece(cell, at, cell == 0 ? r : d);
                    }
                }
                // The joint between two widths of paving has opened along part of the block.
                float edge = (rnd.Next(2) == 0 ? -1f : 1f) * (rnd.Next(2) == 0 ? 0.5f : 5.1f), start = 12f + (float)rnd.NextDouble() * 12f;
                for (int q = 0, m = 3 + rnd.Next(4); q < m && start + q * 6f < len - 12f; q++) Piece(7, pa + d * (start + q * 6f) + r * edge, d, 1.01f);
            }
            // In the crossings, where the wheels turn: a crack or a seam at any angle, and sometimes a patch.
            for (int q = 0; q < cl.nodes.Length; q++)
            {
                float turn = (float)rnd.NextDouble() * Mathf.PI;
                var dir = new Vector3(Mathf.Cos(turn), 0f, Mathf.Sin(turn));
                Vector3 mid = cl.NodePos(q);
                Piece(rnd.Next(2), mid + new Vector3(dir.z, 0f, -dir.x) * 2.2f, dir);
                if (rnd.Next(2) == 0) Piece(rnd.Next(2) == 0 ? 3 : 1, mid - new Vector3(dir.z, 0f, -dir.x) * 1.8f, rnd.Next(2) == 0 ? Vector3.right : Vector3.forward);
            }
            var holder = new GameObject("Road wear").transform;
            holder.SetParent(root, false);
            holder.position = Vector3.zero;
            foreach (var kv in chunks)
            {
                var mesh = new Mesh { name = $"City_RoadWear_{kv.Key.x}_{kv.Key.y}", indexFormat = UnityEngine.Rendering.IndexFormat.UInt32 };
                mesh.SetVertices(kv.Value.v); mesh.SetUVs(0, kv.Value.uv); mesh.SetColors(kv.Value.c); mesh.SetTriangles(kv.Value.t, 0);
                mesh.RecalculateBounds();
                var go = new GameObject(mesh.name);
                go.transform.SetParent(holder, false);
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                var mr = go.AddComponent<MeshRenderer>();
                mr.sharedMaterial = mat;
                mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                go.layer = 2;
            }
            return $"{pieces} cracks, seams, patches and stains in {chunks.Count} squares";
        }

        /// <summary>The film of rain over the city's streets and sidewalks (B2504, CityLife/WetStreet): flat strips just over the paving, one
        /// mesh per 222 m square, off until it rains. uv.x is 1 at the curb, where the puddles gather, and uv.y 1 on a sidewalk.</summary>
        static void WetStreets(CityLife cl, Transform root)
        {
            var shader = Shader.Find("CityLife/WetStreet");
            var noise = AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/CityLife/Art/Steam_Noise.png");
            if (shader == null || !shader.isSupported || noise == null) { Debug.LogWarning("[CityLife] wet streets FAIL: CityLife/WetStreet or Steam_Noise.png missing"); return; }
            var mat = new Material(shader) { name = "City_Wet" };
            mat.SetTexture("_Noise", noise);
            var chunks = new Dictionary<Vector2Int, (List<Vector3> v, List<Vector2> uv, List<int> t)>();
            const float Curb = 6.98f, Gutter = 5.3f, Out = 12.4f, Lift = 0.022f;
            int walks = 0, bare = 0;
            void Quad(Vector3 a, Vector3 b, Vector3 c, Vector3 d, float y, Vector2 ab, Vector2 cd)      // a to b along the street, d to c beside it
            {
                Vector3 m = (a + b + c + d) * 0.25f;
                var key = new Vector2Int(Mathf.FloorToInt((m.x - cl.center.x) / 222f), Mathf.FloorToInt((m.z - cl.center.y) / 222f));
                if (!chunks.TryGetValue(key, out var k)) chunks[key] = k = (new List<Vector3>(), new List<Vector2>(), new List<int>());
                int i = k.v.Count;
                foreach (var p in new[] { a, b, c, d }) k.v.Add(new Vector3(p.x, y + Lift, p.z));
                k.uv.AddRange(new[] { ab, ab, cd, cd });
                k.t.AddRange(new[] { i, i + 1, i + 2, i, i + 2, i + 3 });
            }
            // A piece of sidewalk, only where there is paving at the sidewalk's height under all of it.
            void Walk_(Vector3 a, Vector3 b, Vector3 c, Vector3 d)
            {
                bool paved = true;
                Vector3 m = (a + b + c + d) * 0.25f;
                foreach (var p in new[] { a, b, c, d })
                {
                    Vector3 q = Vector3.Lerp(p, m, 0.08f);
                    // the ground itself, not the furniture on it
                    bool found = false;
                    foreach (var hit in Physics.RaycastAll(new Vector3(q.x, cl.walkY + 3f, q.z), Vector3.down, 4f, ~(1 << 2), QueryTriggerInteraction.Ignore))
                        found |= Mathf.Abs(hit.point.y - cl.walkY) < 0.03f;
                    paved &= found;
                }
                if (!paved) { bare++; return; }
                walks++;
                Quad(a, b, c, d, cl.walkY, new Vector2(0f, 1f), new Vector2(0f, 1f));
            }
            Physics.SyncTransforms();
            Vector2 dry = Vector2.zero, low = new Vector2(1f, 0f);
            for (int s = 0; s < cl.segA.Length; s++)
            {
                Vector3 pa = cl.NodePos(cl.segA[s]), pb = cl.NodePos(cl.segB[s]), d = CityLife.Flat(pb - pa).normalized, r = new Vector3(d.z, 0f, -d.x);
                Vector3 a = pa + d * Curb, b = pb - d * Curb;
                if (Vector3.Dot(b - a, d) < 1f) continue;
                Quad(a - r * Gutter, b - r * Gutter, b + r * Gutter, a + r * Gutter, cl.roadY, dry, dry);
                float len = CityLife.Flat(b - a).magnitude;
                int n = Mathf.Max(1, Mathf.RoundToInt(len / 10f));
                foreach (float side in new[] { -1f, 1f })
                {
                    Vector3 o = r * side;
                    Quad(a + o * Gutter, b + o * Gutter, b + o * Curb, a + o * Curb, cl.roadY, dry, low);
                    for (int k = 0; k < n; k++)
                    {
                        Vector3 p0 = Vector3.Lerp(a, b, k / (float)n), p1 = Vector3.Lerp(a, b, (k + 1f) / n);
                        // the corner squares belong to both streets: each takes its own half of them
                        Walk_(p0 + o * (Curb + 0.16f), p1 + o * (Curb + 0.16f), p1 + o * Out - d * (k == n - 1 ? Out - Curb : 0f), p0 + o * Out + d * (k == 0 ? Out - Curb : 0f));
                    }
                }
            }
            for (int q = 0; q < cl.nodes.Length; q++)
            {
                Vector3 c = cl.NodePos(q), x = Vector3.right * Curb, z = Vector3.forward * Curb;
                Quad(c - x - z, c + x - z, c + x + z, c - x + z, cl.roadY, dry, dry);
            }
            var holder = new GameObject("Wet streets").transform;
            holder.SetParent(root, false);
            holder.position = Vector3.zero;
            foreach (var kv in chunks)
            {
                var mesh = new Mesh { name = $"City_Wet_{kv.Key.x}_{kv.Key.y}" };
                mesh.SetVertices(kv.Value.v); mesh.SetUVs(0, kv.Value.uv); mesh.SetTriangles(kv.Value.t, 0);
                mesh.RecalculateBounds();
                var go = new GameObject(mesh.name) { layer = 2 };
                go.transform.SetParent(holder, false);
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                var mr = go.AddComponent<MeshRenderer>();
                mr.sharedMaterial = mat;
                mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                mr.receiveShadows = false;
            }
            cl.wetStreets = holder.gameObject;
            holder.gameObject.SetActive(false);
            Debug.Log($"[CityLife] wet streets: {cl.segA.Length} streets, {walks} pieces of sidewalk ({bare} without paving) in {chunks.Count} squares{(walks < bare ? " (FAIL: most sidewalks should be found)" : "")}");
        }

        /// <summary>Imports a wear picture again if it was last imported under older rules (B2154). In build 3757 the sidewalk's did
        /// not repeat along the street, so one gum spot in its last row ran down every curb as a black line.</summary>
        static void FreshWear(string path)
        {
            if (AssetImporter.GetAtPath(path) is TextureImporter ti && (ti.wrapModeV != TextureWrapMode.Repeat || ti.sRGBTexture))
                AssetDatabase.ImportAsset(path, ImportAssetOptions.ForceUpdate);
        }

        /// <summary>Wear on the sidewalks and the soft shade where furniture meets them (B2103): gum, drips, spills, grime along
        /// the curb and a paler trodden line on a 5 m strip of every sidewalk, and a dark patch under each hydrant, can, box,
        /// bench, planter, rack, cafe table and chair, which met the paving with no shade at all in a street's shadow. Drawn
        /// by World/StreetWear, which only darkens or lightens what is under it, from Art/Sidewalk_Wear.png
        /// (Tools/city/make_sidewalk_wear.py). One mesh per 222 m square, so the squares behind the camera are not drawn.</summary>
        static string SidewalkWear(CityLife cl, Transform root, Prop[] props)
        {
            const string path = "Assets/CityLife/Art/Sidewalk_Wear.png";         // its import settings are in CityArtImportRules
            FreshWear(path);
            var tex = AssetDatabase.LoadAssetAtPath<Texture2D>(path);
            var shader = Shader.Find("World/StreetWear");
            if (tex == null || shader == null) { Debug.LogWarning("[CityLife] sidewalk wear FAIL: Sidewalk_Wear.png or World/StreetWear missing"); return "none"; }
            var mat = new Material(shader) { name = "City_SidewalkWear" };
            mat.SetTexture("_BaseMap", tex);
            wearMat = mat;

            var chunks = new Dictionary<Vector2Int, (List<Vector3> v, List<Vector2> uv, List<Color32> c, List<int> t)>();
            // Four corners in order round the quad, either way: it is turned to face up.
            void Quad(Vector3[] p, Vector2[] uv, byte[] show)
            {
                Vector3 m = (p[0] + p[2]) * 0.5f;
                var key = new Vector2Int(Mathf.FloorToInt((m.x - cl.center.x) / 222f), Mathf.FloorToInt((m.z - cl.center.y) / 222f));
                if (!chunks.TryGetValue(key, out var k)) chunks[key] = k = (new List<Vector3>(), new List<Vector2>(), new List<Color32>(), new List<int>());
                int at = k.v.Count;
                for (int q = 0; q < 4; q++) { k.v.Add(p[q]); k.uv.Add(uv[q]); k.c.Add(new Color32(122, 128, 135, show[q])); }     // street dirt is a little warm
                bool up = Vector3.Cross(p[1] - p[0], p[2] - p[0]).y > 0f;
                k.t.AddRange(up ? new[] { at, at + 1, at + 2, at, at + 2, at + 3 } : new[] { at, at + 2, at + 1, at, at + 3, at + 2 });
            }
            var hits = new RaycastHit[32];
            bool Paved(Vector3 p)
            {
                p.y = cl.walkY + 1.5f;
                int got = Physics.RaycastNonAlloc(p, Vector3.down, hits, 2f, ~(1 << 2), QueryTriggerInteraction.Ignore);
                for (int q = 0; q < got; q++) if (Mathf.Abs(hits[q].point.y - cl.walkY) < 0.08f) return true;
                return false;
            }

            const float curb = RoadHalf + 0.04f, wide = 5f, step = 5f;
            var rnd = new System.Random(2103);
            int pieces = 0, bare = 0;
            for (int s = 0; s < cl.segA.Length; s++)
                for (int side = -1; side <= 1; side += 2)
                {
                    Vector3 pa = cl.NodePos(cl.segA[s]), pb = cl.NodePos(cl.segB[s]);
                    Vector3 d = CityLife.Flat(pb - pa).normalized, r = new Vector3(d.z, 0f, -d.x) * side;
                    float from = 10.3f, to = CityLife.Flat(pb - pa).magnitude - 10.3f, v0 = (float)rnd.NextDouble();
                    if (to - from < 12f) continue;
                    int n = Mathf.CeilToInt((to - from) / step);
                    // A park's sidewalk is 3 m wide (B2245): the wear keeps its size and stops at the lawn's edge.
                    float across = Beside(cl, s, r) == Walk.Narrow ? 2.9f : wide, u1 = Mathf.Lerp(0.001f, 0.495f, across / wide);
                    Vector3 At(float along, float outAt) { var p = pa + d * along + r * outAt; p.y = cl.walkY + 0.018f; return p; }          // over the curb stones, which stand 1 cm proud
                    // It fades in past the corner's curb ramps, which it would lie across like a lid (B2172).
                    byte Show(float along) => (byte)(255f * Mathf.Clamp01(Mathf.Min(along - from, to - along) / wide));
                    for (int k = 0; k < n; k++)
                    {
                        float a = Mathf.Lerp(from, to, k / (float)n), b = Mathf.Lerp(from, to, (k + 1) / (float)n), m = (a + b) * 0.5f;
                        if (!Paved(At(m, curb + 0.6f)) || !Paved(At(m, curb + Mathf.Min(3.2f, across - 0.3f)))) { bare++; continue; }
                        float va = v0 + a / 16f, vb = v0 + b / 16f;
                        Quad(new[] { At(a, curb), At(a, curb + across), At(b, curb + across), At(b, curb) },
                             new[] { new Vector2(0.001f, va), new Vector2(u1, va), new Vector2(u1, vb), new Vector2(0.001f, vb) },
                             new[] { Show(a), Show(a), Show(b), Show(b) });
                        pieces++;
                    }
                }

            // The shade at a thing's foot: which patch (0 solid, 1 on legs at its two ends, 2 a round foot), its middle in
            // the thing's own space, and half its width and depth.
            int feet = 0;
            void Foot(Vector3 at, Quaternion rot, int cell, float cx, float cz, float hx, float hz, byte show = 255)
            {
                Vector3 P(float x, float z) { var p = at + rot * new Vector3(cx + x, 0f, cz + z); p.y = cl.walkY + 0.0195f; return p; }
                float y0 = cell * 0.25f + 0.002f, y1 = y0 + 0.246f;
                Quad(new[] { P(-hx, -hz), P(hx, -hz), P(hx, hz), P(-hx, hz) },
                     new[] { new Vector2(0.505f, y0), new Vector2(0.999f, y0), new Vector2(0.999f, y1), new Vector2(0.505f, y1) },
                     new[] { show, show, show, show });
                feet++;
            }
            foreach (var (kind, at, rot) in propFeet)
            {
                if (Mathf.Abs(at.y - cl.walkY) > 0.05f) continue;
                switch (kind)
                {
                    case "Prop_Hydrant": Foot(at, rot, 0, 0f, 0f, 0.33f, 0.33f); break;
                    case "Prop_Bin": Foot(at, rot, 0, 0f, 0f, 0.56f, 0.56f); break;
                    case "Trash": Foot(at, rot, 0, 0f, 0.05f, 1.0f, 0.62f); break;
                    case "Cabinet": Foot(at, rot, 0, 0f, 0f, 0.74f, 0.52f); break;
                    case "Prop_Mailbox": Foot(at, rot, 0, 0f, 0f, 0.5f, 0.5f); break;
                    case "Prop_News": Foot(at, rot, 0, 0f, 0f, 0.42f, 0.4f); break;
                    case "Prop_Bench": Foot(at, rot, 1, 0f, 0.02f, 1.02f, 0.5f); break;
                    case "Prop_Planter": Foot(at, rot, 0, 0f, 0f, 0.86f, 0.86f); break;
                    case "Prop_Table": Foot(at, rot, 2, 0f, 0f, 0.62f, 0.62f); break;
                    case "Prop_Chair": Foot(at, rot, 1, 0f, 0f, 0.27f, 0.32f); break;
                    case "Prop_Board": Foot(at, rot, 0, 0f, 0f, 0.42f, 0.34f); break;
                    case "Shelter":                                 // the back glass, the bench, the posts and the sign pole (ShelterSolids)
                        Foot(at, rot, 0, 0f, -0.71f, 2.3f, 0.34f);
                        Foot(at, rot, 1, 0f, -0.45f, 1.55f, 0.42f);
                        foreach (float px in new[] { -1.95f, 1.95f }) { Foot(at, rot, 2, px, 0.65f, 0.24f, 0.24f); Foot(at, rot, 2, px, -0.71f, 0.24f, 0.24f); }
                        Foot(at, rot, 2, 2.5f, 1f, 0.24f, 0.24f);
                        break;
                    case "Bike":                                    // where the tires touch, and hardly any between them: it was one dark bar (B2398)
                        Foot(at, rot, 0, 0.03f, 0f, 0.95f, 0.34f, 56);
                        Foot(at, rot, 2, -0.5f, 0f, 0.26f, 0.09f); Foot(at, rot, 2, 0.56f, 0f, 0.26f, 0.09f);
                        break;
                    case "Prop_Rack":
                        foreach (float hx in new[] { -0.8f, 0f, 0.8f })
                            foreach (float foot in new[] { -0.3f, 0.3f }) Foot(at, rot, 2, hx + foot, 0f, 0.2f, 0.2f);
                        break;
                }
            }

            // Dirt along the foot of the plain city buildings' walls (B2174): they met the paving in one clean sharp line, like
            // blocks set down on it. Pieces of one picture, 6.8 m long, joined at the corners, left out where there is no paving.
            int walls = 0;
            const float Bay = 3.4f, Reach = 0.9f;
            foreach (var p in props)
            {
                if (p.m == null || !ShopBays.TryGetValue(p.m, out var bays)) continue;
                for (int side = 0; side < 4; side++)
                {
                    bool ends = side > 1;
                    int n = (ends ? bays.y : bays.x) / 2;
                    float half = (ends ? bays.y : bays.x) * Bay * 0.5f, face = (ends ? bays.x : bays.y) * Bay * 0.5f;
                    var rot = Quaternion.Euler(0f, p.r + (ends ? 90f : 0f) + (side % 2 == 0 ? 0f : 180f), 0f);
                    Vector3 o = rot * Vector3.forward, a = rot * Vector3.right, mid = new Vector3(p.x, cl.walkY + 0.019f, p.z);
                    for (int w = 0; w < n; w++)
                    {
                        float start = -half + w * 2f * Bay;
                        if (!Paved(mid + o * (face + 0.8f) + a * (start + Bay))) continue;
                        // Half a pier, the wall under the shop window, which stands 25 cm back from the piers (_shopfronts in
                        // build_town_art.py), and the next half pier. Each starts 3 cm in under its wall.
                        void Strip(float from, float to, float inner, float turnFrom, float turnTo)
                        {
                            float v0 = 0.7515f + 0.247f * (from - start) / (2f * Bay), v1 = 0.7515f + 0.247f * (to - start) / (2f * Bay);
                            Vector3 near = mid + o * (face + inner), far = near + o * Reach;
                            Quad(new[] { near + a * (from - turnFrom), far + a * (from - turnFrom * (1f + Reach / 0.22f)), far + a * (to + turnTo * (1f + Reach / 0.22f)), near + a * (to + turnTo) },
                                 new[] { new Vector2(0.502f, v0), new Vector2(0.998f, v0), new Vector2(0.998f, v1), new Vector2(0.502f, v1) },
                                 new byte[] { 255, 255, 255, 255 });
                        }
                        Strip(start, start + Bay * 0.25f, 0.22f, w == 0 ? 0.22f : 0f, 0f);                     // the corners are mitered
                        Strip(start + Bay * 0.25f, start + Bay * 1.75f, -0.03f, 0f, 0f);
                        Strip(start + Bay * 1.75f, start + Bay * 2f, 0.22f, 0f, w == n - 1 ? 0.22f : 0f);
                        walls++;
                    }
                }
            }
            if (walls == 0) Debug.LogWarning("[CityLife] sidewalk wear FAIL: no building's wall foot found");

            // Squares of sidewalk poured at another time (B2253): about one in eleven, a shade paler or darker than the rest.
            // The paving's picture repeats every 4 m, so they can't be in it. Its squares are 4/3 m, laid from the middle of each
            // block (c_pave in city_block, build_town_art.py); the two whole rows are 25.33 and 26.67 m out.
            int squares = 0;
            const float Square = 4f / 3f;
            var pour = new System.Random(2253);
            foreach (var p in props)
            {
                if (p.m != "CityBlock") continue;
                for (int side = 0; side < 4; side++)
                {
                    var rot = Quaternion.Euler(0f, p.r + side * 90f, 0f);
                    Vector3 o = rot * Vector3.forward, a = rot * Vector3.right, mid = new Vector3(p.x, cl.walkY + 0.0175f, p.z);
                    for (int row = 19; row <= 20; row++)
                        for (int k = -17; k <= 17; k++)
                        {
                            bool here = pour.NextDouble() < 0.09, pale = pour.NextDouble() < 0.6;
                            float much = (float)pour.NextDouble();
                            if (!here) continue;
                            Vector3 at = mid + o * (row * Square) + a * (k * Square);
                            if (!Paved(at)) continue;
                            const float h = Square * 0.5f - 0.006f;                                 // inside its joints
                            Vector2 uv = pale ? new Vector2(0.5f, 0.5f) : new Vector2(0.752f, 0.125f);
                            byte show = (byte)(255f * (pale ? Mathf.Lerp(0.35f, 0.8f, much) : Mathf.Lerp(0.09f, 0.22f, much)));
                            Quad(new[] { at - o * h - a * h, at + o * h - a * h, at + o * h + a * h, at - o * h + a * h },
                                 new[] { uv, uv, uv, uv }, new[] { show, show, show, show });
                            squares++;
                        }
                }
            }
            if (squares == 0) Debug.LogWarning("[CityLife] sidewalk wear FAIL: no square of paving found");

            var holder = new GameObject("Sidewalk wear").transform;
            holder.SetParent(root, false);
            holder.position = Vector3.zero;
            int tris = 0;
            foreach (var kv in chunks)
            {
                var mesh = new Mesh { name = $"City_SidewalkWear_{kv.Key.x}_{kv.Key.y}", indexFormat = UnityEngine.Rendering.IndexFormat.UInt32 };
                mesh.SetVertices(kv.Value.v); mesh.SetUVs(0, kv.Value.uv); mesh.SetColors(kv.Value.c); mesh.SetTriangles(kv.Value.t, 0);
                mesh.RecalculateBounds();
                tris += kv.Value.t.Count / 3;
                var go = new GameObject(mesh.name);
                go.transform.SetParent(holder, false);
                go.layer = 2;
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                var mr = go.AddComponent<MeshRenderer>();
                mr.sharedMaterial = mat;
                mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                mr.receiveShadows = false;
            }
            return $"{pieces} pieces of sidewalk ({bare} left out, no paving there), shade under {feet} feet, dirt along {walls} pieces of wall foot, {squares} squares poured later, {chunks.Count} meshes, {tris} triangles";
        }

        /// <summary>The grime strips' texture, tiling along v: a wheel path (u 0 to 0.25: a faint dark band, soft both
        /// sides), a gutter band (0.25 to 0.5: darkest at the curb side, with blotches of dirt and wet-looking streaks) and
        /// a cast-iron drain grate with its frame (0.5 to 1, once along v, a clear dark border a tenth of the cell wide
        /// round it so it does not bleed into its neighbors). Written once as Generated/Street_Grime2.png.</summary>
        static Texture2D GrimeAtlas()
        {
            // How much of the ground each spot hides was set by eye in display values, and the game blends true (linear) light:
            // a wheel path meant to take a fifth off the asphalt took a tenth, and the streets looked one even gray (B2335).
            float Cover(float a) => 1f - Mathf.Pow(1f - Mathf.Clamp01(a), 2.2f);
            const string dir = "Assets/CityLife/Generated", path = dir + "/Street_Grime3.png";
            if (!File.Exists(path))
            {
                Directory.CreateDirectory(dir);
                const int W = 512, H = 512;
                var tex = new Texture2D(W, H, TextureFormat.RGBA32, false);
                var px = new Color[W * H];
                for (int y = 0; y < H; y++)
                    for (int x = 0; x < W; x++)
                    {
                        float vv = (y + 0.5f) / H, nz = Mathf.PerlinNoise(x * 0.05f, y * 0.03f), fine = Mathf.PerlinNoise(x * 0.3f + 7f, y * 0.3f);
                        Color c;
                        if (x >= W / 4 && x < W / 2)
                        {
                            float u = (x - W / 4 + 0.5f) / (W / 4f);                           // 0 street side, 1 curb side
                            float a = Mathf.SmoothStep(0f, 1f, u) * (0.45f + 0.35f * nz) * (0.8f + 0.4f * fine);
                            float k = 0.05f + 0.04f * nz;
                            c = new Color(k * 1.05f, k, k * 0.9f, Cover(a));
                        }
                        else if (x < W / 4)
                        {
                            float u = (x + 0.5f) / (W / 4f);
                            float a = Mathf.Sin(u * Mathf.PI); a *= a;
                            a *= 0.11f + 0.11f * nz;                     // wide and soft: no two cars run in the same track
                            c = new Color(0.04f, 0.04f, 0.045f, Cover(a));
                        }
                        else
                        {
                            float u = (x - W / 2 + 0.5f) / (W / 2f) * 2f - 1f, w = vv * 2f - 1f;      // -1 to 1 across and along
                            bool frame = Mathf.Abs(u) > 0.74f || Mathf.Abs(w) > 0.79f;
                            bool bar = Mathf.Repeat((w / 0.9f + 1f) * 7f, 1f) < 0.55f;
                            float g = frame ? 0.16f + 0.05f * fine : bar ? 0.12f + 0.05f * fine : 0.015f;
                            if (!frame && !bar) c = new Color(0.01f, 0.01f, 0.01f, 0.96f);
                            else c = Color.Lerp(new Color(g, g * 0.97f, g * 0.94f, 1f), new Color(0.28f, 0.15f, 0.08f, 1f), 0.25f * nz);
                            if (Mathf.Abs(u) > 0.9f || Mathf.Abs(w) > 0.9f) c = new Color(0.03f, 0.03f, 0.03f, 0f);
                        }
                        px[y * W + x] = c;
                    }
                tex.SetPixels(px); tex.Apply();
                File.WriteAllBytes(path, tex.EncodeToPNG());
                UnityEngine.Object.DestroyImmediate(tex);
                AssetDatabase.ImportAsset(path);
                if (AssetImporter.GetAtPath(path) is TextureImporter ti)
                {
                    ti.wrapModeU = TextureWrapMode.Clamp; ti.wrapModeV = TextureWrapMode.Repeat;
                    ti.alphaIsTransparency = true;
                    ti.SaveAndReimport();
                }
            }
            return AssetDatabase.LoadAssetAtPath<Texture2D>(path);
        }

        /// <summary>Four cells, each with its shape in the alpha: a round cast-iron manhole cover with its rim and grip
        /// pattern (bottom left), a square steel hatch with diamond plate (bottom right), an oil stain for the asphalt (top
        /// left) and a grimy stain for the paving (top right). Written once as a PNG in Generated.</summary>
        static Texture2D DetailAtlas()
        {
            const string dir = "Assets/CityLife/Generated", path = dir + "/Street_Details.png";
            if (!File.Exists(path))
            {
                Directory.CreateDirectory(dir);
                const int N = 512, C = N / 2;
                var tex = new Texture2D(N, N, TextureFormat.RGBA32, false);
                var px = new Color[N * N];
                for (int y = 0; y < N; y++)
                    for (int x = 0; x < N; x++)
                    {
                        int cell = (x / C) + 2 * (y / C);
                        float u = (x % C + 0.5f) / C * 2f - 1f, w = (y % C + 0.5f) / C * 2f - 1f;     // -1 to 1 in the cell
                        float rr = Mathf.Sqrt(u * u + w * w), nz = Mathf.PerlinNoise(x * 0.06f, y * 0.06f), fine = Mathf.PerlinNoise(x * 0.4f, y * 0.4f);
                        Color c = Color.clear;
                        if (cell == 0 && rr < 0.92f)
                        {
                            // Iron, darker in the grip pattern's grooves, a raised rim, rust at the edge.
                            float rings = Mathf.Abs(Mathf.Sin(rr * 38f)) > 0.82f ? 0.6f : 1f;
                            float grid = (Mathf.Abs(Mathf.Sin(u * 30f)) > 0.9f || Mathf.Abs(Mathf.Sin(w * 30f)) > 0.9f) && rr < 0.62f ? 0.65f : 1f;
                            float rim = rr > 0.82f ? 1.25f : 1f;
                            float g = (0.14f + 0.06f * nz) * rings * grid * rim;
                            c = new Color(g * 1.05f, g, g * 0.95f, 1f);
                            if (rr > 0.76f) c = Color.Lerp(c, new Color(0.3f, 0.17f, 0.1f, 1f), 0.35f * fine);
                        }
                        else if (cell == 1 && Mathf.Abs(u) < 0.9f && Mathf.Abs(w) < 0.9f)
                        {
                            // Steel diamond plate in a frame, dulled and dirty.
                            float a1 = Mathf.Repeat((u + w) * 9f, 1f), a2 = Mathf.Repeat((u - w) * 9f, 1f);
                            bool bump = Mathf.Abs(a1 - 0.5f) < 0.12f && Mathf.Abs(a2 - 0.5f) < 0.35f || Mathf.Abs(a2 - 0.5f) < 0.12f && Mathf.Abs(a1 - 0.5f) < 0.35f;
                            bool frame = Mathf.Abs(u) > 0.8f || Mathf.Abs(w) > 0.8f;
                            float g = (frame ? 0.24f : bump ? 0.36f : 0.28f) * (0.85f + 0.3f * nz);
                            c = new Color(g, g * 1.01f, g * 1.03f, 1f);
                        }
                        else if (cell >= 2)
                        {
                            // A stain: an uneven blot, its edge given by noise, no more than a shade darker than the ground.
                            float edge = rr + 0.45f * (nz - 0.5f) + 0.15f * (fine - 0.5f);
                            if (edge < 0.7f)
                            {
                                float k = cell == 2 ? 0.07f + 0.03f * nz : 0.2f + 0.05f * nz;        // darker than the asphalt and the paving under them
                                c = cell == 2 ? new Color(k, k, k * 1.05f, 1f) : new Color(k * 1.05f, k, k * 0.92f, 1f);
                            }
                        }
                        px[y * N + x] = c;
                    }
                tex.SetPixels(px); tex.Apply();
                File.WriteAllBytes(path, tex.EncodeToPNG());
                UnityEngine.Object.DestroyImmediate(tex);
                AssetDatabase.ImportAsset(path);
                if (AssetImporter.GetAtPath(path) is TextureImporter ti)
                {
                    ti.wrapMode = TextureWrapMode.Clamp;
                    ti.alphaIsTransparency = true;
                    ti.mipmapEnabled = true;
                    ti.SaveAndReimport();
                }
            }
            return AssetDatabase.LoadAssetAtPath<Texture2D>(path);
        }

        static MeshFilter[] streetParts;
        static Material streetMat;
        static Material wearMat;
        static readonly List<(string kind, Vector3 at, Quaternion rot)> propFeet = new List<(string, Vector3, Quaternion)>();   // for SidewalkWear

        static MeshFilter[] curbParts;
        static Material curbMat, curbLeaf;
        static Material[] curbPaint;

        /// <summary>The colors of the bicycles in the racks and in the streets. Named enamel, not paint: the bright look draws a
        /// material with "paint" in its name as a horse's coat.</summary>
        internal static Material[] BikeColors()
        {
            var lit = Shader.Find("Universal Render Pipeline/Lit");
            if (lit == null || (curbPaint != null && curbPaint.Length > 0 && curbPaint[0] != null)) return curbPaint;
            return curbPaint = new[] { new Color(0.15f, 0.34f, 0.39f), new Color(0.55f, 0.17f, 0.15f), new Color(0.74f, 0.71f, 0.63f), new Color(0.13f, 0.14f, 0.15f), new Color(0.72f, 0.33f, 0.10f), new Color(0.30f, 0.45f, 0.24f) }.Select((c, i) =>
            {
                var m = new Material(lit) { name = "Curb_Enamel_" + i };
                m.SetColor("_BaseColor", c);
                m.SetFloat("_Smoothness", 0.66f);
                return m;
            }).ToArray();
        }

        /// <summary>The planter, bike rack and bicycle of Curb_Kit.fbx (B2120, Tools/city/build_curb_kit.py) under a prop, with a light far
        /// copy. False when the kit has no such part: the older model is used then.</summary>
        static bool CurbKit(string kind, Transform at, int paint, int side = 0)
        {
            if (curbParts == null)
            {
                const string art = "Assets/CityLife/Art/";
                var model = AssetDatabase.LoadAssetAtPath<GameObject>(art + "Curb_Kit.fbx");
                var col = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "Curb_Kit_col.jpg");
                var leaf = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "Garden_Leaf.png");
                var lit = Shader.Find("Universal Render Pipeline/Lit");
                curbParts = model != null && col != null && leaf != null && lit != null ? model.GetComponentsInChildren<MeshFilter>(true) : new MeshFilter[0];
                if (curbParts.Length == 0) Debug.LogWarning("[CityLife] planters and bicycles FAIL: Curb_Kit files missing");
                else
                {
                    curbMat = new Material(lit) { name = "Curb_Kit" };
                    curbMat.SetTexture("_BaseMap", col);
                    curbMat.SetFloat("_Smoothness", 0.28f);
                    curbLeaf = new Material(lit) { name = "Garden_Leaves_Curb" };                // boxwood and flowers, which Rider.Seasons turns with the city gardens (B2233)
                    curbLeaf.SetTexture("_BaseMap", leaf);
                    curbLeaf.SetFloat("_Smoothness", 0.2f);
                    curbLeaf.SetFloat("_Cull", 0f);                                  // a sprig is one sheet, seen from both sides
                    curbLeaf.doubleSidedGI = true;
                    curbLeaf.SetFloat("_AlphaClip", 1f);
                    curbLeaf.SetFloat("_Cutoff", 0.4f);
                    curbLeaf.EnableKeyword("_ALPHATEST_ON");
                    curbLeaf.SetOverrideTag("RenderType", "TransparentCutout");
                    curbLeaf.renderQueue = (int)UnityEngine.Rendering.RenderQueue.AlphaTest;
                    BikeColors();
                }
            }
            Renderer Part(string name, bool shadow, params Material[] mats)
            {
                var part = curbParts.FirstOrDefault(f => f != null && f.name == name);
                if (part == null) return null;
                var go = UnityEngine.Object.Instantiate(part.gameObject, at);
                go.name = name;
                go.transform.localPosition = Vector3.zero;
                var mr = go.GetComponent<MeshRenderer>();
                mr.sharedMaterials = mats;
                mr.shadowCastingMode = shadow ? UnityEngine.Rendering.ShadowCastingMode.On : UnityEngine.Rendering.ShadowCastingMode.Off;
                return mr;
            }
            if (curbParts.Length == 0) return false;
            LOD[] steps;
            if (kind == "Prop_Planter")                                                // near to about 18 m, gone past about 77 m
                steps = new[] { new LOD(0.05f, new[] { Part("Curb_Planter", true, curbMat), Part("Curb_Planter_Leaves", true, curbLeaf) }),
                                new LOD(0.012f, new[] { Part("Curb_Planter_Far", false, curbMat), Part("Curb_Planter_Far_Leaves", false, curbLeaf) }) };
            else if (kind == "Bike" || kind == "Trail")
            {
                // A cable lock holds it to the hoop's post beside its rear wheel (B2457): side is where the hoop stands.
                var tie = side != 0 ? Part("Curb_Lock", false, curbMat) : null;
                if (tie != null)
                {
                    tie.transform.localPosition = new Vector3(-0.2925f, 0f, side * 0.08f);
                    tie.transform.localRotation = Quaternion.Euler(0f, side > 0 ? 0f : 180f, 0f) * tie.transform.localRotation;
                }
                else if (side != 0) Debug.LogWarning("[CityLife] bicycle locks FAIL: no Curb_Lock in Curb_Kit.fbx");
                var near = Part("Curb_" + kind, true, curbMat, curbPaint[paint % curbPaint.Length]);
                steps = new[] { new LOD(0.10f, tie != null ? new[] { near, tie } : new[] { near }),
                                new LOD(0.022f, new[] { Part("Curb_" + kind + "_Far", false, curbMat, curbPaint[paint % curbPaint.Length]) }) };
            }
            else if (kind == "Prop_Rack")
                steps = new[] { new LOD(0.03f, new[] { Part("Curb_Rack", true, curbMat) }) };
            else return false;
            if (steps.Any(l => l.renderers.Any(r => r == null))) { Debug.LogWarning("[CityLife] planters and bicycles FAIL: a part of " + kind + " is missing in Curb_Kit.fbx"); }
            var group = at.gameObject.AddComponent<LODGroup>();
            group.fadeMode = LODFadeMode.None;
            group.SetLODs(steps);
            group.RecalculateBounds();
            return true;
        }

        /// <summary>One piece of street furniture from Street_Props.fbx, standing at c, solid.</summary>
        static Transform PlaceProp(string kind, float radius, float height, Vector3 c, Quaternion rot, Transform holder, string name)
        {
            var part = streetParts != null ? streetParts.FirstOrDefault(f => f != null && f.name == kind) : null;
            if (part == null || streetMat == null) return null;
            var at = new GameObject(name).transform;
            at.SetParent(holder, false);
            at.SetPositionAndRotation(c, rot);
            propFeet.Add((kind, c, rot));
            if (!CurbKit(kind, at, 0))
            {
            var go = UnityEngine.Object.Instantiate(part.gameObject, at);
            go.name = "Model";
            go.transform.localPosition = Vector3.zero;
            var mr = go.GetComponent<MeshRenderer>();
            mr.sharedMaterial = streetMat;
            // Gone past about 80 m, as the street trees are past theirs: 2,424 of them stood in every view of the city
            // with no distance limit, a draw and a shadow each (B1974, Android at 8 frames a second).
            var lod = at.gameObject.AddComponent<LODGroup>();
            lod.fadeMode = LODFadeMode.None;
            lod.SetLODs(new[] { new LOD(0.012f, new Renderer[] { mr }) });
            lod.RecalculateBounds();
            }
            var body = at.gameObject.AddComponent<CapsuleCollider>();
            body.radius = radius; body.height = Mathf.Max(height, 2f * radius); body.center = new Vector3(0f, body.height * 0.5f, 0f);
            return at;
        }

        // What stood on the city's Main Street and where, for StreetProps to put back in the city's own street furniture (B2238).
        static readonly List<(string kind, Vector3 at, float side)> mainSpots = new List<(string, Vector3, float)>();
        static readonly List<Vector3> mainGrates = new List<Vector3>();              // and its tree grates, for StreetTrees

        /// <summary>The city's Main Street (B2238), three blocks of shops side by side, still had the first furniture it was
        /// given (make_world.py B521): black box traffic lights, bare white crosswalks over the worn ones, blue drums,
        /// raised slabs for tree grates, and hydrants standing in the tree pits. Its lights, crosswalks, covers, drains and patches go, so
        /// that Signals, Crosswalks, StreetDetails and StreetGrime treat it as every other street; its hydrants, cans, planters
        /// and drums are noted for <see cref="StreetProps"/>; and a shop lamp 3 m from a corner's own lamp goes too. The street is
        /// known by the world's own crosswalks, which are only here.</summary>
        static string MainStreet(CityLife cl, Transform world)
        {
            mainSpots.Clear();
            mainGrates.Clear();
            var all = world.gameObject.scene.GetRootGameObjects().SelectMany(g => g.GetComponentsInChildren<Transform>(true))
                .Where(t => cl.InCity(t.position) && t.GetComponentInParent<CityLife>() == null).ToList();
            bool Is(Transform t, string kind) => t.name.Contains(kind) && (t.parent == null || !t.parent.name.Contains(kind));
            var bars = all.Where(t => Is(t, "Crosswalk")).Select(t => t.position).ToList();
            if (bars.Count == 0) { Debug.LogWarning("[CityLife] Main Street FAIL: none of the world's own crosswalks found in the city"); return "not found"; }
            float x0 = bars.Min(q => q.x) - 13f, x1 = bars.Max(q => q.x) + 13f, mid = (bars.Min(q => q.z) + bars.Max(q => q.z)) * 0.5f;
            if (bars.Max(q => q.z) - bars.Min(q => q.z) > 30f) { Debug.LogWarning("[CityLife] Main Street FAIL: the world's own crosswalks are on more than one street"); return "left as it was"; }
            var here = all.Where(t => t.position.x > x0 && t.position.x < x1 && Mathf.Abs(t.position.z - mid) < 14f).ToList();
            var gone = new List<GameObject>();
            foreach (var kind in new[] { "TrafficLight", "Crosswalk", "ManholeCover", "StormDrain", "AsphaltPatch" })
                gone.AddRange(here.Where(t => Is(t, kind)).Select(t => t.gameObject));
            int drums = 0;
            foreach (var (old, now) in new[] { ("FireHydrant", "Prop_Hydrant"), ("TrashCan", "Prop_Bin"), ("Planter", "Prop_Planter"), ("Barrel", "") })
                foreach (var t in here.Where(t => Is(t, old)))
                {
                    // the drums beside the lamps give way to mailboxes and newspaper boxes in turn
                    mainSpots.Add((now != "" ? now : drums++ % 2 == 0 ? "Prop_Mailbox" : "Prop_News", t.position, Mathf.Sign(t.position.z - mid)));
                    gone.Add(t.gameObject);
                }
            foreach (var t in here.Where(t => Is(t, "TreeGrate"))) { mainGrates.Add(t.position); gone.Add(t.gameObject); }
            // A lamp at the shops' line with a corner's lamp close by: one of the two is enough.
            var posts = here.Where(t => Is(t, "StreetLamp")).ToList();
            var twins = posts.Where(t => Mathf.Abs(t.position.z - mid) > 8.6f && posts.Any(q => q != t && Mathf.Abs(q.position.z - mid) <= 8.6f && CityLife.Flat(q.position - t.position).sqrMagnitude < 36f)).ToList();
            var lamps = UnityEngine.Object.FindFirstObjectByType<global::World.WorldLamps>(FindObjectsInactive.Include);
            if (lamps != null && lamps.lamps != null && twins.Count > 0)
            {
                var feet = twins.Select(t => t.position).ToList();
                var keep = Enumerable.Range(0, lamps.lamps.Length).Where(k => !feet.Any(f => CityLife.Flat(f - lamps.lamps[k]).sqrMagnitude < 1f)).ToArray();
                if (lamps.heads != null && lamps.heads.Length == lamps.lamps.Length) lamps.heads = keep.Select(k => lamps.heads[k]).ToArray();
                lamps.lamps = keep.Select(k => lamps.lamps[k]).ToArray();
                EditorUtility.SetDirty(lamps);
                gone.AddRange(twins.Select(t => t.gameObject));
            }
            foreach (var g in gone) if (g != null) UnityEngine.Object.DestroyImmediate(g);
            Physics.SyncTransforms();
            return $"{gone.Count} first pieces taken away, {twins.Count} of them lamps beside a corner's lamp; {mainSpots.Count} and {mainGrates.Count} tree grates to put back";
        }

        /// <summary>Puts the city's own furniture where Main Street's first pieces stood (B2238), moved along the sidewalk until
        /// it is clear of the trees, lamps and doors' people.</summary>
        static int MainStreetProps(CityLife cl, Transform holder, Vector3[] people)
        {
            var size = new Dictionary<string, (float r, float h)> { { "Prop_Hydrant", (0.17f, 0.7f) }, { "Prop_Bin", (0.32f, 0.94f) }, { "Prop_Mailbox", (0.3f, 1.35f) }, { "Prop_News", (0.26f, 1.28f) }, { "Prop_Planter", (0.52f, 1.1f) } };
            int made = 0;
            Physics.SyncTransforms();
            foreach (var (kind, was, side) in mainSpots)
            {
                var (rad, high) = size[kind];
                bool big = kind == "Prop_Planter";
                float half = big ? 0.75f : rad + 0.25f;
                var outward = new Vector3(0f, 0f, side);                       // from the street to the shops
                for (int k = 0; k < 11; k++)
                {
                    Vector3 c = was + Vector3.right * ((k + 1) / 2 * (k % 2 == 0 ? 0.8f : -0.8f));
                    c.y = cl.walkY;
                    var rot = Quaternion.LookRotation(kind == "Prop_Hydrant" ? -outward : outward, Vector3.up);
                    if (!Clear(c + Vector3.up * 1.1f, new Vector3(half, 1.0f, half), rot)) continue;
                    if (cl.busStops.Any(b => (b - new Vector2(c.x, c.z)).sqrMagnitude < 64f)) continue;
                    if (people.Any(q => CityLife.Flat(q - c).sqrMagnitude < 2.2f)) continue;
                    var put = PlaceProp(kind, rad, high, c, rot, holder, kind.Replace("Prop_", "Street") + "_Main_" + made);
                    if (put == null) break;
                    if (big)
                    {
                        UnityEngine.Object.DestroyImmediate(put.GetComponent<CapsuleCollider>());
                        var b = put.gameObject.AddComponent<BoxCollider>(); b.center = new Vector3(0f, 0.26f, 0f); b.size = new Vector3(1.02f, 0.52f, 1.02f);
                    }
                    Physics.SyncTransforms();
                    made++;
                    break;
                }
            }
            if (made < mainSpots.Count * 2 / 3) Debug.LogWarning($"[CityLife] Main Street FAIL: room for only {made} of {mainSpots.Count} pieces");
            Debug.Log($"[CityLife] Main Street downtown: {made} of {mainSpots.Count} hydrants, cans, planters, mailboxes and newspaper boxes put back");
            return made;
        }

        /// <summary>Painted crosswalks (B1986): white bars across every street where it meets a crossing, under the line the
        /// walkers cross on and ahead of where cars stop. One mesh for the whole city, 3 cm over the asphalt, a little worn
        /// (off-white, bars of slightly different lengths).</summary>
        static int Crosswalks(CityLife cl, Transform root)
        {
            var lit = Shader.Find("Universal Render Pipeline/Lit");
            if (lit == null || cl.segA.Length == 0) return 0;
            var v = new List<Vector3>(); var n = new List<Vector3>(); var uv = new List<Vector2>(); var t = new List<int>();
            var rnd = new System.Random(1987);
            int count = 0;
            // Tires wear the paint where the wheels run: about 0.8 m either side of each lane's middle (B1986).
            float[] wheels = { -CityLife.LaneOff - 0.8f, -CityLife.LaneOff + 0.8f, CityLife.LaneOff - 0.8f, CityLife.LaneOff + 0.8f };
            for (int s = 0; s < cl.segA.Length; s++)
                for (int end = 0; end < 2; end++)
                {
                    Vector3 pa = cl.NodePos(end == 0 ? cl.segA[s] : cl.segB[s]), pb = cl.NodePos(end == 0 ? cl.segB[s] : cl.segA[s]);
                    Vector3 d = CityLife.Flat(pb - pa).normalized, r = new Vector3(d.z, 0f, -d.x);
                    for (int k = -7; k <= 7; k++)
                    {
                        float shorter = (float)rnd.NextDouble() * 0.12f;
                        Vector3 c = pa + d * 8.1f + r * (k * 0.9f) + Vector3.up * 0.03f;
                        Vector3 hl = d * (1.5f - shorter), hw = r * 0.225f;
                        // How worn this bar is: most under the wheel paths, a little everywhere. Each of the texture's
                        // eight rows is one step more worn, and each bar takes a random stretch of its row.
                        float off = k * 0.9f, nearWheel = wheels.Min(w => Mathf.Abs(w - off));
                        float wear = Mathf.Clamp01(0.75f - nearWheel * 0.7f) + (float)rnd.NextDouble() * 0.3f;
                        float row = Mathf.Min(7, Mathf.FloorToInt(wear * 8f)), u0 = (float)rnd.NextDouble() * 0.5f;
                        float v0 = row / 8f + 0.004f, v1 = (row + 1f) / 8f - 0.004f;
                        int at = v.Count;
                        v.Add(c - hl - hw); v.Add(c - hl + hw); v.Add(c + hl + hw); v.Add(c + hl - hw);
                        uv.Add(new Vector2(u0, v0)); uv.Add(new Vector2(u0, v1)); uv.Add(new Vector2(u0 + 0.5f, v1)); uv.Add(new Vector2(u0 + 0.5f, v0));
                        for (int q = 0; q < 4; q++) n.Add(Vector3.up);
                        // Both windings, so the bars show whichever way the corners run.
                        t.AddRange(new[] { at, at + 1, at + 2, at, at + 2, at + 3, at, at + 2, at + 1, at, at + 3, at + 2 });
                    }
                    {
                        // The stop line (B2056): a wide bar across the lane coming in, just behind the crosswalk, where the
                        // cars' fronts stop on red. That lane is on the left of d (traffic comes in along -d).
                        Vector3 c = pa + d * 10.45f - r * 3.5f + Vector3.up * 0.03f;
                        Vector3 hl = d * 0.2f, hw = r * (3.15f - (float)rnd.NextDouble() * 0.1f);
                        float row = 1 + rnd.Next(3), u0 = (float)rnd.NextDouble() * 0.5f;
                        float v0 = row / 8f + 0.004f, v1 = (row + 1f) / 8f - 0.004f;
                        int at = v.Count;
                        v.Add(c - hl - hw); v.Add(c - hl + hw); v.Add(c + hl + hw); v.Add(c + hl - hw);
                        uv.Add(new Vector2(u0, v0)); uv.Add(new Vector2(u0 + 0.5f, v0)); uv.Add(new Vector2(u0 + 0.5f, v1)); uv.Add(new Vector2(u0, v1));
                        for (int q = 0; q < 4; q++) n.Add(Vector3.up);
                        t.AddRange(new[] { at, at + 1, at + 2, at, at + 2, at + 3, at, at + 2, at + 1, at, at + 3, at + 2 });
                    }
                    count++;
                }
            var mesh = new Mesh { name = "City_Crosswalks", indexFormat = UnityEngine.Rendering.IndexFormat.UInt32 };
            mesh.SetVertices(v); mesh.SetNormals(n); mesh.SetUVs(0, uv); mesh.SetTriangles(t, 0);
            mesh.RecalculateBounds();
            var go = new GameObject("Crosswalks");
            go.transform.SetParent(root, false);
            go.transform.position = Vector3.zero;
            go.AddComponent<MeshFilter>().sharedMesh = mesh;
            var mat = new Material(lit) { name = "City_Crosswalk_Paint" };
            var worn = WornPaint();
            if (worn != null) mat.SetTexture("_BaseMap", worn);
            mat.SetColor("_BaseColor", worn != null ? Color.white : new Color(0.56f, 0.56f, 0.53f));
            mat.SetFloat("_Smoothness", 0.12f);
            if (worn != null)
            {
                // blended over the asphalt, under the cracks and seams of the street and the shade of the cars
                mat.SetFloat("_Surface", 1f); mat.SetFloat("_Blend", 0f);
                mat.SetFloat("_SrcBlend", (float)UnityEngine.Rendering.BlendMode.SrcAlpha);
                mat.SetFloat("_DstBlend", (float)UnityEngine.Rendering.BlendMode.OneMinusSrcAlpha);
                mat.SetFloat("_ZWrite", 0f);
                mat.EnableKeyword("_SURFACE_TYPE_TRANSPARENT");
                mat.SetOverrideTag("RenderType", "Transparent");
                mat.renderQueue = (int)UnityEngine.Rendering.RenderQueue.Transparent - 60;
            }
            var mr = go.AddComponent<MeshRenderer>();
            mr.sharedMaterial = mat;
            mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            go.layer = 2;
            return count;
        }

        /// <summary>The longer side of everything drawn or solid under t, seen from above.</summary>
        static float Footprint(Transform t)
        {
            Bounds b = default; bool any = false;
            foreach (var c in t.GetComponentsInChildren<Collider>()) { if (!any) { b = c.bounds; any = true; } else b.Encapsulate(c.bounds); }
            foreach (var r in t.GetComponentsInChildren<Renderer>()) { if (!any) { b = r.bounds; any = true; } else b.Encapsulate(r.bounds); }
            return any ? Mathf.Max(b.size.x, b.size.z) : 1e6f;
        }

        /// <summary>The curb ramps at the crossings (B2172). The ramps are part of the city's ground blocks (_sidewalk_edge in
        /// Tools/world/build_town_art.py); this finds the ones that are there (a landmark's own paving covers some), notes
        /// them for the walkers' feet, lays a yellow raised-dot pad at the foot of each, one mesh for the city, and moves the
        /// old street name posts off them.</summary>
        static string CurbRamps(CityLife cl, Transform root, Transform world)
        {
            cl.ramps = new byte[cl.nodes.Length];
            var posts = world.gameObject.scene.GetRootGameObjects().SelectMany(g => g.GetComponentsInChildren<Transform>(true))
                .Where(q => (q.name.StartsWith("StreetSign") || q.name.StartsWith("StreetBlade")) && cl.InCity(q.position)).ToList();
            var v = new List<Vector3>(); var uv = new List<Vector2>(); var t = new List<int>();
            int found = 0, moved = 0, blocked = 0, under = 0;
            var padAt = new Dictionary<int, int>();                     // where each ramp's pad starts in the mesh
            float rise = cl.walkY - cl.roadY;
            for (int n = 0; n < cl.nodes.Length; n++)
            {
                Vector3 c = cl.NodePos(n);
                for (int k = 0; k < 8; k++)
                {
                    float sx = (k & 1) != 0 ? 1f : -1f, sz = (k & 2) != 0 ? 1f : -1f;
                    bool side = (k & 4) != 0;                                          // its slope runs along z, its width along x
                    Vector3 At(float along, float inward, float up) => c + (side ? new Vector3(sx * along, 0f, sz * (7f + inward)) : new Vector3(sx * (7f + inward), 0f, sz * along)) + Vector3.up * (rise * inward / 1.5f + up);
                    bool there = true;
                    foreach (float inward in new[] { 0.3f, 1.2f })
                    {
                        Vector3 probe = At(9.3f, inward, 0f);
                        there &= Physics.Raycast(probe + Vector3.up * 1.0f, Vector3.down, out RaycastHit hit, 1.4f, ~(1 << 2), QueryTriggerInteraction.Ignore) && Mathf.Abs(hit.point.y - probe.y) < 0.03f;
                    }
                    if (!there) continue;
                    cl.ramps[n] |= (byte)(1 << k);
                    found++;
                    // The pad: 1 m wide, 61 cm deep, 10 cm in from the street, 4 mm over the slope.
                    int i = v.Count;
                    padAt[n * 8 + k] = i;
                    v.Add(At(8.8f, 0.1f, 0.004f)); v.Add(At(9.8f, 0.1f, 0.004f)); v.Add(At(9.8f, 0.71f, 0.004f)); v.Add(At(8.8f, 0.71f, 0.004f));
                    uv.Add(new Vector2(0f, 0f)); uv.Add(new Vector2(1f, 0f)); uv.Add(new Vector2(1f, 1f)); uv.Add(new Vector2(0f, 1f));
                    bool up = Vector3.Cross(v[i + 1] - v[i], v[i + 2] - v[i]).y > 0f;
                    t.AddRange(up ? new[] { i, i + 1, i + 2, i, i + 2, i + 3 } : new[] { i, i + 2, i + 1, i, i + 3, i + 2 });
                    foreach (var post in posts)
                    {
                        if (CityLife.Ramp(post.position - c, out _, out _) != k) continue;
                        Vector3 away = side ? new Vector3(sx, 0f, 0f) : new Vector3(0f, 0f, sz);
                        post.position += away * (10.45f - Mathf.Abs(Vector3.Dot(post.position - c, away)));
                        moved++;
                    }
                }
            }
            Physics.SyncTransforms();
            // Nothing else may stand on one: whatever is solid over a ramp's middle is named in the log.
            for (int n = 0; n < cl.nodes.Length; n++)
                for (int k = 0; k < 8; k++)
                {
                    if ((cl.ramps[n] & (1 << k)) == 0) continue;
                    float sx = (k & 1) != 0 ? 1f : -1f, sz = (k & 2) != 0 ? 1f : -1f;
                    Vector3 mid = cl.NodePos(n) + ((k & 4) != 0 ? new Vector3(sx * 9.3f, 0f, sz * 7.75f) : new Vector3(sx * 7.75f, 0f, sz * 9.3f)) + Vector3.up * (rise + 0.6f);
                    if (Clear(mid, new Vector3(0.45f, 0.45f, 0.45f), Quaternion.identity)) continue;
                    // A small thing (a post, a sign, a bin) steps off it, away from the crossing (B2198).
                    Vector3 off = (k & 4) != 0 ? new Vector3(sx, 0f, 0f) : new Vector3(0f, 0f, sz);
                    string what = "";
                    foreach (var h in Physics.OverlapBox(mid, new Vector3(0.45f, 0.45f, 0.45f), Quaternion.identity, ~(1 << 2), QueryTriggerInteraction.Ignore))
                    {
                        if (h is TerrainCollider || h.GetComponentInParent<Animator>() != null) continue;
                        what += (what == "" ? "" : ", ") + h.transform.root.name + "/" + h.name;
                        Transform thing = h.transform;
                        while (thing.parent != null && Footprint(thing.parent) < 2f) thing = thing.parent;
                        if (Footprint(thing) >= 2f) continue;
                        Vector3 was = thing.position;
                        for (int step = 1; step <= 8; step++)
                        {
                            thing.position = was + off * (0.35f * step);
                            Physics.SyncTransforms();
                            if (Clear(mid, new Vector3(0.45f, 0.45f, 0.45f), Quaternion.identity)) { moved++; break; }
                            if (step == 8) { thing.position = was; Physics.SyncTransforms(); }
                        }
                    }
                    if (Clear(mid, new Vector3(0.45f, 0.45f, 0.45f), Quaternion.identity)) { Debug.Log($"[CityLife] curb ramps: {what} moved off the ramp at ({mid.x:0.0}, {mid.z:0.0})"); continue; }
                    // Where a landmark is built out over the corner (Union Station's platform fills that whole side of its block)
                    // nobody can cross to it: no ramp for the walkers' feet and no pad (B2262).
                    if (Physics.OverlapBox(mid, new Vector3(0.45f, 0.45f, 0.45f), Quaternion.identity, ~(1 << 2), QueryTriggerInteraction.Ignore).Any(h => h.name.StartsWith("Lm") || h.name.StartsWith("LM_")))
                    {
                        cl.ramps[n] &= (byte)~(1 << k);
                        int i = padAt[n * 8 + k];
                        v[i + 1] = v[i + 2] = v[i + 3] = v[i];
                        under++;
                        continue;
                    }
                    blocked++;
                    if (blocked <= 12) Debug.LogWarning($"[CityLife] curb ramps FAIL: {what} stands on the ramp at ({mid.x:0.0}, {mid.z:0.0})");
                }
            if (found == 0) return "none found; the city's ground blocks have no ramps (FAIL)";
            var lit = Shader.Find("Universal Render Pipeline/Lit");
            var tex = AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/CityLife/Art/Curb_Pad.jpg");
            if (lit == null || tex == null) return $"{found}, without pads (FAIL: Curb_Pad.jpg missing)";
            var mesh = new Mesh { name = "City_CurbPads", indexFormat = UnityEngine.Rendering.IndexFormat.UInt32 };
            mesh.SetVertices(v); mesh.SetUVs(0, uv); mesh.SetTriangles(t, 0);
            mesh.RecalculateNormals(); mesh.RecalculateBounds();
            var go = new GameObject("CurbPads");
            go.transform.SetParent(root, false);
            go.transform.position = Vector3.zero;
            go.AddComponent<MeshFilter>().sharedMesh = mesh;
            var mat = new Material(lit) { name = "City_CurbPads" };
            mat.SetTexture("_BaseMap", tex);
            mat.SetFloat("_Smoothness", 0.15f);
            var mr = go.AddComponent<MeshRenderer>();
            mr.sharedMaterial = mat;
            mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            go.layer = 2;
            return $"{found - under} with raised-dot pads, {under} left out under a landmark, {moved} street name posts moved off them, {blocked} with something on them";
        }

        [Serializable] class SignalLens { public int kind; public float x, y, z; public int face; public float r; public float hood; }
        [Serializable] class SignalLenses { public SignalLens[] lenses; }
        [Serializable] class StreetNames { public int avenueFrom, streetFrom, columns = 2, rows = 16; public string[] avenues, streets; }

        /// <summary>Traffic signals at the crossings (B2056): for every street that comes into a crossing of two or more,
        /// a galvanized pole on the far right corner (the near right one where the street does not go on), its mast arm
        /// over the lane coming in with a three-lamp head facing the drivers, a second head on the pole, two walk heads
        /// toward the crosswalks at that corner and push buttons (Tools/city/build_signals.py). The lamps are one small
        /// mesh per crossing drawn by CityLife/Signal, which lights each lamp from the crossing's place in the light cycle
        /// that City.CityLife.Green gives the cars, so the signals always show what the traffic does, with no script.
        /// Placed before the sidewalk furniture, on clear paving only, with a solid pole (B1434).</summary>
        static int Signals(CityLife cl, Transform root)
        {
            const string art = "Assets/CityLife/Art/";
            var model = AssetDatabase.LoadAssetAtPath<GameObject>(art + "Traffic_Signal.fbx");
            var col = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "Traffic_Signal_col.jpg");
            var icons = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "Signal_Icons.png");
            var json = AssetDatabase.LoadAssetAtPath<TextAsset>("Assets/CityLife/Data/signal_lenses.json");
            var lit = Shader.Find("Universal Render Pipeline/Lit");
            var lampShader = Shader.Find("CityLife/Signal");
            if (model == null || col == null || json == null || lit == null) { Debug.LogWarning("[CityLife] traffic signals FAIL: Traffic_Signal files missing"); return 0; }
            if (lampShader == null || !lampShader.isSupported) { Debug.LogWarning("[CityLife] traffic signals FAIL: the CityLife/Signal shader did not compile"); return 0; }
            var lenses = JsonUtility.FromJson<SignalLenses>(json.text)?.lenses;
            var pole = model.GetComponentsInChildren<MeshFilter>(true).FirstOrDefault(f => f.name == "Signal_Pole");
            var poleFar = model.GetComponentsInChildren<MeshFilter>(true).FirstOrDefault(f => f.name == "Signal_Pole_LOD1") ?? pole;
            if (lenses == null || lenses.Length == 0 || pole == null) { Debug.LogWarning("[CityLife] traffic signals FAIL: no Signal_Pole or no lamps listed"); return 0; }
            var mat = new Material(lit) { name = "Traffic_Signal" };
            mat.SetTexture("_BaseMap", col);
            mat.SetFloat("_Smoothness", 0.28f);
            mat.enableInstancing = true;
            var lampMat = new Material(lampShader) { name = "City_Signal_Lamps" };
            if (icons != null) lampMat.SetTexture("_Icons", icons);
            var glareShader = Shader.Find("CityLife/SignalGlare");
            Material signalGlare = glareShader != null && glareShader.isSupported ? new Material(glareShader) { name = "City_Signal_Glare" } : null;
            if (signalGlare != null) signalGlare.SetFloat("_RoadY", cl.roadY);                     // for their shine on the asphalt (B2428)
            if (signalGlare == null) Debug.LogWarning("[CityLife] signal glare FAIL: the CityLife/SignalGlare shader did not compile");
            // Street name blades on the mast arms, naming the street the drivers are about to cross (B2056).
            var nameSheet = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "Street_Names.png");
            var nameText = AssetDatabase.LoadAssetAtPath<TextAsset>("Assets/CityLife/Data/street_names.json");
            var names = nameText != null ? JsonUtility.FromJson<StreetNames>(nameText.text) : null;
            Material bladeMat = null;
            if (nameSheet != null && names != null && names.avenues != null && names.streets != null)
            {
                bladeMat = new Material(lit) { name = "City_Street_Names" };
                bladeMat.SetTexture("_BaseMap", nameSheet);
                bladeMat.SetFloat("_Smoothness", 0.35f);
            }
            else Debug.LogWarning("[CityLife] street name blades FAIL: Street_Names.png or street_names.json missing");
            int blades = 0, unnamed = 0;
            // Street lights on two poles of each crossing, at opposite corners (B2210), lit after dark with the world's street lamps.
            var lampPart = model.GetComponentsInChildren<MeshFilter>(true).FirstOrDefault(f => f.name == "Signal_Light");
            var worldLamps = UnityEngine.Object.FindFirstObjectByType<global::World.WorldLamps>(FindObjectsInactive.Include);
            if (lampPart == null || worldLamps == null || worldLamps.lamps == null) Debug.LogWarning("[CityLife] crossing lights FAIL: no Signal_Light in Traffic_Signal.fbx or no WorldLamps");
            var bulbs = new List<Vector3>();
            var holder = new GameObject("Traffic signals").transform;
            holder.SetParent(root, false);
            holder.position = Vector3.zero;
            // A crossing that has traffic lights of the world's own gets no second set (MainStreet takes away the ones downtown).
            var older = UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsInactive.Include, FindObjectsSortMode.None)
                .Where(t => t.name.Contains("TrafficLight")).Select(t => t.position).ToArray();
            int made = 0, missed = 0, kept = 0, crossings = 0;
            float cullAt = 0f;
            for (int node = 0; node < cl.nodes.Length; node++)
            {
                var streets = cl.Streets(node);
                if (streets.Count < 2) continue;
                Vector3 c = cl.NodePos(node);
                if (older.Any(q => CityLife.Flat(q - c).sqrMagnitude < 18f * 18f)) { kept++; continue; }
                // One group for the crossing: its poles (one shared mesh and material, so they batch) and one mesh for
                // all of its lamps, shown and hidden together.
                var group = new GameObject("TrafficSignals_" + node).transform;
                group.SetParent(holder, false);
                group.SetPositionAndRotation(c, Quaternion.identity);
                var v = new List<Vector3>(); var uv = new List<Vector2>(); var cyc = new List<Vector2>(); var t = new List<int>();
                var bv = new List<Vector3>(); var bn = new List<Vector3>(); var buv = new List<Vector2>(); var bt = new List<int>();
                var near = new List<Renderer>(); var farOff = new List<Renderer>(); var glare = new GlareParts();
                var outs = streets.Select(s => CityLife.Flat(cl.NodePos(cl.Other(s, node)) - c).normalized).ToList();
                foreach (var o in outs)
                {
                    Vector3 u = -o, rr = new Vector3(u.z, 0f, -u.x);       // the way traffic on this street comes in, and its right
                    bool far = outs.Any(q => Vector3.Dot(q, u) > 0.9f);
                    bool alongX = Mathf.Abs(u.x) > Mathf.Abs(u.z);
                    var rot = Quaternion.LookRotation(u, Vector3.up);
                    bool placed = false;
                    foreach (float shift in new[] { 0f, 1.1f, 2.1f })                 // away from the crossing: the curb ramps are nearer to it (B2172)
                    {
                        Vector3 p = c + u * (far ? 10.6f + shift : -10.9f - shift) + rr * 8.5f;
                        p.y = cl.walkY;
                        if (Roofed(p) || !Clear(p + Vector3.up * 1.3f, new Vector3(0.45f, 1.1f, 0.45f), rot)) continue;
                        if (cl.busStops.Any(b => (b - new Vector2(p.x, p.z)).sqrMagnitude < 36f)) continue;
                        var (r0, r1) = Signal(group, pole, poleFar, mat, p, rot, "TrafficSignal_" + made + (far ? "" : "_near"));
                        near.Add(r0); farOff.Add(r1);
                        if (alongX && lampPart != null)
                        {
                            var lamp = UnityEngine.Object.Instantiate(lampPart.gameObject, r0.transform.parent);
                            lamp.name = "StreetLight";
                            lamp.transform.localPosition = Vector3.zero;
                            var mr = lamp.GetComponent<MeshRenderer>();
                            mr.sharedMaterial = mat;
                            mr.lightProbeUsage = UnityEngine.Rendering.LightProbeUsage.Off;
                            mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                            near.Add(mr); farOff.Add(mr);
                            Vector3 under = p + rot * new Vector3(-3f, 0f, 0f);
                            under.y = cl.roadY;
                            bulbs.Add(under);
                        }
                        AddLamps(lenses, cl.Phase(node), alongX, rot, p - c, v, uv, cyc, t, glare);
                        if (bladeMat != null)
                        {
                            // the cross street: an avenue (north-south) by the crossing's column, a street (east-west) by its row
                            int cellAt = alongX ? cl.nodes[node].x - names.avenueFrom : cl.nodes[node].y - names.streetFrom;
                            int count = alongX ? names.avenues.Length : names.streets.Length;
                            if (cellAt >= 0 && cellAt < count) { AddBlade(alongX ? cellAt : names.avenues.Length + cellAt, names, rot, p - c, bv, bn, buv, bt); blades++; }
                            else unnamed++;
                        }
                        Physics.SyncTransforms();
                        placed = true;
                        break;
                    }
                    if (placed) made++; else missed++;
                }
                if (near.Count == 0) { UnityEngine.Object.DestroyImmediate(group.gameObject); continue; }
                var mesh = new Mesh { name = "City_Signal_Lamps_" + node };
                mesh.SetVertices(v); mesh.SetUVs(0, uv); mesh.SetUVs(1, cyc); mesh.SetTriangles(t, 0);
                mesh.RecalculateBounds();
                var lg = new GameObject("Lamps");
                lg.transform.SetParent(group, false);
                lg.AddComponent<MeshFilter>().sharedMesh = mesh;
                var lr = lg.AddComponent<MeshRenderer>();
                lr.sharedMaterial = lampMat;
                lr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                lr.receiveShadows = false;
                lr.lightProbeUsage = UnityEngine.Rendering.LightProbeUsage.Off;
                lr.reflectionProbeUsage = UnityEngine.Rendering.ReflectionProbeUsage.Off;
                near.Add(lr); farOff.Add(lr);
                var halo = glare.Make(group, signalGlare, "City_Signal_Glare_" + node);
                if (halo != null) { near.Add(halo); farOff.Add(halo); }
                if (bv.Count > 0)
                {
                    var bm = new Mesh { name = "City_Street_Names_" + node };
                    bm.SetVertices(bv); bm.SetNormals(bn); bm.SetUVs(0, buv); bm.SetTriangles(bt, 0);
                    bm.RecalculateBounds();
                    var bg = new GameObject("StreetNames");
                    bg.transform.SetParent(group, false);
                    bg.AddComponent<MeshFilter>().sharedMesh = bm;
                    var br = bg.AddComponent<MeshRenderer>();
                    br.sharedMaterial = bladeMat;
                    br.lightProbeUsage = UnityEngine.Rendering.LightProbeUsage.Off;
                    near.Add(br); farOff.Add(br);
                }
                // The full poles to about 28 m, the simpler ones from there, all gone past about 120 m (B1974 rule:
                // nothing in the city draws without a distance limit). 28 m (was 45, performance thread, Jan 1) keeps a
                // street view to one or two crossings of full poles: about 20k triangles at worst, not 70k. A LOD's
                // screen height is measured against the group's size, a whole crossing here.
                var lod = group.gameObject.AddComponent<LODGroup>();
                lod.fadeMode = LODFadeMode.None;
                lod.SetLODs(new[] { new LOD(0.1f, near.ToArray()), new LOD(0.05f, farOff.ToArray()) });
                lod.RecalculateBounds();
                float k = 2f * Mathf.Tan(30f * Mathf.Deg2Rad);
                float h1 = Mathf.Clamp(lod.size / (120f * k), 0.02f, 0.5f), h0 = Mathf.Max(h1 + 0.01f, lod.size / (28f * k));
                lod.SetLODs(new[] { new LOD(h0, near.ToArray()), new LOD(h1, farOff.ToArray()) });
                cullAt = lod.size / (h1 * k);
                crossings++;
            }
            if (bulbs.Count > 0 && worldLamps != null && worldLamps.lamps != null)
            {
                int had = worldLamps.lamps.Length;
                var heads = worldLamps.heads != null && worldLamps.heads.Length == had ? worldLamps.heads : new float[had];
                worldLamps.lamps = worldLamps.lamps.Concat(bulbs).ToArray();
                worldLamps.heads = heads.Concat(bulbs.Select(_ => cl.walkY - cl.roadY + 8.6f)).ToArray();
                worldLamps.maxGlows = Mathf.Max(worldLamps.maxGlows, 56);              // more lamps for the same reach
                EditorUtility.SetDirty(worldLamps);
            }
            Debug.Log($"[CityLife] crossing lights: {bulbs.Count} street lights on the signal poles");
            if (missed > 0) Debug.Log($"[CityLife] traffic signals: {missed} corners had no clear paving for a pole");
            if (kept > 0) Debug.Log($"[CityLife] traffic signals: {kept} crossings keep the world's own traffic lights");
            Debug.Log($"[CityLife] street name blades: {blades} on the mast arms" + (unnamed > 0 ? $", {unnamed} crossings past the named grid left without" : ""));
            Debug.Log($"[CityLife] traffic signals: {crossings} crossings, each one LOD group (its poles batched, one lamp mesh; simpler poles past about 28 m, no pole shadows), hidden past about {cullAt:0} m at a 60 degree view; lamps are emissive only, no lights");
            return made;
        }

        static (Renderer near, Renderer far) Signal(Transform group, MeshFilter pole, MeshFilter poleFar, Material mat, Vector3 p, Quaternion rot, string name)
        {
            var at = new GameObject(name).transform;
            at.SetParent(group, false);
            at.SetPositionAndRotation(p, rot);
            Renderer Part(MeshFilter part, string partName)
            {
                var go = UnityEngine.Object.Instantiate(part.gameObject, at);
                go.name = partName;
                go.transform.localPosition = Vector3.zero;
                var mr = go.GetComponent<MeshRenderer>();
                mr.sharedMaterial = mat;
                mr.lightProbeUsage = UnityEngine.Rendering.LightProbeUsage.Off;
                // No shadow (performance thread, Jan 1): a thin pole's shadow is hard to see on a phone, shimmers in the
                // Cooler setting's one 1024 cascade, and drew each pole a second time into the shadow map.
                mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                return mr;
            }
            var r0 = Part(pole, "Model");
            var r1 = poleFar != pole ? Part(poleFar, "ModelFar") : r0;
            var body = at.gameObject.AddComponent<CapsuleCollider>();
            body.radius = 0.17f; body.height = 6.6f; body.center = new Vector3(0f, 3.3f, 0f);
            return (r0, r1);
        }

        /// <summary>A street name blade under one pole's mast arm, between the pole and the head: 1.52 x 0.38 m, named on both
        /// faces (cell <paramref name="cell"/> of Street_Names.png), with a thin green edge.</summary>
        static void AddBlade(int cell, StreetNames names, Quaternion rot, Vector3 off, List<Vector3> v, List<Vector3> n, List<Vector2> uv, List<int> t)
        {
            const float cx = -3.4f, cy = 5.6f, hw = 0.76f, hh = 0.19f, ht = 0.012f;
            int col = cell % names.columns, row = cell / names.columns;
            float u0 = (col + 0.004f) / names.columns, u1 = (col + 0.996f) / names.columns;
            float v1 = 1f - (row + 0.01f) / names.rows, v0 = 1f - (row + 0.99f) / names.rows;
            var edge = new Vector2(u0 + 0.004f, v1 - 0.01f);                  // the green just inside the cell's corner
            void Quad(Vector3 a, Vector3 b, Vector3 c, Vector3 d, Vector3 normal, Vector2 ua, Vector2 ub, Vector2 uc, Vector2 ud)
            {
                int at = v.Count;
                foreach (var q in new[] { a, b, c, d }) v.Add(off + rot * q);
                for (int k = 0; k < 4; k++) n.Add(rot * normal);
                uv.Add(ua); uv.Add(ub); uv.Add(uc); uv.Add(ud);
                t.AddRange(new[] { at, at + 1, at + 2, at, at + 2, at + 3, at, at + 2, at + 1, at, at + 3, at + 2 });
            }
            Vector3 P(float x, float y, float z) => new Vector3(cx + x, cy + y, z);
            // the face toward the drivers (-z) reads left to right along +x; the back one along -x
            Quad(P(-hw, -hh, -ht), P(-hw, hh, -ht), P(hw, hh, -ht), P(hw, -hh, -ht), Vector3.back,
                new Vector2(u0, v0), new Vector2(u0, v1), new Vector2(u1, v1), new Vector2(u1, v0));
            Quad(P(hw, -hh, ht), P(hw, hh, ht), P(-hw, hh, ht), P(-hw, -hh, ht), Vector3.forward,
                new Vector2(u0, v0), new Vector2(u0, v1), new Vector2(u1, v1), new Vector2(u1, v0));
            Quad(P(-hw, hh, -ht), P(-hw, hh, ht), P(hw, hh, ht), P(hw, hh, -ht), Vector3.up, edge, edge, edge, edge);
            Quad(P(-hw, -hh, -ht), P(hw, -hh, -ht), P(hw, -hh, ht), P(-hw, -hh, ht), Vector3.down, edge, edge, edge, edge);
            Quad(P(-hw, -hh, -ht), P(-hw, -hh, ht), P(-hw, hh, ht), P(-hw, hh, -ht), Vector3.left, edge, edge, edge, edge);
            Quad(P(hw, -hh, -ht), P(hw, hh, -ht), P(hw, hh, ht), P(hw, -hh, ht), Vector3.right, edge, edge, edge, edge);
        }

        /// <summary>One crossing's lamp halos (B2408): four points at each round lamp, spread out by SignalGlare.shader.</summary>
        sealed class GlareParts
        {
            static readonly Vector2[] Corners = { new Vector2(-1f, -1f), new Vector2(-1f, 1f), new Vector2(1f, 1f), new Vector2(1f, -1f) };
            readonly List<Vector3> v = new List<Vector3>(), n = new List<Vector3>();
            readonly List<Vector2> uv = new List<Vector2>(), cyc = new List<Vector2>();
            readonly List<int> t = new List<int>();

            public void Add(Vector3 at, Vector3 faces, Vector2 code)
            {
                int k = v.Count;
                foreach (var c in Corners) { v.Add(at); n.Add(faces); uv.Add(c); cyc.Add(code); }
                t.AddRange(new[] { k, k + 1, k + 2, k, k + 2, k + 3 });
            }

            public MeshRenderer Make(Transform group, Material mat, string name)
            {
                if (v.Count == 0 || mat == null) return null;
                var mesh = new Mesh { name = name };
                mesh.SetVertices(v); mesh.SetNormals(n); mesh.SetUVs(0, uv); mesh.SetUVs(1, cyc); mesh.SetTriangles(t, 0);
                mesh.RecalculateBounds();
                var box = mesh.bounds; box.Expand(2f); mesh.bounds = box;
                var go = new GameObject("LampGlare") { layer = 2 };
                go.transform.SetParent(group, false);
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                var r = go.AddComponent<MeshRenderer>();
                r.sharedMaterial = mat;
                r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                r.receiveShadows = false;
                r.lightProbeUsage = UnityEngine.Rendering.LightProbeUsage.Off;
                r.reflectionProbeUsage = UnityEngine.Rendering.ReflectionProbeUsage.Off;
                return r;
            }
        }

        /// <summary>The lamps of one pole, added to its crossing's lamp mesh: a disc for each signal lamp and a square for
        /// each walk head, facing out of the head, each vertex carrying the crossing's place in the light cycle and which
        /// lamp it is (see Signal.shader). In the pole's own space z is the way its traffic comes in and x is across it;
        /// <paramref name="rot"/> and <paramref name="off"/> place the pole in the crossing's space.</summary>
        static void AddLamps(SignalLens[] lenses, float phase, bool comesAlongX, Quaternion rot, Vector3 off,
            List<Vector3> v, List<Vector2> uv, List<Vector2> cyc, List<int> t, GlareParts glare = null)
        {
            foreach (var l in lenses)
            {
                Vector3 n = l.face == 0 ? Vector3.back : Vector3.left;          // out of the head: toward -z or -x
                Vector3 side = l.face == 0 ? Vector3.right : Vector3.back;      // the right of someone looking at it
                Vector3 c = new Vector3(l.x, l.y, l.z) + n * 0.002f;
                // the lamps for the traffic and the walk head for people crossing along z go with the traffic's way;
                // the other walk head goes with the way across it
                bool onX = l.kind != 3 ? comesAlongX : !comesAlongX;
                var code = new Vector2(phase, l.kind + (onX ? 0f : 8f));
                int at = v.Count;
                Vector3 P(Vector2 e) => off + rot * (c + (side * e.x + Vector3.up * e.y) * l.r);
                if (l.kind <= 2)
                {
                    glare?.Add(off + rot * c, rot * n, code);
                    const int seg = 16;
                    v.Add(off + rot * c); uv.Add(Vector2.zero); cyc.Add(code);
                    for (int k = 0; k < seg; k++)
                    {
                        float q = k * Mathf.PI * 2f / seg;
                        var e = new Vector2(Mathf.Cos(q), Mathf.Sin(q));
                        v.Add(P(e)); uv.Add(e); cyc.Add(code);
                    }
                    for (int k = 0; k < seg; k++)
                    {
                        int a = at + 1 + k, b = at + 1 + (k + 1) % seg;
                        t.AddRange(new[] { at, a, b, at, b, a });                  // both windings
                    }
                    // The lit lamp's light on the inside of its hood (B2074): a strip just inside the visor, from the
                    // lens out to the visor's cut-back edge, so a head seen from the sidewalk still reads as lit. Its
                    // uv is longer than 1 (1.5 at the lens, 2.5 at the edge), which the shader takes as "the hood".
                    if (l.hood > 0.01f)
                    {
                        const int arc = 12;
                        int h0 = v.Count;
                        for (int k = 0; k <= arc; k++)
                        {
                            float qd = -35f + 250f * k / arc, q = qd * Mathf.Deg2Rad;
                            float reach = l.hood * (1f - 0.8f * Mathf.Pow(Mathf.Abs(qd - 90f) / 125f, 1.2f));
                            var e = new Vector2(Mathf.Cos(q), Mathf.Sin(q));
                            Vector3 rim = c + (side * e.x + Vector3.up * e.y) * 0.141f;
                            v.Add(off + rot * (rim + n * 0.008f)); uv.Add(e * 1.5f); cyc.Add(code);
                            v.Add(off + rot * (rim + n * (0.004f + reach * 0.96f))); uv.Add(e * 2.5f); cyc.Add(code);
                        }
                        for (int k = 0; k < arc; k++)
                        {
                            int a = h0 + k * 2, b = a + 1, c2 = a + 2, d = a + 3;
                            t.AddRange(new[] { a, d, b, a, c2, d });                   // facing in, toward the lamp's axis
                        }
                    }
                }
                else
                {
                    foreach (var e in new[] { new Vector2(-1f, -1f), new Vector2(-1f, 1f), new Vector2(1f, 1f), new Vector2(1f, -1f) })
                    {
                        v.Add(P(e)); uv.Add(e); cyc.Add(code);
                    }
                    t.AddRange(new[] { at, at + 1, at + 2, at, at + 2, at + 3, at, at + 2, at + 1, at, at + 3, at + 2 });
                }
            }
        }

        static GameObject ShelterModel(Transform parent)
        {
            // The modeled frame (B1986, Tools/city/build_bus_shelter.py): round posts on base plates, an arched roof on
            // ribs, rails for the glass, a slatted wood bench and the stop sign. Only the glass is built here then; the
            // box frame below stands in if the model's files are missing.
            const string art = "Assets/CityLife/Art/";
            var frame = AssetDatabase.LoadAssetAtPath<GameObject>(art + "Bus_Shelter.fbx");
            var frameCol = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "Bus_Shelter_col.jpg");
            var lit = Shader.Find("Universal Render Pipeline/Lit");
            // The FBX holds one object, and Unity puts a lone object's mesh on the model's root, named after the file
            // ("Bus_Shelter"), not "Shelter_Frame" (build 3729 fell back to boxes for that); so take its one mesh.
            var part = frame != null ? frame.GetComponentsInChildren<MeshFilter>(true).FirstOrDefault(f => f.sharedMesh != null) : null;
            if (part != null && frameCol != null && lit != null)
            {
                var made = new GameObject("BusShelter");
                made.transform.SetParent(parent, false);
                ShelterGlass(made.transform);
                var fm = new Material(lit) { name = "BusShelter_Frame" };
                fm.SetTexture("_BaseMap", frameCol);
                fm.SetFloat("_Smoothness", 0.35f);
                var fgo = UnityEngine.Object.Instantiate(part.gameObject, made.transform);
                fgo.name = "Frame";
                fgo.transform.localPosition = Vector3.zero;
                fgo.GetComponent<MeshRenderer>().sharedMaterial = fm;
                AddPosters(made.transform);
                ShelterSolids(made);
                Debug.Log("[CityLife] bus shelter model: modeled frame in use");
                return made;
            }
            Debug.LogWarning($"[CityLife] bus shelter model FAIL: fbx {(frame != null ? "found" : "missing")}, mesh {(part != null ? "found" : "missing")}, texture {(frameCol != null ? "found" : "missing")}; shelters built from boxes");
            var b = new Boxes();
            // +z faces the street; x along it.
            foreach (float x in new[] { -1.95f, 1.95f })
                foreach (float z in new[] { -0.7f, 0.65f })
                    b.Add("t_iron", new Vector3(x, 1.2f, z), new Vector3(0.08f, 2.4f, 0.08f));
            b.Add("t_iron", new Vector3(0f, 2.47f, -0.02f), new Vector3(4.3f, 0.1f, 1.75f));          // roof
            b.Add("t_white", new Vector3(0f, 2.4f, 0.8f), new Vector3(4.3f, 0.18f, 0.06f));           // fascia
            b.Add("sh_glass", new Vector3(0f, 1.3f, -0.72f), new Vector3(3.84f, 1.9f, 0.03f));        // back
            foreach (float x in new[] { -1.97f, 1.97f })
                b.Add("sh_glass", new Vector3(x, 1.3f, -0.1f), new Vector3(0.03f, 1.9f, 1.1f));       // sides
            // Rails that hold the glass, top and bottom, on the back and both sides (B1986).
            foreach (float y in new[] { 0.33f, 2.27f })
            {
                b.Add("t_iron", new Vector3(0f, y, -0.72f), new Vector3(3.9f, 0.05f, 0.05f));
                foreach (float x in new[] { -1.97f, 1.97f }) b.Add("t_iron", new Vector3(x, y, -0.1f), new Vector3(0.05f, 0.05f, 1.2f));
            }
            b.Add("t_iron", new Vector3(0f, 0.46f, -0.45f), new Vector3(2.6f, 0.06f, 0.42f));         // bench
            foreach (float x in new[] { -1.1f, 1.1f })
                b.Add("t_iron", new Vector3(x, 0.22f, -0.45f), new Vector3(0.06f, 0.44f, 0.36f));
            // Stop sign by the curb, off the shelter's downstream end.
            b.Add("t_iron", new Vector3(2.5f, 1.45f, 1.0f), new Vector3(0.07f, 2.9f, 0.07f));
            b.Add("t_blue", new Vector3(2.5f, 2.55f, 1.0f), new Vector3(0.04f, 0.55f, 0.45f));
            b.Add("t_white", new Vector3(2.5f, 2.62f, 1.0f), new Vector3(0.05f, 0.12f, 0.34f));
            b.Add("t_white", new Vector3(2.5f, 2.42f, 1.0f), new Vector3(0.05f, 0.06f, 0.24f));
            var shelter = b.Build("BusShelter", parent, "t_blue", new Color(0.12f, 0.28f, 0.62f));
            AddPosters(shelter.transform);
            ShelterSolids(shelter);
            return shelter;
        }

        /// <summary>The shelter's back wall and two ends, each one sheet of real glass (B2235, Tools/city/make_shelter_glass.py):
        /// clear, with slanting reflections, thick green edges, rows of white dots and some dirt. It was an even milky gray.</summary>
        static void ShelterGlass(Transform shelter)
        {
            var tex = AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/CityLife/Art/Shelter_Glass.png");
            if (tex == null) Debug.LogWarning("[CityLife] bus shelter glass FAIL: Shelter_Glass.png missing");
            var m = TownMat("sh_glass", null);
            if (tex != null)
            {
                m.SetTexture("_BaseMap", tex);
                m.SetColor("_BaseColor", Color.white);
                m.SetFloat("_Cull", 0f);                                         // one sheet, seen from both sides
                m.SetFloat("_EnvironmentReflections", 0f);                       // the whole sky over it is what made it milky
                m.EnableKeyword("_ENVIRONMENTREFLECTIONS_OFF");
            }
            var v = new List<Vector3>(); var n = new List<Vector3>(); var uv = new List<Vector2>(); var t = new List<int>();
            void Sheet(Vector3 c, Vector3 along, Vector3 facing, Rect r)
            {
                int i = v.Count; Vector3 up = Vector3.up * 0.95f;
                v.Add(c - along - up); v.Add(c + along - up); v.Add(c + along + up); v.Add(c - along + up);
                for (int k = 0; k < 4; k++) n.Add(facing);
                uv.Add(new Vector2(r.xMin, r.yMin)); uv.Add(new Vector2(r.xMax, r.yMin)); uv.Add(new Vector2(r.xMax, r.yMax)); uv.Add(new Vector2(r.xMin, r.yMax));
                t.AddRange(new[] { i, i + 1, i + 2, i, i + 2, i + 3 });
            }
            var end = new Rect(0f, 0f, 310f / 1024f, 0.5f);
            Sheet(new Vector3(0f, 1.3f, -0.71f), Vector3.right * 1.92f, Vector3.forward, new Rect(0f, 0.5f, 1f, 0.5f));      // behind the route map at z -0.695
            Sheet(new Vector3(-1.95f, 1.3f, -0.125f), Vector3.back * 0.575f, Vector3.left, end);
            Sheet(new Vector3(1.95f, 1.3f, -0.125f), Vector3.forward * 0.575f, Vector3.right, end);
            var mesh = new Mesh { name = "BusShelter_Glass" };
            mesh.SetVertices(v); mesh.SetNormals(n); mesh.SetUVs(0, uv); mesh.SetTriangles(t, 0);
            mesh.RecalculateBounds();
            var go = new GameObject("Glass");
            go.transform.SetParent(shelter, false);
            go.AddComponent<MeshFilter>().sharedMesh = mesh;
            var mr = go.AddComponent<MeshRenderer>();
            mr.sharedMaterial = m;
            mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
        }

        /// <summary>The shelter's glass, posts, bench and stop sign are solid (B2034; user: "Walk through bus station at
        /// cathedral"): boxes over each, so you, your horse and your pets go round them. The open front stays open.</summary>
        static void ShelterSolids(GameObject shelter)
        {
            void Solid(Vector3 c, Vector3 size)
            {
                var bc = shelter.AddComponent<BoxCollider>();
                bc.center = c; bc.size = size;
            }
            Solid(new Vector3(0f, 1.3f, -0.71f), new Vector3(3.96f, 2.0f, 0.06f));             // back glass and its posts
            foreach (float x in new[] { -1.95f, 1.95f })
            {
                Solid(new Vector3(x, 1.3f, -0.12f), new Vector3(0.08f, 2.0f, 1.24f));          // end glass
                Solid(new Vector3(x, 1.2f, 0.65f), new Vector3(0.1f, 2.4f, 0.1f));             // front posts
            }
            Solid(new Vector3(0f, 0.24f, -0.45f), new Vector3(2.6f, 0.48f, 0.42f));            // bench
            Solid(new Vector3(2.5f, 1.45f, 1.0f), new Vector3(0.08f, 2.9f, 0.08f));            // stop sign pole
            ShelterSeats(shelter.transform);
        }

        /// <summary>Three places to sit on the shelter's bench (B1444 "need to be able to sit on all such things"; B2064):
        /// the bench is part of the shelter's one mesh, so it gets sit points on its slats (top 0.485 m, Tools/city/
        /// build_bus_shelter.py), facing out to the street with the glass behind, as World/Data/seats.json gives the
        /// town's built-in benches.</summary>
        static void ShelterSeats(Transform shelter)
        {
            var group = new GameObject("Seats").transform;
            group.SetParent(shelter, false);
            foreach (float x in new[] { -0.85f, 0f, 0.85f })
            {
                var go = new GameObject("SeatSpot");
                go.transform.SetParent(group, false);
                go.transform.localPosition = new Vector3(x, 0.485f, -0.45f);
                go.transform.localRotation = Quaternion.identity;                              // facing the open front
                var spot = go.AddComponent<global::World.SeatSpot>();
                spot.width = 0.6f;
                spot.depth = 0.39f;
                spot.height = 0.485f;
                spot.back = true;
                spot.model = shelter;
            }
        }

        /// <summary>A poster for the City Horse Market on both ends of the shelter, and the city bus route map
        /// inside on the back wall (B1164): one atlas (CityLife/shelter_ads.png, original art lettered in Signika).</summary>
        static void AddPosters(Transform shelter)
        {
            var tex = Resources.Load<Texture2D>("CityLife/shelter_ads");
            var lit = Shader.Find("Universal Render Pipeline/Lit");
            if (tex == null || lit == null) { Debug.LogWarning("[CityLife] no shelter poster texture"); return; }
            // Backlit, as shelter posters are: drawn unlit (Lit emission doesn't show here, B1095), a little below full
            // white so they don't glare by day and still read after dark.
            var unlit = Shader.Find("Universal Render Pipeline/Unlit");
            var mat = new Material(unlit != null ? unlit : lit) { name = "BusShelter_Posters" };
            mat.SetTexture("_BaseMap", tex);
            mat.SetColor("_BaseColor", new Color(0.82f, 0.82f, 0.8f));
            var v = new List<Vector3>(); var n = new List<Vector3>(); var uv = new List<Vector2>(); var t = new List<int>();
            void Q(Vector3 c, Vector3 facing, float w, float h, Rect r)
            {
                Vector3 right = Vector3.Cross(Vector3.up, -facing).normalized * (w * 0.5f), up = Vector3.up * (h * 0.5f);
                int i = v.Count;
                v.Add(c - right - up); v.Add(c + right - up); v.Add(c + right + up); v.Add(c - right + up);
                for (int k = 0; k < 4; k++) n.Add(facing);
                uv.Add(new Vector2(r.xMin, r.yMin)); uv.Add(new Vector2(r.xMax, r.yMin)); uv.Add(new Vector2(r.xMax, r.yMax)); uv.Add(new Vector2(r.xMin, r.yMax));
                t.AddRange(new[] { i, i + 2, i + 1, i, i + 3, i + 2 });
            }
            var ad = new Rect(0f, 0f, 0.5f, 1f); var map = new Rect(0.5f, 0f, 0.5f, 1f);
            Q(new Vector3(1.995f, 1.3f, -0.1f), Vector3.right, 0.8f, 1.6f, ad);        // the ends of the shelter
            Q(new Vector3(-1.995f, 1.3f, -0.1f), Vector3.left, 0.8f, 1.6f, ad);
            Q(new Vector3(1.925f, 1.3f, -0.1f), Vector3.left, 0.8f, 1.6f, ad);         // and to who waits inside (B2235): from there you saw through them
            Q(new Vector3(-1.925f, 1.3f, -0.1f), Vector3.right, 0.8f, 1.6f, ad);
            Q(new Vector3(1.3f, 1.35f, -0.695f), Vector3.forward, 0.6f, 1.2f, map);   // inside, on the back wall
            var mesh = new Mesh { name = "BusShelter_Posters" };
            mesh.SetVertices(v); mesh.SetNormals(n); mesh.SetUVs(0, uv); mesh.SetTriangles(t, 0);
            mesh.RecalculateBounds();
            var go = new GameObject("Posters");
            go.transform.SetParent(shelter, false);
            go.AddComponent<MeshFilter>().sharedMesh = mesh;
            go.AddComponent<MeshRenderer>().sharedMaterial = mat;
            ShelterLamp(shelter, unlit != null ? unlit : lit);
        }

        static Material lampMat, glowMat, groundGlow, posterGlow;

        /// <summary>A lamp under the shelter roof (B2045: the shelter stood dark at night in build 3738, only its poster
        /// lit): a long diffuser along the front of the roof, and at night a soft pool of its light on the paving and the
        /// bench (NightGlow, switched by CityLife). Both unlit; the pool adds light, it casts and takes no shadow.</summary>
        static void ShelterLamp(Transform shelter, Shader unlit)
        {
            if (lampMat == null)
            {
                lampMat = new Material(unlit) { name = "BusShelter_Lamp" };
                lampMat.SetColor("_BaseColor", new Color(0.96f, 0.93f, 0.84f));
            }
            if (glowMat == null) glowMat = GlowMaterial(unlit);
            if (groundGlow == null && glowMat != null)
            {
                var spill = Shader.Find("CityLife/ShopSpill");
                if (spill != null && spill.isSupported)
                {
                    groundGlow = GroundLight(spill, "BusShelter_GroundGlow");
                    groundGlow.SetTexture("_Shape", glowMat.GetTexture("_BaseMap"));
                    groundGlow.SetFloat("_Pictured", 1f);
                    groundGlow.SetColor("_Color", Color.white);
                    posterGlow = new Material(groundGlow) { name = "BusShelter_PosterGlow" };
                    posterGlow.SetColor("_Color", new Color(0.38f, 0.37f, 0.40f));
                }
            }
            GameObject Quad(string name, Vector3 c, Vector2 size, bool down, Material m)
            {
                var v = new[] { new Vector3(-size.x, 0f, -size.y), new Vector3(size.x, 0f, -size.y), new Vector3(size.x, 0f, size.y), new Vector3(-size.x, 0f, size.y) };
                var mesh = new Mesh { name = "BusShelter_" + name };
                mesh.vertices = v;
                mesh.uv = new[] { new Vector2(0f, 0f), new Vector2(1f, 0f), new Vector2(1f, 1f), new Vector2(0f, 1f) };
                mesh.normals = Enumerable.Repeat(down ? Vector3.down : Vector3.up, 4).ToArray();
                mesh.triangles = down ? new[] { 0, 1, 2, 0, 2, 3 } : new[] { 0, 2, 1, 0, 3, 2 };
                mesh.RecalculateBounds();
                var go = new GameObject(name);
                go.transform.SetParent(shelter, false);
                go.transform.localPosition = c;
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                var mr = go.AddComponent<MeshRenderer>();
                mr.sharedMaterial = m;
                mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                mr.receiveShadows = false;
                go.layer = 2;
                return go;
            }
            Quad("Lamp", new Vector3(0f, 2.405f, 0.05f), new Vector2(1.5f, 0.035f), true, lampMat);
            if (glowMat == null) return;
            // The pool of light on the sidewalk, from the back glass out to the curb (B2077: in build 3748 it was a
            // patch a meter wide, and the shelter itself stood dark).
            Quad("NightGlow", new Vector3(0f, 0.025f, 0.75f), new Vector2(3.0f, 1.55f), false, groundGlow != null ? groundGlow : glowMat).SetActive(false);
            // The posters' own light on the paving before each end (B2477).
            if (posterGlow != null)
                foreach (float end in new[] { -1f, 1f }) Quad("NightGlow", new Vector3(end * 2.75f, 0.027f, -0.1f), new Vector2(0.95f, 0.85f), false, posterGlow).SetActive(false);
            // The lamp's light on the back glass: brightest under the lamp, fading down and toward the ends; seen from
            // both sides, as lit glass is.
            {
                const float zq = -0.66f, half = 1.9f, low = 0.34f, top = 2.3f;
                var mesh = new Mesh { name = "BusShelter_BackGlow" };
                mesh.vertices = new[] { new Vector3(-half, low, zq), new Vector3(half, low, zq), new Vector3(half, top, zq), new Vector3(-half, top, zq) };
                mesh.uv = new[] { new Vector2(0f, 1f), new Vector2(1f, 1f), new Vector2(1f, 0.6f), new Vector2(0f, 0.6f) };
                mesh.normals = Enumerable.Repeat(Vector3.forward, 4).ToArray();
                mesh.triangles = new[] { 0, 1, 2, 0, 2, 3, 0, 2, 1, 0, 3, 2 };
                mesh.RecalculateBounds();
                var go = new GameObject("NightGlow");
                go.transform.SetParent(shelter, false);
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                var mr = go.AddComponent<MeshRenderer>();
                mr.sharedMaterial = glowMat;
                mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                mr.receiveShadows = false;
                go.layer = 2;
                go.SetActive(false);
            }
        }

        /// <summary>A soft warm pool, brightest under the lamp and fading to nothing at its edges, added over what it lies
        /// on. Its picture is written once to Generated/Shelter_Glow2.png.</summary>
        static Material GlowMaterial(Shader unlit)
        {
            const string dir = "Assets/CityLife/Generated", path = dir + "/Shelter_Glow2.png";
            if (!File.Exists(path))
            {
                Directory.CreateDirectory(dir);
                const int N = 128;
                var tex = new Texture2D(N, N, TextureFormat.RGBA32, false);
                var px = new Color[N * N];
                for (int y = 0; y < N; y++)
                    for (int x = 0; x < N; x++)
                    {
                        float u = (x + 0.5f) / N * 2f - 1f, w = (y + 0.5f) / N * 2f - 1f;
                        float d = Mathf.Sqrt(u * u + w * w);
                        float k = Mathf.Pow(Mathf.Clamp01(1f - d), 1.5f);                 // a wide, even pool (B2077)
                        px[y * N + x] = new Color(k, k * 0.9f, k * 0.72f, 1f);
                    }
                tex.SetPixels(px); tex.Apply();
                File.WriteAllBytes(path, tex.EncodeToPNG());
                UnityEngine.Object.DestroyImmediate(tex);
                AssetDatabase.ImportAsset(path);
                if (AssetImporter.GetAtPath(path) is TextureImporter ti) { ti.wrapMode = TextureWrapMode.Clamp; ti.SaveAndReimport(); }
            }
            var t = AssetDatabase.LoadAssetAtPath<Texture2D>(path);
            if (t == null) return null;
            var m = new Material(unlit) { name = "BusShelter_Glow" };
            m.SetTexture("_BaseMap", t);
            m.SetColor("_BaseColor", new Color(0.6f, 0.6f, 0.6f));
            // Added on top, not blended: URP's Unlit as transparent, additive.
            m.SetFloat("_Surface", 1f); m.SetFloat("_Blend", 2f);
            m.SetFloat("_SrcBlend", (float)UnityEngine.Rendering.BlendMode.One);
            m.SetFloat("_DstBlend", (float)UnityEngine.Rendering.BlendMode.One);
            m.SetFloat("_ZWrite", 0f);
            m.EnableKeyword("_SURFACE_TYPE_TRANSPARENT");
            m.SetOverrideTag("RenderType", "Transparent");
            m.renderQueue = (int)UnityEngine.Rendering.RenderQueue.Transparent;
            return m;
        }

        /// <summary>The same shelter view at 10:30 PM: street lamps, the lit bus windows and lamps, the backlit poster
        /// (the day clock posed as WorldBuilder.NightShots does, then put back).</summary>
        static void NightStill(Action<Camera, string> render, Camera cam, string dir, CityCar bus, Vector3 crossing, Vector3 along)
        {
            if (!Ranch.EditorTools.ShotFilter.Want(Path.Combine(dir, "city-life-shelter-night.png")) && !Ranch.EditorTools.ShotFilter.Want(Path.Combine(dir, "city-life-crossing-night.png"))) return;
            Vector3 wasAt = cam.transform.position; Quaternion wasTurned = cam.transform.rotation; float wasView = cam.fieldOfView;
            var clock = UnityEngine.Object.FindFirstObjectByType<Ranch.RanchClock>();
            var sun = clock != null ? clock.GetComponent<Light>() : null;
            var flags = System.Reflection.BindingFlags.Instance | System.Reflection.BindingFlags.NonPublic | System.Reflection.BindingFlags.Public;
            var start = typeof(Ranch.RanchClock).GetMethod("Start", flags);
            var apply = typeof(Ranch.RanchClock).GetMethod("Apply", flags);
            if (clock == null || sun == null || start == null || apply == null) { Debug.LogWarning("[CityLife] night still: no day clock"); return; }
            typeof(Ranch.RanchClock).GetField("sun", flags)?.SetValue(clock, sun);
            var lampsType = AppDomain.CurrentDomain.GetAssemblies().Select(asm => asm.GetType("World.WorldLamps")).FirstOrDefault(t => t != null);
            var lamps = lampsType != null ? UnityEngine.Object.FindFirstObjectByType(lampsType, FindObjectsInactive.Include) : null;
            var keep = (rot: clock.transform.rotation, color: sun.color, power: sun.intensity, shadow: sun.shadowStrength,
                sky: RenderSettings.skybox, a1: RenderSettings.ambientSkyColor, a2: RenderSettings.ambientEquatorColor,
                a3: RenderSettings.ambientGroundColor, fog: RenderSettings.fogColor, refl: RenderSettings.reflectionIntensity,
                hour: clock.hour, day: clock.day);
            // Every car on the street as CityCar.LampsAndSound has it after dark (B2277). Only the one bus was lit, so the night
            // pictures showed cars driving with their lamps off.
            var lit = UnityEngine.Object.FindObjectsByType<CityCar>(FindObjectsSortMode.None).Where(c => c.isActiveAndEnabled || c == bus)
                .Select(c => (car: c, mats: c.body != null ? c.body.sharedMaterials : null, on: c.lamps != null && c.lamps.activeSelf)).ToList();
            try
            {
                clock.day = 1;
                start.Invoke(clock, null);
                clock.hour = 22.5f;
                apply.Invoke(clock, null);
                foreach (var (car, mats, _) in lit)
                {
                    if (mats != null && car.glassSlot >= 0 && car.glassSlot < mats.Length && car.nightGlass != null)
                    {
                        var night = (Material[])mats.Clone();
                        night[car.glassSlot] = car.nightGlass;
                        car.body.sharedMaterials = night;
                    }
                    if (car.lamps != null) car.lamps.SetActive(true);
                }
                Debug.Log($"[CityLife] night still: lamps on for {lit.Count} cars and buses");
                lampsType?.GetMethod("Show")?.Invoke(lamps, new object[] { cam.transform.position, cam.transform.rotation, 1f, true });
                lampsType?.GetMethod("SetWindows")?.Invoke(lamps, new object[] { 1f });
                if (lampsType?.GetMethod("Street")?.Invoke(lamps, null) is float street) Ranch.RanchClock.StreetGlow = street;
                apply.Invoke(clock, null);                      // again, with the light of the lamps on the street (B2116)
                lampsType?.GetMethod("Show")?.Invoke(lamps, new object[] { cam.transform.position, cam.transform.rotation, 1f, true });      // and the ground under the lamps by that light (B2453)
                var glows = UnityEngine.Object.FindFirstObjectByType<CityLife>()?.nightGlows ?? new GameObject[0];
                foreach (var g in glows) if (g != null) g.SetActive(true);
                Render(render, cam, dir, "city-life-shelter-night.png");
                // A crossing under the street lights on its signal poles (B2210), from the street leading to it.
                cam.fieldOfView = 55f;
                cam.transform.position = crossing - along * 34f + new Vector3(along.z, 0f, -along.x) * 2f + Vector3.up * 1.8f;
                cam.transform.LookAt(crossing + along * 20f + Vector3.up * 2.6f);
                lampsType?.GetMethod("Show")?.Invoke(lamps, new object[] { cam.transform.position, cam.transform.rotation, 1f, true });
                Render(render, cam, dir, "city-life-crossing-night.png");
                foreach (var g in glows) if (g != null) g.SetActive(false);
            }
            catch (Exception e) { Debug.LogWarning("[CityLife] night still: " + e.Message); }
            finally
            {
                cam.transform.SetPositionAndRotation(wasAt, wasTurned); cam.fieldOfView = wasView;
                lampsType?.GetMethod("Clear")?.Invoke(lamps, null);
                foreach (var (car, mats, on) in lit)
                {
                    if (mats != null) car.body.sharedMaterials = mats;
                    if (car.lamps != null) car.lamps.SetActive(on);
                }
                clock.hour = keep.hour; clock.day = keep.day;
                clock.transform.rotation = keep.rot;
                sun.color = keep.color; sun.intensity = keep.power; sun.shadowStrength = keep.shadow;
                RenderSettings.skybox = keep.sky;
                RenderSettings.ambientSkyColor = keep.a1; RenderSettings.ambientEquatorColor = keep.a2; RenderSettings.ambientGroundColor = keep.a3;
                RenderSettings.fogColor = keep.fog; RenderSettings.reflectionIntensity = keep.refl;
            }
        }

        static Material busNight;
        static Mesh busMesh, busWheelMesh;
        static Material busTrim, busGlassDay, busGlassLit, busSign;

        /// <summary>The modeled bus body (B1984): rounded corners, windows set flush in a dark band, glazed doors, lamps,
        /// mirrors, bumpers and a roof cooler, with soft shade baked into its color. One mesh in four parts: paint (tinted
        /// per bus), trim, glass and the route sign. The glass shows the real inside of the bus (Bus_Windows.jpg): dark and
        /// glossy by day, lit after dark. Null when the model's files are missing.</summary>
        static GameObject BusModel(Transform parent, Color paint)
        {
            const string art = "Assets/CityLife/Art/";
            var model = AssetDatabase.LoadAssetAtPath<GameObject>(art + "Bus_Outside.fbx");
            var col = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "Bus_Outside_col.jpg");
            var win = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "Bus_Windows.jpg");
            Shader lit = Shader.Find("Universal Render Pipeline/Lit"), unlit = Shader.Find("Universal Render Pipeline/Unlit");
            if (model == null || col == null || win == null || lit == null || unlit == null)
            {
                Debug.LogWarning("[CityLife] bus model FAIL: Bus_Outside files missing, buses built from boxes");
                return null;
            }
            if (busMesh == null)
            {
                var all = model.GetComponentsInChildren<MeshFilter>(true);
                string[] names = { "Bus_Paint", "Bus_Trim", "Bus_Glass", "Bus_Sign" };
                var parts = new CombineInstance[names.Length];
                for (int i = 0; i < names.Length; i++)
                {
                    var f = all.FirstOrDefault(m => m.name == names[i]);
                    if (f == null || f.sharedMesh == null) { Debug.LogWarning("[CityLife] bus model FAIL: no " + names[i]); return null; }
                    parts[i] = new CombineInstance { mesh = f.sharedMesh, transform = f.transform.localToWorldMatrix };
                }
                var wf = all.FirstOrDefault(m => m.name == "Bus_Wheel");
                if (wf == null || wf.sharedMesh == null) { Debug.LogWarning("[CityLife] bus model FAIL: no Bus_Wheel"); return null; }
                busMesh = new Mesh { name = "CityBus_Body" };
                busMesh.CombineMeshes(parts, false, true);
                busWheelMesh = new Mesh { name = "CityBus_Wheel" };
                busWheelMesh.CombineMeshes(new[] { new CombineInstance { mesh = wf.sharedMesh, transform = wf.transform.localToWorldMatrix } }, true, true);
                Material Make(string name, Shader sh, Texture2D tex, Color tint, float smooth)
                {
                    var m = new Material(sh) { name = name };
                    m.SetTexture("_BaseMap", tex);
                    m.SetColor("_BaseColor", tint);
                    if (sh == lit) m.SetFloat("_Smoothness", smooth);
                    return m;
                }
                busTrim = Make("CityBus_Trim", lit, col, Color.white, 0.3f);
                // By day: tinted glass that mirrors the sky and the street, the inside only faint behind it (Bus_Windows_Day.jpg).
                var winDay = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "Bus_Windows_Day.jpg");
                busGlassDay = winDay != null ? Make("CityBus_Glass", lit, winDay, new Color(0.9f, 0.9f, 0.9f), 0.85f)
                                             : Make("CityBus_Glass", lit, win, new Color(0.4f, 0.43f, 0.48f), 0.9f);
                if (winDay != null)
                {
                    // The glass keeps its picture (sky mirrored in it, the inside faint behind) on the bus's shaded side
                    // too: in build 3748 the windows away from the sun were flat black (B2086). Half of it glows by itself.
                    busGlassDay.SetTexture("_EmissionMap", winDay);
                    busGlassDay.SetColor("_EmissionColor", new Color(0.5f, 0.5f, 0.5f));
                    busGlassDay.EnableKeyword("_EMISSION");
                    busGlassDay.globalIlluminationFlags = MaterialGlobalIlluminationFlags.None;
                }
                var deep = Shader.Find("CityLife/BusGlassNight");               // the riders stand inside, not on the glass (B2348)
                if (deep == null || !deep.isSupported) { Debug.LogWarning("[CityLife] bus windows at night FAIL: the CityLife/BusGlassNight shader did not compile"); deep = unlit; }
                busGlassLit = Make("CityBus_GlassLit", deep, win, new Color(0.9f, 0.84f, 0.72f), 0f);
                if (deep != unlit)                                              // by day too: riders in the dim, houses mirrored (B2551)
                {
                    busGlassDay = Make("CityBus_GlassDay", deep, win, new Color(0.25f, 0.27f, 0.27f), 0f);
                    busGlassDay.SetFloat("_Day", 1f);
                }
                busSign = Make("CityBus_Sign", unlit, win, Color.white, 0f);
                Debug.Log($"[CityLife] bus model: {busMesh.vertexCount} vertices, wheel {busWheelMesh.vertexCount}, size {busMesh.bounds.size}");
            }
            var go = new GameObject("CityBus_Body");
            go.transform.SetParent(parent, false);
            go.AddComponent<MeshFilter>().sharedMesh = busMesh;
            var lacquer = Shader.Find("CityLife/CarPaint");                       // mirrors the street, as the cars do (B2371)
            if (lacquer == null || !lacquer.isSupported) { Debug.LogWarning("[CityLife] bus paint FAIL: the CityLife/CarPaint shader did not compile"); lacquer = null; }
            var body = new Material(lacquer != null ? lacquer : lit) { name = "CityBus_Paint" };
            body.SetTexture("_BaseMap", col);
            body.SetColor("_BaseColor", paint);
            body.SetFloat("_Smoothness", lacquer != null ? 0.78f : 0.55f);
            go.AddComponent<MeshRenderer>().sharedMaterials = new[] { body, busTrim, busGlassDay, busSign };
            return go;
        }

        static void BusWheel(Transform pivot)
        {
            var go = new GameObject("Tire");
            go.transform.SetParent(pivot, false);
            go.AddComponent<MeshFilter>().sharedMesh = busWheelMesh;
            go.AddComponent<MeshRenderer>().sharedMaterial = busTrim;
        }


        /// <summary>Bus windows after dark: drawn unlit in a warm interior light (Lit emission doesn't show in this
        /// project's URP setup, as WorldTown.Mat notes for lamp bulbs, B1095).</summary>
        const float BusBay = 5.6f, GlassLow = 1.775f, GlassHigh = 2.825f;

        /// <summary>The bus windows after dark (B1166): unlit, showing the lit inside of the bus through the glass: a
        /// bright light strip along the ceiling, a grab rail, warm lit walls and the dark backs of the seats, with a
        /// passenger's head and shoulders here and there. Four seat rows span one 5.6 m repeat of the texture; the
        /// texture's height is the window band.</summary>
        static Material BusNightGlass()
        {
            if (busNight != null) return busNight;
            var sh = Shader.Find("Universal Render Pipeline/Unlit");
            if (sh == null) return null;
            busNight = new Material(sh) { name = "CityBus_GlassNight" };
            busNight.SetColor("_BaseColor", new Color(0.95f, 0.92f, 0.86f));
            var tex = BusInteriorTexture();
            if (tex != null)
            {
                busNight.SetTexture("_BaseMap", tex);
                busNight.SetTextureScale("_BaseMap", new Vector2(1f / BusBay, 1f / (GlassHigh - GlassLow)));
                busNight.SetTextureOffset("_BaseMap", new Vector2(0f, -GlassLow / (GlassHigh - GlassLow)));
            }
            return busNight;
        }

        static Texture2D BusInteriorTexture()
        {
            const string dir = "Assets/CityLife/Generated", path = dir + "/Bus_Interior_Night.png";
            Directory.CreateDirectory(dir);
            if (!File.Exists(path))
            {
                const int W = 512, H = 128;
                var px = new Color[W * H];
                Color wall = new Color(0.86f, 0.74f, 0.5f), ceil = new Color(1f, 0.97f, 0.88f), seat = new Color(0.16f, 0.12f, 0.1f);
                Color[] coats = { new Color(0.12f, 0.14f, 0.2f), new Color(0.3f, 0.12f, 0.1f), new Color(0.2f, 0.2f, 0.19f), new Color(0.32f, 0.28f, 0.2f) };
                Color[] hairs = { new Color(0.08f, 0.06f, 0.05f), new Color(0.3f, 0.2f, 0.1f), new Color(0.5f, 0.45f, 0.4f), new Color(0.12f, 0.09f, 0.07f) };
                // Who sits where: one entry per seat row (two seats a row), -1 for an empty seat.
                int[,] sitting = { { 0, -1 }, { -1, -1 }, { 2, 1 }, { -1, 3 } };
                for (int y = 0; y < H; y++)
                    for (int x = 0; x < W; x++)
                    {
                        float v = y / (float)(H - 1);
                        // Warm wall, brighter toward the ceiling, the ceiling light strip and its glow at the top.
                        Color c = Color.Lerp(wall * 0.75f, wall, v);
                        if (v > 0.9f) c = ceil;
                        else if (v > 0.8f) c = Color.Lerp(c, ceil, (v - 0.8f) / 0.1f * 0.7f);
                        if (Mathf.Abs(v - 0.74f) < 0.012f) c = new Color(0.55f, 0.55f, 0.56f);   // grab rail
                        px[y * W + x] = c;
                    }
                for (int row = 0; row < 4; row++)
                {
                    float x0 = row * W / 4f;
                    for (int st = 0; st < 2; st++)
                    {
                        float cx = x0 + W / 16f + st * W / 8f + W / 32f;
                        // Seat back: rounded top, up to 40% of the window band.
                        for (int y = 0; y < H * 0.42f; y++)
                            for (int x = Mathf.RoundToInt(cx - W * 0.026f); x <= Mathf.RoundToInt(cx + W * 0.026f); x++)
                            {
                                float dx = (x - cx) / (W * 0.026f), top = H * 0.4f - (dx * dx) * H * 0.05f;
                                if (y <= top && x >= 0 && x < W) px[y * W + x] = Color.Lerp(seat, seat * 1.6f, y / top);
                            }
                        int who = sitting[row, st];
                        if (who < 0) continue;
                        // Shoulders and head of a passenger, seen from the side through the window.
                        Color coat = coats[who], hair = hairs[who];
                        for (int y = 0; y < H; y++)
                            for (int x = 0; x < W; x++)
                            {
                                float dx = (x - cx) / W, dy = (float)y / H;
                                bool body = dy < 0.5f && Mathf.Abs(dx) < 0.03f - Mathf.Max(0f, dy - 0.42f) * 0.2f;
                                float hx = dx / 0.017f, hy = (dy - 0.6f) / 0.085f;
                                bool head = hx * hx + hy * hy < 1f;
                                if (body) px[y * W + x] = Color.Lerp(coat * 0.7f, coat, dy * 2f);
                                if (head) px[y * W + x] = (hy > 0.15f || hx < -0.3f) ? hair : new Color(0.62f, 0.46f, 0.36f);
                            }
                    }
                }
                var tex = new Texture2D(W, H, TextureFormat.RGB24, false);
                tex.SetPixels(px); tex.Apply();
                File.WriteAllBytes(path, tex.EncodeToPNG());
                UnityEngine.Object.DestroyImmediate(tex);
                AssetDatabase.ImportAsset(path);
                if (AssetImporter.GetAtPath(path) is TextureImporter ti)
                {
                    ti.wrapModeU = TextureWrapMode.Repeat;
                    ti.wrapModeV = TextureWrapMode.Clamp;
                    ti.mipmapEnabled = true;
                    ti.SaveAndReimport();
                }
            }
            return AssetDatabase.LoadAssetAtPath<Texture2D>(path);
        }

        // ------------------------------------------------------------------ city sound (B1056)

        /// <summary>The city's traffic hum (OpenGameArt "High traffic road sounds", CC0) and now and then a horn,
        /// through the sound system's ambient zones ("City" biome, stone underfoot): one zone every four blocks.</summary>
        static int CitySound(Transform root, Vector2 center, HashSet<Vector2Int> blocks)
        {
            var holder = new GameObject("City sound").transform;
            holder.SetParent(root, false);
            int n = 0;
            for (int i = -16; i <= 16; i += 4)
            for (int j = -16; j <= 16; j += 4)
            {
                int near = 0;
                for (int a = -2; a <= 2; a++) for (int b = -2; b <= 2; b++) if (blocks.Contains(new Vector2Int(i + a, j + b))) near++;
                if (near < 6) continue;
                var c = center + new Vector2(i, j) * Cell;
                GameSound.AmbientZone.Create("City", new Vector3(c.x, 0f, c.y), 220f, 90f, 3, holder);
                n++;
            }
            return n;
        }

        internal static GameObject VehicleModel(string model)
        {
            var prefab = AssetDatabase.LoadAssetAtPath<GameObject>(VehPrefabs + model + ".prefab");
            if (prefab != null) return prefab;
            // Not used by any parked car yet: have the world's builder make it.
            try
            {
                var t = Type.GetType("World.EditorTools.WorldTown") ?? AppDomain.CurrentDomain.GetAssemblies().Select(a => a.GetType("World.EditorTools.WorldTown")).FirstOrDefault(x => x != null);
                var mi = t?.GetMethod("PrefabFor", System.Reflection.BindingFlags.NonPublic | System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.Static);
                prefab = mi?.Invoke(null, new object[] { model }) as GameObject;
            }
            catch (Exception e) { Debug.LogWarning("[CityLife] vehicle " + model + ": " + e.Message); }
            if (prefab == null) Debug.LogWarning("[CityLife] vehicle model missing: " + model);
            return prefab;
        }

        // ------------------------------------------------------------------ walkers

        /// <summary>A flat patch of soft shade from Sidewalk_Wear.png (cell 0 solid, 1 on legs, 2 round), hx by hz half size.</summary>
        internal static Mesh ShadeMesh(string name, int cell, float hx, float hz)
        {
            float y0 = cell * 0.25f + 0.002f, y1 = y0 + 0.246f;
            var mesh = new Mesh { name = name };
            mesh.SetVertices(new[] { new Vector3(-hx, 0f, -hz), new Vector3(-hx, 0f, hz), new Vector3(hx, 0f, hz), new Vector3(hx, 0f, -hz) });
            mesh.SetUVs(0, new[] { new Vector2(0.505f, y0), new Vector2(0.505f, y1), new Vector2(0.999f, y1), new Vector2(0.999f, y0) });
            var c = new Color32(122, 128, 135, 255);
            mesh.SetColors(new[] { c, c, c, c });
            mesh.SetTriangles(new[] { 0, 1, 2, 0, 2, 3 }, 0);
            mesh.RecalculateBounds();
            return mesh;
        }

        /// <summary>The patch under something that moves, a little above the ground it stands on.</summary>
        internal static void UnderShade(Transform who, Mesh mesh, float up)
        {
            if (wearMat == null) return;
            var go = new GameObject("UnderShade") { layer = 2 };
            go.transform.SetParent(who, false);
            go.transform.localPosition = new Vector3(0f, up, 0f);
            go.AddComponent<MeshFilter>().sharedMesh = mesh;
            var mr = go.AddComponent<MeshRenderer>();
            mr.sharedMaterial = wearMat;
            mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            mr.receiveShadows = false;
        }

        static Mesh underQuad;
        static Material underMat;

        /// <summary>The shade under a car or a bus and the soft ring of it on the road beside it (B2065, B2321), body wide and long.</summary>
        internal static Renderer UnderBody(Transform who, Vector3 at, Vector2 body)
        {
            var shader = Shader.Find("CityLife/UnderShadow");
            if (shader == null || !shader.isSupported) { Debug.LogWarning("[CityLife] shade under cars FAIL: the CityLife/UnderShadow shader did not compile"); return null; }
            if (underQuad == null)
            {
                underQuad = new Mesh { name = "Car_UnderShadow" };
                underQuad.SetVertices(new[] { new Vector3(-0.5f, 0f, -0.5f), new Vector3(-0.5f, 0f, 0.5f), new Vector3(0.5f, 0f, 0.5f), new Vector3(0.5f, 0f, -0.5f) });
                underQuad.SetUVs(0, new[] { new Vector2(0f, 0f), new Vector2(0f, 1f), new Vector2(1f, 1f), new Vector2(1f, 0f) });
                underQuad.SetTriangles(new[] { 0, 1, 2, 0, 2, 3 }, 0);
                underQuad.RecalculateNormals(); underQuad.RecalculateBounds();
            }
            if (underMat == null) underMat = new Material(shader) { name = "Car_UnderShadow" };
            var go = new GameObject("UnderShadow") { layer = 2 };
            go.transform.SetParent(who, false);
            go.transform.localPosition = at;
            go.transform.localScale = new Vector3(body.x + 1.8f, 1f, body.y + 1.8f);      // the shader's ring is 0.9 m wide
            go.AddComponent<MeshFilter>().sharedMesh = underQuad;
            var mr = go.AddComponent<MeshRenderer>();
            mr.sharedMaterial = underMat;
            mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            mr.receiveShadows = false;
            mr.lightProbeUsage = UnityEngine.Rendering.LightProbeUsage.Off;
            return mr;
        }

        static CityWalker[] BuildWalkers(Transform root)
        {
            People.EditorTools.PeopleBuilder.EnsureBuilt();
            string dir = People.EditorTools.PeopleBuilder.PrefabDir;
            var bodies = Bodies.Select(b => AssetDatabase.LoadAssetAtPath<GameObject>($"{dir}/Background_{b}.prefab")).Where(p => p != null).ToList();
            if (bodies.Count == 0) { Debug.LogWarning("[CityLife] no background bodies"); return new CityWalker[0]; }
            var list = new List<CityWalker>();
            Mesh underfoot = null;
            var seen = new Dictionary<GameObject, int>();
            var rnd = new System.Random(1051);
            for (int k = 0; k < WalkerPool; k++)
            {
                var prefab = bodies[k % bodies.Count];
                var go = (GameObject)PrefabUtility.InstantiatePrefab(prefab, root);
                PrefabUtility.UnpackPrefabInstance(go, PrefabUnpackMode.Completely, InteractionMode.AutomatedAction);
                go.name = "CityWalker_" + (k + 1) + "_" + prefab.name.Replace("Background_", "");
                go.transform.localPosition = new Vector3(k * 2f, 0f, 12f);
                // Not one of the townsfolk: no strolling about a home spot, no talk, no hours of their own.
                foreach (var mb in go.GetComponents<MonoBehaviour>())
                {
                    if (mb == null) continue;
                    string n = mb.GetType().FullName;
                    if (n == "People.PersonWander" || n == "People.PersonInfo" || n == "People.MerWander") UnityEngine.Object.DestroyImmediate(mb);
                }
                foreach (var c in go.GetComponentsInChildren<Collider>(true)) UnityEngine.Object.DestroyImmediate(c);
                seen.TryGetValue(prefab, out int copy); seen[prefab] = copy + 1;
                if (copy % 3 != 0) People.EditorTools.CastPlacer.Outfit(go, "v" + (copy % 3));
                bool child = prefab.name.Contains("_Child_");
                go.transform.localScale = Vector3.one * (1f + ((float)rnd.NextDouble() * 2f - 1f) * (child ? 0.06f : 0.045f));
                var tint = go.AddComponent<People.PersonTint>();
                tint.hair = (float)rnd.NextDouble() * 2f - 1f;
                var cap = go.AddComponent<CapsuleCollider>();
                cap.center = new Vector3(0f, 0.88f, 0f);
                cap.height = 1.76f;
                cap.radius = 0.26f;
                var rb = go.AddComponent<Rigidbody>();
                rb.isKinematic = true;
                rb.useGravity = false;
                go.layer = 2;
                foreach (var smr in go.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.updateWhenOffscreen = false;
                var w = go.AddComponent<CityWalker>();
                w.child = child;
                CityCarryBuild.Give(go, prefab.name, child, rnd, Carries.TryGetValue(k, out string thing) ? thing : null);   // a bag, briefcase or coffee (B1168)
                if (child) { CityCarryBuild.Treat(go, list.Count(o => o.child)); CityCarryBuild.Scooter(go, list.Count(o => o.child)); }
                if (!child && w.push == null) CityCarryBuild.Umbrella(go, list.Count);      // for the rain (B2503)
                go.SetActive(false);
                list.Add(w);
                // The soft shade at the feet, which goes along with them (B2103): in a street's shadow people had none.
                UnderShade(go.transform, underfoot ??= ShadeMesh("City_Underfoot", 2, 0.42f, 0.42f), 0.02f);
            }
            Debug.Log($"[CityLife] {list.Count} walkers built from {bodies.Count} bodies");
            return list.ToArray();
        }

        // ------------------------------------------------------------------ kids at play (B1416)

        // Little groups of children, each with a grown-up close by, who stay round one spot by day (PersonWander keeps
        // them there and sends them home in the evening): on the lawns round the Central Park Pavilion, and in front of
        // the Public Library and the City Museum. (x, z, children, grown-ups)
        static readonly Vector4[] PlaySpots =
        {
            new Vector4(3709f + CityLawnParks.PlayEast, 3609f, 6, 1), new Vector4(3709f + CityLawnParks.PlayEast + 10.5f, 3610.2f, 2, 1), new Vector4(3730f, 3545f, 2, 1),
            new Vector4(3598f, 3612f, 2, 1), new Vector4(3820f, 3538f, 2, 1),
        };
        // Where the children at the playground (the first spot) stand: by the swings, at the foot of the slide ladder,
        // at an end of the seesaw and in the sandbox; the grown-up stands back where they can see them all.
        static readonly Vector3[] PlayAt = { new Vector3(-4.1f, 0f, -0.6f), new Vector3(-2.5f, 0f, -0.6f), new Vector3(-1.1f, 0f, 3.1f),
            new Vector3(1.5f, 0f, 3.1f), new Vector3(2.8f, 0f, -2.0f), new Vector3(-0.3f, 0f, -2.9f), new Vector3(-4.1f, 0f, -0.6f - CityPlay.PushStand) };
        // The second spot's two children throw a ball to each other on the lawn east of the playground (B2446; they stood about by the
        // park's south side): this far either way from its middle, with the grown-up off to one side of the throw.
        static readonly Vector3 CatchLine = new Vector3(0.64f, 0f, 0.768f) * 2.6f, CatchWatch = new Vector3(0.768f, 0f, -0.64f) * 3.1f;
        static readonly string[] KidBodies = { "Female_Child_01", "Male_Child_01", "Female_Child_02", "Male_Child_02" };
        // In long pants and flat shoes: a narrow skirt and pumps don't suit wood chips, and the one who pushes stands with a foot ahead (B2549).
        static readonly string[] ParentBodies = { "Female_Adult_01", "Male_Adult_09", "Female_Adult_09", "Male_Adult_17", "Female_Adult_17" };
        public const string KidsRoot = "CityKids";

        static int PlayKids(Transform world)
        {
            string dir = People.EditorTools.PeopleBuilder.PrefabDir;
            GameObject Load(string b) => AssetDatabase.LoadAssetAtPath<GameObject>($"{dir}/Background_{b}.prefab");
            var parent = world != null ? world : null;
            var root = new GameObject(KidsRoot).transform;
            root.SetParent(parent, false);
            root.position = new Vector3(3709f, 0f, 3561f);
            var rnd = new System.Random(1416);
            int placed = 0, kid = 0, grown = 0;
            Vector3 pc = new Vector3(PlaySpots[0].x, 0f, PlaySpots[0].y);
            CityPlay play = Ground(ref pc) ? CityPlayground.Build(root, pc) : null;
            // A trash can beside the playground, off the pad's east edge (B1986), where nothing else stands.
            if (play != null)
            {
                Vector3 can = pc + new Vector3(6.6f, 0f, 2.2f);
                if (Ground(ref can) && Clear(can + Vector3.up * 1.1f, new Vector3(0.6f, 0.9f, 0.6f), Quaternion.identity))
                    PlaceProp("Prop_Bin", 0.32f, 0.94f, can, Quaternion.identity, play.transform, "PlaygroundBin");
            }
            var swingKids = new List<Animator>(); var seesawKids = new List<Animator>(); var catchKids = new List<Animator>();
            for (int si = 0; si < PlaySpots.Length; si++)
            {
                var sp = PlaySpots[si];
                Vector3 c = new Vector3(sp.x, 0f, sp.y);
                float ang0 = (float)rnd.NextDouble() * Mathf.PI * 2f;
                for (int k = 0; k < (int)sp.z + (int)sp.w; k++)
                {
                    bool child = k < (int)sp.z;
                    var prefab = child ? Load(KidBodies[kid++ % KidBodies.Length]) : Load(ParentBodies[grown++ % ParentBodies.Length]);
                    if (prefab == null) continue;
                    // A close little group: children within a couple of steps of each other, the grown-up just beside them.
                    float ang = ang0 + k * 2.1f + (float)rnd.NextDouble() * 0.6f, r = child ? 0.7f + (float)rnd.NextDouble() * 0.6f : 1.9f;
                    Vector3 p = si == 0 && k < PlayAt.Length ? c + PlayAt[k] : si == 1 ? c + (k == 0 ? CatchLine : k == 1 ? -CatchLine : CatchWatch) : c + new Vector3(Mathf.Cos(ang), 0f, Mathf.Sin(ang)) * r;
                    if (!Ground(ref p)) continue;
                    var go = (GameObject)PrefabUtility.InstantiatePrefab(prefab, root);
                    PrefabUtility.UnpackPrefabInstance(go, PrefabUnpackMode.Completely, InteractionMode.AutomatedAction);
                    go.name = "CityKid_" + (placed + 1) + "_" + prefab.name.Replace("Background_", "");
                    float yaw = Mathf.Atan2(c.x - p.x, c.z - p.z) * Mathf.Rad2Deg + (float)rnd.NextDouble() * 60f - 30f;
                    go.transform.SetPositionAndRotation(p, Quaternion.Euler(0f, yaw, 0f));
                    go.transform.localScale = Vector3.one * (1f + ((float)rnd.NextDouble() * 2f - 1f) * (child ? 0.06f : 0.045f));
                    // Each of those who share a body has other clothes, and children other hair or another headscarf (B2455): all eight
                    // at the playground and beside it look different.
                    int look = (child ? (kid - 1) / KidBodies.Length : (grown - 1) / ParentBodies.Length) % 3;
                    if (look > 0) People.EditorTools.CastPlacer.Outfit(go, "v" + look);
                    var tint = go.AddComponent<People.PersonTint>();
                    tint.hair = (float)rnd.NextDouble() * 2f - 1f;
                    var w = go.GetComponent<People.PersonWander>();
                    // At the playground: two on the swings, two on the seesaw and one on the slide, moved by CityPlay;
                    // one kneels in the sandbox and digs (B2511), and the grown-up pushes a swing (B2518).
                    if (si == 0 && play != null && child && k < 6)
                    {
                        if (w != null) UnityEngine.Object.DestroyImmediate(w);
                        w = null;
                        var an = go.GetComponent<Animator>();
                        an.applyRootMotion = false;
                        an.cullingMode = AnimatorCullingMode.AlwaysAnimate;
                        if (k < 2) swingKids.Add(an); else if (k < 4) seesawKids.Add(an); else if (k == 4) play.slideKid = an; else play.digKid = an;
                    }
                    // The grown-up stands behind the first swing and pushes (B2518).
                    if (si == 0 && play != null && !child && play.pusher == null)
                    {
                        if (w != null) UnityEngine.Object.DestroyImmediate(w);
                        w = null;
                        var an = go.GetComponent<Animator>();
                        an.applyRootMotion = false;
                        an.cullingMode = AnimatorCullingMode.AlwaysAnimate;
                        go.transform.rotation = Quaternion.identity;
                        play.pusher = an;
                    }
                    if (si == 1 && play != null && child)
                    {
                        if (w != null) UnityEngine.Object.DestroyImmediate(w);
                        w = null;
                        var an = go.GetComponent<Animator>();
                        an.applyRootMotion = false;
                        an.cullingMode = AnimatorCullingMode.AlwaysAnimate;
                        go.transform.rotation = Quaternion.LookRotation(k == 0 ? -CatchLine : CatchLine, Vector3.up);
                        catchKids.Add(an);
                    }
                    if (w != null)
                    {
                        // Children run about a wider patch; the grown-up keeps near and watches.
                        w.radius = child ? (si == 0 ? 0.6f : 1.6f) : 1.2f;
                        w.hours = People.PersonWander.HoursFor(child ? "" : "background", child, 1416 + placed);
                        if (!child) w.hours = new Vector2(w.hours.x, Mathf.Min(w.hours.y, 18.5f));
                    }
                    placed++;
                }
            }
            if (play != null) CityPlayground.Solid(play.transform);
            if (play != null) { play.swingKids = swingKids.ToArray(); play.seesawKids = seesawKids.ToArray(); play.catchKids = catchKids.ToArray(); }
            if (play != null && (play.digKid == null || play.digShovel == null)) Debug.LogWarning("[CityLife] sandbox FAIL: nobody digs in it");
            if (play != null && play.pusher == null) Debug.LogWarning("[CityLife] swings FAIL: no parent pushes");
            if (play != null && catchKids.Count == 2)
            {
                // The ball: dull red rubber, as school playgrounds have.
                var skin = new CityPlayground.Kit();
                var ring = Enumerable.Range(0, 13).Select(i => new Vector2(Mathf.Sin(i * Mathf.PI / 12f), -Mathf.Cos(i * Mathf.PI / 12f)) * CityPlay.BallRadius).ToArray();
                Bell(skin, Vector3.zero, Vector3.up, ring, 20);
                for (int i = 0; i < skin.v.Count; i++) skin.n[i] = skin.v[i].normalized;
                var rubber = new Material(Shader.Find("Universal Render Pipeline/Lit")) { name = "Play_Ball" };
                rubber.SetColor("_BaseColor", new Color(0.56f, 0.13f, 0.10f)); rubber.SetFloat("_Smoothness", 0.38f);
                var ball = new GameObject("CityKidsBall") { layer = 2 }.transform;
                ball.SetParent(play.transform, false);
                ball.position = catchKids[0].transform.position + catchKids[0].transform.forward * 0.3f + Vector3.up * 0.8f;
                skin.Add(ball, "Ball", rubber);
                play.ball = ball;
            }
            else Debug.LogWarning("[CityLife] catch FAIL: no playground, or no room for the two children on the lawn beside it");
            return placed;
        }

        /// <summary>Lawn or paving under p: the highest hit that isn't a roof or awning (more than 1.5 m above the
        /// city paving), so a child never stands on top of something.</summary>
        static bool Ground(ref Vector3 p)
        {
            float best = float.NegativeInfinity;
            foreach (var h in Physics.RaycastAll(new Vector3(p.x, 80f, p.z), Vector3.down, 120f, ~0, QueryTriggerInteraction.Ignore))
            {
                if (h.collider.GetComponentInParent<Animator>() != null) continue;
                if (h.point.y > 36.4f) continue;
                if (h.point.y > best) best = h.point.y;
            }
            if (float.IsNegativeInfinity(best)) return false;
            p.y = best;
            return true;
        }

        // ------------------------------------------------------------------ CI stills

        /// <summary>city-life-street.png (eye level along a downtown street), city-life-crossing.png (over a crossing)
        /// and city-life-rider.png (a rider at the curb with traffic): cars, walkers and a rider posed on the street
        /// map, then everything is put back where it was.</summary>
        /// <summary>city-life-bench.png, city-life-rack.png and city-life-cafe.png (B2039, B2041): the bench, bike rack and
        /// cafe table nearest the city center, each seen from the sidewalk a few meters off at eye height (the cafe set from
        /// along its wall, so the sidewalk and street show behind it and not a blank wall, B2076).</summary>
        public static void SidewalkShots(string dir, Action<Camera, string> render)
        {
            var cl = UnityEngine.Object.FindFirstObjectByType<CityLife>(FindObjectsInactive.Include);
            var cam = Camera.main;
            if (cl == null || cam == null) return;
            var shots = new (string file, string prefix, float back, float side)[] { ("city-life-bench.png", "StreetBench_", -3.6f, 1.4f), ("city-life-rack.png", "StreetRack_", -3.2f, 1.2f), ("city-life-cafe.png", "CafeTable_", 1.9f, 3.9f) };
            var keepPos = cam.transform.position; var keepRot = cam.transform.rotation; float keepFov = cam.fieldOfView;
            var all = cl.GetComponentsInChildren<Transform>(true);
            Vector3 mid = new Vector3(cl.center.x, cl.walkY, cl.center.y);
            var bikesAt = all.Where(t => t.name.StartsWith("StreetBike_")).Select(t => t.position).ToArray();       // the rack still shows one in use (B2226)
            try
            {
                foreach (var (file, prefix, back, side) in shots)
                {
                    string path = Path.Combine(dir, file);
                    if (!Ranch.EditorTools.ShotFilter.Draw(path)) continue;
                    bool tables = prefix == "CafeTable_";
                    // The cafe still shows a table with its umbrella where there is one, and guests in the chairs (B2130); the
                    // bench still shows one that someone rests on (B2351).
                    var guests = tables || prefix == "StreetBench_" ? cl.GetComponentInChildren<CityCafe>(true) : null;
                    var rested = new HashSet<Transform>(guests != null ? guests.chairs.Where(c => c != null).Select(c => c.model) : new Transform[0]);
                    var it = all.Where(t => t.name.StartsWith(prefix)).OrderBy(t => (t.position - mid).sqrMagnitude + (tables && t.Find("CafeUmbrella") == null ? 1e7f : 0f)
                                                                         + (prefix == "StreetRack_" && !bikesAt.Any(b => (b - t.position).sqrMagnitude < 2.5f) ? 1e7f : 0f)
                                                                         + (prefix == "StreetBench_" && !rested.Contains(t) ? 1e7f : 0f)).FirstOrDefault();
                    if (it == null) { Debug.LogWarning($"[CityLife] {file}: nothing named {prefix}* to show"); continue; }
                    Vector3 f = CityLife.Flat(it.forward).normalized, r = new Vector3(f.z, 0f, -f.x);
                    cam.transform.position = it.position + f * back + r * side + Vector3.up * 1.6f;
                    cam.transform.rotation = Quaternion.LookRotation(it.position + Vector3.up * (tables ? 1.05f : 0.5f) - cam.transform.position, Vector3.up);
                    cam.fieldOfView = 55f;
                    var baked = new List<GameObject>(); var hidden = new List<SkinnedMeshRenderer>();
                    try
                    {
                        FillStreet(cl, it.position);
                        if (guests != null)
                        {
                            guests.FillAround(it.position);
                            foreach (var g in guests.guests) if (g != null && g.gameObject.activeSelf) BakeSkins(g, baked, hidden);
                        }
                        render(cam, path);
                    }
                    finally
                    {
                        foreach (var b in baked) { UnityEngine.Object.DestroyImmediate(b.GetComponent<MeshFilter>().sharedMesh); UnityEngine.Object.DestroyImmediate(b); }
                        foreach (var h in hidden) if (h != null) h.enabled = true;
                        if (guests != null) guests.ClearAll();
                        ClearStreet(cl);
                    }
                }
                GardenShot(cl, cam, dir, render, mid);
                CarriageShot(cl, cam, dir, render);
            }
            finally { cam.transform.SetPositionAndRotation(keepPos, keepRot); cam.fieldOfView = keepFov; }
            SignalShots(cl, cam, dir, render, all, mid);
        }

        /// <summary>city-life-garden.png (B2155): the lot garden nearest the city center with a lawn, from its path at eye height.</summary>
        static void GardenShot(CityLife cl, Camera cam, string dir, Action<Camera, string> render, Vector3 mid)
        {
            string path = Path.Combine(dir, "city-life-garden.png");
            if (!Ranch.EditorTools.ShotFilter.Draw(path)) return;
            FillStreet(cl, mid);
            try
            {
                var it = cl.GetComponentsInChildren<Transform>().Where(t => t.name.StartsWith("CityGarden_") && t.Find("Garden_A_Lawn") != null).OrderBy(t => (t.position - mid).sqrMagnitude).FirstOrDefault();
                if (it == null) { Debug.LogWarning("[CityLife] city-life-garden: no garden to show"); return; }
                // In from the street on the lot's outer side, looking over the bowl toward the building behind it.
                var block = Grid(cl.center, it.position.x, it.position.z);
                float out_ = Mathf.Sign(it.position.z - (cl.center.y + block.y * Cell));
                cam.transform.position = it.position + new Vector3(0.9f, 1.6f, out_ * 12.6f);
                cam.transform.rotation = Quaternion.LookRotation(it.position + Vector3.up * 0.9f - cam.transform.position, Vector3.up);
                cam.fieldOfView = 58f;
                render(cam, path);
            }
            finally { ClearStreet(cl); }
        }

        /// <summary>city-life-carriage.png (B2430): a carriage waiting beside Central Park with its horse and driver, from the sidewalk ahead.</summary>
        static void CarriageShot(CityLife cl, Camera cam, string dir, Action<Camera, string> render)
        {
            string path = Path.Combine(dir, "city-life-carriage.png");
            if (!Ranch.EditorTools.ShotFilter.Draw(path)) return;
            var places = CityCarriageBuild.Places(cl);
            if (places == null || places.spots.Length == 0) { Debug.LogWarning("[CityLife] city-life-carriage: no carriage to show"); return; }
            FillStreet(cl, places.spots[0]);
            try
            {
                var turn = Quaternion.Euler(0f, places.yaws[0], 0f);
                cam.transform.position = places.spots[0] + turn * new Vector3(4.6f, 1.75f, 6.4f);
                cam.transform.rotation = Quaternion.LookRotation(places.spots[0] + turn * new Vector3(0.1f, 1.0f, 0.3f) - cam.transform.position, Vector3.up);
                cam.fieldOfView = 50f;
                render(cam, path);
            }
            finally { ClearStreet(cl); }
        }

        /// <summary>Stills of a traffic signal (B2056): from a driver's seat in the lane coming in, and from the corner across
        /// the street, where people wait to cross.</summary>
        static void SignalShots(CityLife cl, Camera cam, string dir, Action<Camera, string> render, Transform[] all, Vector3 mid)
        {
            var pole = all.Where(t => t.name.StartsWith("TrafficSignal_") && !t.name.EndsWith("_near")).OrderBy(t => (t.position - mid).sqrMagnitude).FirstOrDefault();
            if (pole == null) { Debug.LogWarning("[CityLife] city-life-signal: no traffic signal to show"); return; }
            Vector3 u = pole.forward, rr = pole.right, p = pole.position;
            var keepPos = cam.transform.position; var keepRot = cam.transform.rotation; float keepFov = cam.fieldOfView;
            var baked = new List<GameObject>();
            var hidden = new List<SkinnedMeshRenderer>();
            var stood = cl.walkers.Where(w => w != null).Select(w => (w, w.transform.position, w.transform.rotation, w.gameObject.activeSelf)).ToList();
            try
            {
                FillStreet(cl, p);                      // parked cars at the curbs (B2065)
                // People on the corners round the signal (B2168), clear of the three cameras.
                StillCrowd(cl, p, new[] { (3f, 4f), (4f, 13f), (3f, 26f), (14f, 3f), (27f, 3f), (41f, 3f), (-22f, 3f), (-34f, 3f), (16f, -14f), (30f, -14f), (3f, -28f) }
                    .Select(o => p + u * o.Item1 + rr * o.Item2).ToArray(), baked, hidden, "signal");
                var views = new (string file, Vector3 at, Vector3 look)[]
                {
                    ("city-life-signal.png", p - u * 34f - rr * 6.1f + Vector3.up * 1.3f, p + Vector3.up * 4.2f - rr * 3f),
                    // from the sidewalk across the street, at an angle to the heads (build 3748 looked at them edge-on)
                    ("city-life-signal-corner.png", p - u * 9f - rr * 12f + Vector3.up * 1.6f, p + Vector3.up * 3.2f - rr * 2f),
                    // the two heads a driver at the stop line looks at, near enough for the full pole and its hoods (B2074)
                    ("city-life-signal-head.png", p - u * 15f - rr * 4.4f + Vector3.up * 1.5f, p + Vector3.up * 4.4f - rr * 3.6f),
                };
                foreach (var (file, at, look) in views)
                {
                    string path = Path.Combine(dir, file);
                    if (!Ranch.EditorTools.ShotFilter.Draw(path)) continue;
                    cam.transform.SetPositionAndRotation(at, Quaternion.LookRotation(look - at, Vector3.up));
                    cam.fieldOfView = 50f;
                    render(cam, path);
                }
            }
            finally
            {
                ClearStreet(cl);
                Unbake(baked, hidden);
                foreach (var (w, at, turn, on) in stood) { w.transform.SetPositionAndRotation(at, turn); w.gameObject.SetActive(on); }
                cam.transform.SetPositionAndRotation(keepPos, keepRot);
                cam.fieldOfView = keepFov;
            }
        }

        /// <summary>The day's fill light of the city streets (B2132) for one picture: the game's clock sets it, and no clock runs
        /// for the stills. Only over the scene's own daylight, so not at night, in a hall or in the bright look, which light
        /// themselves. Call the result when the picture is taken.</summary>
        public static Action StreetLight(Camera cam)
        {
            Color sky = RenderSettings.ambientSkyColor, side = RenderSettings.ambientEquatorColor, ground = RenderSettings.ambientGroundColor;
            var cl = cam != null ? UnityEngine.Object.FindFirstObjectByType<CityLife>(FindObjectsInactive.Include) : null;
            float k = cl != null && cl.nodes.Length > 0 ? cl.DayFill(cam.transform.position) : 0f;
            bool day = RenderSettings.ambientMode == UnityEngine.Rendering.AmbientMode.Trilight && !global::Style.StyleLook.On
                       && Mathf.Abs(sky.r - Ranch.RanchClock.DaySky.r) + Mathf.Abs(sky.g - Ranch.RanchClock.DaySky.g) + Mathf.Abs(sky.b - Ranch.RanchClock.DaySky.b) < 0.02f;      // RanchSceneBuilder's day
            float red = cam != null ? Ranch.RanchClock.RedLand(cam.transform.position) : 0f;       // the red canyon's own day light (B1984)
            var mist = cam != null ? UnityEngine.Object.FindFirstObjectByType<global::World.ForestMist>() : null;
            float wood = mist != null ? mist.Under(cam.transform.position) : 0f;                        // and the deep wood's
            if (day && k <= 0f && red + wood > 0f)
            {
                Ranch.RanchClock.MoreFill(Ranch.RanchClock.RedDaySky, Ranch.RanchClock.RedDaySide, Ranch.RanchClock.RedDayGround, red);
                Ranch.RanchClock.MoreFill(Ranch.RanchClock.WoodDaySky, Ranch.RanchClock.WoodDaySide, Ranch.RanchClock.WoodDayGround, wood);
                return () => { RenderSettings.ambientSkyColor = sky; RenderSettings.ambientEquatorColor = side; RenderSettings.ambientGroundColor = ground; };
            }
            if (k <= 0f || !day) return () => { };
            RenderSettings.ambientSkyColor = sky * Color.Lerp(Color.white, Ranch.RanchClock.StreetDaySky, k);
            RenderSettings.ambientEquatorColor = side * Color.Lerp(Color.white, Ranch.RanchClock.StreetDaySide, k);
            RenderSettings.ambientGroundColor = ground * Color.Lerp(Color.white, Ranch.RanchClock.StreetDayGround, k);
            var clock = UnityEngine.Object.FindFirstObjectByType<Ranch.RanchClock>();
            var sun = clock != null ? clock.GetComponent<Light>() : null;
            float power = sun != null ? sun.intensity : 0f, shadow = sun != null ? sun.shadowStrength : 0f;
            if (sun != null)
            {
                sun.intensity = power * Mathf.Lerp(1f, Ranch.RanchClock.StreetDaySun, k);                        // B2302
                sun.shadowStrength = Mathf.Lerp(shadow, Ranch.RanchClock.StreetShadow, k);
            }
            return () =>
            {
                RenderSettings.ambientSkyColor = sky; RenderSettings.ambientEquatorColor = side; RenderSettings.ambientGroundColor = ground;
                if (sun != null) { sun.intensity = power; sun.shadowStrength = shadow; }
            };
        }

        public static void Shots(string dir, Action<Camera, string> render)
        {
            var cl = UnityEngine.Object.FindFirstObjectByType<CityLife>(FindObjectsInactive.Include);
            var cam = Camera.main;
            if (cl == null || cam == null || cl.nodes.Length == 0) { Debug.Log("[CityLife] stills skipped"); return; }
            var lawns = new List<Terrain>();
            string[] names = { "city-life-street.png", "city-life-crossing.png", "city-life-rider.png", "city-life-bus.png", "city-life-shelter.png", "city-life-kids.png", "city-life-kids-before.png", "city-life-swings.png",
                "city-life-ride-before.png", "city-life-ride-button.png", "city-life-ride-list.png", "city-life-ride-outside.png", "city-life-ride-window.png" };
            if (!names.Any(n => Ranch.EditorTools.ShotFilter.Want(Path.Combine(dir, n)))) return;
            // The crossing nearest the city center with streets on all four sides.
            int node = -1; float best = float.MaxValue;
            var deg = new int[cl.nodes.Length];
            for (int s = 0; s < cl.segA.Length; s++) { deg[cl.segA[s]]++; deg[cl.segB[s]]++; }
            for (int i = 0; i < cl.nodes.Length; i++)
            {
                if (deg[i] < 4) continue;
                float d = (new Vector2(cl.NodePos(i).x, cl.NodePos(i).z) - cl.center).sqrMagnitude;
                if (d < best) { best = d; node = i; }
            }
            if (node < 0) node = 0;
            var keep = new List<(Transform t, Vector3 p, Quaternion r, bool on)>();
            void Keep(Component c) => keep.Add((c.transform, c.transform.position, c.transform.rotation, c.gameObject.activeSelf));
            foreach (var c in cl.cars) if (c != null) Keep(c);
            foreach (var b in cl.bikes) if (b != null) Keep(b);
            foreach (var w in cl.walkers) if (w != null) Keep(w);
            var keepPos = cam.transform.position; var keepRot = cam.transform.rotation; float keepFov = cam.fieldOfView;
            var baked = new List<GameObject>();
            CityCafe watchers = null;
            var hidden = new List<SkinnedMeshRenderer>();
            Travelers.TravelerHorse horse = null;
            var braked = new List<GameObject>();
            var roads = UnityEngine.Object.FindFirstObjectByType<Travelers.TravelerRoads>(FindObjectsInactive.Include);
            if (roads != null && roads.pool.Length > 0) { horse = roads.pool[roads.pool.Length - 1]; if (horse != null) Keep(horse); }
            try
            {
                var streets = Enumerable.Range(0, cl.segA.Length).Where(s => cl.segA[s] == node || cl.segB[s] == node).ToList();
                // Cars: on each street into the crossing, one waiting at the line and one further back; and one leaving.
                int ci = 0;
                foreach (int s in streets)
                {
                    int other = cl.Other(s, node);
                    for (int k = 0; k < 2 && ci < cl.cars.Length; k++)
                    {
                        var car = cl.cars[ci++];
                        if (car == null) continue;
                        car.gameObject.SetActive(true);
                        float len = Vector3.Distance(cl.NodePos(other), cl.NodePos(node)) - 2f * CityLife.StopBack;
                        // waiting with its front at the stop line and its brake lamps lit (B2056, B2058)
                        if (k == 0)
                        {
                            car.Pose(cl, other, node, len - Mathf.Max(0.8f, car.halfLength - 0.2f) - (streets.IndexOf(s) % 2) * 9f);
                            if (car.brakes != null) { car.brakes.SetActive(true); braked.Add(car.brakes); }
                        }
                        else car.Pose(cl, node, other, 6f + streets.IndexOf(s) * 5f);
                    }
                }
                // Two people on bicycles on the first street (B2392): one riding off, one coming in behind the mounted officer.
                for (int k = 0; k < 2 && k < cl.bikes.Length && streets.Count > 0; k++)
                {
                    var bike = cl.bikes[k];
                    if (bike == null) continue;
                    int far = cl.Other(streets[0], node);
                    bike.gameObject.SetActive(true);
                    if (k == 0) bike.Pose(cl, node, far, 13f);
                    else bike.Pose(cl, far, node, Vector3.Distance(cl.NodePos(far), cl.NodePos(node)) - 2f * CityLife.StopBack - 25f);
                    var rider = bike.GetComponent<CityCyclist>();
                    rider.Still(25f + 110f * k, 0f);
                    BakeSkins(rider.GetComponentInChildren<Animator>(true), baked, hidden);
                }
                // Townsfolk placed by the people builder (shop staff, the city's standing cast) don't animate in the
                // editor either: stand them in their idle so none shows the bind pose with arms held out.
                PoseCast(cl.NodePos(node), baked, hidden);
                // Parked cars at the curbs around the crossing (B2065); nothing moves them in the editor.
                FillStreet(cl, cl.NodePos(node));
                // Walkers on the sidewalks of the four blocks round the crossing.
                Vector3 c0 = cl.NodePos(node);
                var near = Enumerable.Range(0, cl.walkA.Length).Where(e => !cl.walkCross[e] &&
                    (CityLife.Flat(Vector3.Lerp(cl.CornerPos(cl.walkA[e]), cl.CornerPos(cl.walkB[e]), 0.5f) - c0).magnitude < 60f)).ToList();
                var rnd = new System.Random(1051);
                int wi = 0;
                CityWalker grownUp = null;
                for (int k = 0; k < 24 && near.Count > 0 && wi < cl.walkers.Length; k++)
                {
                    var w = cl.walkers[wi++];
                    if (w == null) continue;
                    if (w.child && grownUp != null)
                    {
                        // Children walk beside a parent (B1416).
                        w.gameObject.SetActive(true);
                        w.Follow(grownUp);
                        w.leader = null; grownUp.follower = null;
                        Bake(w.GetComponent<Animator>(), (float)rnd.NextDouble(), baked, hidden);
                        grownUp = null;
                        continue;
                    }
                    if (w.child) continue;
                    grownUp = w;
                    int e = near[k % near.Count];
                    bool fwd = rnd.Next(2) == 0;
                    // Nearer the crossing end of each side, where the camera looks.
                    float t = 0.55f + (float)rnd.NextDouble() * 0.4f;
                    int a = cl.walkA[e], b = cl.walkB[e];
                    if ((cl.CornerPos(a) - c0).sqrMagnitude < (cl.CornerPos(b) - c0).sqrMagnitude) { int x = a; a = b; b = x; }
                    if (!fwd) { int x = a; a = b; b = x; t = 1f - t; }
                    w.gameObject.SetActive(true);
                    PoseApart(cl, w, a, b, t);
                    Bake(w.GetComponent<Animator>(), (float)rnd.NextDouble(), baked, hidden);
                }
                // Two people stopped on the sidewalk for a chat, one talking and one listening.
                while (wi + 1 < cl.walkers.Length && (cl.walkers[wi]?.push != null || cl.walkers[wi + 1]?.push != null)) wi++;            // not with a stroller between them
                if (near.Count > 2 && wi + 1 < cl.walkers.Length)
                {
                    var p1 = cl.walkers[wi++]; var p2 = cl.walkers[wi++];
                    if (p1 != null && p2 != null && !p1.child && !p2.child)
                    {
                        int e = near[2];
                        int a = cl.walkA[e], b = cl.walkB[e];
                        if ((cl.CornerPos(a) - c0).sqrMagnitude < (cl.CornerPos(b) - c0).sqrMagnitude) { int x = a; a = b; b = x; }
                        float len = Vector3.Distance(cl.CornerPos(a), cl.CornerPos(b));
                        p1.gameObject.SetActive(true); p2.gameObject.SetActive(true);
                        p1.Pose(cl, a, b, 0.8f); p2.Pose(cl, a, b, 0.8f + 1.15f / Mathf.Max(1f, len));
                        CityWalker.PoseChat(p1, p2);
                        Bake(p1.GetComponent<Animator>(), 0.3f, baked, hidden, "Talk");
                        Bake(p2.GetComponent<Animator>(), 0.6f, baked, hidden, "Listen");
                    }
                }
                PoseDogs(cl, c0, baked, hidden);
                // The crews of the street repairs in sight (B2395).
                foreach (var crew in cl.GetComponentsInChildren<CityCrew>())
                {
                    crew.Show(true);
                    Bake(crew.digger, 0.35f, baked, hidden, "Listen");
                    Bake(crew.other, 0.55f, baked, hidden, "Talk");
                }
                foreach (var b in cl.GetComponentsInChildren<CityBusker>())                // and the musician (B2536)
                {
                    if (!b.Ready) continue;
                    b.Show(true); b.Place();
                    BakeSkins(b.player.GetComponent<Animator>(), baked, hidden);
                }
                // The cafe's people around the crossing too: on benches, at a cafe table or a pretzel cart (B2384), until the next place needs them.
                var around = new List<GameObject>(); var aroundSkins = new List<SkinnedMeshRenderer>();
                var cafe = cl.GetComponentInChildren<CityCafe>(true);
                if (cafe != null)
                {
                    cafe.FillAround(c0);
                    foreach (var g in cafe.guests) if (g != null && g.gameObject.activeSelf) BakeSkins(g, around, aroundSkins);
                }
                CityCar shotBus = cl.cars.Take(ci).FirstOrDefault(c => c != null && c.bus && c.gameObject.activeSelf);
                // The bus drawn up at the curb of the stop nearest the crossing, with two people stepping up to its front
                // door (B1059, B2181; they used to walk out to it in the road).
                int busStop = -1;
                void AtTheStop()
                {
                    if (shotBus == null || cl.busStops.Length == 0) return;
                    float bd = float.MaxValue;
                    for (int i = 0; i < cl.busStops.Length; i++)
                    {
                        float dd = (cl.busStops[i] - new Vector2(c0.x, c0.z)).sqrMagnitude;
                        if (dd < bd) { bd = dd; busStop = i; }
                    }
                    Vector3 sd = new Vector3(cl.busStopDir[busStop].x, 0f, cl.busStopDir[busStop].y), sr = new Vector3(sd.z, 0f, -sd.x);
                    Vector3 stop = new Vector3(cl.busStops[busStop].x, cl.roadY, cl.busStops[busStop].y);      // 7.2 m from the street's middle
                    shotBus.transform.SetPositionAndRotation(stop - sr * (7.2f - CityLife.BusOff) - sd * 3f, Quaternion.LookRotation(sd, Vector3.up));
                    Vector3 door = shotBus.transform.TransformPoint(new Vector3(shotBus.halfWidth + 0.45f, 0f, 4.9f));
                    Vector3 side = shotBus.transform.right, fwd = shotBus.transform.forward;
                    for (int k = 0; k < 2 && wi < cl.walkers.Length; k++)
                    {
                        var w = cl.walkers[wi++];
                        if (w == null || w.push != null) continue;
                        w.gameObject.SetActive(true);
                        Vector3 at = door + side * (0.35f + 0.5f * k) - fwd * (0.1f + 0.95f * k);
                        at.y = cl.walkY;
                        w.transform.SetPositionAndRotation(at, Quaternion.LookRotation(CityLife.Flat(door - at), Vector3.up));
                        Bake(w.GetComponent<Animator>(), 0.2f + 0.4f * k, baked, hidden);
                    }
                }
                // Bags, cases and cups were put in the hand as each walker was baked. Placing them again here moved the bare arm
                // on once more without its skin, and the cup sank 5 cm out of the hand (B2222, build 3765's still).
                // A rider at the curb on the first street, walking toward the crossing.
                Vector3 riderAt = c0;
                if (horse != null && streets.Count > 0)
                {
                    int other = cl.Other(streets[0], node);
                    Vector3 d = CityLife.Flat(cl.NodePos(node) - cl.NodePos(other)).normalized, r = new Vector3(d.z, 0f, -d.x);
                    Vector3 start = cl.NodePos(node) - d * 24f + r * CityLife.RideOff;
                    var t = Travelers.Traveler.Make(new System.Random(1052), horse);
                    t.english = true;
                    horse.gameObject.SetActive(true);
                    horse.Begin(new List<Vector3> { start, start + d * 30f }, 7, t.english);
                    var rr = horse.Seat(t.girl);
                    t.Dress();
                    CityLife.Police(horse);                                     // the still shows the mounted police

                    PoseHorse(horse, rr);
                    riderAt = horse.transform.position;
                }
                // Eye level from the sidewalk corner, down the first street.
                if (streets.Count > 0)
                {
                    int other = cl.Other(streets[0], node);
                    Vector3 d = CityLife.Flat(cl.NodePos(other) - cl.NodePos(node)).normalized, r = new Vector3(d.z, 0f, -d.x);
                    cam.fieldOfView = 50f;
                    cam.transform.position = c0 - d * 8f - r * 9.5f + Vector3.up * (cl.walkY - cl.roadY + 1.7f);
                    cam.transform.LookAt(c0 + d * 45f + Vector3.up * 2f);
                    Render(render, cam, dir, names[0]);
                    cam.fieldOfView = 55f;
                    cam.transform.position = c0 - d * 26f - r * 22f + Vector3.up * 14f;
                    cam.transform.LookAt(c0 + Vector3.up * 1f);
                    Render(render, cam, dir, names[1]);
                    cam.fieldOfView = 40f;
                    cam.transform.position = riderAt - r * 7.5f - d * 6f + Vector3.up * 2.1f;
                    cam.transform.LookAt(riderAt + Vector3.up * 1.4f + d * 3f);
                    // Nobody on the sidewalk right between the camera and the rider (build 3765's still showed half the horse).
                    Vector3 eyeAt = CityLife.Flat(cam.transform.position), toRider = CityLife.Flat(riderAt) - eyeAt;
                    var between = baked.Where(g => g != null && g.activeSelf).Where(g =>
                    {
                        Vector3 o = CityLife.Flat(g.transform.position) - eyeAt;
                        float on = Vector3.Dot(o, toRider.normalized);
                        return on > -1f && on < toRider.magnitude - 2.5f && (o - toRider.normalized * on).magnitude < 0.9f + on * 0.25f;
                    }).ToList();
                    foreach (var g in between) g.SetActive(false);
                    Render(render, cam, dir, names[2]);
                    foreach (var g in between) g.SetActive(true);
                    // From behind, for the POLICE panel and the saddle cloth.
                    Vector3 hf = horse != null ? CityLife.Flat(horse.transform.forward).normalized : d;
                    cam.transform.position = riderAt - hf * 7f + new Vector3(hf.z, 0f, -hf.x) * 2.5f + Vector3.up * 2.4f;
                    cam.transform.LookAt(riderAt + Vector3.up * 1.5f);
                    Render(render, cam, dir, "city-life-rider-back.png");
                    // Close by, for the officer's clothes.
                    cam.fieldOfView = 30f;
                    // From the sunlit side (in build 3748 the still showed the shaded side, where horse and rider read flat).
                    Vector3 hr = new Vector3(hf.z, 0f, -hf.x);
                    var sunLight = RenderSettings.sun != null ? RenderSettings.sun : UnityEngine.Object.FindObjectsByType<Light>(FindObjectsSortMode.None).FirstOrDefault(l => l.type == LightType.Directional);
                    float lit = sunLight != null && Vector3.Dot(hr, -sunLight.transform.forward) > 0f ? 1f : -1f;
                    cam.transform.position = riderAt + hr * (3.2f * lit) + hf * 1.8f + Vector3.up * 2f;
                    cam.transform.LookAt(riderAt + Vector3.up * 1.75f);
                    Render(render, cam, dir, "city-life-rider-close.png");
                }
                // One walker with each thing to carry, close by from the carrying side (B1653).
                // The first one with nothing solid in front: a signal pole stood across the briefcase's still (B2226).
                Vector3 CarryEye(CityWalker w)
                {
                    Vector3 wf = CityLife.Flat(w.transform.forward).normalized;
                    return w.transform.position + new Vector3(wf.z, 0f, -wf.x) * 1.9f + wf * 1.9f + Vector3.up * 1.5f;
                }
                bool Hidden(CityWalker w)
                {
                    if (w == null) return true;
                    Vector3 eye = CarryEye(w), to = w.transform.position + Vector3.up * 0.95f - eye;
                    return Physics.CheckSphere(eye, 0.3f, ~(1 << 2), QueryTriggerInteraction.Ignore) || Physics.SphereCast(eye, 0.3f, to.normalized, out _, to.magnitude - 0.9f, ~(1 << 2), QueryTriggerInteraction.Ignore);
                }
                foreach (var kind in new[] { "cup", "bag", "brief" })
                    foreach (var cw in cl.walkers.OrderBy(w => Hidden(w) ? 1 : 0).ToArray())
                    {
                        var cc = cw != null && cw.gameObject.activeSelf ? cw.GetComponent<CityCarry>() : null;
                        if (cc == null || cc.item == null || !cc.item.name.StartsWith("Carry_" + kind)) continue;
                        cam.fieldOfView = 35f;
                        cam.transform.position = CarryEye(cw);
                        cam.transform.LookAt(cw.transform.position + Vector3.up * 0.95f);
                        // Nobody else between the camera and the walker, or right beside them (B2222).
                        Vector3 me = CityLife.Flat(cw.transform.position), lens = CityLife.Flat(cam.transform.position), ray = (me - lens).normalized;
                        var crowd = baked.Where(g =>
                        {
                            if (g == null || !g.activeSelf) return false;
                            Vector3 o = CityLife.Flat(g.transform.position);
                            if ((o - me).magnitude < 0.05f) return false;                  // the walker's own skin
                            float on = Vector3.Dot(o - lens, ray);
                            return on > -0.5f && on < (me - lens).magnitude + 1f && (o - lens - ray * on).magnitude < 1.1f;
                        }).ToList();
                        foreach (var g in crowd) g.SetActive(false);
                        Render(render, cam, dir, "city-life-carry-" + kind + ".png");
                        foreach (var g in crowd) g.SetActive(true);
                        break;
                    }
                AtTheStop();
                if (shotBus != null)
                {
                    Vector3 bp = shotBus.transform.position, side = shotBus.transform.right, fwd = shotBus.transform.forward;
                    cam.fieldOfView = 50f;
                    cam.transform.position = bp + side * 3.0f + fwd * 14f + Vector3.up * (cl.walkY - cl.roadY + 1.7f);      // from the sidewalk ahead
                    cam.transform.LookAt(bp + fwd * 4f + side * 0.6f + Vector3.up * 1.5f);
                    Render(render, cam, dir, names[3]);
                }
                // The bus shelter nearest the crossing, with the bus drawn up beside it.
                if (shotBus != null && busStop >= 0)
                {
                    int bi = busStop;
                    Vector3 d = new Vector3(cl.busStopDir[bi].x, 0f, cl.busStopDir[bi].y), r = new Vector3(d.z, 0f, -d.x);
                    Vector3 curb = new Vector3(cl.busStops[bi].x, cl.roadY, cl.busStops[bi].y);
                    cam.fieldOfView = 50f;
                    // From the street, ahead of the bus: a wall on the sidewalk hid the shelter from the old spot (B1986).
                    cam.transform.position = curb - r * 4.4f + d * 11.5f + Vector3.up * (cl.walkY - cl.roadY + 1.7f);
                    cam.transform.LookAt(curb + r * 0.4f + d * 0.5f + Vector3.up * 1.4f);
                    // Somebody waiting on the shelter's bench, as in the game (B2383); the same people sit by the playground further on.
                    var waiters = new List<GameObject>(); var skins = new List<SkinnedMeshRenderer>();
                    Unbake(around, aroundSkins);
                    var inShelter = cafe;
                    if (inShelter != null)
                    {
                        inShelter.FillAround(curb);
                        foreach (var g in inShelter.guests) if (g != null && g.gameObject.activeSelf) BakeSkins(g, waiters, skins);
                    }
                    Render(render, cam, dir, names[4]);
                    NightStill(render, cam, dir, shotBus, c0, streets.Count > 0 ? CityLife.Flat(cl.NodePos(cl.Other(streets[0], node)) - cl.NodePos(node)).normalized : d);
                    Unbake(waiters, skins);
                    if (inShelter != null) inShelter.ClearAll();
                    BusStreetCrowd(cl, curb, d, baked, hidden);
                    PoseCast(curb, baked, hidden);
                    BusRideShots.Take(cl, cam, dir, shotBus, bi);
                    if (streets.Count > 0) RainStill(render, cam, dir, cl, c0, CityLife.Flat(cl.NodePos(cl.Other(streets[0], node)) - c0).normalized, baked, hidden);
                }
                // Children at play on the lawn north of the Central Park Pavilion, with and without them (B1416).
                var kids = GameObject.Find(KidsRoot);
                if (kids != null)
                {
                    Vector3 at = new Vector3(PlaySpots[0].x, 0f, PlaySpots[0].y);
                    Ground(ref at);
                    cam.fieldOfView = 50f;
                    cam.transform.position = at + new Vector3(-9.5f, 2.2f, 8f);
                    cam.transform.LookAt(at + Vector3.up * 0.8f);
                    if (new[] { 5, 6, 7 }.Any(q => Ranch.EditorTools.ShotFilter.Want(Path.Combine(dir, names[q])))) lawns = GrassAround(at);
                    StreetAround(cl, at, new[] { (-9f, -83f), (4f, -65f), (16f, -83f), (28f, -83f), (48f, -64f), (48f, -49f), (30f, -53f), (30f, -34f), (48f, -24f), (48f, -11f), (11f, -65f) }, baked, hidden);
                    kids.SetActive(false);
                    PoseCast(at, baked, hidden);          // the park cafe's people, who stood with their arms held out (build 3765)
                    Render(render, cam, dir, names[6]);
                    kids.SetActive(true);
                    Unbake(around, aroundSkins);
                    watchers = cafe;                    // the grown-ups on the benches (B2351)
                    if (watchers != null)
                    {
                        watchers.FillAround(at);
                        foreach (var g in watchers.guests) if (g != null && g.gameObject.activeSelf) BakeSkins(g, baked, hidden);
                    }
                    var play = kids.GetComponentInChildren<CityPlay>(true);
                    var playing = new HashSet<Animator>();
                    if (play != null)
                    {
                        foreach (var a in play.swingKids) playing.Add(a);
                        foreach (var a in play.seesawKids) playing.Add(a);
                        if (play.slideKid != null) playing.Add(play.slideKid);
                        if (play.digKid != null) playing.Add(play.digKid);
                        if (play.pusher != null) playing.Add(play.pusher);
                        foreach (var a in play.catchKids) playing.Add(a);
                    }
                    float k = 0f;
                    foreach (var a in kids.GetComponentsInChildren<Animator>(true)) { if (!playing.Contains(a)) Bake(a, k, baked, hidden); k += 0.37f; }
                    // Two moments: the slide child halfway down the chute, then (closer, by the swings) walking back round.
                    var bakedPlay = new List<GameObject>();
                    var hiddenPlay = new List<SkinnedMeshRenderer>();
                    PosePlay(play, playing, 10.6f, bakedPlay, hiddenPlay);
                    Render(render, cam, dir, names[5]);
                    if (play != null)
                    {
                        Unbake(bakedPlay, hiddenPlay);
                        PosePlay(play, playing, 3.3f, bakedPlay, hiddenPlay);
                        Vector3 sw = play.transform.TransformPoint(CityPlayground.SwingAt);
                        cam.fieldOfView = 45f;
                        cam.transform.position = sw - play.transform.right * 3.4f + play.transform.forward * 3.0f + Vector3.up * 1.3f;   // from the open side of the pad
                        cam.transform.LookAt(sw + Vector3.up * 0.9f);
                        Render(render, cam, dir, names[7]);
                    }
                    baked.AddRange(bakedPlay); hidden.AddRange(hiddenPlay);
                }
            }
            catch (Exception e) { Debug.LogWarning("[CityLife] stills failed: " + e); }
            finally
            {
                foreach (var t in lawns) if (t != null) global::World.WorldGrass.Clear(t);
                CityLife.ClearPolice();
                ClearStreet(cl);
                foreach (var lit in braked) if (lit != null) lit.SetActive(false);
                if (horse != null) { horse.Unseat(); }
                foreach (var go in baked) if (go != null) { UnityEngine.Object.DestroyImmediate(go.GetComponent<MeshFilter>().sharedMesh); UnityEngine.Object.DestroyImmediate(go); }
                foreach (var smr in hidden) if (smr != null) smr.enabled = true;
                if (watchers != null) watchers.ClearAll();
                foreach (var k in keep) { k.t.SetPositionAndRotation(k.p, k.r); k.t.gameObject.SetActive(k.on); }
                cam.transform.SetPositionAndRotation(keepPos, keepRot);
                cam.fieldOfView = keepFov;
            }
        }

        /// <summary>People on both sidewalks beside the bus and up its street, for the ride stills (B2166): the walkers the earlier
        /// stills left farthest away move over. In the game they already walk wherever the bus takes you.</summary>
        static void BusStreetCrowd(CityLife cl, Vector3 curb, Vector3 d, List<GameObject> baked, List<SkinnedMeshRenderer> hidden)
        {
            Vector3 r = new Vector3(d.z, 0f, -d.x);
            StillCrowd(cl, curb + d * 20f, new[] { (2.4f, 6f), (2.4f, 12.5f), (2.4f, 15f), (2.4f, 23f), (2.4f, 34f), (2.4f, 47f), (-14f, 9f), (-14f, 17f), (-14f, 20f), (-14f, 31f), (-14f, 44f) }
                .Select(o => curb + r * o.Item1 + d * o.Item2).ToArray(), baked, hidden, "bus ride");
        }

        /// <summary>The city's life round another place than the crossing, for its stills (B2427): the game keeps its traffic, its
        /// parked cars and its walkers round you wherever you are, and the playground's pictures showed bare streets behind it.
        /// Two cars on each of the four nearest streets, and walkers at the spots (meters from the place).</summary>
        static void StreetAround(CityLife cl, Vector3 at, (float x, float z)[] spots, List<GameObject> baked, List<SkinnedMeshRenderer> hidden)
        {
            FillStreet(cl, at);
            var near = Enumerable.Range(0, cl.segA.Length).OrderBy(e => CityLife.Flat((cl.NodePos(cl.segA[e]) + cl.NodePos(cl.segB[e])) * 0.5f - at).sqrMagnitude).Take(4).ToList();
            var free = new Queue<CityCar>(cl.cars.Where(c => c != null && !c.bus && !c.bike).OrderByDescending(c => CityLife.Flat(c.transform.position - at).sqrMagnitude));
            for (int k = 0; k < near.Count * 2 && free.Count > 0; k++)
            {
                int e = near[k / 2], a = k % 2 == 0 ? cl.segA[e] : cl.segB[e], b = cl.Other(e, a);
                float len = Vector3.Distance(cl.NodePos(a), cl.NodePos(b)) - 2f * CityLife.StopBack;
                var car = free.Dequeue();
                car.gameObject.SetActive(true);
                car.Pose(cl, a, b, len * (0.22f + 0.17f * (k % 4)));
            }
            StillCrowd(cl, at, spots.Select(o => at + new Vector3(o.x, 0f, o.z)).ToArray(), baked, hidden, "playground");
        }

        /// <summary>Stands a walker for a still a little farther along if someone is already there, as they keep apart in the
        /// game (B2198): two picked the same spot by chance and were drawn inside each other.</summary>
        static bool Close(CityWalker o, CityWalker w)
        {
            bool Within(Vector3 a, Vector3 b, float r) => CityLife.Flat(a - b).sqrMagnitude < r * r;
            return Within(o.transform.position, w.transform.position, 1.5f) || (w.push != null && Within(o.transform.position, w.push.Middle, 1.1f)) ||
                   (o.push != null && Within(o.push.Middle, w.transform.position, 1.1f)) || (o.push != null && w.push != null && Within(o.push.Middle, w.push.Middle, 1.3f));
        }

        static void PoseApart(CityLife cl, CityWalker w, int a, int b, float t)
        {
            float len = Mathf.Max(5f, CityLife.Flat(cl.CornerPos(b) - cl.CornerPos(a)).magnitude);
            for (int k = 0; k < 15; k++)
            {
                w.Pose(cl, a, b, Mathf.Clamp(t + (k % 2 == 0 ? 1f : -1f) * ((k + 1) / 2) * 1.5f / len, 0.02f, 0.98f));
                if (!cl.walkers.Any(o => o != null && o != w && o.gameObject.activeSelf && Close(o, w))) return;
            }
        }

        /// <summary>A walker's stiff copy from the earlier stills goes, and it can be posed again.</summary>
        static void Thaw(CityWalker w, List<GameObject> baked, List<SkinnedMeshRenderer> hidden)
        {
            foreach (var smr in w.GetComponentsInChildren<SkinnedMeshRenderer>(true))
            {
                if (!hidden.Remove(smr)) continue;
                int at = baked.FindIndex(g => g != null && g.name == "baked " + smr.name && (g.transform.position - smr.transform.position).sqrMagnitude < 1e-4f);
                if (at >= 0) { UnityEngine.Object.DestroyImmediate(baked[at]); baked.RemoveAt(at); }
                smr.enabled = true;
            }
        }

        /// <summary>The first street in a spring shower (B2503, B2504): gray sky, wet streets, and walkers under umbrellas.</summary>
        static void RainStill(Action<Camera, string> render, Camera cam, string dir, CityLife cl, Vector3 c0, Vector3 d, List<GameObject> baked, List<SkinnedMeshRenderer> hidden)
        {
            const string name = "city-life-rain.png";
            if (!Ranch.EditorTools.ShotFilter.Want(Path.Combine(dir, name))) return;
            Vector3 wasAt = cam.transform.position; Quaternion wasTurned = cam.transform.rotation; float wasView = cam.fieldOfView;
            var clock = UnityEngine.Object.FindFirstObjectByType<Ranch.RanchClock>();
            var sun = clock != null ? clock.GetComponent<Light>() : null;
            var keep = (color: sun != null ? sun.color : Color.white, power: sun != null ? sun.intensity : 0f, shadow: sun != null ? sun.shadowStrength : 0f,
                a1: RenderSettings.ambientSkyColor, a2: RenderSettings.ambientEquatorColor, a3: RenderSettings.ambientGroundColor, fog: RenderSettings.fogColor);
            void Away() { foreach (var w in cl.walkers) if (w != null) { Thaw(w, baked, hidden); if (w.TryGetComponent(out CityUmbrella u)) u.Place(false); w.gameObject.SetActive(false); } }
            try
            {
                Away();
                cl.SetRain(true);
                Ranch.RanchClock.CloudOver(sun, 1f, 1f);
                Vector3 r = new Vector3(d.z, 0f, -d.x);
                var spots = new[] { (-8f, 10f), (-10.9f, 15f), (-8f, 21f), (-11.5f, 27f), (-8f, 36f), (-10.9f, 47f), (8f, 12f), (10.9f, 18f), (8f, 26f), (11.5f, 34f), (8f, 45f), (10.9f, 56f) };
                StillCrowd(cl, c0 + d * 30f, spots.Select(s => c0 + r * s.Item1 + d * s.Item2).ToArray(), baked, hidden, "rain");
                cam.fieldOfView = 50f;
                cam.transform.position = c0 - d * 6f - r * 5.2f + Vector3.up * 1.75f;
                cam.transform.LookAt(c0 + d * 40f - r * 2f + Vector3.up * 1.6f);
                Render(render, cam, dir, name);
            }
            catch (Exception e) { Debug.LogWarning("[CityLife] rain still: " + e.Message); }
            finally
            {
                Away();
                cl.SetRain(false);
                Ranch.RanchClock.CloudOver(null, 0f, 1f);
                if (sun != null) { sun.color = keep.color; sun.intensity = keep.power; sun.shadowStrength = keep.shadow; }
                RenderSettings.ambientSkyColor = keep.a1; RenderSettings.ambientEquatorColor = keep.a2; RenderSettings.ambientGroundColor = keep.a3; RenderSettings.fogColor = keep.fog;
                cam.transform.SetPositionAndRotation(wasAt, wasTurned); cam.fieldOfView = wasView;
            }
        }

        /// <summary>Walkers for a still, one on the sidewalk nearest each spot and a child beside every third.</summary>
        static void StillCrowd(CityLife cl, Vector3 mid, Vector3[] spots, List<GameObject> baked, List<SkinnedMeshRenderer> hidden, string what)
        {
            try
            {
                float Far(CityWalker w) => w.gameObject.activeSelf ? CityLife.Flat(w.transform.position - mid).magnitude : 1e6f;
                var free = cl.walkers.Where(w => w != null && Far(w) > 30f).OrderByDescending(Far).ToList();
                var kids = new Queue<CityWalker>(free.Where(w => w.child));
                var grown = new Queue<CityWalker>(free.Where(w => !w.child));
                int placed = 0;
                void Free(CityWalker w) { Thaw(w, baked, hidden); w.gameObject.SetActive(true); }
                for (int k = 0; k < spots.Length && grown.Count > 0; k++)
                {
                    Vector3 to = spots[k];
                    int edge = -1; float best = 6f, along = 0f;
                    for (int e = 0; e < cl.walkA.Length; e++)
                    {
                        if (cl.walkCross[e]) continue;
                        Vector3 a = cl.CornerPos(cl.walkA[e]), ab = CityLife.Flat(cl.CornerPos(cl.walkB[e]) - a);
                        float t = Mathf.Clamp01(Vector3.Dot(CityLife.Flat(to - a), ab) / Mathf.Max(1e-3f, ab.sqrMagnitude));
                        float off = CityLife.Flat(a + ab * t - to).magnitude;
                        if (off < best) { best = off; edge = e; along = t; }
                    }
                    if (edge < 0) continue;
                    var w = grown.Dequeue();
                    Free(w);
                    bool back = k % 3 == 1;
                    PoseApart(cl, w, back ? cl.walkB[edge] : cl.walkA[edge], back ? cl.walkA[edge] : cl.walkB[edge], back ? 1f - along : along);
                    Bake(w.GetComponent<Animator>(), (k * 0.37f) % 1f, baked, hidden);
                    placed++;
                    if (k % 3 != 0 || kids.Count == 0) continue;
                    var kid = kids.Dequeue();
                    Free(kid);
                    kid.Follow(w);
                    kid.leader = null; w.follower = null;
                    Bake(kid.GetComponent<Animator>(), (k * 0.53f + 0.2f) % 1f, baked, hidden);
                    placed++;
                }
                Debug.Log($"[CityLife] {what} stills: {placed} people on the sidewalks");
            }
            catch (Exception e) { Debug.LogWarning($"[CityLife] {what} stills crowd FAIL: " + e); }
        }

        /// <summary>Mid-stride for a still: the walk at <paramref name="at"/> of its cycle, then each skinned mesh baked
        /// into a plain mesh in its place (skinning only runs in the player loop, so a batch-mode editor would draw the
        /// bind pose), as the jobs thread does for its coworkers.</summary>
        internal static void Bake(Animator anim, float at, List<GameObject> baked, List<SkinnedMeshRenderer> hidden, string state = "Walk")
        {
            if (anim == null || anim.runtimeAnimatorController == null) return;
            try
            {
                anim.cullingMode = AnimatorCullingMode.AlwaysAnimate;
                anim.applyRootMotion = false;
                anim.Rebind();
                // Half walk the usual way, a third stroll and the rest step out, as CityWalker picks them in the game (B2325).
                bool walks = state == "Walk";
                float pick = Mathf.Repeat(at * 7.31f + 0.17f, 1f);
                int style = !walks || pick < 0.5f ? 0 : pick < 0.8f ? 1 : 2;
                if (style > 0 && !anim.HasState(0, Animator.StringToHash("Walk" + (style + 1)))) style = 0;
                if (style > 0) state = "Walk" + (style + 1);
                foreach (var p in anim.parameters)
                {
                    if (p.name == "Speed") anim.SetFloat("Speed", walks ? 1.15f : 0f);
                    else if (p.name == "WalkVar") anim.SetInteger("WalkVar", style);
                    else if (p.name == "Talking") anim.SetBool("Talking", !walks);
                }
                var keep = anim.transform.position; var keepR = anim.transform.rotation;
                anim.Play(state, 0, at);
                anim.Update(0f);
                anim.Update(0f);
                anim.transform.SetPositionAndRotation(keep, keepR);
                Loose(anim);
                var carry = anim.GetComponent<CityCarry>();
                if (anim.TryGetComponent(out CityStroller stroller)) stroller.Place();
                if (anim.TryGetComponent(out CityScooter scooter) && scooter.Ready) scooter.Place();
                if (anim.TryGetComponent(out CityShovel shovel)) shovel.Place();
                if (anim.TryGetComponent(out CityUmbrella umbrella)) umbrella.Place(CityLife.Raining);
                if (anim.TryGetComponent(out People.RestingEyelids lids)) lids.ApplyNow();
                if (anim.TryGetComponent(out People.LivelyFace face)) face.ApplyNow();
                if (carry != null) carry.Place();   // the arm and fingers round what they carry, before the skin is baked
                if (anim.TryGetComponent(out CityBalloon balloon)) balloon.Place();
                foreach (var smr in anim.GetComponentsInChildren<SkinnedMeshRenderer>())
                {
                    if (!smr.enabled || !smr.gameObject.activeInHierarchy || smr.sharedMesh == null) continue;
                    var mesh = new Mesh();
                    smr.BakeMesh(mesh, true);
                    var go = new GameObject("baked " + smr.name);
                    go.transform.SetPositionAndRotation(smr.transform.position, smr.transform.rotation);
                    go.AddComponent<MeshFilter>().sharedMesh = mesh;
                    go.AddComponent<MeshRenderer>().sharedMaterials = smr.sharedMaterials;
                    smr.enabled = false;
                    hidden.Add(smr);
                    baked.Add(go);
                }
                anim.applyRootMotion = true;
                anim.cullingMode = AnimatorCullingMode.CullUpdateTransforms;
            }
            catch (Exception e) { Debug.LogWarning("[CityLife] walker pose skipped: " + e.Message); }
        }

        static void PoseCast(Vector3 around, List<GameObject> baked, List<SkinnedMeshRenderer> hidden)
        {
            int n = 0;
            foreach (var an in UnityEngine.Object.FindObjectsByType<Animator>(FindObjectsInactive.Exclude, FindObjectsSortMode.None))
            {
                if (an == null || an.GetComponent<CityWalker>() != null || an.GetComponentInParent<CityPlay>() != null) continue;
                if (an.runtimeAnimatorController == null || !an.isHuman) continue;
                if (CityLife.Flat(an.transform.position - around).sqrMagnitude > 140f * 140f) continue;
                bool root = an.applyRootMotion; var cull = an.cullingMode;
                Bake(an, 0.2f + 0.13f * (n++ % 5), baked, hidden, "Idle");
                an.applyRootMotion = root; an.cullingMode = cull;
            }
            Debug.Log($"[CityLife] {n} townsfolk posed for the street stills");
        }

        /// <summary>The playground at time t: swings and seesaw moved, the children posed on them (their idle clip, then
        /// CityPlay's seat and IK), and their skins baked so the still shows the pose.</summary>
        static void PosePlay(CityPlay play, HashSet<Animator> kids, float t, List<GameObject> baked, List<SkinnedMeshRenderer> hidden)
        {
            if (play == null) return;
            try
            {
                foreach (var a in kids)
                {
                    if (a == null) continue;
                    a.gameObject.SetActive(true);
                    a.applyRootMotion = false;
                    a.Rebind();
                    a.Update(0f);
                    a.Update(0.5f);
                    Loose(a);
                }
                play.Step(t, true);
                // Walking needs its clip: the slide child's walk is sampled after Pose has set Speed.
                play.Pose(t);
                if (play.slideKid != null && play.slideKid.GetFloat("Speed") > 0.5f)
                {
                    var tr = play.slideKid.transform; var p = tr.position; var r = tr.rotation;
                    play.slideKid.Play("Walk", 0, 0.3f);
                    play.slideKid.Update(0f);
                    tr.SetPositionAndRotation(p, r);
                    Loose(play.slideKid);
                }
                foreach (var a in kids) if (a != null) BakeSkins(a, baked, hidden);
            }
            catch (Exception e) { Debug.LogWarning("[CityLife] playground pose skipped: " + e); }
        }

        internal static void Unbake(List<GameObject> baked, List<SkinnedMeshRenderer> hidden)
        {
            foreach (var go in baked) if (go != null) { UnityEngine.Object.DestroyImmediate(go.GetComponent<MeshFilter>().sharedMesh); UnityEngine.Object.DestroyImmediate(go); }
            foreach (var smr in hidden) if (smr != null) smr.enabled = true;
            baked.Clear(); hidden.Clear();
        }

        /// <summary>The loose hands and level head the game gives every frame, once for a still: there is no player loop here,
        /// so without this the clip's fingers stand stiff and spread (B2315). Before any pose that closes a hand on something.</summary>
        internal static void Loose(Animator anim)
        {
            var relax = anim != null ? anim.GetComponent<People.RelaxedPose>() : null;
            if (relax != null) relax.ApplyNow();
        }

        internal static void BakeSkins(Animator anim, List<GameObject> baked, List<SkinnedMeshRenderer> hidden)
        {
            if (anim.TryGetComponent(out People.RestingEyelids lids)) lids.ApplyNow();         // stills have no player loop to do it (B2509)
            if (anim.TryGetComponent(out People.LivelyFace face)) face.ApplyNow();
            foreach (var smr in anim.GetComponentsInChildren<SkinnedMeshRenderer>())
            {
                if (!smr.enabled || !smr.gameObject.activeInHierarchy || smr.sharedMesh == null) continue;
                var mesh = new Mesh();
                smr.BakeMesh(mesh, true);
                var go = new GameObject("baked " + smr.name);
                go.transform.SetPositionAndRotation(smr.transform.position, smr.transform.rotation);
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                go.AddComponent<MeshRenderer>().sharedMaterials = smr.sharedMaterials;
                smr.enabled = false;
                hidden.Add(smr);
                baked.Add(go);
            }
        }

        /// <summary>The lawn's blades for a still (B2412): grass grows round the player, and a still has none, so the park's
        /// pictures showed its bare ground picture alone. Give the tiles back with WorldGrass.Clear when they are taken.</summary>
        static List<Terrain> GrassAround(Vector3 at)
        {
            var grown = new List<Terrain>();
            var grower = UnityEngine.Object.FindFirstObjectByType<global::World.WorldGrass>();
            if (grower == null) { Debug.LogWarning("[CityLife] park grass FAIL: no WorldGrass for the stills"); return grown; }
            foreach (var t in Terrain.activeTerrains)
            {
                if (t == null || t.terrainData == null || t.GetComponentInParent<global::World.WorldGrass>() == null) continue;
                Vector3 o = t.transform.position, size = t.terrainData.size;
                if (!new Rect(o.x - 100f, o.z - 100f, size.x + 200f, size.z + 200f).Contains(new Vector2(at.x, at.z))) continue;
                grower.Grow(t);
                grown.Add(t);
            }
            Debug.Log($"[CityLife] park grass: {grown.Count} tiles grown for the stills");
            return grown;
        }

        static void Render(Action<Camera, string> render, Camera cam, string dir, string name)
        {
            string path = Path.Combine(dir, name);
            if (!Ranch.EditorTools.ShotFilter.Draw(path)) return;
            var feet = UnityEngine.Object.FindFirstObjectByType<CityFeet>(FindObjectsInactive.Include);
            if (feet != null) feet.Pose(cam.transform.position);               // the shade under everyone's feet (B2451)
            render(cam, path);
            if (feet != null) feet.Clear();
            Debug.Log("[CityLife] still " + name);
        }

        static void PoseHorse(Travelers.TravelerHorse h, Ranch.RanchRider rr)
        {
            var an = h.GetComponentInChildren<Animator>();
            try { if (an != null) { an.Rebind(); an.SetFloat("Speed", h.gaits[1]); an.Update(0f); an.Update(0.37f); } }
            catch (Exception e) { Debug.LogWarning("[CityLife] horse pose failed: " + e.Message); }
            if (rr == null) return;
            foreach (var smr in rr.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.forceMatrixRecalculationPerRender = true;
            var ra = rr.GetComponent<Animator>();
            try
            {
                if (ra != null) { ra.Rebind(); ra.SetBool("Riding", true); ra.Update(0f); ra.Update(0.4f); ra.Update(0.4f); }
                rr.PoseStirrupsNow();
            }
            catch (Exception e) { Debug.LogWarning("[CityLife] rider pose failed: " + e.Message); }
        }
    }
}
