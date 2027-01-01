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
            // The ring is at x 38, z 8 (Blender -38, -8). B1942: the side stands look across the hall, so their nods turn with them.
            var crowd = SeatWatchers(inst, "SaleCrowd", "a", "Sale Watchers", new Vector3(38f, 1f, 8f), 60f,
                p => Mathf.Abs(p.x - 38f) < 10f ? 0f : p.x > 38f ? 90f : -90f);
            if (crowd == null) return;
            // Everyone is in the hall, at a sitter's height over one of the six rows, and the model came in the right size.
            int lost = crowd.heads.Count(h => h.localPosition.y < 0.9f || h.localPosition.y > 4.2f || h.localPosition.x < 20f || h.localPosition.x > 56f
                || h.localPosition.z < -4f || h.localPosition.z > 22f || Mathf.Abs(h.localScale.x - 1f) > 0.1f);
            if (crowd.heads.Length < 30 || lost > 0) Debug.LogError($"[World] sale crowd FAIL: {crowd.heads.Length} people, {lost} of them out of place");
            else Debug.Log($"[World] sale crowd: {crowd.heads.Length} people in the stands");
        }

        /// <summary>B1984: people on the benches of the open stands at the Polo Field and the Rodeo Grounds, from
        /// StandCrowd.fbx (Tools/world/make_stand_crowd.py), by day and only when you are near. Two different crowds, so
        /// the two stands side by side at the rodeo do not hold the same people. They look out over the field (+z).
        /// Called before AddColliders, which gives their seats to them (TakeSeats).</summary>
        static void AddStandCrowd(GameObject inst, Prop stand, IEnumerable<Prop> props)
        {
            bool By(string model, float r) => props.Any(o => o.m == model && (o.x - stand.x) * (o.x - stand.x) + (o.z - stand.z) * (o.z - stand.z) < r * r);
            bool second = props.Any(o => o.m == "Grandstand" && o.x < stand.x - 1f && Mathf.Abs(o.x - stand.x) + Mathf.Abs(o.z - stand.z) < 60f);
            if (!By("PoloGoal", 160f) && !By("Barrel", 70f)) return;
            var crowd = SeatWatchers(inst, "StandCrowd", second ? "b" : "a", "Stand Watchers", new Vector3(0f, 1f, -2.7f), 110f, p => 180f);
            if (crowd == null) return;
            int lost = crowd.heads.Count(h => h.localPosition.y < 0.9f || h.localPosition.y > 3.8f || Mathf.Abs(h.localPosition.x) > 7f
                || h.localPosition.z < -5f || h.localPosition.z > -0.5f || Mathf.Abs(h.localScale.x - 1f) > 0.1f);
            if (crowd.heads.Length < 12 || lost > 0) Debug.LogError($"[World] stand crowd FAIL: {crowd.heads.Length} people at ({stand.x:0}, {stand.z:0}), {lost} of them out of place");
            else Debug.Log($"[World] stand crowd: {crowd.heads.Length} people on the benches at ({stand.x:0}, {stand.z:0})");
        }

        /// <summary>One crowd of a watchers' model ("Crowd_a_0" and "Head_a_0_07" for crowd a), in its building's own
        /// space and off until SaleCrowd shows it: by day, with you within near meters of middle.</summary>
        static CinemaCrowd SeatWatchers(GameObject inst, string file, string letter, string title, Vector3 middle, float near, Func<Vector3, float> facing)
        {
            var proto = PrefabFor(file);
            if (proto == null) { Debug.LogError($"[World] sale crowd FAIL: no {file} model"); return null; }
            var root = new GameObject(title);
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
                if (name.Length < 3 || name[1] != letter || !int.TryParse(name[2].Split('.')[0], out int g) || g < 0 || g > 1) continue;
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
            crowd.facing = heads.Select(h => facing(h.localPosition)).ToArray();
            var watch = new GameObject("Watching Hours");
            watch.transform.SetParent(inst.transform, false);
            watch.transform.localPosition = middle;
            var hours = watch.AddComponent<SaleCrowd>();
            hours.crowd = crowd;
            hours.near = near;
            root.SetActive(false);
            return crowd;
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
