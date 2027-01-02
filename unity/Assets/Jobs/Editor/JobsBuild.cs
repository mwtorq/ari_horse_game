using System;
using System.Collections.Generic;
using System.IO;
using UnityEditor;
using UnityEngine;

namespace Jobs.EditorTools
{
    /// <summary>
    /// The city job places in the generated scene (backlog B748; called by RanchSceneBuilder.Build after the
    /// training places, by reflection): at each workplace of Jobs.CityJobs a coworker by the door and the kit of
    /// the job, made from models the world and the ranch already build (hitch rails, water troughs, hay, barrels, benches,
    /// practice jumps, street lamps, planters, crates, baskets, wheelbarrows, a wash rack, a fair
    /// tent for the stadium fan stall). Vera's Vet Clinic and Ida's Horse Feed keep their own shopkeepers. At the shop
    /// rows the sidewalk is about 3 m deep, so their kit stays within it (the hitch rail at the curb).
    /// Everything stands on the ground as it is. Also writes CI stills (Shots): jobs-PLACE-before/after.png.
    /// </summary>
    public static class JobsBuild
    {
        const string TownPrefabs = "Assets/World/Generated/Prefabs/Town_";
        const string PeoplePrefabs = "Assets/People/Prefabs/";
        const string RanchPrefabs = "Assets/Ranch/Generated/Prefabs/";   // "R:" in a kit: a ranch model (built before us)
        public const string RootName = "CityJobs";

        /// <summary>A workplace door (props.json), as in CityJobs: x, z and the direction out of the door.</summary>
        struct Site
        {
            public string id, name;
            public float x, z, face;
            public (string model, float o, float s, float turn)[] kit;
            public (string name, string prefab, string role, float o, float s)? coworker;
            /// <summary>The place's own grounds in world x and z (B1586), when they are not simply its block inside the sidewalk
            /// (World.EditorTools.GroundsCheck.Of). Everything of the site must stand inside them, or the build fails
            /// (CheckGrounds). The shops have none: their rail and goods stand on the shop row's sidewalk.</summary>
            public Rect? grounds;
        }

