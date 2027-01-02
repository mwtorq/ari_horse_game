using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEngine;
using UnityEngine.Rendering;

namespace World.EditorTools
{
    /// <summary>
    /// Eastfield Orchard (B2220; build 3765: the still named for it showed a wild wood). Its rows of small trees are in the world
    /// data, but the woods laid after them put some ninety full-grown trees between the rows, which hid them. Those are taken out
    /// here, up to the orchard's sign, and the small trees carry apples: real round ones in the leaves, windfalls under them, and
    /// crates and ladders at the ends of the rows.
    /// </summary>
    public static class WorldOrchard
    {
        static readonly Vector2 Middle = new Vector2(2700f, -520f);        // make_world.py P["orchard"]; rows 7.5 m apart run along z
        const float RowsX = 53.5f, RowsZ = 36.5f, Small = 0.56f, Apple = 0.047f;

        [Serializable] class Spots { public float[] apples; }

        static bool InRows(float x, float z) => Mathf.Abs(x - Middle.x) < RowsX && Mathf.Abs(z - Middle.y) < RowsZ;

        /// <summary>The trees of the world without the wild ones among the orchard's rows and on the grass before its sign.</summary>
        public static float[] Clear(float[] trees)
        {
            var keep = new List<float>(trees.Length);
            int gone = 0;
            for (int i = 0; i + 4 < trees.Length; i += 5)
            {
                float x = trees[i] - Middle.x, z = trees[i + 1] - Middle.y;
                bool ours = InRows(trees[i], trees[i + 1]) && trees[i + 3] < Small;
                if (!ours && Mathf.Abs(x) < RowsX + 9f && z > -RowsZ - 9f && z < 72f) { gone++; continue; }
                for (int k = 0; k < 5; k++) keep.Add(trees[i + k]);
            }
            Debug.Log($"[World] orchard: {gone} wild trees cleared from the rows");
            return keep.ToArray();
        }

