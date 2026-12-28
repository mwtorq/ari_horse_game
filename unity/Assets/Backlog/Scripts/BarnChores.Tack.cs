using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Backlog
{
    /// <summary>
    /// The tack room (backlog B263, B264, B267; older asks B37 "tack room / bareback", B72 "English starter tack:
    /// saddle, bridle, martingale", and the user's "Need to be able to buy and use all tack, incl saddles and
    /// bridles"). Tack is bought at Gary's Tack Shop in town (RanchShop items tack_*); once bought, any of your
    /// horses can wear it. In the tack room on foot, the Tack button opens a list of your horses: for each, the
    /// saddle (Western, English or bareback), the bridle (Western, English or just the halter), the English saddle's
    /// pad colour, and a running martingale. A horse in just a halter can be led but not ridden. Every ranch comes
    /// with the Western saddle, Western bridle and a halter; if you picked English tack in the creator you also get
    /// the English saddle, English bridle and martingale, and your starter horse wears them.
    /// The Western saddle lies on a woven blanket; with the English saddle come front boots (B1596).
    /// The English saddle, pads, English bridle, boots, blanket and halter are meshes the scene builder put on each horse
    /// (children named "Tack_..."); the Western saddle and bridle are the horse model's own.
    /// </summary>
    public partial class BarnChores
    {
        const string BareKey = "tack_bareback_", MartKey = "tack_martingale_", SaddleKey = "tack_saddle_", BridleKey = "tack_bridle_", PadKey = "tack_pad_";
        static readonly string[] PadColours = { "white", "navy", "burgundy" };

        class Tack
        {
            public RanchHorse horse;
            public GameObject westernSaddle, westernBridle, englishSaddle, englishBridle, englishBands, halter, martingale, blanket, boots;
            public readonly Dictionary<string, GameObject> pads = new Dictionary<string, GameObject>();
            public bool seatKnown;
            public Vector3 seatBase;
        }
        /// <summary>How much lower the rider sits without the Western saddle's tree and padding. The English saddle's
        /// seat is as high as the Western one's.</summary>
        const float BarebackDrop = 0.07f, EnglishDrop = 0f;

        readonly List<Tack> tack = new List<Tack>();
        int tackRoster = -1;
        float tackAt;
        bool tackOpen, inTack;
        Vector2 tackScroll;

        bool TackOpen => tackOpen;

        void StartTack()
        {
            CollectTack();
            RanchPlayer.RefuseRide -= RefuseRide;
            RanchPlayer.RefuseRide += RefuseRide;
            GiveKit();
        }

        static string RefuseRide(RanchHorse h)
        {
            if (h == null || !h.Tamed || h.gameObject.name.StartsWith("MerHorse") || Bridle(h) != "halter") return null;
            string who = h.Needs != null ? h.Needs.displayName : "This horse";
            return who + " is only in a halter. Put a bridle on in the tack room to ride.";
        }

        static bool EnglishStarter(RanchHorse h)
        {
            var look = Creator.PlayerLook.Instance;
            return look != null && h != null && look.Starter == h && EnglishPicked;
        }

        static bool EnglishPicked => Creator.CreatorLook.Get("tackStyle", "western") == "english";

        /// <summary>The tack every ranch starts with, plus the English set for riders who picked English tack.</summary>
        static void GiveKit()
        {
            bool changed = false;
            if (RanchStore.GetInt("tack_kit", 0) != 1)
            {
                foreach (var id in new[] { "tack_saddle_western", "tack_bridle_western", "tack_halter" })
                    if (RanchWallet.Count(id) == 0) RanchWallet.Add(id, 1);
                RanchStore.SetInt("tack_kit", 1);
                changed = true;
            }
            if (EnglishPicked && RanchStore.GetInt("tack_kit_english", 0) != 1)
            {
                foreach (var id in new[] { "tack_saddle_english", "tack_bridle_english", "tack_martingale" })
                    if (RanchWallet.Count(id) == 0) RanchWallet.Add(id, 1);
                RanchStore.SetInt("tack_kit_english", 1);
                changed = true;
            }
            if (changed) RanchStore.Flush();
        }

        static bool Owns(string id) => RanchWallet.Count(id) > 0;

        void CollectTack()
        {
            var had = new Dictionary<RanchHorse, Tack>();
            foreach (var t in tack) if (t.horse != null) had[t.horse] = t;
            tack.Clear();
            tackRoster = RanchHorse.Roster;
            foreach (var h in FindObjectsByType<RanchHorse>(FindObjectsSortMode.None))
            {
                if (h == null) continue;
                var t = Find(h);
                // The seat's own height is kept: read again, it would have a bareback horse's drop in it already.
                if (had.TryGetValue(h, out var old) && old.seatKnown && h != newSeat) { t.seatKnown = true; t.seatBase = old.seatBase; }
                tack.Add(t);
            }
        }

        static RanchHorse newSeat;

        /// <summary>The horse's body changed (the creator's breed pick): its seat height is read again.</summary>
        public static void NewSeat(RanchHorse h)
        {
            newSeat = h;
            foreach (var c in FindObjectsByType<BarnChores>(FindObjectsSortMode.None)) c.tackRoster = -1;
        }

        static Tack Find(RanchHorse h)
        {
            var t = new Tack { horse = h };
            Renderer best = null, second = null;
            int bestVerts = 0, secondVerts = 0;
            foreach (var r in h.GetComponentsInChildren<Renderer>(true))
            {
                string n = r.gameObject.name;
                if (n == "Martingale") { t.martingale = r.gameObject; continue; }
                if (n == "Tack_SaddleEnglish") { t.englishSaddle = r.gameObject; continue; }
                if (n == "Tack_BridleEnglish") { t.englishBridle = r.gameObject; continue; }
                if (n == "Tack_BridleEnglishBands") { t.englishBands = r.gameObject; continue; }
                if (n == "Tack_Halter") { t.halter = r.gameObject; continue; }
                if (n == "Tack_Blanket") { t.blanket = r.gameObject; continue; }
                if (n == "Tack_BootsEnglish") { t.boots = r.gameObject; continue; }
                if (n.StartsWith("Tack_Pad_")) { t.pads[n.Substring(9)] = r.gameObject; continue; }
                if (n.StartsWith("Tack_") || !AllTack(r)) continue;
                var smr = r as SkinnedMeshRenderer;
                var mf = r.GetComponent<MeshFilter>();
                var mesh = smr != null ? smr.sharedMesh : mf != null ? mf.sharedMesh : null;
                int v = mesh != null ? mesh.vertexCount : 0;
                if (v > bestVerts) { second = best; secondVerts = bestVerts; best = r; bestVerts = v; }
                else if (v > secondVerts) { second = r; secondVerts = v; }
            }
            // The saddle is the biggest of the model's own tack meshes (saddle, girth and stirrups); the bridle is next.
            if (best != null) t.westernSaddle = best.gameObject;
            if (second != null) t.westernBridle = second.gameObject;
            return t;
        }

        /// <summary>Shows one saddle ("western", "english", "none") with what goes under it, and one bridle
        /// ("western", "english", "halter", or "none"). True when the English saddle is on.</summary>
        static bool Wear(Tack t, string saddle, string bridle, string pad, bool martingale)
        {
            bool english = saddle == "english" && t.englishSaddle != null;
            bool western = saddle == "western" || (saddle == "english" && t.englishSaddle == null);
            Show(t.westernSaddle, western);
            Show(t.blanket, western);
            Show(t.englishSaddle, english);
            Show(t.boots, english);
            foreach (var kv in t.pads) Show(kv.Value, english && kv.Key == pad);
            bool engBridle = bridle == "english" && t.englishBridle != null;
            Show(t.westernBridle, bridle == "western" || (bridle == "english" && t.englishBridle == null));
            Show(t.englishBridle, engBridle);
            Show(t.englishBands, engBridle);
            Show(t.halter, bridle == "halter");
            Show(t.martingale, martingale && saddle != "none" && bridle != "halter");
            MatchMartingale(t, engBridle);
            return english;
        }

        static Material brownMartingale;

        /// <summary>The martingale's leather is the bridle's: black with the English one, brown with the Western one (B1788).</summary>
        static void MatchMartingale(Tack t, bool black)
        {
            var r = t.martingale != null ? t.martingale.GetComponent<Renderer>() : null;
            var bands = t.englishBands != null ? t.englishBands.GetComponent<Renderer>() : null;
            if (r == null || bands == null) return;
            var mats = r.sharedMaterials;
            if (mats.Length == 0 || mats[0] == null) return;
            if (mats[0].name.StartsWith("martingale_tack")) brownMartingale = mats[0];
            var want = black ? bands.sharedMaterial : brownMartingale;
            if (want == null || mats[0] == want) return;
            mats[0] = want;
            r.sharedMaterials = mats;
            if (black) r.SetPropertyBlock(null, 0); else Creator.PlayerLook.TintLeather(t.horse, r, 0);
        }

        /// <summary>Puts the whole Western or English set on a horse at once. The character creator shows the pick this
        /// way: the game's clock is stopped there, so UpdateTack doesn't run.</summary>
        public static void Dress(RanchHorse h, string style)
        {
            if (h != null) Wear(Find(h), style, style, "white", false);
        }

        /// <summary>All its own tack back on this moment, before the rider sits down on the saddle (user, Dec 28, 2026: "tack goes
        /// back on immediately if you ride from pasture", B1850).</summary>
        public static void TackUp(RanchHorse h)
        {
            if (h == null || !h.Tamed || h.gameObject.name.StartsWith("MerHorse") || Breeding.IsYoung(h)) return;
            Wear(Find(h), Saddle(h), Bridle(h), Pad(h), Martingale(h));
        }

        /// <summary>The creator's tack pick replaces what the tack room last put on that horse.</summary>
        public static void ForgetTack(RanchHorse h)
        {
            if (h == null) return;
            RanchStore.SetText(SaddleKey + Key(h), "");
            RanchStore.SetText(BridleKey + Key(h), "");
            RanchStore.SetInt(BareKey + Key(h), 0);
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

        /// <summary>"western", "english" or "none" (bareback).</summary>
        public static string Saddle(RanchHorse h)
        {
            if (h == null) return "western";
            string s = RanchStore.GetText(SaddleKey + Key(h), "");
            if (s == "") s = RanchStore.GetInt(BareKey + Key(h), 0) == 1 ? "none" : EnglishStarter(h) && Owns("tack_saddle_english") ? "english" : "western";
            if (s == "english" && !Owns("tack_saddle_english")) s = "western";
            if (s == "western" && !Owns("tack_saddle_western")) s = Owns("tack_saddle_english") ? "english" : "none";
            return s;
        }

        public static bool Bareback(RanchHorse h) => Saddle(h) == "none";

        /// <summary>"western", "english" or "halter".</summary>
        public static string Bridle(RanchHorse h)
        {
            if (h == null) return "western";
            string s = RanchStore.GetText(BridleKey + Key(h), "");
            if (s == "") s = EnglishStarter(h) && Owns("tack_bridle_english") ? "english" : "western";
            if (s == "english" && !Owns("tack_bridle_english")) s = "western";
            if (s == "western" && !Owns("tack_bridle_western")) s = Owns("tack_bridle_english") ? "english" : "halter";
            return s;
        }

        static string Pad(RanchHorse h)
        {
            string s = h != null ? RanchStore.GetText(PadKey + Key(h), "white") : "white";
            return s != "white" && !Owns("tack_pads") ? "white" : s;
        }

        public static bool Martingale(RanchHorse h)
        {
            // The martingale comes with every saddle, free ("martingales need to be free, but attached to saddle -
            // come with the saddle", user, Dec 22, 2026; B478): on unless taken off in the tack room.
            if (h == null) return false;
            return RanchStore.GetInt(MartKey + Key(h), 1) == 1;
        }

        static void Show(GameObject go, bool on) { if (go != null && go.activeSelf != on) go.SetActive(on); }

        void UpdateTack()
        {
            if (Time.time < tackAt) return;
            tackAt = Time.time + 0.5f;
            if (tackRoster != RanchHorse.Roster) { CollectTack(); newSeat = null; }
            if (EnglishPicked && RanchStore.GetInt("tack_kit_english", 0) != 1) GiveKit();
            inTack = !player.Riding && BarnGearRefs.Inside(gear.tackRoom, gear.tackHalf, Feet);
            if (!inTack) tackOpen = false;
            foreach (var t in tack)
            {
                if (t.horse == null || !t.horse.Tamed) continue;      // wild horses wear no tack (RanchHorse.SetTack)
                if (t.horse.gameObject.name.StartsWith("MerHorse")) continue;
                // A foal is yours from birth, so it counts as tame, but it wears nothing until it is grown (B1826).
                if (Breeding.IsYoung(t.horse)) { t.horse.SetTack(false); continue; }
                string saddle = Saddle(t.horse), bridle = Bridle(t.horse), pad = Pad(t.horse);
                // Out in the pasture it wears nothing (user, Dec 28, 2026: "yes, tack off in pasture", B1850).
                bool english = saddle == "english" && t.englishSaddle != null;
                if (t.horse.LooseAtGrass) Wear(t, "none", "none", pad, false);
                else Wear(t, saddle, bridle, pad, Martingale(t.horse));
                var seat = t.horse.seat;
                if (seat != null && !t.horse.Ridden)
                {
                    if (!t.seatKnown) { t.seatKnown = true; t.seatBase = seat.localPosition; }
                    float drop = saddle == "none" ? BarebackDrop : english ? EnglishDrop : 0f;
                    seat.localPosition = t.seatBase + Vector3.down * drop;
                }
            }
        }

        void TackButtons()
        {
            if (inTack && !hoseHeld && !pushing) Add("Tack", () => { tackOpen = true; tackScroll = Vector2.zero; });
        }

        static Rect TackPanelRect()
        {
            float w = Mathf.Min(Ranch.RanchHud.PanelWidth(0.86f), GameScreen.height * 1.6f), h = GameScreen.height * 0.74f;
            return Ranch.RanchHud.Centered(w, h);
        }

        static string Cap(string s) => string.IsNullOrEmpty(s) ? s : char.ToUpperInvariant(s[0]) + s.Substring(1);

        /// <summary>The next owned option after the current one.</summary>
        static string Next(string now, (string value, string item)[] options)
        {
            int at = System.Array.FindIndex(options, o => o.value == now);
            for (int k = 1; k <= options.Length; k++)
            {
                var o = options[(at + k + options.Length) % options.Length];
                if (o.item == null || Owns(o.item)) return o.value;
            }
            return now;
        }

        static readonly (string, string)[] SaddleOptions = { ("western", "tack_saddle_western"), ("english", "tack_saddle_english"), ("none", null) };
        static readonly (string, string)[] BridleOptions = { ("western", "tack_bridle_western"), ("english", "tack_bridle_english"), ("halter", "tack_halter") };

        void Changed(string line) { RanchStore.Flush(); tackAt = 0f; Say(line); }

        void DrawTackPanel(int u)
        {
            Rect p = TackPanelRect();
            GUI.color = new Color(0f, 0f, 0f, 0.8f);
            Ranch.RanchHud.Shape(p, Texture2D.whiteTexture);
            GUI.color = Color.white;
            float pad = u * 0.9f, row = u * 2.7f;
            Ranch.RanchHud.Label(new Rect(p.x, p.y + pad * 0.5f, p.width, u * 2f), "Tack room", title);
            var mine = new List<Tack>();
            foreach (var t in tack)
                if (t.horse != null && t.horse.Tamed && t.horse.Needs != null && !t.horse.gameObject.name.StartsWith("MerHorse") && !Breeding.IsYoung(t.horse)) mine.Add(t);
            mine.Sort((a, b) => string.Compare(NameOf(a.horse), NameOf(b.horse), System.StringComparison.Ordinal));
            var view = new Rect(p.x + pad, p.y + u * 2.8f, p.width - pad * 2f, p.height - u * 2.8f - row * 1.4f);
            float block = row * 2.15f;
            var inner = new Rect(0f, 0f, view.width, Mathf.Max(view.height, mine.Count * block + u));
            if (mine.Count == 0) Ranch.RanchHud.Label(view, "No horses of your own yet.", label);
            tackScroll = Ranch.RanchHud.BeginScroll(view, tackScroll, inner);
            float y = 0f, gap = u * 0.4f, bw = (inner.width - gap * 3f) / 4f;
            foreach (var t in mine)
            {
                var h = t.horse;
                string name = NameOf(h);
                Ranch.RanchHud.Label(new Rect(0f, y, inner.width, row * 0.9f), name + "  (" + Cap(HorseSex.Of(h)) + ")", label);
                float by = y + row * 0.95f, bh = row * 0.95f;
                string saddle = Saddle(h), bridle = Bridle(h);

                string sLabel = saddle == "none" ? "Bareback" : Cap(saddle) + " saddle";
                if (Ranch.RanchHud.Button(new Rect(0f, by, bw, bh), sLabel, button))
                {
                    string next = Next(saddle, SaddleOptions);
                    RanchStore.SetText(SaddleKey + Key(h), next);
                    RanchStore.SetInt(BareKey + Key(h), next == "none" ? 1 : 0);
                    Changed(next == "none" ? name + " goes bareback. Hold on tight." : name + " wears the " + next + " saddle.");
                }
                string bLabel = bridle == "halter" ? "Halter only" : Cap(bridle) + " bridle";
                if (Ranch.RanchHud.Button(new Rect(bw + gap, by, bw, bh), bLabel, button))
                {
                    string next = Next(bridle, BridleOptions);
                    RanchStore.SetText(BridleKey + Key(h), next);
                    Changed(next == "halter" ? name + " is in a halter: fine for leading, but put a bridle on to ride." : name + " wears the " + next + " bridle.");
                }
                GUI.enabled = saddle == "english";
                string padNow = Pad(h);
                if (Ranch.RanchHud.Button(new Rect((bw + gap) * 2f, by, bw, bh), saddle == "english" ? Cap(padNow) + " pad" : "Pad: English saddle", button))
                {
                    if (!Owns("tack_pads")) Say("Navy and burgundy pads are at Gary's Tack Shop.");
                    else
                    {
                        int k = System.Array.IndexOf(PadColours, padNow);
                        string next = PadColours[(k + 1) % PadColours.Length];
                        RanchStore.SetText(PadKey + Key(h), next);
                        Changed("A " + next + " pad for " + name + ".");
                    }
                }
                bool canMart = saddle != "none" && bridle != "halter";
                GUI.enabled = canMart;
                bool mart = Martingale(h);
                string mLabel = !canMart ? "Martingale: saddle and bridle" : mart ? "Martingale on" : "No martingale";
                if (Ranch.RanchHud.Button(new Rect((bw + gap) * 3f, by, bw, bh), mLabel, button))
                {
                    RanchStore.SetInt(MartKey + Key(h), mart ? 0 : 1);
                    Changed(mart ? "Martingale off for " + name + "." : "A running martingale for " + name + ": it keeps the head from coming up too high.");
                }
                GUI.enabled = true;
                y += block;
            }
            Ranch.RanchHud.EndScroll();
            Ranch.RanchHud.Label(new Rect(p.x + pad, p.yMax - row * 1.35f, p.width * 0.6f, row * 0.5f), "More tack at Gary's Tack Shop in Wild Oaks.", label);
            if (Ranch.RanchHud.Button(new Rect(p.x + p.width * 0.36f, p.yMax - row * 1.1f + row * 0.15f, p.width * 0.28f, row * 0.8f), "Close", button)) tackOpen = false;
        }
    }
}
