using UnityEngine;

namespace PcPlay
{
    public enum PadButton { None, A, B, X, Y, LB, RB, LT, RT, Back, Start, L3, R3 }

    /// <summary>
    /// A gamepad on Windows (B1701): Xbox and the many pads that act as one, and PlayStation pads, whose buttons and
    /// axes Windows numbers differently. The axes "Pad 1" to "Pad 10" are added to the input settings by the Windows
    /// build (PcBuild.AddPadAxes). Named by the Xbox letters in code; PlayStation pads show their own names.
    /// </summary>
    public static class Pad
    {
        /// <summary>The sticks, x to the right and y up, with a dead zone.</summary>
        public static Vector2 Left { get; private set; }
        public static Vector2 Right { get; private set; }
        /// <summary>The D-pad as pressed this frame (y up), held down it repeats.</summary>
        public static Vector2 Cross { get; private set; }
        /// <summary>Something on the pad was used this frame.</summary>
        public static bool Any { get; private set; }

        static bool there, sony, noAxes;
        static float lookAt = -10f, lt, rt, repeatAt;
        static bool ltWas, rtWas, ltDown, rtDown;
        static Vector2 crossWas;

        static float Axis(int n)
        {
            if (noAxes) return 0f;
            try { return Input.GetAxisRaw("Pad " + n); }
            catch (System.ArgumentException) { noAxes = true; Debug.LogWarning("[PC] this build has no gamepad axes"); return 0f; }
        }

        static Vector2 Round(float x, float y)
        {
            var v = new Vector2(x, y);
            float m = v.magnitude;
            const float dead = 0.2f;
            return m < dead ? Vector2.zero : v / m * Mathf.Clamp01((m - dead) / (0.95f - dead));
        }

        internal static void Read()
        {
            if (Time.unscaledTime > lookAt + 2f)
            {
                lookAt = Time.unscaledTime;
                there = sony = false;
                foreach (var n in Input.GetJoystickNames())
                {
                    if (string.IsNullOrEmpty(n)) continue;
                    there = true;
                    sony = n.Contains("Wireless Controller") && !n.Contains("Xbox") || n.Contains("DualSense") || n.Contains("DUALSHOCK");
                    break;
                }
            }
            Any = false;
            if (!there) { Left = Right = Cross = Vector2.zero; lt = rt = 0f; ltWas = rtWas = ltDown = rtDown = false; return; }
            Left = Round(Axis(1), -Axis(2));
            Right = sony ? Round(Axis(3), -Axis(6)) : Round(Axis(4), -Axis(5));
            // A PlayStation trigger rests at -1 (and reads 0 until first touched, which is counted as not pressed).
            lt = sony ? (Input.GetKey(KeyCode.JoystickButton6) ? Mathf.Clamp01(Axis(4) * 0.5f + 0.5f) : 0f) : Mathf.Clamp01(Axis(9));
            rt = sony ? (Input.GetKey(KeyCode.JoystickButton7) ? Mathf.Clamp01(Axis(5) * 0.5f + 0.5f) : 0f) : Mathf.Clamp01(Axis(10));
            bool l = lt > 0.4f, r = rt > 0.4f;
            ltDown = l && !ltWas; rtDown = r && !rtWas;
            ltWas = l; rtWas = r;
            var c = sony ? new Vector2(Axis(7), Axis(8)) : new Vector2(Axis(6), Axis(7));
            c = Mathf.Abs(c.x) > Mathf.Abs(c.y) ? new Vector2(Mathf.Round(c.x), 0f) : new Vector2(0f, Mathf.Round(c.y));
            Cross = Vector2.zero;
            if (c != Vector2.zero && (c != crossWas || Time.unscaledTime > repeatAt))
            {
                Cross = c;
                repeatAt = Time.unscaledTime + (c != crossWas ? 0.4f : 0.14f);
            }
            crossWas = c;
            Any = Left != Vector2.zero || Right != Vector2.zero || c != Vector2.zero || l || r;
            for (int i = 0; i < 12 && !Any; i++) Any = Input.GetKey(KeyCode.JoystickButton0 + i);
        }

        static KeyCode Code(PadButton b)
        {
            int n;
            switch (b)
            {
                case PadButton.A: n = sony ? 1 : 0; break;
                case PadButton.B: n = sony ? 2 : 1; break;
                case PadButton.X: n = sony ? 0 : 2; break;
                case PadButton.Y: n = 3; break;
                case PadButton.LB: n = 4; break;
                case PadButton.RB: n = 5; break;
                case PadButton.Back: n = sony ? 8 : 6; break;
                case PadButton.Start: n = sony ? 9 : 7; break;
                case PadButton.L3: n = sony ? 10 : 8; break;
                case PadButton.R3: n = sony ? 11 : 9; break;
                default: return KeyCode.None;
            }
            return KeyCode.JoystickButton0 + n;
        }

        public static bool Down(PadButton b)
        {
            if (!there || b == PadButton.None) return false;
            return b == PadButton.LT ? ltDown : b == PadButton.RT ? rtDown : Input.GetKeyDown(Code(b));
        }

        public static bool Held(PadButton b)
        {
            if (!there || b == PadButton.None) return false;
            return b == PadButton.LT ? ltWas : b == PadButton.RT ? rtWas : Input.GetKey(Code(b));
        }

        public static float Trigger(bool right) => right ? rt : lt;

        /// <summary>What the pad in hand calls this button.</summary>
        public static string Name(PadButton b)
        {
            if (b == PadButton.None) return "";
            if (!sony) return b == PadButton.Back ? "View" : b.ToString();
            switch (b)
            {
                case PadButton.A: return "Cross";
                case PadButton.B: return "Circle";
                case PadButton.X: return "Square";
                case PadButton.Y: return "Triangle";
                case PadButton.LB: return "L1";
                case PadButton.RB: return "R1";
                case PadButton.LT: return "L2";
                case PadButton.RT: return "R2";
                case PadButton.Back: return "Share";
                case PadButton.Start: return "Options";
                default: return b.ToString();
            }
        }
    }
}
