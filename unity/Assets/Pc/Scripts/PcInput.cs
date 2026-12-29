using System.Collections.Generic;
using UnityEngine;

namespace PcPlay
{
    /// <summary>
    /// The Windows PC version's controls (B1701): the same game and the same screens as iPhone, iPad and Android,
    /// played with a mouse and keyboard or a gamepad. Nothing here runs on a phone or tablet (<see cref="On"/>).
    ///
    /// Every button of the game is drawn through RanchHud.Button, so this is done once, there, for all of them:
    /// each button on the main screen gets a key (by its words, or by its place in the riding column, or else a
    /// number), shown on a small key cap at its corner, and pressing the key is the same as clicking the button.
    /// A new feature's buttons therefore work on a PC without any code of their own. While a panel, a list, the
    /// menu or the map is open, the arrow keys (or the gamepad's left stick and D-pad) move the mouse pointer from
    /// button to button and Enter (or the pad's A) clicks.
    /// </summary>
    public static class PcInput
    {
        /// <summary>True on a computer. Editor stills can ask for it with <see cref="ForStill"/>.</summary>
        public static bool On => still || Desktop;
        static bool still;
        /// <summary>Editor HUD stills: draw the screens as on a PC.</summary>
        public static void ForStill(bool on) { still = on; }

        static int desktop = -1;
        static bool Desktop
        {
            get
            {
                if (desktop < 0)
                {
                    var p = Application.platform;
                    desktop = p == RuntimePlatform.WindowsPlayer || p == RuntimePlatform.LinuxPlayer || p == RuntimePlatform.OSXPlayer ? 1 : 0;
                }
                return desktop == 1;
            }
        }

        // ------------------------------------------------------------------ settings (PcSettings shows them)

        /// <summary>Mouse look: true = moving the mouse always looks round (hold Alt for the pointer); false = hold
        /// the right mouse button to look.</summary>
        public static bool AlwaysLook { get => PlayerPrefs.GetInt("pc_always_look", 0) == 1; set => PlayerPrefs.SetInt("pc_always_look", value ? 1 : 0); }
        public static bool InvertLook { get => PlayerPrefs.GetInt("pc_invert_look", 0) == 1; set => PlayerPrefs.SetInt("pc_invert_look", value ? 1 : 0); }
        public static bool KeyHints { get => PlayerPrefs.GetInt("pc_key_hints", 1) == 1; set => PlayerPrefs.SetInt("pc_key_hints", value ? 1 : 0); }
        /// <summary>Look speed, 1 to 9; 5 is normal.</summary>
        public static int LookSpeed { get => Mathf.Clamp(PlayerPrefs.GetInt("pc_look_speed", 5), 1, 9); set => PlayerPrefs.SetInt("pc_look_speed", value); }

        // ------------------------------------------------------------------ the buttons on screen

        struct Btn { public Rect at; public string label; public bool hold, on, clipped; }
        struct Key { public KeyCode key; public PadButton pad; public string cap; }

        static List<Btn> shown = new List<Btn>(), drawing = new List<Btn>();
        static readonly Dictionary<Rect, Key> keys = new Dictionary<Rect, Key>();
        static readonly HashSet<KeyCode> usedKeys = new HashSet<KeyCode>();
        static readonly HashSet<PadButton> usedPads = new HashSet<PadButton>();

        static bool fire;
        static Rect fireAt;
        static string fireLabel;
        static int fireFrame;

        // Hold-down buttons (Jump, Dive, Up, Tight turn) whose key is held, by their words: their place can change
        // while they are held.
        static readonly Dictionary<string, Key> holding = new Dictionary<string, Key>();

        /// <summary>RanchHud asks before it draws a button: was its key pressed? Answered in the frame's layout
        /// pass, once, so whatever the button opens is there for the drawing pass.</summary>
        public static bool Fired(Rect r, string label)
        {
            if (!fire || Event.current == null || Event.current.type != EventType.Layout) return false;
            r.position += Ranch.RanchHud.ListShift;
            if (r != fireAt || (label ?? "") != fireLabel) return false;
            fire = false;
            return GUI.enabled;
        }

