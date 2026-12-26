using UnityEditor;

namespace Opening.EditorTools
{
    /// <summary>Import settings for the opening's apartment art (Tools/opening/build_apartment.py output).</summary>
    public class OpeningImportRules : AssetPostprocessor
    {
        const string ArtRoot = "Assets/Opening/Art/";
        // Bump whenever these rules change: CI keeps the Library between builds.
        public override uint GetVersion() => 3;

        const string PictureRoot = "Assets/Opening/Resources/Opening/";

        /// <summary>The opening's own room, pictures and phone video (B1152). They are only loaded while the story plays,
        /// so they skip both the low-memory texture limit and texture streaming, which had cut them to a sixteenth of
        /// their size on an Android phone. MemoryTextureRules leaves them out of streaming.</summary>
        public static bool KeepsDetail(string path) => path.StartsWith(ArtRoot) || path.StartsWith(PictureRoot);

        /// <summary>Build check (B1152): the opening's textures and the rider's clothes keep their detail when memory runs
        /// short. Returns what is wrong, or an empty list.</summary>
        public static System.Collections.Generic.List<string> BlurFailures()
        {
            var bad = new System.Collections.Generic.List<string>();
            foreach (var guid in AssetDatabase.FindAssets("t:Texture2D", new[] { "Assets/Opening/Art", "Assets/Opening/Resources/Opening", "Assets/People/Art/Textures" }))
            {
                string path = AssetDatabase.GUIDToAssetPath(guid);
                bool own = KeepsDetail(path);
                if (!own && !People.EditorTools.PeopleImportRules.IsRiderColor(path)) continue;
                var ti = AssetImporter.GetAtPath(path) as TextureImporter;
                if (ti == null || !ti.mipmapEnabled) continue;      // no smaller copies: always full size
                if (!ti.ignoreMipmapLimit) bad.Add(path + ": shrinks with the low-memory texture limit");
                if (own && ti.streamingMipmaps) bad.Add(path + ": streamed (may load only a small copy)");
            }
            return bad;
        }

        void OnPreprocessTexture()
        {
            if (!KeepsDetail(assetPath)) return;
            var ti = (TextureImporter)assetImporter;
            ti.ignoreMipmapLimit = true;
            if (assetPath.StartsWith(PictureRoot))
            {
                // The phone video, the farm photos and the framed prints: their own size and shape (Unity's default
                // squeezed 1280 x 540 into 1024 x 512), under 1.5 MB each.
                ti.npotScale = TextureImporterNPOTScale.None;
                ti.mipmapEnabled = true;
                ti.anisoLevel = 4;
                ti.wrapMode = UnityEngine.TextureWrapMode.Clamp;
                foreach (string platform in new[] { "iPhone", "Android" })
                    ti.SetPlatformTextureSettings(new TextureImporterPlatformSettings
                    {
                        name = platform, overridden = true, maxTextureSize = 2048,
                        format = TextureImporterFormat.ASTC_5x5, compressionQuality = 50,
                    });
                return;
            }
            string file = System.IO.Path.GetFileNameWithoutExtension(assetPath);
            ti.mipmapEnabled = true;
            ti.anisoLevel = 4;
            // The set only exists for the opening, so its textures stay small: 1024 for most things, 2048 for
            // the floor and the city out of the window, which fill the most screen.
            bool big = file.Contains("Parquet") || file.Contains("CityView");
            ti.maxTextureSize = big ? 2048 : 1024;
            if (file.EndsWith("_nor")) ti.textureType = TextureImporterType.NormalMap;
            else if (file.EndsWith("_ms") || file.EndsWith("_ao")) ti.sRGBTexture = false;
            // On iPhone and iPad, half size and ASTC: the set is only on screen for the opening, and the iPad
            // was closing the app around the time it loads (B232/B166 pattern).
            // The Android copy gets the same sizes and format (B660).
            foreach (string platform in new[] { "iPhone", "Android" })
                ti.SetPlatformTextureSettings(new TextureImporterPlatformSettings
                {
                    name = platform, overridden = true,
                    maxTextureSize = file.Contains("CityView") ? 2048 : big ? 1024 : 512,   // the city fills the window shot
                    format = TextureImporterFormat.ASTC_6x6,
                    compressionQuality = 50,
                });
            if (file.Contains("CityView"))
            {
                ti.wrapMode = UnityEngine.TextureWrapMode.Clamp;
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
            mi.isReadable = false;
            mi.materialImportMode = ModelImporterMaterialImportMode.ImportViaMaterialDescription;
            mi.materialLocation = ModelImporterMaterialLocation.InPrefab;
            mi.animationType = ModelImporterAnimationType.None;
            mi.importAnimation = false;
        }
    }
}
