using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEngine;

namespace CityLife.EditorTools
{
    /// <summary>
    /// The Central Park playground (B1416, B2219), modeled in code at scene build time: a swing beam carried in cast fittings
    /// on straight tube legs, linked chains, sagging rubber belt seats, a slide tower with a molded roof, a side panel, upright
    /// bars and a vinyl deck, a molded chute with a flanged seam and rolled rims, a ladder with flat treads, a seesaw on a tube
    /// A-frame with a rounded plank, saddle seats, bent handles and half-buried tire bumpers, a sandbox of lapped timbers with
    /// uneven sand, a pail, a shovel and sand castles, a spring horse, and a wood-chip surface inside two courses of landscape timbers. Each
    /// material is one mesh; the swings and the seesaw plank are separate so <see cref="CityPlay"/> can move them. Solid() adds the colliders.
    /// </summary>
    static class CityPlayground
    {
        // Local layout (meters, +Z is the direction the swings face and the slide runs).
        public static readonly Vector3 SwingAt = new Vector3(-3.3f, 0f, -0.6f), SlideAt = new Vector3(2.8f, 0f, -0.4f),
            SeesawAt = new Vector3(0.2f, 0f, 3.1f), SandAt = new Vector3(-0.6f, 0f, -3.1f), HorseAt = new Vector3(-3.6f, 0f, 3.1f);
        const float HorseYaw = 35f;
        const float Top = 2.4f, Deck = 1.5f, SeatY = 0.5f;
        const string GenDir = "Assets/CityLife/Generated";

        internal class Kit
        {
            public readonly List<Vector3> v = new List<Vector3>();
            public readonly List<Vector3> n = new List<Vector3>();
            public readonly List<Vector2> uv = new List<Vector2>();
            public readonly List<int> t = new List<int>();
            /// <summary>Starts each pipe and beam at another place in its picture, so no two show the same chips (B2136).</summary>
            public bool drift;

            /// <summary>Sweeps a closed 2D profile (x = right, y = up of the path frame) along a path.</summary>
            public void Sweep(IList<Vector3> path, IList<Vector2> profile, Vector3 upHint, bool caps, float uvScale = 1f)
            {
                int m = profile.Count, start = v.Count, row = m + 1;      // one more than the profile's points: the picture's two ends meet there
                float along = drift ? start * 0.1371f % 1f : 0f, round = drift ? start * 0.0613f % 1f : 0f;
                // The picture goes round by distance, so a beam's flat sides get their share of it and not only its corners (B2219).
                var share = new float[m + 1];
                for (int j = 1; j <= m; j++) share[j] = share[j - 1] + (profile[j % m] - profile[j - 1]).magnitude;
                for (int j = 1; j <= m; j++) share[j] /= Mathf.Max(share[m], 1e-6f);
                Vector3 prevUp = upHint;
                for (int i = 0; i < path.Count; i++)
                {
                    Vector3 tan = i == 0 ? path[1] - path[0] : i == path.Count - 1 ? path[i] - path[i - 1] : (path[i + 1] - path[i - 1]);
                    tan.Normalize();
                    Vector3 right = Vector3.Cross(prevUp, tan);
                    if (right.sqrMagnitude < 1e-6f) right = Vector3.Cross(Vector3.forward, tan);
                    right.Normalize();
                    Vector3 up = Vector3.Cross(tan, right).normalized;
                    prevUp = up;
                    if (i > 0) along += Vector3.Distance(path[i], path[i - 1]);
                    for (int j = 0; j <= m; j++)
                    {
                        Vector2 p = profile[j % m];
                        Vector2 a = profile[(j + m - 1) % m], b = profile[(j + 1) % m];
                        Vector2 e = b - a; Vector2 nn = new Vector2(-e.y, e.x).normalized;
                        v.Add(path[i] + right * p.x + up * p.y);
                        n.Add((right * nn.x + up * nn.y).normalized);
                        uv.Add(new Vector2(round + share[j], along * uvScale));
                    }
                }
                for (int i = 0; i < path.Count - 1; i++)
                    for (int j = 0; j < m; j++)
                    {
                        int a = start + i * row + j, b = a + 1, c = a + row, d = b + row;
                        t.Add(a); t.Add(c); t.Add(b); t.Add(b); t.Add(c); t.Add(d);
                    }
                if (!caps) return;
                for (int end = 0; end < 2; end++)
                {
                    int ring = start + (end == 0 ? 0 : (path.Count - 1) * row);
                    Vector3 c = path[end == 0 ? 0 : path.Count - 1];
                    Vector3 nrm = end == 0 ? (path[0] - path[1]).normalized : (path[path.Count - 1] - path[path.Count - 2]).normalized;
                    int ci = v.Count; v.Add(c); n.Add(nrm); uv.Add(Vector2.zero);
                    int first = v.Count;
                    for (int j = 0; j < m; j++) { v.Add(v[ring + j]); n.Add(nrm); uv.Add(profile[j] * 2f); }
                    for (int j = 0; j < m; j++)
                    {
                        int a = first + j, b = first + (j + 1) % m;
                        if (end == 0) { t.Add(ci); t.Add(a); t.Add(b); } else { t.Add(ci); t.Add(b); t.Add(a); }
                    }
                }
            }

            public void Tube(IList<Vector3> path, float r, int sides = 12, bool caps = true) => Sweep(path, Circle(r, sides), Vector3.up, caps);

            public void Box(Vector3 c, Vector3 size, Quaternion rot, float uvScale = 1f)
            {
                Vector3[] f = { Vector3.right, Vector3.left, Vector3.up, Vector3.down, Vector3.forward, Vector3.back };
                foreach (var nn in f)
                {
                    Vector3 a = nn.x != 0 ? Vector3.forward : Vector3.right, b = Vector3.Cross(nn, a);
                    int s = v.Count;
                    for (int k = 0; k < 4; k++)
                    {
                        float x = (k == 1 || k == 2) ? 1 : -1, y = k >= 2 ? 1 : -1;
                        Vector3 p = Vector3.Scale(nn * 0.5f + a * 0.5f * x + b * 0.5f * y, size);
                        v.Add(c + rot * p); n.Add(rot * nn);
                        uv.Add(new Vector2(Vector3.Dot(p, a) * uvScale, Vector3.Dot(p, b) * uvScale));
                    }
                    t.Add(s); t.Add(s + 1); t.Add(s + 2); t.Add(s); t.Add(s + 2); t.Add(s + 3);
                }
            }

            /// <summary>An oval ring (chain link or tyre): centre c, axis the ring's normal, long direction along.</summary>
            public void Ring(Vector3 c, Vector3 axis, Vector3 along, float rLong, float rShort, float wire, int seg, int sides)
            {
                axis.Normalize(); along = Vector3.ProjectOnPlane(along, axis).normalized;
                Vector3 across = Vector3.Cross(axis, along);
                int s = v.Count;
                for (int i = 0; i < seg; i++)
                {
                    float a = i * Mathf.PI * 2f / seg;
                    Vector3 rc = c + along * Mathf.Cos(a) * rLong + across * Mathf.Sin(a) * rShort;
                    Vector3 outw = (along * Mathf.Cos(a) * rShort + across * Mathf.Sin(a) * rLong).normalized;
                    for (int j = 0; j < sides; j++)
                    {
                        float b = j * Mathf.PI * 2f / sides;
                        Vector3 nn = outw * Mathf.Cos(b) + axis * Mathf.Sin(b);
                        v.Add(rc + nn * wire); n.Add(nn); uv.Add(new Vector2(i / (float)seg, j / (float)sides));
                    }
                }
                for (int i = 0; i < seg; i++)
                    for (int j = 0; j < sides; j++)
                    {
                        int a = s + i * sides + j, b = s + i * sides + (j + 1) % sides, cc = s + ((i + 1) % seg) * sides + j, d = s + ((i + 1) % seg) * sides + (j + 1) % sides;
                        t.Add(a); t.Add(cc); t.Add(b); t.Add(b); t.Add(cc); t.Add(d);
                    }
            }

            /// <summary>A grid on the ground, size x by z, with heights from h(x, z) (local to c).</summary>
            public void Grid(Vector3 c, float sx, float sz, int nx, int nz, System.Func<float, float, float> h, float uvScale)
            {
                int s = v.Count;
                for (int j = 0; j <= nz; j++)
                    for (int i = 0; i <= nx; i++)
                    {
                        float x = -sx * 0.5f + sx * i / nx, z = -sz * 0.5f + sz * j / nz;
                        v.Add(c + new Vector3(x, h(x, z), z));
                        float e = 0.05f;
                        n.Add(new Vector3(h(x - e, z) - h(x + e, z), 2f * e, h(x, z - e) - h(x, z + e)).normalized);
                        uv.Add(new Vector2(x, z) * uvScale);
                    }
                for (int j = 0; j < nz; j++)
                    for (int i = 0; i < nx; i++)
                    {
                        int a = s + j * (nx + 1) + i, b = a + 1, cc = a + nx + 1, d = cc + 1;
                        t.Add(a); t.Add(cc); t.Add(b); t.Add(b); t.Add(cc); t.Add(d);
                    }
            }

            public void Add(Transform parent, string name, Material mat)
            {
                if (v.Count == 0) return;
                var mesh = new Mesh { name = "Playground_" + name };
                if (v.Count > 65000) mesh.indexFormat = UnityEngine.Rendering.IndexFormat.UInt32;
                mesh.SetVertices(v); mesh.SetNormals(n); mesh.SetUVs(0, uv); mesh.SetTriangles(t, 0);
                mesh.RecalculateBounds();
                mesh.RecalculateTangents();
                var go = new GameObject("Play_" + name);
                go.transform.SetParent(parent, false);
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                var mr = go.AddComponent<MeshRenderer>();
                mr.sharedMaterial = mat;
                v.Clear(); n.Clear(); uv.Clear(); t.Clear();
            }
        }

        static List<Vector2> Circle(float r, int sides)
        {
            var l = new List<Vector2>();
            for (int i = 0; i < sides; i++) { float a = -i * Mathf.PI * 2f / sides; l.Add(new Vector2(Mathf.Cos(a), Mathf.Sin(a)) * r); }
            return l;
        }

        /// <summary>A rounded rectangle, w by h, corners of radius r, clockwise from the right.</summary>
        static List<Vector2> RoundRect(float w, float h, float r, int per = 4)
        {
            var l = new List<Vector2>();
            Vector2[] cs = { new Vector2(w / 2 - r, -h / 2 + r), new Vector2(-w / 2 + r, -h / 2 + r), new Vector2(-w / 2 + r, h / 2 - r), new Vector2(w / 2 - r, h / 2 - r) };
            float[] a0 = { 0f, -90f, -180f, -270f };
            for (int c = 0; c < 4; c++)
                for (int i = 0; i <= per; i++)
                {
                    float a = (a0[c] - 90f * i / per) * Mathf.Deg2Rad;
                    l.Add(cs[c] + new Vector2(Mathf.Cos(a), Mathf.Sin(a)) * r);
                }
            return l;
        }

