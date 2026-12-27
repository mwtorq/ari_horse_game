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
    /// Until Dec 27, 2026 the save cut the list off after 32 letters, so none of it ever showed (user: "Are ribbons
    /// properly being tracked in your bag??", B1765); Restore brings back the ones the save still tells of.
    /// </summary>
    public static class Ribbons
    {
        const string Key = "econ_ribbons";
        const string MendedKey = "econ_ribbons_mended";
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
                    if (day <= 0) return "Your best so far";       // brought back from the save, which kept no day (B1765)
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
                Restore();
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

        /// <summary>Once for each save made before the ribbons were kept whole (B1765): the championship cups and ribbons,
        /// whose places the save has; Marlowe's keepsakes; the first ribbon, whose beginning was kept; and one ribbon for
        /// the best round at each show that is judged by its score. The other everyday ribbons were never written down.</summary>
        static void Restore()
        {
            if (RanchStore.GetInt(MendedKey, 0) != 0 || RanchClock.Instance == null) return;
            RanchStore.SetInt(MendedKey, 1);
            try
            {
                var found = new List<(int day, float hour, string line)>();
                string Line(int day, float hour, string what, int place, string result, int cup) =>
                    string.Format(CultureInfo.InvariantCulture, "{0}|{1:0.00}|{2}|{3}||{4}|{5}", day, hour, what, place, result, cup);
                string bestShow = "";
                foreach (string old in RanchStore.GetText(Key, "").Split('\n'))
                {
                    var f = old.Split('|');
                    if (f.Length >= 7) { int.TryParse(f[0], out int d); found.Add((d, 0f, old)); continue; }
                    if (f.Length < 5 || f[2].StartsWith("Championship") || f[2].StartsWith("Grand Final")) continue;
                    if (!int.TryParse(f[0], out int day) || !int.TryParse(f[3], out int place) || place < 0 || place > 2) continue;
                    float.TryParse(f[1], NumberStyles.Float, CultureInfo.InvariantCulture, out float hour);
                    found.Add((day, hour, Line(day, hour, f[2], place, "", 0)));
                    bestShow = f[2] + place;
                }
                foreach (var (day, hour, what, place, final) in RanchChampionship.Placed())
                    found.Add((day, hour, Line(day, hour, what, place, "", final ? 2 : 1)));
                foreach (var (what, result, cup) in Theater.GrandTheater.KeepsakesGiven())
                    found.Add((0, 0f, Line(0, 0f, what, 0, result, cup)));
                void Best(string what, int place, string result)
                {
                    if (place < 3 && bestShow != what + place) found.Add((0, 0f, Line(0, 0f, what, place, result, 0)));
                }
                int jump = RanchShow.Best, cross = CrossCountry.Best, dressage = Backlog.DressageShow.Best;
                float barrels = RanchRace.Best("barrel");
                Best("Show jumping", jump >= 90 ? 0 : jump >= 60 ? 1 : jump >= 30 ? 2 : 3, jump + " points");
                Best("Cross-country", cross >= 90 ? 0 : cross >= 60 ? 1 : cross >= 30 ? 2 : 3, cross + " points");
                Best("Dressage", dressage >= 70 ? 0 : dressage >= 62 ? 1 : dressage >= 55 ? 2 : 3, dressage + "%");
                Best("Barrel racing", barrels <= 0f ? 3 : barrels <= 45f ? 0 : barrels <= 56f ? 1 : barrels <= 72f ? 2 : 3, barrels.ToString("0.0", CultureInfo.InvariantCulture) + " seconds");
                found.Sort((a, b) => a.day != b.day ? a.day.CompareTo(b.day) : a.hour.CompareTo(b.hour));
                RanchStore.SetText(Key, string.Join("\n", found.ConvertAll(x => x.line)));
                RanchStore.Flush();
            }
            catch (System.Exception e) { Debug.LogWarning("[Economy] ribbons not brought back: " + e.Message); }
        }

        static string Clean(string s) => (s ?? "").Replace("|", " ").Replace("\n", " ");

        /// <summary>All wins, the newest first.</summary>
        public static List<Won> All()
        {
            Restore();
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
            return TruePicture.Of(t);
        }
    }
}
