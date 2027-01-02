using System;
using System.Collections.Generic;
using System.Linq;
using UnityEditor;
using UnityEngine;
using UnityEngine.Rendering;

namespace CityLife.EditorTools
{
    /// <summary>
    /// The city's small parks (B2241). One block in ten away from downtown is a lawn (make_world.py CITY_PARKS, the model
    /// CityLawnBlock), and a lawn was all it was: six trees wherever the dice put them and two benches in the open, 20 cm over
    /// the grass. Each now has brick walks from the middle of its four sides to a brick square with one of the city's
    /// gardens on it (<see cref="CityLifeBuild"/>.LotGardens moves those in), the benches beside the walks on paving of their
    /// own, and shade trees on the four lawns between, clear of the walks (WorldTown.ClearTrees and LandmarkTrees, which plant
    /// <see cref="Trees"/>). The paving is one small mesh for all of them.
    /// </summary>
    public static class CityLawnParks
    {
        public const float Lawn = 0.05f;                       // the ground is this far under the model's own zero (make_world.py)
        const float Top = 0.055f, Walk = 1.5f, Square = 12.6f, End = 26.9f, Side = 0.25f, Rim = 0.16f;       // the paving over the lawn; half widths; the sidewalk's edge; its height there; the stone edging
        const float BenchAt = 17f, BenchOut = 2.35f;

        /// <summary>The middles of the gardens, on the paving, for LotGardens.</summary>
        public static readonly List<Vector3> Gardens = new List<Vector3>();

        /// <summary>The trees of one park as world.json tree entries (x, z, kind, scale, yaw): up to three on each of its four lawns, moved and
        /// left out by the park's own place, so no two parks look the same and every build gives the same ones.</summary>
        public static IEnumerable<float> Trees(float x, float z)
        {
            int n = 0;
            float Dice() { n++; return Mathf.Repeat(Mathf.Sin(x * 12.9898f + z * 78.233f + n * 37.719f) * 43758.55f, 1f); }
            for (int k = 0; k < 4; k++)
            {
                float sx = k % 2 == 0 ? -1f : 1f, sz = k < 2 ? -1f : 1f;
                foreach (var (ax, az, chance) in new[] { (19.8f, 19.8f, 1f), (7.6f, 20.6f, 0.72f), (20.6f, 8.4f, 0.72f) })
                {
                    float there = Dice(), dx = Dice() * 2.4f - 1.2f, dz = Dice() * 2.4f - 1.2f, kind = Mathf.Min(2f, Mathf.Floor(Dice() * 3f)), size = Mathf.Lerp(0.62f, 0.92f, Dice()), yaw = Dice() * 360f;
                    if (there > chance) continue;
                    yield return x + sx * ax + dx; yield return z + sz * az + dz; yield return kind; yield return size; yield return yaw;
                }
            }
        }

        /// <summary>Flat pieces of paving with the sides that show. Part 0 is brick, part 1 stone.</summary>
        sealed class Kit
        {
            readonly List<Vector3> v = new List<Vector3>(), n = new List<Vector3>();
            readonly List<Vector2> uv = new List<Vector2>();
            readonly List<int>[] tri = { new List<int>(), new List<int>() };

            /// <summary>Three or four corners in a row around the piece; it shows toward want.</summary>
            public void Face(int sub, Vector3 want, params Vector3[] p)
            {
                int at = v.Count;
                Vector3 up = Vector3.Cross(p[1] - p[0], p[2] - p[0]).normalized;
                bool turn = Vector3.Dot(up, want) < 0f;
                if (turn) up = -up;
                float meters = sub == 0 ? 6f : 4f;                         // what the two pictures cover (build_town_art.py UV)
                foreach (var q in p)
                {
                    v.Add(q); n.Add(up);
                    uv.Add((Mathf.Abs(want.y) > 0.5f ? new Vector2(q.x, q.z) : Mathf.Abs(want.x) > 0.5f ? new Vector2(q.z, q.y) : new Vector2(q.x, q.y)) / meters);
                }
                for (int k = 2; k < p.Length; k++) tri[sub].AddRange(turn ? new[] { at, at + k, at + k - 1 } : new[] { at, at + k - 1, at + k });
            }

            /// <summary>One slab from a to b along the way out (d), from side s0 to s1 (along r), its top rising from h0 to h1, with the walls that show.</summary>
            public void Slab(int sub, Vector3 d, float a, float b, float s0, float s1, float h0, float h1, bool lo, bool hi)
            {
                var r = new Vector3(d.z, 0f, -d.x);
                Vector3 P(float along, float side, float y) => d * along + r * side + Vector3.up * y;
                Face(sub, Vector3.up, P(a, s0, h0), P(b, s0, h1), P(b, s1, h1), P(a, s1, h0));
                if (lo) Face(sub, -r, P(a, s0, -0.06f), P(b, s0, -0.06f), P(b, s0, h1), P(a, s0, h0));
                if (hi) Face(sub, r, P(a, s1, -0.06f), P(b, s1, -0.06f), P(b, s1, h1), P(a, s1, h0));
            }

