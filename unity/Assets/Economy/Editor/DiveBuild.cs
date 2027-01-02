using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEngine;

namespace Economy.EditorTools
{
    /// <summary>
    /// The dive sites (B1524, user: "If you buy scuba gear, you can go deep underwater and find seaweed and other items",
    /// "Collect those items", "Gems", "Different gems than the gem mine"). Six places on the open sea bed, 13 to 36 m
    /// down and well away from the hidden sea city (B151), each with kelp, coral, boulders, fish and things to gather,
    /// under a red and white buoy with the diver's flag. They go under World/Places, so RanchMemory streams their
    /// meshes by distance like every other place. Models: Tools/blender/build_dive.py, and the world's own kelp, coral
    /// and scanned boulders. Positions are DiveGear.Places, which also marks them on the map.
    /// </summary>
    public static partial class EconomyBuild
    {
        const string WorldPrefabs = "Assets/World/Generated/Prefabs/Town_";
        const int DiveIds = 20000;          // apart from the other spots' numbers (EconomyBuild from 1, caves from 9000)

        static readonly string[] DiveTitles = { "Beach Reef", "Harbor Bank", "Driftwood Shelf", "Gull Bank", "Lighthouse Reef", "The Deep" };

        // What lies at each site: (item, model, count, amount, gems it is worth, only where the bed is this deep)
        static readonly (string item, string model, int n, int amount, int gems, float depth)[] DiveFinds =
        {
            ("seaweed", "DiveSeaweed", 7, 2, 0, 0f),
            ("sanddollar", "DiveSandDollar", 2, 3, 0, 0f),
            ("seaglass", "DiveSeaGlass", 2, 3, 0, 0f),
            ("redcoral", "DiveRedCoral", 2, 1, 0, 0f),
            ("oldcoin", "DiveCoins", 1, 3, 0, 0f),
            ("pearl", "DivePearl", 2, 1, 0, 0f),
            ("aquamarine", "DiveAquamarine", 1, 1, 1, 0f),
            ("seaopal", "DiveOpal", 1, 1, 1, 20f),
            ("blackpearl", "DiveBlackPearl", 1, 1, 2, 30f),
        };

        static readonly string[] Visitors = { "Melia", "Glaucus", "Lorelei", "Finn", "Isla", "Morgan" };
        static readonly string[] ReefCoral = { "DiveStaghorn", "DiveBrainCoral", "DiveTableCoral", "DiveSponge", "DiveSeaFan" };
        static readonly string[] SmallReef = { "DiveSponge", "DiveSeaFan", "DiveRubble", "DiveSeaGrass" };

