using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Backlog
{
    /// <summary>
    /// A washed horse looks wet for a while (backlog B244, design point 5): its coat, mane and tail go darker and
    /// a little sleeker, and dry back over two minutes. Works on the material property blocks that
    /// RanchHorse.ApplyCoat sets, so the horse keeps its own coat color, and puts every value back when dry.
    /// </summary>
    public class HorseWash : MonoBehaviour
    {
        public const float DrySeconds = 120f;
        const float WetDarken = 0.68f, WetSmooth = 0.42f;

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            RanchPlayer.Washed -= OnWashed;
            RanchPlayer.Washed += OnWashed;
        }

        static void OnWashed(RanchHorse h)
        {
            if (h == null) return;
            var w = h.GetComponent<HorseWash>();
            if (w == null) w = h.gameObject.AddComponent<HorseWash>();
            w.Soak();
        }

        struct Slot { public Renderer r; public int index; public Color color; public float smooth; }
        readonly List<Slot> slots = new List<Slot>();
        MaterialPropertyBlock block;
        float wetUntil, nextAt;

        void Soak()
        {
            // The horse's face now keeps the wet coat (B1004): darker, glossier, mane and tail too, drying over minutes.
            var face = GetComponent<RanchHorseFace>();
            if (face != null) { face.Soak(); enabled = false; return; }
            if (slots.Count == 0) Gather();
            wetUntil = Time.time + DrySeconds;
            nextAt = 0f;
            enabled = true;
        }

        void Gather()
        {
            // A wash rinses off sweat (B784) first, so the dry coat it goes back to is the clean one.
            var face = GetComponent<Ranch.RanchHorseFace>();
            if (face != null) face.RinseSweat();
            block = new MaterialPropertyBlock();
            foreach (var r in GetComponentsInChildren<Renderer>(true))
            {
                var mats = r.sharedMaterials;
                for (int i = 0; i < mats.Length; i++)
                {
                    var m = mats[i];
                    if (m == null) continue;
                    string n = m.name.ToLowerInvariant();
                    if (!n.Contains("coat") && !n.Contains("hair")) continue;
                    r.GetPropertyBlock(block, i);
                    Color c = block.isEmpty || !block.HasColor("_BaseColor")
                        ? (m.HasProperty("_BaseColor") ? m.GetColor("_BaseColor") : Color.white)
                        : block.GetColor("_BaseColor");
                    float sm = m.HasProperty("_Smoothness") ? m.GetFloat("_Smoothness") : 0.3f;
                    slots.Add(new Slot { r = r, index = i, color = c, smooth = sm });
                }
            }
        }

        void Update()
        {
            if (Time.time < nextAt) return;
            nextAt = Time.time + 0.25f;
            float wet = Mathf.Clamp01((wetUntil - Time.time) / DrySeconds);
            wet = wet * wet * (3f - 2f * wet);                        // dries slowly at first, then quicker
            foreach (var s in slots)
            {
                if (s.r == null) continue;
                s.r.GetPropertyBlock(block, s.index);
                Color c = s.color * Mathf.Lerp(1f, WetDarken, wet);
                c.a = s.color.a;
                block.SetColor("_BaseColor", c);
                block.SetFloat("_Smoothness", Mathf.Lerp(s.smooth, Mathf.Max(s.smooth, WetSmooth), wet));
                s.r.SetPropertyBlock(block, s.index);
            }
            if (wet <= 0f)
            {
                slots.Clear();                                         // dry: values are back; gather fresh next wash
                enabled = false;
            }
        }
    }
}
