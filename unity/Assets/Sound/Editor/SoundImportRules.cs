#if UNITY_EDITOR
using UnityEditor;
using UnityEngine;

namespace GameSound.EditorTools
{
    /// <summary>
    /// Import settings for everything under Assets/Sound/Resources/Sound: mono, Vorbis. Short one-shots are
    /// decompressed on load so a hoof beat plays without delay; long ambience beds stream from disk to save memory.
    /// </summary>
    public class SoundImportRules : AssetPostprocessor
    {
        void OnPreprocessAudio()
        {
            if (!assetPath.Replace('\\', '/').Contains("/Sound/Resources/Sound/")) return;
            var importer = (AudioImporter)assetImporter;
            importer.forceToMono = true;
            bool ambient = assetPath.Contains("/Resources/Sound/Ambient/");
            var s = importer.defaultSampleSettings;
            s.compressionFormat = AudioCompressionFormat.Vorbis;
            s.quality = ambient ? 0.5f : 0.7f;
            s.loadType = ambient ? AudioClipLoadType.Streaming : AudioClipLoadType.DecompressOnLoad;
            s.sampleRateSetting = AudioSampleRateSetting.PreserveSampleRate;
            importer.defaultSampleSettings = s;
            importer.loadInBackground = ambient;
        }
    }
}
#endif
