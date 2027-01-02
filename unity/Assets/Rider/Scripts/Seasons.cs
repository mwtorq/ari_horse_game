using System.Collections.Generic;
using Ranch;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;
using UnityEngine.SceneManagement;

namespace Rider
{
    /// <summary>
    /// The year (backlog B78): four seasons of one game month each (user, Dec 23, 2026, B438: "1 month for each
    /// season - 4 month year"), each 12 game days long, so a year is 48 days (user, Dec 28, 2026, B1895:
    /// "Seasons should last 12 game days each"; 28 before). A saved game's day counts on: day 26 is fall, day 2. Every new game
    /// starts on the first day of spring. The clock reads "Spring, day 3  7:40 AM", and from the second year on
    /// "Spring, day 3, year 2  7:40 AM". Each season changes the land the way a real
    /// ranch year does: fresh green in spring, a warmer, sun-dried green in summer, gold and rust leaves with
    /// tawny grass in fall, and snow over dry grass with dry brown leaves in winter. It retints loaded materials, and
    /// in fall and winter swaps the grass ground textures for seasonal copies (about 5 MB, 3 GB iPad B233).
    /// Puts itself on the player when the ranch scene loads.
    /// </summary>
    public class Seasons : MonoBehaviour
    {
        public enum Season { Spring, Summer, Fall, Winter }
        /// <summary>City street trees are a duller, dustier green than the ranch's (B2200): in build 3765's stills they glowed lime against the
        /// gray street. Their far pictures (city_far_green) are this green already.</summary>
        public static readonly Color StreetLeafTint = new Color(0.98f, 0.84f, 1.12f);
        public const int DaysPerSeason = RanchClock.DaysPerSeason;

        public static Seasons Instance { get; private set; }

        /// <summary>The season of a game day (day 1 is the first day of spring).</summary>
        public static Season Of(int day) => (Season)(((Mathf.Max(1, day) - 1) / DaysPerSeason) % 4);
        public static int DayOfSeason(int day) => (Mathf.Max(1, day) - 1) % DaysPerSeason + 1;
        public static string Name(Season s) => s.ToString();
        public static Season Now => RanchClock.Instance != null ? Of(RanchClock.Instance.day) : Season.Spring;

        /// <summary>"Spring, day 3": RanchClock shows this in place of "Day 3".</summary>
        public static string DayName(int day) => $"{Name(Of(day))}, day {DayOfSeason(day)}" + (Year(day) > 1 ? $", year {Year(day)}" : "");

        /// <summary>The game year, from 1: four seasons of DaysPerSeason days each.</summary>
        public static int Year(int day) => (Mathf.Max(1, day) - 1) / (DaysPerSeason * 4) + 1;

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            RanchClock.DayName = DayName;
            SceneManager.sceneLoaded -= OnSceneLoaded;
            SceneManager.sceneLoaded += OnSceneLoaded;
        }

        static void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        {
            var p = FindFirstObjectByType<RanchPlayer>();
            if (p == null || p.GetComponent<Seasons>() != null) return;
            p.gameObject.AddComponent<Seasons>();
            if (p.GetComponent<MidnightSleep>() == null) p.gameObject.AddComponent<MidnightSleep>();
            if (p.GetComponent<RiderStamina>() == null) p.gameObject.AddComponent<RiderStamina>();
            if (p.GetComponent<SeasonFall>() == null) p.gameObject.AddComponent<SeasonFall>();   // falling snow and leaves (B437), spring showers (B439)
            if (p.GetComponent<FallenLeaves>() == null) p.gameObject.AddComponent<FallenLeaves>();   // leaves on the ground in fall (B1915)
            if (p.GetComponent<SeasonBreath>() == null) p.gameObject.AddComponent<SeasonBreath>();   // breath in the cold (B439)
            if (p.GetComponent<SeasonFireflies>() == null) p.gameObject.AddComponent<SeasonFireflies>();   // fireflies on summer evenings (B437)
            // The classic look has winter snow now (B436): let the Style thread's snow prints run there too. By
            // reflection, so this builds whether or not that code has landed.
            var tracks = System.Type.GetType("Style.SnowTracks");
            var flag = tracks != null ? tracks.GetField("SnowInClassic", System.Reflection.BindingFlags.Public | System.Reflection.BindingFlags.Static) : null;
            if (flag != null && flag.FieldType == typeof(bool)) flag.SetValue(null, true);
        }

        Season shown = (Season)(-1);
        float checkAt;

        void Awake() { Instance = this; }

        /// <summary>A land piece streamed in: give its ground the season at the next check.</summary>
        public void Refresh() { }                // Update looks at every piece of land it has not seen (B2042)

        void OnDestroy()
        {
            if (Instance == this) Instance = null;
            Look.Restore();       // the editor must never keep a season on the saved materials
        }

        void Update()
        {
            if (Time.unscaledTime < checkAt) return;
            checkAt = Time.unscaledTime + 2f;
            // Land comes and goes as you travel; a new piece gets the season too. Only the new piece (B2042; user, Jan 1,
            // 2027: "Was unplayable for 30 secs or so then settled down", "Unresponsiveness still not fixed"): every piece
            // that came in used to have the whole world dressed again, which went through every renderer there is, took the
            // drawn style's pictures off all the land and baked all of it again, every two seconds until the last piece
            // around a place was in.
            Season now = Now;
            if (now == shown) { Look.AddLand(now); return; }
            shown = now;
            Look.Apply(now);
        }

        // The sky: RanchClock sets the fog and ambient light every frame from its base colors; this tints
        // them afterward, a little cooler and paler in winter, warmer in summer and fall.
        void LateUpdate()
        {
            if (RanchClock.Instance == null) return;
            Sky(Now, RanchClock.Instance.Daylight);
            Look.Frost(FrostNow(Now, RanchClock.Instance.day, RanchClock.Instance.hour));
        }