            public Mesh Made(string name)
            {
                var mesh = new Mesh { name = name };
                mesh.SetVertices(v); mesh.SetNormals(n); mesh.SetUVs(0, uv);
                mesh.subMeshCount = 2;
                mesh.SetTriangles(tri[0], 0); mesh.SetTriangles(tri[1], 1);
                mesh.RecalculateTangents();
                mesh.RecalculateBounds();
                return mesh;
            }
        }

        // ------------------------------------------------------------------ Central Park (B2273)

        // The four lawns around the fountain had no walk at all: its ring of benches and lamps stood in the grass, and the playground's
        // edge ran under the feet of one bench. Now a round brick plaza lies under the ring, with walks to the park's four corners,
        // where the crossings are, to the pavilion's steps and to the bandshell, and a short one to the playground, which has moved to
        // the open east lawn. The ranger's post keeps the west lawn.
        public static readonly Vector2 Central = new Vector2(3709f, 3609f);
        public const float PlayEast = 35f;                     // the playground's middle, this far east of the fountain
        public const float PlayBenches = 6.2f;                 // the two benches beyond the playground, this far south of its middle (B2351)
        const float Plaza = 18.6f, Basin = 3.85f, Corner = 63.9f;      // the plaza's edge, just inside the fountain's foot, and the corner sidewalks' inner edge
        // (way out, how far, whether it ends at a corner sidewalk)
        static readonly (float yaw, float end, bool corner)[] CentralWalks =
        {
            (45f, Corner * 1.41421356f, true), (135f, Corner * 1.41421356f, true), (225f, Corner * 1.41421356f, true), (315f, Corner * 1.41421356f, true),
            (0f, 43.15f, false), (180f, 34.85f, false), (90f, PlayEast - 5.75f, false),
        };

        static Vector3 Way(float yaw) => new Vector3(Mathf.Sin(yaw * Mathf.Deg2Rad), 0f, Mathf.Cos(yaw * Mathf.Deg2Rad));

        /// <summary>Whether a tree at this place would stand on Central Park's paving or its playground (WorldTown.ClearTrees).</summary>
        public static bool OnCentralPaving(float x, float z)
        {
            var p = new Vector3(x - Central.x, 0f, z - Central.y);
            if (Mathf.Abs(p.x) > 70f || Mathf.Abs(p.z) > 70f) return false;
            if (p.magnitude < Plaza + 2f || Mathf.Abs(p.x - PlayEast) < 8.5f && Mathf.Abs(p.z) < 7.5f) return true;
            foreach (var (yaw, end, _) in CentralWalks)
            {
                Vector3 d = Way(yaw); float along = Vector3.Dot(p, d);
                if (along > 0f && along < end + 1f && (p - d * along).magnitude < Walk + 1.7f) return true;
            }
            return false;
        }

        /// <summary>The plaza and the walks, zero at the lawn under the fountain's middle.</summary>
        public static Mesh CentralPaving()
        {
            var kit = new Kit();
            const int Parts = 64;
            float lip = Top + 0.012f;
            void Ring(int sub, float r0, float r1, float y, bool wall)
            {
                for (int k = 0; k < Parts; k++)
                {
                    Vector3 a = Way(360f * k / Parts), b = Way(360f * (k + 1) / Parts), h = Vector3.up * y;
                    kit.Face(sub, Vector3.up, a * r0 + h, a * r1 + h, b * r1 + h, b * r0 + h);
                    if (wall) kit.Face(sub, (a + b).normalized, a * r1 + Vector3.up * -0.06f, b * r1 + Vector3.up * -0.06f, b * r1 + h, a * r1 + h);
                }
            }
            Ring(0, Basin, Plaza - 0.1f, Top, false);
            foreach (var (r0, r1) in new[] { (Basin, 4.6f), (10.1f, 10.4f), (Plaza - 0.3f, Plaza) }) Ring(1, r0, r1, lip, r1 == Plaza);       // stone by the basin, a band and the edge
            foreach (var (yaw, end, corner) in CentralWalks)
            {
                Vector3 d = Way(yaw), r = new Vector3(d.z, 0f, -d.x);
                float w = Walk - Rim, from = Plaza - 0.14f, stop = corner ? end - Walk : end, ramp = corner ? stop - 2.3f : stop;
                kit.Slab(0, d, from, ramp, -w, w, Top, Top, false, false);
                if (corner) kit.Slab(0, d, ramp, stop, -w, w, Top, Side, false, false);
                foreach (float s in new[] { -1f, 1f })
                {
                    float s0 = s < 0f ? -Walk : w, s1 = s < 0f ? -w : Walk;
                    kit.Slab(1, d, from, ramp, s0, s1, lip, lip, true, true);
                    if (corner) kit.Slab(1, d, ramp, stop, s0, s1, lip, Side + 0.004f, true, true);
                }
                if (corner) kit.Face(0, Vector3.up, d * stop - r * Walk + Vector3.up * Side, d * end + Vector3.up * Side, d * stop + r * Walk + Vector3.up * Side);       // into the sidewalk's corner
            }
            // From the playground's walk around its corner to a strip along the south side, where the grown-ups' benches stand.
            {
                Vector3 east = Vector3.right, south = Vector3.back;                                  // a slab's sides run south for east, and west for south
                const float W0 = PlayEast - 7.25f, W1 = PlayEast - 5.75f, E1 = PlayEast + 4.2f, Near = 4.95f, Far = PlayBenches + 0.65f;
                kit.Slab(0, south, Walk, Far, -W1, -W0, Top, Top, false, false);
                kit.Slab(0, east, W1, E1, Near, Far, Top, Top, false, false);
                kit.Slab(1, east, W1, E1, Near, Near + Rim, lip, lip, true, true);
                kit.Slab(1, east, W0, E1, Far - Rim, Far, lip, lip, true, true);
                kit.Slab(1, south, Near, Far, -E1, -E1 + Rim, lip, lip, true, true);
                kit.Slab(1, south, Walk, Far, -W0 - Rim, -W0, lip, lip, true, true);
                kit.Slab(1, south, Walk, Near, -W1, -W1 + Rim, lip, lip, true, true);
            }
            return kit.Made("City_Central_Park_Walks");
        }

