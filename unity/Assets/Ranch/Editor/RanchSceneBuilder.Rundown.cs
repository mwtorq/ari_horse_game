using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEngine;
using Ranch;

namespace Ranch.EditorTools
{
    /// <summary>
    /// The run-down ranch (backlog B190). After the ranch is built, this adds a RanchRepairSpot for each thing the
    /// player can fix: fence runs, the paddock gate, the barn roof, stall gates, the house paint, windows and porch,
    /// the pump, the trough, junk piles and weed patches. Broken models come from Tools/blender/build_rundown.py.
    /// The scene is saved in the broken look (a new game starts there); each spot switches to its saved state at runtime.
    /// </summary>
    public static partial class RanchSceneBuilder
    {
        static Transform rundownRoot;
        static readonly List<RanchRepairSpot> rundownSpots = new List<RanchRepairSpot>();

        static bool HasModel(string model) => File.Exists(Path.GetFullPath($"{Art}/Models/{model}.fbx"));
        static Material Mat(string name) => Materials.TryGetValue(name, out var m) ? m : null;

        static Transform RundownRoot(Transform world)
        {
            if (rundownRoot == null)
            {
                rundownRoot = new GameObject("Rundown").transform;
                rundownRoot.SetParent(world, false);
            }
            return rundownRoot;
        }

        static RanchRepairSpot NewSpot(Transform world, string id, string title, Vector3 at)
        {
            var go = new GameObject("Repair " + id);
            go.transform.SetParent(RundownRoot(world), false);
            go.transform.position = at;
            var s = go.AddComponent<RanchRepairSpot>();
            s.id = id;
            s.title = title;
            rundownSpots.Add(s);
            return s;
        }

        static void SetSwap(RanchRepairSpot s, IEnumerable<Renderer> renderers, params (string fresh, string worn)[] pairs)
        {
            var fresh = new List<Material>();
            var worn = new List<Material>();
            foreach (var (f, w) in pairs)
            {
                var a = Mat(f);
                var b = Mat(w);
                if (a == null || b == null) { Debug.LogWarning($"[Ranch] rundown: missing material {f} or {w}"); continue; }
                fresh.Add(a);
                worn.Add(b);
            }
            s.swapRenderers = s.swapRenderers.Concat(renderers).ToArray();
            s.freshMaterials = fresh.ToArray();
            s.wornMaterials = worn.ToArray();
        }

        static GameObject AddModel(string model, Transform parent, Vector3 localPos, Quaternion localRot, Vector3 localScale)
        {
            var inst = (GameObject)PrefabUtility.InstantiatePrefab(Prefab(model), parent);
            inst.transform.localPosition = localPos;
            inst.transform.localRotation = localRot;
            inst.transform.localScale = localScale;
            return inst;
        }

        static GameObject Child0(Transform holder) => holder.childCount > 0 ? holder.GetChild(0).gameObject : null;

