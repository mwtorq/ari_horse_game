using System.Collections.Generic;
using UnityEngine;

namespace Rider
{
    /// <summary>
    /// Tall boots over breeches (B434). The riders' boot shaft (Shoes_WesternShaft) used to be hidden whenever
    /// breeches were worn, because the breeches' lower legs poked through it, so English riders showed only
    /// a boot foot under their breeches. This pulls the breeches in below the top of the shaft, inside it, and
    /// shows the shaft over them: breeches tucked into tall boots. Show tall boots (shoes marked for shows) also
    /// swap the Western shaft, with its folded cuff, for a plain English shaft that hugs the calf up to just under
    /// the knee (Tools/wardrobe/make_tallboots.py, Resources/Headwear/tallboots.bytes). The meshes are made in the
    /// editor (live there, and baked by Rider.EditorTools.HeadwearBake for the device, where meshes can't be read).
    /// </summary>
    public static class TallBoots
    {
        public const string Resources = "TallBootsTuck";
        public const string Pants = "Pants_Jods", Shaft = "Shoes_WesternShaft";
        static readonly Dictionary<int, Mesh> original = new Dictionary<int, Mesh>();
        static readonly Dictionary<int, Mesh> originalShaft = new Dictionary<int, Mesh>();
        static readonly Dictionary<string, Mesh> tucked = new Dictionary<string, Mesh>();

        public static string Key(string mesh, string tag, bool english = false) => mesh + "_" + tag + (english ? "_english" : "_tucked");
        public static string ShaftKey(string tag) => "Shoes_EnglishShaft_" + tag;

        /// <summary>After RiderAppearance.Apply: tuck the breeches into the boots when both are worn, else put
        /// the breeches back. Cheap when nothing changes.</summary>
        public static void Fit(GameObject rider)
        {
            var app = rider != null ? rider.GetComponent<People.RiderAppearance>() : null;
            if (app == null) return;
            SkinnedMeshRenderer pants = null, shaft = null;
            foreach (var r in rider.GetComponentsInChildren<SkinnedMeshRenderer>(true))
            {
                if (r.name == Pants) pants = r;
                else if (r.name == Shaft) shaft = r;
            }
            if (pants == null || shaft == null) return;
            string tag = Headwear.IsBoy(rider) ? "M" : "F";
            int sid = shaft.GetInstanceID();
            if (!originalShaft.TryGetValue(sid, out var origShaft) || origShaft == null) { origShaft = shaft.sharedMesh; originalShaft[sid] = origShaft; }
            int id = pants.GetInstanceID();
            if (!original.TryGetValue(id, out var orig) || orig == null) { orig = pants.sharedMesh; original[id] = orig; }
            bool boots = Wears(app, Shaft);
            var item = Wardrobe.Find(app.shoes);
            bool english = boots && item != null && item.show;
            bool tuck = boots && pants.gameObject.activeSelf;
            if (tuck && !shaft.gameObject.activeSelf)
            {
                shaft.gameObject.SetActive(true);
                // RiderAppearance gives only worn meshes their material: give the shaft the boots' own
                var mat = ShoeMaterial(app);
                if (mat != null) shaft.sharedMaterial = mat;
            }
            // the shaft: English for show tall boots, else the Western one
            Mesh wantShaft = origShaft;
            if (english)
            {
                string sk = ShaftKey(tag);
                if (!tucked.TryGetValue(sk, out var em) || em == null)
                {
                    em = UnityEngine.Resources.Load<Mesh>(Resources + "/" + sk);
                    if (em == null) em = EnglishShaft(shaft, origShaft, tag, sk);
                    if (em != null) tucked[sk] = em;
                }
                if (em != null) wantShaft = em; else english = false;
            }
            if (shaft.sharedMesh != wantShaft) { shaft.sharedMesh = wantShaft; Headwear.Refresh(shaft); }
            if (!tuck)
            {
                if (pants.sharedMesh != orig) { pants.sharedMesh = orig; Headwear.Refresh(pants); }
                return;
            }
            string key = Key(orig.name, tag, english);
            if (!tucked.TryGetValue(key, out var m) || m == null)
            {
                m = UnityEngine.Resources.Load<Mesh>(Resources + "/" + key);
                if (m == null) m = Tuck(pants, orig, shaft, wantShaft, key, english ? 0.008f : 0.01f);
                if (m == null) return;
                tucked[key] = m;
            }
            if (pants.sharedMesh != m) { pants.sharedMesh = m; Headwear.Refresh(pants); }
        }

