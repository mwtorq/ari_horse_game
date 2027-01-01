using System;
using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace World.EditorTools
{
    /// <summary>
    /// Wood grain runs along a board and up a post (B1984). The models were laid out with the picture level on every upright
    /// face, so posts, rails set on end and table legs showed short pieces of board one on another, like stacked blocks.
    /// As a town model is imported, each long, narrow, flat face of a wooden part whose grain runs across it has its picture
    /// turned a quarter. Wide faces (walls, floors, doors) are left as they are.
    /// </summary>
    public class LongGrain : AssetPostprocessor
    {
        const string Town = "Assets/World/Art/Models/Town/";
        const float Narrow = 0.4f, Slim = 2.2f;             // meters; times as long as wide

        public override uint GetVersion() => 1;
        public override int GetPostprocessOrder() => 10;    // after FaceOut, which gives turned faces corners of their own

        /// <summary>1: the grain runs along u in this material's picture, 2: along v, 0: not sawn wood.</summary>
        static int Grain(string material)
        {
            if (material == "t_wood" || material == "t_wood_old") return 1;
            return material == "t_timber" || material == "t_redboard" || material == "t_redboard_pale" || material == "t_driftwood" ? 2 : 0;
        }

        void OnPostprocessModel(GameObject model)
        {
            if (!assetPath.StartsWith(Town, StringComparison.Ordinal)) return;
            int turned = 0;
            var done = new HashSet<Mesh>();
            foreach (var r in model.GetComponentsInChildren<MeshRenderer>(true))
            {
                var mf = r.GetComponent<MeshFilter>();
                if (mf != null && mf.sharedMesh != null && done.Add(mf.sharedMesh)) turned += Turn(mf.sharedMesh, r.sharedMaterials);
            }
            if (turned > 0) Debug.Log($"[World] {System.IO.Path.GetFileNameWithoutExtension(assetPath)}: grain turned along {turned} boards and posts (B1984)");
        }

        static int Turn(Mesh mesh, Material[] mats)
        {
            var at = new List<Vector3>();
            var uv = new List<Vector2>();
            var normals = new List<Vector3>();
            var tangents = new List<Vector4>();
            mesh.GetVertices(at);
            mesh.GetUVs(0, uv);
            mesh.GetNormals(normals);
            mesh.GetTangents(tangents);
            if (uv.Count != at.Count) return 0;
            bool bend = tangents.Count == at.Count && normals.Count == at.Count;
            var used = new int[at.Count];                   // triangles at each corner, over the whole mesh
            var subs = new List<int[]>();
            for (int s = 0; s < mesh.subMeshCount; s++)
            {
                if (mesh.GetTopology(s) != MeshTopology.Triangles) return 0;
                subs.Add(mesh.GetTriangles(s));
                foreach (int v in subs[s]) used[v]++;
            }
            int count = 0;
            for (int s = 0; s < subs.Count && s < mats.Length; s++)
            {
                int grain = mats[s] != null ? Grain(mats[s].name) : 0;
                if (grain == 0) continue;
                var t = subs[s];
                // a flat four-cornered face is two triangles that share two corners, and none of the four belongs to any other
                var edges = new Dictionary<long, int>();
                for (int i = 0; i + 2 < t.Length; i += 3)
                    for (int k = 0; k < 3; k++)
                    {
                        int a = t[i + k], b = t[i + (k + 1) % 3], c = t[i + (k + 2) % 3];
                        if (used[a] != 2 || used[b] != 2 || used[c] != 1) continue;
                        long key = (long)Math.Min(a, b) << 32 | (uint)Math.Max(a, b);
                        if (!edges.TryGetValue(key, out int d)) { edges[key] = c; continue; }
                        if (Across(at, uv, a, c, b, d, grain))
                        {
                            foreach (int v in new[] { a, b, c, d })
                            {
                                uv[v] = new Vector2(uv[v].y, -uv[v].x);
                                if (!bend) continue;
                                Vector3 along = Vector3.Cross(normals[v], tangents[v]) * tangents[v].w;
                                tangents[v] = new Vector4(along.x, along.y, along.z, tangents[v].w);
                            }
                            count++;
                        }
                        edges.Remove(key);
                    }
            }
            if (count == 0) return 0;
            mesh.SetUVs(0, uv);
            if (bend) mesh.SetTangents(tangents);
            return count;
        }

        /// <summary>The face a, c, b, d (in order around it) is long and narrow, and its grain runs across it.</summary>
        static bool Across(List<Vector3> at, List<Vector2> uv, int a, int c, int b, int d, int grain)
        {
            Vector3 p = at[c] - at[a], q = at[d] - at[a];
            Vector2 pu = uv[c] - uv[a], qu = uv[d] - uv[a];
            if (q.sqrMagnitude > p.sqrMagnitude) { (p, q) = (q, p); pu = qu; }
            float length = p.magnitude, wide = q.magnitude;
            if (wide < 0.01f || wide > Narrow || length < Slim * wide) return false;
            if ((at[b] - at[a] - p - q).sqrMagnitude > 0.01f * wide * wide) return false;      // not a plain board: a tapering or bent face
            return grain == 1 ? Mathf.Abs(pu.y) > Mathf.Abs(pu.x) * 1.5f : Mathf.Abs(pu.x) > Mathf.Abs(pu.y) * 1.5f;
        }
    }
}