        // ------------------------------------------------------------------ fences
        /// <summary>Called right after one layout fence is built; its pieces are the world's children from firstChild on.</summary>
        static void RundownFence(int index, FenceSpec f, Transform world, int firstChild)
        {
            var pieces = new List<Transform>();
            for (int i = firstChild; i < world.childCount; i++) pieces.Add(world.GetChild(i));
            if (pieces.Count == 0) return;
            var rng = new System.Random(1900 + index * 31);

            if (f.kind == "gate")
            {
                var gate = pieces[0];
                if (!HasModel("FenceGateBroken")) return;
                var s = NewSpot(world, "fence_gate_" + index, "Rehang the paddock gate", gate.position);
                var whole = Child0(gate);
                var broken = AddModel("FenceGateBroken", gate, Vector3.zero, Quaternion.identity, Vector3.one);
                s.showFixed = new[] { whole };
                s.showBroken = new[] { broken };
                s.enableFixed = gate.GetComponents<RanchGate>().Cast<Behaviour>().ToArray();
                s.collidersFixed = gate.GetComponents<Collider>();
                SetSwap(s, whole.GetComponentsInChildren<Renderer>(true), ("fence_white", "fence_worn"));
                s.boards = 3; s.nails = 1; s.xp = 20;
                s.points = new[] { gate.position, gate.TransformPoint(new Vector3(-1.8f, 0f, 0f)), gate.TransformPoint(new Vector3(-3.4f, 0f, 0f)) };
                return;
            }

            bool picket = f.kind == "picket";
            string title = picket ? "Fix the garden fence" : index <= 3 ? "Fix the paddock fence" : "Fix the field fence";
            var spot = NewSpot(world, "fence_" + index, title, pieces[0].position);
            var showBroken = new List<GameObject>();
            var showFixed = new List<GameObject>();
            var renderers = new List<Renderer>();
            var points = new List<Vector3>();
            string[] variants = picket ? new[] { "FencePicketBroken" } : new[] { "FenceBoardBrokenA", "FenceBoardBrokenB", "FenceBoardBrokenC" };
            int segments = 0, broke = 0;
            foreach (var piece in pieces)
            {
                var whole = Child0(piece);
                if (whole == null) continue;
                renderers.AddRange(whole.GetComponentsInChildren<Renderer>(true));
                bool segment = piece.name == "FenceBoard" || piece.name == "FencePicket";
                points.Add(piece.TransformPoint(new Vector3(segment ? -1.2f : 0f, 0f, 0f)));
                if (!segment) continue;
                segments++;
                // About a third of the sections are broken: snapped rails, leaning or snapped posts.
                if (rng.NextDouble() > 0.34) continue;
                string model = variants[rng.Next(variants.Length)];
                if (!HasModel(model)) continue;
                broke++;
                showBroken.Add(AddModel(model, piece, Vector3.zero, Quaternion.identity, Vector3.one));
                showFixed.Add(whole);
            }
            spot.showBroken = showBroken.ToArray();
            spot.showFixed = showFixed.ToArray();
            SetSwap(spot, renderers, ("fence_white", "fence_worn"));
            spot.points = points.ToArray();
            spot.reach = 3.4f;
            spot.boards = Mathf.Max(2, Mathf.CeilToInt(broke * 1.5f));
            spot.nails = 1 + segments / 10;
            spot.paint = Mathf.Max(1, Mathf.CeilToInt(segments / 10f));
            spot.xp = 10 + segments;
            spot.seconds = Mathf.Clamp(2.5f + segments * 0.15f, 3f, 7f);
        }

        // ------------------------------------------------------------------ barn
        static void RundownBarn(Transform barn, Transform world)
        {
            var whole = Child0(barn);
            if (whole != null && HasModel("BarnRundown"))
            {
                var s = NewSpot(world, "barn_roof", "Fix the barn roof and paint", barn.TransformPoint(new Vector3(0f, 0f, 9.5f)));
                var worn = AddModel("BarnRundown", barn, whole.transform.localPosition, whole.transform.localRotation, whole.transform.localScale);
                worn.transform.SetSiblingIndex(1);
                AddMeshColliders(worn.transform);
                s.showFixed = new[] { whole };
                s.showBroken = new[] { worn };
                s.coins = 90; s.nails = 2; s.paint = 2; s.xp = 40; s.seconds = 6f;
                s.points = new[] { s.transform.position, barn.TransformPoint(new Vector3(0f, 0f, 2f)), barn.TransformPoint(new Vector3(0f, 0f, -4f)) };
                s.reach = 4f;
            }
            if (!HasModel("StallGateBroken")) return;
            // Four of the six stall gates are broken off their hinges.
            var brokenGates = new HashSet<string> { "StallGate 1", "StallGate 3", "StallGate 4", "StallGate 6" };
            foreach (Transform hinge in barn.Cast<Transform>().ToArray())
            {
                if (!brokenGates.Contains(hinge.name)) continue;
                // Gates hang on the aisle posts; the stall is on the side away from the middle (Unity x is Blender -x).
                float side = hinge.localPosition.x > 0f ? -1f : 1f;
                var holder = new GameObject(hinge.name + " (broken)").transform;
                holder.SetParent(barn, false);
                holder.localPosition = hinge.localPosition;
                holder.localRotation = hinge.localRotation;
                holder.localScale = new Vector3(side > 0f ? 1f : -1f, 1f, 1f);
                AddModel("StallGateBroken", holder, Vector3.zero, Quaternion.identity, Vector3.one);
                string n = hinge.name.Replace("StallGate ", "");
                var s = NewSpot(world, "stall_gate_" + n, "Fix the stall gate", hinge.position);
                s.showFixed = new[] { hinge.gameObject };
                s.showBroken = new[] { holder.gameObject };
                s.boards = 2; s.nails = 1; s.xp = 12;
                // Stand in the aisle in front of the gate.
                s.points = new[] { hinge.TransformPoint(new Vector3(0f, 0f, 0.7f)) };
                s.reach = 2.4f;
            }
        }

