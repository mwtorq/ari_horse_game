using System;
using System.Collections.Generic;
using System.Linq;
using UnityEditor;
using UnityEngine;

namespace People.EditorTools
{
    /// <summary>
    /// Corrections to the riders' own hair and clothes meshes, made when PeopleBuilder builds the rider prefabs (the
    /// MakeHuman models stay as they are):
    ///   Pigtails (B1592, user, Dec 25, 2026: "pigtails are in a braid"): the free model is two braids lying together
    ///            down the back. These are two loose tails, one behind each ear, made from the ponytail.
    ///   Jean shorts (B1598, user photo: "This is not a good look"): the free model is cut like underwear. These are the
    ///            rider's jeans cut off above the knee, a little wider so the legs don't show through.
    ///   Tee (B1598): stands off the skin, which showed through at the shoulders, and its hem hangs over the waistband.
    ///   Jeans: the cuffs hang over the ankle of the boots, which stuck out through them like a torn edge.
    ///   Button shirts and sweaters: stand off the skin too, which showed as two pale slits by the boy's collar.
    ///   Collar (B1620): the boy's button shirt is a plain round-neck top. Its shirts get a folded collar, a button front and
    ///            buttons, shaped by Tools/people/make_collar.py (Data/boy_collar.json) and worn by TrimShirts. The girl's, whose
    ///            buttons were only painted on, get real ones (Data/girl_buttons.json). All of them get cuffs, and the
    ///            coats and blazers get lapels, a front edge and buttons (Tools/people/make_tailoring.py).
    /// Points are worked out in the figure's rest pose, in metres: x across, y toward the back, z up.
    /// </summary>
    public static partial class RiderClothes
    {
        /// <summary>Materials only the replaced meshes used, kept out of the game.</summary>
        public static bool Retired(string material) => material == "M_Hair_pigtails" || material == "M_Pants_Shorts";

        class Part
        {
            public SkinnedMeshRenderer smr;
            public Mesh mesh;
            public int[] tris;              // its triangles, once asked for (Waist)
            public Matrix4x4 toRest;        // mesh space to the figure's own space, in the rest pose
            public Vector3[] at, up;        // position and normal, x across, y back, z up
            public Vector3 Back(Vector3 p) => toRest.inverse.MultiplyPoint3x4(new Vector3(p.x, p.z, -p.y));
            public Vector3 BackDir(Vector3 d) => toRest.inverse.MultiplyVector(new Vector3(d.x, d.z, -d.y)).normalized;
        }

        public static void Fix(GameObject go, string folder)
        {
            foreach (var (what, fix) in new (string, Action<GameObject, string>)[] { ("pigtails", Pigtails), ("shorts", Shorts), ("jeans", Jeans), ("tee", Tee), ("shirts", Shirts) })
                try { fix(go, folder); }
                catch (Exception e) { Debug.LogError($"[People] rider {what} FAIL on {go.name}: {e}"); }
        }

        static Part Load(GameObject go, string name)
        {
            var smr = go.GetComponentsInChildren<SkinnedMeshRenderer>(true).FirstOrDefault(r => r.name == name);
            if (smr == null || smr.sharedMesh == null) return null;
            var p = new Part { smr = smr, mesh = smr.sharedMesh };
            p.toRest = go.transform.worldToLocalMatrix * smr.bones[0].localToWorldMatrix * p.mesh.bindposes[0];
            Vector3 Axes(Vector3 v) => new Vector3(v.x, -v.z, v.y);
            p.at = p.mesh.vertices.Select(v => Axes(p.toRest.MultiplyPoint3x4(v))).ToArray();
            p.up = p.mesh.normals.Select(v => Axes(p.toRest.MultiplyVector(v)).normalized).ToArray();
            if (p.at.Length == 0 || p.up.Length != p.at.Length) throw new Exception("unreadable mesh " + name);
            return p;
        }

        static Vector3 Bone(GameObject go, string name)
        {
            var t = go.GetComponentsInChildren<Transform>(true).First(x => x.name.Equals(name, StringComparison.OrdinalIgnoreCase));
            Vector3 v = go.transform.InverseTransformPoint(t.position);
            return new Vector3(v.x, -v.z, v.y);
        }

        static Mesh Save(Mesh m, GameObject go, string name, string folder)
        {
            m.name = go.name + "_" + name;
            m.RecalculateBounds();
            AssetDatabase.CreateAsset(m, $"{folder}/{m.name}.asset");
            var so = new SerializedObject(m);                           // no second copy in memory on the device
            var readable = so.FindProperty("m_IsReadable");
            if (readable != null) { readable.boolValue = false; so.ApplyModifiedPropertiesWithoutUndo(); }
            return m;
        }

