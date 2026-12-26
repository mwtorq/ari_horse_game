using System.Collections.Generic;
using Ranch;
using UnityEngine;

namespace Vehicles
{
    /// <summary>
    /// Free driving for the game's road vehicles (the family car from the opening, the truck that pulls the horse
    /// trailer). Walk up to the driver's door and tap Drive. One finger is the stick, as on foot: push up to go,
    /// down to brake and then reverse, left and right to steer. Two fingers swing the chase camera round. Get out
    /// puts you back on your feet by the driver's door. The vehicle sits on the ground at its four wheels, stops
    /// against anything solid, and remembers where it was parked (RanchStore, per profile).
    ///
    /// A vehicle model faces +Z with its wheels on y = 0 and wheel objects named Wheel_FL, Wheel_FR, Wheel_RL,
    /// Wheel_RR pivoted on their axles (found by name when not set). For towing, set hitch (a point at the tow
    /// ball) and trailer; the trailer turns about the hitch.
    /// Code hooks: Enter(player), Exit(), Driving, Current, and the Entered/Exited events.
    /// </summary>
    public class VehicleDrive : MonoBehaviour
    {
        public string saveKey = "";                 // "" = not saved
        public Transform[] wheels = new Transform[0];
        public bool[] front = new bool[0];
        public float wheelRadius = 0.38f, wheelbase = 2.7f, track = 1.6f;
        public float topSpeed = 17f, reverseSpeed = 5f, accel = 4.2f, brake = 9f, coast = 1.4f, steerMax = 34f;
        public Vector3 driverDoor = new Vector3(-1.45f, 0f, 0.25f);    // local, beside the driver's door
        public Vector3 seat = new Vector3(-0.38f, 1.2f, -0.15f);        // local, the driver's eyes
        public Transform hitch;
        public VehicleTrailer trailer;
        public string displayName = "car";

        public static VehicleDrive Current { get; private set; }
        public static readonly List<VehicleDrive> All = new List<VehicleDrive>();
        public static event System.Action<VehicleDrive> Entered, Exited;
        public bool Driving => Current == this;
        public float Speed => speed;

        RanchPlayer player;
        CharacterController body;
        Transform view, viewParent;
        Vector3 viewLocalPos; Quaternion viewLocalRot;
        float speed, steer, spin, camYaw, camYawSmooth, saveAt;
        readonly CameraView.ViewSolver viewSolver = new CameraView.ViewSolver { shortest = 2.5f };
        Quaternion[] rest;
        Collider[] own;
        BoxCollider box;
        readonly Collider[] hits = new Collider[16];

        // Touch stick
        int stickFinger = -1;
        Vector2 stickOrigin, stickNow;
        readonly HashSet<int> buttonFingers = new HashSet<int>();
        GUIStyle btn, note;
        string edgeWords = "";
        float edgeUntil;

        void Awake()
        {
            if (wheels == null || wheels.Length == 0) FindWheels();
            rest = new Quaternion[wheels.Length];
            for (int i = 0; i < wheels.Length; i++) rest[i] = wheels[i] != null ? wheels[i].localRotation : Quaternion.identity;
            EnsureCollider();
        }

        void OnEnable()
        {
            if (!All.Contains(this)) All.Add(this);
            RanchPlayer.ExtraOver -= OverButton;
            RanchPlayer.ExtraOver += OverButton;
        }

        void OnDisable()
        {
            All.Remove(this);
            if (All.Count == 0) RanchPlayer.ExtraOver -= OverButton;
            if (Driving) Exit();
        }

