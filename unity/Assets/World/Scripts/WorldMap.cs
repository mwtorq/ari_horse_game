using System;
using UnityEngine;

namespace World
{
    /// <summary>
    /// The player's world map: a painted map of the whole world under cloud that clears where the player has been.
    /// Place names show once their spot is uncovered; the sea city shows only after it has been entered (B151).
    /// The HUD (ranch thread) opens it with <see cref="Toggle"/>; while <see cref="IsOpen"/> the game should not
    /// read movement input. What is uncovered is kept through Ranch.RanchStore when it is there (per profile).
    /// </summary>
    public class WorldMap : MonoBehaviour
    {
        [Serializable] public class Place { public string name; public float x, z; public bool hidden; }

        public Texture2D map;                      // north up, covers [-half, half] on x and z
        public float half = 3900f;
        public Place[] places = new Place[0];
        public float revealRadius = 260f;          // cleared around the player as they travel
        public float startRadius = 430f;           // cleared around the ranch at the start
        public float nearSpan = 2400f;             // width of the zoomed view (m)

        public const int Cells = 64;               // fog grid; one cell is about 122 m
        const string Key = "world_map_fog_", FoundKey = "world_map_found_sea_city";

        public static bool IsOpen { get; private set; }
        /// <summary>True when the scene has a map to show (the HUD draws its Map button only then).</summary>
        public static bool Available => Find() != null && instance.map != null;
        static WorldMap instance;

        public static void Open() { if (Find() != null) { IsOpen = true; instance.whole = false; } }
        public static void Close() { IsOpen = false; if (instance != null) instance.Save(); }
        public static void Toggle() { if (IsOpen) Close(); else Open(); }

        static WorldMap Find()
        {
            if (instance == null) instance = FindFirstObjectByType<WorldMap>();
            return instance;
        }

        readonly bool[] seen = new bool[Cells * Cells];
        Texture2D fog, dot, pixel;
        Color32[] fogPixels;
        bool fogDirty, dirtySave, whole, foundSeaCity, loaded;
        float nextScan;
        GUIStyle title, label, button;

        // Save hooks: Ranch.RanchStore by reflection (other assembly, set per profile), else PlayerPrefs.
        Func<string, int, int> getInt = (k, d) => PlayerPrefs.GetInt(k, d);
        Action<string, int> setInt = (k, v) => PlayerPrefs.SetInt(k, v);

        void Awake()
        {
            instance = this;
            IsOpen = false;
        }

        void Load()
        {
            loaded = true;
            try
            {
                foreach (var asm in AppDomain.CurrentDomain.GetAssemblies())
                {
                    var t = asm.GetType("Ranch.RanchStore");
                    if (t == null) continue;
                    var g = t.GetField("GetInt")?.GetValue(null) as Func<string, int, int>;
                    var s = t.GetField("SetInt")?.GetValue(null) as Action<string, int>;
                    if (g != null && s != null) { getInt = g; setInt = s; }
                    break;
                }
            }
            catch (Exception) { }
            for (int w = 0; w < (Cells * Cells + 29) / 30; w++)
            {
                int bits = getInt(Key + w, 0);
                for (int b = 0; b < 30; b++)
                {
                    int i = w * 30 + b;
                    if (i < seen.Length) seen[i] = (bits & (1 << b)) != 0;
                }
            }
            foundSeaCity = getInt(FoundKey, 0) != 0;
            Reveal(Vector3.zero, startRadius);

            fog = new Texture2D(Cells, Cells, TextureFormat.RGBA32, false) { wrapMode = TextureWrapMode.Clamp, filterMode = FilterMode.Bilinear };
            fogPixels = new Color32[Cells * Cells];
            fogDirty = true;
            pixel = new Texture2D(1, 1, TextureFormat.RGBA32, false);
            pixel.SetPixel(0, 0, Color.white);
            pixel.Apply();
            const int D = 32;
            dot = new Texture2D(D, D, TextureFormat.RGBA32, false) { filterMode = FilterMode.Bilinear };
            for (int y = 0; y < D; y++)
                for (int x = 0; x < D; x++)
                {
                    // an arrowhead pointing up (north) with a white rim
                    float u = (x + 0.5f) / D * 2f - 1f, v = (y + 0.5f) / D * 2f - 1f;
                    float w = Mathf.Lerp(0.78f, 0.0f, Mathf.InverseLerp(-0.75f, 0.9f, v));
                    float inside = v > -0.75f && v < 0.9f ? w - Mathf.Abs(u) : -1f;
                    var c = inside > 0.16f ? new Color(0.86f, 0.16f, 0.12f, 1f) : inside > 0f ? Color.white : new Color(1f, 1f, 1f, 0f);
                    dot.SetPixel(x, y, c);
                }
            dot.Apply();
        }

