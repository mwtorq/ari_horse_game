using Ranch;
using UnityEngine;

namespace Economy
{
    /// <summary>
    /// Opening hours for every shop, by the game clock (backlog B550; user, Dec 23, 2026: "Not only lessons follow
    /// the game clock - shows/competitions, stores, etc. Reasonable hours"). Most shops open 8 AM to 8 PM; the
    /// diner and the café 7 AM to 10 PM; the bakery 6 AM to 6 PM. A closed shop's Shop button only says when it
    /// opens. Shopping takes no game time, so closing well before midnight keeps the bedtime rule.
    /// </summary>
    public static class ShopHours
    {
        /// <summary>Opening and closing hour for a shop owner (the first name before the apostrophe).</summary>
        public static void For(string owner, out float open, out float close)
        {
            switch (owner)
            {
                case "Leo": case "Cal": open = 7f; close = 22f; break;
                case "Bea": open = 6f; close = 18f; break;
                case "Gus": open = 7f; close = 21f; break;
                default: open = 8f; close = 20f; break;
            }
        }

        static string Owner(string shop)
        {
            if (string.IsNullOrEmpty(shop)) return "";
            int i = shop.IndexOf('\'');
            return i > 0 ? shop.Substring(0, i) : shop;
        }

        /// <summary>True while the shop is open now (always true with no clock, as in editor tests).</summary>
        public static bool IsOpen(string shop)
        {
            var c = RanchClock.Instance;
            if (c == null) return true;
            For(Owner(shop), out float open, out float close);
            return c.hour >= open && c.hour < close;
        }

        /// <summary>"Gary's Tack Shop is closed now. Open 8 AM to 8 PM." or null while open.</summary>
        public static string ClosedLine(string shop)
        {
            if (IsOpen(shop)) return null;
            For(Owner(shop), out float open, out float close);
            return $"{shop} is closed now. Open {Hour(open)} to {Hour(close)}.";
        }

        public static string Hour(float h)
        {
            int hh = Mathf.FloorToInt(h) % 24, mm = Mathf.RoundToInt((h - Mathf.Floor(h)) * 60f);
            string m = mm > 0 ? $":{mm:00}" : "";
            return $"{(hh % 12 == 0 ? 12 : hh % 12)}{m} {(hh < 12 ? "AM" : "PM")}";
        }

        /// <summary>Called by a shop's opener: true (and a note on screen) when the shop is shut.</summary>
        public static bool Shut(string shop)
        {
            string line = ClosedLine(shop);
            if (line == null) return false;
            Gathering.Note(line);
            return true;
        }
    }
}
