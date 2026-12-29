using Ranch;
using UnityEngine;
using UnityEngine.Rendering;

namespace Theater
{
    /// <summary>
    /// The playbill backstage at the Grand Theater: a gilt-framed poster board on two posts beside Marlowe's desk,
    /// on the stage door side and set back from the desk so it stands out of the lane. Its cream face shows the bill
    /// for the next show: the theater's name, "This afternoon", "Tonight" or "Tomorrow afternoon", the show and its
    /// curtain time, the headline (you, by your billing, once you have played a show; an open stage to sign up for
    /// with Marlowe before that), when sign-up opens, and your stage fame. On the last day of a season the evening
    /// show is the season's gala ("Winter Gala tonight, curtain at 7:30 PM", for featured acts and up), and until
    /// then the bill adds "Tonight: the Winter Gala". The lines are rebuilt at most once a game
    /// minute, and only while the camera is close enough to read them. Made at runtime by <see cref="GrandTheater"/>
    /// once the hall (<see cref="TheaterStage"/>) is found.
    /// </summary>
    public class TheaterPlaybill : MonoBehaviour
    {
        const float Width = 1.1f, Height = 1.05f, Middle = 1.5f, Depth = 0.03f, Frame = 0.065f;
        const float ReadRange = 40f;
        static TheaterPlaybill instance;

        TextMesh header, lines;
        Renderer[] renderers = new Renderer[0];
        bool shown = true;
        int shownMinute = int.MinValue;
        float checkAt;

        /// <summary>Puts the playbill beside the stage manager, once per hall.</summary>
        public static void Ensure(TheaterStage stage)
        {
            if (instance != null || stage == null || stage.manager == null) return;
            Transform m = stage.manager;
            Vector3 fwd = m.forward; fwd.y = 0f;
            if (fwd.sqrMagnitude < 1e-4f) fwd = Vector3.forward;
            fwd.Normalize();
            Vector3 right = Vector3.Cross(Vector3.up, fwd);
            // Beside Marlowe toward the stage door (where the player comes in), set back behind the desk's line.
            Vector3 toDoor = stage.arrive != null ? stage.arrive.position - m.position : right;
            if (Vector3.Dot(toDoor, right) < 0f) right = -right;
            var go = new GameObject("Theater Playbill");
            go.transform.SetParent(stage.transform, true);
            go.transform.SetPositionAndRotation(m.position + right * 2.3f - fwd * 0.5f, Quaternion.LookRotation(fwd, Vector3.up));
            instance = go.AddComponent<TheaterPlaybill>();
            instance.Build(stage);
        }

        void OnDestroy() { if (instance == this) instance = null; }

