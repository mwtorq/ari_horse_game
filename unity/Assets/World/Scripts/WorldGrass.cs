using System.Collections;
using System.Collections.Generic;
using UnityEngine;

namespace World
{
    /// <summary>
    /// Grows ground cover (the ranch's lawn tufts, tall grass and wildflowers) on world tiles as the player nears
    /// them, from each tile's own ground weights. Done at run time so the app does not carry grass data for
    /// 36 square kilometers. Tiles the player has left are released again and only a few tiles are grown at a
    /// time, so memory stays flat on a long ride (B233: a 3 GB iPad closed while riding to town).
    /// </summary>
    public class WorldGrass : MonoBehaviour
    {
        public GameObject[] prototypes;          // lawn, tall grass, wildflowers
        public Vector4[] sizes;                  // minW, maxW, minH, maxH per prototype
        public float reach = 180f;               // grow a tile when the camera is this close to its edge
        public int detailRes = 512;              // 1.17 m cells on a 600 m tile
        public float drawDistance = 80f;
        public float density = 1f;               // Terrain.detailObjectDensity
        public float countScale = 1f;            // scales the instances per cell
        public int maxGrown = 4;                 // tiles grown at one time (four meet at a corner)
        public Vector2[] streetPlates;           // centers (x, z) of the city's street plates: nothing grows through them
        public Vector4[] streetEdges;            // where nothing grows, as x0, z0, x1, z1: city streets and sidewalks (B1867), floors of buildings (B1984)
        public float streetPlateHalf = 37.4f;    // a plate is 74 m square
        public Vector4[] mowedAreas;              // mowed ground as x0, z0, x1, z1: short lawn only, no tall grass or flowers (B1984)
        public Vector4[] banks;                  // the middle of every river, brook and pond: x, water height, z, half width (B1984)
        public int sedge = -1;                   // the prototype that grows in clumps along their banks, or -1 for none
        public int grain = -1;                   // the prototype that stands close together over the wheat fields, or -1 for none (B1984)
        public int fern = -1;                    // the prototype that stands in drifts on the woods' floor, or -1 for none (B1984)
        public int dry = -1;                     // the prototype that covers dry ground, or -1 for none (B1984)
        public int seed = -1;                    // the prototype that stands in flower over the meadows, or -1 for none (B1984)
        public int stones = -1;                  // the prototype strewn over sand and red rock, or -1 for none (B1984)
        public float[] wheat;                    // the wheat fields, five numbers each: x, z, half length, half width, angle (Tools/world/farm_fields.py)
        public float releaseMargin = 120f;       // a tile is released when the camera is reach + this far from it

        readonly List<Terrain> grown = new List<Terrain>();

        /// <summary>How far the cover is drawn, as a share of drawDistance: 1 normally, less while the device draws a lighter
        /// picture (DeviceFit.HeatGuard, B2042). Grass near the camera is most of its cost on the graphics chip, but every
        /// tuft out to the draw distance is still sent to it.</summary>
        public static float Share { get; private set; } = 1f;

        public static void SetShare(float share)
        {
            share = Mathf.Clamp(share, 0.3f, 1f);
            if (Mathf.Abs(share - Share) < 0.001f) return;
            Share = share;
            TellGround();
            foreach (var g in FindObjectsByType<WorldGrass>(FindObjectsInactive.Include, FindObjectsSortMode.None))
                foreach (var t in g.grown)
                    if (t != null && t.terrainData != null && t.detailObjectDistance > 0f) t.detailObjectDistance = g.drawDistance * Share;
        }

        static readonly int TuftEnd = Shader.PropertyToID("_WorldTuftEnd");
        static float fullReach;

        /// <summary>Tells the ground where the tufts stop: past it the lawn itself shows clumps (WorldTerrainFar.hlsl, B1984).</summary>
        static void TellGround()
        {
            if (fullReach > 0f) Shader.SetGlobalFloat(TuftEnd, fullReach * Share);
        }

        /// <summary>Wheat stands in spring (green) and summer (ripe); it is cut for fall and winter (Rider.Seasons, B1984).</summary>
        public static bool GrainStands { get; private set; } = true;

        public static void SetGrain(bool stands)
        {
            if (stands == GrainStands) return;
            GrainStands = stands;
            // The land already grown is given back, and grows again as the season has it the next time it is looked at.
            foreach (var g in FindObjectsByType<WorldGrass>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                if (!Application.isPlaying || g.grain < 0) continue;
                foreach (var t in g.grown) if (t != null && t.terrainData != null) Release(t);
                g.grown.Clear();
            }
        }

        Terrain[] tiles;

