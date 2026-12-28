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
                    Debug.LogError($"[World] water check failed: {bad} places (B1808, B1809, B1816)");
                    EditorApplication.Exit(1);
                }
            };
        }

        static bool Down(Vector3 from, float far, out RaycastHit hit) => Physics.Raycast(from, Vector3.down, out hit, far, ~0, QueryTriggerInteraction.Ignore);

        /// <summary>A ride (B1816) is turned all the way round: there must be a floor at its counter and where you get on, every
        /// car must come down to the deck and clear the ground and the deck on its way, and every horse's hooves its floor.</summary>
        static int Ride(WorldRide ride)
        {
            int bad = 0;
            void Fail(string say) { bad++; Debug.LogWarning($"[World] ride FAIL {ride.title}: {say}"); }
            if (ride.turn == null || ride.parts.Length == 0 || ride.parts.Any(p => p == null || p.GetComponentInChildren<MeshRenderer>(true) == null)) { Fail("parts are missing"); return bad; }
            float was = ride.angle;
            Vector3 stand = ride.transform.TransformPoint(ride.counter), deck = ride.transform.TransformPoint(ride.board);
            foreach (var (what, spot) in new[] { ("counter", stand), ("place to get on", deck) })
            {
                if (!Down(spot + Vector3.up * 0.5f, 0.8f, out RaycastHit under) || Mathf.Abs(under.point.y - spot.y) > 0.15f) Fail($"no floor at the {what} ({spot})");
                if (Physics.CheckCapsule(spot + Vector3.up * 0.6f, spot + Vector3.up * 1.4f, 0.28f, ~0, QueryTriggerInteraction.Ignore)) Fail($"no room at the {what} ({spot})");
            }
            if (!ride.AtCounter(stand) || !ride.AtBoarding(deck)) Fail("its counter or its deck is not where it looks for you");
            for (int i = 0; i < ride.seats.Length; i++)
            {
                ride.angle = ride.wheel ? Mathf.Repeat(270f - ride.seats[i].x, 360f) : 0f;
                ride.Pose();
                Vector3 seat = ride.Seat(i, out float floor, out _);
                var look = ride.wheel ? ride.parts[i].GetComponentInChildren<MeshRenderer>(true).bounds : ride.parts[ride.gang[i]].GetComponentInChildren<MeshRenderer>(true).bounds;
                if (!look.Contains(seat)) { Fail($"seat {i + 1} at {seat} is not on what is drawn there ({look.min} to {look.max})"); break; }
                if (ride.wheel && (Mathf.Abs(floor - deck.y) > 0.3f || Vector2.Distance(new Vector2(seat.x, seat.z), new Vector2(deck.x, deck.z)) > 3.5f)) { Fail($"car {i + 1} does not come down to the deck (floor {floor}, deck {deck.y})"); break; }
            }
            for (int a = 0; a < 360; a += 3)
            {
                ride.angle = a;
                ride.Pose();
                foreach (var part in ride.parts)
                {
                    var b = part.GetComponentInChildren<MeshRenderer>(true).bounds;
                    float low = ride.wheel ? b.min.y : b.min.y - 0.02f;
                    if (ride.wheel ? b.center.y < deck.y + 6f && Physics.CheckBox(b.center, b.extents * 0.85f, Quaternion.identity, ~0, QueryTriggerInteraction.Ignore) : low < ride.transform.TransformPoint(Vector3.up * ride.floor).y - 0.03f)
                    { Fail($"{part.name} runs into something at {a} degrees ({b.min} to {b.max})"); a = 360; break; }
                }
            }
            ride.angle = was;
            ride.Pose();
            Physics.SyncTransforms();
            return bad;
        }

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
            var rides = Object.FindObjectsByType<WorldRide>(FindObjectsInactive.Include, FindObjectsSortMode.None);
            foreach (var ride in rides) bad += Ride(ride);
            if (rides.Length < 2) Fail($"{rides.Length} rides in the city, not the City Wheel and the Carousel");
            Debug.Log($"[World] ride check: {rides.Length} rides turned all the way round");
            Debug.Log($"[World] water check: {pools.Length} pools felt at {spots} spots, {bad} wrong");
            return bad;
        }
    }
}
