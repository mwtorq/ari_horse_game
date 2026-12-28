using System.Collections.Generic;
using UnityEngine;

namespace World
{
    /// <summary>
    /// The water of a swimming pool (user, Dec 27, 2026, B1809: "city pool - can't go down slide properly, walking on water"). It
    /// lies in a real basin with a floor and walls; the water itself is not solid. <see cref="WorldSea"/> asks here first, so
    /// wading, swimming, splashes, the ladder and the dive off the board all work as in a lake. The numbers come from
    /// Tools/world/build_landmarks.py (landmarks.json "poolsFlat") through WorldTown.AddWater.
    /// </summary>
    [ExecuteAlways]
    public class WorldPool : MonoBehaviour
    {
        /// <summary>The water's floor plan in this object's own space: least x and z, most x and z.</summary>
        public Vector4 plan;
        /// <summary>Height of the surface in this object's own space.</summary>
        public float surface;
        /// <summary>The floor: depth y at x and depth w at z (all along x), evenly between them and level past them.</summary>
        public Vector4 bed;

        static readonly List<WorldPool> all = new List<WorldPool>();
        void OnEnable() { all.Add(this); }
        void OnDisable() { all.Remove(this); }

        bool Over(Vector3 local) => local.x >= plan.x && local.x <= plan.z && local.z >= plan.y && local.z <= plan.w;

        float DepthAt(float x) => Mathf.Lerp(bed.y, bed.w, Mathf.InverseLerp(bed.x, bed.z, x));

        /// <summary>The pool a spot is in or just over: the height of its water and how deep it is there.</summary>
        public static WorldPool At(Vector3 spot, out float top, out float depth)
        {
            foreach (var p in all)
            {
                if (p == null) continue;
                Vector3 local = p.transform.InverseTransformPoint(spot);
                if (!p.Over(local)) continue;
                depth = p.DepthAt(local.x);
                if (local.y < p.surface - depth - 1f || local.y > p.surface + 5f) continue;
                top = p.transform.TransformPoint(new Vector3(local.x, p.surface, local.z)).y;
                return p;
            }
            top = depth = 0f;
            return null;
        }

        /// <summary>From the water, the deck past the edge you push toward: a step up and out. False when it is not near.</summary>
        public static bool Edge(Vector3 from, Vector3 dir, float reach, out Vector3 deck)
        {
            deck = from;
            if (At(from, out float top, out _) == null) return false;
            dir.y = 0f;
            if (dir.sqrMagnitude < 1e-4f) return false;
            dir.Normalize();
            for (float s = 0.2f; s <= reach; s += 0.1f)
            {
                if (At(from + dir * s, out _, out _) != null) continue;
                Vector3 over = from + dir * (s + 0.4f);
                over.y = top + 1.9f;
                if (!Physics.Raycast(over, Vector3.down, out RaycastHit hit, 2.2f, ~0, QueryTriggerInteraction.Ignore)) return false;
                if (hit.point.y > top + 0.6f) return false;                  // a starting block, a post: not a place to stand
                deck = hit.point + Vector3.up * 0.05f;
                return true;
            }
            return false;
        }
    }
}
