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

        const float SwimX = -1750f, SwimZ = 1943f, SwimToX = -1660f, SwimToZ = 1965f;     // 80 m off the Beach, facing it

        /// <summary>Swimming on foot as the player sees it (B1531): the water just under the eyes off the Beach, without
        /// the arms (before), then at four points of the crawl and holding still.</summary>
        static void SwimShots(string dir, Action<Camera, string> render)
        {
            if (!Ranch.EditorTools.ShotFilter.Want("swim-crawl")) return;
            var cam = Camera.main;
            var prefab = UnityEditor.AssetDatabase.LoadAssetAtPath<GameObject>("Assets/People/Prefabs/Rider_F.prefab");
            if (cam == null || prefab == null) { Debug.LogWarning("[Rider] no swim stills: camera or rider missing"); return; }
            var keepPos = cam.transform.position;
            var keepRot = cam.transform.rotation;
            float keepFov = cam.fieldOfView;
            Vector3 eye = new Vector3(SwimX, 0.22f, SwimZ), fwd = new Vector3(SwimToX - SwimX, 0f, SwimToZ - SwimZ).normalized;
            Debug.Log($"[Rider] swim stills over {World.WorldSea.DepthAt(eye):F1} m of water");
            cam.transform.SetPositionAndRotation(eye, Quaternion.LookRotation(fwd) * Quaternion.Euler(6f, 0f, 0f));
            render(cam, Path.Combine(dir, "swim-crawl-before.png"));
            foreach (var (name, at, moving) in new[] { ("crawl-1", 0.22f, 1f), ("crawl-2", 0.32f, 1f), ("crawl-3", 0.42f, 1f), ("crawl-4", 0.8f, 1f), ("still", 0.2f, 0f) })
            {
                var go = UnityEngine.Object.Instantiate(prefab);
                var baked = new System.Collections.Generic.List<GameObject>();
                try
                {
                    var animator = go.GetComponent<Animator>();
                    if (animator != null) { animator.Rebind(); animator.Update(0f); animator.enabled = false; }
                    go.AddComponent<SwimStroke>().PoseForStill(go.transform, eye, fwd, at, moving);
                    // Skinning doesn't run between stills: bake the posed body into plain meshes, as for the pickaxe.
                    foreach (var smr in go.GetComponentsInChildren<SkinnedMeshRenderer>())
                    {
                        if (!smr.enabled) continue;
                        var m = new Mesh();
                        smr.BakeMesh(m);
                        var b = new GameObject("BakedPose");
                        b.transform.SetParent(smr.transform, false);
                        b.AddComponent<MeshFilter>().sharedMesh = m;
                        b.AddComponent<MeshRenderer>().sharedMaterials = smr.sharedMaterials;
                        smr.enabled = false;
                        baked.Add(b);
                    }
                    render(cam, Path.Combine(dir, $"swim-{name}.png"));
                }
                finally
                {
                    foreach (var b in baked) UnityEngine.Object.DestroyImmediate(b.GetComponent<MeshFilter>().sharedMesh);
                    UnityEngine.Object.DestroyImmediate(go);
                }
            }
            cam.fieldOfView = keepFov;
            cam.transform.SetPositionAndRotation(keepPos, keepRot);
        }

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
            try { SwimShots(dir, render); }
            catch (Exception e) { Debug.LogWarning("[Rider] swim shots failed: " + e); }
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
            foreach (var h in UnityEngine.Object.FindObjectsByType<RanchHorse>(FindObjectsSortMode.None))
            {
                float d = (h.transform.position - at).sqrMagnitude;
                if (d < best) { best = d; near = h; }
            }
            if (near != null)
            {
                Vector3 hp = near.transform.position, side = near.transform.right;
                Vector3 head = hp + near.transform.forward * 1.1f + Vector3.up * 1.6f;
                Array.Resize(ref views, views.Length + 1);
                views[views.Length - 1] = ("horse", hp + side * 4f + near.transform.forward * 1.5f + Vector3.up * 1.7f, head);
            }
            var fog = RenderSettings.fogColor;
            var skyA = RenderSettings.ambientSkyColor;
            var eqA = RenderSettings.ambientEquatorColor;
            var gndA = RenderSettings.ambientGroundColor;
            var ambMode = RenderSettings.ambientMode;
            var ambProbe = RenderSettings.ambientProbe;
            try
            {
                foreach (Seasons.Season s in Enum.GetValues(typeof(Seasons.Season)))
                {
                    Seasons.Look.Restore();
                    Seasons.Look.Apply(s);                               // spring too: it has its own tints and blossom
                    RenderSettings.fogColor = fog; RenderSettings.ambientSkyColor = skyA;
                    RenderSettings.ambientEquatorColor = eqA; RenderSettings.ambientGroundColor = gndA;
                    Seasons.Sky(s, 1f);                                  // the season's light, as in the game
                    // Edit mode does not rebuild the ambient light from the three colors by itself (the game does, every
                    // frame), so the stills showed every season under the scene's saved fill light. Hand the renderer
                    // a close match of the three-color light directly. (DynamicGI.UpdateEnvironment stalls a batch
                    // build.) The terrain itself takes no fill light in these stills in any season (B754).
                    var sh = new UnityEngine.Rendering.SphericalHarmonicsL2();
                    sh.AddAmbientLight(RenderSettings.ambientEquatorColor);
                    sh.AddDirectionalLight(Vector3.up, RenderSettings.ambientSkyColor - RenderSettings.ambientEquatorColor, 0.5f);
                    sh.AddDirectionalLight(Vector3.down, RenderSettings.ambientGroundColor - RenderSettings.ambientEquatorColor, 0.5f);
                    RenderSettings.ambientMode = UnityEngine.Rendering.AmbientMode.Custom;
                    RenderSettings.ambientProbe = sh;
                    foreach (var v in views)
                    {
                        cam.transform.position = v.pos;
                        cam.transform.LookAt(v.look);
                        SeasonFall.Preview(cam, s);                      // falling snow, leaves or rain around this view
                        SeasonBreath.Preview(cam, s);                    // winter breath from the horses in view
                        render(cam, Path.Combine(dir, $"season-{v.name}-{s.ToString().ToLowerInvariant()}.png"));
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
                SeasonFall.Preview(null, Seasons.Season.Spring);
                SeasonBreath.Preview(null, Seasons.Season.Spring);
                SeasonFireflies.Preview(null, false);
                Seasons.Look.Restore();
                cam.transform.SetPositionAndRotation(keepPos, keepRot);
            }
        }
    
        /// <summary>A summer night in the yard with the fireflies out: the sun all but off, a dark night sky and a dim
        /// blue fill light, all put back afterward.</summary>
        static void NightStill(Camera cam, Vector3 pos, Vector3 look, string dir, Action<Camera, string> render)
        {
            var lights = UnityEngine.Object.FindObjectsByType<Light>(FindObjectsSortMode.None);
            var keep = new float[lights.Length];
            var sky = RenderSettings.skybox; var fog = RenderSettings.fogColor; var probe = RenderSettings.ambientProbe;
            var clear = cam.clearFlags; var back = cam.backgroundColor;
            try
            {
                for (int i = 0; i < lights.Length; i++)
                {
                    keep[i] = lights[i].intensity;
                    if (lights[i].type == LightType.Directional) lights[i].intensity *= 0.04f;
                }
                RenderSettings.skybox = null;
                cam.clearFlags = CameraClearFlags.SolidColor;
                cam.backgroundColor = new Color(0.035f, 0.05f, 0.1f);
                RenderSettings.fogColor = new Color(0.04f, 0.055f, 0.1f);
                var sh = new UnityEngine.Rendering.SphericalHarmonicsL2();
                sh.AddAmbientLight(new Color(0.06f, 0.08f, 0.14f));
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
                for (int i = 0; i < lights.Length; i++) if (lights[i] != null) lights[i].intensity = keep[i];
                RenderSettings.skybox = sky; RenderSettings.fogColor = fog; RenderSettings.ambientProbe = probe;
                cam.clearFlags = clear; cam.backgroundColor = back;
            }
        }
}
}
