using System;
using System.Collections.Generic;
using System.Linq;
using UnityEditor;
using UnityEngine;

namespace Ranch.EditorTools
{
    /// <summary>
    /// Tack sold at Gary's Tack Shop (backlog B267; the user's "Need to be able to buy and use all tack, incl saddles
    /// and bridles"). Every horse already wears the paint horse's Western saddle and bridle. This fits, to each
    /// horse's own body (its breed shape included), an English close-contact saddle with leathers, irons and girth,
    /// three saddle pads (white, navy, burgundy), an English bridle (the bridle in black leather with a browband and
    /// a cavesson noseband) and a rope halter. Each is a skinned mesh weighted from the nearest coat vertex, made a
    /// sibling of the coat renderer and named "Tack_..." so Backlog.BarnChores can switch them; all start hidden.
    /// </summary>
    public static partial class RanchSceneBuilder
    {
        static readonly Dictionary<string, Mesh[]> tackSets = new Dictionary<string, Mesh[]>();

        static void BuildTackSets()
        {
            tackSets.Clear();
            var mats = new Dictionary<string, Material>();
            foreach (var n in new[] { "tack_english_leather", "tack_english_black", "tack_iron", "tack_pad_white", "tack_pad_navy", "tack_pad_burgundy", "tack_halter_red" })
            {
                if (!Materials.TryGetValue(n, out var m)) { Debug.LogWarning("[Backlog] tack: no material " + n); return; }
                mats[n] = m;
            }
            int made = 0;
            foreach (var h in UnityEngine.Object.FindObjectsByType<RanchHorse>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                try { if (FitTack(h, mats)) made++; }
                catch (Exception e) { Debug.LogWarning("[Backlog] tack for " + h.name + ": " + e.Message); }
            }
            Debug.Log($"[Backlog] English saddle, pads, English bridle and halter fitted on {made} horses ({tackSets.Count} body shapes)");
        }

        /// <summary>The coat mesh plus its blend shape weights: horses that share both share fitted tack.</summary>
        static string ShapeKey(SkinnedMeshRenderer coat)
        {
            var key = coat.sharedMesh.GetInstanceID().ToString();
            for (int i = 0; i < coat.sharedMesh.blendShapeCount; i++) key += "_" + Mathf.RoundToInt(coat.GetBlendShapeWeight(i));
            return key;
        }

        /// <summary>The coat's rest positions with its blend shapes applied (mesh space), so fitted tack follows
        /// the breed's body shape and not the base mesh.</summary>
        static Vector3[] ShapedBind(SkinnedMeshRenderer coat)
        {
            var mesh = coat.sharedMesh;
            var v = mesh.vertices;
            var dv = new Vector3[v.Length];
            var dn = new Vector3[v.Length];
            var dt = new Vector3[v.Length];
            for (int s = 0; s < mesh.blendShapeCount; s++)
            {
                float w = coat.GetBlendShapeWeight(s);
                if (Mathf.Abs(w) < 0.01f) continue;
                int frames = mesh.GetBlendShapeFrameCount(s);
                if (frames == 0) continue;
                float fw = mesh.GetBlendShapeFrameWeight(s, frames - 1);
                mesh.GetBlendShapeFrameVertices(s, frames - 1, dv, dn, dt);
                float k = fw != 0f ? w / fw : 0f;
                for (int i = 0; i < v.Length; i++) v[i] += dv[i] * k;
            }
            return v;
        }

        /// <summary>Frame-space points back to the coat's mesh space, each with the nearest coat vertex's bone weights.</summary>
        static void SkinToCoat(SkinnedMeshRenderer coat, Vector3[] c, Vector3[] cw, Vector3[] bind, Func<Vector3, Vector3> W,
            List<Vector3> verts, out Vector3[] outV, out BoneWeight[] outW)
        {
            var weights = coat.sharedMesh.boneWeights;
            outV = new Vector3[verts.Count];
            outW = new BoneWeight[verts.Count];
            for (int i = 0; i < verts.Count; i++)
            {
                var p = verts[i];
                int bestK = 0;
                float bestD = float.MaxValue;
                for (int k = 0; k < c.Length; k++)
                {
                    float dd = (c[k] - p).sqrMagnitude;
                    if (dd < bestD) { bestD = dd; bestK = k; }
                }
                outV[i] = bind[bestK] + coat.transform.InverseTransformVector(W(p) - cw[bestK]);
                outW[i] = weights.Length > bestK ? weights[bestK] : new BoneWeight { boneIndex0 = 0, weight0 = 1f };
            }
        }

