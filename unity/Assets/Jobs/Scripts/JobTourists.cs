using System.Collections.Generic;
using UnityEngine;

namespace Jobs
{
    /// <summary>
    /// The tour guide's tourists (B1413: every job shows the people it names): a group of five riders who follow you around
    /// the city on a tour shift (B1813; user, Dec 27, 2026: "need more than just 2 people when giving a tour"). They
    /// borrow free horses from the travelers' small pool (Travelers.TravelerRoads.pool, as the city riders do, CityLife),
    /// so they cost no memory of their own, and give them back when the shift ends.
    /// They ride in your tracks two by two (TrackRider), as fast as you do: a walk, a trot, a canter or a flat-out
    /// gallop (B1811). Left far behind out of sight, they catch up unseen. When too few pool horses are free the tour
    /// starts with fewer tourists, and the rest join behind you, unseen, as horses come free.
    /// </summary>
    public static class JobTourists
    {
        public const int Want = 5;
        static readonly TrackRider[] riding = new TrackRider[Want];
        static System.Random rng;
        static float joinAt;

        public static int Count { get { int n = 0; foreach (var r in riding) if (r != null) n++; return n; } }

        /// <summary>How far from a spot the nearest tourist is, m; 0 when nobody rides along.</summary>
        public static float Nearest(Vector3 p)
        {
            float best = float.MaxValue;
            foreach (var r in riding)
            {
                if (r == null || r.horse == null) continue;
                Vector3 d = r.horse.transform.position - p; d.y = 0f;
                best = Mathf.Min(best, d.magnitude);
            }
            return best == float.MaxValue ? 0f : best;
        }

        /// <summary>How far behind you the k-th tourist rides, m: in pairs a horse's length and a half apart, each pair a little staggered.</summary>
        static float Gap(int k) => 6f + 4.5f * (k / 2) + 0.9f * (k % 2);

        /// <summary>How far to the right of your tracks, m: a pair rides side by side, and the last one down the middle.</summary>
        static float Lane(int k) => k == Want - 1 && k % 2 == 0 ? 0f : k % 2 == 0 ? -1f : 1f;

        /// <summary>Seats tourists on the pool's free horses, after any traveler out of sight has ridden off home, behind the player.</summary>
        public static void Start(Transform player, int seed)
        {
            Stop();
            rng = new System.Random(seed);
            if (player == null) return;
            Fill(player, false);
            Debug.Log($"[Jobs] tour: {Count} tourists ride along");
        }

        /// <summary>Seats a tourist at every empty place that a free horse can fill; with unseen, only where you are not looking.</summary>
        static void Fill(Transform player, bool unseen)
        {
            joinAt = Time.time + 5f;
            var roads = Travelers.TravelerRoads.Instance;
            if (roads == null) { Debug.Log("[Jobs] tour: no traveler horses in this scene, no tourists"); return; }
            var free = roads.Borrow();
            Vector3 back = Back(player);
            int f = 0;
            for (int k = 0; k < Want && f < free.Count; k++)
            {
                if (riding[k] != null) continue;
                Vector3 at = Spot(player, back, k);
                if (unseen && Seen(at)) continue;
                var h = free[f++];
                try
                {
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
                    riding[k] = new TrackRider(h, Gap(k), Lane(k));
                }
                catch (System.Exception e) { Debug.LogWarning("[Jobs] tourist skipped: " + e.Message); if (h != null) h.gameObject.SetActive(false); }
            }
        }

        /// <summary>Keeps the tourists behind the player, at the player's own pace up to a gallop (called every frame on a tour shift).</summary>
        public static void Tend(Transform player)
        {
            if (player == null || rng == null) return;
            Vector3 back = Back(player);
            int here = 0;
            for (int k = 0; k < Want; k++)
            {
                var r = riding[k];
                if (r == null) continue;
                if (r.horse == null || !r.horse.gameObject.activeSelf) { riding[k] = null; continue; }
                here++;
                Vector3 spot = Spot(player, back, k);
                // Left far behind and out of sight (a jump across the city by the map): it catches up unseen, on the road behind you.
                if (Flat(r.horse.transform.position - player.position).magnitude > 70f && !Seen(r.horse.transform.position) && !Seen(spot))
                {
                    r.horse.Stand(new Vector3(spot.x, player.position.y, spot.z), -back);
                    r.Clear();
                }
                r.Tick(player.position);
            }
            if (here < Want && Time.time >= joinAt) Fill(player, true);
        }

        /// <summary>Gives the horses back to the pool.</summary>
        public static void Stop()
        {
            for (int k = 0; k < Want; k++)
            {
                var h = riding[k]?.horse;
                riding[k] = null;
                if (h == null) continue;
                h.racing = false;
                h.Unseat();
                h.gameObject.SetActive(false);
            }
            rng = null;
        }

        static Vector3 Back(Transform player)
        {
            var back = Flat(-player.forward).normalized;
            return back.sqrMagnitude < 0.5f ? Vector3.back : back;
        }

        /// <summary>The k-th tourist's place behind the player.</summary>
        static Vector3 Spot(Transform player, Vector3 back, int k) =>
            player.position + back * (Gap(k) + 1f) + new Vector3(-back.z, 0f, back.x) * Lane(k);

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
