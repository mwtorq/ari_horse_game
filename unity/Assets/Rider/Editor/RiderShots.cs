using System;
using System.IO;
using Ranch;
using UnityEngine;

namespace Rider.EditorTools
{
    /// <summary>
    /// CI stills for the seasons (B78), written next to the ranch screenshot: season-&lt;view&gt;-spring.png (the
    /// game as it was, spring is the untinted look), then -summer, -fall and -winter from the same camera.
    /// Every tint is put back before the build is made. Also clothes-&lt;rider&gt;-&lt;look&gt;.png: the riders in the
    /// yard in their creator default (the "before") and in Ray's Clothing looks (B273).
    /// </summary>
    public static class RiderShots
    {
        static readonly (string name, string shirt, string pants, string shoes)[] Looks =
        {
            ("before", "redPlaid", "westernJeans", "longWesternBoots"),
            ("navy-show", "navyShowCoat", "whiteBreeches", "blackTallBoots"),
            ("dressage", "blackShowCoat", "whiteBreeches", "blackTallBoots"),
            ("flannel", "greenFlannel", "blackJeans", "longWesternBoots"),
            ("western-show", "westernShowShirt", "blackJeans", "longWesternBoots"),
            ("sweater", "creamSweater", "grayBreeches", "shortEnglishBoots"),
            // Nora's Clothing, city (B432): color versions.
            ("city-show", "burgundyShowCoat", "tanBreeches", "brownShowBoots"),
            ("city-royal", "royalShowCoat", "beigeBreeches", "blackTallBoots"),
            ("city-western", "turquoiseWestern", "blackBreeches", "blackTallBoots"),
            ("city-sweater", "charcoalSweater", "indigoJeans", "brownBoots"),
            ("city-blazer", "camelBlazer", "lightJeans", "tanBoots"),
            ("city-tee", "coralTee", "grayJeans", "shortEnglishBoots"),
        };

