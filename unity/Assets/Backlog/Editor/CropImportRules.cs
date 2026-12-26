using UnityEditor;

namespace Backlog.EditorTools
{
    /// <summary>Import settings for the garden's plant models (Tools/blender/build_crops.py, B1508): plain still meshes
    /// kept small in memory, with no materials of their own (GardenPlants gives them the one they share).</summary>
    public class CropImportRules : AssetPostprocessor
    {
        void OnPreprocessModel()
        {
            if (!assetPath.StartsWith("Assets/Backlog/Resources/Crops/")) return;
            var mi = (ModelImporter)assetImporter;
            mi.importCameras = false;
            mi.importLights = false;
            mi.importBlendShapes = false;
            mi.isReadable = false;
            mi.importAnimation = false;
            mi.animationType = ModelImporterAnimationType.None;
            mi.materialImportMode = ModelImporterMaterialImportMode.None;
            mi.meshCompression = ModelImporterMeshCompression.Medium;
        }
    }
}
