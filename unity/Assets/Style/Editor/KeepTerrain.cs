using UnityEditor;
using UnityEditor.Build;
using UnityEditor.Build.Reporting;
using UnityEngine;

namespace Style.EditorTools
{
    /// <summary>Keeps the drawn ground's instanced shader variants in the player build. Every terrain draws
    /// instanced (Terrain.drawInstanced), and with the default "strip unused" instancing setting Unity keeps the
    /// instanced variants of a shader only when a material in the build uses that shader with GPU instancing on.
    /// The style terrain shaders are only swapped in at run time, so no material used them: on devices the
    /// ground found no variant and was not drawn at all (the sky's haze showed through, B449, iPhone Dec 24).
    /// Editor stills compile every variant on demand, which hid it. These small materials in Resources keep them.</summary>
    [InitializeOnLoad]
    class KeepTerrain : IPreprocessBuildWithReport
    {
        static KeepTerrain() { EditorApplication.delayCall += Keep; }

        public int callbackOrder => -100;

        public void OnPreprocessBuild(BuildReport report) => Keep();

        static readonly (string shader, string file)[] Shaders =
        {
            ("Style/Terrain", "KeepStyleTerrain"),
            ("Hidden/Style/TerrainAdd", "KeepStyleTerrainAdd"),
            ("Hidden/Style/TerrainBase", "KeepStyleTerrainBase"),
            // The everyday look's own ground (B1984): its far and added layers hang on the main shader by name only.
            ("World/Terrain/Lit", "KeepWorldTerrain"),
            ("Hidden/World/Terrain/Lit Add", "KeepWorldTerrainAdd"),
            ("Hidden/World/Terrain/Lit Far", "KeepWorldTerrainFar"),
        };

        internal static void Keep()
        {
            const string folder = "Assets/Style/Resources/Style/Keep";
            if (!AssetDatabase.IsValidFolder(folder)) AssetDatabase.CreateFolder("Assets/Style/Resources/Style", "Keep");
            foreach (var (name, file) in Shaders)
            {
                var sh = Shader.Find(name);
                if (sh == null) { Debug.LogWarning("[Style] keep terrain: no shader " + name); continue; }
                string path = $"{folder}/{file}.mat";
                var m = AssetDatabase.LoadAssetAtPath<Material>(path);
                if (m == null) { m = new Material(sh); AssetDatabase.CreateAsset(m, path); }
                m.shader = sh;
                m.enableInstancing = true;
                m.EnableKeyword("_NORMALMAP");
                m.EnableKeyword("_TERRAIN_INSTANCED_PERPIXEL_NORMAL");
                EditorUtility.SetDirty(m);
            }
            AssetDatabase.SaveAssets();
            Debug.Log("[Style] drawn and everyday ground keep their instanced variants for the build");
        }
    }
}
