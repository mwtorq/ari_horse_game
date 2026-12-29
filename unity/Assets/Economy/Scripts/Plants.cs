using System.Collections.Generic;
using UnityEngine;

namespace Economy
{
    /// <summary>
    /// Every plant that grows in the ranch garden (backlog B1508; user, Dec 25, 2026: Frank's "should have a very wide
    /// range of things: plants, plant seeds, vegetables, etc."). One row per plant gives its seeds, its starter plant, what
    /// a bed of it gives and what that sells for. Frank's list (Store), the bag (Goods), the garden beds
    /// (Backlog.Garden) and what a horse or you may eat (Kit) all read these rows.
    ///
    /// The models are Resources/Crops/ID.fbx and the pictures Resources/Icons/seed_ID, start_ID and g_ID.png, made by
    /// Tools/blender/build_crops.py, which reads the ids and names from this file: keep one row to a line.
    /// </summary>
    public static class Plants
    {
        public enum Kind { Vegetable, Fruit, Herb, Flower, Feed }

        public class Plant
        {
            public int n;                       // saved in the garden bed: never change or reuse a number
            public string id, title, one, many;
            public Kind kind;
            public int days, yield, sell;       // watered days to harvest, how many a bed gives, coins for one
            public int seed, starter;           // prices; no starter plant when 0
            public int start;                   // days of growth a bed sown with seeds begins with
            public string eat;                  // "h" horses may eat it, "y" you may, "hy" both, "" neither
            public string SeedId => "seed_" + id;
            public string StarterId => "start_" + id;
            /// <summary>What a harvest puts in the bag. Carrots are horse treats and lettuce keeps its old name.</summary>
            public string GoodsId => id == "carrot" ? "treat" : id == "lettuce" ? "lettuce" : "g_" + id;
            public bool Fresh => kind == Kind.Vegetable || kind == Kind.Fruit || kind == Kind.Feed;
            /// <summary>A starter plant is half grown.</summary>
            public int StarterDays => start + (days - start + 1) / 2;
            /// <summary>How many Frank sells fresh in one basket, and for how much: twice what he pays, so nothing is
            /// worth buying to sell back.</summary>
            public int FreshPack => sell <= 7 ? 4 : sell <= 13 ? 2 : 1;
            public int FreshPrice => FreshPack * sell * 2;
            /// <summary>What is in the packet: "Tomato seeds", "Tulip bulbs", "Seed potatoes".</summary>
            public string Packet => id == "potato" ? "Seed potatoes" : Single + (id == "tulip" || id == "daffodil" || id == "lily" || id == "garlic" ? " bulbs" : id == "onion" ? " sets" : id == "sweetpotato" ? " slips" : " seeds");
            /// <summary>The plant's name for one of it: "Bell pepper", "Strawberry", "Kale".</summary>
            public string Single
            {
                get
                {
                    return title.EndsWith("ies") ? title.Substring(0, title.Length - 3) + "y"
                        : title.EndsWith("oes") || title.EndsWith("shes") ? title.Substring(0, title.Length - 2)
                        : title.EndsWith("s") ? title.Substring(0, title.Length - 1) : title;
                }
            }
        }

        static Plant P(int n, string id, string title, string one, string many, Kind k, int days, int yield, int sell, int seed, int starter, string eat = "", int start = 0) =>
            new Plant { n = n, id = id, title = title, one = one, many = many, kind = k, days = days, yield = yield, sell = sell, seed = seed, starter = starter, eat = eat, start = start };

        const Kind V = Kind.Vegetable, F = Kind.Fruit, H = Kind.Herb, B = Kind.Flower, O = Kind.Feed;

