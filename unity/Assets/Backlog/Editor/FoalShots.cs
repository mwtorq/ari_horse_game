using System;
using System.IO;
using Ranch;
using UnityEngine;

namespace Backlog.EditorTools
{
    /// <summary>
    /// CI stills for breeding (B310): a grown Quarter Horse mare with a newborn foal beside her in the yard.
    /// foal-before.png is the foal as a plain shrunk copy of a grown horse; foal-after.png is the same foal with
    /// FoalBuild (long legs, big head, short neck), from the same camera. foal-pair.png is a three-quarter view.
    /// The copies are removed afterwards.
    /// </summary>
    public static class FoalShots
    {
        public static void Shots(string dir, Action<Camera, string> render)
        {
            var cam = Camera.main;
            var player = UnityEngine.Object.FindFirstObjectByType<RanchPlayer>();
            var src = HorseDealer.Template("Quarter Horse") ?? HorseDealer.Template("Morgan");
            if (cam == null || player == null || src == null) { Debug.Log("[Backlog] foal stills skipped"); return; }
            var keepPos = cam.transform.position;
            var keepRot = cam.transform.rotation;
            GameObject mare = null, foal = null;
            try
            {
                Vector3 fwd = player.transform.forward, right = player.transform.right;
                Vector3 at = Ground(player.transform.position + fwd * 7f);
                Quaternion face = Quaternion.LookRotation(right, Vector3.up);
                mare = Copy(src, at, face, 1f);
                Vector3 fat = Ground(at + right * 1.2f - fwd * 1.5f);
                foal = Copy(src, fat, face, Breeding.BornSize);
                var side = (at + fat) * 0.5f - fwd * 6.2f + Vector3.up * 1.25f;
                var look = (at + fat) * 0.5f + Vector3.up * 0.8f;
                cam.transform.position = side;
                cam.transform.LookAt(look);
                render(cam, Path.Combine(dir, "foal-before.png"));
                var fb = foal.AddComponent<FoalBuild>();
                fb.SetAge(1f);
                fb.Init();
                fb.Apply();
                render(cam, Path.Combine(dir, "foal-after.png"));
                cam.transform.position = fat - fwd * 3.4f + right * 2.8f + Vector3.up * 1.1f;
                cam.transform.LookAt(fat + Vector3.up * 0.55f);
                render(cam, Path.Combine(dir, "foal-pair.png"));
            }
            catch (Exception e) { Debug.LogWarning("[Backlog] foal stills failed: " + e); }
            finally
            {
                if (mare != null) UnityEngine.Object.DestroyImmediate(mare);
                if (foal != null) UnityEngine.Object.DestroyImmediate(foal);
                cam.transform.SetPositionAndRotation(keepPos, keepRot);
            }
        }

        internal static Vector3 Ground(Vector3 p)
        {
            if (Physics.Raycast(p + Vector3.up * 5f, Vector3.down, out var hit, 12f)) p.y = hit.point.y;
            return p;
        }

        internal static GameObject Copy(RanchHorse src, Vector3 at, Quaternion rot, float size)
        {
            var go = UnityEngine.Object.Instantiate(src.gameObject, at, rot);
            go.name = "FoalShotCopy";
            float full = src.transform.localScale.x * ((src.kind == "colt" || src.kind == "filly") ? 1f / 0.9f : 1f);
            go.transform.localScale = Vector3.one * full * size;
            foreach (var r in go.GetComponentsInChildren<Renderer>(true)) r.enabled = true;
            var h = go.GetComponent<RanchHorse>();
            if (h != null) { h.ApplyCoat(); h.SetTack(false); }
            return go;
        }
    }
}
