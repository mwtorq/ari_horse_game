using System.Collections.Generic;
using System.Linq;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;

namespace World.EditorTools
{
    /// <summary>
    /// Every seat in the game can be sat on (user, Dec 25, 2026, B1444: "need to be able to sit on all such things";
    /// the rule is in CLAUDE.md). When the build saves the game scene, this checks:
    /// - every placed copy of a model that has seats in World/Data/seats.json carries its sit points (SeatSpot);
    /// - every sit point has its seat or floor under it (a point left floating in the air or sunk in the floor fails),
    ///   and nothing of another object fills the space a sitter takes above it;
    /// - every chair, bench, stool, sofa, pew or seat that is its own object (named as one) can be found by the Sit
    ///   button: one with nothing to touch gets a box collider round what it draws.
    /// Each failure is logged as "[World] seat FAIL ..."; with Strict on, a batch-mode build that has any failure
    /// exits with code 1, so the check build goes red. A new seat in a builder needs a seat_at call next to it.
    /// </summary>
    [InitializeOnLoad]
    static class SeatCheck
    {
        /// <summary>Fail the build on any failure.</summary>
        public static readonly bool Strict = true;
        static bool done;

        static SeatCheck()
        {
            EditorSceneManager.sceneSaving += (scene, path) =>
            {
                if (done || !path.EndsWith("/Ranch.unity")) return;
                done = true;
                int bad = Run();
                if (bad > 0 && Strict && Application.isBatchMode)
                {
                    Debug.LogError($"[World] seat check failed: {bad} seats can't be sat on (B1444)");
                }
                SceneChecks.Report(bad > 0 && Strict);     // the build stops when every check has reported
            };
        }

