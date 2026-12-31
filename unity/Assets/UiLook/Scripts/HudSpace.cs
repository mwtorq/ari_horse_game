using System.Collections.Generic;
using UnityEngine;

namespace HorseChapter.UiLook
{
    /// <summary>
    /// Words and buttons never cover each other (user, Dec 25, 2026: "random text blurbs should never overlay
    /// buttons, and vice versa, no matter device or orientation. move them, etc. so they don't overlay", B1402).
    /// Every button drawn through RanchHud registers where it is, each frame. Every label and the box behind it
    /// (RanchHud.Label and RanchHud.Shape) asks here for a place: if its words would sit on a button, the words
    /// move to the nearest free place in the same edge or banner zone, or narrow and wrap beside the button.
    /// They never move into the middle of the screen, where the player and the horse are ("we don't
    /// necessarily want text blurbs right in the middle of the game/player space", user, Dec 25, B1231).
    /// What still overlaps after that is counted, and the CI HUD stills fail the build on it.
    /// </summary>
    public static class HudSpace
    {
        struct Placed { public Rect from, to; }
        struct Words_ { public Rect at; public string text; public bool notice; public Rect words; }

        static readonly List<Rect> buttons = new List<Rect>();
        // Open panels (B1424): a box behind words that takes 15% to 90% of the screen, such as Memory or the Bag.
        static readonly List<Rect> panels = new List<Rect>();
        static readonly List<Rect> panelsBuilding = new List<Rect>();
        // GUI.depth of the screen that drew each panel this pass: a button drawn from a screen further back (the
        // main HUD, depth 0, behind the Horses list at -12) is behind the panel whatever order IMGUI calls them in.
        static readonly List<int> depthsBuilding = new List<int>();
        static readonly List<Rect> building = new List<Rect>();
        // What one pass over the screens has placed so far. The layout pass keeps its own: on a phone Unity runs a screen
        // that needs one (HudCost) right before that screen draws, in the middle of the drawing pass. That used to wipe
        // the words the other screens had just drawn, so the stall notice landed on "Good morning!" (B1784).
        class Placing
        {
            public readonly List<Placed> moved = new List<Placed>();
            // Words already written this frame: later words keep off them too (text on text, B1233).
            public readonly List<Words_> written = new List<Words_>();
            public readonly List<(string text, Rect from, Rect to)> shifted = new List<(string, Rect, Rect)>();
            public void Clear() { moved.Clear(); written.Clear(); shifted.Clear(); }
        }
        static readonly Placing drawing = new Placing(), laying = new Placing();
        static Placing now = drawing;
        static EventType drawingType = EventType.Ignore;
        static int drawingFrame = -1;
        static List<Placed> moved => now.moved;
        static List<Words_> written => now.written;
        static List<(string text, Rect from, Rect to)> shifted => now.shifted;
        static int frame = -1;
        static EventType lastType = EventType.Repaint;

        /// <summary>Words that still sit on a button or on other words after placing, "text (where)", for the HUD stills (B1232).</summary>
        public static readonly List<string> Overlaps = new List<string>();

        /// <summary>Words that were moved off a button this run, for the HUD stills' log.</summary>
        public static int Moves { get; private set; }

        /// <summary>Where each labeled button was last drawn (the CI tap test finds Close by it).</summary>
        public static readonly System.Collections.Generic.Dictionary<string, Rect> Labeled = new System.Collections.Generic.Dictionary<string, Rect>();

        /// <summary>The kind of pass the screens are in now (layout, a press, a release, drawing). Not Event.current.type:
        /// inside a clipped list Unity answers Ignore for a press or release that is outside the list, and Used once a
        /// button has taken it. Reading those as new passes made a panel with a list forget its own backdrop half way
        /// through a tap, so its Close counted as something behind it and never got the tap (B1473).</summary>
        static EventType PassType
        {
            get
            {
                if (Event.current == null) return EventType.Repaint;
                var type = Event.current.rawType;
                return type == EventType.Used || type == EventType.Ignore ? lastType : type;
            }
        }

