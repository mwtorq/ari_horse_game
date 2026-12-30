using System;
using System.Collections.Generic;
using System.Linq;
using UnityEditor;
using UnityEngine;

namespace World.EditorTools
{
    public static partial class WorldTown
    {
        /// <summary>B1806 (user, Dec 27, 2026: "there need to be people sitting in the theatre when watching movies at
        /// Majestic Cinema"): the audience of one hall from CinemaCrowd.fbx (Tools/world/make_moviegoers.py), whose parts are
        /// already in their chairs in the cinema's own space: Crowd_a_0 is the bodies of a group, Head_a_0_07 a head.
        /// It is off until the hall's CinemaScreen shows it. No shadows; each sitter gets a box, so nobody walks through them.</summary>
        static void AddMoviegoers(GameObject inst, string model, CinemaScreen screen, char hall)
        {
            if (model != "LM_Cinema") return;
            var proto = PrefabFor("CinemaCrowd");
            if (proto == null) { Debug.LogError("[World] cinema audience FAIL: no CinemaCrowd model"); return; }
            var root = new GameObject("Moviegoers " + char.ToUpperInvariant(hall));
            root.transform.SetParent(inst.transform, false);
            var crowd = root.AddComponent<CinemaCrowd>();
            var groups = new GameObject[2];
            for (int g = 0; g < 2; g++)
            {
                groups[g] = new GameObject("Group " + g);
                groups[g].transform.SetParent(root.transform, false);
            }
            var heads = new List<Transform>();
            var frame = proto.transform.worldToLocalMatrix;
            foreach (var r in proto.GetComponentsInChildren<MeshRenderer>(true))
            {
                var name = r.name.Split('_');                                // Crowd_a_0 or Head_a_0_07
                if (name.Length < 3 || name[1] != hall.ToString() || !int.TryParse(name[2].Split('.')[0], out int g) || g < 0 || g > 1) continue;
                var go = UnityEngine.Object.Instantiate(r.gameObject, groups[g].transform);
                go.name = r.name;
                var at = frame * r.transform.localToWorldMatrix;
                go.transform.localPosition = at.GetColumn(3);
                go.transform.localRotation = at.rotation;
                go.transform.localScale = at.lossyScale;
                go.layer = 2;                                                // no ray or camera meets them
                var draw = go.GetComponent<MeshRenderer>();
                draw.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                draw.lightProbeUsage = UnityEngine.Rendering.LightProbeUsage.Off;
                draw.reflectionProbeUsage = UnityEngine.Rendering.ReflectionProbeUsage.Off;
                if (name[0] != "Head") continue;
                heads.Add(go.transform);
                // From the back of the chair to the toes.
                var box = groups[g].AddComponent<BoxCollider>();
                var p = go.transform.localPosition;
                box.center = new Vector3(p.x, 0.62f, p.z - 0.2f);
                box.size = new Vector3(0.46f, 1.24f, 0.8f);
            }
            foreach (var g in groups) g.layer = 2;
            crowd.groups = groups;
            crowd.heads = heads.ToArray();
            screen.crowd = crowd;
            root.SetActive(false);
            // The model came in the right size and the right way round: every head in its hall, at a sitter's height.
            int lost = heads.Count(h => h.localPosition.y < 0.85f || h.localPosition.y > 1.4f || h.localPosition.x < screen.hallMin.x || h.localPosition.x > screen.hallMax.x
                || h.localPosition.z < screen.hallMin.y || h.localPosition.z > screen.hallMax.y || Mathf.Abs(h.localScale.x - 1f) > 0.1f);
            if (heads.Count < 30 || lost > 0) Debug.LogError($"[World] cinema audience FAIL: hall {hall} has {heads.Count} people, {lost} of them out of place");
        }

