using System;
using System.Reflection;
using UnityEditor;
using UnityEngine;

namespace Ranch.EditorTools
{
    /// <summary>
    /// CI stills of the Horses list with a small picture of each horse (B1210; user, Dec 25 2026: "on your horse
    /// inventory, show a small picture"), through the HUD stills: hud-horses-DEVICE.png. [shots: hud-horses] asks for them.
    /// In a running game Economy.Portraits makes each picture over a few frames; the editor has no frames, so here each
    /// picture is made by stepping Portraits' own shoot routine by hand and rendering its camera once.
    /// </summary>
    static class HorseListShots
    {
        [InitializeOnLoadMethod]
        static void Register()
        {
            var panels = HorseChapter.UiLook.EditorTools.HudShots.Panels;
            panels.RemoveAll(p => p.name == "horses");
            panels.Add(("horses", on => Show(on)));
        }

        static void Show(bool on)
        {
            var player = UnityEngine.Object.FindFirstObjectByType<RanchPlayer>();
            if (player == null) { Debug.Log("[HUD] horses list still skipped: no player"); return; }
            var list = player.GetComponent<Market.HorseList>();
            if (list == null && !on) return;
            if (list == null) { list = player.gameObject.AddComponent<Market.HorseList>(); added = list; }
            if (on)
            {
                // RanchHorse finds its needs in Start, which the editor never runs.
                var needs = typeof(RanchHorse).GetProperty("Needs");
                foreach (var h in UnityEngine.Object.FindObjectsByType<RanchHorse>(FindObjectsSortMode.None))
                    if (h.Needs == null && h.GetComponent<HorseNeeds>() != null) needs.SetValue(h, h.GetComponent<HorseNeeds>());
                int made = 0;
                foreach (var h in Market.HorseList.Owned()) if (Picture(h)) made++;
                Debug.Log($"[HUD] horses list: {Market.HorseList.Owned().Count} horses, {made} pictures made");
            }
            list.ForStill(on);
            if (!on && added != null) { UnityEngine.Object.DestroyImmediate(added); added = null; }
        }

        static Market.HorseList added;

        /// <summary>Makes the horse's picture now, the way Portraits.Shoot does over three frames.</summary>
        static bool Picture(RanchHorse h)
        {
            if (Economy.Portraits.For(h) != null) return true;      // asks for it, which makes the Portraits component
            var me = UnityEngine.Object.FindFirstObjectByType<Economy.Portraits>();
            var t = typeof(Economy.Portraits);
            const BindingFlags F = BindingFlags.Instance | BindingFlags.NonPublic;
            var shoot = t.GetMethod("Shoot", F);
            var done = t.GetField("done", F)?.GetValue(me) as System.Collections.Generic.Dictionary<string, RenderTexture>;
            var queue = t.GetField("queue", F)?.GetValue(me) as System.Collections.Generic.Queue<(string, RanchHorse, int)>;
            if (me == null || shoot == null || done == null || queue == null) { Debug.Log("[HUD] horses list: Portraits changed, no picture"); return false; }
            queue.Clear();
            string key = "own|" + h.gameObject.name + "|" + h.coatIndex;
            var run = shoot.Invoke(me, new object[] { (key, h, h.coatIndex) }) as System.Collections.IEnumerator;
            if (run == null) return false;
            bool ok = false;
            try
            {
                // Frame one sets up the stand, camera and lamp; frame two frames the horse by its size.
                if (run.MoveNext() && run.MoveNext())
                {
                    var camGo = GameObject.Find("PortraitCamera");
                    var cam = camGo != null ? camGo.GetComponent<Camera>() : null;
                    if (cam != null && cam.targetTexture != null)
                    {
                        foreach (var smr in UnityEngine.Object.FindObjectsByType<SkinnedMeshRenderer>(FindObjectsSortMode.None))
                            if (smr.gameObject.layer == 31) smr.forceMatrixRecalculationPerRender = true;
                        // URP in the editor draws a camera through a render request (as HudShots does), not cam.Render().
                        // A plain (no MSAA) target, like HudShots': the render request left Portraits' MSAA one empty.
                        var made = cam.targetTexture;
                        cam.targetTexture = null;
                        var rt = new RenderTexture(made.width, made.height, 24, RenderTextureFormat.ARGB32, RenderTextureReadWrite.sRGB) { name = made.name };
                        rt.Create();
                        made.Release();
                        UnityEngine.Object.DestroyImmediate(made);
                        for (int pass = 0; pass < 2; pass++)
                        {
                            var request = new UnityEngine.Rendering.RenderPipeline.StandardRequest { destination = rt };
                            if (UnityEngine.Rendering.RenderPipeline.SupportsRenderRequest(cam, request)) UnityEngine.Rendering.RenderPipeline.SubmitRenderRequest(cam, request);
                            else { cam.targetTexture = rt; cam.Render(); cam.targetTexture = null; }
                        }
                        done[key] = rt;
                        ok = true;
                    }
                }
            }
            catch (Exception e) { Debug.LogWarning("[HUD] horses list picture failed: " + e.Message); }
            // Clear up by hand: the routine's own last step uses Destroy, which the editor refuses.
            foreach (var n in new[] { "PortraitCamera", "PortraitLight", "PortraitStand" })
                for (var go = GameObject.Find(n); go != null; go = GameObject.Find(n)) UnityEngine.Object.DestroyImmediate(go);
            t.GetField("busy", F)?.SetValue(me, false);
            return ok;
        }
    }
}