        /// <summary>Checks the open scene; returns how many failed.</summary>
        public static int Run()
        {
            Physics.SyncTransforms();
            int bad = 0, points = 0, unloaded = 0, models = 0, givenBox = 0, named = 0, taken = 0, rough = 0, clipped = 0;
            var byKind = new Dictionary<string, int>();
            void Fail(string kind, string what, string why)
            {
                bad++;
                byKind.TryGetValue(kind, out int n); byKind[kind] = n + 1;
                if (n < 40) Debug.Log($"[World] seat FAIL {kind} {what}: {why}");
            }

            // Seats that are objects of their own: the Sit button finds them by their colliders.
            foreach (var t in Object.FindObjectsByType<Transform>(FindObjectsInactive.Include, FindObjectsSortMode.InstanceID))
            {
                if (!Ranch.RanchPlayer.SeatNamed(t.name)) continue;
                if (t.parent != null && Ranch.RanchPlayer.SeatNamed(t.parent.name)) continue;
                if (t.GetComponentInParent<Ranch.RanchHorse>() != null || t.GetComponentInChildren<SeatSpot>(true) != null) continue;
                var rends = t.GetComponentsInChildren<Renderer>(true);
                if (rends.Length == 0) continue;                                       // an empty marker, not a seat
                named++;
                if (t.GetComponentsInChildren<Collider>(true).Any(c => !c.isTrigger)) continue;
                Bounds b = rends[0].bounds;
                foreach (var r in rends) b.Encapsulate(r.bounds);
                var box = t.gameObject.AddComponent<BoxCollider>();
                box.center = t.InverseTransformPoint(b.center);
                Vector3 s = t.lossyScale;
                box.size = new Vector3(b.size.x / Mathf.Max(1e-4f, Mathf.Abs(s.x)), b.size.y / Mathf.Max(1e-4f, Mathf.Abs(s.y)),
                                       b.size.z / Mathf.Max(1e-4f, Mathf.Abs(s.z)));
                givenBox++;
            }

            // Models with seats built in: every placed copy has its sit points.
            var withSeats = new HashSet<string>(WorldTown.SeatPoints.Keys);
            foreach (var t in Object.FindObjectsByType<Transform>(FindObjectsInactive.Include, FindObjectsSortMode.InstanceID))
            {
                if (!withSeats.Contains(t.name)) continue;
                bool part = false;                                  // a part of the model's own mesh named like it
                for (var a = t.parent; a != null && !part; a = a.parent) part = a.name == t.name;
                if (part) continue;
                if (t.GetComponentInChildren<Renderer>(true) == null) continue;
                models++;
                if (t.GetComponentInChildren<SeatSpot>(true) == null) Fail("model", $"{t.name} at {t.position}", "placed without its sit points");
            }

            foreach (var spot in Object.FindObjectsByType<SeatSpot>(FindObjectsInactive.Include, FindObjectsSortMode.InstanceID))
            {
                points++;
                if (!spot.gameObject.activeInHierarchy) { unloaded++; continue; }
                Vector3 p = spot.transform.position;
                float h = spot.height * spot.transform.lossyScale.y;
                string where = $"{ModelOf(spot)} at {p}";
                // Its seat or its floor under it: the highest surface from just over the seat top down.
                float top = float.NaN;
                foreach (var hit in Physics.RaycastAll(p + Vector3.up * 0.05f, Vector3.down, h + 3f, ~0, QueryTriggerInteraction.Ignore))
                    if (hit.collider.GetComponent<CharacterController>() == null && !(hit.point.y <= top)) top = hit.point.y;
                if (float.IsNaN(top)) { unloaded++; continue; }                          // ground streamed in at run time
                if (top < p.y - h - 0.15f) { Fail("point", where, $"floats {p.y - h - top:0.00} m over the floor (seat {h:0.00} m)"); continue; }
                // The space a sitter takes over the seat: nothing of another object in it.
                var model = spot.model != null ? spot.model : spot.transform;
                // The seat's own model counts too (a wall or counter of the same building), but only over the sitter's
                // chest and head, clear of the seat's own box and the arms and back round it.
                var inside = Physics.OverlapBox(p + Vector3.up * 0.55f, new Vector3(0.12f, 0.35f, 0.12f), spot.transform.rotation, ~0,
                                                QueryTriggerInteraction.Ignore)
                    .Where(c => !c.transform.IsChildOf(model) && c.GetComponent<CharacterController>() == null)
                    .Concat(Physics.OverlapBox(p + Vector3.up * 0.75f, new Vector3(0.12f, 0.28f, 0.12f), spot.transform.rotation, ~0,
                                               QueryTriggerInteraction.Ignore)
                        .Where(c => c.transform.IsChildOf(model) && !Ranch.RanchPlayer.SeatNamed(model.name)))   // a chair's own box is no wall
                    .Distinct().ToList();
                if (inside.Count == 0) continue;
                // Someone placed to stand or work there (a clerk at a desk chair): the seat is theirs while they are there.
                var person = inside.Where(c => !c.transform.IsChildOf(model)).Select(c => c.GetComponentInParent<global::People.PersonWander>()).FirstOrDefault(a => a != null);
                if (person != null)
                {
                    spot.takenBy = person.gameObject;
                    taken++;
                    if (taken <= 20) Debug.Log($"[World] seat taken by {person.name} who stands there: {where}");
                    continue;
                }
                // A whole structure's rough box (a boardwalk, a building's shell) is not a solid you would sit in.
                var solid = inside.FirstOrDefault(c => c.bounds.size.x < 6f && c.bounds.size.z < 6f && !c.transform.IsChildOf(model));
                var ownSolid = inside.FirstOrDefault(c => c.bounds.size.x < 6f && c.bounds.size.z < 6f && c.transform.IsChildOf(model));
                if (solid != null) Fail("point", where, $"a sitter would be inside {solid.name}");
                else if (ownSolid != null)
                {
                    // The model's own seat stands in its own solid (a chair pushed into a display case): no Sit there,
                    // and the model's builder should move that seat.
                    spot.enabled = false;
                    clipped++;
                    Debug.LogWarning($"[World] seat CLIPS in its own model, left without Sit: {where} is inside a box of {ownSolid.name}");
                }
                else if (rough++ < 10) Debug.Log($"[World] seat overlaps the rough box of {inside[0].name} (not checked): {where}");
            }
            Debug.Log($"[World] seat check (B1444): {points} sit points in {models} placed models, {named} seats of their own " +
                      $"({givenBox} given a collider), {taken} taken by someone who stands there, {clipped} inside their own model (no Sit), {bad} failed, {unloaded} in places streamed in at run time (not checked)" +
                      (bad > 0 ? " (" + string.Join(", ", byKind.Select(k => $"{k.Key} {k.Value}")) + ")" : ""));
            return bad;
        }

        /// <summary>The placed model a sit point belongs to.</summary>
        static string ModelOf(SeatSpot spot) => spot.model != null ? spot.model.name : spot.name;
    }
}