        static int panelFrame = -10;
        static void Roll()
        {
            // A new frame: the buttons of the last frame are where the buttons are (IMGUI draws each screen in
            // turn, so a label drawn before a button of a later screen still knows where that button is).
            // Each pass over the screens (layout, then drawing) places its words afresh.
            var type = PassType;
            bool newFrame = frame != Time.frameCount;
            if (type != lastType || newFrame)
            {
                // Each pass (layout, a tap, drawing) learns afresh which panels it has drawn so far: in the game the
                // drawing pass paints the screens behind a panel before it, so whatever the layout pass found must
                // not make those count as the panel's own (B1441: buttons showed behind Horses and Training).
                // A drawing pass that drew no panel means the panel closed.
                // With most screens skipping the layout pass (HudCost, B1728), that pass knows only a few of the open
                // panels, so it adds to what the last drawing pass found instead of replacing it.
                if (HudCost.On && lastType == EventType.Layout) panels.AddRange(panelsBuilding);
                else if (panelsBuilding.Count > 0 || lastType == EventType.Repaint)
                {
                    // In the game a panel counts as closed only after three frames without it (B1973: in the barn, with
                    // the hands' and the stalls' buttons up, the open Bag hid nothing on a phone; one pass that lost the
                    // panel let every button back). The stills, drawn by hand, keep the exact rule.
                    if (panelsBuilding.Count > 0 || !Application.isPlaying || Time.frameCount - panelFrame > 2) { panels.Clear(); panels.AddRange(panelsBuilding); }
                    if (panelsBuilding.Count > 0) panelFrame = Time.frameCount;
                }
                panelsBuilding.Clear(); depthsBuilding.Clear(); drawersBuilding.Clear();
                if (type == EventType.Repaint) drawnHidden.Clear();
                lastType = type;
                if (type == EventType.Layout) { now = laying; laying.Clear(); }
                else
                {
                    now = drawing;
                    if (type != drawingType || drawingFrame != Time.frameCount) { drawingType = type; drawingFrame = Time.frameCount; KeepWritten(); drawing.Clear(); }
                }
            }
            if (!newFrame) return;
            frame = Time.frameCount;
            if (building.Count > 0) { buttons.Clear(); buttons.AddRange(building); }
            building.Clear();
            NextLists();
        }

        /// <summary>CI panel stills: the screen drawing now (0 in the game), and the screens that drew a panel. In the
        /// game IMGUI gives no way to tell screens apart but their GUI.depth, so a panel's screen must be in front.</summary>
        public static int Drawer;
        public static string DrawerName = "";
        public static readonly HashSet<int> PanelDrawers = new HashSet<int>();
        static readonly List<int> drawersBuilding = new List<int>();

        /// <summary>Editor HUD stills: forget everything and start a frame drawn by hand.</summary>
        public static void BeginStill() { PanelDrawers.Clear(); InList = 0; drawnHidden.Clear(); panels.Clear(); panelsBuilding.Clear(); depthsBuilding.Clear(); drawersBuilding.Clear(); buttons.Clear(); building.Clear(); lists.Clear(); listsBuilding.Clear(); ForgetPlaced(); frame = Time.frameCount; }

        /// <summary>Editor HUD stills: the buttons found by the first pass count for the second.</summary>
        public static void NextPass() { panels.Clear(); panels.AddRange(panelsBuilding); panelsBuilding.Clear(); depthsBuilding.Clear(); drawersBuilding.Clear(); buttons.Clear(); buttons.AddRange(building); building.Clear(); NextLists(); ForgetPlaced(); }

        /// <summary>Lists open now (RanchHud.BeginScroll / EndScroll). Their rows are drawn in the list's own
        /// coordinates, so they are neither moved nor hidden by screen place (the theater horse list drew empty).</summary>
        static int InList, listFrame = -1;
        static EventType listType;

        /// <summary>A scrolling list begins (RanchHud.BeginScroll). A count left over from a frame that stopped
        /// half way (an exception in a list) is dropped.</summary>
        public static void ListBegin()
        {
            var type = PassType;
            if (listFrame != Time.frameCount || listType != type) InList = 0;
            listFrame = Time.frameCount; listType = type;
            InList++;
        }

        /// <summary>A scrolling list ends (RanchHud.EndScroll).</summary>
        public static void ListEnd() { InList = Mathf.Max(0, InList - 1); }

        // The part of the screen that the rows of each scrolling list fill, for notices only (B1844: "Saved: ..." lay on
        // the Profiles list's Rename button, because the buttons of a list were not known here at all). The whole filled
        // part counts, not each row, so a notice does not hop from gap to gap while the list scrolls.
        static readonly List<(Rect view, Rect rows)> lists = new List<(Rect, Rect)>(), listsBuilding = new List<(Rect, Rect)>();

