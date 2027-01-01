using System;
using System.IO;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.Rendering.Universal;

namespace Style.EditorTools
{
    /// <summary>
    /// Build-time side of the bright style prototype (B440). Run() is called once by the CI build, after the other
    /// stills and before the player is made:
    ///   1. saves pairs of stills from the same cameras, style-&lt;view&gt;-before.png and style-&lt;view&gt;-after.png,
    ///      next to the ranch screenshot;
    ///   2. turns the style off again, so the saved scene and materials go into the build untouched.
    /// </summary>
    public static class StyleShots
    {
        public static void Run(string scenePath, string dir, Action<Camera, string> render)
        {
            try { Shots(scenePath, dir, render); }
            catch (Exception e) { Debug.LogWarning("[Style] shots failed: " + e); }
            finally { StyleLook.Restore(); }
        }

        static void Shots(string scenePath, string dir, Action<Camera, string> render)
        {
            if (!string.IsNullOrEmpty(scenePath)) EditorSceneManager.OpenScene(scenePath, OpenSceneMode.Single);
            var main = Camera.main;
            if (main == null) { Debug.LogWarning("[Style] no main camera"); return; }

            var go = new GameObject("Style Shot Camera") { hideFlags = HideFlags.DontSave };
            var cam = go.AddComponent<Camera>();
            cam.fieldOfView = main.fieldOfView;
            cam.nearClipPlane = 0.3f;
            cam.farClipPlane = 3500f;
            cam.clearFlags = CameraClearFlags.Skybox;
            var data = cam.GetUniversalAdditionalCameraData();
            data.renderPostProcessing = true;
            data.antialiasing = AntialiasingMode.SubpixelMorphologicalAntiAliasing;

            // name, eye (x, z), look-at (x, z), eye height above the ground; world coordinates in meters
            var views = new (string name, Vector2 from, Vector2 to, float eye)[]
            {
                ("lane", new Vector2(6f, 17f), new Vector2(120f, 22f), 1.9f),
                ("hills", new Vector2(40f, -40f), new Vector2(440f, 200f), 14f),
                ("shop", new Vector2(441f, 30.4f), new Vector2(468.1f, 41.6f), 1.7f),
                ("farm", new Vector2(430f, 430f), new Vector2(400f, 520f), 2.2f),
                ("forest", new Vector2(150f, 1150f), new Vector2(-420f, 1450f), 1.7f),
                ("show", new Vector2(584f, 34f), new Vector2(700f, 37f), 1.9f),
                ("city", new Vector2(3300f, 3240f), new Vector2(3450f, 3350f), 2.2f),      // the city moved +600 m (world resize)
                ("pines", new Vector2(1630f, 1300f), new Vector2(1687.7f, 1346.4f), 1.9f),
                ("canyon", new Vector2(300f, -3540f), new Vector2(460f, -3600f), 2.0f),     // Red Rock Canyon floor, looking at its walls
                ("desert", new Vector2(-2750f, -2950f), new Vector2(-3150f, -3250f), 2.2f), // the desert from its village
                ("tundra", new Vector2(2700f, -2700f), new Vector2(3000f, -3000f), 7f),     // the tundra (SE), above its trees
                ("lake", new Vector2(35f, 2750f), new Vector2(-150f, 2750f), 1.8f),         // Mirror Lake from its east shore
                ("beach", new Vector2(-1606.3f, 1931.0f), new Vector2(-1723.9f, 1953.8f), 2.0f),      // the beach, looking out to sea
                ("desert-street", new Vector2(-2710.2f, -2916.6f), new Vector2(-2750f, -2950f), 2.5f),       // the desert village's main street (B1658)
                ("desert-street-air", new Vector2(-2688.7f, -2898.6f), new Vector2(-2750f, -2950f), 35f),
                ("wildflowers", new Vector2(690f, 300f), new Vector2(716f, 318f), 1.1f),               // a meadow's wildflowers from walking height (B1984)
                ("streets-pine", new Vector2(185.5f, 1137.7f), new Vector2(147.3f, 1096.7f), 2.6f),
                ("streets-pine-air", new Vector2(170.0f, 1168.3f), new Vector2(146.5f, 1094.6f), 38f),
                ("streets-maple", new Vector2(1715.5f, -1289.0f), new Vector2(1757.0f, -1251.2f), 2.6f),
                ("streets-maple-air", new Vector2(1728.4f, -1320.8f), new Vector2(1758.0f, -1249.2f), 38f),
                ("streets-bluebell", new Vector2(-590.5f, 1666.5f), new Vector2(-556.7f, 1711.3f), 2.6f),
                ("streets-bluebell-air", new Vector2(-623.3f, 1676.3f), new Vector2(-554.8f, 1712.4f), 38f),
                ("streets-gull", new Vector2(-1575.9f, 3259.5f), new Vector2(-1618.7f, 3223.2f), 2.6f),
                ("streets-gull-air", new Vector2(-1587.7f, 3291.7f), new Vector2(-1619.7f, 3221.2f), 38f),
                ("streets-winter", new Vector2(2488.7f, -2459.6f), new Vector2(2451.4f, -2501.4f), 2.6f),
                ("streets-winter-air", new Vector2(2472.6f, -2429.3f), new Vector2(2450.7f, -2503.5f), 38f),
                ("garden-blackberry", new Vector2(-2805.5f, 3867.0f), new Vector2(-2817.0f, 3878.0f), 2.6f),
                ("garden-blackberry-beds", new Vector2(-2810.6f, 3875.5f), new Vector2(-2820.0f, 3879.5f), 1.7f),
                ("dock-gull", new Vector2(-1672.0f, 3174.2f), new Vector2(-1709.3f, 3157.3f), 2.4f),
                ("dock-gull-head", new Vector2(-1702.9f, 3162.2f), new Vector2(-1721.3f, 3148.3f), 4.2f),
                ("lake-arrival", new Vector2(48.0f, 2756.0f), new Vector2(-150.0f, 2750.0f), 1.7f),
                ("quarry-yard", new Vector2(1688f, 3652f), new Vector2(1704f, 3770f), 6.0f),            // the Old Quarry (B1679)
                ("quarry-pit", new Vector2(1735f, 3745f), new Vector2(1700f, 3706f), 2.4f),
                ("quarry-pit-floor", new Vector2(1688f, 3704f), new Vector2(1728f, 3738f), 2.0f),
                ("quarry-portal", new Vector2(1680f, 3751f), new Vector2(1667.6f, 3770.9f), 1.9f),
                ("quarry-room", new Vector2(1657.3f, 3790.3f), new Vector2(1651.6f, 3800.9f), 1042.95f),
                ("mine-mouth", new Vector2(2722.7f, 2674.4f), new Vector2(2701f, 2689.8f), 1.8f),
                ("mine-inside", new Vector2(2695.4f, 2696.9f), new Vector2(2683.4f, 2709f), 1041.95f),
                ("mine-stope", new Vector2(2686.7f, 2707.9f), new Vector2(2673.5f, 2716.2f), 1041.65f),
                ("mine", new Vector2(2690f, 2600f), new Vector2(2750f, 2650f), 2.0f),       // the Gem Mine
                ("village", new Vector2(2395f, -2445f), new Vector2(2450f, -2500f), 2.0f),  // Winter Village in the tundra
                ("town", new Vector2(370f, 30f), new Vector2(440f, 30f), 2.0f),             // the town from its west road
                ("homestead", new Vector2(15f, 1235f), new Vector2(63.3f, 1275f), 2.0f),    // Miller Homestead
                ("bluffs", new Vector2(-3690f, -2110f), new Vector2(-3640f, -2262f), 2.2f), // Red Bluffs bank (west), same view as world-west-bluffs
                // the mountains at the edge of the world, as players see them (B1553)
                ("edge-snow", new Vector2(400f, 4300f), new Vector2(420f, 4500f), 2.6f),
                ("edge-tundra", new Vector2(4300f, -2120f), new Vector2(4500f, -2130f), 2.6f),
                ("edge-redrock", new Vector2(620f, -4325f), new Vector2(640f, -4500f), 2.6f),
                ("edge-desert", new Vector2(-4325f, -2880f), new Vector2(-4500f, -2890f), 2.6f),
                ("edge-south", new Vector2(3000f, -4290f), new Vector2(3030f, -4500f), 2.6f),
                // the brooks, the stone bridge, the chapel and the Mountain Hut (B1683, B1684, B1686, B1688)
                ("brook-orchard", new Vector2(2903.0f, -1021.0f), new Vector2(2875.0f, -1058.0f), 2.2f),
                ("brook-orchard-near", new Vector2(2888.5f, -1051.5f), new Vector2(2872.0f, -1061.0f), 1.7f),
                ("brook-fox", new Vector2(562.0f, -1520.0f), new Vector2(554.0f, -1556.0f), 2.2f),
                ("brook-calloway", new Vector2(2222.0f, 1370.0f), new Vector2(2205.0f, 1330.0f), 2.2f),
                ("river-gorge", new Vector2(-1880.0f, -1392.0f), new Vector2(-1945.0f, -1384.0f), 4.0f),
                ("bridge-stone", new Vector2(-1161.8f, 583.2f), new Vector2(-1149.3f, 578.3f), 1.8f),
                ("bridge-stone-across", new Vector2(-1161.9f, 566.9f), new Vector2(-1149.3f, 578.3f), 2.0f),
                ("chapel-door", new Vector2(3334.0f, 742.0f), new Vector2(3346.0f, 742.0f), 1.9f),
                ("hut-mountain", new Vector2(4117.2f, -1647.5f), new Vector2(4130.0f, -1650.0f), 2.0f),
                // inside the walk-in cabin, lighthouse and depot (B1438)
                ("room-cabin", new Vector2(3879.9f, -2591.3f), new Vector2(3875.1f, -2590.3f), 1049.86f),
                ("room-cabin-fire", new Vector2(3877.6f, -2592.4f), new Vector2(3879.0f, -2586.5f), 1049.76f),
                ("room-lighthouse", new Vector2(-3319.5f, 3302.6f), new Vector2(-3318.7f, 3298.1f), 1005.50f),
                ("room-depot", new Vector2(318.0f, -2372.8f), new Vector2(317.3f, -2368.2f), 1029.90f),
                ("edge-snow-air", new Vector2(3950f, -4000f), new Vector2(4300f, -4500f), 60f),
                ("edge-desert-air", new Vector2(-3000f, -3950f), new Vector2(-3300f, -4500f), 60f),
                ("pond-copper", new Vector2(1946.8f, 323.4f), new Vector2(1993.0f, 385.0f), 2.2f),    // pond water (B1202), as world-water-copper-pond
                ("pond-mere", new Vector2(-2008f, 834f), new Vector2(-1998f, 856f), 1.6f),           // Willowmere's mere, as world-seabed-willowmere-mere
            };

            var grower = UnityEngine.Object.FindFirstObjectByType<World.WorldGrass>();
            // Grass tiles grown for the stills of one pass. Each tile is grown once in a pass and given back when the
            // pass ends, not after every still: in run 52918319158 every still on a grass tile added 50 to 140 MB that
            // never came back (views with no grass added nothing), and views that share a tile grew it again each time.
            var grown = new System.Collections.Generic.HashSet<Terrain>();
            void GiveBack()
            {
                foreach (var t in grown) if (t != null) World.WorldGrass.Clear(t);
                grown.Clear();
                // Build 3714 ran out of memory here: every place visited added 40 to 150 MB in each pass, grass or
                // not. Drop what the pass loaded and no longer uses before the next one starts.
                UnityEditor.EditorUtility.UnloadUnusedAssetsImmediate();
                GC.Collect();
            }
            try
            {
                for (int pass = 0; pass < 2; pass++)
                {
                    string tag = pass == 0 ? "before" : "after";
                    GiveBack();                                     // the style changes the grass, so it is grown again
                    if (pass == 1) StyleLook.Apply();
                    // the ranch yard, from the game's own starting camera
                    cam.transform.SetPositionAndRotation(main.transform.position, main.transform.rotation);
                    render(cam, Path.Combine(dir, $"style-yard-{tag}.png"));
                    // the horse in the yard, close
                    var horse = UnityEngine.Object.FindFirstObjectByType<Ranch.RanchHorse>();
                    if (horse != null)
                    {
                        Vector3 h = horse.transform.position;
                        cam.transform.position = h + horse.transform.right * 3.6f + horse.transform.forward * 2.4f + Vector3.up * 1.5f;
                        cam.transform.LookAt(h + Vector3.up * 1.15f);
                        render(cam, Path.Combine(dir, $"style-horse-{tag}.png"));
                        HorseBehind(cam, horse, Path.Combine(dir, $"style-horse-behind-{tag}.png"), render);
                    }
                    foreach (var v in views)
                    {
                        bool room = v.eye >= 1000f;                 // inside a building: a fixed height plus 1000, not above the ground
                        var p = new Vector3(v.from.x, room ? v.eye - 1000f : GroundAt(v.from.x, v.from.y) + v.eye, v.from.y);
                        var q = new Vector3(v.to.x, room ? v.eye - 1000.25f : GroundAt(v.to.x, v.to.y) + Mathf.Min(v.eye * 0.6f, 3f), v.to.y);
                        cam.transform.position = p;
                        cam.transform.rotation = Quaternion.LookRotation(q - p);
                        // world grass grows only near the player; grow it around this camera for the still
                        string still = $"style-{v.name}-{tag}.png";
                        // no grass growing for a still this build skips
                        if (grower != null && global::Ranch.EditorTools.ShotFilter.Want(still))
                            foreach (var t in Terrain.activeTerrains)
                            {
                                if (t == null || t.terrainData == null || t.GetComponentInParent<World.WorldGrass>() == null) continue;
                                Vector3 o = t.transform.position, s = t.terrainData.size;
                                if (new Rect(o.x - 200f, o.z - 200f, s.x + 400f, s.z + 400f).Contains(new Vector2(p.x, p.z))
                                    && grown.Add(t))
                                    grower.Grow(t);
                            }
                        // People near the camera as they stand in the game, not in the bind pose (skinning doesn't run in the
                        // batch-mode editor; the same fix as the world stills, Dec 31, 2026).
                        var posed = new System.Collections.Generic.List<GameObject>();
                        foreach (var anim in UnityEngine.Object.FindObjectsByType<Animator>(FindObjectsSortMode.None))
                            if (anim != null && anim.isHuman && anim.gameObject.activeInHierarchy && (anim.transform.position - p).sqrMagnitude < 45f * 45f)
                                posed.AddRange(global::Jobs.EditorTools.JobsBuild.BakePeople(anim.transform));
                        try { render(cam, Path.Combine(dir, still)); }
                        finally { global::Jobs.EditorTools.JobsBuild.Unbake(posed); }
                    }
                }
            }
            finally
            {
                GiveBack();
                StyleLook.Restore();
            }
            try { DeviceGround(cam, main, dir, render); }
            catch (Exception e) { Debug.LogWarning("[Style] device ground shots failed: " + e); }
            try { DeviceEdge(cam, dir, render); }
            catch (Exception e) { Debug.LogWarning("[Style] device edge shots failed: " + e); }
            try { Ldr(cam, main, dir, render); }
            catch (Exception e) { Debug.LogWarning("[Style] no-HDR shots failed: " + e); }
            try { Evening(cam, main, dir, render, views, grower); }
            catch (Exception e) { Debug.LogWarning("[Style] evening shots failed: " + e); }
            try { SeaShots(cam, dir, render); }
            catch (Exception e) { Debug.LogWarning("[Style] sea shots failed: " + e); }
            try { SeasonShots(cam, dir, render, grower); }
            catch (Exception e) { Debug.LogWarning("[Style] season shots failed: " + e); }
            finally
            {
                StyleLook.Restore();
                UnityEngine.Object.DestroyImmediate(go);
            }
            Debug.Log("[Style] before and after stills -> " + dir);
        }

