using System;
using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace World.EditorTools
{
    /// <summary>
    /// Every wall and roof shows from the side you see it from (user, Dec 28, 2026: "Roof becomes invisible", "House chimney coming
    /// through outside wall", "Town square stone seems to hover over ground"; B1881, B1886, B1885). One cause: the game draws only
    /// the front of a face, and some solids of the town models were exported with faces turned inward. The gable end of a house was
    /// gone and its chimney stood in the hole, the judge's stand had no roof from below, and the square had no edge.
    /// Here, as each town model is imported, every closed solid gets its faces turned outward. Open sheets and very thin solids are
    /// left alone. The same rule as face_out() in Tools/world/build_town_art.py, for the models built before it.
    /// </summary>
    public class FaceOut : AssetPostprocessor
    {
        const string Town = "Assets/World/Art/Models/Town/";
        const float Thin = 0.02f, Small = 0.3f;         // m of thickness, square meters

        public override uint GetVersion() => 1;

        void OnPostprocessModel(GameObject model)
        {
            if (!assetPath.StartsWith(Town, StringComparison.Ordinal)) return;
            int turned = 0;
            foreach (var mf in model.GetComponentsInChildren<MeshFilter>(true))
                if (mf.sharedMesh != null) turned += Turn(mf.sharedMesh);
            if (turned > 0) Debug.Log($"[World] {System.IO.Path.GetFileNameWithoutExtension(assetPath)}: {turned} triangles turned to face outward (B1881)");
        }

        static int Turn(Mesh mesh)
        {
            var at = new List<Vector3>();
            mesh.GetVertices(at);
            var subs = new List<int[]>();
            for (int s = 0; s < mesh.subMeshCount; s++)
            {
                if (mesh.GetTopology(s) != MeshTopology.Triangles) return 0;
                subs.Add(mesh.GetTriangles(s));
            }
            var flip = Wrong(at, subs, out int count);
            if (count == 0) return 0;
            var normals = new List<Vector3>();
            var tangents = new List<Vector4>();
            var colors = new List<Color32>();
            mesh.GetNormals(normals);
            mesh.GetTangents(tangents);
            mesh.GetColors(colors);
            var uvs = new List<Vector2>[4];
            for (int c = 0; c < 4; c++) mesh.GetUVs(c, uvs[c] = new List<Vector2>());
            int first = at.Count;
            // a turned triangle gets corners of its own: a neighbor that was right may share the old ones
            var copy = new Dictionary<int, int>();
            int Own(int v)
            {
                if (copy.TryGetValue(v, out int n)) return n;
                copy[v] = n = at.Count;
                at.Add(at[v]);
                if (normals.Count == n) normals.Add(-normals[v]);
                if (tangents.Count == n) tangents.Add(tangents[v]);
                if (colors.Count == n) colors.Add(colors[v]);
                foreach (var uv in uvs) if (uv.Count == n) uv.Add(uv[v]);
                return n;
            }
            for (int s = 0, t = 0; s < subs.Count; s++)
                for (int i = 0; i + 2 < subs[s].Length; i += 3, t++)
                {
                    if (!flip[t]) continue;
                    int a = Own(subs[s][i]), b = Own(subs[s][i + 1]), c = Own(subs[s][i + 2]);
                    subs[s][i] = a; subs[s][i + 1] = c; subs[s][i + 2] = b;
                }
            if (at.Count > 65535) mesh.indexFormat = UnityEngine.Rendering.IndexFormat.UInt32;
            mesh.SetVertices(at);
            if (normals.Count == at.Count) mesh.SetNormals(normals);
            if (tangents.Count == at.Count) mesh.SetTangents(tangents);
            if (colors.Count == at.Count) mesh.SetColors(colors);
            for (int c = 0; c < 4; c++) if (uvs[c].Count == at.Count) mesh.SetUVs(c, uvs[c]);
            for (int s = 0; s < subs.Count; s++) mesh.SetTriangles(subs[s], s);
            mesh.RecalculateBounds();
            return count;
        }

        /// <summary>Which triangles (in order through the submeshes) of closed solids face inward.</summary>
        public static bool[] Wrong(List<Vector3> at, List<int[]> subs, out int count)
        {
            // corners at one spot count as one
            var ids = new Dictionary<(int, int, int), int>();
            var id = new int[at.Count];
            for (int i = 0; i < id.Length; i++)
            {
                var k = (Mathf.RoundToInt(at[i].x * 1000f), Mathf.RoundToInt(at[i].y * 1000f), Mathf.RoundToInt(at[i].z * 1000f));
                if (!ids.TryGetValue(k, out id[i])) ids[k] = id[i] = ids.Count;
            }
            var tris = new List<(int a, int b, int c)>();
            foreach (var s in subs) for (int i = 0; i + 2 < s.Length; i += 3) tris.Add((s[i], s[i + 1], s[i + 2]));
            int n = tris.Count;
            var flip = new bool[n];
            var edges = new Dictionary<long, List<(int tri, bool up)>>();
            void Edge(int t, int a, int b)
            {
                if (a == b) return;
                long k = (long)Math.Min(a, b) << 32 | (uint)Math.Max(a, b);
                if (!edges.TryGetValue(k, out var l)) edges[k] = l = new List<(int, bool)>(2);
                l.Add((t, a < b));
            }
            float Area(int t) => Vector3.Cross(at[tris[t].b] - at[tris[t].a], at[tris[t].c] - at[tris[t].a]).magnitude * 0.5f;
            for (int t = 0; t < n; t++)
            {
                if (Area(t) < 1e-7f) continue;
                int a = id[tris[t].a], b = id[tris[t].b], c = id[tris[t].c];
                Edge(t, a, b); Edge(t, b, c); Edge(t, c, a);
            }
            var near = new List<(int tri, bool turned)>[n];
            var open = new bool[n];
            foreach (var e in edges.Values)
            {
                if (e.Count == 2)
                {
                    bool turned = e[0].up == e[1].up;               // the same way along the edge: one of the two is turned
                    (near[e[0].tri] ??= new List<(int, bool)>(3)).Add((e[1].tri, turned));
                    (near[e[1].tri] ??= new List<(int, bool)>(3)).Add((e[0].tri, turned));
                }
                else if (e.Count % 2 == 1) foreach (var (t, _) in e) open[t] = true;
            }
            var side = new int[n];                                  // 0 not seen, 1 as the first one, -1 the other way
            var group = new List<int>();
            count = 0;
            for (int s = 0; s < n; s++)
            {
                if (side[s] != 0) continue;
                side[s] = 1;
                group.Clear();
                group.Add(s);
                bool sheet = false;
                Vector3 mid = Vector3.zero;
                for (int g = 0; g < group.Count; g++)
                {
                    int t = group[g];
                    sheet |= open[t];
                    mid += at[tris[t].a] + at[tris[t].b] + at[tris[t].c];
                    if (near[t] == null) continue;
                    foreach (var (o, turned) in near[t])
                        if (side[o] == 0) { side[o] = turned ? -side[t] : side[t]; group.Add(o); }
                }
                if (sheet) continue;
                mid /= group.Count * 3;
                double volume = 0, area = 0;
                foreach (int t in group)
                {
                    Vector3 a = at[tris[t].a] - mid, b = at[tris[t].b] - mid, c = at[tris[t].c] - mid;
                    volume += Vector3.Dot(a, Vector3.Cross(b, c)) / 6f * side[t];
                    area += Area(t);
                }
                if (area < Small || Math.Abs(volume) / (area / 2) < Thin) continue;
                // Unity's front face is clockwise, but its cross product points out of it too: outward solids measure positive
                int right = volume > 0 ? 1 : -1;
                foreach (int t in group) if (side[t] != right) { flip[t] = true; count++; }
            }
            return flip;
        }
    }
}
