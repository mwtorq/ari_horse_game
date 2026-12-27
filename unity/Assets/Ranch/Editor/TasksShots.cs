using System.Reflection;
using UnityEditor;
using UnityEngine;

namespace Ranch.EditorTools
{
    /// <summary>
    /// CI stills of the Tasks list (three-dot list, Tasks) through the HUD stills: hud-tasks-DEVICE.png. The HUD check
    /// fails the build when its Close covers a line (B1442; user, Dec 25 2026: "Tasks dialog - Close button overlays
    /// bottom text"). [shots: hud-tasks] asks for them.
    /// </summary>
    static class TasksShots
    {
        [InitializeOnLoadMethod]
        static void Register()
        {
            var panels = HorseChapter.UiLook.EditorTools.HudShots.Panels;
            panels.RemoveAll(p => p.name == "tasks");
            panels.Add(("tasks", on => Show(on)));
            // and the Memory page (B1448: on an Android phone it had no backdrop and clipped buttons)
            panels.RemoveAll(p => p.name == "memory");
            panels.Add(("memory", on => { Open<RanchMemoryPanel>(on, ref memory); Stats(on); if (on) Fill(memory); }));
            // and a tap on each one's Close closes it (B1473: Memory's Close did nothing on iPhone and Android)
            var taps = HorseChapter.UiLook.EditorTools.HudShots.Taps;
            taps.RemoveAll(t => t.panel == "memory" || t.panel == "tasks");
            taps.Add(("memory", "Close", () => IsOpen<RanchMemoryPanel>("open")));
            taps.Add(("tasks", "Close", () => IsOpen<RanchShop>("tasksOpen")));
            // and the Bag (user, Dec 25 2026: "fix for close on Bag page still coming?")
            panels.RemoveAll(p => p.name == "bag");
            panels.Add(("bag", on => Open<Economy.Backpack>(on, ref bag)));
            taps.RemoveAll(t => t.panel == "bag");
            taps.Add(("bag", "Close", () => IsOpen<Economy.Backpack>("open")));
            // and the farm stand (user, Dec 25 2026: "farm stand, too?"); it draws only with the player beside it
            panels.RemoveAll(p => p.name == "farmstand");
            panels.Add(("farmstand", on =>
            {
                Open<Economy.FarmStandUI>(on, ref stand);
                var c = Object.FindFirstObjectByType<Economy.FarmStandUI>();
                var f = typeof(Economy.FarmStandUI).GetField("near", BindingFlags.Instance | BindingFlags.NonPublic);
                if (c != null && f != null) f.SetValue(c, on);
            }));
            taps.RemoveAll(t => t.panel == "farmstand");
            taps.Add(("farmstand", "Close", () => IsOpen<Economy.FarmStandUI>("open")));
        }

        static RanchMemoryPanel memory;
        static RanchShop stats;

        // The coins, gems and level at the top of the screen, as in the game, so the still shows whether the open page
        // hides them (user, Dec 25 2026: "Memory page still has circle and diamond from stats").
        static void Stats(bool on)
        {
            if (!on) { if (stats != null) Object.DestroyImmediate(stats.gameObject); stats = null; return; }
            if (Object.FindFirstObjectByType<RanchShop>() == null) stats = new GameObject("StatsStill").AddComponent<RanchShop>();
        }

        static Economy.Backpack bag;
        static Economy.FarmStandUI stand;

        // A long list of places, as after days of play, so the page is tall enough to reach the stats at the top.
        static void Fill(RanchMemoryPanel page)
        {
            var f = typeof(RanchMemoryPanel).GetField("highs", BindingFlags.Instance | BindingFlags.NonPublic);
            if (page == null || f == null || !(f.GetValue(page) is System.Collections.Generic.Dictionary<string, int> highs)) return;
            for (int i = 1; i <= 40; i++) highs["Sample place " + i] = 2300 - i * 15;
        }

        static bool IsOpen<T>(string field) where T : MonoBehaviour
        {
            var c = Object.FindFirstObjectByType<T>();
            if (c == null) throw new System.Exception("no " + typeof(T).Name);
            var f = typeof(T).GetField(field, BindingFlags.Instance | BindingFlags.NonPublic);
            if (f == null) throw new System.Exception("no field " + field);
            return (bool)f.GetValue(c);
        }

        internal static void Open<T>(bool on, ref T added) where T : MonoBehaviour
        {
            if (!on) { if (added != null) Object.DestroyImmediate(added.gameObject); added = null; }
            var c = Object.FindFirstObjectByType<T>();
            if (c == null && on) { c = new GameObject("PanelStill").AddComponent<T>(); added = c; }
            if (c == null) return;
            var f = typeof(T).GetField("open", BindingFlags.Instance | BindingFlags.NonPublic);
            if (f != null) f.SetValue(c, on);
        }

        static void Show(bool on)
        {
            var shop = Object.FindFirstObjectByType<RanchShop>();
            if (!on && added != null) { Object.DestroyImmediate(added.gameObject); added = null; return; }
            if (shop == null && on)
            {
                // The shops script is added when the game starts; the still adds one of its own for the shot.
                shop = new GameObject("TasksStill").AddComponent<RanchShop>();
                added = shop;
            }
            if (shop == null) return;
            var f = typeof(RanchShop).GetField("tasksOpen", BindingFlags.Instance | BindingFlags.NonPublic);
            if (f == null) { Debug.Log("[HUD] tasks still skipped: no tasksOpen field"); return; }
            f.SetValue(shop, on);
        }

        static RanchShop added;
    }
}
