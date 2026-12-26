using UnityEngine;

namespace HorseChapter.UiLook
{
    /// <summary>
    /// Every button in the game wears stitched saddle leather (B702; the user picked it Dec 23, 2026): rounded
    /// 9-slice textures from Tools/ui/make_buttons.py, cream Signika text, a darker pressed state. Set once on the
    /// shared default skin before any other OnGUI, so every style built from GUI.skin.button picks it up.
    /// IMGUI draws slice borders at texture pixel size, so the texture height is chosen from the button size.
    /// </summary>
    [DefaultExecutionOrder(-9999)]
    public sealed class GameSkin : MonoBehaviour
    {
        static int applied = -1;
        static Texture2D builtinNormal, builtinHover, builtinActive;
        static Color builtinText = new Color(0.9f, 0.9f, 0.9f, 1f);
        static bool builtinKnown;

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]
        static void Boot()
        {
            if (FindAnyObjectByType<GameSkin>() != null) return;
            var go = new GameObject("Game skin");
            go.hideFlags = HideFlags.HideInHierarchy;
            DontDestroyOnLoad(go);
            go.AddComponent<GameSkin>();
        }

        // The texture heights made by Tools/ui/make_buttons.py, largest first.
        static readonly int[] sizes = { 128, 96, 64, 48, 32, 24 };

        /// <summary>The largest texture whose two rounded ends (3/8 of its height each) fit in this button height.
        /// A taller texture would leave IMGUI drawing square stubs past the corners (B1448, B1605).</summary>
        static int SizeFor(float buttonHeight)
        {
            foreach (int size in sizes)
                if (size * 0.75f <= buttonHeight) return size;
            return sizes[sizes.Length - 1];
        }

        void OnGUI() => Apply();

        public static void Apply()
        {
            float bh = Mathf.Max(44f, Ranch.RanchHud.ButtonBase * 0.12f);
            int size = SizeFor(bh);
            var b = GUI.skin.button;
            if (applied == size && b.normal.background != null && b.normal.background.name.StartsWith("btn_leather")) return;
            var normal = Resources.Load<Texture2D>($"UiLook/btn_leather_{size}_normal");
            var pressed = Resources.Load<Texture2D>($"UiLook/btn_leather_{size}_pressed");
            if (normal == null || pressed == null) return;      // keep Unity's look if the files are missing
            if (!builtinKnown)
            {
                builtinKnown = true;
                builtinNormal = b.normal.background; builtinHover = b.hover.background; builtinActive = b.active.background;
                builtinText = b.normal.textColor;
            }
            applied = size;
            int border = Mathf.RoundToInt(size * 0.375f);
            var cream = new Color32(252, 244, 228, 255);
            b.border = new RectOffset(border, border, border, border);
            // Words may run to just inside the stitching (B705): a narrow side margin, a small one above and below.
            b.padding = new RectOffset(Mathf.RoundToInt(border * 0.42f), Mathf.RoundToInt(border * 0.42f), Mathf.RoundToInt(border * 0.2f), Mathf.RoundToInt(border * 0.2f));
            b.overflow = new RectOffset(0, 0, 0, 0);
            foreach (var st in new[] { b.normal, b.hover, b.focused, b.onNormal, b.onHover, b.onFocused })
            {
                st.background = normal;
                st.textColor = cream;
            }
            foreach (var st in new[] { b.active, b.onActive })
            {
                st.background = pressed;
                st.textColor = cream;
            }
        }

