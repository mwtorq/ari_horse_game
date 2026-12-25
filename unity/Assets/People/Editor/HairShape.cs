using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace People.EditorTools
{
    /// <summary>
    /// A softer outline for the named townsfolk's hair (B1475, user: "Hair does not look natural now"; no strands past
    /// the outline). Their MakeHuman hair ends in a thick, blunt rim, which with its rounded shell read as a helmet. At
    /// prefab build time the hair mesh is copied and its ends are tapered: every vertex within a few centimetres of the
    /// hair's lower open edges is drawn in toward the head's middle line, most at the edge itself, so the hair thins and
    /// curves in at its ends instead of stopping in a wall. Nothing moves outward, and the hair keeps its own bones.
    /// </summary>
    public static class HairShape
    {
        const float Band = 0.05f;       // metres above the ends that taper
        const float Pull = 0.012f;      // metres drawn in at the very edge

        public static void Taper(GameObject go, string genDir)
        {
            SkinnedMeshRenderer hair = null;
            foreach (var smr in go.GetComponentsInChildren<SkinnedMeshRenderer>(true))
                foreach (var m in smr.sharedMaterials)
                    if (m != null && m.name.EndsWith("_Hair")) hair = smr;
            if (hair == null || hair.sharedMesh == null) return;
            var src = hair.sharedMesh;
            var v = src.vertices;
            var tris = src.triangles;
            if (v.Length == 0) return;
            Vector3 down = hair.transform.InverseTransformDirection(Vector3.down).normalized;
            float unit = hair.transform.lossyScale.y > 1e-5f ? 1f / hair.transform.lossyScale.y : 1f;
            Vector3 mean = Vector3.zero;
            foreach (var p in v) mean += p;
            mean /= v.Length;

            // Open edges (welded by position, so UV seams don't count), kept where the hair hangs down to them.
            var key = new Dictionary<Vector3Int, int>();
            var weld = new int[v.Length];
            for (int i = 0; i < v.Length; i++)
            {
                var q = new Vector3Int(Mathf.RoundToInt(v[i].x * 1e4f / unit), Mathf.RoundToInt(v[i].y * 1e4f / unit), Mathf.RoundToInt(v[i].z * 1e4f / unit));
                if (!key.TryGetValue(q, out weld[i])) { weld[i] = i; key[q] = i; }
            }
            var count = new Dictionary<long, (int a, int b, int c, int n)>();
            for (int t = 0; t < tris.Length / 3; t++)
                for (int e = 0; e < 3; e++)
                {
                    int a = weld[tris[t * 3 + e]], b = weld[tris[t * 3 + (e + 1) % 3]], c = weld[tris[t * 3 + (e + 2) % 3]];
                    long k = a < b ? ((long)a << 32) | (uint)b : ((long)b << 32) | (uint)a;
                    count[k] = count.TryGetValue(k, out var x) ? (x.a, x.b, x.c, x.n + 1) : (a, b, c, 1);
                }
            var ends = new List<Vector3>();
            foreach (var x in count.Values)
            {
                if (x.n != 1) continue;
                Vector3 ea = v[x.a], eb = v[x.b], dir = (eb - ea).normalized, mid = (ea + eb) * 0.5f, inward = v[x.c] - mid;
                Vector3 outward = -(inward - dir * Vector3.Dot(inward, dir)).normalized;
                if (Vector3.Dot(outward, down) < 0.6f) continue;               // the ends, not the hairline or seams
                if (Vector3.Dot(mid - mean, down) < 0f) continue;              // below the middle of the hair
                ends.Add(ea); ends.Add(eb); ends.Add(mid);
            }
            if (ends.Count == 0) { Debug.Log($"[People] hair shape on {go.name}: no hanging ends"); return; }

            float band = Band * unit, pull = Pull * unit;
            int moved = 0;
            var outV = (Vector3[])v.Clone();
            for (int i = 0; i < v.Length; i++)
            {
                float d = float.MaxValue;
                foreach (var e in ends) { float s = (v[i] - e).sqrMagnitude; if (s < d) d = s; }
                d = Mathf.Sqrt(d);
                if (d >= band) continue;
                float w = 1f - d / band;
                w = w * w * (3f - 2f * w);                                     // smooth
                // Toward the head's middle line (the vertical line through the hair's middle).
                Vector3 rel = v[i] - mean;
                Vector3 across = rel - down * Vector3.Dot(rel, down);
                if (across.sqrMagnitude < 1e-8f) continue;
                float reach = Mathf.Min(pull * w, across.magnitude * 0.12f);
                outV[i] = v[i] - across.normalized * reach;
                moved++;
            }
            var mesh = Object.Instantiate(src);
            mesh.name = src.name + "_Tapered";
            mesh.vertices = outV;
            mesh.RecalculateBounds();
            if (!AssetDatabase.IsValidFolder(genDir + "/HairShape")) AssetDatabase.CreateFolder(genDir, "HairShape");
            AssetDatabase.CreateAsset(mesh, $"{genDir}/HairShape/{go.name}.asset");
            hair.sharedMesh = mesh;
            Debug.Log($"[People] hair shape on {go.name}: {moved} of {v.Length} vertices tapered at the ends");
        }
    }
}
