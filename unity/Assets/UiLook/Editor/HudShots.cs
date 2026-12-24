using System;
using System.Collections.Generic;
using System.IO;
using System.Reflection;
using UnityEngine;
using UnityEngine.Rendering;

namespace HorseChapter.UiLook.EditorTools
{
    /// <summary>
    /// CI stills of the on-screen HUD (B703): the camera view with the game's IMGUI drawn over it, at iPhone, iPad and
    /// Android screen sizes, so the font (B700), speech bubbles (B701) and leather buttons (B702) can be checked in
    /// Unity, not only in mocks. IMGUI normally draws only inside a running game's OnGUI; here the editor opens a GUI
    /// frame by hand the way Unity's IMGUIContainer does (internal GUIUtility.BeginContainerFromOwner, BeginGUI, GUIClip parent clip, EndContainer, found by reflection) over a RenderTexture, then
    /// calls the OnGUI of every scene component, then a speech bubble and a row of buttons.
    /// Files: hud-DEVICE.png and hud-DEVICE-talk.png. [shots: hud] asks for them.
    /// </summary>
    public static class HudShots
    {
        // Pixel size, dots per inch and the safe area (Unity's bottom-left origin) of each screen.
        static readonly (string name, int w, int h, float dpi, Rect safe)[] Devices =
        {
            ("iphone", 2532, 1170, 460f, new Rect(141, 63, 2250, 1107)),          // iPhone 13/14, landscape: notch side and home bar
            ("iphone-portrait", 1170, 2532, 460f, new Rect(0, 102, 1170, 2289)),  // notch at the top, home bar at the bottom
            ("ipad", 2160, 1620, 264f, new Rect(0, 0, 2160, 1620)),              // iPad 9th gen, landscape
            ("android", 2400, 1080, 400f, new Rect(0, 0, 2400, 1080)),           // a common 20:9 Android phone
        };

        public static void Shots(string dir)
        {
            var cam = Camera.main;
            if (cam == null) { Debug.Log("[HUD] stills skipped: no camera"); return; }
            var begin = Find(typeof(GUIUtility), "BeginContainerFromOwner", 1);
            var gui = Find(typeof(GUIUtility), "BeginGUI", 3);
            var end = Find(typeof(GUIUtility), "EndContainer", 0);
            var clipType = typeof(GUIUtility).Assembly.GetType("UnityEngine.GUIClip");
            var push = clipType != null ? Find(clipType, "Internal_PushParentClip", 3) : null;
            var pop = clipType != null ? Find(clipType, "Internal_PopParentClip", 0) : null;
            Debug.Log($"[HUD] container {begin != null}, BeginGUI {gui != null}, EndContainer {end != null}, clip {push != null}/{pop != null}");
            if (begin == null || gui == null || end == null || push == null || pop == null) return;
            frame = (begin, gui, end, push, pop);
            foreach (var d in Devices)
            {
                foreach (bool talk in new[] { false, true })
                {
                    string path = Path.Combine(dir, $"hud-{d.name}{(talk ? "-talk" : "")}.png");
                    if (!global::Ranch.EditorTools.ShotFilter.Want(path)) continue;
                    bool sized = ScreenOverride.Begin(d.w, d.h, d.dpi, d.safe);
                    try { One(cam, d.w, d.h, talk, path); }
                    catch (Exception e) { Debug.LogWarning($"[HUD] {path} failed: {e}"); }
                    finally { if (sized || ScreenOverride.W == d.w) ScreenOverride.End(); }
                    if (!sized) Debug.LogWarning($"[HUD] {Path.GetFileName(path)}: the editor kept its own screen size, so this still is the 640 x 480 layout stretched");
                }
            }
        }

        static (MethodInfo begin, MethodInfo gui, MethodInfo end, MethodInfo push, MethodInfo pop) frame;
        static bool noDemo;