        // Reused for every tile: fresh arrays per tile were garbage the iOS heap never gave back. A tile is filled a band
        // of rows at a time (B2042), so these hold one band, not the whole tile.
        const int Band = 32;
        static int[,] lawnBuf, tallBuf, bloomBuf, sedgeBuf, grainBuf, fernBuf, dryBuf, seedBuf, stoneBuf;
        static float[,] waterBuf, middleBuf;          // the water's height beside each cell, and how far off its middle is

        void Start()
        {
            tiles = GetComponentsInChildren<Terrain>();
            if (SystemInfo.systemMemorySize > 0 && SystemInfo.systemMemorySize <= 3200)
            {
                // 3 GB phones and tablets: coarser cover, drawn nearer, fewer tufts, two tiles at most
                detailRes = Mathf.Min(detailRes, 256);
                drawDistance = Mathf.Min(drawDistance, 45f);
                reach = Mathf.Min(reach, 90f);
                density = Mathf.Min(density, 0.5f);
                countScale = Mathf.Min(countScale, 0.5f);
                maxGrown = Mathf.Min(maxGrown, 2);
            }
            fullReach = drawDistance;
            TellGround();
            StartCoroutine(Watch());
        }

        static float Distance(Terrain t, Vector3 p)
        {
            Vector3 o = t.transform.position, s = t.terrainData.size;
            float dx = Mathf.Max(o.x - p.x, 0f, p.x - (o.x + s.x));
            float dz = Mathf.Max(o.z - p.z, 0f, p.z - (o.z + s.z));
            return Mathf.Sqrt(dx * dx + dz * dz);
        }

        IEnumerator Watch()
        {
            var wait = new WaitForSeconds(0.5f);
            while (true)
            {
                var cam = Camera.main;
                if (cam != null && prototypes != null && prototypes.Length > 0)
                {
                    Vector3 p = cam.transform.position;
                    // let go of tiles the player has left
                    for (int i = grown.Count - 1; i >= 0; i--)
                    {
                        var g = grown[i];
                        if (g != null && g.terrainData == null) { grown.RemoveAt(i); continue; }
                        if (g != null && Distance(g, p) <= reach + releaseMargin) continue;
                        if (g != null) Release(g);
                        grown.RemoveAt(i);
                    }
                    // grow the nearest tile in reach that is not grown yet, one per pass
                    Terrain best = null;
                    float bestD = float.MaxValue;
                    foreach (var t in tiles)
                    {
                        if (t == null || t.terrainData == null || !t.isActiveAndEnabled || grown.Contains(t)) continue;   // unloaded far land (B540)
                        float d = Distance(t, p);
                        if (d <= reach && d < bestD) { best = t; bestD = d; }
                    }
                    if (best != null)
                    {
                        if (grown.Count >= Mathf.Max(1, maxGrown))
                        {
                            // full: swap out the farthest grown tile, but only for a nearer one
                            int far = 0;
                            float farD = -1f;
                            for (int i = 0; i < grown.Count; i++)
                            {
                                float d = Distance(grown[i], p);
                                if (d > farD) { farD = d; far = i; }
                            }
                            if (farD > bestD) { Release(grown[far]); grown.RemoveAt(far); }
                            else best = null;
                        }
                        if (best != null)
                        {
                            // Filling a tile took one long stall, a few tenths of a second on a phone, each time new
                            // land came within reach (B2042). It is now done a band of rows a picture, which nobody
                            // sees: a tile is grown from 180 m and its cover is drawn to 80 m. Land you are already
                            // standing on or beside (the start of play, a map trip) is still filled at once.
                            if (bestD <= drawDistance + 20f) Grow(best);
                            else
                            {
                                var steps = GrowSteps(best);
                                while (steps.MoveNext()) yield return null;
                            }
                            yield return null;
                            continue;                     // look again at once: more tiles may be in reach
                        }
                    }
                }
                yield return wait;
            }
        }

        /// <summary>Give a tile's ground cover back: no prototypes, no detail maps, nothing drawn.</summary>
        public static void Release(Terrain t)
        {
            var td = t.terrainData;
            td.detailPrototypes = new DetailPrototype[0];
            td.SetDetailResolution(32, 32);
            t.detailObjectDistance = 0f;
        }