        /// <summary>B1388: the people watching the sale from the stands of the City Horse Market's sale hall, from
        /// SaleCrowd.fbx (Tools/world/make_sale_crowd.py), already on the plank seats in the market's own space. The
        /// same parts and the same CinemaCrowd as the cinema's audience; World.SaleCrowd shows them in sale hours.
        /// Off until then, as in the cinema. No shadows; each sitter gets a box, so nobody walks through them.</summary>
        static void AddSaleCrowd(GameObject inst, string model)
        {
            if (model != "LM_HorseMarket") return;
            var proto = PrefabFor("SaleCrowd");
            if (proto == null) { Debug.LogError("[World] sale crowd FAIL: no SaleCrowd model"); return; }
            var root = new GameObject("Sale Watchers");
            root.transform.SetParent(inst.transform, false);
            var crowd = root.AddComponent<CinemaCrowd>();
            var groups = new GameObject[2];
            for (int g = 0; g < 2; g++)
            {
                groups[g] = new GameObject("Group " + g);
                groups[g].transform.SetParent(root.transform, false);
                groups[g].layer = 2;
            }
            var heads = new List<Transform>();
            var frame = proto.transform.worldToLocalMatrix;
            foreach (var r in proto.GetComponentsInChildren<MeshRenderer>(true))
            {
                var name = r.name.Split('_');                                // Crowd_a_0 or Head_a_0_07
                if (name.Length < 3 || !int.TryParse(name[2].Split('.')[0], out int g) || g < 0 || g > 1) continue;
                var go = UnityEngine.Object.Instantiate(r.gameObject, groups[g].transform);
                go.name = r.name;
                var at = frame * r.transform.localToWorldMatrix;
                go.transform.localPosition = at.GetColumn(3);
                go.transform.localRotation = at.rotation;
                go.transform.localScale = at.lossyScale;
                go.layer = 2;                                                // no ray or camera meets them
                var draw = go.GetComponent<MeshRenderer>();
                draw.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
                draw.lightProbeUsage = UnityEngine.Rendering.LightProbeUsage.Off;
                draw.reflectionProbeUsage = UnityEngine.Rendering.ReflectionProbeUsage.Off;
                if (name[0] != "Head") continue;
                heads.Add(go.transform);
                // They look every way round the ring, so the box is square: from the seat to the top of the head.
                var box = groups[g].AddComponent<BoxCollider>();
                var p = go.transform.localPosition;
                box.center = new Vector3(p.x, p.y - 0.2f, p.z);
                box.size = new Vector3(0.5f, 1.0f, 0.5f);
            }
            crowd.groups = groups;
            crowd.heads = heads.ToArray();
            // B1390: the side stands look across the hall (the ring is at x 38), so their nods turn with them
            crowd.facing = heads.Select(h => Mathf.Abs(h.localPosition.x - 38f) < 10f ? 0f : h.localPosition.x > 38f ? 90f : -90f).ToArray();
            var watch = new GameObject("Sale Hours");
            watch.transform.SetParent(inst.transform, false);
            watch.transform.localPosition = new Vector3(38f, 1f, 8f);       // the auction ring (Blender -38, -8)
            watch.AddComponent<SaleCrowd>().crowd = crowd;
            root.SetActive(false);
            // Everyone is in the hall, at a sitter's height over one of the six rows, and the model came in the right size.
            int lost = heads.Count(h => h.localPosition.y < 0.9f || h.localPosition.y > 4.2f || h.localPosition.x < 20f || h.localPosition.x > 56f
                || h.localPosition.z < -4f || h.localPosition.z > 22f || Mathf.Abs(h.localScale.x - 1f) > 0.1f);
            if (heads.Count < 30 || lost > 0) Debug.LogError($"[World] sale crowd FAIL: {heads.Count} people, {lost} of them out of place");
            else Debug.Log($"[World] sale crowd: {heads.Count} people in the stands");
        }

        /// <summary>A chair with someone in it is theirs while they are there.</summary>
        static void TakeSeats(GameObject inst)
        {
            foreach (var crowd in inst.GetComponentsInChildren<CinemaCrowd>(true))
            {
                int taken = 0;
                var spots = inst.GetComponentsInChildren<SeatSpot>(true);
                foreach (var h in crowd.heads)
                {
                    Vector3 p = h.position;
                    SeatSpot best = null;
                    float near = 0.27f;                                      // the chairs are 0.55 m apart
                    foreach (var s in spots)
                    {
                        var q = s.transform.position;
                        float d = new Vector2(q.x - p.x, q.z - p.z).magnitude;
                        if (d < near) { near = d; best = s; }
                    }
                    if (best == null || best.takenBy != null) continue;
                    best.takenBy = h.parent.gameObject;
                    taken++;
                }
                string line = $"{crowd.name}: {crowd.heads.Length} people, {taken} chairs taken of {spots.Length} in the building";
                if (taken == crowd.heads.Length) Debug.Log("[World] cinema audience: " + line);
                else Debug.LogError("[World] cinema audience FAIL: " + line);
            }
        }
    }
}
