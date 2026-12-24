using System.Collections.Generic;
using System.IO;
using Creator;
using UnityEngine;

namespace Rider
{
    /// <summary>
    /// Helmets and hats (backlog B433). The riders have no headwear meshes, so the shapes come from
    /// Tools/wardrobe/make_headwear.py, which measured each rider's head and every hairstyle and wrote
    /// Resources/Headwear/headwear.bytes: the meshes in the model's Blender coordinates plus the rider's bone
    /// positions. Here the bones tie those coordinates to the imported model (scale, turn, offset), and the
    /// hat is built once per rider and kind, then hung on the head bone in its bind pose, so it follows every
    /// nod and step. The bun is the one hairstyle a hat cannot cover; under a hat it is let down into the
    /// ponytail. The hat worn is the look key "hat" (Wardrobe), or the show outfit's hat during a show.
    /// </summary>
    public class Headwear : MonoBehaviour
    {
        class Shape { public Vector3[] v, n; public int[][] subs; public Hug hug; }

        /// <summary>The inside of a hat, in Blender coordinates (make_headwear.py's Hug): level superellipse
        /// rings (z, rx, ry) around (0, cy), closed at the last, and the rim height in N directions. Hair above
        /// the rim that is outside is pulled toward (0, cy, zc) until it is inside; just below, part way.</summary>
        class Hug
        {
            public float E, cy, zc, rx0, ry0, limit, fade;
            public Vector3[] rings;
            public float[] rim;

            public float RimAt(float x, float y)
            {
                float th = Mathf.Atan2((y - cy) / ry0, x / rx0);
                if (th < 0f) th += 2f * Mathf.PI;
                float f = th / (2f * Mathf.PI) * rim.Length;
                int j = (int)f % rim.Length;
                float u = f - Mathf.Floor(f);
                return rim[j] * (1f - u) + rim[(j + 1) % rim.Length] * u;
            }

            float Norm(Vector3 p)
            {
                if (p.z > rings[rings.Length - 1].x) return 9f;
                float rx = rings[0].y, ry = rings[0].z;
                if (p.z > rings[0].x)
                    for (int k = 1; k < rings.Length; k++)
                        if (p.z <= rings[k].x)
                        {
                            float u = (p.z - rings[k - 1].x) / Mathf.Max(1e-9f, rings[k].x - rings[k - 1].x);
                            rx = Mathf.Lerp(rings[k - 1].y, rings[k].y, u);
                            ry = Mathf.Lerp(rings[k - 1].z, rings[k].z, u);
                            break;
                        }
                if (rx < 1e-4f || ry < 1e-4f) return 9f;
                return Mathf.Pow(Mathf.Pow(Mathf.Abs(p.x) / rx, E) + Mathf.Pow(Mathf.Abs(p.y - cy) / ry, E), 1f / E);
            }

            public Vector3 Squash(Vector3 p)
            {
                float rim0 = RimAt(p.x, p.y);
                if (p.z < rim0 - fade || Norm(p) <= limit) return p;
                float w = Mathf.Clamp01((p.z - (rim0 - fade)) / fade);
                w = w * w * (3f - 2f * w);
                var c = new Vector3(0f, cy, zc);
                float lo = 0f, hi = 1f;
                for (int i = 0; i < 14; i++)
                {
                    float m = (lo + hi) * 0.5f;
                    if (Norm(c + (p - c) * m) <= limit) lo = m; else hi = m;
                }
                return Vector3.Lerp(p, c + (p - c) * lo, w);
            }
        }

        /// <summary>Ties the file's coordinates to the body mesh's bind space (and back).</summary>
        struct Fit
        {
            public Vector3 fileH, gameH; public Quaternion R; public float scale; public Matrix4x4 toBone;
            public Vector3 ToGame(Vector3 b) => gameH + R * ((C(b) - fileH) * scale);
            public Vector3 ToFile(Vector3 g) { var u = fileH + Quaternion.Inverse(R) * (g - gameH) / scale; return new Vector3(-u.x, -u.z, u.y); }
        }
        class RiderData { public Dictionary<string, Vector3> bones = new Dictionary<string, Vector3>(); public Dictionary<string, Shape> kinds = new Dictionary<string, Shape>(); }