        static readonly Site[] Sites =
        {
            // In the yard between the stable's Dutch doors and the outdoor ring, out from the stable wall; the two jumps stand
            // in the ring (B1586: all of it stood out by the sidewalk). LmEquestrian's middle is 2895, 3609.
            new Site { id = "equestrian", name = "Equestrian Center", x = 2865f, z = 3582f, face = 90f,
                grounds = Rect.MinMaxRect(2861f, 3563f, 2945f, 3622f),
                kit = new[] { ("HitchRail", 5f, 8f, 0f), ("WaterTrough", 5f, 11.5f, 0f), ("HayBig", 6.5f, -10f, 0f), ("Barrel", 4.4f, -6f, 0f),
                    ("R:Wheelbarrow", 4.2f, -7.6f, 35f), ("R:WheelbarrowMuck", 4.2f, -7.6f, 35f), ("R:H_wooden_crate_01", 4.4f, -13.4f, 10f), ("R:H_wooden_crate_01", 5.3f, -13.6f, -15f),
                    ("R:H_wicker_basket_02", 4.1f, -12.3f, 0f), ("R:WashRack", 7.5f, 14.5f, 0f),
                    ("HitchRail", 5f, 2f, 0f), ("HayStack", 8.2f, -12.8f, 25f), ("Barrel", 5.1f, -5.4f, 0f), ("R:H_wooden_broom", 4.3f, -8.8f, 80f),
                    ("JumpVertical", 34f, -3f, 70f), ("JumpOxer", 54f, -5f, 110f), ("StreetLamp", 3f, 6.5f, 0f), ("StreetLamp", 3f, -6.5f, 0f), ("Bench", 3f, 9f, 180f), ("R:H_wooden_crate_01", 8.8f, -10.6f, 40f),
                    ("J:SaddleRack", 3.6f, 4.6f, 90f), ("J:FeedSacks", 7.4f, -6.6f, 0f), ("J:MountingBlock", 4.0f, -0.2f, 90f) },      // a lesson saddle on its stand between the rails, feed by the grain barrels
                coworker = ("Hannah", "Background_Female_Adult_09", "barn manager", 3f, -4f) },
            new Site { id = "plaza", name = "Horse and Rider Plaza", x = 3154f, z = 3073f, face = 0f,
                kit = new[] { ("HitchRail", 6f, -8f, 0f), ("WaterTrough", 6f, -11.5f, 0f), ("Bench", 4f, 8f, 180f),
                    ("HayStack", 7.5f, -14f, 0f), ("Planter", 2.5f, 4f, 0f), ("Planter", 2.5f, -4f, 0f), ("TrashCan", 4f, 10.5f, 0f),
                    ("HitchRail", 6f, -2f, 0f), ("R:H_wicker_basket_02", 7.4f, -12.2f, 0f), ("FlowerPot", 2.2f, 1.2f, 0f), ("FlowerPot", 2.2f, -1.2f, 0f), ("J:Bucket", 6.7f, -10.2f, 20f), ("J:SaddleRack", 4.6f, -12.4f, 90f),
                    ("J:PonySign", 4.4f, -0.5f, 0f) },      // a chalked sandwich board: PONY RIDES for kids, ask Theo      // no horse-crossing road sign in the middle of a plaza (build 3743)
                coworker = ("Theo", "Background_Male_Adult_11", "tours and pony rides", 3.5f, -5f) },
            new Site { id = "feed", name = "Ida's Horse Feed", x = 3308.5f, z = 3248.5f, face = 180f,
                kit = new[] { ("HayStack", 1.6f, -4.4f, 0f), ("Barrel", 1.4f, 2.6f, 0f), ("Barrel", 1.6f, 3.4f, 30f), ("HitchRail", 2.9f, 5.5f, 0f),
                    ("J:FeedSacks", 1.0f, -2.2f, 4f), ("R:H_wicker_basket_02", 1.1f, 4.3f, 0f),      // a pallet of feed sacks where two crates stood: the front read bare (build 3743)
                    ("R:Wheelbarrow", 1.5f, -6.8f, 80f) },
                coworker = ("Dev", "Background_Delivery_Male_01", "delivery dispatcher", 1.8f, 1.2f) },
            // Finn's Farrier (B1422), next door to Ida's: an anvil and the shoeing kit on the sidewalk, the rail for the horse.
            new Site { id = "farrier", name = "Finn's Farrier", x = 3322.4f, z = 3248.5f, face = 180f,
                kit = new[] { ("HitchRail", 2.9f, -5.8f, 0f), ("Anvil", 1.4f, -0.8f, 90f), ("Barrel", 1.3f, 1.4f, 0f),
                    ("R:H_wooden_crate_01", 1.2f, 2.4f, 10f), ("R:H_wicker_basket_02", 1.1f, -7.2f, 0f),
                    ("J:Bucket", 1.2f, -1.85f, 15f), ("J:ShoeingBox", 1.0f, -3.0f, 80f) } },      // and the shoeing box, shoes hung on its rail      // the quench bucket beside the anvil
            new Site { id = "stadium", name = "City Stadium", x = 4046f, z = 3489f, face = 180f,      // the open corner left of the gate (B1586)
                kit = new[] { ("FairTentPlain", 12f, 14f, 0f), ("Bench", 9f, 9f, 90f), ("TrashCan", 9f, 18f, 0f),
                    ("R:H_wooden_crate_01", 12.6f, 15.4f, 0f), ("R:H_wooden_crate_01", 13.2f, 12.8f, 20f), ("Planter", 9f, 6f, 0f), ("Planter", 9f, 21f, 0f),
                    ("StreetLamp", 8f, 16f, 0f),
                    ("FairTentPlain", 12f, 19.5f, 0f), ("Barrel", 10.6f, 16.8f, 0f), ("HitchRail", 8f, 23f, 0f),
                    ("Bench", 9f, 25.5f, 90f), ("TrashCan", 9f, 23.8f, 0f), ("FlowerPot", 13.8f, 11.6f, 0f), ("FlowerPot", 13.8f, 22f, 0f), ("TreeGrate", 7f, 4f, 0f),
                    ("Banner0", 8.2f, 7.5f, 0f), ("Banner1", 8.2f, 13f, 0f), ("Banner0", 8.2f, 18.5f, 0f), ("Banner1", 8.2f, 21.5f, 0f), ("Banner0", 8.2f, 27f, 0f),
                    ("FanGear", 12.9f, 14f, 0f), ("FanGear", 12.9f, 19.5f, 0f), ("FanRail", 13.2f, 23.8f, 0f),
                    ("J:Crate", 10.9f, 21.4f, 90f), ("J:Crate", 10.9f, 21.95f, 84f), ("J:FanSign", 14.9f, 16.75f, 0f) },      // its own board between the tents (the plain fair tents, B2461: no pies, jam or painted boards)      // the rail stands past the stall's end, clear of the bench and can at o 9
                coworker = ("Marcus", "Background_Male_Adult_14", "fan shop", 12f, 11.5f) },
            // The ranger's post on the open west lawn (B1984): at o 27-34 it stood in the Bandshell's audience rows.
            new Site { id = "park", name = "Central Park", x = 3709f, z = 3609f, face = 0f, grounds = Rect.MinMaxRect(3644f, 3544f, 3774f, 3674f),
                kit = new[] { ("HitchRail", 3f, -37f, 0f), ("WaterTrough", 3f, -33.5f, 0f), ("Bench", 2f, -46f, 180f),
                    ("TrashCan", 2f, -48.5f, 0f), ("HayStack", 5f, -30.5f, 0f), ("R:H_wooden_crate_01", 4.2f, -40.5f, 0f),
                    ("HomesteadShed", -4f, -31f, 0f), ("LogPile", -3f, -24f, 90f), ("Barrel", -0.5f, -34.8f, 0f),
                    ("J:SaddleRack", 0.9f, -36.2f, 90f) },      // no road sign or jump log on a lawn (build 3757)
                coworker = ("Dale", "Background_Male_Adult_16", "park ranger", 1f, -40f) },
            new Site { id = "vet", name = "Vera's Vet Clinic", x = 3282.5f, z = 3229.5f, face = 0f,
                kit = new[] { ("HitchRail", 2.9f, -4.5f, 0f), ("WaterTrough", 2.3f, -7.6f, 0f),
                    ("Planter", 1.4f, 2.4f, 0f), ("R:H_wooden_crate_01", 1.2f, -2.4f, 0f), ("R:H_wicker_basket_02", 1.3f, -9.4f, 0f),
                    ("FlowerPot", 1.2f, 3.6f, 0f), ("FlowerPot", 1.2f, -10.4f, 0f), ("R:H_wooden_crate_01", 1.25f, -3.2f, 25f),
                    ("J:HayBale", 1.05f, -6.0f, 3f), ("J:Bucket", 1.6f, -6.75f, 30f) } },      // hay and a water bucket for the patients (build 3743: a bare front)
            new Site { id = "police", name = "Police Station", x = 3228f, z = 3408f, face = 180f,       // the forecourt, between the porch and the sidewalk (B1586)
                kit = new[] { ("HitchRail", 5f, 8f, 0f), ("WaterTrough", 5f, 11.5f, 0f), ("HayStack", 6f, -9f, 0f),
                    ("R:Wheelbarrow", 4.6f, -6f, 30f), ("Barrel", 4.4f, 14f, 0f), ("Planter", 2.5f, 3f, 0f),
                    ("HitchRail", 5f, 2f, 0f), ("Barrel", 4.6f, 14.8f, 20f), ("Bench", 3f, -6f, 180f), ("StreetLamp", 3f, 7f, 0f), ("R:H_wooden_crate_01", 6.4f, -11.2f, 15f),
                    ("J:SaddleRack", 3.8f, 10f, 0f), ("J:MountingBlock", 3.0f, -0.6f, 90f) },      // a police saddle set out on its stand by the rail (build 3743: a bare forecourt)
                coworker = ("Rivera", "Background_Police_Male_01", "mounted police", 3f, 5f) },
            // Ridge Vineyard (B1685): Elena by the winery door, and the crates of the grape harvest at the cart and by the first row.
            new Site { id = "vineyard", name = "Ridge Vineyard", x = 3415.5f, z = 330f, face = 270f,
                kit = new[] { ("GrapeCrate", 6.3f, -8.1f, 15f), ("GrapeCrate", 5.6f, -8.3f, 100f), ("GrapeCrate", -40.0f, -10.6f, 90f),
                    ("GrapeCrate", -40.1f, -13.6f, 80f), ("GrapeCrate", -40.0f, -26.4f, 95f), ("OakBarrel", 1.2f, 4.9f, 0f),
                    ("GrapeCrate", -9.3f, -2.2f, 0f), ("R:Wheelbarrow", -39.2f, -19.5f, 5f), ("OakBarrel", 1.9f, 5.7f, 30f) },      // on the winery's racking table, to sort (build 3757: you sorted at the air beside a cask)
                coworker = ("Elena", "Background_Female_Adult_07", "vintner", 3f, 3f) },
        };