        /// <summary>Morning frost on the grass (B437): on clear cold mornings in the last third of fall (about two in
        /// three), white at dawn and melted off by about 9:30 AM. Winter has snow instead.</summary>
        public static float FrostNow(Season s, int day, float hour)
        {
            int inSeason = (day - 1) % DaysPerSeason;
            bool cold = s == Season.Fall && inSeason >= DaysPerSeason * 2 / 3;
            if (!cold) return 0f;
            uint h = (uint)(day + 3301) * 2654435761u; h ^= h >> 15;
            if ((h & 0xff) < 85) return 0f;                              // a cloudy, mild morning: no frost
            if (hour < 4f || hour >= 9.5f) return 0f;
            return hour < 7f ? 1f : 1f - (hour - 7f) / 2.5f;             // melts from 7 AM as the sun comes on it
        }

        /// <summary>Tints this frame's fog and ambient light for the season (after RanchClock has set them).
        /// In winter the snow throws light back up (B436): brighter sky and ground ambient, so snowfields and
        /// shaded slopes read white instead of gray (slopes facing away from the sun got about half the light). Public for the CI stills.</summary>
        public static void Sky(Season s, float day)
        {
            Color tint = FogTint(s);
            RenderSettings.fogColor = Color.Lerp(RenderSettings.fogColor, RenderSettings.fogColor * tint, day);
            RenderSettings.ambientEquatorColor = Color.Lerp(RenderSettings.ambientEquatorColor, RenderSettings.ambientEquatorColor * Color.Lerp(Color.white, tint, 0.6f), day);
            // Once every terrain takes the fill light (B789) the old boost blew the snow out (about 228 of 255 on
            // the far hill), so it steps down: 0.2 of a stop and a smaller bounce. Until then the old values stay.
            bool lit = GroundTakesFill();
            SnowVolume().weight = s == Season.Winter ? day : 0f;
            snowExposure.postExposure.Override(lit ? 0.05f : 0.4f);          // 0.2 until the sun itself grew stronger (B2314)
            if (s != Season.Winter) return;
            float outside = day * (1f - Mathf.Clamp01(Ranch.RanchClock.Indoor));          // a room has its own light (B2151)
            // Far snow (B687): the haze is the sky's mid blue, so distant white hills sank to a flat blue-gray. Over snow
            // the haze is lit from below too: paler and nearly white, with a little blue left for distance.
            RenderSettings.fogColor = Color.Lerp(RenderSettings.fogColor, Color.Lerp(RenderSettings.fogColor, WinterHaze, 0.6f), day);
            RenderSettings.ambientSkyColor = Color.Lerp(RenderSettings.ambientSkyColor, RenderSettings.ambientSkyColor * (lit ? 1.18f : 1.55f), outside);
            RenderSettings.ambientEquatorColor = Color.Lerp(RenderSettings.ambientEquatorColor, RenderSettings.ambientEquatorColor * (lit ? 1.15f : 1.35f), outside);
            RenderSettings.ambientGroundColor = Color.Lerp(RenderSettings.ambientGroundColor, Color.Lerp(RenderSettings.ambientGroundColor, new Color(0.82f, 0.84f, 0.9f), lit ? 0.5f : 0.7f), outside);
        }

        const string FillKeyword = "_TERRAIN_INSTANCED_PERPIXEL_NORMAL";
        static float fillCheckAt = -1f;
        static bool fillLit;

        /// <summary>True when every active terrain's material has the per-pixel normal keyword, without which URP
        /// terrain takes no ambient light (B754, B789). Checked every few seconds; terrains without a material
        /// template don't count.</summary>
        static bool GroundTakesFill()
        {
            float now = Application.isPlaying ? Time.unscaledTime : fillCheckAt + 10f;
            if (now < fillCheckAt) return fillLit;
            fillCheckAt = now + 3f;
            bool any = false, all = true;
            foreach (var t in Terrain.activeTerrains)
            {
                var m = t != null ? t.materialTemplate : null;
                if (m == null) continue;
                any = true;
                if (!m.IsKeywordEnabled(FillKeyword)) { all = false; break; }
            }
            fillLit = any && all;
            return fillLit;
        }

        static Volume snowVolume;
        static ColorAdjustments snowExposure;

        /// <summary>Winter's brighter exposure (B436): snow under a low winter sun rendered mid-gray (about 150 of 255),
        /// so a global volume opens the exposure by 0.4 of a stop while snow lies (0.2 once the terrain takes the fill light, B789). Priority 1: above the ranch
        /// grading (0), below the drawn style's own volume (5), which sets its own exposure.</summary>
        static Volume SnowVolume()
        {
            if (snowVolume != null) return snowVolume;
            var profile = ScriptableObject.CreateInstance<VolumeProfile>();
            profile.hideFlags = HideFlags.DontSave;
            var color = profile.Add<ColorAdjustments>(false);
            color.postExposure.Override(0.4f);
            snowExposure = color;
            var go = new GameObject("Snow Light Volume") { hideFlags = HideFlags.DontSave };
            snowVolume = go.AddComponent<Volume>();
            snowVolume.isGlobal = true;
            snowVolume.priority = 1f;
            snowVolume.weight = 0f;
            snowVolume.sharedProfile = profile;
            return snowVolume;
        }

        /// <summary>The color distant snow fades toward by day in winter (B687): white with a little blue.</summary>
        static readonly Color WinterHaze = new Color(0.88f, 0.92f, 0.98f);

        static Color FogTint(Season s) =>
            s == Season.Summer ? new Color(1.03f, 1.0f, 0.93f) :
            s == Season.Fall ? new Color(1.04f, 0.97f, 0.88f) :
            s == Season.Winter ? new Color(1.02f, 1.04f, 1.08f) : Color.white;   // pale, bright winter haze

        /// <summary>
        /// The season's tints on the shared tree, grass and ground materials. Runs in the player and, for the
        /// CI stills, in the editor, where Restore() must be called before the build is made.
        /// </summary>
        public static class Look
        {
            static readonly int BaseMap = Shader.PropertyToID("_BaseMap");
            static readonly int BaseColor = Shader.PropertyToID("_BaseColor");
            static readonly int FallGreen = Shader.PropertyToID("_WorldFallGreen");

