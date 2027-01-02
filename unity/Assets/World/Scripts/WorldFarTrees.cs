using System;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.Rendering;

namespace World
{
    /// <summary>
    /// Trees past the last one a small device draws (B1984). A phone or tablet with 3 or 4 GB draws the land's own trees out to
    /// 350 m (Ranch.RanchBootstrap.FitTerrain), and past that a wood was paint on the ground: from the saddle every far
    /// wood lay flat. Here each piece of land's far trees are put into one mesh: the same crossed pictures the game's own far
    /// trees are, at the same spots, sizes and turns, with the same material, so the seasons and both looks dress
    /// them with the rest, and where a real tree gives way to one of these nothing changes. They thin out with distance
    /// and are gone by about 1,150 m, over the treetops painted on the ground (WorldFarWoods in WorldTerrainFar.hlsl).
    /// One draw for a piece of land, or two where pines carry snow; about 0.6 MB a piece with the copy Unity keeps to refill it. Does nothing where the land's own trees are drawn further.
    /// </summary>
    public class WorldFarTrees : MonoBehaviour
    {
        const float OnlyUnder = 700f;            // where the land's own trees go further than this, nothing is added
        const float Overlap = 12f;               // drawn a little before the real one goes: it is the same picture in the same place
        const float AllFor = 200f, ThinOver = 600f;      // past the real ones: all of them so far, then fewer and fewer
        const float TileIn = 1000f, TileOut = 1150f;     // pieces of land, by their nearest edge
        const int Most = 1500;                   // trees from one piece of land; the Dark Forest has 7,000 on one
        const float Step = 4f;                   // the camera goes this far before a piece is looked at again

        /// <summary>All pieces stand at one spot: Ranch/Leaf gives each object its own shade of green from its place, so two
        /// pieces of land with their own places would meet in a straight line. At this one the shade is the middle one.</summary>
        static readonly Vector3 Home = new Vector3(12.2f, 0.1f, 0.1f);

        struct Corner { public Vector3 at; public uint normal, uv; }
        static readonly VertexAttributeDescriptor[] Layout =
        {
            new VertexAttributeDescriptor(VertexAttribute.Position, VertexAttributeFormat.Float32, 3),
            new VertexAttributeDescriptor(VertexAttribute.Normal, VertexAttributeFormat.SNorm8, 4),
            new VertexAttributeDescriptor(VertexAttribute.TexCoord0, VertexAttributeFormat.UNorm16, 2),
        };
        const uint Up = 127u << 8;               // (0, 1, 0), as the far pictures' own normals
        const MeshUpdateFlags Quiet = MeshUpdateFlags.DontValidateIndices | MeshUpdateFlags.DontRecalculateBounds | MeshUpdateFlags.DontNotifyMeshUsers | MeshUpdateFlags.DontResetBoneBounds;

        /// <summary>A tree kind's far pictures, read from its prefab once.</summary>
        class Card { public Renderer look; public Vector3[] at; public uint[] uv; public int[] tris; }
        static readonly Dictionary<GameObject, Card> cards = new Dictionary<GameObject, Card>();
        static bool unread;

        class Piece
        {
            public Terrain land;
            public TerrainData data;
            public GameObject go;
            public Mesh mesh;
            public MeshRenderer shown;
            public Bounds box;
            public Card[] kinds;                 // the kinds on it, and the material each had when it was made
            public Material[] had;
            public int subs;
            public Vector2[] at;                 // its trees, in the order of their materials
            public float[] thin;                 // 0 to 1: the order they thin out in
            public ushort[] first;
            public byte[] kind, sub;
            public Vector3 seen = new Vector3(1e6f, 0f, 0f);
            public float seenEnd = -1f;
        }

        readonly Dictionary<Terrain, Piece> pieces = new Dictionary<Terrain, Piece>();
        readonly List<Terrain> order = new List<Terrain>(), gone = new List<Terrain>();
        readonly List<Terrain> missing = new List<Terrain>();
        readonly HashSet<TerrainData> bare = new HashSet<TerrainData>();
        static readonly List<Corner> corners = new List<Corner>();
        static ushort[] tris = new ushort[0];
        float lookAt;
        int next;
        static WorldFarTrees playing;

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]
        static void Begin()
        {
            var go = new GameObject("World far trees");
            DontDestroyOnLoad(go);
            playing = go.AddComponent<WorldFarTrees>();
        }

