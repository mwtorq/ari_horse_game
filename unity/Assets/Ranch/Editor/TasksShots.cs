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
        }

        static void Show(bool on)
        {
            var shop = Object.FindFirstObjectByType<RanchShop>();
            if (shop == null) { Debug.Log("[HUD] tasks still skipped: no RanchShop"); return; }
            var f = typeof(RanchShop).GetField("tasksOpen", BindingFlags.Instance | BindingFlags.NonPublic);
            if (f == null) { Debug.Log("[HUD] tasks still skipped: no tasksOpen field"); return; }
            f.SetValue(shop, on);
        }
    }
}
