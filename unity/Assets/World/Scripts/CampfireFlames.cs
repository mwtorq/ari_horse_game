using UnityEngine;

namespace World
{
    /// <summary>
    /// Makes a campfire's flames move (B1101): each of the model's flame tongues (objects "Flame0".."Flame4", pivot at
    /// the root) stretches, narrows and leans on its own, quickly and unevenly, like a real fire. WorldTown adds this
    /// to the Campfire prop, so your own camp, the travelers' camps and the fires out in the world all get it.
    /// It also lets a thin wisp of smoke rise (objects "Smoke0".."Smoke3"). Only transforms change, so it costs next
    /// to nothing on phones and tablets.
    /// </summary>
    public class CampfireFlames : MonoBehaviour
    {
        Transform[] tongues;
        Vector3[] baseScale;
        Quaternion[] baseRot;
        float seed;

        void Start()
        {
            var list = new System.Collections.Generic.List<Transform>();
            foreach (var t in GetComponentsInChildren<Transform>(true))
                if (t != transform && t.name.StartsWith("Flame")) list.Add(t);
            tongues = list.ToArray();
            baseScale = new Vector3[tongues.Length];
            baseRot = new Quaternion[tongues.Length];
            for (int i = 0; i < tongues.Length; i++)
            {
                baseScale[i] = tongues[i].localScale;
                baseRot[i] = tongues[i].localRotation;
            }
            seed = Random.value * 100f;
            var sl = new System.Collections.Generic.List<Transform>();
            foreach (var t in GetComponentsInChildren<Transform>(true))
                if (t != transform && t.name.StartsWith("Smoke")) sl.Add(t);
            smoke = sl.ToArray();
            smokeScale = new Vector3[smoke.Length];
            for (int i = 0; i < smoke.Length; i++) smokeScale[i] = smoke[i].localScale / (1f + 0.45f * i);
        }

        Transform[] smoke;
        Vector3[] smokeScale;
        const float SmokeTime = 3.2f;                       // seconds for one puff to rise and thin out

        // each puff rises about a meter from just above the flames, swells, drifts a little with the air and shrinks
        // away at the top, then starts again at the bottom; the puffs take turns, so a thin trail keeps rising
        void Smoke(float t)
        {
            if (smoke == null) return;
            for (int i = 0; i < smoke.Length; i++)
            {
                var tr = smoke[i];
                if (tr == null) continue;
                float ph = Mathf.Repeat(t / SmokeTime + (float)i / smoke.Length + seed, 1f);
                float drift = 0.25f * ph;
                var side = new Vector3(Mathf.PerlinNoise(t * 0.3f, seed) - 0.5f, 0f, Mathf.PerlinNoise(t * 0.3f, seed + 9f) - 0.5f);
                tr.position = transform.position + Vector3.up * (0.4f + ph * 1.0f) + side * drift * 2f;
                float size = Mathf.Lerp(0.7f, 2.4f, ph) * Mathf.Sin(Mathf.PI * Mathf.Clamp01(ph * 1.15f));
                tr.localScale = smokeScale[i] * Mathf.Max(0.001f, size);
            }
        }

        void Update()
        {
            if (tongues == null) return;
            float t = Time.time;
            Smoke(t);
            for (int i = 0; i < tongues.Length; i++)
            {
                var tr = tongues[i];
                if (tr == null) continue;
                float s = seed + i * 3.7f, sp = 7f + i * 1.3f;
                float h = 0.7f + 0.45f * Mathf.PerlinNoise(t * sp, s) + 0.1f * Mathf.PerlinNoise(t * sp * 2.6f, s + 5f);
                float w = 1.12f - 0.25f * (h - 0.7f);                 // a taller tongue is a thinner one
                float lx = 9f * (Mathf.PerlinNoise(t * 2.4f, s + 23f) - 0.5f);
                float lz = 9f * (Mathf.PerlinNoise(t * 2.1f, s + 41f) - 0.5f);
                var b = baseScale[i];
                // the model is Z-up from Blender, turned upright on import: scale each axis alike except "up"
                tr.localScale = new Vector3(b.x * w, b.y * w, b.z * w) + UpScale(tr, b, h - w);
                var pr = tr.parent != null ? tr.parent.rotation : Quaternion.identity;
                tr.rotation = Quaternion.Euler(lx, 0f, lz) * (pr * baseRot[i]);      // lean in the world, not the model's axes
            }
        }

        // adds the extra stretch along whichever local axis points up in the world
        static Vector3 UpScale(Transform tr, Vector3 b, float extra)
        {
            Vector3 up = tr.InverseTransformDirection(Vector3.up);
            float ax = Mathf.Abs(up.x), ay = Mathf.Abs(up.y), az = Mathf.Abs(up.z);
            if (ax >= ay && ax >= az) return new Vector3(b.x * extra, 0f, 0f);
            if (ay >= az) return new Vector3(0f, b.y * extra, 0f);
            return new Vector3(0f, 0f, b.z * extra);
        }
    }
}
