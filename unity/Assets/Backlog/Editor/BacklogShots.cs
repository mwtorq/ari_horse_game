using System;
using System.IO;
using Ranch;
using UnityEngine;

namespace Backlog.EditorTools
{
    /// <summary>
    /// CI stills for the backlog thread's additions, written next to the ranch screenshot:
    /// ranch-wash-rack-*-before.png / -after.png (the wash rack hidden, then shown, from the same camera) and
    /// ranch-mower.png, ranch-garden-*-before.png / -after.png (the kitchen garden, B247, with grown crops), and
    /// mer-horse-side.png / -front.png / -back.png (a mer-horse in the sea city, B109).
    /// </summary>
    public static class BacklogShots
    {
        public static void Shots(string dir, Action<Camera, string> render)
        {
            var cam = Camera.main;
            if (cam == null) return;
            var keepPos = cam.transform.position;
            var keepRot = cam.transform.rotation;
            try
            {
                foreach (var st in UnityEngine.Object.FindObjectsByType<RanchStation>(FindObjectsSortMode.None))
                {
                    if (st.kind != RanchStation.Kind.Wash) continue;
                    var t = st.transform;
                    // In the rack's frame the barn wall is at +x (1.9 m) and the tie posts at -z.
                    var views = new[]
                    {
                        ("wide", t.TransformPoint(new Vector3(-7.5f, 2.0f, 5.5f)), t.TransformPoint(new Vector3(0.4f, 0.4f, 0f))),
                        ("close", t.TransformPoint(new Vector3(-3.6f, 1.6f, 2.6f)), t.TransformPoint(new Vector3(0.6f, 0.3f, -0.3f))),
                    };
                    foreach (var v in views)
                    {
                        cam.transform.position = v.Item2;
                        cam.transform.LookAt(v.Item3);
                        st.gameObject.SetActive(false);
                        render(cam, Path.Combine(dir, $"ranch-wash-rack-{v.Item1}-before.png"));
                        st.gameObject.SetActive(true);
                        render(cam, Path.Combine(dir, $"ranch-wash-rack-{v.Item1}-after.png"));
                    }
                    break;
                }
            }
            finally { cam.transform.SetPositionAndRotation(keepPos, keepRot); }
            MowerShot(dir, render);
            GardenShots(dir, render);
            MerHorseShots(dir, render);
            try { FoalShots.Shots(dir, render); }                       // B310
            catch (Exception e) { Debug.LogWarning("[Backlog] foal shots failed: " + e); }
            try { PassageShots.Shots(dir, render); }                    // B315
            catch (Exception e) { Debug.LogWarning("[Backlog] passage shots failed: " + e); }
            try { Trailer.EditorTools.TrailerShots.Shots(dir, render); } // B313
            catch (Exception e) { Debug.LogWarning("[Backlog] trailer shots failed: " + e); }
            try { BarnGearShots.Shots(dir, render); }                   // B260-B266
            catch (Exception e) { Debug.LogWarning("[Backlog] barn gear shots failed: " + e); }
        }

        /// <summary>ranch-mower.png: the push reel mower (B245) standing on the grass ahead of where the player starts.
        /// Only the model; the terrain is not cut here, because the build ships this terrain.</summary>
        static void MowerShot(string dir, Action<Camera, string> render)
        {
            var cam = Camera.main;
            var prefab = Resources.Load<GameObject>("Backlog/ReelMower");
            var house = UnityEngine.Object.FindFirstObjectByType<RanchPlayer>();      // the player's start, in the yard
            var tgo = GameObject.Find("Terrain");                      // the ranch tile (RanchSceneBuilder)
            var terrain = tgo != null ? tgo.GetComponent<Terrain>() : Terrain.activeTerrain;
            if (cam == null || prefab == null || house == null || terrain == null) return;
            var keepPos = cam.transform.position;
            var keepRot = cam.transform.rotation;
            GameObject m = null;
            try
            {
                Vector3 at = house.transform.position + house.transform.forward * 3.5f;
                at.y = terrain.SampleHeight(at) + terrain.transform.position.y;
                if (Physics.Raycast(at + Vector3.up * 3f, Vector3.down, out var hit, 8f)) at.y = hit.point.y;
                m = UnityEngine.Object.Instantiate(prefab, at, Quaternion.LookRotation(house.transform.right, Vector3.up));
                Vector3 eye = at - house.transform.right * 1.6f + house.transform.forward * 1.3f + Vector3.up * 1.15f;
                cam.transform.position = eye;
                cam.transform.LookAt(at + Vector3.up * 0.35f);
                render(cam, Path.Combine(dir, "ranch-mower.png"));
            }
            finally
            {
                if (m != null) UnityEngine.Object.DestroyImmediate(m);
                cam.transform.SetPositionAndRotation(keepPos, keepRot);
            }
        }

