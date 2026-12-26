using System;
using System.Collections.Generic;
using System.Linq;
using UnityEngine;

namespace People.EditorTools
{
    public static partial class RiderClothes
    {
        static readonly string[] NotCloth = { "_Body", "_Cornea", "_Eye", "_Hair", "glasses", "hat", "fedora", "cap", "boots", "shoes", "flats" };

        /// <summary>The named townsfolk's clothes: no skin through the cloth, and shirts that hang over the pants.</summary>
        public static void FixTown(GameObject go, string folder)
        {
            foreach (var (what, fix) in new (string, Action<GameObject, string>)[] { ("skin under clothes", HideSkin), ("shirt hem", Hem) })
                try { fix(go, folder); }
                catch (Exception e) { Debug.LogError($"[People] {what} FAIL on {go.name}: {e}"); }
        }

        /// <summary>Takes away a townsperson's skin where a shirt, sweater or pair of pants covers it, so it can't come through the
        /// cloth (Rosa's and Heather's sweaters had holes of skin, B1641). Skin within 3 cm of an opening (neck, cuffs, hem) stays, and so
        /// does all of it under shoes and hats, which can be open on top.</summary>
        static void HideSkin(GameObject go, string folder)
        {
            var name = go.GetComponentsInChildren<SkinnedMeshRenderer>(true).Select(r => r.name).FirstOrDefault(n => n.EndsWith("_Body"));
            var body = name == null ? null : Load(go, name);
            if (body == null) return;
            var covered = Covered(body, go.GetComponentsInChildren<SkinnedMeshRenderer>(true)
                .Where(r => !NotCloth.Any(n => r.name.IndexOf(n, StringComparison.OrdinalIgnoreCase) >= 0)).Select(r => Load(go, r.name)), Bone(go, "neck_01").z);
            var m = UnityEngine.Object.Instantiate(body.mesh);
            int gone = 0, all = 0;
            for (int s = 0; s < m.subMeshCount; s++)
            {
                var from = m.GetTriangles(s);
                var keep = new List<int>();
                for (int t = 0; t < from.Length; t += 3)
                    if (!(covered[from[t]] && covered[from[t + 1]] && covered[from[t + 2]])) keep.AddRange(new[] { from[t], from[t + 1], from[t + 2] });
                all += from.Length / 3; gone += (from.Length - keep.Count) / 3;
                m.SetTriangles(keep, s);
            }
            if (gone == 0) { UnityEngine.Object.DestroyImmediate(m); return; }
            body.smr.sharedMesh = Save(m, go, name, folder);
            Debug.Log($"[People] skin under the clothes of {go.name}: {gone} of {all} triangles taken away");
        }

        /// <summary>Which of the skin's points one of the clothes covers, 3 cm or more from its openings.</summary>
        static bool[] Covered(Part body, IEnumerable<Part> clothes, float neck)
        {
            const float Near = 0.025f, Opening = 0.03f;
            var covered = new bool[body.at.Length];
            foreach (var cloth in clothes)
            {
                if (cloth == null) continue;
                var tris = cloth.mesh.triangles;
                var edges = OpenEdges(cloth.at, tris);
                if (edges.Count == 0) continue;
                var box = new Bounds[tris.Length / 3];
                for (int t = 0; t < box.Length; t++)
                {
                    box[t] = new Bounds(cloth.at[tris[t * 3]], Vector3.zero);
                    box[t].Encapsulate(cloth.at[tris[t * 3 + 1]]);
                    box[t].Encapsulate(cloth.at[tris[t * 3 + 2]]);
                    box[t].Expand(Near * 2f);
                }
                for (int i = 0; i < covered.Length; i++)
                {
                    if (covered[i] || body.at[i].z > neck - 0.02f) continue;               // a collar folds over: the skin behind it shows
                    Vector3 p = body.at[i], spot = Vector3.zero;
                    float least = Near * Near;
                    bool found = false;
                    for (int t = 0; t < box.Length; t++)
                    {
                        if (!box[t].Contains(p)) continue;
                        var q = OnTriangle(p, cloth.at[tris[t * 3]], cloth.at[tris[t * 3 + 1]], cloth.at[tris[t * 3 + 2]]);
                        float d = (q - p).sqrMagnitude;
                        if (d < least) { least = d; spot = q; found = true; }
                    }
                    covered[i] = found && edges.All(e => (OnLine(spot, e.a, e.b) - spot).sqrMagnitude > Opening * Opening);
                }
            }
            return covered;
        }

