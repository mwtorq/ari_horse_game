using System.Collections.Generic;
using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// Coins and level at the top of the screen, and buying at the town shops. The world map leaves a
    /// "ShopDoor &lt;shop name&gt;" marker at each shop door (the button is there from the door to the counter), and a "LandmarkShop &lt;name&gt;" marker over each shop
    /// inside a landmark (Westgate Mall, B1568); on foot near one, a Shop button opens that shop's
    /// list. Shops with nothing built yet say so instead of selling placeholders.
    /// </summary>
    public class RanchShop : MonoBehaviour
    {
        class Item { public string id, name, what; public int price, pack, level; }
        class Shop { public string name; public Vector3 at; public Item[] items; public Transform room, door; public World.ShopRoom inside; }    // room: a shop inside a landmark (B1568)

        static readonly Item Carrots = new Item { id = "treat", name = "Bunch of carrots", what = "3 treats for a horse", price = 12, pack = 3 };
        static readonly Item Treats = new Item { id = "treat", name = "Horse treats", what = "8 treats for a horse", price = 28, pack = 8 };
        // Mer treats (backlog B110): only on sale once you own a mer-horse (Backlog.MerHorses sets mer_owned).
        static readonly Item MerTreats = new Item { id = "mertreat", name = "Kelp crunch mer treats", what = "6 treats for a mer-horse", price = 30, pack = 6 };
        static readonly Item Snack = new Item { id = "snack", name = "Trail snack", what = "you walk and run faster for 3 minutes", price = 20, pack = 1 };
        // Ranch repair supplies (RanchRepairs).
        static readonly Item Boards = new Item { id = "boards", name = "Fence boards", what = "6 boards for fixing fences, gates and the porch", price = 18, pack = 6 };
        static readonly Item Nails = new Item { id = "nails", name = "Box of nails", what = "enough for one repair", price = 6, pack = 1 };
        static readonly Item Paint = new Item { id = "paint", name = "Can of paint", what = "white, red or green: for the fences, barn and house", price = 14, pack = 1 };
        // Push reel mower (Backlog.Mowing, design point 25 grounds; older asks B64, D1 "mower costs 10 coins").
        static readonly Item Mower = new Item { id = "mower", name = "Push reel mower", what = "mow the tall grass on the ranch; it grows back in 3 days (keeps)", price = 10, pack = 1 };
        // Scuba set (backlog B108): RanchWallet.Count("scuba") > 0 lets the swimmer dive (read by the ranch swimming code).
        static readonly Item Scuba = new Item { id = "scuba", name = "Scuba set", what = "mask, fins and air tank: dive to the sea bed for seaweed, pearls and sea gems (keeps)", price = 400, pack = 1 };
        // Kitchen garden (Backlog.Garden, design point 12 "plant", backlog B247): seeds and a watering can.
        static readonly Item CarrotSeeds = new Item { id = "seed_carrot", name = "Carrot seeds", what = "plants one garden bed; 3 watered days to 4 carrots (horse treats)", price = 6, pack = 1 };
        static readonly Item LettuceSeeds = new Item { id = "seed_lettuce", name = "Lettuce seeds", what = "plants one garden bed; 2 watered days to 6 heads Frank buys", price = 8, pack = 1 };
        static readonly Item WateringCan = new Item { id = "can", name = "Watering can", what = "waters 6 garden beds; fill it at a pump or a trough (keeps)", price = 15, pack = 1 };
        // Stall auto-care machine (Backlog.BarnChores, backlog B265; older ask D4: level 3, 225 coins).
        static readonly Item AutoCare = new Item { id = "autocare", name = "Stall auto-care machine", what = "feeds and waters every horse in its stall; set up in the barn's food room (keeps)", price = 225, pack = 1, level = 3 };
        // Tack (Backlog.BarnChores tack room): bought once, then any of your horses can wear it. The Western
        // saddle, Western bridle and halter come with every ranch; English starters also get the English set.
        static readonly Item SaddleEnglish = new Item { id = "tack_saddle_english", name = "English saddle", what = "close-contact saddle with a pad, leathers and irons (keeps)", price = 120, pack = 1 };
        static readonly Item SaddleWestern = new Item { id = "tack_saddle_western", name = "Western saddle", what = "deep seat and horn for long rides (keeps)", price = 150, pack = 1 };
        static readonly Item BridleEnglish = new Item { id = "tack_bridle_english", name = "English bridle", what = "black snaffle bridle with browband and noseband (keeps)", price = 45, pack = 1 };
        static readonly Item BridleWestern = new Item { id = "tack_bridle_western", name = "Western bridle", what = "brown headstall with split reins (keeps)", price = 40, pack = 1 };
        static readonly Item Martingale = new Item { id = "tack_martingale", name = "Running martingale", what = "keeps the head from coming up too high (keeps)", price = 30, pack = 1 };
        static readonly Item Pads = new Item { id = "tack_pads", name = "Saddle pads", what = "navy and burgundy pads for the English saddle; a white one comes with it (keeps)", price = 25, pack = 1 };
        static readonly Item Halter = new Item { id = "tack_halter", name = "Rope halter", what = "for leading and turnout; ride in a bridle (keeps)", price = 10, pack = 1 };
        // Boosted horse food and water (Backlog.HorseBoosts, design point 12; backlog B314).
        static readonly Item SweetFeed = new Item { id = "sweetfeed", name = "Sweet feed", what = "3 scoops: fills a horse up, keeps it fed longer and its sprints last longer for a while", price = 24, pack = 3 };
        static readonly Item Electrolytes = new Item { id = "electrolytes", name = "Electrolyte water mix", what = "3 doses: quenches a horse fully and keeps it watered longer for a game day", price = 18, pack = 3 };
        // Garden extras (Backlog.Garden, design point 12; backlog B314).
        static readonly Item Rake = new Item { id = "rake", name = "Garden rake", what = "rake an empty bed before planting: one more of every crop from it (keeps)", price = 18, pack = 1 };
        static readonly Item Nutrients = new Item { id = "nutrients", name = "Plant nutrients", what = "3 doses: feed a planted bed for two more of its crop", price = 12, pack = 3 };
        static readonly Item FastGrow = new Item { id = "fastgrow", name = "Fast-grow elixir", what = "a planted bed grows a stage at once", price = 25, pack = 1 };
        static readonly Item BigGrow = new Item { id = "biggrow", name = "Bigger-plant elixir", what = "a planted bed grows big plants: twice the crop", price = 30, pack = 1, level = 3 };
        // Truck and two-horse trailer (Trailer.HorseRig, design point 15; backlog B313).
        static readonly Item Cart = new Item { id = "cart", name = "Horse cart", what = "your horse pulls it: unlocks the horse cart driver job in the city (keeps)", price = 300, pack = 1, level = 1 };
        static readonly Item Wing1 = new Item { id = RanchWing.First, name = "Barn wing", what = "four more box stalls with a covered walk, built onto the side of your barn: 10 stalls in all (keeps)", price = 1500, pack = 1, level = 5 };
        static readonly Item Wing2 = new Item { id = RanchWing.Second, name = "Second barn wing", what = "another four box stalls, in a stable row behind your barn: 14 stalls in all (keeps)", price = 2000, pack = 1, level = 10 };
        static readonly Item Rig = new Item { id = "rig", name = "Heavy-duty pickup and two-horse trailer", what = "a dual-wheel truck that parks by your barn; load two horses and drive to any place you have found (keeps)", price = 1800, pack = 1, level = 4 };
        static readonly Item Brush = new Item { id = "brush", name = "Soft body brush", what = "each brushing cleans twice as much (keeps)", price = 60, pack = 1 };

        /// <summary>A shop with its own screen (Backlog.HorseDealer for Rosa's Horse Sales): true when it opened.</summary>
        public static event System.Func<string, bool> OpenSpecial;

        readonly List<Shop> shops = new List<Shop>();
        RanchPlayer player;
        Shop near, open;
        bool tasksOpen;
        Vector2 tasksScroll;
        float nearAt;
        int shopsOf = -1;
        string said = "";
        float saidUntil;
        GUIStyle label, button, title;

        void Start() { player = GetComponent<RanchPlayer>(); RanchWallet.Begin(); OpenMenus.Track(this, () => tasksOpen || open != null); }

        static Item[] ItemsFor(string shop)
        {
            if (shop.Contains("Treat")) return new[] { Treats, Snack, SweetFeed, Electrolytes, MerTreats };
            if (shop.Contains("Garden")) return new[] { Carrots, CarrotSeeds, LettuceSeeds, WateringCan, Rake, Nutrients, FastGrow, BigGrow };
            if (shop.Contains("Tack")) return new[] { SaddleEnglish, SaddleWestern, BridleEnglish, BridleWestern, Martingale, Pads, Halter, Brush };
            if (shop.Contains("Equipment")) return new[] { Boards, Nails, Paint, Mower, Scuba, AutoCare, Cart, Wing1, Wing2, Rig };
            return new Item[0];
        }

        // From the world's one shared list (ShopDoors, B2042), not from a walk over every object every ten seconds while no
        // shop was near. The list holds the shops of far places too; Update skips the ones switched off.
        void FindShops()
        {
            shops.Clear();
            foreach (var t in ShopDoors.LandmarkShops)
                if (t != null) shops.Add(new Shop { name = t.name.Substring(13), at = t.position, items = new Item[0], room = t });
            foreach (var t in ShopDoors.Doors)
            {
                if (t == null) continue;
                string n = ShopDoors.NameOf(t);
                shops.Add(new Shop { name = n, at = t.position, items = ItemsFor(n), door = t, inside = t.GetComponent<World.ShopRoom>() });
            }
        }

        void Update()
        {
            if (Time.time < nearAt) return;
            nearAt = Time.time + 0.3f;
            var doors = ShopDoors.Doors;        // asks for the world's list, which is made on the first ask
            if (doors != null && shopsOf != ShopDoors.Version) { shopsOf = ShopDoors.Version; FindShops(); }
            near = null;
            if (player != null && player.Riding) { open = null; return; }
            float best = World.ShopRoom.AtDoor * World.ShopRoom.AtDoor;
            foreach (var s in shops)
            {
                var marker = s.room != null ? s.room : s.door;
                if (marker == null || !marker.gameObject.activeInHierarchy) continue;      // a far place's shop: switched off
                float d = (s.at - transform.position).sqrMagnitude;
                if (s.room != null)
                {
                    // One of a landmark's shops: only while you stand on its own floor, so the shop next door never answers.
                    if (d > 400f) continue;
                    Vector3 p = s.room.InverseTransformPoint(transform.position);
                    if (Mathf.Abs(p.x) > 0.5f || Mathf.Abs(p.y) > 0.5f || Mathf.Abs(p.z) > 0.5f) continue;
                    near = s;
                    break;
                }
                if (s.door != null) d = World.ShopRoom.Away(s.door, s.inside, transform.position);
                if (d < best) { best = d; near = s; }
            }
            if (open != null && open != near) open = null;
        }

        static Rect ShopButtonRect()
        {
            float h = Mathf.Max(44f, Ranch.RanchHud.ButtonBase * 0.12f);
            return Ranch.RanchHud.Side(new Rect(h * 0.5f, GameScreen.height * 0.42f, h * 2.3f, h));
        }

        GUIStyle topStyle, listStyle;

        static Rect TasksButtonRect()
        {
            return RanchHud.MenuSlot(1);          // on the three-dot list (B324)
        }

        static Rect PanelRect()
        {
            float w = Mathf.Min(Ranch.RanchHud.PanelWidth(0.7f), GameScreen.height * 1.25f), h = GameScreen.height * 0.66f;
            return Ranch.RanchHud.Centered(w, h);
        }

        /// <summary>True when a touch at this GUI point belongs to the shop screens, so it does not move the player.</summary>
        public bool Over(Vector2 gui)
        {
            if (open != null || tasksOpen) return true;
            if (RanchHud.MenuOpen && TasksButtonRect().Contains(gui)) return true;
            return near != null && ShopButtonRect().Contains(gui);
        }

        void OnGUI()
        {
            GUI.depth = tasksOpen || open != null ? -12 : 0;  // the Tasks list and a shop are in front of the HUD (B1442, B1431)
            if (RanchMap.IsOpen) return;
            if (label == null)
            {
                label = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleLeft, fontStyle = FontStyle.Bold, wordWrap = true };
                title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold };
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter };
            }
            int u = Mathf.Max(13, Ranch.RanchHud.FontBase / 30);
            label.fontSize = u; title.fontSize = Mathf.RoundToInt(u * 1.25f); button.fontSize = Mathf.RoundToInt(u * 1.1f);

            // Coins, gems and level, top center: a coin and a gem drawn as icons with their numbers (B324). The XP
            // count moved to the tasks list.
            int level = RanchWallet.Level;
            string xpLine = $"Level {level}   XP {RanchWallet.Xp - RanchWallet.XpFor(level)}/{RanchWallet.XpFor(level + 1) - RanchWallet.XpFor(level)}";
            {
                float ih = u * 1.25f, gap = u * 0.45f, hy0 = RanchHud.CoinsY;
                bool hasGems = RanchWallet.Gems > 0;
                string coinText = RanchWallet.Coins.ToString(), gemText = RanchWallet.Gems.ToString(), lv = "Lv " + level;
                if (topStyle == null) topStyle = new GUIStyle(title) { alignment = TextAnchor.MiddleLeft };
                var leftStyle = topStyle;
                leftStyle.fontSize = title.fontSize;
                float wc = leftStyle.CalcSize(new GUIContent(coinText)).x + 4f, wgt = leftStyle.CalcSize(new GUIContent(gemText)).x + 4f;
                float wl = leftStyle.CalcSize(new GUIContent(lv)).x + 4f;
                float total = ih + gap * 0.5f + wc + gap * 2f + (hasGems ? ih + gap * 0.5f + wgt + gap * 2f : 0f) + wl;
                for (int pass = 0; pass < 2; pass++)
                {
                    float off = pass == 0 ? 2f : 0f;
                    float hx = (GameScreen.width - total) / 2f + off, hy = hy0 + off;
                    GUI.color = pass == 0 ? new Color(0f, 0f, 0f, 0.6f) : Color.white;
                    Ranch.RanchHud.Shape(new Rect(hx, hy, ih, ih), RanchHud.Coin); hx += ih + gap * 0.5f;
                    Ranch.RanchHud.Label(new Rect(hx, hy, wc, ih), coinText, leftStyle); hx += wc + gap * 2f;
                    if (hasGems)
                    {
                        Ranch.RanchHud.Shape(new Rect(hx, hy, ih, ih), RanchHud.Gem); hx += ih + gap * 0.5f;
                        Ranch.RanchHud.Label(new Rect(hx, hy, wgt, ih), gemText, leftStyle); hx += wgt + gap * 2f;
                    }
                    Ranch.RanchHud.Label(new Rect(hx, hy, wl, ih), lv, leftStyle);
                }
                GUI.color = Color.white;
            }

            // Today's tasks: a small button under the coins, and a list when pressed.
            if (open == null)
            {
                var today = RanchTasks.Today();
                int done = 0;
                foreach (var t in today) if (RanchTasks.Done(t)) done++;
                GUI.color = new Color(1f, 1f, 1f, 0.92f);
                if (listStyle == null) listStyle = new GUIStyle(button);
                var menuButton = listStyle;
                menuButton.fontSize = Mathf.Max(12, Ranch.RanchHud.FontBase / 38);
                if (RanchHud.MenuOpen && Ranch.RanchHud.Button(TasksButtonRect(), $"Tasks {done}/{today.Length}", menuButton)) { tasksOpen = true; OpenMenus.FromList(); }
                GUI.color = Color.white;
                if (tasksOpen)
                {
                    // One list for everything there is to do (B460): the main task (mending the ranch), today's
                    // tasks, and the favors taken on for people. Nothing of it is written on the play screen.
                    string main = RanchRepairUI.Summary();
                    var favors = RanchQuests.Active();
                    int lines = today.Length + (main.Length > 0 ? 1 : 0) + Mathf.Max(1, favors.Count);
                    Rect q = PanelRect();
                    q.height = Mathf.Min(GameScreen.height * 0.9f, u * (11.5f + 2.3f * lines));
                    q.y = Mathf.Max(RanchHud.TopInset, (GameScreen.height - q.height) * 0.5f);
                    GUI.color = new Color(0f, 0f, 0f, 0.78f);
                    Ranch.RanchHud.Shape(q, Texture2D.whiteTexture);
                    GUI.color = Color.white;
                    Ranch.RanchHud.Label(new Rect(q.x, q.y + u * 0.4f, q.width, u * 2f), "Tasks", title);
                    Ranch.RanchHud.Label(new Rect(q.x, q.y + u * 2.3f, q.width, u * 1.6f), xpLine, title);
                    float ty = q.y + u * 4.4f;
                    // The lines scroll with a finger above Close, so Close never covers the last ones (B1442).
                    float listH = u * ((main.Length > 0 ? 4.5f : 0f) + 1.9f + today.Length * 2.3f + 0.3f + 1.9f + Mathf.Max(1, favors.Count) * 2.3f);
                    var view = new Rect(q.x + u, ty, q.width - u * 2f, Mathf.Max(u * 2.3f, q.yMax - u * 2.9f - ty));
                    tasksScroll = Ranch.RanchHud.BeginScroll(view, tasksScroll, new Rect(0f, 0f, view.width, listH));
                    Rect line = new Rect(0f, 0f, view.width, u * 2.2f);
                    if (main.Length > 0)
                    {
                        GUI.color = new Color(1f, 0.9f, 0.55f);
                        Ranch.RanchHud.Label(line, "Main task", label);
                        GUI.color = Color.white;
                        line.y += u * 1.9f;
                        Ranch.RanchHud.Label(line, main, label);
                        line.y += u * 2.6f;
                    }
                    GUI.color = new Color(1f, 0.9f, 0.55f);
                    Ranch.RanchHud.Label(line, "Today", label);
                    GUI.color = Color.white;
                    line.y += u * 1.9f;
                    foreach (var t in today)
                    {
                        string state = RanchTasks.Done(t) ? "done" : t.need > 1 ? $"{RanchTasks.Progress(t)}/{t.need}" : "to do";
                        Ranch.RanchHud.Label(line, $"{t.text}  ({state})   {t.coins} coins, {t.xp} XP", label);
                        line.y += u * 2.3f;
                    }
                    line.y += u * 0.3f;
                    GUI.color = new Color(1f, 0.9f, 0.55f);
                    Ranch.RanchHud.Label(line, "Favors for people", label);
                    GUI.color = Color.white;
                    line.y += u * 1.9f;
                    if (favors.Count == 0) Ranch.RanchHud.Label(line, "None taken on. People in town ask for one a day.", label);
                    foreach (var f in favors)
                    {
                        Ranch.RanchHud.Label(line, f, label);
                        line.y += u * 2.3f;
                    }
                    Ranch.RanchHud.EndScroll();
                    if (Ranch.RanchHud.Button(new Rect(q.x + q.width * 0.35f, q.yMax - u * 2.6f, q.width * 0.3f, u * 2.2f), "Close", button)) { tasksOpen = false; OpenMenus.BackToList(); }
                    return;
                }
            }

            if (near == null) return;
            if (open == null)
            {
                GUI.color = new Color(1f, 1f, 1f, 0.9f);
                // A shut shop has no Shop button; its door says when it opens (B1736).
                if (Economy.ShopHours.IsOpen(near.name) && Ranch.RanchHud.Button(ShopButtonRect(), "Shop", button) && !Special(near.name)) { open = near; said = ""; tasksOpen = false; if (player != null) player.Did("town"); }
                GUI.color = Color.white;
                return;
            }

            Rect p = PanelRect();
            GUI.color = new Color(0f, 0f, 0f, 0.78f);
            Ranch.RanchHud.Shape(p, Texture2D.whiteTexture);
            GUI.color = Color.white;
            float pad = u * 0.9f, row = u * 3.1f, y = p.y + pad;
            if (open.items.Length > 3) row = Mathf.Min(row, (p.height - pad - u * 2.4f - u * 4.2f) / (open.items.Length * 1.1f));   // room for Close
            Ranch.RanchHud.Label(new Rect(p.x, y, p.width, u * 2f), open.name, title);
            y += u * 2.4f;
            if (open.items.Length == 0)
            {
                title.wordWrap = true;
                Ranch.RanchHud.Label(new Rect(p.x + pad, y, p.width - pad * 2f, row * 2f), "Nothing for sale here yet. This shop opens in a later build.", title);
                title.wordWrap = false;
            }
            foreach (var it in open.items)
            {
                if (it.id == "mertreat" && RanchStore.GetInt("mer_owned", 0) != 1) continue;
                bool owned = (it.id == "brush" || it.id == "mower" || it.id == "scuba" || it.id == "can" || it.id == "autocare" || it.id == "rake" || it.id == "rig" || it.id == "cart" || it.id == RanchWing.First || it.id == RanchWing.Second || it.id.StartsWith("tack_")) && RanchWallet.Count(it.id) > 0;
                bool locked = it.level > 0 && RanchWallet.Level < it.level;
                string have = it.id == "treat" || it.id == "mertreat" || it.id == "sweetfeed" || it.id == "electrolytes" || it.id == "nutrients" || it.id == "fastgrow" || it.id == "biggrow" ? $"   (you have {RanchWallet.Count(it.id)})" : "";
                Ranch.RanchHud.Label(new Rect(p.x + pad, y, p.width * 0.62f, row), $"{it.name}: {it.what}{have}", label);
                GUI.enabled = !owned && !locked && RanchWallet.Coins >= it.price;
                if (Ranch.RanchHud.Button(new Rect(p.xMax - pad - p.width * 0.3f, y + row * 0.1f, p.width * 0.3f, row * 0.8f), owned ? "Owned" : locked ? $"Level {it.level}" : $"Buy  {it.price}", button))
                    Buy(it);
                GUI.enabled = true;
                y += row * 1.1f;
            }
            if (Time.time < saidUntil) Ranch.RanchHud.Label(new Rect(p.x, p.yMax - row * 2.3f, p.width, row), said, title);
            if (Ranch.RanchHud.Button(new Rect(p.x + p.width * 0.35f, p.yMax - row - pad * 0.5f, p.width * 0.3f, row * 0.85f), "Close", button)) open = null;
        }

        bool Special(string shop)
        {
            if (OpenSpecial == null) return false;
            foreach (System.Func<string, bool> f in OpenSpecial.GetInvocationList())
                if (f(shop)) { tasksOpen = false; return true; }
            return false;
        }

        void Buy(Item it)
        {
            if (it.id == RanchWing.Second && RanchWallet.Count(RanchWing.First) == 0) { said = "Build the first barn wing before the second."; saidUntil = Time.time + 3f; return; }
            if (!RanchWallet.Spend(it.price)) { said = "Not enough coins."; saidUntil = Time.time + 3f; return; }
            if (it.id == "snack") RanchWallet.BoostUntil = Time.time + 180f;
            else RanchWallet.Add(it.id, it.pack);
            said = it.id == "snack" ? "You feel quick on your feet." : "Bought: " + it.name + ".";
            saidUntil = Time.time + 3f;
        }
    }
}
