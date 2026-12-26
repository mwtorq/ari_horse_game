using System.Collections.Generic;
using UnityEngine;

namespace HorseChapter.UiLook
{
    /// <summary>
    /// What a person says, as a short speech bubble (B701; user, Dec 23 2026: "when talking to someone, it should be
    /// a blurb-style bubble with the words, not a wall of text"). A rounded cream bubble sits over the speaker's head
    /// with a tail pointing at them (or low on the screen when they are out of view), the speaker's name on a tag,
    /// and at most two lines at a time; a longer speech is split into pages at sentence ends, and a tap on the
    /// bubble shows the next page. Same drawing on iPhone, iPad and Android.
    /// </summary>
    public sealed class SpeechBubble
    {
        public const int MaxLines = 2;

        readonly List<string> pages = new List<string>();
        string source, footer;
        int page;
        float pagedWidth = -1f;
        public Rect Area { get; private set; }

        /// <summary>Most lines on one page. 0 = no limit: the whole statement shows at once and the bubble grows to
        /// fit it (user, Dec 24 2026: "It should adjust size based on the statement"). Set before Say.</summary>
        public int LineLimit = MaxLines;
        /// <summary>With no head to sit over: true puts the bubble along the top or the bottom edge of the screen,
        /// whichever covers less of KeepClear (a story scene, where the middle of the picture matters).</summary>
        public bool DockToEdge;
        /// <summary>Screen areas (GUI pixels, top-left origin) an edge-docked bubble should stay off.</summary>
        public readonly List<Rect> KeepClear = new List<Rect>();
        /// <summary>Extra room to leave at the top and bottom edge when docked (for a button there).</summary>
        public float TopInset, BottomInset;

        int Limit => LineLimit > 0 ? LineLimit : int.MaxValue;

        // The safe area, or the whole screen where none is reported (an empty rect in some editor runs).
        static Rect Safe()
        {
            Rect s = GameScreen.safeArea;
            return s.width >= 1f && s.height >= 1f ? s : new Rect(0f, 0f, GameScreen.width, GameScreen.height);
        }

        static float Overlap(Rect a, Rect b)
        {
            float w = Mathf.Min(a.xMax, b.xMax) - Mathf.Max(a.xMin, b.xMin), h = Mathf.Min(a.yMax, b.yMax) - Mathf.Max(a.yMin, b.yMin);
            return w > 0f && h > 0f ? w * h : 0f;
        }

        /// <summary>True while more pages wait behind the one on show.</summary>
        public bool More => page < pages.Count - 1;
        public bool OnLastPage => !More;

        static Texture2D body, tail, tag, arrow;
        static GUIStyle text, name, foot, bodyStyle, tagStyle;

        /// <summary>Starts a new speech (page 1). footer is a short line under the last page, such as a reward.</summary>
        public void Say(string words, string footerLine = "")
        {
            source = words ?? "";
            footer = footerLine ?? "";
            page = 0;
            pagedWidth = -1f;
        }

        /// <summary>Shows the next page; returns false when there was none.</summary>
        public bool Next()
        {
            if (!More) return false;
            page++;
            return true;
        }

