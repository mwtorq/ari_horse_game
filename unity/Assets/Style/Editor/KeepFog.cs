using UnityEditor;
using UnityEditor.Build;
using UnityEditor.Build.Reporting;
using UnityEngine;

namespace Style.EditorTools
{
    /// <summary>Keeps every fog mode in the player build. Unity's automatic fog stripping keeps only the fog
    /// mode the scene is saved with (linear haze over the land), so on devices the sea's exponential murk had no
    /// shader to draw it: under the sea the sea city stood sharp and flat with no depth at all, in both looks.
    /// Editor stills always have every mode, which hid it.</summary>
    [InitializeOnLoad]
    class KeepFog : IPreprocessBuildWithReport
    {
        static KeepFog() { EditorApplication.delayCall += Keep; }

        public int callbackOrder => -100;

        public void OnPreprocessBuild(BuildReport report) => Keep();

        static void Keep()
        {
            var assets = AssetDatabase.LoadAllAssetsAtPath("ProjectSettings/GraphicsSettings.asset");
            if (assets == null || assets.Length == 0) { Debug.LogWarning("[Style] fog: no graphics settings"); return; }
            var so = new SerializedObject(assets[0]);
            bool changed = false;
            changed |= Set(so, "m_FogStripping", 1);        // 1 = custom: keep the modes ticked below
            changed |= Set(so, "m_FogKeepLinear", 1);
            changed |= Set(so, "m_FogKeepExp", 1);
            changed |= Set(so, "m_FogKeepExp2", 1);
            if (changed) { so.ApplyModifiedPropertiesWithoutUndo(); AssetDatabase.SaveAssets(); }
            Debug.Log("[Style] fog modes kept for the build: linear, exponential, exponential squared");
        }

        static bool Set(SerializedObject so, string name, int value)
        {
            var p = so.FindProperty(name);
            if (p == null) { Debug.LogWarning("[Style] fog: no " + name); return false; }
            if (p.propertyType == SerializedPropertyType.Boolean)
            {
                if (p.boolValue == (value != 0)) return false;
                p.boolValue = value != 0;
                return true;
            }
            if (p.intValue == value) return false;
            p.intValue = value;
            return true;
        }
    }
}
