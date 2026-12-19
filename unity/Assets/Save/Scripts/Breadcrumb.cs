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

        /// <summary>What the last session was doing when it ended without a pause or quit; null if it ended cleanly.</summary>
        public static string LastCrash { get; private set; }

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
                        LastCrash = last.Length > 200 ? last.Substring(0, 200) : last;
                        Debug.LogWarning("[Save] the last session ended during: " + LastCrash);
                    }
                }
            }
            catch (Exception e) { Debug.LogWarning("[Save] crash marker unreadable: " + e.Message); }
            Mark("starting");
        }

        /// <summary>Records the step the game is in now.</summary>
        public static void Mark(string now)
        {
            if (string.IsNullOrEmpty(now)) return;
            step = now;
            Write(now + "  ·  " + Device());
        }

        /// <summary>The app is pausing or quitting normally: not a crash, whatever comes next.</summary>
        public static void Close() { Write(Closed + " " + step); }

        /// <summary>The app came back from a pause: mark the step again.</summary>
        public static void Resume() { Mark(step); }

        static string Device()
        {
            long used = 0;
            try { used = Profiler.GetTotalAllocatedMemoryLong() / (1024 * 1024); } catch { }
            return SystemInfo.deviceModel + ", " + SystemInfo.systemMemorySize + " MB, " + used + " MB in use, "
                + Screen.width + "x" + Screen.height;
        }

        static void Write(string text)
        {
            if (path == null) return;
            try { File.WriteAllText(path, text); }
            catch (Exception e) { Debug.LogWarning("[Save] crash marker not written: " + e.Message); }
        }
    }
}
