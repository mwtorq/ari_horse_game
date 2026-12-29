using System;
using System.Collections.Generic;
using System.Reflection;
using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// A herd of wild horses. Each game it is put down at a random open spot a short ride from the ranch,
    /// never in town or near buildings, fences, people or water. The herd keeps together behind a lead mare:
    /// she drifts around the herd's ground, the others graze in loose spacing around her and trot to catch up
    /// when she moves on. A rider or runner who rushes them sends the whole herd off at a canter.
    /// </summary>
    public class RanchHerd : MonoBehaviour
    {
        public RanchHorse[] members = new RanchHorse[0];
        [Tooltip("Middle of the home ranch; herds are placed between minRange and maxRange from it.")]
        public Vector3 ranchCenter;
        public float minRange = 120f, maxRange = 320f;
        [Tooltip("No building, fence, person or care station closer than this to the herd's ground.")]
        public float clearRadius = 70f;
        [Tooltip("Where a horse that was tamed and brought home in an earlier game stands.")]
        public Vector3 adoptSpot;

        [Tooltip("A herd with its own range (Wild Horse Flats): it roams this circle instead of the land round the ranch.")]
        public Vector3 roamCenter;
        public float roamRadius;

        /// <summary>Other code (the world map) can veto a spot: return false for town, roads, venues, water.</summary>
        public static Func<Vector3, bool> SpotAllowed;

        static readonly List<Vector3> taken = new List<Vector3>();
        static MethodInfo worldCheck;
        static bool worldLooked;

        /// <summary>Every herd in the world, for the map (B1892).</summary>
        public static readonly List<RanchHerd> All = new List<RanchHerd>();

        /// <summary>Where the herd is now: the middle of its horses, or of its range while its land is not loaded. False
        /// once every horse of it has been tamed.</summary>
        public bool Whereabouts(out Vector3 at)
        {
            at = roamCenter;
            Vector3 sum = Vector3.zero;
            int n = 0;
            foreach (var h in members)
            {
                if (h == null || h.herd != this || h.Ridden) continue;
                sum += h.transform.position;
                n++;
            }
            if (n > 0 && placed) at = sum / n;
            return n > 0;
        }

        Vector3 ground;
        Vector3[] slots;
        Transform watcher;
        Vector3 watcherWas;
        float alarmUntil, lodAt;
        bool near = true, shown = true;
        // A far herd waits, parked and switched off, until the land under its range has streamed in (RanchMemory
        // keeps far land out of memory, so there is no ground to stand on before then).
        bool placed = true, parked;
        float placeAt, moveOnAt;
        bool Roams => roamRadius > 0f;
        readonly List<RanchHorse> waiting = new List<RanchHorse>();

        void Awake()
        {
            All.Add(this);
            slots = new Vector3[members.Length];
            for (int i = 0; i < members.Length; i++)
            {
                // Loose rings around the lead: about two horse lengths apart, nobody in a line.
                float ang = i * 137.5f * Mathf.Deg2Rad;
                float r = 4.5f + 2.6f * Mathf.Sqrt(i);
                slots[i] = new Vector3(Mathf.Sin(ang) * r, 0f, Mathf.Cos(ang) * r);
            }
            lodAt = Time.time + 1f;
            if (Roams) placed = false;
            else ground = FindGround();
            int home = 0;
            for (int i = 0; i < members.Length; i++)
            {
                var h = members[i];
                if (h == null) continue;
                h.herd = this;
                if (h.LoadTamed())
                {
                    // Brought home in an earlier game: it lives at the ranch now.
                    Put(h, adoptSpot + new Vector3((home % 3) * 3.5f, 0f, (home / 3) * 3.5f), UnityEngine.Random.Range(0f, 360f));
                    home++;
                    continue;
                }
                if (h.Tamed && h.LooseSpot(out Vector3 spot, out float yaw))
                {
                    // Tamed last time but left out on the land: it waits where you left it.
                    Put(h, spot, yaw);
                    continue;
                }
                if (placed) Put(h, ground + (i == 0 ? Vector3.zero : slots[i]), UnityEngine.Random.Range(0f, 360f));
                else waiting.Add(h);
            }
        }

        /// <summary>Puts a far herd down once its range is in reach and its land is loaded. Returns true when placed.</summary>
        bool PlaceWhenLandIsIn(Vector3 viewer)
        {
            if (Time.time < placeAt) return false;
            placeAt = Time.time + 1f;
            Vector3 flat = viewer - roamCenter;
            flat.y = 0f;
            if (flat.magnitude > roamRadius + 750f) return false;
            if (!Physics.Raycast(new Vector3(roamCenter.x, 2000f, roamCenter.z), Vector3.down, out RaycastHit hit, 4000f, ~0, QueryTriggerInteraction.Ignore) ||
                !Land(hit.collider)) return false;
            ground = FindGround();
            foreach (var h in waiting)
            {
                if (h == null || h.Ridden) continue;
                int i = Array.IndexOf(members, h);
                Put(h, ground + (i <= 0 ? Vector3.zero : slots[i]), UnityEngine.Random.Range(0f, 360f));
                if (h.herd != this) h.SetDetail(true, true);                 // tamed, no longer kept by the herd's detail
            }
            waiting.Clear();
            placed = true;
            moveOnAt = Time.time + UnityEngine.Random.Range(90f, 180f);
            lodAt = 0f;
            return true;
        }

        /// <summary>A roaming herd's ground, kept inside its range.</summary>
        Vector3 InRange(Vector3 p)
        {
            if (!Roams) return p;
            Vector3 d = p - roamCenter;
            d.y = 0f;
            float keep = Mathf.Max(roamRadius - 30f, 10f);
            return d.magnitude <= keep ? p : new Vector3(roamCenter.x, p.y, roamCenter.z) + d.normalized * keep;
        }

        void OnDestroy() { taken.Clear(); All.Remove(this); }

        static void Put(RanchHorse h, Vector3 flat, float yaw)
        {
            var body = h.GetComponent<CharacterController>();
            if (body != null) body.enabled = false;
            Vector3 p = flat;
            if (Physics.Raycast(new Vector3(flat.x, 2000f, flat.z), Vector3.down, out RaycastHit hit, 4000f, ~0, QueryTriggerInteraction.Ignore))
                p.y = hit.point.y;
            h.transform.SetPositionAndRotation(p + Vector3.up * 0.1f, Quaternion.Euler(0f, yaw, 0f));
            h.home = p;
            if (body != null) body.enabled = true;
        }

        Vector3 FindGround()
        {
            float edge = members.Length > 0 && members[0] != null ? members[0].boundsRadius : 240f;
            Vector3 edgeCenter = members.Length > 0 && members[0] != null ? members[0].boundsCenter : ranchCenter;
            // Ask for plenty of room first; settle for less only if the land is crowded.
            for (int pass = 0; pass < 3; pass++)
            {
                float clear = clearRadius * (pass == 0 ? 1f : pass == 1 ? 0.6f : 0.35f);
                for (int tries = 0; tries < 160; tries++)
                {
                    float ang = UnityEngine.Random.Range(0f, Mathf.PI * 2f);
                    // Each herd looks on its own ground: a roaming herd anywhere in its range, the others a short
                    // ride from the ranch.
                    float r = Roams ? roamRadius * Mathf.Sqrt(UnityEngine.Random.value) * 0.85f : UnityEngine.Random.Range(minRange, maxRange);
                    Vector3 p = (Roams ? roamCenter : ranchCenter) + new Vector3(Mathf.Sin(ang) * r, 0f, Mathf.Cos(ang) * r);
                    Vector3 fromEdge = p - edgeCenter;
                    fromEdge.y = 0f;
                    if (fromEdge.magnitude > edge - 25f) continue;
                    if (!Open(ref p, clear)) continue;
                    bool crowded = false;
                    foreach (var other in taken) if ((other - p).sqrMagnitude < 90f * 90f) crowded = true;
                    if (crowded) continue;
                    taken.Add(p);
                    return p;
                }
            }
            if (Roams && Physics.Raycast(new Vector3(roamCenter.x, 2000f, roamCenter.z), Vector3.down, out RaycastHit mid, 4000f, ~0, QueryTriggerInteraction.Ignore))
                return mid.point;                                                 // the middle of its range will do
            Debug.LogWarning("[Ranch] herd " + name + " found no open ground; staying where it was built");
            return transform.position;
        }

        /// <summary>Open, fairly level land with nothing built nearby.</summary>
        static bool Open(ref Vector3 p, float clear)
        {
            if (!Physics.Raycast(new Vector3(p.x, 2000f, p.z), Vector3.down, out RaycastHit hit, 4000f, ~0, QueryTriggerInteraction.Ignore)) return false;
            // Ground is a terrain or one of the world's large land meshes; anything else is something built.
            if (!Land(hit.collider) || hit.normal.y < 0.94f) return false;
            p.y = hit.point.y;
            if (SpotAllowed != null && !SpotAllowed(p)) return false;
            if (!WorldAllows(p)) return false;
            foreach (var c in Physics.OverlapSphere(p, clear, ~0, QueryTriggerInteraction.Collide))
            {
                if (Land(c)) continue;
                Vector3 size = c.bounds.size;
                bool big = Mathf.Max(size.x, size.z) > 3f;                       // buildings, fence runs, walls, water sheets
                bool cared = c.GetComponentInParent<RanchStation>() != null || c.GetComponentInParent<RanchPerson>() != null ||
                             c.GetComponentInParent<RanchPlayer>() != null;
                bool close = (c.ClosestPoint(p) - p).magnitude < 12f;            // trees and rocks: just not right on top
                if (big || cared || close) return false;
            }
            return true;
        }

        static bool Land(Collider c)
        {
            if (c is TerrainCollider) return true;
            Vector3 size = c.bounds.size;
            return c is MeshCollider && Mathf.Max(size.x, size.z) > 150f;
        }

        /// <summary>The world map, when present, answers through World.WorldZones.WildOk(Vector3).</summary>
        static bool WorldAllows(Vector3 p)
        {
            if (!worldLooked)
            {
                worldLooked = true;
                foreach (var asm in AppDomain.CurrentDomain.GetAssemblies())
                {
                    var t = asm.GetType("World.WorldZones");
                    if (t == null) continue;
                    worldCheck = t.GetMethod("WildOk", BindingFlags.Public | BindingFlags.Static, null, new[] { typeof(Vector3) }, null);
                    break;
                }
            }
            if (worldCheck == null) return true;
            try { return (bool)worldCheck.Invoke(null, new object[] { p }); }
            catch (Exception) { return true; }
        }

        RanchHorse Lead()
        {
            foreach (var h in members) if (h != null && h.herd == this && !h.Ridden) return h;
            return null;
        }

        RanchPlayer rider;

        void Update()
        {
            if (!placed && !parked)
            {
                // First frame, after every horse has started: switch the waiting ones off so they don't fall.
                parked = true;
                near = shown = false;
                foreach (var h in waiting) if (h != null) h.SetDetail(false, false);
            }
            var lead = Lead();
            if (lead == null) return;
            if (watcher == null)
            {
                if (Camera.main == null) return;
                watcher = Camera.main.transform;
                watcherWas = watcher.position;
            }
            float dt = Mathf.Max(Time.deltaTime, 0.0001f);
            Vector3 w = watcher.position;
            float pace = (w - watcherWas).magnitude / dt;
            watcherWas = w;
            if (!placed && !PlaceWhenLandIsIn(w)) return;

            // Far herds stand still and, farther yet, are not drawn: sixteen-odd horses cost too much otherwise.
            if (Time.time > lodAt)
            {
                lodAt = Time.time + 0.5f;
                float far = Vector3.Distance(w, lead.transform.position);
                bool nowNear = far < (near ? 240f : 210f), nowShown = far < (shown ? 650f : 600f);
                if (nowNear != near || nowShown != shown)
                {
                    near = nowNear;
                    shown = nowShown;
                    foreach (var h in members) if (h != null && h.herd == this) h.SetDetail(near, shown);
                }
            }
            if (!near) return;

            // A roaming herd moves on across its range every few minutes, the lead mare walking it to new grass.
            if (Roams && Time.time > moveOnAt && Time.time > alarmUntil)
            {
                moveOnAt = Time.time + UnityEngine.Random.Range(120f, 240f);
                for (int tries = 0; tries < 12; tries++)
                {
                    float ang = UnityEngine.Random.Range(0f, Mathf.PI * 2f);
                    Vector3 p = InRange(ground + new Vector3(Mathf.Sin(ang), 0f, Mathf.Cos(ang)) * UnityEngine.Random.Range(60f, 140f));
                    if (Open(ref p, clearRadius * 0.35f)) { ground = p; break; }
                }
            }

            // The lead mare keeps to the herd's ground; everyone else keeps a place near her.
            lead.home = ground;
            lead.homeRadius = 28f;
            // Their places do not swing round with her: each time she turned, the whole herd set off sideways (B1848).
            for (int i = 0; i < members.Length; i++)
            {
                var h = members[i];
                if (h == null || h == lead || h.herd != this || h.Ridden) continue;
                h.home = lead.transform.position + slots[i];
                h.homeRadius = 3f;
            }

            // Rushed at (running or riding fast, close by): the herd goes, together, away from the trouble.
            // On foot you always run (B483), so only a horse at speed alarms the herd; you can walk them down on
            // foot (user, Dec 23: "it is very hard to get near them").
            if (rider == null) rider = FindFirstObjectByType<RanchPlayer>();
            bool mounted = rider != null && rider.Mount != null;
            if (Time.time > alarmUntil && pace > (mounted ? 3.6f : 9f))
            {
                foreach (var h in members)
                {
                    if (h == null || h.herd != this || h.Ridden) continue;
                    Vector3 d = h.transform.position - w;
                    d.y = 0f;
                    if (d.magnitude > 11f) continue;
                    Vector3 away = (lead.transform.position - w);
                    away.y = 0f;
                    away = away.sqrMagnitude > 0.01f ? away.normalized : Vector3.forward;
                    ground = InRange(lead.transform.position + away * 55f);
                    foreach (var m in members) if (m != null && m.herd == this && !m.Ridden) m.Startle(ground + (m == lead ? Vector3.zero : slots[Array.IndexOf(members, m)]));
                    alarmUntil = Time.time + 9f;
                    break;
                }
            }
        }
    }
}