        /// <summary>Lays Central Park's paving and gives the places where no grass may grow.</summary>
        static IEnumerable<Vector4> BuildCentral(Transform holder, float lawn, Material brick, Material stone)
        {
            var go = new GameObject("CentralParkWalks");
            go.transform.SetParent(holder, false);
            go.transform.position = new Vector3(Central.x, lawn, Central.y);
            var mesh = CentralPaving();
            go.AddComponent<MeshFilter>().sharedMesh = mesh;
            var mr = go.AddComponent<MeshRenderer>();
            mr.sharedMaterials = new[] { brick, stone };
            mr.shadowCastingMode = ShadowCastingMode.Off;
            go.AddComponent<MeshCollider>().sharedMesh = mesh;
            var lod = go.AddComponent<LODGroup>();
            lod.fadeMode = LODFadeMode.None;
            lod.SetLODs(new[] { new LOD(0.25f, new Renderer[] { mr }) });
            lod.RecalculateBounds();
            Vector4 Box(float x, float z, float hx, float hz) => new Vector4(Central.x + x - hx, Central.y + z - hz, Central.x + x + hx, Central.y + z + hz);
            yield return Box(0f, 0f, 13.6f, 13.6f);
            yield return Box(0f, 0f, 19f, 7.6f);
            yield return Box(0f, 0f, 7.6f, 19f);
            yield return Box(PlayEast, 0f, 5.8f, 5.0f);                                              // its wood chips, which the lawn grew through (B2416)
            yield return Box(PlayEast - 6.5f, -4.2f, 1.35f, 3.25f);                                  // the playground's benches
            yield return Box(PlayEast - 1.5f, -5.9f, 6.3f, 1.55f);
            foreach (var (yaw, end, corner) in CentralWalks)
            {
                Vector3 d = Way(yaw); float mid = (Plaza + end) * 0.5f, half = (end - Plaza) * 0.5f;
                if (!corner) { yield return Box(d.x * mid, d.z * mid, Mathf.Abs(d.x) * half + Mathf.Abs(d.z) * 2.1f, Mathf.Abs(d.z) * half + Mathf.Abs(d.x) * 2.1f); continue; }
                for (float a = Plaza; a < end; a += 2.6f) yield return Box(d.x * a, d.z * a, 2.2f, 2.2f);                 // a chain of squares along a slanted walk
            }
        }

        // ------------------------------------------------------------------ what the lawns have been through (B2484)

        // Short cuts people take over Central Park's grass, in meters from the fountain.
        static readonly Vector2[][] ShortCuts =
        {
            new[] { new Vector2(41.2f, 3.6f), new Vector2(45f, 10f), new Vector2(50f, 22f), new Vector2(52.5f, 37f), new Vector2(57.5f, 54f) },          // the playground to the northeast corner
            new[] { new Vector2(40.0f, -7.3f), new Vector2(45f, -19f), new Vector2(49.5f, -34f), new Vector2(57f, -52f) },                               // its benches to the southeast corner
            new[] { new Vector2(-18.2f, 5f), new Vector2(-31f, 12f), new Vector2(-46f, 17f), new Vector2(-62.5f, 20f) },                                 // the fountain to the west sidewalk
            new[] { new Vector2(6f, 41f), new Vector2(20f, 48f), new Vector2(38f, 50f), new Vector2(50f, 54.5f) },                                       // the pavilion to the northeast walk
        };

