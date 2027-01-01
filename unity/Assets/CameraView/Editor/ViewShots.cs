using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using CameraView;
using Ranch;
using UnityEditor.SceneManagement;
using UnityEngine;

namespace CameraView.EditorTools
{
    /// <summary>
    /// CI stills for the camera work (B560-B562), before and after from the same spot:
    ///   view-barn-wall-before/after.png: riding along the barn with the view swung toward the wall.
    ///   view-tree-before/after.png:      riding out from under the big yard tree.
    ///   view-barn-aisle-before/after.png: riding in the barn aisle, view swung toward the stalls.
    ///   view-stall-before/after.png:     on foot in a stall (first person), before and after the wider view.
    /// "Before" is the old camera (one sphere cast, 1.2 m minimum, near plane 0.3 m); "after" runs the new
    /// solver for two seconds of frames. The scene is opened fresh first and again at the end, so nothing is kept.
    /// </summary>
    public static class ViewShots
    {
        static bool sampling;

        public static void Shots(string scene, string dir, Action<Camera, string> render)
        {
            // [shots: view] asks for these (B610); [shots: view-foot] for the person on foot alone, view-foot-tread for the floating poses.
            bool all = global::Ranch.EditorTools.ShotFilter.Want("view-");
            if (!all && !global::Ranch.EditorTools.ShotFilter.Any("view-foot-")) return;
            EditorSceneManager.OpenScene(scene, OpenSceneMode.Single);
            try
            {
                if (all) Run(dir, render);
                try { FootShots(dir, render); }
                catch (Exception e) { Debug.LogWarning("[View] on-foot stills failed: " + e); }
            }
            finally
            {
                if (sampling && UnityEditor.AnimationMode.InAnimationMode()) UnityEditor.AnimationMode.StopAnimationMode();
                sampling = false;
                EditorSceneManager.OpenScene(scene, OpenSceneMode.Single);
            }
        }

        static void Run(string dir, Action<Camera, string> render)
        {
            var cam = Camera.main;
            var player = UnityEngine.Object.FindFirstObjectByType<RanchPlayer>();
            var horse = UnityEngine.Object.FindObjectsByType<RanchHorse>(FindObjectsSortMode.None).FirstOrDefault(h => h.seat != null);
            if (cam == null || horse == null) { Debug.LogWarning("[View] no camera or horse for the camera stills"); return; }
            cam.transform.SetParent(null, true);
            cam.aspect = 16f / 9f;
            float fov0 = cam.fieldOfView;
            try
            {
                if (player != null && player.riderFigure != null)
                {
                    player.SeatRider(horse);
                    var anim = player.riderFigure.GetComponentInChildren<Animator>();
                    // Sit the rider in the saddle: editor stills play no animation, and without this the rider stood up
                    // through the horse in the stills (user, Dec 23: "the person's legs are in the horse").
                    // Animator.Update did not pose it in the editor (run 51335071385), so the seated clip is sampled
                    // straight onto the rider in animation mode.
                    if (anim != null && anim.runtimeAnimatorController != null)
                    {
                        var clip = anim.runtimeAnimatorController.animationClips.FirstOrDefault(c => c != null && c.name.Contains("Sit"))
                                   ?? anim.runtimeAnimatorController.animationClips.FirstOrDefault(c => c != null && c.name.Contains("Rid"));
                        if (clip != null)
                        {
                            sampling = true;
                            UnityEditor.AnimationMode.StartAnimationMode();
                            UnityEditor.AnimationMode.BeginSampling();
                            UnityEditor.AnimationMode.SampleAnimationClip(anim.gameObject, clip, clip.length * 0.5f);
                            UnityEditor.AnimationMode.EndSampling();
                        }
                        Debug.Log("[View] rider seated with clip " + (clip != null ? clip.name : "(none found)") + " of " +
                                  string.Join(", ", anim.runtimeAnimatorController.animationClips.Select(c => c != null ? c.name : "?")));
                    }
                }
            }
            catch (Exception e) { Debug.LogWarning("[View] rider not seated: " + e.Message); }

            // 1. Along the barn wall, view swung toward it.
            // The ranch barn: the "Barn" holder above the stall markers (the first "Barn" by name can be another one).
            var firstStall = UnityEngine.Object.FindObjectsByType<RanchStall>(FindObjectsSortMode.None).FirstOrDefault();
            Transform barn = firstStall != null ? firstStall.transform : null;
            while (barn != null && barn.name != "Barn") barn = barn.parent;
            if (barn == null) { var go = GameObject.Find("Barn"); barn = go != null ? go.transform : null; }
            if (barn != null)
            {
                var rends = barn.GetComponentsInChildren<MeshRenderer>().Where(r => r.enabled).ToArray();
                if (rends.Length > 0)
                {
                    Bounds b = rends[0].bounds;
                    foreach (var r in rends) b.Encapsulate(r.bounds);
                    Debug.Log($"[View] barn {barn.name} bounds {b.center} size {b.size}");
                    // Find the barn's outer wall from the outside in, then stand the horse 1.6 m out from it, side on,
                    // with the view swung toward the wall (the old camera ended up inside the barn there).
                    Vector3 outside = new Vector3(b.max.x + 12f, b.min.y + 2.2f, b.center.z);
                    Vector3 spot = new Vector3(b.max.x + 1.6f, 0f, b.center.z);
                    if (Physics.Raycast(outside, Vector3.left, out RaycastHit wall, 30f, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore))
                    {
                        spot = wall.point + Vector3.right * 1.6f;
                        Debug.Log($"[View] barn wall at {wall.point} ({wall.collider.name})");
                    }
                    Riding(cam, horse, player, spot, 0f, 65f, 14f, Path.Combine(dir, "view-barn-wall"), render);
                    barnWallSpot = spot;
                    barnSideFrom = new Vector3(spot.x, 0f, b.min.z - 8f);
                    barnSideTo = new Vector3(spot.x, 0f, b.max.z + 8f);

                    // 3. In the aisle between the stalls, view swung toward a stall.
                    var stalls = UnityEngine.Object.FindObjectsByType<RanchStall>(FindObjectsSortMode.None);
                    // In a fixed order: unsorted, the first stall changed from build to build, and with it the aisle
                    // ride's direction (straight down the aisle on one build, corner to corner on the next).
                    System.Array.Sort(stalls, (stA, stB) => string.CompareOrdinal(stA.name, stB.name) != 0 ? string.CompareOrdinal(stA.name, stB.name)
                        : stA.transform.position.x != stB.transform.position.x ? stA.transform.position.x.CompareTo(stB.transform.position.x)
                        : stA.transform.position.z.CompareTo(stB.transform.position.z));
                    if (stalls.Length >= 2)
                    {
                        Vector3 mid = Vector3.zero;
                        foreach (var s in stalls) mid += s.transform.position;
                        mid /= stalls.Length;
                        // The aisle runs along the stalls' long spread (their main axis), not toward any one stall.
                        float sxx = 0f, szz = 0f, sxz = 0f;
                        foreach (var st in stalls) { Vector3 off = st.transform.position - mid; sxx += off.x * off.x; szz += off.z * off.z; sxz += off.x * off.z; }
                        float axis = 0.5f * Mathf.Atan2(2f * sxz, sxx - szz);
                        Vector3 along = new Vector3(Mathf.Cos(axis), 0f, Mathf.Sin(axis));
                        if (along.x + along.z < 0f) along = -along;
                        // Two rows of three stalls spread wider across the aisle than along it, so the "aisle" rides went
                        // through the stalls and the side wall (stills of CI run 51865081572): take the direction with an
                        // open way out of the barn, the door end.
                        Vector3 across = new Vector3(-along.z, 0f, along.x), outWay = along;
                        float open = 0f;
                        foreach (Vector3 w in new[] { along, -along, across, -across })
                        {
                            float free = Physics.SphereCast(mid + Vector3.up * 1.6f, 0.7f, w, out RaycastHit dh, 20f, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore) ? dh.distance : 20f;
                            if (free > open) { open = free; outWay = w; }
                        }
                        along = -outWay;                        // in from the door
                        Debug.Log($"[View] barn door is {open:F1} m of open way from the aisle's middle, toward {outWay}");
                        float yaw = Mathf.Atan2(along.x, along.z) * Mathf.Rad2Deg;
                        Riding(cam, horse, player, mid, yaw, 70f, 14f, Path.Combine(dir, "view-barn-aisle"), render);

                        // 4. On foot in a stall, looking out to the aisle.
                        Vector3 eye = stalls[0].transform.position + Vector3.up * 1.62f;
                        Ground(ref eye, 1.62f);
                        cam.transform.SetPositionAndRotation(eye, Quaternion.LookRotation(mid + Vector3.up * 1.4f - eye));
                        HideHorse(horse, true);
                        cam.nearClipPlane = 0.3f; cam.fieldOfView = fov0;
                        render(cam, Path.Combine(dir, "view-stall-before.png"));
                        cam.nearClipPlane = 0.1f;
                        float room = ViewComfort.Closeness(eye, player != null ? player.transform : null);
                        for (int i = 0; i < 120; i++) ViewComfort.Apply(cam, room * 16f, 1f / 30f);
                        Debug.Log($"[View] stall closeness {room:F2}, field of view {cam.fieldOfView:F1}");
                        render(cam, Path.Combine(dir, "view-stall-after.png"));
                        cam.fieldOfView = fov0;
                        // Looking into the stall, at its back wall: the tightest view on foot in the barn.
                        Vector3 inward = stalls[0].transform.position - mid; inward.y = 0f;
                        OnFoot(cam, eye - inward.normalized * 0.6f, inward.normalized, Path.Combine(dir, "view-stall-in"), stalls[0].name, fov0, render);
                        HideHorse(horse, false);
                        stallEye = eye; stallLook = mid + Vector3.up * 1.4f;

                        // Riding the length of the aisle and back out of the door end, at a walk.
                        float lo = float.MaxValue, hi = float.MinValue;
                        foreach (var st in stalls) { float t = Vector3.Dot(st.transform.position - mid, along); lo = Mathf.Min(lo, t); hi = Mathf.Max(hi, t); }
                        Vector3 a0 = mid + along * (lo - 1.5f), a1 = mid + along * (hi + 1.5f);
                        RideTest("barn aisle", horse, player, new[] { a0, a1 }, 0f, 1.6f);
                        RideTest("barn aisle back", horse, player, new[] { a1, a0 }, 0f, 1.6f);
                        // In at the door from the yard and out at the other end (B1507), with the view behind and
                        // turned to one side, and stills on the way in.
                        Vector3 b0 = mid - along * 16f, b1 = mid + along * 3f;
                        RideTest("barn door", horse, player, new[] { b0, b1 }, 0f, 1.6f, cam, render, Path.Combine(dir, "view-barn-door"), 60, 120, 180, 240, 300);
                        RideTest("barn door out", horse, player, new[] { b1, b0 }, 0f, 1.6f);
                        RideTest("barn door set 35", horse, player, new[] { b0, b1 }, 35f, 1.6f);
                    }
                }
            }

            // 2. Riding out from under the big yard tree.
            var tree = UnityEngine.Object.FindObjectsByType<CapsuleCollider>(FindObjectsSortMode.None).FirstOrDefault(c => c.name == "TreeHero")
                       ?? UnityEngine.Object.FindObjectsByType<CapsuleCollider>(FindObjectsSortMode.None).FirstOrDefault(c => c.name.StartsWith("Tree"));
            if (tree != null)
            {
                Vector3 trunk = tree.transform.position;
                Riding(cam, horse, player, trunk + new Vector3(3.2f, 0f, 0f), 90f, 15f, 14f, Path.Combine(dir, "view-tree"), render);
            }
            // 5. In town, beside a shop front, the view swung toward the building.
            var door = UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsSortMode.None).FirstOrDefault(t => t.name.StartsWith("ShopDoor "));
            if (door != null)
            {
                Vector3 at = door.position + Vector3.up * 1.5f;
                Vector3 wallDir = Vector3.forward;
                float nearest = float.MaxValue;
                for (int k = 0; k < 16; k++)
                {
                    Vector3 d = Quaternion.Euler(0f, k * 22.5f, 0f) * Vector3.forward;
                    if (Physics.Raycast(at, d, out RaycastHit h, 6f, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore) && h.distance < nearest)
                    { nearest = h.distance; wallDir = d; }
                }
                Vector3 along = Vector3.Cross(Vector3.up, wallDir);
                float yaw = Mathf.Atan2(along.x, along.z) * Mathf.Rad2Deg;
                float toWall = Mathf.Atan2(-wallDir.x, -wallDir.z) * Mathf.Rad2Deg;
                Vector3 spot = door.position - wallDir * (nearest > 6f ? 2.2f : 2.2f - nearest);   // 2.2 m out from the wall
                Debug.Log($"[View] town door {door.name}, wall {nearest:F1} m away");
                Riding(cam, horse, player, spot, yaw, Mathf.DeltaAngle(yaw, toWall) * 0.75f, 14f, Path.Combine(dir, "view-town"), render);
                townSpot = spot; townYaw = yaw; townRide = Mathf.DeltaAngle(yaw, toWall) * 0.75f;
            }

