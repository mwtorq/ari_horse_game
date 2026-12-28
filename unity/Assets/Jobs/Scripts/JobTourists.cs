using System.Collections.Generic;
using UnityEngine;

namespace Jobs
{
    /// <summary>
    /// The tour guide's tourists (B1413: every job shows the people it names): two riders who follow you round the
    /// city on a tour shift. They borrow free horses from the travelers' small pool (Travelers.TravelerRoads.pool,
    /// as the city riders do, CityLife), so they cost no memory of their own, and give them back when the shift ends.
    /// They ride in your tracks one behind the other (TrackRider), as fast as you do: a walk, a trot, a canter or a flat-out
    /// gallop (B1811). Left far behind out of sight, they catch up unseen. When no pool horse is free
    /// the tour still runs, with fewer tourists.
    /// </summary>
    public static class JobTourists
    {
        public const int Want = 2;
        static readonly List<TrackRider> riding = new List<TrackRider>();

        public static int Count => riding.Count;

        /// <summary>Takes up to two free pool horses and seats tourists on them, behind the player.</summary>
        public static void Start(Transform player, int seed)
        {
            Stop();
            var roads = Object.FindFirstObjectByType<Travelers.TravelerRoads>(FindObjectsInactive.Include);
            if (roads == null || player == null) { Debug.Log("[Jobs] tour: no traveler horses in this scene, no tourists"); return; }
            var rng = new System.Random(seed);
            var back = Flat(-player.forward).normalized;
            if (back.sqrMagnitude < 0.5f) back = Vector3.back;
            var side = new Vector3(back.z, 0f, -back.x);
            foreach (var h in roads.pool)
            {
                if (riding.Count >= Want) break;
                if (h == null || h.gameObject.activeSelf) continue;
                try
                {
                    Vector3 at = player.position + back * (7f + 4f * riding.Count) + side * (riding.Count == 0 ? 1.5f : -1.5f);
                    var path = new List<Vector3> { Flat(at), Flat(at - back * 3f) };
                    var t = Travelers.Traveler.Make(rng, h);
                    h.gameObject.SetActive(true);
                    h.Begin(path, rng.Next(64), rng.Next(2) == 0);
                    h.racing = true;                       // ridden by TrackRider, at any gait
                    h.racePace = 0f;
                    h.Seat(t.girl);
                    t.Dress();
                    try { h.Pack(false, false, Color.black, Color.black); } catch (System.Exception) { }     // tourists carry no packs
                    if (t.horse == null) t.horse = h;
                    riding.Add(new TrackRider(h, 6f + 4.5f * riding.Count));
                }
                catch (System.Exception e) { Debug.LogWarning("[Jobs] tourist skipped: " + e.Message); if (h != null) h.gameObject.SetActive(false); }
            }
            Debug.Log($"[Jobs] tour: {riding.Count} tourists ride along");
        }

        /// <summary>Keeps the tourists behind the player, at the player's own pace up to a gallop (called every frame on a tour shift).</summary>
        public static void Tend(Transform player)
        {
            if (riding.Count == 0 || player == null) return;
            for (int i = riding.Count - 1; i >= 0; i--) if (riding[i].horse == null || !riding[i].horse.gameObject.activeSelf) riding.RemoveAt(i);
            var back = Flat(-player.forward).normalized;
            if (back.sqrMagnitude < 0.5f) back = Vector3.back;
            for (int i = 0; i < riding.Count; i++)
            {
                var r = riding[i];
                Vector3 spot = player.position + back * (7f + 5f * i);
                // Left far behind and out of sight (a jump across the city by the map): it catches up unseen, on the road behind you.
                if (Flat(r.horse.transform.position - player.position).magnitude > 70f && !Seen(r.horse.transform.position) && !Seen(spot))
                {
                    r.horse.Stand(new Vector3(spot.x, player.position.y, spot.z), -back);
                    r.Clear();
                }
                r.Tick(player.position);
            }
        }

        /// <summary>Gives the horses back to the pool.</summary>
        public static void Stop()
        {
            foreach (var r in riding)
            {
                var h = r.horse;
                if (h == null) continue;
                h.racing = false;
                h.Unseat();
                h.gameObject.SetActive(false);
            }
            riding.Clear();
        }

        static Vector3 Flat(Vector3 v) { v.y = 0f; return v; }

        static bool Seen(Vector3 p)
        {
            var cam = Camera.main;
            if (cam == null) return false;
            var vp = cam.WorldToViewportPoint(p + Vector3.up);
            return vp.z > 0f && vp.z < 220f && vp.x > -0.1f && vp.x < 1.1f && vp.y > -0.1f && vp.y < 1.1f;
        }
    }
}
