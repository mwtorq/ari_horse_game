using System.Collections.Generic;
using Backlog;
using Ranch;
using UnityEngine;

namespace Market
{
    /// <summary>
    /// The family page of a horse (B1532; user, Dec 26, 2026: "Keep track of lineage"), opened with Family in the
    /// Horses list: its mother and father, all four grandparents, and every foal it has had here. A relative's name
    /// is a button that opens that horse's own page. Backlog.Lineage keeps the records, sold horses too.
    /// </summary>
    public partial class HorseList
    {
        Lineage.Kin family, dam, sire;
        readonly Lineage.Kin[] grand = new Lineage.Kin[4];      // the mother's mother and father, the father's mother and father
        List<Lineage.Kin> children = new List<Lineage.Kin>();
        RanchHorse familyHorse;
        string familyNote = "";
        int childPage;
        GUIStyle nameButton;

        readonly Stack<string> familyFrom = new Stack<string>();       // the horses whose family pages lead to this one

        void OpenFamily(string key)
        {
            var k = Lineage.Find(key);
            if (k == null) return;
            family = k;
            confirm = null;
            childPage = 0;
            dam = Lineage.Find(k.dam);
            sire = Lineage.Find(k.sire);
            grand[0] = dam != null ? Lineage.Find(dam.dam) : null;
            grand[1] = dam != null ? Lineage.Find(dam.sire) : null;
            grand[2] = sire != null ? Lineage.Find(sire.dam) : null;
            grand[3] = sire != null ? Lineage.Find(sire.sire) : null;
            children = Lineage.Children(key);
            familyHorse = Lineage.Horse(key);
            var marks = FoalMarks.Of(familyHorse);
            string white = marks != null ? marks.Words() : "";
            bool born = dam != null || sire != null;
            familyNote = Cap(k.What) + (white.Length > 0 ? ", with " + white : "") + ". "
                + (Lineage.IsStud(key) ? "One of Juan's studs." : HorseLedger.Sold(key) ? "Sold." + (born ? " Born here on day " + k.day + "." : "")
                : born ? "Born here on day " + k.day + "." : familyHorse != null ? HorseLedger.How(familyHorse) + ", so its line begins here." : "Its line begins here.");
            string foal = Breeding.FoalWords(familyHorse);
            if (foal != null) familyNote += " " + foal + ".";
        }

        /// <summary>Opens a horse's family page for an editor still.</summary>
        public void FamilyForStill(string key) { ForStill(true); OpenFamily(key); }

        static float Tall(GUIStyle s, string text, float w, float least) => Mathf.Max(least, s.CalcHeight(new GUIContent(text ?? ""), w));

        static string NameOf(Lineage.Kin k) => Cap(string.IsNullOrEmpty(k.name) ? "a horse" : k.name);

        /// <summary>How tall a relative is with its words wrapped to this width, so nothing lands on the next one (B1791).</summary>
        float RelativeTall(float w, int u, string who, Lineage.Kin k, bool opens)
        {
            float h = Tall(small, who, w, u * 1.3f);
            if (k == null) return h + u * 1.5f;
            return h + (opens ? u * 2.1f : Tall(label, NameOf(k), w, u * 1.4f)) + Tall(small, Cap(k.What ?? ""), w, u * 1.2f) + u * 0.3f;
        }

        /// <summary>One relative: who it is to this horse, its name (a button to its own page) and its breed and coat.</summary>
        bool Relative(Rect r, int u, string who, Lineage.Kin k, bool opens)
        {
            float y = r.y;
            float whoH = Tall(small, who, r.width, u * 1.3f);
            RanchHud.Label(new Rect(r.x, y, r.width, whoH), who, small);
            y += whoH;
            if (k == null)
            {
                RanchHud.Label(new Rect(r.x, y, r.width, u * 1.5f), "not known", small);
                return false;
            }
            bool hit = false;
            string name = NameOf(k);
            if (opens) { hit = RanchHud.Button(new Rect(r.x, y, r.width, u * 2f), name, nameButton); y += u * 2.1f; }
            else { float nameH = Tall(label, name, r.width, u * 1.4f); RanchHud.Label(new Rect(r.x, y, r.width, nameH), name, label); y += nameH; }
            RanchHud.Label(new Rect(r.x, y, r.width, Mathf.Max(u * 1.2f, r.yMax - y)), Cap(k.What ?? ""), small);
            return hit;
        }

        string FoalWho(Lineage.Kin k)
        {
            bool ours = family.key == k.sire;
            var other = Lineage.Find(ours ? k.dam : k.sire);
            return Cap(k.sex) + (other != null ? (ours ? " from " : " by ") + other.name : "");
        }

