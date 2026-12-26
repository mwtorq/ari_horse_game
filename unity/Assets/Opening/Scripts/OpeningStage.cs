using System;
using UnityEngine;
using UnityEngine.Rendering;

namespace Opening
{
    /// <summary>Puts the apartment's light back each frame, after the day clock, the seasons and the drawn style (order
    /// 1000) have set the world's.</summary>
    [DefaultExecutionOrder(2000)]
    public class OpeningLightHold : MonoBehaviour
    {
        public System.Action hold;
        void LateUpdate() { hold?.Invoke(); }
    }

    /// <summary>
    /// The 3D stage for the opening: loads the apartment far outside the world, seats a copy of the player's
    /// rider on the couch with the pink phone, lights the room for dusk (and puts the world's lighting back
    /// afterwards), and moves the camera between shots. Also used in edit mode for the CI screenshots.
    /// </summary>
    public class OpeningStage : IDisposable
    {
        public enum Shot { Window, Wide, OverShoulder, PhoneClose, Face }

        public ApartmentSet set;
        public CouchRider rider;
        public Transform phone;
        public Light lamp, glow;
        readonly System.Collections.Generic.List<Material> ownMats = new System.Collections.Generic.List<Material>();
        public Camera cam;
        readonly GameObject root;
        readonly Material screenMat;
        static readonly int EmissionColor = Shader.PropertyToID("_EmissionColor");
        static readonly int BaseColor = Shader.PropertyToID("_BaseColor");

        // Saved world lighting
        AmbientMode ambMode; Color ambSky, ambEq, ambGround; float reflInt; bool fog;
        Quaternion sunRot; Color sunColor; float sunInt; LightShadows sunShadows; float sunStrength; bool sunOn;
        Light sun;
        float camNear, camFar, camFov;
        int camMask = ~0;

        // Camera move state
        Vector3 fromPos, toPos, fromLook, toLook;
        float fromFov = 50f, toFov = 50f, moveStart, moveSecs = 0.0001f;
        public Shot current = Shot.Wide;
        public float phoneFacesCamera = 1f;      // 1: screen toward the camera; 0: toward the rider's eyes
        public Color screenColor = new Color(0.35f, 0.42f, 0.5f);
        /// <summary>What the phone shows: a small canvas lying on the 3D screen (OpeningPhoneUI). The story sets
        /// its page; the screen under it goes dark while a page is up.</summary>
        public OpeningPhoneUI ui;
        /// <summary>The couch rider's face (moods, blinks, talking).</summary>
        public OpeningFace face;
        public float handheld = 1f;

        public static OpeningStage Create(Camera camera, Transform riderSource)
        {
            var prefab = Resources.Load<GameObject>(ApartmentSet.ResourcePath);
            if (prefab == null) { Debug.LogWarning("[Opening] apartment set not built; using the painted panels"); return null; }
            return new OpeningStage(prefab, camera, riderSource);
        }

