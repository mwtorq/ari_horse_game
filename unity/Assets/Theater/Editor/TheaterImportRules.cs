using UnityEditor;

namespace Theater.EditorTools
{
    /// <summary>Import settings for the Grand Theater's hall (Tools/theater/build_theater_hall.py output, CC0 textures).</summary>
    public class TheaterImportRules : AssetPostprocessor
    {
        const string ArtRoot = "Assets/Theater/Art/";

        void OnPreprocessTexture()
        {
            if (!assetPath.StartsWith(ArtRoot)) return;
            var ti = (TextureImporter)assetImporter;
            ti.mipmapEnabled = true;
            ti.maxTextureSize = 1024;
            ti.anisoLevel = 4;
            if (System.IO.Path.GetFileNameWithoutExtension(assetPath).EndsWith("_nor")) ti.textureType = TextureImporterType.NormalMap;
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