        /// <summary>ranch-garden-wide/close before and after: the garden hidden, then shown with carrots grown on the
        /// three beds by the fence and lettuce on the three by the house. Crops are hidden again afterwards.</summary>
        static void GardenShots(string dir, Action<Camera, string> render)
        {
            var cam = Camera.main;
            Transform root = null;
            foreach (var t in UnityEngine.Object.FindObjectsByType<Transform>(FindObjectsSortMode.None))
                if (t.name == "GardenBed0") { root = t.parent; break; }
            if (cam == null || root == null) return;
            var keepPos = cam.transform.position;
            var keepRot = cam.transform.rotation;
            try
            {
                // B1508: a different crop in every bed, most ready to pick, one half grown.
                var plants = root.GetComponentInParent<GardenPlants>();
                if (plants == null) Debug.LogWarning("[Garden] no GardenPlants on the garden: empty beds in the stills");
                else Grow(plants, root, new[] { "tomato", "sunflower", "lettuce", "strawberry", "pumpkin", "marigold" });
                // The fence is on the holder's +z side, the house on its -z side.
                var views = new[]
                {
                    ("wide", root.TransformPoint(new Vector3(4.6f, 2.3f, 5.2f)), root.TransformPoint(new Vector3(0f, 0.3f, 0f))),
                    ("close", root.TransformPoint(new Vector3(2.0f, 1.45f, 2.4f)), root.TransformPoint(new Vector3(-0.2f, 0.35f, 0f))),
                };
                foreach (var v in views)
                {
                    cam.transform.position = v.Item2;
                    cam.transform.LookAt(v.Item3);
                    root.gameObject.SetActive(false);
                    render(cam, Path.Combine(dir, $"ranch-garden-{v.Item1}-before.png"));
                    root.gameObject.SetActive(true);
                    render(cam, Path.Combine(dir, $"ranch-garden-{v.Item1}-after.png"));
                }
                if (plants != null)
                {
                    // and three more gardens' worth, to look every kind of plant over
                    var sets = new[]
                    {
                        new[] { "corn", "pepper", "eggplant", "zucchini", "cabbage", "carrot" },
                        new[] { "rose", "tulip", "lavender", "dahlia", "daisy", "poppy" },
                        new[] { "watermelon", "raspberry", "basil", "oats", "beans", "cauliflower" },
                    };
                    for (int k = 0; k < sets.Length; k++)
                    {
                        Grow(plants, root, sets[k]);
                        render(cam, Path.Combine(dir, $"ranch-garden-more{k + 1}.png"));
                    }
                }
            }
            finally
            {
                root.gameObject.SetActive(true);
                for (int i = 0; i < 6; i++)
                {
                    var bed = root.Find("GardenBed" + i);
                    if (bed == null) continue;
                    var plants = root.GetComponentInParent<GardenPlants>();
                    if (plants != null) plants.Set(bed, null, 0f, false);
                }
                cam.transform.SetPositionAndRotation(keepPos, keepRot);
            }
        }

        static void Grow(GardenPlants plants, Transform root, string[] ids)
        {
            for (int i = 0; i < 6; i++)
            {
                var bed = root.Find("GardenBed" + i);
                if (bed != null) plants.Set(bed, ids[i], 1f, false);
            }
        }