            class MatKeep { public Texture map; public Color color; }
            static readonly Dictionary<Material, MatKeep> mats = new Dictionary<Material, MatKeep>();
            static readonly Dictionary<TerrainLayer, Texture2D> layers = new Dictionary<TerrainLayer, Texture2D>();
            static readonly Dictionary<TerrainLayer, Vector4> remaps = new Dictionary<TerrainLayer, Vector4>();
            /// <summary>Ground-cover heights as loaded (min and max per prototype), so winter can lower them.</summary>
            static readonly Dictionary<TerrainData, Vector2[]> heights = new Dictionary<TerrainData, Vector2[]>();
            const float DriftHeight = 0.75f;      // at 0.45 the tufts, 8 times as wide as tall, were flat wedges on the snow (build 3766)
            static Texture autumnLeaves;
            /// <summary>The world's own autumn-leaf materials: in winter they take the snow-dusted winter leaves too.</summary>
            static readonly List<Material> autumn = new List<Material>();

            /// <summary>Leaf cards of the broadleaf trees (shared by the ranch and the world).</summary>
            static bool IsLeaf(string n) => n.StartsWith("leaf_cards") || IsBloom(n);
            /// <summary>The flowering bushes by the porch (ShrubBloom). Their sheet is laid out like the trees', so they turn and go
            /// bare with them (B2344): they stood in full green leaf with pink flowers in the snow (build 3769). In spring and summer they
            /// keep their own flowers.</summary>
            static bool IsBloom(string n) => n.StartsWith("bloom_cards");
            /// <summary>A leaf material's own color under this season's picture. The city's street trees ("leaf_cards_street",
            /// <see cref="StreetLeafTint"/>) take their duller green only with green leaves: fall gold, blossom and snow keep their own colors.</summary>
            static Color LeafOwn(Material m, Color own, bool green) =>
                green || !m.name.StartsWith("leaf_cards_street") ? own : new Color(own.r / StreetLeafTint.r, own.g / StreetLeafTint.g, own.b / StreetLeafTint.b, own.a);
            /// <summary>Roof materials that get a snowy copy in winter (B436): roof_slate, roof_metal, roof_rust,
            /// roof_slate_worn. Null for anything else.</summary>
            static string RoofKey(string n)
            {
                int cut = n.IndexOf(' ');
                if (cut > 0) n = n.Substring(0, cut);                    // "roof_slate (Instance)"
                return n == "roof_slate" || n == "roof_metal" || n == "roof_rust" || n == "roof_slate_worn" ? n : null;
            }
            static readonly List<Material> roofs = new List<Material>();
            // Grass and flower cards with the season's color as Apply left it, for the morning frost.
            static readonly Dictionary<Material, Color> frostBase = new Dictionary<Material, Color>();
            static float frostShown;
            // Fall's ground and tuft textures, with their frosted copies (make_season_frost.py), for a frosty morning.
            static readonly Dictionary<TerrainLayer, Texture2D> frostGround = new Dictionary<TerrainLayer, Texture2D>();
            static readonly Dictionary<Material, Texture2D> frostTufts = new Dictionary<Material, Texture2D>();
            static readonly Dictionary<string, Texture2D> frostTex = new Dictionary<string, Texture2D>();
            static bool frosted;
            static bool IsAutumnLeaf(string n) => n.StartsWith("leaf_autumn");
            /// <summary>The world's far-tree billboards (one atlas for every kind, Tools/world/build_world_art.py).</summary>
            static bool IsImpostor(string n) => n.StartsWith("impostor");
            static readonly List<Material> impostors = new List<Material>();
            // The solid middle of a broadleaf crown (B1984, build 3748 season-horse-winter): it stayed summer green under
            // fall gold and showed as bright green blobs through the thin winter leaves. In this look the seasons turn
            // it; in the bright look Style.StyleLook colors the cores itself (TurnCores) and asks CoreOwn for a core's
            // own color, so the two never stack.
            static bool IsCore(string n) => n.StartsWith("canopy_core") && !n.Contains("autumn");
            static readonly List<Material> cores = new List<Material>();
            static readonly Dictionary<Material, Color> coreOwn = new Dictionary<Material, Color>();
            static readonly Color FallCore = new Color(0.36f, 0.21f, 0.06f), WinterCore = new Color(0.26f, 0.21f, 0.16f, 0f);     // clear in winter: Ranch/Leaf drops it and the sky shows through the twigs
            static int coreSeason = -1;
            // The rundown ranch's tall weeds (weeds_dry: the tuft cards in a straw tint) are scene objects, so the
            // ground cover's season pass never saw them: two clumps of summer green stood in the snow (same still).
            static bool IsWeeds(string n) => n.StartsWith("weeds_dry");
            static readonly Color SpringTuft = new Color(0.98f, 0.99f, 1.08f), SummerTuft = new Color(1f, 0.93f, 1.03f);
            static readonly List<Material> weeds = new List<Material>();
            /// <summary>The city's lot gardens (B2157, CityLifeBuild.LotGardens): their lawn, hedges, and hedge and flower cards.</summary>
            static bool IsGarden(string n) => n.StartsWith("Garden_Lawn") || n.StartsWith("Garden_Leaves") || n.StartsWith("Garden_Hedge") || n.StartsWith("Garden_Far");
            static readonly List<Material> gardens = new List<Material>();

            /// <summary>A crown core's own color from before the seasons turned it, if they have (for Style.StyleLook).</summary>
            public static bool CoreOwn(Material m, out Color own) => coreOwn.TryGetValue(m, out own);

            /// <summary>Gives the crown cores the color of the season last applied: brown under fall leaves, gone
            /// behind winter's thin ones, their own otherwise. Does nothing while the bright look is on, which colors
            /// them itself; Style.StyleLook calls this when it hands them back.</summary>
            public static void Cores()
            {
                if (Style.StyleLook.On) return;
                foreach (var m in cores)
                {
                    if (m == null || !m.HasProperty(BaseColor)) continue;
                    if (!coreOwn.TryGetValue(m, out var own)) coreOwn[m] = own = m.GetColor(BaseColor);
                    m.SetColor(BaseColor, coreSeason == (int)Season.Fall ? FallCore : coreSeason == (int)Season.Winter ? WinterCore : own);
                }
            }

