using UnityEngine;

namespace World
{
    /// <summary>
    /// A grazing animal of the world (the bison of Bison Ranch, B1117): plays its model's grazing clip back and forth,
    /// each animal from its own point in the clip and at its own pace, so the herd never nods in step. The pace drifts
    /// slowly, now and then the animal stops still for a few seconds, and it turns a few degrees one way or the other as
    /// it grazes along. The clip and the turning stop while the animal is off screen.
    /// </summary>
    public class WorldGraze : MonoBehaviour
    {
        Animation anim;
        AnimationState state;
        Renderer body;
        float baseSpeed, seed, baseYaw, pauseUntil, nextPause;
        System.Random rng;

        void Start()
        {
            anim = GetComponentInChildren<Animation>(true);
            if (anim == null || anim.clip == null) { enabled = false; return; }
            body = GetComponentInChildren<SkinnedMeshRenderer>(true);
            anim.cullingType = AnimationCullingType.BasedOnRenderers;
            state = anim[anim.clip.name];
            state.wrapMode = WrapMode.PingPong;
            // A steady seed per animal (from where it stands), so a still or a reload shows the same herd.
            var p = transform.position;
            rng = new System.Random(Mathf.RoundToInt(p.x * 7f + p.z * 13f));
            baseSpeed = 0.38f + 0.2f * (float)rng.NextDouble();
            seed = (float)rng.NextDouble() * 100f;
            baseYaw = transform.eulerAngles.y;
            state.speed = baseSpeed;
            state.time = state.length * (float)rng.NextDouble() * 2f;
            nextPause = Time.time + 6f + 14f * (float)rng.NextDouble();
            anim.Play(anim.clip.name);
        }

        void Update()
        {
            if (body != null && !body.isVisible) return;
            float t = Time.time;
            if (t > nextPause)
            {
                pauseUntil = t + 2f + 4f * (float)rng.NextDouble();             // stands still, head down, a few seconds
                nextPause = pauseUntil + 8f + 18f * (float)rng.NextDouble();
            }
            // pace drifts between about 0.6x and 1.3x of its own, and eases to a stop during a pause
            float drift = 0.6f + 0.7f * Mathf.PerlinNoise(seed, t * 0.05f);
            float target = t < pauseUntil ? 0f : baseSpeed * drift;
            state.speed = Mathf.MoveTowards(state.speed, target, Time.deltaTime * 0.6f);
            // grazes round a little: up to 14 degrees either way of where it was placed, over half a minute or more
            float yaw = baseYaw + 28f * (Mathf.PerlinNoise(seed + 31f, t * 0.03f) - 0.5f);
            transform.rotation = Quaternion.Euler(0f, Mathf.MoveTowardsAngle(transform.eulerAngles.y, yaw, Time.deltaTime * 2f), 0f);
        }
    }
}