        static Material ShoeMaterial(People.RiderAppearance app)
        {
            foreach (var o in app.options)
                if (o.category == "shoes" && o.id == app.shoes)
                    foreach (var m in app.materials) if (m.id == o.material) return m.material;
            return null;
        }

        static bool Wears(People.RiderAppearance app, string mesh)
        {
            foreach (var o in app.options)
                if (o.category == "shoes" && o.id == app.shoes) return System.Array.IndexOf(o.meshes, mesh) >= 0;
            return false;
        }

        /// <summary>The breeches with every point below the top of the boot shaft pulled inside the shaft's inner
        /// wall (gap in), easing in over the top 1.5 cm. Needs readable meshes (the editor).</summary>
        public static Mesh Tuck(SkinnedMeshRenderer pants, Mesh source, SkinnedMeshRenderer shaft, Mesh shaftMesh, string name, float gap)
        {
            if (source == null || shaft == null || shaftMesh == null) return null;
            if ((!source.isReadable || !shaftMesh.isReadable) && !Application.isEditor) return null;
            var sm = shaftMesh;
            // Work in the rider's own space (y up, x across the legs, z front to back): the meshes' points are the
            // standing figure as built, placed by their objects' transforms.
            var root = Figure(pants.transform);
            Matrix4x4 toRoot = root.worldToLocalMatrix * pants.transform.localToWorldMatrix;
            Matrix4x4 shaftToRoot = root.worldToLocalMatrix * shaft.transform.localToWorldMatrix;
            var sv = sm.vertices;
            if (sv == null || sv.Length == 0) return null;
            for (int i = 0; i < sv.Length; i++) sv[i] = shaftToRoot.MultiplyPoint3x4(sv[i]);
            Vector3 lo = sv[0], hi = sv[0];
            foreach (var p in sv) { lo = Vector3.Min(lo, p); hi = Vector3.Max(hi, p); }
            Vector3 mid = (lo + hi) * 0.5f;
            const int up = 1, side = 0, depth = 2;
            float bottom = lo[up], top = hi[up];
            const int Slices = 24, Turns = 16;
            float step = (top - bottom) / Slices;
            if (step < 1e-4f) return null;
            // per leg and height: the middle of the shaft and its inner radius in each direction
            var cs = new Vector2[2, Slices]; var cn = new int[2, Slices];
            foreach (var p in sv)
            {
                int l = p[side] < mid[side] ? 0 : 1, s = Mathf.Clamp((int)((p[up] - bottom) / step), 0, Slices - 1);
                cs[l, s] += new Vector2(p[side], p[depth]); cn[l, s]++;
            }
            var radius = new float[2, Slices, Turns];
            for (int l = 0; l < 2; l++)
                for (int s = 0; s < Slices; s++)
                {
                    if (cn[l, s] > 0) cs[l, s] /= cn[l, s];
                    else if (s > 0) cs[l, s] = cs[l, s - 1];
                    for (int t = 0; t < Turns; t++) radius[l, s, t] = 9f;
                }
            foreach (var p in sv)
            {
                int l = p[side] < mid[side] ? 0 : 1, s = Mathf.Clamp((int)((p[up] - bottom) / step), 0, Slices - 1);
                var d = new Vector2(p[side], p[depth]) - cs[l, s];
                int t = Turn(d, Turns);
                radius[l, s, t] = Mathf.Min(radius[l, s, t], d.magnitude);
            }
            var has = new bool[2, Slices];
            for (int l = 0; l < 2; l++)       // fill directions no shaft point fell in
                for (int s = 0; s < Slices; s++)
                {
                    float m = 9f;
                    for (int t = 0; t < Turns; t++) m = Mathf.Min(m, radius[l, s, t]);
                    if (m > 1f) continue;
                    has[l, s] = true;
                    for (int t = 0; t < Turns; t++) if (radius[l, s, t] > 1f) radius[l, s, t] = m;
                }
            for (int l = 0; l < 2; l++)       // and heights between the shaft's rings: from the nearest ring
                for (int s = 0; s < Slices; s++)
                {
                    if (has[l, s]) continue;
                    int near = -1;
                    for (int s2 = 0; s2 < Slices; s2++)
                        if (has[l, s2] && (near < 0 || Mathf.Abs(s2 - s) < Mathf.Abs(near - s))) near = s2;
                    if (near < 0) continue;
                    cs[l, s] = cs[l, near];
                    for (int t = 0; t < Turns; t++) radius[l, s, t] = radius[l, near, t];
                }
            var toPants = toRoot.inverse;
            var v = source.vertices;
            const float Fade = 0.015f; float Gap = gap;
            int moved = 0;
            for (int i = 0; i < v.Length; i++)
            {
                Vector3 p = toRoot.MultiplyPoint3x4(v[i]);
                if (p[up] > top) continue;
                int l = p[side] < mid[side] ? 0 : 1, s = Mathf.Clamp((int)((p[up] - bottom) / step), 0, Slices - 1);
                var d = new Vector2(p[side], p[depth]) - cs[l, s];
                float r = d.magnitude, R = radius[l, s, Turn(d, Turns)] - Gap;
                if (R > 1f || R <= 0.005f || r <= R) continue;
                float w = Mathf.Clamp01((top - p[up]) / Fade);
                w = w * w * (3f - 2f * w);
                var q = cs[l, s] + d * Mathf.Lerp(1f, R / r, w);
                p[side] = q.x; p[depth] = q.y;
                v[i] = toPants.MultiplyPoint3x4(p);
                moved++;
            }
            Debug.Log($"[TallBoots] {name}: shaft {bottom:F3}-{top:F3} m, {moved} of {v.Length} breeches points tucked");
            if (moved > v.Length / 2) return null;      // the shaft wasn't where the legs are: leave the breeches be
            var mesh = Object.Instantiate(source);
            mesh.name = name;
            mesh.vertices = v;
            mesh.RecalculateBounds();
            return mesh;
        }