        void Build(TheaterStage stage)
        {
            Material template = null;
            foreach (var r in stage.renderers) if (r != null && r.sharedMaterial != null) { template = r.sharedMaterial; break; }
            var gilt = NewMat(template, "Playbill gilt", new Color(0.78f, 0.60f, 0.26f), 0.55f, 0.85f);
            var paper = NewMat(template, "Playbill paper", new Color(0.93f, 0.89f, 0.78f), 0.12f, 0f);
            var wood = NewMat(template, "Playbill wood", new Color(0.26f, 0.16f, 0.10f), 0.3f, 0f);
            var red = NewMat(template, "Playbill red", new Color(0.46f, 0.08f, 0.09f), 0.2f, 0f);

            // The cream face, its gilt frame, a red band under the name with a gilt rule, and the two posts with feet.
            Box("Paper", paper, new Vector3(0f, Middle, 0f), new Vector3(Width, Height, Depth));
            float fx = (Width + Frame) * 0.5f, fy = (Height + Frame) * 0.5f;
            Box("Frame top", gilt, new Vector3(0f, Middle + fy, 0.01f), new Vector3(Width + Frame * 2f, Frame, Depth + 0.03f));
            Box("Frame bottom", gilt, new Vector3(0f, Middle - fy, 0.01f), new Vector3(Width + Frame * 2f, Frame, Depth + 0.03f));
            Box("Frame left", gilt, new Vector3(-fx, Middle, 0.01f), new Vector3(Frame, Height, Depth + 0.03f));
            Box("Frame right", gilt, new Vector3(fx, Middle, 0.01f), new Vector3(Frame, Height, Depth + 0.03f));
            float top = Middle + Height * 0.5f;
            Box("Band", red, new Vector3(0f, top - 0.235f, Depth * 0.5f + 0.001f), new Vector3(Width - 0.12f, 0.022f, 0.002f));
            Box("Rule", gilt, new Vector3(0f, top - 0.255f, Depth * 0.5f + 0.001f), new Vector3(Width - 0.3f, 0.008f, 0.002f));
            float low = Middle - Height * 0.5f - Frame;
            for (int s = -1; s <= 1; s += 2)
            {
                Box("Post", wood, new Vector3(s * Width * 0.38f, (low + 0.4f) * 0.5f, -0.045f), new Vector3(0.06f, low + 0.4f, 0.06f));
                Box("Foot", wood, new Vector3(s * Width * 0.38f, 0.025f, -0.045f), new Vector3(0.09f, 0.05f, 0.45f));
            }

            header = Text("Name", new Vector3(0f, top - 0.07f, Depth * 0.5f + 0.004f), 0.011f, new Color(0.46f, 0.08f, 0.09f));
            header.text = "THE GRAND THEATER";
            lines = Text("Bill", new Vector3(0f, top - 0.3f, Depth * 0.5f + 0.004f), 0.0075f, new Color(0.16f, 0.12f, 0.1f));
            lines.lineSpacing = 1.25f;
            renderers = GetComponentsInChildren<Renderer>();
            Refresh();
        }

        void Box(string name, Material mat, Vector3 at, Vector3 size)
        {
            var b = GameObject.CreatePrimitive(PrimitiveType.Cube);
            b.name = name;
            var col = b.GetComponent<Collider>();
            if (col != null) { if (Application.isPlaying) Destroy(col); else DestroyImmediate(col); }   // the editor stills build it too
            b.transform.SetParent(transform, false);
            b.transform.localPosition = at;
            b.transform.localScale = size;
            var r = b.GetComponent<MeshRenderer>();
            r.sharedMaterial = mat;
            r.shadowCastingMode = ShadowCastingMode.Off;
        }

        // As RanchNoticeBoard and the championship poster make theirs: the game font at size 64, behind whoever stands in front.
        TextMesh Text(string name, Vector3 at, float size, Color color)
        {
            var go = new GameObject(name);
            go.transform.SetParent(transform, false);
            go.transform.localPosition = at;
            go.transform.localRotation = Quaternion.Euler(0f, 180f, 0f);
            var tm = go.AddComponent<TextMesh>();
            tm.font = HorseChapter.Fonts.GameFont.Regular;
            tm.fontSize = 64;
            tm.characterSize = size;
            tm.lineSpacing = 1.05f;
            tm.anchor = TextAnchor.UpperCenter;
            tm.alignment = TextAlignment.Center;
            tm.color = color;
            var tr = go.GetComponent<MeshRenderer>();
            Ranch.SignLetters.Dress(tm);
            tr.shadowCastingMode = ShadowCastingMode.Off;
            tr.receiveShadows = false;
            return tm;
        }

        void Update()
        {
            if (Time.unscaledTime < checkAt) return;
            checkAt = Time.unscaledTime + 0.5f;
            var cam = Camera.main;
            bool close = cam != null && (cam.transform.position - transform.position).sqrMagnitude < ReadRange * ReadRange;
            if (close != shown)
            {
                shown = close;
                foreach (var r in renderers) if (r != null) r.enabled = close;
            }
            if (close) Refresh();
        }