        static Terrain[] terrains;

        public static void AddToScene(Transform world)
        {
            terrains = UnityEngine.Object.FindObjectsByType<Terrain>(FindObjectsSortMode.None);
            Physics.SyncTransforms();
            var old = GameObject.Find(RootName);
            if (old != null) UnityEngine.Object.DestroyImmediate(old);
            var root = new GameObject(RootName).transform;
            root.SetParent(world, true);
            try { People.EditorTools.PeopleBuilder.EnsureBuilt(); } catch (Exception e) { Debug.LogWarning("[Jobs] people not built: " + e.Message); }
            int props = 0, people = 0;
            foreach (var site in Sites)
            {
                try
                {
                    var t = new GameObject("Job_" + site.id).transform;
                    t.SetParent(root, false);
                    t.SetPositionAndRotation(OnGround(new Vector3(site.x, 0f, site.z)), Quaternion.Euler(0f, site.face, 0f));
                    int seed = site.id.GetHashCode();
                    foreach (var k in site.kit)
                    {
                        // Hay: shaped bales of our own (JobsBales, B749), not the world's plain box stack.
                        if (k.model == "HayStack" || k.model == "HayBig")
                        {
                            try { JobsBales.Stack(t, At(t, k.o, k.s), site.face + k.turn, seed++, k.model == "HayBig"); props++; }
                            catch (Exception e) { Debug.LogWarning("[Jobs] bales skipped, plain stack instead: " + e.Message); if (Town("HayStack", At(t, k.o, k.s), site.face + k.turn, t) != null) props++; }
                        }
                        else if (k.model == "Anvil")
                        {
                            if (JobsActors.Anvil(t, At(t, k.o, k.s), site.face + k.turn) != null) props++;
                        }
                        else if (k.model == "FanRail")
                        {
                            if (JobsBanners.Rail(t, At(t, k.o, k.s), site.face + k.turn) != null) props++;
                        }
                        else if (k.model == "FanGear")
                        {
                            if (JobsBanners.Gear(t, At(t, k.o, k.s), site.face + k.turn) != null) props++;
                        }
                        else if (k.model.StartsWith("Banner"))
                        {
                            if (JobsBanners.Make(t, At(t, k.o, k.s), site.face + k.turn, k.model == "Banner1" ? 1 : 0) != null) props++;
                        }
                        else if (k.model.StartsWith("J:"))
                        {
                            // A model of the job tools (build_job_tools.py) set out as kit, with a box to bump into.
                            string m = k.model.Substring(2);
                            var at = At(t, k.o, k.s);
                            var go = JobsModels.Place(m, t, t.InverseTransformPoint(at), Quaternion.Inverse(t.rotation) * Quaternion.Euler(0f, site.face + k.turn, 0f));
                            if (go != null)
                            {
                                var rs = go.GetComponentsInChildren<Renderer>();
                                if (rs.Length > 0)
                                {
                                    var bb = rs[0].bounds; foreach (var r in rs) bb.Encapsulate(r.bounds);
                                    // Set down on the ground, whatever the model's origin (a bucket's is at its grip, a bale's in its middle).
                                    go.transform.position += Vector3.up * (at.y - bb.min.y);
                                    bb.center += Vector3.up * (at.y - bb.min.y);
                                    var box = go.AddComponent<BoxCollider>();
                                    box.center = go.transform.InverseTransformPoint(bb.center);
                                    box.size = Quaternion.Inverse(go.transform.rotation) * bb.size;
                                    box.size = new Vector3(Mathf.Abs(box.size.x), Mathf.Abs(box.size.y), Mathf.Abs(box.size.z));
                                }
                                props++;
                            }
                        }
                        else if (k.model.StartsWith("R:"))
                        {
                            string m = k.model.Substring(2);
                            var go = AssetDatabase.LoadAssetAtPath<GameObject>(RanchPrefabs + m + ".prefab") != null
                                ? Place(RanchPrefabs + m + ".prefab", m, At(t, k.o, k.s), site.face + k.turn, t)
                                : CopyOfRanch(m, At(t, k.o, k.s), site.face + k.turn, t);
                            if (go != null) props++;
                        }
                        else
                        {
                            var made = Town(k.model, At(t, k.o, k.s), site.face + k.turn, t);
                            if (made == null) continue;
                            props++;
                            // The grain barrel the stable hand scoops from stands open (B1984).
                            if (k.model == "Barrel" && site.id == "equestrian" && k.o == 4.4f && k.s == -6f)
                                try { JobsBanners.Grain(made, seed++); } catch (Exception e) { Debug.LogWarning("[Jobs] grain barrel: " + e.Message); }
                            // The stadium stall stands in the stadium's shade: a warm lamp under each tent roof.
                            if ((k.model == "FairTent" || k.model == "FairTentPlain") && site.id == "stadium")
                            {
                                var lamp = new GameObject("StallLamp").AddComponent<Light>();
                                lamp.transform.SetParent(made.transform, false);
                                lamp.transform.localPosition = new Vector3(0f, 2.2f, 0f);
                                lamp.type = LightType.Point;
                                lamp.color = new Color(1f, 0.86f, 0.62f);
                                lamp.intensity = 2.4f;
                                lamp.range = 7f;
                                lamp.shadows = LightShadows.None;
                            }
                        }
                    }
                    if (site.coworker != null)
                    {
                        var c = site.coworker.Value;
                        if (Person(t, c.prefab, c.name, c.role, At(t, c.o, c.s), site.face) != null) people++;
                    }
                }
                catch (Exception e) { Debug.LogWarning($"[Jobs] {site.name} skipped: {e}"); }
            }
            // The Cross Country Course's host (B1690), who runs its rounds as the other shows' hosts do.
            try
            {
                Vector2 h = Ranch.CrossCountryLayout.Host;
                var host = Person(world, "Background_Female_Adult_13", "Robin", Ranch.CrossCountry.Role, OnGround(new Vector3(h.x, 0f, h.y)), 250f);
                if (host != null) { host.name = "Host_Robin"; host.GetComponent<People.PersonInfo>().place = "cross"; }
                else Debug.LogError("[Jobs] the Cross Country Course has no host");
            }
            catch (Exception e) { Debug.LogError("[Jobs] cross-country host failed: " + e); }
            Debug.Log($"[Jobs] job places: {Sites.Length} sites, {props} props, {people} coworkers");
            CheckGrounds(root);
            try { JobsActors.AddToScene(world); } catch (Exception e) { Debug.LogWarning("[Jobs] job actors skipped: " + e); }    // B1413
            foreach (Transform t in root) Debug.Log($"[Jobs] {t.name} ground {t.position.y:F2} m");
        }

