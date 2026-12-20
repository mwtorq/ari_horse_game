using System;
using System.IO;
using System.Linq;
using Ranch;
using UnityEngine;

namespace Backlog.EditorTools
{
    /// <summary>
    /// CI stills for the passage leg lift (B315): a Quarter Horse posed from its trot clip at the moment the left
    /// fore leg is highest, seen from the side. passage-before.png is the plain trot pose (what Dressage showed
    /// before); passage-after.png is the same frame with PassageLift at full weight. The copy is removed afterwards.
    /// </summary>
    public static class PassageShots
    {
        public static void Shots(string dir, Action<Camera, string> render)
        {
            var cam = Camera.main;
            var player = UnityEngine.Object.FindFirstObjectByType<RanchPlayer>();
            var src = HorseDealer.Template("Quarter Horse") ?? HorseDealer.Template("Morgan");
            if (cam == null || player == null || src == null) { Debug.Log("[Backlog] passage stills skipped"); return; }
            var keepPos = cam.transform.position;
            var keepRot = cam.transform.rotation;
            GameObject horse = null;
            try
            {
                Vector3 fwd = player.transform.forward, right = player.transform.right;
                Vector3 at = FoalShots.Ground(player.transform.position + fwd * 7f);
                horse = FoalShots.Copy(src, at, Quaternion.LookRotation(right, Vector3.up), 1f);
                horse.name = "PassageShotCopy";
                var anim = horse.GetComponentInChildren<Animator>();
                var clip = anim != null && anim.runtimeAnimatorController != null
                    ? anim.runtimeAnimatorController.animationClips.FirstOrDefault(c => c.name.IndexOf("Trot", StringComparison.OrdinalIgnoreCase) >= 0)
                    : null;
                if (clip == null) { Debug.Log("[Backlog] passage stills: no trot clip"); return; }
                anim.enabled = false;
                var lift = horse.AddComponent<PassageLift>();
                lift.Prime(clip, anim.gameObject);
                // The stride phase where the left fore hoof is highest.
                float best = 0f, top = float.MinValue;
                for (int i = 0; i < 32; i++)
                {
                    float t = clip.length * i / 32f;
                    clip.SampleAnimation(anim.gameObject, t);
                    float y = lift.ForeLift();
                    if (y > top) { top = y; best = t; }
                }
                cam.transform.position = at - fwd * 6.4f + Vector3.up * 1.15f;
                cam.transform.LookAt(at + Vector3.up * 0.9f);
                clip.SampleAnimation(anim.gameObject, best);
                render(cam, Path.Combine(dir, "passage-before.png"));
                // A skinned mesh is skinned once a frame in the editor, at its first render: bones moved after that
                // do not show. So the lifted pose goes on a fresh copy in the same place.
                UnityEngine.Object.DestroyImmediate(horse);
                horse = FoalShots.Copy(src, at, Quaternion.LookRotation(right, Vector3.up), 1f);
                horse.name = "PassageShotCopy";
                anim = horse.GetComponentInChildren<Animator>();
                anim.enabled = false;
                lift = horse.AddComponent<PassageLift>();
                lift.Prime(clip, anim.gameObject);
                clip.SampleAnimation(anim.gameObject, best);
                lift.LiftNow(1f);
                render(cam, Path.Combine(dir, "passage-after.png"));
                Debug.Log($"[Backlog] passage stills at t={best:0.00}s of {clip.name}, fore lift {top:0.00} -> {lift.ForeLift():0.00}, {lift.Describe()}");
            }
            catch (Exception e) { Debug.LogWarning("[Backlog] passage stills failed: " + e); }
            finally
            {
                if (horse != null) UnityEngine.Object.DestroyImmediate(horse);
                cam.transform.SetPositionAndRotation(keepPos, keepRot);
            }
        }
    }
}