        /// <summary>Rebuilds the bill when the game minute has changed since it was last written.</summary>
        void Refresh()
        {
            if (lines == null) return;
            var clock = RanchClock.Instance;
            float hour = clock != null ? clock.hour : 12f;
            int day = clock != null ? clock.day : Mathf.Max(1, RanchStore.GetInt("ranch_clock_day", 1));
            int minute = day * 1440 + Mathf.FloorToInt(hour * 60f);
            if (minute == shownMinute) return;
            shownMinute = minute;
            string text = Compose(hour);   // the gala lines follow the day, which the minute already holds
            text = Ranch.Apostrophe.Curl(text);
            if (lines.text != text) lines.text = text;
            Ranch.SignLetters.Dress(header);
            Ranch.SignLetters.Dress(lines);
        }

        /// <summary>The bill's lines for the next show at this hour.</summary>
        static string Compose(float hour)
        {
            int next = -1;
            for (int i = 0; i < GrandTheater.Curtain.Length; i++)
                if (!GrandTheater.Done(i) && hour <= GrandTheater.Curtain[i] + 0.25f) { next = i; break; }
            bool tomorrow = next < 0;
            int show = tomorrow ? 0 : next;
            float curtain = GrandTheater.Curtain[show];
            string when = tomorrow ? "Tomorrow afternoon" : curtain >= 17f ? "Tonight" : "This afternoon";
            string name = curtain >= 17f ? "The evening show" : "The matinee";
            bool gala = !tomorrow && GrandTheater.Gala(show);
            string headline = gala && GrandTheater.Billing < GrandTheater.GalaBilling ? "For featured acts and up"
                : GrandTheater.Shows > 0 ? "Featuring you, the " + GrandTheater.BillingName : "Open stage: sign up with Marlowe";
            string signUp = !tomorrow && GrandTheater.OpenShow() == show ? "Signing up now"
                : (tomorrow ? "Sign-up opens tomorrow at " : "Sign-up opens at ") + Clock(curtain - GrandTheater.SignUpLead);
            string bill = gala ? GrandTheater.GalaName + " tonight, curtain at " + Clock(curtain) + "\nFull house, double pay"
                : when + "\n" + name + ", curtain at " + Clock(curtain);
            string tonight = !tomorrow && !gala && GrandTheater.GalaDay ? "\nTonight: the " + GrandTheater.GalaName : "";
            return bill + "\n" + headline + "\n" + signUp + "\nStage fame " + GrandTheater.Fame + tonight;
        }

        static string Clock(float h)
        {
            int hh = Mathf.FloorToInt(h) % 24, mm = Mathf.RoundToInt((h - Mathf.Floor(h)) * 60f);
            return (hh % 12 == 0 ? 12 : hh % 12) + (mm > 0 ? ":" + mm.ToString("00") : "") + (hh < 12 ? " AM" : " PM");
        }

        /// <summary>A plain Lit material (as TheaterCostume.NewMat makes them).</summary>
        static Material NewMat(Material template, string name, Color color, float smooth, float metal)
        {
            var lit = Shader.Find("Universal Render Pipeline/Lit");
            var m = lit != null ? new Material(lit) : template != null ? new Material(template) : new Material(Shader.Find("Standard"));
            m.name = name;
            m.hideFlags = HideFlags.DontSave;
            foreach (var t in new[] { "_BaseMap", "_MainTex", "_BumpMap", "_MetallicGlossMap", "_SpecGlossMap", "_OcclusionMap", "_EmissionMap" })
                if (m.HasProperty(t)) m.SetTexture(t, null);
            foreach (var kw in new[] { "_NORMALMAP", "_METALLICSPECGLOSSMAP", "_SPECGLOSSMAP", "_OCCLUSIONMAP", "_EMISSION" })
                m.DisableKeyword(kw);
            if (m.HasProperty("_BaseColor")) m.SetColor("_BaseColor", color);
            if (m.HasProperty("_Color")) m.SetColor("_Color", color);
            if (m.HasProperty("_Smoothness")) m.SetFloat("_Smoothness", smooth);
            if (m.HasProperty("_Glossiness")) m.SetFloat("_Glossiness", smooth);
            if (m.HasProperty("_Metallic")) m.SetFloat("_Metallic", metal);
            return m;
        }
    }
}
