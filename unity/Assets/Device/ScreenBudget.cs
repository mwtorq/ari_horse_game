using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;
using UnityEngine.SceneManagement;

namespace DeviceFit
{
    /// <summary>
    /// Keeps the frame buffers inside what the device can hold. An iPad screen has up to twice the pixels of
    /// an iPhone, and at full resolution with 4x MSAA and HDR the frame buffers alone can pass an older
    /// iPad's memory limit at launch. Large screens render at a scale that keeps about an iPhone's pixel
    /// count (then are upscaled), iPads use 2x MSAA, and devices with 3 GB or less use no MSAA.
    /// </summary>
    public static class ScreenBudget
    {
        const float PixelBudget = 3.0e6f;   // about an iPhone Pro Max screen
        const int SmallTextureLimit = 2;    // quarter-size textures on 3 GB devices

        /// <summary>After each scene load on a 3 GB device: keep the quarter texture limit (the ranch's own
        /// start-up sets half) and thin the terrain's grass and trees, whose patches are built in memory.</summary>
        static void LightenScene()
        {
            QualitySettings.globalTextureMipmapLimit = Mathf.Max(QualitySettings.globalTextureMipmapLimit, SmallTextureLimit);
            foreach (var t in Terrain.activeTerrains)
            {
                if (t == null) continue;
                t.detailObjectDensity = Mathf.Min(t.detailObjectDensity, 0.5f);
                t.detailObjectDistance = Mathf.Min(t.detailObjectDistance, 50f);
                t.treeDistance = Mathf.Min(t.treeDistance, 600f);
                t.basemapDistance = Mathf.Min(t.basemapDistance, 150f);
                t.heightmapPixelError = Mathf.Max(t.heightmapPixelError, 8f);
            }
            Debug.Log("[Device] 3 GB tier: textures 1/" + (1 << QualitySettings.globalTextureMipmapLimit) + ", " + Terrain.activeTerrains.Length + " terrains thinned");
        }

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Apply()
        {
            var urp = GraphicsSettings.currentRenderPipeline as UniversalRenderPipelineAsset;
            if (urp == null || Application.isEditor) return;
            float px = (float)Screen.width * Screen.height;
            bool ipad = SystemInfo.deviceModel != null && SystemInfo.deviceModel.StartsWith("iPad");
            bool small = SystemInfo.systemMemorySize > 0 && SystemInfo.systemMemorySize <= 3200;
            if (px > PixelBudget) urp.renderScale = Mathf.Clamp(Mathf.Sqrt(PixelBudget / px), 0.6f, 1f);
            if (small) urp.renderScale = Mathf.Min(urp.renderScale, 0.8f);
            if (small) urp.msaaSampleCount = 1;
            if (small)
            {
                // B233: a 9th-gen iPad (3 GB) closed after 30 s of play. Shadows, LODs and textures give way
                // on 3 GB devices so the game stays inside what iOS allows.
                urp.renderScale = Mathf.Min(urp.renderScale, 0.7f);
                urp.shadowDistance = Mathf.Min(urp.shadowDistance, 45f);
                urp.shadowCascadeCount = Mathf.Min(urp.shadowCascadeCount, 2);
                urp.mainLightShadowmapResolution = Mathf.Min(urp.mainLightShadowmapResolution, 1024);
                urp.additionalLightsShadowmapResolution = Mathf.Min(urp.additionalLightsShadowmapResolution, 512);
                QualitySettings.lodBias = Mathf.Min(QualitySettings.lodBias, 0.7f);
                QualitySettings.globalTextureMipmapLimit = Mathf.Max(QualitySettings.globalTextureMipmapLimit, SmallTextureLimit);
                SceneManager.sceneLoaded += (scene, mode) => LightenScene();
            }
            else if (ipad || px > PixelBudget) urp.msaaSampleCount = Mathf.Min(urp.msaaSampleCount, 2);
            Debug.Log("[Device] " + SystemInfo.deviceModel + " " + Screen.width + "x" + Screen.height + ", " +
                      SystemInfo.systemMemorySize + " MB: render scale " + urp.renderScale.ToString("0.00") + ", MSAA " + urp.msaaSampleCount);
        }
    }
}
