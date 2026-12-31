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
        public static void Take(string dir, Action<Camera, string> render)
        {
            var cam = Camera.main;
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
                ("anvil-hammer", "hammer", 0.4f, 0.8f, null, null),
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

                int taken = 0;
                foreach (var sh in shots)
                {
                    try
                    {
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
                        Vector3 mid = at + Vector3.up * 0.95f + j.at.Out * 0.25f;
                        cam.fieldOfView = 46f;
                        cam.transform.position = at + side * 2.3f + j.at.Out * 0.85f + Vector3.up * 1.35f;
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
                                cam.transform.position = hands + side * 0.75f + j.at.Out * 0.55f + Vector3.up * 0.3f;
                                cam.transform.LookAt(hands);
                                render(cam, Path.Combine(dir, $"jobs-task-{sh.name}-hands.png"));
                            }
                        }
                        foreach (var b in bits) if (b != null) UnityEngine.Object.DestroyImmediate(b);
                    }
                    catch (Exception e) { Debug.LogWarning($"[Jobs] task still {sh.name} skipped: {e.Message}"); }
                }
                Debug.Log($"[Jobs] task stills: {taken} of {shots.Length}, figure at {at}");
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
                        Vector3 hAt = j.at.At(1.6f, 6.2f);
                        hAt.y = JobHorses.Ground(hAt);
                        horse.transform.SetPositionAndRotation(hAt, Quaternion.LookRotation(-side, Vector3.up));
                        var ha = horse.GetComponentInChildren<Animator>();
                        if (ha != null) { ha.Rebind(); ha.Update(0f); ha.Update(0.3f); }
                        foreach (var smr in horse.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.forceMatrixRecalculationPerRender = true;
                        Vector3 me = hAt - side * 2.7f - j.at.Out * 0.9f;       // a step ahead of its head, on the building side
                        me.y = JobHorses.Ground(me);
                        Stand(me, -side);
                        made.AddRange(JobTask.StillLead(fig, horse.transform));
                        Vector3 mid = Vector3.Lerp(me, hAt, 0.5f) + Vector3.up * 1.1f;
                        lampGo.transform.position = mid + j.at.Out * 1.5f + Vector3.up * 2.4f;
                        cam.fieldOfView = 60f;
                        // from ahead on the curb side (still on the sidewalk), a little high, so the horse shows past your shoulder
                        cam.transform.position = me - side * 2.6f + j.at.Out * 0.9f + Vector3.up * 1.7f;      // 1.7 out put a parked car in the frame (build 3710)
                        cam.transform.LookAt(mid);
                        render(cam, Path.Combine(dir, "jobs-task-lead-horse.png"));
                        Debug.Log($"[Jobs] lead still: horse at {hAt}, you at {me}");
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
                    foreach (string id in new[] { "stablehand", "farrier", "vetassist", "steward", "harvest", "delivery" })
                    {
                        var job = CityJobs.Find(id);
                        if (job == null || job.steps == null) continue;
                        for (int k = 0; k < job.steps.Length; k++)
                        {
                            var st = job.steps[k];
                            if (st.legs == null || st.place != null) continue;
                            JobTask.Leg g = null;
                            foreach (var leg in st.legs) if (leg.move != null) { g = leg; break; }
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
                                var bits = JobTask.StillPose(fig, g.move, 0.4f, g.height, g.tool, null);
                                made.AddRange(bits);
                                Vector3 right = Vector3.Cross(Vector3.up, fwd);
                                Vector3 mid = where + fwd * 0.5f + Vector3.up * 0.95f;
                                // From the side that sees you: not through a wall, a horse or a counter.
                                Vector3 eye = mid + right * 3.1f - fwd * 0.6f + Vector3.up * 0.6f;
                                Vector3 other = mid - right * 3.1f - fwd * 0.6f + Vector3.up * 0.6f;
                                bool blockedA = Physics.Linecast(eye, mid), blockedB = Physics.Linecast(other, mid);
                                if (blockedA && !blockedB) eye = other;
                                else if (blockedA && blockedB) eye = mid - fwd * 2.3f + right * 0.8f + Vector3.up * 1.1f;     // boxed in on both sides: from behind you
                                lampGo.transform.position = mid + (eye - mid).normalized * 1.6f + Vector3.up * 2.2f;
                                cam.fieldOfView = 50f;
                                cam.transform.position = eye;
                                cam.transform.LookAt(mid);
                                render(cam, Path.Combine(dir, $"jobs-site-{id}-{k + 1}.png"));
                                sites++;
                                Debug.Log($"[Jobs] site still {id} {k + 1} ({g.move}): you at {where}, looking at {look}, view blocked {blockedA}/{blockedB}");
                                foreach (var b in bits) if (b != null) UnityEngine.Object.DestroyImmediate(b);
                            }
                            catch (Exception e) { Debug.LogWarning($"[Jobs] site still {id} {k + 1} skipped: {e.Message}"); }
                        }
                    }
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
