using System;
using System.IO;
using UnityEditor;
using UnityEngine;

namespace Ranch.EditorTools
{
    /// <summary>
    /// Stills of a horse's legs through the walk and the trot, on a flat floor, as the game poses them: clip, breed build,
    /// then hooves on the ground (B1725: "When moving, horse back legs move weird (appaloosa)"). Files:
    /// ranch-legs-BREED-GAIT-1 to 4. The log says how far the hoof pass turned the hocks and knees from the clip's own
    /// pose; on flat ground it should be small. [shots: ranch-legs].
    /// </summary>
    static class HorseLegsShots
    {
        public static void Shots(Camera cam, string dir, Action<Camera, string, int, int> render)
        {
            if (!ShotFilter.Want("ranch-legs-")) return;
            foreach (string breed in new[] { "Appaloosa", "Thoroughbred", "Morgan" })
            {
                RanchHorse h = null;
                foreach (var b in UnityEngine.Object.FindObjectsByType<Breeds.HorseBreed>(FindObjectsInactive.Include, FindObjectsSortMode.InstanceID))
                    if (b.breed == breed && b.GetComponent<RanchHorse>() != null) { h = b.GetComponent<RanchHorse>(); if (h.gameObject.activeInHierarchy) break; }
                if (h == null || h.model == null) { Debug.LogWarning("[Ranch] legs stills: no " + breed); continue; }
                var copy = UnityEngine.Object.Instantiate(h.gameObject, h.transform.position + Vector3.up * 60f, Quaternion.identity);
                copy.transform.localScale = h.transform.lossyScale;
                copy.SetActive(true);
                var floor = GameObject.CreatePrimitive(PrimitiveType.Cube);
                try
                {
                    var horse = copy.GetComponent<RanchHorse>();
                    var anim = copy.GetComponentInChildren<Animator>(true);
                    var build = copy.GetComponent<Breeds.HorseBreed>();
                    foreach (var smr in copy.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.forceMatrixRecalculationPerRender = true;
                    Vector3 at = copy.transform.position;
                    floor.transform.localScale = new Vector3(14f, 0.3f, 14f);
                    floor.transform.position = at - Vector3.up * 0.15f;
                    var mat = AssetDatabase.LoadAssetAtPath<Material>("Assets/Ranch/Generated/Materials/porch_wood.mat");
                    if (mat != null) floor.GetComponent<Renderer>().sharedMaterial = mat;
                    Physics.SyncTransforms();
                    cam.fieldOfView = 34f;
                    cam.transform.position = at + Vector3.right * 5.2f + Vector3.up * 1.0f - Vector3.forward * 0.8f;
                    cam.transform.LookAt(at + Vector3.up * 0.95f);
                    foreach (string gait in new[] { "Walk", "Trot" })
                    {
                        AnimationClip clip = null;
                        foreach (var c in anim.runtimeAnimatorController.animationClips) if (c != null && (c.name.EndsWith("|" + gait) || c.name == gait)) { clip = c; break; }
                        if (clip == null) { Debug.LogWarning($"[Ranch] legs stills: no {gait} clip"); continue; }
                        float most = 0f;
                        for (int i = 0; i < 4; i++)
                        {
                            clip.SampleAnimation(anim.gameObject, clip.length * i / 4f);
                            build.PoseNow();
                            var was = Joints(horse.model);
                            RanchHoofIK.PoseNow(copy);
                            var now = Joints(horse.model);
                            for (int j = 0; j < was.Length; j++) most = Mathf.Max(most, Mathf.Abs(now[j] - was[j]));
                            render(cam, Path.Combine(dir, $"ranch-legs-{breed.ToLowerInvariant()}-{gait.ToLowerInvariant()}-{i + 1}.png"), 1280, 720);
                        }
                        Debug.Log($"[Ranch] legs {breed} {gait}: the hoof pass turned a hock or knee by {most:0.0} degrees at most");
                    }
                }
                finally
                {
                    UnityEngine.Object.DestroyImmediate(copy);
                    UnityEngine.Object.DestroyImmediate(floor);
                }
            }
        }

        // The angle at each hock and knee: the joint two over the hoof bone.
        static float[] Joints(Transform model)
        {
            var list = new System.Collections.Generic.List<float>();
            foreach (var t in model.GetComponentsInChildren<Transform>(true))
            {
                if (!RanchHoofIK.IsHoof(t, out _, out _) || t.parent.parent == null || t.parent.parent.parent == null) continue;
                Transform mid = t.parent.parent, up = mid.parent;
                list.Add(Vector3.Angle(up.position - mid.position, t.position - mid.position));
            }
            return list.ToArray();
        }
    }
}