            // Tree by tree (B437): one shared leaf material made every broadleaf tree the same color, so a fall
            // wood read as one gold wall and spring blossom as faint specks. In fall a share of the trees take
            // scarlet or late-green leaves, and in spring some trees are in full blossom: ranch trees by a hash of
            // where they stand, world trees by kind (a terrain draws every tree of a kind from one prefab).
            enum Variant { None, Red, Late, Blossom, Rust }
            /// <summary>Renderers given a variant, with the materials they had (put back by Restore).</summary>
            static readonly Dictionary<Renderer, Material[]> swapped = new Dictionary<Renderer, Material[]>();
            static readonly Dictionary<(Material, Variant), Material> variantMats = new Dictionary<(Material, Variant), Material>();
            static int variantSeason = -1;
            /// <summary>Winter is the season last dressed (for the CI stills, which have no clock).</summary>
            public static bool Snowy => variantSeason == (int)Season.Winter;

            static Variant ForTree(Season s, Vector3 p)
            {
                uint h = (uint)Mathf.FloorToInt(p.x * 0.37f) * 73856093u ^ (uint)Mathf.FloorToInt(p.z * 0.37f) * 19349663u;
                h ^= h >> 13; h *= 0x5bd1e995u; h ^= h >> 15;
                float u = (h % 1000u) / 1000f;
                if (s == Season.Fall) return u < 0.2f ? Variant.Red : u < 0.4f ? Variant.Rust : u < 0.6f ? Variant.Late : Variant.None;
                if (s == Season.Spring) return u < 0.38f ? Variant.Blossom : Variant.None;
                return Variant.None;
            }

            /// <summary>World tree kinds (build_world_art.KINDS), matched to the far-tree atlas copies of
            /// bake_far_trees.py: TreeA turns scarlet, TreeFarA rust, TreeC late green, the rest gold; TreeB and
            /// TreeFarB blossom in spring.</summary>
            static Variant ForKind(Season s, string kind)
            {
                if (s == Season.Fall) return kind == "TreeA" ? Variant.Red : kind == "TreeFarA" ? Variant.Rust : kind == "TreeC" ? Variant.Late : Variant.None;
                if (s == Season.Spring) return kind == "TreeB" || kind == "TreeFarB" ? Variant.Blossom : Variant.None;
                return Variant.None;
            }

            /// <summary>The gold leaves turned rust, so a fall wood runs from scarlet over rust to gold and green instead of red beside
            /// yellow (B1984, season-overlook-fall). bake_far_trees.py has the same color for the far pictures.</summary>
            static readonly Color RustTint = new Color(0.95f, 0.72f, 0.58f);

            const string VariantMark = "leafvar_";
            /// <summary>Whether a material is a season's copy of a tree's leaves (for Style.StyleLook).</summary>
            public static bool IsVariant(string n) => n.StartsWith(VariantMark, System.StringComparison.Ordinal);
            /// <summary>The name of the leaves such a copy was made of; any other name as it is.</summary>
            public static string LeafName(string n)
            {
                if (!IsVariant(n)) return n;
                int cut = n.IndexOf('_', VariantMark.Length);
                return cut < 0 ? n : n.Substring(cut + 1);
            }

            /// <summary>After the bright look hands the leaves back: a copy made while it was on still had its shader.</summary>
            public static void VariantsFollow()
            {
                foreach (var key in new List<(Material, Variant)>(variantMats.Keys))
                    if (key.Item1 != null && variantMats[key] != null) VariantOf(key.Item1, key.Item2);
            }

            static Material VariantOf(Material leaf, Variant v)
            {
                if (!variantMats.TryGetValue((leaf, v), out var m) || m == null)
                {
                    m = new Material(leaf) { name = VariantMark + v + "_" + leaf.name, hideFlags = HideFlags.DontSave };
                    variantMats[(leaf, v)] = m;
                }
                else
                {
                    if (m.shader != leaf.shader) m.shader = leaf.shader;
                    m.CopyPropertiesFromMaterial(leaf);
                }
                var tex = Resources.Load<Texture2D>(v == Variant.Red ? "Seasons/leaf_fall_red_atlas" : v == Variant.Late ? "Seasons/leaf_fall_late_atlas" :
                                                    v == Variant.Rust ? "Seasons/world_leaf_autumn_atlas" : "Seasons/leaf_blossom_atlas");
                if (tex != null && m.HasProperty(BaseMap)) m.SetTexture(BaseMap, tex);
                if (m.HasProperty(BaseColor) && mats.TryGetValue(leaf, out var k))
                    m.SetColor(BaseColor, LeafOwn(leaf, k.color, v == Variant.Late) * (v == Variant.Rust ? RustTint : Color.white));
                return m;
            }

            /// <summary>Gives one renderer's leaf slots the variant, keeping what it had.</summary>
            static bool Swap(Renderer r, Variant v)
            {
                if (r == null || v == Variant.None) return false;
                var shared = r.sharedMaterials;
                bool any = false;
                for (int i = 0; i < shared.Length; i++)
                {
                    var m = shared[i];
                    if (m == null || !IsLeaf(m.name) || !mats.ContainsKey(m) || (v == Variant.Blossom && IsBloom(m.name))) continue;
                    if (!any && !swapped.ContainsKey(r)) swapped[r] = (Material[])shared.Clone();
                    shared[i] = VariantOf(m, v);
                    any = true;
                }
                if (any) r.sharedMaterials = shared;
                return any;
            }

            /// <summary>Puts every swapped renderer back on its own materials.</summary>
            static void Unswap()
            {
                foreach (var kv in swapped)
                    if (kv.Key != null) kv.Key.sharedMaterials = kv.Value;
                bool prefabs = swapped.Count > 0;
                swapped.Clear();
                if (prefabs)
                    foreach (var t in Terrain.activeTerrains)
                        if (t != null && t.terrainData != null) t.terrainData.RefreshPrototypes();
            }

