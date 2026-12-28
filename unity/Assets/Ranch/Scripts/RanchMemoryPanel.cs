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
            OpenMenus.Track(this, () => open);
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
            GUI.depth = open ? -14 : 0;                       // an open panel is in front of the HUD, so nothing of it draws over the panel (B1431)
            if (RanchHud.Covered) return;
            Styles();
            if (RanchHud.MenuOpen && !open)
            {
                button.fontSize = Mathf.Max(12, RanchHud.FontBase / 38);
                GUI.color = new Color(1f, 1f, 1f, 0.85f);
                if (RanchHud.Button(RanchHud.MenuSlot(MenuRow), "Memory", button)) { open = true; OpenMenus.FromList(); }
                GUI.color = Color.white;
            }
            if (open) DrawPage();
        }

        Vector2 scroll;

        void DrawPage()
        {
            // Words and buttons at the HUD's own sizes, so the leather buttons keep their round ends (B1448).
            int f = Mathf.Max(16, RanchHud.FontBase / 28);
            button.fontSize = f; label.fontSize = Mathf.Max(11, Mathf.RoundToInt(f * 0.85f)); left.fontSize = label.fontSize;
            title.fontSize = Mathf.RoundToInt(f * 1.2f);
            float w = RanchHud.PanelWidth(0.5f), u = f * 2.2f, pad = f * 0.8f;
            int foot = RanchMemory.FootprintMb(), free = RanchMemory.AvailableMb();
            string now = foot > 0 ? $"In use now: {foot} MB" + (free > 0 ? $", {free} MB more allowed" : "") : "In use now: not readable on this device";
            now = BuildInfo.Label + "\n" + now;          // which download this page is from (B1494)
            now += $"\nDevice: {SystemInfo.deviceModel}, {SystemInfo.systemMemorySize} MB" + $"\nHere: {area}";
            if (!PcPlay.PcInput.On) now += "\nHeat: " + DeviceFit.HeatGuard.Report();          // B1728
            now += "\nDetails: " + RanchMemory.Report();
            string kinds = RanchMemory.Kinds();
            if (kinds.Length > 0) now += "\nIn memory: " + kinds;
            now += "\nSound: " + RanchAudio.Report();
            string opening = PlayerPrefs.GetString(Opening.OpeningStory.ModeKey, "");
            if (opening.Length > 0) now += "\nOpening story: " + opening;      // 3D or painted, and the memory free then (B1697)
            string crash = KeptCrash();
            if (!string.IsNullOrEmpty(crash)) now += "\nLast crash: " + crash;
            var list = new List<KeyValuePair<string, int>>(highs);
            list.Sort((a, b) => b.Value.CompareTo(a.Value));
            float th = label.CalcHeight(new GUIContent(now), w - pad * 2f);
            float bh = Mathf.Max(u, RanchHud.ButtonBase * 0.075f, 48f);
            float bodyH = th + pad * 0.5f + u * 0.6f + list.Count * u * 0.55f;
            // As tall as its words need, up to most of the screen; past that the words scroll with a finger above
            // the buttons, on a solid page, so nothing runs over the buttons or onto the bare game view (B1448).
            float h = Mathf.Min(Mathf.Min(GameScreen.height * 0.86f, RanchHud.SafeHeight * 0.96f), pad + u + bodyH + pad + bh + pad);
            var p = Ranch.RanchHud.Centered(w, h);
            GUI.color = new Color(0.08f, 0.06f, 0.05f, 1f);
            Ranch.RanchHud.Shape(p, Texture2D.whiteTexture);
            GUI.color = Color.white;
            float y = p.y + pad;
            RanchHud.Label(new Rect(p.x, y, w, u), "Memory", title);
            y += u;
            var view = new Rect(p.x + pad, y, w - pad * 2f, Mathf.Max(u, p.yMax - bh - pad * 2f - y));
            scroll = RanchHud.BeginScroll(view, scroll, new Rect(0f, 0f, view.width, bodyH));
            float ly = 0f;
            RanchHud.Label(new Rect(0f, ly, view.width, th), now, label);
            ly += th + pad * 0.5f;
            RanchHud.Label(new Rect(0f, ly, view.width, u * 0.6f), "Highest in each place:", left);
            ly += u * 0.6f;
            foreach (var kv in list)
            {
                RanchHud.Label(new Rect(pad * 0.5f, ly, view.width - pad, u * 0.55f), $"{kv.Value} MB  {kv.Key}", left);
                ly += u * 0.55f;
            }
            RanchHud.EndScroll();
            // Frames a second: Auto, Cooler or Smooth (B1730). A PC has this on its Settings page.
            int cols = PcPlay.PcInput.On ? 2 : 3;
            float bw = (w - pad * (cols + 1)) / cols, by = p.yMax - bh - pad;
            if (RanchHud.Button(new Rect(p.x + pad, by, bw, bh), "Reset highs", button)) { highs.Clear(); PlayerPrefs.DeleteKey(Key); }
            if (cols == 3 && RanchHud.Button(new Rect(p.x + pad * 2f + bw, by, bw, bh), "Frames: " + DeviceFit.HeatGuard.Modes[DeviceFit.HeatGuard.Mode], button)) DeviceFit.HeatGuard.Mode++;
            if (RanchHud.Button(new Rect(p.x + pad * cols + bw * (cols - 1), by, bw, bh), "Close", button)) { open = false; OpenMenus.BackToList(); }
        }

        // The save code's kept crash line (B1400), by reflection like the other links to it.
        static string KeptCrash()
        {
            try { return System.Type.GetType("Saves.Breadcrumb, Assembly-CSharp")?.GetProperty("KeptCrash")?.GetValue(null) as string; }
            catch (System.Exception) { return null; }
        }
    }
}