        public static readonly Plant[] All =
        {
            P(1, "carrot", "Carrots", "carrot", "carrots", V, 3, 4, 3, 6, 0, "h"),
            P(2, "lettuce", "Lettuce", "head of lettuce", "heads of lettuce", V, 3, 6, 5, 8, 14, "", 1),
            P(3, "tomato", "Tomatoes", "tomato", "tomatoes", V, 4, 8, 8, 10, 22, "y"),
            P(4, "cucumber", "Cucumbers", "cucumber", "cucumbers", V, 4, 8, 7, 9, 20, "hy"),
            P(5, "zucchini", "Zucchini", "zucchini", "zucchini", V, 3, 6, 8, 9, 18, "h"),
            P(6, "pepper", "Bell peppers", "bell pepper", "bell peppers", V, 5, 8, 10, 12, 26, "y"),
            P(7, "chili", "Chili peppers", "chili pepper", "chili peppers", V, 5, 10, 8, 12, 26),
            P(8, "eggplant", "Eggplants", "eggplant", "eggplants", V, 5, 6, 13, 12, 26),
            P(9, "broccoli", "Broccoli", "head of broccoli", "heads of broccoli", V, 4, 4, 15, 10, 20, "y"),
            P(10, "cauliflower", "Cauliflower", "cauliflower", "cauliflowers", V, 5, 4, 19, 12, 25, "y"),
            P(11, "cabbage", "Cabbages", "cabbage", "cabbages", V, 4, 3, 20, 9, 20),
            P(12, "kale", "Kale", "bunch of kale", "bunches of kale", V, 3, 6, 8, 8, 16),
            P(13, "spinach", "Spinach", "bunch of spinach", "bunches of spinach", V, 2, 6, 6, 8, 14, "y"),
            P(14, "chard", "Rainbow chard", "bunch of chard", "bunches of chard", V, 3, 6, 8, 8, 16),
            P(15, "onion", "Onions", "onion", "onions", V, 4, 8, 7, 8, 0),
            P(16, "garlic", "Garlic", "head of garlic", "heads of garlic", V, 5, 8, 9, 10, 0),
            P(17, "leek", "Leeks", "leek", "leeks", V, 4, 6, 10, 9, 20),
            P(18, "potato", "Potatoes", "potato", "potatoes", V, 5, 10, 7, 10, 0),
            P(19, "sweetpotato", "Sweet potatoes", "sweet potato", "sweet potatoes", V, 6, 8, 11, 13, 0),
            P(20, "beet", "Beets", "beet", "beets", V, 3, 6, 8, 7, 0, "h"),
            P(21, "turnip", "Turnips", "turnip", "turnips", V, 3, 6, 7, 7, 0, "h"),
            P(22, "radish", "Radishes", "radish", "radishes", V, 2, 8, 4, 6, 0, "y"),
            P(23, "parsnip", "Parsnips", "parsnip", "parsnips", V, 4, 6, 10, 8, 0, "h"),
            P(24, "celery", "Celery", "bunch of celery", "bunches of celery", V, 4, 5, 12, 9, 20, "hy"),
            P(25, "corn", "Sweet corn", "ear of corn", "ears of corn", V, 5, 6, 12, 10, 0),
            P(26, "peas", "Peas", "handful of pea pods", "handfuls of pea pods", V, 3, 10, 5, 8, 0, "hy"),
            P(27, "beans", "Green beans", "handful of green beans", "handfuls of green beans", V, 3, 10, 5, 8, 0),
            P(28, "pumpkin", "Pumpkins", "pumpkin", "pumpkins", V, 6, 3, 30, 14, 30, "h"),
            P(29, "squash", "Butternut squash", "butternut squash", "butternut squash", V, 5, 4, 18, 12, 25, "h"),
            P(30, "strawberry", "Strawberries", "basket of strawberries", "baskets of strawberries", F, 4, 8, 9, 14, 24, "hy"),
            P(31, "blueberry", "Blueberries", "basket of blueberries", "baskets of blueberries", F, 5, 8, 11, 18, 32, "hy"),
            P(32, "raspberry", "Raspberries", "basket of raspberries", "baskets of raspberries", F, 5, 8, 11, 18, 32, "y"),
            P(33, "blackberry", "Blackberries", "basket of blackberries", "baskets of blackberries", F, 5, 8, 11, 18, 32, "hy"),
            P(34, "watermelon", "Watermelons", "watermelon", "watermelons", F, 6, 2, 45, 14, 30, "hy"),
            P(35, "cantaloupe", "Cantaloupes", "cantaloupe", "cantaloupes", F, 5, 3, 25, 12, 26, "hy"),
            P(36, "basil", "Basil", "bunch of basil", "bunches of basil", H, 2, 6, 7, 8, 14),
            P(37, "parsley", "Parsley", "bunch of parsley", "bunches of parsley", H, 2, 6, 6, 7, 13),
            P(38, "mint", "Mint", "bunch of mint", "bunches of mint", H, 2, 8, 5, 8, 14, "h"),
            P(39, "cilantro", "Cilantro", "bunch of cilantro", "bunches of cilantro", H, 2, 6, 6, 7, 13),
            P(40, "dill", "Dill", "bunch of dill", "bunches of dill", H, 3, 6, 8, 7, 14),
            P(41, "chives", "Chives", "bunch of chives", "bunches of chives", H, 2, 6, 6, 7, 13),
            P(42, "rosemary", "Rosemary", "bunch of rosemary", "bunches of rosemary", H, 4, 6, 11, 10, 20),
            P(43, "thyme", "Thyme", "bunch of thyme", "bunches of thyme", H, 3, 6, 8, 8, 16),
            P(44, "sage", "Sage", "bunch of sage", "bunches of sage", H, 3, 6, 8, 8, 16),
            P(45, "lavender", "Lavender", "bunch of lavender", "bunches of lavender", H, 4, 8, 8, 11, 22),
            P(46, "chamomile", "Chamomile", "bunch of chamomile", "bunches of chamomile", H, 3, 6, 8, 8, 16),
            P(47, "sunflower", "Sunflowers", "sunflower", "sunflowers", B, 5, 4, 18, 10, 24),
            P(48, "marigold", "Marigolds", "bunch of marigolds", "bunches of marigolds", B, 3, 6, 8, 7, 15),
            P(49, "zinnia", "Zinnias", "bunch of zinnias", "bunches of zinnias", B, 3, 6, 8, 7, 15),
            P(50, "daisy", "Daisies", "bunch of daisies", "bunches of daisies", B, 3, 6, 8, 7, 15),
            P(51, "poppy", "Poppies", "bunch of poppies", "bunches of poppies", B, 3, 6, 8, 7, 15),
            P(52, "tulip", "Tulips", "bunch of tulips", "bunches of tulips", B, 4, 6, 11, 12, 22),
            P(53, "daffodil", "Daffodils", "bunch of daffodils", "bunches of daffodils", B, 4, 6, 11, 12, 22),
            P(54, "rose", "Roses", "bunch of roses", "bunches of roses", B, 6, 5, 20, 16, 34),
            P(55, "dahlia", "Dahlias", "bunch of dahlias", "bunches of dahlias", B, 5, 5, 16, 13, 26),
            P(56, "petunia", "Petunias", "bunch of petunias", "bunches of petunias", B, 3, 6, 8, 7, 15),
            P(57, "pansy", "Pansies", "bunch of pansies", "bunches of pansies", B, 2, 6, 6, 7, 13),
            P(58, "snapdragon", "Snapdragons", "bunch of snapdragons", "bunches of snapdragons", B, 4, 6, 11, 10, 20),
            P(59, "lily", "Lilies", "bunch of lilies", "bunches of lilies", B, 5, 5, 16, 15, 28),
            P(60, "oats", "Oats", "sheaf of oats", "sheaves of oats", O, 4, 8, 7, 8, 0, "h"),
            P(61, "alfalfa", "Alfalfa", "bundle of alfalfa", "bundles of alfalfa", O, 3, 8, 6, 8, 0, "h"),
        };

