using GameSound;
using Ranch;
using UnityEngine;

namespace Travelers
{
    /// <summary>
    /// A traveler's horse on the road, as you hear and see it: the hoof beats themselves come from the sound system's
    /// HoofSounds (added by TravelerHorse, in step with its walk or trot, 3D and gone by 45 m). This listens to each
    /// beat and adds what HorseVoice and RanchHoofIK give your own horse: the shared hoof dust on dry dirt roads at a
    /// trot (RanchHoofDust.Strike, the same pool of puffs), the saddle creak and bit jingle in step with the stride,
    /// and now and then a snort or a blow when the horse pulls up or grazes.
    /// Everything is a one-shot from SoundOut's shared pool (no audio sources of its own), and nothing plays farther
    /// than 40 m from the camera, so the two travelers out at a time cost next to nothing.
    /// </summary>
    public class TravelerHoofFx : MonoBehaviour
    {
        const float Reach = 40f;
        TravelerHorse horse;
        HoofSounds hooves;
        float nextSnort, nextGrazeSnort;
        bool wasMoving;
        int lastGait;

        void Start()
        {
            horse = GetComponent<TravelerHorse>();
            hooves = GetComponent<HoofSounds>();
            if (horse == null || hooves == null) { enabled = false; return; }
            hooves.Footfall += OnFootfall;
            nextSnort = Time.time + Random.Range(25f, 70f);
            nextGrazeSnort = Time.time + Random.Range(6f, 14f);
        }

        void OnDestroy() { if (hooves != null) hooves.Footfall -= OnFootfall; }

        /// <summary>The head, low when grazing.</summary>
        Vector3 Head => transform.TransformPoint(horse.graze && horse.hold ? new Vector3(0f, 0.55f, 1.35f) : new Vector3(0f, 1.5f, 1.1f));

        bool Near(Vector3 at)
        {
            var cam = Camera.main;
            return cam != null && (cam.transform.position - at).sqrMagnitude < Reach * Reach;
        }

        void Update()
        {
            if (horse == null) return;
            bool moving = horse.Speed > 0.3f;
            bool near = Near(transform.position);
            // Pulling up: sometimes a blow out through the nose, more often after a trot.
            if (wasMoving && !moving && near && Random.value < (lastGait >= 2 ? 0.6f : 0.35f))
                Say(Random.value < 0.55f ? "Horse/Voice/blow" : "Horse/Voice/snort", 0.6f, Random.Range(0.3f, 0.9f));
            if (moving && horse.Gait > 0) lastGait = horse.Gait;
            else if (!moving) lastGait = 1;
            wasMoving = moving;

            bool grazing = horse.graze && horse.hold && !moving;
            if (grazing && Time.time >= nextGrazeSnort)
            {
                // Grazing by the road: a soft snort into the grass every so often.
                nextGrazeSnort = Time.time + Random.Range(9f, 22f);
                if (near) Say("Horse/Voice/snort", 0.45f);
            }
            else if (!grazing && Time.time >= nextSnort)
            {
                nextSnort = Time.time + Random.Range(30f, 80f);
                if (near) Say(Random.value < 0.7f ? "Horse/Voice/snort" : "Horse/Voice/blow", 0.55f);
            }
        }

        void OnFootfall(int hoof, Surface s, int gait)
        {
            if (horse == null) return;
            Vector3 fwd = transform.forward;
            // Where that hoof is (as HoofSounds places it when it has no bones to follow).
            float side = (hoof == HoofSounds.LeftHind || hoof == HoofSounds.LeftFore) ? -0.25f : 0.25f;
            float along = (hoof == HoofSounds.LeftFore || hoof == HoofSounds.RightFore) ? 0.75f : -0.75f;
            Vector3 at = transform.TransformPoint(new Vector3(side, 0f, along));
            at.y = transform.position.y + 0.03f;
            // The same dust as your horse: only on dry dirt, sand or gravel, at a trot or faster, near the camera.
            RanchHoofDust.Strike(at, fwd, horse.Speed);
            if (!Near(at) || horse.Rider == null) return;
            // Tack, as HorseVoice plays it for a ridden horse (the clip sets are silent until tack sounds are added).
            if (gait >= 2 && (hoof == HoofSounds.LeftFore || hoof == HoofSounds.RightFore) && Random.value < 0.45f)
                SoundOut.Play(SoundBank.PickFirst("Tack/Bit/jingle"), Head, Bus.Horse, 0.4f * HoofSounds.GaitVolume[gait], 0.08f, 0.25f, 1f, 18f);
            if (hoof == HoofSounds.LeftHind && Random.value < (gait <= 1 ? 0.35f : 0.55f))
                SoundOut.Play(SoundBank.PickFirst("Tack/Saddle/creak"), transform.position + Vector3.up * 1.3f, Bus.Horse, 0.4f, 0.06f, 0.25f, 1f, 14f);
        }

        void Say(string key, float v, float delay = 0f)
        {
            SoundOut.Play(SoundBank.PickFirst(key), Head, Bus.Horse, v, 0.05f, 0.12f, 2f, Reach, 1f, delay);
        }
    }
}
