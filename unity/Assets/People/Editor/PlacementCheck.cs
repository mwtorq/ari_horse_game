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
        /// <summary>Fail the build on any failure (on once the current scene passed).</summary>
        public static readonly bool Strict = false;
        const float FloorSlack = 0.08f;
        static bool done;

        static PlacementCheck()
        {
            EditorSceneManager.sceneSaving += (scene, path) =>
            {
                if (done || !path.EndsWith("/Ranch.unity")) return;
                done = true;
                int bad = Run();
                if (bad > 0 && Strict && Application.isBatchMode)
                {
                    Debug.LogError($"[People] placement check failed: {bad} people or horses float, sink or stand inside something (B1434)");
                    EditorApplication.Exit(1);
                }
            };
        }

        /// <summary>Checks everyone and every horse in the open scene; returns how many failed.</summary>
        public static int Run()
        {
            Physics.SyncTransforms();
            int people = 0, horses = 0, bad = 0;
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
                horses++;
                // a horse's body is well clear of the ground: check its barrel (hip height and up), not its legs
                var why = Check(h, 0.25f, 0.9f * h.transform.lossyScale.y, 1.5f * h.transform.lossyScale.y);
                if (why != null) Fail("horse", h, why);
            }
            Debug.Log($"[People] placement check (B1434): {people} people, {horses} horses, {bad} failed" +
                      (bad > 0 ? " (" + string.Join(", ", byKind.Select(k => $"{k.Key} {k.Value}")) + ")" : ""));
            return bad;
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
            if (under == null) return "no floor or ground under the feet";
            float gap = feet.y - best;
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
