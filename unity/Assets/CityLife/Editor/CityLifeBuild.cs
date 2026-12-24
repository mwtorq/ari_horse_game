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
        const int CarPool = 14, WalkerPool = 24;
        const float Cell = 74f;
        const float SideIn = 29.4f;                 // sidewalk walk line from the block center (paving edge at 30)
        static readonly string[] CarPaints = { "taxi", "silver", "navy", "taxi", "white", "maroon", "black", "taxi", "sage" };   // three yellow cabs (B1055)
        static readonly string[] TruckPaints = { "white", "forest", "red", "gray", "navy", "tan" };
        // City clothes first: office workers, then everyday city outfits and two children.
        static readonly string[] Bodies = { "Business_Female_01", "Business_Male_01", "Business_Female_02", "Business_Male_02",
            "Business_Female_03", "Business_Male_03", "Female_Adult_02", "Male_Adult_17", "Female_Adult_15", "Male_Adult_09",
            "Female_Adult_17", "Business_Male_04", "Female_Child_02", "Male_Child_02" };

        [Serializable] class Prop { public string m; public float x, y, z; }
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
                    nodeClear[n] = ok = Clear(NodeWorld(n) + Vector3.up * 1.35f, new Vector3(5.5f, 0.85f, 5.5f), Quaternion.identity);
                return ok;
            }
            int Node(Vector2Int n)
            {
                if (!nodeIndex.TryGetValue(n, out int k)) { k = nodes.Count; nodes.Add(n); nodeIndex[n] = k; }
                return k;
            }
            int minI = blocks.Min(b => b.x) - 1, maxI = blocks.Max(b => b.x), minJ = blocks.Min(b => b.y) - 1, maxJ = blocks.Max(b => b.y);
            int blockedStreets = 0;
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
                    if (!blocks.Contains(b1) || !blocks.Contains(b2) || Joined(b1, b2)) continue;
                    Vector3 pa = NodeWorld(n), pb = NodeWorld(o);
                    var rot = Quaternion.LookRotation(pb - pa);
                    if (!NodeOk(n) || !NodeOk(o) || !Clear((pa + pb) * 0.5f + Vector3.up * 1.35f, new Vector3(5.5f, 0.85f, Cell * 0.5f - 7f), rot)) { blockedStreets++; continue; }
                    segs.Add((Node(n), Node(o)));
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
            int CornerOf(Vector2Int blk, int sx, int sz)
            {
                if (cornerAt.TryGetValue((blk, sx, sz), out int k)) return k;
                k = -1;
                Vector2 bc = center + new Vector2(blk.x, blk.y) * Cell;
                foreach (float ins in new[] { SideIn, 28.6f, 27.9f })
                {
                    var p = bc + new Vector2(sx, sz) * ins;
                    var w = new Vector3(p.x, walkY, p.y);
                    if (Clear(w + Vector3.up * 1.05f, new Vector3(0.34f, 0.65f, 0.34f), Quaternion.identity))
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
            foreach (var blk in blocks)
            {
                Vector2 bc = center + new Vector2(blk.x, blk.y) * Cell;
                // The four sides: along x at z = +-SideIn, along z at x = +-SideIn.
                for (int sd = -1; sd <= 1; sd += 2)
                {
                    for (int axis = 0; axis < 2; axis++)
                    {
                        int c0 = axis == 0 ? CornerOf(blk, -1, sd) : CornerOf(blk, sd, -1);
                        int c1 = axis == 0 ? CornerOf(blk, 1, sd) : CornerOf(blk, sd, 1);
                        if (c0 < 0 || c1 < 0) continue;
                        var mid = axis == 0 ? new Vector3(bc.x, walkY + 1.1f, bc.y + sd * SideIn) : new Vector3(bc.x + sd * SideIn, walkY + 1.1f, bc.y);
                        var half = axis == 0 ? new Vector3(SideIn - 1.4f, 0.65f, 0.38f) : new Vector3(0.38f, 0.65f, SideIn - 1.4f);
                        if (!Clear(mid, half, Quaternion.identity)) continue;
                        walks.Add((c0, c1, false));
                    }
                }
                // Across the street to the east and the south neighbours, at both corners.
                foreach (var (nb, ax) in new[] { (blk + new Vector2Int(1, 0), 0), (blk + new Vector2Int(0, 1), 1) })
                {
                    if (!blocks.Contains(nb) || Joined(blk, nb)) continue;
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

            // ---------------------------------------------------------------- pools
            cl.cars = BuildCars(life.transform);
            cl.walkers = BuildWalkers(life.transform);
            Debug.Log($"[CityLife] street map: {blocks.Count} blocks, {cl.nodes.Length} crossings, {cl.segA.Length} streets ({blockedStreets} streets blocked by buildings or joined blocks), " +
                      $"{cl.corners.Length} sidewalk corners, {walks.Count(w => !w.cross)} sidewalk sides, {walks.Count(w => w.cross)} street crossings; " +
                      $"{cl.cars.Length} cars, {cl.walkers.Length} walkers; road y {roadY:0.00}, sidewalk y {walkY:0.00}");
        }

        static Vector2Int Grid(Vector2 c, float x, float z) => new Vector2Int(Mathf.RoundToInt((x - c.x) / Cell), Mathf.RoundToInt((z - c.y) / Cell));

        /// <summary>Nothing solid in the box: no building, wall, post or prop. People standing about don't count
        /// (they step aside), nor the ground, triggers or anything on the Ignore Raycast layer.</summary>
        static bool Clear(Vector3 c, Vector3 half, Quaternion rot) => ClearIgnoringPeople(c, half, rot);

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

        static CityCar[] BuildCars(Transform root)
        {
            var list = new List<CityCar>();
            for (int k = 0; k < CarPool; k++)
            {
                bool truck = k % 3 == 2;
                string paint = truck ? TruckPaints[(k / 3) % TruckPaints.Length] : CarPaints[(k - k / 3) % CarPaints.Length];
                string model = (truck ? "VehTruck_" : "VehCar_") + paint;
                var prefab = VehicleModel(model);
                if (prefab == null) continue;
                var go = (GameObject)PrefabUtility.InstantiatePrefab(prefab, root);
                PrefabUtility.UnpackPrefabInstance(go, PrefabUnpackMode.Completely, InteractionMode.AutomatedAction);
                go.name = "CityCar_" + (k + 1) + "_" + model;
                go.transform.localPosition = new Vector3(k * 7f, 0f, 0f);
                go.transform.localRotation = Quaternion.identity;
                foreach (var c in go.GetComponentsInChildren<Collider>(true)) UnityEngine.Object.DestroyImmediate(c);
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
                    car.lamps = Lamps(go.transform, box.center - go.transform.position, box.extents, truck);
                }
                car.engine = Engine(go);
                var rb = go.AddComponent<Rigidbody>();
                rb.isKinematic = true;
                rb.useGravity = false;
                foreach (var t in go.GetComponentsInChildren<Transform>(true)) t.gameObject.layer = 2;
                go.SetActive(false);
                list.Add(car);
            }
            Debug.Log($"[CityLife] {list.Count} cars built");
            return list.ToArray();
        }

        static Material headMat, tailMat;

        /// <summary>Head and tail lamps (B1054): small glowing patches at the corners of the nose and the tail,
        /// switched on after dark by CityCar. Unity's own quad, an unlit warm white or red.</summary>
        static GameObject Lamps(Transform car, Vector3 c, Vector3 e, bool truck)
        {
            var unlit = Shader.Find("Universal Render Pipeline/Unlit");
            if (unlit == null) return null;
            if (headMat == null)
            {
                headMat = new Material(unlit) { name = "CityCar_HeadLamp" };
                headMat.SetColor("_BaseColor", new Color(1f, 0.95f, 0.82f));
                tailMat = new Material(unlit) { name = "CityCar_TailLamp" };
                tailMat.SetColor("_BaseColor", new Color(0.85f, 0.05f, 0.04f));
            }
            var root = new GameObject("Lamps").transform;
            root.SetParent(car, false);
            float hy = truck ? 0.95f : 0.8f, ty = truck ? 1.0f : 0.95f;
            for (int side = -1; side <= 1; side += 2)
            {
                Quad(root, headMat, new Vector3(c.x + side * (e.x - 0.3f), hy, c.z + e.z + 0.03f), 180f, new Vector2(0.24f, 0.12f));
                Quad(root, tailMat, new Vector3(c.x + side * (e.x - 0.22f), ty, c.z - e.z - 0.03f), 0f, new Vector2(0.18f, 0.1f));
            }
            root.gameObject.SetActive(false);
            return root.gameObject;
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

        static GameObject VehicleModel(string model)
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

        static CityWalker[] BuildWalkers(Transform root)
        {
            People.EditorTools.PeopleBuilder.EnsureBuilt();
            string dir = People.EditorTools.PeopleBuilder.PrefabDir;
            var bodies = Bodies.Select(b => AssetDatabase.LoadAssetAtPath<GameObject>($"{dir}/Background_{b}.prefab")).Where(p => p != null).ToList();
            if (bodies.Count == 0) { Debug.LogWarning("[CityLife] no background bodies"); return new CityWalker[0]; }
            var list = new List<CityWalker>();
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
                go.SetActive(false);
                list.Add(w);
            }
            Debug.Log($"[CityLife] {list.Count} walkers built from {bodies.Count} bodies");
            return list.ToArray();
        }

        // ------------------------------------------------------------------ CI stills

        /// <summary>city-life-street.png (eye level along a downtown street), city-life-crossing.png (over a crossing)
        /// and city-life-rider.png (a rider at the curb with traffic): cars, walkers and a rider posed on the street
        /// map, then everything is put back where it was.</summary>
        public static void Shots(string dir, Action<Camera, string> render)
        {
            var cl = UnityEngine.Object.FindFirstObjectByType<CityLife>(FindObjectsInactive.Include);
            var cam = Camera.main;
            if (cl == null || cam == null || cl.nodes.Length == 0) { Debug.Log("[CityLife] stills skipped"); return; }
            string[] names = { "city-life-street.png", "city-life-crossing.png", "city-life-rider.png" };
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
            foreach (var w in cl.walkers) if (w != null) Keep(w);
            var keepPos = cam.transform.position; var keepRot = cam.transform.rotation; float keepFov = cam.fieldOfView;
            var baked = new List<GameObject>();
            var hidden = new List<SkinnedMeshRenderer>();
            Travelers.TravelerHorse horse = null;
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
                        if (k == 0) car.Pose(cl, other, node, len - 0.8f - (streets.IndexOf(s) % 2) * 9f);
                        else car.Pose(cl, node, other, 6f + streets.IndexOf(s) * 5f);
                    }
                }
                // Walkers on the sidewalks of the four blocks round the crossing.
                Vector3 c0 = cl.NodePos(node);
                var near = Enumerable.Range(0, cl.walkA.Length).Where(e => !cl.walkCross[e] &&
                    (CityLife.Flat(Vector3.Lerp(cl.CornerPos(cl.walkA[e]), cl.CornerPos(cl.walkB[e]), 0.5f) - c0).magnitude < 60f)).ToList();
                var rnd = new System.Random(1051);
                int wi = 0;
                for (int k = 0; k < 18 && near.Count > 0 && wi < cl.walkers.Length; k++)
                {
                    var w = cl.walkers[wi++];
                    if (w == null) continue;
                    int e = near[k % near.Count];
                    bool fwd = rnd.Next(2) == 0;
                    // Nearer the crossing end of each side, where the camera looks.
                    float t = 0.55f + (float)rnd.NextDouble() * 0.4f;
                    int a = cl.walkA[e], b = cl.walkB[e];
                    if ((cl.CornerPos(a) - c0).sqrMagnitude < (cl.CornerPos(b) - c0).sqrMagnitude) { int x = a; a = b; b = x; }
                    if (!fwd) { int x = a; a = b; b = x; t = 1f - t; }
                    w.gameObject.SetActive(true);
                    w.Pose(cl, a, b, t);
                    Bake(w.GetComponent<Animator>(), (float)rnd.NextDouble(), baked, hidden);
                }
                // A rider at the curb on the first street, walking toward the crossing.
                Vector3 riderAt = c0;
                if (horse != null && streets.Count > 0)
                {
                    int other = cl.Other(streets[0], node);
                    Vector3 d = CityLife.Flat(cl.NodePos(node) - cl.NodePos(other)).normalized, r = new Vector3(d.z, 0f, -d.x);
                    Vector3 start = cl.NodePos(node) - d * 24f + r * CityLife.RideOff;
                    var t = Travelers.Traveler.Make(new System.Random(1052), horse);
                    horse.gameObject.SetActive(true);
                    horse.Begin(new List<Vector3> { start, start + d * 30f }, 7, t.english);
                    var rr = horse.Seat(t.girl);
                    t.Dress();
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
                    Render(render, cam, dir, names[2]);
                }
            }
            catch (Exception e) { Debug.LogWarning("[CityLife] stills failed: " + e); }
            finally
            {
                if (horse != null) { horse.Unseat(); }
                foreach (var go in baked) if (go != null) { UnityEngine.Object.DestroyImmediate(go.GetComponent<MeshFilter>().sharedMesh); UnityEngine.Object.DestroyImmediate(go); }
                foreach (var smr in hidden) if (smr != null) smr.enabled = true;
                foreach (var k in keep) { k.t.SetPositionAndRotation(k.p, k.r); k.t.gameObject.SetActive(k.on); }
                cam.transform.SetPositionAndRotation(keepPos, keepRot);
                cam.fieldOfView = keepFov;
            }
        }

        /// <summary>Mid-stride for a still: the walk at <paramref name="at"/> of its cycle, then each skinned mesh baked
        /// into a plain mesh in its place (skinning only runs in the player loop, so a batch-mode editor would draw the
        /// bind pose), as the jobs thread does for its coworkers.</summary>
        static void Bake(Animator anim, float at, List<GameObject> baked, List<SkinnedMeshRenderer> hidden)
        {
            if (anim == null || anim.runtimeAnimatorController == null) return;
            try
            {
                anim.cullingMode = AnimatorCullingMode.AlwaysAnimate;
                anim.applyRootMotion = false;
                anim.Rebind();
                foreach (var p in anim.parameters)
                {
                    if (p.name == "Speed") anim.SetFloat("Speed", 1.15f);
                    else if (p.name == "WalkVar") anim.SetInteger("WalkVar", 0);
                    else if (p.name == "Talking") anim.SetBool("Talking", false);
                }
                var keep = anim.transform.position; var keepR = anim.transform.rotation;
                anim.Play("Walk", 0, at);
                anim.Update(0f);
                anim.Update(0f);
                anim.transform.SetPositionAndRotation(keep, keepR);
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

        static void Render(Action<Camera, string> render, Camera cam, string dir, string name)
        {
            string path = Path.Combine(dir, name);
            if (!Ranch.EditorTools.ShotFilter.Want(path)) return;
            render(cam, path);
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