            // 8. More places (coordinator, Dec 23): inside a shop on foot, riding by a homestead and on foot in it,
            //    at a cave passage, and the truck's chase camera beside a shop front.
            var doors = UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsSortMode.None).Where(t => t.name.StartsWith("ShopDoor ")).OrderBy(t => t.name).ToArray();
            if (doors.Length > 0)
            {
                HideHorse(horse, true);
                for (int k = 0; k < Mathf.Min(2, doors.Length); k++)
                {
                    // The marker stands in front of the shop facing out: step in through the door and look in.
                    Vector3 inDir = -doors[k].forward; inDir.y = 0f; inDir.Normalize();
                    Vector3 eye = doors[k].position + Vector3.up * 1.62f;
                    float depth = Physics.Raycast(eye, inDir, out RaycastHit wh, 20f, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore) ? wh.distance : 20f;
                    // Through the doorway: the first thing hit may be the door leaf or the front wall a step away.
                    Vector3 inside = eye + inDir * Mathf.Min(depth + 1.6f, 4f);
                    OnFoot(cam, inside, inDir, Path.Combine(dir, $"view-shop{k + 1}"), doors[k].name, fov0, render);
                }
                HideHorse(horse, false);
            }
            for (int k = 0; k < Mathf.Min(3, doors.Length); k++)
            {
                Vector3 step = -doors[k].forward; step.y = 0f; step.Normalize();
                Vector3 s0 = doors[k].position - step * 7f, s1 = doors[k].position + step * 5f;
                WalkZoom(doors[k].name, s0, s1);
                RideTest(doors[k].name, horse, player, new[] { s0, s1 }, 0f, 1.6f);
            }
            var inn = UnityEngine.Object.FindFirstObjectByType<global::World.WorldInn>();
            if (inn != null && inn.inns.Length > 0)
            {
                var it = inn.inns[0];
                Vector3 at = new Vector3(it.x, it.y, it.z);
                Debug.Log($"[View] homestead {it.name} at {at}");
                BesideWall(cam, horse, player, at, "view-homestead-ride", dir, render);
                HideHorse(horse, true);
                Vector3 face = Quaternion.Euler(0f, it.face, 0f) * Vector3.forward;
                Vector3 eye = at; Ground(ref eye, 1.62f);
                OnFoot(cam, eye, face, Path.Combine(dir, "view-homestead-inside"), it.name, fov0, render);
                HideHorse(horse, false);
            }
            var portal = UnityEngine.Object.FindObjectsByType<global::World.WorldPortal>(FindObjectsSortMode.None).OrderBy(x => x.name).FirstOrDefault();
            if (portal != null)
            {
                Debug.Log($"[View] cave passage {portal.transform.position} to {portal.target}");
                Vector3 at = portal.target;
                Ground(ref at, 0f);
                Riding(cam, horse, player, at, portal.targetYaw, 0f, 14f, Path.Combine(dir, "view-cave-ride"), render);
                BesideWall(cam, horse, player, at + Vector3.up * 1.5f, "view-cave-wall", dir, render);
            }
            else Debug.Log("[View] no cave passages in the scene");
            Caves(cam, horse, player, dir, fov0, render);
            TruckTrailerTown(cam, doors, dir, render);
            ForestGallop(cam, horse, player, dir, render);
            CityStreet(cam, horse, player, dir, render);
            TheaterRide(cam, horse, player, dir, render);
            IpadShots(cam, horse, player, dir, fov0, render);
            // The truck is made at run time (HorseRig from Resources/Trailer/Truck): stand a copy of the model in town.
            var truckModel = Resources.Load<GameObject>("Trailer/TruckHD") ?? Resources.Load<GameObject>("Trailer/Truck");
            if (truckModel != null && doors.Length > 0)
            {
                var truck = UnityEngine.Object.Instantiate(truckModel);
                try { TruckBesideWall(cam, truck.transform, doors[doors.Length - 1].position + Vector3.up * 1.5f, Path.Combine(dir, "view-truck-town"), render); }
                finally { UnityEngine.Object.DestroyImmediate(truck); }
            }
            else Debug.Log("[View] no truck model or no shop doors");

            // 7. On foot in the ranch house rooms (B563), looking the longest way across each room.
            var house = UnityEngine.Object.FindFirstObjectByType<RanchHouse>();
            if (house != null)
            {
                if (house.inside != null) house.inside.SetActive(true);
                HideHorse(horse, true);
                int rooms = Mathf.Min(4, Mathf.Min(house.roomMin.Length, house.roomMax.Length));
                for (int r = 0; r < rooms; r++)
                {
                    Vector3 lc = (house.roomMin[r] + house.roomMax[r]) * 0.5f;
                    lc.y = house.roomMin[r].y;
                    Vector3 eye = house.transform.TransformPoint(lc) + Vector3.up * 1.62f;
                    Vector3 best = Vector3.forward;
                    float far = 0f;
                    for (int k = 0; k < 8; k++)
                    {
                        Vector3 d = Quaternion.Euler(0f, k * 45f, 0f) * Vector3.forward;
                        float free = Physics.Raycast(eye, d, out RaycastHit h, 15f, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore) ? h.distance : 15f;
                        if (free > far) { far = free; best = d; }
                    }
                    // Stand back against the far side so the room is in front.
                    float back = Physics.Raycast(eye, -best, out RaycastHit bh, 15f, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore) ? bh.distance : 0f;
                    eye -= best * Mathf.Max(0f, back - 0.45f);
                    cam.transform.SetPositionAndRotation(eye, Quaternion.LookRotation(best + Vector3.down * 0.12f));
                    cam.nearClipPlane = 0.3f; cam.fieldOfView = fov0;
                    render(cam, Path.Combine(dir, $"view-house-room{r + 1}-before.png"));
                    cam.nearClipPlane = house.indoorNear;
                    for (int i = 0; i < 120; i++) ViewComfort.Apply(cam, 16f, 1f / 30f);
                    Debug.Log($"[View] house room {r + 1}: {far:F1} m across, field of view {fov0:F0} -> {cam.fieldOfView:F1}");
                    render(cam, Path.Combine(dir, $"view-house-room{r + 1}-after.png"));
                    cam.fieldOfView = fov0;
                }
                // Walk test: how much of each room's floor a person fits on (a standing capsule, the old 0.3 m
                // body and the new 0.2 m indoor one), and how much of it can be reached from the room's middle
                // without squeezing through a gap the body does not fit.
                for (int r = 0; r < rooms; r++)
                    foreach (float radius in new[] { 0.3f, 0.2f })
                        WalkTest(house, r, radius);
                foreach (float radius in new[] { 0.3f, 0.2f }) HouseReach(house, radius, dir);
                HideHorse(horse, false);
            }

