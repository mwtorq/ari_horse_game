using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Travelers
{
    /// <summary>
    /// Talking to a traveler on the road (B790), on foot or from the saddle. Near one, "Talk to (name)" stops them;
    /// they greet you in a speech bubble (HorseChapter.UiLook.SpeechBubble) and offer what they have:
    ///   Buy: road goods from their saddlebags (each traveler has a few, and only so many of each);
    ///   Sell: things you gathered, for more than a shop pays (a camp cook pays most);
    ///   Errand: carry a letter or parcel to a named person (that person pays you on delivery, any day after), or
    ///           bring them a few gathered things while they wait by the road (they wait until evening);
    ///   News: a tip about the land.
    /// Errands taken on show in the Tasks list (RanchQuests.MoreActive). A delivery is kept with your profile; a
    /// traveler's own errand ends when they ride on.
    /// </summary>
    public class TravelerTalk : MonoBehaviour
    {
        const float Reach = 7f, KeepTalking = 13f, HandReach = 4f;
        const string DeliveryKey = "trav_delivery";

        enum Panel { Main, Buy, Sell, Errand }

        public static Traveler Talking { get; private set; }
        /// <summary>Riders other systems put out (the city's riders): talkable like the travelers on the roads
        /// (Talk, Buy, Sell, News, Errand), but moved, held and released by their owner. Add on ride-out, remove and
        /// call Left(t) on release; hold the horse while Talking == t.</summary>
        public static readonly List<Traveler> Visitors = new List<Traveler>();
        static TravelerTalk instance;

        RanchPlayer player;
        Traveler near;
        Panel panel;
        readonly HorseChapter.UiLook.SpeechBubble bubble = new HorseChapter.UiLook.SpeechBubble();
        readonly HorseChapter.UiLook.SpeechBubble hailBubble = new HorseChapter.UiLook.SpeechBubble();
        Traveler hailing;

        /// <summary>A short hello in passing, by the time of day, the traveler's trade and the season; never the
        /// same as the last few hellos you heard.</summary>
        static string Hail(Traveler t, float hour)
        {
            var pick = new List<string> { "Howdy.", "Nice day for a ride.", "Fine horse you have there.", "Hello there.", "Safe travels.", "Afternoon, neighbor.", "Hi! Lovely road, this one." };
            if (hour < 10.5f) { pick.Clear(); pick.AddRange(new[] { "Morning!", "Good morning.", "Early start, same as me.", "Morning! Sun's barely up.", "Up with the roosters, are you?", "Good morning to you and your horse." }); }
            else if (hour >= 17f) { pick.Clear(); pick.AddRange(new[] { "Evening.", "Good evening.", "Getting on toward dark.", "Evening! Heading home?", "Nearly suppertime.", "Evening, friend. Ride safe in the dusk." }); }
            switch (t.kind)
            {
                case "peddler": pick.AddRange(new[] { "Wares for sale! Stop me anytime.", "Hello! Got a little of everything back here.", "Need anything? Just ask." }); break;
                case "trail rider": pick.AddRange(new[] { "Happy trails!", "Hello! Grand country for riding.", "Lovely day on the trail." }); break;
                case "mail rider": pick.AddRange(new[] { "Mail coming through!", "Hello! Can't stop, letters to deliver.", "The mail is on its way!" }); break;
                case "camp cook": pick.AddRange(new[] { "Howdy! Supper's on later.", "Hello! Hungry crews ahead.", "Smell that coffee? That's me." }); break;
            }
            switch (global::Rider.Seasons.Now)
            {
                case global::Rider.Seasons.Season.Spring: pick.AddRange(new[] { "Smell the blossoms?", "Spring's here at last!" }); break;
                case global::Rider.Seasons.Season.Summer: pick.AddRange(new[] { "Warm one today!", "Mind the heat, now." }); break;
                case global::Rider.Seasons.Season.Fall: pick.AddRange(new[] { "Pretty leaves this time of year.", "Crisp day for a ride." }); break;
                case global::Rider.Seasons.Season.Winter: pick.AddRange(new[] { "Cold one! Stay warm.", "Brr! Keep your horse moving." }); break;
            }
            // Someone you met on an earlier day knows you.
            if (t.returning)
            {
                string f = TravelerMemory.Friend();
                pick.Clear();
                pick.AddRange(new[] { $"Hello again, {f}!", $"Well, if it isn't {f}!", "Good to see you again!", $"There's a face I know. Hello, {f}!", "Fancy meeting you here again!" });
            }
            return Traveler.Fresh(pick.ToArray(), recentHails, 5, n => Random.Range(0, n));
        }

        /// <summary>What a traveler you met on an earlier day says when you talk to them first today: they know
        /// you, and remember an errand you did for them.</summary>
        static string MetBefore(Traveler t)
        {
            string f = TravelerMemory.Friend();
            string[] hello = { $"Good to see you again, {f}!", $"Well, hello again, {f}! It's {t.name}, remember?", $"{Cap(f)}! I hoped our trails would cross again.", $"Hello again, {f}. {t.name} the {t.kind}, back on the road." };
            string line = hello[Random.Range(0, hello.Length)];
            if (t.known != null && t.known.ErrandDone) line += " I haven't forgotten the help you gave me.";
            return $"{line} {t.about}".TrimEnd();
        }
        static readonly List<string> recentHails = new List<string>();

        /// <summary>What a traveler says when you talk to them again.</summary>
        static string Again(Traveler t)
        {
            string[] lines = { "Back again? What can I do for you?", "Hello again! Need something?", "Oh, it's you again. Good to see you.", "Still here? What can I do for you?", "Couldn't keep away, eh? What'll it be?" };
            return lines[Random.Range(0, lines.Length)];
        }

        static readonly List<string> recentCamp = new List<string>();

        /// <summary>An evening hello from a traveler camped by the road (TravelerCamp), by trade.</summary>
        static string CampHello(Traveler t)
        {
            var l = new List<string>
            {
                "Evening! Come and warm yourself by the fire.",
                "Good evening. I'm camping here tonight and riding on at first light.",
                "Evening, friend. Not much of a camp, but the fire's warm.",
                "Hello there! My horse and I are done riding for the day.",
                "Evening! Pull up a spot by the fire.",
                "Good evening. A fire, a bedroll and a grazing horse. What more does a rider need?",
            };
            switch (t.kind)
            {
                case "peddler": l.Add("Evening! The shop's still open, by firelight."); break;
                case "trail rider": l.Add("Evening! Nothing beats a night under the stars."); break;
                case "mail rider": l.Add("Evening. Even the mail stops when the sun goes down."); break;
                case "camp cook": l.Add("Evening! Coffee's on, if you'd like a cup."); break;
            }
            return Traveler.Fresh(l.ToArray(), recentCamp, 3, n => Random.Range(0, n));
        }

        static string CampInvite()
        {
            string[] lines = { "Sit by the fire a while.", "I'm camped here for the night.", "Warm yourself by the fire." };
            return lines[Random.Range(0, lines.Length)];
        }

        static string CampAgain()
        {
            string[] lines = { "Back by the fire? What can I do for you?", "Hello again! The fire's still going.", "Still out riding this late? Need something?" };
            return lines[Random.Range(0, lines.Length)];
        }

        readonly List<Rect> drawn = new List<Rect>(), last = new List<Rect>();
        GUIStyle button;
        float nearAt, peopleAt;
        // Delivery hand-in.
        Transform recipient;
        string recipientName = "";
        Transform thanksAt;
        float thanksUntil;

        static readonly List<People.PersonInfo> people = new List<People.PersonInfo>();

        void Awake()
        {
            instance = this;
            RanchQuests.MoreActive -= TaskLines;
            RanchQuests.MoreActive += TaskLines;
            RanchPlayer.ExtraOver -= OverGui;
            RanchPlayer.ExtraOver += OverGui;
        }

        void OnDestroy()
        {
            RanchQuests.MoreActive -= TaskLines;
            RanchPlayer.ExtraOver -= OverGui;
            if (instance == this) instance = null;
        }

        void Start() { player = FindFirstObjectByType<RanchPlayer>(); OpenMenus.Track(this, () => Talking != null && panel != Panel.Main); }

        // ------------------------------------------------------------------ saved delivery
        class Delivery { public string to, role, what, from; public int coins, xp; }

        static Delivery Carried()
        {
            string s = RanchStore.GetText(DeliveryKey, "");
            if (string.IsNullOrEmpty(s)) return null;
            var p = s.Split('|');
            if (p.Length < 6) return null;
            int.TryParse(p[4], out int coins);
            int.TryParse(p[5], out int xp);
            return new Delivery { to = p[0], role = p[1], what = p[2], from = p[3], coins = coins, xp = xp };
        }

        /// <summary>True while you carry a traveler's letter or parcel (one at a time).</summary>
        public static bool Carrying => Carried() != null;

        static void Carry(Delivery d)
        {
            RanchStore.SetText(DeliveryKey, d == null ? "" : $"{d.to}|{d.role}|{d.what}|{d.from}|{d.coins}|{d.xp}");
            RanchStore.Flush();
        }

        // ------------------------------------------------------------------ people
        static void FindPeople()
        {
            people.Clear();
            foreach (var p in FindObjectsByType<People.PersonInfo>(FindObjectsSortMode.None))
            {
                if (p == null || string.IsNullOrEmpty(p.displayName) || p.role == "background" || p.place == "underwater") continue;
                people.Add(p);
            }
        }

        /// <summary>True when a townsperson already has this name (travelers pick another).</summary>
        public static bool NameTaken(string name)
        {
            if (people.Count == 0) FindPeople();
            foreach (var p in people) if (p != null && p.displayName == name) return true;
            return false;
        }

        static string Where(People.PersonInfo p)
        {
            switch (p.place)
            {
                case "town": return "in Wild Oaks";
                case "ranch": return "at your ranch";
                case "farm_heather": return "at Heather's Farm";
                case "farm_arianna": return "at Arianna's Farm";
                case "farm_liz": return "at Liz's Farm";
                case "farm_willow": return "at Willow's Farm";
                case "farm_maxenne": return "at Maxenne's Farm";
                case "farm_alexis": return "at Alexis's Farm";
                case "dressage": return "at the dressage arena";
                case "jump": return "at the jump ring";
                case "racetrack": return "at the racetrack";
                case "barrel": return "at the barrel pen";
                case "cross": return "at the Cross-Country Course";
                case "city": return "in the city";
            }
            return string.IsNullOrEmpty(p.place) ? "" : "out at " + p.place.Replace('_', ' ');
        }

        // ------------------------------------------------------------------ tasks list
        static List<string> TaskLines()
        {
            var lines = new List<string>();
            var d = Carried();
            if (d != null) lines.Add($"Take {d.from}'s {d.what} to {d.to}{(string.IsNullOrEmpty(d.role) ? "" : ", " + d.role)}   {d.coins} coins, {d.xp} XP");
            var roads = TravelerRoads.Instance;
            var all = new List<Traveler>(Visitors);
            if (roads != null) all.AddRange(roads.Out);
            foreach (var t in all)
                {
                    var e = t.errand;
                    if (e == null || e.deliver || !e.accepted || e.done) continue;
                    var it = Economy.Goods.Get(e.item);
                    int have = Mathf.Min(RanchWallet.Count(e.item), e.need);
                    string what = it != null ? Economy.Goods.Name(it, e.need) : e.item;
                    lines.Add($"Bring {e.need} {what} to {t.name} on the road, by {RanchClock.HourText(e.until)}  ({have}/{e.need})   {e.coins} coins, {e.xp} XP");
                }
            return lines;
        }

        /// <summary>A traveler rode on: their errand (not a delivery you carry) ends with them.</summary>
        public static void Left(Traveler t)
        {
            if (Talking == t) Talking = null;
            if (instance != null && instance.near == t) instance.near = null;
            if (instance != null && instance.hailing == t) instance.hailing = null;
        }

        // ------------------------------------------------------------------ update
        void Update()
        {
            if (player == null) { player = FindFirstObjectByType<RanchPlayer>(); return; }
            var roads = TravelerRoads.Instance;
            Vector3 me = player.transform.position;
            if (Talking != null)
            {
                var h = Talking.horse;
                if (h == null || !h.gameObject.activeInHierarchy || Flat(TravelerCamp.Where(Talking) - me).magnitude > KeepTalking) Close();
            }
            if (roads != null)
            {
                // Each traveler stops for whoever stands in the way or talks to them, and waits by the road for an errand.
                float hour = RanchClock.Instance != null ? RanchClock.Instance.hour : 12f;
                foreach (var t in roads.Out)
                {
                    var h = t.horse;
                    if (h == null) continue;
                    Vector3 gap = Flat(me - h.transform.position);
                    bool blocked = gap.magnitude < 5.5f && Vector3.Dot(gap.normalized, h.transform.forward) > 0.4f;
                    var e = t.errand;
                    bool waiting = Waits(t, hour);
                    if (e != null && !e.deliver && e.accepted && !e.done && hour >= e.until) { e.accepted = false; e.done = true; }
                    // Two riding together stop together: for a talk with either, an errand either waits on, and
                    // whatever stops the one in front (its rests and turns are the pair's).
                    var lead = roads.LeaderOf(t);
                    var mate = roads.PartnerOf(t);
                    bool mateTalk = mate != null && Talking == mate;
                    bool mateWait = mate != null && Waits(mate, hour);
                    var pace = lead ?? t;
                    bool resting = pace.Resting;
                    bool leadHeld = lead != null && lead.horse != null && lead.horse.hold;
                    // Camping (TravelerCamp): the horse stands tied by the camp and grazes.
                    bool camped = TravelerCamp.Holds(t);
                    h.hold = pace.turning || Talking == t || mateTalk || blocked || waiting || mateWait || resting || leadHeld || camped;
                    h.graze = ((waiting || mateWait || resting) && Talking != t && !blocked) || TravelerCamp.IsUp(t);
                    // Passing you: down to a walk, a look your way, and a hello the first time (then not for a while).
                    float dist = Flat(me - TravelerCamp.Where(t)).magnitude;
                    h.easy = dist < 20f;
                    if (h.Look != null) h.Look.target = dist < 24f ? player.transform : null;
                    if (dist < 13f && Talking == null && Time.time >= t.hailAgainAt && Time.time >= thanksUntil)
                    {
                        t.hailAgainAt = Time.time + 120f;
                        t.hailUntil = Time.time + 3.5f;
                        t.hail = Hail(t, hour);
                        hailing = t;
                        hailBubble.Say(t.hail);
                    }
                }
            }
            if (Time.time < nearAt) return;
            nearAt = Time.time + 0.2f;
            near = null;
            if (Talking == null)
            {
                float best = Reach;
                var all = new List<Traveler>(Visitors);
                if (roads != null) all.AddRange(roads.Out);
                foreach (var t in all)
                {
                    if (t.horse == null) continue;
                    float d = Mathf.Min(Flat(t.horse.transform.position - me).magnitude, Flat(TravelerCamp.Where(t) - me).magnitude);
                    if (d < best) { best = d; near = t; }
                }
            }
            // Carrying a letter: the person it is for, when you are beside them and they are out.
            recipient = null;
            var del = Carried();
            if (del != null)
            {
                if (Time.time >= peopleAt || people.Count == 0) { peopleAt = Time.time + 30f; FindPeople(); }
                foreach (var p in people)
                {
                    if (p == null || p.displayName != del.to) continue;
                    if (!People.PersonWander.IsAround(p.displayName)) continue;
                    if (Flat(p.transform.position - me).magnitude <= HandReach) { recipient = p.transform; recipientName = p.displayName; }
                }
            }
        }

        static Vector3 Flat(Vector3 v) { v.y = 0f; return v; }

        /// <summary>True while a traveler waits by the road for things you said you would bring.</summary>
        static bool Waits(Traveler t, float hour)
        {
            var e = t.errand;
            return e != null && !e.deliver && e.accepted && !e.done && hour < e.until;
        }

        void Open(Traveler t)
        {
            Talking = t;
            panel = Panel.Main;
            bool camped = TravelerCamp.IsUp(t);
            string intro = t.talkedOnce ? (camped ? CampAgain() : Again(t))
                         : t.returning ? (camped ? $"{MetBefore(t)} {CampInvite()}" : MetBefore(t))
                         : $"{(camped ? CampHello(t) : t.greeting)} I'm {t.name}, a {t.kind}. {t.about}".TrimEnd();
            if (!t.talkedOnce)
            {
                // Remember this meeting (TravelerMemory); from the third one on, a friend's price: 10% off.
                int today = RanchClock.Instance != null ? RanchClock.Instance.day : 1;
                try { TravelerMemory.Met(t, today); }
                catch (System.Exception ex) { Debug.LogWarning("[Travelers] memory: " + ex.Message); }
                if (t.known != null && t.known.met >= TravelerMemory.FriendAfter && !t.friendPrice)
                {
                    t.friendPrice = true;
                    foreach (var o in t.stock) o.price = Mathf.Max(1, Mathf.RoundToInt(o.price * 0.9f));
                }
            }
            t.talkedOnce = true;
            var e = t.errand;
            if (e != null && !e.deliver && e.accepted && !e.done) intro = $"Any luck with the {Economy.Goods.Name(Economy.Goods.Get(e.item), e.need)}?";
            bubble.Say(intro);
        }

        void Close()
        {
            Talking = null;
            panel = Panel.Main;
        }

        // ------------------------------------------------------------------ drawing
        float H => Mathf.Max(44f, RanchHud.ButtonBase * 0.12f);

        int rows, rowsLast = 1;

        Rect Slot(int row, float widthInH = 2.6f)
        {
            float h = H;
            rows = Mathf.Max(rows, row + 1);
            // The column starts where the Talk button sits, and moves up when the list is long, so the last row
            // stays above the bottom quarter of the screen (the move pad) on an upright phone (B707 sizes).
            float top = GameScreen.height * 0.42f + h * 1.25f;
            float bottom = GameScreen.height - RanchHud.BottomInset - GameScreen.height * 0.22f;
            top = Mathf.Max(RanchHud.TopInset + h * 1.4f, Mathf.Min(top, bottom - rowsLast * h * 1.15f));
            return RanchHud.SideSlot(1 + row);          // on top of the right-hand column, under the Talk button's own place (B1967)
        }

        bool Press(Rect r, string text)
        {
            // Wide enough for its words, every button (B705): grow to the right, up to most of the screen.
            float need = button.CalcSize(new GUIContent(text)).x + H * 0.6f;
            float room = GameScreen.safeArea.xMax - r.x - H * 0.5f;
            r.width = Mathf.Min(Mathf.Max(r.width, need), room);
            // Narrow phone: the words shrink (to 70% at most) rather than run past the button's ends.
            int was = button.fontSize;
            while (need > room && button.fontSize > was * 0.7f)
            {
                button.fontSize--;
                need = button.CalcSize(new GUIContent(text)).x + H * 0.6f;
            }
            drawn.Add(r);
            bool hit = RanchHud.Button(r, text, button);
            button.fontSize = was;
            return hit;
        }

        bool OverGui(Vector2 gui)
        {
            if (Talking != null && bubble.Area.Contains(gui)) return true;
            foreach (var r in last) if (r.Contains(gui)) return true;
            return false;
        }

        void OnGUI()
        {
            if (Event.current.type == EventType.Layout)
            {
                rowsLast = Mathf.Max(1, rows);
                rows = 0;
                last.Clear();
                last.AddRange(drawn);
                drawn.Clear();
            }
            if (RanchMap.IsOpen || RanchHud.MenuOpen || Economy.Backpack.IsOpen) return;
            if (button == null) button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = false };
            int u = Mathf.Max(13, RanchHud.FontBase / 30);
            button.fontSize = Mathf.RoundToInt(u * 1.1f);

            // A thank-you from the person a delivery was for.
            if (Time.time < thanksUntil && thanksAt != null)
            {
                bubble.Draw(recipientName, thanksAt.position + Vector3.up * 2.05f, u);
                return;
            }
            if (Talking == null && recipient != null)
            {
                var d = Carried();
                if (d != null && Press(Slot(1, 3.4f), $"Give the {d.what} to {d.to}")) HandOver(d);
            }
            if (Talking == null)
            {
                if (hailing != null && hailing.horse != null && hailing.horse.Rider != null && Time.time < hailing.hailUntil)
                    hailBubble.Draw(hailing.name, TravelerCamp.BubbleAt(hailing, out var hp) ? hp : hailing.horse.Rider.position + Vector3.up * 1.9f, u);
                if (near != null && Press(Slot(0, 3.0f), "Talk to " + near.name)) Open(near);
                return;
            }

            var t = Talking;
            Vector3 head = t.horse != null && t.horse.Rider != null ? t.horse.Rider.position + Vector3.up * 1.9f : t.horse.transform.position + Vector3.up * 3.3f;
            if (TravelerCamp.BubbleAt(t, out var campHead)) head = campHead;
            if (bubble.Draw(t.Title, head, u)) { bubble.Next(); }
            if (bubble.More) return;          // read to the end first; a tap on the bubble pages on

            int row = 0;
            switch (panel)
            {
                case Panel.Main:
                    if (t.stock.Count > 0 && Press(Slot(row++), "Buy"))
                    {
                        panel = Panel.Buy;
                        // A friend's price, said once each meeting.
                        if (t.friendPrice && !t.toldFriendPrice) { t.toldFriendPrice = true; bubble.Say("For an old friend, everything's ten percent off. Take your pick."); }
                        else bubble.Say("Here's what I carry. Take your pick.");
                    }
                    if (t.wants.Count > 0 && Press(Slot(row++), "Sell")) { panel = Panel.Sell; bubble.Say(SellIntro(t)); }
                    if (t.errand != null && !t.errand.done && (t.errand.deliver ? !t.errand.accepted : true) && Press(Slot(row++), ErrandLabel(t))) { panel = Panel.Errand; bubble.Say(ErrandAsk(t), ErrandReward(t)); }
                    if (Press(Slot(row++), "News")) bubble.Say(t.tip = Traveler.TipFrom(t, player != null ? player.transform.position : t.horse != null ? t.horse.transform.position : Vector3.zero));
                    if (Press(Slot(row++), "Goodbye")) { bubble.Say(Bye(t)); Close(); }
                    break;
                case Panel.Buy:
                    foreach (var o in t.stock)
                    {
                        var it = Economy.Goods.Get(o.id);
                        if (it == null || o.left <= 0) continue;
                        if (Press(Slot(row++, 5.2f), $"{Cap(it.name)}: {o.price} coins ({o.left} left)")) Buy(t, o, it);
                    }
                    if (Press(Slot(row++), "Back")) { panel = Panel.Main; bubble.Say("Anything else?"); }
                    break;
                case Panel.Sell:
                    foreach (var o in t.wants)
                    {
                        var it = Economy.Goods.Get(o.id);
                        if (it == null || o.left <= 0) continue;
                        int have = RanchWallet.Count(o.id);
                        if (Press(Slot(row++, 5.2f), $"Sell a {it.name}: {o.price} coins (you have {have})")) SellOne(t, o, it, have);
                    }
                    if (Press(Slot(row++), "Back")) { panel = Panel.Main; bubble.Say("Anything else?"); }
                    break;
                case Panel.Errand:
                    var e = t.errand;
                    if (e == null || e.done) { panel = Panel.Main; break; }
                    if (!e.accepted)
                    {
                        if (Press(Slot(row++), "I'll do it")) Accept(t);
                        if (Press(Slot(row++), "Not today")) { panel = Panel.Main; bubble.Say("No harm in asking."); }
                    }
                    else
                    {
                        int have = RanchWallet.Count(e.item);
                        if (have >= e.need && Press(Slot(row++, 3.4f), $"Hand over {e.need}")) Fetched(t);
                        if (Press(Slot(row++), "Back")) { panel = Panel.Main; bubble.Say(have >= e.need ? "Take your time." : $"You have {have} of {e.need} so far. I'll wait here."); }
                    }
                    break;
            }
        }

        static string Cap(string s) => string.IsNullOrEmpty(s) ? s : char.ToUpperInvariant(s[0]) + s.Substring(1);

        static string Bye(Traveler t)
        {
            string[] lines = { "Safe riding!", "Take care on the road.", "Good luck to you and your horse.", "Maybe our trails will cross again." };
            return lines[Mathf.Abs(t.name.GetHashCode()) % lines.Length];
        }

        static string SellIntro(Traveler t)
        {
            var names = new List<string>();
            foreach (var o in t.wants) { var it = Economy.Goods.Get(o.id); if (it != null) names.Add(it.plural); }
            return (t.kind == "camp cook" ? "I cook for the road crews, and I pay well for " : "I'm always after ") + string.Join(" and ", names) + ".";
        }

        static string ErrandLabel(Traveler t) => t.errand.deliver ? "Errand" : t.errand.accepted ? "Hand over" : "Errand";

        string ErrandAsk(Traveler t)
        {
            var e = t.errand;
            if (e.deliver)
            {
                var to = PickRecipient(t);
                if (to == null) return "Never mind, it can wait.";
                // Which way from where you are (B1417), so the ask never points you off to a place you're in.
                string way = Traveler.WayTo(to.transform.position, player != null ? player.transform.position : to.transform.position);
                way = way == "close by" ? ", close by" : $", {way} from here";
                return $"Would you take this {e.what} to {to.displayName}{(string.IsNullOrEmpty(to.role) ? "" : ", the " + to.role)} {Where(to)}{way}? {to.displayName} will pay you when you hand it over.";
            }
            if (e.accepted)
            {
                int have = RanchWallet.Count(e.item);
                return have >= e.need ? "You found them! Hand them over and I'll pay you." : $"You have {have} of {e.need}. I'll wait here until {RanchClock.HourText(e.until)}.";
            }
            var it = Economy.Goods.Get(e.item);
            return $"Could you bring me {e.need} {Economy.Goods.Name(it, e.need)}? I'll wait here by the road until evening.";
        }

        static string ErrandReward(Traveler t)
        {
            var e = t.errand;
            return e.coins > 0 ? $"Reward: {e.coins} coins, {e.xp} XP" : "";
        }

        People.PersonInfo chosen;
        Traveler chosenFor;

        People.PersonInfo PickRecipient(Traveler t)
        {
            if (chosenFor == t && chosen != null) return chosen;
            if (people.Count == 0) FindPeople();
            var list = new List<People.PersonInfo>();
            foreach (var p in people) if (p != null && p.place != "ranch") list.Add(p);
            if (list.Count == 0) return null;
            chosen = list[Mathf.Abs((t.name + t.kind).GetHashCode()) % list.Count];
            chosenFor = t;
            // Pay by how far it has to go: a longer ride pays more.
            float d = t.horse != null ? Flat(chosen.transform.position - t.horse.transform.position).magnitude : 400f;
            t.errand.coins = Mathf.Clamp(20 + Mathf.RoundToInt(d / 25f), 25, 80);
            t.errand.xp = Mathf.Clamp(12 + Mathf.RoundToInt(d / 60f), 12, 40);
            return chosen;
        }

        void Accept(Traveler t)
        {
            var e = t.errand;
            if (e.deliver)
            {
                var to = PickRecipient(t);
                if (to == null || Carrying) { bubble.Say("You have your hands full already. Another time."); panel = Panel.Main; return; }
                Carry(new Delivery { to = to.displayName, role = to.role ?? "", what = e.what, from = t.name, coins = e.coins, xp = e.xp });
                e.accepted = true;
                e.done = true;          // it is yours to deliver now; the traveler rides on
                bubble.Say($"Thank you! {to.displayName} will be glad of it. It's in your Tasks list.");
            }
            else
            {
                float hour = RanchClock.Instance != null ? RanchClock.Instance.hour : 12f;
                e.accepted = true;
                e.until = Mathf.Min(TravelerRoads.OutUntil + 0.5f, Mathf.Max(hour + 6f, 17f));
                int have = RanchWallet.Count(e.item);
                bubble.Say(have >= e.need ? "Oh, you have some with you already!" : $"Wonderful. I'll rest my horse here until {RanchClock.HourText(e.until)}.");
            }
            panel = Panel.Main;
        }

        void Fetched(Traveler t)
        {
            var e = t.errand;
            if (RanchWallet.Count(e.item) < e.need) return;
            RanchWallet.Add(e.item, -e.need);
            e.done = true;
            TravelerMemory.ErrandDone(t);
            string got = RanchWallet.Earn(e.coins, e.xp);
            bubble.Say("Just what I needed. Thank you kindly! Here's your pay.", got);
            panel = Panel.Main;
        }

        void Buy(Traveler t, Traveler.Offer o, Economy.Goods.Item it)
        {
            if (!RanchWallet.Spend(o.price)) { bubble.Say("You're a few coins short, I'm afraid."); return; }
            RanchWallet.Add(o.id, 1);
            o.left--;
            RanchStore.Flush();
            bubble.Say($"One {it.name}. It's in your bag.", $"-{o.price} coins");
        }

        void SellOne(Traveler t, Traveler.Offer o, Economy.Goods.Item it, int have)
        {
            if (have <= 0) { bubble.Say($"You don't have any {it.plural} with you."); return; }
            RanchWallet.Add(o.id, -1);
            o.left--;
            string got = RanchWallet.Earn(o.price, 1);
            bubble.Say(o.left > 0 ? "Fine quality. I'll take more if you have them." : "That's all I can carry. Thank you!", got);
        }

        void HandOver(Delivery d)
        {
            Carry(null);
            TravelerMemory.ErrandDone(d.from);
            string got = RanchWallet.Earn(d.coins, d.xp);
            thanksAt = recipient;
            thanksUntil = Time.time + 4.5f;
            bubble.Say($"A {d.what} from {d.from}? Thank you for bringing it all this way.", got);
        }
    }
}
