using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Economy
{
    /// <summary>
    /// Everything the player can carry in the backpack (backlog B80): its name, the backpack section it shows
    /// under, what a shop owner pays for one, and which shop owners buy it. Counts live in RanchWallet
    /// ("ranch_inv_&lt;id&gt;"), so they are saved with the profile like everything else.
    /// Prices follow the web version (web-3d-game/src/game/systems/shops.ts).
    /// </summary>
    public static class Goods
    {
        public enum Section { Crops, Found, Horse, Supplies, Tools }

        public class Item
        {
            public string id, name, plural, about;
            public Section section;
            public int sell;
            public string[] buyers = new string[0];     // shop owners' first names, as in the ShopDoor names
            public bool Sellable => sell > 0 && buyers.Length > 0;
        }

        public static readonly Item[] All =
        {
            // Grown on the ranch (Backlog.Garden, B247) and cut by the mower (Backlog.Mowing, B245).
            new Item { id = "lettuce", name = "head of lettuce", plural = "heads of lettuce", section = Section.Crops, sell = 5, buyers = new[] { "Frank", "Mary" }, about = "From your garden." },
            new Item { id = "cut_grass", name = "bundle of cut grass", plural = "bundles of cut grass", section = Section.Crops, sell = 4, buyers = new[] { "Mark" }, about = "Clippings from the mower." },
            // Found in the world (Economy.Gathering).
            new Item { id = "wood", name = "armful of firewood", plural = "armfuls of firewood", section = Section.Found, sell = 6, buyers = new[] { "Mark" }, about = "Dry branches from the forest floor." },
            new Item { id = "herb", name = "bunch of wild herbs", plural = "bunches of wild herbs", section = Section.Found, sell = 9, buyers = new[] { "Frank", "Mary" }, about = "Picked in the forest and meadows." },
            new Item { id = "mushroom", name = "basket of mushrooms", plural = "baskets of mushrooms", section = Section.Found, sell = 8, buyers = new[] { "Mary" }, about = "Field mushrooms from the forests." },
            new Item { id = "shell", name = "seashell", plural = "seashells", section = Section.Found, sell = 7, buyers = new[] { "Gary", "Ray" }, about = "From the beach." },
            new Item { id = "crystal", name = "crystal", plural = "crystals", section = Section.Found, sell = 25, buyers = new[] { "Mark", "Gary" }, about = "Chipped from the cave and the gem mine." },
            new Item { id = "kelp", name = "strand of kelp", plural = "strands of kelp", section = Section.Found, sell = 3, buyers = new[] { "Mary" }, about = "From the sea city; mer-horses love it." },
            // Horse food.
            new Item { id = "treat", name = "horse treat", plural = "horse treats", section = Section.Horse, about = "Feed one to a horse." },
            new Item { id = "mertreat", name = "mer treat", plural = "mer treats", section = Section.Horse, about = "For a mer-horse." },
            // Supplies and tools bought in town.
            new Item { id = "seed_carrot", name = "packet of carrot seeds", plural = "packets of carrot seeds", section = Section.Supplies, about = "Plants one garden bed." },
            new Item { id = "seed_lettuce", name = "packet of lettuce seeds", plural = "packets of lettuce seeds", section = Section.Supplies, about = "Plants one garden bed." },
            new Item { id = "boards", name = "fence board", plural = "fence boards", section = Section.Supplies, about = "For repairs." },
            new Item { id = "nails", name = "box of nails", plural = "boxes of nails", section = Section.Supplies, about = "For repairs." },
            new Item { id = "paint", name = "can of paint", plural = "cans of paint", section = Section.Supplies, about = "For repairs." },
            new Item { id = "can", name = "watering can", plural = "watering cans", section = Section.Tools, about = "Fill it at the pump." },
            new Item { id = "brush", name = "soft body brush", plural = "soft body brushes", section = Section.Tools, about = "Brushing cleans twice as much." },
            new Item { id = "mower", name = "push reel mower", plural = "push reel mowers", section = Section.Tools, about = "Mow the tall grass at home." },
            new Item { id = "scuba", name = "scuba set", plural = "scuba sets", section = Section.Tools, about = "Dive below the sea." },
        };

        static Dictionary<string, Item> byId;

        public static Item Get(string id)
        {
            if (byId == null)
            {
                byId = new Dictionary<string, Item>();
                foreach (var it in All) byId[it.id] = it;
            }
            return id != null && byId.TryGetValue(id, out var x) ? x : null;
        }

        public static string Name(Item it, int n) => n == 1 ? it.name : it.plural;

        public static string SectionTitle(Section s) =>
            s == Section.Crops ? "Crops" : s == Section.Found ? "Things you found" : s == Section.Horse ? "Horse food" : s == Section.Supplies ? "Supplies" : "Tools";

        /// <summary>True when this shop owner (a first name, or a ShopDoor shop name) buys the item.</summary>
        public static bool Buys(string shop, Item it)
        {
            if (string.IsNullOrEmpty(shop) || it == null || !it.Sellable) return false;
            foreach (var b in it.buyers) if (shop.StartsWith(b)) return true;
            return false;
        }

        /// <summary>What a customer pays at the farm stand (B82): half again the shop price.</summary>
        public static int StandPrice(Item it) => it == null ? 0 : Mathf.Max(2, Mathf.RoundToInt(it.sell * 1.5f));

        public static int Count(string id) => RanchWallet.Count(id);

        /// <summary>Sells n of an item to a shop owner. Returns the note to show ("+30 coins, +5 XP").</summary>
        public static string Sell(Item it, int n)
        {
            n = Mathf.Min(n, Count(it.id));
            if (n <= 0) return "";
            RanchWallet.Add(it.id, -n);
            return RanchWallet.Earn(n * it.sell, Mathf.Max(1, n / 2));
        }
    }
}

