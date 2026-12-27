using UnityEngine;

namespace Ranch
{
    /// <summary>The ranch's own barn as loose horses see it: a box they are inside or outside of, and the
    /// spot in front of the doorway they pass through to get from one to the other (the trough is indoors).</summary>
    public class RanchBarn : MonoBehaviour
    {
        public static RanchBarn Home { get; private set; }

        /// <summary>Half width and half length of the building, in its own space.</summary>
        public Vector2 half = new Vector2(5.5f, 8f);
        /// <summary>A point on the aisle line a few meters outside the front door, in the barn's own space.</summary>
        public Vector3 doorOutside = new Vector3(0f, 0f, 11f);

        void Awake() { Home = this; }
        void OnDestroy() { if (Home == this) Home = null; }

        public bool Contains(Vector3 world)
        {
            Vector3 p = transform.InverseTransformPoint(world);
            return Mathf.Abs(p.x) < half.x && Mathf.Abs(p.z) < half.y;
        }

        /// <summary>For a loose horse outside: this step without the part that would take it in through the doorway, its nose
        /// included. The barn stands open to the pasture, so a horse coming round in a wide arc walked in at the door
        /// (user, Dec 27, 2026: "when you let out horses, they should not be able to come back into barn on their own").</summary>
        public Vector3 KeepOut(Vector3 from, Vector3 step, out bool stopped)
        {
            stopped = false;
            const float Nose = 1.4f;
            Vector3 p = transform.InverseTransformPoint(from), q = transform.InverseTransformPoint(from + step);
            if (Mathf.Abs(p.z) < half.y || Mathf.Abs(q.x) > half.x + 0.5f) return step;          // indoors already, or past the corner
            float line = Mathf.Min(Mathf.Abs(p.z), half.y + Nose);
            if (Mathf.Abs(q.z) >= line) return step;
            stopped = true;
            q.z = Mathf.Sign(p.z) * line;
            Vector3 kept = transform.TransformPoint(q) - from;
            kept.y = step.y;
            return kept;
        }

        public Vector3 DoorOutside => transform.TransformPoint(doorOutside);
    }
}
