using System;
using System.Collections.Generic;
using System.Linq;
using System.IO;
using Ranch;
using UnityEngine;

namespace Backlog.EditorTools
{
    /// <summary>
    /// CI stills for the barn gear (B260-B266), from cameras placed in the barn's Blender frame:
    /// ranch-leanto-door, ranch-tack-room-before/after (fittings hidden, then shown), ranch-food-room-before/after
    /// (auto-care machine hidden, then shown), ranch-stall-care-before/after (muck and feeders hidden, then shown),
    /// ranch-barrow-heap, and ranch-martingale-before/after (a horse without, then with its martingale).
    /// </summary>
    public static class BarnGearShots
    {
        static Vector3 BL(float x, float y, float z) => new Vector3(-x, z, -y);

        /// <summary>
        /// B654 check, written to the build log: a body the size of the player walks from the doorway between the
        /// rooms straight at each can for two seconds, and the log says how high it got. Over 0.3 m means it climbed.
        /// </summary>
        static void CanWalkTest(Transform barn)
        {
            var probe = new GameObject("CanWalkProbe");
            try
            {
                var body = probe.AddComponent<CharacterController>();
                body.height = 1.7f; body.radius = 0.3f; body.center = new Vector3(0f, 0.85f, 0f);
                body.stepOffset = 0.35f; body.slopeLimit = 50f; body.skinWidth = 0.04f; body.minMoveDistance = 0f;
                int k = 0;
                foreach (Transform t in barn.GetComponentsInChildren<Transform>(true))
                {
                    if (t.name != "PropBlock" || k >= 2) continue;
                    k++;
                    Vector3 start = barn.TransformPoint(BL(7.8f, 0.4f, 0.2f));
                    body.enabled = false; probe.transform.position = start; body.enabled = true;
                    Physics.SyncTransforms();
                    float floorY = start.y, highest = -9f, fall = 0f;
                    for (int i = 0; i < 60; i++)
                    {
                        Vector3 to = t.position - probe.transform.position; to.y = 0f;
                        fall = body.isGrounded ? -2f : fall - 18f / 30f;
                        body.Move((to.normalized * 3.5f + Vector3.up * fall) / 30f);
                        if (i == 10) floorY = probe.transform.position.y;
                        if (i > 10) highest = Mathf.Max(highest, probe.transform.position.y - floorY);
                    }
                    Vector3 gap = t.position - probe.transform.position; gap.y = 0f;
                    Debug.Log($"[Backlog] can walk test {k}: highest {highest:0.00} m above the floor, stopped {gap.magnitude:0.00} m from the can" + (highest > 0.3f ? " -- CLIMBED" : " (stayed on the floor)"));
                }
            }
            catch (Exception e) { Debug.LogWarning("[Backlog] can walk test failed: " + e.Message); }
            finally { UnityEngine.Object.DestroyImmediate(probe); }
        }