        /// <summary>A polyline with every inner corner replaced by an arc of radius r (bent tube).</summary>
        static List<Vector3> Bend(float r, params Vector3[] pts)
        {
            var l = new List<Vector3> { pts[0] };
            for (int i = 1; i < pts.Length - 1; i++)
            {
                Vector3 a = (pts[i - 1] - pts[i]).normalized, b = (pts[i + 1] - pts[i]).normalized;
                float ang = Vector3.Angle(a, b) * Mathf.Deg2Rad;
                float cut = Mathf.Min(r / Mathf.Tan(ang / 2f), Vector3.Distance(pts[i], pts[i - 1]) * 0.45f, Vector3.Distance(pts[i], pts[i + 1]) * 0.45f);
                Vector3 p0 = pts[i] + a * cut, p1 = pts[i] + b * cut;
                for (int k = 0; k <= 6; k++)
                {
                    float s = k / 6f;
                    l.Add(Vector3.Lerp(Vector3.Lerp(p0, pts[i], s), Vector3.Lerp(pts[i], p1, s), s));
                }
            }
            l.Add(pts[pts.Length - 1]);
            return l;
        }

        static List<Vector3> Line(Vector3 a, Vector3 b) => new List<Vector3> { a, b };

        // ------------------------------------------------------------------ materials and textures

        static readonly Dictionary<string, Material> mats = new Dictionary<string, Material>();

        static Material Mat(string name, Color c, float smooth, float metal = 0f, Texture2D tex = null)
        {
            if (mats.TryGetValue(name, out var m) && m != null) return m;
            var sh = Shader.Find("Universal Render Pipeline/Lit") ?? Shader.Find("Standard");
            m = new Material(sh) { name = "CityPlay_" + name };
            m.SetColor("_BaseColor", c);
            m.SetFloat("_Smoothness", smooth);
            m.SetFloat("_Metallic", metal);
            if (tex != null) m.SetTexture("_BaseMap", tex);
            mats[name] = m;
            return m;
        }

        /// <summary>Bare earth where feet drag under the swings, land off the slide and wear the lawn away round the timbers
        /// (B2109): one see-through picture (Art/Play_Worn.png, Tools/city/make_play_ground.py) lying just over the chips and
        /// the grass, so it thins out into both. As surfaces poking through them it made a clean gray oval and a saw-toothed
        /// edge in the lawn.</summary>
        static void WornEarth(Transform root, System.Func<float, float, float> chips)
        {
            const float wide = 13.6f, deep = 12f;
            var tex = AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/CityLife/Art/Play_Worn.png");
            if (tex == null) { Debug.LogWarning("[CityLife] playground FAIL: Play_Worn.png missing, no worn earth"); return; }
            var kit = new Kit();
            kit.Grid(Vector3.zero, wide, deep, 54, 48, (x, z) => Mathf.Abs(x) < 5.5f && Mathf.Abs(z) < 4.7f ? 0.032f + chips(x, z) : 0.02f, 1f);
            for (int k = 0; k < kit.v.Count; k++) kit.uv[k] = new Vector2(kit.v[k].x / wide + 0.5f, kit.v[k].z / deep + 0.5f);
            var mat = Mat("PackedEarth", Color.white, 0.02f, 0f, tex);
            mat.SetFloat("_Surface", 1f); mat.SetFloat("_Blend", 0f);
            mat.SetFloat("_SrcBlend", (float)UnityEngine.Rendering.BlendMode.SrcAlpha);
            mat.SetFloat("_DstBlend", (float)UnityEngine.Rendering.BlendMode.OneMinusSrcAlpha);
            mat.SetFloat("_ZWrite", 0f);
            mat.EnableKeyword("_SURFACE_TYPE_TRANSPARENT");
            mat.SetOverrideTag("RenderType", "Transparent");
            mat.renderQueue = (int)UnityEngine.Rendering.RenderQueue.Transparent - 50;
            kit.Add(root, "PackedEarth", mat);
            var mr = root.Find("Play_PackedEarth").GetComponent<MeshRenderer>();
            mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            foreach (var c in mr.GetComponents<Collider>()) UnityEngine.Object.DestroyImmediate(c);
        }

        /// <summary>Dried mud on the foot of every painted post (B2487): the post's own faces again, cut off at 0.42 m and 1.5 mm out,
        /// in a see-through picture of dust and spatter (Tools/city/make_play_mud.py). Rain throws earth up anything that stands
        /// in wood chips; these posts went into them as clean as new.</summary>
        static void Mud(Transform root, System.Func<float, float, float> chips, Material paint)
        {
            const float high = 0.42f;
            var tex = AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/CityLife/Art/Play_Mud.png");
            if (tex == null) { Debug.LogWarning("[CityLife] playground FAIL: Play_Mud.png missing, no mud on the posts"); return; }
            var kit = new Kit();
            var cut = new List<(Vector3 p, Vector3 n, float u)>();
            foreach (var mr in root.GetComponentsInChildren<MeshRenderer>())
            {
                if (mr.sharedMaterial != paint || mr.transform.parent != root) continue;                // not on the plank and the seats, which move
                var mesh = mr.GetComponent<MeshFilter>().sharedMesh;
                var mv = mesh.vertices; var mn = mesh.normals; var mu = mesh.uv; var mt = mesh.triangles;
                for (int i = 0; i < mt.Length; i += 3)
                {
                    if (mv[mt[i]].y > high && mv[mt[i + 1]].y > high && mv[mt[i + 2]].y > high) continue;
                    cut.Clear();
                    for (int k = 0; k < 3; k++)
                    {
                        int a = mt[i + k], b = mt[i + (k + 1) % 3];
                        if (mv[a].y <= high) cut.Add((mv[a], mn[a], mu[a].x));
                        if (mv[a].y <= high == mv[b].y <= high) continue;
                        float s = (high - mv[a].y) / (mv[b].y - mv[a].y);
                        cut.Add((Vector3.Lerp(mv[a], mv[b], s), Vector3.Lerp(mn[a], mn[b], s).normalized, Mathf.Lerp(mu[a].x, mu[b].x, s)));
                    }
                    int first = kit.v.Count;
                    foreach (var (p, n, u) in cut)
                    {
                        kit.v.Add(p + n * 0.0015f); kit.n.Add(n);
                        kit.uv.Add(new Vector2(u * 0.28f, Mathf.Clamp((p.y - chips(p.x, p.z) - 0.02f) / high, 0.01f, 0.99f)));
                    }
                    for (int k = 2; k < cut.Count; k++) { kit.t.Add(first); kit.t.Add(first + k - 1); kit.t.Add(first + k); }
                }
            }
            if (kit.v.Count == 0) { Debug.LogWarning("[CityLife] playground FAIL: no post found for the mud"); return; }
            var mat = Mat("DriedMud", Color.white, 0.03f, 0f, tex);
            mat.SetFloat("_Surface", 1f); mat.SetFloat("_Blend", 0f);
            mat.SetFloat("_SrcBlend", (float)UnityEngine.Rendering.BlendMode.SrcAlpha);
            mat.SetFloat("_DstBlend", (float)UnityEngine.Rendering.BlendMode.OneMinusSrcAlpha);
            mat.SetFloat("_ZWrite", 0f);
            mat.EnableKeyword("_SURFACE_TYPE_TRANSPARENT");
            mat.SetOverrideTag("RenderType", "Transparent");
            mat.renderQueue = (int)UnityEngine.Rendering.RenderQueue.Transparent - 40;
            kit.Add(root, "Mud", mat);
            root.Find("Play_Mud").GetComponent<MeshRenderer>().shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
        }

        /// <summary>Long grass along the outside of the timbers (B2498), where a mower can't reach: low clumps with gaps between them, in
        /// the world's own long grass (its picture, light and seasons), standing on the lawn and not where brick meets the timbers.
        /// The lawn stopped at the wood as if cut with a knife.</summary>
        static void EdgeGrass(Transform root)
        {
            var prefab = AssetDatabase.LoadAssetAtPath<GameObject>("Assets/Ranch/Generated/Prefabs/GrassTall.prefab");
            var mat = prefab != null ? prefab.GetComponentsInChildren<MeshRenderer>(true).SelectMany(r => r.sharedMaterials).FirstOrDefault(m => m != null) : null;
            if (mat == null) { Debug.LogWarning("[CityLife] playground FAIL: no GrassTall prefab, no grass along the timbers"); return; }
            const float hx = 5.64f, hz = 4.84f;
            var kit = new Kit();
            var rnd = new System.Random(2498);
            float Any(float a, float b) => a + (b - a) * (float)rnd.NextDouble();
            for (int side = 0; side < 4; side++)
            {
                bool alongX = side < 2;
                float way = side % 2 == 0 ? 1f : -1f, len = alongX ? hx : hz;
                Vector3 along = alongX ? Vector3.right : Vector3.forward, away = (alongX ? Vector3.forward : Vector3.right) * way;
                for (float at = -len; at < len; at += Any(0.10f, 0.20f))
                {
                    float thick = Mathf.PerlinNoise(at * 0.8f + side * 17.3f, side * 3.1f + 0.5f);          // clumps, and bare stretches between them
                    float turn = Any(-20f, 20f), lean = Any(4f, 20f), high = Any(0.10f, 0.15f) + 0.10f * thick, wide = high * Any(1.5f, 2.1f), cell = rnd.Next(2) * 0.25f;
                    bool flip = rnd.Next(2) == 0;
                    Vector3 c = along * at + away * ((alongX ? hz : hx) + Any(0.05f, 0.11f));
                    if (thick < Any(0.30f, 0.56f)) continue;
                    if (!Physics.Raycast(root.position + c + Vector3.up * 0.6f, Vector3.down, out RaycastHit hit, 1.2f, ~(1 << 2), QueryTriggerInteraction.Ignore) || !(hit.collider is TerrainCollider)) continue;
                    c.y = hit.point.y - root.position.y - 0.01f;
                    Vector3 r = Quaternion.Euler(0f, turn, 0f) * along * (wide * 0.5f), up = Quaternion.AngleAxis(lean, Vector3.Cross(Vector3.up, away)) * Vector3.up * high;
                    int first = kit.v.Count;
                    kit.v.Add(c - r); kit.v.Add(c + r); kit.v.Add(c + r + up); kit.v.Add(c - r + up);
                    float u0 = 0.5f + cell + (flip ? 0.248f : 0.002f), u1 = 0.5f + cell + (flip ? 0.002f : 0.248f);      // the long grass's two pictures, top right of the sheet
                    kit.uv.Add(new Vector2(u0, 0.502f)); kit.uv.Add(new Vector2(u1, 0.502f)); kit.uv.Add(new Vector2(u1, 0.998f)); kit.uv.Add(new Vector2(u0, 0.998f));
                    for (int k = 0; k < 4; k++) kit.n.Add(Vector3.up);                                      // lit as the lawn is
                    kit.t.AddRange(new[] { first, first + 2, first + 1, first, first + 3, first + 2 });
                }
            }
            int cards = kit.v.Count / 4;
            if (cards < 40) Debug.LogWarning($"[CityLife] playground FAIL: grass along the timbers found room for only {cards} clumps");
            if (cards == 0) return;
            kit.Add(root, "EdgeGrass", mat);
            root.Find("Play_EdgeGrass").GetComponent<MeshRenderer>().shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            Debug.Log($"[CityLife] playground: {cards} clumps of long grass along the timbers");
        }

        const int ShadeW = 480, ShadeH = 424;

