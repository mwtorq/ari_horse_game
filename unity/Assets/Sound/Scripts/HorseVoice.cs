using UnityEngine;

namespace GameSound
{
    /// <summary>
    /// The horse's own sounds: breathing that builds with work and settles at rest, one breath per stride at the
    /// canter and gallop (horses breathe in step with their stride there), a blow after hard work, snorts, nickers
    /// when someone comes near or brings hay, a rare whinny, chewing and grass tearing while eating, drinking at
    /// the trough, and tack: bit jingle, saddle creak, mounting and dismounting.
    /// </summary>
    public class HorseVoice : MonoBehaviour
    {
        // How hard each gait works the horse: halt, walk, trot, canter, gallop.
        static readonly float[] Effort = { 0f, 0.12f, 0.4f, 0.7f, 1f };

        public float volume = 1f;
        /// <summary>0 rested, 1 blowing hard. Rises with work in about a minute and falls in two to three.</summary>
        public float Exertion { get; private set; }

        HorseLink link;
        HoofSounds hooves;
        LoopVoice breathCalm, breathHard, chew, drink;
        float nextSnort, nextWhinny, nickerReadyAt, lastHunger = -1f, lastThirst = -1f, lastCoat = -1f;
        float chewUntil, drinkUntil, brushStrokes, nextStroke, nextNeedsSample;
        int lastGait;
        bool wasRidden, wasGrazing;
        Transform listener;

        public void Init(HorseLink horseLink, HoofSounds hoofSounds)
        {
            link = horseLink;
            hooves = hoofSounds;
        }

        void Start()
        {
            if (link == null) { enabled = false; return; }
            breathCalm = new LoopVoice(gameObject, Bus.Horse, true, 0.6f, 9f);
            breathHard = new LoopVoice(gameObject, Bus.Horse, true, 1f, 22f);
            chew = new LoopVoice(gameObject, Bus.Horse, true, 0.5f, 8f) { FadeIn = 0.3f, FadeOut = 0.6f };
            drink = new LoopVoice(gameObject, Bus.Horse, true, 0.5f, 10f) { FadeIn = 0.3f, FadeOut = 0.5f };
            breathCalm.SetSound("Horse/Breath/calm");
            breathHard.SetSound("Horse/Breath/hard", "Horse/Breath/calm");
            drink.SetSound("Horse/Eat/drink");
            nextSnort = Time.time + Random.Range(8f, 30f);
            nextWhinny = Time.time + Random.Range(60f, 200f);
            if (hooves != null) hooves.Footfall += OnFootfall;
            wasRidden = link.Ridden.Bool();
        }

        void OnDestroy() { if (hooves != null) hooves.Footfall -= OnFootfall; }

        Vector3 Head => transform.TransformPoint(new Vector3(0f, 1.5f, 1.1f));

        void Update()
        {
            if (link == null || link.Horse == null) return;
            float dt = Time.deltaTime;
            int gait = link.GaitIndex;
            bool ridden = link.Ridden.Bool();

            // Work builds faster than it fades.
            float target = Effort[gait];
            float rate = target > Exertion ? (1f + 2f * target) / 60f : 1f / 150f;
            Exertion = Mathf.MoveTowards(Exertion, target, rate * dt);

            // Calm breathing is only heard close up; hard breathing carries. At a canter or gallop the per-stride
            // breaths take over from the loop.
            float strideBreaths = gait >= 3 ? 1f : 0f;
            breathCalm.Target = volume * 0.35f * (1f - Exertion) * (1f - strideBreaths);
            breathHard.Target = volume * Mathf.Clamp01((Exertion - 0.2f) * 1.25f) * (1f - 0.8f * strideBreaths);
            breathCalm.Tick(dt, 1f);
            breathHard.Tick(dt, Mathf.Lerp(0.95f, 1.08f, Exertion));

            // Slowing to a halt after hard work: a long blow out through the nose.
            if (gait == 0 && lastGait >= 2 && Exertion > 0.35f) Say("Horse/Voice/blow", 0.9f);
            lastGait = gait;

            // Mounting and dismounting.
            if (ridden != wasRidden)
            {
                SoundOut.Play(SoundBank.PickFirst(ridden ? "Tack/Saddle/mount" : "Tack/Saddle/dismount", "Tack/Saddle/creak"),
                    transform.position + Vector3.up * 1.3f, Bus.Horse, volume);
                if (ridden && Random.value < 0.4f) Say("Horse/Voice/snort", 0.6f, 0.5f);
                wasRidden = ridden;
            }

            Needs(dt);
            Vocal();
        }

