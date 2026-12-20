using System;
using System.IO;
using Ranch;
using UnityEngine;

namespace Trailer.EditorTools
{
    /// <summary>
    /// CI stills for the truck and trailer (B313): rig-ranch-rear.png (ramp down, from behind and to the left) and
    /// rig-ranch-front.png, on open ground by the ranch house. The copy is removed afterwards.
    /// </summary>
    public static class TrailerShots
    {
        public static void Shots(string dir, Action<Camera, string> render)
        {
            var cam = Camera.main;
            var player = UnityEngine.Object.FindFirstObjectByType<RanchPlayer>();
            var tp = Resources.Load<GameObject>("Trailer/HorseTrailer");
            if (cam == null || player == null || tp == null) { Debug.Log("[Trailer] stills skipped"); return; }
            var keepPos = cam.transform.position;
            var keepRot = cam.transform.rotation;
            GameObject root = null;
            try
            {
                root = new GameObject("RigShot");
                var tr = UnityEngine.Object.Instantiate(tp, root.transform).transform;
                var kp = Resources.Load<GameObject>("Trailer/Truck");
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
