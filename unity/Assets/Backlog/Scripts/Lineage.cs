using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Backlog
{
    /// <summary>
    /// The family record of every horse you own (B1532; user, Dec 26, 2026: "Keep track of lineage"). A page is written
    /// down for the mare and the sire when they are bred and for the foal when it is born, so a family stays whole when
    /// a horse is sold or Juan's stud moves on. Horses are known by their object name, as everywhere in the save; one
    /// of Juan's studs by "stud:name:breed". A horse that was bought, tamed or yours from the start begins its own line.
    /// </summary>
    public static class Lineage
    {
        public class Kin
        {
            public string key, name, breed, coat, sex, dam = "", sire = "";
            public int day;
            public string What => string.IsNullOrEmpty(coat) ? breed : string.IsNullOrEmpty(breed) || breed.ToLowerInvariant() == coat ? coat : breed + ", " + coat;
        }

        static string Slot(string key) => "kin_" + key;
        static string Clean(string s) => (s ?? "").Replace("|", " ").Trim();

        /// <summary>Records made up for an editor still, in place of the saved ones.</summary>
        public static Dictionary<string, Kin> Still;

        public static string StudKey(string name, string breed) => "stud:" + Clean(name) + ":" + Clean(breed);
        public static bool IsStud(string key) => key != null && key.StartsWith("stud:");

        static void Save(Kin k)
        {
            if (Still != null) { Still[k.key] = k; return; }
            RanchStore.SetText(Slot(k.key), string.Join("|", Clean(k.name), Clean(k.breed), Clean(k.coat), Clean(k.sex), Clean(k.dam), Clean(k.sire), k.day.ToString()));
        }

        static Kin Saved(string key)
        {
            if (string.IsNullOrEmpty(key)) return null;
            if (Still != null) return Still.TryGetValue(key, out var made) ? made : null;
            var p = RanchStore.GetText(Slot(key), "").Split('|');
            if (p.Length < 7) return null;
            return new Kin { key = key, name = p[0], breed = p[1], coat = p[2], sex = p[3], dam = p[4], sire = p[5], day = int.TryParse(p[6], out int d) ? d : 0 };
        }

        public static bool Missing(string key) => Saved(key) == null;

        /// <summary>The page of a horse you have, with its name and coat of today; written down when it is new or out of date.</summary>
        public static Kin Of(RanchHorse h)
        {
            if (h == null) return null;
            string key = h.gameObject.name;
            var was = Saved(key);
            if (Still != null && was != null) return was;
            var k = was ?? new Kin { key = key };
            string name = h.Needs != null ? h.Needs.displayName : key, coat = FoalGenes.CoatOf(h), sex = HorseSex.Of(h), breed = Breeding.BreedText(h);
            if (was != null && was.name == name && was.coat == coat && was.sex == sex) return was;
            k.name = Clean(name);
            k.coat = Clean(coat);
            k.sex = sex;
            if (string.IsNullOrEmpty(k.breed)) k.breed = Clean(breed);
            if (k.day == 0) k.day = Market.HorseLedger.Day(h);
            Save(k);
            return k;
        }

        /// <summary>A horse by its key: from the horse itself while you have it, else from its page.</summary>
        public static Kin Find(string key)
        {
            if (string.IsNullOrEmpty(key)) return null;
            if (Still == null && !IsStud(key)) { var h = Horse(key); if (h != null) return Of(h); }
            return Saved(key);
        }

        /// <summary>The horse with this key while it is yours, or null.</summary>
        public static RanchHorse Horse(string key)
        {
            if (string.IsNullOrEmpty(key) || IsStud(key) || Market.HorseLedger.Sold(key)) return null;
            foreach (var h in Object.FindObjectsByType<RanchHorse>(FindObjectsSortMode.None))
                if (h != null && h.gameObject.name == key && h.Needs != null) return h;
            return null;
        }

        public static void Stud(string key, string name, string breed, string coat)
        {
            if (Saved(key) == null) Save(new Kin { key = key, name = name, breed = string.IsNullOrEmpty(breed) ? "Paint" : breed, coat = coat, sex = "stallion" });
        }

        /// <summary>Writes a foal's page: who it is and who its parents are.</summary>
        public static void Foal(string key, string name, string breed, string coat, string sex, string dam, string sire, int day) =>
            Save(new Kin { key = key, name = name, breed = breed, coat = coat, sex = sex, dam = dam, sire = sire, day = day });

        /// <summary>Every foal born at your ranch to this horse, oldest first, sold ones too.</summary>
        public static List<Kin> Children(string key)
        {
            var list = new List<Kin>();
            if (Still != null)
            {
                foreach (var k in Still.Values) if (k.dam == key || k.sire == key) list.Add(k);
                return list;
            }
            for (int i = 1, n = Breeding.Foals; i <= n; i++)
            {
                var k = Saved("Foal" + i);
                if (k == null || (k.dam != key && k.sire != key)) continue;
                list.Add(Find(k.key));
            }
            return list;
        }
    }
}
