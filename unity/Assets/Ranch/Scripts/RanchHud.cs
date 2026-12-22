using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// Shared pieces of the on-screen controls (B323, B324: "too many words on the screen"). One small button in
    /// the top right corner (three dots) opens a short list for the things that are not needed every minute: Map,
    /// Tasks, Call horse and the look setting. Other scripts ask <see cref="MenuOpen"/> and place their button with
    /// <see cref="MenuSlot"/>. Icons are drawn into small textures here, so no font has to carry arrow glyphs.
    /// </summary>
    public static class RanchHud
    {
        public static bool MenuOpen;

        static float H => Mathf.Max(30f, Screen.height * 0.075f);

        /// <summary>Top left (B430): the Menu and Bag buttons sit in the first row. Info that lives in the top left
        /// (the horse panel, the ranch repairs line) starts at this x and below this y, so it never covers them.</summary>
        public static float TopLeftX => Screen.safeArea.x + H * 0.5f;
        public static float TopLeftY => Mathf.Max(Screen.height - Screen.safeArea.yMax, H * 0.5f) + H * 1.3f;

        /// <summary>Set while the horse panel is on screen; the repairs line gives it the top-left spot.</summary>
        public static float HorsePanelUntil;
        /// <summary>Where the horse panel ends on screen, while it is up: status lines start below it.</summary>
        public static float HorsePanelBottom;

        /// <summary>The height that text sizes are worked out from (B416). On a wide screen it is the screen
        /// height, as before. On a narrow one (an iPad window, a split view, portrait) it follows the width
        /// instead, so words that were sized for a wide phone do not run into each other.</summary>
        public static int FontBase => Mathf.Max(240, Mathf.Min(Screen.height, Mathf.RoundToInt(Screen.width * 0.62f)));

        /// <summary>True when the screen is too narrow for the clock and the coins to share the top row.</summary>
        public static bool Narrow => Screen.width < Screen.height * 1.15f;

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
            rowY = Time.unscaledTime < HorsePanelUntil ? Mathf.Max(TopLeftY, HorsePanelBottom + H * 0.15f) : TopLeftY;
        }

        /// <summary>The next free status row, as tall as this text needs when wrapped to the screen's width.</summary>
        public static Rect Row(string text, GUIStyle style)
        {
            float x = TopLeftX, w = Mathf.Max(80f, Screen.safeArea.xMax - H * 0.5f - x);
            rowText.text = text;
            bool wrap = style.wordWrap;
            style.wordWrap = true;
            float h = style.CalcHeight(rowText, w);
            style.wordWrap = wrap;
            return Row(h);
        }

        /// <summary>The next free status row of a given height, across the screen.</summary>
        public static Rect Row(float height)
        {
            StartRows();
            float x = TopLeftX, w = Mathf.Max(80f, Screen.safeArea.xMax - H * 0.5f - x);
            var r = new Rect(x, rowY, w, height);
            rowY += height + 2f;
            return r;
        }

        /// <summary>The three-dot button, top right.</summary>
        public static Rect MenuRect()
        {
            float h = H;
            return new Rect(Screen.width - h * 1.9f, h * 0.5f, h * 1.4f, h);
        }

        /// <summary>Row i (from 0) of the list under the three-dot button.</summary>
        public static Rect MenuSlot(int i)
        {
            float h = H, w = h * 3.6f;
            return new Rect(Screen.width - w - h * 0.5f, h * 0.5f + h * 1.15f * (i + 1), w, h);
        }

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
