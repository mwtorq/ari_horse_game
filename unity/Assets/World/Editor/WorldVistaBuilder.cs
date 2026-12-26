using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.InteropServices;
using UnityEditor;
using UnityEngine;
using UnityEngine.Rendering;

namespace World.EditorTools
{
    /// <summary>
    /// Makes the light copy of the whole world that shows from the top of the Observation Tower (B1520), and puts the
    /// lookout itself (WorldLookout) into the scene. Everything is made from what the scene build already has: the
    /// height and ground-paint rasters, the tree list and the placed buildings. Saved to Resources/WorldVista, which
    /// no scene object points at, so it is only in memory while someone stands on the deck.
    /// </summary>
    public static partial class WorldBuilder
    {
        const float ObsDeck = 212f;                // the deck floor over the street: OBS_DECK in Tools/world/build_landmarks.py (B1570)
        const string VistaFolder = "Assets/Resources/WorldVista";
        const int VistaQuads = 16;                 // ground squares along a tile: 37.5 m each
        const int VistaBlock = 4;                  // ground-paint cells averaged into one: 9.4 m
        const int VistaRim = 5;                    // tiles of mirrored land past the map's edge, with woods
        const float VistaTreeReach = 5200f;        // mirrored woods out to this far from the tower

        [StructLayout(LayoutKind.Sequential)]
        struct GroundVert { public Vector3 pos; public uint normal; public Vector2 uv; }
        [StructLayout(LayoutKind.Sequential)]
        struct SolidVert { public Vector3 pos; public uint normal; public Color32 color; public ushort away, spare; }

        static readonly VertexAttributeDescriptor[] GroundLayout =
        {
            new VertexAttributeDescriptor(VertexAttribute.Position, VertexAttributeFormat.Float32, 3),
            new VertexAttributeDescriptor(VertexAttribute.Normal, VertexAttributeFormat.SNorm8, 4),
            new VertexAttributeDescriptor(VertexAttribute.TexCoord0, VertexAttributeFormat.Float32, 2),
        };
        static readonly VertexAttributeDescriptor[] SolidLayout =
        {
            new VertexAttributeDescriptor(VertexAttribute.Position, VertexAttributeFormat.Float32, 3),
            new VertexAttributeDescriptor(VertexAttribute.Normal, VertexAttributeFormat.SNorm8, 4),
            new VertexAttributeDescriptor(VertexAttribute.Color, VertexAttributeFormat.UNorm8, 4),
            new VertexAttributeDescriptor(VertexAttribute.TexCoord0, VertexAttributeFormat.Float16, 2),
        };

        class SolidMesh
        {
            public readonly List<SolidVert> verts = new List<SolidVert>();
            public readonly List<ushort> tris = new List<ushort>();
        }

        static WorldVistaData vista;
        static long vistaBytes;

        static void BuildVista(Transform holder, byte[] splat, float[] trees, TerrainLayer[] layers)
        {
            var began = DateTime.Now;
            var places = holder.Find("Places");
            var tower = places != null ? places.Find("LmObsTower") : null;
            if (tower == null) { Debug.LogError("[World] vista FAIL: no LmObsTower among the places"); return; }
            // Tools/world/build_landmarks.py's model space (x right, y back, z up) to the scene
            Vector3 Spot(float x, float y, float z) => tower.TransformPoint(new Vector3(-x, z, -y));

            var go = new GameObject("Tower Lookout");
            go.transform.SetParent(holder, false);              // not under Places: the memory stream switches those off
            var look = go.AddComponent<WorldLookout>();
            look.deck = Spot(0f, 0f, ObsDeck + 0.03f);
            look.deckSpot = Spot(-6.2f, -6.3f, ObsDeck + 0.03f);
            look.hallSpot = Spot(0f, -5.3f, 1.24f);
            look.hallDoor = Spot(0f, -4.8f, 1.24f);
            look.deckYaw = Mathf.Atan2(-look.deck.x, -look.deck.z) * Mathf.Rad2Deg;        // toward the ranch, at the world's middle
            Vector3 outDoor = Spot(0f, -9f, 0f) - Spot(0f, 0f, 0f);
            look.hallYaw = Mathf.Atan2(outDoor.x, outDoor.z) * Mathf.Rad2Deg;
            try { BuildExhibit(tower, look); }                  // the floor on how the game was made (B1717)
            catch (Exception e) { Debug.LogError("[World] exhibit FAIL, its floor stays empty: " + e); }

            if (!AssetDatabase.IsValidFolder("Assets/Resources")) AssetDatabase.CreateFolder("Assets", "Resources");
            if (AssetDatabase.IsValidFolder(VistaFolder)) AssetDatabase.DeleteAsset(VistaFolder);
            AssetDatabase.CreateFolder("Assets/Resources", "WorldVista");
            vista = ScriptableObject.CreateInstance<WorldVistaData>();
            vistaBytes = 0;
            AssetDatabase.CreateAsset(vista, VistaFolder + "/Vista.asset");
            vista.half = meta.half;
            vista.layerNames = meta.layers;
            vista.layerColors = layers.Select(l => l != null && l.diffuseTexture != null ? AverageColor(l.diffuseTexture) : new Color(0.4f, 0.4f, 0.3f)).ToArray();
            Debug.Log("[World] vista ground colors: " + string.Join(", ", vista.layerNames.Select((n, i) => n + " #" + ColorUtility.ToHtmlStringRGB(vista.layerColors[i]))));
            VistaPaint(splat);
            VistaGroundPieces();
            VistaWoods(trees, look.deck);
            VistaBuildings(places, look.deck);
            EditorUtility.SetDirty(vista);
            Debug.Log($"[World] vista: {vista.ground.Length} land pieces, {vista.beyond.Length} past the edge, {vista.trees.Length} + {vista.beyondTrees.Length} woods, "
                + $"{vista.buildings.Length} groups of buildings, {vistaBytes / 1048576f:F1} MB, deck at {look.deck}, built in {(DateTime.Now - began).TotalSeconds:F0} s");
            vista = null;
        }