            static void ApplyVariants(Season s, bool added)
            {
                if (s != Season.Fall && s != Season.Spring) return;
                bool kinds = false;
                foreach (var td in fresh)
                {
                    if (td == null) continue;
                    foreach (var tp in td.treePrototypes)
                    {
                        if (tp.prefab == null) continue;
                        var v = ForKind(s, tp.prefab.name);
                        if (v == Variant.None) continue;
                        foreach (var r in tp.prefab.GetComponentsInChildren<Renderer>(true))
                            if (!swapped.ContainsKey(r)) kinds |= Swap(r, v);
                    }
                }
                if (kinds)
                    foreach (var td in fresh) if (td != null) td.RefreshPrototypes();
                if (added) return;
                // The ranch's own trees are scene objects: each by where it stands.
                foreach (var r in FindObjectsByType<MeshRenderer>(FindObjectsInactive.Include, FindObjectsSortMode.None))
                    if (!swapped.ContainsKey(r)) Swap(r, ForTree(s, r.transform.position));
            }
            /// <summary>The seasonal copy of a grass layer's ground texture (Tools/seasons/make_season_ground.py), by
            /// layer name: the ranch's "Layer_grass", "Layer_dry" and "Layer_path" (fall and winter), the world's "grass", "meadow" and "forest", and its "rock" (winter only, B687).
            /// Paths, fields, sand and snow keep theirs. Null for other layers.</summary>
            static string GroundKey(string n)
            {
                n = n.ToLowerInvariant();
                if (n == "layer_grass") return "ranch_grass";
                if (n == "layer_dry") return "ranch_dry";
                if (n == "layer_path") return "ranch_path";           // fall: blown leaves (B1984); winter: patchy old snow (B436)
                if (n == "grass" || n == "meadow" || n == "forest" || n == "field") return "world_" + n;   // field: B436
                if (n == "rock") return "world_rock";                 // winter only: snow in the rock's hollows (B687)
                return null;
            }

            static void Keep(Material m)
            {
                if (m == null || mats.ContainsKey(m)) return;
                mats[m] = new MatKeep
                {
                    map = m.HasProperty(BaseMap) ? m.GetTexture(BaseMap) : null,
                    color = m.HasProperty(BaseColor) ? m.GetColor(BaseColor) : Color.white,
                };
            }

            // The land, tree and grass kinds, materials and ground layers that already carry the season (B2042). Land is let go
            // of by Forget when it streams out, so these never keep a piece in memory.
            static readonly HashSet<TerrainData> seenLand = new HashSet<TerrainData>();
            static readonly HashSet<GameObject> seenKinds = new HashSet<GameObject>();
            static readonly HashSet<Material> seen = new HashSet<Material>();
            static readonly HashSet<TerrainLayer> seenLayers = new HashSet<TerrainLayer>();
            static readonly List<TerrainData> fresh = new List<TerrainData>();          // the pieces being dressed now
            static readonly List<Terrain> land = new List<Terrain>();

            /// <summary>A piece of land that is about to be let go of: nothing here holds on to it, and its ground cover has its
            /// own heights again, so it can come back and be dressed afresh.</summary>
            public static void Forget(TerrainData td)
            {
                if (ReferenceEquals(td, null)) return;
                if (td != null && heights.ContainsKey(td)) SetDrift(td, false);
                heights.Remove(td);
                seenLand.Remove(td);
            }

            /// <summary>Gives the season to land that has come in since the last look, and to nothing else.</summary>
            public static void AddLand(Season s)
            {
                Terrain.GetActiveTerrains(land);
                bool any = false;
                foreach (var t in land)
                    if (t != null && t.terrainData != null && !seenLand.Contains(t.terrainData)) { any = true; break; }
                if (any) Dress(s, true);
            }

            static void Gather(bool added, out List<Material> leaves, out List<Material> grass, out List<Material> flowers, out List<TerrainLayer> ground)
            {
                var lv = new List<Material>(); var gr = new List<Material>(); var fl = new List<Material>();
                leaves = lv; grass = gr; flowers = fl; ground = new List<TerrainLayer>();
                fresh.Clear();
                if (!added)
                {
                    roofs.Clear();
                    autumn.Clear();
                    impostors.Clear();
                    cores.Clear();
                    weeds.Clear();
                    gardens.Clear();
                    seenLand.Clear(); seenKinds.Clear(); seen.Clear(); seenLayers.Clear();
                }
                void FromObject(GameObject go, bool detail, string protoName)
                {
                    if (go == null || !seenKinds.Add(go)) return;
                    foreach (var r in go.GetComponentsInChildren<Renderer>(true))
                        foreach (var m in r.sharedMaterials)
                        {
                            if (m == null || !seen.Add(m)) continue;
                            string n = m.name;
                            if (IsAutumnLeaf(n) && autumnLeaves == null && m.HasProperty(BaseMap))
                                autumnLeaves = mats.TryGetValue(m, out var k) ? k.map : m.GetTexture(BaseMap);
                            if (IsAutumnLeaf(n)) { Keep(m); autumn.Add(m); }
                            if (IsImpostor(n)) { Keep(m); impostors.Add(m); }
                            if (IsCore(n)) cores.Add(m);
                            if (IsLeaf(n)) { Keep(m); lv.Add(m); }
                            else if (detail && !n.StartsWith("ground_stones"))          // stones keep their color all year
                            {
                                Keep(m);
                                string p = protoName.ToLowerInvariant();
                                if (p.Contains("flower") || n.ToLowerInvariant().Contains("flower")) fl.Add(m);
                                else gr.Add(m);
                            }
                        }
                }
                Terrain.GetActiveTerrains(land);
                foreach (var t in land)
                {
                    var td = t != null ? t.terrainData : null;
                    if (td == null || !seenLand.Add(td)) continue;
                    fresh.Add(td);
                    foreach (var tp in td.treePrototypes) FromObject(tp.prefab, false, "");
                    foreach (var dp in td.detailPrototypes)
                        if (dp.usePrototypeMesh) FromObject(dp.prototype, true, dp.prototype != null ? dp.prototype.name : "");
                    foreach (var l in td.terrainLayers)
                    {
                        if (l == null || !seenLayers.Add(l) || GroundKey(l.name) == null) continue;
                        if (!layers.ContainsKey(l)) layers[l] = l.diffuseTexture;
                        ground.Add(l);
                    }
                }
                if (added) return;
                // The ranch's own trees are scene objects, not terrain trees. Switched-off ones too (places far away), so
                // this one look when the season turns is enough. It reads each renderer's list without making a copy.
                foreach (var r in FindObjectsByType<MeshRenderer>(FindObjectsInactive.Include, FindObjectsSortMode.None))
                {
                    r.GetSharedMaterials(slots);
                    foreach (var m in slots)
                    {
                        if (m == null || !seen.Add(m)) continue;
                        if (IsAutumnLeaf(m.name) && autumnLeaves == null && m.HasProperty(BaseMap)) autumnLeaves = m.GetTexture(BaseMap);
                        if (IsAutumnLeaf(m.name)) { Keep(m); autumn.Add(m); }
                        if (IsLeaf(m.name)) { Keep(m); leaves.Add(m); }
                        if (IsCore(m.name)) cores.Add(m);
                        if (IsWeeds(m.name)) { Keep(m); weeds.Add(m); }
                        if (IsGarden(m.name)) { Keep(m); gardens.Add(m); }
                        if (RoofKey(m.name) != null) { Keep(m); roofs.Add(m); }
                    }
                }
                slots.Clear();
            }
            static readonly List<Material> slots = new List<Material>();

