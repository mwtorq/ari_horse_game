using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// Town championships (B235). Every 2 to 5 game days one of the show
    /// events holds a championship: the jumping round, the race lap, the barrel round, the dressage test or cross-country. It opens at a set hour
    /// between 9 AM and 1 PM and stays open for six game hours. The notice board on the town plaza
    /// (RanchNoticeBoard) announces the next one. While it is open, any normal round at that venue is a
    /// championship entry; the three rival riders' results are fixed per championship. Placing pays once per
    /// championship (a better place later pays the difference). Prizes since B465: double a normal round, triple
    /// at the grand final every 21 game days (see PrizeCoins). Before that: 1st 250 coins and 5 gems, 2nd 100 coins and
    /// 1 gem, 3rd 40 coins. The schedule is worked out from a per-profile seed, so nothing but the seed and the
    /// best place reached is saved. The dressage test at the Dressage Arena (Backlog.DressageShow, B311) joined
    /// the rotation later: profiles that already had a schedule keep their announced championships, and
    /// dressage enters from the one after (key ranch_champ_dressage_from).
    /// Sits on the player (added by the scene builder).
    /// </summary>
    public class RanchChampionship : MonoBehaviour
    {
        public const float OpenHours = 6f;
        const float BoardReach = 7f;
        static readonly string[] Venues3 = { "jump", "race", "barrel" };
        static readonly string[] Venues4 = { "jump", "race", "barrel", "dressage" };
        static readonly string[] Venues5 = { "jump", "race", "barrel", "dressage", "cross" };

        /// <summary>Index of the first championship that can be cross-country (B1690), worked out as DressageFrom is:
        /// a profile that already had a schedule keeps the one announced.</summary>
        static int CrossFrom(int dressage)
        {
            int f = RanchStore.GetInt("ranch_champ_cross_from", -1);
            if (f >= 0) return f;
            f = 0;
            if (RanchStore.GetInt("ranch_champ_seed", 0) != 0)
            {
                int d = Today; float h = Hour;
                var old = new System.Collections.Generic.List<Event>();
                for (int i = 0; i < 100000; i++)
                {
                    var e = Make(i, old, i < dressage ? Venues3 : Venues4);
                    old.Add(e);
                    if (!e.Over(d, h)) { f = i + 1; break; }
                }
            }
            RanchStore.SetInt("ranch_champ_cross_from", f);
            return f;
        }

        /// <summary>Index of the first championship that can be dressage. Set once per profile: new profiles get
        /// it from the start, older ones from the championship after the one already announced.</summary>
        static int DressageFrom
        {
            get
            {
                int f = RanchStore.GetInt("ranch_champ_dressage_from", -1);
                if (f >= 0) return f;
                bool had = RanchStore.GetInt("ranch_champ_seed", 0) != 0;
                f = 0;
                if (had)
                {
                    // Walk the old three-venue schedule to the one open now or next, and keep it and the one after.
                    int d = Today; float h = Hour;
                    var old = new System.Collections.Generic.List<Event>();
                    for (int i = 0; i < 100000; i++)
                    {
                        var e = Make(i, old, Venues3);
                        old.Add(e);
                        if (!e.Over(d, h)) { f = i + 1; break; }
                    }
                }
                RanchStore.SetInt("ranch_champ_dressage_from", f);
                return f;
            }
        }
        static readonly string[] Rivals = { "Heather", "Arianna", "Liz", "Willow" };
        // Prizes (user, Dec 22, 2026; B465). A championship pays double a normal round at that show, and the
        // grand final, held every three game weeks at each show in turn, pays triple. The dressage final's set
        // test has its own prizes. The race never pays gems.
        static readonly int[] NoPrize = { 0, 0, 0, 0 };
        static readonly int[] RingCoins = { 50, 30, 10, 0 }, RingGems = { 5, 1, 0, 0 };          // jumping and dressage, a normal round
        static readonly int[] TimedCoins = { 30, 20, 10, 0 }, BarrelGems = { 1, 0, 0, 0 };       // barrels and the race
        static readonly int[] DressageFinalCoins = { 120, 90, 30, 0 }, DressageFinalGems = { 5, 3, 1, 0 };
        public const int FinalEvery = 21;          // game days

        /// <summary>Coins for a repeat round on the same day (user, Dec 22, 2026; B475): the second pays 80% of the
        /// first, the third 75%, and every one after that 70%. before = rounds already ridden that day.</summary>
        public static int RepeatPay(int coins, int before) => Mathf.RoundToInt(coins * (before <= 0 ? 1f : before == 1 ? 0.8f : before == 2 ? 0.75f : 0.7f));

        /// <summary>Set by DressageShow for a freestyle test (the rider's own choice of movements): at the dressage
        /// Grand Final that class pays 150 coins and 8 gems, 110 and 5, 75 and 2 (user, Dec 22, 2026; B476).</summary>
        public static bool FreestyleClass;
        static readonly int[] FreestyleCoins = { 150, 110, 75, 0 }, FreestyleGems = { 8, 5, 2, 0 };

        /// <summary>True while a dressage championship or Grand Final is open for entries.</summary>
        public static bool DressageOpen { get { var e = Current(); return e.venue == "dressage" && e.Open(Today, Hour); } }

        static int PrizeCoins(Event e, int place)
        {
            if (e.final && e.venue == "dressage") return (FreestyleClass ? FreestyleCoins : DressageFinalCoins)[place];
            bool ring = e.venue == "jump" || e.venue == "dressage" || e.venue == "cross";
            return (ring ? RingCoins : TimedCoins)[place] * (e.final ? 3 : 2);
        }

        static int PrizeGems(Event e, int place)
        {
            if (e.final && e.venue == "dressage") return (FreestyleClass ? FreestyleGems : DressageFinalGems)[place];
            int[] gems = e.venue == "jump" || e.venue == "dressage" || e.venue == "cross" ? RingGems : e.venue == "barrel" ? BarrelGems : NoPrize;
            return gems[place] * (e.final ? 3 : 2);
        }

        /// <summary>"Championship", or "Grand Final" for the big one every three game weeks.</summary>
        public static string Title(Event e) => e.final ? "Grand Final" : "Championship";

        public struct Event
        {
            public int index, day;
            public float hour;
            public string venue;
            public bool final;          // the grand final, every three game weeks
            public bool Open(int d, float h) => d == day && h >= hour && h < hour + OpenHours;
            public bool Over(int d, float h) => d > day || (d == day && h >= hour + OpenHours);
        }

        RanchPlayer player;
        GUIStyle title, body, button;
        Transform board;
        float lookAt = 2f;
        bool nearBoard;                  // the notice is open
        bool noticeRead, pressed;         // closed until you walk away and come back; a tap that began on it
        Rect noticeAt;

        // ---------------------------------------------------------------- schedule

        static int Seed
        {
            get
            {
                int s = RanchStore.GetInt("ranch_champ_seed", 0);
                if (s == 0)
                {
                    s = Random.Range(1, int.MaxValue);
                    RanchStore.SetInt("ranch_champ_seed", s);
                    RanchStore.Flush();
                }
                return s;
            }
        }

        static uint Hash(int seed, int i, int salt)
        {
            unchecked
            {
                uint h = (uint)seed * 2654435761u ^ (uint)(i * 40503 + salt * 9176 + 17);
                h ^= h >> 15; h *= 2246822519u; h ^= h >> 13; h *= 3266489917u; h ^= h >> 16;
                return h;
            }
        }

        static readonly System.Collections.Generic.List<Event> cache = new System.Collections.Generic.List<Event>();
        static int cacheSeed;

        public static Event Get(int index)
        {
            int first = DressageFrom;                 // before Seed, which makes a seed for a new profile
            int cross = CrossFrom(first);
            int seed = Seed;
            if (seed != cacheSeed) { cache.Clear(); cacheSeed = seed; }
            if (cache.Count == 0) { dressageFirst = first; crossFirst = cross; }
            while (cache.Count <= index)
            {
                int i = cache.Count;
                cache.Add(Make(i, cache, i < dressageFirst ? Venues3 : i < crossFirst ? Venues4 : Venues5));
            }
            return cache[index];
        }

        static int dressageFirst, crossFirst;

        static Event Make(int i, System.Collections.Generic.List<Event> before, string[] venues)
        {
            int seed = Seed;
            int day = i == 0 ? 2 + (int)(Hash(seed, 0, 1) % 2u)                      // the first one on day 2 or 3
                             : before[i - 1].day + 2 + (int)(Hash(seed, i, 1) % 4u);   // then every 2 to 5 days
            // A different venue from the last one.
            int v = (int)(Hash(seed, i, 2) % (uint)venues.Length);
            if (i > 0 && venues[v] == before[i - 1].venue) v = (v + 1 + (int)(Hash(seed, i, 3) % (uint)(venues.Length - 1))) % venues.Length;
            var made = new Event { index = i, day = day, hour = 9f + Hash(seed, i, 4) % 5u, venue = venues[v] };
            // Every three game weeks the next one is the grand final, at each of the shows in turn.
            int round = day / FinalEvery, lastRound = i == 0 ? 0 : before[i - 1].day / FinalEvery;
            if (round > lastRound)
            {
                made.final = true;
                made.day = round * FinalEvery;
                made.hour = 10f;
                var turn = venues == Venues5 ? Venues5 : Venues4;
                made.venue = turn[(round - 1) % turn.Length];
            }
            return made;
        }

        static int Today => RanchClock.Instance != null ? RanchClock.Instance.day : 1;
        static float Hour => RanchClock.Instance != null ? RanchClock.Instance.hour : 8f;

        /// <summary>The championship that is open now, or else the next one to come.</summary>
        public static Event Current()
        {
            int d = Today; float h = Hour;
            for (int i = 0; i < 100000; i++)
            {
                var e = Get(i);
                if (!e.Over(d, h)) return e;
            }
            return Get(0);
        }

        /// <summary>The last championship that has closed, if any (index -1 when none has).</summary>
        public static Event Previous()
        {
            var c = Current();
            return c.index > 0 ? Get(c.index - 1) : new Event { index = -1 };
        }

        public static string VenueName(string v) => v == "jump" ? "Jumping" : v == "race" ? "Racetrack lap" : v == "dressage" ? "Dressage" : v == "cross" ? "Cross-country" : "Barrel racing";
        public static string VenuePlace(string v) => v == "jump" ? "the jump ring" : v == "race" ? "the racetrack" : v == "dressage" ? "the Dressage Arena" : v == "cross" ? "the Cross-Country Course" : "the barrel pen";
        static bool LowerWins(string v) => v != "jump" && v != "dressage" && v != "cross";

        public static string HourText(float h)
        {
            int hh = Mathf.FloorToInt(h) % 24;
            int h12 = hh % 12 == 0 ? 12 : hh % 12;
            return $"{h12} {(hh < 12 ? "AM" : "PM")}";
        }

        /// <summary>"Open now until 3 PM", "Today at 10 AM", "Tomorrow at 9 AM" or "Day 12 at 11 AM".</summary>
        public static string WhenText(Event e)
        {
            int d = Today;
            if (e.Open(d, Hour)) return "Open now until " + HourText(e.hour + OpenHours);
            if (e.day == d) return "Today, " + HourText(e.hour) + " to " + HourText(e.hour + OpenHours);
            if (e.day == d + 1) return "Tomorrow (day " + e.day + "), " + HourText(e.hour) + " to " + HourText(e.hour + OpenHours);
            return "Day " + e.day + " (in " + (e.day - d) + " days), " + HourText(e.hour) + " to " + HourText(e.hour + OpenHours);
        }

        /// <summary>The three rivals' results, best first: seconds for the race and barrels, points for jumping.</summary>
        public static void Field(Event e, out string[] names, out float[] marks)
        {
            int seed = Seed;
            names = new string[3]; marks = new float[3];
            int skip = (int)(Hash(seed, e.index, 5) % (uint)Rivals.Length);
            for (int k = 0, n = 0; k < Rivals.Length && n < 3; k++) if (k != skip) names[n++] = Rivals[k];
            for (int k = 0; k < 3; k++)
            {
                float r = (Hash(seed, e.index, 10 + k) % 1000u) / 1000f;
                // About a blue-ribbon ride for the winner, a little slower (or lower) for the others.
                if (e.venue == "race") marks[k] = 31.5f + r * 2.5f + k * 2.2f;
                else if (e.venue == "barrel") marks[k] = 42f + r * 3.5f + k * 3f;
                else if (e.venue == "dressage") marks[k] = Mathf.Round((76f - r * 6f - k * 4.5f) * 10f) / 10f;   // percent
                // Jumping pays a point for every two seconds left (RanchShow), for the entered riders too.
                else marks[k] = Mathf.Round((e.venue == "jump" ? 104f : 96f) - r * 12f - k * 12f);
            }
            System.Array.Sort(marks, names);
            if (!LowerWins(e.venue)) { System.Array.Reverse(marks); System.Array.Reverse(names); }
        }

        /// <summary>The riders and lap times of the race championship open now, or false when none is (RanchRace: they
        /// ride the race with you).</summary>
        public static bool RaceField(out string[] names, out float[] marks)
        {
            names = null; marks = null;
            var e = Current();
            if (e.venue != "race" || !e.Open(Today, Hour)) return false;
            Field(e, out names, out marks);
            return true;
        }

        static string Mark(string venue, float m) => venue == "jump" || venue == "cross" ? $"{m:0} points" : venue == "dressage" ? $"{m:0.0}%" : $"{m:0.0} s";

        static string PlaceText(int place) => place == 0 ? "1st" : place == 1 ? "2nd" : place == 2 ? "3rd" : "4th";

        static string Key(Event e) => "ranch_champ_place_" + e.index;
        /// <summary>Best place reached in this championship (0 = 1st), or -1 when not entered.</summary>
        public static int BestPlace(Event e) => RanchStore.GetInt(Key(e), 0) - 1;

        /// <summary>Every championship and grand final you placed 1st to 3rd in, oldest first, for the bag's Ribbons page (B1765).</summary>
        public static System.Collections.Generic.List<(int day, float hour, string what, int place, bool final)> Placed()
        {
            var list = new System.Collections.Generic.List<(int, float, string, int, bool)>();
            for (int i = 0, now = Current().index; i <= now; i++)
            {
                var e = Get(i);
                int place = BestPlace(e);
                if (place >= 0 && place < 3) list.Add((e.day, e.hour, RibbonName(e), place, e.final));
            }
            return list;
        }

        static string RibbonName(Event e) => Title(e) + ", " + (e.venue == "jump" ? "show jumping" : e.venue == "dressage" ? "dressage" : e.venue == "cross" ? "cross-country" : e.venue == "race" ? "racing" : "barrel racing");

        /// <summary>The first prize, for the poster.</summary>
        public static string FirstPrize(Event e) => PrizeText(e, 0);

        static string PrizeText(Event e, int place)
        {
            int coins = PrizeCoins(e, place), gems = PrizeGems(e, place);
            if (coins <= 0) return "no prize";
            return gems > 0 ? $"{coins} coins and {gems} gem{(gems > 1 ? "s" : "")}" : $"{coins} coins";
        }

        /// <summary>Called by RanchShow and RanchRace when a round ends. Returns a line for the result banner, or
        /// "" when no championship is open at that venue.</summary>
        public static string Report(string venue, float mark)
        {
            var e = Current();
            if (e.venue != venue || !e.Open(Today, Hour)) return "";
            Field(e, out string[] names, out float[] marks);
            bool lower = LowerWins(venue);
            int place = 0;
            foreach (float m in marks) if (lower ? m <= mark : m >= mark) place++;
            int before = BestPlace(e);
            string head = $"{Title(e)}: {PlaceText(place)} place.";
            if (place == 0) head = Title(e) + " won! 1st place.";
            else head += $"  {names[0]} leads with {Mark(venue, marks[0])}.";
            if (before >= 0 && place >= before)
                return head + (before < 3 ? $"  You already placed {PlaceText(before)}." : "  Try again while it is open.");
            int coins = PrizeCoins(e, Mathf.Min(place, 3)) - (before >= 0 ? PrizeCoins(e, Mathf.Min(before, 3)) : 0);
            int gems = PrizeGems(e, Mathf.Min(place, 3)) - (before >= 0 ? PrizeGems(e, Mathf.Min(before, 3)) : 0);
            if (place < 3)   // B427: the cup or ribbon goes in the bag
                Economy.Ribbons.Record(RibbonName(e), place, Mark(venue, mark), e.final ? 2 : 1);
            RanchStore.SetInt(Key(e), place + 1);
            string pay = coins > 0 ? RanchWallet.Earn(coins, 0) : "";
            if (gems > 0) pay += (pay.Length > 0 ? ", " : "") + RanchWallet.EarnGems(gems);
            RanchStore.Flush();
            return head + (pay.Length > 0 ? "  " + pay : place >= 3 ? "  Try again while it is open." : "");
        }

        // ---------------------------------------------------------------- notice board and HUD

        void Start() { player = GetComponent<RanchPlayer>(); RanchPlayer.ExtraOver += OverNotice; }
        void OnDestroy() { RanchPlayer.ExtraOver -= OverNotice; }

        bool OverNotice(Vector2 gui) => nearBoard && noticeAt.Contains(gui);

        /// <summary>Puts the notice away (user, Dec 28, 2026: "Can't ride horse or see any other options when horse is by town
        /// announcement board", "Should be able to click announcement board to get rid of it"; B1861). It opens again once you
        /// have walked away and come back.</summary>
        void CloseNotice() { noticeRead = true; nearBoard = false; pressed = false; }

        void Update()
        {
            if (board == null && Time.time > lookAt)
            {
                lookAt = Time.time + 10f;
                var b = RanchNoticeBoard.Instance;
                if (b != null) board = b.transform;
            }
            if (board == null) { nearBoard = false; return; }
            Vector3 d = board.position - transform.position; d.y = 0f;
            if (d.sqrMagnitude > (BoardReach + 3f) * (BoardReach + 3f)) noticeRead = false;
            // Riding past, it stays out of the way of the gait buttons; it opens once the horse stands.
            bool passing = player != null && player.Riding && player.Mount != null && player.Mount.Speed > 0.5f;
            nearBoard = !noticeRead && !passing && d.sqrMagnitude < BoardReach * BoardReach;
        }

        /// <summary>The notice text: the championship open now or next, the field and the prizes, and the last result.</summary>
        public static string Notice()
        {
            var e = Current();
            Field(e, out string[] names, out float[] marks);
            var sb = new System.Text.StringBuilder();
            sb.Append($"{VenueName(e.venue)} {Title(e)} at {VenuePlace(e.venue)}\n");
            if (e.final) sb.Append("The big one: held every three weeks, with triple prizes.\n");
            sb.Append(WhenText(e)).Append('\n');
            sb.Append($"Prizes: 1st {PrizeText(e, 0)}, 2nd {PrizeText(e, 1)}, 3rd {PrizeText(e, 2)}\n");
            sb.Append("Riders entered: ");
            for (int k = 0; k < 3; k++) sb.Append(k > 0 ? ", " : "").Append($"{names[k]} {Mark(e.venue, marks[k])}");
            sb.Append('\n');
            int best = BestPlace(e);
            if (best >= 0) sb.Append($"Your best so far: {PlaceText(best)} place\n");
            else if (e.Open(Today, Hour)) sb.Append("Ride to " + VenuePlace(e.venue) + " and start a round: it counts as your entry.\n");
            else sb.Append("When it opens, any round you ride there counts as your entry.\n");
            // The grand final is advertised well ahead.
            if (!e.final)
                for (int i = e.index + 1; i < e.index + 40; i++)
                {
                    var f = Get(i);
                    if (!f.final) continue;
                    sb.Append($"Coming: the {VenueName(f.venue)} Grand Final on day {f.day} (in {f.day - Today} days), triple prizes: 1st {PrizeText(f, 0)}\n");
                    break;
                }
            var p = Previous();
            if (p.index >= 0)
            {
                int pb = BestPlace(p);
                sb.Append($"Last: {VenueName(p.venue)} on day {p.day}, " + (pb == 0 ? "you won!" : pb > 0 ? $"you placed {PlaceText(pb)}." : "you did not ride."));
            }
            return sb.ToString();
        }

        void OnGUI()
        {
            GUI.depth = nearBoard ? -4 : 0;                   // an open panel is in front of the HUD, so nothing of it draws over the panel (B1431)
            if (RanchMap.IsOpen) return;
            if (title == null)
            {
                title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
                body = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.UpperLeft, wordWrap = true };
            }
            int u = Mathf.Max(13, Ranch.RanchHud.FontBase / 30);
            title.fontSize = Mathf.RoundToInt(u * 1.2f); body.fontSize = u;

            if (nearBoard)
            {
                if (button == null) button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter };
                button.fontSize = u;
                float bh = Mathf.Max(44f, Ranch.RanchHud.ButtonBase * 0.12f), text = u * 15.5f;
                float w = Mathf.Min(Ranch.RanchHud.PanelWidth(0.62f), GameScreen.height * 1.15f), h = text + bh + u * 0.6f;
                var safe = GameScreen.safeArea;
                var r = new Rect((GameScreen.width - w) / 2f, Mathf.Max(GameScreen.height - safe.yMax, Mathf.Min(GameScreen.height * 0.2f, GameScreen.height - safe.y - h)), w, h);
                noticeAt = r;
                GUI.color = new Color(0f, 0f, 0f, 0.62f);
                Ranch.RanchHud.Shape(r, Texture2D.whiteTexture);
                GUI.color = Color.white;
                Ranch.RanchHud.Label(new Rect(r.x, r.y + u * 0.4f, r.width, u * 1.8f), "Town bulletin board", title);
                Ranch.RanchHud.Label(new Rect(r.x + u, r.y + u * 2.4f, r.width - u * 2f, text - u * 2.6f), Notice(), body);
                float cw = Mathf.Min(r.width - u * 2f, bh * 3f);
                if (Ranch.RanchHud.Button(new Rect(r.center.x - cw / 2f, r.yMax - bh - u * 0.6f, cw, bh), "Close", button)) { CloseNotice(); return; }
                // A tap anywhere else on it closes it too.
                var ev = UnityEngine.Event.current;
                if (ev.type == EventType.MouseDown) pressed = r.Contains(ev.mousePosition);
                else if (ev.type == EventType.MouseUp)
                {
                    if (pressed && r.Contains(ev.mousePosition)) { ev.Use(); CloseNotice(); }
                    pressed = false;
                }
                return;
            }

            // While one is open, a small line under the coins says so.
            // Hidden while the three-dot list is open (user, Dec 31, 2026: "Hide championship announcement when ellipses menu
            // is shown", B2005): it moved up onto the coins, gems and clock, which then scattered off it.
            if (RanchHud.MenuOpen) return;
            var e = Current();
            if (e.Open(Today, Hour) && BestPlace(e) != 0)
            {
                string line = $"{VenueName(e.venue)} {Title(e)} open until {HourText(e.hour + OpenHours)} at {VenuePlace(e.venue)}";
                var lr = RanchHud.Row(line, title);          // its own row under the top bar, as tall as the wrapped words (B416)
                GUI.color = new Color(0f, 0f, 0f, 0.6f);
                Ranch.RanchHud.Label(new Rect(lr.x + 2f, lr.y + 2f, lr.width, lr.height), line, title);
                GUI.color = new Color(1f, 0.9f, 0.55f);
                Ranch.RanchHud.Label(lr, line, title);
                GUI.color = Color.white;
            }
        }
    }
}
