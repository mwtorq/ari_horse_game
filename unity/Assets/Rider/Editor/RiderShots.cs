using System;
using System.IO;
using Ranch;
using UnityEngine;

namespace Rider.EditorTools
{
    /// <summary>
    /// CI stills for the seasons (B78), written next to the ranch screenshot: season-&lt;view&gt;-spring.png (the
    /// game as it was, spring is the untinted look), then -summer, -fall and -winter from the same camera.
    /// Every tint is put back before the build is made.
    /// </summary>
    public static class RiderShots
    {
        public static void Shots(string dir, Action<Camera, string> render)
        {
            var cam = Camera.main;
            if (cam == null) return;
            var keepPos = cam.transform.position;
            var keepRot = cam.transform.rotation;
            var player = UnityEngine.Object.FindFirstObjectByType<RanchPlayer>();
            Vector3 at = player != null ? player.transform.position : keepPos;
            Vector3 fwd = player != null ? player.transform.forward : keepRot * Vector3.forward;
            fwd.y = 0f;
            fwd = fwd.sqrMagnitude > 0.01f ? fwd.normalized : Vector3.forward;
            var views = new (string name, Vector3 pos, Vector3 look)[]
            {
                ("yard", keepPos, keepPos + keepRot * Vector3.forward * 20f),
                ("overlook", at - fwd * 28f + Vector3.up * 16f, at + fwd * 40f),
            };
            try
            {
                foreach (Seasons.Season s in Enum.GetValues(typeof(Seasons.Season)))
                {
                    Seasons.Look.Restore();
                    if (s != Seasons.Season.Spring) Seasons.Look.Apply(s);
                    foreach (var v in views)
                    {
                        cam.transform.position = v.pos;
                        cam.transform.LookAt(v.look);
                        render(cam, Path.Combine(dir, $"season-{v.name}-{s.ToString().ToLowerInvariant()}.png"));
                    }
                }
            }
            finally
            {
                Seasons.Look.Restore();
                cam.transform.SetPositionAndRotation(keepPos, keepRot);
            }
        }
    }
}