        /// <summary>The elm as a tree the ground can grow (B2540, Tools/city/build_park_elm.py): the whole one up close, the light one from
        /// about 35 m, and far off the world's own flat picture of a broad tree. Each has the world's patch of shade for where the real
        /// shadows stop (WorldBuilder.ShadeOf). Null when a part is missing.</summary>
        static GameObject Elm()
        {
            const string Made = "Assets/World/Generated/";
            string[] models = { global::World.EditorTools.WorldBuilder.RanchTree("TreePark"), global::World.EditorTools.WorldBuilder.RanchTree("TreeParkFar"), "Assets/World/Art/Models/Imp_TreeA.fbx" };
            var shade = AssetDatabase.LoadAssetAtPath<Material>(Made + "Materials/TreeShade.mat");
            var patch = AssetDatabase.LoadAssetAtPath<Mesh>(Made + "Materials/TreeShade.asset");
            foreach (var m in models) if (AssetDatabase.LoadAssetAtPath<GameObject>(m) == null) { Debug.LogWarning("[CityLife] park elms FAIL: no " + m); return null; }
            if (shade == null || patch == null) Debug.LogWarning("[CityLife] park elms FAIL: no shade for the far ones");
            var root = new GameObject("TreePark");
            var from = new[] { 0.28f, 0.05f, 0.0006f };
            var levels = new LOD[3];
            for (int k = 0; k < 3; k++)
            {
                var model = global::World.EditorTools.WorldBuilder.TreeModel(models[k]);
                model.name = "LOD" + k;
                var level = new GameObject("Level" + k).transform;
                level.SetParent(root.transform, false);
                if (k == 2) level.localScale = new Vector3(0.9f, 0.83f, 0.9f);                // that picture is of a taller tree
                model.transform.SetParent(level, false);
                var seen = model.GetComponentsInChildren<Renderer>().ToList();
                if (k == 2) foreach (var r in seen) r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                if (shade != null && patch != null)
                {
                    var under = new GameObject("Shade" + k);
                    under.transform.SetParent(root.transform, false);
                    under.transform.localScale = new Vector3(4.9f, 7.6f, 3.2f);               // the crown's radius, its middle, half its height
                    under.AddComponent<MeshFilter>().sharedMesh = patch;
                    var ur = under.AddComponent<MeshRenderer>();
                    ur.sharedMaterial = shade;
                    ur.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                    ur.receiveShadows = false;
                    ur.lightProbeUsage = UnityEngine.Rendering.LightProbeUsage.Off;
                    ur.reflectionProbeUsage = UnityEngine.Rendering.ReflectionProbeUsage.Off;
                    seen.Add(ur);
                }
                levels[k] = new LOD(from[k], seen.ToArray());
            }
            var lod = root.AddComponent<LODGroup>();
            lod.fadeMode = LODFadeMode.None;
            lod.SetLODs(levels);
            lod.RecalculateBounds();
            var trunk = root.AddComponent<CapsuleCollider>();
            trunk.center = new Vector3(0f, 1.7f, 0f); trunk.height = 3.4f; trunk.radius = 0.32f;
            var prefab = PrefabUtility.SaveAsPrefabAsset(root, Made + "Prefabs/TreePark.prefab");
            UnityEngine.Object.DestroyImmediate(root);
            return prefab;
        }

