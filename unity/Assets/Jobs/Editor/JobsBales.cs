using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace Jobs.EditorTools
{
    /// <summary>
    /// Small square hay bales with real shape (B749): the world's HayStack is plain boxes, which read as flat yellow
    /// slabs from across a street. Each bale here is a rounded block (about 90 x 46 x 36 cm, corners rounded 6 cm,
    /// the long sides bulging 1.5 cm where the twine does not hold them), its surface roughened by a little noise so
    /// the straw looks packed, and two twine bands sunk a few millimeters into it. The mesh is made in the editor
    /// (no Blender step) and saved under Assets/Jobs/Generated; the hay is the ranch's own hay texture, matte.
    /// Stack(...) lays a stack of five or eight bales, each turned and pushed a little so no two lie alike.
    /// </summary>
    static class JobsBales
    {
        const string Gen = "Assets/Jobs/Generated";
        const float L = 0.9f, W = 0.46f, H = 0.36f, Round = 0.06f;

        static Mesh mesh;
        static Material[] mats;

        static void Ensure()
        {
            if (mesh != null && mats != null && mats[0] != null) return;
            if (!AssetDatabase.IsValidFolder(Gen)) AssetDatabase.CreateFolder("Assets/Jobs", "Generated");
            mesh = BuildMesh();
            string mp = Gen + "/HayBale.asset";
            AssetDatabase.DeleteAsset(mp);
            AssetDatabase.CreateAsset(mesh, mp);

            var lit = Shader.Find("Universal Render Pipeline/Lit");
            var hay = new Material(lit) { name = "JobsHay" };
            var tex = AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/Ranch/Art/Textures/hay_diff.jpg");
            if (tex != null) hay.SetTexture("_BaseMap", tex); else Debug.LogWarning("[Jobs] hay texture missing");
            // Golden straw, not olive: the texture is a green-gold hay, so warm it (red up, blue down), and lift the
            // shaded sides a little with a faint warm glow of the same texture so a bale in shadow still reads as straw.
            hay.SetColor("_BaseColor", new Color(1.06f, 0.94f, 0.64f));
            hay.SetFloat("_Smoothness", 0.04f);
            if (tex != null) hay.SetTexture("_EmissionMap", tex);
            hay.SetColor("_EmissionColor", new Color(0.13f, 0.095f, 0.035f));
            hay.EnableKeyword("_EMISSION");
            hay.globalIlluminationFlags = MaterialGlobalIlluminationFlags.None;
            hay.SetFloat("_Metallic", 0f);
            var twine = new Material(lit) { name = "JobsTwine" };
            twine.SetColor("_BaseColor", new Color(0.55f, 0.42f, 0.25f));       // sisal twine
            twine.SetFloat("_Smoothness", 0.12f);
            foreach (var m in new[] { hay, twine })
            {
                string p = $"{Gen}/{m.name}.mat";
                AssetDatabase.DeleteAsset(p);
                AssetDatabase.CreateAsset(m, p);
            }
            mats = new[] { hay, twine };
            AssetDatabase.SaveAssets();
        }

        // ------------------------------------------------------------------ the mesh

        /// <summary>A rounded block: every point of a subdivided box pushed onto a box with rounded edges.</summary>
        static void Block(List<Vector3> v, List<Vector3> n, List<Vector2> uv, List<int> tris, Vector3 half, float r,
                          Vector3 center, float bulge, float rough, int seg, float uvScale)
        {
            Vector3 inner = new Vector3(Mathf.Max(0f, half.x - r), Mathf.Max(0f, half.y - r), Mathf.Max(0f, half.z - r));
            // The six faces: normal axis, and the two axes across it.
            int[,] faces = { { 0, 1, 2 }, { 1, 2, 0 }, { 2, 0, 1 } };
            for (int f = 0; f < 3; f++)
                for (int sgn = -1; sgn <= 1; sgn += 2)
                {
                    int a = faces[f, 0], b = faces[f, 1], c = faces[f, 2];
                    int nb = Mathf.Max(2, Mathf.RoundToInt(seg * half[b] / half.x)), nc = Mathf.Max(2, Mathf.RoundToInt(seg * half[c] / half.x));
                    int start = v.Count;
                    for (int i = 0; i <= nb; i++)
                        for (int j = 0; j <= nc; j++)
                        {
                            var p = Vector3.zero;
                            p[a] = sgn * half[a];
                            p[b] = Mathf.Lerp(-half[b], half[b], i / (float)nb);
                            p[c] = Mathf.Lerp(-half[c], half[c], j / (float)nc);
                            var q = new Vector3(Mathf.Clamp(p.x, -inner.x, inner.x), Mathf.Clamp(p.y, -inner.y, inner.y), Mathf.Clamp(p.z, -inner.z, inner.z));
                            var d = p - q;
                            var nrm = d.sqrMagnitude > 1e-8f ? d.normalized : Vector3.zero;
                            if (nrm == Vector3.zero) nrm[a] = sgn;
                            var s = q + nrm * r;
                            // Bulge: the long sides swell between the bands, most at the middle of the face.
                            if (bulge > 0f && a != 0)
                            {
                                float t = Mathf.Cos(s.x / half.x * Mathf.PI * 0.5f) * Mathf.Cos(s[a == 1 ? 2 : 1] / half[a == 1 ? 2 : 1] * Mathf.PI * 0.5f);
                                s += nrm * bulge * Mathf.Max(0f, t);
                            }
                            // Packed straw: small lumps, a little more on the cut ends.
                            if (rough > 0f)
                            {
                                Vector3 w = s + center;
                                float k = Mathf.PerlinNoise(w.x * 23f + w.z * 7f, w.y * 23f + w.z * 11f) - 0.5f;
                                s += nrm * rough * k * (a == 0 ? 1.6f : 1f);
                            }
                            v.Add(center + s);
                            n.Add(nrm);
                            uv.Add(new Vector2((p[b] + half[b]) * uvScale, (p[c] + half[c]) * uvScale));
                        }
                    for (int i = 0; i < nb; i++)
                        for (int j = 0; j < nc; j++)
                        {
                            int i0 = start + i * (nc + 1) + j, i1 = i0 + nc + 1;
                            // Winding so the face points out along +sgn on axis a.
                            bool flip = (sgn > 0) ^ (f == 1);
                            if (flip) { tris.Add(i0); tris.Add(i1); tris.Add(i0 + 1); tris.Add(i0 + 1); tris.Add(i1); tris.Add(i1 + 1); }
                            else { tris.Add(i0); tris.Add(i0 + 1); tris.Add(i1); tris.Add(i0 + 1); tris.Add(i1 + 1); tris.Add(i1); }
                        }
                }
        }

        static Mesh BuildMesh()
        {
            var v = new List<Vector3>(); var n = new List<Vector3>(); var uv = new List<Vector2>();
            var hay = new List<int>(); var twine = new List<int>();
            var half = new Vector3(L / 2f, W / 2f, H / 2f);
            Block(v, n, uv, hay, half, Round, new Vector3(0f, 0f, H / 2f), 0.015f, 0.012f, 12, 1.1f);
            foreach (float x in new[] { -0.24f, 0.24f })
                Block(v, n, uv, twine, new Vector3(0.006f, W / 2f + 0.004f, H / 2f + 0.004f), 0.05f, new Vector3(x, 0f, H / 2f), 0f, 0f, 2, 4f);
            // Blender-style z-up layout above; Unity is y-up: swap y and z (and keep the winding by flipping x).
            for (int i = 0; i < v.Count; i++) { var p = v[i]; v[i] = new Vector3(-p.x, p.z, p.y); var q = n[i]; n[i] = new Vector3(-q.x, q.z, q.y); }
            // Every triangle faces the way its points' outward normals do (whatever the face loops above made of it).
            foreach (var list in new[] { hay, twine })
                for (int t = 0; t + 2 < list.Count; t += 3)
                {
                    Vector3 a = v[list[t]], b = v[list[t + 1]], c = v[list[t + 2]];
                    Vector3 out_ = n[list[t]] + n[list[t + 1]] + n[list[t + 2]];
                    if (Vector3.Dot(Vector3.Cross(b - a, c - a), out_) < 0f) { int k = list[t + 1]; list[t + 1] = list[t + 2]; list[t + 2] = k; }
                }
            var m = new Mesh { name = "HayBale" };
            m.SetVertices(v); m.SetNormals(n); m.SetUVs(0, uv);
            m.subMeshCount = 2;
            m.SetTriangles(hay, 0); m.SetTriangles(twine, 1);
            m.RecalculateNormals();          // smooth shading over the rounded edges and the lumps
            m.RecalculateTangents();
            m.RecalculateBounds();
            return m;
        }

        // ------------------------------------------------------------------ stacks

        /// <summary>A stack of bales on the ground at 'at' facing yaw: five (three below, two on top) or eight.</summary>
        public static GameObject Stack(Transform parent, Vector3 at, float yaw, int seed, bool big = false)
        {
            Ensure();
            var root = new GameObject("HayBales").transform;
            root.SetParent(parent, false);
            root.SetPositionAndRotation(at, Quaternion.Euler(0f, yaw, 0f));
            var rnd = new System.Random(seed);
            float J(float amount) => (float)(rnd.NextDouble() * 2 - 1) * amount;
            var spots = big
                ? new List<(float x, float z, int lvl, bool turned)> { (-0.95f, 0f, 0, false), (0f, 0f, 0, false), (0.95f, 0f, 0, false), (-0.95f, 0.5f, 0, false), (0f, 0.5f, 0, false), (-0.48f, 0.2f, 1, false), (0.48f, 0.25f, 1, false), (1.6f, 0.6f, 0, true) }
                : new List<(float x, float z, int lvl, bool turned)> { (-0.48f, 0f, 0, false), (0.48f, 0.03f, 0, false), (-0.46f, 0.5f, 0, false), (0f, 0.15f, 1, false), (1.15f, 0.45f, 0, true) };
            int k = 0;
            bool model = JobsModels.Has("HayBale");
            foreach (var s in spots)
            {
                var go = new GameObject("HayBale" + k++);
                go.transform.SetParent(root, false);
                go.transform.localPosition = new Vector3(s.x + J(0.03f), s.lvl * (H - 0.01f), s.z + J(0.03f));
                go.transform.localRotation = Quaternion.Euler(J(1.2f), (s.turned ? 90f : 0f) + J(5f), J(1.2f));
                // B1984: the Blender-built bale (flakes on edge, cut stalk ends, twine the long way) where the build has it
                if (model) JobsModels.Place("HayBale", go.transform, new Vector3(0f, H / 2f, 0f), Quaternion.identity);
                else
                {
                    go.AddComponent<MeshFilter>().sharedMesh = mesh;
                    go.AddComponent<MeshRenderer>().sharedMaterials = mats;
                }
                var box = go.AddComponent<BoxCollider>();
                box.center = new Vector3(0f, H / 2f, 0f);
                box.size = new Vector3(L, H, W);
                GameObjectUtility.SetStaticEditorFlags(go, StaticEditorFlags.BatchingStatic);
            }
            // Loose flakes on the ground around a stack that is in use: the same bale, squashed flat, all straw (no
            // twine), lying at odd angles. No colliders, so a horse or the player walks through them as through straw.
            var flakeMats = new[] { mats[0], mats[0] };
            int flakes = big ? 7 : 4;
            for (int i = 0; i < flakes; i++)
            {
                var go = new GameObject("HayFlake" + i);
                go.transform.SetParent(root, false);
                float side = rnd.NextDouble() < 0.6 ? -0.75f - (float)rnd.NextDouble() * 0.9f : 1.05f + (float)rnd.NextDouble() * 0.6f;
                go.transform.localPosition = new Vector3(J(big ? 1.6f : 1.1f) + 0.2f, 0.005f, side);
                go.transform.localRotation = Quaternion.Euler(J(3f), (float)rnd.NextDouble() * 360f, J(3f));
                go.transform.localScale = new Vector3(0.35f + (float)rnd.NextDouble() * 0.3f, 0.12f + (float)rnd.NextDouble() * 0.1f, 0.8f + J(0.15f));
                if (model) { JobsModels.Place("HayBale", go.transform, new Vector3(0f, H / 2f, 0f), Quaternion.identity, false); continue; }
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                var mr = go.AddComponent<MeshRenderer>();
                mr.sharedMaterials = flakeMats;
                mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                GameObjectUtility.SetStaticEditorFlags(go, StaticEditorFlags.BatchingStatic);
            }
            return root.gameObject;
        }
    }
}
