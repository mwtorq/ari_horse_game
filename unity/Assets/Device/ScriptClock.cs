using System.Diagnostics;
using System.Text;

namespace DeviceFit
{
    /// <summary>
    /// Which of the game's busiest scripts take the time of a picture (B2042; user, Jan 1, 2027: "Android 3736 is unplayable
    /// because frames/sec is unstable and keeps going low", with the Memory page showing 34 of 79 ms in scripts' Update).
    /// Each of them reads a clock around its own Update, and the Memory page's Heat line names the slowest few in
    /// milliseconds a picture, so one picture of that page says which one to fix. A few millionths of a second a call.
    /// In brackets: how many run in a picture, and the longest single call when it was 8 ms or more (a stall).
    /// The same on iPhone, iPad, Android and Windows.
    ///
    /// Every other script's Update, LateUpdate and OnGUI is clocked too: the build writes the same lines around them before it
    /// compiles (Tools/ci/script_clocks.py), so the sources stay as they are and no script can be slow unseen (user, Jan 1,
    /// 2027: "Unresponsiveness still not fixed", when 6 of 9 milliseconds of Update had no name). Also kept: how much memory
    /// each one uses up a picture, which is what has to be swept, and every call that held the game up since it started.
    /// </summary>
    public static partial class ScriptClock
    {
        public const int People = 0, Walkers = 1, Horses = 2, HorsesLate = 3, Pets = 4, Merfolk = 5, CityTraffic = 6, Cars = 7, Places = 8;
        // The build's own list, after these (script_clocks.py). Without it there are only these.
        static partial void More(ref string[] more);
        static string[] All()
        {
            string[] more = null;
            More(ref more);
            if (more == null) return Known;
            var all = new string[Known.Length + more.Length];
            Known.CopyTo(all, 0);
            more.CopyTo(all, Known.Length);
            return all;
        }
        const int KnownCount = 9;
        static readonly string[] Known = { "townsfolk", "city walkers", "horses", "horse poses", "pets", "merfolk", "city life", "cars", "places coming in" };
        static readonly string[] Names = All();
        static readonly long[] ticks = new long[Names.Length];
        // The longest single call of each part: a part that is quick on average but holds one picture up for a long time
        // (a stall) shows here and nowhere else.
        static readonly long[] worst = new long[Names.Length];
        static readonly int[] calls = new int[Names.Length];
        static readonly long[] used = new long[Names.Length];        // memory used up, in bytes
        static long heapAt;
        // Calls of 40 ms or more in play (no loading card up) since the game started: how many, and how long in all.
        static readonly int[] holds = new int[Names.Length];
        static readonly double[] holdMs = new double[Names.Length];
        static int frames, lastFrame = -1;
        static long windowStart = Stopwatch.GetTimestamp();
        static string latest = "";

        public static long Start()
        {
            heapAt = System.GC.GetTotalMemory(false);
            return Stopwatch.GetTimestamp();
        }

        /// <summary>For the scripts the build clocks by itself: their number in its own list.</summary>
        public static void StopMore(int n, long start) => Stop(KnownCount + n, start);

        public static void Stop(int part, long start)
        {
            long now = Stopwatch.GetTimestamp();
            if ((uint)part >= (uint)ticks.Length) return;
            long heap = System.GC.GetTotalMemory(false);
            if (heap > heapAt) used[part] += heap - heapAt;
            heapAt = heap;
            if ((now - start) * 25 >= Stopwatch.Frequency && !Ranch.LoadCard.Up) { holds[part]++; holdMs[part] += (now - start) * 1000.0 / Stopwatch.Frequency; }
            ticks[part] += now - start;
            if (now - start > worst[part]) worst[part] = now - start;
            calls[part]++;
            int f = UnityEngine.Time.frameCount;
            if (f != lastFrame) { lastFrame = f; frames++; }
            if (now - windowStart >= Stopwatch.Frequency * 5L) Roll(now);
        }

        /// <summary>The busiest parts of the last five seconds: milliseconds a picture and how many are running.</summary>
        public static string Report => latest;

        static string latestUse = "";
        /// <summary>The scripts that used up the most memory in the last five seconds, in KB a picture.</summary>
        public static string Use => latestUse;

        /// <summary>The scripts that held the game up the longest since it started: how many times 40 ms or more, and how long in all.</summary>
        public static string Holds
        {
            get
            {
                words.Clear();
                int last = -1;
                for (int n = 0; n < 5; n++)
                {
                    int best = -1;
                    for (int i = 0; i < holdMs.Length; i++)
                        if (holds[i] > 0 && (last < 0 || holdMs[i] < holdMs[last] || holdMs[i] == holdMs[last] && i > last)
                            && (best < 0 || holdMs[i] > holdMs[best])) best = i;
                    if (best < 0) break;
                    if (words.Length > 0) words.Append(", ");
                    words.Append(Names[best]).Append(' ').Append(holds[best]).Append("x ").Append((holdMs[best] / 1000.0).ToString("0.0")).Append(" s");
                    last = best;
                }
                return words.ToString();
            }
        }

        static readonly StringBuilder words = new StringBuilder();

        static void Roll(long now)
        {
            double toMs = 1000.0 / Stopwatch.Frequency / System.Math.Max(1, frames);
            words.Clear();
            for (int n = 0; n < 6; n++)
            {
                int best = -1;
                for (int i = 0; i < ticks.Length; i++) if (ticks[i] > 0 && (best < 0 || ticks[i] > ticks[best])) best = i;
                if (best < 0 || ticks[best] * toMs < 0.2) break;
                if (words.Length > 0) words.Append(", ");
                words.Append(Names[best]).Append(' ').Append((ticks[best] * toMs).ToString("0.#"))
                     .Append(" (").Append(calls[best] / System.Math.Max(1, frames));
                double longest = worst[best] * 1000.0 / Stopwatch.Frequency;
                if (longest >= 8.0) words.Append(", longest ").Append(longest.ToString("0"));
                words.Append(')');
                ticks[best] = 0;
            }
            latest = words.ToString();
            words.Clear();
            for (int n = 0; n < 4; n++)
            {
                int best = -1;
                for (int i = 0; i < used.Length; i++) if (used[i] > 0 && (best < 0 || used[i] > used[best])) best = i;
                double kb = best < 0 ? 0.0 : used[best] / 1024.0 / System.Math.Max(1, frames);
                if (kb < 1.0) break;
                if (words.Length > 0) words.Append(", ");
                words.Append(Names[best]).Append(' ').Append(kb.ToString("0"));
                used[best] = 0;
            }
            latestUse = words.ToString();
            for (int i = 0; i < ticks.Length; i++) { ticks[i] = 0; calls[i] = 0; worst[i] = 0; used[i] = 0; }
            frames = 0; windowStart = now;
        }
    }
}
