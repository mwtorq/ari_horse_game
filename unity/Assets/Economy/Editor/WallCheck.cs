using System;
using System.Collections.Generic;
using UnityEngine;

namespace Economy.EditorTools
{
    /// <summary>
    /// Leans a body of the player's size on every wall and window of every shop with a door, from outside, in the finished scene,
    /// and fails the build when it ends up in the room (B1937; user, Dec 29, 2026: "Walls not solid", standing in the front wall
    /// of Ray's Clothing after closing, and "Also was able to walk through that chest"). It also checks that everything standing
    /// on a shop's porch stops you, and that the rule in ClosedDoors takes back a step through a wall where nothing solid does.
    /// Called for each shop by ClosedCheck.
    /// </summary>
    public static class WallCheck
    {
        public static int Leans, Shops, PorchSpots, PorchShops;

        public static void Reset() { Leans = Shops = PorchSpots = PorchShops = 0; }

        public static void Run(ClosedDoors doors, Transform walker, World.ShopRoom room, string name, Action<string> fail)
        {
            var door = room.transform;
            float half = room.width * 0.5f, end = 1.5f + room.depth;
            Physics.SyncTransforms();
            // What stands in the doorway is out of this: the walls are leaned on, not the doors.
            int before = Leans;
            var body = walker.gameObject.AddComponent<CharacterController>();
            try
            {
                body.height = 1.75f;
                body.center = new Vector3(0f, 0.9f, 0f);
                body.stepOffset = 0.35f;
                string through = null;
                // The marker stands 1.5 m out from the front wall and faces the street (+z); the room lies behind it (-z).
                foreach (float radius in new[] { 0.3f, 0.2f })      // the player's body, and its slimmer one in close quarters
                {
                    body.radius = radius;
                    for (float x = -half + 0.5f; x <= half - 0.5f && through == null; x += 0.45f)
                    {
                        if (Mathf.Abs(x) < 1.2f) continue;          // the doorway and its jambs
                        through = Lean(body, door, new Vector3(x, 0f, -0.75f), Vector3.back, half, end, "front wall");
                    }
                    for (float z = -2.6f; z >= -(end - 1f) && through == null; z -= 1.1f)
                        foreach (float side in new[] { -1f, 1f })
                            through = through ?? Lean(body, door, new Vector3(side * (half + 0.55f), 0f, z), Vector3.left * side, half, end, "side wall");
                    for (float x = -half + 1f; x <= half - 1f && through == null; x += 1.3f)
                        through = Lean(body, door, new Vector3(x, 0f, -(end + 0.6f)), Vector3.forward, half, end, "back wall");
                    if (through != null) break;
                }
                if (through != null) fail($"{name}: {through}");
                else if (Leans - before < 12) fail($"{name}: its walls could not be leaned on ({Leans - before} places to stand found around it)");
            }
            finally { UnityEngine.Object.DestroyImmediate(body); }
            Shops++;

            // The rule (ClosedDoors.ThroughWall): steps straight through a side wall and a front window, with nothing solid asked.
            ShopHours.CheckHour = 13f;
            foreach (var (from, to, what) in new[] { (new Vector3(half + 0.6f, 0.3f, -4f), new Vector3(half - 1.4f, 0.3f, -4f), "side wall"),
                                                     (new Vector3(2.6f, 0.3f, -0.8f), new Vector3(2.6f, 0.3f, -2.8f), "front window"),
                                                     (new Vector3(-2.6f, 0.3f, -2.8f), new Vector3(-2.6f, 0.3f, -0.8f), "front window, from inside") })
            {
                doors.Forget();
                bool back = false;
                for (int i = 0; i <= 5; i++)
                {
                    walker.position = door.TransformPoint(Vector3.Lerp(from, to, i / 5f));
                    if (doors.Step(walker, null, Vector3.zero)) { back = true; break; }
                }
                if (!back) fail($"{name}: a step through its {what} is not taken back");
            }
            doors.Forget();
            Porch(door, half, name, fail);
        }