        void LateUpdate()
        {
            var cam = Camera.main;
            if (cam == null) return;
            float end = WorldFarGround.TreesEnd;
            if (Time.unscaledTime >= lookAt)
            {
                lookAt = Time.unscaledTime + 0.5f;
                Look(cam.transform.position, end);
            }
            if (pieces.Count == 0 && missing.Count == 0) return;
            // One piece a frame: a new one, or the next one the camera has moved for.
            if (missing.Count > 0)
            {
                var land = missing[missing.Count - 1];
                missing.RemoveAt(missing.Count - 1);
                if (land != null && !pieces.ContainsKey(land)) Add(land, cam.transform.position, end);
                return;
            }
            for (int i = 0; i < order.Count; i++)
            {
                next = (next + 1) % order.Count;
                if (!pieces.TryGetValue(order[next], out var p)) continue;
                if (!SameLook(p)) { Drop(order[next]); lookAt = 0f; return; }
                Vector3 moved = cam.transform.position - p.seen;
                moved.y = 0f;
                if (moved.sqrMagnitude < Step * Step && p.seenEnd == end) continue;
                Fill(p, cam.transform.position, end);
                return;
            }
        }

        void OnDestroy() { Clear(); }

        void Clear()
        {
            gone.Clear();
            gone.AddRange(pieces.Keys);
            foreach (var t in gone) Drop(t);
            missing.Clear();
        }

        /// <summary>RanchMemory has let this piece of land go. Nothing here may keep hold of it, or it can't be freed: the treeless
        /// pieces noted in `bare` were kept for the whole ride, one more for every stretch of desert, sea or city passed (B2042).</summary>
        public static void Forget(TerrainData data)
        {
            if (playing == null || ReferenceEquals(data, null)) return;
            playing.bare.Remove(data);
            foreach (var kv in playing.pieces)
                if (ReferenceEquals(kv.Value.data, data)) { playing.Drop(kv.Key); break; }
        }

        /// <summary>Which pieces of land want their far trees: the ones in reach, while they are drawn. The Observation Tower
        /// has far woods of its own and stops drawing the land (WorldLookout).</summary>
        void Look(Vector3 eye, float end)
        {
            missing.Clear();
            bool any = end > 1f && end < OnlyUnder && global::Ranch.RanchMemory.Shed < 2;           // up to 9 MB, given back at the second step
            gone.Clear();
            foreach (var kv in pieces)
                if (!any || !Wanted(kv.Key) || kv.Key.terrainData != kv.Value.data || Gap(kv.Key, eye) > TileOut) gone.Add(kv.Key);
            foreach (var t in gone) Drop(t);
            if (!any) { bare.Clear(); corners.Clear(); corners.TrimExcess(); return; }
            foreach (var t in Terrain.activeTerrains)
                if (Wanted(t) && !pieces.ContainsKey(t) && !bare.Contains(t.terrainData) && Gap(t, eye) < TileIn) missing.Add(t);
            missing.Sort((a, b) => Gap(b, eye).CompareTo(Gap(a, eye)));          // the nearest is taken first, from the end
        }

        static bool Wanted(Terrain t) => t != null && t.isActiveAndEnabled && t.drawHeightmap && t.drawTreesAndFoliage && t.terrainData != null;

        static float Gap(Terrain t, Vector3 eye)
        {
            Vector3 o = t.transform.position, size = t.terrainData.size;
            float dx = Mathf.Max(0f, Mathf.Max(o.x - eye.x, eye.x - (o.x + size.x))), dz = Mathf.Max(0f, Mathf.Max(o.z - eye.z, eye.z - (o.z + size.z)));
            return Mathf.Sqrt(dx * dx + dz * dz);
        }

        static void Let(UnityEngine.Object o)
        {
            if (o == null) return;
            if (Application.isPlaying) Destroy(o); else DestroyImmediate(o);
        }

        void Drop(Terrain t)
        {
            if (!pieces.TryGetValue(t, out var p)) return;
            pieces.Remove(t);
            order.Remove(t);
            Let(p.mesh);
            Let(p.go);
        }

        static bool SameLook(Piece p)
        {
            for (int i = 0; i < p.kinds.Length; i++)
                if (p.kinds[i] != null && (p.kinds[i].look == null || p.kinds[i].look.sharedMaterial != p.had[i])) return false;
            return true;
        }