        /// <summary>mer-horse-side.png and -front.png: a dressed mer-horse copy on a sea-city street, in the
        /// underwater light the game uses there. The copy is removed afterwards.</summary>
        static void MerHorseShots(string dir, Action<Camera, string> render)
        {
            var cam = Camera.main;
            var sea = UnityEngine.Object.FindFirstObjectByType<World.WorldSea>();
            if (cam == null || sea == null || sea.cityRadius <= 0f) { Debug.Log("[Backlog] no sea city in this scene: mer-horse stills skipped"); return; }
            Vector3 at = Vector3.zero;
            bool found = false;
            for (int k = 0; k < 24 && !found; k++)
            {
                float a = k * 37f * Mathf.Deg2Rad, r = sea.cityRadius * (0.2f + 0.04f * k);
                found = Backlog.MerHorses.Street(sea.cityCenter + new Vector3(Mathf.Sin(a), 0f, Mathf.Cos(a)) * r, out at);
                // Open water all round (Dec 23): a doorway passes the room test, but walls then fill the side, front
                // and back views. Each camera spot must see the horse's withers without a wall between.
                if (found)
                {
                    Vector3 withers = at + Vector3.up * 1.3f;
                    foreach (var off in new[] { Vector3.right * 4.4f, Vector3.left * 4.4f, Vector3.forward * 3.6f, Vector3.back * 4.2f })
                    {
                        Vector3 eye = at + off + Vector3.up * 1.6f;
                        if (Physics.Linecast(eye, withers, out var block, ~0, QueryTriggerInteraction.Ignore) && (block.point - withers).sqrMagnitude > 1.2f) { found = false; break; }
                    }
                }
            }
            if (!found) { Debug.Log("[Backlog] no open street in the sea city: mer-horse stills skipped"); return; }
            var keepPos = cam.transform.position;
            var keepRot = cam.transform.rotation;
            GameObject m = null;
            try
            {
                m = Backlog.MerHorses.MakeForShot(at, 0f);
                if (m == null) return;
                var t = m.transform;
                var views = new[]
                {
                    ("side", at + t.right * 4.4f + t.forward * 0.6f + Vector3.up * 1.5f, at + Vector3.up * 1.1f),
                    ("front", at + t.forward * 3.6f - t.right * 1.6f + Vector3.up * 1.7f, at + t.forward * 0.6f + Vector3.up * 1.4f),
                    ("back", at - t.forward * 4.2f + t.right * 1.4f + Vector3.up * 1.9f, at - t.forward * 0.9f + Vector3.up * 1.0f),
                };
                foreach (var v in views)
                {
                    cam.transform.position = v.Item2;
                    cam.transform.LookAt(v.Item3);
                    sea.Apply(cam, true);
                    render(cam, Path.Combine(dir, $"mer-horse-{v.Item1}.png"));
                    sea.Apply(cam, false);
                }
                // The swim pose (Dec 23): legs tucked, from the side.
                var swim = m.GetComponent<Backlog.MerSwimPose>();
                if (swim != null)
                {
                    // At rest it hangs in the water, off the sea floor, legs half folded (B1819). The game lifts the
                    // model each frame (RanchHorse.seaLift); no frame runs here, so the still lifts it by the same amount.
                    var rh = m.GetComponent<Ranch.RanchHorse>();
                    if (rh != null && rh.model != null && rh.model != rh.transform)
                    {
                        swim.force = Backlog.MerSwimPose.RestTuck;
                        swim.Pose(0f);
                        rh.model.localPosition += Vector3.up * Backlog.MerHorses.SwimLift;
                        cam.transform.position = views[0].Item2 - Vector3.up * 0.5f;
                        cam.transform.LookAt(views[0].Item3 - Vector3.up * 0.3f);
                        sea.Apply(cam, true);
                        render(cam, Path.Combine(dir, "mer-horse-afloat.png"));
                        sea.Apply(cam, false);
                        rh.model.localPosition -= Vector3.up * Backlog.MerHorses.SwimLift;
                    }
                    swim.force = 1f;
                    swim.Pose(0f);
                    cam.transform.position = views[0].Item2;
                    cam.transform.LookAt(views[0].Item3);
                    sea.Apply(cam, true);
                    render(cam, Path.Combine(dir, "mer-horse-swim.png"));
                    sea.Apply(cam, false);
                    // The top and bottom of a full-speed tail beat, as MerFlukeSway swings it (B1316).
                    foreach (var fluke in m.GetComponentsInChildren<Transform>(true))
                    {
                        if (fluke.name != "MerFluke") continue;
                        Quaternion rest = fluke.localRotation;
                        foreach (var (label, beat) in new[] { ("up", -20f), ("down", 20f) })
                        {
                            fluke.localRotation = rest * Quaternion.Euler(beat, 6f, 0f);
                            sea.Apply(cam, true);
                            render(cam, Path.Combine(dir, $"mer-horse-swim-tail-{label}.png"));
                            sea.Apply(cam, false);
                        }
                        fluke.localRotation = rest;
                        break;
                    }
                }
                // The three for sale in their stalls at the Kelp Stables (B1537).
                if (Backlog.MerHorses.StableSpots(out var stalls, out float yaw))
                {
                    var shown = new System.Collections.Generic.List<GameObject>();
                    for (int i = 0; i < stalls.Length; i++)
                    {
                        var g = Backlog.MerHorses.MakeForShot(stalls[i], yaw, i);
                        if (g != null) shown.Add(g);
                    }
                    Vector3 front = Quaternion.Euler(0f, yaw, 0f) * Vector3.forward, mid = stalls[1];
                    cam.transform.position = mid + front * 9.5f + Vector3.Cross(Vector3.up, front) * 0.8f + Vector3.up * 2.0f;
                    cam.transform.LookAt(mid + Vector3.up * 1.4f);
                    sea.Apply(cam, true);
                    render(cam, Path.Combine(dir, "mer-horse-stables.png"));
                    sea.Apply(cam, false);
                    foreach (var g in shown) UnityEngine.Object.DestroyImmediate(g);
                }
            }
            finally
            {
                if (m != null) UnityEngine.Object.DestroyImmediate(m);
                cam.transform.SetPositionAndRotation(keepPos, keepRot);
            }
        }
    }
}
