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
                // The sky that surfaces mirror is blurred to suit how rough each one is. Unblurred, shirts and coats
                // showed sharp white spots of sky, as if wet (B1757).
                bool mirrored = file.EndsWith("_reflect");
                s.cubemapConvolution = mirrored ? TextureImporterCubemapConvolution.Specular : TextureImporterCubemapConvolution.None;
                ti.SetTextureSettings(s);
                ti.maxTextureSize = mirrored ? 512 : 2048;
                // The drawn sky keeps no smaller copies (B1984, build 3743): a thin pale vertical line stood in the sky at
                // the four diagonal compass bearings (northeast, southeast, southwest, northwest), exactly where the
                // cube's side faces meet, and only where clouds gave it something to show against. Along a face edge the
                // sampler steps to a smaller, blurrier copy for one pixel. The sky is drawn near its own size, so it
                // needs none; the mirrored sky keeps its blurred copies, which surfaces use by roughness.
                ti.mipmapEnabled = mirrored;
                ti.wrapMode = TextureWrapMode.Clamp;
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
            if (file.EndsWith("_atlas"))
            {
                // Alpha-tested foliage cards: keep leaf coverage in the lower mips so far trees stay full.
                ti.wrapMode = TextureWrapMode.Clamp;
                ti.alphaSource = TextureImporterAlphaSource.FromInput;
                ti.alphaIsTransparency = true;
                ti.mipMapsPreserveCoverage = true;
                ti.alphaTestReferenceValue = 0.35f;
                ti.anisoLevel = 2;
            }
            if (file == "horse_hair_cut")
            {
                // Manes and tails (B1984): without this the smaller copies lose strands, so a horse a few steps away had a
                // thin, speckled tail. The value is the material's own alpha cutoff.
                ti.alphaSource = TextureImporterAlphaSource.FromInput;
                ti.alphaIsTransparency = true;
                ti.mipMapsPreserveCoverage = true;
                ti.alphaTestReferenceValue = 0.4f;
            }
            if (file.EndsWith("_src"))
            {
                // Untouched source photos kept for Tools/blender/derive_art.py; not used by any material.
                ti.maxTextureSize = 32;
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
            // The bushes bend their own leaves around whoever pushes through (RanchBush), so their meshes stay readable.
            mi.isReadable = System.IO.Path.GetFileName(assetPath).StartsWith("Shrub");
            mi.materialImportMode = ModelImporterMaterialImportMode.ImportViaMaterialDescription;
            mi.materialLocation = ModelImporterMaterialLocation.InPrefab;
            if (IsAnimated(assetPath))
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
            if (!IsAnimated(assetPath)) return;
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

        static bool IsHorse(string path) => path.StartsWith(ArtRoot) && path.EndsWith("Horse.fbx");
        static bool IsAnimated(string path) => IsHorse(path) || (path.StartsWith(ArtRoot) && (path.EndsWith("BarnCat.fbx") || path.EndsWith("BarnCatWalk.fbx")));
    }
}
