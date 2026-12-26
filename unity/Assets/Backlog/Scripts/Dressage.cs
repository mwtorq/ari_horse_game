using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace Backlog
{
    /// <summary>
    /// Dressage in free play (backlog B1 and B62, design points 40 and 42). While riding, press Dressage: the horse
    /// can no longer sprint, and four moves appear. Piaffe is a trot in place, passage a slow, suspended trot that
    /// barely moves forward, and a canter pirouette turns the horse a full circle around its hind legs at a canter.
    /// Collected makes the walk, trot and canter shorter and slower without changing the gait. Holding piaffe or
    /// passage for six seconds, or finishing a pirouette, gives XP and counts toward the "dressage" daily task.
    /// The moves reuse the horse's trot and canter clips at a changed tempo and ground speed (RanchHorse hooks
    /// paceOverride, animPace, animRate, spin); PassageLift (B315) raises the legs in the air for passage and
    /// piaffe (and a little in a collected trot). Pressing Dressage starts a passage straight away.
    /// Adds itself to the player when the ranch scene loads.
    /// </summary>
    public class Dressage : MonoBehaviour
    {
        enum Move { None, Piaffe, Passage, PirouetteLeft, PirouetteRight }

        const float HoldForCredit = 6f, PirouetteRate = 100f;

        RanchPlayer player;
        RanchHorse horse;
        bool on, collected;
        Move move;
        float held, turned;
        bool credited;
        GUIStyle button, note;
        string said = "";
        float saidUntil;

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            SceneManager.sceneLoaded -= OnSceneLoaded;
            SceneManager.sceneLoaded += OnSceneLoaded;
        }

        static void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        {
            var p = FindFirstObjectByType<RanchPlayer>();
            if (p == null || p.GetComponent<Dressage>() != null) return;
            p.gameObject.AddComponent<Dressage>().player = p;
        }

        void Awake() { Instance = this; RanchPlayer.ExtraOver += Over; }
        void OnDestroy() { if (Instance == this) Instance = null; RanchPlayer.ExtraOver -= Over; Clear(); }

        /// <summary>The rider's dressage state, read by DressageShow (B311) to mark a test.</summary>
        public static Dressage Instance { get; private set; }
        public bool On => on;
        public bool Collected => collected;
        /// <summary>"Piaffe", "Passage", "PirouetteLeft", "PirouetteRight" or "None".</summary>
        public string MoveName => move.ToString();
        /// <summary>Ends the piaffe, passage or pirouette being ridden (the end of a test).</summary>
        public void EndMove() { move = Move.None; }
        /// <summary>Seconds the current piaffe or passage has been held.</summary>
        public float Held => held;
        /// <summary>A pirouette was finished ("PirouetteLeft" or "PirouetteRight").</summary>
        public static event System.Action<string> PirouetteDone;

        // Only in real riding play: never while the opening story or the drive up to the ranch runs ("dressage
        // button shows up during opening scene and drive up to ranch", user, Dec 22, 2026; B534).
        bool Active => player != null && player.Riding && player.Mount != null && !player.Mount.Swimming && !InStory;

        static float storyCheckAt = -1f;
        static bool storyOn;
        static bool InStory
        {
            get
            {
                if (Time.unscaledTime >= storyCheckAt)
                {
                    storyCheckAt = Time.unscaledTime + 0.5f;
                    storyOn = GameObject.Find("Opening Story") != null;
                }
                return storyOn;
            }
        }

        void Update()
        {
            if (player == null) player = GetComponent<RanchPlayer>();
            var m = Active ? player.Mount : null;
            if (m != horse) { Clear(); horse = m; if (horse == null) { on = false; collected = false; move = Move.None; } }
            if (horse == null) return;
            if (!on) { Release(horse); return; }

            var g = horse.gaitSpeeds;
            Lift(horse, move == Move.Passage ? 1f : move == Move.Piaffe ? 0.85f
                : collected && horse.Gait == 2 && move == Move.None ? 0.35f : 0f);
            horse.noSprint = true;
            switch (move)
            {
                case Move.Piaffe:
                    Set(0f, g[2] * 0.8f, 0.7f, 0f, "Piaffe");
                    Hold();
                    break;
                case Move.Passage:
                    Set(g[2] * 0.42f, g[2] * 0.85f, 0.6f, 0f, "Passage");
                    Hold();
                    break;
                case Move.PirouetteLeft:
                case Move.PirouetteRight:
                    float dir = move == Move.PirouetteLeft ? -1f : 1f;
                    Set(0.25f, g[3] * 0.8f, 0.8f, dir * PirouetteRate, "Canter pirouette");
                    turned += PirouetteRate * Time.deltaTime;
                    if (turned >= 360f)
                    {
                        Reward("Full pirouette!", 2);
                        PirouetteDone?.Invoke(move.ToString());
                        move = Move.None;
                    }
                    break;
                default:
                    int gait = horse.Gait;
                    if (collected && gait >= 1 && gait <= 3)
                        Set(g[gait] * 0.72f, g[gait], 0.85f, 0f, "Collected " + RanchHorse.GaitNames[gait].ToLowerInvariant());
                    else
                        Set(-1f, -1f, 1f, 0f, null);
                    break;
            }
        }

        void Set(float pace, float anim, float rate, float spin, string style)
        {
            horse.paceOverride = pace;
            horse.animPace = anim;
            horse.animRate = rate;
            horse.spin = spin;
            horse.styleName = style;
        }

        void Hold()
        {
            held += Time.deltaTime;
            if (!credited && held >= HoldForCredit)
            {
                credited = true;
                Reward(move == Move.Piaffe ? "Steady piaffe!" : "Lovely passage!", 1);
            }
        }

        void Reward(string what, int xp)
        {
            string gain = RanchWallet.Earn(0, xp);
            Say(what + "  " + gain);
            player.Did("dressage");
        }

        void Begin(Move m)
        {
            move = move == m ? Move.None : m;      // a second press ends the move
            held = 0f;
            turned = 0f;
            credited = false;
        }

        static void Lift(RanchHorse h, float amount)
        {
            var l = h.GetComponent<PassageLift>();
            if (l == null) { if (amount <= 0f) return; l = h.gameObject.AddComponent<PassageLift>(); }
            l.target = amount;
        }

        static void Release(RanchHorse h)
        {
            if (h == null) return;
            Lift(h, 0f);
            h.paceOverride = -1f;
            h.animPace = -1f;
            h.animRate = 1f;
            h.spin = 0f;
            h.noSprint = false;
            h.styleName = null;
        }

        void Clear() { Release(horse); }

        void Say(string s) { said = s; saidUntil = Time.time + 3.5f; }

        // ------------------------------------------------------------------ buttons

        static float H => Mathf.Max(44f, Ranch.RanchHud.ButtonBase * 0.12f);

        // Left side while riding: the show and race start buttons use the +0 slot, so dressage takes the three
        // slots below it in two columns. The on-foot buttons (Talk, Hire, Garden) that share them are hidden
        // while riding.
        // With the other riding buttons on the right ("dressage button in a random place on the side", user,
        // Dec 22, 2026; B487): Dressage above Jump, Collected above it, and the four movements in the column
        // just left of them. Rows and columns as before: (2,0) Dressage, (2,1) Collected, (0,0) Piaffe,
        // (0,1) Passage, (1,0) and (1,1) the pirouettes.
        static Rect Slot(int row, int col)
        {
            if (row == 2) return Ranch.RanchHud.ActionSlot(col == 0 ? 4 : 5);
            return Ranch.RanchHud.ActionSlot(row == 0 ? 5 - col : 3 - col, 1);
        }

        bool Over(Vector2 gui)
        {
            if (!Active) return false;
            if (Slot(2, 0).Contains(gui)) return true;
            if (!on) return false;
            return Slot(0, 0).Contains(gui) || Slot(0, 1).Contains(gui) || Slot(1, 0).Contains(gui)
                || Slot(1, 1).Contains(gui) || Slot(2, 1).Contains(gui);
        }

        void OnGUI()
        {
            if (!Active) return;
            if (button == null) button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
            button.fontSize = Mathf.RoundToInt(Mathf.Max(13, Ranch.RanchHud.FontBase / 30) * 1.05f);
            Color idle = new Color(1f, 1f, 1f, 0.9f), lit = new Color(0.7f, 0.9f, 1f, 1f);

            GUI.color = on ? lit : idle;
            if (Ranch.RanchHud.Button(Slot(2, 0), on ? "Dressage: on" : "Dressage", button))
            {
                on = !on;
                move = Move.None;
                if (on) Begin(Move.Passage);          // the button itself shows a passage (user, Dec 20)
                if (!on) { collected = false; Release(horse); }
            }
            if (on)
            {
                GUI.color = collected ? lit : idle;
                if (Ranch.RanchHud.Button(Slot(2, 1), collected ? "Collected: on" : "Collected", button)) collected = !collected;
                Pick(Slot(0, 0), "Piaffe", Move.Piaffe);
                Pick(Slot(0, 1), "Passage", Move.Passage);
                Pick(Slot(1, 0), "Pirouette left", Move.PirouetteLeft);
                Pick(Slot(1, 1), "Pirouette right", Move.PirouetteRight);
            }
            GUI.color = Color.white;

            if (Time.time < saidUntil && said.Length > 0)
            {
                if (note == null) note = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
                note.fontSize = Mathf.Max(16, Ranch.RanchHud.FontBase / 26);
                var r = new Rect(GameScreen.width * 0.25f, GameScreen.height * 0.22f, GameScreen.width * 0.5f, H * 1.2f);
                GUI.color = new Color(0f, 0f, 0f, 0.55f);
                Ranch.RanchHud.Shape(r, Texture2D.whiteTexture);
                GUI.color = Color.white;
                Ranch.RanchHud.Label(r, said, note);
            }
        }

        void Pick(Rect r, string label, Move m)
        {
            GUI.color = move == m ? new Color(0.7f, 0.9f, 1f, 1f) : new Color(1f, 1f, 1f, 0.9f);
            if (Ranch.RanchHud.Button(r, label, button)) Begin(m);
        }
    }
}
