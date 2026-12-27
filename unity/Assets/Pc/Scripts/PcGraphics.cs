using System.Collections.Generic;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;

namespace PcPlay
{
    /// <summary>
    /// The PC's picture (B1701): window or full screen, its size, and four steps of detail above and below what the
    /// iPhone draws. Medium is the iPhone's picture with smoother edges; High and Ultra draw every pixel of the screen, sharper and
    /// farther shadows and finer detail at a distance, which a PC's graphics card has the memory for.
    /// </summary>
    public static class PcGraphics
    {
        public static readonly string[] Levels = { "Low", "Medium", "High", "Ultra" };
        public static readonly string[] Limits = { "Match screen", "30", "60", "120", "No limit" };

        /// <summary>The detail chosen, or the one that suits this PC until one is chosen.</summary>
        public static int Level
        {
            get => Mathf.Clamp(PlayerPrefs.GetInt("pc_detail", Suits()), 0, Levels.Length - 1);
            set { PlayerPrefs.SetInt("pc_detail", value); Apply(); }
        }

        public static int Limit
        {
            get => Mathf.Clamp(PlayerPrefs.GetInt("pc_frames", 0), 0, Limits.Length - 1);
            set { PlayerPrefs.SetInt("pc_frames", value); Apply(); }
        }

        static int Suits()
        {
            string card = SystemInfo.graphicsDeviceName ?? "";
            // Graphics built into the processor share the PC's memory and report much of it as their own.
            bool builtIn = card.Contains("Intel") && !card.Contains("Arc") || card.Contains("Radeon(TM) Graphics") || card.Contains("Radeon Graphics");
            int mb = SystemInfo.graphicsMemorySize;
            return builtIn || mb < 2500 ? 0 : mb < 5500 ? 1 : 2;
        }

        static float lod = -1f;

        /// <summary>Puts the chosen detail and frame limit in place; called at the start and on every change.</summary>
        public static void Apply()
        {
            if (!PcInput.On || Application.isEditor) return;
            int q = Level;
            int limit = Limit;
            QualitySettings.vSyncCount = limit == 0 ? 1 : 0;
            Application.targetFrameRate = limit == 0 || limit == 4 ? -1 : int.Parse(Limits[limit]);
            if (lod < 0f) lod = QualitySettings.lodBias;
            QualitySettings.lodBias = lod * new[] { 0.7f, 1f, 1.3f, 1.7f }[q];
            QualitySettings.anisotropicFiltering = q >= 2 ? AnisotropicFiltering.ForceEnable : AnisotropicFiltering.Enable;
            QualitySettings.globalTextureMipmapLimit = 0;
            QualitySettings.streamingMipmapsMemoryBudget = Mathf.Clamp(SystemInfo.graphicsMemorySize * 0.3f, 400f, new[] { 512f, 768f, 1536f, 3072f }[q]);
            QualitySettings.streamingMipmapsMaxLevelReduction = 2;
            var urp = GraphicsSettings.currentRenderPipeline as UniversalRenderPipelineAsset;
            if (urp == null) return;
            float px = Mathf.Max(1f, (float)GameScreen.width * GameScreen.height);
            urp.renderScale = q == 0 ? Mathf.Clamp(Mathf.Sqrt(1.3e6f / px), 0.5f, 1f) : q == 1 ? Mathf.Clamp(Mathf.Sqrt(3.1e6f / px), 0.5f, 1f) : 1f;
            // Medium takes four samples, not the iPhone's two: a PC's larger pixels showed stair steps that crawled along
            // people and horses as they moved (B1757).
            urp.msaaSampleCount = new[] { 1, 4, 4, 8 }[q];
            urp.shadowDistance = new[] { 60f, 90f, 130f, 190f }[q];
            urp.shadowCascadeCount = q >= 2 ? 4 : 2;
            urp.mainLightShadowmapResolution = q == 0 ? 1024 : q == 1 ? 2048 : 4096;
            Debug.Log($"[PC] {SystemInfo.graphicsDeviceName}, {SystemInfo.graphicsMemorySize} MB: {Levels[q]}, {GameScreen.width}x{GameScreen.height}, " +
                      $"render scale {urp.renderScale:0.00}, frames {Limits[limit]}");
        }

        // ------------------------------------------------------------------ window

        public static bool Windowed => Screen.fullScreenMode == FullScreenMode.Windowed;

        /// <summary>Full screen or a window (F11, or Alt and Enter).</summary>
        public static void ToggleWindow()
        {
            var s = Sizes();
            if (Windowed)
            {
                var full = s[s.Count - 1];
                Screen.SetResolution(full.x, full.y, FullScreenMode.FullScreenWindow);
            }
            else
            {
                // a window that fits on the screen with its title bar and the task bar
                var full = s[s.Count - 1];
                int h = Mathf.RoundToInt(full.y * 0.8f);
                Screen.SetResolution(Mathf.RoundToInt(h * 16f / 9f), h, FullScreenMode.Windowed);
            }
        }

        static List<Vector2Int> sizes;

        /// <summary>The sizes this screen can show, smallest first.</summary>
        public static List<Vector2Int> Sizes()
        {
            if (sizes != null) return sizes;
            sizes = new List<Vector2Int>();
            if (!Application.isEditor)
                foreach (var r in Screen.resolutions)
                {
                    var v = new Vector2Int(r.width, r.height);
                    if (v.x >= 1024 && v.y >= 600 && !sizes.Contains(v)) sizes.Add(v);
                }
            if (sizes.Count == 0) sizes.Add(new Vector2Int(GameScreen.width, GameScreen.height));
            sizes.Sort((a, b) => a.x != b.x ? a.x.CompareTo(b.x) : a.y.CompareTo(b.y));
            return sizes;
        }

        /// <summary>The next larger or smaller size, round again at the end.</summary>
        public static void NextSize(int by)
        {
            var s = Sizes();
            int at = 0;
            for (int i = 0; i < s.Count; i++) if (s[i].x <= GameScreen.width && s[i].y <= GameScreen.height) at = i;
            var to = s[(at + by + s.Count) % s.Count];
            Screen.SetResolution(to.x, to.y, Screen.fullScreenMode);
        }
    }
}
