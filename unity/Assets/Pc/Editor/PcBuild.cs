using UnityEditor;
using UnityEditor.Build;
using UnityEngine;
using UnityEngine.Rendering;

namespace PcPlay.EditorTools
{
    /// <summary>The Windows build's own settings, on top of the shared ones (B1701), and the CI stills of the PC's
    /// Settings page: hud-pc-settings-pc.png and hud-pc-keys-pc.png.</summary>
    public static class PcBuild
    {
        public static void Configure(string bundleId)
        {
            var pc = NamedBuildTarget.Standalone;
            PlayerSettings.SetApplicationIdentifier(pc, bundleId);
            // Mono, not IL2CPP: the Linux build machine can only make a Windows game with Mono.
            PlayerSettings.SetScriptingBackend(pc, ScriptingImplementation.Mono2x);
            PlayerSettings.SetManagedStrippingLevel(pc, ManagedStrippingLevel.Disabled);
            PlayerSettings.SetUseDefaultGraphicsAPIs(BuildTarget.StandaloneWindows64, false);
            PlayerSettings.SetGraphicsAPIs(BuildTarget.StandaloneWindows64, new[] { GraphicsDeviceType.Direct3D11 });
            PlayerSettings.fullScreenMode = FullScreenMode.FullScreenWindow;
            PlayerSettings.defaultIsNativeResolution = true;
            PlayerSettings.defaultScreenWidth = 1600;
            PlayerSettings.defaultScreenHeight = 900;
            PlayerSettings.resizableWindow = true;
            PlayerSettings.allowFullscreenSwitch = true;             // Alt and Enter
            PlayerSettings.runInBackground = false;                  // it holds still behind another window, as on a phone
            PlayerSettings.forceSingleInstance = true;               // two copies would write the same saves
            PlayerSettings.usePlayerLog = true;
            AddPadAxes();
        }

        /// <summary>The gamepad's axes, "Pad 1" to "Pad 10", which Unity's own input settings don't have
        /// (PcPlay.Pad reads them).</summary>
        static void AddPadAxes()
        {
            var assets = AssetDatabase.LoadAllAssetsAtPath("ProjectSettings/InputManager.asset");
            if (assets == null || assets.Length == 0) throw new System.Exception("[PC] no input settings to add the gamepad to");
            var so = new SerializedObject(assets[0]);
            var axes = so.FindProperty("m_Axes");
            var have = new System.Collections.Generic.HashSet<string>();
            for (int i = 0; i < axes.arraySize; i++) have.Add(axes.GetArrayElementAtIndex(i).FindPropertyRelative("m_Name").stringValue);
            for (int n = 1; n <= 10; n++)
            {
                if (have.Contains("Pad " + n)) continue;
                axes.arraySize++;
                so.ApplyModifiedPropertiesWithoutUndo();
                var a = axes.GetArrayElementAtIndex(axes.arraySize - 1);
                a.FindPropertyRelative("m_Name").stringValue = "Pad " + n;
                foreach (var s in new[] { "descriptiveName", "descriptiveNegativeName", "negativeButton", "positiveButton", "altNegativeButton", "altPositiveButton" })
                    a.FindPropertyRelative(s).stringValue = "";
                a.FindPropertyRelative("gravity").floatValue = 0f;
                a.FindPropertyRelative("dead").floatValue = 0.05f;
                a.FindPropertyRelative("sensitivity").floatValue = 1f;
                a.FindPropertyRelative("snap").boolValue = false;
                a.FindPropertyRelative("invert").boolValue = false;
                a.FindPropertyRelative("type").intValue = 2;                   // a joystick axis
                a.FindPropertyRelative("axis").intValue = n - 1;
                a.FindPropertyRelative("joyNum").intValue = 0;                 // of any joystick
            }
            so.ApplyModifiedPropertiesWithoutUndo();
            AssetDatabase.SaveAssets();
            Debug.Log($"[PC] input settings: {axes.arraySize} axes, the gamepad's among them");
        }

        static GameObject still;

        [InitializeOnLoadMethod]
        static void Register()
        {
            var panels = HorseChapter.UiLook.EditorTools.HudShots.Panels;
            panels.RemoveAll(p => p.name.StartsWith("pc-"));
            panels.Add(("pc-settings", on => Show(on, false)));
            panels.Add(("pc-keys", on => Show(on, true)));
            var taps = HorseChapter.UiLook.EditorTools.HudShots.Taps;
            taps.RemoveAll(t => t.panel.StartsWith("pc-"));
            taps.Add(("pc-settings", "Close", () => PcSettings.IsOpen));
        }

        static void Show(bool on, bool keys)
        {
            if (still != null) Object.DestroyImmediate(still);
            still = null;
            PcSettings.ForStill(on, keys);
            if (!on) return;
            still = new GameObject("PcSettingsStill");
            still.AddComponent<PcSettings>();
        }
    }
}