        void FindWheels()
        {
            var w = new List<Transform>(); var f = new List<bool>();
            foreach (var n in new[] { "Wheel_FL", "Wheel_FR", "Wheel_RL", "Wheel_RR" })
            {
                var t = FindDeep(transform, n);
                if (t != null) { w.Add(t); f.Add(n.StartsWith("Wheel_F")); }
            }
            wheels = w.ToArray(); front = f.ToArray();
            if (wheels.Length == 4)
            {
                Vector3 a = transform.InverseTransformPoint(wheels[0].position), b = transform.InverseTransformPoint(wheels[2].position);
                Vector3 c = transform.InverseTransformPoint(wheels[1].position);
                wheelbase = Mathf.Max(1.5f, Mathf.Abs(a.z - b.z));
                track = Mathf.Max(1f, Mathf.Abs(a.x - c.x));
                wheelRadius = Mathf.Max(0.2f, a.y);
            }
        }

        static Transform FindDeep(Transform t, string n)
        {
            if (t.name == n) return t;
            foreach (Transform c in t) { var r = FindDeep(c, n); if (r != null) return r; }
            return null;
        }

        /// <summary>A box round the body (not the wheels' bottom few centimetres), so people walk round it.</summary>
        void EnsureCollider()
        {
            own = GetComponentsInChildren<Collider>(true);
            if (own.Length > 0) return;
            var rs = GetComponentsInChildren<Renderer>(true);
            if (rs.Length == 0) return;
            var b = new Bounds(transform.InverseTransformPoint(rs[0].bounds.center), Vector3.zero);
            foreach (var r in rs)
            {
                if (trailer != null && r.transform.IsChildOf(trailer.transform)) continue;
                var wb = r.bounds;
                for (int i = 0; i < 8; i++)
                    b.Encapsulate(transform.InverseTransformPoint(wb.center + Vector3.Scale(wb.extents, new Vector3((i & 1) * 2 - 1, (i & 2) - 1, (i & 4) / 2 - 1))));
            }
            box = gameObject.AddComponent<BoxCollider>();
            float bottom = Mathf.Max(b.min.y, 0.12f);
            box.center = new Vector3(b.center.x, (bottom + b.max.y) * 0.5f, b.center.z);
            box.size = new Vector3(b.size.x * 0.96f, b.max.y - bottom, b.size.z * 0.97f);
            own = GetComponentsInChildren<Collider>(true);
        }

        // ------------------------------------------------------------------ saved spot

        /// <summary>Puts the vehicle where it was last parked, if it was saved; returns false if nothing saved.</summary>
        public bool RestoreParked()
        {
            if (string.IsNullOrEmpty(saveKey) || RanchStore.GetInt(saveKey + "_set", 0) == 0) return false;
            // The height is kept too: the ground here may not be loaded yet when the game starts (far land
            // streams in), and a vehicle stood at height 0 ended up under the ground ("the car is gone").
            var p = new Vector3(RanchStore.GetFloat(saveKey + "_x", 0f), RanchStore.GetFloat(saveKey + "_y", 0f), RanchStore.GetFloat(saveKey + "_z", 0f));
            float yaw = RanchStore.GetFloat(saveKey + "_yaw", 0f);
            Settle(p, yaw);
            return true;
        }

        public void SaveParked()
        {
            if (string.IsNullOrEmpty(saveKey)) return;
            RanchStore.SetInt(saveKey + "_set", 1);
            RanchStore.SetFloat(saveKey + "_x", transform.position.x);
            RanchStore.SetFloat(saveKey + "_z", transform.position.z);
            RanchStore.SetFloat(saveKey + "_y", transform.position.y);
            RanchStore.SetFloat(saveKey + "_yaw", transform.eulerAngles.y);
        }

        /// <summary>Stands the vehicle on the ground at x, z facing yaw (degrees).</summary>
        public void Settle(Vector3 xz, float yaw)
        {
            Pose(xz, Quaternion.Euler(0f, yaw, 0f) * Vector3.forward, out var pos, out var rot);
            transform.SetPositionAndRotation(pos, rot);
            if (trailer != null) trailer.Follow(this, true);
        }

        // ------------------------------------------------------------------ getting in and out