        /// <summary>Hangs the apples. trees: x, z, kind, size, turn for each tree, as the terrain has them.</summary>
        public static void Build(Transform holder, float[] trees, string data, string art, string gen, Material wood)
        {
            var spots = JsonUtility.FromJson<Spots>(File.ReadAllText(Path.GetFullPath(data + "/orchard_apples.json"))).apples;
            var skin = AssetDatabase.LoadAssetAtPath<Texture2D>(art + "/Textures/orchard_apple_diff.jpg");
            if (spots == null || spots.Length < 30 || skin == null) { Debug.LogWarning("[World] orchard FAIL: no apple places or no apple skin"); return; }
            var mat = new Material(Shader.Find("Universal Render Pipeline/Lit")) { name = "OrchardApple", enableInstancing = true };
            mat.SetTexture("_BaseMap", skin);
            mat.SetFloat("_Smoothness", 0.42f);
            AssetDatabase.CreateAsset(mat, gen + "/Materials/OrchardApple.mat");

            var root = new GameObject("Eastfield Orchard").transform;
            root.SetParent(holder, false);
            var harvest = new GameObject("Harvest").transform;
            harvest.SetParent(root, false);
            root.gameObject.AddComponent<OrchardHarvest>().harvest = harvest.gameObject;

            var rnd = new System.Random(2220);
            float R(float lo, float hi) => lo + (hi - lo) * (float)rnd.NextDouble();
            var patches = new Dictionary<Vector2Int, Shape>();
            var ours = Enumerable.Range(0, trees.Length / 5).Select(i => i * 5).Where(i => InRows(trees[i], trees[i + 1]) && trees[i + 3] < Small).ToArray();
            int hung = 0;
            foreach (int i in ours)
            {
                float x = trees[i], z = trees[i + 1], s = trees[i + 3];
                // the same build and turn as WorldBuilder.BuildTile gives the tree
                var shape = WorldBuilder.TreeShape(x, z);
                float wide = s * shape.x, tall = s * shape.y;
                var turn = Quaternion.Euler(0f, trees[i + 4], 0f);
                var foot = new Vector3(x, WorldBuilder.GroundAt(x, z), z);
                var key = new Vector2Int(Mathf.FloorToInt((x - Middle.x) / 23f), Mathf.FloorToInt((z - Middle.y) / 18f));
                if (!patches.TryGetValue(key, out var patch)) patches[key] = patch = new Shape(new Vector3(x, foot.y, z));
                bool yellow = rnd.NextDouble() < 0.18;
                for (int k = 0; k + 2 < spots.Length; k += 3)
                {
                    if (rnd.NextDouble() < 0.12) continue;
                    var spur = foot + turn * new Vector3(spots[k] * wide, spots[k + 1] * tall, spots[k + 2] * wide);
                    for (int c = rnd.NextDouble() < 0.45 ? 1 : 2; c > 0; c--)        // singly or in pairs, as they grow
                    {
                        var by = c == 1 ? Vector3.zero : new Vector3(R(-0.07f, 0.07f), R(-0.06f, 0.02f), R(-0.07f, 0.07f)).normalized * 0.085f;
                        patch.Ball(spur + by, Apple * R(0.85f, 1.15f), turn * Quaternion.Euler(R(-25f, 25f), R(0f, 360f), R(-25f, 25f)), yellow, 3);
                        hung++;
                    }
                }
                for (int k = rnd.Next(2, 7); k > 0; k--)                     // windfalls
                {
                    float a = R(0f, 6.283f), d = R(0.5f, 2.1f), fx = x + Mathf.Cos(a) * d, fz = z + Mathf.Sin(a) * d;
                    patch.Ball(new Vector3(fx, WorldBuilder.GroundAt(fx, fz) + Apple * 0.8f, fz), Apple, Quaternion.Euler(R(0f, 360f), R(0f, 360f), 0f), yellow);
                }
            }
            int tris = 0;
            foreach (var p in patches) tris += p.Value.Make(harvest, "Apples " + p.Key.x + "," + p.Key.y, gen, mat, 0.25f);

            // Crates of picked apples, two and three together in the alleys by the sign's end, and a ladder up a tree beside them.
            int crates = 0, ladders = 0;
            foreach (float alley in new[] { -26.25f, -3.75f, 3.75f, 18.75f, 33.75f })
            {
                float ax = Middle.x + alley, az = Middle.y + R(22f, 30f);
                var boards = new Shape(new Vector3(ax, WorldBuilder.GroundAt(ax, az), az));
                var picked = new Shape(boards.at);
                for (int k = 0; k < 2 + rnd.Next(2); k++)
                {
                    float cx = ax + (alley > 0f ? 1.5f : -1.5f) + R(-0.1f, 0.1f), cz = az - k * 0.78f + R(-0.06f, 0.06f);
                    var lie = Quaternion.FromToRotation(Vector3.up, Slope(cx, cz)) * Quaternion.Euler(0f, R(-9f, 9f), 0f);
                    var at = new Vector3(cx, WorldBuilder.GroundAt(cx, cz), cz);
                    Crate(boards, picked, at, lie, R);
                    Solid(harvest, at, lie, new Vector3(0.5f, 0.32f, 0.62f), 0.16f);
                    crates++;
                }
                var tree = ours.OrderBy(i => (trees[i] - ax) * (trees[i] - ax) + (trees[i + 1] - az + 5f) * (trees[i + 1] - az + 5f)).FirstOrDefault();
                if (ours.Length > 0)
                {
                    // Leans from the alley into the crown, its foot 1.15 m out from the trunk.
                    float side = trees[tree] > ax ? -1f : 1f, lx = trees[tree] + side * 1.15f, lz = trees[tree + 1];
                    var at = new Vector3(lx, WorldBuilder.GroundAt(lx, lz) - 0.02f, lz);
                    var lean = Quaternion.LookRotation(new Vector3(-side, 0f, 0f)) * Quaternion.Euler(16f, 0f, 0f);
                    foreach (float e in new[] { -1f, 1f }) boards.Box(at + lean * new Vector3(e * 0.19f, 1.45f, 0f), new Vector3(0.045f, 2.9f, 0.07f), lean);
                    for (int k = 0; k < 9; k++) boards.Box(at + lean * new Vector3(0f, 0.3f + k * 0.3f, 0f), new Vector3(0.38f, 0.035f, 0.035f), lean);
                    ladders++;
                }
                tris += boards.Make(harvest, "Crates " + alley, gen, wood, 0.05f) + picked.Make(harvest, "Picked " + alley, gen, mat, 0.1f);
            }
            Debug.Log($"[World] orchard: {ours.Length} trees, {hung} apples in {patches.Count} patches, {crates} crates, {ladders} ladders, {tris} triangles");
            if (ours.Length < 100) Debug.LogWarning("[World] orchard FAIL: only " + ours.Length + " of its trees are in the world data");
        }

