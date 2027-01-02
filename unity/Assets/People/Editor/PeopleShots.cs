using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEditor.Animations;
using UnityEditor.SceneManagement;
using UnityEngine;

namespace People.EditorTools
{
    /// <summary>
    /// CI stills of people in motion. Editor screenshots never run the Animator, so every other shot shows the bind
    /// pose. This poses a few people with a PlayableGraph at set times of their Walk, Talk and Idle clips, in an
    /// empty scene with a flat ground at y = 0, renders a side view of each walk moment plus a talk and a face
    /// close-up, and logs how far the feet go below or above the ground. Called from RanchBuild by reflection:
    ///   People.EditorTools.PeopleShots.Shots(dir, (cam, path) => Render(cam, path, w, h))
    /// Files: people-&lt;name&gt;-walk-0..3.png, -talk.png, -face.png. The scene that was open is opened again.
    /// </summary>
    public static class PeopleShots
    {
        static readonly string[] Who = { "Townsfolk_Rosa", "Townsfolk_Frank", "Background_Female_Adult_04", "Background_Male_Child_01" };

        public static void Shots(string dir, Action<Camera, string> render)
        {
            PeopleBuilder.EnsureBuilt();
            Directory.CreateDirectory(dir);
            string before = EditorSceneManager.GetActiveScene().path;
            try { Sidewalks(dir, render); } catch (Exception e) { Debug.LogWarning("[People] sidewalk stills failed: " + e.Message); }
            EditorSceneManager.NewScene(NewSceneSetup.EmptyScene, NewSceneMode.Single);
            try { ShotsInScene(dir, render); }
            finally { if (!string.IsNullOrEmpty(before)) EditorSceneManager.OpenScene(before, OpenSceneMode.Single); }
        }

        static void ShotsInScene(string dir, Action<Camera, string> render)
        {
            var sun = new GameObject("Sun").AddComponent<Light>();
            sun.type = LightType.Directional;
            sun.intensity = 1.2f;
            sun.transform.rotation = Quaternion.Euler(40f, 150f, 0f);
            RenderSettings.ambientMode = UnityEngine.Rendering.AmbientMode.Flat;
            RenderSettings.ambientLight = new Color(0.55f, 0.57f, 0.6f);
            var ground = GameObject.CreatePrimitive(PrimitiveType.Plane);
            ground.transform.localScale = new Vector3(4f, 1f, 4f);
            var grid = GroundMaterial();
            if (grid != null) ground.GetComponent<Renderer>().sharedMaterial = grid;
            var cam = new GameObject("PeopleCam").AddComponent<Camera>();
            cam.clearFlags = CameraClearFlags.SolidColor;
            cam.backgroundColor = new Color(0.62f, 0.68f, 0.74f);
            cam.fieldOfView = 32f;
            cam.nearClipPlane = 0.05f;

            foreach (var name in Who)
            {
                var prefab = AssetDatabase.LoadAssetAtPath<GameObject>($"{PeopleBuilder.PrefabDir}/{name}.prefab");
                if (prefab == null) { Debug.LogWarning("[People] shots: no prefab " + name); continue; }
                var go = (GameObject)PrefabUtility.InstantiatePrefab(prefab);
                go.transform.SetPositionAndRotation(Vector3.zero, Quaternion.identity);
                foreach (var mb in go.GetComponentsInChildren<MonoBehaviour>()) mb.enabled = false;   // no wander, no look-at
                var anim = go.GetComponent<Animator>();
                var ctl = anim.runtimeAnimatorController as AnimatorController;
                if (ctl == null) { Debug.LogWarning("[People] shots: no controller on " + name); UnityEngine.Object.DestroyImmediate(go); continue; }
                var states = ctl.layers[0].stateMachine.states.Select(x => x.state.name).ToHashSet();
                var pw = go.GetComponent<People.PersonWander>();
                float calmW = pw != null ? pw.calmArms : 0f;
                string tag = name.ToLowerInvariant();
                anim.applyRootMotion = false;
                anim.cullingMode = AnimatorCullingMode.AlwaysAnimate;
                try
                {
                    foreach (var w in new[] { "Walk", "Walk2", "Walk3" })
                    {
                        if (!states.Contains(w)) continue;
                        for (int i = 0; i < 4; i++)
                        {
                            Pose(anim, w, i / 4f, 0f);
                            Side(cam, anim);
                            Shoot(anim, cam, render, Path.Combine(dir, $"people-{tag}-{w.ToLowerInvariant()}-{i}.png"), true);
                        }
                        for (int i = 0; i < 4; i++)     // and from ahead, where a foot or shin that is turned shows (B1641)
                        {
                            Pose(anim, w, i / 4f, 0f);
                            Side(cam, anim, front: true);
                            Shoot(anim, cam, render, Path.Combine(dir, $"people-{tag}-{w.ToLowerInvariant()}-front-{i}.png"), true);
                        }
                        Debug.Log($"[People] {w.ToLowerInvariant()} probe {name}: left foot points {FootTurn(anim, w, true):F0} and right foot {FootTurn(anim, w, false):F0} degrees outward on average");
                        float mmin = float.MaxValue, mmax = float.MinValue;
                        for (int i = 0; i < 24; i++)
                        {
                            Pose(anim, w, i / 24f, 0f);
                            float m = LowestVertex(anim); mmin = Mathf.Min(mmin, m); mmax = Mathf.Max(mmax, m);
                        }
                        Debug.Log($"[People] {w.ToLowerInvariant()} probe {name}: lowest shoe vertex from {mmin:F3} to {mmax:F3} m (0 = on the ground, before the run-time ground lift)");
                    }
                    // Talk gestures without (before) and with (after) the Calm arms layer, 4 moments each, and how far
                    // the hands travel from their mean place over the clip.
                    if (states.Contains("Talk"))
                    {
                        foreach (var (wgt, suf) in new[] { (0f, "-before"), (calmW, "") })
                        using (suf == "-before" ? OldMotions(ctl) : null)
                        {
                            for (int i = 0; i < 4; i++)
                            {
                                Pose(anim, "Talk", 0.1f + i * 0.2f, wgt);
                                Side(cam, anim, front: true);
                                Shoot(anim, cam, render, Path.Combine(dir, $"people-{tag}-talk{suf}-{i}.png"), true);
                            }
                            Debug.Log($"[People] talk probe{suf} {name}: hand travel {HandTravel(anim, "Talk", wgt):F2} m (largest distance of a hand from its mean place), arms layer {wgt:F2}");
                        }
                    }
                    foreach (var st in new[] { "Listen", "Idle2", "Idle3" })
                    {
                        if (!states.Contains(st)) continue;
                        float wgt = st == "Listen" ? calmW : 0f;
                        using (OldMotions(ctl))     // B1436: the same moment as it was before, for the before/after board
                        {
                            Pose(anim, st, 0.4f, wgt);
                            Side(cam, anim, front: true);
                            Shoot(anim, cam, render, Path.Combine(dir, $"people-{tag}-{st.ToLowerInvariant()}-before.png"), true);
                        }
                        Pose(anim, st, 0.4f, wgt);
                        Side(cam, anim, front: true);
                        Shoot(anim, cam, render, Path.Combine(dir, $"people-{tag}-{st.ToLowerInvariant()}.png"), true);
                        Debug.Log($"[People] {st.ToLowerInvariant()} probe {name}: hand travel {HandTravel(anim, st, wgt):F2} m");
                    }
                    if (states.Contains("Idle"))
                    {
                        Pose(anim, "Idle", 0.25f, 0f);
                        Face(cam, anim);
                        Shoot(anim, cam, render, Path.Combine(dir, $"people-{tag}-face.png"), true);
                        // Both hands up close, from the front and a little outside (relaxed hands check, Dec 24).
                        foreach (var (hb, mb, side) in new[] { (HumanBodyBones.LeftHand, HumanBodyBones.LeftMiddleProximal, -1f), (HumanBodyBones.RightHand, HumanBodyBones.RightMiddleProximal, 1f) })
                        {
                            var hand = anim.GetBoneTransform(hb);
                            var mid = anim.GetBoneTransform(mb);
                            if (hand == null || mid == null) continue;
                            var c = (hand.position + mid.position) * 0.5f;
                            cam.transform.position = c + anim.transform.forward * 0.34f + anim.transform.right * (0.16f * side) + Vector3.up * 0.04f;
                            cam.transform.LookAt(c + Vector3.down * 0.02f);
                            Shoot(anim, cam, render, Path.Combine(dir, $"people-{tag}-hand-{(side < 0f ? "left" : "right")}.png"), true);
                        }
                    }
                }
                finally { UnityEngine.Object.DestroyImmediate(go); }
            }
            RiderFaces(dir, cam, render);
            TownsfolkSunlit(dir, cam, render);
            try { MerIdle(dir, cam, render); } catch (Exception e) { Debug.LogWarning("[People] merfolk stills failed: " + e.Message); }
            Lineup(dir, cam, render);
            HoursLog();
            try { ChatProbe(); } catch (Exception e) { Debug.LogWarning("[People] chat probe failed: " + e); }
            try { StrideProbe(); } catch (Exception e) { Debug.LogWarning("[People] stride probe failed: " + e); }
            Debug.Log("[People] motion shots -> " + dir);
        }