        /// <summary>The ground as phones draw it: RanchBootstrap.FitTerrain caps every terrain's base map distance at
        /// 60 m on devices, so past 60 m the ground is drawn from the base map instead of the layers. Editor stills
        /// otherwise use 220-250 m and hide what the base map looks like (style-device-yard/lane-before/after.png).</summary>
        static void DeviceGround(Camera cam, Camera main, string dir, Action<Camera, string> render)
        {
            if (!global::Ranch.EditorTools.ShotFilter.Want("style-device-lane-after.png")) return;
            var terrains = Terrain.activeTerrains;
            var keep = new float[terrains.Length];
            for (int i = 0; i < terrains.Length; i++) { keep[i] = terrains[i].basemapDistance; terrains[i].basemapDistance = Mathf.Min(keep[i], 60f); }
            try
            {
                for (int pass = 0; pass < 2; pass++)
                {
                    string tag = pass == 0 ? "before" : "after";
                    if (pass == 1) StyleLook.Apply();
                    cam.transform.SetPositionAndRotation(main.transform.position, main.transform.rotation);
                    render(cam, Path.Combine(dir, $"style-device-yard-{tag}.png"));
                    var p = new Vector3(6f, GroundAt(6f, 17f) + 1.9f, 17f);
                    var q = new Vector3(120f, GroundAt(120f, 22f) + 1.2f, 22f);
                    cam.transform.SetPositionAndRotation(p, Quaternion.LookRotation(q - p));
                    render(cam, Path.Combine(dir, $"style-device-lane-{tag}.png"));
                    StyleLook.Restore();
                }
            }
            finally
            {
                for (int i = 0; i < terrains.Length; i++) if (terrains[i] != null) terrains[i].basemapDistance = keep[i];
            }
        }

