using System.Collections.Generic;
using UnityEngine;

namespace HorseChapter.UiLook
{
    /// <summary>
    /// Words and buttons never cover each other (user, Dec 25, 2026: "random text blurbs should never overlay
    /// buttons, and vice versa, no matter device or orientation. move them, etc. so they don't overlay", B1230).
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

        static readonly List<Rect> buttons = new List<Rect>();
        static readonly List<Rect> building = new List<Rect>();
        static readonly List<Placed> moved = new List<Placed>();
        static int frame = -1;

        /// <summary>Words that still sit on a button after placing, "text (where)", for the HUD stills (B1232).</summary>
        public static readonly List<string> Overlaps = new List<string>();

        /// <summary>Words that were moved off a button this run, for the HUD stills' log.</summary>
        public static int Moves { get; private set; }

        static void Roll()
        {
            // A new frame: the buttons of the last frame are where the buttons are (IMGUI draws each screen in
            // turn, so a label drawn before a button of a later screen still knows where that button is).
            if (frame == Time.frameCount) return;
            frame = Time.frameCount;
            if (building.Count > 0) { buttons.Clear(); buttons.AddRange(building); }
            building.Clear();
            moved.Clear();
        }

        /// <summary>Editor HUD stills: forget everything and start a frame drawn by hand.</summary>
        public static void BeginStill() { buttons.Clear(); building.Clear(); moved.Clear(); frame = Time.frameCount; }

        /// <summary>Editor HUD stills: the buttons found by the first pass count for the second.</summary>
        public static void NextPass() { buttons.Clear(); buttons.AddRange(building); building.Clear(); moved.Clear(); }

        static bool Plain => GUI.matrix.isIdentity && GUIUtility.GUIToScreenPoint(Vector2.zero).sqrMagnitude < 0.01f;

        /// <summary>A button is drawn here this frame.</summary>
        public static void Button(Rect r)
        {
            Roll();
            if (!Plain || r.width <= 0f || r.height <= 0f) return;
            if (!building.Contains(r)) building.Add(r);
        }

        static bool OnButton(Rect box, out Rect hit)
        {
            hit = default;
            foreach (var b in buttons)
            {
                if (!b.Overlaps(box)) continue;
                // Words written on a button (a price, a count) belong to it.
                if (b.Contains(new Vector2(box.xMin + 1f, box.yMin + 1f)) && b.Contains(new Vector2(box.xMax - 1f, box.yMax - 1f))) continue;
                // A panel holding its own buttons is not a blurb.
                if (box.Contains(b.min) && box.Contains(b.max)) continue;
                Rect o = Rect.MinMaxRect(Mathf.Max(b.xMin, box.xMin), Mathf.Max(b.yMin, box.yMin), Mathf.Min(b.xMax, box.xMax), Mathf.Min(b.yMax, box.yMax));
                if (o.width < 2f || o.height < 2f) continue;
                hit = b;
                return true;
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
        static bool Movable(Rect r) => Plain && r.width * r.height < GameScreen.width * GameScreen.height * 0.2f;

        /// <summary>The place for a box behind words (RanchHud.Shape with a plain backdrop).</summary>
        public static Rect Box(Rect r)
        {
            Roll();
            foreach (var m in moved) if (m.from == r) return m.to;
            if (!Movable(r) || !OnButton(r, out _)) return r;
            var to = Free(r, r, null, null);
            if (to != r) moved.Add(new Placed { from = r, to = to });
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
            var words = Words(r, text, style);
            if (!OnButton(words, out _)) return r;
            if (!Movable(r)) { Note(text, words); return r; }
            var to = Free(r, words, text, style);
            var now = Words(to, text, style);
            if (OnButton(now, out _)) Note(text, now); else Moves++;
            return to;
        }

        static void Note(string text, Rect at)
        {
            if (Overlaps.Count >= 100) return;
            string line = $"\"{(text.Length > 40 ? text.Substring(0, 40) + "..." : text)}\" at {at.x:F0},{at.y:F0} {at.width:F0}x{at.height:F0}";
            if (!Overlaps.Contains(line)) Overlaps.Add(line);
        }

        // Nearest free place: first narrower beside the buttons (the words wrap), then up or down, then left or
        // right, in steps of a quarter of the box's height, never off the safe area and never into the middle.
        static Rect Free(Rect r, Rect words, string text, GUIStyle style)
        {
            bool wasMiddle = r.Overlaps(Middle);
            Rect Test(Rect c) => text == null ? c : Words(c, text, style);
            bool Clear(Rect c) => Allowed(c, wasMiddle) && !OnButton(Test(c), out _);
            if (OnButton(words, out var b))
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
    }
}