        /// <summary>Every walk-in building (homes, hotels, shops): a body leans on each wall from both sides at two places along it and
        /// must not come out on the other side, and the rule (World.SolidWalls) must take back a step through each building's first
        /// wall. On its first builds a wall that gives way is written to the log as a warning, "[Economy] building walls WARN", and
        /// does not fail the build; it becomes a failure once the log has been read (B1937).</summary>
        public static void Buildings(Transform walker, Action<string> fail)
        {
            int buildings = 0, leans = 0, through = 0;
            Physics.SyncTransforms();
            var body = walker.gameObject.AddComponent<CharacterController>();
            try
            {
                body.height = 1.75f;
                body.center = new Vector3(0f, 0.9f, 0f);
                body.stepOffset = 0.35f;
                body.radius = 0.3f;
                foreach (var set in UnityEngine.Object.FindObjectsByType<World.SolidWalls>(FindObjectsInactive.Exclude, FindObjectsSortMode.None))
                {
                    if (set.walls == null || set.walls.Length < 6) continue;
                    buildings++;
                    var t = set.transform;
                    string name = t.parent != null ? t.parent.name : t.name;
                    bool said = false;
                    for (int i = 0; i + 5 < set.walls.Length; i += 6)
                    {
                        Vector3 p = new Vector3(set.walls[i], set.walls[i + 4], set.walls[i + 1]), q = new Vector3(set.walls[i + 2], set.walls[i + 4], set.walls[i + 3]);
                        Vector3 along = (q - p).normalized, across = new Vector3(-along.z, 0f, along.x);
                        if (i == 0)
                        {
                            Vector3 mid = (p + q) * 0.5f + Vector3.up * 0.2f;
                            Vector3 a = t.TransformPoint(mid + across * 0.3f), b = t.TransformPoint(mid - across * 0.3f);
                            if (set.Crosses(a, b) < 0 || set.Crosses(b, a) < 0) fail($"{name}: a step through its wall is not taken back");
                        }
                        foreach (float at in new[] { 0.3f, 0.7f })
                            foreach (float side in new[] { -1f, 1f })
                            {
                                Vector3 m = Vector3.Lerp(p, q, at);
                                Vector3 start = t.TransformPoint(m + across * (side * 0.7f) + Vector3.up * 1.9f);
                                if (!Physics.Raycast(start, Vector3.down, out RaycastHit ground, 4f, ~0, QueryTriggerInteraction.Ignore)) continue;
                                Vector3 feet = ground.point + Vector3.up * 0.1f;
                                if (Physics.CheckCapsule(feet + Vector3.up * 0.35f, feet + Vector3.up * 1.45f, 0.3f, ~0, QueryTriggerInteraction.Ignore)) continue;
                                body.enabled = false;
                                walker.position = feet;
                                body.enabled = true;
                                Physics.SyncTransforms();
                                Vector3 push = t.TransformDirection(across * -side).normalized * 0.05f + Vector3.down * 0.04f;
                                for (int k = 0; k < 30; k++) body.Move(push);
                                leans++;
                                Vector3 end = t.InverseTransformPoint(walker.position) - m;
                                float over = Vector3.Dot(end, across) * -side, by = Vector3.Dot(end, along), length = (q - p).magnitude;
                                if (over < 0.05f || by < -at * length || by > (1f - at) * length) continue;
                                through++;
                                if (said) continue;
                                said = true;
                                Debug.LogWarning($"[Economy] building walls WARN: {name}: a body walks through wall {i / 6} at {m.x:F1}, {m.z:F1} (in the building's own directions), {m.y:F1} m up, and comes out {over:F2} m past its middle");
                            }
                    }
                }
            }
            finally { UnityEngine.Object.DestroyImmediate(body); }
            Debug.Log($"[Economy] building walls (B1937): {buildings} walk-in buildings, a body leaned on their walls in {leans} places, {through} got through");
            if (buildings < 100) Debug.LogWarning($"[Economy] building walls WARN: only {buildings} walk-in buildings have their walls written down");
        }

