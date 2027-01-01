using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// The card the game shows whenever it is busy and the view can't be trusted: loading a ranch, traveling to a far
    /// place. It always says what the game is doing, with a sign of progress (user, Dec 30, 2026, B1981: "Cannot show a
    /// black screen - must say what you're doing"). A covering screen, so it draws directly, over everything else, and
    /// it lives through scene loads. Same on iPhone, Android and Windows.
    ///
    /// Say(...) puts it up (call it again to change the words or the progress); Done(...) lets it go a moment later,
    /// and it stays a little longer while the frames are still slow, so the first sight of the new place is a finished one.
    /// </summary>
    public class LoadCard : MonoBehaviour
    {
        static LoadCard one;
        static string what = "", step = "";
        static float progress = -1f, until, settleFor, settleUntil;
        static bool finishing;      // Done was called; the card waits for the frames to run evenly and the first look round
        static int even;
        static Texture2D dot;
        static GUIStyle title, line, small;

        /// <summary>True while the card is on the screen.</summary>
        public static bool Up => finishing || Time.unscaledTime < until;

        /// <summary>Shows the card. text: what the game is doing ("Traveling to Wild Oaks..."); detail: the step it is
        /// on, or null; part: 0 to 1 when the progress is known, below 0 when it is not; hold: seconds it stays up
        /// without another call.</summary>
        public static void Say(string text, string detail = null, float part = -1f, float hold = 0.5f)
        {
            if (one == null)
            {
                var go = new GameObject("LoadCard");
                DontDestroyOnLoad(go);
                one = go.AddComponent<LoadCard>();
            }
            what = text ?? "";
            step = detail ?? "";
            progress = part;
            until = Mathf.Max(until, Time.unscaledTime + hold);
            finishing = false;
            DeviceFit.FirstLook.Stop();
            RanchHud.Cover();
        }

        /// <summary>The work is done: the card goes after <paramref name="after"/> seconds, once the frames run evenly and
        /// the view has been drawn all the way round (DeviceFit.FirstLook, B2042), and at most <paramref name="most"/>
        /// seconds after the first frame of the place. (That first frame alone can take seconds, and the card used to be
        /// gone right after it.)</summary>
        public static void Done(float after = 0.6f, float most = 6f)
        {
            if (!Up) return;
            until = Time.unscaledTime + after;
            settleFor = most; settleUntil = -1f; even = 0;
            finishing = true;
            progress = 1f;
            DeviceFit.FirstLook.Want();
        }

        void Update()
        {
            if (!Up) return;
            RanchHud.Cover();
            if (!finishing) return;
            // Still settling in (models and ground arriving, the view drawn ahead): stay up a little longer.
            if (settleUntil < 0f) { settleUntil = Time.unscaledTime + settleFor; return; }
            DeviceFit.FirstLook.Step();
            if (DeviceFit.FirstLook.Busy) step = "Getting the view ready";
            even = Time.unscaledDeltaTime > 0.12f ? 0 : even + 1;
            bool ready = Time.unscaledTime >= until && even >= 3 && !DeviceFit.FirstLook.Busy;
            if (!ready && Time.unscaledTime < settleUntil) return;
            finishing = false; until = 0f;
            DeviceFit.FirstLook.Stop();
        }

        void OnGUI()
        {
            if (!Up) return;
            GUI.depth = -2000;
            if (dot == null) { dot = new Texture2D(1, 1); dot.SetPixel(0, 0, Color.white); dot.Apply(); dot.hideFlags = HideFlags.HideAndDontSave; }
            float w = GameScreen.width, h = GameScreen.height;
            var safe = GameScreen.safeArea;
            float u = Mathf.Min(w, h);
            if (title == null)
            {
                title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
                line = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
                small = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
            }
            title.fontSize = Mathf.RoundToInt(u * 0.06f);
            line.fontSize = Mathf.RoundToInt(u * 0.044f);
            small.fontSize = Mathf.RoundToInt(u * 0.03f);
            title.normal.textColor = new Color(0.98f, 0.93f, 0.82f);
            line.normal.textColor = new Color(0.98f, 0.93f, 0.82f);
            small.normal.textColor = new Color(0.92f, 0.85f, 0.72f, 0.9f);

            // Saddle leather, never black: a dark brown ground with a lighter band across the middle.
            GUI.color = new Color(0.27f, 0.17f, 0.10f);
            GUI.DrawTexture(new Rect(0, 0, w, h), dot);
            float cy = safe.y + safe.height * 0.5f;
            float bandH = u * 0.52f;
            GUI.color = new Color(0.45f, 0.29f, 0.17f);
            GUI.DrawTexture(new Rect(0, cy - bandH * 0.5f, w, bandH), dot);
            GUI.color = new Color(0.93f, 0.84f, 0.68f, 0.55f);
            GUI.DrawTexture(new Rect(0, cy - bandH * 0.5f, w, Mathf.Max(2f, u * 0.004f)), dot);
            GUI.DrawTexture(new Rect(0, cy + bandH * 0.5f, w, Mathf.Max(2f, u * 0.004f)), dot);

            GUI.color = Color.white;
            float tw = safe.width * 0.9f, tx = safe.x + safe.width * 0.05f;
            GUI.Label(new Rect(tx, cy - u * 0.215f, tw, u * 0.08f), "A Horse Chapter", title);
            GUI.Label(new Rect(tx, cy - u * 0.105f, tw, u * 0.12f), what, line);
            if (step.Length > 0) GUI.Label(new Rect(tx, cy + u * 0.03f, tw, u * 0.05f), step, small);

            float bw = Mathf.Min(safe.width * 0.6f, u * 0.7f), bh = Mathf.Max(6f, u * 0.014f);
            var bar = new Rect(safe.x + (safe.width - bw) * 0.5f, cy + u * 0.125f, bw, bh);
            GUI.color = new Color(0.2f, 0.12f, 0.07f, 0.85f);
            GUI.DrawTexture(bar, dot);
            GUI.color = new Color(0.96f, 0.80f, 0.50f);
            if (progress >= 0f)
                GUI.DrawTexture(new Rect(bar.x, bar.y, bar.width * Mathf.Clamp01(progress), bar.height), dot);
            else
            {
                // How far is not known: a piece of the bar runs from side to side to show the game is at work.
                float t = Mathf.PingPong(Time.unscaledTime * 0.8f, 1f), part = 0.28f;
                GUI.DrawTexture(new Rect(bar.x + bar.width * (1f - part) * t, bar.y, bar.width * part, bar.height), dot);
            }
            GUI.color = Color.white;

            // Taps meant for what is under the card go nowhere.
            var e = Event.current;
            if (e != null && (e.isMouse || e.type == EventType.TouchDown || e.type == EventType.TouchUp || e.type == EventType.TouchMove)) e.Use();
        }
    }
}
