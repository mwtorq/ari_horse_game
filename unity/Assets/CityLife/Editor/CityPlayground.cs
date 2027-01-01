using System.Collections.Generic;
using System.IO;
using UnityEditor;
using UnityEngine;

namespace CityLife.EditorTools
{
    /// <summary>
    /// The Central Park playground (B1416), modelled in code at scene build time: bent steel tube frames with rounded
    /// corners, end caps and foot plates, linked chains, sagging rubber belt seats, a molded slide chute with rolled
    /// lips and a run-out, a ladder with flat treads, a deck with plastic side panels, a seesaw on a tube A-frame with
    /// a rounded plank, saddle seats, bent handles and half-buried tyre bumpers, a timber sandbox with uneven sand,
    /// and a wood-chip safety surface. Each material is one mesh; the swings and the seesaw plank are separate so
    /// <see cref="CityPlay"/> can move them. No colliders.
    /// </summary>
    static class CityPlayground
    {
        // Local layout (meters, +Z is the direction the swings face and the slide runs).
        public static readonly Vector3 SwingAt = new Vector3(-3.3f, 0f, -0.6f), SlideAt = new Vector3(2.8f, 0f, -0.4f),
            SeesawAt = new Vector3(0.2f, 0f, 3.1f), SandAt = new Vector3(-0.6f, 0f, -3.1f);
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
                        uv.Add(new Vector2(round + j / (float)m, along * uvScale));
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
                    for (int j = 0; j < m; j++) { v.Add(v[ring + j]); n.Add(nrm); uv.Add(Vector2.zero); }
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
            var timber = Mat("Timber", woodTex != null ? new Color(0.95f, 0.93f, 0.9f) : new Color(0.4f, 0.35f, 0.3f), 0.08f, 0f, woodTex);
            var green = Mat("PowderGreen", greenTex != null ? Color.white : new Color(0.09f, 0.3f, 0.17f), 0.36f, 0f, greenTex);
            var galv = Mat("Galvanized", new Color(0.66f, 0.67f, 0.68f), 0.42f, 0.55f, worn);
            var rubber = Mat("Rubber", new Color(0.085f, 0.083f, 0.08f), 0.2f, 0f, worn);
            var yellow = Mat("PlasticYellow", new Color(0.88f, 0.66f, 0.14f), 0.45f, 0f, worn);
            var blue = Mat("PlasticBlue", new Color(0.14f, 0.33f, 0.58f), 0.4f, 0f, worn);
            var red = Mat("PaintRed", redTex != null ? Color.white : new Color(0.62f, 0.14f, 0.1f), 0.34f, 0f, redTex);
            // Once round a pipe is 0.15 to 0.3 m, so only that much of the picture goes round it: chips keep their shape.
            green.SetTextureScale("_BaseMap", new Vector2(0.28f, 1f));
            red.SetTextureScale("_BaseMap", new Vector2(0.6f, 1f));
            var kit = new Kit { drift = true };

