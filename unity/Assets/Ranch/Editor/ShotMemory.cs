using System;
using System.Collections.Generic;
using System.IO;
using UnityEngine;

namespace Ranch.EditorTools
{
    /// <summary>
    /// Stills and the editor's memory (B809). Check builds with every still were killed for memory on the 13 GB
    /// Linux runner (runs 51637869801, 51652677698, 51679853170). The per-still log of run 51679853170 showed
    /// Unity's own count flat at about 1.85 GB while swap climbed about 1 GB a minute, some 40 MB for every
    /// still, so the growth is native memory outside Unity's count. Unloading unused assets freed 0 B (run
    /// 51658008557). The suspect is a new render target and readback texture for every still, which the software
    /// graphics driver on the runner does not hand back; so the stills now reuse one of each per size.
    /// The process size is logged after every still with its name.
    /// </summary>
    public static class ShotMemory
    {
        static readonly Dictionary<long, RenderTexture> targets = new Dictionary<long, RenderTexture>();
        static readonly Dictionary<long, RenderTexture> canvases = new Dictionary<long, RenderTexture>();
        static readonly Dictionary<long, Texture2D> readbacks = new Dictionary<long, Texture2D>();
        static UnityEngine.Rendering.SphericalHarmonicsL2 scenesFill;   // the scene's own, put back after each still
        static bool filled;
        static GameObject shade;             // the shade under everyone in the still being drawn
        static int shots;

        /// <summary>How many stills have been written so far in this build.</summary>
        public static int Rendered => shots;
        static long last = -1;

        static long Key(int w, int h) => ((long)w << 32) | (uint)h;

        /// <summary>The render target for a still of this size, made once and kept.</summary>
        public static RenderTexture Target(int width, int height)
        {
            long k = Key(width, height);
            if (!targets.TryGetValue(k, out var rt) || rt == null)
            {
                rt = new RenderTexture(width, height, 24, RenderTextureFormat.ARGB32, RenderTextureReadWrite.sRGB)
                { name = $"Still {width}x{height}", hideFlags = HideFlags.HideAndDontSave };
                targets[k] = rt;
            }
            if (!rt.IsCreated()) rt.Create();
            return rt;
        }

        /// <summary>Where a still is drawn. A camera that draws into a texture takes that texture's format for all its own
        /// work, HDR setting or not, so in every still up to build 3756 anything brighter than 1 was cut off before the tone
        /// curve: snow, clouds and lit windows all came out one light gray (215 of 255), which no device with HDR shows
        /// (B1984). A camera with HDR on now draws into a half-float target, and Develop turns that into the 8-bit one.</summary>
        public static RenderTexture Canvas(Camera cam, int width, int height)
        {
            if (shade != null) UnityEngine.Object.DestroyImmediate(shade);
            // Hooves and feet stand in soft shade in the game (Backlog.StallShade), which runs no frames here.
            shade = cam != null && Application.isPlaying == false ? Backlog.StallShade.PoseForStill(cam.transform.position) : null;
            var urp = UnityEngine.Rendering.GraphicsSettings.currentRenderPipeline as UnityEngine.Rendering.Universal.UniversalRenderPipelineAsset;
            if (cam == null || !cam.allowHDR || urp == null || !urp.supportsHDR || !SystemInfo.SupportsRenderTextureFormat(RenderTextureFormat.ARGBHalf))
                return Target(width, height);
            long k = Key(width, height);
            if (!canvases.TryGetValue(k, out var rt) || rt == null)
            {
                rt = new RenderTexture(width, height, 24, RenderTextureFormat.ARGBHalf, RenderTextureReadWrite.Linear)
                { name = $"Still canvas {width}x{height}", hideFlags = HideFlags.HideAndDontSave };
                // A camera that draws into a texture also takes its samples to a pixel, and this had one: every edge, leaf and
                // wire in the stills was a staircase, where a phone draws up to four (B2305, B2310).
                rt.antiAliasing = Samples(rt, urp.msaaSampleCount);
                canvases[k] = rt;
            }
            if (!rt.IsCreated()) rt.Create();
            return rt;
        }

        /// <summary>The fill light the game would have: it makes it anew from the three ambient colors every frame, but the editor
        /// keeps what the scene was saved with. In build 3769 the ground at night still lay in the day's fill and glowed gray beside
        /// dark grass (B2330). A still that sets its own fill (ambient mode Custom) keeps it. Call it last before the camera draws;
        /// Develop puts the scene's own fill back.</summary>
        public static void MatchFill()
        {
            PutFillBack();
            if (Application.isPlaying || RenderSettings.ambientMode != UnityEngine.Rendering.AmbientMode.Trilight) return;
            scenesFill = RenderSettings.ambientProbe;
            Color up = RenderSettings.ambientSkyColor.linear, side = RenderSettings.ambientEquatorColor.linear, down = RenderSettings.ambientGroundColor.linear;
            var sh = new UnityEngine.Rendering.SphericalHarmonicsL2();
            sh.AddAmbientLight(side);
            sh.AddDirectionalLight(Vector3.up, up - side, 0.5f);
            sh.AddDirectionalLight(Vector3.down, down - side, 0.5f);
            RenderSettings.ambientMode = UnityEngine.Rendering.AmbientMode.Custom;
            RenderSettings.ambientProbe = sh;
            filled = true;
        }

