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
            // Every check build draws the list with long names and measures its rows (B1791).
            var checks = HorseChapter.UiLook.EditorTools.HudShots.Checks;
            checks.RemoveAll(c => c.panel == "horses");
            checks.Add(("horses", Bad));
            panels.RemoveAll(p => p.name == "family");
            panels.Add(("family", on => Family(on)));
        }

        /// <summary>The family page (B1532) of the first horse in the list, with a made-up family: hud-family-DEVICE.png.</summary>
        static void Family(bool on)
        {
            Backlog.Lineage.Still = null;
            Show(on);
            var player = UnityEngine.Object.FindFirstObjectByType<RanchPlayer>();
            var list = player != null ? player.GetComponent<Market.HorseList>() : null;
            var owned = on && list != null ? Market.HorseList.Owned() : null;
            if (owned == null || owned.Count == 0) return;
            string key = owned[0].gameObject.name;
            var all = new System.Collections.Generic.Dictionary<string, Backlog.Lineage.Kin>();
            void Add(string k, string name, string breed, string coat, string sex, string dam = "", string sire = "", int day = 0) =>
                all[k] = new Backlog.Lineage.Kin { key = k, name = name, breed = breed, coat = coat, sex = sex, dam = dam, sire = sire, day = day };
            Add(key, "Juniper", "Quarter Horse and Morgan cross", "chestnut", "mare", "m", "stud:Copper Creek:Morgan", 21);
            Add("m", "Clover", "Quarter Horse", "sorrel", "mare", "mm", "stud:Big Sky:Quarter Horse", 9);
            Add("stud:Copper Creek:Morgan", "Copper Creek", "Morgan", "bay", "stallion");
            Add("mm", "Old Biscuit", "Mustang", "grulla", "mare");
            Add("stud:Big Sky:Quarter Horse", "Big Sky", "Quarter Horse", "palomino", "stallion");
            Add("stud:Northwind:Tennessee Walking Horse", "Northwind", "Tennessee Walking Horse", "black", "stallion");
            Add("c1", "Pepper", "Quarter Horse and Tennessee Walking Horse cross", "bay", "stallion", key, "stud:Northwind:Tennessee Walking Horse", 30);
            Add("c2", "Ginger", "Quarter Horse and Tennessee Walking Horse cross", "chestnut", "mare", key, "stud:Northwind:Tennessee Walking Horse", 38);
            Add("c3", "Chestnut filly", "Quarter Horse and Morgan cross", "chestnut", "filly", key, "stud:Copper Creek:Morgan", 44);
            Backlog.Lineage.Still = all;
            list.FamilyForStill(key);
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
            // The first horse gets a name that wraps while the picture is taken.
            if (renamed != null) { renamed.displayName = oldName; renamed = null; }
            if (on)
            {
                var owned = Market.HorseList.Owned();
                if (owned.Count > 0) { renamed = owned[0].Needs; oldName = renamed.displayName; renamed.displayName = LongName; }
            }
            list.ForStill(on);
            if (!on && added != null) { UnityEngine.Object.DestroyImmediate(added); added = null; }
        }

        static Market.HorseList added;
        const string LongName = "Shetland pony chestnut stallion from the far side of the mountain";
        static HorseNeeds renamed;
        static string oldName;

        /// <summary>What is wrong with the rows as drawn: words past their own row or over the row's other words.</summary>
        static string Bad()
        {
            var d = Market.HorseList.Drawn;
            if (d.Count == 0) return Market.HorseList.Owned().Count == 0 ? null : "no horse was listed";
            for (int i = 0; i < d.Count; i++)
            {
                if (d[i].words.yMax > d[i].row.yMax + 0.5f || d[i].words.xMax > d[i].row.xMax + 0.5f) return "a horse's words run out of its row";
                if (i > 0 && d[i].words.y < d[i - 1].words.yMax - 0.5f) return "a horse's words sit on the words above them";
            }
            return null;
        }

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