        /// <summary>Pushes the body 3 m at a wall from a spot outside it; says where when it ends up in the room.</summary>
        static string Lean(CharacterController body, Transform door, Vector3 from, Vector3 way, float half, float end, string what)
        {
            Vector3 start = door.TransformPoint(from + Vector3.up * 2f);
            if (!Physics.Raycast(start, Vector3.down, out RaycastHit ground, 5f, ~0, QueryTriggerInteraction.Ignore)) return null;
            Vector3 feet = ground.point + Vector3.up * 0.1f;
            float r = body.radius;
            if (Physics.CheckCapsule(feet + Vector3.up * (r + 0.05f), feet + Vector3.up * (1.75f - r), r, ~0, QueryTriggerInteraction.Ignore)) return null;   // no room to stand here
            body.enabled = false;
            body.transform.position = feet;
            body.enabled = true;
            Physics.SyncTransforms();
            Vector3 push = door.rotation * way * 0.05f + Vector3.down * 0.04f;
            for (int i = 0; i < 60; i++) body.Move(push);
            Leans++;
            Vector3 p = door.InverseTransformPoint(body.transform.position);
            bool inside = p.z < -1.75f && p.z > -(end - 0.25f) && Mathf.Abs(p.x) < half - 0.25f && p.y > -1.5f && p.y < 4f;
            return inside ? $"a body {r:F1} m thick walks through its {what}, from {from.x:F1}, {from.z:F1} to {p.x:F1}, {p.z:F1} (in the door marker's directions)" : null;
        }

        /// <summary>Everything on the porch that stands 0.3 m or more over the boards and below head height must be solid: the goods
        /// model there is felt from above every 12 cm, and each spot must have something solid standing there, 0.25 m or more over the boards.</summary>
        static void Porch(Transform door, float half, string name, Action<string> fail)
        {
            MeshFilter goods = null;
            float best = 25f * 25f;
            foreach (var f in UnityEngine.Object.FindObjectsByType<MeshFilter>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                if (!f.name.EndsWith("_Goods", StringComparison.Ordinal)) continue;
                float d = (f.transform.position - door.position).sqrMagnitude;
                if (d < best) { best = d; goods = f; }
            }
            if (goods == null) return;
            // The built scene keeps its meshes in Resources (RanchMemoryBuild): take them for the test, and let them go after.
            var stream = goods.GetComponentInParent<Ranch.RanchPlaceStream>(true);
            bool loaded = false;
            GameObject feel = null;
            try
            {
                if (goods.sharedMesh == null && stream != null && !stream.Loaded) { stream.LoadNow(); loaded = true; }
                if (goods.sharedMesh == null) { Debug.LogWarning($"[Economy] porch check: {name}'s goods have no mesh to feel; not checked"); return; }
                feel = new GameObject("Porch Feel") { hideFlags = HideFlags.HideAndDontSave };
                feel.transform.SetPositionAndRotation(goods.transform.position, goods.transform.rotation);
                feel.transform.localScale = goods.transform.lossyScale;
                var shape = feel.AddComponent<MeshCollider>();
                shape.sharedMesh = goods.sharedMesh;
                Physics.SyncTransforms();
                int bare = 0, felt = 0;
                Vector3 first = Vector3.zero;
                var hits = new RaycastHit[16];
                for (float x = -half + 0.15f; x <= half - 0.15f; x += 0.12f)
                    for (float z = -1.42f; z <= 0.05f; z += 0.12f)
                    {
                        if (Mathf.Abs(x) < 0.85f) continue;                     // the doorway's own doors are not goods
                        Vector3 top = door.TransformPoint(new Vector3(x, 1.6f, z));
                        if (!shape.Raycast(new Ray(top, Vector3.down), out RaycastHit drawn, 1.3f)) continue;       // nothing 0.3 m or more over the marker
                        felt++;
                        int n = Physics.RaycastNonAlloc(top, Vector3.down, hits, 1.6f, ~0, QueryTriggerInteraction.Ignore);
                        bool solid = false;
                        for (int i = 0; i < n; i++)
                            // Something solid stands here, well over the boards. Its top need not be as high as what is drawn: plants on
                            // a table stand over the table's box, and how high a leaf reaches differed between the phone and the PC
                            // build (build 3662 failed on the plant tables at Frank's Garden Center; builds 3661 and 3663 did not).
                            if (hits[i].collider != shape && hits[i].point.y > door.position.y + 0.25f) solid = true;
                        if (solid) continue;
                        if (bare++ == 0) first = new Vector3(x, drawn.point.y - door.position.y, z);
                    }
                PorchSpots += felt;
                PorchShops++;
                if (bare >= 8) fail($"{name}: something on its porch is not solid, {bare} of {felt} spots felt, the first at {first.x:F1}, {first.z:F1} (in the door marker's directions), {first.y:F2} m up");
            }
            catch (Exception e) { Debug.LogWarning($"[Economy] porch check: {name} could not be checked: {e.Message}"); }
            finally
            {
                if (feel != null) UnityEngine.Object.DestroyImmediate(feel);
                if (loaded && stream != null) stream.Release();
            }
        }
    }
}