        /// <summary>Everything of a site with its own grounds stands inside them: the props, the coworker, the tied horses and the
        /// job's stops (B1586, after jumps and hay stood on the sidewalk by the Equestrian Center). Fails the build otherwise.</summary>
        static void CheckGrounds(Transform root)
        {
            int bad = 0, seen = 0;
            foreach (var site in Sites)
            {
                Rect? own = site.grounds ?? World.EditorTools.GroundsCheck.Of(site.name);
                if (own == null) continue;
                Rect g = own.Value;
                void Test(string what, float x0, float z0, float x1, float z1)
                {
                    seen++;
                    if (x0 >= g.xMin && z0 >= g.yMin && x1 <= g.xMax && z1 <= g.yMax) return;
                    bad++;
                    Debug.LogWarning($"[Jobs] grounds FAIL {site.name}: {what} at x {x0:F1} to {x1:F1}, z {z0:F1} to {z1:F1} is outside its grounds");
                }
                var t = root.Find("Job_" + site.id);
                if (t == null) { bad++; Debug.LogWarning($"[Jobs] grounds FAIL {site.name}: not built"); continue; }
                foreach (Transform prop in t)
                {
                    var rs = prop.GetComponentsInChildren<Renderer>();
                    if (rs.Length == 0) continue;
                    Bounds b = rs[0].bounds;
                    foreach (var r in rs) b.Encapsulate(r.bounds);
                    Test(prop.name, b.min.x, b.min.z, b.max.x, b.max.z);
                }
                foreach (var (what, at) in Jobs.JobHorses.TiedAt(site.name)) Test(what, at.x - 1.3f, at.z - 1.3f, at.x + 1.3f, at.z + 1.3f);
            }
            Debug.Log($"[Jobs] grounds check: {seen} things at places with their own grounds, {bad} outside");
            if (bad > 0 && Application.isBatchMode)
            {
                Debug.LogError($"[Jobs] grounds check failed: {bad} things stand outside their place's grounds (B1586)");
                global::World.EditorTools.SceneChecks.Fail();
            }
        }