        /// <summary>How much of the sky the equipment hides from each spot of the ground, 0 to 1 (B2337): the sum over the triangles
        /// that face the spot of their share of its sky. Big triangles near the ground are cut up first. Meters round the
        /// middle of the playground; v holds three corners a triangle, clockwise from outside as Unity draws them.</summary>
        internal static float[] HiddenSky(List<Vector3> v, float wide, float deep, float groundY)
        {
            var sum = new float[ShadeW * ShadeH];
            float dx = wide / ShadeW, dz = deep / ShadeH;
            var todo = new Stack<(Vector3 a, Vector3 b, Vector3 c)>();
            for (int k = 0; k + 2 < v.Count; k += 3) todo.Push((v[k], v[k + 1], v[k + 2]));
            while (todo.Count > 0)
            {
                var (a, b, c) = todo.Pop();
                Vector3 q = (a + b + c) / 3f, n = Vector3.Cross(b - a, c - a);
                float area = n.magnitude * 0.5f, up = q.y - groundY;
                if (area < 1e-7f || up < 0.004f) continue;
                n = n / (2f * area);
                float ab = (b - a).magnitude, bc = (c - b).magnitude, ca = (a - c).magnitude, side = Mathf.Max(ab, Mathf.Max(bc, ca));
                if (side > Mathf.Max(0.5f * up, 0.05f))
                {
                    if (side == ab) { var m = (a + b) * 0.5f; todo.Push((a, m, c)); todo.Push((m, b, c)); }
                    else if (side == bc) { var m = (b + c) * 0.5f; todo.Push((a, b, m)); todo.Push((a, m, c)); }
                    else { var m = (c + a) * 0.5f; todo.Push((a, b, m)); todo.Push((m, b, c)); }
                    continue;
                }
                // beyond this it takes less than a two-thousandth of the sky
                float far = Mathf.Min(4f, Mathf.Sqrt(Mathf.Sqrt(area * up * Mathf.Max(up, 0.3f) / (Mathf.PI * 0.0005f))) + 0.1f);
                int i0 = Mathf.Max(0, Mathf.FloorToInt((q.x - far + wide * 0.5f) / dx)), i1 = Mathf.Min(ShadeW - 1, Mathf.CeilToInt((q.x + far + wide * 0.5f) / dx));
                int j0 = Mathf.Max(0, Mathf.FloorToInt((q.z - far + deep * 0.5f) / dz)), j1 = Mathf.Min(ShadeH - 1, Mathf.CeilToInt((q.z + far + deep * 0.5f) / dz));
                for (int j = j0; j <= j1; j++)
                {
                    float z = (j + 0.5f) * dz - deep * 0.5f - q.z;
                    for (int i = i0; i <= i1; i++)
                    {
                        float x = (i + 0.5f) * dx - wide * 0.5f - q.x, toward = n.x * x - n.y * up + n.z * z;       // how squarely it faces the spot
                        if (toward <= 0f) continue;
                        float rr = x * x + z * z + up * up;
                        sum[j * ShadeW + i] += area * toward * up / (Mathf.PI * (rr * rr + area * area * 0.1f));
                    }
                }
            }
            for (int k = 0; k < sum.Length; k++) sum[k] = Mathf.Min(sum[k], 0.85f);
            return sum;
        }

        /// <summary>Soft shade on the chips and the lawn under the tower, slide, seesaw and posts and along the timbers (B2337). In the
        /// shade of a building they cast no shadow at all and looked set down on a picture. Drawn by World/StreetWear, which
        /// only darkens what is there.</summary>
        static void GroundShade(Transform root, System.Func<float, float, float> chips)
        {
            const float wide = 13.6f, deep = 12f;
            var shader = Shader.Find("World/StreetWear");
            if (shader == null) { Debug.LogWarning("[CityLife] playground FAIL: World/StreetWear missing, no shade under the equipment"); return; }
            var v = new List<Vector3>();
            foreach (var mf in root.GetComponentsInChildren<MeshFilter>())
            {
                if (mf.sharedMesh == null || mf.name == "Play_WoodChips" || mf.name == "Play_PackedEarth") continue;
                var mv = mf.sharedMesh.vertices; var mt = mf.sharedMesh.triangles;
                var at = root.worldToLocalMatrix * mf.transform.localToWorldMatrix;
                foreach (int i in mt) v.Add(at.MultiplyPoint3x4(mv[i]));
            }
            var hidden = HiddenSky(v, wide, deep, 0.04f);
            var px = new Color32[hidden.Length];
            for (int j = 0; j < ShadeH; j++)
                for (int i = 0; i < ShadeW; i++)
                {
                    float edge = Mathf.Clamp01(Mathf.Min(Mathf.Min(i, ShadeW - 1 - i), Mathf.Min(j, ShadeH - 1 - j)) / 20f);          // nothing at the picture's rim
                    float eye = Mathf.Pow(1f - 0.85f * hidden[j * ShadeW + i] * edge, 1f / 2.2f);                     // the shader works in display values
                    byte g = (byte)Mathf.RoundToInt(128f + 127.5f * (eye - 1f));
                    px[j * ShadeW + i] = new Color32(g, g, g, 255);
                }
            Directory.CreateDirectory(GenDir);
            const string path = GenDir + "/Play_Shade.png";
            var tex = new Texture2D(ShadeW, ShadeH, TextureFormat.RGB24, false);
            tex.SetPixels32(px); tex.Apply();
            File.WriteAllBytes(path, tex.EncodeToPNG());
            Object.DestroyImmediate(tex);
            AssetDatabase.ImportAsset(path);
            if (AssetImporter.GetAtPath(path) is TextureImporter ti)
            {
                ti.sRGBTexture = false; ti.wrapMode = TextureWrapMode.Clamp; ti.npotScale = TextureImporterNPOTScale.None;
                ti.textureCompression = TextureImporterCompression.CompressedHQ;
                ti.SaveAndReimport();
            }
            var kit = new Kit();
            kit.Grid(Vector3.zero, wide, deep, 54, 48, (x, z) => Mathf.Abs(x) < 5.5f && Mathf.Abs(z) < 4.7f ? 0.036f + chips(x, z) : 0.024f, 1f);          // just over the worn earth
            for (int k = 0; k < kit.v.Count; k++) kit.uv[k] = new Vector2(kit.v[k].x / wide + 0.5f, kit.v[k].z / deep + 0.5f);
            var half = Enumerable.Repeat(new Color32(128, 128, 128, 255), kit.v.Count).ToList();
            var mat = new Material(shader) { name = "CityPlay_Shade", renderQueue = (int)UnityEngine.Rendering.RenderQueue.Transparent - 45 };
            mat.SetTexture("_BaseMap", AssetDatabase.LoadAssetAtPath<Texture2D>(path));
            kit.Add(root, "Shade", mat);
            var go = root.Find("Play_Shade").gameObject;
            go.layer = 2;
            go.GetComponent<MeshFilter>().sharedMesh.SetColors(half);
            var mr = go.GetComponent<MeshRenderer>();
            mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off; mr.receiveShadows = false;
            Debug.Log($"[CityLife] playground shade: {v.Count / 3} triangles, darkest spot hides {hidden.Max() * 100f:0}% of the sky");
        }

        /// <summary>A tiling noise texture (wood chips or sand), written once as a PNG asset.</summary>
        static Texture2D Speckle(string name, Color dark, Color light, int seed, float chip)
        {
            Directory.CreateDirectory(GenDir);
            string path = $"{GenDir}/{name}.png";
            if (!File.Exists(path))
            {
                const int N = 256;
                var tex = new Texture2D(N, N, TextureFormat.RGB24, false);
                var rnd = new System.Random(seed);
                var px = new Color[N * N];
                for (int i = 0; i < px.Length; i++)
                {
                    int x = i % N, y = i / N;
                    float nz = Mathf.PerlinNoise(x / 9f + seed, y / 9f) * 0.6f + (float)rnd.NextDouble() * 0.4f;
                    px[i] = Color.Lerp(dark, light, nz);
                }
                // Chips: short streaks in random directions and shades.
                int chips = (int)(N * N * chip);
                for (int k = 0; k < chips; k++)
                {
                    int x = rnd.Next(N), y = rnd.Next(N);
                    float a = (float)rnd.NextDouble() * Mathf.PI;
                    Color col = Color.Lerp(dark, light, (float)rnd.NextDouble() * 1.2f);
                    int len = 3 + rnd.Next(7);
                    for (int s = 0; s < len; s++)
                    {
                        int px0 = (x + Mathf.RoundToInt(Mathf.Cos(a) * s) + N) % N, py0 = (y + Mathf.RoundToInt(Mathf.Sin(a) * s) + N) % N;
                        px[py0 * N + px0] = col;
                        px[((py0 + 1) % N) * N + px0] = Color.Lerp(col, dark, 0.4f);
                    }
                }
                tex.SetPixels(px); tex.Apply();
                File.WriteAllBytes(path, tex.EncodeToPNG());
                Object.DestroyImmediate(tex);
                AssetDatabase.ImportAsset(path);
            }
            return AssetDatabase.LoadAssetAtPath<Texture2D>(path);
        }

        // ------------------------------------------------------------------ the build

