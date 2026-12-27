using System;
using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Pets
{
    /// <summary>The pets you have adopted, kept in the save (keys pets_count, pet_N, pet_N_name, pet_N_bond, pet_N_along, pet_N_home,
    /// pet_N_level, pet_N_fed, pet_N_fun and pet_N_did).</summary>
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
                p.level = RanchStore.GetInt($"pet_{i}_level", 0);
                if (p.level == 0) { p.level = 1; p.bond = Mathf.Min(p.bond, 0.9f); }       // from before there were levels
                p.level = Mathf.Clamp(p.level, 1, PetTricks.Levels);
                p.fed = RanchStore.GetInt($"pet_{i}_fed", 0);
                p.funDay = RanchStore.GetInt($"pet_{i}_fun", 0);
                int did = RanchStore.GetInt($"pet_{i}_did", 0);
                p.pats = did % 100; p.games = did / 100 % 100; p.treats = did / 10000 % 100;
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
                RanchStore.SetInt($"pet_{i}_level", mine[i].level);
                RanchStore.SetInt($"pet_{i}_fed", mine[i].fed);
                RanchStore.SetInt($"pet_{i}_fun", mine[i].funDay);
                RanchStore.SetInt($"pet_{i}_did", Mathf.Min(99, mine[i].pats) + Mathf.Min(99, mine[i].games) * 100 + Mathf.Min(99, mine[i].treats) * 10000);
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
            // It ate at the center today, and comes with a few days' food.
            p.fed = Today;
            p.level = 1; p.bond = 0.3f;
            PetGoods.Add(PetGoods.FoodFor(p), 5);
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

        // ------------------------------------------------------------------ bond levels (B1797)

        public enum Fun { Pat, Game, Treat, Favorite, Meal }

        /// <summary>Called with a pet that has just reached a new bond level.</summary>
        public static event Action<PetInfo> Leveled;

        /// <summary>Time spent together fills the bond. The first game of the day counts the most, pats and treats count a few times a
        /// day, and each level takes longer than the one before. A full bar is a new level.</summary>
        public static void Closer(PetInfo pet, Fun fun)
        {
            if (pet == null || !Mine.Contains(pet)) return;
            if (pet.funDay != Today) { pet.funDay = Today; pet.pats = pet.games = pet.treats = 0; }
            float by;
            if (fun == Fun.Pat) by = pet.pats++ < 5 ? 0.02f : 0f;
            else if (fun == Fun.Game) by = pet.games++ < 4 ? 0.15f - 0.035f * (pet.games - 1) : 0f;
            else if (fun == Fun.Meal) by = 0.1f;
            else by = pet.treats++ < 3 ? (fun == Fun.Favorite ? 0.08f : 0.05f) : 0f;
            pet.bond = Mathf.Min(1f, pet.bond + by / (1f + 0.3f * (pet.level - 1)));
            bool up = pet.bond >= 0.999f && pet.level < PetTricks.Levels;
            if (up) { pet.level++; pet.bond = 0.05f; }
            Save();
            if (up) Leveled?.Invoke(pet);
        }

        /// <summary>It has no food for today.</summary>
        public static bool Hungry(PetInfo pet) => Today > 0 && pet.fed < Today;

        /// <summary>Fills its bowl from your bags for as many days as the bowl holds. Returns the days added, 0 when it has enough or
        /// there is no food.</summary>
        public static int Feed(PetInfo pet, int days)
        {
            if (!Mine.Contains(pet) || Today <= 0) return 0;
            bool hungry = Hungry(pet);
            int from = Mathf.Max(pet.fed, Today - 1);
            string food = PetGoods.FoodFor(pet);
            int n = Mathf.Min(PetGoods.Have(food), Today + Mathf.Max(1, days) - 1 - from);
            if (n <= 0) return 0;
            PetGoods.Add(food, -n);
            pet.fed = from + n;
            Save();
            if (hungry) Closer(pet, Fun.Meal);
            return n;
        }

        /// <summary>A new day: each day that went by without food takes some of the bond, never a level. Pets from a save made before
        /// they needed food start fed, with five meals each. Returns the ones with no food for today.</summary>
        public static List<PetInfo> Meals()
        {
            var hungry = new List<PetInfo>();
            int today = Today, last = RanchStore.GetInt("pets_fed_day", 0);
            if (today <= 0) return hungry;
            bool changed = false;
            foreach (var p in Mine)
            {
                if (p.fed <= 0) { p.fed = today; PetGoods.Add(PetGoods.FoodFor(p), 5); changed = true; continue; }
                int missed = last > 0 ? today - 1 - Mathf.Max(p.fed, last - 1) : 0;
                if (missed > 0 && p.bond > 0f) { p.bond = Mathf.Max(0f, p.bond - 0.12f * missed); changed = true; }
                if (p.fed < today) hungry.Add(p);
            }
            if (last != today) RanchStore.SetInt("pets_fed_day", today);
            if (changed || last != today) Save();
            return hungry;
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