        // ------------------------------------------------------------------ house
        // Front windows in the House model (build_env.py): x across the front, z height; the front wall is at y -3.75.
        // TODO(house thread, B191): fit to House_Window_<n> children once the walk-in house exports them.
        static readonly (float x, float z, bool small)[] BoardedWindows =
            { (-3.6f, 2.4f, false), (-1.9f, 2.4f, false), (1.9f, 2.4f, false), (3.6f, 2.4f, false), (-1.8f, 4.7f, true), (3.6f, 4.7f, true) };

        static void RundownHouse(Transform house, Transform world)
        {
            var whole = Child0(house);
            if (whole == null) return;
            Vector3 porch = house.TransformPoint(B2U(0f, -6.6f, 0f));

            var paint = NewSpot(world, "house_paint", "Paint the house and patch the roof", porch);
            paint.verb = "Paint";
            SetSwap(paint, whole.GetComponentsInChildren<Renderer>(true),
                ("house_siding", "house_siding_worn"), ("trim_white", "trim_worn"), ("shutter_green", "shutter_worn"), ("roof_slate", "roof_slate_worn"));
            paint.paint = 3; paint.coins = 30; paint.xp = 30; paint.seconds = 6f; paint.reach = 5f;
            paint.points = new[] { porch, house.TransformPoint(B2U(-6.5f, 0f, 0f)), house.TransformPoint(B2U(6.5f, 0f, 0f)) };

            if (HasModel("BoardsOverWindow"))
            {
                var boards = new List<GameObject>();
                foreach (var w in BoardedWindows)
                    boards.Add(AddModel(w.small ? "BoardsOverWindowSmall" : "BoardsOverWindow", house, B2U(w.x, -3.75f, w.z), Quaternion.identity, Vector3.one));
                var win = NewSpot(world, "house_windows", "Take the boards down and fix the windows", porch);
                win.showBroken = boards.ToArray();
                win.coins = 40; win.xp = 20; win.salvageBoards = 3; win.seconds = 4f; win.reach = 4.5f;
                win.points = new[] { porch, house.TransformPoint(B2U(0f, -5f, 0f)) };
            }
            if (HasModel("HouseDamage"))
            {
                var dmg = AddModel("HouseDamage", house, Vector3.zero, Quaternion.identity, Vector3.one);
                var roof = NewSpot(world, "house_roof", "Fix the roof, gutter, shutters and panes", porch);
                roof.showBroken = new[] { dmg };
                roof.coins = 35; roof.boards = 2; roof.nails = 1; roof.xp = 25; roof.seconds = 5f; roof.reach = 5f;
                roof.points = new[] { porch, house.TransformPoint(B2U(-5f, -5f, 0f)), house.TransformPoint(B2U(5f, -5f, 0f)) };
            }
            if (HasModel("PorchDamage"))
            {
                var dmg = AddModel("PorchDamage", house, Vector3.zero, Quaternion.identity, Vector3.one);
                var s = NewSpot(world, "house_porch", "Fix the porch boards and steps", porch);
                s.showBroken = new[] { dmg };
                s.boards = 4; s.nails = 1; s.xp = 15; s.reach = 3.5f;
                s.points = new[] { porch, house.TransformPoint(B2U(0f, -5f, 0f)) };
            }
        }

