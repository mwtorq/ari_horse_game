using UnityEngine;

namespace People
{
    /// <summary>
    /// User, Dec 31, 2026: "Danny walking into back wall", then "Apply to everyone?". A sphere cast misses anything the
    /// sphere already touches where it starts, so a body that had come within its own width of a wall saw open space
    /// and walked on into it. Every mover that checks the way ahead with a cast also asks this: is something solid
    /// touching the front of the body right now? Used by PersonWander (townsfolk, hired hands, farm people), RanchHorse
    /// (loose and wild horses) and MerWander (merfolk). The same on iOS, Android and Windows.
    /// </summary>
    public static class BodyAhead
    {
        static readonly Collider[] Near = new Collider[16];

        /// <summary>True when a solid (not the mover itself, not terrain, not a trigger) touches a ball of radius r
        /// just ahead of at, on the side the mover is heading.</summary>
        public static bool Touching(Vector3 at, Vector3 dir, float r, Transform self, float reach = 0.3f, int mask = ~0)
        {
            dir.y = 0f;
            if (dir.sqrMagnitude < 1e-6f) return false;
            dir.Normalize();
            Vector3 ahead = at + dir * reach;
            int m = Physics.OverlapSphereNonAlloc(ahead, r, Near, mask, QueryTriggerInteraction.Ignore);
            for (int i = 0; i < m; i++)
            {
                var c = Near[i];
                if (c == null || c is TerrainCollider || (self != null && c.transform.IsChildOf(self))) continue;
                Vector3 to = c.ClosestPoint(ahead) - at; to.y = 0f;
                if (Vector3.Dot(to, dir) > 0f) return true;
            }
            return false;
        }
    }
}
