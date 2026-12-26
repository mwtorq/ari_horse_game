using System;
using System.Collections.Generic;
using UnityEngine;

namespace World.EditorTools
{
    /// <summary>
    /// Rides the Observation Tower's lift up and down in the finished scene, with a body of the player's size and the
    /// lookout's own code for the button and the ride (B1520): each end is solid floor with room to stand, each end
    /// offers the way back, and nobody can walk off the deck. Any failure stops the build.
    /// </summary>
    public static partial class WorldBuilder
    {
        public static readonly List<string> LiftFailures = new List<string>();

        static void LiftCheck()
        {
            LiftFailures.Clear();
            var look = UnityEngine.Object.FindFirstObjectByType<WorldLookout>(FindObjectsInactive.Include);
            if (look == null) { LiftFail("there is no lookout in the scene"); return; }
            Physics.SyncTransforms();
            TallestCheck();
            var go = new GameObject("Lift Check") { hideFlags = HideFlags.HideAndDontSave };
            int bearings = 0;
            try
            {
                // the player's own size (RanchPlayer), feet at the origin
                var body = go.AddComponent<CharacterController>();
                body.radius = 0.34f;
                body.height = 1.83f;
                body.center = new Vector3(0f, 0.915f, 0f);
                body.stepOffset = 0.35f;
                body.slopeLimit = 50f;
                body.skinWidth = 0.04f;

                if (look.LiftAt(look.hallDoor + (look.hallSpot - look.hallDoor).normalized * 2.5f) != WorldLookout.Hall) LiftFail("no button in front of the lift doors in the ticket hall");
                Vector3 street = look.hallSpot + Quaternion.Euler(0f, look.hallYaw, 0f) * Vector3.forward * 30f;
                if (look.LiftAt(street) != WorldLookout.None) LiftFail("the button shows out on the street");
                look.SetDown(go.transform, body, WorldLookout.Deck);
                Stands(look, body, "the deck", look.deckSpot, WorldLookout.Deck);

                // out to the rail from all round the deck
                for (int a = 0; a < 360; a += 10)
                {
                    look.SetDown(go.transform, body, WorldLookout.Deck);
                    var toward = Quaternion.Euler(0f, a, 0f) * Vector3.forward;
                    // round the middle to this bearing first, then straight at the rail
                    Vector3 off = go.transform.position - look.deck;
                    float turn = Mathf.DeltaAngle(Mathf.Atan2(off.x, off.z) * Mathf.Rad2Deg, a), from = Mathf.Atan2(off.x, off.z) * Mathf.Rad2Deg;
                    float ring = new Vector2(off.x, off.z).magnitude;
                    for (int i = 1; i <= 60; i++)
                    {
                        Vector3 aim = look.deck + Quaternion.Euler(0f, from + turn * i / 60f, 0f) * Vector3.forward * ring;
                        Vector3 go2 = aim - go.transform.position;
                        go2.y = 0f;
                        body.Move(Vector3.ClampMagnitude(go2, 0.8f) + Vector3.down * 0.1f);
                    }
                    Vector3 now = go.transform.position - look.deck;
                    if (Mathf.Abs(Mathf.DeltaAngle(Mathf.Atan2(now.x, now.z) * Mathf.Rad2Deg, a)) < 12f) bearings++;
                    for (int i = 0; i < 60; i++) body.Move(toward * 0.15f + Vector3.down * 0.1f);
                    if (look.LiftAt(go.transform.position) != WorldLookout.Deck) LiftFail($"walked off the deck toward {a} degrees, to {go.transform.position}");
                }

                // jumping at the glass all round, on the run, off the floor and off the benches (B1590; user, Dec 25, 2026:
                // "you should not be able to jump off the observation tower deck!"), higher and faster than the player can
                for (int a = 0; a < 360; a += 10)
                {
                    var toward = Quaternion.Euler(0f, a, 0f) * Vector3.forward;
                    for (float height = 0.4f; height <= 2.6f; height += 0.2f)
                        if (!Physics.Raycast(look.deck + toward * 9.2f + Vector3.up * height, toward, 2.4f, ~0, QueryTriggerInteraction.Ignore))
                        {
                            LiftFail($"nothing solid at the deck's edge toward {a} degrees, {height:F1} m up");
                            break;
                        }
                    foreach (float from in new[] { 0.05f, 0.6f })
                        foreach (float dt in new[] { 1f / 60f, 1f / 25f })
                        {
                            body.enabled = false;
                            go.transform.position = look.deck + toward * (from > 0.5f ? 7.2f : 9.4f) + Vector3.up * from;
                            body.enabled = true;
                            Physics.SyncTransforms();
                            float rise = 6.5f;
                            for (float t = 0f; t < 3f; t += dt)
                            {
                                body.Move((toward * 7f + Vector3.up * rise) * dt);
                                rise -= 18f * dt;
                                if (body.isGrounded) rise = 6.5f;                // and again at once
                            }
                            if (look.LiftAt(go.transform.position) != WorldLookout.Deck)
                                LiftFail($"jumped off the deck toward {a} degrees, to {go.transform.position}");
                        }
                }

                ExhibitCheck(look, go.transform, body);

                look.SetDown(go.transform, body, WorldLookout.Hall);
                Stands(look, body, "the ticket hall", look.hallSpot, WorldLookout.Hall);
            }
            catch (Exception e) { LiftFail("the check stopped: " + e.Message); Debug.LogException(e); }
            finally { UnityEngine.Object.DestroyImmediate(go); }
            Debug.Log($"[World] lift check: {(LiftFailures.Count == 0 ? "up and down again, and the glass holds walkers and jumpers all round" : LiftFailures.Count + " failure(s)")}; {bearings} of 36 bearings reached on foot round the deck");
        }

