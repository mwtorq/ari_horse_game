using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace Economy.EditorTools
{
    /// <summary>
    /// The pictures on the shop, bag and garden cards (Economy/Resources/Icons) and in the wardrobe. They are drawn on the
    /// screen, not on anything in the world, so texture streaming never saw them near the camera and loaded a tiny copy,
    /// and the low-memory texture limit cut them again: every shop's pictures were blocky on a phone (B1727). They keep
    /// their full size; Unity still picks a smaller copy by itself when a picture is drawn small.
    /// </summary>
    public class ShopPictures : AssetPostprocessor
    {
        static readonly string[] Roots = { "Assets/Economy/Resources/Icons", "Assets/Rider/Resources/Wardrobe" };

        public static bool Is(string path)
        {
            foreach (var r in Roots) if (path.StartsWith(r + "/")) return true;
            return false;
        }

        static bool Right(TextureImporter ti) => ti.ignoreMipmapLimit && !ti.streamingMipmaps && ti.wrapMode == TextureWrapMode.Clamp && ti.alphaIsTransparency;

        static void Set(TextureImporter ti)
        {
            ti.mipmapEnabled = true;
            ti.streamingMipmaps = false;
            ti.ignoreMipmapLimit = true;
            ti.alphaIsTransparency = true;
            ti.wrapMode = TextureWrapMode.Clamp;
            ti.filterMode = FilterMode.Trilinear;
            ti.maxTextureSize = 512;
            ti.textureCompression = TextureImporterCompression.CompressedHQ;
        }

        void OnPreprocessTexture() { if (Is(assetPath)) Set((TextureImporter)assetImporter); }

        /// <summary>Brings pictures imported before this rule up to date: CI keeps imported files between builds, and a new
        /// rule version would import every texture in the game again.</summary>
        public static void Prepare()
        {
            int n = 0;
            foreach (var guid in AssetDatabase.FindAssets("t:Texture2D", Roots))
            {
                var ti = AssetImporter.GetAtPath(AssetDatabase.GUIDToAssetPath(guid)) as TextureImporter;
                if (ti == null || Right(ti)) continue;
                Set(ti);
                ti.SaveAndReimport();
                n++;
            }
            Debug.Log($"[Economy] shop pictures kept at full size: {n} imported again");
        }

        /// <summary>Build check: pictures that would load as a small copy, or an empty list.</summary>
        public static List<string> Failures()
        {
            var bad = new List<string>();
            foreach (var guid in AssetDatabase.FindAssets("t:Texture2D", Roots))
            {
                string path = AssetDatabase.GUIDToAssetPath(guid);
                if (AssetImporter.GetAtPath(path) is TextureImporter ti && !Right(ti)) bad.Add(path);
            }
            return bad;
        }
    }
}