        // ------------------------------------------------------------------ helpers
        static uint PackNormal(Vector3 n)
        {
            n.Normalize();
            uint B(float f) => (uint)(byte)(sbyte)Mathf.RoundToInt(Mathf.Clamp(f, -1f, 1f) * 127f);
            return B(n.x) | (B(n.y) << 8) | (B(n.z) << 16);
        }

        static void VistaKeep(UnityEngine.Object o)
        {
            var so = new SerializedObject(o);
            var p = so.FindProperty("m_IsReadable");
            if (p != null) { p.boolValue = false; so.ApplyModifiedPropertiesWithoutUndo(); }       // one copy on the device, not two
            AssetDatabase.AddObjectToAsset(o, vista);
        }

        static Mesh VistaMesh<T>(string name, List<T> verts, List<ushort> tris, VertexAttributeDescriptor[] layout, int stride) where T : struct
        {
            const MeshUpdateFlags quiet = MeshUpdateFlags.DontValidateIndices | MeshUpdateFlags.DontRecalculateBounds;
            var m = new Mesh { name = name };
            m.SetVertexBufferParams(verts.Count, layout);
            m.SetVertexBufferData(verts, 0, 0, verts.Count, 0, quiet);
            m.SetIndexBufferParams(tris.Count, IndexFormat.UInt16);
            m.SetIndexBufferData(tris, 0, 0, tris.Count, quiet);
            m.subMeshCount = 1;
            m.SetSubMesh(0, new SubMeshDescriptor(0, tris.Count), quiet);
            m.RecalculateBounds();
            vistaBytes += (long)verts.Count * stride + tris.Count * 2L;
            VistaKeep(m);
            return m;
        }

        static Mesh SolidDone(string name, SolidMesh s) => VistaMesh(name, s.verts, s.tris, SolidLayout, 24);

        static readonly Dictionary<Texture, Color> averages = new Dictionary<Texture, Color>();

        /// <summary>A texture's plain color (sRGB), read back through a tiny target so it works for any import setting.</summary>
        static Color AverageColor(Texture t)
        {
            if (averages.TryGetValue(t, out var known)) return known;
            var was = RenderTexture.active;
            // Halving steps, so textures without mips average too. Linear half floats all the way: an sRGB target darkens
            // the color at every step where the blit does not convert on write.
            RenderTexture Small(int size) => RenderTexture.GetTemporary(size, size, 0, RenderTextureFormat.ARGBHalf, RenderTextureReadWrite.Linear);
            var rt = Small(256);
            Graphics.Blit(t, rt);
            for (int s = 128; s >= 4; s /= 2)
            {
                var next = Small(s);
                Graphics.Blit(rt, next);
                RenderTexture.ReleaseTemporary(rt);
                rt = next;
            }
            RenderTexture.active = rt;
            var read = new Texture2D(4, 4, TextureFormat.RGBAHalf, false, true);
            read.ReadPixels(new Rect(0, 0, 4, 4), 0, 0);
            read.Apply();
            RenderTexture.active = was;
            RenderTexture.ReleaseTemporary(rt);
            Color sum = Color.clear;
            foreach (var c in read.GetPixels()) sum += c / 16f;
            sum = sum.gamma;
            UnityEngine.Object.DestroyImmediate(read);
            sum.a = 1f;
            return averages[t] = sum;
        }

        /// <summary>A coordinate past the edge, folded back into the map.</summary>
        static float Fold(float v)
        {
            float w = 2f * meta.half;
            return Mathf.PingPong(v + meta.half, w) - meta.half;
        }

        /// <summary>Ground height anywhere: the map's own, and past the edge the map mirrored, but sea stays sea.</summary>
        static float VistaHeight(float x, float z)
        {
            float h = meta.half;
            if (Mathf.Abs(x) <= h && Mathf.Abs(z) <= h) return GroundAt(x, z);
            float mirrored = GroundAt(Fold(x), Fold(z));
            float edge = GroundAt(Mathf.Clamp(x, -h, h), Mathf.Clamp(z, -h, h));
            return Mathf.Lerp(Mathf.Min(mirrored, edge), mirrored, Mathf.SmoothStep(0f, 1f, edge / 8f));
        }

        // ------------------------------------------------------------------ the land
        static void VistaPaint(byte[] splat)
        {
            int cells = meta.tiles * meta.splatRes, n = cells / VistaBlock, L = meta.layers.Length;
            var a = new Color32[n * n];
            var b = new Color32[n * n];
            var sum = new int[L];
            for (int r = 0; r < n; r++)
                for (int c = 0; c < n; c++)
                {
                    Array.Clear(sum, 0, L);
                    int total = 0;
                    for (int i = 0; i < VistaBlock; i++)
                        for (int j = 0; j < VistaBlock; j++)
                        {
                            int at = ((r * VistaBlock + i) * cells + c * VistaBlock + j) * L;
                            for (int k = 0; k < L; k++) { sum[k] += splat[at + k]; total += splat[at + k]; }
                        }
                    byte Part(int s) => total == 0 ? (byte)0 : (byte)(s * 255 / total);
                    a[r * n + c] = total == 0 ? new Color32(255, 0, 0, 0) : new Color32(Part(sum[0]), Part(sum[1]), Part(sum[2]), Part(sum[3]));
                    b[r * n + c] = new Color32(Part(sum[4]), Part(sum[5] + sum[6]), Part(sum[7]), Part(sum[8]));
                }
            Texture2D Made(string name, Color32[] px)
            {
                var t = new Texture2D(n, n, TextureFormat.RGBA32, true, true)
                    { name = name, wrapMode = TextureWrapMode.Mirror, filterMode = FilterMode.Trilinear, anisoLevel = 8 };
                t.SetPixels32(px);
                t.Apply(true, false);
                vistaBytes += n * n * 16L / 3L;
                VistaKeep(t);
                return t;
            }
            vista.layersA = Made("Vista layers A", a);
            vista.layersB = Made("Vista layers B", b);
        }

