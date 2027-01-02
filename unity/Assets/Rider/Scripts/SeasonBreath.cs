using Ranch;
using UnityEngine;

namespace Rider
{
    /// <summary>
    /// Breath you can see in the winter cold (B439): every few seconds a small soft puff leaves the rider's mouth
    /// and the noses of the horses near the camera, grows, drifts and fades within about a second and a half.
    /// One small mesh of camera-facing quads (256 at most, no particle system), drawn with the Style thread's
    /// soft-spot shader (Resources/Style/SnowPrint), so it costs next to nothing on the 3 GB iPad.
    /// Puts itself on the player beside Seasons.
    /// </summary>
    [DefaultExecutionOrder(110)]   // after the horses and the rider have posed their heads this frame
    public class SeasonBreath : MonoBehaviour
    {
        const int Sources = 8, PerPuff = 16, Puffs = 2, Quads = Sources * Puffs * PerPuff;
        const float Life = 1.5f, Near = 25f;

        Mesh mesh;
        GameObject go;
        readonly Vector3[] verts = new Vector3[Quads * 4];
        readonly Color32[] cols = new Color32[Quads * 4];

        // One breathing head: where its mouth is, which way the breath goes, and when it last breathed out.
        struct Head { public Transform bone, tip; public Transform body; public RanchHorse mount; public bool horse; public float phase, every; }
        // Each head's place in its breath and how winded it is, kept by bone across the 2 s re-finds.
        readonly System.Collections.Generic.Dictionary<Transform, float> cycles = new System.Collections.Generic.Dictionary<Transform, float>();
        readonly System.Collections.Generic.Dictionary<Transform, float> blown = new System.Collections.Generic.Dictionary<Transform, float>();
        /// <summary>The plume's underside, its start at the nostrils and its bright top. A mesh's colors reach the shader as they are,
        /// so they are turned into linear light here.</summary>
        static readonly Color32 Under = new Color32(152, 164, 190, 255).Lit(), Jet = new Color32(176, 186, 204, 255).Lit(), Cloud = new Color32(240, 244, 250, 255).Lit();
        readonly Head[] heads = new Head[Sources];
        int headCount;
        float findAt;

        void Start()
        {
            var shader = Resources.Load<Shader>("Style/SnowPrint");
            if (shader == null) { enabled = false; return; }
            mesh = new Mesh { name = "Season breath" };
            mesh.MarkDynamic();
            var uv = new Vector2[Quads * 4];
            var tris = new int[Quads * 6];
            for (int i = 0; i < Quads; i++)
            {
                uv[i * 4] = new Vector2(0f, 0f); uv[i * 4 + 1] = new Vector2(1f, 0f);
                uv[i * 4 + 2] = new Vector2(1f, 1f); uv[i * 4 + 3] = new Vector2(0f, 1f);
                tris[i * 6] = i * 4; tris[i * 6 + 1] = i * 4 + 1; tris[i * 6 + 2] = i * 4 + 2;
                tris[i * 6 + 3] = i * 4; tris[i * 6 + 4] = i * 4 + 2; tris[i * 6 + 5] = i * 4 + 3;
            }
            mesh.vertices = verts;
            mesh.uv = uv;
            mesh.colors32 = cols;
            mesh.triangles = tris;
            mesh.bounds = new Bounds(Vector3.zero, Vector3.one * 40000f);
            go = new GameObject("Season breath") { hideFlags = HideFlags.DontSave };
            go.AddComponent<MeshFilter>().sharedMesh = mesh;
            var mat = new Material(shader) { name = "Season breath" };
            // Over 1, because the shader dims the color by the winter light: at 1 the puff came out as a gray smudge,
            // darker than the snow behind it (build 3708). Vapor in daylight is brighter than what is behind it. 1.3 until the
            // pictures were drawn in linear color, as phones draw them: there it was a solid white bar (B1984, build 3769).
            mat.SetColor("_Color", new Color(1.1f, 1.1f, 1.13f, 1f));
            mat.SetFloat("_Soft", 1f);     // soft to the middle: at 0.7 each spot was a disc with an edge, and a plume read as a string of beads
            mat.SetFloat("_Wisp", 0.55f);  // torn into billows: with only soft spots the cone was an even haze (third pass, B1984)
            var mr = go.AddComponent<MeshRenderer>();
            mr.sharedMaterial = mat;
            mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            mr.receiveShadows = false;
            go.SetActive(false);
        }

        void OnDestroy() { if (go != null) Destroy(go); }