        static Mesh NewMesh(string name, SkinnedMeshRenderer coat, Vector3[] v, BoneWeight[] w, List<Vector2> uv, params List<int>[] subs)
        {
            var mesh = new Mesh { name = name };
            if (v.Length > 65000) mesh.indexFormat = UnityEngine.Rendering.IndexFormat.UInt32;
            mesh.vertices = v;
            mesh.uv = uv.ToArray();
            mesh.subMeshCount = subs.Length;
            for (int i = 0; i < subs.Length; i++) mesh.SetTriangles(subs[i], i);
            mesh.boneWeights = w;
            mesh.bindposes = coat.sharedMesh.bindposes;
            mesh.RecalculateNormals();
            mesh.RecalculateBounds();
            return mesh;
        }

        static GameObject AddSkinned(SkinnedMeshRenderer coat, string name, Mesh mesh, params Material[] mats)
        {
            var go = new GameObject(name);
            go.transform.SetParent(coat.transform.parent, false);
            go.transform.localPosition = coat.transform.localPosition;
            go.transform.localRotation = coat.transform.localRotation;
            go.transform.localScale = coat.transform.localScale;
            go.layer = coat.gameObject.layer;
            var smr = go.AddComponent<SkinnedMeshRenderer>();
            smr.sharedMesh = mesh;
            smr.bones = coat.bones;
            smr.rootBone = coat.rootBone;
            smr.sharedMaterials = mats;
            smr.localBounds = coat.localBounds;
            go.SetActive(false);
            return go;
        }

        static bool FitTack(RanchHorse h, Dictionary<string, Material> mats)
        {
            SkinnedMeshRenderer coat = null;
            var tack = new List<SkinnedMeshRenderer>();
            foreach (var r in h.GetComponentsInChildren<SkinnedMeshRenderer>(true))
            {
                if (r.sharedMesh == null || r.gameObject.name == "Martingale" || r.gameObject.name.StartsWith("Tack_")) continue;
                if (Has(r, "coat")) { if (coat == null || r.sharedMesh.vertexCount > coat.sharedMesh.vertexCount) coat = r; }
                else if (AllTackMats(r)) tack.Add(r);
            }
            if (coat == null || tack.Count < 2) return false;
            tack.Sort((a, b) => b.sharedMesh.vertexCount.CompareTo(a.sharedMesh.vertexCount));
            var saddle = tack[0];
            var bridle = tack[1];

            string key = ShapeKey(coat);
            if (!tackSets.TryGetValue(key, out var set))
            {
                set = MakeTackSet(h, coat, saddle, bridle);
                if (set == null) return false;
                int n = tackSets.Count;
                for (int i = 0; i < set.Length; i++)
                    if (set[i] != null) AssetDatabase.CreateAsset(set[i], $"{Gen}/Tack_{n}_{set[i].name}.asset");
                tackSets[key] = set;
            }
            // set: 0 English saddle (leather, irons), 1 pad, 2 English bridle extras (browband, noseband), 3 halter, 4 English bridle
            if (set[0] != null) AddSkinned(coat, "Tack_SaddleEnglish", set[0], mats["tack_english_leather"], mats["tack_iron"]);
            if (set[1] != null)
                foreach (var c in new[] { "white", "navy", "burgundy" })
                    AddSkinned(coat, "Tack_Pad_" + c, set[1], mats["tack_pad_" + c]);
            // The English bridle: the bridle's own straps in black leather, plus the browband and noseband.
            var eng = AddSkinned(coat, "Tack_BridleEnglish", set.Length > 4 && set[4] != null ? set[4] : bridle.sharedMesh, Enumerable.Repeat(mats["tack_english_black"], bridle.sharedMaterials.Length).ToArray());
            var esmr = eng.GetComponent<SkinnedMeshRenderer>();
            esmr.bones = bridle.bones;
            esmr.rootBone = bridle.rootBone;
            esmr.localBounds = bridle.localBounds;
            eng.transform.SetParent(bridle.transform.parent, false);
            eng.transform.localPosition = bridle.transform.localPosition;
            eng.transform.localRotation = bridle.transform.localRotation;
            eng.transform.localScale = bridle.transform.localScale;
            for (int i = 0; i < bridle.sharedMesh.blendShapeCount; i++) esmr.SetBlendShapeWeight(i, bridle.GetBlendShapeWeight(i));
            if (set[2] != null) AddSkinned(coat, "Tack_BridleEnglishBands", set[2], mats["tack_english_black"]);
            if (set[3] != null) AddSkinned(coat, "Tack_Halter", set[3], mats["tack_halter_red"]);
            return true;
        }

