using UnityEditor;
using UnityEngine;

namespace World.EditorTools
{
    /// <summary>Import settings for the world map art (Tools/world output and Poly Haven CC0 ground textures).</summary>
    public class WorldImportRules : AssetPostprocessor
    {
        const string ArtRoot = "Assets/World/Art/";
        /// <summary>The pictures of the Observation Tower's exhibit (Tools/world/make_exhibit.py).</summary>
        public const string ExhibitRoot = "Assets/World/Art/Exhibit/";

        void OnPreprocessTexture()
        {
            if (assetPath.StartsWith("Assets/World/Resources/Cinema/"))
            {
                // B1715: a film's paper puppets. No smaller copies, so low-memory steps can't blur it; it is loaded only
                // while you are at that screen.
                var sheet = (TextureImporter)assetImporter;
                sheet.mipmapEnabled = false;
                sheet.alphaIsTransparency = true;
                sheet.wrapMode = TextureWrapMode.Clamp;
                sheet.maxTextureSize = 2048;
                sheet.textureCompression = TextureImporterCompression.CompressedHQ;
                return;
            }
            if (assetPath.StartsWith("Assets/World/Resources/Ground/"))
            {
                // B1984: the grain of the land far off: numbers, not colors, in all four channels.
                var grain = (TextureImporter)assetImporter;
                grain.sRGBTexture = false;
                grain.alphaSource = TextureImporterAlphaSource.FromInput;
                grain.alphaIsTransparency = false;
                grain.mipmapEnabled = true;
                grain.wrapMode = TextureWrapMode.Repeat;
                grain.anisoLevel = 4;
                grain.maxTextureSize = 512;
                return;
            }
            if (assetPath.StartsWith(ExhibitRoot))
            {
                // B1717: the exhibit's panels carry small words, so they keep their full size on every device. Only the
                // exhibit's prefab uses them, and it is in memory only while you are on that floor.
                var panel = (TextureImporter)assetImporter;
                panel.npotScale = TextureImporterNPOTScale.None;
                panel.mipmapEnabled = true;
                panel.ignoreMipmapLimit = true;
                panel.anisoLevel = 6;
                panel.wrapMode = TextureWrapMode.Clamp;
                panel.maxTextureSize = 2048;
                panel.textureCompression = TextureImporterCompression.Compressed;
                return;
            }
            if (!assetPath.StartsWith(ArtRoot)) return;
            var ti = (TextureImporter)assetImporter;
            string file = System.IO.Path.GetFileNameWithoutExtension(assetPath);
            ti.mipmapEnabled = true;
            ti.maxTextureSize = 2048;
            ti.anisoLevel = 4;
            if (file.EndsWith("_nor"))
            {
                ti.textureType = TextureImporterType.NormalMap;
            }
            else if (file.EndsWith("_depth"))
            {
                // Sea depth over the world, read by the water shader in world space: linear, exact, clamped.
                ti.sRGBTexture = false;
                ti.wrapMode = TextureWrapMode.Clamp;
                ti.textureCompression = TextureImporterCompression.Uncompressed;
                ti.mipmapEnabled = false;
                ti.maxTextureSize = 1024;
            }
            else if (file.EndsWith("_ripple"))
            {
                // Raw tangent-space ripple normals; the water shader unpacks them itself.
                ti.sRGBTexture = false;
                ti.wrapMode = TextureWrapMode.Repeat;
            }
            if (file.EndsWith("_mask") || (assetPath.Contains("/Textures/Vehicles/") && file.EndsWith("_ms")))      // and the cars' (B2170)
            {
                // Packed metal (R) and smoothness (A) for URP Lit, e.g. the shop goods atlas (B511): linear data.
                ti.sRGBTexture = false;
                ti.alphaSource = TextureImporterAlphaSource.FromInput;
            }
            if (file == "street_wear" || file == "track_wear")
            {
                // Wheel tracks on the dirt streets (B2099): a multiplier, not a color, read at a slant from the saddle.
                ti.sRGBTexture = false;
                ti.alphaSource = TextureImporterAlphaSource.None;
                ti.anisoLevel = 9;
                ti.textureCompression = TextureImporterCompression.CompressedHQ;
            }
            if (assetPath.Contains("/Textures/Vehicles/"))
                ti.maxTextureSize = 512;          // parked cars' repainted bodies (B521): small on screen, ten paints
            if (file == "town_sign_diff")
            {
                // Lettering read at a slant from the road: sharper filtering and the better compressor (B291).
                ti.anisoLevel = 9;
                ti.textureCompression = TextureImporterCompression.CompressedHQ;
                ti.maxTextureSize = 8192;         // 4 x 50 name cells, 2048 x 5120 (B674 city landmarks, then 183 names)
            }
            if (IsSignText(file))
            {
                // B1453 (user, Android photo: road signpost words a blur even up close): the low-memory steps raise
                // the global texture limit to 3 or 4 (an eighth or a sixteenth of the size) and streaming may keep
                // only small copies loaded, which wiped out the letters. Baked sign lettering keeps its full size on
                // every device, iOS and Android alike; MemoryTextureRules leaves these out of streaming.
                ti.ignoreMipmapLimit = true;
                ti.streamingMipmaps = false;
                ti.anisoLevel = 9;
                ti.mipMapBias = -0.5f;                          // a touch sharper at a slant, before the next mip
                ti.textureCompression = TextureImporterCompression.CompressedHQ;
            }
            if (file.EndsWith("_atlas"))
            {
                ti.wrapMode = TextureWrapMode.Clamp;
                ti.alphaSource = TextureImporterAlphaSource.FromInput;
                ti.alphaIsTransparency = true;
                ti.mipMapsPreserveCoverage = true;
                ti.alphaTestReferenceValue = 0.4f;
                ti.anisoLevel = 2;
            }
        }

