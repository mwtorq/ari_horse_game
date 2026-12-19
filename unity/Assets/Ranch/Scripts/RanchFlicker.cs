using UnityEngine;

namespace Ranch
{
    /// <summary>Firelight: a warm point light that flickers, stronger at night.</summary>
    [RequireComponent(typeof(Light))]
    public class RanchFlicker : MonoBehaviour
    {
        public float baseIntensity = 2.2f;
        Light glow;
        float seed;

        void Start()
        {
            glow = GetComponent<Light>();
            seed = Random.value * 100f;
        }

        void Update()
        {
            float t = Time.time * 7f + seed;
            float n = Mathf.PerlinNoise(t, seed) * 0.6f + Mathf.PerlinNoise(t * 2.7f, seed + 3f) * 0.4f;
            float night = RanchClock.Instance != null ? 1f - 0.4f * RanchClock.Instance.Daylight : 1f;
            glow.intensity = baseIntensity * night * (0.7f + 0.55f * n);
        }
    }
}
