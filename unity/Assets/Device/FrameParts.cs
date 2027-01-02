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

        // The drawing step holds three things: the world's cameras, the buttons and words drawn after them, and the wait
        // for the graphics chip. The cameras are timed by themselves, and the chip's own time for a picture is read where
        // the device gives it, so the Memory page can tell these apart (B2042).
        static int finishAt = -1;
        static long frameStart, restTicks;
        static int restAt = -1;
        static long worldTicks, worldStart;
        static double chipMs, mainMs, drawMs, waitMs, lastMainMs;
        static int chipFrames, timedFrames;
        static readonly FrameTiming[] timing = new FrameTiming[1];

        /// <summary>The slowest steps of the last few seconds of play, measured while no page covered the world; else of the
        /// last few seconds whatever was showing. Empty until the first reading.</summary>
        public static string Report => latestOpen.Length > 0 ? latestOpen : latest;

        /// <summary>HeatGuard says each frame whether a page or the map covers the world: those seconds are not the game's pace.</summary>
        public static void Covered(bool covered) { if (covered) hidden = true; }

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]
        static void Begin()
        {
            // Every line the game writes to the device's log also had the list of calls that led to it worked out, which
            // costs far more than the line (B2042). Plain lines and warnings go without; errors keep theirs.
            if (!Application.isEditor)
            {
                try
                {
                    Application.SetStackTraceLogType(LogType.Log, StackTraceLogType.None);
                    Application.SetStackTraceLogType(LogType.Warning, StackTraceLogType.None);
                }
                catch (System.Exception) { }
            }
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
            used = new long[names.Length];
            holdMs = new double[names.Length];
            holds = new int[names.Length];
            last = windowStart = Stopwatch.GetTimestamp();
            loop.subSystemList = phases;
            PlayerLoop.SetPlayerLoop(loop);
            finishAt = System.Array.IndexOf(names, "FinishFrameRendering");
            restAt = System.Array.IndexOf(names, "PlayerUpdateTime");
            UnityEngine.Rendering.RenderPipelineManager.beginContextRendering += (c, cams) => worldStart = Stopwatch.GetTimestamp();
            UnityEngine.Rendering.RenderPipelineManager.endContextRendering += (c, cams) =>
            {
                if (worldStart != 0) worldTicks += Stopwatch.GetTimestamp() - worldStart;
                worldStart = 0;
            };
        }

        // Every time the drawing stood still for a tenth of a second or more in play since the game started, so the page tells
        // whether the first minute still has them (B2042).
        static int stalls;
        static double stallMs;
        static float lastStall;
        // And every step that held a picture up for 60 ms or more: how many times and how long in all, so one picture of the
        // page taken later still tells what the first half minute was like (B2042: "Was unplayable for 30 secs or so").
        static int[] holds;
        static double[] holdMs;
        static long[] used;                 // memory used up in each step, in bytes: what has to be swept later
        static long heapAt;

        /// <summary>For the Memory page: how many drawing stalls there were in play, how long in all, and how long ago the last was.</summary>
        public static string Stalls => stalls == 0 ? "" :
            $"{stalls}, {stallMs / 1000.0:0.0} s in all, the last {Mathf.Max(0f, Time.unscaledTime - lastStall):0} s ago";

        /// <summary>For the Memory page: the steps that held the game up the longest in play since it started.</summary>
        public static string Holds
        {
            get
            {
                if (holds == null) return "";
                words.Clear();
                int before = -1;
                for (int n = 0; n < 4; n++)
                {
                    int best = -1;
                    for (int i = 1; i < holds.Length; i++)
                        if (holds[i] > 0 && (before < 0 || holdMs[i] < holdMs[before] || holdMs[i] == holdMs[before] && i > before)
                            && (best < 0 || holdMs[i] > holdMs[best])) best = i;
                    if (best < 0) break;
                    if (words.Length > 0) words.Append(", ");
                    words.Append(names[best]).Append(' ').Append(holds[best]).Append("x ").Append((holdMs[best] / 1000.0).ToString("0.0")).Append(" s");
                    before = best;
                }
                return words.ToString();
            }
        }

        static void Mark(int index)
        {
            long now = Stopwatch.GetTimestamp();
            if (current >= 0 && current == finishAt && (now - last) * 10 > Stopwatch.Frequency && !Ranch.LoadCard.Up)
            {
                stalls++; stallMs += (now - last) * 1000.0 / Stopwatch.Frequency; lastStall = Time.unscaledTime;
            }
            if (current > 0 && (now - last) * 1000 >= Stopwatch.Frequency * 60 && !Ranch.LoadCard.Up)
            {
                holds[current]++; holdMs[current] += (now - last) * 1000.0 / Stopwatch.Frequency;
            }
            long heap = System.GC.GetTotalMemory(false);
            if (current >= 0 && heap > heapAt) used[current] += heap - heapAt;
            heapAt = heap;
            if (current >= 0) { ticks[current] += now - last; if (now - last > worst[current]) worst[current] = now - last; }
            // Where the game rests to keep to its pace: between the steps, or in the step that reads the clock.
            if (current == 0 || current == restAt) restTicks += now - last;
            last = now;
            if (index == 1)
            {
                frames++;
                // Android is told how long the game worked on the picture just finished (AndroidPace, B2042).
                Chip();
                if (lastMainMs > 0.0) AndroidPace.Frame(lastMainMs / 1000.0);
                else if (frameStart != 0) AndroidPace.Frame((now - frameStart - restTicks) / (double)Stopwatch.Frequency);
                frameStart = now; restTicks = 0;
                if ((now - windowStart) / (double)Stopwatch.Frequency >= WindowSeconds) Roll(now);
            }
            current = index;
        }

        /// <summary>The graphics chip's time for the latest picture it has reported (none on devices that do not say).</summary>
        static void Chip()
        {
            try
            {
                lastMainMs = 0.0;
                FrameTimingManager.CaptureFrameTimings();
                if (FrameTimingManager.GetLatestTimings(1, timing) == 0) return;
                if (timing[0].gpuFrameTime > 0.0) { chipMs += timing[0].gpuFrameTime; chipFrames++; }
                // Unity's own account of a recent picture: the main thread's work, the drawing thread's, and the wait for
                // the screen and for the game's pace.
                if (timing[0].cpuMainThreadFrameTime > 0.0)
                {
                    lastMainMs = System.Math.Max(timing[0].cpuMainThreadFrameTime, timing[0].cpuRenderThreadFrameTime);      // the busier of the two, for AndroidPace
                    mainMs += timing[0].cpuMainThreadFrameTime;
                    drawMs += timing[0].cpuRenderThreadFrameTime;
                    waitMs += timing[0].cpuMainThreadPresentWaitTime;
                    timedFrames++;
                }
            }
            catch (System.Exception) { }
        }

        static readonly StringBuilder words = new StringBuilder();

        static void Roll(long now)
        {
            double toMs = 1000.0 / Stopwatch.Frequency / Mathf.Max(1, frames);
            words.Clear();
            words.Append(((now - windowStart) * toMs).ToString("0")).Append(" ms a picture");
            double finish = finishAt >= 0 ? ticks[finishAt] * toMs : 0.0, world = worldTicks * toMs;
            for (int n = 0; n < Shown; n++)
            {
                int best = -1;
                for (int i = 0; i < ticks.Length; i++) if (ticks[i] > 0 && (best < 0 || ticks[i] > ticks[best])) best = i;
                if (best < 0 || ticks[best] * toMs < 0.5) break;
                words.Append(n == 0 ? ": " : ", ").Append(names[best]).Append(' ').Append((ticks[best] * toMs).ToString("0.#"));
                ticks[best] = 0;
            }
            if (world >= 0.5 && finish >= world)
                words.Append("; of the drawing: the world ").Append(world.ToString("0.#")).Append(", buttons and waiting ").Append((finish - world).ToString("0.#"));
            if (timedFrames > 0)
                words.Append("; main thread ").Append((mainMs / timedFrames).ToString("0.#")).Append(", drawing thread ").Append((drawMs / timedFrames).ToString("0.#"))
                     .Append(", waiting ").Append((waitMs / timedFrames).ToString("0.#"));
            if (chipFrames > 0) words.Append("; graphics chip ").Append((chipMs / chipFrames).ToString("0.#"));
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
            long all = 0; int most = -1;
            for (int i = 0; i < used.Length; i++) { all += used[i]; if (most < 0 || used[i] > used[most]) most = i; }
            if (most >= 0 && all / 1024 / Mathf.Max(1, frames) >= 1)
                words.Append("; memory used up ").Append(all / 1024 / Mathf.Max(1, frames)).Append(" KB a picture, most in ").Append(names[most])
                     .Append(' ').Append(used[most] / 1024 / Mathf.Max(1, frames));
            latest = words.ToString();
            if (!hidden) latestOpen = latest;
            for (int i = 0; i < ticks.Length; i++) { ticks[i] = 0; worst[i] = 0; used[i] = 0; }
            frames = 0; windowStart = now; hidden = false;
            worldTicks = 0; chipMs = 0.0; chipFrames = 0;
            mainMs = 0.0; drawMs = 0.0; waitMs = 0.0; timedFrames = 0;
        }
    }
}
