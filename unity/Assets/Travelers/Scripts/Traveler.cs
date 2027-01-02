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
        public string greeting, tip, about = "";
        internal string tipKey;     // the Tips entry ("Place|line"); the words are made when told (TipFrom)
        // TravelerRoads' state.
        public bool turning;
        public float turnAt, turnedAt = -100f;
        public bool talkedOnce;
        /// <summary>Evening camp (TravelerCamp): 0 not yet rolled, 1 wants to camp, 2 rides on.</summary>
        public int campRoll;
        // Memory (TravelerMemory): the seed every look roll comes from, the horse coat roll, and, for one you have
        // met before, what they remember of you.
        public int seed, coat;
        // The headwear Dress put on (Rider.Headwear kind and colors), for TravelerCamp.
        public string hat = "";
        public Color hatShell, hatTrim;
        public TravelerMemory.Known known;
        /// <summary>True when this one rode out as someone you met on an earlier day.</summary>
        public bool returning;
        public bool friendPrice, toldFriendPrice;
        // On the road: a hello as you pass, a rest now and then, a stretch at a trot.
        public float hailAgainAt, hailUntil, restAt, restUntil, trotAt, trotUntil;
        public string hail = "";
        public bool Resting => UnityEngine.Time.time < restUntil;

        public string Title => $"{name}, {kind}";

        static readonly string[] GirlNames = { "Maggie", "Mabel", "Clara", "Bess", "Hattie", "Iris", "Opal", "Lucy", "Elsie", "Tess", "Dora", "Lottie", "Wren", "Faye" };
        static readonly string[] BoyNames = { "Jed", "Roy", "Eli", "Cal", "Otis", "Clem", "Abe", "Silas", "Jasper", "Wade", "Ned", "Cyrus", "Rhett", "Luke" };
        internal static readonly string[] Kinds = { "peddler", "trail rider", "mail rider", "camp cook" };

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

        // News from the road (B790): each names a place on the map. Nothing about what lies under the sea, and
        // nothing about where any cave leads. "Place|line": the line is never said at or near that place (B1417), and
        // {way} becomes how far and which way it is from where you stand ("a long ride to the northeast").
        static readonly string[] Tips =
        {
            "Desert|The desert is {way}. Bring water for your horse.",
            "Tundra|The tundra is {way}. Pack something warm for the nights.",
            "City|The city is {way}. The roads there are good.",
            "|Wild herds graze out past the fences. Go slowly, and they may let you close.",
            "|There are caves by the roads if you know where to look. Some have crystals in them.",
            "Gem Mine|The Gem Mine is {way}. They say there are crystals deep inside.",
            "|If night catches you on the road, the homesteads will put you up.",
            "Town|Town has a bulletin board. The championships pay well.",
            "Forest|Herbs and mushrooms grow in the Forest, {way}. A cook will always buy them.",
            "Oasis|The Oasis is the only sweet water deep in the desert. Ride for it before noon.",
            "Desert Village|Desert Village folk trade at the Old Well. Mind the heat on the way.",
            "Red Rock Canyon|Red Rock Canyon is a sight. Walk your horse under the Stone Arch, not trot.",
            "Hoodoo Garden|Have you seen the Hoodoo Garden? Stone pillars taller than a barn.",
            "Hidden Falls|There's a waterfall at Hidden Falls, way down past the canyon. Worth the ride.",
            "Mesa Overlook|From the Mesa Overlook you can see half the canyon country at sunset.",
            "Canyon Camp|Canyon Camp keeps a fire going most nights. Good place to rest a horse.",
            "Winter Village|Winter Village is snug, but the road past Snowline Farm ices over early.",
            "Aurora Lookout|Some nights, late, the northern lights come out over Aurora Lookout. Winter is best.",
            "Frozen Lake|Folks skate on the Frozen Lake. I wouldn't take a horse onto it.",
            "Trapper's Cabin|The trapper at Trapper's Cabin knows the tundra better than anyone.",
            "Igloo Camp|Igloo Camp is out on the open snow, {way}. Pack a blanket for your horse.",
            "Mountain Pass|The Mountain Pass is steep. Rest your horse at the Mountain Hut on top.",
            "Logging Camp|The Logging Camp in the Pine Woods always needs wood hauled.",
            "Old Quarry|The Old Quarry, {way}, has good stone for the taking, if you can carry it.",
            "Castle Ruins|Castle Ruins sit {way}. Nobody's sure who built them.",
            "Mirror Lake|Mirror Lake is so still you can see the clouds in it. Lovely spot.",
            "Ranger Station|The rangers at the Ranger Station keep an eye on the northern woods.",
            "Fernhill|Fernhill has the friendliest folk in the north country.",
            "Lakeside Homestead|Lakeside Homestead sells fresh eggs, if you're passing that way.",
            "Gull Harbor|Gull Harbor is a fishing town on the northwest coast, {way}. Smells of salt.",
            "Point Lookout Light|The light at Point Lookout guides the boats home after dark.",
            "Saltmarsh|The Saltmarsh is boggy. Keep to the road there, or your horse sinks to the hocks.",
            "Driftwood Cove|Driftwood Cove is a fine beach for a gallop at low tide.",
            "Windmill Ridge|Windmill Ridge catches every breeze. Seabreeze Farm is close by.",
            "County Fairground|The County Fairground fills up for the shows. Get there early for a stall.",
            "Cross-Country Course|The Cross-Country Course has a water jump. Ride it slow the first time.",
            "Eastfield Orchard|Eastfield Orchard has apples in the fall. They let riders pick a few.",
            "Hilltop Lookout|From Hilltop Lookout you can see clear over the Hill Country.",
            "Covered Bridge|The Covered Bridge is the dry way over the river. Fisher's Bend is just past it.",
            "Juniper Junction Depot|Juniper Junction Depot is busy when the freight comes in.",
            "Juniper Ford|Juniper Ford is shallow most days, but don't cross it after a rain.",
            "River Valley|River Valley has the best grazing in the south. The horses love it there.",
            "Dry Creek Ford|Dry Creek Ford hardly has water in it till spring.",
            "Coyote Ranch|Coyote Ranch has a fine string of cow horses. Ask for the foreman.",
            "Sagebrush|Sagebrush is the last stop for water before the dry country.",
            "Copper Pond|Copper Pond is a cool place to water your horse on a hot day.",
            "Maple Ridge|Maple Ridge is pretty when the leaves turn. Red as a barn door.",
            "Pine Hollow|Pine Hollow is a quiet little place north of your ranch. Good bakery.",
            "Copper Creek|Copper Creek has a blacksmith who shoes a horse right.",
            "Bluebell|Bluebell is up by the Forest. The meadows there are full of flowers.",
            "Dry Wells|Dry Wells is a dusty stop {way}. Water your horse before.",
            "City Horse Market|The City Horse Market has horses from all over. Bring plenty of coins.",
            "Equestrian Center|The Equestrian Center in the city puts on grand shows.",
            "Beach|The Beach is up northwest of your ranch, on the sea. Shells wash up after a storm.",
            "Heather's Farm|Heather's Farm is north of town, and Liz's Farm south of it.",
            "Maxenne's Farm|Maxenne's Farm is out west, off the road to Westport. Six good horses in the barn.",
            "Alexis's Farm|Alexis's Farm is up north, on the way to the Ranger Station.",
            "Dressage Arena|The Dressage Arena and the Jump Ring are just east of town.",
            "Racetrack|The Racetrack is past the Jump Ring. Fast horses race there.",
        };

        static World.WorldMap map;

        /// <summary>Where a map place is (x, z) and how far around it counts as being there, from the world map.</summary>
        static bool PlaceAt(string name, out Vector2 at, out float reach)
        {
            at = Vector2.zero; reach = 0f;
            if (map == null) map = UnityEngine.Object.FindFirstObjectByType<World.WorldMap>(FindObjectsInactive.Include);
            if (map == null || map.places == null) return false;
            foreach (var pl in map.places)
                if (pl != null && (pl.name == name || pl.Shown == name))
                {
                    at = new Vector2(pl.x, pl.z);
                    reach = Mathf.Max(pl.r, 0f) + 220f;     // a region's own radius, and a little round any place
                    return true;
                }
            return false;
        }

        /// <summary>True when you stand at or close by the named place (unknown names count as far away).</summary>
        internal static bool AtPlace(string name, Vector3 you)
        {
            if (string.IsNullOrEmpty(name) || !PlaceAt(name, out var at, out float reach)) return false;
            return (new Vector2(you.x, you.z) - at).magnitude < reach;
        }

        /// <summary>How far and which way a place is from you, in words: "a long ride to the northeast" (north is +z).</summary>
        internal static string Way(string name, Vector3 you)
        {
            if (!PlaceAt(name, out var at, out float reach)) return "out there somewhere";
            return WayTo(new Vector3(at.x, 0f, at.y), you, reach - 220f);
        }

        /// <summary>How far and which way a spot is from you, in words; edge is how far its edge lies from the spot.</summary>
        internal static string WayTo(Vector3 spot, Vector3 you, float edge = 0f)
        {
            Vector2 d = new Vector2(spot.x - you.x, spot.z - you.z);
            float far = Mathf.Max(0f, d.magnitude - edge);      // to a region's edge, not its middle
            if (far < 150f) return "close by";
            string[] dirs = { "east", "northeast", "north", "northwest", "west", "southwest", "south", "southeast" };
            int k = Mathf.RoundToInt(Mathf.Atan2(d.y, d.x) / (Mathf.PI / 4f));
            string dir = dirs[((k % 8) + 8) % 8];
            if (far < 500f) return "just to the " + dir;
            if (far < 1400f) return "a short ride to the " + dir;
            if (far < 3200f) return "a good ride to the " + dir;
            return "a long ride to the " + dir;
        }

        /// <summary>Build check (B1417): no tip may be told at its own place. Logs "[Travelers] directions" lines with
        /// every tip as told in the middle of the city, on the ranch and in the desert.</summary>
        public static void CheckDirections()
        {
            var spots = new (string name, Vector3 at)[] { ("city", new Vector3(3450f, 0f, 3350f)), ("ranch", Vector3.zero), ("desert", new Vector3(-3150f, 0f, -3250f)) };
            int bad = 0;
            foreach (var sp in spots)
            {
                var told = new List<string>();
                foreach (var tip in Tips)
                {
                    string place = tip.Substring(0, tip.IndexOf('|'));
                    if (AtPlace(place, sp.at)) continue;
                    string line = tip.Substring(tip.IndexOf('|') + 1);
                    if (line.Contains("{way}")) told.Add(line.Replace("{way}", Way(place, sp.at)));
                }
                var t = new Traveler();
                for (int k = 0; k < 40; k++) { t.tipKey = null; TipFrom(t, sp.at); if (AtPlace(t.tipKey.Substring(0, t.tipKey.IndexOf('|')), sp.at)) bad++; }
                Debug.Log($"[Travelers] directions from the {sp.name}: " + string.Join(" / ", told));
            }
            Debug.Log($"[Travelers] directions check: {bad} tips told at their own place (want 0)");
        }

        /// <summary>A piece of news that suits where you stand: never about the place you're at, with its way from you
        /// filled in. Keeps the traveler's own tip when it still fits, so they don't change their story.</summary>
        internal static string TipFrom(Traveler t, Vector3 you)
        {
            string pick = t.tipKey;
            for (int k = 0; k < 24 && (string.IsNullOrEmpty(pick) || AtPlace(pick.Substring(0, pick.IndexOf('|')), you)); k++)
                pick = Fresh(Tips, recentTips, 12, n => UnityEngine.Random.Range(0, n));
            if (string.IsNullOrEmpty(pick) || AtPlace(pick.Substring(0, pick.IndexOf('|')), you)) pick = Tips[3];   // the wild herds
            t.tipKey = pick;
            int bar = pick.IndexOf('|');
            string line = pick.Substring(bar + 1);
            return line.Contains("{way}") ? line.Replace("{way}", Way(pick.Substring(0, bar), you)) : line;
        }

        // Who they are, by trade (said when you first talk): where they're headed or what they carry. {to} is a place.
        static readonly string[] PeddlerAbout =
        {
            "I'm bound for {to} with pots, pins and a little of everything.",
            "These saddlebags have been to {to} and back more times than I can count.",
            "I sell a bit here, a bit there. {to} is my next stop.",
            "Thread, buttons, horse treats. I carry it all to {to} and beyond.",
            "My old mule retired, so this horse carries the shop now. On to {to}.",
            "I buy cheap in the city and sell fair on the road. Heading for {to}.",
            "Folks out at {to} wait all month for my bags. Can't be late.",
        };
        static readonly string[] TrailRiderAbout =
        {
            "Just riding for the joy of it. I thought I'd see {to} today.",
            "I'm riding every road in the county this year. {to} is next.",
            "My horse needs the miles before the show season. Off to {to}.",
            "I've a bedroll and a canteen. That's all I need to reach {to}.",
            "Someone told me {to} is lovely this time of year. Going to see.",
            "I camp where night finds me. Tonight, maybe near {to}.",
            "I ride to clear my head. The road to {to} does it every time.",
        };
        static readonly string[] MailRiderAbout =
        {
            "I carry the mail. {to} is on my route today.",
            "Rain or shine, the letters go through. Next stop, {to}.",
            "I've a bag of letters for {to}, and they're waiting on me.",
            "Thirty miles a day on the mail route. {to} is next.",
            "This horse knows the mail route better than I do. On to {to}.",
            "A package for {to}, a postcard for the farms. Busy day.",
            "Folks run out to meet me at {to}. Mail day is a big day.",
        };
        static readonly string[] CookAbout =
        {
            "I cook for the work crews. They're out past {to} this week.",
            "Beans, biscuits and coffee for a road crew near {to}.",
            "My pots ride behind the saddle. The crew at {to} is hungry.",
            "I'm off to cook for the hands at {to}. Stew tonight.",
            "Got flour, salt and a skillet. Feeding a crew out by {to}.",
            "A good cook finds herbs along the road. I'm gathering on the way to {to}.",
            "The crew at {to} says my cornbread is the best in the county.",
        };
        static readonly string[] Destinations =
        {
            "Wild Oaks", "Pine Hollow", "Copper Creek", "Maple Ridge", "Dry Wells", "Bluebell", "Eastfield", "Juniper Junction",
            "Fernhill", "Sagebrush", "Gull Harbor", "Winter Village", "Desert Village", "the city", "the County Fairground",
            "Canyon Camp", "the Logging Camp", "Coyote Ranch", "Seabreeze Farm", "Lakeside Homestead", "Fisher's Bend",
            "Mirror Lake", "the Ranger Station", "the Mountain Hut", "Snowline Farm", "Hollis Farm", "Dawson Homestead",
        };

        /// <summary>The map's name for a destination as said ("the city" is City, "the Logging Camp" is Logging Camp).</summary>
        static string PlaceName(string said)
        {
            string n = said.StartsWith("the ") ? said.Substring(4) : said;
            return n == "city" ? "City" : n == "Wild Oaks" ? "Town" : n;      // the main town keeps the data name "Town" (B1478)
        }

        // The same line twice in a row on the roads is dull: each pick skips the last few that were said.
        static readonly List<string> recentTips = new List<string>(), recentHello = new List<string>(), recentAbout = new List<string>();

        /// <summary>A line from the pool that none of the last few travelers said.</summary>
        internal static string Fresh(string[] pool, List<string> recent, int keep, System.Func<int, int> next)
        {
            string pick = pool[next(pool.Length)];
            for (int k = 0; k < 8 && recent.Contains(pick); k++) pick = pool[next(pool.Length)];
            recent.Add(pick);
            while (recent.Count > keep) recent.RemoveAt(0);
            return pick;
        }

        /// <summary>Hello lines by time of day ("morning", "afternoon", "evening"), trade and season.</summary>
        internal static List<string> HelloPool(string part, string kind, Rider.Seasons.Season season)
        {
            var l = new List<string>
            {
                $"Good {part}! Fine day to be on the road.",
                "Well, hello there. Not many riders out this way.",
                $"Good {part} to you. That's a handsome horse you have.",
                "Hello! Always nice to meet another rider.",
                "Whoa there, easy. Hello, friend.",
            };
            if (part == "morning") l.AddRange(new[] { "Hello! I've been riding since first light.", "Morning! The dew's still on the grass.", "Early riser, are you? Me too." });
            else if (part == "afternoon") l.AddRange(new[] { "Afternoon! Half the day gone already.", "Good afternoon. Warm one, isn't it?", "Hello! Just stopped my horse for a breather." });
            else l.AddRange(new[] { "Evening! The light's going gold.", "Good evening. I hope to make camp before dark.", "Evening, friend. Long day in the saddle?" });
            switch (kind)
            {
                case "peddler": l.AddRange(new[] { "Hello, hello! Care to see my wares?", "Good day! A peddler's always glad of a customer." }); break;
                case "trail rider": l.AddRange(new[] { "Hello! Lovely country to ride through.", "Hi there. Out for a long ride myself." }); break;
                case "mail rider": l.AddRange(new[] { "Hello! Can't stay long, the mail won't wait.", "Hello! Rain or shine, the mail goes through." }); break;
                case "camp cook": l.AddRange(new[] { "Hello! Smell that? Coffee's in my saddlebag.", "Howdy! Hungry? I'm a cook, I always ask." }); break;
            }
            switch (season)
            {
                case Rider.Seasons.Season.Spring: l.AddRange(new[] { "Hello! The meadows are all coming green.", "Spring at last! My horse is full of beans." }); break;
                case Rider.Seasons.Season.Summer: l.AddRange(new[] { "Hello! Hot enough for you?", "Summer roads are dusty, but I love them." }); break;
                case Rider.Seasons.Season.Fall: l.AddRange(new[] { "Hello! Leaves are turning all along the road.", "Crisp air today. Good riding weather." }); break;
                case Rider.Seasons.Season.Winter: l.AddRange(new[] { "Brr! Hello there. Cold one today.", "Hello! My horse has his winter coat in." }); break;
            }
            return l;
        }

        /// <summary>A traveler for the road: a new stranger, or (known not null) someone you met on an earlier day,
        /// with the same name, trade, tack and look seed; what they carry, ask and say is new each day.</summary>
        public static Traveler Make(System.Random rng, TravelerHorse horse, TravelerMemory.Known known = null)
        {
            var t = new Traveler { horse = horse };
            t.girl = rng.Next(2) == 0;
            var names = t.girl ? GirlNames : BoyNames;
            t.name = names[rng.Next(names.Length)];
            // A name a townsperson or a traveler you know already has would be confusing: pick another.
            var knownNames = TravelerMemory.Names();
            for (int k = 0; k < 8 && (TravelerTalk.NameTaken(t.name) || knownNames.Contains(t.name)); k++) t.name = names[rng.Next(names.Length)];
            int roll = rng.Next(100);
            t.kind = roll < 34 ? Kinds[0] : roll < 68 ? Kinds[1] : roll < 84 ? Kinds[2] : Kinds[3];
            t.english = rng.Next(100) < 35;
            t.seed = rng.Next(1, 1000000);
            t.coat = rng.Next(64);
            if (known != null && known.kind >= 0 && known.kind < Kinds.Length && !string.IsNullOrEmpty(known.name))
            {
                t.girl = known.girl;
                t.name = known.name;
                t.kind = Kinds[known.kind];
                t.english = known.english;
                t.seed = known.seed;
                t.coat = known.coat;
                t.known = known;
                t.returning = true;
            }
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
            t.greeting = Fresh(HelloPool(part, t.kind, Rider.Seasons.Now).ToArray(), recentHello, 6, rng.Next);
            t.tipKey = Fresh(Tips, recentTips, 12, rng.Next);
            t.tip = t.tipKey.Substring(t.tipKey.IndexOf('|') + 1);
            var about = t.kind == "peddler" ? PeddlerAbout : t.kind == "trail rider" ? TrailRiderAbout : t.kind == "mail rider" ? MailRiderAbout : CookAbout;
            // Bound somewhere else than where they are now (B1417).
            Vector3 here = horse != null ? horse.transform.position : Vector3.zero;
            string to = Destinations[rng.Next(Destinations.Length)];
            for (int k = 0; k < 12 && AtPlace(PlaceName(to), here); k++) to = Destinations[rng.Next(Destinations.Length)];
            t.about = Fresh(about, recentAbout, 6, rng.Next).Replace("{to}", to);
            return t;
        }

        /// <summary>A plain, everyday outfit for the rider figure, in ranch colors, and English or Western boots to suit the tack.</summary>
        public void Dress()
        {
            var fig = horse != null ? horse.Rider : null;
            var app = fig != null ? fig.GetComponent<People.RiderAppearance>() : null;
            if (app == null) return;
            // Every look roll comes from the traveler's seed, so one who comes back on a later day looks the same:
            // clothes (which follow the season) from one stream, and hair, skin, hat, pack and face each from
            // their own, so a different season's shirt never changes the face.
            var r = new System.Random(seed);
            var body = new System.Random(seed ^ 0x5BD1E995);
            var faceRng = new System.Random(seed ^ 0x2C1B3C6D);
            // Dressed for the season: tees and light shirts in summer, sweaters and jackets in fall and winter.
            var season = Rider.Seasons.Now;
            string[] shirts =
                season == Rider.Seasons.Season.Summer ? new[] { "redPlaid", "bluePlaid", "chambrayShirt", "sageShirt", "blueOxford", "pinkOxford", "whiteTee", "navyTee", "forestTee", "skyTee", "blackTee", "roseTee", "sunflowerTee", "coralTee", "tealTee", "lavenderTee", "blackShirt" } :
                season == Rider.Seasons.Season.Winter ? new[] { "creamSweater", "oatmealSweater", "charcoalSweater", "navySweater", "forestSweater", "burgundySweater", "roseSweater", "mustardSweater", "denimJacket", "oliveJacket", "redJacket" } :
                season == Rider.Seasons.Season.Fall ? new[] { "greenFlannel", "redPlaid", "bluePlaid", "oatmealSweater", "denimJacket", "oliveJacket", "charcoalSweater", "mustardSweater", "burgundySweater", "chambrayShirt", "blackShirt" } :
                new[] { "redPlaid", "bluePlaid", "greenFlannel", "chambrayShirt", "sageShirt", "creamSweater", "roseSweater", "denimJacket", "blueOxford", "pinkOxford", "navySweater", "tealTee", "skyTee" };
            // Each trade leans to its own look: the mail rider in a plain blue or navy, the camp cook in plaid
            // and flannel, and on a cool day an English trail rider may wear a tweedy blazer.
            bool warm = season == Rider.Seasons.Season.Summer;
            if (kind == "mail rider" && r.Next(3) < 2)
                shirts = warm ? new[] { "blueOxford", "chambrayShirt", "navyTee", "skyTee" } : new[] { "navySweater", "denimJacket", "blueOxford", "chambrayShirt" };
            else if (kind == "camp cook" && r.Next(2) == 0)
                shirts = warm ? new[] { "redPlaid", "bluePlaid", "whiteTee", "greenFlannel" } : new[] { "redPlaid", "greenFlannel", "bluePlaid", "oatmealSweater" };
            else if (english && !warm && r.Next(4) == 0)
                shirts = new[] { "camelBlazer", "oliveJacket" };      // no charcoal blazer: by a campfire it read as a business suit (B2080)
            string[] westernPants = { "westernJeans", "indigoJeans", "brownJeans", "grayJeans", "lightJeans", "blackJeans", "westernJeans" };
            string[] englishPants = { "tanBreeches", "beigeBreeches", "grayBreeches", "navyBreeches", "englishJods", "blackBreeches", "chocolateBreeches", "oliveBreeches" };
            string[] westernBoots = { "longWesternBoots", "brownBoots", "tanBoots", "longWesternBoots" };
            string[] englishBoots = { "blackTallBoots", "shortEnglishBoots", "brownBoots", "blackTallBoots" };
            Pick(app, "shirt", shirts, r);
            Pick(app, "pants", english ? englishPants : westernPants, r);
            Pick(app, "shoes", english ? englishBoots : westernBoots, r);
            var hair = app.Choices("hair");
            if (hair.Count > 0) app.hair = hair[body.Next(hair.Count)];
            string[] colors = { "brown", "black", "blonde", "brown" };
            app.hairColor = colors[body.Next(colors.Length)];
            app.skin = body.Next(4) == 0 ? "black" : "white";
            app.Apply();
            // Worn in: the same shirt or jeans a shade lighter, darker, warmer or more faded than the next rider's.
            try { Wear(app, "shirt", app.shirt, r, 0.8f, 1.06f); Wear(app, "pants", app.pants, r, 0.76f, 1.1f); }
            catch (System.Exception e) { Debug.LogWarning("[Travelers] wear: " + e.Message); }
            // Headwear (Rider.Headwear): most English riders wear a helmet; many Western riders a felt hat.
            string hat = english ? (body.Next(100) < 85 ? "helmet" : "") : (body.Next(100) < 55 ? "western" : "");
            Color[] felts = { new Color(0.36f, 0.25f, 0.16f), new Color(0.62f, 0.5f, 0.34f), new Color(0.12f, 0.11f, 0.1f), new Color(0.78f, 0.72f, 0.6f) };
            Color[] shells = { new Color(0.08f, 0.08f, 0.09f), new Color(0.09f, 0.12f, 0.22f), new Color(0.3f, 0.22f, 0.15f) };
            Color shell = hat == "helmet" ? shells[body.Next(shells.Length)] : felts[body.Next(felts.Length)];
            Color trim = hat == "helmet" ? new Color(0.05f, 0.05f, 0.05f) : shell * 0.6f;
            // Loose hair stood out through the helmet's side (B2114): under one it is tied back, as riders wear it. Black or brown
            // hair goes with the darker skin.
            bool redo = app.skin == "black" && app.hairColor == "blonde";
            if (redo) app.hairColor = "black";
            if (hat == "helmet" && (app.hair == "long" || app.hair == "shortBob" || app.hair == "wavyLong" || app.hair == "wavyBob" || app.hair == "pigtails"))
            {
                string[] tied = { "ponytail", "braid", "bun" };
                string pick = tied[(seed & 0x7fffffff) % tied.Length];
                if (hair.Contains(pick)) { app.hair = pick; redo = true; }
            }
            if (redo) app.Apply();
            this.hat = hat; hatShell = shell; hatTrim = trim;      // kept so the camp can take a helmet off and put it back
            try { Rider.Headwear.Put(fig.gameObject, hat, shell, trim, hat == "helmet" ? 0.16f : 0.08f); }
            catch (System.Exception e) { Debug.LogWarning("[Travelers] hat: " + e.Message); }
            try { Rider.TallBoots.Fit(fig.gameObject); }          // tall boots tucked over the breeches, as on your rider
            catch (System.Exception e) { Debug.LogWarning("[Travelers] boots: " + e.Message); }
            // The load behind the saddle goes with the trade; the horse is a little bigger or smaller.
            try
            {
                Color[] leathers = { new Color(0.46f, 0.3f, 0.17f), new Color(0.36f, 0.23f, 0.13f), new Color(0.55f, 0.38f, 0.22f), new Color(0.3f, 0.2f, 0.13f) };   // saddle browns, lit like the saddle
                // Classic camp-blanket wools: oatmeal, barn red, navy, forest, mustard, rust, slate blue, cream.
                Color[] blankets = { new Color(0.72f, 0.64f, 0.5f), new Color(0.5f, 0.17f, 0.13f), new Color(0.2f, 0.26f, 0.42f), new Color(0.27f, 0.38f, 0.24f), new Color(0.64f, 0.49f, 0.21f), new Color(0.62f, 0.3f, 0.16f), new Color(0.38f, 0.46f, 0.56f), new Color(0.86f, 0.8f, 0.68f) };
                bool withBags = kind != "trail rider" || body.Next(3) == 0;
                bool withRoll = kind == "trail rider" || kind == "camp cook" || body.Next(2) == 0;
                // Leather that stands out from the coat: dark bags on red, gold and light horses, tan on dark ones.
                string cn = (horse.CoatName ?? "").ToLowerInvariant();
                bool darkCoat = cn.Contains("black") || cn.Contains("bay") || cn.Contains("brown") || cn.Contains("liver") || cn.Contains("seal");
                Color[] darkLeathers = { new Color(0.5f, 0.3f, 0.17f), new Color(0.44f, 0.27f, 0.16f), new Color(0.55f, 0.34f, 0.19f) };   // saddle brown: the darker ones came out near black under the leather picture (build 3710)
                Color[] tanLeathers = { new Color(0.78f, 0.57f, 0.36f), new Color(0.7f, 0.49f, 0.29f), new Color(0.84f, 0.65f, 0.43f) };
                var pickFrom = body.Next(4) == 0 ? leathers : darkCoat ? tanLeathers : darkLeathers;
                horse.Pack(withBags, withRoll, pickFrom[body.Next(pickFrom.Length)], blankets[body.Next(blankets.Length)]);
                horse.transform.localScale = Vector3.one * (0.95f + (float)body.NextDouble() * 0.09f);
            }
            catch (System.Exception e) { Debug.LogWarning("[Travelers] pack: " + e.Message); }
            try { Face(fig.gameObject, app, faceRng); }
            catch (System.Exception e) { Debug.LogWarning("[Travelers] face: " + e.Message); }
        }

        static readonly int BaseColor = Shader.PropertyToID("_BaseColor");
        static MaterialPropertyBlock faceBlock;

        /// <summary>Gives each traveler a face of their own on the shared rider body: a skin tone from a
        /// range around the two skin textures, a resting look (a small smile, raised or tired brows) from the
        /// rider's face shapes, a slightly wider or longer head, and a wider range of hair shades (auburn,
        /// light brown, dark blonde, some gray). All per renderer (property blocks), so materials stay shared.</summary>
        void Face(GameObject fig, People.RiderAppearance app, System.Random r)
        {
            faceBlock ??= new MaterialPropertyBlock();
            float F(float a, float b) => a + (float)r.NextDouble() * (b - a);
            // Skin tone: a multiply over the light or dark skin texture.
            Color[] light = { new Color(1f, 0.97f, 0.95f), new Color(1f, 0.93f, 0.86f), new Color(0.95f, 0.88f, 0.78f), new Color(0.88f, 0.76f, 0.63f), new Color(0.8f, 0.66f, 0.52f) };
            Color[] dark = { Color.white, new Color(1.12f, 1.05f, 0.98f), new Color(0.86f, 0.82f, 0.8f), new Color(1.22f, 1.1f, 1f) };
            var tones = app.skin == "black" ? dark : light;
            Color tone = tones[r.Next(tones.Length)];
            var skinMats = new HashSet<Material>();
            foreach (var s in app.skins) if (s.material != null) skinMats.Add(s.material);
            var face = new[] { "Face_Smile", "Face_BrowsUp", "Face_Sad" };
            // Resting look: most are pleasant, a few look tired from the road.
            bool tired = r.Next(5) == 0;
            float[] w = tired ? new[] { F(0f, 12f), F(22f, 45f), F(15f, 32f) } : new[] { F(22f, 62f), F(0f, 30f), 0f };
            // Face shape (Id_* shapes, travelers only): one pick from each pair of opposites, so no two look alike.
            var id = new Dictionary<string, float>();
            void One(float chance, float max, params string[] names) { if (r.NextDouble() < chance) id[names[r.Next(names.Length)]] = F(max * 0.45f, max); }
            One(0.9f, 100f, "Id_NoseWide", "Id_NoseNarrow");
            One(0.6f, 90f, "Id_NoseLong", "Id_NoseUp", "Id_NoseFlat");
            One(0.35f, 90f, "Id_NoseHump");
            One(0.9f, 100f, "Id_JawWide", "Id_JawNarrow");
            One(0.6f, 80f, "Id_ChinLong", "Id_ChinOut", "Id_ChinIn");
            One(0.2f, 80f, "Id_ChinCleft");
            One(0.8f, 100f, "Id_CheekFull", "Id_CheekBones", "Id_CheekLow");
            One(0.8f, 100f, "Id_LipsFull", "Id_LipsThin");
            One(0.4f, 80f, "Id_MouthWide", "Id_LipBowed");
            One(0.4f, 70f, "Id_MouthHigh", "Id_MouthLow");
            One(0.7f, 90f, "Id_BrowLow", "Id_BrowArch", "Id_BrowDown");
            One(0.3f, 80f, "Id_Dimples");
            if (tired || r.Next(4) == 0) id["Id_EyeBags"] = F(30f, 90f);   // weathered from the road
            One(0.6f, 100f, "Id_EyesUp", "Id_EyesDown", "Id_EyesHooded", "Id_EyesNarrow");
            One(0.6f, 100f, "Id_FaceFull", "Id_FaceLean");
            bool older = r.Next(3) == 0;                                     // one in three is past middle age
            if (older) { id["Id_Older"] = F(55f, 100f); if (!id.ContainsKey("Id_EyeBags")) id["Id_EyeBags"] = F(30f, 70f); }
            string[] ids = { "Id_NoseWide", "Id_NoseNarrow", "Id_NoseLong", "Id_NoseUp", "Id_NoseHump", "Id_NoseFlat", "Id_JawWide", "Id_JawNarrow",
                             "Id_ChinLong", "Id_ChinOut", "Id_ChinIn", "Id_ChinCleft", "Id_CheekFull", "Id_CheekBones", "Id_CheekLow", "Id_LipsFull",
                             "Id_LipsThin", "Id_MouthWide", "Id_LipBowed", "Id_MouthHigh", "Id_MouthLow", "Id_BrowLow", "Id_BrowArch", "Id_BrowDown",
                             "Id_Dimples", "Id_EyeBags", "Id_EyesUp", "Id_EyesDown", "Id_EyesHooded", "Id_EyesNarrow", "Id_Older", "Id_FaceFull", "Id_FaceLean" };
            foreach (var smr in fig.GetComponentsInChildren<SkinnedMeshRenderer>(true))
            {
                var im = smr.sharedMesh;
                if (im != null && im.blendShapeCount > 0)
                    foreach (var n in ids)
                    {
                        int k = im.GetBlendShapeIndex(n);
                        if (k >= 0) smr.SetBlendShapeWeight(k, id.TryGetValue(n, out var v) ? v : 0f);
                    }
                if (skinMats.Contains(smr.sharedMaterial))
                {
                    var c = smr.sharedMaterial.HasProperty(BaseColor) ? smr.sharedMaterial.GetColor(BaseColor) : Color.white;
                    smr.GetPropertyBlock(faceBlock);
                    faceBlock.SetColor(BaseColor, new Color(c.r * tone.r, c.g * tone.g, c.b * tone.b, c.a));
                    smr.SetPropertyBlock(faceBlock);
                }
                var m = smr.sharedMesh;
                if (m == null || m.blendShapeCount == 0) continue;
                for (int i = 0; i < face.Length; i++)
                {
                    int k = m.GetBlendShapeIndex(face[i]);
                    if (k >= 0) smr.SetBlendShapeWeight(k, w[i]);
                }
            }
            // Head shape: a touch wider, narrower, longer or rounder (hair and hat follow the head bone).
            var anim = fig.GetComponentInChildren<Animator>();
            var head = anim != null && anim.isHuman ? anim.GetBoneTransform(HumanBodyBones.Head) : null;
            if (head != null) head.localScale = new Vector3(F(0.96f, 1.04f), F(0.97f, 1.03f), F(0.97f, 1.03f));
            // Hair shade: a wider range than the three player colors; some men going gray.
            Color[] hair = { new Color(0.24f, 0.15f, 0.09f), new Color(0.15f, 0.09f, 0.055f), new Color(0.36f, 0.17f, 0.08f),
                             new Color(0.42f, 0.29f, 0.17f), new Color(0.035f, 0.03f, 0.028f), new Color(0.78f, 0.62f, 0.38f),
                             new Color(0.56f, 0.42f, 0.25f) };
            // Older travelers are often gray (men and women); a few younger men too.
            Color gray = new Color(0.5f, 0.48f, 0.45f), silver = new Color(0.72f, 0.71f, 0.69f);
            Color hc = older && r.Next(3) > 0 ? (r.Next(2) == 0 ? gray : silver) : !girl && r.Next(8) == 0 ? gray : hair[r.Next(hair.Length)];
            if (app.skin == "black" && !older && r.Next(3) > 0) hc = new Color(0.035f, 0.03f, 0.028f);
            // Brows go with the hair: darker under black hair, lighter and warmer or grayer under fair and gray hair.
            float lum = 0.3f * hc.r + 0.59f * hc.g + 0.11f * hc.b, top = Mathf.Max(hc.r, Mathf.Max(hc.g, hc.b), 0.01f);
            float bf = Mathf.Clamp(Mathf.Sqrt(lum / 0.17f), 0.45f, 1.9f);
            Color brow = Color.Lerp(Color.white, new Color(hc.r / top, hc.g / top, hc.b / top), 0.4f) * bf;
            brow.a = 1f;
            foreach (var smr in fig.GetComponentsInChildren<SkinnedMeshRenderer>(true))
            {
                bool isBrow = smr.name == "Eyebrows";
                if (!isBrow && !smr.name.StartsWith("Hair_")) continue;
                smr.GetPropertyBlock(faceBlock);
                Color bc = smr.sharedMaterial != null && smr.sharedMaterial.HasProperty(BaseColor) ? smr.sharedMaterial.GetColor(BaseColor) : Color.white;
                faceBlock.SetColor(BaseColor, isBrow ? new Color(bc.r * brow.r, bc.g * brow.g, bc.b * brow.b, bc.a) : hc);
                smr.SetPropertyBlock(faceBlock);
            }
            Debug.Log($"[Travelers] face {name}: {string.Join(" ", System.Linq.Enumerable.Select(id, kv => kv.Key.Substring(3) + " " + kv.Value.ToString("0")))}; skin {app.skin} tone {tone.r:0.00}/{tone.g:0.00}/{tone.b:0.00}, smile {w[0]:0}, brows {w[1]:0}, tired {w[2]:0}, hair {hc.r:0.00}");
        }

        static MaterialPropertyBlock wearBlock;

        /// <summary>Tints the worn meshes of one clothing pick by a small random shade (lighter or darker,
        /// a little warmer or cooler, a little faded toward gray), per renderer, so the shared materials stay
        /// as they are for the player and every other rider.</summary>
        static void Wear(People.RiderAppearance app, string category, string id, System.Random r, float lo, float hi)
        {
            wearBlock ??= new MaterialPropertyBlock();
            float v = lo + (float)r.NextDouble() * (hi - lo);
            float warm = ((float)r.NextDouble() - 0.5f) * 0.08f;
            float fade = (float)r.NextDouble() * 0.18f;
            var names = new HashSet<string>();
            foreach (var o in app.options) if (o.category == category && o.id == id) foreach (var m in o.meshes) names.Add(m);
            foreach (var rend in app.GetComponentsInChildren<Renderer>(true))
            {
                if (!names.Contains(rend.gameObject.name) || rend.sharedMaterial == null) continue;
                var mat = rend.sharedMaterial;
                Color c = mat.HasProperty(BaseColor) ? mat.GetColor(BaseColor) : Color.white;
                float g = c.grayscale;
                Color t = Color.Lerp(c, new Color(g, g, g, c.a), fade) * v;
                t.r *= 1f + warm; t.b *= 1f - warm; t.a = c.a;
                rend.GetPropertyBlock(wearBlock);
                wearBlock.SetColor(BaseColor, t);
                rend.SetPropertyBlock(wearBlock);
            }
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
