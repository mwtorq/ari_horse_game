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

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]
        static void Boot()
        {
            if (FindAnyObjectByType<GameSkin>() != null) return;
            var go = new GameObject("Game skin");
            go.hideFlags = HideFlags.HideInHierarchy;
            DontDestroyOnLoad(go);
            go.AddComponent<GameSkin>();
        }

        /// <summary>The texture height for buttons of about this many pixels: corners at most 3/8 of it.</summary>
        static int SizeFor(float buttonHeight) => buttonHeight < 72f ? 64 : buttonHeight < 104f ? 96 : 128;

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
            applied = size;
            int border = Mathf.RoundToInt(size * 0.375f);
            var cream = new Color32(252, 244, 228, 255);
            b.border = new RectOffset(border, border, border, border);
            b.padding = new RectOffset(Mathf.RoundToInt(border * 0.55f), Mathf.RoundToInt(border * 0.55f), 4, 4);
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
    }
}
