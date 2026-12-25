using System.Collections.Generic;
using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// Three-dot list > Memory (B806): what the device's memory looks like now and the highest the game has reached in
    /// each part of the world, so a play test on the iPad gives real numbers (a screenshot of this page is enough).
    /// The highs are kept between sessions until Reset. Same on iPhone, iPad and Android (Android reads /proc).
    /// </summary>
    public class RanchMemoryPanel : MonoBehaviour
    {
        public const int MenuRow = 12;
        const string Key = "memory_highs_v1";

        bool open;
        float sampleAt, saveAt;
        bool dirty;
        string area = "";
        readonly Dictionary<string, int> highs = new Dictionary<string, int>();
        World.WorldMap map;
        Transform player;
        GUIStyle button, label, left, title;

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]
        static void Begin()
        {
            if (FindFirstObjectByType<RanchMemoryPanel>() != null) return;
            var go = new GameObject("Memory page");
            DontDestroyOnLoad(go);
            go.AddComponent<RanchMemoryPanel>();
        }

        void OnDestroy() { RanchPlayer.ExtraOver -= Over; }

        // A touch on the Memory row or the open page does not move the player.
        bool Over(Vector2 gui) => open || (RanchHud.MenuOpen && RanchHud.MenuSlot(MenuRow).Contains(gui));

        void Awake()
        {
            RanchPlayer.ExtraOver += Over;
            string s = PlayerPrefs.GetString(Key, "");
            foreach (var part in s.Split('|'))
            {
                int eq = part.LastIndexOf('=');
                if (eq <= 0) continue;
                int v;
                if (int.TryParse(part.Substring(eq + 1), out v)) highs[part.Substring(0, eq)] = v;
            }
        }

        void Update()
        {
            if (Time.unscaledTime < sampleAt) return;
            sampleAt = Time.unscaledTime + 3f;
            int foot = RanchMemory.FootprintMb();
            area = Area();
            if (foot > 0 && area.Length > 0)
            {
                int was;
                if (!highs.TryGetValue(area, out was) || foot > was) { highs[area] = foot; dirty = true; }
            }
            if (dirty && Time.unscaledTime > saveAt)
            {
                saveAt = Time.unscaledTime + 30f;
                dirty = false;
                var parts = new List<string>();
                foreach (var kv in highs) parts.Add(kv.Key.Replace("|", " ").Replace("=", " ") + "=" + kv.Value);
                PlayerPrefs.SetString(Key, string.Join("|", parts));
            }
        }

        /// <summary>The nearest named place on the world map within 500 m, else the region around, else "Countryside".</summary>
        string Area()
        {
            if (player == null) { var p = FindFirstObjectByType<RanchPlayer>(); if (p != null) player = p.transform; }
            if (player == null) return "Opening and menus";
            if (map == null) map = FindFirstObjectByType<World.WorldMap>();
            if (map == null || map.places == null) return "Ranch";
            Vector3 at = player.position;
            string best = null, region = null;
            float bestD = 500f, regionR = float.MaxValue;
            foreach (var pl in map.places)
            {
                if (pl == null) continue;
                float dx = pl.x - at.x, dz = pl.z - at.z, d = Mathf.Sqrt(dx * dx + dz * dz);
                if (pl.r > 0f) { if (d < pl.r && pl.r < regionR) { region = pl.Shown; regionR = pl.r; } continue; }
                if (d < bestD) { best = pl.Shown; bestD = d; }
            }
            if (at.y < -5f) return "Under the sea";
            return best ?? region ?? "Countryside";
        }

        void Styles()
        {
            if (button != null) return;
            button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
            label = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.UpperLeft, wordWrap = true };
            left = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleLeft, wordWrap = false };
            title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = false };
        }

        void OnGUI()
        {
            if (RanchHud.Covered) return;
            Styles();
            if (RanchHud.MenuOpen && !open)
            {
                button.fontSize = Mathf.Max(12, RanchHud.FontBase / 38);
                GUI.color = new Color(1f, 1f, 1f, 0.85f);
                if (RanchHud.Button(RanchHud.MenuSlot(MenuRow), "Memory", button)) { open = true; RanchHud.MenuOpen = false; }
                GUI.color = Color.white;
            }
            if (open) DrawPage();
        }

        void DrawPage()
        {
            int f = Mathf.Max(13, RanchHud.FontBase / 32);
            button.fontSize = f; label.fontSize = Mathf.Max(11, Mathf.RoundToInt(f * 0.85f)); left.fontSize = label.fontSize;
            title.fontSize = Mathf.RoundToInt(f * 1.2f);
            float w = RanchHud.PanelWidth(0.5f), u = f * 2.2f;
            float h = Mathf.Min(GameScreen.height * 0.86f, u * (7.3f + Mathf.Min(highs.Count, 10) * 0.55f));
            var p = new Rect((GameScreen.width - w) * 0.5f, (GameScreen.height - h) * 0.5f, w, h);
            GUI.color = new Color(0.08f, 0.06f, 0.05f, 0.86f);
            Ranch.RanchHud.Shape(p, Texture2D.whiteTexture);
            GUI.color = Color.white;
            float pad = f * 0.8f, y = p.y + pad;
            RanchHud.Label(new Rect(p.x, y, w, u), "Memory", title);
            y += u;
            int foot = RanchMemory.FootprintMb(), free = RanchMemory.AvailableMb();
            string now = foot > 0 ? $"In use now: {foot} MB" + (free > 0 ? $", {free} MB more allowed" : "") : "In use now: not readable on this device";
            now += $"\nDevice: {SystemInfo.deviceModel}, {SystemInfo.systemMemorySize} MB" + $"\nHere: {area}";
            now += "\nDetails: " + RanchMemory.Report();
            string kinds = RanchMemory.Kinds();
            if (kinds.Length > 0) now += "\nIn memory: " + kinds;
            now += "\nSound: " + RanchAudio.Report();
            string crash = KeptCrash();
            if (!string.IsNullOrEmpty(crash)) now += "\nLast crash: " + crash;
            float th = label.CalcHeight(new GUIContent(now), w - pad * 2f);
            RanchHud.Label(new Rect(p.x + pad, y, w - pad * 2f, th), now, label);
            y += th + pad * 0.5f;
            RanchHud.Label(new Rect(p.x + pad, y, w - pad * 2f, u * 0.6f), "Highest in each place:", left);
            y += u * 0.6f;
            var list = new List<KeyValuePair<string, int>>(highs);
            list.Sort((a, b) => b.Value.CompareTo(a.Value));
            float bottom = p.yMax - u * 1.2f - pad;
            foreach (var kv in list)
            {
                if (y + u * 0.55f > bottom) break;
                RanchHud.Label(new Rect(p.x + pad * 1.5f, y, w - pad * 3f, u * 0.55f), $"{kv.Value} MB  {kv.Key}", left);
                y += u * 0.55f;
            }
            float bw = (w - pad * 3f) * 0.5f;
            if (RanchHud.Button(new Rect(p.x + pad, p.yMax - u - pad, bw, u), "Reset highs", button)) { highs.Clear(); PlayerPrefs.DeleteKey(Key); }
            if (RanchHud.Button(new Rect(p.x + pad * 2f + bw, p.yMax - u - pad, bw, u), "Close", button)) open = false;
        }

        // The save code's kept crash line (B1140), by reflection like the other links to it.
        static string KeptCrash()
        {
            try { return System.Type.GetType("Saves.Breadcrumb, Assembly-CSharp")?.GetProperty("KeptCrash")?.GetValue(null) as string; }
            catch (System.Exception) { return null; }
        }
    }
}