        /// <summary>The flat pictures a tree kind has far off; null for brush and junipers, too low to be seen from there.</summary>
        static Card CardOf(GameObject prefab)
        {
            if (prefab == null) return null;
            if (cards.TryGetValue(prefab, out var card)) return card;
            var far = prefab.transform.Find("LOD1");
            var mf = far != null ? far.GetComponentInChildren<MeshFilter>(true) : null;
            var look = mf != null ? mf.GetComponent<MeshRenderer>() : null;
            if (look != null && mf.sharedMesh != null && mf.sharedMesh.vertexCount <= 24)          // two or three flat cards, nothing heavier
            {
                if (!mf.sharedMesh.isReadable)
                {
                    if (!unread) Debug.LogWarning("[World] far trees: the picture cards can't be read, far woods stay flat: " + mf.sharedMesh.name);
                    unread = true;
                }
                else
                {
                    var m = prefab.transform.worldToLocalMatrix * mf.transform.localToWorldMatrix;
                    var at = mf.sharedMesh.vertices;
                    var uv = mf.sharedMesh.uv;
                    card = new Card { look = look, at = at, uv = new uint[at.Length], tris = mf.sharedMesh.triangles };
                    for (int i = 0; i < at.Length; i++)
                    {
                        at[i] = m.MultiplyPoint3x4(at[i]);
                        card.uv[i] = (uint)Mathf.RoundToInt(Mathf.Clamp01(uv[i].x) * 65535f) | (uint)Mathf.RoundToInt(Mathf.Clamp01(uv[i].y) * 65535f) << 16;
                    }
                }
            }
            cards[prefab] = card;
            return card;
        }

        static float Chance(int k)
        {
            unchecked
            {
                uint x = (uint)(k + 1) * 2654435761u;
                x ^= x >> 15; x *= 2246822519u; x ^= x >> 13;
                return (x & 0xFFFFFF) / 16777216f;
            }
        }

        void Add(Terrain land, Vector3 eye, float end)
        {
            var data = land.terrainData;
            if (data == null) return;
            var protos = data.treePrototypes;
            var kinds = new Card[protos.Length];
            var had = new Material[protos.Length];
            var looks = new List<Material>();
            var subOf = new int[protos.Length];
            for (int i = 0; i < protos.Length; i++)
            {
                kinds[i] = CardOf(protos[i].prefab);
                had[i] = kinds[i] != null ? kinds[i].look.sharedMaterial : null;
                if (had[i] == null) { kinds[i] = null; continue; }
                subOf[i] = looks.IndexOf(had[i]);
                if (subOf[i] < 0) { subOf[i] = looks.Count; looks.Add(had[i]); }
            }
            if (looks.Count == 0) { bare.Add(data); return; }
            var trees = data.treeInstances;
            int count = 0;
            foreach (var t in trees) if (kinds[t.prototypeIndex] != null) count++;
            if (count == 0) { bare.Add(data); return; }
            float share = Mathf.Min(1f, (float)Most / count);

            var p = new Piece { land = land, data = data, kinds = kinds, had = had, subs = looks.Count };
            var at = new List<Vector2>(Most + 100);
            var thin = new List<float>(Most + 100);
            var first = new List<ushort>(Most + 100);
            var kind = new List<byte>(Most + 100);
            var sub = new List<byte>(Most + 100);
            corners.Clear();
            Vector3 origin = land.transform.position, size = data.size;
            Vector3 lo = Vector3.one * float.MaxValue, hi = -lo;
            int indices = 0;
            for (int s = 0; s < looks.Count; s++)
                for (int i = 0; i < trees.Length; i++)
                {
                    var t = trees[i];
                    var card = kinds[t.prototypeIndex];
                    if (card == null || subOf[t.prototypeIndex] != s) continue;
                    if (share < 1f && Chance(i * 3 + 1) >= share) continue;
                    if (corners.Count + card.at.Length > 65000) break;
                    Vector3 foot = origin + Vector3.Scale(t.position, size) - Home;
                    at.Add(new Vector2(foot.x + Home.x, foot.z + Home.z));
                    thin.Add(Chance(i));
                    first.Add((ushort)corners.Count);
                    kind.Add((byte)t.prototypeIndex);
                    sub.Add((byte)s);
                    indices += card.tris.Length;
                    float sin = Mathf.Sin(t.rotation), cos = Mathf.Cos(t.rotation);
                    for (int c = 0; c < card.at.Length; c++)
                    {
                        float x = card.at[c].x * t.widthScale, z = card.at[c].z * t.widthScale;
                        var v = foot + new Vector3(x * cos + z * sin, card.at[c].y * t.heightScale, z * cos - x * sin);
                        lo = Vector3.Min(lo, v);
                        hi = Vector3.Max(hi, v);
                        corners.Add(new Corner { at = v, normal = Up, uv = card.uv[c] });
                    }
                }
            p.at = at.ToArray();
            p.thin = thin.ToArray();
            p.first = first.ToArray();
            p.kind = kind.ToArray();
            p.sub = sub.ToArray();
            p.box = new Bounds((lo + hi) / 2f, hi - lo);
            p.mesh = new Mesh { name = "Far trees " + land.name, hideFlags = HideFlags.DontSave };
            p.mesh.MarkDynamic();
            p.mesh.SetVertexBufferParams(corners.Count, Layout);
            p.mesh.SetVertexBufferData(corners, 0, 0, corners.Count, 0, Quiet);
            p.mesh.SetIndexBufferParams(indices, IndexFormat.UInt16);
            p.mesh.subMeshCount = p.subs;
            p.mesh.bounds = p.box;
            if (tris.Length < indices) tris = new ushort[indices + 2048];
            p.go = new GameObject("Far trees") { hideFlags = HideFlags.DontSave };
            p.go.transform.SetParent(transform, false);
            p.go.transform.position = Home;
            p.go.AddComponent<MeshFilter>().sharedMesh = p.mesh;
            p.shown = p.go.AddComponent<MeshRenderer>();
            p.shown.sharedMaterials = looks.ToArray();
            p.shown.shadowCastingMode = ShadowCastingMode.Off;
            p.shown.receiveShadows = false;
            p.shown.lightProbeUsage = LightProbeUsage.BlendProbes;
            p.shown.reflectionProbeUsage = ReflectionProbeUsage.Off;
            pieces[land] = p;
            order.Add(land);
            Fill(p, eye, end);
        }