            /// <summary>The whole world takes the season: at the start, when the season turns, and for the stills.</summary>
            public static void Apply(Season s) => Dress(s, false);

            // added: only what came in since the last time.
            static void Dress(Season s, bool added)
            {
                // Last season's tree-by-tree leaves come off first. Same season (a land tile streamed in): they
                // stay, so the terrains don't rebuild their trees on every tile.
                if (variantSeason != (int)s) { Unswap(); variantSeason = (int)s; }
                int roofs0 = added ? roofs.Count : 0, autumn0 = added ? autumn.Count : 0, far0 = added ? impostors.Count : 0;
                int cores0 = added ? cores.Count : 0;
                Gather(added, out var leaves, out var grass, out var flowers, out var ground);
                if (!added) foreach (var kept in swapped.Values)         // leaf materials now only on swapped renderers
                    foreach (var m in kept)
                        if (m != null && IsLeaf(m.name) && mats.ContainsKey(m) && !leaves.Contains(m)) leaves.Add(m);
                // Roofs: snow lies on them in winter (B436).
                for (int i = roofs0; i < roofs.Count; i++)
                {
                    var m = roofs[i];
                    var k = mats[m];
                    var snowy = s == Season.Winter ? Resources.Load<Texture2D>("Seasons/" + RoofKey(m.name) + "_winter") : null;
                    if (m.HasProperty(BaseMap)) m.SetTexture(BaseMap, snowy != null ? snowy : k.map);
                    if (m.HasProperty(BaseColor)) m.SetColor(BaseColor, snowy != null ? Color.white : k.color);
                }
                // Leaves: the green atlas in spring and summer; the world's own autumn atlas (gold and rust) in
                // fall; in winter a thinned copy of it, dead brown and dusted with snow (B436), as oaks hold their
                // dry leaves. The world's own autumn trees take the winter leaves too.
                Texture winterLeaves = s == Season.Winter ? Resources.Load<Texture2D>("Seasons/leaf_winter_atlas") : null;
                // Spring (B437): the green leaves with clusters of white and pale pink blossom on some boughs.
                Texture springLeaves = s == Season.Spring ? Resources.Load<Texture2D>("Seasons/leaf_spring_atlas") : null;
                // The gold and rust leaves used to be borrowed from the world's own orange trees. Those are green outside
                // fall now like every other tree (B1984: an orange tree in a spring wood), so the picture is loaded here.
                // Only while it is needed: fall (winter has its own leaves), and let go of again in spring.
                if (s == Season.Spring || s == Season.Summer) autumnLeaves = null;
                else if (autumnLeaves == null && (s == Season.Fall || winterLeaves == null))
                    autumnLeaves = Resources.Load<Texture2D>("Seasons/world_leaf_autumn_atlas");
                foreach (var m in leaves)
                {
                    var k = mats[m];
                    bool turned = (s == Season.Fall || s == Season.Winter) && autumnLeaves != null;
                    bool snowy = winterLeaves != null;
                    if (IsBloom(m.name) && (s == Season.Spring || s == Season.Summer))
                    {
                        if (m.HasProperty(BaseMap)) m.SetTexture(BaseMap, k.map);
                        if (m.HasProperty(BaseColor)) m.SetColor(BaseColor, k.color);
                        continue;
                    }
                    if (m.HasProperty(BaseMap)) m.SetTexture(BaseMap, snowy ? winterLeaves : turned ? autumnLeaves : springLeaves != null ? springLeaves : k.map);
                    Color c = s == Season.Spring ? (springLeaves != null ? Color.white : new Color(1.06f, 1.16f, 0.8f)) :     // the picture holds the young leaves' color (blossom_leaves.py); without it, a fresh lime
                              s == Season.Summer ? new Color(0.94f, 0.96f, 0.82f) :
                              s == Season.Fall ? (turned ? Color.white : new Color(1.15f, 0.82f, 0.45f)) :
                              s == Season.Winter ? (snowy ? Color.white : turned ? new Color(0.62f, 0.5f, 0.42f) : new Color(0.7f, 0.58f, 0.42f)) :
                              Color.white;
                    if (m.HasProperty(BaseColor)) m.SetColor(BaseColor, LeafOwn(m, k.color, s == Season.Spring || s == Season.Summer) * c);
                }
                for (int i = autumn0; i < autumn.Count; i++)
                    if (autumn[i] is Material m && m != null && m.HasProperty(BaseMap) && mats.TryGetValue(m, out var ak))
                        m.SetTexture(BaseMap, winterLeaves != null ? winterLeaves : ak.map);
                coreSeason = (int)s;
                if (!added || cores.Count > cores0) Cores();
                ApplyVariants(s, added);
                // Far trees (B437): the billboards take a copy of their atlas recolored kind by kind to match the
                // near trees (make_season_trees.py); summer keeps the original.
                Texture farTrees = s != Season.Summer ? Resources.Load<Texture2D>("Seasons/world_impostor_" + s.ToString().ToLowerInvariant() + "_atlas") : null;
                for (int i = far0; i < impostors.Count; i++)
                    if (impostors[i] is Material m && m != null && m.HasProperty(BaseMap) && mats.TryGetValue(m, out var ik))
                        m.SetTexture(BaseMap, farTrees != null ? farTrees : ik.map);
                // Ground cover: the lawn, tall grass and wildflower tufts share one card atlas. In fall and winter it
                // takes a seasonal copy (tawny grass and faded flowers; then dormant tan grass with no flowers at
                // all), so the tint below only trims it. A multiply alone can't turn green blades tan.
                Texture2D tufts = null;
                if (s == Season.Fall || s == Season.Winter)
                    tufts = Resources.Load<Texture2D>("Seasons/ground_tuft_" + s.ToString().ToLowerInvariant() + "_atlas");
                foreach (var m in grass)
                {
                    if (m.name == "field_grain")                          // wheat: green in spring, ripe in summer
                    {
                        if (m.HasProperty(BaseColor)) m.SetColor(BaseColor, mats[m].color * (s == Season.Spring ? new Color(0.72f, 0.95f, 0.62f) : Color.white));
                        continue;
                    }
                    if (m.name == "wood_fern")                            // sword ferns stay green all year, duller once the cold comes
                    {
                        if (m.HasProperty(BaseColor)) m.SetColor(BaseColor, mats[m].color * (s == Season.Fall ? new Color(0.98f, 0.92f, 0.78f) : s == Season.Winter ? new Color(0.80f, 0.80f, 0.74f) : Color.white));
                        continue;
                    }
                    if (m.name == "meadow_seed_grass")                    // grass in flower (B1984): green, ripe, then dry stalks with their heads on
                    {
                        var dry = s == Season.Fall || s == Season.Winter ? Resources.Load<Texture2D>("Seasons/meadow_seed_fall_atlas") : null;
                        if (m.HasProperty(BaseMap)) m.SetTexture(BaseMap, dry != null ? dry : mats[m].map);
                        Color tone = s == Season.Spring ? new Color(0.84f, 1.0f, 0.74f) : s == Season.Winter ? new Color(0.92f, 0.93f, 0.96f) : Color.white;
                        if (m.HasProperty(BaseColor)) { m.SetColor(BaseColor, mats[m].color * tone); frostBase[m] = mats[m].color * tone; }
                        continue;
                    }
                    bool swap = tufts != null && m.name.ToLowerInvariant().Contains("tuft") && m.HasProperty(BaseMap);
                    if (m.name.ToLowerInvariant().Contains("tuft") && m.HasProperty(BaseMap)) m.SetTexture(BaseMap, swap ? tufts : mats[m].map);
                    if (swap && s == Season.Fall) frostTufts[m] = tufts;
                    // Close to the blades' own green, as the ground under them is (B2167): with stronger tints the grass near the
                    // player was neon lime in spring and mustard in summer, and natural green where the blades stop.
                    Color c = s == Season.Spring ? SpringTuft : s == Season.Summer ? SummerTuft :
                              s == Season.Fall ? (swap ? Color.white : new Color(1.08f, 0.9f, 0.66f)) :
                              s == Season.Winter ? (swap ? new Color(0.92f, 0.93f, 0.96f) : new Color(0.9f, 0.74f, 0.54f)) : Color.white;
                    if (m.HasProperty(BaseColor)) { m.SetColor(BaseColor, mats[m].color * c); frostBase[m] = mats[m].color * c; }
                }
                Shader.SetGlobalFloat(FallGreen, s == Season.Fall ? 1f : 0f);                  // green patches left in the straw (WorldTerrainFar.hlsl)
                World.WorldGrass.SetGrain(s == Season.Spring || s == Season.Summer);          // cut before fall (B1984)
                foreach (var m in flowers)
                {
                    // Spent flowers: seed heads in fall, dry stalks in winter.
                    Color c = s == Season.Fall ? new Color(0.82f, 0.66f, 0.46f) :
                              s == Season.Winter ? new Color(0.5f, 0.42f, 0.33f) : Color.white;
                    if (m.HasProperty(BaseColor)) { m.SetColor(BaseColor, mats[m].color * c); frostBase[m] = mats[m].color * c; }
                }
                if (!added) foreach (var m in weeds)                     // scene objects only: never with new land
                {
                    // the tall weeds follow the ground cover: the season's tuft cards in fall and winter, in its colors
                    if (m == null || !mats.TryGetValue(m, out var wk)) continue;
                    if (m.HasProperty(BaseMap)) m.SetTexture(BaseMap, tufts != null ? tufts : wk.map);
                    if (m.HasProperty(BaseColor))
                        m.SetColor(BaseColor, tufts == null ? wk.color * (!m.name.StartsWith("weeds_dry_turf") ? new Color(0.95f, 0.97f, 1.3f) :      // straw, not mustard
                                                                          s == Season.Spring ? SpringTuft : SummerTuft) : s == Season.Winter ? new Color(0.92f, 0.93f, 0.96f) : Color.white);
                }
                if (!added) foreach (var m in gardens)                   // the park grass's own season copies; fall flowers, then dry stalks and snow
                {
                    if (m == null || !mats.TryGetValue(m, out var gk) || !m.HasProperty(BaseMap)) continue;
                    string part = m.name.StartsWith("Garden_Far") ? "city_far_green_" + s.ToString().ToLowerInvariant() + "_atlas"      // gardens and street trees far off in the city (B2194)
                                : m.name.StartsWith("Garden_Lawn") ? (s == Season.Spring ? null : "world_grass_" + s.ToString().ToLowerInvariant())
                                : m.name.StartsWith("Garden_Hedge") ? (s == Season.Winter ? "garden_hedge_winter" : null)
                                : s == Season.Fall || s == Season.Winter ? "garden_leaf_" + s.ToString().ToLowerInvariant() + "_atlas" : null;
                    var t = part != null ? Resources.Load<Texture2D>("Seasons/" + part) : null;
                    m.SetTexture(BaseMap, t != null ? t : gk.map);
                }
                // New grass or ground under a frosty morning: the rime is laid again over everything. Else it stays as it is.
                if (!added || grass.Count > 0 || flowers.Count > 0 || ground.Count > 0) { frostShown = 0f; frosted = false; }
                if (s != Season.Fall) { frostGround.Clear(); frostTufts.Clear(); }
                // Ground: URP's terrain shader ignores the layer's diffuse remap, so the grass layers take a
                // seasonal copy of their texture in fall and winter (loaded only then): tawny in fall, snow over
                // dry straw in winter (B436), with the grass clumps sunk to half height in the drifts.
                foreach (var l in ground)
                {
                    Texture2D t = null;
                    if (s != Season.Spring)              // summer: sun-dried copy; fall: tawny with fallen leaves
                        t = Resources.Load<Texture2D>("Seasons/" + GroundKey(l.name) + "_" + s.ToString().ToLowerInvariant());
                    l.diffuseTexture = t != null ? t : layers[l];
                    if (s == Season.Fall && t != null) frostGround[l] = t;
                    // The ranch tints its path layer tan (B789); the snowy winter copy has that tint baked into its
                    // dirt, so the snow patches on it stay white.
                    if (GroundKey(l.name) == "ranch_path")
                    {
                        if (!remaps.ContainsKey(l)) remaps[l] = l.diffuseRemapMax;
                        l.diffuseRemapMax = t != null ? Vector4.one : remaps[l];
                    }
                }
                // Far ground is drawn from each tile's base map, which has to be baked again to match. A piece that came in with
                // ground already dressed bakes its own from that the first time it is drawn.
                if (ground.Count > 0)
                    foreach (var td in fresh) if (td != null) td.SetBaseMapDirty();
                Shader.SetGlobalFloat("_WorldStubble", s == Season.Winter ? 1f : 0f);       // dry grass past the last tuft (B2309)
                // Winter (B436): ground cover sinks into the snow by a quarter of its height, so a grass edge beside a path
                // reads as a low drift rather than a white wall.
                foreach (var td in fresh) if (td != null) SetDrift(td, s == Season.Winter);
                fresh.Clear(); land.Clear();
            }

