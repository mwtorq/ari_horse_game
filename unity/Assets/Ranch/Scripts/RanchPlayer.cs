using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// First-person walk around the ranch. The lower left of the screen is a floating move stick; a drag
    /// anywhere else turns the view (a corner button flips the drag direction). Keyboard and mouse work in the editor (WASD, hold right mouse button to look).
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
        Texture2D ringTex, knobTex;
        GUIStyle hintStyle, buttonStyle;

        void Start()
        {
            body = GetComponent<CharacterController>();
            if (view == null && Camera.main != null) view = Camera.main.transform;
            if (view != null)
            {
                Vector3 e = view.rotation.eulerAngles;
                yaw = e.y;
                pitch = e.x > 180f ? e.x - 360f : e.x;
            }
            dragScene = PlayerPrefs.GetInt("ranch_look_drag_scene", 1) == 1;
            ringTex = Disc(128, 0.80f, 1.00f);
            knobTex = Disc(96, 0.00f, 1.00f);
            ApplyLook();
        }

        void Update()
        {
            Vector2 move = Vector2.zero;
            Vector2 look = Vector2.zero;
            ReadTouches(ref move, ref look);
            ReadKeyboardAndMouse(ref move, ref look);

            float dt = Time.deltaTime;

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
            float raw = Mathf.Clamp01(move.magnitude);
            float push = Mathf.Clamp01((raw - dead) / (1f - dead));
            if (push > 0.05f) hasMoved = true;
            float speed = push < 0.6f ? walkSpeed * (push / 0.6f) : Mathf.Lerp(walkSpeed, runSpeed, (push - 0.6f) / 0.4f);
            if (move.y < -0.3f) speed *= 0.7f;                               // backing up is slower
            Vector3 wish = push > 0.001f ? (transform.forward * move.y + transform.right * move.x).normalized * speed : Vector3.zero;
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

        void ApplyLook()
        {
            transform.rotation = Quaternion.Euler(0f, yaw, 0f);
            if (view != null) view.localRotation = Quaternion.Euler(pitch, 0f, 0f);
        }

        void ReadTouches(ref Vector2 move, ref Vector2 look)
        {
            bool moveSeen = false, lookSeen = false;
            for (int i = 0; i < Input.touchCount; i++)
            {
                Touch t = Input.GetTouch(i);
                bool ended = t.phase == TouchPhase.Ended || t.phase == TouchPhase.Canceled;
                if (t.phase == TouchPhase.Began)
                {
                    Vector2 gui = new Vector2(t.position.x, Screen.height - t.position.y);
                    if (LookButtonRect().Contains(gui)) continue;
                    // Walk stick: lower left of the screen only. Everywhere else drags the view.
                    if (t.position.x < Screen.width * 0.4f && t.position.y < Screen.height * 0.7f && moveFinger < 0)
                    {
                        moveFinger = t.fingerId;
                        stickOrigin = stickNow = t.position;
                    }
                    else if (lookFinger < 0)
                    {
                        lookFinger = t.fingerId;
                    }
                }
                if (t.fingerId == moveFinger)
                {
                    if (ended) { moveFinger = -1; continue; }
                    moveSeen = true;
                    stickNow = t.position;
                    Vector2 off = stickNow - stickOrigin;
                    float r = StickRadius();
                    if (off.magnitude > r) stickOrigin = stickNow - off.normalized * r;
                }
                else if (t.fingerId == lookFinger)
                {
                    if (ended) { lookFinger = -1; continue; }
                    lookSeen = true;
                    look += t.deltaPosition;
                }
            }
            if (!moveSeen) moveFinger = -1;
            if (!lookSeen) lookFinger = -1;
            if (moveFinger >= 0) move += Vector2.ClampMagnitude((stickNow - stickOrigin) / StickRadius(), 1f);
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

            if (moveFinger >= 0 && ringTex != null)
            {
                float r = StickRadius();
                Vector2 knob = stickOrigin + Vector2.ClampMagnitude(stickNow - stickOrigin, r);
                GUI.color = new Color(1f, 1f, 1f, 0.45f);
                GUI.DrawTexture(new Rect(stickOrigin.x - r, Screen.height - stickOrigin.y - r, r * 2f, r * 2f), ringTex);
                float kr = r * 0.42f;
                GUI.color = new Color(1f, 1f, 1f, 0.6f);
                GUI.DrawTexture(new Rect(knob.x - kr, Screen.height - knob.y - kr, kr * 2f, kr * 2f), knobTex);
            }
            if (hintAlpha > 0.01f)
            {
                if (hintStyle == null)
                {
                    hintStyle = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold };
                }
                hintStyle.fontSize = Mathf.Max(14, Screen.height / 26);
                var rect = new Rect(0f, Screen.height * 0.86f, Screen.width, Screen.height * 0.1f);
                const string hint = "Lower left: walk     Anywhere else: drag to look";
                GUI.color = new Color(0f, 0f, 0f, 0.55f * hintAlpha);
                GUI.Label(new Rect(rect.x + 2f, rect.y + 2f, rect.width, rect.height), hint, hintStyle);
                GUI.color = new Color(1f, 1f, 1f, hintAlpha);
                GUI.Label(rect, hint, hintStyle);
            }
            GUI.color = Color.white;
        }

        /// <summary>Soft white disc or ring with alpha, drawn once at start.</summary>
        static Texture2D Disc(int size, float inner, float outer)
        {
            var tex = new Texture2D(size, size, TextureFormat.RGBA32, false) { wrapMode = TextureWrapMode.Clamp };
            var px = new Color32[size * size];
            float half = size * 0.5f;
            for (int y = 0; y < size; y++)
            {
                for (int x = 0; x < size; x++)
                {
                    float d = Mathf.Sqrt((x + 0.5f - half) * (x + 0.5f - half) + (y + 0.5f - half) * (y + 0.5f - half)) / half;
                    float a = Mathf.Clamp01((outer - d) * half * 0.5f);
                    if (inner > 0f) a *= Mathf.Clamp01((d - inner) * half * 0.5f);
                    px[y * size + x] = new Color32(255, 255, 255, (byte)(a * 255f));
                }
            }
            tex.SetPixels32(px);
            tex.Apply(false, true);
            return tex;
        }
    }
}
