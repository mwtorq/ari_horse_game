using System;
using System.Collections;
using Ranch;
using Saves;
using UnityEngine;

namespace Opening
{
    /// <summary>
    /// The story that starts a new game (B10). New York City: you're on the couch watching an old video of
    /// yourself at five on Great-Grandma Nina's lesson horse. Mom calls with the news that Nina has died and
    /// left you the farm, then sends photos of it then and now. You tell her you're coming home. Two weeks
    /// later the camera flies in over the real world to the ranch and hands over to play. Each step waits for
    /// a tap (or moves on by itself after a while), the call has to be answered, the photos open full screen,
    /// and Skip is always there.
    /// The New York scenes are painted storyboard panels with slow camera moves and a phone drawn over them;
    /// the arrival is the game world itself.
    /// </summary>
    public class OpeningStory : MonoBehaviour
    {
        enum Phone { None, Video, Ringing, Call, Messages }

        Action done;
        Texture2D couch, lesson, then, now;
        Texture2D phonePortrait, phoneLandscape, dot, white;

        // What is on screen
        Texture2D panel;
        float panelFrom = 1f, panelTo = 1.08f, panelStart, panelSecs = 20f;
        Vector2 panelFocus = new Vector2(0.5f, 0.5f);
        float panelDim;
        float black = 1f;
        Phone phone;
        float phoneSince;
        string speaker = "", line = "";
        string card = "";            // big centered text on black (time jumps, the farm's name)
        float cardAlpha;
        Texture2D fullPhoto;
        string fullCaption = "";
        bool sawThen, sawNow, replyShown, replied, answered;
        int declines;

        // Input
        bool tapped, skip;
        float lineSince;

        GUIStyle sub, who, big, small, btn, phoneText, phoneTitle;
        bool flying;
        Transform cam, camParent;
        Vector3 camLocalPos;
        Quaternion camLocalRot;

        /// <summary>Plays the opening, then calls onDone. The caller keeps the player's controls off meanwhile.</summary>
        public static OpeningStory Play(Action onDone)
        {
            var go = new GameObject("Opening Story");
            var s = go.AddComponent<OpeningStory>();
            s.done = onDone;
            return s;
        }

        void Awake()
        {
            couch = Resources.Load<Texture2D>("Opening/couch");
            lesson = Resources.Load<Texture2D>("Opening/lesson");
            then = Resources.Load<Texture2D>("Opening/then");
            now = Resources.Load<Texture2D>("Opening/now");
            white = Texture2D.whiteTexture;
            phonePortrait = MakePhone(360, 740, 58f, 16f);
            phoneLandscape = MakePhone(740, 360, 58f, 16f);
            dot = MakeDisc(128);
        }

        void Start() { StartCoroutine(Run()); }

        void OnDestroy()
        {
            foreach (var t in new[] { phonePortrait, phoneLandscape, dot }) if (t != null) Destroy(t);
        }

        // ------------------------------------------------------------------ the story

