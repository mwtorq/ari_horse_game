using System;
using System.Collections.Generic;
using System.Linq;
using UnityEngine;

namespace People.EditorTools
{
    public static partial class RiderClothes
    {
        static readonly string[] Tops = { "Shirt_Button", "Shirt_Sweater", "Shirt_Tee" };
        static readonly Dictionary<string, string[]> OnTop = new Dictionary<string, string[]>
        {
            { "Shirt_Button", new[] { TrimCloth, TrimButtons, CoatCloth, CoatShirt, CoatButtons } },
            { "Shirt_Sweater", new[] { "Print_Sweater" } },
            { "Shirt_Tee", new[] { "Print_Tee" } },
        };

        const int Ways = 24;                                            // directions round the waist
        static int Way(Vector3 p) => Mathf.Clamp((int)((Mathf.Atan2(p.x, -(p.y - 0.02f)) + Mathf.PI) / (2f * Mathf.PI) * Ways), 0, Ways - 1);
        static float Ease(float t) { t = Mathf.Clamp01(t); return t * t * (3f - 2f * t); }
        static Vector3 Out(Vector3 p) { var d = new Vector3(p.x, p.y - 0.02f, 0f); return d.sqrMagnitude < 1e-10f ? Vector3.zero : d.normalized; }

        /// <summary>
        /// A rider's shirt, sweater, tee or coat stays over the waistband, standing, walking and in the saddle (B2164: the
        /// pants came through the hem in patches, most of all at the back when seated). Called after SplitSkin, so the skin
        /// hidden under the pants stays hidden.
        ///   The bottom of each top stands 7 mm clear of every pair of pants, and at the back it bends with the pants under it.
        ///   What every top hides of the pants lies deeper, and what is 4.5 cm up under them is left out.
        /// </summary>
        public static void Waist(GameObject go, string folder)
        {
            var tops = Tops.Select(n => Load(go, n)).Where(p => p != null).ToArray();
            Part jeans = Load(go, "Pants_Jeans"), jods = Load(go, "Pants_Jods"), shorts = Load(go, "Pants_Shorts");
            if (jeans == null || tops.Length == 0) return;
            var pants = new[] { jeans, jods }.Where(p => p != null).ToArray();
            var jeansOn = Worn(jeans);
            float most = 0f;
            var low = Enumerable.Repeat(float.MinValue, Ways).ToArray();

            foreach (var top in tops)
            {
                int n = top.at.Length;
                var hem = Hems(top);
                for (int k = 0; k < Ways; k++) low[k] = Mathf.Max(low[k], hem[k]);
                var arm = OnArm(top);
                var id = Weld(top.at);
                var on = Worn(top);
                var bend = new float[n];
                var push = new float[n];                                // one number per place
                for (int i = 0; i < n; i++)
                {
                    if (arm[i]) continue;
                    Vector3 p = top.at[i];
                    float h = hem[Way(p)];
                    bend[i] = Ease((h + 0.15f - p.z) / 0.08f) * Ease((p.y + 0.02f) / 0.07f);
                    float near = Ease((h + 0.12f - p.z) / 0.06f);
                    if (near <= 0f) continue;
                    Vector3 o = Out(p);
                    float reach = 0f;
                    foreach (var q in pants)
                    {
                        float d = Hit(q, p + o * 0.06f, -o, 0.10f);
                        if (d >= 0f) reach = Mathf.Max(reach, 0.06f - d + 0.007f);
                    }
                    push[id[i]] = Mathf.Max(push[id[i]], Mathf.Min(reach, 0.022f) * near);
                }
                Spread(push, id, top.mesh.triangles);
                var was = (Vector3[])top.at.Clone();
                var move = new Vector3[n];
                for (int i = 0; i < n; i++)
                {
                    move[i] = Out(was[i]) * push[id[i]];
                    most = Mathf.Max(most, push[id[i]]);
                    if (bend[i] > 0f) on[i] = Mix(on[i], At(jeans, jeansOn, was[i]), bend[i]);
                }
                // Collar, cuffs, buttons and the printed picture go where the cloth under them goes.
                foreach (string name in OnTop[top.smr.name])
                {
                    var extra = Load(go, name);
                    if (extra == null) continue;
                    var worn = Worn(extra);
                    var tris = top.mesh.triangles;
                    bool moved = false;
                    for (int i = 0; i < extra.at.Length; i++)
                    {
                        int t = Closest(was, tris, extra.at[i], out var b);
                        int x = tris[t], y = tris[t + 1], z = tris[t + 2];
                        Vector3 by = move[x] * b.x + move[y] * b.y + move[z] * b.z;
                        float k = bend[x] * b.x + bend[y] * b.y + bend[z] * b.z;
                        if (by.sqrMagnitude < 1e-10f && k <= 0f) continue;
                        extra.at[i] += by;
                        if (k > 0f) worn[i] = Sum(on, x, y, z, b);
                        moved = true;
                    }
                    if (moved) Put(extra, worn, jeans, null, go, folder);
                }
                for (int i = 0; i < n; i++) top.at[i] += move[i];
                Put(top, on, jeans, null, go, folder);
            }

            var cut = new List<string>();
            foreach (var p in new[] { jeans, jods, shorts })
            {
                if (p == null) continue;
                int n = p.at.Length;
                var on = p == jeans ? jeansOn : Worn(p);
                if (p == jods)                                          // the breeches' back bends as the jeans do: one fold stuck out
                    for (int i = 0; i < n; i++)
                    {
                        float k = Ease((p.at[i].z - low[Way(p.at[i])] + 0.16f) / 0.05f) * Ease((p.at[i].y + 0.02f) / 0.07f);
                        if (k > 0f) on[i] = Mix(on[i], At(jeans, jeansOn, p.at[i]), k);
                    }
                var over = p.at.Select(v => v.z - low[Way(v)]).ToArray();
                var at = p.at.Select((v, i) => v - Out(v) * (0.02f * Ease((over[i] - 0.002f) / 0.025f))).ToArray();
                var keep = new List<int>();
                var tris = p.mesh.triangles;
                for (int t = 0; t < tris.Length; t += 3)
                    if (over[tris[t]] <= 0.045f || over[tris[t + 1]] <= 0.045f || over[tris[t + 2]] <= 0.045f)
                        keep.AddRange(new[] { tris[t], tris[t + 1], tris[t + 2] });
                if (keep.Count < tris.Length / 3) throw new Exception($"{p.smr.name} lost {(tris.Length - keep.Count) / 3} of {tris.Length / 3} triangles");
                cut.Add($"{p.smr.name} {(tris.Length - keep.Count) / 3}");
                // The jeans stay as they were in hand: the breeches above are still measured against them.
                var made = new Part { smr = p.smr, mesh = p.mesh, toRest = p.toRest, at = at, up = p.up };
                Put(made, on, jeans, keep, go, folder);
            }
            Debug.Log($"[People] waist on {go.name}: tops out at most {most * 1000f:0} mm over the pants, hidden triangles left out: {string.Join(", ", cut)}");
        }

