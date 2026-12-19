using UnityEngine;

namespace Ranch
{
    /// <summary>A stall in the barn. A horse left in it (ride in, get off) takes it as its own and is found
    /// there at the start of later games.</summary>
    public class RanchStall : MonoBehaviour
    {
        public int number = 1;

        static RanchStall[] all;

        public static RanchStall[] All()
        {
            if (all == null || all.Length == 0 || all[0] == null) all = FindObjectsByType<RanchStall>(FindObjectsSortMode.None);
            return all;
        }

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