        /// <summary>A square of land from its south-west corner, with a skirt hanging from its rim to hide the seams.</summary>
        static Mesh LandPiece(string name, float x0, float z0, float size, int quads, float skirt, bool dropSea)
        {
            float d = size / quads;
            int side = quads + 3;                    // one ring of skirt outside the real points
            var h = new float[side + 2, side + 2];   // and one more for the slopes
            float highest = float.MinValue;
            for (int r = 0; r < side + 2; r++)
                for (int c = 0; c < side + 2; c++)
                {
                    float x = x0 + (c - 2) * d, z = z0 + (r - 2) * d;
                    h[r, c] = VistaHeight(x, z);
                    // Points this far apart would stand in front of the city's rock faces, which are always drawn: stay at their foot.
                    if (!dropSea && UnderBluff(x, z)) h[r, c] = Mathf.Min(h[r, c], GroundAt(Mathf.Min(x, meta.half - BluffDeep), Mathf.Min(z, meta.half - BluffDeep)));
                    if (r >= 2 && c >= 2 && r <= quads + 2 && c <= quads + 2) highest = Mathf.Max(highest, h[r, c]);
                }
            if (dropSea && highest < -10f) return null;
            var verts = new List<GroundVert>(side * side);
            var tris = new List<ushort>((side - 1) * (side - 1) * 6);
            for (int r = 0; r < side; r++)
                for (int c = 0; c < side; c++)
                {
                    int cr = Mathf.Clamp(r, 1, quads + 1), cc = Mathf.Clamp(c, 1, quads + 1);
                    bool hem = cr != r || cc != c;
                    float x = x0 + (cc - 1) * d, z = z0 + (cr - 1) * d;
                    var n = new Vector3(h[cr + 1, cc] - h[cr + 1, cc + 2], 2f * d, h[cr, cc + 1] - h[cr + 2, cc + 1]);
                    verts.Add(new GroundVert
                    {
                        pos = new Vector3(x, h[cr + 1, cc + 1] - (hem ? skirt : 0f), z),
                        normal = PackNormal(n),
                        uv = new Vector2((x + meta.half) / (2f * meta.half), (z + meta.half) / (2f * meta.half)),
                    });
                }
            for (int r = 0; r < side - 1; r++)
                for (int c = 0; c < side - 1; c++)
                {
                    int i = r * side + c;
                    tris.Add((ushort)i); tris.Add((ushort)(i + side)); tris.Add((ushort)(i + 1));
                    tris.Add((ushort)(i + 1)); tris.Add((ushort)(i + side)); tris.Add((ushort)(i + side + 1));
                }
            return VistaMesh(name, verts, tris, GroundLayout, 24);
        }

        // the highest ground of one world tile, in meters
        static float TileMaxHeight(int tx, int tz)
        {
            int res = meta.heightRes - 1;
            ushort max = 0;
            for (int r = tz * res; r <= (tz + 1) * res; r += 4)
                for (int c = tx * res; c <= (tx + 1) * res; c += 4)
                    max = Math.Max(max, hq[r * N + c]);
            return meta.floor + max / 65535f * meta.heightScale;
        }

        static void VistaGroundPieces()
        {
            int T = meta.tiles, center = T / 2;
            var pieces = new List<Mesh>();
            var names = new List<string>();
            for (int tz = 0; tz < T; tz++)
                for (int tx = 0; tx < T; tx++)
                {
                    if (TileMaxHeight(tx, tz) < -16f) continue;          // open sea: the water is opaque there
                    pieces.Add(LandPiece($"Land {tx:D2},{tz:D2}", -meta.half + tx * meta.tile, -meta.half + tz * meta.tile, meta.tile, VistaQuads, 30f, false));
                    names.Add(tx == center && tz == center ? "" : $"World Tile {tx:D2},{tz:D2}");
                }
            vista.ground = pieces.ToArray();
            vista.groundTile = names.ToArray();

            var past = new List<Mesh>();
            for (int tz = -VistaRim; tz < T + VistaRim; tz++)
                for (int tx = -VistaRim; tx < T + VistaRim; tx++)
                {
                    if (tx >= 0 && tz >= 0 && tx < T && tz < T) continue;
                    var m = LandPiece($"Past {tx},{tz}", -meta.half + tx * meta.tile, -meta.half + tz * meta.tile, meta.tile, 8, 40f, true);
                    if (m != null) past.Add(m);
                }
            // and on to the horizon in bigger pieces
            float big = VistaRim * meta.tile, from = -meta.half - big;       // 3 km pieces
            int wide = Mathf.RoundToInt((2f * meta.half + 2f * big) / big);
            for (int bz = -3; bz < wide + 3; bz++)
                for (int bx = -3; bx < wide + 3; bx++)
                {
                    if (bx >= 0 && bz >= 0 && bx < wide && bz < wide) continue;
                    var m = LandPiece($"Far {bx},{bz}", from + bx * big, from + bz * big, big, 10, 120f, true);
                    if (m != null) past.Add(m);
                }
            vista.beyond = past.ToArray();
        }

        // ------------------------------------------------------------------ the woods
        /// <summary>How many of the trees this far off are kept; the kept ones grow to fill in.</summary>
        static float TreeShare(float away) =>
            away < 900f ? 1f : away < 1650f ? 0.5f : away < 2600f ? 0.32f : away < 4000f ? 0.18f : away < 6000f ? 0.11f : 0.075f;

        static float Chance(int k)
        {
            unchecked
            {
                uint x = (uint)k * 2654435761u;
                x ^= x >> 15; x *= 2246822519u; x ^= x >> 13;
                return (x & 0xFFFFFF) / 16777216f;
            }
        }

        // crown bottom, top and radius (m) of each tree kind at scale 1, in world.json's order; the pines are cones
        static readonly Vector3[] Crown =
        {
            new Vector3(1.6f, 13.3f, 6.2f), new Vector3(1.6f, 14.5f, 7.4f), new Vector3(1.3f, 11.2f, 6f), new Vector3(1.6f, 15f, 7.6f),
            new Vector3(1.3f, 12.3f, 8f), new Vector3(1.1f, 19.6f, 3.6f), new Vector3(0.8f, 15.6f, 3.2f), new Vector3(1.6f, 15f, 7.6f),
        };

