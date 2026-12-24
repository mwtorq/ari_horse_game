using UnityEditor;
using UnityEngine;

namespace Saves.EditorTools
{
    /// <summary>
    /// CI stills that prove a full-screen page leaves no HUD remnants behind it (B1170; user, Dec 24 2026: "Menu page -
    /// diamond and circle still appear", "Make sure no such remnants appear anywhere in game"), through the HUD stills
    /// (HorseChapter.UiLook.EditorTools.HudShots.Panels): hud-cover-none-DEVICE.png (the play screen with the coin and gem
    /// row, for comparison), hud-cover-menu-DEVICE.png (the menu over it) and hud-cover-map-DEVICE.png (the world map).
    /// The coin row (RanchShop) is added for these stills only. Each covered still logs how many HUD shapes were held
    /// back under the page.
    /// [shots: hud-cover] asks for them.
    /// </summary>
    static class CoverShots
    {
        static GameObject holder;

        [InitializeOnLoadMethod]
        static void Register()
        {
            var panels = HorseChapter.UiLook.EditorTools.HudShots.Panels;
            panels.RemoveAll(p => p.name.StartsWith("cover-"));
            panels.Add(("cover-none", on => Wallet(on)));
            panels.Add(("cover-menu", on => Menu(on)));
            panels.Add(("cover-map", on => Map(on)));
        }

        static GameObject wallet;

        /// <summary>The coins, gems and level row at the top (drawn by RanchShop), with some coins and gems.</summary>
        static void Wallet(bool on)
        {
            if (on && wallet == null)
            {
                wallet = new GameObject("WalletStill");
                wallet.AddComponent<Ranch.RanchShop>();
            }
            else if (!on && wallet != null) { Object.DestroyImmediate(wallet); wallet = null; }
        }

        static void Menu(bool on)
        {
            Wallet(on);
            if (on)
            {
                // No DontSave flag: the stills find OnGUI with FindObjectsByType, which skips such objects.
                if (holder == null) holder = new GameObject("MenuStill");
                var d = holder.GetComponent<SaveDirector>();
                if (d == null) d = holder.AddComponent<SaveDirector>();
                var m = holder.GetComponent<SaveMenu>();
                if (m == null) m = holder.AddComponent<SaveMenu>();
                d.ForStill(true, Object.FindFirstObjectByType<Ranch.RanchPlayer>());
                m.ForStill(true);
            }
            Cover(on, "menu");
            if (!on && holder != null)
            {
                var d = holder.GetComponent<SaveDirector>();
                if (d != null) d.ForStill(false, null);
                Object.DestroyImmediate(holder);
                holder = null;
            }
        }

        static void Map(bool on)
        {
            Wallet(on);
            World.WorldMap.StillShow(on);
            Cover(on, "world map");
        }

        static void Cover(bool on, string page)
        {
            if (on) { Ranch.RanchHud.CountFromNow(); Ranch.RanchHud.CoverForStill(true); return; }
            Debug.Log($"[HUD] under the {page}: {Ranch.RanchHud.HeldBack} HUD shapes held back, none drawn");
            Ranch.RanchHud.CoverForStill(false);
        }
    }
}
