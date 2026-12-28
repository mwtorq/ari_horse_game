using System;
using System.IO;
using UnityEngine;
using UnityEngine.Profiling;

namespace Saves
{
    /// <summary>
    /// A crash marker (B233). iOS closes a game that uses too much memory without a crash report, so the game
    /// writes the step it is in to a tiny file as it goes (title, creator, opening, playing). A normal pause or
    /// quit marks the file as closed cleanly. If the next launch finds a step that was never closed, the game
    /// ended during it: that step, the device and the memory in use at the time are kept as LastCrash and
    /// shown on the title screen, so a crash on someone's iPad tells us where it happened.
    /// Other parts of the game may call Mark with their own finer steps (for example "opening: apartment").
    /// </summary>
    public static class Breadcrumb
    {
        const string Closed = "closed";
        static string path;
        static string step = "starting";
        static string where = "";
        static long peak;
        static int warnings;

        /// <summary>What the last session was doing when it ended without a pause or quit; null if it ended cleanly.</summary>
        public static string LastCrash { get; private set; }

        /// <summary>The most recent crash line with its date, kept until the next crash replaces it (B1400), so the
        /// Memory page can show it after the title screen's one-time line is gone. Null if none was ever recorded.</summary>
        public static string KeptCrash { get; private set; }

        /// <summary>Reads the last session's marker. Called once at boot, before anything marks a step.</summary>
        public static void Boot()
        {
            try
            {
                path = Path.Combine(Application.persistentDataPath, "last_step.txt");
                if (File.Exists(path))
                {
                    string last = File.ReadAllText(path).Trim();
                    if (last.Length > 0 && !last.StartsWith(Closed, StringComparison.Ordinal))
                    {
                        LastCrash = last.Length > 340 ? last.Substring(0, 340) : last;
                        Debug.LogWarning("[Save] the last session ended during: " + LastCrash);
                    }
                }
                string kept = Path.Combine(Application.persistentDataPath, "last_crash.txt");
                if (LastCrash != null)
                {
                    KeptCrash = DateTime.Now.ToString("MMM d, h:mm tt") + ": " + LastCrash;
                    File.WriteAllText(kept, KeptCrash);
                }
                else if (File.Exists(kept)) KeptCrash = File.ReadAllText(kept).Trim();
            }
            catch (Exception e) { Debug.LogWarning("[Save] crash marker unreadable: " + e.Message); }
            Application.lowMemory += OnLowMemory;
            Mark("starting");
        }

        /// <summary>Records the step the game is in now.</summary>
        public static void Mark(string now)
        {
            if (string.IsNullOrEmpty(now)) return;
            step = now;
            Write(Line());
        }

        /// <summary>Rewrites the marker with fresh memory figures and where the player is, so a crash
        /// mid-play shows the memory just before it (called every few seconds by the save director).</summary>
        public static void Refresh(string place)
        {
            where = place ?? "";
            Write(Line());
        }

        /// <summary>Rewrites the marker with fresh memory figures, for the same step and place (B1143).</summary>
        public static void Again() { Write(Line()); }

        // iOS warns before it closes a game for memory: note it (it shows in the crash line) and free
        // whatever Unity can let go of.
        static void OnLowMemory()
        {
            warnings++;
            Write(Line());
            try { Resources.UnloadUnusedAssets(); GC.Collect(); } catch { }
        }

        static string Line()
        {
            string s = step;
            if (where.Length > 0) s += " " + where;
            if (warnings > 0) s += ", " + warnings + " low-memory warning" + (warnings > 1 ? "s" : "");
            return s + "  ·  " + Device();
        }

        /// <summary>The app is pausing or quitting normally: not a crash, whatever comes next.</summary>
        public static void Close() { Write(Closed + " " + step); }

        /// <summary>The app came back from a pause: mark the step again.</summary>
        public static void Resume() { Mark(step); }

        static string Device()
        {
            long used = 0;
            try { used = Profiler.GetTotalAllocatedMemoryLong() / (1024 * 1024); } catch { }
            if (used > peak) peak = used;
            return SystemInfo.deviceModel + ", " + SystemInfo.systemMemorySize + " MB, " + used + " MB in use (peak "
                + peak + "), " + Ranch.RanchMemory.Report() + ", " + GameScreen.width + "x" + GameScreen.height + ", " + Mathf.RoundToInt(Time.realtimeSinceStartup / 60f) + " min";
        }

        static void Write(string text)
        {
            if (path == null) return;
            try { File.WriteAllText(path, text); }
            catch (Exception e) { Debug.LogWarning("[Save] crash marker not written: " + e.Message); }
        }
    }
}
