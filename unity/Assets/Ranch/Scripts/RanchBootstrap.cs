using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;

namespace Ranch
{
    /// <summary>
    /// Start-up settings. Also fits the game's memory load to the device: an iPad draws far more pixels than a
    /// phone (up to 5.6 million against 3 million) and many iPads have less memory, so a build that starts on
    /// an iPhone can be closed by iOS at launch on an iPad. Large screens render at a reduced scale, and
    /// devices with little memory also load textures at half size.
    /// </summary>
    public class RanchBootstrap : MonoBehaviour
    {
        const int LowMemoryMb = 4500;          // 3 GB and 4 GB devices
        const float PixelBudget = 3.1e6f;      // an iPhone Pro Max at full size; larger screens scale down to this
        const float LowPixelBudget = 2.2e6f;

        const int TinyMemoryMb = 3200;         // 3 GB devices (9th-gen iPad reports 2939 MB): iOS closed the game in play (B233)
        const float TinyPixelBudget = 1.5e6f;

        static bool LowMemory => SystemInfo.systemMemorySize > 0 && SystemInfo.systemMemorySize <= LowMemoryMb;
        static bool TinyMemory => SystemInfo.systemMemorySize > 0 && SystemInfo.systemMemorySize <= TinyMemoryMb;

        // Runs before the first scene (and its textures) load, so the smaller textures are what gets loaded.
        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSplashScreen)]
        static void FitTextures()
        {
            try
            {
                // Texture streaming (B807): near the camera a texture loads one step sharper than before on 3 and 4 GB
                // devices, far ones never blurrier than before (at most one step under the limit), all inside a budget.
                // The memory freed by B800-B803 pays for it. RanchMemory lowers the budget if memory runs short.
                if (LowMemory) QualitySettings.globalTextureMipmapLimit = TinyMemory ? 1 : 0;
                QualitySettings.streamingMipmapsActive = true;
                QualitySettings.streamingMipmapsAddAllCameras = true;
                QualitySettings.streamingMipmapsMemoryBudget = TinyMemory ? 96f : LowMemory ? 200f : 512f;
                QualitySettings.streamingMipmapsMaxLevelReduction = LowMemory ? 1 : 2;
                Debug.Log($"[Ranch] device memory {SystemInfo.systemMemorySize} MB, texture limit {QualitySettings.globalTextureMipmapLimit}, " +
                          $"streaming budget {QualitySettings.streamingMipmapsMemoryBudget} MB");
            }
            catch (System.Exception e) { Debug.LogWarning("[Ranch] texture fit skipped: " + e.Message); }
        }

        void Awake()
        {
            if (PcPlay.PcInput.On) { PcPlay.PcGraphics.Apply(); return; }        // a PC has its own settings (B1701)
            Application.targetFrameRate = DeviceFit.HeatGuard.Mode == 1 ? 30 : 60;      // DeviceFit.HeatGuard takes it from here (B1728)
            QualitySettings.vSyncCount = 0;
            DeviceFit.HeatGuard.Restore();           // full sizes first, so the fit below starts from them
            FitRendering();
            if (TinyMemory) { FitTiny(); FitWorldGrass(); }
        }

        /// <summary>
        /// 3 GB devices: the world grows grass on each terrain tile the rider nears (World.WorldGrass). That grass is
        /// switched off there until the world releases it behind the rider (B233). By reflection,
        /// because the world is another part of the game; it reads these fields when it grows a tile.
        /// </summary>
        static void FitWorldGrass()
        {
            try
            {
                var type = System.Type.GetType("World.WorldGrass, Assembly-CSharp");
                if (type == null) return;
                foreach (var g in FindObjectsByType(type, FindObjectsInactive.Include, FindObjectsSortMode.None))
                {
                    // No world grass at all for now: it is grown per tile and never released, and the 9th-gen
                    // iPad was closed by iOS on the ride to town. The ranch's own grass stays.
                    type.GetField("prototypes")?.SetValue(g, new GameObject[0]);
                    type.GetField("detailRes")?.SetValue(g, 256);
                    type.GetField("drawDistance")?.SetValue(g, 45f);
                    type.GetField("reach")?.SetValue(g, 70f);
                }
            }
            catch (System.Exception e) { Debug.LogWarning("[Ranch] world grass fit skipped: " + e.Message); }
        }

        void Start()
        {
            // Terrains made by other parts of the game exist by now.
            if (PcPlay.PcInput.On) return;
            if (TinyMemory) FitTerrains();
            if (TinyMemory) FitCamera();
        }

        /// <summary>3 GB devices: the cheap edge smoothing, which needs none of the extra full-screen images.</summary>
        static void FitCamera()
        {
            try
            {
                foreach (var cam in Camera.allCameras)
                {
                    var data = cam.GetUniversalAdditionalCameraData();
                    if (data != null && data.antialiasing != AntialiasingMode.None)
                        data.antialiasing = AntialiasingMode.FastApproximateAntialiasing;
                }
            }
            catch (System.Exception e) { Debug.LogWarning("[Ranch] camera fit skipped: " + e.Message); }
        }

        /// <summary>3 GB devices: lighter shadows, no HDR targets, fewer distant details.</summary>
        static void FitTiny()
        {
            try
            {
                QualitySettings.lodBias = Mathf.Min(QualitySettings.lodBias, 0.7f);
                QualitySettings.skinWeights = SkinWeights.TwoBones;
                var urp = GraphicsSettings.currentRenderPipeline as UniversalRenderPipelineAsset;
                if (urp != null)
                {
                    urp.supportsHDR = false;
                    urp.maxAdditionalLightsCount = Mathf.Min(urp.maxAdditionalLightsCount, 3);   // lamps per object (B790; 3 for lit halls, B1038)
                    urp.shadowDistance = Mathf.Min(urp.shadowDistance, 45f);
                    urp.shadowCascadeCount = 1;
                    urp.mainLightShadowmapResolution = 1024;
                    urp.msaaSampleCount = 1;
                    // No lamp shadows here: the city halls' one soft-shadow lamp (B1038) needs a 2 MB shadow atlas
                    // that 3 GB devices never make (memory thread, B809). The flag has no public setter.
                    var f = typeof(UniversalRenderPipelineAsset).GetField("m_AdditionalLightShadowsSupported",
                        System.Reflection.BindingFlags.NonPublic | System.Reflection.BindingFlags.Instance);
                    if (f != null) f.SetValue(urp, false);
                    else Debug.LogWarning("[Ranch] could not switch lamp shadows off on this 3 GB device");
                }
                Debug.Log("[Ranch] 3 GB device: quarter-size textures, 1024 shadows, no HDR");
            }
            catch (System.Exception e) { Debug.LogWarning("[Ranch] small-memory fit skipped: " + e.Message); }
        }

        static void FitTerrains()
        {
            try
            {
                foreach (var t in Terrain.activeTerrains) FitTerrain(t);
            }
            catch (System.Exception e) { Debug.LogWarning("[Ranch] terrain fit skipped: " + e.Message); }
        }

        /// <summary>Where a small device starts to draw ground the simpler, far-away way, in meters. The outermost land pieces
        /// keep full ground further out, because the mountains on them are only ever seen from beside them and lost
        /// their rock layers at 60 m (B1553). It costs drawing time there, not memory.</summary>
        public static float FarGround(Terrain t)
        {
            if (t == null || t.terrainData == null) return 60f;
            Vector3 a = t.transform.position, b = a + t.terrainData.size;
            const float rim = 4400f;            // the world ends 4,500 m out
            return a.x < -rim || a.z < -rim || b.x > rim || b.z > rim ? 160f : 60f;
        }

        /// <summary>The small-device terrain caps, also given to land pieces that stream in later.</summary>
        internal static void FitTerrain(Terrain t)
        {
            if (t == null) return;
            t.heightmapPixelError = Mathf.Max(t.heightmapPixelError, 12f);
            t.basemapDistance = Mathf.Min(t.basemapDistance, FarGround(t));
            t.detailObjectDensity = Mathf.Min(t.detailObjectDensity, 0.4f);
            t.detailObjectDistance = Mathf.Min(t.detailObjectDistance, 40f);
            t.treeDistance = Mathf.Min(t.treeDistance, 350f);
            // (no cap on full-LOD trees: past it Unity draws gray billboard slabs for URP trees, B516)
        }

        static void FitRendering()
        {
            try
            {
                var urp = GraphicsSettings.currentRenderPipeline as UniversalRenderPipelineAsset;
                if (urp == null) return;
                float pixels = Mathf.Max(1f, (float)GameScreen.width * GameScreen.height);
                float budget = TinyMemory ? TinyPixelBudget : LowMemory ? LowPixelBudget : PixelBudget;
                float scale = Mathf.Clamp(Mathf.Sqrt(budget / pixels), 0.55f, 1f);
                urp.renderScale = scale;
                DeviceFit.ScreenBudget.Fitted(budget, 0.55f);
                if (LowMemory || pixels > PixelBudget * 1.2f) urp.msaaSampleCount = 2;
                Debug.Log($"[Ranch] screen {GameScreen.width}x{GameScreen.height}, render scale {scale:0.00}, MSAA {urp.msaaSampleCount}");
            }
            catch (System.Exception e) { Debug.LogWarning("[Ranch] render fit skipped: " + e.Message); }
        }
    }
}
