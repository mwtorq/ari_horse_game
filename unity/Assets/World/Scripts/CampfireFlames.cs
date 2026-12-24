using UnityEngine;

namespace World
{
    /// <summary>
    /// The campfire's flames (B1101 follow-up): a few small, soft, see-through tongues, yellow at the root and orange
    /// toward the tip, about 30 cm tall at most. The tongues are built with the Campfire prop (WorldTown), each one two
    /// crossed cards so it reads from every side; this makes them waver in height, width and lean like a real fire.
    /// Your own camp and the travelers' camps use the same prop, so they all get it.
    /// </summary>
    public class CampfireFlames : MonoBehaviour
    {
        Transform[] tongues;
        Vector3[] baseScale;
        Quaternion[] baseRot;
        float seed;

        void Start()
        {
            int n = transform.childCount;
            tongues = new Transform[n];
            baseScale = new Vector3[n];
            baseRot = new Quaternion[n];
            for (int i = 0; i < n; i++)
            {
                tongues[i] = transform.GetChild(i);
                baseScale[i] = tongues[i].localScale;
                baseRot[i] = tongues[i].localRotation;
            }
            seed = Random.value * 100f;
        }

        void Update()
        {
            if (tongues == null) return;
            float t = Time.time;
            for (int i = 0; i < tongues.Length; i++)
            {
                if (tongues[i] == null) continue;
                float s = seed + i * 3.7f, sp = 6f + i * 0.9f;
                float h = 0.72f + 0.42f * Mathf.PerlinNoise(t * sp, s);
                float w = 0.85f + 0.25f * Mathf.PerlinNoise(t * sp * 0.8f, s + 11f);
                float lean = 7f * (Mathf.PerlinNoise(t * 2.2f, s + 23f) - 0.5f);
                var b = baseScale[i];
                tongues[i].localScale = new Vector3(b.x * w, b.y * h, b.z * w);
                tongues[i].localRotation = baseRot[i] * Quaternion.Euler(lean, 0f, lean * 0.6f);
            }
        }
    }
}
