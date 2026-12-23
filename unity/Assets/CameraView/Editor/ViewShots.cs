using System;
using System.IO;
using System.Linq;
using CameraView;
using Ranch;
using UnityEditor.SceneManagement;
using UnityEngine;

namespace CameraView.EditorTools
{
    /// <summary>
    /// CI stills for the camera work (B560-B562), before and after from the same spot:
    ///   view-barn-wall-before/after.png: riding along the barn with the view swung toward the wall.
    ///   view-tree-before/after.png:      riding out from under the big yard tree.
    ///   view-barn-aisle-before/after.png: riding in the barn aisle, view swung toward the stalls.
    ///   view-stall-before/after.png:     on foot in a stall (first person), before and after the wider view.
    /// "Before" is the old camera (one sphere cast, 1.2 m minimum, near plane 0.3 m); "after" runs the new
    /// solver for two seconds of frames. The scene is opened fresh first and again at the end, so nothing is kept.
    /// </summary>
    public static class ViewShots
    {
        public static void Shots(string scene, string dir, Action<Camera, string> render)
        {
            EditorSceneManager.OpenScene(scene, OpenSceneMode.Single);
            try { Run(dir, render); }
            finally { EditorSceneManager.OpenScene(scene, OpenSceneMode.Single); }
        }

        static void Run(string dir, Action<Camera, string> render)
        {
            var cam = Camera.main;
            var player = UnityEngine.Object.FindFirstObjectByType<RanchPlayer>();
            var horse = UnityEngine.Object.FindObjectsByType<RanchHorse>(FindObjectsSortMode.None).FirstOrDefault(h => h.seat != null);
            if (cam == null || horse == null) { Debug.LogWarning("[View] no camera or horse for the camera stills"); return; }
            cam.transform.SetParent(null, true);
            cam.aspect = 16f / 9f;
            float fov0 = cam.fieldOfView;
            try
            {
                if (player != null && player.riderFigure != null)
                {
                    player.SeatRider(horse);
                    var anim = player.riderFigure.GetComponentInChildren<Animator>();
                    if (anim != null) for (int i = 0; i < 10; i++) anim.Update(0.2f);
                }
            }
            catch (Exception e) { Debug.LogWarning("[View] rider not seated: " + e.Message); }

            // 1. Along the barn wall, view swung toward it.
            // The ranch barn: the "Barn" holder above the stall markers (the first "Barn" by name can be another one).
            var firstStall = UnityEngine.Object.FindObjectsByType<RanchStall>(FindObjectsSortMode.None).FirstOrDefault();
            Transform barn = firstStall != null ? firstStall.transform : null;
            while (barn != null && barn.name != "Barn") barn = barn.parent;
            if (barn == null) { var go = GameObject.Find("Barn"); barn = go != null ? go.transform : null; }
            if (barn != null)
            {
                var rends = barn.GetComponentsInChildren<MeshRenderer>().Where(r => r.enabled).ToArray();
                if (rends.Length > 0)
                {
                    Bounds b = rends[0].bounds;
                    foreach (var r in rends) b.Encapsulate(r.bounds);
                    Debug.Log($"[View] barn {barn.name} bounds {b.center} size {b.size}");
                    // Find the barn's outer wall from the outside in, then stand the horse 1.6 m out from it, side on,
                    // with the view swung toward the wall (the old camera ended up inside the barn there).
                    Vector3 outside = new Vector3(b.max.x + 12f, b.min.y + 2.2f, b.center.z);
                    Vector3 spot = new Vector3(b.max.x + 1.6f, 0f, b.center.z);
                    if (Physics.Raycast(outside, Vector3.left, out RaycastHit wall, 30f, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore))
                    {
                        spot = wall.point + Vector3.right * 1.6f;
                        Debug.Log($"[View] barn wall at {wall.point} ({wall.collider.name})");
                    }
                    Riding(cam, horse, player, spot, 0f, 65f, 14f, Path.Combine(dir, "view-barn-wall"), render);

                    // 3. In the aisle between the stalls, view swung toward a stall.
                    var stalls = UnityEngine.Object.FindObjectsByType<RanchStall>(FindObjectsSortMode.None);
                    if (stalls.Length >= 2)
                    {
                        Vector3 mid = Vector3.zero;
                        foreach (var s in stalls) mid += s.transform.position;
                        mid /= stalls.Length;
                        Vector3 across = stalls[0].transform.position - mid; across.y = 0f;
                        Vector3 along = Vector3.Cross(Vector3.up, across.normalized);
                        float yaw = Mathf.Atan2(along.x, along.z) * Mathf.Rad2Deg;
                        Riding(cam, horse, player, mid, yaw, 70f, 14f, Path.Combine(dir, "view-barn-aisle"), render);

                        // 4. On foot in a stall, looking out to the aisle.
                        Vector3 eye = stalls[0].transform.position + Vector3.up * 1.62f;
                        Ground(ref eye, 1.62f);
                        cam.transform.SetPositionAndRotation(eye, Quaternion.LookRotation(mid + Vector3.up * 1.4f - eye));
                        HideHorse(horse, true);
                        cam.nearClipPlane = 0.3f; cam.fieldOfView = fov0;
                        render(cam, Path.Combine(dir, "view-stall-before.png"));
                        cam.nearClipPlane = 0.1f;
                        float room = ViewComfort.Closeness(eye, player != null ? player.transform : null);
                        for (int i = 0; i < 120; i++) ViewComfort.Apply(cam, room * 12f, 1f / 30f);
                        Debug.Log($"[View] stall closeness {room:F2}, field of view {cam.fieldOfView:F1}");
                        render(cam, Path.Combine(dir, "view-stall-after.png"));
                        cam.fieldOfView = fov0;
                        HideHorse(horse, false);
                    }
                }
            }

            // 2. Riding out from under the big yard tree.
            var tree = UnityEngine.Object.FindObjectsByType<CapsuleCollider>(FindObjectsSortMode.None).FirstOrDefault(c => c.name == "TreeHero")
                       ?? UnityEngine.Object.FindObjectsByType<CapsuleCollider>(FindObjectsSortMode.None).FirstOrDefault(c => c.name.StartsWith("Tree"));
            if (tree != null)
            {
                Vector3 trunk = tree.transform.position;
                Riding(cam, horse, player, trunk + new Vector3(3.2f, 0f, 0f), 90f, 15f, 14f, Path.Combine(dir, "view-tree"), render);
            }
            cam.fieldOfView = fov0;
            cam.ResetAspect();
        }

