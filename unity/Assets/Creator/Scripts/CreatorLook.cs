using System.Collections.Generic;
using Ranch;

namespace Creator
{
    /// <summary>
    /// The player's picks from the character creator (B225): rider look, and the starter Morgan's color, sex
    /// and tack. Kept through RanchStore, so they belong to the active profile and reset with a new game.
    /// Everything is unlocked from the start (docs/build-handoff.md section 2).
    /// </summary>
    public static class CreatorLook
    {
        const string Prefix = "look_";

        public static string Get(string key, string fallback)
        {
            string v = RanchStore.GetText(Prefix + key, "");
            return v.Length > 0 ? v : fallback;
        }

        public static void Set(string key, string value)
        {
            RanchStore.SetText(Prefix + key, value ?? "");
        }

        /// <summary>True once this profile has been through the creator.</summary>
        public static bool Done
        {
            get => RanchStore.GetInt(Prefix + "done", 0) == 1;
            set { RanchStore.SetInt(Prefix + "done", value ? 1 : 0); RanchStore.Flush(); }
        }

        // ------------------------------------------------------------------ choices

        public static readonly string[] Sexes = { "girl", "boy" };
        public static readonly string[] Skins = { "white", "black" };
        public static readonly string[] HairColors = { "brown", "black", "blonde", "red" };

        /// <summary>The starter Morgan's colors: the nine the user listed on Dec 23, 2026 (B770), then dark brown and
        /// white from the first list (Nov 10). An old save's "tan" reads as palomino (see Coat()).</summary>
        public static readonly string[] Coats = { "chestnut", "bay", "gray", "black", "dun", "buckskin", "palomino", "appaloosa", "pinto", "brown", "white" };

        /// <summary>The breeds a new profile's starter can be (user, Dec 25, 2026; B1313). Games made before that have no
        /// pick and keep their Morgan with the colors above.</summary>
        public static readonly string[] Breeds = { "Morgan", "Quarter Horse", "Paint", "Thoroughbred", "Standardbred", "Appaloosa" };

        /// <summary>The picked coat id, with the retired "tan" read as "palomino".</summary>
        public static string Coat()
        {
            string c = Get("coat", "bay");
            return c == "tan" ? "palomino" : c;
        }
        public static readonly string[] HorseSexes = { "mare", "gelding", "stallion" };
        public static readonly string[] TackStyles = { "western", "english" };
        public static readonly string[] TackColors = { "brown", "black" };

        static readonly Dictionary<string, string> Names = new Dictionary<string, string>
        {
            { "girl", "Girl" }, { "boy", "Boy" },
            { "white", "White" }, { "black", "Black" }, { "brown", "Brown" }, { "blonde", "Blonde" }, { "red", "Red" },
            { "redPlaid", "Red plaid" }, { "bluePlaid", "Blue plaid" }, { "horseTee", "Rearing horse tee" }, { "horseSweater", "Horse sweater" },
            { "westernJeans", "Western jeans" }, { "englishJods", "English breeches" }, { "jeanShorts", "Jean shorts" },
            { "shortEnglishBoots", "Short English boots" }, { "longWesternBoots", "Tall Western boots" },
            { "long", "Long" }, { "shortBob", "Short bob" }, { "wavyLong", "Wavy long" }, { "wavyBob", "Rounded bob" },
            { "braid", "Braid" }, { "pigtails", "Pigtails" }, { "ponytail", "Ponytail" }, { "bun", "Bun" },
            { "prettyShort", "Short" }, { "shortPonytail", "Short ponytail" },
            { "bay", "Bay" }, { "tan", "Palomino" }, { "chestnut", "Chestnut" }, { "gray", "Dapple gray" }, { "dun", "Dun" },
            { "buckskin", "Buckskin" }, { "palomino", "Palomino" }, { "appaloosa", "Appaloosa" }, { "pinto", "Pinto" },
            { "mare", "Mare" }, { "gelding", "Gelding" }, { "stallion", "Stallion" },
            { "western", "Western" }, { "english", "English" },
        };

        public static string Label(string id)
        {
            if (string.IsNullOrEmpty(id)) return "";
            var bought = Rider.Wardrobe.Find(id);          // Ray's Clothing (B273)
            if (bought != null) return bought.name;
            return Names.TryGetValue(id, out var n) ? n : id;
        }
    }
}
