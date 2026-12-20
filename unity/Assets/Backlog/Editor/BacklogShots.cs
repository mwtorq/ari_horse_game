using System;
using System.IO;
using Ranch;
using UnityEngine;

namespace Backlog.EditorTools
{
    /// <summary>
    /// CI stills for the backlog thread's additions, written next to the ranch screenshot:
    /// ranch-wash-rack-*-before.png / -after.png (the wash rack hidden, then shown, from the same camera) and
    /// ranch-mower.png, and ranch-garden-*-before.png / -after.png (the kitchen garden, B247, with grown crops).
    /// </summary>
    public static class BacklogShots
    {
        public static void Shots(string dir, Action<Camera, string> render)
        {
            var cam = Camera.main;
            if (cam == null) return;
            var keepPos = cam.transform.position;
            var keepRot = cam.transform.rotation;
            try
            {
                foreach (var st in UnityEngine.Object.FindObjectsByType<RanchStation>(FindObjectsSortMode.None))
                {
                    if (st.kind != RanchStation.Kind.Wash) continue;
                    var t = st.transform;
                    // In the rack's frame the barn wall is at +x (1.9 m) and the tie posts at -z.
                    var views = new[]
                    {
                        ("wide", t.TransformPoint(new Vector3(-7.5f, 2.0f, 5.5f)), t.TransformPoint(new Vector3(0.4f, 0.4f, 0f))),
                        ("close", t.TransformPoint(new Vector3(-3.6f, 1.6f, 2.6f)), t.TransformPoint(new Vector3(0.6f, 0.3f, -0.3f))),
                    };
                    foreach (var v in views)
                    {
                        cam.transform.position = v.Item2;
                        cam.transform.LookAt(v.Item3);
                        st.gameObject.SetActive(false);
                        render(cam, Path.Combine(dir, $"ranch-wash-rack-{v.Item1}-before.png"));
                        st.gameObject.SetActive(true);
                        render(cam, Path.Combine(dir, $"ranch-wash-rack-{v.Item1}-after.png"));
                    }
                    break;
                }
            }
            finally { cam.transform.SetPositionAndRotation(keepPos, keepRot); }
            MowerShot(dir, render);
            GardenShots(dir, render);
        }

        /// <summary>ranch-mower.png: the push reel mower (B245) standing on the grass ahead of where the player starts.
        /// Only the model; the terrain is not cut here, because the build ships this terrain.</summary>
        static void MowerShot(string dir, Action<Camera, string> render)
        {
            var cam = Camera.main;
            var prefab = Resources.Load<GameObject>("Backlog/ReelMower");
            var house = UnityEngine.Object.FindFirstObjectByType<RanchPlayer>();      // the player's start, in the yard
            var tgo = GameObject.Find("Terrain");                      // the ranch tile (RanchSceneBuilder)
            var terrain = tgo != null ? tgo.GetComponent<Terrain>() : Terrain.activeTerrain;
            if (cam == null || prefab == null || house == null || terrain == null) return;
            var keepPos = cam.transform.position;
            var keepRot = cam.transform.rotation;
            GameObject m = null;
            try
            {
                Vector3 at = house.transform.position + house.transform.forward * 3.5f;
                at.y = terrain.SampleHeight(at) + terrain.transform.position.y;
                if (Physics.Raycast(at + Vector3.up * 3f, Vector3.down, out var hit, 8f)) at.y = hit.point.y;
                m = UnityEngine.Object.Instantiate(prefab, at, Quaternion.LookRotation(house.transform.right, Vector3.up));
                Vector3 eye = at - house.transform.right * 1.6f + house.transform.forward * 1.3f + Vector3.up * 1.15f;
                cam.transform.position = eye;
                cam.transform.LookAt(at + Vector3.up * 0.35f);
                render(cam, Path.Combine(dir, "ranch-mower.png"));
            }
            finally
            {
                if (m != null) UnityEngine.Object.DestroyImmediate(m);
                cam.transform.SetPositionAndRotation(keepPos, keepRot);
            }
        }

        /// <summary>ranch-garden-wide/close before and after: the garden hidden, then shown with carrots grown on the
        /// three beds by the fence and lettuce on the three by the house. Crops are hidden again afterwards.</summary>
        static void GardenShots(string dir, Action<Camera, string> render)
        {
            var cam = Camera.main;
            Transform root = null;
            foreach (var t in UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsSortMode.None))
                if (t.name == "GardenBed0") { root = t.parent; break; }
            if (cam == null || root == null) return;
            var keepPos = cam.transform.position;
            var keepRot = cam.transform.rotation;
            try
            {
                for (int i = 0; i < 6; i++)
                {
                    var bed = root.Find("GardenBed" + i);
                    if (bed == null) continue;
                    var c = bed.Find(i < 3 ? "GardenCarrots" : "GardenLettuce");
                    if (c != null) c.gameObject.SetActive(true);
                }
                // The fence is on the holder's +z side, the house on its -z side.
                var views = new[]
                {
                    ("wide", root.TransformPoint(new Vector3(4.6f, 2.3f, 5.2f)), root.TransformPoint(new Vector3(0f, 0.3f, 0f))),
                    ("close", root.TransformPoint(new Vector3(2.0f, 1.45f, 2.4f)), root.TransformPoint(new Vector3(-0.2f, 0.35f, 0f))),
                };
                foreach (var v in views)
                {
                    cam.transform.position = v.Item2;
                    cam.transform.LookAt(v.Item3);
                    root.gameObject.SetActive(false);
                    render(cam, Path.Combine(dir, $"ranch-garden-{v.Item1}-before.png"));
                    root.gameObject.SetActive(true);
                    render(cam, Path.Combine(dir, $"ranch-garden-{v.Item1}-after.png"));
                }
            }
            finally
            {
                root.gameObject.SetActive(true);
                for (int i = 0; i < 6; i++)
                {
                    var bed = root.Find("GardenBed" + i);
                    if (bed == null) continue;
                    foreach (Transform c in bed) c.gameObject.SetActive(false);
                }
                cam.transform.SetPositionAndRotation(keepPos, keepRot);
            }
        }
    }
}
