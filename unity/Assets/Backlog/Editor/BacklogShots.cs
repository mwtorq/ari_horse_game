using System;
using System.IO;
using Ranch;
using UnityEngine;

namespace Backlog.EditorTools
{
    /// <summary>
    /// CI stills for the backlog thread's additions, written next to the ranch screenshot:
    /// ranch-wash-rack-*-before.png / -after.png (the wash rack hidden, then shown, from the same camera) and
    /// ranch-mower.png.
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
    }
}
