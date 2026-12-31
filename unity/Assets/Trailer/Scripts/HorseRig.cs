using System.Collections;
using System.Collections.Generic;
using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace Trailer
{
    /// <summary>
    /// The truck and two-horse trailer (design point 15; backlog B313). Bought at Mark's Equipment, the rig parks
    /// on open ground by the barn. On foot:
    ///   at the trailer's ramp, leading one of your horses: "Load" puts it in (two at most); "Unload" brings them out;
    ///   at the truck: "Drive truck" (Vehicles.VehicleDrive) lets you drive it yourself, the trailer swinging along
    ///   behind (Vehicles.VehicleTrailer); "Drive to..." is the shortcut: a list of the places you have found on the
    ///   map; the rig pulls away (seen from the driver's seat), the screen fades, and it rolls in and parks there.
    /// The trailer root ("HorseRig") has its origin on the coupler; the truck is its own root ("RigTruck").
    /// The rig stays where you leave it (kept per profile), so you drive it home again. Horses in the trailer are not
    /// kept between sessions: after a restart they are back in their stalls.
    /// Models: Trailer/Resources/Trailer/HorseTrailer.fbx (Tools/blender/build_trailer.py) and, when present,
    /// Trailer/Resources/Trailer/Truck (the pickup). Loaded only once the rig is owned.
    /// Needs no scene-build step: it adds itself to the player when the ranch scene loads.
    /// </summary>
    public class HorseRig : MonoBehaviour
    {
        public const string Item = "rig";
        public const int Slots = 2;
        const float Reach = 3.2f, RollOut = 16f, RollIn = 18f, Speed = 4.5f;
        const string PosKey = "rig_park";
        static readonly string[] Skip = { "Cave", "Sea City", "Forest", "Dark Forest" };   // no road in

        RanchPlayer player;
        Transform rig, trailer, truck, ramp;
        Vehicles.VehicleDrive drive;
        Vehicles.VehicleTrailer tow;
        float truckAhead;                  // metres from the coupler forward to the truck's origin
        readonly List<Transform> wheels = new List<Transform>();
        readonly List<float> radii = new List<float>();
        float rampDown;
        Vector3 rearLocal, doorLocal, seatLocal, hitchLocal;
        float length = 12f;
        readonly List<RanchHorse> loaded = new List<RanchHorse>();
        bool nearRear, nearDoor, choosing, driving;

        /// <summary>The truck while it takes you somewhere from the "Drive to" list, and whether horses are in the trailer (Pets.PetPack).</summary>
        public static Vehicles.VehicleDrive OnTrip { get; private set; }
        /// <summary>True when the rig's truck is the heavy-duty pickup (its cab and bed are bigger; PetPack seats pets by it).</summary>
        public static bool HeavyDuty { get; private set; }

        public static bool HorsesIn { get; private set; }
        float nearAt, ownedAt, fade;
        string said = "";
        float saidUntil;
        GUIStyle button, note, title;
        AudioSource engine;

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            SceneManager.sceneLoaded -= OnSceneLoaded;
            SceneManager.sceneLoaded += OnSceneLoaded;
        }

        static void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        {
            var p = FindFirstObjectByType<RanchPlayer>();
            if (p == null || p.GetComponent<HorseRig>() != null) return;
            p.gameObject.AddComponent<HorseRig>().player = p;
        }

        void Awake() { RanchPlayer.ExtraOver += Over; OpenMenus.Track(this, () => choosing); OnTrip = null; HorsesIn = false; }
        void OnDestroy() { RanchPlayer.ExtraOver -= Over; }

        static bool Owned => RanchWallet.Count(Item) > 0;

        // ------------------------------------------------------------------ building the rig

        bool Build()
        {
            var tp = Resources.Load<GameObject>("Trailer/HorseTrailer");
            if (tp == null) { Debug.LogWarning("[Rig] no trailer model"); return false; }
            rig = new GameObject("HorseRig").transform;
            trailer = Instantiate(tp, rig).transform;
            trailer.name = "HorseTrailer";
            trailer.localPosition = Vector3.zero;
            trailer.localRotation = Quaternion.identity;
            foreach (Transform t in trailer.GetComponentsInChildren<Transform>(true))
            {
                if (t.name.StartsWith("Ramp")) ramp = t;
                else if (t.name.StartsWith("Axle")) wheels.Add(t);
            }
            // The trailer's front (hitch) is local +Z; its body runs back to about -5.5 m.
            var b = Bounds(trailer);
            Vector3 lmin = trailer.InverseTransformPoint(b.min), lmax = trailer.InverseTransformPoint(b.max);
            float back = Mathf.Min(lmin.z, lmax.z);
            rearLocal = new Vector3(0f, 0f, back - 1.6f);
            var box = trailer.gameObject.AddComponent<BoxCollider>();
            box.center = new Vector3(0f, 1.55f, (back - 1.55f) * 0.5f);
            box.size = new Vector3(2.0f, 2.2f, Mathf.Abs(back) - 1.55f);
            hitchLocal = Vector3.zero;
            length = Mathf.Abs(back);
            if (ramp != null) rampDown = RampAngle();

            // The heavy-duty pickup hauls the trailer (B1979); the model is loaded here, so a rig bought before has it too.
            var kp = Resources.Load<GameObject>("Trailer/TruckHD") ?? Resources.Load<GameObject>("Trailer/Truck");
            HeavyDuty = kp != null && kp.name == "TruckHD";
            if (kp != null)
            {
                var root = new GameObject("RigTruck").transform;
                truck = Instantiate(kp, root).transform;
                truck.name = "Truck";
                truck.localPosition = Vector3.zero;
                truck.localRotation = Quaternion.identity;
                foreach (Transform t in truck.GetComponentsInChildren<Transform>(true))
                    if (t.name.StartsWith("Wheel_")) wheels.Add(t);      // Wheel_FL ... pivoted on their axles
                // The truck's origin is on the ground midway between its axles; its back bumper is at tback.
                var tb = Bounds(truck);
                float tback = root.InverseTransformPoint(tb.min).z, tfront = root.InverseTransformPoint(tb.max).z;
                if (tback > tfront) { float s = tback; tback = tfront; tfront = s; }
                truckAhead = 0.15f - tback;                              // tow ball just behind the bumper, over the coupler
                var hitch = new GameObject("Hitch").transform;
                hitch.SetParent(root, false);
                hitch.localPosition = new Vector3(0f, 0f, tback - 0.15f);
                length += truckAhead + tfront;
                // Driver's door on the left: facing forward (+Z), left is -X in Unity.
                doorLocal = new Vector3(-1.65f, 0f, tback + (tfront - tback) * 0.55f);
                seatLocal = new Vector3(-0.42f, 1.32f, tback + (tfront - tback) * 0.5f);
                tow = rig.gameObject.AddComponent<Vehicles.VehicleTrailer>();
                float axle = 0f; int na = 0;
                foreach (var w in wheels) if (w.name.StartsWith("Axle")) { axle += rig.InverseTransformPoint(w.position).z; na++; }
                tow.axleBack = na > 0 ? Mathf.Abs(axle / na) : 3.6f;
                tow.couplerHeight = 0f;                                   // the coupler origin sits at ground level
                drive = root.gameObject.AddComponent<Vehicles.VehicleDrive>();   // finds Wheel_* and boxes the body
                drive.displayName = "truck";
                drive.saveKey = "rig_truck";
                // Left away from the ranch overnight, the truck and trailer are back at the ranch in the morning
                // (user, Dec 23). Not while a horse rides in the trailer.
                drive.GoHome = () =>
                {
                    Vector3 home = RanchCenter(), off = drive.transform.position - home; off.y = 0f;
                    if (off.magnitude > 150f && loaded.Count == 0 && Spot(home, 16f, out Vector3 at, out float yaw)) Park(at, yaw);
                };
                drive.hitch = hitch;
                drive.trailer = tow;
                drive.driverDoor = doorLocal;
                drive.seat = seatLocal;
                drive.topSpeed = 15f;
            }
            else
            {
                // No truck model yet: you drive from the tongue (the trailer alone is a placeholder).
                doorLocal = new Vector3(-1.4f, 0f, 0.5f);
                seatLocal = new Vector3(0f, 1.6f, 1.5f);
            }
            foreach (var w in wheels) radii.Add(Mathf.Max(0.2f, Bounds(w).extents.y));
            return true;
        }

        static Bounds Bounds(Transform t)
        {
            var rs = t.GetComponentsInChildren<Renderer>(true);
            var b = rs.Length > 0 ? rs[0].bounds : new Bounds(t.position, Vector3.one);
            foreach (var r in rs) b.Encapsulate(r.bounds);
            return b;
        }

        /// <summary>The ramp's lowered angle about its hinge, with the sign that swings it away from the body.</summary>
        float RampAngle()
        {
            float floor = Mathf.Max(0.3f, ramp.localPosition.y), len = 1.08f;
            float a = 90f + Mathf.Asin(Mathf.Clamp01(floor / len)) * Mathf.Rad2Deg;
            var keep = ramp.localRotation;
            ramp.localRotation = keep * Quaternion.Euler(a, 0f, 0f);
            float z = trailer.InverseTransformPoint(Bounds(ramp).center).z;
            ramp.localRotation = keep;
            return z < ramp.localPosition.z ? a : -a;           // away from the body is further back (-Z)
        }

        void SetRamp(bool down)
        {
            if (ramp == null) return;
            if (!rampRest.HasValue) rampRest = ramp.localRotation;
            ramp.localRotation = down ? rampRest.Value * Quaternion.Euler(rampDown, 0f, 0f) : rampRest.Value;
        }
        Quaternion? rampRest;

        // ------------------------------------------------------------------ parking

        Vector3 RanchCenter()
        {
            Vector3 c = Vector3.zero; int n = 0;
            foreach (var st in RanchStall.All()) if (st != null) { c += st.transform.position; n++; }
            return n > 0 ? c / n : (player != null ? player.transform.position : Vector3.zero);
        }

        /// <summary>Flat, clear ground for the whole rig near a point, facing some way it can roll in along.</summary>
        bool Spot(Vector3 near, float minR, out Vector3 at, out float yaw, bool paved = false, bool rollIn = true)
        {
            at = near; yaw = 0f;
            for (int ring = 0; ring < 12; ring++)
            {
                float r = minR + ring * 6f;
                for (int k = 0; k < 14; k++)
                {
                    float a = (k + ring * 0.41f) / 14f * Mathf.PI * 2f;
                    var p = new Vector3(near.x + Mathf.Cos(a) * r, 0f, near.z + Mathf.Sin(a) * r);
                    for (int y = 0; y < 8; y++)
                    {
                        float yw = (y * 45f + k * 17f) % 360f;
                        if (Clear(p, yw, out Vector3 g, paved) && (!rollIn
                            || (Clear(p - Quaternion.Euler(0f, yw, 0f) * Vector3.forward * RollIn, yw, out Vector3 g0, paved) && Free(g0, yw, RollIn) >= RollIn)))
                        { at = g; yaw = yw; return true; }
                    }
                }
            }
            return false;
        }

        /// <summary>Where the rig parks at a place: open land with room to roll in, then the same on paving (the city is
        /// paved all over), then anywhere it fits, with no room to roll in. The far land is loaded first: land far from
        /// the player is switched off, and the search used to find no ground at all there (B1550).</summary>
        bool ParkAt(World.WorldMap.Place to, out Vector3 at, out float yaw, out bool rollIn)
        {
            RanchMemory.EnsureLand(to.x, to.z);
            bool home = to.name == "Your Ranch";
            Vector3 dest = home ? RanchCenter() : new Vector3(to.x, 0f, to.z);
            float minR = home ? 16f : 10f;
            rollIn = true;
            if (Spot(dest, minR, out at, out yaw) || Spot(dest, minR, out at, out yaw, true)) return true;
            rollIn = false;
            return Spot(dest, minR, out at, out yaw, true, false);
        }

        /// <summary>How far the rig can roll from a spot along a heading before it meets something. Terrain trees are
        /// part of the TerrainCollider, so the overlap test in Clear() never saw them and the truck drove through a
        /// tree (user, Dec 23): a sweep at bumper height catches trees, posts and rises alike.</summary>
        float Free(Vector3 ground, float yaw, float want)
        {
            var q = Quaternion.Euler(0f, yaw, 0f);
            float front = truck != null ? length - Mathf.Abs(rearLocal.z) + 1.6f : 1.2f;
            var from = ground + Vector3.up * 1.6f + q * new Vector3(0f, 0f, front - 1.0f);
            foreach (var hit in Physics.SphereCastAll(from, 1.0f, q * Vector3.forward, want + 1.0f, ~0, QueryTriggerInteraction.Ignore))
            {
                if (Mine(hit.collider) || hit.collider.GetComponentInParent<RanchPlayer>()) continue;
                if (hit.collider is TerrainCollider && hit.normal.y > 0.8f) continue;     // gentle ground, not a trunk
                if (hit.distance <= 0f) return 0f;
                want = Mathf.Min(want, Mathf.Max(0f, hit.distance - 1.0f));
            }
            return want;
        }

        /// <summary>The rig fits here on dry, level terrain (or paving lying on it) with nothing in the way.</summary>
        bool Clear(Vector3 p, float yaw, out Vector3 ground, bool paved = false)
        {
            ground = p;
            var q = Quaternion.Euler(0f, yaw, 0f);
            float front = truck != null ? length - Mathf.Abs(rearLocal.z) + 1.6f : 1.2f;
            float midZ = (front + rearLocal.z) * 0.5f, half = (front - rearLocal.z) * 0.5f;
            float lo = float.MaxValue, hi = float.MinValue;
            foreach (var off in new[] { new Vector3(0f, 0f, front), new Vector3(0f, 0f, rearLocal.z), new Vector3(1.2f, 0f, midZ), new Vector3(-1.2f, 0f, midZ) })
            {
                var from = p + q * off + Vector3.up * 600f;
                if (!Physics.Raycast(from, Vector3.down, out var hit, 1400f, ~0, QueryTriggerInteraction.Ignore)) return false;
                if (!(paved ? World.WorldMap.Walkable(hit) : hit.collider is TerrainCollider) || hit.normal.y < 0.95f) return false;
                if (hit.point.y < World.WorldSea.SeaLevel + 0.6f) return false;
                lo = Mathf.Min(lo, hit.point.y); hi = Mathf.Max(hi, hit.point.y);
            }
            if (hi - lo > 0.6f) return false;
            if (!Physics.Raycast(p + Vector3.up * 600f, Vector3.down, out var mid, 1400f, ~0, QueryTriggerInteraction.Ignore)) return false;
            ground = mid.point;
            var c = ground + q * new Vector3(0f, 1.6f, midZ);
            foreach (var col in Physics.OverlapBox(c, new Vector3(1.6f, 1.2f, half + 0.5f), q, ~0, QueryTriggerInteraction.Ignore))
                if (!(col is TerrainCollider) && !Mine(col) && !col.GetComponentInParent<RanchPlayer>()) return false;
            return true;
        }

        /// <summary>Stands the rig with its coupler at xz, facing yaw: the truck on its wheels, the trailer straight behind.</summary>
        void PlaceRig(Vector3 at, float yaw)
        {
            if (drive != null) { drive.Settle(at + Quaternion.Euler(0f, yaw, 0f) * Vector3.forward * truckAhead, yaw); return; }
            rig.SetPositionAndRotation(at, Quaternion.Euler(0f, yaw, 0f));
            Settle();
        }

        bool Mine(Collider c) => c != null && ((rig != null && c.transform.IsChildOf(rig)) || (drive != null && c.transform.IsChildOf(drive.transform)));

        void Park(Vector3 at, float yaw)
        {
            PlaceRig(at, yaw);
            if (drive != null) drive.SaveParked();
            RanchStore.SetText(PosKey, string.Format(System.Globalization.CultureInfo.InvariantCulture, "{0:0.00}|{1:0.00}|{2:0.0}", at.x, at.z, yaw));
            RanchStore.Flush();
        }

        /// <summary>Sits the rig on the ground under its ends and pitches it to the slope.</summary>
        void Settle()
        {
            Vector3 f = rig.TransformPoint(new Vector3(0f, 0f, 2f)), b = rig.TransformPoint(rearLocal);
            float yf = Height(f), yb = Height(b);
            Vector3 p = rig.position;
            p.y = (yf + yb) * 0.5f;
            float pitch = Mathf.Atan2(yb - yf, (f - b).magnitude) * Mathf.Rad2Deg;
            rig.SetPositionAndRotation(p, Quaternion.Euler(pitch, rig.eulerAngles.y, 0f));
        }

        float Height(Vector3 p)
        {
            var hits = Physics.RaycastAll(p + Vector3.up * 40f, Vector3.down, 120f, ~0, QueryTriggerInteraction.Ignore);
            float best = p.y; bool any = false; float d = float.MaxValue;
            foreach (var h in hits)
            {
                if (Mine(h.collider)) continue;
                if (h.distance < d) { d = h.distance; best = h.point.y; any = true; }
            }
            return any ? best : p.y;
        }

        void Place()
        {
            if (rig == null && !Build()) return;
            if (drive != null && drive.RestoreParked()) return;      // where you last drove it
            string s = RanchStore.GetText(PosKey, "");
            var bits = s.Split('|');
            var inv = System.Globalization.CultureInfo.InvariantCulture;
            if (bits.Length == 3 && float.TryParse(bits[0], System.Globalization.NumberStyles.Float, inv, out float x)
                && float.TryParse(bits[1], System.Globalization.NumberStyles.Float, inv, out float z)
                && float.TryParse(bits[2], System.Globalization.NumberStyles.Float, inv, out float yw))
            {
                PlaceRig(new Vector3(x, 0f, z), yw);
                return;
            }
            if (Spot(RanchCenter(), 16f, out Vector3 at, out float yaw)) Park(at, yaw);
            else PlaceRig(RanchCenter() + new Vector3(18f, 0f, 0f), 0f);
        }

        // ------------------------------------------------------------------ play

        void Update()
        {
            if (player == null) player = GetComponent<RanchPlayer>();
            if (rig == null)
            {
                if (Time.unscaledTime > ownedAt) { ownedAt = Time.unscaledTime + 2f; if (Owned) { Place(); if (rig != null) Say("Your truck and trailer are parked by the barn."); } }
                return;
            }
            if (pick != null) { var to = pick; pick = null; if (!driving) StartCoroutine(Drive(to)); }
            if (driving || Time.time < nearAt) return;
            nearAt = Time.time + 0.2f;
            nearRear = nearDoor = false;
            // Parked where a new wing of the barn went up: it is moved to open ground (B1852).
            if (Vehicles.VehicleDrive.Current == null && (RanchWing.At(rig.position, 3f) != null || RanchWing.At(rig.TransformPoint(rearLocal), 2f) != null)
                && Spot(RanchCenter(), 22f, out Vector3 clear, out float turned)) Park(clear, turned);
            if (player == null || player.Riding || Vehicles.VehicleDrive.Current != null) { choosing = false; SetRamp(false); return; }
            Vector3 me = transform.position;
            nearRear = Flat(me - rig.TransformPoint(rearLocal)) < Reach;
            nearDoor = Flat(me - Door()) < Reach;
            if (!nearDoor) choosing = false;
            SetRamp(nearRear && (Led() != null || loaded.Count > 0));
        }

        static float Flat(Vector3 v) { v.y = 0f; return v.magnitude; }

        RanchHorse Led()
        {
            foreach (var h in FindObjectsByType<RanchHorse>(FindObjectsSortMode.None))
                if (h != null && h.Tamed && h.Leader == transform) return h;
            return null;
        }

        void Load(RanchHorse h)
        {
            if (loaded.Count >= Slots) { Say("The trailer is full: it carries two horses."); return; }
            h.Lead(null);
            var f = typeof(RanchPlayer).GetField("leading", System.Reflection.BindingFlags.Instance | System.Reflection.BindingFlags.NonPublic);
            if (f != null && player != null && (Object)f.GetValue(player) == h) f.SetValue(player, null);
            h.gameObject.SetActive(false);
            loaded.Add(h);
            HorsesIn = true;
            Say($"{Name(h)} walks up the ramp into the trailer. ({loaded.Count}/{Slots})");
        }

        void Unload()
        {
            var q = rig.rotation;
            for (int i = 0; i < loaded.Count; i++)
            {
                var h = loaded[i];
                if (h == null) continue;
                Vector3 p = rig.TransformPoint(rearLocal + new Vector3(i == 0 ? -1.2f : 1.2f, 0f, -1.5f));
                p.y = Height(p) + 0.1f;
                h.gameObject.SetActive(true);
                h.PlaceAt(p);
                h.transform.rotation = Quaternion.Euler(0f, rig.eulerAngles.y + 180f, 0f);
                h.Lead(null);
            }
            Say(loaded.Count == 1 ? $"{Name(loaded[0])} backs down the ramp." : "Your horses back down the ramp.");
            loaded.Clear();
            HorsesIn = false;
            RanchHorse.Roster++;
        }

        static string Name(RanchHorse h) => h.Needs != null ? h.Needs.displayName : "Your horse";

        static bool stillAll;        // CI stills and checks: as if every place were found

        /// <summary>Found places on the world map (WorldMap keeps which), minus those with no road in.</summary>
        List<World.WorldMap.Place> Places()
        {
            var list = new List<World.WorldMap.Place>();
            var map = FindFirstObjectByType<World.WorldMap>();
            if (map == null) return list;
            var found = typeof(World.WorldMap).GetMethod("Found", System.Reflection.BindingFlags.Instance | System.Reflection.BindingFlags.NonPublic);
            for (int i = 0; i < map.places.Length; i++)
            {
                var pl = map.places[i];
                if (pl == null || pl.hidden || System.Array.IndexOf(Skip, pl.name) >= 0) continue;
                bool ok = stillAll || found == null || (bool)found.Invoke(map, new object[] { i }) || pl.name == "Your Ranch";
                if (ok) list.Add(pl);
            }
            return list;
        }

        IEnumerator Drive(World.WorldMap.Place to)
        {
            driving = true;
            OnTrip = drive;
            choosing = false;
            trouble = "";
            Say("Driving to " + to.Shown + "...");
            yield return null;                                       // a frame for the words before the far land loads
            Vector3 at = Vector3.zero; float yaw = 0f; bool rollIn = true, ok = false;
            for (int attempt = 0; attempt < 4 && !ok; attempt++)
            {
                if (attempt > 0) yield return null;                  // the land settles over a few frames
                try { ok = ParkAt(to, out at, out yaw, out rollIn); }
                catch (System.Exception e) { Debug.LogWarning("[Rig] drive to " + to.name + ": " + e); }
            }
            if (!ok)
            {
                // Say so on the list itself, still open, so another place can be picked.
                Debug.LogWarning("[Rig] drive to " + to.name + ": nowhere to park");
                driving = false;
                OnTrip = null;
                said = "";
                choosing = true;
                trouble = "No room to park at " + to.Shown + ". Pick another place.";
                yield break;
            }
            SetRamp(false);
            player.enabled = false;
            var body = player.GetComponent<CharacterController>();
            if (body != null) body.enabled = false;
            Sound(true);
            // Pull away, seen from the driver's seat.
            Transform t0f = drive != null ? drive.transform : rig;
            float outLen = Free(t0f.position, t0f.eulerAngles.y, RollOut);   // stop short of a tree or post ahead
            if (outLen > 1f) yield return Roll(outLen, true);
            for (fade = 0f; fade < 1f; fade += Time.deltaTime / 0.8f) yield return null;
            fade = 1f;
            // Arrive: start back along the parking line and roll in.
            RanchMemory.EnsureLand(to.x, to.z);                      // it may have been put away again on the way
            PlaceRig(rollIn ? at - Quaternion.Euler(0f, yaw, 0f) * Vector3.forward * RollIn : at, yaw);
            Seat();
            Physics.SyncTransforms();
            yield return null;
            Sound(true);
            var roll = rollIn ? StartCoroutine(Roll(RollIn, false)) : null;
            while (fade > 0f) { fade -= Time.deltaTime / 0.8f; yield return null; }
            fade = 0f;
            if (roll != null) yield return roll;
            Park(at, yaw);
            // Out of the driver's door.
            Vector3 door = Door();
            door.y = Height(door) + 0.1f;
            // facing the place you drove to (B1477: every arrival faces the landmark)
            float look = World.WorldMap.FaceLandmark(to, door, yaw - 90f);
            player.transform.SetPositionAndRotation(door, Quaternion.Euler(0f, look, 0f));
            player.SetSafeSpot(door);
            if (body != null) body.enabled = true;
            player.enabled = true;
            player.FaceArrival(look);
            Physics.SyncTransforms();
            driving = false;
            OnTrip = null;
            player.Did("trailer");
            Say((to.name == "Your Ranch" ? "Home at the ranch." : "Parked at " + to.Shown + ".") + (loaded.Count > 0 ? " Unload at the ramp." : ""));
        }

        IEnumerator Roll(float distance, bool easeIn)
        {
            float gone = 0f;
            while (gone < distance)
            {
                float k = gone / distance;
                float v = Speed * (easeIn ? Mathf.Clamp(k * 3f + 0.25f, 0.25f, 1f) : Mathf.Clamp((1f - k) * 2.5f + 0.15f, 0.15f, 1f));
                float step = v * Time.deltaTime;
                if (drive != null)
                {
                    Vector3 f = drive.transform.forward; f.y = 0f;
                    drive.Pose(drive.transform.position + f.normalized * step, f, out var pos, out var rot);
                    drive.transform.SetPositionAndRotation(pos, rot);
                    tow.Follow(drive, false);
                }
                else
                {
                    Vector3 ahead = rig.position + rig.forward * step;
                    rig.position = new Vector3(ahead.x, rig.position.y, ahead.z);
                    Settle();
                }
                for (int i = 0; i < wheels.Count; i++) wheels[i].Rotate(Vector3.right, step / radii[i] * Mathf.Rad2Deg, Space.Self);
                Seat();
                gone += step;
                yield return null;
            }
        }

        void Seat()
        {
            Transform t = drive != null ? drive.transform : rig;
            player.transform.SetPositionAndRotation(t.TransformPoint(seatLocal) - Vector3.up * 1.0f, Quaternion.Euler(0f, t.eulerAngles.y, 0f));
        }

        Vector3 Door() => drive != null ? drive.transform.TransformPoint(doorLocal) : rig.TransformPoint(doorLocal);

        void Sound(bool on)
        {
            if (engine == null)
            {
                var clip = Resources.Load<AudioClip>("Sound/Opening/Car/arrive_01");
                if (clip == null) return;
                engine = rig.gameObject.AddComponent<AudioSource>();
                engine.clip = clip;
                engine.spatialBlend = 0.6f;
                engine.volume = 0.8f;
            }
            if (on) { engine.Stop(); engine.Play(); } else engine.Stop();
        }

        void Say(string s) { said = s; saidUntil = Time.time + 4.5f; }

        // ------------------------------------------------------------------ screen

        static float H => Mathf.Max(44f, Ranch.RanchHud.ButtonBase * 0.12f);
        static Rect Slot(int col) => Ranch.RanchHud.Side(new Rect(H * 0.5f + col * H * 2.9f, GameScreen.height * 0.42f + H * 1.25f, H * 2.7f, H));

        static Rect PanelRect()
        {
            float w = Mathf.Min(Ranch.RanchHud.PanelWidth(0.6f), GameScreen.height * 1.1f), h = GameScreen.height * 0.8f;
            return Ranch.RanchHud.Centered(w, h);
        }

        bool Over(Vector2 gui)
        {
            if (driving || choosing) return true;
            if (Vehicles.VehicleDrive.Current != null) return false;
            if (!nearRear && !nearDoor) return false;
            return Slot(0).Contains(gui) || Slot(1).Contains(gui);
        }

        void OnGUI()
        {
            GUI.depth = choosing ? -12 : 0;                   // an open panel is in front of the HUD, so nothing of it draws over the panel (B1431)
            if (RanchMap.IsOpen) return;
            if (button == null)
            {
                button = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
                note = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
                title = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
            }
            int u = Mathf.Max(12, Ranch.RanchHud.FontBase / 34);
            button.fontSize = Mathf.RoundToInt(u * 0.95f); note.fontSize = u; title.fontSize = Mathf.RoundToInt(u * 1.25f);

            if (fade > 0f)
            {
                GUI.color = new Color(0f, 0f, 0f, fade);
                GUI.DrawTexture(new Rect(0, 0, GameScreen.width, GameScreen.height), Texture2D.whiteTexture);
                GUI.color = Color.white;
            }
            if (rig != null && !driving && player != null && !player.Riding && Vehicles.VehicleDrive.Current == null)
            {
                if (choosing) Destinations(u);
                else if (nearRear)
                {
                    var led = Led();
                    int col = 0;
                    if (led != null && loaded.Count < Slots && Ranch.RanchHud.Button(Slot(col++), $"Load {Name(led)}\n({loaded.Count}/{Slots} in)", button)) Load(led);
                    if (loaded.Count > 0 && Ranch.RanchHud.Button(Slot(col), loaded.Count == 1 ? $"Unload {Name(loaded[0])}" : "Unload both", button)) Unload();
                    if (led == null && loaded.Count == 0) { GUI.enabled = false; Ranch.RanchHud.Button(Slot(0), "Trailer\nlead a horse here", button); GUI.enabled = true; }
                }
                else if (nearDoor && Ranch.RanchHud.Button(Slot(0), truck != null ? "Drive to..." : "Drive the rig", button)) OpenList();
            }
            if (Time.time < saidUntil && said.Length > 0)
            {
                var r = new Rect(GameScreen.width * 0.2f, GameScreen.height * 0.2f, GameScreen.width * 0.6f, u * 2.6f);
                GUI.color = Color.white;
                Ranch.RanchHud.Notice(r, said, note);
            }
        }

        // The "Drive to" list as it was when opened: nearest place first.
        readonly List<(World.WorldMap.Place place, string words)> choices = new List<(World.WorldMap.Place place, string words)>();
        World.WorldMap.Place pick;           // tapped on the list; Update sets off
        Vector2 listAt;
        string trouble = "";

        void OpenList()
        {
            choosing = true;
            listAt = Vector2.zero;
            trouble = "";
            choices.Clear();
            Vector3 me = rig.position;
            var near = new List<(float km, World.WorldMap.Place place)>();
            foreach (var pl in Places())
            {
                float km = new Vector2(pl.x - me.x, pl.z - me.z).magnitude / 1000f;
                if (km >= 0.12f) near.Add((km, pl));                 // not where you are now
            }
            near.Sort((a, b) => a.km.CompareTo(b.km));
            foreach (var n in near) choices.Add((n.place, $"{n.place.Shown}   ({n.km / 1.60934f:0.0} mi)"));
        }

        // Every place gets a button of full size, in a list that scrolls by finger. The rows used to share one fixed
        // height, so with most of the map found each was a few pixels tall and its words were gone (user, Dec 25 2026:
        // "Drive To doesn't work / Looks like a piece of paper but nothing comes up"; B1550).
        void Destinations(int u)
        {
            Rect p = PanelRect();
            GUI.color = new Color(0.08f, 0.06f, 0.05f, 1f);
            Ranch.RanchHud.Shape(p, Texture2D.whiteTexture);
            GUI.color = Color.white;
            float pad = u * 0.9f, bh = Mathf.Max(48f, Mathf.Max(u * 2.2f, Ranch.RanchHud.ButtonBase * 0.075f));
            float th = u * (trouble.Length > 0 ? 3.2f : 1.8f);
            Ranch.RanchHud.Label(new Rect(p.x + pad, p.y + pad, p.width - pad * 2f, th), trouble.Length > 0 ? trouble : "Drive to", title);
            float top = p.y + pad + th + pad * 0.5f;
            var view = new Rect(p.x + pad, top, p.width - pad * 2f, p.yMax - pad * 2f - bh - top);
            if (choices.Count == 0)
                Ranch.RanchHud.Label(view, "No places to drive to yet. Places you find on the map show up here.", note);
            else
            {
                float row = bh * 1.12f;
                listAt = Ranch.RanchHud.BeginScroll(view, listAt, new Rect(0f, 0f, view.width, choices.Count * row));
                for (int i = 0; i < choices.Count; i++)
                    if (Ranch.RanchHud.Button(new Rect(0f, i * row, view.width, bh), choices[i].words, button)) pick = choices[i].place;
                Ranch.RanchHud.EndScroll();
            }
            float cw = Mathf.Max(p.width * 0.3f, bh * 2.4f);
            if (Ranch.RanchHud.Button(new Rect(p.center.x - cw * 0.5f, p.yMax - pad - bh, cw, bh), "Close", button)) choosing = false;
        }

#if UNITY_EDITOR
        /// <summary>CI stills (Trailer.EditorTools.TrailerShots): the list open with every place found.</summary>
        public void StillOpen(RanchPlayer p, Vector3 at, float scrolled)
        {
            stillAll = true;
            player = p;
            if (rig == null) rig = new GameObject("RigStill").transform;
            rig.position = at;
            pick = null;
            OpenList();
            stillAll = false;
            listAt = new Vector2(0f, scrolled);
        }
        public bool StillPicked => pick != null;
        public bool StillChoosing => choosing;
        public string StillRow(int i) => i < choices.Count ? choices[i].words : "no row " + i;
        public int StillRows => choices.Count;
        public void StillEnd()
        {
            if (drive != null) DestroyImmediate(drive.gameObject);
            if (rig != null) DestroyImmediate(rig.gameObject);
        }

        /// <summary>The build's check of the drives: the places on the list with nowhere to park (B1550).</summary>
        public List<string> CheckDrives(RanchPlayer p, out int tried)
        {
            player = p;
            stillAll = true;
            tried = 0;
            var bad = new List<string>();
            if (!Build()) { stillAll = false; bad.Add("no trailer model"); return bad; }
            Physics.SyncTransforms();
            foreach (var pl in Places())
            {
                tried++;
                if (!ParkAt(pl, out _, out _, out bool roll)) bad.Add(pl.Shown);
                else if (!roll) Debug.Log($"[Trailer] drive check: {pl.Shown} has room to park but not to roll in");
            }
            stillAll = false;
            return bad;
        }
#endif
    }
}