        static void AddTree(SolidMesh s, float x, float z, int kind, float scale, float turn, float away, float share, int k)
        {
            kind = Mathf.Clamp(kind, 0, Crown.Length - 1);
            var crown = Crown[kind] * scale;
            bool pine = kind == 5 || kind == 6;
            float grow = 1f / Mathf.Sqrt(share);
            float r = crown.z * grow * 0.92f, top = crown.y * (1f + 0.3f * (grow - 1f));
            float y = VistaHeight(x, z);
            if (y < 0f) return;
            byte alpha = (byte)(10 + kind);
            float tone = 0.8f + 0.2f * Chance(k * 7 + 3);
            var at = new Vector3(x, y, z);
            ushort dist = Mathf.FloatToHalf(away);
            int first = s.verts.Count;
            void V(Vector3 p, Vector3 n, float shade)
            {
                byte g = (byte)(255f * shade * tone);
                s.verts.Add(new SolidVert { pos = at + p, normal = PackNormal(n), color = new Color32(g, g, g, alpha), away = dist });
            }
            void Ring(float height, float radius, float up, float shade, float twist)
            {
                for (int i = 0; i < 4; i++)
                {
                    float a = (turn + twist + i * 90f) * Mathf.Deg2Rad;
                    var o = new Vector3(Mathf.Sin(a), 0f, Mathf.Cos(a));
                    V(o * radius + Vector3.up * height, o + Vector3.up * up, shade);
                }
            }
            void Tri(int a, int b, int c) { s.tris.Add((ushort)(first + a)); s.tris.Add((ushort)(first + b)); s.tris.Add((ushort)(first + c)); }
            if (away < 2200f && !pine)
            {
                Ring(crown.x, r * 0.72f, 0.1f, 0.62f, 0f);
                Ring(Mathf.Lerp(crown.x, top, 0.58f), r * 1.02f, 0.7f, 0.9f, 0f);
                V(new Vector3(0f, top, 0f), Vector3.up, 1f);
                for (int i = 0; i < 4; i++)
                {
                    int j = (i + 1) % 4;
                    Tri(i, i + 4, j); Tri(j, i + 4, j + 4); Tri(i + 4, 8, j + 4);
                }
            }
            else
            {
                Ring(pine ? crown.x : crown.x * 0.5f, r * 1.1f, pine ? 0.5f : 0.9f, 0.72f, 0f);
                V(new Vector3(0f, top, 0f), Vector3.up, 1f);
                for (int i = 0; i < 4; i++) Tri(i, 4, (i + 1) % 4);
            }
        }

        static void VistaWoods(float[] trees, Vector3 eye)
        {
            int T = meta.tiles, kept = 0;
            var by = BucketTrees(trees);
            var done = new List<Mesh>();
            var names = new List<string>();
            float Away(float x, float z) => Mathf.Sqrt((x - eye.x) * (x - eye.x) + (z - eye.z) * (z - eye.z));
            for (int tz = 0; tz < T; tz++)
                for (int tx = 0; tx < T; tx++)
                {
                    var s = new SolidMesh();
                    foreach (int k in by[tx, tz])
                    {
                        float away = Away(trees[k], trees[k + 1]), share = TreeShare(away);
                        if (Chance(k) >= share || s.verts.Count > 65000) continue;
                        AddTree(s, trees[k], trees[k + 1], (int)trees[k + 2], trees[k + 3], trees[k + 4], away, share, k);
                        kept++;
                    }
                    if (s.tris.Count == 0) continue;
                    done.Add(SolidDone($"Woods {tx:D2},{tz:D2}", s));
                    names.Add(tx == T / 2 && tz == T / 2 ? "" : $"World Tile {tx:D2},{tz:D2}");
                }
            vista.trees = done.ToArray();
            vista.treeTile = names.ToArray();

            // Past the edge: the map's own woods mirrored. The city and bare hills lie by the edge, and their mirror
            // image would be empty, so there other wooded land of the map stands instead.
            var wooded = Enumerable.Range(0, T * T).Where(i => by[i % T, i / T].Count > 2000 && by[i % T, i / T].Count < 3600).ToList();
            if (wooded.Count == 0) wooded = Enumerable.Range(0, T * T).OrderByDescending(i => by[i % T, i / T].Count).Take(12).ToList();
            var past = new List<Mesh>();
            int mirrored = 0;
            for (int tz = -VistaRim; tz < T + VistaRim; tz++)
                for (int tx = -VistaRim; tx < T + VistaRim; tx++)
                {
                    if (tx >= 0 && tz >= 0 && tx < T && tz < T) continue;
                    float cx = -meta.half + (tx + 0.5f) * meta.tile, cz = -meta.half + (tz + 0.5f) * meta.tile;
                    if (Away(cx, cz) > VistaTreeReach) continue;
                    int sx = tx < 0 ? -1 - tx : tx >= T ? 2 * T - 1 - tx : tx, sz = tz < 0 ? -1 - tz : tz >= T ? 2 * T - 1 - tz : tz;
                    bool flipX = sx != tx, flipZ = sz != tz;
                    if (by[sx, sz].Count < 900 && VistaHeight(cx, cz) > 0f)
                    {
                        int pick = wooded[(int)(Chance(tx * 31 + tz * 977 + 5000) * wooded.Count)];
                        sx = pick % T; sz = pick / T;
                    }
                    float ox = -meta.half + sx * meta.tile, oz = -meta.half + sz * meta.tile;
                    float nx = -meta.half + tx * meta.tile, nz = -meta.half + tz * meta.tile;
                    var s = new SolidMesh();
                    foreach (int k in by[sx, sz])
                    {
                        float u = trees[k] - ox, v = trees[k + 1] - oz;
                        float x = nx + (flipX ? meta.tile - u : u), z = nz + (flipZ ? meta.tile - v : v);
                        float away = Away(x, z), share = TreeShare(away) * 0.6f;
                        if (Chance(k + 1) >= share || s.verts.Count > 65000) continue;
                        AddTree(s, x, z, (int)trees[k + 2], trees[k + 3], trees[k + 4], away, share, k);
                        mirrored++;
                    }
                    if (s.tris.Count > 0) past.Add(SolidDone($"Past woods {tx},{tz}", s));
                }
            vista.beyondTrees = past.ToArray();
            Debug.Log($"[World] vista woods: {kept} trees stand for {trees.Length / 5}, {mirrored} more past the edge");
        }

