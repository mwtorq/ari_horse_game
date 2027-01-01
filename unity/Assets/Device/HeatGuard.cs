using System;
using System.Runtime.InteropServices;
using Unity.Profiling;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;

namespace DeviceFit
{
    /// <summary>
    /// Keeps the phone cool (B1728; user, Dec 26, 2026: "Iphone getting hot - address"), on iPhone, iPad and Android alike.
    /// Until now the game drew 60 pictures a second for as long as it ran, whatever the phone felt like. Now it draws 60
    /// only while the device is cool and keeps up with it, and 30 when it warms up, when it can't hold 60 (a phone
    /// running flat out is the one that gets hot, and an even 30 looks steadier than an uneven 45), in Low Power
    /// Mode, and while the menu or the map covers the world. As soon as the device is warm it also goes to the whole
    /// Cooler setting by itself (user, Dec 28, 2026: "Go to cooler as soon as categorized as warm - and of course if
    /// hot"): fewer pixels, nearer shadows, simpler edges and far buildings. It gives the full picture back once the
    /// device has cooled.
    /// A PC has its own frame limit (PcPlay.PcGraphics).
    /// </summary>
    public class HeatGuard : MonoBehaviour
    {
#if UNITY_IOS && !UNITY_EDITOR
        [DllImport("__Internal")] static extern int AHC_ThermalState();
        [DllImport("__Internal")] static extern int AHC_LowPower();
#elif UNITY_ANDROID && !UNITY_EDITOR
        // Android's own thermal service, from the system library (Android 11 and later; older ones have no reading).
        [DllImport("android")] static extern IntPtr AThermal_acquireManager();
        [DllImport("android")] static extern int AThermal_getCurrentThermalStatus(IntPtr manager);
        static IntPtr thermal;
#endif

        // ------------------------------------------------------------------ the player's choice (B1730)

        public static readonly string[] Modes = { "Auto", "Cooler", "Smooth" };
        const string ModeKey = "frames_mode_v1";
        static int mode = -1;

        /// <summary>0 Auto, 1 Cooler (always 30 pictures a second and a lighter picture), 2 Smooth (60 until the device is warm, even
        /// when it can't hold 60). A warm device is on Cooler whatever is chosen.</summary>
        public static int Mode
        {
            get { if (mode < 0) mode = Mathf.Clamp(PlayerPrefs.GetInt(ModeKey, 0), 0, Modes.Length - 1); return mode; }
            set
            {
                mode = (value % Modes.Length + Modes.Length) % Modes.Length;
                PlayerPrefs.SetInt(ModeKey, mode);
                if (instance != null) { instance.steadyUntil = 0f; instance.hold = FirstHold; instance.nextLook = 0f; }
                // Choosing a setting is also a fresh try at the full picture: the remembered draw-less step is dropped,
                // and comes back within seconds if the device still needs it.
                if (Strain > 0 || relapsed) { Strain = 0; relapsed = false; gaveBackFrom = 0; KeepStrain(); }
            }
        }

        // ------------------------------------------------------------------ rules, with no Unity state in them

        /// <summary>Frames a second for a heat (0 cool to 3 critical) and a choice.</summary>
        public static int FramesFor(int heat, int choice, bool lowPower, bool covered, bool strained)
        {
            if (choice == 1 || lowPower || covered || heat >= 1) return 30;
            return choice != 2 && strained ? 30 : 60;
        }

        /// <summary>The share of the usual picture size (each way) that is drawn at a step (see Step).</summary>
        public static float SizeFor(int heat) => heat >= 4 ? 0.55f : heat >= 3 ? 0.7f : heat == 2 ? 0.85f : 1f;

        /// <summary>The share of the usual shadow distance at a step.</summary>
        public static float ShadowFor(int heat) => heat >= 3 ? 0.4f : heat == 2 ? 0.65f : 1f;

        /// <summary>The picture is drawn lighter: the player chose Cooler, or the device is warm or hotter. Far buildings turn into
        /// simple shapes sooner (Ranch.RanchMemory), edges are smoothed the cheap way, and the size and shadows below apply.</summary>
        public static bool Lighter => Mode == 1 || Heat >= 1 || Strain > 0;      // a device too slow for its pictures gets Cooler too (B2036)

