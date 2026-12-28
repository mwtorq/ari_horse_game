using System.Collections.Generic;
using UnityEngine;

namespace World
{
    /// <summary>A skating rink (user, Dec 27, 2026, B1808: "at ice rink, you can't rent skates"): where its ice is, the counter that
    /// rents skates, and the skate itself. The renting and the skating are in Ranch.RanchPlayer (RanchPlayer.Skate.cs). The numbers
    /// come from Tools/world/build_landmarks.py (landmarks.json "rinkFlat") through WorldTown.AddWater.</summary>
    [ExecuteAlways]
    public class WorldRink : MonoBehaviour
    {
        /// <summary>The middle of the ice in this object's own space; the ice is a straight piece with a half circle at each end, along x.</summary>
        public Vector3 middle;
        public float halfStraight, endRadius;
        /// <summary>Where a customer stands at the skate counter, on the floor.</summary>
        public Vector3 counter;
        /// <summary>One skate, switched off: a copy goes on each foot.</summary>
        public GameObject skate;
        /// <summary>The rink's grounds: half its width and depth.</summary>
        public Vector2 grounds = new Vector2(30f, 24f);

        static readonly List<WorldRink> all = new List<WorldRink>();
        void OnEnable() { all.Add(this); }
        void OnDisable() { all.Remove(this); }

        /// <summary>The rink whose grounds a spot is on, or null.</summary>
        public static WorldRink Near(Vector3 spot)
        {
            foreach (var r in all)
            {
                if (r == null) continue;
                Vector3 p = r.transform.InverseTransformPoint(spot);
                if (Mathf.Abs(p.x) < r.grounds.x && Mathf.Abs(p.z) < r.grounds.y && p.y > -2f && p.y < 8f) return r;
            }
            return null;
        }

        /// <summary>On the ice, not on the paving round it or the floor of the hut.</summary>
        public bool OnIce(Vector3 spot)
        {
            Vector3 p = transform.InverseTransformPoint(spot) - middle;
            float past = Mathf.Max(0f, Mathf.Abs(p.x) - halfStraight);
            return p.y > -0.5f && p.y < 3f && past * past + p.z * p.z < endRadius * endRadius;
        }

        public bool AtCounter(Vector3 spot, float reach = 2.6f)
        {
            Vector3 p = transform.InverseTransformPoint(spot) - counter;
            return Mathf.Abs(p.y) < 1.2f && p.x * p.x + p.z * p.z < reach * reach;
        }
    }
}
