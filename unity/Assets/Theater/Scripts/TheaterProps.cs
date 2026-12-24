using System.Collections.Generic;
using UnityEngine;

namespace Theater
{
    /// <summary>
    /// Act-specific stage dressing at the Grand Theater, shown only during its act (and the act's rehearsal and
    /// encore), like trick riding's flower hoop:
    /// dressage gets the classic arena letters (A K E H C M B F) on small white boards round the sand footing and
    /// low white dressage arena boards along both sides; liberty gets three red show pedestals with gilt edges
    /// beside (never on) the marks and a pair of potted greenery urns at the front corners; trick riding gets two
    /// flag poles with pennants at the back corners. Built once in code (no asset files) and kept under the stage.
    /// Nothing here has a collider, so no prop ever stands in the way of a cue mark. One code path for iOS and Android.
    ///
    /// Layout is in the frame of mark 0 (center stage, facing the house): +z is downstage, x across. The footing runs
    /// about 9.4 m upstage and 9 m downstage of mark 0 and 10.8 m to each side; the other marks are at x ±6,
    /// z +3 (front) and z -4 (back), the act's start at z -8. Everything is symmetric across the stage.
    /// </summary>
    public static class TheaterProps
    {
        const float Floor = -0.015f;           // the sand's top, just under the marks
        const float SideX = 10.45f, BackZ = -9.15f, FrontZ = 8.7f;

        static TheaterStage built;
        static GameObject root, dressage, liberty, trick;
        static Material white, red, gold, iron, terracotta, leaf, leafDark, pennantRed, pennantGold;

        /// <summary>Show the dressing of one act (GrandTheater.Act as int: 0 dressage, 1 trick, 2 liberty).</summary>
        public static void Show(TheaterStage stage, GrandTheater.Act act) => Show(stage, (int)act);

        public static void Show(TheaterStage stage, int act)
        {
            if (stage == null || stage.marks == null || stage.marks.Length == 0 || stage.marks[0] == null) return;
            if (built != stage || root == null) Build(stage);
            if (root == null) return;
            Place(stage);
            root.SetActive(true);
            dressage.SetActive(act == (int)GrandTheater.Act.Dressage);
            trick.SetActive(act == (int)GrandTheater.Act.Trick);
            liberty.SetActive(act == (int)GrandTheater.Act.Liberty);
        }

        public static void Hide()
        {
            if (root != null) root.SetActive(false);
        }

        // ------------------------------------------------------------------ build

        static void Place(TheaterStage stage)
        {
            var m0 = stage.marks[0];
            Vector3 fwd = m0.forward;
            if (stage.start != null) { fwd = m0.position - stage.start.position; }
            fwd.y = 0f;
            if (fwd.sqrMagnitude < 1e-4f) fwd = Vector3.forward;
            root.transform.SetPositionAndRotation(m0.position, Quaternion.LookRotation(fwd.normalized, Vector3.up));
            Vector3 s = stage.transform.lossyScale;
            root.transform.localScale = new Vector3(1f / Mathf.Max(1e-4f, s.x), 1f / Mathf.Max(1e-4f, s.y), 1f / Mathf.Max(1e-4f, s.z));
        }

        static void Build(TheaterStage stage)
        {
            if (root != null) Object.Destroy(root);
            built = stage;
            Material template = null;
            if (stage.renderers != null)
                foreach (var r in stage.renderers) if (r != null && r.sharedMaterial != null) { template = r.sharedMaterial; break; }
            Materials(template);

            root = new GameObject("Theater Props");
            root.transform.SetParent(stage.transform, false);
            Place(stage);
            dressage = Group("Dressage Arena");
            liberty = Group("Liberty Pedestals");
            trick = Group("Trick Pennants");
            BuildDressage(dressage.transform);
            BuildLiberty(liberty.transform);
            BuildTrick(trick.transform);
            root.SetActive(false);
        }

        static GameObject Group(string name)
        {
            var g = new GameObject(name);
            g.transform.SetParent(root.transform, false);
            return g;
        }

