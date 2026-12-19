using System;
using UnityEngine;
using UnityEngine.Rendering;

namespace Opening
{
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

        // Camera move state
        Vector3 fromPos, toPos, fromLook, toLook;
        float fromFov = 50f, toFov = 50f, moveStart, moveSecs = 0.0001f;
        public Shot current = Shot.Wide;
        public float phoneFacesCamera = 1f;      // 1: screen toward the camera; 0: toward the rider's eyes
        public Color screenColor = new Color(0.35f, 0.42f, 0.5f);
        /// <summary>What the phone shows: the story draws its phone UI into this each frame (uiOn), and the 3D
        /// screen glows with it, so the picture sits on the phone itself instead of floating over it.</summary>
        public RenderTexture screenRT;
        public bool uiOn;
        static readonly int BaseMap = Shader.PropertyToID("_BaseMap"), EmissionMap = Shader.PropertyToID("_EmissionMap");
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
                screenRT = new RenderTexture(400, 864, 0, RenderTextureFormat.ARGB32, RenderTextureReadWrite.sRGB) { name = "Phone screen", useMipMap = false, antiAliasing = 1 };
                screenRT.Create();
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

            var glowGo = new GameObject("Phone glow");
            glowGo.transform.SetParent(root.transform, false);
            glow = glowGo.AddComponent<Light>();
            glow.type = LightType.Point;
            glow.intensity = 0.05f;
            glow.range = 0.7f;
            glow.shadows = LightShadows.None;

            if (riderSource != null) rider = SeatRider(riderSource);
            SaveAndLight();
            if (cam != null)
            {
                camNear = cam.nearClipPlane; camFar = cam.farClipPlane; camFov = cam.fieldOfView;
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
                // And under the hair cards, a solid copy of them, so no scalp shows through the gaps.
                if (changed && r is SkinnedMeshRenderer hairR && hairR.sharedMesh != null)
                {
                    var under = new GameObject(r.name + " (under)");
                    under.transform.SetParent(r.transform.parent, false);
                    under.transform.localPosition = r.transform.localPosition;
                    under.transform.localRotation = r.transform.localRotation;
                    under.transform.localScale = r.transform.localScale;
                    var u = under.AddComponent<SkinnedMeshRenderer>();
                    u.sharedMesh = hairR.sharedMesh;
                    u.bones = hairR.bones;
                    u.rootBone = hairR.rootBone;
                    u.updateWhenOffscreen = true;
                    var um = new Material[mats.Length];
                    for (int i = 0; i < mats.Length; i++)
                    {
                        if (mats[i] == null) continue;
                        var c = new Material(mats[i]) { name = mats[i].name + " (under)" };
                        if (c.HasProperty("_Cutoff")) c.SetFloat("_Cutoff", 0.02f);
                        if (c.HasProperty("_BaseColor")) c.SetColor("_BaseColor", c.GetColor("_BaseColor") * 0.85f);
                        if (c.HasProperty("_Smoothness")) c.SetFloat("_Smoothness", 0.15f);
                        c.renderQueue = Mathf.Max(0, c.renderQueue - 1);   // drawn first, so the cards win the depth ties
                        ownMats.Add(c);
                        um[i] = c;
                    }
                    u.sharedMaterials = um;
                    u.shadowCastingMode = ShadowCastingMode.Off;
                }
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
            RenderSettings.ambientMode = AmbientMode.Trilight;
            RenderSettings.ambientSkyColor = new Color(0.30f, 0.30f, 0.36f);
            RenderSettings.ambientEquatorColor = new Color(0.25f, 0.22f, 0.21f);
            RenderSettings.ambientGroundColor = new Color(0.13f, 0.11f, 0.09f);
            RenderSettings.reflectionIntensity = 0.18f;
            RenderSettings.fog = false;

            // The world's sun becomes the cool dusk light through the window (it keeps its soft shadows).
            sun = RenderSettings.sun;
            if (sun == null) foreach (var l in UnityEngine.Object.FindObjectsByType<Light>(FindObjectsSortMode.None)) if (l.type == LightType.Directional) { sun = l; break; }
            if (sun != null)
            {
                sunOn = sun.enabled; sunRot = sun.transform.rotation; sunColor = sun.color; sunInt = sun.intensity;
                sunShadows = sun.shadows; sunStrength = sun.shadowStrength;
                sun.enabled = true;
                sun.transform.rotation = Quaternion.LookRotation(set.Dir(set.windowLightDir));
                sun.color = new Color(0.62f, 0.68f, 0.95f);
                sun.intensity = 0.32f;   // dusk sky light, not sun: the face was blown out against a dark room at 0.55
                sun.shadows = LightShadows.Soft;
                sun.shadowStrength = 0.9f;
            }
        }

