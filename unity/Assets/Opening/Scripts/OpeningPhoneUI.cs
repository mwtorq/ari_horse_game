using System.Collections.Generic;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;
using UnityEngine.UI;

namespace Opening
{
    /// <summary>
    /// What the pink phone shows, built as a small world-space canvas lying on the 3D phone's screen: the old
    /// lesson video, Mom calling, the call, and Mom's messages with the farm photos. Because it is real geometry
    /// on the phone, it stays on the screen through every camera move, the fingers hide it where they cover it,
    /// and taps are found by casting the touch onto the screen plane (Hit). Works in edit mode for CI shots.
    /// Layout units: a 400 x 864 portrait screen, origin top left.
    /// The canvas sits on its own layer and a small camera films it into a texture that the glass itself
    /// shows (unlit), so the picture is part of the screen surface and never fights the glass or the fingers
    /// for depth. The main camera leaves that layer out (OpeningStage).
    /// </summary>
    public class OpeningPhoneUI
    {
        public enum Page { Off, Video, Ringing, Call, Messages }

        public const float UW = 400f, UH = 864f;
        /// <summary>The layer the canvas lives on (Portraits uses 31).</summary>
        public const int Layer = 30;
        RenderTexture rt;
        Camera rtCam;
        Material glass;
        /// <summary>The glass material showing the filmed pages, or null if it could not be made (then the canvas
        /// itself is seen by the main camera, as before).</summary>
        public Material Glass => glass;
        /// <summary>The filmed pages (CI checks save it).</summary>
        public RenderTexture Texture => rt;
        readonly Transform screen;          // the screen quad's parent pivot (the phone); forward out of the screen
        readonly float width, height;       // metres of visible screen
        readonly float lift;                // metres in front of the screen's centre plane
        readonly GameObject root;
        readonly RectTransform canvasRt;
        readonly Font font;
        readonly Sprite disc, square;
        readonly List<Object> owned = new List<Object>();

        // Pages
        readonly GameObject video, call, messages;
        RawImage videoPic, wallpaper, thumbThen, thumbNow;
        Image barFill, accept, decline, hangUp, reply;
        Text videoTime, callStatus, replyText;
        GameObject ringButtons, replyGo;
        readonly Dictionary<string, RectTransform> hits = new Dictionary<string, RectTransform>();

        public Page page = Page.Off;
        public float since;                 // seconds since the page opened (the story sets it)
        public bool replyShown;
        public float alpha = 1f;
        readonly CanvasGroup group;

