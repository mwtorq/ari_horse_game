using System.Collections.Generic;
using Breeds;
using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace Backlog
{
    /// <summary>
    /// Rosa's Horse Sales (design points 8 and 31, backlog B46 and B81): buy a horse in town and Rosa brings it
    /// to a free stall in your barn. Five horses are for sale, and the stock changes every three game days: one
    /// quiet beginner horse for 275 coins, and four horses of the breeds in Breeds/breeds.json at about their
    /// catalog price. The dearest breeds need a higher level.
    ///
    /// A bought horse is a copy of a herd horse of the same breed (it shares that horse's meshes, textures and
    /// animations, so it costs the 3 GB iPad almost no memory), with tack, its own coat and its own name.
    /// Bought horses are kept per profile and put back in their stalls at every start.
    /// Needs no scene-build step: it adds itself to the player when the ranch scene loads.
    /// </summary>
    public class HorseDealer : MonoBehaviour
    {
        public const string ShopName = "Horse Sales";
        public const int BeginnerPrice = 275, StockSize = 5, DaysPerStock = 3;
        const string CountKey = "dealer_bought", SeedKey = "dealer_seed", SoldKey = "dealer_sold_";
        static readonly string[] Beginners = { "Quarter Horse", "Mustang", "Appaloosa", "Morgan" };
        static readonly string[] Kinds = { "mare", "gelding", "gelding", "mare", "stallion" };

        public static HorseDealer Instance { get; private set; }
        public static bool IsOpen => Instance != null && Instance.open;

        public class Offer { public string breed, kind, about; public int coat, price, level; public bool beginner, paint; public string coatName; }

        public const int PaintPrice = 1200;

        /// <summary>The farm's Paint horse, for a profile made with the creator that does not own it yet.</summary>
        static RanchHorse UnownedPaint()
        {
            if (!Creator.CreatorLook.Done || RanchStore.GetInt(Creator.PlayerLook.OwnedKey, 0) == 1) return null;
            foreach (var h in FindObjectsByType<RanchHorse>(FindObjectsInactive.Include, FindObjectsSortMode.None))
                if (h != null && !h.wild && h.gameObject.name == Creator.PlayerLook.SecondHorse) return h;
            return null;
        }

        RanchPlayer player;
        bool open;
        int page;
        Vector3 openedAt;
        string said = "";
        float saidUntil;
        GUIStyle label, button, title;
        readonly List<Offer> stock = new List<Offer>();
        int stockPeriod = -1;
        static Transform ownedRoot;
        RanchStall free;
        float freeAt;

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            SceneManager.sceneLoaded -= OnSceneLoaded;
            SceneManager.sceneLoaded += OnSceneLoaded;
        }

        // sceneLoaded comes after every Awake in the scene and before any Start, so bought horses are in
        // place before RanchPlayer.Start and the stall gates gather the horses.
        static void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        {
            var p = FindFirstObjectByType<RanchPlayer>();
            if (p == null || p.GetComponent<HorseDealer>() != null) return;
            var d = p.gameObject.AddComponent<HorseDealer>();
            d.player = p;
            ownedRoot = null;
            try { d.SpawnBought(); }
            catch (System.Exception e) { Debug.LogError("[Dealer] could not bring back bought horses: " + e); }
        }

        void Awake()
        {
            Instance = this;
            RanchShop.OpenSpecial += OpenFor;
            RanchPlayer.ExtraOver += Over;
        }

        void OnDestroy()
        {
            if (Instance == this) Instance = null;
            RanchShop.OpenSpecial -= OpenFor;
            RanchPlayer.ExtraOver -= Over;
        }

        bool OpenFor(string shop)
        {
            if (shop == null || !shop.Contains(ShopName)) return false;
            open = true;
            openedAt = transform.position;
            said = "";
            if (player != null) player.Did("town");
            return true;
        }

        bool Over(Vector2 gui) => open;

        void Update()
        {
            if (!open) return;
            if (player != null && player.Riding) { open = false; return; }
            Vector3 d = transform.position - openedAt;
            d.y = 0f;
            if (d.magnitude > 9f) open = false;
        }

        // ------------------------------------------------------------------ stock

        static int Day => RanchClock.Instance != null ? RanchClock.Instance.day : Mathf.Max(1, RanchStore.GetInt("ranch_clock_day", 1));

        static int Seed
        {
            get
            {
                int s = RanchStore.GetInt(SeedKey, 0);
                if (s == 0) { s = Random.Range(1, 1 << 30); RanchStore.SetInt(SeedKey, s); }
                return s;
            }
        }

        /// <summary>Horses for sale now. Changes every three game days; a horse once bought stays sold.</summary>
        public List<Offer> Stock()
        {
            int period = (Day - 1) / DaysPerStock;
            if (period == stockPeriod && stock.Count > 0) return stock;
            stockPeriod = period;
            stock.Clear();
            var rng = new System.Random(Seed * 31 + period * 7919);
            var breeds = new List<BreedCatalog.Breed>();
            foreach (var b in BreedCatalog.All) if (b != null && Template(b.name) != null) breeds.Add(b);
            if (breeds.Count == 0) return stock;

            // One beginner horse: quiet, older and cheap.
            var easy = breeds.FindAll(b => System.Array.IndexOf(Beginners, b.name) >= 0);
            if (easy.Count == 0) easy = breeds;
            var first = easy[rng.Next(easy.Count)];
            stock.Add(Make(first, rng, true));
            if (UnownedPaint() != null)
                stock.Add(new Offer { breed = "Paint", kind = "horse", coatName = "", price = PaintPrice, level = 1, paint = true,
                    about = "Nana's own Paint horse, raised on this farm. Rosa kept it for you." });
            // Then four more, each a different breed where there are enough.
            var rest = new List<BreedCatalog.Breed>(breeds);
            rest.Remove(first);
            while (stock.Count < StockSize && breeds.Count > 0)
            {
                if (rest.Count == 0) rest.AddRange(breeds);
                var b = rest[rng.Next(rest.Count)];
                rest.Remove(b);
                stock.Add(Make(b, rng, false));
            }
            return stock;
        }

        static Offer Make(BreedCatalog.Breed b, System.Random rng, bool beginner)
        {
            int coats = b.coats != null ? b.coats.Length : 0;
            int coat = coats > 0 ? rng.Next(coats) : 0;
            string coatName = coats > 0 ? b.coats[coat].name.ToLowerInvariant() : "";
            string kind = beginner ? (rng.Next(2) == 0 ? "mare" : "gelding") : Kinds[rng.Next(Kinds.Length)];
            int price = beginner ? BeginnerPrice : Mathf.RoundToInt(Mathf.Max(400, b.price) * (0.9f + 0.2f * (float)rng.NextDouble()) / 25f) * 25;
            int level = beginner ? 1 : b.price >= 3000 ? 10 : b.price >= 2400 ? 6 : b.price >= 1600 ? 3 : 1;
            string about = beginner ? "Quiet and older; a safe first horse. " + (b.about ?? "") : b.about ?? "";
            return new Offer { breed = b.name, kind = kind, coat = coat, coatName = coatName, price = price, level = level, beginner = beginner, about = about };
        }

        /// <summary>True when this offer in the current stock has been bought (Economy.RosaPen takes it off show).</summary>
        public bool IsSold(Offer o) => RanchStore.GetInt(SoldTag(stockPeriod, o), 0) == 1;

        static string SoldTag(int period, Offer o) => SoldKey + period + "_" + o.breed.Replace(" ", "") + "_" + o.kind + "_" + o.price;

        /// <summary>A herd horse of this breed to copy, preferring a grown one. Null when none is in the scene.</summary>
        public static RanchHorse Template(string breed)
        {
            RanchHorse best = null;
            foreach (var hb in FindObjectsByType<HorseBreed>(FindObjectsInactive.Include, FindObjectsSortMode.InstanceID))
            {
                if (hb == null || hb.breed != breed) continue;
                var h = hb.GetComponent<RanchHorse>();
                if (h == null || !h.wild) continue;
                bool young = h.kind == "colt" || h.kind == "filly";
                if (best == null || (!young && (best.kind == "colt" || best.kind == "filly"))) best = h;
            }
            return best;
        }

        // ------------------------------------------------------------------ stalls

        /// <summary>The lowest-numbered stall no horse at the ranch has, or null when the barn is full.</summary>
        public static RanchStall FreeStall()
        {
            var taken = new HashSet<int>();
            foreach (var h in FindObjectsByType<RanchHorse>(FindObjectsSortMode.None))
                if (h != null && h.StallNumber > 0 && (!h.wild || (h.Tamed && h.AtRanch))) taken.Add(h.StallNumber);
            RanchStall best = null;
            foreach (var st in RanchStall.All())
                if (st != null && !taken.Contains(st.number) && (best == null || st.number < best.number)) best = st;
            return best;
        }

        // ------------------------------------------------------------------ buying

        string Buy(int slot, Offer o)
        {
            if (RanchWallet.Level < o.level) return $"Rosa: that one is for riders of level {o.level} and up.";
            var stall = FreeStall();
            if (stall == null) return "Rosa: your barn is full. Every stall has a horse.";
            if (o.paint) return BuyPaint(slot, o, stall);
            var src = Template(o.breed);
            if (src == null) return "Rosa: that horse isn't ready to go yet.";
            if (!RanchWallet.Spend(o.price)) return "Not enough coins.";

            int n = RanchStore.GetInt(CountKey, 0) + 1;
            string k = "dealer_" + n + "_";
            RanchStore.SetText(k + "breed", o.breed);
            RanchStore.SetInt(k + "coat", o.coat);
            RanchStore.SetText(k + "kind", o.kind);
            RanchStore.SetInt(CountKey, n);
            RanchStore.SetInt(SoldTag(stockPeriod, o), 1);
            var h = Spawn(n, src, o.coat, o.kind, stall);
            if (h == null) { RanchWallet.Earn(o.price, 0); RanchStore.SetInt(CountKey, n - 1); return "Rosa: something went wrong; your coins are back."; }
            h.TakeStall(stall);
            RanchStore.Flush();
            RanchHorse.Roster++;
            if (player != null) player.Did("buyhorse");
            string who = h.Needs != null ? h.Needs.displayName : "Your new horse";
            return $"{Cap(who)} is yours. Rosa is taking it to stall {stall.number} in your barn.";
        }

        string BuyPaint(int slot, Offer o, RanchStall stall)
        {
            var paint = UnownedPaint();
            if (paint == null) return "Rosa: the Paint is already yours.";
            if (!RanchWallet.Spend(o.price)) return "Not enough coins.";
            RanchStore.SetInt(Creator.PlayerLook.OwnedKey, 1);
            RanchStore.SetInt(SoldTag(stockPeriod, o), 1);
            if (Creator.PlayerLook.Instance != null) Creator.PlayerLook.Instance.ApplyOwnership();
            else paint.gameObject.SetActive(true);
            var cc = paint.GetComponent<CharacterController>();     // its Start may not have run yet
            if (cc != null) cc.enabled = false;
            paint.transform.SetPositionAndRotation(stall.transform.position + Vector3.up * 0.1f, stall.transform.rotation);
            if (cc != null) cc.enabled = true;
            paint.TakeStall(stall);
            RanchStore.Flush();
            RanchHorse.Roster++;
            string who = paint.Needs != null ? paint.Needs.displayName : "The Paint";
            return $"{Cap(who)} is yours again. Rosa is taking it to stall {stall.number} in your barn.";
        }

        static string Cap(string s) => string.IsNullOrEmpty(s) ? s : char.ToUpperInvariant(s[0]) + s.Substring(1);

        void SpawnBought()
        {
            int n = RanchStore.GetInt(CountKey, 0);
            int made = 0;
            for (int i = 1; i <= n; i++)
            {
                string k = "dealer_" + i + "_";
                string breed = RanchStore.GetText(k + "breed", "");
                var src = Template(breed);
                if (src == null) { Debug.LogWarning("[Dealer] no herd horse to copy for " + breed); continue; }
                int stallNo = RanchStore.GetInt("ranch_stall_Bought" + i, 0);
                var stall = stallNo > 0 ? RanchStall.Numbered(stallNo) : null;
                if (Spawn(i, src, RanchStore.GetInt(k + "coat", 0), RanchStore.GetText(k + "kind", "mare"), stall) != null) made++;
            }
            if (made > 0) { RanchHorse.Roster++; Debug.Log("[Dealer] bought horses back in the barn: " + made); }
        }

        /// <summary>Copies a herd horse into a tacked, owned horse named Bought&lt;n&gt; (the name keys its saved
        /// needs, talents, stall and the player's own name for it).</summary>
        static RanchHorse Spawn(int n, RanchHorse src, int coat, string kind, RanchStall stall)
        {
            if (ownedRoot == null) ownedRoot = new GameObject("BoughtHorses").transform;
            // Copied under an inactive holder so that Awake (which loads saved needs by name) runs only after
            // the copy has its own name.
            var hold = new GameObject("DealerHold");
            hold.SetActive(false);
            Vector3 at = stall != null ? stall.transform.position + Vector3.up * 0.1f : src.ranchHome + new Vector3(2f * n, 0.5f, 0f);
            Quaternion rot = stall != null ? stall.transform.rotation : Quaternion.identity;
            var go = Instantiate(src.gameObject, at, rot, hold.transform);
            go.name = "Bought" + n;
            go.SetActive(true);                           // still inactive in the hierarchy under the holder
            var h = go.GetComponent<RanchHorse>();
            h.wild = false;
            h.herd = null;
            h.kind = kind;
            h.home = at;
            h.enabled = true;
            if (h.coatNames != null && h.coatNames.Length > 0) h.coatIndex = Mathf.Clamp(coat, 0, h.coatNames.Length - 1);
            if (src.kind == "colt" || src.kind == "filly") go.transform.localScale = src.transform.localScale * (1f / 0.9f);
            foreach (var an in go.GetComponentsInChildren<Animator>(true)) an.enabled = true;
            foreach (var r in go.GetComponentsInChildren<Renderer>(true)) r.enabled = true;
            var needs = go.GetComponent<HorseNeeds>();
            if (needs != null)
            {
                string coatName = h.coatNames != null && h.coatIndex >= 0 && h.coatIndex < h.coatNames.Length ? h.coatNames[h.coatIndex] : "";
                needs.displayName = (coatName + " " + kind).Trim();
                needs.hunger = 0.9f;
                needs.thirst = 0.9f;
                needs.coat = 0.9f;
            }
            go.transform.SetParent(ownedRoot, true);      // active now: Awake runs with the right name
            Destroy(hold);
            h.SetTack(true);
            return h;
        }

        // ------------------------------------------------------------------ screen

        static Rect PanelRect()
        {
            float w = Mathf.Min(Ranch.RanchHud.PanelWidth(0.78f), Screen.height * 1.4f), h = Screen.height * 0.8f;
            return new Rect((Screen.width - w) / 2f, (Screen.height - h) / 2f, w, h);
        }

        void OnGUI()
        {
            if (!open || RanchMap.IsOpen) return;
            GUI.depth = -10;                              // above the town shop buttons
            if (label == null)
            {
                label = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleLeft, fontStyle = FontStyle.Bold, wordWrap = true };
                title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
            }
            int u = Mathf.Max(12, Ranch.RanchHud.FontBase / 34);
            label.fontSize = u; title.fontSize = Mathf.RoundToInt(u * 1.25f); button.fontSize = Mathf.RoundToInt(u * 1.05f);

            Rect p = PanelRect();
            GUI.color = new Color(0f, 0f, 0f, 0.8f);
            GUI.DrawTexture(p, Texture2D.whiteTexture);
            GUI.color = Color.white;
            float pad = u * 0.9f, y = p.y + pad;
            int left = DaysPerStock - (Day - 1) % DaysPerStock;
            Ranch.RanchHud.Label(new Rect(p.x, y, p.width, u * 1.8f), "Rosa's Horse Sales", title);
            y += u * 1.9f;
            if (Time.unscaledTime > freeAt) { freeAt = Time.unscaledTime + 0.5f; free = FreeStall(); }
            string sub = (free != null ? $"Free stall: {free.number}" : "Barn full") + $"     New horses in {left} day{(left == 1 ? "" : "s")}";
            label.alignment = TextAnchor.MiddleCenter;
            Ranch.RanchHud.Label(new Rect(p.x, y, p.width, u * 1.4f), sub, label);
            label.alignment = TextAnchor.MiddleLeft;
            y += u * 1.7f;

            // Only the horses a rider of your level may buy are shown (user, Dec 22, 2026; B468).
            var list = Stock().FindAll(o => RanchWallet.Level >= o.level);
            // Picture cards instead of rows of words (B424, B426): each horse with its picture, as it stands in
            // Rosa's barn.
            Economy.Cards.Layout(true, out int cols, out int rows);
            int per = cols * rows;
            var area = new Rect(p.x + pad, y, p.width - pad * 2f, p.yMax - y - u * 8.6f);
            Economy.Cards.Pager(new Rect(area.x, area.yMax + u * 0.3f, area.width, u * 2f), ref page, list.Count, per, u);
            for (int i = page * per; i < list.Count && i < (page + 1) * per; i++)
            {
                var o = list[i];
                bool sold = RanchStore.GetInt(SoldTag(stockPeriod, o), 0) == 1;
                string head = $"{Cap(o.breed)} {o.kind}".Replace("  ", " ");
                string about = o.coatName + (o.beginner ? ", for beginners" : "") + "\n" + (o.about.Length > 70 ? o.about.Substring(0, 67) + "..." : o.about);
                string btn = sold ? "Sold" : $"Buy  {o.price} coins";
                var src = o.paint ? UnownedPaint() : Template(o.breed);
                var pic = o.paint ? Economy.Portraits.For(src) : Economy.Portraits.For(o.breed, o.coat);
                if (Economy.Cards.Draw(Economy.Cards.Cell(area, i - page * per, cols, rows), pic, head, about, btn, !sold && RanchWallet.Coins >= o.price && free != null, u))
                {
                    said = Buy(i, o);
                    freeAt = 0f;
                    saidUntil = Time.time + 5f;
                }
            }
            if (Time.time < saidUntil) Ranch.RanchHud.Label(new Rect(p.x + pad, p.yMax - u * 5.8f, p.width - pad * 2f, u * 2.6f), said, title);
            if (Ranch.RanchHud.Button(new Rect(p.x + p.width * 0.35f, p.yMax - u * 3f, p.width * 0.3f, u * 2.4f), "Close", button)) open = false;
        }
    }
}