        /// <summary>One still of the scene's own on-screen drawing as it stands, at one device's size, without the
        /// sample bubble and buttons. For other features' stills (the opening story's screen, B691).</summary>
        public static bool Still(Camera cam, string path, string device = "iphone")
        {
            if (cam == null || !global::Ranch.EditorTools.ShotFilter.Want(path)) return false;
            if (frame.begin == null)
            {
                var clipType = typeof(GUIUtility).Assembly.GetType("UnityEngine.GUIClip");
                frame = (Find(typeof(GUIUtility), "BeginContainerFromOwner", 1), Find(typeof(GUIUtility), "BeginGUI", 3), Find(typeof(GUIUtility), "EndContainer", 0),
                         clipType != null ? Find(clipType, "Internal_PushParentClip", 3) : null, clipType != null ? Find(clipType, "Internal_PopParentClip", 0) : null);
            }
            if (frame.begin == null || frame.gui == null || frame.end == null || frame.push == null || frame.pop == null) { Debug.Log("[HUD] still skipped: no GUI frame"); return false; }
            foreach (var d in Devices)
            {
                if (d.name != device) continue;
                bool sized = ScreenOverride.Begin(d.w, d.h, d.dpi, d.safe);
                noDemo = true;
                try { One(cam, d.w, d.h, false, path); }
                finally { noDemo = false; if (sized || ScreenOverride.W == d.w) ScreenOverride.End(); }
                return true;
            }
            return false;
        }

        static MethodInfo Find(Type t, string name, int args)
        {
            foreach (var m in t.GetMethods(BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic))
                if (m.Name == name && m.GetParameters().Length == args) return m;
            return null;
        }

        static string Sig(MethodInfo m)
        {
            var names = new List<string>();
            foreach (var p in m.GetParameters()) names.Add(p.ParameterType.Name + " " + p.Name);
            return "(" + string.Join(", ", names) + ")";
        }

        static object[] Args(MethodInfo m, int instanceId)
        {
            var ps = m.GetParameters();
            var a = new object[ps.Length];
            for (int i = 0; i < ps.Length; i++)
            {
                string n = ps[i].Name.ToLowerInvariant();
                if (n.Contains("instance")) a[i] = instanceId;
                else if (ps[i].ParameterType == typeof(int)) a[i] = 0;     // skin mode 0 = game skin, no layout
                else if (ps[i].ParameterType == typeof(bool)) a[i] = false;
                else a[i] = null;
            }
            return a;
        }

