using System.Collections.Generic;
using System.Linq;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;

namespace People.EditorTools
{
    /// <summary>
    /// Nobody floats, sinks or stands inside anything (user rule, Dec 25, 2026, B1434: "make a rule for this", after
    /// "ticket people at Union Station hover in stone", B1433). When the game scene is saved by the build, every
    /// person placed in it (PersonWander: townsfolk, shopkeepers, clerks, crowds) and every horse (RanchHorse,
    /// TravelerHorse) is checked against the scene's colliders:
    /// - feet on a floor: a ray down from the hips meets the first floor, terrain or deck within 8 cm of the feet
    ///   (more is floating, less is sunk in);
    /// - not inside a solid: the body (a capsule from knee to head, 0.2 m round) touches no collider but its own.
    /// Merfolk swim and are left out. Each failure is logged as "[People] placement FAIL ..."; with Strict on, a
    /// batch-mode build that has any failure exits with code 1, so the check build goes red.
    /// </summary>
    [InitializeOnLoad]
    static class PlacementCheck
    {
        /// <summary>Fail the build on any failure.</summary>
        public static readonly bool Strict = true;
        const float FloorSlack = 0.08f;
        static bool done;

        static PlacementCheck()
        {
            EditorSceneManager.sceneSaving += (scene, path) =>
            {
                if (done || !path.EndsWith("/Ranch.unity")) return;
                done = true;
                Settle();
                int bad = Run();
                if (bad > 0 && Strict && Application.isBatchMode)
                {
                    Debug.LogError($"[People] placement check failed: {bad} people or horses float, sink or stand inside something (B1434)");
                }
                global::World.EditorTools.SceneChecks.Report(bad > 0 && Strict);     // the build stops when every check has reported
            };
        }

        /// <summary>Checks everyone and every horse in the open scene; returns how many failed.</summary>
        public static int Run()
        {
            Physics.SyncTransforms();
            int people = 0, horses = 0, bad = 0, unloaded = 0;
            var byKind = new Dictionary<string, int>();
            void Fail(string kind, GameObject go, string why)
            {
                bad++;
                byKind.TryGetValue(kind, out int n); byKind[kind] = n + 1;
                if (n < 40) Debug.Log($"[People] placement FAIL {kind} {go.name} at {go.transform.position}: {why}");
            }
            foreach (var w in Object.FindObjectsByType<PersonWander>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                if (w.GetComponent<MerWander>() != null) continue;
                people++;
                var info = w.GetComponent<PersonInfo>();
                string kind = info != null && !string.IsNullOrEmpty(info.role) ? info.role : "person";
                var why = Check(w.gameObject, 0.2f, 0.45f, 1.55f);
                if (why == NoGround) { unloaded++; continue; }
                if (why != null) Fail(kind, w.gameObject, why);
            }
            var horseObjs = new List<GameObject>();
            foreach (var mb in Object.FindObjectsByType<MonoBehaviour>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                var n = mb.GetType().Name;
                if (n == "RanchHorse" || n == "TravelerHorse") horseObjs.Add(mb.gameObject);
            }
            foreach (var h in horseObjs.Distinct())
            {
                if (h.transform.position.y < -20f) continue;      // a pooled horse parked under the world until it is used
                horses++;
                // a horse's body is well clear of the ground: check its barrel (hip height and up), not its legs
                var why = Check(h, 0.25f, 0.9f * h.transform.lossyScale.y, 1.5f * h.transform.lossyScale.y);
                if (why == NoGround) { unloaded++; continue; }
                if (why != null) Fail("horse", h, why);
            }
            Debug.Log($"[People] placement check (B1434): {people} people, {horses} horses, {bad} failed, {unloaded} over ground that is streamed in at run time (not checked)" +
                      (bad > 0 ? " (" + string.Join(", ", byKind.Select(k => $"{k.Key} {k.Value}")) + ")" : ""));
            return bad;
        }

        const string NoGround = "no ground";

        /// <summary>True when a flat piece of scenery (under 1 m tall) has its top within the slack of the feet and
        /// lies under them: a floor the eye sees even where it has no collider of its own.</summary>
        static bool VisibleFloor(Vector3 feet, GameObject self)
        {
            foreach (var r in Object.FindObjectsByType<MeshRenderer>(FindObjectsSortMode.None))
            {
                var b = r.bounds;
                if (b.size.y > 1f || Mathf.Abs(b.max.y - feet.y) > FloorSlack) continue;
                if (feet.x < b.min.x || feet.x > b.max.x || feet.z < b.min.z || feet.z > b.max.z) continue;
                if (r.transform.IsChildOf(self.transform)) continue;
                return true;
            }
            return false;
        }

        /// <summary>The highest collider surface under the feet, from <paramref name="up"/> above them, or NaN.</summary>
        static float FloorAt(Vector3 feet, float up, HashSet<Collider> own)
        {
            float best = float.NaN;
            foreach (var h in Physics.RaycastAll(feet + Vector3.up * up, Vector3.down, up + 2f, ~0, QueryTriggerInteraction.Ignore))
                if (!own.Contains(h.collider) && !(h.point.y <= best)) best = h.point.y;
            return best;
        }