        static Dictionary<string, Plant> bySeed, byGoods;
        static Dictionary<int, Plant> byN;

        static void Index()
        {
            if (byN != null) return;
            bySeed = new Dictionary<string, Plant>();
            byGoods = new Dictionary<string, Plant>();
            var n = new Dictionary<int, Plant>();
            foreach (var p in All)
            {
                n[p.n] = p;
                bySeed[p.SeedId] = p;
                if (p.starter > 0) bySeed[p.StarterId] = p;
                byGoods[p.GoodsId] = p;
            }
            byN = n;
        }

        public static Plant Numbered(int n) { Index(); return byN.TryGetValue(n, out var p) ? p : null; }

        /// <summary>The plant grown on the ranch that this bag item is, or null (a carrot in the bag is a horse treat).</summary>
        public static Plant Grown(string goodsId) { Index(); return goodsId != null && goodsId.StartsWith("g_") && byGoods.TryGetValue(goodsId, out var p) ? p : null; }

        /// <summary>True for seeds and starter plants.</summary>
        public static bool IsSowable(string id) { Index(); return id != null && bySeed.ContainsKey(id); }

        static string[] Buyers(Plant p) => p.kind == Kind.Vegetable ? new[] { "Frank", "Gus", "Leo" }
            : p.kind == Kind.Fruit ? new[] { "Frank", "Gus", "Bea", "Elise" }
            : p.kind == Kind.Herb ? new[] { "Frank", "Gus", "Cal" }
            : p.kind == Kind.Flower ? new[] { "Frank", "Gwen" } : new[] { "Frank", "Ida" };