            // Wood-chip surface, a little uneven and banked up against the timber edge.
            float Chips(float x, float z) =>
                0.025f * Mathf.PerlinNoise(x * 0.9f + 3f, z * 0.9f) + 0.04f * Mathf.Clamp01(1f - Mathf.Min(5.5f - Mathf.Abs(x), 4.7f - Mathf.Abs(z)) / 0.6f);
            kit.Grid(new Vector3(0f, 0.02f, 0f), 11f, 9.4f, 44, 38, Chips, 0.6f);
            kit.Add(root, "WoodChips", chips);
            WornEarth(root, Chips);
            foreach (var (a, b) in new[] { (new Vector3(-5.6f, 0.08f, 4.75f), new Vector3(5.6f, 0.08f, 4.75f)), (new Vector3(-5.6f, 0.08f, -4.75f), new Vector3(5.6f, 0.08f, -4.75f)),
                                           (new Vector3(5.55f, 0.08f, -4.8f), new Vector3(5.55f, 0.08f, 4.8f)), (new Vector3(-5.55f, 0.08f, -4.8f), new Vector3(-5.55f, 0.08f, 4.8f)) })
                kit.Sweep(Line(a, b), RoundRect(0.12f, 0.18f, 0.02f), Vector3.up, true, 1f);
            // Sandbox: timber frame, sand with low mounds and a dip where someone has been digging.
            Vector3 sb = SandAt;
            foreach (var (a, b) in new[] { (new Vector3(-1.3f, 0.13f, 1f), new Vector3(1.3f, 0.13f, 1f)), (new Vector3(-1.3f, 0.13f, -1f), new Vector3(1.3f, 0.13f, -1f)),
                                           (new Vector3(1.22f, 0.13f, -1.07f), new Vector3(1.22f, 0.13f, 1.07f)), (new Vector3(-1.22f, 0.13f, -1.07f), new Vector3(-1.22f, 0.13f, 1.07f)) })
                kit.Sweep(Line(sb + a, sb + b), RoundRect(0.15f, 0.26f, 0.025f), Vector3.up, true, 1f);
            kit.Add(root, "Timber", timber);
            kit.Grid(sb + new Vector3(0f, 0.12f, 0f), 2.3f, 1.86f, 23, 18, (x, z) =>
                0.05f * Mathf.PerlinNoise(x * 2.2f + 7f, z * 2.2f) + 0.07f * Mathf.Exp(-((x - 0.5f) * (x - 0.5f) + (z + 0.2f) * (z + 0.2f)) * 6f)
                - 0.05f * Mathf.Exp(-((x + 0.4f) * (x + 0.4f) + (z - 0.3f) * (z - 0.3f)) * 10f), 1.2f);
            kit.Add(root, "Sand", sand);

            // ---- swing set: two A-frames of bent tube, a top beam with capped ends, foot plates, hanger clamps.
            Vector3 sw = SwingAt;
            foreach (float x in new[] { -1.75f, 1.75f })
            {
                kit.Tube(Bend(0.16f, sw + new Vector3(x, 0f, -0.85f), sw + new Vector3(x, Top - 0.02f, 0f), sw + new Vector3(x, 0f, 0.85f)), 0.042f);
                kit.Tube(Line(sw + new Vector3(x, 0.55f, -0.64f), sw + new Vector3(x, 0.55f, 0.64f)), 0.025f);   // cross brace
            }
            kit.Tube(Line(sw + new Vector3(-1.95f, Top, 0f), sw + new Vector3(1.95f, Top, 0f)), 0.05f, 14);
            foreach (float x in new[] { -1.75f, 1.75f })
                kit.Tube(Line(sw + new Vector3(x - 0.08f, Top, 0f), sw + new Vector3(x + 0.08f, Top, 0f)), 0.065f, 14);   // frame clamp
            kit.Add(root, "SwingFrame", green);
            foreach (float x in new[] { -1.75f, 1.75f })
                foreach (float z in new[] { -0.85f, 0.85f }) kit.Box(sw + new Vector3(x, 0.01f, z), new Vector3(0.22f, 0.02f, 0.22f), Quaternion.identity);
            foreach (float x in new[] { -0.8f, 0.8f })
                foreach (float dx in new[] { -0.22f, 0.22f })
                    kit.Tube(Line(sw + new Vector3(x + dx, Top - 0.07f, 0f), sw + new Vector3(x + dx, Top + 0.07f, 0f)), 0.03f, 10);   // hanger
            kit.Add(root, "SwingFeet", galv);