        // Dressage: letters clockwise from A (upstage center): K E H down stage left, C downstage, M B F back up.
        static void BuildDressage(Transform p)
        {
            float zA = BackZ + 0.15f, zC = FrontZ;
            float zNearA = -5.6f, zNearC = 5.6f;
            Letter(p, "A", new Vector3(0f, Floor, zA));
            Letter(p, "C", new Vector3(0f, Floor, zC));
            Letter(p, "K", new Vector3(-SideX - 0.25f, Floor, zNearA));
            Letter(p, "E", new Vector3(-SideX - 0.25f, Floor, -0.2f));
            Letter(p, "H", new Vector3(-SideX - 0.25f, Floor, zNearC));
            Letter(p, "M", new Vector3(SideX + 0.25f, Floor, zNearC));
            Letter(p, "B", new Vector3(SideX + 0.25f, Floor, -0.2f));
            Letter(p, "F", new Vector3(SideX + 0.25f, Floor, zNearA));
            // Low white arena boards along both sides, in panels on little feet, with gaps at the letters' boards.
            foreach (float sx in new[] { -SideX, SideX })
            {
                float z0 = BackZ + 0.3f, z1 = FrontZ - 0.3f;
                const float panel = 2.4f, gap = 0.06f;
                for (float z = z0; z < z1 - 0.2f; z += panel + gap)
                {
                    float len = Mathf.Min(panel, z1 - z);
                    float zc = z + len * 0.5f;
                    var board = Part(p, "Arena Board", BoxMesh(new Vector3(0.05f, 0.27f, len)), white, new Vector3(sx, Floor + 0.07f + 0.135f, zc));
                    board.transform.localRotation = Quaternion.Euler(0f, 0f, sx < 0 ? 4f : -4f);   // leaning out a touch, like real boards
                    Part(p, "Arena Board Cap", BoxMesh(new Vector3(0.075f, 0.025f, len)), white, new Vector3(sx + (sx < 0 ? -0.01f : 0.01f), Floor + 0.07f + 0.285f, zc));
                    foreach (float f in new[] { -0.42f, 0.42f })
                        Part(p, "Arena Board Foot", BoxMesh(new Vector3(0.22f, 0.07f, 0.06f)), white, new Vector3(sx, Floor + 0.035f, zc + f * len));
                }
            }
        }

        static void Letter(Transform p, string ch, Vector3 at)
        {
            var g = new GameObject("Arena Letter " + ch);
            g.transform.SetParent(p, false);
            g.transform.localPosition = at;
            Vector3 toCenter = -at; toCenter.y = 0f;
            g.transform.localRotation = Quaternion.LookRotation(toCenter.normalized, Vector3.up);
            // A white painted board on a short post and a foot, the letter facing the arena.
            Part(g.transform, "Board", BoxMesh(new Vector3(0.46f, 0.52f, 0.035f)), white, new Vector3(0f, 0.62f, 0f));
            Part(g.transform, "Board Edge", BoxMesh(new Vector3(0.49f, 0.02f, 0.045f)), white, new Vector3(0f, 0.89f, 0f));
            Part(g.transform, "Post", BoxMesh(new Vector3(0.07f, 0.4f, 0.07f)), white, new Vector3(0f, 0.2f, -0.04f));
            Part(g.transform, "Foot", BoxMesh(new Vector3(0.34f, 0.04f, 0.3f)), white, new Vector3(0f, 0.02f, -0.04f));
            // The letter is painted on both faces (a TextMesh draws through the board and anything in front of it).
            for (int face = 0; face < 2; face++)
                Part(g.transform, "Letter", LetterMesh(ch, face == 0 ? 1f : -1f), Letters(), new Vector3(0f, 0.62f, 0f));
        }

        const string LetterOrder = "AKEHCMBF";                            // arena_letters.png cells, left to right
        static Material letterMat;
        static readonly Dictionary<string, Mesh> letterMeshes = new Dictionary<string, Mesh>();