        static void Ground(ref Vector3 p, float above)
        {
            if (Physics.Raycast(p + Vector3.up * 1.0f, Vector3.down, out RaycastHit hit, 40f, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore))
                p.y = hit.point.y + above;
        }

        static void HideHorse(RanchHorse horse, bool hide)
        {
            foreach (var r in horse.GetComponentsInChildren<Renderer>(true)) r.enabled = !hide;
        }

        /// <summary>Stands the horse at spot facing yaw, then renders the old and the new riding camera.</summary>
        static void Riding(Camera cam, RanchHorse horse, RanchPlayer player, Vector3 spot, float yaw, float rideYaw, float ridePitch,
                           string stem, Action<Camera, string> render)
        {
            Ground(ref spot, 0f);
            horse.transform.SetPositionAndRotation(spot, Quaternion.Euler(0f, yaw, 0f));
            Physics.SyncTransforms();
            Vector3 focus = horse.seat.position + Vector3.up * 0.45f;
            float want = 5.2f;
            float fov0 = cam.fieldOfView;

            // Before: the old camera.
            Vector3 back = Quaternion.Euler(ridePitch, yaw + rideYaw, 0f) * Vector3.back;
            float dist = want;
            if (Physics.SphereCast(focus, 0.25f, back, out RaycastHit hit, dist, ~0, QueryTriggerInteraction.Ignore) &&
                !hit.collider.transform.IsChildOf(horse.transform))
                dist = Mathf.Max(1.2f, hit.distance);
            cam.transform.position = focus + back * dist;
            cam.transform.rotation = Quaternion.LookRotation(focus - cam.transform.position, Vector3.up);
            cam.nearClipPlane = 0.3f;
            render(cam, stem + "-before.png");

            // After: the solver, settled over two seconds of frames.
            var solver = new ViewSolver();
            Vector3 pos = focus + back * want;
            for (int i = 0; i < 60; i++) pos = solver.Solve(focus, yaw + rideYaw, ridePitch, want, horse.transform, player != null ? player.transform : null, 1f / 30f);
            cam.transform.position = pos;
            cam.transform.rotation = Quaternion.LookRotation(focus - pos, Vector3.up);
            cam.nearClipPlane = 0.1f;
            cam.fieldOfView = fov0 + solver.FovAdd;
            Debug.Log($"[View] {Path.GetFileName(stem)}: {Canopy.Count} placed trees known, leaves at the camera {Canopy.Depth(pos):F2} m deep, leafy view {Canopy.Blocked(focus, (pos - focus).normalized, Vector3.Distance(pos, focus)):F2} of 1.65; old distance {dist:F2} m, new {Vector3.Distance(pos, focus):F2} m, widen {solver.FovAdd:F1} deg");
            render(cam, stem + "-after.png");
            cam.fieldOfView = fov0;
        }
    }
}
