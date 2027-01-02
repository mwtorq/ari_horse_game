using System;
using System.Collections.Generic;
using System.Linq;
using Unity.Collections;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;

namespace World.EditorTools
{
    /// <summary>
    /// Feet stand on the ground you see (user, Dec 26, 2026, B1758: "iPhone feet are in the ground again", on the town square: its
    /// cobbles were drawn 22 cm over the ground that holds you up, and had no collider of their own). When the build saves the game
    /// scene, every placed model with a level floor of paving size is checked: a ray down from each piece of floor has to meet
    /// something solid within 10 cm. A floor drawn higher than that hides the feet of whoever walks there. Each failure is logged as
    /// "[World] sink FAIL model: ..." and fails a batch-mode build: give the model a collider ("col" in make_world.py), or a floor
    /// box in its builder.
    /// </summary>
    [InitializeOnLoad]
    public static class SinkCheck
    {
        const float Slack = 0.10f, Deep = 0.6f, Paving = 6f;      // m, m, and square meters of floor over nothing
        // Not walked on: the rails run beside the way, and their bed is a slope the ground comes up through.
        // HutSnow is the snow lying on the Trapper's Cabin's two roofs, which nobody stands on: its porch roof is flat enough to count as a floor (build 3771).
        static readonly HashSet<string> Skip = new HashSet<string> { "RailTrack", "HutSnow" };
        static bool done;

        static SinkCheck()
        {
            EditorSceneManager.sceneSaving += (scene, path) =>
            {
                if (done || !path.EndsWith("/Ranch.unity")) return;
                done = true;
                int bad = Run();
                if (bad > 0 && Application.isBatchMode)
                {
                    Debug.LogError($"[World] sink check failed: {bad} floors are drawn over the ground that holds you up (B1758)");
                }
                SceneChecks.Report(bad > 0);     // the build stops when every check has reported
            };
        }

        public static int Run()
        {
            Physics.SyncTransforms();
            var places = UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsInactive.Include, FindObjectsSortMode.None).FirstOrDefault(t => t.name == "Places" && t.childCount > 1000);
            if (places == null) { Debug.LogWarning("[World] sink check: no Places in the scene"); return 0; }
            int bad = 0, seen = 0;
            var once = new HashSet<string>();
            var notes = new List<(float sunk, string say)>();
            var floors = new Dictionary<Mesh, List<(Vector3 at, float area)>>();
            foreach (Transform place in places)
            {
                if (Skip.Contains(place.name) || !place.gameObject.activeInHierarchy || place.position.y < -3f) continue;
                // A building with colliders of its own is looked at once and only noted: a rug or a stage there may be meant to be off
                // the way. Ground laid on the terrain fails the build.
                bool built = place.name != "PlazaCobble" && place.GetComponentInChildren<Collider>(true) != null;
                if (built && !once.Add(place.name)) continue;
                float sunk = 0f, worst = 0f;
                Vector3 where = Vector3.zero;
                foreach (var mf in place.GetComponentsInChildren<MeshFilter>())
                {
                    if (mf.sharedMesh == null) continue;
                    if (!floors.TryGetValue(mf.sharedMesh, out var level)) floors[mf.sharedMesh] = level = Level(mf);
                    float scale = Mathf.Abs(mf.transform.lossyScale.x * mf.transform.lossyScale.z);
                    foreach (var (at, area) in level)
                    {
                        if (built && area * scale < 0.3f) continue;
                        Vector3 p = mf.transform.TransformPoint(at);
                        if (!Physics.Raycast(p + Vector3.up * 0.03f, Vector3.down, out RaycastHit hit, Deep, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore)) continue;
                        float over = p.y - hit.point.y;
                        if (over < Slack) continue;
                        sunk += area * scale;
                        if (over > worst) { worst = over; where = p; }
                    }
                }
                seen++;
                if (sunk < Paving) continue;
                if (built) { notes.Add((sunk, $"{place.name} {sunk:0} m2 up to {worst * 100f:0} cm at {where}")); continue; }
                bad++;
                Debug.LogWarning($"[World] sink FAIL {place.name}: {sunk:0} square meters of its floor are drawn up to {worst * 100f:0} cm over the ground, worst at {where}");
            }
            if (notes.Count > 0) Debug.Log($"[World] sink notes: {notes.Count} buildings with floor over nothing solid, the most in {string.Join("; ", notes.OrderByDescending(n => n.sunk).Take(15).Select(n => n.say))}");
            Debug.Log($"[World] sink check (B1758): {seen} models, {bad} with a floor your feet sink into");
            return bad;
        }

        /// <summary>The level pieces of a mesh, facing up, in its own space: the middle and the area of each.</summary>
        static List<(Vector3 at, float area)> Level(MeshFilter mf)
        {
            var found = new List<(Vector3, float)>();
            if (mf.sharedMesh.vertexCount == 0) return found;
            using var data = MeshUtility.AcquireReadOnlyMeshData(mf.sharedMesh);         // reads models that are not readable too
            using var verts = new NativeArray<Vector3>(data[0].vertexCount, Allocator.TempJob);
            data[0].GetVertices(verts);
            Vector3 up = mf.transform.InverseTransformDirection(Vector3.up);
            for (int s = 0; s < data[0].subMeshCount; s++)
            {
                var sub = data[0].GetSubMesh(s);
                if (sub.topology != MeshTopology.Triangles) continue;
                using var tris = new NativeArray<int>(sub.indexCount, Allocator.TempJob);
                data[0].GetIndices(tris, s);
                for (int i = 0; i + 2 < tris.Length; i += 3)
                {
                    Vector3 a = verts[tris[i]], b = verts[tris[i + 1]], c = verts[tris[i + 2]], n = Vector3.Cross(b - a, c - a);
                    float twice = n.magnitude;
                    if (twice < 1e-7f || Vector3.Dot(n / twice, up) < 0.95f) continue;
                    found.Add(((a + b + c) / 3f, twice * 0.5f));
                }
            }
            return found;
        }
    }
}