        IEnumerator Run()
        {
            var p = Profiles.Active;
            string me = p != null ? p.playerName : "Me";
            string farm = p != null ? p.farmName : Profiles.DefaultFarm;
            string horse = StarterHorseName();

            // 1. New York, on the couch.
            ShowPanel(couch, 1.0f, 1.12f, new Vector2(0.6f, 0.45f), 26f);
            yield return Fade(0f, 1.6f);
            yield return Say("", "New York City.", 3f);
            yield return Say("", "An old video on my phone: me at five, on the lesson horse at Great-Grandma Nina's farm.", 5f);
            if (skip) { yield return Finish(farm); yield break; }

            // 2. The video, full on the phone.
            panelDim = 0.55f;
            SetPhone(Phone.Video);
            yield return Say("Great-Grandma Nina (video)", "Heels down, sweetheart! Look at you go!", 4f);
            yield return Say("", "I watch it whenever I miss the smell of hay.", 4f);
            if (skip) { yield return Finish(farm); yield break; }

            // 3. Mom calls. It has to be answered.
            SetPhone(Phone.Ringing);
            Say(null, null);
            Buzz();
            float buzzAt = Time.unscaledTime + 2.5f;
            while (!answered && !skip)
            {
                if (Time.unscaledTime > buzzAt) { Buzz(); buzzAt = Time.unscaledTime + 2.5f; }
                yield return null;
            }
            if (skip) { yield return Finish(farm); yield break; }
            SetPhone(Phone.Call);
            yield return Say("Mom", "Hi sweetheart. Are you sitting down?", 3.5f);
            yield return Say(me, "I'm on the couch. Mom, what's wrong?", 3.5f);
            yield return Say("Mom", "Great-Grandma Nina passed away early this morning. Peacefully, in her sleep.", 5f);
            yield return Say(me, "Oh, Mom…", 2.6f);
            yield return Say("Mom", "She was ninety-eight, and she talked about you right up to the end. Her little rider.", 5f);
            yield return Say("Mom", "Honey… she left you the farm. " + farm + ". All of it.", 4.6f);
            if (!string.IsNullOrEmpty(horse)) yield return Say("Mom", "And " + horse + " is still in the barn. Waiting for you.", 4.4f);
            yield return Say(me, "Me? The whole farm?", 3f);
            yield return Say("Mom", "I'm sending you some pictures. It isn't quite how you remember it.", 4.4f);
            if (skip) { yield return Finish(farm); yield break; }

            // 4. The photos. Open them; then answer her.
            SetPhone(Phone.Messages);
            Say("", "Tap a photo to look closer.");
            float shownAt = Time.unscaledTime;
            while (!skip && !(sawThen && sawNow) && Time.unscaledTime - shownAt < 40f) yield return null;
            while (fullPhoto != null && !skip) yield return null;
            if (skip) { yield return Finish(farm); yield break; }
            yield return Say("Mom", "The barn lost its paint, and the yard's a mess since her knees gave out.", 4.6f);
            yield return Say("Mom", "But Nina always said you'd be the one to bring it back.", 4.2f);
            replyShown = true;
            Say("", "Answer Mom.");
            while (!replied && !skip) yield return null;
            replyShown = false;
            if (skip) { yield return Finish(farm); yield break; }
            yield return Say(me, "Then I'm coming home, Mom. I'm moving to the farm.", 4.4f);

            // 5. Two weeks later.
            yield return Fade(1f, 1.4f);
            SetPhone(Phone.None);
            panel = null;
            Say(null, null);
            yield return Card("Two weeks later.\nOne car, three boxes, and a whole new life.", 4.4f);
            yield return Card("Goodbye, city. Hello, " + farm + ".", 3.6f);
            yield return Finish(farm);
        }

        /// <summary>The flight in over the land to where the player stands, then the farm's name, then play.</summary>
        IEnumerator Finish(string farm)
        {
            skip = false;
            SetPhone(Phone.None);
            fullPhoto = null;
            replyShown = false;
            Say(null, null);
            if (black < 0.99f) yield return Fade(1f, 0.6f);
            panel = null;
            card = "";
            BeginFlight(out Vector3[] path, out Quaternion endRot, out Vector3 lookAt);
            if (cam == null)
            {
                yield return Fade(0f, 0.8f);
                End();
                yield break;
            }
            float secs = 11f, t0 = Time.unscaledTime;
            bool faded = false;
            while (true)
            {
                float u = Mathf.Clamp01((Time.unscaledTime - t0) / secs);
                if (!faded) { StartCoroutine(Fade(0f, 1.8f)); faded = true; }
                float e = u * u * (3f - 2f * u);
                Vector3 pos = Bezier(path, e);
                if (u < 0.88f) pos.y = Mathf.Max(pos.y, GroundAt(pos) + 4f);
                Quaternion look = Quaternion.LookRotation((Vector3.Lerp(lookAt, path[3] + endRot * Vector3.forward * 30f, e) - pos).normalized + Vector3.down * 0.001f);
                cam.SetPositionAndRotation(pos, Quaternion.Slerp(look, endRot, Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(0.72f, 1f, u))));
                card = u > 0.55f ? farm : "";
                cardAlpha = Mathf.Clamp01(Mathf.Min((u - 0.55f) * 5f, (1f - u) * 6f + 0.4f));
                if (u >= 1f || skip) break;
                yield return null;
            }
            card = "";
            End();
        }

