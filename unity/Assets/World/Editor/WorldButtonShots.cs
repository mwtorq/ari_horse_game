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
        static Rider.MidnightSleep sleepStill;

        [InitializeOnLoadMethod]
        static void Register()
        {
            HorseChapter.UiLook.EditorTools.HudShots.Panels.Add(("evening", show => World.WorldPanels.StillShow = show));
            // in the city there's no camping: the camp button's spot says to find a hotel (B1060)
            HorseChapter.UiLook.EditorTools.HudShots.Panels.Add(("evening-city", show => { World.WorldPanels.StillShow = show; World.WorldCamp.StillCityHint = show; }));
            // Sleep, anywhere on the ranch at bedtime (B1661); the game adds MidnightSleep to the player as it starts,
            // so the still brings its own
            HorseChapter.UiLook.EditorTools.HudShots.Panels.Add(("sleep", show =>
            {
                Rider.MidnightSleep.StillShow = show;
                if (show) sleepStill = new UnityEngine.GameObject("SleepStill").AddComponent<Rider.MidnightSleep>();
                else if (sleepStill != null) UnityEngine.Object.DestroyImmediate(sleepStill.gameObject);
            }));
            // where your horse spends the night at a lodging: tied out free, or stalled (B1412)
            HorseChapter.UiLook.EditorTools.HudShots.Panels.Add(("lodging", show => World.WorldInn.StillChoice = show));
            // the whole world map with every place found: names step aside for each other instead of vanishing
            HorseChapter.UiLook.EditorTools.HudShots.Panels.Add(("worldmap", show => World.WorldMap.StillShow(show)));
            // zoomed in four times on Wild Oaks and the ranch, where the names have room (B1496)
            HorseChapter.UiLook.EditorTools.HudShots.Panels.Add(("worldmap-zoom", show => World.WorldMap.StillShow(show, 4f, 220f, 15f)));
        }
    }
}
