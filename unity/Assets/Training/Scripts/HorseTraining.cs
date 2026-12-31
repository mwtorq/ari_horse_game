using System.Collections;
using System.Collections.Generic;
using Backlog;
using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace Training
{
    /// <summary>
    /// Paid horse training (backlog B500 to B504; user, Dec 22, 2026): "you can train your horses, and once
    /// trained, can be sold for more. You can train more and more and make them much better. Costs coins to
    /// train. With better horses/stats cost less. Common horses/worse stats cost more."
    ///
    /// Five stats are trained, each 0 to 1 and shown as 0 to 100: Speed and Jumping (Ranch.HorseNeeds), Turn,
    /// Obedience and Calm (Backlog.HorseStats). A lesson is bought beside a trainer (<see cref="TrainerSpot"/>)
    /// with the horse you ride or brought along:
    ///   the training farm near town teaches jumping and dressage (Obedience, and a little Calm with it);
    ///   the small training tracks by the ranch teach speed.
    /// One lesson of a kind per horse per game day. The price is
    ///   60 coins x rarity x (1.5 - the stat now), rounded to 5
    /// where rarity is 1.3 for a common breed and 0.75 for a rare one, so a common or weak horse pays more
    /// and a rare or strong one less. A lesson adds 5 points x (1.1 - the stat), at least 1 point, so the last
    /// points take many lessons. Farmhands train too, inside their wage (Backlog.Stablehands): Addie racing
    /// (Speed), Caroline barrels and obedience, slowly and only up to 75.
    ///
    /// A trained horse is worth more: the sale price (Market.HorseMarket.Worth, the breeds code) rises with the
    /// same five stats; <see cref="ValueFactor"/> is this file's own curve, kept for that code to use.
    /// The three-dot list has a Training page: every horse of yours with its five bars, who trains each, what a
    /// lesson costs today and what it adds, its training level, and how much training adds to its value.
    /// Needs no scene wiring: it adds itself to the player when the ranch scene loads.
    /// </summary>
    public class HorseTraining : MonoBehaviour
    {
        public const int Speed = 0, Jumping = 1, Turn = 2, Obedience = 3, Calm = 4, StatCount = 5;
        public static readonly string[] StatNames = { "Speed", "Jumping", "Turn", "Obedience", "Calm" };
        static readonly string[] LessonNames = { "Speed session", "Jumping lesson", "Barrel turns", "Dressage lesson", "Quiet work" };
        static readonly string[] Levels = { "Green", "Started", "Schooled", "Finished", "Champion" };

        public const float BaseCost = 60f, BaseGain = 0.05f, MinGain = 0.01f;
        /// <summary>Trainers work 7 AM to 7 PM, and a lesson takes one game hour (user, Dec 22, 2026: "Trainers should
        /// only be around/available during appropriate hours of the day"; B505). Nothing starts that could not end
        /// before midnight (the game-wide rule, B515, Ranch.RanchClock.CanFinish).</summary>
        public const float OpenHour = 7f, CloseHour = 19f, LessonHours = 1f;
        /// <summary>The three-dot list row of the Training button (rows 0 to 6 belong to other screens).</summary>
        public const int MenuRow = 7;

        /// <summary>Lets other code set the price factor per horse (1.3 common, 0.75 rare by default).</summary>
        public static System.Func<RanchHorse, float> RarityOverride;

        // ------------------------------------------------------------------ the rules

        public static float Get(RanchHorse h, int stat)
        {
            if (h == null) return 0.5f;
            if (stat == Speed) return h.Needs != null ? Mathf.Clamp01(h.Needs.speed) : 0.5f;
            if (stat == Jumping) return h.Needs != null ? Mathf.Clamp01(h.Needs.jumping) : 0.5f;
            return HorseStats.Get(h, stat - 2);
        }

        static void Add(RanchHorse h, int stat, float amount)
        {
            if (h == null || amount <= 0f) return;
            if (stat == Speed) { if (h.Needs != null) { h.Needs.TrainSpeed(amount); h.Needs.Feed(0f); } }       // Feed(0) saves; TrainSpeed alone does not
            else if (stat == Jumping) { if (h.Needs != null) h.Needs.TrainJumping(amount); }
            else HorseStats.Train(h, stat - 2, amount);
        }

        // The user's list of common breeds (Dec 22, 2026): sold at Rosa's most of the time. Every other breed is rare.
        static readonly string[] CommonBreeds = { "Akhal-Teke", "Arabian", "Thoroughbred", "Quarter Horse", "Quarterhorse", "Morgan", "Paint" };
        static System.Reflection.MethodInfo marketCommon, marketBreed, marketWorth;
        static bool marketLooked;

        // The breeds code (Market.HorseMarket) is asked by name, so this builds with or without it.
        static void LookMarket()
        {
            if (marketLooked) return;
            marketLooked = true;
            var t = System.Type.GetType("Market.HorseMarket, Assembly-CSharp");
            if (t == null) return;
            var f = System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.Static;
            marketCommon = t.GetMethod("IsCommon", f, null, new[] { typeof(string) }, null);
            marketBreed = t.GetMethod("BreedName", f, null, new[] { typeof(RanchHorse) }, null);
            marketWorth = t.GetMethod("Worth", f, null, new[] { typeof(RanchHorse) }, null);
        }

        public static string BreedName(RanchHorse h)
        {
            if (h == null) return null;
            LookMarket();
            try { if (marketBreed != null) return marketBreed.Invoke(null, new object[] { h }) as string; } catch { }
            return Breeding.BreedOf(h);
        }

        /// <summary>True for the breeds Rosa sells most of the time; a horse of no known breed counts as common.</summary>
        public static bool IsCommon(RanchHorse h)
        {
            string breed = BreedName(h);
            if (string.IsNullOrEmpty(breed)) return true;
            LookMarket();
            try { if (marketCommon != null) return (bool)marketCommon.Invoke(null, new object[] { breed }); } catch { }
            foreach (var c in CommonBreeds) if (string.Equals(c, breed, System.StringComparison.OrdinalIgnoreCase)) return true;
            return false;
        }

        /// <summary>What this horse would sell for (the breeds code's figure), or -1 when that code is not in the build.</summary>
        public static int SalePrice(RanchHorse h)
        {
            LookMarket();
            try { if (marketWorth != null && h != null) return System.Convert.ToInt32(marketWorth.Invoke(null, new object[] { h })); } catch { }
            return -1;
        }

        /// <summary>The price factor: 1.3 for a common horse, 0.75 for a rare one ("common cost more, rare cost less").</summary>
        public static float Rarity(RanchHorse h)
        {
            if (RarityOverride != null) return Mathf.Clamp(RarityOverride(h), 0.5f, 1.5f);
            return IsCommon(h) ? 1.3f : 0.75f;
        }

        public static string RarityName(RanchHorse h) => Rarity(h) >= 1f ? "common" : "rare";

        /// <summary>Coins for one lesson in this stat today.</summary>
        public static int Cost(RanchHorse h, int stat)
        {
            float c = BaseCost * Rarity(h) * (1.5f - Get(h, stat));
            return Mathf.Max(10, Mathf.RoundToInt(c / 5f) * 5);
        }

        /// <summary>What one paid lesson adds to this stat (0 to 1 scale).</summary>
        public static float Gain(RanchHorse h, int stat)
        {
            float v = Get(h, stat);
            return Mathf.Min(1f - v, Mathf.Max(MinGain, BaseGain * (1.1f - v)));
        }

        public static float Average(RanchHorse h)
        {
            float s = 0f;
            for (int i = 0; i < StatCount; i++) s += Get(h, i);
            return s / StatCount;
        }

        /// <summary>0 Green, 1 Started, 2 Schooled, 3 Finished, 4 Champion, from the average of the five stats.</summary>
        public static int Level(RanchHorse h)
        {
            float a = Average(h);
            return a < 0.4f ? 0 : a < 0.55f ? 1 : a < 0.7f ? 2 : a < 0.85f ? 3 : 4;
        }

        public static string LevelName(RanchHorse h) => Levels[Level(h)];

        /// <summary>What training does to a horse's sale price: 1 for an untrained horse, about 1.9 for a finished one.</summary>
        public static float ValueFactor(RanchHorse h)
        {
            return h == null ? 1f : Mathf.Max(1f, 1f + 1.5f * (Average(h) - 0.4f));
        }

        static int Day => RanchClock.Instance != null ? RanchClock.Instance.day : Mathf.Max(1, RanchStore.GetInt("ranch_clock_day", 1));
        static string DayKey(RanchHorse h, int stat) => "train_day_" + h.gameObject.name + "_" + stat;

        public static bool TrainedToday(RanchHorse h, int stat) => h != null && RanchStore.GetInt(DayKey(h, stat), 0) >= Day;
        /// <summary>Paid lessons this horse has had, and the coins spent on them.</summary>
        public static int Lessons(RanchHorse h) => h == null ? 0 : RanchStore.GetInt("train_count_" + h.gameObject.name, 0);
        public static int Spent(RanchHorse h) => h == null ? 0 : RanchStore.GetInt("train_spent_" + h.gameObject.name, 0);

        static float Hour => RanchClock.Instance != null ? RanchClock.Instance.hour : 12f;

        public static string HoursText => $"{Clock(OpenHour)} to {Clock(CloseHour)}";
        static string Clock(float h) { int hh = Mathf.FloorToInt(h) % 24; return $"{(hh % 12 == 0 ? 12 : hh % 12)} {(hh < 12 ? "AM" : "PM")}"; }

        /// <summary>True while the trainers are at work.</summary>
        public static bool Open => Hour >= OpenHour && Hour < CloseHour;

        static System.Reflection.MethodInfo canFinish;
        static bool canFinishLooked;

        /// <summary>The game-wide rule: true when something taking this many game hours ends before midnight.
        /// Uses the ranch's shared check (RanchClock.CanFinish) when there is one.</summary>
        public static bool CanFinish(float hours)
        {
            if (!canFinishLooked)
            {
                canFinishLooked = true;
                canFinish = typeof(RanchClock).GetMethod("CanFinish", System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.Static, null, new[] { typeof(float) }, null);
            }
            try { if (canFinish != null) return (bool)canFinish.Invoke(null, new object[] { hours }); } catch { }
            return Hour + hours <= 24f;
        }

        /// <summary>Why no lesson can start at this hour, or null when one can.</summary>
        public static string TimeRefusal(string trainer)
        {
            string who = string.IsNullOrEmpty(trainer) ? "The trainers work" : trainer + " works";
            if (!CanFinish(LessonHours)) return "Not enough time left before midnight to finish that. Try again tomorrow.";
            if (Hour < OpenHour) return $"{who} from {HoursText}. Come back after {Clock(OpenHour)}.";
            if (Hour + LessonHours > CloseHour) return $"{who} from {HoursText}. The last lesson starts at {Clock(CloseHour - LessonHours)}.";
            return null;
        }

        /// <summary>Why this horse cannot have this lesson now, or null when it can.</summary>
        public static string Refusal(RanchHorse h, int stat)
        {
            string late = TimeRefusal(null);
            if (late != null) return late;
            if (h == null) return "Bring a horse along: ride it here.";
            string name = h.Needs != null ? h.Needs.displayName : "Your horse";
            if (!h.Tamed) return "That horse is not yours yet.";
            if (Breeding.IsFoal(h) && Breeding.AgeDays(h) < Breeding.RideDays) return name + " is too young for lessons.";
            if (h.Needs != null && !h.Needs.Fit) return name + " needs feed and water before a lesson.";
            if (Get(h, stat) >= 0.999f) return name + " has nothing left to learn here.";
            if (TrainedToday(h, stat)) return name + " has had this lesson today. Come back tomorrow.";
            return null;
        }

        /// <summary>Buys one lesson. Returns what to tell the player; ok is false when nothing was bought.</summary>
        public static string Buy(RanchHorse h, int stat, string trainer, out bool ok)
        {
            ok = false;
            string no = Refusal(h, stat);
            if (no != null) return no;
            int cost = Cost(h, stat);
            if (!RanchWallet.Spend(cost)) return $"A {LessonNames[stat].ToLowerInvariant()} costs {cost} coins. You have {RanchWallet.Coins}.";
            float before = Get(h, stat), gain = Gain(h, stat);
            Add(h, stat, gain);
            string extra = "";
            if (stat == Obedience)
            {
                // Dressage settles a horse: a quarter of the lesson goes to Calm as well.
                float calm = Get(h, Calm);
                Add(h, Calm, gain * 0.25f);
                int c0 = Points(calm), c1 = Points(Get(h, Calm));
                if (c1 > c0) extra = $", Calm {c0} to {c1}";
            }
            RanchStore.SetInt(DayKey(h, stat), Day);
            RanchStore.SetInt("train_count_" + h.gameObject.name, Lessons(h) + 1);
            RanchStore.SetInt("train_spent_" + h.gameObject.name, Spent(h) + cost);
            RanchStore.Flush();
            ok = true;
            // The lesson takes an hour of the day, and the horse works for it.
            var clock = RanchClock.Instance;
            if (clock != null) clock.hour = Mathf.Min(23.99f, clock.hour + LessonHours);
            if (h.Needs != null) h.Needs.Tick(LessonHours * RanchClock.SecondsPerHour, 0.6f);
            string name = h.Needs != null ? h.Needs.displayName : "Your horse";
            return $"{trainer} worked with {name}. {StatNames[stat]} {Points(before)} to {Points(Get(h, stat))}{extra}.  -{cost} coins";
        }

        public static int Points(float v) => Mathf.RoundToInt(Mathf.Clamp01(v) * 100f);

        // ------------------------------------------------------------------ on the player

        RanchPlayer player;
        TrainerSpot[] spots = new TrainerSpot[0];
        TrainerSpot near, lessonAt;
        float scanAt, findAt, fade, saidUntil;
        string said = "";
        bool pageOpen, busy;
        int pageHorse;
        readonly List<RanchHorse> mine = new List<RanchHorse>();
        float mineAt;
        GUIStyle button, label, small, title, left;
        static Texture2D white;

        public static HorseTraining Instance { get; private set; }
        public static bool IsOpen => Instance != null && (Instance.pageOpen || Instance.lessonAt != null);

        /// <summary>Opens the Training page on a horse (for the Horses list).</summary>
        public static void OpenPage(RanchHorse h)
        {
            if (Instance == null) return;
            Instance.Mine(true);
            int i = h != null ? Instance.mine.IndexOf(h) : -1;
            Instance.pageHorse = Mathf.Max(0, i);
            Instance.pageOpen = true;
            Instance.lessonAt = null;
            RanchHud.MenuOpen = false;
        }

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            SceneManager.sceneLoaded -= OnSceneLoaded;
            SceneManager.sceneLoaded += OnSceneLoaded;
        }

        static void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        {
            var p = FindFirstObjectByType<RanchPlayer>();
            if (p == null || p.GetComponent<HorseTraining>() != null) return;
            p.gameObject.AddComponent<HorseTraining>().player = p;
        }

        void Awake() { Instance = this; RanchPlayer.ExtraOver += Over; }
        void OnDestroy() { if (Instance == this) Instance = null; RanchPlayer.ExtraOver -= Over; }

        bool Blocked => RanchMap.IsOpen || HorseDealer.IsOpen;

        /// <summary>The horse a lesson would be for: the one ridden, else the one you rode last if it is close by.</summary>
        RanchHorse Pupil()
        {
            if (player == null) return null;
            if (player.Mount != null) return player.Mount;
            var c = player.Companion;
            if (c != null && (c.transform.position - player.transform.position).sqrMagnitude < 30f * 30f) return c;
            return null;
        }

        /// <summary>The same horses as on the Horses page, in the same order (user, Dec 28, 2026: "Training includes a horse I sold
        /// and not all of my horses"; B1855). It used to count sold horses, which are only switched off, and to leave out the
        /// ones you caught in the wild.</summary>
        List<RanchHorse> Mine(bool now = false)
        {
            if (!now && Time.unscaledTime < mineAt) return mine;
            mineAt = Time.unscaledTime + 2f;
            mine.Clear();
            mine.AddRange(Market.HorseList.Owned());
            return mine;
        }

        void Update()
        {
            if (player == null) player = GetComponent<RanchPlayer>();
            if (Time.unscaledTime > findAt)
            {
                findAt = Time.unscaledTime + 5f;
                spots = FindObjectsByType<TrainerSpot>(FindObjectsSortMode.None);
            }
            if (Time.unscaledTime < scanAt || player == null) return;
            scanAt = Time.unscaledTime + 0.3f;
            near = null;
            Vector3 p = player.Mount != null ? player.Mount.transform.position : player.transform.position;
            float best = float.MaxValue;
            foreach (var s in spots)
            {
                if (s == null) continue;
                Vector3 d = s.transform.position - p;
                if (Mathf.Abs(d.y) > 8f) continue;
                d.y = 0f;
                float m = d.sqrMagnitude;
                if (m < s.reach * s.reach && m < best) { best = m; near = s; }
            }
            if (lessonAt != null && near != lessonAt) lessonAt = null;          // walked away from the trainer
            if (lessonAt != null && !Open) lessonAt = null;                     // closing time
            ShowTrainers(p);
        }

        // Trainers stand at their place only in working hours. They come and go out of sight (more than 45 m
        // away or behind the camera), so nobody pops in or out in front of the player.
        void ShowTrainers(Vector3 p)
        {
            bool open = Open;
            var cam = Camera.main;
            foreach (var s in spots)
            {
                if (s == null || s.person == null || s.person.activeSelf == open) continue;
                Vector3 at = s.person.transform.position;
                bool unseen = (at - p).sqrMagnitude > 45f * 45f;
                if (!unseen && cam != null)
                {
                    Vector3 v = cam.WorldToViewportPoint(at);
                    unseen = v.z < 0f || v.x < -0.1f || v.x > 1.1f || v.y < -0.1f || v.y > 1.1f;
                }
                if (unseen) s.person.SetActive(open);
            }
        }

        void Say(string s, float seconds = 5f) { said = s; saidUntil = Time.time + seconds; }

        IEnumerator Lesson(TrainerSpot spot, RanchHorse h, int stat)
        {
            busy = true;
            for (float t = 0f; t < 1f; t += Time.unscaledDeltaTime / 0.6f) { fade = t; yield return null; }
            fade = 1f;
            string told = Buy(h, stat, spot.trainer, out bool ok);
            yield return new WaitForSecondsRealtime(ok ? 0.9f : 0.1f);
            Say(told, ok ? 6f : 4.5f);
            for (float t = 1f; t > 0f; t -= Time.unscaledDeltaTime / 0.7f) { fade = t; yield return null; }
            fade = 0f;
            busy = false;
        }

        // ------------------------------------------------------------------ screen

        static float Unit => Mathf.Max(34f, RanchHud.ButtonBase * 0.075f);

        static Rect OfferRect()
        {
            // left edge, a little above mid height: clear of the action buttons (bottom right) and the top rows
            float h = Mathf.Max(44f, RanchHud.ButtonBase * 0.1f);
            float w = Mathf.Min(h * 5.2f, GameScreen.width * 0.6f);
            return Ranch.RanchHud.Side(new Rect(GameScreen.safeArea.x + h * 0.4f, GameScreen.height * 0.44f - h * 1.25f, w, h));
        }

        static Rect LessonRect(int count)
        {
            float u = Unit;
            float w = Mathf.Min(RanchHud.PanelWidth(0.6f), u * 13f);
            float hh = u * (2.6f + count * 1.75f + 1.5f);
            return new Rect((GameScreen.width - w) / 2f, (GameScreen.height - hh) / 2f, w, hh);
        }

        static Rect PageRect()
        {
            var safe = GameScreen.safeArea;
            float w = Mathf.Min(RanchHud.PanelWidth(0.8f), safe.width - 8f);
            float hh = Mathf.Min(GameScreen.height * 0.86f, safe.height - 8f);
            return new Rect(safe.x + (safe.width - w) / 2f, (GameScreen.height - hh) / 2f, w, hh);
        }

        bool Over(Vector2 gui)
        {
            if (busy || pageOpen || lessonAt != null) return true;                  // an open panel takes every touch
            if (Blocked) return false;
            if (RanchHud.MenuOpen && RanchHud.MenuSlot(MenuRow).Contains(gui)) return true;
            return near != null && OfferRect().Contains(gui);
        }

        void Styles()
        {
            if (button != null) return;
            button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
            label = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
            small = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleLeft, wordWrap = true };
            left = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleLeft, fontStyle = FontStyle.Bold, wordWrap = false };
            title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = false };
            if (white == null) white = Texture2D.whiteTexture;
        }

        static void Box(Rect r, Color c)
        {
            GUI.color = c;
            Ranch.RanchHud.Shape(r, white);
            GUI.color = Color.white;
        }

        void OnGUI()
        {
            if (RanchHud.Covered) return;
            Styles();
            int f = Mathf.Max(13, RanchHud.FontBase / 32);
            button.fontSize = f; label.fontSize = f; left.fontSize = f; small.fontSize = Mathf.Max(11, Mathf.RoundToInt(f * 0.82f));
            title.fontSize = Mathf.RoundToInt(f * 1.2f);

            if (!Blocked)
            {
                // The three-dot list's Training row.
                if (RanchHud.MenuOpen && !pageOpen && lessonAt == null)
                {
                    button.fontSize = Mathf.Max(12, RanchHud.FontBase / 38);
                    GUI.color = new Color(1f, 1f, 1f, 0.85f);
                    if (RanchHud.Button(RanchHud.MenuSlot(MenuRow), "Training", button)) { OpenPage(Pupil()); OpenMenus.FromList(); }
                    GUI.color = Color.white;
                    button.fontSize = f;
                }
                // Beside a trainer.
                if (near != null && lessonAt == null && !pageOpen && !busy)
                {
                    string closed = TimeRefusal(near.trainer);
                    GUI.color = new Color(1f, 1f, 1f, closed == null ? 0.92f : 0.6f);
                    string text = closed == null ? "Train with " + near.trainer : "Lessons " + HoursText;
                    if (RanchHud.Button(OfferRect(), text, button))
                    {
                        if (closed != null) Say(closed, 4.5f);
                        else { lessonAt = near; RanchHud.MenuOpen = false; }
                    }
                    GUI.color = Color.white;
                }
                if (lessonAt != null && !busy) DrawLessons(lessonAt);
                if (pageOpen) DrawPage();
            }

            GUI.depth = -40;
            if (fade > 0.001f) Box(new Rect(0f, 0f, GameScreen.width, GameScreen.height), new Color(0f, 0f, 0f, fade));
            if (Time.time < saidUntil && said.Length > 0 && !pageOpen)
            {
                var r = new Rect(GameScreen.width * 0.12f, GameScreen.height * 0.2f, GameScreen.width * 0.76f, f * 3.2f);
                RanchHud.Notice(r, said, label);
            }
        }

        void DrawLessons(TrainerSpot spot)
        {
            GUI.depth = -16;
            var h = Pupil();
            int n = spot.lessons != null ? spot.lessons.Length : 0;
            Rect p = LessonRect(n);
            float u = Unit, pad = u * 0.35f;
            Box(p, new Color(0.08f, 0.07f, 0.06f, 0.9f));
            string name = h != null && h.Needs != null ? h.Needs.displayName : "";
            string head = h == null ? spot.trainer + ": \"Ride your horse over and we'll get to work.\""
                : $"{spot.trainer} at {spot.place}\n{name}: {RarityName(h)} horse, {LevelName(h)}";
            RanchHud.Label(new Rect(p.x + pad, p.y + pad, p.width - pad * 2f, u * 1.9f), head, label);
            float y = p.y + pad + u * 2.1f;
            for (int i = 0; i < n; i++)
            {
                int stat = spot.lessons[i];
                var r = new Rect(p.x + pad, y, p.width - pad * 2f, u * 1.55f);
                y += u * 1.75f;
                string no = Refusal(h, stat);
                if (h == null || no != null)
                {
                    GUI.color = new Color(1f, 1f, 1f, 0.55f);
                    string why = h == null ? "no horse with you" : TimeRefusal(null) != null ? "too late today" : TrainedToday(h, stat) ? "done for today" : Get(h, stat) >= 0.999f ? "fully trained" : "not now";
                    if (RanchHud.Button(r, $"{LessonNames[stat]}: {why}", button) && no != null) Say(no, 4f);
                    GUI.color = Color.white;
                    continue;
                }
                int v = Points(Get(h, stat)), to = Points(Get(h, stat) + Gain(h, stat));
                if (RanchHud.Button(r, $"{LessonNames[stat]}: {Cost(h, stat)} coins\n{StatNames[stat]} {v} to {Mathf.Max(to, v + 1)}", button))
                {
                    lessonAt = null;
                    StartCoroutine(Lesson(spot, h, stat));
                    return;
                }
            }
            var close = new Rect(p.x + p.width * 0.25f, p.yMax - u * 1.3f, p.width * 0.5f, u);
            if (RanchHud.Button(close, "Not today", button)) lessonAt = null;
        }

        static bool Hired(string hand) => RanchStore.GetInt("hand_hired_" + hand, 0) == 1;

        /// <summary>Who trains this stat and what it costs today, for the Training page.</summary>
        static string Where(RanchHorse h, int stat)
        {
            if (h.seaOnly) return "Lives in the sea, so it can't go to a trainer on land.";
            if (Breeding.IsFoal(h) && Breeding.AgeDays(h) < Breeding.RideDays) return "Too young for lessons.";
            bool done = TrainedToday(h, stat);
            string paid = Get(h, stat) >= 0.999f ? "fully trained" : done ? "lesson done today"
                : $"{Cost(h, stat)} coins, +{Mathf.Max(1, Points(Get(h, stat) + Gain(h, stat)) - Points(Get(h, stat)))}";
            switch (stat)
            {
                case Speed: return "Training track by the ranch: " + paid + (Hired("Addie") ? ".  Addie trains it daily, in her wage." : ".  Or hire Addie.");
                case Jumping: return "Training farm near town: " + paid + ".";
                case Turn: return Hired("Caroline") ? "Caroline trains it daily, in her wage. Barrel rounds help too." : "Hire Caroline (barrels), or ride barrel rounds.";
                case Obedience: return "Training farm near town: " + paid + (Hired("Caroline") ? ".  Caroline trains it daily too." : ".");
                default: return "Comes with dressage lessons and quiet rides at a walk.";
            }
        }

        void DrawPage()
        {
            GUI.depth = -16;
            var list = Mine();
            Rect p = PageRect();
            float u = Mathf.Min(Unit, p.height / 12.5f), pad = u * 0.4f;
            Box(p, new Color(0.08f, 0.07f, 0.06f, 0.93f));
            var closeR = new Rect(p.xMax - u * 3.2f - pad, p.y + pad, u * 3.2f, u);
            if (RanchHud.Button(closeR, "Close", button)) { pageOpen = false; OpenMenus.BackToList(); return; }
            if (list.Count == 0)
            {
                RanchHud.Label(new Rect(p.x + pad, p.y + u * 2f, p.width - pad * 2f, u * 3f), "You have no horses to train yet.", label);
                return;
            }
            pageHorse = ((pageHorse % list.Count) + list.Count) % list.Count;
            var h = list[pageHorse];

            // Title row: previous, name, next.
            float bw = u * 1.6f;
            if (list.Count > 1 && RanchHud.Button(new Rect(p.x + pad, p.y + pad, bw, u), "<", button)) pageHorse--;
            if (list.Count > 1 && RanchHud.Button(new Rect(p.x + pad + bw + pad * 0.5f, p.y + pad, bw, u), ">", button)) pageHorse++;
            float tx = p.x + pad * 2f + bw * 2f;
            string breed = BreedName(h);
            string longest = "";
            foreach (var one in list) if (one.Needs.displayName.Length > longest.Length) longest = one.Needs.displayName;
            // On its own line under the buttons when the longest name has no room between them (B1846).
            var nameR = RanchHud.TitlePlace(new Rect(tx, p.y + pad, closeR.x - tx - pad, u), p, pad, $"{longest}  ({list.Count} of {list.Count})", title, out float lower);
            RanchHud.Label(nameR, $"{h.Needs.displayName}  ({pageHorse + 1} of {list.Count})", title);
            int sells = SalePrice(h);
            string line = (string.IsNullOrEmpty(breed) ? "" : breed + ", ") + RarityName(h) + "   ·   Training level: " + LevelName(h)
                + (sells >= 0 ? $"   ·   Sells for {sells} coins" : "")
                + (Lessons(h) > 0 ? $"   ·   {Lessons(h)} lessons, {Spent(h)} coins" : "");
            RanchHud.Label(new Rect(p.x + pad, p.y + pad + lower + u * 1.1f, p.width - pad * 2f, u * 1.2f), line, label);

            // Five rows: name, bar with number, who trains it and the price.
            float y = p.y + pad + lower + u * 2.5f, rowH = (p.yMax - u * 1.5f - y) / StatCount;
            float nameW = Mathf.Min(u * 3.6f, p.width * 0.2f), barW = Mathf.Min(u * 5f, p.width * 0.24f);
            for (int i = 0; i < StatCount; i++)
            {
                var r = new Rect(p.x + pad, y + i * rowH, p.width - pad * 2f, rowH - 3f);
                Box(r, new Color(1f, 1f, 1f, 0.07f));
                float v = Get(h, i);
                RanchHud.Label(new Rect(r.x + pad * 0.5f, r.y, nameW, r.height), StatNames[i], left);
                var bar = new Rect(r.x + nameW + pad, r.y + r.height * 0.36f, barW, r.height * 0.28f);
                Box(bar, new Color(0f, 0f, 0f, 0.55f));
                Box(new Rect(bar.x, bar.y, bar.width * v, bar.height), new Color(0.34f, 0.6f, 0.9f));
                RanchHud.Label(new Rect(bar.xMax + pad * 0.5f, r.y, u * 1.3f, r.height), Points(v).ToString(), left);
                float wx = bar.xMax + pad + u * 1.3f;
                RanchHud.Label(new Rect(wx, r.y, r.xMax - wx - pad * 0.5f, r.height), Where(h, i), small);
            }
            RanchHud.Label(new Rect(p.x + pad, p.yMax - u * 1.4f, p.width - pad * 2f, u * 1.3f),
                $"Common horses and weaker stats cost more to train; rare horses and stronger stats cost less. Trainers work {HoursText}; a lesson takes an hour. One lesson of a kind per horse a day. Riding trains too.", small);
        }
    }
}