        /// <summary>Draws the bubble. head is the speaker's head in the world, or null for the low screen spot.
        /// Returns true on a tap on the bubble (the caller pages on or closes).</summary>
        public bool Draw(string speaker, Vector3? head, int unit)
        {
            Styles(unit);
            float u = unit;
            bool docked = DockToEdge && !head.HasValue;
            float w = docked ? Mathf.Min(Safe().width * 0.84f, u * 46f) : Mathf.Min(GameScreen.width * 0.64f, u * 36f);
            float pad = u * 1.0f;
            float inner = w - pad * 2f;
            if (!Mathf.Approximately(inner, pagedWidth)) Paginate(inner);

            string words = pages.Count > 0 ? pages[Mathf.Clamp(page, 0, pages.Count - 1)] : "";
            float lineH = text.lineHeight > 0 ? text.lineHeight : u * 1.4f;
            if (docked)
            {
                // Sized to the statement: a short one gets a narrow bubble, a long one the full width and more lines.
                float oneLine = text.CalcSize(new GUIContent(words)).x + 2f;
                float least = Mathf.Max(u * 9f, string.IsNullOrEmpty(speaker) ? 0f : name.CalcSize(new GUIContent(speaker)).x + u * 3.4f);
                if (oneLine < inner) { inner = Mathf.Max(oneLine, least); w = inner + pad * 2f; }
            }
            float textH = Mathf.Max(lineH, text.CalcHeight(new GUIContent(words), inner));
            bool showFoot = OnLastPage && footer.Length > 0;
            float footH = showFoot ? foot.CalcHeight(new GUIContent(footer), inner) + u * 0.3f : 0f;
            float h = pad * 1.5f + textH + footH + pad * 0.9f;

            // Over the speaker's head when they are in view; else low and centered, clear of the riding buttons.
            float tailH = u * 1.1f;
            Vector2 tip = new Vector2(-1f, -1f);
            Rect r;
            var cam = Camera.main;
            Vector3 sp = Vector3.zero;
            bool onScreen = false;
            if (head.HasValue && cam != null)
            {
                sp = cam.WorldToScreenPoint(head.Value);
                onScreen = sp.z > 0.2f && sp.x > 0 && sp.x < GameScreen.width && sp.y > 0 && sp.y < GameScreen.height;
            }
            if (onScreen)
            {
                tip = new Vector2(sp.x, GameScreen.height - sp.y);
                float x = Mathf.Clamp(tip.x - w * 0.5f, u, GameScreen.width - w - u);
                float y = Mathf.Clamp(tip.y - tailH - h, u * 3f, GameScreen.height * 0.62f - h);
                r = new Rect(x, y, w, h);
                tip.y = Mathf.Max(tip.y, r.yMax + u * 0.4f);
            }
            else if (docked)
            {
                Rect safe = Safe();                                                 // bottom-left origin
                float x = safe.x + (safe.width - w) * 0.5f;
                var low = new Rect(x, GameScreen.height - safe.y - BottomInset - u * 0.8f - h, w, h);
                var high = new Rect(x, GameScreen.height - safe.yMax + TopInset + u * 1.9f, w, h);
                float lowCost = 0f, highCost = 0f;
                foreach (var k in KeepClear) { lowCost += Overlap(low, k); highCost += Overlap(high, k); }
                r = highCost < lowCost ? high : low;
            }
            else r = new Rect((GameScreen.width - w) * 0.5f, GameScreen.height * 0.6f - h, w, h);
            // Never over a button, such as the conversation's own Close (B1402): the bubble moves off it whole.
            r = HudSpace.Place(r);
            if (onScreen) tip.y = Mathf.Max(tip.y, r.yMax + u * 0.4f);
            Area = new Rect(r.x, r.y - u * 1.6f, r.width, r.height + u * 1.6f + (onScreen ? tailH : 0f));

            if (Event.current.type == EventType.Repaint)
            {
                // Soft shadow, then the bubble and its tail.
                var keep = GUI.color;
                GUI.color = new Color(0f, 0f, 0f, 0.22f);
                bodyStyle.Draw(new Rect(r.x + u * 0.15f, r.y + u * 0.25f, r.width, r.height), false, false, false, false);
                GUI.color = keep;
                bodyStyle.Draw(r, false, false, false, false);
                if (onScreen)
                {
                    float tx = Mathf.Clamp(tip.x, r.x + u * 2f, r.xMax - u * 2f);
                    float th = Mathf.Min(tailH, Mathf.Max(u * 0.5f, tip.y - r.yMax));
                    Ranch.RanchHud.Shape(new Rect(tx - u * 0.75f, r.yMax - 2f, u * 1.5f, th + 2f), tail);
                }
            }

            // Name tag over the top-left corner.
            if (!string.IsNullOrEmpty(speaker))
            {
                float nw = name.CalcSize(new GUIContent(speaker)).x + u * 1.6f;
                var nr = new Rect(r.x + u * 0.9f, r.y - u * 1.05f, Mathf.Min(nw, r.width - u * 1.8f), u * 2.0f);
                if (Event.current.type == EventType.Repaint) tagStyle.Draw(nr, false, false, false, false);
                Ranch.RanchHud.Label(nr, speaker, name);
            }

            Ranch.RanchHud.Label(new Rect(r.x + pad, r.y + pad * 1.15f, inner, textH), words, text);
            if (showFoot) Ranch.RanchHud.Label(new Rect(r.x + pad, r.y + pad * 1.15f + textH + u * 0.3f, inner, footH), footer, foot);
            if (More && Event.current.type == EventType.Repaint)
            {
                float a = u * 0.9f, bob = Mathf.Sin(Time.unscaledTime * 5f) * u * 0.12f;
                Ranch.RanchHud.Shape(new Rect(r.xMax - pad * 0.55f - a + bob, r.yMax - pad * 0.45f - a, a, a), arrow);
            }

            var e = Event.current;
            if (PcPlay.PcInput.Advance()) return true;                     // Space or Enter on a PC (B1701)
            if (e.type == EventType.MouseDown && Area.Contains(e.mousePosition)) { e.Use(); return true; }
            return false;
        }

