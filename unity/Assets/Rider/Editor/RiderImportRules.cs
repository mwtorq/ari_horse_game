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
            // Winter's tufts have snow-white behind their stems, so small copies pale into the snow (bare_trees.py, B1984);
            // this switch would paint straw over it.
            ti.alphaIsTransparency = !assetPath.EndsWith("ground_tuft_winter_atlas.png");
            // The bare twigs, near and far, carry their own veil that fills the smaller copies (bare_twigs.py); holding them to the
            // full picture's thin cover broke the crowns into dots from about 60 m (B1984).
            ti.mipMapsPreserveCoverage = !assetPath.EndsWith("leaf_winter_atlas.png") && !assetPath.EndsWith("world_impostor_winter_atlas.png");
            ti.alphaTestReferenceValue = 0.35f;
            ti.anisoLevel = 2;
        }
    }
}