        // ------------------------------------------------------------------ ground and models

        static Terrain TerrainAt(float x, float z)
        {
            Terrain best = null;
            foreach (var t in terrains)
            {
                if (t == null || t.terrainData == null) continue;
                Vector3 p = t.transform.position, s = t.terrainData.size;
                if (x >= p.x && x <= p.x + s.x && z >= p.z && z <= p.z + s.z)
                    if (best == null || t.terrainData.heightmapScale.x < best.terrainData.heightmapScale.x) best = t;
            }
            return best;
        }

        /// <summary>Ground height: the loaded terrain, else the world's own height raster
        /// (World.EditorTools.WorldBuilder.GroundAt); then the top of a sidewalk, plaza or porch floor just above it.
        /// The ray starts only 3 m up, so awnings, roofs and tree crowns above the spot are never taken for ground.</summary>
        static float Ground(float x, float z)
        {
            float g;
            var t = TerrainAt(x, z);
            if (t != null) g = t.SampleHeight(new Vector3(x, 0f, z)) + t.transform.position.y;
            else
            {
                try { g = World.EditorTools.WorldBuilder.GroundAt(x, z); } catch { g = 34.85f; }    // the city's street level
            }
            foreach (var hit in Physics.RaycastAll(new Vector3(x, g + 3f, z), Vector3.down, 6f, ~0, QueryTriggerInteraction.Ignore))
            {
                if (hit.normal.y < 0.6f || hit.collider.GetComponentInParent<People.PersonInfo>() != null) continue;
                if (Ours(hit.collider.transform)) continue;            // our own props and coworkers
                if (hit.point.y > g) g = hit.point.y;
            }
            return g;
        }

        static bool Ours(Transform t)
        {
            for (; t != null; t = t.parent) if (t.name == RootName) return true;
            return false;
        }

        static Vector3 OnGround(Vector3 p) { p.y = Ground(p.x, p.z); return p; }

        /// <summary>A point out meters from the door and side meters to its right, on the ground.</summary>
        static Vector3 At(Transform t, float o, float s) => OnGround(t.TransformPoint(new Vector3(s, 0f, o)));

        internal static GameObject Load(string path)
        {
            var p = AssetDatabase.LoadAssetAtPath<GameObject>(path);
            if (p == null) Debug.LogWarning("[Jobs] prefab missing: " + path);
            return p;
        }

        internal static GameObject Town(string model, Vector3 at, float yaw, Transform parent) =>
            Place(TownPrefabs + model + ".prefab", model, at, yaw, parent);

        static GameObject Place(string path, string model, Vector3 at, float yaw, Transform parent)
        {
            var prefab = Load(path);
            if (prefab == null) return null;
            var holder = new GameObject(model).transform;
            holder.SetParent(parent, false);
            holder.SetPositionAndRotation(at, Quaternion.Euler(0f, yaw, 0f));
            var inst = (GameObject)PrefabUtility.InstantiatePrefab(prefab, holder);
            inst.transform.localPosition = Vector3.zero;
            inst.transform.localRotation = Quaternion.identity;
            foreach (var mf in inst.GetComponentsInChildren<MeshFilter>(true))
            {
                if (mf.sharedMesh == null) continue;
                GameObjectUtility.SetStaticEditorFlags(mf.gameObject, StaticEditorFlags.BatchingStatic);
                var box = mf.gameObject.AddComponent<BoxCollider>();
                box.center = mf.sharedMesh.bounds.center;
                box.size = mf.sharedMesh.bounds.size;
            }
            return holder.gameObject;
        }