        OpeningStage(GameObject prefab, Camera camera, Transform riderSource)
        {
            cam = camera;
            root = UnityEngine.Object.Instantiate(prefab, ApartmentSet.Place, Quaternion.identity);
            root.name = "Opening Apartment";
            set = root.GetComponent<ApartmentSet>();
            phone = set.phone;
            if (set.phoneScreen != null)
            {
                screenMat = new Material(set.phoneScreen.sharedMaterial);    // its own copy, so the glow can change
                set.phoneScreen.sharedMaterial = screenMat;
                screenMat.EnableKeyword("_EMISSION");
                screenMat.globalIlluminationFlags = MaterialGlobalIlluminationFlags.None;
            }

            var lampGo = new GameObject("Lamp light");
            lampGo.transform.SetParent(root.transform, false);
            lampGo.transform.position = set.W(set.lamp) + Vector3.down * 0.05f;
            lamp = lampGo.AddComponent<Light>();
            lamp.type = LightType.Point;
            lamp.color = new Color(1f, 0.74f, 0.5f);
            lamp.intensity = 1.0f;
            lamp.range = 6.5f;
            lamp.shadows = LightShadows.None;

            // The lamp's light thrown up through the shade's open top: a soft warm wash on the ceiling and upper
            // walls, so the room reads as lit by the lamp rather than as one pool in the dark (B1150).
            var upGo = new GameObject("Lamp uplight");
            upGo.transform.SetParent(root.transform, false);
            upGo.transform.position = set.W(set.lamp) + Vector3.up * 0.55f;
            var up = upGo.AddComponent<Light>();
            up.type = LightType.Point;
            up.color = new Color(1f, 0.78f, 0.56f);
            up.intensity = 0.45f;
            up.range = 4.2f;
            up.shadows = LightShadows.None;
            // Light bounced off the warm walls and floor into the rest of the room (a cheap stand-in for bounce).
            var bounceGo = new GameObject("Room bounce");
            bounceGo.transform.SetParent(root.transform, false);
            bounceGo.transform.position = Vector3.Lerp(set.W(set.lamp), set.W(set.window), 0.45f) + Vector3.up * 1.4f;
            var bounce = bounceGo.AddComponent<Light>();
            bounce.type = LightType.Point;
            bounce.color = new Color(0.95f, 0.82f, 0.68f);
            bounce.intensity = 0.22f;
            bounce.range = 7.5f;
            bounce.shadows = LightShadows.None;

            var glowGo = new GameObject("Phone glow");
            glowGo.transform.SetParent(root.transform, false);
            glow = glowGo.AddComponent<Light>();
            glow.type = LightType.Point;
            // A faint screen glow on her face and hands. A point light falls off with the square of distance, so
            // it sits on the glass and stays very weak (at 30 cm out it had made her face glow white).
            glow.intensity = 0.012f;
            glow.range = 0.9f;
            glow.shadows = LightShadows.None;

            if (phone != null)
            {
                try
                {
                    ui = new OpeningPhoneUI(phone, set.phoneScreen, set.phoneWidth, set.phoneHeight, set.phoneThickness,
                                            Resources.Load<Texture2D>("Opening/lesson"), Resources.Load<Texture2D>("Opening/then"),
                                            Resources.Load<Texture2D>("Opening/now"));
                }
                catch (Exception e) { Debug.LogWarning("[Opening] phone screen UI failed: " + e); ui = null; }
            }

            if (riderSource != null) rider = SeatRider(riderSource);
            if (rider != null) face = new OpeningFace(rider.gameObject);
            HoldDetail(rider != null ? rider.gameObject : null);
            SaveAndLight();
            if (cam != null)
            {
                camNear = cam.nearClipPlane; camFar = cam.farClipPlane; camFov = cam.fieldOfView; camMask = cam.cullingMask;
                // The phone's pages are filmed onto the glass; the room camera leaves their canvas out.
                if (ui != null && ui.Glass != null) cam.cullingMask &= ~(1 << OpeningPhoneUI.Layer);
                cam.nearClipPlane = 0.03f;
                cam.farClipPlane = 60f;      // the room and the city plate only; nothing of the world far below
            }
            Update(0f);
        }

        CouchRider SeatRider(Transform source)
        {
            bool was = source.gameObject.activeSelf;
            var copy = UnityEngine.Object.Instantiate(source.gameObject, root.transform);
            copy.name = "Couch Rider";
            // The game's rider script follows a horse; this copy only sits.
            foreach (var mb in copy.GetComponents<MonoBehaviour>())
                if (mb != null && mb.GetType().Name == "RanchRider") UnityEngine.Object.DestroyImmediate(mb);
            copy.SetActive(true);
            // Same clothes, hair and skin as the player's own rider (Awake does this too, but not in edit mode).
            var look = copy.GetComponent<People.RiderAppearance>();
            if (look != null) look.Apply();
            foreach (var r in copy.GetComponentsInChildren<Renderer>(true))
            {
                // Close up, the hair cards' cut-out shows the scalp through gaps: a lower cutoff fills them in.
                var mats = r.sharedMaterials;
                bool changed = false;
                for (int i = 0; i < mats.Length; i++)
                {
                    var m = mats[i];
                    if (m == null || !m.name.Contains("Hair") || !m.HasProperty("_Cutoff")) continue;
                    var c = new Material(m) { name = m.name + " (close)" };
                    c.SetFloat("_Cutoff", Mathf.Min(m.GetFloat("_Cutoff"), 0.18f));
                    ownMats.Add(c);
                    mats[i] = c; changed = true;
                }
                if (changed) r.sharedMaterials = mats;
                r.shadowCastingMode = ShadowCastingMode.On;
                if (r is SkinnedMeshRenderer smr) smr.updateWhenOffscreen = true;
            }
            var cr = copy.AddComponent<CouchRider>();
            cr.Setup(copy.transform.Find("SeatAnchor"));
            cr.phone = phone;
            cr.seat = set.W(set.seat);
            cr.forward = set.Dir(set.facing);
            cr.floorY = set.transform.position.y;
            cr.StepAnimator(0.6f);
            PlacePhone(0f);
            cr.Pose(0f);
            return cr;
        }