        void Save()
        {
            if (!dirtySave) return;
            dirtySave = false;
            for (int w = 0; w < (Cells * Cells + 29) / 30; w++)
            {
                int bits = 0;
                for (int b = 0; b < 30; b++)
                {
                    int i = w * 30 + b;
                    if (i < seen.Length && seen[i]) bits |= 1 << b;
                }
                setInt(Key + w, bits);
            }
            setInt(FoundKey, foundSeaCity ? 1 : 0);
        }

        void OnApplicationPause(bool paused) { if (paused) Save(); }
        void OnDestroy() { Save(); if (instance == this) { instance = null; IsOpen = false; } }

        static Transform Viewer()
        {
            var cam = Camera.main;
            return cam != null ? cam.transform : null;
        }

        void Update()
        {
            if (!loaded) Load();
            if (Time.unscaledTime < nextScan) return;
            nextScan = Time.unscaledTime + 0.5f;
            var v = Viewer();
            if (v == null) return;
            Reveal(v.position, revealRadius);
            if (!foundSeaCity && WorldSea.InMerCity(v.position)) { foundSeaCity = true; dirtySave = true; }
        }

        void Reveal(Vector3 p, float radius)
        {
            float cell = 2f * half / Cells;
            int cx = Mathf.FloorToInt((p.x + half) / cell), cz = Mathf.FloorToInt((p.z + half) / cell);
            int r = Mathf.CeilToInt(radius / cell);
            for (int z = cz - r; z <= cz + r; z++)
                for (int x = cx - r; x <= cx + r; x++)
                {
                    if (x < 0 || z < 0 || x >= Cells || z >= Cells) continue;
                    float dx = (x + 0.5f) * cell - half - p.x, dz = (z + 0.5f) * cell - half - p.z;
                    if (dx * dx + dz * dz > radius * radius) continue;
                    int i = z * Cells + x;
                    if (seen[i]) continue;
                    seen[i] = true;
                    fogDirty = true;
                    dirtySave = true;
                }
        }

        bool Seen(float x, float z)
        {
            float cell = 2f * half / Cells;
            int cx = Mathf.FloorToInt((x + half) / cell), cz = Mathf.FloorToInt((z + half) / cell);
            return cx >= 0 && cz >= 0 && cx < Cells && cz < Cells && seen[cz * Cells + cx];
        }