        /// <summary>Textures that carry baked sign lettering (B1453): shop and landmark name boards, road signs.</summary>
        public static readonly string[] SignTextures =
        {
            ArtRoot + "Textures/Town/town_sign_diff.png",
            ArtRoot + "Textures/Town/town_roadsign_diff.png",
        };

        public static bool IsSignText(string file) => file == "town_sign_diff" || file == "town_roadsign_diff";

        /// <summary>Build check (B1453): every sign texture is imported at full size on every device (no global
        /// texture limit, no streaming), so its words stay crisp. Returns what is wrong, or an empty list.</summary>
        public static System.Collections.Generic.List<string> SignTextureFailures()
        {
            var bad = new System.Collections.Generic.List<string>();
            foreach (var path in SignTextures)
            {
                var ti = AssetImporter.GetAtPath(path) as TextureImporter;
                if (ti == null) { bad.Add(path + ": missing"); continue; }
                if (!ti.ignoreMipmapLimit) bad.Add(path + ": shrinks with the low-memory texture limit");
                if (ti.streamingMipmaps) bad.Add(path + ": streamed (may load only a small copy)");
                foreach (var platform in new[] { "iPhone", "Android", "Standalone" })
                {
                    var ps = ti.GetPlatformTextureSettings(platform);
                    if (ps.overridden && ps.maxTextureSize < ti.maxTextureSize)
                        bad.Add(path + ": " + platform + " override caps it at " + ps.maxTextureSize);
                }
            }
            return bad;
        }

        void OnPreprocessModel()
        {
            if (!assetPath.StartsWith(ArtRoot)) return;
            var mi = (ModelImporter)assetImporter;
            mi.importCameras = false;
            mi.importLights = false;
            mi.importBlendShapes = false;
            // Sign meshes are copied with new UVs per sign, so town models stay readable; shops are not (their goods,
            // B511, would keep a second, CPU copy of every mesh in memory on the device).
            mi.isReadable = assetPath.Contains("/Models/Town/") && !System.IO.Path.GetFileName(assetPath).StartsWith("Shop_")
                && !assetPath.EndsWith("/CinemaCrowd.fbx") && !assetPath.EndsWith("/SaleCrowd.fbx") && !assetPath.EndsWith("/StandCrowd.fbx");                      // nor the cinema's audience (B1806)
            if (assetPath.EndsWith("/FieldGrain.fbx") || assetPath.EndsWith("/WoodFern.fbx") || assetPath.EndsWith("/GroundStones.fbx")) mi.isReadable = true;          // the terrain plants it as it does the grass (B1984)
            if (System.IO.Path.GetFileName(assetPath).StartsWith("Imp_")) mi.isReadable = true;          // World.WorldFarTrees copies these two or three cards for far woods on small devices
            mi.materialImportMode = ModelImporterMaterialImportMode.ImportViaMaterialDescription;
            mi.materialLocation = ModelImporterMaterialLocation.InPrefab;
            mi.animationType = ModelImporterAnimationType.None;
            mi.importAnimation = false;
            // The bison (B1117) and the zoo's zebra (B1545) are skinned with a grazing loop, played by World.WorldGraze as a Legacy clip.
            string file = System.IO.Path.GetFileName(assetPath);
            if (file == "Bison.fbx" || file == "Zebra.fbx")
            {
                mi.animationType = ModelImporterAnimationType.Legacy;
                mi.importAnimation = true;
                mi.animationWrapMode = WrapMode.PingPong;
            }
        }
    }
}