        static void BuildDiveSites(Transform world)
        {
            var places = world.Find("Places") ?? GameObject.Find("World")?.transform.Find("Places");
            if (places == null) { Debug.LogWarning("[Economy] no World/Places for the dive sites"); return; }
            var cityFish = GameObject.Find("MerCity Fish");
            var school = cityFish != null ? cityFish.GetComponent<World.WorldFish>() : null;
            int finds = 0, props = 0;
            BuildDiveKit();
            for (int i = 0; i < DiveGear.Places.Length; i++)
            {
                float cx = DiveGear.Places[i].x, cz = DiveGear.Places[i].y;
                if (TerrainAt(cx, cz) == null) { Debug.LogWarning("[Economy] no sea bed at " + DiveTitles[i]); continue; }
                float bed = Ground(cx, cz);
                var root = new GameObject("Dive Site " + DiveTitles[i]).transform;
                root.SetParent(places, false);
                root.position = new Vector3(cx, bed, cz);
                var site = root.gameObject.AddComponent<DiveSite>();
                site.title = DiveTitles[i];
                var life = new GameObject("Life").transform;      // everything soft and small, shown only near the site
                life.SetParent(root, false);
                site.life = life.gameObject;

                // the buoy, its rope and the stone that holds it
                var buoy = Place("DiveBuoy", new Vector3(cx, 0f, cz), 35f + i * 50f, root, "Dive Buoy");
                var ball = buoy.AddComponent<SphereCollider>();
                ball.center = new Vector3(0f, 0.12f, 0f);
                ball.radius = 0.42f;
                site.buoy = buoy.transform;
                var rope = Place("DiveRope", new Vector3(cx, -0.35f, cz), 0f, root, "Buoy Rope").transform;
                rope.localScale = Vector3.Scale(rope.localScale, new Vector3(1f, -0.35f - bed, 1f));

                var rng = new System.Random(1524 + i);
                var taken = new List<Vector3> { new Vector3(cx, 1.6f, cz), new Vector3(cx - 6f, 2.2f, cz + 7f) };        // x, radius, z of everything set down, and room for the visitor
                // An old concrete block with a ring and chain, which the rope is tied to (B1984: it ran into a bare boulder).
                if (DiveProp("DiveMooring", new Vector3(cx, bed, cz), 40f * i, 1f, life, true))
                {
                    var block = life.GetChild(life.childCount - 1);
                    block.rotation = Quaternion.FromToRotation(Vector3.up, Normal(cx, cz)) * block.rotation;
                    for (int k = 0; k < 5; k++)                 // grass grows thick in its lee
                    {
                        float a = (1.4f + 0.75f * k) + i, d = 0.68f + 0.12f * (k % 3), gx = cx + Mathf.Cos(a) * d, gz = cz + Mathf.Sin(a) * d;
                        DiveProp(k == 2 ? "DiveRubble" : "SeaMeadow", new Vector3(gx, Ground(gx, gz), gz), 74f * k, 0.5f, life, false);
                    }
                }

                bool Free(float x, float z, float r)
                {
                    foreach (var t in taken)
                    {
                        float dx = x - t.x, dz = z - t.z, rr = r + t.y;
                        if (dx * dx + dz * dz < rr * rr) return false;
                    }
                    return TerrainAt(x, z) != null && Slope(x, z) < 26f && Clear(x, z, Ground(x, z));
                }
                // One free spot from inner to outer meters from the buoy, r meters clear of everything else.
                bool Find(float inner, float outer, float r, out Vector3 at)
                {
                    for (int k = 0; k < 60; k++)
                    {
                        double a = rng.NextDouble() * Math.PI * 2, d = Math.Sqrt(inner * inner + rng.NextDouble() * (outer * outer - inner * inner));
                        float x = cx + (float)(Math.Cos(a) * d), z = cz + (float)(Math.Sin(a) * d);
                        if (!Free(x, z, r)) continue;
                        taken.Add(new Vector3(x, r, z));
                        at = new Vector3(x, Ground(x, z), z);
                        return true;
                    }
                    at = default;
                    return false;
                }

                // Reef groups: a big boulder with smaller ones, coral and kelp round it, so it reads as a reef and not as
                // things scattered evenly.
                // A coral head and a drift of sea grass behind the visiting merman or mermaid, who floated over bare sand
                // (B1984, build 3769). Its own dice, so the rest of the site keeps its places.
                var hers = new System.Random(7100 + i);
                float hx = cx - 9.4f, hz = cz + 12.6f;
                var heads = new List<Vector3>();
                if (TerrainAt(hx, hz) != null && Slope(hx, hz) < 20f && Clear(hx, hz, Ground(hx, hz))
                    && DiveProp(i % 2 == 0 ? "DiveReef2" : "DiveReef1", new Vector3(hx, Ground(hx, hz) - 0.22f, hz), 40f + 70f * i, 1.05f, life, true))
                {
                    taken.Add(new Vector3(hx, 3.4f, hz));
                    heads.Add(new Vector3(hx, Ground(hx, hz), hz));
                    props++;
                    for (int k = 0; k < 20; k++)
                    {
                        double a = hers.NextDouble() * Math.PI * 2;
                        float d = k < 11 ? 2.6f + 1.6f * (float)hers.NextDouble() : 4.2f + 3.2f * (float)hers.NextDouble();
                        string what = k < 11 ? SmallReef[k % SmallReef.Length] : k % 4 == 0 ? "SeaLitter" : "SeaMeadow";
                        if (Patch(what, hx + (float)Math.Cos(a) * d, hz + (float)Math.Sin(a) * d, 0.8f + 0.5f * (float)hers.NextDouble(), (what == "SeaMeadow" ? 60f : 360f) * (float)hers.NextDouble() - 30f)) props++;
                    }
                }
                // First three coral heads near the rope, where a diver comes down: rocks with coral growing all over them
                // (B1984, Tools/blender/build_reef_head.py). Then the smaller groups, farther out.
                for (int g = 0; g < 3; g++)
                {
                    if (!Find(5.5f + 3f * g, 11f + 5f * g, 3.4f, out Vector3 mid)) continue;
                    float size = 1.15f - 0.15f * g;
                    heads.Add(mid);
                    if (DiveProp(g == 1 ? "DiveReef2" : "DiveReef1", mid - Vector3.up * 0.22f, (float)rng.NextDouble() * 360f, size, life, true)) props++;
                    for (int k = 0; k < 12; k++)                // grass, rubble and sponges at its foot
                    {
                        double a = rng.NextDouble() * Math.PI * 2;
                        float d = (2.6f + 1.9f * (float)rng.NextDouble()) * size;
                        if (Patch(SmallReef[k % SmallReef.Length], mid.x + (float)Math.Cos(a) * d, mid.z + (float)Math.Sin(a) * d, 0.8f + 0.7f * (float)rng.NextDouble())) props++;
                    }
                }
                // The big rocks stand in broken reef and grass, and not on the sand with a hard edge. Their own dice, so the
                // rest of the site keeps its places.
                var feet = new System.Random(8400 + i);
                void Foot(Vector3 mid, float size)
                {
                    int n = 5 + Mathf.RoundToInt(size);
                    for (int k = 0; k < n; k++)
                    {
                        double a = (k + 0.7 * feet.NextDouble()) * Math.PI * 2 / n;
                        float d = size * (0.62f + 0.34f * (float)feet.NextDouble()), x = mid.x + (float)Math.Cos(a) * d, z = mid.z + (float)Math.Sin(a) * d;
                        string what = k % 3 == 2 ? "SeaMeadow" : "SeaOutcrop";
                        if (TerrainAt(x, z) == null || Slope(x, z) > 30f) continue;
                        if (!DiveProp(what, new Vector3(x, Ground(x, z) - (what == "SeaOutcrop" ? 0.06f : 0f), z), 360f * (float)feet.NextDouble(), 0.55f + 0.45f * (float)feet.NextDouble(), life, false)) continue;
                        var t = life.GetChild(life.childCount - 1);
                        t.rotation = Quaternion.FromToRotation(Vector3.up, Normal(x, z)) * t.rotation;
                        props++;
                    }
                }
                for (int g = 0; g < 6; g++)
                {
                    if (!Find(9f, 30f, 4.2f, out Vector3 mid)) continue;
                    float big = 1.7f + 1.6f * (float)rng.NextDouble();
                    // every other one a head of the sea city's branching coral instead of a bare rock (B1984)
                    if (DiveProp(g % 2 == 0 ? "MerBoulder1" : "Coral", mid - Vector3.up * (g % 2 == 0 ? 0.25f : 0.05f), (float)rng.NextDouble() * 360f, g % 2 == 0 ? big : 0.62f * big, g % 2 == 0 ? root : life, true)) props++;
                    if (g % 2 == 0) Foot(mid, big);
                    int round = 7 + rng.Next(4);
                    for (int k = 0; k < 9; k++)                 // small life close round the rock, and rubble that has fallen off it
                    {
                        double a = rng.NextDouble() * Math.PI * 2;
                        float d = big * 0.8f + 0.5f + 2.6f * (float)rng.NextDouble();
                        float x = mid.x + (float)Math.Cos(a) * d, z = mid.z + (float)Math.Sin(a) * d;
                        if (Patch(SmallReef[k % SmallReef.Length], x, z, 0.8f + 0.7f * (float)rng.NextDouble())) props++;
                    }
                    for (int k = 0; k < round; k++)
                    {
                        double a = (k + rng.NextDouble() * 0.6) * Math.PI * 2 / round;
                        float d = big * 0.9f + 0.7f + 1.1f * (float)rng.NextDouble();
                        float x = mid.x + (float)Math.Cos(a) * d, z = mid.z + (float)Math.Sin(a) * d, y = Ground(x, z);
                        int kind = rng.Next(5);
                        if (kind < 2 || kind == 3) { if (DiveProp(ReefCoral[rng.Next(ReefCoral.Length)], new Vector3(x, y, z), (float)rng.NextDouble() * 360f, 0.7f + 0.9f * (float)rng.NextDouble(), life, false)) props++; }
                        else if (kind == 2) { if (DiveProp(k % 2 == 0 ? "MerBoulder1" : "MerBoulder2", new Vector3(x, y - 0.06f, z), (float)rng.NextDouble() * 360f, 0.35f + 0.5f * (float)rng.NextDouble(), root, false)) props++; }
                        else if (Kelp(x, y, z)) props++;
                    }
                }
                // Kelp in groves with open water between them, not stands spaced evenly over the sand (B1984).
                for (int g = 0; g < 6; g++)
                {
                    if (!Find(12f, 40f, 4f, out Vector3 mid)) continue;
                    int stands = 3 + rng.Next(3);
                    for (int k = 0; k < stands; k++)
                    {
                        double a = (k + 0.5 * rng.NextDouble()) * Math.PI * 2 / stands;
                        float d = k == 0 ? 0.3f : 1.4f + 1.8f * (float)rng.NextDouble(), x = mid.x + (float)Math.Cos(a) * d, z = mid.z + (float)Math.Sin(a) * d;
                        if (TerrainAt(x, z) != null && Kelp(x, Ground(x, z), z)) props++;
                    }
                }

                // Meadows of sea grass between the reefs, the sea city's own (SeaMeadow, Tools/world/build_mer_life.py), and
                // pebbles, shells and broken coral over the open sand. Most of a diver's view was bare sand before.
                for (int m = 0; m < 9; m++)
                {
                    double a = (m + 0.7 * rng.NextDouble()) * Math.PI * 2 / 9;
                    float d = m % 3 == 0 ? 5f + 4f * (float)rng.NextDouble() : 9f + 20f * (float)rng.NextDouble();
                    float mx = cx + (float)Math.Cos(a) * d, mz = cz + (float)Math.Sin(a) * d, run = (float)(rng.NextDouble() * Math.PI);
                    for (int k = 0; k < 7; k++)                 // a long drift of it, thinner toward its ends
                    {
                        float along = (k - 3) * 1.7f + 1.2f * (float)rng.NextDouble(), off = 2.4f * (float)(rng.NextDouble() - 0.5);
                        float x = mx + Mathf.Cos(run) * along - Mathf.Sin(run) * off, z = mz + Mathf.Sin(run) * along + Mathf.Cos(run) * off;
                        if (!Free(x, z, 0.9f) || !Patch("SeaMeadow", x, z, 1.15f - 0.13f * Mathf.Abs(k - 3), -30f + 60f * (float)rng.NextDouble())) continue;
                        taken.Add(new Vector3(x, 0.7f, z));
                        props++;
                    }
                }
                for (int k = 0; k < 40; k++)
                {
                    double a = rng.NextDouble() * Math.PI * 2;
                    float d = 32f * Mathf.Sqrt((float)rng.NextDouble());
                    if (Patch(k % 4 == 0 ? "DiveRubble" : "SeaLitter", cx + (float)Math.Cos(a) * d, cz + (float)Math.Sin(a) * d, 0.8f + 0.5f * (float)rng.NextDouble())) props++;
                }

                // Low things that lie along the slope of the sand.
                bool Patch(string model, float x, float z, float scale, float yaw = -1000f)
                {
                    if (TerrainAt(x, z) == null || Slope(x, z) > 26f || !Clear(x, z, Ground(x, z))) return false;
                    if (!DiveProp(model, new Vector3(x, Ground(x, z), z), yaw > -999f ? yaw : (float)rng.NextDouble() * 360f, scale, life, false)) return false;
                    var t = life.GetChild(life.childCount - 1);
                    t.rotation = Quaternion.FromToRotation(Vector3.up, Normal(x, z)) * t.rotation;
                    return true;
                }

                // Kelp (up to 8 m tall as modeled) is scaled so its tips stay 3 m or more under the surface.
                bool Kelp(float x, float y, float z) =>
                    DiveProp(rng.Next(2) == 0 ? "DiveKelp1" : "DiveKelp2", new Vector3(x, y, z), (float)rng.NextDouble() * 360f, Mathf.Min(1.5f, (-y - 3f) / 8f) * (0.65f + 0.35f * (float)rng.NextDouble()), life, false);

                int id = DiveIds + i * 100;
                foreach (var f in DiveFinds)
                    for (int k = 0; k < f.n; k++, id++)
                    {
                        if (-bed < f.depth) continue;
                        if (!Find(3f, 26f, 1.3f, out Vector3 at)) { Debug.LogWarning($"[Economy] no room for {f.item} at {DiveTitles[i]}"); continue; }
                        var go = Place(f.model, at - Vector3.up * 0.015f, (float)rng.NextDouble() * 360f, root, $"Gather {f.item} {id}");
                        go.transform.rotation = Quaternion.FromToRotation(Vector3.up, Normal(at.x, at.z)) * go.transform.rotation;
                        NoShadow(go);
                        var spot = go.AddComponent<GatherSpot>();
                        spot.item = f.item;
                        spot.id = id;
                        spot.amount = f.amount;
                        spot.seaGems = f.gems;
                        finds++;
                    }

                // One of the merfolk visits each reef.
                var guest = People.EditorTools.CastPlacer.PlaceMer("Mer_" + Visitors[i % Visitors.Length], new Vector3(cx - 6f, Ground(cx - 6f, cz + 7f) + 2.6f, cz + 7f), 200f, root, 11f, 1.4f);
                site.visitor = guest;

                if (school != null)
                {
                    var fishGo = new GameObject("Dive Fish");
                    fishGo.transform.SetParent(root, false);
                    var fish = fishGo.AddComponent<World.WorldFish>();
                    fish.material = school.material;
                    fish.kinds = school.kinds;
                    fish.skin = school.skin;
                    fish.center = new Vector3(cx, bed, cz);
                    fish.radius = 45f;
                    fish.highSchools = 2;
                    fish.highY = 4.5f;
                    fish.lowSpots = heads.ToArray();             // a school of reef fish over each coral head, where real ones keep (B1984)
                    fish.lowOrbit = 1.6f;
                    fish.lowY = 2.1f;
                }
                Debug.Log($"[Economy] dive site {DiveTitles[i]} at ({cx}, {cz}), {-bed:F0} m down");
            }
            Debug.Log($"[Economy] dive sites: {finds} finds, {props} rocks, corals and kelp");
        }