        /// <summary>The step for the picture: 0 full, 2 Cooler (chosen, or a warm or hot device), 3 a very hot device.</summary>
        static int Step => Strain >= 3 ? 4 : Lighter ? Mathf.Max(2 + (Strain > 0 ? 1 : 0), Heat) : 0;

        /// <summary>The game can't keep even 20 of its 30 pictures a second (B1974; user, Dec 30, 2026: "Can't realistically go
        /// down to 5f/sec", "Makes the game difficult to play"; Dec 31: "Android back down to 8f/sec and lagging"): 0 no, 1
        /// after ten such seconds under 24, 2 and then 3 after ten more each. Each step draws less still: the whole Cooler
        /// setting (Lighter) and the very hot device's picture size, one sample a pixel for edges, nearer details on every model
        /// that has them (LOD bias 70%, 50%, 35%), small things and real buildings only so near (Squeeze, read by
        /// Ranch.RanchMemory), no shadows from step 2, and at step 3 a 55% picture. While any step is on the game stays at 30
        /// and makes no tries at 60. It steps back after five good minutes, but not again once a step given back was needed
        /// again (B2036).</summary>
        public static int Strain { get; private set; }
        public static float Squeeze => Strain >= 3 ? 0.4f : Strain == 2 ? 0.5f : Strain == 1 ? 0.7f : 1f;
        const int MostStrain = 3;
        // A step given back that had to be taken again is kept for the rest of the play (B2036; user, Jan 1, 2027: "Android
        // 3736 is unplayable because frames/sec is unstable and keeps going low - 13 or less even when cool"): five good
        // minutes, the full picture back, slow again, over and over, was the unsteady pace.
        static bool relapsed;
        static int gaveBackFrom;
        const float TooSlow = 24f, GoodAgain = 28f, VerySlow = 15f;

        // ------------------------------------------------------------------ running

        const float LookEvery = 2f;          // seconds between readings
        const float FirstCool = 90f;         // a device must stay cooler this long before the picture steps back up
        const float LongestCool = 600f;      // half as long again after each new warm spell, so the pace does not seesaw
        const float FirstHold = 120f;        // how long a device that could not hold 60 stays at 30 before it tries again
        const float LongestHold = 1800f;     // each failed try doubles the wait, so the pace does not seesaw

        static HeatGuard instance;
        /// <summary>What the device says now, -1 when it says nothing; and the heat the game is drawing for.</summary>
        public static int Reading { get; private set; } = -1;
        public static int Heat { get; private set; }
        static bool lowPower;
        static float shownFps;

        float nextLook, coolerSince = -1f, coolFor = FirstCool;
        float steadyUntil, hold = FirstHold;
        float windowTime, paceFrom;
        int windowFrames, slowWindows, goodWindows, poorWindows, calmWindows;
        int coveredFrames;
        float sizeNow = 1f, shadowFull = -1f, lodNow = 1f;

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]
        static void Begin()
        {
            if (instance != null || Application.isEditor || PcPlay.PcInput.On) return;
            var go = new GameObject("Heat guard");
            DontDestroyOnLoad(go);
            instance = go.AddComponent<HeatGuard>();
            // The physics step, 50 times a second as Unity comes, ran up to twice for every picture at 30 a second (2.4 ms of each
            // on a phone, B2042). Nothing in the game is thrown or falls by it: people, horses and cars are moved by their own
            // scripts, and only what the walls and the ground are is looked up. Once a picture is enough.
            Time.fixedDeltaTime = 1f / 30f;
            try { Strain = Mathf.Clamp(PlayerPrefs.GetInt(StrainKey, 0), 0, MostStrain); } catch (Exception) { }
            if (Strain > 0) Debug.Log($"[Heat] this device needed step {Strain} last time: starting there");
        }

