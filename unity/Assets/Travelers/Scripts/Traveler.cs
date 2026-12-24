using System.Collections.Generic;
using UnityEngine;

namespace Travelers
{
    /// <summary>
    /// One traveler on the road (B790): who they are, what they sell, what they buy and the errand they may ask for.
    /// Drawn fresh each time one rides out, so no two days on the roads are the same.
    /// </summary>
    public class Traveler
    {
        public class Offer { public string id; public int price, left; }
        public class Errand
        {
            public bool deliver;            // true: carry something to a named person; false: bring items here
            public string item, what;       // fetch: Goods id; deliver: "letter", "parcel", ...
            public int need, coins, xp;
            public bool accepted, done;
            public float until;             // fetch: game hour the traveler waits until
        }

        public TravelerHorse horse;
        public string name, kind;
        public bool girl, english;
        public int pace = 1;
        public readonly List<Offer> stock = new List<Offer>();
        public readonly List<Offer> wants = new List<Offer>();
        public Errand errand;
        public string greeting, tip;
        // TravelerRoads' state.
        public bool turning;
        public float turnAt, turnedAt = -100f;
        public bool talkedOnce;

        public string Title => $"{name}, {kind}";

        static readonly string[] GirlNames = { "Maggie", "Mabel", "Clara", "Bess", "Hattie", "Iris", "Opal", "Lucy", "Elsie", "Tess", "Dora", "Lottie", "Wren", "Faye" };
        static readonly string[] BoyNames = { "Jed", "Roy", "Eli", "Cal", "Otis", "Clem", "Abe", "Silas", "Jasper", "Wade", "Ned", "Cyrus", "Rhett", "Luke" };
        static readonly string[] Kinds = { "peddler", "trail rider", "mail rider", "camp cook" };

        // Road goods, a little dearer than in town (Economy.Store prices), as a peddler would sell them.
        static readonly (string id, int price)[] RoadGoods =
        {
            ("apple", 6), ("sugar", 2), ("carrot", 3), ("springwater", 16), ("lemonade", 10), ("powergrain", 27),
            ("mash", 33), ("calmtea", 30), ("gallop", 45), ("springstep", 45), ("treat", 5),
        };
        // What travelers buy, for more than a shop pays (Economy.Goods sell prices).
        static readonly string[] Wanted = { "herb", "mushroom", "flower", "wood", "stone", "shell", "crystal" };
        static readonly (string id, int need)[] Fetches = { ("herb", 3), ("mushroom", 2), ("flower", 3), ("wood", 2), ("stone", 4) };
        static readonly string[] Parcels = { "letter", "parcel", "small package", "bundle of letters" };

        static readonly string[] Tips =
        {
            "The desert is far to the southwest, and the tundra to the southeast. Bring water for your horse.",
            "The city is a long ride to the northeast. The roads there are good.",
            "Wild herds graze out past the fences. Go slowly, and they may let you close.",
            "There are caves by the roads if you know where to look. Some have crystals in them.",
            "The gem mine is out to the northeast, past the dark forest.",
            "If night catches you on the road, the homesteads will put you up.",
            "Town has a notice board. The championships pay well.",
            "Herbs and mushrooms grow in the forests. A cook will always buy them.",
        };