        /// <summary>RanchHud asks for a hold-down button: is its key held?</summary>
        public static bool Held(string label) => holding.Count > 0 && label != null && GUI.enabled
            && (holding.ContainsKey(label) || label == "Down" && holding.ContainsKey("Dive"));      // Dive turns into Down as you go under

        /// <summary>RanchHud tells of every button it has drawn; the button's key cap is drawn on it here.</summary>
        public static void Seen(Rect r, string label, bool hold)
        {
            if (!On || Event.current == null || Event.current.type != EventType.Repaint) return;
            r.position += Ranch.RanchHud.ListShift;
            var list = Ranch.RanchHud.ListView;
            if (r.width <= 1f || r.height <= 1f || r.xMax < 0f || r.yMax < 0f || r.x > GameScreen.width || r.y > GameScreen.height) return;
            drawing.Add(new Btn { at = r, label = label ?? "", hold = hold, on = GUI.enabled, clipped = list.HasValue && !list.Value.Contains(r.center) });
            if (list.HasValue || !KeyHints || Pointing) return;
            Key k;
            if (still) { usedKeys.Clear(); usedPads.Clear(); if (!Choose(r, label ?? "", out k)) return; }
            else if (!keys.TryGetValue(r, out k)) return;
            Cap(r, still || !PadLast ? k.cap : Pad.Name(k.pad));
        }

        static GUIStyle capStyle;

        // A key cap on the button's top left corner, half outside it, so it stays off the button's words.
        static void Cap(Rect r, string text)
        {
            if (string.IsNullOrEmpty(text)) return;
            if (capStyle == null) capStyle = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = false, clipping = TextClipping.Overflow, padding = new RectOffset(0, 0, 0, 0) };
            float h = Mathf.Clamp(r.height * 0.36f, 13f, 40f);
            capStyle.fontSize = Mathf.RoundToInt(h * 0.72f);
            float w = Mathf.Max(h, h * (0.5f + 0.48f * text.Length));
            var c = new Rect(Mathf.Max(1f, r.x - h * 0.4f), Mathf.Max(1f, r.y - h * 0.45f), w, h);
            var keep = GUI.color;
            GUI.color = new Color(0.1f, 0.07f, 0.05f, 0.95f);
            GUI.DrawTexture(c, Texture2D.whiteTexture);
            GUI.color = new Color(0.98f, 0.93f, 0.82f, 1f);
            GUI.DrawTexture(new Rect(c.x + 1f, c.y + 1f, c.width - 2f, c.height - 2f), Texture2D.whiteTexture);
            GUI.color = Color.white;
            capStyle.normal.textColor = new Color(0.16f, 0.1f, 0.06f, 1f);
            GUI.Label(c, text, capStyle);
            GUI.color = keep;
        }

        // ------------------------------------------------------------------ which key for which button

        static readonly KeyCode[] Column = { KeyCode.E, KeyCode.R, KeyCode.F, KeyCode.G, KeyCode.T, KeyCode.V, KeyCode.Y, KeyCode.H, KeyCode.N };
        static readonly KeyCode[] Beside = { KeyCode.Q, KeyCode.Z, KeyCode.C, KeyCode.X, KeyCode.J, KeyCode.K };
        static readonly PadButton[] ColumnPads = { PadButton.X, PadButton.Y, PadButton.B, PadButton.RB, PadButton.LB };

        static bool Same(Rect a, Rect b) => Mathf.Abs(a.x - b.x) < 2f && Mathf.Abs(a.y - b.y) < 2f && Mathf.Abs(a.width - b.width) < 2f;