        /// <summary>The mountains at the edge of the world as a 3 GB device draws them, with the base map from
        /// RanchBootstrap.FarGround on (style-device-edge-south/-tundra/-desert-after.png; B1553).</summary>
        static void DeviceEdge(Camera cam, string dir, Action<Camera, string> render)
        {
            if (!global::Ranch.EditorTools.ShotFilter.Want("style-device-edge-south-after.png")) return;
            var shots = new (string name, Vector2 from, Vector2 to)[]
            {
                ("south", new Vector2(3000f, -4290f), new Vector2(3030f, -4500f)),
                ("tundra", new Vector2(4300f, -2120f), new Vector2(4500f, -2130f)),
                ("desert", new Vector2(-4325f, -2880f), new Vector2(-4500f, -2890f)),
            };
            var terrains = Terrain.activeTerrains;
            var keep = new float[terrains.Length];
            for (int i = 0; i < terrains.Length; i++) { keep[i] = terrains[i].basemapDistance; terrains[i].basemapDistance = Mathf.Min(keep[i], global::Ranch.RanchBootstrap.FarGround(terrains[i])); }
            try
            {
                StyleLook.Apply();
                foreach (var v in shots)
                {
                    var p = new Vector3(v.from.x, GroundAt(v.from.x, v.from.y) + 2.6f, v.from.y);
                    var q = new Vector3(v.to.x, GroundAt(v.to.x, v.to.y) + 1.56f, v.to.y);
                    cam.transform.SetPositionAndRotation(p, Quaternion.LookRotation(q - p));
                    render(cam, Path.Combine(dir, $"style-device-edge-{v.name}-after.png"));
                }
            }
            finally
            {
                StyleLook.Restore();
                for (int i = 0; i < terrains.Length; i++) if (terrains[i] != null) terrains[i].basemapDistance = keep[i];
            }
        }

