using UnityEngine;
using Ranch;

namespace PcPlay
{
    /// <summary>The PC's Settings page (B1701), from the title menu and the three-dot list: the window and its size,
    /// the detail of the picture, how the mouse looks round, and the list of keys.</summary>
    public class PcSettings : MonoBehaviour
    {
        static bool open, keysPage;
        public static void Open() { open = true; keysPage = false; RanchHud.MenuOpen = false; }
        public static bool IsOpen => open;
        /// <summary>Editor HUD stills: the page, or its list of keys.</summary>
        public static void ForStill(bool on, bool keys) { open = on; keysPage = on && keys; }

        GUIStyle title, left, button;
        Vector2 scroll;
        int width, height;

        void Update()
        {
            // The picture's own size follows the window (Medium and Low draw a set number of pixels).
            if (width == GameScreen.width && height == GameScreen.height) return;
            width = GameScreen.width; height = GameScreen.height;
            PcGraphics.Apply();
        }

        void OnGUI()
        {
            GUI.depth = open ? -30 : 0;              // in front of the title menu too
            if (!open) return;
            RanchHud.MenuDraws(true);
            try { Page(); }
            finally { RanchHud.MenuDraws(false); }
        }

        static readonly string[] Keys =
        {
            "W A S D or arrow keys|Walk, turn, steer and drive",
            "Shift|Run",
            "Esc|Close what is open, or the Menu",
            "W and S, or Up and Down|A gait faster or slower, riding",
            "A and D, or Left and Right|Pivot in place at a halt; at a walk, hold Shift too",
            "Space|Jump; swim up; go on talking",
            "Ctrl|Dive",
            "Right mouse button|Hold and move the mouse to look around",
            "E, R, F, G, T, Q...|The buttons on the right, as their key caps show",
            "1 to 9|The other buttons on screen",
            "X|Drive the vehicle beside you",
            "C|Sit down and stand up",
            "B|Bag",
            "M|Map; turn the wheel to zoom",
            "Tab|The three-dot list",
            "Arrow keys and Enter|Go from button to button on a page, and press",
            "F11|Full screen or window",
            "Gamepad: sticks|Move and look around; on a page, the pointer",
            "Gamepad: A X Y B|Jump, and the buttons as their caps show",
            "Gamepad: LB and RB|A gait slower or faster, riding",
            "Gamepad: LT and RT|Back and forward, driving",
            "Gamepad: D-pad|From button to button; A presses, B goes back",
            "Gamepad: Start, View|Menu, three-dot list",
        };