        public bool CanEnter(RanchPlayer p)
        {
            if (p == null || Current != null || !p.enabled || p.Riding) return false;
            Vector3 door = transform.TransformPoint(driverDoor);
            Vector3 d = p.transform.position - door; d.y = 0f;
            Vector3 c = p.transform.position - transform.position; c.y = 0f;
            return d.magnitude < 2.4f || c.magnitude < 3.4f;
        }

        public void Enter(RanchPlayer p)
        {
            if (p == null || Current != null) return;
            player = p;
            body = p.GetComponent<CharacterController>();
            view = p.view != null ? p.view : (Camera.main != null ? Camera.main.transform : null);
            if (view != null)
            {
                viewParent = view.parent; viewLocalPos = view.localPosition; viewLocalRot = view.localRotation;
                view.SetParent(null, true);
            }
            p.enabled = false;
            if (body != null) body.enabled = false;
            Current = this;
            speed = 0f; camYaw = 0f; camYawSmooth = 0f; viewSolver.Reset();
            Entered?.Invoke(this);
        }

        public void Exit()
        {
            if (Current != this) return;
            Current = null;
            speed = 0f;
            if (player != null)
            {
                Vector3 door = transform.TransformPoint(driverDoor);
                door.y = Ground(door) + 0.05f;
                player.transform.position = door;
                player.transform.rotation = Quaternion.Euler(0f, transform.eulerAngles.y, 0f);
                if (body != null) body.enabled = true;
                if (view != null)
                {
                    view.SetParent(viewParent, false);
                    view.localPosition = viewLocalPos;
                    view.localRotation = viewLocalRot;
                }
                player.enabled = true;
            }
            SaveParked();
            RanchStore.Flush();
            Exited?.Invoke(this);
            player = null;
        }

        // ------------------------------------------------------------------ driving

        /// <summary>Called at the start of each new game day while the vehicle is not being driven; its owner puts it back
        /// at the ranch if it was left away (user, Dec 23: a car left somewhere overnight is "returned to the ranch").</summary>
        public System.Action GoHome;
        int dayWas = -1;
        float dayCheckAt, groundCheckAt;

        static float TerrainUnder(Vector3 p)
        {
            foreach (var t in Terrain.activeTerrains)
            {
                if (t == null || t.terrainData == null) continue;
                var o = t.transform.position; var sz = t.terrainData.size;
                if (p.x >= o.x && p.x <= o.x + sz.x && p.z >= o.z && p.z <= o.z + sz.z) return t.SampleHeight(p) + o.y;
            }
            return float.NegativeInfinity;
        }