        /// <summary>The exhibit floor (B1717), with its exhibits in place: the elevator and the stairs let out on clear floor,
        /// each offers the way back, every panel can be walked up to, and nobody gets out through the windows.</summary>
        static void ExhibitCheck(WorldLookout look, Transform who, CharacterController body)
        {
            var show = look.GetComponent<WorldExhibit>();
            if (show == null || show.StillShow() == null) { LiftFail("the exhibit floor has no exhibits"); return; }
            try
            {
                Physics.SyncTransforms();
                look.SetDown(who, body, WorldLookout.Exhibit);
                Stands(look, body, "the exhibit", look.exhibitSpot, WorldLookout.Exhibit);
                look.SetDown(who, body, WorldLookout.Exhibit, true);
                Stands(look, body, "the exhibit, by the stairs", look.exhibitStairs, WorldLookout.Exhibit, true);
                look.SetDown(who, body, WorldLookout.Hall, true);
                Stands(look, body, "the ticket hall, by the stairs", look.hallStairs, WorldLookout.Hall, true);

                if (show.PanelCount < 31) LiftFail($"only {show.PanelCount} of the exhibit's 31 panels hang");
                // flood the floor on foot from the elevator: which spots of a half-meter grid can be walked to
                const float cell = 0.5f;
                const int n = 24;
                bool Free(int x, int z)
                {
                    Vector3 p = look.exhibit + new Vector3(x * cell, 0f, z * cell);
                    if (new Vector2(x, z).magnitude * cell > look.exhibitRadius - 0.4f) return false;
                    return !Physics.CheckCapsule(p + Vector3.up * 0.45f, p + Vector3.up * 1.5f, 0.3f, ~0, QueryTriggerInteraction.Ignore);
                }
                var seen = new HashSet<(int, int)>();
                var next = new Queue<(int, int)>();
                Vector3 from = look.exhibitSpot - look.exhibit;
                next.Enqueue((Mathf.RoundToInt(from.x / cell), Mathf.RoundToInt(from.z / cell)));
                seen.Add(next.Peek());
                while (next.Count > 0)
                {
                    var (x, z) = next.Dequeue();
                    foreach (var (dx, dz) in new[] { (1, 0), (-1, 0), (0, 1), (0, -1) })
                        if (Mathf.Abs(x + dx) <= n && Mathf.Abs(z + dz) <= n && !seen.Contains((x + dx, z + dz)) && Free(x + dx, z + dz))
                        {
                            seen.Add((x + dx, z + dz));
                            next.Enqueue((x + dx, z + dz));
                        }
                }
                foreach (var name in show.PanelsOutOfReach(p =>
                {
                    foreach (var (x, z) in seen)
                    {
                        Vector3 at = look.exhibit + new Vector3(x * cell, 0f, z * cell);
                        if (p(at)) return true;
                    }
                    return false;
                })) LiftFail($"nobody can walk up to the exhibit's {name}");
                Vector3 back = look.exhibitStairs - look.exhibit;
                if (!seen.Contains((Mathf.RoundToInt(back.x / cell), Mathf.RoundToInt(back.z / cell)))) LiftFail("the exhibit's stairs can't be reached from the elevator");

                for (int a = 0; a < 360; a += 5)
                {
                    var toward = Quaternion.Euler(0f, a, 0f) * Vector3.forward;
                    for (float height = 0.4f; height <= 4.2f; height += 0.4f)
                        if (!Physics.Raycast(look.exhibit + toward * 10.4f + Vector3.up * height, toward, 2.2f, ~0, QueryTriggerInteraction.Ignore))
                        {
                            LiftFail($"nothing solid in the exhibit's wall toward {a} degrees, {height:F1} m up");
                            break;
                        }
                }
                int seats = 0;
                foreach (var seat in UnityEngine.Object.FindObjectsByType<SeatSpot>(FindObjectsSortMode.None))
                    if (look.InExhibit(seat.transform.position)) seats++;
                if (seats < 9) LiftFail($"only {seats} places to sit in the exhibit");
                Debug.Log($"[World] exhibit check: {show.PanelCount} panels, {seats} seats, {seen.Count * cell * cell:F0} square meters of floor walked from the elevator");
            }
            finally { show.StillHide(); Physics.SyncTransforms(); }
        }

