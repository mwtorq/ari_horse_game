using Ranch;
using UnityEngine;

namespace Backlog
{
    /// <summary>
    /// The stall auto-care machine (backlog B265; older ask D4 "Stall auto-care machine at Mark's, level 3, 225
    /// coins"). Bought at Mark's Equipment from level 3, it stands in the food room: a feed hopper with an auger
    /// through the wall to a feeder pan in every stall, and a water tank feeding a drinking bowl in each. Every horse
    /// of yours standing in its own stall is kept fed and watered. It does not groom or muck out.
    /// </summary>
    public partial class BarnChores
    {
        public const string AutoCareItem = "autocare";
        float careAt;
        bool careShown;

        void StartAutoCare() { ShowAutoCare(RanchWallet.Count(AutoCareItem) > 0); careAt = Time.time + 2f; }

        void ShowAutoCare(bool on)
        {
            careShown = on;
            if (gear.machine != null) gear.machine.SetActive(on);
            if (gear.stallUnits != null) foreach (var u in gear.stallUnits) if (u != null) u.SetActive(on);
        }

        void UpdateAutoCare()
        {
            if (Time.time < careAt) return;
            careAt = Time.time + 6f;
            bool owned = RanchWallet.Count(AutoCareItem) > 0;
            if (owned != careShown)
            {
                ShowAutoCare(owned);
                if (owned) Say("The auto-care machine is set up in the food room. Horses in their stalls are fed and watered.");
            }
            if (!owned) return;
            foreach (var st in gear.stalls)
            {
                var h = HorseIn(st);
                if (h == null || h.Needs == null) continue;
                var n = h.Needs;
                if (n.hunger < 0.6f) n.Feed(0.95f - n.hunger);
                if (n.thirst < 0.6f) n.Drink(0.95f - n.thirst);
            }
        }
    }
}