        // ------------------------------------------------------------------ fitting

        /// <summary>The body's outline across the back at one point along it: for each side, from the spine down,
        /// points spaced by arc length, with outward normals.</summary>
        class Outline
        {
            public float z, top;
            public List<Vector3>[] pts = { new List<Vector3>(), new List<Vector3>() };   // [0] left (-x), [1] right (+x)
            public List<float>[] arc = { new List<float>(), new List<float>() };

            /// <summary>Point and outward normal at arc length s down side (sign -1 or +1).</summary>
            public Vector3 At(float s, int sign, out Vector3 normal)
            {
                int k = sign < 0 ? 0 : 1;
                var p = pts[k];
                var a = arc[k];
                normal = Vector3.up;
                if (p.Count < 2) return new Vector3(0f, top, z);
                int i = 1;
                while (i < a.Count - 1 && a[i] < s) i++;
                float t = Mathf.InverseLerp(a[i - 1], a[i], s);
                if (s > a[a.Count - 1]) t = 1f + (s - a[a.Count - 1]) / Mathf.Max(0.001f, a[i] - a[i - 1]);
                Vector3 q = Vector3.LerpUnclamped(p[i - 1], p[i], t);
                Vector3 d = (p[i] - p[i - 1]).normalized;
                normal = new Vector3(-d.y * sign, d.x * sign, 0f);
                if (normal.y < 0f && i == 1) normal = Vector3.up;
                normal = new Vector3(sign * Mathf.Abs(normal.x), normal.y, 0f).normalized;
                if (s < 0.005f) normal = Vector3.up;
                return q;
            }
        }

        static Outline Slice(Vector3[] c, float z, float halfBand, float depth)
        {
            var o = new Outline { z = z };
            var band = c.Where(p => Mathf.Abs(p.z - z) < halfBand).ToArray();
            var spine = band.Where(p => Mathf.Abs(p.x) < 0.04f).ToArray();
            if (spine.Length == 0) return null;
            o.top = spine.Max(p => p.y);
            const float Step = 0.015f;
            int levels = Mathf.CeilToInt(depth / Step);
            for (int k = 0; k < 2; k++)
            {
                float sign = k == 0 ? -1f : 1f;
                var w = new float[levels + 1];
                for (int l = 0; l <= levels; l++)
                {
                    float y = o.top - l * Step;
                    float best = -1f;
                    foreach (var p in band)
                        if (Mathf.Abs(p.y - y) < Step * 0.75f && p.x * sign > best) best = p.x * sign;
                    w[l] = best;
                }
                w[0] = 0f;
                for (int l = 1; l <= levels; l++) if (w[l] < 0f) w[l] = w[l - 1];
                for (int l = 1; l <= levels; l++) w[l] = Mathf.Max(w[l], w[l - 1] - 0.01f);     // no inward notches
                var sm = new float[levels + 1];
                for (int l = 0; l <= levels; l++)
                    sm[l] = (w[Mathf.Max(0, l - 1)] + 2f * w[l] + w[Mathf.Min(levels, l + 1)]) / 4f;
                sm[0] = 0f;
                float run = 0f;
                for (int l = 0; l <= levels; l++)
                {
                    var p = new Vector3(sign * sm[l], o.top - l * Step, z);
                    if (l > 0) run += Vector3.Distance(p, o.pts[k][l - 1]);
                    o.pts[k].Add(p);
                    o.arc[k].Add(run);
                }
            }
            return o;
        }

