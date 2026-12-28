using UnityEngine;

namespace Ranch
{
    // On foot you stop at a horse's side, chest, neck and head, slide along it, and never push it (B1864).
    public partial class RanchPlayer
    {
        const float GiveWay = 1.2f;       // m/s: how fast a horse that turns or steps into you moves you aside

        /// <summary>Would a body of this radius at this spot stand in a horse's trunk, neck or head?</summary>
        public bool InHorse(Vector3 at, float radius)
        {
            if (horses == null) return false;
            foreach (var h in horses)
                if (h != null && h != mount && h.isActiveAndEnabled && (h.transform.position - at).sqrMagnitude < 16f && h.WayOut(at, radius) != Vector3.zero) return true;
            return false;
        }

        /// <summary>Takes back the part of this frame's step that went into a horse. before is where the step began.</summary>
        void KeepOutOfHorses(Vector3 before, float dt)
        {
            if (horses == null || !body.enabled) return;
            foreach (var h in horses)
            {
                if (h == null || h == mount || !h.isActiveAndEnabled) continue;
                Vector3 gap = h.transform.position - transform.position;
                if (gap.x * gap.x + gap.z * gap.z > 16f) continue;
                h.NoShove(body);
                Vector3 way = h.WayOut(transform.position, body.radius);
                float deep = way.magnitude;
                if (deep < 0.001f) continue;
                // Your own step into it is undone at once; the rest (the horse moved, or you got off beside it) eases
                // out, so nobody is thrown aside.
                float own = Mathf.Max(0f, deep - h.WayOut(before, body.radius).magnitude);
                body.Move(way / deep * Mathf.Min(deep, own + GiveWay * dt));
            }
        }
    }
}
