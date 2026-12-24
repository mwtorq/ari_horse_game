using UnityEngine;

namespace World
{
    /// <summary>
    /// Makes a campfire's flames move (B1101): each of the model's flame tongues (objects "Flame0".."Flame4", pivot at
    /// the root) stretches, narrows and leans on its own, quickly and unevenly, like a real fire. WorldTown adds this
    /// to the Campfire prop, so your own camp, the travelers' camps and the fires out in the world all get it.
    /// Only transforms change, so it costs next to nothing on phones and tablets.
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
        }

        void Update()
        {
            if (tongues == null) return;
            float t = Time.time;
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
