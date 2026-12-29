using UnityEngine;

namespace Ranch
{
    /// <summary>The camera behind the player on foot, and the player's own figure (B1526; user, Dec 25, 2026: "Camera
    /// angle for person should be behind, just like horse - not first person like currently"). It is the riding camera:
    /// two fingers swing it round you, the angle you set stays (B1507), and only a wall that hides you moves it. It
    /// follows more closely in rooms, stalls and aisles.</summary>
    public partial class RanchPlayer
    {
        const float WalkBack = 3.9f, RoomBack = 2.5f;     // meters behind you, outdoors and in a small room
        const float FootPitch = 8f, SaddlePitch = 14f;    // on foot lower, so your feet and the way ahead both show
        float otherPitch = SaddlePitch, pitchTo = -99f, pitchSpeed;      // the angle you set in the saddle, kept while you walk, and the other way round
        float swingTo;                                    // where an easy swing round ends: 0 behind you, or the open side of a seat
        readonly WalkFigure figure = new WalkFigure();
        bool swingBehind;
        float swingSpeed;
        bool holdsL, holdsR;
        Vector3 holdL, holdR;

        /// <summary>Something in your hands this frame (a barrow's handles, the mower's bar, the hose): where they hold it.</summary>
        public void HoldAt(Vector3? left, Vector3? right)
        {
            holdsL = left.HasValue; holdsR = right.HasValue;
            if (holdsL) holdL = left.Value;
            if (holdsR) holdR = right.Value;
        }

        /// <summary>Turns the player toward a spot (the rock being mined), by turn 0 to 1; the view stays where it is.</summary>
        public void TurnTo(Vector3 at, float turn)
        {
            Vector3 to = at - transform.position;
            to.y = 0f;
            if (mount != null || sitting || to.sqrMagnitude < 0.01f) return;
            float by = Mathf.DeltaAngle(yaw, Mathf.Atan2(to.x, to.z) * Mathf.Rad2Deg) * Mathf.Clamp01(turn);
            yaw += by;
            rideYaw = Mathf.Repeat(rideYaw - by + 180f, 360f) - 180f;
            camHeading = yaw;
            transform.rotation = Quaternion.Euler(0f, yaw, 0f);
        }

        /// <summary>Walking goes where the camera looks (user, Dec 28, 2026, B1842: "Now I can't run straight at gem mine"):
        /// with the view swung to one side, by two fingers or by mining a rock, pushing up walked you off sideways, the way
        /// you happened to face. Now you turn to face what is ahead on the screen as you set off, and the view stays still.</summary>
        void FaceTheView(float dt)
        {
            if (swingBehind || Mathf.Abs(rideYaw) < 0.01f) return;
            float by = Mathf.MoveTowards(0f, rideYaw, 600f * dt);
            yaw += by;
            rideYaw -= by;
            camHeading = yaw;
        }

        /// <summary>Where the player's head is on foot, for people who look at or greet the player; in the saddle or in
        /// a vehicle, the camera, as before.</summary>
        public static Vector3 HeadOr(Vector3 camera)
        {
            var p = onFoot;
            return p != null && p.isActiveAndEnabled && p.mount == null ? p.transform.position + Vector3.up * p.eyeHeight : camera;
        }
        static RanchPlayer onFoot;
        /// <summary>The player, while there is one in the scene.</summary>
        public static RanchPlayer Now => onFoot;

        /// <summary>Two fingers swing the camera round the horse or the person, and it stays there. It goes round with
        /// them only while they are being moved or steered.</summary>
        /// <summary>How far the horse has turned by itself out from under the view: finishing a turn after the rein is let go, or shifting
        /// at a halt. It stood askew on the screen from then on, however you steered (user, Dec 29, 2026, B1916: "Horse can't be easily
        /// straightened"), so this much, and only this much, comes back as you ride. The angle you set yourself stays (B1408).</summary>
        float skew, turnedAt = -10f;
        const float SkewBack = 45f, NearlyStraight = 12f;

