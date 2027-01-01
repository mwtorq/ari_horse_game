using System.Collections.Generic;
using System.Diagnostics;
using System.Text;
using UnityEngine;
using UnityEngine.LowLevel;

namespace DeviceFit
{
    /// <summary>
    /// Where the time of a picture goes (B1974; user, Dec 30, 2026: "Android jittery and not immediately responsive to
    /// movements now", a phone at 5 of 30 frames a second with nothing on the Memory page to say why). Unity makes a picture
    /// in about a hundred steps (scripts, animation, physics, drawing, the HUD). A clock is read between every two of them,
    /// and the Memory page's Heat line names the slowest few with their milliseconds, so one picture of that page tells
    /// which part of the game is slow on that device. The reading itself costs a few millionths of a second a picture.
    /// The same on iPhone, iPad and Android; a PC has no Heat line.
    /// </summary>
    public static class FrameParts
    {
        const double WindowSeconds = 5.0;
        const int Shown = 5;

        static string[] names;
        static long[] ticks, worst;         // worst: the longest one run of each step in the window (a stall, B2042)
        static int gcThen = -1;
        static int current = -1, frames;
        static long last, windowStart;
        static bool hidden;
        static string latest = "", latestOpen = "";

        /// <summary>The slowest steps of the last few seconds of play, measured while no page covered the world; else of the
        /// last few seconds whatever was showing. Empty until the first reading.</summary>
        public static string Report => latestOpen.Length > 0 ? latestOpen : latest;

        /// <summary>HeatGuard says each frame whether a page or the map covers the world: those seconds are not the game's pace.</summary>
        public static void Covered(bool covered) { if (covered) hidden = true; }

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]
        static void Begin()
        {
            if (names != null || Application.isEditor || PcPlay.PcInput.On) return;
            try { Install(); }
            catch (System.Exception e) { names = new string[0]; UnityEngine.Debug.Log("[Heat] no step clock on this device: " + e.GetType().Name); }
        }

        static void Install()
        {
            var loop = PlayerLoop.GetCurrentPlayerLoop();
            var phases = loop.subSystemList;
            if (phases == null) { names = new string[0]; return; }
            var found = new List<string> { "between pictures" };
            for (int p = 0; p < phases.Length; p++)
            {
                var steps = phases[p].subSystemList;
                if (steps == null || steps.Length == 0) continue;
                var with = new List<PlayerLoopSystem>(steps.Length * 2 + 1);
                for (int s = 0; s < steps.Length; s++)
                {
                    int index = found.Count;
                    found.Add(steps[s].type != null ? steps[s].type.Name : "step " + index);
                    with.Add(new PlayerLoopSystem { type = typeof(FrameParts), updateDelegate = () => Mark(index) });
                    with.Add(steps[s]);
                }
                with.Add(new PlayerLoopSystem { type = typeof(FrameParts), updateDelegate = () => Mark(0) });      // the gap up to the next phase
                phases[p].subSystemList = with.ToArray();
            }
            names = found.ToArray();
            ticks = new long[names.Length];
            worst = new long[names.Length];
            last = windowStart = Stopwatch.GetTimestamp();
            loop.subSystemList = phases;
            PlayerLoop.SetPlayerLoop(loop);
        }

        static void Mark(int index)
        {
            long now = Stopwatch.GetTimestamp();
            if (current >= 0) { ticks[current] += now - last; if (now - last > worst[current]) worst[current] = now - last; }
            last = now;
            if (index == 1) { frames++; if ((now - windowStart) / (double)Stopwatch.Frequency >= WindowSeconds) Roll(now); }
            current = index;
        }

        static readonly StringBuilder words = new StringBuilder();

        static void Roll(long now)
        {
            double toMs = 1000.0 / Stopwatch.Frequency / Mathf.Max(1, frames);
            words.Clear();
            words.Append(((now - windowStart) * toMs).ToString("0")).Append(" ms a picture");
            for (int n = 0; n < Shown; n++)
            {
                int best = -1;
                for (int i = 0; i < ticks.Length; i++) if (ticks[i] > 0 && (best < 0 || ticks[i] > ticks[best])) best = i;
                if (best < 0 || ticks[best] * toMs < 0.5) break;
                words.Append(n == 0 ? ": " : ", ").Append(names[best]).Append(' ').Append((ticks[best] * toMs).ToString("0.#"));
                ticks[best] = 0;
            }
            // A steady pace and a pace broken by stalls read the same as an average (B2042: "unstable and keeps going low").
            // So the longest single run of any step is named too when it was 50 ms or more, and how often memory was swept.
            int slow = -1;
            for (int i = 1; i < worst.Length; i++) if (slow < 0 || worst[i] > worst[slow]) slow = i;
            if (slow >= 0 && worst[slow] * 1000.0 / Stopwatch.Frequency >= 50.0)
                words.Append("; longest stall ").Append(names[slow]).Append(' ').Append((worst[slow] * 1000.0 / Stopwatch.Frequency).ToString("0"));
            try
            {
                int gc = System.GC.CollectionCount(0);
                if (gcThen >= 0 && gc > gcThen) words.Append("; memory swept ").Append(gc - gcThen).Append("x");
                gcThen = gc;
            }
            catch (System.Exception) { }
            latest = words.ToString();
            if (!hidden) latestOpen = latest;
            for (int i = 0; i < ticks.Length; i++) { ticks[i] = 0; worst[i] = 0; }
            frames = 0; windowStart = now; hidden = false;
        }
    }
}