        public void Dispose()
        {
            RenderSettings.ambientMode = ambMode; RenderSettings.ambientSkyColor = ambSky;
            RenderSettings.ambientEquatorColor = ambEq; RenderSettings.ambientGroundColor = ambGround;
            RenderSettings.reflectionIntensity = reflInt; RenderSettings.fog = fog;
            if (sun != null)
            {
                sun.enabled = sunOn; sun.transform.rotation = sunRot; sun.color = sunColor; sun.intensity = sunInt;
                sun.shadows = sunShadows; sun.shadowStrength = sunStrength;
            }
            if (cam != null) { cam.nearClipPlane = camNear; cam.farClipPlane = camFar; cam.fieldOfView = camFov; }
            Kill(screenMat);
            if (screenRT != null) { screenRT.Release(); Kill(screenRT); screenRT = null; }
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
                    // Behind the left shoulder: head on the left of the frame, phone and window beyond.
                    pos = seat + up * 0.86f - f * 0.62f - r * 0.32f;
                    look = PhoneHome + up * 0.16f + r * 0.10f; fov = 48f; break;
                case Shot.PhoneClose:
                    pos = seat + up * 0.80f - f * 0.22f - r * 0.20f;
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
            if (cam != null)
            {
                float u = Mathf.Clamp01((Time.unscaledTime - moveStart) / moveSecs);
                float e = u * u * (3f - 2f * u);
                Vector3 p = Vector3.Lerp(fromPos, toPos, e), l = Vector3.Lerp(fromLook, toLook, e);
                // A light handheld drift, so the frame breathes like a real camera.
                float k = handheld * (current == Shot.PhoneClose ? 0.4f : 1f);
                p += new Vector3(Mathf.Sin(t * 0.53f) * 0.008f, Mathf.Sin(t * 0.71f + 1f) * 0.006f, Mathf.Sin(t * 0.37f + 2f) * 0.006f) * k;
                l += new Vector3(Mathf.Sin(t * 0.41f + 3f) * 0.01f, Mathf.Sin(t * 0.63f) * 0.008f, 0f) * k;
                cam.transform.SetPositionAndRotation(p, Quaternion.LookRotation(l - p));
                cam.fieldOfView = Mathf.Lerp(fromFov, toFov, e);
            }
            if (screenMat != null)
            {
                bool show = uiOn && screenRT != null;
                screenMat.SetTexture(BaseMap, show ? screenRT : null);
                screenMat.SetTexture(EmissionMap, show ? screenRT : null);
                screenMat.SetColor(BaseColor, show ? new Color(0.03f, 0.03f, 0.03f, 1f) : new Color(0.01f, 0.01f, 0.012f, 1f));
                screenMat.SetColor(EmissionColor, show ? Color.white * 0.95f : screenColor * 0.9f);
            }
            if (glow != null && phone != null)
            {
                glow.color = Color.Lerp(screenColor, Color.white, 0.3f);
                glow.transform.position = phone.position + phone.forward * 0.3f;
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
            return new Rect(x0, Screen.height - y1, x1 - x0, y1 - y0);
        }
    }
}
