using System;
using System.IO;
using Ranch;
using UnityEngine;

namespace Backlog.EditorTools
{
    /// <summary>
    /// CI stills for the barn gear (B260-B266), from cameras placed in the barn's Blender frame:
    /// ranch-leanto-door, ranch-tack-room-before/after (fittings hidden, then shown), ranch-food-room-before/after
    /// (auto-care machine hidden, then shown), ranch-stall-care-before/after (muck and feeders hidden, then shown),
    /// ranch-barrow-heap, and ranch-martingale-before/after (a horse without, then with its martingale).
    /// </summary>
    public static class BarnGearShots
    {
        static Vector3 BL(float x, float y, float z) => new Vector3(-x, z, -y);

        public static void Shots(string dir, Action<Camera, string> render)
        {
            var cam = Camera.main;
            var gear = UnityEngine.Object.FindFirstObjectByType<BarnGearRefs>(FindObjectsInactive.Include);
            if (cam == null || gear == null) return;
            var barn = gear.transform.parent;
            var keepPos = cam.transform.position;
            var keepRot = cam.transform.rotation;
            float fov = cam.fieldOfView;
            Transform rooms = gear.transform.Find("BarnRooms");
            try
            {
                void Shot(string name, Vector3 eye, Vector3 look)
                {
                    cam.transform.position = barn.TransformPoint(eye);
                    cam.transform.LookAt(barn.TransformPoint(look));
                    render(cam, Path.Combine(dir, name + ".png"));
                }
                cam.fieldOfView = 60f;
                Shot("ranch-leanto-door", BL(12.5f, -14.5f, 1.9f), BL(7.2f, -6.5f, 1.4f));
                cam.fieldOfView = 75f;
                if (rooms != null) rooms.gameObject.SetActive(false);
                Shot("ranch-tack-room-before", BL(6.3f, -1.3f, 1.6f), BL(8.6f, -6.6f, 1.1f));
                if (rooms != null) rooms.gameObject.SetActive(true);
                Shot("ranch-tack-room-after", BL(6.3f, -1.3f, 1.6f), BL(8.6f, -6.6f, 1.1f));
                Shot("ranch-tack-room-racks", BL(9.4f, -6.6f, 1.65f), BL(6.0f, -2.8f, 1.1f));
                Shot("ranch-food-room-before", BL(8.9f, -0.3f, 1.7f), BL(6.0f, 3.6f, 1.0f));
                if (gear.machine != null) gear.machine.SetActive(true);
                Shot("ranch-food-room-after", BL(8.9f, -0.3f, 1.7f), BL(6.0f, 3.6f, 1.0f));
                if (gear.machine != null) gear.machine.SetActive(false);
                if (gear.stalls != null && gear.stalls.Length > 0 && gear.stalls[0] != null)
                {
                    var st = gear.stalls[0].transform;
                    Vector3 lp = barn.InverseTransformPoint(st.position);
                    // stand high in the stall's front corner by the gate, looking down at the bedding and the outer wall
                    float sx = Mathf.Sign(lp.x);
                    Vector3 eye = new Vector3(lp.x - sx * 1.1f, 2.3f, lp.z - 1.3f), look = new Vector3(lp.x + sx * 0.7f, 0.3f, lp.z + 0.4f);
                    cam.transform.position = barn.TransformPoint(eye);
                    cam.transform.LookAt(barn.TransformPoint(look));
                    render(cam, Path.Combine(dir, "ranch-stall-care-before.png"));
                    if (gear.stallMuck != null && gear.stallMuck[0] != null) gear.stallMuck[0].SetActive(true);
                    if (gear.stallUnits != null && gear.stallUnits[0] != null) gear.stallUnits[0].SetActive(true);
                    render(cam, Path.Combine(dir, "ranch-stall-care-after.png"));
                    if (gear.stallMuck != null && gear.stallMuck[0] != null) gear.stallMuck[0].SetActive(false);
                    if (gear.stallUnits != null && gear.stallUnits[0] != null) gear.stallUnits[0].SetActive(false);
                }
                cam.fieldOfView = 60f;
                if (gear.barrowLoad != null) gear.barrowLoad.gameObject.SetActive(true);
                if (gear.heap != null && gear.barrow != null)
                {
                    Vector3 mid = (gear.heap.position + gear.barrow.position) / 2f;
                    Vector3 away = (mid - barn.position);
                    away.y = 0f;
                    cam.transform.position = mid + away.normalized * 5.5f + Vector3.up * 2.2f;
                    cam.transform.LookAt(mid + Vector3.up * 0.4f);
                    render(cam, Path.Combine(dir, "ranch-barrow-heap.png"));
                }
                if (gear.barrowLoad != null) gear.barrowLoad.gameObject.SetActive(false);
                MartingaleShots(dir, render, cam);
            }
            finally
            {
                cam.fieldOfView = fov;
                cam.transform.SetPositionAndRotation(keepPos, keepRot);
            }
        }

        static void MartingaleShots(string dir, Action<Camera, string> render, Camera cam)
        {
            foreach (var h in UnityEngine.Object.FindObjectsByType<RanchHorse>(FindObjectsSortMode.None))
            {
                if (h == null || h.wild) continue;
                Transform mart = null;
                foreach (var t in h.GetComponentsInChildren<Transform>(true)) if (t.name == "Martingale") { mart = t; break; }
                if (mart == null) continue;
                var f = h.transform.forward;
                var r = h.transform.right;
                Vector3 chest = h.transform.position + Vector3.up * 1.1f + f * 0.7f;
                foreach (var (name, eye) in new[] { ("front", chest + f * 1.6f + r * 1.0f + Vector3.up * 0.2f), ("side", chest + r * 2.2f - f * 0.3f + Vector3.up * 0.1f) })
                {
                    cam.transform.position = eye;
                    cam.transform.LookAt(chest);
                    mart.gameObject.SetActive(false);
                    render(cam, Path.Combine(dir, $"ranch-martingale-{name}-before.png"));
                    mart.gameObject.SetActive(true);
                    render(cam, Path.Combine(dir, $"ranch-martingale-{name}-after.png"));
                    mart.gameObject.SetActive(false);
                }
                return;
            }
        }
    }
}