        /// <summary>Elms in place of the broad trees of Central Park and the small parks (B2540), which were closed balls of leaves from the
        /// playground and the plaza. Each stands where a tree of the world's own stood; where two stood closer than 6 m only one comes back.
        /// A tree whose crown would touch a building or a lamp stays as it was, and so do the pines. They are still the ground's trees, so
        /// they draw in batches, turn with the seasons and are known to the camera.</summary>
        static string Elms(IEnumerable<Vector3> parks, bool inCentral)
        {
            var elm = Elm();
            if (elm == null) return "no elms";
            var lawns = parks.Select(q => new Vector3(q.x, q.z, 27f)).ToList();                // x, z and half the side of each park
            if (inCentral) lawns.Add(new Vector3(Central.x, Central.y, 66f));
            var at = new List<Vector2>();
            int left = 0, thinned = 0;
            Physics.SyncTransforms();
            foreach (var land in UnityEngine.Object.FindObjectsByType<Terrain>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                var td = land.terrainData;
                if (td == null) continue;
                Vector3 zero = land.transform.position, size = td.size;
                var here = lawns.Where(q => q.x + q.z > zero.x && q.x - q.z < zero.x + size.x && q.y + q.z > zero.z && q.y - q.z < zero.z + size.z).ToArray();
                if (here.Length == 0) continue;
                var kinds = td.treePrototypes.Where(k => k.prefab == null || k.prefab.name != "TreePark").ToArray();
                var stay = new List<TreeInstance>();
                int grew = 0;
                foreach (var t in td.treeInstances)
                {
                    float x = zero.x + t.position.x * size.x, z = zero.z + t.position.z * size.z;
                    string kind = t.prototypeIndex >= 0 && t.prototypeIndex < kinds.Length && kinds[t.prototypeIndex].prefab != null ? kinds[t.prototypeIndex].prefab.name : "";
                    if (!here.Any(q => Mathf.Abs(x - q.x) < q.z && Mathf.Abs(z - q.y) < q.z) || !(kind.StartsWith("Tree") || kind.StartsWith("Autumn"))) { stay.Add(t); continue; }
                    if (at.Any(e => (e - new Vector2(x, z)).sqrMagnitude < 36f)) { thinned++; continue; }
                    var foot = new Vector3(x, zero.y + land.SampleHeight(new Vector3(x, 0f, z)), z);
                    float grown = Mathf.Lerp(0.78f, 1.08f, Mathf.Repeat(x * 0.713f + z * 0.291f, 1f));
                    // (the ground's own collider holds the old trees' trunks)
                    if (Physics.OverlapBox(foot + Vector3.up * (7.8f * grown), new Vector3(3.6f, 3.4f, 3.6f) * grown, Quaternion.identity, ~(1 << 2), QueryTriggerInteraction.Ignore).Any(c => !(c is TerrainCollider))) { stay.Add(t); left++; continue; }
                    var e2 = t;
                    e2.prototypeIndex = kinds.Length;
                    e2.widthScale = grown * Mathf.Lerp(0.92f, 1.06f, Mathf.Repeat(x * 0.37f, 1f));
                    e2.heightScale = grown;
                    stay.Add(e2);
                    at.Add(new Vector2(x, z));
                    grew++;
                }
                if (grew == 0) continue;
                td.treePrototypes = kinds.Append(new TreePrototype { prefab = elm, bendFactor = 0f }).ToArray();
                td.SetTreeInstances(stay.ToArray(), true);
                EditorUtility.SetDirty(td);
                land.Flush();
            }
            if (at.Count < 60) Debug.LogWarning($"[CityLife] park elms FAIL: only {at.Count} elms in {lawns.Count} parks");
            return $"{at.Count} elms in {lawns.Count} parks ({thinned} close pairs thinned, {left} trees left as they were)";
        }

        /// <summary>Stripes of the mower, dry patches and clover on every park's lawn, bare earth around its trees, and trodden short
        /// cuts over Central Park's. The lawns were one even green from sidewalk to sidewalk. Drawn by World/StreetWear, which makes
        /// the ground under it lighter or darker, from Tools/city/make_lawn_wear.py's two pictures.</summary>
        static string Wear(Transform holder, IEnumerable<Vector3> parks, float? central, global::World.WorldGrass grass)
        {
            const string art = "Assets/CityLife/Art/";
            var shader = Shader.Find("World/StreetWear");
            var lawnTex = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "Lawn_Wear.png"); var pathTex = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "Lawn_Path.png");
            if (shader == null || lawnTex == null || pathTex == null) { Debug.LogWarning("[CityLife] lawn wear FAIL: World/StreetWear, Lawn_Wear.png or Lawn_Path.png missing"); return "no wear"; }
            var lawnMat = new Material(shader) { name = "CityPark_LawnWear" }; lawnMat.SetTexture("_BaseMap", lawnTex);
            var pathMat = new Material(shader) { name = "CityPark_Trodden", renderQueue = (int)RenderQueue.Transparent - 68 }; pathMat.SetTexture("_BaseMap", pathTex);
            // How much of the picture each color takes. Dry grass turns yellower, not only paler; where feet and roots have worn
            // through, red goes up and green down, which makes brown of green (so a color here can be below zero).
            var dry = new Color(0.84f, 0.60f, 0.33f); var earth = new Color(0.30f, -0.17f, 0.20f);
            const float Lift = 0.014f;

            var trees = new List<Vector2>();
            foreach (var land in UnityEngine.Object.FindObjectsByType<Terrain>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                if (land.terrainData == null) continue;
                Vector3 zero = land.transform.position, size = land.terrainData.size;
                foreach (var t in land.terrainData.treeInstances) trees.Add(new Vector2(zero.x + t.position.x * size.x, zero.z + t.position.z * size.z));
            }
            var bare = new List<Vector4>();
            int rings = 0, cuts = 0;

