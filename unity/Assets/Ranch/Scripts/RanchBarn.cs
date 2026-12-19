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

        public Vector3 DoorOutside => transform.TransformPoint(doorOutside);
    }
}