        static Dictionary<string, RiderData> data;
        static readonly Dictionary<string, Mesh> built = new Dictionary<string, Mesh>();     // per figure instance and kind
        const string HatName = "Headwear";

        static bool Load()
        {
            if (data != null) return data.Count > 0;
            data = new Dictionary<string, RiderData>();
            var asset = Resources.Load<TextAsset>("Headwear/headwear");
            if (asset == null) { Debug.LogWarning("[Headwear] headwear.bytes missing"); return false; }
            try
            {
                using (var r = new BinaryReader(new MemoryStream(asset.bytes)))
                {
                    if (new string(r.ReadChars(4)) != "HDW2") throw new IOException("bad header");
                    int riders = r.ReadInt32();
                    for (int i = 0; i < riders; i++)
                    {
                        var d = new RiderData();
                        string tag = Str(r);
                        int nb = r.ReadInt32();
                        for (int b = 0; b < nb; b++) { string name = Str(r); d.bones[name] = V(r); }
                        int kinds = r.ReadInt32();
                        for (int k = 0; k < kinds; k++)
                        {
                            string kind = Str(r);
                            int nv = r.ReadInt32();
                            var s = new Shape { v = new Vector3[nv], n = new Vector3[nv] };
                            for (int j = 0; j < nv; j++) s.v[j] = V(r);
                            for (int j = 0; j < nv; j++) s.n[j] = V(r);
                            int ns = r.ReadInt32();
                            s.subs = new int[ns][];
                            for (int j = 0; j < ns; j++)
                            {
                                int c = r.ReadInt32();
                                s.subs[j] = new int[c];
                                for (int q = 0; q < c; q++) s.subs[j][q] = r.ReadInt32();
                            }
                            var hg = new Hug { E = r.ReadSingle(), cy = r.ReadSingle(), zc = r.ReadSingle(), rx0 = r.ReadSingle(), ry0 = r.ReadSingle(), limit = r.ReadSingle(), fade = r.ReadSingle() };
                            hg.rings = new Vector3[r.ReadInt32()];
                            for (int j = 0; j < hg.rings.Length; j++) hg.rings[j] = V(r);
                            hg.rim = new float[r.ReadInt32()];
                            for (int j = 0; j < hg.rim.Length; j++) hg.rim[j] = r.ReadSingle();
                            s.hug = hg;
                            d.kinds[kind] = s;
                        }
                        data[tag] = d;
                    }
                }
            }
            catch (System.Exception e) { Debug.LogWarning("[Headwear] could not read headwear.bytes: " + e.Message); data.Clear(); }
            return data.Count > 0;
        }

        static string Str(BinaryReader r) => new string(r.ReadChars(r.ReadByte()));
        static Vector3 V(BinaryReader r) => new Vector3(r.ReadSingle(), r.ReadSingle(), r.ReadSingle());
        // Blender (right-handed, Z up, the riders face -Y) to Unity (left-handed, Y up, facing +Z).
        static Vector3 C(Vector3 b) => new Vector3(-b.x, b.z, -b.y);

        internal static bool IsBoy(GameObject rider)
        {
            foreach (var t in rider.GetComponentsInChildren<Transform>(true))
                if (t.name == "Hair_prettyShort" || t.name == "Hair_shortPonytail") return true;
            return false;
        }

