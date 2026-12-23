using System.Collections.Generic;
using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace Market
{
    /// <summary>
    /// "Horses" on the three-dot list (user, Dec 22, 2026; backlog B490): every horse you own with its name, breed,
    /// stats, the day it became yours, what it cost and what it could be sold for. Adds itself to the player when
    /// the ranch scene loads; needs no scene-build step.
    /// </summary>
    public class HorseList : MonoBehaviour
    {
        public const int Slot = 8;                    // row of the three-dot list, under "Training" (row 7, training thread)
        public static bool IsOpen { get; private set; }

        static readonly string[] StatNames = { "Speed", "Jump", "Turn", "Obedience", "Calm" };

        class Row { public string head, stats, tail; }

        readonly List<Row> rows = new List<Row>();
        int page;
        float listedAt = -10f;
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

        void Awake() { RanchPlayer.ExtraOver += Over; }
        void OnDestroy() { RanchPlayer.ExtraOver -= Over; IsOpen = false; }

        bool Over(Vector2 gui) => IsOpen || (RanchHud.MenuOpen && RanchHud.MenuSlot(Slot).Contains(gui));

        /// <summary>Every horse that is yours: the ranch's own, bought ones, foals, and wild ones brought home.</summary>
        public static List<RanchHorse> Owned()
        {
            var list = new List<RanchHorse>();
            foreach (var h in FindObjectsByType<RanchHorse>(FindObjectsSortMode.None))
                if (h != null && h.Needs != null && (!h.wild || (h.Tamed && h.AtRanch))) list.Add(h);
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
            foreach (var h in Owned())
            {
                string breed = HorseMarket.BreedName(h);
                string kind = string.IsNullOrEmpty(h.kind) ? "" : " " + h.kind;
                var st = HorseMarket.Stats(h);
                string stats = "";
                for (int i = 0; i < st.Length; i++) stats += (i > 0 ? "    " : "") + StatNames[i] + " " + Mathf.RoundToInt(st[i] * 100f);
                int day = HorseLedger.Day(h), paid = HorseLedger.Paid(h);
                string how = HorseLedger.How(h);
                string since = how == "Yours from the start" ? how : how + " on day " + day;
                if (paid > 0) since += " for " + paid + " coins";
                rows.Add(new Row
                {
                    head = Cap(h.Needs.displayName) + "   (" + breed + kind + (HorseMarket.IsCommon(breed) || breed == "Horse" ? "" : ", rare breed") + ")",
                    stats = stats,
                    tail = since + ".   Could sell for " + HorseMarket.Worth(h) + " coins.",
                });
            }
        }

        void Update()
        {
            if (IsOpen && Time.unscaledTime - listedAt > 2f) Refresh();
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
                if (RanchHud.Button(RanchHud.MenuSlot(Slot), "Horses", button)) { RanchHud.MenuOpen = false; IsOpen = true; page = 0; Refresh(); }
                GUI.color = Color.white;
            }
            if (!IsOpen) return;

            GUI.depth = -12;
            int u = Mathf.Max(12, RanchHud.FontBase / 36);
            label.fontSize = u; small.fontSize = Mathf.RoundToInt(u * 0.92f); title.fontSize = Mathf.RoundToInt(u * 1.25f); button.fontSize = Mathf.RoundToInt(u * 1.05f);
            float w = Mathf.Min(RanchHud.PanelWidth(0.86f), Screen.safeArea.width * 0.98f), hgt = Screen.height * 0.86f;
            var p = new Rect(Screen.safeArea.x + (Screen.safeArea.width - w) / 2f, (Screen.height - hgt) / 2f, w, hgt);
            GUI.color = new Color(0f, 0f, 0f, 0.85f);
            GUI.DrawTexture(p, Texture2D.whiteTexture);
            GUI.color = Color.white;
            float pad = u * 0.9f, y = p.y + pad;
            RanchHud.Label(new Rect(p.x, y, p.width, u * 1.8f), "Your horses (" + rows.Count + ")", title);
            y += u * 2.2f;

            // Each row is three lines on a wide screen; the words wrap on a narrow one, so rows are taller there.
            float inner = p.width - pad * 2f, foot = u * 3.4f;
            float rowH = u * (RanchHud.Narrow ? 7.6f : 4.7f);
            int perPage = Mathf.Max(1, Mathf.FloorToInt((p.yMax - foot - y) / rowH));
            int pages = Mathf.Max(1, (rows.Count + perPage - 1) / perPage);
            page = Mathf.Clamp(page, 0, pages - 1);
            if (rows.Count == 0) RanchHud.Label(new Rect(p.x + pad, y, inner, rowH), "You have no horses yet.", label);
            for (int i = page * perPage; i < rows.Count && i < (page + 1) * perPage; i++)
            {
                var r = rows[i];
                float headH = label.CalcHeight(new GUIContent(r.head), inner);
                RanchHud.Label(new Rect(p.x + pad, y, inner, headH), r.head, label);
                float statsH = small.CalcHeight(new GUIContent(r.stats), inner);
                RanchHud.Label(new Rect(p.x + pad, y + headH, inner, statsH), r.stats, small);
                RanchHud.Label(new Rect(p.x + pad, y + headH + statsH, inner, Mathf.Max(u * 1.3f, rowH - headH - statsH - u * 0.3f)), r.tail, small);
                y += rowH;
                GUI.color = new Color(1f, 1f, 1f, 0.18f);
                GUI.DrawTexture(new Rect(p.x + pad, y - u * 0.25f, inner, 1f), Texture2D.whiteTexture);
                GUI.color = Color.white;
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
            if (RanchHud.Button(new Rect(p.x + (p.width - bw) / 2f, by, bw, bh), "Close", button)) IsOpen = false;
        }
    }
}
