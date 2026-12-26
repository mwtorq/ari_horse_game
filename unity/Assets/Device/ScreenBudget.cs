using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;

namespace DeviceFit
{
    /// <summary>
    /// Keeps the frame buffers inside what the device can hold, on iPhone, iPad and Android alike. An iPad screen has up to twice the pixels of
    /// an iPhone, and at full resolution with 4x MSAA and HDR the frame buffers alone can pass an older
    /// iPad's memory limit at launch. Large screens render at a scale that keeps about an iPhone's pixel
    /// count (then are upscaled), iPads use 2x MSAA, and devices with 3 GB or less use no MSAA.
    /// </summary>
    public static class ScreenBudget
    {
        const float PixelBudget = 3.0e6f;   // about an iPhone Pro Max screen

        /// <summary>An iPad, or an Android tablet (a screen of 7 inches or more across the corners; B660).</summary>
        public static bool IsTablet
        {
            get
            {
                if (SystemInfo.deviceModel != null && SystemInfo.deviceModel.StartsWith("iPad")) return true;
                if (Application.platform != RuntimePlatform.Android || GameScreen.dpi < 50f) return false;
                float w = GameScreen.width / GameScreen.dpi, h = GameScreen.height / GameScreen.dpi;
                return Mathf.Sqrt(w * w + h * h) >= 7f;
            }
        }

        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Apply()
        {
            var urp = GraphicsSettings.currentRenderPipeline as UniversalRenderPipelineAsset;
            if (urp == null || Application.isEditor) return;
            if (PcPlay.PcInput.On) { PcPlay.PcGraphics.Apply(); return; }      // a PC has its own settings (B1701)
            float px = (float)GameScreen.width * GameScreen.height;
            bool ipad = IsTablet;
            bool small = SystemInfo.systemMemorySize > 0 && SystemInfo.systemMemorySize <= 3200;
            if (px > PixelBudget) urp.renderScale = Mathf.Clamp(Mathf.Sqrt(PixelBudget / px), 0.6f, 1f);
            if (small) urp.renderScale = Mathf.Min(urp.renderScale, 0.8f);
            if (small) urp.msaaSampleCount = 1;
            else if (ipad || px > PixelBudget) urp.msaaSampleCount = Mathf.Min(urp.msaaSampleCount, 2);
            Debug.Log("[Device] " + SystemInfo.deviceModel + " " + GameScreen.width + "x" + GameScreen.height + ", " +
                      SystemInfo.systemMemorySize + " MB: render scale " + urp.renderScale.ToString("0.00") + ", MSAA " + urp.msaaSampleCount);
        }
    }
}
