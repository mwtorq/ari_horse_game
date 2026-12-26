using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// First-person walk around the ranch. One finger anywhere is a floating stick: up and down walks, left
    /// and right turns. Two fingers drag the camera (a corner button flips the drag direction). Keyboard and mouse work in the editor (WASD, hold right mouse button to look).
    /// </summary>
    [RequireComponent(typeof(CharacterController))]
    public partial class RanchPlayer : MonoBehaviour
    {
        public Transform view;
        [Tooltip("The rider figure, shown in the saddle while riding.")]
        public Transform riderFigure;
        public Transform riderAnchor;
        public float eyeHeight = 1.62f;
        /// <summary>True while the walker is afloat in deep water.</summary>
        public bool Swimming { get; private set; }
        const float SwimChest = 1.25f;                // height of the chest above the feet
        // On foot you start to swim waist deep, not at a horse's chest depth: on a gently sloping beach you could walk
        // some 75 m out before anything changed (B1531). A little shallower to stop again, so it doesn't flicker.
        const float SwimFrom = 1.0f, SwimUntil = 0.85f;
        const float SwimEye = 0.22f;                  // the eyes just over the water, as a swimmer's are
        SwimStroke stroke;
        public float walkSpeed = 3.4f;          // was 2.6: "person walk needs to be faster" (B455)
        public float runSpeed = 7.0f;
        public float lookDegreesPerInch = 105f;
        /// <summary>True: the scene follows the finger, like dragging a photo. False: the view turns toward the drag.</summary>
        public bool dragScene = true;
        public float turnDegreesPerSecond = 130f;
        public float acceleration = 14f;
        public float braking = 20f;
        public Vector3 boundsCenter;
        public float boundsRadius = 240f;

        CharacterController body;
        float yaw, pitch, fallSpeed;
        float wetUntil, shoreStall, sipNoteAt;
        int sipsSeen = -1;
        Vector3 mountWas;
        int moveFinger = -1, lookFinger = -1;
        Vector2 stickOrigin, stickNow, lookSmoothed;
        Vector3 velocity;
        Vector3 floorSpot;
        bool floorSeen;
        float perchAt;
        readonly Collider[] perchNear = new Collider[8];
        static readonly Vector3[] PerchRing =
        {
            new Vector3(1f, 0f, 0f), new Vector3(0.7071f, 0f, 0.7071f), new Vector3(0f, 0f, 1f), new Vector3(-0.7071f, 0f, 0.7071f),
            new Vector3(-1f, 0f, 0f), new Vector3(-0.7071f, 0f, -0.7071f), new Vector3(0f, 0f, -1f), new Vector3(0.7071f, 0f, -0.7071f),
        };
        float bobPhase, bobAmount, baseEye = -1f;
        bool hasMoved;
        float hintAlpha = 1f;

        // Riding
        RanchHorse[] horses;
        int roster;
        RanchHorse nearHorse, mount;
        RanchShop shop;
        RanchQuests quests;
        RanchShow show;
        RanchRace race;
        /// <summary>The horse being ridden, or null on foot.</summary>
        public RanchHorse Mount => mount;
        RanchHorse lastMount;
        bool statsOpen;
        Rect statsHideRect;
        /// <summary>The horse last ridden: it comes along when the player travels by the map on foot (B456).</summary>
        public RanchHorse Companion => lastMount != null && lastMount.Tamed ? lastMount : null;
        /// <summary>The horse left the ranch (sold, Market.HorseLedger; B492): it is no longer the one that follows you.</summary>
        public void Forget(RanchHorse h) { if (h != null && lastMount == h && mount != h) lastMount = null; }
        bool swam;
        float swimNoteAt;
        float iceNoteAt;
        /// <summary>True while the player is on a horse.</summary>
        public bool Riding => mount != null;

        /// <summary>Other screens' buttons (the ranch repairs) say here when a touch is theirs, so it does not move the player.</summary>
        public static System.Func<Vector2, bool> ExtraOver;

        // Care
        RanchStation[] stations;
        RanchStation nearStation;
        /// <summary>Armfuls of hay and scoops of grain in hand (design point 13, backlog D3): at most 5 in all.</summary>
        public const int CarryMax = 5;
        int hay, grain;
        bool carryingHay => hay > 0;                     // read by the sound system (Sound.RanchLink)
        public int HayHeld => hay;
        public int GrainHeld => grain;
        string notice = "";
        float noticeUntil, busyUntil;
        Texture2D white;
        float rideYaw, ridePitch = 14f, rideDistance = 5.2f;
        bool wasTurning;
        float camHeading;
        bool gaitLatch, afterLook;
        int jumpsSeen;
        readonly System.Collections.Generic.HashSet<int> buttonFingers = new System.Collections.Generic.HashSet<int>();
        Vector3 camVelocity, camFocus;
        bool camFocusFresh = true;
        readonly CameraView.ViewSolver viewSolver = new CameraView.ViewSolver();
        Camera viewCam;
        Vector3 safeSpot;
        float safeAt;
        GUIStyle hintStyle, buttonStyle;

        /// <summary>Last good ground after a jump elsewhere (a cave passage, map travel), so the safety net
        /// doesn't send the player back from a place far below where they were (Mossy Cave to the sea city).</summary>
        public void SetSafeSpot(Vector3 spot)
        {
            safeSpot = spot + Vector3.up * 0.2f;
            safeAt = Time.time + 3f;
        }

        /// <summary>After a teleport (map travel, a cave or sea city passage): look straight ahead along yaw, on foot or
        /// in the saddle, with the camera behind (user rule, Dec 25, 2026, B1477: "when teleporting, you should land
        /// facing the landmark so you don't have to look around to find it"). The horse's own heading is set by the caller.</summary>
        public void FaceArrival(float faceYaw)
        {
            yaw = faceYaw;
            pitch = 4f;
            rideYaw = 0f;
            ridePitch = 14f;
            camFocusFresh = true;
            if (mount == null) ApplyLook();
        }

        void Start()
        {
            body = GetComponent<CharacterController>();
            body.minMoveDistance = 0f;
            shop = GetComponent<RanchShop>();
            if (shop == null) shop = gameObject.AddComponent<RanchShop>();
            quests = GetComponent<RanchQuests>();
            if (quests == null) quests = gameObject.AddComponent<RanchQuests>();
            show = GetComponent<RanchShow>();
            if (show == null) show = gameObject.AddComponent<RanchShow>();
            race = GetComponent<RanchRace>();
            if (race == null) race = gameObject.AddComponent<RanchRace>();
            safeSpot = transform.position + Vector3.up * 0.2f;
            if (view == null && Camera.main != null) view = Camera.main.transform;
            if (view != null)
            {
                Vector3 e = view.rotation.eulerAngles;
                yaw = e.y;
                pitch = e.x > 180f ? e.x - 360f : e.x;
            }
            dragScene = PlayerPrefs.GetInt("ranch_look_drag_scene", 1) == 1;
            ApplyLook();
            horses = FindObjectsByType<RanchHorse>(FindObjectsSortMode.None);
            stations = FindObjectsByType<RanchStation>(FindObjectsSortMode.None);
            white = Texture2D.whiteTexture;
        }

        /// <summary>Counts an event toward today's tasks and shows the reward if it finished one.</summary>
        public void Did(string what)
        {
            string note = RanchTasks.Report(what);
            string favor = RanchQuests.Report(what);
            if (note.Length > 0) Say(note);
            else if (favor.Length > 0) Say(favor);
        }

        float edgeSaidAt = -100f;
        bool edgeStopSaid;

        /// <summary>The warning near the edge of the world (user, Dec 25: "Edge of game world.  Some sort of warning
        /// needed."; B1553): once when heading out toward it with 150 m to go, again every 15 s while still heading
        /// out, and other words where the way ends. In the city, whose streets run almost to the edge, only for the
        /// last 35 m.</summary>
        void EdgeWarning(Vector3 at, Vector3 going)
        {
            string words = EdgeWords(at, going, out bool stop);
            if (words == null) return;
            if (stop && !edgeStopSaid) edgeSaidAt = -100f;         // say so at once where the way ends
            if (Time.time < edgeSaidAt + 15f) return;
            edgeSaidAt = Time.time;
            edgeStopSaid = stop;
            Say(words);
        }

        /// <summary>What to say to someone at a spot going some way near the edge of the world, or null when they are not
        /// near it or not heading out. Also read by the truck (VehicleDrive).</summary>
        public string EdgeWords(Vector3 at, Vector3 going, out bool stop)
        {
            stop = false;
            if (boundsRadius <= 1000f) return null;
            float over = RanchHorse.PastEdge(at, boundsCenter, boundsRadius, out Vector3 outward);
            bool city = at.x > 2450f && at.z > 2400f;
            if (over < (city ? -35f : -150f)) { edgeStopSaid = false; return null; }
            going.y = 0f;
            if (going.magnitude < 0.3f || Vector3.Dot(going.normalized, outward) < 0.3f) return null;
            stop = over > -4f;
            return stop ? "This is the edge of the world. Turn back." : "Edge of the world ahead. Turn back soon.";
        }

        void Say(string text)
        {
            notice = text;
            noticeUntil = Time.time + 3.5f;
        }

        void Update()
        {
            Vector2 move = Vector2.zero;
            Vector2 look = Vector2.zero;
            ReadTouches(ref move, ref look);
            ReadKeyboardAndMouse(ref move, ref look);
            // The world map covers the screen: touches belong to it, not to walking or the camera.
            if (RanchMap.IsOpen) { move = Vector2.zero; look = Vector2.zero; }

            float dt = Time.deltaTime;
            if (mount != null && steppingDown != null)
            {
                // Swinging down: the horse stands while she gets off.
                mount.Steer(0f);
                if (steppingDown.OffDone || !steppingDown.Climbing) DismountHorse();
                return;
            }
            if (mount != null) { UpdateRiding(move, look, dt); return; }
            FindNearHorse();
            UpdateSeatCheck();
            // Over a low fence, a log or a rock on foot (B1220): Jump shows while one is just ahead.
            if (hopping) { HopStep(dt); return; }
            if (Time.time >= hopCheckAt)
            {
                hopCheckAt = Time.time + 0.15f;
                hopReady = !sitting && !Swimming && leading == null && body.isGrounded && !RanchMap.IsOpen && FindHop(out hopLand, out hopHeight);
            }
            if (Input.GetKeyDown(KeyCode.Space)) hopAsk = true;
            if (hopAsk)
            {
                hopAsk = false;
                if (hopReady && !sitting && FindHop(out hopLand, out hopHeight)) StartHop();
            }

            // Look: finger travel in inches, a little faster for quick flicks, lightly smoothed.
            float dpi = GameScreen.dpi > 1f ? GameScreen.dpi : 326f;
            Vector2 inches = look / dpi;
            float flick = dt > 0f ? inches.magnitude / dt : 0f;            // inches per second
            inches *= Mathf.Lerp(1f, 1.6f, Mathf.InverseLerp(1.5f, 7f, flick));
            lookSmoothed = Vector2.Lerp(lookSmoothed, inches, 1f - Mathf.Exp(-45f * dt));
            if (dragScene)
            {
                // What is under the finger roughly stays under it, with a boost so a full turn takes two swipes.
                Camera cam = view != null ? view.GetComponent<Camera>() : null;
                float fov = cam != null ? cam.fieldOfView : 50f;
                float perInch = fov / Mathf.Max(1f, GameScreen.height / dpi) * 2.2f;
                yaw -= lookSmoothed.x * perInch;
                pitch = Mathf.Clamp(pitch + lookSmoothed.y * perInch * 0.8f, -65f, 70f);
            }
            else
            {
                yaw += lookSmoothed.x * lookDegreesPerInch;
                pitch = Mathf.Clamp(pitch - lookSmoothed.y * lookDegreesPerInch * 0.8f, -65f, 70f);
            }
            ApplyLook();
            // Seated on a chair or bench (B1439): look round, push to stand.
            if (sitting) { SitStep(move); return; }

            // Move: dead zone, then walk up to 60% push and ease into a run by full push.
            const float dead = 0.12f;
            // One finger does it all: up and down walks, left and right turns you.
            float turn = Mathf.Sign(move.x) * Mathf.Clamp01((Mathf.Abs(move.x) - dead) / (1f - dead));
            float raw = Mathf.Clamp01(Mathf.Abs(move.y));
            float push = Mathf.Clamp01((raw - dead) / (1f - dead));
            if (push > 0.05f || Mathf.Abs(turn) > 0.05f) hasMoved = true;
            // Close quarters (the house rooms, stalls, aisles): slower turns and walking, a slimmer body that slips
            // through doorways, and a wider view (B562, B563: "moving around in there is difficult").
            float tight = Mathf.Max(RanchHouse.CameraInside ? 1f : 0f,
                                    view != null ? CameraView.ViewComfort.Closeness(view.position, transform) : 0f);
            float wantRadius = Mathf.Lerp(0.3f, 0.2f, tight);
            if (Mathf.Abs(body.radius - wantRadius) > 0.01f) body.radius = wantRadius;
            yaw += turn * Mathf.Abs(turn) * Mathf.Lerp(turnDegreesPerSecond, 90f, tight) * dt;
            ApplyLook();
            float speed = push < 0.6f ? walkSpeed * (push / 0.6f) : Mathf.Lerp(walkSpeed, runSpeed, (push - 0.6f) / 0.4f);
            speed = Mathf.Lerp(speed, Mathf.Min(speed, 2.4f), tight);
            if (move.y < 0f) speed *= 0.6f;                                  // backing up is slower
            if (Time.time < RanchWallet.BoostUntil) speed *= 1.2f;           // trail snack
            // Water: wading slows you; past swimming depth you float at the surface and swim.
            float sea = RanchWater.SurfaceDepth(transform.position);
            bool swim = sea > (Swimming ? SwimUntil : SwimFrom);
            // The water's own surface: the sea's at 0, or a lake's, a river's or a pond's inland (B1222).
            float surface = Mathf.Max(0f, RanchWater.Surface(transform.position));
            // A steep bank must not trap a swimmer, and the bank goes on above the waterline: the easy climb lasts a
            // few seconds after the last water.
            if (sea > 0.05f) wetUntil = Time.time + 4f;
            body.slopeLimit = Time.time < wetUntil ? 80f : 50f;
            // Under the sea (the sea city, where the world has no water so people can walk): you swim there too,
            // off the sea bed, and Dive and Up take you lower or higher (user, Dec 23: "will need to swim in sea
            // city"; B632).
            if (Time.time >= seaBedAt) { seaBedAt = Time.time + 0.5f; overSeaBed = RanchWater.SeaBed(transform.position); }
            bool underSea = !swim && transform.position.y < -3f && overSeaBed;
            speed = swim || underSea ? Mathf.Min(speed, RanchWater.SwimSpeed) : speed * RanchWater.Slow(sea);
            Vector3 wish = push > 0.001f ? transform.forward * Mathf.Sign(move.y) * speed : Vector3.zero;
            float rate = wish.sqrMagnitude > velocity.sqrMagnitude ? acceleration : braking;
            // Ice (the frozen lake, the ponds in winter): little grip, so you get going slowly, take a long time to
            // stop, and slide on the way you were going when you turn (B1221).
            float grip = !swim && !underSea && body.isGrounded ? Rider.Footing.Grip(transform.position, transform) : 1f;
            if (grip < 1f)
            {
                rate *= grip;
                if (Time.time > iceNoteAt) { iceNoteAt = Time.time + 90f; Say("Ice! It is slippery: go easy, and start slowing down early."); }
            }
            velocity = Vector3.MoveTowards(velocity, wish, rate * dt);

            // follow the ground down slopes instead of running off them (B518)
            if (body.isGrounded && fallSpeed < 0f) fallSpeed = -2f - velocity.magnitude * 1.2f;
            fallSpeed -= 18f * dt;
            Vector3 before = transform.position;
            if (!swim && !underSea) { diveDepth = 0f; diveDir = 0; }
            if (swim)
            {
                // Chest at the surface (the sea is at height 0), with a slow bob; never down to the sea bed.
                // With the scuba set (B108) the Dive and Up buttons take the swimmer under, down to the sea bed
                // or the dive limit, whichever comes first.
                float deepest = surface > 0.3f ? 0f : Mathf.Max(0f, Mathf.Min(RanchWater.DiveLimit, sea - SwimChest - 0.4f));
                diveDepth = Mathf.Clamp(diveDepth + diveDir * 1.6f * dt, 0f, deepest);
                float level = surface - SwimChest - diveDepth + Mathf.Sin(Time.time * 2.2f) * 0.04f;
                fallSpeed = Mathf.Clamp((level - transform.position.y) * 4f, -2.5f, 2.5f);
            }
            if (underSea)
            {
                // Float from 0.4 m over the bed up to just under the surface, with a slow bob.
                float bed = transform.position.y;
                if (Physics.Raycast(transform.position + Vector3.up * 0.5f, Vector3.down, out RaycastHit under, 30f, ~0, QueryTriggerInteraction.Ignore)) bed = under.point.y;
                float top = Mathf.Max(0f, -SwimChest - 0.6f - bed);
                seaLift = Mathf.Clamp(seaLift - diveDir * 1.6f * dt, 0f, top);
                float level = bed + 0.4f + seaLift + Mathf.Sin(Time.time * 2.2f) * 0.06f;
                fallSpeed = Mathf.Clamp((level - transform.position.y) * 4f, -2.5f, 2.5f);
                diveDepth = 1f;                            // keeps the Up button showing
            }
            else seaLift = 0f;
            Swimming = swim || underSea;
            // Your own arms in the water, so swimming looks like swimming and not like walking (B1531).
            if (Swimming && riderFigure != null)
            {
                if (stroke == null) stroke = GetComponent<SwimStroke>() ?? gameObject.AddComponent<SwimStroke>();
                stroke.Swim(riderFigure, view, yaw, surface, velocity.magnitude / RanchWater.SwimSpeed, dt);
            }
            else if (stroke != null) stroke.Release();
            body.Move((velocity + Vector3.up * fallSpeed) * dt);
            // Sliding along a fence should not leave stored speed pushing into it.
            Vector3 moved = transform.position - before;
            moved.y = 0f;
            // Pushing at the shore and getting nowhere: step up onto the bank ahead, no jump and no button (B325).
            bool stalled = dt > 0f && Time.time < wetUntil && transform.position.y < surface + 1f && wish.sqrMagnitude > 0.25f && moved.magnitude / dt < wish.magnitude * 0.3f;
            shoreStall = stalled ? shoreStall + dt : 0f;
            if (shoreStall > 0.45f && RanchWater.ShoreAhead(transform.position, wish, out Vector3 bank))
            {
                body.enabled = false;
                transform.position = bank;
                body.enabled = true;
                fallSpeed = 0f;
                shoreStall = 0f;
            }
            if (dt > 0f && moved.magnitude / dt < velocity.magnitude * 0.5f) velocity = moved / dt;

            // Subtle step bob so walking does not feel like gliding.
            float pace = velocity.magnitude;
            bobAmount = Mathf.MoveTowards(bobAmount, pace > 0.3f && body.isGrounded ? 1f : 0f, dt * 4f);
            bobPhase += dt * Mathf.Lerp(7f, 12f, Mathf.InverseLerp(walkSpeed, runSpeed, pace));

            // Stay on the built part of the ranch.
            float over = RanchHorse.PastEdge(transform.position, boundsCenter, boundsRadius, out Vector3 outward);
            if (over > 0f) body.Move(-outward * over);
            EdgeWarning(transform.position, velocity);
            // No standing on small props (user, Dec 24: "I am still able to climb up on the trashcan in the tack room
            // ... you said you would eliminate the ability to climb on these types of objects"; B654): on top of
            // anything that is not the ground and falls away more than 0.4 m on every side (a can, drum, stool,
            // crate, table), you are set back where you last stood on the floor.
            if (!swim && !underSea) KeepOffPerches();
            // Safety net: falling below the land puts you back on the last good ground.
            if (transform.position.y < safeSpot.y - 40f)
            {
                body.enabled = false;
                transform.position = safeSpot;
                body.enabled = true;
                fallSpeed = 0f;
                velocity = Vector3.zero;
            }
            else if (body.isGrounded && over < -2f && Time.time > safeAt)
            {
                safeSpot = transform.position + Vector3.up * 0.2f;
                safeAt = Time.time + 3f;
            }

            if (view != null && (hasMoved || look.sqrMagnitude > 0f))
            {
                Vector3 lp = view.localPosition;
                // Swimming at the surface the eyes are just over the water, lower than wading; they rise and dip, and the
                // head rolls a little to each side, with the strokes (B1531).
                float eye = eyeHeight;
                if (swim) eye = Mathf.Clamp(surface + SwimEye - diveDepth - transform.position.y, 0.6f, eyeHeight);
                baseEye = Mathf.MoveTowards(baseEye < 0f ? lp.y : baseEye, eye, Time.deltaTime * 0.9f);
                lp.y = baseEye + Mathf.Sin(bobPhase) * 0.022f * bobAmount;
                if (Swimming && stroke != null)
                {
                    float beat = stroke.Phase * Mathf.PI * 2f;
                    lp.y += Mathf.Sin(beat * 2f) * 0.025f * stroke.Crawl;
                    view.localRotation = Quaternion.Euler(pitch, 0f, Mathf.Sin(beat) * 1.6f * stroke.Crawl);
                }
                view.localPosition = lp;
            }
            // In a stall, an aisle or a small room the view widens a little, so it is easy to see where to go (B562).
            if (view != null && hasMoved)
            {
                if (viewCam == null) viewCam = view.GetComponent<Camera>();
                CameraView.ViewCut.Off();
                // Off the horse, the near clip goes back to normal (riding under trees raises it, B1407).
                if (CameraView.ViewComfort.NearWanted > 0.1f)
                {
                    CameraView.ViewComfort.NearWanted = 0f;
                    if (viewCam != null && !RanchHouse.CameraInside) viewCam.nearClipPlane = 0.1f;
                }
                CameraView.ViewComfort.Apply(viewCam, CameraView.ViewComfort.SteadyRoom(view.position, transform, RanchHouse.CameraInside, dt) * 16f, dt);
            }
            if (hasMoved) hintAlpha = Mathf.MoveTowards(hintAlpha, 0f, Time.deltaTime * 0.8f);
        }

        // ------------------------------------------------------------------ jumping on foot (B1220)
        // User, Dec 25: "person needs to be able to jump over obstacles". Facing something knee to chest high (a
        // fence rail, a log, a rock, a hay bale) with room to land past it, the Jump button shows; it carries you
        // over in one arc, a quick hop for something low and a slower vault for a fence. Walls, horses, people and
        // anything taller stay in the way.
        const float MaxHop = 1.25f;                // the top rail of a paddock fence
        bool hopping, hopReady, hopAsk, hopHeld;
        float hopClock, hopTime, hopPeak, hopHeight, hopCheckAt;
        Vector3 hopFrom, hopLand;

        bool FindHop(out Vector3 land, out float top)
        {
            land = Vector3.zero;
            top = 0f;
            Vector3 feet = transform.position;
            Vector3 fwd = transform.forward;
            fwd.y = 0f;
            if (fwd.sqrMagnitude < 1e-4f) return false;
            fwd.Normalize();
            // Knee high first, then waist high for a fence whose low rails leave gaps.
            if (!Physics.SphereCast(feet + Vector3.up * 0.35f, 0.12f, fwd, out RaycastHit hit, 1.6f, ~0, QueryTriggerInteraction.Ignore)
                && !Physics.SphereCast(feet + Vector3.up * 0.85f, 0.12f, fwd, out hit, 1.6f, ~0, QueryTriggerInteraction.Ignore)) return false;
            var c = hit.collider;
            if (c is TerrainCollider || c.transform.IsChildOf(transform) || c.GetComponentInParent<RanchHorse>() != null
                || c.GetComponentInParent<CharacterController>() != null) return false;
            // Feel along the top from above until the ground shows again on the far side.
            float face = hit.distance + 0.12f, past = -1f, topY = float.MinValue;
            for (float k = 0.02f; k <= 1.6f; k += 0.08f)
            {
                Vector3 p = feet + fwd * (face + k) + Vector3.up * 2.2f;
                if (!Physics.Raycast(p, Vector3.down, out RaycastHit dn, 3.2f, ~0, QueryTriggerInteraction.Ignore)) return false;
                if (dn.collider is TerrainCollider || dn.point.y < feet.y + 0.2f) { past = k; break; }
                topY = Mathf.Max(topY, dn.point.y);
            }
            if (past < 0f || topY == float.MinValue) return false;
            top = topY - feet.y;
            if (top < 0.25f || top > MaxHop) return false;
            // Land half a meter past the far side, on ground not much higher or lower, with room to stand.
            Vector3 lp = feet + fwd * (face + past + 0.55f);
            if (!Physics.Raycast(lp + Vector3.up * 1.6f, Vector3.down, out RaycastHit g, 3.6f, ~0, QueryTriggerInteraction.Ignore)) return false;
            if (g.point.y < feet.y - 1.2f || g.point.y > feet.y + 0.4f) return false;
            land = g.point + Vector3.up * 0.05f;
            var cc = body != null ? body : GetComponent<CharacterController>();
            float r = cc != null ? cc.radius : 0.3f, tall = cc != null ? cc.height : 1.8f;
            if (Physics.CheckCapsule(land + Vector3.up * (r + 0.08f), land + Vector3.up * Mathf.Max(r + 0.1f, tall - r), r * 0.9f, ~0, QueryTriggerInteraction.Ignore))
                return false;
            return RanchWater.SurfaceDepth(land) < RanchWater.WadeDepth;     // not into deep water
        }

        void StartHop()
        {
            hopping = true;
            hopClock = 0f;
            hopFrom = transform.position;
            hopTime = 0.55f + 0.32f * hopHeight;
            // The feet clear the top by a hand's width at the middle of the arc.
            hopPeak = Mathf.Max(0.3f, hopFrom.y + hopHeight + 0.22f - (hopFrom.y + hopLand.y) * 0.5f);
            body.enabled = false;
            hopReady = false;
        }

        void HopStep(float dt)
        {
            hopClock += dt;
            float t = Mathf.Clamp01(hopClock / hopTime);
            Vector3 p = Vector3.Lerp(hopFrom, hopLand, t);
            p.y += 4f * hopPeak * t * (1f - t);
            transform.position = p;
            if (view != null)
            {
                // A small dip of the head on take-off and landing, as the knees bend.
                Vector3 lp = view.localPosition;
                float bend = Mathf.Max(0f, 1f - t * 6f) + Mathf.Max(0f, t * 6f - 5f);
                lp.y = (baseEye < 0f ? eyeHeight : baseEye) - 0.08f * bend;
                view.localPosition = lp;
            }
            if (t < 1f) return;
            hopping = false;
            body.enabled = true;
            fallSpeed = -2f;
            Vector3 fwd = transform.forward;
            fwd.y = 0f;
            velocity = fwd.normalized * Mathf.Min(velocity.magnitude, walkSpeed);
            hopCheckAt = Time.time + 0.3f;
        }

        /// <summary>Where the on-foot Jump button sits: the riding Jump's place, or the column left of it when a
        /// horse's or a station's buttons fill the right-hand column.</summary>
        Rect HopRect() => nearHorse != null || nearStation != null ? RanchHud.ActionSlot(2, 1) : RanchHud.JumpSlot;

        // ------------------------------------------------------------------ riding
        void FindNearHorse()
        {
            nearHorse = null;
            nearStation = null;
            if (stations != null)
            {
                foreach (var st in stations)
                {
                    if (st == null || st.kind == RanchStation.Kind.Trough) continue;
                    Vector3 d = st.transform.position - transform.position;
                    d.y = 0f;
                    if (d.magnitude < st.reach) nearStation = st;
                }
            }
            if (roster != RanchHorse.Roster) { roster = RanchHorse.Roster; horses = FindObjectsByType<RanchHorse>(FindObjectsSortMode.None); }
            if (horses == null) return;
            // The horse you are looking at wins, not just the nearest (user, Dec 25, 2026, B1219: "when trying to tame
            // a wild horse, your horses follow you, and so when you try to pet or get on the wild horse, you get on or
            // pet your horse"): a horse straight ahead counts as up to 1.6 m nearer than one beside or behind you.
            Vector3 look = view != null ? view.forward : transform.forward;
            look.y = 0f;
            look = look.sqrMagnitude > 0.001f ? look.normalized : transform.forward;
            float best = float.MaxValue;
            bool wildNear = false;
            foreach (var h in horses)
            {
                if (h == null) continue;
                Vector3 to = h.transform.position - transform.position;
                to.y = 0f;
                float d = to.magnitude;
                if (h.wild && !h.Tamed && d < 6f) wildNear = true;
                if (d >= 3.2f) continue;
                float facing = d > 0.01f ? Vector3.Dot(to / d, look) : 1f;
                float score = d + (1f - facing) * 0.8f;
                if (score < best) { best = score; nearHorse = h; }
            }
            // And while you are with an untamed wild horse, your own horses keep a few strides back.
            if (wildNear) RanchHorse.StandOffUntil = Time.time + 1f;
        }

        void MountHorse(RanchHorse h)
        {
            if (sitting) StandUp();
            if (leading != null) { if (leading != h) leading.Lead(null); leading = null; }
            if (lastMount != null && lastMount != h) lastMount.StayWith(null);
            steppingDown = null;
            mount = h;
            lastMount = h;
            sipsSeen = -1;
            jumpsSeen = h.JumpsTaken;
            h.Mount();
            body.enabled = false;
            velocity = Vector3.zero;
            hasMoved = true;
            rideYaw = 0f;
            ridePitch = 14f;
            camFocusFresh = true;
            if (view != null) view.SetParent(null, true);
            SeatRider(h);
            var climber = riderFigure != null ? riderFigure.GetComponent<RanchRider>() : null;
            if (climber != null) climber.ClimbOn();    // steps up and swings over (B783)
        }

        /// <summary>Puts the rider figure on a horse's seat (its seat anchor on the seat point), or hides it.</summary>
        public void SeatRider(RanchHorse h)
        {
            if (riderFigure == null) return;
            var rider = riderFigure.GetComponent<RanchRider>();
            if (rider == null) rider = riderFigure.gameObject.AddComponent<RanchRider>();
            rider.anchor = riderAnchor;
            if (stroke != null) stroke.Release();
            if (h == null) rider.Stand(); else rider.Sit(h);
        }

        /// <summary>Left in a stall (ridden or led there), the horse takes it as its own, unless another
        /// horse already has it. True when the horse is standing in a stall.</summary>
        bool SettleInStall(RanchHorse h)
        {
            var stall = RanchStall.Near(h.transform.position, 1.9f);
            if (stall == null) return false;
            string who = h.Needs != null ? h.Needs.displayName : "The horse";
            RanchHorse owner = null;
            foreach (var other in horses) if (other != null && other != h && other.StallNumber == stall.number) owner = other;
            if (owner != null) Say("Stall " + stall.number + " belongs to " + (owner.Needs != null ? owner.Needs.displayName : "another horse") + ".");
            else
            {
                h.TakeStall(stall);
                Say(who + " has stall " + stall.number + " now, and will be waiting here.");
            }
            return true;
        }

        /// <summary>Every horse of yours goes to its stall at once ("a button to put all horses into their stalls at
        /// once - under ellipses", user, Dec 22, 2026; B479): those near the barn walk in, the rest are stood in
        /// their stalls. A horse with no stall yet takes a free one. The horse you are riding stays out.</summary>
        void StableAll()
        {
            if (horses == null || RanchBarn.Home == null) { Say("There is no barn to stable them in."); return; }
            int sent = 0, noStall = 0;
            foreach (var h in horses)
            {
                if (h == null || h == mount || !h.Tamed || (h.wild && !h.AtRanch) || h.InStall || h.Stabling || h.keepIn) continue;
                if (h.gameObject.name.StartsWith("MerHorse")) continue;
                RanchStall stall = StallFor(h, false);
                if (stall == null && h.StallNumber > 0) stall = RanchStall.Numbered(h.StallNumber);
                if (stall == null) { noStall++; continue; }
                if (h.StallNumber != stall.number) h.TakeStall(stall);
                if (leading == h) leading = null;
                Vector3 gap = RanchBarn.Home.transform.position - h.transform.position;
                gap.y = 0f;
                if (gap.magnitude > 80f || !h.GoToStall(stall)) h.PutInStall(stall);
                sent++;
            }
            Say(sent == 0 && noStall == 0 ? "Every horse is already in its stall."
                : sent + (sent == 1 ? " horse is" : " horses are") + " going to the stalls." + (noStall > 0 ? "  " + noStall + " had no free stall." : ""));
        }

        /// <summary>Row of the three-dot list for "Turn out all" (rows 7-12 belong to other features).</summary>
        public const int TurnOutRow = 13, SendHomeRow = 14;

        /// <summary>The tamed wild horse you ride, lead or stand beside that has no home at the ranch yet, or null.</summary>
        RanchHorse NewWildHorse()
        {
            foreach (var h in new[] { mount, leading, nearHorse })
                if (h != null && h.wild && h.Tamed && !h.AtRanch && !h.gameObject.name.StartsWith("MerHorse")) return h;
            return null;
        }

        /// <summary>Every horse of yours at home goes out to the pasture at once (B1218), the opposite of Stable all. The
        /// horse you ride and the one on your lead stay with you.</summary>
        void TurnOutAll()
        {
            int sent = 0;
            foreach (var h in FindObjectsByType<RanchHorse>(FindObjectsSortMode.None))
            {
                if (h == null || h == mount || h == leading || !h.Tamed || (h.wild && !h.AtRanch) || h.Stabling || h.keepIn) continue;
                if (h.gameObject.name.StartsWith("MerHorse")) continue;
                if (RanchBarn.Home != null && (RanchBarn.Home.transform.position - h.transform.position).magnitude > 150f) continue;
                if (RanchPasture.TurnedOut(h.transform.position)) continue;
                if (h.TurnOut()) sent++;
            }
            Say(sent == 0 ? "Your horses are already out." : sent + (sent == 1 ? " horse is" : " horses are") + " going out to the pasture.");
        }

        /// <summary>At bedtime (RanchClock.SleepUntilMorning, any bed, inn or camp): every horse of yours is stood in its
        /// stall for the night (B1217). Away from home, the horse you ride, lead or keep within 60 m stays with you.</summary>
        public void StableForNight()
        {
            if (RanchBarn.Home == null) return;
            var all = FindObjectsByType<RanchHorse>(FindObjectsSortMode.None);
            Vector3 toBarn = RanchBarn.Home.transform.position - transform.position;
            toBarn.y = 0f;
            bool away = toBarn.magnitude > 150f;
            int put = 0;
            foreach (var h in all)
            {
                if (h == null || !h.Tamed || (h.wild && !h.AtRanch) || h.InStall || h.keepIn) continue;
                if (h.gameObject.name.StartsWith("MerHorse")) continue;
                if (away && (h == mount || h == leading || (h.transform.position - transform.position).magnitude < 60f)) continue;
                if (h == mount) continue;
                RanchStall stall = h.StallNumber > 0 ? RanchStall.Numbered(h.StallNumber) : null;
                if (stall == null) stall = StallFor(h, false);
                if (stall == null) continue;
                if (h.StallNumber != stall.number) h.TakeStall(stall);
                if (leading == h) { leading = null; }
                h.PutInStall(stall);
                put++;
            }
            if (put > 0) Debug.Log($"[Ranch] bedtime: {put} horses stood in their stalls for the night");
        }

        /// <summary>The stall a horse of yours would be sent to: its own, or else the nearest one no other horse has.
        /// Only offered near the barn (inside it when asked so), and not while the horse already stands in it.</summary>
        /// <summary>A bonded wild horse leaves its herd and goes to the first free stall in the home barn.</summary>
        void SendHome(RanchHorse h)
        {
            string who = h.Needs != null ? h.Needs.displayName : "The horse";
            RanchStall free = null;
            float nearest = float.MaxValue;
            foreach (var st in RanchStall.All())
            {
                if (st == null) continue;
                bool taken = false;
                foreach (var other in FindObjectsByType<RanchHorse>(FindObjectsSortMode.None))
                    if (other != null && other != h && other.StallNumber == st.number && (!other.wild || (other.Tamed && other.AtRanch))) taken = true;
                float d = RanchBarn.Home != null ? (st.transform.position - RanchBarn.Home.transform.position).sqrMagnitude : 0f;
                if (!taken && d < nearest) { nearest = d; free = st; }
            }
            if (free == null) { Say("Every stall in your barn is taken. Free one up first."); return; }
            h.Tame();
            h.PutInStall(free);
            if (!h.AtRanch) h.TakeStall(free);
            Say(who + " is in stall " + free.number + " at your barn now.");
        }

        RanchStall StallFor(RanchHorse h, bool insideOnly)
        {
            var barn = RanchBarn.Home;
            if (h == null || barn == null || !h.Tamed || horses == null) return null;
            Vector3 gapToBarn = barn.transform.position - h.transform.position;
            gapToBarn.y = 0f;
            if (insideOnly ? !barn.Contains(h.transform.position) : gapToBarn.magnitude > 80f) return null;
            RanchStall pick = h.StallNumber > 0 ? RanchStall.Numbered(h.StallNumber) : null;
            if (pick == null)
            {
                float nearest = float.MaxValue;
                foreach (var st in RanchStall.All())
                {
                    if (st == null) continue;
                    bool taken = false;
                    foreach (var other in horses)
                        if (other != null && other != h && other.StallNumber == st.number && (!other.wild || (other.Tamed && other.AtRanch))) taken = true;
                    float d = (st.transform.position - h.transform.position).sqrMagnitude;
                    if (!taken && d < nearest) { nearest = d; pick = st; }
                }
            }
            if (pick == null) return null;
            Vector3 off = pick.transform.position - h.transform.position;
            off.y = 0f;
            return off.magnitude < 1.0f ? null : pick;
        }

        RanchHorse leading;

        void LetGo()
        {
            RanchHorse h = leading;
            leading = null;
            if (h == null || h.Leader != transform) return;
            h.Lead(null);
            if (!SettleInStall(h)) Say((h.Needs != null ? h.Needs.displayName : "The horse") + " is turned out here.");
        }

        // Getting off with the button plays the rider's swing down first (B783), seen from the riding view; then the
        // view goes to the ground as before. Other callers (GetOff) still get off at once.
        RanchRider steppingDown;

        void StepDown()
        {
            if (steppingDown != null) return;
            var rider = riderFigure != null ? riderFigure.GetComponent<RanchRider>() : null;
            if (rider != null && rider.ClimbOff()) steppingDown = rider;
            else DismountHorse();
        }

        void DismountHorse()
        {
            steppingDown = null;
            RanchHorse h = mount;
            mount = null;
            h.Dismount();
            SeatRider(null);
            if (!SettleInStall(h)) h.StayWith(transform);      // it stays close until ridden, led or stabled (B471)
            // Step down on the horse's left, the side riders use, or the right if that is blocked.
            Vector3 side = -h.transform.right;
            Vector3 from = h.transform.position + Vector3.up * 1.0f;
            if (Physics.SphereCast(from, 0.3f, side, out _, 1.6f, ~0, QueryTriggerInteraction.Ignore)) side = -side;
            Vector3 spot = h.transform.position + side * 1.5f + Vector3.up * 0.3f;
            transform.position = spot;
            // Where you get off is good ground now: the safety net must not send you back to where you last walked
            // (user: "got off horse and it took back to town (from sea city)", which lies 80 m lower).
            SetSafeSpot(spot);
            yaw = h.transform.eulerAngles.y;
            pitch = 4f;
            body.enabled = true;
            fallSpeed = 0f;
            if (view != null)
            {
                view.SetParent(transform, true);
                view.localPosition = new Vector3(0f, eyeHeight, 0f);
                baseEye = eyeHeight;
            }
            ApplyLook();
        }

        void UpdateRiding(Vector2 move, Vector2 look, float dt)
        {
            // Stick left and right steers. A push up or down steps one gait, then needs a release.
            mount.Steer(Mathf.Abs(move.x) > 0.15f ? move.x : 0f);
            // A horse asked to go, at the water's edge, and held by the bank: set it on top of the bank (B325).
            Vector3 mountNow = mount.transform.position;
            Vector3 went = mountNow - mountWas;
            went.y = 0f;
            mountWas = mountNow;
            bool held = dt > 0f && mount.AtWater && mountNow.y < Mathf.Max(0f, RanchWater.Surface(mountNow)) + 1f && mount.Gait > 0 && !mount.Jumping && went.magnitude / dt < 0.35f;
            shoreStall = held ? shoreStall + dt : 0f;
            if (shoreStall > 0.7f)
            {
                shoreStall = 0f;
                if (RanchWater.ShoreAhead(mountNow, mount.transform.forward, out Vector3 bank, 14f)) mount.PlaceAt(bank);
            }
            if (!gaitLatch && Mathf.Abs(move.y) > 0.65f && Mathf.Abs(move.y) > Mathf.Abs(move.x))
            {
                GaitStep(move.y > 0f ? 1 : -1);
                gaitLatch = true;
            }
            else if (gaitLatch && Mathf.Abs(move.y) < 0.3f) gaitLatch = false;

            if (mount.JumpsTaken != jumpsSeen)
            {
                jumpsSeen = mount.JumpsTaken;
                string jumpNote = mount.LastJumpClean ? (mount.LastJumpTimed ? "Clean jump!  " + RanchWallet.Earn(10, 5) : "Over. Press Jump in the green for a clean-jump bonus.") : mount.LastJumpError > 0f ? "Rail down: took off too early." : "Rail down: took off too late.";
                string taskNote = mount.LastJumpClean ? RanchTasks.Report("jump") : "";
                string favorNote = mount.LastJumpClean ? RanchQuests.Report("jump") : "";
                Say(taskNote.Length > 0 ? taskNote : favorNote.Length > 0 ? favorNote : jumpNote);
            }
            if (mount.SeaSips != sipsSeen)
            {
                if (sipsSeen >= 0 && Time.time > sipNoteAt) { sipNoteAt = Time.time + 12f; Say((mount.Needs != null ? mount.Needs.displayName : "The horse") + " drinks."); }
                sipsSeen = mount.SeaSips;
            }
            if (mount.Swimming && !swam) { swam = true; Did("swim"); }
            else if (!mount.Swimming && swam && Time.time > swimNoteAt) { swam = false; swimNoteAt = Time.time + 20f; }
            if (mount.TryAdopt())
                Say((mount.Needs != null ? mount.Needs.displayName : "The horse") + " has a home at your ranch now.  " + RanchWallet.Earn(60, 40));
            EdgeWarning(mountNow, mount.transform.forward * mount.Speed);

            // Camera rides behind and above; a drag swings it around the horse, and the angle the player sets
            // stays (B1408: it used to drift back behind the horse while moving, which read as the camera
            // shifting away from where the player put it). The camera only leaves it briefly to get round
            // something in the way, and comes back to it.
            float dpi = GameScreen.dpi > 1f ? GameScreen.dpi : 326f;
            Vector2 inches = look / dpi;
            float sign = dragScene ? -1f : 1f;
            bool turning = look.sqrMagnitude > 0.01f || lookFinger >= 0;
            if (turning && !wasTurning)
            {
                // Start from what is on screen now, including any move the camera made by itself.
                viewSolver.TakeOffsets(out float yawBy, out float pitchBy);
                rideYaw += yawBy;
                ridePitch = Mathf.Clamp(ridePitch + pitchBy, -4f, 55f);
            }
            wasTurning = turning;
            // The view goes round with the horse only while you ride it somewhere: not while your fingers are on
            // the camera, and not when a standing horse shifts by itself (B1507).
            float heading = mount.transform.eulerAngles.y;
            bool follow = !turning && (Mathf.Abs(mount.Speed) > 0.3f || Mathf.Abs(move.x) > 0.15f);
            if (!follow && !camFocusFresh) rideYaw = Mathf.Repeat(rideYaw - Mathf.DeltaAngle(camHeading, heading) + 180f, 360f) - 180f;
            camHeading = heading;
            rideYaw += inches.x * 90f * sign;
            ridePitch = Mathf.Clamp(ridePitch + inches.y * 60f * sign * -1f, -4f, 55f);

            transform.position = mount.transform.position;
            if (view == null) return;
            Vector3 focus = (mount.seat != null ? mount.seat.position : mount.transform.position + Vector3.up * 1.6f) + Vector3.up * 0.45f;
            // The gait's bob is smoothed out of the point the camera follows (it used to smooth the camera itself,
            // which let it drift through walls while turning).
            if ((focus - camFocus).sqrMagnitude > 64f) camFocusFresh = true;     // carried somewhere (map, show start)
            if (camFocusFresh) { camFocus = focus; camVelocity = Vector3.zero; camFocusFresh = false; viewSolver.Reset(); }
            camFocus = Vector3.SmoothDamp(camFocus, focus, ref camVelocity, 0.08f);
            float dist = rideDistance + mount.Speed * 0.12f;
            // The angle stays as set; only a wall or a hill that hides the rider moves the camera (B560, B1507).
            view.position = viewSolver.Solve(camFocus, mount.transform.eulerAngles.y + rideYaw, ridePitch, dist, mount.transform, transform, dt);
            view.rotation = Quaternion.LookRotation(viewSolver.LookPoint(camFocus, view.position) - view.position, Vector3.up);
            CameraView.ViewComfort.Apply(viewCam != null ? viewCam : (viewCam = view.GetComponent<Camera>()), viewSolver.FovAdd, dt);
            CameraView.ViewComfort.NearWanted = viewSolver.NearClip;
            // Leaves between the camera and the rider are not drawn, so a low branch never hides you (B1407).
            CameraView.ViewCut.Set(view.position, camFocus + Vector3.down * 0.4f, 2.4f);
            if (viewCam != null && !RanchHouse.CameraInside) viewCam.nearClipPlane = Mathf.Max(0.1f, viewSolver.NearClip);
        }

        // Ten times a second on foot: what is under the feet, and is it a perch? A perch is a surface that is not
        // terrain with the floor more than 0.4 m lower all round it, 0.65 m out (a 1.3 m footprint or smaller), so
        // stairs, decks, bridges and bale stacks, which go on in some direction, never count. On one, you are put
        // back on the last floor you stood on; off one, that floor spot is remembered.
        // Remembered only where nothing is within 8 cm of the body above the floor, so being set back there never
        // leaves you pressed against the prop you climbed (which could push you up onto it again).
        void NoteFloor(Vector3 feet)
        {
            Vector3 low = feet + Vector3.up * 0.2f, high = transform.position + body.center + Vector3.up * (body.height * 0.5f - body.radius);
            int n = Physics.OverlapCapsuleNonAlloc(low, high, body.radius + 0.08f, perchNear, ~0, QueryTriggerInteraction.Ignore);
            for (int i = 0; i < n; i++)
                if (!perchNear[i].transform.IsChildOf(transform) && !(perchNear[i] is TerrainCollider)) return;
            floorSpot = transform.position;
            floorSeen = true;
        }

        void KeepOffPerches()
        {
            if (Time.time < perchAt || body == null || !body.enabled || !body.isGrounded) return;
            perchAt = Time.time + 0.1f;
            Vector3 feet = transform.position + body.center + Vector3.down * (body.height * 0.5f - body.radius);
            if (!Physics.SphereCast(feet + Vector3.up * 0.05f, body.radius * 0.6f, Vector3.down, out RaycastHit under, body.radius + 0.4f, ~0, QueryTriggerInteraction.Ignore)
                || under.collider is TerrainCollider || under.collider.transform.IsChildOf(transform))
            {
                NoteFloor(feet);
                return;
            }
            float top = under.point.y;
            bool perch = true;
            for (int i = 0; i < PerchRing.Length && perch; i++)
            {
                Vector3 from = new Vector3(feet.x, top + 0.3f, feet.z) + PerchRing[i] * 0.65f;
                if (Physics.Raycast(from, Vector3.down, out RaycastHit side, 6f, ~0, QueryTriggerInteraction.Ignore)
                    && !side.collider.transform.IsChildOf(transform) && side.point.y > top - 0.4f)
                    perch = false;
            }
            if (!perch) { NoteFloor(feet); return; }
            if (!floorSeen) return;
            body.enabled = false;
            transform.position = floorSpot;
            body.enabled = true;
            velocity = Vector3.zero;
            fallSpeed = 0f;
        }

        // Keyboard up and down arrows step the gait like the two arrow buttons (B323). Read in OnGUI as key events,
        // once per press.
        static bool StepKey(int dir)
        {
            Event e = Event.current;
            if (e.type != EventType.KeyDown || e.keyCode != (dir > 0 ? KeyCode.UpArrow : KeyCode.DownArrow)) return false;
            e.Use();
            return true;
        }

        /// <summary>The station button's place while a horse's buttons fill the action column: left of the bottom one.</summary>
        Rect StationSideRect()
        {
            Rect r = ActionRect(0);
            r.x -= r.width + r.height * 0.25f;
            return r;
        }

        void DrawStation(Rect at)
        {
            GUI.enabled = Time.time >= busyUntil;
            bool full = hay + grain >= CarryMax;
            string what = nearStation.kind == RanchStation.Kind.Hay ? (full ? "Hands full" : hay > 0 ? "Take hay (" + hay + "/" + CarryMax + ")" : "Take hay")
                : nearStation.kind == RanchStation.Kind.Wash ? "Wash rack"
                : nearStation.kind == RanchStation.Kind.Grain ? (full ? "Hands full" : grain > 0 ? "Take grain (" + grain + "/" + CarryMax + ")" : "Take grain")
                : "Pump water";
            bool feedStation = nearStation.kind == RanchStation.Kind.Hay || nearStation.kind == RanchStation.Kind.Grain;
            if (Ranch.RanchHud.Button(at, what, buttonStyle) && !(feedStation && full)) UseStation(nearStation);
            GUI.enabled = true;
        }

        // One step faster or slower on the ridden horse. Above the gallop comes the sprint; slower from a sprint
        // is the gallop again; slower from a halt is a rein back.
        bool jumpHeld;

        void GaitStep(int delta)
        {
            if (mount == null) return;
            string who = mount.Needs != null ? mount.Needs.displayName : "The horse";
            if (delta < 0)
            {
                if (mount.Sprinting) mount.Sprint(false);
                else mount.StepGait(-1);
                return;
            }
            int before = mount.Gait;
            bool wasBacking = mount.Backing;
            mount.StepGait(1);
            if (wasBacking || mount.Gait != before) return;
            if (mount.Gait < RanchHorse.GaitNames.Length - 1) { Say(who + " is too hungry or thirsty to gallop."); return; }
            if (!mount.Sprinting && !mount.Sprint(true))
                Say(mount.Swimming ? "No sprinting in the water." : mount.Stamina < 0.2f ? who + " needs to catch its breath. Slow down or stop for a moment."
                    : who + " is too hungry or thirsty to sprint.");
        }

        Rect ActionRect(int slot)
        {
            // Smaller than they were (0.12 of the screen): "all the horse movement buttons are too big" (B458).
            return RanchHud.ActionSlot(slot);
        }

        bool OverButton(Vector2 gui)
        {
            if (RanchHud.OverMenu(gui, 7)) return true;
            if (RanchHud.MenuOpen && (RanchHud.MenuSlot(TurnOutRow).Contains(gui) || RanchHud.MenuSlot(SendHomeRow).Contains(gui))) return true;
            if (mount == null && Swimming && hasScuba && (ActionRect(1).Contains(gui) || ActionRect(2).Contains(gui))) return true;
            if (statsOpen && statsHideRect.Contains(gui)) return true;
            var shown = mount != null ? mount : nearHorse;
            if (shown != null && shown.Tamed && mount == null && NameButtonRect().Contains(gui)) return true;
            if (shop != null && shop.Over(gui)) return true;
            if (ExtraOver != null)
                foreach (System.Func<Vector2, bool> f in ExtraOver.GetInvocationList()) if (f(gui)) return true;
            if (quests != null && quests.Over(gui)) return true;
            if (show != null && show.Over(gui)) return true;
            if (race != null && race.Over(gui)) return true;
            if (mount == null && hopReady && !hopping && HopRect().Contains(gui)) return true;
            if (OverSit(gui)) return true;
            if (mount == null && nearHorse == null && nearStation == null && leading == null) return false;
            if (mount == null && nearHorse != null && nearStation != null && StationSideRect().Contains(gui)) return true;
            for (int i = 0; i < 5; i++) if (ActionRect(i).Contains(gui)) return true;
            if (mount == null && nearHorse != null && (RanchHud.ActionSlot(3, 1).Contains(gui) || RanchHud.ActionSlot(1, 1).Contains(gui))) return true;
            return false;
        }

        // ------------------------------------------------------------------ care
        void UseStation(RanchStation st)
        {
            if (st.kind == RanchStation.Kind.Hay)
            {
                if (hay + grain >= CarryMax) { Say("Your arms are full (" + CarryMax + " at most)."); return; }
                // The barn's hay runs down as it is used and is refilled by deliveries from town (B571).
                if (RanchHay.Take(1) == 0) { Say(RanchHay.EmptyLine); return; }
                hay++;
                Say(hay == 1 && grain == 0 ? "You picked up an armful of hay. Take it to a horse." : "Hay in hand: " + hay + (grain > 0 ? ", grain: " + grain : "") + ".");
            }
            else if (st.kind == RanchStation.Kind.Wash)
            {
                Say("Lead or ride a horse onto the wash rack, get off, and wash it here.");
            }
            else if (st.kind == RanchStation.Kind.Grain)
            {
                if (hay + grain >= CarryMax) { Say("Your arms are full (" + CarryMax + " at most)."); return; }
                grain++;
                Say("Grain in hand: " + grain + (hay > 0 ? ", hay: " + hay : "") + ". Grain is the main feed; hay is extra.");
            }
            else if (st.kind == RanchStation.Kind.Pump)
            {
                RanchStation trough = null;
                foreach (var other in stations) if (other != null && other.kind == RanchStation.Kind.Trough) trough = other;
                if (trough == null) return;
                if (trough.level > 0.97f) { Say("The trough is full."); return; }
                trough.Fill(0.34f);
                busyUntil = Time.time + 0.8f;
                Say(trough.level > 0.97f ? "The trough is full." : "Pumping water into the trough...");
                Did("water");
            }
        }

        void FeedHorse(RanchHorse h)
        {
            hay = Mathf.Max(0, hay - 1);
            h.Needs.Feed(0.5f);
            h.Eat(6f);
            Say(h.Needs.displayName + " is eating the hay.  " + RanchWallet.Earn(0, 2));
            Did("feed");
        }

        void FeedGrain(RanchHorse h)
        {
            grain = Mathf.Max(0, grain - 1);
            h.Needs.Feed(0.6f);
            h.Eat(4f);
            Say(h.Needs.displayName + " is eating the grain.  " + RanchWallet.Earn(0, 2));
            Did("feed");
        }

        /// <summary>One more care button for a tame horse (Backlog.HorseBoosts): called with false for the label
        /// (null hides it), with true to do it (returns the line to show).</summary>
        public static System.Func<RanchHorse, bool, string> ExtraCare;

        /// <summary>True for a horse whose own care (ExtraCare) comes before hay and grain: a young foal drinks milk (B1514).</summary>
        public static System.Func<RanchHorse, bool> CareFirst;

        /// <summary>More stat bars for a tame horse's care panel (Backlog.HorseStats: turn, obedience, calm).</summary>
        public static System.Action<RanchHorse, System.Collections.Generic.List<string>, System.Collections.Generic.List<float>> ExtraStats;
        readonly System.Collections.Generic.List<string> extraNames = new System.Collections.Generic.List<string>();
        readonly System.Collections.Generic.List<float> extraValues = new System.Collections.Generic.List<float>();

        /// <summary>A short note shown after a horse's name in the care panel (Backlog.HorseSex: mare, gelding or stallion).</summary>
        public static System.Func<RanchHorse, string> NameNote;

        /// <summary>A horse was washed at the wash rack (Backlog.HorseWash darkens its coat while it dries).</summary>
        public static System.Action<RanchHorse> Washed;

        /// <summary>A horse that won't take hay or treats (Backlog.MerHorses: mer-horses eat only kelp) returns
        /// the line to show; null lets the food through.</summary>
        public static System.Func<RanchHorse, string> RefuseFood;

        static string Refused(RanchHorse h)
        {
            if (RefuseFood == null || h == null) return null;
            foreach (System.Func<RanchHorse, string> f in RefuseFood.GetInvocationList())
            {
                string no = f(h);
                if (no != null) return no;
            }
            return null;
        }

        /// <summary>A tame horse that can't be ridden yet (Backlog.Breeding: a foal too young for a rider; Backlog.BarnChores: a horse in just a halter) returns
        /// the line to show; null lets the rider on.</summary>
        public static System.Func<RanchHorse, string> RefuseRide;

        static string RefusedRide(RanchHorse h)
        {
            if (RefuseRide == null || h == null) return null;
            foreach (System.Func<RanchHorse, string> f in RefuseRide.GetInvocationList())
            {
                string no = f(h);
                if (no != null) return no;
            }
            return null;
        }

        /// <summary>Gets off the ridden horse, if any (Backlog.MerHorses: a mer-horse can't leave the sea).</summary>
        public void GetOff()
        {
            if (mount != null) DismountHorse();
        }

        /// <summary>The wash rack the horse is standing on, or null.</summary>
        RanchStation WashRackAt(RanchHorse h)
        {
            if (stations == null || h == null) return null;
            foreach (var st in stations)
            {
                if (st == null || st.kind != RanchStation.Kind.Wash) continue;
                Vector3 d = h.transform.position - st.transform.position;
                if (Mathf.Abs(d.y) > 2f) continue;
                d.y = 0f;
                if (d.magnitude < st.reach) return st;
            }
            return null;
        }

        void WashHorse(RanchHorse h)
        {
            bool wasDull = h.Needs.coat <= 0.97f;
            h.Needs.Brush(1f);
            busyUntil = Time.time + 2.5f;
            Say(h.Needs.displayName + " is hosed down and scrubbed clean." + (wasDull ? "  " + RanchWallet.Earn(0, 4) : ""));
            if (Washed != null) Washed(h);
            Did("wash");
        }

        void BrushHorse(RanchHorse h)
        {
            bool wasDull = h.Needs.coat <= 0.97f;
            h.Needs.Brush(RanchWallet.Count("brush") > 0 ? 0.68f : 0.34f);
            busyUntil = Time.time + 1.0f;
            Say(h.Needs.coat > 0.97f ? h.Needs.displayName + "'s coat is clean and shining." + (wasDull ? "  " + RanchWallet.Earn(0, 3) : "") : "Brushing " + h.Needs.displayName + "...");
            if (wasDull && h.Needs.coat > 0.97f) Did("brush");
        }

        /// <summary>Coming at a jump: a marker runs down the bar as the rails get closer. Press Jump while it is
        /// in the green part for a clean jump; outside it a rail comes down.</summary>
        void DrawJumpTiming()
        {
            if (mount == null || mount.JumpAhead == null || mount.Jumping || white == null) return;
            const float far = 9f, near = -2.4f;                             // meters from the ideal takeoff shown on the bar
            float off = mount.JumpAheadDistance - mount.JumpDistance;
            if (off > far) return;
            float w = GameScreen.width * 0.42f, h = Mathf.Max(14f, GameScreen.height * 0.028f);
            var bar = new Rect((GameScreen.width - w) * 0.5f, GameScreen.height * 0.16f, w, h);
            GUI.color = new Color(0f, 0f, 0f, 0.45f);
            Ranch.RanchHud.Shape(new Rect(bar.x - 3f, bar.y - 3f, bar.width + 6f, bar.height + 6f), white);
            GUI.color = new Color(1f, 1f, 1f, 0.3f);
            Ranch.RanchHud.Shape(bar, white);
            // The bar reads left to right as far to near; the green zone is the clean takeoff window.
            float X(float meters) => bar.x + bar.width * Mathf.InverseLerp(far, near, meters);
            GUI.color = new Color(0.45f, 0.8f, 0.4f, 0.95f);
            Ranch.RanchHud.Shape(new Rect(X(mount.JumpWindow), bar.y, X(-mount.JumpWindow) - X(mount.JumpWindow), bar.height), white);
            GUI.color = Color.white;
            Ranch.RanchHud.Shape(new Rect(X(Mathf.Clamp(off, near, far)) - h * 0.14f, bar.y - h * 0.3f, h * 0.28f, bar.height + h * 0.6f), white);
            if (hintStyle == null) hintStyle = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold };
            hintStyle.fontSize = Mathf.Max(13, Ranch.RanchHud.FontBase / 34);
            Ranch.RanchHud.Label(new Rect(bar.x, bar.yMax + 2f, bar.width, h * 1.6f), "Press Jump in the green", hintStyle);
        }

        TouchScreenKeyboard naming;
        RanchHorse namingHorse;

        /// <summary>The small Name button at the right end of the horse panel's title line.</summary>
        Rect NameButtonRect()
        {
            float u = NeedsUnit;
            float x = NeedsX(u), y = NeedsY(u), w = NeedsWidth(u, true);     // only tamed horses on foot: two columns
            return new Rect(x + w - u * 2.6f, y, u * 2.9f, u * 1.15f);
        }

        // The horse panel's place (B430): under the Menu and Bag buttons in the top left, not over them. A tamed
        // horse's bars go in two columns so the panel ends above the Shop and Show buttons on the left.
        static float NeedsUnit => Mathf.Max(18f, RanchHud.FontBase * 0.035f);
        static float NeedsX(float u) => RanchHud.TopLeftX + u * 0.5f;
        // Below the coins, XP, level and day line at the top center, never over it ("Horse stats text should not
        // overlay xp/level/day info at middle top of screen", user, Dec 22, 2026; B535).
        static float NeedsY(float u) => Mathf.Max(RanchHud.TopLeftY, RanchHud.ClockRect.yMax + u * 0.3f) + u * 0.4f;
        static float NeedsWidth(float u, bool two) => two ? u * 16f : u * 9f;

        GUIStyle needsLabel, needsButton;

        static bool NeedsLow(RanchHorse h)
        {
            return h != null && h.Needs != null && (h.Needs.hunger < 0.4f || h.Needs.thirst < 0.4f || h.Needs.coat < 0.25f);
        }

        void DrawNeeds(RanchHorse h, bool brief = false)
        {
            if (h == null || h.Needs == null || white == null) return;
            float u = NeedsUnit;
            extraNames.Clear(); extraValues.Clear();
            if (h.Tamed && !brief && ExtraStats != null) ExtraStats(h, extraNames, extraValues);              // turn, obedience, calm (Backlog.HorseStats)
            bool two = h.Tamed && !brief;
            RanchHud.HorsePanelUntil = Time.unscaledTime + 0.25f;
            float x = NeedsX(u), y = NeedsY(u), w = NeedsWidth(u, two);
            int rowsShown = brief ? 3 : !h.Tamed ? 1 : (5 + extraNames.Count + 1) / 2;
            GUI.color = new Color(0f, 0f, 0f, 0.38f);
            float panelHeight = u * (brief ? 5.4f : h.Tamed ? 2.05f + 1.25f * rowsShown : 5.6f);
            RanchHud.HorsePanelBottom = y - u * 0.4f + panelHeight;
            Ranch.RanchHud.Shape(new Rect(x - u * 0.5f, y - u * 0.4f, w + u, panelHeight), white);
            if (hintStyle == null) hintStyle = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold };
            // Styles are made once and kept: a new one every draw call piled up native memory (B233).
            if (needsLabel == null) needsLabel = new GUIStyle(hintStyle) { alignment = TextAnchor.MiddleLeft };
            var label = needsLabel;
            label.fontSize = Mathf.RoundToInt(u * 0.8f);
            label.fontStyle = FontStyle.Bold;
            GUI.color = Color.white;
            string note = NameNote != null ? NameNote(h) : null;                       // "Mare", "Gelding" (Backlog.HorseSex)
            Ranch.RanchHud.Label(new Rect(x, y, w, u * 1.2f), string.IsNullOrEmpty(note) ? h.Needs.displayName : h.Needs.displayName + "  (" + note + ")", label);
            // Any horse of yours can be given a name: the button opens the keyboard, Done keeps what was typed.
            if (h.Tamed && !brief)
            {
                if (naming != null && namingHorse == h)
                {
                    if (naming.status == TouchScreenKeyboard.Status.Done) { h.Needs.Rename(naming.text); Say("Named " + h.Needs.displayName + "."); }
                    if (naming.status != TouchScreenKeyboard.Status.Visible) { naming = null; namingHorse = null; }
                }
                if (needsButton == null) needsButton = new GUIStyle(GUI.skin.button);
                var small = needsButton;
                small.fontSize = Mathf.RoundToInt(u * 0.62f);
                if (Ranch.RanchHud.Button(NameButtonRect(), "Name", small))
                {
                    if (TouchScreenKeyboard.isSupported)
                    {
                        naming = TouchScreenKeyboard.Open(h.Needs.Named ? h.Needs.displayName : "", TouchScreenKeyboardType.Default, false, false, false, false, "Horse's name", 18);
                        namingHorse = naming != null ? h : null;
                    }
                    else Say("Naming needs the on-screen keyboard.");
                }
            }
            string[] names = { "Fed", "Water", "Coat" };
            float[] values = { h.Needs.hunger, h.Needs.thirst, h.Needs.coat };
            if (h.Tamed && !brief)
            {
                // What this horse is good at: steady blue bars that grow with work, under the three needs.
                var nl = new System.Collections.Generic.List<string> { "Fed", "Water", "Coat", "Speed", "Jumping" };
                var vl = new System.Collections.Generic.List<float> { h.Needs.hunger, h.Needs.thirst, h.Needs.coat, h.Needs.speed, h.Needs.jumping };
                nl.AddRange(extraNames); vl.AddRange(extraValues);
                names = nl.ToArray();
                values = vl.ToArray();
            }
            if (!h.Tamed)
            {
                names = new[] { "Trust" };
                values = new[] { h.Trust };
            }
            label.fontStyle = FontStyle.Normal;
            int perColumn = two ? (names.Length + 1) / 2 : names.Length;
            float colW = two ? (w - u * 0.8f) / 2f : w;
            for (int i = 0; i < names.Length; i++)
            {
                int col = i / Mathf.Max(1, perColumn), row = i % Mathf.Max(1, perColumn);
                float cx = x + col * (colW + u * 0.8f);
                float ry = y + u * (1.4f + row * 1.25f);
                GUI.color = Color.white;
                Ranch.RanchHud.Label(new Rect(cx, ry, u * 3.2f, u), names[i], label);
                var bar = new Rect(cx + u * 3.4f, ry + u * 0.25f, colW - u * 3.4f, u * 0.5f);
                GUI.color = new Color(1f, 1f, 1f, 0.25f);
                Ranch.RanchHud.Shape(bar, white);
                float v = Mathf.Clamp01(values[i]);
                GUI.color = i >= 3 ? new Color(0.45f, 0.66f, 0.92f) : v < 0.25f ? new Color(0.86f, 0.33f, 0.24f) : v < 0.5f ? new Color(0.93f, 0.74f, 0.3f) : new Color(0.55f, 0.8f, 0.42f);
                Ranch.RanchHud.Shape(new Rect(bar.x, bar.y, bar.width * v, bar.height), white);
            }
            GUI.color = Color.white;
        }

        void ApplyLook()
        {
            transform.rotation = Quaternion.Euler(0f, yaw, 0f);
            if (view != null) view.localRotation = Quaternion.Euler(pitch, 0f, 0f);
        }

        /// <summary>One finger anywhere is the move stick. Two fingers together drag the camera.</summary>
        void ReadTouches(ref Vector2 move, ref Vector2 look)
        {
            int active = 0, only = -1;
            Vector2 onlyPos = Vector2.zero, delta = Vector2.zero;
            bool onlyBegan = false;
            for (int i = 0; i < Input.touchCount; i++)
            {
                Touch t = Input.GetTouch(i);
                bool ended = t.phase == TouchPhase.Ended || t.phase == TouchPhase.Canceled;
                if (t.phase == TouchPhase.Began && OverButton(new Vector2(t.position.x, GameScreen.height - t.position.y)))
                    buttonFingers.Add(t.fingerId);
                if (buttonFingers.Contains(t.fingerId))
                {
                    if (ended) buttonFingers.Remove(t.fingerId);
                    continue;
                }
                if (ended) continue;
                active++;
                only = t.fingerId;
                onlyPos = t.position;
                onlyBegan = t.phase == TouchPhase.Began;
                delta += t.deltaPosition;
            }
            if (Input.touchCount == 0) buttonFingers.Clear();

            if (active >= 2)
            {
                // Camera: both fingers drag together. Walking pauses until one finger is down again.
                look += delta / active;
                moveFinger = -1;
                lookFinger = 1;
                afterLook = true;
                return;
            }
            lookFinger = -1;
            if (active == 0)
            {
                moveFinger = -1;
                afterLook = false;
                return;
            }
            if (moveFinger != only)
            {
                // A finger left over from a camera drag does not start walking; a fresh touch does.
                if (afterLook && !onlyBegan) return;
                moveFinger = only;
                stickOrigin = stickNow = onlyPos;
            }
            afterLook = false;
            stickNow = onlyPos;
            Vector2 off = stickNow - stickOrigin;
            float r = StickRadius();
            if (off.magnitude > r) stickOrigin = stickNow - off.normalized * r;
            move += Vector2.ClampMagnitude((stickNow - stickOrigin) / r, 1f);
        }

        void ReadKeyboardAndMouse(ref Vector2 move, ref Vector2 look)
        {
            if (Input.touchCount > 0) return;
            float x = (Input.GetKey(KeyCode.D) ? 1f : 0f) - (Input.GetKey(KeyCode.A) ? 1f : 0f);
            float y = (Input.GetKey(KeyCode.W) ? 1f : 0f) - (Input.GetKey(KeyCode.S) ? 1f : 0f);
            if (x != 0f || y != 0f)
            {
                Vector2 k = new Vector2(x, y).normalized * (Input.GetKey(KeyCode.LeftShift) ? 1f : 0.7f);
                move += k;
            }
            if (Input.GetMouseButton(1))
            {
                look += new Vector2(Input.GetAxisRaw("Mouse X"), Input.GetAxisRaw("Mouse Y")) * 12f;
            }
        }

        static float StickRadius() => Mathf.Max(40f, (GameScreen.dpi > 1f ? GameScreen.dpi : 326f) * 0.42f);

        static Rect LookButtonRect()
        {
            float h = Mathf.Max(30f, Ranch.RanchHud.ButtonBase * 0.075f);
            float w = h * 4.6f;
            return new Rect(GameScreen.width - w - h * 0.9f, h * 0.5f, w, h);
        }

        // "Exit water" (B236): shown while wading or swimming, on foot or riding; puts you on the nearest shore.
        bool inWater;
        float waterCheckAt;
        float diveDepth;          // meters under the surface swim level
        int diveDir;              // +1 while Dive is held, -1 while Up is held
        float seaLift, seaBedAt;  // under the sea: meters swum up off the sea bed
        bool overSeaBed;
        bool hasScuba;

        static Rect WaterButtonRect()
        {
            Rect look = LookButtonRect();
            float w = look.height * 3.4f;
            // left of the three-dot list, so the two never cover each other
            return new Rect(GameScreen.width - w - look.height * 4.5f, look.y + look.height * 1.35f, w, look.height);
        }

        void ExitWater()
        {
            Vector3 from = mount != null ? mount.transform.position : transform.position;
            if (!RanchWater.Shore(from, out Vector3 shore)) { Say("No shore close by. Keep swimming toward land."); return; }
            if (mount != null) mount.PlaceAt(shore);
            else
            {
                body.enabled = false;
                transform.position = shore;
                body.enabled = true;
                fallSpeed = 0f;
                velocity = Vector3.zero;
            }
            inWater = false;
            Say("Back on dry land.");
        }

        /// <summary>Stands the player on a spot, at rest (World.CanalGuard: out of the canal, back on the quay).</summary>
        public void StandAt(Vector3 spot)
        {
            if (body == null) body = GetComponent<CharacterController>();
            body.enabled = false;
            transform.position = spot;
            body.enabled = true;
            fallSpeed = 0f;
            velocity = Vector3.zero;
            SetSafeSpot(spot);
        }

        static Rect MapButtonRect()
        {
            Rect look = LookButtonRect();
            float w = look.height * 2.2f;
            return new Rect(look.x - w - look.height * 0.4f, look.y, w, look.height);
        }

        void OnGUI()
        {
            if (RanchMap.IsOpen) return;
            if (buttonStyle == null)
            {
                buttonStyle = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter };
            }
            // Top right: one small three-dot button; Map and the look setting are on its list (B324).
            buttonStyle.fontSize = Mathf.Max(12, Ranch.RanchHud.FontBase / 38);
            GUI.color = new Color(1f, 1f, 1f, 0.8f);
            // Hidden while an open panel covers it (B1431: it sat under the city jobs page's Close on iPhones).
            if (!HorseChapter.UiLook.HudSpace.UnderPanel(RanchHud.MenuRect())
                && Ranch.RanchHud.Button(RanchHud.MenuRect(), RanchHud.Dots, buttonStyle)) RanchHud.MenuOpen = !RanchHud.MenuOpen;
            if (RanchHud.MenuOpen)
            {
                GUI.color = new Color(1f, 1f, 1f, 0.92f);
                if (RanchMap.Available && Ranch.RanchHud.Button(RanchHud.MenuSlot(0), "Map", buttonStyle)) { RanchHud.MenuOpen = false; RanchMap.Toggle(); GUI.color = Color.white; return; }
                if (Ranch.RanchHud.Button(RanchHud.MenuSlot(5), statsOpen ? "Hide horse" : "Horse", buttonStyle)) { statsOpen = !statsOpen; RanchHud.MenuOpen = false; }
                if (Ranch.RanchHud.Button(RanchHud.MenuSlot(6), "Stable all", buttonStyle)) { RanchHud.MenuOpen = false; StableAll(); }
                if (RanchPasture.Home != null && Ranch.RanchHud.Button(RanchHud.MenuSlot(TurnOutRow), "Turn out all", buttonStyle)) { RanchHud.MenuOpen = false; TurnOutAll(); }
                // A newly tamed wild horse goes home to a stall from wherever you are, ridden or not (user, Dec 25, 2026,
                // B1330: "you shouldn't have to ride home to put a newly-acquired wild horse in a stable - you could be very far away").
                var newHorse = NewWildHorse();
                if (newHorse != null && Ranch.RanchHud.Button(RanchHud.MenuSlot(SendHomeRow), "Send home", buttonStyle))
                {
                    RanchHud.MenuOpen = false;
                    if (newHorse == mount) DismountHorse();
                    if (leading == newHorse) { newHorse.Lead(null); leading = null; }
                    SendHome(newHorse);
                    GUI.color = Color.white;
                    return;
                }
                if (Ranch.RanchHud.Button(RanchHud.MenuSlot(3), dragScene ? "Look: drag" : "Look: turn", buttonStyle))
                {
                    dragScene = !dragScene;
                    PlayerPrefs.SetInt("ranch_look_drag_scene", dragScene ? 1 : 0);
                    PlayerPrefs.Save();
                    Say(dragScene ? "Two fingers now drag the scene." : "Two fingers now turn the view.");
                }
            }
            if (Time.time >= waterCheckAt)
            {
                waterCheckAt = Time.time + 0.3f;
                Vector3 spot = mount != null ? mount.transform.position : transform.position;
                inWater = RanchWater.SurfaceDepth(spot) > RanchWater.WadeDepth;
                hasScuba = RanchWallet.Count("scuba") > 0;
            }
            // Scuba (B108): on foot, swimming, with the set from Mark's Equipment. Hold to go down or come up.
            if (Event.current.type == EventType.Repaint) diveDir = 0;
            if (mount == null && Swimming && (hasScuba || transform.position.y < -3f))
            {
                GUI.color = new Color(1f, 1f, 1f, 0.9f);
                if (Ranch.RanchHud.RepeatButton(ActionRect(1), "Dive", buttonStyle)) diveDir = 1;
                if (diveDepth > 0.05f && Ranch.RanchHud.RepeatButton(ActionRect(2), "Up", buttonStyle)) diveDir = -1;
            }
            GUI.color = new Color(1f, 1f, 1f, 0.9f);
            buttonStyle.fontSize = Mathf.Max(14, Ranch.RanchHud.FontBase / 26);
            // A horse on the lead: the button stays up wherever you walk.
            if (leading != null && leading.Leader != transform) leading = null;       // the rope slipped
            if (leading != null && mount == null && Ranch.RanchHud.Button(ActionRect(4), "Let go", buttonStyle)) LetGo();
            DrawSit();
            if (mount == null && hopReady && !hopping && !Swimming && leading == null)
            {
                // On the touch itself, like the riding Jump (B621).
                bool hop = Ranch.RanchHud.RepeatButton(HopRect(), "Jump", buttonStyle);
                if (hop && !hopHeld) { hopHeld = true; hopAsk = true; }
                else if (!hop && Event.current.type == EventType.Repaint) hopHeld = false;
            }
            // The pump, hay and grain stand beside the stalls and the trough, so a horse is often within reach
            // too. Its buttons used to take the station's place, and the pump could not be worked (B414). With
            // both in reach the station's button sits beside the horse's.
            if (mount == null && nearHorse != null && nearStation != null) DrawStation(StationSideRect());
            if (mount != null)
            {
                // In the barn the Jump button becomes the stall button: the horse walks itself in (B411).
                var stallHere = mount.Stabling ? null : StallFor(mount, true);
                if (mount.Stabling) { if (Ranch.RanchHud.Button(RanchHud.JumpSlot, "Stop", buttonStyle)) mount.CancelStall(); }
                else if (mount.InStall)
                {
                    // In a stall the same button walks the horse out onto the aisle (B454).
                    if (Ranch.RanchHud.Button(RanchHud.JumpSlot, "Leave stall", buttonStyle) && mount.LeaveStall())
                        Say((mount.Needs != null ? mount.Needs.displayName : "The horse") + " walks out of the stall. Steer to take over.");
                }
                else if (stallHere != null)
                {
                    if (Ranch.RanchHud.Button(RanchHud.JumpSlot, "Stall " + stallHere.number, buttonStyle) && mount.GoToStall(stallHere))
                        Say((mount.Needs != null ? mount.Needs.displayName : "The horse") + " walks into stall " + stallHere.number + ". Steer to take over.");
                }
                else
                {
                    // Jump on the touch itself, not on lifting the finger (a plain button fires on release, which
                    // read as a delay; B621).
                    bool held = Ranch.RanchHud.RepeatButton(RanchHud.JumpSlot, "Jump", buttonStyle);
                    if (held && !jumpHeld)
                    {
                        jumpHeld = true;
                        if (!mount.Jump() && mount.JumpNote != null) Say(mount.JumpNote);
                    }
                    else if (!held && Event.current.type == EventType.Repaint) jumpHeld = false;
                }
                // Faster and slower. Sprint has no button of its own: it is the step above the gallop (B459).
                if (Ranch.RanchHud.Button(RanchHud.GaitArrow(true), RanchHud.ArrowUp, buttonStyle) || StepKey(1)) GaitStep(1);
                if (Ranch.RanchHud.Button(RanchHud.GaitArrow(false), RanchHud.ArrowDown, buttonStyle) || StepKey(-1)) GaitStep(-1);
                // The sprint energy shows under the faster arrow while it is being used or is coming back.
                Rect sr = RanchHud.GaitArrow(true);
                if (white != null && (mount.Sprinting || mount.Stamina < 0.995f))
                {
                    var eb = new Rect(sr.x, sr.yMax + 1f, sr.width, Mathf.Max(4f, sr.height * 0.08f));
                    GUI.color = new Color(0f, 0f, 0f, 0.45f);
                    Ranch.RanchHud.Shape(eb, white);
                    float e = mount.Stamina;
                    GUI.color = e < 0.2f ? new Color(0.86f, 0.33f, 0.24f) : mount.Sprinting ? new Color(0.93f, 0.74f, 0.3f) : new Color(0.55f, 0.8f, 0.42f);
                    Ranch.RanchHud.Shape(new Rect(eb.x, eb.y, eb.width * e, eb.height), white);
                    GUI.color = new Color(1f, 1f, 1f, 0.9f);
                }
                DrawJumpTiming();
                if (Ranch.RanchHud.Button(ActionRect(0), "Get off", buttonStyle)) { StepDown(); GUI.color = Color.white; return; }
                if (hintStyle == null) hintStyle = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold };
                hintStyle.fontSize = Mathf.Max(16, Ranch.RanchHud.FontBase / 22);
                var gr = new Rect(0f, GameScreen.height * 0.04f, GameScreen.width, GameScreen.height * 0.08f);
                string gait = mount.Backing ? "Back" : mount.Sprinting ? "Sprint" : !string.IsNullOrEmpty(mount.styleName) ? mount.styleName : Breeds.HorseBreed.GaitName(mount, mount.Gait, RanchHorse.GaitNames);   // "Rack" on a Saddlebred
                GUI.color = new Color(0f, 0f, 0f, 0.55f);
                Ranch.RanchHud.Label(new Rect(gr.x + 2f, gr.y + 2f, gr.width, gr.height), gait, hintStyle);
                GUI.color = Color.white;
                Ranch.RanchHud.Label(gr, gait, hintStyle);
            }
            else if (nearHorse != null)
            {
                bool busy = Time.time < busyUntil;
                if (!nearHorse.Tamed)
                {
                    // A wild horse: stroke it until it trusts you (treats and hay help), and then it will carry you.
                    string who = nearHorse.Needs != null ? nearHorse.Needs.displayName : "The horse";
                    if (nearHorse.Trust >= 0.999f)
                    {
                        if (Ranch.RanchHud.Button(ActionRect(0), "Ride", buttonStyle))
                        {
                            MountHorse(nearHorse);
                            Say(nearHorse.seaOnly ? who + " trusts you. It lives here in the sea, and it swims very fast." : who + " trusts you. Ride it home, or send it to a stall from wherever you are: \"Send home\" on the ... list.");
                            GUI.color = Color.white;
                            return;
                        }
                        // Bonded: it can go straight home to a free stall (user, Dec 23: "once you bond with a wild
                        // horse enough, you should be able to send to a stall"; B634).
                        if (!nearHorse.seaOnly && Ranch.RanchHud.Button(ActionRect(1), "Send to stall", buttonStyle)) { SendHome(nearHorse); GUI.color = Color.white; return; }
                    }
                    else
                    {
                        GUI.enabled = !busy;
                        if (Ranch.RanchHud.Button(ActionRect(0), "Pet", buttonStyle))
                        {
                            busyUntil = Time.time + 1.4f;
                            nearHorse.Eat(1.6f);
                            // Patience alone wins a wild horse: about ten strokes. Treats and hay only speed it up (B412).
                            bool calmBefore = nearHorse.Trust >= 0.5f;
                            nearHorse.Befriend(0.1f, 1f);
                            Say(nearHorse.Trust >= 0.999f ? who + " rests its head against you. It will let you ride.  " + RanchWallet.Earn(40, 25)
                                : nearHorse.trustCap < 1f ? who + " likes that, but only mer treats grow its bond."
                                : nearHorse.Trust >= 0.5f ? (calmBefore ? who + " leans into your hand. Keep going; a treat, hay or grain from your bag would hurry it along." : who + " is calm with you now. Keep stroking it.")
                                : who + " lets you stroke its neck.");
                            Did("pet");
                        }
                        GUI.enabled = true;
                        // Feed it from your arms or your bag (user, Dec 25, 2026, B1410: "you need to be able to give
                        // hay/treats/grain to wild horses to tame them", "it says that would help, but you can't do it
                        // now"): hay and grain count for more than a stroke, a treat (the Treat button) most of all.
                        int bagHay = RanchWallet.Count(RanchTrailCare.Hay), bagGrain = RanchWallet.Count(RanchTrailCare.Grain);
                        int hayHere = (carryingHay ? hay : 0) + bagHay, grainHere = grain + bagGrain;
                        if (hayHere > 0 && Ranch.RanchHud.Button(ActionRect(1), "Feed hay (" + hayHere + ")", buttonStyle))
                        {
                            string no = Refused(nearHorse);
                            if (no != null) { Say(no); GUI.color = Color.white; return; }
                            if (carryingHay && hay > 0) hay = Mathf.Max(0, hay - 1); else RanchWallet.Add(RanchTrailCare.Hay, -1);
                            bool was = nearHorse.Trust >= 0.999f;
                            nearHorse.Befriend(0.35f, 1f);
                            nearHorse.Eat(6f);
                            Say(nearHorse.Trust >= 0.999f ? who + " eats from your hand. It will let you ride." + (was ? "" : "  " + RanchWallet.Earn(40, 25)) : who + " takes the hay. Stroke it some more, or offer a treat.");
                        }
                        if (grainHere > 0 && Ranch.RanchHud.Button(ActionRect(2), "Feed grain (" + grainHere + ")", buttonStyle))
                        {
                            string no = Refused(nearHorse);
                            if (no != null) { Say(no); GUI.color = Color.white; return; }
                            if (grain > 0) grain--; else RanchWallet.Add(RanchTrailCare.Grain, -1);
                            bool was = nearHorse.Trust >= 0.999f;
                            nearHorse.Befriend(0.3f, 1f);
                            nearHorse.Eat(4f);
                            Say(nearHorse.Trust >= 0.999f ? who + " eats the grain from your hand. It will let you ride." + (was ? "" : "  " + RanchWallet.Earn(40, 25)) : who + " takes the grain. Stroke it some more, or offer a treat.");
                        }
                    }
                }
                else if (Ranch.RanchHud.Button(ActionRect(0), "Ride", buttonStyle))
                {
                    string no = RefusedRide(nearHorse);
                    if (no != null) Say(no);
                    else { MountHorse(nearHorse); GUI.color = Color.white; return; }
                }
                else if (nearHorse.Needs != null)
                {
                    GUI.enabled = !busy;
                    if (WashRackAt(nearHorse) != null) { if (Ranch.RanchHud.Button(ActionRect(1), "Wash", buttonStyle)) WashHorse(nearHorse); }
                    else if (Ranch.RanchHud.Button(ActionRect(1), "Brush", buttonStyle)) BrushHorse(nearHorse);
                    GUI.enabled = true;
                    bool own = CareFirst != null && CareFirst(nearHorse);
                    if (!own && grain > 0 && Ranch.RanchHud.Button(ActionRect(2), "Feed grain (" + grain + ")", buttonStyle)) FeedGrain(nearHorse);
                    else if (!own && grain == 0 && carryingHay && Ranch.RanchHud.Button(ActionRect(2), "Feed hay (" + hay + ")", buttonStyle)) FeedHorse(nearHorse);
                    else if ((own || (grain == 0 && !carryingHay)) && ExtraCare != null)
                    {
                        // Sweet feed or electrolytes from the treat shop (Backlog.HorseBoosts).
                        string extra = ExtraCare(nearHorse, false);
                        if (extra != null && Ranch.RanchHud.Button(ActionRect(2), extra, buttonStyle)) { string done = ExtraCare(nearHorse, true); if (!string.IsNullOrEmpty(done)) Say(done); }
                    }
                }
                // Lead a horse of your own on foot: to a stall, to the trough, or out to grass.
                if (leading == null && nearHorse.Tamed && !nearHorse.keepIn && nearHorse.Leader == null && Ranch.RanchHud.Button(ActionRect(4), "Lead", buttonStyle))
                {
                    leading = nearHorse;
                    nearHorse.Lead(transform);
                    Say((nearHorse.Needs != null ? nearHorse.Needs.displayName : "The horse") + " follows you. Let go in a stall or out at grass.");
                }
                // A tamed wild horse not yet home: send it to a free stall from wherever it is (B634).
                // In the left column, so the Brush button in the same row never hides it (B1330).
                if (nearHorse.wild && nearHorse.Tamed && !nearHorse.AtRanch && leading == null &&
                    Ranch.RanchHud.Button(RanchHud.ActionSlot(1, 1), "Send to stall", buttonStyle)) { SendHome(nearHorse); GUI.color = Color.white; return; }
                // Near the barn, a horse of yours can be sent to its stall by itself (B411); the treat button gives way there.
                var sendTo = nearHorse.Stabling || nearHorse.keepIn ? null : StallFor(nearHorse, false);
                // A horse of yours standing in a stall can be brought out onto the aisle (B454).
                bool bringOut = sendTo == null && !nearHorse.keepIn && !nearHorse.Stabling && nearHorse.Tamed && nearHorse.InStall;
                // Or straight out to the pasture (B1218).
                if (bringOut && RanchPasture.Home != null && Ranch.RanchHud.Button(RanchHud.ActionSlot(3, 1), "To pasture", buttonStyle))
                {
                    if (leading == nearHorse) leading = null;
                    if (nearHorse.TurnOut()) Say((nearHorse.Needs != null ? nearHorse.Needs.displayName : "The horse") + " walks out to the pasture.");
                }
                else if (bringOut && Ranch.RanchHud.Button(ActionRect(3), "Bring out", buttonStyle))
                {
                    if (leading == nearHorse) leading = null;
                    if (nearHorse.LeaveStall()) Say((nearHorse.Needs != null ? nearHorse.Needs.displayName : "The horse") + " walks out of the stall.");
                }
                if (sendTo != null && Ranch.RanchHud.Button(ActionRect(3), "To stall " + sendTo.number, buttonStyle))
                {
                    if (leading == nearHorse) leading = null;
                    if (nearHorse.GoToStall(sendTo)) Say((nearHorse.Needs != null ? nearHorse.Needs.displayName : "The horse") + " walks to stall " + sendTo.number + ".");
                }
                int treats = RanchWallet.Count("treat");
                if (sendTo == null && !bringOut && treats > 0 && nearHorse != null && Ranch.RanchHud.Button(ActionRect(3), "Treat (" + treats + ")", buttonStyle))
                {
                    string no = Refused(nearHorse);
                    if (no != null) { Say(no); GUI.color = Color.white; return; }
                    RanchWallet.Add("treat", -1);
                    nearHorse.Eat(2.5f);
                    string name = nearHorse.Needs != null ? nearHorse.Needs.displayName : "The horse";
                    if (nearHorse.wild && !nearHorse.Tamed)
                    {
                        bool was = nearHorse.Trust >= 0.999f;
                        nearHorse.Befriend(0.5f, 1f);          // a treat wins it over fastest (B1410)
                        Say(nearHorse.Trust >= 0.999f ? name + " takes the treat and trusts you now." + (was ? "" : "  " + RanchWallet.Earn(40, 25)) : name + " takes the treat from your hand.");
                    }
                    else
                    {
                        if (nearHorse.Needs != null) nearHorse.Needs.Feed(0.2f);
                        Say(name + " crunches the treat.");
                    }
                    Did("treat");
                }
            }
            else if (nearStation != null) DrawStation(ActionRect(0));
            // Riding: the horse panel shows only when a need runs low; beside a horse on foot it shows in full (B324).
            // The horse's panel (needs, talents, name) opens only from the three-dot list (B460).
            if (statsOpen)
            {
                var shownHorse = mount != null ? mount : nearHorse != null ? nearHorse : Companion;
                if (shownHorse == null) { statsOpen = false; Say("No horse of yours is near."); }
                else
                {
                    DrawNeeds(shownHorse, false);
                    // A Hide button on the panel itself ("When showing horse stats, button to hide stats should be
                    // visible", user, Dec 22, 2026; B535), under its bottom right corner.
                    float bu = NeedsUnit, bw = NeedsWidth(bu, shownHorse.Tamed);
                    float bh = Mathf.Max(36f, bu * 1.6f);
                    statsHideRect = new Rect(NeedsX(bu) + bw - bh * 2.6f + bu * 0.5f, RanchHud.HorsePanelBottom + bu * 0.25f, bh * 2.6f, bh);
                    if (Ranch.RanchHud.Button(statsHideRect, "Hide", buttonStyle)) statsOpen = false;
                }
            }

            if (Time.time < noticeUntil && notice.Length > 0)
            {
                if (hintStyle == null) hintStyle = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold };
                hintStyle.fontSize = Mathf.Max(14, Ranch.RanchHud.FontBase / 28);
                var nr = new Rect(0f, GameScreen.height * 0.74f, GameScreen.width, GameScreen.height * 0.1f);
                GUI.color = new Color(0f, 0f, 0f, 0.6f);
                Ranch.RanchHud.Label(new Rect(nr.x + 2f, nr.y + 2f, nr.width, nr.height), notice, hintStyle);
                GUI.color = Color.white;
                Ranch.RanchHud.Label(nr, notice, hintStyle);
            }

            if (hintAlpha > 0.01f)
            {
                if (hintStyle == null)
                {
                    hintStyle = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold };
                }
                hintStyle.fontSize = Mathf.Max(14, Ranch.RanchHud.FontBase / 26);
                var rect = new Rect(0f, GameScreen.height * 0.86f, GameScreen.width, GameScreen.height * 0.1f);
                const string hint = "One finger: move and turn     Two fingers: look around";
                GUI.color = new Color(0f, 0f, 0f, 0.55f * hintAlpha);
                Ranch.RanchHud.Label(new Rect(rect.x + 2f, rect.y + 2f, rect.width, rect.height), hint, hintStyle);
                GUI.color = new Color(1f, 1f, 1f, hintAlpha);
                Ranch.RanchHud.Label(rect, hint, hintStyle);
            }
            GUI.color = Color.white;
        }
    }
}