        public OpeningPhoneUI(Transform phone, Renderer screenRenderer, float phoneWidth, float phoneHeight, float thickness,
                              Texture lesson, Texture farmThen, Texture farmNow)
        {
            screen = phone;
            width = phoneWidth - 0.008f;
            height = phoneHeight - 0.009f;
            lift = thickness * 0.5f + 0.0012f;
            font = Resources.GetBuiltinResource<Font>("LegacyRuntime.ttf");
            disc = MakeSprite(MakeDiscTex(96));
            square = MakeSprite(Texture2D.whiteTexture);

            root = new GameObject("Phone screen UI", typeof(RectTransform));
            root.layer = Layer;
            root.transform.SetParent(phone, false);
            var canvas = root.AddComponent<Canvas>();
            canvas.renderMode = RenderMode.WorldSpace;
            canvas.sortingOrder = 5;
            group = root.AddComponent<CanvasGroup>();
            group.interactable = false; group.blocksRaycasts = false;
            canvasRt = (RectTransform)root.transform;
            canvasRt.sizeDelta = new Vector2(UW, UH);
            canvasRt.pivot = new Vector2(0.5f, 0.5f);
            float k = width / UW;
            canvasRt.localScale = new Vector3(k, height / UH, 1f);
            // A canvas is seen from its -Z side, so turn it to face out of the screen. Its +X is then the
            // phone's -X, which is the screen's right as the viewer sees it.
            canvasRt.localRotation = Quaternion.Euler(0f, 180f, 0f);
            canvasRt.localPosition = new Vector3(0f, 0f, lift);

            Box(root.transform, "Black", 0, 0, UW, UH, new Color(0.06f, 0.07f, 0.09f));

            // Video: the summer at Nina's, an old home video
            video = Page_("Video");
            videoPic = Pic(video.transform, "Picture", 0, 0, UW, UH, lesson);
            Box(video.transform, "Top shade", 0, 0, UW, 90, new Color(0, 0, 0, 0.35f));
            Label(video.transform, "Caption", 0, 26, UW, 44, "Nina's farm, summer", 26, TextAnchor.MiddleCenter, Color.white);
            Box(video.transform, "Bottom shade", 0, UH - 120, UW, 120, new Color(0, 0, 0, 0.4f));
            Box(video.transform, "Bar", 24, UH - 46, UW - 48, 5, new Color(1, 1, 1, 0.35f));
            barFill = Box(video.transform, "Played", 24, UH - 46, UW - 48, 5, new Color(0.95f, 0.45f, 0.6f, 0.95f));
            barFill.type = Image.Type.Filled; barFill.fillMethod = Image.FillMethod.Horizontal;
            videoTime = Label(video.transform, "Time", 24, UH - 92, 200, 40, "0:12 / 1:08", 24, TextAnchor.MiddleLeft, Color.white);

            // Ringing and the call: the farm photo as wallpaper, darkened
            call = Page_("Call");
            wallpaper = Pic(call.transform, "Wallpaper", 0, 0, UW, UH, farmThen);
            Box(call.transform, "Dim", 0, 0, UW, UH, new Color(0.04f, 0.05f, 0.07f, 0.7f));
            Label(call.transform, "Name", 0, 110, UW, 80, "Mom", 64, TextAnchor.MiddleCenter, Color.white, FontStyle.Bold);
            callStatus = Label(call.transform, "Status", 0, 188, UW, 40, "mobile", 26, TextAnchor.MiddleCenter, new Color(1, 1, 1, 0.8f));
            ringButtons = new GameObject("Ring buttons", typeof(RectTransform));
            ringButtons.transform.SetParent(call.transform, false); Fit(ringButtons.transform, 0, 0, UW, UH);
            decline = Disc(ringButtons.transform, "Decline", 80 - 52, 640, 104, new Color(0.9f, 0.25f, 0.22f));
            accept = Disc(ringButtons.transform, "Accept", 320 - 52, 640, 104, new Color(0.25f, 0.78f, 0.36f));
            Label(ringButtons.transform, "Decline label", 80 - 80, 750, 160, 36, "Decline", 24, TextAnchor.MiddleCenter, Color.white);
            Label(ringButtons.transform, "Accept label", 320 - 80, 750, 160, 36, "Accept", 24, TextAnchor.MiddleCenter, Color.white);
            hangUp = Disc(call.transform, "End", 200 - 44, 676, 88, new Color(0.9f, 0.25f, 0.22f, 0.6f));

            // Messages from Mom with the two farm photos
            messages = Page_("Messages");
            Box(messages.transform, "Header", 0, 0, UW, 92, new Color(0.1f, 0.11f, 0.13f));
            Label(messages.transform, "Name", 0, 22, UW, 56, "Mom", 40, TextAnchor.MiddleCenter, Color.white, FontStyle.Bold);
            var bubble = Box(messages.transform, "Bubble", 24, 108, 300, 92, new Color(0.22f, 0.23f, 0.26f));
            Label(bubble.transform, "Text", 14, 8, 272, 76, "Here's the farm. Then, and now.", 26, TextAnchor.MiddleLeft, Color.white, FontStyle.Normal, true);
            thumbThen = Pic(messages.transform, "Then", 24, 216, 336, 208, farmThen);
            Box(thumbThen.transform, "Shade", 0, 170, 336, 38, new Color(0, 0, 0, 0.5f));
            Label(thumbThen.transform, "Caption", 10, 170, 326, 38, "Then · the summer you were five", 21, TextAnchor.MiddleLeft, Color.white);
            thumbNow = Pic(messages.transform, "Now", 24, 440, 336, 208, farmNow);
            Box(thumbNow.transform, "Shade", 0, 170, 336, 38, new Color(0, 0, 0, 0.5f));
            Label(thumbNow.transform, "Caption", 10, 170, 326, 38, "Now", 21, TextAnchor.MiddleLeft, Color.white);
            reply = Box(messages.transform, "Reply", 24, UH - 128, UW - 48, 84, new Color(0.25f, 0.55f, 0.95f));
            replyGo = reply.gameObject;
            replyText = Label(reply.transform, "Text", 0, 0, UW - 48, 84, "I'm coming home, Mom.", 28, TextAnchor.MiddleCenter, Color.white, FontStyle.Bold);

            foreach (var t in root.GetComponentsInChildren<Transform>(true)) t.gameObject.layer = Layer;
            MakeScreenCamera();

            hits["accept"] = (RectTransform)accept.transform;
            hits["decline"] = (RectTransform)decline.transform;
            hits["then"] = (RectTransform)thumbThen.transform;
            hits["now"] = (RectTransform)thumbNow.transform;
            hits["reply"] = (RectTransform)reply.transform;
            Refresh();
        }