        /// <summary>A ranch model whose prefab the ranch has not made yet when we run (the wheelbarrow comes with the
        /// barn gear, after us): the model file itself, wearing the ranch's own materials by name.</summary>
        internal static GameObject CopyOfRanch(string model, Vector3 at, float yaw, Transform parent)
        {
            var src = AssetDatabase.LoadAssetAtPath<GameObject>("Assets/Ranch/Art/Models/" + model + ".fbx");
            if (src == null) { Debug.LogWarning("[Jobs] no ranch model " + model); return null; }
            var go = (GameObject)PrefabUtility.InstantiatePrefab(src, parent);
            go.name = model;
            go.transform.SetPositionAndRotation(at, Quaternion.Euler(0f, yaw, 0f));
            foreach (var r in go.GetComponentsInChildren<Renderer>(true))
            {
                var shared = r.sharedMaterials;
                for (int i = 0; i < shared.Length; i++)
                {
                    if (shared[i] == null) continue;
                    var m = AssetDatabase.LoadAssetAtPath<Material>("Assets/Ranch/Generated/Materials/" + shared[i].name + ".mat");
                    if (m != null) shared[i] = m; else Debug.LogWarning($"[Jobs] no ranch material '{shared[i].name}' for {model}");
                }
                r.sharedMaterials = shared;
            }
            foreach (var mf in go.GetComponentsInChildren<MeshFilter>(true))
            {
                if (mf.sharedMesh == null) continue;
                var box = mf.gameObject.AddComponent<BoxCollider>();
                box.center = mf.sharedMesh.bounds.center;
                box.size = mf.sharedMesh.bounds.size;
            }
            return go;
        }

        static GameObject Person(Transform parent, string prefabName, string name, string role, Vector3 at, float yaw)
        {
            var prefab = Load(PeoplePrefabs + prefabName + ".prefab");
            if (prefab == null) return null;
            var go = (GameObject)PrefabUtility.InstantiatePrefab(prefab, parent);
            go.name = "Coworker_" + name;
            go.transform.SetPositionAndRotation(at, Quaternion.Euler(0f, yaw, 0f));
            var cap = go.AddComponent<CapsuleCollider>();
            cap.center = new Vector3(0f, 0.88f, 0f);
            cap.height = 1.76f;
            cap.radius = 0.26f;
            var info = go.GetComponent<People.PersonInfo>();
            if (info == null) info = go.AddComponent<People.PersonInfo>();
            info.displayName = name;
            info.role = role;
            info.place = "city";
            var w = go.GetComponent<People.PersonWander>();
            if (w != null) w.radius = 2f;
            return go;
        }

        // ------------------------------------------------------------------ stills

        static readonly List<SkinnedMeshRenderer> hidden = new List<SkinnedMeshRenderer>();
        static readonly List<MonoBehaviour> paused = new List<MonoBehaviour>();

        /// <summary>Skinning doesn't run in a batch-mode editor, so a person renders in the bind pose (arms out).
        /// Put each coworker in the idle pose and render baked copies of their meshes, as the people stills do.</summary>
        internal static List<GameObject> BakePeople(Transform site)
        {
            var list = new List<GameObject>();
            int n = 0;
            foreach (var anim in site.GetComponentsInChildren<Animator>())
            {
                try
                {
                    anim.cullingMode = AnimatorCullingMode.AlwaysAnimate;
                    foreach (var mb in anim.GetComponentsInChildren<MonoBehaviour>()) if (mb.enabled) { mb.enabled = false; paused.Add(mb); }    // no wander or look-at during the pose
                    Debug.Log($"[Jobs] pose {anim.name}: controller {(anim.runtimeAnimatorController != null ? anim.runtimeAnimatorController.name : "none")}, Idle state {anim.HasState(0, Animator.StringToHash("Idle"))}, layers {anim.layerCount}");
                    anim.Rebind();
                    foreach (var p in anim.parameters) if (p.name == "Speed") anim.SetFloat("Speed", 0f);
                    anim.applyRootMotion = false;
                    float t0 = (0.2f + 0.3f * n++) % 1f;
                    anim.Play("Idle", 0, t0);
                    if (anim.layerCount > 1) { anim.SetLayerWeight(1, 0f); anim.Play("Idle", 1, t0); }     // as PeopleShots.Pose
                    anim.Update(0f);
                    anim.Update(0f);
                    foreach (var smr in anim.GetComponentsInChildren<SkinnedMeshRenderer>())
                    {
                        if (!smr.enabled || !smr.gameObject.activeInHierarchy) continue;
                        var mesh = new Mesh();
                        smr.BakeMesh(mesh, true);
                        var go = new GameObject("baked " + smr.name);
                        go.transform.SetPositionAndRotation(smr.transform.position, smr.transform.rotation);
                        go.AddComponent<MeshFilter>().sharedMesh = mesh;
                        var mr = go.AddComponent<MeshRenderer>();
                        mr.sharedMaterials = smr.sharedMaterials;
                        smr.enabled = false; hidden.Add(smr);
                        list.Add(go);
                    }
                }
                catch (Exception e) { Debug.LogWarning("[Jobs] coworker pose skipped: " + e.Message); }
            }
            return list;
        }

        internal static void Unbake(List<GameObject> copies)
        {
            foreach (var go in copies) { UnityEngine.Object.DestroyImmediate(go.GetComponent<MeshFilter>().sharedMesh); UnityEngine.Object.DestroyImmediate(go); }
            foreach (var smr in hidden) if (smr != null) smr.enabled = true;
            foreach (var mb in paused) if (mb != null) mb.enabled = true;
            paused.Clear();
            hidden.Clear();
        }