        /// <summary>The ranch yard drawn the way 3 GB devices draw it, without HDR (style-ldr-yard-before/after.png),
        /// since editor stills otherwise use HDR and never show colors cut off at white.</summary>
        static void Ldr(Camera cam, Camera main, string dir, Action<Camera, string> render)
        {
            if (!global::Ranch.EditorTools.ShotFilter.Want("style-ldr-yard-after.png")) return;
            var urp = UnityEngine.Rendering.GraphicsSettings.currentRenderPipeline as UniversalRenderPipelineAsset;
            if (urp == null) return;
            bool hdr = urp.supportsHDR, camHdr = cam.allowHDR;
            try
            {
                urp.supportsHDR = false;
                cam.allowHDR = false;
                for (int pass = 0; pass < 2; pass++)
                {
                    string tag = pass == 0 ? "before" : "after";
                    if (pass == 1) StyleLook.Apply();
                    cam.transform.SetPositionAndRotation(main.transform.position, main.transform.rotation);
                    render(cam, Path.Combine(dir, $"style-ldr-yard-{tag}.png"));
                    var p = new Vector3(6f, GroundAt(6f, 17f) + 1.9f, 17f);
                    var q = new Vector3(120f, GroundAt(120f, 22f) + 1.2f, 22f);
                    cam.transform.SetPositionAndRotation(p, Quaternion.LookRotation(q - p));
                    render(cam, Path.Combine(dir, $"style-ldr-lane-{tag}.png"));
                    StyleLook.Restore();
                }
            }
            finally
            {
                urp.supportsHDR = hdr;
                cam.allowHDR = camHdr;
            }
        }

