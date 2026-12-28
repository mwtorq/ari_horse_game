using System;
using System.Reflection;
using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// How deep the sea is over the ground at a spot, asked of the world map through World.WorldSea.DepthAt(Vector3)
    /// when that exists (0 on land, and on the ranch-only scene). Walkers and horses wade from WadeDepth, slowing
    /// down, and swim from SwimDepth: they float at the surface and no longer follow the sea bed.
    /// </summary>
    public static class RanchWater
    {
        public static float WadeDepth = 0.35f;
        public static float SwimDepth = 1.25f;
        public const float WadeSlow = 0.55f;
        public const float SwimSpeed = 2.4f;

        static bool looked;
        static Func<Vector3, float> depthAt;
        static Func<Vector3, float> surfaceAt;

        public static float Depth(Vector3 p)
        {
            if (!looked) Look();
            if (depthAt != null)
            {
                try { return depthAt(p); }
                catch (Exception) { depthAt = null; }
            }
            // Without the world's own answer: the sea is at height 0, so the depth is how far the ground is below it.
            return Land(p.x, p.z, out float y) ? Mathf.Max(0f, -y) : 0f;
        }

        /// <summary>
        /// Depth for someone at or near the surface. The world reports no water over the hidden sea city (so people
        /// can walk in it), which made a surface swimmer drop to its floor; near the surface the sea bed counts.
        /// </summary>
        public static float SurfaceDepth(Vector3 p)
        {
            // Rivers, creeks, ponds and lakes inland lie above the sea, so their depth was never asked for and a
            // walker or a horse went straight across them as if on dry land (user, Dec 25: "walking on water should
            // not be allowed"; B1222). Feet at or over the water's own surface stand on a bridge, a bank or the ice of
            // a frozen pond; below it they wade, and deeper still they swim at that surface.
            float surf = Surface(p);
            if (surf > 0.3f) return p.y > surf - 0.05f ? 0f : Depth(p);
            // Feet clear of the sea (a pier deck, a bridge): no water to wade in, whatever lies under the boards.
            if (p.y > 0.25f) return 0f;
            float d = Depth(p);
            if (d > 0f || p.y > 1f || p.y < -CityRoof) return d;
            return Land(p.x, p.z, out float y) && y < -SwimDepth - 0.5f ? -y : d;
        }

        /// <summary>Height of the water's surface at a spot: a river's, a creek's or a pond's where one is, else the
        /// sea's (0). Swimmers float at it.</summary>
        public static float Surface(Vector3 p)
        {
            if (!looked) Look();
            if (surfaceAt != null)
            {
                try { return surfaceAt(p); }
                catch (Exception) { surfaceAt = null; }
            }
            return 0f;
        }

        /// <summary>True under the open sea: the terrain here lies below the sea (not a cave under a hill).</summary>
        public static bool SeaBed(Vector3 p) => Land(p.x, p.z, out float y) && y < -2f;

        /// <summary>Over the hidden sea city, down to here a swimmer is in the open sea; below it they are in the city,
        /// where the world reports no water so people can walk.</summary>
        const float CityRoof = 18f;

        /// <summary>How fast a diver in fins swims under the surface (B1524).</summary>
        // User, Dec 26: "need to be able to swim faster underwater" (B1573; it was 3.6 with fins and 2.4 without).
        public const float FinSpeed = 7f;            // under water with the scuba set: as fast as a run
        public const float UnderSpeed = 5f;          // under water without it, in the sea city
        public const float DiveSpeed = 4f;           // the Dive and Up buttons

        /// <summary>Height of the terrain under a point; false where there is none.</summary>
        static bool Land(float x, float z, out float y)
        {
            y = 0f;
            var hits = Physics.RaycastAll(new Vector3(x, 600f, z), Vector3.down, 1200f, ~0, QueryTriggerInteraction.Ignore);
            bool found = false;
            foreach (var h in hits)
                if (h.collider is TerrainCollider && (!found || h.point.y > y)) { y = h.point.y; found = true; }
            return found;
        }

        /// <summary>1 on land, easing down to WadeSlow as the water gets to swimming depth.</summary>
        public static float Slow(float depth)
        {
            return depth <= WadeDepth ? 1f : Mathf.Lerp(1f, WadeSlow, Mathf.InverseLerp(WadeDepth, SwimDepth, depth));
        }

        /// <summary>
        /// The nearest dry ground to a spot in the water, a few steps in from the water's edge (B236: "need a
        /// button to exit water"). Looks outward in rings; false when there is no land within reach.
        /// </summary>
        public static bool Shore(Vector3 from, out Vector3 shore)
        {
            shore = from;
            float s0 = Mathf.Max(0f, Surface(from));             // inland water stands above the sea (B1222)
            for (float r = 3f; r <= 900f; r += r < 60f ? 3f : 8f)
            {
                int n = r < 30f ? 16 : 32;
                for (int i = 0; i < n; i++)
                {
                    float a = i * Mathf.PI * 2f / n;
                    Vector3 dir = new Vector3(Mathf.Sin(a), 0f, Mathf.Cos(a));
                    Vector3 p = from + dir * r;
                    // dry terrain here and for a few steps beyond, so the spot is on the land and not on the waterline
                    if (!Land(p.x, p.z, out float y0) || y0 < s0 + 0.15f) continue;
                    if (!Land(p.x + dir.x * 2f, p.z + dir.z * 2f, out float y1) || y1 < s0 + 0.3f) continue;
                    if (!Land(p.x + dir.x * 4f, p.z + dir.z * 4f, out float y2) || y2 < s0 + 0.3f) continue;
                    if (Mathf.Abs(y2 - y1) > 2f) continue;                          // a cliff face
                    // the ground height at the very spot (not a guess from its neighbors: a spot set under the
                    // ground falls through it, and the safety net then puts the swimmer back in the water)
                    if (!Land(p.x + dir.x * 3f, p.z + dir.z * 3f, out float y3) || y3 < s0 + 0.15f) continue;
                    shore = new Vector3(p.x + dir.x * 3f, y3 + 0.3f, p.z + dir.z * 3f);
                    return true;
                }
            }
            return false;
        }

        /// <summary>
        /// Dry ground straight ahead of someone at the water's edge, within reach (B325: "you should be able to
        /// just exit on flat sand rather than having to jump out"). Used when a bank stops a walker or a horse that
        /// is pushing toward the shore: they are set on top of the bank.
        /// </summary>
        public static bool ShoreAhead(Vector3 from, Vector3 dir, out Vector3 shore, float reach = 12f, float climb = 6f)
        {
            shore = from;
            dir.y = 0f;
            if (dir.sqrMagnitude < 1e-4f) return false;
            dir.Normalize();
            if (global::World.WorldPool.At(from, out _, out _) != null) return global::World.WorldPool.Edge(from, dir, 1.2f, out shore);     // up on the deck (B1809)
            float s0 = Mathf.Max(0f, Surface(from));             // inland water stands above the sea (B1222)
            for (float d = 1f; d <= reach; d += 1f)
            {
                Vector3 p = from + dir * d;
                if (!Land(p.x, p.z, out float y0) || y0 < s0 + 0.1f) continue;
                if (!Land(p.x + dir.x * 1.5f, p.z + dir.z * 1.5f, out float y1) || y1 < s0 + 0.1f) continue;
                if (y0 - from.y > climb || Mathf.Abs(y1 - y0) > 2.5f) return false;       // a cliff, not a bank
                if (!Land(p.x + dir.x * 0.75f, p.z + dir.z * 0.75f, out float y2) || y2 < s0 + 0.1f) continue;
                shore = new Vector3(p.x + dir.x * 0.75f, y2 + 0.3f, p.z + dir.z * 0.75f);
                return true;
            }
            return false;
        }

        static void Look()
        {
            looked = true;
            try
            {
                foreach (var asm in AppDomain.CurrentDomain.GetAssemblies())
                {
                    var t = asm.GetType("World.WorldSea");
                    if (t == null) continue;
                    var m = t.GetMethod("DepthAt", BindingFlags.Public | BindingFlags.Static, null, new[] { typeof(Vector3) }, null);
                    if (m != null && m.ReturnType == typeof(float))
                        depthAt = (Func<Vector3, float>)Delegate.CreateDelegate(typeof(Func<Vector3, float>), m);
                    var sm = t.GetMethod("SurfaceAt", BindingFlags.Public | BindingFlags.Static, null, new[] { typeof(Vector3) }, null);
                    if (sm != null && sm.ReturnType == typeof(float))
                        surfaceAt = (Func<Vector3, float>)Delegate.CreateDelegate(typeof(Func<Vector3, float>), sm);
                    WadeDepth = Number(t, "WadeDepth", WadeDepth);
                    SwimDepth = Mathf.Max(WadeDepth + 0.1f, Number(t, "SwimDepth", SwimDepth));
                    break;
                }
            }
            catch (Exception e) { Debug.LogWarning("[Ranch] sea depth hook not used: " + e.Message); depthAt = null; surfaceAt = null; }
        }

        static float Number(Type t, string name, float fallback)
        {
            var f = t.GetField(name, BindingFlags.Public | BindingFlags.Static);
            if (f == null) return fallback;
            object v = f.IsLiteral ? f.GetRawConstantValue() : f.GetValue(null);
            return v is float x ? x : fallback;
        }
    }
}