        void Update()
        {
            if (Time.unscaledTime > dayCheckAt)
            {
                dayCheckAt = Time.unscaledTime + 2f;
                var clock = RanchClock.Instance;
                if (clock != null)
                {
                    if (dayWas < 0) dayWas = clock.day;
                    else if (clock.day != dayWas)
                    {
                        dayWas = clock.day;
                        if (!Driving && GoHome != null)
                        {
                            try { GoHome(); SaveParked(); }
                            catch (System.Exception e) { Debug.LogWarning("[Vehicles] going home failed: " + e.Message); }
                        }
                    }
                }
            }
            if (!Driving && Time.unscaledTime > groundCheckAt)
            {
                // Parked, never under the ground: once the land under it has loaded, a vehicle below it (an old
                // save, or one stood before the land streamed in) is stood back on it.
                groundCheckAt = Time.unscaledTime + 2f;
                float g = TerrainUnder(transform.position);
                if (!float.IsNegativeInfinity(g) && transform.position.y < g - 0.4f)
                {
                    Debug.Log($"[Vehicles] {displayName} was under the ground at {transform.position}; stood back on it");
                    Settle(new Vector3(transform.position.x, g, transform.position.z), transform.eulerAngles.y);
                    SaveParked();
                }
            }
            if (!Driving) return;
            float dt = Mathf.Min(Time.deltaTime, 0.05f);
            Vector2 stick = Vector2.zero, look = Vector2.zero;
            ReadInput(ref stick, ref look);

            // Throttle, brake, reverse; steering eases in and back to centre.
            float want = stick.y;
            if (want > 0.05f) speed = speed < 0f ? Mathf.MoveTowards(speed, 0f, brake * dt) : Mathf.MoveTowards(speed, topSpeed * want, accel * dt);
            else if (want < -0.05f) speed = speed > 0.2f ? Mathf.MoveTowards(speed, 0f, brake * dt * -want) : Mathf.MoveTowards(speed, -reverseSpeed * -want, accel * 0.6f * dt);
            else speed = Mathf.MoveTowards(speed, 0f, coast * dt);
            float steerWant = stick.x * steerMax * Mathf.Lerp(1f, 0.45f, Mathf.Abs(speed) / topSpeed);
            steer = Mathf.MoveTowards(steer, steerWant, 90f * dt);

            // Bicycle model: turn about the rear axle.
            Vector3 fwd = transform.forward; fwd.y = 0f; fwd.Normalize();
            float yawRate = speed / wheelbase * Mathf.Tan(steer * Mathf.Deg2Rad) * Mathf.Rad2Deg;
            Vector3 newFwd = Quaternion.Euler(0f, yawRate * dt, 0f) * fwd;
            Vector3 xz = transform.position + newFwd * speed * dt;
            Pose(xz, newFwd, out var pos, out var rot);
            if (Blocked(pos, rot))
            {
                speed = -speed * 0.15f;      // a soft knock back off whatever it ran into
            }
            else
            {
                transform.SetPositionAndRotation(pos, rot);
                Roll(speed * dt);
            }
            if (trailer != null) trailer.Follow(this, false);

            // The player rides along (so whatever looks for the player finds them in the car).
            if (player != null) player.transform.position = transform.TransformPoint(seat) - Vector3.up * 1.1f;

            // Chase camera: behind and above, swung round by two fingers. It stays at the angle you set (B1408):
            // the view solver leaves it only to get round something in the way and comes back to it once clear.
            camYaw = Mathf.Clamp(camYaw + look.x * 0.25f, -170f, 170f);
            camYawSmooth = Mathf.Lerp(camYawSmooth, camYaw, 1f - Mathf.Exp(-8f * dt));
            if (view != null)
            {
                float back = trailer != null ? 13f : 7.2f, high = trailer != null ? 3.6f : 2.6f;
                Vector3 behind = Quaternion.Euler(0f, camYawSmooth, 0f) * -fwd;
                Vector3 cp = transform.position + behind * back + Vector3.up * high;
                cp.y = Mathf.Max(cp.y, Ground(cp) + 1.2f);
                // Buildings, walls, hills and tree crowns never come between the camera and the truck (B561).
                Vector3 roof = transform.position + Vector3.up * 1.8f;
                Vector3 off = cp - roof;
                float far = off.magnitude;
                Vector3 offDir = off / Mathf.Max(0.01f, far);
                float offYaw = Mathf.Atan2(-offDir.x, -offDir.z) * Mathf.Rad2Deg;
                float offPitch = Mathf.Asin(Mathf.Clamp(offDir.y, -1f, 1f)) * Mathf.Rad2Deg;
                Vector3 solved = viewSolver.Solve(roof, offYaw, offPitch, far, transform, trailer != null ? trailer.transform : null, dt);
                view.position = Vector3.Lerp(view.position, solved, 1f - Mathf.Exp(-6f * dt));
                Vector3 eased = view.position - roof;
                if (viewSolver.WallFree(roof, eased.normalized, eased.magnitude, transform, trailer != null ? trailer.transform : null, out _) < eased.magnitude - 0.1f)
                    view.position = solved;                    // never let the easing carry it through a wall
                view.rotation = Quaternion.Slerp(view.rotation, Quaternion.LookRotation(transform.position + Vector3.up * 1.1f + fwd * 4f - view.position), 1f - Mathf.Exp(-8f * dt));
            }
            if (Time.unscaledTime > saveAt) { saveAt = Time.unscaledTime + 5f; SaveParked(); }
        }

