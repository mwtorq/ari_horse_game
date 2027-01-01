using System;
using System.Collections.Generic;
using System.IO;
using Ranch;
using UnityEngine;

namespace Travelers.EditorTools
{
    /// <summary>
    /// CI stills for travelers on horseback (B790): two travelers passing on a country road, from the roadside, and a
    /// closer side view of one, posed at a walk with the rider in the saddle. traveler-road.png, traveler-side.png,
    /// traveler-front.png, six face close-ups traveler-face-1..6.png, and an evening camp by the road, traveler-camp.png. The travelers are put back (switched off) afterwards.
    /// </summary>
    public static class TravelerShots
    {
        public static void Shots(string dir, Action<Camera, string> render)
        {
            var cam = Camera.main;
            var roads = UnityEngine.Object.FindFirstObjectByType<TravelerRoads>(FindObjectsInactive.Include);
            var zones = UnityEngine.Object.FindFirstObjectByType<World.WorldZones>();
            if (cam == null || roads == null || zones == null || roads.pool.Length < 2) { Debug.Log("[Travelers] stills skipped"); return; }
            if (!FindRoad(zones, out Vector3 a, out Vector3 b)) { Debug.Log("[Travelers] stills skipped: no road"); return; }
            var keepPos = cam.transform.position;
            var keepRot = cam.transform.rotation;
            float keepFov = cam.fieldOfView;
            var rng = new System.Random(790);
            var used = new List<TravelerHorse>();
            try
            {
                Vector3 dir2 = (b - a).normalized;
                Vector3 mid = (a + b) * 0.5f;
                // One rides each way, a few lengths apart, each on its own side of the road.
                for (int k = 0; k < 2; k++)
                {
                    var h = roads.pool[k];
                    var t = Traveler.Make(rng, h);
                    t.girl = k == 0;
                    t.english = k == 1;
                    h.gameObject.SetActive(true);
                    Vector3 start = mid + dir2 * (k == 0 ? -4f : 4f);
                    var path = new List<Vector3> { start, k == 0 ? b : a };
                    Vector3 side = new Vector3(dir2.z, 0f, -dir2.x) * (k == 0 ? 1.6f : -1.6f);
                    for (int i = 0; i < path.Count; i++) path[i] += side;
                    h.Begin(path, rng.Next(64), t.english);
                    var rr = h.Seat(t.girl);
                    t.Dress();
                    Pose(h, rr);
                    used.Add(h);
                }
                var first = used[0].transform;
                cam.fieldOfView = 42f;
                cam.transform.position = mid + new Vector3(dir2.z, 0f, -dir2.x) * 14f + dir2 * 10f + Vector3.up * 2.6f;
                cam.transform.position = new Vector3(cam.transform.position.x, TravelerHorse.Ground(cam.transform.position, mid.y) + 1.8f, cam.transform.position.z);
                cam.transform.LookAt(mid + Vector3.up * 1.4f);
                render(cam, Path.Combine(dir, "traveler-road.png"));
                cam.fieldOfView = 38f;
                cam.transform.position = first.position + first.right * 4.8f + Vector3.up * 1.7f + first.forward * 1.0f;
                cam.transform.LookAt(first.position + Vector3.up * 1.5f);
                render(cam, Path.Combine(dir, "traveler-side.png"));
                cam.transform.position = first.position + first.forward * 5.2f + Vector3.up * 1.9f + first.right * 0.8f;
                cam.transform.LookAt(first.position + Vector3.up * 1.5f);
                render(cam, Path.Combine(dir, "traveler-front.png"));
                Blankets(used[0], cam, dir, render);
                // Faces (part 3): six travelers in turn on the first horse, close on the head.
                cam.fieldOfView = 24f;
                var fh = used[0];
                for (int k = 0; k < 6; k++)
                {
                    fh.Unseat();
                    var t = Traveler.Make(rng, fh);
                    for (int tries = 0; tries < 20 && t.girl != (k % 2 == 0); tries++) t = Traveler.Make(rng, fh);   // name to match
                    t.girl = k % 2 == 0;
                    t.english = k % 3 == 1;
                    var rr = fh.Seat(t.girl);
                    t.Dress();
                    Pose(fh, rr);
                    var an = rr != null ? rr.GetComponent<Animator>() : null;
                    var head = an != null && an.isHuman ? an.GetBoneTransform(HumanBodyBones.Head) : null;
                    if (head == null) break;
                    Vector3 hp = head.position + Vector3.up * 0.06f;
                    Vector3 fwd = Vector3.ProjectOnPlane(fh.transform.forward, Vector3.up).normalized;
                    cam.transform.position = hp + fwd * 1.5f + fh.transform.right * 0.45f + Vector3.up * 0.05f;
                    cam.transform.LookAt(hp);
                    render(cam, Path.Combine(dir, $"traveler-face-{k + 1}.png"));
                }
                // The race before the camp: a figure posed by the fire keeps its folded legs in the next still.
                Race(cam, dir, render);
                fh.gameObject.SetActive(true);
                // The evening camp (TravelerCamp): a traveler off the horse, sitting on the bedroll by the fire.
                Camp(fh, rng, mid, dir2, cam, dir, render);
                Traveler.CheckDirections();
                Debug.Log($"[Travelers] stills on the road from {a} to {b}");
            }
            catch (Exception e) { Debug.LogWarning("[Travelers] stills failed: " + e); }
            finally
            {
                foreach (var h in used) { h.Unseat(); h.transform.localPosition = Vector3.zero; h.gameObject.SetActive(false); }
                cam.transform.SetPositionAndRotation(keepPos, keepRot);
                cam.fieldOfView = keepFov;
            }
        }