        void SaveAndLight()
        {
            ambMode = RenderSettings.ambientMode; ambSky = RenderSettings.ambientSkyColor;
            ambEq = RenderSettings.ambientEquatorColor; ambGround = RenderSettings.ambientGroundColor;
            reflInt = RenderSettings.reflectionIntensity; fog = RenderSettings.fog;
            // The world's sun becomes the cool dusk light through the window (it keeps its soft shadows).
            sun = RenderSettings.sun;
            if (sun == null) foreach (var l in UnityEngine.Object.FindObjectsByType<Light>(FindObjectsSortMode.None)) if (l.type == LightType.Directional) { sun = l; break; }
            if (sun != null)
            {
                sunOn = sun.enabled; sunRot = sun.transform.rotation; sunColor = sun.color; sunInt = sun.intensity;
                sunShadows = sun.shadows; sunStrength = sun.shadowStrength;
            }
            HoldLight();
            if (Application.isPlaying) root.AddComponent<OpeningLightHold>().hold = HoldLight;
        }

        /// <summary>The room's dusk light. The game's day clock sets the sun and the fill light every frame for the world
        /// outside, so in play this is put back each frame, after it (B1700: on phones the lamplit room had the open
        /// world's daylight and looked flat).</summary>
        void HoldLight()
        {
            RenderSettings.ambientMode = AmbientMode.Trilight;
            RenderSettings.ambientSkyColor = new Color(0.35f, 0.35f, 0.42f);   // a touch more room fill: the wide shot read too dark (Dec 23)
            RenderSettings.ambientEquatorColor = new Color(0.30f, 0.265f, 0.25f);
            RenderSettings.ambientGroundColor = new Color(0.155f, 0.13f, 0.105f);
            RenderSettings.reflectionIntensity = 0.18f;
            RenderSettings.fog = false;
            if (sun != null)
            {
                sun.enabled = true;
                sun.transform.rotation = Quaternion.LookRotation(set.Dir(set.windowLightDir));
                sun.color = new Color(0.62f, 0.68f, 0.95f);
                sun.intensity = 0.32f;   // dusk sky light, not sun: the face was blown out against a dark room at 0.55
                sun.shadows = LightShadows.Soft;
                sun.shadowStrength = 0.9f;
            }
        }

        // The skin, hair and clothes she wears, held at full detail while the story films them close up (B1694): texture
        // streaming may otherwise keep a smaller copy when its budget is short. Only what she has on, so a few MB.
        readonly System.Collections.Generic.List<Texture2D> held = new System.Collections.Generic.List<Texture2D>();

        void HoldDetail(GameObject figure)
        {
            if (figure == null || !Application.isPlaying) return;
            foreach (var r in figure.GetComponentsInChildren<Renderer>())
                foreach (var m in r.sharedMaterials)
                {
                    if (m == null) continue;
                    foreach (int id in m.GetTexturePropertyNameIDs())
                    {
                        var t = m.GetTexture(id) as Texture2D;
                        if (t == null || !t.streamingMipmaps || held.Contains(t)) continue;
                        t.requestedMipmapLevel = 0;
                        held.Add(t);
                    }
                }
        }

        void LetGoDetail()
        {
            foreach (var t in held) if (t != null) t.ClearRequestedMipmapLevel();
            held.Clear();
        }

        public void Dispose()
        {
            LetGoDetail();
            RenderSettings.ambientMode = ambMode; RenderSettings.ambientSkyColor = ambSky;
            RenderSettings.ambientEquatorColor = ambEq; RenderSettings.ambientGroundColor = ambGround;
            RenderSettings.reflectionIntensity = reflInt; RenderSettings.fog = fog;
            if (sun != null)
            {
                sun.enabled = sunOn; sun.transform.rotation = sunRot; sun.color = sunColor; sun.intensity = sunInt;
                sun.shadows = sunShadows; sun.shadowStrength = sunStrength;
            }
            if (cam != null) { cam.nearClipPlane = camNear; cam.farClipPlane = camFar; cam.fieldOfView = camFov; cam.cullingMask = camMask; }
            Kill(screenMat);
            if (ui != null) { ui.Dispose(); ui = null; }
            foreach (var m in ownMats) Kill(m);
            ownMats.Clear();
            Kill(root);
        }

        static void Kill(UnityEngine.Object o)
        {
            if (o == null) return;
            if (Application.isPlaying) UnityEngine.Object.Destroy(o); else UnityEngine.Object.DestroyImmediate(o);
        }

        // ------------------------------------------------------------------ shots

