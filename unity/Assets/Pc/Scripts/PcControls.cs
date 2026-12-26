using UnityEngine;

namespace PcPlay
{
    /// <summary>Runs the PC controls each frame, before the game reads them (B1701): the keys of the buttons on
    /// screen, the pointer that the arrow keys and the gamepad move, and holding the mouse for looking round.</summary>
    [DefaultExecutionOrder(-5000)]
    public class PcControls : MonoBehaviour
    {
        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]
        static void Begin()
        {
            if (!PcInput.On || FindFirstObjectByType<PcControls>() != null) return;
            var go = new GameObject("PC controls");
            DontDestroyOnLoad(go);
            go.AddComponent<PcControls>();
            go.AddComponent<PcSettings>();
            go.AddComponent<PcTextBox>();
        }

        Vector2 pointer;           // the pointer while the pad moves it, finer than whole pixels
        bool steering;
        float arrowAt, wheelAt;
        KeyCode arrow;
        bool byKey;
        int clickEnds;

        void Update()
        {
            PcInput.Step();
            if (Input.GetKeyDown(KeyCode.F11)) PcGraphics.ToggleWindow();
            Point();
            bool play = !PcInput.Pointing && !PcInput.Typing && Application.isFocused && Time.timeScale > 0f;
            bool look = Input.GetMouseButton(1) || PcInput.AlwaysLook && !PcInput.PadLast && !Input.GetKey(KeyCode.LeftAlt) && !Input.GetKey(KeyCode.RightAlt);
            PcPointer.Lock(play && look, play && PcInput.PadLast);
        }

        void Point()
        {
            // The D-pad on the main screen calls the pointer up, so buttons without a pad button can be reached too.
            if (!PcInput.Pointing && Pad.Cross != Vector2.zero && !PcInput.Typing) { PcInput.Called = true; if (!PcPointer.Inside) PcPointer.MoveTo(new Vector2(GameScreen.width, GameScreen.height) * 0.5f); return; }
            if (!PcInput.Pointing)
            {
                PcPointer.Press(false);
                byKey = false;
                steering = false;
                return;
            }

            Vector2 step = Pad.Cross;
            if (!PcInput.Typing && !Ranch.RanchHud.StoryRunning)
            {
                step += Arrow();
                if (Input.GetKeyDown(KeyCode.Return) || Input.GetKeyDown(KeyCode.KeypadEnter)) { PcPointer.Press(true); byKey = true; clickEnds = Time.frameCount + 3; }
            }
            if (byKey) { if (Time.frameCount >= clickEnds) { PcPointer.Press(false); byKey = false; } }
            else if (Pad.Down(PadButton.A)) PcPointer.Press(true);
            else if (!Pad.Held(PadButton.A) && PcPointer.Press(false)) PcInput.Called = false;      // that button is pressed: back to playing

            if (step != Vector2.zero)
            {
                Vector2 from = PcPointer.Inside ? PcPointer.At : new Vector2(GameScreen.width, GameScreen.height) * 0.5f;
                if (PcInput.Next(from, new Vector2(step.x, -step.y).normalized, out Vector2 to, out bool clipped))
                {
                    if (clipped) PcPointer.Wheel(step.y > 0f ? 1f : -1f);       // a row further down its list: roll the list
                    else PcPointer.MoveTo(to);
                }
                else if (step.y != 0f) PcPointer.Wheel(step.y > 0f ? 1f : -1f);
                steering = false;
            }
            else if (Pad.Left != Vector2.zero)
            {
                if (!steering) { pointer = PcPointer.Inside ? PcPointer.At : new Vector2(GameScreen.width, GameScreen.height) * 0.5f; steering = true; }
                float speed = GameScreen.height * 0.95f * Pad.Left.magnitude * Mathf.Min(Time.unscaledDeltaTime, 0.05f);
                pointer += new Vector2(Pad.Left.x, -Pad.Left.y) * speed;
                pointer.x = Mathf.Clamp(pointer.x, 1f, GameScreen.width - 2f);
                pointer.y = Mathf.Clamp(pointer.y, 1f, GameScreen.height - 2f);
                PcPointer.MoveTo(pointer);
            }
            else steering = false;
            if (Mathf.Abs(Pad.Right.y) > 0.3f && Time.unscaledTime > wheelAt)
            {
                wheelAt = Time.unscaledTime + 0.06f;
                PcPointer.Wheel(Pad.Right.y * 0.7f);
            }
        }

        static readonly KeyCode[] Arrows = { KeyCode.UpArrow, KeyCode.DownArrow, KeyCode.LeftArrow, KeyCode.RightArrow };
        static readonly Vector2[] Ways = { Vector2.up, Vector2.down, Vector2.left, Vector2.right };

        // An arrow key as pressed, and again and again while held.
        Vector2 Arrow()
        {
            for (int i = 0; i < 4; i++)
                if (Input.GetKeyDown(Arrows[i])) { arrow = Arrows[i]; arrowAt = Time.unscaledTime + 0.4f; return Ways[i]; }
            if (arrow != KeyCode.None && Input.GetKey(arrow) && Time.unscaledTime > arrowAt)
            {
                arrowAt = Time.unscaledTime + 0.12f;
                return Ways[System.Array.IndexOf(Arrows, arrow)];
            }
            return Vector2.zero;
        }

        void OnApplicationFocus(bool focus)
        {
            if (!focus) { PcPointer.Press(false); PcPointer.Lock(false, false); }
        }
    }
}
