using System.Reflection;
using UnityEditor;
using UnityEngine;

namespace HorseChapter.UiLook.EditorTools
{
    /// <summary>
    /// CI stills hud-notices-DEVICE.png: the camp's "Good morning!" and the dirty stall's notice at the same moment, as on the
    /// user's iPhone (B1784, Dec 27 2026: "Overlay"). Both must be drawn, one clear of the other, in every check build.
    /// [shots: hud-notices] asks for the stills.
    /// </summary>
    static class NoticeShots
    {
        const string Morning = "Good morning! Spring, day 23  6:30 AM.\nYour horse will want food and water.";
        const string Stall = "Clover's stall is filthy and so is Clover's coat. Muck it out with the wheelbarrow.";

        static GameObject added;

        [InitializeOnLoadMethod]
        static void Register()
        {
            HudShots.Panels.RemoveAll(p => p.name == "notices");
            HudShots.Panels.Add(("notices", Show));
            HudShots.Checks.RemoveAll(c => c.panel == "notices");
            HudShots.Checks.Add(("notices", Bad));
        }

        static void Show(bool on)
        {
            if (added != null) Object.DestroyImmediate(added);
            added = null;
            if (!on) return;
            added = new GameObject("NoticesStill");
            var camp = added.AddComponent<World.WorldCamp>();
            Set(camp, "note", Morning); Set(camp, "noteUntil", float.MaxValue);
            var chores = added.AddComponent<Backlog.BarnChores>();
            Set(chores, "player", Object.FindFirstObjectByType<Ranch.RanchPlayer>());
            Set(chores, "gear", Object.FindFirstObjectByType<Backlog.BarnGearRefs>());
            Set(chores, "said", Stall); Set(chores, "saidUntil", float.MaxValue);
        }

        static void Set(object on, string field, object value)
        {
            var f = on.GetType().GetField(field, BindingFlags.Instance | BindingFlags.NonPublic | BindingFlags.Public);
            if (f == null) throw new System.Exception("no field " + field + " in " + on.GetType().Name);
            f.SetValue(on, value);
        }

        static string Bad()
        {
            if (HudSpace.NoticeAt("Good morning") is not Rect a) return "the \"Good morning!\" notice was not drawn";
            if (HudSpace.NoticeAt("Clover's stall") is not Rect b) return "the dirty stall's notice was not drawn";
            return a.Overlaps(b) ? "the two notices touch" : null;
        }
    }
}
