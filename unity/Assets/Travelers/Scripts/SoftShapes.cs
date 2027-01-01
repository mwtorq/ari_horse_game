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

        static Mesh roll;

        /// <summary>
        /// A rolled blanket: round across, with flat ends and a soft rounded rim, the size of Unity's capsule (1 x 2 x 1).
        /// u goes around. v runs from the middle of one end (0) out across the flat end (to 0.2), round the rim (0.25),
        /// along the side (to 0.75) and back in over the other end (1), so on the ends v is in step with the distance
        /// from the middle: a spiral painted there (Tools/travelers/pack_blanket.py --roll) lies flat like a real coil.
        /// </summary>
        public static Mesh Roll()
        {
            if (roll != null) return roll;
            const int segs = 28;
            const float rimR = 0.11f, rimY = 0.12f;     // rim rounding, across and along (local units)
            var prof = new List<Vector3>();              // x = radius, y = height, z = v
            void Add(float r, float y, float v) => prof.Add(new Vector3(r, y, v));
            for (int k = 0; k <= 5; k++) Add((0.5f - rimR) * k / 5f, -1f, 0.2f * k / 5f);
            for (int k = 1; k <= 6; k++)
            {
                float a = Mathf.PI / 2f * k / 6f;
                Add(0.5f - rimR + rimR * Mathf.Sin(a), -1f + rimY - rimY * Mathf.Cos(a), 0.2f + 0.05f * k / 6f);
            }
            // The side is drawn in under its two straps (0.35 from the middle, Traveler_Bedroll) and swells between them (B2109).
            for (int k = 1; k <= 20; k++)
            {
                float y = Mathf.Lerp(-1f + rimY, 1f - rimY, k / 20f), strap = (Mathf.Abs(y) - 0.348f) / 0.085f;
                float swell = Mathf.Clamp01((1f - rimY - Mathf.Abs(y)) / 0.2f);
                Add(0.5f + 0.03f * swell - 0.035f * Mathf.Exp(-strap * strap), y, Mathf.Lerp(0.25f, 0.75f, k / 20f));
            }
            for (int k = 1; k <= 6; k++)
            {
                float a = Mathf.PI / 2f * k / 6f;
                Add(0.5f - rimR + rimR * Mathf.Cos(a), 1f - rimY + rimY * Mathf.Sin(a), 0.75f + 0.05f * k / 6f);
            }
            for (int k = 4; k >= 0; k--) Add((0.5f - rimR) * k / 5f, 1f, 1f - 0.2f * k / 5f);
            var verts = new List<Vector3>();
            var uvs = new List<Vector2>();
            foreach (var q in prof)
                for (int j = 0; j <= segs; j++)
                {
                    float u = 2f * Mathf.PI * j / segs;
                    // rolled by hand: not quite round, and a little different along its length
                    float r = q.x * (1f + 0.022f * Mathf.Sin(2f * u + 0.7f + q.y) + 0.014f * Mathf.Sin(3f * u - 1.1f + 2.3f * q.y));
                    verts.Add(new Vector3(r * Mathf.Cos(u), q.y, r * Mathf.Sin(u)));
                    uvs.Add(new Vector2((float)j / segs, q.z));
                }
            var tris = new List<int>();
            for (int i = 0; i < prof.Count - 1; i++)
                for (int j = 0; j < segs; j++)
                {
                    int a = i * (segs + 1) + j, b = a + segs + 1;
                    tris.Add(a); tris.Add(b); tris.Add(a + 1);
                    tris.Add(a + 1); tris.Add(b); tris.Add(b + 1);
                }
            roll = new Mesh { name = "SoftRoll" };
            roll.SetVertices(verts);
            roll.SetUVs(0, uvs);
            roll.SetTriangles(tris, 0);
            roll.RecalculateNormals();
            roll.RecalculateBounds();
            roll.RecalculateTangents();
            return roll;
        }

        /// <summary>Puts the rolled-blanket mesh on a capsule-sized object (its scale stays as it is).</summary>
        public static void Rolled(GameObject g)
        {
            if (g == null) return;
            var mf = g.GetComponent<MeshFilter>();
            if (mf != null) mf.sharedMesh = Roll();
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