        static void ClothesShots(string dir, Action<Camera, string> render)
        {
            var cam = Camera.main;
            if (cam == null) return;
            var keepPos = cam.transform.position;
            var keepRot = cam.transform.rotation;
            Vector3 fwd = keepRot * Vector3.forward;
            fwd.y = 0f;
            fwd = fwd.sqrMagnitude > 0.01f ? fwd.normalized : Vector3.forward;
            // Stand the figure 3.2 m ahead of the camera, on the ground, facing it.
            Vector3 spot = keepPos + fwd * 3.2f;
            if (Physics.Raycast(spot + Vector3.up * 30f, Vector3.down, out RaycastHit hit, 80f, ~0, QueryTriggerInteraction.Ignore)) spot = hit.point;
            foreach (var model in new[] { "Rider_F", "Rider_M" })
            {
                var prefab = UnityEditor.AssetDatabase.LoadAssetAtPath<GameObject>($"Assets/People/Prefabs/{model}.prefab");
                if (prefab == null) { Debug.LogWarning("[Rider] no prefab " + model); continue; }
                var go = UnityEngine.Object.Instantiate(prefab);
                try
                {
                    go.transform.position = spot;
                    go.transform.rotation = Quaternion.LookRotation(-fwd, Vector3.up) * Quaternion.Euler(0f, -25f, 0f);
                    var app = go.GetComponent<People.RiderAppearance>();
                    if (app == null) continue;
                    if (model == "Rider_F") app.Set("hair", "bun");
                    var animator = go.GetComponent<Animator>();
                    if (animator != null) { animator.Rebind(); animator.Update(0f); }
                    Vector3 chest = spot + Vector3.up * 1.0f;
                    cam.transform.position = chest + fwd * -2.6f + Vector3.up * 0.15f;
                    cam.transform.LookAt(chest);
                    foreach (var l in Looks)
                    {
                        app.Set("shirt", l.shirt);
                        app.Set("pants", l.pants);
                        app.Set("shoes", l.shoes);
                        Rider.TallBoots.Fit(go);
                        render(cam, Path.Combine(dir, $"clothes-{(model == "Rider_F" ? "girl" : "boy")}-{l.name}.png"));
                    }
                    // The pickaxe swing at a gem vein (B1455): raised over the shoulder and on the rock, seen side on.
                    if (model == "Rider_F")
                    {
                        var swing = go.AddComponent<Economy.PickSwing>();
                        Vector3 side = Vector3.Cross(Vector3.up, fwd).normalized;
                        Vector3 rock = spot + side * 1.0f + Vector3.up * 0.25f;
                        foreach (var (pname, t) in new[] { ("raised", 0.4675f), ("strike", 0.6375f), ("hold", 2f) })
                        {
                            if (animator != null) { animator.Rebind(); animator.Update(0f); }
                            swing.PoseForStill(rock, t);
                            cam.transform.position = chest + fwd * -3.0f + Vector3.up * 0.25f;
                            cam.transform.LookAt(chest + Vector3.up * 0.1f);
                            // Stills render several times in one editor frame, and skinning is worked out once a frame,
                            // so the body would keep its first pose: bake the posed body into plain meshes for this still.
                            var baked = new System.Collections.Generic.List<GameObject>();
                            var skins = go.GetComponentsInChildren<SkinnedMeshRenderer>();
                            foreach (var smr in skins)
                            {
                                if (!smr.enabled || !smr.gameObject.activeInHierarchy) continue;
                                var m = new Mesh();
                                smr.BakeMesh(m);
                                var b = new GameObject("BakedPose");
                                b.transform.SetParent(smr.transform, false);
                                b.AddComponent<MeshFilter>().sharedMesh = m;
                                b.AddComponent<MeshRenderer>().sharedMaterials = smr.sharedMaterials;
                                smr.enabled = false;
                                baked.Add(b);
                            }
                            render(cam, Path.Combine(dir, $"pick-swing-girl-{pname}.png"));
                            foreach (var b in baked)
                            {
                                b.transform.parent.GetComponent<SkinnedMeshRenderer>().enabled = true;
                                UnityEngine.Object.DestroyImmediate(b.GetComponent<MeshFilter>().sharedMesh);
                                UnityEngine.Object.DestroyImmediate(b);
                            }
                        }
                        swing.PutAway();
                        UnityEngine.Object.DestroyImmediate(swing);
                        go.transform.rotation = Quaternion.LookRotation(-fwd, Vector3.up) * Quaternion.Euler(0f, -25f, 0f);
                        if (animator != null) { animator.Rebind(); animator.Update(0f); }
                    }
                    // Helmets and hats (B433), close on the head and shoulders; the girl's bun is let down.
                    Vector3 headAt = spot + Vector3.up * (model == "Rider_F" ? 1.62f : 1.72f);
                    foreach (var (hname, hat, shirt) in new[] { ("helmet", "navyHelmet", "navyShowCoat"), ("western", "tanWesternHat", "westernShowShirt"),
                                                                 ("helmet-white", "whiteHelmet", "blackShowCoat"), ("western-black", "blackWesternHat", "turquoiseWestern") })
                    {
                        var it = Rider.Wardrobe.Find(hat);
                        app.Set("shirt", shirt);
                        Rider.Headwear.Put(go, it.icon, it.color, Rider.Wardrobe.Trim(it), it.icon == "helmet" ? 0.3f : 0.12f);
                        foreach (var side in new[] { ("front", 0f), ("side", 70f) })
                        {
                            Vector3 dir2 = Quaternion.Euler(0f, side.Item2, 0f) * fwd;
                            cam.transform.position = headAt - dir2 * 1.1f + Vector3.up * 0.08f;
                            cam.transform.LookAt(headAt - Vector3.up * 0.06f);
                            render(cam, Path.Combine(dir, $"hat-{(model == "Rider_F" ? "girl" : "boy")}-{hname}-{side.Item1}.png"));
                        }
                    }
                    Rider.Headwear.Put(go, null, Color.white, Color.white, 0f);
                }
                finally { UnityEngine.Object.DestroyImmediate(go); }
            }
            cam.transform.SetPositionAndRotation(keepPos, keepRot);
        }

