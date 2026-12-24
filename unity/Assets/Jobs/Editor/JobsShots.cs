using UnityEditor;
using UnityEngine;

namespace Jobs.EditorTools
{
    /// <summary>
    /// CI stills of the city jobs screens (B740 to B747) at iPhone, iPad and Android sizes, through the HUD stills
    /// (HorseChapter.UiLook.EditorTools.HudShots.Panels): hud-jobs-page-DEVICE.png (the Jobs page),
    /// hud-jobs-place-DEVICE.png (the jobs at the Equestrian Center) and hud-jobs-shift-DEVICE.png (a tour guide
    /// shift with its guide line). [shots: hud-jobs] asks for them. A CityJobs copy sits in the scene only while
    /// a still is taken.
    /// </summary>
    static class JobsShots
    {
        static GameObject holder;

        [InitializeOnLoadMethod]
        static void Register()
        {
            var panels = HorseChapter.UiLook.EditorTools.HudShots.Panels;
            panels.RemoveAll(p => p.name.StartsWith("jobs-"));
            panels.Add(("jobs-page", on => Show(on, 1)));
            panels.Add(("jobs-place", on => Show(on, 2)));
            panels.Add(("jobs-shift", on => Show(on, 3)));
        }

        static void Show(bool on, int mode)
        {
            if (!on)
            {
                if (holder != null) Object.DestroyImmediate(holder);
                holder = null;
                return;
            }
            if (holder == null) holder = new GameObject("JobsStill");       // no DontSave flag: FindObjectsByType skips such objects, and the stills find OnGUI that way
            holder.transform.position = new Vector3(2895f, 0f, 3540f);     // by the Equestrian Center, for the distances shown
            var jobs = holder.GetComponent<CityJobs>();
            if (jobs == null) jobs = holder.AddComponent<CityJobs>();
            jobs.ForStill(mode);
        }
    }
}
