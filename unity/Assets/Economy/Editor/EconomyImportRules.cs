using UnityEditor;

namespace Economy.EditorTools
{
    /// <summary>Import settings for the economy thread's art (Tools/blender/build_economy.py output).</summary>
    public class EconomyImportRules : AssetPostprocessor
    {
        const string ArtRoot = "Assets/Economy/Art/";

        void OnPreprocessTexture()
        {
            if (!assetPath.StartsWith(ArtRoot)) return;
            var ti = (TextureImporter)assetImporter;
            string file = System.IO.Path.GetFileNameWithoutExtension(assetPath);
            ti.mipmapEnabled = true;
            ti.maxTextureSize = 1024;
            ti.anisoLevel = 4;
            if (file.EndsWith("_nor")) ti.textureType = TextureImporterType.NormalMap;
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