        /// <summary>The rider's skin under sweaters and breeches goes away while they are worn (B1654). The free models say which skin the
        /// shirts, tees and jeans hide, but not these two, so skin came through them on a moving horse. The covered part of each piece
        /// of skin becomes a piece of its own, hidden by what covers it.</summary>
        public static void SplitSkin(GameObject go, RiderAppearance app, string folder)
        {
            string[] clothes = { "Shirt_Sweater", "Pants_Jods" };
            const int Few = 20;                                       // triangles not worth a piece of their own
            var pieces = new List<BodyPiece>();
            float neck = Bone(go, "neck_01").z;
            int gone = 0;
            foreach (var piece in app.bodyPieces)
            {
                var body = Load(go, piece.name);
                if (body == null) { pieces.Add(piece); continue; }
                var by = clothes.Select(c => piece.hiders.Contains(c) ? null : Load(go, c)).Select(c => c == null ? null : Covered(body, new[] { c }, neck)).ToArray();
                var tris = body.mesh.triangles;
                var groups = Enumerable.Range(0, 1 << clothes.Length).Select(_ => new List<int>()).ToArray();
                for (int t = 0; t < tris.Length; t += 3)
                {
                    int g = 0;
                    for (int c = 0; c < clothes.Length; c++)
                        if (by[c] != null && by[c][tris[t]] && by[c][tris[t + 1]] && by[c][tris[t + 2]]) g |= 1 << c;
                    groups[g].AddRange(new[] { tris[t], tris[t + 1], tris[t + 2] });
                }
                for (int g = 1; g < groups.Length; g++)
                    if (groups[g].Count < Few * 3) { groups[0].AddRange(groups[g]); groups[g].Clear(); }
                if (groups[0].Count == tris.Length) { pieces.Add(piece); continue; }
                for (int g = 1; g < groups.Length; g++)
                {
                    if (groups[g].Count == 0) continue;
                    var part = UnityEngine.Object.Instantiate(body.smr.gameObject, body.smr.transform.parent);
                    part.name = piece.name + "_" + g;
                    part.GetComponent<SkinnedMeshRenderer>().sharedMesh = Save(Only(body.mesh, groups[g]), go, part.name, folder);
                    pieces.Add(new BodyPiece { name = part.name, hiders = piece.hiders.Concat(clothes.Where((_, c) => (g >> c & 1) == 1)).ToArray() });
                    gone += groups[g].Count / 3;
                }
                if (groups[0].Count == 0) { UnityEngine.Object.DestroyImmediate(body.smr.gameObject); continue; }
                var rest = UnityEngine.Object.Instantiate(body.mesh);     // the face's shapes stay with it
                rest.subMeshCount = 1;
                rest.SetTriangles(groups[0], 0);
                body.smr.sharedMesh = Save(rest, go, piece.name, folder);
                pieces.Add(piece);
            }
            app.bodyPieces = pieces.ToArray();
            Debug.Log($"[People] skin under sweaters and breeches of {go.name}: {gone} triangles, {pieces.Count} pieces of skin");
        }

        /// <summary>A mesh of these triangles and only the points they use.</summary>
        static Mesh Only(Mesh from, List<int> tris)
        {
            var used = tris.Distinct().ToArray();
            var to = new Dictionary<int, int>();
            for (int i = 0; i < used.Length; i++) to[used[i]] = i;
            T[] Pick<T>(T[] all) => all == null || all.Length == 0 ? new T[0] : used.Select(i => all[i]).ToArray();
            var m = new Mesh { vertices = Pick(from.vertices), normals = Pick(from.normals), tangents = Pick(from.tangents), uv = Pick(from.uv) };
            m.boneWeights = Pick(from.boneWeights);
            m.bindposes = from.bindposes;
            m.SetTriangles(tris.Select(i => to[i]).ToArray(), 0);
            return m;
        }

        static readonly string[] ArmBones = { "arm", "hand", "thumb", "index", "middle", "ring", "pinky" };

