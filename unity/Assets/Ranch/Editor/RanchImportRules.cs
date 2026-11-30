using UnityEditor;
using UnityEngine;

namespace Ranch.EditorTools
{
    /// <summary>Import settings for the generated ranch art (Tools/blender output).</summary>
    public class RanchImportRules : AssetPostprocessor
    {
        const string ArtRoot = "Assets/Ranch/Art/";

        void OnPreprocessTexture()
        {
            if (!assetPath.StartsWith(ArtRoot)) return;
            var ti = (TextureImporter)assetImporter;
            string file = System.IO.Path.GetFileNameWithoutExtension(assetPath);

            if (assetPath.Contains("/Sky/"))
            {
                var s = new TextureImporterSettings();
                ti.ReadTextureSettings(s);
                s.textureShape = TextureImporterShape.TextureCube;
                s.generateCubemap = TextureImporterGenerateCubemap.AutoCubemap;
                s.cubemapConvolution = TextureImporterCubemapConvolution.None;
                ti.SetTextureSettings(s);
                ti.maxTextureSize = 2048;
                ti.mipmapEnabled = true;
                return;
            }

            ti.mipmapEnabled = true;
            ti.maxTextureSize = 2048;
            ti.anisoLevel = 4;
            if (file.EndsWith("_nor"))
            {
                ti.textureType = TextureImporterType.NormalMap;
            }
            else if (file.EndsWith("_ms") || file.EndsWith("_ao"))
            {
                ti.sRGBTexture = false;
            }
            if (file == "grass_blade_atlas")
            {
                ti.wrapMode = TextureWrapMode.Clamp;
                ti.maxTextureSize = 256;
            }
            if (file == "sleipner_hair")
            {
                ti.alphaIsTransparency = true;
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
            if (IsHorse(assetPath))
            {
                mi.animationType = ModelImporterAnimationType.Generic;
                mi.avatarSetup = ModelImporterAvatarSetup.CreateFromThisModel;
                mi.importAnimation = true;
                mi.resampleCurves = true;
                mi.animationCompression = ModelImporterAnimationCompression.Optimal;
            }
            else
            {
                mi.animationType = ModelImporterAnimationType.None;
                mi.importAnimation = false;
            }
        }

        void OnPreprocessAnimation()
        {
            if (!IsHorse(assetPath)) return;
            var mi = (ModelImporter)assetImporter;
            var clips = mi.defaultClipAnimations;
            foreach (var c in clips)
            {
                c.loopTime = true;
                c.lockRootRotation = true;
                c.lockRootHeightY = true;
                c.lockRootPositionXZ = true;
            }
            mi.clipAnimations = clips;
        }

        static bool IsHorse(string path) => path.StartsWith(ArtRoot) && path.EndsWith("SleipnerHorse.fbx");
    }
}