        Vector3 Seat => set.W(set.seat);
        Vector3 Fwd => set.Dir(set.facing);
        Vector3 Right => Vector3.Cross(Vector3.up, Fwd).normalized;
        public Vector3 HeadPos
        {
            get
            {
                var a = rider != null ? rider.GetComponent<Animator>() : null;
                var h = a != null && a.isHuman ? a.GetBoneTransform(HumanBodyBones.Head) : null;
                return h != null ? h.position + Vector3.up * 0.06f : Seat + Vector3.up * 0.72f - Fwd * 0.08f;
            }
        }
        public Vector3 PhoneHome => Seat + Vector3.up * 0.44f + Fwd * 0.22f + Right * 0.02f;

        void Frame(Shot s, out Vector3 pos, out Vector3 look, out float fov)
        {
            Vector3 f = Fwd, r = Right, up = Vector3.up, seat = Seat;
            switch (s)
            {
                case Shot.Window:
                    pos = set.W(set.camWindow); look = set.W(set.camWindowLook); fov = 52f; break;
                case Shot.Wide:
                    pos = set.W(set.camWide); look = set.W(set.camWideLook); fov = 50f; break;
                case Shot.OverShoulder:
                    // Behind the left shoulder, placed from where her head really is (she leans back into the
                    // cushions, so a spot fixed to the seat ended up inside her head).
                    pos = HeadPos - f * 0.55f - r * 0.38f + up * 0.12f;   // clear of her hair and ponytail too
                    look = PhoneHome + up * 0.12f + r * 0.08f; fov = 48f; break;
                case Shot.PhoneClose:
                    // Beside her left cheek, looking down at the phone in her hands.
                    pos = HeadPos - r * 0.36f - f * 0.16f + up * 0.06f;   // far enough that her cheek and hair stay out of the lens
                    look = PhoneHome + up * 0.01f; fov = 40f; break;
                default: // Face: in front and to the left, low, the face lit by the phone and lamp
                    pos = seat + f * 1.25f - r * 0.6f + up * 0.62f;
                    look = HeadPos - up * 0.04f; fov = 36f; break;
            }
        }

        /// <summary>Moves the camera to a shot over `secs` (0 cuts).</summary>
        public void Go(Shot s, float secs)
        {
            Frame(s, out Vector3 p, out Vector3 l, out float fov);
            if (cam != null && secs > 0f)
            {
                fromPos = cam.transform.position; fromLook = cam.transform.position + cam.transform.forward * Vector3.Distance(p, l); fromFov = cam.fieldOfView;
            }
            else { fromPos = p; fromLook = l; fromFov = fov; }
            toPos = p; toLook = l; toFov = fov;
            moveStart = Time.unscaledTime; moveSecs = Mathf.Max(0.0001f, secs);
            current = s;
            phoneFacesCamera = s == Shot.OverShoulder || s == Shot.PhoneClose ? 1f : 0f;
        }

        public bool Moving => Time.unscaledTime - moveStart < moveSecs;