        static float Smooth01(float x) { x = Mathf.Clamp01(x); return x * x * (3f - 2f * x); }

        /// <summary>A sheet that lies on the back and down both sides: columns by signed arc length s from the spine,
        /// rows from the back edge zb(s) to the front edge zf(s), lifted off the body by lift(s, a).</summary>
        static void Drape(List<Vector3> v, List<Vector2> uv, List<int> tris, Func<float, Outline> outlineAt,
            float sMax, int cols, int rows, Func<float, float> zb, Func<float, float> zf, Func<float, float, float> lift)
        {
            int start = v.Count;
            for (int i = 0; i <= cols; i++)
            {
                float s = Mathf.Lerp(-sMax, sMax, i / (float)cols);
                int sign = s < 0f ? -1 : 1;
                for (int j = 0; j <= rows; j++)
                {
                    float a = j / (float)rows;
                    float z = Mathf.Lerp(zb(Mathf.Abs(s)), zf(Mathf.Abs(s)), a);
                    var o = outlineAt(z);
                    Vector3 n = Vector3.up;
                    Vector3 p = o != null ? o.At(Mathf.Abs(s), sign, out n) : new Vector3(0f, 0f, z);
                    p.z = z;
                    v.Add(p + n * lift(Mathf.Abs(s), a));
                    uv.Add(new Vector2(s * 3f, z * 3f));
                }
            }
            for (int i = 0; i < cols; i++)
                for (int j = 0; j < rows; j++)
                {
                    int a0 = start + i * (rows + 1) + j, a1 = a0 + 1, b0 = a0 + rows + 1, b1 = b0 + 1;
                    tris.Add(a0); tris.Add(a1); tris.Add(b1);
                    tris.Add(a0); tris.Add(b1); tris.Add(b0);
                }
        }

        /// <summary>A closed ring around the body where the plane (point, normal) cuts the coat, lifted off it.</summary>
        static List<Vector3> RingAround(Vector3[] c, Vector3 at, Vector3 normal, float maxR, float lift, out Vector3 centre, out Vector3 u, out Vector3 w)
        {
            normal.Normalize();
            u = Vector3.ProjectOnPlane(Vector3.up, normal);
            if (u.sqrMagnitude < 1e-4f) u = Vector3.ProjectOnPlane(Vector3.forward, normal);
            u.Normalize();
            w = Vector3.Cross(normal, u).normalized;
            centre = at;
            var slice = c.Where(p => Mathf.Abs(Vector3.Dot(p - at, normal)) < 0.015f && (p - at).magnitude < maxR).ToArray();
            if (slice.Length < 16) return null;
            Vector3 cen = Vector3.zero;
            foreach (var p in slice) cen += p;
            cen /= slice.Length;
            centre = cen;
            const int Bins = 32;
            var rad = new float[Bins];
            foreach (var p in slice)
            {
                var d = p - cen;
                float a = Vector3.Dot(d, w), b = Vector3.Dot(d, u);
                int k = ((int)Mathf.Floor((Mathf.Atan2(b, a) + Mathf.PI) / (2f * Mathf.PI) * Bins)) % Bins;
                rad[k] = Mathf.Max(rad[k], Mathf.Sqrt(a * a + b * b));
            }
            for (int pass = 0; pass < 4; pass++)
                for (int k = 0; k < Bins; k++)
                    if (rad[k] <= 0f) rad[k] = Mathf.Max(rad[(k + 1) % Bins], rad[(k + Bins - 1) % Bins]);
            var ring = new List<Vector3>();
            for (int k = 0; k < Bins; k++)
            {
                float r = (rad[(k + Bins - 1) % Bins] + 2f * rad[k] + rad[(k + 1) % Bins]) / 4f + lift;
                float th = (k + 0.5f) / Bins * 2f * Mathf.PI - Mathf.PI;
                ring.Add(cen + (w * Mathf.Cos(th) + u * Mathf.Sin(th)) * r);
            }
            return ring;
        }