        static bool[] OnArm(Part p)
        {
            var arm = p.smr.bones.Select(b => b != null && ArmBones.Any(n => b.name.IndexOf(n, StringComparison.OrdinalIgnoreCase) >= 0)).ToArray();
            return p.mesh.boneWeights.Select(w => arm[w.boneIndex0]).ToArray();
        }

        /// <summary>A separate shirt or sweater hangs over the pants all the way round: long enough to close the bare gap above the
        /// waistband, and about 1 cm outside the pants, which came through the hem (B1641).</summary>
        static void Hem(GameObject go, string folder)
        {
            string Named(params string[] any) => go.GetComponentsInChildren<SkinnedMeshRenderer>(true).Select(r => r.name)
                .FirstOrDefault(n => any.Any(a => n.IndexOf(a, StringComparison.OrdinalIgnoreCase) >= 0));
            string shirtName = Named("shirt", "sweater", "_top"), pantsName = Named("pants", "_bottom"), bodyName = Named("_Body");
            if (shirtName == null || pantsName == null || bodyName == null) return;
            Part shirt = Load(go, shirtName), pants = Load(go, pantsName), body = Load(go, bodyName);
            // A little looser, so shoulder blades and collarbones stay under it; Ray's polo covers them already, and lost its buttons.
            if (shirtName.IndexOf("polo", StringComparison.OrdinalIgnoreCase) < 0) Move(shirt.at, shirt.up, (p, d) => d * 0.005f);
            const int Sides = 24;
            float waist = pants.at.Max(p => p.z);
            var band = pants.at.Where(p => p.z > waist - 0.08f).ToArray();
            float mid = (band.Min(p => p.y) + band.Max(p => p.y)) * 0.5f;

            List<Vector3> Faces(Part p, Func<int, bool> use)
            {
                var tris = p.mesh.triangles;
                var list = new List<Vector3>();
                for (int t = 0; t < tris.Length; t += 3)
                    if (use(tris[t]) && use(tris[t + 1]) && use(tris[t + 2])) { list.Add(p.at[tris[t]]); list.Add(p.at[tris[t + 1]]); list.Add(p.at[tris[t + 2]]); }
                return list;
            }
            var skinArm = OnArm(body);
            var skin = Faces(body, i => !skinArm[i] && body.at[i].z > waist - 0.25f && body.at[i].z < waist + 0.3f);
            var cloth = Faces(pants, i => true);

            // How far out from the middle of the waist a surface reaches at this height, in this direction; 0 where there is none.
            float Reach(List<Vector3> f, float z, Vector2 dir)
            {
                var o = new Vector3(0f, mid, z);
                var d = new Vector3(dir.x, dir.y, 0f);
                float far = 0f;
                for (int t = 0; t < f.Count; t += 3)
                {
                    Vector3 a = f[t], b = f[t + 1], c = f[t + 2];
                    if ((a.z < z && b.z < z && c.z < z) || (a.z > z && b.z > z && c.z > z)) continue;
                    Vector3 e1 = b - a, e2 = c - a, h = Vector3.Cross(d, e2);
                    float det = Vector3.Dot(e1, h);
                    if (Mathf.Abs(det) < 1e-12f) continue;
                    Vector3 s = o - a, q = Vector3.Cross(s, e1);
                    float u = Vector3.Dot(s, h) / det, v = Vector3.Dot(d, q) / det, r = Vector3.Dot(e2, q) / det;
                    if (u >= -1e-5f && v >= -1e-5f && u + v <= 1.00001f && r > far && r < 0.35f) far = r;
                }
                return far;
            }

            // The lowest the waistband dips, and the highest the shirt's hem rises, going round the body.
            var sleeve = OnArm(shirt);
            float rim = float.MaxValue, hem = float.MinValue;
            for (int k = 0; k < Sides; k++)
            {
                float a = k * 2f * Mathf.PI / Sides;
                var dir = new Vector2(Mathf.Sin(a), -Mathf.Cos(a));
                float z = waist - 0.005f;
                while (z > waist - 0.12f && Reach(cloth, z, dir) <= 0f) z -= 0.005f;
                rim = Mathf.Min(rim, z);
                float low = float.MaxValue;
                for (int i = 0; i < shirt.at.Length; i++)
                    if (!sleeve[i] && Vector2.Angle(dir, new Vector2(shirt.at[i].x, shirt.at[i].y - mid)) < 17f) low = Mathf.Min(low, shirt.at[i].z);
                if (low < float.MaxValue) hem = Mathf.Max(hem, low);
            }
            float drop = Mathf.Clamp(hem - (rim - 0.035f), 0f, 0.09f), most = 0f;
            int moved = 0;
            var at = (Vector3[])shirt.at.Clone();
            for (int i = 0; i < at.Length; i++)
            {
                if (sleeve[i] || at[i].z > Mathf.Max(hem, rim) + 0.16f) continue;
                Vector3 p = at[i];
                p.z -= drop * Mathf.Clamp01((hem + 0.12f - p.z) / 0.12f);
                var flat = new Vector2(p.x, p.y - mid);
                float r = flat.magnitude;
                if (r < 1e-4f) continue;
                flat /= r;
                float to = r, over = Mathf.Clamp01((waist + 0.04f - p.z) / 0.04f);
                float under = drop > 0f ? Reach(skin, p.z, flat) : 0f;
                if (under > 0f) to = Mathf.Max(to, under + 0.009f);
                if (over > 0f)
                {
                    float z = Mathf.Min(p.z, waist - 0.004f), reach = 0f;
                    foreach (float dz in new[] { -0.02f, -0.01f, 0f, 0.008f }) reach = Mathf.Max(reach, Reach(cloth, z + dz, flat));
                    if (reach > 0f && to < reach + 0.011f) to = Mathf.Lerp(to, reach + 0.011f, over);
                }
                if (to > r + 1e-5f) { moved++; most = Mathf.Max(most, to - r); }
                at[i] = new Vector3(flat.x * to, mid + flat.y * to, p.z);
            }
            var m = UnityEngine.Object.Instantiate(shirt.mesh);
            m.vertices = at.Select(shirt.Back).ToArray();
            shirt.smr.sharedMesh = Save(m, go, shirtName, folder);
            Debug.Log($"[People] shirt hem of {go.name}: {drop * 100f:0.0} cm longer, {moved} points out over the pants, at most {most * 100f:0.0} cm");
        }