        static void ListRow(Rect r)
        {
            if (InList == 0 || listFrame != Time.frameCount || !(Ranch.RanchHud.ListView is Rect view)) return;
            r.position += Ranch.RanchHud.ListShift;
            r = Rect.MinMaxRect(Mathf.Max(r.xMin, view.xMin), Mathf.Max(r.yMin, view.yMin), Mathf.Min(r.xMax, view.xMax), Mathf.Min(r.yMax, view.yMax));
            if (r.width < 2f || r.height < 2f) return;           // scrolled out of sight
            for (int i = 0; i < listsBuilding.Count; i++)
            {
                if (listsBuilding[i].view != view) continue;
                var a = listsBuilding[i].rows;
                listsBuilding[i] = (view, Rect.MinMaxRect(Mathf.Min(a.xMin, r.xMin), Mathf.Min(a.yMin, r.yMin), Mathf.Max(a.xMax, r.xMax), Mathf.Max(a.yMax, r.yMax)));
                return;
            }
            listsBuilding.Add((view, r));
        }

        static bool OnList(Rect box)
        {
            foreach (var l in lists) if (l.rows.Overlaps(box)) return true;
            foreach (var l in listsBuilding) if (l.rows.Overlaps(box)) return true;
            return false;
        }

        static void NextLists() { lists.Clear(); lists.AddRange(listsBuilding); listsBuilding.Clear(); }

        static bool Plain
        {
            get
            {
                if (InList > 0 && listFrame == Time.frameCount) return false;        // rows of a scrolling list use the list's own coordinates
                try { return GUI.matrix.isIdentity && GUIUtility.GUIToScreenPoint(Vector2.zero).sqrMagnitude < 0.01f; }
                catch (System.Exception) { return true; }        // outside a GUI frame (the stills' self-test)
            }
        }

        static readonly List<(Rect at, string label)> pressed = new List<(Rect, string)>();
        static EventType pressedType = EventType.Ignore;
        static int pressedFrame = -1;

        /// <summary>A button is drawn here this frame. Two buttons on top of each other are counted too
        /// (B1234: "Send to stall" partly covered Brush), and the HUD stills fail the build on them.</summary>
        public static void Button(Rect r, string label = null)
        {
            Roll();
            if (!string.IsNullOrEmpty(label)) Labeled[label] = new Rect(r.position + Ranch.RanchHud.ListShift, r.size);
            ListRow(r);
            if (!Plain || r.width <= 0f || r.height <= 0f) return;
            if (r.xMax < 0f || r.yMax < 0f || r.x > GameScreen.width || r.y > GameScreen.height) return;    // off the screen
            var type = PassType;
            // Two buttons on each other are judged on the drawing pass only: in the layout pass before it, a panel
            // opened this frame is not known yet, so the main screen's buttons it hides are still there.
            bool judge = type == EventType.Repaint;
            if (type != pressedType || pressedFrame != Time.frameCount) { pressed.Clear(); pressedType = type; pressedFrame = Time.frameCount; }
            string name = label ?? "";
            foreach (var (at, other) in pressed)
            {
                if (at == r && other == name) continue;          // the same button again
                if (!at.Overlaps(r)) continue;
                Rect o = Rect.MinMaxRect(Mathf.Max(at.xMin, r.xMin), Mathf.Max(at.yMin, r.yMin), Mathf.Min(at.xMax, r.xMax), Mathf.Min(at.yMax, r.yMax));
                if (o.width < 3f || o.height < 3f || !judge) continue;
                Note("button " + (name.Length > 0 ? name : "(picture)") + " on button " + (other.Length > 0 ? other : "(picture)"), o);
            }
            if (pressed.Count < 200) pressed.Add((r, name));
            if (!building.Contains(r)) building.Add(r);
        }

        // The words of the last pass, for things drawn before this pass has written its own.
        static readonly List<Words_> lastWritten = new List<Words_>();
        static void KeepWritten() { if (written.Count > 0) { lastWritten.Clear(); lastWritten.AddRange(written); } }
        static void ForgetPlaced() { KeepWritten(); drawing.Clear(); laying.Clear(); }

        /// <summary>True when a mark here (a pointer dot) would lie on a button or on words.</summary>
        public static bool Busy(Rect r)
        {
            Roll();
            if (OnButton(r, out _)) return true;
            foreach (var w in lastWritten) if (w.at.Overlaps(r)) return true;
            foreach (var w in written) if (w.at.Overlaps(r)) return true;
            return false;
        }

        /// <summary>Keeps a place of the main screen for its own words (the gait name): other words and boxes move off it
        /// as they do off a button, and a button drawn on it is counted as a clash. Call before drawing there.</summary>
        public static void Reserve(Rect r, string what) => Button(r, what);

