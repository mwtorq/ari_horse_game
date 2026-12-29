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

        // ------------------------------------------------------------------ selling (B492)

        static string SoldKey(string name) => "market_sold_" + name;

        /// <summary>True when the horse of this object name was sold. Backlog.HorseDealer and Backlog.Breeding do
        /// not bring a sold horse back; HorseList takes a sold wild-caught horse out of the world at the start.</summary>
        public static bool Sold(string objectName) => RanchStore.GetInt(SoldKey(objectName), 0) == 1;

        /// <summary>Why this horse can't be sold now, or null when it can.</summary>
        public static string NoSale(RanchHorse h, RanchPlayer player, int owned)
        {
            if (h == null) return "";
            string n = h.gameObject.name;
            // Any horse you own can be sold, your first horse too, but you always keep at least one (user, Dec 23).
            if (MerHorsesGuard(h)) return "Lives in the sea";
            if (owned <= 1) return "Keep one horse";
            if (player != null && player.Mount == h) return "Get off first";
            if (Breeding.InFoal(h)) return "Pregnant, can't be sold";      // user, Dec 27, 2026: "can't sell a horse that is pregnant"
            if (Breeding.IsFoal(h) && Breeding.AgeDays(h) < Breeding.RideDays) return "Too young";
            return null;
        }

        /// <summary>Sells the horse for its worth: the coins are paid, its stall is free and it leaves the ranch for
        /// good. Returns the line to show.</summary>
        public static string Sell(RanchHorse h, RanchPlayer player, int owned) => Sell(h, player, owned, -1, null);

        /// <summary>The same at an agreed price to a farm (B1918). keeps: it gets a stall there, so it is not noted for the other
        /// sellers and the roads.</summary>
        public static string Sell(RanchHorse h, RanchPlayer player, int owned, int agreed, string farm, bool keeps = false)
        {
            string no = NoSale(h, player, owned);
            if (no != null) return no + ".";
            int price = agreed >= 0 ? agreed : HorseMarket.Worth(h);
            string n = h.gameObject.name, who = h.Needs != null ? h.Needs.displayName : "The horse";
            RanchStore.SetInt(SoldKey(n), 1);
            if (!keeps) SoldHorses.Note(h, price);      // it may turn up for sale again one day, under its name (B1776)
            // The farm's Paint goes back to Rosa: she can sell it to you again.
            if (n == "PaintHorse") RanchStore.SetInt(Creator.PlayerLook.OwnedKey, 0);
            RanchStore.SetInt("ranch_stall_" + n, 0);
            RanchWallet.Earn(price, 0);
            RanchStore.Flush();
            if (player != null) player.Forget(h);
            // Switched off, not destroyed: scripts that hold the horse (its old herd, the stall gates) keep a live
            // object, and the horse dealers still copy a sold herd horse of a breed.
            h.gameObject.SetActive(false);
            RanchHorse.Roster++;
            Debug.Log($"[Market] sold {n} for {price}");
            return char.ToUpperInvariant(who[0]) + who.Substring(1) + " is sold for " + price + " coins. " + (farm != null ? "It lives at " + farm + " now." : h.seaOnly ? "The Kelp Stables found it a good home in the sea." : "Rosa found it a good home.");
        }

        static bool MerHorsesGuard(RanchHorse h) => Backlog.MerHorses.IsMerHorse(h) && !h.Tamed;

        /// <summary>Takes a sold mark off a horse that comes back to you (the Paint bought again from Rosa).</summary>
        public static void Unsell(string objectName) => RanchStore.SetInt(SoldKey(objectName), 0);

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
