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
    /// Makes the copy of the whole world that shows from the top of the Observation Tower (B1520), and puts the lookout
    /// itself (WorldLookout) into the scene. Everything is made from what the scene build already has: the height and
    /// ground-paint rasters, the tree list and the placed buildings. Saved to Resources/WorldVista, which no scene
    /// object points at, so it is only in memory while someone stands on the deck.
    /// It keeps the world's fine detail (B1731; user, Dec 26, 2026: "finer detail - not the limited view detail
    /// previously instructed"): the ground paint and the folds of the land at their full 2.3 m, every single tree, and
    /// every building, barn and fence in its real shape and colors, only without parts too small to see from up here.
    /// </summary>
    public static partial class WorldBuilder
    {
        const float ObsDeck = 212f;                // the deck floor over the street: OBS_DECK in Tools/world/build_landmarks.py (B1570)
        const string VistaFolder = "Assets/Resources/WorldVista";
        const int VistaRim = 5;                    // tiles of mirrored land past the map's edge, with woods
        const float VistaTreeReach = 6500f;        // mirrored woods out to this far from the tower

        [StructLayout(LayoutKind.Sequential)]
        struct GroundVert { public Vector3 pos; public uint normal; }
        [StructLayout(LayoutKind.Sequential)]
        struct SolidVert { public Vector3 pos; public uint normal; public Color32 color; public ushort away, spare; }
        [StructLayout(LayoutKind.Sequential)]
        struct CopyVert { public ushort x, y, z, one; public uint normal; public Color32 color; }
        [StructLayout(LayoutKind.Sequential)]
        struct TreeVert { public ushort x, y, z, code; public Color32 kind; }

        static readonly VertexAttributeDescriptor[] GroundLayout =
        {
            new VertexAttributeDescriptor(VertexAttribute.Position, VertexAttributeFormat.Float32, 3),
            new VertexAttributeDescriptor(VertexAttribute.Normal, VertexAttributeFormat.SNorm8, 4),
        };
        static readonly VertexAttributeDescriptor[] CopyLayout =
        {
            new VertexAttributeDescriptor(VertexAttribute.Position, VertexAttributeFormat.Float16, 4),
            new VertexAttributeDescriptor(VertexAttribute.Normal, VertexAttributeFormat.SNorm8, 4),
            new VertexAttributeDescriptor(VertexAttribute.Color, VertexAttributeFormat.UNorm8, 4),
        };
        static readonly VertexAttributeDescriptor[] TreeLayout =
        {
            new VertexAttributeDescriptor(VertexAttribute.Position, VertexAttributeFormat.Float16, 4),
            new VertexAttributeDescriptor(VertexAttribute.Color, VertexAttributeFormat.UNorm8, 4),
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
            VistaPaint(splat, trees, layers);
            VistaGroundPieces(look.deck);
            VistaWoods(trees, look.deck);
            VistaBuildings(places, look.deck);
            EditorUtility.SetDirty(vista);
            Debug.Log($"[World] vista: {vista.ground.Length} land pieces, {vista.beyond.Length} past the edge, {vista.trees.Length} + {vista.beyondTrees.Length} woods, "
                + $"{vista.copies.Length} building models at {vista.placedModel.Length} spots, {vistaBytes / 1048576f:F1} MB, deck at {look.deck}, built in {(DateTime.Now - began).TotalSeconds:F0} s");
            vista = null;
        }

        // ------------------------------------------------------------------ helpers
        static uint PackNormal(Vector3 n)
        {
            n.Normalize();
            uint B(float f) => (uint)(byte)(sbyte)Mathf.RoundToInt(Mathf.Clamp(f, -1f, 1f) * 127f);
            return B(n.x) | (B(n.y) << 8) | (B(n.z) << 16);
        }

        static void VistaKeep(UnityEngine.Object o, UnityEngine.Object home = null)
        {
            var so = new SerializedObject(o);
            var p = so.FindProperty("m_IsReadable");
            if (p != null) { p.boolValue = false; so.ApplyModifiedPropertiesWithoutUndo(); }       // one copy on the device, not two
            AssetDatabase.AddObjectToAsset(o, home != null ? home : vista);
        }

        static Mesh VistaMesh<T>(string name, List<T> verts, List<ushort> tris, VertexAttributeDescriptor[] layout, int stride, Bounds? box = null) where T : struct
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
            // Unity can't measure half-float corners: a box left at one point hid whole woods whose middle was out of the picture
            if (box.HasValue)
            {
                m.SetSubMesh(0, new SubMeshDescriptor(0, tris.Count) { bounds = box.Value, vertexCount = verts.Count }, quiet);
                m.bounds = box.Value;
            }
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
        static TextureFormat VistaFormat =>
            EditorUserBuildSettings.activeBuildTarget == BuildTarget.iOS || EditorUserBuildSettings.activeBuildTarget == BuildTarget.Android
                ? TextureFormat.ASTC_6x6 : TextureFormat.BC7;

        static Texture2D VistaTexture(string name, Color32[] px, int n, bool linear, TextureWrapMode wrap, UnityEngine.Object home)
        {
            var t = new Texture2D(n, n, TextureFormat.RGBA32, true, linear) { name = name, wrapMode = wrap, filterMode = FilterMode.Trilinear, anisoLevel = 8 };
            t.SetPixels32(px);
            t.Apply(true, false);
            EditorUtility.CompressTexture(t, VistaFormat, TextureCompressionQuality.Fast);
            vistaBytes += UnityEngine.Profiling.Profiler.GetRuntimeMemorySizeLong(t);
            VistaKeep(t, home);
            return t;
        }

        static Color32[] Halved(Color32[] px, int n)
        {
            int m = n / 2;
            var to = new Color32[m * m];
            for (int r = 0; r < m; r++)
                for (int c = 0; c < m; c++)
                {
                    Color32 p = px[2 * r * n + 2 * c], q = px[2 * r * n + 2 * c + 1], u = px[(2 * r + 1) * n + 2 * c], v = px[(2 * r + 1) * n + 2 * c + 1];
                    to[r * m + c] = new Color32((byte)((p.r + q.r + u.r + v.r + 2) / 4), (byte)((p.g + q.g + u.g + v.g + 2) / 4),
                        (byte)((p.b + q.b + u.b + v.b + 2) / 4), (byte)((p.a + q.a + u.a + v.a + 2) / 4));
                }
            return to;
        }

        /// <summary>The ground paint at the game's own 2.3 m, and beside it the lay of the land at the same size: slopes,
        /// where trees stand (their shade on the ground), and how open to the sky each spot is. Devices with 3 GB get
        /// theirs at half the size (WorldLookout).</summary>
        static void VistaPaint(byte[] splat, float[] trees, TerrainLayer[] layers)
        {
            int n = meta.tiles * meta.splatRes, L = meta.layers.Length;
            float cell = 2f * meta.half / n;
            var a = new Color32[n * n];
            var b = new Color32[n * n];
            var lay = new Color32[n * n];
            var height = new float[n * n];
            System.Threading.Tasks.Parallel.For(0, n, r =>
            {
                for (int c = 0; c < n; c++)
                {
                    int at = (r * n + c) * L, total = 0;
                    for (int k = 0; k < L; k++) total += splat[at + k];
                    byte Part(int s) => (byte)(s * 255 / total);
                    a[r * n + c] = total == 0 ? new Color32(255, 0, 0, 0) : new Color32(Part(splat[at]), Part(splat[at + 1]), Part(splat[at + 2]), Part(splat[at + 3]));
                    b[r * n + c] = total == 0 ? new Color32(0, 0, 0, 0) : new Color32(Part(splat[at + 4]), Part(splat[at + 5] + splat[at + 6]), Part(splat[at + 7]), Part(splat[at + 8]));
                    height[r * n + c] = (H(r, c) + H(r, c + 1) + H(r + 1, c) + H(r + 1, c + 1)) / 4f;
                }
            });

            // the height of the land round each spot (33 m each way), along and then across
            const int wide = 14;
            float[] Blurred(float[] from, int step, int across)
            {
                var to = new float[from.Length];
                System.Threading.Tasks.Parallel.For(0, n, line =>
                {
                    int start = line * across;
                    double run = 0;
                    for (int i = -wide; i <= wide; i++) run += from[start + Mathf.Clamp(i, 0, n - 1) * step];
                    for (int i = 0; i < n; i++)
                    {
                        to[start + i * step] = (float)(run / (2 * wide + 1));
                        run += from[start + Mathf.Min(i + wide + 1, n - 1) * step] - from[start + Mathf.Max(i - wide, 0) * step];
                    }
                });
                return to;
            }
            var around = Blurred(Blurred(height, 1, n), n, 1);

            // the shade under each crown, soft at its rim
            var shade = new byte[n * n];
            for (int k = 0; k + 4 < trees.Length; k += 5)
            {
                float radius = VistaCard[Mathf.Clamp((int)trees[k + 2], 0, VistaCard.Length - 1)].z * trees[k + 3];
                float u = (trees[k] + meta.half) / cell - 0.5f, v = (trees[k + 1] + meta.half) / cell - 0.5f, size = radius / cell;
                for (int r = Mathf.Max(0, Mathf.FloorToInt(v - size)); r <= Mathf.Min(n - 1, Mathf.CeilToInt(v + size)); r++)
                    for (int c = Mathf.Max(0, Mathf.FloorToInt(u - size)); c <= Mathf.Min(n - 1, Mathf.CeilToInt(u + size)); c++)
                    {
                        float d = Mathf.Sqrt((c - u) * (c - u) + (r - v) * (r - v)) / size;
                        byte dark = (byte)(255f * Mathf.Clamp01((1f - d) * 2.2f));
                        if (dark > shade[r * n + c]) shade[r * n + c] = dark;
                    }
            }

            System.Threading.Tasks.Parallel.For(0, n, r =>
            {
                for (int c = 0; c < n; c++)
                {
                    float sx = (H(r, c + 1) + H(r + 1, c + 1) - H(r, c) - H(r + 1, c)) / (2f * cell);
                    float sz = (H(r + 1, c) + H(r + 1, c + 1) - H(r, c) - H(r, c + 1)) / (2f * cell);
                    float len = Mathf.Sqrt(1f + sx * sx + sz * sz);
                    // the square root keeps gentle slopes apart, which a byte would otherwise round to steps
                    byte Lean(float s) => (byte)Mathf.RoundToInt(127.5f + 127.5f * Mathf.Sign(s) * Mathf.Sqrt(Mathf.Abs(s)));
                    float open = Mathf.Clamp01(0.7f + (height[r * n + c] - around[r * n + c]) / 9f);
                    lay[r * n + c] = new Color32(Lean(-sx / len), Lean(-sz / len), shade[r * n + c], (byte)(255f * open));
                }
            });

            var art = layers.Take(L).Select(l => l != null ? l.diffuseTexture : null).ToArray();
            var full = ScriptableObject.CreateInstance<WorldVistaPaint>();
            AssetDatabase.CreateAsset(full, VistaFolder + "/Paint.asset");
            full.layersA = VistaTexture("Vista layers A", a, n, true, TextureWrapMode.Mirror, full);
            full.layersB = VistaTexture("Vista layers B", b, n, true, TextureWrapMode.Mirror, full);
            full.relief = VistaTexture("Vista relief", lay, n, true, TextureWrapMode.Mirror, full);
            full.art = art.Select((t, i) => t != null ? ArtCopy(t, "Vista " + meta.layers[i], 512, full) : null).ToArray();
            EditorUtility.SetDirty(full);
            var small = ScriptableObject.CreateInstance<WorldVistaPaint>();
            AssetDatabase.CreateAsset(small, VistaFolder + "/PaintSmall.asset");
            small.layersA = VistaTexture("Vista layers A", Halved(a, n), n / 2, true, TextureWrapMode.Mirror, small);
            small.layersB = VistaTexture("Vista layers B", Halved(b, n), n / 2, true, TextureWrapMode.Mirror, small);
            small.relief = VistaTexture("Vista relief", Halved(lay, n), n / 2, true, TextureWrapMode.Mirror, small);
            small.art = art.Select((t, i) => t != null ? ArtCopy(t, "Vista " + meta.layers[i], 256, small) : null).ToArray();
            EditorUtility.SetDirty(small);
        }

        /// <summary>A ground texture at a smaller size, for land that no loaded piece near the tower has.</summary>
        static Texture2D ArtCopy(Texture t, string name, int size, UnityEngine.Object home) =>
            VistaTexture(name, Pixels(t, size), size, false, TextureWrapMode.Repeat, home);

        /// <summary>A texture's own pixels (sRGB) at some size, whatever its import settings.</summary>
        static Color32[] Pixels(Texture t, int size)
        {
            var was = RenderTexture.active;
            var rt = RenderTexture.GetTemporary(size, size, 0, RenderTextureFormat.ARGB32, RenderTextureReadWrite.sRGB);
            Graphics.Blit(t, rt);
            RenderTexture.active = rt;
            var read = new Texture2D(size, size, TextureFormat.RGBA32, false, false);
            read.ReadPixels(new Rect(0, 0, size, size), 0, 0);
            read.Apply();
            RenderTexture.active = was;
            RenderTexture.ReleaseTemporary(rt);
            var px = read.GetPixels32();
            UnityEngine.Object.DestroyImmediate(read);
            return px;
        }

        /// <summary>The copied land near the tower lies this far under the real ground. The city's asphalt is only 10 cm over
        /// the ground, too little to tell apart from the deck: sand showed through the streets (build 3519).</summary>
        const float UnderStreets = 0.6f;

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
                    h[r, c] = VistaHeight(x, z) - (d < 10f ? UnderStreets : 0f);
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
                    });
                }
            for (int r = 0; r < side - 1; r++)
                for (int c = 0; c < side - 1; c++)
                {
                    int i = r * side + c;
                    tris.Add((ushort)i); tris.Add((ushort)(i + side)); tris.Add((ushort)(i + 1));
                    tris.Add((ushort)(i + 1)); tris.Add((ushort)(i + side)); tris.Add((ushort)(i + side + 1));
                }
            return VistaMesh(name, verts, tris, GroundLayout, 16);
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

        /// <summary>Ground squares along a tile this far from the tower: 5 m each under the city, 19 m at the other end of the
        /// world. The folds between them are in the relief texture.</summary>
        static int VistaQuads(float away) => away < 1000f ? 128 : away < 2200f ? 80 : away < 4200f ? 48 : 32;

        static void VistaGroundPieces(Vector3 eye)
        {
            int T = meta.tiles, center = T / 2;
            float Away(float x0, float z0, float size) => new Vector2(x0 + size / 2f - eye.x, z0 + size / 2f - eye.z).magnitude;
            var pieces = new List<Mesh>();
            var names = new List<string>();
            for (int tz = 0; tz < T; tz++)
                for (int tx = 0; tx < T; tx++)
                {
                    if (TileMaxHeight(tx, tz) < -16f) continue;          // open sea: the water is opaque there
                    float x0 = -meta.half + tx * meta.tile, z0 = -meta.half + tz * meta.tile;
                    pieces.Add(LandPiece($"Land {tx:D2},{tz:D2}", x0, z0, meta.tile, VistaQuads(Away(x0, z0, meta.tile)), 30f, false));
                    names.Add(tx == center && tz == center ? "" : $"World Tile {tx:D2},{tz:D2}");
                }
            vista.ground = pieces.ToArray();
            vista.groundTile = names.ToArray();

            var past = new List<Mesh>();
            for (int tz = -VistaRim; tz < T + VistaRim; tz++)
                for (int tx = -VistaRim; tx < T + VistaRim; tx++)
                {
                    if (tx >= 0 && tz >= 0 && tx < T && tz < T) continue;
                    float x0 = -meta.half + tx * meta.tile, z0 = -meta.half + tz * meta.tile;
                    var m = LandPiece($"Past {tx},{tz}", x0, z0, meta.tile, Mathf.Min(48, VistaQuads(Away(x0, z0, meta.tile)) / 2), 40f, true);
                    if (m != null) past.Add(m);
                }
            // and on to the horizon in bigger pieces
            float big = VistaRim * meta.tile, from = -meta.half - big;       // 3 km pieces
            int wide = Mathf.RoundToInt((2f * meta.half + 2f * big) / big);
            for (int bz = -3; bz < wide + 3; bz++)
                for (int bx = -3; bx < wide + 3; bx++)
                {
                    if (bx >= 0 && bz >= 0 && bx < wide && bz < wide) continue;
                    var m = LandPiece($"Far {bx},{bz}", from + bx * big, from + bz * big, big, 24, 120f, true);
                    if (m != null) past.Add(m);
                }
            vista.beyond = past.ToArray();
        }

        // ------------------------------------------------------------------ the woods
        static float Chance(int k)
        {
            unchecked
            {
                uint x = (uint)k * 2654435761u;
                x ^= x >> 15; x *= 2246822519u; x ^= x >> 13;
                return (x & 0xFFFFFF) / 16777216f;
            }
        }

        // half the width, the bottom and the crown radius (m) of each tree kind's far card at scale 1, in world.json's
        // order; w is the card's top. ReadCards checks them against the far-tree models themselves.
        static readonly Vector4[] VistaCard =
        {
            new Vector4(8f, 0f, 6.2f, 16f), new Vector4(8f, 0f, 7.4f, 16f), new Vector4(8f, 0f, 6f, 16f), new Vector4(8f, 0f, 7.6f, 16f),
            new Vector4(8f, 0f, 8f, 16f), new Vector4(10f, 0f, 3.6f, 20f), new Vector4(8f, 0f, 3.2f, 16f), new Vector4(8f, 0f, 7.6f, 16f),
        };

        /// <summary>The size of each kind's far card, from its model (Imp_*.fbx).</summary>
        static void ReadCards()
        {
            for (int k = 0; k < VistaCard.Length && k < meta.protos.Length; k++)
            {
                var model = AssetDatabase.LoadAssetAtPath<GameObject>($"{Art}/Models/Imp_{meta.protos[k]}.fbx");
                if (model == null) { Debug.LogError("[World] vista FAIL: no far card for " + meta.protos[k]); continue; }
                var lo = Vector3.one * float.MaxValue;
                var hi = -lo;
                foreach (var mf in model.GetComponentsInChildren<MeshFilter>(true))
                    foreach (var v in mf.sharedMesh.vertices)
                    {
                        var p = mf.transform.localToWorldMatrix.MultiplyPoint3x4(v);
                        lo = Vector3.Min(lo, p);
                        hi = Vector3.Max(hi, p);
                    }
                VistaCard[k] = new Vector4((hi.x - lo.x) / 2f, lo.y, VistaCard[k].z, hi.y);
            }
            vista.cards = (Vector4[])VistaCard.Clone();
            Debug.Log("[World] vista tree cards: " + string.Join(", ", VistaCard.Select((c, i) => $"{meta.protos[i]} {c}")));
        }

        class Wood
        {
            public Vector3 at;                       // the piece's middle: its trees are placed from there
            public readonly List<TreeVert> verts = new List<TreeVert>();
            public readonly List<ushort> tris = new List<ushort>();
            public Vector3 lo = Vector3.one * float.MaxValue, hi = Vector3.one * float.MinValue;
            public Mesh Done(string name)
            {
                var box = new Bounds((lo + hi) / 2f, hi - lo);
                box.Expand(60f);                     // the trees are opened out from their feet by their shader
                return VistaMesh(name, verts, tris, TreeLayout, 12, box);
            }
        }

        /// <summary>One tree: four corners at its foot, which World/Vista Tree opens out toward the camera.</summary>
        static bool AddTree(Wood s, float x, float z, int kind, float scale, int k)
        {
            if (IsBrush(kind, scale)) return false;                    // knee-high brush is not seen from a far tile (B1984)
            float y = VistaHeight(x, z);
            if (y < 0f || s.verts.Count > 65530) return false;
            kind = Mathf.Clamp(kind, 0, VistaCard.Length - 1);
            // the height variety BuildTile gives the real tree there
            float tall = Mathf.Repeat(Mathf.Sin(treeData[k] * 12.9898f + treeData[k + 1] * 78.233f) * 43758.55f, 1f);
            var color = new Color32((byte)Mathf.RoundToInt(scale / 4f * 255f), (byte)(255f * (0.68f + 0.32f * Chance(k * 7 + 3))), (byte)(255f * tall), (byte)(snowPines.Contains(k) ? (Chance(k + 9) < 0.5f ? 89 : 166) : Chance(k + 9) < 0.5f ? 0 : 255));
            int first = s.verts.Count;
            var foot = new Vector3(x, y, z) - s.at;
            s.lo = Vector3.Min(s.lo, foot);
            s.hi = Vector3.Max(s.hi, foot);
            for (int i = 0; i < 4; i++)
                s.verts.Add(new TreeVert
                {
                    x = Mathf.FloatToHalf(x - s.at.x), y = Mathf.FloatToHalf(y - 0.15f - s.at.y), z = Mathf.FloatToHalf(z - s.at.z),
                    code = Mathf.FloatToHalf(kind * 4 + i), kind = color,
                });
            foreach (int i in new[] { 0, 1, 2, 2, 1, 3 }) s.tris.Add((ushort)(first + i));
            return true;
        }

        static void VistaWoods(float[] trees, Vector3 eye)
        {
            int T = meta.tiles, kept = 0, brush = 0;
            var by = BucketTrees(trees);
            for (int k = 0; k + 4 < trees.Length; k += 5) if (IsBrush((int)trees[k + 2], trees[k + 3])) brush++;      // left out on purpose
            var done = new List<Mesh>();
            var names = new List<string>();
            var spots = new List<Vector3>();
            ReadCards();
            float Away(float x, float z) => Mathf.Sqrt((x - eye.x) * (x - eye.x) + (z - eye.z) * (z - eye.z));
            Wood At(int tx, int tz)
            {
                float cx = -meta.half + (tx + 0.5f) * meta.tile, cz = -meta.half + (tz + 0.5f) * meta.tile;
                return new Wood { at = new Vector3(cx, VistaHeight(cx, cz), cz) };
            }
            for (int tz = 0; tz < T; tz++)
                for (int tx = 0; tx < T; tx++)
                {
                    if (by[tx, tz].Count == 0) continue;
                    // each tree, in as many pieces as they need
                    var s = At(tx, tz);
                    void Close()
                    {
                        if (s.tris.Count == 0) return;
                        done.Add(s.Done($"Woods {tx:D2},{tz:D2}"));
                        names.Add(tx == T / 2 && tz == T / 2 ? "" : $"World Tile {tx:D2},{tz:D2}");
                        spots.Add(s.at);
                    }
                    foreach (int k in by[tx, tz])
                    {
                        if (s.verts.Count > 65500) { Close(); s = At(tx, tz); }
                        if (AddTree(s, trees[k], trees[k + 1], (int)trees[k + 2], trees[k + 3], k)) kept++;
                    }
                    Close();
                }
            vista.trees = done.ToArray();
            vista.treeTile = names.ToArray();
            vista.treeAt = spots.ToArray();

            // Past the edge: the map's own woods mirrored. The city and bare hills lie by the edge, and their mirror
            // image would be empty, so there other wooded land of the map stands instead.
            var wooded = Enumerable.Range(0, T * T).Where(i => by[i % T, i / T].Count > 2000 && by[i % T, i / T].Count < 3600).ToList();
            if (wooded.Count == 0) wooded = Enumerable.Range(0, T * T).OrderByDescending(i => by[i % T, i / T].Count).Take(12).ToList();
            var past = new List<Mesh>();
            var pastAt = new List<Vector3>();
            int mirrored = 0;
            for (int tz = -VistaRim; tz < T + VistaRim; tz++)
                for (int tx = -VistaRim; tx < T + VistaRim; tx++)
                {
                    if (tx >= 0 && tz >= 0 && tx < T && tz < T) continue;
                    var s = At(tx, tz);
                    float away = Away(s.at.x, s.at.z);
                    if (away > VistaTreeReach) continue;
                    int sx = tx < 0 ? -1 - tx : tx >= T ? 2 * T - 1 - tx : tx, sz = tz < 0 ? -1 - tz : tz >= T ? 2 * T - 1 - tz : tz;
                    bool flipX = sx != tx, flipZ = sz != tz;
                    if (by[sx, sz].Count < 900 && s.at.y > 0f)
                    {
                        int pick = wooded[(int)(Chance(tx * 31 + tz * 977 + 5000) * wooded.Count)];
                        sx = pick % T; sz = pick / T;
                    }
                    float ox = -meta.half + sx * meta.tile, oz = -meta.half + sz * meta.tile;
                    float nx = -meta.half + tx * meta.tile, nz = -meta.half + tz * meta.tile;
                    float share = away < 3500f ? 0.8f : 0.55f;
                    foreach (int k in by[sx, sz])
                    {
                        float u = trees[k] - ox, v = trees[k + 1] - oz;
                        float x = nx + (flipX ? meta.tile - u : u), z = nz + (flipZ ? meta.tile - v : v);
                        if (Chance(k + 1) >= share) continue;
                        if (AddTree(s, x, z, (int)trees[k + 2], trees[k + 3], k)) mirrored++;
                    }
                    if (s.tris.Count > 0) { past.Add(s.Done($"Past woods {tx},{tz}")); pastAt.Add(s.at); }
                }
            vista.beyondTrees = past.ToArray();
            vista.beyondTreeAt = pastAt.ToArray();
            Debug.Log($"[World] vista woods: {kept} of {trees.Length / 5} trees, {mirrored} more past the edge");
            if (kept < (trees.Length / 5 - brush) * 0.97f) Debug.LogError("[World] vista FAIL: the far woods lost trees");
        }

        // ------------------------------------------------------------------ the buildings
        /// <summary>One placed model as the far view shows it: its real shape in a mesh, or a flat sheet (a street, a
        /// paved block), or a low line (a fence, a vineyard row) for things thinner than a pixel up close.</summary>
        class Shape
        {
            public Mesh mesh;
            public int index;
            public bool flat;
            public Vector3 lo, hi;
            public float fill;                       // how much of a line's side view is solid
            public Color paint;
        }

        static readonly System.Text.RegularExpressions.Regex VistaSkip = new System.Text.RegularExpressions.Regex(
            "^(Cave|Mer|Coral|Kelp|LmCanal|Canal|PowerLine|UtilityPole|StreetLamp|Mine Track|FrozenLake|ShopDoor|Reeds|TreeGrate|Sails)");
        static readonly System.Text.RegularExpressions.Regex VistaWindows = new System.Text.RegularExpressions.Regex("^(City|LM_|Lm|Shop_)");
        static readonly System.Text.RegularExpressions.Regex VistaGlass = new System.Text.RegularExpressions.Regex("glass|window|pane", System.Text.RegularExpressions.RegexOptions.IgnoreCase);
        const int CopyVerts = 6000;                  // corners of one model at most; past it its smallest parts merge
        const byte PartWall = 1, PartGlass = 2;      // a wall whose texture has rows of windows; a window that lights up at night

        static void VistaBuildings(Transform places, Vector3 eye)
        {
            var shapes = new Dictionary<string, Shape>();
            var groups = new List<Mesh>();
            var models = new List<Mesh>();
            var which = new List<int>();
            var at = new List<Vector3>();
            var turn = new List<Quaternion>();
            var size = new List<Vector3>();
            var s = new SolidMesh();
            int sheets = 0, lines = 0;
            // near ones first, so each group is one ring of the world
            var all = places.Cast<Transform>().Where(p => !VistaSkip.IsMatch(p.name))
                .Select(p => (p, away: new Vector2(p.position.x - eye.x, p.position.z - eye.z).magnitude)).OrderBy(p => p.away).ToList();
            var farModel = new List<int>();              // every building, also those round the tower, for the player on the ground (B1728)
            var farAt = new List<Vector3>();
            foreach (var (place, away) in all)
            {
                if (!shapes.TryGetValue(place.name, out var shape))
                {
                    try { shape = MeasureShape(place); }
                    catch (Exception e) { Debug.LogWarning($"[World] vista: no shape for {place.name}: {e.Message}"); }
                    shapes[place.name] = shape;
                    if (shape != null && shape.mesh != null) { shape.index = models.Count; models.Add(shape.mesh); }
                }
                if (shape == null) continue;
                if (shape.mesh != null)
                {
                    farModel.Add(shape.index);
                    farAt.Add(place.position);
                }
                if (away <= 400f) continue;              // the tower's view has the real ones there
                if (shape.mesh != null)
                {
                    which.Add(shape.index);
                    at.Add(place.position);
                    turn.Add(place.rotation);
                    size.Add(place.lossyScale);
                    continue;
                }
                AddShape(s, shape, place, away);
                if (shape.flat) sheets++; else lines++;
                if (s.verts.Count > 60000) { groups.Add(SolidDone("Buildings " + groups.Count, s)); s = new SolidMesh(); }
            }
            if (s.tris.Count > 0) groups.Add(SolidDone("Buildings " + groups.Count, s));
            vista.buildings = groups.ToArray();
            vista.copies = models.ToArray();
            vista.placedModel = which.ToArray();
            vista.placedAt = at.ToArray();
            vista.placedTurn = turn.ToArray();
            vista.placedSize = size.ToArray();
            var far = ScriptableObject.CreateInstance<WorldFarPlaces>();
            far.models = vista.copies;
            far.placed = farModel.ToArray();
            far.at = farAt.ToArray();
            AssetDatabase.CreateAsset(far, VistaFolder + "/FarPlaces.asset");
            Debug.Log($"[World] far places: {far.placed.Length} buildings have a simple shape for far off, {far.models.Sum(m => m.vertexCount * 16L + m.GetIndexCount(0) * 2L) / 1048576f:F1} MB");
            Debug.Log($"[World] vista buildings: {which.Count} copies of {models.Count} models ({models.Sum(m => (long)m.vertexCount)} corners), {sheets} streets and paved blocks, {lines} fences and rows");
        }

        // One texture's pixels at a small size, for the color of each part of a model.
        const int SwatchSize = 64;
        static readonly Dictionary<Texture, Color[]> swatches = new Dictionary<Texture, Color[]>();
        static Color[] Swatch(Texture t)
        {
            if (!swatches.TryGetValue(t, out var px)) swatches[t] = px = Pixels(t, SwatchSize).Select(c => ((Color)c).linear).ToArray();
            return px;
        }

        /// <summary>All a model shows, three corners to a triangle in the place's own space, with each triangle's color.</summary>
        static void Triangles(Transform place, List<Vector3> pts, List<Color> paint, List<byte> part)
        {
            var into = place.worldToLocalMatrix;
            var verts = new List<Vector3>();
            var uvs = new List<Vector2>();
            var idx = new List<int>();
            // of a model with simpler shapes for far off, only the full one
            var simpler = new HashSet<Renderer>(place.GetComponentsInChildren<LODGroup>(true).SelectMany(g => g.GetLODs().Skip(1)).SelectMany(l => l.renderers));
            foreach (var g in place.GetComponentsInChildren<LODGroup>(true)) simpler.ExceptWith(g.GetLODs()[0].renderers);
            foreach (var mf in place.GetComponentsInChildren<MeshFilter>(true))
            {
                var r = mf.GetComponent<MeshRenderer>();
                var mesh = mf.sharedMesh;
                if (r != null && simpler.Contains(r)) continue;
                if (r == null || !r.enabled || mesh == null || mf.name.EndsWith("_Goods") || mf.name.EndsWith("_Inside") || mf.name.EndsWith("_Alley") || mf.name.EndsWith("_Trim") || mf.GetComponentInParent<WorldSpin>(true) != null) continue;
                var to = into * mf.transform.localToWorldMatrix;
                bool mirrored = to.determinant < 0f;
                mesh.GetVertices(verts);
                mesh.GetUVs(0, uvs);
                var mats = r.sharedMaterials;
                for (int sub = 0; sub < mesh.subMeshCount; sub++)
                {
                    if (mesh.GetTopology(sub) != MeshTopology.Triangles) continue;
                    var mat = sub < mats.Length ? mats[sub] : null;
                    Color tint = Color.gray.linear, plain = tint;
                    Color[] px = null;
                    var tile = new Vector4(1f, 1f, 0f, 0f);
                    bool glass = false;
                    if (mat != null)
                    {
                        Color c = mat.HasProperty("_BaseColor") ? mat.GetColor("_BaseColor") : Color.gray;
                        glass = VistaGlass.IsMatch(mat.name);
                        if (c.a < 0.5f)                              // clear glass shows the dark of the room; shade sheets nothing
                        {
                            if (!glass) continue;
                            c = new Color(0.2f, 0.25f, 0.3f);
                        }
                        plain = tint = c.linear;
                        var map = c.a >= 0.5f && mat.HasProperty("_BaseMap") ? mat.GetTexture("_BaseMap") : null;
                        if (map != null)
                        {
                            plain = AverageColor(map).linear * tint;
                            if (uvs.Count == verts.Count)
                            {
                                px = Swatch(map);
                                Vector2 many = mat.GetTextureScale("_BaseMap"), from = mat.GetTextureOffset("_BaseMap");
                                tile = new Vector4(many.x, many.y, from.x, from.y);
                            }
                        }
                    }
                    mesh.GetIndices(idx, sub);
                    for (int i = 0; i + 2 < idx.Count; i += 3)
                    {
                        int ia = idx[i], ib = idx[i + 1], ic = idx[i + 2];
                        if (mirrored) (ib, ic) = (ic, ib);
                        pts.Add(to.MultiplyPoint3x4(verts[ia]));
                        pts.Add(to.MultiplyPoint3x4(verts[ib]));
                        pts.Add(to.MultiplyPoint3x4(verts[ic]));
                        Color c = plain;
                        bool rows = false;
                        if (px != null)
                        {
                            // the piece of the texture this part wears; a texture repeated across it is its plain color
                            Vector2 a = uvs[ia], b = uvs[ib], d = uvs[ic];
                            float span = Mathf.Max(Mathf.Max(Mathf.Abs(a.x - b.x), Mathf.Abs(a.x - d.x)) * Mathf.Abs(tile.x), Mathf.Max(Mathf.Abs(a.y - b.y), Mathf.Abs(a.y - d.y)) * Mathf.Abs(tile.y));
                            rows = span > 0.9f;
                            if (!rows)
                            {
                                var mid = (a + b + d) / 3f;
                                Color sum = Color.clear;
                                foreach (var q in new[] { mid, (mid + a) / 2f, (mid + b) / 2f, (mid + d) / 2f })
                                {
                                    int u = Mathf.Clamp((int)(Mathf.Repeat(q.x * tile.x + tile.z, 1f) * SwatchSize), 0, SwatchSize - 1);
                                    int v = Mathf.Clamp((int)(Mathf.Repeat(q.y * tile.y + tile.w, 1f) * SwatchSize), 0, SwatchSize - 1);
                                    sum += px[v * SwatchSize + u] / 4f;
                                }
                                c = sum * tint;
                            }
                        }
                        paint.Add(c.gamma);
                        part.Add(glass ? PartGlass : rows || px == null ? PartWall : (byte)0);
                    }
                }
            }
        }

        /// <summary>What the far view shows for a placed model, or null for things too small to see from the tower.</summary>
        static Shape MeasureShape(Transform place)
        {
            var pts = new List<Vector3>();
            var paint = new List<Color>();
            var part = new List<byte>();
            Triangles(place, pts, paint, part);
            if (pts.Count == 0) return null;
            var lo = pts[0];
            var hi = pts[0];
            foreach (var p in pts) { lo = Vector3.Min(lo, p); hi = Vector3.Max(hi, p); }
            var grown = place.localScale;
            float tall = (hi.y - lo.y) * grown.y, wx = (hi.x - lo.x) * grown.x, wz = (hi.z - lo.z) * grown.z;
            float longest = Mathf.Max(wx, wz), thinnest = Mathf.Min(wx, wz);
            var shape = new Shape { lo = lo, hi = hi };
            if (longest > 500f || Mathf.Max(longest, tall) < 2.4f) return null;

            Color all = Color.clear, up = Color.clear;
            float area = 0f, covered = 0f, side = 0f;
            for (int t = 0; t < paint.Count; t++)
            {
                var n = Vector3.Cross(pts[t * 3 + 1] - pts[t * 3], pts[t * 3 + 2] - pts[t * 3]) * 0.5f;
                float a = n.magnitude;
                all += paint[t] * a;
                area += a;
                side += (wx > wz ? Mathf.Abs(n.z) : Mathf.Abs(n.x)) * 0.5f;       // front and back count once
                if (Mathf.Abs(n.y) < 0.7f * a) continue;
                covered += Mathf.Abs(n.y);
                up += paint[t] * Mathf.Abs(n.y);
            }
            if (area <= 0f) return null;
            if (tall < 1.5f && wx * wz > 100f && thinnest > 6f)
            {
                // a street, a paved block: one flat sheet, if it really covers its square
                if (covered >= 0.6f * (hi.x - lo.x) * (hi.z - lo.z))
                {
                    shape.flat = true;
                    shape.paint = up / covered;
                    return shape;
                }
                if (!GroundsCheck.IsStreetEdge(place.name)) return null;             // the street round a park keeps its shape (B1867)
            }
            if (tall < 0.5f) return null;
            if (tall < 2.6f && thinnest < 1.2f && longest > 2.4f)
            {
                shape.fill = Mathf.Clamp(side / (Mathf.Max(hi.x - lo.x, hi.z - lo.z) * (hi.y - lo.y)), 0.25f, 1f);
                shape.paint = all / area;
                return shape;
            }
            bool rows = tall > 9f && VistaWindows.IsMatch(place.name);
            for (int t = 0; t < part.Count; t++)
            {
                if (part[t] != PartWall) continue;
                var n = Vector3.Cross(pts[t * 3 + 1] - pts[t * 3], pts[t * 3 + 2] - pts[t * 3]) * 0.5f;
                if (!rows || n.magnitude < 12f || Mathf.Abs(n.y) > 0.2f * n.magnitude) part[t] = 0;
            }
            float cell = 0.25f / Mathf.Max(0.2f, Mathf.Max(grown.x, grown.z));
            List<CopyVert> verts;
            List<ushort> tris;
            while (!Merged(pts, paint, part, cell, out verts, out tris)) cell *= 1.35f;
            if (tris.Count == 0) return null;
            shape.mesh = VistaMesh("Copy " + place.name, verts, tris, CopyLayout, 16, new Bounds((lo + hi) / 2f, hi - lo));
            return shape;
        }

        /// <summary>A model with every corner inside one small box drawn together, which drops parts too small to see
        /// from the tower. False when it still has too many corners.</summary>
        static bool Merged(List<Vector3> pts, List<Color> paint, List<byte> part, float cell, out List<CopyVert> verts, out List<ushort> tris)
        {
            verts = new List<CopyVert>();
            tris = new List<ushort>();
            var boxes = new Dictionary<Vector3Int, int>();
            var middle = new List<Vector3>();
            var count = new List<int>();
            var of = new int[pts.Count];
            for (int i = 0; i < pts.Count; i++)
            {
                var key = Vector3Int.RoundToInt(pts[i] / cell);
                if (!boxes.TryGetValue(key, out int b)) { boxes[key] = b = middle.Count; middle.Add(Vector3.zero); count.Add(0); }
                middle[b] += pts[i];
                count[b]++;
                of[i] = b;
            }
            var seen = new HashSet<(int, int, int)>();
            var made = new Dictionary<(int, int, int), int>();
            for (int t = 0; t < paint.Count; t++)
            {
                int a = of[t * 3], b = of[t * 3 + 1], c = of[t * 3 + 2];
                if (a == b || b == c || a == c) continue;
                // the same triangle from another part, turned to start at its lowest corner
                var turned = a < b && a < c ? (a, b, c) : b < c ? (b, c, a) : (c, a, b);
                if (!seen.Add(turned)) continue;
                var n = Vector3.Cross(pts[t * 3 + 1] - pts[t * 3], pts[t * 3 + 2] - pts[t * 3]).normalized;
                Color32 color = paint[t];
                color.a = part[t];
                int look = (Mathf.RoundToInt(n.x * 6f) + 6) | (Mathf.RoundToInt(n.y * 6f) + 6) << 4 | (Mathf.RoundToInt(n.z * 6f) + 6) << 8;
                int hue = (color.r >> 3) | (color.g >> 3) << 5 | (color.b >> 3) << 10 | color.a << 15;
                foreach (int corner in new[] { a, b, c })
                {
                    if (!made.TryGetValue((corner, look, hue), out int v))
                    {
                        made[(corner, look, hue)] = v = verts.Count;
                        if (v >= CopyVerts) return false;
                        var p = middle[corner] / count[corner];
                        verts.Add(new CopyVert { x = Mathf.FloatToHalf(p.x), y = Mathf.FloatToHalf(p.y), z = Mathf.FloatToHalf(p.z), one = Mathf.FloatToHalf(1f), normal = PackNormal(n), color = color });
                    }
                    tris.Add((ushort)v);
                }
            }
            return true;
        }

        /// <summary>A street sheet, or a fence as a low bar that is as solid as the fence's side view.</summary>
        static void AddShape(SolidMesh s, Shape shape, Transform place, float away)
        {
            var to = place.localToWorldMatrix;
            ushort dist = Mathf.FloatToHalf(away);
            Color32 paint = shape.paint;
            paint.a = 0;
            void Quad(Vector3 a, Vector3 b, Vector3 c, Vector3 d, Vector3 outward)
            {
                uint n = PackNormal(to.MultiplyVector(outward));
                int f = s.verts.Count;
                foreach (var p in new[] { a, b, c, d }) s.verts.Add(new SolidVert { pos = to.MultiplyPoint3x4(p), normal = n, color = paint, away = dist });
                foreach (int i in new[] { 0, 1, 2, 0, 2, 3 }) s.tris.Add((ushort)(f + i));
            }
            Vector3 lo = shape.lo, hi = shape.hi;
            if (shape.flat)
            {
                float y = hi.y + 0.3f;
                Quad(new Vector3(lo.x, y, lo.z), new Vector3(lo.x, y, hi.z), new Vector3(hi.x, y, hi.z), new Vector3(hi.x, y, lo.z), Vector3.up);
                return;
            }
            float bottom = Mathf.Lerp(hi.y, lo.y, shape.fill);
            bool alongX = hi.x - lo.x > hi.z - lo.z;
            float mid = alongX ? (lo.z + hi.z) / 2f : (lo.x + hi.x) / 2f, half = Mathf.Max(0.12f, (alongX ? hi.z - lo.z : hi.x - lo.x) * 0.35f);
            Vector3 Rim(float run, float y, float off) => alongX ? new Vector3(run, y, mid + off) : new Vector3(mid + off, y, run);
            float from = alongX ? lo.x : lo.z, till = alongX ? hi.x : hi.z;
            Vector3 across = alongX ? Vector3.forward : Vector3.right;
            Quad(Rim(from, bottom, half), Rim(from, hi.y, half), Rim(till, hi.y, half), Rim(till, bottom, half), across);
            Quad(Rim(from, bottom, -half), Rim(from, hi.y, -half), Rim(till, hi.y, -half), Rim(till, bottom, -half), -across);
            Quad(Rim(from, hi.y, -half), Rim(from, hi.y, half), Rim(till, hi.y, half), Rim(till, hi.y, -half), Vector3.up);
        }

        /// <summary>Far buildings as the player on the ground sees them (B1728): every real one drawn, then as a phone
        /// draws them, then as on Cooler, from the same spot each time.</summary>
        static void FarPlaceShots(string dir)
        {
            if (!global::Ranch.EditorTools.ShotFilter.Any("world-far-")) return;
            var cam = ShotCamera(60f, 3000f);
            cam.nearClipPlane = 0.2f;
            Vector3 On(float x, float z, float up) => new Vector3(x, GroundAt(x, z) + up, z);
            void Views(string kind, Action<Vector3> set)
            {
                void Shot(string name, Vector3 from, Vector3 at)
                {
                    set(from);
                    cam.transform.SetPositionAndRotation(from, Quaternion.LookRotation(at - from));
                    Render(cam, $"{dir}/world-far-{name}-{kind}.png", 1280, 720);
                }
                Shot("market", On(3050f, 2951f, 1.8f), On(3500f, 3100f, 14f));             // the City Horse Market's gate, over the city
                Shot("pets", On(3228f, 3312f, 1.8f), On(3500f, 3312f, 14f));                // the street at the Pet Adoption Center's door (B1143)
                Shot("road", On(2500f, 2943f, 2.4f), On(3117f, 2943f, 12f));                // riding in from the country
                Shot("skyline", On(2300f, 3000f, 60f), On(3300f, 3300f, 20f));              // the whole city from the air
            }
            try
            {
                Ranch.RanchMemory.CheckBegin(true);
                Views("all", from => Ranch.RanchMemory.CheckStart(from, 1650f, 1450f));
                Views("phone", from => { Ranch.RanchMemory.CheckStart(from, 1650f, 1450f); Ranch.RanchMemory.CheckFar(from, false); });
                Views("cooler", from => { Ranch.RanchMemory.CheckStart(from, 1650f, 1450f); Ranch.RanchMemory.CheckFar(from, true); });
                Views("ipad3gb", from => { Ranch.RanchMemory.CheckStart(from, 900f, 1450f); Ranch.RanchMemory.CheckFar(from, false, true); });
            }
            finally
            {
                Ranch.RanchMemory.CheckEnd();
                UnityEngine.Object.DestroyImmediate(cam.gameObject);
            }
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
                Shot("farm-zoom", 198.2f, 6.3f, 10.4f, 5f);
                Shot("town-zoom", 220.6f, 2.6f, 10.4f, 6f);
                cam.fieldOfView = 60f;                     // B2087: the zoom stills above left it at 6 degrees, so both elevator stills showed a patch of steel door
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
                look.StillShow(cam, 650f, true);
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
