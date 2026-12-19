using System;
using System.IO;
using Ranch;
using UnityEngine;

namespace Backlog.EditorTools
{
    /// <summary>
    /// CI stills for the backlog thread's additions, written next to the ranch screenshot:
    /// ranch-wash-rack-before.png / -after.png (the wash rack hidden, then shown, from the same camera).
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
        }
    }
}
