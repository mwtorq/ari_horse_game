using System.Collections.Generic;
using System.Globalization;
using Ranch;
using UnityEngine;

namespace Economy
{
    /// <summary>
    /// Every ribbon and championship cup you have won (backlog B427), kept with the save and shown in the bag:
    /// the game day and time it was won, the event, the place, the horse and the score or time. The shows call
    /// Record when a round places 1st to 3rd; the town championships call it for every place they pay.
    /// </summary>
    public static class Ribbons
    {
        const string Key = "econ_ribbons";
        const int Keep = 300;

        public class Won
        {
            public int day, place;              // place 0 is 1st
            public float hour;
            public string what, horse, result;
            public int cup;                     // 0 a show ribbon, 1 a championship, 2 a grand final
            public string Icon => cup == 2 ? "cup_grand" : cup == 1 && place == 0 ? "cup" : "ribbon_" + Mathf.Clamp(place + 1, 1, 6);
            public string Place => place == 0 ? "1st" : place == 1 ? "2nd" : place == 2 ? "3rd" : (place + 1) + "th";
            public string When
            {
                get
                {
                    int h = Mathf.FloorToInt(hour) % 24, m = Mathf.FloorToInt((hour - Mathf.Floor(hour)) * 60f);
                    return $"Day {day}, {(h % 12 == 0 ? 12 : h % 12)}:{m:00} {(h < 12 ? "AM" : "PM")}";
                }
            }
        }

        static List<Won> cache;
        static string cacheText;

        /// <summary>Writes a win down. The horse is the one you are riding (or rode last).</summary>
        public static void Record(string what, int place, string result, int cup = 0)
        {
            try
            {
                var clock = RanchClock.Instance;
                var p = Object.FindFirstObjectByType<RanchPlayer>();
                RanchHorse h = p != null ? (p.Mount != null ? p.Mount : p.Companion) : null;
                string horse = h == null ? "" : h.Needs != null ? h.Needs.displayName : h.gameObject.name;
                string line = string.Format(CultureInfo.InvariantCulture, "{0}|{1:0.00}|{2}|{3}|{4}|{5}|{6}",
                    clock != null ? clock.day : 1, clock != null ? clock.hour : 12f, Clean(what), place, Clean(horse), Clean(result), cup);
                string all = RanchStore.GetText(Key, "");
                all = all.Length > 0 ? all + "\n" + line : line;
                var lines = all.Split('\n');
                if (lines.Length > Keep) all = string.Join("\n", lines, lines.Length - Keep, Keep);
                RanchStore.SetText(Key, all);
            }
            catch (System.Exception e) { Debug.LogWarning("[Economy] ribbon not recorded: " + e.Message); }
        }

        static string Clean(string s) => (s ?? "").Replace("|", " ").Replace("\n", " ");

        /// <summary>All wins, the newest first.</summary>
        public static List<Won> All()
        {
            string text = RanchStore.GetText(Key, "");
            if (cache != null && text == cacheText) return cache;
            cacheText = text;
            cache = new List<Won>();
            foreach (string line in text.Split('\n'))
            {
                var f = line.Split('|');
                if (f.Length < 7) continue;
                int.TryParse(f[0], out int day);
                float.TryParse(f[1], NumberStyles.Float, CultureInfo.InvariantCulture, out float hour);
                int.TryParse(f[3], out int place);
                int.TryParse(f[6], out int cup);
                cache.Add(new Won { day = day, hour = hour, what = f[2], place = place, horse = f[4], result = f[5], cup = cup });
            }
            cache.Reverse();
            return cache;
        }

        static readonly Dictionary<string, Texture2D> icons = new Dictionary<string, Texture2D>();
        /// <summary>The picture of a shop item, ribbon or cup (Economy/Resources/Icons), or null when there is none.</summary>
        public static Texture2D Icon(string id)
        {
            if (string.IsNullOrEmpty(id)) return null;
            if (!icons.TryGetValue(id, out var t)) { t = Resources.Load<Texture2D>("Icons/" + id); icons[id] = t; }
            return t;
        }
    }
}