        /// <summary>The edges only one triangle has: where the cloth ends.</summary>
        static List<(Vector3 a, Vector3 b)> OpenEdges(Vector3[] at, int[] tris)
        {
            var id = Weld(at);
            var seen = new Dictionary<(int, int), (int count, int a, int b)>();
            for (int t = 0; t < tris.Length; t += 3)
                for (int k = 0; k < 3; k++)
                {
                    int a = tris[t + k], b = tris[t + (k + 1) % 3];
                    if (id[a] == id[b]) continue;
                    var key = (Mathf.Min(id[a], id[b]), Mathf.Max(id[a], id[b]));
                    seen[key] = seen.TryGetValue(key, out var was) ? (was.count + 1, a, b) : (1, a, b);
                }
            return seen.Values.Where(e => e.count == 1).Select(e => (at[e.a], at[e.b])).ToList();
        }

        static Vector3 OnLine(Vector3 p, Vector3 a, Vector3 b)
        {
            Vector3 ab = b - a;
            return a + ab * Mathf.Clamp01(Vector3.Dot(p - a, ab) / Mathf.Max(ab.sqrMagnitude, 1e-12f));
        }

        /// <summary>The spot of a triangle closest to p.</summary>
        static Vector3 OnTriangle(Vector3 p, Vector3 a, Vector3 b, Vector3 c)
        {
            Vector3 n = Vector3.Cross(b - a, c - a);
            if (n.sqrMagnitude > 1e-16f)
            {
                Vector3 q = p - n * (Vector3.Dot(p - a, n) / n.sqrMagnitude);
                if (Vector3.Dot(Vector3.Cross(b - a, q - a), n) >= 0f && Vector3.Dot(Vector3.Cross(c - b, q - b), n) >= 0f && Vector3.Dot(Vector3.Cross(a - c, q - c), n) >= 0f) return q;
            }
            Vector3 best = OnLine(p, a, b);
            foreach (var q in new[] { OnLine(p, b, c), OnLine(p, c, a) })
                if ((q - p).sqrMagnitude < (best - p).sqrMagnitude) best = q;
            return best;
        }
    }
}
