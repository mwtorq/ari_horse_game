using System;
using System.Collections.Generic;
using System.IO;
using System.IO.Compression;
using System.Linq;
using UnityEditor;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;
using UnityEngine.SceneManagement;

namespace World.EditorTools
{
    /// <summary>
    /// Builds the vast mainland around the ranch: 13 x 13 terrain tiles of 600 m (the ranch's own terrain is the
    /// center tile and is left alone), the coast and sea, region ground (desert, tundra, beaches, forests, fields,
    /// roads) and about 140,000 trees with far billboards. Data comes from Tools/world/make_world.py.
    /// Called by RanchSceneBuilder through reflection after the ranch is built and before the scene is saved.
    /// Unity space: +X east, +Z north, sea level y = 0.
    /// </summary>
    public static partial class WorldBuilder
    {
        const string Root = "Assets/World";
        const string Gen = Root + "/Generated";
        const string Data = Root + "/Data";
        const string Art = Root + "/Art";
        const string RanchArt = "Assets/Ranch/Art";
        const string RanchMats = "Assets/Ranch/Generated/Materials";

        [Serializable] class Place { public string name; public float x, z; }
        [Serializable] class Meta
        {
            public float tile, half, floor, heightScale, seaLevel;
            public int tiles, heightRes, splatRes, treeCount;
            public string[] layers, protos;
            public Place[] placeList;
            public int[] holes;          // terrain holes over the cave passages (B524): grid cell row, column pairs
        }

        // Ground layers: texture base name, tile size (m). grass and path reuse the ranch's own ground so the
        // tiles blend into the ranch with no seam in look.
        static readonly Dictionary<string, (string diff, string nor, float tile)> LayerArt = new Dictionary<string, (string, string, float)>
        {
            ["grass"] = (Art + "/Textures/world_grass_diff.png", RanchArt + "/Textures/terrain_grass_nor.jpg", 3.4f),
            ["path"] = (Art + "/Textures/world_path_diff.png", RanchArt + "/Textures/terrain_path_nor.jpg", 3.0f),
            ["meadow"] = (Art + "/Textures/world_meadow_diff.png", Art + "/Textures/world_meadow_nor.jpg", 4.5f),
            ["field"] = (Art + "/Textures/world_field_diff.png", Art + "/Textures/world_field_nor.jpg", 5.0f),
            ["forest"] = (Art + "/Textures/world_forest_diff.png", Art + "/Textures/world_forest_nor.jpg", 4.0f),
            ["sand"] = (Art + "/Textures/world_sand_diff.png", Art + "/Textures/world_sand_nor.jpg", 6.0f),
            ["beach"] = (Art + "/Textures/world_beach_diff.png", Art + "/Textures/world_beach_nor.jpg", 5.0f),
            [SeaBed] = (Art + "/Textures/world_seabed_diff.png", Art + "/Textures/world_seabed_nor.jpg", 8.0f),     // rippled sand under the sea (B1524)
            ["rock"] = (Art + "/Textures/world_rock_diff.png", Art + "/Textures/world_rock_nor.jpg", 16.0f),
            ["snow"] = (Art + "/Textures/world_snow_diff.png", Art + "/Textures/world_snow_nor.jpg", 6.0f),
            ["redrock"] = (Art + "/Textures/world_redrock_diff.png", Art + "/Textures/world_redrock_nor.jpg", 16.0f),   // Red Rock Canyon (B679)
        };

        const string SeaBed = "seabed";
        const float TreeDistance = 2600f;
        static Meta meta;
        static int N;                 // global height samples per side
        static ushort[] hq;           // global heights, rows = z (south to north), cols = x (west to east)
        static Terrain ranchTerrain;

        /// <summary>Why the world could not be built, for the build to fail on; null when it was. The scene was saved
        /// without its land, towns and city, and the build still passed (Dec 26, B1676).</summary>
        public static string BuildFailure;

        public static void Build(Scene scene)
        {
            BuildFailure = null;
            try
            {
                BuildWorld(scene);
            }
            catch (Exception e)
            {
                BuildFailure = e.ToString();
                Debug.LogError("[World] world build failed, the ranch scene is kept without it: " + e);
            }
        }

        static void BuildWorld(Scene scene)
        {
            var started = DateTime.Now;
            ShaderUtil.allowAsyncCompilation = false;
            string shots = ShotDir();
            meta = JsonUtility.FromJson<Meta>(File.ReadAllText(Path.GetFullPath(Data + "/world.json")));
            N = meta.tiles * (meta.heightRes - 1) + 1;
            ranchTerrain = UnityEngine.Object.FindObjectsByType<Terrain>(FindObjectsSortMode.None).FirstOrDefault();

            // "Before" frame from the same overview camera, with only the ranch in the scene.
            TryShot(() => Overview(shots + "/world-overview-before.png"));

            if (AssetDatabase.IsValidFolder(Gen)) AssetDatabase.DeleteAsset(Gen);
            AssetDatabase.CreateFolder(Root, "Generated");
            AssetDatabase.CreateFolder(Gen, "Tiles");
            AssetDatabase.CreateFolder(Gen, "Layers");
            AssetDatabase.CreateFolder(Gen, "Materials");
            AssetDatabase.CreateFolder(Gen, "Prefabs");

            poolCells = null;
            hq = DecodeHeights(Inflate(Data + "/height.bin"));
            SoftenCorner();
            CutQuarry();
            byte[] splat = Inflate(Data + "/splat.bin");
            RaiseRim(splat);
            ShapeCourse(splat);                                    // the Cross Country Course's ditches, pond and track (B1690)
            SnowYards(splat);                                      // no green lawns under the snow of Winter Village and the igloos (B2092)
            float[] trees = WorldTown.ClearTrees(ToFloats(Inflate(Data + "/trees.bin"))).Concat(WorldTown.LandmarkTrees()).ToArray();   // and the zoo's own (B1545)
            trees = EdgeTrees(trees, splat);                       // no leafy trees up the edge's cliffs or on the snow (B1553)
            trees = HillTrees(trees, splat, PlacedSpots());        // woods on the mountain north-west of the city (B1556)
            trees = WorldOrchard.Clear(trees);                     // no wild trees between the orchard's rows (B2220)
            WorldTreeShade.Draw(trees, meta.half);                 // the shade under trees past the real shadows (B2312)
            var layers = meta.layers.Append(SeaBed).Select(MakeLayer).ToArray();     // the sea bed is not in the world data: BuildTile lays it by depth
            var protos = meta.protos.Append(SageKind).Append(JuniperKind).Append("PineASnow").Append("PineBSnow").Select(MakeTreePrefab).ToArray();

            WorldSkyline.Plant(trees, protos, meta.half);          // what the ponds and rivers mirror (B1984)

            var terrainMat = new Material(Shader.Find("World/Terrain/Lit") ?? Shader.Find("Universal Render Pipeline/Terrain/Lit")) { name = "WorldTerrain" };
            // The tiles draw instanced (drawInstanced below): the shader then reads its normals per pixel from the
            // terrain's normal map, and needs this switch for it. A material made in code leaves it off, and the
            // ground then gets no sky fill light on phones: slopes in shade went near black (ranch thread's lead).
            terrainMat.SetFloat("_EnableInstancedPerPixelNormal", 1f);
            terrainMat.EnableKeyword("_TERRAIN_INSTANCED_PERPIXEL_NORMAL");
            AssetDatabase.CreateAsset(terrainMat, Gen + "/Materials/WorldTerrain.mat");

            var holder = new GameObject("World").transform;
            int T = meta.tiles, center = T / 2;
            var grid = new Terrain[T, T];
            grid[center, center] = ranchTerrain;
            trees = Enumerable.Range(0, trees.Length / 5).Where(k => !WorldAurora.InGlade(trees[k * 5], trees[k * 5 + 1]))
                .SelectMany(k => new ArraySegment<float>(trees, k * 5, 5)).ToArray();       // open snow round Aurora Lookout (B1689)
            var byTile = BucketTrees(trees);
            FindSnowPines(splat);
            int made = 0, placed = 0;
            for (int tz = 0; tz < T; tz++)
            {
                for (int tx = 0; tx < T; tx++)
                {
                    if (tx == center && tz == center) continue;
                    // The open sea has its bed too, for divers with the scuba set (B1524); it streams like all land.
                    var t = BuildTile(tx, tz, splat, layers, protos, byTile[tx, tz], terrainMat, holder);
                    grid[tx, tz] = t;
                    placed += t.terrainData.treeInstanceCount;
                    made++;
                }
            }
            for (int tz = 0; tz < T; tz++)
                for (int tx = 0; tx < T; tx++)
                    if (grid[tx, tz] != null)
                        grid[tx, tz].SetNeighbors(tx > 0 ? grid[tx - 1, tz] : null, tz < T - 1 ? grid[tx, tz + 1] : null,
                            tx < T - 1 ? grid[tx + 1, tz] : null, tz > 0 ? grid[tx, tz - 1] : null);

            grassGrower = AddGrass(holder);
            BuildWater(holder);
            BuildEdges(holder);
            try { BuildBluffs(holder); }                                // rock faces round the city (B1556)
            catch (Exception e) { Debug.LogError("[World] bluffs FAIL, the city's edge stays plain ground: " + e); }
            try { WorldTown.Build(holder, ranchTerrain); }
            catch (Exception e) { Debug.LogError("[World] town and farms failed, the land is kept without them: " + e); }
            try { WorldOrchard.Build(holder, trees, Data, Art, Gen, WorldTown.OldWood); }      // apples, crates and ladders (B2220)
            catch (Exception e) { Debug.LogError("[World] orchard FAIL, its trees bear no apples: " + e); }
            try { BuildMist(holder, trees); }                          // damp air under the Dark Forest's pines (B2228)
            catch (Exception e) { Debug.LogError("[World] forest mist FAIL, the air stays clear under the pines: " + e); }
            try { WorldStreetWear.Build(holder, Gen); }                 // wheel tracks on the towns' dirt streets (B2099)
            catch (Exception e) { Debug.LogError("[World] street wear FAIL, the streets stay even dirt: " + e); }
            try { BuildVista(holder, splat, trees, layers); }          // the far world from the Observation Tower (B1520)
            catch (Exception e) { Debug.LogError("[World] vista FAIL, the tower's far view is left out: " + e); }
            AssetDatabase.SaveAssets();
            Debug.Log($"[World] {made} tiles, {placed} trees, built in {(DateTime.Now - started).TotalSeconds:F0} s");

            TryShot(() => TravelCheck());
            TryShot(() => FarTripCheck());
            TryShot(() => CaveWalkCheck());
            TryShot(() => EnterCheck());
            TryShot(() => WaterCheck());
            TryShot(() => StreamCheck());
            TryShot(() => BridgeCheck());
            TryShot(() => QuarryCheck());
            TryShot(() => LiftCheck());
            TryShot(() => TowerClimbCheck());          // the lookout towers' stairs (B1705)
            TryShot(() => WorldAurora.Check());        // the northern lights' nights and hours (B1689)
            if (DeferShots) queuedShots = shots;       // the build runs them once the whole scene is saved (B809)
            else RunShots(shots);
            _ = scene;
        }

        /// <summary>
        /// Set by the build before the scene is made: the world stills then wait until the whole scene is saved and
        /// run from <see cref="RunQueuedShots"/>, which opens the saved scene again before each group and every
        /// <see cref="ViewsPerOpen"/> views inside the eye-level set (B809). Every view the camera reaches leaves
        /// graphics memory behind (terrain caches, grass grown for the still) that only goes when the scene is
        /// closed: the 305 world stills grew the editor to about 26 GB on the 13 GB build runner (run 51684993881).
        /// Views, names and framing are unchanged.
        /// </summary>
        public static bool DeferShots;
        static string queuedShots;
        static string reopenScene;
        static int renderedAtOpen;
        const int ViewsPerOpen = 40;

        static void RunShots(string shots)
        {
            TryShot(() => Overview(shots + "/world-overview.png"));
            Reopen();
            TryShot(() => Overview(shots + "/world-overview-close.png", new Vector3(500f, 2300f, -2000f), new Vector3(500f, 0f, 500f), 52f));
            Reopen();
            TryShot(() => GroundShots(shots));
            Reopen();
            TryShot(() => ShopInsideShots(shots));
            Reopen();
            TryShot(() => SeamShots(shots));
            Reopen();
            TryShot(() => NightShots(shots));
            Reopen();
            TryShot(() => AuroraShots(shots));
            Reopen();
            TryShot(() => StoneShots(shots));
            Reopen();
            TryShot(() => WinterPondShots(shots));
            Reopen();
            TryShot(() => TowerShots(shots));
            Reopen();
            TryShot(() => FarPlaceShots(shots));
            Reopen();
            TryShot(() => ExhibitShots(shots));
        }

        /// <summary>The world stills, once the scene is saved at <paramref name="scenePath"/>. Leaves that scene
        /// open, as saved.</summary>
        public static void RunQueuedShots(string scenePath)
        {
            DeferShots = false;
            if (queuedShots == null) return;
            string shots = queuedShots;
            queuedShots = null;
            if (global::Ranch.EditorTools.ShotFilter.None) return;     // download builds: no stills, no reopening
            reopenScene = scenePath;
            renderedAtOpen = global::Ranch.EditorTools.ShotMemory.Rendered;
            try
            {
                Reopen();
                RunShots(shots);
            }
            finally
            {
                Reopen();
                reopenScene = null;
            }
        }

        /// <summary>Opens the saved scene again, so everything the last stills drew is let go, and finds the objects
        /// the stills use again. Does nothing while the scene is still being built.</summary>
        static void Reopen()
        {
            if (reopenScene == null) return;
            // Only when a still was drawn since the last open: stills this build skips leave nothing to let go, and
            // opening the whole world costs time.
            if (global::Ranch.EditorTools.ShotMemory.Rendered == renderedAtOpen) return;
            renderedAtOpen = global::Ranch.EditorTools.ShotMemory.Rendered;
            UnityEditor.SceneManagement.EditorSceneManager.OpenScene(reopenScene, UnityEditor.SceneManagement.OpenSceneMode.Single);
            EditorUtility.UnloadUnusedAssetsImmediate(true);
            GC.Collect();
            grassGrower = UnityEngine.Object.FindFirstObjectByType<WorldGrass>(FindObjectsInactive.Include);
            ranchTerrain = UnityEngine.Object.FindObjectsByType<Terrain>(FindObjectsInactive.Include, FindObjectsSortMode.None)
                .FirstOrDefault(t => !t.name.StartsWith("World Tile", StringComparison.Ordinal) && t.GetComponentInParent<WorldGrass>() == null);
            Debug.Log("[World] scene opened again for the next stills");
        }

        // ------------------------------------------------------------------ the world's rim
        /// <summary>Raises a wall of steep rocky mountains along the last 55 to 135 m of land on every side, so the world ends
        /// at mountains instead of bare ground against the sky (user, Dec 25: "Edge of game world.  Some sort of
        /// warning needed."; B1553). The foot wanders in and out and the ridge goes up and down. It fades out at the
        /// open sea, leaves a gap where a river runs in, and skips the city, which has its own mountains.</summary>
        /// <summary>How many meters RaiseRim lifted each height sample it touched (key r * N + c). EdgeTrees reads it.</summary>
        static readonly Dictionary<int, float> rimLift = new Dictionary<int, float>();

        /// <summary>Noise folded at its middle: sharp crests with hollows between, 0 to 1.</summary>
        static float Ridge(float x, float y) => 1f - Mathf.Abs(2f * Mathf.Clamp01(Mathf.PerlinNoise(x, y)) - 1f);