        /// <summary>The height of a top's lower edge in each direction round the waist.</summary>
        static float[] Hems(Part top)
        {
            var arm = OnArm(top);
            var one = Enumerable.Repeat(float.MaxValue, Ways).ToArray();
            for (int i = 0; i < top.at.Length; i++)
                if (!arm[i]) { int k = Way(top.at[i]); one[k] = Mathf.Min(one[k], top.at[i].z); }
            var hem = Enumerable.Range(0, Ways).Select(k => Mathf.Min(one[k], Mathf.Min(one[(k + 1) % Ways], one[(k + Ways - 1) % Ways]))).ToArray();
            if (hem.Any(h => h > 2.5f)) throw new Exception("no hem on " + top.smr.name);
            return hem;
        }

        /// <summary>Evens a push out to the points beside, never less than it was.</summary>
        static void Spread(float[] push, int[] id, int[] tris)
        {
            for (int round = 0; round < 4; round++)
            {
                var sum = (float[])push.Clone();
                var count = Enumerable.Repeat(1, push.Length).ToArray();
                for (int t = 0; t < tris.Length; t += 3)
                    for (int e = 0; e < 3; e++)
                    {
                        int a = id[tris[t + e]], b = id[tris[t + (e + 1) % 3]];
                        sum[a] += push[b]; count[a]++;
                        sum[b] += push[a]; count[b]++;
                    }
                var next = push.Select((v, i) => Mathf.Max(v, sum[i] / count[i])).ToArray();
                Array.Copy(next, push, push.Length);
            }
        }

        /// <summary>How far along the ray the cloth is first met, or -1.</summary>
        static float Hit(Part p, Vector3 from, Vector3 dir, float far)
        {
            var tris = p.tris ?? (p.tris = p.mesh.triangles);
            float best = -1f;
            for (int t = 0; t < tris.Length; t += 3)
            {
                Vector3 a = p.at[tris[t]], b = p.at[tris[t + 1]], c = p.at[tris[t + 2]];
                if (Mathf.Min(a.z, Mathf.Min(b.z, c.z)) > from.z || Mathf.Max(a.z, Mathf.Max(b.z, c.z)) < from.z) continue;      // the rays are level
                Vector3 e1 = b - a, e2 = c - a, h = Vector3.Cross(dir, e2);
                float det = Vector3.Dot(e1, h);
                if (Mathf.Abs(det) < 1e-12f) continue;
                Vector3 s = from - a;
                float u = Vector3.Dot(s, h) / det;
                if (u < 0f || u > 1f) continue;
                Vector3 q = Vector3.Cross(s, e1);
                float v = Vector3.Dot(dir, q) / det;
                if (v < 0f || u + v > 1f) continue;
                float d = Vector3.Dot(e2, q) / det;
                if (d >= 0f && d <= far && (best < 0f || d < best)) best = d;
            }
            return best;
        }

