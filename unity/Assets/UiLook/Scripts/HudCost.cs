using System;
using System.Collections.Generic;
using System.Reflection;
using UnityEngine;

namespace HorseChapter.UiLook
{
    /// <summary>
    /// Half the work of the game's screens (B1728, a cooler phone). About sixty scripts draw buttons and words, and
    /// Unity ran each of them twice for every picture: once to lay out, once to draw. Every screen here gives its own places
    /// (Rect), so the layout run did nothing. This switches it off for all of them but the few that use it. On a PC
    /// it stays, because the keyboard and gamepad press buttons in that run (PcPlay.PcInput).
    /// </summary>
    public class HudCost : MonoBehaviour
    {
        /// <summary>Screens that read EventType.Layout themselves. Add a script here if it needs the layout run.</summary>
        static readonly HashSet<string> Needs = new HashSet<string> { "BarnChores", "TravelerTalk", "CharacterCreator" };

        /// <summary>True once most screens skip the layout run (HudSpace then keeps the open panels through it).</summary>
        public static bool On { get; private set; }

        static readonly Dictionary<Type, bool> skips = new Dictionary<Type, bool>();
        float again;
        int looks;

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]
        static void Begin()
        {
            if (On || Application.isEditor || PcPlay.PcInput.On) return;
            On = true;
            var go = new GameObject("Screens without a layout run");
            DontDestroyOnLoad(go);
            go.AddComponent<HudCost>();
        }

        void OnEnable() { UnityEngine.SceneManagement.SceneManager.sceneLoaded += Loaded; }
        void OnDisable() { UnityEngine.SceneManagement.SceneManager.sceneLoaded -= Loaded; }
        void Loaded(UnityEngine.SceneManagement.Scene s, UnityEngine.SceneManagement.LoadSceneMode m) { looks = 0; again = Time.unscaledTime + 1f; }

        // A second after a scene has loaded, once its scripts have added theirs, and once more for late ones.
        void Update()
        {
            if (looks >= 2 || Time.unscaledTime < again) return;
            looks++;
            again = Time.unscaledTime + 15f;
            int n = 0;
            foreach (var b in FindObjectsByType<MonoBehaviour>(FindObjectsInactive.Include, FindObjectsSortMode.None))
                if (b != null && b.useGUILayout && Skips(b.GetType())) { b.useGUILayout = false; n++; }
            if (n > 0) Debug.Log($"[Hud] {n} screens draw without a layout run");
        }

        static bool Skips(Type t)
        {
            if (skips.TryGetValue(t, out bool yes)) return yes;
            const BindingFlags F = BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic | BindingFlags.DeclaredOnly;
            yes = false;
            for (var b = t; b != null && b != typeof(MonoBehaviour); b = b.BaseType)
                if (b.GetMethod("OnGUI", F) != null) { yes = !Needs.Contains(t.Name); break; }
            skips[t] = yes;
            return yes;
        }
    }
}
