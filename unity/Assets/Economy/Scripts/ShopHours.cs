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
        /// <summary>The hour the build's night check pretends it is (Economy/Editor/ClosedCheck.cs); below 0 in the game.</summary>
        public static float CheckHour = -1f;

        /// <summary>The hour now, or -1 without a clock.</summary>
        static float Now => CheckHour >= 0f ? CheckHour : RanchClock.Instance != null ? RanchClock.Instance.hour : -1f;

        /// <summary>Opening and closing hour for a shop owner (the first name before the apostrophe).</summary>
        public static void For(string owner, out float open, out float close)
        {
            switch (owner)
            {
                case "Leo": case "Cal": open = 7f; close = 22f; break;
                case "Bea": case "Elise": open = 6f; close = 18f; break;
                case "Gus": open = 7f; close = 21f; break;
                default:
                    open = 8f; close = 20f;
                    if (owner != null && owner.StartsWith("Westgate ")) { open = 9f; close = 21f; }     // the mall's own hours (B1568)
                    if (owner != null && owner.StartsWith("Lantern District ")) { open = 10f; close = 22f; }     // open while the lanterns are lit (B1595)
                    if (owner != null && Counters.TryGetValue(owner, out var c)) { open = c.open; close = c.close; }
                    if (owner != null && owner.StartsWith("Market Hall ")) { open = 7f; close = 20f; }     // the hall's own hours (B1736)
                    if (owner != null && owner.StartsWith("Hartwell ")) { open = 9f; close = 21f; }
                    break;
            }
        }

        // The city's cafes, snack bars and gift stands keep the hours of the place they are in (B1597; Places below).
        static readonly System.Collections.Generic.Dictionary<string, (float open, float close)> Counters =
            new System.Collections.Generic.Dictionary<string, (float, float)>
        {
            { "Old Horseshoe Tavern", (11f, 23.5f) }, { "Park Cafe", (7f, 21f) }, { "Arena Cafe", (6f, 22f) },
            { "Cinema Refreshments", (10f, 23.5f) }, { "Ice Rink Cocoa", (9f, 21f) }, { "Pool Snack Bar", (6f, 21f) },
            { "Sports Center Snacks", (6f, 22f) }, { "TV Tower Souvenirs", (9f, 22f) }, { "Station Newsstand", (6f, 22f) },
            { "Bus Terminal Coffee", (6f, 22f) }, { "Museum Gift Shop", (9f, 17f) }, { "Lobby Cafe", (7f, 20f) }, { "Lobby Bar", (11f, 23.5f) },
            { "Ridge Vineyard Farm Shop", (8f, 19f) },
            { "City Horse Market", (8f, 20f) },         // its office by the gate: it stayed open all night (B1736; user, Dec 26)
        };

        // Everyone who keeps a shop (World/Data/props.json "shops", Dec 24, 2026): their PersonInfo.displayName.
        static readonly System.Collections.Generic.HashSet<string> Owners = new System.Collections.Generic.HashSet<string>
        {
            "Ada", "Amos", "Bea", "Ben", "Cal", "Clem", "Diego", "Dot", "Earl", "Elise", "Ethan", "Finn", "Frank", "Gary", "Greta", "Gus", "Gwen", "Hank", "Hazel", "Ida", "Jade", "Juan", "Leo", "Lou", "Marge", "Mark", "Mary", "Milo", "Nell", "Nora", "Otis", "Owen", "Pearl", "Ray", "Rhea", "Rosa", "Ruth", "Tess", "Vera", "Walt", "Wes", "Hal", "Opal", "Faye", "Lottie"
        };

        /// <summary>True for a shopkeeper's name (PersonInfo.displayName, such as "Gary"): they keep For()'s hours.</summary>
        public static bool IsShopOwner(string name) => !string.IsNullOrEmpty(name) && Owners.Contains(name);

        /// <summary>
        /// Opening hours of the city's walk-in landmarks (B1070; user, Dec 24, 2026: "shops that are closed cannot be
        /// entered", "that is in TOWN and CITY"), by model name: (title, open, close). A landmark that is not listed
        /// never closes: the station, bus terminal, hospital, police and fire stations, hotel, apartments, parking
        /// garage, and the open-air plazas, bridge and streets. Hours cover the city jobs' shifts (CityJobs).
        /// </summary>
        static readonly System.Collections.Generic.Dictionary<string, (string title, float open, float close)> Places =
            new System.Collections.Generic.Dictionary<string, (string, float, float)>
        {
            { "LmMuseum", ("City Museum", 9f, 17f) },
            { "RidgeTasting", ("Ridge Vineyard Farm Shop", 8f, 19f) },          // on the east ridge (B1685): its keeper's hours
            { "RidgeWinery", ("Ridge Vineyard's winery", 7f, 19f) },            // from the pickers' first shift (B1736)
            { "RidgeCellar", ("Ridge Vineyard's cellar", 7f, 19f) },
            { "LmMarketHall", ("Market Hall", 7f, 20f) },                       // B1736: these three stayed open all night
            { "LmLanternGate", ("This Lantern District shop", 10f, 22f) },      // only its shops: ClosedDoors.InLanternShop
            { "LM_Carousel", ("The Carousel", 10f, 20f) },
            { "LmLibrary", ("Public Library", 9f, 20f) },
            { "LmCourthouse", ("Courthouse", 8f, 17f) },
            { "LmCathedral", ("St. Mary's Cathedral", 7f, 21f) },
            { "LmTheater", ("Grand Theater", 10f, 23.5f) },
            { "LmOpera", ("Opera House", 10f, 23.5f) },
            { "LmObsTower", ("Observation Tower", 9f, 22f) },
            { "LmStadium", ("City Stadium", 9f, 23f) },
            { "LmEquestrian", ("Equestrian Center", 6f, 21f) },
            { "LmUniversity", ("City University", 7f, 22f) },
            { "LmConservatory", ("Botanic Garden", 9f, 18f) },
            { "LmMall", ("Westgate Mall", 9f, 21f) },
            { "LmGallery", ("Art Gallery", 10f, 18f) },
            { "LmConvention", ("Convention Center", 9f, 19f) },
            { "LmScience", ("Science Center", 9f, 18f) },
            { "LmWaterTower", ("Old Water Tower", 9f, 17f) },
            { "LM_Skyscraper", ("Liberty Tower", 7f, 20f) },
            { "LM_GlassTower", ("Harbor Point Tower", 7f, 20f) },
            { "LM_DowntownTower", ("Downtown Office Tower", 7f, 20f) },
            { "LM_DeptStore", ("Department Store", 9f, 21f) },
            { "LM_Bank", ("City Bank", 9f, 17f) },
            { "LM_PostOffice", ("Post Office", 8f, 18f) },
            { "LM_ConcertHall", ("Concert Hall", 10f, 23.5f) },
            { "LM_Aquarium", ("City Aquarium", 9f, 19f) },
            { "LM_FerrisWheel", ("City Wheel", 10f, 22f) },
            { "LM_Observatory", ("Observatory", 12f, 23.5f) },
            { "LM_TVTower", ("TV Tower", 9f, 22f) },
            { "LM_SportsCenter", ("Sports Center", 6f, 22f) },
            { "LM_Zoo", ("City Zoo", 9f, 18f) },
            { "LM_PetCenter", ("Pet Adoption Center", 8f, 20f) },
            { "LM_Cinema", ("Majestic Cinema", 10f, 23.5f) },
            { "LM_IceRink", ("City Ice Rink", 9f, 21f) },
            { "LM_CityPool", ("City Pool", 6f, 21f) },
            { "LM_CityHall", ("City Hall", 8f, 17f) },
            { "LM_HorseMarket", ("City Horse Market", 8f, 20f) },              // its halls and barns, not the bunkhouse: ClosedDoors.Halls
            { "LM_ArenaHall", ("City Arena Stables", 6f, 22f) },
            { "LM_ParkPavilion", ("Central Park Pavilion", 7f, 21f) },
            { "LM_OldTownHall", ("Old Town Tavern", 11f, 23.5f) },
        };

        /// <summary>Landmarks that stay open day and night on purpose: travel, lodging, emergency services, and open-air places with no business to shut. Every other landmark must be in Places
        /// (Tools/world/closed_hours_check.py fails the build on one that is in neither list, B1736).</summary>
        public static readonly string[] NeverCloses =
        {
            "LmStation", "LmBusDepot", "LmPolice", "LmFire", "LmHospital", "LM_HotelTower", "LM_ApartmentTowers", "LM_ParkingGarage",
            "LM_CityArena", "LM_HorsePlaza", "LmMonument", "LmCanal", "LmBandshell",
        };

        /// <summary>True (with the title and hours) when the landmark with this model name keeps opening hours.</summary>
        public static bool PlaceHours(string model, out string title, out float open, out float close)
        {
            title = null; open = 0f; close = 24f;
            if (string.IsNullOrEmpty(model) || !Places.TryGetValue(model, out var e)) return false;
            title = e.title; open = e.open; close = e.close;
            return true;
        }

        /// <summary>"City Museum is closed now. Open 9 AM to 5 PM." for a landmark that is shut now, or null.</summary>
        public static string PlaceClosedLine(string model)
        {
            if (!PlaceHours(model, out string title, out float open, out float close)) return null;
            // The City Pool opens in spring and summer only (B2025).
            if (model == "LM_CityPool" && global::World.WorldPool.Closed) return "The City Pool is closed for the season. It opens again in spring.";
            float now = Now;
            if (now < 0f || (now >= open && now < close)) return null;
            return $"{title} is closed now. Open {Hour(open)} to {Hour(close)}.";
        }

        /// <summary>The hour this place opens when it is shut now, or -1 while it is open. key is a landmark's model name or a shop's sign.</summary>
        public static float OpensAt(string key)
        {
            float now = Now;
            if (now < 0f) return -1f;
            if (!PlaceHours(key, out _, out float open, out float close)) For(Owner(key), out open, out close);
            return now >= open && now < close ? -1f : open;
        }

        /// <summary>The shop owner's first name, the key of For() (the shopkeeper's PersonInfo.displayName).</summary>
        public static string Owner(string shop)
        {
            if (string.IsNullOrEmpty(shop)) return "";
            int i = shop.IndexOf('\'');
            return i > 0 ? shop.Substring(0, i) : shop;
        }

        /// <summary>True while the shop is open now (always true with no clock, as in editor tests).</summary>
        public static bool IsOpen(string shop)
        {
            float now = Now;
            if (now < 0f) return true;
            For(Owner(shop), out float open, out float close);
            return now >= open && now < close;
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