        static bool OnButton(Rect box, out Rect hit)
        {
            hit = default;
            foreach (var b in buttons)
            {
                if (!b.Overlaps(box)) continue;
                // Words written on a button (a price, a count) belong to it, but only when they are written right after it.
                // Any other words that happen to lie wholly inside a button are in its way like the rest: the gait name
                // "Halt" fitted inside the Bag button on an upright iPhone and was taken for the button's own (B1554).
                if (b.Contains(new Vector2(box.xMin + 1f, box.yMin + 1f)) && b.Contains(new Vector2(box.xMax - 1f, box.yMax - 1f)) && OwnWords(b, box)) continue;
                // A panel holding its own buttons is not a blurb.
                if (!Movable(box) && box.Contains(b.min) && box.Contains(b.max)) continue;
                Rect o = Rect.MinMaxRect(Mathf.Max(b.xMin, box.xMin), Mathf.Max(b.yMin, box.yMin), Mathf.Min(b.xMax, box.xMax), Mathf.Min(b.yMax, box.yMax));
                if (o.width < 2f || o.height < 2f) continue;
                hit = b;
                return true;
            }
            return false;
        }

        // Words lying wholly inside button b are b's own: drawn after it in this pass with at most three more buttons in
        // between. An open panel lays out its own words, and there any button may carry them.
        static bool OwnWords(Rect b, Rect box)
        {
            if (Hold || InPanel(box)) return true;
            if (pressedType != PassType || pressedFrame != Time.frameCount) return false;
            for (int i = pressed.Count - 1; i >= 0 && i >= pressed.Count - 4; i--) if (pressed[i].at == b) return true;
            return false;
        }

        /// <summary>CI self-test: words that another part of the screen wrote wholly inside a button move off it, and a
        /// button's own words stay (B1554). Null when all is well.</summary>
        public static string InsideTest()
        {
            var style = new GUIStyle { fontSize = 20, alignment = TextAnchor.MiddleCenter, font = HorseChapter.Fonts.GameFont.Regular };
            float w = GameScreen.width, h = GameScreen.height;
            var bag = new Rect(w * 0.1f, h * 0.1f, w * 0.25f, h * 0.08f);
            try
            {
                for (int pass = 0; pass < 2; pass++)
                {
                    if (pass == 0) BeginStill(); else NextPass();
                    pressed.Clear();
                    Button(bag, "Bag");
                    if (pass == 1 && Label(bag, "3", style) != bag) return "a button's own words were moved off it";
                    for (int i = 0; i < 5; i++) Button(new Rect(w * 0.8f, h * (0.3f + i * 0.1f), w * 0.1f, h * 0.05f), "Other " + i);
                }
                var at = Words(Label(bag, "Halt", style), "Halt", style);
                return at.Overlaps(bag) ? "words inside another part's button stayed on it" : null;
            }
            finally { BeginStill(); pressed.Clear(); }
        }

        // Other words already written this frame that these words would cover. The same words a few pixels
        // away are their own drop shadow, and are left alone.
        static bool OnWords(Rect box, string text)
        {
            if (text == null) return false;
            foreach (var w in written)
            {
                if (w.text == text || !w.at.Overlaps(box)) continue;
                Rect o = Rect.MinMaxRect(Mathf.Max(w.at.xMin, box.xMin), Mathf.Max(w.at.yMin, box.yMin), Mathf.Min(w.at.xMax, box.xMax), Mathf.Min(w.at.yMax, box.yMax));
                if (w.notice && o.width > 2f && o.height > 2f) return true;          // a notice: nothing touches it
                float least = Mathf.Min(w.at.width * w.at.height, box.width * box.height);
                if (o.width * o.height > least * 0.2f && o.height > 3f) return true;
            }
            return false;
        }

        static bool OnWordsAt(Rect box, string text, out Rect at)
        {
            at = default;
            if (text == null) return false;
            foreach (var w in written)
                if (w.text != text && w.at.Overlaps(box)) { at = w.at; return OnWords(box, text); }
            return false;
        }

        static bool Taken(Rect box, string text) => (Hold ? OnButtonNow(box) : OnButton(box, out _)) || OnWords(box, text);

        // On a page that hides the whole HUD (the world map) only the buttons drawn so far in this pass count:
        // the HUD's buttons from before the page covered it are not on screen.
        static bool OnButtonNow(Rect box)
        {
            var type = PassType;
            if (type != pressedType || pressedFrame != Time.frameCount) return false;
            foreach (var (b, _) in pressed)
            {
                if (!b.Overlaps(box)) continue;
                if (b.Contains(new Vector2(box.xMin + 1f, box.yMin + 1f)) && b.Contains(new Vector2(box.xMax - 1f, box.yMax - 1f))) continue;
                Rect o = Rect.MinMaxRect(Mathf.Max(b.xMin, box.xMin), Mathf.Max(b.yMin, box.yMin), Mathf.Min(b.xMax, box.xMax), Mathf.Min(b.yMax, box.yMax));
                if (o.width >= 2f && o.height >= 2f) return true;
            }
            return false;
        }