        // ------------------------------------------------------------------ the buildings
        class Shape
        {
            public List<float> heights = new List<float>();      // rings from the ground up, in the place's own space
            public List<Vector4> rings = new List<Vector4>();    // min x, max x, min z, max z
            public Color wall, roof;
            public bool windows, flat;
        }

        static readonly System.Text.RegularExpressions.Regex VistaSkip = new System.Text.RegularExpressions.Regex(
            "^(Cave|Mer|Coral|Kelp|LmCanal|Canal|PowerLine|UtilityPole|StreetLamp|Mine Track|FrozenLake|ShopDoor|Reeds|TreeGrate)");
        static readonly System.Text.RegularExpressions.Regex VistaWindows = new System.Text.RegularExpressions.Regex("^(City|LM_|Lm|Shop_)");

        static void VistaBuildings(Transform places, Vector3 eye)
        {
            var shapes = new Dictionary<string, Shape>();
            var groups = new List<Mesh>();
            var s = new SolidMesh();
            int count = 0;
            // near ones first, so each group is one ring of the world
            var all = places.Cast<Transform>().Where(p => !VistaSkip.IsMatch(p.name))
                .Select(p => (p, away: new Vector2(p.position.x - eye.x, p.position.z - eye.z).magnitude)).Where(p => p.away > 400f).OrderBy(p => p.away).ToList();
            foreach (var (place, away) in all)
            {
                if (!shapes.TryGetValue(place.name, out var shape))
                {
                    try { shape = MeasureShape(place); }
                    catch (Exception e) { Debug.LogWarning($"[World] vista: no shape for {place.name}: {e.Message}"); }
                    shapes[place.name] = shape;
                }
                if (shape == null) continue;
                AddShape(s, shape, place, away);
                count++;
                if (s.verts.Count > 40000) { groups.Add(SolidDone("Buildings " + groups.Count, s)); s = new SolidMesh(); }
            }
            if (s.tris.Count > 0) groups.Add(SolidDone("Buildings " + groups.Count, s));
            vista.buildings = groups.ToArray();
            Debug.Log($"[World] vista buildings: {count} from {shapes.Values.Count(v => v != null)} shapes: "
                + string.Join(", ", shapes.Where(v => v.Value != null).Select(v => $"{v.Key} {(v.Value.flat ? "flat" : v.Value.rings.Count.ToString())} #{ColorUtility.ToHtmlStringRGB(v.Value.wall)}")));
        }

