using System.Collections.Generic;
using UnityEngine;

namespace Jobs
{
    /// <summary>
    /// The tour guide's tourists (B1413: every job shows the people it names): two riders who follow you round the
    /// city on a tour shift. They borrow free horses from the travelers' small pool (Travelers.TravelerRoads.pool,
    /// as the city riders do, CityLife), so they cost no memory of their own, and give them back when the shift ends.
    /// The first rides to a spot behind you, the second rides behind the first (TravelerHorse.follow). They trot to
    /// catch up and walk when close; left far behind out of sight, they catch up unseen. When no pool horse is free
    /// the tour still runs, with fewer tourists.
    /// </summary>
    public static class JobTourists
    {
        public const int Want = 2;
        static readonly List<Travelers.TravelerHorse> riding = new List<Travelers.TravelerHorse>();
        static float tendAt;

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
                    h.pace = 1;
                    h.Seat(t.girl);
                    t.Dress();
                    try { h.Pack(false, false, Color.black, Color.black); } catch (System.Exception) { }     // tourists carry no packs
                    if (t.horse == null) t.horse = h;
                    if (riding.Count > 0) { h.follow = riding[0]; h.followBack = 4f; h.followSide = -1.2f; }
                    riding.Add(h);
                }
                catch (System.Exception e) { Debug.LogWarning("[Jobs] tourist skipped: " + e.Message); if (h != null) h.gameObject.SetActive(false); }
            }
            Debug.Log($"[Jobs] tour: {riding.Count} tourists ride along");
        }

        /// <summary>Keeps the lead tourist behind the player (called every frame on a tour shift).</summary>
        public static void Tend(Transform player)
        {
            if (riding.Count == 0 || player == null || Time.time < tendAt) return;
            tendAt = Time.time + 0.4f;
            for (int i = riding.Count - 1; i >= 0; i--) if (riding[i] == null || !riding[i].gameObject.activeSelf) riding.RemoveAt(i);
            if (riding.Count == 0) return;
            var lead = riding[0];
            var back = Flat(-player.forward).normalized;
            if (back.sqrMagnitude < 0.5f) back = Vector3.back;
            Vector3 spot = player.position + back * 6f;
            float d = Flat(lead.transform.position - player.position).magnitude;
            // Far behind and out of sight (you cantered off): catch up unseen, on the road behind you.
            if (d > 90f && !Seen(lead.transform.position) && !Seen(spot))
            {
                for (int i = 0; i < riding.Count; i++)
                {
                    var p = spot + back * (4f + 5f * i);
                    p.y = Travelers.TravelerHorse.Ground(p, player.position.y);
                    riding[i].transform.position = p;
                }
                return;
            }
            lead.hold = d < 7f;
            lead.pace = d > 18f ? 2 : 1;
            lead.RideTo(spot);
            lead.hold = d < 7f;
        }

        /// <summary>Gives the horses back to the pool.</summary>
        public static void Stop()
        {
            foreach (var h in riding)
            {
                if (h == null) continue;
                h.hold = false;
                h.follow = null;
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
