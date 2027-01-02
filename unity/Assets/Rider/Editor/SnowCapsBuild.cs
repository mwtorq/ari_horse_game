using System.Collections.Generic;
using Ranch;
using UnityEditor;
using UnityEngine;

namespace Rider.EditorTools
{
    /// <summary>
    /// Finds every fence that snow can lie on and makes the caps for <see cref="SnowCaps"/> (B2338): the ranch's fences and
    /// gate whole and broken, and the country's rails, pickets, track rails and hitching rails. Not under a roof, and not
    /// on sand or red rock, which stay bare in winter.
    /// </summary>
    public static class SnowCapsBuild
    {
        static readonly HashSet<string> Fences = new HashSet<string>
        {
            "FenceBoard", "FenceBoardBrokenA", "FenceBoardBrokenB", "FenceBoardBrokenC", "FencePicket", "FencePicketBroken",
            "FencePost", "FenceGate", "FenceGateBroken", "FenceRail", "FenceRailPost", "PicketFence", "PicketGate", "TrackRail", "TrackGate", "HitchRail",
        };

        public static void Build(string gen)
        {
            var old = Object.FindFirstObjectByType<SnowCaps>();
            if (old != null) Object.DestroyImmediate(old.gameObject);
            Physics.SyncTransforms();

            var meshes = new List<Mesh>();
            var fences = new List<MeshFilter>();
            var kinds = new List<byte>();
            var caps = new List<Mesh>();
            int roofed = 0, dry = 0;
            string path = gen + "/SnowCaps.asset", matPath = gen + "/SnowCap.mat";
            AssetDatabase.DeleteAsset(path);
            foreach (var f in Object.FindObjectsByType<MeshFilter>(FindObjectsInactive.Include, FindObjectsSortMode.InstanceID))
            {
                var mesh = f.sharedMesh;
                if (mesh == null || !Fences.Contains(mesh.name)) continue;
                Vector3 at = f.transform.position;
                if (Bare(at)) { dry++; continue; }
                if (Roofed(f)) { roofed++; continue; }
                int k = meshes.IndexOf(mesh);
                if (k < 0)
                {
                    if (meshes.Count > 250) continue;
                    k = meshes.Count;
                    meshes.Add(mesh);
                    for (int v = 0; v < SnowCaps.Kinds; v++) caps.Add(Cap(f, v));
                }
                fences.Add(f);
                kinds.Add((byte)k);
            }
            if (fences.Count == 0) { Debug.LogWarning("[Rider] snow caps: no fence found"); return; }

            bool first = true;
            foreach (var c in caps)
            {
                if (c == null) continue;
                if (first) AssetDatabase.CreateAsset(c, path); else AssetDatabase.AddObjectToAsset(c, path);
                first = false;
            }
            var mat = AssetDatabase.LoadAssetAtPath<Material>(matPath);
            if (mat == null)
            {
                mat = new Material(Shader.Find("Universal Render Pipeline/Lit")) { name = "SnowCap" };
                AssetDatabase.CreateAsset(mat, matPath);
            }
            mat.SetColor("_BaseColor", new Color(0.93f, 0.95f, 0.98f));
            mat.SetFloat("_Smoothness", 0.12f);
            mat.SetFloat("_Metallic", 0f);
            mat.enableInstancing = true;                     // SnowCaps draws every cap of a kind in one go
            EditorUtility.SetDirty(mat);

            var made = new GameObject("Snow Caps").AddComponent<SnowCaps>();
            made.fences = fences.ToArray();
            made.kind = kinds.ToArray();
            made.caps = caps.ToArray();
            made.snow = mat;
            int points = 0;
            foreach (var c in caps) if (c != null) points += c.vertexCount;
            Debug.Log($"[Rider] snow caps: {fences.Count} fences of {meshes.Count} kinds, {points} points in all; left bare: {dry} on sand or red rock, {roofed} under a roof");
        }

        /// <summary>The axis of a mesh's own space that lies closest to a direction in the world.</summary>
        static Vector3 Axis(Transform t, Vector3 world)
        {
            Vector3 d = t.InverseTransformDirection(world);
            float x = Mathf.Abs(d.x), y = Mathf.Abs(d.y), z = Mathf.Abs(d.z);
            return x >= y && x >= z ? new Vector3(Mathf.Sign(d.x), 0f, 0f) : y >= z ? new Vector3(0f, Mathf.Sign(d.y), 0f) : new Vector3(0f, 0f, Mathf.Sign(d.z));
        }

        static Mesh Cap(MeshFilter f, int variant)
        {
            Vector3[] v;
            var t = new List<int>();
            // the models are not readable in the game, so they are read the editor's way
            using (var data = MeshUtility.AcquireReadOnlyMeshData(f.sharedMesh))
            {
                var d = data[0];
                using (var got = new Unity.Collections.NativeArray<Vector3>(d.vertexCount, Unity.Collections.Allocator.Temp))
                {
                    d.GetVertices(got);
                    v = got.ToArray();
                }
                for (int s = 0; s < d.subMeshCount; s++)
                    using (var got = new Unity.Collections.NativeArray<int>(d.GetSubMesh(s).indexCount, Unity.Collections.Allocator.Temp))
                    {
                        d.GetIndices(got, s);
                        t.AddRange(got.ToArray());
                    }
            }
            Vector3 up = Axis(f.transform, Vector3.up), along = Mathf.Abs(up.x) > 0.5f ? Vector3.forward : Vector3.right, across = Vector3.Cross(up, along);
            float unit = 1f / Mathf.Max(1e-4f, f.transform.TransformVector(up).magnitude);
            var points = new List<Vector3>();
            var tris = new List<int>();
            SnowCaps.Shape(v, t.ToArray(), up, along, across, unit, variant + 1, points, tris);
            if (tris.Count == 0) { Debug.LogWarning("[Rider] snow caps: no flat top on " + f.sharedMesh.name); return null; }
            var m = new Mesh { name = f.sharedMesh.name + "_Snow" + variant };
            m.SetVertices(points);
            m.SetTriangles(tris, 0);
            m.RecalculateNormals();
            m.RecalculateBounds();
            return m;
        }

        static bool Roofed(MeshFilter f)
        {
            Vector3 from = f.TryGetComponent<MeshRenderer>(out var r) ? r.bounds.center : f.transform.position;
            from.y = (r != null ? r.bounds.max.y : from.y + 1.5f) + 0.1f;
            foreach (var hit in Physics.RaycastAll(from, Vector3.up, 12f, ~0, QueryTriggerInteraction.Ignore))
                if (!(hit.collider is TerrainCollider) && !hit.collider.transform.IsChildOf(f.transform)) return true;
            return false;
        }

        static bool Bare(Vector3 p)
        {
            foreach (var land in Terrain.activeTerrains)
            {
                var d = land.terrainData;
                Vector3 o = p - land.transform.position;
                if (o.x < 0f || o.z < 0f || o.x >= d.size.x || o.z >= d.size.z) continue;
                int res = d.alphamapResolution;
                var w = d.GetAlphamaps(Mathf.Min(res - 1, (int)(o.x / d.size.x * res)), Mathf.Min(res - 1, (int)(o.z / d.size.z * res)), 1, 1);
                float dry = 0f;
                var layers = d.terrainLayers;
                for (int l = 0; l < layers.Length && l < w.GetLength(2); l++)
                {
                    string n = layers[l] != null ? layers[l].name.ToLowerInvariant() : "";
                    if (n.Contains("sand") || n.Contains("beach") || n.Contains("redrock")) dry += w[0, 0, l];
                }
                return dry > 0.4f;
            }
            return false;
        }
    }
}