        public static CityPlay Build(Transform parent, Vector3 c)
        {
            var root = new GameObject("CityPlayground").transform;
            root.SetParent(parent, true);
            root.position = c;
            // Pictures that repeat (B2136, Tools/city/make_play_tiles.py); the plain colors below stand in for any that is missing.
            Texture2D Tile(string name)
            {
                var tex = AssetDatabase.LoadAssetAtPath<Texture2D>("Assets/CityLife/Art/Play_Tile_" + name + ".jpg");
                if (tex == null) Debug.LogWarning("[CityLife] playground FAIL: Play_Tile_" + name + ".jpg missing");
                return tex;
            }
            var chipsTex = Tile("Chips") ?? Speckle("Play_WoodChips", new Color(0.22f, 0.14f, 0.08f), new Color(0.62f, 0.46f, 0.3f), 11, 0.08f);
            var sandTex = Tile("Sand") ?? Speckle("Play_Sand", new Color(0.62f, 0.55f, 0.42f), new Color(0.86f, 0.79f, 0.64f), 23, 0.01f);
            var chips = Mat("WoodChips", Color.white, 0.04f, 0f, chipsTex);
            var sand = Mat("Sand", Color.white, 0.04f, 0f, sandTex);
            // Weathered landscape timbers, grayer than the chips so the edge reads (B1984).
            Texture2D woodTex = Tile("Timber"), greenTex = Tile("Green"), redTex = Tile("Red"), worn = Tile("Scuffed"), chipsNor = Tile("Chips_nor");
            if (chipsNor != null) { chips.SetTexture("_BumpMap", chipsNor); chips.SetFloat("_BumpScale", 0.9f); chips.EnableKeyword("_NORMALMAP"); }
            var timber = Mat("Timber", woodTex != null ? Color.white : new Color(0.4f, 0.35f, 0.3f), 0.08f, 0f, woodTex);
            var green = Mat("PowderGreen", greenTex != null ? Color.white : new Color(0.09f, 0.3f, 0.17f), 0.36f, 0f, greenTex);
            var galv = Mat("Galvanized", new Color(0.66f, 0.67f, 0.68f), 0.42f, 0.55f, worn);
            var rubber = Mat("Rubber", new Color(0.085f, 0.083f, 0.08f), 0.2f, 0f, worn);
            var yellow = Mat("PlasticYellow", new Color(0.88f, 0.66f, 0.14f), 0.45f, 0f, worn);
            var blue = Mat("PlasticBlue", new Color(0.14f, 0.33f, 0.58f), 0.4f, 0f, worn);
            var red = Mat("PaintRed", redTex != null ? Color.white : new Color(0.62f, 0.14f, 0.1f), 0.34f, 0f, redTex);
            // Once round a pipe is 0.15 to 0.3 m, so only that much of the picture goes round it: chips keep their shape.
            green.SetTextureScale("_BaseMap", new Vector2(0.28f, 1f));
            timber.SetTextureScale("_BaseMap", new Vector2(0.55f, 1f));
            red.SetTextureScale("_BaseMap", new Vector2(0.6f, 1f));
            var kit = new Kit { drift = true };

            // Wood-chip surface, a little uneven and banked up against the timber edge.
            float Chips(float x, float z) =>
                0.025f * Mathf.PerlinNoise(x * 0.9f + 3f, z * 0.9f) + 0.04f * Mathf.Clamp01(1f - Mathf.Min(5.5f - Mathf.Abs(x), 4.7f - Mathf.Abs(z)) / 0.6f);
            kit.Grid(new Vector3(0f, 0.02f, 0f), 11f, 9.4f, 44, 38, Chips, 0.6f);
            kit.Add(root, "WoodChips", chips);
            WornEarth(root, Chips);
            // The edge: landscape timbers 2.4 m long, two high, lapped at the corners and never quite in line (B2219).
            var lay = new System.Random(2219);
            float Off(float by) => ((float)lay.NextDouble() * 2f - 1f) * by;
            void Course(Vector3 a, Vector3 b, float wide, float high, float board, float first)
            {
                Vector3 d = (b - a).normalized; float n = Vector3.Distance(a, b), at = 0f, next = first;
                while (at < n - 0.01f)
                {
                    float end = n - next < 0.5f ? n : next;
                    Vector3 side = Vector3.Cross(Vector3.up, d);
                    Vector3 p0 = a + d * (at + 0.003f) + side * Off(0.006f) + Vector3.up * Off(0.002f), p1 = a + d * (end - 0.003f) + side * Off(0.006f) + Vector3.up * Off(0.002f);
                    kit.Sweep(Line(p0, p1), RoundRect(wide, high, 0.014f, 2), Vector3.up, true, 1f);
                    at = end; next = end + board;
                }
            }
            // A frame of timbers, its outside hx by hz from the middle: the lower course runs long one way, the upper the other.
            void Frame(Vector3 c0, float hx, float hz, float wide, float high, float low, float board)
            {
                for (int up = 0; up < 2; up++)
                {
                    float y = low + high * (up + 0.5f), w = wide - 0.012f * up, lx = up == 0 ? hx : hx - wide - 0.002f, lz = up == 0 ? hz - wide - 0.002f : hz, first = up == 0 ? board : board * 0.55f;
                    foreach (float sgn in new[] { -1f, 1f })
                    {
                        Course(c0 + new Vector3(-lx, y, sgn * (hz - wide * 0.5f)), c0 + new Vector3(lx, y, sgn * (hz - wide * 0.5f)), w, high - 0.003f, board, first);
                        Course(c0 + new Vector3(sgn * (hx - wide * 0.5f), y, -lz), c0 + new Vector3(sgn * (hx - wide * 0.5f), y, lz), w, high - 0.003f, board, first);
                    }
                }
            }
            Frame(Vector3.zero, 5.64f, 4.84f, 0.14f, 0.1f, -0.02f, 2.4f);
            // Sandbox: timber frame, sand with low mounds and a dip where someone has been digging.
            Vector3 sb = SandAt;
            Frame(sb, 1.3f, 1.08f, 0.15f, 0.14f, 0f, 3f);
            kit.Add(root, "Timber", timber);
            kit.Grid(sb + new Vector3(0f, 0.12f, 0f), 2.3f, 1.86f, 23, 18, (x, z) => SandHigh(x, z) - 0.12f, 1.2f);
            var shovel = SandToys(kit, root, sb, sand);

            // ---- swing set: a beam carried in a cast fitting at the top of each pair of legs (B2219: it hung 15 cm above bent
            // ones), legs set in the ground, cross braces with end collars, hanger clamps.
            Vector3 sw = SwingAt;
            foreach (float x in new[] { -1.75f, 1.75f })
            {
                Vector3 head = sw + new Vector3(x, Top, 0f);
                foreach (float z in new[] { -0.85f, 0.85f })
                {
                    Vector3 foot = sw + new Vector3(x, -0.05f, z), run = (foot - head).normalized;
                    kit.Tube(Line(foot, head), 0.042f, 14);
                    kit.Sweep(new List<Vector3> { head, head + run * 0.16f, head + run * 0.172f }, Circle(0.054f, 14), Vector3.right, true);   // the fitting's socket
                    Vector3 brace = Vector3.Lerp(foot, head, 0.6f / (Top + 0.05f));
                    kit.Sweep(Line(brace - run * 0.035f, brace + run * 0.035f), Circle(0.05f, 14), Vector3.right, true);
                }
                float bz = 0.85f * (1f - 0.6f / (Top + 0.05f));
                kit.Tube(Line(sw + new Vector3(x, 0.55f, -bz), sw + new Vector3(x, 0.55f, bz)), 0.025f);   // cross brace
                kit.Tube(Line(head - Vector3.right * 0.1f, head + Vector3.right * 0.1f), 0.066f, 16);      // the fitting's sleeve on the beam
            }
            kit.Tube(Line(sw + new Vector3(-1.95f, Top, 0f), sw + new Vector3(1.95f, Top, 0f)), 0.05f, 16);
            kit.Add(root, "SwingFrame", green);
            foreach (float x in new[] { -1.75f, 1.75f })
            {
                Vector3 head = sw + new Vector3(x, Top, 0f);
                foreach (float dx in new[] { -0.07f, 0.07f }) Bolt(kit, head + new Vector3(dx, 0.064f, 0f), Vector3.up);
                foreach (float z in new[] { -0.85f, 0.85f })
                {
                    Vector3 run = new Vector3(0f, -Top, z).normalized, face = new Vector3(0f, Mathf.Abs(z), Top * Mathf.Sign(z)).normalized;
                    Bolt(kit, head + run * 0.12f + face * 0.052f, face);
                }
            }
            foreach (float x in new[] { -0.8f, 0.8f })
                foreach (float dx in new[] { -0.22f, 0.22f })
                {
                    // A band round the beam with an ear below it that carries the chain's pin.
                    kit.Tube(Line(sw + new Vector3(x + dx - 0.02f, Top, 0f), sw + new Vector3(x + dx + 0.02f, Top, 0f)), 0.056f, 16);
                    kit.Box(sw + new Vector3(x + dx, Top - 0.065f, 0f), new Vector3(0.012f, 0.05f, 0.045f), Quaternion.identity);
                    kit.Tube(Line(sw + new Vector3(x + dx - 0.018f, Top - 0.075f, 0f), sw + new Vector3(x + dx + 0.018f, Top - 0.075f, 0f)), 0.009f, 8);
                }
            kit.Add(root, "SwingFeet", galv);

            var play = root.gameObject.AddComponent<CityPlay>();
            play.digShovel = shovel;
            play.digAt = sb + new Vector3(DigKnees.x, SandHigh(DigKnees.x, DigKnees.y), DigKnees.y);
            play.digWay = DigWay;
            var swings = new List<Transform>(); var seats = new List<Transform>();
            foreach (float x in new[] { -0.8f, 0.8f })
            {
                var pivot = new GameObject("Play_Swing").transform;
                pivot.SetParent(root, false);
                pivot.localPosition = sw + new Vector3(x, Top - 0.06f, 0f);
                float len = Top - 0.06f - SeatY;
                const float Hang = 0.215f;                     // from the belt's middle up to where the chains begin
                // Chains: links about 26 mm apart, the last one hooked through the triangle at the belt, each turned a quarter round from the last.
                foreach (float dx in new[] { -0.22f, 0.22f })
                {
                    float down = len - Hang - 0.033f;
                    int links = Mathf.RoundToInt(down / 0.026f) + 1;
                    for (int i = 0; i < links; i++)
                    {
                        Vector3 p = new Vector3(dx, -0.02f - down * i / (links - 1), 0f);
                        kit.Ring(p, i % 2 == 0 ? Vector3.forward : Vector3.right, Vector3.up, 0.0175f, 0.0085f, 0.0032f, 10, 5);
                    }
                }
                kit.Add(pivot, "Chain", galv);
                // Belt seat: a strip of black rubber that hangs in a deep U and closes round the hips (B2459: it was almost flat,
                // between two steel blocks, and read as a plank).
                var belt = new List<Vector3>();
                for (int i = 0; i <= 24; i++)
                {
                    float a = -Mathf.PI * 0.5f + Mathf.PI * i / 24f, s = Mathf.Sin(a);          // closer together where it turns up
                    belt.Add(new Vector3(0.205f * s, -len + 0.135f * s * s * s * s, 0f));
                }
                kit.Sweep(belt, RoundRect(0.009f, 0.15f, 0.004f, 2), Vector3.forward, true);
                kit.Add(pivot, "Seat", rubber);
                foreach (float side in new[] { -1f, 1f })
                {
                    // At each end a thin steel plate riveted over the rubber, and a wire triangle up to the chain.
                    var lie = Quaternion.Euler(0f, 0f, side * 68f);
                    Vector3 end = new Vector3(side * 0.199f, -len + 0.118f, 0f);
                    foreach (float face in new[] { -1f, 1f }) kit.Box(end + lie * new Vector3(0f, face * 0.0062f, 0f), new Vector3(0.034f, 0.0034f, 0.152f), lie);
                    foreach (float z in new[] { -0.052f, 0.052f })
                        kit.Tube(new List<Vector3> { end + lie * new Vector3(0f, -0.011f, 0f) + Vector3.forward * z, end + lie * new Vector3(0f, 0.011f, 0f) + Vector3.forward * z }, 0.0065f, 8);
                    Vector3 top = new Vector3(side * 0.22f, -len + Hang, 0f), low = new Vector3(side * 0.2065f, -len + 0.140f, 0f);
                    kit.Tube(new List<Vector3> { top + Vector3.forward * 0.006f, low + Vector3.forward * 0.070f, low + new Vector3(0f, -0.005f, 0.064f),
                        low + new Vector3(0f, -0.005f, -0.064f), low - Vector3.forward * 0.070f, top - Vector3.forward * 0.006f, top + Vector3.forward * 0.006f }, 0.0042f, 8);
                }
                kit.Add(pivot, "SeatClamp", galv);
                var seat = new GameObject("Play_SwingSeat").transform;
                seat.SetParent(pivot, false);
                seat.localPosition = new Vector3(0f, -len + 0.004f, 0f);                // on the rubber
                swings.Add(pivot); seats.Add(seat);
            }
            play.swings = swings.ToArray(); play.swingSeats = seats.ToArray();

            // ---- slide: four posts with domed caps, a deck, plastic side panels, a ladder and a molded chute.
            Vector3 sl = SlideAt;
            var posts = new[] { new Vector3(-0.5f, 0f, -0.5f), new Vector3(0.5f, 0f, -0.5f), new Vector3(-0.5f, 0f, 0.5f), new Vector3(0.5f, 0f, 0.5f) };
            const float Eave = Deck + 1.72f;                                            // room under it for a child standing on the deck
            foreach (var o in posts) kit.Tube(Line(sl + o - Vector3.up * 0.05f, sl + o + Vector3.up * (Eave + 0.1f)), 0.05f, 16);
            foreach (float x in new[] { -0.5f, 0.5f })
                {
                kit.Tube(Line(sl + new Vector3(x, Deck + 0.95f, 0.5f), sl + new Vector3(x, Deck + 0.95f, -0.5f)), 0.026f);
                kit.Tube(Line(sl + new Vector3(x, Eave, 0.5f), sl + new Vector3(x, Eave, -0.5f)), 0.026f);
            }
            // The side away from the sandbox has upright bars, a hand apart, in place of a panel.
            kit.Tube(Line(sl + new Vector3(0.5f, Deck + 0.09f, 0.5f), sl + new Vector3(0.5f, Deck + 0.09f, -0.5f)), 0.022f);
            for (int b = 1; b < 9; b++) kit.Tube(Line(sl + new Vector3(0.5f, Deck + 0.09f, -0.5f + b / 9f), sl + new Vector3(0.5f, Deck + 0.95f, -0.5f + b / 9f)), 0.011f, 8, false);
            foreach (float z in new[] { -0.5f, 0.5f }) kit.Tube(Line(sl + new Vector3(-0.5f, Eave, z), sl + new Vector3(0.5f, Eave, z)), 0.026f);
            // Ladder rails run up past the deck and curve over into hand grips.
            foreach (float x in new[] { -0.26f, 0.26f })
                kit.Tube(Bend(0.12f, sl + new Vector3(x, 0f, -1.35f), sl + new Vector3(x, Deck + 0.05f, -0.55f), sl + new Vector3(x, Deck + 0.75f, -0.55f), sl + new Vector3(x, Deck + 0.75f, -0.35f)), 0.028f);
            kit.Add(root, "SlideFrame", green);
            for (int r = 1; r <= 5; r++)
            {
                float s = r / 6f;
                Vector3 m = Vector3.Lerp(new Vector3(0f, 0f, -1.35f), new Vector3(0f, Deck + 0.05f, -0.55f), s);
                kit.Box(sl + m, new Vector3(0.5f, 0.025f, 0.1f), Quaternion.identity);
            }
            // Bands that clamp the deck, the rails and the roof to the posts, each with its bolt.
            foreach (var o in posts)
                foreach (float y in new[] { Deck - 0.02f, Deck + 0.95f, Eave })
                {
                    kit.Sweep(Line(sl + o + Vector3.up * (y - 0.03f), sl + o + Vector3.up * (y + 0.03f)), Circle(0.0585f, 16), Vector3.forward, true);
                    Vector3 face = new Vector3(Mathf.Sign(o.x), 0f, 0f);
                    Bolt(kit, sl + o + Vector3.up * y + face * 0.057f, face);
                }
            kit.Add(root, "SlideSteel", galv);
            // The deck: a steel tray dipped in brown vinyl, its rim turned down.
            kit.Sweep(Line(sl + new Vector3(0f, Deck - 0.025f, -0.52f), sl + new Vector3(0f, Deck - 0.025f, 0.52f)), RoundRect(1.1f, 0.09f, 0.014f, 3), Vector3.up, true);
            kit.Add(root, "SlideDeck", Mat("VinylBrown", new Color(0.2f, 0.145f, 0.11f), 0.22f, 0f, worn));
            // One molded side panel with a raised rim, and a pitched roof of the same plastic.
            Vector3 pc = sl + new Vector3(-0.5f, Deck + 0.49f, 0f);
            // The panel holds a tic-tac-toe game, as on most American playgrounds (B2427): nine yellow blocks that turn on three
            // steel rods in an opening with a rim of its own. It was one blank blue sheet.
            const float Hole = 0.235f, Cell = 0.15f;
            foreach (float side in new[] { -1f, 1f })
            {
                kit.Sweep(Line(pc + Vector3.forward * (side * Hole), pc + Vector3.forward * (side * 0.425f)), RoundRect(0.022f, 0.8f, 0.009f, 2), Vector3.up, true);
                kit.Sweep(Line(pc + new Vector3(0f, side * (Hole + 0.4f) * 0.5f, -Hole), pc + new Vector3(0f, side * (Hole + 0.4f) * 0.5f, Hole)), RoundRect(0.022f, 0.4f - Hole, 0.009f, 2), Vector3.up, false);
                kit.Sweep(Line(pc + new Vector3(0f, side * Hole, -Hole - 0.014f), pc + new Vector3(0f, side * Hole, Hole + 0.014f)), RoundRect(0.04f, 0.03f, 0.01f, 2), Vector3.up, true);
                kit.Sweep(Line(pc + new Vector3(0f, -Hole, side * Hole), pc + new Vector3(0f, Hole, side * Hole)), RoundRect(0.04f, 0.03f, 0.01f, 2), Vector3.right, true);
            }
            foreach (float y in new[] { -0.37f, 0.37f }) kit.Sweep(Line(pc + new Vector3(0f, y, -0.43f), pc + new Vector3(0f, y, 0.43f)), RoundRect(0.046f, 0.06f, 0.018f, 3), Vector3.up, true);
            foreach (float z in new[] { -0.4f, 0.4f }) kit.Sweep(Line(pc + new Vector3(0f, -0.35f, z), pc + new Vector3(0f, 0.35f, z)), RoundRect(0.046f, 0.06f, 0.018f, 3), Vector3.right, true);
            Roof(kit, sl + Vector3.up * (Eave + 0.03f), 0.72f, 0.56f);
            int[] marks = { 1, 2, 0, 2, 1, 1, 0, 2, 1 };                                  // a game half played: 1 is X, 2 is O, 0 a block left between faces
            float[] turned = { 4f, -7f, 41f, 2f, 9f, -5f, -33f, 6f, -3f };
            for (int q = 0; q < 9; q++)
            {
                if (marks[q] == 0) continue;
                Vector3 mid = pc + new Vector3(0f, (q / 3 - 1) * Cell, (q % 3 - 1) * Cell);
                foreach (float side in new[] { -1f, 1f })
                {
                    var turn = Quaternion.Euler(0f, turned[q], 0f);
                    Vector3 face = mid + turn * new Vector3(side * 0.0505f, 0f, 0f);
                    if (marks[q] == 2) kit.Ring(face, turn * Vector3.right, Vector3.up, 0.033f, 0.033f, 0.0055f, 20, 6);
                    else foreach (float lean in new[] { -45f, 45f }) kit.Box(face, new Vector3(0.006f, 0.088f, 0.013f), turn * Quaternion.Euler(lean, 0f, 0f));
                }
            }
            kit.Add(root, "SlidePanels", blue);
            for (int q = 0; q < 9; q++)
            {
                Vector3 mid = pc + new Vector3(0f, (q / 3 - 1) * Cell, (q % 3 - 1) * Cell);
                kit.Sweep(Line(mid + Vector3.down * 0.065f, mid + Vector3.up * 0.065f), RoundRect(0.1f, 0.1f, 0.012f, 3), Quaternion.Euler(0f, turned[q], 0f) * Vector3.forward, true);
            }
            kit.Add(root, "SlideGame", yellow);
            for (int q = -1; q <= 1; q++) kit.Tube(Line(pc + new Vector3(0f, -Hole, q * Cell), pc + new Vector3(0f, Hole, q * Cell)), 0.008f, 8, false);
            kit.Add(root, "SlideGameRods", galv);
            // Chute: a U section with rolled lips, flat entry, a 34 degree run and a flattened run-out.
            var chute = new List<Vector3>();
            Vector3 e0 = new Vector3(0f, Deck + 0.03f, 0.5f), e1 = new Vector3(0f, Deck + 0.03f, 0.85f), e2 = new Vector3(0f, 0.32f, 2.75f), e3 = new Vector3(0f, 0.3f, 3.35f);
            for (int i = 0; i <= 24; i++)
            {
                float s = i / 24f;
                Vector3 a = Vector3.Lerp(e0, e1, s), b = Vector3.Lerp(e1, e2, s), cc = Vector3.Lerp(e2, e3, s);
                chute.Add(sl + Vector3.Lerp(Vector3.Lerp(a, b, s), Vector3.Lerp(b, cc, s), s));
            }
            // Inner surface left lip to right lip, then the outer shell back underneath.
            Vector2[] inner = { new Vector2(-0.3f, 0.24f), new Vector2(-0.27f, 0.22f), new Vector2(-0.26f, 0.12f), new Vector2(-0.24f, 0.04f), new Vector2(-0.2f, 0.005f), new Vector2(0f, 0f),
                                new Vector2(0.2f, 0.005f), new Vector2(0.24f, 0.04f), new Vector2(0.26f, 0.12f), new Vector2(0.27f, 0.22f), new Vector2(0.3f, 0.24f) };
            kit.Sweep(chute, CloseU(Soft(inner, 3)), Vector3.up, false);
            // A rolled rim closes the shell at each end.
            foreach (int e in new[] { 0, 24 })
            {
                Vector3 d = (chute[e == 0 ? 1 : 24] - chute[e == 0 ? 0 : 23]).normalized, u = Vector3.Cross(d, Vector3.right).normalized;
                if (u.y < 0f) u = -u;
                var lip = new List<Vector3>();
                foreach (var q in Soft(inner, 3)) lip.Add(chute[e] + Vector3.right * (q.x * 1.03f) + u * (q.y - 0.011f));
                kit.Sweep(lip, Circle(0.0125f, 8), d, true);
            }
            // Its two halves meet in a bolted flange under the slide.
            Vector3 f0 = chute[12], fd = (chute[13] - chute[11]).normalized, fu = Vector3.Cross(fd, Vector3.right).normalized;
            if (fu.y < 0f) fu = -fu;
            var rim = new List<Vector3>();
            foreach (var q in Soft(inner, 3)) rim.Add(f0 + Vector3.right * (q.x * 1.1f) + fu * (q.y - 0.034f));
            kit.Sweep(rim, RoundRect(0.03f, 0.05f, 0.006f, 2), fd, true);
            kit.Add(root, "Chute", yellow);
            // Chute supports under the run-out.
            kit.Tube(Line(sl + new Vector3(-0.22f, 0f, 3.05f), sl + new Vector3(-0.22f, 0.3f, 3.05f)), 0.03f);
            kit.Tube(Line(sl + new Vector3(0.22f, 0f, 3.05f), sl + new Vector3(0.22f, 0.3f, 3.05f)), 0.03f);
            kit.Add(root, "ChuteLegs", green);
            var path = new Vector3[chute.Count];
            for (int i = 0; i < chute.Count; i++) path[i] = chute[i] + Vector3.up * 0.01f;
            play.chute = path;
            play.ladderFoot = sl + new Vector3(0f, 0f, -1.35f);
            play.ladderTop = sl + new Vector3(0f, Deck + 0.02f, -0.3f);

            // ---- seesaw: tube A-frame each side of the plank, an axle, a rounded plank with saddles, handles, tyres.
            Vector3 ss = SeesawAt;
            foreach (float z in new[] { -0.16f, 0.16f })
                kit.Tube(Bend(0.08f, ss + new Vector3(-0.42f, 0f, z), ss + new Vector3(0f, 0.5f, z), ss + new Vector3(0.42f, 0f, z)), 0.04f);
            kit.Add(root, "SeesawFrame", green);
            kit.Tube(Line(ss + new Vector3(0f, 0.5f, -0.2f), ss + new Vector3(0f, 0.5f, 0.2f)), 0.035f);
            foreach (float x in new[] { -1.5f, 1.5f }) kit.Ring(ss + new Vector3(x, 0.02f, 0f), Vector3.forward, Vector3.right, 0.22f, 0.22f, 0.07f, 18, 8);
            kit.Add(root, "SeesawRubber", rubber);
            var plank = new GameObject("Play_Seesaw").transform;
            plank.SetParent(root, false);
            plank.localPosition = ss + new Vector3(0f, 0.55f, 0f);
            kit.Sweep(Line(new Vector3(-1.62f, 0f, 0f), new Vector3(1.62f, 0f, 0f)), RoundRect(0.07f, 0.26f, 0.03f), Vector3.forward, true);
            kit.Add(plank, "SeesawPlank", red);
            var sseats = new List<Transform>(); var handles = new List<Transform>();
            foreach (float x in new[] { -1.3f, 1.3f })
            {
                kit.Sweep(Line(new Vector3(x - 0.17f, 0.06f, 0f), new Vector3(x + 0.17f, 0.06f, 0f)), RoundRect(0.05f, 0.28f, 0.022f), Vector3.forward, true);
                float hx = x - Mathf.Sign(x) * 0.32f;
                kit.Tube(Bend(0.06f, new Vector3(hx, 0.03f, -0.13f), new Vector3(hx, 0.33f, -0.13f), new Vector3(hx, 0.33f, 0.13f), new Vector3(hx, 0.03f, 0.13f)), 0.018f);
                var st = new GameObject("Play_SeesawSeat").transform;
                st.SetParent(plank, false);
                st.localPosition = new Vector3(x + Mathf.Sign(x) * 0.07f, 0.09f, 0f);      // the hip joints go here: well back, so the saddle is under the child and not behind
                st.localRotation = Quaternion.LookRotation(new Vector3(-Mathf.Sign(x), 0f, 0f), Vector3.up);
                var hd = new GameObject("Play_SeesawHandle").transform;
                hd.SetParent(plank, false);
                hd.localPosition = new Vector3(hx, 0.33f, 0f);
                sseats.Add(st); handles.Add(hd);
            }
            kit.Add(plank, "SeesawSeats", rubber);
            play.seesaw = plank; play.seesawSeats = sseats.ToArray(); play.seesawHandles = handles.ToArray();
            SpringHorse(kit, root, Chips, rubber, galv, worn);
            GroundShade(root, Chips);
            Mud(root, Chips, green);
            EdgeGrass(root);
            return play;
        }