        /// <summary>The texture the pages are filmed into, the camera that films them and the glass that shows them.</summary>
        void MakeScreenCamera()
        {
            var unlit = Shader.Find("Universal Render Pipeline/Unlit");
            if (unlit == null) { Debug.LogWarning("[Opening] no URP Unlit shader; the phone canvas is drawn in the room"); root.layer = 0; return; }
            int rw = 540, rh = Mathf.RoundToInt(rw * UH / UW);
            rt = new RenderTexture(rw, rh, 16, RenderTextureFormat.ARGB32) { name = "Phone screen", useMipMap = false, antiAliasing = 1 };
            rt.Create();
            owned.Add(rt);

            var go = new GameObject("Phone screen camera");
            go.transform.SetParent(screen, false);
            // In front of the glass, looking back at it (along the phone's -Z), the phone's up as up: what a
            // viewer facing the screen sees.
            go.transform.localPosition = new Vector3(0f, 0f, lift + 0.02f);
            go.transform.localRotation = Quaternion.Euler(0f, 180f, 0f);
            rtCam = go.AddComponent<Camera>();
            rtCam.orthographic = true;
            rtCam.orthographicSize = height * 0.5f;
            rtCam.aspect = width / height;
            rtCam.nearClipPlane = 0.005f;
            rtCam.farClipPlane = 0.04f;
            rtCam.cullingMask = 1 << Layer;
            rtCam.clearFlags = CameraClearFlags.SolidColor;
            rtCam.backgroundColor = Color.black;
            rtCam.targetTexture = rt;
            rtCam.depth = -50f;
            rtCam.allowHDR = false; rtCam.allowMSAA = false; rtCam.useOcclusionCulling = false;
            rtCam.enabled = false;
            var data = rtCam.GetUniversalAdditionalCameraData();
            data.renderPostProcessing = false;
            data.antialiasing = AntialiasingMode.None;
            data.renderShadows = false;
            data.requiresColorTexture = false;
            data.requiresDepthTexture = false;
            owned.Add(go);

            glass = new Material(unlit) { name = "Phone glass (pages)" };
            glass.SetTexture("_BaseMap", rt);
            glass.mainTexture = rt;
            glass.SetColor("_BaseColor", Color.white);
            if (glass.HasProperty("_Cull")) glass.SetFloat("_Cull", 0f);     // the glass quad faces into the case
            owned.Add(glass);
        }

        /// <summary>Films the open page now (edit mode, where cameras don't run on their own).</summary>
        void FilmNow()
        {
            if (rtCam == null) return;
            Canvas.ForceUpdateCanvases();
            var request = new RenderPipeline.StandardRequest { destination = rt };
            if (RenderPipeline.SupportsRenderRequest(rtCam, request)) RenderPipeline.SubmitRenderRequest(rtCam, request);
            else rtCam.Render();
        }

        public void SetPhotos(Texture then, Texture now)
        {
            if (wallpaper != null) wallpaper.texture = then;
            if (thumbThen != null) thumbThen.texture = then;
            if (thumbNow != null) thumbNow.texture = now;
        }

