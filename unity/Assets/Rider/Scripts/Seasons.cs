using System.Collections.Generic;
using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace Rider
{
    /// <summary>
    /// The year (backlog B78): four seasons of seven game days each, and every new game starts on the first
    /// day of spring. The clock reads "Spring, day 3  7:40 AM". Each season changes the land the way a real
    /// ranch year does: fresh green in spring, a warmer, sun-dried green in summer, gold and rust leaves with
    /// tawny grass in fall, and dormant tan grass with bare-looking brown leaves in winter. It only retints
    /// materials and terrain layers that are already loaded, so it costs no memory (3 GB iPad, B233).
    /// Puts itself on the player when the ranch scene loads.
    /// </summary>
    public class Seasons : MonoBehaviour
    {
        public enum Season { Spring, Summer, Fall, Winter }
        public const int DaysPerSeason = 7;

        public static Seasons Instance { get; private set; }

        /// <summary>The season of a game day (day 1 is the first day of spring).</summary>
        public static Season Of(int day) => (Season)(((Mathf.Max(1, day) - 1) / DaysPerSeason) % 4);
        public static int DayOfSeason(int day) => (Mathf.Max(1, day) - 1) % DaysPerSeason + 1;
        public static string Name(Season s) => s.ToString();
        public static Season Now => RanchClock.Instance != null ? Of(RanchClock.Instance.day) : Season.Spring;

        /// <summary>"Spring, day 3": RanchClock shows this in place of "Day 3".</summary>
        public static string DayName(int day) => $"{Name(Of(day))}, day {DayOfSeason(day)}";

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
        }

        Season shown = (Season)(-1);
        float checkAt;
        int tilesSeen = -1;

        void Awake() { Instance = this; }

        void OnDestroy()
        {
            if (Instance == this) Instance = null;
            Look.Restore();       // the editor must never keep a season on the saved materials
        }

        void Update()
        {
            if (Time.unscaledTime < checkAt) return;
            checkAt = Time.unscaledTime + 2f;
            // World grass tiles grow and release as you travel; a new tile gets the season too.
            int tiles = Terrain.activeTerrains.Length;
            Season now = Now;
            if (now == shown && tiles == tilesSeen) return;
            shown = now;
            tilesSeen = tiles;
            Look.Apply(now);
        }

        // The sky: RanchClock sets the fog and ambient light every frame from its base colors; this tints
        // them afterward, a little cooler and paler in winter, warmer in summer and fall.
        void LateUpdate()
        {
            if (RanchClock.Instance == null) return;
            Color tint = FogTint(Now);
            float day = RanchClock.Instance.Daylight;
            RenderSettings.fogColor = Color.Lerp(RenderSettings.fogColor, RenderSettings.fogColor * tint, day);
            RenderSettings.ambientEquatorColor = Color.Lerp(RenderSettings.ambientEquatorColor, RenderSettings.ambientEquatorColor * Color.Lerp(Color.white, tint, 0.6f), day);
        }

        static Color FogTint(Season s) =>
            s == Season.Summer ? new Color(1.03f, 1.0f, 0.93f) :
            s == Season.Fall ? new Color(1.04f, 0.97f, 0.88f) :
            s == Season.Winter ? new Color(0.97f, 1.0f, 1.06f) : Color.white;

        /// <summary>
        /// The season's tints on the shared tree, grass and ground materials. Runs in the player and, for the
        /// CI stills, in the editor, where Restore() must be called before the build is made.
        /// </summary>
        public static class Look
        {
            static readonly int BaseMap = Shader.PropertyToID("_BaseMap");
            static readonly int BaseColor = Shader.PropertyToID("_BaseColor");

            class MatKeep { public Texture map; public Color color; }
            static readonly Dictionary<Material, MatKeep> mats = new Dictionary<Material, MatKeep>();
            static readonly Dictionary<TerrainLayer, Vector4> layers = new Dictionary<TerrainLayer, Vector4>();
            static Texture autumnLeaves;

            /// <summary>Leaf cards of the broadleaf trees (shared by the ranch and the world).</summary>
            static bool IsLeaf(string n) => n.StartsWith("leaf_cards");
            static bool IsAutumnLeaf(string n) => n.StartsWith("leaf_autumn");
            /// <summary>Grass layers of the ground. Paths, fields of dirt, sand, rock and snow keep their color.</summary>
            static bool IsGrassLayer(string n)
            {
                n = n.ToLowerInvariant();
                return n.Contains("grass") || n.Contains("meadow") || n.Contains("forest");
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

            static void Gather(out List<Material> leaves, out List<Material> grass, out List<Material> flowers, out List<TerrainLayer> ground)
            {
                var lv = new List<Material>(); var gr = new List<Material>(); var fl = new List<Material>();
                leaves = lv; grass = gr; flowers = fl; ground = new List<TerrainLayer>();
                var seen = new HashSet<Material>();
                void FromObject(GameObject go, bool detail, string protoName)
                {
                    if (go == null) return;
                    foreach (var r in go.GetComponentsInChildren<Renderer>(true))
                        foreach (var m in r.sharedMaterials)
                        {
                            if (m == null || !seen.Add(m)) continue;
                            string n = m.name;
                            if (IsAutumnLeaf(n) && autumnLeaves == null && m.HasProperty(BaseMap))
                                autumnLeaves = mats.TryGetValue(m, out var k) ? k.map : m.GetTexture(BaseMap);
                            if (IsLeaf(n)) { Keep(m); lv.Add(m); }
                            else if (detail)
                            {
                                Keep(m);
                                string p = protoName.ToLowerInvariant();
                                if (p.Contains("flower") || n.ToLowerInvariant().Contains("flower")) fl.Add(m);
                                else gr.Add(m);
                            }
                        }
                }
                foreach (var t in Terrain.activeTerrains)
                {
                    var td = t != null ? t.terrainData : null;
                    if (td == null) continue;
                    foreach (var tp in td.treePrototypes) FromObject(tp.prefab, false, "");
                    foreach (var dp in td.detailPrototypes)
                        if (dp.usePrototypeMesh) FromObject(dp.prototype, true, dp.prototype != null ? dp.prototype.name : "");
                    foreach (var l in td.terrainLayers)
                    {
                        if (l == null || !IsGrassLayer(l.name)) continue;
                        if (!layers.ContainsKey(l)) layers[l] = l.diffuseRemapMax;
                        if (!ground.Contains(l)) ground.Add(l);
                    }
                }
                // The ranch's own trees are scene objects, not terrain trees.
                foreach (var r in FindObjectsByType<MeshRenderer>(FindObjectsSortMode.None))
                    foreach (var m in r.sharedMaterials)
                    {
                        if (m == null || !seen.Add(m)) continue;
                        if (IsAutumnLeaf(m.name) && autumnLeaves == null && m.HasProperty(BaseMap)) autumnLeaves = m.GetTexture(BaseMap);
                        if (IsLeaf(m.name)) { Keep(m); leaves.Add(m); }
                    }
            }

            public static void Apply(Season s)
            {
                Gather(out var leaves, out var grass, out var flowers, out var ground);
                // Leaves: the green atlas in spring and summer; the world's own autumn atlas (gold and rust) in
                // fall; the same atlas darkened to dead brown in winter, as oaks hold their dry leaves.
                foreach (var m in leaves)
                {
                    var k = mats[m];
                    bool turned = (s == Season.Fall || s == Season.Winter) && autumnLeaves != null;
                    if (m.HasProperty(BaseMap)) m.SetTexture(BaseMap, turned ? autumnLeaves : k.map);
                    Color c = s == Season.Summer ? new Color(0.96f, 0.98f, 0.86f) :
                              s == Season.Fall ? (turned ? Color.white : new Color(1.15f, 0.82f, 0.45f)) :
                              s == Season.Winter ? (turned ? new Color(0.62f, 0.5f, 0.42f) : new Color(0.7f, 0.58f, 0.42f)) :
                              Color.white;
                    if (m.HasProperty(BaseColor)) m.SetColor(BaseColor, k.color * c);
                }
                foreach (var m in grass)
                {
                    Color c = s == Season.Summer ? new Color(1.02f, 0.98f, 0.84f) :
                              s == Season.Fall ? new Color(1.08f, 0.9f, 0.66f) :
                              s == Season.Winter ? new Color(0.98f, 0.86f, 0.68f) : Color.white;
                    if (m.HasProperty(BaseColor)) m.SetColor(BaseColor, mats[m].color * c);
                }
                foreach (var m in flowers)
                {
                    Color c = s == Season.Fall ? new Color(0.9f, 0.76f, 0.55f) :
                              s == Season.Winter ? new Color(0.72f, 0.62f, 0.5f) : Color.white;
                    if (m.HasProperty(BaseColor)) m.SetColor(BaseColor, mats[m].color * c);
                }
                // Ground: URP's terrain shader multiplies each layer by its diffuse remap. Dormant grass is
                // tan, not white: no snow on the ranch (snow stays in the tundra).
                foreach (var l in ground)
                {
                    Vector4 b = layers[l];
                    Vector4 c = s == Season.Summer ? new Vector4(1.03f, 0.99f, 0.86f, 1f) :
                                s == Season.Fall ? new Vector4(1.08f, 0.92f, 0.7f, 1f) :
                                s == Season.Winter ? new Vector4(1.02f, 0.9f, 0.74f, 1f) : Vector4.one;
                    l.diffuseRemapMax = Vector4.Scale(b, c);
                }
                // Far ground is drawn from each tile's base map, which has to be baked again to match.
                if (ground.Count > 0)
                    foreach (var t in Terrain.activeTerrains)
                        if (t != null && t.terrainData != null) t.terrainData.SetBaseMapDirty();
            }

            /// <summary>Puts every material and layer back as it was loaded.</summary>
            public static void Restore()
            {
                foreach (var kv in mats)
                {
                    if (kv.Key == null) continue;
                    if (kv.Key.HasProperty(BaseMap)) kv.Key.SetTexture(BaseMap, kv.Value.map);
                    if (kv.Key.HasProperty(BaseColor)) kv.Key.SetColor(BaseColor, kv.Value.color);
                }
                foreach (var kv in layers)
                    if (kv.Key != null) kv.Key.diffuseRemapMax = kv.Value;
                if (layers.Count > 0)
                    foreach (var t in Terrain.activeTerrains)
                        if (t != null && t.terrainData != null) t.terrainData.SetBaseMapDirty();
                mats.Clear();
                layers.Clear();
                autumnLeaves = null;
            }
        }
    }
}