        static bool Take(out Key k, KeyCode key, PadButton pad, string cap = null)
        {
            k = default;
            if (key != KeyCode.None && !usedKeys.Add(key)) return false;
            if (pad != PadButton.None && !usedPads.Add(pad)) pad = PadButton.None;
            k = new Key { key = key, pad = pad, cap = cap ?? key.ToString() };
            return true;
        }

        /// <summary>The key for a button by its words, or by its place in the action columns on the right.</summary>
        static bool Choose(Rect r, string label, out Key k)
        {
            switch (label)
            {
                case "Jump": return Take(out k, KeyCode.Space, PadButton.A, "Space");
                case "Up": return Take(out k, KeyCode.Space, PadButton.A, "Space");
                case "Dive": case "Down": return Take(out k, KeyCode.LeftControl, PadButton.LT, "Ctrl");
                case "Tight turn": return Take(out k, KeyCode.Q, PadButton.LT);
                case "Menu": return Take(out k, KeyCode.None, PadButton.None, "Esc");          // Escape and Start: PcControls
                case "Bag": return Take(out k, KeyCode.B, PadButton.None);
                case "Sit": case "Stand up": return Take(out k, KeyCode.C, PadButton.R3);
                case "Get out": return Take(out k, KeyCode.E, PadButton.X);
            }
            if (label.StartsWith("Drive the ")) return Take(out k, KeyCode.X, PadButton.RB);
            if (Same(r, Ranch.RanchHud.MenuRect())) return Take(out k, KeyCode.Tab, PadButton.Back);
            // W and S (and the up and down arrow keys) already step the gait, so the two buttons only show them.
            if (Same(r, Ranch.RanchHud.GaitArrow(true))) return Take(out k, KeyCode.None, PadButton.RB, "W");
            if (Same(r, Ranch.RanchHud.GaitArrow(false))) return Take(out k, KeyCode.None, PadButton.LB, "S");
            for (int col = 0; col < 2; col++)
                for (int i = 0; i < (col == 0 ? Column.Length : Beside.Length); i++)
                {
                    Rect s = Ranch.RanchHud.ActionSlot(i, col);
                    if (Mathf.Abs(s.xMax - r.xMax) > 2f || Mathf.Abs(s.y - r.y) > 2f) continue;
                    return Take(out k, col == 0 ? Column[i] : Beside[i], col == 0 && i < ColumnPads.Length ? ColumnPads[i] : PadButton.None);
                }
            k = default;
            return false;
        }

        static readonly List<Btn> rest = new List<Btn>();

        static void Assign()
        {
            keys.Clear(); usedKeys.Clear(); usedPads.Clear(); rest.Clear();
            bool talking = bubbleFrame >= Time.frameCount - 1;
            foreach (var b in shown)
            {
                if (b.clipped || keys.ContainsKey(b.at)) continue;
                if (talking && b.label == "Jump") continue;                    // Space goes on with the conversation
                if (Choose(b.at, b.label, out Key k)) keys[b.at] = k; else rest.Add(b);
            }
            // The others (Shop, Show, a conversation's own buttons): 1 to 9, top to bottom and left to right.
            rest.Sort((a, b) => Mathf.Abs(a.at.y - b.at.y) > 4f ? a.at.y.CompareTo(b.at.y) : a.at.x.CompareTo(b.at.x));
            int n = 0;
            foreach (var b in rest)
            {
                if (n >= 9) break;
                if (b.label.Length == 0) continue;                             // a picture to click
                keys[b.at] = new Key { key = KeyCode.Alpha1 + n, cap = (n + 1).ToString() };
                n++;
            }
        }

        // ------------------------------------------------------------------ every frame (PcControls calls it)

        /// <summary>True while a screen that is worked with a pointer is open: a panel, a list, the menu, the map or
        /// the opening story. Then the pad's left stick moves the pointer instead of walking.</summary>
        public static bool Pointing { get; private set; }
        /// <summary>The pointer was called up with the D-pad on the main screen; B puts it away.</summary>
        public static bool Called;
        /// <summary>True while a name is being typed, so letters do not walk or press buttons.</summary>
        public static bool Typing => PcTextBox.IsOpen || typingField;
        static bool typingField;
        /// <summary>The gamepad was the last thing used, so its button names are shown.</summary>
        public static bool PadLast { get; private set; }