        /// <summary>traveler-blanket-*.png: the roll behind the saddle in forced colors, close from the side, so a color change can be
        /// judged (old-1/old-2 are the two grays the blankets used to be; 1-4 are barn red, navy, mustard and forest).</summary>
        static void Blankets(TravelerHorse h, Camera cam, string dir, Action<Camera, string> render)
        {
            if (h.bedroll == null) return;
            var leather = new Color(0.34f, 0.2f, 0.11f);
            var looks = new (string name, Color c)[]
            {
                ("old-1", new Color(0.4f, 0.41f, 0.42f)), ("old-2", new Color(0.55f, 0.5f, 0.42f)),
                ("1", new Color(0.5f, 0.17f, 0.13f)), ("2", new Color(0.2f, 0.26f, 0.42f)),
                ("3", new Color(0.64f, 0.49f, 0.21f)), ("4", new Color(0.27f, 0.38f, 0.24f)),
            };
            float keepFov = cam.fieldOfView;
            cam.fieldOfView = 30f;
            var tr = h.transform;
            Vector3 roll = h.bedroll.transform.position;
            cam.transform.position = roll + tr.right * 2.6f + Vector3.up * 0.5f - tr.forward * 0.7f;
            cam.transform.LookAt(roll - Vector3.up * 0.15f);
            foreach (var l in looks)
            {
                h.Pack(false, true, leather, l.c);
                render(cam, Path.Combine(dir, $"traveler-blanket-{l.name}.png"));
            }
            cam.fieldOfView = keepFov;
        }