        static Rect Middle => new Rect(GameScreen.width * 0.3f, GameScreen.height * 0.3f, GameScreen.width * 0.4f, GameScreen.height * 0.4f);

        static bool Allowed(Rect r, bool wasMiddle)
        {
            var s = GameScreen.safeArea;
            float top = GameScreen.height - s.yMax;
            if (r.xMin < s.xMin - 1f || r.xMax > s.xMax + 1f || r.yMin < top - 1f || r.yMax > top + s.height + 1f) return false;
            return wasMiddle || !r.Overlaps(Middle);
        }

        // Only notices and blurbs move: not full panels, and not text inside a scroll view or a scaled group.
        // Words and boxes inside an open panel are laid out by that panel and stay where it put them (moving a job
        // row's card off its own Take job button shuffled the whole city jobs page); a clash there is reported.
        /// <summary>A full-screen page that lays out its own words (the world map) sets this while it draws:
        /// nothing on it moves, and a clash is only reported.</summary>
        public static bool Hold;

        static bool Movable(Rect r) => !Hold && Plain && r.width * r.height < GameScreen.width * GameScreen.height * 0.2f && !InPanel(r);

        static bool InPanel(Rect r)
        {
            foreach (var p in panels)
                if (r.xMin >= p.xMin - 1f && r.yMin >= p.yMin - 1f && r.xMax <= p.xMax + 1f && r.yMax <= p.yMax + 1f && r != p) return true;
            return false;
        }

        /// <summary>Hidden this frame because a panel is open and this lies outside it (B1424: "when things like
        /// the Memory box are selected to pop up, other buttons/boxes should hide until Memory is closed - should
        /// NEVER HAVE OVERLAYS"). What belongs to the panel (inside it, or within half a button's height of its edge,
        /// such as its Close) stays.</summary>
        // What the last drawing pass showed or hid, by place. A tap's press and release (and any other input) get the
        // same answer, so a button the player sees takes its tap, and one hidden behind a panel does not (B1473). A button
        // that was not at this place in the last drawing pass is judged afresh.
        static readonly Dictionary<Rect, bool> drawnHidden = new Dictionary<Rect, bool>();

        /// <summary>CI tap test: forget what the last drawing pass showed, as when a page has just changed size, so the
        /// press and release have to find the panel's own buttons by themselves.</summary>
        public static void ForgetDrawn() { drawnHidden.Clear(); }

        public static bool Hidden(Rect r)
        {
            Roll();
            var type = PassType;
            if (type != EventType.Repaint && type != EventType.Layout && drawnHidden.TryGetValue(r, out bool shown)) return shown;
            bool h = Judge(r);
            if (type == EventType.Repaint && Plain) drawnHidden[r] = h;
            return h;
        }

        /// <summary>CI tap test: why the last thing was hidden.</summary>
        public static string Why = "";

        static bool Judge(Rect r)
        {
            if (Hold || panels.Count == 0 || !Plain) return false;
            float m = Mathf.Max(30f, Ranch.RanchHud.ButtonBase * 0.075f) * 0.5f;
            // Drawn after an open panel's backdrop and inside it (or by its edge, as its Close): the panel's own.
            // Anything else, outside it or drawn before it (the screen underneath: the clock showed through the
            // city jobs page), stays hidden.
            int depth = Depth;
            for (int i = 0; i < panelsBuilding.Count; i++)
            {
                var p = panelsBuilding[i];
                var near = new Rect(p.x - m, p.y - m, p.width + m * 2f, p.height + m * 2f);
                if (!near.Contains(r.min) || !near.Contains(r.max) || depth > depthsBuilding[i]) continue;
                // CI panel stills: another screen's words or icons drawn as if they were this panel's own.
                if (Drawer != 0 && drawersBuilding[i] != 0 && drawersBuilding[i] != Drawer && PassType == EventType.Repaint) Note(DrawerName + " draws over an open panel", r);
                return false;
            }
            HiddenCount++;
            if (Ranch.RanchHud.WatchLabel != null) Why = $"panels {panels.Count}, this pass {panelsBuilding.Count} [{string.Join("; ", panelsBuilding)}] depths [{string.Join(",", depthsBuilding)}], depth now {depth}";
            return true;
        }

        /// <summary>True when an open panel lies over this place, so a button of the main screen drawn there
        /// (the three-dot button) stays hidden until it closes (B1431: an open panel hides everything else).</summary>
        public static bool UnderPanel(Rect r)
        {
            Roll();
            if (!Plain) return false;
            foreach (var p in panels) if (p.Overlaps(r)) return true;
            return false;
        }