        /// <summary>Puts a hat of this kind ("helmet", "western") and color on the rider, or takes it off (kind
        /// null or empty). Works in the editor too (the clothes stills).</summary>
        public static void Put(GameObject rider, string kind, Color shell, Color trim, float smooth)
        {
            if (rider == null) return;
            var app = rider.GetComponent<People.RiderAppearance>();
            if (!FindHead(rider, out var skin, out int headIndex)) return;
            Transform head = skin.bones[headIndex];
            var old = head.Find(HatName);
            bool want = !string.IsNullOrEmpty(kind) && Load();
            if (!want)
            {
                if (old != null) old.gameObject.SetActive(false);
                LetDownBun(rider, app, false);
                PressHair(rider, null);
                return;
            }
            string tag = IsBoy(rider) ? "M" : "F";
            if (!data.TryGetValue(tag, out var d) || !d.kinds.ContainsKey(kind)) return;
            string key = rider.GetInstanceID() + "|" + kind;
            if (!built.TryGetValue(key, out var mesh) || mesh == null)
            {
                mesh = Build(d, d.kinds[kind], skin, headIndex);
                if (mesh == null) return;
                mesh.name = "Headwear_" + tag + "_" + kind;
                built[key] = mesh;
            }
            GameObject go = old != null ? old.gameObject : null;
            if (go == null)
            {
                go = new GameObject(HatName);
                go.transform.SetParent(head, false);
                go.AddComponent<MeshFilter>();
                go.AddComponent<MeshRenderer>();
            }
            go.SetActive(true);
            go.transform.localPosition = Vector3.zero;
            go.transform.localRotation = Quaternion.identity;
            go.transform.localScale = Vector3.one;
            go.layer = skin.gameObject.layer;
            go.GetComponent<MeshFilter>().sharedMesh = mesh;
            var mr = go.GetComponent<MeshRenderer>();
            var mats = mr.sharedMaterials;
            int subs = Mathf.Max(2, mesh.subMeshCount);
            bool remake = mats.Length != subs;
            foreach (var mm in mats) if (mm == null) remake = true;
            if (remake)
            {
                mats = new Material[subs];
                for (int i = 0; i < subs; i++) mats[i] = NewMat(skin.sharedMaterial);
            }
            Tint(mats[0], shell, smooth);
            Tint(mats[1], trim, Mathf.Min(0.3f, smooth + 0.1f));
            Surface(mats[0], kind == "helmet" ? "velvet" : "felt");
            Surface(mats[1], kind == "helmet" ? null : "felt");
            if (mats.Length > 2)
            {
                // buckles: brushed silver
                Tint(mats[2], new Color(0.78f, 0.77f, 0.74f), 0.6f);
                if (mats[2].HasProperty("_Metallic")) mats[2].SetFloat("_Metallic", 0.85f);
                if (mats[2].HasProperty("_EnvironmentReflections")) mats[2].SetFloat("_EnvironmentReflections", 1f);
                mats[2].DisableKeyword("_ENVIRONMENTREFLECTIONS_OFF");
                Surface(mats[2], null);
            }
            mr.sharedMaterials = mats;
            mr.shadowCastingMode = skin.shadowCastingMode;
            LetDownBun(rider, app, true);
            PressHair(rider, kind);
        }

        static Material NewMat(Material template)
        {
            // A fresh Lit material when the shader is in the build, so nothing of the skin carries over; the skin's
            // gloss and occlusion maps made the helmet shell look blotchy and shiny (B433, run 51235049448).
            var lit = Shader.Find("Universal Render Pipeline/Lit");
            var m = lit != null ? new Material(lit) : template != null ? new Material(template) : new Material(Shader.Find("Standard"));
            m.name = "Headwear";
            foreach (var t in new[] { "_BaseMap", "_MainTex", "_BumpMap", "_MetallicGlossMap", "_SpecGlossMap", "_OcclusionMap",
                                      "_ParallaxMap", "_EmissionMap", "_DetailMask", "_DetailAlbedoMap", "_DetailNormalMap" })
                if (m.HasProperty(t)) m.SetTexture(t, null);
            foreach (var k in new[] { "_NORMALMAP", "_METALLICSPECGLOSSMAP", "_SPECGLOSSMAP", "_OCCLUSIONMAP", "_PARALLAXMAP",
                                      "_EMISSION", "_DETAIL_MULX2", "_DETAIL_SCALED", "_SMOOTHNESS_TEXTURE_ALBEDO_CHANNEL_A" })
                m.DisableKeyword(k);
            if (m.HasProperty("_SmoothnessTextureChannel")) m.SetFloat("_SmoothnessTextureChannel", 0f);
            if (m.HasProperty("_Metallic")) m.SetFloat("_Metallic", 0f);
            if (m.HasProperty("_SpecularHighlights")) m.SetFloat("_SpecularHighlights", 1f);
            if (m.HasProperty("_EnvironmentReflections")) m.SetFloat("_EnvironmentReflections", 0f);
            m.EnableKeyword("_ENVIRONMENTREFLECTIONS_OFF");
            return m;
        }