        static readonly string[] FaceShapes = { "Face_Sad", "Face_Smile", "Face_Surprise", "Face_BrowsUp", "Face_EyesClosed", "Face_MouthOpen", "Face_Cry" };

        // The riders' expression blend shapes (B305) at full weight, one still each: people-rider_<f|m>-<shape>.png.
        static void RiderFaces(string dir, Camera cam, Action<Camera, string> render)
        {
            foreach (var model in new[] { "Rider_F", "Rider_M" })
            {
                var prefab = AssetDatabase.LoadAssetAtPath<GameObject>($"{PeopleBuilder.PrefabDir}/{model}.prefab");
                if (prefab == null) { Debug.LogWarning("[People] shots: no prefab " + model); continue; }
                var go = (GameObject)PrefabUtility.InstantiatePrefab(prefab);
                go.transform.SetPositionAndRotation(Vector3.zero, Quaternion.identity);
                foreach (var mb in go.GetComponentsInChildren<MonoBehaviour>()) mb.enabled = false;
                var anim = go.GetComponent<Animator>();
                try
                {
                    if (anim != null && anim.isHuman) { anim.Rebind(); anim.Play("Idle", 0, 0.2f); anim.Update(0f); anim.Update(0f); }
                    var smrs = go.GetComponentsInChildren<SkinnedMeshRenderer>();
                    var found = new List<string>();
                    foreach (var shape in new[] { "" }.Concat(FaceShapes))
                    {
                        int on = 0;
                        foreach (var r in smrs)
                        {
                            var m = r.sharedMesh; if (m == null) continue;
                            for (int i = 0; i < m.blendShapeCount; i++)
                            {
                                bool hit = m.GetBlendShapeName(i) == shape;
                                r.SetBlendShapeWeight(i, hit ? 100f : 0f);
                                if (hit) on++;
                            }
                        }
                        if (shape != "") found.Add($"{shape} x{on}");
                        if (anim != null) Face(cam, anim);
                        Shoot(anim, cam, render, Path.Combine(dir, $"people-{model.ToLowerInvariant()}-{(shape == "" ? "neutral" : shape.ToLowerInvariant())}.png"), false);
                    }
                    Debug.Log($"[People] face shapes {model}: {string.Join(", ", found)} (meshes carrying each)");
                    // Sunlit from the side, with shadows (B577: the face must stay clean in sunlight).
                    foreach (var r in smrs) for (int i = 0; i < (r.sharedMesh ? r.sharedMesh.blendShapeCount : 0); i++) r.SetBlendShapeWeight(i, 0f);
                    var sun = UnityEngine.Object.FindObjectsByType<Light>(FindObjectsSortMode.None).FirstOrDefault(l => l.type == LightType.Directional);
                    if (sun != null && anim != null)
                    {
                        var (shadows, rot) = (sun.shadows, sun.transform.rotation);
                        sun.shadows = LightShadows.Soft;
                        sun.transform.rotation = Quaternion.Euler(30f, 235f, 0f);
                        Face(cam, anim);
                        Shoot(anim, cam, render, Path.Combine(dir, $"people-{model.ToLowerInvariant()}-sunlit.png"), false);
                        // The left hand up close (hands pass, Dec 23): back of the hand and the fingertips.
                        var hand = anim.GetBoneTransform(HumanBodyBones.LeftHand);
                        var mid = anim.GetBoneTransform(HumanBodyBones.LeftMiddleProximal);
                        if (hand != null && mid != null)
                        {
                            var c = (hand.position + mid.position) * 0.5f;
                            cam.transform.position = c + anim.transform.forward * 0.32f - anim.transform.right * 0.12f + Vector3.up * 0.06f;
                            cam.transform.LookAt(c + Vector3.down * 0.03f);
                            Shoot(anim, cam, render, Path.Combine(dir, $"people-{model.ToLowerInvariant()}-hand.png"), false);
                        }
                        var urp = UnityEngine.Rendering.GraphicsSettings.currentRenderPipeline as UnityEngine.Rendering.Universal.UniversalRenderPipelineAsset;
                        if (urp != null) Debug.Log($"[People] sunlit {model}: pipeline shadow bias depth {urp.shadowDepthBias} normal {urp.shadowNormalBias}, distance {urp.shadowDistance}, cascades {urp.shadowCascadeCount}, res {urp.mainLightShadowmapResolution}");
                        sun.shadows = shadows; sun.transform.rotation = rot;
                    }
                }
                finally { UnityEngine.Object.DestroyImmediate(go); }
            }
        }

        // Named townsfolk faces in side sunlight with soft shadows (B644): people-townsfolk_<name>-sunlit.png.
        // Each merperson hovering in the Idle clip, whole body, front on: people-mer_<name>-idle.png.
        // In the light of their own sea city (B2050): under the studio's white lamps, which no player ever sees them in, the
        // skins that are right under water come out orange.
        static void MerIdle(string dir, Camera cam, Action<Camera, string> render)
        {
            var sun = UnityEngine.Object.FindObjectsByType<Light>(FindObjectsSortMode.None).FirstOrDefault(l => l.type == LightType.Directional);
            var (ambMode, ambSky, ambEq, ambGround) = (RenderSettings.ambientMode, RenderSettings.ambientSkyColor, RenderSettings.ambientEquatorColor, RenderSettings.ambientGroundColor);
            var (flags, back) = (cam.clearFlags, cam.backgroundColor);
            var (color, intensity) = sun != null ? (sun.color, sun.intensity) : (Color.white, 1f);
            // They hover over their own rippled sand, going blue with distance, and not over the studio's test squares (build 3766).
            var (fog, fogMode, fogColor, fogDensity) = (RenderSettings.fog, RenderSettings.fogMode, RenderSettings.fogColor, RenderSettings.fogDensity);
            var floor = GameObject.Find("Plane") is GameObject plane ? plane.GetComponent<Renderer>() : null;
            var squares = floor != null ? floor.sharedMaterial : null;
            var floorSize = floor != null ? floor.transform.localScale : Vector3.one;
            var sand = AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/World/Art/Textures/world_seabed_diff.png");
            try
            {
                if (squares != null && sand != null)
                {
                    var bed = new Material(squares);
                    bed.SetTexture("_BaseMap", sand);
                    bed.SetTextureScale("_BaseMap", new Vector2(20f, 20f));
                    floor.transform.localScale = floorSize * 4f;     // out to where the haze has hidden it: its near edge stood as a hard line (build 3770)
                    bed.SetFloat("_Smoothness", 0.05f);
                    floor.sharedMaterial = bed;
                }
                RenderSettings.fog = true; RenderSettings.fogMode = FogMode.ExponentialSquared;
                RenderSettings.fogColor = new Color(0.05f, 0.30f, 0.40f); RenderSettings.fogDensity = 0.045f;
                RenderSettings.ambientMode = UnityEngine.Rendering.AmbientMode.Trilight;
                World.WorldSea.WaterLight(1f, sun);
                if (sun != null) sun.intensity = 0.75f;
                cam.clearFlags = CameraClearFlags.SolidColor;
                cam.backgroundColor = new Color(0.05f, 0.30f, 0.40f);
                MerIdleShots(dir, cam, render);
            }
            finally
            {
                RenderSettings.ambientMode = ambMode; RenderSettings.ambientSkyColor = ambSky;
                RenderSettings.ambientEquatorColor = ambEq; RenderSettings.ambientGroundColor = ambGround;
                (cam.clearFlags, cam.backgroundColor) = (flags, back);
                (RenderSettings.fog, RenderSettings.fogMode, RenderSettings.fogColor, RenderSettings.fogDensity) = (fog, fogMode, fogColor, fogDensity);
                if (floor != null) { floor.sharedMaterial = squares; floor.transform.localScale = floorSize; }
                if (sun != null) (sun.color, sun.intensity) = (color, intensity);
            }
        }

        static void MerIdleShots(string dir, Camera cam, Action<Camera, string> render)
        {
            foreach (var file in Directory.GetFiles(PeopleBuilder.PrefabDir, "Mer_*.prefab").OrderBy(x => x))
            {
                var stem = Path.GetFileNameWithoutExtension(file);
                var prefab = AssetDatabase.LoadAssetAtPath<GameObject>($"{PeopleBuilder.PrefabDir}/{stem}.prefab");
                if (prefab == null) continue;
                var go = (GameObject)PrefabUtility.InstantiatePrefab(prefab);
                try
                {
                    go.transform.SetPositionAndRotation(new Vector3(0f, 0.6f, 0f), Quaternion.identity);
                    foreach (var mb in go.GetComponentsInChildren<MonoBehaviour>()) mb.enabled = false;
                    var anim = go.GetComponent<Animator>();
                    if (anim == null) continue;
                    anim.applyRootMotion = false; anim.cullingMode = AnimatorCullingMode.AlwaysAnimate;
                    Pose(anim, "Idle", 0.3f, 0f);
                    // The whole body from the crown to the tips of the tail fin (the fin was cut off below the picture).
                    // The men are up to 20 cm taller, and lost their heads above it (build 3757).
                    var c = go.transform.position + Vector3.up * 0.8f;
                    const float away = 4.35f;
                    cam.transform.position = c + go.transform.forward * away + Vector3.up * 0.1f;
                    cam.transform.LookAt(c);
                    Shoot(anim, cam, render, Path.Combine(dir, $"people-{stem.ToLowerInvariant()}-idle.png"), false);
                    // Two of them from the side and from behind as well: the tail's curve, the fin down its back and the two at the knees.
                    if (stem == "Mer_Marina" || stem == "Mer_Nereus")
                    {
                        cam.transform.position = c + (go.transform.right * 0.92f + go.transform.forward * 0.38f).normalized * away + Vector3.up * 0.1f;
                        cam.transform.LookAt(c);
                        Shoot(anim, cam, render, Path.Combine(dir, $"people-{stem.ToLowerInvariant()}-side.png"), false);
                        cam.transform.position = c + (go.transform.right * 0.5f - go.transform.forward * 0.86f).normalized * away + Vector3.up * 0.1f;
                        cam.transform.LookAt(c);
                        Shoot(anim, cam, render, Path.Combine(dir, $"people-{stem.ToLowerInvariant()}-back.png"), false);
                    }
                }
                finally { UnityEngine.Object.DestroyImmediate(go); }
            }
        }

