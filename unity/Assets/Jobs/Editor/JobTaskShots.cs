using System;
using System.Collections.Generic;
using System.IO;
using Ranch;
using UnityEngine;

namespace Jobs.EditorTools
{
    /// <summary>The build's stills of the player at the job tasks (B1810): the same poses JobTask puts the figure in during play,
    /// frozen mid-task, so they can be judged without a device. They show the poses and the tools in the hands, not where
    /// each task stands in the city.</summary>
    public static class JobTaskShots
    {
        static MeshRenderer[] props;

        /// <summary>True when a person standing at p touches nothing: no collider, and no model that rises from the ground
        /// there (some props have no collider). Paving and whole buildings are too wide to count.</summary>
        static bool StandClear(Vector3 p, Transform fig, Transform player)
        {
            Physics.SyncTransforms();
            foreach (var c in Physics.OverlapCapsule(p + Vector3.up * 0.42f, p + Vector3.up * 1.5f, 0.3f, ~0, QueryTriggerInteraction.Ignore))
                if (c != null && !c.transform.IsChildOf(fig) && (player == null || !c.transform.IsChildOf(player))) return false;
            var yb = new Bounds(p + Vector3.up * 0.95f, new Vector3(0.66f, 1.3f, 0.66f));
            props ??= UnityEngine.Object.FindObjectsByType<MeshRenderer>(FindObjectsSortMode.None);
            foreach (var r in props)
            {
                if (r == null || !r.enabled || !r.gameObject.activeInHierarchy || r.transform.IsChildOf(fig)) continue;
                var b = r.bounds;
                // Tall things (a street tree's whole crown is one box that reaches the ground, build 3743) are left to their colliders.
                if (b.size.x > 8f || b.size.z > 8f || b.size.y > 3f || b.max.y < p.y + 0.25f) continue;
                if (b.Intersects(yb)) return false;
            }
            return true;
        }

