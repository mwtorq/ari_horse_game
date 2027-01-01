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
    /// foal-parents-*.png: a mare, a stallion and their grown and newborn foal, for the looks from both parents (B1514).
    /// foal-birth-*.png: the mare lying in stall 3 with the newborn, the newborn halfway up, and the first milk.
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
            try { Parents(dir, cam, player, render); }
            catch (Exception e) { Debug.LogWarning("[Backlog] foal parents stills failed: " + e); }
            finally { cam.transform.SetPositionAndRotation(keepPos, keepRot); }
            try { Siblings(dir, cam, player, render); }
            catch (Exception e) { Debug.LogWarning("[Backlog] foal siblings stills failed: " + e); }
            finally { cam.transform.SetPositionAndRotation(keepPos, keepRot); FoalMarks.Done(); }
            float fov = cam.fieldOfView;
            try { Birth(dir, cam, render); }
            catch (Exception e) { Debug.LogWarning("[Backlog] foal birth stills failed: " + e); }
            finally { cam.transform.SetPositionAndRotation(keepPos, keepRot); cam.fieldOfView = fov; }
        }

        /// <summary>A copy of a breed in one of its coats; or a foal of two: that breed blended half way to another.</summary>
        static GameObject Horse(string breed, int coat, Vector3 at, Quaternion rot, float young, string other = null, string wears = null, FoalMarks marks = null, FoalGenes genes = null, string name = null)
        {
            var src = HorseDealer.Template(breed);
            if (src == null) { Debug.LogWarning("[Backlog] no herd horse for " + breed); return null; }
            var go = Copy(src, at, rot, 1f);
            if (name != null) go.name = name;
            var h = go.GetComponent<RanchHorse>();
            if (other != null) go.transform.localScale *= FoalLooks.Blend(h, other, 0.5f, marks?.shape);
            go.transform.localScale *= Mathf.Lerp(1f, Breeding.BornSize, young);
            if (wears == null || !FoalLooks.Wear(h, wears, coat, other != null, marks, genes)) h.coatIndex = coat;
            h.ApplyCoat();
            h.SetTack(false);
            var hb = go.GetComponent<Breeds.HorseBreed>();
            if (hb != null) hb.PoseNow();
            if (young > 0f)
            {
                var fb = go.AddComponent<FoalBuild>();
                fb.SetAge(young);
                fb.Init();
                fb.Apply();
            }
            return go;
        }

        /// <summary>Two pairs of parents, each with their newborn and with the same foal grown up.</summary>
        static void Parents(string dir, Camera cam, RanchPlayer player, Action<Camera, string> render)
        {
            var pairs = new[] { ("Friesian", "Arabian"), ("Quarter Horse", "Clydesdale") };
            Vector3 fwd = player.transform.forward, right = player.transform.right;
            foreach (var (a, b) in pairs)
            {
                var made = new System.Collections.Generic.List<GameObject>();
                try
                {
                    var ta = HorseDealer.Template(a);
                    var tb = HorseDealer.Template(b);
                    if (ta == null || tb == null) { Debug.LogWarning($"[Backlog] foal parents: no {a} or {b}"); continue; }
                    var rng = new System.Random(7);
                    string ca = Breeds.BreedCatalog.Find(a).coats[0].name.ToLowerInvariant(), cb = Breeds.BreedCatalog.Find(b).coats[0].name.ToLowerInvariant();
                    var genes = FoalGenes.Cross(FoalGenes.FromCoat(ca, a, "dam"), FoalGenes.FromCoat(cb, b, "sire"), rng);
                    if (!genes.Pick(a, ca, b, cb, rng, out string wears, out int coat)) { wears = a; coat = 0; }
                    Vector3 mid = player.transform.position + fwd * 8f;
                    Quaternion face = Quaternion.LookRotation(right, Vector3.up);
                    made.Add(Horse(a, 0, Ground(mid - right * 4.4f), face, 0f));
                    made.Add(Horse(a, coat, Ground(mid - right * 1.5f), face, 1f, b, wears));
                    made.Add(Horse(a, coat, Ground(mid + right * 1.0f), face, 0f, b, wears));
                    made.Add(Horse(b, 0, Ground(mid + right * 4.0f), face, 0f));
                    cam.transform.position = Ground(mid) - fwd * 8.6f + Vector3.up * 1.5f;
                    cam.transform.LookAt(Ground(mid) + Vector3.up * 0.9f);
                    string file = $"foal-parents-{a.Replace(" ", "").ToLowerInvariant()}-{b.Replace(" ", "").ToLowerInvariant()}";
                    Hooves(file + " as placed", made);
                    foreach (var g in made) if (g != null) Ranch.RanchHoofIK.PoseNow(g);         // hooves fitted to the ground, as in the game
                    render(cam, Path.Combine(dir, file + ".png"));
                    Hooves(file, made);
                    // The same with the ground drawn to the pixel: shows whether hooves that seem to hang in the air
                    // stand on the real ground, drawn too low by the terrain's coarse mesh.
                    var lands = UnityEngine.Object.FindObjectsByType<Terrain>(FindObjectsSortMode.None);
                    var was = Array.ConvertAll(lands, t => t.heightmapPixelError);
                    foreach (var t in lands) t.heightmapPixelError = 1f;
                    render(cam, Path.Combine(dir, file + "-fineground.png"));
                    for (int i = 0; i < lands.Length; i++) lands[i].heightmapPixelError = was[i];
                    Debug.Log($"[Backlog] foal parents: {a} {ca} x {b} {cb} = {string.Join("/", genes.Looks())}, genes {genes}, wears {wears} coat {coat}");
                }
                finally { foreach (var g in made) if (g != null) UnityEngine.Object.DestroyImmediate(g); }
            }
            // Coats by the rules of the genes, counted: two chestnuts must give chestnut every time.
            foreach (var (x, y) in new[] { ("chestnut", "chestnut"), ("bay", "black"), ("palomino", "palomino"), ("dapple gray", "chestnut"), ("pinto", "bay") })
            {
                var count = new System.Collections.Generic.SortedDictionary<string, int>();
                var rng = new System.Random(11);
                for (int i = 0; i < 400; i++)
                {
                    string look = FoalGenes.Cross(FoalGenes.FromCoat(x, null, "d" + i), FoalGenes.FromCoat(y, null, "s" + i), rng).Looks()[0];
                    count[look] = count.TryGetValue(look, out int c) ? c + 1 : 1;
                }
                var line = new System.Text.StringBuilder();
                foreach (var kv in count) line.Append($" {kv.Key} {kv.Value / 4f:0}%");
                Debug.Log($"[Backlog] foal coats, {x} x {y}:{line}");
            }
        }

        /// <summary>Five foals of the same two parents, grown and newborn (B1532): each must look like itself. Made the
        /// way Breeding.Born makes them, one after the other.</summary>
        static void Siblings(string dir, Camera cam, RanchPlayer player, Action<Camera, string> render)
        {
            var pairs = new[] { ("Quarter Horse", "sorrel", "Morgan", "bay"), ("Mustang", "pinto", "Quarter Horse", "bay"), ("Appaloosa", "blanket", "Arabian", "bay") };
            Vector3 fwd = player.transform.forward, right = player.transform.right;
            foreach (var (a, ca, b, cb) in pairs)
            {
                if (HorseDealer.Template(a) == null || HorseDealer.Template(b) == null) { Debug.LogWarning($"[Backlog] foal siblings: no {a} or {b}"); continue; }
                string file = $"foal-siblings-{a.Replace(" ", "").ToLowerInvariant()}-{b.Replace(" ", "").ToLowerInvariant()}";
                var before = new System.Collections.Generic.List<FoalMarks>();
                var made = new System.Collections.Generic.List<GameObject>();
                try
                {
                    var foals = new System.Collections.Generic.List<(string breed, string other, string wears, int coat, FoalMarks marks, FoalGenes genes)>();
                    for (int i = 0; i < 5; i++)
                    {
                        var rng = new System.Random(FoalGenes.Seed(file + i));
                        var genes = FoalGenes.Cross(FoalGenes.FromCoat(ca, a, "dam"), FoalGenes.FromCoat(cb, b, "sire"), rng);
                        if (!genes.Solid().Pick(a, ca, b, cb, rng, out string wears, out int coat)) { wears = a; coat = 0; }
                        var marks = FoalMarks.Make(FoalMarks.WhiteOf(a, ca), FoalMarks.WhiteOf(b, cb), genes, Breeds.BreedCatalog.Find(wears).coats[coat].Hair, rng, before);
                        before.Add(marks);
                        bool first = rng.Next(2) == 0;
                        foals.Add((first ? a : b, first ? b : a, wears, coat, marks, genes));
                        Debug.Log($"[Backlog] {file} {i + 1}: {genes.Looks()[0]}, {marks.Words()}, wears {wears} {coat}, marks {marks}");
                        if (FoalMarks.Parse(marks.ToString())?.ToString() != marks.ToString()) Debug.LogError("[Backlog] foal marks don't read back as they were kept: " + marks);
                    }
                    foreach (bool grown in new[] { true, false })
                    {
                        foreach (var g in made) if (g != null) UnityEngine.Object.DestroyImmediate(g);
                        made.Clear();
                        float gap = grown ? 2.1f : 1.4f;
                        Vector3 mid = Ground(player.transform.position + fwd * 8f);       // before a horse stands there
                        Quaternion face = Quaternion.LookRotation(right * 0.72f - fwd * 0.7f, Vector3.up);
                        for (int i = 0; i < foals.Count; i++)
                        {
                            var f = foals[i];
                            made.Add(Horse(f.breed, f.coat, Ground(mid + right * (gap * (i - 2.3f))), face, grown ? 0f : 1f, f.other, f.wears, f.marks, f.genes, "FoalShotSibling" + i));
                        }
                        cam.transform.position = mid - fwd * (grown ? 8.4f : 5.2f) + Vector3.up * (grown ? 1.6f : 1.15f);
                        cam.transform.LookAt(mid + Vector3.up * (grown ? 0.9f : 0.5f));
                        foreach (var g in made) if (g != null) Ranch.RanchHoofIK.PoseNow(g);
                        render(cam, Path.Combine(dir, file + (grown ? "" : "-newborn") + ".png"));
                        Hooves(file, made);
                    }
                }
                finally { foreach (var g in made) if (g != null) UnityEngine.Object.DestroyImmediate(g); }
            }
        }

        static void Birth(string dir, Camera cam, Action<Camera, string> render)
        {
            var stall = RanchStall.Numbered(3);
            if (stall == null) { Debug.LogWarning("[Backlog] foal birth stills: no stall 3"); return; }
            var nest = Breeding.Nest.Of(stall);
            const string breed = "Quarter Horse", other = "Arabian";
            float ms = 1f;
            cam.fieldOfView = 68f;
            foreach (string part in new[] { "lying", "standing", "nursing" })
            {
                GameObject mare = null, foal = null, shade = null;
                try
                {
                    var m = nest.Mare(ms);
                    mare = Horse(breed, 0, m.Item1, Quaternion.Euler(0f, m.Item2, 0f), 0f);
                    if (mare == null) return;
                    ms = mare.transform.localScale.x;
                    m = nest.Mare(ms);
                    foal = Horse(breed, 0, m.Item1, Quaternion.identity, 1f, other, breed);
                    float fs = foal.transform.localScale.x;
                    var f = part == "nursing" ? nest.Nursing(ms, fs) : nest.Born(ms, fs);
                    mare.transform.SetPositionAndRotation(Floor(m.Item1), Quaternion.Euler(0f, m.Item2, 0f));
                    foal.transform.SetPositionAndRotation(Floor(f.Item1), Quaternion.Euler(0f, f.Item2, 0f));
                    HorseLying.On(mare.GetComponent<RanchHorse>()).open = nest.aisle;
                    HorseLying.On(foal.GetComponent<RanchHorse>()).open = nest.along;
                    if (part == "lying") HorseLying.On(mare.GetComponent<RanchHorse>()).PoseForStill(1f, 0f);
                    HorseLying.On(foal.GetComponent<RanchHorse>()).PoseForStill(part == "lying" ? 1f : part == "standing" ? 0.5f : 0f, part == "nursing" ? 26f : 0f);
                    shade = StallShade.PoseForStill(mare.GetComponent<RanchHorse>(), foal.GetComponent<RanchHorse>());
                    cam.transform.position = nest.middle + nest.aisle * 2.1f + Vector3.up * 2.05f;
                    cam.transform.LookAt(nest.middle + Vector3.up * 0.55f);
                    render(cam, Path.Combine(dir, $"foal-birth-{part}.png"));
                    cam.transform.position = nest.middle + nest.aisle * 1.3f + nest.along * 1.6f + Vector3.up * 1.6f;
                    cam.transform.LookAt((mare.transform.position + foal.transform.position) * 0.5f + Vector3.up * 0.45f);
                    render(cam, Path.Combine(dir, $"foal-birth-{part}-inside.png"));
                    if (part == "lying")
                        foreach (var r in new[] { mare, foal }) Debug.Log($"[Backlog] foal birth: {r.name} size {r.transform.localScale.x:0.00} at {stall.transform.InverseTransformPoint(r.transform.position)} in stall 3");
                }
                finally
                {
                    if (mare != null) UnityEngine.Object.DestroyImmediate(mare);
                    if (foal != null) UnityEngine.Object.DestroyImmediate(foal);
                    if (shade != null) UnityEngine.Object.DestroyImmediate(shade);
                }
            }
        }

        /// <summary>The stall's own floor under a point (not a horse standing there).</summary>
        static Vector3 Floor(Vector3 p)
        {
            float y = float.MinValue;
            foreach (var hit in Physics.RaycastAll(p + Vector3.up * 1.2f, Vector3.down, 3f))
                if (hit.collider.GetComponentInParent<RanchHorse>() == null) y = Mathf.Max(y, hit.point.y);
            if (y > float.MinValue) p.y = y;
            return p;
        }

        internal static Vector3 Ground(Vector3 p)
        {
            if (Physics.Raycast(p + Vector3.up * 5f, Vector3.down, out var hit, 12f, ~0, QueryTriggerInteraction.Ignore)) p.y = hit.point.y;
            return p;
        }

        /// <summary>Logs how far each hoof's lowest point is from the ground drawn under it, and what lies there.</summary>
        static void Hooves(string file, System.Collections.Generic.List<GameObject> horses)
        {
            foreach (var go in horses)
            {
                if (go == null) continue;
                SkinnedMeshRenderer coat = null;
                foreach (var r in go.GetComponentsInChildren<SkinnedMeshRenderer>())
                    if (r.enabled && r.sharedMesh != null && r.sharedMaterial != null && r.sharedMaterial.name.ToLowerInvariant().Contains("coat") && (coat == null || r.sharedMesh.vertexCount > coat.sharedMesh.vertexCount)) coat = r;
                if (coat == null) continue;
                var mesh = new Mesh();
                coat.BakeMesh(mesh, true);
                var low = new Vector3[4];
                for (int i = 0; i < 4; i++) low[i] = Vector3.up * 1e6f;
                foreach (var v in mesh.vertices)
                {
                    Vector3 w = coat.transform.TransformPoint(v), l = go.transform.InverseTransformPoint(w);
                    int leg = (l.z > 0f ? 0 : 2) + (l.x < 0f ? 0 : 1);
                    if (w.y < low[leg].y) low[leg] = w;
                }
                UnityEngine.Object.DestroyImmediate(mesh);
                string line = "";
                foreach (var w in low)
                {
                    bool hit = Physics.Raycast(w + Vector3.up * 0.4f, Vector3.down, out var h, 3f, ~0, QueryTriggerInteraction.Ignore);
                    var land = Terrain.activeTerrain;
                    float drawn = land != null ? land.SampleHeight(w) + land.transform.position.y : 0f;
                    line += $" {w.y - (hit ? h.point.y : drawn):0.000} ({(hit ? h.collider.name : "nothing")}, terrain {w.y - drawn:0.000})";
                }
                Debug.Log($"[Backlog] hooves over the ground, {file} {go.name}, root {go.transform.position.y:0.000}:{line}");
            }
        }

        internal static GameObject Copy(RanchHorse src, Vector3 at, Quaternion rot, float size)
        {
            var go = UnityEngine.Object.Instantiate(src.gameObject, at, rot);
            go.name = "FoalShotCopy";
            float full = src.transform.localScale.x * ((src.kind == "colt" || src.kind == "filly") ? 1f / 0.9f : 1f);
            go.transform.localScale = Vector3.one * full * size;
            foreach (var r in go.GetComponentsInChildren<Renderer>(true)) r.enabled = true;
            var h = go.GetComponent<RanchHorse>();
            // Not wild: HorseDealer.Template looks through the wild horses, and must not find this copy.
            if (h != null) { h.wild = false; h.ApplyCoat(); h.SetTack(false); }
            return go;
        }
    }
}
