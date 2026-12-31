using System;
using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

namespace World.EditorTools
{
    /// <summary>
    /// The rock bluffs that close the city in on the north and east (B1556). The land climbs up to 200 m in the last
    /// 30 m before the edge of the map there; as plain ground that was one smooth gray wall with its paint pulled into
    /// streaks, plain to see from the Observation Tower. This lays a rock face over it, built from the ground's own
    /// heights: beds of stone with upright faces and ledges, broken up by buttresses and gullies. It always covers the
    /// ground behind it, and where the climb is small it sinks away into the slope.
    /// </summary>
    public static partial class WorldBuilder
    {
        const float BluffFrom = 2420f;              // along both edges, from here to the corner of the map
        const float BluffDeep = 46f;                // how far in from the edge the climb is looked at
        const float BluffStep = 4f;
        const int BluffRows = 4;                    // points up one bed of stone

        /// <summary>Where the two climbs meet in the corner of the map they added up to a 290 m spike. The corner takes the
        /// higher of the two instead. Changes the height raster, before any ground is made from it.</summary>
        static void SoftenCorner()
        {
            float cell = meta.tile / (meta.heightRes - 1);
            int deep = Mathf.RoundToInt(BluffDeep / cell), first = N - 1 - deep;
            var made = new ushort[(deep + 1) * (deep + 1)];
            for (int r = 0; r <= deep; r++)
                for (int c = 0; c <= deep; c++)
                    made[r * (deep + 1) + c] = Math.Max(hq[(first + r) * N + first], hq[first * N + first + c]);
            for (int r = 0; r <= deep; r++)
                for (int c = 0; c <= deep; c++) hq[(first + r) * N + first + c] = made[r * (deep + 1) + c];
        }

        class BluffFace { public int columns, rows; public Vector3[] pos, nor; public Vector2[] uv; }

