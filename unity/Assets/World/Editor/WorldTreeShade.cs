using System.IO;
using UnityEditor;
using UnityEngine;

namespace World.EditorTools
{
    /// <summary>
    /// The shade under every tree of the land, as one picture from above (B2312). Real shadows reach 90 m from the eye and
    /// less on small devices, so from a hilltop or the air trees stood on bright grass with nothing under them, like green
    /// lollipops (build 3769, style-streets-pine-air). The ground shaders read this picture past the real shadows
    /// (WorldTreeShade in WorldTerrainFar.hlsl) and shift it away from the sun. Drawn when the world is built, from the trees
    /// as they are planted, so it always fits them.
    /// </summary>
    public static class WorldTreeShade
    {
        const string Folder = "Assets/Resources/WorldGround", File = Folder + "/tree_shade.png";
        const int Size = 4096;
        // crown radius (m) at scale 1, by kind: TreeA, TreeB, TreeC, TreeFarA, TreeFarB, PineA, PineB, AutumnA (wood_shade.py)
        static readonly float[] Radius = { 3.6f, 3.6f, 3.6f, 3.6f, 3.6f, 2.4f, 2.4f, 3.6f };

        [System.Serializable] class RanchTree { public string model; public float[] pos; public float scale; }
        [System.Serializable] class RanchLayout { public RanchTree[] trees; }

        /// <summary>The ranch's own trees in the land's form (x, z, kind, scale, turn; the layout's axes
        /// run the other way, as in RanchSceneBuilder.B2U). They stand as objects, not in the land's
        /// list, so past the real shadows nothing lay under them, and in fall no leaves (B2352).</summary>
        static float[] WithRanch(float[] trees)
        {
            const string file = "Assets/Ranch/Data/layout.json";
            if (!System.IO.File.Exists(file)) return trees;
            var ranch = JsonUtility.FromJson<RanchLayout>(System.IO.File.ReadAllText(file))?.trees;
            if (ranch == null) return trees;
            var all = new System.Collections.Generic.List<float>(trees);
            foreach (var t in ranch)
                if (t.pos != null && t.pos.Length >= 2)
                    all.AddRange(new[] { -t.pos[0], -t.pos[1], 0f, t.model == "TreeHero" ? t.scale * 1.4f : t.scale, 0f });
            return all.ToArray();
        }

        public static void Draw(float[] trees, float half)
        {
            trees = WithRanch(trees);
            var light = new float[Size * Size];
            for (int i = 0; i < light.Length; i++) light[i] = 1f;
            float cell = 2f * half / Size;
            int drawn = 0;
            for (int k = 0; k + 4 < trees.Length; k += 5)
            {
                float scale = trees[k + 3];
                if (scale < 0.25f) continue;                                    // brush and juniper
                float r = Radius[Mathf.Clamp(Mathf.RoundToInt(trees[k + 2]), 0, Radius.Length - 1)] * scale / cell;
                float cx = (trees[k] + half) / cell - 0.5f, cz = (trees[k + 1] + half) / cell - 0.5f;
                int x0 = Mathf.Max(0, Mathf.FloorToInt(cx - r - 1f)), x1 = Mathf.Min(Size - 1, Mathf.CeilToInt(cx + r + 1f));
                int z0 = Mathf.Max(0, Mathf.FloorToInt(cz - r - 1f)), z1 = Mathf.Min(Size - 1, Mathf.CeilToInt(cz + r + 1f));
                for (int z = z0; z <= z1; z++)
                    for (int x = x0; x <= x1; x++)
                    {
                        float away = Mathf.Sqrt((x - cx) * (x - cx) + (z - cz) * (z - cz));
                        float dark = 0.92f * Mathf.Clamp01(r + 0.5f - away);    // how much of the cell the crown covers
                        light[z * Size + x] *= 1f - dark;
                    }
                drawn++;
            }
            var pixels = new byte[Size * Size];
            for (int i = 0; i < pixels.Length; i++) pixels[i] = (byte)Mathf.RoundToInt(255f * (1f - light[i]));
            var tex = new Texture2D(Size, Size, TextureFormat.R8, false, true);
            tex.LoadRawTextureData(pixels);
            tex.Apply();
            Directory.CreateDirectory(Folder);
            System.IO.File.WriteAllBytes(File, tex.EncodeToPNG());
            Object.DestroyImmediate(tex);
            AssetDatabase.ImportAsset(File, ImportAssetOptions.ForceUpdate);
            if (AssetImporter.GetAtPath(File) is TextureImporter rule)
            {
                rule.sRGBTexture = false;
                rule.mipmapEnabled = true;
                rule.wrapMode = TextureWrapMode.Clamp;
                rule.anisoLevel = 2;
                rule.maxTextureSize = Size;
                rule.textureCompression = TextureImporterCompression.Compressed;
                // about 5 MB on a phone or tablet
                foreach (string platform in new[] { "iPhone", "Android" })
                    rule.SetPlatformTextureSettings(new TextureImporterPlatformSettings
                    {
                        name = platform, overridden = true, maxTextureSize = Size, format = TextureImporterFormat.ASTC_8x8,
                    });
                rule.SaveAndReimport();
            }
            else Debug.LogWarning("[World] tree shade: the picture did not import, far trees stand on bright grass");
            Debug.Log($"[World] tree shade: {drawn} crowns in one {Size} picture");
        }
    }
}