        /// <summary>A spring horse to rock on, and what the children put down by the timbers (B2468): two schoolbags and a kick scooter.
        /// Sizes in meters, each part round its own middle with its front toward +Z, then turned and set in its place.</summary>
        static void SpringHorse(Kit kit, Transform root, System.Func<float, float, float> chips, Material rubber, Material galv, Texture2D worn)
        {
            Vector3 at = HorseAt + Vector3.up * (0.02f + chips(HorseAt.x, HorseAt.z));
            var turn = Quaternion.Euler(0f, HorseYaw, 0f);
            void Done(string name, Material mat, Vector3 p, Quaternion q)
            {
                for (int i = 0; i < kit.v.Count; i++) { kit.v[i] = p + q * kit.v[i]; kit.n[i] = q * kit.n[i]; }
                kit.Add(root, name, mat);
            }
            // Two boards cut to a horse's outline, from rump (-z) to nose: the height of their upper and lower edge along the way.
            Vector2[] over = { new Vector2(-0.43f, 0.47f), new Vector2(-0.41f, 0.55f), new Vector2(-0.34f, 0.60f), new Vector2(-0.25f, 0.57f), new Vector2(-0.20f, 0.555f), new Vector2(0.05f, 0.555f), new Vector2(0.10f, 0.575f),
                new Vector2(0.16f, 0.68f), new Vector2(0.22f, 0.79f), new Vector2(0.27f, 0.855f), new Vector2(0.292f, 0.935f), new Vector2(0.318f, 0.93f), new Vector2(0.335f, 0.855f), new Vector2(0.40f, 0.81f), new Vector2(0.47f, 0.74f), new Vector2(0.52f, 0.69f), new Vector2(0.54f, 0.645f) };
            Vector2[] under = { new Vector2(-0.43f, 0.47f), new Vector2(-0.425f, 0.37f), new Vector2(-0.40f, 0.27f), new Vector2(-0.34f, 0.235f), new Vector2(-0.27f, 0.25f), new Vector2(-0.235f, 0.33f), new Vector2(-0.10f, 0.345f), new Vector2(0.02f, 0.335f),
                new Vector2(0.045f, 0.25f), new Vector2(0.10f, 0.235f), new Vector2(0.165f, 0.26f), new Vector2(0.19f, 0.36f), new Vector2(0.235f, 0.47f), new Vector2(0.27f, 0.60f), new Vector2(0.305f, 0.665f), new Vector2(0.37f, 0.665f), new Vector2(0.43f, 0.625f),
                new Vector2(0.49f, 0.595f), new Vector2(0.53f, 0.605f), new Vector2(0.54f, 0.645f) };
            Vector2[] hi = Soft(over, 3), lo = Soft(under, 3);
            const int N = 72;
            float Edge(Vector2[] line, float z)
            {
                for (int i = 1; i < line.Length; i++) if (z <= line[i].x) return Mathf.Lerp(line[i - 1].y, line[i].y, Mathf.InverseLerp(line[i - 1].x, line[i].x, z));
                return line[line.Length - 1].y;
            }
            var zs = Enumerable.Range(0, N + 1).Select(i => Mathf.Lerp(-0.43f, 0.54f, i / (float)N)).ToArray();
            void Quad(Vector3 a, Vector3 b, Vector3 c, Vector3 d, Vector3 na, Vector3 nb, Vector3 nc, Vector3 nd)
            {
                int s = kit.v.Count;
                foreach (var (p, nn) in new[] { (a, na), (b, nb), (c, nc), (d, nd) }) { kit.v.Add(p); kit.n.Add(nn.normalized); kit.uv.Add(new Vector2(p.z + p.x, p.y)); }
                bool first = Vector3.Dot(Vector3.Cross(b - a, c - a) + Vector3.Cross(c - a, d - a), na + nb + nc + nd) > 0f;
                kit.t.AddRange(first ? new[] { s, s + 1, s + 2, s, s + 2, s + 3 } : new[] { s, s + 2, s + 1, s, s + 3, s + 2 });
            }
            foreach (float x in new[] { -0.115f, 0.115f })
                for (int i = 0; i < N; i++)
                {
                    float za = zs[i], zb = zs[i + 1];
                    float[] top = { Edge(hi, za), Edge(hi, zb) }, low = { Edge(lo, za), Edge(lo, zb) };
                    Vector3 Slope(Vector2[] line, int k, float sign)
                    {
                        int p = Mathf.Max(k - 1, 0), q = Mathf.Min(k + 1, N);
                        return new Vector3(0f, zs[q] - zs[p], Edge(line, zs[p]) - Edge(line, zs[q])).normalized * sign;
                    }
                    foreach (float s in new[] { -1f, 1f })
                    {
                        Vector3 o = Vector3.right * s;
                        float ia = Mathf.Min(0.004f, (top[0] - low[0]) * 0.4f), ib = Mathf.Min(0.004f, (top[1] - low[1]) * 0.4f);
                        Vector3 P(float y, float z) => new Vector3(x + s * 0.011f, y, z);
                        Quad(P(low[0] + ia, za), P(low[1] + ib, zb), P(top[1] - ib, zb), P(top[0] - ia, za), o, o, o, o);
                        Vector3 ua = Slope(hi, i, 1f), ub = Slope(hi, i + 1, 1f), da = Slope(lo, i, -1f), db = Slope(lo, i + 1, -1f);
                        Quad(P(top[0] - ia, za), P(top[1] - ib, zb), new Vector3(x, top[1], zb), new Vector3(x, top[0], za), ua + o * 0.5f, ub + o * 0.5f, ub, ua);          // the rounded rim
                        Quad(P(low[0] + ia, za), P(low[1] + ib, zb), new Vector3(x, low[1], zb), new Vector3(x, low[0], za), da + o * 0.5f, db + o * 0.5f, db, da);
                    }
                }
            Done("PonyBoards", Mat("PlasticBrown", new Color(0.47f, 0.25f, 0.13f), 0.45f, 0f, worn), at, turn);
            List<Vector3> Side(float x, float dy, params float[] zy) => Enumerable.Range(0, zy.Length / 2).Select(i => new Vector3(x, zy[i * 2 + 1] + dy, zy[i * 2])).ToList();
            foreach (float x in new[] { -0.115f, 0.115f })
            {
                kit.Sweep(Side(x, -0.012f, 0.085f, 0.565f, 0.13f, 0.62f, 0.17f, 0.70f, 0.21f, 0.775f, 0.25f, 0.835f, 0.28f, 0.865f), RoundRect(0.030f, 0.050f, 0.008f, 2), Vector3.right, true);      // mane
                kit.Sweep(Side(x, 0f, -0.385f, 0.56f, -0.43f, 0.55f, -0.465f, 0.50f, -0.48f, 0.43f, -0.475f, 0.37f), RoundRect(0.030f, 0.045f, 0.008f, 2), Vector3.right, true);                        // tail
            }
            kit.Sweep(Line(new Vector3(0f, 0.5675f, -0.20f), new Vector3(0f, 0.5675f, 0.055f)), RoundRect(0.30f, 0.024f, 0.010f, 3), Vector3.up, true);                                     // seat and its back
            kit.Sweep(new List<Vector3> { new Vector3(0f, 0.575f, -0.205f), new Vector3(0f, 0.66f, -0.222f), new Vector3(0f, 0.735f, -0.250f) }, RoundRect(0.24f, 0.022f, 0.009f, 3), Vector3.forward, true);
            Done("PonySeat", Mat("PlasticCream", new Color(0.84f, 0.77f, 0.62f), 0.45f, 0f, worn), at, turn);
            kit.Tube(Enumerable.Range(0, 81).Select(i => new Vector3(0.072f * Mathf.Cos(i * Mathf.PI / 8f), 0.028f + 0.292f * i / 80f, 0.072f * Mathf.Sin(i * Mathf.PI / 8f))).ToList(), 0.0095f, 8);
            foreach (float s in new[] { -1f, 1f })
            {
                kit.Tube(Line(new Vector3(s * 0.135f, 0.715f, 0.175f), new Vector3(s * 0.245f, 0.715f, 0.175f)), 0.0175f);
                kit.Tube(Line(new Vector3(s * 0.135f, 0.30f, 0.10f), new Vector3(s * 0.265f, 0.30f, 0.10f)), 0.021f);
                kit.Tube(Line(new Vector3(s * 0.126f, 0.79f, 0.345f), new Vector3(s * 0.1285f, 0.79f, 0.345f)), 0.014f);                     // an eye
            }
            Done("PonySpring", rubber, at, turn);
            kit.Box(new Vector3(0f, 0.335f, 0f), new Vector3(0.208f, 0.014f, 0.20f), Quaternion.identity);
            kit.Box(new Vector3(0f, 0.012f, 0f), new Vector3(0.25f, 0.014f, 0.25f), Quaternion.identity);
            foreach (float s in new[] { -1f, 1f })
            {
                kit.Box(new Vector3(s * 0.099f, 0.365f, 0f), new Vector3(0.008f, 0.07f, 0.18f), Quaternion.identity);
                foreach (float z in new[] { -0.06f, 0.06f }) Bolt(kit, new Vector3(s * 0.126f, 0.375f, z), Vector3.right * s);
                foreach (float z in new[] { -0.1f, 0.1f }) Bolt(kit, new Vector3(s * 0.1f, 0.019f, z), Vector3.up);
            }
            kit.Tube(Line(new Vector3(-0.23f, 0.715f, 0.175f), new Vector3(0.23f, 0.715f, 0.175f)), 0.0125f);
            kit.Tube(Line(new Vector3(-0.25f, 0.30f, 0.10f), new Vector3(0.25f, 0.30f, 0.10f)), 0.0125f);
            Done("PonySteel", galv, at, turn);

            // A soft shape of level rounded rectangles one over the other: x, y, z of each one's middle, its width and its depth.
            void Loft(float round, int per, params float[] r)
            {
                int s = kit.v.Count, rows = r.Length / 5, m = 0;
                for (int i = 0; i < rows; i++)
                {
                    float w = r[i * 5 + 3], d = r[i * 5 + 4];
                    var ring = RoundRect(w, d, Mathf.Min(round, Mathf.Min(w, d) * 0.49f), per);
                    m = ring.Count;
                    foreach (var p in ring) { kit.v.Add(new Vector3(r[i * 5] + p.x, r[i * 5 + 1], r[i * 5 + 2] + p.y)); kit.n.Add(Vector3.zero); kit.uv.Add(new Vector2(p.x + p.y, r[i * 5 + 1])); }
                }
                Vector3 mid = new Vector3(r[0], (r[1] + r[(rows - 1) * 5 + 1]) * 0.5f, r[2]);
                void Tri(int a, int b, int c)
                {
                    Vector3 nn = Vector3.Cross(kit.v[b] - kit.v[a], kit.v[c] - kit.v[a]);
                    if (Vector3.Dot(nn, (kit.v[a] + kit.v[b] + kit.v[c]) / 3f - mid) < 0f) { (b, c) = (c, b); nn = -nn; }
                    kit.t.Add(a); kit.t.Add(b); kit.t.Add(c);
                    kit.n[a] += nn; kit.n[b] += nn; kit.n[c] += nn;
                }
                for (int i = 0; i < rows - 1; i++)
                    for (int j = 0; j < m; j++)
                    {
                        int a = s + i * m + j, b = s + i * m + (j + 1) % m;
                        Tri(a, b, b + m); Tri(a, b + m, a + m);
                    }
                for (int j = 1; j < m - 1; j++) { Tri(s, s + j, s + j + 1); int e = s + (rows - 1) * m; Tri(e, e + j, e + j + 1); }
                for (int i = s; i < kit.n.Count; i++) kit.n[i] = kit.n[i].normalized;
            }
            var web = Mat("Webbing", new Color(0.12f, 0.12f, 0.13f), 0.12f);
            // The bags stand on the chips and lean back against the timbers on the north side.
            foreach (var (x, yaw, name, color) in new[] { (-2.35f, 176f, "Blue", new Color(0.13f, 0.19f, 0.34f)), (-1.90f, 187f, "Red", new Color(0.52f, 0.12f, 0.17f)) })
            {
                Vector3 foot = new Vector3(x, 0.02f + chips(x, 4.56f), 4.56f);
                var q = Quaternion.Euler(0f, yaw, 0f) * Quaternion.Euler(-14f, 0f, 0f);
                Loft(0.055f, 4, 0f, 0f, 0f, 0.24f, 0.10f, 0f, 0.012f, 0f, 0.275f, 0.135f, 0f, 0.06f, 0.004f, 0.295f, 0.155f, 0f, 0.16f, 0.006f, 0.30f, 0.16f, 0f, 0.27f, 0.002f, 0.29f, 0.15f,
                     0f, 0.335f, -0.006f, 0.265f, 0.125f, 0f, 0.38f, -0.016f, 0.215f, 0.09f, 0f, 0.402f, -0.024f, 0.14f, 0.05f, 0f, 0.408f, -0.026f, 0.07f, 0.02f);
                Loft(0.025f, 3, 0f, 0.035f, 0.082f, 0.17f, 0.03f, 0f, 0.045f, 0.088f, 0.20f, 0.055f, 0f, 0.11f, 0.094f, 0.21f, 0.066f, 0f, 0.165f, 0.09f, 0.205f, 0.055f, 0f, 0.195f, 0.082f, 0.18f, 0.03f, 0f, 0.202f, 0.078f, 0.15f, 0.012f);
                Done("Bag" + name, Mat("Bag" + name, color, 0.12f), foot, q);
                kit.Sweep(new List<Vector3> { new Vector3(-0.145f, 0.10f, 0.030f), new Vector3(-0.144f, 0.24f, 0.026f), new Vector3(-0.128f, 0.325f, 0.018f), new Vector3(-0.09f, 0.376f, 0.004f), new Vector3(0f, 0.393f, -0.008f),
                    new Vector3(0.09f, 0.376f, 0.004f), new Vector3(0.128f, 0.325f, 0.018f), new Vector3(0.144f, 0.24f, 0.026f), new Vector3(0.145f, 0.10f, 0.030f) }, RoundRect(0.008f, 0.008f, 0.002f, 1), Vector3.forward, true);       // zippers
                kit.Sweep(new List<Vector3> { new Vector3(-0.095f, 0.168f, 0.116f), new Vector3(0f, 0.170f, 0.121f), new Vector3(0.095f, 0.168f, 0.116f) }, RoundRect(0.006f, 0.008f, 0.002f, 1), Vector3.up, true);
                kit.Sweep(Bend(0.02f, new Vector3(-0.035f, 0.392f, -0.03f), new Vector3(-0.03f, 0.435f, -0.034f), new Vector3(0.03f, 0.435f, -0.034f), new Vector3(0.035f, 0.392f, -0.03f)), RoundRect(0.022f, 0.005f, 0.002f, 1), Vector3.forward, true);
                foreach (float s in new[] { -1f, 1f })
                    kit.Sweep(new List<Vector3> { new Vector3(s * 0.07f, 0.375f, -0.055f), new Vector3(s * 0.085f, 0.33f, -0.090f), new Vector3(s * 0.095f, 0.22f, -0.100f), new Vector3(s * 0.11f, 0.10f, -0.092f), new Vector3(s * 0.12f, 0.045f, -0.060f) },
                        RoundRect(0.055f, 0.010f, 0.004f, 2), Vector3.back, true);
                Done("Straps" + name, web, foot, q);
            }
            // The scooter stands on its kickstand.
            Vector3 sc = new Vector3(-0.75f, 0.032f + chips(-0.75f, 4.2f), 4.2f);
            var lean = Quaternion.Euler(0f, 78f, 0f) * Quaternion.Euler(0f, 0f, -7f);
            kit.Sweep(new List<Vector3> { new Vector3(0f, 0.088f, -0.235f), new Vector3(0f, 0.088f, 0.16f), new Vector3(0f, 0.115f, 0.215f) }, RoundRect(0.115f, 0.026f, 0.010f, 3), Vector3.up, true);
            kit.Sweep(Line(new Vector3(0f, 0.10f, 0.19f), new Vector3(0f, 0.205f, 0.288f)), RoundRect(0.045f, 0.03f, 0.008f, 2), Vector3.forward, true);
            kit.Sweep(new List<Vector3> { new Vector3(0f, 0.135f, -0.21f), new Vector3(0f, 0.152f, -0.28f), new Vector3(0f, 0.135f, -0.345f) }, RoundRect(0.045f, 0.006f, 0.002f, 1), Vector3.up, true);      // the brake over the back wheel
            Done("ScooterDeck", Mat("DeckTeal", new Color(0.12f, 0.44f, 0.46f), 0.5f, 0f, worn), sc, lean);
            Vector3 Stem(float k) => new Vector3(0f, 0.10f + 0.74f * k, 0.305f - 0.075f * k);
            Vector3 bar = Stem(1f);
            kit.Tube(Line(Stem(0.10f), Stem(0.62f)), 0.0175f); kit.Tube(Line(Stem(0.60f), bar), 0.0135f, 10); kit.Tube(Line(Stem(0.56f), Stem(0.63f)), 0.0225f);
            kit.Tube(Line(bar - Vector3.right * 0.10f, bar + Vector3.right * 0.10f), 0.0125f, 10);
            foreach (float s in new[] { -1f, 1f })
            {
                kit.Box(new Vector3(s * 0.022f, 0.10f, 0.305f), new Vector3(0.006f, 0.11f, 0.030f), Quaternion.identity);
                kit.Box(new Vector3(s * 0.022f, 0.075f, -0.265f), new Vector3(0.006f, 0.030f, 0.10f), Quaternion.identity);
            }
            foreach (float z in new[] { 0.305f, -0.30f }) kit.Tube(Line(new Vector3(-0.03f, 0.06f, z), new Vector3(0.03f, 0.06f, z)), 0.008f, 8);
            kit.Tube(Line(new Vector3(0.05f, 0.08f, -0.05f), new Vector3(0.085f, 0f, -0.03f)), 0.006f, 8);
            Done("ScooterSteel", galv, sc, lean);
            foreach (float s in new[] { -1f, 1f }) kit.Tube(Line(bar + Vector3.right * (s * 0.085f), bar + Vector3.right * (s * 0.185f)), 0.018f);
            foreach (float z in new[] { 0.305f, -0.30f }) kit.Tube(Line(new Vector3(-0.014f, 0.06f, z), new Vector3(0.014f, 0.06f, z)), 0.060f, 28);
            kit.Box(new Vector3(0f, 0.1015f, -0.04f), new Vector3(0.095f, 0.002f, 0.33f), Quaternion.identity);
            Done("ScooterRubber", rubber, sc, lean);
        }