        /// <summary>Per frame: shows the open page and animates it.</summary>
        public void Refresh()
        {
            root.SetActive(page != Page.Off);
            if (rtCam != null) rtCam.enabled = Application.isPlaying && page != Page.Off;
            if (page == Page.Off) return;
            group.alpha = alpha;
            video.SetActive(page == Page.Video);
            call.SetActive(page == Page.Ringing || page == Page.Call);
            messages.SetActive(page == Page.Messages);
            float t = since;
            if (page == Page.Video)
            {
                // A slow handheld drift over the frame of an old home video.
                Cover(videoPic, 1.08f + t * 0.004f, new Vector2(0.55f + Mathf.Sin(t * 0.15f) * 0.05f, 0.45f + Mathf.Sin(t * 0.21f) * 0.02f));
                barFill.fillAmount = Mathf.Repeat((12f + t) / 68f, 1f);
                int sec = 12 + (int)t;
                videoTime.text = string.Format("{0}:{1:00} / 1:08", sec / 60 % 2, sec % 60);
            }
            else if (page == Page.Ringing || page == Page.Call)
            {
                Cover(wallpaper, 1.4f, new Vector2(0.6f, 0.5f));
                bool ring = page == Page.Ringing;
                ringButtons.SetActive(ring);
                hangUp.gameObject.SetActive(!ring);
                int s = (int)t;
                callStatus.text = ring ? "mobile · calling…" : string.Format("{0}:{1:00}", s / 60, s % 60);
                float pulse = ring ? 1f + 0.06f * Mathf.Sin(Time.realtimeSinceStartup * 7f) : 1f;
                accept.rectTransform.localScale = new Vector3(pulse, pulse, 1f);
            }
            else
            {
                Cover(thumbThen, 1f, new Vector2(0.5f, 0.5f));
                Cover(thumbNow, 1f, new Vector2(0.5f, 0.5f));
                replyGo.SetActive(replyShown);
            }
            if (!Application.isPlaying) FilmNow();
        }

        /// <summary>Which control a touch at screenPos (pixels, bottom-left origin) lands on: "accept", "decline",
        /// "then", "now", "reply", "screen" (elsewhere on the screen) or null (off the phone). Targets are a
        /// little larger than drawn, since the phone can be small on a phone's display.</summary>
        public string Hit(Camera cam, Vector2 screenPos)
        {
            if (cam == null || page == Page.Off) return null;
            var ray = cam.ScreenPointToRay(screenPos);
            var plane = new Plane(screen.forward, screen.position + screen.forward * lift);
            if (!plane.Raycast(ray, out float d)) return null;
            Vector3 w = ray.GetPoint(d);
            Vector3 local = screen.InverseTransformPoint(w);
            // Phone-local metres to layout units (origin top left). Seen from the front, the screen's right is the
            // phone's -X (the phone's forward points out of the screen at the viewer).
            float ux = (0.5f - local.x / width) * UW, uy = (0.5f - local.y / height) * UH;
            if (ux < -20f || ux > UW + 20f || uy < -20f || uy > UH + 20f) return null;
            foreach (var kv in hits)
            {
                if (!kv.Value.gameObject.activeInHierarchy) continue;
                var r = LayoutRect(kv.Value);
                float grow = kv.Key == "then" || kv.Key == "now" ? 6f : 36f;
                if (ux >= r.xMin - grow && ux <= r.xMax + grow && uy >= r.yMin - grow && uy <= r.yMax + grow) return kv.Key;
            }
            return "screen";
        }

        /// <summary>A control's rectangle in layout units (top-left origin), from its corners.</summary>
        Rect LayoutRect(RectTransform rt)
        {
            var c = new Vector3[4];
            rt.GetWorldCorners(c);
            float x0 = 1e9f, x1 = -1e9f, y0 = 1e9f, y1 = -1e9f;
            foreach (var p in c)
            {
                var l = canvasRt.InverseTransformPoint(p);     // canvas units, centre origin, +y up
                float ux = l.x + UW * 0.5f, uy = UH * 0.5f - l.y;
                x0 = Mathf.Min(x0, ux); x1 = Mathf.Max(x1, ux); y0 = Mathf.Min(y0, uy); y1 = Mathf.Max(y1, uy);
            }
            return new Rect(x0, y0, x1 - x0, y1 - y0);
        }

        public void Dispose()
        {
            if (rtCam != null) rtCam.targetTexture = null;
            if (root != null) Kill(root);
            foreach (var o in owned) Kill(o);
            owned.Clear();
        }

        static void Kill(Object o)
        {
            if (o == null) return;
            if (Application.isPlaying) Object.Destroy(o); else Object.DestroyImmediate(o);
        }

        // ------------------------------------------------------------------ building blocks

        GameObject Page_(string name)
        {
            var go = new GameObject(name, typeof(RectTransform));
            go.transform.SetParent(root.transform, false);
            Fit(go.transform, 0, 0, UW, UH);
            return go;
        }