        public static void Shots(string dir, Action<Camera, string> render)
        {
            var cam = Camera.main;
            var gear = UnityEngine.Object.FindFirstObjectByType<BarnGearRefs>(FindObjectsInactive.Include);
            if (cam == null || gear == null) return;
            var barn = gear.transform.parent;
            var keepPos = cam.transform.position;
            var keepRot = cam.transform.rotation;
            float fov = cam.fieldOfView;
            Transform rooms = gear.transform.Find("BarnRooms");
            try
            {
                void Shot(string name, Vector3 eye, Vector3 look)
                {
                    cam.transform.position = barn.TransformPoint(eye);
                    cam.transform.LookAt(barn.TransformPoint(look));
                    render(cam, Path.Combine(dir, name + ".png"));
                }
                cam.fieldOfView = 60f;
                Shot("ranch-leanto-door", BL(12.5f, -14.5f, 1.9f), BL(7.2f, -6.5f, 1.4f));
                cam.fieldOfView = 75f;
                if (rooms != null) rooms.gameObject.SetActive(false);
                Shot("ranch-tack-room-before", BL(6.3f, -1.3f, 1.6f), BL(8.6f, -6.6f, 1.1f));
                if (rooms != null) rooms.gameObject.SetActive(true);
                Shot("ranch-tack-room-after", BL(6.3f, -1.3f, 1.6f), BL(8.6f, -6.6f, 1.1f));
                Shot("ranch-tack-room-racks", BL(9.4f, -6.6f, 1.65f), BL(6.0f, -2.8f, 1.1f));
                Shot("ranch-food-room-before", BL(8.9f, -0.3f, 1.7f), BL(6.0f, 3.6f, 1.0f));
                if (gear.machine != null) gear.machine.SetActive(true);
                Shot("ranch-food-room-after", BL(8.9f, -0.3f, 1.7f), BL(6.0f, 3.6f, 1.0f));
                // The cans in the corner by the barn wall, clear of the doorway between the rooms (B654, Dec 24).
                Shot("ranch-food-room-cans", BL(8.9f, 3.0f, 1.7f), BL(6.6f, -0.5f, 0.5f));
                if (gear.machine != null) gear.machine.SetActive(false);
                CanWalkTest(barn);
                if (gear.stalls != null && gear.stalls.Length > 0 && gear.stalls[0] != null)
                {
                    var st = gear.stalls[0].transform;
                    Vector3 lp = barn.InverseTransformPoint(st.position);
                    // stand high in the stall's front corner by the gate, looking down at the bedding and the outer wall
                    float sx = Mathf.Sign(lp.x);
                    Vector3 eye = new Vector3(lp.x - sx * 1.1f, 2.3f, lp.z - 1.3f), look = new Vector3(lp.x + sx * 0.7f, 0.3f, lp.z + 0.4f);
                    cam.transform.position = barn.TransformPoint(eye);
                    cam.transform.LookAt(barn.TransformPoint(look));
                    render(cam, Path.Combine(dir, "ranch-stall-care-before.png"));
                    if (gear.stallMuck != null && gear.stallMuck[0] != null) gear.stallMuck[0].SetActive(true);
                    if (gear.stallUnits != null && gear.stallUnits[0] != null) gear.stallUnits[0].SetActive(true);
                    render(cam, Path.Combine(dir, "ranch-stall-care-after.png"));
                    if (gear.stallMuck != null && gear.stallMuck[0] != null) gear.stallMuck[0].SetActive(false);
                    if (gear.stallUnits != null && gear.stallUnits[0] != null) gear.stallUnits[0].SetActive(false);
                }
                cam.fieldOfView = 60f;
                if (gear.barrowLoad != null) gear.barrowLoad.gameObject.SetActive(true);
                if (gear.heap != null && gear.barrow != null)
                {
                    Vector3 mid = (gear.heap.position + gear.barrow.position) / 2f;
                    Vector3 away = (mid - barn.position);
                    away.y = 0f;
                    cam.transform.position = mid + away.normalized * 5.5f + Vector3.up * 2.2f;
                    cam.transform.LookAt(mid + Vector3.up * 0.4f);
                    render(cam, Path.Combine(dir, "ranch-barrow-heap.png"));
                }
                if (gear.barrowLoad != null) gear.barrowLoad.gameObject.SetActive(false);
                MartingaleShots(dir, render, cam);
                TackShots(dir, render, cam);
            }
            finally
            {
                cam.fieldOfView = fov;
                cam.transform.SetPositionAndRotation(keepPos, keepRot);
            }
        }

        static void MartingaleShots(string dir, Action<Camera, string> render, Camera cam)
        {
            foreach (var h in UnityEngine.Object.FindObjectsByType<RanchHorse>(FindObjectsSortMode.None))
            {
                if (h == null || h.wild) continue;
                Transform mart = null;
                foreach (var t in h.GetComponentsInChildren<Transform>(true)) if (t.name == "Martingale") { mart = t; break; }
                if (mart == null) continue;
                var f = h.transform.forward;
                var r = h.transform.right;
                Vector3 chest = h.transform.position + Vector3.up * 1.1f + f * 0.7f;
                foreach (var (name, eye) in new[] { ("front", chest + f * 1.6f + r * 1.0f + Vector3.up * 0.2f), ("side", chest + r * 2.2f - f * 0.3f + Vector3.up * 0.1f) })
                {
                    cam.transform.position = eye;
                    cam.transform.LookAt(chest);
                    mart.gameObject.SetActive(false);
                    render(cam, Path.Combine(dir, $"ranch-martingale-{name}-before.png"));
                    mart.gameObject.SetActive(true);
                    render(cam, Path.Combine(dir, $"ranch-martingale-{name}-after.png"));
                    mart.gameObject.SetActive(false);
                }
                return;
            }
        }