        public static void Take(string dir, Action<Camera, string> render)
        {
            var cam = Camera.main;
            props = null;
            var player = UnityEngine.Object.FindFirstObjectByType<RanchPlayer>(FindObjectsInactive.Include);
            var fig = player != null ? player.riderFigure : null;
            var j = CityJobs.Find("farrier");
            if (cam == null || fig == null || j == null) { Debug.LogWarning($"[Jobs] task stills skipped: camera {cam != null}, figure {fig != null}, job {j != null}"); return; }

            // (still, move or null to carry, seconds into the move, height of the work, tool or null for the move's own, load)
            var shots = new (string name, string move, float t, float h, string tool, string load)[]
            {
                ("fork-scoop", "fork", 0.4f, 0.6f, null, null),
                ("fork-toss", "fork", 1.3f, 0.6f, null, null),
                ("brush", "brush", 0.3f, 1.25f, null, null),
                ("hoof-rasp", "low", 0.4f, 0.45f, "rasp", null),
                ("hoof-nail", "nail", 0.4f, 0.45f, null, null),
                ("anvil-hammer", "hammer", 0.4f, 0.92f, null, null),      // the modeled anvil's face is 0.85 m up
                ("bandage", "low", 0.4f, 0.45f, "bandage", null),
                ("carry-crate", null, 0f, 0f, null, "crate"),
                ("carry-hay", null, 0f, 0f, null, "hay"),
                ("carry-bucket", null, 0f, 0f, null, "bucket"),
                ("pour-bucket", "pour", 1.2f, 0.75f, null, "bucket"),
                ("counter", "counter", 0.5f, 1f, null, null),
            };

            var keepPos = cam.transform.position; var keepRot = cam.transform.rotation; float keepFov = cam.fieldOfView;
            var saved = new List<(Transform t, Vector3 p, Quaternion r)>();
            foreach (var t in fig.GetComponentsInChildren<Transform>(true)) saved.Add((t, t.localPosition, t.localRotation));
            var parent = fig.parent;
            int place = fig.GetSiblingIndex();
            bool on = fig.gameObject.activeSelf;
            var skins = fig.GetComponentsInChildren<SkinnedMeshRenderer>(true);
            var anim = fig.GetComponentInChildren<Animator>(true);
            var made = new List<GameObject>();
            try
            {
                // On the open sidewalk at Finn's Farrier, where the tools still is taken, facing the street. The camera stays
                // on the sidewalk too: the first try stood it in the street, inside a parked car.
                Vector3 at = j.at.At(1.5f, 4.2f);
                at.y = JobHorses.Ground(at);
                Vector3 side = Vector3.Cross(Vector3.up, j.at.Out);         // along the sidewalk
                fig.SetParent(null, true);
                fig.gameObject.SetActive(true);
                foreach (var s in skins) s.forceMatrixRecalculationPerRender = true;

                var lampGo = new GameObject("JobTaskStillLamp");
                var lamp = lampGo.AddComponent<Light>();
                lamp.type = LightType.Point;
                lamp.color = new Color(1f, 0.96f, 0.88f);
                lamp.intensity = 4.5f;
                lamp.range = 10f;
                lamp.shadows = LightShadows.None;
                lampGo.transform.position = at + j.at.Out * 1.2f + side * 1.6f + Vector3.up * 3f;

                // What each pose is about stands with you in its still (B1984: a pose beside nothing read as mime): the
                // Clydesdale for the horse work, the anvil, hay or the trough for the rest. A load you carry is its own kit.
                Vector3 atHorse = j.at.At(1.3f, 4.2f);
                atHorse.y = JobHorses.Ground(atHorse);
                GameObject shod = null;
                try
                {
                    shod = JobHorses.Make(7);
                    if (shod != null)
                    {
                        made.Add(shod);
                        var ha = shod.GetComponentInChildren<Animator>();
                        if (ha != null) { ha.Rebind(); ha.Update(0f); ha.Update(0.3f); }
                        foreach (var smr in shod.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.forceMatrixRecalculationPerRender = true;
                        shod.SetActive(false);
                    }
                }
                catch (Exception e) { Debug.LogWarning("[Jobs] task stills: no horse: " + e.Message); }
                float outYaw = Quaternion.LookRotation(j.at.Out, Vector3.up).eulerAngles.y;

                int taken = 0;
                foreach (var sh in shots)
                {
                    var kit = new List<GameObject>();
                    try
                    {
                        bool atLeg = sh.name == "hoof-rasp" || sh.name == "hoof-nail" || sh.name == "bandage";
                        bool withHorse = shod != null && (atLeg || sh.name == "brush");
                        Vector3 at0 = at;
                        if (withHorse)
                        {
                            // Tail to the camera, you at its near hind leg (or its quarters, to brush): the horse is past you, not in the way.
                            at = atHorse;
                            // In from the curb when there is room, so the horse's off side is not at the street's edge (build 3738).
                            foreach (float back in new[] { 0.3f, 0.2f })
                            {
                                Vector3 p = atHorse - j.at.Out * back;
                                p.y = JobHorses.Ground(p);
                                if (!StandClear(p, fig, player != null ? player.transform : null)) continue;
                                at = p;
                                break;
                            }
                            Vector3 hp = at + j.at.Out * (atLeg ? 0.72f : 0.9f) - side * (atLeg ? 0.65f : 0.35f);
                            hp.y = JobHorses.Ground(hp);
                            shod.transform.SetPositionAndRotation(hp, Quaternion.LookRotation(-side, Vector3.up));
                        }
                        if (!withHorse)
                        {
                            // A step back from the curb, so what you work at stands on the sidewalk: in build 3738 the forked
                            // hay lay in the street and the trough hung over the curb. The first spot that touches nothing.
                            foreach (var (back, along) in new[] { (0.35f, 0f), (0.35f, -0.3f), (0.35f, 0.3f), (0.25f, 0f), (0.25f, -0.3f), (0.25f, 0.3f), (0.15f, 0f) })
                            {
                                Vector3 p = at0 - j.at.Out * back + side * along;
                                p.y = JobHorses.Ground(p);
                                if (!StandClear(p, fig, player != null ? player.transform : null)) continue;
                                at = p;
                                break;
                            }
                        }
                        if (shod != null) shod.SetActive(withHorse);
                        try
                        {
                            Vector3 ahead = at + j.at.Out * 0.8f;
                            ahead.y = JobHorses.Ground(ahead);
                            if (sh.name == "anvil-hammer") kit.Add(JobsActors.Anvil(null, at + j.at.Out * 0.58f, outYaw + 50f));      // turned so the camera sees its horn and face, not its end (build 3737)      // the near hand rests on its face (build 3729: it hung in the air short of it)
                            else if (sh.name == "pour-bucket") {
                                // Long across your front, its near wall under your hands and its end clear of your legs from the
                                // camera's side (build 3713: turned the other way it ran back under you and the pail went through its rim).
                                // The trough is 2.0 x 0.62 m with its rim 0.62 m up; the tipped pail spans 0.45-0.8 m ahead at 0.63-0.86 m.
                                Vector3 tr = at + j.at.Out * 0.66f - side * 0.55f;      // 0.74: the stream fell on the near wall (build 3743) //      // 0.84 left the tipped pail just short of the water (build 3729)
                                tr.y = JobHorses.Ground(tr);
                                kit.Add(JobsBuild.Town("WaterTrough", tr, outYaw, null));
                            }
                            else if (sh.name == "counter" && JobsModels.Has("HayBale") && JobsModels.Has("Crate"))
                            {
                                // Something under the hands (build 3729: they hovered over bare pavement): a crate of goods on two
                                // stacked bales, its rim just under the hands' 1.0 m.
                                var bench = new GameObject("JobTaskStillBench");
                                bench.transform.SetPositionAndRotation(at + j.at.Out * 0.62f, Quaternion.Euler(0f, outYaw + 90f, 0f));
                                bench.transform.position = new Vector3(bench.transform.position.x, JobHorses.Ground(bench.transform.position), bench.transform.position.z);
                                kit.Add(bench);
                                JobsModels.Place("HayBale", bench.transform, new Vector3(0f, 0.18f, 0f), Quaternion.identity);
                                JobsModels.Place("HayBale", bench.transform, new Vector3(0.02f, 0.54f, 0f), Quaternion.Euler(0f, 4f, 0f));
                                JobsModels.Place("Crate", bench.transform, new Vector3(0f, 0.72f + 0.13f, 0f), Quaternion.Euler(0f, 90f, 0f));
                            }
                            else if (sh.name.StartsWith("fork") && JobsModels.Has("HayBale"))
                            {
                                var heap = new GameObject("JobTaskStillHay");
                                heap.transform.SetPositionAndRotation(ahead, Quaternion.Euler(0f, outYaw, 0f));
                                kit.Add(heap);
                                JobsModels.Place("HayBale", heap.transform, new Vector3(-0.85f, 0.18f, 0.12f), Quaternion.Euler(0f, 20f, 0f));      // on the far side from the camera: it was cut off by the frame
                                for (int f = 0; f < 3; f++)
                                    JobsModels.Place("HayFlake", heap.transform, new Vector3(-0.15f + f * 0.14f, 0.08f + f * 0.04f, 0.2f + 0.05f * f)      // under the tines, which reach about 1.15 m ahead at the scoop
                                        , Quaternion.Euler(f * 4f, f * 35f, 0f));
                            }
                        }
                        catch (Exception e) { Debug.LogWarning($"[Jobs] task still {sh.name}: no kit: {e.Message}"); }

                        // Stand afresh each time: the last pose must not carry into this one.
                        fig.SetPositionAndRotation(at, Quaternion.LookRotation(j.at.Out, Vector3.up));
                        if (anim != null)
                        {
                            anim.Rebind();
                            foreach (var p in anim.parameters)
                            {
                                if (p.name == "Riding") anim.SetBool("Riding", false);
                                if (p.name == "Speed") anim.SetFloat("Speed", 0f);
                            }
                            anim.Update(0f); anim.Update(0.3f);
                        }
                        fig.SetPositionAndRotation(at, Quaternion.LookRotation(j.at.Out, Vector3.up));
                        var bits = JobTask.StillPose(fig, sh.move, sh.t, sh.h, sh.tool, sh.load);
                        made.AddRange(bits);
                        bool lowKit = sh.name.StartsWith("fork") || sh.name == "pour-bucket";
                        Vector3 mid = at + Vector3.up * (lowKit ? 0.82f : 0.95f) + j.at.Out * (lowKit ? 0.45f : 0.25f);      // the hay and trough sit low and ahead
                        cam.fieldOfView = withHorse ? 60f : 46f;
                        cam.transform.position = withHorse ? at + side * 2.3f - j.at.Out * 0.15f + Vector3.up * 1.4f      // 2.8 m put something dark on the sidewalk in the foreground (build 3729)
                                                           : at + side * 2.3f + j.at.Out * 0.85f + Vector3.up * 1.35f;
                        cam.transform.LookAt(mid);
                        render(cam, Path.Combine(dir, $"jobs-task-{sh.name}.png"));
                        taken++;
                        // Close on the hands for the small tools, which the wide still cannot show.
                        if (sh.name == "hoof-rasp" || sh.name == "bandage" || sh.name == "brush" || sh.name == "hoof-nail" || sh.name == "fork-scoop")
                        {
                            var an = anim;
                            Transform hr = an != null ? an.GetBoneTransform(HumanBodyBones.RightHand) : null;
                            if (hr != null)
                            {
                                Vector3 hands = hr.position;
                                cam.fieldOfView = 34f;
                                cam.transform.position = hands + side * (withHorse ? 0.85f : 0.75f) + j.at.Out * (withHorse ? -0.25f : 0.55f) + Vector3.up * 0.3f;
                                cam.transform.LookAt(hands);
                                render(cam, Path.Combine(dir, $"jobs-task-{sh.name}-hands.png"));
                            }
                        }
                        foreach (var b in bits) if (b != null) UnityEngine.Object.DestroyImmediate(b);
                        at = at0;
                    }
                    catch (Exception e) { Debug.LogWarning($"[Jobs] task still {sh.name} skipped: {e.Message}"); }
                    finally { foreach (var k in kit) if (k != null) UnityEngine.Object.DestroyImmediate(k); }
                }
                if (shod != null) shod.SetActive(false);
                Debug.Log($"[Jobs] task stills: {taken} of {shots.Length}, figure at {at}");
                // Does anything solid stand where the led horse's body (facing -side) or your body would be? The ground and the
                // curb are below both shapes; the figure itself and anything already made for the stills are left out.
                MeshRenderer[] stuff = null;
                bool Blocked(Vector3 horseAt, Vector3 youAt, Vector3 along, Vector3 outward)
                {
                    bool Solid(Collider c) => c != null && !c.isTrigger && !c.transform.IsChildOf(fig) && (player == null || !c.transform.IsChildOf(player.transform));
                    foreach (var c in Physics.OverlapBox(horseAt + Vector3.up * 1.1f, new Vector3(0.42f, 0.72f, 1.25f), Quaternion.LookRotation(-along, Vector3.up), ~0, QueryTriggerInteraction.Ignore))
                        if (Solid(c)) return true;
                    foreach (var c in Physics.OverlapCapsule(youAt + Vector3.up * 0.42f, youAt + Vector3.up * 1.5f, 0.27f, ~0, QueryTriggerInteraction.Ignore))
                        if (Solid(c)) return true;
                    // Things with no collider count too (build 3737: the horse stood over a crate that has none): any model
                    // that rises from the sidewalk inside either body's box. Paving and whole buildings are too wide to be props.
                    var hb = new Bounds(horseAt + Vector3.up * 0.95f, Vector3.zero);
                    hb.Encapsulate(horseAt + along * 1.3f + outward * 0.45f + Vector3.up * 0.3f);
                    hb.Encapsulate(horseAt - along * 1.3f - outward * 0.45f + Vector3.up * 1.7f);
                    var yb = new Bounds(youAt + Vector3.up * 0.95f, new Vector3(0.6f, 1.3f, 0.6f));
                    stuff ??= UnityEngine.Object.FindObjectsByType<MeshRenderer>(FindObjectsSortMode.None);
                    foreach (var r in stuff)
                    {
                        if (r == null || !r.enabled || r.transform.IsChildOf(fig)) continue;
                        var b = r.bounds;
                        if (b.size.x > 8f || b.size.z > 8f || b.max.y < horseAt.y + 0.25f) continue;
                        if (b.Intersects(hb) || b.Intersects(yb)) return true;
                    }
                    return false;
                }
                void Stand(Vector3 where, Vector3 facing)
                {
                    fig.SetPositionAndRotation(where, Quaternion.LookRotation(facing, Vector3.up));
                    if (anim != null)
                    {
                        anim.Rebind();
                        foreach (var p in anim.parameters)
                        {
                            if (p.name == "Riding") anim.SetBool("Riding", false);
                            if (p.name == "Speed") anim.SetFloat("Speed", 0f);
                        }
                        anim.Update(0f); anim.Update(0.3f);
                    }
                    fig.SetPositionAndRotation(where, Quaternion.LookRotation(facing, Vector3.up));
                }

                // Leading a horse: the Clydesdale walked out along the sidewalk behind you, the rope from your hand to its head.
                try
                {
                    var horse = JobHorses.Make(7);
                    if (horse != null)
                    {
                        made.Add(horse);
                        // Somewhere clear for both of you. The farrier's sidewalk is too crowded: build 3729 put you in a planter
                        // and the horse in a trash can, and in build 3738 the search there found no clear spot at all. So the
                        // Equestrian Center's open yard comes first, then the sidewalk; each spot is tried until the horse's body
                        // and yours touch nothing (B1434).
                        horse.SetActive(false);
                        Physics.SyncTransforms();
                        Vector3 lo = j.at.Out, ls = side;                 // out from the place, and along it
                        Vector3 hAt = j.at.At(1.6f, 6.2f);
                        bool clear = false;
                        var yard = CityJobs.Find("stablehand");
                        var tries = new List<(CityJobs.Job job, float[] os, float s0)>();
                        if (yard != null) tries.Add((yard, new[] { 14f, 17f, 20f, 11f, 24f, 28f }, 0f));
                        tries.Add((j, new[] { 1.6f, 1.2f, 0.9f }, 6.2f));
                        foreach (var tr in tries)
                        {
                            Vector3 o2 = tr.job.at.Out, s2 = Vector3.Cross(Vector3.up, o2);
                            foreach (float o in tr.os)
                            {
                                foreach (float d in new[] { 0f, 1.5f, -1.5f, 3f, -3f, 4.5f, -4.5f, 6f, -6f, 7.5f, -7.5f, 9f, -9f })
                                {
                                    Vector3 h = tr.job.at.At(o, tr.s0) + s2 * d;
                                    h.y = JobHorses.Ground(h);
                                    Vector3 m = h - s2 * 2.0f - o2 * 0.7f;
                                    m.y = JobHorses.Ground(m);
                                    if (Mathf.Abs(m.y - h.y) > 0.12f || Blocked(h, m, s2, o2)) continue;
                                    hAt = h; lo = o2; ls = s2; clear = true; break;
                                }
                                if (clear) break;
                            }
                            if (clear) break;
                        }
                        if (!clear) Debug.LogWarning("[Jobs] lead still: no clear spot found in the yard or on the sidewalk");
                        hAt.y = JobHorses.Ground(hAt);
                        horse.SetActive(true);
                        horse.transform.SetPositionAndRotation(hAt, Quaternion.LookRotation(-ls, Vector3.up));
                        var ha = horse.GetComponentInChildren<Animator>();
                        if (ha != null)
                        {
                            // Mid-stride at a walk: a horse standing square behind you read as parked, not led (build 3713).
                            ha.Rebind();
                            foreach (var hp in ha.parameters) if (hp.name == "Speed") ha.SetFloat("Speed", 1.6f);
                            ha.Update(0f); ha.Update(0.37f);
                        }
                        foreach (var smr in horse.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.forceMatrixRecalculationPerRender = true;
                        Vector3 me = hAt - ls * 2.0f - lo * 0.7f;       // a step ahead of its head, to one side
                        me.y = JobHorses.Ground(me);
                        Stand(me, -ls);
                        made.AddRange(JobTask.StillLead(fig, horse.transform));
                        Vector3 mid = Vector3.Lerp(me, hAt, 0.5f) + Vector3.up * 1.1f;
                        lampGo.transform.position = mid + lo * 1.5f + Vector3.up * 2.4f;
                        cam.fieldOfView = 50f;
                        // from ahead and a little to the horse's side, a little high, so the horse shows past your shoulder
                        cam.transform.position = me - ls * 2.1f + lo * 0.5f + Vector3.up * 1.6f;
                        cam.transform.LookAt(mid);
                        render(cam, Path.Combine(dir, "jobs-task-lead-horse.png"));
                        Debug.Log($"[Jobs] lead still: horse at {hAt}, you at {me}, clear {clear}, halter {JobHorses.WearHalter(horse)}");
                        UnityEngine.Object.DestroyImmediate(horse);
                    }
                    else Debug.LogWarning("[Jobs] lead still skipped: no horse");
                }
                catch (Exception e) { Debug.LogWarning("[Jobs] lead still skipped: " + e.Message); }

                // Each task where it stands in the city, beside the kit or the horse it is about (the first work of each stop).
                var horses = new List<GameObject>();
                try
                {
                    for (int i = 0; i < 8; i++)
                    {
                        var h = JobHorses.Make(i);
                        if (h == null) continue;
                        horses.Add(h);
                        var ha = h.GetComponentInChildren<Animator>();
                        if (ha != null) { ha.Rebind(); ha.Update(0f); ha.Update(0.3f); }
                        foreach (var smr in h.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.forceMatrixRecalculationPerRender = true;
                    }
                    Physics.SyncTransforms();
                    int sites = 0;
                    var things = UnityEngine.Object.FindObjectsByType<Renderer>(FindObjectsSortMode.None);
                    var lent = new Dictionary<Renderer, MeshCollider>();
                    // True when something without a collider (a horse's head and neck, a prop) stands between the lens and
                    // what it looks at. Whole buildings and paving are left to the colliders; the thing worked on is not in the way.
                    // What the work is on (set per still): only what stands there is left out of the test, so the jars on a
                    // counter in front of you still count as in the way (build 3769: everything near your middle was left out).
                    Vector3 workAt = Vector3.zero;
                    bool InTheWay(Vector3 from, Vector3 to)
                    {
                        Vector3 d = to - from;
                        float len = d.magnitude;
                        var ray = new Ray(from, d / len);
                        foreach (var r in things)
                        {
                            if (r == null || !r.enabled || !r.gameObject.activeInHierarchy || r.transform.IsChildOf(fig)) continue;
                            var b = r.bounds;
                            if (b.size.x > 8f || b.size.z > 8f || b.size.y > 4f)
                            {
                                // A big model (the fair tent, a shed) is one box to the colliders, so its own counter, goods and
                                // posts were never tested: build 3757's steward still looked through the apple basket. Test its mesh.
                                if (b.SqrDistance(to) > 36f || r is SkinnedMeshRenderer) continue;
                                var mc = Lent(r);
                                if (mc != null && mc.Raycast(ray, out RaycastHit mh, len - 0.6f)) return true;
                                continue;
                            }
                            if (b.SqrDistance(workAt) < 0.12f) continue;
                            if (b.IntersectRay(ray, out float hit) && hit < len - 0.6f) return true;
                        }
                        return false;
                    }
                    MeshCollider Lent(Renderer r)
                    {
                        if (lent.TryGetValue(r, out var have)) return have;
                        MeshCollider mc = null;
                        var mf = r.GetComponent<MeshFilter>();
                        if (mf != null && mf.sharedMesh != null)
                        {
                            var go = new GameObject("still test mesh") { layer = 2, hideFlags = HideFlags.DontSave };
                            go.transform.SetParent(r.transform, false);
                            mc = go.AddComponent<MeshCollider>();
                            mc.sharedMesh = mf.sharedMesh;
                            Physics.SyncTransforms();
                        }
                        lent[r] = mc;
                        return mc;
                    }
                    foreach (string id in new[] { "stablehand", "farrier", "vetassist", "steward", "harvest", "delivery" })
                    {
                        var job = CityJobs.Find(id);
                        if (job == null || job.steps == null) continue;
                        string carrying = "";
                        for (int k = 0; k < job.steps.Length; k++)
                        {
                            var st = job.steps[k];
                            string had = carrying;                     // what you bring to this stop from the ones before
                            if (st.legs != null) foreach (var leg in st.legs) if (leg.hold != null) carrying = leg.hold;
                            if (st.legs == null || st.place != null) continue;
                            JobTask.Leg g = null;
                            foreach (var leg in st.legs) { if (leg.move != null) { g = leg; break; } if (leg.hold != null) had = leg.hold; }
                            if (g == null || g.beside) continue;
                            if ((g.rel || float.IsNaN(g.lo)) && (st.o == null || st.s == null)) continue;
                            try
                            {
                                Vector3 where = g.rel ? job.at.At(st.o.Value + g.o, st.s.Value + g.s) : job.at.At(g.o, g.s);
                                where.y = JobHorses.Ground(where);
                                Vector3 look = float.IsNaN(g.lo) ? job.at.At(st.o.Value, st.s.Value) : job.at.At(g.lo, g.ls);
                                Vector3 fwd = look - where; fwd.y = 0f;
                                if (fwd.sqrMagnitude < 0.04f) fwd = -job.at.Out;
                                fwd.Normalize();
                                Stand(where, fwd);
                                // What the work picks up shows in your hands (a box, a crate, a flake of hay), as it does in the game.
                                bool picks = !string.IsNullOrEmpty(g.hold) && (g.move == "low" || g.move == "give" || g.move == "scoop");      // the bucket you dip shows too (build 3770)
                                // Handing over or loading what you brought (build 3765: the grape crate was missing from your hands at the cart).
                                bool brings = !picks && g.move == "give" && g.hold == "" && !string.IsNullOrEmpty(had);
                                var bits = JobTask.StillPose(fig, g.move, 0.4f, g.height, g.tool, picks ? g.hold : brings ? had : null, picks && g.move == "low");
                                made.AddRange(bits);
                                // The one the stop is about stands in front of you (build 3770: feeding the kitten, your hands
                                // reached for nothing; the actors are hidden until their stop).
                                List<GameObject> actorBits = null;
                                if (!string.IsNullOrEmpty(st.actor) && g.rel && g.o == 0f && g.s == 0f)
                                    actorBits = JobsActors.ShowActor(st.actor, where + fwd * 0.55f, Quaternion.LookRotation(-fwd).eulerAngles.y);
                                // Hoof work: the horse holds up the front hoof nearest you, as in the game (HoofHeld).
                                GameObject hoofHorse = null;
                                if (g.hoof)
                                {
                                    float hd = 81f;
                                    foreach (var hh in horses) { float d = (hh.transform.position - where).sqrMagnitude; if (d < hd) { hd = d; hoofHorse = hh; } }
                                    Debug.Log($"[Jobs] site still {id} {k + 1}: hoof held {HoofHeld.PoseNow(hoofHorse, where)}");
                                }
                                Vector3 right = Vector3.Cross(Vector3.up, fwd);
                                // Aimed nearly level from eye height: from high up a wide lens splays uprights at the edges (build 3757:
                                // the street tree at Finn's leaned like a broken pole).
                                bool low = g.move == "low" || g.move == "nail" || g.move == "scoop";
                                Vector3 mid = where + fwd * 0.5f + Vector3.up * (low ? 0.8f : 1.0f);
                                // From a side that sees you: not through a wall, a horse or a counter, nor past a horse's head or a
                                // barrel right in front of the lens (build 3743: neither has a collider there, and both filled the frame).
                                Vector3 lift = Vector3.up * (where.y + 1.5f - mid.y);
                                var eyes = new[] { mid + right * 3.4f - fwd * 0.6f + lift, mid - right * 3.4f - fwd * 0.6f + lift,
                                    mid + right * 2.6f + fwd * 1.3f + lift, mid - right * 2.6f + fwd * 1.3f + lift,
                                    mid - fwd * 2.2f + right * 2.2f + lift, mid - fwd * 2.2f - right * 2.2f + lift,
                                    mid - fwd * 3.0f + right * 0.8f + lift };
                                // Counter work is seen across the counter, from where the fans stand, not along it from its end
                                // (build 3770: steward 1 read as standing beside the stall).
                                if (g.move == "counter" || g.move == "give") eyes = new[] { eyes[2], eyes[3], eyes[0], eyes[1], eyes[4], eyes[5], eyes[6] };
                                // Hoof work is on the horse: the middle of the view is at his leg, inside his own collider, so every
                                // eye failed the wall test and the still fell back to your back (build 3770: farrier 1 to 3 showed
                                // her back with the held hoof hidden behind her). His colliders sit out the tests.
                                var hoofCols = hoofHorse != null ? hoofHorse.GetComponentsInChildren<Collider>() : new Collider[0];
                                foreach (var hc in hoofCols) hc.enabled = false;
                                Vector3 eye = eyes[eyes.Length - 1];
                                bool blockedA = true, blockedB = true;
                                foreach (var e in eyes) if (!Physics.Linecast(e, mid)) { eye = e; blockedA = false; break; }
                                // Your head and knees in sight too, not only your middle (build 3765: at the stadium stall the jars on
                                // the shelf hid all but your back as you bent for the box).
                                Vector3 head = where + Vector3.up * 1.45f, knees = where + Vector3.up * 0.45f;
                                workAt = new Vector3(look.x, where.y + g.height, look.z);
                                foreach (var e in eyes) if (!Physics.Linecast(e, mid) && !InTheWay(e, mid) && !InTheWay(e, head) && !InTheWay(e, knees)) { eye = e; blockedB = false; break; }
                                // Then from higher, looking down over a counter or shelf (build 3766: every eye at the stadium stall
                                // looked through the jars, so it fell back to one that hid you to the shoulders).
                                if (blockedB) foreach (var e0 in eyes) { var e = e0 + Vector3.up * 1.1f; if (!Physics.Linecast(e, mid) && !InTheWay(e, mid) && !InTheWay(e, head) && !InTheWay(e, knees)) { eye = e; blockedB = false; break; } }
                                if (blockedB) foreach (var e in eyes) if (!Physics.Linecast(e, mid) && !InTheWay(e, mid)) { eye = e; blockedB = false; break; }
                                foreach (var hc in hoofCols) hc.enabled = true;
                                lampGo.transform.position = mid + (eye - mid).normalized * 1.6f + Vector3.up * 2.2f;
                                cam.fieldOfView = 46f;
                                cam.transform.position = eye;
                                cam.transform.LookAt(mid);
                                using (JobsBuild.NearPeople(where, 90f)) render(cam, Path.Combine(dir, $"jobs-site-{id}-{k + 1}.png"));      // with the grass grown (build 3770)
                                sites++;
                                Debug.Log($"[Jobs] site still {id} {k + 1} ({g.move}): you at {where}, looking at {look}, view blocked by colliders {blockedA}, by props {blockedB}");
                                foreach (var b in bits) if (b != null) UnityEngine.Object.DestroyImmediate(b);
                                if (actorBits != null) JobsActors.HideActor(st.actor, actorBits);
                                if (hoofHorse != null) { var hAnim = hoofHorse.GetComponentInChildren<Animator>(); if (hAnim != null) hAnim.Update(0f); }   // the leg back down for the next still
                            }
                            catch (Exception e) { Debug.LogWarning($"[Jobs] site still {id} {k + 1} skipped: {e.Message}"); }
                        }
                    }
                    foreach (var mc in lent.Values) if (mc != null) UnityEngine.Object.DestroyImmediate(mc.gameObject);
                    Debug.Log($"[Jobs] site stills: {sites}, horses {horses.Count}");
                }
                finally { foreach (var h in horses) if (h != null) UnityEngine.Object.DestroyImmediate(h); }
                UnityEngine.Object.DestroyImmediate(lampGo);
            }
            finally
            {
                var stray = GameObject.Find("JobTaskStillLamp");
                if (stray != null) UnityEngine.Object.DestroyImmediate(stray);
                foreach (var b in made) if (b != null) UnityEngine.Object.DestroyImmediate(b);
                foreach (var s in skins) if (s != null) s.forceMatrixRecalculationPerRender = false;
                fig.SetParent(parent, true);
                fig.SetSiblingIndex(place);
                foreach (var x in saved) if (x.t != null) { x.t.localPosition = x.p; x.t.localRotation = x.r; }
                fig.gameObject.SetActive(on);
                cam.transform.SetPositionAndRotation(keepPos, keepRot);
                cam.fieldOfView = keepFov;
            }
            try { PonyRide(dir, render, cam, player); } catch (Exception e) { Debug.LogWarning("[Jobs] pony ride still skipped: " + e.Message); }
            cam.transform.SetPositionAndRotation(keepPos, keepRot);
            cam.fieldOfView = keepFov;
        }

        /// <summary>The pony rides job: the child up behind your saddle, as when the ride sets off (jobs-task-pony-ride.png).</summary>
        static void PonyRide(string dir, Action<Camera, string> render, Camera cam, RanchPlayer player)
        {
            RanchHorse horse = null;
            foreach (var h in UnityEngine.Object.FindObjectsByType<RanchHorse>(FindObjectsSortMode.InstanceID)) if (!h.wild && h.seat != null) { horse = h; break; }
            var cast = UnityEngine.Object.FindFirstObjectByType<JobActors>(FindObjectsInactive.Include);
            var child = cast != null ? cast.Get("girl") : null;
            if (horse == null || child == null) { Debug.LogWarning($"[Jobs] pony ride still skipped: horse {horse != null}, child {child != null}"); return; }
            Transform t = horse.transform;
            Vector3 keep = t.position;
            Quaternion keepTurn = t.rotation;
            try
            {
                Vector3 fwd = player.transform.forward, right = player.transform.right;
                Vector3 at = player.transform.position + fwd * 7f + right * 2f;
                at.y = JobHorses.Ground(at);
                t.SetPositionAndRotation(at, Quaternion.LookRotation(right, Vector3.up));
                Physics.SyncTransforms();
                var ha = horse.GetComponentInChildren<Animator>();
                if (ha != null) { ha.Rebind(); ha.Update(0f); ha.Update(0.3f); }
                foreach (var smr in horse.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.forceMatrixRecalculationPerRender = true;
                var rider = player.riderFigure.GetComponent<RanchRider>();
                var ra = player.riderFigure.GetComponent<Animator>();
                player.SeatRider(horse);
                if (ra != null) { ra.Rebind(); ra.SetBool("Riding", true); ra.Update(0f); ra.Update(0.4f); ra.Update(0.4f); }
                if (rider == null) rider = player.riderFigure.GetComponent<RanchRider>();
                if (rider != null) rider.PoseStirrupsNow();
                child.Show(at + t.right * 1.4f, t.eulerAngles.y);
                foreach (var smr in child.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.forceMatrixRecalculationPerRender = true;
                foreach (var an in child.GetComponentsInChildren<Animator>(true)) { an.Rebind(); an.Update(0f); an.Update(0.3f); }
                child.Saddle(t, horse.seat);
                child.PoseBehindForStill();
                Vector3 mid = at + Vector3.up * 1.3f - t.forward * 0.2f;
                cam.fieldOfView = 40f;
                cam.transform.position = mid + t.right * 5.2f - t.forward * 1.2f + Vector3.up * 0.5f;
                cam.transform.LookAt(mid);
                render(cam, Path.Combine(dir, "jobs-task-pony-ride.png"));
                cam.transform.position = mid - t.forward * 4.4f + t.right * 1.6f + Vector3.up * 0.8f;
                cam.transform.LookAt(mid);
                render(cam, Path.Combine(dir, "jobs-task-pony-ride-back.png"));
                Debug.Log($"[Jobs] pony ride still: horse at {at}, child at {child.transform.position}");
            }
            finally
            {
                if (cast != null) cast.HideAll();
                player.SeatRider(null);
                t.SetPositionAndRotation(keep, keepTurn);
            }
        }
    }
}