        void End()
        {
            if (cam != null)
            {
                cam.SetParent(camParent, false);
                cam.localPosition = camLocalPos;
                cam.localRotation = camLocalRot;
            }
            var cb = done;
            done = null;
            Destroy(gameObject);
            cb?.Invoke();
        }

        // ------------------------------------------------------------------ steps

        void ShowPanel(Texture2D tex, float from, float to, Vector2 focus, float secs)
        {
            panel = tex;
            panelFrom = from;
            panelTo = to;
            panelFocus = focus;
            panelSecs = secs;
            panelStart = Time.unscaledTime;
        }

        void SetPhone(Phone p)
        {
            phone = p;
            phoneSince = Time.unscaledTime;
        }

        void Say(string speakerName, string text)
        {
            speaker = speakerName ?? "";
            line = text ?? "";
            lineSince = Time.unscaledTime;
            tapped = false;
        }

        IEnumerator Say(string speakerName, string text, float secs)
        {
            if (skip) yield break;
            Say(speakerName, text);
            float until = Time.unscaledTime + secs + text.Length * 0.02f;
            while (!skip && Time.unscaledTime < until)
            {
                if (tapped && Time.unscaledTime - lineSince > 0.5f) break;
                tapped = false;
                yield return null;
            }
            tapped = false;
        }

        IEnumerator Fade(float to, float secs)
        {
            float from = black, t0 = Time.unscaledTime;
            while (true)
            {
                float u = secs > 0f ? Mathf.Clamp01((Time.unscaledTime - t0) / secs) : 1f;
                black = Mathf.Lerp(from, to, u);
                if (u >= 1f) break;
                yield return null;
            }
        }

        IEnumerator Card(string text, float secs)
        {
            card = text;
            float t0 = Time.unscaledTime;
            tapped = false;
            while (!skip)
            {
                float u = Time.unscaledTime - t0;
                cardAlpha = Mathf.Clamp01(Mathf.Min(u / 0.8f, (secs - u) / 0.8f));
                if (u >= secs || (tapped && u > 0.8f)) break;
                tapped = false;
                yield return null;
            }
            card = "";
            tapped = false;
        }

        static void Buzz()
        {
#if UNITY_IOS || UNITY_ANDROID
            Handheld.Vibrate();
#endif
        }

        static string StarterHorseName()
        {
            foreach (var h in FindObjectsByType<RanchHorse>(FindObjectsSortMode.InstanceID))
                if (h != null && !h.wild && h.Needs != null && !string.IsNullOrEmpty(h.Needs.displayName)) return h.Needs.displayName;
            return null;
        }

        // ------------------------------------------------------------------ flight

        void BeginFlight(out Vector3[] path, out Quaternion endRot, out Vector3 lookAt)
        {
            path = null;
            endRot = Quaternion.identity;
            lookAt = Vector3.zero;
            var player = FindFirstObjectByType<RanchPlayer>();
            cam = player != null && player.view != null ? player.view : (Camera.main != null ? Camera.main.transform : null);
            if (cam == null) return;
            camParent = cam.parent;
            camLocalPos = cam.localPosition;
            camLocalRot = cam.localRotation;

            // End where the player's eyes will be once play starts.
            Vector3 end = player != null ? player.transform.position + Vector3.up * player.eyeHeight : cam.position;
            endRot = cam.rotation;
            Vector3 fwd = endRot * Vector3.forward;
            fwd.y = 0f;
            fwd = fwd.sqrMagnitude > 0.01f ? fwd.normalized : Vector3.forward;
            Vector3 side = Vector3.Cross(Vector3.up, fwd);

            // A wide sweep from high behind and to one side, down over the fields to the player's shoulder.
            var p0 = end - fwd * 420f + side * 160f; p0.y = GroundAt(p0) + 190f;
            var p1 = end - fwd * 170f + side * 40f;  p1.y = Mathf.Max(GroundAt(p1), end.y) + 70f;
            var p2 = end - fwd * 14f;                p2.y = Mathf.Max(GroundAt(p2) + 3f, end.y + 2.5f);
            path = new[] { p0, p1, p2, end };
            lookAt = end + fwd * 40f;
            cam.SetParent(null, true);
            cam.SetPositionAndRotation(p0, Quaternion.LookRotation(lookAt - p0));
        }

