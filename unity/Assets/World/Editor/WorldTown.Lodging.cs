using System.Collections.Generic;
using System.Linq;
using UnityEditor;
using UnityEngine;

namespace World.EditorTools
{
    /// <summary>
    /// A place for your horse at every place you can stay the night (user, Dec 25, 2026, B1412: "places you can stay -
    /// in the city or even throughout the world - need a visible place you can tie out (or stall) your horse while
    /// you're sleeping there"): beside each lodging's door a hitching rail, where your horse is tied for free, and a
    /// box stall with a hinged gate, where for 10 to 20 coins it is fed, watered and brushed (WorldInn).
    ///
    /// The spot is found here when the scene is built, not in make_world.py, so it never needs the world data
    /// (props.json) regenerated and always fits around whatever stands there now: walking out from the door to
    /// either side, the first spot where the stall and the rail are clear of every building, fence and street, off
    /// the roads and rivers, and on ground flat enough for a stall.
    /// </summary>
    public static partial class WorldTown
    {
        const string StallModel = "LodgingStall", GateModel = "LodgingStallGate", RailModel = "HitchRail";

        // Footprints in the stall's own space (Unity: x right, z out of the front): the stall with its hay bale on the
        // -x side, and the rail with room for a tied horse in front of it.
        static readonly Vector2 StallHalf = new Vector2(2.75f, 2.2f), StallMid = new Vector2(-0.25f, 0f);
        static readonly Vector2 RailHalf = new Vector2(1.6f, 1.9f), RailMid = new Vector2(0f, 1.2f);

        struct Box2 { public Vector2 c, h; public float yaw; }

