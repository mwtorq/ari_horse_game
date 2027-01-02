using System;
using System.Collections.Generic;
using Ranch;
using UnityEngine;
using UnityEngine.Rendering;

namespace Rider
{
    /// <summary>
    /// Snow lying on fence rails, gates and posts in winter (B2338): the roofs and the ground were white and every rail was bare.
    /// The scene builder (Rider/Editor/SnowCapsBuild) finds the fences that stand in the open on land that snows over, and
    /// makes three caps of snow for each kind of fence. In winter the caps of the fences around the camera are drawn in
    /// one go for each kind; the fences themselves are not touched, so mending one or opening a gate needs nothing here.
    /// </summary>
    public class SnowCaps : MonoBehaviour
    {
        public MeshFilter[] fences = new MeshFilter[0];
        public byte[] kind = new byte[0];
        /// <summary>Three caps for each kind, so that the bare gaps do not repeat along a fence.</summary>
        public Mesh[] caps = new Mesh[0];
        public Material snow;

        public const int Kinds = 3;
        const float Reach = 75f;
        const int Most = 400;

        Vector3[] at;
        List<Transform>[] near;
        readonly Matrix4x4[] drawn = new Matrix4x4[Most];
        float lookAgain;

        static int Variant(Vector3 p)
        {
            uint h = (uint)Mathf.FloorToInt(p.x * 1.7f) * 73856093u ^ (uint)Mathf.FloorToInt(p.z * 1.7f) * 19349663u;
            h ^= h >> 13; h *= 0x5bd1e995u; h ^= h >> 15;
            return (int)(h % Kinds);
        }

        static bool Shows(MeshFilter f) => f != null && f.gameObject.activeInHierarchy && f.TryGetComponent<MeshRenderer>(out var r) && r.enabled;

        void LateUpdate()
        {
            if (snow == null || Seasons.Now != Seasons.Season.Winter) return;
            var cam = Camera.main;
            if (cam == null) return;
            Vector3 eye = cam.transform.position;
            if (at == null)
            {
                at = new Vector3[fences.Length];
                for (int i = 0; i < at.Length; i++) at[i] = fences[i] != null ? fences[i].transform.position : Vector3.one * 1e6f;
                near = new List<Transform>[caps.Length];
                for (int k = 0; k < near.Length; k++) near[k] = new List<Transform>();
            }
            if (Time.time >= lookAgain)
            {
                lookAgain = Time.time + 0.5f;
                foreach (var l in near) l.Clear();
                for (int i = 0; i < at.Length; i++)
                {
                    if ((at[i] - eye).sqrMagnitude > Reach * Reach || !Shows(fences[i])) continue;
                    var l = near[kind[i] * Kinds + Variant(at[i])];
                    if (l.Count < Most) l.Add(fences[i].transform);
                }
            }
            var how = new RenderParams(snow)
            {
                shadowCastingMode = ShadowCastingMode.Off, receiveShadows = true,
                worldBounds = new Bounds(eye, Vector3.one * (Reach * 2f + 10f)),
            };
            for (int k = 0; k < near.Length; k++)
            {
                int n = 0;
                foreach (var t in near[k]) if (t != null) drawn[n++] = t.localToWorldMatrix;      // each frame: a gate may be swinging
                if (n > 0 && caps[k] != null) Graphics.RenderMeshInstanced(how, caps[k], 0, drawn, n);
            }
        }

        /// <summary>The same snow for a CI still, where nothing runs: real objects around the camera while the season shown is
        /// winter, or null. The caller destroys them once the picture is drawn.</summary>
        public static GameObject Still(Camera cam)
        {
            if (Application.isPlaying || cam == null || !Seasons.Look.Snowy) return null;
            var me = FindFirstObjectByType<SnowCaps>();
            if (me == null || me.snow == null) return null;
            var all = new GameObject("Snow caps (still)") { hideFlags = HideFlags.DontSave };
            Vector3 eye = cam.transform.position;
            for (int i = 0; i < me.fences.Length; i++)
            {
                var f = me.fences[i];
                if (f == null || (f.transform.position - eye).sqrMagnitude > Reach * Reach || !Shows(f)) continue;
                var go = new GameObject("Snow cap") { hideFlags = HideFlags.DontSave };
                // under the fence first, so that a stretched or turned piece passes on its exact place
                go.transform.SetParent(f.transform, false);
                go.transform.SetParent(all.transform, true);
                go.AddComponent<MeshFilter>().sharedMesh = me.caps[me.kind[i] * Kinds + Variant(f.transform.position)];
                var r = go.AddComponent<MeshRenderer>();
                r.sharedMaterial = me.snow;
                r.shadowCastingMode = ShadowCastingMode.Off;
            }
            return all;
        }

        // ------------------------------------------------------------------ the shape of a cap (pure, so it can be tried without Unity)

        static float Chance(int a, int b)
        {
            uint h = (uint)(a * 374761393 + b * 668265263);
            h = (h ^ (h >> 13)) * 1274126177u;
            return ((h ^ (h >> 16)) & 0xffff) / 65535f;
        }

        static float Drift(float x, int seed)
        {
            int i = (int)Math.Floor(x);
            float f = x - i;
            f = f * f * (3f - 2f * f);
            return Chance(i, seed) * (1f - f) + Chance(i + 1, seed) * f;
        }

