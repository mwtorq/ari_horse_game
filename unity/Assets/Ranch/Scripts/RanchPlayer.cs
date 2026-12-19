using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// First-person walk around the ranch. One finger anywhere is a floating stick: up and down walks, left
    /// and right turns. Two fingers drag the camera (a corner button flips the drag direction). Keyboard and mouse work in the editor (WASD, hold right mouse button to look).
    /// </summary>
    [RequireComponent(typeof(CharacterController))]
    public class RanchPlayer : MonoBehaviour
    {
        public Transform view;
        public float eyeHeight = 1.62f;
        public float walkSpeed = 2.6f;
        public float runSpeed = 6.0f;
        public float lookDegreesPerInch = 105f;
        /// <summary>True: the scene follows the finger, like dragging a photo. False: the view turns toward the drag.</summary>
        public bool dragScene = true;
        public float turnDegreesPerSecond = 130f;
        public float acceleration = 14f;
        public float braking = 20f;
        public Vector3 boundsCenter;
        public float boundsRadius = 125f;

        CharacterController body;
        float yaw, pitch, fallSpeed;
        int moveFinger = -1, lookFinger = -1;
        Vector2 stickOrigin, stickNow, lookSmoothed;
        Vector3 velocity;
        float bobPhase, bobAmount, baseEye = -1f;
        bool hasMoved;
        float hintAlpha = 1f;

        // Riding
        RanchHorse[] horses;
        RanchHorse nearHorse, mount;
        float rideYaw, ridePitch = 14f, rideDistance = 5.2f;
        bool gaitLatch, afterLook;
        readonly System.Collections.Generic.HashSet<int> buttonFingers = new System.Collections.Generic.HashSet<int>();
        Vector3 camVelocity;
        GUIStyle hintStyle, buttonStyle;

        void Start()
        {
            body = GetComponent<CharacterController>();
            body.minMoveDistance = 0f;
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
        }

        void Update()
        {
            Vector2 move = Vector2.zero;
            Vector2 look = Vector2.zero;
            ReadTouches(ref move, ref look);
            ReadKeyboardAndMouse(ref move, ref look);

            float dt = Time.deltaTime;
            if (mount != null) { UpdateRiding(move, look, dt); return; }
            FindNearHorse();

            // Look: finger travel in inches, a little faster for quick flicks, lightly smoothed.
            float dpi = Screen.dpi > 1f ? Screen.dpi : 326f;
            Vector2 inches = look / dpi;
            float flick = dt > 0f ? inches.magnitude / dt : 0f;            // inches per second
            inches *= Mathf.Lerp(1f, 1.6f, Mathf.InverseLerp(1.5f, 7f, flick));
            lookSmoothed = Vector2.Lerp(lookSmoothed, inches, 1f - Mathf.Exp(-45f * dt));
            if (dragScene)
            {
                // What is under the finger roughly stays under it, with a boost so a full turn takes two swipes.
                Camera cam = view != null ? view.GetComponent<Camera>() : null;
                float fov = cam != null ? cam.fieldOfView : 50f;
                float perInch = fov / Mathf.Max(1f, Screen.height / dpi) * 2.2f;
                yaw -= lookSmoothed.x * perInch;
                pitch = Mathf.Clamp(pitch + lookSmoothed.y * perInch * 0.8f, -65f, 70f);
            }
            else
            {
                yaw += lookSmoothed.x * lookDegreesPerInch;
                pitch = Mathf.Clamp(pitch - lookSmoothed.y * lookDegreesPerInch * 0.8f, -65f, 70f);
            }
            ApplyLook();

            // Move: dead zone, then walk up to 60% push and ease into a run by full push.
            const float dead = 0.12f;
            // One finger does it all: up and down walks, left and right turns you.
            float turn = Mathf.Sign(move.x) * Mathf.Clamp01((Mathf.Abs(move.x) - dead) / (1f - dead));
            float raw = Mathf.Clamp01(Mathf.Abs(move.y));
            float push = Mathf.Clamp01((raw - dead) / (1f - dead));
            if (push > 0.05f || Mathf.Abs(turn) > 0.05f) hasMoved = true;
            yaw += turn * Mathf.Abs(turn) * turnDegreesPerSecond * dt;
            ApplyLook();
            float speed = push < 0.6f ? walkSpeed * (push / 0.6f) : Mathf.Lerp(walkSpeed, runSpeed, (push - 0.6f) / 0.4f);
            if (move.y < 0f) speed *= 0.6f;                                  // backing up is slower
            Vector3 wish = push > 0.001f ? transform.forward * Mathf.Sign(move.y) * speed : Vector3.zero;
            float rate = wish.sqrMagnitude > velocity.sqrMagnitude ? acceleration : braking;
            velocity = Vector3.MoveTowards(velocity, wish, rate * dt);

            if (body.isGrounded && fallSpeed < 0f) fallSpeed = -2f;
            fallSpeed -= 18f * dt;
            Vector3 before = transform.position;
            body.Move((velocity + Vector3.up * fallSpeed) * dt);
            // Sliding along a fence should not leave stored speed pushing into it.
            Vector3 moved = transform.position - before;
            moved.y = 0f;
            if (dt > 0f && moved.magnitude / dt < velocity.magnitude * 0.5f) velocity = moved / dt;

            // Subtle step bob so walking does not feel like gliding.
            float pace = velocity.magnitude;
            bobAmount = Mathf.MoveTowards(bobAmount, pace > 0.3f && body.isGrounded ? 1f : 0f, dt * 4f);
            bobPhase += dt * Mathf.Lerp(7f, 12f, Mathf.InverseLerp(walkSpeed, runSpeed, pace));

            // Stay on the built part of the ranch.
            Vector3 flat = transform.position - boundsCenter;
            flat.y = 0f;
            float over = flat.magnitude - boundsRadius;
            if (over > 0f) body.Move(-flat.normalized * over);

            if (view != null && (hasMoved || look.sqrMagnitude > 0f))
            {
                Vector3 lp = view.localPosition;
                baseEye = Mathf.MoveTowards(baseEye < 0f ? lp.y : baseEye, eyeHeight, Time.deltaTime * 0.9f);
                lp.y = baseEye + Mathf.Sin(bobPhase) * 0.022f * bobAmount;
                view.localPosition = lp;
            }
            if (hasMoved) hintAlpha = Mathf.MoveTowards(hintAlpha, 0f, Time.deltaTime * 0.8f);
        }

        // ------------------------------------------------------------------ riding
        void FindNearHorse()
        {
            nearHorse = null;
            float best = 3.2f;
            if (horses == null) return;
            foreach (var h in horses)
            {
                if (h == null) continue;
                Vector3 to = h.transform.position - transform.position;
                to.y = 0f;
                if (to.magnitude < best) { best = to.magnitude; nearHorse = h; }
            }
        }

        void MountHorse(RanchHorse h)
        {
            mount = h;
            h.Mount();
            body.enabled = false;
            velocity = Vector3.zero;
            hasMoved = true;
            rideYaw = 0f;
            ridePitch = 14f;
            if (view != null) view.SetParent(null, true);
        }

        void DismountHorse()
        {
            RanchHorse h = mount;
            mount = null;
            h.Dismount();
            // Step down on the horse's left, the side riders use, or the right if that is blocked.
            Vector3 side = -h.transform.right;
            Vector3 from = h.transform.position + Vector3.up * 1.0f;
            if (Physics.SphereCast(from, 0.3f, side, out _, 1.6f, ~0, QueryTriggerInteraction.Ignore)) side = -side;
            Vector3 spot = h.transform.position + side * 1.5f + Vector3.up * 0.3f;
            transform.position = spot;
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
            if (!gaitLatch && Mathf.Abs(move.y) > 0.65f && Mathf.Abs(move.y) > Mathf.Abs(move.x))
            {
                mount.StepGait(move.y > 0f ? 1 : -1);
                gaitLatch = true;
            }
            else if (gaitLatch && Mathf.Abs(move.y) < 0.3f) gaitLatch = false;

            // Camera rides behind and above; a drag swings it around the horse and it drifts back when moving.
            float dpi = Screen.dpi > 1f ? Screen.dpi : 326f;
            Vector2 inches = look / dpi;
            float sign = dragScene ? -1f : 1f;
            rideYaw += inches.x * 90f * sign;
            ridePitch = Mathf.Clamp(ridePitch + inches.y * 60f * sign * -1f, -4f, 55f);
            if (look.sqrMagnitude < 0.01f && lookFinger < 0 && mount.Speed > 0.5f)
                rideYaw = Mathf.LerpAngle(rideYaw, 0f, 1f - Mathf.Exp(-0.9f * dt));

            transform.position = mount.transform.position;
            if (view == null) return;
            Vector3 focus = (mount.seat != null ? mount.seat.position : mount.transform.position + Vector3.up * 1.6f) + Vector3.up * 0.45f;
            Quaternion orbit = Quaternion.Euler(ridePitch, mount.transform.eulerAngles.y + rideYaw, 0f);
            float dist = rideDistance + mount.Speed * 0.12f;
            Vector3 back = orbit * Vector3.back;
            if (Physics.SphereCast(focus, 0.25f, back, out RaycastHit hit, dist, ~0, QueryTriggerInteraction.Ignore) &&
                !hit.collider.transform.IsChildOf(mount.transform))
                dist = Mathf.Max(1.2f, hit.distance);
            Vector3 want = focus + back * dist;
            view.position = Vector3.SmoothDamp(view.position, want, ref camVelocity, 0.12f);
            view.rotation = Quaternion.LookRotation(focus - view.position, Vector3.up);
        }

        Rect ActionRect(int slot)
        {
            float h = Mathf.Max(44f, Screen.height * 0.12f);
            float w = h * 2.3f;
            return new Rect(Screen.width - w - h * 0.5f, Screen.height - (h * 1.25f) * (slot + 1) - h * 0.3f, w, h);
        }

        bool OverButton(Vector2 gui)
        {
            if (LookButtonRect().Contains(gui)) return true;
            if (mount != null) return ActionRect(0).Contains(gui) || ActionRect(1).Contains(gui) || ActionRect(2).Contains(gui);
            return nearHorse != null && ActionRect(0).Contains(gui);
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
                if (t.phase == TouchPhase.Began && OverButton(new Vector2(t.position.x, Screen.height - t.position.y)))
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

        static float StickRadius() => Mathf.Max(40f, (Screen.dpi > 1f ? Screen.dpi : 326f) * 0.42f);

        static Rect LookButtonRect()
        {
            float h = Mathf.Max(30f, Screen.height * 0.075f);
            float w = h * 4.6f;
            return new Rect(Screen.width - w - h * 0.9f, h * 0.5f, w, h);
        }

        void OnGUI()
        {
            if (buttonStyle == null)
            {
                buttonStyle = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter };
            }
            buttonStyle.fontSize = Mathf.Max(12, Screen.height / 38);
            GUI.color = new Color(1f, 1f, 1f, 0.8f);
            if (GUI.Button(LookButtonRect(), dragScene ? "Look: drag the scene" : "Look: turn the view", buttonStyle))
            {
                dragScene = !dragScene;
                PlayerPrefs.SetInt("ranch_look_drag_scene", dragScene ? 1 : 0);
                PlayerPrefs.Save();
            }

            GUI.color = new Color(1f, 1f, 1f, 0.9f);
            buttonStyle.fontSize = Mathf.Max(14, Screen.height / 26);
            if (mount != null)
            {
                if (GUI.Button(ActionRect(2), "Faster", buttonStyle)) mount.StepGait(1);
                if (GUI.Button(ActionRect(1), "Slower", buttonStyle)) mount.StepGait(-1);
                if (GUI.Button(ActionRect(0), "Get off", buttonStyle)) { DismountHorse(); GUI.color = Color.white; return; }
                if (hintStyle == null) hintStyle = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold };
                hintStyle.fontSize = Mathf.Max(16, Screen.height / 22);
                var gr = new Rect(0f, Screen.height * 0.04f, Screen.width, Screen.height * 0.08f);
                string gait = RanchHorse.GaitNames[mount.Gait];
                GUI.color = new Color(0f, 0f, 0f, 0.55f);
                GUI.Label(new Rect(gr.x + 2f, gr.y + 2f, gr.width, gr.height), gait, hintStyle);
                GUI.color = Color.white;
                GUI.Label(gr, gait, hintStyle);
            }
            else if (nearHorse != null)
            {
                if (GUI.Button(ActionRect(0), "Ride", buttonStyle)) MountHorse(nearHorse);
            }

            if (hintAlpha > 0.01f)
            {
                if (hintStyle == null)
                {
                    hintStyle = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold };
                }
                hintStyle.fontSize = Mathf.Max(14, Screen.height / 26);
                var rect = new Rect(0f, Screen.height * 0.86f, Screen.width, Screen.height * 0.1f);
                const string hint = "One finger: move and turn     Two fingers: look around";
                GUI.color = new Color(0f, 0f, 0f, 0.55f * hintAlpha);
                GUI.Label(new Rect(rect.x + 2f, rect.y + 2f, rect.width, rect.height), hint, hintStyle);
                GUI.color = new Color(1f, 1f, 1f, hintAlpha);
                GUI.Label(rect, hint, hintStyle);
            }
            GUI.color = Color.white;
        }
    }
}
