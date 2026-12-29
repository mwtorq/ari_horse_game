using System;
using Ranch;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace World
{
    /// <summary>
    /// The northern lights over Aurora Lookout (user, Dec 26, 2026, B1689: "Aurora Lookout shows Aurora Borealis on some
    /// nights - certain times"). They come out on a few nights of every game week, most in winter, for one and a
    /// half to two and a half game hours late in the evening once the sky is dark, and are always over before midnight
    /// bedtime. Which nights and when follow from the day number alone, so nothing is saved and every device agrees.
    /// They fill the northern sky for anyone at the lookout or riding within about a mile of it. Reaching the lookout in
    /// the evening tells you whether tonight is a night for them and about when.
    /// Costs one draw of a small mesh while they are out, and nothing otherwise. Puts itself in the ranch scene.
    /// </summary>
    [DefaultExecutionOrder(-50)]     // before RanchClock lights the land, so the glow is this frame's
    public class WorldAurora : MonoBehaviour
    {
        const string PlaceName = "Aurora Lookout";
        /// <summary>The lookout tower (make_world.py "aurora"), used if the map has no such place.</summary>
        public static readonly Vector2 Lookout = new Vector2(3310f, -2472f);
        const float FullWithin = 900f, GoneBeyond = 1700f;      // meters from the lookout
        const float TellWithin = 130f;
        const float FadeHours = 0.25f;                          // half a minute to come out or fade away

        /// <summary>The open snow round the lookout: no trees within 50 m of the tower, nor to the north of it out to about
        /// 125 m, where they hid the sky (and one grew up through the tower). WorldBuilder plants none there.</summary>
        public static bool InGlade(float x, float z)
        {
            float dx = x - Lookout.x, dz = z - Lookout.y;
            float ragged = 8f * Mathf.Sin(x * 0.19f + z * 0.07f) + 5f * Mathf.Sin(z * 0.31f - x * 0.11f);     // no ruler-straight edge
            float d = Mathf.Sqrt(dx * dx + dz * dz);
            return d < 50f + ragged || (d < 125f + ragged && dz > Mathf.Abs(dx) * 0.6f);
        }

        /// <summary>Nights with lights in each 7-day week: spring, summer, fall, winter.</summary>
        static readonly int[] NightsAWeek = { 2, 1, 2, 3 };
        /// <summary>The earliest hour they start, by season: once the last dusk has gone (RanchClock's day lengths).</summary>
        static readonly float[] DarkFrom = { 21.75f, 22.5f, 21.75f, 20.75f };
        const float LastEnd = 23.9f;

        static int SeasonOf(int day) => ((Mathf.Max(1, day) - 1) / RanchClock.DaysPerSeason) % 4;

        static float Roll(int a, int b)
        {
            unchecked
            {
                uint h = (uint)a * 2654435761u + (uint)b * 2246822519u + 1689u;
                h ^= h >> 15; h *= 2246822519u; h ^= h >> 13; h *= 3266489917u; h ^= h >> 16;
                return (h & 0xffffff) / 16777216f;
            }
        }

        /// <summary>Whether the lights come out on this game day's evening.</summary>
        public static bool NightOn(int day)
        {
            day = Mathf.Max(1, day);
            int week = (day - 1) / 7, mine = (day - 1) % 7;
            // Every day of the week draws a number; the lowest ones win, so each week has exactly its share.
            float roll = Roll(week, mine);
            int lower = 0;
            for (int d = 0; d < 7; d++)
            {
                float r = Roll(week, d);
                if (r < roll || (r == roll && d < mine)) lower++;
            }
            return lower < NightsAWeek[SeasonOf(day)];
        }

        /// <summary>When the lights start and end on a day's evening (only meaningful when <see cref="NightOn"/>).</summary>
        public static void Hours(int day, out float from, out float to)
        {
            float dark = DarkFrom[SeasonOf(day)];
            float length = Mathf.Lerp(1.5f, 2.5f, Roll(day, 101));
            from = Mathf.Lerp(dark, Mathf.Max(dark, LastEnd - length), Roll(day, 202));
            to = Mathf.Min(LastEnd, from + length);
        }

        /// <summary>How strongly the lights show at an hour of a day, 0 to 1.</summary>
        public static float Out(int day, float hour)
        {
            if (hour < 20f || !NightOn(day)) return 0f;
            Hours(day, out float from, out float to);
            return Mathf.SmoothStep(0f, 1f, Mathf.Clamp01((hour - from) / FadeHours)) * Mathf.SmoothStep(0f, 1f, Mathf.Clamp01((to - hour) / FadeHours));
        }

        /// <summary>1 while the sky is clear for the lights, eased in over the hour before them; 0 on other nights.
        /// Rider.SeasonFall stops snow and showers by it.</summary>
        public static float ClearSky(int day, float hour)
        {
            if (hour < 19f || !NightOn(day)) return 0f;
            Hours(day, out float from, out _);
            return Mathf.Clamp01((hour - from + 1f) / 0.75f);
        }

        /// <summary>What someone reaching the lookout in the evening is told about tonight.</summary>
        public static string Forecast(int day, float hour)
        {
            if (NightOn(day))
            {
                Hours(day, out float from, out float to);
                if (hour < from) return "Clear skies tonight. Look for the northern lights in the north about " + About(from) + ".";
                if (hour < to) return "The northern lights are out! Look up to the north.";
            }
            for (int n = 1; n <= 14; n++)
                if (NightOn(day + n))
                    return (NightOn(day) ? "The northern lights are over for tonight." : "No northern lights tonight.")
                        + " They should be back " + (n == 1 ? "tomorrow night." : "in " + n + " nights.");
            return "No northern lights tonight.";
        }

        static string About(float hour) => RanchClock.HourText(Mathf.Round(hour * 4f) / 4f);      // to the quarter hour

        // ------------------------------------------------------------------ in the game

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Boot()
        {
            SceneManager.sceneLoaded -= OnSceneLoaded;
            SceneManager.sceneLoaded += OnSceneLoaded;
        }

        static void OnSceneLoaded(Scene scene, LoadSceneMode mode)
        {
            if (FindFirstObjectByType<WorldAurora>() != null || FindFirstObjectByType<RanchPlayer>() == null) return;
            new GameObject("Northern Lights").AddComponent<WorldAurora>();
        }

        static readonly int ClockId = Shader.PropertyToID("_Clock"), StrengthId = Shader.PropertyToID("_Strength"), OutId = Shader.PropertyToID("_AuroraOut");
        static readonly Color Glow = new Color(0.015f, 0.085f, 0.050f);        // on the land under the lights

        Vector2 spot = Lookout;
        GameObject lights;
        Material mat;
        Mesh mesh;
        bool failed;
        int toldDay = -1, sawDay = -1;
        string note = "";
        float noteUntil;
        GUIStyle words;

        void Start()
        {
            var map = FindFirstObjectByType<WorldMap>(FindObjectsInactive.Include);
            if (map == null || map.places == null) return;
            foreach (var pl in map.places)
                if (pl != null && pl.name == PlaceName) { spot = new Vector2(pl.x, pl.z); break; }
        }

        void Update()
        {
            var cam = Camera.main;
            var clock = RanchClock.Instance;
            if (cam == null || clock == null) { Hide(); return; }
            Vector3 at = cam.transform.position;
            float far = (new Vector2(at.x, at.z) - spot).magnitude;
            float near = 1f - Mathf.SmoothStep(0f, 1f, Mathf.InverseLerp(FullWithin, GoneBeyond, far));
            float on = near > 0f ? Out(clock.day, clock.hour) * near : 0f;
            if (on > 0.001f) Show(on, clock.day, clock.hour); else Hide();

            if (RanchHud.StoryRunning || WorldPanels.AnyOpen) return;
            if (on > 0.3f && sawDay != clock.day)
            {
                sawDay = toldDay = clock.day;
                Say("The northern lights are out! Look up to the north.");
            }
            else if (far < TellWithin && clock.hour >= 18f && toldDay != clock.day)
            {
                toldDay = clock.day;
                Say(Forecast(clock.day, clock.hour));
            }
        }

        void OnDestroy() { Clear(); }

        /// <summary>Puts the lights in the sky. Called every frame they are out; the editor's stills call it once, then
        /// <see cref="Clear"/>.</summary>
        public void Show(float strength, int day, float hour)
        {
            if (!Build()) return;
            Hours(day, out float from, out _);
            // Moves in real seconds, whatever the day's length. Starting from each night's own offset, no two nights fold alike.
            mat.SetFloat(ClockId, (hour - from) * RanchClock.SecondsPerHour + 20f + 400f * Roll(day, 303));
            mat.SetFloat(StrengthId, strength);
            Shader.SetGlobalFloat(OutId, strength);
            RanchClock.SkyGlow = Glow * strength;
            if (!lights.activeSelf) lights.SetActive(true);
        }

        void Hide()
        {
            if (lights == null || !lights.activeSelf) return;
            lights.SetActive(false);
            Shader.SetGlobalFloat(OutId, 0f);
            RanchClock.SkyGlow = Color.black;
        }

        /// <summary>Takes the lights down and leaves nothing behind.</summary>
        public void Clear()
        {
            Hide();
            foreach (var o in new UnityEngine.Object[] { lights, mat, mesh })
                if (o != null) { if (Application.isPlaying) Destroy(o); else DestroyImmediate(o); }
            lights = null; mat = null; mesh = null;
        }

        bool Build()
        {
            if (lights != null) return true;
            if (failed) return false;
            var shader = Resources.Load<Shader>("Vista/Aurora");
            if (shader == null || !shader.isSupported)
            {
                failed = true;
                Debug.LogWarning("[World] northern lights: no shader");
                return false;
            }
            mat = new Material(shader) { name = "Northern Lights", hideFlags = HideFlags.DontSave };
            mesh = Strips();
            lights = new GameObject("Northern Lights Sky") { hideFlags = HideFlags.DontSave };
            lights.AddComponent<MeshFilter>().sharedMesh = mesh;
            var mr = lights.AddComponent<MeshRenderer>();
            mr.sharedMaterial = mat;
            mr.shadowCastingMode = UnityEngine.Rendering.ShadowCastingMode.Off;
            mr.receiveShadows = false;
            mr.lightProbeUsage = UnityEngine.Rendering.LightProbeUsage.Off;
            mr.reflectionProbeUsage = UnityEngine.Rendering.ReflectionProbeUsage.Off;
            lights.SetActive(false);
            return true;
        }

        /// <summary>Four curtains of three thin sheets each, as strips of numbers the shader folds (see Aurora.shader).</summary>
        static Mesh Strips()
        {
            const int Curtains = 4, Sheets = 3, Steps = 360;
            var at = new Vector3[Curtains * Sheets * (Steps + 1) * 2];
            var uv = new Vector2[at.Length];
            var tris = new int[Curtains * Sheets * Steps * 6];
            int v = 0, t = 0;
            for (int c = 0; c < Curtains; c++)
                for (int s = 0; s < Sheets; s++)
                    for (int i = 0; i <= Steps; i++)
                    {
                        at[v] = new Vector3(i / (float)Steps, 0f, c);
                        at[v + 1] = new Vector3(i / (float)Steps, 1f, c);
                        uv[v] = uv[v + 1] = new Vector2(s - (Sheets - 1) / 2f, 0f);
                        if (i < Steps)
                        {
                            tris[t++] = v; tris[t++] = v + 1; tris[t++] = v + 3;
                            tris[t++] = v; tris[t++] = v + 3; tris[t++] = v + 2;
                        }
                        v += 2;
                    }
            return new Mesh
            {
                name = "Northern Lights", hideFlags = HideFlags.DontSave,
                vertices = at, uv = uv, triangles = tris,
                bounds = new Bounds(Vector3.zero, Vector3.one * 40000f),     // it is all round the viewer, wherever they are
            };
        }

        void Say(string text) { note = text; noteUntil = Time.time + 7f; }

        /// <summary>Words under the clock at the top of the screen (as on the city bus).</summary>
        void OnGUI()
        {
            if (Time.time >= noteUntil || note.Length == 0) return;
            if (words == null) words = new GUIStyle(GUI.skin.label) { alignment = TextAnchor.MiddleCenter, fontStyle = FontStyle.Bold, wordWrap = true };
            words.fontSize = Mathf.Max(14, RanchHud.FontBase / 30);
            var text = new GUIContent(note);
            float w = Mathf.Min(GameScreen.safeArea.width * 0.7f, words.CalcSize(text).x + words.fontSize * 1.6f);
            float h = words.CalcHeight(text, w - words.fontSize) + words.fontSize * 0.5f;
            var r = new Rect(GameScreen.safeArea.x + (GameScreen.safeArea.width - w) / 2f, RanchHud.ClockRect.yMax + words.fontSize * 0.4f, w, h);
            GUI.color = Color.white;
            RanchHud.Notice(r, note, words);
        }

        /// <summary>Build check: over two game years, every week has its share of nights, and the lights come out only in
        /// the dark and are gone before midnight bedtime. Logs "[World] aurora" lines; returns the number of faults.</summary>
        public static int Check()
        {
            int bad = 0, nights = 0;
            for (int day = 1; day <= 8 * RanchClock.DaysPerSeason; day += 7)
            {
                int n = 0;
                for (int d = day; d < day + 7; d++)
                {
                    if (!NightOn(d)) continue;
                    n++; nights++;
                    Hours(d, out float from, out float to);
                    if (from >= DarkFrom[SeasonOf(d)] - 0.001f && to <= LastEnd + 0.001f && to - from >= 1.35f && Out(d, (from + to) / 2f) > 0.99f) continue;
                    bad++;
                    Debug.LogError($"[World] aurora FAIL: day {d} from {from:0.00} to {to:0.00}");
                }
                // A season is 12 days (B1895), so a week can lie in two of them; its nights then lie between the two seasons' numbers.
                int first = NightsAWeek[SeasonOf(day)], last = NightsAWeek[SeasonOf(day + 6)];
                if (n >= Mathf.Min(first, last) && n <= Mathf.Max(first, last)) continue;
                bad++;
                Debug.LogError($"[World] aurora FAIL: {n} nights in the week of day {day}");
            }
            Debug.Log($"[World] aurora: {nights} nights in two years, {bad} wrong; day 1 says: {Forecast(1, 18f)}");
            return bad;
        }
    }
}