        /// <summary>jobs-SITE-before.png (without the job kit and coworker) and jobs-SITE-after.png.</summary>
        public static void Shots(string dir, Action<Camera, string> render)
        {
            var cam = Camera.main;
            var root = GameObject.Find(RootName);
            if (cam == null || root == null) return;
            terrains = UnityEngine.Object.FindObjectsByType<Terrain>(FindObjectsSortMode.None);       // fresh: the scene was saved and reloaded since AddToScene
            var keepPos = cam.transform.position;
            var keepRot = cam.transform.rotation;
            try
            {
                foreach (Transform t in root.transform)
                {
                    string id = t.name.Replace("Job_", "");
                    Vector3 eye = t.TransformPoint(new Vector3(0f, 0f, 18f)), look = t.TransformPoint(new Vector3(0f, 1.2f, 5f));
                    if (id == "park") { eye = t.TransformPoint(new Vector3(-50f, 0f, 12f)); look = t.TransformPoint(new Vector3(-35f, 1.2f, 0f)); }      // the post: rail, trough, shed and Dale
                    if (id == "stadium") { eye = t.TransformPoint(new Vector3(9f, 0f, 20f)); look = t.TransformPoint(new Vector3(16f, 1.3f, 12.5f)); }      // closer again: at 13 m the front half of the frame was bare paving (build 3770)      // closer: from 30 m the stall was a small stripe in the stadium's shade (build 3757)
                    if (id == "equestrian") { eye = t.TransformPoint(new Vector3(13f, 0f, 11f)); look = t.TransformPoint(new Vector3(-2f, 1.2f, 5f)); }     // closer along the yard: at 23 m the horses were small over a bare yard (build 3743)
                    if (id == "plaza") { eye = t.TransformPoint(new Vector3(4f, 0f, 12f)); look = t.TransformPoint(new Vector3(-2f, 1.1f, 5f)); }     // the pony, the rail and the coworkers, not the paving
                    if (id == "police") { eye = t.TransformPoint(new Vector3(-6f, 0f, 12f)); look = t.TransformPoint(new Vector3(3f, 1.2f, 5f)); }   // across the forecourt to the rail and the horse    // along the yard, inside the ring's fence
                    // Shop rows face each other across a street: stand on this side of it, not under the far awnings.
                    if (id == "feed") { eye = t.TransformPoint(new Vector3(-3f, 0f, 9.5f)); look = t.TransformPoint(new Vector3(2f, 1f, 3f)); }    // from the near lane, at an angle: from across the street half the frame was asphalt (build 3743)    // across the street: the whole front, rail to wheelbarrow
                    else if (id == "farrier") { eye = t.TransformPoint(new Vector3(3.5f, 0f, 8f)); look = t.TransformPoint(new Vector3(-2.5f, 1f, 2f)); }     // under the street trees' crowns
                    else if (id == "vineyard") { eye = t.TransformPoint(new Vector3(-9f, 0f, 10f)); look = t.TransformPoint(new Vector3(1f, 1.2f, 2f)); }     // closer to the cart and the winery door
                    else if (id == "vet") { eye = t.TransformPoint(new Vector3(-7f, 0f, 11f)); look = t.TransformPoint(new Vector3(1f, 1.2f, 3f)); }
                    eye.y = Ground(eye.x, eye.z) + 1.8f;      // at a person's eye height everywhere: from 3.2 m the places read as seen from a drone (build 3743)
                    look.y = Ground(look.x, look.z) + 1.2f;
                    cam.transform.position = eye;
                    cam.transform.LookAt(look);
                    Debug.Log($"[Jobs] still {id}: eye {eye}, terrains {terrains.Length}");
                    if (id == "equestrian")
                    {
                        // Close on the hay by the barn door (B749).
                        Vector3 he = t.TransformPoint(new Vector3(-6.5f, 0f, 11.5f)), hl = t.TransformPoint(new Vector3(-10f, 0.5f, 6.5f));
                        he.y = Ground(he.x, he.z) + 1.7f; hl.y = Ground(hl.x, hl.z) + 0.5f;
                        cam.transform.position = he;
                        cam.transform.LookAt(hl);
                        render(cam, Path.Combine(dir, "jobs-equestrian-hay.png"));
                        cam.transform.position = eye;
                        cam.transform.LookAt(look);
                    }
                    t.gameObject.SetActive(false);
                    // Townsfolk at ease too (editor renders show the bind pose otherwise): People.EditorTools.PeopleShots.
                    using (NearPeople(look, 90f)) using (People.EditorTools.PeopleShots.PoseForStills()) render(cam, Path.Combine(dir, $"jobs-{id}-before.png"));
                    t.gameObject.SetActive(true);
                    // The horses tied at the plaza, the vet, the police station, Ida's and the Equestrian Center are made near the player in the game (Jobs.JobHorses).
                    GameObject horse = id == "plaza" ? Jobs.JobHorses.Make(0) : id == "vet" ? Jobs.JobHorses.Make(1) : id == "police" ? Jobs.JobHorses.Make(2) : id == "feed" ? Jobs.JobHorses.Make(3) : id == "equestrian" ? Jobs.JobHorses.Make(4) : id == "farrier" ? Jobs.JobHorses.Make(7) : id == "park" ? Jobs.JobHorses.Make(8) : null;
                    GameObject horse2 = id == "equestrian" ? Jobs.JobHorses.Make(5) : id == "vet" ? Jobs.JobHorses.Make(6) : null;
                    if (horse != null)
                    {
                        var hb = horse.GetComponentInChildren<Renderer>() != null ? horse.GetComponentInChildren<Renderer>().bounds : new Bounds(horse.transform.position, Vector3.zero);
                        Debug.Log($"[Jobs] still {id}: tied horse {horse.name} at {horse.transform.position}, size {hb.size}, in view {cam.WorldToViewportPoint(hb.center)}");
                    }
                    var baked = BakePeople(t);                  // coworkers standing at ease, not in the bind pose
                    try { using (NearPeople(look, 90f)) using (People.EditorTools.PeopleShots.PoseForStills()) render(cam, Path.Combine(dir, $"jobs-{id}-after.png")); }
                    finally { Unbake(baked); if (horse != null) UnityEngine.Object.DestroyImmediate(horse); if (horse2 != null) UnityEngine.Object.DestroyImmediate(horse2); }
                    Memory("site " + id, false);
                }
            }
            finally
            {
                foreach (Transform t in root.transform) t.gameObject.SetActive(true);
                cam.transform.SetPositionAndRotation(keepPos, keepRot);
            }
            Memory("workplace stills", true);
            try { JobsActors.Shots(dir, render); } catch (Exception e) { Debug.LogWarning("[Jobs] actor stills skipped: " + e.Message); }
            Memory("actor stills", true);
            try { JobTaskShots.Take(dir, render); } catch (Exception e) { Debug.LogWarning("[Jobs] task stills skipped: " + e.Message); }
            Memory("task stills", true);
        }

