using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Jobs
{
    /// <summary>
    /// The farrier's horse gives you his front hoof (B1984, build 3757: you crouched by a Clydesdale standing square, so
    /// the hoof work read as sitting on air). While you work on a hoof, the front leg nearest you folds at the knee, the
    /// cannon back and up, and the pastern bends so the sole faces up into your hands, as a horse holds it for a farrier.
    /// Works on both horse rigs: the knee is the leg bone nearest a quarter of the horse's height above its hoof.
    /// Runs after the walk clips and RanchHoofIK (order 100) have posed the legs.
    /// </summary>
    [DefaultExecutionOrder(130)]
    public class HoofHeld : MonoBehaviour
    {
        Transform knee, fetlock;
        Vector3 from;
        bool on;
        float weight;

        /// <summary>Starts or ends holding up the front hoof of this horse nearest to where you stand.</summary>
        public static void Hold(GameObject horse, Vector3 you, bool hold)
        {
            if (horse == null) return;
            var h = horse.GetComponent<HoofHeld>();
            if (h == null) { if (!hold) return; h = horse.AddComponent<HoofHeld>(); }
            if (hold && (!h.on || (h.from - you).sqrMagnitude > 1f)) h.Find(you);
            h.from = you;
            h.on = hold;
        }

        /// <summary>For the build's stills, which do not run the game loop: the hoof held up at once.</summary>
        public static bool PoseNow(GameObject horse, Vector3 you)
        {
            if (horse == null) return false;
            var h = horse.GetComponent<HoofHeld>();
            if (h == null) h = horse.AddComponent<HoofHeld>();                  // not "??": in the editor a missing component is not a true null
            h.Find(you);
            if (h.knee == null) return false;
            h.Bend(1f);
            return true;
        }

        void Find(Vector3 you)
        {
            knee = fetlock = null;
            float tall = 0f;
            foreach (var r in GetComponentsInChildren<Renderer>()) tall = Mathf.Max(tall, r.bounds.max.y - transform.position.y);
            if (tall <= 0.2f) tall = 1.9f;
            Transform best = null;
            float bd = float.MaxValue;
            foreach (var t in GetComponentsInChildren<Transform>())
            {
                if (!RanchHoofIK.IsHoof(t, out bool front, out _) || !front) continue;
                float d = (t.position - you).sqrMagnitude;
                if (d < bd) { bd = d; best = t; }
            }
            if (best == null) { Debug.Log("[Jobs] hoof held: no front hoof found"); return; }
            // Up the leg: the bone nearest the knee's height, and the one under it for the fetlock.
            var chain = new List<Transform>();
            for (var t = best; t != null && t != transform && chain.Count < 6; t = t.parent) chain.Add(t);
            float want = tall * 0.25f, kd = float.MaxValue;
            int k = -1;
            for (int i = 1; i < chain.Count; i++)
            {
                float up = chain[i].position.y - best.position.y, d = Mathf.Abs(up - want);
                if (d < kd) { kd = d; k = i; }
            }
            if (k < 1) return;
            knee = chain[k];
            fetlock = k >= 2 && chain[k - 1].position.y - best.position.y > 0.08f ? chain[k - 1] : best;
            Debug.Log($"[Jobs] hoof held: knee {knee.name}, fetlock {fetlock.name}, hoof {best.name}");
        }

        void LateUpdate()
        {
            weight = Mathf.MoveTowards(weight, on ? 1f : 0f, Time.deltaTime * 2.5f);
            if (weight <= 0f) return;
            if (knee != null) Bend(Mathf.SmoothStep(0f, 1f, weight));
        }

        void Bend(float w)
        {
            // Folded backward about the horse's own side axis: the hoof swings toward the tail and up.
            Vector3 side = transform.right;
            knee.rotation = Quaternion.AngleAxis(100f * w, side) * knee.rotation;
            if (fetlock != null && fetlock != knee) fetlock.rotation = Quaternion.AngleAxis(40f * w, side) * fetlock.rotation;
        }
    }
}
