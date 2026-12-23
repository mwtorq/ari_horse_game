using System;
using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace Backlog
{
    /// <summary>
    /// The dressage show at the Dressage Arena (design points 10 and 38, Abby's venue; backlog B311). Ride up to
    /// the A marker at the arena's entry and start a test: eight movements are called one after another (collected
    /// trot down the center line, halt at X, piaffe, passage, collected canter, a pirouette each way, collected walk
    /// to C). Each is marked out of 10 for doing what was asked promptly and steadily; the test's score is a
    /// percentage, as in real dressage, nudged by the horse's obedience (HorseStats, B312). Pays coins and XP by
    /// score (a quarter after the first test of the day), keeps your best, and counts as the entry while a
    /// dressage championship is open (RanchChampionship). Uses the moves of Backlog.Dressage.
    /// Adds itself to the player when the ranch scene loads.
    /// </summary>
    public class DressageShow : MonoBehaviour
    {
        // The arena as built by Tools/world/make_world.py: a 20 x 60 m ring centred at (650, 140), A at the south end.
        public static readonly Vector2 Center = new Vector2(640f, 80f), A = new Vector2(640f, 48.5f), X = new Vector2(640f, 80f), C = new Vector2(640f, 111.5f);   // arena moved onto the show grounds (B401)
        const float HalfW = 10f, HalfL = 30f, StartReach = 12f, LeaveMargin = 8f;

        enum Kind { Reach, Hold, Pirouette }
        class Step
        {
            public string ask; public Kind kind; public float need, time; public Vector2 to;
            public Func<RanchHorse, Dressage, bool> form; public string pirouette;
        }

        static readonly Step[] Test =
        {
            new Step { ask = "Collected trot down the center line to X", kind = Kind.Reach, to = X, time = 25f,
                form = (h, d) => d.Collected && h.Gait == 2 },
            new Step { ask = "Halt at X and salute", kind = Kind.Hold, need = 3f, time = 12f, form = (h, d) => h.Speed < 0.25f && d.MoveName == "None" },
            new Step { ask = "Piaffe", kind = Kind.Hold, need = 6f, time = 15f, form = (h, d) => d.MoveName == "Piaffe" },
            new Step { ask = "Passage", kind = Kind.Hold, need = 6f, time = 15f, form = (h, d) => d.MoveName == "Passage" },
            new Step { ask = "Collected canter", kind = Kind.Hold, need = 8f, time = 20f, form = (h, d) => d.Collected && h.Gait == 3 },
            new Step { ask = "Canter pirouette left", kind = Kind.Pirouette, pirouette = "PirouetteLeft", time = 15f, form = (h, d) => d.MoveName == "PirouetteLeft" },
            new Step { ask = "Canter pirouette right", kind = Kind.Pirouette, pirouette = "PirouetteRight", time = 15f, form = (h, d) => d.MoveName == "PirouetteRight" },
            new Step { ask = "Collected walk to C", kind = Kind.Reach, to = C, time = 35f, form = (h, d) => d.Collected && h.Gait == 1 },
        };

        public static DressageShow Instance { get; private set; }
        /// <summary>True while a test is on (Rider.Wardrobe changes into the show outfit).</summary>
        public static bool Running => Instance != null && Instance.running;
        public static int Best => RanchStore.GetInt("dressage_show_best", 0);

        RanchPlayer player;
        bool running, nearA;
        int step;
        float stepAt, held, inForm, seen, total, bannerUntil;
        bool pirouetted;
        readonly float[] marks = new float[Test.Length];
        string banner = "";
        GUIStyle title, button;

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            SceneManager.sceneLoaded -= OnSceneLoaded;
            SceneManager.sceneLoaded += OnSceneLoaded;
        }

        static void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        {
            var p = FindFirstObjectByType<RanchPlayer>();
            if (p == null || p.GetComponent<DressageShow>() != null) return;
            p.gameObject.AddComponent<DressageShow>().player = p;
        }

        void Awake()
        {
            Instance = this;
            RanchPlayer.ExtraOver += Over;
            Dressage.PirouetteDone += OnPirouette;
        }

        void OnDestroy()
        {
            if (Instance == this) Instance = null;
            RanchPlayer.ExtraOver -= Over;
            Dressage.PirouetteDone -= OnPirouette;
        }

        void OnPirouette(string which) { if (running && Test[step].kind == Kind.Pirouette && Test[step].pirouette == which) pirouetted = true; }

        static int Day => DateTime.Now.Year * 400 + DateTime.Now.DayOfYear;

        Vector2 Flat => new Vector2(transform.position.x, transform.position.z);

        static bool InArena(Vector2 p, float margin) => Mathf.Abs(p.x - Center.x) < HalfW + margin && Mathf.Abs(p.y - Center.y) < HalfL + margin;

        void Update()
        {
            if (player == null) player = GetComponent<RanchPlayer>();
            RanchHorse mount = player != null ? player.Mount : null;
            nearA = mount != null && !running && (Flat - A).magnitude < StartReach && InArena(Flat, LeaveMargin - 2f);
            if (!running) return;
            if (mount == null) { Finish("You got off: the test is over."); return; }
            if (!InArena(Flat, LeaveMargin)) { Finish("You left the arena: the test is over."); return; }
            var d = Dressage.Instance;
            if (d == null) { Finish(""); return; }

            var s = Test[step];
            float e = Time.time - stepAt;
            bool ok = d.On && s.form(mount, d);
            seen += Time.deltaTime;
            if (ok) inForm += Time.deltaTime;
            bool done = false;
            float progress = 0f;
            switch (s.kind)
            {
                case Kind.Reach:
                    float dist = (Flat - s.to).magnitude;
                    done = dist < 3.5f;
                    progress = 1f - Mathf.Clamp01(dist / 30f);
                    break;
                case Kind.Hold:
                    if (ok) held += Time.deltaTime;
                    done = held >= s.need;
                    progress = held / s.need;
                    break;
                case Kind.Pirouette:
                    done = pirouetted;
                    progress = ok ? 0.5f : 0f;
                    break;
            }
            if (done)
            {
                float fast = s.kind == Kind.Hold ? s.need + 3f : s.time * 0.5f;
                float m = 10f - 4f * Mathf.Clamp01((e - fast) / Mathf.Max(1f, s.time - fast));
                if (s.kind == Kind.Reach) m *= 0.5f + 0.5f * (seen > 0f ? inForm / seen : 0f);
                Mark(m, "");
            }
            else if (e > s.time) Mark(2f + 3f * Mathf.Clamp01(progress), "  (time)");
        }

        void Mark(float m, string note)
        {
            m = Mathf.Round(Mathf.Clamp(m, 0f, 10f) * 2f) / 2f;
            marks[step] = m;
            total += m;
            banner = $"{Test[step].ask}: {m:0.#}/10{note}";
            step++;
            if (step >= Test.Length) { Finish(""); return; }
            banner += "\nNext: " + Test[step].ask;
            bannerUntil = Time.time + 4f;
            NextStep();
        }

        void NextStep()
        {
            stepAt = Time.time;
            held = inForm = seen = 0f;
            pirouetted = false;
        }

        void Begin()
        {
            running = true;
            step = 0;
            total = 0f;
            NextStep();
            bool on = Dressage.Instance != null && Dressage.Instance.On;
            banner = "Dressage test: " + Test[0].ask + (on ? "" : "\nPress Dressage, then Collected.");
            bannerUntil = Time.time + 6f;
        }

        /// <summary>The test score as a percentage of the marks, with the horse's obedience counting a little.</summary>
        float Percent(RanchHorse h)
        {
            float pct = total / (Test.Length * 10f) * 100f;
            if (h != null) pct += HorseStats.Obedience(h) * 6f - 3f;            // -3 to +3 points
            if (h != null) pct += h.showPoints;                                  // a dressage tack set (Economy.Kit)
            return Mathf.Clamp(Mathf.Round(pct * 10f) / 10f, 0f, 100f);
        }

        void Finish(string why)
        {
            running = false;
            RanchHorse h = player != null ? player.Mount : null;
            if (step < Test.Length && why.Length > 0)
            {
                banner = why;
                bannerUntil = Time.time + 6f;
                return;
            }
            float pct = Percent(h);
            int score = Mathf.RoundToInt(pct);
            string ribbon = pct >= 70f ? "Blue ribbon!" : pct >= 62f ? "Red ribbon." : pct >= 55f ? "Yellow ribbon." : "No ribbon this time.";
            string key = "dressage_show_" + Day;
            int rounds = RanchStore.GetInt(key, 0);
            RanchStore.SetInt(key, rounds + 1);
            bool best = score > Best;
            if (best) RanchStore.SetInt("dressage_show_best", score);
            // Prizes by place, as for jumping (user, Dec 22, 2026; B462): 50 coins and 5 gems, 30 coins and 1 gem,
            // 10 coins, then nothing. Later rounds of a day pay a quarter of the coins and no gems.
            int place = pct >= 70f ? 0 : pct >= 62f ? 1 : pct >= 55f ? 2 : 3;
            int coins = new[] { 50, 30, 10, 0 }[place], gems = new[] { 5, 1, 0, 0 }[place];
            if (rounds > 0) { coins /= 4; gems = 0; }
            string pay = RanchWallet.Earn(coins, Mathf.RoundToInt(pct / 4f));
            if (gems > 0) pay += "  " + RanchWallet.EarnGems(gems);
            string champ = RanchChampionship.Report("dressage", pct);
            if (champ.Length > 0) pay += "\n" + champ;
            if (h != null && h.Needs != null) HorseStats.TrainObedience(h, 0.02f);
            if (player != null) player.Did("dressage");
            RanchStore.Flush();
            banner = $"Test score {pct:0.0}%.  {ribbon}" + (best ? "  A new best!" : "") + "\n" + pay;
            bannerUntil = Time.time + 11f;
        }

        static Rect StartRect()
        {
            float h = Mathf.Max(44f, Ranch.RanchHud.ButtonBase * 0.12f);
            return new Rect(h * 0.5f, Screen.height * 0.42f, h * 3.4f, h);
        }

        bool Over(Vector2 gui) => nearA && StartRect().Contains(gui);

        void OnGUI()
        {
            if (RanchMap.IsOpen) return;
            if (!running && !nearA && Time.time >= bannerUntil) return;
            if (title == null)
            {
                title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
            }
            int u = Mathf.Max(13, Ranch.RanchHud.FontBase / 30);
            title.fontSize = Mathf.RoundToInt(u * 1.2f); button.fontSize = Mathf.RoundToInt(u * 1.05f);

            if (running)
            {
                var s = Test[step];
                int left = Mathf.Max(0, Mathf.CeilToInt(s.time - (Time.time - stepAt)));
                string extra = s.kind == Kind.Hold ? $"   {Mathf.Min(held, s.need):0}/{s.need:0} s" : "";
                Shadowed(new Rect(Screen.width * 0.15f, Screen.height * 0.18f, Screen.width * 0.7f, u * 2f),
                    $"Movement {step + 1}/{Test.Length}: {s.ask}{extra}   ({left} s)     Marks {total:0.#}");
            }
            else if (nearA)
            {
                GUI.color = new Color(1f, 1f, 1f, 0.9f);
                if (Ranch.RanchHud.Button(StartRect(), Best > 0 ? $"Start dressage test (best {Best}%)" : "Start dressage test", button)) Begin();
                GUI.color = Color.white;
            }
            if (Time.time < bannerUntil)
                Shadowed(new Rect(Screen.width * 0.15f, Screen.height * 0.26f, Screen.width * 0.7f, u * 6f), banner);
        }

        void Shadowed(Rect r, string text)
        {
            GUI.color = new Color(0f, 0f, 0f, 0.6f);
            Ranch.RanchHud.Label(new Rect(r.x + 2f, r.y + 2f, r.width, r.height), text, title);
            GUI.color = Color.white;
            Ranch.RanchHud.Label(r, text, title);
        }
    }
}