        /// <summary>The scuba set the rider wears, one prefab for each rider, where DiveKit loads it from.</summary>
        static void BuildDiveKit()
        {
            string folder = Gen + "/Resources/Dive";
            Directory.CreateDirectory(folder);
            AssetDatabase.Refresh();
            foreach (string model in new[] { "DiveKitF", "DiveKitM" })
            {
                AssetDatabase.DeleteAsset($"{folder}/{model}.prefab");
                Prefab(model);
                if (!AssetDatabase.CopyAsset($"{Gen}/Prefabs/{model}.prefab", $"{folder}/{model}.prefab")) Debug.LogWarning("[Economy] could not save " + model);
            }
        }

        static Vector3 Normal(float x, float z)
        {
            var t = TerrainAt(x, z);
            if (t == null) return Vector3.up;
            Vector3 o = t.transform.position, s = t.terrainData.size;
            return t.terrainData.GetInterpolatedNormal((x - o.x) / s.x, (z - o.z) / s.z);
        }

        static void NoShadow(GameObject go)
        {
            foreach (var r in go.GetComponentsInChildren<Renderer>(true)) r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
        }

        static bool DiveProp(string model, Vector3 at, float yaw, float scale, Transform parent, bool solid)
        {
            var prefab = model.StartsWith("Dive") ? Prefab(model) : AssetDatabase.LoadAssetAtPath<GameObject>(WorldPrefabs + model + ".prefab");
            if (prefab == null) { Debug.LogWarning("[Economy] world model missing: " + model); return false; }
            var go = (GameObject)PrefabUtility.InstantiatePrefab(prefab, parent);
            go.name = model;
            go.transform.SetPositionAndRotation(at, Quaternion.Euler(0f, yaw, 0f) * go.transform.rotation);
            go.transform.localScale *= scale;
            NoShadow(go);
            var all = go.GetComponentsInChildren<Renderer>(true);
            var far = all.Where(x => x.name.EndsWith("_Far")).ToArray();
            if (far.Length > 0 && go.GetComponentInChildren<LODGroup>(true) == null)      // the sea city's coral has a light copy for far off: never both at once
            {
                var lods = go.AddComponent<LODGroup>();
                lods.fadeMode = LODFadeMode.None;
                lods.SetLODs(new[] { new LOD(0.22f, all.Except(far).ToArray()), new LOD(0.028f, far) });
                lods.RecalculateBounds();
            }
            if (!solid) return true;
            var mf = go.GetComponentInChildren<MeshFilter>();        // so a diver bumps into the big ones
            if (mf == null || mf.sharedMesh == null) return true;
            var box = mf.sharedMesh.bounds;
            var c = mf.gameObject.AddComponent<BoxCollider>();
            c.center = box.center;
            c.size = box.size * 0.72f;
            return true;
        }

