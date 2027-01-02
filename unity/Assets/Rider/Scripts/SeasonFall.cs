using Ranch;
using UnityEngine;

namespace Rider
{
    /// <summary>
    /// Things falling through the air for the season (B437): light snow on most winter days, a few leaves
    /// drifting down in fall, and rain showers on some spring days (B439), so the season reads from the normal
    /// camera even where the ground is out of view. Rain uses the snowflake slots, drawn as thin streaks.
    /// One small mesh of camera-facing quads that wraps around the camera (no particle system, no per-flake
    /// objects): 900 flakes, 900 raindrops or 60 leaves at most, cheap on the 3 GB iPad. Nothing falls while the camera is under
    /// a roof or below the sea surface. Drawn with the Style thread's soft-spot shader (Resources/Style/SnowPrint).
    /// Puts itself on the player beside Seasons.
    /// </summary>
    [DefaultExecutionOrder(100)]   // after Seasons has tinted the fog, so a shower can dim it a little
    public class SeasonFall : MonoBehaviour
    {
        const int Flakes = 900, SnowFlakes = 900, Leaves = 60, Count = Flakes + Leaves;   // rain and snow use all 900 slots
        static readonly Vector3 Box = new Vector3(16f, 10f, 16f);     // the volume around the camera that things fall in

        Mesh mesh;
        GameObject go;
        readonly Vector3[] verts = new Vector3[Count * 4];
        readonly Color32[] cols = new Color32[Count * 4];
        readonly Vector3[] seedPos = new Vector3[Count];
        readonly float[] seedPhase = new float[Count];
        float roofCheckAt;
        bool underRoof;

        // A mesh's colors reach the shader as they are, so they are turned into linear light first (B1984).
        static readonly Color32 Drop = new Color32(176, 184, 196, 130).Lit(), Flake = new Color32(250, 252, 255, 235).Lit();
        static readonly Color32[] LeafCols =
        {
            new Color32(204, 132, 44, 255).Lit(), new Color32(168, 74, 32, 255).Lit(), new Color32(120, 80, 42, 255).Lit(), new Color32(214, 170, 60, 255).Lit()
        };

        void Start()
        {
            var shader = Resources.Load<Shader>("Style/SnowPrint");
            if (shader == null) { enabled = false; return; }
            var r = new System.Random(437);
            for (int i = 0; i < Count; i++)
            {
                seedPos[i] = new Vector3((float)r.NextDouble() * Box.x, (float)r.NextDouble() * Box.y, (float)r.NextDouble() * Box.z);
                seedPhase[i] = (float)r.NextDouble() * 100f;
            }
            mesh = new Mesh { name = "Season fall" };
            mesh.MarkDynamic();
            var uv = new Vector2[Count * 4];
            var tris = new int[Count * 6];
            for (int i = 0; i < Count; i++)
            {
                uv[i * 4] = new Vector2(0f, 0f); uv[i * 4 + 1] = new Vector2(1f, 0f);
                uv[i * 4 + 2] = new Vector2(1f, 1f); uv[i * 4 + 3] = new Vector2(0f, 1f);
                if (i >= Flakes) for (int k = 0; k < 4; k++) uv[i * 4 + k] += new Vector2(2f, 2f);      // Style/SnowPrint draws these as leaves
                tris[i * 6] = i * 4; tris[i * 6 + 1] = i * 4 + 1; tris[i * 6 + 2] = i * 4 + 2;
                tris[i * 6 + 3] = i * 4; tris[i * 6 + 4] = i * 4 + 2; tris[i * 6 + 5] = i * 4 + 3;
            }
            mesh.vertices = verts;
            mesh.uv = uv;
            mesh.colors32 = cols;
            mesh.triangles = tris;
            mesh.bounds = new Bounds(Vector3.zero, Vector3.one * 40000f);
            go = new GameObject("Season fall") { hideFlags = HideFlags.DontSave };
            go.AddComponent<MeshFilter>().sharedMesh = mesh;
            var mat = new Material(shader) { name = "Season fall" };
            mat.SetColor("_Color", new Color(1f, 1f, 1f, 0.95f));
            mat.SetFloat("_Soft", 0.85f);
            var mr = go.AddComponent<MeshRenderer>();
            mr.sharedMaterial = mat;
            mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            mr.receiveShadows = false;
            go.SetActive(false);
        }

        void OnDestroy() { if (go != null) Destroy(go); }

        /// <summary>How hard it snows today, 0 to 1: about two winter days in three have snow, some only flurries.</summary>
        public static float SnowToday(int day)
        {
            uint h = (uint)day * 2654435761u;
            h ^= h >> 15; h *= 2246822519u; h ^= h >> 13;
            float u = (h & 0xffff) / 65535f;
            return u < 0.35f ? 0f : Mathf.Lerp(0.35f, 1f, (u - 0.35f) / 0.65f);
        }

        /// <summary>How wet today is, 0 to 1: about one spring day in three brings showers.</summary>
        public static float RainToday(int day)
        {
            uint h = (uint)(day + 7919) * 2246822519u;
            h ^= h >> 13; h *= 2654435761u; h ^= h >> 16;
            float u = (h & 0xffff) / 65535f;
            return u < 0.67f ? 0f : Mathf.Lerp(0.45f, 1f, (u - 0.67f) / 0.33f);
        }

