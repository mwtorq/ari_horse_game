using System.Linq;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;

namespace World.EditorTools
{
    /// <summary>
    /// Water you can get into (user, Dec 27, 2026, B1809: "city pool - can't go down slide properly, walking on water"). When the build
    /// saves the game scene, every World.WorldPool is felt all over from just under its surface: nothing solid may lie there, no
    /// ground may fill the basin, and its floor must be where the swimming code thinks it is. Each ladder needs a deck to climb
    /// onto, each slide must end over deep water with a place to stand at its top, and a rink's ice must bear you at the height the
    /// skating code has (B1808). Each failure is logged as "[World] water FAIL ..." and fails a batch-mode build.
    /// </summary>
    [InitializeOnLoad]
    public static class WaterCheck
    {
        static bool done;

        static WaterCheck()
        {
            EditorSceneManager.sceneSaving += (scene, path) =>
            {
                if (done || !path.EndsWith("/Ranch.unity")) return;
                done = true;
                int bad = Run();
                if (bad > 0 && Application.isBatchMode)
                {
                    Debug.LogError($"[World] water check failed: {bad} places (B1808, B1809)");
                    EditorApplication.Exit(1);
                }
            };
        }

        static bool Down(Vector3 from, float far, out RaycastHit hit) => Physics.Raycast(from, Vector3.down, out hit, far, ~0, QueryTriggerInteraction.Ignore);

        public static int Run()
        {
            Physics.SyncTransforms();
            int bad = 0, spots = 0;
            void Fail(string say) { bad++; Debug.LogWarning("[World] water FAIL " + say); }
            var pools = Object.FindObjectsByType<WorldPool>(FindObjectsInactive.Include, FindObjectsSortMode.None);
            foreach (var pool in pools)
            {
                int solid = 0, wrong = 0;
                string first = "";
                for (int i = 1; i < 24; i++)
                    for (int k = 1; k < 12; k++)
                    {
                        // 0.5 m in from the walls: the ladders and the step round a children's pool are along them.
                        float x = Mathf.Lerp(pool.plan.x + 0.5f, pool.plan.z - 0.5f, i / 24f), z = Mathf.Lerp(pool.plan.y + 0.5f, pool.plan.w - 0.5f, k / 12f);
                        Vector3 at = pool.transform.TransformPoint(new Vector3(x, pool.surface - 0.05f, z));
                        if (WorldPool.At(at, out float top, out float depth) != pool) { wrong++; continue; }
                        spots++;
                        // Lying on the water: nothing at the surface holds you up.
                        if (Down(at + Vector3.up * 0.25f, 0.3f, out RaycastHit lid)) { solid++; first = $" ({lid.collider.name} at {lid.point})"; continue; }
                        if (!Down(at, 6f, out RaycastHit hit) || hit.collider is TerrainCollider || Mathf.Abs(top - hit.point.y - depth) > 0.15f)
                        {
                            wrong++;
                            first = hit.collider != null ? $" ({hit.collider.name} at {hit.point}, water at {top:0.00}, {depth:0.00} m deep)" : $" (no floor at {at})";
                        }
                    }
                if (solid + wrong > 0) Fail($"{pool.name} of {pool.transform.parent.name}: {solid} spots solid at the surface, {wrong} with the floor in the wrong place{first}");
                foreach (var t in pool.transform.parent.GetComponentsInChildren<Transform>(true).Where(t => t.name.StartsWith("PierLadder")))
                {
                    if (pool != pools.First(p => p.transform.parent == pool.transform.parent)) break;
                    Vector3 deck = t.position - t.forward * 0.7f;
                    if (!Down(deck + Vector3.up * 0.5f, 0.8f, out RaycastHit hit) || Mathf.Abs(hit.point.y - t.position.y) > 0.1f) Fail($"ladder at {t.position}: no deck behind it");
                    if (WorldPool.At(t.position + t.forward * 0.4f - Vector3.up * 0.3f, out _, out float deep) == null || deep < 1.25f) Fail($"ladder at {t.position}: no deep water before it");
                }
            }
            foreach (var slide in Object.FindObjectsByType<WorldSlide>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                Vector3 end = slide.At(slide.Length, out Vector3 way), top = slide.At(0f, out Vector3 start);
                way.y = start.y = 0f;
                if (WorldPool.At(end + way.normalized * 1.2f, out float water, out float depth) == null || depth < 1.6f || end.y < water + 0.1f || end.y > water + 1.5f)
                    Fail($"slide of {slide.transform.parent.name}: it does not end over deep water ({end})");
                if (!Down(top - start.normalized * 0.7f + Vector3.up * 0.5f, 1f, out RaycastHit stand) || Mathf.Abs(stand.point.y - top.y) > 0.4f) Fail($"slide of {slide.transform.parent.name}: nowhere to stand at its top ({top})");
                if (Physics.OverlapSphere(end + way.normalized * 1.2f + Vector3.up * 0.2f, 0.35f, ~0, QueryTriggerInteraction.Ignore).Length > 0) Fail($"slide of {slide.transform.parent.name}: something stands at its end");
            }
            foreach (var rink in Object.FindObjectsByType<WorldRink>(FindObjectsInactive.Include, FindObjectsSortMode.None))
            {
                for (int i = -3; i <= 3; i++)
                {
                    Vector3 at = rink.transform.TransformPoint(rink.middle + new Vector3(i * rink.halfStraight / 3f, 0f, 1f));
                    if (!rink.OnIce(at)) Fail($"rink of {rink.transform.parent.name}: {at} is not on the ice");
                    if (!Down(at + Vector3.up * 0.5f, 1f, out RaycastHit ice) || Mathf.Abs(ice.point.y - at.y) > 0.05f) Fail($"rink of {rink.transform.parent.name}: the ice does not hold you at {at}");
                }
                Vector3 stand = rink.transform.TransformPoint(rink.counter);
                if (rink.OnIce(stand)) Fail("rink: the counter is on the ice");
                if (!Down(stand + Vector3.up * 0.5f, 0.8f, out RaycastHit floor) || Mathf.Abs(floor.point.y - stand.y) > 0.15f) Fail($"rink of {rink.transform.parent.name}: no floor before the counter ({stand})");
                if (Physics.CheckCapsule(stand + Vector3.up * 0.5f, stand + Vector3.up * 1.4f, 0.28f, ~0, QueryTriggerInteraction.Ignore)) Fail($"rink of {rink.transform.parent.name}: no room before the counter ({stand})");
                if (rink.skate == null) Fail($"rink of {rink.transform.parent.name}: no skates");
            }
            Debug.Log($"[World] water check: {pools.Length} pools felt at {spots} spots, {bad} wrong");
            return bad;
        }
    }
}