        internal static void Step()
        {
            var t = shown; shown = drawing; drawing = t; drawing.Clear();
            if (Ranch.RanchHud.StoryRunning && GUIUtility.keyboardControl != 0) GUIUtility.keyboardControl = 0;      // a name box of the creator before it
            typingField = GUIUtility.keyboardControl != 0;
            Pad.Read();
            if (Pad.Any) PadLast = true;
            else if (Input.anyKeyDown || Mathf.Abs(Input.GetAxisRaw("Mouse X")) + Mathf.Abs(Input.GetAxisRaw("Mouse Y")) > 0.3f && !PcPointer.JustMoved) PadLast = false;

            Pointing = Called || PcTextBox.IsOpen || Ranch.RanchHud.MenuOpen || Ranch.RanchHud.PageCovers || Ranch.RanchHud.StoryRunning
                || Ranch.RanchMap.IsOpen || HorseChapter.UiLook.HudSpace.PanelOpen || Creator.CharacterCreator.IsOpen;
            fire = fire && Time.frameCount <= fireFrame + 1;
            if (Pointing) { keys.Clear(); holding.Clear(); }
            else Assign();
            if (Typing) { holding.Clear(); return; }

            if (Input.GetKeyDown(KeyCode.Escape) || Pad.Down(PadButton.Start) || Pointing && Pad.Down(PadButton.B)) { Back(); return; }
            if (Pointing)
            {
                if (Input.GetKeyDown(KeyCode.Tab) || Pad.Down(PadButton.Back)) { Called = false; Ranch.RanchHud.MenuOpen = false; }
                if (Input.GetKeyDown(KeyCode.M) && Ranch.RanchMap.IsOpen) Ranch.RanchMap.Toggle();
                return;
            }
            if (Input.GetKeyDown(KeyCode.M) && Ranch.RanchMap.Available) { Ranch.RanchMap.Toggle(); return; }
            foreach (var b in shown)
            {
                if (!b.on || !keys.TryGetValue(b.at, out Key k)) continue;
                if (!(k.key != KeyCode.None && Input.GetKeyDown(k.key)) && !Pad.Down(k.pad)) continue;
                if (b.hold) holding[b.label] = k; else Fire(b);
            }
            if (holding.Count > 0)
            {
                released.Clear();
                foreach (var h in holding)
                    if (!(h.Value.key != KeyCode.None && Input.GetKey(h.Value.key)) && !Pad.Held(h.Value.pad)) released.Add(h.Key);
                foreach (var l in released) holding.Remove(l);
            }
        }

        static readonly List<string> released = new List<string>();

        static void Fire(Btn b) { fire = true; fireAt = b.at; fireLabel = b.label; fireFrame = Time.frameCount; }

        // What Escape (Start, or B on a pad) presses: the way out of whatever is open, else the Menu button.
        static readonly string[] Ways = { "Close", "Back", "Cancel", "Not now", "Not today", "Not tonight", "Keep playing", "Hide", "Continue", "Skip" };

        static void Back()
        {
            if (Called) { Called = false; return; }
            if (Ranch.RanchHud.MenuOpen) { Ranch.RanchHud.MenuOpen = false; return; }
            foreach (var way in Ways)
                foreach (var b in shown)
                    if (b.on && b.label == way) { Fire(b); return; }
            foreach (var b in shown) if (b.on && b.label == "Menu") { Fire(b); return; }
        }

