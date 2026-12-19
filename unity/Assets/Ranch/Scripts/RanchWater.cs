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
        public const float SwimSpeed = 1.6f;

        static bool looked;
        static Func<Vector3, float> depthAt;

        public static float Depth(Vector3 p)
        {
            if (!looked) Look();
            if (depthAt == null) return 0f;
            try { return depthAt(p); }
            catch (Exception) { depthAt = null; return 0f; }
        }

        /// <summary>1 on land, easing down to WadeSlow as the water gets to swimming depth.</summary>
        public static float Slow(float depth)
        {
            return depth <= WadeDepth ? 1f : Mathf.Lerp(1f, WadeSlow, Mathf.InverseLerp(WadeDepth, SwimDepth, depth));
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
                    WadeDepth = Number(t, "WadeDepth", WadeDepth);
                    SwimDepth = Mathf.Max(WadeDepth + 0.1f, Number(t, "SwimDepth", SwimDepth));
                    break;
                }
            }
            catch (Exception e) { Debug.LogWarning("[Ranch] sea depth hook not used: " + e.Message); depthAt = null; }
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