        static int Closest(Vector3[] at, int[] tris, Vector3 p, out Vector3 mix)
        {
            float least = float.MaxValue;
            int found = 0;
            mix = new Vector3(1f, 0f, 0f);
            for (int t = 0; t < tris.Length; t += 3)
            {
                Vector3 a = at[tris[t]], b = at[tris[t + 1]], c = at[tris[t + 2]];
                Vector3 k = Nearest(p, a, b, c);
                float d = (a * k.x + b * k.y + c * k.z - p).sqrMagnitude;
                if (d < least) { least = d; mix = k; found = t; }
            }
            return found;
        }

        /// <summary>Which bones move each point, by bone: two pieces of clothing list their bones in different orders.</summary>
        static Dictionary<Transform, float>[] Worn(Part p)
        {
            var bones = p.smr.bones;
            return p.mesh.boneWeights.Select(w =>
            {
                var d = new Dictionary<Transform, float>();
                foreach (var (bone, x) in new[] { (w.boneIndex0, w.weight0), (w.boneIndex1, w.weight1), (w.boneIndex2, w.weight2), (w.boneIndex3, w.weight3) })
                    if (x > 0f) d[bones[bone]] = (d.TryGetValue(bones[bone], out float was) ? was : 0f) + x;
                return d;
            }).ToArray();
        }

        static Dictionary<Transform, float> Mix(Dictionary<Transform, float> a, Dictionary<Transform, float> b, float t)
        {
            var d = a.ToDictionary(e => e.Key, e => e.Value * (1f - t));
            foreach (var e in b) d[e.Key] = (d.TryGetValue(e.Key, out float was) ? was : 0f) + e.Value * t;
            return d;
        }

        static Dictionary<Transform, float> Sum(Dictionary<Transform, float>[] on, int x, int y, int z, Vector3 b)
        {
            var d = new Dictionary<Transform, float>();
            foreach (var (i, k) in new[] { (x, b.x), (y, b.y), (z, b.z) })
                foreach (var e in on[i]) d[e.Key] = (d.TryGetValue(e.Key, out float was) ? was : 0f) + e.Value * k;
            return d;
        }

        static Dictionary<Transform, float> At(Part p, Dictionary<Transform, float>[] on, Vector3 point)
        {
            var tris = p.tris ?? (p.tris = p.mesh.triangles);
            int t = Closest(p.at, tris, point, out var b);
            return Sum(on, tris[t], tris[t + 1], tris[t + 2], b);
        }

        /// <summary>Saves a piece with its new points, bones and triangles. A bone it did not have yet comes from the jeans.</summary>
        static void Put(Part p, Dictionary<Transform, float>[] on, Part jeans, List<int> tris, GameObject go, string folder)
        {
            var bones = p.smr.bones.ToList();
            var binds = p.mesh.bindposes.ToList();
            var order = new Dictionary<Transform, int>();
            for (int i = 0; i < bones.Count; i++) if (bones[i] != null && !order.ContainsKey(bones[i])) order[bones[i]] = i;
            var from = jeans.smr.bones;
            var jeansBinds = jeans.mesh.bindposes;
            int Index(Transform bone)
            {
                if (order.TryGetValue(bone, out int i)) return i;
                int j = Array.IndexOf(from, bone);
                if (j < 0) throw new Exception($"{p.smr.name}: no rest pose for bone {bone.name}");
                order[bone] = i = bones.Count;
                bones.Add(bone);
                binds.Add(jeansBinds[j] * jeans.toRest.inverse * p.toRest);
                return i;
            }
            var weights = on.Select(d =>
            {
                var top = d.OrderByDescending(e => e.Value).Take(4).ToArray();
                float all = top.Sum(e => e.Value);
                int B(int i) => i < top.Length ? Index(top[i].Key) : 0;
                float W(int i) => i < top.Length && all > 0f ? top[i].Value / all : 0f;
                return new BoneWeight { boneIndex0 = B(0), weight0 = W(0), boneIndex1 = B(1), weight1 = W(1), boneIndex2 = B(2), weight2 = W(2), boneIndex3 = B(3), weight3 = W(3) };
            }).ToArray();
            var m = UnityEngine.Object.Instantiate(p.mesh);
            m.vertices = p.at.Select(p.Back).ToArray();
            m.bindposes = binds.ToArray();
            m.boneWeights = weights;
            if (tris != null) m.triangles = tris.ToArray();
            p.smr.bones = bones.ToArray();
            p.smr.sharedMesh = Save(m, go, p.smr.name + "_Waist", folder);
        }
    }
}