        /// <summary>A building's outline from the ground up and its wall and roof colors, or null for small things.</summary>
        static Shape MeasureShape(Transform place)
        {
            var into = place.worldToLocalMatrix;
            var pts = new List<Vector3>();           // three per triangle
            var paint = new List<Color>();
            var slot = new List<int>();              // which paint, per triangle
            var verts = new List<Vector3>();
            var idx = new List<int>();
            foreach (var mf in place.GetComponentsInChildren<MeshFilter>(true))
            {
                var r = mf.GetComponent<MeshRenderer>();
                var mesh = mf.sharedMesh;
                if (r == null || !r.enabled || mesh == null || mf.name.EndsWith("_Goods") || mf.GetComponentInParent<WorldSpin>(true) != null) continue;
                var to = into * mf.transform.localToWorldMatrix;
                mesh.GetVertices(verts);
                var mats = r.sharedMaterials;
                for (int sub = 0; sub < mesh.subMeshCount; sub++)
                {
                    if (mesh.GetTopology(sub) != MeshTopology.Triangles) continue;
                    var mat = sub < mats.Length ? mats[sub] : null;
                    Color c = Color.gray;
                    if (mat != null)
                    {
                        if (mat.HasProperty("_BaseColor")) c = mat.GetColor("_BaseColor");
                        if (c.a < 0.5f) continue;                    // clear glass, shade sheets
                        if (mat.HasProperty("_BaseMap") && mat.GetTexture("_BaseMap") != null)
                        {
                            var t = AverageColor(mat.GetTexture("_BaseMap")).linear * c.linear;
                            c = t.gamma;
                        }
                    }
                    paint.Add(c);
                    mesh.GetIndices(idx, sub);
                    for (int i = 0; i + 2 < idx.Count; i += 3)
                    {
                        pts.Add(to.MultiplyPoint3x4(verts[idx[i]]));
                        pts.Add(to.MultiplyPoint3x4(verts[idx[i + 1]]));
                        pts.Add(to.MultiplyPoint3x4(verts[idx[i + 2]]));
                        slot.Add(paint.Count - 1);
                    }
                }
            }
            if (pts.Count == 0) return null;
            var lo = pts[0];
            var hi = pts[0];
            foreach (var p in pts) { lo = Vector3.Min(lo, p); hi = Vector3.Max(hi, p); }
            var grown = place.localScale;
            float tall = (hi.y - lo.y) * grown.y, wx = (hi.x - lo.x) * grown.x, wz = (hi.z - lo.z) * grown.z;
            var shape = new Shape();
            if (tall < 1.5f && wx * wz > 100f && Mathf.Min(wx, wz) > 6f)
            {
                // a street, a paved block: one flat sheet, if it really covers its square
                float covered = 0f;
                Color sum = Color.clear;
                for (int t = 0; t < slot.Count; t++)
                {
                    var n = Vector3.Cross(pts[t * 3 + 1] - pts[t * 3], pts[t * 3 + 2] - pts[t * 3]) * 0.5f;
                    if (Mathf.Abs(n.y) < 0.7f * n.magnitude) continue;
                    covered += Mathf.Abs(n.y);
                    sum += paint[slot[t]] * Mathf.Abs(n.y);
                }
                if (covered < 0.6f * (hi.x - lo.x) * (hi.z - lo.z)) return null;
                shape.flat = true;
                shape.roof = shape.wall = sum / covered;
                shape.heights.Add(hi.y);
                shape.rings.Add(new Vector4(lo.x, hi.x, lo.z, hi.z));
                return shape;
            }
            if (tall < 3.5f || Mathf.Max(wx, wz) < 4f || Mathf.Max(wx, wz) > 500f) return null;

            const int levels = 11;
            var ringAt = new List<(float y, Vector4 box)>();
            var xs = new List<(float v, float w)>();
            var zs = new List<(float v, float w)>();
            // the outline at one height; false where nothing crosses it
            bool Cut(float y, out Vector4 box)
            {
                box = default;
                xs.Clear(); zs.Clear();
                for (int t = 0; t < slot.Count; t++)
                {
                    Vector3 a = pts[t * 3], b = pts[t * 3 + 1], c = pts[t * 3 + 2];
                    int over = (a.y > y ? 1 : 0) + (b.y > y ? 1 : 0) + (c.y > y ? 1 : 0);
                    if (over == 0 || over == 3) continue;
                    // the corner alone on its side of the cut
                    bool one = over == 1;
                    if ((b.y > y) == one && (a.y > y) != one) (a, b, c) = (b, c, a);
                    else if ((c.y > y) == one && (a.y > y) != one) (a, b, c) = (c, a, b);
                    var p = Vector3.Lerp(a, b, (y - a.y) / (b.y - a.y));
                    var q = Vector3.Lerp(a, c, (y - a.y) / (c.y - a.y));
                    float w = new Vector2(p.x - q.x, p.z - q.z).magnitude * 0.5f;
                    xs.Add((p.x, w)); xs.Add((q.x, w));
                    zs.Add((p.z, w)); zs.Add((q.z, w));
                }
                if (xs.Count == 0) return false;
                // flagpoles, signs and wires make up almost none of the cut's length, so they don't count
                Vector2 Span(List<(float v, float w)> l)
                {
                    l.Sort((m, n) => m.v.CompareTo(n.v));
                    float sum = 0f, run = 0f, from = l[0].v, to = l[l.Count - 1].v;
                    foreach (var e in l) sum += e.w;
                    foreach (var e in l) { run += e.w; if (run >= 0.02f * sum) { from = e.v; break; } }
                    run = 0f;
                    for (int i = l.Count - 1; i >= 0; i--) { run += l[i].w; if (run >= 0.02f * sum) { to = l[i].v; break; } }
                    return new Vector2(from, Mathf.Max(from, to));
                }
                Vector2 sx = Span(xs), sz = Span(zs);
                box = new Vector4(sx.x, sx.y, sz.x, sz.y);
                return true;
            }
            float Apart(Vector4 a, Vector4 b)
            {
                var d = a - b;
                return Mathf.Max(Mathf.Max(Mathf.Abs(d.x), Mathf.Abs(d.y)), Mathf.Max(Mathf.Abs(d.z), Mathf.Abs(d.w)));
            }
            float loose = 0.03f * Mathf.Max(hi.x - lo.x, hi.z - lo.z) + 0.1f;
            // where the outline changes between two cuts, cut between them again: a flat roof with a smaller part on
            // top becomes a step, and a pitched roof stays a slope
            void Between(float y0, Vector4 b0, float y1, Vector4 b1, int deep)
            {
                if (deep == 0 || Apart(b0, b1) < loose) return;
                float y = (y0 + y1) / 2f;
                if (!Cut(y, out var b)) return;
                Between(y0, b0, y, b, deep - 1);
                ringAt.Add((y, b));
                Between(y, b, y1, b1, deep - 1);
            }
            for (int k = 0; k < levels; k++)
            {
                float y = Mathf.Lerp(lo.y, hi.y, Mathf.Clamp(k / (levels - 1f), 0.015f, 0.99f));
                if (!Cut(y, out var box)) continue;
                if (ringAt.Count > 0) Between(ringAt[ringAt.Count - 1].y, ringAt[ringAt.Count - 1].box, y, box, 5);
                ringAt.Add((y, box));
            }
            if (ringAt.Count < 2) return null;

            // colors: walls near the outline, roofs in the upper half facing up
            Color wall = Color.clear, roof = Color.clear;
            float wallArea = 0f, roofArea = 0f;
            for (int t = 0; t < slot.Count; t++)
            {
                Vector3 a = pts[t * 3], b = pts[t * 3 + 1], c = pts[t * 3 + 2], mid = (a + b + c) / 3f;
                var n = Vector3.Cross(b - a, c - a) * 0.5f;
                float area = n.magnitude;
                if (area < 1e-6f) continue;
                float up = Mathf.Abs(n.y) / area;
                int at = 0;
                while (at < ringAt.Count - 1 && ringAt[at + 1].y < mid.y) at++;
                var box = ringAt[at].box;
                if (up < 0.4f)
                {
                    float gap = Mathf.Min(Mathf.Min(Mathf.Abs(mid.x - box.x), Mathf.Abs(box.y - mid.x)), Mathf.Min(Mathf.Abs(mid.z - box.z), Mathf.Abs(box.w - mid.z)));
                    if (gap > 0.6f) continue;
                    wall += paint[slot[t]] * area;
                    wallArea += area;
                }
                else if (mid.y > Mathf.Lerp(lo.y, hi.y, 0.45f)) { roof += paint[slot[t]] * area; roofArea += area; }
            }
            if (wallArea <= 0f && roofArea <= 0f) return null;
            shape.wall = wallArea > 0f ? wall / wallArea : roof / roofArea;
            shape.roof = roofArea > 0f ? roof / roofArea : shape.wall;
            shape.windows = tall > 9f && VistaWindows.IsMatch(place.name);

            // drop the rings that lie on the line between their neighbors
            for (int i = ringAt.Count - 2; i > 0; i--)
            {
                float f = Mathf.InverseLerp(ringAt[i - 1].y, ringAt[i + 1].y, ringAt[i].y);
                if (Apart(Vector4.Lerp(ringAt[i - 1].box, ringAt[i + 1].box, f), ringAt[i].box) < loose) ringAt.RemoveAt(i);
            }
            foreach (var (y, box) in ringAt) { shape.heights.Add(y); shape.rings.Add(box); }
            shape.heights[0] = lo.y;
            shape.heights[shape.heights.Count - 1] = hi.y;
            return shape;
        }