        public static Traveler Make(System.Random rng, TravelerHorse horse)
        {
            var t = new Traveler { horse = horse };
            t.girl = rng.Next(2) == 0;
            var names = t.girl ? GirlNames : BoyNames;
            t.name = names[rng.Next(names.Length)];
            // A name a townsperson already has would be confusing: pick another.
            for (int k = 0; k < 6 && TravelerTalk.NameTaken(t.name); k++) t.name = names[rng.Next(names.Length)];
            int roll = rng.Next(100);
            t.kind = roll < 34 ? Kinds[0] : roll < 68 ? Kinds[1] : roll < 84 ? Kinds[2] : Kinds[3];
            t.english = rng.Next(100) < 35;
            t.pace = t.kind == "mail rider" ? 2 : rng.Next(100) < 20 ? 2 : 1;

            // Goods to sell: a peddler carries several; others a little or nothing.
            int sells = t.kind == "peddler" ? rng.Next(3, 6) : t.kind == "trail rider" ? rng.Next(0, 3) : t.kind == "camp cook" ? 1 : 0;
            var pool = new List<(string id, int price)>(RoadGoods);
            if (t.kind == "camp cook") pool = new List<(string, int)> { ("apple", 5), ("lemonade", 9) };
            for (int i = 0; i < sells && pool.Count > 0; i++)
            {
                var g = pool[rng.Next(pool.Count)];
                pool.Remove(g);
                t.stock.Add(new Offer { id = g.id, price = g.price, left = rng.Next(2, 6) });
            }
            // Goods to buy: cooks and peddlers pay more than the shops.
            int buys = t.kind == "camp cook" ? 3 : t.kind == "peddler" ? 2 : t.kind == "trail rider" ? rng.Next(0, 2) : 0;
            var want = new List<string>(Wanted);
            if (t.kind == "camp cook") want = new List<string> { "herb", "mushroom", "wood", "flower" };
            for (int i = 0; i < buys && want.Count > 0; i++)
            {
                string id = want[rng.Next(want.Count)];
                want.Remove(id);
                var it = Economy.Goods.Get(id);
                if (it == null) continue;
                float lift = t.kind == "camp cook" ? 1.6f : 1.35f;
                t.wants.Add(new Offer { id = id, price = Mathf.Max(it.sell + 1, Mathf.RoundToInt(it.sell * lift)), left = rng.Next(3, 8) });
            }
            // An errand: mail riders always have something to carry; others sometimes need a hand.
            int errandChance = t.kind == "mail rider" ? 100 : t.kind == "trail rider" ? 55 : t.kind == "camp cook" ? 60 : 30;
            if (rng.Next(100) < errandChance)
            {
                bool deliver = t.kind == "mail rider" || (t.kind == "peddler" && rng.Next(2) == 0) || (t.kind == "trail rider" && rng.Next(3) == 0);
                if (deliver && !TravelerTalk.Carrying)
                    t.errand = new Errand { deliver = true, what = Parcels[rng.Next(Parcels.Length)] };
                else if (!deliver || t.kind != "mail rider")
                {
                    var f = t.kind == "camp cook" ? Fetches[rng.Next(3)] : Fetches[rng.Next(Fetches.Length)];
                    var it = Economy.Goods.Get(f.id);
                    int coins = (it != null ? it.sell : 5) * f.need * 2 + 10;
                    t.errand = new Errand { deliver = false, item = f.id, need = f.need, coins = coins, xp = 12 + f.need * 2 };
                }
            }

            float hour = Ranch.RanchClock.Instance != null ? Ranch.RanchClock.Instance.hour : 12f;
            string part = hour < 12f ? "morning" : hour < 17f ? "afternoon" : "evening";
            string[] hello =
            {
                $"Good {part}! Fine day to be on the road.",
                $"Well, hello there. Not many riders out this way.",
                $"Good {part} to you. That's a handsome horse you have.",
                $"Hello! I've been riding since first light.",
            };
            t.greeting = hello[rng.Next(hello.Length)];
            t.tip = Tips[rng.Next(Tips.Length)];
            return t;
        }

        /// <summary>A plain, everyday outfit for the rider figure, in ranch colors, and English or Western boots to suit the tack.</summary>
        public void Dress()
        {
            var fig = horse != null ? horse.Rider : null;
            var app = fig != null ? fig.GetComponent<People.RiderAppearance>() : null;
            if (app == null) return;
            var r = new System.Random(name.GetHashCode() ^ System.Environment.TickCount);
            string[] shirts = { "redPlaid", "bluePlaid", "greenFlannel", "creamSweater", "chambrayShirt", "sageShirt", "oatmealSweater", "denimJacket", "oliveJacket", "charcoalSweater", "blueOxford", "navySweater", "forestSweater", "whiteTee", "navyTee" };
            string[] westernPants = { "westernJeans", "indigoJeans", "brownJeans", "grayJeans", "lightJeans" };
            string[] englishPants = { "tanBreeches", "beigeBreeches", "grayBreeches", "navyBreeches", "englishJods" };
            string[] westernBoots = { "longWesternBoots", "brownBoots", "tanBoots" };
            string[] englishBoots = { "blackTallBoots", "shortEnglishBoots", "brownBoots" };
            Pick(app, "shirt", shirts, r);
            Pick(app, "pants", english ? englishPants : westernPants, r);
            Pick(app, "shoes", english ? englishBoots : westernBoots, r);
            var hair = app.Choices("hair");
            if (hair.Count > 0) app.hair = hair[r.Next(hair.Count)];
            string[] colors = { "brown", "black", "blonde", "brown" };
            app.hairColor = colors[r.Next(colors.Length)];
            app.skin = r.Next(4) == 0 ? "black" : "white";
            app.Apply();
        }

        static void Pick(People.RiderAppearance app, string category, string[] wanted, System.Random r)
        {
            var have = app.Choices(category);
            var ok = new List<string>();
            foreach (var w in wanted) if (have.Contains(w)) ok.Add(w);
            if (ok.Count == 0) return;
            string id = ok[r.Next(ok.Count)];
            switch (category)
            {
                case "shirt": app.shirt = id; break;
                case "pants": app.pants = id; break;
                case "shoes": app.shoes = id; break;
            }
        }
    }
}
