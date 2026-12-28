using System;
using System.Runtime.InteropServices;
using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// Keeps the game audible and says why when it isn't (B1405, user Dec 25: "sound not working on ipad?").
    /// On iOS it asks for the "playback" sound session, so a device set to silent still plays the game; iOS can put
    /// the session back after the app has been away, so it asks again on every return. Android has no such session
    /// and plays as before; the report line works on both. Report() is the Memory page's sound line.
    /// </summary>
    public class RanchAudio : MonoBehaviour
    {
#if UNITY_IOS && !UNITY_EDITOR
        [DllImport("__Internal")] static extern int AHC_AudioPlayback();
        [DllImport("__Internal")] static extern string AHC_AudioRoute();
#endif
#if UNITY_IOS && !UNITY_EDITOR
        static bool sessionOk;
        static int asks;
#endif

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            if (FindAnyObjectByType<RanchAudio>() != null) return;
            var go = new GameObject("Audio session") { hideFlags = HideFlags.HideInHierarchy };
            DontDestroyOnLoad(go);
            go.AddComponent<RanchAudio>();
            Ask();
        }

        /// <summary>Whether the game plays while the device is set to silent. Off: the iPad's own mute quiets the
        /// game, as in most iPad games (B1405 was the iPad's own mute). Unity's default ambient session does that.</summary>
        public static readonly bool PlayOnSilent = false;

        static void Ask()
        {
#if UNITY_IOS && !UNITY_EDITOR
            if (!PlayOnSilent) { sessionOk = true; return; }
            try { sessionOk = AHC_AudioPlayback() == 1; asks++; }
            catch (Exception e) { Debug.LogWarning("[Sound] audio session not set: " + e.Message); }
            Debug.Log($"[Sound] playback session {(sessionOk ? "on" : "refused")}");
#endif
        }

        void OnApplicationPause(bool paused)
        {
            if (!paused) Invoke(nameof(AskAgain), 0.2f);   // after Unity has set up its own sound again
        }

        void OnApplicationFocus(bool focus)
        {
            if (focus) Invoke(nameof(AskAgain), 0.2f);
        }

        void AskAgain() => Ask();

        /// <summary>Where sound goes and what is playing, for the Memory page.</summary>
        public static string Report()
        {
            string s = "";
#if UNITY_IOS && !UNITY_EDITOR
            try { s = (sessionOk ? "" : "session refused, ") + AHC_AudioRoute() + ", "; } catch (Exception) { s = "session unreadable, "; }
#endif
            int listeners = 0, playing = 0, sources = 0;
            var names = new System.Collections.Generic.List<string>();       // B1470: what is playing now, by clip
            try
            {
                foreach (var l in FindObjectsByType<AudioListener>(FindObjectsSortMode.None)) if (l.isActiveAndEnabled) listeners++;
                foreach (var a in FindObjectsByType<AudioSource>(FindObjectsSortMode.None))
                {
                    sources++;
                    if (!a.isPlaying) continue;
                    playing++;
                    if (a.clip != null && names.Count < 8 && !names.Contains(a.clip.name)) names.Add(a.clip.name);
                }
            }
            catch (Exception) { }
            s += $"{listeners} listener{(listeners == 1 ? "" : "s")}, {playing} of {sources} sources playing, {AudioSettings.outputSampleRate} Hz {AudioSettings.speakerMode}";
            if (AudioListener.pause) s += ", paused";
            if (AudioListener.volume < 0.99f) s += $", game volume {Mathf.RoundToInt(AudioListener.volume * 100f)}%";
            if (names.Count > 0) s += "; now: " + string.Join(", ", names);
            return s;
        }
    }
}
