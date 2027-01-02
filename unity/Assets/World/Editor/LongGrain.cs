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
    /// The old boards' picture is a whole floor of them, so a post still showed a dark joint every half meter, like a stack
    /// of bricks, and a slanted brace had its grain level (build 3766, the village signs). A stick of it now takes one single
    /// board out of that picture, between its joints, with the grain along the stick whichever way that leans.
    /// </summary>
    public class LongGrain : AssetPostprocessor
    {
        const string Town = "Assets/World/Art/Models/Town/";
        const float Narrow = 0.4f, Slim = 2.2f;             // meters; times as long as wide

        public override uint GetVersion() => 2;
        public override int GetPostprocessOrder() => 10;    // after FaceOut, which gives turned faces corners of their own

        /// <summary>1: the grain runs along u in this material's picture, 2: along v, 0: not sawn wood.</summary>
        static int Grain(string material)
        {
            if (material == "t_wood" || material == "t_wood_old" || material == "t_wood_weathered") return 1;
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
                        if (grain == 1 && OneBoard(at, uv, normals, tangents, bend, a, c, b, d)) count++;
                        else if (Across(at, uv, a, c, b, d, grain))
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

        // The boards of town_wood_diff.jpg, from the top down: the picture's height where each ends and starts, and where along
        // it the joint is (all as shares of the picture).
        static readonly Vector3[] Boards =
        {
            new Vector3(0.870f, 0.992f, 0.004f), new Vector3(0.755f, 0.857f, 0.370f), new Vector3(0.635f, 0.740f, 0.709f),
            new Vector3(0.535f, 0.621f, 0.179f), new Vector3(0.432f, 0.519f, 0.549f), new Vector3(0.311f, 0.416f, 0.860f),
            new Vector3(0.211f, 0.295f, 0.290f), new Vector3(0.108f, 0.195f, 0.639f), new Vector3(0.008f, 0.091f, 0.089f),
        };
        const float Stick = 0.27f, Long = 1.6f;             // meters across at most; times as long as wide at least

        /// <summary>Lays one board of the picture along a narrow flat face. False, and nothing changed, if it isn't one.</summary>
        static bool OneBoard(List<Vector3> at, List<Vector2> uv, List<Vector3> normals, List<Vector4> tangents, bool bend, int a, int c, int b, int d)
        {
            Vector3 p = at[c] - at[a], q = at[d] - at[a];
            Vector2 pu = uv[c] - uv[a];
            if (q.sqrMagnitude > p.sqrMagnitude) { (p, q) = (q, p); (c, d) = (d, c); pu = uv[c] - uv[a]; }
            float length = p.magnitude, wide = q.magnitude;
            if (wide < 0.008f || wide > Stick || length < Long * wide || (at[b] - at[a] - p - q).sqrMagnitude > 0.01f * wide * wide) return false;
            float scale = pu.magnitude / length;            // how much of the picture a meter took before
            if (scale < 0.05f || scale > 8f || length * scale > 4f) return false;
            Vector3 mid = (at[a] + at[b]) * 0.5f;
            uint h = (uint)(Mathf.RoundToInt(mid.x * 50f) * 73856093 ^ Mathf.RoundToInt(mid.y * 50f) * 19349663 ^ Mathf.RoundToInt(mid.z * 50f) * 83492791);
            h ^= h >> 13; h *= 0x5bd1e995; h ^= h >> 15;
            var board = Boards[h % (uint)Boards.Length];
            float tall = Mathf.Min(wide * scale, board.y - board.x), run = Mathf.Min(length * scale, 0.97f);
            float v0 = board.x + (board.y - board.x - tall) * ((h >> 8 & 255) / 255f);
            float u0 = board.z + 0.015f + (0.97f - run) * ((h >> 16 & 255) / 255f);
            uv[a] = new Vector2(u0, v0);
            uv[c] = new Vector2(u0 + run, v0);
            uv[d] = new Vector2(u0, v0 + tall);
            uv[b] = new Vector2(u0 + run, v0 + tall);
            if (bend)
                foreach (int v in new[] { a, b, c, d })
                {
                    Vector3 along = p / length;
                    tangents[v] = new Vector4(along.x, along.y, along.z, Vector3.Dot(Vector3.Cross(normals[v], along), q) < 0f ? -1f : 1f);
                }
            return true;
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
