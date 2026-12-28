using System.Collections.Generic;
using Backlog;
using Breeds;
using Ranch;
using UnityEngine;

namespace Market
{
    /// <summary>
    /// Who sells which horses (user, Dec 22, 2026; backlog B487 to B489).
    ///   Common breeds: Akhal-Teke, Arabian, Thoroughbred, Quarter Horse, Morgan and Paint. Rosa in town has one of
    ///     each most of the time. Every other breed in Breeds/breeds.json is rare.
    ///   Rosa: now and then (about one stock in seven) one rare horse stands in beside the common ones.
    ///   The farther a seller is from town, the more of its horses are rare. The City Horse Market, at the far end
    ///     of the map, sells almost only rare breeds.
    ///   Homesteads (the farms that put you up for the night, World.WorldInn): now and then one has one or two
    ///     horses to sell, rare or common by how far out it is.
    /// The lists and the buying are Backlog.HorseDealer's; this class only says which breeds a seller has.
    /// </summary>
    public class Seller
    {
        /// <summary>Saved-key part ("" for Rosa, whose keys keep their old form).</summary>
        public string id = "";
        public string title = "Rosa's Horse Sales", who = "Rosa";
        /// <summary>Rosa: one of each common breed plus a beginner horse; only horses for your level are listed.</summary>
        public bool town = true;
        public int size = 5;
        /// <summary>Share of this seller's horses that are of a rare breed, 0 to 1.</summary>
        public float rare;
    }

    public static class HorseMarket
    {
        public static readonly string[] Common = { "Akhal-Teke", "Arabian", "Thoroughbred", "Quarter Horse", "Morgan", "Paint" };
        /// <summary>Quiet common breeds for Rosa's cheap beginner horse.</summary>
        public static readonly string[] Beginner = { "Quarter Horse", "Morgan", "Paint" };
        /// <summary>Chance that Rosa's stock has one rare horse.</summary>
        public const float RosaRareChance = 0.15f;
        /// <summary>Chance that a homestead has horses to sell in a stock period.</summary>
        public const float HomesteadChance = 0.25f;
        public const string CityShop = "Horse Market";

        public static readonly Seller Rosa = new Seller();
        public static readonly Seller City = new Seller { id = "city", title = "City Horse Market", who = "The dealer", town = false, size = 16, rare = 0.9f };   // 16 since the market grounds (B1080)

        public static bool IsCommon(string breed) => System.Array.IndexOf(Common, breed) >= 0;

        /// <summary>Share of rare horses at a seller this far (m) from town: about a tenth near town, nine in ten at the city.</summary>
        public static float RareShare(float fromTown) => Mathf.Clamp(0.1f + 0.8f * fromTown / 3500f, 0.1f, 0.9f);

        static Vector3 town;
        static bool townKnown;

        /// <summary>The town's place in the world (from the map's places; the layout's spot when there is no map).</summary>
        public static Vector3 Town
        {
            get
            {
                if (!townKnown)
                {
                    town = new Vector3(440f, 0f, 30f);
                    var map = Object.FindFirstObjectByType<World.WorldMap>();
                    if (map != null && map.places != null)
                    {
                        foreach (var p in map.places)
                            if (p != null && p.name == "Town") { town = new Vector3(p.x, 0f, p.z); break; }
                        townKnown = true;
                    }
                }
                return town;
            }
        }

        public static float FromTown(Vector3 at)
        {
            Vector3 d = at - Town;
            d.y = 0f;
            return d.magnitude;
        }

        /// <summary>A homestead's seller for this stock period, or null when it has no horse to sell now.</summary>
        public static Seller Homestead(string name, Vector3 at, int seed, int period)
        {
            if (string.IsNullOrEmpty(name)) return null;
            int h = 17;
            foreach (char c in name) h = h * 31 + c;
            var rng = new System.Random(seed * 13 + period * 104729 + h);
            if (rng.NextDouble() >= HomesteadChance) return null;
            string id = "";
            foreach (char c in name) if (char.IsLetterOrDigit(c)) id += char.ToLowerInvariant(c);
            return new Seller { id = "home_" + id, title = "Horses for sale at the " + name, who = "The farmer", town = false,
                size = 1 + rng.Next(2), rare = RareShare(FromTown(at)) };
        }

        /// <summary>
        /// The breeds a seller has this period, in list order. <paramref name="have"/> is every breed that can be
        /// made now (one with a herd horse to copy). The first of Rosa's is her beginner horse.
        /// </summary>
        public static List<BreedCatalog.Breed> Pick(Seller s, List<BreedCatalog.Breed> have, System.Random rng)
        {
            var list = new List<BreedCatalog.Breed>();
            var common = have.FindAll(b => IsCommon(b.name));
            var rare = have.FindAll(b => !IsCommon(b.name));
            if (have.Count == 0) return list;
            if (s.town)
            {
                var easy = have.FindAll(b => System.Array.IndexOf(Beginner, b.name) >= 0);
                if (easy.Count == 0) easy = common.Count > 0 ? common : have;
                list.Add(easy[rng.Next(easy.Count)]);
                foreach (string name in Common)
                {
                    var b = common.Find(c => c.name == name);
                    if (b != null) list.Add(b);
                }
                // Drawn every period, so the rest of the stock does not depend on whether a rare horse came in.
                bool rareIn = rng.NextDouble() < RosaRareChance;
                int which = rng.Next(1 << 20);
                if (rareIn && rare.Count > 0) list.Add(rare[which % rare.Count]);
                return list;
            }
            var commonLeft = new List<BreedCatalog.Breed>(common);
            var rareLeft = new List<BreedCatalog.Breed>(rare);
            for (int i = 0; i < s.size; i++)
            {
                bool wantRare = rng.NextDouble() < s.rare;
                var from = wantRare ? rareLeft : commonLeft;
                if (from.Count == 0) from = wantRare ? commonLeft : rareLeft;
                if (from.Count == 0) { commonLeft.AddRange(common); rareLeft.AddRange(rare); from = wantRare && rareLeft.Count > 0 ? rareLeft : commonLeft.Count > 0 ? commonLeft : rareLeft; }
                if (from.Count == 0) break;
                var b = from[rng.Next(from.Count)];
                from.Remove(b);
                list.Add(b);
            }
            return list;
        }