        /// <summary>Picks the trees past the end of the real ones, as seen from here.</summary>
        static void Fill(Piece p, Vector3 eye, float end)
        {
            p.seen = eye;
            p.seenEnd = end;
            float from = Mathf.Max(0f, end - Overlap);
            int n = 0, tree = 0;
            var starts = new SubMeshDescriptor(0, 0) { bounds = p.box, vertexCount = p.mesh.vertexCount };
            if (!(p.shown.enabled = from > 0f)) return;
            // the corners first, then where each material's part starts and ends
            for (int s = 0; s < p.subs; s++)
            {
                int began = n;
                for (; tree < p.at.Length && p.sub[tree] == s; tree++)
                {
                    float dx = p.at[tree].x - eye.x, dz = p.at[tree].y - eye.z, d = dx * dx + dz * dz;
                    float last = end + AllFor + ThinOver * p.thin[tree];
                    if (d < from * from || d > last * last) continue;
                    int f = p.first[tree];
                    var t = p.kinds[p.kind[tree]].tris;
                    for (int i = 0; i < t.Length; i++) tris[n++] = (ushort)(f + t[i]);
                }
                starts.indexStart = began;
                starts.indexCount = n - began;
                p.mesh.SetSubMesh(s, starts, Quiet);
            }
            if (n > 0) p.mesh.SetIndexBufferData(tris, 0, 0, n, Quiet);
            p.shown.enabled = n > 0;
        }

        /// <summary>The build's stills: all far trees at once for this spot, where real ones end at `end`. Hand the result to StillHide.</summary>
        public static WorldFarTrees StillShow(Vector3 eye, float end)
        {
            var w = new GameObject("World far trees") { hideFlags = HideFlags.DontSave }.AddComponent<WorldFarTrees>();
            w.Look(eye, end);
            var todo = new List<Terrain>(w.missing);
            foreach (var t in todo) w.Add(t, eye, end);
            int drawn = 0;
            foreach (var p in w.pieces.Values) drawn += p.at.Length;
            Debug.Log($"[World] far trees: {w.pieces.Count} pieces of land, {drawn} trees kept for past {end:F0} m");
            if (drawn == 0) Debug.LogError("[World] far trees FAIL: none past the real ones");
            return w;
        }

        public static void StillHide(WorldFarTrees w)
        {
            if (w == null) return;
            w.Clear();
            DestroyImmediate(w.gameObject);
        }
    }
}