        static void PlaceLodgings(Transform parent, PropFile file)
        {
            if (file.inns == null || file.inns.Length == 0) return;
            var stallPrefab = PrefabFor(StallModel);
            var gatePrefab = PrefabFor(GateModel);
            var railPrefab = PrefabFor(RailModel);
            if (stallPrefab == null || gatePrefab == null || railPrefab == null)
            {
                Debug.LogWarning("[World] lodging stall or rail model missing: no tie-outs or stalls at the lodgings");
                return;
            }

            // What stands in the way: every prop's footprint from its model's bounds (flat ground pieces don't count,
            // except streets, crossings and tracks, where no stall should stand).
            var footprint = new Dictionary<string, Rect>();
            var solids = new List<Box2>();
            var pads = new List<Box2>();          // the city's 74 m street cells: only their 60 m paved middle is free
            foreach (var p in file.props)
            {
                if (GroundsCheck.IsStreetCell(p.m))
                {
                    pads.Add(new Box2 { c = new Vector2(p.x, p.z), h = new Vector2(37f, 37f), yaw = p.r });
                    continue;
                }
                if (!footprint.TryGetValue(p.m, out var fr))
                {
                    fr = ModelFootprint(p.m);
                    footprint[p.m] = fr;
                }
                if (fr.width <= 0f) continue;
                float pad = fr.width * fr.height > 40f ? 1.2f : 0.3f;   // stand back from buildings (B1412)
                float sx = p.s != null && p.s.Length == 3 ? p.s[0] : 1f, sz = p.s != null && p.s.Length == 3 ? p.s[2] : 1f;
                var local = new Vector2(fr.center.x * sx, fr.center.y * sz);
                solids.Add(new Box2 { c = new Vector2(p.x, p.z) + Turn(local, p.r), h = new Vector2(fr.width * sx / 2f + pad, fr.height * sz / 2f + pad), yaw = p.r });
            }
            var roads = new List<Vector2[]>();
            foreach (var rd in file.roads ?? new Lane[0])
            {
                if (rd.flat == null) continue;
                var pts = new Vector2[rd.flat.Length / 2];
                for (int i = 0; i < pts.Length; i++) pts[i] = new Vector2(rd.flat[2 * i], rd.flat[2 * i + 1]);
                roads.Add(pts);
            }
            // gates and doors stay clear: a market's front gate (WorldMap.Fronts) and every city landmark's way in
            var clear = new List<Vector3>();
            foreach (var ft in WorldMap.Fronts) clear.Add(new Vector3(ft.x, ft.z, 22f));
            foreach (var lm in file.landmarks ?? new Door[0]) if (lm != null) clear.Add(new Vector3(lm.doorX, lm.doorZ, 14f));
            var rivers = new List<Vector4>();
            foreach (var rv in file.rivers ?? new Lane[0])
                if (rv.flat != null)
                    for (int i = 0; i + 3 < rv.flat.Length; i += 4) rivers.Add(new Vector4(rv.flat[i], rv.flat[i + 2], rv.flat[i + 3], 0f));

            // each lodging's pieces go straight under Places, so they stream and switch off by distance with the rest
            int placed = 0;
            foreach (var inn in file.inns)
            {
                inn.stallPrice = StallPrice(inn.price);
                if (!FindSpot(inn, solids, pads, clear, roads, rivers, out Vector2 at, out float yaw, out float y))
                {
                    Debug.LogWarning($"[World] lodging '{inn.name}': no clear spot for a stall and rail; horses there stay with you");
                    continue;
                }
                Vector3 fwd = Quaternion.Euler(0f, yaw, 0f) * Vector3.forward, right = Quaternion.Euler(0f, yaw, 0f) * Vector3.right;
                Vector3 stallAt = new Vector3(at.x, y, at.y);

                // the stall, its gate on the hinge post, and its walls
                var st = Put(parent, StallModel, stallPrefab, stallAt, yaw);
                AddStallColliders(st);
                var gate = Put(st.transform, GateModel, gatePrefab, Vector3.zero, 0f);
                gate.transform.localPosition = new Vector3(-0.62f, 0f, 1.9f);
                gate.transform.localRotation = Quaternion.identity;
                var leaf = gate.AddComponent<BoxCollider>();
                leaf.center = new Vector3(0.61f, 1.12f, 0f);
                leaf.size = new Vector3(1.22f, 2.2f, 0.1f);
                inn.gate = gate.transform;

                // the rail 5 m along the front, toward the door side, a little forward of the stall
                Vector3 railAt = stallAt + right * inn.railSide * 5.2f + fwd * 0.6f;
                railAt.y = Mathf.Min(y, Ground(inn, railAt.x, railAt.z));
                var rail = Put(parent, "LodgingRail", railPrefab, railAt, yaw);
                AddColliders(rail, 1, RailModel);

                // where the horse stands: head to the rail; in the middle of the stall, facing the gate
                Vector3 tie = railAt + fwd * 1.45f + right * 0.35f;
                inn.tieX = tie.x; inn.tieZ = tie.z; inn.tieY = Ground(inn, tie.x, tie.z); inn.tieFace = yaw + 180f;
                Vector3 inStall = stallAt - fwd * 0.15f;           // looking out over the gate
                inn.stallX = inStall.x; inn.stallZ = inStall.z; inn.stallY = y + 0.06f; inn.stallFace = yaw;
                inn.lodging = true;
                placed++;
            }
            Debug.Log($"[World] lodgings with a hitching rail and a stall for your horse: {placed} of {file.inns.Length}");
        }

        /// <summary>10 coins at a camp up to 20 at the Grand and Crown Hotels, by what a bed there costs.</summary>
        static int StallPrice(int bed) => Mathf.Clamp(Mathf.RoundToInt(8f + bed * 0.6f), 10, 20);

        static GameObject Put(Transform parent, string name, GameObject prefab, Vector3 at, float yaw)
        {
            var h = new GameObject(name).transform;
            h.SetParent(parent, false);
            h.position = at;
            h.rotation = Quaternion.Euler(0f, yaw, 0f);
            var inst = (GameObject)PrefabUtility.InstantiatePrefab(prefab, h);
            inst.transform.localPosition = Vector3.zero;
            inst.transform.localRotation = Quaternion.identity;
            foreach (var r in inst.GetComponentsInChildren<Renderer>(true))
                if (name != GateModel) GameObjectUtility.SetStaticEditorFlags(r.gameObject, StaticEditorFlags.BatchingStatic);
            return name == GateModel ? h.gameObject : inst;
        }