        /// <summary>The job stills' memory (build 3729: Unity's allocation rose about 100 MB a still through them and never
        /// fell). Logs it after a still, so the next run shows which one grows; with release, frees what the stills made and
        /// threw away (baked meshes, copied horses) before the next batch. Release is slow on the big scene, so only
        /// between batches.</summary>
        /// <summary>For one still: sets aside the townsfolk farther than radius from the spot, until disposed. Posing people
        /// for a still poses every active one in the city, 668 of them, and each pass left about 100 MB behind that no
        /// release gave back (build 3738's log: 3.6 GB to 6.0 GB over the job stills). The far ones are specks or out of
        /// view, so only those near the camera's subject are posed.</summary>
        internal static IDisposable NearPeople(Vector3 at, float radius)
        {
            var off = new List<GameObject>();
            foreach (var w in UnityEngine.Object.FindObjectsByType<People.PersonWander>(FindObjectsInactive.Exclude, FindObjectsSortMode.None))
            {
                Vector3 d = w.transform.position - at; d.y = 0f;
                if (d.sqrMagnitude <= radius * radius) continue;
                w.gameObject.SetActive(false);
                off.Add(w.gameObject);
            }
            // The grass blades grow only around the player, and a still has none: grown here for the tiles by the spot, so
            // the park's lawn is not a flat, even green (build 3770; as StyleShots and CityLifeBuild do), and cleared after.
            var grown = new List<Terrain>();
            var grower = UnityEngine.Object.FindFirstObjectByType<World.WorldGrass>();
            if (grower != null)
                foreach (var t in Terrain.activeTerrains)
                {
                    if (t == null || t.terrainData == null || t.GetComponentInParent<World.WorldGrass>() == null) continue;
                    Vector3 o = t.transform.position, sz = t.terrainData.size;
                    if (!new Rect(o.x - 60f, o.z - 60f, sz.x + 120f, sz.z + 120f).Contains(new Vector2(at.x, at.z))) continue;
                    try { grower.Grow(t); grown.Add(t); } catch (Exception e) { Debug.LogWarning("[Jobs] grass for a still: " + e.Message); }
                }
            return new Back(off, grown);
        }

        sealed class Back : IDisposable
        {
            readonly List<GameObject> off;
            readonly List<Terrain> grown;
            public Back(List<GameObject> o, List<Terrain> g) { off = o; grown = g; }
            public void Dispose()
            {
                foreach (var g in off) if (g != null) g.SetActive(true);
                off.Clear();
                foreach (var t in grown) if (t != null) World.WorldGrass.Clear(t);
                grown.Clear();
            }
        }

        internal static void Memory(string after, bool release)
        {
            if (release)
            {
                GC.Collect();
                EditorUtility.UnloadUnusedAssetsImmediate();
            }
            Debug.Log($"[Jobs] memory after {after}{(release ? " (released)" : "")}: {UnityEngine.Profiling.Profiler.GetTotalAllocatedMemoryLong() / 1048576} MB allocated, {UnityEngine.Profiling.Profiler.GetTotalReservedMemoryLong() / 1048576} MB reserved");
        }
    }
}