        void Update()
        {
            bool covered = Ranch.RanchHud.PageCovers || Ranch.RanchMap.IsOpen;
            FrameParts.Covered(covered);
            CountFrames(Time.unscaledDeltaTime, covered);
            DeviceFit.ScreenBudget.Refit();      // a window made bigger or smaller (B1798)
            if (Time.unscaledTime >= nextLook)
            {
                nextLook = Time.unscaledTime + LookEvery;
                Read();
                Settle(Mathf.Max(0, Reading));
                if (!FirstLook.Switched) FitPicture();      // the other look is being drawn behind the loading card (B2042)
            }
            int frames = FramesFor(Heat, Mode, lowPower, covered, Time.unscaledTime < steadyUntil || Strain > 0);      // no tries at 60 while too slow
            if (Application.targetFrameRate != frames)
            {
                Application.targetFrameRate = frames;
                windowTime = 0f; windowFrames = 0; slowWindows = 0; goodWindows = 0;      // the change itself is not a slow spell
            }
        }

        // Up at once, down only after a while cooler, one step at a time.
        void Settle(int now)
        {
            if (now >= Heat)
            {
                if (now > Heat)
                {
                    Debug.Log($"[Heat] device says {now}: drawing less");
                    if (Heat == 0) coolFor = Mathf.Min(coolFor * 1.5f, LongestCool);
                }
                Heat = now; coolerSince = -1f;
                return;
            }
            if (coolerSince < 0f) { coolerSince = Time.unscaledTime; return; }
            if (Time.unscaledTime - coolerSince < coolFor) return;
            Heat--; coolerSince = -1f;
            Debug.Log($"[Heat] cooler: back to step {Heat}");
        }

        // Ten seconds at a time. A loading hitch (a frame over a quarter of a second) does not count.
        // At 30 a second a window counts toward Strain unless a page covered most of it: a single glance at the menu
        // or a loading card must not hide a whole slow spell (build 3728 sat at 8 a second with Strain never switched on).
        void CountFrames(float dt, bool covered)
        {
            // The loading card and the first seconds after it: the place is still coming in, which is not the device's pace (B2042).
            if (Ranch.LoadCard.Up) paceFrom = Time.unscaledTime + 8f;
            if (Time.unscaledTime < paceFrom) { windowTime = 0f; windowFrames = 0; coveredFrames = 0; return; }
            if (dt <= 0f || dt > 0.4f) return;       // a stall (a place loading, a cleanup) is not a pace; the steadiest slow phone seen drew 5 a second
            windowTime += dt; windowFrames++;
            if (covered) coveredFrames++;
            if (windowTime < 10f) return;
            shownFps = windowFrames / windowTime;
            bool open = coveredFrames * 2 < windowFrames;
            windowTime = 0f; windowFrames = 0; coveredFrames = 0;
            if (Application.targetFrameRate != 60)
            {
                if (open) Strained(shownFps);
                return;
            }
            // Far too slow for 60 (under 24): an even 30 and the first draw-less step at once, not after two more windows.
            if (open && shownFps < TooSlow)
            {
                slowWindows = 0; goodWindows = 0;
                steadyUntil = Time.unscaledTime + hold;
                hold = Mathf.Min(hold * 2f, LongestHold);
                Strained(shownFps);
                return;
            }
            if (shownFps < 52f) { slowWindows++; goodWindows = 0; }
            else { slowWindows = 0; if (++goodWindows >= 30) hold = FirstHold; }          // five good minutes
            if (slowWindows < 2) return;
            slowWindows = 0;
            steadyUntil = Time.unscaledTime + hold;
            Debug.Log($"[Heat] {shownFps:0} of 60 frames a second: an even 30 for {hold:0} s");
            hold = Mathf.Min(hold * 2f, LongestHold);
        }