        /// <summary>Makes the big pieces solid (B2468): the player and the horse walked straight through the tower, the slide and the swings'
        /// legs. Called once the children stand in their places. The seats and the plank, which the children move with, stay open.</summary>
        internal static void Solid(Transform root)
        {
            void Box(Vector3 mid, Vector3 size, Quaternion turn)
            {
                var go = new GameObject("Play_Solid");
                go.transform.SetParent(root, false);
                go.transform.localPosition = mid; go.transform.localRotation = turn;
                go.AddComponent<BoxCollider>().size = size;
            }
            foreach (float x in new[] { -1.75f, 1.75f })
                foreach (float z in new[] { -0.85f, 0.85f })
                {
                    Vector3 foot = SwingAt + new Vector3(x, 0f, z), head = SwingAt + new Vector3(x, Top, 0f);
                    Box((foot + head) * 0.5f, new Vector3(0.09f, 0.09f, Vector3.Distance(foot, head)), Quaternion.LookRotation(head - foot, Vector3.right));
                }
            Box(SlideAt + Vector3.up * 1.6f, new Vector3(1.1f, 3.2f, 1.1f), Quaternion.identity);
            Vector3 up = SlideAt + new Vector3(0f, Deck, 0.6f), down = SlideAt + new Vector3(0f, 0.3f, 2.7f);
            Box((up + down) * 0.5f, new Vector3(0.6f, 0.2f, Vector3.Distance(up, down)), Quaternion.LookRotation(down - up, Vector3.up));
            Box(SeesawAt + Vector3.up * 0.27f, new Vector3(0.9f, 0.54f, 0.4f), Quaternion.identity);
            Box(HorseAt + Vector3.up * 0.45f, new Vector3(0.3f, 0.9f, 0.96f), Quaternion.Euler(0f, HorseYaw, 0f));
        }