        /// <summary>traveler-camp.png: the camp 11 m off the road, the horse standing by it, seen from beyond the fire.</summary>
        static void Camp(TravelerHorse fh, System.Random rng, Vector3 mid, Vector3 dir2, Camera cam, string dir, Action<Camera, string> render)
        {
            var camp = TravelerCamp.Make();
            try
            {
                Vector3 awayV = new Vector3(dir2.z, 0f, -dir2.x);
                Vector3 along = new Vector3(-awayV.z, 0f, awayV.x);
                Vector3 fire = mid + awayV * 11f;
                fire.y = TravelerHorse.Ground(fire, mid.y);
                fh.Unseat();
                var t = Traveler.Make(rng, fh);
                var rr = fh.Seat(t.girl);
                t.Dress();
                Vector3 hp = fire - awayV * 4.5f - along * 1.2f;
                hp.y = TravelerHorse.Ground(hp, fire.y);
                fh.transform.SetPositionAndRotation(hp, Quaternion.LookRotation(awayV, Vector3.up));
                var an = fh.GetComponentInChildren<Animator>();
                try { if (an != null) { an.Rebind(); an.SetFloat("Speed", 0f); an.SetBool("Graze", true); an.Update(0f); an.Update(1.2f); } }
                catch (Exception e) { Debug.LogWarning("[Travelers] camp horse pose failed: " + e.Message); }
                if (rr != null) foreach (var smr in rr.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.forceMatrixRecalculationPerRender = true;
                if (!camp.PoseForStill(t, fire, awayV)) { Debug.Log("[Travelers] camp still skipped"); return; }
                cam.fieldOfView = 40f;
                Vector3 cp = fire + awayV * 5f + along * 0.8f;
                cp.y = TravelerHorse.Ground(cp, fire.y) + 1.6f;
                cam.transform.position = cp;
                cam.transform.LookAt(fire + along * 0.9f + Vector3.up * 0.5f);
                foreach (var fl in camp.GetComponentsInChildren<World.CampfireFlames>()) fl.PoseFor(cam, 12.3f);
                render(cam, Path.Combine(dir, "traveler-camp.png"));
            }
            catch (Exception e) { Debug.LogWarning("[Travelers] camp still failed: " + e); }
            finally
            {
                camp.Strike();
                fh.Unseat();
                UnityEngine.Object.DestroyImmediate(camp.gameObject);
            }
        }

        /// <summary>The field lined up for the race lap (B1583): race-lineup.png from ahead, race-track.png mid-gallop.</summary>
        static void Race(Camera cam, string dir, Action<Camera, string> render)
        {
            var line = GameObject.Find("RaceStart");
            var middle = GameObject.Find("RaceCenter");
            if (line == null || middle == null) { Debug.Log("[Travelers] race stills skipped: no markers"); return; }
            var back = new List<(TravelerHorse h, bool on)>();
            var roads = UnityEngine.Object.FindFirstObjectByType<TravelerRoads>(FindObjectsInactive.Include);
            foreach (var h in roads.pool) if (h != null) { back.Add((h, h.gameObject.activeSelf)); h.Unseat(); h.gameObject.SetActive(false); }
            try
            {
                int n = RaceRivals.StillLineUp(roads, middle.transform.position, line.transform.position, line.transform.forward);
                foreach (var h in roads.pool)
                    if (h != null && h.gameObject.activeSelf) PoseAt(h, h.Rider != null ? h.Rider.GetComponent<RanchRider>() : null, h.gaits[h.gaits.Length - 1]);
                Vector3 at = line.transform.position, f = line.transform.forward, s = line.transform.right;
                cam.fieldOfView = 40f;
                cam.transform.position = new Vector3(at.x, TravelerHorse.Ground(at, at.y), at.z) + f * 12f + s * 5f + Vector3.up * 1.8f;
                cam.transform.LookAt(at + Vector3.up * 1.4f);
                render(cam, Path.Combine(dir, "race-lineup.png"));
                cam.transform.position = new Vector3(at.x, TravelerHorse.Ground(at, at.y), at.z) - f * 2f + s * 11f + Vector3.up * 1.7f;
                cam.transform.LookAt(at + Vector3.up * 1.3f);
                render(cam, Path.Combine(dir, "race-side.png"));
                // Close on each rider's seat and legs, from the side.
                int k = 0;
                foreach (var h in roads.pool)
                {
                    if (h == null || !h.gameObject.activeSelf) continue;
                    var ht = h.transform;
                    cam.transform.position = ht.position + ht.right * 2.2f + ht.forward * 1.9f + Vector3.up * 1.8f;
                    cam.transform.LookAt(ht.position + Vector3.up * 1.45f);
                    render(cam, Path.Combine(dir, $"race-rider-{++k}.png"));
                }
                Debug.Log($"[Travelers] race stills: {n} riders");
            }
            finally
            {
                RaceRivals.Clear();
                foreach (var b in back) b.h.gameObject.SetActive(b.on);
            }
        }

        static void Pose(TravelerHorse h, RanchRider rr) => PoseAt(h, rr, h.gaits[1]);

        static void PoseAt(TravelerHorse h, RanchRider rr, float speed)
        {
            foreach (var smr in h.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.forceMatrixRecalculationPerRender = true;
            var an = h.GetComponentInChildren<Animator>();
            try
            {
                if (an != null) { an.Rebind(); an.SetFloat("Speed", speed); an.Update(0f); an.Update(0.37f); }
            }
            catch (Exception e) { Debug.LogWarning("[Travelers] horse pose failed: " + e.Message); }
            if (rr == null) return;
            foreach (var smr in rr.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.forceMatrixRecalculationPerRender = true;
            var ra = rr.GetComponent<Animator>();
            try
            {
                if (ra != null) { ra.Rebind(); ra.SetBool("Riding", true); ra.Update(0f); ra.Update(0.4f); ra.Update(0.4f); }
                if (!rr.PoseStirrupsNow()) Debug.LogWarning("[Travelers] no stirrups on " + h.name);
            }
            catch (Exception e) { Debug.LogWarning("[Travelers] rider pose failed: " + e.Message); }
        }

        /// <summary>A straight stretch of country road (60 m) out of any town, nearest the ranch.</summary>
        static bool FindRoad(World.WorldZones z, out Vector3 a, out Vector3 b)
        {
            a = b = Vector3.zero;
            float best = float.MaxValue;
            for (int k = 0; k < z.roadStarts.Length; k++)
            {
                int s = z.roadStarts[k], e = k + 1 < z.roadStarts.Length ? z.roadStarts[k + 1] : z.roadPoints.Length;
                for (int i = s; i + 1 < e; i++)
                {
                    Vector2 p0 = z.roadPoints[i], p1 = z.roadPoints[i + 1];
                    float len = Vector2.Distance(p0, p1);
                    if (len < 90f) continue;
                    Vector2 m = (p0 + p1) * 0.5f;
                    if (m.magnitude < 360f) continue;                // off the ranch
                    bool inPlace = false;
                    foreach (var pl in z.places)
                    {
                        float dx = m.x - pl.x, dz = m.y - pl.z, r = pl.y + 50f;
                        if (dx * dx + dz * dz < r * r) inPlace = true;
                    }
                    if (inPlace || m.magnitude > best) continue;
                    best = m.magnitude;
                    Vector2 d = (p1 - p0).normalized;
                    var c = new Vector3(m.x, 0f, m.y);
                    a = c - new Vector3(d.x, 0f, d.y) * 30f;
                    b = c + new Vector3(d.x, 0f, d.y) * 30f;
                    a.y = TravelerHorse.Ground(a, 0f);
                    b.y = TravelerHorse.Ground(b, 0f);
                }
            }
            return best < float.MaxValue;
        }
    }
}