        /// <summary>Marks the cells of a band of rows that lie in or beside a river with the height of its nearest water.</summary>
        static void FindWater(List<Vector4> shores, float beside, Vector3 corner, Vector3 size, int n, int r0, int rows)
        {
            rows = Mathf.Min(rows, waterBuf.GetLength(0));
            for (int b = 0; b < rows; b++) for (int c = 0; c < n; c++) { waterBuf[b, c] = -1e6f; middleBuf[b, c] = float.MaxValue; }
            float cw = size.x / n, ch = size.z / n;
            foreach (var q in shores)
            {
                float far = q.w + beside;
                int b0 = Mathf.Max(0, Mathf.CeilToInt((q.z - far - corner.z) / ch - 0.5f) - r0), b1 = Mathf.Min(rows - 1, Mathf.FloorToInt((q.z + far - corner.z) / ch - 0.5f) - r0);
                for (int b = b0; b <= b1; b++)
                {
                    float dz = corner.z + (r0 + b + 0.5f) * ch - q.z, half = Mathf.Sqrt(Mathf.Max(0f, far * far - dz * dz));
                    int c0 = Mathf.Max(0, Mathf.CeilToInt((q.x - half - corner.x) / cw - 0.5f)), c1 = Mathf.Min(n - 1, Mathf.FloorToInt((q.x + half - corner.x) / cw - 0.5f));
                    for (int c = c0; c <= c1; c++)
                    {
                        float dx = corner.x + (c + 0.5f) * cw - q.x, d = dx * dx + dz * dz;
                        if (d >= middleBuf[b, c]) continue;
                        middleBuf[b, c] = d;
                        waterBuf[b, c] = q.y;
                    }
                }
            }
        }

        /// <summary>How many clumps of sedge stand in a cell `above` meters over the water beside it.</summary>
        int Sedge(float x, float z, float above, float path, float bare, float snow)
        {
            if (above < -0.1f || path > 0.35f || snow > 0.25f) return 0;
            float stand = Mathf.PerlinNoise(x * 0.085f + 311.7f, z * 0.085f + 57.3f) * 0.68f + Mathf.PerlinNoise(x * 0.47f + 17.9f, z * 0.47f + 143.1f) * 0.32f;
            stand = Mathf.Clamp01((stand - 0.43f) * 5f) * (1f - Mathf.Clamp01((above - 0.2f) / 0.22f)) * (1f - 0.55f * Mathf.Clamp01(bare));
            return Mathf.RoundToInt(stand * (countScale < 0.8f ? 2.2f : 2.6f));
        }

        static float Weight(float[,,] a, int r, int c, int k) => k < 0 ? 0f : a[r, c, k];

        /// <summary>Remove grown cover again (the editor uses this after its screenshots).</summary>
        public static void Clear(Terrain t) => Release(t);

        /// <summary>Grows a tile's cover at once (the editor's stills, and land the player is already on).</summary>
        public void Grow(Terrain t)
        {
            var steps = GrowSteps(t);
            while (steps.MoveNext()) { }
        }

