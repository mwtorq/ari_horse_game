using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace Backlog
{
    /// <summary>
    /// The kitchen garden in front of the ranch house (design point 12 "plant", backlog B247; older ask B53).
    /// Six raised beds (GardenBeds from Tools/blender/build_garden.py, placed by RanchSceneBuilder). Buy carrot or
    /// lettuce seeds and a watering can at the garden center; fill the can at the pump (6 beds a can). On foot beside
    /// an empty bed, Plant; beside a planted bed, Water once a game day. Each morning after a watered day the crop
    /// grows a stage: carrots are ready after 3 watered days (4 horse treats), lettuce after 2 (6 heads that Frank,
    /// the gardener in town, buys for 5 coins each). An unwatered bed waits; nothing dies. Kept per profile.
    /// Needs no scene-build step for the game logic: it adds itself to the player when the ranch scene loads.
    /// </summary>
    public class Garden : MonoBehaviour
    {
        public const string CarrotSeeds = "seed_carrot", LettuceSeeds = "seed_lettuce", Can = "can", Lettuce = "lettuce";
        public const int CanHolds = 6, LettucePrice = 5, CarrotTreats = 4, LettuceHeads = 6;
        const string WaterKey = "garden_can_water";
        const float Reach = 0.95f;
        static readonly float[] StageScale = { 0.16f, 0.42f, 0.72f, 1f };

        enum Crop { None, Carrot, Lettuce }

        class Bed
        {
            public int index;
            public Transform at;
            public GameObject carrots, lettuce;
            string K(string what) => "garden_" + index + "_" + what;
            public Crop crop { get => (Crop)RanchStore.GetInt(K("crop"), 0); set => RanchStore.SetInt(K("crop"), (int)value); }
            public int stage { get => RanchStore.GetInt(K("stage"), 0); set => RanchStore.SetInt(K("stage"), value); }
            public int wet { get => RanchStore.GetInt(K("wet"), 0); set => RanchStore.SetInt(K("wet"), value); }
            public int seen { get => RanchStore.GetInt(K("seen"), 0); set => RanchStore.SetInt(K("seen"), value); }
            public bool Ready => crop != Crop.None && stage >= 3;
        }

        RanchPlayer player;
        readonly System.Collections.Generic.List<Bed> beds = new System.Collections.Generic.List<Bed>();
        Bed near;
        RanchStation nearPump;
        Transform frank;
        bool nearFrank;
        float nearAt, tickAt, lookFrankAt;
        string said = "";
        float saidUntil;
        GUIStyle button, note;

        static int Day => RanchClock.Instance != null ? RanchClock.Instance.day : Mathf.Max(1, RanchStore.GetInt("ranch_clock_day", 1));
        public static int Water => RanchStore.GetInt(WaterKey, 0);

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            SceneManager.sceneLoaded -= OnSceneLoaded;
            SceneManager.sceneLoaded += OnSceneLoaded;
        }

        static void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        {
            var p = FindFirstObjectByType<RanchPlayer>();
            if (p == null || p.GetComponent<Garden>() != null) return;
            p.gameObject.AddComponent<Garden>().player = p;
        }

        void Awake() { RanchPlayer.ExtraOver += Over; }
        void OnDestroy() { RanchPlayer.ExtraOver -= Over; }

        void Start()
        {
            if (player == null) player = GetComponent<RanchPlayer>();
            // The beds are children of the garden holder (its model copy is also named GardenBeds, so find a bed).
            Transform root = null;
            foreach (var t0 in FindObjectsByType<Transform>(FindObjectsSortMode.None))
                if (t0.name == "GardenBed0") { root = t0.parent; break; }
            if (root == null) return;
            for (int i = 0; i < 6; i++)
            {
                var t = root.Find("GardenBed" + i);
                if (t == null) continue;
                var c = t.Find("GardenCarrots");
                var l = t.Find("GardenLettuce");
                beds.Add(new Bed { index = i, at = t, carrots = c ? c.gameObject : null, lettuce = l ? l.gameObject : null });
            }
            Grow();
            foreach (var b in beds) Show(b);
        }

        /// <summary>Each new day: a bed watered the day before grows one stage.</summary>
        void Grow()
        {
            int day = Day;
            bool changed = false;
            foreach (var b in beds)
            {
                if (b.seen >= day) continue;
                if (b.crop != Crop.None && b.stage < 3 && b.wet >= day - 1 && b.wet >= b.seen && b.wet < day)
                {
                    b.stage = b.stage + 1;
                    Show(b);
                }
                b.seen = day;
                changed = true;
            }
            if (changed) RanchStore.Flush();
        }

        static void Show(Bed b)
        {
            var crop = b.crop;
            if (b.carrots != null) b.carrots.SetActive(crop == Crop.Carrot);
            if (b.lettuce != null) b.lettuce.SetActive(crop == Crop.Lettuce);
            var go = crop == Crop.Carrot ? b.carrots : crop == Crop.Lettuce ? b.lettuce : null;
            if (go == null) return;
            float s = StageScale[Mathf.Clamp(b.stage, 0, 3)];
            go.transform.localScale = new Vector3(s, s * (b.stage == 0 ? 0.7f : 1f), s);
        }

        void Plant(Bed b, Crop crop)
        {
            string seeds = crop == Crop.Carrot ? CarrotSeeds : LettuceSeeds;
            if (RanchWallet.Count(seeds) < 1) return;
            RanchWallet.Add(seeds, -1);
            b.crop = crop;
            b.stage = crop == Crop.Lettuce ? 1 : 0;     // lettuce comes up fast: ready after two watered days
            b.wet = 0;
            b.seen = Day;
            RanchStore.Flush();
            Show(b);
            if (player != null) player.Did("plant");
            Say((crop == Crop.Carrot ? "Carrots" : "Lettuce") + " planted. Water the bed once a day.");
        }

        void WaterBed(Bed b)
        {
            if (Water < 1) { Say("The watering can is empty. Fill it at the pump."); return; }
            RanchStore.SetInt(WaterKey, Water - 1);
            b.wet = Day;
            RanchStore.Flush();
            if (player != null) player.Did("water_garden");
            Say(b.Ready ? "Watered." : "Watered. It grows overnight.");
        }

        void Harvest(Bed b)
        {
            string got;
            if (b.crop == Crop.Carrot) { RanchWallet.Add("treat", CarrotTreats); got = $"{CarrotTreats} carrots (horse treats)"; }
            else { RanchWallet.Add(Lettuce, LettuceHeads); got = $"{LettuceHeads} heads of lettuce (Frank in town buys them)"; }
            b.crop = Crop.None;
            b.stage = 0;
            b.wet = 0;
            string xp = RanchWallet.Earn(0, 3);
            RanchStore.Flush();
            Show(b);
            if (player != null) player.Did("harvest");
            Say("Picked " + got + ".  " + xp);
        }

        void FillCan()
        {
            RanchStore.SetInt(WaterKey, CanHolds);
            RanchStore.Flush();
            Say($"The watering can is full: enough for {CanHolds} beds.");
        }

        void SellLettuce()
        {
            int n = RanchWallet.Count(Lettuce);
            if (n < 1) return;
            RanchWallet.Add(Lettuce, -n);
            string earned = RanchWallet.Earn(n * LettucePrice, n);
            Say($"Frank buys {n} lettuce.  {earned}");
        }

        void Say(string s) { said = s; saidUntil = Time.time + 4.5f; }

        void Update()
        {
            if (Time.time > tickAt) { tickAt = Time.time + 2f; if (beds.Count > 0) Grow(); }
            if (Time.time < nearAt) return;
            nearAt = Time.time + 0.2f;
            near = null; nearPump = null; nearFrank = false;
            if (player == null || player.Riding) return;
            Vector3 me = transform.position;
            float best = float.MaxValue;
            foreach (var b in beds)
            {
                if (b.at == null) continue;
                Vector3 l = b.at.InverseTransformPoint(me);
                float dx = Mathf.Max(0f, Mathf.Abs(l.x) - 0.63f), dz = Mathf.Max(0f, Mathf.Abs(l.z) - 0.24f);
                float d = dx * dx + dz * dz;
                if (d < Reach * Reach && d < best && Mathf.Abs(l.y) < 2f) { best = d; near = b; }
            }
            if (near != null) return;
            if (RanchWallet.Count(Can) > 0 && Water < CanHolds)
                foreach (var st in FindObjectsByType<RanchStation>(FindObjectsSortMode.None))
                    if (st != null && st.kind == RanchStation.Kind.Pump && (st.transform.position - me).sqrMagnitude < st.reach * st.reach * 1.4f) { nearPump = st; break; }
            if (RanchWallet.Count(Lettuce) > 0)
            {
                if (frank == null && Time.time > lookFrankAt) { lookFrankAt = Time.time + 10f; frank = RanchQuests.PersonWithRole("gardener"); }
                nearFrank = frank != null && (frank.position - me).sqrMagnitude < 3.6f * 3.6f;
            }
        }

        // ------------------------------------------------------------------ screen

        static float H => Mathf.Max(44f, Screen.height * 0.12f);
        static Rect Slot(int col) => new Rect(H * 0.5f + col * H * 2.9f, Screen.height * 0.42f + H * 2.5f, H * 2.7f, H);

        bool Over(Vector2 gui)
        {
            if (near == null && nearPump == null && !nearFrank) return false;
            return Slot(0).Contains(gui) || (near != null && Slot(1).Contains(gui));
        }

        void OnGUI()
        {
            if (RanchMap.IsOpen || HorseDealer.IsOpen) return;
            if (button == null)
            {
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
                note = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
            }
            int u = Mathf.Max(12, Screen.height / 34);
            button.fontSize = Mathf.RoundToInt(u * 0.9f);
            note.fontSize = u;
            if (player != null && !player.Riding)
            {
                if (near != null) BedButtons(near);
                else if (nearPump != null) { if (GUI.Button(Slot(0), $"Fill watering can\n({Water}/{CanHolds})", button)) FillCan(); }
                else if (nearFrank)
                {
                    int n = RanchWallet.Count(Lettuce);
                    if (GUI.Button(Slot(0), $"Sell {n} lettuce\n+{n * LettucePrice} coins", button)) SellLettuce();
                }
            }
            if (Time.time < saidUntil && said.Length > 0)
            {
                var r = new Rect(Screen.width * 0.2f, Screen.height * 0.22f, Screen.width * 0.6f, u * 2.6f);
                GUI.color = new Color(0f, 0f, 0f, 0.55f);
                GUI.DrawTexture(r, Texture2D.whiteTexture);
                GUI.color = Color.white;
                GUI.Label(r, said, note);
            }
        }

        void BedButtons(Bed b)
        {
            var crop = b.crop;
            if (crop == Crop.None)
            {
                int c = RanchWallet.Count(CarrotSeeds), l = RanchWallet.Count(LettuceSeeds);
                if (c + l == 0) { GUI.enabled = false; GUI.Button(Slot(0), "Empty bed\nbuy seeds in town", button); GUI.enabled = true; return; }
                int col = 0;
                if (c > 0 && GUI.Button(Slot(col++), $"Plant carrots\n({c} packet{(c == 1 ? "" : "s")})", button)) Plant(b, Crop.Carrot);
                if (l > 0 && GUI.Button(Slot(col), $"Plant lettuce\n({l} packet{(l == 1 ? "" : "s")})", button)) Plant(b, Crop.Lettuce);
                return;
            }
            string name = crop == Crop.Carrot ? "carrots" : "lettuce";
            if (b.Ready) { if (GUI.Button(Slot(0), "Harvest " + name, button)) Harvest(b); return; }
            int left = 3 - b.stage;
            string grow = $"{(crop == Crop.Carrot ? "Carrots" : "Lettuce")}: {left} more day{(left == 1 ? "" : "s")}";
            if (b.wet == Day)
            {
                GUI.enabled = false;
                GUI.Button(Slot(0), grow + "\nwatered today", button);
                GUI.enabled = true;
            }
            else if (RanchWallet.Count(Can) < 1)
            {
                GUI.enabled = false;
                GUI.Button(Slot(0), grow + "\nneeds a watering can", button);
                GUI.enabled = true;
            }
            else if (GUI.Button(Slot(0), $"Water {name}\n(can {Water}/{CanHolds})", button)) WaterBed(b);
        }
    }
}
