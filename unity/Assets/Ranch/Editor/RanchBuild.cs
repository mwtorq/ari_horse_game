using System;
using System.Collections.Generic;
using System.Linq;
using System.IO;
using UnityEditor;
using UnityEditor.Build;
using UnityEditor.Build.Reporting;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.Rendering;

namespace Ranch.EditorTools
{
    /// <summary>
    /// CI entry point (game-ci buildMethod). Generates the scene, saves an editor screenshot,
    /// then exports the iOS Xcode project to -customBuildPath.
    /// </summary>
    public static class RanchBuild
    {
        const string BundleId = "com.timberwilde.ahorsechapter";

        public static void BuildIOS()
        {
            string output = Arg("-customBuildPath") ?? "../build/iOS/AHorseChapter";
            string scene = PrepareScene();
            if (Arg("-ranchStillsOnly") == "yes")
            {
                // a run for its stills: packing the project after hundreds of them ran out of memory (build 3766), and nothing uses it
                Directory.CreateDirectory(output);
                File.WriteAllText(Path.Combine(output, "stills-only.txt"), "This run was asked for stills only, so no Xcode project was made.\n");
                Debug.Log("[Ranch] stills only: no Xcode project made");
                World.EditorTools.SceneChecks.EndStillsRun();
                return;
            }
            ConfigurePlayer();
            var options = new BuildPlayerOptions
            {
                scenes = new[] { RanchBootScene.Make(), scene },   // a loading screen first (B1400)
                locationPathName = output,
                target = BuildTarget.iOS,
                targetGroup = BuildTargetGroup.iOS,
                options = BuildOptions.None,
            };
            Finish(BuildPipeline.BuildPlayer(options), output);
        }

        /// <summary>
        /// The Android copy (B660): the same generated scene and the same settings as the iPhone and iPad build,
        /// packed as one APK to install by hand. Never an app bundle for a store.
        /// </summary>
        public static void BuildAndroid()
        {
            string output = Arg("-customBuildPath") ?? "../build/Android/AHorseChapter.apk";
            string scene = PrepareScene();
            ConfigurePlayer();
            ConfigureAndroid();
            var options = new BuildPlayerOptions
            {
                scenes = new[] { RanchBootScene.Make(), scene },   // a loading screen first (B1400)
                locationPathName = output,
                target = BuildTarget.Android,
                targetGroup = BuildTargetGroup.Android,
                options = BuildOptions.None,
            };
            Finish(BuildPipeline.BuildPlayer(options), output);
        }

        /// <summary>
        /// The Windows PC version (B1701): the same generated scene and settings again, as a folder with the game's
        /// .exe to unzip and play. Played with keyboard and mouse or a gamepad (Assets/Pc).
        /// </summary>
        public static void BuildWindows()
        {
            string output = Arg("-customBuildPath") ?? "../build/StandaloneWindows64/AHorseChapter.exe";
            if (!output.EndsWith(".exe", StringComparison.OrdinalIgnoreCase)) output += ".exe";
            string scene = PrepareScene();
            ConfigurePlayer();
            PcPlay.EditorTools.PcBuild.Configure(BundleId);
            var options = new BuildPlayerOptions
            {
                scenes = new[] { RanchBootScene.Make(), scene },   // a loading screen first (B1400)
                locationPathName = output,
                target = BuildTarget.StandaloneWindows64,
                targetGroup = BuildTargetGroup.Standalone,
                options = BuildOptions.None,
            };
            Finish(BuildPipeline.BuildPlayer(options), output);
        }

        static void Finish(BuildReport report, string output)
        {
            Debug.Log($"[Ranch] build {report.summary.result}: {report.summary.totalSize} bytes, {report.summary.totalErrors} errors -> {output}");
            if (report.summary.result != BuildResult.Succeeded || BrokenShaders(report) > 0)
            {
                EditorApplication.Exit(1);
            }
        }

        /// <summary>B1721: Unity finishes a build whose shader does not compile, and what it draws is bright pink in the
        /// game (the cinema screens, Dec 26, 2026). One of our own shaders with an error now fails the build.</summary>
        static int BrokenShaders(BuildReport report)
        {
            var bad = new HashSet<string>();
            foreach (var step in report.steps)
                foreach (var m in step.messages)
                    if (m.type != LogType.Log && m.type != LogType.Warning && m.content.Contains("Shader error in")) bad.Add(m.content);
            foreach (var guid in AssetDatabase.FindAssets("t:Shader", new[] { "Assets" }))
            {
                string path = AssetDatabase.GUIDToAssetPath(guid);
                var shader = AssetDatabase.LoadAssetAtPath<Shader>(path);
                if (shader == null) continue;
                foreach (var m in ShaderUtil.GetShaderMessages(shader))
                    if (m.severity == UnityEditor.Rendering.ShaderCompilerMessageSeverity.Error)
                        bad.Add($"{path}({m.line}): {m.message} (on {m.platform})");
            }
            foreach (var line in bad) Debug.LogError("[Ranch] shader FAIL: " + line);
            Debug.Log($"[Ranch] shader check: {bad.Count} broken");
            return bad.Count;
        }

        /// <summary>Everything the platforms share before the player is built: the generated scene, the stills
        /// this build asks for, the memory report and the land streaming step. Returns the scene's path.</summary>
        /// <summary>The project keeps no settings file, so Unity starts each build with its old default, where pictures are lit
        /// by their screen numbers (gamma). ConfigurePlayer switched to real light (linear) only after every still was drawn
        /// and every picture baked, so up to build 3766 the stills showed deeper shade and stronger color than any device
        /// does, and shader tests on a color's share of blue (the grass past the last tuft) failed in them (B1984).</summary>
        static void TrueColors()
        {
            var was = QualitySettings.activeColorSpace;
            PlayerSettings.colorSpace = ColorSpace.Linear;
            Debug.Log($"[Ranch] colors: {was} before, {QualitySettings.activeColorSpace} for the scene and its stills ({SystemInfo.graphicsDeviceType})");
            if (QualitySettings.activeColorSpace != ColorSpace.Linear) Debug.LogWarning("[Ranch] colors: the stills do NOT match the devices, which draw in linear light");
        }

