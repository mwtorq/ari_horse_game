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
        public override uint GetVersion() => 5;

        void OnPreprocessAudio()
        {
            var importer = (AudioImporter)assetImporter;
            if (!assetPath.Replace('\\', '/').Contains("/Sound/Resources/Sound/"))
            {
                // B804: music and long sounds kept in other folders (the theater's music and applause, the cinema's
                // film music) were unpacked whole when loaded, about 10 MB for each minute. They stay packed and
                // are unpacked as they play. Short sounds there are left as they were.
                long size = 0;
                try { size = new System.IO.FileInfo(assetPath).Length; } catch (System.Exception) { }
                if (!assetPath.StartsWith("Assets/") || size < 100 * 1024) return;
                var held = importer.defaultSampleSettings;
                held.compressionFormat = AudioCompressionFormat.Vorbis;
                held.loadType = AudioClipLoadType.CompressedInMemory;
                importer.defaultSampleSettings = held;
                return;
            }
            bool ambient = assetPath.Contains("/Resources/Sound/Ambient/");
            bool oneShot = assetPath.EndsWith(".wav", System.StringComparison.OrdinalIgnoreCase);
            // Ambient spot calls (birds, crows) are short mono one-shots; only beds and loops stay stereo and streamed.
            bool bed = ambient && !oneShot;
            importer.forceToMono = !bed;
            var s = importer.defaultSampleSettings;
            if (oneShot)
            {
                // Short clicks and steps stay raw PCM. Longer one-shots (bird calls, horns, shimmers: 100 KB or more
                // as wav) are ADPCM, kept compressed: still instant, but about a quarter of the memory (B805).
                long bytes = 0;
                try { bytes = new System.IO.FileInfo(assetPath).Length; } catch (System.Exception) { }
                bool longer = bytes >= 100 * 1024;
                s.compressionFormat = longer ? AudioCompressionFormat.ADPCM : AudioCompressionFormat.PCM;
                s.loadType = longer ? AudioClipLoadType.CompressedInMemory : AudioClipLoadType.DecompressOnLoad;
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
