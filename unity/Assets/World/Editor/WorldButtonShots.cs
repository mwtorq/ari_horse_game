using UnityEditor;

namespace World.EditorTools
{
    /// <summary>
    /// HUD stills of the world's evening buttons, "Stay the night" and "Camp here" (B758), on every phone and tablet
    /// size the HUD stills cover: hud-evening-DEVICE.png. The buttons draw from their own OnGUI in the scene while
    /// WorldPanels.StillShow is on.
    /// </summary>
    static class WorldButtonShots
    {
        [InitializeOnLoadMethod]
        static void Register()
        {
            HorseChapter.UiLook.EditorTools.HudShots.Panels.Add(("evening", show => World.WorldPanels.StillShow = show));
            // the whole world map with every place found: names step aside for each other instead of vanishing
            HorseChapter.UiLook.EditorTools.HudShots.Panels.Add(("worldmap", show => World.WorldMap.StillShow(show)));
        }
    }
}