        // The named townsfolk's, the rider's and the merfolk's hair (B1475) in the bright style, the game's default look, which the other sunlit stills
        // don't show, and the same on its old Lit material: people-townsfolk_<name>-bright.png and -bright-before.png,
        // plus -sunlit-lithair.png for the classic look before.
        static readonly (string model, string hair)[] HairHeads =
        {
            ("Townsfolk_Abby", null), ("Townsfolk_Arianna", null), ("Townsfolk_Heather", null), ("Townsfolk_Gary", null),
            ("Townsfolk_Hilary", null), ("Townsfolk_Mary", null), ("Townsfolk_Caroline", null),
            ("Rider_F", "ponytail"), ("Rider_F", "long"), ("Rider_F", "wavyBob"), ("Rider_F", "braid"), ("Rider_M", "prettyShort"),
            ("Mer_Marina", null), ("Mer_Nereus", null), ("Mer_Coralyn", null),
        };

        static void HairBothLooks(string dir, Camera cam, Action<Camera, string> render)
        {
            if (PeopleBuilder.HairOnLit.Count == 0) { Debug.Log("[People] hair stills: people were not rebuilt in this run, no before"); }
            try
            {
                foreach (bool bright in new[] { false, true })
                {
                    if (bright) Style.StyleLook.Apply();
                    foreach (var (model, hair) in HairHeads)
                    {
                        if (!bright && !model.StartsWith("Townsfolk_")) continue;       // the rider and merfolk in the default look only
                        var prefab = AssetDatabase.LoadAssetAtPath<GameObject>($"{PeopleBuilder.PrefabDir}/{model}.prefab");
                        if (prefab == null) continue;
                        var go = (GameObject)PrefabUtility.InstantiatePrefab(prefab);
                        try
                        {
                            go.transform.SetPositionAndRotation(Vector3.zero, Quaternion.identity);
                            foreach (var mb in go.GetComponentsInChildren<MonoBehaviour>()) mb.enabled = false;
                            var anim = go.GetComponent<Animator>();
                            if (anim == null) continue;
                            var look = go.GetComponent<RiderAppearance>();
                            if (look != null && hair != null) look.Set("hair", hair);
                            anim.applyRootMotion = false; anim.cullingMode = AnimatorCullingMode.AlwaysAnimate;
                            Pose(anim, "Idle", 0.25f, 0f);
                            Face(cam, anim);
                            string stem = $"people-{model.ToLowerInvariant()}{(hair != null ? "-" + hair.ToLowerInvariant() : "")}";
                            if (bright) Shoot(anim, cam, render, Path.Combine(dir, stem + "-bright.png"), anim.isHuman);
                            // The merfolk's living faces (MerFace): the smile they meet the player with, and a blink.
                            if (bright && model.StartsWith("Mer_"))
                                foreach (var (shape, file) in new[] { ("Face_Smile", "smile"), ("Face_EyesClosed", "blink") })
                                {
                                    int on = 0;
                                    foreach (var r in go.GetComponentsInChildren<SkinnedMeshRenderer>(true))
                                        for (int i = 0; r.sharedMesh != null && i < r.sharedMesh.blendShapeCount; i++)
                                        {
                                            bool hit = r.sharedMesh.GetBlendShapeName(i) == shape;
                                            r.SetBlendShapeWeight(i, hit ? 85f : 0f);
                                            if (hit) on++;
                                        }
                                    Debug.Log($"[People] face {model} {shape}: on {on} meshes");
                                    Shoot(anim, cam, render, Path.Combine(dir, $"{stem}-{file}.png"), false);
                                }
                            // Before the realism pass of Dec 30: one smooth outline and evenly lit gaps.
                            if (bright)
                            {
                                var was = new List<(Material m, float edge, float gap, float line)>();
                                foreach (var r in go.GetComponentsInChildren<Renderer>(true))
                                    foreach (var hm in r.sharedMaterials)
                                        if (hm != null && hm.shader != null && hm.shader.name == "People/Hair" && !was.Exists(x => x.m == hm))
                                        {
                                            was.Add((hm, hm.GetFloat("_EdgeThin"), hm.GetFloat("_GapShade"), hm.GetFloat("_Hairline")));
                                            hm.SetFloat("_EdgeThin", 0f); hm.SetFloat("_GapShade", 0f); hm.SetFloat("_Hairline", 0f);
                                        }
                                if (was.Count > 0) Shoot(anim, cam, render, Path.Combine(dir, stem + "-bright-smooth.png"), anim.isHuman);
                                foreach (var (hm, edge, gap, line) in was) { hm.SetFloat("_EdgeThin", edge); hm.SetFloat("_GapShade", gap); hm.SetFloat("_Hairline", line); }
                            }
                            bool had = false;
                            foreach (var r in go.GetComponentsInChildren<Renderer>(true))
                            {
                                var ms = r.sharedMaterials;
                                for (int i = 0; i < ms.Length; i++)
                                    foreach (var kv in PeopleBuilder.HairOnLit)
                                        if (ms[i] != null && kv.Key != null && kv.Value != null && kv.Key.name == ms[i].name && kv.Value != ms[i]) { ms[i] = kv.Value; had = true; break; }
                                r.sharedMaterials = ms;
                            }
                            if (had) Shoot(anim, cam, render, Path.Combine(dir, stem + (bright ? "-bright-before.png" : "-sunlit-lithair.png")), anim.isHuman);
                        }
                        finally { UnityEngine.Object.DestroyImmediate(go); }
                    }
                }
            }
            catch (Exception e) { Debug.LogWarning("[People] hair stills: " + e); }
            finally { Style.StyleLook.Restore(); }
        }

        // The city and background people's faces and hair in the bright style (B1450), as scenery (before) and as
        // people (after): people-city_<name>-bright-before.png and -bright.png.
        // Ask for them with [shots: people-city] in the head commit.
        static readonly string[] CityHeadNames = { "Female_Adult_04", "Female_Adult_08", "Male_Adult_05", "Male_Adult_02", "Business_Female_01", "Business_Male_01" };

        static void CityHeads(string dir, Camera cam, Action<Camera, string> render)
        {
            try
            {
                foreach (bool before in new[] { true, false })
                {
                    Style.StyleLook.CityHeadsAsScenery = before;
                    Style.StyleLook.Apply();
                    foreach (var name in CityHeadNames)
                    {
                        var prefab = AssetDatabase.LoadAssetAtPath<GameObject>($"{PeopleBuilder.PrefabDir}/Background_{name}.prefab");
                        if (prefab == null) continue;
                        var go = (GameObject)PrefabUtility.InstantiatePrefab(prefab);
                        try
                        {
                            go.transform.SetPositionAndRotation(Vector3.zero, Quaternion.identity);
                            foreach (var mb in go.GetComponentsInChildren<MonoBehaviour>()) mb.enabled = false;
                            var anim = go.GetComponent<Animator>();
                            if (anim == null) continue;
                            anim.applyRootMotion = false; anim.cullingMode = AnimatorCullingMode.AlwaysAnimate;
                            Pose(anim, "Idle", 0.25f, 0f);
                            Face(cam, anim);
                            Shoot(anim, cam, render, Path.Combine(dir, $"people-city_{name.ToLowerInvariant()}-bright{(before ? "-before" : "")}.png"), anim.isHuman);
                        }
                        finally { UnityEngine.Object.DestroyImmediate(go); }
                    }
                    Style.StyleLook.Restore();
                }
            }
            catch (Exception e) { Debug.LogWarning("[People] city head stills: " + e); }
            finally { Style.StyleLook.CityHeadsAsScenery = false; Style.StyleLook.Restore(); }
        }

