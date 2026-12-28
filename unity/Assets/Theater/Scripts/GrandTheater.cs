using System.Collections;
using System.Collections.Generic;
using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace Theater
{
    /// <summary>
    /// Horse performances at the Grand Theater in the city (backlog B730 to B738; user, Dec 23, 2026: "Begin to build
    /// functionality to have horse performances at Grand Theater in the city", "Player will be a performer with their
    /// horse(s) at Grand Theater"; plan approved: "Good starting approach").
    ///
    /// Two shows a game day, a matinee at 2 PM and an evening show at 7:30 PM. From an hour before curtain, the stage
    /// manager backstage (Marlowe) signs you up for one of three acts:
    ///   dressage to music, ridden: walk, trot, passage, collected canter, a pirouette, piaffe, trot on, halt and salute;
    ///   trick riding, ridden: canter, gallop, the flower hoop, a sprint, halts on the marks, rein back;
    ///   a liberty act, on foot with up to three of your horses loose and following you from mark to mark. The
    ///   theater's horse van brings the ones you pick (20 coins a horse) and takes them home after the show.
    /// A cue card names each move with a beat bar; you do it with the riding buttons (or walk your horses to the lit
    /// mark) before the bar runs out, and sooner scores more. Cues and timing make 70% of the mark and the horse's
    /// training 30%; the mark gives 1 to 5 stars. Pay is by billing (opening act, featured act, headliner, star of
    /// the Grand), stars and the show (evening +25%), with gems for 4 and 5 stars; good shows add stage fame, which
    /// moves your billing up and fills the house. Each show once a day; nothing starts that cannot end before midnight.
    /// Outside the sign-up hours and show times, while the stage is free, Marlowe lets you rehearse any act on the
    /// empty stage: house lights up, empty seats, quiet practice music, no applause, no pay or fame, as often as you
    /// like; the results give the stars, the cues hit and a tip for the weakest cue. A rehearsal writes none of the
    /// show's saves (only the count "theater_rehearsals").
    /// After a show (not a rehearsal) played to the end with 4 or 5 stars, the results offer one encore: three of the
    /// act's flashiest cues on the same stage, to the same house. Two of the three earn a bonus of a quarter of the
    /// show's pay and +3 stage fame, through the same saves as the show; fewer earn nothing extra.
    /// Each new billing earns a keepsake from Marlowe once (featured act a rosette, headliner a framed playbill, star
    /// of the Grand a gilt trophy), kept with the ribbons in the bag (Economy.Ribbons, "theater_keepsake_2" to "_4");
    /// after a 4- or 5-star show a fan letter about your horse comes now and then (3 in 10), with nothing saved.
    /// On the last day of each season (the 28th day of its game month, Rider.Seasons) the evening show is a gala night,
    /// "the Winter Gala" and so on: only a featured act or higher may sign up for it, the house is always full, the pay
    /// is doubled (on top of the evening's +25%) and the fame gained is half again as much, and a 4- or 5-star act
    /// earns a gala rosette once per gala (Economy.Ribbons, "theater_gala_&lt;year&gt;_&lt;season&gt;"). Rehearsals and the
    /// matinee stay as on any other day.
    /// The three-dot list has a Theater page (row 10). Needs no scene wiring beyond the hall (TheaterStage): it adds
    /// itself to the player when the ranch scene loads.
    /// </summary>
    public class GrandTheater : MonoBehaviour
    {
        public const int MenuRow = 10;
        public static readonly float[] Curtain = { 14f, 19.5f };
        static readonly string[] ShowNames = { "matinee", "evening show" };
        public const float SignUpLead = 1f, ShowHours = 1.25f, VanCost = 20;
        public enum Act { Dressage, Trick, Liberty }
        static readonly string[] ActNames = { "Dressage to music", "Trick riding", "Liberty act" };
        static readonly string[] Billings = { "Opening act", "Featured act", "Headliner", "Star of the Grand" };
        static readonly int[] BillingFame = { 0, 40, 120, 300 };
        static readonly int[] BillingPay = { 60, 90, 130, 180 };

        // ------------------------------------------------------------------ saved state

        public static int Fame => RanchStore.GetInt("theater_fame", 0);
        public static int Shows => RanchStore.GetInt("theater_shows", 0);
        public static int BestStars => RanchStore.GetInt("theater_best", 0);
        public static int Rehearsals => RanchStore.GetInt("theater_rehearsals", 0);
        public static int Billing { get { int f = Fame, b = 0; for (int i = 0; i < BillingFame.Length; i++) if (f >= BillingFame[i]) b = i; return b; } }
        public static string BillingName => Billings[Billing];
        /// <summary>Share of the seats taken: about a third for a newcomer, full for the star of the Grand.</summary>
        public static float Fill => Mathf.Clamp01(0.35f + 0.65f * Fame / 300f);
        static int Day => RanchClock.Instance != null ? RanchClock.Instance.day : Mathf.Max(1, RanchStore.GetInt("ranch_clock_day", 1));
#if UNITY_EDITOR
        static float stillHour = -1f;
        static float Hour => stillHour >= 0f ? stillHour : RanchClock.Instance != null ? RanchClock.Instance.hour : 12f;

        /// <summary>Editor stills only (Theater.EditorTools.TheaterHudShots): 0 nothing, 1 the Theater page, 2 signing
        /// up for the matinee, 3 a cue card in the dressage act, 4 the results. Saves nothing.</summary>
        public void ForStill(int mode)
        {
            stage = FindFirstObjectByType<TheaterStage>();
            player = FindFirstObjectByType<RanchPlayer>();
            stillHour = mode == 0 ? -1f : 13.25f;
            pageOpen = mode == 1;
            signUp = mode == 2;
            running = mode == 3;
            results = mode == 4;
            nearManager = mode == 2;
            rehearsal = false;
            busy = false; fade = 0f; said = ""; saidUntil = 0f;
            picks.Clear();
            chosen = Act.Liberty;
            act = Act.Dressage;
            show = 0;
            cues = Routine(Act.Dressage);
            cue = 2;
            gapUntil = 0f;
            cueAt = Time.time - 3f;
            cueNote = ""; cueNoteUntil = 0f;
            lastStars = 4; lastCoins = 50; lastGems = 1; lastFameChange = 8;
            lastLine = "7 of 9 cues.  +50 coins, +16 XP  +1 gem";
            encore = false; encoreOffer = true; lastShowCoins = 50; encoreLine = "";
            // 5: rehearsal sign-up (mid-morning, stage free), 6: rehearsal results, 7: results with a keepsake and a fan letter.
            if (mode >= 5)
            {
                stillHour = 10.5f;
                rehearsal = mode != 7;
                signUp = mode == 5;
                nearManager = mode == 5;
                results = mode >= 6;
                encoreOffer = false;
                if (mode == 6) { lastStars = 3; lastCoins = 0; lastGems = 0; lastFameChange = 0; lastLine = "6 of 9 cues.\nTip: Passage: hold it longer on the beat."; }
                if (mode == 7) { stillHour = 15.5f; lastStars = 5; lastFameChange = 12; noteLine = "Marlowe hands you a Featured act ribbon: it's in your bag.\nA letter from June in row F: \"Your horse bowed right to me, I'm sure of it!\""; fanLetter = true; }
            }
        }
#else
        static float Hour => RanchClock.Instance != null ? RanchClock.Instance.hour : 12f;
#endif
        // ------------------------------------------------------------------ gala night

        public const int GalaBilling = 1;                                   // featured act or higher
        public const float GalaPay = 2f, GalaFame = 1.5f;
        /// <summary>True on the last day of a season: tonight's evening show is the season's gala.</summary>
        public static bool GalaDay => Rider.Seasons.DayOfSeason(Day) == Rider.Seasons.DaysPerSeason;
        /// <summary>"Winter Gala": the gala of this season.</summary>
        public static string GalaName => Rider.Seasons.Name(Rider.Seasons.Of(Day)) + " Gala";
        /// <summary>True when this show (0 matinee, 1 evening) is a gala night today.</summary>
        public static bool Gala(int show) => show == 1 && GalaDay;
        static string GalaKey => $"theater_gala_{Rider.Seasons.Year(Day)}_{(int)Rider.Seasons.Of(Day)}";
        /// <summary>The show's name for lines: "evening show", or "Winter Gala" on gala night.</summary>
        static string ShowName(int show) => Gala(show) ? GalaName : ShowNames[show];
        /// <summary>Marlowe's word when the billing is too low for tonight's gala, or null.</summary>
        static string GalaRefusal(int show) => Gala(show) && Billing < GalaBilling
            ? $"Marlowe: \"The {GalaName} is for featured acts. Come back next season!\"" : null;

        public static bool Done(int show) => RanchStore.GetInt("theater_done_" + show, 0) >= Day;

        /// <summary>The show you can sign up for now (0 matinee, 1 evening), or -1.</summary>
        public static int OpenShow()
        {
            for (int i = 0; i < Curtain.Length; i++)
            {
                if (Done(i)) continue;
                float h = Hour;
                if (h >= Curtain[i] - SignUpLead && h <= Curtain[i] + 0.25f && Curtain[i] + ShowHours <= 23.99f) return i;
            }
            return -1;
        }

        /// <summary>True outside every show's sign-up hour and show time (a show already performed today leaves
        /// the stage free): Marlowe then lets you rehearse.</summary>
        public static bool StageFree()
        {
            float h = Hour;
            for (int i = 0; i < Curtain.Length; i++)
                if (!Done(i) && h >= Curtain[i] - SignUpLead && h < Curtain[i] + ShowHours) return false;
            return true;
        }

        static string Clock(float h)
        {
            int hh = Mathf.FloorToInt(h) % 24, mm = Mathf.RoundToInt((h - Mathf.Floor(h)) * 60f);
            return $"{(hh % 12 == 0 ? 12 : hh % 12)}{(mm > 0 ? ":" + mm.ToString("00") : "")} {(hh < 12 ? "AM" : "PM")}";
        }

        /// <summary>Why no show can be signed up for now (null when one can).</summary>
        public static string Refusal()
        {
            if (OpenShow() >= 0) return null;
            float h = Hour;
            for (int i = 0; i < Curtain.Length; i++)
                if (!Done(i) && h < Curtain[i] - SignUpLead)
                    return $"The {ShowName(i)} goes up at {Clock(Curtain[i])}. Sign up from {Clock(Curtain[i] - SignUpLead)}.";
            return "No more shows today. Tomorrow: the matinee at 2 PM and the evening show at 7:30 PM.";
        }

        // ------------------------------------------------------------------ on the player

        RanchPlayer player;
        TheaterStage stage;
        float findAt, scanAt;
        bool nearManager, inside, hallShown = true, hallLit = true;
        public static GrandTheater Instance { get; private set; }
        /// <summary>A page of the theater to read or choose from is up, not an act you are riding (for the clock, B1835).</summary>
        public static bool MenuUp => Instance != null && (Instance.signUp || Instance.pageOpen || Instance.results);
        public static bool IsOpen => Instance != null && (Instance.signUp || Instance.pageOpen || Instance.running || Instance.results);

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            SceneManager.sceneLoaded -= OnSceneLoaded;
            SceneManager.sceneLoaded += OnSceneLoaded;
        }

        static void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        {
            var p = FindFirstObjectByType<RanchPlayer>();
            if (p == null || p.GetComponent<GrandTheater>() != null) return;
            p.gameObject.AddComponent<GrandTheater>().player = p;
        }

        void Awake() { Instance = this; RanchPlayer.ExtraOver += Over; Backlog.Dressage.PirouetteDone += OnPirouette; }
        void OnDestroy() { if (Instance == this) Instance = null; RanchPlayer.ExtraOver -= Over; Backlog.Dressage.PirouetteDone -= OnPirouette; }

        static bool Blocked => RanchMap.IsOpen || Backlog.HorseDealer.IsOpen || Training.HorseTraining.IsOpen;

        void Update()
        {
            if (player == null) player = GetComponent<RanchPlayer>();
            if (Time.unscaledTime > findAt) { findAt = Time.unscaledTime + 4f; if (stage == null) stage = FindFirstObjectByType<TheaterStage>(); }
            if (stage != null) TheaterPlaybill.Ensure(stage);   // the playbill beside Marlowe, once per hall
            if (stage == null || player == null) return;
            Vector3 p = Body;
            if (Time.unscaledTime >= scanAt)
            {
                scanAt = Time.unscaledTime + 0.3f;
                inside = stage.Inside(p);
                Vector3 d = stage.boxCenter - p;
                d.y = 0f;
                ShowHall(d.sqrMagnitude < 220f * 220f, inside);
                nearManager = inside && stage.manager != null && (stage.manager.position - p).sqrMagnitude < 5.5f * 5.5f;
                if (!nearManager && signUp) signUp = false;
                if (!inside && !running && vanHorses.Count > 0) SendVanHome();
                ShowAudience();
                int open = OpenShow();                                   // the house's murmur and the orchestra tuning up
                TheaterAmbience.For(stage).Set(inside, seated, running, open >= 0 ? (Curtain[open] - Hour) * 60f : -1f, Day * 2 + open);
            }
            if (running) RunCue();
            if (running || results) FollowSpot();
        }

        Vector3 Body => player.Mount != null ? player.Mount.transform.position : player.transform.position;

        // The hall is drawn when you are near (so it is there the moment you step through the doors), but its
        // lamps burn only while you are in it: it lies under the street, and its strong lights would otherwise
        // reach up through the ground and take the two light places of the buildings above.
        void ShowHall(bool on, bool lit)
        {
            if (on != hallShown)
            {
                hallShown = on;
                foreach (var r in stage.renderers) if (r != null) r.enabled = on;
            }
            if (lit != hallLit)
            {
                hallLit = lit;
                foreach (var l in stage.lights) if (l != null) l.enabled = lit;
            }
        }

        // The house fills from an hour before curtain, and empties after the show.
        void ShowAudience()
        {
            bool on = running || results || busy;                          // busy: the curtain-raiser runs past the sign-up window
            bool house = on ? !rehearsal : OpenShow() >= 0;                 // a rehearsal plays to empty seats
            float fill = (on ? gala : Gala(OpenShow())) ? 1f : Fill;   // a gala is always a full house
            int groups = house ? Mathf.Clamp(Mathf.CeilToInt(fill * stage.audience.Length), 1, stage.audience.Length) : 0;
            for (int i = 0; i < stage.audience.Length; i++)
                if (stage.audience[i] != null && stage.audience[i].activeSelf != (i < groups)) stage.audience[i].SetActive(i < groups);
            seated = stage.audience.Length > 0 ? groups / (float)stage.audience.Length : 0f;
        }

        float seated;                                                       // share of the house seated, for the murmur

        // The hall lies under the street: inside, the sky's light and the sun are not there. The clock sets them
        // every frame (Ranch.RanchClock.Update), so they are only turned down for this frame's drawing.
        void LateUpdate()
        {
            if (!inside) return;
            TheaterStage.LightInside();
            var clock = RanchClock.Instance;
            var sun = clock != null ? clock.GetComponent<Light>() : null;
            if (sun != null) sun.intensity = 0f;
        }

        // ------------------------------------------------------------------ sign-up

        bool signUp, pageOpen, results, busy, rehearsal;
        Act chosen;
        readonly List<RanchHorse> picks = new List<RanchHorse>();
        readonly List<RanchHorse> mine = new List<RanchHorse>();
        string said = "";
        float saidUntil, fade;

        void Say(string s, float seconds = 5f) { said = s; saidUntil = Time.time + seconds; }

        List<RanchHorse> Mine()
        {
            mine.Clear();
            foreach (var h in FindObjectsByType<RanchHorse>(FindObjectsInactive.Include, FindObjectsSortMode.None))
                if (h != null && !h.wild && h.Tamed && h.Needs != null) mine.Add(h);
            mine.Sort((a, b) => string.CompareOrdinal(a.Needs.displayName, b.Needs.displayName));
            return mine;
        }

        RanchHorse WithYou()
        {
            if (player.Mount != null) return player.Mount;
            var c = player.Companion;
            if (c != null && (c.transform.position - player.transform.position).sqrMagnitude < 30f * 30f) return c;
            return null;
        }

        void OpenSignUp(bool rehearse = false)
        {
            signUp = true;
            rehearsal = rehearse;
            RanchHud.MenuOpen = false;
            chosen = player.Mount != null ? Act.Dressage : Act.Liberty;
            picks.Clear();
            var w = WithYou();
            if (w != null) picks.Add(w);
            Mine();
        }

        static string HorseName(RanchHorse h) => h != null && h.Needs != null ? h.Needs.displayName : "your horse";

        /// <summary>Why this act cannot go on now, or null.</summary>
        string ActRefusal(Act a)
        {
            if (rehearsal) { if (!StageFree()) return "The stage is needed for a show now."; }
            else if (OpenShow() < 0) return Refusal();
            else if (GalaRefusal(OpenShow()) != null) return GalaRefusal(OpenShow());
            if (a != Act.Liberty)
            {
                if (player.Mount == null) return "Ride your horse in for a ridden act.";
                if (player.Mount.Needs != null && !player.Mount.Needs.Fit) return HorseName(player.Mount) + " needs feed and water before a show.";
                return null;
            }
            if (picks.Count == 0) return "Pick at least one horse for the liberty act.";
            foreach (var h in picks) if (h.Needs != null && !h.Needs.Fit) return HorseName(h) + " needs feed and water before a show.";
            int van = VanCount();
            if (!rehearsal && van > 0 && RanchWallet.Coins < van * (int)VanCost) return $"The horse van costs {van * (int)VanCost} coins. You have {RanchWallet.Coins}.";
            return null;
        }

        int VanCount()
        {
            int n = 0;
            foreach (var h in picks) if (h != null && !stage.Inside(h.transform.position)) n++;
            return n;
        }

        // ------------------------------------------------------------------ the act

        enum Kind { Gait, Passage, Piaffe, CollectedCanter, PirouetteL, PirouetteR, TrotOn, HaltMark, Jump, Sprint, ReinBack, CanterToMark, LeadToMark, StandMark }

        struct Cue
        {
            public Kind kind; public int value; public float window; public string text, hint;
            public Cue(Kind k, int v, float w, string t, string h) { kind = k; value = v; window = w; text = t; hint = h; }
        }

        static Cue[] Routine(Act a)
        {
            switch (a)
            {
                case Act.Dressage:
                    return new[]
                    {
                        new Cue(Kind.Gait, 1, 7f, "Walk on", "Gait up to a walk"),
                        new Cue(Kind.Gait, 2, 7f, "Trot", "One gait up"),
                        new Cue(Kind.Passage, 0, 10f, "Passage", "Dressage, then Passage: hold it"),
                        new Cue(Kind.CollectedCanter, 0, 9f, "Collected canter", "Collected on, gait up to the canter"),
                        new Cue(Kind.PirouetteL, 0, 12f, "Canter pirouette left", "At the canter: Pirouette left"),
                        new Cue(Kind.Piaffe, 0, 10f, "Piaffe", "Dressage: Piaffe, and hold it"),
                        new Cue(Kind.TrotOn, 0, 8f, "Trot on", "A free trot: Collected off, no move"),
                        new Cue(Kind.HaltMark, 0, 14f, "Halt and salute on the center mark", "Ride to the lit mark and halt"),
                    };
                case Act.Trick:
                    return new[]
                    {
                        new Cue(Kind.Gait, 3, 8f, "Canter", "Gait up to the canter"),
                        new Cue(Kind.Gait, 4, 7f, "Gallop!", "Gait up once more"),
                        new Cue(Kind.Jump, 0, 14f, "Through the flower hoop!", "Ride at the hoop and jump"),
                        new Cue(Kind.Sprint, 0, 9f, "Sprint!", "From the gallop, sprint"),
                        new Cue(Kind.HaltMark, 1, 14f, "Halt on the lit mark", "Ride to the glowing mark and stop"),
                        new Cue(Kind.ReinBack, 0, 7f, "Rein back", "From the halt, gait down"),
                        new Cue(Kind.CanterToMark, 4, 14f, "Canter to the lit mark", "At a canter or faster"),
                        new Cue(Kind.Jump, 0, 14f, "The hoop again!", "Ride at the hoop and jump"),
                        new Cue(Kind.HaltMark, 0, 14f, "Halt on the center mark for the bow", "Ride to the lit mark and stop"),
                    };
                default:
                    return new[]
                    {
                        new Cue(Kind.LeadToMark, 1, 11f, "To the lit mark", "Walk there; your horses follow"),
                        new Cue(Kind.LeadToMark, 2, 12f, "Across to the lit mark", "Walk there; your horses follow"),
                        new Cue(Kind.LeadToMark, 4, 11f, "Back to the lit mark", "Walk there; your horses follow"),
                        new Cue(Kind.LeadToMark, 3, 12f, "Across to the lit mark", "Walk there; your horses follow"),
                        new Cue(Kind.StandMark, 0, 14f, "Stand them on the center mark", "Stop on the mark and let them settle"),
                        new Cue(Kind.LeadToMark, 2, 12f, "To the lit mark", "Walk there; your horses follow"),
                        new Cue(Kind.LeadToMark, 1, 12f, "Across to the lit mark", "Walk there; your horses follow"),
                        new Cue(Kind.StandMark, 0, 14f, "The bow: all on the center mark", "Stop on the mark and let them settle"),
                    };
            }
        }

        bool running;
        Act act;
        int show;
        Cue[] cues;
        int cue;
        float cueAt, gapUntil, offStageFor, score, holdFor;
        int hits, jumpsAt;
        float[] cueScore;                                                   // each cue's points (0 when missed), for the rehearsal tip
        bool pirouetteDone;
        string cueNote = "";
        float cueNoteUntil;
        readonly List<RanchHorse> actHorses = new List<RanchHorse>();
        readonly List<RanchHorse> vanHorses = new List<RanchHorse>();
        readonly Dictionary<RanchHorse, (Vector3, float)> vanFrom = new Dictionary<RanchHorse, (Vector3, float)>();
        // results
        int lastStars, lastCoins, lastGems, lastFameChange;
        string lastLine = "";
        AudioSource music, crowd;
        // the encore: offered once after a 4- or 5-star show
        public const int EncoreCues = 2, EncoreFame = 3;                    // cues of 3 to hit for the bonus, and its fame
        public const float EncoreShare = 0.25f;                             // the bonus: a quarter of the show's pay
        bool encore, encoreOffer;
        int lastShowCoins;
        string encoreLine = "";
        bool gala;                                                          // this show is tonight's gala
        string galaName = "", galaKey = "";
        // Marlowe's keepsakes for each new billing (once each, kept with the ribbons in the bag) and fan letters
        string noteLine = "";
        bool fanLetter;                                                     // the note ends with a fan letter (two rows)
        static readonly string[] Keepsakes = { "", "Featured act ribbon", "framed Headliner playbill", "gilt Star of the Grand Theater trophy" };
        static readonly string[] FanLetters =
        {
            "{0}: \"I cried at the halt and salute. {1} looked right at me!\" Ada, row F",
            "{0}: \"My little girl now wants to ride just like you and {1}.\" Mrs. Pell",
            "{0}: \"Forty years of theater and I have never seen a horse like {1}.\" Walt, the usher",
            "{0}: \"We drove two hours to see {1}. Worth every mile.\" The Okafor family",
            "{0}: \"I drew {1} on my program. Please say hi to {1} for me!\" Theo, age 7",
            "{0}: \"You and {1} made my grandmother's birthday.\" June",
            "{0}: \"I hum the music all the way home. Give {1} an apple from me.\" Rosa",
            "{0}: \"{1} bowed and the whole balcony stood up.\" Mr. Lindqvist",
            "{0}: \"I'm learning to ride because of {1}.\" Priya",
            "{0}: \"Best seat in the house was wherever {1} was.\" Hal and Dottie",
            "{0}: \"My dad never claps. He clapped for {1}!\" Sam",
            "{0}: \"Thank you and {1} for a night we won't forget.\" The Moreno twins"
        };

        /// <summary>The encore's three cues: the act's hardest and flashiest, taken from its routine.</summary>
        static Cue[] EncoreRoutine(Act a)
        {
            var r = Routine(a);
            int[] pick = a == Act.Dressage ? new[] { 3, 4, 5 }             // collected canter, pirouette, piaffe
                : a == Act.Trick ? new[] { 1, 2, 3 }                        // gallop, the flower hoop, sprint
                : new[] { 1, 2, 7 };                                        // across, back across, the bow on the center mark
            var e = new Cue[pick.Length];
            for (int i = 0; i < pick.Length; i++) e[i] = r[pick[i]];
            e[0].window = Mathf.Max(e[0].window, 10f);                     // the first starts from the halt
            return e;
        }

        /// <summary>Why the encore cannot go on now, or null.</summary>
        string EncoreRefusal()
        {
            if (!inside || !stage.Inside(Body)) return "Come back on stage for the encore.";
            if (act != Act.Liberty && player.Mount == null) return "Get back on your horse for the encore.";
            if (act == Act.Liberty && player.Mount != null) return "Get off for the liberty encore.";
            return null;
        }

        // Back out of a start that can't go on: fade the screen back in and hand the controls back.
        IEnumerator Abort(string why)
        {
            for (float t = 1f; t > 0f; t -= Time.unscaledDeltaTime / 0.5f) { fade = t; yield return null; }
            fade = 0f;
            busy = false;
            Say(why);
        }

        IEnumerator BeginEncore()
        {
            busy = true;
            results = false;
            encoreOffer = false;                                            // one encore a show
            encore = true;
            encoreLine = "";
            for (float t = 0f; t < 1f; t += Time.unscaledDeltaTime / 0.5f) { fade = t; yield return null; }
            fade = 1f;
            CancelInvoke(nameof(StableAfterBow));
            if (act != Act.Liberty && player.Mount == null)
            {
                encore = false;
                results = true;
                yield return Abort("The encore is ridden: get back in the saddle first.");
                yield break;
            }
            if (act == Act.Liberty)
            {
                PlacePlayer(stage.start.position, stage.start);
                int k = 0;
                foreach (var h in actHorses)
                {
                    if (h == null) continue;
                    if (!h.gameObject.activeSelf) h.gameObject.SetActive(true);
                    h.CancelStall();
                    Vector3 side = stage.start.right * (k == 0 ? -2.2f : k == 1 ? 2.2f : 0f) - stage.start.forward * (k == 2 ? 2.6f : 0.6f);
                    h.PlaceAt(stage.start.position + side + Vector3.up * 0.1f, stage.start.eulerAngles.y);
                    h.SetSafeSpot(stage.start.position + side);
                    h.StayWith(player.transform, true);
                    k++;
                }
            }
            else
            {
                var m = player.Mount;
                m.PlaceAt(stage.start.position + Vector3.up * 0.1f, stage.start.eulerAngles.y);
                m.SetSafeSpot(stage.start.position);
                player.SetSafeSpot(stage.start.position);
                while (m.Gait > 0) m.StepGait(-1);
            }
            if (stage.hoop != null) stage.hoop.SetActive(act == Act.Trick);
            TheaterProps.Show(stage, act);                                  // the act's stage dressing again for the encore
            foreach (var ch in actHorses) TheaterCostume.Dress(ch);         // the act's costume again for the encore
            if (player.riderFigure != null) TheaterRiderCostume.Dress(player.riderFigure.gameObject);
            foreach (var l in stage.houseLights) if (l != null) l.intensity *= 0.35f;
            cues = EncoreRoutine(act);
            cueScore = new float[cues.Length];
            cue = 0;
            hits = 0;
            score = 0f;
            offStageFor = 0f;
            running = true;
            gapUntil = Time.time + 4f;
            cueAt = gapUntil;
            StartCue();
            PlayMusic(act);
            Applause(0.8f);                                                 // the house calls you back
            Say("Encore! Three more for the house.", 3f);
            yield return new WaitForSecondsRealtime(0.3f);
            for (float t = 1f; t > 0f; t -= Time.unscaledDeltaTime / 0.6f) { fade = t; yield return null; }
            fade = 0f;
            busy = false;
        }

        /// <summary>The keepsakes you have been given, for the bag's Ribbons page (B1765).</summary>
        public static System.Collections.Generic.List<(string what, string result, int cup)> KeepsakesGiven()
        {
            var list = new System.Collections.Generic.List<(string, string, int)>();
            for (int b = 1; b < Keepsakes.Length; b++)
                if (RanchStore.GetInt("theater_keepsake_" + (b + 1), 0) != 0)
                    list.Add((Keepsakes[b], $"from Marlowe, for your billing as {Billings[b]}", b == 3 ? 2 : b == 2 ? 1 : 0));
            return list;
        }

        /// <summary>Marlowe's keepsake for each billing reached from <paramref name="from"/> up to <paramref name="to"/>,
        /// each given once (theater_keepsake_2 to _4), put in the bag with the ribbons; the note for the results, or "".</summary>
        static string GiveKeepsakes(int from, int to)
        {
            string note = "";
            for (int b = from + 1; b <= to && b < Keepsakes.Length; b++)
            {
                string key = "theater_keepsake_" + (b + 1);
                if (b < 1 || RanchStore.GetInt(key, 0) != 0) continue;
                Economy.Ribbons.Record(Keepsakes[b], 0, $"from Marlowe, for your billing as {Billings[b]}", b == 3 ? 2 : b == 2 ? 1 : 0);
                RanchStore.SetInt(key, 1);
                note += (note.Length > 0 ? "\n" : "") + $"Marlowe hands you a {Keepsakes[b]}: it's in your bag.";
            }
            if (note.Length > 0) RanchStore.Flush();
            return note;
        }

        // The encore's end: the bonus (through the show's own pay and fame saves) or a kind word, then the bows.
        void EndEncore(string why)
        {
            encore = false;
            if (why.Length == 0 && hits >= EncoreCues)
            {
                int billing = Billing;
                int bonus = Mathf.Max(1, Mathf.RoundToInt(lastShowCoins * EncoreShare));
                RanchStore.SetInt("theater_fame", Fame + EncoreFame);
                string pay = RanchWallet.Earn(bonus, hits * 2);
                RanchStore.Flush();
                lastCoins += bonus;
                lastFameChange += EncoreFame;
                int newBilling = Billing;
                encoreLine = $"Encore: {hits} of {cues.Length} cues!  {pay}  +{EncoreFame} stage fame"
                    + (newBilling > billing ? $"\nYou're billed as {Billings[newBilling]} from now on!" : "");
                if (newBilling > billing)
                {
                    string gift = GiveKeepsakes(billing, newBilling);
                    if (gift.Length > 0) noteLine = noteLine.Length > 0 ? noteLine + "\n" + gift : gift;
                }
                Applause(1f);
            }
            else
            {
                encoreLine = (why.Length > 0 ? why + "\n" : "") + $"Encore: {hits} of {cues.Length} cues. The house loved you anyway: no bonus this time.";
                Applause(0.6f);
            }
            StableActHorses();
            results = true;
        }

        void OnPirouette(string move)
        {
            if (!running || cues == null || cue >= cues.Length || Time.time < gapUntil) return;
            var k = cues[cue].kind;
            if ((k == Kind.PirouetteL && move == "PirouetteLeft") || (k == Kind.PirouetteR && move == "PirouetteRight")) pirouetteDone = true;
        }

        IEnumerator Begin(Act a)
        {
            busy = true;
            signUp = false;
            show = rehearsal ? -1 : OpenShow();
            gala = !rehearsal && Gala(show);
            galaName = gala ? GalaName : "";
            galaKey = gala ? GalaKey : "";
            act = a;
            for (float t = 0f; t < 1f; t += Time.unscaledDeltaTime / 0.7f) { fade = t; yield return null; }
            fade = 1f;

            // The house fills and the curtain goes up.
            var clock = RanchClock.Instance;
            if (!rehearsal && clock != null && clock.hour < Curtain[show]) clock.hour = Curtain[show];
            if (!rehearsal && Billing >= TheaterTroupe.MinBilling && TheaterTroupe.CanPlay(stage)) yield return CurtainRaiser();   // the Silverline Ponies open the show
            if (a != Act.Liberty && player.Mount == null)                   // got off while the ponies played
            {
                yield return Abort("A ridden act needs you in the saddle: sign up again when you're ready.");
                yield break;
            }
            CancelInvoke(nameof(StableAfterBow));                           // the last act's horses go home first (no costume or "follow me" left on them)
            UndressAll();
            StableActHorses();
            actHorses.Clear();
            if (a == Act.Liberty)
            {
                if (player.Mount != null) player.GetOff();
                int van = VanCount();
                if (van > 0 && !rehearsal) RanchWallet.Spend(van * (int)VanCost);     // the van is free for a rehearsal
                PlacePlayer(stage.start.position, stage.start);
                int k = 0;
                foreach (var h in picks)
                {
                    if (h == null) continue;
                    if (!stage.Inside(h.transform.position) && !vanFrom.ContainsKey(h))
                    {
                        vanFrom[h] = (h.transform.position, h.transform.eulerAngles.y);
                        vanHorses.Add(h);
                    }
                    if (!h.gameObject.activeSelf) h.gameObject.SetActive(true);
                    h.CancelStall();
                    Vector3 side = stage.start.right * (k == 0 ? -2.2f : k == 1 ? 2.2f : 0f) - stage.start.forward * (k == 2 ? 2.6f : 0.6f);
                    h.PlaceAt(stage.start.position + side + Vector3.up * 0.1f, stage.start.eulerAngles.y);
                    h.SetSafeSpot(stage.start.position + side);
                    h.StayWith(player.transform, true);
                    actHorses.Add(h);
                    k++;
                }
            }
            else
            {
                var m = player.Mount;
                m.PlaceAt(stage.start.position + Vector3.up * 0.1f, stage.start.eulerAngles.y);
                m.SetSafeSpot(stage.start.position);
                player.SetSafeSpot(stage.start.position);
                while (m.Gait > 0) m.StepGait(-1);
                actHorses.Add(m);
            }
            if (stage.hoop != null) stage.hoop.SetActive(a == Act.Trick);
            TheaterProps.Show(stage, a);                                // arena letters, pedestals or pennants for the act
            foreach (var ch in actHorses) TheaterCostume.Dress(ch);     // plume and spangled show blanket for the act
            if (player.riderFigure != null) TheaterRiderCostume.Dress(player.riderFigure.gameObject);   // red show coat and top hat
            if (!rehearsal) foreach (var l in stage.houseLights) if (l != null) l.intensity *= 0.35f;   // a rehearsal keeps the house lights up
            cues = Routine(a);
            cueScore = new float[cues.Length];
            cue = 0;
            hits = 0;
            score = 0f;
            offStageFor = 0f;
            running = true;
            gapUntil = Time.time + 4f;               // "Curtain up" and a count of three before the first cue
            cueAt = gapUntil;
            StartCue();
            PlayMusic(a);
            Say(rehearsal ? $"Rehearsal: {ActNames[(int)a]} on the empty stage." : $"Curtain up! {ActNames[(int)a]} at the {(gala ? galaName : ShowNames[show])}.", 3.5f);
            yield return new WaitForSecondsRealtime(0.5f);
            for (float t = 1f; t > 0f; t -= Time.unscaledDeltaTime / 0.8f) { fade = t; yield return null; }
            fade = 0f;
            busy = false;
        }

        bool troupeOn;

        // A featured act or higher waits in the wings while the Silverline Ponies open the show (TheaterTroupe).
        IEnumerator CurtainRaiser()
        {
            var (at, yaw) = TheaterTroupe.Wing(stage);
            var m = player.Mount;
            if (m != null) { m.PlaceAt(at + Vector3.up * 0.1f, yaw); m.SetSafeSpot(at); player.SetSafeSpot(at); while (m.Gait > 0) m.StepGait(-1); }
            else { PlacePlayer(at, stage.start); player.transform.rotation = Quaternion.Euler(0f, yaw, 0f); }
            troupeOn = true;
            Say($"Curtain up! {char.ToUpper(TheaterTroupe.Name[0]) + TheaterTroupe.Name.Substring(1)} open the show.", 3.5f);
            for (float t = 1f; t > 0f; t -= Time.unscaledDeltaTime / 0.6f) { fade = t; yield return null; }
            fade = 0f;
            yield return TheaterTroupe.Play(stage, () => troupeOn = false, Applause);
            troupeOn = false;
            for (float t = 0f; t < 1f; t += Time.unscaledDeltaTime / 0.5f) { fade = t; yield return null; }
            fade = 1f;
        }

        void PlacePlayer(Vector3 at, Transform face)
        {
            var body = player.GetComponent<CharacterController>();
            bool was = body != null && body.enabled;
            if (body != null) body.enabled = false;
            player.transform.SetPositionAndRotation(at + Vector3.up * 0.1f, Quaternion.Euler(0f, face.eulerAngles.y, 0f));
            if (body != null) body.enabled = was;
            Physics.SyncTransforms();
            player.SetSafeSpot(at);
        }

        void StartCue()
        {
            pirouetteDone = false;
            holdFor = 0f;
            jumpsAt = player.Mount != null ? player.Mount.JumpsTaken : 0;
            for (int i = 0; i < stage.markGlows.Length; i++)
            {
                bool lit = cues != null && cue < cues.Length && (cues[cue].kind == Kind.HaltMark || cues[cue].kind == Kind.CanterToMark
                    || cues[cue].kind == Kind.LeadToMark || cues[cue].kind == Kind.StandMark) && cues[cue].value == i;
                if (stage.markGlows[i] != null) stage.markGlows[i].SetActive(lit);
            }
        }

        bool Near(Vector3 p, int mark, float r)
        {
            if (mark < 0 || mark >= stage.marks.Length || stage.marks[mark] == null) return false;
            Vector3 d = stage.marks[mark].position - p;
            d.y = 0f;
            return d.sqrMagnitude < r * r;
        }

        bool Met(Cue c)
        {
            var h = player.Mount;
            var dr = Backlog.Dressage.Instance;
            switch (c.kind)
            {
                case Kind.Gait: return h != null && h.Gait == c.value && !h.Backing;
                case Kind.Passage: return dr != null && dr.On && dr.MoveName == "Passage" && dr.Held >= 1.5f;
                case Kind.Piaffe: return dr != null && dr.On && dr.MoveName == "Piaffe" && dr.Held >= 1.5f;
                case Kind.CollectedCanter: return h != null && dr != null && dr.On && dr.Collected && h.Gait == 3 && dr.MoveName == "None";
                case Kind.PirouetteL:
                case Kind.PirouetteR: return pirouetteDone;
                case Kind.TrotOn: return h != null && h.Gait == 2 && (dr == null || !dr.On || (!dr.Collected && dr.MoveName == "None"));
                case Kind.HaltMark: return h != null && h.Gait == 0 && h.Speed < 0.3f && !h.Backing && Near(h.transform.position, c.value, 2.6f);
                case Kind.Jump: return h != null && h.JumpsTaken > jumpsAt && h.LastJumpClean;
                case Kind.Sprint: return h != null && h.Sprinting;
                case Kind.ReinBack: return h != null && h.Backing && h.Speed > 0.2f;
                case Kind.CanterToMark: return h != null && h.Gait >= 3 && Near(h.transform.position, c.value, 3.2f);
                case Kind.LeadToMark:
                {
                    if (!Near(player.transform.position, c.value, 2.4f)) return false;
                    foreach (var a in actHorses) if (a == null || !Near(a.transform.position, c.value, 6f)) return false;
                    return true;
                }
                case Kind.StandMark:
                {
                    if (!Near(player.transform.position, c.value, 2.4f)) { holdFor = 0f; return false; }
                    foreach (var a in actHorses) if (a == null || !Near(a.transform.position, c.value, 6f) || a.Speed > 0.3f) { holdFor = 0f; return false; }
                    holdFor += Time.deltaTime;
                    return holdFor >= 1.5f;
                }
            }
            return false;
        }

        void RunCue()
        {
            // The act ends if the rider gets off in a ridden act, gets on in the liberty act, or leaves the stage.
            if (act != Act.Liberty && player.Mount == null) { Finish("You got off: the act is over."); return; }
            if (act == Act.Liberty && player.Mount != null) { Finish("You got on: the liberty act is over."); return; }
            offStageFor = stage.OnStage(Body) ? 0f : offStageFor + Time.deltaTime;
            if (offStageFor > 4f) { Finish("You left the stage: the act is over."); return; }
            if (Time.time < gapUntil) return;
            if (cue >= cues.Length) { Finish(""); return; }
            var c = cues[cue];
            float t = Time.time - cueAt;
            if (Met(c))
            {
                float pts = 1f - 0.5f * Mathf.Clamp01(t / c.window);
                score += pts;
                hits++;
                cueScore[cue] = pts;
                if (!rehearsal) Applause(pts * 0.9f);                    // mid-act cheers never reach a standing ovation (that is for the bows)
                cueNote = rehearsal ? (pts > 0.8f ? "Spot on!" : pts > 0.6f ? "Good." : "Got it, a bit late.")
                    : pts > 0.8f ? "Bravo!" : pts > 0.6f ? "Lovely!" : "Well done.";
                cueNoteUntil = Time.time + 1.6f;
                Next();
            }
            else if (t > c.window)
            {
                cueNote = rehearsal ? "Missed: on to the next." : "The house waits... on to the next.";
                cueNoteUntil = Time.time + 1.8f;
                Next();
            }
        }

        void Next()
        {
            cue++;
            gapUntil = Time.time + 1.6f;
            cueAt = gapUntil;
            StartCue();
        }

        void FollowSpot()
        {
            if (stage.spot == null) return;
            Vector3 at = Body + Vector3.up * 1.2f;
            var want = Quaternion.LookRotation(at - stage.spot.transform.position);
            stage.spot.transform.rotation = Quaternion.Slerp(stage.spot.transform.rotation, want, 1f - Mathf.Exp(-4f * Time.deltaTime));
        }

        /// <summary>The horse's part of the mark (0 to 1), from its training.</summary>
        float HorsePart()
        {
            float sum = 0f;
            int n = 0;
            foreach (var h in actHorses)
            {
                if (h == null) continue;
                float v;
                // Dressage counts the horse's own dressage stat (Backlog.HorseStats, Saddlebreds start ahead) as much as
                // its trained obedience and calm together, as the ranch dressage test does.
                if (act == Act.Dressage) v = (Training.HorseTraining.Get(h, Training.HorseTraining.Obedience) + Training.HorseTraining.Get(h, Training.HorseTraining.Calm)) * 0.25f
                                             + Backlog.HorseStats.DressageSkill(h) * 0.5f;
                else if (act == Act.Trick) v = (Training.HorseTraining.Get(h, Training.HorseTraining.Speed) + Training.HorseTraining.Get(h, Training.HorseTraining.Jumping) + Training.HorseTraining.Get(h, Training.HorseTraining.Turn)) / 3f;
                else v = (Training.HorseTraining.Get(h, Training.HorseTraining.Calm) + Mathf.Clamp01(h.Trust)) * 0.5f;
                sum += v;
                n++;
            }
            float part = n > 0 ? sum / n : 0.4f;
            if (act == Act.Liberty) part += 0.05f * Mathf.Max(0, n - 1);
            return Mathf.Clamp01(part);
        }

        void Finish(string why)
        {
            running = false;
            foreach (var g in stage.markGlows) if (g != null) g.SetActive(false);
            if (stage.hoop != null) stage.hoop.SetActive(false);
            TheaterProps.Hide();
            if (!rehearsal) foreach (var l in stage.houseLights) if (l != null) l.intensity /= 0.35f;
            StopMusic();
            if (encore) { UndressAll(); EndEncore(why); return; }
            float cuePart = cues.Length > 0 ? score / cues.Length : 0f;
            if (why.Length > 0) cuePart *= 0.5f;                            // an act left half way earns half
            float mark = Mathf.Clamp01(0.7f * cuePart + 0.3f * HorsePart());
            int stars = Mathf.Clamp(Mathf.CeilToInt(mark * 5f - 0.001f), 1, 5);
            if (rehearsal)
            {
                // No pay, no fame, no clock time and none of the show's saves: only the count of rehearsals.
                RanchStore.SetInt("theater_rehearsals", Rehearsals + 1);
                RanchStore.Flush();
                lastStars = stars;
                lastCoins = 0;
                lastGems = 0;
                lastFameChange = 0;
                encoreOffer = false;
                encoreLine = "";
                noteLine = "";
                fanLetter = false;
                lastLine = (why.Length > 0 ? why + "\n" : "") + $"{hits} of {cues.Length} cues.\n" + Tip();
                TakeBows();
                results = true;
                return;
            }
            int billing = Billing;
            float evening = (show == 1 ? 1.25f : 1f) * (gala ? GalaPay : 1f);   // a gala doubles the evening's pay
            int coins = Mathf.Max(5, Mathf.RoundToInt(BillingPay[billing] * stars / 5f * evening / 5f) * 5);
            int gems = stars >= 5 ? 2 : stars == 4 ? 1 : 0;
            if (stars >= 5 && billing >= 2) gems++;
            int fameChange = stars <= 1 ? -2 : Mathf.RoundToInt(stars * 2 * (gala ? GalaFame : 1f));
            RanchStore.SetInt("theater_fame", Mathf.Max(0, Fame + fameChange));
            RanchStore.SetInt("theater_shows", Shows + 1);
            if (stars > BestStars) RanchStore.SetInt("theater_best", stars);
            RanchStore.SetInt("theater_done_" + show, Day);
            string pay = RanchWallet.Earn(coins, stars * 4);
            if (gems > 0) pay += "  " + RanchWallet.EarnGems(gems);
            RanchStore.Flush();
            int newBilling = Billing;
            lastStars = stars;
            lastCoins = coins;
            lastGems = gems;
            lastFameChange = fameChange;
            lastShowCoins = coins;
            encoreOffer = stars >= 4 && why.Length == 0;                    // an act played to the end, 4 or 5 stars
            encoreLine = "";
            lastLine = (why.Length > 0 ? why + "\n" : "") + $"{hits} of {cues.Length} cues.  {pay}"
                + (newBilling > billing ? $"\nYou're billed as {Billings[newBilling]} from now on!" : "");
            noteLine = newBilling > billing ? GiveKeepsakes(billing, newBilling) : "";
            if (gala && stars >= 4 && RanchStore.GetInt(galaKey, 0) == 0)  // the gala rosette, once per gala
            {
                Economy.Ribbons.Record(galaName + " ribbon", 0, $"from Marlowe, for a {stars}-star act at the {galaName}");
                RanchStore.SetInt(galaKey, 1);
                RanchStore.Flush();
                string rosette = $"Marlowe pins a {galaName} ribbon on you: it's in your bag.";
                noteLine = noteLine.Length > 0 ? noteLine + "\n" + rosette : rosette;
            }
            fanLetter = stars >= 4 && Random.value < 0.3f;
            if (fanLetter)                                                  // now and then a fan writes after a great show
            {
                RanchHorse star = player.Mount;
                if (act == Act.Liberty || star == null) foreach (var h in actHorses) if (h != null) { star = h; break; }
                string letter = string.Format(FanLetters[Random.Range(0, FanLetters.Length)], "A fan letter", HorseName(star));
                noteLine = noteLine.Length > 0 ? noteLine + "\n" + letter : letter;
            }
            Applause(stars / 5f + 0.2f);
            TakeBows();                                                     // horse and rider bow as the house applauds
            // The show takes its time on the clock: the act and the bows.
            var clock = RanchClock.Instance;
            if (clock != null && clock.hour < Curtain[show] + ShowHours) clock.hour = Mathf.Min(23.9f, Curtain[show] + ShowHours);
            results = true;
        }

        // The bow (TheaterBow): every act horse and the rider bow on stage, then the horses go back to the stalls.
        void TakeBows()
        {
            foreach (var h in actHorses) if (h != null) TheaterBow.Bow(h);
            if (player.riderFigure != null) TheaterBow.Bow(player.riderFigure.gameObject, player.Mount != null);
            CancelInvoke(nameof(StableAfterBow));
            Invoke(nameof(StableAfterBow), TheaterBow.Duration + TheaterBow.WaitForHalt);   // a bow may wait for the horse to halt
        }

        // The costumes stay on for the bow and come off with it (the top hat too).
        void StableAfterBow() { if (!running) { UndressAll(); StableActHorses(); } }

        void UndressAll()
        {
            foreach (var ch in actHorses) TheaterCostume.Undress(ch);
            TheaterRiderCostume.Undress();
        }

        // The horses go back to the stalls backstage; the van takes its horses home when you leave.
        void StableActHorses()
        {
            int k = 0;
            foreach (var h in actHorses)
            {
                if (h == null || h == player.Mount) continue;
                h.StayWith(null);                                           // the act's "follow me" ends for every horse
                if (vanHorses.Contains(h) && k < stage.stalls.Length && stage.stalls[k] != null)
                {
                    h.PlaceAt(stage.stalls[k].position + Vector3.up * 0.1f, stage.stalls[k].eulerAngles.y);
                    h.SetSafeSpot(stage.stalls[k].position);
                    h.StayWith(null);
                    h.Lead(null);
                    k++;
                }
            }
        }

        /// <summary>The rehearsal's tip: the weakest cue reached (a missed one first, else the slowest) and how to do
        /// it better.</summary>
        string Tip()
        {
            if (cues == null || cues.Length == 0 || cueScore == null) return "";
            int last = Mathf.Min(cue, cues.Length - 1), worst = 0;
            for (int i = 1; i <= last; i++) if (cueScore[i] < cueScore[worst]) worst = i;
            if (cueScore[worst] > 0.8f) return "Every cue on the beat: ready for the show!";
            var c = cues[worst];
            switch (c.kind)
            {
                case Kind.Gait: return $"Tip: {c.text}: change gait as soon as the card shows.";
                case Kind.Passage: return "Tip: Passage: hold it longer on the beat.";
                case Kind.Piaffe: return "Tip: Piaffe: hold it longer on the beat.";
                case Kind.CollectedCanter: return "Tip: Collected canter: collect first, then gait up.";
                case Kind.PirouetteL:
                case Kind.PirouetteR: return "Tip: Pirouette: be at the canter before you ask.";
                case Kind.TrotOn: return "Tip: Trot on: Collected off, and no move.";
                case Kind.HaltMark: return "Tip: Halt: slow early and stop right on the glow.";
                case Kind.Jump: return "Tip: Hoop: ride straight at it for a clean jump.";
                case Kind.Sprint: return "Tip: Sprint: be at the gallop first.";
                case Kind.ReinBack: return "Tip: Rein back: halt first, then gait down.";
                case Kind.CanterToMark: return "Tip: Canter to the mark: keep the canter all the way.";
                case Kind.LeadToMark: return "Tip: Marks: walk straight there and let them catch up.";
                default: return "Tip: Center mark: stop and stand still a moment longer.";
            }
        }

        void SendVanHome()
        {
            foreach (var h in vanHorses)
            {
                if (h == null || h == player.Mount) continue;
                if (!vanFrom.TryGetValue(h, out var from)) continue;
                if (!stage.Inside(h.transform.position)) continue;        // it walked out with you
                h.StayWith(null);
                h.PlaceAt(from.Item1 + Vector3.up * 0.1f, from.Item2);
                h.SetSafeSpot(from.Item1);
                h.Lead(null);
            }
            vanHorses.Clear();
            vanFrom.Clear();
        }

        // ------------------------------------------------------------------ sound

        AudioSource Source(ref AudioSource s, bool loop)
        {
            if (s == null)
            {
                s = gameObject.AddComponent<AudioSource>();
                s.playOnAwake = false;
                s.spatialBlend = 0f;
            }
            s.loop = loop;
            return s;
        }

        void PlayMusic(Act a)
        {
            var clip = Resources.Load<AudioClip>("Theater/music_" + (a == Act.Dressage ? "dressage" : a == Act.Trick ? "trick" : "liberty"))
                       ?? Resources.Load<AudioClip>("Theater/music_dressage");
            if (clip == null) return;
            var s = Source(ref music, true);
            s.clip = clip;
            s.volume = rehearsal ? 0.18f : 0.55f;                         // a rehearsal plays it quietly, for practice
            s.Play();
        }

        void StopMusic() { if (music != null) music.Stop(); }

        void Applause(float strength)
        {
            TheaterCrowd.Cheer(stage, strength);
            var clip = Resources.Load<AudioClip>(strength > 0.85f ? "Theater/applause_big" : "Theater/applause");
            if (clip == null) clip = Resources.Load<AudioClip>("Theater/applause");
            if (clip == null) return;
            var s = Source(ref crowd, false);
            s.PlayOneShot(clip, Mathf.Clamp(0.35f + 0.5f * strength, 0.2f, 1f) * Mathf.Lerp(0.5f, 1f, gala ? 1f : Fill));
        }

        // ------------------------------------------------------------------ screen

        GUIStyle button, label, small, title, big, left;
        static Texture2D white;
        static float Unit => Mathf.Max(34f, RanchHud.ButtonBase * 0.075f);

        static Rect OfferRect()
        {
            float h = Mathf.Max(44f, RanchHud.ButtonBase * 0.1f);
            float w = Mathf.Min(h * 5.6f, GameScreen.width * 0.62f);
            return new Rect(GameScreen.safeArea.x + h * 0.4f, GameScreen.height * 0.44f - h * 1.25f, w, h);
        }

        static Rect PanelRect(float rows)
        {
            var safe = GameScreen.safeArea;
            float u = Unit;
            float w = Mathf.Min(RanchHud.PanelWidth(0.66f), Mathf.Min(u * 15f, safe.width - 8f));
            float hh = Mathf.Min(u * rows, safe.height - 8f);
            return new Rect(safe.x + (safe.width - w) / 2f, safe.y + (safe.height - hh) / 2f + (GameScreen.height - safe.yMax - safe.y) * 0f, w, hh);
        }

        static Rect CueRect()
        {
            var safe = GameScreen.safeArea;
            float u = Unit;
            float w = Mathf.Min(safe.width * 0.7f, u * 14f);
            // under the date line, which on an upright phone lies where the card used to start
            float y = Mathf.Max(RanchHud.TopLeftY + u * 0.4f, RanchHud.ClockRect.yMax + u * 0.15f);
            return new Rect(safe.x + (safe.width - w) / 2f, y, w, u * 3.1f);
        }

        bool Over(Vector2 gui)
        {
            if (busy || signUp || pageOpen || results) return true;
            if (running) return CueRect().Contains(gui);
            if (Blocked) return false;
            if (RanchHud.MenuOpen && RanchHud.MenuSlot(MenuRow).Contains(gui)) return true;
            return nearManager && OfferRect().Contains(gui);
        }

        void Styles()
        {
            if (button != null) return;
            button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
            label = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
            small = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleLeft, wordWrap = true };
            left = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleLeft, fontStyle = FontStyle.Bold, wordWrap = true };
            title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = false };
            big = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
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
            if (RanchHud.Covered || stage == null) return;
            Styles();
            int f = Mathf.Max(13, RanchHud.FontBase / 32);
            button.fontSize = f; label.fontSize = f; left.fontSize = f; small.fontSize = Mathf.Max(11, Mathf.RoundToInt(f * 0.85f));
            title.fontSize = Mathf.RoundToInt(f * 1.2f);
            big.fontSize = Mathf.RoundToInt(f * 1.45f);

            if (!Blocked && !running && !results)
            {
                if (RanchHud.MenuOpen && !pageOpen && !signUp)
                {
                    button.fontSize = Mathf.Max(12, RanchHud.FontBase / 38);
                    GUI.color = new Color(1f, 1f, 1f, 0.85f);
                    if (RanchHud.Button(RanchHud.MenuSlot(MenuRow), "Theater", button)) { pageOpen = true; OpenMenus.FromList(); }
                    GUI.color = Color.white;
                    button.fontSize = f;
                }
                if (nearManager && !signUp && !pageOpen && !busy)
                {
                    int open = OpenShow();
                    bool free = open < 0 && StageFree();
                    GUI.color = new Color(1f, 1f, 1f, open >= 0 || free ? 0.92f : 0.6f);
                    string text = open >= 0 ? $"Sign up for the {ShowName(open)} ({Clock(Curtain[open])})" : free ? "Rehearse an act" : "Shows at 2 PM and 7:30 PM";
                    if (RanchHud.Button(OfferRect(), text, button))
                    {
                        if (open >= 0 && GalaRefusal(open) != null) Say(GalaRefusal(open), 5f);
                        else if (open >= 0) OpenSignUp();
                        else if (free) OpenSignUp(true);
                        else Say("Marlowe: \"" + Refusal() + "\"", 5f);
                    }
                    GUI.color = Color.white;
                }
                if (signUp && !busy) DrawSignUp();
                if (pageOpen) DrawPage();
            }
            if (running) DrawCue();
            if (troupeOn) { var w = CueRect(); Box(w, new Color(0.06f, 0.05f, 0.05f, 0.72f)); RanchHud.Label(new Rect(w.x, w.y, w.width, w.height * 0.7f), TheaterTroupe.CueCard, big); }
            if (results && !busy) DrawResults();

            GUI.depth = -40;
            if (fade > 0.001f) Box(new Rect(0f, 0f, GameScreen.width, GameScreen.height), new Color(0f, 0f, 0f, fade));
            if (Time.time < saidUntil && said.Length > 0 && !pageOpen && !signUp)
            {
                var r = new Rect(GameScreen.width * 0.12f, GameScreen.height * 0.62f, GameScreen.width * 0.76f, f * 3.2f);
                RanchHud.Notice(r, said, label);
            }
        }

        void DrawSignUp()
        {
            GUI.depth = -16;
            float u = Unit, pad = u * 0.35f;
            var list = chosen == Act.Liberty ? Mine() : null;
            int horseRows = list != null ? Mathf.Min(list.Count, 6) : 0;
            Rect p = PanelRect(3.2f + 3 * 1.75f + (list != null ? 1.1f + horseRows * 1.2f : 0f) + 3.2f);
            Box(p, new Color(0.08f, 0.07f, 0.06f, 0.92f));
            int open = OpenShow();
            string head = rehearsal ? "Marlowe, stage manager\nThe stage is free: rehearse any act, as often as you like. No pay, no fame."
                : open >= 0 ? $"Marlowe, stage manager\nThe {ShowName(open)}, curtain at {Clock(Curtain[open])}. You're billed as {BillingName}." : Refusal();
            RanchHud.Label(new Rect(p.x + pad, p.y + pad, p.width - pad * 2f, u * 2.2f), head, label);
            float y = p.y + pad + u * 2.4f;
            for (int i = 0; i < 3; i++)
            {
                var a = (Act)i;
                var r = new Rect(p.x + pad, y, p.width - pad * 2f, u * 1.55f);
                y += u * 1.75f;
                string need = a == Act.Liberty ? "on foot, 1 to 3 of your horses" : "ridden, on the horse you rode in";
                GUI.color = chosen == a ? new Color(1f, 0.92f, 0.7f, 1f) : new Color(1f, 1f, 1f, 0.75f);
                if (RanchHud.Button(r, $"{(chosen == a ? "> " : "")}{ActNames[i]}\n{need}", button)) chosen = a;
                GUI.color = Color.white;
            }
            if (list != null)
            {
                RanchHud.Label(new Rect(p.x + pad, y, p.width - pad * 2f, u), rehearsal ? "Horses (up to 3; the van brings any not here, free for a rehearsal):"
                    : "Horses (up to 3; the van brings any not here, 20 coins each):", small);
                y += u * 1.1f;
                // The horse rows stop above the note and the Perform / Not now buttons and scroll with a finger
                // when there are more (B1402: the last rows ran under those buttons).
                float bottom = p.yMax - u * 1.5f - pad - u * 1.4f;
                var view = new Rect(p.x + pad, y, p.width - pad * 2f, Mathf.Max(u * 1.2f, bottom - y));
                horseScroll = RanchHud.BeginScroll(view, horseScroll, new Rect(0f, 0f, view.width, list.Count * u * 1.2f));
                float top = y;
                y = 0f;
                for (int i = 0; i < list.Count; i++)
                {
                    var h = list[i];
                    bool on = picks.Contains(h);
                    var r = new Rect(0f, y, view.width, u * 1.05f);
                    y += u * 1.2f;
                    string here = stage.Inside(h.transform.position) ? "here" : "by van";
                    GUI.color = on ? new Color(1f, 0.92f, 0.7f, 1f) : new Color(1f, 1f, 1f, 0.7f);
                    if (RanchHud.Button(r, $"{(on ? "[x] " : "[ ] ")}{HorseName(h)}   ({here})", button))
                    {
                        if (on) picks.Remove(h);
                        else if (picks.Count < 3) picks.Add(h);
                    }
                    GUI.color = Color.white;
                }
                RanchHud.EndScroll();
                y = top + view.height;
            }
            string no = ActRefusal(chosen);
            float bw = (p.width - pad * 3f) / 2f;
            var go = new Rect(p.x + pad, p.yMax - u * 1.5f - pad, bw, u * 1.3f);
            var close = new Rect(go.xMax + pad, go.y, bw, go.height);
            if (no != null) RanchHud.Label(new Rect(p.x + pad, go.y - u * 1.3f, p.width - pad * 2f, u * 1.2f), no, small);
            else if (chosen == Act.Liberty && VanCount() > 0 && !rehearsal)
                RanchHud.Label(new Rect(p.x + pad, go.y - u * 1.3f, p.width - pad * 2f, u * 1.2f), $"Horse van: {VanCount() * (int)VanCost} coins.", small);
            GUI.color = new Color(1f, 1f, 1f, no == null ? 1f : 0.5f);
            if (RanchHud.Button(go, rehearsal ? "Rehearse" : "Perform", button))
            {
                if (no != null) Say(no, 4f);
                else StartCoroutine(Begin(chosen));
            }
            GUI.color = Color.white;
            if (RanchHud.Button(close, "Not now", button)) signUp = false;
        }

        Vector2 horseScroll;

        void DrawCue()
        {
            GUI.depth = -16;
            var r = CueRect();
            float u = Unit;
            Box(r, new Color(0.06f, 0.05f, 0.05f, 0.72f));
            if (Time.time < gapUntil || cues == null || cue >= cues.Length)
            {
                string between = cue == 0 && Time.time < gapUntil ? (gapUntil - Time.time > 3f ? (rehearsal ? "From the top!" : encore ? "Encore!" : "Curtain up!") : Mathf.CeilToInt(gapUntil - Time.time).ToString())
                    : Time.time < cueNoteUntil ? cueNote : "";
                RanchHud.Label(new Rect(r.x, r.y, r.width, r.height * 0.7f), between, big);
            }
            else
            {
                var c = cues[cue];
                RanchHud.Label(new Rect(r.x, r.y + u * 0.1f, r.width, u * 1.3f), $"{cue + 1} of {cues.Length}:  {c.text}", big);
                RanchHud.Label(new Rect(r.x, r.y + u * 1.35f, r.width, u * 0.9f), c.hint, label);
                float left01 = 1f - Mathf.Clamp01((Time.time - cueAt) / c.window);
                var bar = new Rect(r.x + u * 0.5f, r.yMax - u * 0.6f, r.width - u, u * 0.3f);
                Box(bar, new Color(0f, 0f, 0f, 0.6f));
                Box(new Rect(bar.x, bar.y, bar.width * left01, bar.height), Color.Lerp(new Color(0.85f, 0.3f, 0.2f), new Color(0.95f, 0.8f, 0.35f), left01));
            }
            if (Time.time < cueNoteUntil && Time.time >= gapUntil) RanchHud.Label(new Rect(r.x, r.yMax, r.width, u), cueNote, label);
        }

        void DrawResults()
        {
            GUI.depth = -16;
            float u = Unit, pad = u * 0.4f;
            int notes = rehearsal || noteLine.Length == 0 ? 0 : noteLine.Split('\n').Length;
            float noteRows = notes * 1.3f + (notes > 0 ? (fanLetter ? 0.9f : 0f) + 0.2f : 0f);
            float rows = (!rehearsal && encoreLine.Length > 0 ? 11f : 9.2f) + noteRows;
            Rect p = PanelRect(rows);
            if (p.height < rows * u) { u = p.height / rows; pad = u * 0.4f; }   // a short landscape screen: the rows close up to fit the panel
            Box(p, new Color(0.08f, 0.07f, 0.06f, 0.93f));
            string starLine = new string('*', lastStars) + new string('-', 5 - lastStars);
            if (rehearsal)
            {
                RanchHud.Label(new Rect(p.x + pad, p.y + pad, p.width - pad * 2f, u * 1.3f), $"{ActNames[(int)act]}: rehearsal", title);
                RanchHud.Label(new Rect(p.x + pad, p.y + pad + u * 1.3f, p.width - pad * 2f, u * 1.6f),
                    $"{starLine}   {lastStars} star{(lastStars == 1 ? "" : "s")}   {(lastStars >= 4 ? "Show-ready." : lastStars >= 3 ? "Getting there." : "Keep practicing.")}", big);
                RanchHud.Label(new Rect(p.x + pad, p.y + pad + u * 3.0f, p.width - pad * 2f, u * 2.6f), lastLine, label);
                RanchHud.Label(new Rect(p.x + pad, p.y + pad + u * 5.6f, p.width - pad * 2f, u * 1.2f),
                    $"Rehearsals: {Rehearsals}   ·   no pay or fame", label);
                var done = new Rect(p.x + p.width * 0.3f, p.yMax - u * 1.5f, p.width * 0.4f, u * 1.2f);
                if (RanchHud.Button(done, "Done", button)) results = false;
                return;
            }
            RanchHud.Label(new Rect(p.x + pad, p.y + pad, p.width - pad * 2f, u * 1.3f), $"{ActNames[(int)act]}: the {(gala ? galaName : ShowNames[show])}", title);
            RanchHud.Label(new Rect(p.x + pad, p.y + pad + u * 1.3f, p.width - pad * 2f, u * 1.6f),
                $"{starLine}   {lastStars} star{(lastStars == 1 ? "" : "s")}   {(lastStars >= 5 ? "A standing ovation!" : lastStars >= 4 ? "Loud applause." : lastStars >= 3 ? "Warm applause." : lastStars >= 2 ? "Polite applause." : "A few claps.")}", big);
            RanchHud.Label(new Rect(p.x + pad, p.y + pad + u * 3.0f, p.width - pad * 2f, u * 2.6f), lastLine, label);
            RanchHud.Label(new Rect(p.x + pad, p.y + pad + u * 5.6f, p.width - pad * 2f, u * 1.2f),
                $"Stage fame {Fame} ({(lastFameChange >= 0 ? "+" : "")}{lastFameChange})   ·   {BillingName}", label);
            if (encoreLine.Length > 0)
                RanchHud.Label(new Rect(p.x + pad, p.y + pad + u * 6.9f, p.width - pad * 2f, u * 2.2f), encoreLine, label);
            if (notes > 0)
                RanchHud.Label(new Rect(p.x + pad, p.y + pad + u * (encoreLine.Length > 0 ? 9.1f : 6.9f), p.width - pad * 2f, u * noteRows), noteLine, small);
            if (encoreOffer)
            {
                float bw = Mathf.Min(p.width * 0.4f, (p.width - pad * 3f) / 2f);
                var enc = new Rect(p.x + (p.width - bw * 2f - pad) / 2f, p.yMax - u * 1.5f, bw, u * 1.2f);
                var bow = new Rect(enc.xMax + pad, enc.y, bw, enc.height);
                string no = EncoreRefusal();
                GUI.color = new Color(1f, 0.92f, 0.7f, no == null ? 1f : 0.5f);
                if (RanchHud.Button(enc, "Encore", button))
                {
                    if (no != null) Say(no, 4f);
                    else StartCoroutine(BeginEncore());
                }
                GUI.color = Color.white;
                if (RanchHud.Button(bow, "Take a bow", button)) { results = false; encoreOffer = false; }
                return;
            }
            var close = new Rect(p.x + p.width * 0.3f, p.yMax - u * 1.5f, p.width * 0.4f, u * 1.2f);
            if (RanchHud.Button(close, "Take a bow", button)) results = false;
        }

        void DrawPage()
        {
            GUI.depth = -16;
            float u = Unit, pad = u * 0.4f;
            Rect p = PanelRect(15.6f);
            Box(p, new Color(0.08f, 0.07f, 0.06f, 0.93f));
            var closeR = new Rect(p.xMax - u * 3.2f - pad, p.y + pad, u * 3.2f, u);
            if (RanchHud.Button(closeR, "Close", button)) { pageOpen = false; OpenMenus.BackToList(); return; }
            RanchHud.Label(new Rect(p.x + pad, p.y + pad, closeR.x - p.x - pad * 2f, u), "The Grand Theater", title);
            float y = p.y + pad + u * 1.4f;
            void Line(string s, float rows = 1f)
            {
                RanchHud.Label(new Rect(p.x + pad, y, p.width - pad * 2f, u * rows), s, small);
                y += u * rows + u * 0.15f;
            }
            string Status(int i) => Done(i) ? "performed today" : OpenShow() == i ? "signing up now" : Hour > Curtain[i] + 0.25f ? "missed today" : $"sign up from {Clock(Curtain[i] - SignUpLead)}";
            Line($"Today: matinee {Clock(Curtain[0])} ({Status(0)}), {(GalaDay ? "the " + GalaName : "evening show")} {Clock(Curtain[1])} ({Status(1)}). Sign up with Marlowe backstage: go in by the theater's front doors.", 1.6f);
            int b = Billing;
            string nextLine = b + 1 < Billings.Length ? $"; {Billings[b + 1]} at {BillingFame[b + 1]}" : "";
            Line($"Billing: {BillingName}. Stage fame {Fame}{nextLine}. Shows played: {Shows}. Best: {BestStars} star{(BestStars == 1 ? "" : "s")}. The house is about {Mathf.RoundToInt(Fill * 100f)}% full for you.", 1.6f);
            Line($"Pay at 5 stars: {BillingPay[b]} coins ({Mathf.RoundToInt(BillingPay[b] * 1.25f / 5f) * 5} in the evening), less for fewer stars; 4 stars add a gem, 5 stars two.", 1.4f);
            Line("Dressage to music (ridden): walk, trot, passage, collected canter, pirouette, piaffe, halt and salute. The horse's Dressage, Obedience and Calm help.", 1.4f);
            Line("Trick riding (ridden): canter, gallop, the flower hoop, sprint, halts on the marks, rein back. Speed, Jumping and Turn help.", 1.4f);
            Line("Liberty act (on foot): up to three of your horses follow you from mark to mark. Calm and trust help; each extra horse adds a little.", 1.4f);
            Line($"Gala night: on the last day of each season the evening show is a gala, for featured acts and up: a full house, double pay, half again the fame, and a ribbon for 4 stars or more.{(GalaDay ? $" Tonight: the {GalaName}!" : "")}", 1.6f);
            Line("Do each cue before the beat bar runs out: sooner scores more. Each show once a day.", 1.0f);
            Line($"Outside show hours, Marlowe lets you rehearse any act on the empty stage, free and as often as you like, with no pay or fame (rehearsals: {Rehearsals}).", 1.4f);
        }
    }
}
