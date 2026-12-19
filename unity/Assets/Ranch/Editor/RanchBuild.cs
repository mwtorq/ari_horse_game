using System;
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
            string shot = Arg("-ranchScreenshot") ?? "../build/screenshots/ranch-editor.png";

            string scene = RanchSceneBuilder.Build();
            try
            {
                Screenshot(scene, shot, 1920, 1080);
                HorseShots(scene, Path.GetDirectoryName(Path.GetFullPath(shot)));
            }
            catch (Exception e)
            {
                Debug.LogWarning("[Ranch] screenshot failed: " + e);
            }

            ConfigurePlayer();
            var options = new BuildPlayerOptions
            {
                scenes = new[] { scene },
                locationPathName = output,
                target = BuildTarget.iOS,
                targetGroup = BuildTargetGroup.iOS,
                options = BuildOptions.None,
            };
            BuildReport report = BuildPipeline.BuildPlayer(options);
            Debug.Log($"[Ranch] build {report.summary.result}: {report.summary.totalSize} bytes, {report.summary.totalErrors} errors -> {output}");
            if (report.summary.result != BuildResult.Succeeded)
            {
                EditorApplication.Exit(1);
            }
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

        static void Render(Camera cam, string outPath, int width, int height)
        {
            var rt = new RenderTexture(width, height, 24, RenderTextureFormat.ARGB32, RenderTextureReadWrite.sRGB);
            rt.Create();
            for (int pass = 0; pass < 2; pass++)
            {
                var request = new RenderPipeline.StandardRequest { destination = rt };
                if (RenderPipeline.SupportsRenderRequest(cam, request))
                {
                    RenderPipeline.SubmitRenderRequest(cam, request);
                }
                else
                {
                    cam.targetTexture = rt;
                    cam.Render();
                    cam.targetTexture = null;
                }
            }

            var prev = RenderTexture.active;
            RenderTexture.active = rt;
            var tex = new Texture2D(width, height, TextureFormat.RGB24, false);
            tex.ReadPixels(new Rect(0, 0, width, height), 0, 0);
            tex.Apply();
            RenderTexture.active = prev;

            string full = Path.GetFullPath(outPath);
            Directory.CreateDirectory(Path.GetDirectoryName(full));
            File.WriteAllBytes(full, tex.EncodeToPNG());
            UnityEngine.Object.DestroyImmediate(tex);
            rt.Release();
            Debug.Log($"[Ranch] screenshot {width}x{height} -> {full} ({SystemInfo.graphicsDeviceType})");
        }

        /// <summary>Close-ups of the horse standing, trotting and galloping, to check the import and the clips.</summary>
        static void HorseShots(string scenePath, string dir)
        {
            EditorSceneManager.OpenScene(scenePath, OpenSceneMode.Single);
            var horse = UnityEngine.Object.FindFirstObjectByType<Ranch.RanchHorse>();
            var cam = Camera.main;
            if (horse == null || cam == null) return;
            var animator = horse.GetComponentInChildren<Animator>();
            Transform t = horse.transform;
            Vector3 keepPos = cam.transform.position;
            Quaternion keepRot = cam.transform.rotation;
            float keepFov = cam.fieldOfView;
            cam.fieldOfView = 38f;
            var shots = new (string clip, float time, Vector3 offset)[]
            {
                ("Idle", 0f, new Vector3(-4.6f, 1.5f, 1.6f)),
                ("Trot", 0.3f, new Vector3(-5.2f, 1.3f, 0.2f)),
                ("Gallop", 0.4f, new Vector3(4.6f, 1.6f, 2.6f)),
            };
            foreach (var s in shots)
            {
                var clip = RanchSceneBuilder.HorseClip(horse.gameObject.name, s.clip);
                if (clip == null || animator == null) { Debug.LogWarning("[Ranch] no horse clip " + s.clip); continue; }
                clip.SampleAnimation(animator.gameObject, s.time * clip.length);
                cam.transform.position = t.position + t.right * s.offset.x + Vector3.up * s.offset.y + t.forward * s.offset.z;
                cam.transform.LookAt(t.position + Vector3.up * 1.1f);
                Render(cam, Path.Combine(dir, $"ranch-horse-{s.clip.ToLowerInvariant()}.png"), 1280, 720);
            }
            cam.transform.SetPositionAndRotation(keepPos, keepRot);
            cam.fieldOfView = keepFov;
        }

        static void ConfigurePlayer()
        {
            var ios = NamedBuildTarget.iOS;
            PlayerSettings.companyName = "Timber Wilde";
            PlayerSettings.productName = "A Horse Chapter";
            PlayerSettings.SetApplicationIdentifier(ios, BundleId);
            PlayerSettings.bundleVersion = "0.1.0";
            PlayerSettings.iOS.buildNumber = Environment.GetEnvironmentVariable("GITHUB_RUN_NUMBER") ?? "1";
            PlayerSettings.colorSpace = ColorSpace.Linear;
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
            PlayerSettings.allowedAutorotateToPortrait = false;
            PlayerSettings.allowedAutorotateToPortraitUpsideDown = false;
            PlayerSettings.SplashScreen.show = false;
            PlayerSettings.SplashScreen.showUnityLogo = false;
            EditorUserBuildSettings.iOSXcodeBuildConfig = XcodeBuildConfig.Release;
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