        // Splits the speech into pages of at most two lines, breaking at sentence ends when it can.
        void Paginate(float width)
        {
            pagedWidth = width;
            pages.Clear();
            var units = new List<string>();
            foreach (var s in Sentences(source))
            {
                if (Lines(s, width) <= Limit) { units.Add(s); continue; }
                string cur = "";                                // a sentence too long for one page: break at words
                foreach (var word in s.Split(' '))
                {
                    string next = cur.Length == 0 ? word : cur + " " + word;
                    if (cur.Length > 0 && Lines(next, width) > Limit) { units.Add(cur); cur = word; }
                    else cur = next;
                }
                if (cur.Length > 0) units.Add(cur);
            }
            string pageText = "";
            foreach (var s in units)
            {
                string next = pageText.Length == 0 ? s : pageText + " " + s;
                if (pageText.Length > 0 && Lines(next, width) > Limit) { pages.Add(pageText); pageText = s; }
                else pageText = next;
            }
            if (pageText.Length > 0 || pages.Count == 0) pages.Add(pageText);
            page = Mathf.Clamp(page, 0, pages.Count - 1);
        }

        static int Lines(string s, float width)
        {
            float lh = text.lineHeight > 0 ? text.lineHeight : 16f;
            return Mathf.RoundToInt(text.CalcHeight(new GUIContent(s), width) / lh);
        }

        static IEnumerable<string> Sentences(string s)
        {
            int start = 0;
            for (int i = 0; i < s.Length; i++)
            {
                char c = s[i];
                if ((c == '.' || c == '!' || c == '?') && (i + 1 == s.Length || s[i + 1] == ' '))
                {
                    yield return s.Substring(start, i + 1 - start).Trim();
                    start = i + 1;
                }
            }
            if (start < s.Length && s.Substring(start).Trim().Length > 0) yield return s.Substring(start).Trim();
        }

        static int styledFor = -1;

        static void Styles(int unit)
        {
            if (tail == null)
            {
                tail = Triangle(48, 32, new Color32(250, 244, 230, 255), new Color32(120, 92, 62, 255), true);
                arrow = Triangle(32, 32, new Color32(150, 92, 52, 255), new Color32(150, 92, 52, 255), false);
            }
            if (body == null || styledFor != unit)
            {
                // Corners sized to the text, drawn 9-slice so they stay round at any bubble size.
                if (body != null) { Object.Destroy(body); Object.Destroy(tag); }
                int br = Mathf.Max(8, Mathf.RoundToInt(unit * 1.1f)), tr = Mathf.Max(6, Mathf.RoundToInt(unit * 0.95f));
                body = Rounded(br * 2 + 8, br * 2 + 8, br, new Color32(250, 244, 230, 255), new Color32(120, 92, 62, 255), Mathf.Max(2f, unit * 0.14f));
                tag = Rounded(tr * 2 + 8, tr * 2 + 2, tr, new Color32(92, 56, 30, 255), new Color32(60, 34, 18, 255), Mathf.Max(1.5f, unit * 0.1f));
                bodyStyle = new GUIStyle { border = new RectOffset(br + 1, br + 1, br + 1, br + 1) };
                bodyStyle.normal.background = body;
                tagStyle = new GUIStyle { border = new RectOffset(tr + 1, tr + 1, tr, tr) };
                tagStyle.normal.background = tag;
                text = null;
            }
            if (text == null || styledFor != unit)
            {
                styledFor = unit;
                text = new GUIStyle(GUI.skin.label) { wordWrap = true, alignment = TextAnchor.UpperLeft, fontSize = Mathf.RoundToInt(unit * 1.2f), padding = new RectOffset(0, 0, 0, 0) };
                text.normal.textColor = new Color32(48, 34, 22, 255);
                name = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, fontSize = Mathf.RoundToInt(unit * 1.0f), clipping = TextClipping.Clip };
                name.normal.textColor = new Color32(252, 244, 228, 255);
                foot = new GUIStyle(GUI.skin.label) { wordWrap = true, alignment = TextAnchor.UpperLeft, fontStyle = FontStyle.Bold, fontSize = Mathf.RoundToInt(unit * 1.0f) };
                foot.normal.textColor = new Color32(30, 92, 56, 255);
            }
        }

