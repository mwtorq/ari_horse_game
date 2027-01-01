using System.Collections.Generic;
using UnityEngine;

namespace World
{
    /// <summary>A water slide you ride down sitting (B1809): the line along the bottom of its flume from the top to the water, in
    /// this object's own space (landmarks.json "slideFlat"). Ranch.RanchPlayer (RanchPlayer.Slide.cs) takes the player down it.</summary>
    [ExecuteAlways]
    public class WorldSlide : MonoBehaviour
    {
        public Vector3[] path = new Vector3[0];

        static readonly List<WorldSlide> all = new List<WorldSlide>();
        public static IReadOnlyList<WorldSlide> All => all;
        void OnEnable() { all.Add(this); length = 0f; }
        void OnDisable() { all.Remove(this); }

        float length;

        public float Length
        {
            get
            {
                if (length <= 0f) for (int i = 1; i < path.Length; i++) length += Vector3.Distance(path[i - 1], path[i]);
                return length;
            }
        }

        public Vector3 Top => transform.TransformPoint(path[0]);

        /// <summary>Whether a spot is on a slide: in its flume or on its rim (within `half` meters of the line down it,
        /// seen from above, and no more than a little under it or 1.5 m over it), or on the platform at its top. Pets
        /// and people walking about keep off (B2021: dogs stood on the City Pool's flume); only the player rides it.</summary>
        public static bool On(Vector3 spot, float half = 0.75f)
        {
            foreach (var s in all)
            {
                if (s == null || s.path == null || s.path.Length < 2) continue;
                Vector3 top = s.Top;
                if (new Vector2(spot.x - top.x, spot.z - top.z).sqrMagnitude < 1.6f * 1.6f && spot.y > top.y - 1.2f && spot.y < top.y + 1.5f) return true;
                for (int i = 1; i < s.path.Length; i++)
                {
                    Vector3 a = s.transform.TransformPoint(s.path[i - 1]), b = s.transform.TransformPoint(s.path[i]);
                    Vector2 ab = new Vector2(b.x - a.x, b.z - a.z), ap = new Vector2(spot.x - a.x, spot.z - a.z);
                    float t = ab.sqrMagnitude > 1e-6f ? Mathf.Clamp01(Vector2.Dot(ap, ab) / ab.sqrMagnitude) : 0f;
                    if ((ap - ab * t).sqrMagnitude > half * half) continue;
                    float y = Mathf.Lerp(a.y, b.y, t);
                    if (spot.y > y - 0.35f && spot.y < y + 1.5f) return true;
                }
            }
            return false;
        }

        /// <summary>The spot `along` meters down the slide, and the way it goes there.</summary>
        public Vector3 At(float along, out Vector3 way)
        {
            int i = 1;
            float left = Mathf.Max(0f, along), step = 0f;
            for (; i < path.Length; i++)
            {
                step = Vector3.Distance(path[i - 1], path[i]);
                if (left <= step || i == path.Length - 1) break;
                left -= step;
            }
            float part = Mathf.Clamp01(left / Mathf.Max(step, 1e-4f));
            // The way is eased from piece to piece, so the ride doesn't jerk at the joints.
            Vector3 here = path[i] - path[i - 1], before = i > 1 ? path[i - 1] - path[i - 2] : here, after = i + 1 < path.Length ? path[i + 1] - path[i] : here;
            Vector3 near = part < 0.5f ? Vector3.Lerp(before.normalized, here.normalized, 0.5f + part) : Vector3.Lerp(here.normalized, after.normalized, part - 0.5f);
            way = transform.TransformDirection(near).normalized;
            return transform.TransformPoint(Vector3.Lerp(path[i - 1], path[i], part));
        }
    }
}