            void Lay(Vector3 mid, float half, Func<float, float, bool> skip, Vector2[][] paths, string name)
            {
                var v = new List<Vector3>(); var uv = new List<Vector2>(); var c = new List<Color>(); var lawn = new List<int>(); var worn = new List<int>();
                void Quad(List<int> to, Vector3[] p, Vector2[] q, Color[] k)
                {
                    int at = v.Count;
                    for (int i = 0; i < 4; i++) { v.Add(p[i]); uv.Add(q[i]); c.Add(k[i]); }
                    bool up = Vector3.Cross(p[1] - p[0], p[2] - p[0]).y > 0f;
                    to.AddRange(up ? new[] { at, at + 1, at + 2, at, at + 2, at + 3 } : new[] { at, at + 2, at + 1, at, at + 3, at + 2 });
                }
                Color Show(Color k, float a) { k.a = a; return k; }
                const float Cell = 2f;
                int n = Mathf.FloorToInt(half / Cell);
                for (int i = -n; i < n; i++)
                    for (int j = -n; j < n; j++)
                    {
                        float x = i * Cell, z = j * Cell;
                        if (skip(x, z) && skip(x + Cell, z) && skip(x, z + Cell) && skip(x + Cell, z + Cell)) continue;      // under the paving or the chips
                        var p = new[] { new Vector3(x, Lift, z), new Vector3(x, Lift, z + Cell), new Vector3(x + Cell, Lift, z + Cell), new Vector3(x + Cell, Lift, z) };
                        Quad(lawn, p, p.Select(q => new Vector2(mid.x + q.x, mid.z + q.z) / 64f).ToArray(), p.Select(_ => Show(dry, 1f)).ToArray());
                    }
                foreach (var t in trees)
                {
                    var d = new Vector2(t.x - mid.x, t.y - mid.z);
                    if (Mathf.Abs(d.x) > half - 1.5f || Mathf.Abs(d.y) > half - 1.5f || skip(d.x, d.y)) continue;
                    float turn = Mathf.Repeat(t.x * 7.3f + t.y * 3.1f, 6.28f), r = 1.7f + 0.5f * Mathf.Repeat(t.x * 0.37f, 1f), u0 = rings % 2 * 0.25f;
                    Vector3 a = new Vector3(Mathf.Cos(turn), 0f, Mathf.Sin(turn)) * r, b = new Vector3(-a.z, 0f, a.x), o = new Vector3(d.x, Lift + 0.004f, d.y);
                    // the picture's lower half holds the rings; its rows run from the top
                    Quad(worn, new[] { o - a - b, o - a + b, o + a + b, o + a - b }, new[] { new Vector2(u0 + 0.002f, 0.004f), new Vector2(u0 + 0.002f, 0.496f), new Vector2(u0 + 0.248f, 0.496f), new Vector2(u0 + 0.248f, 0.004f) },
                         Enumerable.Repeat(Show(earth, 1f), 4).ToArray());
                    bare.Add(new Vector4(t.x - r * 0.45f, t.y - r * 0.45f, t.x + r * 0.45f, t.y + r * 0.45f));
                    rings++;
                }
                foreach (var way in paths)
                {
                    // a soft curve through the points, a step every meter and a half
                    var line = new List<Vector2>();
                    for (int k = 0; k + 1 < way.Length; k++)
                    {
                        Vector2 a = way[Mathf.Max(k - 1, 0)], b = way[k], d = way[k + 1], e = way[Mathf.Min(k + 2, way.Length - 1)];
                        int steps = Mathf.Max(2, Mathf.CeilToInt((d - b).magnitude / 1.5f));
                        for (int q = k == 0 ? 0 : 1; q <= steps; q++)
                        {
                            float t = q / (float)steps;
                            line.Add(0.5f * (2f * b + (d - a) * t + (2f * a - 5f * b + 4f * d - e) * t * t + (3f * b - a - 3f * d + e) * t * t * t));
                        }
                    }
                    float gone = 0f;
                    for (int k = 0; k + 1 < line.Count; k++)
                    {
                        Vector2 Out(int q) { var d = (line[Mathf.Min(q + 1, line.Count - 1)] - line[Mathf.Max(q - 1, 0)]).normalized; return new Vector2(-d.y, d.x) * 1.15f; }
                        Vector2 o0 = Out(k), o1 = Out(k + 1);
                        float u0 = gone / 12f; gone += (line[k + 1] - line[k]).magnitude; float u1 = gone / 12f;
                        float s0 = k == 0 ? 0.4f : 0.8f, s1 = k + 2 == line.Count ? 0.4f : 0.8f;
                        Vector3 P(Vector2 q) => new Vector3(q.x, Lift + 0.004f, q.y);
                        Quad(worn, new[] { P(line[k] - o0), P(line[k] + o0), P(line[k + 1] + o1), P(line[k + 1] - o1) }, new[] { new Vector2(u0, 0.504f), new Vector2(u0, 0.996f), new Vector2(u1, 0.996f), new Vector2(u1, 0.504f) },
                             new[] { Show(earth, s0), Show(earth, s0), Show(earth, s1), Show(earth, s1) });
                        Vector2 m = new Vector2(mid.x, mid.z) + (line[k] + line[k + 1]) * 0.5f;
                        bare.Add(new Vector4(m.x - 0.55f, m.y - 0.55f, m.x + 0.55f, m.y + 0.55f));
                    }
                    cuts++;
                }
                var mesh = new Mesh { name = name, indexFormat = v.Count > 65000 ? IndexFormat.UInt32 : IndexFormat.UInt16, subMeshCount = 2 };
                mesh.SetVertices(v); mesh.SetUVs(0, uv); mesh.SetColors(c); mesh.SetTriangles(lawn, 0); mesh.SetTriangles(worn, 1);
                mesh.RecalculateNormals(); mesh.RecalculateBounds();
                var go = new GameObject(name) { layer = 2 };
                go.transform.SetParent(holder, false);
                go.transform.position = mid;
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                var mr = go.AddComponent<MeshRenderer>();
                mr.sharedMaterials = new[] { lawnMat, pathMat };
                mr.shadowCastingMode = ShadowCastingMode.Off;
                mr.receiveShadows = false;
                var lod = go.AddComponent<LODGroup>();
                lod.fadeMode = LODFadeMode.None;
                lod.SetLODs(new[] { new LOD(0.3f, new Renderer[] { mr }) });                  // the shader has faded it out by then
                lod.RecalculateBounds();
            }

