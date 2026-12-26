using System.Collections.Generic;
using UnityEngine;

namespace GameSound
{
    /// <summary>
    /// Mixes the background: for every biome the listener is in, a looping bed (day or night), an optional detail
    /// loop, and one-shot "spot" sounds placed around the listener (a crow in the trees, a gull over the water,
    /// a dog in town). Plus wind that gusts and grows with height, muffling indoors, and the underwater filter.
    /// </summary>
    public class AmbientDirector : MonoBehaviour
    {
        public static AmbientDirector Instance { get; private set; }

        /// <summary>Hour of day, 0 to 24, used only when there is no game clock (GameClock reads RanchClock).</summary>
        public static float Hour = 10f;
        /// <summary>Night beds and sounds from dusk until dawn.</summary>
        public static bool IsNight => GameClock.Phase == DayPhase.Dusk || GameClock.Phase == DayPhase.Night;
        /// <summary>Seconds of game time before the next rooster may crow, so dawn gets a few crows, not a stream.</summary>
        float roosterAt;
        /// <summary>0 dry to 1 pouring; a future weather system sets this. Rain beds play above 0.</summary>
        public static float Rain;

        class Layer
        {
            public string biome;
            public LoopVoice bed, detail;
            public float weight, nextSpot;
            public bool night;
        }

        readonly Dictionary<string, Layer> layers = new Dictionary<string, Layer>();
        LoopVoice wind, rain;
        AudioLowPassFilter lowPass;
        Transform listener;
        float recalcAt;
        static AmbientZone groundZone;
        static readonly Dictionary<string, float> weights = new Dictionary<string, float>();

        /// <summary>The ground sound a zone implies, when a probe hits nothing it can name.</summary>
        public static Surface ZoneSurfaceOr(Surface fallback) => groundZone != null ? groundZone.ground : fallback;

        void Awake()
        {
            Instance = this;
            wind = new LoopVoice(gameObject, Bus.Ambient, false) { FadeIn = 3f, FadeOut = 3f };
            wind.SetSound("Ambient/Wind/loop");
            rain = new LoopVoice(gameObject, Bus.Ambient, false) { FadeIn = 4f, FadeOut = 4f };
            rain.SetSound("Ambient/Rain/loop");
        }

        void Update()
        {
            float dt = Time.deltaTime;
            if (listener == null)
            {
                var l = FindAnyObjectByType<AudioListener>();
                if (l == null) return;
                listener = l.transform;
                lowPass = l.GetComponent<AudioLowPassFilter>();
                if (lowPass == null) lowPass = l.gameObject.AddComponent<AudioLowPassFilter>();
                lowPass.cutoffFrequency = 22000f;
            }
            Vector3 at = listener.position;

            float muffle = 0f, under = 0f;
            if (Time.time >= recalcAt)
            {
                recalcAt = Time.time + 0.25f;
                Weigh(at, out muffle, out under);
                // Under the sea or a lake anywhere, not only in the sea city, the world sounds muffled (B1524).
                if (SurfaceProbe.InWater != null && SurfaceProbe.InWater(at + Vector3.up * 0.15f)) under = 1f;
                foreach (var kv in weights)
                {
                    if (!layers.TryGetValue(kv.Key, out var layer)) layers[kv.Key] = layer = NewLayer(kv.Key);
                    layer.weight = kv.Value;
                }
                foreach (var layer in layers.Values) if (!weights.ContainsKey(layer.biome)) layer.weight = 0f;
                lastMuffle = muffle; lastUnder = under;
            }
            muffle = lastMuffle; under = lastUnder;

            bool night = IsNight;
            foreach (var layer in layers.Values)
            {
                if (layer.night != night)
                {
                    layer.night = night;
                    layer.bed.SetSound(Bed(layer.biome, night), "Ambient/" + layer.biome + "/bed");
                }
                // Indoor zones are not muffled by themselves, only the outdoors around them.
                float m = layer.biome == indoorBiome ? 0f : muffle;
                layer.bed.Target = layer.weight * (1f - 0.7f * m);
                layer.detail.Target = layer.weight * 0.6f * (1f - 0.85f * m);
                layer.bed.Tick(dt);
                layer.detail.Tick(dt);
                if (layer.weight > 0.05f && Time.time >= layer.nextSpot) Spot(layer, at, m);
            }

            // Wind: a quiet gusting layer that grows with height; much less indoors, none underwater. Kept low so it
            // never reads as hiss under the region bed.
            float height = Mathf.Clamp01((at.y - 2f) / 60f);
            float gust = Mathf.PerlinNoise(Time.time * 0.07f, 0.3f);
            wind.Target = (0.05f + 0.12f * gust + 0.25f * height) * (1f - 0.8f * muffle) * (1f - under);
            wind.Tick(dt, 0.9f + 0.2f * gust);
            rain.Target = Rain * (1f - 0.5f * muffle) * (1f - under);
            rain.Tick(dt);

            if (lowPass != null)
            {
                float cutoff = Mathf.Lerp(22000f, 650f, under);
                cutoff = Mathf.Min(cutoff, Mathf.Lerp(22000f, 5000f, muffle * 0.5f));
                lowPass.cutoffFrequency = Mathf.Lerp(lowPass.cutoffFrequency, cutoff, 1f - Mathf.Exp(-dt * 6f));
            }
        }