        public static void Shots(string dir, Action<Camera, string> render)
        {
            try { ClothesShots(dir, render); }
            catch (Exception e) { Debug.LogWarning("[Rider] clothes shots failed: " + e); }
            var cam = Camera.main;
            if (cam == null) return;
            var keepPos = cam.transform.position;
            var keepRot = cam.transform.rotation;
            var player = UnityEngine.Object.FindFirstObjectByType<RanchPlayer>();
            FootingProbe.Run(player);                     // B1220-B1222: logs only
            Vector3 at = player != null ? player.transform.position : keepPos;
            Vector3 fwd = player != null ? player.transform.forward : keepRot * Vector3.forward;
            fwd.y = 0f;
            fwd = fwd.sqrMagnitude > 0.01f ? fwd.normalized : Vector3.forward;
            var views = new (string name, Vector3 pos, Vector3 look)[]
            {
                ("yard", keepPos, keepPos + keepRot * Vector3.forward * 20f),
                ("overlook", at - fwd * 28f + Vector3.up * 16f, at + fwd * 40f),
            };
            // A close view of the horse nearest the player, so winter breath (B439) and the coat in each season's
            // light show in a still: from 4 m off its near side, at head height.
            RanchHorse near = null; float best = float.MaxValue;
            GameObject blanket = null;
            foreach (var h in UnityEngine.Object.FindObjectsByType<RanchHorse>(FindObjectsSortMode.None))
            {
                float d = (h.transform.position - at).sqrMagnitude;
                if (d < best) { best = d; near = h; }
            }
            if (near != null)
            {
                Debug.Log($"[Rider] season horse still: {near.name}, {QualitySettings.skinWeights} a point");
                Vector3 hp = near.transform.position, side = near.transform.right;
                Vector3 head = hp + near.transform.forward * 1.1f + Vector3.up * 1.6f;
                Array.Resize(ref views, views.Length + 1);
                views[views.Length - 1] = ("horse", hp + side * 4.6f + near.transform.forward * 1.5f + Vector3.up * 1.7f, head + Vector3.down * 0.4f);   // its hooves in the picture too
                // The game lays the woven blanket under a Western saddle (BarnChores.Wear); the saved scene has it put away.
                foreach (var t in near.GetComponentsInChildren<Transform>(true)) if (t.name == "Tack_Blanket" && !t.gameObject.activeSelf) blanket = t.gameObject;
                if (blanket != null) blanket.SetActive(true);
            }
            var fog = RenderSettings.fogColor;
            var skyA = RenderSettings.ambientSkyColor;
            var eqA = RenderSettings.ambientEquatorColor;
            var gndA = RenderSettings.ambientGroundColor;
            var ambMode = RenderSettings.ambientMode;
            var ambProbe = RenderSettings.ambientProbe;
            var sun = RenderSettings.sun;
            var (sunPower, sunColor, sunShade) = sun != null ? (sun.intensity, sun.color, sun.shadowStrength) : (0f, Color.white, 0f);
            try
            {
                foreach (Seasons.Season s in Enum.GetValues(typeof(Seasons.Season)))
                {
                    Seasons.Look.Restore();
                    Seasons.Look.Apply(s);                               // spring too: it has its own tints and blossom
                    RenderSettings.fogColor = fog; RenderSettings.ambientSkyColor = skyA;
                    RenderSettings.ambientEquatorColor = eqA; RenderSettings.ambientGroundColor = gndA;
                    Seasons.Sky(s, 1f);                                  // the season's light, as in the game
                    if (sun != null) { sun.intensity = sunPower; sun.color = sunColor; sun.shadowStrength = sunShade; }
                    // winter's stills have snow in the air and spring's a shower, so they have the gray sky that goes with it (B2336)
                    RanchClock.CloudOver(sun, SeasonFall.Gray(s == Seasons.Season.Winter ? 1f : 0f, s == Seasons.Season.Spring ? 0.9f : 0f), 1f);
                    // Edit mode does not rebuild the ambient light from the three colors by itself (the game does, every
                    // frame), so the stills showed every season under the scene's saved fill light. Hand the renderer
                    // a close match of the three-color light directly. (DynamicGI.UpdateEnvironment stalls a batch
                    // build.) The terrain itself takes no fill light in these stills in any season (B754).
                    var sh = new UnityEngine.Rendering.SphericalHarmonicsL2();
                    // The renderer wants light, not screen colors: handed over as they were, the stills through build 3769 had
                    // about half again a phone's fill light (B2310).
                    Color side = RenderSettings.ambientEquatorColor.linear;
                    sh.AddAmbientLight(side);
                    sh.AddDirectionalLight(Vector3.up, RenderSettings.ambientSkyColor.linear - side, 0.5f);
                    sh.AddDirectionalLight(Vector3.down, RenderSettings.ambientGroundColor.linear - side, 0.5f);
                    RenderSettings.ambientMode = UnityEngine.Rendering.AmbientMode.Custom;
                    RenderSettings.ambientProbe = sh;
                    foreach (var v in views)
                    {
                        cam.transform.position = v.pos;
                        cam.transform.LookAt(v.look);
                        SeasonFall.Preview(cam, s);                      // falling snow, leaves or rain around this view
                        SeasonBreath.Preview(cam, s);                    // winter breath from the horses in view
                        var settled = s == Seasons.Season.Winter ? Style.SnowTracks.PoseForStill(UnityEngine.Object.FindObjectsByType<RanchHorse>(FindObjectsSortMode.None), v.pos) : null;
                        render(cam, Path.Combine(dir, $"season-{v.name}-{s.ToString().ToLowerInvariant()}.png"));
                        if (settled != null) UnityEngine.Object.DestroyImmediate(settled);
                    }
                    if (s == Seasons.Season.Summer) NightStill(cam, views[0].pos, views[0].look, dir, render);   // fireflies (B437)
                    if (s == Seasons.Season.Fall)
                    {
                        // a frosty late-fall morning (B437)
                        cam.transform.position = views[0].pos;
                        cam.transform.LookAt(views[0].look);
                        SeasonFall.Preview(null, s);
                        Seasons.Look.Frost(1f);
                        render(cam, Path.Combine(dir, "season-yard-fall-frost.png"));
                        Seasons.Look.Frost(0f);
                    }
                }
            }
            finally
            {
                RenderSettings.fogColor = fog; RenderSettings.ambientSkyColor = skyA;
                RenderSettings.ambientEquatorColor = eqA; RenderSettings.ambientGroundColor = gndA;
                Seasons.Sky(Seasons.Season.Spring, 0f);                  // snow exposure off again
                RenderSettings.ambientMode = ambMode; RenderSettings.ambientProbe = ambProbe;
                if (sun != null) { sun.intensity = sunPower; sun.color = sunColor; sun.shadowStrength = sunShade; }
                RanchClock.CloudOver(null, 0f, 1f);
                SeasonFall.Preview(null, Seasons.Season.Spring);
                SeasonBreath.Preview(null, Seasons.Season.Spring);
                SeasonFireflies.Preview(null, false);
                if (blanket != null) blanket.SetActive(false);
                Seasons.Look.Restore();
                cam.transform.SetPositionAndRotation(keepPos, keepRot);
            }
        }
    