        /// <summary>One number per place: vertices split by a seam share it, so they move together and stay closed.</summary>
        static int[] Weld(Vector3[] at)
        {
            var key = new Dictionary<Vector3Int, int>();
            var id = new int[at.Length];
            for (int i = 0; i < at.Length; i++)
            {
                var k = new Vector3Int(Mathf.RoundToInt(at[i].x * 1e4f), Mathf.RoundToInt(at[i].y * 1e4f), Mathf.RoundToInt(at[i].z * 1e4f));
                if (!key.TryGetValue(k, out id[i])) key[k] = id[i] = key.Count;
            }
            return id;
        }

        /// <summary>Moves every point by move(point, its normal there).</summary>
        static void Move(Vector3[] at, Vector3[] up, Func<Vector3, Vector3, Vector3> move)
        {
            var id = Weld(at);
            var sum = new Vector3[at.Length];
            for (int i = 0; i < at.Length; i++) sum[id[i]] += up[i];
            for (int i = 0; i < at.Length; i++) at[i] += move(at[i], sum[id[i]].normalized);
        }

        // ------------------------------------------------------------------ pigtails

        static void Pigtails(GameObject go, string folder)
        {
            var pony = Load(go, "Hair_ponytail");
            var pig = go.GetComponentsInChildren<SkinnedMeshRenderer>(true).FirstOrDefault(r => r.name == "Hair_pigtails");
            if (pony == null || pig == null) return;                    // the boy has neither
            int n = pony.at.Length;
            // Measured from the head bone, moved to where that bone stands on the figure the numbers were taken from.
            Vector3 off = new Vector3(0f, -0.0377f, 1.602f) - Bone(go, "head");
            var at = pony.at.Select(p => p + off).ToArray();

            // The tail is every loose piece that hangs below the skull; the rest is the hair on the head.
            var tris = pony.mesh.triangles;
            var weld = Weld(at);
            var root = Enumerable.Range(0, n).ToArray();
            int Root(int x) { while (root[x] != x) x = root[x] = root[root[x]]; return x; }
            for (int t = 0; t < tris.Length; t += 3)
            {
                root[Root(weld[tris[t + 1]])] = Root(weld[tris[t]]);
                root[Root(weld[tris[t + 2]])] = Root(weld[tris[t]]);
            }
            var low = Enumerable.Repeat(float.MaxValue, n).ToArray();
            for (int i = 0; i < n; i++) { int r = Root(weld[i]); low[r] = Mathf.Min(low[r], at[i].z); }
            bool Hangs(int v) => low[Root(weld[v])] < 1.46f;

            var pos = new List<Vector3>(); var nor = new List<Vector3>(); var tan = new List<Vector4>();
            var uv = new List<Vector2>(); var wts = new List<BoneWeight>(); var idx = new List<int>();
            var tan0 = pony.mesh.tangents; var uv0 = pony.mesh.uv; var w0 = pony.mesh.boneWeights;
            int headBone = Array.FindIndex(pony.smr.bones, b => b != null && b.name.Equals("head", StringComparison.OrdinalIgnoreCase));
            if (headBone < 0) throw new Exception("no head bone on the ponytail");

            void Copy(bool tail, Func<Vector3, Vector3> place, Func<Vector3, Vector3> turn)
            {
                var made = new Dictionary<int, int>();
                foreach (int v in tris)
                {
                    if (Hangs(v) != tail) continue;                     // a triangle's three corners are always in one piece
                    if (!made.TryGetValue(v, out int k))
                    {
                        made[v] = k = pos.Count;
                        pos.Add(pony.Back(place(at[v]) - off));
                        nor.Add(pony.BackDir(turn(pony.up[v])));
                        Vector3 d = pony.toRest.MultiplyVector(tan0[v]);
                        Vector3 td = pony.BackDir(turn(new Vector3(d.x, -d.z, d.y)));
                        tan.Add(new Vector4(td.x, td.y, td.z, tan0[v].w));
                        uv.Add(uv0[v]);
                        wts.Add(tail ? new BoneWeight { boneIndex0 = headBone, weight0 = 1f } : w0[v]);     // the tails swing with the head
                    }
                    idx.Add(k);
                }
            }

            // The head: the gathered stub the ponytail hung from is laid flat and closed.
            Copy(false, p =>
            {
                float near = new Vector2(p.x, p.z - 1.675f).magnitude, t = Mathf.Clamp01((p.y - 0.05f) / 0.026f);
                t = near < 0.04f ? t * t * (3f - 2f * t) : 0f;
                if (t > 0f) p = new Vector3(p.x * (1f - t), 0.05f + (p.y - 0.05f) * 0.6f + 0.004f * t, 1.675f + (p.z - 1.675f) * (1f - t));
                float r = new Vector2(p.x, p.z - 1.66f).magnitude / 0.05f;
                if (r < 1f && p.y > 0f) p.y = Mathf.Max(p.y, 0.0605f - 0.018f * r * r);
                return p;
            }, d => d);
            int headTris = idx.Count / 3;
            if (headTris == 0) throw new Exception("could not tell the tail from the head");
            // The stub drew in to a point and left a gap a centimeter wide: a small disc of hair just under the surface.
            {
                int near = Enumerable.Range(0, headTris).OrderBy(t => (pos0(t) - new Vector3(0f, 0.05f, 1.64f)).sqrMagnitude).First();
                Vector3 pos0(int t) { Vector3 q = pony.toRest.MultiplyPoint3x4((pos[idx[t * 3]] + pos[idx[t * 3 + 1]] + pos[idx[t * 3 + 2]]) / 3f); return new Vector3(q.x, -q.z, q.y) + off; }
                Vector2 dark = (uv[idx[near * 3]] + uv[idx[near * 3 + 1]] + uv[idx[near * 3 + 2]]) / 3f;
                const int N = 16;
                int first = pos.Count;
                for (int k = 0; k <= N; k++)
                {
                    float a = k * 2f * Mathf.PI / N, r = k == N ? 0f : 0.018f, x = r * Mathf.Cos(a), z = r * Mathf.Sin(a);
                    float d2 = (x * x + (z + 0.013f) * (z + 0.013f)) / 0.0025f;
                    pos.Add(pony.Back(new Vector3(x, 0.0602f - 0.018f * d2, 1.673f + z) - off));
                    nor.Add(pony.BackDir(Vector3.up));                  // y: toward the back
                    Vector3 td = pony.BackDir(new Vector3(0f, 0f, -1f));
                    tan.Add(new Vector4(td.x, td.y, td.z, 1f));
                    uv.Add(dark);
                    wts.Add(new BoneWeight { boneIndex0 = headBone, weight0 = 1f });
                }
                for (int k = 0; k < N; k++) { idx.Add(first + N); idx.Add(first + (k + 1) % N); idx.Add(first + k); }
                headTris = idx.Count / 3;
            }
            // A tail behind each ear, turned to hang out to the side, a bit shorter than the ponytail.
            foreach (float s in new[] { -1f, 1f })
            {
                float c = Mathf.Cos(72f * Mathf.Deg2Rad), q = Mathf.Sin(72f * Mathf.Deg2Rad) * s;
                Vector3 Turn(Vector3 d) => new Vector3(c * d.x + q * d.y, -q * d.x + c * d.y, d.z);
                Copy(true, p =>
                {
                    Vector3 v = Turn(new Vector3(p.x, p.y - 0.055f, (p.z - 1.675f) * 0.86f));
                    return new Vector3(v.x * 0.82f + s * 0.054f, v.y + 0.03f, v.z + 1.65f);
                }, Turn);
            }
            if (idx.Count / 3 == headTris) throw new Exception("could not tell the tail from the head");
            var m = new Mesh();
            m.SetVertices(pos); m.SetNormals(nor); m.SetTangents(tan); m.SetUVs(0, uv);
            m.boneWeights = wts.ToArray();
            m.bindposes = pony.mesh.bindposes;
            m.SetTriangles(idx, 0);
            Wear(pig, pony.smr, Save(m, go, "Hair_pigtails", folder));
            Debug.Log($"[People] pigtails on {go.name}: {headTris} triangles on the head, {idx.Count / 3 - headTris} in the two tails");
        }

