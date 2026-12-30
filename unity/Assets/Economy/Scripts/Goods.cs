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
        public enum Section { Crops, Found, Horse, Boosts, Garden, Supplies, Tack, Tools, Keepsakes }

        public class Item
        {
            public string id, name, plural, about;
            public Section section;
            public int sell;
            public string[] buyers = new string[0];     // shop owners' first names, as in the ShopDoor names
            public bool grown;                          // a crop of the ranch garden (Economy.Plants)
            public bool Sellable => sell > 0 && buyers.Length > 0;
        }

        static readonly Item[] Base =
        {
            // Grown on the ranch (Backlog.Garden, B247) and cut by the mower (Backlog.Mowing, B245).
            new Item { id = "lettuce", name = "head of lettuce", plural = "heads of lettuce", section = Section.Crops, sell = 5, buyers = new[] { "Frank", "Mary", "Gus" }, about = "From your garden." },
            new Item { id = "cut_grass", name = "bundle of cut grass", plural = "bundles of cut grass", section = Section.Crops, sell = 4, buyers = new[] { "Mark" }, about = "Clippings from the mower." },
            // Found in the world (Economy.Gathering).
            new Item { id = "wood", name = "armful of firewood", plural = "armfuls of firewood", section = Section.Found, sell = 6, buyers = new[] { "Mark", "Ethan", "Elise" }, about = "Dry branches from the forest floor." },
            new Item { id = "herb", name = "bunch of wild herbs", plural = "bunches of wild herbs", section = Section.Found, sell = 9, buyers = new[] { "Frank", "Mary", "Vera" }, about = "Picked in the forest and meadows." },
            new Item { id = "mushroom", name = "basket of mushrooms", plural = "baskets of mushrooms", section = Section.Found, sell = 8, buyers = new[] { "Mary", "Gus" }, about = "Field mushrooms from the forests." },
            new Item { id = "shell", name = "seashell", plural = "seashells", section = Section.Found, sell = 7, buyers = new[] { "Gary", "Ray", "Gwen", "Jade" }, about = "From the beach." },
            new Item { id = "crystal", name = "crystal", plural = "crystals", section = Section.Found, sell = 25, buyers = new[] { "Mark", "Gary", "Jade" }, about = "Chipped from the cave and the gem mine." },
            new Item { id = "stone", name = "field stone", plural = "field stones", section = Section.Found, sell = 3, buyers = new[] { "Mark" }, about = "From meadows and roadsides." },
            // Copper Pond (B1691) and the Old Quarry (B1682).
            new Item { id = "copper", name = "copper nugget", plural = "copper nuggets", section = Section.Found, sell = 12, buyers = new[] { "Mark", "Jade", "Ben", "Ethan" }, about = "Washed out of the hills into Copper Pond." },
            new Item { id = "granite", name = "block of granite", plural = "blocks of granite", section = Section.Found, sell = 8, buyers = new[] { "Mark" }, about = "Hard speckled stone from the Old Quarry." },
            new Item { id = "slate", name = "stack of slate", plural = "stacks of slate", section = Section.Found, sell = 7, buyers = new[] { "Mark" }, about = "Splits flat for roofs. From the Old Quarry." },
            new Item { id = "limestone", name = "block of limestone", plural = "blocks of limestone", section = Section.Found, sell = 6, buyers = new[] { "Mark" }, about = "Pale building stone from the Old Quarry." },
            new Item { id = "flint", name = "piece of flint", plural = "pieces of flint", section = Section.Found, sell = 5, buyers = new[] { "Mark", "Ben" }, about = "Strikes a spark. From the Old Quarry." },
            new Item { id = "flower", name = "bunch of wildflowers", plural = "bunches of wildflowers", section = Section.Found, sell = 6, buyers = new[] { "Frank", "Mary", "Gwen" }, about = "Picked in the meadows." },
            new Item { id = "grapes", name = "bunch of grapes", plural = "bunches of grapes", section = Section.Found, sell = 10, buyers = new[] { "Ridge Vineyard", "Market Hall Fruit", "Frank", "Mary", "Gus", "Elise" }, about = "Picked in the rows at Ridge Vineyard, ripe in summer and fall." },
            new Item { id = "kelp", name = "strand of kelp", plural = "strands of kelp", section = Section.Found, sell = 3, buyers = new[] { "Mary" }, about = "From the sea city; mer-horses love it." },
            // From the sea bed with the scuba set (B1524). The four sea gems also pay gems when found; none of them is in the gem mine.
            new Item { id = "seaweed", name = "bunch of seaweed", plural = "bunches of seaweed", section = Section.Found, sell = 6, buyers = new[] { "Mary", "Frank", "Gus" }, about = "From the sea bed." },
            new Item { id = "sanddollar", name = "sand dollar", plural = "sand dollars", section = Section.Found, sell = 8, buyers = new[] { "Gwen", "Gary" }, about = "From the sea bed." },
            new Item { id = "seaglass", name = "piece of sea glass", plural = "pieces of sea glass", section = Section.Found, sell = 6, buyers = new[] { "Gwen", "Jade" }, about = "Old glass worn smooth by the sea." },
            new Item { id = "oldcoin", name = "old gold coin", plural = "old gold coins", section = Section.Found, sell = 20, buyers = new[] { "Jade", "Ben" }, about = "Spilled from a pot on the sea bed." },
            new Item { id = "redcoral", name = "sprig of red coral", plural = "sprigs of red coral", section = Section.Found, sell = 18, buyers = new[] { "Jade", "Gwen" }, about = "Grows deep under the sea." },
            new Item { id = "pearl", name = "pearl", plural = "pearls", section = Section.Found, sell = 30, buyers = new[] { "Jade" }, about = "A sea gem from an open oyster." },
            new Item { id = "blackpearl", name = "black pearl", plural = "black pearls", section = Section.Found, sell = 70, buyers = new[] { "Jade" }, about = "The rarest sea gem, from the deepest water." },
            new Item { id = "aquamarine", name = "aquamarine", plural = "aquamarines", section = Section.Found, sell = 35, buyers = new[] { "Jade" }, about = "A sea-blue gem from the sea bed." },
            new Item { id = "seaopal", name = "sea opal", plural = "sea opals", section = Section.Found, sell = 45, buyers = new[] { "Jade" }, about = "A gem of many colors from deep water." },
            // Salvage from the Sunken Ship by the sea city (B1536). Its boards go in with the fence boards.
            new Item { id = "brass", name = "piece of ship's brass", plural = "pieces of ship's brass", section = Section.Found, sell = 16, buyers = new[] { "Mark", "Ben", "Ethan" }, about = "A bell and fittings from the Sea Mare." },
            new Item { id = "china", name = "piece of old china", plural = "pieces of old china", section = Section.Found, sell = 14, buyers = new[] { "Gwen", "Ben" }, about = "Blue and white, and hardly chipped." },
            new Item { id = "silk", name = "bolt of silk", plural = "bolts of silk", section = Section.Found, sell = 40, buyers = new[] { "Ray", "Gwen" }, about = "Red silk with gold figures, from the ship's hold." },
            // Horse food.
            new Item { id = "treat", name = "horse treat", plural = "horse treats", section = Section.Horse, about = "Feed one to a horse." },
            new Item { id = "hayflake", name = "flake of hay", plural = "flakes of hay", section = Section.Horse, about = "Pack it at the barn; feed it on the trail." },
            new Item { id = "grainscoop", name = "scoop of grain", plural = "scoops of grain", section = Section.Horse, about = "Pack it at the barn; your horse eats it on the trail." },
            new Item { id = "waterjug", name = "water jug", plural = "water jugs", section = Section.Horse, about = "Fill it at the barn; your horse drinks it on the trail." },
            new Item { id = "mertreat", name = "mer treat", plural = "mer treats", section = Section.Horse, about = "For a mer-horse." },
            new Item { id = "carrot", name = "carrot", plural = "carrots", section = Section.Horse, about = "A little food; wild horses warm to you." },
            new Item { id = "sugar", name = "sugar cube", plural = "sugar cubes", section = Section.Horse, about = "A tiny reward; wild horses warm to you." },
            new Item { id = "sweetfeed", name = "scoop of sweet feed", plural = "scoops of sweet feed", section = Section.Horse, about = "Use the care button beside a horse." },
            new Item { id = "electrolytes", name = "electrolyte dose", plural = "electrolyte doses", section = Section.Horse, about = "Use the care button beside a horse." },
            new Item { id = "powergrain", name = "bag of power grain", plural = "bags of power grain", section = Section.Horse, about = "Fills a horse up and its sprint energy." },
            new Item { id = "mash", name = "energy mash", plural = "energy mashes", section = Section.Horse, about = "Full sprint energy, a little food." },
            new Item { id = "springwater", name = "bottle of spring water", plural = "bottles of spring water", section = Section.Horse, about = "Quenches a horse and calms it a little." },
            new Item { id = "goldenoats", name = "sack of golden oats", plural = "sacks of golden oats", section = Section.Horse, about = "Full food and water, and a faster horse for good." },
            new Item { id = "calmtea", name = "calm tea", plural = "calm teas", section = Section.Boosts, about = "A calmer horse for good." },
            new Item { id = "gallop", name = "gallop elixir", plural = "gallop elixirs", section = Section.Boosts, about = "15% faster gallop for 10 minutes." },
            new Item { id = "springstep", name = "spring-step elixir", plural = "spring-step elixirs", section = Section.Boosts, about = "Cleaner jumps for 10 minutes." },
            new Item { id = "tonic", name = "champion's tonic", plural = "champion's tonics", section = Section.Boosts, about = "Faster and cleaner jumps for 15 minutes." },
            new Item { id = "apple", name = "apple", plural = "apples", section = Section.Boosts, about = "For you: breath back and a quick jog." },
            new Item { id = "lemonade", name = "pink lemonade", plural = "pink lemonades", section = Section.Boosts, about = "For you: all your breath back." },
            // Supplies and tools bought in town.
            new Item { id = "boards", name = "fence board", plural = "fence boards", section = Section.Supplies, about = "For repairs." },
            new Item { id = "nails", name = "box of nails", plural = "boxes of nails", section = Section.Supplies, about = "For repairs." },
            new Item { id = "paint", name = "can of paint", plural = "cans of paint", section = Section.Supplies, about = "For repairs." },
            new Item { id = "set_jump", name = "jumping tack set", plural = "jumping tack sets", section = Section.Tack, about = "Burgundy close-contact set: a wider clean-jump window." },
            new Item { id = "set_barrel", name = "barrel tack set", plural = "barrel tack sets", section = Section.Tack, about = "Turquoise barrel set: quicker turns." },
            new Item { id = "set_dressage", name = "dressage tack set", plural = "dressage tack sets", section = Section.Tack, about = "Black dressage set: +3 points on a dressage test." },
            new Item { id = "set_race", name = "racing tack set", plural = "racing tack sets", section = Section.Tack, about = "Featherweight set: 5% faster at a gallop." },
            new Item { id = "set_champion", name = "champion show set", plural = "champion show sets", section = Section.Tack, about = "All four set lifts in one." },
            new Item { id = "pickaxe", name = "pickaxe", plural = "pickaxes", section = Section.Tools, about = "Chip crystals and mine gems." },
            new Item { id = "gempick", name = "diamond pickaxe", plural = "diamond pickaxes", section = Section.Tools, about = "Finds a gem at every gem-mine rock." },
            new Item { id = "hatchet", name = "hatchet", plural = "hatchets", section = Section.Tools, about = "Twice the firewood." },
            new Item { id = "can", name = "watering can", plural = "watering cans", section = Section.Tools, about = "Fill it at a pump or a trough." },
            new Item { id = "brush", name = "soft body brush", plural = "soft body brushes", section = Section.Tools, about = "Brushing cleans twice as much." },
            new Item { id = "mower", name = "push reel mower", plural = "push reel mowers", section = Section.Tools, about = "Mow the tall grass at home." },
            new Item { id = "scuba", name = "scuba set", plural = "scuba sets", section = Section.Tools, about = "Dive below the sea." },
            // From the Sunken Ship (B1536): one of each.
            new Item { id = "shipkey", name = "captain's key", plural = "captain's keys", section = Section.Keepsakes, about = "Opens the captain's chest in the Sunken Ship." },
            new Item { id = "shiplog", name = "log of the Sea Mare", plural = "logs of the Sea Mare", section = Section.Keepsakes, about = "\"Broke her back on the rocks in fog. All hands and all horses swam ashore. My chest stays; its key is in the bow.\"" },
            // Keepsakes from Gwen's Gifts and books from Ben's Books (B1421): bought once each and kept in the bag.
            new Item { id = "keep_figurine", name = "brass horse figurine", plural = "brass horse figurines", section = Section.Keepsakes, about = "A little brass horse from Gwen's Gifts." },
            new Item { id = "keep_print", name = "framed horse print", plural = "framed horse prints", section = Section.Keepsakes, about = "A horse grazing a summer meadow, framed in oak." },
            new Item { id = "keep_chime", name = "silver wind chime", plural = "silver wind chimes", section = Section.Keepsakes, about = "Rings softly in a breeze." },
            new Item { id = "keep_globe", name = "city snow globe", plural = "city snow globes", section = Section.Keepsakes, about = "Shake it and snow falls on the city's towers." },
            new Item { id = "keep_candle", name = "hay-scented candle", plural = "hay-scented candles", section = Section.Keepsakes, about = "Smells like a summer barn." },
            new Item { id = "keep_pendant", name = "silver horseshoe pendant", plural = "silver horseshoe pendants", section = Section.Keepsakes, about = "A lucky horseshoe on a fine chain, from Jade's Jewelers." },
            new Item { id = "keep_brooch", name = "gold horse-head brooch", plural = "gold horse-head brooches", section = Section.Keepsakes, about = "A horse's head in gold, from Jade's Jewelers." },
            new Item { id = "book_care", name = "horse care handbook", plural = "horse care handbooks", section = Section.Keepsakes, about = "Feeding, grooming, hooves and tack, from Ben's Books." },
            new Item { id = "book_breeds", name = "book of horse breeds", plural = "books of horse breeds", section = Section.Keepsakes, about = "Every breed in the country, with color plates." },
            new Item { id = "book_atlas", name = "atlas of the ranch country", plural = "atlases of the ranch country", section = Section.Keepsakes, about = "Maps of the roads, rivers and towns." },
            new Item { id = "book_city", name = "picture book of the city", plural = "picture books of the city", section = Section.Keepsakes, about = "The city's streets and landmarks in photographs." },
            // Westgate Mall (B1568): the Saddlery's special gear, and keepsakes from the other shops.
            new Item { id = "set_trail", name = "endurance tack set", plural = "endurance tack sets", section = Section.Tack, about = "Endurance set: your horse gets hungry and thirsty half as fast on a ride." },
            new Item { id = "set_allround", name = "all-round show set", plural = "all-round show sets", section = Section.Tack, about = "All-round set: half of every show set's lift." },
            new Item { id = "rug_stable", name = "fleece stable blanket", plural = "fleece stable blankets", section = Section.Tack, about = "Horses in their stalls get hungry a third slower." },
            new Item { id = "flybonnet", name = "fly bonnet", plural = "fly bonnets", section = Section.Tack, about = "Your horse grows a little calmer as you ride." },
            new Item { id = "trailboots", name = "set of trail hoof boots", plural = "sets of trail hoof boots", section = Section.Tack, about = "Sure grip on any ground: 3% faster at a gallop." },
            new Item { id = "toy_pony", name = "plush pony", plural = "plush ponies", section = Section.Keepsakes, about = "Soft, with a yarn mane." },
            new Item { id = "toy_rocker", name = "rocking horse", plural = "rocking horses", section = Section.Keepsakes, about = "White, with a red saddle and rockers." },
            new Item { id = "toy_train", name = "toy train", plural = "toy trains", section = Section.Keepsakes, about = "An engine and two cars that hook together." },
            new Item { id = "toy_kite", name = "box of kite and string", plural = "boxes of kite and string", section = Section.Keepsakes, about = "Red and yellow, with a long tail." },
            new Item { id = "phone_case", name = "horse phone case", plural = "horse phone cases", section = Section.Keepsakes, about = "A running horse on the back." },
            new Item { id = "headphones", name = "pair of headphones", plural = "pairs of headphones", section = Section.Keepsakes, about = "For music in the hay loft." },
            new Item { id = "trail_radio", name = "trail radio", plural = "trail radios", section = Section.Keepsakes, about = "Wind it up and it plays." },
            new Item { id = "ball_soccer", name = "soccer ball", plural = "soccer balls", section = Section.Keepsakes, about = "Black and white, for the yard." },
            new Item { id = "ball_basket", name = "basketball", plural = "basketballs", section = Section.Keepsakes, about = "For the hoop at the Sports Center." },
            new Item { id = "candle_rose", name = "rose candle", plural = "rose candles", section = Section.Keepsakes, about = "Smells like the garden in June." },
            new Item { id = "candle_lantern", name = "brass candle lantern", plural = "brass candle lanterns", section = Section.Keepsakes, about = "A candle behind glass." },
            new Item { id = "teapot", name = "blue teapot", plural = "blue teapots", section = Section.Keepsakes, about = "Enough for four cups." },
            new Item { id = "camera", name = "camera", plural = "cameras", section = Section.Keepsakes, about = "For pictures of your horses." },
            new Item { id = "photo_album", name = "photo album", plural = "photo albums", section = Section.Keepsakes, about = "Room for a whole ranch of pictures." },
            new Item { id = "art_city", name = "painting of the city", plural = "paintings of the city", section = Section.Keepsakes, about = "The towers at sunset, in a gold frame." },
            new Item { id = "paint_set", name = "paint set", plural = "paint sets", section = Section.Keepsakes, about = "Eight colors and a brush." },
            new Item { id = "guitar", name = "guitar", plural = "guitars", section = Section.Keepsakes, about = "For songs by the campfire." },
            new Item { id = "harmonica", name = "harmonica", plural = "harmonicas", section = Section.Keepsakes, about = "Small enough for a shirt pocket." },
            new Item { id = "record", name = "country record", plural = "country records", section = Section.Keepsakes, about = "Twelve songs about horses." },
            new Item { id = "sunglasses", name = "pair of sunglasses", plural = "pairs of sunglasses", section = Section.Keepsakes, about = "For long rides in the desert." },
            new Item { id = "binoculars", name = "pair of binoculars", plural = "pairs of binoculars", section = Section.Keepsakes, about = "For watching wild horses from far off." },
            new Item { id = "card_birthday", name = "birthday card", plural = "birthday cards", section = Section.Keepsakes, about = "A horse in a party hat." },
            new Item { id = "card_playing", name = "deck of cards", plural = "decks of cards", section = Section.Keepsakes, about = "With horses on the backs." },
            // The Lantern District (B1595): keepsakes from its shops.
            new Item { id = "lantern_red", name = "red paper lantern", plural = "red paper lanterns", section = Section.Keepsakes, about = "The kind that hangs over the lane, with a gold tassel." },
            new Item { id = "lantern_lotus", name = "lotus lantern", plural = "lotus lanterns", section = Section.Keepsakes, about = "A paper flower that floats with a candle in it." },
            new Item { id = "tea_tin", name = "tin of jasmine tea", plural = "tins of jasmine tea", section = Section.Keepsakes, about = "Green, with a gold rim." },
            new Item { id = "book_lantern", name = "book of lantern tales", plural = "books of lantern tales", section = Section.Keepsakes, about = "Old stories from the Lantern District." },
            new Item { id = "print_ink", name = "ink print of a horse", plural = "ink prints of a horse", section = Section.Keepsakes, about = "A galloping horse in a few brush strokes, on a scroll." },
            new Item { id = "pot_bowl", name = "blue glazed bowl", plural = "blue glazed bowls", section = Section.Keepsakes, about = "Thrown and fired in the Lantern District." },
            new Item { id = "pot_pony", name = "clay pony", plural = "clay ponies", section = Section.Keepsakes, about = "Fired red clay, small enough for a windowsill." },
            new Item { id = "candle_float", name = "set of floating candles", plural = "sets of floating candles", section = Section.Keepsakes, about = "Three candles for a bowl of water." },
            // The city's other counters (B1597).
            new Item { id = "bouquet", name = "bouquet of flowers", plural = "bouquets of flowers", section = Section.Keepsakes, about = "Roses and daisies tied with a ribbon, from the Market Hall." },
            // from the altar of the Standing Stones, one on the first sunrise of each season (World/Scripts/StoneMagic, B1692)
            new Item { id = "keep_stone_leaf", name = "leaf-carved stone", plural = "leaf-carved stones", section = Section.Keepsakes, about = "The Standing Stones left it in your hand on the first sunrise of spring." },
            new Item { id = "keep_stone_sun", name = "sun-carved stone", plural = "sun-carved stones", section = Section.Keepsakes, about = "The Standing Stones left it in your hand on the first sunrise of summer." },
            new Item { id = "keep_stone_horse", name = "horse-carved stone", plural = "horse-carved stones", section = Section.Keepsakes, about = "The Standing Stones left it in your hand on the first sunrise of fall." },
            new Item { id = "keep_stone_star", name = "star-carved stone", plural = "star-carved stones", section = Section.Keepsakes, about = "The Standing Stones left it in your hand on the first sunrise of winter." },
            new Item { id = "keep_wreath", name = "grapevine wreath", plural = "grapevine wreaths", section = Section.Keepsakes, about = "Wound from winter prunings at Ridge Vineyard, with a sprig of dried flowers." },
            new Item { id = "keep_barrel", name = "little oak barrel", plural = "little oak barrels", section = Section.Keepsakes, about = "A cooper's sample from Ridge Vineyard, small enough for a shelf." },
            new Item { id = "spice_tin", name = "tin of spices", plural = "tins of spices", section = Section.Keepsakes, about = "Seven spices around one little spoon." },
            new Item { id = "perfume", name = "bottle of perfume", plural = "bottles of perfume", section = Section.Keepsakes, about = "Lavender and hay, in cut glass, from Hartwell." },
            new Item { id = "keep_fossil", name = "ammonite fossil", plural = "ammonite fossils", section = Section.Keepsakes, about = "A stone spiral from an old sea, from the City Museum." },
        };

        /// <summary>Everything above, and the seeds, starter plants and crops of every garden plant (B1508).</summary>
        public static readonly Item[] All = Join();

        static Item[] Join()
        {
            var l = new List<Item>(Base);
            l.AddRange(Plants.Items());
            return l.ToArray();
        }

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
            s == Section.Crops ? "Crops" : s == Section.Found ? "Things you found" : s == Section.Horse ? "Horse food" : s == Section.Boosts ? "Boosts" : s == Section.Garden ? "Seeds and starter plants" : s == Section.Supplies ? "Supplies" : s == Section.Tack ? "Tack sets" : s == Section.Tools ? "Tools" : "Keepsakes";

        /// <summary>True when this shop owner (a first name, or a ShopDoor shop name) buys the item.</summary>
        public static bool Buys(string shop, Item it)
        {
            if (string.IsNullOrEmpty(shop) || it == null || !it.Sellable) return false;
            foreach (var b in it.buyers) if (shop.StartsWith(b)) return true;
            return false;
        }

        /// <summary>What a shop owner buys, in words. Garden crops are named by kind, not one by one.</summary>
        public static string BuyWords(string shop)
        {
            var names = new List<string>();
            foreach (var it in All) if (!it.grown && Buys(shop, it)) names.Add(it.plural);
            foreach (var (kind, words) in new[] { (Plants.Kind.Vegetable, "garden vegetables"), (Plants.Kind.Fruit, "berries and melons"), (Plants.Kind.Herb, "garden herbs"), (Plants.Kind.Flower, "cut flowers"), (Plants.Kind.Feed, "oats and alfalfa") })
                foreach (var it in All)
                    if (it.grown && Plants.Grown(it.id).kind == kind && Buys(shop, it)) { names.Add(words); break; }
            return string.Join(", ", names);
        }

        /// <summary>What a customer pays at the farm stand (B82): half again the shop price.</summary>
        public static int StandPrice(Item it) => it == null ? 0 : Mathf.Max(2, Mathf.RoundToInt(it.sell * 1.5f));

        public static int Count(string id) => RanchWallet.Count(id);

        /// <summary>Sells n of an item to a shop owner. Returns the note to show ("+30 coins").</summary>
        public static string Sell(Item it, int n)
        {
            n = Mathf.Min(n, Count(it.id));
            if (n <= 0) return "";
            RanchWallet.Add(it.id, -n);
            return RanchWallet.Earn(n * it.sell, 0);           // coins only: XP counts progress, not trade (B423)
        }
    }
}