            static void SetDrift(TerrainData td, bool on)
            {
                var protos = td.detailPrototypes;
                if (protos == null || protos.Length == 0) return;
                if (!heights.TryGetValue(td, out var keep) || keep.Length != protos.Length)
                {
                    if (!on) return;                                     // never lowered: nothing to put back
                    keep = new Vector2[protos.Length];
                    for (int i = 0; i < protos.Length; i++) keep[i] = new Vector2(protos[i].minHeight, protos[i].maxHeight);
                    heights[td] = keep;
                }
                float k = on ? DriftHeight : 1f;
                bool changed = false;
                for (int i = 0; i < protos.Length; i++)
                {
                    float lo = keep[i].x * k, hi = keep[i].y * k;
                    if (Mathf.Approximately(protos[i].minHeight, lo) && Mathf.Approximately(protos[i].maxHeight, hi)) continue;
                    protos[i].minHeight = lo; protos[i].maxHeight = hi; changed = true;
                }
                if (changed) td.detailPrototypes = protos;
            }

            /// <summary>White hoarfrost on the grass and flower cards, 0 (none) to 1 (full), over the season's own color.
            /// Cheap: only touches the materials when the amount moves by a step.</summary>
            public static void Frost(float k)
            {
                k = Mathf.Round(Mathf.Clamp01(k) * 20f) / 20f;
                if (Mathf.Approximately(k, frostShown)) return;
                frostShown = k;
                // The rime itself: the grass and ground take their frosted copies while the frost is thick, and back
                // as it melts (a multiply alone can't whiten a blade).
                bool on = k >= 0.35f;
                if (on != frosted)
                {
                    frosted = on;
                    foreach (var kv in frostTufts)
                        if (kv.Key != null) kv.Key.SetTexture(BaseMap, on ? FrostCopy("ground_tuft_frost_atlas", kv.Value) : kv.Value);
                    foreach (var kv in frostGround)
                        if (kv.Key != null) kv.Key.diffuseTexture = on ? FrostCopy(GroundKey(kv.Key.name) + "_frost", kv.Value) : kv.Value;
                    if (frostGround.Count > 0)
                        foreach (var t in Terrain.activeTerrains)
                            if (t != null && t.terrainData != null) t.terrainData.SetBaseMapDirty();
                }
                // and a pale cast over the cards that fades as the sun comes on them
                var rime = new Color(1.04f, 1.06f, 1.1f, 1f);
                foreach (var kv in frostBase)
                {
                    if (kv.Key == null) continue;
                    var c = Color.Lerp(kv.Value, kv.Value * rime, k);
                    c.a = kv.Value.a;
                    kv.Key.SetColor(BaseColor, c);
                }
            }