        /// <summary>Gives a piece another piece's skeleton and a new mesh made from it.</summary>
        static void Wear(SkinnedMeshRenderer to, SkinnedMeshRenderer from, Mesh mesh)
        {
            to.sharedMesh = mesh;
            to.bones = from.bones;
            to.rootBone = from.rootBone;
            to.localBounds = from.localBounds;
            to.sharedMaterial = from.sharedMaterial;
        }

        // ------------------------------------------------------------------ shorts

        static void Shorts(GameObject go, string folder)
        {
            var jeans = Load(go, "Pants_Jeans");
            var shorts = go.GetComponentsInChildren<SkinnedMeshRenderer>(true).FirstOrDefault(r => r.name == "Pants_Shorts");
            if (jeans == null || shorts == null) return;
            float cut = Bone(go, "calf_l").z + 0.06f;
            var at = jeans.at.ToList(); var up = jeans.up.ToList();
            var tan = jeans.mesh.tangents.ToList(); var uv = jeans.mesh.uv.ToList(); var wts = jeans.mesh.boneWeights.ToList();
            var idx = new List<int>();
            var edge = new Dictionary<(int, int), int>();
            int Cut(int hi, int lo)                                     // where the edge from hi (above) to lo (below) meets the hem
            {
                if (edge.TryGetValue((hi, lo), out int k)) return k;
                float f = Mathf.Clamp01((at[hi].z - cut) / Mathf.Max(1e-6f, at[hi].z - at[lo].z));
                edge[(hi, lo)] = k = at.Count;
                at.Add(Vector3.Lerp(at[hi], at[lo], f));
                up.Add(Vector3.Lerp(up[hi], up[lo], f).normalized);
                Vector4 t = Vector4.Lerp(tan[hi], tan[lo], f); t.w = tan[hi].w;
                tan.Add(t);
                uv.Add(Vector2.Lerp(uv[hi], uv[lo], f));
                wts.Add(wts[hi]);
                return k;
            }
            var tris = jeans.mesh.triangles;
            for (int t = 0; t < tris.Length; t += 3)
            {
                var poly = new List<int>();
                for (int e = 0; e < 3; e++)
                {
                    int a = tris[t + e], b = tris[t + (e + 1) % 3];
                    bool ina = at[a].z >= cut, inb = at[b].z >= cut;
                    if (ina) poly.Add(a);
                    if (ina != inb) poly.Add(ina ? Cut(a, b) : Cut(b, a));
                }
                for (int k = 2; k < poly.Count; k++) { idx.Add(poly[0]); idx.Add(poly[k - 1]); idx.Add(poly[k]); }
            }
            if (idx.Count == 0 || idx.Count >= tris.Length) throw new Exception("the jeans did not cut");
            // Wider down the leg, clear of the thighs.
            var pts = at.ToArray(); var nrm = up.ToArray();
            float top = jeans.at.Max(p => p.z) - 0.12f;
            Move(pts, nrm, (p, d) => d * (0.002f + 0.014f * Mathf.Clamp01((top - p.z) / 0.2f)));
            // Only the points the shorts use.
            var use = new Dictionary<int, int>(); var order = new List<int>();
            for (int i = 0; i < idx.Count; i++)
            {
                if (!use.TryGetValue(idx[i], out int k)) { use[idx[i]] = k = order.Count; order.Add(idx[i]); }
                idx[i] = k;
            }
            var m = new Mesh();
            m.SetVertices(order.Select(i => jeans.Back(pts[i])).ToList());
            m.SetNormals(order.Select(i => jeans.BackDir(nrm[i])).ToList());
            m.SetTangents(order.Select(i => tan[i]).ToList());
            m.SetUVs(0, order.Select(i => uv[i]).ToList());
            m.boneWeights = order.Select(i => wts[i]).ToArray();
            m.bindposes = jeans.mesh.bindposes;
            m.SetTriangles(idx, 0);
            Wear(shorts, jeans.smr, Save(m, go, "Pants_Shorts", folder));
            Debug.Log($"[People] jean shorts on {go.name}: hem {cut:0.00} m up, {idx.Count / 3} triangles");
        }