        void OnGUI()
        {
            if (!IsOpen || !loaded || map == null) return;
            GUI.depth = -50;                                      // above the HUD
            if (fogDirty)
            {
                // texture row 0 is the bottom = south, the same as cell row 0
                var cloud = new Color32(226, 222, 208, 255);
                for (int i = 0; i < fogPixels.Length; i++) { cloud.a = (byte)(seen[i] ? 0 : 255); fogPixels[i] = cloud; }
                fog.SetPixels32(fogPixels);
                fog.Apply();
                fogDirty = false;
            }
            if (title == null)
            {
                title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleLeft, fontStyle = FontStyle.Bold };
                label = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = false };
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter };
            }
            float sw = Screen.width, sh = Screen.height;
            var safe = Screen.safeArea;
            var area = new Rect(safe.x, sh - safe.yMax, safe.width, safe.height);      // GUI space has y down
            float u = Mathf.Max(14f, sh / 26f);
            title.fontSize = Mathf.RoundToInt(u * 1.1f);
            label.fontSize = Mathf.RoundToInt(u * 0.62f);
            button.fontSize = Mathf.RoundToInt(u);

            GUI.color = new Color(0.07f, 0.09f, 0.08f, 0.94f);
            GUI.DrawTexture(new Rect(0, 0, sw, sh), pixel);
            GUI.color = Color.white;

            float bar = u * 2.6f;
            float side = Mathf.Min(area.width, area.height - bar - u * 0.4f);
            var box = new Rect(area.x + (area.width - side) / 2f, area.y + bar, side, side);

            // the part of the world on screen: everything, or a square around the viewer
            var v = Viewer();
            Vector3 vp = v != null ? v.position : Vector3.zero;
            float span = whole ? 2f * half : Mathf.Min(nearSpan, 2f * half);
            float x0 = whole ? -half : Mathf.Clamp(vp.x - span / 2f, -half, half - span);
            float z0 = whole ? -half : Mathf.Clamp(vp.z - span / 2f, -half, half - span);
            var uv = new Rect((x0 + half) / (2f * half), (z0 + half) / (2f * half), span / (2f * half), span / (2f * half));
            GUI.DrawTextureWithTexCoords(box, map, uv);
            GUI.DrawTextureWithTexCoords(box, fog, uv);

            Vector2 ToScreen(float x, float z) =>
                new Vector2(box.x + (x - x0) / span * box.width, box.y + (1f - (z - z0) / span) * box.height);

            foreach (var p in places)
            {
                if (p.hidden ? !foundSeaCity : !Seen(p.x, p.z)) continue;
                if (p.x < x0 || p.x > x0 + span || p.z < z0 || p.z > z0 + span) continue;
                var s = ToScreen(p.x, p.z);
                float d = u * 0.22f;
                GUI.color = new Color(0f, 0f, 0f, 0.85f);
                GUI.DrawTexture(new Rect(s.x - d - 1f, s.y - d - 1f, 2f * d + 2f, 2f * d + 2f), pixel);
                GUI.color = new Color(1f, 0.92f, 0.55f, 1f);
                GUI.DrawTexture(new Rect(s.x - d, s.y - d, 2f * d, 2f * d), pixel);
                var r = new Rect(s.x - u * 6f, s.y + d, u * 12f, u * 0.9f);
                GUI.color = new Color(0f, 0f, 0f, 0.8f);
                GUI.Label(new Rect(r.x + 1.5f, r.y + 1.5f, r.width, r.height), p.name, label);
                GUI.color = Color.white;
                GUI.Label(r, p.name, label);
            }

            if (v != null && vp.x >= x0 && vp.x <= x0 + span && vp.z >= z0 && vp.z <= z0 + span)
            {
                var s = ToScreen(vp.x, vp.z);
                float d = u * 0.75f;
                var m = GUI.matrix;
                GUIUtility.RotateAroundPivot(v.eulerAngles.y, s);
                GUI.color = Color.white;
                GUI.DrawTexture(new Rect(s.x - d, s.y - d, 2f * d, 2f * d), dot);     // texture's top (v = 1) is the arrow tip
                GUI.matrix = m;
            }

            GUI.color = Color.white;
            GUI.Label(new Rect(box.x, area.y + u * 0.2f, box.width * 0.5f, bar - u * 0.4f), "World Map", title);
            float bw = u * 6.2f, bh = bar - u * 0.6f;
            if (GUI.Button(new Rect(box.xMax - bw, area.y + u * 0.3f, bw, bh), "Close", button)) Close();
            if (GUI.Button(new Rect(box.xMax - 2f * bw - u * 0.4f, area.y + u * 0.3f, bw, bh), whole ? "Nearby" : "Whole world", button))
                whole = !whole;
        }
    }
}