        void Roll(float metres)
        {
            if (rest == null || rest.Length != wheels.Length) Awake();
            spin = Mathf.Repeat(spin + metres / Mathf.Max(0.05f, wheelRadius) * Mathf.Rad2Deg, 360f);
            for (int i = 0; i < wheels.Length; i++)
            {
                if (wheels[i] == null) continue;
                var st = i < front.Length && front[i] ? Quaternion.AngleAxis(steer, Vector3.up) : Quaternion.identity;
                wheels[i].localRotation = st * Quaternion.AngleAxis(spin, Vector3.right) * rest[i];
            }
        }

        /// <summary>The pose at xz heading fwd: on the ground at the four wheels, pitched and rolled to it.</summary>
        public void Pose(Vector3 xz, Vector3 fwd, out Vector3 pos, out Quaternion rot)
        {
            fwd.y = 0f; fwd = fwd.sqrMagnitude > 1e-6f ? fwd.normalized : Vector3.forward;
            var r = Vector3.Cross(Vector3.up, fwd);
            Vector3 fr = xz + fwd * wheelbase * 0.5f, bk = xz - fwd * wheelbase * 0.5f, lt = xz - r * track * 0.5f, rt = xz + r * track * 0.5f;
            fr.y = Ground(fr); bk.y = Ground(bk); lt.y = Ground(lt); rt.y = Ground(rt);
            var f2 = (fr - bk).normalized;
            var r2 = (rt - lt).normalized;
            var up = Vector3.Cross(f2, r2).normalized;
            if (up.y < 0f) up = -up;
            pos = new Vector3(xz.x, (fr.y + bk.y + lt.y + rt.y) * 0.25f, xz.z);
            rot = Quaternion.LookRotation(f2, up);
        }

        /// <summary>Ground height under p: the terrain there, else the highest solid surface that is not this vehicle.</summary>
        public float Ground(Vector3 p)
        {
            float best = float.NegativeInfinity;
            foreach (var t in Terrain.activeTerrains)
            {
                if (t == null || t.terrainData == null) continue;
                var o = t.transform.position; var sz = t.terrainData.size;
                if (p.x >= o.x && p.x <= o.x + sz.x && p.z >= o.z && p.z <= o.z + sz.z) { best = t.SampleHeight(p) + o.y; break; }
            }
            // Floors and bridges a little above the terrain (barn floor, ramps), never roofs.
            float top = (float.IsNegativeInfinity(best) ? p.y : best) + 1.2f;
            var rays = Physics.RaycastAll(new Vector3(p.x, top, p.z), Vector3.down, 2.5f, ~0, QueryTriggerInteraction.Ignore);
            foreach (var h in rays)
            {
                if (h.collider is TerrainCollider || IsOwn(h.collider) || h.collider is CharacterController) continue;
                if (h.normal.y < 0.7f) continue;
                if (h.point.y > best) best = h.point.y;
            }
            return float.IsNegativeInfinity(best) ? p.y : best;
        }

        bool IsOwn(Collider c)
        {
            if (c == null) return false;
            if (c.transform.IsChildOf(transform)) return true;
            return trailer != null && c.transform.IsChildOf(trailer.transform);
        }

        bool Blocked(Vector3 pos, Quaternion rot)
        {
            if (box == null) return false;
            Vector3 c = pos + rot * box.center;
            Vector3 half = box.size * 0.5f;
            half.y = Mathf.Max(0.1f, half.y - 0.25f);      // ignore kerbs and low grass objects
            c += rot * Vector3.up * 0.25f;
            int n = Physics.OverlapBoxNonAlloc(c, half, hits, rot, ~0, QueryTriggerInteraction.Ignore);
            for (int i = 0; i < n; i++)
            {
                var h = hits[i];
                if (h == null || IsOwn(h)) continue;
                if (h is TerrainCollider tc) { if (TreeIn(tc, c, half, rot)) return true; continue; }
                if (player != null && h.transform.IsChildOf(player.transform)) continue;
                return true;
            }
            return false;
        }