        void Orbit(Vector2 look, Vector2 move)
        {
            float dpi = GameScreen.dpi > 1f ? GameScreen.dpi : 326f;
            Vector2 inches = look / dpi;
            float sign = dragScene ? -1f : 1f;
            float low = mount != null ? -4f : -12f;            // on foot a little lower, to look up at things
            bool turning = look.sqrMagnitude > 0.01f || lookFinger >= 0;
            if (turning && !wasTurning)
            {
                // Start from what is on screen now, including any move the camera made by itself.
                viewSolver.TakeOffsets(out float yawBy, out float pitchBy);
                rideYaw += yawBy;
                ridePitch = Mathf.Clamp(ridePitch + pitchBy, low, 55f);
            }
            if (turning) skew = 0f;
            else if (wasTurning && mount != null && Mathf.Abs(rideYaw) < NearlyStraight) { swingBehind = true; swingTo = 0f; }   // as good as behind it: put it right behind
            wasTurning = turning;
            // The view goes round with the horse only while you ride it somewhere: not while your fingers are on
            // the camera, and not when a standing horse shifts by itself (B1507). On foot only you turn yourself;
            // sitting down turns you to face out from the seat, and the camera stays put.
            float heading = mount != null ? mount.transform.eulerAngles.y : yaw;
            if (mount != null && (Mathf.Abs(move.x) > 0.15f || Mathf.Abs(mount.Pivot) > 0.001f)) turnedAt = Time.time;
            bool riding = mount != null && (Mathf.Abs(mount.Speed) > 0.3f || Time.time < turnedAt + 0.35f);
            bool follow = !turning && (mount != null ? riding : !sitting);
            if (!follow && !camFocusFresh)
            {
                float by = Mathf.DeltaAngle(camHeading, heading);
                rideYaw = Mathf.Repeat(rideYaw - by + 180f, 360f) - 180f;
                if (mount != null && !turning) skew -= by;
            }
            if (mount == null || swingBehind || camFocusFresh) skew = 0f;
            else if (riding && skew != 0f && !turning)
            {
                float back = Mathf.MoveTowards(0f, skew, SkewBack * Time.deltaTime);
                skew -= back;
                rideYaw = Mathf.Repeat(rideYaw - back + 180f, 360f) - 180f;
            }
            camHeading = heading;
            rideYaw += inches.x * 90f * sign;
            ridePitch = Mathf.Clamp(ridePitch + inches.y * 60f * sign * -1f, low, 55f);
            // Getting on a horse or up from a seat: one easy swing round to behind, unless you take the camera yourself.
            if (turning || Mathf.Abs(Mathf.DeltaAngle(rideYaw, swingTo)) < 0.5f) swingBehind = false;
            if (swingBehind) rideYaw = Mathf.SmoothDampAngle(rideYaw, swingTo, ref swingSpeed, 0.45f, 360f, Mathf.Max(Time.deltaTime, 0.0001f));
            else swingSpeed = 0f;
            if (turning || Mathf.Abs(ridePitch - pitchTo) < 0.2f) pitchTo = -99f;
            if (pitchTo > -90f) ridePitch = Mathf.SmoothDamp(ridePitch, pitchTo, ref pitchSpeed, 0.45f, 90f, Mathf.Max(Time.deltaTime, 0.0001f));
        }

        /// <summary>Between walking and riding: each keeps its own height of view, and the camera eases from one to the other.</summary>
        void SwapPitch()
        {
            float now = ridePitch, to = pitchTo > -90f ? pitchTo : ridePitch;
            pitchTo = otherPitch;
            otherPitch = to;
            ridePitch = now;
            pitchSpeed = 0f;
        }

        static readonly float[] SeatViews = { 0f, 30f, -30f, 110f, -110f, 90f, -90f, 135f, -135f, 60f, -60f };

        /// <summary>The side to see a seated player from: straight behind if there is room, else the first with room.</summary>
        public float SeatView(Vector3 focus, float faceYaw)
        {
            float best = 0f, most = 0f;
            foreach (float dy in SeatViews)
            {
                float free = viewSolver.WallFree(focus, Quaternion.Euler(FootPitch, faceYaw + dy, 0f) * Vector3.back, 2.4f, transform, riderFigure, out _);
                if (free > 2f) return dy;
                if (free > most + 0.1f) { most = free; best = dy; }
            }
            return best;
        }

        void OnEnable() => onFoot = this;

        void OnDisable()
        {
            // Driving, a menu or the creator: nobody stands about in the way, and the creator has the figure to itself.
            if (onFoot == this) onFoot = null;
            if (mount == null) figure.Release(true);
        }