        /// <summary>From 0, no bluff, to 1 where the land climbs steeply at this edge.</summary>
        static float BluffShare(bool north, float t)
        {
            float low = float.MaxValue, high = float.MinValue;
            for (float d = 0f; d <= BluffDeep; d += 2f)
            {
                float y = north ? GroundAt(t, meta.half - d) : GroundAt(meta.half - d, t);
                low = Mathf.Min(low, y);
                high = Mathf.Max(high, y);
            }
            return Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(12f, 30f, high - low)) * Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(BluffFrom, BluffFrom + 110f, t));
        }

        /// <summary>True where the rock face stands in front of the ground.</summary>
        static bool UnderBluff(float x, float z)
        {
            float h = meta.half;
            return (h - z < 34f && x > BluffFrom && BluffShare(true, x) > 0.05f) || (h - x < 34f && z > BluffFrom && BluffShare(false, z) > 0.05f);
        }

        static BluffFace MakeBluff(bool north)
        {
            float half = meta.half, seed = north ? 11.3f : 57.9f;
            // the beds of stone, bottom to top: the same all along, so the ledges run on
            var beds = new List<float> { 26f };
            var rnd = new System.Random(north ? 1556 : 2556);
            while (beds[beds.Count - 1] < 330f) beds.Add(beds[beds.Count - 1] + 4f + 15f * (float)(rnd.NextDouble() * rnd.NextDouble()));
            int cols = Mathf.CeilToInt((half - BluffFrom) / BluffStep) + 1, rows = beds.Count * BluffRows + 1;
            var f = new BluffFace { columns = cols, rows = rows, pos = new Vector3[cols * rows], nor = new Vector3[cols * rows], uv = new Vector2[cols * rows] };
            const int S = (int)BluffDeep + 1;
            var h = new float[S];
            for (int c = 0; c < cols; c++)
            {
                float t = Mathf.Min(BluffFrom + c * BluffStep, half);
                // ground heights in from the edge, made to only ever climb toward it
                for (int i = 0; i < S; i++) h[i] = north ? GroundAt(t, half - i) : GroundAt(half - i, t);
                for (int i = S - 2; i >= 0; i--) h[i] = Mathf.Max(h[i], h[i + 1]);
                float low = h[S - 1], top = h[0], share = BluffShare(north, t);
                float In(float y)                           // how far in from the edge the ground reaches this height
                {
                    if (y >= top) return 0f;
                    for (int i = 1; i < S; i++)
                        if (h[i] <= y) return i - (y - h[i]) / Mathf.Max(h[i - 1] - h[i], 0.001f);
                    return S - 1;
                }
                // big buttresses and the sharp gullies between them
                float big = Mathf.PerlinNoise(t / 85f + seed, 1.7f), gully = Mathf.Abs(Mathf.PerlinNoise(t / 34f + seed, 9.1f) - 0.5f) * 2f;
                float crack = Mathf.Abs(Mathf.PerlinNoise(t / 13f + seed, 3.3f) - 0.5f) * 2f;
                float stand = 1f + 13f * big * Mathf.Sqrt(gully) + 3.5f * Mathf.Sqrt(crack);
                float dip = 42f * (Mathf.PerlinNoise(t / 330f + seed, 4.4f) - 0.5f) + 7f * (Mathf.PerlinNoise(t / 48f + seed, 6.2f) - 0.5f);
                float along = 0f, last = BluffDeep * 2f;
                for (int b = 0; b < beds.Count; b++)
                {
                    float y0 = beds[b] + dip, y1 = (b + 1 < beds.Count ? beds[b + 1] : beds[b] + 8f) + dip;
                    bool gone = y0 >= top || y1 <= low - 1.5f;
                    // each bed is cut in blocks of its own, and hard beds stand out past soft ones
                    float block = Mathf.PerlinNoise(t / 11f + b * 7.31f + seed, b * 3.17f);
                    float hard = 2.4f * ((b * 37 % 11) / 10f - 0.4f) + 5f * (block - 0.5f);
                    // here a bed steps back over a ledge, there it runs on up as one face with the next
                    float ledge = Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.38f, 0.58f, Mathf.PerlinNoise(t / 37f + b * 3.9f + seed, b * 1.9f)));
                    float foot = In(Mathf.Clamp(y0, low, top)), head = In(Mathf.Clamp(y1, low, top));
                    for (int k = 0; k < BluffRows; k++)
                    {
                        int row = b * BluffRows + k;
                        if (gone && row > 0) { Put(f, c, row, y0 >= top ? f.pos[c * rows + row - 1] : f.pos[c * rows], t, k == 3 ? b + 1 : b, ref along); continue; }
                        // foot, middle and lip of the upright face; the last point is the lip again, for the ledge behind it
                        float u = k == 0 ? 0f : k == 1 ? 0.5f : 1f, y = Mathf.Lerp(y0, y1, u);
                        float rise = Mathf.InverseLerp(low, top, y);
                        float rough = 2.6f * (Mathf.PerlinNoise(t / 5.3f + seed, y / 6.1f) - 0.5f);
                        float scree = 7f * Mathf.Pow(1f - Mathf.InverseLerp(0f, 0.22f, rise), 2f);
                        float past = Mathf.Max(0.5f, stand * Mathf.Lerp(1f, 0.6f, rise) + hard + rough + scree);
                        past = Mathf.Lerp(-3f, past, share);
                        if (y >= top) y = top + share * 0.8f - (1f - share) * 1.5f;
                        if (y <= low) y = low - 1.5f;
                        float d = Mathf.Lerp(Mathf.Lerp(foot, head, u), foot, ledge) + past;
                        // a bed hangs out over the one below by a hand at most, and not at all down at the ground
                        if (k == 0 && b > 0) d = Mathf.Min(d, last + (rise < 0.12f ? -0.2f : 0.7f));
                        last = d;
                        Put(f, c, row, north ? new Vector3(t, y, half - d) : new Vector3(half - d, y, t), t, k == 3 ? b + 1 : b, ref along);
                    }
                }
                // back over the crest to the edge of the map
                Put(f, c, rows - 1, north ? new Vector3(t, top - 1.5f, half + 2f) : new Vector3(half + 2f, top - 1.5f, t), t, beds.Count, ref along);
            }
            for (int c = 0; c < cols; c++)
                for (int r = 0; r < rows; r++)
                {
                    int i = c * rows + r;
                    var side = f.pos[Mathf.Min(c + 1, cols - 1) * rows + r] - f.pos[Mathf.Max(c - 1, 0) * rows + r];
                    int k = r % BluffRows, below = k == 0 ? r : r - 1, above = k == 2 ? r : Mathf.Min(r + 1, rows - 1);      // a sharp lip: face and ledge each keep their own light
                    var up = f.pos[c * rows + above] - f.pos[c * rows + below];
                    var n = north ? Vector3.Cross(up, side) : Vector3.Cross(side, up);
                    f.nor[i] = n.sqrMagnitude > 1e-4f ? n.normalized : Vector3.up;
                }
            return f;
        }

        /// <summary>One point of the face. Each bed takes its own part of the rock picture, so it never repeats bed over bed;
        /// the lip's second point already belongs to the bed above, which hides the seam.</summary>
        static void Put(BluffFace f, int c, int r, Vector3 p, float t, int bed, ref float along)
        {
            int i = c * f.rows + r;
            if (r > 0) along += Vector3.Distance(p, f.pos[i - 1]);
            f.pos[i] = p;
            f.uv[i] = new Vector2(t / 24f + Chance(bed * 5 + 1), along / 24f + Chance(bed * 5 + 2));
        }

        /// <summary>Which of the three stone colors a bed has.</summary>
        static int BedShade(int bed) { float k = Chance(bed * 11 + 4); return k < 0.36f ? 0 : k < 0.74f ? 1 : 2; }

        /// <summary>The corners of a stretch of the face, leaving out the beds under the ground and over the crest.</summary>
        static List<int> BluffTris(BluffFace f, bool north, int from, int to, int shade)
        {
            var tris = new List<int>();
            for (int c = from; c < to; c++)
                for (int r = 0; r < f.rows - 1; r++)
                {
                    if (BedShade((r + 1) / BluffRows) != shade) continue;
                    int a = c * f.rows + r, b = a + f.rows;
                    void Tri(int i, int j, int k)
                    {
                        if (Vector3.Cross(f.pos[j] - f.pos[i], f.pos[k] - f.pos[i]).sqrMagnitude < 1e-4f) return;
                        tris.Add(i); tris.Add(north ? j : k); tris.Add(north ? k : j);
                    }
                    Tri(a, a + 1, b);
                    Tri(b, a + 1, b + 1);
                }
            return tris;
        }

        static void BuildBluffs(Transform holder)
        {
            const int piece = 60;
            var root = new GameObject("City Bluffs").transform;
            root.SetParent(holder, false);                  // not under Places: seen from far off, so the memory stream leaves it on
            // pale, middle and dark beds; above 1 because the rock picture is a dark one
            // warm sandstone tans, not grays: from the Observation Tower the face read as a gray band (B1984, build 3729)
            Color[] stone = { new Color(1.40f, 1.27f, 1.08f), new Color(1.18f, 1.06f, 0.90f), new Color(0.98f, 0.87f, 0.74f) };
            var face = AssetDatabase.LoadAssetAtPath<Texture2D>(Art + "/Textures/world_rock_diff.png");
            var bump = AssetDatabase.LoadAssetAtPath<Texture2D>(Art + "/Textures/world_rock_nor.jpg");
            int grass = stone.Length;                       // a last material: grass and scrub on the ledges' treads
            var mats = new Material[stone.Length + 1];
            var turf = new Material(Shader.Find("Universal Render Pipeline/Lit")) { name = "CityBluffsLedges" };
            turf.SetTexture("_BaseMap", AssetDatabase.LoadAssetAtPath<Texture2D>(Art + "/Textures/world_grass_diff.png"));
            turf.SetColor("_BaseColor", new Color(0.86f, 0.9f, 0.74f));
            turf.SetFloat("_Smoothness", 0.02f);
            AssetDatabase.CreateAsset(turf, $"{Gen}/Materials/{turf.name}.mat");
            mats[grass] = turf;
            for (int i = 0; i < stone.Length; i++)
            {
                var mat = mats[i] = new Material(Shader.Find("Universal Render Pipeline/Lit")) { name = "CityBluffs" + i };
                mat.SetTexture("_BaseMap", face);
                if (bump != null) { mat.SetTexture("_BumpMap", bump); mat.EnableKeyword("_NORMALMAP"); }
                mat.SetColor("_BaseColor", stone[i]);
                mat.SetFloat("_Smoothness", 0.04f);
                AssetDatabase.CreateAsset(mat, $"{Gen}/Materials/{mat.name}.mat");
            }
            if (!AssetDatabase.IsValidFolder(Gen + "/Bluffs")) AssetDatabase.CreateFolder(Gen, "Bluffs");
            int pieces = 0, points = 0;
            foreach (bool north in new[] { true, false })
            {
                var f = MakeBluff(north);
                for (int from = 0; from < f.columns - 1; from += piece)
                {
                    int to = Mathf.Min(from + piece, f.columns - 1);
                    var parts = new List<int>[mats.Length];
                    int corners = 0;
                    for (int i = 0; i < grass; i++) corners += (parts[i] = BluffTris(f, north, from, to, i)).Count;
                    parts[grass] = new List<int>();
                    for (int i = 0; i < grass; i++)             // a tread that faces the sky grows grass
                    {
                        var keep = new List<int>();
                        for (int q = 0; q < parts[i].Count; q += 3)
                        {
                            var up = (f.nor[parts[i][q]] + f.nor[parts[i][q + 1]] + f.nor[parts[i][q + 2]]).normalized.y;
                            var to3 = up > 0.62f ? parts[grass] : keep;
                            to3.Add(parts[i][q]); to3.Add(parts[i][q + 1]); to3.Add(parts[i][q + 2]);
                        }
                        parts[i] = keep;
                    }
                    if (corners == 0) continue;
                    var at = new Dictionary<int, int>();
                    var pos = new List<Vector3>();
                    var nor = new List<Vector3>();
                    var uv = new List<Vector2>();
                    foreach (var tris in parts) for (int i = 0; i < tris.Count; i++)
                    {
                        if (!at.TryGetValue(tris[i], out int k))
                        {
                            at[tris[i]] = k = pos.Count;
                            pos.Add(f.pos[tris[i]]); nor.Add(f.nor[tris[i]]); uv.Add(f.uv[tris[i]]);
                        }
                        tris[i] = k;
                    }
                    var m = new Mesh { name = $"City Bluff {(north ? "N" : "E")}{from / piece}" };
                    m.SetVertices(pos);
                    m.SetNormals(nor);
                    m.SetUVs(0, uv);
                    m.subMeshCount = parts.Length;
                    for (int i = 0; i < parts.Length; i++) m.SetTriangles(parts[i], i);
                    m.RecalculateTangents();
                    m.RecalculateBounds();
                    AssetDatabase.CreateAsset(m, $"{Gen}/Bluffs/{m.name}.asset");
                    var g = new GameObject(m.name);
                    g.transform.SetParent(root, false);
                    g.AddComponent<MeshFilter>().sharedMesh = m;
                    g.AddComponent<MeshRenderer>().sharedMaterials = mats;
                    g.AddComponent<MeshCollider>().sharedMesh = m;
                    pieces++;
                    points += pos.Count;
                }
            }
            Debug.Log($"[World] city bluffs: {pieces} pieces, {points} points");
        }
    }
}
