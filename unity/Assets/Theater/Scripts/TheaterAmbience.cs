using UnityEngine;

namespace Theater
{
    /// <summary>
    /// The house's own sound at the Grand Theater, heard only in the hall:
    /// a low murmur of the seated audience before curtain and between acts (louder the fuller the house, silent
    /// to empty seats, so never at a rehearsal), hushed softly as an act starts; and the orchestra tuning up (the
    /// oboe's A, then the strings) once a show, about a game minute before curtain.
    /// GrandTheater tells it the state a few times a second (<see cref="Set"/>); it fades the sounds each frame.
    /// Clips: Resources/Theater/house_murmur (a seamless loop) and orchestra_tuning (both CC0, see THIRD_PARTY_NOTICES).
    /// </summary>
    public class TheaterAmbience : MonoBehaviour
    {
        public const float MurmurQuiet = 0.15f, MurmurFull = 0.25f;        // a quarter house .. a full house
        public const float TuningVolume = 0.4f;
        public const float TuneLeadMinutes = 1.5f;                          // the tuning starts within this many game minutes of curtain
        const float HushSeconds = 2.5f, LeaveSeconds = 0.8f, SwellSeconds = 3f;

        AudioSource murmur, tuning;
        AudioClip murmurClip, tuningClip;
        bool loaded, inside, actOn;
        float share, vol, rate = 1f;
        static int tunedFor = -1;                                           // the show (day * 2 + show) the orchestra last tuned for

        public static TheaterAmbience For(TheaterStage stage)
        {
            var a = stage.GetComponent<TheaterAmbience>();
            return a != null ? a : stage.gameObject.AddComponent<TheaterAmbience>();
        }

        /// <summary>The hall's state: whether the player is in it, the share of the house seated (0 when the seats
        /// are empty), whether an act is on, the game minutes to the next curtain (negative when no show is
        /// coming) and that show's key (day * 2 + show), so the orchestra tunes once for it.</summary>
        public void Set(bool playerInside, float seatedShare, bool act, float minutesToCurtain, int showKey)
        {
            if (!loaded)
            {
                loaded = true;
                murmurClip = Resources.Load<AudioClip>("Theater/house_murmur");
                tuningClip = Resources.Load<AudioClip>("Theater/orchestra_tuning");
            }
            if (act && !actOn) rate = MurmurFull / HushSeconds;             // the house hushes as the act starts
            else if (!playerInside) rate = MurmurFull / LeaveSeconds;
            else rate = MurmurFull / SwellSeconds;
            inside = playerInside;
            share = seatedShare;
            actOn = act;

            if (inside && !act && share > 0f && tuningClip != null && showKey != tunedFor
                && minutesToCurtain > 0f && minutesToCurtain <= TuneLeadMinutes)
            {
                tunedFor = showKey;
                var s = Source(ref tuning, false);
                s.clip = tuningClip;
                s.volume = TuningVolume;
                s.Play();
            }
        }

        AudioSource Source(ref AudioSource s, bool loop)
        {
            if (s == null)
            {
                s = gameObject.AddComponent<AudioSource>();
                s.playOnAwake = false;
                s.spatialBlend = 0f;                                        // the whole hall, wherever you sit
                s.priority = 160;
            }
            s.loop = loop;
            return s;
        }

        void Update()
        {
            float dt = Time.unscaledDeltaTime;
            bool tuningOn = tuning != null && tuning.isPlaying;
            if (tuningOn && (!inside || actOn))
            {
                tuning.volume = Mathf.MoveTowards(tuning.volume, 0f, TuningVolume / LeaveSeconds * dt);
                if (tuning.volume <= 0f) tuning.Stop();
            }

            float target = inside && !actOn && share > 0f ? Mathf.Lerp(MurmurQuiet, MurmurFull, share) : 0f;
            if (tuningOn) target *= 0.7f;                                   // the chatter dips under the tuning
            if (murmurClip == null || (target <= 0f && vol <= 0f && (murmur == null || !murmur.isPlaying))) return;
            vol = Mathf.MoveTowards(vol, target, rate * dt);
            var m = Source(ref murmur, true);
            if (m.clip != murmurClip) m.clip = murmurClip;
            m.volume = vol;
            if (vol > 0f && !m.isPlaying)
            {
                m.time = Random.Range(0f, murmurClip.length * 0.9f);        // not the same breath each time
                m.Play();
            }
            else if (vol <= 0f && m.isPlaying) m.Stop();
        }
    }
}