        /// <summary>Per frame (before the rider's LateUpdate): camera, phone and its glow.</summary>
        public void Update(float t)
        {
            if (set == null) return;
            PlacePhone(t);
            if (ui != null) ui.Refresh();
            if (face != null) face.Update(Time.unscaledTime, Application.isPlaying ? Time.unscaledDeltaTime : 1f);
            if (cam != null)
            {
                // Shots framed on her head follow it as the pose settles.
                if (current == Shot.OverShoulder || current == Shot.PhoneClose) { Frame(current, out toPos, out toLook, out toFov); }
                float u = Mathf.Clamp01((Time.unscaledTime - moveStart) / moveSecs);
                float e = u * u * (3f - 2f * u);
                Vector3 p = Vector3.Lerp(fromPos, toPos, e), l = Vector3.Lerp(fromLook, toLook, e);
                // A move whose straight line would pass through her head (face shot to over the shoulder, say)
                // swings round it instead, keeping its distance.
                if (rider != null && u < 1f)
                {
                    Vector3 hc0 = HeadPos - Vector3.up * 0.06f;
                    Vector3 seg = toPos - fromPos;
                    float along = seg.sqrMagnitude > 1e-6f ? Mathf.Clamp01(Vector3.Dot(hc0 - fromPos, seg) / seg.sqrMagnitude) : 0f;
                    if ((fromPos + seg * along - hc0).magnitude < 0.5f)
                    {
                        Vector3 a = fromPos - hc0, b = toPos - hc0;
                        if (Vector3.Dot(a.normalized, b.normalized) < -0.95f) a += Vector3.up * 0.2f;
                        float ra = Mathf.Max(0.5f, a.magnitude), rb = Mathf.Max(0.5f, b.magnitude);
                        Vector3 dir = Vector3.Slerp(a.normalized, b.normalized, e);
                        float lift = Mathf.Sin(e * Mathf.PI) * 0.12f;      // a touch over the top of her head
                        p = hc0 + dir.normalized * Mathf.Lerp(ra, rb, e) + Vector3.up * lift;
                        if (e > 0.98f) p = Vector3.Lerp(p, toPos, (e - 0.98f) / 0.02f);
                    }
                }
                // A light handheld drift, so the frame breathes like a real camera.
                float k = handheld * (current == Shot.PhoneClose ? 0.4f : 1f);
                p += new Vector3(Mathf.Sin(t * 0.53f) * 0.008f, Mathf.Sin(t * 0.71f + 1f) * 0.006f, Mathf.Sin(t * 0.37f + 2f) * 0.006f) * k;
                l += new Vector3(Mathf.Sin(t * 0.41f + 3f) * 0.01f, Mathf.Sin(t * 0.63f) * 0.008f, 0f) * k;
                // Never inside her head, not even halfway through a move between shots.
                if (rider != null)
                {
                    Vector3 hc = HeadPos - Vector3.up * 0.06f;
                    Vector3 v = p - hc;
                    const float keep = 0.34f;
                    if (v.sqrMagnitude < keep * keep)
                    {
                        if (v.sqrMagnitude < 1e-6f) v = -Fwd;
                        p = hc + v.normalized * keep;
                    }
                }
                cam.transform.SetPositionAndRotation(p, Quaternion.LookRotation(l - p));
                cam.fieldOfView = Mathf.Lerp(fromFov, toFov, e);
            }
            if (screenMat != null)
            {
                bool show = ui != null && ui.page != OpeningPhoneUI.Page.Off;
                if (set.phoneScreen != null)
                {
                    var want = show && ui.Glass != null ? ui.Glass : screenMat;
                    if (set.phoneScreen.sharedMaterial != want) set.phoneScreen.sharedMaterial = want;
                }
                screenMat.SetColor(BaseColor, new Color(0.01f, 0.01f, 0.012f, 1f));
                screenMat.SetColor(EmissionColor, show ? Color.black : screenColor * 0.9f);
            }
            if (glow != null && phone != null)
            {
                glow.color = Color.Lerp(screenColor, Color.white, 0.3f);
                glow.transform.position = phone.position + phone.forward * 0.05f;
            }
        }

        void PlacePhone(float t)
        {
            if (phone == null) return;
            Vector3 p = PhoneHome + Vector3.up * (Mathf.Sin(t * 1.7f) * 0.002f) + Fwd * (Mathf.Sin(t * 0.9f) * 0.002f);
            Vector3 eye = HeadPos;
            Vector3 viewer = cam != null ? Vector3.Lerp(eye, cam.transform.position, phoneFacesCamera) : eye;
            Vector3 face = (viewer - p).normalized;
            // Long side up, tipped back a touch as phones are held.
            Vector3 up = Vector3.ProjectOnPlane(Vector3.up, face).normalized;
            phone.SetPositionAndRotation(p, Quaternion.LookRotation(face, up));
            if (rider != null) { rider.phone = phone; }
        }

        /// <summary>The phone screen's rectangle in GUI coordinates (top-left origin), or empty if it is not
        /// facing the camera closely enough to draw on.</summary>
        public Rect ScreenRect()
        {
            if (cam == null || phone == null) return Rect.zero;
            if (Vector3.Dot(phone.forward, (cam.transform.position - phone.position).normalized) < 0.93f) return Rect.zero;
            float w = set.phoneWidth - 0.008f, h = set.phoneHeight - 0.009f;
            Vector3 c = phone.position + phone.forward * (set.phoneThickness * 0.5f);
            Vector3 a = cam.WorldToScreenPoint(c - phone.right * w * 0.5f - phone.up * h * 0.5f);
            Vector3 b = cam.WorldToScreenPoint(c + phone.right * w * 0.5f + phone.up * h * 0.5f);
            if (a.z <= 0f || b.z <= 0f) return Rect.zero;
            float x0 = Mathf.Min(a.x, b.x), x1 = Mathf.Max(a.x, b.x), y0 = Mathf.Min(a.y, b.y), y1 = Mathf.Max(a.y, b.y);
            return new Rect(x0, GameScreen.height - y1, x1 - x0, y1 - y0);
        }
    }
}