        /// <summary>Places a child at x, y (top-left, layout units) with size w x h inside its parent.</summary>
        static void Fit(Transform t, float x, float y, float w, float h)
        {
            var rt = (RectTransform)t;
            rt.anchorMin = rt.anchorMax = new Vector2(0f, 1f);
            rt.pivot = new Vector2(0f, 1f);
            rt.anchoredPosition = new Vector2(x, -y);
            rt.sizeDelta = new Vector2(w, h);
        }

        Image Box(Transform parent, string name, float x, float y, float w, float h, Color c)
        {
            var go = new GameObject(name, typeof(RectTransform));
            go.transform.SetParent(parent, false);
            Fit(go.transform, x, y, w, h);
            var img = go.AddComponent<Image>();
            img.sprite = square; img.color = c; img.raycastTarget = false;
            return img;
        }

        Image Disc(Transform parent, string name, float x, float y, float d, Color c)
        {
            var img = Box(parent, name, x, y, d, d, c);
            img.sprite = disc;
            ((RectTransform)img.transform).pivot = new Vector2(0.5f, 0.5f);
            ((RectTransform)img.transform).anchoredPosition = new Vector2(x + d * 0.5f, -(y + d * 0.5f));
            return img;
        }

        RawImage Pic(Transform parent, string name, float x, float y, float w, float h, Texture tex)
        {
            var go = new GameObject(name, typeof(RectTransform));
            go.transform.SetParent(parent, false);
            Fit(go.transform, x, y, w, h);
            var img = go.AddComponent<RawImage>();
            img.texture = tex; img.raycastTarget = false;
            return img;
        }

        Text Label(Transform parent, string name, float x, float y, float w, float h, string text, int size, TextAnchor anchor,
                   Color c, FontStyle style = FontStyle.Normal, bool wrap = false)
        {
            var go = new GameObject(name, typeof(RectTransform));
            go.transform.SetParent(parent, false);
            Fit(go.transform, x, y, w, h);
            var t = go.AddComponent<Text>();
            t.font = font; t.text = text; t.fontSize = size; t.alignment = anchor; t.color = c; t.fontStyle = style;
            t.horizontalOverflow = wrap ? HorizontalWrapMode.Wrap : HorizontalWrapMode.Overflow;
            t.verticalOverflow = VerticalWrapMode.Overflow;
            t.raycastTarget = false;
            return t;
        }

        /// <summary>Crops the picture to fill its box, zoomed by z around focus (0..1 from the top left).</summary>
        static void Cover(RawImage img, float z, Vector2 focus)
        {
            if (img == null || img.texture == null) return;
            var r = img.rectTransform.rect;
            float a = r.width / Mathf.Max(1f, r.height), ta = (float)img.texture.width / Mathf.Max(1, img.texture.height);
            float uw = a > ta ? 1f : a / ta, vh = a > ta ? ta / a : 1f;
            uw /= Mathf.Max(1f, z); vh /= Mathf.Max(1f, z);
            float cx = Mathf.Clamp(focus.x, uw * 0.5f, 1f - uw * 0.5f);
            float cy = Mathf.Clamp(1f - focus.y, vh * 0.5f, 1f - vh * 0.5f);
            img.uvRect = new Rect(cx - uw * 0.5f, cy - vh * 0.5f, uw, vh);
        }

        Sprite MakeSprite(Texture2D tex)
        {
            var s = Sprite.Create(tex, new Rect(0, 0, tex.width, tex.height), new Vector2(0.5f, 0.5f), 100f);
            owned.Add(s);
            return s;
        }

        Texture2D MakeDiscTex(int size)
        {
            var tex = new Texture2D(size, size, TextureFormat.RGBA32, false) { wrapMode = TextureWrapMode.Clamp };
            var px = new Color32[size * size];
            float c = size * 0.5f;
            for (int y = 0; y < size; y++)
                for (int x = 0; x < size; x++)
                {
                    float d = Mathf.Sqrt((x + 0.5f - c) * (x + 0.5f - c) + (y + 0.5f - c) * (y + 0.5f - c));
                    px[y * size + x] = new Color32(255, 255, 255, (byte)(255f * Mathf.Clamp01(c - 1f - d)));
                }
            tex.SetPixels32(px);
            tex.Apply(false, true);
            owned.Add(tex);
            return tex;
        }
    }
}
