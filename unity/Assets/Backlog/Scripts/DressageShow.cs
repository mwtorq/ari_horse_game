using System;
using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace Backlog
{
    /// <summary>
    /// The dressage show at the Dressage Arena (design points 10 and 38, Abby's venue; backlog B311). Ride up to
    /// the A marker at the arena's entry and start a test: five movements, drawn afresh for every test
    /// (B1579), are called one after another. Each is marked out of 10 for doing what was asked promptly and steadily; the test's score is a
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

        enum Kind { Reach, Hold, Pirouette, Circle }
        class Step
        {
            public string ask; public Kind kind; public float need, time; public Vector2 to;
            public Func<RanchHorse, Dressage, bool> form; public string pirouette;
        }

        // Every movement a rider can show. The freestyle class is the rider's own pick from these (B476).
        static readonly Step[] Moves =
        {
            new Step { ask = "Collected trot down the center line to X", kind = Kind.Reach, to = X, time = 25f,
                form = (h, d) => d.Collected && h.Gait == 2 },
            new Step { ask = "Halt and salute (stand still)", kind = Kind.Hold, need = 3f, time = 12f, form = (h, d) => h.Speed < 0.25f && d.MoveName == "None" },
            new Step { ask = "Piaffe (press Piaffe and keep it going)", kind = Kind.Hold, need = 6f, time = 15f, form = (h, d) => d.MoveName == "Piaffe" },
            new Step { ask = "Passage (press Passage and keep it going)", kind = Kind.Hold, need = 6f, time = 15f, form = (h, d) => d.MoveName == "Passage" },
            new Step { ask = "Collected canter", kind = Kind.Hold, need = 8f, time = 20f, form = (h, d) => d.Collected && h.Gait == 3 },
            new Step { ask = "Canter pirouette left", kind = Kind.Pirouette, pirouette = "PirouetteLeft", time = 15f, form = (h, d) => d.MoveName == "PirouetteLeft" },
            new Step { ask = "Canter pirouette right", kind = Kind.Pirouette, pirouette = "PirouetteRight", time = 15f, form = (h, d) => d.MoveName == "PirouetteRight" },
            new Step { ask = "Collected walk to C", kind = Kind.Reach, to = C, time = 35f, form = (h, d) => d.Collected && h.Gait == 1 },
        };
        // The set test: five movements, one prompt at a time ("dressage shows don't make sense - very complicated",
        // user, Dec 22, 2026; B463), and a different test every time ("switch up to moves each time - should not always
        // be the same", user, Dec 25, 2026; B1579). As in a real test you come up the center line to X, halt and salute
        // at X or at the very end, ride two or three movements between, and finish at a letter. No test holds more than
        // one of the hardest movements (piaffe, passage, a pirouette), so one test is about as hard as the next.
        const int SetMoves = 5;
        Step[] Test = Moves;

        static Step Circle(int gait, bool left)
        {
            string g = gait == 2 ? "trot" : "canter";
            return new Step { ask = $"Collected {g}, one full circle to the {(left ? "left" : "right")}", kind = Kind.Circle, need = left ? -330f : 330f,
                time = 35f, form = (h, d) => d.Collected && h.Gait == gait };
        }

        static Step To(int gait, int spot) => new Step
        {
            ask = $"Collected {(gait == 1 ? "walk" : "trot")} to {LetterNames[spot]}", kind = Kind.Reach, to = LetterSpots[spot], time = gait == 1 ? 40f : 28f,
            form = (h, d) => d.Collected && h.Gait == gait
        };

        // The movements ridden between the salute and the finish. Tests must differ in what is asked, not only in order.
        static System.Collections.Generic.List<Step> Middle(int count)
        {
            var easy = new System.Collections.Generic.List<Step>
            {
                Moves[4], Circle(2, UnityEngine.Random.value < 0.5f), Circle(3, UnityEngine.Random.value < 0.5f),
                new Step { ask = "Collected trot, steady", kind = Kind.Hold, need = 8f, time = 20f, form = (h, d) => d.Collected && h.Gait == 2 },
                new Step { ask = "Collected walk, steady", kind = Kind.Hold, need = 6f, time = 18f, form = (h, d) => d.Collected && h.Gait == 1 },
                new Step { ask = "Rein back (halt, then slow down once more)", kind = Kind.Hold, need = 2.5f, time = 15f, form = (h, d) => h.Backing },
            };
            var hard = new[] { Moves[2], Moves[3], Moves[5], Moves[6] };
            var list = new System.Collections.Generic.List<Step>();
            while (list.Count < count - 1)
            {
                int i = UnityEngine.Random.Range(0, easy.Count);
                list.Add(easy[i]);
                easy.RemoveAt(i);
            }
            list.Insert(UnityEngine.Random.Range(0, list.Count + 1), hard[UnityEngine.Random.Range(0, hard.Length)]);
            return list;
        }

        /// <summary>Draws a new test, with at least two movements the last one did not have.</summary>
        static Step[] Draw()
        {
            string before = RanchStore.GetText("dressage_show_last", "");
            Step[] test = null;
            for (int tries = 0; tries < 40; tries++)
            {
                var t = new System.Collections.Generic.List<Step>();
                bool early = UnityEngine.Random.value < 0.6f;               // salute at X, or at the end
                t.Add(UnityEngine.Random.value < 0.7f ? Moves[0] : new Step { ask = "Collected walk up the center line to X", kind = Kind.Reach, to = X, time = 45f, form = Moves[7].form });
                if (early) t.Add(Moves[1]);
                t.AddRange(Middle(SetMoves - 3));
                t.Add(To(UnityEngine.Random.value < 0.6f ? 1 : 2, new[] { 0, 2, 3, 4 }[UnityEngine.Random.Range(0, 4)]));
                if (!early) t.Add(Moves[1]);
                test = t.ToArray();
                int fresh = 0;
                foreach (var s in test) if (before.IndexOf("|" + s.ask + "|", StringComparison.Ordinal) < 0) fresh++;
                if (fresh >= 2) break;
            }
            string now = "|";
            foreach (var s in test) now += s.ask + "|";
            RanchStore.SetText("dressage_show_last", now);
            return test;
        }

        bool picking, freestyle;
        readonly System.Collections.Generic.List<int> picked = new System.Collections.Generic.List<int>();

        public static DressageShow Instance { get; private set; }
        /// <summary>True while a test is on (Rider.Wardrobe changes into the show outfit).</summary>
        public static bool Running => Instance != null && Instance.running;
        public static int Best => RanchStore.GetInt("dressage_show_best", 0);

        RanchPlayer player;
        bool running, nearA;
        float goAt;
        GUIStyle letter;
        int step;
        float stepAt, held, inForm, seen, total, bannerUntil, lastYaw;
        bool pirouetted;
        readonly float[] marks = new float[8];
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
            OpenMenus.Track(this, () => picking);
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
            // Entered at A, or beside Abby, who runs the test; Start then sets the horse at A.
            nearA = mount != null && !running && (((Flat - A).magnitude < StartReach && InArena(Flat, LeaveMargin - 2f)) ||
                RanchQuests.HostInReach("dressage host", transform.position));
            if (!running) return;
            if (mount == null) { Finish("You got off: the test is over."); return; }
            if (!InArena(Flat, LeaveMargin)) { Finish("You left the arena: the test is over."); return; }
            var d = Dressage.Instance;
            if (d == null) { Finish(""); return; }
            if (Time.time < goAt) { stepAt = Time.time; return; }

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
                case Kind.Circle:
                    // Turning the asked way in the asked gait counts; a drift the other way takes a little back.
                    float yaw = mount.transform.eulerAngles.y;
                    if (ok) held = Mathf.Max(0f, held + Mathf.DeltaAngle(lastYaw, yaw) * Mathf.Sign(s.need));
                    lastYaw = yaw;
                    done = held >= Mathf.Abs(s.need);
                    progress = held / Mathf.Abs(s.need);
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
            NextStep();
            banner += "\nNext: " + Test[step].ask;
            bannerUntil = Time.time + 4f;
        }

        void NextStep()
        {
            stepAt = Time.time;
            held = inForm = seen = 0f;
            pirouetted = false;
            if (player != null && player.Mount != null) lastYaw = player.Mount.transform.eulerAngles.y;
            // A finish at a letter you already stand by is no ride at all: the farthest letter is asked instead.
            if (!freestyle && running && step == Test.Length - (Test[Test.Length - 1].kind == Kind.Reach ? 1 : 2) && Test[step].kind == Kind.Reach && (Flat - Test[step].to).magnitude < 9f)
            {
                int far = 0;
                for (int i = 0; i < LetterSpots.Length; i++) if ((Flat - LetterSpots[i]).sqrMagnitude > (Flat - LetterSpots[far]).sqrMagnitude) far = i;
                Test[step] = To(Test[step].ask.Contains("walk") ? 1 : 2, far);
            }
        }

        void Begin()
        {
            RanchHorse ridden = player != null ? player.Mount : null;
            if (ridden != null && (Flat - A).magnitude > 4f) PlaceAtA(ridden);
            running = true;
            ShowQuit.Reset();
            goAt = Time.time + 3f;          // the test begins three seconds after Start
            if (ridden != null) ridden.holdUntil = goAt;   // standing at A until then (B1213)
            step = 0;
            total = 0f;
            NextStep();
            bool on = Dressage.Instance != null && Dressage.Instance.On;
            banner = "Dressage test: " + Test[0].ask + (on ? "" : "\nPress Dressage, then Collected.");
            bannerUntil = Time.time + 6f;
        }

        void PlaceAtA(RanchHorse h)
        {
            Vector3 spot = new Vector3(A.x, h.transform.position.y, A.y + 1.5f);
            if (Physics.Raycast(spot + Vector3.up * 30f, Vector3.down, out RaycastHit ground, 80f, ~0, QueryTriggerInteraction.Ignore)) spot.y = ground.point.y;
            h.PlaceAt(spot + Vector3.up * 0.1f, 0f);      // at A, facing up the center line to C
            player.FaceArrival(0f);
        }

        /// <summary>Quit round (B1805): nothing is marked or counted, and the horse is back at A.</summary>
        void Quit()
        {
            running = false;
            if (Dressage.Instance != null) Dressage.Instance.EndMove();
            RanchHorse h = player != null ? player.Mount : null;
            if (h != null) { h.holdUntil = 0f; h.PullUp(); PlaceAtA(h); }
            RanchQuests.HostAgain("dressage host");
            banner = ShowQuit.Line;
            bannerUntil = Time.time + 5f;
        }

        /// <summary>The test score as a percentage of the marks, with the horse's obedience and dressage stats counting
        /// a little (B1311).</summary>
        float Percent(RanchHorse h)
        {
            float pct = total / (Test.Length * 10f) * 100f;
            if (h != null) pct += HorseStats.Obedience(h) * 4f - 2f;            // -2 to +2 points
            if (h != null) pct += HorseStats.DressageSkill(h) * 8f - 4f;        // -4 to +4 points (B1311)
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
            if (Dressage.Instance != null) Dressage.Instance.EndMove();
            if (h != null) h.PullUp();                                          // stops by itself (B1582)
            float pct = Percent(h);
            int score = Mathf.RoundToInt(pct);
            string ribbon = pct >= 70f ? "Blue ribbon!" : pct >= 62f ? "Red ribbon." : pct >= 55f ? "Yellow ribbon." : "No ribbon this time.";
            string key = "dressage_show_" + Day;
            int rounds = RanchStore.GetInt(key, 0);
            RanchStore.SetInt(key, rounds + 1);
            bool best = score > Best;
            if (best) RanchStore.SetInt("dressage_show_best", score);
            // Prizes by place, as for jumping (user, Dec 22, 2026; B462): 50 coins and 5 gems, 30 coins and 1 gem,
            // 10 coins, then nothing. Later rounds of a day pay 80%, 75%, then 70% of the coins (B475) and no gems.
            int place = pct >= 70f ? 0 : pct >= 62f ? 1 : pct >= 55f ? 2 : 3;
            int coins = new[] { 50, 30, 10, 0 }[place], gems = new[] { 5, 1, 0, 0 }[place];
            if (rounds > 0) { coins = RanchChampionship.RepeatPay(coins, rounds); gems = 0; }
            string pay = RanchWallet.Earn(coins, Mathf.RoundToInt(pct / 4f));
            if (gems > 0) pay += "  " + RanchWallet.EarnGems(gems);
            if (place < 3) Economy.Ribbons.Record(freestyle ? "Dressage freestyle" : "Dressage", place, $"{pct:0.0}%");   // B427
            RanchChampionship.FreestyleClass = freestyle;
            string champ = RanchChampionship.Report("dressage", pct);
            RanchChampionship.FreestyleClass = false;
            if (champ.Length > 0) pay += "\n" + champ;
            if (h != null && h.Needs != null) { HorseStats.TrainObedience(h, 0.02f); HorseStats.TrainDressage(h, 0.02f); }
            if (player != null) player.Did("dressage");
            RanchStore.Flush();
            banner = $"{(freestyle ? "Freestyle" : "Test")} score {pct:0.0}%.  {ribbon}" + (best ? "  A new best!" : "") + "\n" + pay;
            bannerUntil = Time.time + 11f;
        }

        static Rect StartRect()
        {
            float h = Mathf.Max(44f, Ranch.RanchHud.ButtonBase * 0.12f);
            return Ranch.RanchHud.Side(new Rect(h * 0.5f, GameScreen.height * 0.42f, h * 3.4f, h));
        }

        bool Over(Vector2 gui) => picking || (running && ShowQuit.At().Contains(gui)) || (nearA && (StartRect().Contains(gui) || FreeRect().Contains(gui)));

        static Rect FreeRect() { Rect r = StartRect(); r.y += r.height * 1.15f; return r; }

        void OnGUI()
        {
            GUI.depth = picking ? -12 : 0;                    // an open panel is in front of the HUD, so nothing of it draws over the panel (B1431)
            if (RanchMap.IsOpen) return;
            DrawLetters();
            if (!nearA || running) picking = false;
            if (!running && !nearA && Time.time >= bannerUntil) return;
            if (title == null)
            {
                title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
            }
            int u = Mathf.Max(13, Ranch.RanchHud.FontBase / 30);
            title.fontSize = Mathf.RoundToInt(u * 1.2f); button.fontSize = Mathf.RoundToInt(u * 1.05f);

            if (running && ShowQuit.Pressed(button)) Quit();
            if (running && Time.time < goAt)
            {
                // Three, two, one.
                int keep = title.fontSize;
                title.fontSize = Mathf.RoundToInt(u * 4f);
                Shadowed(new Rect(GameScreen.width * 0.3f, GameScreen.height * 0.36f, GameScreen.width * 0.4f, u * 5f), Mathf.Clamp(Mathf.CeilToInt(goAt - Time.time), 1, 3).ToString());
                title.fontSize = keep;
            }
            else if (running)
            {
                var s = Test[step];
                int left = Mathf.Max(0, Mathf.CeilToInt(s.time - (Time.time - stepAt)));
                string extra = s.kind == Kind.Hold ? $"   {Mathf.Min(held, s.need):0}/{s.need:0} s" : s.kind == Kind.Circle ? $"   {Mathf.Clamp(held / Mathf.Abs(s.need) * 100f, 0f, 100f):0}%" : "";
                Shadowed(new Rect(GameScreen.width * 0.15f, GameScreen.height * 0.18f, GameScreen.width * 0.7f, u * 2f),
                    $"Movement {step + 1}/{Test.Length}: {s.ask}{extra}   ({left} s)     Score {total:0.#}");
            }
            else if (nearA)
            {
                GUI.color = new Color(1f, 1f, 1f, 0.9f);
                if (RanchQuests.HostButton("dressage host", StartRect(), Best > 0 ? $"Start dressage test (best {Best}%)" : "Start dressage test", button,
                        transform.position, out string hostSaid)) { freestyle = false; Test = Draw(); Begin(); }
                // Championship days: the freestyle class, your own choice of movements.
                if (RanchChampionship.DressageOpen && RanchQuests.HostReady("dressage host") && !picking &&
                    Ranch.RanchHud.Button(FreeRect(), "Freestyle: choose your moves", button)) { picking = true; picked.Clear(); }
                if (picking) DrawPicker(u);
                if (hostSaid != null) { banner = hostSaid; bannerUntil = Time.time + 6f; }
                GUI.color = Color.white;
            }
            if (Time.time < bannerUntil)
                Shadowed(new Rect(GameScreen.width * 0.15f, GameScreen.height * 0.26f, GameScreen.width * 0.7f, u * 6f), banner);
        }

        // The arena letters, large and plain (B464): a white board with a black letter stands over each marker
        // on screen whenever you ride near the arena, and the one the test sends you to is yellow and bigger.
        static readonly string[] LetterNames = { "A", "X", "C", "B", "E" };
        static readonly Vector2[] LetterSpots = { A, X, C, new Vector2(Center.x + HalfW, Center.y), new Vector2(Center.x - HalfW, Center.y) };

        void DrawLetters()
        {
            var cam = Camera.main;
            if (cam == null || player == null || player.Mount == null || Ranch.RanchHud.Covered) return;
            if ((Flat - Center).magnitude > 80f) return;
            if (letter == null) letter = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold };
            int u = Mathf.Max(13, Ranch.RanchHud.FontBase / 30);
            float ground = player.Mount.transform.position.y;
            for (int i = 0; i < LetterNames.Length; i++)
            {
                Vector3 sp = cam.WorldToScreenPoint(new Vector3(LetterSpots[i].x, ground + 2.6f, LetterSpots[i].y));
                if (sp.z < 1.5f) continue;
                bool target = running && Time.time >= goAt && Test[step].kind == Kind.Reach && (Test[step].to - LetterSpots[i]).sqrMagnitude < 1f;
                float size = Mathf.Clamp(u * 45f / sp.z, u * 1.7f, u * 4.2f) * (target ? 1.35f + 0.1f * Mathf.Sin(Time.time * 5f) : 1f);
                var r = new Rect(sp.x - size * 0.5f, GameScreen.height - sp.y - size * 0.5f, size, size);
                GUI.color = new Color(0f, 0f, 0f, 0.7f);
                Ranch.RanchHud.Shape(new Rect(r.x - 3f, r.y - 3f, r.width + 6f, r.height + 6f), Texture2D.whiteTexture);
                GUI.color = target ? new Color(1f, 0.85f, 0.2f) : new Color(1f, 1f, 1f, 0.95f);
                Ranch.RanchHud.Shape(r, Texture2D.whiteTexture);
                GUI.color = Color.black;
                letter.fontSize = Mathf.RoundToInt(size * 0.72f);
                GUI.Label(r, LetterNames[i], letter);
            }
            GUI.color = Color.white;
        }

        // The freestyle picker: tap the movements you want, in the order you will ride them, then Start.
        void DrawPicker(int u)
        {
            float w = Ranch.RanchHud.PanelWidth(0.5f), row = Mathf.Max(40f, u * 2.4f), h = row * (Moves.Length + 3.2f);
            var p = new Rect((GameScreen.width - w) * 0.5f, Mathf.Max(Ranch.RanchHud.TopInset, (GameScreen.height - h) * 0.5f), w, h);
            GUI.color = new Color(0f, 0f, 0f, 0.78f);
            Ranch.RanchHud.Shape(p, Texture2D.whiteTexture);
            GUI.color = Color.white;
            Ranch.RanchHud.Label(new Rect(p.x, p.y, p.width, row * 1.2f), "Freestyle: tap three or more movements, in your order. You are scored on accuracy.", title);
            float y = p.y + row * 1.3f;
            for (int i = 0; i < Moves.Length; i++)
            {
                int at = picked.IndexOf(i);
                GUI.color = at >= 0 ? new Color(1f, 0.85f, 0.3f) : Color.white;
                if (Ranch.RanchHud.Button(new Rect(p.x + row * 0.3f, y, p.width - row * 0.6f, row * 0.92f), (at >= 0 ? (at + 1) + ". " : "") + Moves[i].ask, button))
                { if (at >= 0) picked.RemoveAt(at); else picked.Add(i); }
                y += row;
            }
            GUI.color = Color.white;
            GUI.enabled = picked.Count >= 3;
            if (Ranch.RanchHud.Button(new Rect(p.x + row * 0.3f, y + row * 0.3f, p.width * 0.5f, row * 1.2f), picked.Count >= 3 ? $"Start ({picked.Count} movements)" : "Pick three or more", button))
            {
                var mine = new Step[picked.Count];
                for (int i = 0; i < mine.Length; i++) mine[i] = Moves[picked[i]];
                Test = mine;
                freestyle = true;
                picking = false;
                RanchQuests.HostUsed("dressage host");
                Begin();
            }
            GUI.enabled = true;
            if (Ranch.RanchHud.Button(new Rect(p.xMax - row * 0.3f - p.width * 0.3f, y + row * 0.3f, p.width * 0.3f, row * 1.2f), "Cancel", button)) picking = false;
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
