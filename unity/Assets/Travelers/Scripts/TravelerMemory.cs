using System.Collections.Generic;
using System.Text;
using Ranch;

namespace Travelers
{
    /// <summary>
    /// Travelers you have talked to, kept with your profile (RanchStore), so some of them ride the roads again on
    /// later days: the same person, trade, horse coat and look (from the stored look seed), and they remember you.
    /// At most 12 are kept; the one you met longest ago makes room for a new face.
    /// Saved as one text under "trav_known" (its length, then one number per character, like RanchStore.GetText
    /// but longer): entries split by ';', fields split by ','
    ///   name,kind,girl,english,coat,seed,met,day,flags
    /// kind is an index into Traveler.Kinds; girl and english are 0 or 1; coat is the horse coat roll; seed is the
    /// look seed; met counts the meetings; day is the game day of the last one; flags bit 1 = you did an errand.
    /// Anything that does not parse is skipped.
    /// </summary>
    public static class TravelerMemory
    {
        public class Known
        {
            public string name;
            public int kind, coat, seed, met, day, flags;
            public bool girl, english;
            public bool ErrandDone => (flags & 1) != 0;
        }

        public const int Cap = 12;
        /// <summary>Known travelers needed before any come back.</summary>
        public const int MinKnown = 3;
        /// <summary>One spawn in this many is a returning traveler (when enough are known).</summary>
        public const int ReturnOneIn = 3;
        /// <summary>Meetings (counting this one) from which a traveler gives you a friend's price.</summary>
        public const int FriendAfter = 3;
        const string Key = "trav_known";
        const int MaxChars = 1200;

        static string ReadText()
        {
            int n = RanchStore.GetInt(Key + "_len", -1);
            if (n <= 0) return "";
            if (n > MaxChars) n = MaxChars;
            var chars = new char[n];
            for (int i = 0; i < n; i++)
            {
                int c = RanchStore.GetInt(Key + "_c" + i, ' ');
                chars[i] = c > 0 && c < 0xFFFF ? (char)c : ' ';
            }
            return new string(chars);
        }

        static void WriteText(string s)
        {
            s ??= "";
            if (s.Length > MaxChars) s = s.Substring(0, MaxChars);
            RanchStore.SetInt(Key + "_len", s.Length);
            for (int i = 0; i < s.Length; i++) RanchStore.SetInt(Key + "_c" + i, s[i]);
        }

        public static List<Known> Load()
        {
            var list = new List<Known>();
            string s;
            try { s = ReadText(); }
            catch (System.Exception e) { UnityEngine.Debug.LogWarning("[Travelers] memory read: " + e.Message); return list; }
            if (string.IsNullOrEmpty(s)) return list;
            foreach (var entry in s.Split(';'))
            {
                var f = entry.Split(',');
                if (f.Length < 9) continue;
                string name = f[0].Trim();
                if (name.Length == 0 || name.Length > 16) continue;
                if (!int.TryParse(f[1], out int kind) || kind < 0 || kind >= Traveler.Kinds.Length) continue;
                if (!int.TryParse(f[2], out int girl) || !int.TryParse(f[3], out int english)) continue;
                if (!int.TryParse(f[4], out int coat) || !int.TryParse(f[5], out int seed)) continue;
                if (!int.TryParse(f[6], out int met) || !int.TryParse(f[7], out int day)) continue;
                if (!int.TryParse(f[8], out int flags)) flags = 0;
                list.Add(new Known
                {
                    name = name, kind = kind, girl = girl == 1, english = english == 1,
                    coat = coat < 0 ? 0 : coat, seed = seed, met = met < 1 ? 1 : met, day = day, flags = flags,
                });
                if (list.Count >= Cap) break;
            }
            return list;
        }

