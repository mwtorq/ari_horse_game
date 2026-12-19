using System.Collections.Generic;
using UnityEngine;

namespace GameSound
{
    /// <summary>Volume groups the settings screen can drive later.</summary>
    public enum Bus { Hooves, Horse, Footsteps, Actions, Ambient, Ui }

    /// <summary>Plays one-shot sounds in 3D from a small pool of audio sources, and keeps per-group volume.</summary>
    public static class SoundOut
    {
        public static float Master = 1f;
        static readonly float[] busVolume = { 1f, 1f, 0.9f, 1f, 0.8f, 1f };
        static readonly List<AudioSource> pool = new List<AudioSource>();
        static Transform root;
        const int PoolSize = 28;

        public static float BusVolume(Bus b) => busVolume[(int)b] * Master;
        public static void SetBusVolume(Bus b, float v) => busVolume[(int)b] = Mathf.Clamp01(v);

        internal static void Init(Transform parent)
        {
            root = parent;
            pool.Clear();
            for (int i = 0; i < PoolSize; i++)
            {
                var go = new GameObject("OneShot" + i);
                go.transform.SetParent(parent, false);
                var src = go.AddComponent<AudioSource>();
                Setup3D(src, 1.5f, 45f);
                src.playOnAwake = false;
                pool.Add(src);
            }
        }

        /// <summary>Realistic distance falloff for world sounds: full volume inside minDistance, gone by maxDistance.</summary>
        public static void Setup3D(AudioSource src, float minDistance, float maxDistance)
        {
            src.spatialBlend = 1f;
            src.rolloffMode = AudioRolloffMode.Logarithmic;
            src.minDistance = minDistance;
            src.maxDistance = maxDistance;
            src.dopplerLevel = 0f;
            src.spread = 30f;
        }

        /// <summary>
        /// Play a clip at a world position. pitchJitter and volumeJitter add the small natural variation that keeps
        /// repeated hoof beats from sounding machine-made.
        /// </summary>
        public static AudioSource Play(AudioClip clip, Vector3 position, Bus bus, float volume = 1f,
            float pitchJitter = 0.05f, float volumeJitter = 0.12f, float minDistance = 1.5f, float maxDistance = 45f,
            float pitch = 1f, float delay = 0f)
        {
            if (clip == null || root == null) return null;
            var src = Take();
            src.transform.position = position;
            src.clip = clip;
            src.spatialBlend = 1f;
            src.minDistance = minDistance;
            src.maxDistance = maxDistance;
            src.pitch = pitch * (1f + Random.Range(-pitchJitter, pitchJitter));
            src.volume = Mathf.Clamp01(volume * BusVolume(bus) * (1f + Random.Range(-volumeJitter, volumeJitter)));
            if (delay > 0f) src.PlayDelayed(delay); else src.Play();
            return src;
        }

        public static AudioSource Play(string key, Vector3 position, Bus bus, float volume = 1f)
            => Play(SoundBank.PickFirst(key), position, bus, volume);

        /// <summary>A non-positional sound, for menus and the like.</summary>
        public static void Play2D(AudioClip clip, float volume = 1f)
        {
            if (clip == null || root == null) return;
            var src = Take();
            src.clip = clip;
            src.spatialBlend = 0f;
            src.pitch = 1f;
            src.volume = Mathf.Clamp01(volume * BusVolume(Bus.Ui));
            src.Play();
        }

        static int next;
        static AudioSource Take()
        {
            // First free source, else steal the oldest one.
            for (int i = 0; i < pool.Count; i++)
            {
                var s = pool[(next + i) % pool.Count];
                if (s != null && !s.isPlaying) { next = (next + i + 1) % pool.Count; return s; }
            }
            var steal = pool[next];
            next = (next + 1) % pool.Count;
            steal.Stop();
            return steal;
        }
    }

    /// <summary>A looping sound on an object that fades toward a target volume (breathing, chewing, ambience beds).</summary>
    public class LoopVoice
    {
        public readonly AudioSource Source;
        readonly Bus bus;
        float level;
        public float Target;
        public float FadeIn = 1.5f, FadeOut = 0.8f;
        string key;

        public LoopVoice(GameObject host, Bus bus, bool spatial, float minDistance = 1f, float maxDistance = 20f)
        {
            this.bus = bus;
            Source = host.AddComponent<AudioSource>();
            Source.playOnAwake = false;
            Source.loop = true;
            Source.volume = 0f;
            if (spatial) SoundOut.Setup3D(Source, minDistance, maxDistance);
            else Source.spatialBlend = 0f;
        }

        /// <summary>Choose the sound by key (first key with clips wins). Keeps playing if it is the same set.</summary>
        public void SetSound(params string[] keys)
        {
            string joined = string.Join("|", keys);
            if (joined == key) return;
            key = joined;
            var clip = SoundBank.PickFirst(keys);
            if (clip == Source.clip) return;
            Source.clip = clip;
            if (clip != null)
            {
                Source.time = Random.Range(0f, clip.length * 0.9f);   // so two horses never breathe in unison
                if (level > 0f) Source.Play();
            }
        }

        public bool HasSound => Source.clip != null;

        public void Tick(float dt, float pitch = 1f)
        {
            float rate = Target > level ? 1f / Mathf.Max(0.01f, FadeIn) : 1f / Mathf.Max(0.01f, FadeOut);
            level = Mathf.MoveTowards(level, Target, rate * dt);
            Source.volume = level * SoundOut.BusVolume(bus);
            Source.pitch = pitch;
            if (Source.clip == null) return;
            if (level > 0.001f && !Source.isPlaying) Source.Play();
            else if (level <= 0.001f && Source.isPlaying) Source.Stop();
        }
    }
}