        static string PrepareScene()
        {
            TrueColors();
            string shot = Arg("-ranchScreenshot") ?? "../build/screenshots/ranch-editor.png";

            Economy.EditorTools.ShopPictures.Prepare();           // before any still shows a shop (B1727)
            World.EditorTools.WorldBuilder.DeferShots = true;     // world stills after the scene is saved (B809)
            string scene;
            try { scene = RanchSceneBuilder.Build(); }
            finally { World.EditorTools.WorldBuilder.DeferShots = false; }
            try { World.EditorTools.WorldBuilder.RunQueuedShots(scene); }
            catch (Exception e) { Debug.LogWarning("[World] stills failed: " + e); }
            try
            {
                Screenshot(scene, shot, 1920, 1080);
                HorseShots(scene, Path.GetDirectoryName(Path.GetFullPath(shot)));
                try { BreedShots(scene, Path.GetDirectoryName(Path.GetFullPath(shot))); }      // every breed in every coat (B477)
                catch (Exception e) { Debug.LogWarning("[Ranch] breed stills failed: " + e.Message); }
                try { Breeds.EditorTools.LineupShots.Shots(scene, Path.GetDirectoryName(Path.GetFullPath(shot)), Render); }   // B1515
                catch (Exception e) { Debug.LogWarning("[Breeds] lineup stills failed: " + e); }
                try { Creator.EditorTools.CreatorShots.Shots(Path.GetDirectoryName(Path.GetFullPath(shot))); }   // B225
                catch (Exception e) { Debug.LogWarning("[Creator] shots failed: " + e); }
                EditorSceneManager.OpenScene(scene, OpenSceneMode.Single);
                RanchSceneBuilder.RundownShots(Path.GetDirectoryName(Path.GetFullPath(shot)), (cam, path) => Render(cam, path, 1280, 720));
                try { RanchSceneBuilder.NoticeBoardShots(Path.GetDirectoryName(Path.GetFullPath(shot)), (cam, path) => Render(cam, path, 1280, 720)); }   // B235
                catch (Exception e) { Debug.LogWarning("[Ranch] notice board shots failed: " + e); }
                try { HorseChapter.UiLook.EditorTools.HudShots.Shots(Path.GetDirectoryName(Path.GetFullPath(shot))); }   // on-screen HUD at device sizes (B703)
                catch (HorseChapter.UiLook.EditorTools.HudShots.HudOverflowException) { throw; }     // a label wider than its button fails the build (B705)
                catch (Exception e) { Debug.LogWarning("[HUD] shots failed: " + e); }
                Fresh(scene);
                try { Backlog.EditorTools.BacklogShots.Shots(Path.GetDirectoryName(Path.GetFullPath(shot)), (cam, path) => Render(cam, path, 1280, 720)); }   // B244
                catch (Exception e) { Debug.LogWarning("[Backlog] shots failed: " + e); }
                Fresh(scene);
                try { Economy.EditorTools.EconomyBuild.Shots(Path.GetDirectoryName(Path.GetFullPath(shot)), (cam, path) => Render(cam, path, 1280, 720)); }   // B80, B82, B46
                catch (Exception e) { Debug.LogWarning("[Economy] shots failed: " + e); }
                Fresh(scene);
                try { Training.EditorTools.TrainingBuild.Shots(Path.GetDirectoryName(Path.GetFullPath(shot)), (cam, path) => Render(cam, path, 1280, 720)); }   // B501, B502
                catch (Exception e) { Debug.LogWarning("[Training] shots failed: " + e); }
                Fresh(scene);
                try { Jobs.EditorTools.JobsBuild.Shots(Path.GetDirectoryName(Path.GetFullPath(shot)), (cam, path) => Render(cam, path, 1280, 720)); }   // B748
                catch (Exception e) { Debug.LogWarning("[Jobs] shots failed: " + e); }
                Fresh(scene);
                try { Pets.EditorTools.PetsBuild.Shots(Path.GetDirectoryName(Path.GetFullPath(shot)), (cam, path) => Render(cam, path, 1280, 720)); }   // B1718
                catch (Exception e) { Debug.LogWarning("[Pets] shots failed: " + e); }
                Fresh(scene);
                try { Theater.EditorTools.TheaterBuild.Shots(Path.GetDirectoryName(Path.GetFullPath(shot)), (cam, path) => Render(cam, path, 1280, 720)); }   // B731
                catch (Exception e) { Debug.LogWarning("[Theater] shots failed: " + e); }
                Fresh(scene);
                try { Rider.EditorTools.RiderShots.Shots(Path.GetDirectoryName(Path.GetFullPath(shot)), (cam, path) => Render(cam, path, 1280, 720)); }   // B78
                catch (Exception e) { Debug.LogWarning("[Rider] season shots failed: " + e); }
                Fresh(scene);
                try { CameraView.EditorTools.ViewShots.Shots(scene, Path.GetDirectoryName(Path.GetFullPath(shot)), (cam, path) => Render(cam, path, 1280, 720)); }   // B560-B562
                catch (Exception e) { Debug.LogWarning("[View] camera shots failed: " + e); }
                Fresh(scene);
                // People thread's posed stills (walk, talk, idle), by reflection so this builds before their class lands.
                try
                {
                    string peopleDir = Path.GetDirectoryName(Path.GetFullPath(shot));
                    Type peopleShots = null;
                    foreach (var asm in AppDomain.CurrentDomain.GetAssemblies())
                    {
                        peopleShots = asm.GetType("People.EditorTools.PeopleShots");
                        if (peopleShots != null) break;
                    }
                    peopleShots?.GetMethod("Shots")?.Invoke(null, new object[] { peopleDir, (Action<Camera, string>)((cam, path) => Render(cam, path, 1280, 720)) });
                }
                catch (Exception e) { Debug.LogWarning("[People] shots failed: " + e); }
                Fresh(scene);
                try { Travelers.EditorTools.TravelerShots.Shots(Path.GetDirectoryName(Path.GetFullPath(shot)), (cam, path) => Render(cam, path, 1280, 720)); }   // B790
                catch (Exception e) { Debug.LogWarning("[Travelers] shots failed: " + e); }
                Fresh(scene);
                try { CityLife.EditorTools.CityLifeBuild.Shots(Path.GetDirectoryName(Path.GetFullPath(shot)), (cam, path) => Render(cam, path, 1280, 720)); }   // B1050-B1053
                catch (Exception e) { Debug.LogWarning("[CityLife] shots failed: " + e); }
                try { CityLife.EditorTools.CityLifeBuild.SidewalkShots(Path.GetDirectoryName(Path.GetFullPath(shot)), (cam, path) => Render(cam, path, 1280, 720)); }   // B2039, B2041
                catch (Exception e) { Debug.LogWarning("[CityLife] sidewalk shots failed: " + e); }
            }
            catch (HorseChapter.UiLook.EditorTools.HudShots.HudOverflowException) { throw; }   // HUD layout checks fail the build (B705, B709, B1232)
            catch (Exception e)
            {
                Debug.LogWarning("[Ranch] screenshot failed: " + e);
            }

            Fresh(scene);
            // Bright style prototype (B440, unity/Assets/Style): its sky material and before/after stills, by
            // reflection so the build works without that folder. It leaves the scene and materials as they were.
            try
            {
                Type styleShots = null;
                foreach (var asm in AppDomain.CurrentDomain.GetAssemblies())
                {
                    styleShots = asm.GetType("Style.EditorTools.StyleShots");
                    if (styleShots != null) break;
                }
                styleShots?.GetMethod("Run")?.Invoke(null, new object[] { scene, Path.GetDirectoryName(Path.GetFullPath(shot)), (Action<Camera, string>)((cam, path) => Render(cam, path, 1600, 900)) });
            }
            catch (Exception e) { Debug.LogWarning("[Style] skipped: " + e); }

            // Every shop and landmark at 3 AM and at 1 PM: shut and signed CLOSED, then open (B1736, B1749).
            Economy.EditorTools.ClosedCheck.Run(scene, Path.GetDirectoryName(Path.GetFullPath(shot)), (cam, path) => Render(cam, path, 1600, 900));

            MemoryReport();
            FreeEditorMemory("after the stills");
            // Static batching off and far places' meshes moved to Resources (B800-B802), before the land is streamed,
            // so the check stills of a place stand on its ground.
            try { RanchMemoryBuild.Prepare(scene, Path.GetDirectoryName(Path.GetFullPath(shot)), (cam, path) => Render(cam, path, 1280, 720)); }
            catch (Exception e) { Debug.LogWarning("[Memory] memory steps skipped: " + e); }
            FreeEditorMemory("after the memory steps");
            // Far land loads only near the player (B540). Last, after every still.
            try { RanchTileStream.Prepare(scene); }
            catch (Exception e) { Debug.LogWarning("[Ranch] land streaming skipped: " + e); }

            // Let go of everything the scene builders and stills loaded before the player is built (B809: the CI
            // container peaked at 12.97 of 13 GB in the player build, with about 9.6 GB still held from building
            // the scene). BuildPlayer opens the saved scene again by itself.
            FreeEditorMemory("before the player build");
            // Every landmark on the map can be entered (B1438): a building the world's enter check found no way into
            // fails the build, after every still is made so the run still shows them.
            // Sign lettering keeps its full size on every device (B1453).
            var blur = World.EditorTools.WorldImportRules.SignTextureFailures();
            if (blur.Count > 0)
                throw new Exception($"[World] {blur.Count} sign texture(s) would blur: " + string.Join("; ", blur));
            // The opening's pictures and the rider's clothes keep their detail when memory runs short (B1694).
            var soft = Opening.EditorTools.OpeningImportRules.BlurFailures();
            if (soft.Count > 0)
                throw new Exception($"[Opening] {soft.Count} texture(s) would blur: " + string.Join("; ", soft));
            // Shop pictures are screen art: never a blurry small copy (B1727).
            var small = Economy.EditorTools.ShopPictures.Failures();
            if (small.Count > 0)
                throw new Exception($"[Economy] {small.Count} shop picture(s) would blur: " + string.Join("; ", small));
            // Nothing of the ranch's is left without its material (B1763: the neighbors' farmhouses had flat brown rooms).
            if (RanchSceneBuilder.Unpainted.Count > 0)
                throw new Exception($"[Ranch] {RanchSceneBuilder.Unpainted.Count} part(s) without a material: " + string.Join("; ", RanchSceneBuilder.Unpainted));
            // Ribbons, bought clothes and family pages come back whole from the save (B1765, B1766).
            string lost = SavedTextCheck.Run();
            if (lost != null) throw new Exception("[Ranch] saved text check: " + lost);
            Debug.Log("[Ranch] saved text check: ribbons and long text are kept");
            // Never hand over a game without its world (B1676).
            if (World.EditorTools.WorldBuilder.BuildFailure != null)
                throw new Exception("[World] the world was not built: " + World.EditorTools.WorldBuilder.BuildFailure);
            var shut = World.EditorTools.WorldBuilder.EnterFailures;
            if (shut.Count > 0)
                throw new Exception($"[World] {shut.Count} landmark(s) can't be entered: " + string.Join("; ", shut));
            // No home, shop or landmark stands in water (B1668).
            var wet = World.EditorTools.WorldBuilder.WaterFailures;
            if (wet.Count > 0)
                throw new Exception($"[World] {wet.Count} building(s) stand in water: " + string.Join("; ", wet));
            // Every place on the map can be traveled to (B1495).
            var cut = World.EditorTools.WorldBuilder.TravelFailures;
            if (cut.Count > 0)
                throw new Exception($"[World] {cut.Count} map place(s) can't be traveled to: " + string.Join("; ", cut));
            // The Observation Tower's lift goes up and comes down again (B1520).
            var lift = World.EditorTools.WorldBuilder.LiftFailures;
            if (lift.Count > 0)
                throw new Exception("[World] the Observation Tower's lift fails: " + string.Join("; ", lift));
            // The timber lookout towers can be climbed, and nobody gets over the railing (B1705).
            var climb = World.EditorTools.WorldBuilder.TowerFailures;
            if (climb.Count > 0)
                throw new Exception("[World] a lookout tower can't be climbed: " + string.Join("; ", climb));
            // Closed shops and landmarks keep the player out and say CLOSED (B1736, B1749).
            var ajar = Economy.EditorTools.ClosedCheck.Failures;
            if (ajar.Count > 0)
                throw new Exception($"[Economy] {ajar.Count} fault(s) at closed or open doors: " + string.Join("; ", ajar));
            // Nothing on the floor of the barn's tack room or food room stands in a wall (B1939).
            if (RanchSceneBuilder.GoodsInWalls.Count > 0)
                throw new Exception($"[Backlog] {RanchSceneBuilder.GoodsInWalls.Count} of the barn rooms' goods stand in a wall: " + string.Join("; ", RanchSceneBuilder.GoodsInWalls));
            // Nobody stands about on a city street's asphalt (B1451).
            var street = CityLife.EditorTools.CityLifeBuild.StreetStanders;
            if (street.Count > 0)
                throw new Exception($"[CityLife] {street.Count} person(s) stand on a city street: " + string.Join("; ", street));
            return scene;
        }

        /// <summary>
        /// Opens the saved scene again between groups of stills, once a still was drawn since the last open (B809).
        /// What a group's cameras drew (terrain caches, grown grass, characters posed for it) stays in graphics memory
        /// until the scene closes: the full set climbed to 23 GB with swap after the world stills in run 51690764899.
        /// Each group starts from the scene as saved, as the first ones already did.
        /// </summary>
        static int freshAt = -1;

        static void Fresh(string scene)
        {
            if (ShotMemory.Rendered == freshAt) return;
            freshAt = ShotMemory.Rendered;
            try
            {
                EditorSceneManager.OpenScene(scene, OpenSceneMode.Single);
                EditorUtility.UnloadUnusedAssetsImmediate(true);
                GC.Collect();
                Debug.Log($"[Memory] scene opened again after {freshAt} stills");
            }
            catch (Exception e) { Debug.LogWarning("[Memory] scene reopen skipped: " + e.Message); }
        }

        /// <summary>Closes the open scene and frees every asset nothing still uses, then logs the editor's memory
        /// (B809). Statics that scripts hold are kept as roots, so nothing a later step still reads goes away.</summary>
        internal static void FreeEditorMemory(string when)
        {
            try
            {
                long before = UnityEngine.Profiling.Profiler.GetTotalAllocatedMemoryLong() / 1048576;
                AssetDatabase.SaveAssets();
                EditorSceneManager.NewScene(NewSceneSetup.EmptyScene, NewSceneMode.Single);
                EditorUtility.UnloadUnusedAssetsImmediate(true);
                GC.Collect();
                GC.WaitForPendingFinalizers();
                GC.Collect();
                long after = UnityEngine.Profiling.Profiler.GetTotalAllocatedMemoryLong() / 1048576;
                Debug.Log($"[Memory] editor freed {when}: allocated {before} -> {after} MB, managed heap {UnityEngine.Profiling.Profiler.GetMonoHeapSizeLong() / 1048576} MB, " +
                          $"system {GetProcessMb()} MB");
            }
            catch (Exception e) { Debug.LogWarning("[Memory] editor free skipped: " + e.Message); }
        }

        static long GetProcessMb()
        {
            try { return System.Diagnostics.Process.GetCurrentProcess().WorkingSet64 / 1048576; } catch (Exception) { return -1; }
        }

        [MenuItem("Ranch/Save Editor Screenshot")]
        public static void ScreenshotMenu() => Screenshot(RanchSceneBuilder.ScenePath, "../build/screenshots/ranch-editor.png", 1920, 1080);

        public static void Screenshot(string scenePath, string outPath, int width, int height)
        {
            ShaderUtil.allowAsyncCompilation = false;
            EditorSceneManager.OpenScene(scenePath, OpenSceneMode.Single);
            var cam = Camera.main;
            if (cam == null) throw new Exception("no MainCamera in " + scenePath);
            Render(cam, outPath, width, height);
        }