        /// <summary>On foot, once everyone has moved: the figure, then the camera behind it.</summary>
        void LateUpdate()
        {
            float dt = Time.deltaTime;
            if (mount != null || dt <= 0f) { holdsL = holdsR = false; return; }
            FootView(dt);
            holdsL = holdsR = false;
        }

        void FootView(float dt)
        {
            Vector3 feet = transform.position;
            // Swimming starts waist deep: the body lies at the surface even where the water is shallower than you float.
            if (Swimming) feet.y = Mathf.Min(feet.y, waterTop - SwimChest);
            float camDist = WalkBack;
            if (view != null)
            {
                Vector3 focus = feet + Vector3.up * (sitting ? seatTop + 0.68f : OnRide ? rideHips.y - feet.y + 0.68f : sliding ? 0.8f : Swimming ? SwimChest + 0.1f : 1.5f);
                if ((focus - camFocus).sqrMagnitude > 64f) camFocusFresh = true;         // carried somewhere
                if (camFocusFresh)
                {
                    camFocus = focus; camVelocity = Vector3.zero; camFocusFresh = false;
                    camHeading = yaw;
                    viewSolver.Reset();
                }
                camFocus = Vector3.SmoothDamp(camFocus, focus, ref camVelocity, 0.08f, Mathf.Infinity, dt);
                float room = CameraView.ViewComfort.SteadyRoom(feet + Vector3.up * eyeHeight, transform, RanchHouse.CameraInside, dt);
                viewSolver.shortest = 1.1f; viewSolver.swingAt = 0.95f; viewSolver.over = room > 0.6f;
                view.position = viewSolver.Solve(camFocus, yaw + rideYaw, ridePitch, Mathf.Lerp(WalkBack, RoomBack, room), transform, riderFigure, dt);
                // Swimming at the top of the water, the camera stays over it too, not half under.
                if (Swimming && diveDepth < 0.2f && feet.y > -3f)
                {
                    float over = Mathf.Max(0f, RanchWater.Surface(feet)) + 0.4f;
                    if (view.position.y < over) view.position = new Vector3(view.position.x, over, view.position.z);
                }
                view.rotation = Quaternion.LookRotation(viewSolver.LookPoint(camFocus, view.position) - view.position, Vector3.up);
                camDist = Vector3.Distance(view.position, camFocus);
                if (viewCam == null) viewCam = view.GetComponent<Camera>();
                // Close quarters widen the view a little, so it is easy to see where to go (B562).
                CameraView.ViewComfort.Apply(viewCam, Mathf.Max(room * 12f, viewSolver.FovAdd), dt);
                CameraView.ViewComfort.NearWanted = 0f;
                if (viewCam != null && !RanchHouse.CameraInside) viewCam.nearClipPlane = CameraView.ViewComfort.NearBy(view.position, 0.1f);
                CameraView.ViewCut.Set(view.position, camFocus + Vector3.down * 0.5f, 1.4f);       // leaves and branches between are not drawn
            }
            bool air = hopping || jumping;
            float t = hopping ? Mathf.Clamp01(hopClock / Mathf.Max(0.01f, hopTime)) : 0f;
            figure.Step(riderFigure, new WalkFigure.Doing
            {
                feet = feet,
                yaw = yaw,
                speed = Vector3.Dot(velocity, transform.forward),
                turn = turnRate,
                airborne = air,
                rise = hopping ? Mathf.Lerp(4f, -4f, t) : fallSpeed,
                swimming = Swimming && !climbing,
                diving = plunging, divePitch = plungePitch,
                climbing = climbing && climbPart < 2, ladder = climbing ? ladder.position : feet,
                surface = Swimming && diveDepth < 0.2f && feet.y > -3f,
                sitting = sitting || RideWheel && rideState != RideState.GettingOff, astride = RideHorse && rideState != RideState.GettingOff,
                seat = OnRide ? rideHips : sitting ? new Vector3(seatSpot.x, seatFloor + seatTop, seatSpot.z) : feet,
                floor = OnRide ? rideFloor : seatFloor,
                camera = camDist,
                holdL = holdsL, holdR = holdsR, handL = holdL, handR = holdR,
                skates = OnSkates ? skatesFrom.skate : null, skating = skating, skateEffort = skateEffort,
                sliding = sliding, slideWay = slideWay,
            }, dt);
            turnRate = 0f;
        }