        static void Save(List<Known> list)
        {
            var sb = new StringBuilder();
            foreach (var k in list)
            {
                if (sb.Length > 0) sb.Append(';');
                sb.Append(k.name).Append(',').Append(k.kind).Append(',').Append(k.girl ? 1 : 0).Append(',').Append(k.english ? 1 : 0)
                  .Append(',').Append(k.coat).Append(',').Append(k.seed).Append(',').Append(k.met).Append(',').Append(k.day)
                  .Append(',').Append(k.flags);
            }
            try { WriteText(sb.ToString()); RanchStore.Flush(); }
            catch (System.Exception e) { UnityEngine.Debug.LogWarning("[Travelers] memory write: " + e.Message); }
        }

        static int Find(List<Known> list, string name, int seed)
        {
            for (int i = 0; i < list.Count; i++) if (list[i].name == name && list[i].seed == seed) return i;
            return -1;
        }

        /// <summary>The names of the travelers you remember (a new stranger picks another, so faces stay apart).</summary>
        public static HashSet<string> Names()
        {
            var names = new HashSet<string>();
            foreach (var k in Load()) names.Add(k.name);
            return names;
        }

        /// <summary>Now and then (one spawn in three, once you know at least three) a traveler you met on an
        /// earlier day comes back; never one met today, one already out, or one whose name is in skip.</summary>
        public static Known PickReturning(System.Random rng, int today, ICollection<string> skip)
        {
            var list = Load();
            if (list.Count < MinKnown || rng.Next(ReturnOneIn) != 0) return null;
            var ok = new List<Known>();
            foreach (var k in list)
            {
                if (k.day == today) continue;
                if (skip != null && skip.Contains(k.name)) continue;
                if (TravelerTalk.NameTaken(k.name)) continue;
                ok.Add(k);
            }
            return ok.Count == 0 ? null : ok[rng.Next(ok.Count)];
        }

        /// <summary>You talked to this traveler: remember them (or count one more meeting) for today.</summary>
        public static void Met(Traveler t, int today)
        {
            if (t == null || string.IsNullOrEmpty(t.name)) return;
            var list = Load();
            int i = Find(list, t.name, t.seed);
            Known k;
            if (i >= 0)
            {
                k = list[i];
                if (k.day != today) k.met++;       // twice in one day is still one meeting
                k.day = today;
                list.RemoveAt(i);
            }
            else
            {
                k = new Known { name = t.name, kind = System.Array.IndexOf(Traveler.Kinds, t.kind), girl = t.girl, english = t.english, coat = t.coat, seed = t.seed, met = 1, day = today };
                if (k.kind < 0) return;
            }
            list.Add(k);                            // the newest meeting goes last
            while (list.Count > Cap)
            {
                int old = 0;                        // the one you met longest ago, the fewest times
                for (int j = 1; j < list.Count; j++)
                    if (list[j].day < list[old].day || (list[j].day == list[old].day && list[j].met < list[old].met)) old = j;
                list.RemoveAt(old);
            }
            Save(list);
            t.known = k;
        }

        /// <summary>You did an errand for this traveler (handed over what they asked for).</summary>
        public static void ErrandDone(Traveler t)
        {
            if (t == null) return;
            var list = Load();
            int i = Find(list, t.name, t.seed);
            if (i < 0) return;
            list[i].flags |= 1;
            if (t.known != null) t.known.flags |= 1;
            Save(list);
        }

        /// <summary>A delivery reached its person: the traveler who gave it (by name, the latest met) remembers.</summary>
        public static void ErrandDone(string fromName)
        {
            if (string.IsNullOrEmpty(fromName)) return;
            var list = Load();
            for (int i = list.Count - 1; i >= 0; i--)
                if (list[i].name == fromName) { list[i].flags |= 1; Save(list); return; }
        }

        /// <summary>What a returning traveler calls you: the rider's name from the profile, or "friend".</summary>
        public static string Friend()
        {
            var p = Saves.Profiles.Active;
            if (p != null && p.named && !string.IsNullOrEmpty(p.playerName) && p.playerName != "Rider") return p.playerName;
            return "friend";
        }
    }
}