            var play = root.gameObject.AddComponent<CityPlay>();
            var swings = new List<Transform>(); var seats = new List<Transform>();
            foreach (float x in new[] { -0.8f, 0.8f })
            {
                var pivot = new GameObject("Play_Swing").transform;
                pivot.SetParent(root, false);
                pivot.localPosition = sw + new Vector3(x, Top - 0.06f, 0f);
                float len = Top - 0.06f - SeatY;
                // Chains: links 26 mm apart, each turned a quarter round from the last.
                foreach (float dx in new[] { -0.22f, 0.22f })
                {
                    int links = Mathf.FloorToInt((len - 0.06f) / 0.026f);
                    for (int i = 0; i < links; i++)
                    {
                        Vector3 p = new Vector3(dx, -0.02f - i * 0.026f, 0f);
                        kit.Ring(p, i % 2 == 0 ? Vector3.forward : Vector3.right, Vector3.up, 0.0175f, 0.0085f, 0.0032f, 10, 5);
                    }
                }
                kit.Add(pivot, "Chain", galv);
                // Belt seat: a sagging strip of rubber, wrapped at each end round a steel clevis.
                var belt = new List<Vector3>();
                for (int i = 0; i <= 12; i++)
                {
                    float s = -0.25f + 0.5f * i / 12f;
                    belt.Add(new Vector3(s, -len + 0.07f * (s / 0.25f) * (s / 0.25f), 0f));
                }
                kit.Sweep(belt, RoundRect(0.014f, 0.17f, 0.006f, 2), Vector3.forward, true);
                kit.Add(pivot, "Seat", rubber);
                foreach (float dx in new[] { -0.24f, 0.24f }) kit.Box(new Vector3(dx, -len + 0.09f, 0f), new Vector3(0.03f, 0.05f, 0.18f), Quaternion.identity);
                kit.Add(pivot, "SeatClamp", galv);
                var seat = new GameObject("Play_SwingSeat").transform;
                seat.SetParent(pivot, false);
                seat.localPosition = new Vector3(0f, -len + 0.02f, 0f);
                swings.Add(pivot); seats.Add(seat);
            }
            play.swings = swings.ToArray(); play.swingSeats = seats.ToArray();

            // ---- slide: four posts with domed caps, a deck, plastic side panels, a ladder and a molded chute.
            Vector3 sl = SlideAt;
            var posts = new[] { new Vector3(-0.5f, 0f, -0.5f), new Vector3(0.5f, 0f, -0.5f), new Vector3(-0.5f, 0f, 0.5f), new Vector3(0.5f, 0f, 0.5f) };
            foreach (var o in posts) kit.Tube(Line(sl + o, sl + o + Vector3.up * (Deck + 1.0f)), 0.05f, 14);
            foreach (float x in new[] { -0.5f, 0.5f })
                kit.Tube(Bend(0.12f, sl + new Vector3(x, Deck + 0.95f, 0.5f), sl + new Vector3(x, Deck + 0.95f, -0.5f)), 0.03f);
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
            kit.Box(sl + new Vector3(0f, Deck, 0f), new Vector3(1.04f, 0.04f, 1.04f), Quaternion.identity);
            foreach (var o in posts) kit.Box(sl + o + Vector3.up * 0.01f, new Vector3(0.2f, 0.02f, 0.2f), Quaternion.identity);
            kit.Add(root, "SlideSteel", galv);
            foreach (var o in posts)
            {
                kit.Ring(sl + o + Vector3.up * (Deck + 1.02f), Vector3.up, Vector3.right, 0.03f, 0.03f, 0.03f, 10, 8);
            }
            foreach (float x in new[] { -0.52f, 0.52f })
                kit.Sweep(Line(sl + new Vector3(x, Deck + 0.42f, -0.42f), sl + new Vector3(x, Deck + 0.42f, 0.42f)), RoundRect(0.03f, 0.72f, 0.012f, 2), Vector3.up, true);
            kit.Add(root, "SlidePanels", blue);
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
            kit.Sweep(chute, CloseU(inner), Vector3.up, false);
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
                st.localPosition = new Vector3(x, 0.09f, 0f);
                st.localRotation = Quaternion.LookRotation(new Vector3(-Mathf.Sign(x), 0f, 0f), Vector3.up);
                var hd = new GameObject("Play_SeesawHandle").transform;
                hd.SetParent(plank, false);
                hd.localPosition = new Vector3(hx, 0.33f, 0f);
                sseats.Add(st); handles.Add(hd);
            }
            kit.Add(plank, "SeesawSeats", rubber);
            play.seesaw = plank; play.seesawSeats = sseats.ToArray(); play.seesawHandles = handles.ToArray();
            return play;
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
