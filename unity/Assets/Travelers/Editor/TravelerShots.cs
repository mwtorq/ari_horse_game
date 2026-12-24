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
    /// traveler-front.png, and six face close-ups traveler-face-1..6.png. The travelers are put back (switched off) afterwards.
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
                // Hat check (bare temples): the same girl with a ponytail, side on: no hat, hat, and the pressed hair with the hat hidden.
                {
                    fh.Unseat();
                    var rr = fh.Seat(true);
                    var app = rr.GetComponent<People.RiderAppearance>();
                    app.hair = "ponytail"; app.hairColor = "brown"; app.skin = "white"; app.Apply();
                    Rider.Headwear.Put(rr.gameObject, "", Color.white, Color.white, 0f);
                    Pose(fh, rr);
                    var an = rr.GetComponent<Animator>();
                    var head = an.GetBoneTransform(HumanBodyBones.Head);
                    head.localScale = Vector3.one;
                    Vector3 hp = head.position + Vector3.up * 0.08f;
                    cam.fieldOfView = 14f;
                    cam.transform.position = hp + fh.transform.right * 1.6f + Vector3.ProjectOnPlane(fh.transform.forward, Vector3.up).normalized * 0.35f;
                    cam.transform.LookAt(hp);
                    render(cam, Path.Combine(dir, "traveler-hatcheck-1-plain.png"));
                    Rider.Headwear.Put(rr.gameObject, "western", new Color(0.36f, 0.25f, 0.16f), new Color(0.2f, 0.14f, 0.09f), 0.08f);
                    render(cam, Path.Combine(dir, "traveler-hatcheck-2-hat.png"));
                    var hat = head.Find("Headwear");
                    if (hat != null) hat.gameObject.SetActive(false);
                    render(cam, Path.Combine(dir, "traveler-hatcheck-3-pressed.png"));
                    foreach (var smr in rr.GetComponentsInChildren<SkinnedMeshRenderer>(true))
                        if (smr.name.StartsWith("Hair_") && smr.gameObject.activeInHierarchy)
                            Debug.Log($"[Travelers] hatcheck hair {smr.name}: mesh {smr.sharedMesh.name}, {smr.sharedMesh.vertexCount} verts, {smr.sharedMesh.triangles.Length / 3} tris, material {smr.sharedMaterial.name}");
                    if (hat != null) hat.gameObject.SetActive(true);
                }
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

        static void Pose(TravelerHorse h, RanchRider rr)
        {
            var an = h.GetComponentInChildren<Animator>();
            try
            {
                if (an != null) { an.Rebind(); an.SetFloat("Speed", h.gaits[1]); an.Update(0f); an.Update(0.37f); }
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