        static void RaiseRim(byte[] splat)
        {
            rimLift.Clear();
            float d = meta.tile / (meta.heightRes - 1);
            int band = Mathf.CeilToInt(140f / d);
            // river points near the edge, to keep their beds open
            var rivers = new List<Vector2>();
            try
            {
                var file = JsonUtility.FromJson<RimFile>(File.ReadAllText(Path.GetFullPath(Data + "/props.json")));
                if (file != null && file.rivers != null)
                    foreach (var line in file.rivers)
                        for (int i = 0; line.flat != null && i + 3 < line.flat.Length; i += 4)
                            if (Mathf.Max(Mathf.Abs(line.flat[i]), Mathf.Abs(line.flat[i + 2])) > meta.half - 200f)
                                rivers.Add(new Vector2(line.flat[i], line.flat[i + 2]));
            }
            catch (Exception e) { Debug.LogWarning("[World] rim: no rivers read: " + e.Message); }

            var rise = new Dictionary<int, float>();                // height sample -> how far up the slope it is, 0 to 1
            float top = 0f;
            for (int r = 0; r < N; r++)
            {
                bool rowEdge = r < band || r >= N - band;
                for (int c = 0; c < N; c++)
                {
                    if (!rowEdge && c == band) c = N - band;        // the middle of the row is far from the edge
                    float edge = Mathf.Min(Mathf.Min(r, N - 1 - r), Mathf.Min(c, N - 1 - c)) * d;
                    float x = -meta.half + c * d, z = -meta.half + r * d;
                    float rib = Ridge(x * 0.021f + 201.3f, z * 0.021f + 13.9f) - 0.5f;      // spurs run out at the foot, gullies cut in
                    float foot = 72f + 46f * Mathf.PerlinNoise(x * 0.012f + 311.3f, z * 0.012f + 97.7f) + 34f * rib;
                    if (edge >= foot) continue;
                    float keep = Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(1.5f, 14f, H(r, c) - meta.seaLevel));
                    float city = Mathf.Max(2400f - x, 2350f - z);   // meters outside the city's corner
                    keep *= Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0f, 150f, city));
                    float away = 1000f;
                    if (keep > 0f) foreach (var p in rivers) away = Mathf.Min(away, Vector2.Distance(p, new Vector2(x, z)));
                    if (away < 50f) keep *= Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(14f, 50f, away));
                    if (keep <= 0f) continue;
                    float t = 1f - edge / foot;
                    float up = t * t * (3f - 2f * t);
                    // Broad summits and saddles with shoulders on them, ribs and gullies down the faces, and only a little
                    // roughness at the crest (B1984, build 3765: every 20 m of the skyline was a needle of the same size).
                    // High groups of peaks with long low stretches between them, and no even spacing (build 3766, Westport Harbor: a
                    // row of peaks of one size, as evenly spaced as battlements, ran the whole length of the far shore).
                    float wx = x + 190f * (Mathf.PerlinNoise(x * 0.0031f + 77.3f, z * 0.0031f + 19.1f) - 0.5f);
                    float wz = z + 190f * (Mathf.PerlinNoise(x * 0.0031f + 127.9f, z * 0.0031f + 211.4f) - 0.5f);
                    float range = Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.28f, 0.72f, Mathf.PerlinNoise(x * 0.00135f + 61.7f, z * 0.00135f + 143.9f)));
                    float big = Ridge(wx * 0.0042f + 41.9f, wz * 0.0042f + 233.1f), shoulder = Ridge(wx * 0.0125f + 17.7f, wz * 0.0125f + 5.3f);
                    float tall = 46f + 12f * range + (70f * Mathf.Pow(big, 1.3f) + 30f * shoulder * (0.45f + 0.55f * big)) * (0.36f + 1.09f * range);
                    float crag = rib * 27f * (0.14f + Mathf.Clamp01(1.15f - t))
                               + (Mathf.PerlinNoise(x * 0.055f + 71.1f, z * 0.055f + 29.9f) - 0.5f) * 11f
                               + (Mathf.PerlinNoise(x * 0.13f + 7.1f, z * 0.13f + 129.9f) - 0.5f) * 4f;
                    // ledges, more in some places than others: they break up the long smooth faces, where the rock's
                    // texture stretched into streaks
                    float step = 11f + 5f * Mathf.PerlinNoise(x * 0.01f + 3.7f, z * 0.01f + 88.8f);
                    float level = up * (tall + crag) / step, whole = Mathf.Floor(level);
                    float ledge = (whole + Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.25f, 0.85f, level - whole)) - level) * step;
                    float ledgy = 0.75f * Mathf.InverseLerp(0.3f, 0.6f, Mathf.PerlinNoise(x * 0.02f + 150.3f, z * 0.02f + 61.9f));
                    float add = Mathf.Max(0f, up * (tall + crag) + ledge * ledgy) * keep;
                    // The river has worn itself a valley through the mountains, with spurs down to the water on both sides.
                    // Opened only 50 m out, the peaks stood 120 m high on either hand of it and the gap was a slot, as if cut
                    // with a knife (B1984, build 3770, world-new-pass).
                    if (away < 400f)
                    {
                        float side = Mathf.Max(0f, away - 14f) * (0.62f + 0.34f * Mathf.PerlinNoise(x * 0.017f + 31.7f, z * 0.017f + 171.3f)) + 9f * rib;
                        side = Mathf.Max(0f, side);
                        float blend = Mathf.Clamp01(0.5f + (add - side) / 36f);         // rounded where the valley's side meets the old slope
                        add = Mathf.Max(0f, Mathf.Lerp(add, side, blend) - 9f * blend * (1f - blend));
                    }
                    top = Mathf.Max(top, add);
                    int i = r * N + c;
                    hq[i] = (ushort)Mathf.Clamp(hq[i] + Mathf.RoundToInt(add / meta.heightScale * 65535f), 0, 65535);
                    rise[i] = t * keep;
                    rimLift[i] = add;
                }
            }

            // What the mountains are made of follows the country behind them: snow over the snowfields' mountains, red rock
            // by the desert and the canyons, gray rock with some of the ground's own green elsewhere.
            int L = meta.layers.Length, S = meta.tiles * meta.splatRes;
            int gray = Array.IndexOf(meta.layers, "rock"), red = Array.IndexOf(meta.layers, "redrock");
            int white = Array.IndexOf(meta.layers, "snow"), sand = Array.IndexOf(meta.layers, "sand");
            if (gray >= 0 && red >= 0 && white >= 0 && sand >= 0)
            {
                float cell = 2f * meta.half / S;
                float[][] snowy = new float[4][], ruddy = new float[4][];            // south, north, west, east
                for (int side = 0; side < 4; side++)
                {
                    snowy[side] = Behind(splat, S, L, side, cell, new[] { 150f, 220f, 300f, 400f }, white, white, false);
                    ruddy[side] = Behind(splat, S, L, side, cell, new[] { 150f, 300f, 450f, 600f, 750f, 900f }, red, sand, true, 170);
                }
                int snowCells = 0, redCells = 0, wide = Mathf.CeilToInt(350f / d), trail = Array.IndexOf(meta.layers, "path");
                for (int r = 0; r < S; r++)
                {
                    int hr = Mathf.Min(N - 1, Mathf.RoundToInt((r + 0.5f) / S * (N - 1)));
                    bool rowEdge = hr < wide || hr >= N - wide;
                    for (int c = 0; c < S; c++)
                    {
                        int hc = Mathf.Min(N - 1, Mathf.RoundToInt((c + 0.5f) / S * (N - 1)));
                        if (!rowEdge && hc >= wide && hc < N - wide) continue;
                        // Snow runs on down from the mountains over the hills in front of them, thinning out in drifts.
                        float drift = 0f;
                        if (!rise.TryGetValue(hr * N + hc, out float t))
                        {
                            float inside = (Mathf.Min(Mathf.Min(r, S - 1 - r), Mathf.Min(c, S - 1 - c)) + 0.5f) * cell;
                            float px = (c + 0.5f) * cell - meta.half, pz = (r + 0.5f) * cell - meta.half;
                            if (H(hr, hc) < meta.seaLevel + 4f || Mathf.Max(2400f - px, 2350f - pz) < 150f) continue;
                            drift = Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(300f, 150f, inside + 90f * (Mathf.PerlinNoise(px * 0.02f + 11.9f, pz * 0.02f + 74.3f) - 0.5f)));
                            if (drift <= 0f) continue;
                        }
                        // the country behind, from the nearer sides (both of them in a corner)
                        float ws = 1f / (r + 4f), wn = 1f / (S - r + 3f), ww = 1f / (c + 4f), we = 1f / (S - c + 3f);
                        float all = ws + wn + ww + we;
                        float snow = (ws * snowy[0][c] + wn * snowy[1][c] + ww * snowy[2][r] + we * snowy[3][r]) / all;
                        float ruddyHere = (ws * ruddy[0][c] + wn * ruddy[1][c] + ww * ruddy[2][r] + we * ruddy[3][r]) / all;
                        snow = Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.06f, 0.28f, snow));
                        // Where red rock country gives way to gray, the gray lies on the red as a cap, and the seam between them
                        // tilts: over some 800 m along the edge it climbs from the foot to above the peaks, a few beds of each
                        // running into the other along it. Decided by the place along the edge the border was a ruler line
                        // straight up the mountains (B1984, build 3743); with beds of both mixed at random it still read as one
                        // upright seam, red to its left and gray to its right (build 3770, world-west-line-camp).
                        float ax = (c + 0.5f) * cell - meta.half, az = (r + 0.5f) * cell - meta.half;
                        rimLift.TryGetValue(hr * N + hc, out float aloft);
                        ruddyHere = Mathf.Clamp01(ruddyHere);
                        float seam = Mathf.Lerp(-14f, 165f, ruddyHere) + 300f * Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.88f, 1f, ruddyHere));
                        float bed = aloft + 0.02f * (ax - az);
                        seam += 44f * (Mathf.PerlinNoise(bed * 0.16f + 233.3f, (ax + az) * 0.0017f + 71.9f) - 0.5f)
                              + 14f * (Mathf.PerlinNoise(hc * 0.05f + 88.3f, hr * 0.05f + 150.9f) - 0.5f);
                        ruddyHere = Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(-4f, 4f, seam - aloft)) * (1f - snow);
                        float patch = Mathf.PerlinNoise(hc * 0.11f + 13.1f, hr * 0.11f + 57.7f);
                        float bare = Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.12f, 0.4f, t));
                        float wRed = ruddyHere * Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.05f, 0.25f, t)) * Mathf.Lerp(0.8f, 1f, patch);
                        // One ground or the other, along a broken line: far away an even mix of sand and red rock is drawn
                        // as its average, tan peaks beside red ones.
                        wRed = Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.3f, 0.6f, wRed + 0.2f * (patch - 0.5f)));
                        float cover = snow * Mathf.Max(drift, rise.ContainsKey(hr * N + hc) ? 1f : 0f);
                        float crags = bare * 0.65f * Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.52f, 0.72f, patch));
                        // Grass holds the gentle ground at the foot and rock starts where it turns steep, along a broken line of
                        // small tongues. Mixed evenly over the slope the two were a soft green blur at the foot of the cliffs.
                        float stone = 0f;
                        if (rise.ContainsKey(hr * N + hc))
                        {
                            int up = Mathf.Min(N - 1, hr + 2), down = Mathf.Max(0, hr - 2), right = Mathf.Min(N - 1, hc + 2), leftward = Mathf.Max(0, hc - 2);
                            float gx = (H(hr, right) - H(hr, leftward)) / ((right - leftward) * d), gz = (H(up, hc) - H(down, hc)) / ((up - down) * d);
                            float steepness = Mathf.InverseLerp(0.35f, 1.05f, Mathf.Sqrt(gx * gx + gz * gz));      // 19 to 46 degrees
                            float tongue = 0.35f * (Mathf.PerlinNoise(hc * 0.37f + 41.3f, hr * 0.37f + 7.9f) - 0.5f);
                            stone = Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.38f, 0.62f, Mathf.Max(steepness, Mathf.InverseLerp(0.35f, 0.65f, t)) + tongue));
                        }
                        float wGray = Mathf.Lerp(stone * (1f - ruddyHere), cover * crags, snow);
                        float wWhite = cover * (1f - crags);
                        int g = (r * S + c) * L;
                        float sum = 0f;
                        for (int k = 0; k < L; k++) sum += splat[g + k];
                        if (trail >= 0) wWhite *= 1f - Mathf.Clamp01(2f * splat[g + trail] / Mathf.Max(1f, sum));    // roads stay clear
                        float left = Mathf.Max(0f, 1f - wRed - wGray - wWhite);
                        for (int k = 0; k < L; k++)
                        {
                            float add = k == gray ? wGray : k == red ? wRed : k == white ? wWhite : 0f;
                            splat[g + k] = (byte)Mathf.Clamp(Mathf.RoundToInt(splat[g + k] * left + add * sum), 0, 255);
                        }
                        if (wWhite > 0.5f) snowCells++;
                        if (wRed > 0.5f) redCells++;
                    }
                }
                Debug.Log($"[World] rim: {snowCells} ground cells of snow and {redCells} of red rock on the mountains");
            }
            Debug.Log($"[World] rim: mountains up to {top:F0} m over {rise.Count} height samples round the edge, {rivers.Count} river points kept open");
        }

        /// <summary>Snow lies on the yards of Winter Village and the igloo camp (B2092). The world data mows a ring of green
        /// yards around every village, these two as well, so a quarter of the ground there was green meadow mixed into
        /// the snow, and the two together read as turquoise ice. The green there becomes snow, all but the trace the open
        /// tundra has too; streets and bare earth stay as they are.</summary>
        static void SnowYards(byte[] splat)
        {
            int L = meta.layers.Length, S = meta.tiles * meta.splatRes;
            int white = Array.IndexOf(meta.layers, "snow");
            var green = new[] { "grass", "meadow", "forest" }.Select(n => Array.IndexOf(meta.layers, n)).Where(k => k >= 0).ToArray();
            float cell = 2f * meta.half / S;
            const float reach = 72f;
            int turned = 0, places = 0;
            foreach (var place in meta.placeList ?? new Place[0])
            {
                if (white < 0 || place.name != "village_winter" && place.name != "igloos") continue;
                places++;
                int c0 = Mathf.Max(0, Mathf.FloorToInt((place.x - reach + meta.half) / cell)), c1 = Mathf.Min(S - 1, Mathf.CeilToInt((place.x + reach + meta.half) / cell));
                int r0 = Mathf.Max(0, Mathf.FloorToInt((place.z - reach + meta.half) / cell)), r1 = Mathf.Min(S - 1, Mathf.CeilToInt((place.z + reach + meta.half) / cell));
                for (int r = r0; r <= r1; r++)
                    for (int c = c0; c <= c1; c++)
                    {
                        int g = (r * S + c) * L, lawn = 0;
                        foreach (int k in green) lawn += splat[g + k];
                        if (lawn <= 7 || splat[g + white] == 0) continue;
                        int moved = 0;
                        foreach (int k in green)
                        {
                            int stays = splat[g + k] * 7 / lawn;
                            moved += splat[g + k] - stays;
                            splat[g + k] = (byte)stays;
                        }
                        splat[g + white] = (byte)Mathf.Min(255, splat[g + white] + moved);
                        turned++;
                    }
            }
            if (places == 2 && turned > 0) Debug.Log($"[World] snow yards: {turned} ground cells of lawn turned to snow at {places} places");
            else Debug.LogWarning($"[World] snow yards FAIL: {places} of 2 places found, {turned} cells turned");
        }

        /// <summary>The trees that suit the ground near the world's edge (B1553): none on slopes too steep to hold one, only
        /// a few on the red rock there, and pines in place of leafy trees wherever the ground is snow.</summary>
        static float[] EdgeTrees(float[] trees, byte[] splat)
        {
            int L = meta.layers.Length, S = meta.tiles * meta.splatRes;
            int white = Array.IndexOf(meta.layers, "snow"), red = Array.IndexOf(meta.layers, "redrock");
            int pineA = Array.IndexOf(meta.protos, "PineA"), pineB = Array.IndexOf(meta.protos, "PineB");
            if (white < 0 || red < 0 || pineA < 0 || pineB < 0) { Debug.LogWarning("[World] edge trees: a layer or a pine is missing"); return trees; }
            float cell = 2f * meta.half / S;
            var kept = new List<float>(trees.Length);
            int gone = 0, pines = 0;
            for (int k = 0; k + 4 < trees.Length; k += 5)
            {
                float x = trees[k], z = trees[k + 1], kind = trees[k + 2], size = trees[k + 3];
                int c = Mathf.Clamp(Mathf.FloorToInt((x + meta.half) / cell), 0, S - 1), r = Mathf.Clamp(Mathf.FloorToInt((z + meta.half) / cell), 0, S - 1);
                int g = (r * S + c) * L;
                float chance = Mathf.Repeat(Mathf.Sin(x * 12.9898f + z * 78.233f) * 43758.55f, 1f);    // the same on every build
                if (meta.half - Mathf.Max(Mathf.Abs(x), Mathf.Abs(z)) < 160f)
                {
                    // No tree stands on the mountains themselves (B1984, build 3748): trees on their ledges and peaks
                    // hung in the air over the ridges from afar, where the far ground is drawn with fewer points and
                    // its peaks sit lower, and a full-size tree on a peak gave away how small the mountains are.
                    // A tree stays only where the edge lifted the ground under it less than 5 m: the mountains' foot.
                    float dd = meta.tile / (meta.heightRes - 1);
                    int hc = Mathf.Clamp(Mathf.RoundToInt((x + meta.half) / dd), 0, N - 1), hr = Mathf.Clamp(Mathf.RoundToInt((z + meta.half) / dd), 0, N - 1);
                    if (rimLift.TryGetValue(hr * N + hc, out float lifted) && lifted > 5f) { gone++; continue; }
                    float gx = (GroundAt(x + 3f, z) - GroundAt(x - 3f, z)) / 6f, gz = (GroundAt(x, z + 3f) - GroundAt(x, z - 3f)) / 6f;
                    float steep = Mathf.Sqrt(gx * gx + gz * gz);            // 0.7 is 35 degrees, 1 is 45
                    float keep = Mathf.InverseLerp(1f, 0.6f, steep);
                    if (splat[g + red] > 100) keep *= 0.25f;
                    if (chance >= keep) { gone++; continue; }
                }
                if (splat[g + white] > 110 && kind != pineA && kind != pineB)
                {
                    kind = chance * 7f % 1f < 0.5f ? pineA : pineB;
                    size *= 1.25f;                                          // the pines are planted larger than the leafy trees
                    pines++;
                }
                kept.Add(x); kept.Add(z); kept.Add(kind); kept.Add(size); kept.Add(trees[k + 4]);
            }
            Debug.Log($"[World] edge trees: {gone} cleared from the cliffs, {pines} leafy trees on snow are now pines");
            return kept.ToArray();
        }

        /// <summary>For every ground cell along one side of the world (0 south, 1 north, 2 west, 3 east), how much of one or two
        /// ground layers lies in the country behind the rim: the mean over the given depths, or the most at any of them,
        /// averaged along the edge over reach cells each way (40 is about 200 m in all).</summary>
        static float[] Behind(byte[] splat, int S, int L, int side, float cell, float[] depths, int a, int b, bool most, int reach = 40)
        {
            var raw = new float[S];
            for (int i = 0; i < S; i++)
            {
                float v = 0f;
                foreach (float depth in depths)
                {
                    int q = Mathf.RoundToInt(depth / cell);
                    int r = side == 0 ? q : side == 1 ? S - 1 - q : i, c = side == 2 ? q : side == 3 ? S - 1 - q : i;
                    int g = (r * S + c) * L;
                    float w = (splat[g + a] + (b != a ? splat[g + b] : 0)) / 255f;
                    v = most ? Mathf.Max(v, w) : v + w / depths.Length;
                }
                raw[i] = v;
            }
            var smooth = new float[S];                               // averaged along the edge over reach cells each way
            for (int i = 0; i < S; i++)
            {
                float v = 0f;
                int n = 0;
                for (int k = Mathf.Max(0, i - reach); k <= Mathf.Min(S - 1, i + reach); k++) { v += raw[k]; n++; }
                smooth[i] = v / n;
            }
            return smooth;
        }

        [Serializable] class RimLine { public float[] flat; }
        [Serializable] class RimFile { public RimLine[] rivers; }

        // ------------------------------------------------------------------ data
        static byte[] Inflate(string assetPath)
        {
            // zlib stream from Python: skip the 2-byte header; DeflateStream ignores the trailing checksum.
            var raw = File.ReadAllBytes(Path.GetFullPath(assetPath));
            using var input = new MemoryStream(raw, 2, raw.Length - 2);
            using var inflater = new DeflateStream(input, CompressionMode.Decompress);
            using var output = new MemoryStream();
            inflater.CopyTo(output);
            return output.ToArray();
        }

        static ushort[] DecodeHeights(byte[] b)
        {
            var h = new ushort[N * N];
            for (int r = 0; r < N; r++)
            {
                int acc = 0;
                for (int c = 0; c < N; c++)
                {
                    int i = r * N + c;
                    acc = (acc + (b[i * 2] | (b[i * 2 + 1] << 8))) & 0xFFFF;
                    h[i] = (ushort)acc;
                }
            }
            return h;
        }

        [Serializable] class QuarryCut { public int[] row, col; public float[] height; }

        /// <summary>Lowers the corners of the ground that stood out through the Old Quarry's cut walls as gray spikes (B2460).
        /// The walls' blocks lie over every one of them, and Tools/world/quarry_bench.py writes the list when it lays the blocks.</summary>
        static void CutQuarry()
        {
            string path = Path.GetFullPath(Data + "/quarry_cut.json");
            if (!File.Exists(path)) { Debug.LogWarning("[World] quarry_cut.json missing: ground shows through the quarry's walls"); return; }
            var cut = JsonUtility.FromJson<QuarryCut>(File.ReadAllText(path));
            for (int k = 0; k < cut.row.Length; k++)
                hq[cut.row[k] * N + cut.col[k]] = (ushort)Mathf.Clamp(Mathf.RoundToInt((cut.height[k] - meta.floor) / meta.heightScale * 65535f), 0, 65535);
            Debug.Log($"[World] quarry: {cut.row.Length} corners of the ground lowered under the cut walls");
        }

        static float[] ToFloats(byte[] b)
        {
            var f = new float[b.Length / 4];
            Buffer.BlockCopy(b, 0, f, 0, f.Length * 4);
            return f;
        }

        static float H(int r, int c) => meta.floor + hq[r * N + c] / 65535f * meta.heightScale;

        /// <summary>World ground height (m) at x, z from the global raster; the ranch tile asks the ranch terrain.</summary>
        public static float GroundAt(float x, float z)
        {
            float half = meta.tile / 2f;
            if (ranchTerrain != null && Mathf.Abs(x) < half && Mathf.Abs(z) < half)
                return ranchTerrain.SampleHeight(new Vector3(x, 0, z)) + ranchTerrain.transform.position.y;
            float d = meta.tile / (meta.heightRes - 1);
            float fc = Mathf.Clamp((x + meta.half) / d, 0, N - 1.001f), fr = Mathf.Clamp((z + meta.half) / d, 0, N - 1.001f);
            int c = (int)fc, r = (int)fr;
            float u = fc - c, v = fr - r;
            return Mathf.Lerp(Mathf.Lerp(H(r, c), H(r, c + 1), u), Mathf.Lerp(H(r + 1, c), H(r + 1, c + 1), u), v);
        }

        static List<int>[,] BucketTrees(float[] t)
        {
            int T = meta.tiles;
            var b = new List<int>[T, T];
            for (int i = 0; i < T; i++)
                for (int j = 0; j < T; j++)
                    b[i, j] = new List<int>();
            for (int k = 0; k + 4 < t.Length; k += 5)
            {
                int tx = Mathf.FloorToInt((t[k] + meta.half) / meta.tile), tz = Mathf.FloorToInt((t[k + 1] + meta.half) / meta.tile);
                if (tx >= 0 && tz >= 0 && tx < T && tz < T) b[tx, tz].Add(k);
            }
            treeData = t;
            return b;
        }

        static int[] poolCells;
        static float[] treeData;
        static WorldGrass grassGrower;

        [Serializable] class PlateAt { public string m; public float x, z, r; public float[] s; }
        [Serializable] class PlateFile { public PlateAt[] props; }

        /// <summary>The centers of the city's street plates and canal blocks, so the parks' grass doesn't grow through the road or the quays.</summary>
        static Vector2[] StreetPlates()
        {
            string json = Path.GetFullPath(Data + "/props.json");
            if (!File.Exists(json)) return new Vector2[0];
            var plates = JsonUtility.FromJson<PlateFile>(File.ReadAllText(json)).props
                .Where(p => p.m == "CityBlock" || p.m.StartsWith("CityCanal", StringComparison.Ordinal)).Select(p => new Vector2(p.x, p.z)).ToArray();
            Debug.Log($"[World] grass kept off {plates.Length} street plates");
            return plates;
        }

        /// <summary>The street and sidewalk round each city lawn, as x0, z0, x1, z1: grass grows on the lawn, not through them (B1867).
        /// A lawn's own cell is 74 m, its street 7 m and its sidewalk 3.4 m wide; CityLawnCorner has streets at its own +x and +z only.</summary>
        static Vector4[] StreetEdges()
        {
            const float Half = 37.4f, Lawn = 26.4f;
            string json = Path.GetFullPath(Data + "/props.json");
            var strips = new List<Vector4>();
            if (!File.Exists(json)) return strips.ToArray();
            var placed = JsonUtility.FromJson<PlateFile>(File.ReadAllText(json)).props;
            AddFloors(placed, strips);
            foreach (var p in placed)
            {
                if (p.m == "CityRoadSide" || p.m == "CityRoadCorner")          // the outer half of a street on the city's edge (B1957)
                {
                    Vector3 f = Quaternion.Euler(0f, p.r, 0f) * Vector3.forward, r = Quaternion.Euler(0f, p.r, 0f) * Vector3.right;
                    bool corner = p.m == "CityRoadCorner";
                    Vector2 c = new Vector2(p.x + (f.x + (corner ? r.x : 0f)) * 33.5f, p.z + (f.z + (corner ? r.z : 0f)) * 33.5f);
                    Vector2 e = corner ? new Vector2(3.9f, 3.9f) : Mathf.Abs(f.x) > 0.5f ? new Vector2(3.9f, 30.4f) : new Vector2(30.4f, 3.9f);
                    strips.Add(new Vector4(c.x - e.x, c.y - e.y, c.x + e.x, c.y + e.y));
                    continue;
                }
                if (p.m == "PoloLines")          // the polo field's chalk: grass a hand high hid the lines (build 3743, B1984), so none grows along them
                {
                    const float W = 1.2f;                 // wider than one grass cell on any device (1.17 or 2.34 m), so no row is missed
                    foreach (float dz in new[] { 0f, 120f, -120f, 92.6f, -92.6f, 83.4f, -83.4f, 65.1f, -65.1f })
                        strips.Add(new Vector4(p.x - 49f, p.z + dz - W, p.x + 49f, p.z + dz + W));
                    foreach (float dx in new[] { -49f, 49f })
                        strips.Add(new Vector4(p.x + dx - W, p.z - 120f, p.x + dx + W, p.z + 120f));
                    strips.Add(new Vector4(p.x - W, p.z - 3f, p.x + W, p.z + 3f));
                    continue;
                }
                if (p.m == "PicnicSpread")       // no grass grows up through the picnic cloth (B1984)
                {
                    strips.Add(new Vector4(p.x - 1.9f, p.z - 1.9f, p.x + 1.9f, p.z + 1.9f));      // a tuft spreads up to a cell from its middle: at 1.3 m the cloth lost a corner (build 3765)
                    continue;
                }
                if (!p.m.StartsWith("CityLawn", StringComparison.Ordinal)) continue;
                foreach (var side in p.m == "CityLawnCorner" ? new[] { Vector3.right, Vector3.forward } : new[] { Vector3.right, Vector3.forward, Vector3.left, Vector3.back })
                {
                    Vector3 to = Quaternion.Euler(0f, p.r, 0f) * side;
                    Vector2 mid = new Vector2(p.x + to.x * (Half + Lawn) / 2f, p.z + to.z * (Half + Lawn) / 2f);
                    Vector2 h = Mathf.Abs(to.x) > 0.5f ? new Vector2((Half - Lawn) / 2f, Half) : new Vector2(Half, (Half - Lawn) / 2f);
                    strips.Add(new Vector4(mid.x - h.x, mid.y - h.y, mid.x + h.x, mid.y + h.y));
                }
            }
            return strips.ToArray();
        }

        [Serializable] class FloorBoxes { public string m; public float[] b; }
        [Serializable] class FloorFile { public FloorBoxes[] models; }

        /// <summary>Buildings without boxes in colliders.json: their own floor as x0, z0, x1, z1.</summary>
        static readonly Dictionary<string, Vector4> PlainFloors = new Dictionary<string, Vector4>
        {
            { "ranch:Barn", new Vector4(-9.9f, -7.5f, 5.3f, 5.7f) }, { "ranch:House", new Vector4(-6.8f, -3.6f, 10.3f, 6.6f) },
            { "HomesteadShed", new Vector4(-4.1f, -2.8f, 3.3f, 3.7f) }, { "MineShed", new Vector4(-3.9f, -2.4f, 7.0f, 2.7f) },
        };

        /// <summary>The floors of the houses, shops, barns and sheds, as strips x0, z0, x1, z1 (B1984): a floor is a hand above the
        /// ground, so the lawn under a house came up through the boards.</summary>
        static void AddFloors(PlateAt[] props, List<Vector4> strips)
        {
            const float Room = 0.6f, Step = 1f;           // a tuft stands up to half a cell from its cell's middle
            var floors = new Dictionary<string, List<Vector4>>();
            foreach (var f in PlainFloors) floors[f.Key] = new List<Vector4> { f.Value };
            string boxes = Path.GetFullPath(Data + "/colliders.json");
            if (File.Exists(boxes))
                foreach (var set in JsonUtility.FromJson<FloorFile>(File.ReadAllText(boxes)).models ?? new FloorBoxes[0])
                    for (int i = 0; set.b != null && i + 5 < set.b.Length; i += 6)
                    {
                        float top = set.b[i + 1] + set.b[i + 4] / 2f, under = set.b[i + 1] - set.b[i + 4] / 2f, w = set.b[i + 3], d = set.b[i + 5];
                        if (top < 0.02f || top > 0.7f || under > 0.12f || w < 1.4f || d < 1.4f || w * d < 5f) continue;
                        if (!floors.TryGetValue(set.m, out var list)) floors[set.m] = list = new List<Vector4>();
                        list.Add(new Vector4(set.b[i] - w / 2f, set.b[i + 2] - d / 2f, set.b[i] + w / 2f, set.b[i + 2] + d / 2f));
                    }
            int before = strips.Count;
            foreach (var p in props)
            {
                if (!floors.TryGetValue(p.m, out var list)) continue;
                float sx = p.s != null && p.s.Length == 3 ? p.s[0] : 1f, sz = p.s != null && p.s.Length == 3 ? p.s[2] : 1f;
                float c = Mathf.Cos(p.r * Mathf.Deg2Rad), s = Mathf.Sin(p.r * Mathf.Deg2Rad);
                foreach (var f in list)
                {
                    float mx = (f.x + f.z) / 2f * sx, mz = (f.y + f.w) / 2f * sz, hx = (f.z - f.x) / 2f * sx + Room, hz = (f.w - f.y) / 2f * sz + Room;
                    float cx = p.x + mx * c + mz * s, cz = p.z - mx * s + mz * c;
                    float tall = Mathf.Abs(hx * s) + Mathf.Abs(hz * c);
                    for (float z = -tall; z < tall; z += Step)        // a turned floor becomes strips a meter deep
                    {
                        float x0 = float.MaxValue, x1 = float.MinValue;
                        for (int k = 0; k <= 4; k++)
                        {
                            float dz = Mathf.Min(z + Step * k / 4f, tall), lo = -100f, hi = 100f;
                            // inside the floor: |x c - z s| < hx and |x s + z c| < hz
                            if (Mathf.Abs(c) > 0.001f) { float u = dz * s / c, v = hx / Mathf.Abs(c); lo = Mathf.Max(lo, u - v); hi = Mathf.Min(hi, u + v); }
                            if (Mathf.Abs(s) > 0.001f) { float u = -dz * c / s, v = hz / Mathf.Abs(s); lo = Mathf.Max(lo, u - v); hi = Mathf.Min(hi, u + v); }
                            if (lo > hi) continue;
                            x0 = Mathf.Min(x0, lo);
                            x1 = Mathf.Max(x1, hi);
                        }
                        if (x0 < x1) strips.Add(new Vector4(cx + x0, cz + z, cx + x1, cz + Mathf.Min(z + Step, tall)));
                    }
                }
            }
            Debug.Log($"[World] grass kept from under the floors of buildings: {strips.Count - before} strips");
        }

        /// <summary>Ground that is kept mowed (B1984): the polo field inside its fence and Willowmere's green. The same
        /// rectangles Tools/world/seabed_life.py paints as short lawn.</summary>
        static Vector4[] MowedAreas()
        {
            var areas = new List<Vector4>();
            foreach (var pl in meta.placeList ?? new Place[0])
            {
                if (pl.name == "huntclub") areas.Add(new Vector4(pl.x - 60f, pl.z - 129f, pl.x + 60f, pl.z + 152f));   // the run-off behind both goals and the ground up to the clubhouse rail are mowed too (build 3748: wildflowers in front of the goal)
                if (pl.name == "willowmere") areas.Add(new Vector4(pl.x - 46f, pl.z - 9f, pl.x + 46f, pl.z + 58f));
                if (pl.name == "blackberry") areas.Add(new Vector4(pl.x - 9f, pl.z - 12f, pl.x + 14f, pl.z + 9f));   // the homestead's yard is kept short (B1984)
                if (pl.name == "cattlecamp") areas.Add(new Vector4(pl.x - 32f, pl.z - 26f, pl.x + 40f, pl.z + 14f));   // trampled camp ground: no tall grass or flowers between the tents, the fire and the pen (build 3748)
            }
            // The city's parks are mown (B1984): short grass with no hip-high clumps between the benches and the swings.
            string json = Path.GetFullPath(Data + "/props.json");
            if (File.Exists(json))
                foreach (var p in JsonUtility.FromJson<PlateFile>(File.ReadAllText(json)).props)
                    if (p.m == "CityLawnBlock" || p.m == "CityLawnCorner") areas.Add(new Vector4(p.x - 37.4f, p.z - 37.4f, p.x + 37.4f, p.z + 37.4f));
            return areas.ToArray();
        }

        /// <summary>The 6 m patch with the most wildflowers on these tiles, for a still of them (B2185).</summary>
        static bool FlowerSpot(Terrain[] tiles, out Vector2 spot)
        {
            spot = default;
            int best = 0;
            foreach (var t in tiles)
            {
                var td = t.terrainData;
                int n = td.detailResolution;
                if (td.detailPrototypes.Length < 3 || n < 64) continue;
                var d = td.GetDetailLayer(0, 0, n, n, 2);
                for (int r = 8; r < n - 8; r += 3)
                    for (int c = 8; c < n - 8; c += 3)
                    {
                        int sum = 0;
                        for (int i = -2; i <= 2; i++) for (int k = -2; k <= 2; k++) sum += d[r + i, c + k];
                        if (sum <= best) continue;
                        best = sum;
                        spot = new Vector2(t.transform.position.x + (c + 0.5f) / n * td.size.x, t.transform.position.z + (r + 0.5f) / n * td.size.z);
                    }
            }
            if (best == 0) Debug.LogWarning("[World] no wildflowers grown near the wildflowers still");
            return best > 0;
        }

        static WorldGrass AddGrass(Transform holder)
        {
            var g = holder.gameObject.AddComponent<WorldGrass>();
            var names = new[] { "GrassLawn", "GrassTall", "Wildflowers" };
            g.prototypes = names.Select(n => AssetDatabase.LoadAssetAtPath<GameObject>($"Assets/Ranch/Generated/Prefabs/{n}.prefab"))
                .Where(p => p != null).ToArray();
            g.sizes = new[] { new Vector4(0.85f, 1.35f, 0.7f, 1.25f), new Vector4(0.8f, 1.3f, 0.65f, 1.2f), new Vector4(0.8f, 1.2f, 0.75f, 1.15f) };
            g.streetPlates = StreetPlates();
            g.streetEdges = StreetEdges();
            g.mowedAreas = MowedAreas();
            if (g.prototypes.Length < names.Length) Debug.LogWarning("[World] ranch grass prefabs missing; found " + g.prototypes.Length);
            // Bank sedge (B1984) is the long grass again, up to twice as tall: it turns with the seasons like the rest.
            int tallAt = Array.FindIndex(g.prototypes, q => q.name == "GrassTall");
            if (tallAt >= 0)
            {
                g.sedge = g.prototypes.Length;
                g.prototypes = g.prototypes.Append(g.prototypes[tallAt]).ToArray();
                g.sizes = g.sizes.Append(new Vector4(1.0f, 1.7f, 1.05f, 2.2f)).ToArray();
                g.banks = WorldTown.RiverMiddles();
                var fern = CoverTuft(g.prototypes[tallAt], "WoodFern", "world_fern_atlas", "wood_fern");
                if (fern != null)
                {
                    g.fern = g.prototypes.Length;
                    g.prototypes = g.prototypes.Append(fern).ToArray();
                    g.sizes = g.sizes.Append(new Vector4(0.75f, 1.2f, 0.7f, 1.1f)).ToArray();
                }
                // Dry bunch grass: the long grass's own blades, in the olive and straw of the dry ground they stand on
                // (Tools/world/make_dry_tufts.py). "tuft" in its material's name gives it the fall and winter pictures.
                var dry = CoverTuft(g.prototypes[tallAt], null, "world_dry_tuft_atlas", "ground_tufts_dry");
                if (dry != null)
                {
                    g.dry = g.prototypes.Length;
                    g.prototypes = g.prototypes.Append(dry).ToArray();
                    g.sizes = g.sizes.Append(new Vector4(0.8f, 1.35f, 0.5f, 1.0f)).ToArray();
                }
                // Meadow grass in flower, knee high (Tools/world/make_seed_grass.py). Its name has "grass" but not "tuft" in it: it has
                // its own straw picture for fall and winter (Rider.Seasons).
                var heads = CoverTuft(g.prototypes[tallAt], null, "world_seed_grass_atlas", "meadow_seed_grass");
                if (heads != null)
                {
                    g.seed = g.prototypes.Length;
                    g.prototypes = g.prototypes.Append(heads).ToArray();
                    g.sizes = g.sizes.Append(new Vector4(0.7f, 1.05f, 1.35f, 1.95f)).ToArray();
                }
                var grain = CoverTuft(g.prototypes[tallAt], "FieldGrain", "world_grain_atlas", "field_grain");
                if (grain != null)
                {
                    g.grain = g.prototypes.Length;
                    g.wheat = WheatFields();
                    g.prototypes = g.prototypes.Append(grain).ToArray();
                    g.sizes = g.sizes.Append(new Vector4(0.9f, 1.15f, 0.68f, 0.8f)).ToArray();          // StyleLook draws it a third taller, as it does the grass: to the hip
                }
            }
            var stones = Stones();
            if (stones != null)
            {
                g.stones = g.prototypes.Length;
                g.prototypes = g.prototypes.Append(stones).ToArray();
                g.sizes = g.sizes.Append(new Vector4(0.7f, 1.8f, 0.55f, 1.4f)).ToArray();          // StyleLook draws everything here a third taller
            }
            return g;
        }

        /// <summary>A handful of loose stones, strewn over dry ground by WorldGrass (Tools/world/make_ground_stones.py, B1984).</summary>
        static GameObject Stones()
        {
            var mesh = AssetDatabase.LoadAssetAtPath<GameObject>($"{Art}/Models/GroundStones.fbx")?.GetComponentInChildren<MeshFilter>(true);
            if (mesh == null) { Debug.LogError("[World] GroundStones is missing: the desert's floor stays bare"); return null; }
            var go = new GameObject("GroundStones");
            go.AddComponent<MeshFilter>().sharedMesh = mesh.sharedMesh;
            var r = go.AddComponent<MeshRenderer>();
            r.sharedMaterial = Cutout("ground_stones", Art + "/Textures/world_stones_red.png", 0f, Color.white, false);
            r.shadowCastingMode = ShadowCastingMode.Off;
            var prefab = PrefabUtility.SaveAsPrefabAsset(go, $"{Gen}/Prefabs/GroundStones.prefab");
            UnityEngine.Object.DestroyImmediate(go);
            return prefab;
        }

        /// <summary>The wheat fields as Tools/world/farm_fields.py lays them: x, z, half length, half width and angle of each.</summary>
        static float[] WheatFields()
        {
            var file = JsonUtility.FromJson<FieldFile>(File.ReadAllText(Path.GetFullPath(Data + "/props.json")));
            return (file.fields ?? new RimLine[0]).Where(f => f.flat != null && f.flat.Length == 6 && f.flat[5] == 1f)
                .SelectMany(f => f.flat.Take(5)).ToArray();
        }

        [Serializable] class FieldFile { public RimLine[] fields; }

        /// <summary>A plant the terrain grows as it does the grass (B1984), in the grass's own material with its own picture:
        /// ripe wheat (Tools/world/make_grain.py) and the woods' sword ferns (Tools/world/make_ferns.py).</summary>
        static GameObject CoverTuft(GameObject grass, string model, string picture, string named)
        {
            var src = model == null ? grass : AssetDatabase.LoadAssetAtPath<GameObject>($"{Art}/Models/{model}.fbx");      // null: the grass's own blades
            model ??= named;
            var tex = AssetDatabase.LoadAssetAtPath<Texture2D>($"{Art}/Textures/{picture}.png");
            var blades = grass.GetComponentInChildren<MeshRenderer>(true);
            var mesh = src != null ? src.GetComponentInChildren<MeshFilter>(true) : null;
            if (mesh == null || tex == null || blades == null)
            {
                Debug.LogError("[World] " + model + " is missing: it grows nowhere");
                return null;
            }
            var mat = new Material(blades.sharedMaterial) { name = named };
            mat.SetTexture("_BaseMap", tex);
            mat.SetColor("_BaseColor", Color.white);
            AssetDatabase.CreateAsset(mat, $"{Gen}/Materials/{named}.mat");
            var go = new GameObject(model);
            go.AddComponent<MeshFilter>().sharedMesh = mesh.sharedMesh;
            var r = go.AddComponent<MeshRenderer>();
            r.sharedMaterial = mat;
            r.shadowCastingMode = ShadowCastingMode.Off;
            var prefab = PrefabUtility.SaveAsPrefabAsset(go, $"{Gen}/Prefabs/{model}.prefab");
            UnityEngine.Object.DestroyImmediate(go);
            return prefab;
        }

        // ------------------------------------------------------------------ tiles
        static Terrain BuildTile(int tx, int tz, byte[] splat, TerrainLayer[] layers, GameObject[] protos, List<int> trees,
            Material terrainMat, Transform holder)
        {
            int res = meta.heightRes - 1, sres = meta.splatRes, S = meta.tiles * sres, L = layers.Length - 1;     // the last layer is the sea bed
            float x0 = -meta.half + tx * meta.tile, z0 = -meta.half + tz * meta.tile;
            var td = new TerrainData();
            td.heightmapResolution = meta.heightRes;
            td.size = new Vector3(meta.tile, meta.heightScale, meta.tile);
            var h = new float[res + 1, res + 1];
            for (int r = 0; r <= res; r++)
                for (int c = 0; c <= res; c++)
                    h[r, c] = hq[(tz * res + r) * N + tx * res + c] / 65535f;
            td.SetHeights(0, 0, h);
            // Cave passages (B524) run under the ground: open it where they pass through, and under the pools (B1809).
            if (poolCells == null) poolCells = WorldTown.PoolHoles(meta.half, meta.tile / res);
            var open = (meta.holes ?? new int[0]).Concat(poolCells).ToArray();
            if (open.Length > 1)
            {
                bool[,] solid = null;
                for (int i = 0; i + 1 < open.Length; i += 2)
                {
                    int r = open[i] - tz * res, c = open[i + 1] - tx * res;
                    if (r < 0 || r >= res || c < 0 || c >= res) continue;
                    if (solid == null)
                    {
                        solid = new bool[res, res];
                        for (int a0 = 0; a0 < res; a0++) for (int b0 = 0; b0 < res; b0++) solid[a0, b0] = true;
                    }
                    solid[r, c] = false;
                }
                if (solid != null) { td.SetHoles(0, 0, solid); Debug.Log($"[World] tile {tx},{tz}: openings in the ground"); }
            }
            td.baseMapResolution = 128;
            // The TerrainData must be an asset before its layers and splat weights are set (see RanchSceneBuilder).
            AssetDatabase.CreateAsset(td, $"{Gen}/Tiles/T{tx:D2}_{tz:D2}.asset");

            // Beach sand turns to the rippled sea bed from 2 to 5 m under the sea. Near the water it is that darker sand already,
            // as damp as the waves leave it, up to the tide line (B1984, build 3770: the beach was dry right into the sea).
            int beach = Array.IndexOf(meta.layers, "beach");
            var wet = new float[sres, sres];
            bool sea = false;
            if (beach >= 0)
                for (int r = 0; r < sres; r++)
                    for (int c = 0; c < sres; c++)
                    {
                        float y = meta.floor + meta.heightScale * h[Mathf.RoundToInt((r + 0.5f) / sres * res), Mathf.RoundToInt((c + 0.5f) / sres * res)];
                        wet[r, c] = Mathf.Max(Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(-2f, -5f, y)), 0.8f * Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.8f, 0.15f, y)));
                        sea |= wet[r, c] > 0.05f;
                    }

            // Only the ground layers this tile uses, so most tiles draw in one 4-layer pass.
            var sum = new float[L];
            var peak = new int[L];
            for (int r = 0; r < sres; r++)
                for (int c = 0; c < sres; c++)
                {
                    int g = ((tz * sres + r) * S + tx * sres + c) * L;
                    for (int k = 0; k < L; k++)
                    {
                        int w = splat[g + k];
                        sum[k] += w;
                        if (w > peak[k]) peak[k] = w;
                    }
                }
            var used = Enumerable.Range(0, L).Where(k => peak[k] > 12).OrderByDescending(k => sum[k]).Take(8).OrderBy(k => k).ToArray();
            if (used.Length == 0) used = new[] { 0 };
            int bedAt = -1, beachAt = Array.IndexOf(used, beach);
            if (sea && beachAt >= 0 && used.Length < 8) { bedAt = used.Length; used = used.Append(L).ToArray(); }
            td.alphamapResolution = sres;
            td.terrainLayers = used.Select(k => layers[k]).ToArray();
            var a = new float[sres, sres, used.Length];
            for (int r = 0; r < sres; r++)
                for (int c = 0; c < sres; c++)
                {
                    int g = ((tz * sres + r) * S + tx * sres + c) * L;
                    float tot = 0f;
                    for (int u = 0; u < used.Length; u++) if (u != bedAt) tot += splat[g + used[u]];
                    if (tot <= 0f) { a[r, c, 0] = 1f; continue; }
                    for (int u = 0; u < used.Length; u++) if (u != bedAt) a[r, c, u] = splat[g + used[u]] / tot;
                    if (bedAt < 0) continue;
                    a[r, c, bedAt] = a[r, c, beachAt] * wet[r, c];
                    a[r, c, beachAt] *= 1f - wet[r, c];
                }
            td.SetAlphamaps(0, 0, a);

            // Trees: prototypes for the kinds that grow here, instances in tile-normalized coordinates.
            int brush = meta.protos.Length;                             // the prefab after world.json's own kinds
            int KindOf(int k) => IsBrush((int)treeData[k + 2], treeData[k + 3]) ? brush : IsJuniper(splat, k) ? brush + 1 : snowPines.Contains(k) ? brush + (meta.protos[(int)treeData[k + 2]] == "PineA" ? 2 : 3) : (int)treeData[k + 2];
            var kinds = trees.Select(KindOf).Distinct().OrderBy(k => k).ToList();
            td.treePrototypes = kinds.Select(k => new TreePrototype { prefab = protos[k], bendFactor = 0f }).ToArray();
            var inst = new TreeInstance[trees.Count];
            for (int i = 0; i < trees.Count; i++)
            {
                int k = trees[i];
                int kind = KindOf(k);
                float s = kind == brush ? treeData[k + 3] * 8.5f                        // 0.09 to 0.16 of a tree: a bush 0.7 to 1.3 m tall
                    : kind == brush + 1 ? treeData[k + 3] * (meta.protos[(int)treeData[k + 2]] == "PineA" ? 4.5f : 3.6f)      // as tall as the small pine was, 3 to 6 m
                    : treeData[k + 3];
                // Every tree has its own build, low and broad to tall and narrow (B2221: a far hillside was rows of one round
                // ball). The same on every build (from the tree's position, not an unseeded random), so stills and camera
                // test rides repeat. The tower's view grows its trees the same way: World/Vista Tree, from AddTree's `tall`, and so do the orchard's apples.
                var shape = TreeShape(treeData[k], treeData[k + 1]);
                inst[i] = new TreeInstance
                {
                    position = new Vector3((treeData[k] - x0) / meta.tile, 0f, (treeData[k + 1] - z0) / meta.tile),
                    prototypeIndex = kinds.IndexOf(kind),
                    widthScale = s * shape.x,
                    heightScale = s * shape.y,
                    rotation = treeData[k + 4] * Mathf.Deg2Rad,
                    color = Color.white,
                    lightmapColor = Color.white,
                };
            }
            td.SetTreeInstances(inst, true);
            EditorUtility.SetDirty(td);

            var go = Terrain.CreateTerrainGameObject(td);
            go.name = $"World Tile {tx:D2},{tz:D2}";
            go.transform.SetParent(holder, false);
            go.transform.position = new Vector3(x0, meta.floor, z0);
            var t = go.GetComponent<Terrain>();
            t.materialTemplate = terrainMat;
            t.drawInstanced = true;
            t.heightmapPixelError = 6f;
            t.basemapDistance = 220f;
            t.treeDistance = TreeDistance;
            t.treeBillboardDistance = TreeDistance;
            // Every tree keeps its own LOD (full mesh near, our impostor far). Past this count Unity swaps in its own
            // terrain billboards, which it cannot draw for URP Lit trees: they showed as gray slabs ("monoliths",
            // B516) on the horizon.
            t.treeMaximumFullLODCount = 1000000;
            t.treeLODBiasMultiplier = 1f;
            t.detailObjectDistance = 0f;
            t.shadowCastingMode = ShadowCastingMode.On;
            t.groupingID = 7;
            return t;
        }

        /// <summary>A whole number of repeats in a 600 m tile. Unity counts a layer's repeats from each tile's own corner: at 16 m the
        /// rock came out at 37 and a half, so its picture jumped by half along every tile's edge, a straight line across the
        /// mountains (B1984, build 3770, world-new-ice-lake). Grass and meadow were a third to a half off as well.</summary>
        static Vector2 LayerTile(float tile) => Vector2.one * (600f / Mathf.Round(600f / tile));

        static TerrainLayer MakeLayer(string key)
        {
            var art = LayerArt[key];
            var tl = new TerrainLayer
            {
                diffuseTexture = AssetDatabase.LoadAssetAtPath<Texture2D>(art.diff),
                normalMapTexture = AssetDatabase.LoadAssetAtPath<Texture2D>(art.nor),
                tileSize = LayerTile(art.tile),
                normalScale = key == "sand" ? 0.25f : key == "beach" ? 0.4f : key == SeaBed ? 0.35f : key == "snow" ? 0.5f : 1f,   // soft sand and snow, not cracked mud
                // Matte ground. In URP a diffuse texture with an alpha channel locks this to 1 and takes the smoothness
                // from that alpha (prep_world_textures.py writes 0.03 to 0.12 there), so this value only matters without alpha.
                smoothness = 0f,
                metallic = 0f,
            };
            if (tl.diffuseTexture == null) Debug.LogWarning("[World] missing ground texture " + art.diff);
            AssetDatabase.CreateAsset(tl, $"{Gen}/Layers/{key}.terrainlayer");
            return tl;
        }

        // ------------------------------------------------------------------ trees
        static Material RanchMat(string name)
        {
            var m = AssetDatabase.LoadAssetAtPath<Material>($"{RanchMats}/{name}.mat");
            if (m == null) Debug.LogWarning("[World] ranch material missing: " + name);
            return m;
        }

        static readonly Dictionary<string, Material> Mats = new Dictionary<string, Material>();

        static Material Cutout(string name, string tex, float clip, Color tint, bool cullOff)
        {
            if (Mats.TryGetValue(name, out var cached)) return cached;
            var m = new Material(Shader.Find("Universal Render Pipeline/Lit")) { name = name };
            m.SetColor("_BaseColor", tint);
            var t = string.IsNullOrEmpty(tex) ? null : AssetDatabase.LoadAssetAtPath<Texture2D>(tex);
            if (t) m.SetTexture("_BaseMap", t);
            m.SetFloat("_Smoothness", 0.08f);
            m.SetFloat("_Metallic", 0f);
            if (cullOff)
            {
                m.SetFloat("_Cull", (float)CullMode.Off);
                m.doubleSidedGI = true;
            }
            if (clip > 0f)
            {
                m.SetFloat("_AlphaClip", 1f);
                m.SetFloat("_Cutoff", clip);
                m.EnableKeyword("_ALPHATEST_ON");
                m.SetOverrideTag("RenderType", "TransparentCutout");
                m.renderQueue = (int)RenderQueue.AlphaTest;
            }
            m.enableInstancing = true;
            AssetDatabase.CreateAsset(m, $"{Gen}/Materials/{name}.mat");
            Mats[name] = m;
            return m;
        }

        /// <summary>Leaf and needle cards in the classic look take Ranch/Leaf (B1984): lit as URP Lit lit them, plus
        /// crown tops that are lighter and warmer seen from above and color that drifts from crown to crown. Keeps the
        /// material's own values (the shader has URP Lit's property names).</summary>
        static Material Leafy(Material m)
        {
            var sh = Shader.Find("Ranch/Leaf");
            if (m != null && sh != null && m.shader != sh) { m.shader = sh; m.renderQueue = (int)RenderQueue.AlphaTest; }
            return m;
        }

        static Material MatFor(string key, bool autumn)
        {
            switch (key)
            {
                case "leaf_cards":
                    return autumn ? Leafy(Cutout("leaf_autumn", Art + "/Textures/world_leaf_autumn_atlas.png", 0.38f, Color.white, true)) : RanchMat("leaf_cards");
                case "canopy_core":
                    // An autumn tree kept the green tree's dark green core, which showed through the orange leaves as
                    // green blotches (B1984, build 3738 lane still); the far picture already uses this color.
                    // Build 3748 (world-ridge-lane): in the crown's own shade that brown drew as near-black holes
                    // (38, 20, 6 beside leaves at 84, 57, 13), so it is lighter and more golden: leaves in shade.
                    // StyleLook.CoreGainFor takes the difference back out, so the bright look is unchanged.
                    return autumn ? Cutout("canopy_core_autumn", null, 0f, new Color(0.50f, 0.29f, 0.06f), false) : RanchMat(key);
                case "bark":
                    return RanchMat(key);
                case "needle_cards":
                {
                    var needles = Leafy(Cutout("needle_cards", Art + "/Textures/world_needle_atlas.png", 0.4f, new Color(0.92f, 0.95f, 0.9f), true));
                    if (needles != null && needles.HasProperty("_CNeedle")) needles.SetFloat("_CNeedle", 1f);      // near black beside leafy trees in true color (B1984, build 3769)
                    return needles;
                }
                case "needle_cards_snow":                            // snow along the boughs (Tools/world/snow_pines.py, B1984)
                {
                    var sn = Leafy(Cutout("needle_cards_snow", Art + "/Textures/world_needle_snow_atlas.png", 0.4f, Color.white, true));
                    if (sn != null && sn.HasProperty("_Snowy")) sn.SetFloat("_Snowy", 1f);      // none on a bough's underside
                    return sn;
                }
                case "needle_cards_snowfar":
                {
                    // the two pines' far pictures only: columns 2 and 3, rows 2 to 4 of the far trees' atlas
                    var sf = Leafy(Cutout("needle_cards_snowfar", Art + "/Textures/world_impostor_snow_atlas.png", 0.45f, Color.white, true));
                    if (sf == null) return null;
                    sf.SetTextureScale("_BaseMap", new Vector2(2f, 4f / 3f));
                    sf.SetTextureOffset("_BaseMap", new Vector2(-0.5f, 0f));
                    if (sf.HasProperty("_LiftScale")) sf.SetFloat("_LiftScale", 0.45f);
                    if (sf.HasProperty("_Snowy")) sf.SetFloat("_Snowy", 0.3f);      // its light grays are snow; under 0.5 no side counts as an underside
                    return sf;
                }
                case "needle_cards_sage":
                    return Leafy(Cutout("needle_cards_sage", Art + "/Textures/world_sage_atlas.png", 0.4f, Color.white, true));
                case "needle_cards_juniper":
                    return Leafy(Cutout("needle_cards_juniper", Art + "/Textures/world_juniper_atlas.png", 0.4f, Color.white, true));
                case "pine_core":          // as green as the needles in shade: gray, it showed as black holes in the dark forest (B1984, build 3766)
                    // and half as light as the needles round it: in true color 0.05, 0.125, 0.062 was a quarter, black slabs again (build 3770)
                    return Cutout("pine_core", null, 0f, new Color(0.095f, 0.16f, 0.095f), false);
                case "impostor":
                {
                    // The far-tree cards take the leaf shader too (B1984, build 3748: a far pine forest seen from a
                    // ridge stayed a near-black slab beside lifted near trees). Their normals point straight up, so the
                    // whole card would take the full lift where a near tree lifts only its up-facing leaves: 0.45 of it.
                    var imp = Leafy(Cutout("impostor", Art + "/Textures/world_impostor_atlas.png", 0.45f, Color.white, true));
                    if (imp != null && imp.HasProperty("_LiftScale")) imp.SetFloat("_LiftScale", 0.45f);
                    if (imp != null && imp.HasProperty("_CNeedle")) imp.SetFloat("_CNeedle", 0.5f);      // only its dark pictures, the pines
                    return imp;
                }
            }
            Debug.LogWarning("[World] no material for " + key);
            return null;
        }

        static GameObject Model(string path, bool autumn)
        {
            var src = AssetDatabase.LoadAssetAtPath<GameObject>(path);
            if (src == null) throw new Exception("[World] missing model " + path);
            var inst = (GameObject)PrefabUtility.InstantiatePrefab(src);
            foreach (var r in inst.GetComponentsInChildren<Renderer>(true))
            {
                var shared = r.sharedMaterials;
                for (int i = 0; i < shared.Length; i++)
                    shared[i] = MatFor(shared[i] ? shared[i].name.Split(' ')[0] : "", autumn) ?? shared[i];
                r.sharedMaterials = shared;
                r.shadowCastingMode = ShadowCastingMode.On;
            }
            PrefabUtility.UnpackPrefabInstance(inst, PrefabUnpackMode.Completely, InteractionMode.AutomatedAction);
            return inst;
        }

        /// <summary>A tree of the ranch's art with its leaves and bark on, for a tree placed as an object.</summary>
        internal static GameObject TreeModel(string path) => Model(path, false);
        internal static string RanchTree(string kind) => $"{RanchArt}/Models/{kind}.fbx";

        /// <summary>The light tree (under 1,000 triangles) that stands in for each full one at middle distance, sized to match.</summary>
        static readonly Dictionary<string, (string model, Vector3 size)> MidTree = new Dictionary<string, (string, Vector3)>
        {
            ["TreeA"] = ("TreeFarA", new Vector3(0.96f, 1f, 0.96f)),
            ["TreeB"] = ("TreeFarB", new Vector3(0.97f, 1.3f, 0.97f)),     // both blossom in spring
            ["TreeC"] = ("TreeFarA", new Vector3(0.86f, 0.82f, 0.86f)),
        };

        /// <summary>How wide (x) and how tall (y) the tree at a place is grown, as a share of its size. Anything hung on a tree
        /// has to use this too, or it floats beside it, as the orchard's apples did.</summary>
        public static Vector2 TreeShape(float x, float z)
        {
            float tall = Mathf.Repeat(Mathf.Sin(x * 12.9898f + z * 78.233f) * 43758.55f, 1f);
            return new Vector2(1.08f - 0.24f * tall, 0.82f + 0.34f * tall);
        }

        /// <summary>The full tree that stands in for each light kind close by, sized to match (B2280). Half the world's leafy
        /// trees are light ones, whose 3 m leaf cards showed hand-long leaves to anyone who walked up to them.</summary>
        static readonly Dictionary<string, (string model, Vector3 size)> FullTree = new Dictionary<string, (string, Vector3)>
        {
            ["TreeFarA"] = ("TreeA", new Vector3(1.04f, 1f, 1.04f)),
            ["TreeFarB"] = ("TreeB", new Vector3(1.03f, 0.84f, 1.03f)),
            ["AutumnA"] = ("TreeC", new Vector3(1.16f, 1.22f, 1.16f)),
        };

        /// <summary>What throws a tree's shade past the shadow distance (World/TreeShade): the crown's radius, the height
        /// of its middle, and half its height, in meters, measured on each model.</summary>
        static readonly Dictionary<string, Vector3> ShadeShape = new Dictionary<string, Vector3>
        {
            ["TreeA"] = new Vector3(4.7f, 7.3f, 3.6f),
            ["TreeB"] = new Vector3(5.4f, 8.2f, 4.4f),
            ["TreeC"] = new Vector3(4.4f, 5.9f, 3.2f),
            ["TreeFarA"] = new Vector3(4.9f, 7.3f, 3.6f),
            ["TreeFarB"] = new Vector3(5.2f, 6.2f, 3.1f),
            ["PineA"] = new Vector3(3.1f, 10.4f, 6.8f),
            ["PineB"] = new Vector3(2.6f, 8.6f, 5.6f),
            ["AutumnA"] = new Vector3(4.9f, 7.3f, 3.6f),
        };

        static Mesh shadeMesh;
        static Material shadeMat;

        /// <summary>The flat patch of shade a tree lays on the ground where real shadows have stopped (B1984). One mesh
        /// and one material for every kind, so they draw together. Null when the shader did not compile.</summary>
        static Renderer ShadeOf(string kind, Transform root, string name)
        {
            if (!ShadeShape.TryGetValue(kind, out var shape)) return null;
            if (shadeMat == null)
            {
                var sh = Shader.Find("World/TreeShade");
                if (sh == null || ShaderUtil.ShaderHasError(sh)) { Debug.LogError("[World] World/TreeShade missing or broken: far trees get no shade"); return null; }
                shadeMat = new Material(sh) { name = "tree_shade", enableInstancing = true, renderQueue = (int)RenderQueue.AlphaTest - 1 };
                AssetDatabase.CreateAsset(shadeMat, Gen + "/Materials/TreeShade.mat");
                // Small, inside the crown's footprint, so a tree's size (and with it its LOD distances) stays what it was;
                // the shader lays the corners out.
                shadeMesh = new Mesh
                {
                    name = "TreeShade",
                    vertices = new[] { new Vector3(-0.5f, 0f, -0.5f), new Vector3(-0.5f, 0f, 0.5f), new Vector3(0.5f, 0f, -0.5f), new Vector3(0.5f, 0f, 0.5f) },
                    uv = new[] { new Vector2(0f, -1f), new Vector2(0f, 1f), new Vector2(1f, -1f), new Vector2(1f, 1f) },
                    triangles = new[] { 0, 1, 2, 2, 1, 3 },
                };
                shadeMesh.RecalculateBounds();
                AssetDatabase.CreateAsset(shadeMesh, Gen + "/Materials/TreeShade.asset");
            }
            var go = new GameObject(name);
            go.transform.SetParent(root, false);
            go.transform.localScale = shape;
            go.AddComponent<MeshFilter>().sharedMesh = shadeMesh;
            var r = go.AddComponent<MeshRenderer>();
            r.sharedMaterial = shadeMat;
            r.shadowCastingMode = ShadowCastingMode.Off;
            r.receiveShadows = false;
            r.lightProbeUsage = LightProbeUsage.Off;
            r.reflectionProbeUsage = ReflectionProbeUsage.Off;
            return r;
        }

        /// <summary>Desert brush (B1984, build 3765: the round leafy trees at a tenth of their size read as toy trees on the
        /// sand). Every leafy tree under a fifth of its size is laid as sagebrush instead (Tools/world/build_sagebrush.py):
        /// 260 triangles near, 20 far, no trunk to run into.</summary>
        internal const string SageKind = "Sagebrush";
        internal static bool IsBrush(int kind, float scale) => scale < 0.2f && kind >= 0 && kind < meta.protos.Length && !meta.protos[kind].StartsWith("Pine");

        /// <summary>A small pine on sand or red rock is laid as a juniper (B1984, build 3765: spruces at a quarter of their
        /// size stood in the canyons like Christmas trees; Tools/world/build_juniper.py).</summary>
        internal const string JuniperKind = "Juniper";
        internal static bool IsJuniper(byte[] splat, int k)
        {
            int kind = (int)treeData[k + 2];
            if (treeData[k + 3] >= 0.4f || kind < 0 || kind >= meta.protos.Length || !meta.protos[kind].StartsWith("Pine")) return false;
            int L = meta.layers.Length, S = meta.tiles * meta.splatRes, sand = Array.IndexOf(meta.layers, "sand"), red = Array.IndexOf(meta.layers, "redrock");
            if (sand < 0 || red < 0) return false;
            int c = Mathf.Clamp((int)((treeData[k] + meta.half) / (2f * meta.half) * S), 0, S - 1), r = Mathf.Clamp((int)((treeData[k + 1] + meta.half) / (2f * meta.half) * S), 0, S - 1);
            int g = (r * S + c) * L;
            return splat[g + sand] + splat[g + red] > 140;
        }

        /// <summary>The pines that stand on snow (the indexes of their rows in treeData): they carry snow themselves (B1984, build
        /// 3765: bare green pines around the igloos and the Winter Village).</summary>
        internal static readonly HashSet<int> snowPines = new HashSet<int>();
        static void FindSnowPines(byte[] splat)
        {
            snowPines.Clear();
            int L = meta.layers.Length, S = meta.tiles * meta.splatRes, white = Array.IndexOf(meta.layers, "snow");
            if (white < 0) return;
            for (int k = 0; k + 4 < treeData.Length; k += 5)
            {
                int kind = (int)treeData[k + 2];
                if (kind < 0 || kind >= meta.protos.Length || !meta.protos[kind].StartsWith("Pine")) continue;
                int c = Mathf.Clamp((int)((treeData[k] + meta.half) / (2f * meta.half) * S), 0, S - 1), r = Mathf.Clamp((int)((treeData[k + 1] + meta.half) / (2f * meta.half) * S), 0, S - 1);
                if (splat[(r * S + c) * L + white] > 110) snowPines.Add(k);
            }
            Debug.Log($"[World] {snowPines.Count} pines stand on snow and carry some");
        }

        static GameObject MakeDesertPlant(string kind, float nearTo, float farTo)
        {
            var root = new GameObject(kind);
            var near = Model($"{Art}/Models/{kind}.fbx", false);
            near.name = "LOD0";
            near.transform.SetParent(root.transform, false);
            var far = Model($"{Art}/Models/{kind}_Far.fbx", false);
            far.name = "Far";                                       // not "LOD1": WorldLookout takes the far trees' picture from that one
            far.transform.SetParent(root.transform, false);
            foreach (var r in far.GetComponentsInChildren<Renderer>()) r.shadowCastingMode = ShadowCastingMode.Off;
            var lod = root.AddComponent<LODGroup>();
            lod.fadeMode = LODFadeMode.None;
            lod.SetLODs(new[] { new LOD(nearTo, near.GetComponentsInChildren<Renderer>()), new LOD(farTo, far.GetComponentsInChildren<Renderer>()) });
            lod.RecalculateBounds();
            if (kind == JuniperKind)                                // its trunk stops you; brush does not
            {
                var trunk = root.AddComponent<CapsuleCollider>();
                trunk.radius = 0.24f;
                trunk.height = 1.8f;
                trunk.center = new Vector3(0f, 0.7f, 0f);
            }
            var prefab = PrefabUtility.SaveAsPrefabAsset(root, $"{Gen}/Prefabs/{kind}.prefab");
            UnityEngine.Object.DestroyImmediate(root);
            return prefab;
        }

        /// <summary>World.WorldFarTrees copies the far cards while the game runs. A model imported before WorldImportRules
        /// said so is still in the build machine's kept library as it was, so it is imported again.</summary>
        static void ReadableCard(string path)
        {
            var mf = AssetDatabase.LoadAssetAtPath<GameObject>(path)?.GetComponentInChildren<MeshFilter>(true);
            if (mf == null || mf.sharedMesh == null || mf.sharedMesh.isReadable) return;
            AssetDatabase.ImportAsset(path, ImportAssetOptions.ForceUpdate);
            mf = AssetDatabase.LoadAssetAtPath<GameObject>(path)?.GetComponentInChildren<MeshFilter>(true);
            if (mf == null || !mf.sharedMesh.isReadable) Debug.LogError("[World] far trees FAIL: can't read " + path);
        }

        /// <summary>Tree prefab with a full mesh near, a light one at middle distance and a billboard far, then culled.</summary>
        static GameObject MakeTreePrefab(string kind)
        {
            if (kind == SageKind) return MakeDesertPlant(SageKind, 0.035f, 0.0025f);
            if (kind == JuniperKind) return MakeDesertPlant(JuniperKind, 0.06f, 0.004f);
            bool snowy = kind.EndsWith("Snow");
            string prefabName = kind;
            if (snowy) kind = kind.Substring(0, kind.Length - 4);        // the same pine, other pictures
            bool autumn = kind == "AutumnA";
            bool pine = kind.StartsWith("Pine");
            string meshPath = pine ? $"{Art}/Models/{kind}.fbx" : $"{RanchArt}/Models/{(autumn ? "TreeFarA" : kind)}.fbx";
            var root = new GameObject(prefabName);
            // The world's own orange tree is a green tree outside fall now, like the rest (B1984: one tree in ten stood
            // orange in a spring wood). It keeps its shape and turns gold with the others in fall (Rider.Seasons);
            // MatFor's autumn materials are no longer used.
            bool lightKind = FullTree.TryGetValue(kind, out var full);
            GameObject near;
            if (lightKind)
            {
                near = new GameObject("LOD0");
                near.transform.localScale = full.size;
                Model(RanchTree(full.model), false).transform.SetParent(near.transform, false);
            }
            else
            {
                near = Model(meshPath, false);
                near.name = "LOD0";
            }
            near.transform.SetParent(root.transform, false);
            // The light tree mesh stands in from there to where the flat picture takes over (B1843). A phone halves the
            // distances below, so the pictures stood 50 m away, where you can see that they are flat.
            GameObject mid = null;
            if (MidTree.TryGetValue(kind, out var light))
            {
                mid = new GameObject("LODMid");
                mid.transform.SetParent(root.transform, false);
                mid.transform.localScale = light.size;
                Model($"{RanchArt}/Models/{light.model}.fbx", false).transform.SetParent(mid.transform, false);
                foreach (var r in mid.GetComponentsInChildren<Renderer>()) r.shadowCastingMode = ShadowCastingMode.Off;
            }
            else if (lightKind)                                     // takes over well inside the shadow distance, so it still throws its shadow
            {
                mid = Model(meshPath, false);
                mid.name = "LODMid";
                mid.transform.SetParent(root.transform, false);
            }
            ReadableCard($"{Art}/Models/Imp_{kind}.fbx");
            var far = Model($"{Art}/Models/Imp_{kind}.fbx", false);
            far.name = "LOD1";
            far.transform.SetParent(root.transform, false);
            foreach (var r in far.GetComponentsInChildren<Renderer>()) r.shadowCastingMode = ShadowCastingMode.Off;
            if (snowy)
                foreach (var r in root.GetComponentsInChildren<Renderer>())
                    r.sharedMaterials = r.sharedMaterials.Select(m => m == null ? m : m.name == "needle_cards" ? MatFor("needle_cards_snow", false) : m.name == "impostor" ? MatFor("needle_cards_snowfar", false) : m).ToArray();
            var lod = root.AddComponent<LODGroup>();
            lod.fadeMode = LODFadeMode.None;
            // Each LOD carries its own patch of shade; the near ones draw nothing until the real shadow has faded.
            Renderer[] With(GameObject g, string shade) => g.GetComponentsInChildren<Renderer>().Append(ShadeOf(kind, root.transform, shade)).Where(r => r != null).ToArray();
            var flat = new LOD(0.0006f, With(far, "Shade1"));
            lod.SetLODs(mid != null
                ? new[] { new LOD(lightKind ? 0.22f : 0.10f, With(near, "Shade0")), new LOD(0.045f, With(mid, "ShadeMid")), flat }
                : new[] { new LOD(pine ? 0.10f : 0.045f, With(near, "Shade0")), flat });
            lod.RecalculateBounds();
            var cap = root.AddComponent<CapsuleCollider>();
            cap.direction = 1;
            cap.radius = pine ? 0.4f : 0.5f;
            cap.height = 6f;
            cap.center = new Vector3(0f, 3f, 0f);
            var prefab = PrefabUtility.SaveAsPrefabAsset(root, $"{Gen}/Prefabs/{prefabName}.prefab");
            UnityEngine.Object.DestroyImmediate(root);
            return prefab;
        }

        // ------------------------------------------------------------------ air under the pines
        /// <summary>How thick the pines stand, in 60 m squares, for World.ForestMist: none under 70 to the hectare, all of it
        /// from 150 (the Dark Forest has 200, the logging camp 100).</summary>
        static void BuildMist(Transform holder, float[] trees)
        {
            int n = Mathf.RoundToInt(2f * meta.half / 60f);
            var count = new float[n * n];
            int pines = 0;
            for (int i = 0; i + 4 < trees.Length; i += 5)
            {
                int kind = (int)trees[i + 2];
                if (kind < 0 || kind >= meta.protos.Length || !meta.protos[kind].StartsWith("Pine")) continue;
                int c = Mathf.FloorToInt((trees[i] + meta.half) / 60f), r = Mathf.FloorToInt((trees[i + 1] + meta.half) / 60f);
                if (c < 0 || r < 0 || c >= n || r >= n) continue;
                count[r * n + c]++;
                pines++;
            }
            var thick = new byte[n * n];
            int woods = 0;
            for (int r = 1; r < n - 1; r++)
                for (int c = 1; c < n - 1; c++)
                {
                    int k = r * n + c;
                    float near = count[k] * 0.4f + (count[k - 1] + count[k + 1] + count[k - n] + count[k + n]) * 0.15f;      // trees in 60 x 60 m
                    thick[k] = (byte)Mathf.RoundToInt(255f * Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(70f, 150f, near / 0.36f)));
                    if (thick[k] > 127) woods++;
                }
            var go = new GameObject("ForestMist");
            go.transform.SetParent(holder, false);
            var mist = go.AddComponent<ForestMist>();
            mist.half = meta.half;
            mist.across = n;
            mist.thick = thick;
            EditorUtility.SetDirty(mist);
            Debug.Log($"[World] forest mist: {pines} pines, {woods * 0.36f:F0} hectares of thick wood");
            if (woods == 0) Debug.LogError("[World] forest mist FAIL: no thick wood found");
        }

        // ------------------------------------------------------------------ sea + edges
        static void BuildWater(Transform holder)
        {
            var sh = Shader.Find("World/Water");
            if (sh == null) { Debug.LogError("[World] World/Water shader missing"); return; }
            var m = new Material(sh) { name = "WorldWater" };
            m.SetTexture("_RippleTex", AssetDatabase.LoadAssetAtPath<Texture2D>(Art + "/Textures/world_water_ripple.png"));
            m.SetTexture("_DepthTex", AssetDatabase.LoadAssetAtPath<Texture2D>(Art + "/Textures/world_water_depth.png"));
            m.SetVector("_WorldRect", new Vector4(-meta.half, -meta.half, 2 * meta.half, 0));
            // The two salt marshes get still, peat-dark water instead of the beaches' clear teal (B1984); radii as make_world.py lays them.
            foreach (var pl in meta.placeList ?? new Place[0])
            {
                if (pl.name == "marsh") m.SetVector("_MarshA", new Vector4(pl.x, pl.z, 300f, 0));
                if (pl.name == "heron") m.SetVector("_MarshB", new Vector4(pl.x, pl.z, 430f, 0));
            }
            AssetDatabase.CreateAsset(m, Gen + "/Materials/WorldWater.mat");

            // The open sea lies west and north-west; the quad runs out past the map edge to the horizon. Its east
            // edge comes from the ground itself: 150 m past the easternmost point that lies below sea level. A fixed
            // edge (x = -700) left a 150 m strip of sea bed at the beach dry after the coast was moved in (B292).
            // Over land the shader draws nothing (depth 0), so the extra reach costs nothing to the eye.
            float eastWet = -700f;
            if (hq != null)
            {
                float step = 2f * meta.half / (N - 1);
                ushort sea = (ushort)Mathf.Clamp(Mathf.FloorToInt((meta.seaLevel - meta.floor) / meta.heightScale * 65535f), 0, 65535);
                int col = -1;
                for (int r = 0; r < N; r++)
                    for (int c = N - 1; c > col; c--)
                        if (hq[r * N + c] < sea) { col = c; break; }
                if (col >= 0) eastWet = -meta.half + col * step;
                Debug.Log($"[World] sea: easternmost ground below sea level at x = {eastWet:F0}, surface drawn to x = {eastWet + 150f:F0}");
            }
            float x0 = -16000f, x1 = Mathf.Max(-700f, eastWet + 150f), z0 = -16000f, z1 = 16000f;
            var mesh = new Mesh { name = "Sea" };
            int n = 16;
            var v = new List<Vector3>();
            var tri = new List<int>();
            for (int j = 0; j <= n; j++)
                for (int i = 0; i <= n; i++)
                    v.Add(new Vector3(Mathf.Lerp(x0, x1, i / (float)n), meta.seaLevel, Mathf.Lerp(z0, z1, j / (float)n)));
            for (int j = 0; j < n; j++)
                for (int i = 0; i < n; i++)
                {
                    int a = j * (n + 1) + i;
                    tri.AddRange(new[] { a, a + n + 1, a + 1, a + 1, a + n + 1, a + n + 2 });
                }
            mesh.SetVertices(v);
            mesh.SetTriangles(tri, 0);
            mesh.RecalculateNormals();
            mesh.RecalculateBounds();
            AssetDatabase.CreateAsset(mesh, Gen + "/Sea.asset");
            var go = new GameObject("Sea");
            go.transform.SetParent(holder, false);
            go.AddComponent<MeshFilter>().sharedMesh = mesh;
            var mr = go.AddComponent<MeshRenderer>();
            mr.sharedMaterial = m;
            mr.shadowCastingMode = ShadowCastingMode.Off;
            mr.receiveShadows = false;
            mr.reflectionProbeUsage = ReflectionProbeUsage.Off;      // the sea mirrors the sky, never a room's reflection picture (B1984)
        }

        static void BuildEdges(Transform holder)
        {
            // Invisible walls up in the rim's mountains, 5 m past where a rider or a walker is turned back (B1553), so
            // nothing else, such as the truck, leaves the land either.
            float h = global::Ranch.RanchHorse.WorldEdge + 5f, tall = 1200f;
            var edges = new GameObject("World Edge").transform;
            edges.SetParent(holder, false);
            void Wall(string name, Vector3 c, Vector3 size)
            {
                var g = new GameObject(name);
                g.transform.SetParent(edges, false);
                g.transform.position = c;
                g.AddComponent<BoxCollider>().size = size;
            }
            Wall("North", new Vector3(0, 0, h + 5), new Vector3(2 * h + 20, tall, 10));
            Wall("South", new Vector3(0, 0, -h - 5), new Vector3(2 * h + 20, tall, 10));
            Wall("East", new Vector3(h + 5, 0, 0), new Vector3(10, tall, 2 * h + 20));
            Wall("West", new Vector3(-h - 5, 0, 0), new Vector3(10, tall, 2 * h + 20));
        }

        // ------------------------------------------------------------------ screenshots
        static string ShotDir()
        {
            var args = Environment.GetCommandLineArgs();
            for (int i = 0; i < args.Length - 1; i++)
                if (args[i] == "-ranchScreenshot") return Path.GetDirectoryName(Path.GetFullPath(args[i + 1]));
            return Path.GetFullPath("../build/screenshots");
        }

        static void TryShot(Action a)
        {
            try { a(); }
            catch (Exception e) { Debug.LogWarning("[World] screenshot failed: " + e); }
        }

        static Camera ShotCamera(float fov, float far)
        {
            var go = new GameObject("World Shot Camera");
            var cam = go.AddComponent<Camera>();
            cam.fieldOfView = fov;
            cam.nearClipPlane = 0.5f;
            cam.farClipPlane = far;
            cam.clearFlags = CameraClearFlags.Skybox;
            var data = cam.GetUniversalAdditionalCameraData();
            data.renderPostProcessing = true;
            data.antialiasing = AntialiasingMode.SubpixelMorphologicalAntiAliasing;
            return cam;
        }

        /// <summary>High oblique view over the whole map from the south, framed like world-map-render.jpg.</summary>
        static void Overview(string path) =>
            Overview(path, new Vector3(350f, 5600f, -5200f), new Vector3(350f, 0f, 350f), 46f);

        static void Overview(string path, Vector3 from, Vector3 at, float fov)
        {
            var cam = ShotCamera(fov, 30000f);
            bool fog = RenderSettings.fog;
            float lodBias = QualitySettings.lodBias;
            float shadowDist = QualitySettings.shadowDistance;
            var terrains = UnityEngine.Object.FindObjectsByType<Terrain>(FindObjectsSortMode.None);
            var keep = terrains.Select(t => (t.treeDistance, t.heightmapPixelError, t.basemapDistance)).ToArray();
            try
            {
                RenderSettings.fog = false;
                QualitySettings.lodBias = 6f;
                foreach (var t in terrains) { t.treeDistance = 30000f; t.heightmapPixelError = 2f; t.basemapDistance = 30000f; }
                cam.transform.position = from;
                cam.transform.LookAt(at);
                Render(cam, path, 1920, 1080);
            }
            finally
            {
                RenderSettings.fog = fog;
                QualitySettings.lodBias = lodBias;
                QualitySettings.shadowDistance = shadowDist;
                for (int i = 0; i < terrains.Length; i++)
                    (terrains[i].treeDistance, terrains[i].heightmapPixelError, terrains[i].basemapDistance) = keep[i];
                UnityEngine.Object.DestroyImmediate(cam.gameObject);
            }
        }

        /// <summary>The fill light of a hall (B1539) for a still taken inside one; hall is HallLight.Measure at the camera.
        /// The caller puts RenderSettings.ambientMode and ambientProbe back.</summary>
        public static void HallFill(float hall)
        {
            HallLight.Mirror(hall > 0.5f);                   // B2410: shiny things mirror a room indoors; the caller also calls Mirror(false) after
            if (hall <= 0f) return;
            Color up = Color.Lerp(RenderSettings.ambientSkyColor, global::Ranch.RanchClock.HallSky, hall);
            Color side = Color.Lerp(RenderSettings.ambientEquatorColor, global::Ranch.RanchClock.HallSide, hall);
            Color down = Color.Lerp(RenderSettings.ambientGroundColor, global::Ranch.RanchClock.HallGround, hall);
            // B2306: a probe's light is used as it is, while the game turns these screen colors into real light first. Without this step
            // every hall still up to build 3769 had about half again more fill light than a phone draws.
            up = up.linear; side = side.linear; down = down.linear;
            var sh = new SphericalHarmonicsL2();
            sh.AddAmbientLight(side);
            sh.AddDirectionalLight(Vector3.up, up - side, 0.5f);
            sh.AddDirectionalLight(Vector3.down, down - side, 0.5f);
            RenderSettings.ambientMode = AmbientMode.Custom;
            RenderSettings.ambientProbe = sh;
        }

        /// <summary>Eye-level frames in each region, to judge the ground, trees and sea up close.</summary>
        static void GroundShots(string dir)
        {
            var cam = ShotCamera(55f, 3500f);
            var forSale = CityMarket.CityMarketPens.StillShow();   // the City Horse Market's horses on show (B1080)
            forSale.AddRange(WorldTown.LodgingStillShow());        // horses tied out and stalled at the lodgings (B1412)
            forSale.AddRange(global::Jobs.JobHorses.PoloStillShow());   // the polo ponies at their rails (B1984)
            global::World.SaleCrowd.StillShow(true);                // the people in the sale hall's stands (B1388)
            try
            {
                var views = new (string name, Vector2 from, Vector2 to, float eye)[]
                {
                    ("world-ranch-lane", new Vector2(6f, 17f), new Vector2(120f, 22f), 1.9f),
                    ("world-signpost", new Vector2(309f, 21f), new Vector2(330f, 28f), 1.9f),
                    // B1453: the fingerpost boards close up, drawn with the low-memory texture limit (an eighth size)
                    // that blurred the words on an Android phone; sign textures must stay crisp under it
                    ("world-signpost-close-lowmem", new Vector2(319.3f, 25.0f), new Vector2(319.3f, 40.0f), 3.3f),
                    ("world-road-to-town", new Vector2(322f, 20f), new Vector2(440f, 30f), 1.7f),
                    ("world-town-gate", new Vector2(342f, 31f), new Vector2(440f, 30f), 1.8f),
                    ("world-gate-close", new Vector2(366f, 30.5f), new Vector2(440f, 30f), 1.7f),
                    ("world-shopkeeper", new Vector2(465f, 33.5f), new Vector2(465f, 45.9f), 1.6f),
                    ("world-town-plaza", new Vector2(426f, 17f), new Vector2(448f, 42f), 1.8f),
                    ("world-town-air", new Vector2(350f, -80f), new Vector2(440f, 30f), 85f),
                    ("world-town-lane", new Vector2(441f, 92f), new Vector2(440f, 30f), 1.8f),
                    ("world-town-sidewalk", new Vector2(462f, 25.6f), new Vector2(500f, 33f), 1.7f),
                    ("world-city-sidewalk", new Vector2(3293.0f, 3245.0f), new Vector2(3360.0f, 3246.5f), 1.7f),
                    ("world-town-lane-poles", new Vector2(402f, 76.5f), new Vector2(470f, 79.5f), 1.7f),
                    ("world-town-signs", new Vector2(538f, 33.5f), new Vector2(500f, 36f), 1.7f),
                    // every small town on its streets, from the road and from above (B1669), and Blackberry's garden, the docks and the lake
                    ("world-streets-pine", new Vector2(185.5f, 1137.7f), new Vector2(147.3f, 1096.7f), 2.6f),
                    ("world-streets-pine-air", new Vector2(170.0f, 1168.3f), new Vector2(146.5f, 1094.6f), 38f),
                    ("world-streets-copper", new Vector2(1665.7f, 1089.3f), new Vector2(1708.0f, 1052.4f), 2.6f),
                    ("world-streets-copper-air", new Vector2(1677.9f, 1121.3f), new Vector2(1708.9f, 1050.4f), 38f),
                    ("world-streets-maple", new Vector2(1715.5f, -1289.0f), new Vector2(1757.0f, -1251.2f), 2.6f),
                    ("world-streets-maple-air", new Vector2(1728.4f, -1320.8f), new Vector2(1758.0f, -1249.2f), 38f),
                    ("world-streets-dry", new Vector2(-310.3f, -1234.1f), new Vector2(-334.9f, -1183.6f), 2.6f),
                    ("world-streets-dry-air", new Vector2(-334.0f, -1258.8f), new Vector2(-335.0f, -1181.4f), 38f),
                    ("world-streets-bluebell", new Vector2(-590.5f, 1666.5f), new Vector2(-556.7f, 1711.3f), 2.6f),
                    ("world-streets-bluebell-air", new Vector2(-623.3f, 1676.3f), new Vector2(-554.8f, 1712.4f), 38f),
                    ("world-streets-gull", new Vector2(-1575.9f, 3259.5f), new Vector2(-1618.7f, 3223.2f), 2.6f),
                    ("world-streets-gull-air", new Vector2(-1587.7f, 3291.7f), new Vector2(-1619.7f, 3221.2f), 38f),
                    ("world-streets-east", new Vector2(2248.9f, -311.0f), new Vector2(2238.9f, -255.8f), 2.6f),
                    ("world-streets-east-air", new Vector2(2282.7f, -317.0f), new Vector2(2237.7f, -254.0f), 38f),
                    ("world-streets-rail", new Vector2(431.2f, -2352.5f), new Vector2(376.9f, -2366.7f), 2.6f),
                    ("world-streets-rail-air", new Vector2(434.6f, -2318.4f), new Vector2(375.1f, -2368.0f), 38f),
                    ("world-streets-fern", new Vector2(635.9f, 2789.7f), new Vector2(686.4f, 2765.1f), 2.6f),
                    ("world-streets-fern-air", new Vector2(611.2f, 2766.0f), new Vector2(688.6f, 2765.0f), 38f),
                    ("world-streets-sage", new Vector2(-807.9f, -2767.3f), new Vector2(-837.3f, -2815.2f), 2.6f),
                    ("world-streets-sage-air", new Vector2(-774.3f, -2774.0f), new Vector2(-839.1f, -2816.4f), 38f),
                    ("world-streets-westport", new Vector2(-3805.5f, 1318.2f), new Vector2(-3828.0f, 1369.6f), 2.6f),
                    ("world-streets-westport-air", new Vector2(-3771.3f, 1320.3f), new Vector2(-3829.6f, 1371.1f), 38f),
                    ("world-streets-winter", new Vector2(2488.7f, -2459.6f), new Vector2(2451.4f, -2501.4f), 2.6f),
                    ("world-streets-winter-air", new Vector2(2472.6f, -2429.3f), new Vector2(2450.7f, -2503.5f), 38f),
                    ("world-garden-blackberry", new Vector2(-2805.5f, 3867.0f), new Vector2(-2817.0f, 3878.0f), 2.6f),
                    ("world-garden-blackberry-beds", new Vector2(-2810.6f, 3875.5f), new Vector2(-2820.0f, 3879.5f), 1.7f),
                    ("world-dock-gull", new Vector2(-1672.0f, 3174.2f), new Vector2(-1709.3f, 3157.3f), 2.4f),
                    ("world-dock-gull-head", new Vector2(-1702.9f, 3162.2f), new Vector2(-1721.3f, 3148.3f), 4.2f),
                    ("world-lake-arrival", new Vector2(48.0f, 2756.0f), new Vector2(-150.0f, 2750.0f), 1.7f),
                    ("world-smalltown-pine", new Vector2(163.2f, 1114.7f), new Vector2(131.5f, 1084.3f), 1.7f),
                    ("world-smalltown-copper", new Vector2(1684.2f, 1071.7f), new Vector2(1711.2f, 1058.5f), 1.7f),
                    ("world-smalltown-maple", new Vector2(1735.4f, -1273.2f), new Vector2(1754.3f, -1249.8f), 1.7f),
                    ("world-smalltown-dry", new Vector2(-320.4f, -1210.6f), new Vector2(-340.2f, -1188.0f), 1.7f),
                    ("world-smalltown-bluebell", new Vector2(-574.2f, 1686.1f), new Vector2(-563.1f, 1714.0f), 1.7f),
                    ("world-city-corner", new Vector2(3328.0f, 3235.5f), new Vector2(3347.0f, 3245.0f), 1.7f),
                    ("world-town-top", new Vector2(441f, 31f), new Vector2(440f, 30f), 140f),
                    ("world-farm-heather", new Vector2(430f, 430f), new Vector2(400f, 520f), 2.2f),
                    ("world-farm-maxenne", new Vector2(-1683f, 562f), new Vector2(-1688f, 505f), 2.6f),   // B1919
                    ("world-farm-alexis", new Vector2(168f, 3393f), new Vector2(212f, 3435f), 2.6f),
                    ("world-show-grounds", new Vector2(560f, 30f), new Vector2(700f, 12f), 42f),
                    ("world-show-avenue", new Vector2(584f, 34f), new Vector2(700f, 37f), 1.9f),
                    ("world-jump-ring", new Vector2(596f, -70f), new Vector2(632f, -45f), 1.9f),
                    // the Cross Country Course (B1690): as you arrive, over the start, the table, a ditch, the water, the last fence, from above
                    ("world-crosscountry-arrive", new Vector2(1507f, -446f), new Vector2(1566f, -458f), 2.2f),
                    ("world-crosscountry-start", new Vector2(1526f, -462f), new Vector2(1566f, -462f), 2.3f),
                    ("world-crosscountry-table", new Vector2(1676f, -455f), new Vector2(1692f, -466f), 2.1f),
                    ("world-crosscountry-ditch", new Vector2(1764f, -549f), new Vector2(1757f, -561f), 2.4f),
                    ("world-crosscountry-coop", new Vector2(1747f, -608f), new Vector2(1730f, -628f), 2.2f),
                    ("world-crosscountry-water", new Vector2(1601f, -590f), new Vector2(1589f, -570f), 2.6f),
                    ("world-crosscountry-cabin", new Vector2(1545f, -513f), new Vector2(1526f, -505f), 2.1f),
                    ("world-crosscountry-finish", new Vector2(1468f, -426f), new Vector2(1500f, -434f), 2.4f),
                    ("world-crosscountry-air", new Vector2(1440f, -340f), new Vector2(1590f, -545f), 95f),
                    ("world-jump-ring-gate", new Vector2(609f, -45.5f), new Vector2(636f, -50f), 2.6f),     // the course as the rider meets it (B1578)
                    ("world-jump-ring-start", new Vector2(642.5f, -74f), new Vector2(641f, -52f), 2.4f),
                    ("world-jump-ring-air", new Vector2(590f, -78f), new Vector2(630f, -48f), 26f),
                    // three of the courses a round can bring (B1581)
                    ("world-jump-ring-course-1", new Vector2(590f, -78f), new Vector2(630f, -48f), 26f),
                    ("world-jump-ring-course-7", new Vector2(590f, -78f), new Vector2(630f, -48f), 26f),
                    ("world-jump-ring-course-12", new Vector2(590f, -78f), new Vector2(630f, -48f), 26f),
                    ("world-racetrack", new Vector2(735f, 45f), new Vector2(735f, -50f), 12f),
                    ("world-dark-forest", new Vector2(1180f, 980f), new Vector2(1750f, 1500f), 1.7f),
                    ("world-shop-door", new Vector2(460.5f, 30.5f), new Vector2(465f, 42.5f), 1.7f),
                    ("world-shop-front", new Vector2(446f, 24f), new Vector2(465f, 42.5f), 1.7f),
                    ("world-shop-inside", new Vector2(465f, 38.6f), new Vector2(465f, 46.5f), 1.75f),
                    ("world-campfire", new Vector2(3270.0f, 1444.4f), new Vector2(3268f, 1442f), 1.3f),     // round stones and flames (B1101)
                    ("world-canal-street", new Vector2(3117f, 3262f), new Vector2(3060f, 3276f), 7.5f),     // the city canal (B1061)
                    ("world-canal-bridge", new Vector2(3040f, 3256f), new Vector2(3043.5f, 3290f), 1.7f),       // along the street over the canal: the road runs level onto the bridge (B2243)
                    ("world-canal-quay", new Vector2(2990f, 3292f), new Vector2(3060f, 3276f), 1.7f),
                    ("world-canal-steps", new Vector2(3056f, 3298f), new Vector2(3063f, 3288f), 1.7f),       // the railed steps (B1530)
                    ("world-canal-tree", new Vector2(3006f, 3264.5f), new Vector2(2984f, 3274f), 1.6f),        // where the tree stood in the water
                    ("world-canal-air", new Vector2(3080f, 3190f), new Vector2(3080f, 3276f), 45f),
                    ("world-mer-city", new Vector2(-2222f, 2496f), new Vector2(-2300f, 2500f), 2.2f),
                    ("world-mer-plaza", new Vector2(-2262f, 2478f), new Vector2(-2300f, 2500f), 5f),
                    ("world-mer-garden-fish", new Vector2(-2339f, 2544f), new Vector2(-2356.6f, 2556.6f), 2.4f),            // reef fish over the Coral Garden (B1569)
                    ("world-mer-rocks", new Vector2(-2333f, 2468f), new Vector2(-2340f, 2461.5f), 1.6f),        // scanned boulders (B686)
                    ("world-mer-rocks-flat", new Vector2(-2313f, 2532f), new Vector2(-2320.3f, 2538.5f), 1.6f),
                    ("world-mer-room-pearl", new Vector2(-2300.0f, 2527.2f), new Vector2(-2300.0f, 2533.0f), 1.7f),
                    ("world-mer-room-library", new Vector2(-2323.6f, 2513.6f), new Vector2(-2328.6f, 2516.5f), 1.7f),
                    ("world-mer-room-home", new Vector2(-2276.4f, 2513.6f), new Vector2(-2271.4f, 2516.5f), 1.7f),
                    ("world-mer-room-shrine", new Vector2(-2300.0f, 2472.8f), new Vector2(-2300.0f, 2467.0f), 1.7f),
                    ("world-mer-spire-inside", new Vector2(-2300.0f, 2550.4f), new Vector2(-2300.0f, 2554.0f), 1.6f),
                    ("world-mer-spire-upstairs", new Vector2(-2300.0f, 2550.9f), new Vector2(-2300.0f, 2553.6f), 5.7f),
                    ("world-mer-dome-door", new Vector2(-2316.5f, 2490.5f), new Vector2(-2326.0f, 2485.0f), 1.8f),
                    ("world-mer-theater-seats", new Vector2(-2234.6f, 2565.4f), new Vector2(-2243.4f, 2556.6f), 4.2f),   // from the audience: the one below sees only the shell's back
                    ("world-mer-theater", new Vector2(-2257.6f, 2542.4f), new Vector2(-2243.4f, 2556.6f), 4f),
                    ("world-mer-stables", new Vector2(-2345.3f, 2454.7f), new Vector2(-2356.6f, 2443.4f), 2.5f),
                    ("world-mer-wreck", new Vector2(-2248.4f, 2448.4f), new Vector2(-2237.8f, 2437.8f), 3f),
                    ("world-mer-garden", new Vector2(-2343.8f, 2543.8f), new Vector2(-2356.6f, 2556.6f), 3f),
                    ("world-sea-above-city", new Vector2(-2180f, 2380f), new Vector2(-2300f, 2500f), 60f),
                    ("world-mine", new Vector2(2734.0f, 2603.0f), new Vector2(2731.0f, 2665.0f), 2.2f),
                    ("world-cave", new Vector2(-997f, 1922f), new Vector2(-1039f, 1930f), 2f),
                    ("world-city", new Vector2(3020.0f, 2930.0f), new Vector2(3450.0f, 3350.0f), 30f),
                    ("world-city-street", new Vector2(3413.0f, 3160.0f), new Vector2(3413.0f, 3350.0f), 2f),
                    ("world-city-lantern", new Vector2(3003.0f, 3391.0f), new Vector2(3006.0f, 3350.0f), 5.0f),   // B1512
                    ("world-city-lantern-pond", new Vector2(3014.0f, 3352.5f), new Vector2(3026.0f, 3349.0f), 2.2f),
                    ("world-city-station", new Vector2(3894.0f, 3198.0f), new Vector2(3894.0f, 3128.0f), 3.0f),
                    ("world-city-cathedral", new Vector2(3291.0f, 3536.0f), new Vector2(3302.0f, 3572.0f), 1.7f),
                    ("world-city-stadium", new Vector2(3984.0f, 3440.0f), new Vector2(4079.0f, 3535.0f), 90.0f),
                    ("world-city-museum", new Vector2(3820.0f, 3510.0f), new Vector2(3820.0f, 3572.0f), 2.0f),
                    ("world-city-horse-market", new Vector2(3052.0f, 2918.0f), new Vector2(3068.0f, 2964.0f), 2.2f),
                    // the City Horse Market grounds on four blocks by the road in (B1080): from the air, the gate, the yard
                    ("world-city-horse-market-air", new Vector2(2985.0f, 2835.0f), new Vector2(3117.0f, 2943.0f), 75.0f),
                    ("world-city-horse-market-gate", new Vector2(3012.0f, 2938.0f), new Vector2(3117.0f, 2943.0f), 1.8f),
                    ("world-city-horse-market-yard", new Vector2(3160.0f, 2890.0f), new Vector2(3090.0f, 2975.0f), 6.0f),
                    ("world-city-horse-market-hall", new Vector2(3084.0f, 2981.0f), new Vector2(3117.0f, 2981.0f), 1.8f),
                    ("world-city-horse-market-ring", new Vector2(3109.0f, 2995.5f), new Vector2(3109.0f, 2981.0f), 4.2f),   // from the top of the side stand, down onto the sale ring
                    ("world-city-horse-market-drive", new Vector2(3073.0f, 2942.5f), new Vector2(3117.0f, 2949.0f), 1.8f),   // down the drive between the hall and the barns: traders' canopies, hitching rails
                    ("world-city-horse-market-farrier", new Vector2(3131.0f, 2935.0f), new Vector2(3153.0f, 2949.0f), 2.0f),   // the farrier and vet shed, the round pen behind it
                    ("world-city-horse-market-hay", new Vector2(3069.0f, 2913.0f), new Vector2(3095.0f, 2889.0f), 2.0f),   // past the sale barn to the hay barn
                    ("world-city-horse-market-wash", new Vector2(3135.0f, 2907.0f), new Vector2(3119.0f, 2889.0f), 2.0f),   // past the stable barn to the wash racks
                    ("world-city-horse-market-bunkhouse", new Vector2(3066.0f, 2936.0f), new Vector2(3066.0f, 2926.0f), 1.8f),   // B1445: the bunkhouse front and its name board under the porch roof
                    ("world-city-horse-market-bunkhouse-porch", new Vector2(3066.0f, 2930.2f), new Vector2(3066.0f, 2925.6f), 2.0f),   // from the porch by the door, as the user stood
                    ("world-city-horse-market-street", new Vector2(3055.0f, 3018.0f), new Vector2(3097.0f, 3003.0f), 1.8f),   // along the street side: the fence on its footing between brick piers
                    ("world-city-horse-market-barn", new Vector2(3083.5f, 2929.0f), new Vector2(3117.0f, 2929.0f), 1.7f),
                    ("world-city-horse-market-paddocks", new Vector2(3133.0f, 2982.0f), new Vector2(3177.0f, 2975.0f), 2.0f),
                    ("world-city-horse-market-tank", new Vector2(3143.0f, 2997.5f), new Vector2(3137.0f, 3003.0f), 1.7f),   // a paddock's galvanized stock tank, close up
                    ("world-city-horse-market-trailer", new Vector2(3055.0f, 2989.0f), new Vector2(3061.0f, 2995.0f), 1.8f),   // a parked horse trailer by the gate
                    ("world-city-horse-market-truck", new Vector2(3062.5f, 2987.5f), new Vector2(3066.5f, 2984.0f), 1.8f),   // B1385: a parked ranch pickup
                    ("world-city-horse-market-arena", new Vector2(3131.0f, 2938.0f), new Vector2(3157.0f, 2913.0f), 2.2f),
                    ("world-city-skyline", new Vector2(2750.0f, 2650.0f), new Vector2(3450.0f, 3350.0f), 25.0f),
                    ("world-city-theater", new Vector2(3590.0f, 3338.0f), new Vector2(3598.0f, 3276.0f), 2.0f),
                    ("world-city-equestrian", new Vector2(2985.0f, 3519.0f), new Vector2(2895.0f, 3609.0f), 12.0f),
                    ("world-city-equestrian-stable", new Vector2(2877.0f, 3587.0f), new Vector2(2859.0f, 3609.0f), 2.0f),   // B1549: the Dutch doors
                    ("world-city-equestrian-door", new Vector2(2897.0f, 3603.0f), new Vector2(2894.0f, 3623.0f), 2.0f),   // and the porch over the arena door
                    ("world-city-garden", new Vector2(3894.0f, 3757.0f), new Vector2(3894.0f, 3790.0f), 3.2f),   // B1555: the Botanic Garden
                    ("world-city-garden-palms", new Vector2(3894.0f, 3784.8f), new Vector2(3894.0f, 3800.0f), 2.8f),
                    ("world-city-monument", new Vector2(3827.0f, 3376.0f), new Vector2(3820.0f, 3350.0f), 1.8f),
                    ("world-city-aquarium", new Vector2(3951.0f, 3675.0f), new Vector2(3966.0f, 3700.0f), 2.2f),   // B1557: the seal pool and the wave front
                    ("world-city-concert-hall", new Vector2(3716.0f, 3387.0f), new Vector2(3744.0f, 3414.0f), 2.2f),
                    ("world-city-concert-back", new Vector2(3772.0f, 3462.0f), new Vector2(3753.0f, 3438.0f), 4.0f),   // B1616: the stage door
                    ("world-city-obstower", new Vector2(3384.0f, 3382.0f), new Vector2(3376.0f, 3408.0f), 2.5f),
                    ("world-city-dept-store", new Vector2(3620.0f, 3170.0f), new Vector2(3599.0f, 3146.0f), 2.2f),   // B1600: awnings and shop windows
                    ("world-city-station-front", new Vector2(3922.0f, 3164.0f), new Vector2(3900.0f, 3138.0f), 3.0f),   // B1604: four big buildings from the street
                    ("world-city-station-train", new Vector2(3920.0f, 3101.6f), new Vector2(3902.0f, 3112.0f), 3.0f),   // B1618: the train at platform one
                    ("world-city-tvtower", new Vector2(2794.0f, 3758.0f), new Vector2(2784.0f, 3784.0f), 3.0f),   // B1621
                    ("world-city-hospital-back", new Vector2(3722.0f, 2938.0f), new Vector2(3746.0f, 2964.0f), 4.0f),
                    ("world-city-horse-plaza", new Vector2(3140.0f, 3088.0f), new Vector2(3154.0f, 3054.0f), 3.0f),   // B1622
                    ("world-city-wheel-foot", new Vector2(3806.0f, 3764.0f), new Vector2(3820.0f, 3794.0f), 3.5f),   // B1622
                    ("world-city-cinema-back", new Vector2(3544.0f, 2932.0f), new Vector2(3524.0f, 2964.0f), 6.0f),   // B1622
                    ("world-city-aquarium-back", new Vector2(3944.0f, 3766.0f), new Vector2(3968.0f, 3734.0f), 5.0f),   // B1622
                    ("world-city-carousel-plaza", new Vector2(3614.0f, 3767.0f), new Vector2(3599.0f, 3794.0f), 4.0f),   // B1625
                    ("world-city-bandshell-back", new Vector2(3695.0f, 3690.0f), new Vector2(3709.0f, 3673.0f), 3.5f),   // B1625
                    ("world-city-science-back", new Vector2(4165.0f, 3763.0f), new Vector2(4190.0f, 3738.0f), 5.0f),   // B1625
                    ("world-city-station-platform", new Vector2(3884.0f, 3114.6f), new Vector2(3908.0f, 3109.5f), 2.8f),
                    ("world-city-mall-front", new Vector2(4010.0f, 3888.0f), new Vector2(4034.0f, 3922.0f), 3.0f),
                    ("world-city-convention", new Vector2(4146.0f, 3324.0f), new Vector2(4116.0f, 3298.0f), 3.0f),
                    ("world-city-observatory", new Vector2(2766.0f, 4050.0f), new Vector2(2784.0f, 4084.0f), 6.0f),   // B1609
                    ("world-city-postoffice", new Vector2(3318.0f, 3086.0f), new Vector2(3302.0f, 3060.0f), 4.0f),
                    ("world-city-theater-back", new Vector2(3574.0f, 3230.0f), new Vector2(3598.0f, 3262.0f), 4.0f),   // B1610
                    ("world-city-mall-back", new Vector2(4070.0f, 3996.0f), new Vector2(4042.0f, 3966.0f), 4.0f),
                    ("world-city-watertower", new Vector2(4092.0f, 3976.0f), new Vector2(4116.0f, 4016.0f), 9.0f),   // B1615
                    ("world-city-bank-front", new Vector2(3546.0f, 3318.0f), new Vector2(3524.0f, 3288.0f), 5.0f),   // B1608
                    ("world-city-tavern-front", new Vector2(3115.0f, 3123.0f), new Vector2(3132.0f, 3113.0f), 4.0f),
                    ("world-city-cityhall-front", new Vector2(3424.0f, 3464.0f), new Vector2(3450.0f, 3500.0f), 8.0f),   // B1607
                    ("world-city-parkcafe-front", new Vector2(3723.0f, 3589.0f), new Vector2(3709.0f, 3566.0f), 2.4f),
                    ("world-city-opera", new Vector2(3702.0f, 3328.0f), new Vector2(3672.0f, 3284.0f), 4.0f),   // B1606: the last three
                    ("world-city-stadium-gate", new Vector2(4051.0f, 3445.0f), new Vector2(4079.0f, 3495.0f), 7.0f),
                    ("world-city-market-gate", new Vector2(3246.0f, 3238.0f), new Vector2(3228.0f, 3212.0f), 5.0f),
                    ("world-city-cathedral-front", new Vector2(3270.0f, 3512.0f), new Vector2(3298.0f, 3560.0f), 6.0f),
                    ("world-city-courthouse", new Vector2(3498.0f, 3526.0f), new Vector2(3518.0f, 3566.0f), 3.0f),   // B1602: four civic buildings from the street
                    ("world-city-museum-front", new Vector2(3794.0f, 3522.0f), new Vector2(3814.0f, 3564.0f), 3.0f),
                    ("world-city-library", new Vector2(3574.0f, 3604.0f), new Vector2(3594.0f, 3638.0f), 3.0f),
                    ("world-city-police", new Vector2(3208.0f, 3388.0f), new Vector2(3224.0f, 3416.0f), 3.0f),
                    ("world-city-cinema", new Vector2(3544.0f, 3022.0f), new Vector2(3524.0f, 2994.0f), 3.0f),   // B1601: the marquee and ticket booth
                    ("world-city-arena-stables", new Vector2(3101.0f, 3791.0f), new Vector2(3115.0f, 3809.0f), 3.0f),   // B1601: braced doors and cupolas
                    ("world-city-sports-center", new Vector2(4207.0f, 3141.0f), new Vector2(4223.0f, 3080.0f), 3.0f),
                    ("world-city-hospital", new Vector2(3760.0f, 3016.0f), new Vector2(3750.0f, 2986.0f), 4.0f),   // B1558: four landmarks from the street
                    ("world-city-science-center", new Vector2(4172.0f, 3684.0f), new Vector2(4187.0f, 3708.0f), 2.4f),
                    ("world-city-fire-station", new Vector2(3220.0f, 3464.0f), new Vector2(3228.0f, 3491.0f), 2.4f),
                    ("world-city-art-gallery", new Vector2(3878.0f, 3538.0f), new Vector2(3894.0f, 3562.0f), 2.4f),
                    ("world-city-tower-liberty", new Vector2(3372.0f, 3389.0f), new Vector2(3376.0f, 3368.0f), 2.4f),   // B1559: the street floors of five towers
                    ("world-city-tower-harbor", new Vector2(3606.0f, 3459.0f), new Vector2(3598.0f, 3482.0f), 2.4f),
                    ("world-city-tower-crown", new Vector2(3685.0f, 3386.0f), new Vector2(3670.0f, 3410.0f), 2.6f),
                    ("world-city-tower-downtown", new Vector2(3456.0f, 3404.0f), new Vector2(3465.0f, 3383.0f), 2.4f),
                    ("world-city-tower-riverside", new Vector2(2945.0f, 3386.0f), new Vector2(2932.0f, 3408.0f), 2.4f),
                    ("world-city-ice-rink", new Vector2(3311.0f, 3752.0f), new Vector2(3302.0f, 3776.0f), 3.0f),   // B1559: the rink, the bus terminal and the canal
                    ("world-city-ice-rink-in", new Vector2(3280.0f, 3786.0f), new Vector2(3304.0f, 3798.0f), 2.4f),
                    ("world-city-bus-terminal", new Vector2(3971.0f, 3127.0f), new Vector2(3968.0f, 3112.0f), 2.2f),
                    ("world-city-bus-terminal-street", new Vector2(3978.0f, 3171.0f), new Vector2(3966.0f, 3120.0f), 5.0f),
                    ("world-city-canal-bridge", new Vector2(3081.0f, 3300.0f), new Vector2(3080.0f, 3276.0f), 2.2f),
                    ("world-city-canal-bank", new Vector2(3101.0f, 3290.0f), new Vector2(3080.0f, 3274.0f), 2.6f),
                    ("world-city-liberty-tower", new Vector2(3413.0f, 3475.0f), new Vector2(3376.0f, 3350.0f), 28.0f),
                    ("world-city-zoo", new Vector2(2673.0f, 3795.0f), new Vector2(2673.0f, 3905.0f), 14.0f),
                    ("world-city-old-town", new Vector2(3117.0f, 3017.0f), new Vector2(3117.0f, 3200.0f), 2.0f),
                    ("world-city-wheel", new Vector2(3820.0f, 3725.0f), new Vector2(3820.0f, 3794.0f), 2.0f),
                    ("world-city-steps-library", new Vector2(3605.0f, 3619.1f), new Vector2(3598.0f, 3635.1f), 1.8f),   // front steps and doors (B1073)
                    ("world-city-steps-courthouse", new Vector2(3531.0f, 3542.9f), new Vector2(3524.0f, 3558.9f), 1.8f),
                    ("world-city-steps-museum", new Vector2(3827.0f, 3540.1f), new Vector2(3820.0f, 3556.1f), 1.8f),
                    ("world-city-steps-opera", new Vector2(3679.0f, 3313.5f), new Vector2(3672.0f, 3297.5f), 1.8f),
                    ("world-city-steps-post-office", new Vector2(3309.0f, 3079.2f), new Vector2(3302.0f, 3063.2f), 1.8f),
                    ("world-city-steps-aquarium", new Vector2(3975.0f, 3685.5f), new Vector2(3968.0f, 3701.5f), 1.8f),
                    ("world-city-steps-monument", new Vector2(3827.0f, 3370.0f), new Vector2(3820.0f, 3354.0f), 1.8f),
                    ("world-city-steps-botanic-garden", new Vector2(3922.0f, 3774.5f), new Vector2(3915.0f, 3790.5f), 1.8f),
                    ("world-lm-inside-post-office", new Vector2(3302.0f, 3063.0f), new Vector2(3302.0f, 3040.0f), 2.6f),
                    ("world-lm-inside-bank", new Vector2(3524.0f, 3287.5f), new Vector2(3524.0f, 3260.0f), 3.5f),
                    ("world-lm-inside-cinema-a", new Vector2(3530.0f, 2985.6f), new Vector2(3530.3f, 2961.0f), 2.5f),   // B1715: the two screens
                    ("world-lm-inside-cinema-b", new Vector2(3518.0f, 2985.6f), new Vector2(3517.7f, 2961.0f), 2.5f),
                    ("world-lm-inside-cinema", new Vector2(3521.0f, 2999.0f), new Vector2(3521.0f, 2970.0f), 1.7f),
                    ("world-lm-inside-station", new Vector2(3896.0f, 3135.5f), new Vector2(3896.0f, 3125.5f), 1.9f),
                    ("world-lm-inside-hospital-reception", new Vector2(3728.0f, 2986.0f), new Vector2(3728.0f, 2995.0f), 2.2f),   // B1425: the sign read mirrored
                    ("world-city-pool", new Vector2(3471.0f, 3774.0f), new Vector2(3444.0f, 3800.0f), 2.2f),   // B1517
                    ("world-lm-inside-stadium", new Vector2(4088.0f, 3523.0f), new Vector2(4078.0f, 3507.0f), 1.8f),   // B1521
                    ("world-lm-inside-market-hall", new Vector2(3242.0f, 3205.0f), new Vector2(3249.0f, 3210.0f), 1.9f),   // B1522
                    ("world-lm-inside-convention", new Vector2(4136.0f, 3289.0f), new Vector2(4133.0f, 3281.0f), 1.9f),   // B1523
                    ("world-lm-inside-convention-hall", new Vector2(4102.0f, 3285.5f), new Vector2(4122.0f, 3268.0f), 2.6f),   // B1626
                    ("world-lm-inside-bus-hall", new Vector2(3980.0f, 3113.0f), new Vector2(3962.0f, 3103.0f), 1.9f),       // B1693
                    ("world-lm-inside-bus-news", new Vector2(3966.0f, 3104.0f), new Vector2(3955.0f, 3114.0f), 1.9f),
                    ("world-lm-inside-bus-counter", new Vector2(3970.0f, 3111.0f), new Vector2(3958.0f, 3102.0f), 1.9f),   // B1629
                    ("world-lm-inside-apartments", new Vector2(2946.0f, 3415.0f), new Vector2(2941.5f, 3427.0f), 1.8f),   // B1630
                    ("world-lm-inside-fire-lockers", new Vector2(3232.4f, 3503.0f), new Vector2(3219.0f, 3510.0f), 1.8f),   // B1627
                    ("world-lm-inside-science", new Vector2(4170.0f, 3721.0f), new Vector2(4195.0f, 3730.0f), 2.0f),   // B1518
                    ("world-lm-inside-hospital-ward", new Vector2(3727.0f, 2979.4f), new Vector2(3738.0f, 2975.2f), 1.9f),   // B1487
                    ("world-lm-inside-cathedral", new Vector2(3302.0f, 3560.0f), new Vector2(3302.0f, 3570.0f), 1.9f),
                    ("world-lm-inside-mall", new Vector2(4042.0f, 3926.0f), new Vector2(4042.0f, 3936.0f), 1.9f),
                    ("world-lm-inside-museum", new Vector2(3820.0f, 3565.5f), new Vector2(3820.0f, 3575.5f), 3.7f),
                    ("world-lm-inside-museum-arch", new Vector2(3817.0f, 3570.0f), new Vector2(3808.0f, 3570.0f), 3.6f),   // B1452: into the gallery arch
                    ("world-lm-inside-museum-wall", new Vector2(3813.5f, 3580.5f), new Vector2(3812.2f, 3569.0f), 3.6f),   // the gallery wall, arch and fossil slab
                    ("world-lm-inside-museum-gallery", new Vector2(3832.0f, 3564.2f), new Vector2(3835.0f, 3582.0f), 3.7f),   // B1707: busts, jars, armor and the mummy case
                    ("world-lm-inside-department-store", new Vector2(3598.0f, 3146.5f), new Vector2(3598.0f, 3136.5f), 1.9f),
                    ("world-lm-inside-science-exhibits", new Vector2(4177.5f, 3727.5f), new Vector2(4190.0f, 3732.0f), 1.8f),   // B1645
                    ("world-lm-inside-science-dome", new Vector2(4187.0f, 3703.5f), new Vector2(4190.0f, 3714.0f), 1.8f),
                    ("world-lm-inside-concert", new Vector2(3742.6f, 3405.8f), new Vector2(3740.0f, 3408.2f), 2.3f),   // B1646
                    ("world-lm-inside-university-fire", new Vector2(3758.0f, 4017.0f), new Vector2(3746.0f, 4024.5f), 2.0f),   // B1649
                    ("world-lm-inside-university-dais", new Vector2(3792.0f, 4015.5f), new Vector2(3798.0f, 4029.0f), 2.2f),
                    ("world-lm-inside-hospital-lobby", new Vector2(3738.0f, 2993.0f), new Vector2(3729.0f, 2980.0f), 1.8f),   // B1650
                    ("world-lm-inside-hospital-exam", new Vector2(3729.5f, 2970.9f), new Vector2(3733.0f, 2966.0f), 1.8f),
                    ("world-lm-inside-store-clothes", new Vector2(3604.0f, 3145.0f), new Vector2(3613.0f, 3139.0f), 1.7f),   // B1643
                    ("world-lm-inside-store-shoes", new Vector2(3606.0f, 3125.0f), new Vector2(3618.0f, 3117.0f), 1.8f),
                    ("world-lm-inside-observatory", new Vector2(2787.5f, 4081.0f), new Vector2(2783.0f, 4092.0f), 3.0f),   // B1644
                    ("world-lm-inside-observatory-gallery", new Vector2(2791.0f, 4081.5f), new Vector2(2795.5f, 4092.0f), 2.8f),
                    ("world-lm-inside-observatory-planetarium", new Vector2(2776.0f, 4082.0f), new Vector2(2773.0f, 4090.0f), 2.8f),
                    ("world-lm-inside-aquarium", new Vector2(3968.0f, 3717.0f), new Vector2(3968.0f, 3732.0f), 2.6f),             // B1681: the shark tunnel
                    ("world-lm-inside-aquarium-hall", new Vector2(3977.0f, 3702.2f), new Vector2(3960.0f, 3713.0f), 2.6f),
                    ("world-lm-inside-aquarium-reef", new Vector2(3958.0f, 3717.2f), new Vector2(3951.0f, 3732.0f), 2.6f),
                    ("world-lm-inside-aquarium-touch", new Vector2(3978.0f, 3717.2f), new Vector2(3985.0f, 3732.0f), 2.6f),
                    ("world-lm-inside-aquarium-tank", new Vector2(3948.6f, 3726.2f), new Vector2(3945.4f, 3726.6f), 2.4f),
                    ("world-lm-inside-liberty-lobby", new Vector2(3374.0f, 3366.5f), new Vector2(3374.0f, 3356.5f), 1.9f),
                    ("world-lm-inside-sports-center", new Vector2(4244.0f, 3061.0f), new Vector2(4262.0f, 3061.0f), 6.2f),
                    ("world-lm-inside-city-hall", new Vector2(3450.0f, 3499.5f), new Vector2(3450.0f, 3509.5f), 3.0f),
                    ("world-city-garage-booth", new Vector2(3677.0f, 3159.0f), new Vector2(3684.0f, 3149.0f), 1.8f),
                    ("world-lm-inside-garage-lift", new Vector2(3656.0f, 3124.0f), new Vector2(3651.0f, 3114.0f), 1.7f),
                    ("world-lm-inside-hotel-tower", new Vector2(3673.0f, 3411.0f), new Vector2(3670.0f, 3430.0f), 1.8f),
                    ("world-lm-inside-hotel-desk", new Vector2(3669.0f, 3420.0f), new Vector2(3661.0f, 3426.0f), 1.7f),
                    ("world-lm-inside-market-stalls", new Vector2(3229.0f, 3203.0f), new Vector2(3234.0f, 3209.0f), 1.8f),
                    ("world-lm-inside-hotel-dining", new Vector2(3657.0f, 3412.0f), new Vector2(3653.0f, 3432.0f), 1.8f),
                    ("world-lm-inside-hotel-bar", new Vector2(3687.2f, 3414.0f), new Vector2(3692.5f, 3430.0f), 1.8f),
                    ("world-lm-inside-arena-cafe", new Vector2(3130.5f, 3810.5f), new Vector2(3121.0f, 3823.0f), 1.7f),
                    ("world-lm-inside-arena-stables", new Vector2(3110.0f, 3809.8f), new Vector2(3110.0f, 3819.8f), 1.9f),
                    ("world-lm-inside-park-cafe", new Vector2(3711.5f, 3566.3f), new Vector2(3711.5f, 3556.3f), 2.5f),
                    ("world-lm-inside-tavern-fire", new Vector2(3144.0f, 3116.5f), new Vector2(3135.0f, 3121.0f), 2.2f),      // B1740
                    ("world-lm-inside-tavern", new Vector2(3133.2f, 3116.0f), new Vector2(3143.2f, 3116.0f), 2.1f),
                    ("world-lm-inside-office-tower", new Vector2(3465.0f, 3374.5f), new Vector2(3465.0f, 3364.5f), 1.9f),
                    ("world-lm-inside-city-hall-council", new Vector2(3441.0f, 3501.0f), new Vector2(3435.0f, 3519.0f), 2.8f),
                    ("world-lm-inside-city-hall-mayor", new Vector2(3458.5f, 3512.0f), new Vector2(3465.0f, 3520.0f), 2.8f),
                    ("world-lm-inside-mall-saddlery", new Vector2(4032.8f, 3944.2f), new Vector2(4022.0f, 3947.4f), 1.75f),   // B1566
                    ("world-lm-inside-mall-books", new Vector2(4032.5f, 3951.0f), new Vector2(4022.0f, 3951.0f), 1.75f),   // B1655
                    ("world-lm-inside-station-mural", new Vector2(3897.0f, 3119.7f), new Vector2(3891.0f, 3137.0f), 2.0f),     // B1696
                    ("world-lm-inside-station-flowers", new Vector2(3906.0f, 3130.5f), new Vector2(3916.0f, 3126.0f), 1.9f),
                    ("world-lm-inside-station-news", new Vector2(3881.0f, 3130.0f), new Vector2(3877.0f, 3137.0f), 1.9f),
                    ("world-lm-inside-station-posters", new Vector2(3907.0f, 3131.5f), new Vector2(3916.0f, 3132.5f), 2.0f),   // B1657
                    ("world-lm-inside-mall-toys", new Vector2(4032.8f, 3937.8f), new Vector2(4022.0f, 3941.0f), 1.75f),   // B1566
                    ("world-lm-inside-mall-sports", new Vector2(4051.2f, 3950.8f), new Vector2(4062.0f, 3953.8f), 1.75f),   // B1566
                    ("world-lm-inside-mall-phones", new Vector2(4051.2f, 3944.2f), new Vector2(4062.0f, 3947.4f), 1.75f),   // B1566
                    ("world-lm-inside-mall-signs", new Vector2(4042.0f, 3954.0f), new Vector2(4033.0f, 3936.0f), 2.2f),   // B1566
                    ("world-lm-inside-mall-food", new Vector2(4042.0f, 3957.5f), new Vector2(4038.0f, 3967.0f), 1.8f),   // B1566
                    ("world-lm-inside-mall-escalator", new Vector2(4040.6f, 3924.6f), new Vector2(4036.5f, 3933.0f), 1.8f),
                    ("world-lm-inside-mall-upper", new Vector2(4031.5f, 3942.0f), new Vector2(4031.5f, 3929.0f), 6.9f),
                    ("world-lm-inside-gallery", new Vector2(3880.0f, 3564.5f), new Vector2(3894.0f, 3576.0f), 1.7f),          // shop interiors thread passes
                    ("world-lm-inside-bus-terminal", new Vector2(3967.0f, 3134.5f), new Vector2(3970.5f, 3127.2f), 1.9f),
                    ("world-lm-inside-tv-studio", new Vector2(2784.6f, 3798.6f), new Vector2(2784.0f, 3803.0f), 2.7f),        // B1738
                    ("world-lm-inside-tv-history", new Vector2(2782.0f, 3789.0f), new Vector2(2776.6f, 3786.6f), 2.7f),
                    ("world-lm-inside-sports-lobby", new Vector2(4249.0f, 3087.6f), new Vector2(4249.0f, 3082.0f), 2.2f),      // B1739
                    ("world-lm-inside-sports-snacks", new Vector2(4248.0f, 3087.0f), new Vector2(4237.0f, 3084.5f), 2.2f),
                    ("world-lm-inside-sports-lockers", new Vector2(4253.0f, 3038.0f), new Vector2(4263.0f, 3034.0f), 2.1f),
                    ("world-lm-inside-tv-tower", new Vector2(2785.5f, 3784.7f), new Vector2(2784.0f, 3796.0f), 2.7f),
                    ("world-lm-inside-ice-rink-hut", new Vector2(3300.5f, 3780.0f), new Vector2(3307.5f, 3775.2f), 1.9f),
                    ("world-lm-inside-opera-foyer", new Vector2(3672.0f, 3294.5f), new Vector2(3672.0f, 3286.5f), 4.7f),
                    ("world-lm-inside-library", new Vector2(3598.0f, 3638.0f), new Vector2(3598.0f, 3648.0f), 2.9f),
                    ("world-lm-inside-courtroom", new Vector2(3536.6f, 3565.4f), new Vector2(3538.0f, 3586.0f), 3.8f),   // B1488
                    ("world-lm-inside-court-clerk", new Vector2(3515.0f, 3565.5f), new Vector2(3508.0f, 3580.0f), 3.8f),   // B1490
                    ("world-lm-inside-police-desk", new Vector2(3241.0f, 3418.0f), new Vector2(3226.0f, 3421.5f), 1.8f),   // B1710
                    ("world-lm-inside-police-cell", new Vector2(3236.0f, 3427.8f), new Vector2(3242.0f, 3437.0f), 1.7f),
                    ("world-lm-inside-police-squad", new Vector2(3222.0f, 3427.8f), new Vector2(3213.0f, 3436.0f), 1.8f),
                    ("world-lm-inside-university", new Vector2(3761.0f, 4016.0f), new Vector2(3797.0f, 4029.0f), 2.0f),   // B1491
                    // Landmark outsides, from the sidewalk at eye height; the camera looks 9 m up at the far point (below)
                    ("world-lm-out-city-hall", new Vector2(3432.0f, 3453.0f), new Vector2(3450.0f, 3503.0f), 1.7f),      // B2464
                    ("world-lm-out-courthouse", new Vector2(3504.0f, 3526.5f), new Vector2(3525.0f, 3570.0f), 1.7f),     // B2464
                    ("world-lm-out-post-office-back", new Vector2(3286.0f, 3024.5f), new Vector2(3309.0f, 3055.0f), 1.7f),   // B2469
                    ("world-lm-out-garage", new Vector2(3652.0f, 3172.0f), new Vector2(3676.0f, 3132.0f), 1.7f),         // B2469
                    ("world-lm-out-horse-market", new Vector2(3058.0f, 2940.0f), new Vector2(3095.0f, 2916.0f), 1.7f),   // B2480
                    ("world-lm-quad-university", new Vector2(3790.0f, 3943.0f), new Vector2(3777.0f, 4009.0f), 1.9f),   // B1535
                    ("world-lm-inside-garage", new Vector2(3669.0f, 3144.0f), new Vector2(3686.0f, 3134.0f), 2.0f),   // B1533
                    ("world-city-zoo-gate", new Vector2(2673.0f, 3829.0f), new Vector2(2673.0f, 3905.0f), 16.0f),   // B1545: over the gate
                    ("world-city-zoo-zebras", new Vector2(2645.0f, 3911.2f), new Vector2(2641.0f, 3930.0f), 2.0f),
                    ("world-city-zoo-bison", new Vector2(2702.0f, 3911.2f), new Vector2(2707.0f, 3926.0f), 2.0f),
                    ("world-city-zoo-penguins", new Vector2(2645.0f, 3887.5f), new Vector2(2638.0f, 3869.0f), 2.0f),
                    ("world-city-zoo-flamingos", new Vector2(2682.5f, 3889.5f), new Vector2(2690.0f, 3880.0f), 2.0f),
                    ("world-city-zoo-macaws", new Vector2(2709.5f, 3859.5f), new Vector2(2706.0f, 3871.0f), 2.6f),   // inside the aviary
                    ("world-city-carousel", new Vector2(3601.0f, 3779.0f), new Vector2(3596.0f, 3794.0f), 1.9f),   // B1538
                    ("world-lm-inside-courthouse", new Vector2(3524.0f, 3565.5f), new Vector2(3524.0f, 3576.0f), 3.7f),
                    ("world-lm-inside-cathedral-west", new Vector2(3302.0f, 3591.0f), new Vector2(3302.0f, 3560.0f), 1.9f),   // the rose window and west piers (B1267)
                    ("world-water-copper-pond", new Vector2(1979.0f, 430.5f), new Vector2(1964.0f, 380.0f), 2.0f),   // from the bank (B1984): 26 m back it was mostly lawn
                    ("world-water-ranger-pond", new Vector2(-499.0f, 3386.0f), new Vector2(-506.0f, 3350.0f), 2.0f),   // from the bank, as Copper Pond
                    ("world-water-hollis-pond", new Vector2(2331.5f, 1988.2f), new Vector2(2350.0f, 2012.8f), 3.4f),
                    ("world-water-timber-pond", new Vector2(3255.2f, 1125.3f), new Vector2(3279.0f, 1157.0f), 3.4f),
                    ("world-water-eastfield-pond", new Vector2(3519.5f, -465.0f), new Vector2(3536.0f, -443.0f), 3.4f),
                    ("world-water-tanner-pond", new Vector2(1083.0f, -1283.0f), new Vector2(1100.0f, -1276.0f), 2.0f),   // from the bank: 58 m back, the water was a thin strip
                    ("world-water-whitfield-pond", new Vector2(-444.5f, -824.0f), new Vector2(-409.0f, -819.0f), 2.0f),   // from the bank (B1984): the pond was not in the picture
                    ("world-water-juniper-pond", new Vector2(-471.0f, -2625.0f), new Vector2(-494.0f, -2655.0f), 2.0f),   // from the bank (B1984): the water was a line across the desert
                    ("world-water-mesa-tank", new Vector2(1122.0f, -2902.0f), new Vector2(1120.5f, -2870.0f), 2.4f),
                    ("world-water-coyote-spring", new Vector2(-1490.5f, -2458.4f), new Vector2(-1479.0f, -2443.0f), 3.4f),
                    ("world-water-castle-pond", new Vector2(509.9f, 3162.5f), new Vector2(529.0f, 3188.0f), 3.4f),
                    ("world-water-black-pond", new Vector2(1295.5f, 1451.7f), new Vector2(1316.0f, 1479.0f), 3.4f),
                    ("world-water-snowmelt-pond", new Vector2(2556.0f, -3411.0f), new Vector2(2572.0f, -3386.0f), 2.2f),
                    ("world-water-fern-river", new Vector2(-897.7f, 2892.3f), new Vector2(-944.0f, 2903.0f), 2.0f),
                    ("world-water-calloway-brook", new Vector2(2216.8f, 1369.8f), new Vector2(2203.0f, 1324.3f), 2.0f),
                    ("world-water-orchard-brook", new Vector2(2895.8f, -1024.7f), new Vector2(2870.0f, -1064.6f), 2.0f),
                    ("world-water-fox-run", new Vector2(553.5f, -1606.5f), new Vector2(563.5f, -1584.0f), 2.0f),   // beside the brook: the old spot saw almost none of it
                    ("world-water-dry-creek-ford", new Vector2(-1231.5f, -1711.0f), new Vector2(-1244.3f, -1728.3f), 2.2f),
                    ("world-water-pine-brook", new Vector2(-393.5f, 606.0f), new Vector2(-386.5f, 572.0f), 2.0f),   // from its bank: 35 m off, the picture was nearly all lawn
                    ("world-new-lighthouse", new Vector2(-3243.0f, 3262.0f), new Vector2(-3320.0f, 3300.0f), 2.0f),   // from the beach below it: a tree hid the tower from the old spot (B1984)
                    ("world-new-gull-harbor", new Vector2(-1572.0f, 3258.0f), new Vector2(-1670.0f, 3190.0f), 6.0f),
                    ("world-new-marsh", new Vector2(-1496.0f, 2940.0f), new Vector2(-1532.0f, 2908.0f), 2.0f),
                    ("world-new-marsh-shore", new Vector2(-1481.5f, 3070.2f), new Vector2(-1487.4f, 3030.7f), 2.0f),   // glasswort and sea lavender, then the reeds and the water (B1984)
                    ("world-new-ruins", new Vector2(738.0f, 3340.0f), new Vector2(705.0f, 3390.0f), 2.5f),
                    ("world-new-ruins-court", new Vector2(705.0f, 3380.0f), new Vector2(709.0f, 3413.0f), 1.7f),    // the gateway from the court (B1551)
                    ("world-new-ruins-tower", new Vector2(700.0f, 3389.0f), new Vector2(722.0f, 3408.0f), 1.7f),
                    ("world-new-ruins-gate", new Vector2(700.0f, 3438.0f), new Vector2(712.0f, 3408.0f), 1.7f),
                    ("world-new-lake", new Vector2(14.0f, 2750.0f), new Vector2(-150.0f, 2750.0f), 2.2f),
                    ("world-new-fernhill", new Vector2(615.0f, 2805.0f), new Vector2(690.0f, 2760.0f), 3.0f),
                    ("world-new-quarry", new Vector2(1692.0f, 3668.0f), new Vector2(1722.0f, 3790.0f), 2.2f),   // at the yard: from the lane a rise hid all but the top of the face (B1984)
                    ("world-new-ranger", new Vector2(-190.0f, 3550.0f), new Vector2(-245.0f, 3612.0f), 2.5f),
                    ("world-new-arch", new Vector2(-190.0f, -2880.0f), new Vector2(-140.0f, -2892.0f), 2.5f),
                    ("world-new-hoodoos", new Vector2(-440.0f, -3070.0f), new Vector2(-520.0f, -3120.0f), 3.0f),
                    ("world-new-canyon-camp", new Vector2(514.5f, -3556.0f), new Vector2(507.0f, -3543.0f), 1.7f),   // from the road beside the camp, looking across the fire to the three tents on their terrace (B1984: the old spot had the fire's flame in front of the middle tent). Build 3737 looked down on the camp from a rim 25 m above; an earlier spot looked into a rock wall
                    ("world-new-canyon-shade", new Vector2(342.2f, -3466.4f), new Vector2(283.0f, -3482.0f), 2.0f),   // a slope in shade: sky fill light check
                    ("world-new-overlook", new Vector2(870.0f, -3370.0f), new Vector2(650.0f, -3550.0f), 4.0f),
                    ("world-new-falls", new Vector2(1118.5f, -3951.5f), new Vector2(1138.0f, -3975.0f), 1.7f),   // from the bank, over the reeds (B1984, build 3756); from the pool's far shore, facing the fall, where a rider arrives: it looked down on the rock from a slope beside it (build 3738). Was:   // 30 m off with a clear line: from 65 m a rock hump hid most of it (B1984)
                    ("world-new-oasis", new Vector2(-3325.0f, -3433.4f), new Vector2(-3350.0f, -3450.0f), 1.8f),   // 30 m off, not 72: the palms were specks (build 3738)
                    ("world-new-well", new Vector2(-2255.3f, -2565.9f), new Vector2(-2262.0f, -2572.0f), 1.7f),   // 9 m off, not 30: the well was a speck (build 3738)
                    // the west between the sea and the desert (B1010-B1019)
                    ("world-west-westport", new Vector2(-3814.3f, 1338.0f), new Vector2(-3827.9f, 1374.7f), 1.9f),
                    ("world-west-harbor", new Vector2(-3897.0f, 1527.0f), new Vector2(-3893.0f, 1570.0f), 2.0f),
                    ("world-west-ranch", new Vector2(-3393.1f, -1360.7f), new Vector2(-3415.4f, -1445.1f), 7.0f),
                    ("world-west-ranch-yard", new Vector2(-3421.4f, -1408.0f), new Vector2(-3398.2f, -1436.6f), 1.8f),
                    ("world-west-marsh", new Vector2(-3566.0f, 1346.0f), new Vector2(-3420.0f, 1480.0f), 3.0f),
                    ("world-west-boardwalk", new Vector2(-3560.0f, 1357.0f), new Vector2(-3505.0f, 1395.0f), 2.1f),
                    ("world-west-mission", new Vector2(-2396.3f, -2198.2f), new Vector2(-2397.3f, -2171.7f), 1.8f),
                    ("world-west-line-camp", new Vector2(-3950.0f, -1845.0f), new Vector2(-4003.0f, -1882.0f), 2.2f),
                    ("world-west-line-camp-yard", new Vector2(-3972.0f, -1858.0f), new Vector2(-4004.0f, -1876.0f), 1.8f),
("world-west-line-camp-fire", new Vector2(-3982.5f, -1866.0f), new Vector2(-3991.0f, -1871.2f), 1.6f),
                    ("world-west-spring-pond", new Vector2(-3751.0f, -1646.0f), new Vector2(-3800.0f, -1638.0f), 1.7f),
                    ("world-west-spring", new Vector2(-3735.0f, -1702.0f), new Vector2(-3780.0f, -1640.0f), 2.0f),
                    ("world-west-windpump-base", new Vector2(-3750.0f, -1691.0f), new Vector2(-3740.0f, -1683.0f), 1.8f),
                    ("world-west-bluffs", new Vector2(-3684.0f, -2136.0f), new Vector2(-3646.0f, -2222.0f), 2.2f),
                    ("world-west-air", new Vector2(-2900.0f, -1900.0f), new Vector2(-3700.0f, -1000.0f), 260.0f),
                    // the old sea bed's landmarks (B1113-B1119)
                    ("world-seabed-air", new Vector2(-1700.0f, 0.0f), new Vector2(-2600.0f, 700.0f), 200.0f),
                    ("world-seabed-flats", new Vector2(-2954.0f, 488.0f), new Vector2(-2978.0f, 466.0f), 2.2f),   // nearer: the wind pump, troughs, well and tent filled a tenth of the picture
                    ("world-seabed-endurance", new Vector2(-3494.5f, 750.0f), new Vector2(-3489.0f, 733.0f), 1.9f),
                    ("world-seabed-willowmere", new Vector2(-1998.0f, 780.0f), new Vector2(-1974.0f, 804.0f), 1.9f),   // on the green, looking across it at two houses and the tea room 22 to 38 m off (build 3748: four small houses far down a lane)
                    ("world-seabed-willowmere-faye", new Vector2(-2010.0f, 792.0f), new Vector2(-2036.0f, 797.0f), 1.7f),
                    ("world-seabed-willowmere-lottie", new Vector2(-1990.0f, 793.0f), new Vector2(-1964.0f, 798.0f), 1.7f),
                    ("world-seabed-willowmere-mere", new Vector2(-2008.0f, 834.0f), new Vector2(-1998.0f, 856.0f), 1.6f),
                    ("world-seabed-sunflowers", new Vector2(-942.0f, -222.0f), new Vector2(-1000.0f, -205.0f), 2.4f),
                    ("world-seabed-rodeo", new Vector2(-990.0f, 264.0f), new Vector2(-1005.0f, 212.0f), 3.0f),   // at the arena rail: the barrels on the dirt, the stands and tents behind
                    ("world-seabed-rodeo-chutes", new Vector2(-1016.5f, 235.5f), new Vector2(-1028.0f, 229.5f), 1.8f),   // the chutes up close (B1984)
                    ("world-seabed-polo-stand", new Vector2(-2532.0f, -182.0f), new Vector2(-2566.0f, -200.0f), 1.8f),   // B1984: the stand, tents and benches
                    ("world-seabed-polo", new Vector2(-2496.0f, -64.0f), new Vector2(-2512.0f, -200.0f), 2.2f),   // 13 m behind the north goal, looking down the field through it (build 3748: the goal was a speck in a lawn)
                    ("world-seabed-polo-ponies", new Vector2(-2521.5f, -62.5f), new Vector2(-2529.0f, -71.0f), 1.7f),   // 9 m from the two ponies at the rail behind the north goal (build 3748: 45 m off, they were specks)
                    ("world-seabed-bridge", new Vector2(-1137.0f, 564.0f), new Vector2(-1149.0f, 578.0f), 2.0f),
                    // Orchard Brook at its map place, up and down stream (B1686)
                    ("world-brook-orchard", new Vector2(2809.0f, -1131.0f), new Vector2(2795.0f, -1158.0f), 2.2f),
                    ("world-seabed-picnic", new Vector2(-911.5f, 689.5f), new Vector2(-921.0f, 698.0f), 1.8f),
                    ("world-seabed-cattle", new Vector2(-4132.0f, -158.0f), new Vector2(-4108.0f, -164.0f), 1.8f),   // 12 m from the fire (build 3748: the camp was 30 m off across a meadow)
                    ("world-seabed-bison", new Vector2(-2592.0f, 4078.0f), new Vector2(-2610.0f, 4130.0f), 3.0f),   // 18 m on: it stood under a tree, with a leaf across the lens (build 3743)
                    ("world-seabed-bison-close", new Vector2(-2589.6f, 4147.9f), new Vector2(-2593.1f, 4150.2f), 1.3f),
                    ("world-seabed-bison-close-2", new Vector2(-2596.6f, 4152.6f), new Vector2(-2593.1f, 4150.2f), 1.3f),   // B1984: near enough to judge the coat, cape and horns
                    ("world-seabed-bison-herd", new Vector2(-2583.0f, 4140.0f), new Vector2(-2600.0f, 4152.0f), 1.6f),
                    ("world-seabed-sunflowers-close", new Vector2(-998.9f, -217.0f), new Vector2(-1006.0f, -213.5f), 1.9f),      // the flowers themselves, from the alley (B1984); they face east
                    ("world-seabed-blackberry", new Vector2(-2800.0f, 3854.0f), new Vector2(-2798.0f, 3876.0f), 1.9f),
                    ("world-seabed-hawk", new Vector2(-3873.0f, 3946.0f), new Vector2(-3852.0f, 3934.0f), 2.2f),   // nearer the tower and its camp
                    ("world-seabed-hawk-waymark", new Vector2(-3846.0f, 3929.0f), new Vector2(-3840.0f, 3922.0f), 1.8f),   // the stacked stones up close (B1984)
                    ("world-seabed-flats-well", new Vector2(-2990.0f, 446.0f), new Vector2(-2974.0f, 466.0f), 1.8f),   // Wild Horse Flats: the well, wind pump and camp from the other side (B1984)
                    ("world-new-igloos", new Vector2(2995.0f, -2659.0f), new Vector2(3002.0f, -2679.0f), 1.8f),   // 20 m off, not 40: the snow blocks could not be seen (build 3738)
                    ("world-new-ice-lake", new Vector2(3928.0f, -2692.0f), new Vector2(3990.0f, -2724.0f), 1.7f),   // from the shore at the ice: it stood in a hollow 3 m below the lake and saw only the bank (build 3738)
                    ("world-new-trapper", new Vector2(3850.0f, -2565.0f), new Vector2(3878.0f, -2590.0f), 2.2f),
                    ("world-new-sagebrush", new Vector2(-800.0f, -2750.0f), new Vector2(-800.0f, -2825.0f), 3.0f),
                    ("world-new-windmills", new Vector2(-1930.0f, -1443.0f), new Vector2(-1900.5f, -1419.0f), 2.2f),
                    ("world-new-cove", new Vector2(-2922.0f, 1428.0f), new Vector2(-2892.0f, 1450.0f), 1.9f),
                    ("world-new-southwest-air", new Vector2(-1500.0f, -2300.0f), new Vector2(-600.0f, -3200.0f), 160.0f),
                    ("world-new-north-air", new Vector2(500.0f, 2200.0f), new Vector2(700.0f, 3000.0f), 140.0f),
                    ("world-new-bridge", new Vector2(1983.0f, -1669.0f), new Vector2(2015.0f, -1720.0f), 2.5f),
                    ("world-new-river", new Vector2(757.0f, -2074.0f), new Vector2(717.0f, -2119.0f), 6.0f),
                    ("world-new-fairground", new Vector2(1294.0f, -409.0f), new Vector2(1256.0f, -386.0f), 2.2f),
                    ("world-new-orchard", new Vector2(2703.75f, -474.0f), new Vector2(2702.5f, -520.0f), 2.0f),
                    ("world-new-hills", new Vector2(3420.0f, -420.0f), new Vector2(3050.0f, -350.0f), 22.0f),
                    // far woods as the 3 GB iPad draws them: real trees to 350 m, World.WorldFarTrees past that, land to 900 m (B1984)
                    ("world-farwoods-ipad", new Vector2(440.0f, 200.0f), new Vector2(440.0f, 3000.0f), 30.0f),
                    ("world-farwoods-ipad-hill", new Vector2(3420.0f, -420.0f), new Vector2(3050.0f, -350.0f), 22.0f),
                    // the east ridge between Timber Pond and Hilltop Lookout (B1020-B1022)
                    ("world-ridge-air", new Vector2(3120.0f, -60.0f), new Vector2(3340.0f, 560.0f), 110.0f),
                    // from beside the tower at Hilltop Lookout, at its deck height, north to the farm and the vines (B1984)
                    ("world-ridge-lookout", new Vector2(3416.0f, -398.0f), new Vector2(3424.0f, 330.0f), 8.0f),
                    ("world-ridge-chapel", new Vector2(3302.0f, 724.0f), new Vector2(3346.0f, 750.0f), 2.0f),
                    ("world-ridge-churchyard", new Vector2(3338.6f, 760.3f), new Vector2(3356.0f, 763.0f), 1.7f),
                    ("world-ridge-chapel-inside", new Vector2(3342.6f, 742.5f), new Vector2(3356.0f, 742.0f), 1.9f),
                    ("world-ridge-winery", new Vector2(3386.0f, 312.0f), new Vector2(3424.0f, 332.0f), 2.2f),
                    ("world-ridge-winery-inside", new Vector2(3418.0f, 330.6f), new Vector2(3432.0f, 330.0f), 1.8f),
                    ("world-ridge-winery-press", new Vector2(3429.0f, 330.4f), new Vector2(3416.0f, 330.0f), 1.9f),
                    ("world-ridge-vineyard", new Vector2(3462.5f, 236.0f), new Vector2(3466.0f, 330.0f), 1.8f),
                    ("world-ridge-vineyard-over", new Vector2(3424.0f, 210.0f), new Vector2(3480.0f, 310.0f), 14.0f),
                    // the farm round the winery (B1685)
                    ("world-ridge-yard", new Vector2(3380.0f, 334.0f), new Vector2(3424.0f, 334.0f), 4.5f),
                    ("world-ridge-lavender", new Vector2(3440.4f, 218.0f), new Vector2(3440.4f, 250.0f), 1.9f),      // down a lane of the lavender field (B2560)
                    ("world-ridge-farm-over", new Vector2(3360.0f, 296.0f), new Vector2(3412.0f, 342.0f), 22.0f),
                    ("world-ridge-tasting", new Vector2(3388.0f, 327.0f), new Vector2(3399.0f, 310.0f), 2.0f),
                    ("world-ridge-tasting-inside", new Vector2(3397.6f, 311.4f), new Vector2(3398.8f, 305.0f), 1.9f),
                    ("world-ridge-cellar", new Vector2(3404.0f, 351.0f), new Vector2(3420.0f, 358.5f), 2.0f),
                    ("world-ridge-cellar-inside", new Vector2(3421.6f, 358.0f), new Vector2(3434.0f, 358.0f), 1.8f),
                    ("world-ridge-barn", new Vector2(3403.0f, 338.0f), new Vector2(3396.0f, 354.0f), 2.0f),
                    ("world-ridge-bunkhouse", new Vector2(3408.0f, 308.5f), new Vector2(3421.0f, 300.0f), 2.0f),
                    ("world-ridge-bunkhouse-inside", new Vector2(3421.4f, 300.4f), new Vector2(3426.5f, 304.0f), 1.9f),
                    ("world-ridge-house", new Vector2(3377.0f, 373.0f), new Vector2(3395.0f, 384.0f), 2.2f),
                    ("world-ridge-house-inside", new Vector2(3392.4f, 383.8f), new Vector2(3399.0f, 386.0f), 1.9f),
                    ("world-ridge-stones", new Vector2(3166.0f, 290.0f), new Vector2(3187.0f, 301.0f), 1.9f),
                    ("world-ridge-lane", new Vector2(3380.0f, 80.0f), new Vector2(3370.0f, 200.0f), 2.0f),
                    ("world-new-canyon", new Vector2(250.0f, -2900.0f), new Vector2(650.0f, -3500.0f), 45.0f),
                    ("world-new-logcamp", new Vector2(3248.3f, 1433.9f), new Vector2(3250.0f, 1414.0f), 2.0f),   // 20 m off the sawmill on a line clear of trees: a branch crossed the lens from 100 m (B1984)
                    ("world-new-pass", new Vector2(3600.0f, -2000.0f), new Vector2(4130.0f, -1660.0f), 20.0f),
                    ("world-new-junction", new Vector2(301.0f, -2397.0f), new Vector2(326.0f, -2374.0f), 1.9f),
                    ("world-new-dark-forest", new Vector2(1650.0f, 1400.0f), new Vector2(1750.0f, 1500.0f), 1.7f),
                    ("world-new-northwest-air", new Vector2(-800.0f, 2400.0f), new Vector2(-2000.0f, 3500.0f), 300.0f),
                    ("world-city-air", new Vector2(2750.0f, 2650.0f), new Vector2(3600.0f, 3600.0f), 260f),
                    ("world-city-road-in", new Vector2(3043.0f, 2790.0f), new Vector2(3043.0f, 3020.0f), 2.2f),
                    ("world-city-park-street", new Vector2(3487.0f, 3808.0f), new Vector2(3489.0f, 3870.0f), 2.4f),       // B1867: the street by a small
                    ("world-city-park-corner", new Vector2(3546.0f, 3822.0f), new Vector2(3520.0f, 3872.0f), 6f),         // park near Carousel Plaza,
                    ("world-city-park-edge", new Vector2(3635.0f, 3516.0f), new Vector2(3640.0f, 3600.0f), 2.4f),         // Central Park's west street
                    ("world-city-canal-side", new Vector2(2962.0f, 3313.0f), new Vector2(3040.0f, 3310.0f), 3f),          // and the street along the canal
                    ("world-city-park", new Vector2(3709.0f, 3572.0f), new Vector2(3709.0f, 3640.0f), 2f),
                    ("world-city-bandshell", new Vector2(3699.0f, 3631.0f), new Vector2(3709.0f, 3655.0f), 1.7f),
                    ("world-city-hall", new Vector2(3450.0f, 3460.0f), new Vector2(3450.0f, 3512.0f), 2f),
                    ("world-city-arena", new Vector2(3117.0f, 3676.0f), new Vector2(3117.0f, 3720.0f), 3.2f),          // B1674: the gateway,
                    ("world-city-arena-ring", new Vector2(3103.0f, 3724.0f), new Vector2(3127.0f, 3787.0f), 2.4f),     // the ring and its stands,
                    ("world-city-arena-air", new Vector2(3066.0f, 3676.0f), new Vector2(3117.0f, 3757.0f), 80.0f),     // and all of it
                    ("world-farm-fields", new Vector2(961f, -537f), new Vector2(1020f, -470f), 2.2f),        // over the wheat beside the road (B1984)
                    ("world-normal-forest", new Vector2(150f, 1150f), new Vector2(-420f, 1450f), 1.7f),
                    ("world-coast", new Vector2(-1560f, 1700f), new Vector2(-1760f, 1990f), 26f),
                    ("world-desert", new Vector2(-2850.0f, -3205.0f), new Vector2(-2770.0f, -2960.0f), 2.5f),
                    ("world-tundra", new Vector2(2400.0f, -2400.0f), new Vector2(3200.0f, -3200.0f), 1.7f),
                    // the edge of the world (B1553): snow, desert, green country and the coast
                    ("world-edge-south", new Vector2(3000f, -4290f), new Vector2(3030f, -4500f), 2.6f),
                    ("world-edge-snow", new Vector2(400f, 4300f), new Vector2(420f, 4500f), 2.6f),
                    ("world-edge-tundra", new Vector2(4300f, -2120f), new Vector2(4500f, -2130f), 2.6f),
                    ("world-edge-redrock", new Vector2(620f, -4325f), new Vector2(640f, -4500f), 2.6f),
                    ("world-edge-desert", new Vector2(-4325f, -2880f), new Vector2(-4500f, -2890f), 2.6f),
                    ("world-edge-desert-air", new Vector2(-3000f, -3950f), new Vector2(-3300f, -4500f), 60f),
                    ("world-edge-snow-air", new Vector2(3950f, -4000f), new Vector2(4300f, -4500f), 60f),
                    ("world-edge-snowfield", new Vector2(4240f, -4270f), new Vector2(4260f, -4500f), 14f),
                    ("world-edge-east", new Vector2(4270f, 1740f), new Vector2(4500f, 1750f), 2.6f),
                    ("world-edge-west", new Vector2(-4300f, -140f), new Vector2(-4500f, -120f), 2.6f),
                    ("world-edge-coast", new Vector2(-4300f, 3480f), new Vector2(-4500f, 3520f), 2.6f),
                    ("world-edge-air", new Vector2(2700f, -3900f), new Vector2(3100f, -4500f), 90f),
                    ("world-beach", new Vector2(-1607.1f, 1927.1f), new Vector2(-1723.9f, 1953.8f), 1.9f),
                    ("world-beach-pier", new Vector2(-1667.2f, 1900.1f), new Vector2(-1676.1f, 1985.3f), 1.8f),
                    ("world-beach-shore", new Vector2(-1658.0f, 1999.0f), new Vector2(-1668.0f, 1930.0f), 1.8f),
                    ("world-cave-pine", new Vector2(1703.7f, 1338.4f), new Vector2(1680.5f, 1350f), 2f),
                    ("world-cave-fox", new Vector2(222.0f, -1157.0f), new Vector2(248.0f, -1151.3f), 2f),
                    ("world-cave-fox-road", new Vector2(93f, -945.4f), new Vector2(145.3f, -1012.5f), 2.2f),
                    ("world-cave-frost", new Vector2(2602.8f, -2617.2f), new Vector2(2598.1f, -2633.5f), 1.8f),
                    ("world-cave-canyon", new Vector2(-2874.5f, -2960.8f), new Vector2(-2885.4f, -2947.7f), 1.8f),
                    ("world-cave-cliff", new Vector2(-1211.6f, 1433.3f), new Vector2(-1196.4f, 1440.9f), 1.8f),
                    ("world-cave-hill", new Vector2(263.5f, 1597.8f), new Vector2(246.9f, 1601.7f), 1.8f),
                    // the Gem Mine (B1454): its timbered adit in the hill behind the yard, a drift inside, the first stope
                    ("world-gem-mine", new Vector2(2724.0f, 2664.5f), new Vector2(2701.0f, 2689.8f), 1.8f),
                    ("world-gem-mine-inside", new Vector2(2695.4f, 2696.9f), new Vector2(2683.4f, 2709.0f), 1041.95f),
                    ("world-gem-mine-stope", new Vector2(2686.7f, 2707.9f), new Vector2(2673.5f, 2716.2f), 1041.65f),
                    ("world-homestead", new Vector2(50.0f, 1238.0f), new Vector2(61.0f, 1268.0f), 2.2f),   // Miller Homestead; the old spot looked at a brook where a homestead stood before the map moved (B1984)
                    ("world-homestead-air", new Vector2(28.0f, 1212.0f), new Vector2(61.0f, 1268.0f), 30f),
                    ("world-village-winter", new Vector2(2486.8f, -2463.2f), new Vector2(2450.0f, -2500.0f), 2.5f),
                    ("world-village-winter-air", new Vector2(2506.6f, -2443.4f), new Vector2(2450.0f, -2500.0f), 35f),
                    ("world-village-desert", new Vector2(-2710.2f, -2916.6f), new Vector2(-2750.0f, -2950.0f), 2.5f),
                    ("world-village-desert-air", new Vector2(-2688.7f, -2898.6f), new Vector2(-2750.0f, -2950.0f), 35.0f),
                    ("world-city-market", new Vector2(3272.0f, 3237.0f), new Vector2(3400.0f, 3239.0f), 1.8f),
                    ("world-city-market-air", new Vector2(3300.0f, 3185.0f), new Vector2(3340.0f, 3240.0f), 42f),
                    ("world-barrel-pen", new Vector2(742f, 28f), new Vector2(722f, 75f), 2.2f),
                    ("world-near-air", new Vector2(0f, -900f), new Vector2(60f, 0f), 520f),
                    ("world-north-view", new Vector2(440f, 200f), new Vector2(440f, 3000f), 40f),
                    // the meadow with the most wildflowers near here, from a rider's knee height up close (B2185); FlowerSpot picks it
                    ("world-wildflowers", new Vector2(900f, 700f), new Vector2(905f, 700f), 1.2f),
                    // inside the explorable caves (B524); an eye of 1000 or more is a height above sea level + 1000
                    // (moved with the caves: Hilltop Cave at (251, 1601), Canyon Cave at (-2883, -2951); points on the
                    // passage from cave_layout, B1423 stills showed the old ones under the open sky)
                    ("world-cave-inside-hill", new Vector2(235.4f, 1604.4f), new Vector2(219.6f, 1600.2f), 1041.41f),
                    ("world-cave-inside-hill-branch", new Vector2(215.3f, 1609.5f), new Vector2(228.6f, 1633.0f), 1039.52f),
                    ("world-cave-inside-canyon", new Vector2(-2892.9f, -2938.7f), new Vector2(-2905.2f, -2930.3f), 1023.12f),
                    ("world-cave-inside-canyon-branch", new Vector2(-2909.2f, -2940.1f), new Vector2(-2910.0f, -2959.5f), 1021.30f),
                    // Trapper's Cabin, walk-in now (B1437): from the trail, and inside at standing eye height (floor 1.26 m up)
                    ("world-trapper-cabin", new Vector2(3891.0f, -2599.5f), new Vector2(3879.5f, -2592.0f), 2.0f),
                    ("world-trapper-cabin-inside", new Vector2(3879.9f, -2591.3f), new Vector2(3875.1f, -2590.3f), 1049.86f),
                    ("world-trapper-cabin-fire", new Vector2(3877.6f, -2592.4f), new Vector2(3879.0f, -2586.5f), 1049.76f),
                    // the lighthouse's tower room and the Juniper Junction depot's waiting room, walk-in now (B1438)
                    ("world-lighthouse", new Vector2(-3317.8f, 3316.1f), new Vector2(-3320.0f, 3300.0f), 2.0f),
                    ("world-lighthouse-inside", new Vector2(-3319.5f, 3302.6f), new Vector2(-3318.7f, 3298.1f), 1005.50f),
                    ("world-lighthouse-cottage", new Vector2(-3331.2f, 3301.0f), new Vector2(-3325.8f, 3302.3f), 1004.50f),   // the keeper's cottage, furnished (B1984)
                    ("world-depot-inside", new Vector2(318.0f, -2372.8f), new Vector2(317.3f, -2368.2f), 1029.90f),
                }.Concat(WorldTown.LodgingViews()).ToArray();
                int done = 0;
                foreach (var v in views)
                {
                    if (reopenScene != null && done > 0 && done % ViewsPerOpen == 0)
                    {
                        // Let go of what the last views drew (B809): close and open the saved scene, then set up again.
                        UnityEngine.Object.DestroyImmediate(cam.gameObject);
                        foreach (var h in forSale) if (h != null) UnityEngine.Object.DestroyImmediate(h);
                        Reopen();
                        cam = ShotCamera(55f, 3500f);
                        forSale = CityMarket.CityMarketPens.StillShow();
                        forSale.AddRange(WorldTown.LodgingStillShow());
                        forSale.AddRange(global::Jobs.JobHorses.PoloStillShow());
                        global::World.SaleCrowd.StillShow(true);
                    }
                    done++;
                    if (v.name.StartsWith("world-lodging")) WorldTown.LodgingShowFor(v.name);   // B1412 before/after
                    bool under = v.eye >= 1000f;                 // a cave under the hill: a fixed height, not above the ground
                    var p = new Vector3(v.from.x, under ? v.eye - 1000f : GroundAt(v.from.x, v.from.y) + v.eye, v.from.y);
                    var q = new Vector3(v.to.x, under ? v.eye - 1000.3f : GroundAt(v.to.x, v.to.y) + Mathf.Min(v.eye * 0.6f, 3f), v.to.y);
                    if (v.name.StartsWith("world-lm-out-")) q.y = GroundAt(v.to.x, v.to.y) + 9f;   // up at the building, not down at its step
                    if (v.name.StartsWith("world-jump-ring-course-"))
                    {
                        bool laid = global::Ranch.JumpCourse.Lay(int.Parse(v.name.Substring(23)));
                        Debug.Log($"[World] {v.name} laid out: {laid}");
                    }
                    cam.transform.position = p;
                    cam.transform.rotation = Quaternion.LookRotation(q - p);
                    var near = UnityEngine.Object.FindObjectsByType<Terrain>(FindObjectsSortMode.None)
                        .Where(t => t != ranchTerrain && t.GetComponentInParent<WorldGrass>() != null &&
                                    new Rect(t.transform.position.x - 200f, t.transform.position.z - 200f, t.terrainData.size.x + 400f,
                                        t.terrainData.size.z + 400f).Contains(new Vector2(p.x, p.z))).ToArray();
                    if (grassGrower != null) foreach (var t in near) grassGrower.Grow(t);
                    if (v.name == "world-wildflowers" && FlowerSpot(near, out var bloom))
                    {
                        p = new Vector3(bloom.x - 2.6f, GroundAt(bloom.x - 2.6f, bloom.y) + 1.2f, bloom.y);
                        q = new Vector3(bloom.x + 1.5f, GroundAt(bloom.x + 1.5f, bloom.y) + 0.2f, bloom.y);
                        cam.transform.SetPositionAndRotation(p, Quaternion.LookRotation(q - p));
                        Debug.Log($"[World] wildflowers still at {bloom.x:F0}, {bloom.y:F0}");
                    }
                    // below the surface, the same underwater light the game switches to at run time
                    var seaLook = p.y < 0f ? UnityEngine.Object.FindFirstObjectByType<WorldSea>() : null;
                    if (seaLook != null) { seaLook.Apply(cam, true); global::Style.SeaRays.Show(cam, 30f, true); }
                    var schools = seaLook != null ? new FishForStills() : null;
                    int keepLimit = QualitySettings.globalTextureMipmapLimit;
                    if (v.name.EndsWith("-lowmem")) QualitySettings.globalTextureMipmapLimit = 3;   // B1453: as RanchMemory sheds
                    // B1464: skinning doesn't run in the batch-mode editor, so people near the camera stood in the bind
                    // pose (arms out) in these stills; pose them as they stand in the game (JobsBuild.BakePeople)
                    var posed = new List<GameObject>();
                    // Every world still, not only halls and the city (Dec 31, 2026: the people outside Faye's General Store in
                    // Willowmere stood with their arms out in world-seabed-willowmere-faye; the game itself animates them).
                        foreach (var anim in UnityEngine.Object.FindObjectsByType<Animator>(FindObjectsSortMode.None))
                            if (anim != null && anim.isHuman && anim.gameObject.activeInHierarchy &&
                                (anim.transform.position - p).sqrMagnitude < 45f * 45f)
                                posed.AddRange(Jobs.EditorTools.JobsBuild.BakePeople(anim.transform));
                    // A campfire's smoke cards stood in one stack in these stills, a hard pale column like a water jet
                    // (world-seabed-cattle, build 3756); pose the fire as the game moves it.
                    foreach (var fire in UnityEngine.Object.FindObjectsByType<CampfireFlames>(FindObjectsSortMode.None))
                        if ((fire.transform.position - p).sqrMagnitude < 60f * 60f) fire.PoseFor(cam, 12.3f);
                    // B1539: inside a hall the game swaps the sky's fill light for the hall's own (World.HallLight). Edit
                    // mode doesn't rebuild fill light from its colors, so hand the renderer a match, as RiderShots does.
                    var fillMode = RenderSettings.ambientMode; var fillProbe = RenderSettings.ambientProbe;
                    float hall = HallLight.Measure(p);               // B2326: every room, not only the city halls: shops and homes were drawn with outdoor light
                    HallFill(hall);
                    Debug.Log($"[World] {v.name}: hall light {hall:F2}");
                    if (v.name.StartsWith("world-lm-inside-cinema"))                 // B1715: a frame of the film on each screen
                        foreach (var screen in UnityEngine.Object.FindObjectsByType<CinemaScreen>(FindObjectsSortMode.None))
                            screen.ShowStill(screen.film.EndsWith("a") ? 30.1f : 43.4f);
                    if (v.name.StartsWith("world-lm-inside-cinema") && CinemaScreen.Missing().Length > 0)     // B1982: all six films are in the build
                        Debug.LogError("[World] cinema film FAIL: missing " + CinemaScreen.Missing());
                    bool small = v.name.StartsWith("world-farwoods-ipad");
                    WorldFarTrees farTrees = null;
                    var reach = small ? UnityEngine.Object.FindObjectsByType<Terrain>(FindObjectsInactive.Include, FindObjectsSortMode.None).Select(t => (t, t.treeDistance)).ToArray() : null;
                    try
                    {
                        if (small)
                        {
                            global::Ranch.RanchMemory.CheckBegin();
                            global::Ranch.RanchMemory.CheckStart(p);
                            foreach (var (t, _) in reach) t.treeDistance = 350f;
                            farTrees = WorldFarTrees.StillShow(p, 350f);
                        }
                        Render(cam, Path.Combine(dir, v.name + ".png"), 1600, 900);
                        // The views from the air are also drawn in the look the game starts in (StyleLook, on by
                        // default), so its tree crowns (Style/Leaf.shader's top lift, B1984) are judged as players see
                        // them: the stills above use the classic look, whose leaves are plain URP Lit.
                        if (v.name.EndsWith("-air") || v.name.EndsWith("-over") || small)
                        {
                            global::Style.StyleLook.Apply();
                            try { Render(cam, Path.Combine(dir, v.name + "-style.png"), 1600, 900); }
                            finally { global::Style.StyleLook.Restore(); }
                        }
                    }
                    finally
                    {
                        if (small)
                        {
                            WorldFarTrees.StillHide(farTrees);
                            global::Ranch.RanchMemory.CheckEnd();
                            foreach (var (t, far) in reach) t.treeDistance = far;
                        }
                        Jobs.EditorTools.JobsBuild.Unbake(posed);
                        RenderSettings.ambientMode = fillMode; RenderSettings.ambientProbe = fillProbe; HallLight.Mirror(false);
                    }
                    QualitySettings.globalTextureMipmapLimit = keepLimit;
                    schools?.Dispose();
                    if (seaLook != null) { global::Style.SeaRays.Show(cam, 0f, false); global::Style.SeaRays.Drop(); seaLook.Apply(cam, false); }
                    foreach (var t in near) WorldGrass.Clear(t);
                }
            }
            finally
            {
                UnityEngine.Object.DestroyImmediate(cam.gameObject);
                foreach (var h in forSale) if (h != null) UnityEngine.Object.DestroyImmediate(h);
                global::World.SaleCrowd.StillShow(false);
            }
        }

        /// <summary>Inside several shops (B511 goods): from just inside the door toward the counter and back shelves.
        /// Placed from the "ShopDoor" markers (6.5 m out from the shop's center along its front), so layout moves
        /// need no camera edits.</summary>
        /// <summary>
        /// Diagnostic stills for the gray hill past the ranch's north edge and the black seam there (seasons thread,
        /// Dec 24): the same two views drawn as the game draws them, then with the far-ground base map pushed out of
        /// sight, then with the finest land detail, so the stills say which of the two makes the difference.
        /// </summary>
        static void SeamShots(string dir)
        {
            var cam = ShotCamera(55f, 3500f);
            var terrains = UnityEngine.Object.FindObjectsByType<Terrain>(FindObjectsSortMode.None);
            var keep = terrains.Select(t => (t.basemapDistance, t.heightmapPixelError)).ToArray();
            try
            {
                var views = new (string name, Vector3 from, Vector3 to)[]
                {
                    ("north", new Vector3(0f, 16f, 150f), new Vector3(0f, 0f, 450f)),
                    ("air", new Vector3(0f, 140f, 120f), new Vector3(0f, 0f, 330f)),
                };
                for (int pass = 0; pass < 3; pass++)
                {
                    for (int i = 0; i < terrains.Length; i++)
                    {
                        terrains[i].basemapDistance = pass == 1 ? 20000f : keep[i].basemapDistance;
                        terrains[i].heightmapPixelError = pass == 2 ? 1f : keep[i].heightmapPixelError;
                    }
                    foreach (var v in views)
                    {
                        var p = new Vector3(v.from.x, GroundAt(v.from.x, v.from.z) + v.from.y, v.from.z);
                        var q = new Vector3(v.to.x, GroundAt(v.to.x, v.to.z), v.to.z);
                        cam.transform.position = p;
                        cam.transform.rotation = Quaternion.LookRotation(q - p);
                        Render(cam, $"{dir}/world-seam-{v.name}-{(pass == 0 ? "game" : pass == 1 ? "nobasemap" : "finest")}.png", 1280, 720);
                    }
                }
            }
            finally
            {
                for (int i = 0; i < terrains.Length; i++)
                    (terrains[i].basemapDistance, terrains[i].heightmapPixelError) = keep[i];
                UnityEngine.Object.DestroyImmediate(cam.gameObject);
            }
        }

        /// <summary>Night stills of the town and the city, without and with the street lamps' light (B756):
        /// world-night-<view>-before/after.png. The day clock is set to 10:30 PM and applied once, as in the game
        /// (the style thread's evening stills do the same), then everything is put back.</summary>
        /// <summary>Ponds frozen over in winter (B759), beside the same view in summer, with the season's ground
        /// applied so the world tiles' winter look shows too (the far gray hill, B754).</summary>
        /// <summary>Tries map travel to every place on the map, the way the game does, and logs each one that would say
        /// "No clear ground to arrive on there" (B1100: user, Dec 24, "most landmarks in the city say this").</summary>
        static void TravelCheck()
        {
            Physics.SyncTransforms();
            var map = UnityEngine.Object.FindFirstObjectByType<WorldMap>(FindObjectsInactive.Include);
            if (map == null || map.places == null) { Debug.LogWarning("[World] travel check: no world map"); return; }
            var portals = UnityEngine.Object.FindObjectsByType<WorldPortal>(FindObjectsInactive.Include, FindObjectsSortMode.None);
            var bad = new List<string>();
            var plain = new List<string>();
            int ok = 0;
            foreach (var pl in map.places)
            {
                if (pl == null || pl.hidden) continue;
                bool through = false;
                foreach (var portal in portals)
                {
                    float dx = portal.target.x - pl.x, dz = portal.target.z - pl.z;
                    if (dx * dx + dz * dz <= 100f * 100f) { through = true; break; }
                }
                if (through || WorldMap.FindArrival(pl.x, pl.z, out _)) ok++;
                else if (WorldMap.LooseArrival(pl.x, pl.z, out var loose))
                {
                    ok++;
                    plain.Add($"{pl.name} ({loose.x:F0}, {loose.z:F0})");
                }
                else bad.Add($"{pl.name} ({pl.x:F0}, {pl.z:F0})");
            }
            TravelFailures.Clear();
            TravelFailures.AddRange(bad);
            if (plain.Count > 0) Debug.LogWarning($"[World] travel check: {plain.Count} place(s) land on plain ground, not open ground: " + string.Join("; ", plain));
            if (bad.Count == 0) Debug.Log($"[World] travel check: all {ok} places on the map have ground to arrive on");
            else Debug.LogWarning($"[World] travel check: {bad.Count} of {ok + bad.Count} places have no ground to arrive on: " + string.Join("; ", bad));
        }

        /// <summary>Places on the map with no ground at all to travel to (B1495, user: "must be able to teleport to all
        /// places on the map from all places on the map"): the build fails on any.</summary>
        public static readonly List<string> TravelFailures = new List<string>();

        /// <summary>Tries every trip again from two far corners, the city and the desert, with all land and places far
        /// from the start switched off as in play (user, Dec 25: "from city teleporting to ranch, "no clear ground to
        /// arrive on there""; B1510). The check above runs with everything switched on, so it could not see that the
        /// far ranch read as water. A start matters only by what is switched on around the place, and every place is
        /// far from at least one of the two.</summary>
        static void FarTripCheck()
        {
            var began = DateTime.Now;
            var map = UnityEngine.Object.FindFirstObjectByType<WorldMap>(FindObjectsInactive.Include);
            if (map == null || map.places == null) return;
            int ok = 0, bad = 0;
            try
            {
                Ranch.RanchMemory.CheckBegin();
                foreach (var begin in new[] { "City", "Desert" })
                {
                    var home = map.places.FirstOrDefault(p => p != null && p.name == begin);
                    if (home == null) { TravelFailures.Add("the check's start " + begin + " is not on the map"); bad++; continue; }
                    for (int i = 0; i < map.places.Length; i++)
                    {
                        var pl = map.places[i];
                        if (pl == null || pl == home) continue;     // hidden places too: once found, they are on the map (Kelp Stables, B1534)
                        Ranch.RanchMemory.CheckStart(new Vector3(home.x, 0f, home.z));
                        // a place with its own way in (the Cross Country Course's start box, 290 m from its map point) is measured from there
                        var goal = new Vector2(pl.x, pl.z);
                        foreach (var f in WorldMap.Fronts) if (f.name == pl.name) goal = new Vector2(f.x, f.z);
                        string why = null;
                        if (!map.CheckTrip(i, out var spot)) why = "no ground to arrive on";
                        else if (Vector2.Distance(new Vector2(spot.x, spot.z), goal) > 220f) why = $"lands far off at {spot}";
                        else if (WrongDoor(map.places, pl, spot) is string other) why = $"lands at the door of {other}, {spot}";        // B1814
                        else if (!Physics.Raycast(spot + Vector3.up, Vector3.down, 4f, ~0, QueryTriggerInteraction.Ignore)) why = $"nothing solid under {spot}";
                        else if (WorldSea.DepthChecked(spot) > 0.1f) why = $"lands in water {WorldSea.DepthChecked(spot):F1} m deep at {spot}";     // B1678
                        if (why == null) { ok++; continue; }
                        bad++;
                        TravelFailures.Add($"{begin} to {pl.name}: {why}");
                        Debug.LogWarning($"[World] far trip FAIL {begin} to {pl.name}: {why}");
                    }
                }
            }
            catch (Exception e) { TravelFailures.Add("the far trip check stopped: " + e.Message); Debug.LogException(e); }
            finally { Ranch.RanchMemory.CheckEnd(); }
            Debug.Log($"[World] far trip check: {ok} of {ok + bad} trips land with the far land off ({(DateTime.Now - began).TotalSeconds:F0} s)");
        }

        /// <summary>The city landmark whose door a trip really ended at, when it is far from its own door (over 50 m) and nearer to that
        /// one; else null (user, Dec 27, 2026, B1814: "teleport to bank takes you to Grand Theater, instead of bank").</summary>
        static string WrongDoor(WorldMap.Place[] places, WorldMap.Place pl, Vector3 spot)
        {
            if (!pl.door) return null;
            float Off(WorldMap.Place p) => new Vector2(p.doorX - spot.x, p.doorZ - spot.z).magnitude;
            float own = Off(pl);
            if (own < 50f) return null;
            foreach (var p in places) if (p != null && p.door && p != pl && Off(p) < own) return p.name;
            return null;
        }

        /// <summary>Walks a horse-sized body from the apron straight into every cave mouth and logs the first thing in
        /// the way: a wall it bumps or a step up it can't climb (user, Dec 25: "Canyon Cave - there is some obstruction
        /// making it hard to enter"; B1423).</summary>
        static void CaveWalkCheck()
        {
            Physics.SyncTransforms();
            const float radius = 0.45f, tall = 1.7f, climb = 0.35f;
            int caves = 0;
            foreach (var t in UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                // the Old Quarry's gallery has a portal of its own instead of a CaveMouth (B1679)
                if (!t.name.StartsWith("CaveMouth") && !(t.name == "CaveSystem8" && t.parent != null && t.parent.name == "Places")) continue;
                caves++;
                Vector3 outward = t.forward;
                outward.y = 0f;
                outward.Normalize();
                Vector3 mouth = t.position;
                float lastY = float.NaN;
                string trouble = null;
                for (float s = -10f; s <= 22f && trouble == null; s += 0.5f)
                {
                    var at = mouth - outward * s;
                    float top = float.IsNaN(lastY) ? at.y + 6f : lastY + 1.2f;
                    if (!Physics.Raycast(new Vector3(at.x, top, at.z), Vector3.down, out RaycastHit floor, top - at.y + 4f, ~0, QueryTriggerInteraction.Ignore))
                    { trouble = $"no floor {s:F1} m in"; break; }
                    if (!float.IsNaN(lastY) && floor.point.y - lastY > climb)
                        trouble = $"step up {floor.point.y - lastY:F2} m at {s:F1} m in, on {floor.collider.name}";
                    else
                    {
                        var low = floor.point + Vector3.up * (radius + climb + 0.05f);
                        var high = floor.point + Vector3.up * (tall - radius + 0.1f);
                        foreach (var c in Physics.OverlapCapsule(low, high, radius, ~0, QueryTriggerInteraction.Ignore))
                            if (!(c is TerrainCollider)) { trouble = $"bumps {c.name} at {s:F1} m in (floor {floor.point.y:F2})"; break; }
                    }
                    lastY = floor.point.y;
                }
                if (trouble == null) Debug.Log($"[World] cave walk: {t.name} at ({mouth.x:F0}, {mouth.z:F0}) is clear to walk and ride in");
                else Debug.LogWarning($"[World] cave walk: {t.name} at ({mouth.x:F0}, {mouth.z:F0}): {trouble}");
            }
            Debug.Log($"[World] cave walk: {caves} cave mouths checked");
        }

        /// <summary>Buildings <see cref="WaterCheck"/> found standing in water, for the build to fail on (B1668).</summary>
        public static readonly List<string> WaterFailures = new List<string>();

        /// <summary>No building stands in water (user, Dec 26: "Gull Harbor house in water"; B1668: the marsh had been cut
        /// after the town was leveled, and the sea ran in). Every home, shop and landmark is tested on a 5 x 5 grid over
        /// its own floor plan, drawn in by a tenth for eaves and awnings; water over the ground at any point fails the
        /// build. The sea city, and the canal itself, belong in the water.</summary>
        static void WaterCheck()
        {
            WaterFailures.Clear();
            var places = UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsInactive.Include, FindObjectsSortMode.None)
                .FirstOrDefault(t => t.name == "Places" && t.parent != null && t.parent.name == "World");
            if (places == null) { Debug.LogWarning("[World] water check: no places"); return; }
            int dry = 0;
            foreach (Transform b in places)
            {
                if (!BuildingName.IsMatch(b.name) || b.name.StartsWith("Mer", StringComparison.Ordinal) || b.name == "LmCanal" || WorldSea.InMerCity(b.position)) continue;
                // the floor plan in the building's own axes, from its meshes
                var plan = new Bounds();
                bool any = false;
                foreach (var f in b.GetComponentsInChildren<MeshFilter>(true))
                {
                    if (f.sharedMesh == null) continue;
                    var m = b.worldToLocalMatrix * f.transform.localToWorldMatrix;
                    var mb = f.sharedMesh.bounds;
                    for (int c = 0; c < 8; c++)
                    {
                        var corner = m.MultiplyPoint3x4(mb.center + Vector3.Scale(mb.extents, new Vector3((c & 1) * 2 - 1, (c & 2) - 1, (c & 4) / 2 - 1)));
                        if (any) plan.Encapsulate(corner); else { plan = new Bounds(corner, Vector3.zero); any = true; }
                    }
                }
                if (!any) continue;
                int wet = 0;
                float worst = 0f;
                for (int i = -2; i <= 2; i++)
                    for (int j = -2; j <= 2; j++)
                    {
                        var p = b.TransformPoint(plan.center + new Vector3(plan.extents.x * 0.45f * i, 0f, plan.extents.z * 0.45f * j));
                        if (!WorldSea.LandHeight(p.x, p.z, out _)) continue;
                        if (WorldPool.At(p, out _, out _) != null) continue;       // its own swimming pool (B1809)
                        float deep = WorldSea.DepthAt(p);
                        if (deep <= 0.02f) continue;
                        wet++;
                        worst = Mathf.Max(worst, deep);
                    }
                if (wet == 0) { dry++; continue; }
                string what = $"{b.name} at ({b.position.x:F0}, {b.position.z:F0}): {wet} of 25 points, up to {worst:F2} m deep";
                WaterFailures.Add(what);
                Debug.LogWarning("[World] water FAIL: " + what);
            }
            Debug.Log($"[World] water check: {dry} of {dry + WaterFailures.Count} buildings stand on dry ground");
        }

        /// <summary>Every river and brook is one unbroken stream (user, Dec 26: "Orchard Brook is broken up"; B1686: the bed
        /// was narrower than the ground's own grid, and turf stood through the water every few meters). Under the middle of
        /// each strip, every meter, the ground must lie below the water; more than 2 m of dry bed in a row fails the build.</summary>
        static void StreamCheck()
        {
            var r = UnityEngine.Object.FindFirstObjectByType<WorldSea>(FindObjectsInactive.Include)?.river;
            if (r == null || r.Length < 2) { Debug.LogWarning("[World] stream check: no rivers"); return; }
            int spots = 0, dry = 0, breaks = 0;
            float run = 0f;
            for (int i = 0; i + 1 < r.Length; i++)
            {
                float len = new Vector2(r[i + 1].x - r[i].x, r[i + 1].z - r[i].z).magnitude;
                if (len < 0.01f || len > 25f) { run = 0f; continue; }              // the next stream's first point
                int n = Mathf.Max(1, Mathf.RoundToInt(len));
                for (int k = 0; k < n; k++)
                {
                    var p = Vector4.Lerp(r[i], r[i + 1], k / (float)n);
                    if (!WorldSea.LandHeight(p.x, p.z, out float land)) continue;
                    spots++;
                    if (land < p.y - 0.02f || land < WorldSea.SeaLevel) { run = 0f; continue; }
                    dry++;
                    run += len / n;
                    if (run < 2f) continue;
                    run = float.NegativeInfinity;                                     // one line for each break
                    breaks++;
                    string what = $"a stream is dry at ({p.x:F0}, {p.z:F0}): the ground stands {land - p.y:F2} m over the water";
                    WaterFailures.Add(what);
                    Debug.LogWarning("[World] stream FAIL: " + what);
                }
            }
            Debug.Log($"[World] stream check: {breaks} breaks, {dry} of {spots} spots dry along the middle of every river and brook");
        }

        /// <summary>Every bridge out in the country can be crossed on foot and on horseback (user, Dec 26: "Old Stone Bridge
        /// cannot be accessed"; B1683). A body as wide as a horse walks the bridge's middle line from 6 m before one end to
        /// 6 m past the other, both ways, in 0.25 m steps: no step up over 0.31 m, no drop over 0.6 m, nothing in the way.</summary>
        static void BridgeCheck()
        {
            Physics.SyncTransforms();
            int ok = 0, all = 0;
            foreach (var b in UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                if ((b.name != "StoneBridgeRuin" && b.name != "CoveredBridge") || b.parent == null || b.parent.name != "Places") continue;
                all++;
                string why = null;
                foreach (int way in new[] { 1, -1 })
                {
                    bool deck = false;
                    float y = 0f;
                    for (float t = -17f; t <= 17f && why == null; t += 0.25f)
                    {
                        var p = b.position + b.forward * (t * way);
                        float from = t <= -17f ? GroundAt(p.x, p.z) + 1.5f : y + 1.2f;
                        // A foot is wider than the crack between two planks: the highest of three spots, 6 cm apart (a single ray
                        // fell through a 1 cm crack of the covered bridge and called the next plank a step, build 3767).
                        RaycastHit hit = default;
                        foreach (float foot in new[] { 0f, -0.06f, 0.06f })
                            if (Physics.Raycast(new Vector3(p.x, from, p.z) + b.forward * foot, Vector3.down, out RaycastHit on, 4f, ~0, QueryTriggerInteraction.Ignore) && (hit.collider == null || on.point.y > hit.point.y)) hit = on;
                        if (hit.collider == null) { why = $"no floor {t:F1} m along"; break; }
                        if (t > -17f && hit.point.y - y > 0.31f) why = $"a step {hit.point.y - y:F2} m high {t:F1} m along";
                        else if (t > -17f && y - hit.point.y > 0.6f) why = $"a drop of {y - hit.point.y:F2} m {t:F1} m along";
                        y = hit.point.y;
                        deck |= !(hit.collider is TerrainCollider);
                        foreach (var c in Physics.OverlapCapsule(hit.point + Vector3.up * 0.95f, hit.point + Vector3.up * 2.0f, 0.55f, ~0, QueryTriggerInteraction.Ignore))
                            if (why == null && !(c is TerrainCollider)) why = $"{c.name} in the way {t:F1} m along";
                    }
                    if (why == null && !deck) why = "the way across never touches the deck";
                }
                if (why == null) { ok++; continue; }
                WaterFailures.Add($"{b.name} at ({b.position.x:F0}, {b.position.z:F0}) can't be crossed: {why}");
                Debug.LogWarning("[World] bridge FAIL: " + WaterFailures[WaterFailures.Count - 1]);
            }
            Debug.Log($"[World] bridge check: {ok} of {all} country bridges can be crossed on foot and on horseback");
        }

        /// <summary>The Old Quarry can be walked and ridden all through (user, Dec 26: "can go in Old Quarry - like a mine,
        /// etc."; B1679): a horse-sized body goes down the pit's ramp to its floor, and up the three haul ramps from bench to
        /// bench. The ways follow QUARRY_RAMPS and QUARRY_PIT in Tools/world/make_world.py; a wall, a step or anything
        /// standing in the way fails the build. The gallery is walked by <see cref="CaveWalkCheck"/>.</summary>
        static void QuarryCheck()
        {
            Physics.SyncTransforms();
            var yard = new Vector2(1700f, 3710f);
            var pit = new Vector2(1706f, 3712f);
            Vector2 At(Vector2 c, float r, float deg) => c + r * new Vector2(Mathf.Cos(deg * Mathf.Deg2Rad), Mathf.Sin(deg * Mathf.Deg2Rad));
            var ways = new (string name, Vector2 c, float inR, float inA, float r, float a0, float a1, float outR, float outA, float climb)[]
            {
                ("the pit's upper ramp", pit, 45f, -89f, 36f, -88f, 92f, 28f, 93f, -11f),
                ("the pit's lower ramp", pit, 36f, 92f, 28f, 93f, 288f, 12f, 300f, -11f),
                ("the first haul ramp", yard, 62f, 51f, 74.5f, 51f, 103f, 81f, 107f, 7f),
                ("the second haul ramp", yard, 84f, 62f, 93.5f, 61.5f, 105f, 100f, 108f, 7f),
                ("the third haul ramp", yard, 103f, 125f, 112.5f, 125f, 93f, 121f, 90f, 7f),
            };
            int ok = 0;
            foreach (var w in ways)
            {
                var path = new List<Vector2> { At(w.c, w.inR, w.inA) };
                for (int i = 0; i <= 40; i++) path.Add(At(w.c, w.r, Mathf.Lerp(w.a0, w.a1, i / 40f)));
                path.Add(At(w.c, w.outR, w.outA));
                string why = null;
                float first = GroundAt(path[0].x, path[0].y), y = first;
                for (int i = 0; i + 1 < path.Count && why == null; i++)
                {
                    int n = Mathf.Max(1, Mathf.CeilToInt(Vector2.Distance(path[i], path[i + 1]) / 0.4f));
                    for (int k = 1; k <= n && why == null; k++)
                    {
                        var p = Vector2.Lerp(path[i], path[i + 1], k / (float)n);
                        if (!Physics.Raycast(new Vector3(p.x, y + 1.2f, p.y), Vector3.down, out RaycastHit hit, 4f, ~0, QueryTriggerInteraction.Ignore)) { why = $"no floor at ({p.x:F0}, {p.y:F0})"; break; }
                        if (Mathf.Abs(hit.point.y - y) > 0.31f) why = $"a step of {hit.point.y - y:F2} m at ({p.x:F0}, {p.y:F0})";
                        y = hit.point.y;
                        foreach (var c in Physics.OverlapCapsule(hit.point + Vector3.up * 0.95f, hit.point + Vector3.up * 2.0f, 0.55f, ~0, QueryTriggerInteraction.Ignore))
                            if (why == null && !(c is TerrainCollider)) why = $"{c.name} in the way at ({p.x:F0}, {p.y:F0})";
                    }
                }
                if (why == null && Mathf.Abs(y - first - w.climb) > 1f) why = $"it climbs {y - first:F1} m, not {w.climb:F0} m";
                if (why == null) { ok++; continue; }
                WaterFailures.Add($"the Old Quarry: {w.name} is blocked: {why}");
                Debug.LogWarning("[World] quarry FAIL: " + WaterFailures[WaterFailures.Count - 1]);
            }
            Debug.Log($"[World] quarry check: {ok} of {ways.Length} ramps can be walked and ridden");
        }

        /// <summary>Names of the landmarks <see cref="EnterCheck"/> found no way into, for the build to fail on (B1438).</summary>
        public static readonly List<string> EnterFailures = new List<string>();

        // The buildings a map place can stand for: city landmarks, shops, homes, cabins, the sea city's rooms, chapels.
        static readonly System.Text.RegularExpressions.Regex BuildingName = new System.Text.RegularExpressions.Regex(
            "^(Lm|LM_|Shop_|House\\d|DesertHouse|WinterHouse|RidgeChapel|RidgeWinery|RidgeTasting|RidgeCellar|RidgeBarn|RidgeBunkhouse|RidgeHouse|MerDome|MerSpire|MerTheater|MerStable|MountainHut|RailStation|Lighthouse)");
        // Landmarks that are open structures, not rooms: you walk on, round or under them, so there is nothing to enter.
        static readonly HashSet<string> OpenLandmarks = new HashSet<string> { "LM_FerrisWheel", "LM_Carousel", "LM_HorsePlaza", "LmMonument", "LmCanal", "LmLanternGate", "LmBandshell", "LM_TVTower" };

        /// <summary>Every landmark on the map can be entered (user, Dec 25: "Trappers Cabin can't be entered - all landmarks
        /// should be enterable"; B1437, B1438). For each place's building, the player's own body (0.34 m round and 1.83 m tall
        /// with the controller's skin, climbing steps under 0.31 m) walks a 0.25 m grid from all round the outside; the building counts
        /// as entered once the body stands somewhere roofed with walls on three of its four sides. A building it can't
        /// reach the inside of goes into <see cref="EnterFailures"/>, and the build fails on it.</summary>
        static void EnterCheck()
        {
            EnterFailures.Clear();
            Physics.SyncTransforms();
            var map = UnityEngine.Object.FindFirstObjectByType<WorldMap>(FindObjectsInactive.Include);
            var places = UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsInactive.Include, FindObjectsSortMode.None)
                .FirstOrDefault(t => t.name == "Places" && t.parent != null && t.parent.name == "World");
            if (map == null || map.places == null || places == null) { Debug.LogWarning("[World] enter check: no world map or places"); return; }
            var buildings = new List<Transform>();
            foreach (Transform t in places) if (BuildingName.IsMatch(t.name) && !OpenLandmarks.Contains(t.name)) buildings.Add(t);
            int ok = 0;
            var seen = new HashSet<Transform>();
            var started = DateTime.Now;
            foreach (var pl in map.places)
            {
                if (pl == null) continue;
                Transform best = null;
                float bestD = 40f * 40f;
                foreach (var b in buildings)
                {
                    float dx = b.position.x - pl.x, dz = b.position.z - pl.z, d = dx * dx + dz * dz;
                    if (d < bestD) { bestD = d; best = b; }
                }
                if (best == null || !seen.Add(best)) continue;
                string why = CanEnter(best);
                if (why == null) ok++;
                else
                {
                    EnterFailures.Add($"{pl.name} ({best.name} at {best.position.x:F0}, {best.position.z:F0}): {why}");
                    Debug.LogWarning($"[World] enter check: {pl.name} can't be entered ({best.name}): {why}");
                }
            }
            Debug.Log($"[World] enter check: {ok} of {ok + EnterFailures.Count} landmark buildings can be entered ({(DateTime.Now - started).TotalSeconds:F0} s)");
        }

        /// <summary>Null when a person can walk from outside <paramref name="b"/> to a roofed spot inside it, otherwise why not.</summary>
        static string CanEnter(Transform b)
        {
            // The player's real CharacterController (RanchSceneBuilder: radius 0.3, height 1.75, step offset 0.35, skin
            // 0.04), skin included: the body is 0.34 m round and 1.83 m tall, and it climbs a step only if it is lower
            // than the step offset less the skin. Trapper's Cabin passed with a 0.3 m body and 0.35 m climb, but its
            // 0.32 m porch steps stopped a player on a phone (user, Dec 25: "can't enter trapper's cabin").
            const float skin = 0.04f, radius = 0.3f + skin, tall = 1.75f + 2f * skin, climb = 0.35f - skin;
            const float cell = 0.25f;   // 0.25 m like check_floating.py: at 0.4 m the walker skipped stair treads
            var own = new HashSet<Collider>(b.GetComponentsInChildren<Collider>(true));
            if (own.Count == 0) return "no colliders";
            Bounds box = default;
            bool any = false;
            foreach (var r in b.GetComponentsInChildren<Renderer>(true))
            {
                if (!any) { box = r.bounds; any = true; } else box.Encapsulate(r.bounds);
            }
            if (!any) return "nothing drawn";
            Vector3 fwd = b.forward, side = b.right;
            float x0 = box.min.x - 3f, z0 = box.min.z - 3f;
            int nx = Mathf.CeilToInt((box.size.x + 6f) / cell), nz = Mathf.CeilToInt((box.size.z + 6f) / cell);
            if ((long)nx * nz > 1500000) return "too big to check";
            var floorY = new float[nx, nz];
            var state = new byte[nx, nz];                    // 0 unknown, 1 reached, 2 blocked
            var queue = new Queue<Vector2Int>();
            bool roofedAnywhere = false;
            var blockers = new Dictionary<string, int>();      // what stopped the walker, for the log
            var rises = new int[100];                          // steps too high to climb, in 0.1 m

            bool Stand(int si, int sk, float fromY, bool start, out float sy)
            {
                sy = 0f;
                float x = x0 + (si + 0.5f) * cell, z = z0 + (sk + 0.5f) * cell;
                float top = start ? box.max.y + 2f : fromY + 1.2f;
                float reach = start ? box.size.y + 40f : 1.2f + 1.5f;
                if (!Physics.Raycast(new Vector3(x, top, z), Vector3.down, out RaycastHit hit, reach, ~0, QueryTriggerInteraction.Ignore)) return false;
                if (!start && hit.point.y - fromY > climb) { rises[Mathf.Clamp(Mathf.RoundToInt((hit.point.y - fromY) * 10f), 0, 99)]++; return false; }
                var low = hit.point + Vector3.up * (radius + climb + 0.05f);
                var high = hit.point + Vector3.up * (tall - radius + 0.1f);
                foreach (var oc in Physics.OverlapCapsule(low, high, radius, ~0, QueryTriggerInteraction.Ignore))
                    if (!(oc is TerrainCollider))
                    {
                        if (!start) { string key = oc.name + (own.Contains(oc) ? "" : " (not the building's)"); blockers[key] = blockers.TryGetValue(key, out int nb) ? nb + 1 : 1; }
                        return false;
                    }
                sy = hit.point.y;
                return true;
            }

            bool Inside(int ii, int ik, float iy)
            {
                var p = new Vector3(x0 + (ii + 0.5f) * cell, iy + 1.2f, z0 + (ik + 0.5f) * cell);
                // Roofed: a ray up meets the building's own collider, or (a sea-city dome whose shell has no collider,
                // only its wall boxes) the spot is well inside what the building draws, below its top.
                bool roofed = Physics.Raycast(p, Vector3.up, out RaycastHit roof, 60f, ~0, QueryTriggerInteraction.Ignore) && own.Contains(roof.collider);
                if (!roofed)
                {
                    var inner = box;
                    inner.Expand(new Vector3(-2f, 0f, -2f));
                    roofed = p.y + 1f < box.max.y && inner.Contains(new Vector3(p.x, inner.center.y, p.z));
                }
                if (!roofed) return false;
                roofedAnywhere = true;
                int walls = 0;
                // A wall fills the view to that side: all three rays, 24 degrees apart in all, must meet it. With one or two of
                // three, the log ends and posts of an open porch counted as walls, and Trapper's Cabin passed from its porch
                // with the doorway closed (B1642).
                foreach (var dir in new[] { fwd, -fwd, side, -side })
                {
                    int met = 0;
                    for (int turn = -1; turn <= 1; turn++)
                        if (Physics.Raycast(p, Quaternion.Euler(0f, 12f * turn, 0f) * dir, out RaycastHit w, 80f, ~0, QueryTriggerInteraction.Ignore) && own.Contains(w.collider)) met++;
                    if (met == 3) walls++;
                }
                return walls >= 3;
            }

            for (int i = 0; i < nx; i++)
                for (int k = 0; k < nz; k++)
                {
                    if (i != 0 && k != 0 && i != nx - 1 && k != nz - 1) continue;
                    if (Stand(i, k, 0f, true, out float y)) { state[i, k] = 1; floorY[i, k] = y; queue.Enqueue(new Vector2Int(i, k)); }
                }
            if (queue.Count == 0) return "no open ground round it";
            int inside = 0;
            var levels = new Dictionary<int, int>();           // the floors stood on inside, in 0.25 m, and how many spots each
            var steps = new[] { new Vector2Int(1, 0), new Vector2Int(-1, 0), new Vector2Int(0, 1), new Vector2Int(0, -1) };
            while (queue.Count > 0)
            {
                var c = queue.Dequeue();
                float y = floorY[c.x, c.y];
                if (Inside(c.x, c.y, y))
                {
                    inside++;
                    int level = Mathf.RoundToInt(y * 4f);
                    levels[level] = levels.TryGetValue(level, out int had) ? had + 1 : 1;
                }
                foreach (var s in steps)
                {
                    int i = c.x + s.x, k = c.y + s.y;
                    if (i < 0 || k < 0 || i >= nx || k >= nz || state[i, k] == 1) continue;
                    if (Stand(i, k, y, false, out float ny)) { state[i, k] = 1; floorY[i, k] = ny; queue.Enqueue(new Vector2Int(i, k)); }
                }
            }
            if (inside > 0)
            {
                // The walker got under the roof, but did it get into the room? Hillside Chapel passed from the porch in its
                // bell tower, with a table across the doorway to the pews (user, Dec 26: "Can't enter Hillside Chapel";
                // B1684). So count the spots inside, on the same floor, that a person could stand on and the walker never
                // reached: more than twice as many as it did reach means the way into the main room is shut.
                // Only a room the walker could see into counts, over a table or through a doorway: the solid block behind the
                // Grand Theater's foyer and the Observation Tower's stone shaft are hollow meshes, not rooms.
                float at = levels.OrderByDescending(l => l.Value).First().Key / 4f;
                var closed = new bool[nx, nz];
                var stood = new List<Vector3>();
                Vector3 Eye(int i, int k) => new Vector3(x0 + (i + 0.5f) * cell, at + 1.6f, z0 + (k + 0.5f) * cell);
                for (int i = 0; i < nx; i++)
                    for (int k = 0; k < nz; k++)
                    {
                        if (state[i, k] == 1) { if (Mathf.Abs(floorY[i, k] - at) < 0.3f && Inside(i, k, floorY[i, k])) stood.Add(Eye(i, k)); }
                        else closed[i, k] = Stand(i, k, at, false, out float fy) && Mathf.Abs(fy - at) < 0.3f && Inside(i, k, fy);
                    }
                int stride = Mathf.Max(1, stood.Count / 40);
                for (int i = 0; i < nx; i++)
                    for (int k = 0; k < nz; k++)
                    {
                        if (!closed[i, k]) continue;
                        for (int q = 0; q < stood.Count; q += stride)
                            if (!Physics.Linecast(stood[q], Eye(i, k), ~0, QueryTriggerInteraction.Ignore)) { closed[i, k] = false; queue.Enqueue(new Vector2Int(i, k)); break; }
                    }
                int shut = 0;
                while (queue.Count > 0)                      // and the rest of the room round the spots it could see
                {
                    var c = queue.Dequeue();
                    shut++;
                    foreach (var s in steps)
                    {
                        int i = c.x + s.x, k = c.y + s.y;
                        if (i < 0 || k < 0 || i >= nx || k >= nz || !closed[i, k]) continue;
                        closed[i, k] = false;
                        queue.Enqueue(new Vector2Int(i, k));
                    }
                }
                if (shut <= 2 * inside) return null;
                return $"its main room is shut off: {inside} spots inside were reached, {shut} more on the same floor were not";
            }
            int reached = 0;
            float highest = float.MinValue, lowest = float.MaxValue;
            for (int i = 0; i < nx; i++)
                for (int k = 0; k < nz; k++)
                    if (state[i, k] == 1) { reached++; highest = Mathf.Max(highest, floorY[i, k]); lowest = Mathf.Min(lowest, floorY[i, k]); }
            return (roofedAnywhere ? "no way in to a room" : "no way in (solid, or only an open porch)")
                + $"; walked {reached} spots round it, floors {lowest - b.position.y:F2} to {highest - b.position.y:F2} m against its base"
                + "; stopped by " + string.Join(", ", blockers.OrderByDescending(q => q.Value).Take(4).Select(q => $"{q.Key} x{q.Value}"))
                + "; steps too high: " + string.Join(", ", Enumerable.Range(0, 100).Where(r => rises[r] > 0).OrderByDescending(r => rises[r]).Take(4).Select(r => $"{r / 10f:F1} m x{rises[r]}"));
        }

        static void WinterPondShots(string dir)
        {
            var cam = ShotCamera(60f, 2500f);
            var views = new (string name, Vector2 from, Vector2 to, float eye)[]
            {
                ("timber-pond", new Vector2(3255.2f, 1125.3f), new Vector2(3279.0f, 1157.0f), 3.4f),
                ("copper-pond", new Vector2(1946.8f, 323.4f), new Vector2(1993.0f, 385.0f), 2.2f),
                ("mirror-lake", new Vector2(-150f, 2600f), new Vector2(-150f, 2750f), 6f),
                ("tundra-hills", new Vector2(2400f, -2400f), new Vector2(3200f, -3200f), 6f),   // far snow hills and their rock (B687)
            };
            try
            {
                for (int pass = 0; pass < 2; pass++)
                {
                    bool winter = pass == 1;
                    if (winter) global::Rider.Seasons.Look.Apply(global::Rider.Seasons.Season.Winter);
                    WorldIce.SetAll(winter);
                    foreach (var v in views)
                    {
                        var p = new Vector3(v.from.x, GroundAt(v.from.x, v.from.y) + v.eye, v.from.y);
                        var q = new Vector3(v.to.x, GroundAt(v.to.x, v.to.y) + 0.5f, v.to.y);
                        cam.transform.SetPositionAndRotation(p, Quaternion.LookRotation(q - p));
                        Render(cam, $"{dir}/world-winter-{v.name}-{(winter ? "after" : "before")}.png", 1280, 720);
                    }
                }
            }
            finally
            {
                WorldIce.SetAll(false);
                global::Rider.Seasons.Look.Restore();
                UnityEngine.Object.DestroyImmediate(cam.gameObject);
            }
        }

        /// <summary>The Standing Stones on the first sunrise of a season (B1692): world-stones-magic-*.png, and the same
        /// view on an ordinary morning.</summary>
        static void StoneShots(string dir)
        {
            var magic = UnityEngine.Object.FindFirstObjectByType<StoneMagic>(FindObjectsInactive.Include);
            var clock = UnityEngine.Object.FindFirstObjectByType<global::Ranch.RanchClock>();
            if (magic == null || clock == null) { Debug.LogWarning("[World] stone stills: no magic or no day clock"); return; }
            var flags = System.Reflection.BindingFlags.Instance | System.Reflection.BindingFlags.NonPublic | System.Reflection.BindingFlags.Public;
            var start = typeof(global::Ranch.RanchClock).GetMethod("Start", flags);
            var apply = typeof(global::Ranch.RanchClock).GetMethod("Apply", flags);
            var sun = clock.GetComponent<Light>();
            if (start == null || apply == null || sun == null) { Debug.LogWarning("[World] stone stills: the day clock has no Start/Apply or no light"); return; }
            typeof(global::Ranch.RanchClock).GetField("sun", flags)?.SetValue(clock, sun);   // Awake does not run in the editor
            var keep = (rot: clock.transform.rotation, color: sun.color, power: sun.intensity, shadow: sun.shadowStrength,
                sky: RenderSettings.skybox, a1: RenderSettings.ambientSkyColor, a2: RenderSettings.ambientEquatorColor,
                a3: RenderSettings.ambientGroundColor, fog: RenderSettings.fogColor, refl: RenderSettings.reflectionIntensity,
                hour: clock.hour, day: clock.day);
            var cam = ShotCamera(60f, 1500f);
            Vector3 c = magic.altar;
            var views = new (string name, int day, Vector3 from, Vector3 to)[]
            {
                ("before", 0, new Vector3(-19f, 2.6f, -5f), new Vector3(4f, 2.2f, 1f)),
                ("sunrise", 29, new Vector3(-19f, 2.6f, -5f), new Vector3(4f, 2.2f, 1f)),
                ("horses", 1, new Vector3(-7f, 1.8f, -22f), new Vector3(0f, 1.6f, -6f)),
                ("altar", 57, new Vector3(-5.5f, 1.8f, 1.6f), new Vector3(4f, 1.7f, 0f)),
                ("winter", 85, new Vector3(-24f, 6f, 12f), new Vector3(3f, 1.5f, -1f)),
            };
            try
            {
                start.Invoke(clock, null);
                foreach (var v in views)
                {
                    clock.day = v.day == 0 ? 30 : v.day;
                    clock.hour = StoneMagic.Begins(clock.day) + 0.5f;
                    apply.Invoke(clock, null);
                    if (v.day > 0) magic.ForStill(clock.day, clock.hour, clock.transform.forward);
                    Vector3 from = c + v.from, to = c + v.to;
                    from.y = Mathf.Max(from.y, GroundAt(from.x, from.z) + 1.4f);
                    cam.transform.position = from;
                    cam.transform.LookAt(to);
                    var baked = v.day > 0 ? BakeMist(magic.transform) : null;
                    Render(cam, $"{dir}/world-stones-{v.name}.png", 1280, 720);
                    if (baked != null) foreach (var g in baked) UnityEngine.Object.DestroyImmediate(g);
                    magic.StillDone();
                }
            }
            finally
            {
                magic.StillDone();
                clock.transform.rotation = keep.rot; sun.color = keep.color; sun.intensity = keep.power; sun.shadowStrength = keep.shadow;
                RenderSettings.skybox = keep.sky; RenderSettings.ambientSkyColor = keep.a1; RenderSettings.ambientEquatorColor = keep.a2;
                RenderSettings.ambientGroundColor = keep.a3; RenderSettings.fogColor = keep.fog; RenderSettings.reflectionIntensity = keep.refl;
                clock.hour = keep.hour; clock.day = keep.day;
                UnityEngine.Object.DestroyImmediate(cam.gameObject);
            }
        }

        /// <summary>Skinning does not run in a batch-mode editor: still copies of the mist horses as they are posed.</summary>
        static List<GameObject> BakeMist(Transform root)
        {
            var list = new List<GameObject>();
            foreach (var smr in root.GetComponentsInChildren<SkinnedMeshRenderer>())
            {
                if (!smr.enabled || smr.sharedMesh == null) continue;
                var mesh = new Mesh();
                smr.BakeMesh(mesh, true);
                var go = new GameObject("baked " + smr.name);
                go.transform.SetPositionAndRotation(smr.transform.position, smr.transform.rotation);
                go.transform.localScale = smr.transform.lossyScale;
                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                var mr = go.AddComponent<MeshRenderer>();
                mr.sharedMaterials = smr.sharedMaterials;
                mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                smr.enabled = false;
                list.Add(go);
            }
            return list;
        }

        static void NightShots(string dir)
        {
            var lamps = UnityEngine.Object.FindFirstObjectByType<WorldLamps>(FindObjectsInactive.Include);
            var clock = UnityEngine.Object.FindFirstObjectByType<global::Ranch.RanchClock>();
            if (lamps == null || clock == null) { Debug.LogWarning("[World] night stills: no street lamps or no day clock"); return; }
            var flags = System.Reflection.BindingFlags.Instance | System.Reflection.BindingFlags.NonPublic | System.Reflection.BindingFlags.Public;
            var start = typeof(global::Ranch.RanchClock).GetMethod("Start", flags);
            var apply = typeof(global::Ranch.RanchClock).GetMethod("Apply", flags);
            var sun = clock.GetComponent<Light>();
            if (start == null || apply == null || sun == null) { Debug.LogWarning("[World] night stills: the day clock has no Start/Apply or no light"); return; }
            typeof(global::Ranch.RanchClock).GetField("sun", flags)?.SetValue(clock, sun);   // Awake does not run in the editor
            var keep = (rot: clock.transform.rotation, color: sun.color, power: sun.intensity, shadow: sun.shadowStrength,
                sky: RenderSettings.skybox, a1: RenderSettings.ambientSkyColor, a2: RenderSettings.ambientEquatorColor,
                a3: RenderSettings.ambientGroundColor, fog: RenderSettings.fogColor, refl: RenderSettings.reflectionIntensity,
                hour: clock.hour, day: clock.day);
            var cam = ShotCamera(60f, 1500f);
            try
            {
                clock.day = 1;
                start.Invoke(clock, null);
                clock.hour = 22.5f;
                apply.Invoke(clock, null);
                var views = new (string name, Vector3 from, Vector3 to)[]
                {
                    ("town", new Vector3(398f, 1.8f, 32.5f), new Vector3(450f, 1.5f, 30f)),
                    ("lantern", new Vector3(3006.8f, 1.9f, 3383.5f), new Vector3(3006f, 4.2f, 3350f)),   // the Lantern District (B1512): from the gate,
                    ("lantern-square", new Vector3(3011.5f, 1.9f, 3353.5f), new Vector3(2996f, 3.0f, 3347f)),   // its square,
                    ("lantern-shop", new Vector3(3013.6f, 1.9f, 3371.5f), new Vector3(3021f, 1.5f, 3369f)),   // and the lantern maker
                    ("canal", new Vector3(2995f, 1.8f, 3261.5f), new Vector3(3060f, 2.6f, 3276f)),     // the canal quays (B1061)
                    ("stadium", new Vector3(4088f, 2.2f, 3523f), new Vector3(4068f, 9f, 3560f)),         // the pitch under its floodlights (B1662)
                    ("town-air", new Vector3(380f, 30f, -30f), new Vector3(450f, 0f, 30f)),
                    ("city-park", new Vector3(3709f, 1.8f, 3574f), new Vector3(3709f, 1.5f, 3609f)),
                    ("city-street", new Vector3(3043f, 2.0f, 2990f), new Vector3(3043f, 1.5f, 3060f)),
                    // the lit shop boards and landmark letters (B1420)
                    ("town-signs", new Vector3(422f, 1.8f, 27f), new Vector3(410f, 4.5f, 37f)),
                    ("city-signs", new Vector3(3376f, 2.0f, 3230f), new Vector3(3369f, 4.8f, 3250f)),
                    ("city-bank", new Vector3(3524f, 3.0f, 3340f), new Vector3(3524f, 12f, 3292f)),
                    ("city-cinema", new Vector3(3530f, 2.0f, 3050f), new Vector3(3524f, 9f, 3007f)),
                };
                // The ranch house after dark (B1663), in its own space: the front door from the porch steps, the hall, the porch.
                var home = UnityEngine.Object.FindFirstObjectByType<global::Ranch.RanchHouse>(FindObjectsInactive.Include);
                var all = new List<(string name, Vector3 p, Vector3 q)>();
                foreach (var v in views)
                    all.Add((v.name, new Vector3(v.from.x, GroundAt(v.from.x, v.from.z) + v.from.y, v.from.z), new Vector3(v.to.x, GroundAt(v.to.x, v.to.z) + v.to.y, v.to.z)));
                if (home != null)
                    foreach (var h in new (string name, Vector3 from, Vector3 to)[]
                    {
                        ("house-entry", new Vector3(0.35f, 2.75f, 6.1f), new Vector3(-0.1f, 2.0f, 0f)),
                        ("house-hall", new Vector3(0.5f, 2.34f, 3.3f), new Vector3(-0.4f, 2.4f, -2f)),
                        ("house-front", new Vector3(-7f, 2.6f, 13f), new Vector3(0f, 2.6f, 3f)),
                        ("house-kitchen", new Vector3(-1.6f, 2.34f, 3.2f), new Vector3(-3.8f, 1.6f, -2.2f)),
                    })
                        all.Add((h.name, home.transform.TransformPoint(h.from), home.transform.TransformPoint(h.to)));
                foreach (var v in all)
                {
                    Vector3 p = v.p, q = v.q;
                    global::Ranch.RanchClock.Lamplit = 0f;
                    apply.Invoke(clock, null);
                    cam.transform.SetPositionAndRotation(p, Quaternion.LookRotation(q - p));
                    lamps.Clear();
                    Render(cam, $"{dir}/world-night-{v.name}-before.png", 1280, 720);
                    lamps.Show(p, cam.transform.rotation, 1f);
                    global::Ranch.RanchClock.StreetGlow = lamps.Street();
                    global::Ranch.RanchClock.Lamplit = home != null ? home.Lamplight(p) : 0f;
                    apply.Invoke(clock, null);
                    lamps.Show(p, cam.transform.rotation, 1f);    // again: the ground under the lamps, by that light (B2453)
                    lamps.SetWindows(1f);                         // and the windows lit from inside (B759)
                    Render(cam, $"{dir}/world-night-{v.name}-after.png", 1280, 720);
                }
            }
            finally
            {
                lamps.Clear();
                global::Ranch.RanchClock.Lamplit = 0f;
                clock.hour = keep.hour; clock.day = keep.day;
                clock.transform.rotation = keep.rot;
                sun.color = keep.color; sun.intensity = keep.power; sun.shadowStrength = keep.shadow;
                RenderSettings.skybox = keep.sky;
                RenderSettings.ambientSkyColor = keep.a1; RenderSettings.ambientEquatorColor = keep.a2; RenderSettings.ambientGroundColor = keep.a3;
                RenderSettings.fogColor = keep.fog; RenderSettings.reflectionIntensity = keep.refl;
                UnityEngine.Object.DestroyImmediate(cam.gameObject);
            }
        }

        /// <summary>The northern lights over Aurora Lookout (B1689), world-aurora-&lt;view&gt;-before/after.png: a winter
        /// night without them and the same moment with them, in the game's own style; and a spring night.</summary>
        static void AuroraShots(string dir)
        {
            var clock = UnityEngine.Object.FindFirstObjectByType<global::Ranch.RanchClock>();
            var flags = System.Reflection.BindingFlags.Instance | System.Reflection.BindingFlags.NonPublic | System.Reflection.BindingFlags.Public;
            var start = typeof(global::Ranch.RanchClock).GetMethod("Start", flags);
            var apply = typeof(global::Ranch.RanchClock).GetMethod("Apply", flags);
            var sun = clock != null ? clock.GetComponent<Light>() : null;
            if (start == null || apply == null || sun == null) { Debug.LogWarning("[World] aurora stills: no day clock or no light"); return; }
            var views = new (string name, Vector2 from, Vector2 to, float eye, float rise, int w, int h, bool winter)[]
            {
                ("lookout", new Vector2(3306f, -2496f), new Vector2(3310f, -2472f), 1.7f, 9f, 1280, 720, true),        // where map travel puts you
                ("sky", new Vector2(3306f, -2512f), new Vector2(3300f, -2440f), 1.7f, 26f, 1280, 720, true),
                ("west", new Vector2(3322f, -2490f), new Vector2(3270f, -2455f), 1.7f, 22f, 1280, 720, true),
                ("deck", new Vector2(3310.3f, -2473.6f), new Vector2(3301f, -2440f), 13.7f, 26f, 1280, 720, true),      // from the top of the tower (B1705)
                ("stairs", new Vector2(3322f, -2481f), new Vector2(3310f, -2472f), 1.7f, 6.5f, 1280, 720, true),
                ("phone", new Vector2(3306f, -2500f), new Vector2(3310f, -2472f), 1.7f, 12f, 720, 1280, true),
                ("trail", new Vector2(3000f, -2640f), new Vector2(3300f, -2450f), 2.4f, 60f, 1280, 720, true),         // from Igloo Camp, 350 m off
                ("spring", new Vector2(3306f, -2512f), new Vector2(3310f, -2472f), 1.7f, 16f, 1280, 720, false),
            };
            if (!views.Any(v => new[] { "before", "after" }.Any(t => global::Ranch.EditorTools.ShotFilter.Want($"world-aurora-{v.name}-{t}.png")))) return;
            typeof(global::Ranch.RanchClock).GetField("sun", flags)?.SetValue(clock, sun);   // Awake does not run in the editor
            var keep = (rot: clock.transform.rotation, color: sun.color, power: sun.intensity, shadow: sun.shadowStrength,
                sky: RenderSettings.skybox, a1: RenderSettings.ambientSkyColor, a2: RenderSettings.ambientEquatorColor,
                a3: RenderSettings.ambientGroundColor, fog: RenderSettings.fogColor, refl: RenderSettings.reflectionIntensity,
                hour: clock.hour, day: clock.day);
            var cam = ShotCamera(60f, 3000f);
            var aurora = new GameObject("Aurora Stills").AddComponent<WorldAurora>();
            try
            {
                start.Invoke(clock, null);
                foreach (var v in views)
                {
                    int day = v.winter ? 85 : 1;                  // the first night of that season's lights, halfway through them
                    while (!WorldAurora.NightOn(day)) day++;
                    WorldAurora.Hours(day, out float from, out float to);
                    clock.day = day;
                    clock.hour = (from + to) / 2f;
                    if (v.winter) global::Rider.Seasons.Look.Apply(global::Rider.Seasons.Season.Winter);
                    else global::Rider.Seasons.Look.Restore();
                    var p = new Vector3(v.from.x, GroundAt(v.from.x, v.from.y) + v.eye, v.from.y);
                    var q = new Vector3(v.to.x, GroundAt(v.to.x, v.to.y) + v.rise, v.to.y);
                    cam.transform.SetPositionAndRotation(p, Quaternion.LookRotation(q - p));
                    foreach (bool on in new[] { false, true })
                    {
                        if (on) aurora.Show(1f, day, clock.hour); else aurora.Clear();
                        apply.Invoke(clock, null);
                        global::Style.StyleLook.Apply();
                        try { Render(cam, $"{dir}/world-aurora-{v.name}-{(on ? "after" : "before")}.png", v.w, v.h); }
                        finally { global::Style.StyleLook.Restore(); }
                    }
                }
            }
            finally
            {
                aurora.Clear();
                UnityEngine.Object.DestroyImmediate(aurora.gameObject);
                global::Rider.Seasons.Look.Restore();
                clock.hour = keep.hour; clock.day = keep.day;
                clock.transform.rotation = keep.rot;
                sun.color = keep.color; sun.intensity = keep.power; sun.shadowStrength = keep.shadow;
                RenderSettings.skybox = keep.sky;
                RenderSettings.ambientSkyColor = keep.a1; RenderSettings.ambientEquatorColor = keep.a2; RenderSettings.ambientGroundColor = keep.a3;
                RenderSettings.fogColor = keep.fog; RenderSettings.reflectionIntensity = keep.refl;
                UnityEngine.Object.DestroyImmediate(cam.gameObject);
            }
        }

        static void ShopInsideShots(string dir)
        {
            var cam = ShotCamera(68f, 200f);
            try
            {
                foreach (var who in new[] { "City Horse Market", "Owen", "Gary" })            // B1748, B1749: name board, shut doors and CLOSED card
                {
                    var room = UnityEngine.Object.FindObjectsByType<ShopRoom>(FindObjectsInactive.Include, FindObjectsSortMode.None)
                        .FirstOrDefault(t => t.name.StartsWith("ShopDoor " + who));
                    if (room == null || room.shut == null) { Debug.LogWarning("[World] no shut door for " + who); continue; }
                    var look = room.transform;
                    cam.transform.position = look.position + look.forward * 3.6f - look.right * 1.6f + Vector3.up * 1.75f;
                    cam.transform.rotation = Quaternion.LookRotation(look.position - look.forward * 1.5f - look.right * 0.4f + Vector3.up * 2.3f - cam.transform.position);
                    room.shut.SetActive(true);
                    Indoors(cam, Path.Combine(dir, "world-shop-closed-" + who.Split(' ')[0].ToLowerInvariant() + ".png"), 1600, 900);
                    room.shut.SetActive(false);
                }
                foreach (var who in new[] { "Gary", "Mary", "Frank", "Ray", "Mark", "Gus", "Bea", "Jade", "Ida", "Greta", "Diego", "Leo", "Owen", "Nora",
                                           "Hank", "Hazel", "Dot", "Amos", "Pearl", "Ethan", "Elise",
                                           "Ben", "Gwen", "Cal", "Finn", "Vera" })   // B1099: the other city stores
                {
                    var door = UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsInactive.Include, FindObjectsSortMode.None)
                        .FirstOrDefault(t => t.name.StartsWith("ShopDoor " + who));
                    if (door == null) { Debug.LogWarning("[World] no shop door for " + who); continue; }
                    var fwd = door.forward;
                    var center = door.position - fwd * 6.5f;
                    var p = center + fwd * 3.9f + Vector3.up * (0.18f + 1.62f);
                    var q = center - fwd * 4.6f + Vector3.up * (0.18f + 1.1f);
                    cam.transform.position = p;
                    cam.transform.rotation = Quaternion.LookRotation(q - p);
                    Indoors(cam, Path.Combine(dir, "world-shop-inside-" + who.ToLowerInvariant() + ".png"), 1600, 900);
                    {
                        // B1192: close on the painted trade board over the back shelves, so its lettering can be judged
                        var fov = cam.fieldOfView;
                        cam.fieldOfView = 38f;
                        var ps = center - fwd * 0.4f + Vector3.up * (0.18f + 1.8f);
                        var qs = center - fwd * 5.2f + Vector3.up * (0.18f + 2.4f);
                        cam.transform.position = ps;
                        cam.transform.rotation = Quaternion.LookRotation(qs - ps);
                        Indoors(cam, Path.Combine(dir, "world-shop-sign-" + who.ToLowerInvariant() + ".png"), 1600, 900);
                        cam.fieldOfView = fov;
                    }
                    {
                        // B602: the view back from the counter toward the door (stoves, benches, stockroom doors, windows)
                        var pb = center - fwd * 1.85f + Vector3.up * (0.18f + 1.75f);
                        var qb = center + fwd * 4.5f + Vector3.up * (0.18f + 0.9f);
                        cam.transform.position = pb;
                        cam.transform.rotation = Quaternion.LookRotation(qb - pb);
                        Indoors(cam, Path.Combine(dir, "world-shop-back-" + who.ToLowerInvariant() + ".png"), 1600, 900);
                    }
                    if (who == "Gary" || who == "Mary" || who == "Bea" || who == "Nora" || who == "Hank" || who == "Hazel" || who == "Dot")
                    {
                        // B511: what a shopper sees up close, at eye height: the back shelves over the counter, and a
                        // display table with the side wall behind it
                        var right = Vector3.Cross(Vector3.up, fwd).normalized;
                        var pc = center + fwd * 0.2f + right * 1.1f + Vector3.up * (0.18f + 1.6f);
                        var qc = center - fwd * 4.6f + right * 1.9f + Vector3.up * (0.18f + 1.3f);
                        cam.transform.position = pc;
                        cam.transform.rotation = Quaternion.LookRotation(qc - pc);
                        Indoors(cam, Path.Combine(dir, "world-shop-close-" + who.ToLowerInvariant() + "-shelves.png"), 1600, 900);
                        var pt = center + fwd * 2.4f - right * 0.3f + Vector3.up * (0.18f + 1.6f);
                        var qt = center + fwd * 0.4f + right * 3.2f + Vector3.up * (0.18f + 0.85f);
                        cam.transform.position = pt;
                        cam.transform.rotation = Quaternion.LookRotation(qt - pt);
                        Indoors(cam, Path.Combine(dir, "world-shop-close-" + who.ToLowerInvariant() + "-table.png"), 1600, 900);
                    }
                    if (who == "Gary" || who == "Bea" || who == "Frank" || who == "Gus" || who == "Ethan" || who == "Elise")
                    {
                        // B511: the shop front from the street, to show the window displays
                        // Bea's street tree stands just right of her door as seen from the street, so her camera steps
                        // 4.5 m to the left and looks at her sign, left of the door, with the tree off to the side
                        var frontStep = Vector3.Cross(Vector3.up, fwd).normalized * (who == "Bea" ? 1f : 0f);
                        var pf = door.position + fwd * 6.5f + frontStep * 4.5f + Vector3.up * 1.7f;
                        var qf = door.position - fwd * 1.0f + frontStep * 0.6f + Vector3.up * (who == "Bea" ? 2.6f : 1.6f);
                        cam.transform.position = pf;
                        cam.transform.rotation = Quaternion.LookRotation(qf - pf);
                        Indoors(cam, Path.Combine(dir, "world-shop-front-" + who.ToLowerInvariant() + ".png"), 1600, 900);
                    }
                }
                {
                    // B1189: the Grand Hotel's lobby, from just inside the doors toward the reception desk
                    var hotel = UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsInactive.Include, FindObjectsSortMode.None)
                        .FirstOrDefault(t => t.name.StartsWith("Shop_Hotel") && (t.parent == null || !t.parent.name.StartsWith("Shop_Hotel")));
                    if (hotel == null) Debug.LogWarning("[World] no Grand Hotel for the lobby still");
                    else
                    {
                        var hf = hotel.forward;
                        var ph = hotel.position + hf * 3.8f + Vector3.up * (0.18f + 1.62f);
                        var qh = hotel.position - hf * 2.6f + Vector3.up * (0.18f + 1.0f);
                        cam.transform.position = ph;
                        cam.transform.rotation = Quaternion.LookRotation(qh - ph);
                        Indoors(cam, Path.Combine(dir, "world-shop-inside-hotel.png"), 1600, 900);
                    }
                }
                foreach (var home in new[] { "House2", "WinterHouse2", "DesertHouse2" })       // B2370: a village home's room, from just inside its door
                {
                    var at = UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsInactive.Include, FindObjectsSortMode.None)
                        .FirstOrDefault(t => t.name.StartsWith(home) && (t.parent == null || !t.parent.name.StartsWith(home)));
                    if (at == null) { Debug.LogWarning("[World] no home for the still: " + home); continue; }
                    cam.transform.position = at.position + at.forward * 3.7f + at.right * 0.5f + Vector3.up * 1.8f;
                    cam.transform.rotation = Quaternion.LookRotation(at.position - at.forward * 3f - at.right * 0.6f + Vector3.up * 1.1f - cam.transform.position);
                    Indoors(cam, Path.Combine(dir, "world-home-inside-" + home.ToLowerInvariant() + ".png"), 1600, 900);
                }
            }
            finally
            {
                UnityEngine.Object.DestroyImmediate(cam.gameObject);
            }
        }

                /// <summary>A shop still with the light a phone gives the room (B2326): HallLight measures it at the camera, as in the game, so a
        /// view from the street keeps the daylight.</summary>
        static void Indoors(Camera cam, string outPath, int width, int height)
        {
            var fillMode = RenderSettings.ambientMode; var fillProbe = RenderSettings.ambientProbe;
            Physics.SyncTransforms();
            HallFill(HallLight.Measure(cam.transform.position));
            try { Render(cam, outPath, width, height); }
            finally { RenderSettings.ambientMode = fillMode; RenderSettings.ambientProbe = fillProbe; HallLight.Mirror(false); }
        }

        static void Render(Camera cam, string outPath, int width, int height)
        {
            if (!global::Ranch.EditorTools.ShotFilter.Draw(outPath)) return;   // only the stills this build asks for (B610)
            global::Ranch.EditorTools.ShotDepth.Steady(cam);                       // B2261
            var canvas = global::Ranch.EditorTools.ShotMemory.Canvas(cam, width, height);
            var street = CityLife.EditorTools.CityLifeBuild.StreetLight(cam);      // the day fill among the city's buildings (B2132)
            global::Ranch.EditorTools.ShotMemory.MatchFill();
            var snow = global::Rider.SnowCaps.Still(cam);                            // on the rails in winter (B2338)
            for (int pass = 0; pass < 2; pass++)
            {
                var request = new RenderPipeline.StandardRequest { destination = canvas };
                if (RenderPipeline.SupportsRenderRequest(cam, request))
                    RenderPipeline.SubmitRenderRequest(cam, request);
                else
                {
                    cam.targetTexture = canvas;
                    cam.Render();
                    cam.targetTexture = null;
                }
            }
            street();
            if (snow != null) UnityEngine.Object.DestroyImmediate(snow);
            global::Ranch.EditorTools.ShotDepth.Release();
            var rt = global::Ranch.EditorTools.ShotMemory.Develop(canvas);
            var prev = RenderTexture.active;
            RenderTexture.active = rt;
            var tex = global::Ranch.EditorTools.ShotMemory.Readback(width, height);
            tex.ReadPixels(new Rect(0, 0, width, height), 0, 0);
            tex.Apply();
            RenderTexture.active = prev;
            Directory.CreateDirectory(Path.GetDirectoryName(outPath));
            File.WriteAllBytes(outPath, tex.EncodeToPNG());
            global::Ranch.EditorTools.ShotMemory.After(rt, outPath);
            Debug.Log("[World] screenshot -> " + outPath);
        }
    }
}
