using System.Collections.Generic;
using Economy;
using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace Backlog
{
    /// <summary>
    /// The kitchen garden in front of the ranch house (design point 12 "plant", backlog B247; older ask B53).
    /// Six raised beds (GardenBeds from Tools/blender/build_garden.py, placed by RanchSceneBuilder). Buy seeds or
    /// starter plants (Economy.Plants, over sixty kinds; B1508) and a watering can at Frank's Garden Center; fill the
    /// can (6 beds a can) at the hand pump beside the beds, the barn's pump or any of the ranch's troughs. The can that
    /// stands by the beds is yours to take, so nobody is stuck without one (B1802). On foot beside an empty bed, Plant opens a page of picture cards with the seeds
    /// you have; beside a planted bed, Water once a game day. Each morning after a watered day the crop grows a day;
    /// each kind takes its own number of watered days. An unwatered bed waits; nothing dies. Kept per profile.
    /// Extras from the garden center (design point 12; backlog B314): a rake (keeps) to rake an empty bed before
    /// planting (+1 of its crop), plant nutrients (+2), a fast-grow elixir (the crop grows a day at once) and a
    /// bigger-plant elixir (twice the crop, and the plants stand a quarter taller).
    /// Needs no scene-build step for the game logic: it adds itself to the player when the ranch scene loads.
    /// </summary>
    public class Garden : MonoBehaviour
    {
        public const string Can = "can";
        public const string Rake = "rake", Nutrients = "nutrients", FastGrow = "fastgrow", BigGrow = "biggrow";
        public const int CanHolds = 6;
        const string WaterKey = "garden_can_water";
        const float Reach = 0.95f;

        class Bed
        {
            public int index;
            public Transform at;
            string K(string what) => "garden_" + index + "_" + what;
            /// <summary>What grows here, by its number in Economy.Plants; 0 is an empty bed (1 carrots and 2 lettuce, as
            /// saves from before B1508 have them).</summary>
            public int crop { get => RanchStore.GetInt(K("crop"), 0); set => RanchStore.SetInt(K("crop"), value); }
            public Plants.Plant plant => Plants.Numbered(crop);
            /// <summary>Days grown so far.</summary>
            public int stage { get => RanchStore.GetInt(K("stage"), 0); set => RanchStore.SetInt(K("stage"), value); }
            public int wet { get => RanchStore.GetInt(K("wet"), 0); set => RanchStore.SetInt(K("wet"), value); }
            public int seen { get => RanchStore.GetInt(K("seen"), 0); set => RanchStore.SetInt(K("seen"), value); }
            public bool Ready => plant != null && stage >= plant.days;
            public bool raked { get => RanchStore.GetInt(K("raked"), 0) == 1; set => RanchStore.SetInt(K("raked"), value ? 1 : 0); }
            public bool fed { get => RanchStore.GetInt(K("fed"), 0) == 1; set => RanchStore.SetInt(K("fed"), value ? 1 : 0); }
            public bool big { get => RanchStore.GetInt(K("big"), 0) == 1; set => RanchStore.SetInt(K("big"), value ? 1 : 0); }
            /// <summary>The harvest: the crop's base count, +1 raked, +2 fed, twice that with the bigger-plant elixir.</summary>
            public int Yield(int basic) => (basic + (raked ? 1 : 0) + (fed ? 2 : 0)) * (big ? 2 : 1);
        }

        RanchPlayer player;
        readonly List<Bed> beds = new List<Bed>();
        GardenPlants plants;
        Bed picking;                 // the bed the seed page is open for
        int page;
        Bed near;
        Transform gardenPump;        // the hand pump beside the beds (RanchSceneBuilder; B1802)
        enum Source { None, GardenPump, Pump, Trough, PastureTrough }
        Source nearWater;            // where the can can be filled from here
        RanchStation nearTrough;
        Transform frank;
        int harvestWorth;           // coins Frank, standing beside you, pays for every crop in the bag
        float nearAt, tickAt, lookFrankAt;
        string said = "";
        float saidUntil;
        GUIStyle button, note, title;
        static Garden instance;

        /// <summary>The page of seeds to plant is open.</summary>
        public static bool IsOpen => instance != null && instance.picking != null;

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

        void Awake() { instance = this; RanchPlayer.ExtraOver += Over; }
        void OnDestroy() { if (instance == this) instance = null; RanchPlayer.ExtraOver -= Over; }

        void Start()
        {
            if (player == null) player = GetComponent<RanchPlayer>();
            // The beds are children of the garden holder (its model copy is also named GardenBeds, so find a bed).
            Transform root = null;
            foreach (var t0 in FindObjectsByType<Transform>(FindObjectsSortMode.None))
                if (t0.name == "GardenBed0") { root = t0.parent; break; }
            if (root == null) return;
            plants = root.GetComponentInParent<GardenPlants>();
            gardenPump = root.Find("GardenPump");
            for (int i = 0; i < 6; i++)
            {
                var t = root.Find("GardenBed" + i);
                if (t == null) continue;
                beds.Add(new Bed { index = i, at = t });
            }
            Grow();
            foreach (var b in beds) Show(b);
        }

        /// <summary>Each new day: a bed watered the day before grows one day.</summary>
        void Grow()
        {
            int day = Day;
            bool changed = false;
            foreach (var b in beds)
            {
                if (b.seen >= day) continue;
                if (b.plant != null && !b.Ready && b.wet >= day - 1 && b.wet >= b.seen && b.wet < day)
                {
                    b.stage = b.stage + 1;
                    Show(b);
                }
                b.seen = day;
                changed = true;
            }
            if (changed) RanchStore.Flush();
        }

        void Show(Bed b)
        {
            if (plants == null) return;
            var p = b.plant;
            plants.Set(b.at, p != null ? p.id : null, p != null ? b.stage / (float)p.days : 0f, b.big);
        }

        void Plant(Bed b, Plants.Plant p, bool starter)
        {
            string item = starter ? p.StarterId : p.SeedId;
            if (b.crop != 0 || RanchWallet.Count(item) < 1) return;
            RanchWallet.Add(item, -1);
            b.crop = p.n;
            b.stage = starter ? p.StarterDays : p.start;
            b.wet = 0;
            b.seen = Day;
            RanchStore.Flush();
            Show(b);
            if (player != null) player.Did("plant");
            Say($"{p.title} planted. Water the bed " + (p.days - b.stage == 1 ? "for one day." : $"once a day for {p.days - b.stage} days."));
        }

        void WaterBed(Bed b)
        {
            if (Water < 1) { Say("The watering can is empty. Fill it at the pump beside the beds."); return; }
            RanchStore.SetInt(WaterKey, Water - 1);
            b.wet = Day;
            RanchStore.Flush();
            if (player != null) player.Did("water_garden");
            Say(b.Ready ? "Watered." : "Watered. It grows overnight.");
        }

        void Harvest(Bed b)
        {
            var p = b.plant;
            if (p == null) return;
            int n = b.Yield(p.yield);
            RanchWallet.Add(p.GoodsId, n);
            var goods = Goods.Get(p.GoodsId);
            string got = p.id == "carrot" ? $"{n} {(n == 1 ? p.one : p.many)} (horse treats)" : $"{n} {(n == 1 ? p.one : p.many)}";
            if (goods != null && goods.Sellable) got += " (Frank in Wild Oaks buys them)";
            b.crop = 0;
            b.stage = 0;
            b.wet = 0;
            b.raked = b.fed = b.big = false;
            string xp = RanchWallet.Earn(0, 3);
            RanchStore.Flush();
            Show(b);
            if (player != null) player.Did("harvest");
            Say("Picked " + got + ".  " + xp);
        }

        void RakeBed(Bed b)
        {
            b.raked = true;
            RanchStore.Flush();
            Say("Raked smooth and crumbly: this bed will give one more of its crop.");
        }

        /// <summary>Nutrients and elixirs for a planted bed that is still growing (B314), in slots 1 and 2.</summary>
        void ExtraButtons(Bed b)
        {
            int col = 1;
            int n = RanchWallet.Count(Nutrients), f = RanchWallet.Count(FastGrow), g = RanchWallet.Count(BigGrow);
            if (n > 0 && !b.fed && Ranch.RanchHud.Button(Slot(col++), $"Nutrients ({n})\n+2 crop", button))
            {
                RanchWallet.Add(Nutrients, -1); b.fed = true; RanchStore.Flush();
                Say("Fed the bed: two more of its crop at harvest.");
                return;
            }
            if (col <= 2 && f > 0 && Ranch.RanchHud.Button(Slot(col++), $"Fast-grow ({f})\ngrows a day now", button))
            {
                RanchWallet.Add(FastGrow, -1); b.stage = Mathf.Min(b.plant.days, b.stage + 1); RanchStore.Flush(); Show(b);
                Say(b.Ready ? "It shoots up: ready to harvest!" : "It shoots up a day.");
                return;
            }
            if (col <= 2 && g > 0 && !b.big && Ranch.RanchHud.Button(Slot(col), $"Bigger-plant ({g})\ntwice the crop", button))
            {
                RanchWallet.Add(BigGrow, -1); b.big = true; RanchStore.Flush(); Show(b);
                Say("The plants fill out: twice the crop at harvest.");
            }
        }

        void TakeCan()
        {
            RanchWallet.Add(Can, 1);
            RanchStore.Flush();
            Say("The watering can is yours. Fill it at the pump beside the beds.");
        }

        void FillCan(Source from)
        {
            if (from == Source.Trough && nearTrough != null) nearTrough.Take(0.05f);
            Vector3 at = transform.position + transform.forward * 0.5f + Vector3.up * 0.5f;
            GameSound.GameSounds.Play(GameSound.GameSounds.WaterPour, at, 0.8f);
            if (from == Source.Pump || from == Source.GardenPump) GameSound.GameSounds.Play(GameSound.GameSounds.PumpStroke, at, 0.85f);
            RanchStore.SetInt(WaterKey, CanHolds);
            RanchStore.Flush();
            Say($"The watering can is full: enough for {CanHolds} beds.");
        }

        void Say(string s) { said = s; saidUntil = Time.time + 4.5f; }

        void Update()
        {
            if (Time.time > tickAt) { tickAt = Time.time + 2f; if (beds.Count > 0) Grow(); }
            if (Time.time < nearAt) return;
            nearAt = Time.time + 0.2f;
            near = null; nearWater = Source.None; nearTrough = null; harvestWorth = 0;
            if (player == null || player.Riding) { picking = null; return; }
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
            if (picking != null && (picking != near || picking.crop != 0)) picking = null;      // walked away, or planted
            if (near != null) return;
            FindWater(me);
            if (frank == null && Time.time > lookFrankAt) { lookFrankAt = Time.time + 10f; frank = RanchQuests.PersonWithRole("gardener"); }
            if (frank != null && (frank.position - me).sqrMagnitude < 3.6f * 3.6f)
                foreach (var it in Harvested()) harvestWorth += RanchWallet.Count(it.id) * it.sell;
        }

        /// <summary>The pump or trough in reach, if any. It counts without a can or with a full one too, so that the button
        /// there can say what is missing (user, Dec 27, 2026: "I cannot fill watering can in barn"; B1802).</summary>
        void FindWater(Vector3 me)
        {
            if (gardenPump != null && Flat(gardenPump.position - me) < 2.2f) { nearWater = Source.GardenPump; return; }
            if (stations == null) stations = FindObjectsByType<RanchStation>(FindObjectsSortMode.None);
            foreach (var st in stations)
            {
                if (st == null || Flat(st.transform.position - me) > st.reach * 1.18f) continue;
                if (st.kind == RanchStation.Kind.Pump) { nearWater = Source.Pump; return; }
                if (st.kind == RanchStation.Kind.Trough && st.level > 0.08f) { nearWater = Source.Trough; nearTrough = st; }
            }
            if (nearWater != Source.None) return;
            var pasture = RanchPasture.Home;
            if (pasture != null && pasture.water != null && Flat(pasture.water.position - me) < 2.4f) nearWater = Source.PastureTrough;
        }

        RanchStation[] stations;

        static float Flat(Vector3 d) { return Mathf.Abs(d.y) > 3f ? float.MaxValue : new Vector2(d.x, d.z).magnitude; }

        void WaterButton()
        {
            if (RanchWallet.Count(Can) < 1)
            {
                if (nearWater == Source.GardenPump) { if (Ranch.RanchHud.Button(Slot(0), "Take the\nwatering can", button)) TakeCan(); return; }
                GUI.enabled = false;
                Ranch.RanchHud.Button(Slot(0), "Your watering can is\nby the garden beds", button);
                GUI.enabled = true;
            }
            else if (Water >= CanHolds)
            {
                GUI.enabled = false;
                Ranch.RanchHud.Button(Slot(0), $"Watering can full\n({Water}/{CanHolds})", button);
                GUI.enabled = true;
            }
            else if (Ranch.RanchHud.Button(Slot(0), $"Fill watering can\n({Water}/{CanHolds})", button)) FillCan(nearWater);
        }

        /// <summary>Every garden crop Frank buys.</summary>
        static IEnumerable<Goods.Item> Harvested()
        {
            foreach (var it in Goods.All) if ((it.grown || it.id == "lettuce") && Goods.Buys("Frank", it)) yield return it;
        }

        void SellHarvest()
        {
            int n = 0, coins = 0;
            foreach (var it in Harvested())
            {
                int c = RanchWallet.Count(it.id);
                if (c < 1) continue;
                RanchWallet.Add(it.id, -c);
                n += c; coins += c * it.sell;
            }
            harvestWorth = 0;
            if (n > 0) Say("Frank buys your whole harvest.  " + RanchWallet.Earn(coins, 0));      // coins only; XP is progress (B423)
        }

        // ------------------------------------------------------------------ screen

        static float H => Mathf.Max(44f, Ranch.RanchHud.ButtonBase * 0.12f);
        static Rect Slot(int col) => Ranch.RanchHud.Side(new Rect(H * 0.5f + col * H * 2.9f, GameScreen.height * 0.42f + H * 2.5f, H * 2.7f, H));

        bool Over(Vector2 gui)
        {
            if (picking != null) return true;
            if (near == null && nearWater == Source.None && harvestWorth <= 0) return false;
            return Slot(0).Contains(gui) || (near != null && (Slot(1).Contains(gui) || Slot(2).Contains(gui)));
        }

        void OnGUI()
        {
            if (RanchMap.IsOpen || HorseDealer.IsOpen || Backpack.IsOpen) { picking = null; return; }
            if (button == null)
            {
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
                title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
                note = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
            }
            int u = Mathf.Max(12, Ranch.RanchHud.FontBase / 34);
            button.fontSize = Mathf.RoundToInt(u * 0.9f);
            note.fontSize = u;
            if (picking != null) { Pick(picking, u); return; }
            if (player != null && !player.Riding)
            {
                if (near != null) BedButtons(near);
                else if (nearWater != Source.None) WaterButton();
                else if (harvestWorth > 0 && !Store.IsOpen && Ranch.RanchHud.Button(Slot(0), $"Sell harvest\n+{harvestWorth} coins", button)) SellHarvest();
            }
            if (Time.time < saidUntil && said.Length > 0)
            {
                var r = new Rect(GameScreen.width * 0.2f, GameScreen.height * 0.22f, GameScreen.width * 0.6f, u * 2.6f);
                GUI.color = Color.white;
                Ranch.RanchHud.Notice(r, said, note);
            }
        }

        void BedButtons(Bed b)
        {
            var p = b.plant;
            if (p == null)
            {
                var have = Sowable();
                bool canRake = RanchWallet.Count(Rake) > 0 && !b.raked;
                if (have.Count == 0)
                {
                    GUI.enabled = false; Ranch.RanchHud.Button(Slot(0), "Empty bed\nFrank has seeds", button); GUI.enabled = true;
                    if (canRake && Ranch.RanchHud.Button(Slot(1), "Rake bed\n(+1 crop)", button)) RakeBed(b);
                    return;
                }
                int col = 0;
                if (canRake && Ranch.RanchHud.Button(Slot(col++), "Rake bed\n(+1 crop)", button)) { RakeBed(b); return; }
                if (Ranch.RanchHud.Button(Slot(col), have.Count == 1 ? "Plant bed\n" + have[0].p.title : $"Plant bed\n({have.Count} kinds)", button))
                {
                    if (have.Count == 1) Plant(b, have[0].p, have[0].starter);
                    else { picking = b; page = 0; }
                }
                return;
            }
            string name = p.title.ToLowerInvariant();
            if (b.Ready) { if (Ranch.RanchHud.Button(Slot(0), "Harvest " + name, button)) Harvest(b); return; }
            ExtraButtons(b);
            int left = p.days - b.stage;
            string grow = $"{p.title}: {left} more day{(left == 1 ? "" : "s")}";
            if (b.wet == Day)
            {
                GUI.enabled = false;
                Ranch.RanchHud.Button(Slot(0), grow + "\nwatered today", button);
                GUI.enabled = true;
            }
            else if (RanchWallet.Count(Can) < 1)
            {
                if (Ranch.RanchHud.Button(Slot(0), "Take the\nwatering can", button)) TakeCan();
            }
            else if (Water < 1)
            {
                // The pump stands beside the beds: an empty can is filled right from here.
                if (Ranch.RanchHud.Button(Slot(0), $"Fill watering can\n(0/{CanHolds})", button)) FillCan(Source.GardenPump);
            }
            else if (Ranch.RanchHud.Button(Slot(0), $"Water {name}\n(can {Water}/{CanHolds})", button)) WaterBed(b);
        }

        /// <summary>The seeds and starter plants in the bag, in the order Frank sells them.</summary>
        static List<(Plants.Plant p, bool starter)> Sowable()
        {
            var l = new List<(Plants.Plant, bool)>();
            foreach (var p in Plants.All)
            {
                if (RanchWallet.Count(p.SeedId) > 0) l.Add((p, false));
                if (p.starter > 0 && RanchWallet.Count(p.StarterId) > 0) l.Add((p, true));
            }
            return l;
        }

        /// <summary>The page of picture cards, one for each kind of seed or starter plant in the bag (B1508).</summary>
        void Pick(Bed b, int u)
        {
            GUI.depth = -12;
            Rect r = Ranch.RanchHud.Centered(Mathf.Min(Ranch.RanchHud.PanelWidth(0.8f), GameScreen.height * 1.45f), GameScreen.height * 0.84f);
            GUI.color = new Color(0f, 0f, 0f, 0.84f);
            Ranch.RanchHud.Shape(r, Texture2D.whiteTexture);
            GUI.color = Color.white;
            float pad = u * 0.9f;
            title.fontSize = Mathf.RoundToInt(u * 1.25f);
            Ranch.RanchHud.Label(new Rect(r.x, r.y + pad, r.width, u * 1.8f), "What will you plant in this bed?", title);
            var have = Sowable();
            Cards.Layout(false, out int cols, out int rows);
            int per = cols * rows;
            var area = new Rect(r.x + pad, r.y + pad + u * 2.2f, r.width - pad * 2f, r.height - pad - u * 7.9f);
            Cards.Pager(new Rect(area.x, area.yMax + u * 0.3f, area.width, u * 2f), ref page, have.Count, per, u);
            for (int i = page * per; i < have.Count && i < (page + 1) * per; i++)
            {
                var (p, starter) = have[i];
                string id = starter ? p.StarterId : p.SeedId;
                int days = p.days - (starter ? p.StarterDays : p.start), n = RanchWallet.Count(id);
                if (Cards.Draw(Cards.Cell(area, i - page * per, cols, rows), Ribbons.Icon(id), starter ? p.Single + " starters" : p.Packet,
                        $"{days} day{(days == 1 ? "" : "s")}, gives {b.Yield(p.yield)}\nYou have {n}", "Plant", true, u)) { Plant(b, p, starter); picking = null; break; }
            }
            if (Ranch.RanchHud.Button(new Rect(r.x + r.width * 0.35f, r.yMax - u * 2.9f, r.width * 0.3f, u * 2.3f), "Close", button)) picking = null;
        }

        /// <summary>CI stills of the seed page: opens it for the first bed, or closes it.</summary>
        public void ForStill(bool on) { picking = on ? new Bed { index = 0 } : null; page = 0; }
    }
}
