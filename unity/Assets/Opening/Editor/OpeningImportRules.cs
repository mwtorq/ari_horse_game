using UnityEditor;

namespace Opening.EditorTools
{
    /// <summary>Import settings for the opening's apartment art (Tools/opening/build_apartment.py output).</summary>
    public class OpeningImportRules : AssetPostprocessor
    {
        const string ArtRoot = "Assets/Opening/Art/";
        // Bump whenever these rules change: CI keeps the Library between builds.
        public override uint GetVersion() => 2;

        void OnPreprocessTexture()
        {
            if (!assetPath.StartsWith(ArtRoot)) return;
            var ti = (TextureImporter)assetImporter;
            string file = System.IO.Path.GetFileNameWithoutExtension(assetPath);
            ti.mipmapEnabled = true;
            ti.anisoLevel = 4;
            // The set only exists for the opening, so its textures stay small: 1024 for most things, 2048 for
            // the floor and the city out of the window, which fill the most screen.
            bool big = file.Contains("Parquet") || file.Contains("CityView");
            ti.maxTextureSize = big ? 2048 : 1024;
            if (file.EndsWith("_nor")) ti.textureType = TextureImporterType.NormalMap;
            else if (file.EndsWith("_ms") || file.EndsWith("_ao")) ti.sRGBTexture = false;
            // On iPhone and iPad, half size and ASTC: the set is only on screen for the opening, and the iPad
            // was closing the app around the time it loads (B232/B166 pattern).
            // The Android copy gets the same sizes and format (B660).
            foreach (string platform in new[] { "iPhone", "Android" })
                ti.SetPlatformTextureSettings(new TextureImporterPlatformSettings
                {
                    name = platform, overridden = true,
                    maxTextureSize = file.Contains("CityView") ? 2048 : big ? 1024 : 512,   // the city fills the window shot
                    format = TextureImporterFormat.ASTC_6x6,
                    compressionQuality = 50,
                });
            if (file.Contains("CityView"))
            {
                ti.wrapMode = UnityEngine.TextureWrapMode.Clamp;
                ti.mipmapEnabled = false;
            }
        }

        void OnPreprocessModel()
        {
            if (!assetPath.StartsWith(ArtRoot)) return;
            var mi = (ModelImporter)assetImporter;
            mi.importCameras = false;
            mi.importLights = false;
            mi.importBlendShapes = false;
            mi.isReadable = false;
            mi.materialImportMode = ModelImporterMaterialImportMode.ImportViaMaterialDescription;
            mi.materialLocation = ModelImporterMaterialLocation.InPrefab;
            mi.animationType = ModelImporterAnimationType.None;
            mi.importAnimation = false;
        }
    }
}
