using UnityEngine;

namespace HorseChapter.Fonts
{
    /// <summary>
    /// The one font of A Horse Chapter (B700). Every IMGUI label and button draws with GUI.skin's font unless its
    /// style names another, so setting the shared default skin's font once, before any other OnGUI, changes all
    /// game text. 3D text (notice board, phone screen) asks <see cref="Regular"/> directly.
    /// The TTF files ship in Resources/GameFont under the SIL Open Font License (see THIRD_PARTY_NOTICES.md),
    /// so iPhone, iPad and Android draw the same letters.
    /// </summary>
    [DefaultExecutionOrder(-10000)]
    public sealed class GameFont : MonoBehaviour
    {
        public const string Family = "Signika";
        static Font regular;

        /// <summary>The game font, or Unity's built-in font if the file is missing.</summary>
        public static Font Regular
        {
            get
            {
                if (regular == null) regular = Resources.Load<Font>("GameFont/" + Family + "-Regular");
                if (regular == null) regular = Resources.GetBuiltinResource<Font>("LegacyRuntime.ttf");
                return regular;
            }
        }

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]
        static void Boot()
        {
            if (FindAnyObjectByType<GameFont>() != null) return;
            var go = new GameObject("Game font");
            go.hideFlags = HideFlags.HideInHierarchy;
            DontDestroyOnLoad(go);
            go.AddComponent<GameFont>();
        }

        void OnGUI()
        {
            var f = Regular;
            if (GUI.skin.font != f) GUI.skin.font = f;
        }
    }
}