        /// <summary>Sunset and night stills of the yard and the lane (style-<view>-sunset/night-before/after.png): the
        /// day clock is set to the hour and its lighting applied once, as in the game, then everything is put back.
        /// Also the town, the beach and the canyon from their midday views (style-evening-<view>-sunset/night-before/after.png).</summary>
        /// <summary>The horse from behind and above, as the riding camera sees its mane, croup and tail (B1471,
        /// B1472: the mane read as a spiky black mass and the coat as shiny on an Android phone at night).</summary>
        static void HorseBehind(Camera cam, Ranch.RanchHorse horse, string path, Action<Camera, string> render)
        {
            Vector3 h = horse.transform.position;
            cam.transform.position = h - horse.transform.forward * 3.4f + horse.transform.right * 0.5f + Vector3.up * 2.6f;
            cam.transform.LookAt(h + horse.transform.forward * 0.6f + Vector3.up * 1.4f);
            render(cam, path);
        }

        static void Evening(Camera cam, Camera main, string dir, Action<Camera, string> render,
            (string name, Vector2 from, Vector2 to, float eye)[] views, World.WorldGrass grower)
        {
            var clock = UnityEngine.Object.FindFirstObjectByType<Ranch.RanchClock>();
            if (clock == null) { Debug.LogWarning("[Style] no day clock for the evening stills"); return; }
            var flags = System.Reflection.BindingFlags.Instance | System.Reflection.BindingFlags.NonPublic | System.Reflection.BindingFlags.Public;
            var start = typeof(Ranch.RanchClock).GetMethod("Start", flags);
            var apply = typeof(Ranch.RanchClock).GetMethod("Apply", flags);
            if (start == null || apply == null) { Debug.LogWarning("[Style] day clock has no Start/Apply"); return; }

            var sun = clock.GetComponent<Light>();
            if (sun == null) { Debug.LogWarning("[Style] day clock has no light"); return; }
            // Awake does not run in the editor: hand the clock its light the way Awake would
            typeof(Ranch.RanchClock).GetField("sun", flags)?.SetValue(clock, sun);
            var keep = (rot: clock.transform.rotation, color: sun.color, power: sun.intensity, shadow: sun.shadowStrength,
                sky: RenderSettings.skybox, a1: RenderSettings.ambientSkyColor, a2: RenderSettings.ambientEquatorColor,
                a3: RenderSettings.ambientGroundColor, fog: RenderSettings.fogColor, refl: RenderSettings.reflectionIntensity,
                hour: clock.hour, day: clock.day);
            try
            {
                clock.day = 1;                                  // spring: sunset at 8 PM
                start.Invoke(clock, null);                      // reads the scene's daylight as the base, as in the game
                foreach (var (name, hour) in new[] { ("sunset", 19.7f), ("night", 22.5f) })
                {
                    clock.hour = hour;
                    apply.Invoke(clock, null);
                    for (int pass = 0; pass < 2; pass++)
                    {
                        string tag = pass == 0 ? "before" : "after";
                        if (pass == 1) StyleLook.Apply();
                        cam.transform.SetPositionAndRotation(main.transform.position, main.transform.rotation);
                        render(cam, Path.Combine(dir, $"style-yard-{name}-{tag}.png"));
                        var p = new Vector3(6f, GroundAt(6f, 17f) + 1.9f, 17f);
                        var q = new Vector3(120f, GroundAt(120f, 22f) + 1.2f, 22f);
                        cam.transform.SetPositionAndRotation(p, Quaternion.LookRotation(q - p));
                        render(cam, Path.Combine(dir, $"style-lane-{name}-{tag}.png"));
                        var nag = UnityEngine.Object.FindFirstObjectByType<Ranch.RanchHorse>();
                        if (nag != null) HorseBehind(cam, nag, Path.Combine(dir, $"style-horse-behind-{name}-{tag}.png"), render);
                        StyleLook.Restore();
                    }
                }
                // world views at sunset and night: the last view of each name, as in the midday stills
                foreach (string want in new[] { "town", "beach", "canyon" })
                {
                    int i = Array.FindLastIndex(views, x => x.name == want);
                    if (i < 0) continue;
                    var v = views[i];
                    string stem = $"style-evening-{v.name}-";
                    bool wanted = false;                        // no grass growing for skipped stills
                    foreach (string end in new[] { "sunset-before", "sunset-after", "night-before", "night-after" })
                        wanted |= global::Ranch.EditorTools.ShotFilter.Want(stem + end + ".png");
                    if (!wanted) continue;
                    var p = new Vector3(v.from.x, GroundAt(v.from.x, v.from.y) + v.eye, v.from.y);
                    var q = new Vector3(v.to.x, GroundAt(v.to.x, v.to.y) + Mathf.Min(v.eye * 0.6f, 3f), v.to.y);
                    cam.transform.SetPositionAndRotation(p, Quaternion.LookRotation(q - p));
                    var grown = new System.Collections.Generic.List<Terrain>();
                    if (grower != null)
                        foreach (var t in Terrain.activeTerrains)
                        {
                            if (t == null || t.terrainData == null || t.GetComponentInParent<World.WorldGrass>() == null) continue;
                            Vector3 o = t.transform.position, s = t.terrainData.size;
                            if (new Rect(o.x - 200f, o.z - 200f, s.x + 400f, s.z + 400f).Contains(new Vector2(p.x, p.z)))
                            {
                                grower.Grow(t);
                                grown.Add(t);
                            }
                        }
                    try
                    {
                        foreach (var (name, hour) in new[] { ("sunset", 19.7f), ("night", 22.5f) })
                        {
                            clock.hour = hour;
                            apply.Invoke(clock, null);
                            for (int pass = 0; pass < 2; pass++)
                            {
                                if (pass == 1) StyleLook.Apply();
                                render(cam, Path.Combine(dir, $"{stem}{name}-{(pass == 0 ? "before" : "after")}.png"));
                                StyleLook.Restore();
                            }
                        }
                    }
                    finally { foreach (var t in grown) World.WorldGrass.Clear(t); }
                }
            }
            finally
            {
                clock.transform.rotation = keep.rot;
                sun.color = keep.color; sun.intensity = keep.power; sun.shadowStrength = keep.shadow;
                RenderSettings.skybox = keep.sky;
                RenderSettings.ambientSkyColor = keep.a1; RenderSettings.ambientEquatorColor = keep.a2; RenderSettings.ambientGroundColor = keep.a3;
                RenderSettings.fogColor = keep.fog; RenderSettings.reflectionIntensity = keep.refl;
                clock.hour = keep.hour; clock.day = keep.day;
            }
        }