        static void TownsfolkSunlit(string dir, Camera cam, Action<Camera, string> render)
        {
            var sun = UnityEngine.Object.FindObjectsByType<Light>(FindObjectsSortMode.None).FirstOrDefault(l => l.type == LightType.Directional);
            if (sun == null) return;
            var (shadows, rot) = (sun.shadows, sun.transform.rotation);
            var (intensity, color) = (sun.intensity, sun.color);
            var (ambMode, ambSky, ambEq, ambGround) = (RenderSettings.ambientMode, RenderSettings.ambientSkyColor, RenderSettings.ambientEquatorColor, RenderSettings.ambientGroundColor);
            sun.shadows = LightShadows.Soft;
            sun.transform.rotation = Quaternion.Euler(30f, 235f, 0f);
            // The game's own daylight (RanchSceneBuilder.BuildLighting: sun 1.2 warm, three-colour sky fill, Neutral
            // tonemap), so these stills show skin the way it reads in play, not under the brighter probe light.
            sun.intensity = 1.2f; sun.color = new Color(1f, 0.955f, 0.87f);
            RenderSettings.ambientMode = UnityEngine.Rendering.AmbientMode.Trilight;
            RenderSettings.ambientSkyColor = Ranch.RanchClock.DaySky;
            RenderSettings.ambientEquatorColor = Ranch.RanchClock.DaySide;
            RenderSettings.ambientGroundColor = new Color(0.24f, 0.24f, 0.18f);
            var volGo = new GameObject("Sunlit tonemap");
            var vol = volGo.AddComponent<UnityEngine.Rendering.Volume>();
            vol.isGlobal = true;
            var profile = ScriptableObject.CreateInstance<UnityEngine.Rendering.VolumeProfile>();
            var tone = profile.Add<UnityEngine.Rendering.Universal.Tonemapping>(true);
            tone.mode.value = UnityEngine.Rendering.Universal.TonemappingMode.Neutral;
            vol.sharedProfile = profile;
            var camData = UnityEngine.Rendering.Universal.CameraExtensions.GetUniversalAdditionalCameraData(cam);
            bool post = camData.renderPostProcessing;
            camData.renderPostProcessing = true;
            try
            {
                // Named townsfolk and the background crowd (people-background_<name>-sunlit.png).
                int beforeShots = 0, beforeTown = 0;
                foreach (var file in Directory.GetFiles(PeopleBuilder.PrefabDir, "Townsfolk_*.prefab").Concat(Directory.GetFiles(PeopleBuilder.PrefabDir, "Background_*.prefab")).OrderBy(x => x))
                {
                    var stem = Path.GetFileNameWithoutExtension(file);
                    var prefab = AssetDatabase.LoadAssetAtPath<GameObject>($"{PeopleBuilder.PrefabDir}/{stem}.prefab");
                    if (prefab == null) continue;
                    var go = (GameObject)PrefabUtility.InstantiatePrefab(prefab);
                    try
                    {
                        go.transform.SetPositionAndRotation(Vector3.zero, Quaternion.identity);
                        foreach (var mb in go.GetComponentsInChildren<MonoBehaviour>()) mb.enabled = false;
                        var anim = go.GetComponent<Animator>();
                        if (anim == null) continue;
                        anim.applyRootMotion = false; anim.cullingMode = AnimatorCullingMode.AlwaysAnimate;
                        Pose(anim, "Idle", 0.25f, 0f);
                        // The resting upper lids of the background people (LateUpdate in play; no player loop here).
                        var lids = go.GetComponent<RestingEyelids>();
                        if (lids != null) lids.ApplyNow();
                        Face(cam, anim);
                        Shoot(anim, cam, render, Path.Combine(dir, $"people-{stem.ToLowerInvariant()}-sunlit.png"), true);
                        // Before the matte pass (B1450), for a few of them: the old smoothness put back for one still.
                        if ((stem.StartsWith("Townsfolk_") ? beforeTown : beforeShots) < 3 && PeopleBuilder.WasSmoothness.Count > 0)
                        {
                            var back = new List<(Material m, float v)>();
                            foreach (var r in go.GetComponentsInChildren<Renderer>(true))
                                foreach (var m in r.sharedMaterials)
                                    if (m != null && PeopleBuilder.WasSmoothness.TryGetValue(m, out var was) && !back.Exists(x => x.m == m))
                                    { back.Add((m, m.GetFloat("_Smoothness"))); m.SetFloat("_Smoothness", was); }
                            if (back.Count > 0)
                            {
                                if (stem.StartsWith("Townsfolk_")) beforeTown++; else beforeShots++;
                                Shoot(anim, cam, render, Path.Combine(dir, $"people-{stem.ToLowerInvariant()}-sunlit-before.png"), true);
                                foreach (var (m, v) in back) m.SetFloat("_Smoothness", v);
                            }
                        }
                    }
                    finally { UnityEngine.Object.DestroyImmediate(go); }
                }
                HairBothLooks(dir, cam, render);
                CityHeads(dir, cam, render);
            }
            finally
            {
                sun.shadows = shadows; sun.transform.rotation = rot; sun.intensity = intensity; sun.color = color;
                RenderSettings.ambientMode = ambMode; RenderSettings.ambientSkyColor = ambSky;
                RenderSettings.ambientEquatorColor = ambEq; RenderSettings.ambientGroundColor = ambGround;
                camData.renderPostProcessing = post;
                UnityEngine.Object.DestroyImmediate(volGo); UnityEngine.Object.DestroyImmediate(profile);
            }
        }