        static void SlopeShots(Camera cam, string dir)
        {
            Ranch.RanchHorse h = null;
            foreach (var hh in UnityEngine.Object.FindObjectsByType<Ranch.RanchHorse>(FindObjectsSortMode.None))
                if (hh.model != null && hh.model.GetComponentInChildren<SkinnedMeshRenderer>() != null) { h = hh; break; }
            if (h == null) return;
            Transform ht = h.transform;
            Vector3 keepPos = ht.position;
            Quaternion keepRot = ht.rotation, keepModel = h.model.localRotation;
            var bones = h.model.GetComponentsInChildren<Transform>(true);
            var rest = new Quaternion[bones.Length];
            for (int i = 0; i < bones.Length; i++) rest[i] = bones[i].localRotation;
            Vector3 spot = keepPos + Vector3.up * 60f;
            ht.SetPositionAndRotation(spot, Quaternion.Euler(0f, 0f, 0f));
            var ramp = GameObject.CreatePrimitive(PrimitiveType.Cube);
            ramp.name = "Slope still ramp";
            var mat = AssetDatabase.LoadAssetAtPath<Material>("Assets/Ranch/Generated/Materials/porch_wood.mat");
            if (mat != null) ramp.GetComponent<Renderer>().sharedMaterial = mat;
            ramp.transform.localScale = new Vector3(8f, 0.3f, 8f);
            try
            {
                foreach (var (label, roll, pitch) in new[] { ("across", 22f, 0f), ("up", 0f, -16f) })
                {
                    // The ramp's top face passes through the horse's feet; the body tilts with an up-slope as in play.
                    ramp.transform.rotation = Quaternion.Euler(pitch, 0f, roll);          // negative pitch: the front is higher
                    ramp.transform.position = spot - ramp.transform.up * 0.15f;
                    for (int i = 0; i < bones.Length; i++) bones[i].localRotation = rest[i];
                    h.model.localRotation = Quaternion.Euler(pitch, 0f, 0f);      // after the reset (the list holds the model too)
                    Physics.SyncTransforms();
                    cam.fieldOfView = 40f;
                    Vector3 eye = label == "across" ? spot + Vector3.forward * 4.2f + Vector3.up * 0.7f : spot + Vector3.right * 4.6f + Vector3.up * 0.8f;
                    cam.transform.position = eye;
                    cam.transform.LookAt(spot + Vector3.up * 0.55f);
                    Render(cam, Path.Combine(dir, $"ranch-slope-{label}-before.png"), 1280, 720);
                    if (!Ranch.RanchHoofIK.PoseNow(h.gameObject)) { Debug.LogWarning("[Ranch] slope stills: no legs found"); break; }
                    Render(cam, Path.Combine(dir, $"ranch-slope-{label}-after.png"), 1280, 720);
                }
            }
            finally
            {
                UnityEngine.Object.DestroyImmediate(ramp);
                var ik = h.GetComponent<Ranch.RanchHoofIK>();
                if (ik != null) UnityEngine.Object.DestroyImmediate(ik);
                for (int i = 0; i < bones.Length; i++) bones[i].localRotation = rest[i];
                h.model.localRotation = keepModel;
                ht.SetPositionAndRotation(keepPos, keepRot);
                Physics.SyncTransforms();
            }
        }

        // Length in seconds of the horse's RunStop clip (B1000), 2 s when it can't be found.
        static float HaltClipLength(Animator a)
        {
            if (a.runtimeAnimatorController != null)
                foreach (var c in a.runtimeAnimatorController.animationClips)
                    if (c != null && (c.name == "RunStop" || c.name.EndsWith("|RunStop"))) return c.length;
            return 2f;
        }

        static void Render(Camera cam, string outPath, int width, int height)
        {
            if (!global::Ranch.EditorTools.ShotFilter.Want(outPath)) return;   // only the stills this build asks for (B610)
            global::Ranch.EditorTools.ShotDepth.Steady(cam);                       // walls no longer cover what is set into them (B2261)
            var canvas = global::Ranch.EditorTools.ShotMemory.Canvas(cam, width, height);
            var street = CityLife.EditorTools.CityLifeBuild.StreetLight(cam);      // the day fill among the city's buildings (B2132)
            global::Ranch.EditorTools.ShotMemory.MatchFill();
            var snow = global::Rider.SnowCaps.Still(cam);                            // on the rails in winter (B2338)
            for (int pass = 0; pass < 2; pass++)
            {
                var request = new RenderPipeline.StandardRequest { destination = canvas };
                if (RenderPipeline.SupportsRenderRequest(cam, request))
                {
                    RenderPipeline.SubmitRenderRequest(cam, request);
                }
                else
                {
                    cam.targetTexture = canvas;
                    cam.Render();
                    cam.targetTexture = null;
                }
            }
            street();
            if (snow != null) UnityEngine.Object.DestroyImmediate(snow);
            global::Ranch.EditorTools.ShotDepth.Release();

            var rt = global::Ranch.EditorTools.ShotMemory.Develop(canvas);
            var prev = RenderTexture.active;
            RenderTexture.active = rt;
            var tex = global::Ranch.EditorTools.ShotMemory.Readback(width, height);
            tex.ReadPixels(new Rect(0, 0, width, height), 0, 0);
            tex.Apply();
            RenderTexture.active = prev;

            string full = Path.GetFullPath(outPath);
            Directory.CreateDirectory(Path.GetDirectoryName(full));
            File.WriteAllBytes(full, tex.EncodeToPNG());
            global::Ranch.EditorTools.ShotMemory.After(rt, full);
            Debug.Log($"[Ranch] screenshot {width}x{height} -> {full} ({SystemInfo.graphicsDeviceType})");
        }

