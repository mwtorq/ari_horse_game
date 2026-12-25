using System;
using System.Collections.Generic;
using System.Reflection;
using UnityEngine;

namespace GameSound
{
    /// <summary>
    /// A horse blowing hard after work (B1003). At the canter and gallop it breathes once a stride, on the leading
    /// foreleg, as real horses do. When it slows to a walk or stops, it keeps breathing hard in time with its belly
    /// and nostrils (RanchHorseFace's breath), and the breaths fade and slow as the horse cools over about half a
    /// minute. While cooling, and now and then at a relaxed walk, it gives a fluttering blow through the nose.
    /// Only the ridden horse and horses within 15 m of the listener are heard; sounds come from the horse's nose,
    /// from four audio sources made the first time the horse is close, so nothing is allocated while it plays.
    /// Reads the face by type and member name, like the rest of the sound code.
    /// Second pass (user, Dec 25, 2026, B1428: "horse breathing noises are strange - unnatural", "while riding", "and after
    /// riding"): new, darker recordings of real breaths and fluttering blows; four sources so a breath rings out instead
    /// of being cut off by the next; quiet breaths at light work and none at rest; the cool-down fades out sooner; each
    /// breath a little different in pitch, level and timing.
    /// </summary>
    public class HorseBlowing : MonoBehaviour
    {
        const string FaceType = "RanchHorseFace";
        const float Range = 15f, FadeFrom = 10f;
        const float InhaleStart = Mathf.PI * 1.5f;     // the face's breath phase where the belly starts to fill
        static readonly string[] BreathKey = { "Horse/Blowing/breath" };
        static readonly string[] SnortKeys = { "Horse/Blowing/snort", "Horse/Voice/blow" };
        static readonly List<MonoBehaviour> scratch = new List<MonoBehaviour>();

        public float volume = 1f;

        HorseLink link;
        HoofSounds hooves;
        HorseVoice voice;
        MonoBehaviour face;
        Func<Vector2> breathState;
        float nextFaceLook, nextSample, nextSnort, lastPhase, ownPhase, nextStrideBreath, fastUntil;
        float effort;
        int gait;
        bool ridden, near, blewOnPullUp = true;
        Transform nose;
        Vector3 noseOffset = new Vector3(0f, 1.5f, 1.1f);
        AudioSource[] voices;
        int nextVoice;

        public void Init(HorseLink horseLink, HoofSounds hoofSounds, HorseVoice horseVoice)
        {
            link = horseLink;
            hooves = hoofSounds;
            voice = horseVoice;
        }

        void Start()
        {
            if (link == null) { enabled = false; return; }
            if (hooves != null) hooves.Footfall += OnFootfall;
            nextSnort = Time.time + UnityEngine.Random.Range(10f, 40f);
        }

        void OnDestroy() { if (hooves != null) hooves.Footfall -= OnFootfall; }

        void Update()
        {
            if (link.Horse == null) return;
            float now = Time.time;

            // Riding, gait and distance are sampled four times a second (reading them by reflection boxes a value).
            if (now >= nextSample)
            {
                nextSample = now + 0.25f;
                ridden = link.Ridden.Bool();
                gait = link.GaitIndex;
                if (gait >= 3) { fastUntil = now + 5f; blewOnPullUp = false; }
                var cam = Camera.main;
                near = ridden || (cam != null && (cam.transform.position - transform.position).sqrMagnitude < Range * Range);
                if (near && face == null && now >= nextFaceLook) FindFace(now);
                // Pulling up from a canter or gallop after real work: one long blow out through the nose.
                if (gait <= 1 && !blewOnPullUp && now < fastUntil)
                {
                    blewOnPullUp = true;
                    if (near && effort > 0.35f) { Snort(0.95f, 0.15f); nextSnort = now + UnityEngine.Random.Range(6f, 12f); }
                }
            }
            if (!near) return;

            float phase = ReadBreath(Time.deltaTime);

            // Below the canter the breaths follow the belly: one per breath cycle, at the start of the in-breath.
            // At the canter and gallop the stride sets the breath instead (OnFootfall).
            bool crossed = phase >= lastPhase ? lastPhase < InhaleStart && phase >= InhaleStart
                                              : lastPhase < InhaleStart || phase >= InhaleStart;
            lastPhase = phase;
                // Once the horse has cooled most of the way its breathing is too quiet to hear.
            if (crossed && gait <= 2 && effort > 0.15f) Breath(1f);

            // Cooling down: a fluttering blow every 6 to 18 s. Relaxed at a walk: one now and then.
            if (now >= nextSnort)
            {
                bool cooling = effort > 0.2f && gait <= 2;
                nextSnort = now + (cooling ? UnityEngine.Random.Range(6f, 18f) : UnityEngine.Random.Range(35f, 90f));
                if (cooling) Snort(Mathf.Lerp(0.6f, 0.9f, effort), 0f);
                else if (gait == 1) Snort(0.55f, 0f);
            }
        }