        // ------------------------------------------------------------------ jeans

        /// <summary>Boot-cut cuffs: near the ankle every point stands just outside the widest the boot reaches in its
        /// direction, easing in from 12 cm above the ankle boot.</summary>
        static void Jeans(GameObject go, string folder)
        {
            const float Ease = 0.12f, Gap = 0.006f;
            var jeans = Load(go, "Pants_Jeans");
            if (jeans == null) return;
            var boots = new List<Vector3>();
            foreach (string name in new[] { "Shoes_Western", "Shoes_Short" }) { var b = Load(go, name); if (b != null) boots.AddRange(b.at); }
            if (boots.Count == 0) return;
            float top = boots.Max(b => b.z), hem = jeans.at.Min(p => p.z), most = 0f;
            int moved = 0;
            var at = (Vector3[])jeans.at.Clone();
            foreach (float s in new[] { -1f, 1f })
            {
                var leg = Enumerable.Range(0, at.Length).Where(i => jeans.at[i].x * s > 0f && jeans.at[i].z < top + Ease).ToArray();
                var boot = boots.Where(b => b.x * s > 0f && b.z > hem - 0.01f).ToArray();
                foreach (int i in leg)
                {
                    Vector3 p = jeans.at[i];
                    Vector2 lo = new Vector2(9f, 9f), hi = -lo;
                    foreach (int k in leg)
                        if (Mathf.Abs(jeans.at[k].z - p.z) < 0.02f) { lo = Vector2.Min(lo, jeans.at[k]); hi = Vector2.Max(hi, jeans.at[k]); }
                    Vector2 mid = (lo + hi) * 0.5f, v = (Vector2)p - mid;
                    float r = v.magnitude, reach = 0f, w = Mathf.SmoothStep(0f, 1f, (top + Ease - p.z) / Ease);
                    if (r < 1e-5f) continue;
                    foreach (var b in boot)
                        if (Mathf.Abs(b.z - Mathf.Min(p.z, top)) < 0.03f) reach = Mathf.Max(reach, Vector2.Dot((Vector2)b - mid, v / r));
                    if (reach <= 0f || reach + Gap <= r) continue;
                    float to = Mathf.Lerp(r, reach + Gap, w);
                    at[i] = new Vector3(mid.x + v.x / r * to, mid.y + v.y / r * to, p.z);
                    most = Mathf.Max(most, to - r);
                    moved++;
                }
            }
            jeans.at = at;
            var m = UnityEngine.Object.Instantiate(jeans.mesh);
            m.vertices = at.Select(jeans.Back).ToArray();
            jeans.smr.sharedMesh = Save(m, go, "Pants_Jeans", folder);
            Debug.Log($"[People] jeans cuffs on {go.name}: {moved} points out over the boots, at most {most * 100f:0.0} cm");
        }

