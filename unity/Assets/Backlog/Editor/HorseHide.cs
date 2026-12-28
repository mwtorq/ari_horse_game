using System.Collections.Generic;
using UnityEngine;

namespace Ranch.EditorTools
{
    /// <summary>
    /// A horse's skin as triangles, for fitting straps to it at scene build (B1865): how far out it reaches along a line, and
    /// the nearest spot on it. A strap point that takes its bones and its breed shape from the spot under it, between the
    /// three corners of the triangle, moves exactly as the skin there does, on every breed and in every gait.
    /// </summary>
    public class HorseHide
    {
        /// <summary>A place on the skin: the triangle's corners, how much of each, the point and the way out.</summary>
        public struct Spot
        {
            public int a, b, c;
            public float wa, wb, wc;
            public Vector3 point, normal;

            public Vector3 Mix(Vector3[] of) => of[a] * wa + of[b] * wb + of[c] * wc;

            /// <summary>The corners' bone weights in these shares, the four largest kept.</summary>
            public BoneWeight Mix(BoneWeight[] of)
            {
                var sum = new Dictionary<int, float>();
                void Add(int bone, float w) { if (w > 0f) sum[bone] = (sum.TryGetValue(bone, out float had) ? had : 0f) + w; }
                void Corner(BoneWeight w, float share)
                {
                    Add(w.boneIndex0, w.weight0 * share); Add(w.boneIndex1, w.weight1 * share);
                    Add(w.boneIndex2, w.weight2 * share); Add(w.boneIndex3, w.weight3 * share);
                }
                Corner(of[a], wa); Corner(of[b], wb); Corner(of[c], wc);
                var most = new List<KeyValuePair<int, float>>(sum);
                most.Sort((x, y) => y.Value.CompareTo(x.Value));
                float all = 0f;
                for (int i = 0; i < most.Count && i < 4; i++) all += most[i].Value;
                var r = new BoneWeight { weight0 = all > 0f ? 0f : 1f };
                if (all <= 0f) return r;
                if (most.Count > 0) { r.boneIndex0 = most[0].Key; r.weight0 = most[0].Value / all; }
                if (most.Count > 1) { r.boneIndex1 = most[1].Key; r.weight1 = most[1].Value / all; }
                if (most.Count > 2) { r.boneIndex2 = most[2].Key; r.weight2 = most[2].Value / all; }
                if (most.Count > 3) { r.boneIndex3 = most[3].Key; r.weight3 = most[3].Value / all; }
                return r;
            }
        }

        readonly Vector3[] at, outward;
        readonly List<int> tris = new List<int>();

        /// <summary>use: the points that count; a triangle with any other corner is left out.</summary>
        public HorseHide(Vector3[] points, int[] triangles, bool[] use)
        {
            at = points;
            outward = new Vector3[points.Length];
            Vector3 middle = Vector3.zero;
            int used = 0;
            for (int i = 0; i < points.Length; i++) if (use[i]) { middle += points[i]; used++; }
            middle /= Mathf.Max(1, used);
            for (int i = 0; i + 2 < triangles.Length; i += 3)
            {
                int a = triangles[i], b = triangles[i + 1], c = triangles[i + 2];
                Vector3 n = Vector3.Cross(at[b] - at[a], at[c] - at[a]);
                outward[a] += n; outward[b] += n; outward[c] += n;
                if (use[a] && use[b] && use[c]) { tris.Add(a); tris.Add(b); tris.Add(c); }
            }
            // Out is away from the middle, whichever way round the triangles are.
            float side = 0f;
            for (int i = 0; i < points.Length; i++)
            {
                outward[i] = Unit(outward[i]);
                if (use[i]) side += Vector3.Dot(points[i] - middle, outward[i]);
            }
            if (side < 0f) for (int i = 0; i < outward.Length; i++) outward[i] = -outward[i];
        }

        // Vector3.normalized gives zero for the tiny cross products of small triangles.
        static Vector3 Unit(Vector3 v)
        {
            float m = v.magnitude;
            return m > 1e-20f ? v / m : Vector3.up;
        }

        /// <summary>How far along this line from the point the skin is, at its furthest crossing.</summary>
        public bool Reach(Vector3 from, Vector3 dir, out float far)
        {
            far = 0f;
            bool hit = false;
            for (int i = 0; i < tris.Count; i += 3)
            {
                Vector3 a = at[tris[i]], e1 = at[tris[i + 1]] - a, e2 = at[tris[i + 2]] - a, h = Vector3.Cross(dir, e2);
                float det = Vector3.Dot(e1, h);
                if (Mathf.Abs(det) < 1e-12f) continue;
                Vector3 s = from - a;
                float u = Vector3.Dot(s, h) / det;
                if (u < -1e-5f || u > 1f + 1e-5f) continue;
                Vector3 q = Vector3.Cross(s, e1);
                float v = Vector3.Dot(dir, q) / det;
                if (v < -1e-5f || u + v > 1f + 1e-5f) continue;
                float t = Vector3.Dot(e2, q) / det;
                if (t > 1e-5f && t > far) { far = t; hit = true; }
            }
            return hit;
        }

        /// <summary>The nearest spot on the skin.</summary>
        public Spot Nearest(Vector3 p)
        {
            var best = new Spot();
            float bd = float.MaxValue;
            for (int i = 0; i < tris.Count; i += 3)
            {
                int ia = tris[i], ib = tris[i + 1], ic = tris[i + 2];
                Shares(p, at[ia], at[ib], at[ic], out float v, out float w);
                Vector3 q = at[ia] + (at[ib] - at[ia]) * v + (at[ic] - at[ia]) * w;
                float d = (q - p).sqrMagnitude;
                if (d >= bd) continue;
                bd = d;
                best = new Spot { a = ia, b = ib, c = ic, wa = 1f - v - w, wb = v, wc = w, point = q };
            }
            best.normal = Unit(best.Mix(outward));
            return best;
        }

        // The point of triangle abc nearest p, as a + (b - a) v + (c - a) w.
        static void Shares(Vector3 p, Vector3 a, Vector3 b, Vector3 c, out float v, out float w)
        {
            Vector3 ab = b - a, ac = c - a;
            float d1 = Vector3.Dot(ab, p - a), d2 = Vector3.Dot(ac, p - a);
            if (d1 <= 0f && d2 <= 0f) { v = w = 0f; return; }
            float d3 = Vector3.Dot(ab, p - b), d4 = Vector3.Dot(ac, p - b);
            if (d3 >= 0f && d4 <= d3) { v = 1f; w = 0f; return; }
            float vc = d1 * d4 - d3 * d2;
            if (vc <= 0f && d1 >= 0f && d3 <= 0f) { v = Part(d1, d1 - d3); w = 0f; return; }
            float d5 = Vector3.Dot(ab, p - c), d6 = Vector3.Dot(ac, p - c);
            if (d6 >= 0f && d5 <= d6) { v = 0f; w = 1f; return; }
            float vb = d5 * d2 - d1 * d6;
            if (vb <= 0f && d2 >= 0f && d6 <= 0f) { v = 0f; w = Part(d2, d2 - d6); return; }
            float va = d3 * d6 - d5 * d4;
            if (va <= 0f && d4 - d3 >= 0f && d5 - d6 >= 0f) { w = Part(d4 - d3, d4 - d3 + (d5 - d6)); v = 1f - w; return; }
            float all = va + vb + vc;
            if (all <= 0f) { v = w = 0f; return; }
            v = vb / all; w = vc / all;
        }

        static float Part(float x, float of) => of > 0f ? x / of : 0f;
    }
}
