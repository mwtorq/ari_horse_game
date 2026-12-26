using System;
using System.Runtime.InteropServices;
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
    /// Mode, and while the menu or the map covers the world. Only a device that is already hot also draws fewer
    /// pixels and nearer shadows. It gives the full picture back once the device has cooled.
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

        /// <summary>0 Auto, 1 Cooler (always 30 pictures a second), 2 Smooth (60 until the device is truly hot).</summary>
        public static int Mode
        {
            get { if (mode < 0) mode = Mathf.Clamp(PlayerPrefs.GetInt(ModeKey, 0), 0, Modes.Length - 1); return mode; }
            set
            {
                mode = (value % Modes.Length + Modes.Length) % Modes.Length;
                PlayerPrefs.SetInt(ModeKey, mode);
                if (instance != null) { instance.steadyUntil = 0f; instance.hold = FirstHold; instance.nextLook = 0f; }
            }
        }

        // ------------------------------------------------------------------ rules, with no Unity state in them

        /// <summary>Frames a second for a heat (0 cool to 3 critical) and a choice.</summary>
        public static int FramesFor(int heat, int choice, bool lowPower, bool covered, bool strained)
        {
            if (choice == 1 || lowPower || covered) return 30;
            if (choice == 2) return heat >= 2 ? 30 : 60;
            return heat >= 1 || strained ? 30 : 60;
        }

        /// <summary>The share of the usual picture size (each way) that is drawn at a heat. Cool and warm keep all of it.</summary>
        public static float SizeFor(int heat) => heat >= 3 ? 0.7f : heat == 2 ? 0.85f : 1f;

        /// <summary>The share of the usual shadow distance at a heat.</summary>
        public static float ShadowFor(int heat) => heat >= 3 ? 0.4f : heat == 2 ? 0.65f : 1f;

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
        float windowTime;
        int windowFrames, slowWindows, goodWindows;
        float sizeNow = 1f, shadowFull = -1f;

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.AfterSceneLoad)]
        static void Begin()
        {
            if (instance != null || Application.isEditor || PcPlay.PcInput.On) return;
            var go = new GameObject("Heat guard");
            DontDestroyOnLoad(go);
            instance = go.AddComponent<HeatGuard>();
        }

        void Update()
        {
            CountFrames(Time.unscaledDeltaTime);
            bool covered = Ranch.RanchHud.PageCovers || Ranch.RanchMap.IsOpen;
            if (Time.unscaledTime >= nextLook)
            {
                nextLook = Time.unscaledTime + LookEvery;
                Read();
                Settle(Mathf.Max(0, Reading));
                FitPicture();
            }
            int frames = FramesFor(Heat, Mode, lowPower, covered, Time.unscaledTime < steadyUntil);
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
        void CountFrames(float dt)
        {
            if (dt <= 0f || dt > 0.25f) return;
            windowTime += dt; windowFrames++;
            if (windowTime < 10f) return;
            shownFps = windowFrames / windowTime;
            windowTime = 0f; windowFrames = 0;
            if (Application.targetFrameRate != 60) return;
            if (shownFps < 52f) { slowWindows++; goodWindows = 0; }
            else { slowWindows = 0; if (++goodWindows >= 30) hold = FirstHold; }          // five good minutes
            if (slowWindows < 2) return;
            slowWindows = 0;
            steadyUntil = Time.unscaledTime + hold;
            Debug.Log($"[Heat] {shownFps:0} of 60 frames a second: an even 30 for {hold:0} s");
            hold = Mathf.Min(hold * 2f, LongestHold);
        }

        /// <summary>Picture size and shadow distance for the heat. Works beside RanchMemory, which cuts both on its own
        /// when memory runs out: the size changes by the step only, and shadows it switched off stay off.</summary>
        void FitPicture()
        {
            var urp = GraphicsSettings.currentRenderPipeline as UniversalRenderPipelineAsset;
            if (urp == null) return;
            float size = SizeFor(Heat);
            if (Mathf.Abs(size - sizeNow) > 0.001f)
            {
                urp.renderScale = Mathf.Clamp(urp.renderScale * size / sizeNow, 0.4f, 1f);
                sizeNow = size;
            }
            if (Ranch.RanchMemory.Shed >= 2) return;
            if (shadowFull < 0f) shadowFull = urp.shadowDistance;
            float shadow = shadowFull * ShadowFor(Heat);
            if (Mathf.Abs(urp.shadowDistance - shadow) > 0.1f) urp.shadowDistance = shadow;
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
            return $"{feels}{(lowPower ? ", Low Power Mode" : "")}; {shownFps:0} of {Application.targetFrameRate} frames a second, " +
                   $"picture size {(urp != null ? urp.renderScale * 100f : 100f):0}%";
        }
    }
}