        static Material Letters()
        {
            if (letterMat != null) return letterMat;
            letterMat = NewMat(null, "Arena letters", Color.white, 0.35f, 0f);
            var tex = Resources.Load<Texture2D>("Theater/arena_letters");
            if (tex != null)
            {
                if (letterMat.HasProperty("_BaseMap")) letterMat.SetTexture("_BaseMap", tex);
                if (letterMat.HasProperty("_MainTex")) letterMat.SetTexture("_MainTex", tex);
            }
            return letterMat;
        }

        // A quad just off one face of the board (side +1 the front, -1 the back), showing that letter's cell.
        static Mesh LetterMesh(string ch, float side)
        {
            string key = ch + side;
            if (letterMeshes.TryGetValue(key, out var have) && have != null) return have;
            int cell = Mathf.Max(0, LetterOrder.IndexOf(ch));
            float u0 = cell / 8f, u1 = (cell + 1) / 8f, hw = 0.2f, hh = 0.225f, z = 0.021f * side;
            var m = new Mesh { name = "Arena letter " + key };
            // The front face looks along +z from the arena's side; mirrored on the back so both read the right way.
            m.vertices = new[] { new Vector3(-hw, -hh, z), new Vector3(hw, -hh, z), new Vector3(hw, hh, z), new Vector3(-hw, hh, z) };
            m.uv = side > 0
                ? new[] { new Vector2(u1, 0f), new Vector2(u0, 0f), new Vector2(u0, 1f), new Vector2(u1, 1f) }
                : new[] { new Vector2(u0, 0f), new Vector2(u1, 0f), new Vector2(u1, 1f), new Vector2(u0, 1f) };
            m.triangles = side > 0 ? new[] { 0, 1, 2, 0, 2, 3 } : new[] { 0, 2, 1, 0, 3, 2 };   // clockwise as seen from that face
            m.RecalculateNormals();
            m.RecalculateBounds();
            letterMeshes[key] = m;
            return m;
        }

        // Liberty: three drum pedestals beside the marks (never on them, nor on the lines between them), urns in front.
        static void BuildLiberty(Transform p)
        {
            var drum = Lathe(new[]
            {
                new Vector2(0f, 0f), new Vector2(0.6f, 0f), new Vector2(0.6f, 0.05f), new Vector2(0.57f, 0.06f),
                new Vector2(0.57f, 0.29f), new Vector2(0.6f, 0.30f), new Vector2(0.6f, 0.35f), new Vector2(0f, 0.35f),
            }, 40);
            var band = Lathe(new[]
            {
                new Vector2(0.575f, 0f), new Vector2(0.612f, 0.006f), new Vector2(0.612f, 0.044f), new Vector2(0.575f, 0.05f),
            }, 40);
            var top = Lathe(new[] { new Vector2(0f, 0.351f), new Vector2(0.54f, 0.351f) }, 40);
            foreach (var at in new[] { new Vector3(-9.2f, Floor, -0.5f), new Vector3(9.2f, Floor, -0.5f), new Vector3(0f, Floor, 6.3f) })
            {
                var g = new GameObject("Show Pedestal");
                g.transform.SetParent(p, false);
                g.transform.localPosition = at;
                Part(g.transform, "Drum", drum, red, Vector3.zero);
                Part(g.transform, "Gilt Foot", band, gold, Vector3.zero);
                Part(g.transform, "Gilt Rim", band, gold, new Vector3(0f, 0.3f, 0f));
                Part(g.transform, "Top", top, red, Vector3.zero);
            }
            // Potted greenery: a stone-colored urn on a short plinth, filled with a mound of clipped box.
            var urn = Lathe(new[]
            {
                new Vector2(0f, 0f), new Vector2(0.24f, 0f), new Vector2(0.24f, 0.08f), new Vector2(0.12f, 0.12f),
                new Vector2(0.1f, 0.22f), new Vector2(0.16f, 0.3f), new Vector2(0.3f, 0.45f), new Vector2(0.36f, 0.62f),
                new Vector2(0.4f, 0.7f), new Vector2(0.4f, 0.75f), new Vector2(0.34f, 0.75f), new Vector2(0.34f, 0.7f), new Vector2(0f, 0.7f),
            }, 32);
            var rim = Lathe(new[] { new Vector2(0.395f, 0f), new Vector2(0.415f, 0.012f), new Vector2(0.415f, 0.038f), new Vector2(0.395f, 0.05f) }, 32);
            var bush = Dome(1f, 18, 9);
            foreach (float sx in new[] { -1f, 1f })
            {
                var g = new GameObject("Greenery Urn");
                g.transform.SetParent(p, false);
                g.transform.localPosition = new Vector3(sx * 9.9f, Floor, 8.2f);
                Part(g.transform, "Urn", urn, terracotta, Vector3.zero);
                Part(g.transform, "Gilt Lip", rim, gold, new Vector3(0f, 0.71f, 0f));
                var b = Part(g.transform, "Greenery", bush, leaf, new Vector3(0f, 0.68f, 0f));
                b.transform.localScale = new Vector3(0.42f, 0.5f, 0.42f);
                int k = 0;
                foreach (var o in new[] { new Vector3(0.2f, 0.82f, 0.12f), new Vector3(-0.18f, 0.86f, -0.1f), new Vector3(0.02f, 0.98f, -0.18f), new Vector3(-0.1f, 0.8f, 0.22f) })
                {
                    var t = Part(g.transform, "Greenery", bush, (k++ & 1) == 0 ? leafDark : leaf, o);
                    t.transform.localScale = new Vector3(0.22f, 0.24f, 0.22f);
                    t.transform.localRotation = Quaternion.Euler(0f, k * 47f, 0f);
                }
            }
        }