        void Page()
        {
            if (title == null)
            {
                title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = false };
                left = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleLeft, wordWrap = true };
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter };
            }
            int f = Mathf.Max(15, RanchHud.FontBase / 32);
            title.fontSize = Mathf.RoundToInt(f * 1.3f); left.fontSize = f; button.fontSize = f;
            float bh = Mathf.Max(f * 2.2f, RanchHud.ButtonBase * 0.068f), pad = f * 0.9f, row = bh * 1.18f;
            float w = RanchHud.PanelWidth(0.56f);
            int rows = keysPage ? Keys.Length : 8;
            float body = keysPage ? rows * bh * 0.85f : rows * row;
            float h = Mathf.Min(RanchHud.SafeHeight * 0.96f, pad * 3f + bh * 2f + body);
            var p = RanchHud.Centered(w, h);
            GUI.color = new Color(0.08f, 0.06f, 0.05f, 1f);
            RanchHud.Shape(p, Texture2D.whiteTexture);
            GUI.color = Color.white;
            RanchHud.Label(new Rect(p.x, p.y + pad * 0.5f, w, bh), keysPage ? "Keys and gamepad" : "Settings", title);
            var view = new Rect(p.x + pad, p.y + pad + bh, w - pad * 2f, h - pad * 3f - bh * 2f);
            scroll = RanchHud.BeginScroll(view, scroll, new Rect(0f, 0f, view.width, body));
            if (keysPage) DrawKeys(view.width, bh * 0.85f); else DrawRows(view.width, row, bh);
            RanchHud.EndScroll();
            float bw = (w - pad * 4f) / 3f, by = p.yMax - pad - bh;
            if (!keysPage && RanchHud.Button(new Rect(p.x + pad, by, bw, bh), "Keys", button)) { keysPage = true; scroll = Vector2.zero; }
            if (RanchHud.Button(new Rect(p.x + pad * 2f + bw, by, bw, bh), "Quit game", button)) Quit();
            if (RanchHud.Button(new Rect(p.x + pad * 3f + bw * 2f, by, bw, bh), "Close", button))
            {
                if (keysPage) { keysPage = false; scroll = Vector2.zero; }       // back to the settings (B1834)
                else { open = false; PlayerPrefs.Save(); OpenMenus.BackToList(); }
            }
        }

        void DrawKeys(float w, float row)
        {
            for (int i = 0; i < Keys.Length; i++)
            {
                int cut = Keys[i].IndexOf('|');
                RanchHud.Label(new Rect(0f, i * row, w * 0.36f, row), Keys[i].Substring(0, cut), left);
                RanchHud.Label(new Rect(w * 0.38f, i * row, w * 0.62f, row), Keys[i].Substring(cut + 1), left);
            }
        }

        // One line: its name, what it is set to, and a button to each side of that.
        int Turn(int i, string name, string value, float w, float row, float bh)
        {
            float y = i * row, sq = bh * 1.1f, x = w * 0.42f;
            RanchHud.Label(new Rect(0f, y, x - 8f, bh), name, left);
            int by = 0;
            if (RanchHud.Button(new Rect(x, y, sq, bh), "<", button)) by = -1;
            if (RanchHud.Button(new Rect(w - sq, y, sq, bh), ">", button)) by = 1;
            var was = left.alignment;
            left.alignment = TextAnchor.MiddleCenter;
            RanchHud.Label(new Rect(x + sq + 4f, y, w - x - sq * 2f - 8f, bh), value, left);
            left.alignment = was;
            return by;
        }

        void DrawRows(float w, float row, float bh)
        {
            int by;
            if (Turn(0, "Show in", PcGraphics.Windowed ? "A window" : "Full screen", w, row, bh) != 0) PcGraphics.ToggleWindow();
            if ((by = Turn(1, "Picture size", GameScreen.width + " x " + GameScreen.height, w, row, bh)) != 0) PcGraphics.NextSize(by);
            if ((by = Turn(2, "Detail", PcGraphics.Levels[PcGraphics.Level], w, row, bh)) != 0) PcGraphics.Level = Round(PcGraphics.Level + by, PcGraphics.Levels.Length);
            if ((by = Turn(3, "Frames a second", PcGraphics.Limits[PcGraphics.Limit], w, row, bh)) != 0) PcGraphics.Limit = Round(PcGraphics.Limit + by, PcGraphics.Limits.Length);
            if (Turn(4, "Look with the mouse", PcInput.AlwaysLook ? "Always (Alt frees it)" : "Hold right button", w, row, bh) != 0) PcInput.AlwaysLook = !PcInput.AlwaysLook;
            if ((by = Turn(5, "Look speed", PcInput.LookSpeed.ToString(), w, row, bh)) != 0) PcInput.LookSpeed = Mathf.Clamp(PcInput.LookSpeed + by, 1, 9);
            if (Turn(6, "Look up and down", PcInput.InvertLook ? "Turned around" : "Normal", w, row, bh) != 0) PcInput.InvertLook = !PcInput.InvertLook;
            if (Turn(7, "Keys on buttons", PcInput.KeyHints ? "Shown" : "Hidden", w, row, bh) != 0) PcInput.KeyHints = !PcInput.KeyHints;
        }

        static int Round(int v, int n) => (v + n) % n;

        /// <summary>Leaves the game; the save code writes everything as it closes.</summary>
        public static void Quit()
        {
            PlayerPrefs.Save();
            Application.Quit();
        }
    }

    /// <summary>A small box to type a name in (B1701), where a phone opens its own keyboard.</summary>
    public class PcTextBox : MonoBehaviour
    {
        static System.Action<string> done;
        static string ask = "", text = "";
        static int most;
        static bool fresh;
        public static bool IsOpen => done != null;

        /// <summary>Asks for a line of words; then gets them unless the player cancels.</summary>
        public static void Ask(string question, string start, int longest, System.Action<string> then)
        {
            ask = question; text = start ?? ""; most = longest; done = then; fresh = true;
        }

        GUIStyle label, field, button;

        void OnGUI()
        {
            GUI.depth = IsOpen ? -32 : 0;
            if (!IsOpen) return;
            if (label == null)
            {
                label = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold };
                field = new GUIStyle(GUI.skin.textField) { alignment = TextAnchor.MiddleLeft };
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter };
            }
            int f = Mathf.Max(16, RanchHud.FontBase / 28);
            label.fontSize = field.fontSize = button.fontSize = f;
            float bh = Mathf.Max(f * 2.2f, RanchHud.ButtonBase * 0.075f), pad = f;
            var e = Event.current;
            bool ok = e.type == EventType.KeyDown && (e.keyCode == KeyCode.Return || e.keyCode == KeyCode.KeypadEnter);
            bool no = e.type == EventType.KeyDown && e.keyCode == KeyCode.Escape;
            if (ok || no) e.Use();
            var p = RanchHud.Centered(RanchHud.PanelWidth(0.42f), Mathf.Max(bh * 3f + pad * 4f, GameScreen.height * 0.37f));
            GUI.color = new Color(0.08f, 0.06f, 0.05f, 1f);
            RanchHud.Shape(p, Texture2D.whiteTexture);
            GUI.color = Color.white;
            RanchHud.Label(new Rect(p.x + pad, p.y + pad, p.width - pad * 2f, bh), ask, label);
            GUI.SetNextControlName("pc-text");
            text = GUI.TextField(new Rect(p.x + pad, p.y + pad * 2f + bh, p.width - pad * 2f, bh), text, most, field);
            if (fresh) { GUI.FocusControl("pc-text"); if (e.type == EventType.Repaint) fresh = false; }
            float bw = (p.width - pad * 3f) * 0.5f;
            if (RanchHud.Button(new Rect(p.x + pad, p.yMax - pad - bh, bw, bh), "Cancel", button)) no = true;
            if (RanchHud.Button(new Rect(p.x + pad * 2f + bw, p.yMax - pad - bh, bw, bh), "Done", button)) ok = true;
            if (!ok && !no) return;
            var then = done;
            done = null;
            GUIUtility.keyboardControl = 0;
            if (ok) then(text.Trim());
        }
    }
}