        static void AddShape(SolidMesh s, Shape shape, Transform place, float away)
        {
            var to = place.localToWorldMatrix;
            ushort dist = Mathf.FloatToHalf(away);
            Vector3[] Corners(int i, float y)
            {
                var b = shape.rings[i];
                float cx = (b.x + b.y) / 2f, cz = (b.z + b.w) / 2f, hx = (b.y - b.x) * 0.48f, hz = (b.w - b.z) * 0.48f;       // a little inside the real one
                return new[]
                {
                    to.MultiplyPoint3x4(new Vector3(cx - hx, y, cz - hz)), to.MultiplyPoint3x4(new Vector3(cx - hx, y, cz + hz)),
                    to.MultiplyPoint3x4(new Vector3(cx + hx, y, cz + hz)), to.MultiplyPoint3x4(new Vector3(cx + hx, y, cz - hz)),
                };
            }
            void Quad(Vector3 a, Vector3 b, Vector3 c, Vector3 d, Color col, byte what, Vector3 outward)
            {
                var n = Vector3.Cross(b - a, d - a);
                if (n.sqrMagnitude < 1e-6f) n = Vector3.Cross(c - b, d - b);
                if (n.sqrMagnitude < 1e-8f) return;
                if (Vector3.Dot(n, outward) < 0f) n = -n;
                uint pn = PackNormal(n);
                Color32 c32 = col;
                c32.a = what;
                int f = s.verts.Count;
                foreach (var p in new[] { a, b, c, d }) s.verts.Add(new SolidVert { pos = p, normal = pn, color = c32, away = dist });
                foreach (int i in new[] { 0, 1, 2, 0, 2, 3 }) s.tris.Add((ushort)(f + i));
            }
            int last = shape.rings.Count - 1;
            if (shape.flat)
            {
                var q = Corners(0, shape.heights[0]);
                for (int i = 0; i < 4; i++) q[i].y += 0.4f;
                Quad(q[0], q[1], q[2], q[3], shape.roof, 0, Vector3.up);
                return;
            }
            var low = Corners(0, shape.heights[0]);
            for (int i = 0; i < 4; i++) low[i].y -= 6f;              // the far land is coarser than the real ground
            var mid = to.MultiplyPoint3x4(new Vector3((shape.rings[0].x + shape.rings[0].y) / 2f, 0f, (shape.rings[0].z + shape.rings[0].w) / 2f));
            for (int k = 1; k <= last; k++)
            {
                var high = Corners(k, shape.heights[k]);
                for (int i = 0; i < 4; i++)
                {
                    int j = (i + 1) % 4;
                    var side = (low[i] + low[j] + high[i] + high[j]) / 4f - mid;
                    side.y = 0f;
                    var n = Vector3.Cross(low[j] - low[i], high[i] - low[i]).normalized;
                    bool pitched = Mathf.Abs(n.y) > 0.35f;
                    Quad(low[i], low[j], high[j], high[i], pitched ? shape.roof : shape.wall, (byte)(shape.windows && !pitched ? 1 : 0), side.normalized + Vector3.up * (pitched ? 1f : 0f));
                }
                low = high;
            }
            Quad(low[0], low[1], low[2], low[3], shape.roof, 0, Vector3.up);
        }

