using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Pets
{
    /// <summary>
    /// What you can buy for your pets, and what you own.
    /// The Pet Adoption Center's desk sells toys, bowls, food and treats (B1797; user, Dec 27, 2026: "at adoption center, you can buy
    /// toys/food/bowls/treats and then when you use those and play with pets, you bond more"). The clothing shops sell saddlebags and
    /// backpacks for them (B1795; user, the same day: "different saddlebags for your pets (only one active) at rays clothing shop (and
    /// other clothing shops) you should be able to buy backpacks for your 2nd pet to be in").
    /// Kept in the save: petgood_ID is how many you have, petbag_saddle and petbag_pack are the ones in use.
    /// The pictures are Resources/Pets/Shop/ID.png (Tools/pets/build_pet_goods.py).
    /// </summary>
    public static class PetGoods
    {
        public enum Shelf { Toy, Food, Treat, Bowl, Saddlebag, Backpack }

        public class Good
        {
            public string id, name, note;
            public Shelf shelf;
            public int price;
            /// <summary>Meals or treats in one bag; days a bowl holds.</summary>
            public int holds = 1;
            public bool cat;
            /// <summary>Food and treats are used up, the rest is yours for good.</summary>
            public bool UsedUp => shelf == Shelf.Food || shelf == Shelf.Treat;
        }

        static Good Make(Shelf shelf, bool cat, string id, string name, int price, string note, int holds = 1) =>
            new Good { shelf = shelf, cat = cat, id = id, name = name, price = price, note = note, holds = holds };

        public static readonly Good[] All =
        {
            Make(Shelf.Toy, false, "toy_ball", "Tennis ball", 15, "For dogs: fetch"),
            Make(Shelf.Toy, false, "toy_bone", "Squeaky bone", 20, "For dogs: chew"),
            Make(Shelf.Toy, false, "toy_rope", "Tug rope", 25, "For dogs: tug"),
            Make(Shelf.Toy, false, "toy_disc", "Flying disc", 35, "For dogs: long fetch"),
            Make(Shelf.Toy, true, "toy_bell", "Bell ball", 15, "For cats: chase"),
            Make(Shelf.Toy, true, "toy_fish", "Catnip fish", 20, "For cats: hug and roll"),
            Make(Shelf.Toy, true, "toy_wand", "Feather wand", 25, "For cats: leap"),
            Make(Shelf.Toy, true, "toy_mouse", "Wind-up mouse", 30, "For cats: hunt"),
            Make(Shelf.Food, false, "food_dog", "Dog food", 25, "10 meals", 10),
            Make(Shelf.Food, false, "food_puppy", "Puppy food", 25, "10 meals", 10),
            Make(Shelf.Food, true, "food_cat", "Cat food", 20, "10 meals", 10),
            Make(Shelf.Food, true, "food_kitten", "Kitten food", 20, "10 meals", 10),
            Make(Shelf.Treat, false, "treat_biscuit", "Dog biscuits", 12, "6 treats", 6),
            Make(Shelf.Treat, false, "treat_chicken", "Chicken strips", 20, "6 favorites", 6),
            Make(Shelf.Treat, true, "treat_catnip", "Catnip treats", 12, "6 treats", 6),
            Make(Shelf.Treat, true, "treat_salmon", "Salmon bites", 20, "6 favorites", 6),
            Make(Shelf.Bowl, false, "bowl_stone", "Stoneware bowls", 60, "Hold 2 days of food", 2),
            Make(Shelf.Bowl, false, "bowl_steel", "Raised steel bowls", 120, "Hold 3 days of food", 3),
            Make(Shelf.Bowl, false, "bowl_feeder", "Self-feeder", 250, "Holds 5 days of food", 5),
            Make(Shelf.Saddlebag, false, "saddlebag_brown", "Brown leather saddlebag", 0, ""),
            Make(Shelf.Saddlebag, false, "saddlebag_navy", "Navy canvas saddlebag", 45, ""),
            Make(Shelf.Saddlebag, false, "saddlebag_plaid", "Red plaid saddlebag", 50, ""),
            Make(Shelf.Saddlebag, false, "saddlebag_rose", "Rose quilted saddlebag", 50, ""),
            Make(Shelf.Saddlebag, false, "saddlebag_black", "Black leather saddlebag", 60, ""),
            Make(Shelf.Saddlebag, false, "saddlebag_blanket", "Western blanket saddlebag", 75, ""),
            Make(Shelf.Saddlebag, false, "saddlebag_tooled", "Tooled leather saddlebag", 90, ""),
            Make(Shelf.Backpack, false, "backpack_navy", "Navy canvas backpack", 70, ""),
            Make(Shelf.Backpack, false, "backpack_plaid", "Red plaid backpack", 80, ""),
            Make(Shelf.Backpack, false, "backpack_rose", "Rose quilted backpack", 80, ""),
            Make(Shelf.Backpack, false, "backpack_brown", "Brown leather backpack", 100, ""),
            Make(Shelf.Backpack, false, "backpack_black", "Black leather backpack", 100, ""),
            Make(Shelf.Backpack, false, "backpack_blanket", "Western blanket backpack", 110, ""),
            Make(Shelf.Backpack, false, "backpack_tooled", "Tooled leather backpack", 130, ""),
        };

        public static List<Good> On(Shelf shelf) { var l = new List<Good>(); foreach (var g in All) if (g.shelf == shelf) l.Add(g); return l; }
        public static Good Find(string id) { foreach (var g in All) if (g.id == id) return g; return null; }

        // ------------------------------------------------------------------ yours

        public static int Have(string id) => RanchStore.GetInt("petgood_" + id, 0);
        public static bool Owned(Good g) => g.price == 0 || Have(g.id) > 0;

        internal static void Add(string id, int n)
        {
            RanchStore.SetInt("petgood_" + id, Mathf.Clamp(Have(id) + n, 0, 999));
            RanchStore.Flush();
        }

        /// <summary>Pays for one. False without the coins, or when it is yours already.</summary>
        public static bool Buy(Good g)
        {
            if (!g.UsedUp && Owned(g) || !RanchWallet.Spend(g.price)) return false;
            Add(g.id, g.UsedUp ? g.holds : 1);
            return true;
        }

        /// <summary>The toys, or the treats, you have for a dog or a cat.</summary>
        public static List<Good> Yours(Shelf shelf, bool cat) { var l = new List<Good>(); foreach (var g in All) if (g.shelf == shelf && g.cat == cat && Have(g.id) > 0) l.Add(g); return l; }

        /// <summary>The best bowls you own, or null: the center's plain ones, which hold a day's food.</summary>
        public static Good Bowls { get { Good best = null; foreach (var g in All) if (g.shelf == Shelf.Bowl && Have(g.id) > 0 && (best == null || g.holds > best.holds)) best = g; return best; } }

        /// <summary>The food this pet eats. A grown one finishes the puppy or kitten food that is left when its own is out.</summary>
        public static string FoodFor(PetInfo p)
        {
            string own = p.Cat ? (p.young ? "food_kitten" : "food_cat") : p.young ? "food_puppy" : "food_dog", small = p.Cat ? "food_kitten" : "food_puppy";
            return !p.young && Have(own) == 0 && Have(small) > 0 ? small : own;
        }

        // ------------------------------------------------------------------ the bags in use

        /// <summary>The saddlebag on your saddle: one at a time, the brown leather one until you pick another.</summary>
        public static string Saddlebag { get { string id = RanchStore.GetText("petbag_saddle", ""); var g = Find(id); return g != null && Owned(g) ? id : "saddlebag_brown"; } }
        /// <summary>The backpack you wear, or "".</summary>
        public static string Backpack { get { string id = RanchStore.GetText("petbag_pack", ""); var g = Find(id); return g != null && Owned(g) ? id : ""; } }

        public static bool InUse(Good g) => g.id == (g.shelf == Shelf.Saddlebag ? Saddlebag : Backpack);

        /// <summary>Counts up when another bag is put on, so the pack sees it.</summary>
        public static int Changes { get; private set; }

        public static void Use(Good g, bool on)
        {
            RanchStore.SetText(g.shelf == Shelf.Saddlebag ? "petbag_saddle" : "petbag_pack", on ? g.id : "");
            RanchStore.Flush();
            Changes++;
        }

        static readonly Dictionary<string, Material> stuffs = new Dictionary<string, Material>();

        /// <summary>The material of a bag, by its style. They are kept while the game runs: you wear a backpack with no pet near too.</summary>
        internal static Material Stuff(string id)
        {
            string style = id.Substring(id.IndexOf('_') + 1);
            if (stuffs.TryGetValue(style, out var m) && m != null) return m;
            m = PetMaker.Paint("Pets/Bags/bag_" + style);
            stuffs[style] = m;
            return m;
        }

        static readonly Dictionary<string, Texture2D> pictures = new Dictionary<string, Texture2D>();

        public static Texture2D Picture(string id)
        {
            if (!pictures.TryGetValue(id, out var t) || t == null) pictures[id] = t = Resources.Load<Texture2D>("Pets/Shop/" + id);
            return t;
        }
    }
}
