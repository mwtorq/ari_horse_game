using System.Collections.Generic;
using Ranch;
using UnityEditor;
using UnityEngine;

namespace Backlog.EditorTools
{
    /// <summary>
    /// CI stills of the cards over the mer-horses for sale at the Kelp Stables (B1319), at every HUD screen size:
    /// hud-merstable-DEVICE.png. [shots: hud-merstable] asks for them. They are drawn without the underwater light.
    /// </summary>
    static class MerStableHudShots
    {
        static readonly List<GameObject> made = new List<GameObject>();
        static Vector3 keepPos;
        static Quaternion keepRot;
        static bool moved;

        [InitializeOnLoadMethod]
        static void Register()
        {
            var panels = HorseChapter.UiLook.EditorTools.HudShots.Panels;
            panels.RemoveAll(p => p.name == "merstable");
            panels.Add(("merstable", Show));
        }

        static void Show(bool on)
        {
            var cam = Camera.main;
            foreach (var g in made) if (g != null) Object.DestroyImmediate(g);
            made.Clear();
            if (moved && cam != null) cam.transform.SetPositionAndRotation(keepPos, keepRot);
            moved = false;
            if (!on || cam == null || !MerHorses.StableSpots(out var stalls, out float yaw)) return;
            var horses = new List<RanchHorse>();
            for (int i = 0; i < stalls.Length; i++)
            {
                var g = MerHorses.MakeForShot(stalls[i], yaw, i);
                if (g == null) continue;
                g.name = "MerHorse" + (MerHorses.Count + 1 + i);          // the names of the three for sale
                made.Add(g);
                var h = g.GetComponent<RanchHorse>();
                h.kind = i == 1 ? "stallion" : "mare";
                if (h.Needs != null) { h.Needs.speed = 0.42f + 0.05f * i; h.Needs.jumping = 0.51f - 0.04f * i; }   // no Awake runs here
                horses.Add(h);
            }
            Vector3 front = Quaternion.Euler(0f, yaw, 0f) * Vector3.forward, mid = stalls[1];
            keepPos = cam.transform.position;
            keepRot = cam.transform.rotation;
            moved = true;
            cam.transform.position = mid + front * 9.5f + Vector3.Cross(Vector3.up, front) * 0.8f + Vector3.up * 2.0f;
            cam.transform.LookAt(mid + Vector3.up * 1.4f);
            var stand = new GameObject("MerStableStill");
            made.Add(stand);
            stand.transform.position = mid + front * 7f;
            stand.AddComponent<MerHorses>().ForStill(horses);
        }
    }
}