        /// <summary>Fall and winter stills (style-fall-<view>-before/after.png, style-winter-...): the seasons' own look
        /// is applied as in the game (found by name, so this folder needs no reference to it), then the style on top.
        /// Views: the forest road, the ground by Mossy Cave and the ranch lane.</summary>
        /// <summary>The sea city from under the water (style-sea-<city|plaza>-before/after.png), with the sea's own
        /// underwater light and murk on, as a swimmer sees it.</summary>
        static void SeaShots(Camera cam, string dir, Action<Camera, string> render)
        {
            var sea = UnityEngine.Object.FindFirstObjectByType<World.WorldSea>();
            if (sea == null) { Debug.LogWarning("[Style] sea shots: no WorldSea"); return; }
            var views = new[]
            {
                ("city", new Vector2(-2222f, 2496f), new Vector2(-2300f, 2500f), 3.0f),
                ("plaza", new Vector2(-2262f, 2478f), new Vector2(-2300f, 2500f), 4.0f),
            };
            for (int pass = 0; pass < 2; pass++)
            {
                string tag = pass == 0 ? "before" : "after";
                if (pass == 1) StyleLook.Apply(); else StyleLook.Restore();
                foreach (var v in views)
                {
                    var p = new Vector3(v.Item2.x, GroundAt(v.Item2.x, v.Item2.y) + v.Item4, v.Item2.y);
                    var q = new Vector3(v.Item3.x, GroundAt(v.Item3.x, v.Item3.y) + 4f, v.Item3.y);
                    cam.transform.SetPositionAndRotation(p, Quaternion.LookRotation(q - p));
                    sea.Apply(cam, true);
                    Shader.SetGlobalFloat("_StyleUnder", pass == 1 ? 1f : 0f);
                    SeaRays.Show(cam, 30f, pass == 1);
                    try { render(cam, Path.Combine(dir, $"style-sea-{v.Item1}-{tag}.png")); }
                    finally { SeaRays.Show(cam, 0f, false); sea.Apply(cam, false); Shader.SetGlobalFloat("_StyleUnder", 0f); }
                }
            }
            SeaRays.Drop();
            StyleLook.Restore();
        }