        static Vector3 Slope(float x, float z) => new Vector3(WorldBuilder.GroundAt(x - 0.5f, z) - WorldBuilder.GroundAt(x + 0.5f, z), 1f,
            WorldBuilder.GroundAt(x, z - 0.5f) - WorldBuilder.GroundAt(x, z + 0.5f)).normalized;

        static void Solid(Transform parent, Vector3 at, Quaternion lie, Vector3 size, float up)
        {
            var go = new GameObject("Crate");
            go.transform.SetParent(parent, false);
            go.transform.SetPositionAndRotation(at, lie);
            var box = go.AddComponent<BoxCollider>();
            box.size = size;
            box.center = Vector3.up * up;
        }

        /// <summary>A slatted picking crate, 50 by 62 cm and 32 cm high, heaped with apples.</summary>
        static void Crate(Shape wood, Shape apples, Vector3 at, Quaternion lie, Func<float, float, float> R)
        {
            void Slat(float x, float y, float z, float w, float h, float d) => wood.Box(at + lie * new Vector3(x, y, z), new Vector3(w, h, d), lie);
            Slat(0f, 0.02f, 0f, 0.48f, 0.025f, 0.60f);
            foreach (float s in new[] { -1f, 1f })
            {
                for (int k = 0; k < 3; k++)
                {
                    Slat(s * 0.24f, 0.07f + k * 0.10f, 0f, 0.014f, 0.085f, 0.62f);
                    Slat(0f, 0.07f + k * 0.10f, s * 0.30f, 0.47f, 0.085f, 0.014f);
                }
                foreach (float e in new[] { -1f, 1f }) Slat(s * 0.218f, 0.16f, e * 0.278f, 0.03f, 0.31f, 0.03f);
            }
            for (int ix = 0; ix < 5; ix++)
                for (int iz = 0; iz < 6; iz++)
                {
                    float x = (ix - 2f) * 0.088f, z = (iz - 2.5f) * 0.094f;
                    float heap = 0.05f * (1f - Mathf.Clamp01((x * x / 0.06f + z * z / 0.10f)));
                    apples.Ball(at + lie * new Vector3(x + R(-0.012f, 0.012f), 0.275f + heap + R(-0.012f, 0.012f), z + R(-0.012f, 0.012f)), 0.046f, Quaternion.Euler(R(-60f, 60f), R(0f, 360f), R(-60f, 60f)), false);
                }
        }

        /// <summary>Apples and boards gathered into one mesh about a middle point.</summary>
        class Shape
        {
            public readonly Vector3 at;
            readonly List<Vector3> v = new List<Vector3>(), n = new List<Vector3>();
            readonly List<Vector2> uv = new List<Vector2>();
            readonly List<int> t = new List<int>();
            public Shape(Vector3 at) { this.at = at; }