        // ------------------------------------------------------------------ the English shaft

        class Boot { public Vector3 lo, hi; public Vector2 uv0; public Vector3[] v; public int[] tris; }
        static Dictionary<string, Boot> boots;

        static bool LoadBoots()
        {
            if (boots != null) return boots.Count > 0;
            boots = new Dictionary<string, Boot>();
            var asset = UnityEngine.Resources.Load<TextAsset>("Headwear/tallboots");
            if (asset == null) return false;
            try
            {
                using (var r = new System.IO.BinaryReader(new System.IO.MemoryStream(asset.bytes)))
                {
                    if (new string(r.ReadChars(4)) != "TBT2") return false;
                    int n = r.ReadInt32();
                    for (int i = 0; i < n; i++)
                    {
                        string tag = new string(r.ReadChars(r.ReadByte()));
                        var b = new Boot { lo = V(r), hi = V(r), uv0 = new Vector2(r.ReadSingle(), r.ReadSingle()) };
                        b.v = new Vector3[r.ReadInt32()];
                        for (int j = 0; j < b.v.Length; j++) b.v[j] = V(r);
                        b.tris = new int[r.ReadInt32()];
                        for (int j = 0; j < b.tris.Length; j++) b.tris[j] = r.ReadInt32();
                        boots[tag] = b;
                    }
                }
            }
            catch (System.Exception e) { Debug.LogWarning("[TallBoots] could not read tallboots.bytes: " + e.Message); boots.Clear(); }
            return boots.Count > 0;
        }

        static Vector3 V(System.IO.BinaryReader r) => new Vector3(r.ReadSingle(), r.ReadSingle(), r.ReadSingle());
        // Blender (right-handed, Z up, the riders face -Y) to Unity (left-handed, Y up)
        static Vector3 C(Vector3 b) => new Vector3(-b.x, b.z, -b.y);

