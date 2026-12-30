using System.Collections.Generic;
using UnityEngine;

namespace World
{
    /// <summary>
    /// The walls of a walk-in building (a home, a shop, a hotel), as lines down their middles (B1937; user, Dec 29, 2026:
    /// "Walls not solid"). WorldTown writes them from the same boxes that make the walls solid. Economy.ClosedDoors asks
    /// Crossed for every step you or your horse take and takes back one that went through a wall, so a wall holds even where its
    /// solid shape fails. Doorways are the gaps between the lines.
    /// </summary>
    public class SolidWalls : MonoBehaviour
    {
        /// <summary>Six numbers a wall, in this object's own space: the two ends of its middle line (x, z, x, z), then its
        /// bottom and its top.</summary>
        public float[] walls;
        /// <summary>How far from this object any of its walls reaches, in meters.</summary>
        public float reach = 12f;

        static readonly List<SolidWalls> all = new List<SolidWalls>();
        void OnEnable() { all.Add(this); }
        void OnDisable() { all.Remove(this); }

        /// <summary>True when the way from a to b (feet) goes through the middle of a wall of any building.</summary>
        public static bool Crossed(Vector3 a, Vector3 b, out string where)
        {
            where = null;
            for (int i = 0; i < all.Count; i++)
            {
                var s = all[i];
                float r = s.reach + 1f;
                if ((b - s.transform.position).sqrMagnitude > r * r) continue;
                if (s.Crosses(a, b) < 0) continue;
                where = s.transform.parent != null ? s.transform.parent.name : s.name;
                return true;
            }
            return false;
        }

        /// <summary>The wall this way goes through, or -1.</summary>
        public int Crosses(Vector3 a, Vector3 b)
        {
            if (walls == null) return -1;
            Vector3 la = transform.InverseTransformPoint(a + Vector3.up), lb = transform.InverseTransformPoint(b + Vector3.up);
            for (int i = 0; i + 5 < walls.Length; i += 6)
            {
                if (la.y < walls[i + 4] || la.y > walls[i + 5] || lb.y < walls[i + 4] || lb.y > walls[i + 5]) continue;
                if (Cut(la.x, la.z, lb.x, lb.z, walls[i], walls[i + 1], walls[i + 2], walls[i + 3])) return i / 6;
            }
            return -1;
        }

        static float Side(float ax, float az, float bx, float bz, float px, float pz) => (bx - ax) * (pz - az) - (bz - az) * (px - ax);

        /// <summary>True when the line from a to b and the line from p to q cut each other.</summary>
        static bool Cut(float ax, float az, float bx, float bz, float px, float pz, float qx, float qz)
        {
            float d1 = Side(px, pz, qx, qz, ax, az), d2 = Side(px, pz, qx, qz, bx, bz);
            if (d1 * d2 >= 0f) return false;
            float d3 = Side(ax, az, bx, bz, px, pz), d4 = Side(ax, az, bx, bz, qx, qz);
            return d3 * d4 < 0f;
        }
    }
}
