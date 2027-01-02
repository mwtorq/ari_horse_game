using System.Collections.Generic;
using System.IO;
using System.Linq;
using Unity.Collections;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;

namespace World.EditorTools
{
    /// <summary>
    /// No stone hangs in the air (user, Dec 25, 2026, B1551: "Castle Ruins has floating objects"; the rule is B1434 in
    /// CLAUDE.md). When the build saves the game scene, every town and landmark model is taken apart into its loose
    /// pieces, and each piece of stone, brick, concrete or plaster over 0.4 m must be held: it reaches the ground, or it
    /// touches (within 8 cm) a piece that does, directly or through others.
    /// Each failure is logged as "[World] float FAIL model: ..."; with Strict on, a batch-mode build that has any failure
    /// exits with code 1, so the check build goes red. Fix it in the model's builder (Tools/world).
    /// </summary>
    [InitializeOnLoad]
    static class FloatCheck
    {
        /// <summary>Fail the build on any failure.</summary>
        public static readonly bool Strict = true;
        const string Models = "Assets/World/Art/Models/Town";
        const float Gap = 0.08f, Ground = 0.35f, MinSize = 0.4f, MinThick = 0.05f;
        static readonly string[] Heavy =
        {
            "t_stone", "t_menhir", "t_brick", "t_cobble", "c_concrete", "t_plaster", "m_stone", "t_beachrock", "rock_face",
            "t_redrock", "t_adobe", "t_earth", "t_adobe_rose", "t_marble",
        };
        static bool done;

        static FloatCheck()
        {
            EditorSceneManager.sceneSaving += (scene, path) =>
            {
                if (done || !path.EndsWith("/Ranch.unity")) return;
                done = true;
                int bad = Run();
                if (bad > 0 && Strict && Application.isBatchMode)
                {
                    Debug.LogError($"[World] float check failed: {bad} pieces of stone hang in the air (B1551)");
                }
                SceneChecks.Report(bad > 0 && Strict);     // the build stops when every check has reported
            };
        }

        /// <summary>Checks every town and landmark model; returns how many pieces float.</summary>
        public static int Run()
        {
            var clock = System.Diagnostics.Stopwatch.StartNew();
            int bad = 0, models = 0;
            foreach (var file in Directory.GetFiles(Models, "*.fbx").OrderBy(f => f))
            {
                var src = AssetDatabase.LoadAssetAtPath<GameObject>(file.Replace('\\', '/'));
                if (src == null) continue;
                models++;
                foreach (var b in Floating(src))
                {
                    bad++;
                    Debug.Log($"[World] float FAIL {src.name}: a piece {b.size.x:0.0} x {b.size.y:0.0} x {b.size.z:0.0} m at {b.center} is held by nothing");
                }
            }
            Debug.Log($"[World] float check (B1551): {models} models, {bad} pieces floating, {clock.Elapsed.TotalSeconds:0.0} s");
            return bad;
        }

        struct Tri { public Vector3 lo, hi; public int corner; public bool heavy; }

        /// <summary>One loose piece of a model: triangles that share corners.</summary>
        class Piece
        {
            public Vector3 lo = Vector3.one * float.MaxValue, hi = Vector3.one * float.MinValue;
            public readonly List<Tri> tris = new List<Tri>();
            public bool heavy, held;
        }

        static bool Near(Vector3 alo, Vector3 ahi, Vector3 blo, Vector3 bhi) =>
            alo.x <= bhi.x + Gap && ahi.x >= blo.x - Gap && alo.y <= bhi.y + Gap && ahi.y >= blo.y - Gap &&
            alo.z <= bhi.z + Gap && ahi.z >= blo.z - Gap;

        static bool Touch(Piece a, Piece b)
        {
            if (!Near(a.lo, a.hi, b.lo, b.hi)) return false;
            var close = b.tris.Where(t => Near(t.lo, t.hi, a.lo, a.hi)).ToList();
            if (close.Count == 0) return false;
            foreach (var t in a.tris)
            {
                if (!Near(t.lo, t.hi, b.lo, b.hi)) continue;
                foreach (var u in close)
                    if (Near(t.lo, t.hi, u.lo, u.hi)) return true;
            }
            return false;
        }

