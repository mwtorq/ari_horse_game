using UnityEditor;

namespace Theater.EditorTools
{
    /// <summary>Import settings for the Grand Theater's hall (Tools/theater/build_theater_hall.py output, CC0 textures).</summary>
    public class TheaterImportRules : AssetPostprocessor
    {
        const string ArtRoot = "Assets/Theater/Art/";
        // Bump whenever these rules change: CI keeps the Library between builds.
        public override uint GetVersion() => 2;

        void OnPreprocessTexture()
        {
            // The show blanket's velvet pile normal map, loaded at run time from Resources (TheaterCostume).
            if (assetPath.StartsWith("Assets/Theater/Resources/") && System.IO.Path.GetFileNameWithoutExtension(assetPath).EndsWith("_nor"))
            {
                ((TextureImporter)assetImporter).textureType = TextureImporterType.NormalMap;
                return;
            }
            if (!assetPath.StartsWith(ArtRoot)) return;
            var ti = (TextureImporter)assetImporter;
            ti.mipmapEnabled = true;
            // The audience atlas (2048: a 256 px square for each face and outfit of 16 people, B739) keeps its full
            // size; the hall's tiling textures stay at 1024.
            ti.maxTextureSize = System.IO.Path.GetFileName(assetPath) == "theater_crowd_atlas.jpg" ? 2048 : 1024;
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