        static string About(Plant p) => p.eat == "hy" ? "Fresh from the garden, good for you and for a horse."
            : p.eat == "h" ? "Fresh from the garden; horses love it."
            : p.eat == "y" ? "Fresh from the garden; good for you, but not for a horse."
            : p.kind == Kind.Flower ? "Cut in the garden." : p.kind == Kind.Herb ? "Cut in the garden, for the kitchen." : "Fresh from the garden, for the kitchen.";

        /// <summary>The bag's items for every plant: its seeds, its starter plants and its crop.</summary>
        public static IEnumerable<Goods.Item> Items()
        {
            foreach (var p in All)
            {
                string low = p.Single.ToLowerInvariant(), sown = p.Packet.ToLowerInvariant();
                yield return new Goods.Item { id = p.SeedId, name = "packet of " + sown, plural = "packets of " + sown, section = Goods.Section.Garden, about = "Plants one garden bed." };
                if (p.starter > 0)
                    yield return new Goods.Item { id = p.StarterId, name = $"tray of {low} starters", plural = $"trays of {low} starters", section = Goods.Section.Garden, about = "Plants one garden bed, already half grown." };
                if (p.GoodsId.StartsWith("g_"))
                    yield return new Goods.Item { id = p.GoodsId, name = p.one, plural = p.many, section = Goods.Section.Crops, sell = p.sell, buyers = Buyers(p), about = About(p), grown = true };
            }
        }

        static string Days(int d) => d == 1 ? "1 watered day" : d + " watered days";

        /// <summary>Frank's cards for the garden: seeds by kind, then starter plants, then fresh food.</summary>
        public static IEnumerable<Store.Entry> ForSale()
        {
            foreach (var (kind, section) in new[] { (Kind.Vegetable, "Vegetables"), (Kind.Fruit, "Fruit"), (Kind.Herb, "Herbs"), (Kind.Flower, "Flowers"), (Kind.Feed, "Horse feed") })
                foreach (var p in All)
                    if (p.kind == kind)
                        yield return new Store.Entry { section = section, id = p.SeedId, name = p.Packet, price = p.seed, what = $"plants one garden bed: {Days(p.days - p.start)} to {p.yield} {Harvest(p)}" };
            foreach (var p in All)
                if (p.starter > 0)
                    yield return new Store.Entry { section = "Starters", id = p.StarterId, name = p.title, price = p.starter, what = $"half-grown plants for one garden bed: {Days(p.days - p.StarterDays)} to {p.yield} {Harvest(p)}" };
            foreach (var p in All)
                if (p.Fresh && p.GoodsId.StartsWith("g_"))
                    yield return new Store.Entry { section = "Fresh food", id = p.GoodsId, name = p.title, pack = p.FreshPack, price = p.FreshPrice, what = $"{(p.FreshPack == 1 ? "a" : p.FreshPack.ToString())} {(p.FreshPack == 1 ? "fresh " + p.one : p.many)}. {Good(p)}" };
        }

        static string Harvest(Plant p) => p.id == "carrot" ? "carrots (horse treats)" : p.many + ", which sell for " + p.sell + " coins each";
        static string Good(Plant p) => p.eat == "hy" ? "Good for you and for a horse" : p.eat == "h" ? "A horse will love it" : p.eat == "y" ? "Good for you, but not for a horse" : "For the kitchen; not for a horse";
    }
}
