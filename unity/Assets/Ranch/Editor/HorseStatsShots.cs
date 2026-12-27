using System.Linq;
using HorseChapter.UiLook;
using HorseChapter.UiLook.EditorTools;
using UnityEditor;
using UnityEngine;

namespace Ranch.EditorTools
{
    /// <summary>
    /// The horse stats on the HUD stills (B1760): by themselves (hud-horse-stats), with the three-dot list open
    /// (hud-horse-stats-list) and with the Bag open (hud-horse-stats-page). Every build checks that the stats and their
    /// Name and Hide buttons are there in the first and gone in the other two.
    /// </summary>
    static class HorseStatsShots
    {
        [InitializeOnLoadMethod]
        static void Add()
        {
            HudShots.Panels.Add(("horse-stats", on => Show(on, false, false)));
            HudShots.Panels.Add(("horse-stats-list", on => Show(on, true, false)));
            HudShots.Panels.Add(("horse-stats-page", on => Show(on, false, true)));
            HudShots.Checks.Add(("horse-stats", () => RanchPlayer.StillStats == null || Drawn("Name") && Drawn("Hide")
                ? HudSpace.Labeled["Hide"].yMax <= RanchHud.HorsePanelBottom ? null : "the Hide button hangs out of the horse stats' panel" : "the horse stats' Name and Hide buttons were not drawn"));
            HudShots.Checks.Add(("horse-stats-list", () => Gone("the three-dot list")));
            HudShots.Checks.Add(("horse-stats-page", () => Gone("an open page")));
        }

        static bool Drawn(string button) => HudSpace.Labeled.ContainsKey(button);

        static string Gone(string under) => Drawn("Name") || Drawn("Hide") ? "the horse stats' Name or Hide button still shows with " + under + " open" : null;

        static Economy.Backpack bag;

        static void Show(bool on, bool list, bool withPage)
        {
            RanchPlayer.StillStats = null;
            RanchHud.MenuOpen = on && list;
            TasksShots.Open(on && withPage, ref bag);
            if (!on) return;
            var horse = Object.FindObjectsByType<RanchHorse>(FindObjectsSortMode.None).FirstOrDefault(h => !h.wild && h.GetComponent<HorseNeeds>() != null);
            if (horse == null || Object.FindFirstObjectByType<RanchPlayer>() == null) { Debug.LogWarning("[HUD] horse stats still: no horse or player in the scene"); return; }
            horse.NeedsForStill();
            RanchPlayer.StillStats = horse;
        }
    }
}
