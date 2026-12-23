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
    /// </summary>
    public class Wardrobe : MonoBehaviour
    {
        public const string ShopName = "Ray's Clothing", CityShopName = "Nora's Clothing";
        const string OwnedKey = "wardrobe_owned", ShowKey = "wardrobe_show_";

        public class Item { public string id, cat, name; public int price; public bool show, city; }

        public static readonly Item[] Items =
        {
            new Item { id = "greenFlannel", cat = "shirt", name = "Green flannel shirt", price = 40 },
            new Item { id = "skyTee", cat = "shirt", name = "Sky blue tee", price = 25 },
            new Item { id = "roseTee", cat = "shirt", name = "Rose tee", price = 25 },
            new Item { id = "creamSweater", cat = "shirt", name = "Cream cable sweater", price = 45 },
            new Item { id = "blackJeans", cat = "pants", name = "Black jeans", price = 35 },
            new Item { id = "navyShowCoat", cat = "shirt", name = "Navy show coat", price = 120, show = true },
            new Item { id = "blackShowCoat", cat = "shirt", name = "Black dressage coat", price = 150, show = true },
            new Item { id = "hunterShowCoat", cat = "shirt", name = "Hunter green show coat", price = 130, show = true },
            new Item { id = "whiteShowShirt", cat = "shirt", name = "White show shirt", price = 60, show = true },
            new Item { id = "westernShowShirt", cat = "shirt", name = "Red Western show shirt", price = 90, show = true },
            new Item { id = "whiteBreeches", cat = "pants", name = "White breeches", price = 60, show = true },
            new Item { id = "grayBreeches", cat = "pants", name = "Gray breeches", price = 55, show = true },
            new Item { id = "blackTallBoots", cat = "shoes", name = "Black paddock boots", price = 70, show = true },
            // Only at Nora's Clothing in the city.
            new Item { id = "charcoalSweater", cat = "shirt", name = "Charcoal cable sweater", price = 60, city = true },
            new Item { id = "burgundyShowCoat", cat = "shirt", name = "Burgundy show coat", price = 160, show = true, city = true },
            new Item { id = "tanBreeches", cat = "pants", name = "Tan breeches", price = 65, show = true, city = true },
        };

        public static Item Find(string id)
        {
            foreach (var it in Items) if (it.id == id) return it;
            return null;
        }

        /// <summary>The creator's own picks are free; Ray's clothes are yours once bought.</summary>
        public static bool Owned(string id)
        {
            if (Find(id) == null) return true;
            return ("," + RanchStore.GetText(OwnedKey, "") + ",").Contains("," + id + ",");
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
        }

        RanchPlayer player;
        RanchShow show;
        RanchRace race;
        bool open, showPage, inShowClothes, inCity;
        Vector3 openedAt;
        string said = "";
        float saidUntil;
        GUIStyle label, button, title;

        void Awake()
        {
            RanchShop.OpenSpecial += OpenFor;
            RanchPlayer.ExtraOver += Over;
        }

        void OnDestroy()
        {
            RanchShop.OpenSpecial -= OpenFor;
            RanchPlayer.ExtraOver -= Over;
        }

        void Start()
        {
            player = GetComponent<RanchPlayer>();
            show = GetComponent<RanchShow>();
            race = GetComponent<RanchRace>();
        }

        bool OpenFor(string shop)
        {
            if (shop == null) return false;
            bool ray = shop.Contains("Ray"), nora = shop.Contains("Nora");
            if (!ray && !nora) return false;
            inCity = nora;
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
            bool showing = (show != null && show.Running) || (race != null && race.Running) || Backlog.DressageShow.Running;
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
        }

        void Wear(Item it)
        {
            CreatorLook.Set(it.cat, it.id);
            RanchStore.Flush();
            if (PlayerLook.Instance != null) PlayerLook.Instance.ApplyRider();
            Say("You're wearing the " + it.name.ToLowerInvariant() + ".");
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
            float w = Mathf.Min(Ranch.RanchHud.PanelWidth(0.78f), Screen.height * 1.4f), h = Screen.height * 0.8f;
            return new Rect((Screen.width - w) / 2f, (Screen.height - h) / 2f, w, h);
        }

        void OnGUI()
        {
            if (!open || RanchMap.IsOpen) return;
            if (label == null)
            {
                label = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleLeft, fontStyle = FontStyle.Bold, wordWrap = true };
                title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter };
            }
            int u = Mathf.Max(13, Ranch.RanchHud.FontBase / 32);
            label.fontSize = u; title.fontSize = Mathf.RoundToInt(u * 1.2f); button.fontSize = u;
            GUI.depth = -20;

            Rect p = PanelRect();
            GUI.color = new Color(0f, 0f, 0f, 0.8f);
            GUI.DrawTexture(p, Texture2D.whiteTexture);
            GUI.color = Color.white;
            float pad = u * 0.8f, y = p.y + pad;
            Ranch.RanchHud.Label(new Rect(p.x, y, p.width, u * 1.8f), (inCity ? CityShopName : ShopName) + $"   (coins {RanchWallet.Coins})", title);
            y += u * 2.1f;
            // Two pages: everyday and show.
            float tw = p.width * 0.3f;
            GUI.color = showPage ? new Color(1f, 1f, 1f, 0.6f) : Color.white;
            if (Ranch.RanchHud.Button(new Rect(p.center.x - tw - pad * 0.3f, y, tw, u * 2f), "Everyday", button)) showPage = false;
            GUI.color = showPage ? Color.white : new Color(1f, 1f, 1f, 0.6f);
            if (Ranch.RanchHud.Button(new Rect(p.center.x + pad * 0.3f, y, tw, u * 2f), "Show", button)) showPage = true;
            GUI.color = Color.white;
            y += u * 2.5f;
            if (showPage)
            {
                string outfit = "";
                foreach (var cat in new[] { "shirt", "pants", "shoes" })
                {
                    string id = ShowPick(cat);
                    if (id.Length > 0) outfit += (outfit.Length > 0 ? ", " : "") + Label(id);
                }
                Ranch.RanchHud.Label(new Rect(p.x + pad, y, p.width - pad * 2f, u * 1.6f), "Show outfit: " + (outfit.Length > 0 ? outfit : "none yet (you show in your everyday clothes)"), label);
                y += u * 1.9f;
            }

            var rows = new List<Item>();
            // Ray sells the town range. Nora sells all of it and the city-only pieces; a city piece you already own
            // still lists at Ray's, so you can wear it or pick it for shows there.
            foreach (var it in Items) if (it.show == showPage && (inCity || !it.city || Owned(it.id))) rows.Add(it);
            float bottom = p.yMax - u * 5.2f;
            float row = Mathf.Min(u * 2.6f, (bottom - y) / Mathf.Max(1, rows.Count));
            var app = PlayerLook.Instance != null ? PlayerLook.Instance.Appearance : null;
            foreach (var it in rows)
            {
                bool owned = Owned(it.id);
                bool wearing = app != null && !inShowClothes && CurrentOf(app, it.cat) == it.id;
                bool forShows = ShowPick(it.cat) == it.id;
                Ranch.RanchHud.Label(new Rect(p.x + pad, y, p.width * 0.48f, row), it.name + (it.city ? "  (city)" : "") + (owned ? "" : $"   {it.price} coins"), label);
                float bw = p.width * 0.2f, bh = row * 0.84f, by = y + row * 0.08f;
                if (!owned)
                {
                    GUI.enabled = RanchWallet.Coins >= it.price;
                    if (Ranch.RanchHud.Button(new Rect(p.xMax - pad - bw, by, bw, bh), $"Buy  {it.price}", button)) Buy(it);
                    GUI.enabled = true;
                }
                else
                {
                    if (it.show)
                    {
                        GUI.enabled = !forShows;
                        if (Ranch.RanchHud.Button(new Rect(p.xMax - pad - bw, by, bw, bh), forShows ? "Show outfit" : "For shows", button)) ForShows(it);
                        GUI.enabled = true;
                    }
                    GUI.enabled = !wearing;
                    if (Ranch.RanchHud.Button(new Rect(p.xMax - pad - bw * (it.show ? 2.08f : 1f), by, bw, bh), wearing ? "Wearing" : "Wear", button)) Wear(it);
                    GUI.enabled = true;
                }
                y += row;
            }
            if (Time.time < saidUntil) Ranch.RanchHud.Label(new Rect(p.x + pad, p.yMax - u * 4.9f, p.width - pad * 2f, u * 2f), said, title);
            if (Ranch.RanchHud.Button(new Rect(p.x + p.width * 0.35f, p.yMax - u * 2.7f, p.width * 0.3f, u * 2.2f), "Close", button)) open = false;
        }

        static string CurrentOf(RiderAppearance app, string cat) =>
            cat == "shirt" ? app.shirt : cat == "pants" ? app.pants : cat == "shoes" ? app.shoes : "";
    }
}
