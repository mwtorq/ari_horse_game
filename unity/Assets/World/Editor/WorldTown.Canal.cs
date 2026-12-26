using System.Collections.Generic;
using System.Linq;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;

namespace World.EditorTools
{
    /// <summary>
    /// Keeps people and horses out of the city canal (B1530, user, Dec 25: "Shouldn't be able to walk in canal").
    /// The canal models have a railing along the water with gaps where steps go down: iron railings close those gaps
    /// here, and a solid box stands in the whole length of railing (the models' own posts are 4 m apart with a thin top
    /// bar). The boxes are no taller than the railing, so they never stand between the camera and the rider.
    /// </summary>
    public static partial class WorldTown
    {
        const float RailTop = 1.34f;                 // over the quay paving, the height of the models' railing

        static void BuildCanalGuard(Prop[] props, Transform holder, Transform parent)
        {
            var bridge = props.FirstOrDefault(p => p.m == "LmCanal");
            var ends = props.Where(p => p.m == "CanalEnd").ToArray();
            if (bridge == null || ends.Length != 2) { Debug.LogWarning("[World] canal guard: canal pieces not found"); return; }
            float zc = bridge.z, quay = bridge.y;
            float x0 = ends.Min(e => e.x) - 29.6f, x1 = ends.Max(e => e.x) + 29.6f;

            var root = new GameObject("Canal Railings").transform;
            root.SetParent(parent, false);           // streamed with the canal pieces around it
            root.position = new Vector3(bridge.x, quay, zc);
            var bars = new List<(Vector3 at, Vector3 size)>();

            // A run of solid railing between two points on the ground plan; drawn = also build the ironwork.
            void Rail(float ax, float az, float bx, float bz, bool drawn)
            {
                var a = new Vector3(ax - bridge.x, 0f, az - zc);
                var b = new Vector3(bx - bridge.x, 0f, bz - zc);
                bool alongX = Mathf.Abs(b.x - a.x) > Mathf.Abs(b.z - a.z);
                float len = (b - a).magnitude;
                if (len < 0.05f) return;
                Vector3 mid = (a + b) * 0.5f;
                Vector3 Size(float l, float h, float d) => alongX ? new Vector3(l, h, d) : new Vector3(d, h, l);
                var box = new GameObject("Railing").AddComponent<BoxCollider>();
                box.transform.SetParent(root, false);
                box.transform.localPosition = mid + Vector3.up * (RailTop * 0.5f);
                box.size = Size(len, RailTop, 0.12f);
                if (!drawn) return;
                bars.Add((mid + Vector3.up * (RailTop - 0.04f), Size(len, 0.08f, 0.06f)));
                bars.Add((mid + Vector3.up * 0.16f, Size(len, 0.05f, 0.04f)));
                int n = Mathf.Max(1, Mathf.RoundToInt(len / 0.16f));
                for (int i = 0; i <= n; i++)
                {
                    bool post = i == 0 || i == n;
                    float w = post ? 0.09f : 0.025f;
                    bars.Add((Vector3.Lerp(a, b, i / (float)n) + Vector3.up * (RailTop * 0.5f), new Vector3(w, RailTop, w)));
                }
            }

            // Along both quays, leaving the bridges open.
            var gaps = props.Where(p => p.m == "CanalStreetBridge").Select(p => (x: p.x, half: 7f)).ToList();
            gaps.Add((bridge.x, 4.1f));
            gaps.Sort((a, b) => a.x.CompareTo(b.x));
            foreach (float side in new[] { -1f, 1f })
            {
                float from = x0;
                foreach (var g in gaps) { Rail(from, zc + side * 12f, g.x - g.half, zc + side * 12f, false); from = g.x + g.half; }
                Rail(from, zc + side * 12f, x1, zc + side * 12f, false);
            }
            Rail(x0, zc - 12f, x0, zc + 12f, false);
            Rail(x1, zc - 12f, x1, zc + 12f, false);

            // The steps down from the end blocks' quays (Blender x 4 to 10, y +; Unity turns both round).
            foreach (var e in ends)
            {
                var turn = Quaternion.Euler(0f, e.r, 0f);
                Vector3 a = turn * new Vector3(-3.95f, 0f, -12f), b = turn * new Vector3(-10.05f, 0f, -12f);
                Rail(e.x + a.x, e.z + a.z, e.x + b.x, e.z + b.z, true);
            }
            // The Canal Bridge block's steps are cut into the quay itself: a railing round three sides of each well.
            foreach (float side in new[] { -1f, 1f })
            {
                float l = bridge.x - 19.95f, r = bridge.x - 16.05f, near = zc + side * 12f, far = zc + side * 14.6f;
                Rail(l, far, r, far, true);
                Rail(l, near, l, far, true);
                Rail(r, near, r, far, true);
            }

            var go = new GameObject("Ironwork");
            go.transform.SetParent(root, false);
            var mesh = BarMesh(bars);
            AssetDatabase.CreateAsset(mesh, Gen + "/CanalRailings.asset");
            go.AddComponent<MeshFilter>().sharedMesh = mesh;
            go.AddComponent<MeshRenderer>().sharedMaterial = Mat("t_iron");

            var guard = holder.gameObject.AddComponent<CanalGuard>();
            guard.x0 = x0; guard.x1 = x1;
            guard.z0 = zc - 14.6f; guard.z1 = zc + 14.6f;
            guard.quayY = quay;
            guard.bridges = gaps.Select(g => g.x).ToArray();
        }