        /// <summary>Felt or velvet on a hat material (null: plain, for the helmet's harness and peak).</summary>
        static void Surface(Material m, string name)
        {
            Texture2D col = null, nor = null;
            if (name != null)
            {
                col = Resources.Load<Texture2D>("Headwear/" + name + "_col");
                nor = Resources.Load<Texture2D>("Headwear/" + name + "_n");
            }
            if (m.HasProperty("_BaseMap")) m.SetTexture("_BaseMap", col);
            if (m.HasProperty("_MainTex")) m.SetTexture("_MainTex", col);
            if (m.HasProperty("_BumpMap"))
            {
                m.SetTexture("_BumpMap", nor);
                if (m.HasProperty("_BumpScale")) m.SetFloat("_BumpScale", 1f);
                if (nor != null) m.EnableKeyword("_NORMALMAP"); else m.DisableKeyword("_NORMALMAP");
            }
        }

        static void Tint(Material m, Color c, float smooth)
        {
            if (m.HasProperty("_BaseColor")) m.SetColor("_BaseColor", c);
            if (m.HasProperty("_Color")) m.SetColor("_Color", c);
            if (m.HasProperty("_Smoothness")) m.SetFloat("_Smoothness", smooth);
            if (m.HasProperty("_Glossiness")) m.SetFloat("_Glossiness", smooth);
        }

        static bool MakeFit(RiderData d, SkinnedMeshRenderer skin, int headIndex, out Fit fit)
        {
            // Tie the file's coordinates to the imported mesh with three bones that both know: the head, the
            // bone farthest from it, and the one farthest off that line. Scale from their spread, turn from the
            // frames they make, offset from the head.
            fit = default;
            var mesh = skin.sharedMesh;
            var bp = mesh.bindposes;
            var bones = skin.bones;
            var file = new List<Vector3>();
            var game = new List<Vector3>();
            int h = -1;
            for (int i = 0; i < bones.Length && i < bp.Length; i++)
            {
                if (bones[i] == null || !d.bones.TryGetValue(bones[i].name, out var b)) continue;
                if (i == headIndex) h = file.Count;
                file.Add(C(b));
                game.Add(bp[i].inverse.MultiplyPoint3x4(Vector3.zero));
            }
            if (h < 0 || file.Count < 3) { Debug.LogWarning("[Headwear] bones not found"); return false; }
            int far = h; float best = 0f;
            for (int i = 0; i < file.Count; i++) { float dd = (file[i] - file[h]).sqrMagnitude; if (dd > best) { best = dd; far = i; } }
            Vector3 axis = (file[far] - file[h]).normalized;
            int side = h; best = 0f;
            for (int i = 0; i < file.Count; i++)
            {
                Vector3 off = file[i] - file[h];
                float dd = (off - axis * Vector3.Dot(off, axis)).sqrMagnitude;
                if (dd > best) { best = dd; side = i; }
            }
            float scale = (game[far] - game[h]).magnitude / Mathf.Max(1e-6f, (file[far] - file[h]).magnitude);
            Quaternion turn = Quaternion.LookRotation(file[far] - file[h], file[side] - file[h]);
            Quaternion turnGame = Quaternion.LookRotation(game[far] - game[h], game[side] - game[h]);
            Quaternion R = turnGame * Quaternion.Inverse(turn);
            fit = new Fit { fileH = file[h], gameH = game[h], R = R, scale = scale, toBone = bp[headIndex] };
            return true;
        }