        // ------------------------------------------------------------------ the stills
        /// <summary>The view from the deck (B1520), with only the land and buildings a phone or a 3 GB iPad would have
        /// in memory drawn for real, as in play.</summary>
        static void TowerShots(string dir)
        {
            var look = UnityEngine.Object.FindFirstObjectByType<WorldLookout>(FindObjectsInactive.Include);
            if (look == null) { Debug.LogWarning("[World] tower stills: no lookout"); return; }
            var cam = ShotCamera(60f, 3000f);
            cam.nearClipPlane = 0.2f;
            var land = UnityEngine.Object.FindObjectsByType<Terrain>(FindObjectsInactive.Include, FindObjectsSortMode.None);
            var reach = land.Select(t => t.treeDistance).ToArray();
            float fogFrom = RenderSettings.fogStartDistance, fogTo = RenderSettings.fogEndDistance;
            void Shot(string name, float bearing, float down, float out_ = 9.6f, float fov = 60f)
            {
                float a = bearing * Mathf.Deg2Rad;
                cam.fieldOfView = fov;
                cam.transform.SetPositionAndRotation(look.deck + new Vector3(Mathf.Sin(a) * out_, 1.65f, Mathf.Cos(a) * out_), Quaternion.Euler(down, bearing, 0f));
                Render(cam, $"{dir}/world-tower-{name}.png", 1280, 720);
            }
            void Inside(string name)                       // along the deck: benches, rail, piers and the view past them
            {
                cam.fieldOfView = 68f;
                cam.transform.SetPositionAndRotation(look.deck + new Vector3(-0.5f, 1.65f, -9.2f), Quaternion.Euler(3f, 292f, 0f));
                Render(cam, $"{dir}/world-tower-{name}.png", 1280, 720);
            }
            void Outside(string name, Vector3 from, Vector3 at, float fov)
            {
                cam.fieldOfView = fov;
                cam.transform.SetPositionAndRotation(from, Quaternion.LookRotation(at - from));
                Render(cam, $"{dir}/world-tower-{name}.png", 1280, 720);
            }
            try
            {
                Ranch.RanchMemory.CheckBegin();
                Ranch.RanchMemory.CheckStart(look.deck, 1650f, 1450f);
                // the two towers from the street and the air (B1542)
                Vector3 foot = look.deck + Vector3.down * ObsDeck, tv = new Vector3(2784f, 34.9f, 3794f);
                Outside("look-obs", foot + new Vector3(-34f, 2.2f, -118f), foot + new Vector3(0f, 100f, 0f), 84f);
                Outside("look-obs-foot", foot + new Vector3(-9f, 1.9f, -33f), foot + new Vector3(0f, 7f, 0f), 60f);
                Outside("look-tv", tv + new Vector3(-30f, 2.2f, -118f), tv + new Vector3(0f, 58f, 0f), 62f);
                Outside("look-tv-foot", tv + new Vector3(-10f, 1.9f, -36f), tv + new Vector3(0f, 9f, 0f), 60f);
                Outside("look-both", foot + new Vector3(210f, 150f, -330f), (foot + tv) / 2f + Vector3.up * 85f, 52f);
                // the rock bluffs round the city from the street, along them and at the corner (B1556)
                Vector3 On(float x, float z, float up) => new Vector3(x, GroundAt(x, z) + up, z);
                Outside("bluffs", On(3300f, 4432f, 1.8f), On(3420f, 4470f, 22f), 66f);
                Outside("bluffs-corner", On(4240f, 4425f, 3f), On(4460f, 4460f, 40f), 66f);
                Outside("bluffs-air", On(3000f, 4150f, 95f), On(2700f, 4490f, 60f), 60f);
                cam.fieldOfView = 60f;
                Shot("southwest-before", look.deckYaw, 6f);
                if (!look.StillShow(cam, 1450f)) { Debug.LogError("[World] tower stills: vista FAIL"); return; }
                Shot("southwest-after", look.deckYaw, 6f);
                Shot("arrive", look.deckYaw, 4f, 7.2f);
                Shot("south", 185f, 6f);
                Shot("west", 262f, 6f);
                Shot("northwest", 300f, 6f);
                Shot("north", 0f, 6f);
                Shot("east", 90f, 6f);
                Inside("deck");
                Shot("ranch-zoom", look.deckYaw, 2.5f, 10.4f, 16f);
                cam.transform.SetPositionAndRotation(look.deck + new Vector3(-1.5f, 1.65f, -8.6f), Quaternion.LookRotation(new Vector3(1.4f, -0.1f, 5f)));
                Render(cam, $"{dir}/world-tower-lift-deck.png", 1280, 720);
                cam.transform.SetPositionAndRotation(look.hallSpot + new Vector3(1f, 1.65f, -2.4f), Quaternion.LookRotation(new Vector3(-1f, -0.1f, 3.4f)));
                Render(cam, $"{dir}/world-tower-lift-hall.png", 1280, 720);
                look.StillPaint(global::Rider.Seasons.Season.Winter, 0f);
                global::Rider.Seasons.Look.Apply(global::Rider.Seasons.Season.Winter);
                look.StillPaint(global::Rider.Seasons.Season.Winter, 0f);
                Shot("winter", look.deckYaw, 6f);
                global::Rider.Seasons.Look.Restore();
                look.StillPaint(global::Rider.Seasons.Season.Spring, 0f);
                look.StillHide();

                Ranch.RanchMemory.CheckStart(look.deck, 900f, 650f);
                foreach (var t in land) t.treeDistance = 350f;
                look.StillShow(cam, 650f);
                Shot("ipad-southwest", look.deckYaw, 6f);
                Shot("ipad-north", 0f, 6f);
                look.StillHide();
                for (int i = 0; i < land.Length; i++) land[i].treeDistance = reach[i];

                Ranch.RanchMemory.CheckStart(look.deck, 1650f, 1450f);
                look.StillShow(cam, 1450f);
                TowerNight(look, () => { Shot("night", look.deckYaw, 6f); Inside("night-deck"); });
            }
            finally
            {
                look.StillHide();
                for (int i = 0; i < land.Length; i++) land[i].treeDistance = reach[i];
                RenderSettings.fogStartDistance = fogFrom;
                RenderSettings.fogEndDistance = fogTo;
                Ranch.RanchMemory.CheckEnd();
                UnityEngine.Object.DestroyImmediate(cam.gameObject);
            }
        }

        static void TowerNight(WorldLookout look, Action draw)
        {
            var clock = UnityEngine.Object.FindFirstObjectByType<global::Ranch.RanchClock>();
            var sun = clock != null ? clock.GetComponent<Light>() : null;
            var flags = System.Reflection.BindingFlags.Instance | System.Reflection.BindingFlags.NonPublic | System.Reflection.BindingFlags.Public;
            var start = typeof(global::Ranch.RanchClock).GetMethod("Start", flags);
            var apply = typeof(global::Ranch.RanchClock).GetMethod("Apply", flags);
            if (sun == null || start == null || apply == null) { Debug.LogWarning("[World] tower night still: no day clock"); return; }
            typeof(global::Ranch.RanchClock).GetField("sun", flags)?.SetValue(clock, sun);         // Awake does not run in the editor
            var keep = (rot: clock.transform.rotation, color: sun.color, power: sun.intensity, shadow: sun.shadowStrength,
                sky: RenderSettings.skybox, a1: RenderSettings.ambientSkyColor, a2: RenderSettings.ambientEquatorColor,
                a3: RenderSettings.ambientGroundColor, fog: RenderSettings.fogColor, refl: RenderSettings.reflectionIntensity,
                hour: clock.hour, day: clock.day);
            try
            {
                clock.day = 1;
                start.Invoke(clock, null);
                clock.hour = 21f;
                apply.Invoke(clock, null);
                look.StillPaint(global::Rider.Seasons.Season.Spring, 1f);
                draw();
            }
            finally
            {
                look.StillPaint(global::Rider.Seasons.Season.Spring, 0f);
                clock.hour = keep.hour; clock.day = keep.day;
                clock.transform.rotation = keep.rot;
                sun.color = keep.color; sun.intensity = keep.power; sun.shadowStrength = keep.shadow;
                RenderSettings.skybox = keep.sky;
                RenderSettings.ambientSkyColor = keep.a1; RenderSettings.ambientEquatorColor = keep.a2; RenderSettings.ambientGroundColor = keep.a3;
                RenderSettings.fogColor = keep.fog; RenderSettings.reflectionIntensity = keep.refl;
            }
        }
    }
}
