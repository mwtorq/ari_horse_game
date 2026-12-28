using System.Collections.Generic;
using Creator;
using People;
using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace Rider
{
    /// <summary>
    /// Ray's Clothing (backlog B273, older asks B76 and B24): everyday clothes and show clothes to buy in town.
    /// "Shop" at Ray's opens two pages. Everyday clothes you Wear at once (they become your look, also in Menu >
    /// Change look). Show clothes you can Wear too, or pick "For shows": your show outfit, which you change
    /// into by yourself when a jumping round, race lap or barrel round starts, and out of when it ends.
    /// What you own and your show outfit are kept per profile. The looks are textures on the riders' own
    /// garments (Tools/people/make_wardrobe.py), so they need no new meshes. Puts itself on the player.
    /// Nora's Clothing in the city market (B432) opens the same pages with everything Ray sells, plus a few
    /// pieces sold only in the city.
    /// Every clothing shop also has a Pet bags page: saddlebags and backpacks for your pets (B1795, WardrobePets.cs).
    /// </summary>
    public partial class Wardrobe : MonoBehaviour
    {
        public const string ShopName = "Ray's Clothing", CityShopName = "Nora's Clothing";
        const string OwnedKey = "wardrobe_owned", ShowKey = "wardrobe_show_";

        public class Item { public string id, cat, name, icon; public int price; public bool show, city; public Color color = Color.gray; }

        public static readonly Item[] Items =
        {
            new Item { id = "greenFlannel", cat = "shirt", name = "Green flannel shirt", price = 40, icon = "shirt", color = new Color(0.16f, 0.34f, 0.2f) },
            new Item { id = "skyTee", cat = "shirt", name = "Sky blue tee", price = 25, icon = "tee", color = new Color(0.45f, 0.63f, 0.8f) },
            new Item { id = "roseTee", cat = "shirt", name = "Rose tee", price = 25, icon = "tee", color = new Color(0.82f, 0.52f, 0.58f) },
            new Item { id = "creamSweater", cat = "shirt", name = "Cream cable sweater", price = 45, icon = "sweater", color = new Color(0.86f, 0.81f, 0.7f) },
            new Item { id = "blackJeans", cat = "pants", name = "Black jeans", price = 35, icon = "pants", color = new Color(0.17f, 0.17f, 0.19f) },
            new Item { id = "navyShowCoat", cat = "shirt", name = "Navy show coat", price = 120, show = true, icon = "coat", color = new Color(0.09f, 0.12f, 0.24f) },
            new Item { id = "blackShowCoat", cat = "shirt", name = "Black dressage coat", price = 150, show = true, icon = "coat", color = new Color(0.07f, 0.07f, 0.075f) },
            new Item { id = "hunterShowCoat", cat = "shirt", name = "Hunter green show coat", price = 130, show = true, icon = "coat", color = new Color(0.1f, 0.2f, 0.13f) },
            new Item { id = "whiteShowShirt", cat = "shirt", name = "White show shirt", price = 60, show = true, icon = "shirt", color = new Color(0.9f, 0.9f, 0.88f) },
            new Item { id = "westernShowShirt", cat = "shirt", name = "Red Western show shirt", price = 90, show = true, icon = "shirt", color = new Color(0.6f, 0.1f, 0.12f) },
            new Item { id = "whiteBreeches", cat = "pants", name = "White breeches", price = 60, show = true, icon = "pants", color = new Color(0.9f, 0.89f, 0.85f) },
            new Item { id = "grayBreeches", cat = "pants", name = "Gray breeches", price = 55, show = true, icon = "pants", color = new Color(0.5f, 0.5f, 0.5f) },
            // Helmets and hats (B433): Ray's keeps the basics, Nora's has every color. Shapes in Headwear.cs.
            new Item { id = "noHat", cat = "hat", name = "No hat", price = 0, icon = "", color = new Color(0.8f, 0.8f, 0.8f) },
            new Item { id = "blackHelmet", cat = "hat", name = "Black riding helmet", price = 80, show = true, icon = "helmet", color = new Color(0.06f, 0.06f, 0.065f) },
            new Item { id = "tanWesternHat", cat = "hat", name = "Tan Western hat", price = 70, show = true, icon = "western", color = new Color(0.66f, 0.52f, 0.36f) },
            new Item { id = "navyHelmet", cat = "hat", name = "Navy riding helmet", price = 90, show = true, city = true, icon = "helmet", color = new Color(0.08f, 0.11f, 0.24f) },
            new Item { id = "brownHelmet", cat = "hat", name = "Brown riding helmet", price = 90, show = true, city = true, icon = "helmet", color = new Color(0.28f, 0.17f, 0.09f) },
            new Item { id = "grayHelmet", cat = "hat", name = "Gray riding helmet", price = 90, show = true, city = true, icon = "helmet", color = new Color(0.42f, 0.43f, 0.45f) },
            new Item { id = "burgundyHelmet", cat = "hat", name = "Burgundy riding helmet", price = 90, show = true, city = true, icon = "helmet", color = new Color(0.32f, 0.06f, 0.1f) },
            new Item { id = "hunterHelmet", cat = "hat", name = "Hunter green riding helmet", price = 90, show = true, city = true, icon = "helmet", color = new Color(0.08f, 0.2f, 0.12f) },
            new Item { id = "whiteHelmet", cat = "hat", name = "White riding helmet", price = 90, show = true, city = true, icon = "helmet", color = new Color(0.88f, 0.88f, 0.86f) },
            new Item { id = "blackWesternHat", cat = "hat", name = "Black Western hat", price = 85, show = true, city = true, icon = "western", color = new Color(0.07f, 0.07f, 0.07f) },
            new Item { id = "chocolateWesternHat", cat = "hat", name = "Chocolate Western hat", price = 85, show = true, city = true, icon = "western", color = new Color(0.26f, 0.16f, 0.09f) },
            new Item { id = "silverbellyHat", cat = "hat", name = "Silverbelly Western hat", price = 85, show = true, city = true, icon = "western", color = new Color(0.74f, 0.7f, 0.62f) },
            new Item { id = "whiteWesternHat", cat = "hat", name = "White Western hat", price = 85, show = true, city = true, icon = "western", color = new Color(0.9f, 0.89f, 0.85f) },
            new Item { id = "grayWesternHat", cat = "hat", name = "Gray Western hat", price = 85, show = true, city = true, icon = "western", color = new Color(0.4f, 0.4f, 0.41f) },
            new Item { id = "blackTallBoots", cat = "shoes", name = "Black tall boots", price = 70, show = true, icon = "boots", color = new Color(0.07f, 0.065f, 0.06f) },
        };

        static Item[] all;
        /// <summary>Ray's range, then the city range (WardrobeCity.cs, generated).</summary>
        public static Item[] All
        {
            get
            {
                if (all == null) { var l = new List<Item>(Items); l.AddRange(CityItems); all = l.ToArray(); }
                return all;
            }
        }

        public static Item Find(string id)
        {
            foreach (var it in All) if (it.id == id) return it;
            return null;
        }

        /// <summary>The creator's own picks are free; Ray's clothes are yours once bought.</summary>
        public static bool Owned(string id)
        {
            var found = Find(id);
            if (found == null || found.price == 0) return true;
            Mend();
            return ("," + RanchStore.GetText(OwnedKey, "") + ",").Contains("," + id + ",");
        }

        /// <summary>Once for each save: the list of bought clothes was cut off after 32 letters, so later ones were for sale
        /// again (B1766). What the rider wears or has picked for shows was bought, so it goes back on the list.</summary>
        static void Mend()
        {
            if (RanchStore.GetInt(OwnedKey + "_mended", 0) != 0) return;
            RanchStore.SetInt(OwnedKey + "_mended", 1);
            foreach (var it in All)
                if (it.price > 0 && (CreatorLook.Get(it.cat, "") == it.id || ShowPick(it.cat) == it.id)) Own(it.id);
        }

        static void Own(string id)
        {
            if (Owned(id)) return;
            string have = RanchStore.GetText(OwnedKey, "");
            RanchStore.SetText(OwnedKey, have.Length > 0 ? have + "," + id : id);
        }

        /// <summary>The options the creator lists for a category: its own, plus Ray's that you own.</summary>
        public static List<string> Choices(RiderAppearance app, string cat)
        {
            var list = new List<string>();
            foreach (var id in app.Choices(cat)) if (Owned(id)) list.Add(id);
            return list;
        }

        public static string Label(string id)
        {
            var it = Find(id);
            return it != null ? it.name : CreatorLook.Label(id);
        }

        public static string ShowPick(string cat) => RanchStore.GetText(ShowKey + cat, "");

        public static Wardrobe Instance { get; private set; }
        /// <summary>True while the wardrobe page is up (other screens hide their floating buttons then).</summary>
        public static bool IsOpen => Instance != null && Instance.open;

        /// <summary>The hat on the rider now: the show outfit's during a show, otherwise the look's.</summary>
        public static string HatNow()
        {
            if (Instance != null && Instance.inShowClothes)
            {
                string show = ShowPick("hat");
                if (show.Length > 0 && Owned(show)) return show;
            }
            string worn = CreatorLook.Get("hat", "");
            return worn.Length > 0 && Owned(worn) ? worn : "";
        }

        /// <summary>The band, harness and peak of a hat: dark, or a deep brown band on a pale Western hat.</summary>
        public static Color Trim(Item it)
        {
            if (it == null) return Color.black;
            if (it.icon == "helmet") return new Color(0.03f, 0.03f, 0.03f);
            float l = it.color.grayscale;
            return l > 0.3f ? new Color(0.17f, 0.1f, 0.06f) : new Color(0.02f, 0.02f, 0.02f);
        }

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            SceneManager.sceneLoaded -= OnSceneLoaded;
            SceneManager.sceneLoaded += OnSceneLoaded;
        }

        static void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        {
            var p = FindFirstObjectByType<RanchPlayer>();
            if (p == null || p.GetComponent<Wardrobe>() != null) return;
            p.gameObject.AddComponent<Wardrobe>();
            if (p.GetComponent<Headwear>() == null) p.gameObject.AddComponent<Headwear>();
        }

        RanchPlayer player;
        RanchShow show;
        RanchRace race;
        bool open, showPage, hatPage, petPage, inShowClothes, inCity;
        int page;
        readonly Dictionary<string, Texture2D> icons = new Dictionary<string, Texture2D>();
        Vector3 openedAt;
        string said = "";
        float saidUntil;
        GUIStyle label, button, title, small, cardName;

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

        void Start()
        {
            player = GetComponent<RanchPlayer>();
            show = GetComponent<RanchShow>();
            race = GetComponent<RanchRace>();
        }

        string only, shopTitle = ShopName;           // a mall shop sells one kind of clothes; null: all of them

        static string WestgateRange(string shop) => shop == "Westgate Boots" ? "shoes" : shop == "Westgate Shirts" ? "shirt"
            : shop == "Westgate Jeans" ? "pants" : shop == "Westgate Hats" ? "hat"
            : shop == "Hartwell Shoes" ? "shoes" : shop == "Hartwell Hats" ? "hat" : null;       // the department store (B1597)

        bool OpenFor(string shop)
        {
            if (shop == null) return false;
            bool ray = shop.Contains("Ray"), nora = shop.Contains("Nora");
            string one = WestgateRange(shop);                        // Westgate Mall's clothes shops (B1568)
            bool clothes = shop == "Hartwell Clothes";              // the department store's racks: the whole city range
            if (!ray && !nora && one == null && !clothes) return false;
            if ((one != null || clothes) && Economy.ShopHours.Shut(shop)) return true;
            only = one;
            shopTitle = one != null || clothes ? shop : nora ? CityShopName : ShopName;
            inCity = nora || one != null || clothes;
            showPage = one != null ? false : showPage;
            hatPage = one != null ? one == "hat" : hatPage;
            petPage = false;
            page = 0;
            open = true;
            openedAt = transform.position;
            said = "";
            if (player != null) player.Did("town");
            return true;
        }

        bool Over(Vector2 gui) => open;

        void Update()
        {
            if (open && (player == null || player.Riding || (transform.position - openedAt).sqrMagnitude > 12f * 12f)) open = false;
            // Into the show outfit when a show starts, back to your own look when it ends.
            bool showing = (show != null && show.Running) || (race != null && race.Running) || Backlog.DressageShow.Running || Ranch.CrossCountry.Running;
            if (showing != inShowClothes)
            {
                inShowClothes = showing;
                if (showing) WearShowOutfit();
                else if (PlayerLook.Instance != null) PlayerLook.Instance.ApplyRider();
            }
        }

        void WearShowOutfit()
        {
            var look = PlayerLook.Instance;
            var app = look != null ? look.Appearance : null;
            if (app == null) return;
            foreach (var cat in new[] { "shirt", "pants", "shoes" })
            {
                string id = ShowPick(cat);
                if (id.Length > 0 && Owned(id) && app.Choices(cat).Contains(id)) app.Set(cat, id);
            }
            // The show hat is put on by Headwear (HatNow).
        }

        void Wear(Item it)
        {
            CreatorLook.Set(it.cat, it.id == "noHat" ? "" : it.id);
            RanchStore.Flush();
            if (PlayerLook.Instance != null) PlayerLook.Instance.ApplyRider();
            Say(it.id == "noHat" ? "Hat off." : "You're wearing the " + it.name.ToLowerInvariant() + ".");
        }

        void ForShows(Item it)
        {
            RanchStore.SetText(ShowKey + it.cat, it.id);
            RanchStore.Flush();
            Say(it.name + " is part of your show outfit.");
        }

        void Buy(Item it)
        {
            if (!RanchWallet.Spend(it.price)) { Say("Not enough coins."); return; }
            Own(it.id);
            RanchStore.Flush();
            if (it.show && ShowPick(it.cat).Length == 0) ForShows(it);
            Say("Bought: " + it.name + ". " + (it.show ? "Wear it, or keep it for shows." : "Tap Wear to put it on."));
        }

        void Say(string s) { said = s; saidUntil = Time.time + 3.5f; }

        static Rect PanelRect()
        {
            float w = Mathf.Min(Ranch.RanchHud.PanelWidth(0.78f), GameScreen.height * 1.4f), h = GameScreen.height * 0.8f;
            return Ranch.RanchHud.Centered(w, h);
        }

        void OnGUI()
        {
            if (!open || RanchMap.IsOpen) return;
            if (label == null)
            {
                label = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleLeft, fontStyle = FontStyle.Bold, wordWrap = true };
                title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter };
                small = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter };
                cardName = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
                cardName.normal.textColor = Color.white;
            }
            int u = Mathf.Max(12, Ranch.RanchHud.FontBase / 34);      // the shared card unit (Economy.Cards)
            float bh0 = Ranch.RanchHud.ButtonFont * 2.2f;               // button heights follow the shared button font
            label.fontSize = u; title.fontSize = Mathf.RoundToInt(u * 1.2f); button.fontSize = u;
            small.fontSize = Mathf.RoundToInt(u * 0.85f); cardName.fontSize = Mathf.RoundToInt(u * 0.82f);
            GUI.depth = -20;

            Rect p = PanelRect();
            GUI.color = new Color(0f, 0f, 0f, 0.8f);
            Ranch.RanchHud.Shape(p, Texture2D.whiteTexture);
            GUI.color = Color.white;
            float pad = u * 0.8f, y = p.y + pad;
            Ranch.RanchHud.Label(new Rect(p.x, y, p.width, u * 1.8f), shopTitle + $"   (coins {RanchWallet.Coins})", title);
            y += u * 2.1f;
            // The ranges: everyday, show, hats and pet bags. A mall shop leaves out the clothes it doesn't sell.
            string now = petPage ? "Pet bags" : hatPage ? "Hats" : showPage ? "Show" : "Everyday";
            string[] tabs = only == null ? new[] { "Everyday", "Show", "Hats", "Pet bags" } : only == "hat" ? new[] { "Hats", "Pet bags" } : new[] { "Everyday", "Show", "Pet bags" };
            float tg = pad * 0.4f, tw = Mathf.Min(p.width * 0.25f, (p.width - pad * 2f - tg * (tabs.Length - 1)) / tabs.Length);
            float tx = p.center.x - (tw * tabs.Length + tg * (tabs.Length - 1)) * 0.5f;
            for (int i = 0; i < tabs.Length; i++)
            {
                GUI.color = tabs[i] == now ? Color.white : new Color(1f, 1f, 1f, 0.6f);
                if (!Ranch.RanchHud.Button(new Rect(tx + i * (tw + tg), y, tw, bh0), tabs[i], button)) continue;
                petPage = tabs[i] == "Pet bags"; hatPage = tabs[i] == "Hats"; showPage = tabs[i] == "Show";
                page = 0;
            }
            GUI.color = Color.white;
            y += bh0 + u * 0.4f;
            if (showPage && !petPage)
            {
                string outfit = "";
                foreach (var cat in new[] { "hat", "shirt", "pants", "shoes" })
                {
                    string id = ShowPick(cat);
                    if (id.Length > 0) outfit += (outfit.Length > 0 ? ", " : "") + Label(id);
                }
                Ranch.RanchHud.Label(new Rect(p.x + pad, y, p.width - pad * 2f, u * 1.5f), "Show outfit: " + (outfit.Length > 0 ? outfit : "none yet (you show in your everyday clothes)"), label);
                y += u * 1.7f;
            }

            // Ray sells the town range. Nora sells all of it and the city-only pieces; a city piece you already own
            // still shows at Ray's, so you can wear it or pick it for shows there.
            var rows = new List<Item>();
            var bags = petPage ? PetBags() : null;
            foreach (var it in All)
            {
                if (petPage) break;
                bool hat = it.cat == "hat";
                if (only != null && it.cat != only) continue;
                if (hatPage ? !hat : (hat || it.show != showPage)) continue;
                if (inCity || !it.city || Owned(it.id)) rows.Add(it);
            }

            // Picture cards (B432: shops are pictures, not walls of text), laid out and paged like every other shop
            // (Economy.Cards): the piece drawn in its own color, its name, its price beside a coin, and one or two
            // buttons.
            float fh = bh0, fy = p.yMax - pad - fh;
            Rect pager = new Rect(p.x + pad, fy - fh - u * 0.4f, p.width - pad * 2f, fh);
            Rect grid = new Rect(p.x + pad, y, p.width - pad * 2f, pager.y - u * 0.5f - y);
            Economy.Cards.Layout(false, out int cols, out int rowsPer);
            if (grid.height / rowsPer < bh0 * 4.2f) rowsPer = Mathf.Max(1, Mathf.FloorToInt(grid.height / (bh0 * 4.2f)));
            int perPage = cols * rowsPer;
            var app = PlayerLook.Instance != null ? PlayerLook.Instance.Appearance : null;
            int count = petPage ? bags.Count : rows.Count;
            Economy.Cards.Pager(pager, ref page, count, perPage, u);
            if (petPage)
                for (int i = page * perPage; i < Mathf.Min(count, (page + 1) * perPage); i++)
                    DrawBag(Economy.Cards.Cell(grid, i - page * perPage, cols, rowsPer), bags[i], u, bh0);
            else for (int i = page * perPage; i < Mathf.Min(rows.Count, (page + 1) * perPage); i++)
                DrawCard(Economy.Cards.Cell(grid, i - page * perPage, cols, rowsPer), rows[i], app, u, bh0);

            if (Time.time < saidUntil) Ranch.RanchHud.Label(new Rect(p.x + pad, pager.y - u * 1.8f, p.width - pad * 2f, u * 1.6f), said, title);
            if (Ranch.RanchHud.Button(new Rect(p.x + p.width * 0.35f, fy, p.width * 0.3f, fh), "Close", button)) open = false;
        }

        Texture2D Icon(string name)
        {
            if (string.IsNullOrEmpty(name)) return null;
            if (!icons.TryGetValue(name, out var t)) icons[name] = t = Resources.Load<Texture2D>("Wardrobe/icon_" + name);
            return t;
        }

        void DrawCard(Rect c, Item it, RiderAppearance app, int u, float bh0)
        {
            bool owned = Owned(it.id);
            bool wearing = it.cat == "hat" ? !inShowClothes && (it.id == "noHat" ? CreatorLook.Get("hat", "") == "" : CreatorLook.Get("hat", "") == it.id)
                         : app != null && !inShowClothes && CurrentOf(app, it.cat) == it.id;
            bool forShows = ShowPick(it.cat) == it.id;
            // A pale card, so dark and light clothes both read on it.
            GUI.color = wearing || forShows ? new Color(0.99f, 0.95f, 0.8f, 0.97f) : new Color(0.93f, 0.92f, 0.89f, 0.95f);
            Ranch.RanchHud.Shape(c, Texture2D.whiteTexture);
            float bh = Mathf.Min(bh0, c.height * 0.22f), nameH = u * 2.3f, m = u * 0.3f;
            bool two = owned && it.show && it.id != "noHat";
            float buttonsH = bh * (two ? 2f : 1f) + m * (two ? 2f : 1f);
            Rect pic = new Rect(c.x + m, c.y + m, c.width - m * 2f, c.height - nameH - buttonsH - m * 2f);
            var icon = Icon(it.id == "noHat" ? "nohat" : it.icon);
            if (icon != null && pic.height > 8f)
            {
                GUI.color = it.id == "noHat" ? new Color(0.45f, 0.45f, 0.45f, 1f) : new Color(it.color.r, it.color.g, it.color.b, 1f);
                Ranch.RanchHud.Shape(pic, icon, ScaleMode.ScaleToFit, true);
            }
            GUI.color = new Color(0.12f, 0.11f, 0.1f);
            Ranch.RanchHud.Label(new Rect(c.x + m, pic.yMax, c.width - m * 2f, nameH), it.name, cardName);
            GUI.color = Color.white;
            float by = c.yMax - buttonsH;
            Rect b1 = new Rect(c.x + m, by, c.width - m * 2f, bh);
            if (!owned)
            {
                // The price with a coin, on the button.
                GUI.enabled = RanchWallet.Coins >= it.price;
                if (Ranch.RanchHud.Button(b1, "     " + it.price, button)) Buy(it);
                GUI.enabled = true;
                float cs = bh * 0.62f;
                float tx = b1.center.x - button.CalcSize(new GUIContent(it.price.ToString())).x * 0.5f - cs - 2f;
                Ranch.RanchHud.Shape(new Rect(tx, b1.center.y - cs * 0.5f, cs, cs), Ranch.RanchHud.Coin);
            }
            else
            {
                GUI.enabled = !wearing;
                if (Ranch.RanchHud.Button(b1, wearing ? "Wearing" : "Wear", button)) Wear(it);
                GUI.enabled = true;
                if (it.show && it.id != "noHat")
                {
                    GUI.enabled = !forShows;
                    if (Ranch.RanchHud.Button(new Rect(b1.x, b1.yMax + m, b1.width, bh), forShows ? "Show outfit" : "For shows", button)) ForShows(it);
                    GUI.enabled = true;
                }
            }
        }

        static string CurrentOf(RiderAppearance app, string cat) =>
            cat == "shirt" ? app.shirt : cat == "pants" ? app.pants : cat == "shoes" ? app.shoes : "";
    }
}