        /// <summary>Grows a tile's cover a band of rows for each step, so play can go on between the steps.</summary>
        IEnumerator GrowSteps(Terrain t)
        {
            if (!grown.Contains(t)) grown.Add(t);
            var td = t.terrainData;
            int ar = td.alphamapResolution;
            var layers = td.terrainLayers;
            int Find(string n)
            {
                for (int i = 0; i < layers.Length; i++)
                    if (layers[i] != null && layers[i].name == n) return i;
                return -1;
            }
            int grass = Find("grass"), meadow = Find("meadow"), field = Find("field"), forest = Find("forest"),
                path = Find("path"), sand = Find("sand"), beach = Find("beach"), rock = Find("rock"), snow = Find("snow"), redrock = Find("redrock");
            bool stony = stones >= 0 && stones < prototypes.Length && (sand >= 0 || redrock >= 0), strewn = false;
            if (grass < 0 && meadow < 0 && field < 0 && !(stony && t.transform.position.y + td.bounds.max.y > 1f)) yield break;  // snow, sea floor: nothing grows

            var protos = new DetailPrototype[prototypes.Length];
            for (int i = 0; i < prototypes.Length; i++)
            {
                Vector4 sz = sizes != null && i < sizes.Length ? sizes[i] : new Vector4(0.8f, 1.3f, 0.75f, 1.25f);
                protos[i] = new DetailPrototype
                {
                    prototype = prototypes[i],
                    usePrototypeMesh = true,
                    renderMode = DetailRenderMode.VertexLit,
                    useInstancing = true,
                    minWidth = sz.x, maxWidth = sz.y, minHeight = sz.z, maxHeight = sz.w,
                    noiseSpread = 0.4f,
                    // Square to the slope it stands on: upright tufts on a hillside stood out of it in flat shelves with bare
                    // steps between them (B1984, build 3766, Pine Brook and the ranger station).
                    alignToGround = i == grain ? 0f : 0.9f,      // wheat grows straight up
                    healthyColor = Color.white,
                    dryColor = new Color(0.95f, 0.94f, 0.86f),
                };
            }
            td.SetDetailResolution(detailRes, 32);
            td.SetDetailScatterMode(DetailScatterMode.InstanceCountMode);
            td.detailPrototypes = protos;

            int n = detailRes;
            if (lawnBuf == null || lawnBuf.GetLength(1) != n)
            {
                lawnBuf = new int[Band, n];
                tallBuf = new int[Band, n];
                bloomBuf = new int[Band, n];
                sedgeBuf = new int[Band, n];
                grainBuf = new int[Band, n];
                fernBuf = new int[Band, n];
                dryBuf = new int[Band, n];
                seedBuf = new int[Band, n];
                stoneBuf = new int[Band, n];
                waterBuf = new float[Band, n];
                middleBuf = new float[Band, n];
            }
            int[,] lawn = lawnBuf, tall = tallBuf, bloom = bloomBuf;
            t.detailObjectDistance = drawDistance * Share;
            t.detailObjectDensity = density;
            Vector3 corner = t.transform.position, size = td.size;
            var rowPlates = new List<float>();                // the x centers of those that cross the row being filled
            var plates = new List<Vector2>();                 // the street plates that reach into this tile
            if (streetPlates != null)
                foreach (var q in streetPlates)
                    if (q.x + streetPlateHalf > corner.x && q.x - streetPlateHalf < corner.x + size.x &&
                        q.y + streetPlateHalf > corner.z && q.y - streetPlateHalf < corner.z + size.z) plates.Add(q);
            var edges = new List<Vector4>();                  // the lawns' street edges that reach into this tile
            var rowEdges = new List<Vector4>();
            if (streetEdges != null)
                foreach (var e in streetEdges)
                    if (e.z > corner.x && e.x < corner.x + size.x && e.w > corner.z && e.y < corner.z + size.z) edges.Add(e);
            var mowed = new List<Vector4>();                   // the mowed areas that reach into this tile
            var rowMowed = new List<Vector4>();
            if (mowedAreas != null)
                foreach (var e in mowedAreas)
                    if (e.z > corner.x && e.x < corner.x + size.x && e.w > corner.z && e.y < corner.z + size.z) mowed.Add(e);
            const float BankReach = 3.5f;                      // how far past a river's own strip its bank is looked for
            var shores = new List<Vector4>();
            if (banks != null && sedge >= 0 && sedge < prototypes.Length)
                foreach (var q in banks)
                    if (q.x + q.w + BankReach > corner.x && q.x - q.w - BankReach < corner.x + size.x &&
                        q.z + q.w + BankReach > corner.z && q.z - q.w - BankReach < corner.z + size.z) shores.Add(q);
            var plots = new List<int>();                       // the wheat fields that reach into this tile
            var rowPlots = new List<int>();
            if (wheat != null && grain >= 0 && grain < prototypes.Length && GrainStands && field >= 0)
                for (int i = 0; i + 4 < wheat.Length; i += 5)
                {
                    float reach = wheat[i + 2] + wheat[i + 3] + 2f;
                    if (wheat[i] + reach > corner.x && wheat[i] - reach < corner.x + size.x &&
                        wheat[i + 1] + reach > corner.z && wheat[i + 1] - reach < corner.z + size.z) plots.Add(i);
                }
            bool sown = plots.Count > 0, woods = fern >= 0 && fern < prototypes.Length && forest >= 0, ferny = false,
                parched = dry >= 0 && dry < prototypes.Length, drying = false, heads = seed >= 0 && seed < prototypes.Length, seeding = false;
            // The ground weights are read a few rows at a time: the whole map at once is tens of megabytes of floats.
            const int Strip = 16;
            float[,,] a = null;
            int stripY = -1, stripH = 0;
            for (int r0 = 0; r0 < n; r0 += Band)
            {
              int rows = Mathf.Min(Band, n - r0);
              if (rows != lawn.GetLength(0))        // a last band that is shorter (no tile has one today)
              {
                  lawn = new int[rows, n]; tall = new int[rows, n]; bloom = new int[rows, n];
              }
              if (shores.Count > 0) FindWater(shores, BankReach, corner, size, n, r0, rows);
              for (int r = r0; r < r0 + rows; r++)
              {
                int b = r - r0;
                int row = Mathf.Min(ar - 1, r * ar / n);
                if (a == null || row < stripY || row >= stripY + stripH)
                {
                    stripY = row;
                    stripH = Mathf.Min(Strip, ar - row);
                    a = td.GetAlphamaps(0, stripY, ar, stripH);
                }
                int ri = row - stripY;
                float cz = corner.z + (r + 0.5f) * size.z / n;
                rowPlates.Clear();
                foreach (var q in plates) if (Mathf.Abs(cz - q.y) < streetPlateHalf) rowPlates.Add(q.x);
                rowEdges.Clear();
                foreach (var e in edges) if (cz > e.y && cz < e.w) rowEdges.Add(e);
                rowMowed.Clear();
                foreach (var e in mowed) if (cz > e.y && cz < e.w) rowMowed.Add(e);
                rowPlots.Clear();
                foreach (int i in plots) if (Mathf.Abs(cz - wheat[i + 1]) < wheat[i + 2] + wheat[i + 3] + 2f) rowPlots.Add(i);
                for (int c = 0; c < n; c++)
                {
                    if (sown) grainBuf[b, c] = 0;
                    if (woods) fernBuf[b, c] = 0;
                    if (parched) dryBuf[b, c] = 0;
                    if (heads) seedBuf[b, c] = 0;
                    if (stony) stoneBuf[b, c] = 0;
                    if (rowPlates.Count > 0 || rowEdges.Count > 0)
                    {
                        float cx = corner.x + (c + 0.5f) * size.x / n;
                        bool street = false;
                        for (int i = 0; i < rowPlates.Count && !street; i++)
                            street = Mathf.Abs(cx - rowPlates[i]) < streetPlateHalf;
                        for (int i = 0; i < rowEdges.Count && !street; i++)
                            street = cx > rowEdges[i].x && cx < rowEdges[i].z;
                        if (street) { lawn[b, c] = tall[b, c] = bloom[b, c] = sedgeBuf[b, c] = 0; continue; }
                    }
                    int ci = Mathf.Min(ar - 1, c * ar / n);
                    // The desert's floor was clean sand from one bush to the next, like a beach (B1984, Mesa Tank and the overlook in build
                    // 3770). Real desert is strewn with broken stone, thick in some places and thin in others, with a clump of
                    // dry bunch grass here and there. Lanes, yards and shores stay clean.
                    float desert = stony ? Weight(a, ri, ci, sand) + Weight(a, ri, ci, redrock) : 0f;
                    int bunch = 0;
                    if (desert > 0.55f && Weight(a, ri, ci, path) < 0.15f && Weight(a, ri, ci, beach) + Weight(a, ri, ci, snow) < 0.1f)
                    {
                        float sx = corner.x + (c + 0.5f) * size.x / n;
                        float lie = Mathf.PerlinNoise(sx * 0.038f + 517.3f, cz * 0.038f + 261.9f) * 0.6f + Mathf.PerlinNoise(sx * 0.17f + 29.7f, cz * 0.17f + 683.1f) * 0.4f;
                        uint q = (uint)((r + Mathf.RoundToInt(corner.z / size.z) * n) * 39916801) ^ (uint)((c + Mathf.RoundToInt(corner.x / size.x) * n) * 86028121);
                        q ^= q >> 13; q *= 0x5bd1e995; q ^= q >> 15;
                        float often = Mathf.Lerp(0.06f, 0.48f, Mathf.Clamp01((lie - 0.42f) * 4f)) * size.x / n / 1.17f, tuft = Mathf.Clamp01((0.50f - lie) * 6f) * 0.10f;
                        bool set = (q & 0xFFFF) / 65535f < often, grows = parched && (q >> 16) / 65535f < tuft;
                        // none on a face too steep to hold them, or under the sea
                        if ((set || grows) && td.GetSteepness((c + 0.5f) / n, (r + 0.5f) / n) < 30f && corner.y + td.GetInterpolatedHeight((c + 0.5f) / n, (r + 0.5f) / n) > 1f)
                        {
                            if (set) { stoneBuf[b, c] = 1; strewn = true; }
                            if (grows) bunch = 2 + (int)(q & 1);
                        }
                    }
                    float g = Weight(a, ri, ci, grass), m = Weight(a, ri, ci, meadow), f = Weight(a, ri, ci, field);
                    // Under the trees, where no grass grows, sword ferns stand in drifts with bare needles between them: the dark
                    // forest's floor was empty from trunk to trunk (B1984, build 3769).
                    if (woods && Weight(a, ri, ci, forest) > 0.5f && Weight(a, ri, ci, path) < 0.12f && Weight(a, ri, ci, rock) + Weight(a, ri, ci, snow) < 0.25f)
                    {
                        float fx = corner.x + (c + 0.5f) * size.x / n;
                        float stand = Mathf.PerlinNoise(fx * 0.055f + 318.3f, cz * 0.055f + 774.1f) * 0.65f + Mathf.PerlinNoise(fx * 0.21f + 91.7f, cz * 0.21f + 43.9f) * 0.35f;
                        uint q = (uint)(r * 39916801) ^ (uint)(c * 86028121);
                        q ^= q >> 13; q *= 0x5bd1e995; q ^= q >> 15;
                        if ((q & 0xFFFF) / 65535f < Mathf.Clamp01((stand - 0.47f) * 5f) * 0.6f * Mathf.Max(0.6f, countScale)) { fernBuf[b, c] = 1; ferny = true; }
                    }
                    // In a wheat field the grain stands close from edge to edge, with no grass between it, and a thin place here
                    // and there. The edge is the field's own line, not the ground paint's 2 m squares.
                    float crop = 0f;
                    if (rowPlots.Count > 0 && f > 0.2f)
                    {
                        float dx = corner.x + (c + 0.5f) * size.x / n;
                        foreach (int i in rowPlots)
                        {
                            float ox = dx - wheat[i], oz = cz - wheat[i + 1], ca = Mathf.Cos(wheat[i + 4]), sa = Mathf.Sin(wheat[i + 4]);
                            float within = Mathf.Min(wheat[i + 2] - Mathf.Abs(ox * ca + oz * sa), wheat[i + 3] - Mathf.Abs(oz * ca - ox * sa));
                            crop = Mathf.Max(crop, Mathf.Clamp01(within * n / size.x + 0.5f));
                        }
                    }
                    if (crop > 0.1f)
                    {
                        float thinner = Mathf.PerlinNoise((corner.x + (c + 0.5f) * size.x / n) * 0.13f + 661.3f, cz * 0.13f + 618.7f);
                        grainBuf[b, c] = Mathf.Max(1, Mathf.RoundToInt(crop * (thinner < 0.24f ? 3f : 5f) * size.x / n / 1.17f * Mathf.Max(0.6f, countScale)));
                        lawn[b, c] = tall[b, c] = bloom[b, c] = sedgeBuf[b, c] = 0;
                        continue;
                    }
                    float bare = Weight(a, ri, ci, path) * 1.6f + Weight(a, ri, ci, sand) + Weight(a, ri, ci, beach) +
                                 Weight(a, ri, ci, rock) + Weight(a, ri, ci, snow) + Weight(a, ri, ci, forest) * 0.6f;
                    float green = Mathf.Clamp01((g + m + f * 0.25f) * (1f - Mathf.Clamp01(bare)));
                    // Summer grass stood bright green on the snowfields wherever a snow cell kept some grass paint
                    // (B1984, build 3738, the igloos and the frozen lake): under snow cover past a fifth it thins, and
                    // past 45% nothing grows through.
                    green *= 1f - Mathf.Clamp01((Weight(a, ri, ci, snow) - 0.2f) / 0.25f);
                    // Lawn tufts stood bright green in clumps on the desert's sand (B1984, build 3743, the rock spires'
                    // basin). On ground more than a quarter sand the grass thins, and past 55% none grows: the desert
                    // floor is bare between its brush. Beaches are their own layer, see below.
                    green *= 1f - Mathf.Clamp01((Weight(a, ri, ci, sand) - 0.25f) / 0.3f);
                    // Red rock grows no lawn, and on a cliff a tuft stands out sideways as a flat green plate (B1984, build 3766,
                    // Hidden Falls): past a third red rock it thins, and where rock shows none holds on steeper than 42 degrees.
                    float stone = Weight(a, ri, ci, redrock);
                    green *= 1f - Mathf.Clamp01((stone - 0.3f) / 0.3f);
                    if (green > 0f && stone + Weight(a, ri, ci, rock) + Weight(a, ri, ci, path) > 0.05f)
                        green *= 1f - Mathf.Clamp01((td.GetSteepness((c + 0.5f) / n, (r + 0.5f) / n) - 32f) / 10f);
                    // Needles and dead leaves keep grass down: single tufts stood bright on the dark forest's floor (B1984,
                    // build 3765). Past 45% forest floor it thins, and past 70% only the ferns set out there grow.
                    green *= 1f - Mathf.Clamp01((Weight(a, ri, ci, forest) - 0.45f) / 0.25f);
                    // Dry country (grass mixed with dirt, straw and sand: Red Bluffs, Juniper Junction, the line camp, the rim of the
                    // snow) is dull olive, and lawn tufts stood on it far apart and bright green, with bare felt between them (B1984,
                    // build 3770). Dry bunch grass in the ground's own color covers it instead, and the lawn gives way to it.
                    float straw = 0f;
                    if (parched)
                    {
                        float dirt = Weight(a, ri, ci, path), dust = Weight(a, ri, ci, sand);
                        float arid = Mathf.Clamp01((dirt * 1.2f + f + dust - 0.22f) / 0.3f) * (1f - Mathf.Clamp01((f - 0.5f) / 0.2f));
                        if (arid > 0f)
                        {
                            green *= 1f - arid;
                            straw = arid * Mathf.Clamp01((g + m + f * 0.25f) * 2.2f) * (1f - Mathf.Clamp01((dirt - 0.34f) / 0.2f)) * (1f - Mathf.Clamp01((dust - 0.36f) / 0.2f)) *
                                (1f - Mathf.Clamp01((Weight(a, ri, ci, beach) + Weight(a, ri, ci, rock)) * 3f)) * (1f - Mathf.Clamp01((Weight(a, ri, ci, snow) - 0.1f) / 0.25f)) *
                                (1f - Mathf.Clamp01((stone - 0.2f) / 0.3f)) * (1f - Mathf.Clamp01((Weight(a, ri, ci, forest) - 0.35f) / 0.25f));
                            if (straw > 0f) straw *= 1f - Mathf.Clamp01((td.GetSteepness((c + 0.5f) / n, (r + 0.5f) / n) - 32f) / 10f);
                        }
                    }
                    // Thin cover (grass fading into sand or beach) came out as one tuft in every cell: an even grid of
                    // stamps over the sand (B1984, build 3737, the Lighthouse's shore). Where the cover is thin the
                    // tufts now gather in patches a few meters across with bare ground between them.
                    float thin = Mathf.Clamp01((0.32f - green) / 0.2f);
                    if (thin > 0f)
                    {
                        float wx = corner.x + (c + 0.5f) * size.x / n;
                        float patch = Mathf.PerlinNoise(wx * 0.11f + 37.3f, cz * 0.11f + 91.7f) * 0.7f + Mathf.PerlinNoise(wx * 0.37f + 5.1f, cz * 0.37f + 8.9f) * 0.3f;
                        green *= Mathf.Lerp(1f, Mathf.Clamp01((patch - 0.44f) * 4.5f) * 2.2f, thin);
                    }
                    // A brook was cut out of plain lawn: short grass ran to a clean edge and on under the water (B1984,
                    // build 3765). Sedge now stands in clumps along the waterline and hangs over it, with gaps between,
                    // and nothing grows on the bed.
                    if (shores.Count > 0)
                    {
                        sedgeBuf[b, c] = 0;
                        float water = waterBuf[b, c];
                        if (water > -1e5f)
                        {
                            float above = corner.y + td.GetInterpolatedHeight((c + 0.5f) / n, (r + 0.5f) / n) - water;
                            if (above < 0.42f) sedgeBuf[b, c] = Sedge(corner.x + (c + 0.5f) * size.x / n, cz, above,
                                Weight(a, ri, ci, path), Weight(a, ri, ci, sand) + Weight(a, ri, ci, beach) + Weight(a, ri, ci, rock), Weight(a, ri, ci, snow));
                            if (above < 0.05f && woods) fernBuf[b, c] = 0;
                            if (above < -0.1f) { lawn[b, c] = tall[b, c] = bloom[b, c] = 0; continue; }
                        }
                    }
                    // On a beach lawn grass lay on the sand as flat green stars, and in stands like heads of lettuce (B1984,
                    // builds 3756 and 3766, Driftwood Cove). Sand stays bare but for the marram and driftwood set out on it.
                    if (thin > 0f && Weight(a, ri, ci, beach) > 0.35f)
                    {
                        lawn[b, c] = tall[b, c] = bloom[b, c] = 0;
                        continue;
                    }
                    uint h = (uint)(r * 73856093) ^ (uint)(c * 19349663) ^ (uint)(t.GetInstanceID() * 83492791);
                    h ^= h >> 13; h *= 0x5bd1e995; h ^= h >> 15;
                    float rnd = (h & 0xFFFF) / 65535f;
                    // One even mix of tufts from fence to fence read as a carpet (B1984, build 3756, Hilltop Lookout). Long
                    // grass stands in drifts 10 to 30 m across with short lawn between, and flowers gather in patches of
                    // their own. About as many tufts in all as before.
                    float gx = corner.x + (c + 0.5f) * size.x / n;
                    float drift = Mathf.PerlinNoise(gx * 0.045f + 411.3f, cz * 0.045f + 207.9f) * 0.68f + Mathf.PerlinNoise(gx * 0.16f + 73.1f, cz * 0.16f + 19.7f) * 0.32f;
                    drift = Mathf.Clamp01((drift - 0.36f) * 3.6f);
                    float flowers = Mathf.Clamp01((Mathf.PerlinNoise(gx * 0.07f + 155.7f, cz * 0.07f + 633.1f) - 0.45f) * 5f);
                    lawn[b, c] = Mathf.RoundToInt(countScale * green * (9f + 4f * rnd) * (g + m * 0.6f + 0.2f) * (1.08f - 0.16f * drift));
                    // One or two lawn tufts alone on the dirt lay there as square green mats (B1984, build 3756, the ridge lane).
                    // Beside a path, and wherever else the cover gives out (build 3765), the lawn stops where it gets that
                    // thin; single clumps of long grass may stand past it.
                    if (lawn[b, c] <= (countScale < 0.8f ? 1 : 2) && (thin > 0f || Weight(a, ri, ci, path) > 0.05f)) lawn[b, c] = 0;
                    tall[b, c] = Mathf.RoundToInt(countScale * green * (m * 7f + f * 2f + g * 1.5f) * (0.6f + 0.8f * rnd) * (0.15f + 1.7f * drift));
                    if (bunch > 0) { dryBuf[b, c] = bunch; drying = true; }
                    else if (straw > 0f)
                    {
                        dryBuf[b, c] = Mathf.RoundToInt(countScale * straw * (5f + 4f * rnd) * (0.4f + 1.1f * drift));
                        drying |= dryBuf[b, c] > 0;
                    }
                    // Every blade of the open land was one of two heights, so wide country read as a lawn (B1984, build 3770, Fern
                    // River and Copper Pond). Where the ground is painted meadow, grass in flower stands knee high in drifts of its
                    // own, in place of as many tufts of long grass. Lawns, yards and towns are painted grass and get none.
                    if (heads && m > 0.2f)
                    {
                        float stand = Mathf.PerlinNoise(gx * 0.031f + 823.9f, cz * 0.031f + 47.3f) * 0.62f + Mathf.PerlinNoise(gx * 0.19f + 331.7f, cz * 0.19f + 512.1f) * 0.38f;
                        stand = Mathf.Clamp01((stand - 0.47f) * 5f) * Mathf.Clamp01((m - 0.2f) / 0.14f) * green;
                        int q = Mathf.FloorToInt(countScale * stand * 2.6f + ((h >> 16) & 0xFF) / 256f * Mathf.Clamp01(stand * 4f));
                        seedBuf[b, c] = q;
                        tall[b, c] = Mathf.Max(0, tall[b, c] - q);
                        seeding |= q > 0;
                    }
                    bloom[b, c] = rnd > 1f - 0.45f * flowers ? Mathf.RoundToInt(green * m * 3f) : 0;
                    // A mowed field or green keeps its short lawn and grows no hand-high clumps or flowers (B1984: the
                    // polo field read as rough pasture).
                    if (rowMowed.Count > 0)
                    {
                        float mx = corner.x + (c + 0.5f) * size.x / n;
                        for (int i = 0; i < rowMowed.Count; i++)
                            if (mx > rowMowed[i].x && mx < rowMowed[i].z) { tall[b, c] = bloom[b, c] = 0; if (parched) dryBuf[b, c] = 0; if (heads) seedBuf[b, c] = 0; break; }
                    }
                }
              }
              td.SetDetailLayer(0, r0, 0, lawn);
              if (prototypes.Length > 1) td.SetDetailLayer(0, r0, 1, tall);
              if (prototypes.Length > 2) td.SetDetailLayer(0, r0, 2, bloom);
              if (shores.Count > 0 && rows == sedgeBuf.GetLength(0)) td.SetDetailLayer(0, r0, sedge, sedgeBuf);
              if (sown && rows == grainBuf.GetLength(0)) td.SetDetailLayer(0, r0, grain, grainBuf);
              if (ferny && rows == fernBuf.GetLength(0)) td.SetDetailLayer(0, r0, fern, fernBuf);
              if (drying && rows == dryBuf.GetLength(0)) td.SetDetailLayer(0, r0, dry, dryBuf);
              if (seeding && rows == seedBuf.GetLength(0)) td.SetDetailLayer(0, r0, seed, seedBuf);
              if (strewn && rows == stoneBuf.GetLength(0)) td.SetDetailLayer(0, r0, stones, stoneBuf);
              yield return null;
              // The land can be unloaded or its cover given back while the player rides on (B540): then there is nothing
              // to finish.
              if (t == null || td == null || t.terrainData != td || !grown.Contains(t) || td.detailResolution != n) yield break;
            }
        }
    }
}