        /// <summary>A panel is open (the PC's keys then move from button to button, B1701).</summary>
        public static bool PanelOpen => panels.Count > 0;

        /// <summary>Things hidden behind an open panel this run, for the HUD stills' log.</summary>
        public static int HiddenCount { get; private set; }

        static int Depth { get { try { return GUI.depth; } catch (System.Exception) { return 0; } } }

        static void Panel(Rect r)
        {
            if (Hold || !Plain) return;                // the world map is a whole page that hides the HUD itself
            float share = r.width * r.height / Mathf.Max(1f, GameScreen.width * GameScreen.height);
            // Up to nearly the whole screen (the Horses list fills most of an upright phone, B1441); a box over all
            // of it is a fade, not a panel.
            if (share >= 0.15f && share < 0.985f && !panelsBuilding.Contains(r)) { panelsBuilding.Add(r); depthsBuilding.Add(Depth); drawersBuilding.Add(Drawer); if (Drawer != 0) PanelDrawers.Add(Drawer); }
        }

        // A box that every button it touches lies wholly inside, with room to spare, is a small panel (the
        // Memory page on a phone, the map's place chooser) and stays put: moving it left its own words and
        // buttons on the bare game view (B1448).
        static bool HoldsButtons(Rect r)
        {
            bool any = false;
            foreach (var b in buttons)
            {
                if (!b.Overlaps(r)) continue;
                if (!(r.Contains(b.min) && r.Contains(b.max))) return false;
                if (r.width * r.height < b.width * b.height * 3f) return false;
                any = true;
            }
            return any;
        }

        // A box of the size that goes behind a line of words: not an icon, a thin bar or an open panel.
        static bool Backdrop(Rect r) => r.height >= Ranch.RanchHud.ButtonFont * 1.2f && r.width >= r.height * 1.5f
            && r.width * r.height < GameScreen.width * GameScreen.height * 0.15f;

        /// <summary>The place for a box behind words (RanchHud.Shape with a plain backdrop).</summary>
        public static Rect Box(Rect r)
        {
            Roll();
            Panel(r);
            foreach (var m in moved) if (m.from == r) return m.to;
            // What lies on a moved box goes with it, as its words do (the theater cue's time bar stayed behind and
            // covered the cue's hint).
            foreach (var m in moved)
                if (m.from.Contains(r.min) && m.from.Contains(r.max - Vector2.one * 0.5f)) return new Rect(r.position + m.to.position - m.from.position, r.size);
            if (!Movable(r)) return r;
            bool onWords = Backdrop(r) && OnWords(r, "");
            if ((!OnButton(r, out _) && !onWords) || HoldsButtons(r)) return r;
            var to = Free(r, r, null, null);
            if (to != r) moved.Add(new Placed { from = r, to = to });
            // A box is drawn over what is there already, so words under it are lost (B1554: the "No camping" note's box
            // lay on the gait name on a sideways phone, and only words on words were checked).
            if (PassType == EventType.Repaint && Backdrop(to) && OnWords(to, "")) Note("a box covers words", to);
            return to;
        }

        /// <summary>The place for a whole panel of words that draws its own text inside (a speech bubble): off
        /// every button, as near as it can stay. Nothing inside it moves on its own afterwards.</summary>
        public static Rect Place(Rect r)
        {
            Roll();
            if (Hold || !Plain || !OnButton(r, out _)) return r;
            var to = Free(r, r, null, null);
            if (to != r) Moves++;
            return to;
        }

        static readonly GUIContent content = new GUIContent();

        /// <summary>The box the words of a label take up inside its rect, by the style's alignment.</summary>
        public static Rect Words(Rect r, string text, GUIStyle style)
        {
            content.text = text;
            float w = Mathf.Min(r.width, style.CalcSize(content).x);
            float h = style.wordWrap ? Mathf.Min(r.height, style.CalcHeight(content, r.width)) : Mathf.Min(r.height, style.CalcSize(content).y);
            if (style.wordWrap && style.CalcSize(content).x > r.width) w = r.width;
            int a = (int)style.alignment;
            float x = (a % 3) == 0 ? r.x : (a % 3) == 1 ? r.x + (r.width - w) * 0.5f : r.xMax - w;
            float y = (a / 3) == 0 ? r.y : (a / 3) == 1 ? r.y + (r.height - h) * 0.5f : r.yMax - h;
            return new Rect(x, y, w, h);
        }