        static Mesh[] MakeTackSet(RanchHorse h, SkinnedMeshRenderer coat, SkinnedMeshRenderer saddle, SkinnedMeshRenderer bridle)
        {
            Vector3[] cw = Baked(coat), sw = Baked(saddle), bw = Baked(bridle);
            Vector3 sc = Vector3.zero;
            foreach (var q in sw) sc += q;
            sc /= sw.Length;
            Vector3 bc = Vector3.zero;
            foreach (var q in bw) bc += q;
            bc /= bw.Length;
            Vector3 up = h.transform.up;
            Vector3 fwd = Vector3.ProjectOnPlane(bc - sc, up);
            fwd = fwd.sqrMagnitude > 0.01f ? fwd.normalized : h.transform.forward;
            Vector3 side = Vector3.Cross(up, fwd).normalized;
            Func<Vector3, Vector3> F = p => { var off = p - sc; return new Vector3(Vector3.Dot(off, side), Vector3.Dot(off, up), Vector3.Dot(off, fwd)); };
            Func<Vector3, Vector3> W = p => sc + side * p.x + up * p.y + fwd * p.z;
            var c = cw.Select(F).ToArray();
            var s = sw.Select(F).ToArray();
            var b = bw.Select(F).ToArray();
            var bind = ShapedBind(coat);

            // Where the Western saddle sits: its seat (flap) length tells the size of this horse's saddle area.
            float sTop = s.Max(p => p.y);
            var flap = s.Where(p => p.y > sTop - 0.35f).ToArray();
            float fmin = flap.Min(p => p.z), fmax = flap.Max(p => p.z), len = fmax - fmin;
            float mid = (fmin + fmax) / 2f + 0.02f;
            float girthZ = fmax - 0.35f * len;

            var outlines = new Dictionary<int, Outline>();
            Func<float, Outline> outlineAt = z =>
            {
                int key = Mathf.RoundToInt(z / 0.02f);
                if (!outlines.TryGetValue(key, out var o)) { o = Slice(c, key * 0.02f, 0.02f, 0.62f); outlines[key] = o; }
                return o;
            };
            if (outlineAt(mid) == null) return null;

            // ---- English saddle: seat with pommel and cantle, flaps cut forward, panels, leathers, irons, girth.
            var v = new List<Vector3>();
            var uv = new List<Vector2>();
            var leather = new List<int>();
            var iron = new List<int>();
            const float SeatHalf = 0.13f, FlapEnd = 0.56f;
            Func<float, float> zb = sa =>
            {
                float back = mid - 0.23f;
                if (sa < SeatHalf) return back + 0.03f * Smooth01(sa / SeatHalf);                     // cantle rounds off
                float d = (sa - SeatHalf) / (FlapEnd - SeatHalf);
                float edge = back + 0.07f + 0.05f * d;                                              // flap's back edge
                if (d > 0.8f) edge += 0.13f * Smooth01((d - 0.8f) / 0.2f);                          // rounded bottom
                return edge;
            };
            Func<float, float> zf = sa =>
            {
                float front = mid + 0.2f;
                if (sa < SeatHalf) return front - 0.05f * Smooth01(sa / SeatHalf);                    // pommel narrows
                float d = (sa - SeatHalf) / (FlapEnd - SeatHalf);
                float edge = front - 0.02f + 0.11f * d;                                             // flap cut forward
                if (d > 0.8f) edge -= 0.12f * Smooth01((d - 0.8f) / 0.2f);
                return edge;
            };
            Func<float, float, float> lift = (sa, a) =>
            {
                float pad = 0.012f;
                if (sa < SeatHalf + 0.04f)
                {
                    float inSeat = 1f - Smooth01((sa - SeatHalf + 0.03f) / 0.07f);
                    float cantle = 0.1f * Smooth01((0.22f - a) / 0.22f);                             // raised at the back
                    float pommel = 0.06f * Smooth01((a - 0.8f) / 0.2f);                               // and at the front
                    float seat = 0.045f;
                    pad += inSeat * (seat + Mathf.Max(cantle, pommel) * (1f - 0.6f * sa / SeatHalf));
                }
                return pad;
            };
            Drape(v, uv, leather, outlineAt, FlapEnd, 44, 26, zb, zf, lift);

            // Girth: under the flaps, round the belly between the forelegs.
            var belly = c.Where(p => Mathf.Abs(p.x) < 0.08f && Mathf.Abs(p.z - girthZ) < 0.05f).ToArray();
            var og = outlineAt(girthZ);
            if (belly.Length > 0 && og != null)
            {
                float by = belly.Min(p => p.y) - 0.012f;
                var gp = new List<Vector3>();
                var gn = new List<Vector3>();
                foreach (int sign in new[] { -1, 1 })
                {
                    var start = og.At(FlapEnd - 0.08f, sign, out var n0) + n0 * 0.006f;
                    var pts = new List<Vector3>();
                    for (int i = 0; i <= 10; i++)
                    {
                        float t = i / 10f;
                        float x = start.x * (1f - t * t) + 0f, y = Mathf.Lerp(start.y, by, Smooth01(t));
                        x = start.x * Mathf.Cos(t * Mathf.PI / 2f);
                        var p = new Vector3(x, y, girthZ);
                        // keep it outside the body
                        var near = c.Where(q => Mathf.Abs(q.z - girthZ) < 0.025f && Mathf.Abs(q.y - y) < 0.02f && q.x * sign > 0f).ToArray();
                        if (near.Length > 0 && t < 0.9f) p.x = sign * Mathf.Max(Mathf.Abs(x), near.Max(q => q.x * sign) + 0.01f);
                        pts.Add(p);
                    }
                    if (sign < 0) { pts.Reverse(); gp.AddRange(pts); } else gp.AddRange(pts.Skip(1));
                }
                for (int i = 0; i < gp.Count; i++)
                {
                    var t = i == 0 ? gp[1] - gp[0] : i == gp.Count - 1 ? gp[i] - gp[i - 1] : gp[i + 1] - gp[i - 1];
                    gn.Add(new Vector3(t.y, -t.x, 0f).normalized * (Vector3.Dot(new Vector3(t.y, -t.x, 0f), gp[i] - new Vector3(0f, by + 0.25f, girthZ)) < 0f ? -1f : 1f));
                }
                Ribbon(v, uv, leather, gp, gn, 0.075f, 0.008f, false);
            }

            // Stirrup leathers from the bars under the skirt, hanging to the irons just below the flaps.
            var ost = outlineAt(mid + 0.09f);
            if (ost != null)
                foreach (int sign in new[] { -1, 1 })
                {
                    var top = ost.At(SeatHalf + 0.02f, sign, out var n1) + n1 * 0.03f;
                    var low = ost.At(FlapEnd + 0.02f, sign, out var n2) + n2 * 0.035f;
                    var lp = new List<Vector3> { top, Vector3.Lerp(top, low, 0.5f) + n1 * 0.005f, low };
                    var nn = new Vector3(sign, 0f, 0f);
                    Ribbon(v, uv, leather, lp, new List<Vector3> { nn, nn, nn }, 0.028f, 0.006f, false);
                    var ironC = low + Vector3.down * 0.075f;
                    Torus(v, uv, iron, ironC, Vector3.forward, Vector3.up, 0.06f, 0.007f);           // the iron's arch
                    var tread = new List<Vector3> { ironC + new Vector3(-0.045f * sign, -0.058f, 0f) - new Vector3(0f, 0f, 0f), ironC + new Vector3(0.045f * sign, -0.058f, 0f) };
                    tread = new List<Vector3> { ironC + new Vector3(0f, -0.058f, -0.05f), ironC + new Vector3(0f, -0.058f, 0.05f) };
                    Ribbon(v, uv, iron, tread, new List<Vector3> { Vector3.up, Vector3.up }, 0.035f, 0.01f, false);
                }

            SkinToCoat(coat, c, cw, bind, W, v, out var sv, out var swt);
            var saddleMesh = NewMesh("SaddleEnglish", coat, sv, swt, uv, leather, iron);

            // ---- Saddle pad: shaped like the saddle, a hand's width bigger all round, close to the coat.
            var pv = new List<Vector3>();
            var puv = new List<Vector2>();
            var pt = new List<int>();
            Drape(pv, puv, pt, outlineAt, FlapEnd + 0.03f, 40, 20,
                sa => Mathf.Min(zb(Mathf.Min(sa, FlapEnd)) - 0.05f, mid - 0.25f) + (sa > FlapEnd - 0.04f ? 0.06f * Smooth01((sa - FlapEnd + 0.04f) / 0.07f) : 0f),
                sa => zf(Mathf.Min(sa, FlapEnd * 0.75f)) + 0.04f - (sa > FlapEnd - 0.04f ? 0.06f * Smooth01((sa - FlapEnd + 0.04f) / 0.07f) : 0f),
                (sa, a) => 0.006f);
            SkinToCoat(coat, c, cw, bind, W, pv, out var padV, out var padW);
            var padMesh = NewMesh("Pad", coat, padV, padW, puv, pt);

            // ---- Head: the poll is the bridle's top, the muzzle the coat's foremost point near the bridle.
            Vector3 poll = b.OrderByDescending(p => p.y).First();
            var headPts = c.Where(p => (p - poll).magnitude < 0.75f && p.z > poll.z - 0.1f).ToArray();
            Vector3 muzzle = headPts.Length > 0 ? headPts.OrderByDescending(p => Vector3.Dot(p - poll, (b.Aggregate(Vector3.zero, (acc, q) => acc + q) / b.Length - poll).normalized)).First() : poll + new Vector3(0f, -0.4f, 0.3f);
            Vector3 axis = (muzzle - poll).normalized;
            float headLen = (muzzle - poll).magnitude;
            Vector3 face = Vector3.ProjectOnPlane(new Vector3(0f, 0f, 1f), axis).normalized;          // front of the face
            // The head's centre line: through the middle of a cut across mid-face, along the head axis. Cuts near the
            // poll are kept close to this line so they don't run back along the crest of the neck.
            Vector3 midCut = poll + axis * headLen * 0.5f;
            var midPts = c.Where(p => Mathf.Abs(Vector3.Dot(p - midCut, axis)) < 0.015f && (p - midCut).magnitude < 0.25f).ToArray();
            Vector3 headC = midPts.Length > 8 ? midPts.Aggregate(Vector3.zero, (acc, q) => acc + q) / midPts.Length : midCut;
            Func<float, Vector3> onLine = t => headC + axis * headLen * (t - 0.5f);

            Mesh bandsMesh = null, halterMesh = null;
            var bv = new List<Vector3>();
            var buv = new List<Vector2>();
            var bt = new List<int>();
            var nose = RingAround(c, poll + axis * headLen * 0.62f, axis, 0.3f, 0.009f, out var nc, out _, out _);
            if (nose != null)
            {
                var nn = nose.Select(p => (p - nc).normalized).ToList();
                Ribbon(bv, buv, bt, nose, nn, 0.032f, 0.007f, true);                                  // cavesson noseband
            }
            var brow = RingAround(c, poll + axis * headLen * 0.17f, axis, 0.3f, 0.008f, out var brc, out _, out _);
            if (brow != null)
            {
                var arc = brow.Where(p => Vector3.Dot((p - brc).normalized, face) > 0.15f).ToList();
                if (arc.Count >= 3)
                {
                    // keep the points in ring order across the front of the face
                    int startK = brow.FindIndex(p => Vector3.Dot((p - brc).normalized, face) > 0.15f &&
                        Vector3.Dot((brow[(brow.IndexOf(p) + brow.Count - 1) % brow.Count] - brc).normalized, face) <= 0.15f);
                    if (startK >= 0)
                    {
                        arc.Clear();
                        for (int k = 0; k < brow.Count; k++)
                        {
                            var p = brow[(startK + k) % brow.Count];
                            if (Vector3.Dot((p - brc).normalized, face) <= 0.15f) break;
                            arc.Add(p);
                        }
                    }
                    if (arc.Count >= 3) Ribbon(bv, buv, bt, arc, arc.Select(p => (p - brc).normalized).ToList(), 0.022f, 0.006f, false);
                }
            }
            if (bt.Count > 0)
            {
                SkinToCoat(coat, c, cw, bind, W, bv, out var bvv, out var bww);
                bandsMesh = NewMesh("BridleBands", coat, bvv, bww, buv, bt);
            }

            // ---- Rope halter: crown behind the ears, noseband, and cheek pieces joining them.
            var hv = new List<Vector3>();
            var huv = new List<Vector2>();
            var ht = new List<int>();
            var crown = RingAround(c, onLine(0.2f), axis, 0.17f, 0.01f, out var cc, out _, out _);
            var hnose = RingAround(c, poll + axis * headLen * 0.58f, axis, 0.3f, 0.011f, out var hc, out _, out _);
            if (crown != null && hnose != null)
            {
                Ribbon(hv, huv, ht, crown, crown.Select(p => (p - cc).normalized).ToList(), 0.016f, 0.012f, true);
                Ribbon(hv, huv, ht, hnose, hnose.Select(p => (p - hc).normalized).ToList(), 0.016f, 0.012f, true);
                foreach (int sign in new[] { -1, 1 })
                {
                    var a0 = crown.OrderByDescending(p => p.x * sign).First();
                    var a1 = hnose.OrderByDescending(p => p.x * sign).First();
                    var midp = Vector3.Lerp(a0, a1, 0.5f) + new Vector3(sign * 0.012f, 0f, 0f);
                    var nn = new Vector3(sign, 0f, 0f);
                    Ribbon(hv, huv, ht, new List<Vector3> { a0, midp, a1 }, new List<Vector3> { nn, nn, nn }, 0.016f, 0.012f, false);
                }
                SkinToCoat(coat, c, cw, bind, W, hv, out var hvv, out var hww);
                halterMesh = NewMesh("Halter", coat, hvv, hww, huv, ht);
            }
            // ---- English bridle: the model's bridle without the Western one-ear loop (triangles standing up above
            // the top of the skull, behind the ears).
            Mesh engBridle = null;
            var skull = c.Where(p => Mathf.Abs(Vector3.Dot(p - onLine(0.2f), axis)) < 0.025f && (p - onLine(0.2f)).magnitude < 0.2f && Mathf.Abs(p.x - headC.x) < 0.04f).ToArray();
            if (skull.Length > 0)
            {
                float skullTop = skull.Max(p => p.y) + 0.015f;
                engBridle = UnityEngine.Object.Instantiate(bridle.sharedMesh);
                engBridle.name = "BridleEnglish";
                int dropped = 0;
                for (int sm = 0; sm < engBridle.subMeshCount; sm++)
                {
                    var tri = engBridle.GetTriangles(sm);
                    var keep = new List<int>(tri.Length);
                    for (int i = 0; i + 2 < tri.Length; i += 3)
                    {
                        bool high = b[tri[i]].y > skullTop && b[tri[i + 1]].y > skullTop && b[tri[i + 2]].y > skullTop;
                        if (high) { dropped++; continue; }
                        keep.Add(tri[i]); keep.Add(tri[i + 1]); keep.Add(tri[i + 2]);
                    }
                    engBridle.SetTriangles(keep, sm);
                }
                Debug.Log($"[Backlog] English bridle: dropped {dropped} ear-loop triangles above the skull");
            }
            if (halterMesh == null) Debug.LogWarning("[Backlog] halter: head rings not found");
            return new[] { saddleMesh, padMesh, bandsMesh, halterMesh, engBridle };
        }
    }
}
