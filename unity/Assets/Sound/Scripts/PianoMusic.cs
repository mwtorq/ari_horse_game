using UnityEngine;

namespace GameSound
{
    /// <summary>
    /// Piano music while you sit at a piano (user, Dec 31, 2026: "You can sit at piano and play proper piano music"; B2026).
    /// Real recordings, both CC0 from Freesound (THIRD_PARTY_NOTICES.md): Beethoven's Für Elise and a part of Debussy's
    /// first Arabesque, in Resources/Sound/Piano. They play in turn from the piano itself, heard around the stage, and stop
    /// when you stand up.
    /// </summary>
    public class PianoMusic : MonoBehaviour
    {
        static PianoMusic one;
        AudioClip[] clips;
        AudioSource src;
        int next;
        bool on;

        /// <summary>Starts the music at the piano in front of the bench you sit on.</summary>
        public static void Play(Vector3 at)
        {
            if (one == null) one = new GameObject("Piano music").AddComponent<PianoMusic>();
            one.Begin(at);
        }

        /// <summary>Stops it, fading out over a moment.</summary>
        public static void Stop() { if (one != null) one.on = false; }

        void Begin(Vector3 at)
        {
            if (clips == null) clips = Resources.LoadAll<AudioClip>("Sound/Piano");
            if (clips == null || clips.Length == 0) return;
            if (src == null)
            {
                src = gameObject.AddComponent<AudioSource>();
                src.spatialBlend = 1f;
                src.rolloffMode = AudioRolloffMode.Linear;
                src.minDistance = 4f;
                src.maxDistance = 45f;
                src.playOnAwake = false;
                src.loop = false;
            }
            transform.position = at;
            on = true;
            if (!src.isPlaying) PlayNext();
        }

        void PlayNext()
        {
            src.clip = clips[next % clips.Length];
            next++;
            src.time = 0f;
            src.Play();
        }

        void Update()
        {
            if (src == null) return;
            float want = on ? SoundOut.BusVolume(Bus.Ambient) : 0f;
            src.volume = Mathf.MoveTowards(src.volume, want, Time.unscaledDeltaTime * (on ? 2f : 1.2f));
            if (!on && src.volume <= 0.001f && src.isPlaying) src.Stop();
            if (on && !src.isPlaying) PlayNext();
        }
    }
}
