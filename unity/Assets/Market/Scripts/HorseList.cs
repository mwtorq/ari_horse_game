using System.Collections.Generic;
using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace Market
{
    /// <summary>
    /// "Horses" on the three-dot list (user, Dec 22, 2026; backlog B490): every horse you own with its name, breed,
    /// stats, where it is, the day it became yours, what it cost and what it could be sold for, and Call to whistle for it
    /// (B1804; Summon.HorseCall). Adds itself to the player when
    /// the ranch scene loads; needs no scene-build step.
    /// </summary>
    public partial class HorseList : MonoBehaviour
    {
        public const int Slot = 2;                    // row of the three-dot list, where Call horse was (B1804)
        public static bool IsOpen { get; private set; }

        static readonly string[] StatNames = { "Speed", "Jump", "Turn", "Obedience", "Calm", "Dressage" };

        class Row { public RanchHorse horse; public bool call; public string head, stats, tail, foal, noSale; public int worth; public float headH, statsH, tailH, foalH, h; }

        readonly List<Row> rows = new List<Row>();
        readonly List<int> starts = new List<int>();  // the first row of each page: rows are as tall as their words (B1791)
        /// <summary>The words drawn last, row by row, with the row they belong to: the CI's check of this page reads them.</summary>
        public static readonly List<(Rect words, Rect row)> Drawn = new List<(Rect words, Rect row)>();
        int page, ownedCount;
        float listedAt = -10f, saidUntil;
        string said = "";
        RanchHorse confirm;            // the horse whose Sell button was pressed once
        RanchPlayer player;
        GUIStyle label, small, title, button;

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            SceneManager.sceneLoaded -= OnSceneLoaded;
            SceneManager.sceneLoaded += OnSceneLoaded;
        }

        static void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        {
            IsOpen = false;
            var p = FindFirstObjectByType<RanchPlayer>();
            if (p == null || p.GetComponent<HorseList>() != null) return;
            p.gameObject.AddComponent<HorseList>();
        }

        void Awake() { RanchPlayer.ExtraOver += Over; player = GetComponent<RanchPlayer>(); }

        // A wild horse that was caught and then sold is still built into the scene: take it out again at the
        // start (bought horses and foals are simply not brought back by their own scripts).
        void Start()
        {
            int gone = 0;
            foreach (var h in FindObjectsByType<RanchHorse>(FindObjectsSortMode.None))
                if (h != null && HorseLedger.Sold(h.gameObject.name)) { h.gameObject.SetActive(false); gone++; }   // also a sold first horse (Dec 23)
            if (gone > 0) RanchHorse.Roster++;
        }
        void OnDestroy() { RanchPlayer.ExtraOver -= Over; IsOpen = false; }

        bool Over(Vector2 gui) => IsOpen || (RanchHud.MenuOpen && RanchHud.MenuSlot(Slot).Contains(gui));

        /// <summary>Every horse that is yours: the ranch's own, bought ones, foals, and wild ones brought home.</summary>
        public static List<RanchHorse> Owned()
        {
            var list = new List<RanchHorse>();
            foreach (var h in FindObjectsByType<RanchHorse>(FindObjectsSortMode.None))
                if (h != null && h.Needs != null && h.Yours) list.Add(h);
            list.Sort((a, b) =>
            {
                int d = HorseLedger.Day(a).CompareTo(HorseLedger.Day(b));
                return d != 0 ? d : string.CompareOrdinal(a.gameObject.name, b.gameObject.name);
            });
            return list;
        }

        static string Cap(string s) => string.IsNullOrEmpty(s) ? s : char.ToUpperInvariant(s[0]) + s.Substring(1);

        void Refresh()
        {
            listedAt = Time.unscaledTime;
            rows.Clear();
            var owned = Owned();
            // A mer-horse you tamed or bought is yours and is listed (user, Dec 27, 2026: "can't fully tame a
            // merhorse?"), but it lives in the sea: it does not count as the one horse you keep.
            ownedCount = 0;
            foreach (var h in owned) if (!h.seaOnly) ownedCount++;
            // A wild horse you have just won over is not at the ranch yet, but it comes when you call.
            var callable = Summon.HorseCall.Callable();
            var all = new List<RanchHorse>(owned);
            foreach (var h in callable) if (h.Needs != null && !all.Contains(h)) all.Add(h);
            foreach (var h in all)
            {
                string where = h.seaOnly && !h.Ridden ? "In the sea city" : Summon.HorseCall.Where(h);
                string breed = HorseMarket.BreedName(h);
                string kind = string.IsNullOrEmpty(h.kind) ? "" : " " + h.kind;
                var st = HorseMarket.Stats(h);
                string stats = "";
                for (int i = 0; i < st.Length; i++) stats += (i > 0 ? "    " : "") + StatNames[i] + " " + Mathf.RoundToInt(st[i] * 100f);
                int day = HorseLedger.Day(h), paid = HorseLedger.Paid(h);
                string how = HorseLedger.How(h);
                string since = how == "Yours from the start" ? how : how + " on day " + day;
                if (paid > 0) since += " for " + paid + " coins";
                int worth = HorseMarket.Worth(h);
                rows.Add(new Row
                {
                    horse = h, worth = worth, call = callable.Contains(h) || !Application.isPlaying,
                    noSale = owned.Contains(h) ? HorseLedger.NoSale(h, player, ownedCount) : "Not home yet",
                    head = Cap(h.Needs.displayName) + "   (" + breed + kind + (HorseMarket.IsCommon(breed) || breed == "Horse" ? "" : ", rare breed") + ")",
                    stats = stats,
                    foal = Backlog.Breeding.FoalWords(h) ?? Backlog.GrowUp.Words(h),
                    tail = (where.Length > 0 ? where + ".   " : "") + since + ".   Could sell for " + worth + " coins.",
                });
            }
        }

        /// <summary>Opens or closes the list for an editor still (B1210).</summary>
        public void ForStill(bool on)
        {
            if (player == null) player = GetComponent<RanchPlayer>();
            IsOpen = on;
            page = 0;
            confirm = null;
            family = null;
            if (on) Refresh();
        }

        void Update()
        {
            if (IsOpen && Time.unscaledTime - listedAt > 2f) Refresh();
        }

        static void Words(Rect at, string text, GUIStyle style, Rect row)
        {
            RanchHud.Label(at, text, style);
            Drawn.Add((new Rect(at.x, at.y, at.width, style.CalcHeight(new GUIContent(text), at.width)), row));
        }

        void OnGUI()
        {
            if (RanchMap.IsOpen) { IsOpen = false; return; }
            if (label == null)
            {
                label = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.UpperLeft, fontStyle = FontStyle.Bold, wordWrap = true };
                small = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.UpperLeft, wordWrap = true };
                title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold };
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter };
            }
            if (RanchHud.MenuOpen && !IsOpen)
            {
                button.fontSize = Mathf.Max(12, RanchHud.FontBase / 38);
                GUI.color = new Color(1f, 1f, 1f, 0.92f);
                if (RanchHud.Button(RanchHud.MenuSlot(Slot), "Horses", button)) { OpenMenus.FromList(); IsOpen = true; page = 0; confirm = null; family = null; Refresh(); }
                GUI.color = Color.white;
            }
            if (!IsOpen || NameBox.IsOpen) return;

            GUI.depth = -12;
            int u = Mathf.Max(12, RanchHud.FontBase / 36);
            label.fontSize = u; small.fontSize = Mathf.RoundToInt(u * 0.92f); title.fontSize = Mathf.RoundToInt(u * 1.25f); button.fontSize = Mathf.RoundToInt(u * 1.05f);
            float w = Mathf.Min(RanchHud.PanelWidth(0.86f), GameScreen.safeArea.width * 0.98f), hgt = GameScreen.height * 0.86f;
            var p = new Rect(GameScreen.safeArea.x + (GameScreen.safeArea.width - w) / 2f, (GameScreen.height - hgt) / 2f, w, hgt);
            GUI.color = new Color(0f, 0f, 0f, 0.85f);
            Ranch.RanchHud.Shape(p, Texture2D.whiteTexture);
            GUI.color = Color.white;
            float pad = u * 0.9f, y = p.y + pad;
            if (family != null) { Family(p, u, pad); return; }
            RanchHud.Label(new Rect(p.x, y, p.width, u * 1.8f), "Your horses (" + rows.Count + ")", title);
            y += u * 2.2f;

            // A row is at least this tall, for its picture and buttons, and grows when its words wrap (B1791).
            float sellW = RanchHud.Narrow ? Mathf.Max(u * 7f, p.width * 0.17f) : Mathf.Max(u * 14f, p.width * 0.28f);
            float rowH0 = u * (RanchHud.Narrow ? 10.2f : 4.7f);
            // A small picture of each horse at the start of its row (user, Dec 25, 2026, B1210: "on your horse
            // inventory, show a small picture"), made once and kept by Economy.Portraits.
            float pic = Mathf.Min(rowH0 - u * 0.5f, u * 7.1f);
            float inner = p.width - pad * 4f - sellW - pic, foot = u * (Time.time < saidUntil ? 5.6f : 3.4f);
            float room = p.yMax - foot - y, used = 0f;
            starts.Clear();
            starts.Add(0);
            for (int i = 0; i < rows.Count; i++)
            {
                var r = rows[i];
                r.headH = label.CalcHeight(new GUIContent(r.head), inner);
                r.statsH = small.CalcHeight(new GUIContent(r.stats), inner);
                r.tailH = small.CalcHeight(new GUIContent(r.tail), inner);
                r.foalH = r.foal != null ? label.CalcHeight(new GUIContent(r.foal), inner) : 0f;
                r.h = Mathf.Max(rowH0, r.headH + r.foalH + r.statsH + r.tailH + u * 0.5f);
                if (used > 0f && used + r.h > room) { starts.Add(i); used = 0f; }
                used += r.h;
            }
            Drawn.Clear();
            int pages = starts.Count;
            page = Mathf.Clamp(page, 0, pages - 1);
            if (rows.Count == 0) RanchHud.Label(new Rect(p.x + pad, y, inner, rowH0), "You have no horses yet.", label);
            for (int i = starts[page]; i < (page + 1 < pages ? starts[page + 1] : rows.Count); i++)
            {
                var r = rows[i];
                Economy.Portraits.Draw(new Rect(p.x + pad, y, pic, pic), r.horse != null ? Economy.Portraits.For(r.horse) : null);
                float tx = p.x + pad * 2f + pic;
                var row = new Rect(p.x, y, p.width, r.h);
                Words(new Rect(tx, y, inner, r.headH), r.head, label, row);
                float ty = y + r.headH;
                // A mare in foal says so right under her name, and how far along she is (B1796).
                if (r.foal != null)
                {
                    GUI.color = new Color(1f, 0.85f, 0.5f);
                    Words(new Rect(tx, ty, inner, r.foalH), r.foal, label, row);
                    GUI.color = Color.white;
                    ty += r.foalH;
                }
                Words(new Rect(tx, ty, inner, r.statsH), r.stats, small, row);
                Words(new Rect(tx, ty + r.statsH, inner, r.tailH), r.tail, small, row);
                // Sell (B492): one press asks, the second sells. A horse that can't be sold says why.
                float bx = p.xMax - pad - sellW, sh = Mathf.Min(u * 2.2f, rowH0 * 0.42f), gapB = u * 0.2f;
                float low = y + sh + u * 0.25f;
                // Call (B1804), Family (B1532) and Rename (B1774) side by side with Sell under them; one under the other on
                // an upright phone. The two answers of a sale take their places.
                float third = (sellW - gapB * 2f) / 3f;
                Rect Spot(int n) => RanchHud.Narrow ? new Rect(bx, y + n * (sh + gapB), sellW, sh) : new Rect(bx + n * (third + gapB), y, third, sh);
                if (RanchHud.Narrow && confirm != r.horse) low = y + 3f * (sh + gapB);
                if (r.horse != null && r.call && confirm != r.horse && RanchHud.Button(Spot(0), "Call", button))
                {
                    IsOpen = false;
                    confirm = null;
                    Summon.HorseCall.CallNow(r.horse);
                    return;
                }
                var renameR = Spot(2);
                if (r.horse != null && confirm != r.horse && RanchHud.Button(renameR, "Rename", button))
                {
                    var named = r.horse;
                    confirm = null;
                    NameBox.AskHorse(named, "What is this horse's name?", true, () => { said = "Named " + named.Needs.displayName + "."; saidUntil = Time.time + 4f; Refresh(); });
                    break;
                }
                if (r.horse != null && confirm != r.horse && RanchHud.Button(Spot(1), "Family", button)) { OpenFamily(r.horse.gameObject.name); break; }
                if (r.horse == null) { }
                else if (r.noSale != null)
                {
                    small.alignment = TextAnchor.MiddleCenter;
                    RanchHud.Label(new Rect(bx, low, sellW, sh), r.noSale, small);
                    small.alignment = TextAnchor.UpperLeft;
                }
                else if (confirm == r.horse)
                {
                    if (RanchHud.Button(new Rect(bx, y, sellW, sh), "Sell for " + r.worth, button))
                    {
                        said = HorseLedger.Sell(r.horse, player, ownedCount);
                        saidUntil = Time.time + 6f;
                        confirm = null;
                        Refresh();
                        break;
                    }
                    if (RanchHud.Button(new Rect(bx, low, sellW, sh), "Keep", button)) confirm = null;
                }
                else if (RanchHud.Button(new Rect(bx, low, sellW, sh), "Sell", button)) confirm = r.horse;
                y += r.h;
                GUI.color = new Color(1f, 1f, 1f, 0.18f);
                Ranch.RanchHud.Shape(new Rect(p.x + pad, y - u * 0.25f, p.width - pad * 2f, 1f), Texture2D.whiteTexture);
                GUI.color = Color.white;
            }

            if (Time.time < saidUntil)
            {
                title.fontSize = u;
                RanchHud.Label(new Rect(p.x + pad, p.yMax - u * 5.4f, p.width - pad * 2f, u * 2.2f), said, title);
            }
            float by = p.yMax - u * 3f, bh = u * 2.4f, bw = p.width * 0.22f;
            if (pages > 1)
            {
                GUI.enabled = page > 0;
                if (RanchHud.Button(new Rect(p.x + pad, by, bw, bh), "Back", button)) page--;
                GUI.enabled = page < pages - 1;
                if (RanchHud.Button(new Rect(p.xMax - pad - bw, by, bw, bh), "More", button)) page++;
                GUI.enabled = true;
                title.fontSize = u;
                RanchHud.Label(new Rect(p.x + pad + bw, by, p.width * 0.5f - pad - bw * 1.5f, bh), (page + 1) + " of " + pages, title);
            }
            if (RanchHud.Button(new Rect(p.x + (p.width - bw) / 2f, by, bw, bh), "Close", button)) { IsOpen = false; OpenMenus.BackToList(); }
        }
    }
}