        // Trick riding: two white flag poles with gilt finials at the back corners, flying red and gold pennants.
        static void BuildTrick(Transform p)
        {
            const float h = 5.2f;
            var pole = Lathe(new[] { new Vector2(0f, 0f), new Vector2(0.045f, 0f), new Vector2(0.03f, h), new Vector2(0f, h) }, 16);
            var baseMesh = Lathe(new[]
            {
                new Vector2(0f, 0f), new Vector2(0.34f, 0f), new Vector2(0.34f, 0.06f), new Vector2(0.22f, 0.12f),
                new Vector2(0.1f, 0.2f), new Vector2(0.06f, 0.32f), new Vector2(0f, 0.32f),
            }, 24);
            var finial = Dome(1f, 14, 7);
            var pennant = Pennant(1.5f, 0.75f, 0.42f);
            int side = 0;
            foreach (float sx in new[] { -1f, 1f })
            {
                var g = new GameObject("Flag Pole");
                g.transform.SetParent(p, false);
                g.transform.localPosition = new Vector3(sx * 10.0f, Floor, BackZ + 0.35f);
                Part(g.transform, "Pole", pole, white, Vector3.zero);
                Part(g.transform, "Pole Base", baseMesh, iron, Vector3.zero);
                var f = Part(g.transform, "Finial", finial, gold, new Vector3(0f, h - 0.02f, 0f));
                f.transform.localScale = new Vector3(0.08f, 0.16f, 0.08f);
                // Pennants fly toward stage center, the top one red, the lower one gold.
                var top = Part(g.transform, "Pennant", pennant, side == 0 ? pennantRed : pennantGold, new Vector3(0f, h - 0.15f, 0f));
                top.transform.localRotation = Quaternion.Euler(0f, sx < 0 ? 0f : 180f, 0f);
                var low = Part(g.transform, "Pennant", pennant, side == 0 ? pennantGold : pennantRed, new Vector3(0f, h - 1.1f, 0f));
                low.transform.localRotation = Quaternion.Euler(0f, sx < 0 ? 0f : 180f, 0f);
                low.transform.localScale = new Vector3(0.8f, 0.8f, 0.8f);
                side++;
            }
        }

        // ------------------------------------------------------------------ meshes

        static GameObject Part(Transform parent, string name, Mesh mesh, Material mat, Vector3 at)
        {
            var g = new GameObject(name);
            g.transform.SetParent(parent, false);
            g.transform.localPosition = at;
            g.AddComponent<MeshFilter>().sharedMesh = mesh;
            var r = g.AddComponent<MeshRenderer>();
            r.sharedMaterial = mat;
            return g;
        }

