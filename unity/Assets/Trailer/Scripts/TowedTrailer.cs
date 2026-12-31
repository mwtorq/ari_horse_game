using UnityEngine;

namespace Trailer
{
    /// <summary>A horse trailer behind a truck that drives itself (city traffic and the rigs on country roads, B1979:
    /// "For horse trailers, incorporate more heavy duty trucks hauling them"). The trailer's own origin is its
    /// coupler, nose along +Z; it stays on the truck's tow ball and its axles follow the coupler's path, so it
    /// swings in behind the truck through a turn like a real one.</summary>
    public class TowedTrailer : MonoBehaviour
    {
        public Transform tow;                // the truck
        public float hitchBack = 3.2f;       // the tow ball, this far behind the truck's origin
        public float axleBack = 3.75f;       // from the coupler back to the middle of the axles
        public float wheelRadius = 0.355f;
        public Transform[] axles = new Transform[0];
        public bool onTerrain;               // country roads rise and fall; city streets are level

        const float MostAngle = 65f;         // never folds further than this against the truck
        Quaternion[] rest;
        Vector3 last;
        float spin;
        bool placed;

        void OnEnable() { placed = false; }

        void LateUpdate() { Follow(); }

        public void Follow()
        {
            if (tow == null) return;
            if (rest == null || rest.Length != axles.Length)
            {
                rest = new Quaternion[axles.Length];
                for (int i = 0; i < axles.Length; i++) rest[i] = axles[i] != null ? axles[i].localRotation : Quaternion.identity;
            }
            Vector3 c = tow.TransformPoint(new Vector3(0f, 0f, -hitchBack));
            Vector3 tf = tow.forward; tf.y = 0f;
            if (tf.sqrMagnitude < 1e-6f) tf = Vector3.forward;
            tf.Normalize();
            Vector3 axle = transform.position - transform.forward * axleBack;
            Vector3 dir = c - axle; dir.y = 0f;
            bool snap = !placed || dir.sqrMagnitude < 1e-4f || (c - last).sqrMagnitude > 25f;
            if (snap) dir = tf;
            dir.Normalize();
            float bend = Vector3.SignedAngle(tf, dir, Vector3.up);
            if (Mathf.Abs(bend) > MostAngle) dir = Quaternion.Euler(0f, Mathf.Sign(bend) * MostAngle, 0f) * tf;
            Vector3 ax = c - dir * axleBack;
            ax.y = onTerrain ? Ground(ax, c.y) : c.y;
            Vector3 f = c - ax;
            if (f.sqrMagnitude < 1e-6f) f = dir;
            transform.SetPositionAndRotation(c, Quaternion.LookRotation(f.normalized, Vector3.up));
            if (placed && !snap)
            {
                Vector3 moved = c - last; moved.y = 0f;
                spin = Mathf.Repeat(spin + Vector3.Dot(moved, dir) / Mathf.Max(0.1f, wheelRadius) * Mathf.Rad2Deg, 360f);
                for (int i = 0; i < axles.Length; i++)
                    if (axles[i] != null) axles[i].localRotation = rest[i] * Quaternion.Euler(spin, 0f, 0f);
            }
            last = c;
            placed = true;
        }

        /// <summary>Height of the land at a spot (the terrain under it), or the fallback off the land.</summary>
        public static float Ground(Vector3 p, float fallback)
        {
            foreach (var t in Terrain.activeTerrains)
            {
                if (t == null || t.terrainData == null) continue;
                Vector3 o = t.transform.position, s = t.terrainData.size;
                if (p.x < o.x || p.z < o.z || p.x > o.x + s.x || p.z > o.z + s.z) continue;
                return t.SampleHeight(p) + o.y;
            }
            return fallback;
        }
    }
}