        /// <summary>The hat mesh in the head bone's bind space.</summary>
        static Mesh Build(RiderData d, Shape s, SkinnedMeshRenderer skin, int headIndex)
        {
            if (!MakeFit(d, skin, headIndex, out var fit)) return null;
            var v = new Vector3[s.v.Length];
            var n = new Vector3[s.n.Length];
            for (int i = 0; i < v.Length; i++)
            {
                v[i] = fit.toBone.MultiplyPoint3x4(fit.ToGame(s.v[i]));
                n[i] = fit.toBone.MultiplyVector(fit.R * C(s.n[i])).normalized;
            }
            var m = new Mesh { vertices = v, normals = n, uv = TextureCoords(s), subMeshCount = s.subs.Length };
            for (int j = 0; j < s.subs.Length; j++) m.SetTriangles(s.subs[j], j);
            m.RecalculateBounds();
            m.RecalculateTangents();
            return m;
        }

        /// <summary>Texture coordinates in meters, so the felt or velvet keeps one grain size: wrapped around the
        /// head on the crown and sides, laid flat on the brim and the top.</summary>
        static Vector2[] TextureCoords(Shape s)
        {
            const float tile = 1f / 0.09f;                      // one texture repeat per 9 cm
            var uv = new Vector2[s.v.Length];
            float cy = s.hug != null ? s.hug.cy : 0f;
            for (int i = 0; i < uv.Length; i++)
            {
                Vector3 p = s.v[i], q = s.n[i];
                if (Mathf.Abs(q.z) > 0.7f) uv[i] = new Vector2(p.x, p.y - cy) * tile;
                else
                {
                    float r = new Vector2(p.x, p.y - cy).magnitude;
                    uv[i] = new Vector2(Mathf.Atan2(p.y - cy, p.x) * Mathf.Max(0.05f, r), p.z) * tile;
                }
            }
            return uv;
        }

        // ------------------------------------------------------------------ hair under the hat

        static readonly Dictionary<int, Mesh> hairOriginal = new Dictionary<int, Mesh>();   // per hair renderer
        static readonly Dictionary<string, Mesh> hairSquashed = new Dictionary<string, Mesh>();
        /// <summary>Where the device build keeps the flattened hair (made by Rider.EditorTools.HeadwearBake,
        /// because the rider meshes are not readable on a device).</summary>
        public const string HairResources = "HeadwearHair";

        public static string HairKey(string meshName, string tag, string kind) => meshName + "_" + tag + "_" + kind;

        /// <summary>The hair renderers of a rider (every style, shown or not).</summary>
        public static List<SkinnedMeshRenderer> HairOf(GameObject rider)
        {
            var list = new List<SkinnedMeshRenderer>();
            foreach (var smr in rider.GetComponentsInChildren<SkinnedMeshRenderer>(true))
                if (smr.name.StartsWith("Hair_")) list.Add(smr);
            return list;
        }

