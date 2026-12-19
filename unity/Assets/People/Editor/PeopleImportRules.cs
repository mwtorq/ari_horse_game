using System.IO;
using UnityEditor;
using UnityEngine;

namespace People.EditorTools
{
    /// <summary>Import settings for everything under Assets/People/Art (Tools/people output).</summary>
    public class PeopleImportRules : AssetPostprocessor
    {
        const string ArtRoot = "Assets/People/Art/";

        void OnPreprocessTexture()
        {
            if (!assetPath.StartsWith(ArtRoot)) return;
            var ti = (TextureImporter)assetImporter;
            string file = Path.GetFileNameWithoutExtension(assetPath);
            ti.mipmapEnabled = true;
            ti.maxTextureSize = 2048;
            ti.anisoLevel = 2;
            if (file.EndsWith("_nor"))
            {
                ti.textureType = TextureImporterType.NormalMap;
                ti.maxTextureSize = 1024;
                return;
            }
            if (assetPath.EndsWith(".png"))
            {
                ti.alphaSource = TextureImporterAlphaSource.FromInput;
                ti.alphaIsTransparency = true;
            }
            if (file.StartsWith("Print_")) ti.wrapMode = TextureWrapMode.Clamp;
        }

        void OnPreprocessModel()
        {
            if (!assetPath.StartsWith(ArtRoot)) return;
            var mi = (ModelImporter)assetImporter;
            string file = Path.GetFileNameWithoutExtension(assetPath);
            mi.importCameras = false;
            mi.importLights = false;
            mi.importBlendShapes = false;
            mi.isReadable = false;
            mi.materialImportMode = ModelImporterMaterialImportMode.ImportViaMaterialDescription;
            mi.materialLocation = ModelImporterMaterialLocation.InPrefab;
            // Merfolk have a tail instead of legs, so no Humanoid avatar: Generic, with their own Idle and Swim clips.
            bool mer = file.StartsWith("Mer_");
            mi.animationType = mer ? ModelImporterAnimationType.Generic : ModelImporterAnimationType.Human;
            mi.avatarSetup = ModelImporterAvatarSetup.CreateFromThisModel;
            bool hasClips = mer || file.StartsWith("Rider_") || file.StartsWith("Townsfolk_") || assetPath.Contains("/Animations/");
            mi.importAnimation = hasClips;
            mi.resampleCurves = true;
            mi.animationCompression = ModelImporterAnimationCompression.Optimal;
        }

        void OnPreprocessAnimation()
        {
            if (!assetPath.StartsWith(ArtRoot)) return;
            var mi = (ModelImporter)assetImporter;
            var clips = mi.defaultClipAnimations;
            foreach (var c in clips)
            {
                // Blender takes arrive as "Rider|Rider|Idle"; keep the last part
                int bar = c.name.LastIndexOf('|');
                if (bar >= 0) c.name = c.name.Substring(bar + 1);
                c.loopTime = true;
                c.lockRootRotation = true;
                c.lockRootHeightY = true;
                c.lockRootPositionXZ = true;
                c.keepOriginalOrientation = true;
                c.keepOriginalPositionY = true;
                c.keepOriginalPositionXZ = true;
            }
            mi.clipAnimations = clips;
        }
    }
}