        static readonly Dictionary<Vector3, Mesh> boxes = new Dictionary<Vector3, Mesh>();

        /// <summary>A box centered on the origin, with hard edges (four vertices a face).</summary>
        static Mesh BoxMesh(Vector3 size)
        {
            if (boxes.TryGetValue(size, out var cached) && cached != null) return cached;
            Vector3 e = size * 0.5f;
            var v = new List<Vector3>(); var n = new List<Vector3>(); var t = new List<int>();
            void Face(Vector3 nrm, Vector3 u, Vector3 w)
            {
                int b = v.Count;
                Vector3 c = Vector3.Scale(nrm, e);
                Vector3 uu = Vector3.Scale(u, e), ww = Vector3.Scale(w, e);
                v.Add(c - uu - ww); v.Add(c + uu - ww); v.Add(c + uu + ww); v.Add(c - uu + ww);
                for (int i = 0; i < 4; i++) n.Add(nrm);
                t.Add(b); t.Add(b + 2); t.Add(b + 1); t.Add(b); t.Add(b + 3); t.Add(b + 2);
            }
            Face(Vector3.right, Vector3.forward, Vector3.up);
            Face(Vector3.left, Vector3.back, Vector3.up);
            Face(Vector3.up, Vector3.right, Vector3.forward);
            Face(Vector3.down, Vector3.right, Vector3.back);
            Face(Vector3.forward, Vector3.left, Vector3.up);
            Face(Vector3.back, Vector3.right, Vector3.up);
            var m = new Mesh { name = "Theater prop box" };
            m.SetVertices(v); m.SetNormals(n); m.SetTriangles(t, 0);
            m.RecalculateBounds();
            boxes[size] = m;
            return m;
        }

        /// <summary>A surface of revolution round y from a profile of (radius, height) points, each profile segment
        /// with its own hard-edged ring so rims and steps stay crisp while the round reads smooth.</summary>
        static Mesh Lathe(Vector2[] profile, int seg)
        {
            var v = new List<Vector3>(); var n = new List<Vector3>(); var t = new List<int>();
            for (int s = 0; s + 1 < profile.Length; s++)
            {
                Vector2 a = profile[s], b = profile[s + 1];
                Vector2 d = b - a;
                if (d.sqrMagnitude < 1e-8f) continue;
                Vector2 nn = new Vector2(d.y, -d.x).normalized;   // outward for a profile running up the outside
                int baseIdx = v.Count;
                for (int i = 0; i <= seg; i++)
                {
                    float ang = i * Mathf.PI * 2f / seg;
                    float c = Mathf.Cos(ang), si = Mathf.Sin(ang);
                    v.Add(new Vector3(a.x * c, a.y, a.x * si));
                    v.Add(new Vector3(b.x * c, b.y, b.x * si));
                    var nr = new Vector3(nn.x * c, nn.y, nn.x * si);
                    n.Add(nr); n.Add(nr);
                }
                for (int i = 0; i < seg; i++)
                {
                    int i0 = baseIdx + i * 2, i1 = i0 + 2;
                    t.Add(i0); t.Add(i0 + 1); t.Add(i1);
                    t.Add(i1); t.Add(i0 + 1); t.Add(i1 + 1);
                }
            }
            var m = new Mesh { name = "Theater prop lathe" };
            m.SetVertices(v); m.SetNormals(n); m.SetTriangles(t, 0);
            m.RecalculateBounds();
            return m;
        }

