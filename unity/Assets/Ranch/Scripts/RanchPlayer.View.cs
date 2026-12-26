using UnityEngine;

namespace Ranch
{
    /// <summary>The camera behind the player on foot, and the player's own figure (B1526; user, Dec 25, 2026: "Camera
    /// angle for person should be behind, just like horse - not first person like currently"). It is the riding camera:
    /// two fingers swing it round you, the angle you set stays (B1507), and only a wall that hides you moves it. It
    /// follows more closely in rooms, stalls and aisles.</summary>
    public partial class RanchPlayer
    {
        const float WalkBack = 3.3f, RoomBack = 2.3f;     // meters behind you, outdoors and in a small room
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

        /// <summary>Where the player's head is on foot, for people who look at or greet the player; in the saddle or in
        /// a vehicle, the camera, as before.</summary>
        public static Vector3 HeadOr(Vector3 camera)
        {
            var p = onFoot;
            return p != null && p.isActiveAndEnabled && p.mount == null ? p.transform.position + Vector3.up * p.eyeHeight : camera;
        }
        static RanchPlayer onFoot;

        /// <summary>Two fingers swing the camera round the horse or the person, and it stays there. It goes round with
        /// them only while they are being moved or steered.</summary>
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
            wasTurning = turning;
            // The view goes round with the horse only while you ride it somewhere: not while your fingers are on
            // the camera, and not when a standing horse shifts by itself (B1507). On foot only you turn yourself;
            // sitting down turns you to face out from the seat, and the camera stays put.
            float heading = mount != null ? mount.transform.eulerAngles.y : yaw;
            bool follow = !turning && (mount != null ? Mathf.Abs(mount.Speed) > 0.3f || Mathf.Abs(move.x) > 0.15f : !sitting);
            if (!follow && !camFocusFresh) rideYaw = Mathf.Repeat(rideYaw - Mathf.DeltaAngle(camHeading, heading) + 180f, 360f) - 180f;
            camHeading = heading;
            rideYaw += inches.x * 90f * sign;
            ridePitch = Mathf.Clamp(ridePitch + inches.y * 60f * sign * -1f, low, 55f);
            // Getting on a horse or up from a seat: one easy swing round to behind, unless you take the camera yourself.
            if (turning || Mathf.Abs(rideYaw) < 0.5f) swingBehind = false;
            if (swingBehind) rideYaw = Mathf.SmoothDampAngle(rideYaw, 0f, ref swingSpeed, 0.45f, 360f, Mathf.Max(Time.deltaTime, 0.0001f));
            else swingSpeed = 0f;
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
                Vector3 focus = feet + Vector3.up * (sitting ? seatTop + 0.68f : Swimming ? SwimChest + 0.1f : 1.5f);
                if ((focus - camFocus).sqrMagnitude > 64f) camFocusFresh = true;         // carried somewhere
                if (camFocusFresh)
                {
                    camFocus = focus; camVelocity = Vector3.zero; camFocusFresh = false;
                    camHeading = yaw;
                    viewSolver.Reset();
                }
                camFocus = Vector3.SmoothDamp(camFocus, focus, ref camVelocity, 0.08f, Mathf.Infinity, dt);
                float room = CameraView.ViewComfort.SteadyRoom(feet + Vector3.up * eyeHeight, transform, RanchHouse.CameraInside, dt);
                viewSolver.shortest = 1.1f; viewSolver.swingAt = 0.95f;
                view.position = viewSolver.Solve(camFocus, yaw + rideYaw, ridePitch, Mathf.Lerp(WalkBack, RoomBack, room), transform, riderFigure, dt);
                // Swimming at the top of the water, the camera stays over it too, not half under.
                if (Swimming && diveDepth < 0.2f && feet.y > -3f)
                {
                    float over = Mathf.Max(0f, RanchWater.Surface(feet)) + 0.4f;
                    if (view.position.y < over) view.position = new Vector3(view.position.x, over, view.position.z);
                }
                view.rotation = Quaternion.LookRotation(viewSolver.LookPoint(camFocus, view.position) + Vector3.up * 0.12f - view.position, Vector3.up);
                camDist = Vector3.Distance(view.position, camFocus);
                if (viewCam == null) viewCam = view.GetComponent<Camera>();
                // Close quarters widen the view a little, so it is easy to see where to go (B562).
                CameraView.ViewComfort.Apply(viewCam, Mathf.Max(room * 12f, viewSolver.FovAdd), dt);
                CameraView.ViewComfort.NearWanted = 0f;
                if (viewCam != null && !RanchHouse.CameraInside) viewCam.nearClipPlane = 0.1f;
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
                swimming = Swimming,
                surface = Swimming && diveDepth < 0.2f && feet.y > -3f,
                sitting = sitting,
                seat = sitting ? new Vector3(seatSpot.x, seatFloor + seatTop, seatSpot.z) : feet,
                floor = seatFloor,
                camera = camDist,
                holdL = holdsL, holdR = holdsR, handL = holdL, handR = holdR,
            }, dt);
            turnRate = 0f;
        }

        /// <summary>For the build's stills: the player standing at a spot in a pose, seen from behind as in the game.
        /// `clip` poses the figure first (the editor plays no animation).</summary>
        public void FootStill(Camera cam, Vector3 feet, float faceYaw, float viewYaw, float viewPitch, float room, WalkFigure.Doing doing, System.Action clip, float stroke = 0f)
        {
            var solver = new CameraView.ViewSolver { shortest = 1.1f, swingAt = 0.95f };
            Vector3 focus = feet + Vector3.up * (doing.swimming ? SwimChest + 0.1f : doing.sitting ? doing.seat.y - feet.y + 0.68f : 1.5f);
            for (int i = 0; i < 90; i++) cam.transform.position = solver.Solve(focus, faceYaw + viewYaw, viewPitch, Mathf.Lerp(WalkBack, RoomBack, room), transform, riderFigure, 1f / 30f);
            cam.transform.rotation = Quaternion.LookRotation(solver.LookPoint(focus, cam.transform.position) + Vector3.up * 0.12f - cam.transform.position, Vector3.up);
            CameraView.ViewCut.Set(cam.transform.position, focus + Vector3.down * 0.5f, 1.4f);
            doing.feet = feet; doing.yaw = faceYaw; doing.camera = Vector3.Distance(cam.transform.position, focus);
            riderFigure.gameObject.SetActive(true);
            clip?.Invoke();
            new WalkFigure().PoseForStill(riderFigure, doing, stroke);
        }
    }
}