        /// <summary>The English shaft in the Western shaft's mesh space, bound like it: each point takes the bone
        /// weights and texture place of the nearest Western shaft point. Needs readable meshes (the editor).</summary>
        public static Mesh EnglishShaft(SkinnedMeshRenderer shaft, Mesh western, string tag, string name)
        {
            if (western == null || !LoadBoots() || !boots.TryGetValue(tag, out var b)) return null;
            if (!western.isReadable && !Application.isEditor) return null;
            var root = Figure(shaft.transform);
            Matrix4x4 toRoot = root.worldToLocalMatrix * shaft.transform.localToWorldMatrix, fromRoot = toRoot.inverse;
            var wv = western.vertices;
            if (wv == null || wv.Length == 0) return null;
            var wr = new Vector3[wv.Length];
            Vector3 ulo = Vector3.positiveInfinity, uhi = Vector3.negativeInfinity;
            for (int i = 0; i < wv.Length; i++) { wr[i] = toRoot.MultiplyPoint3x4(wv[i]); ulo = Vector3.Min(ulo, wr[i]); uhi = Vector3.Max(uhi, wr[i]); }
            // Blender's box of the same shaft, turned to Unity axes: gives the scale and place
            Vector3 c0 = C(b.lo), c1 = C(b.hi), clo = Vector3.Min(c0, c1), chi = Vector3.Max(c0, c1);
            Vector3 ue = uhi - ulo, ce = chi - clo;
            float s = (ue.x / Mathf.Max(1e-5f, ce.x) + ue.y / Mathf.Max(1e-5f, ce.y) + ue.z / Mathf.Max(1e-5f, ce.z)) / 3f;
            Vector3 t = (ulo + uhi) * 0.5f - s * (clo + chi) * 0.5f;
            var v = new Vector3[b.v.Length];
            for (int i = 0; i < v.Length; i++) v[i] = fromRoot.MultiplyPoint3x4(s * C(b.v[i]) + t);
            var ww = western.boneWeights;
            float cuff = ulo.y + 0.7f * (uhi.y - ulo.y);
            var bw = new BoneWeight[v.Length]; var uv = new Vector2[v.Length];
            for (int i = 0; i < v.Length; i++)
            {
                int best = 0; float bd = float.MaxValue;
                for (int j = 0; j < wv.Length; j++)
                {
                    if (wr[j].y > cuff) continue;      // the folded cuff's weights pull the boot top apart (run 51404760420)
                    float d = (wv[j] - v[i]).sqrMagnitude; if (d < bd) { bd = d; best = j; }
                }
                if (ww != null && ww.Length == wv.Length) bw[i] = ww[best];
            }
            // Texture: the Western shaft's UV islands are cut up, and nearest-point UVs fell across their edges
            // onto the texture's blank background (blotches in run 51401294253). The English shaft takes a small
            // patch of plain leather instead (make_tallboots.py picks it), laid around and up the leg.
            {
                float vlo = float.MaxValue, vhi = float.MinValue;
                foreach (var p in b.v) { vlo = Mathf.Min(vlo, p.z); vhi = Mathf.Max(vhi, p.z); }
                for (int i = 0; i < v.Length; i++)
                {
                    float h = (b.v[i].z - vlo) / Mathf.Max(1e-4f, vhi - vlo);
                    float a = Mathf.Atan2(b.v[i].y, b.v[i].x);
                    uv[i] = b.uv0 + new Vector2(0.008f * Mathf.Sin(a), 0.016f * (h - 0.5f));
                }
            }
            var tris = new int[b.tris.Length];
            // C() mirrors one axis and Unity winds front faces the other way round from Blender: the two cancel,
            // so Blender's order stays (flipping it showed the inner wall, and skin poked through it: run 51411814098)
            System.Array.Copy(b.tris, tris, tris.Length);
            var m = new Mesh { name = name };
            if (v.Length > 65000) m.indexFormat = UnityEngine.Rendering.IndexFormat.UInt32;
            m.vertices = v;
            m.uv = uv;
            m.triangles = tris;
            m.boneWeights = bw;
            m.bindposes = western.bindposes;
            m.RecalculateNormals();
            m.RecalculateTangents();
            m.RecalculateBounds();
            Debug.Log($"[TallBoots] {name}: English shaft, {v.Length} points, scale {s:F3}");
            return m;
        }

        /// <summary>The rider figure itself, whatever it sits on: its topmost parent is a turned horse or the whole herd
        /// when it is in the saddle, and boots made there came out as black slabs (B1603).</summary>
        static Transform Figure(Transform part)
        {
            var app = part.GetComponentInParent<People.RiderAppearance>(true);
            return app != null ? app.transform : part.root;
        }

        static int Turn(Vector2 d, int turns)
        {
            float th = Mathf.Atan2(d.y, d.x) / (2f * Mathf.PI);
            if (th < 0f) th += 1f;
            return Mathf.Clamp((int)(th * turns), 0, turns - 1);
        }
    }
}
