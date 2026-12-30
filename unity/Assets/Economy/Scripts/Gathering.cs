using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Economy
{
    /// <summary>
    /// Gathering (backlog B80, web version's resource nodes): firewood, wild herbs and mushrooms in the forests,
    /// seashells on the beach, crystals in the cave and the gem mine. On foot beside one, a button picks it up into
    /// the backpack (+1 XP). A picked spot grows back two game days later; the day is saved per profile.
    /// Later additions (B421, B422): wildflowers and field stones in the meadows and along the roads; a soft sparkle
    /// over every spot within 24 m so they are easy to find; crystals need a pickaxe from Mark's, a hatchet doubles
    /// the firewood, and some spots hold a rare gem (the gem mine's rocks, cave crystals, a pearl in a shell).
    /// On the sea bed, for divers with the scuba set (B1524): seaweed, sand dollars, sea glass, old gold coins and red
    /// coral, and the sea's own gems: pearls, black pearls, aquamarine and sea opal (Economy/Editor/DiveBuild.cs).
    /// In Copper Pond's shallows and along its banks (B1691): copper nuggets, at random places that change each game day.
    /// In the Old Quarry (B1682): granite, limestone, slate and flint.
    /// In the Sunken Ship by the sea city (B1536): chests and loose coins and gems that pay straight into the purse, the
    /// captain's chest that needs the key from the bow, and salvage (boards, brass, china, silk).
    /// At Ridge Vineyard (B1685): bunches of grapes along the rows, ripe in summer and fall; a picked vine bears again a
    /// game week later (Economy/Editor/VineyardBuild.cs).
    /// </summary>
    public class Gathering : MonoBehaviour
    {
        public const int RegrowDays = 2;
        const float Reach = 2.4f;

        RanchPlayer player;
        readonly List<GatherSpot> spots = new List<GatherSpot>();
        GatherSpot near;
        float nearAt, findAt;
        int seenDay = -1;
        string said = "";
        float saidUntil, saidFrom;
        GUIStyle button, note;

        static int Day => RanchClock.Instance != null ? RanchClock.Instance.day : Mathf.Max(1, RanchStore.GetInt("ranch_clock_day", 1));

        void Awake()
        {
            instance = this;
            player = GetComponent<RanchPlayer>();
            RanchPlayer.ExtraOver += Over;
        }

        void OnDestroy() { RanchPlayer.ExtraOver -= Over; }

        void Start() { Find(); }

        void Find()
        {
            spots.Clear();
            spots.AddRange(FindObjectsByType<GatherSpot>(FindObjectsInactive.Include, FindObjectsSortMode.None));
            Refresh();
            Debug.Log("[Economy] gather spots: " + spots.Count);
        }

        /// <summary>Shows every spot that has grown back, hides the ones picked less than two days ago.</summary>
        void Refresh()
        {
            seenDay = Day;
            taken.Clear();
            foreach (var s in spots)
                if (s != null && s.bed != null && Settled(s, RanchStore.GetInt(s.Key, 0), out int at)) taken.Add((s.bed, at));
            foreach (var s in spots)
            {
                if (s == null) continue;
                int picked = RanchStore.GetInt(s.Key, 0);
                if (s.roams > 0 && !OutToday(s)) { s.Show(false); continue; }
                bool grown = s.once ? RanchWallet.Count(s.item) == 0 : s.RipeIn(Rider.Seasons.Of(Day)) && (picked == 0 || Day >= picked + (s.regrow > 0 ? s.regrow : RegrowDays));
                if (grown && s.bed != null) Settle(s, picked);
                s.Show(grown);
            }
        }

        readonly HashSet<(GatherBed, int)> taken = new HashSet<(GatherBed, int)>();

        /// <summary>True when this spot already has its place for this growth, so coming back does not move it.</summary>
        static bool Settled(GatherSpot s, int picked, out int at)
        {
            at = RanchStore.GetInt(s.PlaceKey, -1);
            return at >= 0 && at < s.bed.places.Length && RanchStore.GetInt(s.PlacedForKey, -1) == picked;
        }

        /// <summary>Puts a crystal, vein or stone at a random free place of its bed each time it grows (B1890). The place is
        /// kept in the save until it is picked; a new game deals new ones.</summary>
        void Settle(GatherSpot s, int picked)
        {
            if (s.bed.places.Length == 0) return;
            if (!Settled(s, picked, out int at))
            {
                at = -1;
                int seen = 0;
                for (int i = 0; i < s.bed.places.Length; i++)
                {
                    if (taken.Contains((s.bed, i)) || (s.bed.places[i] - transform.position).sqrMagnitude < 9f) continue;
                    if (Random.Range(0, ++seen) == 0) at = i;
                }
                if (at < 0) return;
                taken.Add((s.bed, at));
                RanchStore.SetInt(s.PlaceKey, at);
                RanchStore.SetInt(s.PlacedForKey, picked);
            }
            s.transform.SetPositionAndRotation(s.bed.places[at], Quaternion.Euler(0f, (s.id * 73 + at * 137) % 360, 0f) * Upright(s));
        }

        // A vein is a piece of the cave's model and carries the model's own turn; keep it and only spin about the vertical.
        readonly Dictionary<GatherSpot, Quaternion> built = new Dictionary<GatherSpot, Quaternion>();
        Quaternion Upright(GatherSpot s)
        {
            if (!built.TryGetValue(s, out var q)) built[s] = q = s.transform.rotation;
            return q;
        }

        /// <summary>True when a spot that moves about (GatherSpot.roams) is one of today's: every spot of its kind draws a
        /// number from the day, and the lowest few are out. The same day always gives the same places, so leaving and
        /// coming back does not deal new ones.</summary>
        bool OutToday(GatherSpot s)
        {
            int mine = Draw(s.id), lower = 0;
            foreach (var o in spots)
            {
                if (o == null || o == s || o.item != s.item || o.roams == 0) continue;
                int d = Draw(o.id);
                if (d < mine || (d == mine && o.id < s.id)) lower++;
            }
            return lower < s.roams;
        }

        static int Draw(int id)
        {
            unchecked
            {
                uint h = (uint)Day * 2654435761u ^ (uint)id * 2246822519u;
                h = (h ^ (h >> 15)) * 3266489917u;
                return (int)((h ^ (h >> 13)) >> 1);
            }
        }

        static string Label(GatherSpot s) =>
            s.needs != "" && RanchWallet.Count(s.needs) == 0 ? "Locked chest" : s.item == "captainchest" ? "Unlock the captain's chest" : s.item == "chest" ? "Take the treasure"
            : s.item == "coinpile" ? "Take the coins" : s.item == "gempile" ? "Take the gems" : s.item == "salvage" ? "Salvage the boards" : s.item == "brass" ? "Take the brass"
            : s.item == "china" ? "Take the china" : s.item == "silk" ? "Take the silk" : s.item == "shipkey" ? "Pick up the key" : s.item == "shiplog" ? "Take the ship's log" :
            s.item == "wood" ? "Gather firewood" : s.item == "herb" ? "Pick wild herbs" : s.item == "mushroom" ? "Pick mushrooms"
            : s.item == "shell" ? "Pick up seashell" : s.item == "crystal" ? (HasPick ? (s.mine ? "Mine the rock" : "Chip a crystal") : "Need a pickaxe")
            : s.item == "copper" ? "Pick up copper" : s.item == "granite" ? "Take granite" : s.item == "slate" ? "Take slate"
            : s.item == "limestone" ? "Take limestone" : s.item == "flint" ? "Pick up flint"
            : s.item == "stone" ? "Pick up stones" : s.item == "flower" ? "Pick wildflowers"
            : s.item == "grapes" ? "Pick grapes" : s.item == "seaweed" ? "Gather seaweed" : s.item == "sanddollar" ? "Pick up sand dollars" : s.item == "seaglass" ? "Pick up sea glass"
            : s.item == "oldcoin" ? "Take the gold coins" : s.item == "redcoral" ? "Take red coral" : s.item == "pearl" ? "Take the pearl"
            : s.item == "blackpearl" ? "Take the black pearl" : s.item == "aquamarine" ? "Take aquamarine" : s.item == "seaopal" ? "Take sea opal" : "Pick up";

        static bool HasPick => RanchWallet.Count("pickaxe") > 0 || RanchWallet.Count("gempick") > 0;

        static Gathering instance;

        /// <summary>Shows a line in the middle of the screen (Economy.Kit uses it for the daily-task gem).</summary>
        public static void Note(string line)
        {
            if (instance == null) return;
            instance.said = line;
            instance.saidFrom = 0f;
            instance.saidUntil = Time.time + 4f;
        }

        // The sparkle over spots close by, so they are easy to find (B421).
        const float GlintRange = 24f;
        readonly List<GatherSpot> close = new List<GatherSpot>();
        static Texture2D glint;
        static Texture2D Glint
        {
            get
            {
                if (glint != null) return glint;
                const int n = 64;
                glint = new Texture2D(n, n, TextureFormat.RGBA32, false) { wrapMode = TextureWrapMode.Clamp };
                var px = new Color32[n * n];
                for (int y = 0; y < n; y++)
                    for (int x = 0; x < n; x++)
                    {
                        float u = (x + 0.5f) / n * 2f - 1f, v = (y + 0.5f) / n * 2f - 1f;
                        float r = Mathf.Sqrt(u * u + v * v);
                        float star = Mathf.Max(Mathf.Clamp01(1f - Mathf.Abs(u) * 14f) * Mathf.Clamp01(1f - Mathf.Abs(v)),
                                               Mathf.Clamp01(1f - Mathf.Abs(v) * 14f) * Mathf.Clamp01(1f - Mathf.Abs(u)));
                        float a = Mathf.Clamp01(Mathf.Max(star, Mathf.Clamp01(1f - r * 2.2f)) * Mathf.Clamp01(1f - r));
                        px[y * n + x] = new Color32(255, 246, 214, (byte)(a * 255));
                    }
                glint.SetPixels32(px);
                glint.Apply();
                return glint;
            }
        }

        void Update()
        {
            if (Day != seenDay) Refresh();
            if (spots.Count == 0 && Time.time > findAt) { findAt = Time.time + 15f; Find(); }
            if (Time.time < nearAt) return;
            nearAt = Time.time + 0.25f;
            near = null;
            close.Clear();
            if (player == null || Backpack.IsOpen) return;
            float best = Reach * Reach;
            Vector3 me = transform.position;
            foreach (var s in spots)
            {
                if (s == null || !s.gameObject.activeInHierarchy) continue;
                Vector3 d = s.transform.position - me;
                if (d.sqrMagnitude < GlintRange * GlintRange) close.Add(s);
                if (player.Riding) continue;
                if (Mathf.Abs(d.y) > 2.5f) continue;
                d.y = 0f;
                float dd = d.sqrMagnitude;
                if (dd < best) { best = dd; near = s; }
            }
            // the pickaxe comes out in the rider's hand at a vein or crystal (B1455)
            if (swing == null) swing = Swinger();
            swing.Hold(near != null && near.item == "crystal" && HasPick);
        }

        PickSwing swing;

        PickSwing Swinger()
        {
            var sw = GetComponent<PickSwing>();
            return sw != null ? sw : gameObject.AddComponent<PickSwing>();
        }

        static float H => Mathf.Max(44f, Ranch.RanchHud.ButtonBase * 0.12f);

        // Left column, top slot (the town Shop button's place; there are no shops out where things grow).
        static Rect ButtonRect() => Ranch.RanchHud.Side(new Rect(H * 0.5f, GameScreen.height * 0.42f, H * 3.0f, H));

        bool Over(Vector2 gui) => near != null && ButtonRect().Contains(gui);

        void Pick(GatherSpot s)
        {
            if (swing != null && swing.Swinging) return;
            if (s.needs != "" && RanchWallet.Count(s.needs) == 0)
            {
                said = "It is locked. The captain hid the key in the bow.";
                saidUntil = Time.time + 4f;
                return;
            }
            string give = s.item == "salvage" ? "boards" : s.item;       // the ship's timber mends fences
            var it = Goods.Get(give);
            if (s.item == "crystal" && !HasPick)
            {
                said = "You need a pickaxe to mine. Mark's Equipment in Wild Oaks sells one for 60 coins.";
                saidUntil = Time.time + 4f;
                return;
            }
            int n = Mathf.Max(1, s.amount);
            if (s.item == "wood" && RanchWallet.Count("hatchet") > 0) n *= 2;
            if (it != null) RanchWallet.Add(give, n);                     // coins and gems go straight into the purse
            string xp = RanchWallet.Earn(s.coins, 1);
            bool gem = (s.mine && RanchWallet.Count("gempick") > 0) || Random.value < s.gemChance;
            if (gem) xp = (s.item == "shell" ? "A pearl inside! " : "A gem! ") + RanchWallet.EarnGems(1) + "  " + xp;
            if (s.seaGems > 0) xp = RanchWallet.EarnGems(s.seaGems) + "  " + xp;          // sea gems (B1524)
            RanchStore.SetInt(s.Key, Day);
            RanchStore.Flush();
            float tell = 0f;                                                 // the news waits for the last stroke (B1889)
            if (s.item == "crystal")
            {
                tell = PickSwing.SwingTime;
                // two strokes of the pickaxe, then the vein is worked out until it grows back (B1455)
                if (swing == null) swing = Swinger();
                swing.Swing(s.transform.position);
                StartCoroutine(HideAfter(s.gameObject, PickSwing.SwingTime));
            }
            else s.Show(false);
            near = null;
            said = s.item == "shiplog" ? it.about : it != null ? $"+{n} {Goods.Name(it, n)}  {xp}" : xp;
            saidFrom = Time.time + tell;
            saidUntil = saidFrom + (s.item == "shiplog" ? 9f : 3f);
            if (player != null) player.Did("gather");
        }

        System.Collections.IEnumerator HideAfter(GameObject go, float seconds)
        {
            yield return new WaitForSeconds(seconds);
            if (go != null) go.SetActive(false);
        }

        void DrawGlints(int u)
        {
            var cam = Camera.main;
            if (cam == null || close.Count == 0) return;
            float pulse = 0.55f + 0.45f * Mathf.Sin(Time.time * 3.1f);
            foreach (var s in close)
            {
                if (s == null || !s.gameObject.activeInHierarchy) continue;
                Vector3 at = s.transform.position + Vector3.up * s.glint;
                Vector3 sp = cam.WorldToScreenPoint(at);
                if (sp.z < 0.5f) continue;
                if (!Ranch.RanchSight.Seen(cam, s.transform.position, s.glint, 0.6f)) continue;      // not through a wall (B1945)
                float dist = sp.z, size = Mathf.Clamp(u * 3.2f / Mathf.Max(1f, dist * 0.25f), u * 0.9f, u * 2.6f);
                float fade = Mathf.Clamp01((GlintRange - dist) / 6f);
                GUI.color = new Color(1f, 1f, 1f, fade * (0.35f + 0.5f * pulse));
                float sz = size * (0.85f + 0.15f * pulse);
                Ranch.RanchHud.Shape(new Rect(sp.x - sz / 2f, GameScreen.height - sp.y - sz / 2f, sz, sz), Glint);
            }
            GUI.color = Color.white;
        }

        void OnGUI()
        {
            if (RanchMap.IsOpen || Backpack.IsOpen || Store.IsOpen) return;
            if (button == null)
            {
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
                note = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold };
            }
            int u = Mathf.Max(13, Ranch.RanchHud.FontBase / 30);
            button.fontSize = Mathf.RoundToInt(u * 1.05f);
            note.fontSize = Mathf.RoundToInt(u * 1.1f);
            DrawGlints(u);
            if (near != null && (swing == null || !swing.Swinging))
            {
                GUI.color = new Color(1f, 1f, 1f, 0.9f);
                if (Ranch.RanchHud.Button(ButtonRect(), Label(near), button)) Pick(near);
                GUI.color = Color.white;
            }
            if (Time.time < saidUntil && Time.time >= saidFrom)
            {
                var r = new Rect(0, GameScreen.height * 0.3f, GameScreen.width, u * 2f);
                GUI.color = Color.white;
                Ranch.RanchHud.Notice(r, said, note);
            }
        }
    }
}