        static Vector3 Bezier(Vector3[] p, float t)
        {
            float u = 1f - t;
            return u * u * u * p[0] + 3f * u * u * t * p[1] + 3f * u * t * t * p[2] + t * t * t * p[3];
        }

        static float GroundAt(Vector3 p)
        {
            if (Physics.Raycast(new Vector3(p.x, p.y + 1500f, p.z), Vector3.down, out RaycastHit hit, 4000f, ~0, QueryTriggerInteraction.Ignore))
                return hit.point.y;
            return p.y - 50f;
        }

        // ------------------------------------------------------------------ drawing

        void Styles()
        {
            float h = Screen.height;
            if (sub == null)
            {
                sub = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.UpperCenter, wordWrap = true };
                who = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.LowerCenter, fontStyle = FontStyle.Bold };
                big = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, wordWrap = true, fontStyle = FontStyle.Bold };
                small = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
                btn = new GUIStyle(GUI.skin.button) { alignment = TextAnchor.MiddleCenter, wordWrap = true };
                phoneText = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleLeft, wordWrap = true };
                phoneTitle = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold };
            }
            sub.fontSize = Mathf.Max(15, (int)(h / 24f));
            who.fontSize = Mathf.Max(13, (int)(h / 32f));
            big.fontSize = Mathf.Max(22, (int)(h / 14f));
            small.fontSize = Mathf.Max(12, (int)(h / 36f));
            btn.fontSize = Mathf.Max(14, (int)(h / 28f));
            phoneText.fontSize = Mathf.Max(11, (int)(h / 40f));
            phoneTitle.fontSize = Mathf.Max(16, (int)(h / 20f));
        }

        void OnGUI()
        {
            Styles();
            GUI.depth = -20;
            float W = Screen.width, H = Screen.height;
            var all = new Rect(0, 0, W, H);

            if (panel != null)
            {
                float u = Mathf.Clamp01((Time.unscaledTime - panelStart) / Mathf.Max(1f, panelSecs));
                float z = Mathf.Lerp(panelFrom, panelTo, u * u * (3f - 2f * u));
                DrawCover(all, panel, z, panelFocus);
                if (panelDim > 0f) Fill(all, new Color(0f, 0f, 0f, panelDim));
            }

            DrawPhone();

            if (fullPhoto != null)
            {
                Fill(all, Color.black);
                DrawContain(new Rect(W * 0.04f, H * 0.04f, W * 0.92f, H * 0.82f), fullPhoto);
                Shadowed(new Rect(0, H * 0.87f, W, H * 0.08f), fullCaption, sub);
                if (Event.current.type == EventType.MouseDown) { fullPhoto = null; Event.current.Use(); }
            }

            if (black > 0.001f) Fill(all, new Color(0f, 0f, 0f, black));

            if (card.Length > 0 && cardAlpha > 0.01f)
            {
                GUI.color = new Color(1f, 1f, 1f, cardAlpha);
                Shadowed(new Rect(W * 0.1f, H * 0.3f, W * 0.8f, H * 0.4f), card, big);
                GUI.color = Color.white;
            }

            if (line.Length > 0 && fullPhoto == null)
            {
                float bh = H * 0.2f;
                var box = new Rect(W * 0.12f, H - bh - H * 0.03f, W * 0.76f, bh);
                bool tall = phone == Phone.Ringing || phone == Phone.Call || phone == Phone.Messages;
                if (tall) box = new Rect(W * 0.56f, H * 0.36f, W * 0.38f, H * 0.3f);
                Fill(new Rect(box.x - 12f, box.y - 8f, box.width + 24f, box.height + 8f), new Color(0f, 0f, 0f, 0.45f));
                if (speaker.Length > 0) GUI.Label(new Rect(box.x, box.y, box.width, box.height * 0.3f), speaker, who);
                GUI.Label(new Rect(box.x, box.y + box.height * 0.32f, box.width, box.height * 0.68f), line, sub);
            }

            if (!flying)
            {
                float sh = Mathf.Max(30f, H * 0.07f);
                Rect safe = Screen.safeArea;
                var sr = new Rect(safe.xMax - sh * 3.2f, Mathf.Max(H - safe.yMax, sh * 0.4f), sh * 2.8f, sh);
                GUI.color = new Color(1f, 1f, 1f, 0.75f);
                if (GUI.Button(sr, "Skip", btn)) skip = true;
                GUI.color = Color.white;
            }

            if (Event.current.type == EventType.MouseDown) tapped = true;
        }

        void DrawPhone()
        {
            if (phone == Phone.None) return;
            float W = Screen.width, H = Screen.height;
            float rise = Mathf.SmoothStep(0f, 1f, Mathf.Clamp01((Time.unscaledTime - phoneSince) / 0.45f));
            if (phone == Phone.Video)
            {
                float pw = Mathf.Min(W * 0.72f, H * 0.62f * 740f / 360f), ph = pw * 360f / 740f;
                var pr = new Rect((W - pw) * 0.5f, H * 0.36f - ph * 0.5f + (1f - rise) * H * 0.3f, pw, ph);
                var screen = Inset(pr, pr.height * 0.06f);
                float t = Time.unscaledTime - phoneSince;
                DrawCover(screen, lesson, 1.05f + t * 0.004f, new Vector2(0.55f + Mathf.Sin(t * 0.15f) * 0.04f, 0.45f));
                // Video controls along the bottom.
                var bar = new Rect(screen.x + screen.width * 0.06f, screen.yMax - screen.height * 0.1f, screen.width * 0.88f, Mathf.Max(3f, screen.height * 0.012f));
                Fill(bar, new Color(1f, 1f, 1f, 0.35f));
                float played = Mathf.Repeat((12f + t) / 68f, 1f);
                Fill(new Rect(bar.x, bar.y, bar.width * played, bar.height), new Color(0.95f, 0.45f, 0.6f, 0.95f));
                int sec = 12 + (int)t;
                GUI.Label(new Rect(bar.x, bar.y - screen.height * 0.1f, screen.width * 0.4f, screen.height * 0.08f),
                    string.Format("{0}:{1:00} / 1:08", sec / 60 % 2, sec % 60), phoneText);
                GUI.DrawTexture(pr, phoneLandscape);
                return;
            }

            float h = H * 0.86f, w = h * 360f / 740f;
            // Held to the left so the words can sit beside it, clear of its buttons.
            var r = new Rect(W * 0.32f - w * 0.5f, H * 0.04f + (1f - rise) * H, w, h);
            var s = Inset(r, r.width * 0.06f);
            Fill(s, new Color(0.07f, 0.08f, 0.1f, 1f));

            if (phone == Phone.Ringing || phone == Phone.Call)
            {
                // Blurred-looking wallpaper: the farm photo, darkened.
                DrawCover(s, then, 1.4f, new Vector2(0.6f, 0.5f));
                Fill(s, new Color(0.04f, 0.05f, 0.07f, 0.72f));
                GUI.Label(new Rect(s.x, s.y + s.height * 0.12f, s.width, s.height * 0.08f), "Mom", phoneTitle);
                string status = phone == Phone.Ringing ? "mobile · calling…" : CallClock();
                GUI.Label(new Rect(s.x, s.y + s.height * 0.2f, s.width, s.height * 0.05f), status, small);
                if (phone == Phone.Ringing)
                {
                    float pulse = 1f + 0.06f * Mathf.Sin(Time.unscaledTime * 7f);
                    float d = s.width * 0.26f;
                    var dec = new Rect(s.x + s.width * 0.18f - d * 0.5f, s.y + s.height * 0.76f, d, d);
                    var acc = new Rect(s.x + s.width * 0.82f - d * 0.5f, s.y + s.height * 0.76f, d, d);
                    var accP = Scale(acc, pulse);
                    Disc(dec, new Color(0.9f, 0.25f, 0.22f));
                    Disc(accP, new Color(0.25f, 0.78f, 0.36f));
                    GUI.Label(new Rect(dec.x - d * 0.3f, dec.yMax, d * 1.6f, d * 0.4f), "Decline", small);
                    GUI.Label(new Rect(acc.x - d * 0.3f, acc.yMax, d * 1.6f, d * 0.4f), "Accept", small);
                    if (GUI.Button(dec, GUIContent.none, GUIStyle.none)) Decline();
                    if (GUI.Button(accP, GUIContent.none, GUIStyle.none)) answered = true;
                }
                else
                {
                    float d = s.width * 0.22f;
                    var end = new Rect(s.x + s.width * 0.5f - d * 0.5f, s.y + s.height * 0.78f, d, d);
                    Disc(end, new Color(0.9f, 0.25f, 0.22f, 0.5f));
                }
            }
            else if (phone == Phone.Messages)
            {
                GUI.Label(new Rect(s.x, s.y + s.height * 0.04f, s.width, s.height * 0.06f), "Mom", phoneTitle);
                var bubble = new Rect(s.x + s.width * 0.06f, s.y + s.height * 0.13f, s.width * 0.8f, s.height * 0.1f);
                Fill(bubble, new Color(0.22f, 0.23f, 0.26f, 1f));
                GUI.Label(Inset(bubble, 8f), "I'm sending you some pictures. It isn't quite how you remember it.", phoneText);

                float tw = s.width * 0.8f, th = tw * 0.56f;
                var t1 = new Rect(s.x + s.width * 0.06f, bubble.yMax + s.height * 0.025f, tw, th);
                var t2 = new Rect(t1.x, t1.yMax + s.height * 0.035f, tw, th);
                DrawCover(t1, then, 1f, new Vector2(0.5f, 0.5f));
                DrawCover(t2, now, 1f, new Vector2(0.5f, 0.5f));
                GUI.Label(new Rect(t1.x + 6f, t1.yMax - 26f, tw, 24f), "Then · the summer you were five", phoneText);
                GUI.Label(new Rect(t2.x + 6f, t2.yMax - 26f, tw, 24f), "Now", phoneText);
                if (GUI.Button(t1, GUIContent.none, GUIStyle.none)) { fullPhoto = then; fullCaption = "Then: the summer you were five"; sawThen = true; }
                if (GUI.Button(t2, GUIContent.none, GUIStyle.none)) { fullPhoto = now; fullCaption = "Now: the farm today"; sawNow = true; }

                if (replyShown)
                {
                    var rb = new Rect(s.x + s.width * 0.1f, s.yMax - s.height * 0.12f, s.width * 0.8f, s.height * 0.09f);
                    if (GUI.Button(rb, "I'm coming home, Mom.", btn)) replied = true;
                }
            }
            GUI.DrawTexture(r, phonePortrait);
        }

        void Decline()
        {
            declines++;
            Say("Mom (text)", declines == 1 ? "Please pick up, sweetheart. It's important." : "Honey, please. It's about Great-Grandma Nina.");
            SetPhone(Phone.Ringing);
        }

        string CallClock()
        {
            int s = (int)(Time.unscaledTime - phoneSince);
            return string.Format("{0}:{1:00}", s / 60, s % 60);
        }

        static Rect Inset(Rect r, float by) => new Rect(r.x + by, r.y + by, r.width - by * 2f, r.height - by * 2f);

        static Rect Scale(Rect r, float k)
        {
            float w = r.width * k, h = r.height * k;
            return new Rect(r.center.x - w * 0.5f, r.center.y - h * 0.5f, w, h);
        }

        void Fill(Rect r, Color c)
        {
            var was = GUI.color;
            GUI.color = c;
            GUI.DrawTexture(r, white);
            GUI.color = was;
        }

        void Disc(Rect r, Color c)
        {
            var was = GUI.color;
            GUI.color = c;
            GUI.DrawTexture(r, dot);
            GUI.color = was;
        }

        static void Shadowed(Rect r, string text, GUIStyle style)
        {
            var was = GUI.color;
            GUI.color = new Color(0f, 0f, 0f, 0.6f * was.a);
            GUI.Label(new Rect(r.x + 2f, r.y + 2f, r.width, r.height), text, style);
            GUI.color = was;
            GUI.Label(r, text, style);
        }

        /// <summary>Fills r with the picture, cropping what does not fit, zoomed by z around focus (0..1, from top left).</summary>
        static void DrawCover(Rect r, Texture tex, float z, Vector2 focus)
        {
            if (tex == null || r.width <= 0f || r.height <= 0f) return;
            float a = r.width / r.height, ta = (float)tex.width / tex.height;
            float uw = a > ta ? 1f : a / ta, vh = a > ta ? ta / a : 1f;
            uw /= Mathf.Max(1f, z);
            vh /= Mathf.Max(1f, z);
            float cx = Mathf.Clamp(focus.x, uw * 0.5f, 1f - uw * 0.5f);
            float cy = Mathf.Clamp(1f - focus.y, vh * 0.5f, 1f - vh * 0.5f);
            GUI.DrawTextureWithTexCoords(r, tex, new Rect(cx - uw * 0.5f, cy - vh * 0.5f, uw, vh));
        }

        static void DrawContain(Rect r, Texture tex)
        {
            if (tex == null) return;
            float a = r.width / r.height, ta = (float)tex.width / tex.height;
            float w = a > ta ? r.height * ta : r.width, h = a > ta ? r.height : r.width / ta;
            GUI.DrawTexture(new Rect(r.center.x - w * 0.5f, r.center.y - h * 0.5f, w, h), tex);
        }

        // ------------------------------------------------------------------ textures made at start

        /// <summary>A soft pastel-pink rubber phone case with the screen cut out, lit a little from the top left.</summary>
        static Texture2D MakePhone(int w, int h, float radius, float border)
        {
            var tex = new Texture2D(w, h, TextureFormat.RGBA32, false) { wrapMode = TextureWrapMode.Clamp, filterMode = FilterMode.Bilinear };
            var px = new Color32[w * h];
            var body = new Color(0.93f, 0.66f, 0.72f);
            float inner = Mathf.Max(4f, radius - border);
            for (int y = 0; y < h; y++)
            {
                for (int x = 0; x < w; x++)
                {
                    float outerD = RoundRect(x + 0.5f, y + 0.5f, 0f, 0f, w, h, radius);
                    float innerD = RoundRect(x + 0.5f, y + 0.5f, border, border, w - border, h - border, inner);
                    float a = Mathf.Clamp01(0.5f - outerD) * Mathf.Clamp01(0.5f + innerD);
                    // Soft sheen: lighter toward the top left and along the outer lip, darker at the bottom right.
                    float lit = 0.94f + 0.1f * ((float)y / h) - 0.04f * ((float)x / w);
                    float lip = Mathf.Clamp01(1f - Mathf.Abs(outerD + border * 0.25f) / (border * 0.6f));
                    var c = body * (lit + 0.06f * lip);
                    // The camera lens and side button on the case.
                    px[y * w + x] = new Color(c.r, c.g, c.b, a);
                }
            }
            tex.SetPixels32(px);
            tex.Apply(false, true);
            return tex;
        }

        /// <summary>Signed distance to a rounded rectangle (negative inside).</summary>
        static float RoundRect(float x, float y, float x0, float y0, float x1, float y1, float r)
        {
            float cx = (x0 + x1) * 0.5f, cy = (y0 + y1) * 0.5f;
            float hx = (x1 - x0) * 0.5f - r, hy = (y1 - y0) * 0.5f - r;
            float dx = Mathf.Abs(x - cx) - hx, dy = Mathf.Abs(y - cy) - hy;
            float ox = Mathf.Max(dx, 0f), oy = Mathf.Max(dy, 0f);
            return Mathf.Sqrt(ox * ox + oy * oy) + Mathf.Min(Mathf.Max(dx, dy), 0f) - r;
        }

        static Texture2D MakeDisc(int size)
        {
            var tex = new Texture2D(size, size, TextureFormat.RGBA32, false) { wrapMode = TextureWrapMode.Clamp };
            var px = new Color32[size * size];
            float c = size * 0.5f;
            for (int y = 0; y < size; y++)
                for (int x = 0; x < size; x++)
                {
                    float d = Mathf.Sqrt((x + 0.5f - c) * (x + 0.5f - c) + (y + 0.5f - c) * (y + 0.5f - c));
                    byte a = (byte)(255f * Mathf.Clamp01(c - d));
                    px[y * size + x] = new Color32(255, 255, 255, a);
                }
            tex.SetPixels32(px);
            tex.Apply(false, true);
            return tex;
        }
    }
}