            static Texture2D FrostCopy(string name, Texture2D fallback)
            {
                if (!frostTex.TryGetValue(name, out var t)) frostTex[name] = t = Resources.Load<Texture2D>("Seasons/" + name);
                return t != null ? t : fallback;
            }

            /// <summary>Puts every material and layer back as it was loaded.</summary>
            public static void Restore()
            {
                Unswap();
                variantSeason = -1;
                Shader.SetGlobalFloat(FallGreen, 0f);
                seenLand.Clear(); seenKinds.Clear(); seen.Clear(); seenLayers.Clear();
                foreach (var kv in variantMats)
                    if (kv.Value != null) Object.DestroyImmediate(kv.Value);
                variantMats.Clear();
                foreach (var kv in mats)
                {
                    if (kv.Key == null) continue;
                    if (kv.Key.HasProperty(BaseMap)) kv.Key.SetTexture(BaseMap, kv.Value.map);
                    if (kv.Key.HasProperty(BaseColor)) kv.Key.SetColor(BaseColor, kv.Value.color);
                }
                foreach (var kv in layers)
                    if (kv.Key != null && kv.Value != null) kv.Key.diffuseTexture = kv.Value;
                foreach (var kv in remaps)
                    if (kv.Key != null) kv.Key.diffuseRemapMax = kv.Value;
                remaps.Clear();
                if (layers.Count > 0)
                    foreach (var t in Terrain.activeTerrains)
                        if (t != null && t.terrainData != null) t.terrainData.SetBaseMapDirty();
                foreach (var kv in heights)
                    if (kv.Key != null) SetDrift(kv.Key, false);
                heights.Clear();
                mats.Clear();
                coreSeason = -1;
                Cores();                                     // their own color again (unless the bright look has them)
                cores.Clear();
                coreOwn.Clear();
                weeds.Clear();
                gardens.Clear();
                frostBase.Clear();
                frostShown = 0f;
                frostGround.Clear(); frostTufts.Clear(); frosted = false;
                layers.Clear();
                autumnLeaves = null;
            }
        }
    }
}
