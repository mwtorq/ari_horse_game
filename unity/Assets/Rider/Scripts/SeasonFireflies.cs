using Ranch;
using UnityEngine;

namespace Rider
{
    /// <summary>
    /// Fireflies on summer evenings (B437): from sunset to near midnight, on dry summer days and late in spring, small
    /// yellow-green lights blink low over the grass around you, each on its own slow rhythm, drifting a little.
    /// They hang in a 32 m box, mostly ahead of the camera, that stays put in the world and wraps as you move (so they don't follow you),
    /// each held 0.3-1.8 m above the ground under it. One small mesh of 90 camera-facing quads drawn with the Style
    /// thread's soft-spot shader (Resources/Style/SnowPrint) at a bright color, so they glow at night. None indoors,
    /// under a roof, in the rain or under the sea. Cheap on the 3 GB iPad. Puts itself on the player beside Seasons.
    /// </summary>
    [DefaultExecutionOrder(105)]
    public class SeasonFireflies : MonoBehaviour
    {
        const int Count = 90;
        const float BoxSize = 32f;

        Mesh mesh;
        GameObject go;
        readonly Vector3[] verts = new Vector3[Count * 4];
        readonly Color32[] cols = new Color32[Count * 4];
        readonly Vector2[] seedXZ = new Vector2[Count];
        readonly float[] seedHigh = new float[Count], seedPhase = new float[Count], seedEvery = new float[Count];
        float roofCheckAt;
        bool underRoof, still;

        void Start()
        {
            var shader = Resources.Load<Shader>("Style/SnowPrint");
            if (shader == null) { enabled = false; return; }
            var r = new System.Random(4371);
            for (int i = 0; i < Count; i++)
            {
                seedXZ[i] = new Vector2((float)r.NextDouble() * BoxSize, (float)r.NextDouble() * BoxSize);
                seedHigh[i] = 0.3f + 1.5f * (float)(r.NextDouble() * r.NextDouble());   // most stay low over the grass
                seedPhase[i] = (float)r.NextDouble() * 50f;
                seedEvery[i] = 2.2f + 3f * (float)r.NextDouble();
            }
            mesh = new Mesh { name = "Season fireflies" };
            mesh.MarkDynamic();
            var uv = new Vector2[Count * 4];
            var tris = new int[Count * 6];
            for (int i = 0; i < Count; i++)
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
            go = new GameObject("Season fireflies") { hideFlags = HideFlags.DontSave };
            go.AddComponent<MeshFilter>().sharedMesh = mesh;
            var mat = new Material(shader) { name = "Season fireflies" };
            // The shader scales color by about 0.4 at night (no sun); a bright color makes up for it, so they glow.
            mat.SetColor("_Color", new Color(2.6f, 2.6f, 2.2f, 1f));
            mat.SetFloat("_Soft", 0.95f);
            var mr = go.AddComponent<MeshRenderer>();
            mr.sharedMaterial = mat;
            mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            mr.receiveShadows = false;
            go.SetActive(false);
        }

        void OnDestroy() { if (go != null) Destroy(go); }

        /// <summary>How many are out, 0 to 1: summer and the last third of spring, from sunset (about 8:45 PM) to near
        /// midnight, on a dry day.</summary>
        public static float Out(Seasons.Season s, int day, float hour)
        {
            bool warm = s == Seasons.Season.Summer ||
                        (s == Seasons.Season.Spring && (day - 1) % Seasons.DaysPerSeason >= Seasons.DaysPerSeason * 2 / 3);
            if (!warm) return 0f;
            if (s == Seasons.Season.Spring && SeasonFall.RainToday(day) * SeasonFall.Shower(day, hour) > 0.02f) return 0f;
            return Mathf.Clamp01((hour - 20.75f) / 0.6f) * Mathf.Clamp01((23.9f - hour) / 0.6f);
        }

        void LateUpdate()
        {
            if (mesh == null) return;
            var cam = Camera.main;
            var clock = RanchClock.Instance;
            float on = clock != null ? Out(Seasons.Now, clock.day, clock.hour) : 0f;
            if (cam == null || on <= 0f) { go.SetActive(false); return; }
            if (Time.time >= roofCheckAt)
            {
                roofCheckAt = Time.time + 0.5f;
                underRoof = Physics.Raycast(cam.transform.position, Vector3.up, 40f, ~0, QueryTriggerInteraction.Ignore)
                            || cam.transform.position.y < -0.5f;
            }
            if (underRoof) { go.SetActive(false); return; }
            Fill(cam.transform, Time.time, on);
            go.SetActive(true);
        }