        /// <summary>Boxes for the stall's walls (Tools/world/build_town_art.py lodging_stall, in Unity space: front +z):
        /// back, both sides, the front panels either side of the gate, and the hay bale outside.</summary>
        static void AddStallColliders(GameObject st)
        {
            void Box(Vector3 c, Vector3 s) { var b = st.AddComponent<BoxCollider>(); b.center = c; b.size = s; }
            Box(new Vector3(0f, 1.3f, -1.86f), new Vector3(3.9f, 2.6f, 0.16f));
            Box(new Vector3(1.86f, 1.4f, 0f), new Vector3(0.16f, 2.8f, 3.9f));
            Box(new Vector3(-1.86f, 1.4f, 0f), new Vector3(0.16f, 2.8f, 3.9f));
            Box(new Vector3(-1.29f, 1.15f, 1.88f), new Vector3(1.3f, 2.3f, 0.16f));
            Box(new Vector3(1.29f, 1.15f, 1.88f), new Vector3(1.3f, 2.3f, 0.16f));
            Box(new Vector3(-2.37f, 0.19f, 0.6f), new Vector3(0.5f, 0.38f, 1.0f));
        }

        /// <summary>The stall and rail stand off to one side of the door, facing the same way as the building.</summary>
        static bool FindSpot(WorldInn.Inn inn, List<Box2> solids, List<Box2> pads, List<Vector3> clear, List<Vector2[]> roads, List<Vector4> rivers,
            out Vector2 at, out float yaw, out float y)
        {
            yaw = inn.face;
            Vector2 door = new Vector2(inn.x, inn.z);
            Vector2 f = Turn(Vector2.up, yaw), r = Turn(Vector2.right, yaw);
            var near = solids.Where(b => (b.c - door).sqrMagnitude < 130f * 130f).ToList();
            var tries = new List<(float score, Vector2 p, float side)>();
            for (float along = 7f; along <= 34f; along += 1.5f)
                for (float outw = -6f; outw <= 14f; outw += 2f)
                    foreach (float side in new[] { 1f, -1f })
                        tries.Add((along + Mathf.Abs(outw - 1f) * 0.6f + (along < 8.9f ? 500f : 0f), door + r * side * along + f * outw, side));
            // (nearer than 8.9 m the rail, 5.2 m back toward the door, stood across half of the front path: only where nothing else fits, B1984)
            // a built-up corner (the city's hotels and the horse market): look further, across the frontage and back
            for (float along = 0f; along <= 60f; along += 2f)
                for (float outw = -30f; outw <= 34f; outw += 2f)
                    foreach (float side in new[] { 1f, -1f })
                        if (along > 34f || outw < -6f || outw > 14f)
                            tries.Add((1000f + along + Mathf.Abs(outw - 1f) * 0.8f, door + r * side * along + f * outw, side));
            foreach (var t in tries.OrderBy(q => q.score))
            {
                // the stall's hay bale sits on its -x side; the rail goes on the side toward the door
                var stall = new Box2 { c = t.p + Turn(StallMid, yaw), h = StallHalf, yaw = yaw };
                Vector2 railC = t.p + r * (-t.side) * 5.2f + f * 0.6f;
                var rail = new Box2 { c = railC + Turn(RailMid, yaw), h = RailHalf, yaw = yaw };
                if (near.Any(b => Overlap(b, stall) || Overlap(b, rail))) continue;
                if (!OnPavement(pads, stall) || !OnPavement(pads, rail)) continue;
                if (clear.Any(c => (new Vector2(c.x, c.y) - t.p).sqrMagnitude < c.z * c.z || (new Vector2(c.x, c.y) - railC).sqrMagnitude < c.z * c.z)) continue;
                if (NearRoad(t.p, roads, 7.5f) || NearRoad(railC, roads, 6f)) continue;
                if (rivers.Any(w => (new Vector2(w.x, w.y) - t.p).sqrMagnitude < (w.z / 2f + 6f) * (w.z / 2f + 6f))) continue;
                // flat enough: the stall's corners within 0.5 m, and on dry ground
                float lo = float.MaxValue, hi = float.MinValue;
                foreach (var c in new[] { new Vector2(-2f, -2f), new Vector2(2f, -2f), new Vector2(-2f, 2f), new Vector2(2f, 2f), Vector2.zero })
                {
                    Vector2 q = t.p + Turn(c, yaw);
                    float g = Ground(inn, q.x, q.y);
                    lo = Mathf.Min(lo, g);
                    hi = Mathf.Max(hi, g);
                }
                if (hi - lo > 0.5f || lo < 0.6f) continue;
                at = t.p;
                y = lo;
                inn.railSide = -t.side;
                return true;
            }
            at = default;
            y = 0f;
            return false;
        }