        void Needs(float dt)
        {
            // Needs are sampled twice a second: a jump in hunger is hay being eaten, a steady rise in thirst is
            // drinking, a jump in coat is a brushing.
            if (Time.time >= nextNeedsSample)
            {
                nextNeedsSample = Time.time + 0.5f;
                float hunger = link.Hunger, thirst = link.Thirst, coat = link.Coat;
                if (hunger >= 0f && lastHunger >= 0f && hunger > lastHunger + 0.01f) chewUntil = Time.time + 6f;
                if (thirst >= 0f && lastThirst >= 0f && thirst > lastThirst + 0.002f) drinkUntil = Time.time + 0.8f;
                if (coat >= 0f && lastCoat >= 0f && coat > lastCoat + 0.05f) { brushStrokes += 3; nextStroke = Time.time; }
                lastHunger = hunger; lastThirst = thirst; lastCoat = coat;
            }

            bool grazing = link.Grazing.Bool();
            bool eating = Time.time < chewUntil || grazing;
            if (grazing != wasGrazing) { chew.SetSound(grazing && Time.time >= chewUntil ? "Horse/Eat/graze" : "Horse/Eat/chew", "Horse/Eat/chew"); wasGrazing = grazing; }
            else if (eating && !chew.HasSound) chew.SetSound("Horse/Eat/chew");
            chew.Target = eating ? volume * 0.8f : 0f;
            chew.Tick(dt);
            drink.Target = Time.time < drinkUntil ? volume * 0.8f : 0f;
            drink.Tick(dt);

            // Brushing: a few strokes, each a short scrub along the coat.
            if (brushStrokes > 0 && Time.time >= nextStroke)
            {
                brushStrokes--;
                nextStroke = Time.time + Random.Range(0.28f, 0.4f);
                SoundOut.Play(SoundBank.PickFirst("Action/Brush/stroke"), transform.position + Vector3.up * 1.2f, Bus.Actions, 0.8f, 0.08f, 0.2f, 0.8f, 12f);
            }
        }

        void Vocal()
        {
            if (listener == null && Camera.main != null) listener = Camera.main.transform;
            bool galloping = link.GaitIndex >= 3;

            if (Time.time > nextSnort)
            {
                nextSnort = Time.time + Random.Range(20f, 70f);
                if (!galloping) Say(Random.value < 0.7f ? "Horse/Voice/snort" : "Horse/Voice/blow", 0.7f);
            }
            if (Time.time > nextWhinny)
            {
                nextWhinny = Time.time + Random.Range(120f, 300f);
                if (!link.Ridden.Bool() && !galloping) Say("Horse/Voice/whinny", 1f);
            }
            // A soft nicker when the keeper walks up (not while riding this horse).
            if (listener != null && !link.Ridden.Bool() && Time.time > nickerReadyAt)
            {
                float d = Vector3.Distance(listener.position, transform.position);
                if (d < 5f)
                {
                    nickerReadyAt = Time.time + Random.Range(40f, 90f);
                    if (Random.value < 0.6f) Say("Horse/Voice/nicker", 0.8f, Random.Range(0.2f, 0.8f));
                }
            }
        }

        /// <summary>Nicker right away, for example when hay is brought over.</summary>
        public void Nicker()
        {
            if (Time.time < nickerReadyAt - 30f) return;
            nickerReadyAt = Time.time + 30f;
            Say("Horse/Voice/nicker", 0.8f, 0.3f);
        }

        void Say(string key, float v, float delay = 0f)
        {
            var clip = SoundBank.PickFirst(key);
            SoundOut.Play(clip, Head, Bus.Horse, volume * v, 0.04f, 0.1f, 2f, key.EndsWith("whinny") ? 160f : 40f, 1f, delay);
        }

        void OnFootfall(int hoof, Surface s, int gait)
        {
            bool ridden = link.Ridden.Bool();
            // At a canter or gallop, one breath per stride, on the leading foreleg.
            if (gait >= 3 && hoof == HoofSounds.RightFore)
                SoundOut.Play(SoundBank.PickFirst("Horse/Breath/stride"), Head, Bus.Horse, volume * (0.5f + 0.5f * Exertion), 0.05f, 0.1f, 1.5f, 35f);
            if (!ridden) return;
            // Bit and buckles jingle on the diagonal beats; the saddle creaks once a stride.
            if (gait >= 2 && (hoof == HoofSounds.LeftFore || hoof == HoofSounds.RightFore) && Random.value < 0.55f)
                SoundOut.Play(SoundBank.PickFirst("Tack/Bit/jingle"), Head, Bus.Horse, volume * 0.5f * HoofSounds.GaitVolume[gait], 0.08f, 0.25f, 1f, 18f);
            if (hoof == HoofSounds.LeftHind && Random.value < (gait <= 1 ? 0.35f : 0.6f))
                SoundOut.Play(SoundBank.PickFirst("Tack/Saddle/creak"), transform.position + Vector3.up * 1.3f, Bus.Horse, volume * 0.45f, 0.06f, 0.25f, 1f, 14f);
        }
    }
}