        /// <summary>The place for a label: its own rect, or the rect its backdrop moved to, or the nearest free
        /// place off the buttons in its own zone.</summary>
        public static Rect Label(Rect r, string text, GUIStyle style)
        {
            Roll();
            if (string.IsNullOrEmpty(text) || style == null) return r;
            foreach (var m in moved)
                if (m.from.Contains(r.center) && m.from.Overlaps(r))
                { r.position += m.to.position - m.from.position; break; }
            // A drop shadow follows its words: the same text a few pixels away moves the same way.
            foreach (var sh in shifted)
                if (sh.text == text && Mathf.Abs(sh.from.x - r.x) < 6f && Mathf.Abs(sh.from.y - r.y) < 6f)
                    return new Rect(r.position + (sh.to.position - sh.from.position), sh.to.size);
            var words = Words(r, text, style);
            ListRow(words);
            if (!Plain) return r;
            if (!Taken(words, text)) { Write(words, text); return r; }
            if (!Movable(r)) { Note(text, words); Write(words, text); return r; }
            var to = Free(r, words, text, style);
            var now = Words(to, text, style);
            if (Taken(now, text)) Note(text, now); else Moves++;
            if (to != r) shifted.Add((text, r, to));
            Write(now, text);
            return to;
        }

        /// <summary>The place for a notice (RanchHud.Notice): off every button, every word and every other
        /// notice, so notices stack instead of covering each other (B1784). It keeps out of the middle of the screen
        /// unless there is no other free place, since two notices on top of each other can't be read at all.</summary>
        public static Rect Notice(Rect r, string text)
        {
            Roll();
            if (!Plain) return r;
            var at = r;
            // Over an open panel too: a notice is not part of the panel's own layout (B1844).
            if (!Hold && (OnButton(r, out _) || OnWords(r, text) || OnList(r)))
            {
                at = Search(r, r, null, null, false, true);
                if (at == r) at = Search(r, r, null, null, true, true);
                if (at == r && (OnButton(r, out _) || OnWords(r, text)))       // no room beside the list: at least off the buttons outside it
                {
                    at = Search(r, r, null, null, false);
                    if (at == r) at = Search(r, r, null, null, true);
                }
                if (at != r) Moves++; else if (Movable(r)) Note(text, r);
            }
            float gap = Mathf.Max(3f, r.height * 0.06f);
            if (written.Count < 200) written.Add(new Words_ { at = new Rect(at.x - gap, at.y - gap, at.width + gap * 2f, at.height + gap * 2f), text = text, notice = true, words = at });
            return at;
        }

        /// <summary>Where the notice whose words begin like this was placed in the pass just drawn, or null (the CI's check).</summary>
        public static Rect? NoticeAt(string begins)
        {
            // Drawn words carry the curly apostrophe (B1925); a check may ask with either one.
            begins = begins.Replace('\'', '\u2019');
            foreach (var w in drawing.written) if (w.notice && w.text.Replace('\'', '\u2019').StartsWith(begins, System.StringComparison.Ordinal)) return w.words;
            return null;
        }

        /// <summary>CI self-test: two notices for the same spot stack, also when the second one's screen runs its layout in
        /// the middle of the drawing pass, as on a phone (B1784). Null when all is well.</summary>
        public static string StackTest()
        {
            var keep = Event.current;
            float w = GameScreen.width, h = GameScreen.height;
            var one = new Rect(w * 0.2f, h * 0.2f, w * 0.6f, h * 0.07f);
            var two = new Rect(w * 0.22f, h * 0.22f, w * 0.56f, h * 0.06f);
            try
            {
                BeginStill();
                Event.current = new Event { type = EventType.Repaint };
                Rect a = Notice(one, "First notice");
                Event.current = new Event { type = EventType.Layout };
                Notice(two, "Second notice");
                Event.current = new Event { type = EventType.Repaint };
                Rect b = Notice(two, "Second notice");
                return a.Overlaps(b) ? "the second notice was drawn on the first" : null;
            }
            finally { Event.current = keep; BeginStill(); }
        }

        /// <summary>CI self-test: a notice keeps off the buttons and words in a scrolling list (B1844). Null when all is well.</summary>
        public static string ListTest()
        {
            var keep = Event.current;
            float w = GameScreen.width, h = GameScreen.height;
            var rows = new Rect(w * 0.05f, h * 0.2f, w * 0.9f, h * 0.15f);
            try
            {
                BeginStill();
                Event.current = new Event { type = EventType.Repaint };
                listsBuilding.Add((new Rect(w * 0.05f, h * 0.2f, w * 0.9f, h * 0.6f), rows));
                NextPass();
                return Notice(new Rect(w * 0.3f, h * 0.24f, w * 0.4f, h * 0.05f), "Saved").Overlaps(rows) ? "a notice was drawn on a list's rows" : null;
            }
            finally { Event.current = keep; BeginStill(); }
        }