        /// <summary>A copy of the hair mesh pressed down under this kind of hat, or null if the mesh can't be read
        /// here. Used at run time where meshes are readable (the editor), and by the build to bake them.</summary>
        public static Mesh SquashedHair(GameObject rider, SkinnedMeshRenderer hair, Mesh source, string kind)
        {
            if (rider == null || hair == null || source == null || !Load()) return null;
            if (!source.isReadable && !Application.isEditor) return null;
            if (!FindHead(rider, out var skin, out int headIndex)) return null;
            string tag = IsBoy(rider) ? "M" : "F";
            if (!data.TryGetValue(tag, out var d) || !d.kinds.TryGetValue(kind, out var shape) || shape.hug == null) return null;
            if (!MakeFit(d, skin, headIndex, out var fit)) return null;
            // hair mesh space -> head bone -> body mesh space, and back
            Matrix4x4 hairToBody = Matrix4x4.identity;
            var hb = hair.bones;
            var hbp = source.bindposes;
            for (int i = 0; i < hb.Length && i < hbp.Length; i++)
                if (hb[i] != null && hb[i].name == "head") { hairToBody = fit.toBone.inverse * hbp[i]; break; }
            var bodyToHair = hairToBody.inverse;
            var v = source.vertices;
            if (v == null || v.Length == 0) return null;
            int moved = 0, dropped = 0, kept = 0;
            Vector3 lo = Vector3.one * 9f, hi = -Vector3.one * 9f;
            var drop = new bool[v.Length];
            for (int i = 0; i < v.Length; i++)
            {
                Vector3 f = fit.ToFile(hairToBody.MultiplyPoint3x4(v[i]));
                // The hairline just under the rim at the face and temples is left as torn tufts once the hair above
                // it is under the hat (dark shards in the stills): leave it out, as hair pulled back under a hat.
                // The back, where the ponytail hangs, keeps its hair; the boy's short hair keeps its sideburns.
                float rimz = shape.hug.RimAt(f.x, f.y);
                // Only over the forehead (within about 40 degrees of straight ahead): at the temples and over the
                // ears the hair stays where it is, or the scalp shows bare between the brim and the ear (B790).
                float fx = f.x / shape.hug.rx0, fy = (f.y - shape.hug.cy) / shape.hug.ry0;
                bool forehead = fy < -0.05f && Mathf.Abs(fx) < 0.84f * -fy;
                drop[i] = tag == "F" && forehead && f.z < rimz && f.z > rimz - 0.045f;
                if (drop[i]) dropped++;
                if (!forehead && f.z < rimz) { kept++; continue; }
                lo = Vector3.Min(lo, f); hi = Vector3.Max(hi, f);
                Vector3 q = shape.hug.Squash(f);
                if ((q - f).sqrMagnitude < 1e-10f) continue;
                v[i] = bodyToHair.MultiplyPoint3x4(fit.ToGame(q));
                moved++;
            }
            Debug.Log($"[Headwear] hair {source.name} {tag} {kind}: {v.Length} verts, pressed {moved}, left out {dropped}, kept below the rim {kept}, pressed span {lo:F3}..{hi:F3}, cy {shape.hug.cy:F3}");
            var m = Object.Instantiate(source);
            m.name = HairKey(source.name, tag, kind);
            m.vertices = v;
            for (int sm = 0; sm < m.subMeshCount; sm++)
            {
                if (m.GetTopology(sm) != MeshTopology.Triangles) continue;
                var t = m.GetTriangles(sm);
                var keep = new List<int>(t.Length);
                for (int k = 0; k + 2 < t.Length; k += 3)
                    if (!drop[t[k]] && !drop[t[k + 1]] && !drop[t[k + 2]]) { keep.Add(t[k]); keep.Add(t[k + 1]); keep.Add(t[k + 2]); }
                if (keep.Count != t.Length) m.SetTriangles(keep, sm, false);
            }
            m.RecalculateBounds();
            return m;
        }

        static void PressHair(GameObject rider, string kind)
        {
            string tag = IsBoy(rider) ? "M" : "F";
            foreach (var smr in HairOf(rider))
            {
                int id = smr.GetInstanceID();
                if (!hairOriginal.TryGetValue(id, out var orig) || orig == null) { orig = smr.sharedMesh; hairOriginal[id] = orig; }
                if (orig == null) continue;
                if (string.IsNullOrEmpty(kind)) { if (smr.sharedMesh != orig) { smr.sharedMesh = orig; Refresh(smr); } continue; }
                string key = HairKey(orig.name, tag, kind);
                if (!hairSquashed.TryGetValue(key, out var m) || m == null)
                {
                    m = Resources.Load<Mesh>(HairResources + "/" + key);
                    if (m == null) m = SquashedHair(rider, smr, orig, kind);
                    if (m == null) m = orig;                 // nothing baked: the hair stays as it is
                    hairSquashed[key] = m;
                }
                if (smr.sharedMesh != m) { smr.sharedMesh = m; Refresh(smr); }
            }
        }