        static IEnumerable<Bounds> Floating(GameObject model)
        {
            var pieces = Pieces(model);
            var result = new List<Bounds>();
            foreach (var p in pieces) p.held = p.lo.y < Ground;
            foreach (var p in pieces)
            {
                Vector3 s = p.hi - p.lo;
                if (p.held || !p.heavy || Mathf.Max(s.x, s.y, s.z) <= MinSize || Mathf.Min(s.x, s.y, s.z) <= MinThick) continue;
                var seen = new HashSet<Piece> { p };
                var todo = new Stack<Piece>();
                todo.Push(p);
                bool ok = false;
                while (todo.Count > 0 && !ok)
                {
                    var a = todo.Pop();
                    foreach (var b in pieces)
                    {
                        if (seen.Contains(b) || !Touch(a, b)) continue;
                        seen.Add(b);
                        todo.Push(b);
                        if (b.held) { ok = true; break; }
                    }
                }
                if (ok) foreach (var q in seen) q.held = true;
                else result.Add(new Bounds((p.lo + p.hi) / 2f, s));
            }
            return result;
        }

        static List<Piece> Pieces(GameObject model)
        {
            var ids = new Dictionary<Vector3Int, int>();          // corners at the same spot (to 1 mm) are one corner
            var link = new List<int>();
            int Root(int i)
            {
                while (link[i] != i) { link[i] = link[link[i]]; i = link[i]; }
                return i;
            }
            var tris = new List<Tri>();
            foreach (var mf in model.GetComponentsInChildren<MeshFilter>(true))
            {
                var mesh = mf.sharedMesh;
                if (mesh == null || mesh.vertexCount == 0) continue;
                var rend = mf.GetComponent<Renderer>();
                var mats = rend != null ? rend.sharedMaterials : new Material[0];
                var toModel = mf.transform.localToWorldMatrix;
                using var data = MeshUtility.AcquireReadOnlyMeshData(mesh);      // reads shop meshes too, which are not readable
                var md = data[0];
                using var verts = new NativeArray<Vector3>(md.vertexCount, Allocator.TempJob);
                md.GetVertices(verts);
                var pos = new Vector3[verts.Length];
                var id = new int[verts.Length];
                for (int i = 0; i < pos.Length; i++)
                {
                    pos[i] = toModel.MultiplyPoint3x4(verts[i]);
                    var key = Vector3Int.RoundToInt(pos[i] * 1000f);
                    if (!ids.TryGetValue(key, out id[i]))
                    {
                        id[i] = link.Count;
                        ids[key] = id[i];
                        link.Add(id[i]);
                    }
                }
                for (int sub = 0; sub < md.subMeshCount; sub++)
                {
                    var desc = md.GetSubMesh(sub);
                    if (desc.topology != MeshTopology.Triangles || desc.indexCount == 0) continue;
                    string mat = sub < mats.Length && mats[sub] != null ? mats[sub].name : "";
                    bool heavy = Heavy.Any(h => mat.StartsWith(h));
                    using var idx = new NativeArray<int>(desc.indexCount, Allocator.TempJob);
                    md.GetIndices(idx, sub);
                    for (int i = 0; i + 2 < idx.Length; i += 3)
                    {
                        int a = idx[i], b = idx[i + 1], c = idx[i + 2];
                        link[Root(id[b])] = Root(id[a]);
                        link[Root(id[c])] = Root(id[a]);
                        tris.Add(new Tri
                        {
                            lo = Vector3.Min(pos[a], Vector3.Min(pos[b], pos[c])),
                            hi = Vector3.Max(pos[a], Vector3.Max(pos[b], pos[c])),
                            corner = id[a], heavy = heavy,
                        });
                    }
                }
            }
            var pieces = new Dictionary<int, Piece>();
            foreach (var t in tris)
            {
                int r = Root(t.corner);
                if (!pieces.TryGetValue(r, out var p)) pieces[r] = p = new Piece();
                p.lo = Vector3.Min(p.lo, t.lo);
                p.hi = Vector3.Max(p.hi, t.hi);
                p.heavy |= t.heavy;
                p.tris.Add(t);
            }
            return pieces.Values.ToList();
        }
    }
}
