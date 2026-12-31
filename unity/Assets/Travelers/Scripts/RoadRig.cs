using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Travelers
{
    /// <summary>A heavy-duty pickup hauling a horse trailer along the country roads (B1979, user, Dec 30, 2026: "For
    /// horse trailers, incorporate more heavy duty trucks hauling them"). Like the travelers on horseback it comes
    /// out on a road some way off, out of view, by day; it keeps to the right, slows and waits behind you, a horse or
    /// a traveler in its way, and is put away again far off and unseen. One rig at a time.</summary>
    public class RoadRig : MonoBehaviour
    {
        const float Cruise = 11f, Accel = 1.8f, Brake = 5f;
        const float NearMin = 200f, NearMax = 360f, FarAway = 470f;
        const float OutFrom = 7.5f, OutUntil = 19f;

        TravelerRoads roads;
        RanchPlayer player;
        Transform truck;
        Trailer.TowedTrailer trailer;
        readonly List<Transform> wheels = new List<Transform>();
        readonly List<bool> frontWheel = new List<bool>();
        Quaternion[] rest;
        float wheelRadius = 0.44f, wheelbase = 3.6f, frontZ = 3f;
        readonly List<Vector3> path = new List<Vector3>();
        int seg;
        float speed, spin, steer, nextOut, tickAt;
        bool outNow, built, failed;
        System.Random rng;
        RanchHorse[] horses;
        float horsesAt;

        public static RoadRig Make(TravelerRoads roads)
        {
            var go = new GameObject("RoadRig");
            var r = go.AddComponent<RoadRig>();
            r.roads = roads;
            r.rng = new System.Random(System.Environment.TickCount + 77);
            r.nextOut = Time.time + 90f + (float)r.rng.NextDouble() * 150f;
            return r;
        }

        bool Build()
        {
            if (built) return truck != null;
            built = true;
            wheels.Clear(); frontWheel.Clear();
            // Dual rear wheels on some outings, single ones on others (user, Dec 30, 2026: "Not all trucks should be dually").
            var kp = (rng.Next(2) == 0 ? Resources.Load<GameObject>("Trailer/TruckHDSingle") : null)
                ?? Resources.Load<GameObject>("Trailer/TruckHD") ?? Resources.Load<GameObject>("Trailer/Truck");
            var tp = Resources.Load<GameObject>("Trailer/HorseTrailer");
            if (kp == null || tp == null) { Debug.LogWarning("[Travelers] no truck or trailer model for the road rig"); return false; }
            truck = Instantiate(kp, transform).transform;
            truck.name = "RoadRigTruck";
            foreach (var t in truck.GetComponentsInChildren<Transform>(true))
                if (t.name.StartsWith("Wheel_")) { wheels.Add(t); frontWheel.Add(t.name.StartsWith("Wheel_F")); }
            rest = new Quaternion[wheels.Count];
            for (int i = 0; i < wheels.Count; i++) rest[i] = wheels[i].localRotation;
            truck.SetPositionAndRotation(Vector3.zero, Quaternion.identity);
            var rs = truck.GetComponentsInChildren<Renderer>(true);
            float back = -3f, front = 3f, half = 1.2f, top = 1.7f;
            if (rs.Length > 0)
            {
                var box = rs[0].bounds;
                foreach (var r in rs) box.Encapsulate(r.bounds);
                back = box.min.z; front = box.max.z; half = Mathf.Min(box.extents.x, 1.25f); top = box.max.y;
            }
            frontZ = front;
            float zf = 0f, zr = 0f; int nf = 0, nr = 0;
            for (int i = 0; i < wheels.Count; i++)
            {
                if (frontWheel[i]) { zf += wheels[i].position.z; nf++; } else { zr += wheels[i].position.z; nr++; }
                var wr = wheels[i].GetComponentInChildren<Renderer>(true);
                if (wr != null) wheelRadius = Mathf.Clamp(wr.bounds.extents.y, 0.25f, 0.6f);
            }
            if (nf > 0 && nr > 0) wheelbase = Mathf.Clamp(Mathf.Abs(zf / nf - zr / nr), 2f, 5f);
            var bc = truck.gameObject.AddComponent<BoxCollider>();
            bc.center = new Vector3(0f, top * 0.5f + 0.15f, (front + back) * 0.5f);
            bc.size = new Vector3(half * 2f, top - 0.3f, front - back);
            var rb = truck.gameObject.AddComponent<Rigidbody>();
            rb.isKinematic = true;
            rb.useGravity = false;

            var tr = Instantiate(tp, transform).transform;
            tr.name = "RoadRigTrailer";
            var tb = tr.gameObject.AddComponent<BoxCollider>();
            tb.center = new Vector3(0f, 1.55f, -3.5f);
            tb.size = new Vector3(2.0f, 2.2f, 4.0f);
            var trb = tr.gameObject.AddComponent<Rigidbody>();
            trb.isKinematic = true;
            trb.useGravity = false;
            trailer = tr.gameObject.AddComponent<Trailer.TowedTrailer>();
            trailer.tow = truck;
            trailer.hitchBack = 0.15f - back;
            trailer.onTerrain = true;
            var axles = new List<Transform>();
            float az = 0f;
            foreach (var t in tr.GetComponentsInChildren<Transform>(true))
                if (t.name.StartsWith("Axle")) { axles.Add(t); az += tr.InverseTransformPoint(t.position).z; }
            trailer.axles = axles.ToArray();
            if (axles.Count > 0) trailer.axleBack = Mathf.Abs(az / axles.Count);
            Show(false);
            return true;
        }

        void Show(bool on)
        {
            if (truck != null) truck.gameObject.SetActive(on);
            if (trailer != null) trailer.gameObject.SetActive(on);
            outNow = on;
        }

        float Hour => RanchClock.Instance != null ? RanchClock.Instance.hour : 12f;

        void Update()
        {
            if (failed || roads == null) return;
            if (player == null) player = FindFirstObjectByType<RanchPlayer>();
            if (player == null) return;
            Vector3 me = player.transform.position;
            if (outNow) { Drive(me); }
            if (Time.time < tickAt) return;
            tickAt = Time.time + 0.5f;
            var cam = Camera.main;
            if (outNow)
            {
                float d = Flat(truck.position - me).magnitude;
                bool ended = seg >= path.Count - 1;
                bool late = Hour < OutFrom || Hour >= OutUntil;
                if ((d > FarAway || ended || late) && !TravelerRoads.Seen(cam, truck.position + Vector3.up, d)
                    && !TravelerRoads.Seen(cam, trailer.transform.position - trailer.transform.forward * 3f + Vector3.up, d))
                {
                    Show(false);
                    // A new rig next time, so the trucks differ.
                    Destroy(truck.gameObject); Destroy(trailer.gameObject);
                    truck = null; trailer = null; built = false;
                    nextOut = Time.time + 120f + (float)rng.NextDouble() * 240f;
                }
                return;
            }
            if (Time.time < nextOut || Hour < OutFrom || Hour >= OutUntil - 0.5f) return;
            if (!Build()) { failed = true; return; }
            if (!SetOut(me, cam)) nextOut = Time.time + 6f;
        }

        bool SetOut(Vector3 me, Camera cam)
        {
            for (int tries = 0; tries < 12; tries++)
            {
                if (!roads.RoadSpot(rng, me, out var pts, out int at, out Vector3 p)) return false;
                float d = Flat(p - me).magnitude;
                if (d < NearMin || d > NearMax) continue;
                if (roads.NearPlace(p, 60f) || !TravelerHorse.OnLand(p)) continue;
                p.y = TravelerHorse.Ground(p, me.y);
                if (p.y < 0.6f || TravelerRoads.Seen(cam, p + Vector3.up, d)) continue;
                bool crowded = false;
                foreach (var o in roads.Out) if (o != null && o.horse != null && Flat(o.horse.transform.position - p).magnitude < 60f) crowded = true;
                if (crowded) continue;
                // Toward you more often than away, so the rig is seen passing.
                Vector2 m2 = new Vector2(me.x, me.z), p2 = new Vector2(p.x, p.z);
                bool forward = at + 1 < pts.Length && Vector2.Dot(pts[at + 1] - p2, m2 - p2) > 0f;
                if (rng.Next(5) == 0) forward = !forward;
                path.Clear();
                path.Add(p);
                if (forward) for (int i = at + 1; i < pts.Length; i++) path.Add(new Vector3(pts[i].x, 0f, pts[i].y));
                else for (int i = at; i >= 0; i--) path.Add(new Vector3(pts[i].x, 0f, pts[i].y));
                // Stop short of the first town, farm or other place on the way: the rig leaves the road there.
                float run = 0f;
                for (int i = 1; i < path.Count; i++)
                {
                    run += Flat(path[i] - path[i - 1]).magnitude;
                    if (roads.NearPlace(path[i], 25f)) { path.RemoveRange(i, path.Count - i); break; }
                }
                if (path.Count < 2 || run < 150f) continue;
                KeepRight(path);
                seg = 0;
                speed = Cruise;
                Vector3 dir = Flat(path[1] - path[0]).normalized;
                if (dir.sqrMagnitude < 0.5f) continue;
                Show(true);
                Place(path[0], dir);
                trailer.Follow();
                Debug.Log($"[Travelers] a truck and horse trailer drives out at {p.x:0},{p.z:0}, {d:0} m away");
                return true;
            }
            return false;
        }

        static void KeepRight(List<Vector3> path)
        {
            var moved = new Vector3[path.Count];
            for (int i = 0; i < path.Count; i++)
            {
                Vector3 dir = i + 1 < path.Count ? path[i + 1] - path[i] : path[i] - path[i - 1];
                dir.y = 0f;
                moved[i] = dir.sqrMagnitude < 1e-4f ? path[i] : path[i] + new Vector3(dir.z, 0f, -dir.x).normalized * 1.7f;
            }
            for (int i = 0; i < path.Count; i++) path[i] = moved[i];
        }

        void Drive(Vector3 me)
        {
            float dt = Mathf.Min(Time.deltaTime, 0.05f);
            if (dt <= 0f || path.Count < 2) return;
            Vector3 pos = truck.position;
            Vector3 fwd = Flat(truck.forward).normalized;
            // The way ahead: a point on the path a little in front of the truck.
            while (seg < path.Count - 1 && Vector3.Dot(Flat(path[seg + 1] - pos), Flat(path[seg + 1] - path[seg])) < 16f) seg++;
            bool ended = seg >= path.Count - 1;
            Vector3 aim = ended ? pos + fwd * 4f : Vector3.MoveTowards(pos, path[seg + 1], 9999f);
            Vector3 want = Flat(aim - pos);
            if (want.sqrMagnitude > 1e-4f) want.Normalize(); else want = fwd;
            // How fast: slower through a bend, stopping for whoever is in the way and at the end of the run.
            float turn = Vector3.Angle(fwd, want);
            float top = ended ? 0f : Mathf.Lerp(Cruise, 4.5f, Mathf.Clamp01(turn / 35f));
            float room = Clear(pos, fwd, me);
            if (room < 60f) top = Mathf.Min(top, Mathf.Sqrt(Mathf.Max(0f, 2f * Brake * 0.6f * (room - 4f))));
            speed = Mathf.MoveTowards(speed, top, (top < speed ? Brake : Accel) * dt);
            float most = Mathf.Rad2Deg * speed / Mathf.Max(6f, wheelbase * 2f) * dt;     // no tighter than a truck can turn
            Vector3 newFwd = Vector3.RotateTowards(fwd, want, Mathf.Deg2Rad * most, 0f);
            float yaw = Vector3.SignedAngle(fwd, newFwd, Vector3.up);
            float wantSteer = speed > 0.5f ? Mathf.Atan(wheelbase * yaw * Mathf.Deg2Rad / (speed * dt)) * Mathf.Rad2Deg : 0f;
            steer = Mathf.Lerp(steer, Mathf.Clamp(wantSteer, -30f, 30f), 1f - Mathf.Exp(-8f * dt));
            Place(pos + newFwd * speed * dt, newFwd);
            spin = Mathf.Repeat(spin + speed * dt / Mathf.Max(0.1f, wheelRadius) * Mathf.Rad2Deg, 360f);
            for (int i = 0; i < wheels.Count; i++)
                if (wheels[i] != null)
                    wheels[i].localRotation = rest[i] * (frontWheel[i] ? Quaternion.Euler(0f, steer, 0f) : Quaternion.identity) * Quaternion.Euler(spin, 0f, 0f);
        }

        /// <summary>Sets the truck on the land at a spot, tipped with the slope under its axles.</summary>
        void Place(Vector3 at, Vector3 fwd)
        {
            fwd = Flat(fwd).normalized;
            Vector3 f = at + fwd * (wheelbase * 0.5f), b = at - fwd * (wheelbase * 0.5f);
            f.y = Trailer.TowedTrailer.Ground(f, at.y);
            b.y = Trailer.TowedTrailer.Ground(b, at.y);
            Vector3 mid = (f + b) * 0.5f;
            truck.SetPositionAndRotation(mid, Quaternion.LookRotation((f - b).normalized, Vector3.up));
        }

        /// <summary>Clear road ahead of the bumper (m): to you, your horses and the travelers, when they are in its lane.</summary>
        float Clear(Vector3 pos, Vector3 fwd, Vector3 me)
        {
            float best = float.MaxValue;
            Vector3 right = new Vector3(fwd.z, 0f, -fwd.x);
            void See(Vector3 p, float r)
            {
                Vector3 v = Flat(p - pos);
                float ahead = Vector3.Dot(v, fwd) - frontZ;
                if (ahead < -1f || ahead > 60f) return;
                if (Mathf.Abs(Vector3.Dot(v, right)) > 1.3f + r + 0.6f) return;
                best = Mathf.Min(best, ahead);
            }
            See(me, 0.7f);
            foreach (var o in roads.Out) if (o != null && o.horse != null && o.horse.gameObject.activeInHierarchy) See(o.horse.transform.position, 0.8f);
            if (Time.time >= horsesAt || horses == null)
            {
                horsesAt = Time.time + 4f;
                horses = FindObjectsByType<RanchHorse>(FindObjectsSortMode.None);
            }
            foreach (var h in horses) if (h != null && h.gameObject.activeInHierarchy) See(h.transform.position, 0.8f);
            return best;
        }

        static Vector3 Flat(Vector3 v) { v.y = 0f; return v; }
    }
}