        // ------------------------------------------------------------------ tee

        static void Tee(GameObject go, string folder)
        {
            var tee = Load(go, "Shirt_Tee");
            if (tee == null) return;
            float hem = tee.at.Min(p => p.z);
            Swell(tee, go, folder, (p, d) =>
            {
                float t = Mathf.Clamp01((hem + 0.09f - p.z) / 0.09f);    // the bottom 9 cm drops 5 cm, over the waistband
                return d * (0.009f + 0.005f * t) - new Vector3(0f, 0f, 0.05f * t);
            });
            var print = Load(go, "Print_Tee");
            if (print != null) Swell(print, go, folder, (p, d) => d * 0.0105f);        // the picture stays on top of the cloth
            Debug.Log($"[People] tee on {go.name}: hem {hem - 0.05f:0.00} m up");
        }

        /// <summary>The button shirt and the sweater, 8 mm off the skin; the sweater's picture stays on top.</summary>
        static void Shirts(GameObject go, string folder)
        {
            foreach (var (name, by) in new[] { ("Shirt_Button", 0.008f), ("Shirt_Sweater", 0.008f), ("Print_Sweater", 0.0095f) })
            {
                var p = Load(go, name);
                if (p == null) continue;
                // The girl's shirt ended just above her waistband and left a gap: its bottom 9 cm hangs 3 cm lower
                // (make_collar.py's GIRL_DROP).
                float hem = p.at.Min(v => v.z), drop = name == "Shirt_Button" && go.name.EndsWith("_F") ? 0.03f : 0f;
                Swell(p, go, folder, (at, d) =>
                {
                    float t = drop > 0f ? Mathf.Clamp01((hem + 0.09f - at.z) / 0.09f) : 0f;
                    return d * (by + 0.004f * t) - new Vector3(0f, 0f, drop * t);
                });
                if (name == "Shirt_Button") Collar(p, go, folder);      // from the points in hand: the saved mesh is not readable
            }
        }

        // ------------------------------------------------------------------ collar and button front

        const string TrimCloth = "Trim_Shirt", TrimButtons = "Trim_Buttons",
            CoatCloth = "Trim_Coat", CoatShirt = "Trim_CoatShirt", CoatButtons = "Trim_CoatButtons";
        /// <summary>The shirts that get the collar, cuffs and buttons. Everything else on the same model is a coat, blazer or
        /// jacket, and gets the lapels and dark buttons.</summary>
        static readonly HashSet<string> TrimShirts = new HashSet<string> { "redPlaid", "bluePlaid", "greenFlannel", "whiteShowShirt",
            "westernShowShirt", "blueOxford", "pinkOxford", "sageShirt", "chambrayShirt", "blackShirt", "turquoiseWestern",
            "purpleWestern", "blackWestern", "emeraldWestern", "pinkWestern" };

        [Serializable] class Piece { public float[] v, n, uv, h; public int[] t; }     // h: how far each point stands off the cloth
        [Serializable] class Vee { public float[] left, right; public float low, high; }
        [Serializable] class CollarData { public Piece trim, buttons, coat, coatShirt, coatButtons; public Vee vee; }