        void Family(Rect p, int u, float pad)
        {
            nameButton ??= new GUIStyle(button) { wordWrap = false, clipping = TextClipping.Clip };
            nameButton.fontSize = Mathf.RoundToInt(u * 0.95f);
            string open = null;
            float x = p.x + pad, w = p.width - pad * 2f, y = p.y + pad, foot = u * 3.4f;
            RanchHud.Label(new Rect(p.x, y, p.width, u * 1.8f), Cap(family.name) + ": family", title);
            y += u * 2f;

            float pic = familyHorse != null ? u * 4f : 0f;
            if (pic > 0f) Economy.Portraits.Draw(new Rect(x, y, pic, pic), Economy.Portraits.For(familyHorse));
            float tx = x + (pic > 0f ? pic + pad : 0f), tw = p.xMax - pad - tx;
            float noteH = Tall(small, familyNote, tw, 0f);
            RanchHud.Label(new Rect(tx, y, tw, noteH), familyNote, small);
            y += Mathf.Max(pic > 0f ? u * 4.4f : u * 1.6f, noteH + u * 0.4f);

            // Mother on the left, father on the right, each with its own parents beneath.
            float half = (w - pad) / 2f, cell = u * (RanchHud.Narrow ? 6.4f : 4.9f), small4 = u * (RanchHud.Narrow ? 5.6f : 4.1f);
            float q = (half - pad * 0.5f) / 2f;
            for (int i = 0; i < 2; i++)
            {
                var parent = i == 0 ? dam : sire;
                cell = Mathf.Max(cell, RelativeTall(half, u, i == 0 ? "Mother" : "Father", parent, parent != null));
                if (parent != null) for (int j = 0; j < 2; j++) small4 = Mathf.Max(small4, RelativeTall(q, u, "Grandmother", grand[i * 2 + j], false));
            }
            for (int i = 0; i < 2; i++)
            {
                float cx = x + i * (half + pad);
                var parent = i == 0 ? dam : sire;
                if (Relative(new Rect(cx, y, half, cell), u, i == 0 ? "Mother" : "Father", parent, parent != null)) open = parent.key;
                if (parent == null) continue;
                for (int j = 0; j < 2; j++)
                    Relative(new Rect(cx + j * (q + pad * 0.5f), y + cell, q, small4), u, j == 0 ? "Grandmother" : "Grandfather", grand[i * 2 + j], false);
            }
            y += cell + (dam != null || sire != null ? small4 : 0f) + u * 0.3f;
            GUI.color = new Color(1f, 1f, 1f, 0.18f);
            RanchHud.Shape(new Rect(x, y - u * 0.15f, w, 1f), Texture2D.whiteTexture);
            GUI.color = Color.white;

            RanchHud.Label(new Rect(x, y, w, u * 1.5f), children.Count == 0 ? "No foals born here yet." : "Foals (" + children.Count + ")", label);
            y += u * 1.6f;
            int cols = RanchHud.Narrow ? 2 : 4;
            float cw = (w - pad * (cols - 1)) / cols, ch = u * (RanchHud.Narrow ? 6.6f : 5.6f);
            foreach (var k in children) ch = Mathf.Max(ch, RelativeTall(cw, u, FoalWho(k), k, true));
            int rowsFit = Mathf.Max(1, Mathf.FloorToInt((p.yMax - foot - y) / ch)), per = rowsFit * cols;
            int pages = Mathf.Max(1, (children.Count + per - 1) / per);
            childPage = Mathf.Clamp(childPage, 0, pages - 1);
            for (int i = childPage * per; i < children.Count && i < (childPage + 1) * per; i++)
            {
                int at = i - childPage * per;
                var k = children[i];
                string who = FoalWho(k);
                if (Relative(new Rect(x + at % cols * (cw + pad), y + at / cols * ch, cw, ch - u * 0.3f), u, who, k, true)) open = k.key;
            }

            float by = p.yMax - u * 3f, bh = u * 2.4f, bw = p.width * 0.22f;
            if (pages > 1 && RanchHud.Button(new Rect(p.xMax - pad - bw, by, bw, bh), "More foals", button)) childPage = (childPage + 1) % pages;
            if (RanchHud.Button(new Rect(p.x + (p.width - bw) / 2f, by, bw, bh), "Close", button))
            {
                // Back to the horse whose family this one was opened from, or to the Horses list (B1834).
                family = null;
                if (familyFrom.Count > 0) { string back = familyFrom.Pop(); OpenFamily(back); }
                else Refresh();
                return;
            }
            if (open != null && open != family.key) { familyFrom.Push(family.key); OpenFamily(open); }
        }
    }
}