        // Every background person side by side (B308), seven to a picture: people-background-lineup-N.png.
        // In the built scene (before the empty one opens): the sidewalk walkers (PersonWander.lane > 0), posed mid-walk,
        // seen along the town and city sidewalks. Files people-sidewalk-*.png. The scene is opened again from disk afterwards.
        static void Sidewalks(string dir, Action<Camera, string> render)
        {
            var walkers = UnityEngine.Object.FindObjectsByType<PersonWander>(FindObjectsInactive.Include, FindObjectsSortMode.None)
                .ToArray();   // everyone, so the city, country and camp stills show nobody in the bind pose (B652)
            int i = 0;
            foreach (var w in walkers)
            {
                var anim = w.GetComponent<Animator>();
                if (anim == null) continue;
                anim.applyRootMotion = false;
                anim.cullingMode = AnimatorCullingMode.AlwaysAnimate;
                Pose(anim, (w.lane <= 0.05f || i % 3 == 2) ? "Idle" : "Walk", (0.17f + 0.29f * i) % 1f, 0f);
                Bake(anim, 0f);
                i++;
            }
            Debug.Log($"[People] sidewalk walkers: {walkers.Length}, posed {i}");
            // Hours of everyone placed (listed and generated crowd), as PersonWander picks them at start.
            {
                float[] at = { 6f, 8f, 12f, 17f, 19f, 20f, 21f, 22f, 23f };
                var counts = new int[at.Length];
                foreach (var w in walkers)
                {
                    var pi = w.GetComponent<PersonInfo>();
                    var hv = w.hours.x >= 0f && w.hours.y >= 0f ? w.hours
                        : PersonWander.HoursFor(pi != null ? pi.role : "", w.name.Contains("Child"),
                            (w.name + Mathf.RoundToInt(w.transform.position.x) + "," + Mathf.RoundToInt(w.transform.position.z)).GetHashCode());
                    for (int t = 0; t < at.Length; t++) if (at[t] >= hv.x && at[t] < hv.y) counts[t]++;
                }
                // Look-alikes: copies of one body (same prefab, outfit aside) standing within 60 m of each other.
                {
                    int twins = 0; float nearest = float.MaxValue;
                    for (int x = 0; x < walkers.Length; x++)
                        for (int y = x + 1; y < walkers.Length; y++)
                        {
                            string bx = walkers[x].name.Replace("(Clone)", "").Split(' ')[0], by = walkers[y].name.Replace("(Clone)", "").Split(' ')[0];
                            if (!bx.StartsWith("Background_") || bx.Replace("_v1", "").Replace("_v2", "") != by.Replace("_v1", "").Replace("_v2", "")) continue;
                            float dd = Vector3.Distance(walkers[x].transform.position, walkers[y].transform.position);
                            nearest = Mathf.Min(nearest, dd);
                            if (dd < 60f) { twins++; if (twins <= 5) Debug.Log($"[People] look-alike pair: {bx} {dd:0} m apart at {walkers[x].transform.position}"); }
                        }
                    Debug.Log($"[People] look-alike probe: {twins} pairs of one body within 60 m, nearest pair {nearest:0} m");
                }
                Debug.Log($"[People] hours (all {walkers.Length} placed): " + string.Join(", ", at.Select((t, k) => $"{t:0}h {counts[k]}")));
            }
            Physics.SyncTransforms();
            var cam = new GameObject("Sidewalk cam").AddComponent<Camera>();
            cam.fieldOfView = 50f; cam.nearClipPlane = 0.1f; cam.farClipPlane = 1500f;
            void Shot(string file, Vector2 from, Vector2 to)
            {
                float y = GroundAt(from) + 1.7f;
                cam.transform.position = new Vector3(from.x, y, from.y);
                cam.transform.LookAt(new Vector3(to.x, GroundAt(to) + 1.0f, to.y));
                render(cam, Path.Combine(dir, file));
            }
            try
            {
                Shot("people-sidewalk-town-south.png", new Vector2(462f, 25.6f), new Vector2(490f, 25f));
                Shot("people-sidewalk-town-north.png", new Vector2(418f, 34.4f), new Vector2(390f, 35f));
                Shot("people-sidewalk-town-cross.png", new Vector2(442.5f, 2f), new Vector2(445f, -20f));
                // City stills follow place "city" (it moved +600 m in the world resize).
                var c = CastPlacer.CityCentre();
                Shot("people-sidewalk-city-north.png", c + new Vector2(-182f, -106.5f), c + new Vector2(-130f, -103.5f));
                Shot("people-sidewalk-city-south.png", c + new Vector2(-120f, -117f), c + new Vector2(-160f, -120.5f));
                // The resized city's block sidewalks and two landmark doors (CastPlacer.CitySpots).
                Shot("people-sidewalk-city-block.png", c + new Vector2(-34f, 35f), c + new Vector2(20f, 31.5f));
                // A small-town shop (Hank's, the 9th shop) and a homestead, with their new people (B652).
                void Front(string file, Vector3 fr)
                {
                    var f = new Vector2(Mathf.Sin(fr.z * Mathf.Deg2Rad), Mathf.Cos(fr.z * Mathf.Deg2Rad));
                    var at = new Vector2(fr.x, fr.y);
                    Shot(file, at + f * 20f + new Vector2(f.y, -f.x) * 5f, at + f * 7f);
                }
                var shops = CastPlacer.Fronts(false); var inns = CastPlacer.Fronts(true);
                if (shops.Count > 9) Front("people-sidewalk-smalltown.png", shops[9]);
                if (inns.Count > 0) Front("people-sidewalk-homestead.png", inns[0]);
                // Aimed at the people themselves: the person nearest the place, seen from 9 m with whoever stands near.
                foreach (var key in new[] { "fairground", "logcamp", "town_gull", "town_east", "hut", "trapper", "ranger", "linecamp" })
                {
                    var pl = CastPlacer.Place(key);
                    if (!pl.HasValue) continue;
                    PersonWander best = null; float bd = 120f * 120f;
                    var aim = pl.Value;
                    if (key == "fairground")   // aim at the grandstand's visitors
                    {
                        foreach (var g in UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsSortMode.None))
                        {
                            if (!g.name.StartsWith("Grandstand")) continue;
                            var rs = g.GetComponentsInChildren<Renderer>();
                            var bb = rs.Length > 0 ? rs[0].bounds : new Bounds(g.position, Vector3.zero);
                            foreach (var r in rs) bb.Encapsulate(r.bounds);
                            var local = new List<string>();
                            foreach (var w in walkers)
                            {
                                var lp = g.InverseTransformPoint(w.transform.position);
                                if (Mathf.Abs(lp.x) < 12f && Mathf.Abs(lp.z) < 12f) local.Add($"({lp.x:0.0},{lp.z:0.0})");
                            }
                            Debug.Log($"[People] grandstand probe {g.name} at {g.position} yaw {g.eulerAngles.y:0} bounds {bb}; people local {string.Join(" ", local)}");
                        }
                        float gd = 300f * 300f;
                        foreach (var g in UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsSortMode.None))
                        {
                            if (!g.name.StartsWith("Grandstand")) continue;
                            var gp = new Vector2(g.position.x, g.position.z);
                            if ((gp - pl.Value).sqrMagnitude < gd) { gd = (gp - pl.Value).sqrMagnitude; aim = gp + new Vector2(g.forward.x, g.forward.z) * 3f; }
                        }
                    }
                    foreach (var w in walkers)
                    {
                        var off = new Vector2(w.transform.position.x, w.transform.position.z) - aim;
                        if (off.sqrMagnitude < bd) { bd = off.sqrMagnitude; best = w; }
                    }
                    if (best == null) continue;
                    var at = new Vector2(best.transform.position.x, best.transform.position.z);
                    var f = new Vector2(best.transform.forward.x, best.transform.forward.z).normalized;
                    // Try eight views round the person, starting in front, and keep the first with nothing (a
                    // grandstand, a tent) between the camera and them; the camera stands on open ground too.
                    var from = at + f * 9f + new Vector2(f.y, -f.x) * 2.5f;
                    var near = new List<Renderer>();
                    foreach (var r in UnityEngine.Object.FindObjectsByType<Renderer>(FindObjectsSortMode.None))
                    {
                        var b3 = r.bounds;
                        if (b3.size.x > 60f || b3.size.z > 60f || r is ParticleSystemRenderer) continue;   // ground tiles, sky
                        if ((new Vector2(b3.center.x, b3.center.z) - at).sqrMagnitude < 20f * 20f) near.Add(r);
                    }
                    for (int v = 0; v < 8; v++)
                    {
                        var vd = Quaternion.Euler(0f, v * 45f, 0f) * new Vector3(f.x, 0f, f.y);
                        var cv = at + new Vector2(vd.x, vd.z) * 9f + new Vector2(vd.z, -vd.x) * 2.5f;
                        if (!CastPlacer.ClearSpot(ref cv.x, ref cv.y)) continue;
                        var eye = new Vector3(cv.x, best.transform.position.y + 1.6f, cv.y);
                        var chest = best.transform.position + Vector3.up * 1.2f;
                        bool clear = true;
                        foreach (var h in Physics.RaycastAll(eye, chest - eye, (chest - eye).magnitude - 0.6f, ~0, QueryTriggerInteraction.Ignore))
                            if (!h.collider.transform.IsChildOf(best.transform)) { clear = false; break; }
                        // Decor such as the grandstand and fair tents has no collider: test drawn bounds as well.
                        if (clear)
                        {
                            var ray = new Ray(eye, (chest - eye).normalized);
                            float len = (chest - eye).magnitude - 0.6f;
                            foreach (var r in near)
                                if (!r.transform.IsChildOf(best.transform) && r.bounds.IntersectRay(ray, out float hd) && hd < len
                                    && !r.bounds.Contains(eye)) { clear = false; break; }
                        }
                        if (clear) { from = cv; break; }
                    }
                    Shot($"people-sidewalk-{key}.png", from, at);
                }
                // A shopkeeper added for a new town's shop (Marge at Gull Harbor), seen from just inside the door.
                foreach (var w in walkers)
                {
                    var pi = w.GetComponent<PersonInfo>();
                    if (pi == null || pi.displayName != "Marge") continue;
                    var kt = w.transform;
                    {
                        Renderer near = null; float nd = 400f;
                        foreach (var r in UnityEngine.Object.FindObjectsByType<Renderer>(FindObjectsSortMode.None))
                        {
                            if (!r.name.StartsWith("Shop_")) continue;
                            float dd = (r.bounds.center - kt.position).sqrMagnitude;
                            if (dd < nd) { nd = dd; near = r; }
                        }
                        Debug.Log($"[People] keeper probe Marge at {kt.position} facing {kt.eulerAngles.y:0}; nearest shop {(near ? near.name + " bounds " + near.bounds : "none")}");
                    }
                    cam.transform.position = kt.position + kt.forward * 9.5f + Vector3.up * 1.6f;   // out front, through the door
                    cam.transform.LookAt(kt.position + Vector3.up * 1.45f);
                    render(cam, Path.Combine(dir, "people-sidewalk-keeper-marge-door.png"));
                    cam.transform.position = kt.position + kt.forward * 3.2f + kt.right * 0.6f + Vector3.up * 1.6f;
                    cam.transform.LookAt(kt.position + Vector3.up * 1.45f);
                    render(cam, Path.Combine(dir, "people-sidewalk-keeper-marge.png"));
                    break;
                }
                int d = 0;
                foreach (var door in CastPlacer.LandmarkDoors())
                {
                    if (d++ >= 2) break;
                    var f = new Vector2(Mathf.Sin(door.z * Mathf.Deg2Rad), Mathf.Cos(door.z * Mathf.Deg2Rad));
                    var at = new Vector2(door.x, door.y);
                    Shot($"people-sidewalk-city-door{d}.png", at + f * 11f + new Vector2(f.y, -f.x) * 3f, at + f * 3f);
                }
            }
            finally { UnityEngine.Object.DestroyImmediate(cam.gameObject); }
            Keepers(dir, render);
            Clerks(dir, render);
        }

        // Clerks behind the city landmarks' counters (B1418), seen from the visitor's side: the Ferris wheel's ticket
        // booth and a few of the others. Files people-clerk-<model>.png (close) and people-clerk-<model>-wide.png.
        static void Clerks(string dir, Action<Camera, string> render)
        {
            var spots = CastPlacer.ClerkSpots();
            Debug.Log($"[People] clerk shots: {spots.Count} clerk spots");
            var cam = new GameObject("Clerk cam").AddComponent<Camera>();
            cam.fieldOfView = 55f; cam.nearClipPlane = 0.05f; cam.farClipPlane = 400f;
            try
            {
                foreach (var model in new[] { "LM_FerrisWheel", "LM_OldTownHall", "LM_HorseMarket", "LM_HotelTower", "LM_Skyscraper", "LM_Zoo", "LmStation", "LM_Cinema" })
                {
                    var s = spots.Find(x => x.model == model);
                    if (s == null) { Debug.Log("[People] clerk shot: no clerk at " + model); continue; }
                    var at = new Vector3(s.x, s.floorY, s.z);
                    var fwd = Quaternion.Euler(0f, s.yaw, 0f) * Vector3.forward;
                    // whoever stands there now (a clerk placed by CastPlacer at this point)
                    PersonWander who = null; float best = 1f;
                    foreach (var w in UnityEngine.Object.FindObjectsByType<PersonWander>(FindObjectsInactive.Include, FindObjectsSortMode.None))
                    {
                        float dd = Vector3.Distance(w.transform.position, at);
                        if (dd < best) { best = dd; who = w; }
                    }
                    Debug.Log($"[People] clerk at {model}: {at} facing {s.yaw:0}, person there: {(who != null ? who.name : "none")}");
                    cam.transform.position = at + fwd * 3.4f + Vector3.up * 1.6f;
                    cam.transform.LookAt(at + Vector3.up * 1.3f);
                    render(cam, Path.Combine(dir, $"people-clerk-{model.ToLowerInvariant()}.png"));
                    cam.transform.position = at + fwd * 7f + Quaternion.Euler(0f, s.yaw, 0f) * Vector3.right * 1.5f + Vector3.up * 1.7f;
                    cam.transform.LookAt(at + Vector3.up * 1.2f);
                    render(cam, Path.Combine(dir, $"people-clerk-{model.ToLowerInvariant()}-wide.png"));
                }
            }
            finally { UnityEngine.Object.DestroyImmediate(cam.gameObject); }
        }

        // Small-town shopkeepers behind their counters, seen from just inside the door, and the townsfolk on the green.
        static void Keepers(string dir, Action<Camera, string> render)
        {
            var cam = new GameObject("Keeper cam").AddComponent<Camera>();
            cam.fieldOfView = 55f; cam.nearClipPlane = 0.05f; cam.farClipPlane = 600f;
            try
            {
                foreach (var info in UnityEngine.Object.FindObjectsByType<PersonInfo>(FindObjectsInactive.Include, FindObjectsSortMode.None))
                {
                    if (info.role != "shopkeeper" || (info.displayName != "Hank" && info.displayName != "Pearl" && info.displayName != "Dot")) continue;
                    var anim = info.GetComponent<Animator>();
                    if (anim != null) { anim.applyRootMotion = false; anim.cullingMode = AnimatorCullingMode.AlwaysAnimate; Pose(anim, "Idle", 0.3f, 0f); Bake(anim, 0f); }
                    var t = info.transform;
                    cam.transform.position = t.position + t.forward * 3.6f + Vector3.up * 1.6f;
                    cam.transform.LookAt(t.position + Vector3.up * 1.2f);
                    Debug.Log($"[People] keeper {info.displayName} at {t.position}");
                    render(cam, Path.Combine(dir, $"people-keeper-{info.displayName.ToLowerInvariant()}.png"));
                    // the town green behind them: stand in the shop door and look out across the square
                    cam.transform.position = t.position + t.forward * 11f + Vector3.up * 1.7f;
                    cam.transform.rotation = Quaternion.LookRotation(t.forward, Vector3.up) * Quaternion.Euler(8f, 0f, 0f);
                    render(cam, Path.Combine(dir, $"people-smalltown-{info.displayName.ToLowerInvariant()}.png"));
                }
            }
            finally { UnityEngine.Object.DestroyImmediate(cam.gameObject); }
        }

        static float GroundAt(Vector2 p)
        {
            var hits = Physics.RaycastAll(new Vector3(p.x, 400f, p.y), Vector3.down, 800f, ~0, QueryTriggerInteraction.Ignore);
            float best = float.NegativeInfinity;
            foreach (var h in hits) if (h.collider.GetComponentInParent<PersonWander>() == null && h.point.y < 200f) best = Mathf.Max(best, h.point.y);
            if (float.IsNegativeInfinity(best)) { var t = Terrain.activeTerrain; best = t != null ? t.SampleHeight(new Vector3(p.x, 0f, p.y)) + t.transform.position.y : 0f; }
            return best;
        }

        static void Lineup(string dir, Camera cam, Action<Camera, string> render)
        {
            var paths = Directory.GetFiles(PeopleBuilder.PrefabDir, "Background_*.prefab").OrderBy(x => x).ToArray();
            // The plain outfits, then the two other colourings each body can wear in town (B643): -v1, -v2 stills.
            foreach (var outfit in new[] { "", "v1", "v2" })
            for (int part = 0; part * 7 < paths.Length; part++)
            {
                var made = new List<GameObject>();
                var copies = new List<GameObject>();
                try
                {
                    var group = paths.Skip(part * 7).Take(7).ToArray();
                    float x = -(group.Length - 1) * 0.45f;
                    foreach (var path in group)
                    {
                        var go = (GameObject)PrefabUtility.InstantiatePrefab(AssetDatabase.LoadAssetAtPath<GameObject>(path));
                        go.transform.SetPositionAndRotation(new Vector3(x, 0f, 0f), Quaternion.Euler(0f, 180f, 0f));
                        foreach (var mb in go.GetComponentsInChildren<MonoBehaviour>()) mb.enabled = false;
                        if (outfit != "") CastPlacer.Outfit(go, outfit);
                        var anim = go.GetComponent<Animator>();
                        if (anim != null) { anim.applyRootMotion = false; anim.cullingMode = AnimatorCullingMode.AlwaysAnimate; Pose(anim, "Idle", 0.3f, 0f); copies.AddRange(Bake(anim, 0f)); }
                        made.Add(go); x += 0.9f;
                    }
                    cam.transform.position = new Vector3(0f, 1.0f, -11.5f);
                    cam.transform.LookAt(new Vector3(0f, 0.9f, 0f));
                    render(cam, Path.Combine(dir, $"people-background-lineup-{part + 1}{(outfit == "" ? "" : "-" + outfit)}.png"));
                    Debug.Log($"[People] lineup {part + 1}: " + string.Join(", ", group.Select(Path.GetFileNameWithoutExtension)));
                }
                finally
                {
                    foreach (var c in copies) { UnityEngine.Object.DestroyImmediate(c.GetComponent<MeshFilter>().sharedMesh); UnityEngine.Object.DestroyImmediate(c); }
                    Hidden.Clear();
                    foreach (var go in made) UnityEngine.Object.DestroyImmediate(go);
                }
            }
        }

        // B574: how far the planted foot slides while walking. The planted (lower) foot should stay still on the
        // ground: its own forward speed relative to the body plus the body's ground speed is the slide. Measured with
        // the old scripted speed (walkSpeed) and with the clip's root travel that PersonWander now uses.
        static void StrideProbe()
        {
            var flags = System.Reflection.BindingFlags.NonPublic | System.Reflection.BindingFlags.Instance;
            foreach (var n in new[] { "Townsfolk_Heather", "Townsfolk_Danny", "Background_Female_Adult_04", "Background_Male_Adult_05" })
            {
                var prefab = AssetDatabase.LoadAssetAtPath<GameObject>($"{PeopleBuilder.PrefabDir}/{n}.prefab");
                if (prefab == null) { Debug.Log("[People] stride probe: no prefab " + n); continue; }
                var go = (GameObject)PrefabUtility.InstantiatePrefab(prefab);
                try
                {
                    go.transform.SetPositionAndRotation(new Vector3(0f, 0f, 40f), Quaternion.identity);
                    var a = go.GetComponent<Animator>(); a.cullingMode = AnimatorCullingMode.AlwaysAnimate;
                    a.Rebind(); a.Update(0f);
                    var w = go.GetComponent<PersonWander>();
                    typeof(PersonWander).GetMethod("Start", flags).Invoke(w, null);
                    // Keep the walk: with Speed 0 the Any State transitions take the animator straight back to Idle.
                    int style = a.GetInteger("WalkVar"); string ws = style == 0 ? "Walk" : "Walk" + (style + 1);
                    a.SetFloat("Speed", w.walkSpeed); a.SetBool("Talking", false);
                    a.Play(ws, 0, 0f); a.Update(0f);
                    var lf = a.GetBoneTransform(HumanBodyBones.LeftFoot); var rf = a.GetBoneTransform(HumanBodyBones.RightFoot);
                    const float dt = 1f / 60f; const int frames = 180;
                    float root = 0f, slipScript = 0f, slipRoot = 0f; int planted = 0;
                    Vector3 pl = go.transform.InverseTransformPoint(lf.position), pr = go.transform.InverseTransformPoint(rf.position);
                    for (int i = 0; i < frames; i++)
                    {
                        a.Update(dt);
                        float step = Mathf.Max(0f, Vector3.Dot(a.deltaPosition, go.transform.forward));
                        root += step;
                        var l = go.transform.InverseTransformPoint(lf.position); var r = go.transform.InverseTransformPoint(rf.position);
                        bool left = l.y < r.y;
                        float footV = ((left ? l.z - pl.z : r.z - pr.z)) / dt;   // planted foot moves back relative to the body
                        if (i > 10)
                        {
                            slipScript += Mathf.Abs(footV + w.walkSpeed);
                            slipRoot += Mathf.Abs(footV + step / dt);
                            planted++;
                        }
                        pl = l; pr = r;
                    }
                    float rootSpeed = root / (frames * dt);
                    float nt = a.GetCurrentAnimatorStateInfo(0).normalizedTime;
                    // Second measure that does not rely on the animator clock: pose the clip at 48 points and take
                    // the planted foot's backward speed (median of the frames where the lower foot moves back).
                    var clip = a.GetCurrentAnimatorClipInfo(0).Length > 0 ? a.GetCurrentAnimatorClipInfo(0)[0].clip : null;
                    float len = clip != null ? clip.length : 1f;
                    var back = new List<float>();
                    Vector3 ql = Vector3.zero, qr = Vector3.zero;
                    for (int i = 0; i <= 48; i++)
                    {
                        a.SetFloat("Speed", w.walkSpeed); a.Play(ws, 0, i / 48f); a.Update(0f); a.Update(0f);
                        var l = go.transform.InverseTransformPoint(lf.position); var r = go.transform.InverseTransformPoint(rf.position);
                        if (i > 0) { bool left = l.y < r.y; float v = -((left ? l.z - ql.z : r.z - qr.z)) / (len / 48f); back.Add(v); }
                        ql = l; qr = r;
                    }
                    back.Sort();
                    float stance = back.Count > 0 ? back[back.Count / 2] : 0f;
                    Debug.Log($"[People] stride probe2 {n} ({ws}): clip {(clip != null ? clip.name : "-")} length {len:F2} s, avgSpeed {(clip != null ? clip.averageSpeed.magnitude : 0f):F3} x humanScale {a.humanScale:F3}, " +
                              $"planted foot moves back at {stance:F3} m/s (median), animator clock after 3 s: {nt:F2} cycles, hips z {go.transform.InverseTransformPoint(a.GetBoneTransform(HumanBodyBones.Hips).position).z:F3}");
                    Debug.Log($"[People] stride probe {n}: scripted {w.walkSpeed:F3} m/s, clip root {rootSpeed:F3} m/s, " +
                              $"planted-foot slide {slipScript / Mathf.Max(1, planted):F3} m/s scripted vs {slipRoot / Mathf.Max(1, planted):F3} m/s root");
                }
                finally { UnityEngine.Object.DestroyImmediate(go); }
            }
        }

        // How many of the cast are out at a few hours (B306), from the same hours rule PersonWander uses.
        // B576: two neighbours 1.6 m apart should pair up for a chat, one talking and one listening, and part again.
        static void ChatProbe()
        {
            var made = new List<GameObject>();
            try
            {
                var flags = System.Reflection.BindingFlags.NonPublic | System.Reflection.BindingFlags.Instance;
                var ws = new List<PersonWander>();
                foreach (var (n, x) in new[] { ("Background_Female_Adult_04", 0f), ("Background_Male_Adult_05", 1.6f) })
                {
                    var prefab = AssetDatabase.LoadAssetAtPath<GameObject>($"{PeopleBuilder.PrefabDir}/{n}.prefab");
                    var go = (GameObject)PrefabUtility.InstantiatePrefab(prefab); made.Add(go);
                    go.transform.position = new Vector3(x, 0f, 30f);
                    var a = go.GetComponent<Animator>(); a.Rebind(); a.Update(0f);
                    var w = go.GetComponent<PersonWander>();
                    typeof(PersonWander).GetMethod("Start", flags).Invoke(w, null);
                    typeof(PersonWander).GetMethod("OnEnable", flags).Invoke(w, null);
                    typeof(PersonWander).GetField("nextChat", flags).SetValue(w, -100f);
                    ws.Add(w);
                }
                var chat = typeof(PersonWander).GetMethod("Chat", flags);
                bool on = (bool)chat.Invoke(ws[0], null);
                var partner = typeof(PersonWander).GetField("partner", flags);
                var a0 = ws[0].GetComponent<Animator>(); var a1 = ws[1].GetComponent<Animator>();
                Debug.Log($"[People] chat probe: paired {on}, partners {(partner.GetValue(ws[0]) as PersonWander)?.name} / {(partner.GetValue(ws[1]) as PersonWander)?.name}, " +
                          $"talking {a0.GetBool("Talking")}/{a1.GetBool("Talking")}, talk/listen {a0.GetInteger("TalkVar")}/{a1.GetInteger("TalkVar")}");
                typeof(PersonWander).GetMethod("EndChat", flags).Invoke(ws[0], null);
                Debug.Log($"[People] chat probe ended: partners {partner.GetValue(ws[0]) == null}/{partner.GetValue(ws[1]) == null}, talking {a0.GetBool("Talking")}/{a1.GetBool("Talking")}");
                foreach (var w in ws) typeof(PersonWander).GetMethod("OnDisable", flags).Invoke(w, null);
            }
            finally { foreach (var g in made) UnityEngine.Object.DestroyImmediate(g); }
        }

        static void HoursLog()
        {
            var spots = File.ReadAllText(PeopleBuilder.Root + "/Data/cast_spots.json");
            var names = System.Text.RegularExpressions.Regex.Matches(spots, "\"prefab\": \"(Background_[^\"]+|Townsfolk_[^\"]+)\"");
            int n = 0; var counts = new Dictionary<float, int>();
            float[] at = { 8f, 12f, 17f, 19f, 20f, 21f, 22f };
            foreach (System.Text.RegularExpressions.Match m in names)
            {
                string pre = m.Groups[1].Value; n++;
                bool bg = pre.StartsWith("Background_");
                string role = bg ? "background" : (pre.Contains("Danny") || pre.Contains("Joe") || pre.Contains("Addie") || pre.Contains("Caroline") ? "stablehand" : "host");
                var h = People.PersonWander.HoursFor(role, pre.Contains("Child"), (pre + n).GetHashCode());
                foreach (var t in at) { counts.TryGetValue(t, out int c); counts[t] = c + (t >= h.x && t < h.y ? 1 : 0); }
            }
            Debug.Log($"[People] hours: of {n} cast spots out at " + string.Join(", ", at.Select(t => $"{t:0}h {counts[t]}")));
        }

        static float HandTravel(Animator anim, string state, float calm)
        {
            var pts = new List<Vector3>[] { new List<Vector3>(), new List<Vector3>() };
            for (int i = 0; i < 48; i++)
            {
                Pose(anim, state, i / 48f, calm);
                var hips = Bone(anim, HumanBodyBones.Hips);
                pts[0].Add(Bone(anim, HumanBodyBones.LeftHand) - hips); pts[1].Add(Bone(anim, HumanBodyBones.RightHand) - hips);
            }
            float far = 0f;
            foreach (var list in pts)
            {
                var mean = Vector3.zero; foreach (var v in list) mean += v; mean /= list.Count;
                foreach (var v in list) far = Mathf.Max(far, (v - mean).magnitude);
            }
            return far;
        }

        /// <summary>
        /// For any thread's editor stills of a built scene: editor renders never run the Animator or skinning, so the
        /// townsfolk show their bind pose (arms straight out on the Rocketbox people). This poses every active
        /// person (PersonWander) in the open scenes in a standing idle, each at its own moment, and renders baked
        /// copies until disposed, when everything is put back as it was. Usage:
        ///   using (People.EditorTools.PeopleShots.PoseForStills()) render(cam, path);
        /// Pose once around several renders of the same scene: it costs a bake per person.
        /// </summary>
        /// The merfolk hover, and every third one swims. merfolkOnly leaves the people on land alone (faster).
        public static IDisposable PoseForStills(bool merfolkOnly = false)
        {
            var undo = new StillPose();
            int i = 0;
            var who = new List<Component>(UnityEngine.Object.FindObjectsByType<MerWander>(FindObjectsInactive.Exclude, FindObjectsSortMode.InstanceID));
            if (!merfolkOnly) who.AddRange(UnityEngine.Object.FindObjectsByType<PersonWander>(FindObjectsInactive.Exclude, FindObjectsSortMode.None));
            foreach (var w in who)
            {
                var anim = w.GetComponent<Animator>();
                if (anim == null || !anim.enabled || anim.runtimeAnimatorController == null) continue;
                undo.anims.Add((anim, anim.applyRootMotion, anim.cullingMode, anim.transform.position, anim.transform.rotation));
                anim.applyRootMotion = false;
                anim.cullingMode = AnimatorCullingMode.AlwaysAnimate;
                Pose(anim, w is MerWander && i % 3 == 2 ? "Swim" : "Idle", (0.13f + 0.37f * i++) % 1f, 0f);
                undo.copies.AddRange(Bake(anim, 0f));
                undo.hidden.AddRange(Hidden);
                Hidden.Clear();
            }
            Debug.Log($"[People] posed {i} people for stills");
            return undo;
        }

        sealed class StillPose : IDisposable
        {
            public readonly List<(Animator anim, bool root, AnimatorCullingMode cull, Vector3 pos, Quaternion rot)> anims =
                new List<(Animator, bool, AnimatorCullingMode, Vector3, Quaternion)>();
            public readonly List<GameObject> copies = new List<GameObject>();
            public readonly List<SkinnedMeshRenderer> hidden = new List<SkinnedMeshRenderer>();
            bool done;

            public void Dispose()
            {
                if (done) return;
                done = true;
                foreach (var go in copies)
                    if (go != null) { UnityEngine.Object.DestroyImmediate(go.GetComponent<MeshFilter>().sharedMesh); UnityEngine.Object.DestroyImmediate(go); }
                foreach (var smr in hidden) if (smr != null) smr.enabled = true;
                foreach (var a in anims)
                {
                    if (a.anim == null) continue;
                    a.anim.Rebind();   // back to the bind pose the scene was saved with
                    a.anim.applyRootMotion = a.root;
                    a.anim.cullingMode = a.cull;
                    a.anim.transform.SetPositionAndRotation(a.pos, a.rot);
                }
            }
        }

        // Animator.Update in the editor runs the real humanoid retarget and foot IK, the same path as the game.
        /// <summary>Puts back, until disposed, the clips the calmed states played before B1436 (head tilts, gestures).</summary>
        static IDisposable OldMotions(AnimatorController ctl)
        {
            var path = AssetDatabase.GetAssetPath(ctl);
            var swapped = new List<(AnimatorState, Motion)>();
            foreach (var cs in ctl.layers[0].stateMachine.states)
                if (PeopleBuilder.CalmedFrom.TryGetValue(path + "|" + cs.state.name, out var old) && old != null)
                {
                    swapped.Add((cs.state, cs.state.motion));
                    cs.state.motion = old;
                }
            return new Undo_(() => { foreach (var (st, m) in swapped) st.motion = m; });
        }

        sealed class Undo_ : IDisposable
        {
            readonly Action undo;
            public Undo_(Action a) { undo = a; }
            public void Dispose() => undo();
        }

        static void Pose(Animator anim, string state, float normalized, float calm)
        {
            anim.Rebind();
            // Parameters that keep the state: otherwise the Any State transitions take it straight back to Idle.
            int n = state.Length > 0 && char.IsDigit(state[state.Length - 1]) ? state[state.Length - 1] - '1' : 0;
            bool walk = state.StartsWith("Walk"), talk = state == "Talk" || state == "Listen";
            foreach (var p in anim.parameters)
            {
                if (p.name == "Speed") anim.SetFloat("Speed", walk || state == "Swim" ? 1f : 0f);
                else if (p.name == "Talking") anim.SetBool("Talking", talk);
                else if (p.name == "WalkVar") anim.SetInteger("WalkVar", walk ? n : 0);
                else if (p.name == "IdleVar") anim.SetInteger("IdleVar", state.StartsWith("Idle") ? n : 0);
                else if (p.name == "TalkVar") anim.SetInteger("TalkVar", state == "Listen" ? 1 : 0);
            }
            anim.Play(state, 0, normalized);
            if (anim.layerCount > 1) { anim.SetLayerWeight(1, calm); anim.Play("Idle", 1, normalized); }
            anim.Update(0f);
            anim.Update(0f);   // the first update after Rebind only enters the state
            // The background people's relaxed hands, arms and head (LateUpdate in play; no player loop here).
            var relax = anim.GetComponent<RelaxedPose>();
            if (relax != null) { RelaxedPose.logHands = true; relax.ApplyNow(); }
        }

        // Skinning only runs in the player loop, so a posed person renders in the bind pose in a batch-mode editor.
        // Bake each skinned mesh as posed and render the copies instead. lift: the run-time ground lift of
        // PersonWander.KeepFeetOnGround (raise the person until the lower sole is at the ground, at most 12 cm).
        static void Shoot(Animator anim, Camera cam, Action<Camera, string> render, string path, bool lift)
        {
            float up = 0f;
            if (lift)
            {
                var l = anim.GetBoneTransform(HumanBodyBones.LeftFoot); var r = anim.GetBoneTransform(HumanBodyBones.RightFoot);
                if (l != null && r != null)
                    up = Mathf.Clamp(anim.transform.position.y - Mathf.Min(l.position.y - anim.leftFeetBottomHeight, r.position.y - anim.rightFeetBottomHeight), 0f, 0.12f);
            }
            var copies = Bake(anim, up);
            try { render(cam, path); }
            finally { Unbake(anim, copies); }
        }

        static readonly List<SkinnedMeshRenderer> Hidden = new List<SkinnedMeshRenderer>();

        static List<GameObject> Bake(Animator anim, float up)
        {
            var list = new List<GameObject>();
            foreach (var smr in anim.GetComponentsInChildren<SkinnedMeshRenderer>())
            {
                if (!smr.enabled || !smr.gameObject.activeInHierarchy) continue;
                var mesh = new Mesh();
                smr.BakeMesh(mesh, true);
                var go = new GameObject("baked " + smr.name);
                go.transform.SetPositionAndRotation(smr.transform.position + Vector3.up * up, smr.transform.rotation);
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                var mr = go.AddComponent<MeshRenderer>();
                mr.sharedMaterials = smr.sharedMaterials;
                mr.shadowCastingMode = smr.shadowCastingMode;
                mr.receiveShadows = smr.receiveShadows;
                smr.enabled = false; Hidden.Add(smr);
                list.Add(go);
            }
            return list;
        }

        static void Unbake(Animator anim, List<GameObject> copies)
        {
            foreach (var go in copies) { UnityEngine.Object.DestroyImmediate(go.GetComponent<MeshFilter>().sharedMesh); UnityEngine.Object.DestroyImmediate(go); }
            foreach (var smr in Hidden) if (smr != null) smr.enabled = true;
            Hidden.Clear();
        }

        static float LowestVertex(Animator anim)
        {
            var copies = Bake(anim, 0f);
            float y = float.MaxValue;
            foreach (var go in copies)
            {
                var m = go.transform.localToWorldMatrix;
                foreach (var v in go.GetComponent<MeshFilter>().sharedMesh.vertices) y = Mathf.Min(y, m.MultiplyPoint3x4(v).y);
            }
            Unbake(anim, copies);
            return y == float.MaxValue ? 0f : y - anim.transform.position.y;
        }

        static Vector3 Bone(Animator a, HumanBodyBones b) { var t = a.GetBoneTransform(b); return t != null ? t.position : Vector3.zero; }

        static float LowestFoot(Animator a)
        {
            float y = float.MaxValue;
            foreach (var b in new[] { HumanBodyBones.LeftFoot, HumanBodyBones.RightFoot, HumanBodyBones.LeftToes, HumanBodyBones.RightToes })
            {
                var t = a.GetBoneTransform(b);
                if (t != null) y = Mathf.Min(y, t.position.y - (b >= HumanBodyBones.LeftToes ? 0.02f : 0.07f));   // joint to sole
            }
            return y == float.MaxValue ? 0f : y - a.transform.position.y;
        }

        /// <summary>How far a foot points out to its own side, seen from above, averaged over the clip.</summary>
        static float FootTurn(Animator a, string state, bool left)
        {
            var sum = Vector3.zero;
            for (int i = 0; i < 24; i++)
            {
                Pose(a, state, i / 24f, 0f);
                var foot = a.GetBoneTransform(left ? HumanBodyBones.LeftFoot : HumanBodyBones.RightFoot);
                var toe = a.GetBoneTransform(left ? HumanBodyBones.LeftToes : HumanBodyBones.RightToes);
                if (foot == null || toe == null) return float.NaN;
                sum += Vector3.ProjectOnPlane(a.transform.InverseTransformVector(toe.position - foot.position), Vector3.up).normalized;
            }
            return Mathf.Atan2(left ? -sum.x : sum.x, sum.z) * Mathf.Rad2Deg;
        }

        static void Side(Camera cam, Animator a, bool front = false)
        {
            var hips = a.GetBoneTransform(HumanBodyBones.Hips);
            var c = hips != null ? hips.position : a.transform.position + Vector3.up;
            var dirv = front ? new Vector3(0.45f, 0f, 1f).normalized : Vector3.right;
            cam.transform.position = new Vector3(c.x, 0.85f, c.z) + dirv * 4.2f;
            cam.transform.LookAt(new Vector3(c.x, 0.8f, c.z));
        }

        static void Face(Camera cam, Animator a)
        {
            // The merfolk's rig is not humanoid: find its head bone by name.
            var head = a.isHuman ? a.GetBoneTransform(HumanBodyBones.Head)
                : a.GetComponentsInChildren<Transform>().FirstOrDefault(t => t.name.Equals("head", StringComparison.OrdinalIgnoreCase));
            var c = head != null ? head.position + Vector3.up * 0.07f : a.transform.position + Vector3.up * 1.6f;
            cam.transform.position = c + a.transform.forward * 0.85f;
            cam.transform.LookAt(c);
        }

        static Material GroundMaterial()
        {
            var sh = Shader.Find("Universal Render Pipeline/Lit");
            if (sh == null) return null;
            var m = new Material(sh);
            var tex = new Texture2D(64, 64) { filterMode = FilterMode.Point, wrapMode = TextureWrapMode.Repeat };
            for (int y = 0; y < 64; y++)
                for (int x = 0; x < 64; x++)
                    tex.SetPixel(x, y, ((x / 8 + y / 8) & 1) == 0 ? new Color(0.55f, 0.55f, 0.52f) : new Color(0.45f, 0.45f, 0.43f));
            tex.Apply();
            m.SetTexture("_BaseMap", tex);
            m.SetTextureScale("_BaseMap", new Vector2(40f, 40f));
            return m;
        }
    }
}