        // ------------------------------------------------------------------ pump, trough, junk, weeds
        static readonly (float x, float y, float rot, string model, int salvage)[] JunkSpots =
            { (-22f, 14f, 40f, "JunkPileA", 3), (36f, 46f, 160f, "JunkPileB", 4), (-2f, 33f, 280f, "JunkPileC", 5) };
        static readonly (float x, float y)[] WeedSpots = { (-21f, 33f), (18.5f, -3.5f), (24f, 30f) };
        // Along the front of the house (house model space, Blender coordinates: x across, y out the front).
        static readonly (float x, float y)[] HouseWeeds = { (-4.6f, -4.6f), (4.7f, -4.5f), (-6.2f, -1.5f) };

        static void RundownYard(Transform world)
        {
            foreach (var st in world.GetComponentsInChildren<RanchStation>(true))
            {
                if (st.kind == RanchStation.Kind.Pump)
                {
                    var s = NewSpot(world, "pump", "Fix the rusty pump", st.transform.position);
                    s.effect = RanchRepairSpot.Effect.Pump;
                    SetSwap(s, st.GetComponentsInChildren<Renderer>(true), ("pump_iron", "pump_rust"));
                    s.coins = 25; s.xp = 15; s.reach = 2.6f;
                }
                else if (st.kind == RanchStation.Kind.Trough)
                {
                    var s = NewSpot(world, "trough", "Patch the leaking trough", st.transform.position);
                    s.effect = RanchRepairSpot.Effect.Trough;
                    SetSwap(s, st.GetComponentsInChildren<Renderer>(true), ("trough_metal", "trough_rust"), ("trough_rim", "rust"));
                    if (HasModel("TroughPuddle"))
                        s.showBroken = new[] { AddModel("TroughPuddle", st.transform, new Vector3(0.35f, 0.004f, -0.45f), Quaternion.identity, Vector3.one) };
                    s.coins = 20; s.xp = 15; s.reach = 2.8f;
                }
            }

            var root = RundownRoot(world);
            for (int i = 0; i < JunkSpots.Length; i++)
            {
                var j = JunkSpots[i];
                if (!HasModel(j.model)) continue;
                var pile = Spawn(j.model, j.x, j.y, j.rot, 1f, root);
                var shown = new List<GameObject> { pile.gameObject };
                shown.AddRange(Weeds(root, j.x, j.y, 2.2f, 6, 700 + i));
                var s = NewSpot(world, "junk_" + (i + 1), "Clear the junk pile", pile.position);
                s.verb = "Clear";
                s.showBroken = shown.ToArray();
                s.salvageBoards = j.salvage; s.xp = 10; s.seconds = 4f;
            }
            RundownHouseWeeds(world);
            for (int i = 0; i < WeedSpots.Length; i++)
            {
                var w = WeedSpots[i];
                var shown = Weeds(root, w.x, w.y, 2.6f, 14, 800 + i);
                if (shown.Count == 0) continue;
                var s = NewSpot(world, "weeds_" + (i + 1), "Pull the weeds", shown[0].transform.position);
                s.verb = "Clear";
                s.showBroken = shown.ToArray();
                s.xp = 8; s.seconds = 3f;
            }
        }

        static void RundownHouseWeeds(Transform world)
        {
            Transform house = null;
            foreach (Transform t in world) if (t.name == "House") { house = t; break; }
            if (house == null) return;
            var shown = new List<GameObject>();
            int i = 0;
            foreach (var w in HouseWeeds)
            {
                var p = house.TransformPoint(B2U(w.x, w.y, 0f));
                var b = new Vector2(-p.x, -p.z);                                   // back to layout (Blender) ground coordinates
                shown.AddRange(Weeds(RundownRoot(world), b.x, b.y, 1.3f, 7, 900 + i++));
            }
            if (shown.Count == 0) return;
            var s = NewSpot(world, "weeds_house", "Pull the weeds by the house", house.TransformPoint(B2U(0f, -6.6f, 0f)));
            s.verb = "Clear";
            s.showBroken = shown.ToArray();
            s.points = shown.Select(g => g.transform.position).ToArray();
            s.xp = 8; s.seconds = 3f;
        }