        float lastMuffle, lastUnder;
        string indoorBiome;

        void Weigh(Vector3 at, out float muffle, out float under)
        {
            weights.Clear();
            muffle = 0f; under = 0f; indoorBiome = null;
            groundZone = null;
            // Highest priority first; each zone takes what share is left.
            var zones = new List<AmbientZone>(AmbientZone.All);
            zones.Sort((a, b) => b.priority.CompareTo(a.priority));
            float left = 1f;
            int groundPriority = int.MinValue;
            foreach (var z in zones)
            {
                if (z == null || !z.isActiveAndEnabled) continue;
                float w = z.Weight(at);
                if (w <= 0f) continue;
                if (z.setsGround && w >= 0.5f && z.priority > groundPriority) { groundZone = z; groundPriority = z.priority; }
                if (z.underwater) under = Mathf.Max(under, w);
                if (z.muffleOutside > 0f && w * z.muffleOutside > muffle) { muffle = w * z.muffleOutside; indoorBiome = z.biome; }
                float take = Mathf.Min(w, left);
                if (take <= 0f) continue;
                weights.TryGetValue(z.biome, out var had);
                weights[z.biome] = Mathf.Max(had, take);
                left -= take;
            }
        }

        static string Bed(string biome, bool night) => "Ambient/" + biome + (night ? "/bed_night" : "/bed_day");

        Layer NewLayer(string biome)
        {
            var host = new GameObject("Ambient " + biome);
            host.transform.SetParent(transform, false);
            var layer = new Layer
            {
                biome = biome,
                bed = new LoopVoice(host, Bus.Ambient, false) { FadeIn = 2.5f, FadeOut = 2.5f },
                detail = new LoopVoice(host, Bus.Ambient, false) { FadeIn = 3f, FadeOut = 3f },
                night = IsNight,
                nextSpot = Time.time + Random.Range(2f, 6f),
            };
            layer.bed.SetSound(Bed(biome, layer.night), "Ambient/" + biome + "/bed");
            layer.detail.SetSound("Ambient/" + biome + (layer.night ? "/detail_night" : "/detail_day"), "Ambient/" + biome + "/detail");
            return layer;
        }

        void Spot(Layer layer, Vector3 at, float muffle)
        {
            // What sings goes by the time of day (user, Dec 23, 2026: no birds at dusk or 9 PM):
            //   dawn   songbirds a little busier than by day, and now and then a rooster on a farm nearby
            //   day    songbirds and crows (spot_day)
            //   dusk   the birds have stopped; the first crickets and an owl, sparse (spot_night, half as often)
            //   night  crickets and owls, sparse, and rarely a coyote far off (spot_night, coyote_night)
            // There is no fallback from night to day sounds: with no night clips the night is simply quiet.
            DayPhase phase = GameClock.Phase;
            float gap = Random.Range(5f, 16f) / Mathf.Max(0.3f, layer.weight);
            string b = "Ambient/" + layer.biome;
            AudioClip clip = null;
            float gain = 1f, near = 12f, far = 45f;
            switch (phase)
            {
                case DayPhase.Dawn:
                    gap *= 0.7f;
                    if (Time.time >= roosterAt && Random.value < 0.35f && SoundBank.Has(b + "/rooster_dawn"))
                    {
                        clip = SoundBank.Pick(b + "/rooster_dawn");
                        roosterAt = Time.time + Random.Range(40f, 90f);
                        near = 40f; far = 90f;
                    }
                    else clip = SoundBank.PickFirst(b + "/spot_day", b + "/spot");
                    break;
                case DayPhase.Day:
                    clip = SoundBank.PickFirst(b + "/spot_day", b + "/spot");
                    break;
                case DayPhase.Dusk:
                    gap *= 2f;
                    clip = SoundBank.Pick(b + "/spot_night");
                    gain = 0.7f;
                    break;
                default:
                    gap *= 1.3f;
                    if (Random.value < 0.07f && SoundBank.Has(b + "/coyote_night"))
                    {
                        clip = SoundBank.Pick(b + "/coyote_night");
                        near = 80f; far = 160f;
                    }
                    else clip = SoundBank.Pick(b + "/spot_night");
                    gain = 0.8f;
                    break;
            }
            if (layer.biome == "Cave")                       // water dripping close by, the same day and night
            {
                clip = SoundBank.PickFirst(b + "/spot_day", b + "/spot");
                gap = Random.Range(1.5f, 5f) / Mathf.Max(0.3f, layer.weight);
                gain = 1f; near = 2.5f; far = 12f;
            }
            if (layer.biome == "City")                       // a car horn down the street now and then, by day (B1056)
            {
                gap = Random.Range(25f, 70f) / Mathf.Max(0.3f, layer.weight);
                gain = 0.8f; near = 35f; far = 110f;
            }
            layer.nextSpot = Time.time + gap;
            if (clip == null) return;
            Vector2 r = Random.insideUnitCircle.normalized * Random.Range(near, far);
            Vector3 p = at + new Vector3(r.x, layer.biome == "Cave" ? Random.Range(-0.5f, 3f) : Random.Range(0f, 8f), r.y);
            SoundOut.Play(clip, p, Bus.Ambient, gain * layer.weight * (1f - 0.8f * muffle) * Random.Range(0.4f, 0.9f), 0.06f, 0.1f, 8f, 240f);
        }
    }
}