        /// <summary>
        /// Puts the leather look on a button style that was copied from GUI.skin.button before the skin was dressed
        /// (or after a screen-size change): its Unity-gray backgrounds become the leather ones, and Unity's default
        /// text color becomes cream. Styles with no background (picture buttons on GUIStyle.none) and styles with a
        /// texture of their own are left alone. RanchHud.Button calls this for every button, so all buttons match
        /// (user, Dec 23 2026: "not all buttons are using the font or the button style").
        /// </summary>
        public static void Dress(GUIStyle s)
        {
            Apply();
            var b = GUI.skin.button;
            if (s == null || s == b || b.normal.background == null) return;
            var bg = s.normal.background;
            if (bg == null || bg == b.normal.background) { Font(s); return; }
            if (!IsBuiltinOrOld(bg)) { Font(s); return; }
            CopyState(s.normal, b.normal); CopyState(s.hover, b.hover); CopyState(s.focused, b.focused);
            CopyState(s.onNormal, b.onNormal); CopyState(s.onHover, b.onHover); CopyState(s.onFocused, b.onFocused);
            CopyState(s.active, b.active); CopyState(s.onActive, b.onActive);
            s.border = new RectOffset(b.border.left, b.border.right, b.border.top, b.border.bottom);
            s.padding = new RectOffset(b.padding.left, b.padding.right, b.padding.top, b.padding.bottom);
            s.overflow = new RectOffset(0, 0, 0, 0);
            Font(s);
        }

        static readonly System.Collections.Generic.Dictionary<int, Texture2D> normals = new System.Collections.Generic.Dictionary<int, Texture2D>(), presseds = new System.Collections.Generic.Dictionary<int, Texture2D>();

        /// <summary>
        /// Gives a leather button the slice size that fits its own height, so its rounded ends never get squared off:
        /// one size for the whole screen gave short buttons (Memory's Reset highs and Close on an Android phone)
        /// corners taller than the button, which IMGUI clips flat (B1448). Called for every button.
        /// </summary>
        public static void Fit(GUIStyle s, float height)
        {
            if (s == null || s.normal.background == null || !s.normal.background.name.StartsWith("btn_leather")) return;
            int size = SizeFor(height);
            if (s.normal.background.name.StartsWith($"btn_leather_{size}_")) return;
            if (!normals.TryGetValue(size, out var n) || n == null) normals[size] = n = Resources.Load<Texture2D>($"UiLook/btn_leather_{size}_normal");
            if (!presseds.TryGetValue(size, out var pr) || pr == null) presseds[size] = pr = Resources.Load<Texture2D>($"UiLook/btn_leather_{size}_pressed");
            if (n == null || pr == null) return;
            foreach (var st in new[] { s.normal, s.hover, s.focused, s.onNormal, s.onHover, s.onFocused }) st.background = n;
            foreach (var st in new[] { s.active, s.onActive }) st.background = pr;
            int border = Mathf.RoundToInt(size * 0.375f);
            s.border = new RectOffset(border, border, border, border);
            s.padding = new RectOffset(Mathf.RoundToInt(border * 0.42f), Mathf.RoundToInt(border * 0.42f), Mathf.RoundToInt(border * 0.2f), Mathf.RoundToInt(border * 0.2f));
        }

        // Unity's own gray, or a leather texture of another size (from before a screen-size change).
        static bool IsBuiltinOrOld(Texture2D bg) =>
            bg == builtinNormal || bg == builtinHover || bg == builtinActive || bg.name.StartsWith("btn_leather")
            || bg.name.StartsWith("button");      // Unity's built-in skin names its button textures "button", "button hover"...

        static void CopyState(GUIStyleState to, GUIStyleState from)
        {
            to.background = from.background;
            if (Close(to.textColor, builtinText) || to.textColor == Color.black || to.textColor == Color.white) to.textColor = from.textColor;
        }

        static bool Close(Color a, Color c) => Mathf.Abs(a.r - c.r) + Mathf.Abs(a.g - c.g) + Mathf.Abs(a.b - c.b) < 0.06f;

        // Every style draws in the game font unless it already names it.
        static void Font(GUIStyle s)
        {
            var f = HorseChapter.Fonts.GameFont.Regular;
            if (s.font != null && s.font != f) s.font = f;
        }
    }
}