        static void SeasonShots(Camera cam, string dir, Action<Camera, string> render, World.WorldGrass grower)
        {
            Type look = null, season = null;
            foreach (var asm in AppDomain.CurrentDomain.GetAssemblies())
            {
                look = look ?? asm.GetType("Rider.Seasons+Look");
                season = season ?? asm.GetType("Rider.Seasons+Season");
            }
            var apply = look?.GetMethod("Apply", System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.Static);
            var restore = look?.GetMethod("Restore", System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.Static);
            if (apply == null || restore == null || season == null) { Debug.LogWarning("[Style] no seasons look for the season stills"); return; }
            var views = new (string name, Vector2 from, Vector2 to, float eye)[]
            {
                ("forest", new Vector2(150f, 1150f), new Vector2(-420f, 1450f), 1.7f),
                ("cave", new Vector2(-990f, 1880f), new Vector2(-1055f, 1930f), 2.4f),
                ("lane", new Vector2(6f, 17f), new Vector2(120f, 22f), 1.9f),
            };
            // The world's grass grows only around the player, so these stills showed bare ground where the game has tufts
            // (B1984, build 3756, style-fall-forest). It is grown around each view that this build draws.
            var grown = new System.Collections.Generic.HashSet<Terrain>();
            if (grower != null)
                foreach (var v in views)
                {
                    bool wanted = false;
                    foreach (string end in new[] { "fall-" + v.name + "-before", "fall-" + v.name + "-after", "winter-" + v.name + "-before", "winter-" + v.name + "-after" })
                        wanted |= global::Ranch.EditorTools.ShotFilter.Want("style-" + end + ".png");
                    if (!wanted) continue;
                    foreach (var t in Terrain.activeTerrains)
                    {
                        if (t == null || t.terrainData == null || t.GetComponentInParent<World.WorldGrass>() == null) continue;
                        Vector3 o = t.transform.position, s = t.terrainData.size;
                        if (new Rect(o.x - 90f, o.z - 90f, s.x + 180f, s.z + 180f).Contains(v.from) && grown.Add(t)) grower.Grow(t);
                    }
                }
            try
            {
                foreach (string name in new[] { "Fall", "Winter" })
                {
                    apply.Invoke(null, new[] { Enum.Parse(season, name) });
                    for (int pass = 0; pass < 2; pass++)
                    {
                        string tag = pass == 0 ? "before" : "after";
                        if (pass == 1) StyleLook.Apply();
                        foreach (var v in views)
                        {
                            var p = new Vector3(v.from.x, GroundAt(v.from.x, v.from.y) + v.eye, v.from.y);
                            var q = new Vector3(v.to.x, GroundAt(v.to.x, v.to.y) + Mathf.Min(v.eye * 0.6f, 3f), v.to.y);
                            cam.transform.SetPositionAndRotation(p, Quaternion.LookRotation(q - p));
                            render(cam, Path.Combine(dir, $"style-{name.ToLowerInvariant()}-{v.name}-{tag}.png"));
                        }
                        StyleLook.Restore();
                    }
                }
            }
            finally
            {
                StyleLook.Restore();
                restore.Invoke(null, null);
                foreach (var t in grown) if (t != null) World.WorldGrass.Clear(t);
            }
        }