        // At 30 a second: two windows in a row under 20 draw less; thirty good ones in a row give a step back.
        void Strained(float fps)
        {
            if (fps < TooSlow)
            {
                calmWindows = 0;
                if (++poorWindows < 1 || Strain >= MostStrain) return;
                poorWindows = 0;
                // Under 15 a second one step is not enough to reach 24, so two are taken at once: ten more slow seconds saved.
                Strain = Mathf.Min(MostStrain, Strain + (fps < VerySlow ? 2 : 1));
                if (gaveBackFrom > 0 && Strain >= gaveBackFrom) relapsed = true;
                nextLook = 0f;
                KeepStrain();
                Debug.Log($"[Heat] {fps:0} of {Application.targetFrameRate} frames a second: drawing less, step {Strain}");
            }
            else
            {
                poorWindows = 0;
                if (fps < GoodAgain || Strain == 0 || relapsed || ++calmWindows < 30) return;
                calmWindows = 0;
                gaveBackFrom = Strain;
                Strain--;
                nextLook = 0f;
                KeepStrain();
            }
        }

        // The step a device needed is remembered for the next time the game starts (B2042): without that, a phone that
        // can't draw the full picture spent the first minute of every play at a dozen pictures a second, finding the same
        // step again. It is the device's, not the saved game's, and five good minutes still give a step back.
        const string StrainKey = "frames_strain_v1";

        static void KeepStrain()
        {
            try { PlayerPrefs.SetInt(StrainKey, Strain); PlayerPrefs.Save(); }
            catch (Exception) { }
        }

        /// <summary>Picture size and shadow distance for the heat. Works beside RanchMemory, which cuts both on its own
        /// when memory runs out: the size changes by the step only, and shadows it switched off stay off.</summary>
        void FitPicture()
        {
            var urp = GraphicsSettings.currentRenderPipeline as UniversalRenderPipelineAsset;
            if (urp == null) return;
            FitEdges(urp, Lighter);
            float size = SizeFor(Step);
            if (Mathf.Abs(size - sizeNow) > 0.001f)
            {
                urp.renderScale = Mathf.Clamp(urp.renderScale * size / sizeNow, 0.4f, 1f);
                sizeNow = size;
            }
            float lod = Strain >= 3 ? 0.35f : Strain == 2 ? 0.5f : Strain == 1 ? 0.7f : 1f;
            if (Mathf.Abs(lod - lodNow) > 0.001f)
            {
                QualitySettings.lodBias = Mathf.Max(0.1f, QualitySettings.lodBias * lod / lodNow);
                lodNow = lod;
            }
            FitTrees(Strain >= 3 ? 0.55f : Strain == 2 ? 0.7f : 1f);
            FitGround(Strain > 0 ? 2 : Lighter ? 1 : 0);
            // Ground cover is drawn to 70% of its distance on Cooler and to half from the second draw-less step (B2042).
            World.WorldGrass.SetShare(Strain >= 2 ? 0.5f : Lighter ? 0.7f : 1f);
            if (Ranch.RanchMemory.Shed >= 2) return;
            if (shadowFull < 0f) shadowFull = urp.shadowDistance;
            float shadow = Strain >= 2 ? 0f : shadowFull * ShadowFor(Mathf.Min(Step, 3));
            if (Mathf.Abs(urp.shadowDistance - shadow) > 0.1f) urp.shadowDistance = shadow;
        }

        // Trees on the land are drawn nearer at the second and third steps (B2042): to 70% and 55% of their distance.
        // Each piece of land is scaled by the share it has not had yet, so land that streams in later gets it too, and the
        // limits other parts of the game set (small devices, a memory squeeze) keep their say. Undone the same way.
        readonly System.Collections.Generic.Dictionary<Terrain, float> treeShare = new System.Collections.Generic.Dictionary<Terrain, float>();

