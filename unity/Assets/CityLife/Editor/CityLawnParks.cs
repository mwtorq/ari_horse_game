using System;
using System.Collections.Generic;
using System.Linq;
using UnityEditor;
using UnityEngine;
using UnityEngine.Rendering;

namespace CityLife.EditorTools
{
    /// <summary>
    /// The city's small parks (B2241). One block in ten away from downtown is a lawn (make_world.py CITY_PARKS, the model
    /// CityLawnBlock), and a lawn was all it was: six trees wherever the dice put them and two benches in the open, 20 cm over
    /// the grass. Each now has brick walks from the middle of its four sides to a brick square with one of the city's
    /// gardens on it (<see cref="CityLifeBuild"/>.LotGardens moves those in), the benches beside the walks on paving of their
    /// own, and shade trees on the four lawns between, clear of the walks (WorldTown.ClearTrees and LandmarkTrees, which plant
    /// <see cref="Trees"/>). The paving is one small mesh for all of them.
    /// </summary>
    public static class CityLawnParks
    {
        public const float Lawn = 0.05f;                       // the ground is this far under the model's own zero (make_world.py)
        const float Top = 0.055f, Walk = 1.5f, Square = 12.6f, End = 26.9f, Side = 0.25f, Rim = 0.16f;       // the paving over the lawn; half widths; the sidewalk's edge; its height there; the stone edging
        const float BenchAt = 17f, BenchOut = 2.35f;

        /// <summary>The middles of the gardens, on the paving, for LotGardens.</summary>
        public static readonly List<Vector3> Gardens = new List<Vector3>();

        /// <summary>The trees of one park as world.json tree entries (x, z, kind, scale, yaw): up to three on each of its four lawns, moved and
        /// left out by the park's own place, so no two parks look the same and every build gives the same ones.</summary>
        public static IEnumerable<float> Trees(float x, float z)
        {
            int n = 0;
            float Dice() { n++; return Mathf.Repeat(Mathf.Sin(x * 12.9898f + z * 78.233f + n * 37.719f) * 43758.55f, 1f); }
            for (int k = 0; k < 4; k++)
            {
                float sx = k % 2 == 0 ? -1f : 1f, sz = k < 2 ? -1f : 1f;
                foreach (var (ax, az, chance) in new[] { (19.8f, 19.8f, 1f), (7.6f, 20.6f, 0.72f), (20.6f, 8.4f, 0.72f) })
                {
                    float there = Dice(), dx = Dice() * 2.4f - 1.2f, dz = Dice() * 2.4f - 1.2f, kind = Mathf.Min(2f, Mathf.Floor(Dice() * 3f)), size = Mathf.Lerp(0.62f, 0.92f, Dice()), yaw = Dice() * 360f;
                    if (there > chance) continue;
                    yield return x + sx * ax + dx; yield return z + sz * az + dz; yield return kind; yield return size; yield return yaw;
                }
            }
        }

