using UnityEngine;

namespace People
{
    /// <summary>
    /// Small per-person look change for background townsfolk who share a body (user: "duplicate people"): hair a
    /// shade lighter or darker (skin is left alone: the head and the hands/neck are separate materials, and a tint on
    /// one would show a seam). Set by CastPlacer (-1..1); applied once with a
    /// MaterialPropertyBlock, so the shared materials stay untouched.
    /// </summary>
    public class PersonTint : MonoBehaviour
    {
        [Range(-1f, 1f)] public float hair;

        void Start()
        {
            var block = new MaterialPropertyBlock();
            foreach (var r in GetComponentsInChildren<Renderer>(true))
            {
                var mats = r.sharedMaterials;
                for (int i = 0; i < mats.Length; i++)
                {
                    var m = mats[i];
                    if (m == null || !m.HasProperty("_BaseColor")) continue;
                    Color c = m.GetColor("_BaseColor"), t;
                    if (m.name.EndsWith("_opacity")) t = c * Mathf.Lerp(1f, hair > 0f ? 1.25f : 0.6f, Mathf.Abs(hair));   // hair cards
                    else continue;
                    t.a = c.a;
                    r.GetPropertyBlock(block, i);
                    block.SetColor("_BaseColor", t);
                    r.SetPropertyBlock(block, i);
                }
            }
        }
    }
}