        /// <summary>For the build's stills: the player standing at a spot in a pose, seen from behind as in the game.
        /// `clip` poses the figure first (the editor plays no animation).</summary>
        public void FootStill(Camera cam, Vector3 feet, float faceYaw, float viewYaw, float viewPitch, float room, WalkFigure.Doing doing, System.Action clip, float stroke = 0f, bool overhead = true)
        {
            var solver = new CameraView.ViewSolver { shortest = 1.1f, swingAt = 0.95f, over = overhead && room > 0.6f };
            Vector3 focus = feet + Vector3.up * (doing.swimming ? SwimChest + 0.1f : doing.sitting || doing.astride ? doing.seat.y - feet.y + 0.68f : 1.5f);
            for (int i = 0; i < 90; i++) cam.transform.position = solver.Solve(focus, faceYaw + viewYaw, viewPitch, Mathf.Lerp(WalkBack, RoomBack, room), transform, riderFigure, 1f / 30f);
            cam.transform.rotation = Quaternion.LookRotation(solver.LookPoint(focus, cam.transform.position) - cam.transform.position, Vector3.up);
            CameraView.ViewCut.Set(cam.transform.position, focus + Vector3.down * 0.5f, 1.4f);
            doing.feet = feet; doing.yaw = faceYaw; doing.camera = Vector3.Distance(cam.transform.position, focus);
            riderFigure.gameObject.SetActive(true);
            clip?.Invoke();
            new WalkFigure().PoseForStill(riderFigure, doing, stroke);
        }

        /// <summary>For the build's stills: the figure standing, sitting down and getting up again as in the game, its Animator
        /// stepped by hand: `half` frames of each after a standing start. Each frame is handed over after the figure is posed.</summary>
        public void FootSit(Vector3 stand, float standYaw, Vector3 seatFeet, float seatYaw, Vector3 seat, float floor, float dt, int half, System.Action<int> each)
        {
            var anim = riderFigure.GetComponent<Animator>();
            if (anim == null) return;
            var was = anim.cullingMode;
            anim.cullingMode = AnimatorCullingMode.AlwaysAnimate;
            riderFigure.gameObject.SetActive(true);
            anim.Rebind();
            var sitter = new WalkFigure();
            for (int i = -20; i < half * 2; i++)
            {
                bool down = i >= 0 && i < half;
                anim.Update(dt);
                sitter.Step(riderFigure, new WalkFigure.Doing { feet = down ? seatFeet : stand, yaw = down || i >= half ? seatYaw : standYaw,
                    sitting = down, seat = down ? seat : stand, floor = floor, camera = 4f }, dt);
                if (i >= 0) each(i);
            }
            anim.cullingMode = was;
        }

        /// <summary>For the build's check of the walk (B1589): the figure moving as in the game, its Animator stepped by hand.
        /// Each frame is handed over after the figure is posed; the player walks along its own line from `feet`.</summary>
        public void FootGait(Vector3 feet, float faceYaw, float speed, float dt, int frames, System.Action<int, Vector3> each)
        {
            var anim = riderFigure.GetComponent<Animator>();
            if (anim == null) return;
            var was = anim.cullingMode;
            anim.cullingMode = AnimatorCullingMode.AlwaysAnimate;
            riderFigure.gameObject.SetActive(true);
            anim.Rebind();
            var walker = new WalkFigure();
            Vector3 along = Quaternion.Euler(0f, faceYaw, 0f) * Vector3.forward;
            const int settle = 45;                       // standing to full speed first
            for (int i = 0; i < settle + frames; i++)
            {
                Vector3 at = feet + along * speed * dt * Mathf.Max(0, i - settle);
                foreach (var h in Physics.RaycastAll(at + Vector3.up * 2f, Vector3.down, 5f, ~0, QueryTriggerInteraction.Ignore))
                    if (h.collider is TerrainCollider) at.y = h.point.y;
                anim.Update(dt);
                walker.Step(riderFigure, new WalkFigure.Doing { feet = at, yaw = faceYaw, speed = speed, camera = 4f }, dt);
                if (i >= settle) each(i - settle, at);
            }
            anim.cullingMode = was;
        }
    }
}
