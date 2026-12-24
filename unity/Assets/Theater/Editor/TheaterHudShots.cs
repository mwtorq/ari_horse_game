using UnityEditor;
using UnityEngine;

namespace Theater.EditorTools
{
    /// <summary>
    /// CI stills of the Grand Theater's screens (B730 to B738) at iPhone, iPad and Android sizes, through the HUD
    /// stills (HorseChapter.UiLook.EditorTools.HudShots.Panels): hud-theater-page-DEVICE.png (the Theater page),
    /// hud-theater-signup-DEVICE.png (signing up with the stage manager), hud-theater-cue-DEVICE.png (a cue card
    /// with its beat bar) and hud-theater-results-DEVICE.png. [shots: hud-theater] asks for them. A GrandTheater
    /// copy sits in the scene only while a still is taken.
    /// </summary>
    static class TheaterHudShots
    {
        static GameObject holder;

        [InitializeOnLoadMethod]
        static void Register()
        {
            var panels = HorseChapter.UiLook.EditorTools.HudShots.Panels;
            panels.RemoveAll(p => p.name.StartsWith("theater-"));
            panels.Add(("theater-page", on => Show(on, 1)));
            panels.Add(("theater-signup", on => Show(on, 2)));
            panels.Add(("theater-cue", on => Show(on, 3)));
            panels.Add(("theater-results", on => Show(on, 4)));
            panels.Add(("theater-rehearse", on => Show(on, 5)));
            panels.Add(("theater-rehearsal-results", on => Show(on, 6)));
            panels.Add(("theater-keepsake", on => Show(on, 7)));
        }

        static void Show(bool on, int mode)
        {
            if (!on)
            {
                if (holder != null)
                {
                    var old = holder.GetComponent<GrandTheater>();
                    if (old != null) old.ForStill(0);
                    Object.DestroyImmediate(holder);
                }
                holder = null;
                return;
            }
            if (holder == null) holder = new GameObject("TheaterStill");    // no DontSave flag: the stills find OnGUI through FindObjectsByType
            var theater = holder.GetComponent<GrandTheater>();
            if (theater == null) theater = holder.AddComponent<GrandTheater>();
            theater.ForStill(mode);
        }
    }
}
