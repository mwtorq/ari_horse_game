using Ranch;
using UnityEngine;

namespace Economy
{
    /// <summary>
    /// Picture cards for the shop screens (backlog B426): instead of rows of words, each thing for sale is a card
    /// with its picture on top, its name and a short line under it, and one button. Used by the item shops
    /// (Store), Rosa's horse sales, Juan's breeding barn and the ribbons in the bag. A screen lays its cards out
    /// with Cell and turns pages with Pager.
    /// </summary>
    public static class Cards
    {
        static GUIStyle head, body, button;

        static void Styles(int u)
        {
            if (head == null)
            {
                head = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
                body = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.UpperCenter, wordWrap = true };
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
            }
            head.fontSize = Mathf.RoundToInt(u * 0.95f);
            body.fontSize = Mathf.RoundToInt(u * 0.78f);
            button.fontSize = Mathf.RoundToInt(u * 0.95f);
        }

        /// <summary>How many cards go side by side and how many rows, for small cards (items) or large ones (horses).</summary>
        public static void Layout(bool large, out int cols, out int rows)
        {
            bool narrow = RanchHud.Narrow;
            if (large) { cols = narrow ? 2 : 4; rows = narrow ? 2 : 1; }
            else { cols = narrow ? 3 : 5; rows = narrow ? 3 : 2; }
        }

        /// <summary>As Layout for small cards, but a short screen (a phone on its side) shows a short list in one row of taller
        /// cards: with two rows there the price buttons were thinner than their words.</summary>
        public static void Layout(Rect area, int count, int u, out int cols, out int rows)
        {
            Layout(false, out cols, out rows);
            while (rows > 1 && count <= cols * (rows - 1) && area.height / rows < u * 8f) rows--;
        }

        /// <summary>A card's button is a fifth of the card, and never thinner than its words.</summary>
        static float ButtonHeight(Rect r, int u) => Mathf.Max(Mathf.Min(u * 2.1f, r.height * 0.2f), Mathf.Min(u * 1.5f, r.height * 0.3f));

        /// <summary>The place of card i (0 is top left) in an area cut into cols by rows.</summary>
        public static Rect Cell(Rect area, int i, int cols, int rows)
        {
            float gap = Mathf.Max(4f, area.width * 0.012f);
            float w = (area.width - gap * (cols - 1)) / cols, h = (area.height - gap * (rows - 1)) / rows;
            return new Rect(area.x + (i % cols) * (w + gap), area.y + (i / cols) * (h + gap), w, h);
        }

        /// <summary>The part of a card its picture takes, for tapping it: clear of the name and the button, so no words
        /// sit on a button (B1402). Pass the same line and button text as Draw.</summary>
        public static Rect Picture(Rect r, string line, string btn, int u)
        {
            float pad = Mathf.Max(3f, u * 0.25f);
            float bh = string.IsNullOrEmpty(btn) ? 0f : ButtonHeight(r, u);
            float th = Mathf.Min(u * 1.35f, r.height * 0.14f);
            float lh = string.IsNullOrEmpty(line) ? 0f : Mathf.Min(u * 2.3f, r.height * 0.22f);
            return new Rect(r.x, r.y, r.width, r.height - bh - th - lh - pad * 3f);
        }

        /// <summary>Draws one card. Returns true when its button is pressed. With no button text the card has none.</summary>
        public static bool Draw(Rect r, Texture pic, string title, string line, string btn, bool enabled, int u)
        {
            Styles(u);
            GUI.color = new Color(1f, 1f, 1f, 0.08f);
            Ranch.RanchHud.Shape(r, Texture2D.whiteTexture);
            GUI.color = Color.white;
            float pad = Mathf.Max(3f, u * 0.25f);
            float bh = string.IsNullOrEmpty(btn) ? 0f : ButtonHeight(r, u);
            float th = Mathf.Min(u * 1.35f, r.height * 0.14f);
            float lh = string.IsNullOrEmpty(line) ? 0f : Mathf.Min(u * 2.3f, r.height * 0.22f);
            float ph = r.height - bh - th - lh - pad * 4f;
            float side = Mathf.Min(ph, r.width - pad * 2f);
            var pr = new Rect(r.x + (r.width - side) / 2f, r.y + pad + (ph - side) / 2f, side, side);
            if (pic != null) Ranch.RanchHud.Shape(pr, pic, ScaleMode.ScaleToFit);
            else { GUI.color = new Color(1f, 1f, 1f, 0.08f); Ranch.RanchHud.Shape(pr, Texture2D.whiteTexture); GUI.color = Color.white; }
            float y = r.y + pad * 2f + ph;
            RanchHud.Label(new Rect(r.x + pad, y, r.width - pad * 2f, th), title, head);
            y += th;
            if (lh > 0f) RanchHud.Label(new Rect(r.x + pad, y, r.width - pad * 2f, lh), line, body);
            if (bh <= 0f) return false;
            bool was = GUI.enabled;
            GUI.enabled = was && enabled;
            bool hit = RanchHud.Button(new Rect(r.x + pad, r.yMax - pad - bh, r.width - pad * 2f, bh), btn, button);
            GUI.enabled = was;
            return hit;
        }

        /// <summary>"Back / page 2 of 3 / More" in a strip; changes page when pressed. Draws nothing for one page.</summary>
        public static void Pager(Rect strip, ref int page, int count, int perPage, int u)
        {
            Styles(u);
            int pages = Mathf.Max(1, (count + perPage - 1) / perPage);
            page = Mathf.Clamp(page, 0, pages - 1);
            if (pages <= 1) return;
            float w = strip.width * 0.24f;
            bool was = GUI.enabled;
            GUI.enabled = was && page > 0;
            if (RanchHud.Button(new Rect(strip.x, strip.y, w, strip.height), "< Before", button)) page--;
            GUI.enabled = was && page < pages - 1;
            if (RanchHud.Button(new Rect(strip.xMax - w, strip.y, w, strip.height), "More >", button)) page++;
            GUI.enabled = was;
            RanchHud.Label(new Rect(strip.x + w, strip.y, strip.width - w * 2f, strip.height), $"Page {page + 1} of {pages}", head);
        }
    }
}
