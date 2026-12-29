using System;
using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// Asks for a name over whatever is open (user, Dec 27, 2026: "Can't change horse names", "Can't name tamed wild
    /// horses"): a question, the name, Cancel and Done. A phone or tablet types with its own keyboard; if that keyboard
    /// is put away the box stays, so nothing typed is lost. A computer uses PcTextBox, which looks the same.
    /// </summary>
    public class NameBox : MonoBehaviour
    {
        static NameBox box;
        static Action<string> done;
        static string ask = "", text = "", no = "Cancel";
        static int most;
        static bool digits;
        TouchScreenKeyboard keyboard;
        GUIStyle label, field, button;

        public static bool IsOpen => done != null || PcPlay.PcTextBox.IsOpen;

        /// <summary>Asks for a name; then gets it unless the player cancels or leaves it empty. typeNow opens the
        /// phone's keyboard at once, for a player who pressed Rename.</summary>
        public static void Ask(string question, string start, int longest, bool typeNow, Action<string> then, string cancel = "Cancel")
        {
            if (then == null || IsOpen) return;
            if (PcPlay.PcInput.On)
            {
                PcPlay.PcTextBox.Ask(question, start, longest, words => { if (words.Length > 0) then(words); });
                return;
            }
            if (box == null)
            {
                var go = new GameObject("Name box");
                DontDestroyOnLoad(go);
                box = go.AddComponent<NameBox>();
            }
            digits = false; ask = question; text = Short(start, longest); most = longest; no = cancel; done = then;
            if (typeNow) box.Type();
        }

        /// <summary>Asks for a number of coins (B1918), with the phone's number keys.</summary>
        public static void AskNumber(string question, Action<int> then)
        {
            if (then == null || IsOpen) return;
            Ask(question, "", 6, false, words =>
            {
                string n = "";
                foreach (char c in words) if (c >= '0' && c <= '9') n += c;
                if (n.Length > 0 && int.TryParse(n, out int v)) then(v);
            });
            if (PcPlay.PcInput.On || box == null) return;
            digits = true;
            box.Type();
        }

        /// <summary>A new name for this horse. It is kept with the profile at once.</summary>
        public static void AskHorse(RanchHorse h, string question, bool typeNow, Action after = null, string cancel = "Cancel")
        {
            if (h == null || h.Needs == null) return;
            Ask(question, h.Needs.displayName, 18, typeNow, words =>
            {
                if (h == null || h.Needs == null) return;
                h.Needs.Rename(words);
                after?.Invoke();
            }, cancel);
        }

        static string Short(string s, int longest)
        {
            s = (s ?? "").Replace("\n", " ").Replace("\r", " ");
            if (digits) { string n = ""; foreach (char c in s) if (c >= '0' && c <= '9') n += c; s = n; }
            return s.Length > longest ? s.Substring(0, longest) : s;
        }

        void Awake() { RanchPlayer.ExtraOver += Over; }
        void OnDestroy() { RanchPlayer.ExtraOver -= Over; done = null; }
        bool Over(Vector2 at) => done != null;

        void Type()
        {
            if (!TouchScreenKeyboard.isSupported || keyboard != null) return;
            Saves.Breadcrumb.Mark("name box: keyboard open");
            keyboard = TouchScreenKeyboard.Open(text, digits ? TouchScreenKeyboardType.NumberPad : TouchScreenKeyboardType.Default, false, false, false, false, digits ? "Coins" : "Name", most);
        }

        void Update()
        {
            if (keyboard == null) return;
            var st = keyboard.status;
            if (st == TouchScreenKeyboard.Status.Visible || st == TouchScreenKeyboard.Status.Done) text = Short(keyboard.text, most);
            if (st == TouchScreenKeyboard.Status.Visible) return;
            keyboard = null;
            if (st == TouchScreenKeyboard.Status.Done) Finish(true);
        }

        void Finish(bool keep)
        {
            if (keyboard != null && keyboard.status == TouchScreenKeyboard.Status.Visible) keyboard.active = false;
            keyboard = null;
            var then = done;
            done = null;
            string words = text.Trim();
            if (keep && then != null && words.Length > 0) then(words);
        }

        void OnGUI()
        {
            GUI.depth = done != null ? -32 : 0;
            if (done == null) return;
            if (label == null)
            {
                label = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
                field = new GUIStyle(GUI.skin.textField) { alignment = TextAnchor.MiddleLeft };
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter };
            }
            int f = Mathf.Max(14, RanchHud.FontBase / 30);
            label.fontSize = field.fontSize = button.fontSize = f;
            float bh = Mathf.Max(f * 2.2f, RanchHud.ButtonBase * 0.085f), pad = f;
            float w = RanchHud.PanelWidth(0.6f), asks = Mathf.Max(bh, label.CalcHeight(new GUIContent(ask), w - pad * 2f));
            var safe = GameScreen.safeArea;
            var p = RanchHud.Centered(w, Mathf.Max(asks + bh * 2f + pad * 4f, GameScreen.height * 0.3f));
            p.y = Mathf.Min(p.y, GameScreen.height - safe.yMax + GameScreen.height * 0.12f);        // high up, clear of the keyboard
            GUI.color = new Color(0.08f, 0.06f, 0.05f, 1f);
            RanchHud.Shape(p, Texture2D.whiteTexture);
            GUI.color = Color.white;
            float x = p.x + pad, iw = p.width - pad * 2f;
            RanchHud.Label(new Rect(x, p.y + pad, iw, asks), ask, label);
            var box = new Rect(x, p.y + pad * 2f + asks, iw, bh);
            if (TouchScreenKeyboard.isSupported || GameScreen.Simulated)
            {
                if (RanchHud.Button(box, (text.Length > 0 ? text : digits ? "Tap to type a price" : "Tap to type a name") + (keyboard != null ? "|" : ""), field)) Type();
            }
            else text = Short(GUI.TextField(box, text, most, field), most);
            float bw = (iw - pad) * 0.5f, by = p.yMax - pad - bh;
            if (RanchHud.Button(new Rect(x, by, bw, bh), no, button)) { Finish(false); return; }
            if (RanchHud.Button(new Rect(x + bw + pad, by, bw, bh), "Done", button)) Finish(true);
        }
    }
}
