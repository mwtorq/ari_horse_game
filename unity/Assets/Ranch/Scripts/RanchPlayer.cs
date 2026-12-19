using UnityEngine;

namespace Ranch
{
    /// <summary>
    /// First-person walk around the ranch. Left half of the screen is a floating move stick, the right half
    /// drags the view. Keyboard and mouse work in the editor (WASD, hold right mouse button to look).
    /// </summary>
    [RequireComponent(typeof(CharacterController))]
    public class RanchPlayer : MonoBehaviour
    {
        public Transform view;
        public float eyeHeight = 1.62f;
        public float walkSpeed = 1.7f;
        public float runSpeed = 4.4f;
        public float lookDegreesPerInch = 60f;
        public Vector3 boundsCenter;
        public float boundsRadius = 125f;

        CharacterController body;
        float yaw, pitch, fallSpeed;
        int moveFinger = -1, lookFinger = -1;
        Vector2 stickOrigin, stickNow;
        bool hasMoved;
        float hintAlpha = 1f;
        Texture2D ringTex, knobTex;
        GUIStyle hintStyle;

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

            float dpi = Screen.dpi > 1f ? Screen.dpi : 326f;
            yaw += look.x / dpi * lookDegreesPerInch;
            pitch = Mathf.Clamp(pitch - look.y / dpi * lookDegreesPerInch, -65f, 70f);
            ApplyLook();

            float push = Mathf.Clamp01(move.magnitude);
            if (push > 0.05f) hasMoved = true;
            float speed = push < 0.75f ? walkSpeed * (push / 0.75f) : Mathf.Lerp(walkSpeed, runSpeed, (push - 0.75f) / 0.25f);
            Vector3 dir = push > 0.001f ? (transform.forward * move.y + transform.right * move.x).normalized : Vector3.zero;

            if (body.isGrounded && fallSpeed < 0f) fallSpeed = -2f;
            fallSpeed -= 18f * Time.deltaTime;
            body.Move((dir * speed + Vector3.up * fallSpeed) * Time.deltaTime);

            // Stay on the built part of the ranch.
            Vector3 flat = transform.position - boundsCenter;
            flat.y = 0f;
            float over = flat.magnitude - boundsRadius;
            if (over > 0f) body.Move(-flat.normalized * over);

            if (view != null && (hasMoved || look.sqrMagnitude > 0f))
            {
                Vector3 lp = view.localPosition;
                lp.y = Mathf.MoveTowards(lp.y, eyeHeight, Time.deltaTime * 0.9f);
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
                    if (t.position.x < Screen.width * 0.5f && moveFinger < 0)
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
                }
                else if (t.fingerId == lookFinger)
                {
                    if (ended) { lookFinger = -1; continue; }
                    lookSeen = true;
                    if (t.phase == TouchPhase.Moved) look += t.deltaPosition;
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

        static float StickRadius() => Mathf.Max(40f, Screen.height * 0.12f);

        void OnGUI()
        {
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
                const string hint = "Left thumb: walk     Right thumb: look around";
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
