using System;
using System.IO;
using UnityEngine;
using UnityEngine.Rendering;

namespace Creator.EditorTools
{
    /// <summary>
    /// CI pictures of the character creator's picks (B225), rendered in the editor from the built scene: the
    /// girl and boy riders in different looks on the starter horse, and the starter horse in every coat and
    /// both leather colors. Files: creator-rider-*.png and creator-coat-*.png next to the ranch screenshots.
    /// </summary>
    public static class CreatorShots
    {
        static readonly string[][] Looks =
        {
            new[] { "sex=girl", "skin=white", "hair=braid", "hairColor=blonde", "shirt=horseTee", "pants=englishJods", "shoes=shortEnglishBoots" },
            new[] { "sex=girl", "skin=black", "hair=pigtails", "hairColor=black", "shirt=bluePlaid", "pants=westernJeans", "shoes=longWesternBoots" },
            new[] { "sex=girl", "skin=white", "hair=wavyBob", "hairColor=brown", "shirt=horseSweater", "pants=jeanShorts", "shoes=longWesternBoots" },
            new[] { "sex=boy", "skin=white", "hair=prettyShort", "hairColor=brown", "shirt=redPlaid", "pants=westernJeans", "shoes=longWesternBoots" },
            new[] { "sex=boy", "skin=black", "hair=shortPonytail", "hairColor=black", "shirt=horseTee", "pants=englishJods", "shoes=shortEnglishBoots" },
        };

        /// <summary>Direction toward the sun.</summary>
        static Vector3 SunDir()
        {
            Light sun = RenderSettings.sun;
            if (sun == null)
                foreach (var l in UnityEngine.Object.FindObjectsByType<Light>(FindObjectsSortMode.None))
                    if (l.type == LightType.Directional && l.enabled && (sun == null || l.intensity > sun.intensity)) sun = l;
            return sun != null ? -sun.transform.forward : Vector3.zero;
        }

