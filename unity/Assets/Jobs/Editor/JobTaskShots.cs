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
                        foreach (var b in bits) if (b != null) UnityEngine.Object.DestroyImmediate(b);
                    }
                    catch (Exception e) { Debug.LogWarning($"[Jobs] task still {sh.name} skipped: {e.Message}"); }
                }
                UnityEngine.Object.DestroyImmediate(lampGo);
                Debug.Log($"[Jobs] task stills: {taken} of {shots.Length}, figure at {at}");
            }
            finally
            {
                foreach (var b in made) if (b != null) UnityEngine.Object.DestroyImmediate(b);
                foreach (var s in skins) if (s != null) s.forceMatrixRecalculationPerRender = false;
                fig.SetParent(parent, true);
                fig.SetSiblingIndex(place);
                foreach (var x in saved) if (x.t != null) { x.t.localPosition = x.p; x.t.localRotation = x.r; }
                fig.gameObject.SetActive(on);
                cam.transform.SetPositionAndRotation(keepPos, keepRot);
                cam.fieldOfView = keepFov;
            }
        }
    }
}