        /// <summary>The same line with its corners cut round, twice as many points each time.</summary>
        static Vector2[] Soft(Vector2[] p, int times)
        {
            for (int k = 0; k < times - 1; k++)
            {
                var l = new List<Vector2> { p[0] };
                for (int i = 0; i < p.Length - 1; i++) { l.Add(p[i] * 0.75f + p[i + 1] * 0.25f); l.Add(p[i] * 0.25f + p[i + 1] * 0.75f); }
                l.Add(p[p.Length - 1]);
                p = l.ToArray();
            }
            return p;
        }

        /// <summary>A domed bolt head, its foot at p.</summary>
        static void Bolt(Kit kit, Vector3 p, Vector3 dir)
        {
            dir = dir.normalized;
            Vector3 up = Mathf.Abs(dir.y) > 0.9f ? Vector3.right : Vector3.up;
            kit.Sweep(Line(p, p + dir * 0.008f), Circle(0.012f, 8), up, true);
        }

        /// <summary>A four-sided molded roof, h half wide at the eaves and rise high, with a turned-down edge, ribs at its corners and a knob.</summary>
        static void Roof(Kit kit, Vector3 c, float h, float rise)
        {
            Vector3[] q = { new Vector3(-h, 0f, -h), new Vector3(h, 0f, -h), new Vector3(h, 0f, h), new Vector3(-h, 0f, h) };
            const int Rows = 6;
            for (int inside = 0; inside < 2; inside++)
                for (int k = 0; k < 4; k++)
                {
                    Vector3 a = q[k], b = q[(k + 1) % 4], outw = (a + b).normalized;
                    Vector3 drop = Vector3.up * (inside == 0 ? 0f : -0.02f);
                    int s = kit.v.Count;
                    Vector3 P(int r, float e)
                    {
                        // A little concave, as a molded roof is, and never quite to a point.
                        float t = r / (float)Rows, shrink = 1f - 0.94f * t;
                        return c + drop + Vector3.Lerp(a, b, e) * shrink + Vector3.up * (rise * (t - 0.1f * Mathf.Sin(t * Mathf.PI)));
                    }
                    for (int r = 0; r <= Rows; r++)
                        for (int e = 0; e < 2; e++)
                        {
                            Vector3 along = P(Mathf.Min(r + 1, Rows), 0.5f) - P(Mathf.Max(r - 1, 0), 0.5f), nn = Vector3.Cross((b - a).normalized, along).normalized;
                            if (Vector3.Dot(nn, outw) < 0f) nn = -nn;
                            kit.v.Add(P(r, e)); kit.n.Add(inside == 0 ? nn : -nn); kit.uv.Add(new Vector2(e * 1.4f + k * 0.3f, r / (float)Rows));
                        }
                    for (int r = 0; r < Rows; r++)
                    {
                        int i0 = s + r * 2, i1 = i0 + 1, i2 = i0 + 2, i3 = i0 + 3;
                        if (inside == 0) { kit.t.Add(i0); kit.t.Add(i2); kit.t.Add(i1); kit.t.Add(i1); kit.t.Add(i2); kit.t.Add(i3); }
                        else { kit.t.Add(i0); kit.t.Add(i1); kit.t.Add(i2); kit.t.Add(i1); kit.t.Add(i3); kit.t.Add(i2); }
                    }
                }
            for (int k = 0; k < 4; k++)
            {
                Vector3 a = q[k], b = q[(k + 1) % 4], d = (b - a).normalized;
                kit.Sweep(Line(c + a - d * 0.012f - Vector3.up * 0.022f, c + b + d * 0.012f - Vector3.up * 0.022f), RoundRect(0.024f, 0.075f, 0.01f, 2), Vector3.up, true);
                var rib = new List<Vector3>();
                for (int r = 0; r <= Rows; r++) { float t = r / (float)Rows; rib.Add(c + a * (1f - 0.94f * t) + Vector3.up * (rise * (t - 0.1f * Mathf.Sin(t * Mathf.PI)))); }
                kit.Sweep(rib, Circle(0.018f, 8), Vector3.up, true);
            }
            kit.Sweep(new List<Vector3> { c + Vector3.up * (rise - 0.03f), c + Vector3.up * (rise + 0.03f) }, Circle(0.06f, 14), Vector3.forward, true);
        }

