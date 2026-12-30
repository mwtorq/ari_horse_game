using System.Collections.Generic;
using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// Shared pieces of the on-screen controls (B323, B324: "too many words on the screen"). One small button in
    /// the top right corner (three dots) opens a short list for the things that are not needed every minute: Map,
    /// Tasks, Horses and the look setting. Other scripts ask <see cref="MenuOpen"/> and place their button with
    /// <see cref="MenuSlot"/>. Icons are drawn into small textures here, so no font has to carry arrow glyphs.
    /// </summary>
    public static class RanchHud
    {
        public static bool MenuOpen;

        static float H => Mathf.Max(30f, Ranch.RanchHud.ButtonBase * 0.075f);

        /// <summary>Top left (B430): the Menu and Bag buttons sit in the first row. Info that lives in the top left
        /// (the horse panel, the ranch repairs line) starts at this x and below this y, so it never covers them.</summary>
        public static float TopLeftX => GameScreen.safeArea.x + H * 0.5f;
        /// <summary>Top of the first row of buttons: under the notch or status area, never closer than half a button.</summary>
        public static float TopInset => Mathf.Max(GameScreen.height - GameScreen.safeArea.yMax, H * 0.5f);
        /// <summary>How far the bottom buttons stay up from the screen's edge (the home bar on a phone held upright).</summary>
        public static float BottomInset => GameScreen.safeArea.y;
        public static float TopLeftY => Mathf.Max(GameScreen.height - GameScreen.safeArea.yMax, H * 0.5f) + H * 1.3f;

        /// <summary>Set while the horse panel is on screen; the repairs line gives it the top-left spot.</summary>
        public static float HorsePanelUntil;
        /// <summary>Where the horse panel ends on screen, while it is up: status lines start below it.</summary>
        public static float HorsePanelBottom;

        /// <summary>The height that text sizes are worked out from (B416). On a wide screen it is the screen
        /// height, as before. On a narrow one (an iPad window, a split view, portrait) it follows the width
        /// instead, so words that were sized for a wide phone do not run into each other.</summary>
        public static int FontBase
        {
            get
            {
                // On a phone held upright the width alone would make the words too small to read, so they
                // keep a least size in real terms (from the screen's dots per inch), as far as the width allows.
                float byWidth = GameScreen.width * 0.62f;
                float dpi = GameScreen.dpi;
                if (dpi > 50f) byWidth = Mathf.Max(byWidth, Mathf.Min(dpi * 2.1f, GameScreen.width * 0.85f));
                return Mathf.Max(240, Mathf.Min(GameScreen.height, Mathf.RoundToInt(byWidth)));
            }
        }

        /// <summary>The height that button sizes are worked out from (B418): the screen height, or less when
        /// the screen is narrower than it is tall, so rows of buttons still fit side by side.</summary>
        public static float ButtonBase
        {
            get
            {
                float b = Mathf.Max(240f, Mathf.Min(GameScreen.height, GameScreen.width * 0.9f));
                // A phone held upright (user, Dec 24: the buttons and words were tiny): the width alone made every
                // button too small to tap or read, so buttons keep a least size in real terms, from the screen's
                // dots per inch (a HUD button about 0.25 inch tall), as far as the screen's height allows.
                // Tablets and sideways phones are already above it and do not change.
                float dpi = GameScreen.dpi;
                if (dpi > 50f && GameScreen.height > GameScreen.width * 1.2f)
                    b = Mathf.Max(b, Mathf.Min(dpi * 3.4f, GameScreen.height * 0.6f));
                return b;
            }
        }

        /// <summary>How wide a centered panel may be: its usual share of the screen, or nearly all of a narrow one.</summary>
        public static float PanelWidth(float share) => GameScreen.width * (Narrow ? Mathf.Max(share, 0.94f) : share);

        /// <summary>A panel of this size, centered on the screen but kept inside the area clear of the notch and the
        /// system bars, where it fits: on Android the Back, Home and Recents bar lies over the bottom of the game, so a
        /// centered tall page put its Close under the bar, where taps go to the phone (Memory's Close, build 2559).</summary>
        public static Rect Centered(float w, float h)
        {
            var s = GameScreen.safeArea;
            float top = GameScreen.height - s.yMax, bottom = GameScreen.height - s.y;
            float x = (GameScreen.width - w) * 0.5f, y = (GameScreen.height - h) * 0.5f;
            if (w <= s.width) x = Mathf.Clamp(x, s.x, s.xMax - w);
            if (h <= bottom - top) y = Mathf.Clamp(y, top, bottom - h);
            return new Rect(x, y, w, h);
        }

        /// <summary>The height a panel may take: the area clear of the notch and the system bars.</summary>
        public static float SafeHeight => GameScreen.safeArea.height;

        /// <summary>True when the screen is too narrow for the clock and the coins to share the top row.</summary>
        public static bool Narrow => GameScreen.width < GameScreen.height * 1.15f;

        // The coins and the time of day have one fixed place on every device and either way up (B451): top
        // center, coins first and the time right under them. They never move with what else is on screen. On a
        // narrow screen the top row belongs to the Menu and Bag buttons, so the pair sits right under that row.
        static float TopLine => Mathf.Max(13, FontBase / 30) * 1.35f;
        static float ClockLine => Mathf.Max(12, FontBase / 40) * 1.5f;

        /// <summary>Top edge of the coins line.</summary>
        public static float CoinsY => Narrow ? TopLeftY : Mathf.Max(GameScreen.height - GameScreen.safeArea.yMax, GameScreen.height * 0.012f) + 2f;

        /// <summary>Where the time of day is written: centered, right under the coins.</summary>
        public static Rect ClockRect => new Rect(GameScreen.width * 0.15f, CoinsY + TopLine, GameScreen.width * 0.7f, ClockLine);

        // Status lines (ranch repairs, an open championship, and on a narrow screen the clock and the coins)
        // are stacked: each asks for the next free row, as tall as its own wrapped text, so no two share a
        // place and none is cut off, whatever the size or shape of the screen. The stack starts again for
        // every pass over the screen.
        static int rowFrame = -1;
        static EventType rowEvent;
        static float rowY;
        static readonly GUIContent rowText = new GUIContent();

        static void StartRows()
        {
            var ev = Event.current != null ? Event.current.type : EventType.Repaint;
            if (Time.frameCount == rowFrame && ev == rowEvent) return;
            rowFrame = Time.frameCount;
            rowEvent = ev;
            float top = Narrow ? TopLeftY + TopLine + ClockLine + 2f : TopLeftY;          // a narrow screen keeps the coins and the time there
            rowY = Time.unscaledTime < HorsePanelUntil ? Mathf.Max(top, HorsePanelBottom + H * 0.15f) : top;
        }

        /// <summary>The next free status row, as tall as this text needs when wrapped to the screen's width.</summary>
        public static Rect Row(string text, GUIStyle style)
        {
            float x = TopLeftX, w = Mathf.Max(80f, GameScreen.safeArea.xMax - H * 0.5f - x);
            rowText.text = text;
            bool wrap = style.wordWrap;
            style.wordWrap = true;
            float h = style.CalcHeight(rowText, w);
            style.wordWrap = wrap;
            return Row(h);
        }

        // Every label and button of the game's screens is drawn through these (B417), so words always fit
        // the place they are given, whatever the screen: text that is too long is drawn smaller (down to 65%),
        // and a label that still does not fit gets a taller box (upward for bottom text, downward for top
        // text, both ways for middle text) instead of being cut off.
        static readonly GUIContent fitText = new GUIContent();

        static bool TooBig(Rect r, GUIStyle style)
        {
            if (style.wordWrap) return style.CalcHeight(fitText, r.width) > r.height + 1f;
            return style.CalcSize(fitText).x > r.width + 1f;
        }

        // Returns the font size to put back afterwards.
        static int Shrink(Rect r, string text, GUIStyle style)
        {
            int was = style.fontSize;
            if (was <= 0 || string.IsNullOrEmpty(text) || r.width < 8f) return was;
            fitText.text = text;
            int least = Mathf.Max(9, Mathf.RoundToInt(was * 0.65f));
            while (style.fontSize > least && TooBig(r, style)) style.fontSize -= 1;
            return was;
        }

        /// <summary>The box a text needs: the given one, made taller when the wrapped words do not fit.</summary>
        public static Rect Fit(Rect r, string text, GUIStyle style)
        {
            if (!style.wordWrap || string.IsNullOrEmpty(text) || r.width < 8f) return r;
            fitText.text = text;
            float need = style.CalcHeight(fitText, r.width);
            if (need <= r.height + 1f) return r;
            var at = style.alignment;
            float more = need - r.height;
            if (at == TextAnchor.LowerLeft || at == TextAnchor.LowerCenter || at == TextAnchor.LowerRight) r.y -= more;
            else if (at == TextAnchor.MiddleLeft || at == TextAnchor.MiddleCenter || at == TextAnchor.MiddleRight) r.y -= more * 0.5f;
            r.height = need;
            return r;
        }

        /// <summary>The place for a page's title: between its header buttons where the words fit, else on a line of its own
        /// under them, as wide as the page (user, Dec 28, 2026: "Horse name doesn't fit on Training page header", B1846).
        /// The page starts what follows lower by the extra height. Pass the longest title the page can show, so the page does
        /// not jump from one to the next.</summary>
        public static Rect TitlePlace(Rect beside, Rect page, float pad, string longest, GUIStyle style, out float extra)
        {
            extra = 0f;
            fitText.text = longest;
            bool wrap = style.wordWrap;
            style.wordWrap = false;
            float need = style.CalcSize(fitText).x;
            style.wordWrap = wrap;
            if (need <= beside.width) return beside;
            extra = beside.height;
            return new Rect(page.x + pad, beside.yMax + pad * 0.5f, page.width - pad * 2f, beside.height);
        }

        /// <summary>A box of the text's own height that ends just above another box (a note over its button).</summary>
        public static Rect Above(Rect below, string text, GUIStyle style, float gap)
        {
            fitText.text = text ?? "";
            bool wrap = style.wordWrap;
            style.wordWrap = true;
            float h = style.CalcHeight(fitText, below.width);
            style.wordWrap = wrap;
            return new Rect(below.x, below.y - gap - h, below.width, h);
        }

        // While a full-screen menu (title, profiles) is up, the game's own words and buttons under it are not
        // drawn and cannot be pressed (B452). The menu marks its own drawing so that it still shows.
        static float coveredUntil;
        static bool menuDrawing;
        /// <summary>Called by a full-screen menu around its own drawing: true before, false after.</summary>
        public static void MenuDraws(bool on) { menuDrawing = on; }
        /// <summary>Called each time a full-screen menu is drawn over the game.</summary>
        public static void Cover() { coveredUntil = Time.unscaledTime + 0.25f; }
        /// <summary>Editor HUD stills: a menu drawn in one still no longer covers the next (time stands still
        /// between stills, so the quarter second never ran out and later stills came out blank).</summary>
        public static void Uncover() { coveredUntil = 0f; }
        /// <summary>True for the game's screens while a full-screen menu covers them, and while the opening story
        /// runs (Opening.OpeningStory.Running): then only the story's own words and its Skip button show ("apart
        /// from skip, probably no buttons needed during opening scene", user, Dec 22, 2026; B541).</summary>
        public static bool Covered => (!menuDrawing && (stillCovered || Time.unscaledTime < coveredUntil)) || (!storyDrawing && StoryRunning);
        static bool stillCovered;
        /// <summary>Editor HUD stills (B1170): holds the cover for the whole hand-drawn frame, whatever order the
        /// screens' OnGUI run in.</summary>
        public static void CoverForStill(bool on) { stillCovered = on; }

        /// <summary>A full-screen page (the world map) covers the game now, whoever is asking. The save menu's own
        /// Menu button checks it, since that menu's words always draw (B1441: Menu showed behind the world map).</summary>
        public static bool PageCovers => stillCovered || Time.unscaledTime < coveredUntil;

        static bool storyDrawing;
        /// <summary>Called by the opening story around its own drawing: true before, false after.</summary>
        public static void StoryDraws(bool on) { storyDrawing = on; }

        static int storyFrame = -1;
        static bool storyRunning;
        static System.Reflection.MemberInfo storyFlag;
        static bool storyLooked;
        /// <summary>Opening.OpeningStory.Running, read by name (the opening's own file says when it runs).</summary>
        public static bool StoryRunning
        {
            get
            {
                if (storyFrame == Time.frameCount) return storyRunning;
                storyFrame = Time.frameCount;
                if (!storyLooked)
                {
                    storyLooked = true;
                    var t = System.Type.GetType("Opening.OpeningStory");
                    const System.Reflection.BindingFlags F = System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.Static;
                    storyFlag = t == null ? null : (System.Reflection.MemberInfo)t.GetProperty("Running", F) ?? t.GetField("Running", F);
                }
                object v = storyFlag is System.Reflection.PropertyInfo pi ? pi.GetValue(null)
                         : storyFlag is System.Reflection.FieldInfo fi ? fi.GetValue(null) : null;
                storyRunning = v is bool b && b;
                return storyRunning;
            }
        }

        // Shapes (B1170). Covered used to hide only words and buttons, so under the menu the coin circle and the gem
        // diamond still showed without their numbers (user, Dec 24 2026: "Menu page - diamond and circle still
        // appear", "Make sure no such remnants appear anywhere in game"). Every icon, box and bar the game's
        // screens draw goes through Shape, so a covered screen leaves nothing behind. Only the screens that cover
        // (the menu, the opening, full-screen fades) draw with GUI.DrawTexture directly.
        /// <summary>Shapes held back this frame because a full-screen page covers them (the HUD stills log it).</summary>
        public static int HeldBack { get; private set; }
        static int heldFrame = -1;
        static bool Hold()
        {
            if (!Covered) return false;
            if (heldFrame != Time.frameCount) { heldFrame = Time.frameCount; HeldBack = 0; }
            HeldBack++;
            return true;
        }
        // A box behind words moves with its words when they would sit on a button (B1402, HudSpace).
        // An open panel hides everything outside it (B1424, HudSpace.Hidden).
        public static void Shape(Rect r, Texture t) { if (!Hold()) { var at = HorseChapter.UiLook.HudSpace.Box(r); if (!HorseChapter.UiLook.HudSpace.Hidden(at)) GUI.DrawTexture(at, t); } }
        public static void Shape(Rect r, Texture t, ScaleMode mode) { if (!Hold()) { var at = HorseChapter.UiLook.HudSpace.Box(r); if (!HorseChapter.UiLook.HudSpace.Hidden(at)) GUI.DrawTexture(at, t, mode); } }
        public static void Shape(Rect r, Texture t, ScaleMode mode, bool alphaBlend) { if (!Hold()) { var at = HorseChapter.UiLook.HudSpace.Box(r); if (!HorseChapter.UiLook.HudSpace.Hidden(at)) GUI.DrawTexture(at, t, mode, alphaBlend); } }
        /// <summary>Resets the held-back count (HUD stills, before a frame is drawn by hand).</summary>
        public static void CountFromNow() { heldFrame = Time.frameCount; HeldBack = 0; }

        /// <summary>Where a notice wants to be: as big as its words need, in the middle of the given zone, inside the safe
        /// area. On an upright phone it may be wider than the zone, so the words take fewer lines.</summary>
        public static Rect NoticeRect(Rect zone, string text, GUIStyle style)
        {
            var safe = GameScreen.safeArea;
            float f = Mathf.Max(12, style.fontSize), padX = f * 0.6f, padY = f * 0.4f, top = GameScreen.height - safe.yMax;
            float most = Mathf.Min(Narrow ? Mathf.Max(zone.width, safe.width * 0.8f) : zone.width, safe.width * 0.96f);
            bool wrap = style.wordWrap;
            fitText.text = text;
            style.wordWrap = false;
            float w = Mathf.Min(most, style.CalcSize(fitText).x + padX * 2f + 2f);
            style.wordWrap = true;
            float h = style.CalcHeight(fitText, w - padX * 2f) + padY * 2f;
            style.wordWrap = wrap;
            float x = Mathf.Clamp(zone.center.x - w * 0.5f, safe.x, Mathf.Max(safe.x, safe.xMax - w));
            float y = Mathf.Clamp(zone.center.y - h * 0.5f, top, Mathf.Max(top, top + safe.height - h));
            return new Rect(x, y, w, h);
        }

        /// <summary>Words without a box, dark with a light edge or light with a dark edge.</summary>
        static void InkWords(Rect inner, string text, GUIStyle style, bool dark)
        {
            var tint = GUI.color;
            var words = style.normal.textColor;
            float edge = Mathf.Max(1.5f, Mathf.Max(12, style.fontSize) * 0.06f);
            style.normal.textColor = Color.white;           // the color comes from GUI.color below
            Color rim = HorseChapter.UiLook.NoticeInk.Edge(dark), ink = HorseChapter.UiLook.NoticeInk.Words(dark);
            // A soft wide ring, then a firm thin one, then the words.
            for (int ring = 2; ring >= 1; ring--)
            {
                GUI.color = new Color(rim.r, rim.g, rim.b, (ring == 2 ? 0.22f : 0.85f) * tint.a);
                for (int k = 0; k < 8; k++)
                {
                    float a = k * Mathf.PI / 4f;
                    GUI.Label(new Rect(inner.x + Mathf.Cos(a) * edge * ring, inner.y + Mathf.Sin(a) * edge * ring, inner.width, inner.height), text, style);
                }
            }
            GUI.color = new Color(ink.r, ink.g, ink.b, tint.a);
            GUI.Label(inner, text, style);
            style.normal.textColor = words;
            GUI.color = tint;
        }

        /// <summary>A notice: a passing message on the game's screens. It has no box, since a box or leather reads as a button
        /// (user, Dec 27, 2026: "The leather cards are buttons. The notices are not. Make them visible depending on what
        /// it is over", B1785). Its words are light with a dark edge, or dark with a light edge, by how bright the picture
        /// behind them is (NoticeInk), and notices stack instead of covering each other (B1784). Give the zone it belongs
        /// in. Returns where it was drawn, or an empty rect when something hides it.</summary>
        public static Rect Notice(Rect zone, string text, GUIStyle style)
        {
            if (Covered || string.IsNullOrEmpty(text)) return default;
            text = PcPlay.PcInput.Words(text);
            var r = NoticeRect(zone, text, style);
            if (HorseChapter.UiLook.HudSpace.Hidden(r)) return default;
            var at = HorseChapter.UiLook.HudSpace.Notice(r, text);
            if (Event.current.type != EventType.Repaint) return at;
            bool dark = HorseChapter.UiLook.NoticeInk.Dark(at, text);
            bool wrap = style.wordWrap;
            float padX = Mathf.Max(12, style.fontSize) * 0.6f;
            style.wordWrap = true;
            InkWords(new Rect(at.x + padX, at.y, at.width - padX * 2f, at.height), text, style, dark);
            style.wordWrap = wrap;
            return at;
        }

        public static void Label(Rect r, string text, GUIStyle style)
        {
            text = PcPlay.PcInput.Words(text);                 // "Tap" reads "Click" on a PC (B1701)
            if (Covered || HorseChapter.UiLook.HudSpace.Hidden(r)) return;
            int was = Shrink(r, text, style);
            // Words never sit on a button: they move to free space in their own zone, or narrow beside it (B1402).
            var at = HorseChapter.UiLook.HudSpace.Label(Fit(r, text, style), text, style);
            if (at.width < r.width - 1f) { style.fontSize = was; Shrink(at, text, style); }
            GUI.Label(Fit(at, text, style), text, style);
            style.fontSize = was;
        }

        public static void Label(Rect r, string text) { if (!Covered && !HorseChapter.UiLook.HudSpace.Hidden(r)) GUI.Label(HorseChapter.UiLook.HudSpace.Label(r, text, GUI.skin.label), text); }
        public static void Label(Rect r, Texture image) { if (!Covered && !HorseChapter.UiLook.HudSpace.Hidden(r)) GUI.Label(r, image); }
        public static void Label(Rect r, Texture image, GUIStyle style) { if (!Covered && !HorseChapter.UiLook.HudSpace.Hidden(r)) GUI.Label(r, image, style); }
        public static void Label(Rect r, GUIContent content) { if (!Covered && !HorseChapter.UiLook.HudSpace.Hidden(r)) GUI.Label(r, content); }
        public static void Label(Rect r, GUIContent content, GUIStyle style) { if (!Covered && !HorseChapter.UiLook.HudSpace.Hidden(r)) GUI.Label(content != null && !string.IsNullOrEmpty(content.text) ? HorseChapter.UiLook.HudSpace.Label(r, content.text, style) : r, content, style); }

        /// <summary>The one text size of every button in the game ("all button text same font size", user, Dec 22,
        /// 2026; B531): the size that fits the riding buttons. Every button drawn through Button() uses it, whatever
        /// size its own style asks for; words that do not fit on one line wrap, and only shrink if they still spill.</summary>
        public static int ButtonFont => Mathf.Max(13, Mathf.RoundToInt(Mathf.Max(40f, ButtonBase * 0.088f) * 0.36f));

        /// <summary>Button labels that did not fit their button even at the smallest text size, "label (WxH)".
        /// The CI stills read it and fail the build (B705).</summary>
        public static readonly List<string> Overflowed = new List<string>();

        static readonly Dictionary<(string, float, float, int, int, int, FontStyle), (int size, string words)> Fits =
            new Dictionary<(string, float, float, int, int, int, FontStyle), (int, string)>();

        // A button's words always fit inside it (user, Dec 23, 2026: "make sure text on all buttons fits on those
        // buttons", B705): on one line if they can, else wrapped, and drawn smaller, down to half size, until both
        // the width and the height fit inside the button's padding.
        // Two lines in a button one line tall came out tiny or cut off (user, Dec 29, 2026: "Text on buttons wrapped and not
        // legible", B1901: "Sell all" over "+192"), so words written for two lines go on one when that lets them be bigger.
        // Gives back the words to draw.
        static string FitButton(Rect r, string text, GUIStyle style)
        {
            text = Apostrophe.Curl(text);
            if (style.fontSize <= 0 || string.IsNullOrEmpty(text) || r.width < 8f) return text;
            // Measuring is the costly part of a button and its answer never changes, so each button is measured once,
            // not on every pass of every frame (B1728).
            var key = (text, r.width, r.height, style.fontSize, style.padding.horizontal, style.padding.vertical, style.fontStyle);
            if (Fits.TryGetValue(key, out var known)) { style.fontSize = known.size; return known.words; }
            int full = style.fontSize, least = Mathf.Max(8, Mathf.RoundToInt(full * 0.5f));
            string words = text;
            int size = LargestFit(r, text, style, full, least, false);
            if (size < full)
            {
                string flat = text.IndexOf('\n') >= 0 ? text.Replace("\n", "  ") : text;
                int one = LargestFit(r, flat, style, full, least, true);
                if (one > size || (one == size && one > 0)) { size = one; words = flat; }
            }
            if (size == 0)
            {
                style.fontSize = least;
                if (Overflowed.Count >= 200) return text;
                string note = $"\"{text}\" ({r.width:F0}x{r.height:F0})";
                if (!Overflowed.Contains(note)) Overflowed.Add(note);
                return text;                                // not kept: the CI stills note it every time
            }
            style.fontSize = size;
            if (Fits.Count > 600) Fits.Clear();             // labels with running numbers
            Fits[key] = (size, words);
            return words;
        }

        /// <summary>The largest size, from full down to least, at which these words fit the button; 0 when none does.</summary>
        static int LargestFit(Rect r, string words, GUIStyle style, int full, int least, bool oneLine)
        {
            fitText.text = words;
            for (int size = full; size >= least; size--)
            {
                style.fontSize = size;
                if (ButtonFits(r, style) && (!oneLine || OneLine(r, style))) return size;
            }
            return 0;
        }

        /// <summary>Whether all the words fit side by side inside the button's padding.</summary>
        static bool OneLine(Rect r, GUIStyle style)
        {
            bool wrap = style.wordWrap;
            style.wordWrap = false;
            float wide = style.CalcSize(fitText).x;
            style.wordWrap = wrap;
            return wide <= r.width - Mathf.Max(1f, style.fontSize * 0.04f);
        }

        static bool ButtonFits(Rect r, GUIStyle style)
        {
            // CalcHeight wraps at the width inside the padding and counts the padding in its answer; the longest
            // single word must fit the width too, or it would be cut in the middle.
            if (style.CalcHeight(fitText, r.width) > r.height + 1f) return false;
            // Unity breaks a word that is even a fraction of a pixel too wide (user, Dec 27, 2026: "Button text wraps";
            // Profiles drew "Resum/e" because this allowed one pixel too many), so words stay a little inside.
            float inner = r.width - style.padding.horizontal - Mathf.Max(1f, style.fontSize * 0.04f);
            bool wrap = style.wordWrap;
            style.wordWrap = false;
            float widest = 0f;
            foreach (var word in fitText.text.Split(' ', '\n'))
            {
                wordText.text = word;
                widest = Mathf.Max(widest, style.CalcSize(wordText).x - style.padding.horizontal);
            }
            style.wordWrap = wrap;
            return widest <= inner && !SplitsWord(r, fitText.text, style);
        }

        // Asks Unity itself: a word drawn alone at this width must be no taller than on one line.
        static bool SplitsWord(Rect r, string text, GUIStyle style)
        {
            bool wrap = style.wordWrap, split = false;
            style.wordWrap = true;
            foreach (var word in text.Split(' ', '\n'))
            {
                if (word.Length < 2) continue;
                wordText.text = word;
                if (style.CalcHeight(wordText, r.width) > style.CalcHeight(wordText, 20000f) + 1f) { split = true; break; }
            }
            style.wordWrap = wrap;
            return split;
        }

        /// <summary>Buttons drawn with a word broken over two lines, "label (WxH)". Noted in the editor only: the CI stills
        /// fail the build on any (B705).</summary>
        public static readonly List<string> SplitWords = new List<string>();

        static void NoteSplit(Rect r, string text, GUIStyle style)
        {
            if (Application.isPlaying || string.IsNullOrEmpty(text) || SplitWords.Count >= 200 || !SplitsWord(r, text, style)) return;
            string note = $"\"{text}\" ({r.width:F0}x{r.height:F0})";
            if (!SplitWords.Contains(note)) SplitWords.Add(note);
        }

        static readonly GUIContent wordText = new GUIContent(), shownText = new GUIContent();

        // A tap is a press and a release on the same button (B1473: Memory's Close did nothing on iPhone and Android).
        // Unity's own button only counts a release on the control number it was pressed on, and anything that renumbers
        // the controls between the two (a list, a panel's own parts hiding or showing) loses the tap. So every button
        // also counts a release inside the place it was pressed, by place, not by number.
        static Rect pressedAt;
        static float pressedTime = -10f;

        /// <summary>Call before Unity's button; true when this event is the release of a press on the same place
        /// that Unity's button did not count. Pass hit = what Unity's button answered.</summary>
        static bool Tapped(Rect r, EventType type, Vector2 at, bool hit)
        {
            if (type == EventType.MouseDown && r.Contains(at)) { pressedAt = r; pressedTime = Time.unscaledTime; return false; }
            if (type != EventType.MouseUp || pressedAt != r) return false;
            pressedAt = default;
            if (hit) return false;
            bool tap = r.Contains(at) && Time.unscaledTime - pressedTime < 2f;
            if (tap && Event.current != null && Event.current.type == EventType.MouseUp) Event.current.Use();
            return tap;
        }

        /// <summary>For the CI tap test: where its finger is (an editor stills frame can't place the mouse).</summary>
        public static Vector2? TestPointer;

        // The open list's place on screen and how far its rows are moved, for the CI tap test and the PC's keys.
        static Rect? listView;
        /// <summary>The scrolling list being drawn now, if any.</summary>
        public static Rect? ListView => listView;
        static Vector2 listShift;

        /// <summary>For the CI tap test: how far the rows of the open list are from the screen's own corner.</summary>
        public static Vector2 ListShift => listView.HasValue ? listShift : Vector2.zero;

        /// <summary>This pass and where the finger is, in the coordinates the button is drawn in. The CI tap test's
        /// finger is given on the screen, so in a list it is moved like the rows, and counts only inside the list.</summary>
        static void Finger(out EventType type, out Vector2 at)
        {
            var ev = Event.current;
            type = ev != null ? ev.type : EventType.Repaint;
            at = ev != null ? ev.mousePosition : Vector2.zero;
            if (!TestPointer.HasValue) return;
            at = TestPointer.Value - ListShift;
            if (ev != null && listView.HasValue) type = listView.Value.Contains(TestPointer.Value) ? ev.rawType : EventType.Ignore;
        }

        /// <summary>For the CI tap test: forget a press.</summary>
        public static void ForgetPress() { pressedAt = default; pressedTime = -10f; }

        /// <summary>CI tap test: the label to report on, and what happened to it in each pass.</summary>
        public static string WatchLabel;
        public static readonly List<string> WatchLog = new List<string>();

        public static bool Button(Rect r, string text, GUIStyle style)
        {
            SeeRow(r);
            if (PcPlay.PcInput.Fired(r, text)) return true;     // its key or gamepad button, on a PC (B1701)
            if (WatchLabel != null && text == WatchLabel)
            {
                var we = Event.current;
                WatchLog.Add($"{(we != null ? we.type.ToString() : "none")} at {(we != null ? we.mousePosition.ToString() : "")} rect {r} covered {Covered} hidden {HorseChapter.UiLook.HudSpace.Hidden(r)} hot {GUIUtility.hotControl} why {HorseChapter.UiLook.HudSpace.Why}");
                HorseChapter.UiLook.HudSpace.Why = "";
            }
            if (Covered || Away(r) || HorseChapter.UiLook.HudSpace.Hidden(r)) return false;
            int was = style.fontSize;
            bool wrap = style.wordWrap;
            style.fontSize = ButtonFont;
            style.wordWrap = true;
            // A button's words keep off its rounded edge.
            HorseChapter.UiLook.GameSkin.Dress(style);         // every button in leather and Signika (B702)
            HorseChapter.UiLook.GameSkin.Fit(style, r.height); // its rounded ends sized to its own height (B1448)
            string shown = FitButton(r, text, style);
            NoteSplit(r, shown, style);
            HorseChapter.UiLook.HudSpace.Button(r, text);
            Finger(out EventType type, out Vector2 at);
            bool hit = GUI.Button(r, shown, style);
            hit |= Tapped(r, type, at, hit);
            style.fontSize = was;
            style.wordWrap = wrap;
            PcPlay.PcInput.Seen(r, text, false);
            return hit;
        }

        /// <summary>A hold-down button with the shared text size.</summary>
        public static bool RepeatButton(Rect r, string text, GUIStyle style)
        {
            if (Covered || Away(r) || HorseChapter.UiLook.HudSpace.Hidden(r)) return false;
            int was = style.fontSize;
            bool wrap = style.wordWrap;
            style.fontSize = ButtonFont;
            style.wordWrap = true;
            HorseChapter.UiLook.GameSkin.Dress(style);
            HorseChapter.UiLook.GameSkin.Fit(style, r.height);
            string shown = FitButton(r, text, style);
            NoteSplit(r, shown, style);
            HorseChapter.UiLook.HudSpace.Button(r, text);
            bool hit = GUI.RepeatButton(r, shown, style) | FingerOn(r);
            style.fontSize = was;
            style.wordWrap = wrap;
            PcPlay.PcInput.Seen(r, text, true);
            return hit || PcPlay.PcInput.Held(text);
        }

        // Unity's own buttons hear only the first finger on the screen. The finger that walks or runs you is that one, so
        // Jump under a second finger did nothing (user, Dec 27, 2026: "person can't jump while running", B1789).
        static bool FingerOn(Rect r)
        {
            if (Input.touchCount < 2) return false;
            for (int i = 0; i < Input.touchCount; i++)
            {
                Touch t = Input.GetTouch(i);
                if (t.phase == TouchPhase.Ended || t.phase == TouchPhase.Canceled) continue;
                Vector2 at = GUIUtility.ScreenToGUIPoint(new Vector2(t.position.x, GameScreen.height - t.position.y));
                if (r.Contains(at)) return true;
            }
            return false;
        }

        public static bool Button(Rect r, string text) => Button(r, text, GUI.skin.button);
        public static bool Button(Rect r, Texture image) { if (PcPlay.PcInput.Fired(r, null)) return true; if (Covered || Away(r) || HorseChapter.UiLook.HudSpace.Hidden(r)) return false; HorseChapter.UiLook.HudSpace.Button(r); Finger(out EventType type, out Vector2 at); bool hit = GUI.Button(r, image); PcPlay.PcInput.Seen(r, null, false); return hit | Tapped(r, type, at, hit); }
        public static bool Button(Rect r, Texture image, GUIStyle style)
        {
            if (PcPlay.PcInput.Fired(r, null)) return true;
            if (Covered || Away(r) || HorseChapter.UiLook.HudSpace.Hidden(r)) return false;
            HorseChapter.UiLook.GameSkin.Dress(style);
            HorseChapter.UiLook.GameSkin.Fit(style, r.height);
            HorseChapter.UiLook.HudSpace.Button(r);
            Finger(out EventType type, out Vector2 at);
            bool hit = GUI.Button(r, image, style);
            PcPlay.PcInput.Seen(r, null, false);
            return hit | Tapped(r, type, at, hit);
        }
        public static bool Button(Rect r, GUIContent content) => Button(r, content, GUI.skin.button);
        public static bool Button(Rect r, GUIContent content, GUIStyle style)
        {
            if (PcPlay.PcInput.Fired(r, content?.text)) return true;
            if (Covered || Away(r) || HorseChapter.UiLook.HudSpace.Hidden(r)) return false;
            HorseChapter.UiLook.GameSkin.Dress(style);
            HorseChapter.UiLook.GameSkin.Fit(style, r.height);
            HorseChapter.UiLook.HudSpace.Button(r, content?.text);
            Finger(out EventType type, out Vector2 at);
            if (content == null || string.IsNullOrEmpty(content.text)) { bool h0 = GUI.Button(r, content, style); PcPlay.PcInput.Seen(r, null, false); return h0 | Tapped(r, type, at, h0); }
            int was = style.fontSize;
            bool wrap = style.wordWrap;
            style.fontSize = ButtonFont;
            style.wordWrap = true;
            var drawn = content;
            if (content.image == null) { shownText.text = FitButton(r, content.text, style); shownText.tooltip = content.tooltip; drawn = shownText; NoteSplit(r, shownText.text, style); }
            bool hit = GUI.Button(r, drawn, style);
            style.fontSize = was;
            style.wordWrap = wrap;
            PcPlay.PcInput.Seen(r, content.text, false);
            return hit | Tapped(r, type, at, hit);
        }

        // Lists that scroll (B1429: "when calling your horses, the list of horses has a scroll bar that makes the
        // box scrunched"): no scroll bar takes width from the rows; the list moves with a finger instead. A drag
        // that moves the list lets go of the row it started on, so it does not press it.
        static readonly Dictionary<int, float> dragged = new Dictionary<int, float>();
        static int downFrame = -1;

        /// <summary>A list that scrolls by touch, with no visible scroll bar. Use instead of GUI.BeginScrollView.</summary>
        public static Vector2 BeginScroll(Rect view, Vector2 pos, Rect content)
        {
            var e = Event.current;
            int id = GUIUtility.GetControlID(FocusType.Passive, view);
            float most = Mathf.Max(0f, content.height - view.height);
            if (e != null)
            {
                // A new press forgets drags whose release never came back to their list (the list closed, or the
                // phone cancelled the touch), so an old drag can't let go of the next button pressed (B1473).
                if (e.type == EventType.MouseDown && downFrame != Time.frameCount) { dragged.Clear(); downFrame = Time.frameCount; }
                if (e.type == EventType.MouseDown && view.Contains(e.mousePosition)) dragged[id] = 0f;
                else if (e.type == EventType.MouseDrag && dragged.TryGetValue(id, out float moved))
                {
                    pos.y = Mathf.Clamp(pos.y - e.delta.y, 0f, most);
                    moved += Mathf.Abs(e.delta.y);
                    dragged[id] = moved;
                    if (moved > 8f) { GUIUtility.hotControl = 0; e.Use(); }
                }
                else if (e.type == EventType.MouseUp && dragged.TryGetValue(id, out float was))
                {
                    dragged.Remove(id);
                    if (was > 8f) e.Use();
                }
                else if (e.type == EventType.ScrollWheel && view.Contains(e.mousePosition))
                {
                    pos.y = Mathf.Clamp(pos.y + e.delta.y * 20f, 0f, most);
                    e.Use();
                }
            }
            pos.y = Mathf.Clamp(pos.y, 0f, most);
            // Rows get the list's whole width (B1430); a narrower list is counted and fails the HUD stills.
            if (content.width < view.width - 1f) HorseChapter.UiLook.HudSpace.Problem("list rows narrower than their list", view);
            // A plain clip moved by the scroll, not GUI.BeginScrollView: a scroll view adds a scroll bar's controls
            // when its rows are taller than the list, and a page sized to its rows (Memory) sat right at that edge,
            // so the bar came and went between frames. That renumbered every button after the list, so a tap that
            // began on Close ended on another number and did nothing (Memory's Close, build 2559).
            GUI.BeginClip(view, new Vector2(-Mathf.Round(pos.x), -Mathf.Round(pos.y)), Vector2.zero, false);
            listView = view;
            listShift = view.position - new Vector2(Mathf.Round(pos.x), Mathf.Round(pos.y));
            HorseChapter.UiLook.HudSpace.ListBegin();
            return pos;
        }

        /// <summary>Ends a list begun with BeginScroll.</summary>
        public static void EndScroll() { listView = null; HorseChapter.UiLook.HudSpace.ListEnd(); GUI.EndClip(); }

        /// <summary>The next free status row of a given height, across the screen.</summary>
        public static Rect Row(float height)
        {
            StartRows();
            float x = TopLeftX, w = Mathf.Max(80f, GameScreen.safeArea.xMax - H * 0.5f - x);
            var r = new Rect(x, rowY, w, height);
            rowY += height + 2f;
            return r;
        }

        /// <summary>The three-dot button, top right.</summary>
        public static Rect MenuRect()
        {
            float h = H;
            return new Rect(GameScreen.safeArea.xMax - h * 1.9f, TopInset, h * 1.4f, h);          // clear of the notch and the rounded corner
        }

        /// <summary>Row i (from 0) of the list under the three-dot button.</summary>
        /// <summary>The right-hand column of action buttons, slot 0 at the bottom (riding: 0 Get off, 1 slower,
        /// 2 faster, 3 Jump, 4 Dressage, 5 Collected). col 1 is the column just left of it.</summary>
        public static Rect ActionSlot(int slot, int col = 0)
        {
            if (col <= 0 || slot < 0 || slot >= 8) return ActionPlace(slot + ActionLift, col);
            // A button that used to stand in a second column, beside the first: it now stands on top of the one column
            // (user, Dec 30, 2026: "Try to keep bottom right to one column", "Yes, other buttons one column", B1965).
            ActionFrame();
            int k = 0;
            for (int i = 0; i < slot; i++) if (besideWas[i]) k++;
            Rect r = besideFits ? ActionPlace(besideBase + k, 0) : ActionPlace(slot + ActionLift, col);
            if (besideFits) r.x += 0.03125f;          // told apart from the column's own button at that place, and nothing to the eye
            besideAt[slot] = r;
            return r;
        }

        /// <summary>The place of an evening or elevator button (Stay the night, Camp here, Sleep, the elevator's floors): right
        /// above whatever the column shows now, with no empty rows under it (user, Dec 30, 2026: "Try to keep bottom right to
        /// one column", B1967), and so never on Dressage or Let go, which are drawn in the column. `rank` 0 is the lowest of
        /// them; `old` is the fixed place it had (B1109), kept on a screen too short for the stack.</summary>
        public static Rect ActionAbove(int rank, int old)
        {
            int slot = 8 + Mathf.Clamp(rank, 0, 3);
            ActionFrame();
            int k = 0;
            for (int i = 0; i < slot; i++) if (besideWas[i]) k++;
            Rect r = besideFits ? ActionPlace(besideBase + k, 0) : ActionPlace(old + ActionLift, 0);
            r.x += 0.03125f;
            besideAt[slot] = r;
            return r;
        }

        // The one column is learned as it is drawn, like the three-dot list (B1818): the highest place a button of the
        // column itself took in the last frame, and which of the buttons from beside it were drawn. Those stack above it
        // in their old order with no holes. On a screen too short for that (a phone held sideways with many buttons)
        // they keep their old place beside the column.
        const int Beside = 12, Places = 52;         // 0-7: the buttons from beside the column; 8-11: the evening buttons (ActionAbove); 12-51: the place buttons (Side)
        static readonly bool[] besideSeen = new bool[Places], besideWas = new bool[Places];
        static readonly Rect[] besideAt = new Rect[Places];
        static int besideCount, sideCount;

        /// <summary>The place of a button for the spot you stand at (Farm stand, Shop, Start show, Repair, the garden's and
        /// the trailer's buttons and every other like them). They were large buttons at the left edge, about half way down
        /// (user, Dec 30, 2026: "All of the bigger buttons that show up on the left side - figure out a layout to display
        /// them a bit smaller and on the right hand side of screen", "Smaller but still bigger than other right hand side
        /// buttons", B1967). Now they stack on top of the one column at the bottom right, their right edges in line with it,
        /// a little taller and wider than the riding buttons. `left` is the place the button had at the left edge: its row
        /// and its place in a row there give its order here, top to bottom as before, with no holes.</summary>
        public static Rect Side(Rect left)
        {
            float h = Mathf.Max(1f, left.height);
            int row = Mathf.RoundToInt((left.y - GameScreen.height * 0.43f) / (h * 1.25f));
            int col = Mathf.RoundToInt((left.x - GameScreen.safeArea.x - h * 0.45f) / Mathf.Max(1f, left.width * 1.07f));
            return SideSlot(row, col);
        }

        /// <summary>The same by row (0 the top one, counting down) and place in the row (0 the first).</summary>
        public static Rect SideSlot(int row, int col = 0)
        {
            int key = Beside + (7 - Mathf.Clamp(row, -2, 7)) * 4 + (3 - Mathf.Clamp(col, 0, 3));
            ActionFrame();
            int k = 0;
            for (int i = Beside; i < key; i++) if (besideWas[i]) k++;
            Rect one = ActionPlace(0, 0);
            float h = SideHeight, w = h * 2.9f, gap = one.height * 0.25f;
            Rect r;
            if (besideFits)
            {
                // Above the column's own buttons and the ones from beside it.
                int under = besideBase + besideCount;
                float bottom = under > 0 ? ActionPlace(under - 1, 0).y - gap : one.yMax;
                r = new Rect(one.xMax - w + 0.03125f, bottom - (k + 1) * h - k * gap, w, h);
            }
            else          // a screen too short for all of it: a column of their own, left of the others
                r = new Rect(one.x - (one.width + gap) - gap - w, one.yMax - (k + 1) * h - k * gap, w, h);
            besideAt[key] = r;
            return r;
        }

        /// <summary>The height of a place button: between the riding buttons (0.075) and what it was (0.1 to 0.12).</summary>
        public static float SideHeight => Mathf.Max(46f, ButtonBase * 0.092f);
        static int columnSeen = -1, besideBase, actionFrame = -1;
        static bool besideFits = true;

        static void ActionFrame()
        {
            if (!Application.isPlaying || actionFrame == Time.frameCount) return;
            actionFrame = Time.frameCount;
            ActionNext();
        }

        /// <summary>Places the buttons from beside the column by what was drawn since the last call. Once a frame in the
        /// game; the CI stills, which have no frames, call it between their passes (NextMenuRows).</summary>
        public static void ActionNext()
        {
            besideCount = sideCount = 0;
            for (int i = 0; i < Places; i++)
            {
                besideWas[i] = besideSeen[i]; besideSeen[i] = false; besideAt[i] = default;
                if (besideWas[i]) { if (i < Beside) besideCount++; else sideCount++; }
            }
            besideBase = columnSeen + 1;
            columnSeen = -1;
            int under = besideBase + besideCount;
            float gap = ActionPlace(0, 0).height * 0.25f;
            float highest = under > 0 ? ActionPlace(under - 1, 0).y : ActionPlace(0, 0).yMax + gap;
            highest -= sideCount * (SideHeight + gap);
            besideFits = besideCount + sideCount == 0 || highest >= ColumnTop;
        }

        // The highest the column may reach: under the coins and the clock on an upright screen, under the top row sideways.
        static float ColumnTop => GameScreen.height > GameScreen.width * 1.2f ? ClockRect.yMax + 4f : TopInset + H * 1.15f;

        /// <summary>For the CI: whether the buttons from beside the column stand on top of it now.</summary>
        public static bool ActionOneColumn => besideFits;

        // A button drawn in the column, or one from beside it at the place it was given.
        static void SeeAction(Rect r)
        {
            for (int i = 0; i < Places; i++)
                {
                    // The same row and right edge: a site may widen its button to the left for its words (the evening buttons).
                    Rect at = besideAt[i];
                    if (at.width > 0f && Mathf.Abs(at.y - r.y) < 0.01f && Mathf.Abs(at.height - r.height) < 0.01f && Mathf.Abs(at.xMax - r.xMax) < 0.01f) { besideSeen[i] = true; return; }
                }
            Rect one = ActionPlace(0, 0);
            // A button of the column ends at its right edge, however wide it is (the evening buttons, Stay the night and Camp
            // here, grow to the left). The top row's buttons are not of it.
            if (Mathf.Abs(r.xMax - one.xMax) > 2f || r.y < ColumnTop) return;
            float pitch = one.height * 1.25f;
            int row = Mathf.RoundToInt((one.y - r.y) / pitch);
            if (row < 0 || row > 24 || Mathf.Abs(one.y - row * pitch - r.y) > one.height * 0.3f) return;
            if (row > columnSeen) columnSeen = row;
        }

        // Every button passes here before it is drawn: it is counted for the column, and stays away under the open list.
        static bool Away(Rect r) { SeeAction(r); return UnderMenu(r); }

        /// <summary>How many rows the action buttons stand above the bottom. 1 while the pets' button (Send home, Call dogs)
        /// shows under Get off, so the riding buttons stay one column (user, Dec 30, 2026: "Move Send Home below Get Off",
        /// "Try to keep bottom right to one column", B1965); 0 otherwise.</summary>
        public static int ActionLift;

        /// <summary>The place under the lifted column: the very bottom of the right-hand column.</summary>
        public static Rect ActionUnder => ActionPlace(0, 0);

        static Rect ActionPlace(int slot, int col)
        {
            // Smaller than they were (0.12 of the screen): "all the horse movement buttons are too big" (B458).
            // Smaller again and narrower (user, Dec 24: "Buttons should NOT take up the whole screen", B709): the
            // riding buttons are a short cluster in the lower right, as tall as the top-row buttons.
            float h = Mathf.Max(40f, ButtonBase * 0.075f);
            float w = h * 2.1f;
            return new Rect(GameScreen.safeArea.xMax - w - h * 0.5f - col * (w + h * 0.25f), GameScreen.height - BottomInset - (h * 1.25f) * (slot + 1) - h * 0.3f, w, h);
        }

        /// <summary>The slower (left) and faster (right) gait arrows: two square buttons side by side in action
        /// slot 1, so the riding cluster is three rows, not four (B709).</summary>
        public static Rect GaitArrow(bool faster)
        {
            Rect r = ActionSlot(1);
            float gap = r.height * 0.15f, w = (r.width - gap) * 0.5f;
            return new Rect(faster ? r.xMax - w : r.x, r.y, w, r.height);
        }

        /// <summary>Where the gait name is written while riding: action slot 3, right above Jump and the gait arrows. No
        /// button uses it while riding, and the coins, level and date at the top are far from it. It used to be at the
        /// top center, where the Bag button lies on an upright phone (user, Dec 25, 2026: "gait should be visible again
        /// and not blocked by buttons", "Also stats don't cover it"; B1554).</summary>
        public static Rect GaitRect => ActionSlot(3);

        static GUIStyle gaitStyle;

        /// <summary>The gait name on its dark plate, readable over snow and sky alike.</summary>
        public static void DrawGait(string gait)
        {
            if (string.IsNullOrEmpty(gait)) return;
            if (gaitStyle == null) gaitStyle = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
            gaitStyle.fontSize = Mathf.RoundToInt(ButtonFont * 1.15f);
            var r = GaitRect;
            if (Covered || HorseChapter.UiLook.HudSpace.Hidden(r)) return;
            SeeAction(r);                                               // the gait name holds its place in the column (B1965)
            HorseChapter.UiLook.HudSpace.Reserve(r, "gait name");      // nothing else is written or laid here (B1554)
            var keep = GUI.color;
            GUI.color = new Color(0f, 0f, 0f, 0.55f);
            Shape(r, Texture2D.whiteTexture);
            GUI.color = Color.white;
            Label(r, gait, gaitStyle);
            GUI.color = keep;
        }

        /// <summary>Where Jump (and the stall buttons that take its place) sits while riding: action slot 2.</summary>
        public static Rect JumpSlot => ActionSlot(2);

        /// <summary>The place of row i of the open three-dot list. The rows that are showing close up into an even grid with
        /// no holes (user, Dec 27, 2026: "Buttons need better aligned", B1818): a row that is not drawn, such as Pack supplies
        /// away from the ranch, leaves no empty place. Which rows show is learned as they are drawn, so a row that has just
        /// appeared gets its place one frame later; until then, and while it is not there, its place is off the screen.</summary>
        public static Rect MenuSlot(int i)
        {
            if (Application.isPlaying && menuFrame != Time.frameCount)
            {
                if (drawnFrame < Time.frameCount - 1) System.Array.Clear(rowDrawn, 0, MostRows);     // the list was closed
                menuFrame = Time.frameCount;
                MenuRowsNext();
            }
            i = Mathf.Clamp(i, 0, MostRows - 1);
            Rect r = rowPlace[i] >= 0 ? MenuPlace(rowGroup[i], rowPlace[i], groupCount) : new Rect(new Vector2(-9000f - 3000f * i, -9000f), MenuRowSize);
            rowAt[i] = r;
            rowsAsked = true;
            return r;
        }

        const int MostRows = 32;
        static readonly bool[] rowDrawn = new bool[MostRows];
        static readonly int[] rowPlace = NoPlaces();          // place within its group, -1 while it is not shown
        static readonly int[] rowGroup = new int[MostRows];

        /// <summary>The list's groups (user, Dec 28, 2026: "Buttons on ellipses menu should be more logically organized by
        /// purpose", B1838): what each is for, and its rows in the order they are shown. A row is the number its own script
        /// gives to MenuSlot. A new row joins the group it belongs to; one that is in none goes last, under Settings.</summary>
        static readonly (string name, int[] rows)[] MenuGroups =
        {
            ("Go and do", new[] { 0, 1, 11, 10 }),                   // Map, Tasks, Jobs, Theater
            ("Your horses", new[] { 2, 5, 9, 7, 6, 13, 14 }),        // Horses, Horse, Pack supplies or Feed and water, Training, Stable all, Turn out all, Send home
            ("Pets and ranch", new[] { 8, 15, 16 }),                 // Pets, Mow, Let (a stablehand) go
            ("Settings", new[] { 3, 4, 12 }),                        // Look or Settings, Style, Memory
        };
        static readonly int[] groupCount = new int[MenuGroups.Length];
        static readonly Rect[] rowAt = new Rect[MostRows];
        static int rowCount, menuFrame = -1, drawnFrame = -10;
        static bool rowsAsked;

        static int[] NoPlaces() { var a = new int[MostRows]; for (int i = 0; i < MostRows; i++) a[i] = -1; return a; }

        /// <summary>Gives every row drawn since the last call its place. Once a frame in the game; the CI stills, which have
        /// no frames, call it between their passes.</summary>
        public static void NextMenuRows()
        {
            if (!Application.isPlaying || actionFrame == Time.frameCount) ActionNext();     // the stills: the column's places too (B1965)
            MenuRowsNext();
        }

        static void MenuRowsNext()
        {
            rowCount = 0;
            System.Array.Clear(groupCount, 0, groupCount.Length);
            for (int i = 0; i < MostRows; i++) rowPlace[i] = -1;
            for (int g = 0; g < MenuGroups.Length; g++)
                foreach (int i in MenuGroups[g].rows) Seat(i, g);
            for (int i = 0; i < MostRows; i++)
            {
                if (rowPlace[i] < 0) Seat(i, MenuGroups.Length - 1);
                rowDrawn[i] = false;
                rowAt[i] = default;
            }
            rowsAsked = false;
        }

        static void Seat(int row, int group)
        {
            if (!rowDrawn[row]) return;
            rowGroup[row] = group;
            rowPlace[row] = groupCount[group]++;
            rowCount++;
        }

        // A button drawn at a row's place: that row is showing.
        static void SeeRow(Rect r)
        {
            if (!rowsAsked) return;
            for (int i = 0; i < MostRows; i++)
                if (rowAt[i].width > 0f && rowAt[i] == r) { rowDrawn[i] = true; drawnFrame = Time.frameCount; return; }
        }

        /// <summary>For the CI: how many rows are placed now, and whether every row drawn has its place on the screen.</summary>
        public static bool MenuRowsPlaced(out int count)
        {
            count = rowCount;
            for (int i = 0; i < MostRows; i++) if (rowDrawn[i] != rowPlace[i] >= 0) return false;
            return true;
        }

        /// <summary>The size of one button of the list.</summary>
        public static Vector2 MenuRowSize { get { MenuGrid(out Rect r, out _, out _, out _, out _); return r.size; } }

        // The size of a button and where the list starts, its gap (the same both ways), the height of a group's heading, and
        // the lowest the list may reach. Upright, the groups stand under each other; sideways, side by side.
        static void MenuGrid(out Rect first, out float gap, out float head, out float bottom, out bool upright)
        {
            // Upright phone (user, Dec 23: the open list covered about half the screen): a compact grid of
            // smaller buttons, two across and read left to right, kept in the top part of the screen.
            upright = GameScreen.height > GameScreen.width * 1.2f;
            if (upright)
            {
                float ph = Mathf.Max(38f, H * 0.82f);
                gap = ph * 0.14f;
                head = ph * 0.46f;
                float pw = Mathf.Min(ph * 3.0f, (GameScreen.safeArea.width - ph * 0.8f - gap) * 0.5f);
                // The grid starts under the coins and the time, which keep their place (B451), so it never hides them.
                float top = Mathf.Max(TopInset + H * 1.15f, ClockRect.yMax + gap);
                first = new Rect(GameScreen.safeArea.xMax - ph * 0.4f - 2f * pw - gap, top, pw, ph);
                bottom = GameScreen.height - BottomInset;
                return;
            }
            // A compact list (B709): rows a little shorter and narrower than the top-row buttons.
            float h = H * 0.82f, w = H * 2.7f;
            gap = h * 0.12f;
            head = h * 0.46f;
            // The list stops above the riding buttons (bottom right), so an open list never covers them on a
            // short, sideways screen (B707).
            // ...and above Dressage too, which rides in the row over Jump (B1234: the open list covered it).
            bottom = Mathf.Min(GameScreen.height - BottomInset, ActionSlot(4).y - h * 0.2f);
            first = new Rect(GameScreen.safeArea.xMax - H * 0.5f - w, TopInset + H * 1.08f, w, h);
        }

        // Where a group's block starts (its heading's corner), and how many buttons it has side by side.
        static Rect MenuBlock(int group, int[] counts, out int cols)
        {
            MenuGrid(out Rect one, out float gap, out float head, out float bottom, out bool upright);
            if (upright)
            {
                cols = 2;
                float y = one.y;
                for (int g = 0; g < group; g++)
                    if (counts[g] > 0) y += head + (counts[g] + 1) / 2 * (one.height + gap) + gap;
                return new Rect(one.x, y, 2f * one.width + gap, head);
            }
            // Sideways: each group is as many columns as it needs to stay above the riding buttons, the last group at the
            // right edge, with a wider gap between the groups.
            int fit = Mathf.Max(1, Mathf.FloorToInt((bottom - one.y - head - one.height) / (one.height + gap)) + 1);
            float right = one.xMax;
            cols = 1;
            for (int g = counts.Length - 1; g >= group; g--)
            {
                if (counts[g] == 0 && g != group) continue;
                cols = Mathf.Max(1, (counts[g] + fit - 1) / fit);
                float wide = cols * one.width + (cols - 1) * gap;
                if (g == group) return new Rect(right - wide, one.y, wide, head);
                right -= wide + gap * 2.5f;
            }
            return new Rect(right, one.y, one.width, head);
        }

        /// <summary>Place k of a group, when each group shows counts[g] buttons: left to right, row by row. The buttons of a
        /// last row that is not full are wider, so both edges of the group stay straight.</summary>
        public static Rect MenuPlace(int group, int k, int[] counts)
        {
            MenuGrid(out Rect one, out float gap, out _, out _, out _);
            Rect block = MenuBlock(group, counts, out int cols);
            int row = k / cols, col = k % cols, inRow = Mathf.Min(cols, counts[group] - row * cols);
            float w = (block.width - (inRow - 1) * gap) / inRow;
            return new Rect(block.x + col * (w + gap), block.yMax + row * (one.height + gap), w, one.height);
        }

        /// <summary>True for a button that would lie on the open three-dot list or on one of its headings (user, Dec 29,
        /// 2026: "Button overlay", B1940: the farm stand's button lay on "Pets and ranch" and on Pets). Every button drawn
        /// through RanchHud asks this and stays away until the list closes, so no script has to remember to. The list's own
        /// buttons and the three-dot button never count. An open panel has its own rule (B1424).</summary>
        public static bool UnderMenu(Rect r)
        {
            if (!MenuOpen || rowCount == 0 || r.width <= 0f || HorseChapter.UiLook.HudSpace.PanelOpen) return false;
            if (r == MenuRect()) return false;
            for (int i = 0; i < MostRows; i++) if (rowAt[i].width > 0f && rowAt[i] == r) return false;
            for (int g = 0; g < MenuGroups.Length; g++)
            {
                if (groupCount[g] == 0) continue;
                Rect head = MenuBlock(g, groupCount, out _);
                Rect last = MenuPlace(g, groupCount[g] - 1, groupCount);
                if (Overlap(r, Rect.MinMaxRect(head.x, head.y, head.xMax, last.yMax))) return true;
            }
            return false;
        }

        /// <summary>For the CI: with the list open, a button laid over its middle must hide and the list's own must not;
        /// what is wrong, or null.</summary>
        public static string UnderMenuTest()
        {
            if (!MenuOpen || rowCount == 0 || HorseChapter.UiLook.HudSpace.PanelOpen) return null;
            for (int i = 0; i < MostRows; i++)
            {
                if (rowPlace[i] < 0) continue;
                Rect row = MenuPlace(rowGroup[i], rowPlace[i], groupCount);
                Rect head = MenuBlock(rowGroup[i], groupCount, out _);
                var over = new Rect(row.x - row.width * 0.5f, row.y - row.height * 0.5f, row.width, row.height);
                if (!UnderMenu(over)) return $"a button over row {i} of the open list would still show";
                if (!UnderMenu(new Rect(head.x - head.width * 0.5f, head.y, head.width, head.height))) return $"a button over the heading of row {i} would still show";
                if (rowAt[i].width > 0f && UnderMenu(rowAt[i])) return $"row {i} of the open list hides itself";
            }
            return UnderMenu(MenuRect()) ? "the three-dot button hides itself" : null;
        }

        static GUIStyle headStyle;

        /// <summary>The groups' headings over the open list. No box, like a notice: a box would read as a button (B1785).</summary>
        public static void MenuHeadings()
        {
            if (Covered || Event.current.type != EventType.Repaint) return;
            if (headStyle == null) headStyle = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.LowerLeft, fontStyle = FontStyle.Bold, wordWrap = false, clipping = TextClipping.Overflow, padding = new RectOffset(0, 0, 0, 0) };
            for (int g = 0; g < MenuGroups.Length; g++)
            {
                if (groupCount[g] == 0) continue;
                Rect r = MenuBlock(g, groupCount, out _);
                if (HorseChapter.UiLook.HudSpace.Hidden(r)) continue;
                HorseChapter.UiLook.HudSpace.Reserve(r, "list heading");
                headStyle.fontSize = Mathf.Max(11, Mathf.RoundToInt(r.height * 0.72f));
                fitText.text = MenuGroups[g].name;
                float wide = headStyle.CalcSize(fitText).x;
                if (wide > r.width - 4f) headStyle.fontSize = Mathf.FloorToInt(headStyle.fontSize * (r.width - 4f) / wide);
                InkWords(new Rect(r.x + 2f, r.y, r.width - 2f, r.height), MenuGroups[g].name, headStyle, HorseChapter.UiLook.NoticeInk.Dark(r, MenuGroups[g].name));
            }
        }

        /// <summary>For the CI: lists of many sizes at this screen size; what is wrong with the first bad one, or null.</summary>
        public static string MenuGridTest()
        {
            var lists = new[]
            {
                new[] { 1, 0, 0, 0 }, new[] { 2, 2, 0, 2 }, new[] { 4, 4, 0, 3 }, new[] { 4, 4, 1, 3 }, new[] { 4, 6, 1, 3 },
                new[] { 4, 6, 2, 3 }, new[] { 4, 7, 2, 3 }, new[] { 4, 7, 3, 3 }, new[] { 3, 5, 2, 2 }, new[] { 0, 3, 0, 1 },
            };
            foreach (var counts in lists)
            {
                string name = string.Join("+", counts) + " buttons";
                var all = new List<Rect>();
                for (int g = 0; g < counts.Length; g++)
                {
                    if (counts[g] == 0) continue;
                    Rect head = MenuBlock(g, counts, out int cols);
                    all.Add(head);
                    if (head.x < GameScreen.safeArea.x) return $"{name}: group {g + 1} runs off the left edge";
                    for (int k = 0; k < counts[g]; k++)
                    {
                        Rect r = MenuPlace(g, k, counts);
                        bool starts = k % cols == 0, ends = k % cols == cols - 1 || k == counts[g] - 1;
                        if (starts && Mathf.Abs(r.x - head.x) > 0.5f || ends && Mathf.Abs(r.xMax - head.xMax) > 0.5f) return $"{name}: button {k + 1} of group {g + 1} leaves the group's edge ragged";
                        all.Add(r);
                    }
                }
                for (int i = 0; i < all.Count; i++)
                {
                    if (all[i].yMax > GameScreen.height - BottomInset || all[i].Overlaps(MenuRect())) return $"{name}: a button is off the screen or on the three-dot button";
                    for (int j = i + 1; j < all.Count; j++) if (Overlap(all[i], all[j])) return $"{name}: two pieces of the list overlap";
                }
            }
            return null;
        }

        static bool Overlap(Rect a, Rect b) => Mathf.Min(a.xMax, b.xMax) - Mathf.Max(a.x, b.x) > 0.5f && Mathf.Min(a.yMax, b.yMax) - Mathf.Max(a.y, b.y) > 0.5f;

        /// <summary>True when the point is on the open list (any row), so a touch there does not move the player.</summary>
        public static bool OverMenu(Vector2 gui, int rows)
        {
            if (MenuRect().Contains(gui)) return true;
            if (!MenuOpen) return false;
            for (int i = 0; i < rows; i++) if (MenuSlot(i).Contains(gui)) return true;
            return false;
        }

        static Texture2D up, down, dots, coin, gem;
        public static Texture2D ArrowUp => up != null ? up : (up = Draw(64, (x, y) => Triangle(x, y, true), Color.white));
        public static Texture2D ArrowDown => down != null ? down : (down = Draw(64, (x, y) => Triangle(x, y, false), Color.white));
        public static Texture2D Dots => dots != null ? dots : (dots = Draw(64, DotRow, Color.white));
        public static Texture2D Coin => coin != null ? coin : (coin = Draw(48, (x, y) => Disc(x, y, 0f, 0f, 0.86f), new Color(0.96f, 0.78f, 0.25f)));
        public static Texture2D Gem => gem != null ? gem : (gem = Draw(48, (x, y) => Mathf.Clamp01((0.84f - Mathf.Abs(x) - Mathf.Abs(y)) * 12f), new Color(0.45f, 0.75f, 0.98f)));

        // x and y run from -1 to 1 (y up); the result is how solid the pixel is.
        static float Triangle(float x, float y, bool pointsUp)
        {
            if (!pointsUp) y = -y;
            float half = (0.62f - y) * 0.62f;                       // wide at the base (y = -0.62), a point at y = 0.62
            if (y < -0.62f || y > 0.62f) return 0f;
            return Mathf.Clamp01((half - Mathf.Abs(x)) * 14f) * Mathf.Clamp01((y + 0.62f) * 14f);
        }

        static float Disc(float x, float y, float cx, float cy, float r)
        {
            float d = Mathf.Sqrt((x - cx) * (x - cx) + (y - cy) * (y - cy));
            return Mathf.Clamp01((r - d) * 12f);
        }

        static float DotRow(float x, float y)
        {
            return Mathf.Max(Disc(x, y, -0.6f, 0f, 0.19f), Mathf.Max(Disc(x, y, 0f, 0f, 0.19f), Disc(x, y, 0.6f, 0f, 0.19f)));
        }

        static Texture2D Draw(int size, System.Func<float, float, float> solid, Color tint)
        {
            var t = new Texture2D(size, size, TextureFormat.RGBA32, false) { hideFlags = HideFlags.HideAndDontSave, wrapMode = TextureWrapMode.Clamp };
            var px = new Color[size * size];
            for (int j = 0; j < size; j++)
                for (int i = 0; i < size; i++)
                {
                    float x = (i + 0.5f) / size * 2f - 1f, y = (j + 0.5f) / size * 2f - 1f;
                    px[j * size + i] = new Color(tint.r, tint.g, tint.b, solid(x, y));
                }
            t.SetPixels(px);
            t.Apply(false, true);
            return t;
        }
    }
}