        static float GroundAt(float x, float z)
        {
            if (Physics.Raycast(new Vector3(x, 2000f, z), Vector3.down, out RaycastHit hit, 4000f, ~0, QueryTriggerInteraction.Ignore))
            {
                // a roof or a tree crown is not the ground: prefer the terrain under the point when there is one
                foreach (var t in Terrain.activeTerrains)
                {
                    if (t == null || t.terrainData == null) continue;
                    Vector3 o = t.transform.position, s = t.terrainData.size;
                    if (x >= o.x && x <= o.x + s.x && z >= o.z && z <= o.z + s.z)
                        return t.SampleHeight(new Vector3(x, 0f, z)) + o.y;
                }
                return hit.point.y;
            }
            foreach (var t in Terrain.activeTerrains)
            {
                if (t == null || t.terrainData == null) continue;
                Vector3 o = t.transform.position, s = t.terrainData.size;
                if (x >= o.x && x <= o.x + s.x && z >= o.z && z <= o.z + s.z)
                    return t.SampleHeight(new Vector3(x, 0f, z)) + o.y;
            }
            return 0f;
        }
    }

    /// <summary>Import settings for the cleaner, richer scenery textures (B441): same rules as the ranch art they
    /// stand in for, capped at 1024.</summary>
    public class StyleImportRules : AssetPostprocessor
    {
        void OnPreprocessTexture()
        {
            if (!assetPath.StartsWith("Assets/Style/")) return;
            var ti = (TextureImporter)assetImporter;
            ti.mipmapEnabled = true;
            ti.maxTextureSize = 1024;
            ti.anisoLevel = 4;
            ti.wrapMode = TextureWrapMode.Repeat;
        }
    }
}
