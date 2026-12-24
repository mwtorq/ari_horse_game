using System;
using UnityEditor;
using UnityEngine;

namespace Ranch.EditorTools
{
    /// <summary>
    /// Keeps the editor's memory flat across hundreds of stills (B809). Check builds with every still were killed
    /// for memory on the 13 GB Linux runner (runs 51637869801, 51652677698: the container sat at 13 GB and swap
    /// climbed about 1 GB a minute through the world stills). Each still's render target is destroyed, not only
    /// released, and every few stills the editor lets go of assets nothing uses any more and logs its memory.
    /// Assets that scripts still hold (statics included) stay, so a builder that runs on after its stills keeps
    /// everything it made.
    /// </summary>
    public static class ShotMemory
    {
        const int Every = 6;
        static int shots;

        /// <summary>Call once a still is written, with its render target.</summary>
        public static void After(RenderTexture rt)
        {
            if (rt != null)
            {
                if (RenderTexture.active == rt) RenderTexture.active = null;
                rt.Release();
                UnityEngine.Object.DestroyImmediate(rt);
            }
            if (++shots % Every != 0) return;
            try
            {
                EditorUtility.UnloadUnusedAssetsImmediate(true);
                GC.Collect();
                long unity = UnityEngine.Profiling.Profiler.GetTotalAllocatedMemoryLong() / 1048576;
                long process = -1;
                try { process = System.Diagnostics.Process.GetCurrentProcess().WorkingSet64 / 1048576; } catch (Exception) { }
                Debug.Log($"[Memory] after {shots} stills: unity {unity} MB, process {process} MB");
            }
            catch (Exception e) { Debug.LogWarning("[Memory] still cleanup skipped: " + e.Message); }
        }
    }
}