        /// <summary>The walks, the square and the benches' places, zero at the lawn in the middle of the park. Submesh 0 is brick, 1 stone.</summary>
        public static Mesh Paving()
        {
            var v = new List<Vector3>(); var n = new List<Vector3>(); var uv = new List<Vector2>();
            var tri = new[] { new List<int>(), new List<int>() };
            void Face(int sub, Vector3 want, params Vector3[] p)
            {
                int at = v.Count;
                Vector3 up = Vector3.Cross(p[1] - p[0], p[2] - p[0]).normalized;
                bool turn = Vector3.Dot(up, want) < 0f;
                if (turn) up = -up;
                float meters = sub == 0 ? 6f : 4f;                         // what the two pictures cover (build_town_art.py UV)
                foreach (var q in p)
                {
                    v.Add(q); n.Add(up);
                    uv.Add((Mathf.Abs(want.y) > 0.5f ? new Vector2(q.x, q.z) : Mathf.Abs(want.x) > 0.5f ? new Vector2(q.z, q.y) : new Vector2(q.x, q.y)) / meters);
                }
                tri[sub].AddRange(turn ? new[] { at, at + 2, at + 1, at, at + 3, at + 2 } : new[] { at, at + 1, at + 2, at, at + 2, at + 3 });
            }
            // One slab from a to b along the way out (d), from side s0 to s1 (along r), its top rising from h0 to h1, with the walls that show.
            void Slab(int sub, Vector3 d, float a, float b, float s0, float s1, float h0, float h1, bool lo, bool hi)
            {
                var r = new Vector3(d.z, 0f, -d.x);
                Vector3 P(float along, float side, float y) => d * along + r * side + Vector3.up * y;
                Face(sub, Vector3.up, P(a, s0, h0), P(b, s0, h1), P(b, s1, h1), P(a, s1, h0));
                if (lo) Face(sub, -r, P(a, s0, -0.06f), P(b, s0, -0.06f), P(b, s0, h1), P(a, s0, h0));
                if (hi) Face(sub, r, P(a, s1, -0.06f), P(b, s1, -0.06f), P(b, s1, h1), P(a, s1, h0));
            }
            float inner = Square - Rim, lip = Top + 0.012f;
            Slab(0, Vector3.forward, -inner, inner, -inner, inner, Top, Top, false, false);
            for (int k = 0; k < 4; k++)
            {
                Vector3 d = Quaternion.Euler(0f, 90f * k, 0f) * Vector3.forward;
                d = new Vector3(Mathf.Round(d.x), 0f, Mathf.Round(d.z));
                // the square's stone edge on this side, open where the walk comes in
                var r = new Vector3(d.z, 0f, -d.x);
                foreach (float s in new[] { -1f, 1f })
                {
                    Vector3 from = d * Square + r * (s * (Walk - Rim)), to = d * Square + r * (s * Square), back = d * -Rim;
                    Face(1, Vector3.up, from + Vector3.up * lip, to + Vector3.up * lip, to + back + Vector3.up * lip, from + back + Vector3.up * lip);
                    Face(1, d, from + Vector3.up * -0.06f, to + Vector3.up * -0.06f, to + Vector3.up * lip, from + Vector3.up * lip);
                    Face(1, -d, from + back + Vector3.up * Top, to + back + Vector3.up * Top, to + back + Vector3.up * lip, from + back + Vector3.up * lip);
                }
                // the walk: level, then up to the sidewalk over its last 2 m
                float ramp = End - 2.3f, w = Walk - Rim;
                Slab(0, d, inner, ramp, -w, w, Top, Top, false, false);
                Slab(0, d, ramp, End, -w, w, Top, Side, false, false);
                foreach (float s in new[] { -1f, 1f })
                {
                    float s0 = s < 0f ? -Walk : w, s1 = s < 0f ? -w : Walk;
                    Slab(1, d, Square, ramp, s0, s1, lip, lip, true, true);
                    Slab(1, d, ramp, End, s0, s1, lip, Side + 0.004f, true, true);
                }
            }
            // where the two benches stand: brick beside the walks along x, with the same edge
            foreach (float s in new[] { -1f, 1f })
            {
                var d = new Vector3(s, 0f, 0f);                             // out along the walk; its r is then -s on z
                float a = BenchAt - 1.25f, b = BenchAt + 1.25f, near = Walk, far = BenchOut + 0.62f;
                Slab(0, d, a + Rim, b - Rim, near, far - Rim, Top, Top, false, false);
                Slab(1, d, a, b, far - Rim, far, lip, lip, true, true);
                foreach (var (p, q) in new[] { (a, a + Rim), (b - Rim, b) })
                {
                    Slab(1, d, p, q, near, far - Rim, lip, lip, false, false);
                    var r = new Vector3(d.z, 0f, -d.x);
                    float face = p == a ? p : q;
                    Face(1, p == a ? -d : d, d * face + r * near + Vector3.up * -0.06f, d * face + r * far + Vector3.up * -0.06f, d * face + r * far + Vector3.up * lip, d * face + r * near + Vector3.up * lip);
                }
            }
            var mesh = new Mesh { name = "City_Park_Walks" };
            mesh.SetVertices(v); mesh.SetNormals(n); mesh.SetUVs(0, uv);
            mesh.subMeshCount = 2;
            mesh.SetTriangles(tri[0], 0); mesh.SetTriangles(tri[1], 1);
            mesh.RecalculateTangents();
            mesh.RecalculateBounds();
            return mesh;
        }

