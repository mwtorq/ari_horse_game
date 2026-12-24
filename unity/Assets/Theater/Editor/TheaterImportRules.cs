using UnityEditor;

namespace Theater.EditorTools
{
    /// <summary>Import settings for the Grand Theater's hall (Tools/theater/build_theater_hall.py output, CC0 textures).</summary>
    public class TheaterImportRules : AssetPostprocessor
    {
        const string ArtRoot = "Assets/Theater/Art/";
        // Bump whenever these rules change: CI keeps the Library between builds.
        public override uint GetVersion() => 1;

        void OnPreprocessTexture()
        {
            if (!assetPath.StartsWith(ArtRoot)) return;
            var ti = (TextureImporter)assetImporter;
            ti.mipmapEnabled = true;
            // The audience atlas (2048 x 4096: a 512 px face for each of 16 people, B739) keeps its full size on every
            // platform; the hall's tiling textures stay at 1024.
            ti.maxTextureSize = System.IO.Path.GetFileName(assetPath) == "theater_crowd_atlas.jpg" ? 4096 : 1024;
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