        void FitTrees(float share)
        {
            if (share >= 1f && treeShare.Count == 0) return;
            foreach (var t in Terrain.activeTerrains)
            {
                if (t == null) continue;
                if (!treeShare.TryGetValue(t, out float had)) had = 1f;
                if (Mathf.Abs(had - share) < 0.001f) continue;
                t.treeDistance = t.treeDistance * share / had;
                if (share >= 1f) treeShare.Remove(t); else treeShare[t] = share;
            }
            // Land that is switched off just now keeps its note and is put right when it is back; land that is gone is forgotten.
            if (share >= 1f && treeShare.Count > 0)
            {
                gone.Clear();
                foreach (var kv in treeShare) if (kv.Key == null) gone.Add(kv.Key);
                foreach (var t in gone) treeShare.Remove(t);
            }
        }
        // The ground is painted from up to eight layers, four to a pass, so most of the land near you is drawn two or three
        // times over, and once more for its shadow (B2042). On Cooler the layers stop at 110 m (220 before) and the plain far
        // ground takes over there, and the land casts no shadow (hills, not trees or buildings). From the first draw-less step
        // the layers stop where a 3 GB device's do (Ranch.RanchBootstrap.FarGround) and hills have fewer corners. 3 GB
        // devices have all this from the start, and a memory squeeze sets its own, so both are left alone.
        struct Ground { public float layers, error; public ShadowCastingMode shadow; }
        readonly System.Collections.Generic.Dictionary<Terrain, Ground> groundFull = new System.Collections.Generic.Dictionary<Terrain, Ground>();

        void FitGround(int step)
        {
            if (Ranch.RanchMemory.Tiny) return;
            if (Ranch.RanchMemory.Shed >= 2) { groundFull.Clear(); return; }
            if (step == 0)
            {
                foreach (var kv in groundFull)
                    if (kv.Key != null) { kv.Key.basemapDistance = kv.Value.layers; kv.Key.heightmapPixelError = kv.Value.error; kv.Key.shadowCastingMode = kv.Value.shadow; }
                groundFull.Clear();
                return;
            }
            foreach (var t in Terrain.activeTerrains)
            {
                if (t == null) continue;
                if (!groundFull.TryGetValue(t, out var full))
                    groundFull[t] = full = new Ground { layers = t.basemapDistance, error = t.heightmapPixelError, shadow = t.shadowCastingMode };
                float far = Ranch.RanchBootstrap.FarGround(t);
                float layers = Mathf.Min(full.layers, step >= 2 ? far : Mathf.Max(110f, far));
                float error = step >= 2 ? Mathf.Max(full.error, 10f) : full.error;
                if (Mathf.Abs(t.basemapDistance - layers) > 0.1f) t.basemapDistance = layers;
                if (Mathf.Abs(t.heightmapPixelError - error) > 0.1f) t.heightmapPixelError = error;
                if (t.shadowCastingMode != ShadowCastingMode.Off) t.shadowCastingMode = ShadowCastingMode.Off;
            }
        }

        readonly System.Collections.Generic.List<Terrain> gone = new System.Collections.Generic.List<Terrain>();

        /// <summary>Puts the full picture back before the start-up fit of a freshly loaded world (Ranch.RanchBootstrap), which
        /// sets the size and samples itself. The next look applies the heat's share to what it chose.</summary>
        public static void Restore()
        {
            var g = instance;
            var urp = GraphicsSettings.currentRenderPipeline as UniversalRenderPipelineAsset;
            if (g == null || urp == null) return;
            if (g.sizeNow < 1f) urp.renderScale = Mathf.Clamp(urp.renderScale / g.sizeNow, 0.4f, 1f);
            if (g.shadowFull >= 0f && Ranch.RanchMemory.Shed < 2) urp.shadowDistance = g.shadowFull;
            if (g.samplesFull > 0 && Ranch.RanchMemory.Shed < 2) urp.msaaSampleCount = g.samplesFull;
            if (g.lodNow < 1f) QualitySettings.lodBias /= g.lodNow;
            g.lodNow = 1f;
            g.FitTrees(1f);
            World.WorldGrass.SetShare(1f);
            g.FitGround(0);
            g.PutShadowMapBack(urp);
            g.FitGlow(false);
            g.sizeNow = 1f; g.shadowFull = -1f; g.samplesFull = 0; g.edgeCam = null; g.nextLook = 0f;
        }

        // Edges were smoothed twice at full quality, four samples a pixel and then SMAA. Lighter: two samples and FXAA.
        int samplesFull;
        Camera edgeCam;
        AntialiasingMode edgesFull;