        /// <summary>The ground, or the lodging's own level where it stands on a built pad (the city's streets).</summary>
        static float Ground(WorldInn.Inn inn, float x, float z)
        {
            float g = WorldBuilder.GroundAt(x, z);
            float atDoor = WorldBuilder.GroundAt(inn.x, inn.z);
            return Mathf.Abs(atDoor - inn.y) > 0.4f ? inn.y : g;
        }

        /// <summary>In the city, a box must stand wholly on a block's paving, off the street round it (1.5 m back from
        /// the kerb); out in the country, where there are no street cells, anywhere.</summary>
        static bool OnPavement(List<Box2> pads, Box2 b)
        {
            foreach (var pad in pads)
            {
                if (!Overlap(pad, b)) continue;
                Vector2 ax = Turn(Vector2.right, pad.yaw), az = Turn(Vector2.up, pad.yaw);
                Vector2 bx = Turn(Vector2.right, b.yaw) * b.h.x, bz = Turn(Vector2.up, b.yaw) * b.h.y;
                foreach (var c in new[] { b.c + bx + bz, b.c + bx - bz, b.c - bx + bz, b.c - bx - bz })
                {
                    Vector2 d = c - pad.c;
                    if (Mathf.Abs(Vector2.Dot(d, ax)) > 28.5f || Mathf.Abs(Vector2.Dot(d, az)) > 28.5f) return false;
                }
                return true;
            }
            return true;
        }

        static bool NearRoad(Vector2 p, List<Vector2[]> roads, float d)
        {
            float d2 = d * d;
            foreach (var pts in roads)
                for (int i = 0; i + 1 < pts.Length; i++)
                {
                    Vector2 a = pts[i], b = pts[i + 1], ab = b - a;
                    float t = ab.sqrMagnitude > 0f ? Mathf.Clamp01(Vector2.Dot(p - a, ab) / ab.sqrMagnitude) : 0f;
                    if ((a + ab * t - p).sqrMagnitude < d2) return true;
                }
            return false;
        }

        /// <summary>A model's footprint in its own x/z, from its meshes; zero width for flat ground pieces.</summary>
        static Rect ModelFootprint(string model)
        {
            var prefab = PrefabFor(model);
            if (prefab == null) return default;
            bool street = model.Contains("Street") || model.Contains("Crosswalk") || model.Contains("Track") || model.Contains("Asphalt") || model.Contains("Canal");
            bool any = false;
            Bounds b = default;
            var root = prefab.transform.worldToLocalMatrix;
            foreach (var mf in prefab.GetComponentsInChildren<MeshFilter>(true))
            {
                if (mf.sharedMesh == null) continue;
                var mb = mf.sharedMesh.bounds;
                var m = root * mf.transform.localToWorldMatrix;
                for (int i = 0; i < 8; i++)
                {
                    var c = m.MultiplyPoint3x4(mb.center + Vector3.Scale(mb.extents, new Vector3((i & 1) == 0 ? -1 : 1, (i & 2) == 0 ? -1 : 1, (i & 4) == 0 ? -1 : 1)));
                    if (!any) { b = new Bounds(c, Vector3.zero); any = true; }
                    else b.Encapsulate(c);
                }
            }
            if (!any) return default;
            if (b.size.y < 0.35f && !street) return default;
            return new Rect(b.min.x, b.min.z, b.size.x, b.size.z);
        }

        static Vector2 Turn(Vector2 v, float yawDeg)
        {
            float a = yawDeg * Mathf.Deg2Rad, c = Mathf.Cos(a), s = Mathf.Sin(a);
            return new Vector2(v.x * c + v.y * s, -v.x * s + v.y * c);      // Unity's turn about +y, seen from above
        }

        static bool Overlap(Box2 a, Box2 b)
        {
            Vector2[] axes = { Turn(Vector2.right, a.yaw), Turn(Vector2.up, a.yaw), Turn(Vector2.right, b.yaw), Turn(Vector2.up, b.yaw) };
            Vector2 ax0 = axes[0], az0 = axes[1], bx0 = axes[2], bz0 = axes[3];
            Vector2 d = b.c - a.c;
            foreach (var n in axes)
            {
                float ra = a.h.x * Mathf.Abs(Vector2.Dot(ax0, n)) + a.h.y * Mathf.Abs(Vector2.Dot(az0, n));
                float rb = b.h.x * Mathf.Abs(Vector2.Dot(bx0, n)) + b.h.y * Mathf.Abs(Vector2.Dot(bz0, n));
                if (Mathf.Abs(Vector2.Dot(d, n)) > ra + rb) return false;
            }
            return true;
        }

