using System;
using System.IO;
using Ranch;
using UnityEditor;
using UnityEngine;

namespace Trailer.EditorTools
{
    /// <summary>
    /// CI stills for the truck and trailer (B313): rig-ranch-rear.png (ramp down, from behind and to the left) and
    /// rig-ranch-front.png, on open ground by the ranch house. The copy is removed afterwards.
    /// </summary>
    public static class TrailerShots
    {
        // The "Drive to" list as hud-trailer-DEVICE.png and hud-trailer-pick-DEVICE.png, with every place found (B1550:
        // user, Dec 25 2026, "Drive To doesn't work / Looks like a piece of paper but nothing comes up"). The build
        // fails when a place's words don't fit its button, or when a tap on Close or on a place does nothing.
        [InitializeOnLoadMethod]
        static void Register()
        {
            var panels = HorseChapter.UiLook.EditorTools.HudShots.Panels;
            var taps = HorseChapter.UiLook.EditorTools.HudShots.Taps;
            panels.RemoveAll(p => p.name.StartsWith("trailer"));
            taps.RemoveAll(t => t.panel.StartsWith("trailer"));
            panels.Add(("trailer", on => List(on, 0f)));
            taps.Add(("trailer", "Close", () => rig.StillChoosing));
            panels.Add(("trailer-pick", on =>
            {
                List(on, 150f);                        // moved up a little by the finger, so the tap is on a moved row
                taps.RemoveAll(t => t.panel == "trailer-pick");
                if (on) taps.Add(("trailer-pick", rig.StillRow(4), () => !rig.StillPicked));
            }));
        }

        static HorseRig rig;

        static void List(bool on, float scrolled)
        {
            if (!on) { if (rig != null) { rig.StillEnd(); UnityEngine.Object.DestroyImmediate(rig.gameObject); } rig = null; return; }
            var player = UnityEngine.Object.FindFirstObjectByType<RanchPlayer>();
            rig = new GameObject("TrailerListStill").AddComponent<HorseRig>();
            rig.StillOpen(player, player.transform.position, scrolled);
            Debug.Log($"[Trailer] Drive to list: {rig.StillRows} places");
        }

        // Every place on the list has somewhere to park the truck and trailer, looked for as in play.
        static void DriveCheck(RanchPlayer player)
        {
            if (!Ranch.EditorTools.ShotFilter.Want("hud-trailer-pick.png")) return;
            var began = DateTime.Now;
            var check = new GameObject("DriveCheck").AddComponent<HorseRig>();
            try
            {
                var bad = check.CheckDrives(player, out int tried);
                string took = $"({(DateTime.Now - began).TotalSeconds:F0} s)";
                if (bad.Count == 0) Debug.Log($"[Trailer] drive check: all {tried} places have room to park {took}");
                else Debug.LogWarning($"[Trailer] drive check: {bad.Count} of {tried} places have no room to park {took}: " + string.Join("; ", bad));
            }
            catch (Exception e) { Debug.LogWarning("[Trailer] drive check stopped: " + e); }
            finally { check.StillEnd(); UnityEngine.Object.DestroyImmediate(check.gameObject); }
        }

        public static void Shots(string dir, Action<Camera, string> render)
        {
            var cam = Camera.main;
            var player = UnityEngine.Object.FindFirstObjectByType<RanchPlayer>();
            var tp = Resources.Load<GameObject>("Trailer/HorseTrailer");
            if (cam == null || player == null || tp == null) { Debug.Log("[Trailer] stills skipped"); return; }
            DriveCheck(player);
            var keepPos = cam.transform.position;
            var keepRot = cam.transform.rotation;
            GameObject root = null;
            try
            {
                root = new GameObject("RigShot");
                var tr = UnityEngine.Object.Instantiate(tp, root.transform).transform;
                var kp = Resources.Load<GameObject>("Trailer/TruckHD") ?? Resources.Load<GameObject>("Trailer/Truck");
                if (kp != null)
                {
                    var tk = UnityEngine.Object.Instantiate(kp, root.transform).transform;
                    var b = new Bounds(tk.position, Vector3.zero);
                    foreach (var r in tk.GetComponentsInChildren<Renderer>()) b.Encapsulate(r.bounds);
                    tk.localPosition = new Vector3(0f, 0f, -b.min.z - 0.15f);
                }
                Vector3 at = player.transform.position + player.transform.forward * 12f;
                if (Physics.Raycast(at + Vector3.up * 30f, Vector3.down, out var hit, 80f)) at.y = hit.point.y;
                root.transform.SetPositionAndRotation(at, Quaternion.LookRotation(player.transform.right, Vector3.up));
                foreach (Transform t in tr.GetComponentsInChildren<Transform>(true))
                    if (t.name.StartsWith("Ramp"))
                    {
                        // Try both ways and keep the one that swings the ramp away from the body (toward local -Z).
                        var rest = t.localRotation;
                        float a = 90f + Mathf.Asin(Mathf.Clamp01(t.localPosition.y / 1.08f)) * Mathf.Rad2Deg;
                        t.localRotation = rest * Quaternion.Euler(a, 0f, 0f);
                        var rb = t.GetComponentInChildren<Renderer>().bounds.center;
                        if (tr.InverseTransformPoint(rb).z > t.localPosition.z) t.localRotation = rest * Quaternion.Euler(-a, 0f, 0f);
                    }
                var q = root.transform;
                cam.transform.position = q.TransformPoint(new Vector3(-5.5f, 2.0f, -11.5f));
                cam.transform.LookAt(q.TransformPoint(new Vector3(0f, 1.1f, -3.5f)));
                render(cam, Path.Combine(dir, "rig-ranch-rear.png"));
                cam.transform.position = q.TransformPoint(new Vector3(5.5f, 1.8f, 6.5f));
                cam.transform.LookAt(q.TransformPoint(new Vector3(0f, 1.0f, -1.5f)));
                render(cam, Path.Combine(dir, "rig-ranch-front.png"));
            }
            catch (Exception e) { Debug.LogWarning("[Trailer] stills failed: " + e); }
            finally
            {
                if (root != null) UnityEngine.Object.DestroyImmediate(root);
                cam.transform.SetPositionAndRotation(keepPos, keepRot);
            }
        }
    }
}