        // Full and Cooler need different programs on the graphics chip for nearly everything in view (samples a pixel, kind of
        // shadow), so going over from one to the other in play stood the game still while they were built. FirstLook draws
        // the one not in use once behind the loading card (B2042). A device kept on Cooler never goes back to full, so it has none.
        internal static bool HasOtherLook => instance != null && Mode != 1 && Strain == 0 && !Ranch.RanchMemory.Tiny && Ranch.RanchMemory.Shed < 2;

        internal static void DrawOtherLook()
        {
            var urp = GraphicsSettings.currentRenderPipeline as UniversalRenderPipelineAsset;
            if (instance != null && urp != null) instance.FitEdges(urp, !Lighter);
        }

        internal static void DrawOwnLook() { if (instance != null) instance.FitPicture(); }

        void FitEdges(UniversalRenderPipelineAsset urp, bool light)
        {
            if (Ranch.RanchMemory.Shed < 2)
            {
                if (samplesFull == 0) samplesFull = Mathf.Max(1, urp.msaaSampleCount);
                int samples = Strain > 0 ? 1 : light ? Mathf.Min(2, samplesFull) : samplesFull;
                if (urp.msaaSampleCount != samples) urp.msaaSampleCount = samples;
            }
            FitShadowMap(urp, light);
            FitGlow(light);
            var cam = Camera.main;
            if (cam == null) return;
            var data = cam.GetUniversalAdditionalCameraData();
            if (data == null) return;
            if (cam != edgeCam) { edgeCam = cam; edgesFull = data.antialiasing; }
            var edges = light && edgesFull != AntialiasingMode.None ? AntialiasingMode.FastApproximateAntialiasing : edgesFull;
            if (data.antialiasing != edges) data.antialiasing = edges;
        }

        // The soft glow round bright things is made from a dozen more passes over the picture at smaller sizes. It is a
        // light touch (strength 0.16), so Lighter leaves it out (B2042): a rule above the game's own, on only while Lighter.
        GameObject glowOff;

        void FitGlow(bool light)
        {
            if (glowOff == null)
            {
                if (!light) return;
                try
                {
                    var profile = ScriptableObject.CreateInstance<VolumeProfile>();
                    profile.hideFlags = HideFlags.DontSave;
                    var bloom = profile.Add<Bloom>(false);
                    bloom.intensity.Override(0f);
                    glowOff = new GameObject("No glow while cooler") { hideFlags = HideFlags.DontSave };
                    glowOff.transform.SetParent(transform, false);
                    var rule = glowOff.AddComponent<Volume>();
                    rule.isGlobal = true;
                    rule.priority = 100f;
                    rule.sharedProfile = profile;
                }
                catch (Exception e) { Debug.LogWarning("[Heat] glow stays on: " + e.Message); return; }
            }
            if (glowOff != null && glowOff.activeSelf != light) glowOff.SetActive(light);
        }

        // Lighter also makes the sun's shadows cheaper to draw (B2042): one cascade instead of two, a 1024 shadow map, hard
        // edges (no soft-shadow filtering) and at most three lamps lighting any one thing. What the device had comes back.
        int cascadesFull, mapFull, lampsFull; bool softFull, shadowSaved, mapLight;
        static readonly System.Reflection.FieldInfo SoftField = typeof(UniversalRenderPipelineAsset).GetField("m_SoftShadowsSupported",
            System.Reflection.BindingFlags.NonPublic | System.Reflection.BindingFlags.Instance);

        void FitShadowMap(UniversalRenderPipelineAsset urp, bool light)
        {
            if (Ranch.RanchMemory.Shed >= 2) return;
            if (!shadowSaved)
            {
                cascadesFull = urp.shadowCascadeCount; mapFull = urp.mainLightShadowmapResolution; lampsFull = urp.maxAdditionalLightsCount;
                softFull = SoftField != null && SoftField.GetValue(urp) is bool b && b;
                shadowSaved = true; mapLight = false;
            }
            if (light == mapLight) return;
            mapLight = light;
            urp.shadowCascadeCount = light ? 1 : cascadesFull;
            urp.mainLightShadowmapResolution = light ? Mathf.Min(1024, mapFull) : mapFull;
            urp.maxAdditionalLightsCount = light ? Mathf.Min(3, lampsFull) : lampsFull;     // three, as on 3 GB devices: with two the city's lit halls looked flat (B1038)
            if (SoftField != null) SoftField.SetValue(urp, light ? false : softFull);
        }