        /// <summary>A rounded strip of snow on every flat top of a mesh: <paramref name="v"/> and <paramref name="t"/> are its points and
        /// triangles, up, along and across its axes as it stands (unit vectors in its own space), and unit how many of its own
        /// units make a meter. Each group of touching upward faces that fills a rectangle gets one strip, as high as the rail
        /// is wide lets it be, thicker and thinner along its length, with a bare gap here and there.</summary>
        public static void Shape(Vector3[] v, int[] t, Vector3 up, Vector3 along, Vector3 across, float unit, int seed, List<Vector3> points, List<int> tris)
        {
            // points that share a place are one point
            var place = new Dictionary<(int, int, int), int>();
            var id = new int[v.Length];
            for (int i = 0; i < v.Length; i++)
            {
                Vector3 p = v[i] / unit * 1000f;
                var key = ((int)Math.Round(p.x), (int)Math.Round(p.y), (int)Math.Round(p.z));
                if (!place.TryGetValue(key, out id[i])) place[key] = id[i] = place.Count;
            }
            var group = new int[place.Count];
            for (int i = 0; i < group.Length; i++) group[i] = i;
            int Root(int a) { while (group[a] != a) a = group[a] = group[group[a]]; return a; }
            var tops = new List<int>();
            for (int i = 0; i + 2 < t.Length; i += 3)
            {
                Vector3 n = Vector3.Cross(v[t[i + 1]] - v[t[i]], v[t[i + 2]] - v[t[i]]);
                float size = (float)Math.Sqrt(Vector3.Dot(n, n));
                if (size < 1e-12f || Vector3.Dot(n, up) < 0.85f * size) continue;
                tops.Add(i);
                group[Root(id[t[i]])] = Root(id[t[i + 1]]);
                group[Root(id[t[i + 1]])] = Root(id[t[i + 2]]);
            }
            var faces = new SortedDictionary<int, List<int>>();
            foreach (int i in tops)
            {
                int r = Root(id[t[i]]);
                if (!faces.TryGetValue(r, out var l)) faces[r] = l = new List<int>();
                l.Add(i);
            }
            int part = 0;
            foreach (var g in faces)
            {
                part++;
                float u0 = float.MaxValue, u1 = float.MinValue, a0 = u0, a1 = u1, c0 = u0, c1 = u1, area = 0f;
                foreach (int i in g.Value)
                {
                    for (int k = 0; k < 3; k++)
                    {
                        Vector3 p = v[t[i + k]] / unit;
                        float u = Vector3.Dot(p, up), a = Vector3.Dot(p, along), c = Vector3.Dot(p, across);
                        u0 = Math.Min(u0, u); u1 = Math.Max(u1, u); a0 = Math.Min(a0, a); a1 = Math.Max(a1, a); c0 = Math.Min(c0, c); c1 = Math.Max(c1, c);
                    }
                    area += Vector3.Dot(Vector3.Cross(v[t[i + 1]] - v[t[i]], v[t[i + 2]] - v[t[i]]), up) * 0.5f / (unit * unit);
                }
                // the longer way is the strip's length
                Vector3 run = along, side = across;
                float r0 = a0, r1 = a1, s0 = c0, s1 = c1;
                if (c1 - c0 > a1 - a0) { run = across; side = along; r0 = c0; r1 = c1; s0 = a0; s1 = a1; }
                float length = r1 - r0, width = s1 - s0;
                if (width < 0.018f || length < 0.05f || u1 < 0.15f || area < 0.7f * length * width || u1 - u0 > 0.04f) continue;
                float deep = Math.Min(0.045f, Math.Max(0.014f, width * 0.62f));
                const float Over = 0.004f;
                int steps = Math.Max(3, (int)Math.Ceiling(length / 0.16f));
                float round = Math.Min(length * 0.2f, deep);
                int first = points.Count;
                var stops = new List<float> { r0 - Over, r0 + round * 0.3f };
                for (int k = 0; k <= steps; k++) stops.Add(r0 + round + (length - 2f * round) * k / steps);
                stops.Add(r1 - round * 0.3f); stops.Add(r1 + Over);
                for (int k = 0; k < stops.Count; k++)
                {
                    float x = stops[k], h;
                    if (k == 0 || k == stops.Count - 1) h = 0f;
                    else
                    {
                        float d = Drift(x * 2.3f + 50f, seed * 31 + part), e = Drift(x * 7.1f + 90f, seed * 17 + part);
                        h = deep * (0.5f + 0.45f * d + 0.3f * e);
                        if (length > 0.6f && d < 0.16f) h = -0.006f;               // blown off here
                        if (k == 1 || k == stops.Count - 2) h *= 0.7f;
                    }
                    float lean = (Drift(x * 3.7f + 20f, seed * 13 + part) - 0.5f) * 0.2f * width;
                    float foot = k == 0 || k == stops.Count - 1 ? 0.25f : 0.5f;
                    for (int q = 0; q < 5; q++)
                    {
                        float[] w = { -1f, -0.72f, 0f, 0.72f, 1f };
                        float[] y = { 0f, 0.72f, 1f, 0.72f, 0f };
                        float s = (s0 + s1) * 0.5f + w[q] * (width * foot + Over) + (q == 2 ? lean : 0f);
                        float u = h < 0f ? u0 + h : u0 + (u1 - u0) * y[q] + h * y[q] - (q == 0 || q == 4 ? 0.003f : 0f);
                        points.Add((run * x + side * s + up * u) * unit);
                    }
                }
                bool flip = Vector3.Dot(Vector3.Cross(run, side), up) > 0f;
                for (int k = 0; k + 1 < stops.Count; k++)
                    for (int q = 0; q < 4; q++)
                    {
                        int p = first + k * 5 + q, n = p + 5;
                        if (flip) { tris.Add(p); tris.Add(n); tris.Add(p + 1); tris.Add(p + 1); tris.Add(n); tris.Add(n + 1); }
                        else { tris.Add(p); tris.Add(p + 1); tris.Add(n); tris.Add(p + 1); tris.Add(n + 1); tris.Add(n); }
                    }
            }
        }
    }
}