            foreach (var at in parks)
                Lay(at + Vector3.down * Lawn, 27f, (x, z) => Mathf.Max(Mathf.Abs(x), Mathf.Abs(z)) < Square - 0.1f || Mathf.Min(Mathf.Abs(x), Mathf.Abs(z)) < Walk - 0.1f, new Vector2[0][], "CityPark_Wear");
            if (central != null)
                Lay(new Vector3(Central.x, central.Value - Lawn, Central.y), 64f, (x, z) => x * x + z * z < (Plaza - 0.2f) * (Plaza - 0.2f) || Mathf.Abs(x - PlayEast) < 5.4f && Mathf.Abs(z) < 4.6f, ShortCuts, "CentralPark_Wear");
            if (grass != null) grass.streetEdges = (grass.streetEdges ?? new Vector4[0]).Concat(bare).ToArray();
            if (cuts != (central != null ? ShortCuts.Length : 0) || rings == 0) Debug.LogWarning($"[CityLife] lawn wear FAIL: {cuts} trodden paths and bare earth around {rings} trees");
            return $"wear on their lawns, {cuts} trodden short cuts and bare earth around {rings} trees";
        }

        /// <summary>The walks, the square and the benches' places, zero at the lawn in the middle of the park. Submesh 0 is brick, 1 stone.</summary>
        public static Mesh Paving()
        {
            var kit = new Kit();
            void Face(int sub, Vector3 want, params Vector3[] p) => kit.Face(sub, want, p);
            void Slab(int sub, Vector3 d, float a, float b, float s0, float s1, float h0, float h1, bool lo, bool hi) => kit.Slab(sub, d, a, b, s0, s1, h0, h1, lo, hi);
            float inner = Square - Rim, lip = Top + 0.012f;
            Slab(0, Vector3.forward, -inner, inner, -inner, inner, Top, Top, false, false);
            for (int k = 0; k < 4; k++)
            {
                Vector3 d = Quaternion.Euler(0f, 90f * k, 0f) * Vector3.forward;
                d = new Vector3(Mathf.Round(d.x), 0f, Mathf.Round(d.z));
                // the square's stone edge on this side, open where the walk comes in
                var r = new Vector3(d.z, 0f, -d.x);
                foreach (float s in new[] { -1f, 1f })
                {
                    Vector3 from = d * Square + r * (s * (Walk - Rim)), to = d * Square + r * (s * Square), back = d * -Rim;
                    Face(1, Vector3.up, from + Vector3.up * lip, to + Vector3.up * lip, to + back + Vector3.up * lip, from + back + Vector3.up * lip);
                    Face(1, d, from + Vector3.up * -0.06f, to + Vector3.up * -0.06f, to + Vector3.up * lip, from + Vector3.up * lip);
                    Face(1, -d, from + back + Vector3.up * Top, to + back + Vector3.up * Top, to + back + Vector3.up * lip, from + back + Vector3.up * lip);
                }
                // the walk: level, then up to the sidewalk over its last 2 m
                float ramp = End - 2.3f, w = Walk - Rim;
                Slab(0, d, inner, ramp, -w, w, Top, Top, false, false);
                Slab(0, d, ramp, End, -w, w, Top, Side, false, false);
                foreach (float s in new[] { -1f, 1f })
                {
                    float s0 = s < 0f ? -Walk : w, s1 = s < 0f ? -w : Walk;
                    Slab(1, d, Square, ramp, s0, s1, lip, lip, true, true);
                    Slab(1, d, ramp, End, s0, s1, lip, Side + 0.004f, true, true);
                }
            }
            // where the two benches stand: brick beside the walks along x, with the same edge
            foreach (float s in new[] { -1f, 1f })
            {
                var d = new Vector3(s, 0f, 0f);                             // out along the walk; its r is then -s on z
                float a = BenchAt - 1.25f, b = BenchAt + 1.25f, near = Walk, far = BenchOut + 0.62f;
                Slab(0, d, a + Rim, b - Rim, near, far - Rim, Top, Top, false, false);
                Slab(1, d, a, b, far - Rim, far, lip, lip, true, true);
                foreach (var (p, q) in new[] { (a, a + Rim), (b - Rim, b) })
                {
                    Slab(1, d, p, q, near, far - Rim, lip, lip, false, false);
                    var r = new Vector3(d.z, 0f, -d.x);
                    float face = p == a ? p : q;
                    Face(1, p == a ? -d : d, d * face + r * near + Vector3.up * -0.06f, d * face + r * far + Vector3.up * -0.06f, d * face + r * far + Vector3.up * lip, d * face + r * near + Vector3.up * lip);
                }
            }
            return kit.Made("City_Park_Walks");
        }

        /// <summary>Lays the paving in every small park, sets its two benches beside the walks and keeps the grass off.</summary>
        public static string Build(Transform root, Transform world, IEnumerable<Vector3> parks, float? central)
        {
            const string mats = "Assets/World/Generated/Materials/";
            Gardens.Clear();
            var brick = AssetDatabase.LoadAssetAtPath<Material>(mats + "Town_c_court.mat");
            var stone = AssetDatabase.LoadAssetAtPath<Material>(mats + "Town_c_curb.mat");
            if (brick == null || stone == null) { Debug.LogWarning("[CityLife] small parks FAIL: no Town_c_court or Town_c_curb material"); return "none"; }
            var benches = world.gameObject.scene.GetRootGameObjects().SelectMany(g => g.GetComponentsInChildren<Transform>(true))
                .Where(t => t.name.Contains("Bench") && (t.parent == null || !t.parent.name.Contains("Bench"))).ToList();
            var mesh = Paving();
            var holder = new GameObject("City small parks").transform;
            holder.SetParent(root, false);
            holder.position = Vector3.zero;
            var bare = new List<Vector4>(); var mown = new List<Vector4>();
            int made = 0, moved = 0;
            foreach (var at in parks)
            {
                var ground = at + Vector3.down * Lawn;
                var go = new GameObject("CityPark_" + made);
                go.transform.SetParent(holder, false);
                go.transform.position = ground;
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                var mr = go.AddComponent<MeshRenderer>();
                mr.sharedMaterials = new[] { brick, stone };
                mr.shadowCastingMode = ShadowCastingMode.Off;
                go.AddComponent<MeshCollider>().sharedMesh = mesh;
                var lod = go.AddComponent<LODGroup>();
                lod.fadeMode = LODFadeMode.None;
                lod.SetLODs(new[] { new LOD(0.17f, new Renderer[] { mr }) });        // gone past about 270 m, where the walks are thin lines
                lod.RecalculateBounds();
                Gardens.Add(ground + Vector3.up * Top);
                bare.Add(new Vector4(at.x - Square - 0.6f, at.z - Square - 0.6f, at.x + Square + 0.6f, at.z + Square + 0.6f));
                bare.Add(new Vector4(at.x - End, at.z - Walk - 0.6f, at.x + End, at.z + Walk + 0.6f));
                bare.Add(new Vector4(at.x - Walk - 0.6f, at.z - End, at.x + Walk + 0.6f, at.z + End));
                mown.Add(new Vector4(at.x - 27f, at.z - 27f, at.x + 27f, at.z + 27f));
                foreach (float s in new[] { -1f, 1f })
                {
                    // the world's own bench 12 m from the middle, its seat toward it
                    var old = benches.FirstOrDefault(t => Mathf.Abs(t.position.x - at.x - s * 12f) < 0.5f && Mathf.Abs(t.position.z - at.z) < 0.5f);
                    if (old == null) continue;
                    // out along +x the walk's right hand is -z, and out along -x it is +z; the seat looks across the walk
                    old.rotation = Quaternion.Euler(0f, 90f, 0f) * old.rotation;
                    old.position = new Vector3(at.x + s * BenchAt, ground.y + Top, at.z - s * BenchOut);
                    var pad = new Vector2(at.x + s * BenchAt, at.z - s * BenchOut);
                    bare.Add(new Vector4(pad.x - 1.8f, pad.y - 1.3f, pad.x + 1.8f, pad.y + 1.3f));
                    moved++;
                }
                made++;
            }
            var grass = UnityEngine.Object.FindFirstObjectByType<global::World.WorldGrass>(FindObjectsInactive.Include);
            if (central != null) bare.AddRange(BuildCentral(holder, central.Value - Lawn, brick, stone));
            string elms = Elms(parks, central != null);
            string wear = Wear(holder, parks, central, grass);
            if (grass != null)
            {
                grass.streetEdges = (grass.streetEdges ?? new Vector4[0]).Concat(bare).ToArray();
                grass.mowedAreas = (grass.mowedAreas ?? new Vector4[0]).Concat(mown).ToArray();
                EditorUtility.SetDirty(grass);
            }
            else Debug.LogWarning("[CityLife] small parks FAIL: no WorldGrass, so grass may grow through the walks");
            if (moved != made * 2) Debug.LogWarning($"[CityLife] small parks FAIL: {moved} of {made * 2} benches found and set down");
            Physics.SyncTransforms();
            return $"{made} with brick walks, a garden in the middle and {moved} benches beside the walks; {elms}; {wear}";
        }
    }
}
