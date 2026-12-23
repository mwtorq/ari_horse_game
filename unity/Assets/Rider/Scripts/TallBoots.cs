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
            if (!shaft.gameObject.activeSelf) shaft.gameObject.SetActive(true);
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

        static bool Wears(People.RiderAppearance app, string mesh)
        {
            foreach (var o in app.options)
                if (o.category == "shoes" && o.id == app.shoes) return System.Array.IndexOf(o.meshes, mesh) >= 0;
            return false;
        }

        /// <summary>The breeches with every point below the top of the boot shaft pulled inside the shaft's inner
        /// wall (4 mm in), faded over 2.5 cm above the top. Needs readable meshes (the editor).</summary>
        public static Mesh Tuck(SkinnedMeshRenderer pants, Mesh source, SkinnedMeshRenderer shaft, string name)
        {
            if (source == null || shaft == null || shaft.sharedMesh == null) return null;
            if ((!source.isReadable || !shaft.sharedMesh.isReadable) && !Application.isEditor) return null;
            var sm = shaft.sharedMesh;
            // pants mesh space -> shaft mesh space through a bone both are bound to
            Matrix4x4 toShaft = Matrix4x4.identity;
            bool found = false;
            var pb = pants.bones; var pbp = source.bindposes; var sb = shaft.bones; var sbp = sm.bindposes;
            for (int i = 0; i < pb.Length && i < pbp.Length && !found; i++)
                for (int j = 0; j < sb.Length && j < sbp.Length; j++)
                    if (pb[i] != null && sb[j] != null && pb[i].name == sb[j].name) { toShaft = sbp[j].inverse * pbp[i]; found = true; break; }
            if (!found) return null;
            var sv = sm.vertices;
            if (sv == null || sv.Length == 0) return null;
            // the shaft's axes: up is its longest extent, sideways (the two legs apart) the longer of the others
            Vector3 lo = sv[0], hi = sv[0];
            foreach (var p in sv) { lo = Vector3.Min(lo, p); hi = Vector3.Max(hi, p); }
            Vector3 ext = hi - lo, mid = (lo + hi) * 0.5f;
            int up = ext.x >= ext.y && ext.x >= ext.z ? 0 : ext.y >= ext.z ? 1 : 2;
            int a = (up + 1) % 3, b = (up + 2) % 3;
            int side = ext[a] >= ext[b] ? a : b, depth = side == a ? b : a;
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
            for (int l = 0; l < 2; l++)       // fill directions no shaft point fell in
                for (int s = 0; s < Slices; s++)
                {
                    float m = 9f;
                    for (int t = 0; t < Turns; t++) m = Mathf.Min(m, radius[l, s, t]);
                    for (int t = 0; t < Turns; t++) if (radius[l, s, t] > 1f) radius[l, s, t] = m;
                }
            var toPants = toShaft.inverse;
            var v = source.vertices;
            const float Fade = 0.025f, Gap = 0.004f;
            int moved = 0;
            for (int i = 0; i < v.Length; i++)
            {
                Vector3 p = toShaft.MultiplyPoint3x4(v[i]);
                if (p[up] > top + Fade) continue;
                int l = p[side] < mid[side] ? 0 : 1, s = Mathf.Clamp((int)((p[up] - bottom) / step), 0, Slices - 1);
                var d = new Vector2(p[side], p[depth]) - cs[l, s];
                float r = d.magnitude, R = radius[l, s, Turn(d, Turns)] - Gap;
                if (R > 1f || R <= 0.005f || r <= R) continue;
                float w = Mathf.Clamp01((top + Fade - p[up]) / Fade);
                w = w * w * (3f - 2f * w);
                var q = cs[l, s] + d * Mathf.Lerp(1f, R / r, w);
                p[side] = q.x; p[depth] = q.y;
                v[i] = toPants.MultiplyPoint3x4(p);
                moved++;
            }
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
