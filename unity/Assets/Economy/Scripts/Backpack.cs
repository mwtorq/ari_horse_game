using System.Collections.Generic;
using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace Economy
{
    /// <summary>
    /// The backpack (backlog B80): a Bag button at the top left, beside the menu, opens a list of everything the
    /// player carries, by section. Standing at the door of a shop whose owner buys something in the bag, the button
    /// reads "Bag / Sell" and each thing that owner buys gets Sell 1 and Sell all buttons. Things with a use get a
    /// Use button (Economy.Kit): horse food beside a horse or riding, apples and lemonade for you, tack sets to wear.
    ///
    /// Also installs the rest of the economy thread's runtime parts on the player when the ranch scene loads
    /// (Gathering, FarmStandUI, RosaPen, Kit, Store), so no scene-build step is needed for the scripts themselves.
    /// </summary>
    public class Backpack : MonoBehaviour
    {
        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            SceneManager.sceneLoaded -= OnSceneLoaded;
            SceneManager.sceneLoaded += OnSceneLoaded;
        }

        static void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        {
            var p = FindFirstObjectByType<RanchPlayer>();
            if (p == null || p.GetComponent<Backpack>() != null) return;
            p.gameObject.AddComponent<Backpack>();
            p.gameObject.AddComponent<Gathering>();
            p.gameObject.AddComponent<DiveGear>();
            p.gameObject.AddComponent<FarmStandUI>();
            p.gameObject.AddComponent<RosaPen>();
            p.gameObject.AddComponent<Kit>();
            p.gameObject.AddComponent<Store>();
            p.gameObject.AddComponent<StudBarn>();
        }

        public static Backpack Instance { get; private set; }
        public static bool IsOpen => Instance != null && Instance.open;

        RanchPlayer player;
        RanchHorse horse;                 // the horse beside you (or your mount), for the bag's Give buttons
        float horseAt;
        bool open;
        Vector2 scroll;
        bool ribbons;
        int ribbonPage;
        string said = "";
        float saidUntil, nearAt;
        int doorsOf = -1;
        string buyer;                     // the shop at whose door the player stands, if its owner buys anything
        readonly List<(string name, Transform at, World.ShopRoom room)> doors = new List<(string, Transform, World.ShopRoom)>();
        GUIStyle label, button, title, small;

        void Awake()
        {
            Instance = this;
            player = GetComponent<RanchPlayer>();
            RanchPlayer.ExtraOver += Over;
        }

        void OnDestroy()
        {
            if (Instance == this) Instance = null;
            RanchPlayer.ExtraOver -= Over;
        }

        static float H => Mathf.Max(30f, Ranch.RanchHud.ButtonBase * 0.075f);

        /// <summary>Top left, right of the menu button (Save.SaveMenu draws that one at the safe-area corner).</summary>
        static Rect ButtonRect()
        {
            Rect s = GameScreen.safeArea;
            float x = s.x + H * 0.5f + H * 2.4f + H * 0.35f, y = Mathf.Max(GameScreen.height - s.yMax, H * 0.5f);
            return new Rect(x, y, H * 2.6f, H);
        }

        static Rect PanelRect()
        {
            float w = Mathf.Min(Ranch.RanchHud.PanelWidth(0.74f), GameScreen.height * 1.35f), h = GameScreen.height * 0.8f;
            return Ranch.RanchHud.Centered(w, h);
        }

        bool Over(Vector2 gui) => open || (Visible && ButtonRect().Contains(gui));

        bool Visible => !RanchMap.IsOpen && !Backlog.HorseDealer.IsOpen && !Backlog.Garden.IsOpen && !Store.IsOpen;

        public void Close() => open = false;

        void Update()
        {
            if (Time.time < nearAt) return;
            nearAt = Time.time + 0.3f;
            // The doors come from the world's one shared list (Ranch.ShopDoors, B2042), not from a walk over every object
            // every ten seconds while no shop was near. It holds the doors of far places too, so each is checked below.
            var all = Ranch.ShopDoors.Doors;
            if (doorsOf != Ranch.ShopDoors.Version)
            {
                doorsOf = Ranch.ShopDoors.Version;
                doors.Clear();
                foreach (var t in all) if (t != null) doors.Add((Ranch.ShopDoors.NameOf(t), t, t.GetComponent<World.ShopRoom>()));
            }
            buyer = null;
            if (player == null || player.Riding) return;
            float best = World.ShopRoom.AtDoor * World.ShopRoom.AtDoor;
            foreach (var d in doors)
            {
                if (d.at == null || !d.at.gameObject.activeInHierarchy) continue;
                float dd = World.ShopRoom.Away(d.at, d.room, transform.position);
                if (dd < best && BuysAnything(d.name)) { best = dd; buyer = d.name; }
            }
        }

        static bool BuysAnything(string shop)
        {
            foreach (var it in Goods.All) if (Goods.Buys(shop, it)) return true;
            return false;
        }

        static string Owner(string shop) { int i = shop.IndexOf('\''); return i > 0 ? shop.Substring(0, i) : shop; }

        bool HasSale()
        {
            if (buyer == null) return false;
            foreach (var it in Goods.All) if (Goods.Buys(buyer, it) && Goods.Count(it.id) > 0) return true;
            return false;
        }

        void Styles()
        {
            if (label != null) return;
            label = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleLeft, fontStyle = FontStyle.Bold, wordWrap = true };
            small = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleLeft, wordWrap = true };
            title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
            button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
        }

        void OnGUI()
        {
            // The open bag covers the game like a page (user, Dec 30, 2026, Android: "Background buttons remain when hitting
            // ellipses menu", "screen flickers", B1973): nothing else is drawn or takes a tap, whatever order the screens
            // are drawn in, so no button, coin or clock shows on it and the three-dot list can't open over it.
            bool covers = open && Visible && Application.isPlaying;
            if (covers) { Ranch.RanchHud.MenuOpen = false; Ranch.RanchHud.Cover(); Ranch.RanchHud.MenuDraws(true); }
            try { DrawBag(); }
            finally { if (covers) { Ranch.RanchHud.MenuDraws(false); if (!open) Ranch.RanchHud.Uncover(); } }
        }

        void DrawBag()
        {
            if (!Visible) return;
            Styles();
            int u = Mathf.Max(12, Ranch.RanchHud.FontBase / 34);
            label.fontSize = u; small.fontSize = Mathf.RoundToInt(u * 0.85f);
            title.fontSize = Mathf.RoundToInt(u * 1.25f); button.fontSize = Mathf.RoundToInt(u * 1.0f);

            if (!open)
            {
                GUI.color = new Color(1f, 1f, 1f, 0.85f);
                if (Ranch.RanchHud.Button(ButtonRect(), HasSale() ? "Bag / Sell" : "Bag", button)) { open = true; said = ""; scroll = Vector2.zero; horse = Kit.HorseBy(player); }
                GUI.color = Color.white;
                return;
            }

            GUI.depth = -10;
            Rect p = PanelRect();
            GUI.color = new Color(0f, 0f, 0f, 0.82f);
            Ranch.RanchHud.Shape(p, Texture2D.whiteTexture);
            GUI.color = Color.white;
            float pad = u * 0.9f, y = p.y + pad;
            Ranch.RanchHud.Label(new Rect(p.x, y, p.width, u * 1.8f), "Your bag", title);
            y += u * 1.9f;
            string sub = $"Coins {RanchWallet.Coins}" + (RanchWallet.Gems > 0 ? $"     Gems {RanchWallet.Gems}" : "");
            if (player != null && (player.HayHeld > 0 || player.GrainHeld > 0))
                sub += $"     In your arms: {player.HayHeld} hay, {player.GrainHeld} grain";
            title.fontSize = u;
            Ranch.RanchHud.Label(new Rect(p.x, y, p.width, u * 1.4f), sub, title);
            y += u * 1.6f;
            // Level and XP (B428): XP so far in this level, what the next level needs, and a bar.
            {
                int level = RanchWallet.Level, xp = RanchWallet.Xp;
                int from = RanchWallet.XpFor(level), to = RanchWallet.XpFor(level + 1);
                string line = $"Level {level}     {xp - from} of {to - from} XP to level {level + 1}     {xp} XP in all";
                Ranch.RanchHud.Label(new Rect(p.x, y, p.width, u * 1.4f), line, title);
                y += u * 1.5f;
                var bar = new Rect(p.x + p.width * 0.2f, y, p.width * 0.6f, u * 0.5f);
                GUI.color = new Color(1f, 1f, 1f, 0.22f);
                Ranch.RanchHud.Shape(bar, Texture2D.whiteTexture);
                GUI.color = new Color(0.96f, 0.78f, 0.25f);
                Ranch.RanchHud.Shape(new Rect(bar.x, bar.y, bar.width * Mathf.Clamp01((xp - from) / (float)Mathf.Max(1, to - from)), bar.height), Texture2D.whiteTexture);
                GUI.color = Color.white;
                y += u * 0.9f;
            }
            // Ribbons and cups (B427): a button on the bag, and a page of picture cards.
            {
                int won = Ribbons.All().Count;
                var rb = new Rect(p.xMax - pad - u * 9f, p.y + pad, u * 9f, u * 2.1f);
                if (Ranch.RanchHud.Button(rb, ribbons ? "Back to bag" : $"Ribbons ({won})", button)) { ribbons = !ribbons; ribbonPage = 0; }
            }
            if (ribbons)
            {
                var wins = Ribbons.All();
                Cards.Layout(false, out int rcols, out int rrows);
                int rper = rcols * rrows;
                var rarea = new Rect(p.x + pad, y, p.width - pad * 2f, p.yMax - y - u * 6.2f);
                if (wins.Count == 0)
                    Ranch.RanchHud.Label(new Rect(rarea.x, rarea.y, rarea.width, u * 3f), "No ribbons yet. Place 1st, 2nd or 3rd at a show or a town championship and it is kept here.", title);
                Cards.Pager(new Rect(rarea.x, rarea.yMax + u * 0.3f, rarea.width, u * 2f), ref ribbonPage, wins.Count, rper, u);
                for (int i = ribbonPage * rper; i < wins.Count && i < (ribbonPage + 1) * rper; i++)
                {
                    var win = wins[i];
                    Cards.Draw(Cards.Cell(rarea, i - ribbonPage * rper, rcols, rrows), Ribbons.Icon(win.Icon), $"{win.Place}  {win.what}",
                        $"{win.When}\n{(win.horse.Length > 0 ? win.horse + ", " : "")}{win.result}", null, false, u);
                }
                if (Ranch.RanchHud.Button(new Rect(p.x + p.width * 0.35f, p.yMax - u * 3f, p.width * 0.3f, u * 2.4f), "Close", button)) ribbons = false;       // back to the bag (B1834)
                return;
            }
            if (buyer != null)
            {
                Ranch.RanchHud.Label(new Rect(p.x, y, p.width, u * 1.4f), $"{Owner(buyer)} buys: {BuyList(buyer)}", title);
                y += u * 1.6f;
            }
            string working = Kit.Working();
            if (working.Length > 0)
            {
                Ranch.RanchHud.Label(new Rect(p.x, y, p.width, u * 1.4f), "Working now: " + working, title);
                y += u * 1.6f;
            }
            title.fontSize = Mathf.RoundToInt(u * 1.25f);
            if (Time.time > horseAt) { horseAt = Time.time + 0.5f; horse = Kit.HorseBy(player); }

            // The list: one row per thing carried, under its section.
            float row = u * 2.5f;
            float listTop = y, listBottom = p.yMax - u * 6.0f;
            var rows = new List<(Goods.Section s, Goods.Item it)>();
            foreach (Goods.Section s in System.Enum.GetValues(typeof(Goods.Section)))
                foreach (var it in Goods.All)
                    if (it.section == s && Goods.Count(it.id) > 0) rows.Add((s, it));
            int sections = 0;
            Goods.Section? last = null;
            foreach (var r in rows) if (r.s != last) { sections++; last = r.s; }
            float contentH = rows.Count * row + sections * u * 1.6f;
            var view = new Rect(p.x + pad, listTop, p.width - pad * 2f, listBottom - listTop);
            scroll = Ranch.RanchHud.BeginScroll(view, scroll, new Rect(0, 0, view.width, Mathf.Max(view.height, contentH)));
            float ly = 0f, w = view.width - 20f;
            last = null;
            if (rows.Count == 0)
                Ranch.RanchHud.Label(new Rect(0, 0, w, row * 2f), "Your bag is empty. Look for a soft sparkle: firewood, herbs and mushrooms in the forests, wildflowers and field stones in the meadows and along the roads, shells on the beach, and crystals in the caves and the gem mine (with a pickaxe). With a scuba set, dive under the red and white buoys for seaweed and sea gems. You can also grow vegetables, fruit, herbs and flowers in your garden: Frank's Garden Center in Wild Oaks has the seeds.", small);
            foreach (var r in rows)
            {
                if (r.s != last)
                {
                    last = r.s;
                    GUI.color = new Color(0.85f, 0.78f, 0.55f);
                    Ranch.RanchHud.Label(new Rect(0, ly, w, u * 1.5f), Goods.SectionTitle(r.s), label);
                    GUI.color = Color.white;
                    ly += u * 1.6f;
                }
                var it = r.it;
                int n = Goods.Count(it.id);
                string what = $"{n} {Goods.Name(it, n)}";
                string info = it.about;
                if (it.Sellable) info += $"  {Owners(it)} {(it.buyers.Length > 1 ? "buy" : "buys")} at {it.sell} each.";
                float words = buyer != null && Goods.Buys(buyer, it) ? w * 0.52f : w * 0.62f;
                Ranch.RanchHud.Label(new Rect(0, ly, words, row * 0.5f), what, label);
                Ranch.RanchHud.Label(new Rect(0, ly + row * 0.42f, words, row * 0.55f), info, small);
                string use = Kit.UseLabel(it.id, horse);
                if (use != null && !(buyer != null && Goods.Buys(buyer, it)))
                {
                    if (Ranch.RanchHud.Button(new Rect(w * 0.64f, ly + row * 0.12f, w * 0.36f, row * 0.72f), use, button))
                    {
                        said = Kit.Use(it.id, player);
                        saidUntil = Time.time + 4f;
                    }
                }
                else if (buyer != null && Goods.Buys(buyer, it))
                {
                    if (Ranch.RanchHud.Button(new Rect(w * 0.54f, ly + row * 0.08f, w * 0.2f, row * 0.8f), $"Sell 1: +{it.sell}", button)) Sold(it, 1);
                    if (n > 1 && Ranch.RanchHud.Button(new Rect(w * 0.75f, ly + row * 0.08f, w * 0.25f, row * 0.8f), $"Sell all: +{it.sell * n}", button)) Sold(it, n);
                }
                ly += row;
            }
            Ranch.RanchHud.EndScroll();

            if (Time.time < saidUntil) Ranch.RanchHud.Label(new Rect(p.x + pad, p.yMax - u * 5.6f, p.width - pad * 2f, u * 2.4f), said, title);
            if (Ranch.RanchHud.Button(new Rect(p.x + p.width * 0.35f, p.yMax - u * 3f, p.width * 0.3f, u * 2.4f), "Close", button)) open = false;
        }

        static string Owners(Goods.Item it) => it.buyers.Length == 1 ? it.buyers[0] : string.Join(" and ", it.buyers);

        static string BuyList(string shop)
        {
            return Goods.BuyWords(shop);
        }

        void Sold(Goods.Item it, int n)
        {
            string note = Goods.Sell(it, n);
            said = $"{Owner(buyer)} buys {n} {Goods.Name(it, n)}.  {note}";
            saidUntil = Time.time + 4f;
            if (player != null) player.Did("sell");
        }
    }
}
