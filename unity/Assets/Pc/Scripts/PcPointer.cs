using UnityEngine;
#if UNITY_STANDALONE_WIN && !UNITY_EDITOR
using System;
using System.Runtime.InteropServices;
#endif

namespace PcPlay
{
    /// <summary>
    /// The mouse pointer, moved by the arrow keys and the gamepad as well as by the mouse (B1701), so every screen
    /// (sliders, map pins, the opening's phone) can be worked without a mouse. It moves Windows' own pointer and
    /// presses its own button, only while the game is the window in front and only inside the game's picture.
    /// </summary>
    public static class PcPointer
    {
        /// <summary>The pointer is hidden and held still, and the mouse looks round.</summary>
        public static bool Locked => Cursor.lockState == CursorLockMode.Locked;
        /// <summary>We moved the pointer ourselves a moment ago, so that is not the player using the mouse.</summary>
        public static bool JustMoved => Time.frameCount <= movedFrame + 2;
        static int movedFrame = -10;

        /// <summary>Where the pointer is, from the top left as the screens count.</summary>
        public static Vector2 At => new Vector2(Input.mousePosition.x, GameScreen.height - Input.mousePosition.y);
        public static bool Inside
        {
            get { var p = Input.mousePosition; return p.x >= 0f && p.y >= 0f && p.x < GameScreen.width && p.y < GameScreen.height; }
        }

#if UNITY_STANDALONE_WIN && !UNITY_EDITOR
        [StructLayout(LayoutKind.Sequential)] struct Pt { public int x, y; }
        [StructLayout(LayoutKind.Sequential)] struct Box { public int left, top, right, bottom; }
        [DllImport("user32.dll")] static extern bool SetCursorPos(int x, int y);
        [DllImport("user32.dll")] static extern bool GetCursorPos(out Pt p);
        [DllImport("user32.dll")] static extern IntPtr GetActiveWindow();
        [DllImport("user32.dll")] static extern bool GetClientRect(IntPtr window, out Box r);
        [DllImport("user32.dll")] static extern bool ClientToScreen(IntPtr window, ref Pt p);
        [DllImport("user32.dll")] static extern void mouse_event(uint flags, int dx, int dy, int data, UIntPtr extra);
        const uint LeftDown = 0x0002, LeftUp = 0x0004, WheelTurn = 0x0800;

        /// <summary>Puts the pointer at a place on the game's picture (from the top left).</summary>
        public static void MoveTo(Vector2 at)
        {
            if (!Application.isFocused) return;
            var w = GetActiveWindow();
            if (w == IntPtr.Zero || !GetClientRect(w, out Box r)) return;
            var o = new Pt();
            if (!ClientToScreen(w, ref o)) return;
            // The picture may be smaller than the window it fills (a lower resolution in full screen).
            float sx = (r.right - r.left) / Mathf.Max(1f, GameScreen.width), sy = (r.bottom - r.top) / Mathf.Max(1f, GameScreen.height);
            at.x = Mathf.Clamp(at.x, 1f, GameScreen.width - 2f);
            at.y = Mathf.Clamp(at.y, 1f, GameScreen.height - 2f);
            SetCursorPos(o.x + Mathf.RoundToInt(at.x * sx), o.y + Mathf.RoundToInt(at.y * sy));
            movedFrame = Time.frameCount;
        }

        static bool pressed;
        /// <summary>Presses or lets go of the left button; true when that changed something.</summary>
        public static bool Press(bool down)
        {
            if (down == pressed) return false;
            if (down && (!Application.isFocused || !Inside)) return false;
            pressed = down;
            mouse_event(down ? LeftDown : LeftUp, 0, 0, 0, UIntPtr.Zero);
            return true;
        }

        /// <summary>Turns the wheel: up is positive, one notch is 1.</summary>
        public static void Wheel(float notches)
        {
            if (Application.isFocused && Inside) mouse_event(WheelTurn, 0, 0, Mathf.RoundToInt(notches * 120f), UIntPtr.Zero);
        }

        static Pt keptAt;
        static bool kept;
        static void Keep() { kept = GetCursorPos(out keptAt); }
        static void PutBack() { if (kept && Application.isFocused) { SetCursorPos(keptAt.x, keptAt.y); movedFrame = Time.frameCount; } kept = false; }
#else
        // Other computers: the pointer is the mouse's alone.
        public static void MoveTo(Vector2 at) { movedFrame = -10; }
        public static bool Press(bool down) => false;
        public static void Wheel(float notches) { }
        static void Keep() { }
        static void PutBack() { }
#endif

        static bool wasLocked;

        /// <summary>Holds the pointer still and out of sight while the mouse looks round, and puts it back after.</summary>
        public static void Lock(bool on, bool hide)
        {
            if (on != wasLocked)
            {
                if (on) Keep();
                Cursor.lockState = on ? CursorLockMode.Locked : CursorLockMode.None;
                if (!on) PutBack();
                wasLocked = on;
            }
            bool see = !on && !hide;
            if (Cursor.visible != see) Cursor.visible = see;
        }
    }
}
