using System.Collections.Generic;
using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace Jobs
{
    /// <summary>
    /// Horse jobs in the city (backlog B740 to B744; user, Dec 23, 2026: "get a job in the city - many
    /// options/different pay/all somehow horse related").
    ///
    /// Twelve jobs, each at a real place in the city (the doors in World/Data/props.json "landmarks" and "shops"):
    /// stable hand, groom, pony ride leader, vet assistant (on foot), and mounted courier, feed delivery rider,
    /// city tour guide, park ranger, riding instructor's assistant, exercise rider, mounted steward and mounted
    /// police officer (in the saddle). Each has its own pay, game-clock hours, shift length and level.
    ///
    /// How it plays: the three-dot list's Jobs page lists every job with its place, pay, hours and how far it is.
    /// Take one (you hold one job at a time; quitting is free). Go to the workplace during its hours and press
    /// "Start shift". A shift is a list of stops: tasks around the workplace for on-foot jobs, or rides across the
    /// city for mounted ones. The next stop shows on screen with its distance and direction. Finish them before
    /// the shift's game hours run out for full pay; ending early, running out of time or riding away pays for the
    /// stops done. One shift per game day. Pay rises 5% every 3 shifts worked at that job, up to 50%.
    /// Nothing starts that could not end by closing time and before midnight (RanchClock.OpenFor, B515).
    ///
    /// Plain IMGUI laid out from GameScreen.width, GameScreen.height and GameScreen.safeArea, the same on iOS and Android.
    /// Adds itself to the player when the ranch scene loads; needs no scene-build step.
    /// </summary>
    public class CityJobs : MonoBehaviour
    {
        // ------------------------------------------------------------------ places

        /// <summary>A workplace: its door and the direction out of the door (props.json face, degrees).</summary>
        public struct Place
        {
            public string name;
            public float x, z, face;
            public Place(string name, float x, float z, float face) { this.name = name; this.x = x; this.z = z; this.face = face; }
            public Vector3 Out => new Vector3(Mathf.Sin(face * Mathf.Deg2Rad), 0f, Mathf.Cos(face * Mathf.Deg2Rad));
            /// <summary>A point in front of the door: out meters from it, side meters to its right.</summary>
            public Vector3 At(float out_, float side)
            {
                var o = Out;
                var s = new Vector3(o.z, 0f, -o.x);
                return new Vector3(x, 0f, z) + o * out_ + s * side;
            }
        }

        // Doors from World/Data/props.json (world PR 427 positions, Dec 23, 2026). Keep in step if the city moves.
        static readonly Place Equestrian = new Place("Equestrian Center", 2895f, 3557f, 180f);
        static readonly Place HorseMarket = new Place("City Horse Market", 3068f, 2957.5f, 180f);
        static readonly Place Zoo = new Place("City Zoo", 2673f, 3842f, 180f);
        static readonly Place PostOffice = new Place("Post Office", 3302f, 3065f, 0f);
        static readonly Place FeedStore = new Place("Ida's Horse Feed", 3308.5f, 3248.5f, 180f);
        static readonly Place HorsePlaza = new Place("Horse and Rider Plaza", 3154f, 3076f, 0f);
        static readonly Place Garden = new Place("Botanic Garden", 3894f, 3768f, 180f);
        static readonly Place Stadium = new Place("City Stadium", 4079f, 3483f, 180f);
        static readonly Place Police = new Place("Police Station", 3228f, 3398f, 180f);

        // Ride-to stops (landmark doors).
        static readonly Place Monument = new Place("Liberty Monument", 3820f, 3376f, 0f);
        static readonly Place Theater = new Place("Grand Theater", 3598f, 3302f, 0f);
        static readonly Place Canal = new Place("Canal Bridge", 3080f, 3302f, 0f);
        static readonly Place Lantern = new Place("Lantern Street", 3006f, 3376f, 0f);
        static readonly Place Museum = new Place("City Museum", 3820f, 3546f, 180f);
        static readonly Place Wheel = new Place("City Wheel", 3820f, 3779f, 180f);
        static readonly Place Carousel = new Place("Carousel Plaza", 3598f, 3774f, 180f);
        static readonly Place Pool = new Place("City Pool", 3450f, 3769f, 180f);
        static readonly Place IceRink = new Place("Ice Rink", 3302f, 3772f, 180f);
        static readonly Place Station = new Place("Union Station", 3894f, 3154f, 0f);
        static readonly Place Courthouse = new Place("Courthouse", 3524f, 3546f, 180f);
        static readonly Place MarketHall = new Place("Market Hall", 3228f, 3228f, 0f);
        static readonly Place WaterTower = new Place("Old Water Tower", 4116f, 3990f, 180f);

        // ------------------------------------------------------------------ jobs

        public class Job
        {
            public string id, title, blurb;
            public Place at;
            public bool riding;
            public int level, pay, xp;
            public float open, close, hours;
            /// <summary>On-foot jobs: tasks done at spots in front of the workplace.</summary>
            public string[] tasks;
            /// <summary>Mounted jobs: places to ride to (all of them, or a pick of them when pick > 0).</summary>
            public Place[] route;
            public int pick;
        }

        static readonly (float o, float s)[] Spots = { (7f, -12f), (11f, 9f), (16f, -3f), (9f, 17f), (20f, 11f), (14f, -18f), (5f, 3f) };

        public static readonly Job[] All =
        {
            new Job { id = "stablehand", title = "Stable hand", at = Equestrian, level = 1, pay = 30, xp = 4, open = 6f, close = 14f, hours = 2f,
                blurb = "Muck out, water and feed the center's horses.",
                tasks = new[] { "Muck out stall 4", "Fill the water buckets", "Hang the hay nets", "Sweep the aisle", "Turn out the school ponies", "Wheel the barrow to the muck heap" } },
            new Job { id = "groom", title = "Groom", at = HorseMarket, level = 2, pay = 40, xp = 5, open = 8f, close = 18f, hours = 2f,
                blurb = "Brush and tidy the sale horses before buyers come.",
                tasks = new[] { "Brush the bay mare", "Pick out the gray's hooves", "Comb out a tangled mane", "Wash the paint's white socks", "Oil the sale tack" } },
            new Job { id = "ponyrides", title = "Pony ride leader", at = Zoo, level = 1, pay = 35, xp = 4, open = 10f, close = 17f, hours = 2f,
                blurb = "Lead children on the zoo's ponies around the path.",
                tasks = new[] { "Help a rider up", "Lead a lap past the gate", "Lead a lap by the fountain", "Water the ponies", "Help a rider down" } },
            new Job { id = "vetassist", title = "Vet assistant", at = Equestrian, level = 7, pay = 80, xp = 8, open = 9f, close = 17f, hours = 2f,
                blurb = "Hold horses and fetch kit for the center's vet.",
                tasks = new[] { "Hold a horse for its shots", "Fetch the hoof testers", "Walk a lame horse out", "Change a leg wrap", "Write up the treatment log" } },
            new Job { id = "courier", title = "Mounted courier", at = PostOffice, level = 3, pay = 50, xp = 5, riding = true, open = 8f, close = 17f, hours = 2f, pick = 4,
                blurb = "Carry letters and parcels across the city on horseback.",
                route = new[] { Museum, Courthouse, Theater, Station, MarketHall, Canal, Monument, IceRink } },
            new Job { id = "feed", title = "Feed delivery rider", at = FeedStore, level = 3, pay = 45, xp = 5, riding = true, open = 7f, close = 15f, hours = 2f,
                blurb = "Take feed orders to the city's horse places.",
                route = new[] { Equestrian, HorseMarket, Zoo, HorsePlaza } },
            new Job { id = "tour", title = "City tour guide", at = HorsePlaza, level = 4, pay = 75, xp = 6, riding = true, open = 10f, close = 22f, hours = 3f,
                blurb = "Lead a riding tour past the city's sights.",
                route = new[] { Canal, Lantern, Theater, Monument, Museum, HorsePlaza } },
            new Job { id = "ranger", title = "Park ranger on horseback", at = Garden, level = 5, pay = 60, xp = 6, riding = true, open = 7f, close = 19f, hours = 2f,
                blurb = "Ride the park paths and check on visitors.",
                route = new[] { Wheel, Carousel, Pool, IceRink, WaterTower, Garden } },
            new Job { id = "instructor", title = "Riding instructor's assistant", at = Equestrian, level = 6, pay = 70, xp = 7, riding = true, open = 9f, close = 18f, hours = 2f,
                blurb = "Ride the lead horse for the beginners' class.",
                tasks = new[] { "Lead the class at a walk", "Show a trot circle", "Demonstrate a halt", "Lead over the ground poles", "Show a canter lap" } },
            new Job { id = "exercise", title = "Exercise rider", at = Equestrian, level = 8, pay = 100, xp = 9, riding = true, open = 5f, close = 11f, hours = 2f,
                blurb = "Early morning gallops for the center's racehorses.",
                tasks = new[] { "Warm up at a walk", "Trot a lap", "Breeze down the long side", "Gallop the far stretch", "Cool down at a walk" } },
            new Job { id = "steward", title = "Mounted steward", at = Stadium, level = 7, pay = 85, xp = 8, riding = true, open = 16f, close = 22f, hours = 2f,
                blurb = "Keep the crowds moving outside the stadium on game nights.",
                tasks = new[] { "Watch the east gate", "Clear the walkway", "Point fans to the parking", "Watch the west gate", "Ride the outer ring" } },
            new Job { id = "police", title = "Mounted police officer", at = Police, level = 10, pay = 120, xp = 10, riding = true, open = 8f, close = 20f, hours = 3f,
                blurb = "Patrol the city's busy streets on horseback.",
                route = new[] { MarketHall, Canal, Lantern, Courthouse, Theater, Monument, Police } },
        };

        public static Job Find(string id) { foreach (var j in All) if (j.id == id) return j; return null; }

        // ------------------------------------------------------------------ saved state

        const string CurrentKey = "job_current";
        public static Job Current => Find(RanchStore.GetText(CurrentKey, ""));
        public static int Shifts(Job j) => RanchStore.GetInt("job_shifts_" + j.id, 0);
        public static int Earned(Job j) => RanchStore.GetInt("job_earned_" + j.id, 0);
        static int LastDay(Job j) => RanchStore.GetInt("job_day_" + j.id, 0);
        static int Day => RanchClock.Instance != null ? RanchClock.Instance.day : 1;
        public static bool WorkedToday(Job j) => LastDay(j) == Day;

        /// <summary>Pay rises 5% every 3 shifts at the job, up to 50%.</summary>
        public static float Raise(Job j) => Mathf.Min(0.5f, 0.05f * (Shifts(j) / 3));
        public static int PayNow(Job j) => Mathf.RoundToInt(j.pay * (1f + Raise(j)));

        static void Take(Job j)
        {
            RanchStore.SetText(CurrentKey, j != null ? j.id : "");
            RanchStore.Flush();
        }

        /// <summary>Why a shift of this job cannot start now, or null when it can.</summary>
        public string Refusal(Job j)
        {
            if (RanchWallet.Level < j.level) return $"{j.title} needs level {j.level}. You are level {RanchWallet.Level}.";
            if (WorkedToday(j)) return "You've worked your shift today. Come back tomorrow.";
            if (!RanchClock.OpenFor(j.open, j.close, j.hours))
            {
                var c = RanchClock.Instance;
                if (c != null && c.hour >= j.open && c.hour < j.close) return $"Too late to start a {Hours(j.hours)} shift. Shifts start {RanchClock.HourText(j.open)} to {RanchClock.HourText(j.close - j.hours)}.";
                return $"{j.at.name} hires for {j.title.ToLowerInvariant()} shifts {RanchClock.HourText(j.open)} to {RanchClock.HourText(j.close)}.";
            }
            if (j.riding)
            {
                if (player == null || !player.Riding) return "This is a riding job. Come on your horse.";
                var n = player.Mount.Needs;
                if (n != null && !n.Fit) return (n.displayName ?? "Your horse") + " needs feed and water before a shift.";
            }
            else if (player != null && player.Riding) return "This job is done on foot. Get off your horse first.";
            return null;
        }

        static string Hours(float h) => Mathf.Approximately(h, 1f) ? "1-hour" : $"{h:0}-hour";

        // ------------------------------------------------------------------ a shift

        class Stop { public string what; public Vector3 pos; public bool ground; }

        Job shift;
        readonly List<Stop> stops = new List<Stop>();
        int next;
        float endsAt;           // in game hours from day 0 (day * 24 + hour)

        static float Now => RanchClock.Instance != null ? RanchClock.Instance.day * 24f + RanchClock.Instance.hour : Time.time / 60f;

        public static bool OnShift => Instance != null && Instance.shift != null;

        void StartShift(Job j)
        {
            stops.Clear();
            next = 0;
            if (j.tasks != null)
            {
                for (int i = 0; i < j.tasks.Length; i++)
                {
                    var s = Spots[i % Spots.Length];
                    float scale = j.riding ? 2.4f : 1f;          // riding work uses the street and square in front
                    stops.Add(new Stop { what = j.tasks[i], pos = j.at.At(s.o * scale, s.s * scale) });
                }
            }
            else if (j.route != null)
            {
                var list = new List<Place>(j.route);
                if (j.pick > 0 && j.pick < list.Count)
                {
                    var rnd = new System.Random(Day * 7919 + j.id.GetHashCode());
                    for (int i = list.Count - 1; i > 0; i--) { int k = rnd.Next(i + 1); var t = list[i]; list[i] = list[k]; list[k] = t; }
                    list.RemoveRange(j.pick, list.Count - j.pick);
                }
                string verb = j.id == "courier" ? "Deliver to " : j.id == "feed" ? "Drop off feed at " : j.id == "police" || j.id == "ranger" ? "Patrol past " : "Ride to ";
                foreach (var p in list)
                    stops.Add(new Stop { what = p.name == j.at.name ? "Back to " + p.name : verb + p.name, pos = p.At(8f, 0f) });
                if (j.id == "courier") stops.Add(new Stop { what = "Back to " + j.at.name, pos = j.at.At(8f, 0f) });
            }
            shift = j;
            endsAt = Now + j.hours;
            RanchStore.SetInt("job_day_" + j.id, Day);
            RanchStore.Flush();
            RanchHud.MenuOpen = false;
            pageOpen = false;
            Say($"Shift started: {j.title}. {stops.Count} stops, {Hours(j.hours)} shift.", 4f);
        }

        void EndShift(string why)
        {
            var j = shift;
            if (j == null) return;
            shift = null;
            int done = next, total = Mathf.Max(1, stops.Count);
            int pay = Mathf.RoundToInt(PayNow(j) * done / (float)total);
            int xp = done == total ? j.xp : Mathf.RoundToInt(j.xp * done / (float)total);
            string note = pay > 0 || xp > 0 ? RanchWallet.Earn(pay, xp) : "no pay";
            if (done > 0)
            {
                RanchStore.SetInt("job_shifts_" + j.id, Shifts(j) + 1);
                RanchStore.SetInt("job_earned_" + j.id, Earned(j) + pay);
                RanchStore.Flush();
            }
            stops.Clear();
            Say($"{why} {done} of {total} stops done.  {note}", 6f);
        }

        // ------------------------------------------------------------------ on the player

        RanchPlayer player;
        Job nearJob;            // a job whose workplace you stand at (yours, else the first one there)
        float scanAt, saidUntil;
        string said = "";
        bool pageOpen;
        int page;
        Place? filter;
        GUIStyle button, label, small, left, title;
        static Texture2D white;

        public static CityJobs Instance { get; private set; }
        public static bool IsOpen => Instance != null && Instance.pageOpen;

        /// <summary>The three-dot list row of the Jobs button (rows 0 to 10 belong to other screens; 10 is the Theater page).</summary>
        public const int MenuRow = 11;
        const float Reach = 30f;

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            SceneManager.sceneLoaded -= OnSceneLoaded;
            SceneManager.sceneLoaded += OnSceneLoaded;
        }

        static void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        {
            var p = FindFirstObjectByType<RanchPlayer>();
            if (p == null || p.GetComponent<CityJobs>() != null) return;
            p.gameObject.AddComponent<CityJobs>().player = p;
        }

        void Awake() { Instance = this; RanchPlayer.ExtraOver += Over; }
        void OnDestroy() { if (Instance == this) Instance = null; RanchPlayer.ExtraOver -= Over; }

        bool Blocked => RanchMap.IsOpen || World.WorldMap.IsOpen || Backlog.HorseDealer.IsOpen || Economy.Store.IsOpen
            || Economy.Backpack.IsOpen || Training.HorseTraining.IsOpen || Market.HorseList.IsOpen;

        bool Over(Vector2 gui)
        {
            if (pageOpen) return true;
            if (Blocked) return false;
            if (RanchHud.MenuOpen && RanchHud.MenuSlot(MenuRow).Contains(gui)) return true;
            if (shift != null && EndRect().Contains(gui)) return true;
            return shift == null && nearJob != null && OfferRect().Contains(gui);
        }

        void Say(string s, float seconds = 5f) { said = s; saidUntil = Time.time + seconds; }

        void Update()
        {
            if (player == null) player = GetComponent<RanchPlayer>();
            if (player == null) return;
            Vector3 p = player.transform.position;

            if (shift != null)
            {
                if (next < stops.Count)
                {
                    var s = stops[next];
                    float dx = s.pos.x - p.x, dz = s.pos.z - p.z, r = shift.riding ? 9f : 6f;
                    if (dx * dx + dz * dz < r * r)
                    {
                        if (shift.riding && !player.Riding) Say("Get back on your horse for this one.", 2f);
                        else if (!shift.riding && player.Riding) Say("Get off your horse to do this.", 2f);
                        else
                        {
                            next++;
                            if (next >= stops.Count) { EndShift("Shift done, well worked!"); return; }
                            Say("Done: " + s.what + ".  Next: " + stops[next].what + ".", 3f);
                        }
                    }
                }
                if (shift != null && Now >= endsAt) { EndShift("The shift is over."); return; }
                // Riding far off ends the shift (more than about a mile from the workplace).
                if (shift != null)
                {
                    float wx = shift.at.x - p.x, wz = shift.at.z - p.z;
                    if (wx * wx + wz * wz > 1800f * 1800f) { EndShift("You left the job."); return; }
                }
            }

            if (Time.unscaledTime < scanAt) return;
            scanAt = Time.unscaledTime + 0.5f;
            nearJob = null;
            var mine = Current;
            foreach (var j in All)
            {
                float dx = j.at.x - p.x, dz = j.at.z - p.z;
                if (dx * dx + dz * dz > Reach * Reach) continue;
                if (j == mine) { nearJob = j; break; }
                if (nearJob == null) nearJob = j;
            }
        }

        // ------------------------------------------------------------------ screen

        static float Unit => Mathf.Max(34f, RanchHud.ButtonBase * 0.075f);

        static Rect OfferRect()
        {
            // Left edge, below the homestead and horse-market buttons (World.WorldInn, Market.MarketSpots).
            float h = Mathf.Max(44f, RanchHud.ButtonBase * 0.1f);
            float w = Mathf.Min(h * 5.2f, GameScreen.width * 0.6f);
            return new Rect(GameScreen.safeArea.x + h * 0.4f, GameScreen.height * 0.44f + h * 2.5f, w, h);
        }

        static Rect ShiftRect()
        {
            float u = Unit;
            float w = Mathf.Min(RanchHud.PanelWidth(0.5f), GameScreen.safeArea.width - 8f);
            return new Rect((GameScreen.width - w) / 2f, RanchHud.ClockRect.yMax + u * 0.3f, w, u * 2.2f);
        }

        static Rect EndRect()
        {
            var r = ShiftRect();
            float u = Unit;
            return new Rect(r.x + (r.width - u * 4f) / 2f, r.yMax + u * 0.15f, u * 4f, u * 0.95f);
        }

        static Rect PageRect()
        {
            var safe = GameScreen.safeArea;
            float w = Mathf.Min(RanchHud.PanelWidth(0.8f), safe.width - 8f);
            float hh = Mathf.Min(GameScreen.height * 0.86f, safe.height - 8f);
            return new Rect(safe.x + (safe.width - w) / 2f, (GameScreen.height - hh) / 2f, w, hh);
        }

        void Styles()
        {
            if (button != null) return;
            button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
            label = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
            small = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.UpperLeft, wordWrap = true };
            left = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleLeft, fontStyle = FontStyle.Bold, wordWrap = true };
            title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = false };
            if (white == null) white = Texture2D.whiteTexture;
        }

        static void Box(Rect r, Color c)
        {
            GUI.color = c;
            GUI.DrawTexture(r, white);
            GUI.color = Color.white;
        }

        void OnGUI()
        {
            if (RanchHud.Covered) return;
            Styles();
            int f = Mathf.Max(13, RanchHud.FontBase / 32);
            button.fontSize = f; label.fontSize = f; left.fontSize = f; small.fontSize = Mathf.Max(11, Mathf.RoundToInt(f * 0.82f));
            title.fontSize = Mathf.RoundToInt(f * 1.2f);

            if (!Blocked && !pageOpen)
            {
                if (RanchHud.MenuOpen)
                {
                    button.fontSize = Mathf.Max(12, RanchHud.FontBase / 38);
                    GUI.color = new Color(1f, 1f, 1f, 0.85f);
                    if (RanchHud.Button(RanchHud.MenuSlot(MenuRow), shift != null ? "Jobs: on shift" : "Jobs", button)) { RanchHud.MenuOpen = false; filter = null; page = 0; pageOpen = true; }
                    GUI.color = Color.white;
                    button.fontSize = f;
                }
                if (shift != null) DrawShift();
                else if (nearJob != null && !RanchHud.MenuOpen) DrawOffer();
            }
            if (pageOpen) DrawPage();

            GUI.depth = -40;
            if (Time.time < saidUntil && said.Length > 0 && !pageOpen)
            {
                var r = new Rect(GameScreen.width * 0.12f, GameScreen.height * 0.26f, GameScreen.width * 0.76f, f * 3.2f);
                Box(r, new Color(0f, 0f, 0f, 0.6f));
                RanchHud.Label(r, said, label);
            }
        }

        void DrawOffer()
        {
            var j = nearJob;
            bool mine = j == Current;
            string no = mine ? Refusal(j) : null;
            GUI.color = new Color(1f, 1f, 1f, mine && no != null ? 0.6f : 0.92f);
            string text = mine ? "Start shift: " + j.title : "Jobs at " + j.at.name;
            if (RanchHud.Button(OfferRect(), text, button))
            {
                if (!mine) { filter = j.at; page = 0; pageOpen = true; }
                else if (no != null) Say(no, 4.5f);
                else StartShift(j);
            }
            GUI.color = Color.white;
        }

        void DrawShift()
        {
            GUI.depth = -10;
            var r = ShiftRect();
            Box(r, new Color(0.08f, 0.07f, 0.06f, 0.72f));
            float left_ = Mathf.Max(0f, endsAt - Now);
            int mins = Mathf.FloorToInt(left_ * 60f);
            string time = $"{mins / 60}:{mins % 60:00} left";
            string line1 = $"{shift.title}  ·  {Mathf.Min(next + 1, stops.Count)} of {stops.Count}  ·  {time}";
            string line2 = "";
            if (next < stops.Count && player != null)
            {
                var s = stops[next];
                Vector3 d = s.pos - player.transform.position; d.y = 0f;
                line2 = $"{s.what}: {Distance(d.magnitude)} {Compass(d)}";
                DrawMarker(s);
            }
            RanchHud.Label(new Rect(r.x + 6f, r.y, r.width - 12f, r.height * 0.5f), line1, label);
            RanchHud.Label(new Rect(r.x + 6f, r.y + r.height * 0.45f, r.width - 12f, r.height * 0.55f), line2, label);
            GUI.color = new Color(1f, 1f, 1f, 0.85f);
            if (RanchHud.Button(EndRect(), "End shift", button)) EndShift("You ended the shift.");
            GUI.color = Color.white;
        }

        /// <summary>A gold dot over the next stop, or at the screen edge pointing to it.</summary>
        void DrawMarker(Stop s)
        {
            var cam = Camera.main;
            if (cam == null) return;
            if (!s.ground)
            {
                // The ground there may not be loaded yet (the world streams in): look again until it is.
                if (Physics.Raycast(new Vector3(s.pos.x, 900f, s.pos.z), Vector3.down, out var hit, 1200f, ~0, QueryTriggerInteraction.Ignore))
                { s.pos.y = hit.point.y; s.ground = true; }
                else if (player != null) s.pos.y = player.transform.position.y;
            }
            Vector3 sp = cam.WorldToScreenPoint(s.pos + Vector3.up * 2.2f);
            float size = Mathf.Max(18f, Unit * 0.55f);
            bool behind = sp.z < 0f;
            float x = sp.x, y = GameScreen.height - sp.y;
            if (behind) { x = GameScreen.width - x; y = GameScreen.height - y; }
            var safe = GameScreen.safeArea;
            float m = size;
            bool edge = behind || x < safe.x + m || x > safe.xMax - m || y < m || y > GameScreen.height - m;
            if (behind) y = GameScreen.height - m * 2f;
            x = Mathf.Clamp(x, safe.x + m, safe.xMax - m);
            y = Mathf.Clamp(y, m, GameScreen.height - m);
            var c = edge ? new Color(0.96f, 0.78f, 0.25f, 0.7f) : new Color(0.96f, 0.78f, 0.25f, 0.95f);
            GUI.color = c;
            GUI.DrawTexture(new Rect(x - size / 2f, y - size / 2f, size, size), RanchHud.Coin);
            GUI.color = Color.white;
        }

        static string Distance(float meters)
        {
            float feet = meters * 3.28084f;
            if (feet < 1000f) return $"{Mathf.RoundToInt(feet / 10f) * 10} ft";
            return $"{meters / 1609.34f:0.0} mi";
        }

        static readonly string[] Dirs = { "north", "northeast", "east", "southeast", "south", "southwest", "west", "northwest" };
        static string Compass(Vector3 d)
        {
            if (d.sqrMagnitude < 1f) return "here";
            float a = Mathf.Repeat(Mathf.Atan2(d.x, d.z) * Mathf.Rad2Deg, 360f);
            return Dirs[Mathf.RoundToInt(a / 45f) % 8];
        }

        void DrawPage()
        {
            GUI.depth = -16;
            Rect p = PageRect();
            float u = Mathf.Min(Unit, p.height / 13f), pad = u * 0.4f;
            Box(p, new Color(0.08f, 0.07f, 0.06f, 0.93f));
            var closeR = new Rect(p.xMax - u * 3.2f - pad, p.y + pad, u * 3.2f, u);
            if (RanchHud.Button(closeR, "Close", button)) { pageOpen = false; return; }

            var list = new List<Job>();
            foreach (var j in All) if (filter == null || j.at.name == filter.Value.name) list.Add(j);
            string head = filter != null ? "Jobs at " + filter.Value.name : "Horse jobs in the city";
            RanchHud.Label(new Rect(p.x + pad, p.y + pad, closeR.x - p.x - pad * 2f, u), head, title);
            if (filter != null && RanchHud.Button(new Rect(p.x + pad, p.y + pad, u * 3.2f, u), "All jobs", button)) { filter = null; page = 0; }

            // Your job.
            var cur = Current;
            var info = new Rect(p.x + pad, p.y + pad + u * 1.15f, p.width - pad * 2f, u * 1.6f);
            Box(info, new Color(1f, 1f, 1f, 0.07f));
            string mineLine = cur == null ? "You have no job yet. Take one below, then go there in its hours and start a shift."
                : $"Your job: {cur.title} at {cur.at.name}.  {Shifts(cur)} shifts, {Earned(cur)} coins earned.  Pay now {PayNow(cur)} coins a shift"
                  + (Raise(cur) < 0.5f ? $" (raise in {3 - Shifts(cur) % 3} more)." : " (top pay).")
                  + (WorkedToday(cur) ? "  Worked today." : "");
            float quitW = cur != null && shift == null ? u * 3.4f : 0f;
            RanchHud.Label(new Rect(info.x + pad * 0.5f, info.y, info.width - quitW - pad * 1.5f, info.height), mineLine, left);
            if (quitW > 0f && RanchHud.Button(new Rect(info.xMax - quitW - pad * 0.3f, info.y + (info.height - u) / 2f, quitW, u), "Quit job", button))
            { Take(null); Say("You quit your job. You can take another any time.", 3.5f); }

            // The list, a page at a time.
            float top = info.yMax + pad, bottom = p.yMax - u * 1.5f;
            float rowH = Mathf.Max(u * 2.1f, Mathf.Min(u * 2.6f, (bottom - top) / 4f));
            int per = Mathf.Max(1, Mathf.FloorToInt((bottom - top) / rowH));
            int pages = Mathf.Max(1, (list.Count + per - 1) / per);
            page = Mathf.Clamp(page, 0, pages - 1);
            Vector3 me = player != null ? player.transform.position : Vector3.zero;
            for (int i = 0; i < per; i++)
            {
                int k = page * per + i;
                if (k >= list.Count) break;
                var j = list[k];
                var r = new Rect(p.x + pad, top + i * rowH, p.width - pad * 2f, rowH - 4f);
                Box(r, new Color(1f, 1f, 1f, j == cur ? 0.14f : 0.06f));
                float bw = Mathf.Min(u * 4.2f, r.width * 0.3f);
                Vector3 d = new Vector3(j.at.x, 0f, j.at.z) - me; d.y = 0f;
                string where = $"{j.at.name}, {Distance(d.magnitude)} {Compass(d)}";
                string facts = $"{PayNow(j)} coins + {j.xp} XP a shift  ·  {Hours(j.hours)}  ·  {RanchClock.HourText(j.open)} to {RanchClock.HourText(j.close)}  ·  {(j.riding ? "On horseback" : "On foot")}  ·  Level {j.level}";
                RanchHud.Label(new Rect(r.x + pad * 0.5f, r.y + 2f, r.width - bw - pad * 1.5f, u * 0.9f), $"{j.title}  ·  {where}", left);
                RanchHud.Label(new Rect(r.x + pad * 0.5f, r.y + u * 0.9f, r.width - bw - pad * 1.5f, r.height - u * 0.9f), facts + "\n" + j.blurb, small);
                var b = new Rect(r.xMax - bw - pad * 0.3f, r.y + (r.height - u) / 2f, bw, u);
                if (j == cur)
                {
                    GUI.color = new Color(1f, 1f, 1f, 0.6f);
                    RanchHud.Button(b, "Your job", button);
                    GUI.color = Color.white;
                }
                else if (RanchWallet.Level < j.level)
                {
                    GUI.color = new Color(1f, 1f, 1f, 0.5f);
                    if (RanchHud.Button(b, "Level " + j.level, button)) Say($"Reach level {j.level} for this job.", 3f);
                    GUI.color = Color.white;
                }
                else if (shift != null)
                {
                    GUI.color = new Color(1f, 1f, 1f, 0.5f);
                    if (RanchHud.Button(b, "Take job", button)) Say("Finish your shift first.", 3f);
                    GUI.color = Color.white;
                }
                else if (RanchHud.Button(b, "Take job", button))
                {
                    Take(j);
                    Say($"You're hired: {j.title} at {j.at.name}. Shifts {RanchClock.HourText(j.open)} to {RanchClock.HourText(j.close)}.", 5f);
                    pageOpen = false;
                }
            }
            if (pages > 1)
            {
                var prev = new Rect(p.x + pad, p.yMax - u * 1.3f, u * 2f, u);
                var nextR = new Rect(p.xMax - pad - u * 2f, p.yMax - u * 1.3f, u * 2f, u);
                if (RanchHud.Button(prev, "<", button)) page = (page + pages - 1) % pages;
                if (RanchHud.Button(nextR, ">", button)) page = (page + 1) % pages;
                RanchHud.Label(new Rect(prev.xMax, prev.y, nextR.x - prev.xMax, u), $"Page {page + 1} of {pages}  ·  One shift a day. Pay rises 5% every 3 shifts, up to 50%.", small);
            }
            else RanchHud.Label(new Rect(p.x + pad, p.yMax - u * 1.3f, p.width - pad * 2f, u), "One shift a day. Pay rises 5% every 3 shifts, up to 50%.", small);
        }
    }
}