        // Terrain trees are part of the TerrainCollider, and the box always touches the ground, so the overlap test
        // above skipped every tree and the truck drove through them (user, Dec 23). Check trunks by hand instead.
        static readonly Dictionary<int, Vector3[]> trunks = new Dictionary<int, Vector3[]>();   // by TerrainData id, so
        // streamed-out tiles (RanchMemory) are not held in memory by this cache

        static bool TreeIn(TerrainCollider tc, Vector3 c, Vector3 half, Quaternion rot)
        {
            var td = tc.terrainData;
            if (td == null) return false;
            if (!trunks.TryGetValue(td.GetInstanceID(), out var list))
            {
                var inst = td.treeInstances;
                var protos = td.treePrototypes;
                list = new Vector3[inst.Length];                  // x, z in tile units (0..1), trunk radius in meters
                for (int i = 0; i < inst.Length; i++)
                {
                    float r = 0.45f;
                    var pi = inst[i].prototypeIndex;
                    if (pi >= 0 && pi < protos.Length && protos[pi].prefab != null)
                    {
                        var cap = protos[pi].prefab.GetComponent<CapsuleCollider>();
                        if (cap == null) continue;                    // a tree without a trunk collider is walk-through too
                        r = cap.radius;
                    }
                    list[i] = new Vector3(inst[i].position.x, inst[i].position.z, r * Mathf.Max(0.5f, inst[i].widthScale));
                }
                if (trunks.Count > 64) trunks.Clear();
                trunks[td.GetInstanceID()] = list;
            }
            Vector3 o = tc.transform.position, sz = td.size;
            var inv = Quaternion.Inverse(rot);
            float reach = Mathf.Max(half.x, half.z) + 1.5f;
            for (int i = 0; i < list.Length; i++)
            {
                if (list[i].z <= 0f) continue;
                float wx = o.x + list[i].x * sz.x, wz = o.z + list[i].y * sz.z;
                float dx = wx - c.x, dz = wz - c.z;
                if (Mathf.Abs(dx) > reach || Mathf.Abs(dz) > reach) continue;
                var l = inv * new Vector3(dx, 0f, dz);
                if (Mathf.Abs(l.x) < half.x + list[i].z && Mathf.Abs(l.z) < half.z + list[i].z) return true;
            }
            return false;
        }

        // ------------------------------------------------------------------ input

        void ReadInput(ref Vector2 stick, ref Vector2 look)
        {
            int active = 0, only = -1; Vector2 onlyPos = Vector2.zero, delta = Vector2.zero;
            for (int i = 0; i < Input.touchCount; i++)
            {
                var t = Input.GetTouch(i);
                bool ended = t.phase == TouchPhase.Ended || t.phase == TouchPhase.Canceled;
                if (t.phase == TouchPhase.Began && OverButton(new Vector2(t.position.x, GameScreen.height - t.position.y))) buttonFingers.Add(t.fingerId);
                if (buttonFingers.Contains(t.fingerId)) { if (ended) buttonFingers.Remove(t.fingerId); continue; }
                if (ended) continue;
                active++; only = t.fingerId; onlyPos = t.position; delta += t.deltaPosition;
            }
            if (Input.touchCount == 0) buttonFingers.Clear();
            if (active >= 2) { look += delta / active; stickFinger = -1; }
            else if (active == 1)
            {
                if (stickFinger != only) { stickFinger = only; stickOrigin = stickNow = onlyPos; }
                stickNow = onlyPos;
                float r = Mathf.Max(40f, (GameScreen.dpi > 1f ? GameScreen.dpi : 326f) * 0.42f);
                Vector2 off = stickNow - stickOrigin;
                if (off.magnitude > r) stickOrigin = stickNow - off.normalized * r;
                stick += Vector2.ClampMagnitude((stickNow - stickOrigin) / r, 1f);
            }
            else stickFinger = -1;
            if (Input.touchCount == 0)
            {
                stick.x += (Input.GetKey(KeyCode.D) ? 1f : 0f) - (Input.GetKey(KeyCode.A) ? 1f : 0f);
                stick.y += (Input.GetKey(KeyCode.W) ? 1f : 0f) - (Input.GetKey(KeyCode.S) ? 1f : 0f);
                if (PcPlay.PcInput.On)
                {
                    stick += PcPlay.PcInput.Arrows + PcPlay.PcInput.Stick + new Vector2(0f, PcPlay.PcInput.Gas);
                    look.x += PcPlay.PcInput.LookDegrees.x / 0.25f;
                }
                else if (Input.GetMouseButton(1)) look += new Vector2(Input.GetAxisRaw("Mouse X"), 0f) * 12f;
            }
            stick = Vector2.ClampMagnitude(stick, 1f);
        }