        void PutShadowMapBack(UniversalRenderPipelineAsset urp)
        {
            if (shadowSaved && mapLight && Ranch.RanchMemory.Shed < 2)
            {
                urp.shadowCascadeCount = cascadesFull; urp.mainLightShadowmapResolution = mapFull; urp.maxAdditionalLightsCount = lampsFull;
                if (SoftField != null) SoftField.SetValue(urp, softFull);
            }
            shadowSaved = false; mapLight = false;
        }

        // What a picture is made of, for the Memory page: Unity's own counters.
        static ProfilerRecorder draws, triangles;

        static string Work()
        {
            try
            {
                if (!draws.Valid) draws = ProfilerRecorder.StartNew(ProfilerCategory.Render, "Draw Calls Count");
                if (!triangles.Valid) triangles = ProfilerRecorder.StartNew(ProfilerCategory.Render, "Triangles Count");
                long d = draws.LastValue, t = triangles.LastValue;
                return d > 0 && t > 0 ? $", {d} draws and {t / 1000} thousand triangles a picture" : "";
            }
            catch (Exception) { return ""; }
        }

        static bool failed;

        static void Read()
        {
            if (failed) return;
            try
            {
#if UNITY_IOS && !UNITY_EDITOR
                Reading = Mathf.Clamp(AHC_ThermalState(), 0, 3);
                lowPower = AHC_LowPower() != 0;
#elif UNITY_ANDROID && !UNITY_EDITOR
                if (thermal == IntPtr.Zero) thermal = AThermal_acquireManager();
                int s = thermal != IntPtr.Zero ? AThermal_getCurrentThermalStatus(thermal) : -1;
                Reading = s < 0 ? -1 : Mathf.Min(s, 3);          // none, light, moderate, severe and worse
#endif
            }
            catch (Exception e)
            {
                failed = true; Reading = -1;
                Debug.Log("[Heat] no reading on this device: " + e.GetType().Name);
            }
        }

        static readonly string[] Words = { "cool", "warm", "hot", "very hot" };

        /// <summary>One line for the Memory page.</summary>
        public static string Report()
        {
            string feels = Reading < 0 ? "not readable on this device" : Words[Reading];
            var urp = GraphicsSettings.currentRenderPipeline as UniversalRenderPipelineAsset;
            return $"{feels}{(Mode != 1 && Lighter ? ", on Cooler by itself" : "")}{(lowPower ? ", Low Power Mode" : "")}; {shownFps:0} of {Application.targetFrameRate} frames a second, " +
                   $"picture size {(urp != null ? urp.renderScale * 100f : 100f):0}%" + Work() +
                   (Strain > 0 ? $"; too slow, drawing less (step {Strain})" : "") + AndroidPace.Report +
                   (FrameParts.Report.Length > 0 ? "\nSlowest steps: " + FrameParts.Report : "") +
                   (FirstLook.Report.Length > 0 ? "\nDrawn ahead: " + FirstLook.Report : "") +
                   (FrameParts.Stalls.Length > 0 ? "\nDrawing stalls in play: " + FrameParts.Stalls : "") +
                   (FrameParts.Holds.Length > 0 ? "\nHeld up since the start: " + FrameParts.Holds : "") +
                   (ScriptClock.Holds.Length > 0 ? "\nScripts that held it up: " + ScriptClock.Holds : "") +
                   (ScriptClock.Report.Length > 0 ? "\nBusiest scripts: " + ScriptClock.Report : "") +
                   (ScriptClock.Use.Length > 0 ? "\nMemory used up by scripts, KB a picture: " + ScriptClock.Use : "");
        }
    }
}