        /// <summary>A summer night in the yard with the fireflies out: the sun all but off, a dark night sky and a dim
        /// blue fill light, all put back afterward.</summary>
        static void NightStill(Camera cam, Vector3 pos, Vector3 look, string dir, Action<Camera, string> render)
        {
            var lights = UnityEngine.Object.FindObjectsByType<Light>(FindObjectsSortMode.None);
            var keep = new (float power, Color color, Quaternion turn)[lights.Length];
            Material night = null;
            var sky = RenderSettings.skybox; var fog = RenderSettings.fogColor; var probe = RenderSettings.ambientProbe;
            var clear = cam.clearFlags; var back = cam.backgroundColor;
            try
            {
                for (int i = 0; i < lights.Length; i++)
                {
                    keep[i] = (lights[i].intensity, lights[i].color, lights[i].transform.rotation);
                    if (lights[i].type != LightType.Directional) continue;
                    // the moon and the night the day clock makes (Ranch.RanchClock.Apply, B2300)
                    lights[i].intensity = 0.19f;
                    lights[i].color = new Color(0.62f, 0.72f, 1f);
                    lights[i].transform.rotation = Quaternion.LookRotation(-new Vector3(0.45f, 0.75f, 0.35f));
                }
                if (sky != null && sky.HasProperty("_Night"))
                {
                    night = new Material(sky);
                    night.SetFloat("_Night", 1f);
                    night.SetFloat("_Exposure", 0.035f * sky.GetFloat("_Exposure"));
                }
                RenderSettings.skybox = night;
                cam.clearFlags = night != null ? CameraClearFlags.Skybox : CameraClearFlags.SolidColor;
                cam.backgroundColor = new Color(0.035f, 0.05f, 0.1f);
                RenderSettings.fogColor = new Color(0.108f, 0.128f, 0.175f);
                var sh = new UnityEngine.Rendering.SphericalHarmonicsL2();
                sh.AddAmbientLight(new Color(0.085f, 0.108f, 0.165f).linear);
                RenderSettings.ambientProbe = sh;
                cam.transform.position = pos;
                cam.transform.LookAt(look);
                SeasonFall.Preview(null, Seasons.Season.Summer);
                SeasonFireflies.Preview(cam, true);
                render(cam, Path.Combine(dir, "season-yard-summer-night.png"));
            }
            finally
            {
                SeasonFireflies.Preview(null, false);
                for (int i = 0; i < lights.Length; i++) if (lights[i] != null) { (lights[i].intensity, lights[i].color) = (keep[i].power, keep[i].color); lights[i].transform.rotation = keep[i].turn; }
                RenderSettings.skybox = sky; RenderSettings.fogColor = fog; RenderSettings.ambientProbe = probe;
                if (night != null) UnityEngine.Object.DestroyImmediate(night);
                cam.clearFlags = clear; cam.backgroundColor = back;
            }
        }
}
}
