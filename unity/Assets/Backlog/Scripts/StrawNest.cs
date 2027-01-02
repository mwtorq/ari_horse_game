using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Backlog
{
    /// <summary>
    /// The straw a horse pushes up around itself when it lies down in a bedded stall (B1984): a low uneven bank against its
    /// body and legs with loose straws across it, so it lies in the straw and not on top of it, darker where its
    /// body and legs keep the light off the straw (the barn's lamps cast no shadows). Shaped once from
    /// where the bones come to rest, over the stall's own bed, and raised as the horse settles. It is there only while
    /// the horse lies, and only where the ground under it is a straw bed. Tried out in Blender first
    /// (Tools/blender/breed_preview.py, nest()).
    /// </summary>
    public class StrawNest
    {
        const int Along = 44, Across = 30, Loose = 90;

        struct Limb { public Vector2 a, b; public float r, up, far; }

        GameObject go;
        Mesh mesh, shade;
        Vector3[] bed, shown;       // on the bed, and as drawn now
        Vector3[] under;            // the shade, on the bank
        Color32[] dark;
        float[] darkness;
        float[] lift;
        float drawn = -1f;
        static readonly RaycastHit[] hits = new RaycastHit[16];

        /// <summary>The nest of a horse lying as it is now, or null where there is no straw under it. legs: the bones of
        /// the left and right front legs from the elbow down, then the left and right hind legs from the stifle.</summary>
        public static StrawNest Make(Transform[][] legs, float size)
        {
            Vector3 chest = (legs[0][0].position + legs[1][0].position) * 0.5f, rump = (legs[2][0].position + legs[3][0].position) * 0.5f;
            Vector3 mid = (chest + rump) * 0.5f;
            var ground = Bed(mid, out Material straw);
            if (ground == null) return null;
            var nest = new StrawNest();
            nest.Shape(chest, rump, legs, size, ground, straw);
            return nest;
        }

        /// <summary>The straw bed under a point, past the horse itself, or null.</summary>
        static Collider Bed(Vector3 at, out Material straw)
        {
            straw = null;
            int n = Physics.RaycastNonAlloc(at + Vector3.up * 0.4f, Vector3.down, hits, 2f, ~0, QueryTriggerInteraction.Ignore), best = -1;
            for (int i = 0; i < n; i++)
                if ((best < 0 || hits[i].distance < hits[best].distance) && !RanchHorse.Alive(hits[i].collider)) best = i;
            if (best < 0) return null;
            var from = hits[best].collider;
            var mr = from.GetComponent<MeshRenderer>();
            if (mr == null) mr = from.GetComponentInParent<MeshRenderer>();
            if (mr == null) return null;
            foreach (var m in mr.sharedMaterials)
                if (m != null && m.name.StartsWith("straw_bed")) { straw = m; return from; }
            return null;
        }

        static float Off(Vector2 p, in Limb l)
        {
            Vector2 d = l.b - l.a;
            float t = Mathf.Clamp01(Vector2.Dot(p - l.a, d) / Mathf.Max(1e-6f, d.sqrMagnitude));
            return (p - l.a - d * t).magnitude - l.r;
        }

        static float Soft(float t) { t = Mathf.Clamp01(t); return t * t * (3f - 2f * t); }

        static float Rise(Vector2 p, List<Limb> limbs, float size)
        {
            float vary = 0.65f + 0.5f * Mathf.Sin(p.x * 9.1f + 1.3f * Mathf.Sin(p.y * 7.7f)) * Mathf.Sin(p.y * 8.3f + 2f) + 0.35f * Mathf.Sin(p.x * 23f + p.y * 17f);
            float h = 0f, most = 1f;
            for (int i = 0; i < limbs.Count; i++)
            {
                var l = limbs[i];
                float d = Off(p, l);
                h = Mathf.Max(h, l.up * Mathf.Max(0.25f, vary) * Soft((d + 0.1f * size) / (0.1f * size)) * (1f - Soft(d / l.far)));
                if (i > 0) most = Mathf.Min(most, 0.028f * size + Mathf.Max(0f, d) * 0.9f);      // a leg lies on the straw, never under it
            }
            return Mathf.Min(h, most);
        }

        /// <summary>How dark the straw is at a spot: 1 right under it, fading out a hand or two from its side.</summary>
        static float Dark(Vector2 p, List<Limb> limbs, float size)
        {
            float light = 1f;
            for (int i = 0; i < limbs.Count; i++)
            {
                float d = Off(p, limbs[i]);
                light *= i == 0 ? 1f - 0.62f * (1f - Soft((d + 0.12f * size) / (0.36f * size))) : 1f - 0.42f * (1f - Soft((d + 0.01f * size) / (0.10f * size)));
            }
            return Mathf.Min(0.78f, 1f - light);
        }

        void Shape(Vector3 chest, Vector3 rump, Transform[][] legs, float size, Collider ground, Material straw)
        {
            Vector2 Flat(Vector3 v) => new Vector2(v.x, v.z);
            var limbs = new List<Limb> { new Limb { a = Flat(chest), b = Flat(rump), r = 0.31f * size, up = 0.085f * size, far = 0.3f * size } };
            foreach (var leg in legs)
                for (int i = 0; i + 1 < leg.Length; i++)
                    limbs.Add(new Limb { a = Flat(leg[i].position), b = Flat(leg[i + 1].position), r = 0.045f * size, up = 0.04f * size, far = 0.13f * size });
            Vector2 mid = (limbs[0].a + limbs[0].b) * 0.5f, along = (limbs[0].b - limbs[0].a).normalized, across = new Vector2(-along.y, along.x);
            float half = (limbs[0].b - limbs[0].a).magnitude * 0.5f + 0.85f * size, wide = 0.95f * size, top = chest.y + 0.6f;

            var at = new List<Vector3>();
            var up = new List<float>();
            var uv = new List<Vector2>();
            var tris = new List<int>();
            bool On(Vector2 p, out float y)
            {
                bool hit = ground.Raycast(new Ray(new Vector3(p.x, top, p.y), Vector3.down), out RaycastHit h, 2.5f);
                y = hit ? h.point.y : 0f;
                return hit && Mathf.Abs(y - chest.y) < 0.7f;
            }
            var index = new int[(Along + 1) * (Across + 1)];
            var high = new float[index.Length];
            under = new Vector3[index.Length];
            darkness = new float[index.Length];
            dark = new Color32[index.Length];
            var spot = new Vector2[index.Length];
            var shadeTris = new List<int>();
            for (int i = 0; i <= Along; i++)
                for (int j = 0; j <= Across; j++)
                {
                    Vector2 p = mid + along * (half * (2f * i / Along - 1f)) + across * (wide * (2f * j / Across - 1f));
                    int k = i * (Across + 1) + j;
                    high[k] = Rise(p, limbs, size);
                    index[k] = at.Count;
                    bool held = On(p, out float y);
                    if (!held) { high[k] = -1f; y = chest.y - 1f; }
                    // Its edge goes down under the bed, so no rim shows.
                    at.Add(new Vector3(p.x, y - 0.034f, p.y));
                    up.Add(high[k] < 0.002f ? 0f : high[k] + 0.03f);
                    uv.Add(new Vector2(p.x + 0.3f, p.y));
                    bool rim = i == 0 || j == 0 || i == Along || j == Across;
                    darkness[k] = held && !rim ? Dark(p, limbs, size) : 0f;
                    under[k] = new Vector3(p.x, y, p.y);
                    spot[k] = new Vector2(0.5f, 0.5f);      // the middle of the shader's soft spot: all there
                }
            for (int i = 0; i < Along; i++)
                for (int j = 0; j < Across; j++)
                {
                    int a = i * (Across + 1) + j, b = a + Across + 1;
                    float least = Mathf.Min(Mathf.Min(high[a], high[a + 1]), Mathf.Min(high[b], high[b + 1]));
                    float most = Mathf.Max(Mathf.Max(high[a], high[a + 1]), Mathf.Max(high[b], high[b + 1]));
                    if (least < 0f) continue;
                    if (darkness[a] + darkness[a + 1] + darkness[b] + darkness[b + 1] > 0.01f)
                    {
                        shadeTris.Add(a); shadeTris.Add(a + 1); shadeTris.Add(b + 1);
                        shadeTris.Add(a); shadeTris.Add(b + 1); shadeTris.Add(b);
                    }
                    if (most <= 0.002f) continue;
                    tris.Add(index[a]); tris.Add(index[a + 1]); tris.Add(index[b + 1]);
                    tris.Add(index[a]); tris.Add(index[b + 1]); tris.Add(index[b]);
                }
            if (tris.Count == 0) return;

            // Loose straws across the bank, in a middling tone of the bed (its palest straw stood out like white sticks, build 3769); the same for the same horse place, so a still can be taken twice.
            var rnd = new System.Random(7);
            float Any(float lo, float hi) => lo + (hi - lo) * (float)rnd.NextDouble();
            for (int made = 0, tries = 0; made < Loose && tries < 2000; tries++)
            {
                Vector2 p = mid + along * Any(-half, half) + across * Any(-wide, wide);
                float h = Rise(p, limbs, size);
                if (h < 0.02f * size || !On(p, out float y)) continue;
                float turn = Any(0f, 6.28f), reach = Any(0.05f, 0.11f), tip = Any(-0.01f, 0.045f);
                Vector3 d = new Vector3(Mathf.Cos(turn), 0f, Mathf.Sin(turn)), w = new Vector3(-d.z, 0f, d.x) * 0.0022f, c = new Vector3(p.x, y - 0.034f, p.y);
                int k = at.Count;
                at.Add(c - d * reach + w); at.Add(c - d * reach - w);
                at.Add(c + d * reach + Vector3.up * tip - w); at.Add(c + d * reach + Vector3.up * tip + w);
                for (int q = 0; q < 4; q++) { up.Add(h + 0.038f); uv.Add(new Vector2(0.064f + 0.003f * (q % 2), 0.5654f)); }
                // Wound to face up: w lies to the left of d seen from above.
                tris.Add(k); tris.Add(k + 3); tris.Add(k + 2);
                tris.Add(k); tris.Add(k + 2); tris.Add(k + 1);
                made++;
            }

            bed = at.ToArray();
            lift = up.ToArray();
            shown = new Vector3[bed.Length];
            mesh = new Mesh { name = "Straw nest" };
            go = new GameObject("Straw around a lying horse");
            go.AddComponent<MeshFilter>().sharedMesh = mesh;
            go.AddComponent<MeshRenderer>().sharedMaterial = straw;
            var soft = StallShade.Paint();
            if (soft != null)
            {
                shade = new Mesh { name = "Shade under a lying horse" };
                var sg = new GameObject("Shade under a lying horse");
                sg.transform.SetParent(go.transform, false);
                sg.AddComponent<MeshFilter>().sharedMesh = shade;
                var sr = sg.AddComponent<MeshRenderer>();
                sr.sharedMaterial = soft;
                sr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            }
            Raise(1f);
            if (shade != null)
            {
                shade.uv = spot;
                shade.SetTriangles(shadeTris, 0);
                shade.RecalculateBounds();
            }
            mesh.SetUVs(0, uv);
            mesh.SetTriangles(tris, 0);
            mesh.RecalculateNormals();
            mesh.RecalculateTangents();
            mesh.RecalculateBounds();
        }

        /// <summary>0 level with the bed, 1 pushed all the way up.</summary>
        public void Raise(float w)
        {
            if (mesh == null || Mathf.Abs(w - drawn) < 0.01f) return;
            drawn = w;
            for (int i = 0; i < bed.Length; i++) shown[i] = new Vector3(bed[i].x, bed[i].y + lift[i] * w, bed[i].z);
            mesh.vertices = shown;
            if (shade == null) return;
            // The first points of the bank are the same grid: the shade lies on whichever is higher, the bank or the bed.
            var on = new Vector3[under.Length];
            for (int i = 0; i < on.Length; i++)
            {
                on[i] = new Vector3(under[i].x, Mathf.Max(under[i].y, shown[i].y) + 0.006f, under[i].z);
                dark[i] = new Color32(255, 255, 255, (byte)(255f * darkness[i] * (0.4f + 0.6f * w)));
            }
            shade.vertices = on;
            shade.colors32 = dark;
        }

        /// <summary>For a still: gone when the horse is.</summary>
        public void KeepWith(Transform horse) { if (go != null) go.transform.SetParent(horse, true); }

        public void Clear()
        {
            if (go != null) { if (Application.isPlaying) Object.Destroy(go); else Object.DestroyImmediate(go); }
            if (mesh != null) { if (Application.isPlaying) Object.Destroy(mesh); else Object.DestroyImmediate(mesh); }
            if (shade != null) { if (Application.isPlaying) Object.Destroy(shade); else Object.DestroyImmediate(shade); }
            go = null;
            mesh = shade = null;
        }
    }
}