        // Where the child who digs kneels (B2511), from the sandbox's middle: the knees' middle and the way they face, toward the dip,
        // which is 39 cm ahead of the knees, with the pail beside it on their right.
        static readonly Vector2 DigKnees = new Vector2(-0.112f, 0.034f);
        static readonly Vector3 DigWay = new Vector3(-0.8f, 0f, 0.6f);

        /// <summary>How high the sand lies at a place in the sandbox (m over the chips): low mounds, and a dip where a child digs.</summary>
        static float SandHigh(float x, float z) => 0.12f + 0.05f * Mathf.PerlinNoise(x * 2.2f + 7f, z * 2.2f)
            + 0.07f * Mathf.Exp(-((x - 0.85f) * (x - 0.85f) + (z - 0.25f) * (z - 0.25f)) * 6f) - 0.05f * Mathf.Exp(-((x + 0.4f) * (x + 0.4f) + (z - 0.3f) * (z - 0.3f)) * 10f);

        /// <summary>What the children play with in the sand (B2219): a pail, two castles turned out of it, and the shovel, whose place and turn CityPlay sets.</summary>
        static Transform SandToys(Kit kit, Transform root, Vector3 sb, Material sand)
        {
            void Cone(Vector3 foot, float r0, float r1, float high, int sides, bool open)
            {
                int s = kit.v.Count;
                int[] skins = open ? new[] { 1, -1 } : new[] { 1 };
                foreach (int skin in skins)
                {
                    int b = kit.v.Count;
                    for (int i = 0; i <= sides; i++)
                    {
                        float a = i * Mathf.PI * 2f / sides;
                        Vector3 o = new Vector3(Mathf.Cos(a), 0f, Mathf.Sin(a)), nn = (o * high + Vector3.up * (r0 - r1)).normalized * skin;
                        kit.v.Add(foot + o * r0); kit.n.Add(nn); kit.uv.Add(new Vector2(i * 0.05f, 0f));
                        kit.v.Add(foot + o * r1 + Vector3.up * high); kit.n.Add(nn); kit.uv.Add(new Vector2(i * 0.05f, high * 1.2f));
                    }
                    for (int i = 0; i < sides; i++)
                    {
                        int p = b + i * 2;
                        if (skin > 0) { kit.t.Add(p); kit.t.Add(p + 1); kit.t.Add(p + 2); kit.t.Add(p + 2); kit.t.Add(p + 1); kit.t.Add(p + 3); }
                        else { kit.t.Add(p); kit.t.Add(p + 2); kit.t.Add(p + 1); kit.t.Add(p + 2); kit.t.Add(p + 3); kit.t.Add(p + 1); }
                    }
                }
                float y = open ? 0.006f : high, r = open ? r0 : r1;
                int cap = kit.v.Count;
                kit.v.Add(foot + Vector3.up * y); kit.n.Add(Vector3.up); kit.uv.Add(Vector2.zero);
                for (int i = 0; i <= sides; i++)
                {
                    float a = i * Mathf.PI * 2f / sides;
                    kit.v.Add(foot + new Vector3(Mathf.Cos(a) * r, y, Mathf.Sin(a) * r)); kit.n.Add(Vector3.up); kit.uv.Add(new Vector2(Mathf.Cos(a), Mathf.Sin(a)) * (r * 1.2f));
                }
                for (int i = 0; i < sides; i++) { kit.t.Add(cap); kit.t.Add(cap + i + 2); kit.t.Add(cap + i + 1); }
            }
            Cone(sb + new Vector3(0.72f, 0.125f, -0.62f), 0.1f, 0.072f, 0.16f, 18, false);
            Cone(sb + new Vector3(0.96f, 0.125f, -0.5f), 0.1f, 0.074f, 0.145f, 18, false);
            kit.Add(root, "Sand", sand);
            Vector2 by = DigKnees + new Vector2(DigWay.z, -DigWay.x) * 0.30f + new Vector2(DigWay.x, DigWay.z) * 0.33f;
            Vector3 pail = sb + new Vector3(by.x, SandHigh(by.x, by.y) - 0.008f, by.y);
            Cone(pail, 0.07f, 0.095f, 0.16f, 20, true);
            kit.Ring(pail + Vector3.up * 0.16f, Vector3.up, Vector3.right, 0.096f, 0.096f, 0.006f, 20, 6);
            var handle = new List<Vector3>();
            for (int i = 0; i <= 10; i++) { float a = i * Mathf.PI / 10f; handle.Add(pail + new Vector3(Mathf.Cos(a) * 0.1f, 0.152f + Mathf.Sin(a) * 0.045f, Mathf.Sin(a) * 0.09f)); }
            kit.Tube(handle, 0.004f, 6);
            kit.Add(root, "SandPail", Mat("PailRed", new Color(0.72f, 0.16f, 0.12f), 0.42f));
            // The shovel: from the end of its handle along +z to the blade's tip, the blade's hollow side up.
            var shovel = new GameObject("DigShovel").transform;
            shovel.SetParent(root, false);
            shovel.localPosition = sb + new Vector3(-0.72f, 0.185f, -0.42f);
            shovel.localRotation = Quaternion.LookRotation(new Vector3(0.62f, -0.1f, -0.75f));
            Vector3 sh = Vector3.zero, sd = Vector3.forward;
            kit.Tube(Line(sh, sh + sd * 0.16f), 0.009f, 8);
            kit.Tube(Line(sh + Vector3.Cross(Vector3.up, sd) * 0.03f, sh - Vector3.Cross(Vector3.up, sd) * 0.03f), 0.009f, 8);
            kit.Sweep(Line(sh + sd * 0.15f, sh + sd * CityPlay.ShovelLong), RoundRect(0.075f, 0.01f, 0.004f, 2), Vector3.up, true);
            kit.Add(shovel, "SandShovel", Mat("ShovelBlue", new Color(0.16f, 0.42f, 0.66f), 0.42f));
            return shovel;
        }

        /// <summary>The chute's closed section: the inner surface lip to lip, then a 15 mm shell back underneath.</summary>
        static List<Vector2> CloseU(Vector2[] inner)
        {
            var l = new List<Vector2>();
            for (int i = 0; i < inner.Length; i++) l.Add(inner[i]);
            for (int i = inner.Length - 1; i >= 0; i--)
            {
                var p = inner[i];
                l.Add(new Vector2(p.x * 1.06f + Mathf.Sign(p.x) * 0.004f, p.y - 0.018f));
            }
            return l;
        }
    }
}