        static void Collar(Part shirt, GameObject go, string folder)
        {
            // The girl's shirt model has a collar of its own.
            var data = JsonUtility.FromJson<CollarData>(System.IO.File.ReadAllText(PeopleBuilder.Root + (go.name.EndsWith("_M") ? "/Data/boy_collar.json" : "/Data/girl_buttons.json")));
            Material Plain(string name, Color color, float smooth)
            {
                var m = new Material(Shader.Find("Universal Render Pipeline/Lit")) { name = go.name + "__" + name };
                m.SetColor("_BaseColor", color);
                m.SetFloat("_Metallic", 0f);
                m.SetFloat("_Smoothness", smooth);
                AssetDatabase.CreateAsset(m, $"{folder}/Materials/{m.name}.mat");
                return m;
            }
            if (data.vee?.left != null && data.vee.left.Length == 2) data.coatShirt = Lining(shirt.at, shirt.up, shirt.mesh.triangles, data.vee);
            var log = new List<string>();
            void Add(Piece piece, string name, Func<Material> mat)
            {
                if (piece?.t == null || piece.t.Length == 0) return;    // not every rider has every piece
                Sew(shirt, piece, go, name, mat(), folder);
                log.Add($"{name} {piece.t.Length / 3}");
            }
            Add(data.trim, TrimCloth, () => shirt.smr.sharedMaterial);
            Add(data.buttons, TrimButtons, () => Plain("M_Shirt_Buttons", new Color(0.86f, 0.83f, 0.77f), 0.35f));
            Add(data.coat, CoatCloth, () => shirt.smr.sharedMaterial);
            Add(data.coatShirt, CoatShirt, () => Plain("M_Coat_Shirt", new Color(0.9f, 0.9f, 0.88f), 0.15f));
            Add(data.coatButtons, CoatButtons, () => Plain("M_Coat_Buttons", new Color(0.09f, 0.085f, 0.08f), 0.4f));
            Debug.Log($"[People] tailoring on {go.name}, triangles: {string.Join(", ", log)}");
        }

        /// <summary>The white shirt in the V of the girl's coats. Her model has an open shirt collar and front already, so this
        /// is that very cloth again, cut along the lapels and lying 2.5 mm over it. It is cut from the mesh as the game has it:
        /// one shaped in Blender crossed the coat's cloth, whose four-sided faces are split and lifted a little differently
        /// there (build 3219).</summary>
        static Piece Lining(Vector3[] at, Vector3[] up, int[] tris, Vee v)
        {
            var id = Weld(at);
            var sum = new Vector3[at.Length];
            for (int i = 0; i < at.Length; i++) sum[id[i]] += up[i];
            var depth = at.Select(p => p.y).OrderBy(y => y).ToArray();
            float back = depth[depth.Length / 2] + 0.05f;
            // It reaches 6 mm under the lapels, and less toward the bottom of the V, where they are narrow and close to it.
            float Under(float z) => 0.006f - 0.012f * Mathf.Clamp(1f - (z - v.low - 0.012f) / 0.09f, 0f, 1f);
            var inside = new Func<Vector3, float>[]
            {
                p => p.x - (v.left[0] * p.z + v.left[1]) + Under(p.z),
                p => v.right[0] * p.z + v.right[1] + Under(p.z) - p.x,
                p => p.z - v.low - 0.012f,
                p => v.high + 0.08f - p.z,
            };
            var points = new List<Vector3>();
            var normals = new List<Vector3>();
            var idx = new List<int>();
            for (int t = 0; t < tris.Length; t += 3)
            {
                Vector3 a = at[tris[t]], b = at[tris[t + 1]], c = at[tris[t + 2]];
                Vector3 face = Vector3.Cross(b - a, c - a).normalized;
                if (Vector3.Dot(face, up[tris[t]] + up[tris[t + 1]] + up[tris[t + 2]]) < 0f) face = -face;
                if (face.y > 0.3f || (a.y + b.y + c.y) / 3f > back) continue;
                var poly = Enumerable.Range(t, 3).Select(k => (p: at[tris[k]], n: sum[id[tris[k]]].normalized)).ToList();
                foreach (var d in inside)                           // what is left of the triangle on this side of the line
                {
                    var kept = new List<(Vector3 p, Vector3 n)>();
                    for (int k = 0; k < poly.Count; k++)
                    {
                        var p = poly[k];
                        var q = poly[(k + 1) % poly.Count];
                        float dp = d(p.p), dq = d(q.p);
                        if (dp >= 0f) kept.Add(p);
                        if (dp * dq < 0f) { float s = dp / (dp - dq); kept.Add((p.p + (q.p - p.p) * s, p.n + (q.n - p.n) * s)); }
                    }
                    poly = kept;
                }
                int first = points.Count;
                for (int k = 0; k < poly.Count; k++)
                {
                    if (k >= 2) idx.AddRange(new[] { first, first + k - 1, first + k });
                    points.Add(poly[k].p + poly[k].n * 0.0025f);
                    normals.Add(poly[k].n.normalized);
                }
            }
            float[] Flat(List<Vector3> l) => l.SelectMany(p => new[] { p.x, p.y, p.z }).ToArray();
            return new Piece { v = Flat(points), n = Flat(normals), uv = new float[points.Count * 2], t = idx.ToArray() };
        }

