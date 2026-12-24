using System.Collections.Generic;
using UnityEngine;

namespace Travelers
{
    /// <summary>
    /// Soft, rounded box meshes (superellipsoids) for gear made in code: leather saddlebags, a laid-out bedroll.
    /// The mesh has the same size as Unity's capsule primitive (1 x 2 x 1), so it can replace a capsule's mesh
    /// and keep its scale. A smaller roundness gives flatter faces with rounded edges; 1 is an ellipsoid.
    /// Meshes are shared per roundness.
    /// </summary>
    public static class SoftShapes
    {
        static readonly Dictionary<int, Mesh> cache = new Dictionary<int, Mesh>();

        static float C(float w, float e) { float c = Mathf.Cos(w); return Mathf.Sign(c) * Mathf.Pow(Mathf.Abs(c), e); }
        static float S(float w, float e) { float s = Mathf.Sin(w); return Mathf.Sign(s) * Mathf.Pow(Mathf.Abs(s), e); }

        public static Mesh RoundBox(float roundness)
        {
            int key = Mathf.RoundToInt(roundness * 100f);
            if (cache.TryGetValue(key, out var have) && have != null) return have;
            const int rings = 14, segs = 24;
            var verts = new List<Vector3>();
            var uvs = new List<Vector2>();
            for (int i = 0; i <= rings; i++)
            {
                float v = -Mathf.PI / 2f + Mathf.PI * i / rings;
                for (int j = 0; j <= segs; j++)
                {
                    float u = -Mathf.PI + 2f * Mathf.PI * j / segs;
                    float cv = C(v, roundness);
                    verts.Add(new Vector3(0.5f * cv * C(u, roundness), 1f * S(v, roundness), 0.5f * cv * S(u, roundness)));
                    uvs.Add(new Vector2((float)j / segs, (float)i / rings));
                }
            }
            var tris = new List<int>();
            for (int i = 0; i < rings; i++)
                for (int j = 0; j < segs; j++)
                {
                    int a = i * (segs + 1) + j, b = a + segs + 1;
                    tris.Add(a); tris.Add(b); tris.Add(a + 1);
                    tris.Add(a + 1); tris.Add(b); tris.Add(b + 1);
                }
            var m = new Mesh { name = "SoftBox_" + key };
            m.SetVertices(verts);
            m.SetUVs(0, uvs);
            m.SetTriangles(tris, 0);
            m.RecalculateNormals();
            m.RecalculateBounds();
            m.RecalculateTangents();
            cache[key] = m;
            return m;
        }

        /// <summary>Puts the soft box mesh on a capsule-sized object (its scale stays as it is).</summary>
        public static void Soften(GameObject g, float roundness)
        {
            if (g == null) return;
            var mf = g.GetComponent<MeshFilter>();
            if (mf != null) mf.sharedMesh = RoundBox(roundness);
        }
    }
}
