using Ranch;
using UnityEditor;
using UnityEngine;

namespace Ranch.EditorTools
{
    /// <summary>CI stills of a cross-country round's words on the screen at every device size (B1690), through the HUD
    /// stills: hud-crosscountry-DEVICE.png. [shots: hud-crosscountry] asks for them.</summary>
    static class CrossCountryShots
    {
        static GameObject holder;

        [InitializeOnLoadMethod]
        static void Register()
        {
            var panels = HorseChapter.UiLook.EditorTools.HudShots.Panels;
            panels.RemoveAll(p => p.name == "crosscountry");
            panels.Add(("crosscountry", on =>
            {
                if (holder != null) Object.DestroyImmediate(holder);
                holder = null;
                if (!on) return;
                holder = new GameObject("CrossCountryStill");
                holder.AddComponent<CrossCountry>().ForStill();
            }));
        }
    }
}
