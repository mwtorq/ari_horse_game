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
    /// </summary>
    public static class ScriptClock
    {
        public const int People = 0, Walkers = 1, Horses = 2, HorsesLate = 3, Pets = 4, Merfolk = 5, CityTraffic = 6, Cars = 7, Places = 8;
        static readonly string[] Names = { "townsfolk", "city walkers", "horses", "horse poses", "pets", "merfolk", "city life", "cars", "places coming in" };
        static readonly long[] ticks = new long[Names.Length];
        // The longest single call of each part: a part that is quick on average but holds one picture up for a long time
        // (a stall) shows here and nowhere else.
        static readonly long[] worst = new long[Names.Length];
        static readonly int[] calls = new int[Names.Length];
        static int frames, lastFrame = -1;
        static long windowStart = Stopwatch.GetTimestamp();
        static string latest = "";

        public static long Start() => Stopwatch.GetTimestamp();

        public static void Stop(int part, long start)
        {
            long now = Stopwatch.GetTimestamp();
            ticks[part] += now - start;
            if (now - start > worst[part]) worst[part] = now - start;
            calls[part]++;
            int f = UnityEngine.Time.frameCount;
            if (f != lastFrame) { lastFrame = f; frames++; }
            if (now - windowStart >= Stopwatch.Frequency * 5L) Roll(now);
        }

        /// <summary>The busiest parts of the last five seconds: milliseconds a picture and how many are running.</summary>
        public static string Report => latest;

        static readonly StringBuilder words = new StringBuilder();

        static void Roll(long now)
        {
            double toMs = 1000.0 / Stopwatch.Frequency / System.Math.Max(1, frames);
            words.Clear();
            for (int n = 0; n < 4; n++)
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
            for (int i = 0; i < ticks.Length; i++) { ticks[i] = 0; calls[i] = 0; worst[i] = 0; }
            frames = 0; windowStart = now;
        }
    }
}
