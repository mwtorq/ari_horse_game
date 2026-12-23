using System.Collections.Generic;
using UnityEngine;

namespace Rider
{
    /// <summary>
    /// Tall boots over breeches (B434). The riders' boot shaft (Shoes_WesternShaft) used to be hidden whenever
    /// breeches were worn, because the breeches' lower legs poked through it, so English riders showed only
    /// a boot foot under their breeches. This pulls the breeches in below the top of the shaft, inside it, and
    /// shows the shaft over them: breeches tucked into tall boots. The tucked meshes are made in the editor
    /// (live there, and baked by Rider.EditorTools.HeadwearBake for the device, where the meshes can't be read).
    /// </summary>
    public static class TallBoots
    {
        public const string Resources = "TallBootsTuck";
        public const string Pants = "Pants_Jods", Shaft = "Shoes_WesternShaft";
        static readonly Dictionary<int, Mesh> original = new Dictionary<int, Mesh>();
        static readonly Dictionary<string, Mesh> tucked = new Dictionary<string, Mesh>();

        public static string Key(string mesh, string tag) => mesh + "_" + tag + "_tucked";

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
            int id = pants.GetInstanceID();
            if (!original.TryGetValue(id, out var orig) || orig == null) { orig = pants.sharedMesh; original[id] = orig; }
            bool want = pants.gameObject.activeSelf && Wears(app, Shaft);
            if (!want)
            {
                if (pants.sharedMesh != orig) { pants.sharedMesh = orig; Headwear.Refresh(pants); }
                return;
            }
            if (!shaft.gameObject.activeSelf)
            {
                shaft.gameObject.SetActive(true);
                // RiderAppearance gives only worn meshes their material: give the shaft the boots' own
                var mat = ShoeMaterial(app);
                if (mat != null) shaft.sharedMaterial = mat;
            }
            string tag = Headwear.IsBoy(rider) ? "M" : "F";
            string key = Key(orig.name, tag);
            if (!tucked.TryGetValue(key, out var m) || m == null)
            {
                m = UnityEngine.Resources.Load<Mesh>(Resources + "/" + key);
                if (m == null) m = Tuck(pants, orig, shaft, key);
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
        /// wall (1 cm in), easing in over the top 1.5 cm. Needs readable meshes (the editor).</summary>
        public static Mesh Tuck(SkinnedMeshRenderer pants, Mesh source, SkinnedMeshRenderer shaft, string name)
        {
            if (source == null || shaft == null || shaft.sharedMesh == null) return null;
            if ((!source.isReadable || !shaft.sharedMesh.isReadable) && !Application.isEditor) return null;
            var sm = shaft.sharedMesh;
            // Work in the rider's own space (y up, x across the legs, z front to back): the meshes' points are the
            // standing figure as built, placed by their objects' transforms.
            var root = pants.transform.root;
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
            const float Fade = 0.015f, Gap = 0.01f;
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

        static int Turn(Vector2 d, int turns)
        {
            float th = Mathf.Atan2(d.y, d.x) / (2f * Mathf.PI);
            if (th < 0f) th += 1f;
            return Mathf.Clamp((int)(th * turns), 0, turns - 1);
        }
    }
}