        public static void Shots(string dir)
        {
            var look = PlayerLook.Instance != null ? PlayerLook.Instance : UnityEngine.Object.FindFirstObjectByType<PlayerLook>();
            var cam = Camera.main;
            if (look == null || cam == null || look.Starter == null) { Debug.LogWarning("[Creator] shots skipped: no look, camera or starter"); return; }
            Transform t = look.Starter.transform;
            Vector3 keepPos = cam.transform.position;
            Quaternion keepRot = cam.transform.rotation;
            float keepFov = cam.fieldOfView;
            try
            {
                cam.fieldOfView = 36f;
                for (int i = 0; i < Looks.Length; i++)
                {
                    foreach (var kv in Looks[i]) { var p = kv.Split('='); CreatorLook.Set(p[0], p[1]); }
                    CreatorLook.Set("coat", CreatorLook.Coats[i % CreatorLook.Coats.Length]);
                    CreatorLook.Set("tackColor", i % 2 == 0 ? "brown" : "black");
                    look.ApplyRider();
                    look.ApplyHorse();
                    look.Player.SeatRider(look.Starter);
                    var ra = look.Player.riderFigure.GetComponent<Animator>();
                    try { if (ra != null) { ra.Rebind(); ra.SetBool("Riding", true); ra.Update(0f); ra.Update(0.4f); ra.Update(0.4f); } }
                    catch (Exception e) { Debug.LogWarning("[Creator] rider pose failed: " + e.Message); }
                    cam.transform.position = t.position + t.right * 3.9f + Vector3.up * 1.75f + t.forward * 0.9f;
                    cam.transform.LookAt(t.position + Vector3.up * 1.55f);
                    Render(cam, Path.Combine(dir, $"creator-rider-{i + 1}.png"), 1280, 720);
                    cam.transform.position = t.position + t.forward * 3.6f + Vector3.up * 1.9f + t.right * 0.7f;
                    cam.transform.LookAt(t.position + Vector3.up * 1.7f);
                    Render(cam, Path.Combine(dir, $"creator-rider-{i + 1}-front.png"), 1280, 720);
                    look.Player.SeatRider(null);
                }
                cam.fieldOfView = 38f;
                for (int c = 0; c < CreatorLook.Coats.Length; c++)
                {
                    CreatorLook.Set("coat", CreatorLook.Coats[c]);
                    CreatorLook.Set("tackColor", c % 2 == 0 ? "brown" : "black");
                    look.ApplyHorse();
                    cam.transform.position = t.position - t.right * 5.2f + Vector3.up * 1.5f + t.forward * 1.2f;
                    cam.transform.LookAt(t.position + Vector3.up * 1.1f);
                    Render(cam, Path.Combine(dir, $"creator-coat-{CreatorLook.Coats[c]}.png"), 960, 540);
                }
                // From the horse's sunlit side, so its coat and leather are seen in the light (B1314).
                Vector3 lit = t.right * (Vector3.Dot(t.right, SunDir()) >= 0f ? 1f : -1f);
                // The six breeds a new profile picks from, in their first and last colors, and in tack (B1313).
                CreatorLook.Set("tackColor", "brown");
                foreach (var breed in CreatorLook.Breeds)
                {
                    CreatorLook.Set("breed", breed);
                    if (look.Build == null) { Debug.LogError("[Creator] no starter build for " + breed); continue; }
                    foreach (int c in new[] { 0, look.Coats.Length - 1 })
                    {
                        CreatorLook.Set("coat", look.Coats[c]);
                        CreatorLook.Set("tackStyle", c == 0 ? "western" : "english");
                        look.ApplyHorse();
                        var hb = look.Starter.GetComponent<Breeds.HorseBreed>();
                        if (hb != null) hb.PoseNow();
                        foreach (var r in look.Starter.GetComponentsInChildren<SkinnedMeshRenderer>(true)) r.forceMatrixRecalculationPerRender = true;
                        cam.transform.position = t.position + lit * 5.4f + Vector3.up * 1.6f + t.forward * 1.2f;
                        cam.transform.LookAt(t.position + Vector3.up * 1.15f + t.forward * 0.2f);
                        Render(cam, Path.Combine(dir, $"creator-breed-{breed.Replace(" ", "").ToLowerInvariant()}-{(c == 0 ? "western" : "english")}.png"), 1280, 720);
                    }
                }
                foreach (var k in new[] { "breed", "coat", "tackStyle" }) CreatorLook.Set(k, "");
                look.ApplyHorse();
                // The two tack sets on the starter, as the creator shows them (B1596).
                CreatorLook.Set("coat", "chestnut");
                foreach (var style in CreatorLook.TackStyles)
                    foreach (var leather in CreatorLook.TackColors)
                    {
                        CreatorLook.Set("tackStyle", style);
                        CreatorLook.Set("tackColor", leather);
                        look.ApplyHorse();
                        cam.transform.position = t.position + lit * 4.2f + Vector3.up * 1.6f + t.forward * 1.2f;
                        cam.transform.LookAt(t.position + Vector3.up * 1.15f + t.forward * 0.15f);
                        Render(cam, Path.Combine(dir, $"creator-tack-{style}-{leather}.png"), 1280, 720);
                    }
                foreach (var k in new[] { "tackStyle", "tackColor" }) CreatorLook.Set(k, "");
                // What the creator screen shows behind its panel (the panel is drawn in by hand later):
                // the old aim (subject under the panel) and the new one, on the You and Horse pages.
                foreach (var k in new[] { "sex", "coat" }) CreatorLook.Set(k, "");
                look.ApplyRider();
                look.ApplyHorse();
                var st = new CreatorStage(look);
                var fig = look.Figure;
                st.PlaceFigure(fig);
                var fa = fig != null ? fig.GetComponent<Animator>() : null;
                try { if (fa != null) { fa.Rebind(); fa.SetBool("Riding", false); fa.Update(0f); fa.Update(0.3f); } } catch (Exception) { }
                cam.fieldOfView = 40f;
                float aspect = 2160f / 1620f;                      // the user's iPad
                cam.aspect = aspect;
                st.Aim(cam, false, 0f, 8f, -0.42f);
                Render(cam, Path.Combine(dir, "creator-screen-you-before.png"), 1080, 810);
                st.Aim(cam, false, 0f, 8f, 0.42f);
                Render(cam, Path.Combine(dir, "creator-screen-you.png"), 1080, 810);
                st.PlaceHorse();
                st.Aim(cam, true, 0f, 8f, 0.42f);
                Render(cam, Path.Combine(dir, "creator-screen-horse.png"), 1080, 810);
                st.RestoreHorse();
                cam.ResetAspect();
                if (fig != null) fig.SetActive(false);
            }
            finally
            {
                foreach (var k in new[] { "sex", "skin", "hair", "hairColor", "shirt", "pants", "shoes", "coat", "tackColor", "tackStyle", "breed" }) CreatorLook.Set(k, "");
                look.ApplyRider();
                look.ApplyHorse();
                cam.transform.SetPositionAndRotation(keepPos, keepRot);
                cam.fieldOfView = keepFov;
            }
        }

        static void Render(Camera cam, string outPath, int width, int height)
        {
            if (!global::Ranch.EditorTools.ShotFilter.Want(outPath)) return;   // only the stills this build asks for (B610)
            var rt = new RenderTexture(width, height, 24, RenderTextureFormat.ARGB32, RenderTextureReadWrite.sRGB);
            rt.Create();
            for (int pass = 0; pass < 2; pass++)
            {
                var request = new RenderPipeline.StandardRequest { destination = rt };
                if (RenderPipeline.SupportsRenderRequest(cam, request)) RenderPipeline.SubmitRenderRequest(cam, request);
                else { cam.targetTexture = rt; cam.Render(); cam.targetTexture = null; }
            }
            var prev = RenderTexture.active;
            RenderTexture.active = rt;
            var tex = new Texture2D(width, height, TextureFormat.RGB24, false);
            tex.ReadPixels(new Rect(0, 0, width, height), 0, 0);
            tex.Apply();
            RenderTexture.active = prev;
            string full = Path.GetFullPath(outPath);
            Directory.CreateDirectory(Path.GetDirectoryName(full));
            File.WriteAllBytes(full, tex.EncodeToPNG());
            UnityEngine.Object.DestroyImmediate(tex);
            rt.Release();
            Debug.Log($"[Creator] screenshot -> {full}");
        }
    }
}