        static void Write(Rect at, string text) { if (written.Count < 200) written.Add(new Words_ { at = at, text = text }); }

        /// <summary>Counts a layout problem for the HUD stills (a list that loses width, B1430).</summary>
        public static void Problem(string what, Rect at) => Note(what, at);

        /// <summary>The still being drawn (HUD stills), named in each problem line.</summary>
        public static string Where = "";

        static void Note(string text, Rect at)
        {
            if (Overlaps.Count >= 100) return;
            string line = (Where.Length > 0 ? Where + ": " : "") + $"\"{(text.Length > 40 ? text.Substring(0, 40) + "..." : text)}\" at {at.x:F0},{at.y:F0} {at.width:F0}x{at.height:F0}";
            if (!Overlaps.Contains(line)) Overlaps.Add(line);
        }

        // Nearest free place: first narrower beside the buttons (the words wrap), then up or down, then left or
        // right, in steps of a quarter of the box's height, never off the safe area and never into the middle.
        static Rect Free(Rect r, Rect words, string text, GUIStyle style)
        {
            // Out of the middle if at all possible, even for words that started there; only if nothing else is
            // free may they stay in the middle.
            var strict = Search(r, words, text, style, false);
            if (strict != r || !words.Overlaps(Middle)) return strict;
            return Search(r, words, text, style, true);
        }

        static Rect Search(Rect r, Rect words, string text, GUIStyle style, bool wasMiddle, bool offLists = false)
        {
            Rect Test(Rect c) => text == null ? c : Words(c, text, style);
            // The words, not the rect they sit in, must stay on the safe area and out of the middle.
            bool Clear(Rect c) { var t = Test(c); return Allowed(t, wasMiddle) && !OnButton(t, out _) && !OnWords(t, text ?? "") && !(offLists && OnList(t)); }
            if (OnButton(words, out var b) || OnWordsAt(words, text, out b))
            {
                // Narrow: keep the side of the rect away from the button.
                var left = Rect.MinMaxRect(r.xMin, r.yMin, b.xMin - 6f, r.yMax);
                var right = Rect.MinMaxRect(b.xMax + 6f, r.yMin, r.xMax, r.yMax);
                foreach (var c in new[] { left, right })
                {
                    if (text == null || c.width < r.width * 0.45f || c.width < 60f) continue;
                    content.text = text;
                    if (style.wordWrap && style.CalcHeight(content, c.width) > Mathf.Max(r.height, style.CalcHeight(content, r.width)) * 2.2f) continue;
                    if (Clear(c)) return c;
                }
            }
            float step = Mathf.Max(4f, r.height * 0.25f);
            for (int k = 1; k <= 60; k++)
            {
                float d = step * k;
                var up = new Rect(r.x, r.y - d, r.width, r.height);
                var down = new Rect(r.x, r.y + d, r.width, r.height);
                // Top text moves down first and bottom text up first, so it stays near its edge.
                bool topHalf = r.center.y < GameScreen.height * 0.5f;
                if (topHalf) { if (Clear(down)) return down; if (Clear(up)) return up; }
                else { if (Clear(up)) return up; if (Clear(down)) return down; }
                var l = new Rect(r.x - d, r.y, r.width, r.height);
                var rr = new Rect(r.x + d, r.y, r.width, r.height);
                if (Clear(l)) return l;
                if (Clear(rr)) return rr;
            }
            return r;
        }
    

        /// <summary>The HUD stills' test of the open-panel rule (B1424): with a panel open, a button beside it is
        /// hidden and the panel's own Close stays. Returns what went wrong, or null.</summary>
        public static string PanelTest()
        {
            BeginStill();
            float w = GameScreen.width, h = GameScreen.height;
            var panel = new Rect(w * 0.25f, h * 0.2f, w * 0.5f, h * 0.6f);
            Panel(panel);
            NextPass();
            string bad = null;
            if (!Hidden(new Rect(w * 0.02f, h * 0.02f, w * 0.1f, h * 0.06f))) bad = "a top-left button stayed while a panel was open";
            if (!Hidden(new Rect(panel.x + 20f, panel.y + 20f, w * 0.1f, h * 0.05f))) bad = "words of the screen underneath showed through the panel";
            Panel(panel);
            if (Hidden(new Rect(panel.x + 10f, panel.yMax - h * 0.1f, w * 0.12f, h * 0.07f))) bad = "the panel's own button was hidden";
            BeginStill();
            return bad;
        }
    }
}
