using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Economy
{
    /// <summary>
    /// The town shops' full lists (backlog B420) and the gem counter (B422). Takes over the Shop button at Mary's
    /// Treats, Gary's Tack Shop, Mark's Equipment and Frank's Garden Center through RanchShop.OpenSpecial (Rosa's,
    /// Juan's and Ray's keep their own screens). Three tabs: Buy (coins), Gems (better items paid in gems) and Sell
    /// (what that shop owner buys from your bag). The things are shown as picture cards, a page at a time (B426).
    ///
    /// Items RanchShop already sold keep their ids and prices, so the systems that read them (treats, repairs,
    /// mower, scuba, garden, tack room, auto-care, truck) work as before. What the new ones do is in Economy.Kit.
    /// Item list after the web version (web-3d-game/src/game/systems/shops.ts), less what has no game behind it yet.
    /// </summary>
    public class Store : MonoBehaviour
    {
        public class Entry
        {
            public string id, name, what, section;
            public int price, gems, pack = 1, level;
            public bool keeps;                     // bought once (a tool, set or upgrade)
            public int boost;                       // a dish eaten at once (Leo's Diner): seconds, kept to ourselves
            public string need;                    // shown only once this RanchStore int is 1 (mer treats)
        }

        static Entry C(string sec, string id, string name, string what, int price, int pack = 1, int level = 0, bool keeps = false) =>
            new Entry { section = sec, id = id, name = name, what = what, price = price, pack = pack, level = level, keeps = keeps };
        static Entry G(string sec, string id, string name, string what, int gems, int pack = 1, bool keeps = false) =>
            new Entry { section = sec, id = id, name = name, what = what, gems = gems, pack = pack, keeps = keeps };

        static readonly Dictionary<string, Entry[]> Lists = new Dictionary<string, Entry[]>
        {
            ["Mary"] = new[]
            {
                C("Treats", "treat", "Horse treats", "8 treats for a horse; wild horses learn to trust you", 28, 8),
                C("Treats", "carrot", "Bunch of carrots", "5 carrots: a little food, and wild horses warm to you", 10, 5),
                C("Treats", "sugar", "Sugar cubes", "8 cubes: a tiny reward, and wild horses warm to you", 9, 8),
                new Entry { section = "Treats", id = "mertreat", name = "Kelp crunch mer treats", what = "6 treats for a mer-horse", price = 30, pack = 6, need = "mer_owned" },
                C("Feed and water", "haybale", "Bale of hay, delivered", "a bale of hay taken straight to the hay stack in your barn", 10),
                C("Feed and water", "sweetfeed", "Sweet feed", "3 scoops: fills a horse up, keeps it fed longer and its sprints last longer for a while", 24, 3),
                C("Feed and water", "electrolytes", "Electrolyte water mix", "3 doses: quenches a horse fully and keeps it watered longer for a game day", 18, 3),
                C("Feed and water", "powergrain", "Power grain", "fills a horse up and gives it full sprint energy", 24),
                C("Feed and water", "mash", "Energy mash", "warm mash before a show: full sprint energy", 30, 1, 3),
                C("Feed and water", "springwater", "Spring water", "quenches a horse and calms it a little", 14),
                C("Boosts", "calmtea", "Calm tea", "a horse stays calmer for good: its sprints last longer", 26, 1, 4),
                C("Boosts", "gallop", "Gallop elixir", "your horse gallops 15% faster for 10 minutes", 40, 1, 5),
                C("Boosts", "springstep", "Spring-step elixir", "cleaner jumps for 10 minutes", 40, 1, 6),
                C("For you", "snack", "Trail snack", "you walk and run faster for 3 minutes", 20),
                C("For you", "apple", "Apple", "breath back and a quick step for a minute", 5),
                C("For you", "lemonade", "Pink lemonade", "all your breath back", 9),
                G("Gem treats", "goldenoats", "Golden oats", "full food and water, and the horse is faster for good", 2),
                G("Gem treats", "tonic", "Champion's tonic", "faster gallop and cleaner jumps for 15 minutes", 3),
            },
            ["Gary"] = new[]
            {
                C("Saddles and bridles", "tack_saddle_english", "English saddle", "close-contact saddle with a pad, leathers and irons", 120, keeps: true),
                C("Saddles and bridles", "tack_saddle_western", "Western saddle", "deep seat and horn for long rides", 150, keeps: true),
                C("Saddles and bridles", "tack_bridle_english", "English bridle", "black snaffle bridle with browband and noseband", 45, keeps: true),
                C("Saddles and bridles", "tack_bridle_western", "Western bridle", "brown headstall with split reins", 40, keeps: true),
                C("Saddles and bridles", "tack_pads", "Saddle pads", "navy and burgundy pads for the English saddle; a white one comes with it", 25, keeps: true),
                C("Saddles and bridles", "tack_halter", "Rope halter", "for leading and turnout; ride in a bridle", 10, keeps: true),
                C("Show sets", "set_jump", "Jumping set", "burgundy close-contact set: a wider clean-jump window", 120, 1, 2, true),
                C("Show sets", "set_barrel", "Barrel set", "turquoise barrel set: quicker turns", 140, 1, 4, true),
                C("Show sets", "set_dressage", "Dressage set", "black dressage set: +3 points on a dressage test", 160, 1, 5, true),
                C("Show sets", "set_race", "Racing set", "featherweight set: 5% faster at a gallop", 180, 1, 6, true),
                C("Grooming", "brush", "Soft body brush", "each brushing cleans twice as much", 60, keeps: true),
                G("Gem tack", "set_champion", "Champion show set", "every show set's lift in one: jumps, turns, dressage and speed", 8, keeps: true),
            },
            ["Mark"] = new[]
            {
                C("Repairs", "boards", "Fence boards", "6 boards for fixing fences, gates and the porch", 18, 6),
                C("Repairs", "nails", "Box of nails", "enough for one repair", 6),
                C("Repairs", "paint", "Can of paint", "white, red or green: for the fences, barn and house", 14),
                C("Tools", "mower", "Push reel mower", "mow the tall grass on the ranch; it grows back in 3 days", 10, keeps: true),
                C("Tools", "pickaxe", "Pickaxe", "chip crystals in the caves and mine gems in the gem mine", 60, keeps: true),
                C("Tools", "hatchet", "Hatchet", "twice the firewood from every pile", 40, keeps: true),
                C("Tools", "scuba", "Scuba set", "mask, fins and air tank: dive to the sea bed for seaweed, pearls and sea gems; look for the red and white buoys", 400, keeps: true),
                C("Ranch upgrades", "practicejumps", "Practice jumps", "three more jumps for the practice arena beside your pasture", 90, keeps: true),
                C("Ranch upgrades", "practicebarrels", "Practice barrels", "three barrels for the practice arena beside your pasture", 60, keeps: true),
                C("Ranch upgrades", "lights", "Barn yard lights", "lamps over the feed, water and wash spots, on at night", 120, keeps: true),
                C("Ranch upgrades", "mats", "Comfort stall mats", "horses in their stalls wake each day with full energy and a little calmer", 180, 1, 3, true),
                C("Ranch upgrades", "waterers", "Automatic waterers", "horses in their stalls get thirsty a third as fast", 220, 1, 4, true),
                C("Ranch upgrades", "autocare", "Stall auto-care machine", "feeds and waters every horse in its stall; set up in the barn's food room", 225, 1, 3, true),
                C("Ranch upgrades", "cart", "Horse cart", "your horse pulls it: unlocks the horse cart driver job at Union Station in the city", 300, 1, 1, true),
                C("Ranch upgrades", Ranch.RanchWing.First, "Barn wing", "four more box stalls with a covered walk, built onto the side of your barn: 10 stalls in all", 1500, 1, 5, true),
                C("Ranch upgrades", Ranch.RanchWing.Second, "Second barn wing", "another four box stalls, in a stable row behind your barn: 14 stalls in all", 2000, 1, 10, true),
                C("Ranch upgrades", "rig", "Heavy-duty pickup and two-horse trailer", "a dual-wheel truck that parks by your barn; load two horses and drive to any place you have found", 1800, 1, 4, true),
                G("Gem tools", "gempick", "Diamond pickaxe", "finds a gem at every gem-mine rock (works as a pickaxe too)", 4, keeps: true),
            },
            ["Frank"] = new[]
            {
                C("Horse feed", "haybale", "Bale of hay, delivered", "a bale of hay taken straight to the hay stack in your barn", 10),
                C("Horse feed", "treat", "Bunch of carrots", "3 treats for a horse", 12, 3),
                C("Tools", "can", "Watering can", "waters 6 garden beds; fill it at a pump or a trough", 15, keeps: true),
                C("Tools", "rake", "Garden rake", "rake an empty bed before planting: one more of every crop from it", 18, keeps: true),
                C("Tools", "nutrients", "Plant nutrients", "3 doses: feed a planted bed for two more of its crop", 12, 3),
                C("Tools", "fastgrow", "Fast-grow elixir", "a planted bed grows a day at once", 25),
                C("Tools", "biggrow", "Bigger-plant elixir", "a planted bed grows big plants: twice the crop", 30, 1, 3),
                G("Gem garden", "fastgrow", "Everbloom pack", "3 fast-grow elixirs", 2, 3),
            },
        };

        static Entry D(string id, string name, string what, int price, int boost) =>
            new Entry { section = "Hot from the kitchen", id = id, name = name, what = what, price = price, boost = boost };

        // Stores in the city and the two villages (world thread, B407-B409). Owen and Ida carry what Gary and Mary
        // carry; Greta and Diego keep a small mix; Leo's dishes are eaten at the counter.
        static Entry[] Pick(string owner, params string[] ids)
        {
            var l = new List<Entry>();
            foreach (var e in Lists[owner]) if (System.Array.IndexOf(ids, e.id) >= 0) l.Add(e);
            return l.ToArray();
        }

        static Store()
        {
            var frank = new List<Entry>(Plants.ForSale());                   // B1508: seeds, starter plants and fresh food
            frank.AddRange(Lists["Frank"]);
            Lists["Frank"] = frank.ToArray();
            Lists["Owen"] = Lists["Gary"];
            Lists["Ida"] = Pick("Mary", "treat", "carrot", "sugar", "sweetfeed", "electrolytes", "powergrain", "mash", "springwater", "calmtea", "gallop", "springstep", "goldenoats", "tonic");
            Lists["Leo"] = new[]
            {
                D("dish_pancakes", "Stack of pancakes", "three pancakes with butter and syrup", 12, 240),
                D("dish_burger", "Cheeseburger", "a big one, with everything on it", 15, 300),
                D("dish_chili", "Bowl of chili", "hot, with beans", 14, 270),
                D("dish_pie", "Slice of apple pie", "still warm", 10, 180),
                D("dish_cocoa", "Hot cocoa", "with whipped cream", 8, 120),
            };
            var greta = new List<Entry>(Pick("Mary", "treat", "carrot", "sweetfeed", "springwater", "apple"));
            greta.AddRange(Pick("Mark", "boards", "nails", "hatchet", "pickaxe"));
            greta.AddRange(Pick("Gary", "tack_halter", "brush"));
            greta.Add(D("dish_cocoa", "Hot cocoa", "with whipped cream", 8, 120));
            Lists["Greta"] = greta.ToArray();
            var diego = new List<Entry>(Pick("Mary", "treat", "sugar", "electrolytes", "springwater", "powergrain", "lemonade"));
            diego.AddRange(Pick("Mark", "boards", "nails", "pickaxe"));
            diego.AddRange(Pick("Gary", "tack_halter", "tack_bridle_western"));
            diego.Add(D("dish_chili", "Bowl of chili", "hot, with beans", 14, 270));
            Lists["Diego"] = diego.ToArray();
            // More city shops (world thread PR 236). Dishes are eaten at the counter, as at Leo's.
            Lists["Bea"] = new[] { D("dish_pie", "Slice of apple pie", "still warm", 10, 180), D("dish_pancakes", "Stack of pancakes", "three pancakes with butter and syrup", 12, 240), D("dish_cocoa", "Hot cocoa", "with whipped cream", 8, 120) };
            Lists["Cal"] = new[] { D("dish_cocoa", "Hot cocoa", "with whipped cream", 8, 120), D("dish_pancakes", "Breakfast pancakes", "with a side of fruit", 12, 240), D("dish_burger", "Club burger", "with fries", 15, 300) };
            var gus = new List<Entry>(Pick("Mary", "apple", "lemonade", "snack", "carrot", "sugar"));
            gus.Add(D("dish_chili", "Cup of chili", "from the deli counter", 14, 270));
            Lists["Gus"] = gus.ToArray();
            Lists["Vera"] = Pick("Mary", "electrolytes", "springwater", "calmtea", "sweetfeed", "goldenoats", "tonic");
            Lists["Finn"] = Pick("Gary", "brush", "tack_halter", "tack_martingale", "tack_pads");
            var jade = new List<Entry>                                       // B1421: jewelry for coins, gem pieces; Jade also buys crystals and shells
            {
                C("Jewelry", "keep_pendant", "Silver horseshoe pendant", "a lucky horseshoe on a fine chain, kept in your bag", 60, keeps: true),
                C("Jewelry", "keep_brooch", "Gold horse-head brooch", "a horse's head in gold, kept in your bag", 85, keeps: true),
            };
            jade.AddRange(Pick("Gary", "set_champion"));
            jade.AddRange(Pick("Mark", "gempick"));
            jade.AddRange(Pick("Mary", "goldenoats", "tonic"));
            Lists["Jade"] = jade.ToArray();
            // B1421: Gwen's Gifts sells gift packs that work like the shop items they hold, and keepsakes kept in the bag;
            // she still buys seashells and wildflowers. Ben's Books sells books, kept in the bag the same way.
            Lists["Gwen"] = new[]
            {
                C("Gifts for a horse", "treat", "Gift tin of horse treats", "12 treats for a horse; wild horses learn to trust you", 40, 12),
                C("Gifts for a horse", "sugar", "Box of sugar cubes", "16 cubes: a tiny reward, and wild horses warm to you", 16, 16),
                C("Gifts for a horse", "apple", "Basket of apples", "6 apples: breath back and a quick step for a minute", 26, 6),
                C("Keepsakes", "keep_figurine", "Brass horse figurine", "a little brass horse, kept in your bag", 45, keeps: true),
                C("Keepsakes", "keep_print", "Framed horse print", "a horse in a summer meadow, framed in oak", 35, keeps: true),
                C("Keepsakes", "keep_globe", "City snow globe", "shake it and snow falls on the city's towers", 30, keeps: true),
                C("Keepsakes", "keep_chime", "Silver wind chime", "rings softly in a breeze", 25, keeps: true),
                C("Keepsakes", "keep_candle", "Hay-scented candle", "smells like a summer barn", 12, keeps: true),
            };
            Lists["Ben"] = new[]
            {
                C("Books", "book_care", "Horse care handbook", "feeding, grooming, hooves and tack, kept in your bag", 20, keeps: true),
                C("Books", "book_breeds", "Book of horse breeds", "every breed in the country, with color plates", 30, keeps: true),
                C("Books", "book_atlas", "Atlas of the ranch country", "maps of the roads, rivers and towns", 25, keeps: true),
                C("Books", "book_city", "Picture book of the city", "the city's streets and landmarks in photographs", 18, keeps: true),
            };
            // Small-town shops (world thread B523): general stores stock Greta's list, the bakery Bea's, the diner Leo's,
            // the tack shop Gary's and the cafe Cal's.
            foreach (var n_ in new[] { "Hank", "Walt", "Ruth", "Earl", "Lou" }) Lists[n_] = Lists["Greta"];
            Lists["Hazel"] = Lists["Bea"];
            Lists["Dot"] = Lists["Leo"];
            Lists["Amos"] = Lists["Gary"];
            Lists["Pearl"] = Lists["Cal"];
            // The bigger world's towns (world thread B681/B683): Gull Harbor's fish market, Eastfield's general store
            // and feed store, Juniper Junction's general store and diner.
            foreach (var n_ in new[] { "Marge", "Nell", "Clem" }) Lists[n_] = Lists["Greta"];
            Lists["Otis"] = Lists["Ida"];
            Lists["Rhea"] = Lists["Leo"];
            Lists["Ada"] = Lists["Bea"];       // Fernhill, on the north road
            Lists["Wes"] = Lists["Gary"];
            Lists["Tess"] = Lists["Greta"];    // Sagebrush, on the mesa road
            Lists["Milo"] = Lists["Cal"];
            Lists["Hal"] = Lists["Greta"];     // Westport, on the west coast road (B1011)
            Lists["Opal"] = Lists["Greta"];
            Lists["Faye"] = Lists["Greta"];    // Willowmere, on the old sea bed (B1114)
            Lists["Lottie"] = Lists["Cal"];
            // Wild Oaks (B1920, B1921): Ethan's farrier shop and Elise's bakery on Main Street.
            Lists["Ethan"] = Lists["Finn"];
            Lists["Elise"] = Lists["Bea"];
            Westgate();
            LanternDistrict();
            Counters();
        }

        /// <summary>Westgate Mall (B1568; user: "nothing can be bought at them!", "the saddlery at the mall has special items for
        /// horses"): what each shop there sells, by the name on its LandmarkShop marker. The Saddlery's gear works on your
        /// horses (Economy.Kit). Boots, Shirts, Jeans and Hats open the clothes screen (Rider.Wardrobe).</summary>
        static void Westgate()
        {
            Entry Keep(string sec, string id, string name, string what, int price) => C(sec, id, name, what + ", kept in your bag", price, keeps: true);
            Entry Eat(string sec, string id, string name, string what, int price, int boost) { var e = D(id, name, what, price, boost); e.section = sec; return e; }
            void Sell(string shop, params Entry[][] parts)
            {
                var l = new List<Entry>();
                foreach (var p in parts) l.AddRange(p);
                Lists["Westgate " + shop] = l.ToArray();
            }
            Sell("Saddlery", new[]
            {
                C("Only at Westgate", "set_trail", "Endurance trail set", "light saddle and breastplate: your horse gets hungry and thirsty half as fast on a ride", 170, 1, 2, true),
                C("Only at Westgate", "set_allround", "All-round show set", "half of every show set's lift: speed, jumps, turns and dressage", 260, 1, 4, true),
                C("Only at Westgate", "trailboots", "Trail hoof boots", "four grippy boots: 3% faster at a gallop, on top of any tack set", 110, 1, 3, true),
                C("Only at Westgate", "flybonnet", "Fly bonnet", "keeps flies and noise out: your horse grows a little calmer as you ride", 55, keeps: true),
                C("Only at Westgate", "rug_stable", "Fleece stable blanket", "horses in their stalls stay warm and get hungry a third slower", 150, 1, 2, true),
            }, Pick("Gary", "tack_saddle_english", "tack_saddle_western", "tack_bridle_english", "tack_bridle_western", "tack_pads", "tack_halter", "brush", "set_champion"));
            Sell("Toys", new[]
            {
                Keep("Toys", "toy_pony", "Plush pony", "soft, with a yarn mane", 22),
                Keep("Toys", "toy_rocker", "Rocking horse", "white, with a red saddle and rockers", 65),
                Keep("Toys", "toy_train", "Toy train", "an engine and two cars that hook together", 38),
                Keep("Toys", "toy_kite", "Kite", "red and yellow, with a long tail", 16),
            });
            Sell("Books", Lists["Ben"]);
            Sell("Gifts", Lists["Gwen"]);
            Sell("Phones", new[]
            {
                Keep("Phones and sound", "phone_case", "Horse phone case", "a running horse on the back", 18),
                Keep("Phones and sound", "headphones", "Headphones", "for music in the hay loft", 45),
                Keep("Phones and sound", "trail_radio", "Trail radio", "wind it up and it plays", 35),
            });
            Sell("Sports", new[]
            {
                Keep("Balls", "ball_soccer", "Soccer ball", "black and white, for the yard", 15),
                Keep("Balls", "ball_basket", "Basketball", "for the hoop at the Sports Center", 18),
            }, Pick("Mark", "scuba", "practicejumps", "practicebarrels"));
            Sell("Candles", Pick("Gwen", "keep_candle"), new[]
            {
                Keep("Keepsakes", "candle_rose", "Rose candle", "smells like the garden in June", 14),
                Keep("Keepsakes", "candle_lantern", "Brass candle lantern", "a candle behind glass", 28),
            });
            Sell("Tea", new[] { Eat("Tea", "tea_iced", "Iced peach tea", "cold, with a slice of peach", 7, 120), Keep("Tea", "teapot", "Blue teapot", "enough for four cups", 26) }, Pick("Mary", "calmtea"));
            Sell("Photo", new[]
            {
                Keep("Cameras and pictures", "camera", "Camera", "for pictures of your horses", 80),
                Keep("Cameras and pictures", "photo_album", "Photo album", "room for a whole ranch of pictures", 20),
            }, Pick("Gwen", "keep_print"));
            Sell("Art", new[]
            {
                Keep("Art", "art_city", "Painting of the city", "the towers at sunset, in a gold frame", 48),
                Keep("Art", "paint_set", "Paint set", "eight colors and a brush", 24),
            }, Pick("Gwen", "keep_print", "keep_figurine"));
            Sell("Treats", Pick("Mary", "treat", "carrot", "sugar", "mertreat", "sweetfeed", "electrolytes", "springwater", "goldenoats"));
            Sell("Cafe", Lists["Cal"], Pick("Bea", "dish_pie"));
            Sell("Music", new[]
            {
                Keep("Music", "guitar", "Guitar", "for songs by the campfire", 95),
                Keep("Music", "harmonica", "Harmonica", "small enough for a shirt pocket", 20),
                Keep("Music", "record", "Country record", "twelve songs about horses", 15),
            });
            Sell("Optics", new[]
            {
                Keep("Eyewear", "sunglasses", "Sunglasses", "for long rides in the desert", 30),
                Keep("Eyewear", "binoculars", "Binoculars", "for watching wild horses from far off", 55),
            });
            Sell("Candy", new[]
            {
                Eat("Candy", "sweet_lolly", "Swirl lollipop", "red and white, on a stick", 4, 60),
                Eat("Candy", "sweet_choc", "Box of chocolates", "eight of them, all different", 16, 300),
            }, Pick("Mary", "sugar"));
            Sell("Cards", new[]
            {
                Keep("Cards", "card_birthday", "Birthday card", "a horse in a party hat", 4),
                Keep("Cards", "card_playing", "Deck of cards", "with horses on the backs", 9),
            });
            Sell("Pizza", new[] { D("dish_pizza", "Slice of pizza", "tomato, basil and melted cheese", 11, 210), D("dish_salad", "Garden salad", "crisp and green", 9, 180) }, Pick("Mary", "lemonade"));
            Sell("Tacos", new[] { D("dish_tacos", "Two tacos", "with beans, lettuce and salsa", 12, 220) }, Pick("Leo", "dish_chili"), Pick("Mary", "lemonade"));
            Sell("Noodles", new[] { D("dish_noodles", "Bowl of noodles", "in hot broth, with green onion", 13, 240), D("dish_salad", "Garden salad", "crisp and green", 9, 180) }, Pick("Mary", "lemonade"));
        }

        /// <summary>The Lantern District (B1595): what its eight shops sell, by the name on their LandmarkShop markers.</summary>
        static void LanternDistrict()
        {
            Entry Keep(string sec, string id, string name, string what, int price) => C(sec, id, name, what + ", kept in your bag", price, keeps: true);
            Entry Eat(string sec, string id, string name, string what, int price, int boost) { var e = D(id, name, what, price, boost); e.section = sec; return e; }
            void Sell(string shop, Entry[] own, params Entry[][] more)
            {
                var l = new List<Entry>(own);
                foreach (var p in more) l.AddRange(p);
                Lists["Lantern District " + shop] = l.ToArray();
            }
            Entry[] Mall(string shop, params string[] ids) => Pick("Westgate " + shop, ids);
            Sell("Lanterns", new[]
            {
                Keep("Lanterns", "lantern_red", "Red paper lantern", "like the ones over the lane, with a gold tassel", 24),
                Keep("Lanterns", "lantern_lotus", "Lotus lantern", "a paper flower that floats with a candle in it", 20),
            }, Mall("Candles", "candle_lantern"));
            Sell("Tea House", new[]
            {
                Eat("Tea", "tea_jasmine", "Bowl of jasmine tea", "hot, with a flower in it", 6, 110),
                Keep("Tea", "tea_tin", "Tin of jasmine tea", "green, with a gold rim", 15),
            }, Mall("Tea", "teapot"), Pick("Mary", "calmtea"));
            Sell("Noodles", new[] { Eat("Hot from the kitchen", "dish_dumplings", "Steamed dumplings", "six, in a bamboo basket", 12, 230) }, Mall("Noodles", "dish_noodles", "lemonade"));
            Sell("Books", new[]
            {
                Keep("Books and prints", "book_lantern", "Book of lantern tales", "old stories from the Lantern District", 22),
                Keep("Books and prints", "print_ink", "Ink print of a horse", "a galloping horse in a few brush strokes, on a scroll", 32),
            }, Pick("Ben", "book_breeds", "book_atlas", "book_city"));
            var herbs = new List<Entry>();                                   // the garden's herbs, as seeds and starter plants
            foreach (var e in Plants.ForSale())
                foreach (var h in new[] { "basil", "mint", "lavender", "chamomile" })
                    if (e.id.EndsWith(h)) { herbs.Add(e); break; }
            Sell("Herbs", Pick("Mary", "calmtea", "tonic", "electrolytes", "goldenoats"), herbs.ToArray());
            Sell("Pottery", new[]
            {
                Keep("Pottery", "pot_bowl", "Blue glazed bowl", "thrown and fired in the back of the shop", 28),
                Keep("Pottery", "pot_pony", "Clay pony", "fired red clay, small enough for a windowsill", 18),
            }, Mall("Tea", "teapot"));
            Sell("Cakes", new[]
            {
                Eat("Cakes and buns", "bun_sweet", "Sweet bean buns", "three, warm from the steamer", 9, 170),
                Eat("Cakes and buns", "cake_honey", "Honey cakes", "pressed in a flower mold", 11, 200),
            }, Mall("Candy", "sweet_lolly", "sugar"));
            Sell("Candles", new[] { Keep("Candles", "candle_float", "Floating candles", "three, for a bowl of water", 16) }, Mall("Candles", "keep_candle", "candle_rose", "candle_lantern"));
        }

        /// <summary>The city's other counters (B1597): the Market Hall's stalls, Hartwell department store, cafes, snack bars
        /// and gift stands, by the name on their LandmarkShop markers (Tools/world/build_landmarks.py COUNTERS). Hartwell's
        /// clothes, shoes and hats open the clothes screen (Rider.Wardrobe).</summary>
        static void Counters()
        {
            Entry Keep(string sec, string id, string name, string what, int price) => C(sec, id, name, what + ", kept in your bag", price, keeps: true);
            Entry Eat(string sec, string id, string name, string what, int price, int boost) { var e = D(id, name, what, price, boost); e.section = sec; return e; }
            void Sell(string shop, params Entry[][] parts)
            {
                var l = new List<Entry>();
                foreach (var p in parts) l.AddRange(p);
                Lists[shop] = l.ToArray();
            }
            Entry[] Mall(string shop, params string[] ids) => Pick("Westgate " + shop, ids);
            Entry[] Fresh(params string[] ids) { var l = new List<Entry>(); foreach (var id in ids) foreach (var e in Plants.ForSale()) if (e.id == "g_" + id) l.Add(e); return l.ToArray(); }
            Entry[] Grow(params string[] ids) { var l = new List<Entry>(); foreach (var e in Plants.ForSale()) foreach (var id in ids) if (e.id.EndsWith("_" + id) && !e.id.StartsWith("g_")) l.Add(e); return l.ToArray(); }
            var coffee = Eat("Hot drinks", "drink_coffee", "Cup of coffee", "hot, with cream", 6, 130);
            var popcorn = Eat("Snacks", "dish_popcorn", "Box of popcorn", "warm, with butter", 7, 120);
            var cocoa = Pick("Leo", "dish_cocoa");
            var cold = Pick("Mary", "lemonade");

            Sell("Market Hall Fruit", Pick("Mary", "apple"), Fresh("strawberry", "blueberry", "raspberry", "cantaloupe", "watermelon"));
            Sell("Market Hall Vegetables", Pick("Mary", "carrot"), Fresh("tomato", "cucumber", "pepper", "broccoli", "corn", "peas", "pumpkin"));
            Sell("Market Hall Flowers", new[] { Keep("Flowers", "bouquet", "Bouquet", "roses and daisies tied with a ribbon", 18) }, Grow("rose", "tulip", "sunflower", "daisy", "lily"));
            Sell("Market Hall Cheese", new[] { Eat("Fresh today", "food_cheese", "Wedge of cheese", "nutty, with a waxed rind", 10, 190) });
            Sell("Market Hall Bread", new[] { Eat("Fresh today", "food_bread", "Crusty loaf", "still warm from the oven", 7, 150) }, Pick("Bea", "dish_pie"));
            Sell("Market Hall Fish", new[] { Eat("Fresh today", "food_fish", "Smoked trout", "with a slice of lemon", 13, 240) });
            Sell("Market Hall Honey", new[] { Eat("Fresh today", "food_honey", "Jar of honey", "golden, from hives on the hills", 12, 220) }, Pick("Gwen", "keep_candle"));
            Sell("Market Hall Eggs", new[] { Eat("Fresh today", "food_eggs", "Boiled eggs", "three, with salt", 6, 140) });
            Sell("Market Hall Spices", new[] { Keep("Spices", "spice_tin", "Tin of spices", "seven spices around one little spoon", 22) }, Grow("rosemary", "thyme", "sage", "basil", "chives"));
            Sell("Market Hall Sausages", new[] { Eat("Fresh today", "food_sausage", "Grilled sausage", "in a roll, with mustard", 11, 230) });
            Sell("Market Hall Cafe", new[] { coffee }, cocoa, Pick("Bea", "dish_pie", "dish_pancakes"));

            // Ridge Vineyard's farm shop on the east ridge (B1685): the vineyard's own juice, jelly and cheese boards. It buys grapes.
            Sell("Ridge Vineyard Farm Shop", new[]
            {
                Eat("From the vineyard", "drink_grape", "Glass of grape juice", "pressed next door, cold from the cellar", 7, 150),
                Eat("From the vineyard", "food_grapeboard", "Cheese and grapes", "a wedge of cheese and a ripe bunch", 12, 230),
                Eat("From the vineyard", "food_grapejelly", "Bread and grape jelly", "a warm slice, thick with jelly", 8, 170),
                Keep("To take home", "keep_wreath", "Grapevine wreath", "wound from winter prunings, with dried flowers", 26),
                Keep("To take home", "keep_barrel", "Little oak barrel", "a cooper's sample for your shelf", 34),
            }, Pick("Mary", "apple", "carrot", "treat"));

            Sell("Hartwell Perfume", new[] { Keep("Perfume", "perfume", "Bottle of perfume", "lavender and hay, in cut glass", 55) }, Mall("Candles", "candle_rose"));
            Sell("Hartwell Jewelry", Pick("Jade", "keep_pendant", "keep_brooch"));
            Sell("Hartwell Gifts", Pick("Gwen", "keep_figurine", "keep_print", "keep_globe", "keep_chime"), Mall("Optics", "sunglasses"), Mall("Candy", "sweet_choc"));
            Sell("Hartwell Tea Room", Pick("Lantern District Tea House", "tea_jasmine"), Mall("Tea", "tea_iced"), Pick("Bea", "dish_pie"), Pick("Lantern District Cakes", "cake_honey"));

            Sell("Old Horseshoe Tavern", new[] { Eat("At the bar", "drink_rootbeer", "Mug of root beer", "cold, with a head of foam", 6, 120) }, Pick("Leo", "dish_chili", "dish_burger", "dish_pie"), cold);
            Sell("Park Cafe", new[] { coffee, Eat("Gelato", "dish_gelato", "Cup of gelato", "strawberry, pistachio and cream", 8, 150) }, cocoa, Pick("Bea", "dish_pie"));
            Sell("Arena Cafe", new[] { coffee }, cocoa, Pick("Cal", "dish_burger"), Pick("Mary", "snack", "apple"), cold);
            Sell("Cinema Refreshments", new[] { popcorn }, Mall("Candy", "sweet_choc", "sweet_lolly"), cold);
            Sell("Ice Rink Cocoa", cocoa, Pick("Bea", "dish_pie"));
            Sell("Pool Snack Bar", new[] { Eat("Gelato", "dish_gelato", "Cup of gelato", "strawberry, pistachio and cream", 8, 150) }, Mall("Tea", "tea_iced"), Mall("Pizza", "dish_pizza"), Pick("Mary", "snack"), cold);
            Sell("Sports Center Snacks", new[] { popcorn, Eat("Snacks", "food_sausage", "Hot dog", "in a roll, with mustard", 11, 230) }, Pick("Mary", "snack", "electrolytes"), cold);
            Sell("TV Tower Souvenirs", Pick("Gwen", "keep_globe"), Mall("Art", "art_city"), Mall("Optics", "binoculars"), Pick("Ben", "book_city"));
            Sell("Station Newsstand", Mall("Cards", "card_playing", "card_birthday"), Pick("Ben", "book_atlas", "book_city"), Mall("Candy", "sweet_lolly"), Pick("Mary", "snack"));
            Sell("Bus Terminal Coffee", new[] { coffee }, cocoa, Pick("Bea", "dish_pie"), Pick("Mary", "snack"));
            Sell("Museum Gift Shop", new[] { Keep("From the museum", "keep_fossil", "Ammonite fossil", "a stone spiral from an old sea", 34) }, Pick("Ben", "book_city", "book_breeds"), Pick("Lantern District Pottery", "pot_pony"));
            Sell("Lobby Cafe", new[] { coffee }, cocoa, Pick("Bea", "dish_pie", "dish_pancakes"));
            Sell("Lobby Bar", Mall("Tea", "tea_iced"), Pick("Cal", "dish_burger"), cold);
        }

        static string Owner(string shop) { int i = shop.IndexOf('\''); return i > 0 ? shop.Substring(0, i) : shop; }

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            RanchShop.OpenSpecial -= OpenFor;
            RanchShop.OpenSpecial += OpenFor;
        }

        static bool OpenFor(string shop)
        {
            if (shop == null || Instance == null || !Lists.ContainsKey(Owner(shop))) return false;
            if (ShopHours.Shut(shop)) return true;                  // B550: shops keep hours
            Instance.Open(shop);
            return true;
        }

        public static Store Instance { get; private set; }
        public static bool IsOpen => Instance != null && Instance.shop != null;

        RanchPlayer player;
        string shop;
        int tab;                         // 0 buy, 1 gems, 2 sell
        Vector3 openedAt;
        Vector2 scroll;
        int page;
        string aisle;                    // a long list is shown one section at a time (B1508)
        string said = "";
        float saidUntil;
        GUIStyle label, small, button, title, tabOn;

        void Awake()
        {
            Instance = this;
            player = GetComponent<RanchPlayer>();
            RanchPlayer.ExtraOver += Over;
        }

        void OnDestroy()
        {
            if (Instance == this) Instance = null;
            RanchPlayer.ExtraOver -= Over;
        }

        bool Over(Vector2 gui) => shop != null;

        /// <summary>CI stills: opens a shop's screen at one tab and section, or closes it with no name.</summary>
        public void ForStill(string name, int tab = 0, string aisle = null) { shop = name; this.tab = tab; this.aisle = aisle; page = 0; said = ""; }

        void Open(string name)
        {
            shop = name;
            tab = 0;
            page = 0;
            aisle = null;
            scroll = Vector2.zero;
            said = "";
            openedAt = transform.position;
            if (Backpack.Instance != null) Backpack.Instance.Close();
            if (player != null) player.Did("town");
        }

        void Update()
        {
            if (shop == null) return;
            if (player == null || player.Riding || (transform.position - openedAt).sqrMagnitude > 9f * 9f) shop = null;
        }

        static bool Owned(Entry e) => e.keeps && RanchWallet.Count(e.id) > 0;

        static Rect PanelRect()
        {
            float w = Mathf.Min(Ranch.RanchHud.PanelWidth(0.8f), GameScreen.height * 1.45f), h = GameScreen.height * 0.84f;
            return Ranch.RanchHud.Centered(w, h);
        }

        void Styles(int u)
        {
            if (label == null)
            {
                label = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleLeft, fontStyle = FontStyle.Bold, wordWrap = true };
                small = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.UpperLeft, wordWrap = true };
                title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
                tabOn = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold };
                tabOn.normal = tabOn.active;
            }
            label.fontSize = u; small.fontSize = Mathf.RoundToInt(u * 0.82f);
            title.fontSize = Mathf.RoundToInt(u * 1.25f); button.fontSize = u; tabOn.fontSize = u;
        }

        void OnGUI()
        {
            if (shop == null || RanchMap.IsOpen) return;
            int u = Mathf.Max(12, Ranch.RanchHud.FontBase / 34);
            Styles(u);
            GUI.depth = -12;
            Rect p = PanelRect();
            GUI.color = new Color(0f, 0f, 0f, 0.84f);
            Ranch.RanchHud.Shape(p, Texture2D.whiteTexture);
            GUI.color = Color.white;
            float pad = u * 0.9f, y = p.y + pad;
            string owner = Owner(shop);
            Ranch.RanchHud.Label(new Rect(p.x, y, p.width, u * 1.8f), shop, title);
            y += u * 2f;

            // Coins and gems, drawn as icons like the top of the screen.
            {
                float ih = u * 1.2f;
                string coins = RanchWallet.Coins.ToString(), gems = RanchWallet.Gems.ToString();
                float wc = label.CalcSize(new GUIContent(coins)).x + 4f, wg = label.CalcSize(new GUIContent(gems)).x + 4f;
                float total = ih * 2f + wc + wg + u * 2.4f, x = p.x + (p.width - total) / 2f;
                Ranch.RanchHud.Shape(new Rect(x, y, ih, ih), RanchHud.Coin); x += ih + u * 0.3f;
                Ranch.RanchHud.Label(new Rect(x, y, wc, ih), coins, label); x += wc + u * 1.5f;
                Ranch.RanchHud.Shape(new Rect(x, y, ih, ih), RanchHud.Gem); x += ih + u * 0.3f;
                Ranch.RanchHud.Label(new Rect(x, y, wg, ih), gems, label);
                y += ih + u * 0.6f;
            }

            // Tabs.
            bool sells = SellList(shop).Count > 0 || BuysAnything(shop);
            string[] tabs = sells ? new[] { "Buy", "Gems", "Sell" } : new[] { "Buy", "Gems" };
            float tw = Mathf.Min(u * 7f, (p.width - pad * 2f) / tabs.Length), tx = p.x + (p.width - tw * tabs.Length) / 2f;
            for (int i = 0; i < tabs.Length; i++)
            {
                GUI.color = i == tab ? Color.white : new Color(1f, 1f, 1f, 0.7f);
                if (Ranch.RanchHud.Button(new Rect(tx + i * tw, y, tw - u * 0.3f, u * 2f), tabs[i], i == tab ? tabOn : button)) { tab = i; scroll = Vector2.zero; page = 0; aisle = null; }
            }
            GUI.color = Color.white;
            y += u * 2.5f;

            var view = new Rect(p.x + pad, y, p.width - pad * 2f, p.yMax - u * 5.4f - y);
            if (tab == 2) DrawSell(view, u);
            else DrawBuy(view, u, Lists[owner], tab == 1);

            if (Time.time < saidUntil) Ranch.RanchHud.Label(new Rect(p.x + pad, p.yMax - u * 5.2f, p.width - pad * 2f, u * 2.2f), said, title);
            if (Ranch.RanchHud.Button(new Rect(p.x + p.width * 0.35f, p.yMax - u * 2.9f, p.width * 0.3f, u * 2.3f), "Close", button)) shop = null;
        }

        // Picture cards instead of rows of words (B426): each thing with its picture, name and price. Tapping a
        // picture tells what the thing does, in the line under the cards.
        void DrawBuy(Rect view, int u, Entry[] list, bool gems)
        {
            var items = new List<Entry>();
            foreach (var e in list)
            {
                if ((e.gems > 0) != gems) continue;
                if (e.need != null && RanchStore.GetInt(e.need, 0) != 1) continue;
                items.Add(e);
            }
            float top = u * 1.5f;
            Ranch.RanchHud.Label(new Rect(view.x, view.y, view.width, top), gems
                ? "Gems are rare: win them at championships, mine them with a pickaxe, or finish every task in a day. Tap a picture to see what it does."
                : "Tap a picture to see what it does.", small);
            if (items.Count == 0)          // B1421: never an empty screen with nothing to tap
            {
                Ranch.RanchHud.Label(new Rect(view.x, view.y + top * 2f, view.width, u * 4f), gems
                    ? "Nothing here is sold for gems. Look on the Buy tab."
                    : "Nothing here is sold for coins. Look on the Gems tab.", title);
                return;
            }
            top += Aisles(new Rect(view.x, view.y + top, view.width, u * 2f), items, u);
            var area = new Rect(view.x, view.y + top, view.width, view.height - top - u * 2.4f);
            Cards.Layout(area, items.Count, u, out int cols, out int rows);
            int per = cols * rows;
            Cards.Pager(new Rect(area.x, area.yMax + u * 0.3f, area.width, u * 2f), ref page, items.Count, per, u);
            for (int i = page * per; i < items.Count && i < (page + 1) * per; i++)
            {
                var e = items[i];
                bool owned = Owned(e), locked = e.level > 0 && RanchWallet.Level < e.level;
                bool afford = e.gems > 0 ? RanchWallet.Gems >= e.gems : RanchWallet.Coins >= e.price;
                int have = RanchWallet.Count(e.id);
                string line = (aisle != null ? "" : e.section) + (!e.keeps && have > 0 && e.id != "snack" && e.boost == 0 && e.id != "haybale" ? $"\nYou have {have}" : e.pack > 1 ? $"\nPack of {e.pack}" : "");
                line = line.TrimStart();
                string cost = e.gems > 0 ? $"{e.gems} gem{(e.gems > 1 ? "s" : "")}" : $"{e.price} coins";
                var cell = Cards.Cell(area, i - page * per, cols, rows);
                if (Ranch.RanchHud.Button(Cards.Picture(cell, line, cost, u), GUIContent.none, GUIStyle.none)) Say($"{e.name}: {e.what}.", 8f);
                if (Cards.Draw(cell, Ribbons.Icon(e.id), e.name, line, owned ? "Owned" : locked ? $"Level {e.level}" : cost, !owned && !locked && afford, u)) Buy(e);
            }
        }

        /// <summary>A long list (Frank's has over a hundred things) gets a row of buttons, one for each section, and keeps
        /// only the chosen section in the list. Returns the height the buttons took.</summary>
        float Aisles(Rect at, List<Entry> items, int u)
        {
            if (items.Count <= 30) return 0f;
            var names = new List<string>();
            foreach (var e in items) if (!names.Contains(e.section)) names.Add(e.section);
            if (aisle == null || !names.Contains(aisle)) aisle = names[0];
            int across = RanchHud.Narrow ? 4 : 8, lines = (names.Count + across - 1) / across;
            float gap = u * 0.3f, w = (at.width - gap * (across - 1)) / across;
            string pick = aisle;
            for (int i = 0; i < names.Count; i++)
            {
                bool on = names[i] == aisle;
                GUI.color = on ? Color.white : new Color(1f, 1f, 1f, 0.7f);
                if (Ranch.RanchHud.Button(new Rect(at.x + (i % across) * (w + gap), at.y + (i / across) * (at.height + gap), w, at.height), names[i], on ? tabOn : button)) pick = names[i];
            }
            GUI.color = Color.white;
            if (pick != aisle) { aisle = pick; page = 0; }
            items.RemoveAll(e => e.section != aisle);
            return lines * (at.height + gap) + gap;
        }

        static List<Goods.Item> SellList(string shop)
        {
            var l = new List<Goods.Item>();
            foreach (var it in Goods.All) if (Goods.Buys(shop, it) && Goods.Count(it.id) > 0) l.Add(it);
            return l;
        }

        static bool BuysAnything(string shop)
        {
            foreach (var it in Goods.All) if (Goods.Buys(shop, it)) return true;
            return false;
        }

        void DrawSell(Rect view, int u)
        {
            var items = SellList(shop);
            string buys = Goods.BuyWords(shop);
            float top = u * 1.5f;
            Ranch.RanchHud.Label(new Rect(view.x, view.y, view.width, top), items.Count == 0
                ? $"You have nothing {Owner(shop)} buys right now. {Owner(shop)} buys {buys}."
                : $"{Owner(shop)} buys {buys}. Tap a picture to sell one.", small);
            var area = new Rect(view.x, view.y + top, view.width, view.height - top - u * 2.4f);
            Cards.Layout(area, items.Count, u, out int cols, out int rows);
            int per = cols * rows;
            Cards.Pager(new Rect(area.x, area.yMax + u * 0.3f, area.width, u * 2f), ref page, items.Count, per, u);
            for (int i = page * per; i < items.Count && i < (page + 1) * per; i++)
            {
                var it = items[i];
                int n = Goods.Count(it.id);
                var cell = Cards.Cell(area, i - page * per, cols, rows);
                if (Ranch.RanchHud.Button(Cards.Picture(cell, "coins", "Sell", u), GUIContent.none, GUIStyle.none)) { Sell(it, 1); continue; }
                if (Cards.Draw(cell, Ribbons.Icon(it.id), $"{n} {Goods.Name(it, n)}", $"{it.sell} coins each", n > 1 ? $"Sell all  +{it.sell * n}" : $"Sell  +{it.sell}", true, u)) Sell(it, n);
            }
        }

        void Sell(Goods.Item it, int n)
        {
            string note = Goods.Sell(it, n);
            Say($"{Owner(shop)} buys {n} {Goods.Name(it, n)}.  {note}");
            if (player != null) player.Did("sell");
        }

        void Say(string s, float secs = 4f) { said = s; saidUntil = Time.time + secs; }

        void Buy(Entry e)
        {
            if (e.id == "haybale")   // B551: delivered to the barn, not carried
            {
                if (HayDelivery.Room <= 0) { Say("Your barn's hay stack is full."); return; }
                if (!RanchWallet.Spend(e.price)) { Say("Not enough coins."); return; }
                HayDelivery.Deliver(1);
                Say($"A bale of hay is on its way to your barn. Room for {HayDelivery.Room} more.");
                return;
            }
            if (e.id == Ranch.RanchWing.Second && RanchWallet.Count(Ranch.RanchWing.First) == 0) { Say("Build the first barn wing before the second."); return; }
            if (e.gems > 0 ? !RanchWallet.SpendGems(e.gems) : !RanchWallet.Spend(e.price)) { Say(e.gems > 0 ? "Not enough gems." : "Not enough coins."); return; }
            if (e.boost > 0) { RanchWallet.BoostUntil = Mathf.Max(RanchWallet.BoostUntil, Time.time + e.boost); Say("That hit the spot."); return; }
            if (e.id == "snack") { RanchWallet.BoostUntil = Time.time + 180f; Say("You feel quick on your feet."); return; }
            RanchWallet.Add(e.id, e.pack);
            string tip = e.id == "practicejumps" || e.id == "practicebarrels" ? "  Put them up with the buttons at your practice arena."
                : e.id == "cart" ? "  You can now be a horse cart driver: take the job on the Jobs page in the three-dot menu."
                : e.id == Ranch.RanchWing.First ? "  It is built. Stalls 7 to 10 are on the side of your barn."
                : e.id == Ranch.RanchWing.Second ? "  It is built. Stalls 11 to 14 are behind your barn."
                : e.id == "lights" ? "  The lamps come on at dusk."
                : Plants.IsSowable(e.id) ? "  Plant it in a garden bed in front of your ranch house."
                : Kit.IsSet(e.id) ? "  Open your bag and pick Ride in it." : "";
            Say("Bought: " + e.name + "." + tip);
        }
    }
}