        // ------------------------------------------------------------------ stills

        static readonly string[] StillLodgings = { "Miller Homestead", "Grand Hotel", "Crown Hotel", "City Horse Market", "West Range Ranch", "Line Camp", "Hollis Farm" };

        /// <summary>Lodging stills (prefix world-lodging): a homestead, the hotels, the horse market and the far west camp,
        /// each from in front of its rail and stall.</summary>
        public static (string name, Vector2 from, Vector2 to, float eye)[] LodgingViews()
        {
            var list = new List<(string, Vector2, Vector2, float)>();
            var inns = UnityEngine.Object.FindFirstObjectByType<WorldInn>();
            if (inns == null) return list.ToArray();
            foreach (var inn in inns.inns)
            {
                if (inn == null || !inn.lodging || System.Array.IndexOf(StillLodgings, inn.name) < 0) continue;
                Vector2 tie = new Vector2(inn.tieX, inn.tieZ), stall = new Vector2(inn.stallX, inn.stallZ);
                Vector2 mid = (tie + stall) / 2f;
                Vector2 outw = Turn(Vector2.up, inn.tieFace + 180f);
                string key = "world-lodging-" + inn.name.ToLowerInvariant().Replace(' ', '-');
                var eye = mid + outw * 11f + (tie - stall).normalized * 2f;
                list.Add((key + "-before", eye, mid, 2.0f));   // the same frame without the rail, stall and horses
                list.Add((key, eye, mid, 2.0f));
            }
            return list.ToArray();
        }

        /// <summary>Before each still: hides the rails, stalls and still horses for a "-before" frame, shows them otherwise.</summary>
        public static void LodgingShowFor(string still)
        {
            bool show = !still.EndsWith("-before");
            var world = GameObject.Find("World");
            var places = world != null ? world.transform.Find("Places") : null;
            if (places != null)
                foreach (Transform t in places)
                    if (t.name == StallModel || t.name == "LodgingRail")
                        foreach (var r in t.GetComponentsInChildren<Renderer>(true)) r.enabled = show;
            foreach (var go in UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsInactive.Exclude, FindObjectsSortMode.None))
                if (go.name.StartsWith("LodgingStill") && go.name != "LodgingStillSpot")
                    foreach (var r in go.GetComponentsInChildren<Renderer>(true)) r.enabled = show;
        }

        /// <summary>For the stills: a horse tied at each rail and one in each stall, gates shut. Returns what to remove.</summary>
        public static List<GameObject> LodgingStillShow()
        {
            var made = new List<GameObject>();
            var inns = UnityEngine.Object.FindFirstObjectByType<WorldInn>();
            if (inns == null) return made;
            var breeds = new List<string>();
            foreach (var b in global::Breeds.BreedCatalog.All) if (b != null && global::Backlog.HorseDealer.Template(b.name) != null) breeds.Add(b.name);
            if (breeds.Count == 0) return made;
            int k = 0;
            foreach (var inn in inns.inns)
            {
                if (inn == null || !inn.lodging || System.Array.IndexOf(StillLodgings, inn.name) < 0) continue;   // few horses: still memory
                for (int s = 0; s < 2; s++)
                {
                    var slot = new GameObject("LodgingStillSpot").transform;
                    slot.position = s == 0 ? new Vector3(inn.tieX, inn.tieY, inn.tieZ) : new Vector3(inn.stallX, inn.stallY, inn.stallZ);
                    slot.rotation = Quaternion.Euler(0f, s == 0 ? inn.tieFace : inn.stallFace, 0f);
                    var go = global::Economy.RosaPen.MakeDisplay(global::Backlog.HorseDealer.Template(breeds[(k * 7) % breeds.Count]), k, slot, "LodgingStill" + k);
                    if (go != null) made.Add(go);
                    made.Add(slot.gameObject);
                    k++;
                }
            }
            Debug.Log("[World] lodging still horses: " + k);
            return made;
        }
    }
}
