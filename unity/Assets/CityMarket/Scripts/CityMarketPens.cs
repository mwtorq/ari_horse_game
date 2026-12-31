using System.Collections.Generic;
using Backlog;
using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace CityMarket
{
    /// <summary>
    /// The horses for sale at the City Horse Market stand where you can see them (backlog B1080; user, Dec 24, 2026:
    /// "city horse market needs to be MUCH bigger and more substantial"): in the stalls of its two barns, out in the
    /// paddocks, in the sale ring, the try-out arena and the round pen. The market grounds model (LM_HorseMarket,
    /// Tools/world/build_horse_market.py) marks those places with empties named SaleSlot&lt;i&gt;_&lt;yaw&gt; (yaw = the way the
    /// horse faces, degrees, in the model's own space). The horses are the City Horse Market's stock
    /// (HorseDealer.StockOf(Market.HorseMarket.City)), made as still copies of herd horses with Economy.RosaPen.MakeDisplay
    /// only while you are near, so the 3 GB iPad pays for them only there. A card over each horse close by gives its
    /// breed, coat, price and stats; you buy beside a horse with "Buy a horse" (B1953), or at the dealer's store inside the gate. Bought horses
    /// leave their place; the stock changes every three game days like the other sellers'.
    /// Adds itself to the player when the ranch scene loads; needs no scene-build step.
    /// </summary>
    public class CityMarketPens : MonoBehaviour
    {
        public const string Model = "LM_HorseMarket";
        const float ShowFrom = 170f, HideFrom = 240f, CardsFrom = 18f;

        Transform root;
        readonly List<Transform> spots = new List<Transform>();
        readonly List<(GameObject go, HorseDealer.Offer offer, Animator anim, float grazeAt)> shown = new List<(GameObject, HorseDealer.Offer, Animator, float)>();
        // B1946: the horses still to be made, one a frame (making all sixteen in one frame held the game for seconds)
        readonly Queue<(HorseDealer.Offer offer, int place)> toMake = new Queue<(HorseDealer.Offer, int)>();
        string signature = "";
        float checkAt, findAt;
        GUIStyle card;

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            SceneManager.sceneLoaded -= OnSceneLoaded;
            SceneManager.sceneLoaded += OnSceneLoaded;
        }

        static void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        {
            var p = FindFirstObjectByType<RanchPlayer>();
            if (p == null || p.GetComponent<CityMarketPens>() != null) return;
            p.gameObject.AddComponent<CityMarketPens>();
        }

        /// <summary>The sale spots of a market model instance, made once: a child per SaleSlot empty, upright, turned
        /// the way its name says. Also used by the editor stills.</summary>
        public static List<Transform> Spots(Transform model)
        {
            var list = new List<Transform>();
            if (model == null) return list;
            var holder = model.Find("SaleSpots");
            if (holder == null)
            {
                holder = new GameObject("SaleSpots").transform;
                holder.SetParent(model, false);
                var slots = new List<Transform>();
                foreach (var t in model.GetComponentsInChildren<Transform>(true))
                    if (t.name.StartsWith("SaleSlot")) slots.Add(t);
                slots.Sort((a, b) => Index(a.name).CompareTo(Index(b.name)));
                foreach (var s in slots)
                {
                    float yaw = 0f;
                    int u = s.name.IndexOf('_');
                    if (u > 0) float.TryParse(s.name.Substring(u + 1), System.Globalization.NumberStyles.Float, System.Globalization.CultureInfo.InvariantCulture, out yaw);
                    var spot = new GameObject("SaleSpot" + Index(s.name) + (DaySlot(s.name) ? "d" : "")).transform;
                    spot.SetParent(holder, false);
                    spot.position = s.position;
                    // upright whatever the importer did to the empty: the model's own heading plus the slot's yaw
                    float heading = model.eulerAngles.y;
                    spot.rotation = Quaternion.Euler(0f, heading + yaw, 0f);
                    // a little give, so a row of stalls does not look stamped out
                    spot.Rotate(0f, ((Index(s.name) * 37) % 11 - 5) * 1.2f, 0f);
                }
            }
            foreach (Transform t in holder) list.Add(t);
            return list;
        }

        /// <summary>A spot for a horse being handled (ring, arena, round pen, wash rack, hitching rail): its name has a "d"
        /// after the number (build_horse_market.py slot(day=True)).</summary>
        static bool DaySlot(string name)
        {
            int j = name.StartsWith("SaleSpot") ? "SaleSpot".Length : "SaleSlot".Length;
            while (j < name.Length && char.IsDigit(name[j])) j++;
            return j < name.Length && name[j] == 'd';
        }

        // User, Dec 31, 2026: "The horse should leave the sale arena at 8pm too". When the market shuts (8 PM to 8 AM,
        // Economy.ShopHours), the horses being shown in the ring, tried in the arena or round pen, washed or tied at
        // the rails are put away; the ones in the stalls and paddocks stay for the night.
        void AfterHours()
        {
            bool open = Economy.ShopHours.IsOpen(Market.HorseMarket.CityShop);
            foreach (var s in shown)
            {
                if (s.go == null) continue;
                int.TryParse(s.go.name.Substring("ForSale".Length), out int p);
                bool day = p >= 0 && p < spots.Count && spots[p] != null && DaySlot(spots[p].name);
                bool want = open || !day;
                if (s.go.activeSelf != want) s.go.SetActive(want);
            }
        }

        static int Index(string name)
        {
            int i = "SaleSlot".Length, j = i;
            if (name.StartsWith("SaleSpot")) i = j = "SaleSpot".Length;
            while (j < name.Length && char.IsDigit(name[j])) j++;
            return j > i && int.TryParse(name.Substring(i, j - i), out int n) ? n : 999;
        }

        /// <summary>The market model in the scene: the topmost object of that name (the world places it inside a holder
        /// of the same name).</summary>
        public static Transform FindModel()
        {
            var go = GameObject.Find(Model);
            if (go == null) return null;
            var t = go.transform;
            foreach (Transform c in t) if (c.name == Model) return c;      // the model instance under its holder
            return t;
        }

        /// <summary>The offers that stand on show: the City Horse Market's unsold horses.</summary>
        public static List<HorseDealer.Offer> OnShow(HorseDealer dealer)
        {
            var list = new List<HorseDealer.Offer>();
            if (dealer == null) return list;
            foreach (var o in dealer.StockOf(Market.HorseMarket.City)) if (!dealer.IsSold(o)) list.Add(o);
            return list;
        }

        /// <summary>Editor stills (World.WorldBuilder): a horse of a different breed at every sale spot, as copies of the
        /// herd horses, without the dealer (it does not run in edit mode). The caller destroys what it returns.</summary>
        public static List<GameObject> StillShow()
        {
            var made = new List<GameObject>();
            var model = FindModel();
            if (model == null) { Debug.LogWarning("[CityMarket] no " + Model + " in the scene; no horses on show in the stills"); return made; }
            var spots = Spots(model);
            var breeds = new List<Breeds.BreedCatalog.Breed>();
            foreach (var b in Breeds.BreedCatalog.All) if (b != null && HorseDealer.Template(b.name) != null) breeds.Add(b);
            for (int i = 0; i < spots.Count && breeds.Count > 0; i++)
            {
                var b = breeds[(i * 5) % breeds.Count];
                int coats = b.coats != null ? b.coats.Length : 0;
                var go = Economy.RosaPen.MakeDisplay(HorseDealer.Template(b.name), coats > 0 ? i % coats : 0, spots[i], "ForSaleStill" + i);
                if (go != null) made.Add(go);
            }
            Debug.Log("[CityMarket] still horses on show: " + made.Count + " of " + spots.Count + " spots");
            var holder = model.Find("SaleSpots");
            if (holder != null) made.Add(holder.gameObject);        // so the saved scene keeps none of it
            return made;
        }

        void Update()
        {
            if (root == null)
            {
                if (Time.time < findAt) return;
                findAt = Time.time + 10f;
                Clear();
                root = FindModel();
                spots.Clear();
                if (root == null) return;
                spots.AddRange(Spots(root));
            }
            Graze();
            MakeOne();
            if (Time.time < checkAt) return;
            checkAt = Time.time + 1.5f;
            AfterHours();
            float d = Vector3.Distance(transform.position, root.position);
            if (d > HideFrom) { Clear(); return; }
            if (d > ShowFrom && shown.Count == 0 && toMake.Count == 0) return;
            var dealer = HorseDealer.Instance;
            if (dealer == null || spots.Count == 0) return;
            var want = OnShow(dealer);
            string sig = "";
            foreach (var o in want) sig += o.key + ";";
            // B1946 (user, Dec 29, 2026: "Slow/choppy walking once there", "Game froze up"): this used to compare the
            // number of horses standing with the number wanted too. A breed with no wild horse left to copy (you tamed
            // it) made one fewer, so every 1.5 s all the horses were thrown away and made again, for as long as you
            // stayed. The stock's signature alone says whether anything changed.
            if (sig == signature) return;
            Clear();
            signature = sig;
            for (int i = 0; i < want.Count && i < spots.Count; i++) toMake.Enqueue((want[i], Place(i, spots.Count)));
        }

        void MakeOne()
        {
            if (toMake.Count == 0) return;
            var next = toMake.Dequeue();
            if (next.place < 0 || next.place >= spots.Count || spots[next.place] == null) return;
            var src = HorseDealer.Template(next.offer.breed);
            if (src == null) return;
            var go = Economy.RosaPen.MakeDisplay(src, next.offer.coat, spots[next.place], "ForSale" + next.place);
            if (go == null) return;
            Solid(go);
            if (DaySlot(spots[next.place].name) && !Economy.ShopHours.IsOpen(Market.HorseMarket.CityShop)) go.SetActive(false);
            var anim = go.GetComponentInChildren<Animator>();
            if (anim != null) anim.speed = Random.Range(0.85f, 1.1f);
            shown.Add((go, next.offer, anim, Time.time + Random.Range(2f, 12f)));
        }

        /// <summary>B1947 (user, Dec 29, 2026: "Attached was me walking through a horse"): a horse on show is solid.
        /// MakeDisplay takes every collider off its still copy, so it gets one body-long capsule back.</summary>
        static void Solid(GameObject go)
        {
            var cap = go.AddComponent<CapsuleCollider>();
            cap.direction = 2;                                               // along the back
            cap.radius = 0.42f;
            cap.height = 2.2f;
            cap.center = new Vector3(0f, 1.05f, 0.05f);
        }

        /// <summary>Spreads the stock over the grounds: the ring, the arena and a paddock first, then the stalls.</summary>
        static int Place(int i, int n)
        {
            int step = 7;
            while (n > 1 && Gcd(step, n) != 1) step++;
            return (i * step) % n;
        }

        static int Gcd(int a, int b) => b == 0 ? a : Gcd(b, a % b);

        // Each horse now and then drops its head to graze, then stands again.
        void Graze()
        {
            for (int i = 0; i < shown.Count; i++)
            {
                var s = shown[i];
                if (s.anim == null || !s.anim.isActiveAndEnabled || Time.time < s.grazeAt) continue;
                bool g = !s.anim.GetBool("Graze");
                s.anim.SetBool("Graze", g);
                s.grazeAt = Time.time + (g ? Random.Range(6f, 14f) : Random.Range(8f, 20f));
                shown[i] = s;
            }
        }

        void Clear()
        {
            foreach (var s in shown) if (s.go != null) Destroy(s.go);
            shown.Clear();
            toMake.Clear();
            signature = "";
        }

        void OnDestroy() { RanchPlayer.ExtraOver -= OverBuy; Clear(); }

        void OnGUI()
        {
            if (root == null || shown.Count == 0 || RanchMap.IsOpen || Economy.Backpack.IsOpen || HorseDealer.IsOpen) { buyShown = false; return; }
            // User, Dec 31, 2026: "When does horse market/sales close?  People left but horse still there after 8pm".
            // The market sells from 8 AM to 8 PM (Economy.ShopHours); after hours the horses stay in their pens and
            // stalls overnight, but no price card or Buy button shows until the staff are back.
            if (!Economy.ShopHours.IsOpen(Market.HorseMarket.CityShop)) { buyShown = false; return; }
            var cam = Camera.main;
            if (cam == null) return;
            if (card == null) card = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
            int u = Mathf.Max(11, RanchHud.FontBase / 40);
            card.fontSize = u;
            // B1953 (user, Dec 30, 2026: "Says all horses are supposed to be bought at market office. This is the office.
            // How?"): you buy right beside the horse you are looking at. The cards no longer send you to an office.
            var rider = player != null ? player : (player = GetComponent<RanchPlayer>());
            bool onFoot = rider == null || !rider.Riding;
            bool atHorse = false;
            foreach (var s in shown)
            {
                if (s.go == null) continue;
                Vector3 top = s.go.transform.position + Vector3.up * 2.35f;
                if ((top - transform.position).sqrMagnitude > CardsFrom * CardsFrom) continue;
                Vector3 sp = cam.WorldToScreenPoint(top);
                if (sp.z <= 0f) continue;
                if (!Ranch.RanchSight.Seen(cam, s.go.transform.position)) continue;      // not through a wall (B1945)
                var o = s.offer;
                string text = $"{Cap(o.breed)} {o.coatName} {o.kind}".Replace("  ", " ") + $"\n{o.price} coins" + (o.rare ? " (rare)" : "")
                              + "\n" + HorseDealer.StatsLine(o) + (onFoot ? "" : "\nGet off to buy");
                if (onFoot && (s.go.transform.position - transform.position).sqrMagnitude < BuyFrom * BuyFrom) atHorse = true;
                float w = u * 15f, hgt = u * 5.2f;
                var r = new Rect(sp.x - w / 2f, GameScreen.height - sp.y - hgt, w, hgt);
                GUI.color = new Color(0f, 0f, 0f, 0.5f);
                Ranch.RanchHud.Shape(r, Texture2D.whiteTexture);
                GUI.color = Color.white;
                RanchHud.Label(r, text, card);
            }
            buyShown = atHorse;
            if (!atHorse) return;
            if (buy == null) buy = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = false };
            buy.fontSize = Mathf.Max(14, RanchHud.FontBase / 28);
            if (RanchHud.Button(BuyRect(), "Buy a horse", buy) && HorseDealer.Instance != null
                && !Economy.ShopHours.Shut(Market.HorseMarket.CityShop))
                HorseDealer.Instance.OpenSeller(Market.HorseMarket.City);
        }

        const float BuyFrom = 7f;
        RanchPlayer player;
        GUIStyle buy;
        bool buyShown;

        /// <summary>Left edge, where a homestead's "Horses for sale" button sits (Market.MarketSpots).</summary>
        static Rect BuyRect()
        {
            float h = Mathf.Max(44f, RanchHud.ButtonBase * 0.1f);
            float w = Mathf.Min(h * 5.2f, GameScreen.width * 0.6f);
            return Ranch.RanchHud.Side(new Rect(GameScreen.safeArea.x + h * 0.4f, GameScreen.height * 0.44f + h * 1.2f, w, h));
        }

        bool OverBuy(Vector2 gui) => buyShown && BuyRect().Contains(gui);
        void Awake() { RanchPlayer.ExtraOver += OverBuy; }

        static string Cap(string s) => string.IsNullOrEmpty(s) ? s : char.ToUpperInvariant(s[0]) + s.Substring(1);
    }
}
