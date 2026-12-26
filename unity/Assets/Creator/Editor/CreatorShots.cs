using System;
using System.Collections.Generic;
using System.IO;
using System.Reflection;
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
            new[] { "sex=boy", "skin=white", "hair=prettyShort", "hairColor=brown", "shirt=navyShowCoat", "pants=englishJods", "shoes=shortEnglishBoots" },
            new[] { "sex=girl", "skin=white", "hair=ponytail", "hairColor=brown", "shirt=navyShowCoat", "pants=englishJods", "shoes=shortEnglishBoots" },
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
                    DrawAsPosed(look.Player.riderFigure.gameObject);
                    Seat(ra);
                    cam.transform.position = t.position + t.right * 3.9f + Vector3.up * 1.75f + t.forward * 0.9f;
                    cam.transform.LookAt(t.position + Vector3.up * 1.55f);
                    Render(cam, Path.Combine(dir, $"creator-rider-{i + 1}.png"), 1280, 720);
                    cam.transform.position = t.position + t.forward * 3.6f + Vector3.up * 1.9f + t.right * 0.7f;
                    cam.transform.LookAt(t.position + Vector3.up * 1.7f);
                    Render(cam, Path.Combine(dir, $"creator-rider-{i + 1}-front.png"), 1280, 720);
                    // The shirt in the saddle: the collar and buttons close up, from the front and the side.
                    cam.transform.position = t.position + t.forward * 1.5f + Vector3.up * 2.35f + t.right * 0.5f;
                    cam.transform.LookAt(t.position + Vector3.up * 2.15f);
                    Render(cam, Path.Combine(dir, $"creator-rider-{i + 1}-shirt.png"), 1280, 720);
                    cam.transform.position = t.position + t.right * 1.5f + Vector3.up * 2.35f + t.forward * 0.6f;
                    cam.transform.LookAt(t.position + Vector3.up * 2.15f);
                    Render(cam, Path.Combine(dir, $"creator-rider-{i + 1}-shirt-side.png"), 1280, 720);
                    UnityEditor.AnimationMode.StopAnimationMode();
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
                foreach (var k in new[] { "sex", "skin", "hair", "hairColor", "shirt", "pants", "shoes", "coat", "tackColor" }) CreatorLook.Set(k, "");
                look.ApplyRider();
                look.ApplyHorse();
                var st = new CreatorStage(look);
                Pieces(look, cam, st, dir);
                Pages(look, cam, st, dir);
                cam.ResetAspect();
                if (look.Figure != null) look.Figure.SetActive(false);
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

        /// <summary>In the editor a skinned mesh keeps the pose it was first drawn in, so a shirt drawn before and the collar
        /// just put on it were in two different poses, and one sank into the other (build 3213).</summary>
        static void DrawAsPosed(GameObject fig)
        {
            foreach (var r in fig.GetComponentsInChildren<SkinnedMeshRenderer>(true)) r.forceMatrixRecalculationPerRender = true;
        }

        /// <summary>Poses the rider with the riding clip. Animator.Update moves nobody in the editor, so without this the
        /// rider stood straight-legged in the saddle (same fix as CameraView's ViewShots). The caller ends animation mode.</summary>
        static void Seat(Animator a)
        {
            try
            {
                if (a == null || a.runtimeAnimatorController == null) return;
                AnimationClip sit = null;
                foreach (var c in a.runtimeAnimatorController.animationClips) if (c != null && c.name.Contains("Sit")) { sit = c; break; }
                if (sit == null) { Debug.LogWarning("[Creator] no riding clip for the stills"); return; }
                UnityEditor.AnimationMode.StartAnimationMode();
                UnityEditor.AnimationMode.BeginSampling();
                UnityEditor.AnimationMode.SampleAnimationClip(a.gameObject, sit, sit.length * 0.5f);
                UnityEditor.AnimationMode.EndSampling();
            }
            catch (Exception e) { Debug.LogWarning("[Creator] rider pose failed: " + e.Message); }
        }

        /// <summary>Puts on a look and stands the rider on the stage.</summary>
        static GameObject Dress(PlayerLook look, CreatorStage st, string picks)
        {
            foreach (var kv in picks.Split(' ')) { var p = kv.Split('='); CreatorLook.Set(p[0], p[1]); }
            look.ApplyRider();
            var fig = look.Figure;
            foreach (var f in new[] { look.riderF, look.riderM }) if (f != null && f != fig) f.SetActive(false);
            st.PlaceFigure(fig);
            DrawAsPosed(fig);
            var a = fig.GetComponent<Animator>();
            try { if (a != null) { a.Rebind(); a.SetBool("Riding", false); a.Update(0f); a.Update(0.3f); } }
            catch (Exception e) { Debug.LogWarning("[Creator] rider pose failed: " + e.Message); }
            return fig;
        }

        /// <summary>The pieces the user's notes were about (B1592, B1593, B1598):
        /// creator-piece-NAME.png, and -back for the hair.</summary>
        static void Pieces(PlayerLook look, Camera cam, CreatorStage st, string dir)
        {
            void View(string name, float yaw, float up, float far)
            {
                Vector3 at = st.stage + Vector3.up * up, dir3 = Quaternion.Euler(0f, yaw, 0f) * st.fwd;
                cam.fieldOfView = 30f;
                cam.aspect = 0.75f;
                cam.transform.position = at + dir3 * far + Vector3.up * 0.1f;
                cam.transform.LookAt(at);
                Render(cam, Path.Combine(dir, "creator-piece-" + name + ".png"), 900, 1200);
            }
            const string outfit = " skin=white shirt=redPlaid pants=westernJeans shoes=longWesternBoots";
            foreach (string color in new[] { "blonde", "red" })
            {
                Dress(look, st, "sex=girl hair=pigtails hairColor=" + color + outfit);
                View("pigtails-" + color, 25f, 1.45f, 1.7f);
                View("pigtails-" + color + "-back", 160f, 1.45f, 1.7f);
            }
            foreach (string hair in new[] { "long", "ponytail", "braid", "wavyBob" })
            {
                Dress(look, st, "sex=girl hair=" + hair + " hairColor=red" + outfit);
                View("red-" + hair, 25f, 1.5f, 1.5f);
            }
            foreach (string sex in new[] { "boy", "girl" })
            {
                Dress(look, st, $"sex={sex} hair={(sex == "boy" ? "prettyShort" : "ponytail")} hairColor={(sex == "boy" ? "red" : "brown")} skin=white shirt=horseTee pants=jeanShorts shoes=shortEnglishBoots");
                View("shorts-" + sex, 0f, 0.92f, 4.2f);
                View("shorts-" + sex + "-side", 65f, 0.92f, 4.2f);
                Dress(look, st, $"sex={sex} skin=white shirt=redPlaid pants=westernJeans shoes=longWesternBoots");
                View("jeans-" + sex, 0f, 0.92f, 4.2f);
                View("jeans-" + sex + "-boots", 25f, 0.3f, 1.8f);
                foreach (string shirt in new[] { "redPlaid", "horseSweater", "horseTee" })
                {
                    Dress(look, st, $"sex={sex} skin=white shirt={shirt} pants=westernJeans shoes=longWesternBoots");
                    View($"shirt-{shirt}-{sex}", 0f, 1.25f, 2f);
                    View($"shirt-{shirt}-{sex}-side", 60f, 1.25f, 2f);
                }
            }
            // The boy's collar and buttons up close, on other shirts of the same model, and the lapels of the coats and blazers.
            foreach (string shirt in new[] { "redPlaid", "bluePlaid", "whiteShowShirt", "navyShowCoat", "camelBlazer", "denimJacket" })
            {
                Dress(look, st, $"sex=boy skin=white hair=prettyShort hairColor=brown shirt={shirt} pants=westernJeans shoes=longWesternBoots");
                View($"collar-{shirt}", 0f, 1.45f, 1.1f);
                View($"collar-{shirt}-side", 50f, 1.45f, 1.1f);
                View($"collar-{shirt}-whole", 20f, 1.2f, 2f);      // cuffs and hem
            }
            foreach (string shirt in new[] { "redPlaid", "bluePlaid", "whiteShowShirt", "navyShowCoat", "camelBlazer", "denimJacket" })
            {
                Dress(look, st, $"sex=girl skin=white hair=ponytail hairColor=brown shirt={shirt} pants=westernJeans shoes=longWesternBoots");
                View($"buttons-{shirt}", 0f, 1.3f, 1.4f);
                View($"buttons-{shirt}-side", 40f, 1.3f, 1.4f);
                View($"buttons-{shirt}-whole", 20f, 1.1f, 2f);
            }
            foreach (var k in new[] { "sex", "skin", "hair", "hairColor", "shirt", "pants", "shoes" }) CreatorLook.Set(k, "");
        }

        /// <summary>The creator screen itself, buttons and all, on each page and screen shape (B1594, B1598):
        /// creator-page-PAGE-DEVICE.png.</summary>
        static void Pages(PlayerLook look, Camera cam, CreatorStage st, string dir)
        {
            // Only this screen draws: in the game the menu behind it covers the rest.
            var others = new List<MonoBehaviour>();
            foreach (var mb in UnityEngine.Object.FindObjectsByType<MonoBehaviour>(FindObjectsSortMode.None))
                if (mb != null && mb.enabled && mb.GetType().GetMethod("OnGUI", BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic) != null) others.Add(mb);
            foreach (var mb in others) mb.enabled = false;
            CreatorLook.Set("breed", CreatorLook.Breeds[0]);          // as a new profile opens it, with the Breed row
            look.ApplyHorse();
            try
            {
                foreach (string device in new[] { "iphone-portrait", "android-small", "ipad-portrait", "iphone", "ipad" })
                    for (int page = 0; page < 3; page++)
                    {
                        string path = Path.Combine(dir, $"creator-page-{new[] { "you", "horse", "names" }[page]}-{device}.png");
                        if (!global::Ranch.EditorTools.ShotFilter.Want(path)) continue;
                        Dress(look, st, page == 2 ? "sex=boy hair=prettyShort shirt=horseTee pants=jeanShorts shoes=shortEnglishBoots" : "sex=girl hair=pigtails hairColor=red shirt=bluePlaid pants=westernJeans shoes=longWesternBoots");
                        var d = HorseChapter.UiLook.EditorTools.HudShots.Device(device);
                        if (page == 1) st.PlaceHorse();
                        var screen = CharacterCreator.Preview(look, page);
                        try
                        {
                            GameScreen.Simulate(d.w, d.h, d.dpi, d.safe);
                            Rect free = CharacterCreator.FreeView();
                            GameScreen.StopSimulating();
                            cam.aspect = d.w / (float)d.h;
                            st.Aim(cam, page == 1, 0f, 8f, free);
                            Debug.Log($"[Creator] page {page} on {device}: rider on screen {OnScreen(cam, look.Figure, free)}");
                            HorseChapter.UiLook.EditorTools.HudShots.Still(cam, path, device);
                        }
                        finally
                        {
                            GameScreen.StopSimulating();
                            UnityEngine.Object.DestroyImmediate(screen.gameObject);
                            if (page == 1) st.RestoreHorse();
                        }
                    }
            }
            finally { foreach (var mb in others) if (mb != null) mb.enabled = true; }
        }

        /// <summary>Whether the rider, head to boots, is inside the free part of the screen, in words for the log.</summary>
        static string OnScreen(Camera cam, GameObject fig, Rect free)
        {
            var a = fig.GetComponent<Animator>();
            Transform head = a.GetBoneTransform(HumanBodyBones.Head), foot = a.GetBoneTransform(HumanBodyBones.LeftFoot);
            Vector3 top = cam.WorldToViewportPoint(head.position + Vector3.up * 0.22f), sole = cam.WorldToViewportPoint(foot.position + Vector3.down * 0.1f);
            bool ok = free.Contains((Vector2)top) && free.Contains((Vector2)sole);
            return $"{sole.y:0.00} to {top.y:0.00}, free part {free.yMin:0.00} to {free.yMax:0.00}: {(ok ? "all in view" : "FAIL, cut off")}";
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