        /// <summary>Two close-ups of every horse, to check the import, scale and materials.</summary>
        /// <summary>
        /// What the loaded game holds in memory, by kind, with the largest items (B328). Written to the build log
        /// so the iPad's memory can be reasoned about without a device: everything loaded here is loaded on the
        /// device too (textures at full size, before the small-device cut).
        /// </summary>
        /// <summary>Head carriage stills (user, Dec 23: "Horse head still at weird angles"): the first ranch horse seen
        /// from the front, posed by each clip at the moment the old idle turned the head furthest (1.4 s), and in the
        /// walk and gallop. ranch-head-idle-old shows the model's own idle, for comparison.</summary>
        /// <summary>Sitting down (B1439): which chairs and benches in the game can be sat on (named as seats, with a
        /// collider), logged by name, and the seated view from a few of them.</summary>
        static void SeatShots(Camera cam, string dir)
        {
            try
            {
                var player = UnityEngine.Object.FindFirstObjectByType<Ranch.RanchPlayer>();
                if (player == null || player.view == null) return;
                var seats = new List<Transform>();
                var names = new Dictionary<string, int>();
                int noCollider = 0;
                foreach (var t in UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsInactive.Exclude, FindObjectsSortMode.InstanceID))
                {
                    if (!Ranch.RanchPlayer.SeatNamed(t.name)) continue;
                    if (t.parent != null && Ranch.RanchPlayer.SeatNamed(t.parent.name)) continue;     // count each seat once
                    if (t.GetComponentInParent<Ranch.RanchHorse>() != null) continue;
                    if (t.GetComponentInChildren<Collider>() == null) { noCollider++; continue; }
                    seats.Add(t);
                    string key = System.Text.RegularExpressions.Regex.Replace(t.name, @"[\s_\-]*\(?\d+\)?$", "");
                    names[key] = names.TryGetValue(key, out int k) ? k + 1 : 1;
                }
                var list = new List<string>();
                foreach (var kv in names) list.Add(kv.Key + " x" + kv.Value);
                list.Sort();
                Debug.Log($"[Ranch] seats you can sit on: {seats.Count} ({string.Join(", ", list)}); named seats without a collider: {noCollider}");
                Physics.SyncTransforms();
                var body = player.GetComponent<CharacterController>();
                Vector3 keepPos = player.transform.position;
                Quaternion keepRot = player.transform.rotation;
                var cc = player.view.GetComponent<Camera>();
                // The eye rides on the player while on foot; earlier stills (riding ones) may have left it loose in the
                // world, where sitting only moves its height and the still looked out from wherever it was left.
                Transform keepViewParent = player.view.parent;
                Vector3 keepViewLocal = player.view.localPosition;
                Quaternion keepViewRot = player.view.localRotation;
                Debug.Log($"[Ranch] seat stills: the eye was on {(keepViewParent != null ? keepViewParent.name : "nothing")} at {keepViewLocal:0.00}");
                player.view.SetParent(player.transform, false);
                player.view.localPosition = new Vector3(0f, 1.6f, 0f);
                player.view.localRotation = Quaternion.identity;
                var used = new HashSet<string>();
                int shot = 0;
                foreach (var seat in seats)
                {
                    if (shot >= 4) break;
                    string key = System.Text.RegularExpressions.Regex.Replace(seat.name, @"[\s_\-]*\(?\d+\)?$", "").ToLowerInvariant();
                    if (used.Contains(key)) continue;
                    Bounds b = default;
                    bool any = false;
                    foreach (var r in seat.GetComponentsInChildren<Renderer>()) { if (!any) { b = r.bounds; any = true; } else b.Encapsulate(r.bounds); }
                    if (!any) continue;
                    bool sat = false;
                    foreach (var axis in new[] { seat.forward, -seat.forward, seat.right, -seat.right })
                    {
                        Vector3 a = new Vector3(axis.x, 0f, axis.z).normalized;
                        float reach = Mathf.Abs(Vector3.Dot(b.extents, new Vector3(Mathf.Abs(a.x), 0f, Mathf.Abs(a.z))));
                        Vector3 stand = new Vector3(b.center.x, b.min.y, b.center.z) + a * (reach + 0.55f);
                        if (body != null) body.enabled = false;
                        player.transform.SetPositionAndRotation(stand, Quaternion.LookRotation(-a, Vector3.up));
                        Physics.SyncTransforms();
                        if (player.SitForStill()) { sat = true; break; }
                    }
                    if (!sat) continue;
                    used.Add(key);
                    cam.fieldOfView = cc != null ? cc.fieldOfView : 60f;
                    cam.transform.SetPositionAndRotation(player.view.position, player.view.rotation);
                    Render(cam, Path.Combine(dir, $"ranch-sit-{shot}-{key.Replace(' ', '-')}.png"), 1280, 720);
                    Debug.Log($"[Ranch] seat still {shot}: {seat.name} at {seat.position}, eye {player.view.position.y - player.transform.position.y:0.00} m over the floor");
                    player.StandForStill();
                    shot++;
                }
                // Seats built into bigger models (B1444): a Grand Hotel sofa, a City Horse Market bench and stand, a
                // theater seat, a café chair.
                var spots = UnityEngine.Object.FindObjectsByType<global::World.SeatSpot>(FindObjectsInactive.Exclude, FindObjectsSortMode.InstanceID);
                Debug.Log($"[Ranch] sit points in bigger models: {spots.Length}");
                foreach (var (model, label, wantBack) in new[] { ("Shop_Hotel", "hotel-sofa", true), ("LM_HorseMarket", "horse-market-bench", true),
                                                                  ("LM_HorseMarket", "horse-market-stand", false), ("TheaterHall", "theater-seat", true),
                                                                  ("Shop_Cal", "cafe-chair", true) })
                {
                    // the seat of that kind with the most open view ahead, so the still shows the room from it
                    global::World.SeatSpot pick = null;
                    float open = -1f;
                    foreach (var s in spots)
                    {
                        if (s.model == null || s.model.name != model || s.back != wantBack || !s.Free) continue;
                        if (s.transform.position.y - s.height < s.model.position.y - 0.5f) continue;   // the theater's pit
                        Vector3 sf = s.transform.forward; sf.y = 0f;
                        float free = Physics.Raycast(s.transform.position + Vector3.up * 0.8f, sf.normalized, out RaycastHit sh, 8f,
                                                     ~0, QueryTriggerInteraction.Ignore) ? sh.distance : 8f;
                        if (free > open + 0.01f) { open = free; pick = s; }
                        if (open >= 8f) break;
                    }
                    if (pick == null) { Debug.Log($"[Ranch] seat still {label}: no sit point in {model}"); continue; }
                    Vector3 face = pick.transform.forward; face.y = 0f; face.Normalize();
                    Vector3 floor = pick.transform.position - Vector3.up * pick.height;
                    if (body != null) body.enabled = false;
                    player.transform.SetPositionAndRotation(floor + face * 0.7f, Quaternion.LookRotation(-face, Vector3.up));
                    player.view.localPosition = new Vector3(0f, 1.6f, 0f);           // an earlier still may have moved the eye back
                    Physics.SyncTransforms();
                    if (!player.SitForStill()) { Debug.Log($"[Ranch] seat still {label}: Sit found nothing at {pick.transform.position}"); continue; }
                    cam.fieldOfView = cc != null ? cc.fieldOfView : 60f;
                    cam.transform.SetPositionAndRotation(player.view.position, player.view.rotation);
                    Render(cam, Path.Combine(dir, $"ranch-sit-{label}.png"), 1280, 720);
                    Debug.Log($"[Ranch] seat still {label}: {model} at {pick.transform.position}, eye {player.view.position.y - player.transform.position.y:0.00} m over the floor, " +
                              $"eye at {player.view.position:0.00}, player at {player.transform.position:0.00}, view local {player.view.localPosition:0.00} on {(player.view.parent != null ? player.view.parent.name : "-")}");
                    // what the seated eye looks at first: anything drawn within 3 m straight ahead
                    var look = new Ray(player.view.position, player.view.forward);
                    var ahead = new List<string>();
                    foreach (var r in UnityEngine.Object.FindObjectsByType<Renderer>(FindObjectsSortMode.None))
                        if (r.enabled && r.bounds.IntersectRay(look, out float dist) && dist < 3f && (r.bounds.center - look.origin).sqrMagnitude < 2500f)
                            ahead.Add($"{r.name} {dist:0.00} m ({r.bounds.size.x:0.0} x {r.bounds.size.y:0.0} x {r.bounds.size.z:0.0})");
                    Debug.Log($"[Ranch] seat still {label} looks {player.view.forward} at: {string.Join("; ", ahead)}");
                    // the model's own boxes round the seat, to see that the seat sits where its furniture is
                    var near = new List<string>();
                    foreach (var bc in pick.model.GetComponentsInChildren<BoxCollider>())
                    {
                        Vector3 c = bc.bounds.center;
                        if ((c - pick.transform.position).sqrMagnitude < 9f)
                            near.Add($"{c - pick.model.position:0.00} size {bc.bounds.size:0.00}");
                    }
                    var frame = pick.transform.parent != null ? pick.transform.parent.parent : null;
                    Debug.Log($"[Ranch] seat still {label}: seat at {pick.transform.position - pick.model.position:0.00} from the model, frame {(frame != null ? frame.name : "-")} " +
                              $"{(frame != null ? (frame.position - pick.model.position).ToString("0.00") + " " + frame.rotation.eulerAngles.ToString("0") : "")}; its boxes within 3 m: {string.Join("; ", near)}");
                    // From the shop's door, as the shop stills look in, with a red marker on the seat, so it shows where
                    // the seat is in the room.
                    string doorKey = model == "Shop_Hotel" ? "Hotel" : model == "Shop_Cal" ? "Cal" : null;
                    var door = doorKey == null ? null : UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsInactive.Include, FindObjectsSortMode.None)
                        .FirstOrDefault(t => t.name.StartsWith("ShopDoor ") && t.name.Contains(doorKey));
                    if (door != null)
                    {
                        var mark = GameObject.CreatePrimitive(PrimitiveType.Cube);
                        mark.name = "Seat still marker";
                        UnityEngine.Object.DestroyImmediate(mark.GetComponent<Collider>());
                        mark.transform.position = pick.transform.position + Vector3.up * 0.15f;
                        mark.transform.localScale = Vector3.one * 0.3f;
                        var mm = new Material(Shader.Find("Universal Render Pipeline/Unlit")); mm.color = Color.red;
                        mark.GetComponent<Renderer>().sharedMaterial = mm;
                        var dfwd = door.forward;
                        var dc = door.position - dfwd * 6.5f;
                        var dp = dc + dfwd * 3.9f + Vector3.up * 1.8f;
                        cam.transform.position = dp;
                        cam.transform.rotation = Quaternion.LookRotation(pick.transform.position - dp);
                        Render(cam, Path.Combine(dir, $"ranch-sit-{label}-room.png"), 1280, 720);
                        UnityEngine.Object.DestroyImmediate(mark);
                        Debug.Log($"[Ranch] seat still {label}: door {door.name} at {door.position}, seat {pick.transform.position}, renderers of the model on: " +
                                  string.Join(", ", pick.model.GetComponentsInChildren<Renderer>(true).Take(6).Select(r => $"{r.name} {r.enabled}/{r.gameObject.activeInHierarchy} {r.bounds.min:0.0}..{r.bounds.max:0.0}")));
                    }
                    // and from over the shoulder, so the seat and the room round it show
                    cam.transform.position = player.view.position - face * 1.6f + Vector3.up * 0.9f;
                    cam.transform.LookAt(player.view.position + face * 1.5f - Vector3.up * 0.6f);
                    Render(cam, Path.Combine(dir, $"ranch-sit-{label}-behind.png"), 1280, 720);
                    player.StandForStill();
                }
                if (body != null) body.enabled = false;
                player.transform.SetPositionAndRotation(keepPos, keepRot);
                if (body != null) body.enabled = true;
                player.view.SetParent(keepViewParent, false);
                player.view.localPosition = keepViewLocal;
                player.view.localRotation = keepViewRot;
            }
            catch (Exception e) { Debug.LogWarning("[Ranch] seat stills failed: " + e); }
        }

        static void HeadShots(Camera cam, string dir)
        {
            try
            {
                Ranch.RanchHorse horse = null;
                foreach (var h in UnityEngine.Object.FindObjectsByType<Ranch.RanchHorse>(FindObjectsSortMode.InstanceID))
                    if (!h.wild) { horse = h; break; }
                if (horse == null) return;
                var anim = horse.GetComponentInChildren<Animator>(true);
                if (anim == null || anim.runtimeAnimatorController == null) return;
                foreach (var smr in horse.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.forceMatrixRecalculationPerRender = true;
                var clips = anim.runtimeAnimatorController.animationClips;
                AnimationClip Find(string end) { foreach (var c in clips) if (c != null && (c.name.EndsWith(end) || "|" + c.name == end)) return c; return null; }
                Transform t = horse.transform;
                // Which horse this is and how high it stands over what is under it: the stills use whichever horse comes
                // first, so two builds can show different spots.
                string under = "";
                foreach (var hit in Physics.RaycastAll(t.position + Vector3.up * 1.5f, Vector3.down, 6f, ~0, QueryTriggerInteraction.Ignore))
                    if (!hit.transform.IsChildOf(t)) under += $" {hit.collider.name} {t.position.y - hit.point.y:0.00} m below;";
                var land = Terrain.activeTerrain;
                if (land != null) under += $" active terrain {t.position.y - land.SampleHeight(t.position) - land.transform.position.y:0.00} m below;";
                Debug.Log($"[Ranch] head stills: horse {horse.name} at {t.position}, over:{under}");
                cam.fieldOfView = 34f;
                cam.transform.position = t.position + t.forward * 5.2f + Vector3.up * 1.7f + t.right * 1.2f;
                cam.transform.LookAt(t.position + t.forward * 1.0f + Vector3.up * 1.4f);
                foreach (var (file, clip, at) in new[] {
                    ("idle-old", Ranch.EditorTools.RanchSceneBuilder.HorseClip("PaintHorse", "Idle"), 1.4f), ("idle", Find("_IdleCalm"), 1.4f), ("idle-late", Find("_IdleCalm"), 4.6f),
                    ("walk", Find("|Walk"), 0.3f), ("gallop", Find("|Gallop"), 0.2f) })
                {
                    if (clip == null) { Debug.LogWarning("[Ranch] head still: no clip for " + file); continue; }
                    clip.SampleAnimation(anim.gameObject, at);
                    Render(cam, Path.Combine(dir, $"ranch-head-{file}.png"), 1280, 720);
                }
                // Turned out (B1332): the Buck clip from the side, through the kick.
                var buckClip = Find("_BuckBig") ?? Find("|Buck");
                var buckOld = Ranch.EditorTools.RanchSceneBuilder.HorseClip("PaintHorse", "Buck");
                if (buckClip != null)
                {
                    cam.transform.position = t.position + t.right * 7.5f + Vector3.up * 1.6f;
                    cam.transform.LookAt(t.position + Vector3.up * 1.1f);
                    foreach (var (file, f) in new[] { ("start", 0.2f), ("kick", 0.45f), ("land", 0.7f), ("f50", 0.5f), ("f55", 0.55f), ("f60", 0.6f), ("f65", 0.65f), ("f80", 0.8f) })
                    {
                        buckClip.SampleAnimation(anim.gameObject, buckClip.length * f);
                        Render(cam, Path.Combine(dir, $"ranch-head-buck-{file}.png"), 1280, 720);
                        if (buckOld == null || buckOld == buckClip) continue;
                        buckOld.SampleAnimation(anim.gameObject, buckOld.length * f);
                        Render(cam, Path.Combine(dir, $"ranch-head-buck-old-{file}.png"), 1280, 720);
                    }
                    cam.transform.position = t.position + t.forward * 5.2f + Vector3.up * 1.7f + t.right * 1.2f;
                    cam.transform.LookAt(t.position + t.forward * 1.0f + Vector3.up * 1.4f);
                    Debug.Log($"[Ranch] buck clip {buckClip.name}: {buckClip.length:0.00} s");
                }
                // The face close up (B656): eyes open, a blink, and ears laid back as at a gallop.
                Transform headBone = null;
                foreach (var b in horse.GetComponentsInChildren<Transform>(true)) if (b.name.StartsWith("BN_Head_00")) { headBone = b; break; }
                var calm = Find("_IdleCalm");
                if (headBone != null && calm != null)
                {
                    var face = horse.GetComponent<Ranch.RanchHorseFace>();
                    bool added = face == null;
                    if (added) face = horse.gameObject.AddComponent<Ranch.RanchHorseFace>();
                    foreach (var (file, shut, earsBack, turn) in new[] { ("face-open", 0f, 0f, 0f), ("face-blink", 1f, 0f, 60f), ("face-ears-back", 0f, 1f, 0f) })
                    {
                        calm.SampleAnimation(anim.gameObject, 1.4f);
                        bool posed = face.PoseForStill(shut, earsBack, turn);
                        Vector3 hp = headBone.position;
                        cam.fieldOfView = 24f;
                        cam.transform.position = hp + t.right * 1.25f + t.forward * 0.75f + Vector3.up * 0.15f;
                        cam.transform.LookAt(hp + t.forward * 0.12f - Vector3.up * 0.08f);
                        Render(cam, Path.Combine(dir, $"ranch-head-{file}.png"), 1280, 720);
                        Debug.Log($"[Ranch] face still {file}: posed {posed}");
                    }
                    // Sweat after a hard gallop (B784), beside the dry coat, from the side.
                    cam.fieldOfView = 38f;
                    cam.transform.position = t.position + t.right * 4.6f + Vector3.up * 1.5f + t.forward * 0.4f;
                    cam.transform.LookAt(t.position + Vector3.up * 1.1f);
                    foreach (var (file, amount) in new[] { ("coat-dry", 0f), ("coat-sweat", 1f) })
                    {
                        calm.SampleAnimation(anim.gameObject, 1.4f);
                        face.SweatForStill(amount);
                        Render(cam, Path.Combine(dir, $"ranch-head-{file}.png"), 1280, 720);
                    }
                    // Wet after a swim or a wash (B1004): darker and glossier than sweat, mane and tail too.
                    calm.SampleAnimation(anim.gameObject, 1.4f);
                    face.WetForStill(1f);
                    Render(cam, Path.Combine(dir, "ranch-head-coat-wet.png"), 1280, 720);
                    // Shaking the water off (B1007): the head and neck at the top of two twists, one each way.
                    foreach (var (file, at) in new[] { ("shake-left", 0.18f), ("shake-right", 0.3f) })
                    {
                        calm.SampleAnimation(anim.gameObject, 1.4f);
                        face.ShakeForStill(at);
                        Render(cam, Path.Combine(dir, $"ranch-head-coat-{file}.png"), 1280, 720);
                    }
                    face.RinseSweat();
                    // Hoof dust at a gallop on dry ground (B785), puffs from four strikes along the lane behind the hooves.
                    var dust = UnityEngine.Object.FindFirstObjectByType<Ranch.RanchHoofDust>();
                    if (dust != null)
                    {
                        Vector3 g = t.position;
                        var strikes = new[] { g + t.forward * 0.9f - t.right * 0.15f, g + t.forward * 0.6f + t.right * 0.15f,
                                              g - t.forward * 0.6f - t.right * 0.15f, g - t.forward * 0.9f + t.right * 0.15f };
                        Ranch.RanchHoofDust.PoseForStill(dust, strikes, t.forward, cam);
                        Render(cam, Path.Combine(dir, "ranch-head-hoof-dust.png"), 1280, 720);
                        foreach (Transform p in dust.transform) p.gameObject.SetActive(false);
                    }
                    // Hoof prints in dry dirt (B1001): a walking line of prints behind the horse, the nearest fresh and the
                    // farthest older and fading, seen low and close along the lane.
                    var prints = UnityEngine.Object.FindFirstObjectByType<Ranch.RanchHoofPrints>();
                    if (prints != null)
                    {
                        // The nearest lane to the horse (it stands on grass, where no prints are left).
                        Vector3 pg = t.position, pf = t.forward;
                        if (!Ranch.RanchHoofPrints.FindLane(t.position, 25f, out pg, out pf))
                        { pg = t.position; pf = t.forward; Debug.LogWarning("[Ranch] hoof prints still: no lane near the horse"); }
                        Vector3 pr = Vector3.Cross(Vector3.up, pf);
                        var trail = new Vector3[10];
                        var trailAge = new float[10];
                        for (int pk = 0; pk < trail.Length; pk++)
                        {
                            trail[pk] = pg + pf * (pk * 0.42f) + pr * ((pk % 2 == 0) ? -0.12f : 0.12f);
                            trailAge[pk] = pk * 7f;
                        }
                        cam.fieldOfView = 40f;
                        cam.transform.position = pg - pf * 1.3f + pr * 0.3f + Vector3.up * 0.8f;
                        cam.transform.LookAt(pg + pf * 1.4f);
                        Ranch.RanchHoofPrints.PoseForStill(prints, trail, pf, trailAge, cam);
                        Debug.Log($"[Ranch] hoof prints still at {pg}, along {pf}");
                        Render(cam, Path.Combine(dir, "ranch-head-hoof-prints.png"), 1280, 720);
                        prints.ClearStill();
                    }
                    if (added) UnityEngine.Object.DestroyImmediate(face);
                }
                // Resting a hind leg (B1002): the left hind cocked on its toe and that hip dropped, from the side and
                // behind on the resting side.
                if (calm != null)
                {
                    var rest = horse.GetComponent<Ranch.RanchHorseRest>();
                    bool addedRest = rest == null;
                    if (addedRest) rest = horse.gameObject.AddComponent<Ranch.RanchHorseRest>();
                    calm.SampleAnimation(anim.gameObject, 1.4f);
                    bool posed = rest.PoseForStill(0, out Vector3 toe);
                    float onSide = Vector3.Dot(toe - t.position, t.right) >= 0f ? 1f : -1f;
                    Vector3 hind = t.position - t.forward * 0.55f;
                    // From a little above, so the hooves show over the grass; the same view without the rest beside it.
                    cam.fieldOfView = 34f;
                    cam.transform.position = hind + t.right * (onSide * 2.7f) - t.forward * 1.9f + Vector3.up * 1.7f;
                    cam.transform.LookAt(hind + Vector3.up * 0.4f);
                    Render(cam, Path.Combine(dir, "ranch-head-rest-leg.png"), 1280, 720);
                    // The grass covers the hooves: once more without it, to check the tipped toe meets the ground.
                    var lawns = Terrain.activeTerrains;
                    var drew = new bool[lawns.Length];
                    for (int i = 0; i < lawns.Length; i++) { drew[i] = lawns[i].drawTreesAndFoliage; lawns[i].drawTreesAndFoliage = false; }
                    Render(cam, Path.Combine(dir, "ranch-head-rest-leg-nograss.png"), 1280, 720);
                    for (int i = 0; i < lawns.Length; i++) lawns[i].drawTreesAndFoliage = drew[i];
                    calm.SampleAnimation(anim.gameObject, 1.4f);
                    Render(cam, Path.Combine(dir, "ranch-head-rest-leg-off.png"), 1280, 720);
                    Debug.Log($"[Ranch] rest-leg still: posed {posed}, resting toe {toe - t.position}");
                    if (addedRest) UnityEngine.Object.DestroyImmediate(rest);
                }
            }
            catch (Exception e) { Debug.LogWarning("[Ranch] head stills failed: " + e.Message); }
        }

        static void MemoryReport()
        {
            try
            {
                Report<Texture>("textures");
                Report<Mesh>("meshes");
                Report<AnimationClip>("animation clips");
                Report<AudioClip>("audio clips");
                Report<TerrainData>("terrain data");
                Report<Material>("materials");
                Debug.Log($"[Memory] Unity total allocated {UnityEngine.Profiling.Profiler.GetTotalAllocatedMemoryLong() / 1048576} MB, " +
                          $"reserved {UnityEngine.Profiling.Profiler.GetTotalReservedMemoryLong() / 1048576} MB, " +
                          $"managed heap {UnityEngine.Profiling.Profiler.GetMonoHeapSizeLong() / 1048576} MB, " +
                          $"game objects {Resources.FindObjectsOfTypeAll<GameObject>().Length}, " +
                          $"renderers {UnityEngine.Object.FindObjectsByType<Renderer>(FindObjectsInactive.Include, FindObjectsSortMode.None).Length}, " +
                          $"skinned {UnityEngine.Object.FindObjectsByType<SkinnedMeshRenderer>(FindObjectsInactive.Include, FindObjectsSortMode.None).Length}, " +
                          $"terrains {UnityEngine.Object.FindObjectsByType<Terrain>(FindObjectsInactive.Include, FindObjectsSortMode.None).Length}, " +
                          $"colliders {UnityEngine.Object.FindObjectsByType<Collider>(FindObjectsInactive.Include, FindObjectsSortMode.None).Length}, " +
                          $"lights {UnityEngine.Object.FindObjectsByType<Light>(FindObjectsInactive.Include, FindObjectsSortMode.None).Length}");
            }
            catch (Exception e) { Debug.LogWarning("[Memory] report failed: " + e.Message); }
        }

        static void Report<T>(string kind) where T : UnityEngine.Object
        {
            var all = Resources.FindObjectsOfTypeAll<T>();
            var sized = new System.Collections.Generic.List<(long size, string name)>();
            long total = 0;
            foreach (var o in all)
            {
                if (o == null) continue;
                long b = UnityEngine.Profiling.Profiler.GetRuntimeMemorySizeLong(o);
                total += b;
                string where = AssetDatabase.GetAssetPath(o);
                sized.Add((b, o.name + (string.IsNullOrEmpty(where) ? " (made at run time or in the scene)" : " [" + where + "]")));
            }
            sized.Sort((a, b) => b.size.CompareTo(a.size));
            var top = new System.Text.StringBuilder();
            for (int i = 0; i < Mathf.Min(14, sized.Count); i++) top.Append($"\n[Memory]    {sized[i].size / 1048576f:0.0} MB  {sized[i].name}");
            Debug.Log($"[Memory] {kind}: {all.Length} loaded, {total / 1048576} MB{top}");
        }

        /// <summary>One side-on still of every horse breed in each of its coats ("need to see pictures of all horses",
        /// user, Dec 22, 2026; B477): breed-(breed)-(coat).png. Uses one herd horse per breed, in the scene as
        /// HorseShots left it open; nothing is saved.</summary>
        static void BreedShots(string scenePath, string dir)
        {
            var cam = Camera.main;
            if (cam == null) return;
            Vector3 keepPos = cam.transform.position;
            Quaternion keepRot = cam.transform.rotation;
            float keepFov = cam.fieldOfView;
            cam.fieldOfView = 34f;
            // A wild herd horse first (it has no saddle), then grown before young.
            int Rank(Breeds.HorseBreed b)
            {
                var rh = b.GetComponent<Ranch.RanchHorse>();
                if (rh == null) return 9;
                return (rh.wild ? 0 : 2) + (rh.kind == "colt" || rh.kind == "filly" ? 1 : 0);
            }
            // Grown horses first; a breed whose only herd horse is a young one is shown by that one (B490).
            // One horse per breed, in that order.
            System.Collections.Generic.List<Breeds.HorseBreed> Gather()
            {
                var all = new System.Collections.Generic.List<Breeds.HorseBreed>(UnityEngine.Object.FindObjectsByType<Breeds.HorseBreed>(FindObjectsSortMode.InstanceID));
                all.Sort((a, b) => Rank(a).CompareTo(Rank(b)));
                var seen = new System.Collections.Generic.HashSet<string>();
                var one = new System.Collections.Generic.List<Breeds.HorseBreed>();
                foreach (var b in all)
                    if (b.GetComponent<Ranch.RanchHorse>() != null && !string.IsNullOrEmpty(b.breed) && seen.Add(b.breed)) one.Add(b);
                return one;
            }
            var breedHorses = Gather();
            var order = breedHorses.ConvertAll(b => b.breed);
            bool reopened = false;
            for (int k = 0; k < order.Count; k++)
            {
                // The herds stand all over the world, and every new place a still camera draws stays in graphics
                // memory until the scene closes: the breed stills added 6.6 GB in run 51700178872. So the saved
                // scene is opened again every few breeds (B809).
                if (k > 0 && k % BreedsPerOpen == 0)
                {
                    Fresh(scenePath);
                    reopened = true;
                    cam = Camera.main;
                    if (cam == null) return;
                    cam.fieldOfView = 34f;
                    breedHorses = Gather();
                }
                var hb = breedHorses.Find(b => b.breed == order[k]);
                if (hb == null) { Debug.LogWarning("[Ranch] breed still skipped, not found after reopen: " + order[k]); continue; }
                var horse = hb.GetComponent<Ranch.RanchHorse>();
                // Stand the horse in its idle pose (a still caught mid-stride hides the breed's build), then set the
                // breed's neck, head and tail carriage, which the game applies after the animation each frame.
                try
                {
                    var anim = horse.GetComponentInChildren<Animator>(true);
                    var clips = anim != null && anim.runtimeAnimatorController != null ? anim.runtimeAnimatorController.animationClips : null;
                    AnimationClip idle = null;
                    if (clips != null)
                        foreach (var c in clips)
                            if (c != null && c.name.ToLowerInvariant().Contains("idle")) { idle = c; break; }
                    if (idle != null) idle.SampleAnimation(anim.gameObject, 0f);
                }
                catch (Exception e) { Debug.LogWarning("[Ranch] breed idle pose failed: " + e.Message); }
                try
                {
                    var flags = System.Reflection.BindingFlags.Instance | System.Reflection.BindingFlags.NonPublic;
                    // In the editor a skinned mesh keeps the bone matrices of its last player-loop update, so the
                    // breed's carriage and mane, set by hand below, never reached these stills (found Dec 23, 2026).
                    foreach (var smr in horse.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.forceMatrixRecalculationPerRender = true;
                    typeof(Breeds.HorseBreed).GetMethod("Awake", flags)?.Invoke(hb, null);
                    var before = new Quaternion[hb.bones.Length];
                    for (int i = 0; i < hb.bones.Length; i++) if (hb.bones[i] != null) before[i] = hb.bones[i].localRotation;
                    typeof(Breeds.HorseBreed).GetMethod("LateUpdate", flags)?.Invoke(hb, null);
                    // Diagnostic (B481): which bones the breed edits reach, and how far each one turned.
                    var sb = new System.Text.StringBuilder($"[Breeds] still pose {hb.breed}: {hb.bones.Length} bones;");
                    for (int i = 0; i < hb.bones.Length; i++)
                        if (hb.bones[i] != null)
                            sb.Append($" {hb.bones[i].name} p{(i < hb.pitch.Length ? hb.pitch[i] : 0f):0} s{(i < hb.scale.Length ? hb.scale[i] : 1f):0.00} turned {Quaternion.Angle(before[i], hb.bones[i].localRotation):0.0} scale {hb.bones[i].localScale.x:0.00};");
                    var animr = horse.GetComponentInChildren<Animator>(true);
                    sb.Append($" animator {(animr != null ? animr.enabled + " " + animr.cullingMode : "none")}");
                    Debug.Log(sb.ToString());
                }
                catch (Exception e) { Debug.LogWarning("[Ranch] breed pose failed: " + e.Message); }
                Transform t = horse.transform;
                // Light the side the camera sees: turn the horse so its right side faces the sun (a horse shot from
                // its shaded side came out too dark to see: user, Dec 23). Turned back after its stills.
                Quaternion keepTurn = t.rotation;
                Vector3 toSun = Vector3.ProjectOnPlane(SunDir(), Vector3.up);
                if (toSun.sqrMagnitude > 1e-4f)
                    t.rotation = Quaternion.LookRotation(Quaternion.AngleAxis(-70f, Vector3.up) * toSun.normalized, Vector3.up);
                // Ponies and minis fill the frame too: the camera comes closer to a small horse.
                float dist = 5.4f * Mathf.Clamp(t.localScale.y, 0.6f, 1.3f);
                int coats = horse.coatNames != null ? horse.coatNames.Length : 0;
                for (int c = 0; c < Mathf.Max(1, coats); c++)
                {
                    string coat = coats > 0 ? horse.coatNames[c] : "plain";
                    if (coats > 0) { horse.coatIndex = c; horse.ApplyCoat(); }
                    cam.transform.position = t.position + t.right * dist + Vector3.up * (1.4f * dist / 5.4f) + t.forward * 0.3f;
                    cam.transform.LookAt(t.position + Vector3.up * 1.0f * t.localScale.y);
                    string file = ("breed-" + hb.breed + "-" + coat).ToLowerInvariant().Replace(" ", "");
                    Render(cam, Path.Combine(dir, file + ".png"), 800, 450);
                    if (c == 0)
                    {
                        // The mane falls on the horse's left: a second still from that side (B481).
                        Quaternion rightLit = t.rotation;
                        if (toSun.sqrMagnitude > 1e-4f)
                            t.rotation = Quaternion.LookRotation(Quaternion.AngleAxis(70f, Vector3.up) * toSun.normalized, Vector3.up);
                        cam.transform.position = t.position - t.right * dist + Vector3.up * (1.4f * dist / 5.4f) + t.forward * 0.3f;
                        cam.transform.LookAt(t.position + Vector3.up * 1.0f * t.localScale.y);
                        Render(cam, Path.Combine(dir, file + "-left.png"), 800, 450);
                        t.rotation = rightLit;
                    }
                }
                t.rotation = keepTurn;
            }
            if (reopened) return;                // a freshly opened scene has its camera as saved
            cam.transform.SetPositionAndRotation(keepPos, keepRot);
            cam.fieldOfView = keepFov;
        }

        const int BreedsPerOpen = 6;

        /// <summary>Direction toward the sun: the brightest directional light (RenderSettings.sun first).</summary>
        static Vector3 SunDir()
        {
            Light sun = RenderSettings.sun;
            if (sun == null)
                foreach (var l in UnityEngine.Object.FindObjectsByType<Light>(FindObjectsSortMode.None))
                    if (l.type == LightType.Directional && l.enabled && (sun == null || l.intensity > sun.intensity)) sun = l;
            return sun != null ? -sun.transform.forward : Vector3.zero;
        }

        static void HorseShots(string scenePath, string dir)
        {
            EditorSceneManager.OpenScene(scenePath, OpenSceneMode.Single);
            var cam = Camera.main;
            if (cam == null) return;
            Vector3 keepPos = cam.transform.position;
            Quaternion keepRot = cam.transform.rotation;
            float keepFov = cam.fieldOfView;
            cam.fieldOfView = 38f;
            foreach (var horse in UnityEngine.Object.FindObjectsByType<Ranch.RanchHorse>(FindObjectsSortMode.None))
            {
                if (horse.wild) continue;                    // herd horses get one group picture below
                Transform t = horse.transform;
                string name = horse.gameObject.name.ToLowerInvariant();
                var views = new[] { new Vector3(-4.6f, 1.5f, 1.6f), new Vector3(4.6f, 1.6f, 2.6f) };
                for (int i = 0; i < views.Length; i++)
                {
                    cam.transform.position = t.position + t.right * views[i].x + Vector3.up * views[i].y + t.forward * views[i].z;
                    cam.transform.LookAt(t.position + Vector3.up * 1.1f);
                    Render(cam, Path.Combine(dir, $"ranch-{name}-{i + 1}.png"), 1280, 720);
                }
                // Mid-stride poses prove the clips drive the skeleton, not just that they imported.
                var animator = horse.GetComponentInChildren<Animator>();
                if (animator == null) continue;
                // Step the Animator itself: clip sampling left the horse in its rest pose in earlier runs.
                string[] gaits = { "walk", "trot", "gallop" };
                int[] gaitIndex = { 1, 2, 4 };
                for (int g = 0; g < gaits.Length; g++)
                {
                    try
                    {
                        animator.Rebind();
                        animator.SetFloat("Speed", horse.gaitSpeeds[gaitIndex[g]]);
                        animator.Update(0f);
                        animator.Update(0.37f);
                    }
                    catch (Exception e) { Debug.LogWarning("[Ranch] gait pose failed: " + e.Message); }
                    cam.transform.position = t.position + t.right * 5.0f + Vector3.up * 1.3f + t.forward * 0.2f;
                    cam.transform.LookAt(t.position + Vector3.up * 1.1f);
                    Render(cam, Path.Combine(dir, $"ranch-{name}-{gaits[g]}.png"), 960, 540);
                }
            }
            // The rider in the saddle of each horse, and the people standing on the ranch.
            var playerRig = UnityEngine.Object.FindFirstObjectByType<Ranch.RanchPlayer>();
            if (playerRig != null && playerRig.riderFigure != null)
            {
                bool mountShot = false;
                foreach (var horse in UnityEngine.Object.FindObjectsByType<Ranch.RanchHorse>(FindObjectsSortMode.None))
                {
                    if (horse.wild) continue;                    // herd horses get one group picture below
                    Transform t = horse.transform;
                    playerRig.SeatRider(horse);
                    var ra = playerRig.riderFigure.GetComponent<Animator>();
                    // Editor renders skin from the last player-loop pose; without this the stills showed the rider's
                    // rest pose (legs hanging straight), not the sit pose or the feet put in the irons.
                    foreach (var smr in playerRig.riderFigure.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.forceMatrixRecalculationPerRender = true;
                    // The horse too: its later poses (the halt, standing for getting on) were drawn as the first one.
                    foreach (var smr in horse.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.forceMatrixRecalculationPerRender = true;
                    try
                    {
                        if (ra != null) { ra.Rebind(); ra.SetBool("Riding", true); ra.Update(0f); ra.Update(0.4f); ra.Update(0.4f); }
                    }
                    catch (Exception e) { Debug.LogWarning("[Ranch] rider pose failed: " + e.Message); }
                    string name = horse.gameObject.name.ToLowerInvariant();
                    cam.fieldOfView = 38f;
                    cam.transform.position = t.position + t.right * 4.6f + Vector3.up * 1.7f + t.forward * 1.2f;
                    cam.transform.LookAt(t.position + Vector3.up * 1.5f);
                    var rr = playerRig.riderFigure.GetComponent<Ranch.RanchRider>();
                    if (rr != null)
                    {
                        Render(cam, Path.Combine(dir, $"ranch-rider-{name}-side-before.png"), 1280, 720);
                        try { if (!rr.PoseStirrupsNow()) Debug.LogWarning("[Ranch] no stirrups found on " + name); }
                        catch (Exception e) { Debug.LogWarning("[Ranch] stirrup pose failed: " + e.Message); }
                    }
                    Render(cam, Path.Combine(dir, $"ranch-rider-{name}-side.png"), 1280, 720);
                    cam.transform.position = t.position + t.forward * 4.8f + Vector3.up * 1.8f + t.right * 0.6f;
                    cam.transform.LookAt(t.position + Vector3.up * 1.5f);
                    Render(cam, Path.Combine(dir, $"ranch-rider-{name}-front.png"), 1280, 720);
                    // The half seat of a flat gallop (B788), from the side.
                    if (rr != null && !mountShot)
                    {
                        try
                        {
                            if (ra != null) { ra.Rebind(); ra.SetBool("Riding", true); ra.Update(0f); ra.Update(0.4f); ra.Update(0.4f); }
                            cam.transform.position = t.position + t.right * 4.6f + Vector3.up * 1.7f + t.forward * 1.2f;
                            cam.transform.LookAt(t.position + Vector3.up * 1.5f);
                            rr.PoseHalfSeatForStill();
                            Render(cam, Path.Combine(dir, "ranch-rider-half-seat.png"), 1280, 720);
                        }
                        catch (Exception e) { Debug.LogWarning("[Ranch] half seat still failed: " + e.Message); }
                    }
                    // The canter seat (B1005), from the side and close: hips rolled forward, then back, shoulders upright.
                    if (rr != null && !mountShot)
                    {
                        foreach (var (phase, label) in new[] { (0.25f, "forward"), (0.75f, "back") })
                        {
                            try
                            {
                                if (ra != null) { ra.Rebind(); ra.SetBool("Riding", true); ra.Update(0f); ra.Update(0.4f); ra.Update(0.4f); }
                                cam.transform.position = t.position + t.right * 2.5f + Vector3.up * 1.7f + t.forward * 0.15f;
                                cam.transform.LookAt(t.position + Vector3.up * 1.6f - t.forward * 0.1f);
                                rr.PoseCanterSeatForStill(phase);
                                Render(cam, Path.Combine(dir, $"ranch-rider-canter-seat-{label}.png"), 1280, 720);
                            }
                            catch (Exception e) { Debug.LogWarning("[Ranch] canter seat still failed: " + e.Message); }
                        }
                    }
                    // The hard halt from a gallop (B1000): the horse's RunStop clip with the hind legs planted, the
                    // rider sat deep. Shot from the side, then the horse goes back to standing.
                    var horseAnim = horse.GetComponentInChildren<Animator>();
                    if (rr != null && !mountShot && horseAnim != null && horseAnim.HasState(0, Animator.StringToHash("RunStop")))
                    {
                        Vector3 keepSeat = horse.seat.localPosition;
                        try
                        {
                            foreach (var (at, label) in new[] { (0.36f, "plant"), (0.5f, "sit"), (0.72f, "square") })
                            {
                                if (ra != null) { ra.Rebind(); ra.SetBool("Riding", true); ra.Update(0f); ra.Update(0.4f); ra.Update(0.4f); }
                                // Held in the halt (the clip leaves for the gaits when Halting is off), started at its
                                // first frame and run forward: a zero-length update after Play left the last gait pose.
                                horseAnim.Rebind();
                                horseAnim.SetBool("Halting", true);
                                horseAnim.Play("RunStop", 0, 0f);
                                horseAnim.Update(0f);
                                horseAnim.Update(at * HaltClipLength(horseAnim));
                                horse.seat.localPosition = keepSeat;
                                rr.PoseHardHaltForStill();
                                cam.transform.position = t.position + t.right * 5.2f + Vector3.up * 1.6f + t.forward * 0.6f;
                                cam.transform.LookAt(t.position + Vector3.up * 1.3f);
                                Render(cam, Path.Combine(dir, $"ranch-rider-hard-halt-{label}.png"), 1280, 720);
                            }
                        }
                        catch (Exception e) { Debug.LogWarning("[Ranch] hard halt still failed: " + e.Message); }
                        horse.seat.localPosition = keepSeat;
                        horseAnim.Rebind();
                        horseAnim.Update(0f);
                    }
                    // Getting on (B783), seen from the left: stepping up into the iron, then swinging over.
                    if (rr != null && !mountShot)
                    {
                        mountShot = true;
                        cam.transform.position = t.position - t.right * 4.4f + Vector3.up * 1.6f + t.forward * 1.0f;
                        cam.transform.LookAt(t.position + Vector3.up * 1.2f);
                        foreach (var (at, label) in new[] { (0.12f, "foot-in-iron"), (0.34f, "step-up"), (0.6f, "swing-over"), (0.85f, "settle") })
                        {
                            try
                            {
                                if (ra != null) { ra.Rebind(); ra.SetBool("Riding", at > 0.42f); ra.Update(0f); ra.Update(0.4f); ra.Update(0.4f); }
                                rr.PoseClimbForStill(at);
                                Render(cam, Path.Combine(dir, $"ranch-rider-mount-{label}.png"), 1280, 720);
                            }
                            catch (Exception e) { Debug.LogWarning("[Ranch] mount still failed: " + e.Message); }
                        }
                        rr.PoseClimbForStill(1f);
                    }
                }
                try { global::Jobs.EditorTools.CartShots.Take(cam, playerRig, dir, (c, p) => Render(c, p, 1280, 720)); }
                catch (Exception e) { Debug.LogWarning("[Ranch] cart stills failed: " + e); }
                playerRig.SeatRider(null);
            }
            HeadShots(cam, dir);
            SeatShots(cam, dir);
            var persons = UnityEngine.Object.FindObjectsByType<Ranch.RanchPerson>(FindObjectsSortMode.InstanceID);
            for (int i = 0; i < persons.Length; i++)
            {
                Transform t = persons[i].transform;
                cam.fieldOfView = 40f;
                cam.transform.position = t.position + t.forward * 3.4f + t.right * 0.8f + Vector3.up * 1.5f;
                cam.transform.LookAt(t.position + Vector3.up * 1.0f);
                Render(cam, Path.Combine(dir, $"ranch-person-{persons[i].gameObject.name.ToLowerInvariant()}.png"), 960, 540);
            }
            // Each wild herd where it was built (the game moves it to a random open spot at start).
            foreach (var herd in UnityEngine.Object.FindObjectsByType<Ranch.RanchHerd>(FindObjectsSortMode.None))
            {
                foreach (var m in herd.members) if (m != null) m.ApplyCoat();
                if (herd.members.Length == 0 || herd.members[0] == null) continue;
                Vector3 at = herd.members[0].transform.position;            // the lead stands on the ground
                cam.fieldOfView = 42f;
                cam.transform.position = at + new Vector3(15f, 3.2f, 13f);
                cam.transform.LookAt(at + Vector3.up * 1.0f);
                Render(cam, Path.Combine(dir, $"ranch-wild-{herd.gameObject.name.ToLowerInvariant()}.png"), 1280, 720);
            }
            // The barn: the open doorway from outside, and the aisle and stalls from just inside.
            // The ranch's own barn is the one with stalls in it; the world's farms reuse the same model.
            var anyStall = UnityEngine.Object.FindFirstObjectByType<Ranch.RanchStall>();
            var barnGo = anyStall != null && anyStall.transform.parent != null ? anyStall.transform.parent.gameObject : GameObject.Find("Barn");
            if (barnGo != null)
            {
                Transform b = barnGo.transform;
                cam.fieldOfView = 55f;
                cam.transform.position = b.TransformPoint(new Vector3(-5f, 2.6f, 17f));
                cam.transform.LookAt(b.TransformPoint(new Vector3(0f, 2.2f, 6f)));
                Render(cam, Path.Combine(dir, "ranch-barn-door.png"), 1280, 720);
                cam.fieldOfView = 70f;
                cam.transform.position = b.TransformPoint(new Vector3(0f, 1.9f, 7f));
                cam.transform.LookAt(b.TransformPoint(new Vector3(0f, 1.4f, -6f)));
                Render(cam, Path.Combine(dir, "ranch-barn-aisle.png"), 1280, 720);
                // The two wings Mark sells (B1852), put up for the pictures only.
                if (ShotFilter.Any("ranch-wing-"))
                    foreach (var wing in barnGo.GetComponentsInChildren<Ranch.RanchWing>(true))
                    {
                        wing.built.SetActive(true);
                        Transform w = wing.transform;
                        cam.fieldOfView = 60f;
                        cam.transform.position = w.TransformPoint(wing.number == 1 ? new Vector3(-9f, 2.4f, 13f) : new Vector3(-12f, 2.4f, 10f));   // the barn stands in front of the second
                        cam.transform.LookAt(w.TransformPoint(new Vector3(0f, 1.4f, 4f)));
                        Render(cam, Path.Combine(dir, $"ranch-wing-{wing.number}-front.png"), 1280, 720);
                        cam.fieldOfView = 70f;
                        cam.transform.position = w.TransformPoint(new Vector3(7.4f, 1.8f, 4.9f));
                        cam.transform.LookAt(w.TransformPoint(new Vector3(-2f, 1.2f, 3f)));
                        Render(cam, Path.Combine(dir, $"ranch-wing-{wing.number}-walk.png"), 1280, 720);
                        for (int i = 0; i < wing.barns.Length; i++) wing.barns[i].sharedMesh = wing.open[i];
                        if (wing.barns.Length > 0)
                        {
                            cam.fieldOfView = 65f;
                            cam.transform.position = b.TransformPoint(new Vector3(0.6f, 2.1f, 0.5f));
                            cam.transform.LookAt(b.TransformPoint(new Vector3(-1f, 1.6f, -8f)));
                            Render(cam, Path.Combine(dir, "ranch-wing-door-inside.png"), 1280, 720);
                            cam.transform.position = b.TransformPoint(new Vector3(-6.5f, 3.2f, -12.6f));
                            cam.transform.LookAt(b.TransformPoint(new Vector3(-0.8f, 1.4f, -9.2f)));
                            Render(cam, Path.Combine(dir, "ranch-wing-door-outside.png"), 1280, 720);
                        }
                        for (int i = 0; i < wing.barns.Length; i++) wing.barns[i].sharedMesh = wing.shut[i];
                        wing.built.SetActive(false);
                    }
                // The name plates (B1759), with names made up for the picture: the aisle without and with them, then close.
                if (ShotFilter.Any("ranch-stall-"))
                {
                    var plates = barnGo.GetComponentsInChildren<Ranch.RanchStallPlate>();
                    foreach (var plate in plates) plate.gameObject.SetActive(false);
                    cam.fieldOfView = 55f;
                    cam.transform.position = b.TransformPoint(new Vector3(0.9f, 1.75f, 5.4f));
                    cam.transform.LookAt(b.TransformPoint(new Vector3(-2.1f, 1.25f, 0.6f)));
                    Render(cam, Path.Combine(dir, "ranch-stall-names-before.png"), 1280, 720);
                    string[] names = { "Juniper", "Biscuit", null, "Midnight Thunder", "Clover", "Willow" };
                    foreach (var plate in plates)
                    {
                        plate.gameObject.SetActive(true);
                        string name = plate.number <= names.Length ? names[plate.number - 1] : null;
                        plate.Show(name ?? "Stall " + plate.number, name == "Willow" ? "Pip" : null);
                    }
                    Render(cam, Path.Combine(dir, "ranch-stall-names.png"), 1280, 720);
                    foreach (var plate in plates)
                    {
                        cam.fieldOfView = 40f;
                        cam.transform.position = plate.transform.position + plate.transform.forward * 1.5f + plate.transform.right * 0.35f + Vector3.up * 0.3f;
                        cam.transform.LookAt(plate.transform.position);
                        Render(cam, Path.Combine(dir, $"ranch-stall-plate-{plate.number}.png"), 1280, 720);
                    }
                }
            }
            // The barn cats, each in its own coat (set here because screenshots never run Start).
            var catShots = UnityEngine.Object.FindObjectsByType<Ranch.RanchCat>(FindObjectsSortMode.None);
            for (int ci = 0; ci < catShots.Length; ci++)
            {
                catShots[ci].Apply();
                Transform ct = catShots[ci].transform;
                cam.fieldOfView = 40f;
                cam.transform.position = ct.position + ct.forward * 1.5f + ct.right * 0.6f + Vector3.up * 0.55f;
                cam.transform.LookAt(ct.position + Vector3.up * 0.22f);
                Render(cam, Path.Combine(dir, $"ranch-cat-{ci + 1}.png"), 1280, 720);
                // The same cat mid-walk (B572), side on.
                var catPos = ct.localPosition;
                var catRot = ct.localRotation;
                if (catShots[ci].perches != null && catShots[ci].perches.Length > 0)
                {
                    ct.localPosition = catShots[ci].perches[0];          // on its floor spot, where it walks
                    ct.localRotation = Quaternion.Euler(0f, catShots[ci].perchFacing != null && catShots[ci].perchFacing.Length > 0 ? catShots[ci].perchFacing[0] : 0f, 0f);
                }
                if (catShots[ci].ShowWalking(true))
                {
                    cam.transform.position = ct.position + ct.right * 1.3f + ct.forward * 0.4f + Vector3.up * 0.45f;
                    cam.transform.LookAt(ct.position + Vector3.up * 0.16f);
                    Render(cam, Path.Combine(dir, $"ranch-cat-walk-{ci + 1}.png"), 1280, 720);
                    // Standing square, halfway down and sat (B655): the same model lowers itself into its sit.
                    foreach (var (catSit, catTag) in new[] { (0f, "stand"), (0.5f, "sitting-down"), (1f, "sat") })
                        if (catShots[ci].PoseForStill(catSit))
                            Render(cam, Path.Combine(dir, $"ranch-cat-{catTag}-{ci + 1}.png"), 1280, 720);
                    catShots[ci].ShowWalking(false);
                }
                ct.localPosition = catPos;
                ct.localRotation = catRot;
            }
            // Hooves on a slope (B518): a horse stands on a test ramp high above the ranch, across the slope and up
            // it, before and after the hoof IK. The ramp is only for these stills.
            HorseLegsShots.Shots(cam, dir, Render);              // legs through the walk and trot (B1725)
            try { SlopeShots(cam, dir); }
            catch (Exception e) { Debug.LogWarning("[Ranch] slope stills skipped: " + e.Message); }
            // The care stations at the back of the barn aisle: trough, pump and the hay bales.
            if (barnGo != null && UnityEngine.Object.FindFirstObjectByType<Ranch.RanchStation>() != null)
            {
                Transform b = barnGo.transform;
                cam.fieldOfView = 62f;
                cam.transform.position = b.TransformPoint(new Vector3(-1.2f, 1.9f, -1.5f));
                cam.transform.LookAt(b.TransformPoint(new Vector3(1.6f, 0.7f, -7.4f)));
                Render(cam, Path.Combine(dir, "ranch-care-props.png"), 1280, 720);
            }
            var jumpRail = GameObject.Find("JumpRail");
            if (jumpRail != null)
            {
                Transform j = jumpRail.transform;
                cam.fieldOfView = 40f;
                cam.transform.position = j.position + j.forward * 6f + j.right * 2.5f + Vector3.up * 1.5f;
                cam.transform.LookAt(j.position + Vector3.up * 0.6f);
                Render(cam, Path.Combine(dir, "ranch-jump.png"), 1280, 720);
            }
            // The practice arena beside the pasture (B486), and the pasture it left clear of jumps.
            var arena = GameObject.Find("PracticeArena");
            if (arena != null)
            {
                Transform t = arena.transform;
                cam.fieldOfView = 55f;
                cam.transform.position = t.position + new Vector3(4f, 9f, 26f);
                cam.transform.LookAt(t.position + Vector3.up * 0.5f);
                Render(cam, Path.Combine(dir, "ranch-arena.png"), 1280, 720);
                cam.transform.position = t.position + new Vector3(2f, 2.2f, 15f);
                cam.transform.LookAt(t.position + Vector3.up * 0.8f);
                Render(cam, Path.Combine(dir, "ranch-arena-gate.png"), 1280, 720);
                cam.transform.position = new Vector3(-6f, t.position.y + 7f, 2f);
                cam.transform.LookAt(new Vector3(-22f, t.position.y, -14f));
                Render(cam, Path.Combine(dir, "ranch-pasture.png"), 1280, 720);
            }
            // The pasture's own water trough (B1331), from inside the pasture.
            var pastureTrough = GameObject.Find("PastureTrough");
            if (pastureTrough != null)
            {
                Transform t = pastureTrough.transform;
                cam.fieldOfView = 45f;
                cam.transform.position = t.position + t.forward * 5.5f + t.right * 2f + Vector3.up * 1.7f;
                cam.transform.LookAt(t.position + Vector3.up * 0.4f);
                Render(cam, Path.Combine(dir, "ranch-pasture-trough.png"), 1280, 720);
            }
            cam.transform.SetPositionAndRotation(keepPos, keepRot);
            cam.fieldOfView = keepFov;
        }

        /// <summary>App icon: the paint horse on blue (Assets/Ranch/Icon/app_icon.png, a render of our own model).</summary>
        static void SetAppIcon()
        {
            const string iconPath = "Assets/Ranch/Icon/app_icon.png";
            try
            {
                var ti = AssetImporter.GetAtPath(iconPath) as TextureImporter;
                if (ti == null) { Debug.LogWarning("[Ranch] app icon missing: " + iconPath); return; }
                if (ti.textureCompression != TextureImporterCompression.Uncompressed || ti.mipmapEnabled || ti.npotScale != TextureImporterNPOTScale.None)
                {
                    ti.textureCompression = TextureImporterCompression.Uncompressed;
                    ti.mipmapEnabled = false;
                    ti.npotScale = TextureImporterNPOTScale.None;
                    ti.alphaSource = TextureImporterAlphaSource.None;
                    ti.SaveAndReimport();
                }
                var icon = AssetDatabase.LoadAssetAtPath<Texture2D>(iconPath);
                if (icon == null) { Debug.LogWarning("[Ranch] app icon did not load"); return; }
                // The default icon is what every platform, iOS included, scales its icon sizes from.
                PlayerSettings.SetIcons(NamedBuildTarget.Unknown, new[] { icon }, IconKind.Any);
                Debug.Log("[Ranch] app icon set: " + icon.width + "x" + icon.height);
            }
            catch (Exception e) { Debug.LogWarning("[Ranch] app icon not set: " + e.Message); }
        }

        /// <summary>
        /// Shader memory (B1142): Unity keeps every shader chunk it has unpacked for the whole session (16 MB chunks,
        /// no limit, by default). Smaller chunks, at most 4 unpacked per shader, keep only the variants in use: the
        /// terrain and post shaders carry 450 to 720 variants each. Player-wide, so iPhone, iPad and Android alike.
        /// By reflection so a renamed setting logs instead of breaking the build.
        /// </summary>
        static void LimitShaderChunks()
        {
            try
            {
                var t = typeof(PlayerSettings);
                var size = t.GetMethod("SetDefaultShaderChunkSizeInMB", new[] { typeof(int) });
                var count = t.GetMethod("SetDefaultShaderChunkCount", new[] { typeof(int) });
                size?.Invoke(null, new object[] { 4 });
                count?.Invoke(null, new object[] { 4 });
                Debug.Log($"[Memory] shader chunks: 4 MB, at most 4 unpacked per shader (size setting {(size != null ? "set" : "missing")}, count setting {(count != null ? "set" : "missing")})");
            }
            catch (Exception e) { Debug.LogWarning("[Memory] shader chunk limit skipped: " + e.Message); }
        }

        /// <summary>The CI build number: -ranchBuildNumber, else -androidVersionCode, else GITHUB_RUN_NUMBER.</summary>
        static string BuildNumber()
        {
            foreach (var v in new[] { Arg("-ranchBuildNumber"), Arg("-androidVersionCode"), Environment.GetEnvironmentVariable("GITHUB_RUN_NUMBER") })
            {
                int n;
                if (int.TryParse(v, out n) && n > 0) return n.ToString();
            }
            return null;
        }

        static void ConfigurePlayer()
        {
            var ios = NamedBuildTarget.iOS;
            PlayerSettings.companyName = "Timber Wilde";
            PlayerSettings.productName = "A Horse Chapter";
            PlayerSettings.SetApplicationIdentifier(ios, BundleId);
            // The CI build number goes into the version as 0.1.N on both platforms, so the game can show
            // "Build N" from Application.version (B1494); hand builds without one stay 0.1.0.
            string run = BuildNumber();
            PlayerSettings.bundleVersion = "0.1." + (run ?? "0");
            PlayerSettings.iOS.buildNumber = run ?? "1";
            PlayerSettings.colorSpace = ColorSpace.Linear;
            // The graphics chip's time for a picture, for the Memory page's Heat line (DeviceFit.FrameParts, B2042).
            PlayerSettings.enableFrameTimingStats = true;
            LimitShaderChunks();
            PlayerSettings.SetScriptingBackend(ios, ScriptingImplementation.IL2CPP);
            PlayerSettings.SetManagedStrippingLevel(ios, ManagedStrippingLevel.Low);
            PlayerSettings.SetUseDefaultGraphicsAPIs(BuildTarget.iOS, false);
            PlayerSettings.SetGraphicsAPIs(BuildTarget.iOS, new[] { GraphicsDeviceType.Metal });
            PlayerSettings.iOS.targetOSVersionString = "16.0";
            PlayerSettings.iOS.sdkVersion = iOSSdkVersion.DeviceSDK;
            PlayerSettings.iOS.targetDevice = iOSTargetDevice.iPhoneAndiPad;
            PlayerSettings.iOS.appleEnableAutomaticSigning = false;
            PlayerSettings.iOS.appleDeveloperTeamID = "";
            PlayerSettings.defaultInterfaceOrientation = UIOrientation.AutoRotation;
            PlayerSettings.allowedAutorotateToLandscapeLeft = true;
            PlayerSettings.allowedAutorotateToLandscapeRight = true;
            PlayerSettings.allowedAutorotateToPortrait = true;            // the phone turns with the hand, as the iPad does (B419)
            PlayerSettings.allowedAutorotateToPortraitUpsideDown = false;
            PlayerSettings.SplashScreen.show = false;
            PlayerSettings.SplashScreen.showUnityLogo = false;
            SetAppIcon();
            Saves.EditorTools.CloudBuild.Configure();          // the cloud profiles' project (B1703)
            EditorUserBuildSettings.iOSXcodeBuildConfig = XcodeBuildConfig.Release;
        }

        /// <summary>Android settings, on top of the shared ones in ConfigurePlayer (B660).</summary>
        static void ConfigureAndroid()
        {
            var android = NamedBuildTarget.Android;
            PlayerSettings.SetApplicationIdentifier(android, BundleId);
            PlayerSettings.SetScriptingBackend(android, ScriptingImplementation.IL2CPP);
            PlayerSettings.SetManagedStrippingLevel(android, ManagedStrippingLevel.Low);
            PlayerSettings.Android.targetArchitectures = AndroidArchitecture.ARM64;
            // Vulkan first, OpenGL ES 3 for phones without it; both draw the linear-color URP picture.
            PlayerSettings.SetUseDefaultGraphicsAPIs(BuildTarget.Android, false);
            PlayerSettings.SetGraphicsAPIs(BuildTarget.Android, new[] { GraphicsDeviceType.Vulkan, GraphicsDeviceType.OpenGLES3 });
            // The picture fills the whole screen, under a camera cut-out too; the HUD keeps clear of it with
            // Screen.safeArea, exactly as it does around the iPhone's notch.
            PlayerSettings.Android.renderOutsideSafeArea = true;
            // Not full screen: the system's Back, Home and Recents bar stays visible and usable (B1449). Android
            // only; iOS keeps its own setting.
            PlayerSettings.Android.startInFullscreen = false;
            // A newer build installs over an older one only with a higher version code and the same signing key.
            int code;
            if (!int.TryParse(Arg("-androidVersionCode"), out code) || code < 1) code = 1;
            PlayerSettings.Android.bundleVersionCode = code;
            EditorUserBuildSettings.buildAppBundle = false;                 // an APK to install by hand, never a store bundle
            string keystore = Arg("-androidKeystoreName"), storePass = Arg("-androidKeystorePass");
            string alias = Arg("-androidKeyaliasName"), aliasPass = Arg("-androidKeyaliasPass");
            string keystorePath = string.IsNullOrEmpty(keystore) ? null : Path.GetFullPath(keystore);
            if (keystorePath != null && File.Exists(keystorePath) && !string.IsNullOrEmpty(storePass) && !string.IsNullOrEmpty(alias))
            {
                PlayerSettings.Android.useCustomKeystore = true;
                PlayerSettings.Android.keystoreName = keystorePath;
                PlayerSettings.Android.keystorePass = storePass;
                PlayerSettings.Android.keyaliasName = alias;
                PlayerSettings.Android.keyaliasPass = string.IsNullOrEmpty(aliasPass) ? storePass : aliasPass;
                Debug.Log("[Ranch] Android: signed with the project's own key, version code " + code);
            }
            else
            {
                // Unity signs with a throwaway debug key: the APK installs, but not over a build signed by
                // another machine's key (the old one must be removed first, which removes its saves).
                PlayerSettings.Android.useCustomKeystore = false;
                Debug.LogWarning("[Ranch] Android: no signing key given, using the debug key, version code " + code);
            }
        }

        static string Arg(string name)
        {
            var args = Environment.GetCommandLineArgs();
            for (int i = 0; i < args.Length - 1; i++)
                if (args[i] == name && !string.IsNullOrEmpty(args[i + 1]) && !args[i + 1].StartsWith("-"))
                    return args[i + 1];
            return null;
        }
    }
}