        // ------------------------------------------------------------------ buttons

        static Rect ButtonRect()
        {
            float h = Mathf.Max(44f, Ranch.RanchHud.ButtonBase * 0.075f), w = h * 3.2f;
            Rect safe = GameScreen.safeArea;
            return new Rect(safe.xMax - w - h * 0.4f, GameScreen.height - safe.y - h * 2.6f, w, h);
        }

        static bool OverButton(Vector2 gui)
        {
            if (Current != null) return ButtonRect().Contains(gui);
            var p = Object.FindFirstObjectByType<RanchPlayer>();
            foreach (var v in All) if (v != null && v.CanEnter(p)) return ButtonRect().Contains(gui);
            return false;
        }

        RanchPlayer near;
        float nearCheck;

        void OnGUI()
        {
            if (btn == null)
            {
                btn = new GUIStyle(GUI.skin.button) { fontStyle = FontStyle.Bold };
                note = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter };
            }
            btn.fontSize = Mathf.Max(15, (int)(Ranch.RanchHud.FontBase / 30f));
            if (Opening.OpeningStory.Running) return;       // only Skip shows during the opening
            var r = ButtonRect();
            if (Driving)
            {
                GUI.depth = -5;
                if (Ranch.RanchHud.Button(r, "Get out", btn)) Exit();
                // the warning near the edge of the world, as on foot and in the saddle (B1553)
                string words = player != null ? player.EdgeWords(transform.position, transform.forward * speed, out _) : null;
                if (words != null) { edgeWords = words; edgeUntil = Time.time + 3f; }
                if (Time.time < edgeUntil)
                {
                    note.fontStyle = FontStyle.Bold;
                    note.fontSize = Mathf.Max(14, Ranch.RanchHud.FontBase / 28);
                    var nr = new Rect(0f, GameScreen.height * 0.74f, GameScreen.width, GameScreen.height * 0.1f);
                    GUI.color = new Color(0f, 0f, 0f, 0.6f);
                    Ranch.RanchHud.Label(new Rect(nr.x + 2f, nr.y + 2f, nr.width, nr.height), edgeWords, note);
                    GUI.color = Color.white;
                    Ranch.RanchHud.Label(nr, edgeWords, note);
                }
                return;
            }
            if (Current != null) return;
            if (Time.unscaledTime > nearCheck) { nearCheck = Time.unscaledTime + 0.25f; near = Object.FindFirstObjectByType<RanchPlayer>(); }
            if (near == null || !CanEnter(near)) return;
            // Only the nearest vehicle offers the button.
            foreach (var v in All)
                if (v != null && v != this && v.CanEnter(near) &&
                    (v.transform.position - near.transform.position).sqrMagnitude < (transform.position - near.transform.position).sqrMagnitude) return;
            GUI.depth = -5;
            if (Ranch.RanchHud.Button(r, "Drive the " + displayName, btn)) Enter(near);
        }
    }
}
