using UnityEngine;

namespace World
{
    /// <summary>
    /// The warm, flickering light of a campfire (B1101): a small orange point light just above the flames whose
    /// brightness wavers like a real fire. WorldCamp adds it to the fire you pitch; the travelers' camps can add it to
    /// theirs the same way. One light per fire, no shadows, so it stays cheap on phones and tablets.
    /// </summary>
    public class FireFlicker : MonoBehaviour
    {
        public float power = 2.2f;
        public float range = 7f;
        Light glow;
        float seed;

        void Start()
        {
            var go = new GameObject("Fire Light");
            go.transform.SetParent(transform, false);
            go.transform.localPosition = new Vector3(0f, 0.45f, 0f);
            glow = go.AddComponent<Light>();
            glow.type = LightType.Point;
            glow.color = new Color(1f, 0.58f, 0.24f);
            glow.range = range;
            glow.intensity = power;
            glow.shadows = LightShadows.None;
            glow.renderMode = LightRenderMode.ForcePixel;
            seed = Random.value * 100f;
        }

        void Update()
        {
            if (glow == null) return;
            float t = Time.time * 7f + seed;
            float f = 0.78f + 0.16f * Mathf.PerlinNoise(t, 0.3f) + 0.08f * Mathf.PerlinNoise(t * 2.7f, 1.7f);
            glow.intensity = power * f;
            glow.transform.localPosition = new Vector3(0.03f * (Mathf.PerlinNoise(t, 4f) - 0.5f), 0.45f + 0.05f * f, 0f);
        }
    }
}