        /// <summary>Cold enough to see breath: all winter, and early mornings late in fall.</summary>
        public static bool Cold(Seasons.Season s, int day, float hour)
        {
            if (s == Seasons.Season.Winter) return true;
            if (s != Seasons.Season.Fall) return false;
            int inSeason = (day - 1) % Seasons.DaysPerSeason;
            return inSeason >= Seasons.DaysPerSeason * 2 / 3 && hour >= 5f && hour < 9f;
        }

        void LateUpdate()
        {
            if (mesh == null) return;
            var cam = Camera.main;
            var clock = RanchClock.Instance;
            if (cam == null || clock == null || !Cold(Seasons.Now, clock.day, clock.hour)) { go.SetActive(false); return; }
            if (Time.time >= findAt) { findAt = Time.time + 2f; Find(cam.transform.position); }
            Breathe(Time.deltaTime);
            Fill(cam.transform, Time.time);
            go.SetActive(true);
        }

        /// <summary>The rider's head and the nearest horses' heads, within 25 m of the camera.</summary>
        void Find(Vector3 eye)
        {
            headCount = 0;
            // The player's figure stands on its own, on foot and in the saddle, not under the player object.
            var player = GetComponent<RanchPlayer>();
            if (player == null) player = FindFirstObjectByType<RanchPlayer>();
            var figure = player != null && player.riderFigure != null && player.riderFigure.gameObject.activeInHierarchy ? player.riderFigure : null;
            var rider = figure != null ? figure.GetComponentInChildren<Animator>() : GetComponentInChildren<Animator>();
            Transform rh = null;
            if (rider != null && rider.isHuman) rh = rider.GetBoneTransform(HumanBodyBones.Head);
            if (rh == null) rh = HeadBone(transform, null);
            if (rh != null && (rh.position - eye).sqrMagnitude < Near * Near) Add(rh, figure != null ? figure : transform, false);
            var horses = FindObjectsByType<RanchHorse>(FindObjectsSortMode.None);
            System.Array.Sort(horses, (a, b) => (a.transform.position - eye).sqrMagnitude.CompareTo((b.transform.position - eye).sqrMagnitude));
            foreach (var h in horses)
            {
                if (headCount >= Sources) break;
                if ((h.transform.position - eye).sqrMagnitude > Near * Near) break;
                var hb = HeadBone(h.transform, "neck");
                if (hb != null) Add(hb, h.transform, true);
            }
        }

        void Add(Transform bone, Transform body, bool horse)
        {
            // each head keeps its own rhythm: a horse breathes every 3-4 s, the rider a little more often
            float seed = Mathf.Repeat(bone.GetInstanceID() * 0.6180339f, 1f);
            heads[headCount++] = new Head { bone = bone, tip = horse ? Tip(bone, body) : null, body = body, mount = horse ? body.GetComponent<RanchHorse>() : null, horse = horse, phase = seed * 4f, every = horse ? 3f + seed : 2.6f + seed * 0.8f };
        }

        /// <summary>How often this head breathes out now. A horse at a canter or gallop breathes once a stride (its gut
        /// swings with the legs), so the puffs come with the footfalls; at a trot about every 1.6 s; at rest every
        /// 3-4 s, faster for a while after hard work.</summary>
        float Every(in Head h)
        {
            if (h.mount == null) return h.every;
            int g = h.mount.Gait;
            if (g >= 4) return 0.55f;
            if (g == 3) return 0.72f;
            if (g == 2) return 1.6f;
            float b = blown.TryGetValue(h.bone, out var v) ? v : 0f;
            return Mathf.Lerp(h.every, 1.3f, b);
        }

        /// <summary>Moves every head on through its breath.</summary>
        void Breathe(float dt)
        {
            for (int k = 0; k < headCount; k++)
            {
                var h = heads[k];
                if (h.bone == null) continue;
                if (h.mount != null)
                {
                    float b = blown.TryGetValue(h.bone, out var v) ? v : 0f;
                    b = h.mount.Gait >= 3 ? Mathf.Min(1f, b + dt / 8f) : Mathf.Max(0f, b - dt / 25f);   // winded after 8 s of fast work, recovered 25 s later
                    blown[h.bone] = b;
                }
                float c = (cycles.TryGetValue(h.bone, out var cv) ? cv : h.phase) + dt;
                float every = Every(h);
                if (c >= every) c = Mathf.Repeat(c, every);
                cycles[h.bone] = c;
            }
        }