        static void PutFillBack()
        {
            if (!filled) return;
            filled = false;
            RenderSettings.ambientProbe = scenesFill;
            RenderSettings.ambientMode = UnityEngine.Rendering.AmbientMode.Trilight;
        }

        static int samples;                  // 0 until asked: samples to a pixel this machine draws the stills with
        static bool proven;

        static int Samples(RenderTexture rt, int wanted)
        {
            if (samples > 0) return samples;
            var d = rt.descriptor;
            d.msaaSamples = Mathf.Max(1, wanted);
            samples = Mathf.Max(1, SystemInfo.GetRenderTextureSupportedMSAASampleCount(d));
            Debug.Log($"[Ranch] stills are drawn with {samples} samples to a pixel (the game asks for {wanted}), " +
                      // Without the setting the machine's driver rounds dark colors into bands (B2323, build.yml).
                      $"{((Environment.GetEnvironmentVariable("GALLIVM_PERF") ?? "").Contains("no_aos_sampling") ? "exact" : "ROUNDED")} color blending");
            return samples;
        }

        /// <summary>True when a picture is one flat color: the sign that this machine's driver cannot draw with several samples.</summary>
        static bool Flat(RenderTexture rt)
        {
            var small = RenderTexture.GetTemporary(64, 36, 0, RenderTextureFormat.ARGB32, RenderTextureReadWrite.sRGB);
            var back = new Texture2D(64, 36, TextureFormat.RGB24, false);
            var was = RenderTexture.active;
            Graphics.Blit(rt, small);
            RenderTexture.active = small;
            back.ReadPixels(new Rect(0, 0, 64, 36), 0, 0);
            RenderTexture.active = was;
            int low = 765, high = 0;
            foreach (var c in back.GetPixels32()) { int v = c.r + c.g + c.b; low = Mathf.Min(low, v); high = Mathf.Max(high, v); }
            UnityEngine.Object.DestroyImmediate(back);
            RenderTexture.ReleaseTemporary(small);
            return high - low < 6;
        }

        /// <summary>The finished still, ready to be read back: the canvas copied into the 8-bit target (sRGB on the way in).</summary>
        public static RenderTexture Develop(RenderTexture canvas)
        {
            PutFillBack();
            if (shade != null) UnityEngine.Object.DestroyImmediate(shade);
            var rt = Target(canvas.width, canvas.height);
            if (canvas != rt) Graphics.Blit(canvas, rt);
            if (canvas != rt && samples > 1 && !proven)
            {
                // The first picture tells: a blank one means the driver can't, and the rest are drawn with one sample as before.
                proven = true;
                if (Flat(rt))
                {
                    Debug.LogWarning($"[Ranch] the first still came out blank with {samples} samples to a pixel: the rest are drawn with one");
                    samples = 1;
                    foreach (var c in canvases.Values)
                        if (c != null) { c.Release(); c.antiAliasing = 1; }
                }
            }
            return rt;
        }

        /// <summary>The texture a still of this size is read back into, made once and kept.</summary>
        public static Texture2D Readback(int width, int height)
        {
            long k = Key(width, height);
            if (!readbacks.TryGetValue(k, out var tex) || tex == null)
            {
                tex = new Texture2D(width, height, TextureFormat.RGB24, false) { name = $"Still readback {width}x{height}", hideFlags = HideFlags.HideAndDontSave };
                readbacks[k] = tex;
            }
            return tex;
        }

        /// <summary>Call once a still is written, with its render target and file.</summary>
        public static void After(RenderTexture rt, string path = null)
        {
            if (rt != null && RenderTexture.active == rt) RenderTexture.active = null;
            shots++;
            long process = -1;
            try { process = System.Diagnostics.Process.GetCurrentProcess().WorkingSet64 / 1048576; } catch (Exception) { }
            long unity = UnityEngine.Profiling.Profiler.GetTotalAllocatedMemoryLong() / 1048576;
            // Resident size stops at the runner's cap, so the swapped-out part is added to see the whole growth.
            try
            {
                foreach (var line in File.ReadLines("/proc/self/status"))
                    if (line.StartsWith("VmSwap:", StringComparison.Ordinal))
                    {
                        var parts = line.Split((char[])null, StringSplitOptions.RemoveEmptyEntries);
                        if (parts.Length > 1 && long.TryParse(parts[1], out long kb) && process >= 0) process += kb / 1024;
                    }
            }
            catch (Exception) { }
            string grew = last >= 0 && process >= 0 ? $" ({(process - last >= 0 ? "+" : "")}{process - last})" : "";
            // Where the growth sits (build 3714 ran out of memory in the style stills while "unity" stayed level):
            // memory Unity holds but no longer uses, the script heap, and what the software graphics driver keeps.
            long reserved = UnityEngine.Profiling.Profiler.GetTotalReservedMemoryLong() / 1048576;
            long scripts = UnityEngine.Profiling.Profiler.GetMonoHeapSizeLong() / 1048576;
            long driver = UnityEngine.Profiling.Profiler.GetAllocatedMemoryForGraphicsDriver() / 1048576;
            Debug.Log($"[Memory] still {shots} {Path.GetFileNameWithoutExtension(path ?? "")}: process with swap {process} MB{grew}, unity {unity} MB, reserved {reserved} MB, scripts {scripts} MB, graphics {driver} MB");
            last = process;
        }
    }
}
