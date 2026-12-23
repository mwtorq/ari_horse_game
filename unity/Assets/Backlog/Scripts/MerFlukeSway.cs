using UnityEngine;

namespace Backlog
{
    /// <summary>Beats the mer-horse's flat fluke up and down like a whale's, with a little side sway (Dec 23, 2026).
    /// A slow drift while it stands; faster and wider as it walks or swims.</summary>
    public class MerFlukeSway : MonoBehaviour
    {
        public Transform body;            // the mer-horse root, for its speed
        Quaternion rest;
        Vector3 last;
        float phase, speed;

        void Start()
        {
            rest = transform.localRotation;
            if (body != null) last = body.position;
            phase = Random.value * 6.28f;
        }

        void LateUpdate()
        {
            float dt = Time.deltaTime;
            if (dt <= 0f) return;
            if (body != null)
            {
                Vector3 p = body.position, d = p - last;
                last = p;
                d.y = 0f;
                speed = Mathf.Lerp(speed, Mathf.Min(d.magnitude / dt, 12f), 1f - Mathf.Exp(-4f * dt));
            }
            float move = Mathf.Clamp01(speed / 6f);
            phase += dt * Mathf.Lerp(2.4f, 8.5f, move);      // about 0.4 beats a second at a stand, 1.4 at speed
            float beat = Mathf.Lerp(5f, 20f, move) * Mathf.Sin(phase);
            float sway = Mathf.Lerp(3f, 6f, move) * Mathf.Sin(phase * 0.5f + 1.1f);
            transform.localRotation = rest * Quaternion.Euler(beat, sway, 0f);
        }
    }
}
