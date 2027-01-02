using System.Collections.Generic;
using UnityEngine;

namespace World.EditorTools
{
    /// <summary>What stands around a pond or a river, for the water to mirror (B1984, build 3770: still water was one gray
    /// sheet, or mirrored trees that were not there). For a point on the water: how high above the horizon the treetops
    /// reach in eight directions, and how high the bare land reaches in four, as the sine of the angle. The water's
    /// mesh carries them and World/Water draws the mirrored bank from them, so no second picture of the world is needed.</summary>
    static class WorldSkyline
    {
        const float Cell = 4f;
        static float[] tops;            // the height of the canopy in each cell, 0 where no tree stands
        static int n;
        static float half;

        /// <summary>Lays the crowns of all trees (x, z, kind, scale, turn) on a 4 m grid.</summary>
        public static void Plant(float[] trees, GameObject[] kinds, float worldHalf)
        {
            half = worldHalf;
            n = Mathf.CeilToInt(2f * half / Cell);
            tops = new float[n * n];
            var tall = new float[kinds.Length];
            for (int k = 0; k < kinds.Length; k++) tall[k] = TallOf(kinds[k]);
            for (int k = 0; k + 4 < trees.Length; k += 5)
            {
                int kind = (int)trees[k + 2];
                if (kind < 0 || kind >= kinds.Length || trees[k + 3] < 0.2f) continue;          // not the bushes
                float high = tall[kind] * trees[k + 3], wide = Mathf.Min(high * 0.3f, 6f);
                if (high < 2f) continue;
                float top = WorldBuilder.GroundAt(trees[k], trees[k + 1]) + high * 0.92f;
                int c0 = At(trees[k] - wide), c1 = At(trees[k] + wide), r0 = At(trees[k + 1] - wide), r1 = At(trees[k + 1] + wide);
                for (int r = r0; r <= r1; r++)
                    for (int c = c0; c <= c1; c++)
                        if (tops[r * n + c] == 0f || tops[r * n + c] < top) tops[r * n + c] = top;
            }
        }

        public static void Clear() { tops = null; }

        static int At(float x) => Mathf.Clamp((int)((x + half) / Cell), 0, n - 1);

        static float TallOf(GameObject kind)
        {
            float top = 0f;
            foreach (var mf in kind.GetComponentsInChildren<MeshFilter>(true))
            {
                if (mf.sharedMesh == null) continue;
                var b = mf.sharedMesh.bounds;
                for (int k = 0; k < 8; k++)
                    top = Mathf.Max(top, mf.transform.TransformPoint(b.center + Vector3.Scale(b.extents, new Vector3((k & 1) * 2 - 1, (k & 2) - 1, (k & 4) / 2 - 1))).y);
            }
            return top;
        }

        /// <summary>The treetops in eight directions, every 45 degrees from north (+z) by way of east (+x), in two fours, and
        /// the land in four, every 90 degrees.</summary>
        public static void Around(Vector3 at, out Vector4 trees, out Vector4 treesBack, out Vector4 land)
        {
            trees = treesBack = land = Vector4.zero;
            if (tops == null) return;
            for (int way = 0; way < 8; way++)
            {
                float tree = 0f, hill = 0f;
                for (int q = -1; q <= 1; q++)                       // three looks to each direction, averaged
                {
                    float a = (way * 45f + q * 15f) * Mathf.Deg2Rad, sx = Mathf.Sin(a), sz = Mathf.Cos(a), best = 0f, rise = 0f;
                    for (float d = 5f; d < 330f; d *= 1.16f)
                    {
                        float x = at.x + sx * d, z = at.z + sz * d;
                        float up = WorldBuilder.GroundAt(x, z) + 0.3f - at.y;
                        if (up > 0f) rise = Mathf.Max(rise, up / Mathf.Sqrt(d * d + up * up));
                        float crown = tops[At(z) * n + At(x)] - at.y;
                        if (crown > 0f) best = Mathf.Max(best, crown / Mathf.Sqrt(d * d + crown * crown));
                    }
                    tree += Mathf.Max(best, rise) / 3f;
                    hill += rise / 3f;
                }
                if (way < 4) trees[way] = tree; else treesBack[way - 4] = tree;
                if (way % 2 == 0) land[way / 2] = hill;
            }
        }
    }
}