        /// <summary>The next button from the pointer that way (screen, y down), or null.</summary>
        internal static bool Next(Vector2 from, Vector2 dir, out Vector2 to, out bool clipped)
        {
            to = from; clipped = false;
            float best = float.MaxValue;
            foreach (var b in shown)
            {
                if (!b.on || b.at.Contains(from) || b.at.width > GameScreen.width * 0.9f && b.at.height > GameScreen.height * 0.5f) continue;
                Vector2 d = b.at.center - from;
                float along = Vector2.Dot(d, dir), off = Mathf.Abs(d.x * dir.y - d.y * dir.x);
                if (along < 4f) continue;
                float score = along + off * 2.2f;
                if (score >= best) continue;
                best = score; to = b.at.center; clipped = b.clipped;
            }
            return best < float.MaxValue;
        }

        // ------------------------------------------------------------------ talking and the opening

        static int bubbleFrame = -10;

        /// <summary>A speech bubble (or the opening) asks: go on to the next words? Space or Enter, or the pad's A
        /// where it is not the pointer's click.</summary>
        public static bool Advance()
        {
            if (!On || still) return false;
            bubbleFrame = Time.frameCount;
            if (Event.current == null || Event.current.type != EventType.Layout || Typing) return false;
            return Input.GetKeyDown(KeyCode.Space) || Input.GetKeyDown(KeyCode.Return) || Input.GetKeyDown(KeyCode.KeypadEnter) || !Pointing && Pad.Down(PadButton.A);
        }

        // ------------------------------------------------------------------ moving and looking

        /// <summary>The pad's left stick, for walking, steering and driving.</summary>
        public static Vector2 Stick => On && !Pointing && !Typing ? Pad.Left : Vector2.zero;
        /// <summary>The arrow keys, which move you just as W A S D does (B1719): on foot, riding and driving. On an open
        /// page they go from button to button instead.</summary>
        public static Vector2 Arrows => On && !Pointing && !Typing
            ? new Vector2((Input.GetKey(KeyCode.RightArrow) ? 1f : 0f) - (Input.GetKey(KeyCode.LeftArrow) ? 1f : 0f), (Input.GetKey(KeyCode.UpArrow) ? 1f : 0f) - (Input.GetKey(KeyCode.DownArrow) ? 1f : 0f))
            : Vector2.zero;
        /// <summary>The triggers, for driving: right forward, left back.</summary>
        public static float Gas => On && !Pointing && !Typing ? Pad.Trigger(true) - Pad.Trigger(false) : 0f;

        /// <summary>How far to look round this frame, in degrees: x to the right, y up.</summary>
        public static Vector2 LookDegrees
        {
            get
            {
                if (!On || Typing) return Vector2.zero;
                float speed = Mathf.Pow(1.25f, LookSpeed - 5);
                Vector2 d = Vector2.zero;
                if (Input.GetMouseButton(1) || PcPointer.Locked) d = new Vector2(Input.GetAxisRaw("Mouse X"), Input.GetAxisRaw("Mouse Y")) * 2.2f * speed;
                if (!Pointing) d += Vector2.Scale(Pad.Right, new Vector2(150f, 90f)) * speed * Mathf.Min(Time.unscaledDeltaTime, 0.05f);
                if (InvertLook) d.y = -d.y;
                return d;
            }
        }

        // ------------------------------------------------------------------ words

        static readonly Dictionary<string, string> said = new Dictionary<string, string>();

        /// <summary>"Tap" reads "Click" on a PC, and every apostrophe is a proper one (B1925).</summary>
        public static string Words(string text)
        {
            text = Ranch.Apostrophe.Curl(text);
            if (!On || string.IsNullOrEmpty(text) || text.IndexOf("tap", System.StringComparison.OrdinalIgnoreCase) < 0) return text;
            if (said.TryGetValue(text, out string s)) return s;
            s = System.Text.RegularExpressions.Regex.Replace(text, @"\btap\b", "click");
            s = System.Text.RegularExpressions.Regex.Replace(s, @"\bTap\b", "Click");
            if (said.Count > 300) said.Clear();
            return said[text] = s;
        }
    }
}
