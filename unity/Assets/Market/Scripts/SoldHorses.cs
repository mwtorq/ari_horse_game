using System.Collections.Generic;
using Backlog;
using Breeds;
using Ranch;
using UnityEngine;

namespace Market
{
    /// <summary>
    /// A record of every horse you sold, so that one can turn up again (user, Dec 27, 2026: "Make it theoretically
    /// possible (but still statistically unlikely) for you to come across a horse you sold at some point. It would
    /// have the same name you'd given it."; B1776). HorseLedger.Sell notes the horse here: its name, breed, coat,
    /// kind and stats. Backlog.HorseDealer asks <see cref="Returning"/> when it makes a seller's stock, and now and
    /// then one of them stands for sale there under its old name. Bought back, it is the same horse again.
    /// Travelers.TravelerRoads asks <see cref="OnTheRoad"/> when a traveler rides out: now and then they ride it,
    /// and say its name when you talk. Travelers.RaceRivals asks <see cref="InTheShow"/> for each rival in a race:
    /// now and then one rides it, and its name is on the horse's name tag.
    /// </summary>
    public static class SoldHorses
    {
        /// <summary>The chance that a seller's new stock (every three game days) holds one of your old horses.</summary>
        public const float Chance = 0.03f;
        /// <summary>Game days after the sale before the horse can turn up.</summary>
        public const int AwayDays = 9;
        const string CountKey = "sold_horse_count";

        public class Record
        {
            public int id, coat, day, price;
            public string name, breed, kind, coatName;
            public float[] stats = new float[6];        // speed, jumping, turn, obedience, calm, dressage
        }

        static string Key(int id, string what) => "sold_horse_" + id + "_" + what;
        static readonly string[] StatKeys = { "speed", "jumping", "turn", "obedience", "calm", "dressage" };

        public static int Count => RanchStore.GetInt(CountKey, 0);

        /// <summary>Notes a horse as it is sold. Mer-horses and horses of no known breed are left out.</summary>
        public static void Note(RanchHorse h, int price)
        {
            if (h == null || MerHorses.IsMerHorse(h)) return;
            string breed = Breeding.BreedOf(h);
            if (string.IsNullOrEmpty(breed) || BreedCatalog.Find(breed) == null) return;
            if (h.coatNames == null || h.coatIndex < 0 || h.coatIndex >= h.coatNames.Length) return;
            if (h.kind == "colt" || h.kind == "filly") return;      // it would have grown up by the time you meet it
            int id = Count + 1;
            RanchStore.SetInt(CountKey, id);
            RanchStore.SetText(Key(id, "name"), h.Needs != null ? h.Needs.displayName : "");
            RanchStore.SetText(Key(id, "breed"), breed);
            RanchStore.SetText(Key(id, "kind"), h.kind ?? "mare");
            RanchStore.SetText(Key(id, "coatname"), h.coatNames[h.coatIndex] ?? "");
            RanchStore.SetInt(Key(id, "coat"), h.coatIndex);
            RanchStore.SetInt(Key(id, "day"), HorseLedger.Today);
            RanchStore.SetInt(Key(id, "price"), price);
            var st = HorseMarket.Stats(h);
            for (int i = 0; i < StatKeys.Length && i < st.Length; i++) RanchStore.SetFloat(Key(id, StatKeys[i]), st[i]);
        }

        public static Record Read(int id)
        {
            if (id < 1 || id > Count) return null;
            var r = new Record
            {
                id = id, name = RanchStore.GetText(Key(id, "name"), ""), breed = RanchStore.GetText(Key(id, "breed"), ""),
                kind = RanchStore.GetText(Key(id, "kind"), "mare"), coatName = RanchStore.GetText(Key(id, "coatname"), ""),
                coat = RanchStore.GetInt(Key(id, "coat"), 0), day = RanchStore.GetInt(Key(id, "day"), 1),
                price = RanchStore.GetInt(Key(id, "price"), 0),
            };
            for (int i = 0; i < StatKeys.Length; i++) r.stats[i] = RanchStore.GetFloat(Key(id, StatKeys[i]), 0.4f);
            return r;
        }

        /// <summary>True once the horse of this record is yours again.</summary>
        public static bool Back(int id) => RanchStore.GetInt(Key(id, "back"), 0) == 1;
        public static void MarkBack(int id) => RanchStore.SetInt(Key(id, "back"), 1);

        /// <summary>What a seller asks for it: a quarter over what you were paid, and never under 200 coins.</summary>
        public static int PriceOf(Record r) => Mathf.Max(200, Mathf.RoundToInt(r.price * 1.25f / 25f) * 25);

        /// <summary>
        /// The old horse of yours that this seller has in this stock period, or null (nearly always). The same answer
        /// every time for one seller and period, so the horse stays for the whole three days and is at one seller only.
        /// </summary>
        public static Record Returning(int seed, int period, string sellerId, int today)
        {
            int n = Count;
            if (n <= 0) return null;
            int salt = 17;
            foreach (char c in sellerId ?? "") salt = salt * 31 + c;
            var rng = new System.Random(seed * 131 + period * 104729 + salt);
            if (rng.NextDouble() >= Chance) return null;
            var can = new List<Record>();
            for (int id = 1; id <= n; id++)
            {
                if (Back(id)) continue;
                var r = Read(id);
                if (r == null || today - r.day < AwayDays || r.name.Length == 0) continue;
                if (HorseDealer.Template(r.breed) == null) continue;
                can.Add(r);
            }
            return can.Count > 0 ? can[rng.Next(can.Count)] : null;
        }

        /// <summary>The chance that a traveler riding out is on one of your old horses, when their horse is of its breed.</summary>
        public const float RoadChance = 0.02f;

        /// <summary>
        /// The old horse of yours that a traveler rides today, or null (nearly always): one you sold at least
        /// <see cref="AwayDays"/> days ago, of the breed and with a coat the traveler's horse has. coat is its
        /// place in coatNames.
        /// </summary>
        public static Record OnTheRoad(int today, string breed, string[] coatNames, out int coat) =>
            Met(today, breed, coatNames, RoadChance, out coat);

        /// <summary>The chance that a rival in a race rides one of your old horses, when their horse is of its breed.</summary>
        public const float ShowChance = 0.03f;

        /// <summary>The old horse of yours that a rival rides in this race, or null (nearly always). Its name is on
        /// the rival horse's name tag (Travelers.RaceRivals).</summary>
        public static Record InTheShow(int today, string breed, string[] coatNames, out int coat) =>
            Met(today, breed, coatNames, ShowChance, out coat);

        static Record Met(int today, string breed, string[] coatNames, float chance, out int coat)
        {
            coat = 0;
            int n = Count;
            if (n <= 0 || string.IsNullOrEmpty(breed) || coatNames == null || Random.value >= chance) return null;
            var can = new List<Record>();
            var coats = new List<int>();
            for (int id = 1; id <= n; id++)
            {
                if (Back(id)) continue;
                var r = Read(id);
                if (r == null || today - r.day < AwayDays || r.name.Length == 0) continue;
                if (!string.Equals(r.breed, breed, System.StringComparison.OrdinalIgnoreCase)) continue;
                int at = System.Array.FindIndex(coatNames, c => string.Equals(c, r.coatName, System.StringComparison.OrdinalIgnoreCase));
                if (at < 0) continue;
                can.Add(r);
                coats.Add(at);
            }
            if (can.Count == 0) return null;
            int pick = Random.Range(0, can.Count);
            coat = coats[pick];
            return can[pick];
        }
    }
}