        /// <summary>The player's figure swimming in the scuba set, from behind as in play, from the side and from ahead.</summary>
        static void RiderShots(Vector3 at, Vector3 toward, Action<string, Vector3, Vector3> under)
        {
            var player = UnityEngine.Object.FindFirstObjectByType<Ranch.RanchPlayer>(FindObjectsInactive.Include);
            var fig = player != null ? player.riderFigure : null;
            if (fig == null) { Debug.LogWarning("[Economy] no rider for the diver stills"); return; }
            var saved = new List<(Transform t, Vector3 p, Quaternion r)>();
            foreach (var t in fig.GetComponentsInChildren<Transform>(true)) saved.Add((t, t.localPosition, t.localRotation));
            var parent = fig.parent;
            int place = fig.GetSiblingIndex();
            bool on = fig.gameObject.activeSelf;
            var skins = fig.GetComponentsInChildren<SkinnedMeshRenderer>(true);
            var kit = new DiveKit();
            GameObject bubbles = null;
            try
            {
                Vector3 way = toward - at;
                way.y = 0f;
                way.Normalize();
                Vector3 chest = at + way * 1.5f + Vector3.up * 0.2f;
                fig.SetParent(null, true);
                fig.gameObject.SetActive(true);
                Quaternion lie = Quaternion.LookRotation(way) * Quaternion.Euler(70f, 0f, 0f);
                fig.SetPositionAndRotation(chest - lie * Vector3.up * 1.2f, lie);
                Vector3 right = lie * Vector3.right;
                void Bend(string bone, float degrees)
                {
                    foreach (var x in saved) if (x.t.name == bone) { x.t.rotation = Quaternion.AngleAxis(degrees, right) * x.t.rotation; return; }
                }
                Bend("neck_01", -22f); Bend("head", -22f);
                Bend("thigh_l", -16f); Bend("calf_l", 20f); Bend("thigh_r", 10f); Bend("calf_r", 14f);
                if (!kit.Wear(fig)) return;
                kit.Step(1f);
                foreach (var s in skins) s.forceMatrixRecalculationPerRender = true;
                bubbles = DiveGear.StillBubbles(kit.Mouth);
                Vector3 mid = chest - way * 0.25f;
                under("dive-rider-behind", mid - way * 3.6f + Vector3.up * 1.1f, mid + way * 0.6f);
                under("dive-rider-side", mid + right * 2.6f + Vector3.up * 0.4f, mid);
                under("dive-rider-ahead", chest + way * 2.0f + right * 1.1f + Vector3.up * 0.15f, chest);
                under("dive-rider-face", kit.Mouth + way * 0.75f + right * 0.35f + Vector3.up * 0.05f, kit.Mouth);
            }
            finally
            {
                kit.Off();
                if (bubbles != null) UnityEngine.Object.DestroyImmediate(bubbles);
                foreach (var s in skins) if (s != null) s.forceMatrixRecalculationPerRender = false;
                fig.SetParent(parent, true);
                fig.SetSiblingIndex(place);
                foreach (var x in saved) if (x.t != null) { x.t.localPosition = x.p; x.t.localRotation = x.r; }
                fig.gameObject.SetActive(on);
            }
        }

