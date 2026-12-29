using UnityEngine;

namespace Ranch
{
    /// <summary>A stall in the barn. A horse left in it (ride in, get off) takes it as its own and is found
    /// there at the start of later games.</summary>
    public class RanchStall : MonoBehaviour
    {
        public int number = 1;
        [Tooltip("The wing this stall is in, or none for the barn itself (B1852).")]
        public RanchWing wing;
        [Tooltip("Which way the stall runs on from its gate, seen from inside facing the aisle: 1 to the right, -1 to the left.")]
        public float runs = 1f;
        [Tooltip("From the partition on the gate's side to this marker, meters.")]
        public float middle = 2.2f;

        static RanchStall[] all;

        public static RanchStall[] All()
        {
            if (all == null || all.Length == 0 || all[0] == null) all = FindObjectsByType<RanchStall>(FindObjectsSortMode.None);
            return all;
        }

        /// <summary>The stalls changed (a wing was built): look for them again.</summary>
        public static void Forget() { all = null; }

        // A stall's own measures, the same in the barn and in the wings: "out" counts from the middle of the barn's aisle toward the
        // stall's back wall (the stall fronts are at 2.2, this marker at 3.77), "along" from the partition beside the gate.
        public const float Front = 2.2f, GateAlong = 0.755f;
        const float Marker = 3.77f;
        public Vector3 Place(float outward, float along) => transform.position + transform.forward * (Marker - outward) + transform.right * (runs * (along - middle));
        /// <summary>Where a horse stands in the stall: back from the front, its rump just clear of the back wall, so its head is
        /// behind the boards and the bars and not through them (B1877: "Horse head goes through stall wall").</summary>
        public Vector3 Stand => Place(4.2f, middle);
        public float Out(Vector3 p) => Marker - Vector3.Dot(p - transform.position, transform.forward);
        public float Along(Vector3 p) => middle + runs * Vector3.Dot(p - transform.position, transform.right);
        public bool Holds(Vector3 p) { float o = Out(p), a = Along(p); return o > 1.7f && o < 5.4f && a > 0f && a < 4f && Mathf.Abs(p.y - transform.position.y) < 2.5f; }

        public static RanchStall Numbered(int number)
        {
            foreach (var st in All()) if (st != null && st.number == number) return st;
            return null;
        }

        /// <summary>The stall whose middle is within reach of a point, or null.</summary>
        public static RanchStall Near(Vector3 point, float reach)
        {
            RanchStall best = null;
            foreach (var st in All())
            {
                if (st == null) continue;
                Vector3 d = st.transform.position - point;
                if (Mathf.Abs(d.y) > 2.5f) continue;
                d.y = 0f;
                if (d.magnitude < reach) { reach = d.magnitude; best = st; }
            }
            return best;
        }
    }
}
