using System.Collections;
using System.Collections.Generic;
using People;
using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace Backlog
{
    /// <summary>
    /// Hire the town's stablehands (design point 39, backlog B246). The four stablehands stand in town near
    /// Mark's Equipment (B230). On foot beside one, a Hire button shows their job and daily wage. A hired hand
    /// moves to the ranch, works by the barn water trough and does their job for your horses all day:
    ///   Danny feeds and waters (and keeps the troughs full), Joe grooms, Addie trains racing (speed), Caroline trains
    ///   barrels (turning) and obedience (user, Dec 22, 2026: "Caroline only trains barrel/obedience"; B503).
    /// Wages are paid each morning (the first day on hiring). A hand you can't pay goes back to town.
    /// Beside a hired hand, letting them go is on the three-dot list and asks once more (user, Dec 28, 2026: "too easy to
    /// accidentally click it and fire your stablehand!", "ellipses menu when near a stablehand"; B1856).
    /// Hires are kept per profile.
    /// Traits (design point 39, backlog B312): each hand has a work ethic (how fully they top up needs and how
    /// much a trainer's day adds) and a calmness (a calm hand's care makes the horses calmer). The trainers
    /// train inside their wage, slowly and only up to 75; paid trainers (Training.HorseTraining) go on to 100.
    /// Needs no scene-build step: it adds itself to the player when the ranch scene loads.
    /// </summary>
    public class Stablehands : MonoBehaviour
    {
        public const string Role = "stablehand";
        const string HiredKey = "hand_hired_", PaidKey = "hand_paid_day";
        /// <summary>Row on the three-dot list, shown beside a hired hand.</summary>
        public const int MenuRow = 16;
        const float Reach = 3.6f, WorkEvery = 20f;     // seconds between rounds
        const float TrainPerDay = 0.03f, TrainCap = 0.75f;

        enum Job { Feed, Groom, Speed, Jump }

        class Hand
        {
            public PersonInfo info;
            public PersonWander wander;
            public Vector3 townHome;
            public float townYaw;
            public Job job;
            public int wage;
            public bool hired;
            public string Name => info.displayName;
        }

        static readonly Dictionary<string, Job> Jobs = new Dictionary<string, Job>
        {
            { "Danny", Job.Feed }, { "Joe", Job.Groom }, { "Addie", Job.Speed }, { "Caroline", Job.Jump },
        };

        static string JobText(Job j) => j == Job.Feed ? "feeds and waters your horses" : j == Job.Groom ? "grooms your horses"
            : j == Job.Speed ? "trains your horses for racing" : "trains your horses for barrels and obedience";
        static string JobShort(Job j) => j == Job.Feed ? "feeding" : j == Job.Groom ? "grooming" : j == Job.Speed ? "racing" : "barrels";
        static int Wage(Job j) => j == Job.Feed ? 20 : j == Job.Groom ? 15 : 30;

        /// <summary>Work ethic and calmness, 0 to 1, by name (B312).</summary>
        static readonly Dictionary<string, Vector2> Traits = new Dictionary<string, Vector2>
        {
            { "Danny", new Vector2(0.9f, 0.55f) }, { "Joe", new Vector2(0.6f, 0.95f) },
            { "Addie", new Vector2(0.85f, 0.5f) }, { "Caroline", new Vector2(0.7f, 0.85f) },
        };
        static Vector2 TraitsOf(Hand h) => Traits.TryGetValue(h.Name, out var t) ? t : new Vector2(0.7f, 0.7f);
        static string TraitText(Hand h)
        {
            var t = TraitsOf(h);
            string ethic = t.x >= 0.8f ? "hard worker" : t.x >= 0.65f ? "steady worker" : "easygoing worker";
            string calm = t.y >= 0.8f ? "very calm with horses" : t.y >= 0.6f ? "calm with horses" : "brisk with horses";
            return ethic + ", " + calm;
        }

        RanchPlayer player;
        readonly List<Hand> hands = new List<Hand>();
        Hand near, asked;                // beside you, and the one you may let go
        float nearAt, workAt;
        string said = "";
        float saidUntil;
        GUIStyle button, note;
        Vector3 yard;
        bool haveYard;

        static int Day => RanchClock.Instance != null ? RanchClock.Instance.day : Mathf.Max(1, RanchStore.GetInt("ranch_clock_day", 1));

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            SceneManager.sceneLoaded -= OnSceneLoaded;
            SceneManager.sceneLoaded += OnSceneLoaded;
        }

        static void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        {
            var p = FindFirstObjectByType<RanchPlayer>();
            if (p == null || p.GetComponent<Stablehands>() != null) return;
            p.gameObject.AddComponent<Stablehands>().player = p;
        }

        void Awake() { RanchPlayer.ExtraOver += Over; OpenMenus.Track(this, () => asked != null); }
        void OnDestroy() { RanchPlayer.ExtraOver -= Over; }

        IEnumerator Start()
        {
            if (player == null) player = GetComponent<RanchPlayer>();
            foreach (var info in FindObjectsByType<PersonInfo>(FindObjectsSortMode.None))
            {
                if (info == null || info.role != Role || string.IsNullOrEmpty(info.displayName)) continue;
                var h = new Hand
                {
                    info = info,
                    wander = info.GetComponent<PersonWander>(),
                    townHome = info.transform.position,
                    townYaw = info.transform.eulerAngles.y,
                };
                h.job = Jobs.TryGetValue(info.displayName, out var j) ? j : (Job)(hands.Count % 4);
                h.wage = Wage(h.job);
                hands.Add(h);
            }
            FindYard();
            yield return null;                               // let PersonWander.Start record the town spot first
            bool any = false;
            foreach (var h in hands)
                if (RanchStore.GetInt(HiredKey + h.Name, 0) == 1) { MoveToRanch(h); any = true; }
            if (any) PayWages();
            workAt = Time.time + 3f;
        }

        /// <summary>Where hired hands stand: beside the barn water trough, else by the hay.</summary>
        void FindYard()
        {
            RanchStation pick = null;
            foreach (var s in FindObjectsByType<RanchStation>(FindObjectsSortMode.None))
            {
                if (s == null) continue;
                if (s.kind == RanchStation.Kind.Trough) { pick = s; break; }
                if (s.kind == RanchStation.Kind.Hay && pick == null) pick = s;
            }
            if (pick != null) { yard = pick.transform.position; haveYard = true; }
            else if (player != null) { yard = player.transform.position; haveYard = true; }
        }

        /// <summary>A clear spot on open ground near the yard for the n-th hired hand.</summary>
        Vector3 SpotFor(int slot)
        {
            for (int ring = 0; ring < 4; ring++)
                for (int k = 0; k < 12; k++)
                {
                    float a = (slot * 75f + k * 30f) * Mathf.Deg2Rad, r = 2.4f + ring * 0.9f;
                    Vector3 p = yard + new Vector3(Mathf.Sin(a), 0f, Mathf.Cos(a)) * r;
                    if (!Physics.Raycast(p + Vector3.up * 2f, Vector3.down, out var hit, 4f, ~0, QueryTriggerInteraction.Ignore)) continue;
                    if (Mathf.Abs(hit.point.y - yard.y) > 1f || hit.normal.y < 0.85f) continue;
                    p.y = hit.point.y;
                    if (Physics.CheckCapsule(p + Vector3.up * 0.45f, p + Vector3.up * 1.6f, 0.32f, ~0, QueryTriggerInteraction.Ignore)) continue;
                    bool taken = false;
                    foreach (var o in hands) if (o.hired && o.info != null && (o.info.transform.position - p).sqrMagnitude < 1.4f) taken = true;
                    if (!taken) return p;
                }
            return yard + new Vector3(2f + slot, 0f, 0f);
        }

        void MoveToRanch(Hand h)
        {
            h.hired = true;
            if (!haveYard) return;
            int slot = 0;
            foreach (var o in hands) { if (o == h) break; if (o.hired) slot++; }
            Vector3 p = SpotFor(slot);
            Vector3 look = yard - p; look.y = 0f;
            float yaw = look.sqrMagnitude > 0.01f ? Quaternion.LookRotation(look).eulerAngles.y : 0f;
            if (h.wander != null) { h.wander.SetHome(p, yaw); h.wander.radius = 2.5f; }
            else h.info.transform.SetPositionAndRotation(p, Quaternion.Euler(0f, yaw, 0f));
        }

        void SendToTown(Hand h)
        {
            h.hired = false;
            RanchStore.SetInt(HiredKey + h.Name, 0);
            RanchStore.Flush();
            if (h.wander != null) { h.wander.SetHome(h.townHome, h.townYaw); h.wander.radius = 2f; }
            else h.info.transform.SetPositionAndRotation(h.townHome, Quaternion.Euler(0f, h.townYaw, 0f));
        }

        void Hire(Hand h)
        {
            if (!RanchWallet.Spend(h.wage)) { Say($"{h.Name} asks {h.wage} coins a day. You have {RanchWallet.Coins}."); return; }
            RanchStore.SetInt(HiredKey + h.Name, 1);
            if (RanchStore.GetInt(PaidKey, 0) < Day) RanchStore.SetInt(PaidKey, Day);
            RanchStore.Flush();
            MoveToRanch(h);
            if (player != null) player.Did("hire");
            Say($"{h.Name} is on your payroll ({h.wage} coins a day) and {JobText(h.job)}. Find them by the water trough in the barn.");
        }

        /// <summary>Each new morning: pay every hired hand for the days since the last pay (at most three).
        /// A hand who can't be paid goes back to town.</summary>
        void PayWages()
        {
            int day = Day, paid = RanchStore.GetInt(PaidKey, day);
            if (paid >= day) { if (RanchStore.GetInt(PaidKey, 0) == 0) { RanchStore.SetInt(PaidKey, day); RanchStore.Flush(); } return; }
            int days = Mathf.Clamp(day - paid, 1, 3), total = 0;
            var left = new List<string>();
            foreach (var h in hands)
            {
                if (!h.hired) continue;
                int owe = h.wage * days;
                if (RanchWallet.Spend(owe)) total += owe;
                else { SendToTown(h); left.Add(h.Name); }
            }
            RanchStore.SetInt(PaidKey, day);
            RanchStore.Flush();
            string s = total > 0 ? $"Paid {total} coins in wages." : "";
            if (left.Count > 0) s += (s.Length > 0 ? " " : "") + string.Join(" and ", left) + " went back to Wild Oaks unpaid.";
            if (s.Length > 0) Say(s);
        }

        void Say(string s) { said = s; saidUntil = Time.time + 6f; }

        void Update()
        {
            if (hands.Count == 0) return;
            if (Time.time > workAt)
            {
                workAt = Time.time + WorkEvery;
                PayWages();
                Work();
            }
            if (Time.time < nearAt) return;
            nearAt = Time.time + 0.25f;
            near = null;
            if (player == null || player.Riding) { asked = null; return; }
            float best = Reach * Reach;
            foreach (var h in hands)
            {
                if (h.info == null) continue;
                float d = (h.info.transform.position - transform.position).sqrMagnitude;
                if (d < best && Ranch.RanchSight.Person(transform.position, h.info.transform)) { best = d; near = h; }   // not through the barn wall (B1906)
            }
            if (asked != null && (!asked.hired || asked.info == null || (asked.info.transform.position - transform.position).sqrMagnitude > 64f)) asked = null;
        }

        /// <summary>One round of chores by every hired hand, for the tame horses at the ranch.</summary>
        void Work()
        {
            bool feed = false, groom = false, speed = false, jump = false;
            float fill = 0.75f, trainBy = 1f, calmBy = 0f;
            foreach (var h in hands)
            {
                if (!h.hired) continue;
                var t = TraitsOf(h);
                if (h.job == Job.Feed) feed = true; else if (h.job == Job.Groom) groom = true;
                else if (h.job == Job.Speed) speed = true; else jump = true;
                if (h.job == Job.Feed || h.job == Job.Groom) fill = Mathf.Max(fill, 0.7f + 0.25f * t.x);
                else trainBy = Mathf.Max(trainBy, 0.6f + 0.8f * t.x);
                calmBy = Mathf.Max(calmBy, t.y);
            }
            if (!feed && !groom && !speed && !jump) return;

            int day = Day;
            bool trainToday = (speed || jump) && RanchStore.GetInt("hand_trained_day", 0) < day;
            foreach (var horse in FindObjectsByType<RanchHorse>(FindObjectsSortMode.None))
            {
                if (horse == null || !horse.Tamed || !horse.AtRanch || horse.Ridden || horse.Needs == null) continue;
                var n = horse.Needs;
                if (feed && n.hunger < 0.55f) n.Feed(fill - n.hunger);
                if (feed && n.thirst < 0.55f) n.Drink(fill - n.thirst);
                if (groom && n.coat < 0.6f) n.Brush(fill - n.coat);
                float per = TrainPerDay * trainBy;
                if (trainToday && speed && n.speed >= 0f && n.speed < TrainCap) n.TrainSpeed(Mathf.Min(per, TrainCap - n.speed));
                // Caroline: barrels (turning) and obedience (B503). A calm hand's care (B312), up to the same cap.
                if (trainToday && jump && HorseStats.Turn(horse) < TrainCap) HorseStats.Train(horse, 0, Mathf.Min(per, TrainCap - HorseStats.Turn(horse)));
                if (trainToday && jump && HorseStats.Obedience(horse) < TrainCap) HorseStats.Train(horse, 1, Mathf.Min(per, TrainCap - HorseStats.Obedience(horse)));
                if (calmBy > 0f && RanchStore.GetInt("hand_calm_day", 0) < day && HorseStats.Calm(horse) < TrainCap) HorseStats.TrainCalm(horse, Mathf.Min(0.015f * calmBy, TrainCap - HorseStats.Calm(horse)));
                if (trainToday && speed) n.Feed(0f);           // TrainSpeed does not save on its own
            }
            if (trainToday) { RanchStore.SetInt("hand_trained_day", day); RanchStore.Flush(); }
            if (calmBy > 0f && RanchStore.GetInt("hand_calm_day", 0) < day) { RanchStore.SetInt("hand_calm_day", day); RanchStore.Flush(); }
            if (feed)
                foreach (var s in FindObjectsByType<RanchStation>(FindObjectsSortMode.None))
                    if (s != null && s.kind == RanchStation.Kind.Trough && s.level < 0.4f) s.Fill(0.9f - s.level);
        }

        // ------------------------------------------------------------------ screen

        void ShowTraits(Hand h, int u)
        {
            var b = ButtonRect();
            var r = new Rect(b.xMax + u * 0.6f, b.y + b.height * 0.1f, Mathf.Min(GameScreen.width * 0.4f, u * 22f), b.height * 0.8f);
            GUI.color = new Color(0f, 0f, 0f, 0.5f);
            Ranch.RanchHud.Shape(r, Texture2D.whiteTexture);
            GUI.color = Color.white;
            note.fontSize = Mathf.RoundToInt(u * 0.85f);
            Ranch.RanchHud.Label(r, h.Name + ": " + TraitText(h), note);
            note.fontSize = u;
        }

        /// <summary>The question before a hand is let go. The way out is the last button; yes is on the other side.</summary>
        void DrawPage(int u)
        {
            var h = asked;
            var safe = GameScreen.safeArea;
            float bh = Mathf.Max(44f, Ranch.RanchHud.ButtonBase * 0.12f), pad = u * 0.9f;
            float wide = Mathf.Min(safe.width * 0.9f, u * 26f), tall = Mathf.Min(safe.height * 0.94f, bh + u * 9f + pad * 3f);
            var p = new Rect(safe.center.x - wide / 2f, GameScreen.height - safe.center.y - tall / 2f, wide, tall);
            GUI.depth = -16;
            GUI.color = new Color(0.08f, 0.07f, 0.06f, 0.93f);
            Ranch.RanchHud.Shape(p, Texture2D.whiteTexture);
            GUI.color = Color.white;
            float half = (wide - pad * 3f) / 2f, foot = p.yMax - pad - bh;
            Ranch.RanchHud.Label(new Rect(p.x + pad, p.y + pad, wide - pad * 2f, foot - p.y - pad * 2f),
                $"Let {h.Name} go?\n{h.Name} {JobText(h.job)} for {h.wage} coins a day, and would stop now and go back to town.", note);
            if (Ranch.RanchHud.Button(new Rect(p.x + pad, foot, half, bh), "Yes, let go", button))
            {
                asked = null;
                SendToTown(h);
                Say($"{h.Name} heads back to Wild Oaks. You can hire them again there.");
            }
            else if (Ranch.RanchHud.Button(new Rect(p.x + pad * 2f + half, foot, half, bh), $"Keep {h.Name}", button)) { asked = null; OpenMenus.BackToList(); }
        }

        static Rect ButtonRect()
        {
            float h = Mathf.Max(44f, Ranch.RanchHud.ButtonBase * 0.12f);
            return Ranch.RanchHud.Side(new Rect(h * 0.5f, GameScreen.height * 0.42f + h * 2.5f, h * 3.6f, h));
        }

        bool Over(Vector2 gui) => asked != null || near != null && (near.hired ? Ranch.RanchHud.MenuOpen && Ranch.RanchHud.MenuSlot(MenuRow).Contains(gui) : ButtonRect().Contains(gui));

        void OnGUI()
        {
            if (RanchMap.IsOpen || HorseDealer.IsOpen) return;
            if (button == null)
            {
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
                note = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
            }
            int u = Mathf.Max(12, Ranch.RanchHud.FontBase / 34);
            button.fontSize = Mathf.RoundToInt(u * 0.95f);
            note.fontSize = u;
            if (asked != null) DrawPage(u);
            else if (near != null && near.hired && player != null && !player.Riding)
            {
                if (Ranch.RanchHud.MenuOpen && Ranch.RanchHud.Button(Ranch.RanchHud.MenuSlot(MenuRow), $"Let {near.Name} go", button)) { asked = near; OpenMenus.FromList(); }
            }
            else if (near != null && player != null && !player.Riding)
            {
                ShowTraits(near, u);
                if (Ranch.RanchHud.Button(ButtonRect(), $"Hire {near.Name}: {JobShort(near.job)}\n{near.wage} coins a day", button)) Hire(near);
            }
            if (Time.time < saidUntil && said.Length > 0)
            {
                var r = new Rect(GameScreen.width * 0.2f, GameScreen.height * 0.14f, GameScreen.width * 0.6f, u * 2.8f);
                GUI.color = Color.white;
                Ranch.RanchHud.Notice(r, said, note);
            }
        }
    }
}
