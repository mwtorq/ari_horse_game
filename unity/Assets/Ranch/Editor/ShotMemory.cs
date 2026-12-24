using System;
using System.IO;
using UnityEngine;

namespace Ranch.EditorTools
{
    /// <summary>
    /// Stills and the editor's memory (B809). Check builds with every still were killed for memory on the 13 GB
    /// Linux runner (runs 51637869801, 51652677698). Run 51658008557 showed why unloading unused assets between
    /// stills does not help: Unity's own count stayed at 1.5-2 GB and each unload freed 0 B, while the editor
    /// process sat at 13 GB and swap climbed to 12 GB during the world stills. So the growth is native memory
    /// outside Unity's count (render targets, the software graphics driver). Each still's render target is
    /// destroyed, not only released, and the process size is logged after every still with the still's name, so
    /// the stills that make it grow can be found.
    /// </summary>
    public static class ShotMemory
    {
        static int shots;
        static long last = -1;

        /// <summary>Call once a still is written, with its render target and file.</summary>
        public static void After(RenderTexture rt, string path = null)
        {
            if (rt != null)
            {
                if (RenderTexture.active == rt) RenderTexture.active = null;
                rt.Release();
                UnityEngine.Object.DestroyImmediate(rt);
            }
            shots++;
            long process = -1;
            try { process = System.Diagnostics.Process.GetCurrentProcess().WorkingSet64 / 1048576; } catch (Exception) { }
            long unity = UnityEngine.Profiling.Profiler.GetTotalAllocatedMemoryLong() / 1048576;
            string grew = last >= 0 && process >= 0 ? $" ({(process - last >= 0 ? "+" : "")}{process - last})" : "";
            Debug.Log($"[Memory] still {shots} {Path.GetFileNameWithoutExtension(path ?? "")}: process {process} MB{grew}, unity {unity} MB");
            last = process;
        }
    }
}