        /// <summary>The breath phase in radians, and the work level into effort, from the face when it has one.</summary>
        float ReadBreath(float dt)
        {
            if (breathState != null && face != null)
            {
                var s = breathState();
                effort = s.x;
                return s.y;
            }
            // No face on this horse: the same curve from the voice's exertion, with a phase of our own.
            effort = voice != null ? Mathf.Clamp01((voice.Exertion - 0.12f) / 0.88f) : 0f;
            ownPhase += dt * Mathf.Lerp(12f, 80f, effort) / 60f * Mathf.PI * 2f;
            if (ownPhase > Mathf.PI * 2f) ownPhase -= Mathf.PI * 2f;
            return ownPhase;
        }

        void FindFace(float now)
        {
            nextFaceLook = now + 2f;
            GetComponents(scratch);
            foreach (var mb in scratch)
            {
                if (mb == null || mb.GetType().Name != FaceType) continue;
                var getter = mb.GetType().GetProperty("BreathState", BindingFlags.Instance | BindingFlags.Public)?.GetGetMethod();
                if (getter == null || getter.ReturnType != typeof(Vector2)) break;
                breathState = (Func<Vector2>)Delegate.CreateDelegate(typeof(Func<Vector2>), mb, getter, false);
                if (breathState != null) face = mb;
                break;
            }
            scratch.Clear();
        }

        void OnFootfall(int hoof, Surface s, int footGait)
        {
            if (!near || footGait < 3 || hoof != HoofSounds.RightFore) return;
            // One breath a stride; the timer stops a jump landing or a doubled beat from adding a second one.
            if (Time.time < nextStrideBreath) return;
            nextStrideBreath = Time.time + 0.3f;
            // A real horse's stride breath is short: a light huff at the canter, a deep one at the gallop. It also
            // skips one now and then when the horse swallows or settles.
            if (footGait == 3 && UnityEngine.Random.value < 0.12f) return;
            Breath(footGait >= 4 ? 0.9f : 0.6f);
        }

        /// <summary>One breath, louder and a touch quicker the harder the horse is working.</summary>
        void Breath(float v)
        {
            // Soft at light work and loud only when blowing hard; the level curve is squared so it falls off quickly
            // as the horse cools.
            float e = Mathf.Clamp01(effort / 0.8f);
            float level = Mathf.Lerp(0.08f, 1f, e * e);
            if (gait >= 3) level = Mathf.Max(level, 0.4f);
            Play(SoundBank.PickFirst(BreathKey), volume * 0.7f * v * level, Mathf.Lerp(0.94f, 1.02f, effort), UnityEngine.Random.Range(0f, 0.04f));
        }

        void Snort(float v, float delay)
        {
            var key = SnortKeys[UnityEngine.Random.value < 0.7f ? 0 : 1];
            Play(SoundBank.PickFirst(key, SnortKeys[0]), volume * v, 1f, delay);
        }

        void Play(AudioClip clip, float v, float pitch, float delay)
        {
            if (clip == null) return;
            if (voices == null) MakeVoices();
            var cam = Camera.main;
            float fade = 1f;
            if (!ridden && cam != null)
                fade = 1f - Mathf.InverseLerp(FadeFrom, Range, Vector3.Distance(cam.transform.position, voices[0].transform.position));
            if (fade <= 0f) return;
            // Four sources take turns: a free one if there is one, so a breath rings out under the next one.
            AudioSource src = null;
            for (int i = 0; i < voices.Length && src == null; i++)
            {
                var v2 = voices[(nextVoice + i) % voices.Length];
                if (!v2.isPlaying) { src = v2; nextVoice = (nextVoice + i + 1) % voices.Length; }
            }
            if (src == null) { src = voices[nextVoice]; nextVoice = (nextVoice + 1) % voices.Length; }
            src.Stop();
            src.clip = clip;
            src.pitch = pitch * (1f + UnityEngine.Random.Range(-0.06f, 0.06f));
            src.volume = Mathf.Clamp01(v * fade * SoundOut.BusVolume(Bus.Horse) * (1f + UnityEngine.Random.Range(-0.15f, 0.15f)));
            if (delay > 0f) src.PlayDelayed(delay); else src.Play();
        }

        void MakeVoices()
        {
            // At the nostrils if the rig has them, so the sound moves with the head; else where the head usually is.
            var root = link.Model.Obj<Transform>();
            if (root == null) root = transform;
            foreach (var t in root.GetComponentsInChildren<Transform>(true))
                if (t.name.StartsWith("BN_L_Nose", StringComparison.Ordinal)) { nose = t; break; }
            voices = new AudioSource[4];
            for (int i = 0; i < voices.Length; i++)
            {
                var go = new GameObject("Blowing" + i);
                go.transform.SetParent(nose != null ? nose : transform, false);
                if (nose == null) go.transform.localPosition = noseOffset;
                var src = go.AddComponent<AudioSource>();
                src.playOnAwake = false;
                SoundOut.Setup3D(src, 1.2f, Range);
                voices[i] = src;
            }
        }
    }
}