        /// <summary>Showers come and go through a wet day: rain for an hour or two, then a dry spell.</summary>
        public static float Shower(int day, float hour)
        {
            float w = Mathf.Sin(hour * 0.85f + day * 1.7f) * 0.6f + Mathf.Sin(hour * 2.3f + day) * 0.4f;
            return Mathf.Clamp01((w + 0.1f) * 2.5f);
        }

        int grayDay = -1;

        /// <summary>How gray the sky is with this much snow or rain falling: even flurries need clouds.</summary>
        public static float Gray(float snow, float rain) =>
            Mathf.Clamp01(Mathf.Max(snow <= 0f ? 0f : 0.55f + 0.5f * snow, rain * 2f));

        void LateUpdate()
        {
            if (mesh == null) return;
            var cam = Camera.main;
            var season = Seasons.Now;
            float snow = season == Seasons.Season.Winter && RanchClock.Instance != null ? SnowToday(RanchClock.Instance.day) : 0f;
            // The sky clears before the northern lights come out (B1689).
            float cloudy = RanchClock.Instance != null ? 1f - World.WorldAurora.ClearSky(RanchClock.Instance.day, RanchClock.Instance.hour) : 1f;
            snow *= cloudy;
            float leaves = season == Seasons.Season.Fall ? 1f : 0f;
            float rain = season == Seasons.Season.Spring && RanchClock.Instance != null
                ? RainToday(RanchClock.Instance.day) * Shower(RanchClock.Instance.day, RanchClock.Instance.hour) * cloudy : 0f;
            // Rain and snow come out of a gray sky (B2336). It draws over and clears in about half a minute, as the clock has set
            // the light for this frame already; at the start of a day or a game it is there at once.
            float gray = Gray(snow, rain);
            var clock = RanchClock.Instance;
            bool anew = clock != null && clock.day != grayDay;
            if (anew) grayDay = clock.day;
            RanchClock.Overcast = anew ? gray : Mathf.MoveTowards(RanchClock.Overcast, gray, Time.deltaTime / 30f);
            RanchClock.CloudOver(clock != null ? clock.GetComponent<Light>() : null, RanchClock.Overcast, clock != null ? clock.Daylight : 1f);
            if (cam == null || (snow <= 0f && leaves <= 0f && rain <= 0.02f)) { go.SetActive(false); return; }
            if (Time.time >= roofCheckAt)
            {
                roofCheckAt = Time.time + 0.5f;
                underRoof = Covered(cam.transform.position) || Ranch.RanchHouse.CameraInside
                            || cam.transform.position.y < -0.5f;    // under a roof, a porch or a tree, or under the sea
            }
            if (underRoof) { go.SetActive(false); return; }
            Fill(cam.transform, Time.time, snow, leaves, rain);
            go.SetActive(true);
        }

        /// <summary>True with anything solid overhead (B1949; user, Dec 30, 2026: "Leaves falling inside house"). A ray going up
        /// from inside a room passes through a roof whose faces point outward, so the roof is also looked for from above,
        /// the way the leaves, snow and rain come down: nothing falls indoors, in any building.</summary>
        static bool Covered(Vector3 eye)
        {
            if (Physics.Raycast(eye, Vector3.up, 40f, ~0, QueryTriggerInteraction.Ignore)) return true;
            return Physics.Raycast(eye + Vector3.up * 40f, Vector3.down, 39.7f, ~0, QueryTriggerInteraction.Ignore);
        }

