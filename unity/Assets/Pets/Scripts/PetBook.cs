using System;
using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Pets
{
    /// <summary>The pets you have adopted, kept in the save (keys pets_count, pet_N, pet_N_name, pet_N_bond, pet_N_along and pet_N_home).</summary>
    public static class PetBook
    {
        /// <summary>Six pets fill the ranch house without getting under everyone's feet, and the iPad's memory allows it.</summary>
        public const int Most = 6;

        /// <summary>Called when a pet comes home or leaves.</summary>
        public static event Action Changed;

        static List<PetInfo> mine;

        public static List<PetInfo> Mine
        {
            get
            {
                if (mine == null) Load();
                return mine;
            }
        }

        /// <summary>Reads the save again (a new scene may be another save).</summary>
        public static void Load()
        {
            mine = new List<PetInfo>();
            int n = Mathf.Clamp(RanchStore.GetInt("pets_count", 0), 0, Most);
            for (int i = 0; i < n; i++)
            {
                var p = PetInfo.Read(RanchStore.GetText("pet_" + i, ""));
                if (p == null) continue;
                p.name = RanchStore.GetText($"pet_{i}_name", "");
                if (p.name.Length == 0) p.name = PetKinds.NameFor(i * 7, p.male);
                p.bond = Mathf.Clamp01(RanchStore.GetFloat($"pet_{i}_bond", 0.6f));
                p.home = RanchStore.GetInt($"pet_{i}_home", 0);
                p.along = RanchStore.GetInt($"pet_{i}_along", 0) == 1;
                mine.Add(p);
            }
        }

        static void Save()
        {
            RanchStore.SetInt("pets_count", mine.Count);
            for (int i = 0; i < mine.Count; i++)
            {
                RanchStore.SetText("pet_" + i, mine[i].Key);
                RanchStore.SetText($"pet_{i}_name", mine[i].name);
                RanchStore.SetFloat($"pet_{i}_bond", mine[i].bond);
                RanchStore.SetInt($"pet_{i}_home", mine[i].home);
                RanchStore.SetInt($"pet_{i}_along", mine[i].along ? 1 : 0);
            }
            RanchStore.Flush();
        }

        public static bool Full => Mine.Count >= Most;

        /// <summary>Pays the fee and brings the pet home. False when there is no room or not enough coins.</summary>
        public static bool Adopt(PetInfo pet, string name)
        {
            if (Full || !RanchWallet.Spend(pet.Fee)) return false;
            var p = pet.Copy();
            p.name = Clean(name, p);
            p.home = Today;
            Mine.Add(p);
            Save();
            Changed?.Invoke();
            return true;
        }

        public static int Today => RanchClock.Instance != null ? RanchClock.Instance.day : 0;

        /// <summary>Called with the pets that have just grown up; their bodies are made again.</summary>
        public static event Action<List<PetInfo>> Grown;

        /// <summary>Puppies and kittens grow up (B1793; user, Dec 27, 2026: "yes, grow up"). Called when a day begins. One from a save
        /// made before this starts counting now. Returns the ones that are grown up from today.</summary>
        public static List<PetInfo> GrowUp()
        {
            var up = new List<PetInfo>();
            int today = Today;
            if (today <= 0) return up;
            bool changed = false;
            foreach (var p in Mine)
            {
                if (!p.young) continue;
                if (p.home <= 0) { p.home = today; changed = true; continue; }
                if (today - p.home < PetInfo.GrowDays) continue;
                p.young = false;
                up.Add(p);
            }
            if (changed || up.Count > 0) Save();
            if (up.Count > 0) Grown?.Invoke(up);
            return up;
        }

        public static void Rename(PetInfo pet, string name)
        {
            pet.name = Clean(name, pet);
            Save();
        }

        /// <summary>Time spent together: the bond grows, kept in the save.</summary>
        public static void Closer(PetInfo pet, float by)
        {
            if (pet == null || pet.bond >= 1f) return;
            pet.bond = Mathf.Clamp01(pet.bond + by);
            Save();
        }

        /// <summary>Takes a pet out with you, or sends it home.</summary>
        public static void Along(PetInfo pet, bool on)
        {
            if (pet == null || pet.along == on) return;
            pet.along = on;
            Save();
            Changed?.Invoke();
        }

        /// <summary>The center finds this pet another family.</summary>
        public static void Leave(PetInfo pet) { if (!Mine.Remove(pet)) return; Save(); Changed?.Invoke(); }

        static string Clean(string name, PetInfo pet)
        {
            name = (name ?? "").Trim();
            if (name.Length > 20) name = name.Substring(0, 20);
            return name.Length > 0 ? name : PetKinds.NameFor(Mine.Count * 5 + pet.kind, pet.male);
        }
    }
}