        /// <summary>Tall dry weeds: the ground tuft model, scaled up and tinted straw.</summary>
        static List<GameObject> Weeds(Transform parent, float x, float y, float radius, int count, int seed)
        {
            var list = new List<GameObject>();
            if (!HasModel("GrassTall")) return list;
            var dry = Mat("weeds_dry");
            var rng = new System.Random(seed);
            for (int i = 0; i < count; i++)
            {
                double a = rng.NextDouble() * Math.PI * 2, r = Math.Sqrt(rng.NextDouble()) * radius;
                var h = Spawn("GrassTall", x + (float)(Math.Cos(a) * r), y + (float)(Math.Sin(a) * r), (float)(rng.NextDouble() * 360.0),
                    1.7f + (float)rng.NextDouble() * 1.1f, parent);
                h.name = "Weeds";
                if (dry != null)
                    foreach (var rend in h.GetComponentsInChildren<Renderer>(true))
                        rend.sharedMaterials = Enumerable.Repeat(dry, rend.sharedMaterials.Length).ToArray();
                list.Add(h.gameObject);
            }
            return list;
        }

        /// <summary>Adds the repair button to the player and saves the scene in the broken look.</summary>
        static void RundownFinish()
        {
            foreach (var pl in UnityEngine.Object.FindObjectsByType<RanchPlayer>(FindObjectsSortMode.None))
                if (pl.GetComponent<RanchRepairUI>() == null) pl.gameObject.AddComponent<RanchRepairUI>();
            foreach (var s in rundownSpots) if (s != null) s.Show(false);
            Debug.Log($"[Ranch] rundown: {rundownSpots.Count} repair spots");
        }

        static void RundownReset() { rundownRoot = null; rundownSpots.Clear(); }

        /// <summary>For CI: the same views fully broken and fully fixed, saved as ranch-rundown-*-broken/fixed.png.</summary>
        public static void RundownShots(string dir, Action<Camera, string> render)
        {
            var cam = Camera.main;
            var spots = UnityEngine.Object.FindObjectsByType<RanchRepairSpot>(FindObjectsSortMode.None);
            if (cam == null || spots.Length == 0) return;
            Transform barn = null, house = null;
            foreach (Transform t in spots[0].transform.root)
            {
                if (t.name == "Barn") barn = t;
                if (t.name == "House") house = t;
            }
            var keepPos = cam.transform.position;
            var keepRot = cam.transform.rotation;
            var views = new List<(string name, Vector3 pos, Vector3 look)>();
            if (barn != null)
            {
                views.Add(("barn", barn.TransformPoint(new Vector3(9f, 4f, 24f)), barn.TransformPoint(new Vector3(0f, 3.5f, 0f))));
                views.Add(("barn-inside", barn.TransformPoint(new Vector3(0.3f, 1.7f, 6.8f)), barn.TransformPoint(new Vector3(0f, 2.4f, -4f))));
            }
            if (house != null) views.Add(("house", house.TransformPoint(new Vector3(-6f, 3.5f, 16f)), house.TransformPoint(new Vector3(0f, 3f, 0f))));
            foreach (var v in views)
                foreach (bool isFixed in new[] { false, true })
                {
                    foreach (var s in spots) s.Show(isFixed);
                    cam.transform.position = v.pos;
                    cam.transform.LookAt(v.look);
                    render(cam, Path.Combine(dir, $"ranch-rundown-{v.name}-{(isFixed ? "fixed" : "broken")}.png"));
                }
            foreach (var s in spots) s.Show(false);
            cam.transform.SetPositionAndRotation(keepPos, keepRot);
        }
    }
}
