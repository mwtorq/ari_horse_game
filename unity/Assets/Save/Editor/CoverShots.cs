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
            // The profiles page with three profiles (B705): every check build draws it, and fails on a split word.
            panels.RemoveAll(p => p.name == "profiles");
            panels.Add(("profiles", on => ProfilesPage(on)));
            var checks = HorseChapter.UiLook.EditorTools.HudShots.Checks;
            checks.RemoveAll(c => c.panel == "profiles");
            checks.Add(("profiles", () => HorseChapter.UiLook.HudSpace.Labeled.ContainsKey("Resume") && HorseChapter.UiLook.HudSpace.Labeled.ContainsKey("Rename") ? null : "the profiles' Resume or Rename button was not drawn"));
            // The cloud pages (B1703): [shots: hud-cloud].
            panels.RemoveAll(p => p.name.StartsWith("cloud-"));
            panels.Add(("cloud-first", on => CloudPage(on, "Welcome", "", null, -1)));
            panels.Add(("cloud-off", on => CloudPage(on, "Cloud", "", null, -1)));
            panels.Add(("cloud-notice", on => CloudPage(on, "CloudNotice", "", null, -1)));
            panels.Add(("cloud-code", on => CloudPage(on, "CloudCode", "", "f4j98K", -1)));
            panels.Add(("cloud-list", on => CloudPage(on, "Cloud", "still", null, -1)));
            panels.Add(("cloud-account", on => CloudPage(on, "CloudAccount", "still", null, -1)));
            panels.Add(("cloud-name", on => CloudPage(on, "CloudName", "still", null, -1)));
            panels.Add(("cloud-choice", on => CloudPage(on, "CloudChoice", "still", null, 3)));
        }

        static void ProfilesPage(bool on)
        {
            Menu(on);
            if (!on) return;
            var made = new System.Collections.Generic.List<ProfileInfo>();
            foreach (var (who, farm, played, coins, xp) in new[] { ("Ari", "Willow Creek", 148500f, 1596, 1077), ("Rider", "Emerald Pasture", 20f, 350, 5), ("Robin", "Emerald Pasture", 3840f, 225, 11) })
                made.Add(new ProfileInfo { id = who, playerName = who, farmName = farm, playSeconds = played, coins = coins, xp = xp, named = true });
            holder.GetComponent<SaveMenu>().ForProfilesStill(made);
        }

        static void CloudPage(bool on, string page, string account, string code, int choice)
        {
            Menu(on);
            if (!on)
            {
                if (cloud != null) { cloud.ForStill(false, null, null, null); Object.DestroyImmediate(cloud.gameObject); cloud = null; }
                return;
            }
            var list = new System.Collections.Generic.List<CloudEntry>
            {
                Entry("Ari", "Emerald Pasture", CloudState.Same, 11400f, 1240, 860, "iPad"),
                Entry("Sam", "Willow Creek", CloudState.DeviceOnly, 5400f, 310, 220, null),
                Entry("Robin", "Cedar Hollow", CloudState.DeviceOnly, 900f, 60, 25, null),
                Entry("Casey", "Maple Ridge", CloudState.BothChanged, 7200f, 540, 400, "iPhone"),
                Entry("Jo", "Clover Hill", CloudState.CloudOnly, 3000f, 150, 90, "PC"),
            };
            if (cloud == null) cloud = new GameObject("CloudStill").AddComponent<Cloud>();
            cloud.ForStill(true, account, account.Length > 0 ? list : null, code);
            holder.GetComponent<SaveMenu>().ForCloudStill(page, choice >= 0 ? list[choice] : null);
        }

        static Cloud cloud;

        static CloudEntry Entry(string who, string farm, CloudState state, float played, int coins, int xp, string device)
        {
            const long at = 1798300000;
            var e = new CloudEntry { id = farm, mark = "1", state = state };
            if (state != CloudState.CloudOnly)
                e.local = new ProfileInfo { id = farm, playerName = who, farmName = farm, playSeconds = played, coins = coins, xp = xp, lastPlayedUtc = at, named = true };
            if (device != null)
                e.card = new CloudCard { id = farm, playerName = who, farmName = farm, playSeconds = played + 1500f, coins = coins + 75, xp = xp + 30, lastPlayedUtc = at + 5000, device = device };
            return e;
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