        /// <summary>The bone farthest forward under a horse's head bone (the nose or upper lip on our rigs), or null.
        /// The fixed offset from the poll put the breath about a meter in front of the nose, out over the snow.</summary>
        static Transform Tip(Transform head, Transform body)
        {
            Vector3 fwd = body.forward;
            Transform best = null; float far = 0.05f;
            foreach (var t in head.GetComponentsInChildren<Transform>())
            {
                if (t == head || t.GetComponent<Renderer>() != null) continue;
                float d = Vector3.Dot(t.position - head.position, fwd);
                if (d > far) { far = d; best = t; }
            }
            return best;
        }

        /// <summary>A bone named "head" (under a "neck" bone, for the horse rigs).</summary>
        static Transform HeadBone(Transform root, string parentHas)
        {
            foreach (var t in root.GetComponentsInChildren<Transform>())
            {
                if (t.name.IndexOf("head", System.StringComparison.OrdinalIgnoreCase) < 0) continue;
                if (t.name.IndexOf("headwear", System.StringComparison.OrdinalIgnoreCase) >= 0 || t.GetComponent<Renderer>() != null) continue;
                if (parentHas != null && (t.parent == null || t.parent.name.IndexOf(parentHas, System.StringComparison.OrdinalIgnoreCase) < 0)) continue;
                return t;
            }
            return null;
        }