        static float Wrap(float v, float size) => v - Mathf.Floor(v / size) * size;

        /// <summary>Builds this frame's lights around the eye. Public for the CI stills.</summary>
        public void Fill(Transform eye, float t, float on)
        {
            Vector3 e = eye.position;
            // the box sits mostly in front of the eye, where they can be seen
            Vector3 ahead = eye.forward; ahead.y = 0f;
            Vector3 c0 = e + (ahead.sqrMagnitude > 0.01f ? ahead.normalized * (BoxSize * 0.3f) : Vector3.zero);
            Vector3 right = eye.right, up = eye.up;
            var terrain = Terrain.activeTerrain;
            int shown = Mathf.RoundToInt(Count * on);
            for (int i = 0; i < Count; i++)
            {
                float ph = seedPhase[i];
                // a slow wander about its spot
                float x = seedXZ[i].x + Mathf.Sin(t * 0.21f + ph) * 1.4f, z = seedXZ[i].y + Mathf.Cos(t * 0.17f + ph * 1.3f) * 1.4f;
                Vector3 w = new Vector3(c0.x - BoxSize * 0.5f + Wrap(x - (c0.x - BoxSize * 0.5f), BoxSize), 0f,
                                        c0.z - BoxSize * 0.5f + Wrap(z - (c0.z - BoxSize * 0.5f), BoxSize));
                Terrain under = TerrainAt(w, terrain);
                bool show = i < shown && under != null;
                if (show) w.y = under.SampleHeight(w) + under.transform.position.y + seedHigh[i] + Mathf.Sin(t * 0.6f + ph) * 0.15f;
                // a blink: a soft rise and fall of about half a second, then dark until the next
                float cyc = Wrap(t + ph, seedEvery[i]);
                float glow = cyc < 0.55f ? Mathf.Sin(cyc / 0.55f * Mathf.PI) : 0f;
                if (still) glow = i % 2 == 0 ? 0.6f + 0.4f * Mathf.Repeat(ph, 1f) : 0f;   // stills: half of them lit
                float d = (w - e).magnitude;
                Vector3 lc = w - c0; float edge = BoxSize * 0.5f - Mathf.Max(Mathf.Abs(lc.x), Mathf.Abs(lc.z));
                glow *= Mathf.Clamp01((d - 3f) / 2f) * Mathf.Clamp01(edge / 4f);   // none within 3 m of the lens (a close one read as a big dim disc); fade at the box edge
                if (!show) glow = 0f;
                // a spark of 2 to 4 cm with its glow (B2342): 7 to 13 cm before, pale yellow disks over the lawn in true color
                // (build 3769). A far one still covers a dot of the picture.
                float half = glow > 0f ? Mathf.Max(0.010f + 0.011f * glow, 0.0021f * d) : 0f;
                var c = new Color32(150, 255, 40, (byte)(255f * glow));
                Vector3 r = right * half, u = up * half;
                verts[i * 4] = w - r - u; verts[i * 4 + 1] = w + r - u;
                verts[i * 4 + 2] = w + r + u; verts[i * 4 + 3] = w - r + u;
                cols[i * 4] = c; cols[i * 4 + 1] = c; cols[i * 4 + 2] = c; cols[i * 4 + 3] = c;
            }
            mesh.vertices = verts;
            mesh.colors32 = cols;
        }

        static Terrain TerrainAt(Vector3 w, Terrain first)
        {
            if (first != null && Inside(first, w)) return first;
            foreach (var t in Terrain.activeTerrains)
                if (t != null && Inside(t, w)) return t;
            return null;
        }

        static bool Inside(Terrain t, Vector3 w)
        {
            var p = t.transform.position; var s = t.terrainData != null ? t.terrainData.size : Vector3.zero;
            return w.x >= p.x && w.x <= p.x + s.x && w.z >= p.z && w.z <= p.z + s.z;
        }

        static SeasonFireflies preview;

        /// <summary>For the CI stills (edit mode): fireflies around this camera, all out, or none.</summary>
        public static void Preview(Camera cam, bool on)
        {
            if (cam == null || !on)
            {
                if (preview != null) { DestroyImmediate(preview.go); DestroyImmediate(preview.gameObject); preview = null; }
                return;
            }
            if (preview == null)
            {
                var holder = new GameObject("Season fireflies preview") { hideFlags = HideFlags.DontSave };
                preview = holder.AddComponent<SeasonFireflies>();
                preview.Start();
                if (preview.mesh == null) return;
            }
            preview.go.SetActive(true);
            preview.still = true;
            preview.Fill(cam.transform, 0.25f, 1f);
        }
    }
}