        static Mesh BarMesh(List<(Vector3 at, Vector3 size)> bars)
        {
            var v = new List<Vector3>();
            var nrm = new List<Vector3>();
            var uv = new List<Vector2>();
            var tri = new List<int>();
            var faces = new[] { Vector3.right, Vector3.left, Vector3.up, Vector3.down, Vector3.forward, Vector3.back };
            foreach (var (at, size) in bars)
                foreach (var f in faces)
                {
                    // u and w lie in the face, with cross(u, w) = f in Unity's left-handed space: clockwise from outside
                    Vector3 u = Mathf.Abs(f.y) > 0.5f ? Vector3.right : Vector3.up;
                    Vector3 w = Vector3.Cross(f, u);
                    Vector3 h = size * 0.5f, c = at + Vector3.Scale(f, h), hu = Vector3.Scale(u, h), hw = Vector3.Scale(w, h);
                    int k = v.Count;
                    foreach (var (a, b) in new[] { (-1f, -1f), (1f, -1f), (1f, 1f), (-1f, 1f) })
                    {
                        v.Add(c + hu * a + hw * b);
                        nrm.Add(f);
                        uv.Add(new Vector2(a * hu.magnitude, b * hw.magnitude));
                    }
                    tri.AddRange(new[] { k, k + 1, k + 2, k, k + 2, k + 3 });
                }
            var mesh = new Mesh { name = "CanalRailings" };
            if (v.Count > 65000) mesh.indexFormat = UnityEngine.Rendering.IndexFormat.UInt32;
            mesh.SetVertices(v);
            mesh.SetNormals(nrm);
            mesh.SetUVs(0, uv);
            mesh.SetTriangles(tri, 0);
            mesh.RecalculateBounds();
            mesh.RecalculateTangents();
            return mesh;
        }

        /// <summary>When the build saves the game scene: walks a body at the canal every half meter along both quays
        /// and both ends, and fails a batch-mode build if any way in is left (B1530). Lines start "[World] canal".</summary>
        [InitializeOnLoad]
        static class CanalCheck
        {
            static bool done;

            static CanalCheck()
            {
                EditorSceneManager.sceneSaving += (scene, path) =>
                {
                    if (done || !path.EndsWith("/Ranch.unity")) return;
                    done = true;
                    int bad = Run();
                    if (bad > 0 && Application.isBatchMode)
                    {
                        Debug.LogError($"[World] canal check failed: {bad} ways into the canal (B1530)");
                        EditorApplication.Exit(1);
                    }
                };
            }

            static int Run()
            {
                var g = Object.FindFirstObjectByType<CanalGuard>(FindObjectsInactive.Include);
                if (g == null) return 0;
                Physics.SyncTransforms();
                int bad = 0, tried = 0;
                float zc = (g.z0 + g.z1) * 0.5f;
                void Try(Vector3 from, Vector3 dir, float reach)
                {
                    tried++;
                    // a walker's middle, from the quay (and from up on the 0.3 m coping) toward the water
                    if (Physics.SphereCast(from + Vector3.up * 1.0f, 0.15f, dir, out _, reach, ~0, QueryTriggerInteraction.Ignore)) return;
                    bad++;
                    if (bad <= 20) Debug.Log($"[World] canal FAIL: open way in at ({from.x:F1}, {from.z:F1})");
                }
                for (float x = g.x0 + 0.5f; x < g.x1 - 0.5f; x += 0.5f)
                {
                    bool bridge = false;
                    for (int i = 0; i < g.bridges.Length; i++) if (Mathf.Abs(x - g.bridges[i]) < 7.4f) bridge = true;
                    if (bridge) continue;
                    foreach (float s in new[] { -1f, 1f })
                        Try(new Vector3(x, g.quayY, zc + s * 13.2f), Vector3.back * s, 2.2f);
                }
                for (float z = zc - 11.5f; z <= zc + 11.5f; z += 0.5f)
                {
                    Try(new Vector3(g.x0 - 1f, g.quayY, z), Vector3.right, 2f);
                    Try(new Vector3(g.x1 + 1f, g.quayY, z), Vector3.left, 2f);
                }
                Debug.Log($"[World] canal: {tried} ways in tried, {bad} open");
                return bad;
            }
        }
    }
}