        /// <summary>Tack from Gary's (B267) on the first ranch horse and on one wild horse of another breed: the
        /// Western saddle and bridle (before), then the English saddle with each pad and the English bridle, and the
        /// rope halter alone (after).</summary>
        static void TackShots(string dir, Action<Camera, string> render, Camera cam)
        {
            RanchHorse home = null, other = null;
            foreach (var h in UnityEngine.Object.FindObjectsByType<RanchHorse>(FindObjectsSortMode.None))
            {
                if (h == null || Find(h, "Tack_SaddleEnglish") == null) continue;
                if (!h.wild && home == null) home = h;
                else if (h.wild && other == null && h.name.IndexOf("Paint", StringComparison.OrdinalIgnoreCase) < 0) other = h;
            }
            int n = 0;
            foreach (var h in new[] { home, other })
            {
                if (h == null) continue;
                string tag = n++ == 0 ? "ranch" : "breed";
                var kids = h.GetComponentsInChildren<Transform>(true);
                var all = new List<GameObject>();
                var keep = new Dictionary<GameObject, bool>();
                GameObject westSaddle = null, westBridle = null;
                int b1 = 0, b2 = 0;
                foreach (var r in h.GetComponentsInChildren<Renderer>(true))
                {
                    var go = r.gameObject;
                    string nm = go.name;
                    bool tackMats = r.sharedMaterials.Length > 0 && r.sharedMaterials.All(m => m != null && m.name.ToLowerInvariant().Contains("tack") && !m.name.ToLowerInvariant().Contains("shoe"));
                    if (!tackMats) continue;
                    keep[go] = go.activeSelf;
                    all.Add(go);
                    if (nm.StartsWith("Tack_") || nm == "Martingale") continue;
                    var smr = r as SkinnedMeshRenderer;
                    int v = smr != null && smr.sharedMesh != null ? smr.sharedMesh.vertexCount : 0;
                    if (v > b1) { westBridle = westSaddle; b2 = b1; westSaddle = go; b1 = v; }
                    else if (v > b2) { westBridle = go; b2 = v; }
                }
                void Wear(params GameObject[] on) { foreach (var g in all) g.SetActive(on.Contains(g)); }
                var f = h.transform.forward;
                var rt = h.transform.right;
                Vector3 back = h.transform.position + Vector3.up * 1.25f + f * 0.25f;
                Vector3 head = h.transform.position + Vector3.up * 1.35f + f * 1.05f;
                var shots = new[] { ("side", back + rt * 2.4f + Vector3.up * 0.15f, back), ("quarter", back + rt * 1.7f - f * 1.4f + Vector3.up * 0.6f, back),
                                    ("head", head + rt * 1.3f + f * 0.6f, head) };
                try
                {
                    foreach (var (name, eye, look) in shots)
                    {
                        cam.transform.position = eye;
                        cam.transform.LookAt(look);
                        Wear(westSaddle, westBridle, Find(h, "Tack_Blanket"));
                        render(cam, Path.Combine(dir, $"{tag}-tack-{name}-western.png"));
                        Wear(Find(h, "Tack_SaddleEnglish"), Find(h, "Tack_Pad_white"), Find(h, "Tack_BridleEnglish"), Find(h, "Tack_BridleEnglishBands"), Find(h, "Tack_BootsEnglish"));
                        render(cam, Path.Combine(dir, $"{tag}-tack-{name}-english.png"));
                        if (name == "side")
                        {
                            Wear(Find(h, "Tack_SaddleEnglish"), Find(h, "Tack_Pad_navy"), Find(h, "Tack_BridleEnglish"), Find(h, "Tack_BridleEnglishBands"), Find(h, "Tack_BootsEnglish"));
                            render(cam, Path.Combine(dir, $"{tag}-tack-side-english-navy.png"));
                        }
                        if (name == "head")
                        {
                            Wear(Find(h, "Tack_Halter"));
                            render(cam, Path.Combine(dir, $"{tag}-tack-head-halter.png"));
                        }
                    }
                    if (tag == "ranch") MotionShots(dir, render, cam, h, style => Wear(style == "western"
                        ? new[] { westSaddle, westBridle, Find(h, "Tack_Blanket") }
                        : new[] { Find(h, "Tack_SaddleEnglish"), Find(h, "Tack_Pad_white"), Find(h, "Tack_BridleEnglish"), Find(h, "Tack_BridleEnglishBands"), Find(h, "Tack_BootsEnglish") }));
                }
                finally { foreach (var kv in keep) kv.Key.SetActive(kv.Value); }
            }
        }

        /// <summary>Both tack sets while the horse moves (B1316): two moments each of the trot, canter and gallop, close
        /// enough to see a pad or strap sink into the coat. ranch-tack-motion-gait-1|2-western|english.</summary>
        static void MotionShots(string dir, Action<Camera, string> render, Camera cam, RanchHorse h, Action<string> wear)
        {
            var anim = h.GetComponentInChildren<Animator>();
            if (anim == null || h.gaitSpeeds == null || h.gaitSpeeds.Length < 5) return;
            foreach (var smr in h.GetComponentsInChildren<SkinnedMeshRenderer>(true)) smr.forceMatrixRecalculationPerRender = true;
            Transform t = h.transform;
            try
            {
                foreach (var (gait, index) in new[] { ("trot", 2), ("canter", 3), ("gallop", 4) })
                    foreach (var (moment, at) in new[] { ("1", 0.40f), ("2", 0.62f) })
                    {
                        anim.Rebind();
                        anim.SetFloat("Speed", h.gaitSpeeds[index]);
                        anim.Update(0f);
                        anim.Update(at);
                        cam.transform.position = t.position + t.right * 3.4f + Vector3.up * 1.7f + t.forward * 0.3f;
                        cam.transform.LookAt(t.position + Vector3.up * 1.2f + t.forward * 0.25f);
                        foreach (var style in new[] { "western", "english" })
                        {
                            wear(style);
                            render(cam, Path.Combine(dir, $"ranch-tack-motion-{gait}-{moment}-{style}.png"));
                        }
                    }
            }
            catch (Exception e) { Debug.LogWarning("[Backlog] tack motion stills failed: " + e.Message); }
            finally { anim.Rebind(); anim.Update(0f); }
        }

        static GameObject Find(RanchHorse h, string name)
        {
            foreach (var t in h.GetComponentsInChildren<Transform>(true)) if (t.name == name) return t.gameObject;
            return null;
        }
    }
}
