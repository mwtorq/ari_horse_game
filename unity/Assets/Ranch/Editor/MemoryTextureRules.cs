using UnityEditor;

namespace Ranch.EditorTools
{
    /// <summary>
    /// Texture streaming (B807): every texture with smaller copies (mipmaps) may be streamed, so the game loads full
    /// detail only for what is close to the camera and smaller copies for the rest, inside a memory budget that
    /// RanchBootstrap.FitTextures sets per device. Runs after every other folder's import rules, and only adds the
    /// flag: sizes, compression and the rest stay as those rules set them. Terrain ground layers ignore the flag.
    /// </summary>
    public class MemoryTextureRules : AssetPostprocessor
    {
        public override uint GetVersion() => 3;
        public override int GetPostprocessOrder() => 1000;

        void OnPreprocessTexture()
        {
            if (!assetPath.StartsWith("Assets/")) return;
            var ti = (TextureImporter)assetImporter;
            bool kind = ti.textureType == TextureImporterType.Default || ti.textureType == TextureImporterType.NormalMap;
            bool sign = World.EditorTools.WorldImportRules.IsSignText(System.IO.Path.GetFileNameWithoutExtension(assetPath));
            bool want = kind && ti.mipmapEnabled && !assetPath.Contains("/Fonts/") && !sign && !assetPath.StartsWith(World.EditorTools.WorldImportRules.ExhibitRoot)   // B1453, B1717: words stay full size
                && !Opening.EditorTools.OpeningImportRules.KeepsDetail(assetPath)                                // B1694: so do the opening's pictures
                && !Economy.EditorTools.ShopPictures.Is(assetPath);                                              // B1727: and the shops' pictures
            if (ti.streamingMipmaps != want) ti.streamingMipmaps = want;
        }
    }
}