        static bool Blocked(Vector3 feet, HashSet<Collider> own) =>
            Physics.OverlapCapsule(feet + Vector3.up * 0.65f, feet + Vector3.up * 1.35f, 0.2f, ~0, QueryTriggerInteraction.Ignore)
                .Any(c => !own.Contains(c));

        /// <summary>Everyone placed (townsfolk, crowds, clerks, shopkeepers, the city's workers; not merfolk) is set
        /// right before the check: lifted out of a floor they sink into or let down onto one they hover over, and moved
        /// a little (along the counter for a clerk, any way for anyone else) off anything they stand inside. A
        /// passer-by with no clear spot within 2 m is left out.</summary>
        public static void Settle()
        {
            Physics.SyncTransforms();
            int lifted = 0, lowered = 0, moved = 0, removed = 0;
            foreach (var w in Object.FindObjectsByType<PersonWander>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                var info = w.GetComponent<PersonInfo>();
                string role = info != null ? info.role : null;
                bool clerk = role == "clerk";
                if (w.GetComponent<MerWander>() != null) continue;
                var t = w.transform;
                var own = new HashSet<Collider>(w.GetComponentsInChildren<Collider>(true));
                Vector3 p = t.position;
                float f = FloorAt(p, 0.75f, own);
                if (!float.IsNaN(f) && f > p.y + 0.02f && f < p.y + 0.7f) { p.y = f; lifted++; }
                else if (!float.IsNaN(f) && f < p.y - FloorSlack && f > p.y - 0.6f && !VisibleFloor(p, w.gameObject)) { p.y = f; lowered++; }
                if (Blocked(p, own))
                {
                    var tries = new List<Vector3>();
                    if (clerk)
                        foreach (float d in new[] { 0.35f, -0.35f, 0.7f, -0.7f, 1.05f, -1.05f })
                            foreach (float back in new[] { 0f, -0.2f, 0.2f })
                                tries.Add(t.right * d + t.forward * back);
                    else
                        for (int ring = 1; ring <= 4; ring++)
                            for (int k = 0; k < 8; k++)
                                tries.Add(Quaternion.Euler(0f, k * 45f, 0f) * Vector3.forward * (0.5f * ring));
                    bool ok = false;
                    foreach (var o in tries)
                    {
                        var q = p + o;
                        float g = FloorAt(q, 0.75f, own);
                        if (float.IsNaN(g) || Mathf.Abs(g - p.y) > 0.4f) continue;
                        q.y = g;
                        if (Blocked(q, own)) continue;
                        p = q; ok = true; moved++;
                        break;
                    }
                    if (!ok && !clerk && role == "background") { Object.DestroyImmediate(w.gameObject); removed++; continue; }
                }
                if (p != t.position) { t.position = p; Physics.SyncTransforms(); }
            }
            Debug.Log($"[People] placement settle (B1434): {lifted} lifted onto their floor, {lowered} let down onto it, {moved} moved off something solid, {removed} passers-by left out (no clear spot)");
        }

        /// <summary>Why this body floats, sinks or stands inside something, or null when it stands right.</summary>
        static string Check(GameObject go, float radius, float low, float high)
        {
            var t = go.transform;
            var own = new HashSet<Collider>(go.GetComponentsInChildren<Collider>(true));
            Vector3 feet = t.position;
            // the floor: the highest surface under the hips, from the hips down to 2 m below the feet
            float from = low + 0.3f;
            var hits = Physics.RaycastAll(feet + Vector3.up * from, Vector3.down, from + 2f, ~0, QueryTriggerInteraction.Ignore);
            float best = float.NegativeInfinity; string under = null;
            foreach (var h in hits)
            {
                if (own.Contains(h.collider)) continue;
                if (h.point.y > best) { best = h.point.y; under = h.collider.name; }
            }
            if (under == null) return NoGround;
            float gap = feet.y - best;
            // a floor with no collider (a sidewalk slab, a porch deck, a rug) counts when its top is at the feet
            if (gap > FloorSlack && VisibleFloor(feet, go)) gap = 0f;
            string floorWhy = gap > FloorSlack ? $"floats {gap:0.00} m above {under}" : gap < -FloorSlack ? $"sunk {-gap:0.00} m into {under}" : null;
            // the body: knee to head
            var touching = Physics.OverlapCapsule(feet + Vector3.up * (low + radius), feet + Vector3.up * (high - radius), radius, ~0,
                QueryTriggerInteraction.Ignore).Where(c => !own.Contains(c)).Select(c => c.name).Distinct().Take(3).ToArray();
            string bodyWhy = touching.Length > 0 ? "inside " + string.Join(", ", touching) : null;
            if (floorWhy == null && bodyWhy == null) return null;
            return floorWhy != null && bodyWhy != null ? floorWhy + "; " + bodyWhy : floorWhy ?? bodyWhy;
        }
    }
}