        /// <summary>Lays the paving in every small park, sets its two benches beside the walks and keeps the grass off.</summary>
        public static string Build(Transform root, Transform world, IEnumerable<Vector3> parks)
        {
            const string mats = "Assets/World/Generated/Materials/";
            Gardens.Clear();
            var brick = AssetDatabase.LoadAssetAtPath<Material>(mats + "Town_c_court.mat");
            var stone = AssetDatabase.LoadAssetAtPath<Material>(mats + "Town_c_curb.mat");
            if (brick == null || stone == null) { Debug.LogWarning("[CityLife] small parks FAIL: no Town_c_court or Town_c_curb material"); return "none"; }
            var benches = world.gameObject.scene.GetRootGameObjects().SelectMany(g => g.GetComponentsInChildren<Transform>(true))
                .Where(t => t.name.Contains("Bench") && (t.parent == null || !t.parent.name.Contains("Bench"))).ToList();
            var mesh = Paving();
            var holder = new GameObject("City small parks").transform;
            holder.SetParent(root, false);
            holder.position = Vector3.zero;
            var bare = new List<Vector4>(); var mown = new List<Vector4>();
            int made = 0, moved = 0;
            foreach (var at in parks)
            {
                var ground = at + Vector3.down * Lawn;
                var go = new GameObject("CityPark_" + made);
                go.transform.SetParent(holder, false);
                go.transform.position = ground;
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                var mr = go.AddComponent<MeshRenderer>();
                mr.sharedMaterials = new[] { brick, stone };
                mr.shadowCastingMode = ShadowCastingMode.Off;
                go.AddComponent<MeshCollider>().sharedMesh = mesh;
                var lod = go.AddComponent<LODGroup>();
                lod.fadeMode = LODFadeMode.None;
                lod.SetLODs(new[] { new LOD(0.17f, new Renderer[] { mr }) });        // gone past about 270 m, where the walks are thin lines
                lod.RecalculateBounds();
                Gardens.Add(ground + Vector3.up * Top);
                bare.Add(new Vector4(at.x - Square - 0.6f, at.z - Square - 0.6f, at.x + Square + 0.6f, at.z + Square + 0.6f));
                bare.Add(new Vector4(at.x - End, at.z - Walk - 0.6f, at.x + End, at.z + Walk + 0.6f));
                bare.Add(new Vector4(at.x - Walk - 0.6f, at.z - End, at.x + Walk + 0.6f, at.z + End));
                mown.Add(new Vector4(at.x - 27f, at.z - 27f, at.x + 27f, at.z + 27f));
                foreach (float s in new[] { -1f, 1f })
                {
                    // the world's own bench 12 m from the middle, its seat toward it
                    var old = benches.FirstOrDefault(t => Mathf.Abs(t.position.x - at.x - s * 12f) < 0.5f && Mathf.Abs(t.position.z - at.z) < 0.5f);
                    if (old == null) continue;
                    // out along +x the walk's right hand is -z, and out along -x it is +z; the seat looks across the walk
                    old.rotation = Quaternion.Euler(0f, 90f, 0f) * old.rotation;
                    old.position = new Vector3(at.x + s * BenchAt, ground.y + Top, at.z - s * BenchOut);
                    var pad = new Vector2(at.x + s * BenchAt, at.z - s * BenchOut);
                    bare.Add(new Vector4(pad.x - 1.8f, pad.y - 1.3f, pad.x + 1.8f, pad.y + 1.3f));
                    moved++;
                }
                made++;
            }
            var grass = UnityEngine.Object.FindFirstObjectByType<global::World.WorldGrass>(FindObjectsInactive.Include);
            if (grass != null)
            {
                grass.streetEdges = (grass.streetEdges ?? new Vector4[0]).Concat(bare).ToArray();
                grass.mowedAreas = (grass.mowedAreas ?? new Vector4[0]).Concat(mown).ToArray();
                EditorUtility.SetDirty(grass);
            }
            else Debug.LogWarning("[CityLife] small parks FAIL: no WorldGrass, so grass may grow through the walks");
            if (moved != made * 2) Debug.LogWarning($"[CityLife] small parks FAIL: {moved} of {made * 2} benches found and set down");
            Physics.SyncTransforms();
            return $"{made} with brick walks, a garden in the middle and {moved} benches beside the walks";
        }
    }
}