        /// <summary>dive-merfolk-PLACE.png: the merfolk in the sea city and at a reef (B1574); -before is with the first three only.</summary>
        static void MerfolkShots(Vector3 city, Action<string, Vector3, Vector3> under)
        {
            float floor = -34.2f;
            var views = new List<(string name, Vector3 eye, Vector3 at)>
            {
                ("plaza", new Vector3(17f, 5f, -9f), new Vector3(-3f, 2.8f, 3f)),
                ("avenue", new Vector3(49f, 4f, 3f), new Vector3(34f, 3f, -0.5f)),
                ("garden", new Vector3(-51.6f, 4.2f, 57.4f), new Vector3(-63f, 2.4f, 61f)),   // from inside the ring of corals
                ("theater", new Vector3(54f, 4.5f, 37f), new Vector3(47f, 3f, 45f)),
            };
            for (int i = 0; i < views.Count; i++)
                views[i] = (views[i].name, city + views[i].eye + Vector3.up * (floor - city.y), city + views[i].at + Vector3.up * (floor - city.y));
            // The garden's merperson is moved to open water when the scene is built, and hovered just outside that picture
            // (build 3770): look at where they really are, from the first clear side.
            var garden = UnityEngine.Object.FindObjectsByType<People.MerWander>(FindObjectsSortMode.InstanceID)
                .Where(w => (w.transform.position - views[2].at).magnitude < 16f).OrderBy(w => (w.transform.position - views[2].at).sqrMagnitude).FirstOrDefault();
            if (garden != null)
            {
                var own = garden.GetComponent<Collider>();
                Vector3 mid = garden.transform.position + Vector3.up * 0.75f;
                Vector3 front = garden.transform.forward;
                for (int k = 0; k < 15; k++)
                {
                    Vector3 eye = mid + Quaternion.Euler(0f, (k % 2 == 0 ? 1f : -1f) * 24f * ((k + 1) / 2), 0f) * front * 3.9f + Vector3.up * 0.35f;
                    if (Physics.CheckSphere(eye, 0.5f, ~0, QueryTriggerInteraction.Ignore)) continue;
                    if (Physics.SphereCastAll(eye, 0.45f, (mid - eye).normalized, 3.9f, ~0, QueryTriggerInteraction.Ignore).Any(h => h.collider != own)) continue;
                    views[2] = ("garden", eye, mid);
                    break;
                }
            }
            var reef = UnityEngine.Object.FindObjectsByType<DiveSite>(FindObjectsSortMode.InstanceID).FirstOrDefault(s => s.visitor != null);
            if (reef != null)
            {
                Vector3 p = reef.visitor.transform.position;
                views.Add(("reef", p + new Vector3(2.4f, 1.6f, -4.2f), p + Vector3.up * 0.8f));
            }
            foreach (var v in views) under("dive-merfolk-" + v.name, v.eye, v.at);
            // the stills show baked, posed copies: hide those of everybody who is new
            var baked = UnityEngine.Object.FindObjectsByType<MeshRenderer>(FindObjectsSortMode.None).Where(r => r.enabled && r.name.StartsWith("baked ")).ToArray();
            var hidden = new List<Renderer>();
            var old = new HashSet<string> { "Marina", "Nereus", "Coralyn" };
            foreach (var w in UnityEngine.Object.FindObjectsByType<People.MerWander>(FindObjectsSortMode.None))
            {
                var info = w.GetComponent<People.PersonInfo>();
                if (info == null || old.Contains(info.displayName)) continue;
                var near = w.transform.position + Vector3.up * 0.9f;
                foreach (var r in baked)
                    if (r.enabled && (r.bounds.center - near).magnitude < 1.6f) { r.enabled = false; hidden.Add(r); }
            }
            foreach (var v in views) under("dive-merfolk-" + v.name + "-before", v.eye, v.at);
            foreach (var r in hidden) if (r != null) r.enabled = true;
        }