        // A smooth rounded rectangle with an outline, 4x4 supersampled.
        static Texture2D Rounded(int w, int h, float radius, Color32 fill, Color32 edge, float edgeW)
        {
            var t = new Texture2D(w, h, TextureFormat.RGBA32, false) { wrapMode = TextureWrapMode.Clamp, filterMode = FilterMode.Bilinear, hideFlags = HideFlags.HideAndDontSave };
            var px = new Color32[w * h];
            for (int y = 0; y < h; y++)
                for (int x = 0; x < w; x++)
                {
                    float cover = 0f, inside = 0f;
                    for (int sy = 0; sy < 4; sy++)
                        for (int sx = 0; sx < 4; sx++)
                        {
                            float fx = x + (sx + 0.5f) / 4f, fy = y + (sy + 0.5f) / 4f;
                            float d = RoundDist(fx, fy, w, h, radius);
                            if (d <= 0f) cover += 1f / 16f;
                            if (d <= -edgeW) inside += 1f / 16f;
                        }
                    var c = Color32.Lerp(edge, fill, cover > 0f ? inside / cover : 0f);
                    c.a = (byte)(cover * 255f);
                    px[y * w + x] = c;
                }
            t.SetPixels32(px);
            t.Apply();
            return t;
        }

        static float RoundDist(float x, float y, float w, float h, float r)
        {
            float qx = Mathf.Abs(x - w * 0.5f) - (w * 0.5f - r), qy = Mathf.Abs(y - h * 0.5f) - (h * 0.5f - r);
            float ox = Mathf.Max(qx, 0f), oy = Mathf.Max(qy, 0f);
            return Mathf.Sqrt(ox * ox + oy * oy) + Mathf.Min(Mathf.Max(qx, qy), 0f) - r;
        }

        // A downward tail (down = true) or a right-pointing arrow, with an outline on its slanted sides.
        static Texture2D Triangle(int w, int h, Color32 fill, Color32 edge, bool down)
        {
            var t = new Texture2D(w, h, TextureFormat.RGBA32, false) { wrapMode = TextureWrapMode.Clamp, filterMode = FilterMode.Bilinear, hideFlags = HideFlags.HideAndDontSave };
            var px = new Color32[w * h];
            for (int y = 0; y < h; y++)
                for (int x = 0; x < w; x++)
                {
                    float cover = 0f, inside = 0f;
                    for (int s = 0; s < 16; s++)
                    {
                        float fx = (x + (s % 4 + 0.5f) / 4f) / w, fy = (y + (s / 4 + 0.5f) / 4f) / h;    // fy 0 = bottom row
                        float half, edgeDist;
                        if (down) { half = 0.5f * fy; edgeDist = half - Mathf.Abs(fx - 0.5f); }   // wide at the top (bubble), point at the bottom
                        else { half = 0.5f * (1f - fx); edgeDist = half - Mathf.Abs(fy - 0.5f); }
                        if (edgeDist >= 0f) cover += 1f / 16f;
                        if (edgeDist >= 0.07f) inside += 1f / 16f;
                    }
                    var c = Color32.Lerp(edge, fill, cover > 0f ? inside / cover : 0f);
                    c.a = (byte)(cover * 255f);
                    px[y * w + x] = c;
                }
            t.SetPixels32(px);
            t.Apply();
            return t;
        }
    }
}