        static void One(Camera cam, int w, int h, bool talk, string path)
        {
            var rt = new RenderTexture(w, h, 24, RenderTextureFormat.ARGB32, RenderTextureReadWrite.sRGB);
            rt.Create();
            for (int pass = 0; pass < 2; pass++)
            {
                var request = new RenderPipeline.StandardRequest { destination = rt };
                if (RenderPipeline.SupportsRenderRequest(cam, request)) RenderPipeline.SubmitRenderRequest(cam, request);
                else { cam.targetTexture = rt; cam.Render(); cam.targetTexture = null; }
            }
            var prev = RenderTexture.active;
            RenderTexture.active = rt;
            int calls = 0, fails = 0;
            string firstFail = "";
            GL.PushMatrix();
            GL.LoadPixelMatrix(0, w, h, 0);
            var keepEvent = Event.current;
            var owner = ScriptableObject.CreateInstance<HudOwner>();
            bool begun = false, clipped = false;
            try
            {
                // The way Unity's own IMGUIContainer opens a GUI frame: container, GUI state, then a parent clip.
                var evt = new Event { type = EventType.Repaint, mousePosition = new Vector2(-100, -100) };
                frame.begin.Invoke(null, new object[] { owner });
                begun = true;
                Event.current = evt;
                frame.gui.Invoke(null, new object[] { 0, owner.GetInstanceID(), 0 });
                frame.push.Invoke(null, new object[] { Matrix4x4.identity, Matrix4x4.identity, new Rect(0, 0, w, h) });
                clipped = true;
                Debug.Log($"[HUD] {Path.GetFileName(path)}: Screen {Screen.width}x{Screen.height}, target {w}x{h}");
                // Screen.* drives every HUD layout; if the editor reports another size, scale so the HUD fills the still.
                GUI.matrix = Matrix4x4.Scale(new Vector3(w / (float)Mathf.Max(1, Screen.width), h / (float)Mathf.Max(1, Screen.height), 1f));
                GUI.color = Color.white;
                GUI.skin.font = HorseChapter.Fonts.GameFont.Regular;
                GameSkin.Apply();
                foreach (var mb in UnityEngine.Object.FindObjectsByType<MonoBehaviour>(FindObjectsSortMode.None))
                {
                    if (mb == null || !mb.isActiveAndEnabled) continue;
                    var m = mb.GetType().GetMethod("OnGUI", BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic);
                    if (m == null || m.GetParameters().Length != 0) continue;
                    calls++;
                    try { m.Invoke(mb, null); }
                    catch (Exception e)
                    {
                        fails++;
                        if (firstFail.Length == 0) firstFail = mb.GetType().Name + ": " + (e.InnerException ?? e).Message;
                    }
                    GUI.matrix = Matrix4x4.Scale(new Vector3(w / (float)Mathf.Max(1, Screen.width), h / (float)Mathf.Max(1, Screen.height), 1f));
                    GUI.color = Color.white;
                }
                if (!noDemo) Demo(talk, cam);
            }
            finally
            {
                try { if (clipped) frame.pop.Invoke(null, null); } catch (Exception e) { Debug.LogWarning("[HUD] pop clip: " + e.Message); }
                try { if (begun) frame.end.Invoke(null, null); } catch (Exception e) { Debug.LogWarning("[HUD] end: " + e.Message); }
                Event.current = keepEvent;
                GL.PopMatrix();
                UnityEngine.Object.DestroyImmediate(owner);
            }
            Debug.Log($"[HUD] {Path.GetFileName(path)}: OnGUI of {calls} components, {fails} failed{(fails > 0 ? " (first: " + firstFail + ")" : "")}");
            var tex = new Texture2D(w, h, TextureFormat.RGB24, false);
            tex.ReadPixels(new Rect(0, 0, w, h), 0, 0);
            tex.Apply();
            RenderTexture.active = prev;
            File.WriteAllBytes(path, tex.EncodeToPNG());
            UnityEngine.Object.DestroyImmediate(tex);
            rt.Release();
            UnityEngine.Object.DestroyImmediate(rt);
        }

        // A sample conversation and a row of buttons with the real drawers, so both show even where the scene's own
        // HUD needs a running game.
        static void Demo(bool talk, Camera cam)
        {
            int u = Mathf.Max(13, Ranch.RanchHud.FontBase / 30);
            float bh = Mathf.Max(44f, Ranch.RanchHud.ButtonBase * 0.12f);
            var style = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter };
            if (talk)
            {
                var b = new SpeechBubble();
                b.Say("Every horse deserves a little something. Give two treats to a horse for me, and come and tell me when you have.", "Reward: 30 coins, 18 XP");
                Vector3 head = cam.transform.position + cam.transform.forward * 6f + cam.transform.up * 0.4f;
                b.Draw("Mary, treat shop owner", head, u);
                Ranch.RanchHud.Button(new Rect(bh * 0.5f, Screen.height * 0.42f + bh * 1.25f, bh * 2.6f, bh), "Close", style);
            }
            else
            {
                string[] names = { "Ride", "Tasks", "Bag", "Jump" };
                float x = Screen.width - bh * 0.3f;
                for (int i = 0; i < names.Length; i++)
                {
                    float bw = bh * 2.2f;
                    x -= bw + bh * 0.15f;
                    Ranch.RanchHud.Button(new Rect(x, Screen.height * 0.5f, bw, bh), names[i], style);
                }
            }
        }
    }
}