        /// <summary>A unit dome (half sphere, flat side down at y 0, rising to y r), smooth shaded.</summary>
        static Mesh Dome(float r, int seg, int rings)
        {
            var v = new List<Vector3>(); var n = new List<Vector3>(); var t = new List<int>();
            for (int j = 0; j <= rings; j++)
            {
                float phi = j * Mathf.PI * 0.5f / rings;          // 0 at the equator, pi/2 at the top
                for (int i = 0; i <= seg; i++)
                {
                    float th = i * Mathf.PI * 2f / seg;
                    var d = new Vector3(Mathf.Cos(phi) * Mathf.Cos(th), Mathf.Sin(phi), Mathf.Cos(phi) * Mathf.Sin(th));
                    v.Add(d * r); n.Add(d);
                }
            }
            int row = seg + 1;
            for (int j = 0; j < rings; j++)
                for (int i = 0; i < seg; i++)
                {
                    int a = j * row + i, b = a + row;
                    t.Add(a); t.Add(b); t.Add(a + 1);
                    t.Add(a + 1); t.Add(b); t.Add(b + 1);
                }
            var m = new Mesh { name = "Theater prop dome" };
            m.SetVertices(v); m.SetNormals(n); m.SetTriangles(t, 0);
            m.RecalculateBounds();
            return m;
        }

        /// <summary>A swallow-tailed pennant hanging off the pole along +x, gently rippled, with both faces.</summary>
        static Mesh Pennant(float length, float drop, float notch)
        {
            const int cols = 12;
            var v = new List<Vector3>(); var n = new List<Vector3>(); var t = new List<int>();
            for (int side = 0; side < 2; side++)
            {
                int b0 = v.Count;
                for (int i = 0; i <= cols; i++)
                {
                    float u = (float)i / cols;
                    float x = 0.04f + u * length;
                    float sag = 0.12f * u * u;
                    float ripple = 0.06f * Mathf.Sin(u * Mathf.PI * 2.2f) * u;
                    float topY = -sag;
                    float h = drop * (1f - u * 0.55f);
                    float botY = topY - h;
                    if (i == cols) botY = topY - h * (1f - notch);  // the swallow-tail's notch at the fly end
                    Vector3 nrm = side == 0 ? Vector3.forward : Vector3.back;
                    v.Add(new Vector3(x, topY, ripple)); v.Add(new Vector3(x, botY, ripple));
                    n.Add(nrm); n.Add(nrm);
                }
                for (int i = 0; i < cols; i++)
                {
                    int a = b0 + i * 2, c = a + 2;
                    if (side == 0) { t.Add(a); t.Add(c); t.Add(a + 1); t.Add(c); t.Add(c + 1); t.Add(a + 1); }
                    else { t.Add(a); t.Add(a + 1); t.Add(c); t.Add(c); t.Add(a + 1); t.Add(c + 1); }
                }
            }
            var m = new Mesh { name = "Theater pennant" };
            m.SetVertices(v); m.SetNormals(n); m.SetTriangles(t, 0);
            m.RecalculateNormals();
            m.RecalculateBounds();
            return m;
        }

        // ------------------------------------------------------------------ materials

        static void Materials(Material template)
        {
            if (white != null) return;
            white = NewMat(template, "Arena board paint", new Color(0.90f, 0.89f, 0.86f), 0.35f, 0f);
            red = NewMat(template, "Pedestal velvet red", new Color(0.46f, 0.05f, 0.06f), 0.32f, 0f);
            gold = NewMat(template, "Props gilt", new Color(0.86f, 0.66f, 0.27f), 0.55f, 0.6f);
            iron = NewMat(template, "Pole base iron", new Color(0.10f, 0.09f, 0.085f), 0.4f, 0.5f);
            terracotta = NewMat(template, "Urn stone", new Color(0.62f, 0.58f, 0.52f), 0.2f, 0f);
            leaf = NewMat(template, "Clipped box green", new Color(0.13f, 0.22f, 0.09f), 0.12f, 0f);
            leafDark = NewMat(template, "Clipped box dark", new Color(0.08f, 0.15f, 0.06f), 0.1f, 0f);
            pennantRed = NewMat(template, "Pennant red", new Color(0.55f, 0.06f, 0.07f), 0.25f, 0f);
            pennantGold = NewMat(template, "Pennant gold", new Color(0.80f, 0.60f, 0.20f), 0.3f, 0.1f);
        }

        /// <summary>A plain Lit material when the shader is in the build, else a cleaned copy of the template (as
        /// TheaterCostume.NewMat does, so nothing is lost to shader stripping).</summary>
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
            return m;
        }
    }
}
