using System;
using System.Collections.Generic;
using System.IO;
using System.Runtime.InteropServices;
using UnityEngine;

namespace DeviceFit
{
    /// <summary>
    /// Tells Android how long a picture took and how long it may take (B2042; user, Dec 31, 2026: "Android 3736 is unplayable
    /// because frames/sec is unstable and keeps going low - 13 or less even when cool"). A game held at 30 pictures a second
    /// rests between pictures, and an Android phone reads that rest as "not busy": it slows its processor cores or moves the
    /// game to its small ones, and then every picture takes longer on the same work. Android 13 and later take a hint
    /// instead (the performance hint session of the Android NDK): the game names its threads, says how long a picture may
    /// take, and reports how long each one took, and the phone keeps the cores fast enough to make it.
    ///
    /// Android only. An iPhone or iPad has nothing like it to ask and does not need it: iOS schedules by the work itself.
    /// On a PC this does nothing. No Java and no manifest change: the calls are in libandroid, as the heat reading's are.
    /// </summary>
    public static class AndroidPace
    {
        /// <summary>For the Memory page: empty when off, else how many of the game's threads the phone was told about.</summary>
        public static string Report => threads > 0 ? $"; Android pace hints on ({threads} threads)" : off != null ? "; Android pace hints off (" + off + ")" : "";

        static int threads;
        static string off;

#if UNITY_ANDROID && !UNITY_EDITOR
        [DllImport("android")] static extern IntPtr APerformanceHint_getManager();
        [DllImport("android")] static extern IntPtr APerformanceHint_createSession(IntPtr manager, int[] threadIds, UIntPtr size, long initialTargetWorkDurationNanos);
        [DllImport("android")] static extern int APerformanceHint_updateTargetWorkDuration(IntPtr session, long targetDurationNanos);
        [DllImport("android")] static extern int APerformanceHint_reportActualWorkDuration(IntPtr session, long actualDurationNanos);

        static IntPtr session;
        static bool tried;
        static int targetFrames;

        /// <summary>Android's API level from the system's own description ("Android OS 14 / API-34 (...)"), 0 if unreadable.</summary>
        static int ApiLevel()
        {
            string os = SystemInfo.operatingSystem ?? "";
            int at = os.IndexOf("API-", StringComparison.Ordinal);
            if (at < 0) return 0;
            int n = 0;
            for (int i = at + 4; i < os.Length && char.IsDigit(os[i]); i++) n = n * 10 + (os[i] - '0');
            return n;
        }

        /// <summary>The game's own working threads: Unity's main thread, its drawing thread and its job workers, by the names
        /// the system lists for this process.</summary>
        static int[] WorkThreads()
        {
            var found = new List<int>();
            foreach (string dir in Directory.GetDirectories("/proc/self/task"))
            {
                if (!int.TryParse(Path.GetFileName(dir), out int id)) continue;
                string name;
                try { name = File.ReadAllText(dir + "/comm").Trim(); } catch (Exception) { continue; }
                if (name.StartsWith("UnityMain", StringComparison.Ordinal) || name.StartsWith("UnityGfx", StringComparison.Ordinal) ||
                    name.StartsWith("Job.", StringComparison.OrdinalIgnoreCase))
                    found.Add(id);
            }
            return found.ToArray();
        }

        static long TargetNanos(int frames) => (long)(1e9 / Mathf.Clamp(frames, 15, 120) * 0.9);

        static void Begin()
        {
            tried = true;
            try
            {
                int api = ApiLevel();
                if (api < 33) { off = api > 0 ? "Android before 13" : "version not readable"; return; }
                int[] ids = WorkThreads();
                if (ids.Length == 0) { off = "threads not listed"; return; }
                IntPtr manager = APerformanceHint_getManager();
                if (manager == IntPtr.Zero) { off = "not offered by this phone"; return; }
                targetFrames = Application.targetFrameRate > 0 ? Application.targetFrameRate : 60;
                session = APerformanceHint_createSession(manager, ids, (UIntPtr)ids.Length, TargetNanos(targetFrames));
                if (session == IntPtr.Zero) { off = "refused by this phone"; return; }
                threads = ids.Length;
                Debug.Log($"[Heat] Android pace hints: {threads} threads, API {api}");
            }
            catch (Exception e)
            {
                session = IntPtr.Zero; threads = 0;
                off = e.GetType().Name;
            }
        }
#endif

        /// <summary>Once a picture, from the step clock: how long the game worked on the picture just finished, in seconds,
        /// without the rest it took to keep to its pace.</summary>
        public static void Frame(double workSeconds)
        {
#if UNITY_ANDROID && !UNITY_EDITOR
            // Not in the first seconds: Unity's own threads are all there only once the first scene runs.
            if (!tried) { if (Time.realtimeSinceStartup < 5f) return; Begin(); }
            if (session == IntPtr.Zero || workSeconds <= 0.0 || workSeconds > 1.0) return;      // a loading stall is not a pace
            try
            {
                int frames = Application.targetFrameRate > 0 ? Application.targetFrameRate : 60;
                if (frames != targetFrames)
                {
                    targetFrames = frames;
                    APerformanceHint_updateTargetWorkDuration(session, TargetNanos(frames));
                }
                APerformanceHint_reportActualWorkDuration(session, Math.Max(1L, (long)(workSeconds * 1e9)));
            }
            catch (Exception e)
            {
                session = IntPtr.Zero; threads = 0;
                off = e.GetType().Name;
            }
#endif
        }
    }
}
