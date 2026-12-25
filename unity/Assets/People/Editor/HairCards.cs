using System.Collections.Generic;
using UnityEditor;
using UnityEngine;
using UnityEngine.Rendering;

namespace People.EditorTools
{
    /// <summary>
    /// Strand cards on the named townsfolk's hair (B1450, user: "Cityfolk looks odd"). Their MakeHuman hair is a few
    /// solid shells, so its outline read as a smooth hood. At prefab build time this adds a second skinned mesh of
    /// small alpha-cut strand cards, made from each hairstyle's own shape and skinned to the same bones:
    /// - surface cards lying on the shell a few millimetres out, running down the hair and flaring a little at their ends,
    ///   so the outline breaks into locks everywhere;
    /// - tip cards carrying on from the shell's lower edges, so the ends hang as loose strands.
    /// The strands come from Art/Textures/Town_HairCards_col.png (Tools/people/hair_card_strands.py), tinted with
    /// the hair's own color. About 1,500 vertices a person, no extra texture per person.
    /// </summary>
    public static class HairCards
    {
        public const string StrandMap = "Town_HairCards_col.png";
        const float SurfaceDensity = 1800f;     // cards per square metre of hair shell
        const int MaxSurface = 180, MaxTips = 90, MaxCrown = 110;

        public static void Add(GameObject go, string genDir, string artDir)
        {
            SkinnedMeshRenderer hair = null;
            Material hairMat = null;
            foreach (var smr in go.GetComponentsInChildren<SkinnedMeshRenderer>(true))
                foreach (var m in smr.sharedMaterials)
                    if (m != null && m.name.EndsWith("_Hair")) { hair = smr; hairMat = m; }
            if (hair == null || hair.sharedMesh == null) { Debug.LogWarning($"[People] hair cards: no hair mesh on {go.name}"); return; }
            var src = hair.sharedMesh;
            var v = src.vertices;
            var n = src.normals;
            var bw = src.boneWeights;
            var tris = src.triangles;
            if (v.Length == 0 || bw.Length != v.Length || n.Length != v.Length) { Debug.LogWarning($"[People] hair cards: unreadable hair on {go.name}"); return; }
            // Down the head, in the mesh's own space (the prefab stands in its bind pose here).
            Vector3 down = hair.transform.InverseTransformDirection(Vector3.down).normalized;
            // The face side (prefabs face +z): no locks over the forehead and eyes.
            Vector3 front = hair.transform.InverseTransformDirection(go.transform.forward).normalized;
            float unit = hair.transform.lossyScale.y > 1e-5f ? 1f / hair.transform.lossyScale.y : 1f;   // metres -> mesh units
            var rnd = new System.Random(go.name.GetHashCode());
            float R() => (float)rnd.NextDouble();

            var pos = new List<Vector3>(); var nor = new List<Vector3>(); var uv = new List<Vector2>();
            var wts = new List<BoneWeight>(); var idx = new List<int>();

            void Card(Vector3 root, Vector3 along, Vector3 side, Vector3 normal, float len, float wid, float flare, BoneWeight w)
            {
                int col = rnd.Next(4);
                float u0 = col * 0.25f + 0.01f, u1 = (col + 1) * 0.25f - 0.01f;
                int b = pos.Count;
                for (int s = 0; s <= 2; s++)
                {
                    float t = s / 2f;
                    Vector3 c = root + along * (len * t) + normal * (flare * t * t);
                    pos.Add(c - side * (wid * 0.5f)); pos.Add(c + side * (wid * 0.5f));
                    nor.Add(normal); nor.Add(normal);
                    uv.Add(new Vector2(u0, 1f - t)); uv.Add(new Vector2(u1, 1f - t));
                    wts.Add(w); wts.Add(w);
                }
                for (int s = 0; s < 2; s++)
                {
                    int a = b + s * 2;
                    idx.Add(a); idx.Add(a + 2); idx.Add(a + 1);
                    idx.Add(a + 1); idx.Add(a + 2); idx.Add(a + 3);
                }
            }

            Vector3 mean = Vector3.zero, top = v[0];
            foreach (var p0 in v) { mean += p0; if (Vector3.Dot(p0 - top, -down) > 0f) top = p0; }
            mean /= v.Length;

            // Surface cards, spread by area.
            int tc = tris.Length / 3;
            var area = new float[tc];
            float total = 0f;
            for (int i = 0; i < tc; i++)
            {
                Vector3 a = v[tris[i * 3]], b = v[tris[i * 3 + 1]], c = v[tris[i * 3 + 2]];
                total += area[i] = Vector3.Cross(b - a, c - a).magnitude * 0.5f;
                area[i] = total;
            }
            float m2 = total / (unit * unit);
            int surface = Mathf.Clamp(Mathf.RoundToInt(m2 * SurfaceDensity * 0.5f), 40, MaxSurface);   // shells are doubled: half
            for (int k = 0, tries = 0; k < surface && tries < surface * 6; tries++)
            {
                float pick = R() * total;
                int lo = 0, hi = tc - 1;
                while (lo < hi) { int mid = (lo + hi) / 2; if (area[mid] < pick) lo = mid + 1; else hi = mid; }
                int i0 = tris[lo * 3], i1 = tris[lo * 3 + 1], i2 = tris[lo * 3 + 2];
                float r1 = R(), r2 = R();
                if (r1 + r2 > 1f) { r1 = 1f - r1; r2 = 1f - r2; }
                Vector3 p = v[i0] + (v[i1] - v[i0]) * r1 + (v[i2] - v[i0]) * r2;
                Vector3 nn = (n[i0] + (n[i1] - n[i0]) * r1 + (n[i2] - n[i0]) * r2).normalized;
                // Only the sides and back of the hair, where it falls: not the crown (facing up) and not the face side.
                if (Vector3.Dot(nn, -down) > 0.3f || Vector3.Dot(nn, front) > 0.25f) continue;
                Vector3 along = down - nn * Vector3.Dot(down, nn);
                if (along.sqrMagnitude < 0.3f) continue;
                along.Normalize();
                along = Quaternion.AngleAxis((R() - 0.5f) * 16f, nn) * along;
                Vector3 side = Vector3.Cross(nn, along).normalized;
                int near = r1 > 0.5f ? i1 : r2 > 0.5f ? i2 : i0;
                Card(p + nn * (0.002f + 0.002f * R()) * unit, along, side, nn,
                     (0.04f + 0.04f * R()) * unit, (0.008f + 0.006f * R()) * unit, (0.001f + 0.002f * R()) * unit, bw[near]);
                k++;
            }

            // Crown cards (B1450, second pass): lying flat on the top of the head and combed away from its highest
            // point, down toward the sides and back, so the smooth top breaks into locks. None run toward the face.
            int crown = 0, crownMax = Mathf.Clamp(surface / 2, 30, MaxCrown);
            for (int tries = 0; crown < crownMax && tries < crownMax * 8; tries++)
            {
                float pick = R() * total;
                int lo = 0, hi = tc - 1;
                while (lo < hi) { int mid = (lo + hi) / 2; if (area[mid] < pick) lo = mid + 1; else hi = mid; }
                int i0 = tris[lo * 3], i1 = tris[lo * 3 + 1], i2 = tris[lo * 3 + 2];
                float r1 = R(), r2 = R();
                if (r1 + r2 > 1f) { r1 = 1f - r1; r2 = 1f - r2; }
                Vector3 p = v[i0] + (v[i1] - v[i0]) * r1 + (v[i2] - v[i0]) * r2;
                Vector3 nn = (n[i0] + (n[i1] - n[i0]) * r1 + (n[i2] - n[i0]) * r2).normalized;
                if (Vector3.Dot(nn, -down) <= 0.3f) continue;                  // the top only (the sides have their cards)
                Vector3 away = p - top;
                away -= nn * Vector3.Dot(away, nn);
                if (away.magnitude < 0.015f * unit) continue;                  // not right at the whorl
                Vector3 along = (away.normalized + (down - nn * Vector3.Dot(down, nn)) * 0.5f).normalized;
                if (Vector3.Dot(along, front) > 0.4f) continue;                // nothing combed over the forehead
                along = Quaternion.AngleAxis((R() - 0.5f) * 14f, nn) * along;
                Vector3 side = Vector3.Cross(nn, along).normalized;
                int near = r1 > 0.5f ? i1 : r2 > 0.5f ? i2 : i0;
                Card(p + nn * (0.0015f + 0.0015f * R()) * unit, along, side, nn,
                     (0.04f + 0.03f * R()) * unit, (0.008f + 0.006f * R()) * unit, 0f, bw[near]);
                crown++;
            }

            // Tip cards from the lower open edges of the shell (welded by position, so UV seams don't count as edges).
            var key = new Dictionary<Vector3Int, int>();
            var weld = new int[v.Length];
            for (int i = 0; i < v.Length; i++)
            {
                var q = new Vector3Int(Mathf.RoundToInt(v[i].x * 1e4f / unit), Mathf.RoundToInt(v[i].y * 1e4f / unit), Mathf.RoundToInt(v[i].z * 1e4f / unit));
                if (!key.TryGetValue(q, out weld[i])) { weld[i] = i; key[q] = i; }
            }
            var edges = new Dictionary<long, (int a, int b, int third, int count)>();
            for (int t = 0; t < tc; t++)
                for (int e = 0; e < 3; e++)
                {
                    int a = weld[tris[t * 3 + e]], b = weld[tris[t * 3 + (e + 1) % 3]], c = weld[tris[t * 3 + (e + 2) % 3]];
                    long k = a < b ? ((long)a << 32) | (uint)b : ((long)b << 32) | (uint)a;
                    edges[k] = edges.TryGetValue(k, out var x) ? (x.a, x.b, x.third, x.count + 1) : (a, b, c, 1);
                }
            var open = new List<(int a, int b, int c)>();
            foreach (var x in edges.Values) if (x.count == 1) open.Add((x.a, x.b, x.third));
            int tips = 0;
            float step = 0.016f * unit;
            foreach (var (a, b, c) in open)
            {
                Vector3 ea = v[a], eb = v[b], dir = eb - ea;
                float elen = dir.magnitude;
                if (elen < 1e-6f) continue;
                dir /= elen;
                Vector3 mid = (ea + eb) * 0.5f, inward = v[c] - mid;
                Vector3 outward = -(inward - dir * Vector3.Dot(inward, dir)).normalized;
                if (Vector3.Dot(outward, down) < 0.7f) continue;             // only edges where the hair ends, hanging down
                if (Vector3.Dot(mid - mean, down) < 0f) continue;            // and below the middle of the hair: no tufts on the crown
                Vector3 nn = ((n[a] + n[b]) * 0.5f).normalized;
                if (Vector3.Dot(nn, front) > 0.25f) continue;                 // no fringe over the eyes
                int count = Mathf.Max(1, Mathf.RoundToInt(elen / step));
                for (int s = 0; s < count && tips < MaxTips; s++, tips++)
                {
                    Vector3 p = Vector3.Lerp(ea, eb, (s + R()) / count);
                    Vector3 along = (outward * 0.3f + down * 0.7f).normalized;
                    Vector3 side = Vector3.Cross(nn, along).normalized;
                    Card(p - along * 0.015f * unit, along, side, nn,
                         (0.03f + 0.025f * R()) * unit, (0.009f + 0.006f * R()) * unit, 0.001f * unit, bw[R() < 0.5f ? a : b]);
                }
            }

            var mesh = new Mesh { name = go.name + "_HairCards" };
            mesh.SetVertices(pos); mesh.SetNormals(nor); mesh.SetUVs(0, uv);
            mesh.boneWeights = wts.ToArray();
            mesh.bindposes = src.bindposes;
            mesh.SetTriangles(idx, 0);
            mesh.RecalculateBounds();
            if (!AssetDatabase.IsValidFolder(genDir + "/HairCards")) AssetDatabase.CreateFolder(genDir, "HairCards");
            AssetDatabase.CreateAsset(mesh, $"{genDir}/HairCards/{go.name}.asset");

            var mat = new Material(hairMat) { name = hairMat.name + "_Cards" };
            var strands = AssetDatabase.LoadAssetAtPath<Texture2D>($"{artDir}/Textures/{StrandMap}");
            if (strands != null) mat.SetTexture("_BaseMap", strands);
            mat.SetFloat("_Cull", (float)CullMode.Off);
            AssetDatabase.CreateAsset(mat, $"{genDir}/HairCards/{go.name}_mat.mat");

            var obj = new GameObject("HairCards");
            obj.transform.SetParent(hair.transform.parent, false);
            obj.transform.localPosition = hair.transform.localPosition;
            obj.transform.localRotation = hair.transform.localRotation;
            obj.transform.localScale = hair.transform.localScale;
            var r = obj.AddComponent<SkinnedMeshRenderer>();
            r.sharedMesh = mesh;
            r.bones = hair.bones;
            r.rootBone = hair.rootBone;
            r.sharedMaterial = mat;
            r.quality = hair.quality;
            r.updateWhenOffscreen = false;
            var bounds = hair.localBounds;
            bounds.Expand(0.3f * unit);
            r.localBounds = bounds;
            r.shadowCastingMode = ShadowCastingMode.Off;
            Debug.Log($"[People] hair cards on {go.name}: {surface} on the shell, {crown} on the crown, {tips} at the ends, {pos.Count} vertices");
        }
    }
}
