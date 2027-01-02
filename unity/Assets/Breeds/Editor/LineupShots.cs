using System;
using System.Collections.Generic;
using System.IO;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.Rendering.Universal;

namespace Breeds.EditorTools
{
    /// <summary>
    /// Stills for one picture of every breed in the game, mer-horses included (user, Dec 25, 2026: "generate image
    /// of all horse breeds in game, including merhorses"; B1515). Each horse stands bare in its idle pose, alone on a
    /// plain background, all from the same distance so their sizes compare truly. Only rendered when the build asks
    /// for [shots: lineup]. Tools/breeds/lineup_sheet.py puts them together.
    /// Per horse: lineup-(name).png with the game's look, and -black and -white, which give the cut-out edge.
    /// </summary>
    public static class LineupShots
    {
        const int Layer = 31, Width = 1500, Height = 1125;
        static readonly string[] MerNames = { "sea-green", "silver-blue", "pearl" };

        public static void Shots(string scenePath, string dir, Action<Camera, string, int, int> render)
        {
            if (!Ranch.EditorTools.ShotFilter.WantSome("lineup-")) return;
            EditorSceneManager.OpenScene(scenePath, OpenSceneMode.Single);
            var camGo = new GameObject("LineupCamera");
            var cam = camGo.AddComponent<Camera>();
            cam.fieldOfView = 20f;
            cam.nearClipPlane = 0.3f;
            cam.farClipPlane = 40f;
            cam.cullingMask = 1 << Layer;
            cam.clearFlags = CameraClearFlags.SolidColor;
            var data = cam.GetUniversalAdditionalCameraData();
            data.antialiasing = AntialiasingMode.None;

            // One horse per breed: a wild one first (no saddle), grown before young.
            var one = new Dictionary<string, HorseBreed>();
            foreach (var b in UnityEngine.Object.FindObjectsByType<HorseBreed>(FindObjectsSortMode.InstanceID))
            {
                if (b.GetComponent<Ranch.RanchHorse>() == null || string.IsNullOrEmpty(b.breed)) continue;
                if (!one.TryGetValue(b.breed, out var had) || Rank(b) < Rank(had)) one[b.breed] = b;
            }
            Vector3 studio = Vector3.zero;
            foreach (var kv in one)
            {
                var horse = kv.Value.GetComponent<Ranch.RanchHorse>();
                studio = horse.transform.position;
                Idle(horse.gameObject);
                kv.Value.PoseNow();
                if (horse.coatNames != null && horse.coatNames.Length > 0) { horse.coatIndex = 0; horse.ApplyCoat(); }
                horse.SetTack(false);
                if (horse.kind == "colt" || horse.kind == "filly") horse.transform.localScale *= 1f / 0.9f;
                Shoot(cam, data, horse.gameObject, Path.Combine(dir, "lineup-" + kv.Key.ToLowerInvariant().Replace(" ", "")), render);
                horse.gameObject.SetActive(false);
            }
            for (int i = 0; i < MerNames.Length; i++)
            {
                // The Arabian it copies was posed and switched off above: put it back in its plain idle pose, so the
                // copy doesn't get the breed's neck and head carriage twice, and switch the copy on.
                if (one.TryGetValue("Arabian", out var arabian)) Idle(arabian.gameObject);
                var mer = Backlog.MerHorses.MakeForShot(studio, 0f, i);
                if (mer == null) { Debug.LogWarning("[Breeds] lineup: no mer-horse"); break; }
                mer.SetActive(true);
                Shoot(cam, data, mer, Path.Combine(dir, "lineup-mer-horse-" + MerNames[i]), render);
                UnityEngine.Object.DestroyImmediate(mer);
            }
            Debug.Log($"[Breeds] lineup: {one.Count} breeds and the mer-horses");
            EditorSceneManager.OpenScene(scenePath, OpenSceneMode.Single);      // nothing changed here is kept
        }

        static int Rank(HorseBreed b)
        {
            var h = b.GetComponent<Ranch.RanchHorse>();
            return (h.wild ? 0 : 2) + (h.kind == "colt" || h.kind == "filly" ? 1 : 0);
        }

        static void Idle(GameObject go)
        {
            var anim = go.GetComponentInChildren<Animator>(true);
            if (anim == null || anim.runtimeAnimatorController == null) return;
            foreach (var c in anim.runtimeAnimatorController.animationClips)
                if (c != null && c.name.ToLowerInvariant().Contains("idle")) { c.SampleAnimation(anim.gameObject, 0f); return; }
        }

        static void Shoot(Camera cam, UniversalAdditionalCameraData data, GameObject go, string path, Action<Camera, string, int, int> render)
        {
            foreach (var t in go.GetComponentsInChildren<Transform>(true)) t.gameObject.layer = Layer;
            foreach (var smr in go.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.forceMatrixRecalculationPerRender = true;
            // Seen from its left, where the mane falls, a little from the front, with the sun on that side.
            var t0 = go.transform;
            Vector3 sun = Vector3.zero;
            float brightest = -1f;
            foreach (var l in UnityEngine.Object.FindObjectsByType<Light>(FindObjectsSortMode.None))
                if (l.type == LightType.Directional && l.enabled && l.intensity > brightest) { brightest = l.intensity; sun = -l.transform.forward; }
            sun = Vector3.ProjectOnPlane(sun, Vector3.up);
            Vector3 face = sun.sqrMagnitude > 1e-4f ? Quaternion.AngleAxis(60f, Vector3.up) * sun.normalized : Vector3.forward;
            t0.rotation = Quaternion.LookRotation(face, Vector3.up);
            Vector3 mid = t0.position + Vector3.up * 1.35f;
            cam.transform.position = mid - t0.right * 9.6f + t0.forward * 2.8f + Vector3.up * 0.35f;
            cam.transform.LookAt(mid);
            data.renderPostProcessing = true;
            cam.backgroundColor = new Color(0.5f, 0.5f, 0.5f);
            render(cam, path + ".png", Width, Height);
            data.renderPostProcessing = false;
            cam.backgroundColor = Color.black;
            render(cam, path + "-black.png", Width, Height);
            cam.backgroundColor = Color.white;
            render(cam, path + "-white.png", Width, Height);
        }
    }
}
