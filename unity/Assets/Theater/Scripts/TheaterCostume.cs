using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Theater
{
    /// <summary>
    /// The show costume a horse wears for its act at the Grand Theater: a white feather plume on the headpiece
    /// between the ears, and a spangled deep red show blanket fitted over the back and croup, edged with a gilt
    /// band and a gold fringe. Built in code (no asset files), hung on the horse's own bones so it moves with the
    /// horse, and taken off again when the act ends. One code path for iOS and Android.
    ///
    /// Bones: the head is "DEF-head" (Akhal-Teke rig) or "BN_Head_00" (Paint rig), else any "head" bone whose parent
    /// is a "neck" bone (as RanchHorse.FindNeck does); the ears are the head's "ear" children ("BN_L_Ear_00" and
    /// "BN_R_Ear_00" on the Paint rig). The blanket hangs on RanchHorse.backBone (the spine bone under the saddle),
    /// and the tail root ("DEF-tail_06" or "BN_Tail_00") sets how far back it reaches. Places are taken in the
    /// coat's bind pose, like MerHorses, so the costume sits right whatever the horse is doing when it is dressed.
    /// </summary>
    public static class TheaterCostume
    {
        const string Prefix = "TheaterCostume_";
        // The blanket's cross-section, for a horse of standard size (k = 1): half the barrel's width at the back,
        // how far round the curve it goes, and how far the sides then hang straight down.
        const float BarrelR = 0.36f, ArcDeg = 78f, Hang = 0.17f, Band = 0.035f;
        const float FringeLen = 0.075f, FringeW = 0.005f, FringeStep = 0.011f;

        static readonly Dictionary<RanchHorse, List<GameObject>> worn = new Dictionary<RanchHorse, List<GameObject>>();
        static readonly List<Transform> scratch = new List<Transform>();
        static Mesh plumeMesh, blanketMesh;
        static Material cloth, gold, feather;

        /// <summary>Puts the costume on (nothing happens if the horse already wears it). A piece whose bone can't be
        /// found is left off.</summary>
        public static void Dress(RanchHorse h)
        {
            if (h == null) return;
            if (worn.TryGetValue(h, out var had))
            {
                bool whole = had.Count > 0;
                foreach (var g in had) if (g == null) whole = false;
                if (whole) return;
                Undress(h);
            }
            var coat = Coat(h);
            Matrix4x4[] binds = coat != null && coat.sharedMesh != null ? coat.sharedMesh.bindposes : null;
            Transform[] bones = coat != null ? coat.bones : null;
            Materials(coat != null ? coat.sharedMaterial : null);
            var parts = new List<GameObject>(2);

            Transform root = h.model != null ? h.model : h.transform;
            Vector3 fwd = h.transform.forward, up = h.transform.up;
            float k = Size(h);

            // ---- the plume, on the head between the ears
            Transform head = null;
            scratch.Clear();
            root.GetComponentsInChildren(true, scratch);
            foreach (var t in scratch)
                if (t.name.StartsWith("DEF-head") || (t.name.StartsWith("BN_Head_00") && t.name.IndexOf("end", System.StringComparison.OrdinalIgnoreCase) < 0)) { head = t; break; }
            if (head == null)
                foreach (var t in scratch)
                    if (t.parent != null && t.name.IndexOf("head", System.StringComparison.OrdinalIgnoreCase) >= 0 &&
                        t.parent.name.IndexOf("neck", System.StringComparison.OrdinalIgnoreCase) >= 0) { head = t; break; }
            if (head != null)
            {
                Matrix4x4 headW = BindWorld(head, coat, bones, binds);
                Vector3 headP = headW.GetColumn(3);
                Transform earL = null, earR = null;
                foreach (var t in scratch)
                {
                    if (!t.IsChildOf(head) || t == head) continue;
                    string n = t.name.ToLowerInvariant();
                    if (!n.Contains("ear") || n.Contains("end") || n.Contains("rear")) continue;
                    bool left = n.Contains("_l_") || n.Contains(".l") || n.EndsWith("_l") || n.Contains("left");
                    bool right = n.Contains("_r_") || n.Contains(".r") || n.EndsWith("_r") || n.Contains("right");
                    if (left && earL == null) earL = t;
                    else if (right && earR == null) earR = t;
                }
                Vector3 at;
                if (earL != null && earR != null)
                {
                    // Midway between the ears' roots, a little up onto the poll where the headpiece crosses it.
                    Vector3 l = BindWorld(earL, coat, bones, binds).GetColumn(3), r = BindWorld(earR, coat, bones, binds).GetColumn(3);
                    at = (l + r) * 0.5f + up * (0.06f * k) - fwd * (0.01f * k);   // up off the poll: at 0.025 the cup sat in the forelock
                }
                else at = headP + up * (0.07f * k) + fwd * (0.02f * k);
                var plume = Part(h, "Plume", PlumeMesh(), feather, gold);
                Fix(plume.transform, head, headW, Matrix4x4.TRS(at, Quaternion.LookRotation(fwd, up), Vector3.one * (1.35f * k)));
                parts.Add(plume);
            }

            // ---- the blanket, over the back and croup
            Transform back = h.backBone;
            if (back != null && back.IsChildOf(h.transform))
            {
                Matrix4x4 backW = BindWorld(back, coat, bones, binds);
                Vector3 backP = backW.GetColumn(3);
                Vector3 dockP = backP - fwd * (0.85f * k);
                foreach (var t in scratch)
                    if (t.name.StartsWith("DEF-tail_06") || (t.name.StartsWith("BN_Tail_00") && !t.name.Contains("end")))
                    { dockP = BindWorld(t, coat, bones, binds).GetColumn(3); break; }
                // From just behind the withers to just short of the tail root, measured along the horse.
                float front = 0.55f * k, rear = Mathf.Clamp(Vector3.Dot(backP - dockP, fwd) - 0.06f * k, 0.45f * k, 1.2f * k);
                float length = front + rear;
                Vector3 mid = backP + fwd * ((front - rear) * 0.5f);
                // The top of the back: the seat less the saddle's height (as bareback riding does), at the blanket's middle.
                float topY = h.seat != null ? Vector3.Dot(h.seat.position - h.transform.position, up) - 0.07f * k : 1.45f * k;
                Vector3 center = h.transform.position + up * topY + Vector3.ProjectOnPlane(mid - h.transform.position, up) + up * 0.075f * k;      // first still (run 51604103319): the coat showed through on the croup
                var blanket = Part(h, "Blanket", BlanketMesh(), cloth, gold);
                Fix(blanket.transform, back, backW, Matrix4x4.TRS(center, Quaternion.LookRotation(fwd, up), new Vector3(k, k, length)));
                parts.Add(blanket);
            }
            scratch.Clear();
            worn[h] = parts;
        }

        /// <summary>Takes off only the pieces Dress put on.</summary>
        public static void Undress(RanchHorse h)
        {
            if (h == null || !worn.TryGetValue(h, out var parts)) return;
            foreach (var g in parts)
            {
                if (g == null) continue;
                if (Application.isPlaying) Object.Destroy(g); else Object.DestroyImmediate(g);
            }
            worn.Remove(h);
        }

        /// <summary>Drops the record of a horse's costume and leaves the pieces on it (for a copy whose RanchHorse
        /// is taken off once dressed, as TheaterTroupe does: the pieces go with the copy).</summary>
        public static void Forget(RanchHorse h) { if (!ReferenceEquals(h, null)) worn.Remove(h); }

        // ------------------------------------------------------------------ fitting

        static SkinnedMeshRenderer Coat(RanchHorse h)
        {
            SkinnedMeshRenderer best = null;
            foreach (var smr in h.GetComponentsInChildren<SkinnedMeshRenderer>(true))
            {
                var m = smr.sharedMaterial;
                if (m != null && m.name.ToLowerInvariant().Contains("coat")) return smr;
                if (best == null || (smr.sharedMesh != null && best.sharedMesh != null && smr.sharedMesh.vertexCount > best.sharedMesh.vertexCount)) best = smr;
            }
            return best;
        }

        /// <summary>A bone's world pose in the coat's bind pose (its pose now if the coat isn't skinned to it).</summary>
        static Matrix4x4 BindWorld(Transform bone, SkinnedMeshRenderer coat, Transform[] bones, Matrix4x4[] binds)
        {
            if (coat != null && bones != null && binds != null)
                for (int i = 0; i < bones.Length && i < binds.Length; i++)
                    if (bones[i] == bone) return coat.transform.localToWorldMatrix * binds[i].inverse;
            return bone.localToWorldMatrix;
        }

        /// <summary>The horse's size against a standard riding horse, from the seat's height (foals sit lower).</summary>
        static float Size(RanchHorse h)
        {
            float k = h.transform.lossyScale.y;
            if (h.seat != null)
            {
                float y = Vector3.Dot(h.seat.position - h.transform.position, h.transform.up);
                if (y > 0.3f) k = y / 1.55f;
            }
            return Mathf.Clamp(k, 0.4f, 1.6f);
        }

        static GameObject Part(RanchHorse h, string name, Mesh mesh, Material main, Material trim)
        {
            var go = new GameObject(Prefix + name);
            go.AddComponent<MeshFilter>().sharedMesh = mesh;
            var r = go.AddComponent<MeshRenderer>();
            r.sharedMaterials = new[] { main, trim };
            r.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.On;
            go.layer = h.gameObject.layer;
            return go;
        }

        /// <summary>Hangs a part on a bone, both poses taken in the bind pose (as MerHorses.Fix does).</summary>
        static void Fix(Transform part, Transform bone, Matrix4x4 boneBindWorld, Matrix4x4 partBindWorld)
        {
            Matrix4x4 local = boneBindWorld.inverse * partBindWorld;
            part.SetParent(bone, false);
            part.localPosition = local.GetColumn(3);
            part.localRotation = Quaternion.LookRotation(local.GetColumn(2), local.GetColumn(1));
            part.localScale = local.lossyScale;
        }

        // ------------------------------------------------------------------ materials

        static void Materials(Material template)
        {
            if (cloth != null && gold != null && feather != null) return;
            // Deep red velvet: the hall's CC0 velour pile (Resources/Theater/show_blanket_velvet), tinted, so the
            // blanket reads as cloth rather than a smooth painted shell.
            cloth = NewMat(template, "Show blanket cloth", new Color(0.48f, 0.035f, 0.06f), 0.1f, 0f);
            var pile = Resources.Load<Texture2D>("Theater/show_blanket_velvet");
            if (pile != null)
            {
                if (cloth.HasProperty("_BaseMap")) cloth.SetTexture("_BaseMap", pile);
                if (cloth.HasProperty("_MainTex")) cloth.SetTexture("_MainTex", pile);
            }
            // The pile's own normal map, so the stage lights pick out the nap instead of a smooth sheen.
            var nap = Resources.Load<Texture2D>("Theater/show_blanket_velvet_nor");
            if (nap != null && cloth.HasProperty("_BumpMap"))
            {
                cloth.SetTexture("_BumpMap", nap);
                if (cloth.HasProperty("_BumpScale")) cloth.SetFloat("_BumpScale", 1.6f);
                cloth.EnableKeyword("_NORMALMAP");
            }
            gold = NewMat(template, "Show gilt", new Color(0.86f, 0.66f, 0.27f), 0.55f, 0.6f);
            feather = NewMat(template, "Show plume", new Color(0.93f, 0.92f, 0.88f), 0.22f, 0f);
        }

        /// <summary>A plain Lit material when the shader is in the build, else a cleaned copy of the coat's (the
        /// same fallback as Rider/Headwear.NewMat, so nothing is lost to shader stripping).</summary>
        static Material NewMat(Material template, string name, Color color, float smooth, float metal)
        {
            var lit = Shader.Find("Universal Render Pipeline/Lit");
            var m = lit != null ? new Material(lit) : template != null ? new Material(template) : new Material(Shader.Find("Standard"));
            m.name = name;
            m.hideFlags = HideFlags.DontSave;
            foreach (var t in new[] { "_BaseMap", "_MainTex", "_BumpMap", "_MetallicGlossMap", "_SpecGlossMap", "_OcclusionMap",
                                      "_ParallaxMap", "_EmissionMap", "_DetailMask", "_DetailAlbedoMap", "_DetailNormalMap" })
                if (m.HasProperty(t)) m.SetTexture(t, null);
            foreach (var kw in new[] { "_NORMALMAP", "_METALLICSPECGLOSSMAP", "_SPECGLOSSMAP", "_OCCLUSIONMAP", "_PARALLAXMAP",
                                       "_EMISSION", "_DETAIL_MULX2", "_DETAIL_SCALED", "_SMOOTHNESS_TEXTURE_ALBEDO_CHANNEL_A" })
                m.DisableKeyword(kw);
            if (m.HasProperty("_BaseColor")) m.SetColor("_BaseColor", color);
            if (m.HasProperty("_Color")) m.SetColor("_Color", color);
            if (m.HasProperty("_Smoothness")) m.SetFloat("_Smoothness", smooth);
            if (m.HasProperty("_Glossiness")) m.SetFloat("_Glossiness", smooth);
            if (m.HasProperty("_SmoothnessTextureChannel")) m.SetFloat("_SmoothnessTextureChannel", 0f);
            if (m.HasProperty("_Metallic")) m.SetFloat("_Metallic", metal);
            if (m.HasProperty("_EnvironmentReflections")) m.SetFloat("_EnvironmentReflections", metal > 0f ? 1f : 0f);
            if (metal > 0f) m.DisableKeyword("_ENVIRONMENTREFLECTIONS_OFF"); else m.EnableKeyword("_ENVIRONMENTREFLECTIONS_OFF");
            return m;
        }

        // ------------------------------------------------------------------ meshes

        /// <summary>Adds a quad (a, b, c, d in order round it) seen from both sides.</summary>
        static void Quad(List<Vector3> v, List<int> tris, Vector3 a, Vector3 b, Vector3 c, Vector3 d)
        {
            int i = v.Count;
            v.Add(a); v.Add(b); v.Add(c); v.Add(d);
            v.Add(a); v.Add(b); v.Add(c); v.Add(d);
            tris.Add(i); tris.Add(i + 1); tris.Add(i + 2); tris.Add(i); tris.Add(i + 2); tris.Add(i + 3);
            tris.Add(i + 4); tris.Add(i + 6); tris.Add(i + 5); tris.Add(i + 4); tris.Add(i + 7); tris.Add(i + 6);
        }

        /// <summary>Adds a smooth sheet seen from both sides: rows[i][j] are its points, and trimAt says which
        /// cells (i, j) are gilt rather than the main material. Each side shares its vertices, so it shades smooth.</summary>
        static void Grid(List<Vector3> v, List<int> main, List<int> trim, Vector3[,] rows, System.Func<int, int, bool> trimAt)
        {
            int ni = rows.GetLength(0), nj = rows.GetLength(1);
            for (int face = 0; face < 2; face++)
            {
                int o = v.Count;
                for (int i = 0; i < ni; i++) for (int j = 0; j < nj; j++) v.Add(rows[i, j]);
                for (int i = 0; i + 1 < ni; i++)
                    for (int j = 0; j + 1 < nj; j++)
                    {
                        var tris = trimAt != null && trimAt(i, j) ? trim : main;
                        int a = o + i * nj + j, b = a + 1, c = a + nj + 1, d = a + nj;
                        if (face == 0) { tris.Add(a); tris.Add(b); tris.Add(c); tris.Add(a); tris.Add(c); tris.Add(d); }
                        else { tris.Add(a); tris.Add(c); tris.Add(b); tris.Add(a); tris.Add(d); tris.Add(c); }
                    }
            }
        }

        static Mesh Build(string name, List<Vector3> v, List<int> main, List<int> trim)
        {
            var m = new Mesh { name = name, hideFlags = HideFlags.DontSave };
            if (v.Count > 65000) m.indexFormat = UnityEngine.Rendering.IndexFormat.UInt32;
            m.SetVertices(v);
            m.subMeshCount = 2;
            m.SetTriangles(main, 0);
            m.SetTriangles(trim, 1);
            // Texture coordinates projected across the sheet (one velvet map, Tools/theater/make_blanket_velvet.py, about every 1.2 m), for the cloth's pile.
            var uv = new List<Vector2>(v.Count);
            // Across the sheet the coordinate follows the cloth down each side from the top (x + 0.5 y stayed nearly
            // the same down the drape, which smeared the map into streaks: check run 51736645315).
            float top = float.MinValue;
            foreach (var p in v) top = Mathf.Max(top, p.y);
            foreach (var p in v) uv.Add(new Vector2((p.x + Mathf.Sign(p.x) * (top - p.y)) / 1.2f, p.z / 1.2f));
            m.SetUVs(0, uv);
            m.RecalculateNormals();
            m.RecalculateTangents();                        // for the velvet nap normal map
            m.RecalculateBounds();
            return m;
        }

        /// <summary>Five tapered, curving white feathers (each with a raised quill, so it shades like a feather)
        /// rising from a small gilt cup; origin at the cup's foot, +y up, +z toward the horse's nose.</summary>
        static Mesh PlumeMesh()
        {
            if (plumeMesh != null) return plumeMesh;
            var v = new List<Vector3>();
            var main = new List<int>();
            var trim = new List<int>();
            // The gilt cup: a short tapering ring.
            const int seg = 10;
            for (int s = 0; s < seg; s++)
            {
                float a0 = s * Mathf.PI * 2f / seg, a1 = (s + 1) * Mathf.PI * 2f / seg;
                Vector3 d0 = new Vector3(Mathf.Cos(a0), 0f, Mathf.Sin(a0)), d1 = new Vector3(Mathf.Cos(a1), 0f, Mathf.Sin(a1));
                Quad(v, trim, d0 * 0.012f, d1 * 0.012f, d1 * 0.02f + Vector3.up * 0.04f, d0 * 0.02f + Vector3.up * 0.04f);
            }
            // The feathers: lean (sideways, back), length, width, turn of the vane around the quill.
            var spec = new[]
            {
                (0f, 0.10f, 0.40f, 0.060f, 0f),
                (-0.16f, 0.05f, 0.34f, 0.052f, 55f),
                (0.16f, 0.05f, 0.34f, 0.052f, -55f),
                (-0.08f, 0.22f, 0.30f, 0.050f, 25f),
                (0.08f, 0.22f, 0.30f, 0.050f, -25f),
                (0f, -0.06f, 0.27f, 0.046f, 90f),
            };
            const int steps = 12;
            foreach (var (side, lean, len, width, turn) in spec)
            {
                var rows = new Vector3[steps + 1, 3];
                for (int i = 0; i <= steps; i++)
                {
                    float t = i / (float)steps;
                    // Rises from the cup, then arcs back and out; the tip droops a little.
                    Vector3 c = new Vector3(side * len * t, len * (t - 0.18f * t * t), -(lean * len * t + 0.38f * len * t * t * t))
                                + Vector3.up * 0.03f;
                    Vector3 tan = new Vector3(side * len, len * (1f - 0.36f * t), -(lean * len + 1.14f * len * t * t)).normalized;
                    Vector3 across = Vector3.Cross(tan, Vector3.forward);
                    across = across.sqrMagnitude < 0.0001f ? Vector3.right : across.normalized;
                    across = Quaternion.AngleAxis(turn, tan) * across;
                    Vector3 face = Vector3.Cross(across, tan).normalized;
                    // Narrow at the quill's foot, widest past the middle, to a soft point.
                    float w = width * Mathf.Pow(Mathf.Sin(Mathf.PI * Mathf.Lerp(0.06f, 1f, t)), 0.7f) * (t < 0.15f ? t / 0.15f * 0.7f + 0.3f : 1f);
                    w = Mathf.Max(w, 0.002f);
                    rows[i, 0] = c - across * w * 0.5f - face * 0.004f;
                    rows[i, 1] = c + face * (0.004f * (1f - t));          // the quill stands a little proud of the vanes
                    rows[i, 2] = c + across * w * 0.5f - face * 0.004f;
                }
                Grid(v, main, trim, rows, null);
            }
            plumeMesh = Build("Theater plume", v, main, trim);
            return plumeMesh;
        }

        /// <summary>The cross-section point at arc distance s from the top of the back (negative: the left side),
        /// with its outward normal. Unit horse; x right, y up.</summary>
        static Vector2 Section(float s, out Vector2 normal)
        {
            float sign = s < 0f ? -1f : 1f, a = Mathf.Abs(s);
            float arc = BarrelR * ArcDeg * Mathf.Deg2Rad;
            if (a <= arc)
            {
                float ang = a / BarrelR;
                normal = new Vector2(sign * Mathf.Sin(ang), Mathf.Cos(ang));
                return new Vector2(sign * BarrelR * Mathf.Sin(ang), -BarrelR * (1f - Mathf.Cos(ang)));
            }
            float th = ArcDeg * Mathf.Deg2Rad;
            normal = new Vector2(sign * Mathf.Sin(th), Mathf.Cos(th));
            Vector2 end = new Vector2(sign * BarrelR * Mathf.Sin(th), -BarrelR * (1f - Mathf.Cos(th)));
            return end + new Vector2(sign * Mathf.Cos(th), -Mathf.Sin(th)) * (a - arc);
        }

        /// <summary>A point on the blanket: z from -0.5 (the croup end) to 0.5 (the withers end), scaled along the
        /// horse by the part's z scale. The croup is a little wider and rounds down to the tail; the front rises
        /// a touch toward the withers.</summary>
        static Vector3 Sheet(float s, float z, float lift, out Vector3 n)
        {
            float rearness = Mathf.Clamp01((-z - 0.1f) / 0.4f), frontness = Mathf.Clamp01((z - 0.2f) / 0.3f);
            float widen = 1f + 0.12f * rearness - 0.08f * frontness;
            var p = Section(s, out var n2);
            n = new Vector3(n2.x, n2.y, 0f);
            float y = p.y - 0.03f * rearness * rearness + 0.035f * frontness * frontness;
            return new Vector3(p.x * widen, y, z) + n * lift;
        }

        /// <summary>The show blanket: deep red cloth with a gilt band round its edge, two rows of gold spangles
        /// above the hem, and a gold fringe hanging from the hem on both sides.</summary>
        static Mesh BlanketMesh()
        {
            if (blanketMesh != null) return blanketMesh;
            var v = new List<Vector3>();
            var main = new List<int>();
            var trim = new List<int>();
            float S = BarrelR * ArcDeg * Mathf.Deg2Rad + Hang;
            // Rows across: the gilt band at each hem, then even steps over the back.
            var ss = new List<float>();
            const int inner = 22;
            ss.Add(-S);
            for (int i = 0; i <= inner; i++) ss.Add(Mathf.Lerp(-S + Band, S - Band, i / (float)inner));
            ss.Add(S);
            var zs = new List<float>();
            const int along = 20;
            const float bandZ = 0.03f;
            zs.Add(-0.5f);
            for (int i = 0; i <= along; i++) zs.Add(Mathf.Lerp(-0.5f + bandZ, 0.5f - bandZ, i / (float)along));
            zs.Add(0.5f);
            var sheet = new Vector3[zs.Count, ss.Count];
            for (int iz = 0; iz < zs.Count; iz++)
                for (int js = 0; js < ss.Count; js++) sheet[iz, js] = Sheet(ss[js], zs[iz], 0f, out _);
            int lastZ = zs.Count - 2, lastS = ss.Count - 2;
            Grid(v, main, trim, sheet, (iz, js) => iz == 0 || iz == lastZ || js == 0 || js == lastS);
            // Spangles: small gold diamonds lying on the cloth in two staggered rows above each hem.
            const float sp = 0.0075f;
            for (int side = -1; side <= 1; side += 2)
                for (int row = 0; row < 2; row++)
                {
                    float s0 = side * (S - Band - 0.03f - row * 0.032f);
                    for (float z = -0.44f + row * 0.02f; z <= 0.44f; z += 0.04f)
                    {
                        Vector3 p = Sheet(s0, z, 0.0025f, out var n);
                        Vector3 along3 = Vector3.forward, down = Vector3.Cross(n, along3).normalized * side;
                        Quad(v, trim, p + along3 * sp, p + down * sp, p - along3 * sp, p - down * sp);
                    }
                }
            // The fringe: thin gold strands hanging from each hem, a hair outside the cloth.
            for (int side = -1; side <= 1; side += 2)
                for (float z = -0.49f; z <= 0.49f; z += FringeStep)
                {
                    Vector3 top = Sheet(side * S, z, 0.002f, out var n);
                    float len = FringeLen * (0.92f + 0.08f * Mathf.Sin(z * 97f));
                    Vector3 a = top + Vector3.forward * (FringeW * 0.5f), b = top - Vector3.forward * (FringeW * 0.5f);
                    Vector3 hang = Vector3.down * len + n * 0.004f;
                    Quad(v, trim, a, b, b + hang, a + hang);
                }
            blanketMesh = Build("Theater show blanket", v, main, trim);
            return blanketMesh;
        }
    }
}