        /// <summary>Builds this frame's quads around the eye. Public so the CI stills can show it without play mode.</summary>
        public void Fill(Transform eye, float t, float snow, float leaves, float rain = 0f)
        {
            // The box sits mostly in front of the eye, where it can be seen, rather than centered on it.
            Vector3 fwd = eye.forward; fwd.y = 0f; fwd = fwd.sqrMagnitude > 0.01f ? fwd.normalized * (Box.z * 0.35f) : Vector3.zero;
            Vector3 center = eye.position + fwd;
            Vector3 origin = center - Box * 0.5f;
            Vector3 right = eye.right, up = eye.up;
            bool wet = rain > snow;   // the flake slots fall as rain streaks
            int flakesOn = wet ? Mathf.RoundToInt(Flakes * rain) : Mathf.RoundToInt(SnowFlakes * snow);
            int leavesOn = Mathf.RoundToInt(Leaves * leaves);
            for (int i = 0; i < Count; i++)
            {
                bool leaf = i >= Flakes;
                bool on = leaf ? i - Flakes < leavesOn : i < flakesOn;
                float ph = seedPhase[i];
                Vector3 p = seedPos[i];
                float half;
                Color32 c;
                if (leaf)
                {
                    // a leaf flutters down slowly, swinging side to side
                    p += new Vector3(Mathf.Sin(t * 1.3f + ph) * 0.9f + t * 0.35f, -t * 0.75f, Mathf.Cos(t * 0.9f + ph) * 0.6f);
                    half = 0.05f + 0.025f * Mathf.Repeat(ph * 5.1f, 1f);      // 10 to 15 cm with its stalk
                    c = LeafCols[i % LeafCols.Length];
                }
                else if (wet)
                {
                    // a raindrop falls fast and a little slanted by the wind
                    p += new Vector3(t * 0.9f, -t * (7f + 1.5f * Mathf.Repeat(ph, 1f)), t * 0.3f);
                    half = 0.0035f;
                    c = Drop;   // mid gray, so a streak shows on bright sky and dark trees alike
                }
                else
                {
                    // a snowflake drifts down with a little wobble
                    p += new Vector3(Mathf.Sin(t * 0.7f + ph) * 0.3f + t * 0.25f, -t * (0.9f + 0.4f * Mathf.Repeat(ph, 1f)), Mathf.Cos(t * 0.6f + ph) * 0.3f);
                    // 2 to 4 cm across, a clump of big wet flakes; 7 to 12 cm before, pale disks in front of a horse (build 3769)
                    half = 0.011f + 0.008f * Mathf.Repeat(ph * 7.3f, 1f);
                    c = Flake;
                }
                Vector3 w = origin + new Vector3(Wrap(p.x - origin.x, Box.x), Wrap(p.y - origin.y, Box.y), Wrap(p.z - origin.z, Box.z));
                if (!on) half = 0f;
                else if (!leaf) half = Mathf.Max(half, (wet ? 0.0009f : 0.0016f) * (w - eye.position).magnitude);   // a far flake or drop still covers a dot of the picture
                // fade out near the box's edges, so the wrap-around never pops
                Vector3 local = w - center;
                float edge = Mathf.Clamp01(Mathf.Min(Box.x * 0.5f - Mathf.Abs(local.x), Box.z * 0.5f - Mathf.Abs(local.z), Box.y * 0.5f - Mathf.Abs(local.y)) / 2f);
                edge *= Mathf.Clamp01(((w - eye.position).magnitude - 1.2f) / 1.5f);   // none right at the lens, where one flake would fill the screen
                // A leaf was a soft colored spot and showed near the lens, beside the player's head, as a glowing yellow disk
                // (user, Dec 31, 2026: "it is a leaf"). It has a leaf's shape now, and still falls only beyond the player,
                // more than 4.5 m from the camera.
                if (leaf) edge *= Mathf.Clamp01(((w - eye.position).magnitude - 4.5f) / 2f);
                c.a = (byte)(c.a * edge);
                Vector3 r = right * half, u = up * half;
                if (wet && !leaf)
                {
                    // a streak along the fall, turned to face the eye: a hair thick (2.4 cm before, white slivers like darts in build 3769)
                    Vector3 fall = new Vector3(0.12f, -1f, 0.04f).normalized;
                    Vector3 side = Vector3.Cross(fall, w - eye.position);
                    r = side.sqrMagnitude > 1e-6f ? side.normalized * half : right * half;
                    u = fall * (on ? 0.19f + 0.12f * Mathf.Repeat(ph * 3.1f, 1f) : 0f);
                }
                if (leaf)
                {
                    // A leaf tumbles as it falls: it has its own tilt in the air and does not turn to face the eye.
                    var turn = Quaternion.Euler(50f * Mathf.Sin(t * 1.7f + ph), t * 70f + ph * 57f, 60f * Mathf.Sin(t * 2.1f + ph * 1.3f));
                    r = turn * Vector3.right * half;
                    u = turn * Vector3.forward * half;
                }
                verts[i * 4] = w - r - u; verts[i * 4 + 1] = w + r - u;
                verts[i * 4 + 2] = w + r + u; verts[i * 4 + 3] = w - r + u;
                cols[i * 4] = c; cols[i * 4 + 1] = c; cols[i * 4 + 2] = c; cols[i * 4 + 3] = c;
            }
            mesh.vertices = verts;
            mesh.colors32 = cols;
        }

        static SeasonFall preview;

        /// <summary>For the CI stills (edit mode, no LateUpdate): show the season's falling snow or leaves around this
        /// camera, or hide them. Uses its own throwaway object, so nothing is added to the scene that gets built.</summary>
        public static void Preview(Camera cam, Seasons.Season s)
        {
            bool show = cam != null;
            if (!show)
            {
                if (preview != null) { DestroyImmediate(preview.go); DestroyImmediate(preview.gameObject); preview = null; }
                return;
            }
            if (preview == null)
            {
                var holder = new GameObject("Season fall preview") { hideFlags = HideFlags.DontSave };
                preview = holder.AddComponent<SeasonFall>();
                preview.Start();
                if (preview.mesh == null) return;
            }
            preview.go.SetActive(true);
            preview.Fill(cam.transform, 3f, s == Seasons.Season.Winter ? 1f : 0f, s == Seasons.Season.Fall ? 1f : 0f,
                s == Seasons.Season.Spring ? 0.9f : 0f);   // the spring stills show a shower; summer shows nothing
        }

        static float Wrap(float v, float size) => v - Mathf.Floor(v / size) * size;
    }
}
