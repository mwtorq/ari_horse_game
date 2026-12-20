using UnityEditor;
using UnityEngine;

namespace Rider.EditorTools
{
    /// <summary>Seasonal ground-cover atlases (B270) import like the ranch's own card atlases: alpha-tested,
    /// coverage kept in the lower mips, so far tufts don't thin out.</summary>
    public class RiderImportRules : AssetPostprocessor
    {
        void OnPreprocessTexture()
        {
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
