using System;
using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace Travelers.EditorTools
{
    /// <summary>
    /// Face shapes for the travelers' rider figures only (B790, part 3). Reads Travelers/Data/face_id_f.json and
    /// face_id_m.json (made by Tools/travelers/face_id_deltas.py from MakeHuman's nose, jaw, chin, cheek, lip and
    /// brow targets) and adds them as Id_* blend shapes on copies of the head meshes (body pieces, brows, lashes),
    /// copying each delta from the nearest MakeHuman vertices, as people_common.add_face_shapes does for the
    /// expressions. The player's Rider_F and Rider_M models and prefabs are left as they are.
    /// </summary>
    public static class TravelerFaces
    {
        [Serializable] class Shape { public string name; public float[] d; }
        [Serializable] class Data { public string sex; public float[] pos; public Shape[] shapes; }

        const float Reach = 0.012f;
        static readonly Dictionary<Mesh, Mesh> made = new Dictionary<Mesh, Mesh>();

        public static void Reset() => made.Clear();

        /// <summary>Call on a fresh rider instance at the origin, in its rest pose, before it is parented.</summary>
        public static void Add(GameObject rider, bool girl)
        {
            var text = AssetDatabase.LoadAssetAtPath<TextAsset>($"Assets/Travelers/Data/face_id_{(girl ? "f" : "m")}.json");
            if (text == null) { Debug.LogWarning("[Travelers] faces: no face data"); return; }
            var data = JsonUtility.FromJson<Data>(text.text);
            int n = data.pos.Length / 3;
            var targets = new List<SkinnedMeshRenderer>();
            foreach (var smr in rider.GetComponentsInChildren<SkinnedMeshRenderer>(true))
                if (smr.sharedMesh != null && (smr.name.StartsWith("Body_") || smr.name == "Eyebrows" || smr.name == "Eyelashes"))
                    targets.Add(smr);
            if (targets.Count == 0) { Debug.LogWarning("[Travelers] faces: no head meshes"); return; }
            // Blender (Z up) to the rider's space: pick the axis flip that lands the MakeHuman points on the mesh.
            Func<Vector3, Vector3>[] flips =
            {
                v => new Vector3(-v.x, v.z, -v.y), v => new Vector3(v.x, v.z, -v.y),
                v => new Vector3(-v.x, v.z, v.y), v => new Vector3(v.x, v.z, v.y),
            };
            var root = rider.transform;
            var local = new Dictionary<SkinnedMeshRenderer, Vector3[]>();
            var all = new List<Vector3>();
            foreach (var smr in targets)
            {
                var vs = smr.sharedMesh.vertices;
                var m = root.worldToLocalMatrix * smr.transform.localToWorldMatrix;
                var w = new Vector3[vs.Length];
                for (int i = 0; i < vs.Length; i++) w[i] = m.MultiplyPoint3x4(vs[i]);
                local[smr] = w;
                if (smr.name.StartsWith("Body_")) all.AddRange(w);
            }
            int best = -1; float bestErr = float.MaxValue;
            var src = new Vector3[n];
            for (int f = 0; f < flips.Length; f++)
            {
                var grid = Grid(all, 0.02f);
                float err = 0f; int cnt = 0;
                for (int i = 0; i < n; i += 37)
                {
                    var p = flips[f](new Vector3(data.pos[i * 3], data.pos[i * 3 + 1], data.pos[i * 3 + 2]));
                    err += Mathf.Min(Nearest(grid, all, p, 0.02f), 0.05f); cnt++;
                }
                err /= Mathf.Max(1, cnt);
                if (err < bestErr) { bestErr = err; best = f; }
            }
            if (bestErr > 0.003f) { Debug.LogWarning($"[Travelers] faces: the MakeHuman head does not line up with the rider (off by {bestErr * 1000f:0.0} mm); faces left plain"); return; }
            var flip = flips[best];
            for (int i = 0; i < n; i++) src[i] = flip(new Vector3(data.pos[i * 3], data.pos[i * 3 + 1], data.pos[i * 3 + 2]));
            var deltas = new Vector3[data.shapes.Length][];
            for (int s = 0; s < data.shapes.Length; s++)
            {
                var d = data.shapes[s].d;
                var a = deltas[s] = new Vector3[n];
                for (int i = 0; i < n; i++) a[i] = flip(new Vector3(d[i * 3], d[i * 3 + 1], d[i * 3 + 2]));
            }
            var srcGrid = Grid(new List<Vector3>(src), Reach);
            int meshes = 0, moved = 0;
            foreach (var smr in targets)
            {
                var orig = smr.sharedMesh;
                if (made.TryGetValue(orig, out var copy)) { if (copy != null) { smr.sharedMesh = copy; meshes++; } continue; }
                var w = local[smr];
                var toMesh = (root.worldToLocalMatrix * smr.transform.localToWorldMatrix).inverse;
                var near = new List<(int, float)>[w.Length];
                int hits = 0;
                for (int v = 0; v < w.Length; v++) { near[v] = NearestK(srcGrid, src, w[v], Reach, 4); if (near[v].Count > 0) hits++; }
                if (hits == 0) { made[orig] = null; continue; }
                copy = UnityEngine.Object.Instantiate(orig);
                copy.name = orig.name + "_Traveler";
                for (int s = 0; s < data.shapes.Length; s++)
                {
                    var dv = new Vector3[w.Length];
                    for (int v = 0; v < w.Length; v++)
                    {
                        if (near[v].Count == 0) continue;
                        Vector3 sum = Vector3.zero; float ws = 0f;
                        foreach (var (j, dist) in near[v]) { float k = 1f / Mathf.Max(dist, 1e-4f); sum += deltas[s][j] * k; ws += k; }
                        dv[v] = toMesh.MultiplyVector(sum / ws);
                    }
                    copy.AddBlendShapeFrame(data.shapes[s].name, 100f, dv, null, null);
                }
                made[orig] = copy;
                smr.sharedMesh = copy;
                meshes++; moved += hits;
            }
            Debug.Log($"[Travelers] faces {(girl ? "F" : "M")}: {data.shapes.Length} face shapes on {meshes} meshes, {moved} vertices, fit {bestErr * 1000f:0.00} mm (flip {best})");
        }

        static Dictionary<Vector3Int, List<int>> Grid(List<Vector3> pts, float cell)
        {
            var g = new Dictionary<Vector3Int, List<int>>();
            for (int i = 0; i < pts.Count; i++)
            {
                var c = Vector3Int.FloorToInt(pts[i] / cell);
                if (!g.TryGetValue(c, out var l)) g[c] = l = new List<int>();
                l.Add(i);
            }
            return g;
        }

        static float Nearest(Dictionary<Vector3Int, List<int>> g, List<Vector3> pts, Vector3 p, float cell)
        {
            var c = Vector3Int.FloorToInt(p / cell);
            float best = float.MaxValue;
            for (int x = -1; x <= 1; x++) for (int y = -1; y <= 1; y++) for (int z = -1; z <= 1; z++)
                if (g.TryGetValue(c + new Vector3Int(x, y, z), out var l))
                    foreach (int i in l) best = Mathf.Min(best, (pts[i] - p).magnitude);
            return best;
        }

        static List<(int, float)> NearestK(Dictionary<Vector3Int, List<int>> g, Vector3[] pts, Vector3 p, float reach, int k)
        {
            var c = Vector3Int.FloorToInt(p / reach);
            var found = new List<(int, float)>();
            for (int x = -1; x <= 1; x++) for (int y = -1; y <= 1; y++) for (int z = -1; z <= 1; z++)
                if (g.TryGetValue(c + new Vector3Int(x, y, z), out var l))
                    foreach (int i in l) { float d = (pts[i] - p).magnitude; if (d < reach) found.Add((i, d)); }
            found.Sort((a, b) => a.Item2.CompareTo(b.Item2));
            if (found.Count > k) found.RemoveRange(k, found.Count - k);
            return found;
        }
    }
}
