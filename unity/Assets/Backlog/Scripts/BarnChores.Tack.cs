using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Backlog
{
    /// <summary>
    /// The tack room (backlog B263, B264; older asks B37 "tack room / bareback" and B72 "English starter tack:
    /// saddle, bridle, martingale"). In the tack room on foot, the Tack button opens a list of your horses: for each,
    /// ride with the saddle or bareback (the bridle stays on), and a running martingale on or off. A martingale needs
    /// the saddle (it buckles to the girth). The starter horse comes with the martingale when you picked English
    /// tack in the creator. Kept per horse with the profile.
    /// The martingale is a mesh the scene builder fitted to each horse (a child renderer named "Martingale").
    /// </summary>
    public partial class BarnChores
    {
        const string BareKey = "tack_bareback_", MartKey = "tack_martingale_";

        class Tack { public RanchHorse horse; public Renderer[] saddle; public GameObject martingale; public bool seatKnown; public Vector3 seatBase; }
        /// <summary>How much lower the rider sits without the saddle's tree and padding.</summary>
        const float BarebackDrop = 0.07f;

        readonly List<Tack> tack = new List<Tack>();
        int tackRoster = -1;
        float tackAt;
        bool tackOpen, inTack;
        Vector2 tackScroll;

        bool TackOpen => tackOpen;

        void StartTack() { CollectTack(); }

        void CollectTack()
        {
            tack.Clear();
            tackRoster = RanchHorse.Roster;
            foreach (var h in FindObjectsByType<RanchHorse>(FindObjectsSortMode.None))
            {
                if (h == null) continue;
                var t = new Tack { horse = h };
                Renderer best = null;
                int bestVerts = 0;
                var all = new List<Renderer>();
                foreach (var r in h.GetComponentsInChildren<Renderer>(true))
                {
                    if (r.gameObject.name == "Martingale") { t.martingale = r.gameObject; continue; }
                    if (!AllTack(r)) continue;
                    var smr = r as SkinnedMeshRenderer;
                    var mf = r.GetComponent<MeshFilter>();
                    var mesh = smr != null ? smr.sharedMesh : mf != null ? mf.sharedMesh : null;
                    int n = mesh != null ? mesh.vertexCount : 0;
                    if (n > bestVerts) { bestVerts = n; best = r; }
                }
                // The saddle is the biggest tack mesh (saddle, girth and stirrups); the bridle is the smaller one.
                if (best != null) all.Add(best);
                t.saddle = all.ToArray();
                tack.Add(t);
            }
        }

        static bool AllTack(Renderer r)
        {
            var mats = r.sharedMaterials;
            if (mats.Length == 0) return false;
            foreach (var m in mats)
            {
                string n = m != null ? m.name.ToLowerInvariant() : "";
                if (!n.Contains("tack") || n.Contains("shoe") || n.Contains("martingale")) return false;
            }
            return true;
        }

        static string Key(RanchHorse h) => h.gameObject.name;

        public static bool Bareback(RanchHorse h) => h != null && RanchStore.GetInt(BareKey + Key(h), 0) == 1;

        public static bool Martingale(RanchHorse h)
        {
            if (h == null) return false;
            int v = RanchStore.GetInt(MartKey + Key(h), -1);
            if (v >= 0) return v == 1;
            var look = Creator.PlayerLook.Instance;
            return look != null && look.Starter == h && Creator.CreatorLook.Get("tackStyle", "western") == "english";
        }

        void UpdateTack()
        {
            if (Time.time < tackAt) return;
            tackAt = Time.time + 0.5f;
            if (tackRoster != RanchHorse.Roster) CollectTack();
            inTack = !player.Riding && BarnGearRefs.Inside(gear.tackRoom, gear.tackHalf, Feet);
            if (!inTack) tackOpen = false;
            foreach (var t in tack)
            {
                if (t.horse == null || !t.horse.Tamed) continue;      // wild horses wear no tack (RanchHorse.SetTack)
                bool bare = Bareback(t.horse);
                foreach (var r in t.saddle) if (r != null && r.gameObject.activeSelf == bare) r.gameObject.SetActive(!bare);
                var seat = t.horse.seat;
                if (seat != null && !t.horse.Ridden)
                {
                    if (!t.seatKnown) { t.seatKnown = true; t.seatBase = seat.localPosition; }
                    seat.localPosition = t.seatBase + (bare ? Vector3.down * BarebackDrop : Vector3.zero);
                }
                if (t.martingale != null)
                {
                    bool on = !bare && Martingale(t.horse);
                    if (t.martingale.activeSelf != on) t.martingale.SetActive(on);
                }
            }
        }

        void TackButtons()
        {
            if (inTack && !hoseHeld && !pushing) Add("Tack", () => { tackOpen = true; tackScroll = Vector2.zero; });
        }

        static Rect TackPanelRect()
        {
            float w = Mathf.Min(Screen.width * 0.78f, Screen.height * 1.45f), h = Screen.height * 0.7f;
            return new Rect((Screen.width - w) / 2f, (Screen.height - h) / 2f, w, h);
        }

        void DrawTackPanel(int u)
        {
            Rect p = TackPanelRect();
            GUI.color = new Color(0f, 0f, 0f, 0.8f);
            GUI.DrawTexture(p, Texture2D.whiteTexture);
            GUI.color = Color.white;
            float pad = u * 0.9f, row = u * 2.9f;
            GUI.Label(new Rect(p.x, p.y + pad * 0.5f, p.width, u * 2f), "Tack room", title);
            var mine = new List<Tack>();
            foreach (var t in tack)
                if (t.horse != null && t.horse.Tamed && t.horse.Needs != null && !t.horse.gameObject.name.StartsWith("MerHorse")) mine.Add(t);
            mine.Sort((a, b) => string.Compare(NameOf(a.horse), NameOf(b.horse), System.StringComparison.Ordinal));
            var view = new Rect(p.x + pad, p.y + u * 2.8f, p.width - pad * 2f, p.height - u * 2.8f - row * 1.3f);
            var inner = new Rect(0f, 0f, view.width - u * 1.2f, Mathf.Max(view.height, mine.Count * row * 1.05f + u));
            if (mine.Count == 0) GUI.Label(view, "No horses of your own yet.", label);
            tackScroll = GUI.BeginScrollView(view, tackScroll, inner);
            float y = 0f, bw = inner.width * 0.27f;
            foreach (var t in mine)
            {
                var h = t.horse;
                string sex = HorseSex.Of(h);
                GUI.Label(new Rect(0f, y, inner.width - bw * 2f - u, row), NameOf(h) + "  (" + char.ToUpperInvariant(sex[0]) + sex.Substring(1) + ")", label);
                bool bare = Bareback(h);
                if (GUI.Button(new Rect(inner.width - bw * 2f - u * 0.5f, y + row * 0.1f, bw, row * 0.8f), bare ? "Bareback" : "Saddle", button))
                {
                    RanchStore.SetInt(BareKey + Key(h), bare ? 0 : 1);
                    RanchStore.Flush();
                    tackAt = 0f;
                    Say(bare ? NameOf(h) + " is saddled up." : NameOf(h) + " goes bareback: just the bridle. Hold on tight.");
                }
                GUI.enabled = !bare;
                bool mart = Martingale(h);
                if (GUI.Button(new Rect(inner.width - bw, y + row * 0.1f, bw, row * 0.8f), bare ? "Martingale: needs the saddle" : mart ? "Martingale on" : "No martingale", button))
                {
                    RanchStore.SetInt(MartKey + Key(h), mart ? 0 : 1);
                    RanchStore.Flush();
                    tackAt = 0f;
                    Say(mart ? "Martingale off for " + NameOf(h) + "." : "A running martingale for " + NameOf(h) + ": it keeps the head from coming up too high.");
                }
                GUI.enabled = true;
                y += row * 1.05f;
            }
            GUI.EndScrollView();
            if (GUI.Button(new Rect(p.x + p.width * 0.36f, p.yMax - row * 1.1f, p.width * 0.28f, row * 0.85f), "Close", button)) tackOpen = false;
        }
    }
}
