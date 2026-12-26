using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Backlog
{
    /// <summary>
    /// Boosted horse food and water from Mary's Treats (design point 12; backlog B314). On foot beside a tame horse
    /// with empty hands, the third care button gives:
    ///   Sweet feed: fills the horse up, and for a game day (24 real minutes) it gets hungry a third slower and its
    ///               sprints last a quarter longer (RanchHorse.staminaFactor, through HorseStats).
    ///   Electrolyte water mix: quenches the horse fully, and for a game day it gets thirsty a third slower.
    /// The lift is not saved: it ends when the game is closed, like the trail snack.
    /// </summary>
    public static class HorseBoosts
    {
        public const string SweetFeed = "sweetfeed", Electrolytes = "electrolytes";
        const float Lasts = 24f * 60f;                  // seconds: one game day

        class Lift { public float fedUntil, wetUntil, baseHunger, baseThirst; }
        static readonly Dictionary<RanchHorse, Lift> lifts = new Dictionary<RanchHorse, Lift>();

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            lifts.Clear();
            RanchPlayer.ExtraCare -= Care;
            RanchPlayer.ExtraCare += Care;
        }

        /// <summary>Extra sprint length from sweet feed (1 when none is working).</summary>
        public static float Stamina(RanchHorse h)
        {
            Tidy(h);
            return h != null && lifts.TryGetValue(h, out var l) && Time.time < l.fedUntil ? 1.25f : 1f;
        }

        static string Care(RanchHorse h, bool act)
        {
            if (h == null || !h.Tamed || h.Needs == null) return null;
            if (Breeding.IsYoung(h)) return Breeding.FoalCare(h, act);           // a young foal's own care comes first (B1514)
            int feed = RanchWallet.Count(SweetFeed), water = RanchWallet.Count(Electrolytes);
            if (feed + water == 0) return null;
            // Whichever the horse needs more; sweet feed when it needs neither.
            bool useFeed = feed > 0 && (water == 0 || h.Needs.hunger <= h.Needs.thirst);
            if (!act) return useFeed ? $"Sweet feed ({feed})" : $"Electrolytes ({water})";

            Tidy(h);
            if (!lifts.TryGetValue(h, out var l))
            {
                l = new Lift { baseHunger = h.Needs.hungerMinutes, baseThirst = h.Needs.thirstMinutes };
                lifts[h] = l;
            }
            string name = h.Needs.displayName;
            if (useFeed)
            {
                RanchWallet.Add(SweetFeed, -1);
                h.Needs.Feed(1f);
                h.Eat(4f);
                l.fedUntil = Time.time + Lasts;
                h.Needs.hungerMinutes = l.baseHunger * 1.5f;
                h.staminaFactor = (0.85f + 0.35f * HorseStats.Calm(h)) * 1.25f;
                return $"{name} digs into the sweet feed. Full, and ready to go farther.  " + RanchWallet.Earn(0, 2);
            }
            RanchWallet.Add(Electrolytes, -1);
            h.Needs.Drink(1f);
            l.wetUntil = Time.time + Lasts;
            h.Needs.thirstMinutes = l.baseThirst * 1.5f;
            return $"{name} drinks the electrolyte water down.  " + RanchWallet.Earn(0, 1);
        }

        /// <summary>Puts a horse's drain rates back once its lift has run out.</summary>
        static void Tidy(RanchHorse h)
        {
            if (h == null || !lifts.TryGetValue(h, out var l) || h.Needs == null) return;
            if (Time.time >= l.fedUntil) h.Needs.hungerMinutes = l.baseHunger;
            if (Time.time >= l.wetUntil) h.Needs.thirstMinutes = l.baseThirst;
            if (Time.time >= l.fedUntil && Time.time >= l.wetUntil) lifts.Remove(h);
        }

        /// <summary>Called now and then by HorseStats for every tame horse.</summary>
        public static void Check(RanchHorse h) => Tidy(h);
    }
}