        /// <summary>Outside play mode (the CI stills) a shown skinned renderer keeps drawing its old skinned mesh
        /// after a mesh swap; switching it off and on makes it skin the new one. In the game it skins every frame.</summary>
        internal static void Refresh(SkinnedMeshRenderer smr)
        {
            if (Application.isPlaying || !smr.gameObject.activeSelf) return;
            smr.gameObject.SetActive(false);
            smr.gameObject.SetActive(true);
        }

        static bool FindHead(GameObject rider, out SkinnedMeshRenderer skin, out int headIndex)
        {
            skin = null; headIndex = -1;
            foreach (var smr in rider.GetComponentsInChildren<SkinnedMeshRenderer>(true))
            {
                if (smr.name.StartsWith("Hair_")) continue;
                var bones = smr.bones;
                for (int i = 0; i < bones.Length; i++)
                    if (bones[i] != null && bones[i].name == "head" && smr.sharedMesh != null && i < smr.sharedMesh.bindposes.Length)
                    { skin = smr; headIndex = i; return true; }
            }
            return false;
        }

        /// <summary>The bun sits too high for a hat; while one is on, the ponytail shows in its place.</summary>
        static void LetDownBun(GameObject rider, People.RiderAppearance app, bool hat)
        {
            if (app == null || app.hair != "bun") return;
            foreach (var t in rider.GetComponentsInChildren<Transform>(true))
            {
                if (t.name == "Hair_bun") t.gameObject.SetActive(!hat);
                else if (t.name == "Hair_ponytail")
                {
                    t.gameObject.SetActive(hat);
                    var bun = FindChild(rider.transform, "Hair_bun");
                    var r = t.GetComponent<Renderer>();
                    if (hat && bun != null && r != null)
                    {
                        // same hair color as the bun
                        var br = bun.GetComponent<Renderer>();
                        if (br != null) { var b = new MaterialPropertyBlock(); br.GetPropertyBlock(b); r.SetPropertyBlock(b); r.sharedMaterial = br.sharedMaterial; }
                    }
                }
            }
        }

        static Transform FindChild(Transform root, string name)
        {
            foreach (var t in root.GetComponentsInChildren<Transform>(true)) if (t.name == name) return t;
            return null;
        }

        // ------------------------------------------------------------------ on the player

        string shownKey = "";
        GameObject shownOn;
        float nextCheck;

        void LateUpdate()
        {
            // A few times a second: the hat to show (the look's, or the show outfit's during a show) on the
            // figure in use. ApplyRider resets the hair, so the bun swap is checked here too.
            if (Time.unscaledTime < nextCheck) return;
            nextCheck = Time.unscaledTime + 0.25f;
            var look = PlayerLook.Instance;
            var fig = look != null ? look.Figure : null;
            if (fig == null) return;
            TallBoots.Fit(fig);
            string id = Wardrobe.HatNow();
            var it = Wardrobe.Find(id);
            string kind = it != null && it.cat == "hat" ? it.icon : "";
            var app = fig.GetComponent<People.RiderAppearance>();
            string key = id + "|" + (app != null ? app.hair : "");
            bool bunShowing = app != null && app.hair == "bun" && !string.IsNullOrEmpty(kind) && IsActive(fig.transform, "Hair_bun");
            if (key == shownKey && fig == shownOn && !bunShowing) return;
            if (shownOn != null && shownOn != fig) Put(shownOn, null, Color.white, Color.white, 0f);
            Put(fig, kind, it != null ? it.color : Color.white, Wardrobe.Trim(it), it != null && it.icon == "helmet" ? 0.16f : 0.08f);
            shownKey = key;
            shownOn = fig;
        }

        static bool IsActive(Transform root, string name)
        {
            var t = FindChild(root, name);
            return t != null && t.gameObject.activeSelf;
        }
    }
}