        /// <summary>dive-site-NAME.png (from a diver's eye by the buoy rope), dive-rider-*.png (the rider in the scuba set),
        /// dive-find-ITEM.png (each find close up) and dive-buoy.png (from the surface).</summary>
        static void DiveShots(string dir, Action<Camera, string> render, Camera cam)
        {
            var sea = UnityEngine.Object.FindFirstObjectByType<World.WorldSea>();
            if (sea == null) return;
            terrains = UnityEngine.Object.FindObjectsByType<Terrain>(FindObjectsSortMode.None);      // the scene was reloaded since the build
            void Under(string name, Vector3 eye, Vector3 at)
            {
                string path = Path.Combine(dir, name + ".png");
                if (!Ranch.EditorTools.ShotFilter.Draw(path)) return;
                cam.transform.position = eye;
                cam.transform.LookAt(at);
                float near = cam.nearClipPlane, fov = cam.fieldOfView;
                cam.nearClipPlane = 0.1f;
                sea.Apply(cam, true);
                try { render(cam, path); }
                finally
                {
                    sea.Apply(cam, false);
                    cam.nearClipPlane = near;
                    cam.fieldOfView = fov;
                }
            }
            using var posed = People.EditorTools.PeopleShots.PoseForStills(true);
            using var fish = new World.EditorTools.FishForStills();
            var done = new HashSet<string>();
            int n = 0;
            foreach (var site in UnityEngine.Object.FindObjectsByType<DiveSite>(FindObjectsSortMode.InstanceID))
            {
                Vector3 c = site.transform.position;
                string tag = site.title.ToLowerInvariant().Replace(' ', '-');
                // looking over the nearest find toward the middle of the site
                GatherSpot front = null;
                float best = 1e9f;
                foreach (var s in site.GetComponentsInChildren<GatherSpot>(true))
                {
                    float d = Mathf.Abs((s.transform.position - c).magnitude - 14f) + (s.item == "seaweed" ? 0f : 4f);
                    Vector3 stand = s.transform.position + Vector3.Scale(s.transform.position - c, new Vector3(1f, 0f, 1f)).normalized * 3f;
                    foreach (Transform prop in site.life != null ? site.life.transform : site.transform)       // no kelp right in front of the lens
                        if (prop.name.StartsWith("DiveKelp") && Vector3.Scale(prop.position - stand, new Vector3(1f, 0f, 1f)).magnitude < 4f) { d += 20f; break; }
                    if (d < best) { best = d; front = s; }
                }
                if (front == null) continue;
                Vector3 f = front.transform.position, outward = f - c;
                outward.y = 0f;
                outward.Normalize();
                Vector3 eye = f + outward * 4.5f;
                eye.y = Ground(eye.x, eye.z) + 2.1f;
                Under("dive-site-" + tag, eye, c + Vector3.up * 1.4f);
                if (n++ == 0) RiderShots(eye, c, Under);
                foreach (var s in site.GetComponentsInChildren<GatherSpot>(true))
                {
                    if (!done.Add(s.item)) continue;
                    var t = s.transform;
                    float k = s.item == "seaweed" ? 2.0f : 1.25f;
                    Vector3 side = Quaternion.Euler(0f, t.eulerAngles.y, 0f) * new Vector3(0.45f, 0f, 1f);
                    Under("dive-find-" + s.item, t.position + side * k + Vector3.up * k * 0.7f, t.position + Vector3.up * 0.14f);
                }
            }
            WreckShots(Under);
            MerfolkShots(sea.cityCenter, Under);
            var beach = GameObject.Find("Dive Site Beach Reef");
            if (beach != null)
            {
                Vector3 b = beach.transform.position;
                cam.transform.position = new Vector3(b.x + 6f, 1.3f, b.z - 5f);
                cam.transform.LookAt(new Vector3(b.x, 0.7f, b.z));
                render(cam, Path.Combine(dir, "dive-buoy.png"));
            }
        }
    }
}