        /// <summary>Adds a piece that moves with the shirt: every point follows the spot of the shirt nearest to it.</summary>
        static void Sew(Part shirt, Piece piece, GameObject go, string name, Material mat, string folder)
        {
            int n = piece.v.Length / 3;
            if (n == 0 || piece.n.Length != piece.v.Length || piece.uv.Length != n * 2) throw new Exception("bad data for " + name);
            Vector3 V(float[] a, int i) => new Vector3(a[i * 3], a[i * 3 + 1], a[i * 3 + 2]);
            var tris = shirt.mesh.triangles;
            var own = shirt.mesh.boneWeights;
            var wts = new BoneWeight[n];
            float far = 0f;
            for (int i = 0; i < n; i++)
            {
                Vector3 p = V(piece.v, i), best = Vector3.zero;
                float least = float.MaxValue;
                int at = 0;
                for (int t = 0; t < tris.Length; t += 3)
                {
                    Vector3 a = shirt.at[tris[t]], b = shirt.at[tris[t + 1]], c = shirt.at[tris[t + 2]];
                    Vector3 k = Nearest(p, a, b, c);
                    float d = (a * k.x + b * k.y + c * k.z - p).sqrMagnitude;
                    if (d < least) { least = d; best = k; at = t; }
                }
                far = Mathf.Max(far, least);
                if (piece.h != null && piece.h.Length == n)
                {
                    Vector3 lift = Lift(p, best, shirt.at, shirt.up, tris, at, piece.h[i]);
                    for (int k = 0; k < 3; k++) piece.v[i * 3 + k] += lift[k];
                }
                wts[i] = Blend(own[tris[at]], best.x, own[tris[at + 1]], best.y, own[tris[at + 2]], best.z);
            }
            if (far > 0.05f * 0.05f) throw new Exception($"{name} is {Mathf.Sqrt(far) * 100f:0.0} cm off the shirt");
            var m = new Mesh();
            m.SetVertices(Enumerable.Range(0, n).Select(i => shirt.Back(V(piece.v, i))).ToList());
            m.SetNormals(Enumerable.Range(0, n).Select(i => shirt.BackDir(V(piece.n, i))).ToList());
            m.SetUVs(0, Enumerable.Range(0, n).Select(i => new Vector2(piece.uv[i * 2], piece.uv[i * 2 + 1])).ToList());
            // The front of a triangle is the side its normals are on, whichever way the axes were turned.
            var idx = (int[])piece.t.Clone();
            var pos = m.vertices; var nor = m.normals;
            float side = 0f;
            for (int t = 0; t < idx.Length; t += 3)
                side += Vector3.Dot(Vector3.Cross(pos[idx[t + 1]] - pos[idx[t]], pos[idx[t + 2]] - pos[idx[t]]), nor[idx[t]]);
            if (side < 0f) for (int t = 0; t < idx.Length; t += 3) (idx[t + 1], idx[t + 2]) = (idx[t + 2], idx[t + 1]);
            m.boneWeights = wts;
            m.bindposes = shirt.mesh.bindposes;
            m.SetTriangles(idx, 0);
            m.RecalculateTangents();
            var to = new GameObject(name);
            to.layer = shirt.smr.gameObject.layer;
            to.transform.SetParent(shirt.smr.transform.parent, false);
            to.transform.localPosition = shirt.smr.transform.localPosition;
            to.transform.localRotation = shirt.smr.transform.localRotation;
            to.transform.localScale = shirt.smr.transform.localScale;
            var smr = to.AddComponent<SkinnedMeshRenderer>();
            smr.shadowCastingMode = shirt.smr.shadowCastingMode;
            smr.receiveShadows = shirt.smr.receiveShadows;
            // A low-memory device moves cloth by one or two bones, and the shirt would then come up through these pieces.
            smr.quality = shirt.smr.quality = SkinQuality.Bone4;
            smr.updateWhenOffscreen = shirt.smr.updateWhenOffscreen;
            Wear(smr, shirt.smr, Save(m, go, name, folder));
            smr.sharedMaterial = mat;
        }

