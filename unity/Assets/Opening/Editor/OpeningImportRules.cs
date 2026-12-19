using UnityEditor;

namespace Opening.EditorTools
{
    /// <summary>Import settings for the opening's apartment art (Tools/opening/build_apartment.py output).</summary>
    public class OpeningImportRules : AssetPostprocessor
    {
        const string ArtRoot = "Assets/Opening/Art/";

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
