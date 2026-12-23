using UnityEditor;
using UnityEngine;

namespace Rider.EditorTools
{
    /// <summary>Hat surface textures (B434), and seasonal ground-cover atlases (B270) import like the ranch's own card atlases: alpha-tested,
    /// coverage kept in the lower mips, so far tufts don't thin out.</summary>
    public class RiderImportRules : AssetPostprocessor
    {
        void OnPreprocessTexture()
        {
            if (assetPath.StartsWith("Assets/Rider/Resources/Headwear/"))
            {
                // hat felt and helmet velvet (B434): tiling, small; the _n files are normal maps
                var t = (TextureImporter)assetImporter;
                t.wrapMode = TextureWrapMode.Repeat;
                t.maxTextureSize = 256;
                t.mipmapEnabled = true;
                t.anisoLevel = 2;
                if (assetPath.EndsWith("_n.png")) t.textureType = TextureImporterType.NormalMap;
                return;
            }
            if (!assetPath.StartsWith("Assets/Rider/Resources/Seasons/") || !assetPath.EndsWith("_atlas.png")) return;
            var ti = (TextureImporter)assetImporter;
            ti.mipmapEnabled = true;
            ti.maxTextureSize = 1024;
            ti.wrapMode = TextureWrapMode.Clamp;
            ti.alphaSource = TextureImporterAlphaSource.FromInput;
            ti.alphaIsTransparency = true;
            ti.mipMapsPreserveCoverage = true;
            ti.alphaTestReferenceValue = 0.35f;
            ti.anisoLevel = 2;
        }
    }
}
