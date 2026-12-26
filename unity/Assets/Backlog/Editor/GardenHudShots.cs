using System.Collections.Generic;
using Economy;
using Ranch;
using UnityEditor;
using UnityEngine;

namespace Backlog.EditorTools
{
    /// <summary>
    /// CI stills of Frank's Garden Center list and the garden's seed page (B1508) through the HUD stills:
    /// hud-frank-DEVICE.png (vegetable seeds), hud-frank-starters-, hud-frank-fresh- and hud-seeds-. The HUD check fails
    /// the build on any overlap or cut-off words. [shots: hud-frank,hud-seeds] asks for them.
    /// hud-city-*: the shop screens of the mall's Saddlery, a Lantern District shop, a market stall and the tea room (B1568,
    /// B1595, B1597).
    /// </summary>
    static class GardenHudShots
    {
        static GameObject made;
        static readonly List<string> lent = new List<string>();

        [InitializeOnLoadMethod]
        static void Register()
        {
            var panels = HorseChapter.UiLook.EditorTools.HudShots.Panels;
            panels.RemoveAll(p => p.name.StartsWith("frank") || p.name.StartsWith("city-") || p.name == "seeds");
            panels.Add(("frank", on => Shop(on, "Vegetables")));
            panels.Add(("frank-starters", on => Shop(on, "Starters")));
            panels.Add(("frank-fresh", on => Shop(on, "Fresh food")));
            panels.Add(("city-saddlery", on => Shop(on, "Only at Westgate", "Westgate Saddlery")));
            panels.Add(("city-lanterns", on => Shop(on, null, "Lantern District Lanterns")));
            panels.Add(("city-spices", on => Shop(on, null, "Market Hall Spices")));
            panels.Add(("city-tearoom", on => Shop(on, null, "Hartwell Tea Room")));
            panels.Add(("seeds", on => Seeds(on)));
        }

        static void Clear()
        {
            if (made != null) Object.DestroyImmediate(made);
            made = null;
        }

        static void Shop(bool on, string aisle, string shop = "Frank's Garden Center")
        {
            Clear();
            if (!on) return;
            made = new GameObject("StoreStill");
            made.AddComponent<Store>().ForStill(shop, 0, aisle);
        }

        /// <summary>The seed page needs seeds in the bag: some are lent for the still and taken back after it.</summary>
        static void Seeds(bool on)
        {
            Clear();
            foreach (var id in lent) RanchWallet.Add(id, -1);
            lent.Clear();
            if (!on) return;
            foreach (var id in new[] { "tomato", "strawberry", "sunflower", "sweetpotato", "lavender", "corn", "tulip" }) lent.Add("seed_" + id);
            foreach (var id in new[] { "pepper", "rose", "broccoli", "blueberry", "watermelon" }) lent.Add("start_" + id);
            foreach (var id in lent) RanchWallet.Add(id, 1);
            made = new GameObject("GardenStill");
            made.AddComponent<Garden>().ForStill(true);
        }
    }
}
