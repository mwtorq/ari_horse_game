using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Economy
{
    /// <summary>The farm stand by the ranch gate (placed by Economy/Editor/EconomyBuild); its sign and goods.</summary>
    public class FarmStand : MonoBehaviour
    {
        public GameObject signOpen, signClosed, goods;

        public static FarmStand Instance { get; private set; }

        void Awake() { Instance = this; }
        void OnDestroy() { if (Instance == this) Instance = null; }

        public void Show(bool open, bool stocked)
        {
            if (signOpen != null && signOpen.activeSelf != open) signOpen.SetActive(open);
            if (signClosed != null && signClosed.activeSelf == open) signClosed.SetActive(!open);
            if (goods != null && goods.activeSelf != stocked) goods.SetActive(stocked);
        }
    }

    /// <summary>
    /// Running the farm stand (backlog B82, design point 31; web version's roadside stand): from level 3 the player
    /// sets out things from the backpack and opens the stand. While it is open (8 AM to 6 PM) passers-by buy one
    /// thing about every 40 seconds, at half again what a shop owner pays, and the coins wait in the till. The
    /// chalkboard says OPEN or CLOSED; it is closed at night and whenever the player closes it.
    /// Saved per profile: stand_open, stand_till and stand_stock_&lt;id&gt;.
    /// </summary>
    public class FarmStandUI : MonoBehaviour
    {
        public const int Level = 3;
        public const float OpenHour = 8f, CloseHour = 18f, CustomerSeconds = 40f;
        const string OpenKey = "stand_open", TillKey = "stand_till", StockKey = "stand_stock_";
        const float Reach = 3.2f;

        RanchPlayer player;
        bool near, open;
        float nearAt, customerAt, showAt;
        Vector2 scroll;
        string said = "";
        float saidUntil;
        GUIStyle label, small, button, title, note;

        void Awake()
        {
            player = GetComponent<RanchPlayer>();
            RanchPlayer.ExtraOver += Over;
            customerAt = Time.time + CustomerSeconds;
        }

        void OnDestroy() { RanchPlayer.ExtraOver -= Over; }

        public static bool Switched => RanchStore.GetInt(OpenKey, 0) == 1;
        static float Hour => RanchClock.Instance != null ? RanchClock.Instance.hour : 12f;
        public static bool InHours => Hour >= OpenHour && Hour < CloseHour;
        public static bool OpenNow => Switched && InHours && RanchWallet.Level >= Level;
        public static int Till => RanchStore.GetInt(TillKey, 0);
        public static int Stock(string id) => RanchStore.GetInt(StockKey + id, 0);

        static bool Stocked()
        {
            foreach (var it in Goods.All) if (Stock(it.id) > 0) return true;
            return false;
        }

        void Update()
        {
            var stand = FarmStand.Instance;
            if (stand == null) return;
            if (Time.time > showAt) { showAt = Time.time + 1f; stand.Show(OpenNow, Stocked()); }
            if (OpenNow && Time.time > customerAt)
            {
                customerAt = Time.time + CustomerSeconds * Random.Range(0.7f, 1.3f);
                Customer(stand);
            }
            else if (!OpenNow) customerAt = Mathf.Max(customerAt, Time.time + CustomerSeconds * 0.5f);
            if (Time.time < nearAt) return;
            nearAt = Time.time + 0.3f;
            Vector3 d = stand.transform.position - transform.position;
            d.y = 0f;
            near = player != null && !player.Riding && d.magnitude < Reach;
            if (!near) open = false;
        }

        void Customer(FarmStand stand)
        {
            var stocked = new List<Goods.Item>();
            foreach (var it in Goods.All) if (Stock(it.id) > 0) stocked.Add(it);
            if (stocked.Count == 0) return;
            var pick = stocked[Random.Range(0, stocked.Count)];
            int price = Goods.StandPrice(pick);
            RanchStore.SetInt(StockKey + pick.id, Stock(pick.id) - 1);
            RanchStore.SetInt(TillKey, Till + price);
            RanchStore.Flush();
            stand.Show(true, Stocked());
            if ((stand.transform.position - transform.position).sqrMagnitude < 80f * 80f)
            {
                said = $"A customer bought a {pick.name} at your stand (+{price} in the till).";
                saidUntil = Time.time + 4f;
            }
        }

        static float H => Mathf.Max(44f, Screen.height * 0.12f);
        static Rect ButtonRect() => new Rect(H * 0.5f, Screen.height * 0.42f, H * 3.0f, H);

        static Rect PanelRect()
        {
            float w = Mathf.Min(Screen.width * 0.74f, Screen.height * 1.35f), h = Screen.height * 0.82f;
            return new Rect((Screen.width - w) / 2f, (Screen.height - h) / 2f, w, h);
        }

        bool Over(Vector2 gui) => open || (near && ButtonRect().Contains(gui));

        void Say(string s) { said = s; saidUntil = Time.time + 3.5f; }

        void OnGUI()
        {
            if (RanchMap.IsOpen || Backpack.IsOpen) return;
            if (label == null)
            {
                label = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleLeft, fontStyle = FontStyle.Bold, wordWrap = true };
                small = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleLeft, wordWrap = true };
                title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
                note = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
            }
            int u = Mathf.Max(12, Screen.height / 34);
            label.fontSize = u; small.fontSize = Mathf.RoundToInt(u * 0.85f); note.fontSize = Mathf.RoundToInt(u * 1.1f);
            title.fontSize = Mathf.RoundToInt(u * 1.25f); button.fontSize = Mathf.RoundToInt(u * 1.0f);

            if (Time.time < saidUntil && !open)
            {
                var r = new Rect(Screen.width * 0.1f, Screen.height * 0.24f, Screen.width * 0.8f, u * 2.4f);
                GUI.color = new Color(0f, 0f, 0f, 0.6f);
                GUI.Label(new Rect(r.x + 2, r.y + 2, r.width, r.height), said, note);
                GUI.color = Color.white;
                GUI.Label(r, said, note);
            }
            if (!near) return;
            if (!open)
            {
                GUI.color = new Color(1f, 1f, 1f, 0.9f);
                if (GUI.Button(ButtonRect(), Till > 0 ? $"Farm stand\n{Till} in the till" : "Farm stand", button))
                {
                    if (RanchWallet.Level < Level) Say($"Reach level {Level} to open your own farm stand.");
                    else { open = true; said = ""; scroll = Vector2.zero; }
                }
                GUI.color = Color.white;
                return;
            }

            GUI.depth = -10;
            Rect p = PanelRect();
            GUI.color = new Color(0f, 0f, 0f, 0.82f);
            GUI.DrawTexture(p, Texture2D.whiteTexture);
            GUI.color = Color.white;
            float pad = u * 0.9f, y = p.y + pad;
            GUI.Label(new Rect(p.x, y, p.width, u * 1.8f), "Your farm stand", title);
            y += u * 1.9f;
            string state = OpenNow ? "Open: customers are stopping by." : Switched ? "Closed for the night (open 8 AM to 6 PM)." : "Closed. Set out goods, then open it.";
            title.fontSize = u;
            GUI.Label(new Rect(p.x, y, p.width, u * 1.4f), state, title);
            title.fontSize = Mathf.RoundToInt(u * 1.25f);
            y += u * 1.7f;

            // Open or close, and empty the till.
            float bw = p.width * 0.3f, bh = u * 2.4f;
            if (GUI.Button(new Rect(p.x + pad, y, bw, bh), Switched ? "Close the stand" : "Open the stand", button))
            {
                RanchStore.SetInt(OpenKey, Switched ? 0 : 1);
                RanchStore.Flush();
                if (FarmStand.Instance != null) FarmStand.Instance.Show(OpenNow, Stocked());
                if (Switched && !InHours) Say("The sign stays CLOSED until 8 AM.");
            }
            GUI.enabled = Till > 0;
            if (GUI.Button(new Rect(p.xMax - pad - bw, y, bw, bh), $"Collect {Till} coins", button))
            {
                int t = Till;
                RanchStore.SetInt(TillKey, 0);
                Say($"You take {t} coins from the till.  " + RanchWallet.Earn(t, Mathf.Max(1, t / 20)));
            }
            GUI.enabled = true;
            y += bh + u * 0.6f;

            // Goods: what is on the stand, and what in the bag could go on it.
            var rows = new List<Goods.Item>();
            foreach (var it in Goods.All) if (it.Sellable && (Stock(it.id) > 0 || Goods.Count(it.id) > 0)) rows.Add(it);
            float row = u * 2.5f;
            var view = new Rect(p.x + pad, y, p.width - pad * 2f, p.yMax - u * 6.0f - y);
            scroll = GUI.BeginScrollView(view, scroll, new Rect(0, 0, view.width - 20f, Mathf.Max(view.height, rows.Count * row)));
            float w = view.width - 20f, ly = 0f;
            if (rows.Count == 0)
                GUI.Label(new Rect(0, 0, w, row * 2f), "Nothing to sell yet. Grow lettuce, or gather firewood, herbs, mushrooms, shells and crystals, and set them out here.", small);
            foreach (var it in rows)
            {
                int on = Stock(it.id), have = Goods.Count(it.id);
                GUI.Label(new Rect(0, ly, w * 0.5f, row * 0.5f), $"{Cap(it.plural)}: {on} on the stand", label);
                GUI.Label(new Rect(0, ly + row * 0.42f, w * 0.5f, row * 0.55f), $"{have} in your bag. Customers pay {Goods.StandPrice(it)} (shops {it.sell}).", small);
                GUI.enabled = have > 0;
                if (GUI.Button(new Rect(w * 0.52f, ly + row * 0.12f, w * 0.15f, row * 0.72f), "Put out 1", button)) Move(it, 1);
                if (GUI.Button(new Rect(w * 0.68f, ly + row * 0.12f, w * 0.15f, row * 0.72f), "Put out all", button)) Move(it, have);
                GUI.enabled = on > 0;
                if (GUI.Button(new Rect(w * 0.84f, ly + row * 0.12f, w * 0.16f, row * 0.72f), "Take back", button)) Move(it, -on);
                GUI.enabled = true;
                ly += row;
            }
            GUI.EndScrollView();
            if (Time.time < saidUntil) GUI.Label(new Rect(p.x + pad, p.yMax - u * 5.6f, p.width - pad * 2f, u * 2.4f), said, title);
            if (GUI.Button(new Rect(p.x + p.width * 0.35f, p.yMax - u * 3f, p.width * 0.3f, u * 2.4f), "Close", button)) open = false;
        }

        static string Cap(string s) => string.IsNullOrEmpty(s) ? s : char.ToUpperInvariant(s[0]) + s.Substring(1);

        /// <summary>Moves n from the bag to the stand (negative: back to the bag).</summary>
        static void Move(Goods.Item it, int n)
        {
            if (n > 0) n = Mathf.Min(n, Goods.Count(it.id));
            else n = -Mathf.Min(-n, Stock(it.id));
            if (n == 0) return;
            RanchWallet.Add(it.id, -n);
            RanchStore.SetInt(StockKey + it.id, Stock(it.id) + n);
            RanchStore.Flush();
            if (FarmStand.Instance != null) FarmStand.Instance.Show(OpenNow, Stocked());
        }
    }
}