        // ------------------------------------------------------------------ what a horse is worth

        static System.Reflection.MethodInfo valueFactor;
        static bool valueFactorLooked;

        /// <summary>Training.HorseTraining.ValueFactor(horse) when that class is in the build, else 0. Found by
        /// name so that this compiles with or without the training scripts.</summary>
        static float TrainedFactor(RanchHorse h)
        {
            if (!valueFactorLooked)
            {
                valueFactorLooked = true;
                try
                {
                    foreach (var asm in System.AppDomain.CurrentDomain.GetAssemblies())
                    {
                        var t = asm.GetType("Training.HorseTraining");
                        if (t == null) continue;
                        valueFactor = t.GetMethod("ValueFactor", System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.Static, null, new[] { typeof(RanchHorse) }, null);
                        break;
                    }
                }
                catch (System.Exception) { valueFactor = null; }
            }
            if (valueFactor == null) return 0f;
            try { return System.Convert.ToSingle(valueFactor.Invoke(null, new object[] { h })); }
            catch (System.Exception) { return 0f; }
        }

        /// <summary>The breed name shown for a horse: its breed, or the model's own for the two ranch horses.</summary>
        public static string BreedName(RanchHorse h)
        {
            if (h == null) return "";
            string b = Breeding.BreedOf(h);
            if (!string.IsNullOrEmpty(b)) return b;
            string n = h.gameObject.name;
            return n.Contains("Paint") ? "Paint" : n.Contains("Akhal") ? "Akhal-Teke" : "Horse";
        }

        /// <summary>Speed, jumping, turn, obedience and calm, each 0 to 1.</summary>
        public static float[] Stats(RanchHorse h)
        {
            var n = h != null ? h.Needs : null;
            return new[]
            {
                n != null ? Mathf.Clamp01(n.speed) : 0.5f, n != null ? Mathf.Clamp01(n.jumping) : 0.5f,
                HorseStats.Turn(h), HorseStats.Obedience(h), HorseStats.Calm(h), HorseStats.DressageSkill(h),
            };
        }

        /// <summary>
        /// What the horse could be sold for. It starts below what was paid (a dealer's cut) and climbs with the
        /// horse's stats, so a horse you have brought on is worth more than it cost. A horse that cost nothing
        /// (caught, born or given) is priced from half its breed's catalog price, or more for a rare breed (B1310). A foal is worth half until grown.
        /// </summary>
        public const int MerWorth = 1500;

        public static int Worth(RanchHorse h)
        {
            if (h == null) return 0;
            int paid = HorseLedger.Paid(h);
            // Mer-horses (user, Dec 27, 2026: "merhorses need to sell for much more"; B1823): eight tenths of what
            // you paid at the Kelp Stables (1,600 to 2,000), and 1,500 for one you tamed yourself.
            if (Backlog.MerHorses.IsMerHorse(h)) return paid > 0 ? Mathf.RoundToInt(paid * 0.8f / 5f) * 5 : MerWorth;
            var cat = BreedCatalog.Find(BreedName(h));
            float list = cat != null ? cat.price : 300;
            // Capped at the dearest the breed now sells for, so a horse bought before the Dec 24 price cut (B1131)
            // doesn't sell for more than a new one costs.
            // A horse that cost nothing (tamed from the wild, born or given) sells from half its breed's price, and a
            // rare breed's from nine tenths of it plus 150, so a rare wild horse always fetches more than a common one
            // (user, Dec 24: "rare wild horse breeds should sell for more", B1310).
            float basis = paid > 0 ? Mathf.Min(paid, list * 1.1f)
                : cat != null && !IsCommon(cat.name) ? list * 0.9f + 150f : list * 0.5f;
            var st = Stats(h);
            float avg = 0f;
            foreach (float v in st) avg += v;
            avg /= st.Length;
            // With the training thread's rule in the build, a trained horse sells by it: seven tenths of the
            // basis for a green horse, more as its stats rise (Training.HorseTraining.ValueFactor, B504).
            float trained = TrainedFactor(h);
            float worth = trained > 0f ? basis * 0.7f * trained : basis * (0.35f + 0.9f * avg);
            if (Breeding.IsFoal(h) && Breeding.AgeDays(h) < Breeding.GrowDays) worth *= 0.5f;
            return Mathf.Max(5, Mathf.RoundToInt(worth / 5f) * 5);
        }
    }
}
