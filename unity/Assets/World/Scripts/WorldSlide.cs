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