        /// <summary>What brings a point back to the height it was made for, where the cloth in the game is closer than that.
        /// Only outward and under 4 mm (more is the other layer of a fold); parts over 8 mm up are clear of the cloth anyway.</summary>
        static Vector3 Lift(Vector3 p, Vector3 mix, Vector3[] at, Vector3[] up, int[] tris, int t, float height)
        {
            Vector3 a = at[tris[t]], b = at[tris[t + 1]], c = at[tris[t + 2]];
            Vector3 n = (up[tris[t]] * mix.x + up[tris[t + 1]] * mix.y + up[tris[t + 2]] * mix.z).normalized;
            float now = Vector3.Dot(p - (a * mix.x + b * mix.y + c * mix.z), n);
            float lift = height - now;
            return height > 0f && height < 0.008f && lift > 0f && lift < 0.004f ? n * lift : Vector3.zero;
        }

        /// <summary>How much of a, b and c makes up the point of their triangle nearest to p.</summary>
        static Vector3 Nearest(Vector3 p, Vector3 a, Vector3 b, Vector3 c)
        {
            Vector3 ab = b - a, ac = c - a, ap = p - a;
            float d1 = Vector3.Dot(ab, ap), d2 = Vector3.Dot(ac, ap);
            if (d1 <= 0f && d2 <= 0f) return new Vector3(1f, 0f, 0f);
            Vector3 bp = p - b;
            float d3 = Vector3.Dot(ab, bp), d4 = Vector3.Dot(ac, bp);
            if (d3 >= 0f && d4 <= d3) return new Vector3(0f, 1f, 0f);
            float vc = d1 * d4 - d3 * d2;
            if (vc <= 0f && d1 >= 0f && d3 <= 0f) { float v = d1 / (d1 - d3); return new Vector3(1f - v, v, 0f); }
            Vector3 cp = p - c;
            float d5 = Vector3.Dot(ab, cp), d6 = Vector3.Dot(ac, cp);
            if (d6 >= 0f && d5 <= d6) return new Vector3(0f, 0f, 1f);
            float vb = d5 * d2 - d1 * d6;
            if (vb <= 0f && d2 >= 0f && d6 <= 0f) { float w = d2 / (d2 - d6); return new Vector3(1f - w, 0f, w); }
            float va = d3 * d6 - d5 * d4;
            if (va <= 0f && d4 - d3 >= 0f && d5 - d6 >= 0f) { float w = (d4 - d3) / (d4 - d3 + d5 - d6); return new Vector3(0f, 1f - w, w); }
            float sum = va + vb + vc;
            return sum > 0f ? new Vector3(va, vb, vc) / sum : new Vector3(1f, 0f, 0f);
        }

        static BoneWeight Blend(BoneWeight a, float ka, BoneWeight b, float kb, BoneWeight c, float kc)
        {
            var sum = new Dictionary<int, float>();
            foreach (var (w, k) in new[] { (a, ka), (b, kb), (c, kc) })
                foreach (var (bone, x) in new[] { (w.boneIndex0, w.weight0), (w.boneIndex1, w.weight1), (w.boneIndex2, w.weight2), (w.boneIndex3, w.weight3) })
                    if (x * k > 0f) sum[bone] = (sum.TryGetValue(bone, out float was) ? was : 0f) + x * k;
            var top = sum.OrderByDescending(e => e.Value).Take(4).ToArray();
            float all = top.Sum(e => e.Value);
            int B(int i) => i < top.Length ? top[i].Key : 0;
            float W(int i) => i < top.Length ? top[i].Value / all : 0f;
            return new BoneWeight { boneIndex0 = B(0), weight0 = W(0), boneIndex1 = B(1), weight1 = W(1), boneIndex2 = B(2), weight2 = W(2), boneIndex3 = B(3), weight3 = W(3) };
        }

        /// <summary>Puts the pieces on the shirts and coats they belong to, once the outfit choices are set.</summary>
        public static void WearTrim(GameObject go, RiderAppearance app)
        {
            var all = new HashSet<string>(go.GetComponentsInChildren<SkinnedMeshRenderer>(true).Select(r => r.name));
            foreach (var o in app.options)
            {
                if (o.category != "shirt" || !o.meshes.Contains("Shirt_Button")) continue;
                var (cloth, rest) = TrimShirts.Contains(o.id) ? (TrimCloth, new[] { TrimButtons }) : (CoatCloth, new[] { CoatShirt, CoatButtons });
                o.meshes = o.meshes.Concat(new[] { cloth }.Concat(rest).Where(all.Contains)).ToArray();
                if (all.Contains(cloth)) o.materialOn = o.materialOn.Concat(new[] { cloth }).ToArray();     // the rest keep their own
            }
        }

        static void Swell(Part p, GameObject go, string folder, Func<Vector3, Vector3, Vector3> move)
        {
            Move(p.at, p.up, move);
            var m = UnityEngine.Object.Instantiate(p.mesh);
            m.vertices = p.at.Select(p.Back).ToArray();
            p.smr.sharedMesh = Save(m, go, p.smr.name, folder);
        }
    }
}
