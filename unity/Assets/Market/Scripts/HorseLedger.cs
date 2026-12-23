using Backlog;
using Ranch;
using UnityEngine;

namespace Market
{
    /// <summary>
    /// When each of your horses joined the ranch and what it cost (B490), kept per horse by its object name like
    /// its needs. Backlog.HorseDealer records a bought horse when it is bought. Every other horse (the starter,
    /// a caught wild horse, a foal) is noted the first time the horse list sees it as yours, at no cost; a foal
    /// takes its birthday.
    /// </summary>
    public static class HorseLedger
    {
        static string DayKey(string name) => "ledger_" + name + "_day";
        static string PaidKey(string name) => "ledger_" + name + "_paid";

        public static int Today => RanchClock.Instance != null ? RanchClock.Instance.day : Mathf.Max(1, RanchStore.GetInt("ranch_clock_day", 1));

        public static void Record(string objectName, int day, int paid)
        {
            RanchStore.SetInt(DayKey(objectName), Mathf.Max(1, day));
            RanchStore.SetInt(PaidKey(objectName), Mathf.Max(0, paid));
        }

        /// <summary>The game day the horse became yours. Noted now when it was not noted before.</summary>
        public static int Day(RanchHorse h)
        {
            if (h == null) return 1;
            string n = h.gameObject.name;
            int d = RanchStore.GetInt(DayKey(n), 0);
            if (d > 0) return d;
            d = Today;
            if (Breeding.IsFoal(h)) d = Mathf.Max(1, Today - Breeding.AgeDays(h));
            else if (!h.wild) d = n.StartsWith("Bought") ? Today : 1;     // the ranch's own horses were here from day one
            RanchStore.SetInt(DayKey(n), d);
            return d;
        }

        /// <summary>Coins paid for the horse; 0 for one that was caught, born here or given.</summary>
        public static int Paid(RanchHorse h) => h == null ? 0 : RanchStore.GetInt(PaidKey(h.gameObject.name), 0);

        /// <summary>How the horse came to you, for the list: "Bought", "Born here", "Caught" or "Yours from the start".</summary>
        public static string How(RanchHorse h)
        {
            if (h == null) return "";
            if (Paid(h) > 0) return "Bought";
            if (Breeding.IsFoal(h)) return "Born here";
            if (h.wild) return "Caught";
            return h.gameObject.name.StartsWith("Bought") ? "Bought" : "Yours from the start";
        }
    }
}
