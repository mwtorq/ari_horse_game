using System;
using System.IO;
using System.Collections.Generic;
using Ranch;
using UnityEditor;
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
            Vector3 at = player != null ? player.transform.position : keepPos;
            Vector3 fwd = player != null ? player.transform.forward : keepRot * Vector3.forward;
            fwd.y = 0f;
            fwd = fwd.sqrMagnitude > 0.01f ? fwd.normalized : Vector3.forward;
            var views = new (string name, Vector3 pos, Vector3 look)[]
            {
                ("yard", keepPos, keepPos + keepRot * Vector3.forward * 20f),
                ("overlook", at - fwd * 28f + Vector3.up * 16f, at + fwd * 40f),
            };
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
                    if (s != Seasons.Season.Spring) Seasons.Look.Apply(s);
                    RenderSettings.fogColor = fog; RenderSettings.ambientSkyColor = skyA;
                    RenderSettings.ambientEquatorColor = eqA; RenderSettings.ambientGroundColor = gndA;
                    Seasons.Sky(s, 1f);                                  // the season's light, as in the game
                    // Edit mode does not rebuild the ambient light from the three colors by itself (the game does, every
                    // frame), so the stills showed every season under the scene's saved fill light. Hand the renderer
                    // the same three-color light directly. (DynamicGI.UpdateEnvironment stalls a batch build.)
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
                        SeasonFall.Preview(cam, s);                      // falling snow or leaves around this view
                        render(cam, Path.Combine(dir, $"season-{v.name}-{s.ToString().ToLowerInvariant()}.png"));
                        if (v.name == "overlook" && s == Seasons.Season.Winter)
                        {
                            // B754 test: which ground draws the gray far hill? Drawn once with no terrain at all, and
                            // once with only the ranch terrain drawn (world tiles hidden). Logs each terrain and its layers.
                            var ts = Terrain.activeTerrains;
                            foreach (var t in ts)
                            {
                                var names = new System.Text.StringBuilder();
                                if (t.terrainData != null) foreach (var l in t.terrainData.terrainLayers) names.Append(l != null ? l.name + "(" + (l.diffuseTexture != null ? l.diffuseTexture.name : "-") + ") " : "- ");
                                Debug.Log($"[Seasons] terrain {t.name} at {t.transform.position} size {(t.terrainData != null ? t.terrainData.size : Vector3.zero)} basemap {t.basemapDistance}: {names}");
                            }
                            // With the sun off the terrain drew black while trees and grass kept their fill light, so the
                            // ground shader's ambient occlusion is the suspect: a layer made in script may carry a mask
                            // remap of 0..0, which the shader reads as "fully occluded". Log it, set it to 0..1, draw again.
                            var seenL = new HashSet<TerrainLayer>();
                            var keepL = new List<(TerrainLayer l, Vector4 min, Vector4 max)>();
                            foreach (var t in ts)
                            {
                                if (t.terrainData == null) continue;
                                foreach (var l in t.terrainData.terrainLayers)
                                {
                                    if (l == null || !seenL.Add(l)) continue;
                                    Debug.Log($"[Seasons] layer {l.name}: mask remap {l.maskMapRemapMin} .. {l.maskMapRemapMax}, metallic {l.metallic}, smoothness {l.smoothness}, mask {(l.maskMapTexture != null ? l.maskMapTexture.name : "-")}");
                                    keepL.Add((l, l.maskMapRemapMin, l.maskMapRemapMax));
                                    l.maskMapRemapMin = Vector4.zero;
                                    l.maskMapRemapMax = Vector4.one;
                                }
                            }
                            render(cam, Path.Combine(dir, "season-overlook-winter-maskfix.png"));
                            var suns = new List<(Light l, float i)>();
                            foreach (var l in UnityEngine.Object.FindObjectsByType<Light>(FindObjectsSortMode.None))
                                if (l.type == LightType.Directional && l.enabled) { suns.Add((l, l.intensity)); l.intensity = 0f; }
                            render(cam, Path.Combine(dir, "season-overlook-winter-maskfix-nosun.png"));
                            foreach (var (l, i) in suns) l.intensity = i;
                            foreach (var (l, min, max) in keepL) { l.maskMapRemapMin = min; l.maskMapRemapMax = max; }
                        }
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
                Seasons.Look.Restore();
                cam.transform.SetPositionAndRotation(keepPos, keepRot);
            }
        }
    }
}
