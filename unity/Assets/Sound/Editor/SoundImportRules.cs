#if UNITY_EDITOR
using UnityEditor;
using UnityEngine;

namespace GameSound.EditorTools
{
    /// <summary>
    /// Import settings for everything under Assets/Sound/Resources/Sound. One-shots (hooves, steps, voice) stay
    /// uncompressed PCM, mono, so they play instantly with no codec grain. Loops on the horse (chewing) are
    /// high-quality Vorbis in memory. Ambience beds keep their stereo and stream as high-quality Vorbis.
    /// </summary>
    public class SoundImportRules : AssetPostprocessor
    {
        // Bump when the rules change so cached imports (the CI Library cache) are redone.
        public override uint GetVersion() => 3;

        void OnPreprocessAudio()
        {
            if (!assetPath.Replace('\\', '/').Contains("/Sound/Resources/Sound/")) return;
            var importer = (AudioImporter)assetImporter;
            bool ambient = assetPath.Contains("/Resources/Sound/Ambient/");
            bool oneShot = assetPath.EndsWith(".wav", System.StringComparison.OrdinalIgnoreCase);
            // Ambient spot calls (birds, crows) are short mono one-shots; only beds and loops stay stereo and streamed.
            bool bed = ambient && !oneShot;
            importer.forceToMono = !bed;
            var s = importer.defaultSampleSettings;
            if (oneShot)
            {
                s.compressionFormat = AudioCompressionFormat.PCM;
                s.loadType = AudioClipLoadType.DecompressOnLoad;
            }
            else
            {
                s.compressionFormat = AudioCompressionFormat.Vorbis;
                s.quality = 0.85f;
                s.loadType = bed ? AudioClipLoadType.Streaming : AudioClipLoadType.CompressedInMemory;
            }
            s.sampleRateSetting = AudioSampleRateSetting.PreserveSampleRate;
            importer.defaultSampleSettings = s;
            importer.loadInBackground = bed;
        }
    }
}
#endif