            // 6. A ride past the barn's side and one under the yard tree, step by step: how far the camera jumps
            //    in one frame, and how often the rider is out of sight, in leaves or has a solid edge by the lens.
            if (barn != null && barnSideTo != barnSideFrom) RideTest("barn side", horse, player, barnSideFrom, barnSideTo, 40f);
            if (tree != null) RideTest("yard tree", horse, player, tree.transform.position + new Vector3(-9f, 0f, 3.5f), tree.transform.position + new Vector3(9f, 0f, 3.5f), 20f);
            cam.fieldOfView = fov0;
            cam.ResetAspect();
        }

        static Vector3 barnSideFrom, barnSideTo;

        static readonly Collider[] blockers = new Collider[16];
        static readonly System.Collections.Generic.Dictionary<string, int> blockedBy = new System.Collections.Generic.Dictionary<string, int>();

        /// <summary>What the riding camera sees right by the lens: the solver's edge value and what five rays
        /// across the middle of the frame hit within 3 m (the barn corner post question).</summary>
        static void LensReport(Camera cam, string stem, Transform ignoreA, Transform ignoreB)
        {
            var sb = new System.Text.StringBuilder();
            bool back = Physics.queriesHitBackfaces;
            Physics.queriesHitBackfaces = true;     // a single-sided board seen from behind still counts here
            foreach (float x in new[] { 0.05f, 0.15f, 0.25f, 0.5f, 0.85f, 0.95f })
            {
                Ray ray = cam.ViewportPointToRay(new Vector3(x, 0.5f, 0f));
                int n = Physics.RaycastNonAlloc(ray, edgeProbe, 10f, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Collide);
                string what = "nothing";
                float best = 9f;
                for (int k = 0; k < n; k++)
                {
                    var h = edgeProbe[k];
                    if (h.distance >= best) continue;
                    best = h.distance;
                    what = $"{h.collider.name} ({h.collider.GetType().Name}{(h.collider.isTrigger ? ", trigger" : "")}) {h.distance:F2} m";
                }
                sb.Append($"x{x:F2}: {what}; ");
            }
            Physics.queriesHitBackfaces = back;
            Vector3 ahead = cam.transform.forward;
            Debug.Log($"[View] {stem} lens: edge value {ViewSolver.NearSolid(cam.transform.position, ahead, ignoreA, ignoreB):F1}, field of view {cam.fieldOfView:F0}, aspect {cam.aspect:F2}; {sb}");
        }
        static readonly RaycastHit[] edgeProbe = new RaycastHit[12];

        static bool Fits(Vector3 p, float radius)
        {
            if (Physics.Raycast(p + Vector3.up * 1.2f, Vector3.down, out RaycastHit floor, 2.5f, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore)) p = floor.point;
            int nb = Physics.OverlapCapsuleNonAlloc(p + Vector3.up * (radius + 0.36f), p + Vector3.up * (1.75f - radius), radius, blockers, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore);
            for (int k = 0; k < nb; k++)
            {
                if (blockers[k] is CharacterController) continue;
                if (blockers[k].GetComponentInParent<RanchDoor>() != null) continue;   // doors swing open as you come
                return false;
            }
            return true;
        }

        /// <summary>Doorways: one grid over every ground-floor room, flooded from the first room's middle, so a
        /// doorway the body does not fit through shows up as a room reached 0%.</summary>
        static void HouseReach(RanchHouse house, float radius, string dir)
        {
            int rooms = Mathf.Min(house.roomMin.Length, house.roomMax.Length);
            if (rooms == 0) return;
            float y0 = house.roomMin[0].y;
            Vector3 lo = house.roomMin[0], hi = house.roomMax[0];
            for (int r = 1; r < rooms; r++)
            {
                if (Mathf.Abs(house.roomMin[r].y - y0) > 1f) continue;   // another floor
                lo = Vector3.Min(lo, house.roomMin[r]); hi = Vector3.Max(hi, house.roomMax[r]);
            }
            const float cell = 0.2f;
            int nx = Mathf.Max(1, Mathf.FloorToInt((hi.x - lo.x) / cell)), nz = Mathf.Max(1, Mathf.FloorToInt((hi.z - lo.z) / cell));
            if (nx * nz > 40000) return;
            var fits = new bool[nx, nz];
            for (int i = 0; i < nx; i++)
                for (int j = 0; j < nz; j++)
                    fits[i, j] = Fits(house.transform.TransformPoint(new Vector3(lo.x + (i + 0.5f) * cell, y0, lo.z + (j + 0.5f) * cell)), radius);
            Vector3 mid = (house.roomMin[0] + house.roomMax[0]) * 0.5f;
            int si = -1, sj = -1; float bestD = float.MaxValue;
            for (int i = 0; i < nx; i++)
                for (int j = 0; j < nz; j++)
                {
                    if (!fits[i, j]) continue;
                    float x = lo.x + (i + 0.5f) * cell - mid.x, z = lo.z + (j + 0.5f) * cell - mid.z;
                    if (x * x + z * z < bestD) { bestD = x * x + z * z; si = i; sj = j; }
                }
            if (si < 0) return;
            var seen = new bool[nx, nz];
            var q = new System.Collections.Generic.Queue<(int, int)>();
            q.Enqueue((si, sj)); seen[si, sj] = true;
            while (q.Count > 0)
            {
                var (i, j) = q.Dequeue();
                foreach (var (di, dj) in new[] { (1, 0), (-1, 0), (0, 1), (0, -1) })
                {
                    int x = i + di, z = j + dj;
                    if (x < 0 || z < 0 || x >= nx || z >= nz || seen[x, z] || !fits[x, z]) continue;
                    seen[x, z] = true; q.Enqueue((x, z));
                }
            }
            var sb = new System.Text.StringBuilder();
            for (int r = 0; r < rooms; r++)
            {
                if (Mathf.Abs(house.roomMin[r].y - y0) > 1f) { sb.Append($"room {r + 1} upstairs; "); continue; }
                int f = 0, got = 0;
                for (int i = 0; i < nx; i++)
                    for (int j = 0; j < nz; j++)
                    {
                        float x = lo.x + (i + 0.5f) * cell, z = lo.z + (j + 0.5f) * cell;
                        if (x < house.roomMin[r].x || x > house.roomMax[r].x || z < house.roomMin[r].z || z > house.roomMax[r].z || !fits[i, j]) continue;
                        f++; if (seen[i, j]) got++;
                    }
                sb.Append($"room {r + 1} {(f > 0 ? 100f * got / f : 0f):F0}%; ");
            }
            // A map from above (house +z up the picture): dark = no room for the body, green = reached from
            // the middle of the house, orange = room to stand but walled off.
            var map = new Texture2D(nx, nz, TextureFormat.RGB24, false);
            int reachedCells = 0;
            for (int i = 0; i < nx; i++)
                for (int j = 0; j < nz; j++)
                {
                    if (seen[i, j]) reachedCells++;
                    map.SetPixel(i, j, !fits[i, j] ? new Color(0.15f, 0.15f, 0.15f) : seen[i, j] ? new Color(0.3f, 0.8f, 0.3f) : new Color(1f, 0.6f, 0.1f));
                }
            map.Apply();
            File.WriteAllBytes(Path.Combine(dir, $"view-house-walkmap-{Mathf.RoundToInt(radius * 100)}.png"), map.EncodeToPNG());
            UnityEngine.Object.DestroyImmediate(map);
            Debug.Log($"[View] house doorways, body {radius:F1} m, from room 1: {sb}reached {reachedCells * cell * cell:F1} m2 of floor");
        }

        static void WalkTest(RanchHouse house, int room, float radius)
        {
            Vector3 a = house.roomMin[room], b = house.roomMax[room];
            const float cell = 0.25f;
            int nx = Mathf.Max(1, Mathf.FloorToInt((b.x - a.x) / cell)), nz = Mathf.Max(1, Mathf.FloorToInt((b.z - a.z) / cell));
            var fits = new bool[nx, nz];
            int free = 0;
            for (int i = 0; i < nx; i++)
                for (int j = 0; j < nz; j++)
                {
                    Vector3 p = house.transform.TransformPoint(new Vector3(a.x + (i + 0.5f) * cell, a.y, a.z + (j + 0.5f) * cell));
                    // Stand on the floor below the cell (the room box starts at floor height).
                    if (Physics.Raycast(p + Vector3.up * 1.2f, Vector3.down, out RaycastHit floor, 2.5f, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore)) p = floor.point;
                    int nb = Physics.OverlapCapsuleNonAlloc(p + Vector3.up * (radius + 0.36f), p + Vector3.up * (1.75f - radius), radius, blockers, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore);
                    bool ok = true;
                    for (int k = 0; k < nb; k++)
                    {
                        if (blockers[k] is CharacterController) continue;
                        ok = false;
                        string key = blockers[k].name + " (" + blockers[k].GetType().Name + ")";
                        blockedBy.TryGetValue(key, out int c); blockedBy[key] = c + 1;
                    }
                    fits[i, j] = ok;
                    if (ok) free++;
                }
            // Reach: flood out from the free cell nearest the middle.
            if (radius < 0.25f)
            {
                var top = new System.Collections.Generic.List<System.Collections.Generic.KeyValuePair<string, int>>(blockedBy);
                top.Sort((x, y) => y.Value.CompareTo(x.Value));
                var sb = new System.Text.StringBuilder();
                for (int k = 0; k < Mathf.Min(6, top.Count); k++) sb.Append(top[k].Key).Append(' ').Append(top[k].Value).Append(", ");
                Debug.Log($"[View] house room {room + 1}: {nx}x{nz} cells of {cell} m; blocked by {sb}");
            }
            blockedBy.Clear();
            int si = -1, sj = -1; float bestD = float.MaxValue;
            for (int i = 0; i < nx; i++)
                for (int j = 0; j < nz; j++)
                    if (fits[i, j]) { float d = (i - nx / 2f) * (i - nx / 2f) + (j - nz / 2f) * (j - nz / 2f); if (d < bestD) { bestD = d; si = i; sj = j; } }
            int reached = 0;
            if (si >= 0)
            {
                var seen = new bool[nx, nz];
                var q = new System.Collections.Generic.Queue<(int, int)>();
                q.Enqueue((si, sj)); seen[si, sj] = true;
                while (q.Count > 0)
                {
                    var (i, j) = q.Dequeue(); reached++;
                    foreach (var (di, dj) in new[] { (1, 0), (-1, 0), (0, 1), (0, -1) })
                    {
                        int x = i + di, z = j + dj;
                        if (x < 0 || z < 0 || x >= nx || z >= nz || seen[x, z] || !fits[x, z]) continue;
                        seen[x, z] = true; q.Enqueue((x, z));
                    }
                }
            }
            Debug.Log($"[View] house room {room + 1} walk, body {radius:F1} m: fits on {100f * free / (nx * nz):F0}% of the floor, " +
                      $"reaches {(free > 0 ? 100f * reached / free : 0f):F0}% of that from the middle");
        }

        static void RideTest(string name, RanchHorse horse, RanchPlayer player, Vector3 from, Vector3 to, float rideYaw)
            => RideTest(name, horse, player, new[] { from, to }, rideYaw, 4f);

        /// <summary>Rides the horse along path at a trot, frame by frame, and logs how the camera copes. The heading
        /// turns smoothly toward each next point, as a rider steering round a bend would.</summary>
        static void RideTest(string name, RanchHorse horse, RanchPlayer player, Vector3[] path, float rideYaw, float speed)
            => RideTest(name, horse, player, path, rideYaw, speed, null, null, null);

        /// <summary>As above, and with cam and render given, a still at every frame in shotFrames, for each camera
        /// (stem-old-N.png, stem-new-N.png): what the rider sees partway through the ride.</summary>
        static void RideTest(string name, RanchHorse horse, RanchPlayer player, Vector3[] path, float rideYaw, float speed,
                             Camera shotCam, Action<Camera, string> render, string stem, params int[] shotFrames)
        {
            path = Unjam(name, path, horse.transform, player != null ? player.transform : null);
            // The same ride with the camera before B1507 and with the one that holds the player's angle, side by side.
            foreach (bool hold in new[] { false, true })
                RideOnce(name, horse, player, path, rideYaw, speed, hold, shotCam, render, stem, shotFrames);
        }

        static void RideOnce(string name, RanchHorse horse, RanchPlayer player, Vector3[] path, float rideYaw, float speed, bool hold,
                             Camera shotCam = null, Action<Camera, string> render = null, string stem = null, int[] shotFrames = null)
        {
            var solver = new ViewSolver { hold = hold };
            string mode = hold ? "new" : "old";
            int offAngle = 0;                      // frames the camera is more than 3 degrees off the player's angle
            float swung = 0f, lastOff = 0f;        // and how far it turned by itself, all told
            int inWoods = 0;
            ViewSolver.Overflows = 0;
            ViewSolver.StartTestClock();
            Transform riderT = player != null ? player.transform : null;
            string scene = ScenePrint(path, horse.transform, riderT);
            // The saddle point moves with whatever pose earlier stills left the horse in (1.43 m on one build,
            // 1.54 m on the next, runs 51650100474 and 51654292365), which made the same ride score differently:
            // ride with a fixed saddle point instead.
            Vector3 seatLocal = new Vector3(0f, 1.5f, -0.05f);
            scene += $", saddle point {seatLocal.x:F2},{seatLocal.y:F2},{seatLocal.z:F2}";
            float dt = 1f / 30f;
            int frames = 0, hidden = 0, leafy = 0, edgy = 0, bodyHidden = 0, jumpy = 0, jolts = 0, jammed = 0;
            float worst = 0f, nearestCam = float.MaxValue, turnMax = 0f, worstJolt = 0f;
            Vector3 lastStep = Vector3.zero;
            string pressedBy = "-", jumpAt = "-", bodyBy = "-", leafAt = "-";
            Vector3 last = Vector3.zero, focusSmooth = Vector3.zero, vel = Vector3.zero, lastLook = Vector3.forward;
            Transform rider = player != null ? player.transform : null;
            var series = new System.Text.StringBuilder();
            float yaw = float.NaN;
            for (int seg = 0; seg + 1 < path.Length; seg++)
            {
                Vector3 from = path[seg], to = path[seg + 1];
                Vector3 flat = to - from; flat.y = 0f;
                if (flat.sqrMagnitude < 0.01f) continue;
                float segYaw = Mathf.Atan2(flat.x, flat.z) * Mathf.Rad2Deg;
                if (float.IsNaN(yaw)) yaw = segYaw;
                int n = Mathf.CeilToInt(flat.magnitude / speed / dt);
                for (int i = 0; i <= n; i++)
                {
                    Vector3 p = Vector3.Lerp(from, to, i / (float)n);
                    Ground(ref p, 0f);
                    yaw = Mathf.MoveTowardsAngle(yaw, segYaw, 60f * dt);
                    horse.transform.SetPositionAndRotation(p, Quaternion.Euler(0f, yaw, 0f));
                    Physics.SyncTransforms();
                    Vector3 focus = horse.transform.TransformPoint(seatLocal) + Vector3.up * 0.45f;
                    focusSmooth = frames == 0 ? focus : Vector3.SmoothDamp(focusSmooth, focus, ref vel, 0.08f, Mathf.Infinity, dt);
                    Vector3 cam = solver.Solve(focusSmooth, yaw + rideYaw, 14f, 5.2f + speed * 0.12f, horse.transform, rider, dt);
                    Vector3 d = cam - focusSmooth;
                    Vector3 look = (focusSmooth - cam).normalized;
                    if (solver.WallFree(focusSmooth, d.normalized, d.magnitude, horse.transform, rider, out _) < d.magnitude - 0.35f) hidden++;
                    float off = Vector3.Angle(d, Quaternion.Euler(14f, yaw + rideYaw, 0f) * Vector3.back);
                    if (off > 3f) offAngle++;
                    if (frames > 0) swung += Mathf.Abs(off - lastOff);
                    lastOff = off;
                    if (Physics.CheckSphere(focusSmooth, 0.3f, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore) && !FocusFree(focusSmooth, horse.transform, rider)) jammed++;
                    if (ViewSolver.BodyHidden(cam, focusSmooth, horse.transform, rider) > 0f)
                    {
                        bodyHidden++;
                        Vector3 low = focusSmooth + Vector3.down * 1.0f;
                        if (bodyBy == "-" && Physics.Linecast(cam, low, out RaycastHit bh, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore))
                            bodyBy = bh.collider.name + " at frame " + frames;
                    }
                    if (Canopy.Depth(cam) > 0f) { leafy++; if (leafAt == "-") leafAt = $"frame {frames}, {Canopy.Depth(cam):F2} m deep, {d.magnitude:F1} m out"; }
                    if (ViewSolver.NearSolid(cam, -d.normalized, horse.transform, rider) > 0f) edgy++;
                    if (frames > 0)
                    {
                        float extra = Vector3.Distance(cam, last) - speed * dt;
                        worst = Mathf.Max(worst, extra);
                        if (extra > 0.2f) jumpy++;                          // faster than 6 m/s beyond the horse's own move
                        // A jolt (B564): the camera's speed changes by more than 7.5 m/s from one frame to the next (less is the horse's step over bumps). A
                        // smooth swing can be fast, but it speeds up and slows down gradually.
                        Vector3 step = cam - last;
                        float jolt = (step - lastStep).magnitude;
                        if (frames > 1 && jolt > 0.25f) jolts++;
                        if (frames > 1) worstJolt = Mathf.Max(worstJolt, jolt);
                        lastStep = step;
                        turnMax = Mathf.Max(turnMax, Vector3.Angle(look, lastLook));
                    }
                    if (d.magnitude < nearestCam && Physics.SphereCast(focusSmooth, 0.3f, d.normalized, out RaycastHit what, 5.4f, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore))
                        pressedBy = what.collider.name + " at frame " + frames;
                    if (d.magnitude < nearestCam && frames > 0 && Vector3.Distance(cam, last) - speed * dt > 1f) jumpAt = "frame " + frames;
                    nearestCam = Mathf.Min(nearestCam, d.magnitude);
                    if (frames % 2 == 0) series.Append(d.magnitude.ToString("F1")).Append(',').Append(Mathf.Repeat(Mathf.Atan2(-d.x, -d.z) * Mathf.Rad2Deg - yaw + 180f, 360f).ToString("F0")).Append(';');
                    if (shotCam != null && render != null && shotFrames != null && System.Array.IndexOf(shotFrames, frames) >= 0)
                    {
                        float fov0 = shotCam.fieldOfView;
                        shotCam.transform.SetPositionAndRotation(cam, Quaternion.LookRotation(solver.LookPoint(focusSmooth, cam) - cam, Vector3.up));
                        shotCam.nearClipPlane = Mathf.Max(0.1f, solver.NearClip);
                        for (int k = 0; k < 60; k++) ViewComfort.Apply(shotCam, solver.FovAdd, dt);
                        ViewCut.Set(cam, focusSmooth + Vector3.down * 0.4f, hold ? 2.4f : 1.25f);   // as RanchPlayer does
                        render(shotCam, $"{stem}-{mode}-{frames}.png");
                        ViewCut.Off();
                        shotCam.nearClipPlane = 0.1f;
                        Debug.Log($"[View] {Path.GetFileName(stem)} frame {frames} ({mode}): near clip {solver.NearClip:F2} m, in woods {solver.InWoods}, camera {d.magnitude:F1} m out, {cam.y - Mathf.Min(p.y, cam.y):F1} m above the horse's feet, " +
                                  $"angle {Mathf.Repeat(Mathf.Atan2(-d.x, -d.z) * Mathf.Rad2Deg - yaw + 180f, 360f) - 180f:F0} deg round, pitch {Mathf.Asin(Mathf.Clamp(d.normalized.y, -1f, 1f)) * Mathf.Rad2Deg:F0} deg, " +
                                  $"leaves at the camera {Canopy.Depth(cam):F2} m deep, leafy view {Canopy.Blocked(focusSmooth, d.normalized, d.magnitude):F2}");
                        ViewComfort.Apply(shotCam, 0f, 10f);
                        shotCam.fieldOfView = fov0;
                    }
                    if (solver.InWoods) inWoods++;
                    last = cam; lastLook = look;
                    frames++;
                    ViewSolver.TestClock += dt;
                }
            }
            Debug.Log($"[View] ride {name} ({mode} camera): {frames} frames, off your angle {offAngle}, turned by itself {swung:F0} deg, under trees {inWoods}, jolts {jolts} (worst {worstJolt:F2} m), fast frames {jumpy}, view changes {solver.Switches}, sharpest turn {turnMax:F1} deg in a frame, " +
                      $"rider hidden {hidden}, horse partly hidden {bodyHidden} (first by {bodyBy}), camera in leaves {leafy} (first {leafAt}), solid edge by the lens {edgy}, " +
                      $"biggest jump beyond the horse's own move {worst:F2} m, nearest {nearestCam:F2} m (near {pressedBy}; jump at {jumpAt}), rider's head in a wall {jammed} frames (the path, not the camera)");
            ViewSolver.TestClock = -1f;
            Debug.Log($"[View] series {name} ({mode}): {series}");
            Debug.Log($"[View] scene {name} ({mode}): {scene}, crowns {Canopy.Count}, full hit buffers {ViewSolver.Overflows}");
        }

        static readonly Collider[] focusHits = new Collider[16];

        /// <summary>Moves each point of a test ride where the rider's head would be in a wall (cave lanterns hang on
        /// the rock, the barn aisle ride ran 1.5 m past the end stalls) to the nearest spot within 2.5 m where it
        /// is not: 34 frames of the aisle ride and 60 of the cave 2 ride had the head in a wall (run 51736973668),
        /// which a real horse can't do and which pulled the camera in to 0.2 m for nothing.</summary>
        static Vector3[] Unjam(string name, Vector3[] path, Transform horse, Transform rider)
        {
            // Every 2 m along the way, not only at the corners: in cave 2 the straight runs between lanterns
            // still cut through the rock (32 frames, run 51749350688).
            var fine = new System.Collections.Generic.List<Vector3>();
            for (int i = 0; i + 1 < path.Length; i++)
            {
                int n = Mathf.Max(1, Mathf.CeilToInt(Vector3.Distance(path[i], path[i + 1]) / 2f));
                for (int k = 0; k < n; k++) fine.Add(Vector3.Lerp(path[i], path[i + 1], k / (float)n));
            }
            fine.Add(path[path.Length - 1]);
            var o = fine.ToArray();
            int moved = 0;
            Vector3 head = new Vector3(0f, 1.95f, 0f);
            for (int i = 0; i < o.Length; i++)
            {
                if (FocusFree(o[i] + head, horse, rider)) continue;
                bool done = false;
                for (float r = 0.25f; r <= 2.5f && !done; r += 0.25f)
                    for (int k = 0; k < 16 && !done; k++)
                    {
                        Vector3 q = o[i] + Quaternion.Euler(0f, k * 22.5f, 0f) * Vector3.forward * r;
                        Ground(ref q, 0f);
                        if (!FocusFree(q + head, horse, rider)) continue;
                        o[i] = q; moved++; done = true;
                    }
            }
            if (moved > 0) Debug.Log($"[View] {name}: moved {moved} of {o.Length} path points out of walls");
            return o;
        }

        /// <summary>True when nothing but the horse, the rider and people walking past is within 0.3 m of the point.</summary>
        static bool FocusFree(Vector3 p, Transform horse, Transform rider)
        {
            int n = Physics.OverlapSphereNonAlloc(p, 0.3f, focusHits, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore);
            for (int i = 0; i < n; i++)
            {
                var t = focusHits[i].transform;
                if (t.IsChildOf(horse) || (rider != null && t.IsChildOf(rider)) || focusHits[i] is CharacterController) continue;
                return false;
            }
            return true;
        }

        /// <summary>A fingerprint of every collider within 10 m of the path (count, and a hash of their rounded
        /// bounds), so two builds' rides can be told apart when the scene, not the camera, changed.</summary>
        static readonly System.Collections.Generic.HashSet<Vector3> printed = new System.Collections.Generic.HashSet<Vector3>();

        static string ScenePrint(Vector3[] path, Transform horse, Transform rider)
        {
            var b = new Bounds(path[0], Vector3.zero);
            foreach (var p in path) b.Encapsulate(p);
            b.Expand(new Vector3(20f, 12f, 20f));
            var cols = Physics.OverlapBox(b.center, b.extents, Quaternion.identity, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore);
            var keys = new System.Collections.Generic.List<string>();
            int counted = 0;
            foreach (var c in cols)
            {
                if (c.transform.IsChildOf(horse) || (rider != null && c.transform.IsChildOf(rider))) continue;   // they ride the path
                counted++;
                var cb = c.bounds;
                keys.Add($"{c.name}@{(c.transform.parent != null ? c.transform.parent.name : "-")}|{Mathf.Round(cb.center.x * 10f)}|{Mathf.Round(cb.center.y * 10f)}|{Mathf.Round(cb.center.z * 10f)}|{Mathf.Round(cb.size.magnitude * 10f)}");
            }
            keys.Sort(System.StringComparer.Ordinal);
            if (!printed.Contains(path[0])) { printed.Add(path[0]); Debug.Log("[View] colliders " + path[0] + ": " + string.Join("; ", keys)); }
            unchecked
            {
                int h = 17;
                foreach (var k in keys) foreach (char ch in k) h = h * 31 + ch;
                return $"{counted} colliders, hash {h:X8}";
            }
        }

        /// <summary>Explorable caves (world thread, B524): ride in from the mouth past the lanterns (CaveLight
        /// markers) to the last chamber, with stills at the mouth, mid-way and in a chamber, and stand on foot in
        /// a chamber.</summary>
        static void Caves(Camera cam, RanchHorse horse, RanchPlayer player, string dir, float fov0, Action<Camera, string> render)
        {
            var caves = UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsSortMode.None)
                .Where(t => t.name.StartsWith("CaveSystem") && (t.parent == null || !t.parent.name.StartsWith("CaveSystem")))
                .OrderBy(t => t.name).ToArray();
            Debug.Log($"[View] explorable caves in the scene: {caves.Length}");
            for (int c = 0; c < Mathf.Min(2, caves.Length); c++)
            {
                Transform cave = caves[c];
                // Floor points under the lights, in order along the passage (each next one the nearest left).
                var left = cave.GetComponentsInChildren<Transform>(true).Where(t => t.name.StartsWith("CaveLight")).Select(t => t.position).ToList();
                var path = new System.Collections.Generic.List<Vector3>();
                Vector3 here = cave.position;
                Ground(ref here, 0f);
                path.Add(here);
                while (left.Count > 0)
                {
                    Vector3 next = left.OrderBy(q => (q - here).sqrMagnitude).First();
                    left.Remove(next);
                    Vector3 floor = next;
                    if (Physics.Raycast(next, Vector3.down, out RaycastHit fh, 15f, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore)) floor = fh.point;
                    // A lantern stands by the wall: ride a little in from it, toward the passage's middle.
                    Vector3 mid = (here + floor) * 0.5f;
                    floor = Vector3.Lerp(floor, mid, 0.3f);
                    path.Add(floor);
                    here = floor;
                }
                Debug.Log($"[View] {cave.name}: {path.Count - 1} lights, path {path.Zip(path.Skip(1), (a, b) => Vector3.Distance(a, b)).Sum():F0} m");
                if (path.Count < 3) continue;
                RideTest(cave.name + " passage", horse, player, path.ToArray(), 0f, 4f);
                int[] at = { 1, path.Count / 2, path.Count - 1 };
                string[] tag = { "mouth", "middle", "end" };
                for (int k = 0; k < at.Length; k++)
                {
                    int i = at[k];
                    Vector3 prev = path[i - 1], spot = path[i];
                    Vector3 d = spot - prev; d.y = 0f;
                    float yaw = Mathf.Atan2(d.x, d.z) * Mathf.Rad2Deg;
                    Riding(cam, horse, player, spot, yaw, 0f, 14f, Path.Combine(dir, $"view-cave{c + 1}-{tag[k]}"), render);
                }
                HideHorse(horse, true);
                Vector3 eye = path[path.Count - 1] + Vector3.up * 1.62f;
                Vector3 look = path[path.Count - 2] - path[path.Count - 1]; look.y = 0f;
                OnFoot(cam, eye, look.normalized, Path.Combine(dir, $"view-cave{c + 1}-onfoot"), cave.name, fov0, render);
                HideHorse(horse, false);
            }
        }

        static void Ground(ref Vector3 p, float above)
        {
            if (Physics.Raycast(p + Vector3.up * 1.0f, Vector3.down, out RaycastHit hit, 40f, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore))
            { p.y = hit.point.y + above; return; }
            // Below the ground (a spot given at sea level on a hill): the terrain's own height. The forest gallop
            // ran at height 0 under the hills because of this, so it never met a single crown.
            foreach (var t in Terrain.activeTerrains)
            {
                if (t == null || t.terrainData == null) continue;
                Vector3 o = t.GetPosition(), size = t.terrainData.size;
                if (p.x < o.x || p.z < o.z || p.x > o.x + size.x || p.z > o.z + size.z) continue;
                p.y = o.y + t.SampleHeight(p) + above;
                if (Physics.Raycast(p + Vector3.up * 1.0f, Vector3.down, out hit, 4f, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore))
                    p.y = hit.point.y + above;
                return;
            }
        }

        // ------------------------------------------------------------------ on foot, from behind (B1526, B1527)
        static AnimationClip FootClip(string name) =>
            UnityEditor.AssetDatabase.LoadAllAssetsAtPath($"Assets/People/Art/Animations/{name}.fbx").OfType<AnimationClip>()
                .FirstOrDefault(c => !c.name.StartsWith("__preview__"));

        /// <summary>The person on foot: the old view from the eyes (view-foot-X-before) and the new one from behind
        /// (view-foot-X-after), and each movement from the front and side (view-foot-X-look).</summary>
        static void FootShots(string dir, Action<Camera, string> render)
        {
            var cam = Camera.main;
            var player = UnityEngine.Object.FindFirstObjectByType<RanchPlayer>();
            if (cam == null || player == null || player.riderFigure == null) { Debug.LogWarning("[View] no player for the on-foot stills"); return; }
            cam.transform.SetParent(null, true);
            cam.aspect = 16f / 9f;
            float fov0 = cam.fieldOfView;
            var capsule = player.GetComponent<CharacterController>();
            if (capsule != null) capsule.enabled = false;
            var fig = player.riderFigure;
            fig.SetParent(null, true);
            fig.localScale = Vector3.one;
            fig.gameObject.SetActive(true);

            void Clip(string name, float at)
            {
                var clip = FootClip(name);
                var anim = fig.GetComponentInChildren<Animator>();
                if (clip == null || anim == null) { Debug.LogWarning("[View] on foot: no clip " + name); return; }
                if (!sampling) { sampling = true; UnityEditor.AnimationMode.StartAnimationMode(); }
                UnityEditor.AnimationMode.BeginSampling();
                UnityEditor.AnimationMode.SampleAnimationClip(anim.gameObject, clip, clip.length * at);
                UnityEditor.AnimationMode.EndSampling();
            }

            // Skinned meshes are only skinned once per editor frame, so a figure moved again in the same frame is drawn as it was
            // (the first gait pictures, CI run 51896826662): draw copies of its meshes as they are now.
            void Baked(string file)
            {
                var made = new List<UnityEngine.Object>();
                var hid = new List<SkinnedMeshRenderer>();
                var block = new MaterialPropertyBlock();
                try
                {
                    foreach (var s in fig.GetComponentsInChildren<SkinnedMeshRenderer>())
                    {
                        if (!s.enabled || s.forceRenderingOff || s.sharedMesh == null) continue;
                        var mesh = new Mesh(); made.Add(mesh);
                        s.BakeMesh(mesh, true);
                        var go = new GameObject("Baked"); made.Add(go);
                        go.layer = s.gameObject.layer;
                        go.transform.SetPositionAndRotation(s.transform.position, s.transform.rotation);
                        go.transform.localScale = s.transform.lossyScale;
                        go.AddComponent<MeshFilter>().sharedMesh = mesh;
                        var r = go.AddComponent<MeshRenderer>();
                        r.sharedMaterials = s.sharedMaterials; r.shadowCastingMode = s.shadowCastingMode;
                        s.GetPropertyBlock(block); r.SetPropertyBlock(block);
                        s.forceRenderingOff = true; hid.Add(s);
                    }
                    render(cam, file);
                }
                finally
                {
                    foreach (var s in hid) s.forceRenderingOff = false;
                    foreach (var o in made) UnityEngine.Object.DestroyImmediate(o);
                }
            }

            // The figure really walking and running, its Animator running as in the game (B1589, user: "person walking with camera
            // behind it is not good - legs going everywhere"). Measured on every frame: how far a foot is to the side of its
            // own hip, and how far the foot on the ground slides. Pictures of one whole stride from behind.
            void Gaits(string tag, Vector3 at, float yaw)
            {
                if (!global::Ranch.EditorTools.ShotFilter.Any("view-foot-gait")) return;
                // Each clip's own avatar against the figure's: a joint that rests differently turns the wrong way in the game.
                foreach (var clip in new[] { "RunWalk", "Run", "RunFast" })
                    try
                    {
                        var own = UnityEditor.AssetDatabase.LoadAllAssetsAtPath($"Assets/People/Art/Animations/MH_{tag}_{clip}.fbx").OfType<Avatar>().First().humanDescription.skeleton;
                        var mine = fig.GetComponentInChildren<Animator>().avatar.humanDescription.skeleton;
                        var far = from a in own join b in mine on a.name equals b.name let deg = Quaternion.Angle(a.rotation, b.rotation) where deg > 3f orderby -deg select $"{a.name} {deg:F0}";
                        Debug.Log($"[View] gait avatar {tag} {clip}: {own.Length} joints, resting differently: {string.Join(", ", far.Take(14))}");
                    }
                    catch (Exception e) { Debug.LogWarning($"[View] gait avatar {tag} {clip}: {e.Message}"); }
                const float dt = 1f / 30f;
                if (sampling) { sampling = false; UnityEditor.AnimationMode.StopAnimationMode(); }     // the Animator itself moves the figure here
                foreach (var g in new[] { ("walk", 1.5f), ("jog", 3.4f), ("run", 7f) })
                {
                    try
                    {
                        var anim = fig.GetComponentInChildren<Animator>();
                        Transform B(HumanBodyBones b) => anim.GetBoneTransform(b);
                        Transform hl = B(HumanBodyBones.LeftUpperLeg), hr = B(HumanBodyBones.RightUpperLeg), fl = B(HumanBodyBones.LeftFoot), fr = B(HumanBodyBones.RightFoot);
                        Vector3 right = Quaternion.Euler(0f, yaw, 0f) * Vector3.right;
                        Transform kl = B(HumanBodyBones.LeftLowerLeg), kr = B(HumanBodyBones.RightLowerLeg), tl = B(HumanBodyBones.LeftToes), tr = B(HumanBodyBones.RightToes);
                        float knee = 0f, toes = 0f;
                        // Sideways offset of the knee from the line hip to ankle, and how far the toes point to the side.
                        void Leg(Transform h, Transform k, Transform f, Transform t)
                        {
                            Vector3 line = f.position - h.position;
                            float s = Mathf.Clamp01(Vector3.Dot(k.position - h.position, line) / Mathf.Max(1e-4f, line.sqrMagnitude));
                            knee = Mathf.Max(knee, Mathf.Abs(Vector3.Dot(k.position - h.position - line * s, right)));
                            if (t == null) return;
                            toes = Mathf.Max(toes, Mathf.Asin(Mathf.Clamp01(Mathf.Abs(Vector3.Dot((t.position - f.position).normalized, right)))) * Mathf.Rad2Deg);
                        }
                        float wide = 0f, cross = 0f, slide = 0f, low = float.MaxValue;
                        int slid = 0;
                        Vector3 lastL = Vector3.zero, lastR = Vector3.zero;
                        var ys = new List<(float y, float v)>();
                        float lean = 0f; int leans = 0;
                        Transform pelvis = B(HumanBodyBones.Hips), nape = B(HumanBodyBones.Neck), skull = B(HumanBodyBones.Head);
                        // How far the top of the head tips to either side, degrees (B1623).
                        float tiltL = 0f, tiltR = 0f;
                        Vector3 crown = WalkFigure.CrownOf(fig);
                        var tips = new List<(float y, float up)>();      // each ankle's height and how far the toes are over it, degrees
                        float Up(Transform f, Transform t) => t == null ? 0f : Mathf.Asin(Mathf.Clamp((t.position - f.position).normalized.y, -1f, 1f)) * Mathf.Rad2Deg;
                        player.transform.SetPositionAndRotation(at, Quaternion.Euler(0f, yaw, 0f));
                        Physics.SyncTransforms();
                        cam.nearClipPlane = 0.1f;
                        player.FootGait(at, yaw, g.Item2, dt, 60, (i, p) =>
                        {
                            float l = Vector3.Dot(fl.position - hl.position, right), r = Vector3.Dot(fr.position - hr.position, right);
                            wide = Mathf.Max(wide, Mathf.Max(-l, r)); cross = Mathf.Max(cross, Mathf.Max(l, -r));
                            Leg(hl, kl, fl, tl); Leg(hr, kr, fr, tr);
                            lean += Vector3.SignedAngle(Vector3.up, Vector3.ProjectOnPlane(nape.position - pelvis.position, right), right); leans++;
                            float tip = Mathf.Asin(Mathf.Clamp(Vector3.Dot(skull.rotation * crown, right), -1f, 1f)) * Mathf.Rad2Deg;
                            tiltL = Mathf.Min(tiltL, tip); tiltR = Mathf.Max(tiltR, tip);
                            tips.Add((fl.position.y - p.y, Up(fl, tl))); tips.Add((fr.position.y - p.y, Up(fr, tr)));
                            if (i > 0)
                            {
                                ys.Add((fl.position.y - p.y, Vector3.ProjectOnPlane(fl.position - lastL, Vector3.up).magnitude / dt));
                                ys.Add((fr.position.y - p.y, Vector3.ProjectOnPlane(fr.position - lastR, Vector3.up).magnitude / dt));
                            }
                            lastL = fl.position; lastR = fr.position;
                            if (i >= 24 || i % 2 != 0) return;       // measured on every frame, twelve pictures of it
                            Vector3 focus = p + Vector3.up * 1.2f;
                            foreach (var v in new[] { ("back", 0f, 3.9f), ("side", 90f, 3.9f) })
                            {
                                cam.fieldOfView = 40f;
                                cam.transform.position = focus + Quaternion.Euler(8f, yaw + v.Item2, 0f) * Vector3.back * v.Item3;
                                cam.transform.rotation = Quaternion.LookRotation(focus + Vector3.down * 0.25f - cam.transform.position, Vector3.up);
                                Baked(Path.Combine(dir, $"view-foot-gait-{tag}-{g.Item1}-{v.Item1}-{i:00}.png"));
                            }
                        });
                        foreach (var y in ys) low = Mathf.Min(low, y.y);
                        float upL = -90f, upR = -90f;                    // on the ground: the highest the toes of each foot are (a level foot is about 25 to 30 below)
                        for (int k = 0; k < tips.Count; k++) if (tips[k].y < low + 0.02f) { if (k % 2 == 0) upL = Mathf.Max(upL, tips[k].up); else upR = Mathf.Max(upR, tips[k].up); }
                        // Sliding, at the toes (the ankle moves as the heel lifts) and in short steps: at a run a foot is down for a tenth of a second.
                        if (tl != null && tr != null)
                        {
                            const float fine = 1f / 120f;
                            var toe = new List<(float y, float v)>();
                            float floor = float.MaxValue;
                            player.FootGait(at, yaw, g.Item2, fine, 240, (i, p) =>
                            {
                                if (i > 60)
                                {
                                    toe.Add((Mathf.Max(tl.position.y, lastL.y) - p.y, Vector3.ProjectOnPlane(tl.position - lastL, Vector3.up).magnitude / fine));
                                    toe.Add((Mathf.Max(tr.position.y, lastR.y) - p.y, Vector3.ProjectOnPlane(tr.position - lastR, Vector3.up).magnitude / fine));
                                }
                                lastL = tl.position; lastR = tr.position;
                            });
                            foreach (var y in toe) floor = Mathf.Min(floor, y.y);
                            foreach (var y in toe) if (y.y < floor + 0.01f) { slide += y.v; slid++; }
                        }
                        string say = $"[View] gait {tag} {g.Item1} at {g.Item2:F1} m/s: feet out to the side {wide * 100f:F0} cm at most, across {cross * 100f:F0} cm, lowest ankle {low * 100f:F0} cm up, the foot on the ground slides {(slid > 0 ? slide / slid : 0f):F2} m/s, knees {knee * 100f:F0} cm to the side, toes {toes:F0} deg to the side, toes over the ankle on the ground {upL:F0} left, {upR:F0} right, leaning {lean / Mathf.Max(1, leans):F0} deg forward, head tipping {-tiltL:F0} deg left to {tiltR:F0} right";
                        if (wide > 0.1f) Debug.LogWarning(say + " FAIL: legs splay"); else Debug.Log(say);
                    }
                    catch (Exception e) { Debug.LogError($"[View] gait {tag} {g.Item1}: {e}"); }
                }
            }

            void Still(string name, Vector3 feet, float yaw, string clip, float at, WalkFigure.Doing d, bool look, float stroke = 0f)
            {
                if (!global::Ranch.EditorTools.ShotFilter.Any("view-foot-" + name)) return;       // no posing for a still nobody asked for
                try
                {
                    // Everything the camera must not mind belongs to the player: the capsule goes along.
                    player.transform.SetPositionAndRotation(feet, Quaternion.Euler(0f, yaw, 0f));
                    Physics.SyncTransforms();
                    Vector3 eye = feet + Vector3.up * (d.sitting ? d.seat.y - feet.y + 0.8f : 1.62f);
                    float room = ViewComfort.Closeness(feet + Vector3.up * 1.62f, player.transform);
                    fig.gameObject.SetActive(false);
                    cam.nearClipPlane = 0.1f;
                    for (int i = 0; i < 90; i++) ViewComfort.Apply(cam, room * 16f, 1f / 30f);
                    cam.transform.SetPositionAndRotation(eye, Quaternion.Euler(4f, yaw, 0f));
                    render(cam, Path.Combine(dir, $"view-foot-{name}-before.png"));
                    for (int i = 0; i < 90; i++) ViewComfort.Apply(cam, room * 12f, 1f / 30f);
                    player.FootStill(cam, feet, yaw, d.sitting ? player.SeatView(d.seat + Vector3.up * 0.68f, yaw) : 0f, 8f, room, d, () => Clip(clip, at), stroke);
                    render(cam, Path.Combine(dir, $"view-foot-{name}-after.png"));
                    var hips = fig.GetComponentInChildren<Animator>().GetBoneTransform(HumanBodyBones.Hips);
                    Debug.Log($"[View] on foot {name}: at {feet}, room {room:F2}, camera {Vector3.Distance(cam.transform.position, feet + Vector3.up * 1.5f):F2} m back, " +
                              $"hips {(hips != null ? hips.position.y - feet.y : 0f):F2} m over the feet, field of view {cam.fieldOfView:F0}");
                    if (look)
                    {
                        player.FootStill(cam, feet, yaw, 125f, 8f, room, d, () => Clip(clip, at), stroke);
                        render(cam, Path.Combine(dir, $"view-foot-{name}-look.png"));
                    }
                }
                catch (Exception e) { Debug.LogWarning($"[View] on foot {name}: {e}"); }
                finally { ViewCut.Off(); cam.fieldOfView = fov0; ViewComfort.Apply(cam, 0f, 10f); cam.fieldOfView = fov0; }
            }

            try
            {
                string who = fig.name.EndsWith("M") ? "M" : "F";
                // Out in the yard, toward the barn.
                Vector3 yard = player.transform.position; Ground(ref yard, 0f);
                var stalls = UnityEngine.Object.FindObjectsByType<RanchStall>(FindObjectsSortMode.None).OrderBy(s => s.name, StringComparer.Ordinal).ToArray();
                Vector3 mid = yard + Vector3.forward * 10f;
                if (stalls.Length > 0) { mid = Vector3.zero; foreach (var s in stalls) mid += s.transform.position; mid /= stalls.Length; }
                float toBarn = Mathf.Atan2(mid.x - yard.x, mid.z - yard.z) * Mathf.Rad2Deg;
                Still("stand", yard, toBarn, $"MH_{who}_Idle", 0.2f, default, true);
                Still("walk", yard, toBarn, $"MH_{who}_Walk", 0.27f, new WalkFigure.Doing { speed = 1.4f }, true);
                Still("run", yard, toBarn, $"MH_{who}_RunFast", 0.3f, new WalkFigure.Doing { speed = 7f }, true);
                Still("jump", yard + Vector3.up * 0.6f, toBarn, $"MH_{who}_Run", 0.25f, new WalkFigure.Doing { speed = 3.4f, airborne = true, rise = 1.5f }, true);
                // On the town square's cobbles (B1758), and as it was, standing on the ground under them.
                var square = UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsSortMode.None).FirstOrDefault(t => t.name == "PlazaCobble" && (t.position - new Vector3(440f, t.position.y, 30f)).magnitude < 5f);
                if (square == null) Debug.LogWarning("[View] on foot: no town square");
                else
                    foreach (bool solid in new[] { false, true })
                    {
                        var floors = square.GetComponentsInChildren<Collider>(true);
                        foreach (var c in floors) c.enabled = solid;
                        Physics.SyncTransforms();
                        Vector3 at = square.position + new Vector3(-7f, 0.5f, -9f); Ground(ref at, 0f);
                        Still(solid ? "square" : "square-sunk", at, -60f, $"MH_{who}_Idle", 0.2f, default, true);
                        foreach (var c in floors) c.enabled = true;
                        Physics.SyncTransforms();
                    }
                if (stalls.Length > 0)
                {
                    Vector3 at = stalls[0].transform.position; Ground(ref at, 0f);
                    Still("stall", at, Mathf.Atan2(mid.x - at.x, mid.z - at.z) * Mathf.Rad2Deg, $"MH_{who}_Idle", 0.2f, default, false);
                    Vector3 aisle = mid; Ground(ref aisle, 0f);
                    Still("aisle", aisle, toBarn, $"MH_{who}_Walk", 0.27f, new WalkFigure.Doing { speed = 1.4f }, false);
                }
                var house = UnityEngine.Object.FindFirstObjectByType<RanchHouse>();
                if (house != null && house.roomMin.Length > 0)
                {
                    if (house.inside != null) house.inside.SetActive(true);
                    for (int r = 0; r < Mathf.Min(2, house.roomMin.Length); r++)
                    {
                        Vector3 lc = (house.roomMin[r] + house.roomMax[r]) * 0.5f; lc.y = house.roomMin[r].y;
                        Vector3 at = house.transform.TransformPoint(lc); Ground(ref at, 0f);
                        float far = 0f, yaw = 0f;
                        for (int k = 0; k < 8; k++)
                        {
                            float free = Physics.Raycast(at + Vector3.up * 1.6f, Quaternion.Euler(0f, k * 45f, 0f) * Vector3.forward, out RaycastHit h, 15f, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore) ? h.distance : 15f;
                            if (free > far) { far = free; yaw = k * 45f; }
                        }
                        Still("house" + (r + 1), at, yaw, $"MH_{who}_Idle", 0.2f, default, false);
                    }
                    // Up the stairs, round on the landing and back along the hall (B1665), with the camera as it was and as it is.
                    // Points in build_house.py's axes: x, y, height, and the way you face in degrees from up the stairs, left positive.
                    var climb = new[] { (0.55f, 1f, 2.4f, 0f), (0.55f, 2.85f, 3.3f, 0f), (0.4f, 3.05f, 3.3f, 90f), (-0.45f, 3f, 3.3f, 135f), (-0.5f, 2.6f, 3.3f, 180f), (-0.5f, 1f, 3.3f, 180f) };
                    Vector3 Spot((float x, float y, float z, float) c) => house.transform.TransformPoint(new Vector3(-c.x, c.z, -c.y));
                    float Way(float left) { Vector3 w = house.transform.TransformDirection(new Vector3(Mathf.Sin(left * Mathf.Deg2Rad), 0f, -Mathf.Cos(left * Mathf.Deg2Rad))); return Mathf.Atan2(w.x, w.z) * Mathf.Rad2Deg; }
                    foreach (bool over in new[] { false, true })
                    {
                        try
                        {
                            var s = new ViewSolver { shortest = 1.1f, swingAt = 0.95f, over = over };
                            ViewSolver.StartTestClock();
                            const float dt = 1f / 30f;
                            float near = 99f, side = 0f; int close = 0, frames = 0;
                            for (int c = 0; c + 1 < climb.Length; c++)
                            {
                                Vector3 a = Spot(climb[c]), b = Spot(climb[c + 1]);
                                // A person drags the view round at about 120 degrees a second, slower than they could walk the bend.
                                int n = Mathf.CeilToInt(Mathf.Max(Vector3.Distance(a, b) / 1.6f, Mathf.Abs(climb[c].Item4 - climb[c + 1].Item4) / 120f) / dt);
                                for (int i = 0; i < n; i++, frames++)
                                {
                                    Vector3 p = Vector3.Lerp(a, b, i / (float)n);
                                    float yaw = Way(Mathf.Lerp(climb[c].Item4, climb[c + 1].Item4, i / (float)n));
                                    player.transform.SetPositionAndRotation(p, Quaternion.Euler(0f, yaw, 0f));
                                    Physics.SyncTransforms();
                                    Vector3 focus = p + Vector3.up * 1.5f, eye = s.Solve(focus, yaw, 8f, 2.5f, player.transform, player.riderFigure, dt) - focus;
                                    near = Mathf.Min(near, eye.magnitude); if (eye.magnitude < 0.95f) close++;
                                    side = Mathf.Max(side, Mathf.Abs(Mathf.DeltaAngle(yaw + 180f, Mathf.Atan2(eye.x, eye.z) * Mathf.Rad2Deg)));
                                    ViewSolver.TestClock += dt;
                                }
                            }
                            Debug.Log($"[View] house stairs, camera over your head {(over ? "on" : "off")}: {frames} frames, nearest {near:F2} m, closer than 0.95 m in {close}, round to the side {side:F0} deg at most");
                        }
                        catch (Exception e) { Debug.LogWarning($"[View] house stairs: {e}"); }
                        finally { ViewSolver.TestClock = -1f; }
                        for (int c = 0; c < climb.Length; c++)
                        {
                            Vector3 at = Spot(climb[c]); float yaw = Way(climb[c].Item4);
                            player.transform.SetPositionAndRotation(at, Quaternion.Euler(0f, yaw, 0f));
                            Physics.SyncTransforms();
                            for (int i = 0; i < 90; i++) ViewComfort.Apply(cam, 12f, 1f / 30f);
                            player.FootStill(cam, at, yaw, 0f, 8f, 1f, default, () => Clip($"MH_{who}_Idle", 0.2f), 0f, over);
                            cam.nearClipPlane = 0.05f;
                            render(cam, Path.Combine(dir, $"view-foot-stairs{c}-{(over ? "after" : "before")}.png"));
                        }
                    }
                    ViewCut.Off(); cam.nearClipPlane = 0.1f; cam.fieldOfView = fov0; ViewComfort.Apply(cam, 0f, 10f); cam.fieldOfView = fov0;
                }
                var doors = UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsSortMode.None).Where(t => t.name.StartsWith("ShopDoor ")).OrderBy(t => t.name, StringComparer.Ordinal).ToArray();
                for (int k = 0; k < Mathf.Min(3, doors.Length); k++)
                {
                    Vector3 step = -doors[k].forward; step.y = 0f; step.Normalize();
                    float yaw = Mathf.Atan2(step.x, step.z) * Mathf.Rad2Deg;
                    if (k == 0)
                        foreach (var (tag, along) in new[] { ("door", -1.5f), ("shop", 3.5f) })
                        {
                            Vector3 at = doors[k].position + step * along; Ground(ref at, 0f);
                            Still(tag, at, yaw, $"MH_{who}_Walk", 0.27f, new WalkFigure.Doing { speed = 1.4f }, false);
                        }
                    FootWalk(doors[k].name + " in", player, doors[k].position - step * 6f, doors[k].position + step * 4f, 0f);
                    FootWalk(doors[k].name + " out", player, doors[k].position + step * 4f, doors[k].position - step * 6f, 0f);
                    FootWalk(doors[k].name + " in, view set 40", player, doors[k].position - step * 6f, doors[k].position + step * 4f, 40f);
                }
                HeldThings(player, yard, toBarn, (name, d) => Still(name, yard, toBarn, $"MH_{who}_Walk", 0.27f, d, true));
                // The run through one stride and the jump from takeoff to landing, seen from the front and side.
                for (int k = 0; k < 6; k++) Still("stride" + k, yard, toBarn, $"MH_{who}_RunFast", k / 6f, new WalkFigure.Doing { speed = 7f }, true);
                for (int k = 0; k < 5; k++)
                {
                    float t = (k + 0.5f) / 5f * 2f * 5.2f / 18f, rise = 5.2f - 18f * t;
                    Still("leap" + k, yard + Vector3.up * (5.2f * t - 9f * t * t), toBarn, $"MH_{who}_RunFast", 0.25f + 0.05f * k, new WalkFigure.Doing { speed = 7f, airborne = true, rise = rise }, true);
                }
                // And straight up from standing.
                for (int k = 0; k < 3; k++)
                    Still("hop" + k, yard + Vector3.up * (0.1f + 0.5f * (k == 1 ? 1f : 0f)), toBarn, $"MH_{who}_Idle", 0.2f, new WalkFigure.Doing { airborne = true, rise = 4.5f - 4.5f * k }, true);
                Gaits(who, yard, toBarn);
                // The boy rider, who shares all of this through his own clips.
                var boyPrefab = Resources.Load<GameObject>("CreatorRider_M");
                if (boyPrefab == null) Debug.LogWarning("[View] on foot: no boy rider for the stills");
                else
                {
                    var girl = fig;
                    var boy = UnityEngine.Object.Instantiate(boyPrefab);
                    boy.name = "RiderM";
                    girl.gameObject.SetActive(false);
                    try
                    {
                        fig = boy.transform; player.riderFigure = fig;
                        Still("boy-stand", yard, toBarn, "MH_M_Idle", 0.2f, default, true);
                        Gaits("M", yard, toBarn);
                        Still("boy-run", yard, toBarn, "MH_M_RunFast", 0.3f, new WalkFigure.Doing { speed = 7f }, true);
                    }
                    finally
                    {
                        fig = girl; player.riderFigure = girl;
                        UnityEngine.Object.DestroyImmediate(boy);
                    }
                }
                // On rented skates at the City Ice Rink: pushing off, gliding round a turn and standing (B1808).
                var rink = UnityEngine.Object.FindFirstObjectByType<World.WorldRink>();
                if (rink != null)
                {
                    Vector3 ice = rink.transform.TransformPoint(rink.middle + new Vector3(4f, 0f, 1f));
                    float along = rink.transform.eulerAngles.y + 90f;
                    for (int k = 0; k < 8; k += 2)
                        Still("skate" + k, ice, along, $"MH_{who}_Idle", 0.2f, new WalkFigure.Doing { speed = 5f, skates = rink.skate, skating = true, skateEffort = 1f }, true, k / 8f);
                    Still("skate-turn", ice, along, $"MH_{who}_Idle", 0.2f, new WalkFigure.Doing { speed = 7f, turn = 35f, skates = rink.skate, skating = true }, true);
                    Still("skate-stand", rink.transform.TransformPoint(rink.counter), rink.transform.eulerAngles.y + 180f, $"MH_{who}_Idle", 0.2f, new WalkFigure.Doing { skates = rink.skate }, true);
                }
                else Debug.LogWarning("[View] on foot: no rink");
                // In a car of the City Wheel at the deck and at the top, and astride a carousel horse (B1816).
                foreach (var ride in UnityEngine.Object.FindObjectsByType<World.WorldRide>(FindObjectsInactive.Exclude, FindObjectsSortMode.None))
                {
                    float was = ride.angle;
                    foreach (int turned in ride.wheel ? new[] { 0, 60, 180 } : new[] { 0, 40 })
                    {
                        ride.angle = ride.wheel ? 270f - ride.seats[9].x + turned : turned;
                        ride.Pose();
                        Vector3 hips = ride.Seat(ride.wheel ? 9 : 2, out float under, out float face);
                        Still((ride.wheel ? "wheel" : "carousel") + turned, new Vector3(hips.x, under, hips.z), face, $"MH_{who}_Idle", 0.2f,
                            new WalkFigure.Doing { sitting = ride.wheel, astride = !ride.wheel, seat = hips, floor = under }, true);
                    }
                    ride.angle = was;
                    ride.Pose();
                }
                // Down the City Pool's slide, and swimming in the pool (B1809).
                var chute = UnityEngine.Object.FindFirstObjectByType<World.WorldSlide>();
                if (chute != null)
                {
                    foreach (int k in new[] { 0, 45, 85 })
                    {
                        Vector3 on = chute.At(chute.Length * k / 100f, out Vector3 way);
                        Still("slide" + k, on + Vector3.up * 0.03f, Mathf.Atan2(way.x, way.z) * Mathf.Rad2Deg, $"MH_{who}_Idle", 0.2f, new WalkFigure.Doing { speed = 4f, sliding = true, slideWay = way }, true);
                    }
                    Vector3 bath = chute.At(chute.Length, out Vector3 last);
                    last.y = 0f;
                    bath += last.normalized * 4f;
                    bath.y = RanchWater.Surface(bath) - 1.25f;
                    Debug.Log($"[View] on foot: in the pool, {RanchWater.SurfaceDepth(bath):F2} m deep");
                    float across = Mathf.Atan2(last.x, last.z) * Mathf.Rad2Deg;
                    Still("pool", bath, across, $"MH_{who}_Idle", 0.2f, new WalkFigure.Doing { speed = 2.4f, swimming = true, surface = true }, true, 0.2f);
                    Still("pool-tread", bath, across, $"MH_{who}_Idle", 0.2f, new WalkFigure.Doing { swimming = true, surface = true }, true, 0.12f);
                    // Closed for the season (B2025): the cover over the water, and you standing on it.
                    if (global::Ranch.EditorTools.ShotFilter.Any("view-foot-pool-closed"))
                    {
                        var covers = new List<GameObject>();
                        try
                        {
                            World.WorldPool.ShowClosed = true;
                            foreach (var p in UnityEngine.Object.FindObjectsByType<World.WorldPool>(FindObjectsSortMode.None)) { var c = p.Refresh(); if (c != null) covers.Add(c); }
                            Physics.SyncTransforms();
                            Vector3 onCover = new Vector3(bath.x, RanchWater.Surface(bath) + 0.05f, bath.z);
                            Still("pool-closed", onCover, across, $"MH_{who}_Idle", 0.2f, new WalkFigure.Doing(), true);
                        }
                        finally
                        {
                            World.WorldPool.ShowClosed = false;
                            foreach (var p in UnityEngine.Object.FindObjectsByType<World.WorldPool>(FindObjectsSortMode.None)) p.Refresh();
                            World.WorldPool.ShowClosed = null;
                            foreach (var c in covers) if (c != null) UnityEngine.Object.DestroyImmediate(c);
                        }
                    }
                }
                // Swimming: the nearest water deep enough round the yard.
                Vector3 swimAt = Vector3.zero; bool water = false;
                for (float r = 20f; r < 1500f && !water; r += 15f)
                    for (int k = 0; k < 24 && !water; k++)
                    {
                        Vector3 q = yard + Quaternion.Euler(0f, k * 15f, 0f) * Vector3.forward * r;
                        Ground(ref q, 0f);
                        if (RanchWater.SurfaceDepth(q) < 2.2f) continue;
                        q.y = RanchWater.Surface(q) - 1.25f;
                        swimAt = q; water = true;
                    }
                if (!water)
                {
                    // None near the ranch: 80 m off the Beach.
                    swimAt = new Vector3(-1750f, -1.25f, 1943f); water = true;
                    toBarn = Mathf.Atan2(90f, 22f) * Mathf.Rad2Deg;
                    Debug.Log($"[View] on foot: swimming off the Beach over {World.WorldSea.DepthAt(swimAt):F1} m of water");
                }
                // One whole stroke of the crawl (B1667).
                for (int k = 0; k < 8 && water; k += 2)
                    Still("swim" + k, swimAt, toBarn, $"MH_{who}_Idle", 0.2f, new WalkFigure.Doing { speed = 2.4f, swimming = true, surface = true }, true, k / 8f);
                if (water)
                {
                    Still("tread", swimAt, toBarn, $"MH_{who}_Idle", 0.2f, new WalkFigure.Doing { swimming = true, surface = true }, true, 0.12f);
                    // Stopped under water: hovering, not standing (B1666).
                    Still("hover", swimAt + Vector3.down * 0.9f, toBarn, $"MH_{who}_Idle", 0.2f, new WalkFigure.Doing { swimming = true }, true, 0.3f);
                    // Under water, a meter and a half over the bottom: one whole breaststroke, then with fins, and the shadow as it was (B1673).
                    Vector3 deep = swimAt;
                    for (float r = 0f; r < 400f && World.WorldSea.DepthAt(deep) < 5f; r += 20f) deep = swimAt + new Vector3(-r, 0f, 0f);
                    deep.y = World.WorldSea.GroundAt(deep) + 0.3f;
                    Debug.Log($"[View] on foot: under water at {deep}, {World.WorldSea.DepthAt(deep):F1} m deep");
                    var sea = UnityEngine.Object.FindFirstObjectByType<World.WorldSea>();
                    cam.transform.position = deep + Vector3.up * 1.5f;
                    if (sea != null) sea.Apply(cam, true);
                    try
                    {
                        for (int k = 0; k < 8; k += 2)
                            Still("under" + k, deep, toBarn, $"MH_{who}_Idle", 0.2f, new WalkFigure.Doing { speed = 2.4f, swimming = true }, true, k / 8f);
                        Still("dash", deep, toBarn, $"MH_{who}_Idle", 0.2f, new WalkFigure.Doing { speed = 7f, swimming = true }, true, 0.12f);
                        SwimShadow.off = true;
                        Still("under0-hard", deep, toBarn, $"MH_{who}_Idle", 0.2f, new WalkFigure.Doing { speed = 2.4f, swimming = true }, true, 0f);
                    }
                    finally { SwimShadow.off = false; if (sea != null) sea.Apply(cam, false); }
                }
                // Off a dock and back up its ladder (B1677): a plain deck and ladder stand in for the docks' own.
                if (water)
                {
                    float top = swimAt.y + 1.25f;
                    Quaternion faceOut = Quaternion.Euler(0f, toBarn, 0f);
                    var dock = new GameObject("Test dock").transform;
                    dock.SetPositionAndRotation(new Vector3(swimAt.x, top + 0.85f, swimAt.z), faceOut);
                    var wood = new Material(Shader.Find("Universal Render Pipeline/Lit")) { color = new Color(0.45f, 0.36f, 0.27f) };
                    void Bar(PrimitiveType kind, Vector3 at, Vector3 size, bool solid, float roll = 0f)
                    {
                        var g = GameObject.CreatePrimitive(kind);
                        g.transform.SetParent(dock, false);
                        g.transform.localPosition = at; g.transform.localScale = size; g.transform.localRotation = Quaternion.Euler(0f, 0f, roll);
                        g.GetComponent<Renderer>().sharedMaterial = wood;
                        if (!solid) UnityEngine.Object.DestroyImmediate(g.GetComponent<Collider>());
                    }
                    try
                    {
                        Bar(PrimitiveType.Cube, new Vector3(0f, -0.1f, -3f), new Vector3(3f, 0.2f, 6f), true);
                        foreach (float x in new[] { -0.24f, 0.24f }) Bar(PrimitiveType.Cylinder, new Vector3(x, -0.55f, 0.04f), new Vector3(0.05f, 0.95f, 0.05f), false);
                        for (int k = 0; k < 6; k++) Bar(PrimitiveType.Cylinder, new Vector3(0f, 0.3f - 0.3f * k, 0.04f), new Vector3(0.035f, 0.24f, 0.035f), false, 90f);
                        Physics.SyncTransforms();
                        Vector3 ahead = faceOut * Vector3.forward;
                        player.transform.SetPositionAndRotation(dock.position - ahead * 0.3f, faceOut);
                        Physics.SyncTransforms();
                        bool edge = player.WouldDive(0.45f);
                        player.transform.position = dock.position - ahead * 2.5f; Physics.SyncTransforms();
                        Debug.Log($"[View] on foot: at the dock's edge a dive {(edge ? "starts" : "does NOT start: FAIL")}, two and a half meters back it {(player.WouldDive(0.45f) ? "starts: FAIL" : "does not")}");
                        foreach (var (n, out_, y, tip) in new[] { (0, 0.55f, 0.95f, 55f), (1, 1.5f, 1.15f, 88f), (2, 2.8f, 0.35f, 122f), (3, 3.6f, -0.75f, 118f) })
                            Still("dive" + n, new Vector3(swimAt.x, top + y, swimAt.z) + ahead * out_, toBarn, $"MH_{who}_Idle", 0.2f, new WalkFigure.Doing { speed = 3f, diving = true, divePitch = tip }, true);
                        for (int k = 0; k < 5; k += 2)
                            Still("climb" + k, new Vector3(swimAt.x, top - 1.1f + k * 0.4f, swimAt.z) + ahead * WalkFigure.LadderStand, toBarn + 180f, $"MH_{who}_Idle", 0.2f, new WalkFigure.Doing { climbing = true, ladder = dock.position }, true);
                    }
                    finally { UnityEngine.Object.DestroyImmediate(dock.gameObject); UnityEngine.Object.DestroyImmediate(wood); }
                }
                // At a grand piano's bench, the hands on the keys (B2026).
                if (global::Ranch.EditorTools.ShotFilter.Any("view-foot-piano"))
                {
                    var bench = World.SeatSpot.All.Where(sp => sp != null && RanchPlayer.IsPianoBench(sp)).OrderBy(sp => (sp.transform.position - yard).sqrMagnitude).FirstOrDefault();
                    if (bench == null) Debug.LogWarning("[View] on foot: no piano bench found for the piano still");
                    else
                    {
                        Vector3 f0 = bench.transform.forward; f0.y = 0f; f0.Normalize();
                        Vector3 stand = bench.transform.position - f0 * 0.9f; Ground(ref stand, 0f);
                        player.transform.SetPositionAndRotation(stand, Quaternion.LookRotation(f0, Vector3.up));
                        Physics.SyncTransforms();
                        if (player.SitForStill())
                        {
                            player.SeatNow(out Vector3 hips, out float floor, out float yaw);
                            player.StandForStill();
                            if (capsule != null) capsule.enabled = false;
                            Vector3 face = Quaternion.Euler(0f, yaw, 0f) * Vector3.forward;
                            RanchPlayer.KeyHands(new Vector3(hips.x, floor, hips.z), face, hips.y - floor, 0.4f, out Vector3 hl, out Vector3 hr);
                            Still("piano", new Vector3(hips.x, floor, hips.z), yaw, $"MH_{who}_Sit", 0.1f,
                                new WalkFigure.Doing { sitting = true, seat = hips, floor = floor, holdL = true, holdR = true, handL = hl, handR = hr }, true);
                        }
                        else Debug.LogWarning("[View] on foot: could not sit at the piano bench for its still");
                    }
                }
                // Sitting on a bench, on the sofa and at the table.
                foreach (var (still, kind) in new[] { ("sit", "bench"), ("sit-sofa", "H_sofa"), ("sit-chair", "H_painted_wooden_chair") })
                foreach (var seat in UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsSortMode.None).Where(t => t.name.IndexOf(kind, StringComparison.OrdinalIgnoreCase) >= 0 && RanchPlayer.SeatNamed(t.name)
                                      && t.GetComponentInChildren<Collider>() != null).OrderBy(t => (t.position - yard).sqrMagnitude).Take(12))
                {
                    bool sat = false;
                    foreach (var axis in new[] { seat.forward, -seat.forward, seat.right, -seat.right })
                    {
                        Vector3 a = new Vector3(axis.x, 0f, axis.z).normalized;
                        Vector3 stand = seat.position + a * 1.0f; Ground(ref stand, 0f);
                        player.transform.SetPositionAndRotation(stand, Quaternion.LookRotation(-a, Vector3.up));
                        Physics.SyncTransforms();
                        if (!player.SitForStill()) continue;
                        sat = true;
                        player.SeatNow(out Vector3 hips, out float floor, out float yaw);
                        player.StandForStill();
                        if (capsule != null) capsule.enabled = false;
                        Still(still, new Vector3(hips.x, floor, hips.z), yaw, $"MH_{who}_Sit", 0.1f, new WalkFigure.Doing { sitting = true, seat = hips, floor = floor }, true);
                        if (still != "sit-sofa") break;
                        // Sitting down on it and getting up again, a picture every tenth of a second.
                        try
                        {
                            if (sampling) { sampling = false; UnityEditor.AnimationMode.StopAnimationMode(); }
                            Vector3 look = hips + Vector3.up * 0.25f;
                            player.FootSit(new Vector3(stand.x, floor, stand.z), Quaternion.LookRotation(-a).eulerAngles.y, new Vector3(hips.x, floor, hips.z), yaw, hips, floor, 1f / 30f, 30, i =>
                            {
                                if (i % 3 != 0) return;
                                cam.fieldOfView = 50f;
                                cam.transform.position = look + Quaternion.Euler(12f, yaw + 125f, 0f) * Vector3.back * 2.6f;
                                cam.transform.rotation = Quaternion.LookRotation(look - cam.transform.position, Vector3.up);
                                Baked(Path.Combine(dir, $"view-foot-sitting-{i:00}.png"));
                            });
                        }
                        catch (Exception e) { Debug.LogWarning($"[View] on foot sitting down: {e}"); }
                        finally { cam.fieldOfView = fov0; }
                        break;
                    }
                    if (sat) break;
                }
            }
            finally { fig.gameObject.SetActive(false); }
        }

        /// <summary>The wheelbarrow, the mower and the hose's end where BarnChores and Mowing hold them, with the hands on them.</summary>
        static void HeldThings(RanchPlayer player, Vector3 feet, float yaw, Action<string, WalkFigure.Doing> still)
        {
            Quaternion face = Quaternion.Euler(0f, yaw, 0f);
            Vector3 fwd = face * Vector3.forward;
            var gear = UnityEngine.Object.FindFirstObjectByType<Backlog.BarnGearRefs>();
            if (gear != null && gear.barrow != null)
            {
                Vector3 was = gear.barrow.position; Quaternion wasRot = gear.barrow.rotation;
                try
                {
                    Vector3 at = feet + fwd * 1.05f, wheel = new Vector3(0f, 0f, 0.72f); Ground(ref at, 0f);
                    Quaternion lift = Quaternion.Euler(11f, 0f, 0f);
                    gear.barrow.SetPositionAndRotation(at + face * (wheel - lift * wheel), face * lift);
                    still("barrow", new WalkFigure.Doing { speed = 1.4f, holdL = true, holdR = true,
                        handL = gear.barrow.TransformPoint(new Vector3(-0.29f, 0.48f, -0.97f)), handR = gear.barrow.TransformPoint(new Vector3(0.29f, 0.48f, -0.97f)) });
                }
                finally { gear.barrow.SetPositionAndRotation(was, wasRot); }
            }
            var prefab = Resources.Load<GameObject>("Backlog/ReelMower");
            if (prefab != null)
            {
                var mower = UnityEngine.Object.Instantiate(prefab).transform;
                try
                {
                    foreach (var c in mower.GetComponentsInChildren<Collider>(true)) UnityEngine.Object.DestroyImmediate(c);
                    Vector3 at = feet + fwd * 1.4f; Ground(ref at, 0f);
                    mower.SetPositionAndRotation(at, face);
                    still("mower", new WalkFigure.Doing { speed = 1.4f, holdL = true, holdR = true,
                        handL = mower.TransformPoint(new Vector3(-0.21f, 1f, -1.02f)), handR = mower.TransformPoint(new Vector3(0.21f, 1f, -1.02f)) });
                }
                finally { UnityEngine.Object.DestroyImmediate(mower.gameObject); }
            }
            still("hose", new WalkFigure.Doing { speed = 1.4f, holdR = true, handR = feet + Vector3.up * 0.95f + fwd * 0.35f + face * Vector3.right * 0.22f });
        }

        /// <summary>Walking a line (in at a shop's door, out again), frame by frame: how the camera behind the person copes.</summary>
        static void FootWalk(string name, RanchPlayer player, Vector3 from, Vector3 to, float viewYaw)
        {
            const float dt = 1f / 30f, speed = 2.4f;
            var solver = new ViewSolver { shortest = 1.1f, swingAt = 0.95f };
            ViewSolver.StartTestClock();
            float yaw = Mathf.Atan2(to.x - from.x, to.z - from.z) * Mathf.Rad2Deg, nearest = 99f, worst = 0f;
            int n = Mathf.CeilToInt(Vector3.Distance(from, to) / speed / dt), hidden = 0, off = 0, close = 0, jolts = 0;
            Vector3 last = Vector3.zero, lastStep = Vector3.zero, vel = Vector3.zero, focus = Vector3.zero;
            var series = new System.Text.StringBuilder();     // meters out, degrees round, each frame
            for (int i = 0; i <= n; i++)
            {
                Vector3 p = Vector3.Lerp(from, to, i / (float)n); Ground(ref p, 0f);
                player.transform.SetPositionAndRotation(p, Quaternion.Euler(0f, yaw, 0f));
                Physics.SyncTransforms();
                Vector3 want = p + Vector3.up * 1.5f;
                focus = i == 0 ? want : Vector3.SmoothDamp(focus, want, ref vel, 0.08f, Mathf.Infinity, dt);
                float room = ViewComfort.SteadyRoom(p + Vector3.up * 1.62f, player.transform, false, dt);
                Vector3 cam = solver.Solve(focus, yaw + viewYaw, 8f, Mathf.Lerp(3.9f, 2.5f, room), player.transform, player.riderFigure, dt), d = cam - focus;
                if (solver.WallFree(focus, d.normalized, d.magnitude, player.transform, player.riderFigure, out _) < d.magnitude - 0.35f) hidden++;
                if (Vector3.Angle(d, Quaternion.Euler(8f, yaw + viewYaw, 0f) * Vector3.back) > 3f) off++;
                if (d.magnitude < 0.62f) close++;
                series.Append($"{d.magnitude:F1},{Mathf.DeltaAngle(yaw + 180f, Mathf.Atan2(d.x, d.z) * Mathf.Rad2Deg):F0};");
                nearest = Mathf.Min(nearest, d.magnitude);
                if (i > 0)
                {
                    Vector3 step = cam - last;
                    if (i > 1) { float j = (step - lastStep).magnitude; worst = Mathf.Max(worst, j); if (j > 0.25f) jolts++; }
                    lastStep = step;
                }
                last = cam;
                ViewSolver.TestClock += dt;
            }
            ViewSolver.TestClock = -1f;
            if (viewYaw != 0f) Debug.Log($"[View] walk series {name}: {series}");
            Debug.Log($"[View] walk {name}: {n + 1} frames, off your angle {off}, person hidden by a wall {hidden}, too close to draw {close}, nearest {nearest:F2} m, jolts {jolts} (worst {worst:F2} m), view changes {solver.Switches}, lens last held in by {solver.lensBy}");
        }

        static void HideHorse(RanchHorse horse, bool hide)
        {
            foreach (var r in horse.GetComponentsInChildren<Renderer>(true)) r.enabled = !hide;
        }

        /// <summary>First person on foot at eye looking along fwd: the plain view, then the view widened by how
        /// closed-in the spot is (what RanchPlayer does on foot).</summary>
        static void OnFoot(Camera cam, Vector3 eye, Vector3 fwd, string stem, string where, float fov0, Action<Camera, string> render)
        {
            cam.transform.SetPositionAndRotation(eye, Quaternion.LookRotation(fwd + Vector3.down * 0.12f));
            cam.nearClipPlane = 0.3f; cam.fieldOfView = fov0;
            render(cam, stem + "-before.png");
            float close = ViewComfort.Closeness(eye, null);
            cam.nearClipPlane = 0.1f;
            for (int i = 0; i < 120; i++) ViewComfort.Apply(cam, close * 16f, 1f / 30f);
            float wall = Physics.Raycast(eye, fwd, out RaycastHit h, 30f, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore) ? h.distance : 30f;
            Debug.Log($"[View] {Path.GetFileName(stem)} ({where}): closeness {close:F2}, field of view {fov0:F0} -> {cam.fieldOfView:F1}, {wall:F1} m clear ahead" +
                      (h.collider != null ? $" to {h.collider.name}" : ""));
            render(cam, stem + "-after.png");
            cam.fieldOfView = fov0;
            ViewComfort.Apply(cam, 0f, 10f);
            cam.fieldOfView = fov0;
        }

        /// <summary>Walking in at a door on foot: how much the view zooms by itself, before and after B1507.</summary>
        static void WalkZoom(string name, Vector3 from, Vector3 to)
        {
            float was = 0f, now = 0f, wasTurn = 0f, nowTurn = 0f, fastWas = 0f, fastNow = 0f;
            const float dt = 1f / 30f;
            ViewSolver.StartTestClock();
            int n = Mathf.CeilToInt(Vector3.Distance(from, to) / 1.6f / dt);
            for (int i = 0; i <= n; i++)
            {
                Vector3 p = Vector3.Lerp(from, to, i / (float)n); Ground(ref p, 1.62f);
                float a = Mathf.Lerp(was, ViewComfort.Closeness(p, null) * 16f, 1f - Mathf.Exp(-3f * dt));
                float b = Mathf.Lerp(now, ViewComfort.SteadyRoom(p, null, false, dt) * 16f, 1f - Mathf.Exp(-3f * dt));
                wasTurn += Mathf.Abs(a - was); nowTurn += Mathf.Abs(b - now);
                fastWas = Mathf.Max(fastWas, Mathf.Abs(a - was) / dt); fastNow = Mathf.Max(fastNow, Mathf.Abs(b - now) / dt);
                was = a; now = b;
                ViewSolver.TestClock += dt;
            }
            ViewSolver.TestClock = -1f;
            Debug.Log($"[View] walk in at {name}: zoom before {wasTurn:F0} deg all told, up to {fastWas:F0} deg a second; now {nowTurn:F0} deg, up to {fastNow:F0} deg a second");
        }

        /// <summary>The nearest wall to at (within 6 m): direction and distance.</summary>
        static float NearestWall(Vector3 at, out Vector3 wallDir)
        {
            wallDir = Vector3.forward;
            float nearest = float.MaxValue;
            for (int k = 0; k < 16; k++)
            {
                Vector3 d = Quaternion.Euler(0f, k * 22.5f, 0f) * Vector3.forward;
                if (Physics.Raycast(at, d, out RaycastHit h, 6f, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore) && h.distance < nearest)
                { nearest = h.distance; wallDir = d; }
            }
            return nearest;
        }

        /// <summary>Riding along the nearest wall to at, 2.2 m out from it, the view swung toward it.</summary>
        static void BesideWall(Camera cam, RanchHorse horse, RanchPlayer player, Vector3 at, string name, string dir, Action<Camera, string> render)
        {
            float nearest = NearestWall(at, out Vector3 wallDir);
            Vector3 along = Vector3.Cross(Vector3.up, wallDir);
            float yaw = Mathf.Atan2(along.x, along.z) * Mathf.Rad2Deg;
            float toWall = Mathf.Atan2(-wallDir.x, -wallDir.z) * Mathf.Rad2Deg;
            Vector3 spot = at - wallDir * (nearest > 6f ? 0f : 2.2f - nearest);
            Debug.Log($"[View] {name}: wall {(nearest > 6f ? "none within 6" : nearest.ToString("F1"))} m away");
            Riding(cam, horse, player, spot, yaw, Mathf.DeltaAngle(yaw, toWall) * 0.75f, 14f, Path.Combine(dir, name), render);
        }

        /// <summary>The truck parked 2.5 m out from the nearest wall, its chase camera swung toward the wall: the
        /// plain chase spot first, then what VehicleDrive's solver makes of it.</summary>
        static void TruckBesideWall(Camera cam, Transform truck, Vector3 at, string stem, Action<Camera, string> render)
        {
            float nearest = NearestWall(at, out Vector3 wallDir);
            Vector3 fwd = Vector3.Cross(Vector3.up, wallDir).normalized;
            Vector3 pos = at - wallDir * (nearest > 6f ? 0f : 2.5f - nearest);
            Ground(ref pos, 0f);
            truck.SetPositionAndRotation(pos, Quaternion.LookRotation(fwd, Vector3.up));
            Physics.SyncTransforms();
            Transform trailer = null;
            // Swung 70 degrees toward the wall, as two fingers would.
            Vector3 behind = Quaternion.AngleAxis(Mathf.Sign(Vector3.Dot(Vector3.Cross(-fwd, wallDir), Vector3.up)) * 70f, Vector3.up) * -fwd;
            Vector3 cp = pos + behind * 7.2f + Vector3.up * 2.6f;
            Vector3 look = pos + Vector3.up * 1.1f + fwd * 4f;
            cam.transform.SetPositionAndRotation(cp, Quaternion.LookRotation(look - cp));
            cam.nearClipPlane = 0.3f;
            render(cam, stem + "-before.png");
            var solver = new ViewSolver { shortest = 2.5f };
            Vector3 roof = pos + Vector3.up * 1.8f;
            Vector3 off = cp - roof;
            float far = off.magnitude;
            Vector3 od = off / Mathf.Max(0.01f, far);
            float oy = Mathf.Atan2(-od.x, -od.z) * Mathf.Rad2Deg, op = Mathf.Asin(Mathf.Clamp(od.y, -1f, 1f)) * Mathf.Rad2Deg;
            Vector3 p = cp;
            for (int i = 0; i < 60; i++) p = solver.Solve(roof, oy, op, far, truck, trailer, 1f / 30f);
            cam.transform.SetPositionAndRotation(p, Quaternion.LookRotation(look - p));
            cam.nearClipPlane = 0.1f;
            Debug.Log($"[View] {Path.GetFileName(stem)}: wall {nearest:F1} m from the marker, plain chase spot {(solver.Clear(roof, od, far, truck, trailer) < far - 0.1f ? "blocked" : "clear")}, solved {Vector3.Distance(p, roof):F2} m from the roof");
            LensReport(cam, Path.GetFileName(stem), truck, trailer);
            render(cam, stem + "-after.png");
        }

        /// <summary>Stands the horse at spot facing yaw, then renders the old and the new riding camera.</summary>
        static void Riding(Camera cam, RanchHorse horse, RanchPlayer player, Vector3 spot, float yaw, float rideYaw, float ridePitch,
                           string stem, Action<Camera, string> render)
        {
            Ground(ref spot, 0f);
            horse.transform.SetPositionAndRotation(spot, Quaternion.Euler(0f, yaw, 0f));
            Physics.SyncTransforms();
            Vector3 focus = horse.seat.position + Vector3.up * 0.45f;
            float want = 5.2f;
            float fov0 = cam.fieldOfView;

            // Before: the old camera.
            Vector3 back = Quaternion.Euler(ridePitch, yaw + rideYaw, 0f) * Vector3.back;
            float dist = want;
            if (Physics.SphereCast(focus, 0.25f, back, out RaycastHit hit, dist, ~0, QueryTriggerInteraction.Ignore) &&
                !hit.collider.transform.IsChildOf(horse.transform))
                dist = Mathf.Max(1.2f, hit.distance);
            cam.transform.position = focus + back * dist;
            cam.transform.rotation = Quaternion.LookRotation(focus - cam.transform.position, Vector3.up);
            cam.nearClipPlane = 0.3f;
            render(cam, stem + "-before.png");

            // After: the solver, settled over two seconds of frames.
            var solver = new ViewSolver();
            Vector3 pos = focus + back * want;
            for (int i = 0; i < 60; i++) pos = solver.Solve(focus, yaw + rideYaw, ridePitch, want, horse.transform, player != null ? player.transform : null, 1f / 30f);
            cam.transform.position = pos;
            cam.transform.rotation = Quaternion.LookRotation(focus - pos, Vector3.up);
            cam.nearClipPlane = 0.1f;
            cam.fieldOfView = fov0;
            for (int i = 0; i < 120; i++) ViewComfort.Apply(cam, solver.FovAdd, 1f / 30f);   // as RanchPlayer does while riding
            Debug.Log($"[View] {Path.GetFileName(stem)}: field of view {cam.fieldOfView:F1} at aspect {cam.aspect:F2}");
            Debug.Log($"[View] {Path.GetFileName(stem)}: {Canopy.Count} placed trees known, leaves at the camera {Canopy.Depth(pos):F2} m deep, leafy view {Canopy.Blocked(focus, (pos - focus).normalized, Vector3.Distance(pos, focus)):F2} of 1.65; old distance {dist:F2} m, new {Vector3.Distance(pos, focus):F2} m, widen {solver.FovAdd:F1} deg");
            LensReport(cam, Path.GetFileName(stem), horse.transform, player != null ? player.transform : null);
            Debug.Log($"[View] {Path.GetFileName(stem)} horse hidden: old camera {ViewSolver.BodyHidden(focus + back * dist, focus, horse.transform, player != null ? player.transform : null):F1}, " +
                      $"new {ViewSolver.BodyHidden(pos, focus, horse.transform, player != null ? player.transform : null):F1} (0 = in full view)");
            render(cam, stem + "-after.png");
            cam.fieldOfView = fov0;
            ViewComfort.Apply(cam, 0f, 10f);
            cam.fieldOfView = fov0;
        }

        static Vector3 stallEye, stallLook, barnWallSpot, townSpot;
        static float townYaw, townRide;

        /// <summary>The same views on a 4:3 iPad screen. The stills are 1280 x 720 pixels, so they come out
        /// stretched sideways: squeeze them to 960 x 720 to see them as the iPad does.</summary>
        static void IpadShots(Camera cam, RanchHorse horse, RanchPlayer player, string dir, float fov0, Action<Camera, string> render)
        {
            cam.aspect = 4f / 3f;
            try
            {
                if (barnWallSpot != Vector3.zero) Riding(cam, horse, player, barnWallSpot, 0f, 65f, 14f, Path.Combine(dir, "view-ipad-barn-wall"), render);
                if (townSpot != Vector3.zero) Riding(cam, horse, player, townSpot, townYaw, townRide, 14f, Path.Combine(dir, "view-ipad-town"), render);
                if (stallEye != Vector3.zero)
                {
                    HideHorse(horse, true);
                    OnFoot(cam, stallEye, (stallLook - stallEye).normalized, Path.Combine(dir, "view-ipad-stall"), "stall", fov0, render);
                    HideHorse(horse, false);
                }
            }
            finally { cam.aspect = 16f / 9f; }
        }

        static int CrownsNear(Vector3 at, float r)
        {
            int n = 0;
            for (float x = -r; x <= r; x += 2f)
                for (float z = -r; z <= r; z += 2f)
                    if (Canopy.Depth(at + new Vector3(x, 4f, z)) > 0f) n++;
            return n;
        }

        /// <summary>A gallop (12 m/s) through the densest stand of trees on the world's terrain tiles.</summary>
        static void ForestGallop(Camera cam, RanchHorse horse, RanchPlayer player, string dir, Action<Camera, string> render)
        {
            const float cell = 40f;
            var counts = new System.Collections.Generic.Dictionary<Vector2Int, int>();
            foreach (var t in Terrain.activeTerrains)
            {
                if (t == null || t.terrainData == null) continue;
                var tc = t.GetComponent<TerrainCollider>();
                if (tc == null || tc.terrainData == null) continue;             // streamed tiles have no ground here
                Vector3 size = t.terrainData.size, o = t.transform.position;
                foreach (var ti in t.terrainData.treeInstances)
                {
                    if (ti.position.y * size.y < 1.5f) continue;                  // at the waterline
                    var k = new Vector2Int(Mathf.FloorToInt((o.x + ti.position.x * size.x) / cell), Mathf.FloorToInt((o.z + ti.position.z * size.z) / cell));
                    counts.TryGetValue(k, out int c); counts[k] = c + 1;
                }
            }
            if (counts.Count == 0) { Debug.Log("[View] no terrain trees for the forest gallop"); return; }
            var best = counts.OrderByDescending(kv => kv.Value).First();
            Vector3 mid = new Vector3((best.Key.x + 0.5f) * cell, 0f, (best.Key.y + 0.5f) * cell);
            Ground(ref mid, 0f);
            Debug.Log($"[View] densest trees: {best.Value} in a {cell:F0} m square at {mid}");
            Vector3 a = mid + Vector3.left * 60f, b = mid + Vector3.right * 60f;
            Ground(ref a, 0f); Ground(ref b, 0f);
            Debug.Log($"[View] forest ground: {a.y:F1} m, {mid.y:F1} m, {b.y:F1} m; crowns within 30 m of the middle: {CrownsNear(mid, 30f)}");
            RideTest("forest gallop", horse, player, new[] { a, mid, b }, 0f, 12f);
            // At a trot as well, with stills along the way: what you see riding through the trees.
            var frames = new[] { 150, 300, 450, 600, 750 };
            var trot = new[] { a, mid, b };
            // The game's default look draws leaves with Resources/Style/Leaf.shader (StyleLook), which also does the
            // riding camera's cut-away; the editor stills don't run StyleLook, so put it on the wood's leaves here.
            var swapped = new System.Collections.Generic.List<(Material m, Shader was)>();
            var leafShader = Resources.Load<Shader>("Style/Leaf");
            var barkShader = Resources.Load<Shader>("Style/Toon");
            try
            {
                if (leafShader != null)
                    foreach (var t in Terrain.activeTerrains)
                    {
                        if (t == null || t.terrainData == null) continue;
                        foreach (var proto in t.terrainData.treePrototypes)
                        {
                            if (proto.prefab == null) continue;
                            foreach (var r in proto.prefab.GetComponentsInChildren<Renderer>(true))
                                foreach (var m in r.sharedMaterials)
                                {
                                    if (m != null && barkShader != null && m.name.StartsWith("bark") && m.shader != barkShader && !swapped.Exists(x => x.m == m))
                                    {
                                        swapped.Add((m, m.shader));
                                        m.shader = barkShader;
                                        m.SetFloat("_ViewCutOn", 1f);
                                        continue;
                                    }
                                    if (m == null || m.shader == leafShader || !m.HasProperty("_Cutoff")) continue;
                                    string n = m.name;
                                    if (!(n.Contains("leaf") || n.Contains("needle") || n.Contains("canopy_core") || n.Contains("pine_core") || n.Contains("bloom"))) continue;
                                    if (swapped.Exists(x => x.m == m)) continue;
                                    swapped.Add((m, m.shader));
                                    int q = m.renderQueue;
                                    m.shader = leafShader;
                                    m.renderQueue = q;
                                }
                        }
                    }
                Debug.Log($"[View] forest leaves on the game's leaf shader: {swapped.Count} materials");
                RideOnce("forest trot", horse, player, trot, 0f, 4f, false, cam, render, Path.Combine(dir, "view-forest-ride"), frames);
                RideOnce("forest trot", horse, player, trot, 0f, 4f, true, cam, render, Path.Combine(dir, "view-forest-ride"), frames);
            }
            finally
            {
                foreach (var (m, was) in swapped) { int q = m.renderQueue; m.shader = was; m.renderQueue = q; }
                ViewCut.Off();
            }
            Riding(cam, horse, player, mid, 90f, 0f, 14f, Path.Combine(dir, "view-forest"), render);
        }

        /// <summary>A performance ride on the Grand Theater's stage: from the start spot round the five brass marks
        /// and back, at a trot, with stills, the way a player rides a show there (the stage sits inside the hall,
        /// with the stage walls, the wings and the house close by).</summary>
        static void TheaterRide(Camera cam, RanchHorse horse, RanchPlayer player, string dir, Action<Camera, string> render)
        {
            var stage = UnityEngine.Object.FindFirstObjectByType<global::Theater.TheaterStage>();
            if (stage == null || stage.start == null || stage.marks == null || stage.marks.Length == 0) { Debug.Log("[View] no theater stage for the stage ride"); return; }
            var path = new System.Collections.Generic.List<Vector3> { stage.start.position };
            foreach (int i in new[] { 0, 1, 3, 4, 2, 0 })
                if (i < stage.marks.Length && stage.marks[i] != null) path.Add(stage.marks[i].position);
            path.Add(stage.start.position);
            for (int i = 0; i < path.Count; i++) { var q = path[i]; Ground(ref q, 0f); path[i] = q; }
            Debug.Log($"[View] theater stage ride: {path.Count} points from {path[0]}, stage box {stage.boxSize}");
            RideTest("theater stage", horse, player, path.ToArray(), 0f, 3f, cam, render, Path.Combine(dir, "view-theater"), 60, 240, 420);
        }

        /// <summary>A ride down a city street between tall buildings, the rider's lane 4.5 m right of the street's
        /// middle (CityLife), twice: with the camera straight behind and with the angle set 70 degrees round, the
        /// way a player turns it to look at the shop fronts (B1408: it must hold that angle beside the walls).</summary>
        static void CityStreet(Camera cam, RanchHorse horse, RanchPlayer player, string dir, Action<Camera, string> render)
        {
            Vector2 centre = new Vector2(3450f, 3350f);
            const float cell = 74f, half = 74f;
            Vector3[] best = null; int bestNear = -1;
            for (int axis = 0; axis < 2; axis++)
                for (int k = -3; k <= 2; k++)
                {
                    float line = (axis == 0 ? centre.x : centre.y) + 37f + k * cell + 4.5f;
                    float c = axis == 0 ? centre.y : centre.x;
                    Vector3 a = axis == 0 ? new Vector3(line, 0f, c - half) : new Vector3(c - half, 0f, line);
                    Vector3 b = axis == 0 ? new Vector3(line, 0f, c + half) : new Vector3(c + half, 0f, line);
                    Ground(ref a, 0f); Ground(ref b, 0f);
                    Vector3 up = Vector3.up * 1.5f;
                    if (Physics.SphereCast(a + up, 1.0f, (b - a).normalized, out _, (b - a).magnitude, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore)) continue;
                    int near = 0;
                    for (int i = 0; i <= 12; i++)
                        near += Physics.OverlapSphere(Vector3.Lerp(a, b, i / 12f) + Vector3.up * 4f, 14f, Physics.DefaultRaycastLayers, QueryTriggerInteraction.Ignore).Length;
                    if (near > bestNear) { bestNear = near; best = new[] { a, b }; }
                }
            if (best == null) { Debug.Log("[View] no clear city street for the street ride"); return; }
            Debug.Log($"[View] city street ride from {best[0]} to {best[1]}, {bestNear} solid things near the way");
            var frames = new[] { 150, 450, 900 };
            RideTest("city street", horse, player, best, 0f, 4f, cam, render, Path.Combine(dir, "view-city-street"), frames);
            RideTest("city street set 70", horse, player, best, 70f, 4f, cam, render, Path.Combine(dir, "view-city-street70"), frames);
        }

        /// <summary>The truck with the horse trailer driven along the town's shop fronts, the chase camera worked
        /// as VehicleDrive does (13 m back and 3.6 m up with a trailer), with a still half-way.</summary>
        static void TruckTrailerTown(Camera cam, Transform[] doors, string dir, Action<Camera, string> render)
        {
            var truckModel = Resources.Load<GameObject>("Trailer/TruckHD") ?? Resources.Load<GameObject>("Trailer/Truck");
            var trailerModel = Resources.Load<GameObject>("Trailer/HorseTrailer");
            if (truckModel == null || trailerModel == null || doors.Length < 3) { Debug.Log("[View] no truck, trailer or street for the truck drive"); return; }
            var truck = UnityEngine.Object.Instantiate(truckModel).transform;
            var trailer = UnityEngine.Object.Instantiate(trailerModel).transform;
            try
            {
                // Down the street in front of the shops: a chain of door markers, 5 m out from each.
                var left = doors.ToList();
                var path = new System.Collections.Generic.List<Vector3>();
                Transform here = left[0];
                while (left.Count > 0 && path.Count < 6)
                {
                    left.Remove(here);
                    path.Add(here.position + here.forward * 5f);
                    if (left.Count == 0) break;
                    var nextDoor = left.OrderBy(t => (t.position - here.position).sqrMagnitude).First();
                    if (Vector3.Distance(nextDoor.position, here.position) > 35f) break;    // the next town's shops
                    here = nextDoor;
                }
                var solver = new ViewSolver { shortest = 2.5f };
                float speed = 6f, dt = 1f / 30f, worst = 0f, nearest = float.MaxValue;
                int frames = 0, hidden = 0, edgy = 0;
                Vector3 last = Vector3.zero;
                Vector3 stillPos = Vector3.zero, stillLook = Vector3.zero;
                int half = -1;
                float total = 0f;
                for (int i = 0; i + 1 < path.Count; i++) total += Vector3.Distance(path[i], path[i + 1]);
                float run = 0f;
                for (int seg = 0; seg + 1 < path.Count; seg++)
                {
                    Vector3 from = path[seg], to = path[seg + 1];
                    Vector3 fwd = to - from; fwd.y = 0f;
                    if (fwd.sqrMagnitude < 0.01f) continue;
                    float len = fwd.magnitude; fwd /= len;
                    int n = Mathf.CeilToInt(len / speed / dt);
                    for (int i = 0; i <= n; i++)
                    {
                        Vector3 p = Vector3.Lerp(from, to, i / (float)n);
                        Ground(ref p, 0f);
                        truck.SetPositionAndRotation(p, Quaternion.LookRotation(fwd));
                        Vector3 tp = p - fwd * 6.5f; Ground(ref tp, 0f);
                        trailer.SetPositionAndRotation(tp, Quaternion.LookRotation(fwd));
                        Physics.SyncTransforms();
                        Vector3 roof = p + Vector3.up * 1.8f;
                        Vector3 cp = p - fwd * 13f + Vector3.up * 3.6f;
                        Vector3 off = cp - roof; float far = off.magnitude; Vector3 od = off / far;
                        float oy = Mathf.Atan2(-od.x, -od.z) * Mathf.Rad2Deg, op = Mathf.Asin(od.y) * Mathf.Rad2Deg;
                        Vector3 c = solver.Solve(roof, oy, op, far, truck, trailer, dt);
                        Vector3 d = c - roof;
                        if (solver.WallFree(roof, d.normalized, d.magnitude, truck, trailer, out _) < d.magnitude - 0.35f) hidden++;
                        if (ViewSolver.NearSolid(c, -d.normalized, truck, trailer) > 0f) edgy++;
                        if (frames > 0) worst = Mathf.Max(worst, Vector3.Distance(c, last) - speed * dt);
                        nearest = Mathf.Min(nearest, d.magnitude);
                        last = c; frames++;
                        run += speed * dt;
                        if (half < 0 && run >= total / 2f) { half = frames; stillPos = c; stillLook = p + Vector3.up * 1.1f + fwd * 4f; }
                    }
                }
                Debug.Log($"[View] truck and trailer down the street: {frames} frames, {total:F0} m, truck hidden {hidden}, solid edge by the lens {edgy}, " +
                          $"biggest jump {worst:F2} m, nearest {nearest:F2} m");
                if (half >= 0)
                {
                    cam.transform.SetPositionAndRotation(stillPos, Quaternion.LookRotation(stillLook - stillPos));
                    cam.nearClipPlane = 0.1f;
                    render(cam, Path.Combine(dir, "view-truck-trailer-street.png"));
                }
            }
            finally { UnityEngine.Object.DestroyImmediate(truck.gameObject); UnityEngine.Object.DestroyImmediate(trailer.gameObject); }
        }
    }
}