        /// <summary>Builds this frame's puffs. Public so the CI stills can show them without play mode (stillAge puts every
        /// head at that point of a breath). Each spot peaks at about 40%; the overlapping spots add up to a soft core.</summary>
        public void Fill(Transform eye, float t, float stillAge = -1f)
        {
            Vector3 right = eye.right, up = eye.up;
            int q = 0;
            for (int k = 0; k < Sources; k++)
            {
                for (int n = 0; n < Puffs; n++)
                {
                    bool on = k < headCount && heads[k].bone != null;
                    Vector3 mouth = Vector3.zero, dir = Vector3.forward, vel = Vector3.zero;
                    float big = 1f;
                    Vector3 side = Vector3.zero;
                    bool isHorse = false;
                    float age = 99f;
                    if (on)
                    {
                        var h = heads[k];
                        Vector3 fwd = h.body.forward; fwd.y = 0f; fwd = fwd.sqrMagnitude > 0.01f ? fwd.normalized : Vector3.forward;
                        side = Vector3.Cross(Vector3.up, fwd);
                        isHorse = h.horse;
                        // The plume starts inside the nostril, where the muzzle hides its root: begun 4 cm out it hung loose in the air (build 3748).
                        // a horse's nose is about half a meter down and forward of the poll; the rider's mouth a hand below the head bone
                        mouth = h.horse ? (h.tip != null ? h.tip.position - fwd * 0.02f : h.bone.position + fwd * 0.2f + Vector3.down * 0.2f) : h.bone.position + fwd * 0.11f + Vector3.up * 0.02f;
                        dir = h.horse ? (fwd * 0.85f + Vector3.down * 0.22f).normalized : (fwd + Vector3.down * 0.15f).normalized;
                        // the latest breath (n = 0) and the one before it (n = 1), so one can still fade while the next starts
                        float every = Every(h);
                        if (h.mount != null)
                        {
                            // working hard, a horse blows bigger clouds, and at speed they stream back past its head
                            float b = blown.TryGetValue(h.bone, out var bv) ? bv : 0f;
                            big = 1f + 0.4f * Mathf.Max(b, h.mount.Gait >= 3 ? 1f : 0f);
                            vel = fwd * h.mount.Speed;
                        }
                        float cycle = cycles.TryGetValue(h.bone, out var cv) ? cv : Mathf.Repeat(t + h.phase, every);
                        age = cycle + n * every;
                        if (stillAge >= 0f) age = stillAge + n * every;   // CI stills: every head mid-breath
                    }
                    for (int j = 0; j < PerPuff; j++, q++)
                    {
                        // A plume, not a disc (build 3710 showed one round haze): soft spots strung from the
                        // nostrils outward, thin and dense at the nose, wider, thinner and ragged at the far end.
                        float life = age / Life;
                        bool show = on && life < 1f;
                        float f = j / (PerPuff - 1f);                       // 0 at the nostril, 1 at the far end
                        float h1 = Hash(k * 31 + n * 7 + j), h2 = Hash(k * 17 + n * 5 + j * 3 + 11);
                        float nostril = isHorse ? (j % 2 == 0 ? -1f : 1f) * (1f - f) : 0f;   // two jets that join into one cloud
                        // Build 3743: still one pale round lump, because every spot was a round disc up to 27 cm across
                        // and they sat on top of each other. Now each spot is a slim wisp drawn along the way the breath
                        // is moving, a third the width, strung out over a longer path that curls and lifts as it drifts.
                        float grow = Mathf.Lerp(0.7f, 1.5f, Mathf.Sqrt(Mathf.Clamp01(life)));
                        // Build 3748: the wisps read as one thin white feather, sharp and brightest at the nostril. Each is now
                        // rounder and a little wider, and the plume is fainter at the nose than in its middle.
                        // Second pass on that still: it was still a string of small beads. A breath is a cloud that widens
                        // as it leaves the nose, so there are 16 soft spots, growing from 7 cm across at the nostrils to
                        // 35 cm at the far end, scattered wider the farther out they are, each fainter, so they melt
                        // into one cone of vapor (checked in a preview drawn over the build 3748 still). Third pass: torn into
                        // billows by the shader (_Wisp), dense just off the nose and thinning to nothing at the far end.
                        float half = show ? Mathf.Lerp(0.042f, 0.15f, Mathf.Pow(f, 0.8f)) * grow * big * (0.8f + 0.4f * h1) : 0f;
                        // out of the nose fast, then slowing and rising as it warms the air around it
                        float go2 = 0.95f * (1f - Mathf.Exp(-age * 2.2f));
                        Vector3 w = Along(f), ahead = Along(f + 0.06f) - w;
                        Vector3 Along(float g)
                        {
                            float curl = Mathf.Sin(age * 2.6f + g * 4.2f + h1 * 6.28f) * 0.07f * g * (0.4f + age);
                            return mouth + side * (0.035f * nostril + curl) + dir * (go2 * (0.03f + g))
                                + Vector3.up * (0.16f * age * g * g + 0.16f * (h2 - 0.5f) * g) + right * (0.16f * (h1 - 0.5f) * g)
                                - vel * (0.7f * age * g);   // the air it left hangs where it was
                        }
                        float a = show ? Mathf.Min(255f, 190f * Mathf.Clamp01(life * 8f) * Mathf.Pow(1f - life, 0.8f) * Mathf.Lerp(0.5f, 1f, Mathf.Clamp01(f * 5f)) * Mathf.Lerp(1f, 0.28f, f)) : 0f;
                        // lit from above: the upper spots bright, the lower ones a cooler gray, so the plume has a
                        // shaded underside and reads against snow as well as against a dark barn
                        bool under = j % 2 == 1 && j > 1;
                        // Build 3713: the material's 1.3 gain turned the gray underside white again, so over snow the plume showed
                        // only where it crossed the dark barn. The underside is a clear blue-gray now (about 0.65 of the snow's
                        // brightness after the gain), and the two jets at the nostrils are a mid gray, so it reads on white too.
                        var c = under ? Under
                            : j < 2 ? Jet : Cloud;
                        c.a = (byte)(under ? a * 0.7f : a);
                        if (under) w += Vector3.down * (half * 0.45f);
                        // the wisp's long axis: the breath's own direction as the camera sees it
                        Vector3 axis = right * Vector3.Dot(ahead, right) + up * Vector3.Dot(ahead, up);
                        axis = axis.sqrMagnitude > 1e-8f ? axis.normalized : right;
                        Vector3 r = axis * (half * Mathf.Lerp(1.5f, 1.05f, f)), u = Vector3.Cross(eye.forward, axis) * half;
                        verts[q * 4] = w - r - u; verts[q * 4 + 1] = w + r - u;
                        verts[q * 4 + 2] = w + r + u; verts[q * 4 + 3] = w - r + u;
                        cols[q * 4] = c; cols[q * 4 + 1] = c; cols[q * 4 + 2] = c; cols[q * 4 + 3] = c;
                    }
                }
            }
            mesh.vertices = verts;
            mesh.colors32 = cols;
        }

        static float Hash(int x) { return Mathf.Repeat(Mathf.Sin(x * 12.9898f) * 43758.5453f, 1f); }

        static SeasonBreath preview;

        /// <summary>For the CI stills (edit mode): show winter breath from the horses near this camera, or hide it. Uses its own throwaway object.</summary>
        public static void Preview(Camera cam, Seasons.Season s)
        {
            if (cam == null || s != Seasons.Season.Winter)
            {
                if (preview != null) { DestroyImmediate(preview.go); DestroyImmediate(preview.gameObject); preview = null; }
                return;
            }
            if (preview == null)
            {
                var holder = new GameObject("Season breath preview") { hideFlags = HideFlags.DontSave };
                preview = holder.AddComponent<SeasonBreath>();
                preview.Start();
                if (preview.mesh == null) return;
            }
            preview.Find(cam.transform.position);
            preview.go.SetActive(true);
            preview.Fill(cam.transform, 0f, 0.45f);
        }
    }
}