        /// <summary>The Observation Tower is the tallest landmark in the game (B1570; user, Dec 25, 2026: "make the
        /// Observation Tower the tallest landmark in the game"), and its deck looks out over every other roof.</summary>
        static void TallestCheck()
        {
            var tower = GameObject.Find("World/Places/LmObsTower");
            if (tower == null) { LiftFail("no Observation Tower among the places"); return; }
            float Tall(Transform t)
            {
                float top = float.MinValue;
                foreach (var r in t.GetComponentsInChildren<MeshRenderer>(true)) top = Mathf.Max(top, r.bounds.max.y);
                return top - t.position.y;
            }
            float own = Tall(tower.transform), next = 0f;
            string who = "nothing";
            foreach (Transform t in tower.transform.parent)
            {
                if (t == tower.transform || !(BuildingName.IsMatch(t.name) || t.name.StartsWith("City", StringComparison.Ordinal))) continue;
                float h = Tall(t);
                if (h > next) { next = h; who = t.name; }
            }
            if (next >= own) LiftFail($"{who} is {next:F0} m tall and the Observation Tower only {own:F0} m; it must be the tallest");
            if (next >= ObsDeck) LiftFail($"{who} stands {next:F0} m tall, over the deck at {ObsDeck:F0} m");
            Debug.Log($"[World] tallest check: the Observation Tower is {own:F0} m tall with its deck at {ObsDeck:F0} m; next is {who} at {next:F0} m");
        }

        static void LiftFail(string why)
        {
            LiftFailures.Add(why);
            Debug.LogWarning("[World] lift FAIL: " + why);
        }

        /// <summary>Where the lift lets out: floor under the feet, room for the body, and the button for the way back.</summary>
        static void Stands(WorldLookout look, CharacterController body, string where, Vector3 spot, int back, bool stairs = false)
        {
            body.enabled = false;
            if (!Physics.Raycast(spot + Vector3.up, Vector3.down, out var floor, 3f, ~0, QueryTriggerInteraction.Ignore)) LiftFail($"no floor in {where} at {spot}");
            else if (Mathf.Abs(floor.point.y - spot.y) > 0.08f) LiftFail($"the floor in {where} is {floor.point.y - spot.y:F2} m off");
            var hits = Physics.OverlapCapsule(spot + Vector3.up * 0.45f, spot + Vector3.up * 1.5f, 0.33f, ~0, QueryTriggerInteraction.Ignore);
            if (hits.Length > 0) LiftFail($"{hits[0].name} is in the way where the lift lets out in {where}");
            body.enabled = true;
            Physics.SyncTransforms();
            for (int i = 0; i < 10; i++) body.Move(Vector3.down * 0.05f);
            if ((stairs ? look.StairsAt(body.transform.position) : look.LiftAt(body.transform.position)) != back) LiftFail($"no button for the way back in {where}, standing at {body.transform.position}");
        }
    }
}
