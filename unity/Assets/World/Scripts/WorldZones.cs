using UnityEngine;

namespace World
{
    /// <summary>
    /// Where the establishments and roads are, for systems that must keep clear of them (wild herds, B156).
    /// Filled in by the world builder; <see cref="WildOk"/> is safe to call before or without it.
    /// </summary>
    public class WorldZones : MonoBehaviour
    {
        [Tooltip("x, z = center; y = radius (m) of each town, farm, venue, mine, cave and city pad")]
        public Vector3[] places = new Vector3[0];
        [Tooltip("Road and lane polylines, all points in one list (x, z)")]
        public Vector2[] roadPoints = new Vector2[0];
        [Tooltip("Index of each polyline's first point in roadPoints")]
        public int[] roadStarts = new int[0];
        public float placeMargin = 60f;
        public float roadMargin = 16f;
        public float minGroundHeight = 1.5f;       // above sea level (0): keeps herds off beaches and out of water

        static WorldZones instance;

        /// <summary>False in or near the town, farms, venues and shops, on or beside roads, and in or by water.</summary>
        public static bool WildOk(Vector3 worldPos)
        {
            if (instance == null) instance = FindFirstObjectByType<WorldZones>();
            var z = instance;
            float margin = z != null ? z.placeMargin : 60f;
            float minY = z != null ? z.minGroundHeight : 1.5f;

            foreach (var t in Terrain.activeTerrains)
            {
                if (t == null || t.terrainData == null) continue;
                Vector3 o = t.transform.position, s = t.terrainData.size;
                if (worldPos.x < o.x || worldPos.z < o.z || worldPos.x > o.x + s.x || worldPos.z > o.z + s.z) continue;
                if (t.SampleHeight(worldPos) + o.y < minY) return false;
                break;
            }
            if (z == null) return true;

            for (int i = 0; i < z.places.Length; i++)
            {
                float dx = worldPos.x - z.places[i].x, dz = worldPos.z - z.places[i].z, r = z.places[i].y + margin;
                if (dx * dx + dz * dz < r * r) return false;
            }
            var p = new Vector2(worldPos.x, worldPos.z);
            float rm2 = z.roadMargin * z.roadMargin;
            for (int k = 0; k < z.roadStarts.Length; k++)
            {
                int a = z.roadStarts[k], b = k + 1 < z.roadStarts.Length ? z.roadStarts[k + 1] : z.roadPoints.Length;
                for (int i = a; i + 1 < b; i++)
                {
                    Vector2 s0 = z.roadPoints[i], d = z.roadPoints[i + 1] - s0;
                    float len2 = d.sqrMagnitude;
                    float t = len2 > 1e-6f ? Mathf.Clamp01(Vector2.Dot(p - s0, d) / len2) : 0f;
                    if ((p - (s0 + d * t)).sqrMagnitude < rm2) return false;
                }
            }
            return true;
        }
    }
}