            /// <summary>An apple: five sides and four rings, drawn in at the stem and the eye, 40 triangles; with three rings it is the
            /// plainer apple up in a tree, 20 triangles, so a tree can hold twice as many.</summary>
            public void Ball(Vector3 c, float r, Quaternion turn, bool yellow, int rings = 4)
            {
                const int Sides = 5;
                int b = v.Count;
                for (int ring = 0; ring <= rings; ring++)
                {
                    float a = Mathf.PI * ring / rings, high = Mathf.Cos(a) * (ring == 0 ? 0.78f : ring == rings ? 0.88f : 0.95f);
                    float wide = ring == 0 || ring == rings ? (rings == 4 ? 0.12f : 0f) : Mathf.Sin(a) * (ring == 1 ? 1.12f : ring == 3 ? 0.9f : 1f);
                    for (int k = 0; k <= Sides; k++)
                    {
                        float q = 2f * Mathf.PI * k / Sides;
                        var p = new Vector3(Mathf.Cos(q) * wide, high, Mathf.Sin(q) * wide);
                        v.Add(c - at + turn * (p * r));
                        n.Add(turn * new Vector3(Mathf.Cos(q) * Mathf.Sin(a), Mathf.Cos(a), Mathf.Sin(q) * Mathf.Sin(a)).normalized);
                        uv.Add(new Vector2((yellow ? 0.5f : 0f) + 0.01f + 0.48f * k / Sides, 1f - ring / (float)rings));
                    }
                }
                for (int ring = 0; ring < rings; ring++)
                    for (int k = 0; k < Sides; k++)
                    {
                        int i = b + ring * (Sides + 1) + k, j = i + Sides + 1;
                        bool point = rings != 4;                            // both ends come to a point: one triangle a side there
                        if (!point || ring > 0) Tri(i, i + 1, j);
                        if (!point || ring < rings - 1) Tri(i + 1, j + 1, j);
                    }
            }

            void Tri(int a, int b, int c)
            {
                // Outward, whichever way the ring was counted.
                if (Vector3.Dot(Vector3.Cross(v[b] - v[a], v[c] - v[a]), n[a] + n[b] + n[c]) < 0f) (b, c) = (c, b);
                t.Add(a); t.Add(b); t.Add(c);
            }

            public void Box(Vector3 c, Vector3 size, Quaternion turn)
            {
                var h = size * 0.5f;
                foreach (var face in new[] { Vector3.right, Vector3.left, Vector3.up, Vector3.down, Vector3.forward, Vector3.back })
                {
                    Vector3 a = Mathf.Abs(face.y) > 0.5f ? Vector3.forward : Vector3.up, s = Vector3.Cross(face, a);
                    // the grain of the board's picture runs along its longest side
                    int b = v.Count;
                    foreach (var q in new[] { new Vector2(-1, -1), new Vector2(1, -1), new Vector2(1, 1), new Vector2(-1, 1) })
                    {
                        var p = Vector3.Scale(face + s * q.x + a * q.y, h);
                        v.Add(c - at + turn * p);
                        n.Add(turn * face);
                        float along = Vector3.Dot(p, a), over = Vector3.Dot(p, s);
                        bool swap = Mathf.Abs(Vector3.Dot(size, s)) > Mathf.Abs(Vector3.Dot(size, a));
                        uv.Add(swap ? new Vector2(along + c.x, over + c.z) : new Vector2(over + c.x, along + c.z));
                    }
                    Tri(b, b + 1, b + 2); Tri(b, b + 2, b + 3);
                }
            }

            public int Make(Transform parent, string name, string gen, Material mat, float cull)
            {
                var mesh = new Mesh { name = name, indexFormat = v.Count > 65000 ? IndexFormat.UInt32 : IndexFormat.UInt16 };
                mesh.SetVertices(v); mesh.SetNormals(n); mesh.SetUVs(0, uv); mesh.SetTriangles(t, 0);
                mesh.RecalculateBounds();
                mesh.RecalculateTangents();
                AssetDatabase.CreateAsset(mesh, $"{gen}/Orchard_{name.Replace(' ', '_').Replace(',', '_')}.asset");
                var go = new GameObject(name);
                go.transform.SetParent(parent, false);
                go.transform.position = at;
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                var r = go.AddComponent<MeshRenderer>();
                r.sharedMaterial = mat;
                r.shadowCastingMode = name.StartsWith("Crates") ? ShadowCastingMode.On : ShadowCastingMode.Off;
                var lod = go.AddComponent<LODGroup>();
                lod.SetLODs(new[] { new LOD(cull, new Renderer[] { r }) });
                lod.RecalculateBounds();
                return t.Count / 3;
            }
        }
    }
}
