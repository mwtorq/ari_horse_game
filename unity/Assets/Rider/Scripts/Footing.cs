using System.Collections.Generic;
using UnityEngine;

namespace Rider
{
    /// <summary>
    /// What is underfoot, for grip (user, Dec 25: "icy textures should be slippery"; B1221). Ice is any surface
    /// drawn with an ice material: the frozen lake on the tundra and the ponds while they are frozen in winter
    /// (World.WorldIce gives them a sheet to stand on). On ice a walker and a horse pick up speed and stop slowly,
    /// and keep sliding the way they were going when they turn.
    /// </summary>
    public static class Footing
    {
        /// <summary>How much of the normal grip is left on ice (1 is ordinary ground).</summary>
        public const float IceGrip = 0.16f;

        static readonly RaycastHit[] hits = new RaycastHit[8];
        static readonly Dictionary<int, Renderer[]> drawn = new Dictionary<int, Renderer[]>();

        /// <summary>True when the first surface under the feet (not part of <paramref name="self"/>) is ice.</summary>
        public static bool OnIce(Vector3 feet, Transform self)
        {
            // The City Ice Rink is one model, so its paving and its hut counted as ice too: ask the rink itself (B1808).
            var rink = global::World.WorldRink.Near(feet);
            if (rink != null) return rink.OnIce(feet);
            int n = Physics.RaycastNonAlloc(feet + Vector3.up * 0.5f, Vector3.down, hits, 1.3f, ~0, QueryTriggerInteraction.Ignore);
            Collider best = null;
            float near = float.MaxValue;
            for (int i = 0; i < n; i++)
            {
                var c = hits[i].collider;
                if (c == null || (self != null && c.transform.IsChildOf(self))) continue;
                if (hits[i].distance < near) { near = hits[i].distance; best = c; }
            }
            return best != null && IsIce(best);
        }

        /// <summary>Grip under the feet: 1 on ordinary ground, IceGrip on ice.</summary>
        public static float Grip(Vector3 feet, Transform self) => OnIce(feet, self) ? IceGrip : 1f;

        static bool IsIce(Collider c)
        {
            if (c is TerrainCollider) return false;
            int id = c.GetInstanceID();
            if (!drawn.TryGetValue(id, out var rs))
            {
                // The collider's own renderer, else the model's (a prop's collider can sit on its root or a child).
                var r = c.GetComponent<Renderer>();
                rs = r != null ? new[] { r } : c.GetComponentsInChildren<Renderer>(true);
                if (rs.Length == 0 && c.transform.parent != null) rs = c.transform.parent.GetComponentsInChildren<Renderer>(true);
                if (rs.Length > 4) rs = new Renderer[0];          // a whole building: never a sheet of ice
                drawn[id] = rs;
            }
            foreach (var r in rs)
            {
                if (r == null) continue;
                foreach (var m in r.sharedMaterials)           // read every time: a pond swaps to ice in winter
                    if (m != null && IceName(m.name)) return true;
            }
            return false;
        }

        // "t_ice", "Ice", "pond_ice (Instance)": the word ice on its own, not inside "office" or "slice".
        static bool IceName(string name)
        {
            int i = name.IndexOf("ice", System.StringComparison.OrdinalIgnoreCase);
            while (i >= 0)
            {
                bool before = i == 0 || !char.IsLetter(name[i - 1]);
                bool after = i + 3 >= name.Length || !char.IsLetter(name[i + 3]);
                if (before && after) return true;
                i = name.IndexOf("ice", i + 3, System.StringComparison.OrdinalIgnoreCase);
            }
            return false;
        }
    }
}
