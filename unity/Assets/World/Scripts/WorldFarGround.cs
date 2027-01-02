using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;

namespace World
{
    /// <summary>
    /// Hands the grain picture to the shader that draws the land far off (WorldTerrainFar.shader, B1984), for every view
    /// in the game and for the build's stills, and tells the everyday sky when the device draws
    /// without HDR. Nothing to place in a scene: it runs before the first camera draws.
    /// </summary>
    public static class WorldFarGround
    {
        static readonly int Grain = Shader.PropertyToID("_WorldFarGrain"), On = Shader.PropertyToID("_WorldFarGrainOn"),
            SkyNoHDR = Shader.PropertyToID("_SkyNoHDR"), TuftDrawn = Shader.PropertyToID("_TuftDrawn"),
            Shade = Shader.PropertyToID("_WorldTreeShade"), ShadeOn = Shader.PropertyToID("_WorldTreeShadeOn");
        static Texture2D grain, shade;
        static bool missing;

#if UNITY_EDITOR
        [UnityEditor.InitializeOnLoadMethod]
#endif
        [RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
        static void Hook()
        {
            RenderPipelineManager.beginContextRendering -= Set;
            RenderPipelineManager.beginContextRendering += Set;
        }

        static void Set(ScriptableRenderContext context, System.Collections.Generic.List<Camera> cameras)
        {
            // The everyday sky (Ranch/PhotoSky.shader) rolls its brightest clouds off where colors past white are cut off.
            var pipe = GraphicsSettings.currentRenderPipeline as UniversalRenderPipelineAsset;
            Shader.SetGlobalFloat(SkyNoHDR, pipe != null && !pipe.supportsHDR ? 1f : 0f);
            Shader.SetGlobalFloat(TuftDrawn, Style.StyleLook.On ? 1f : 0f);          // the grass tufts' clumps (Ranch/Tuft.shader)
            if (grain != null || missing) return;
            grain = Resources.Load<Texture2D>("Ground/far_grain");
            if (grain == null)
            {
                Debug.LogWarning("[World] far ground: no grain picture, far land stays smooth");
                missing = true;
                return;
            }
            Shader.SetGlobalTexture(Grain, grain);
            Shader.SetGlobalFloat(On, 1f);
            // The shade under trees past the real shadows, drawn when the world is built (World/Editor/WorldTreeShade.cs, B2312).
            shade = Resources.Load<Texture2D>("WorldGround/tree_shade");
            if (shade == null) { Debug.LogWarning("[World] far ground: no tree shade picture"); return; }
            Shader.SetGlobalTexture(Shade, shade);
            Shader.SetGlobalFloat(ShadeOn, 1f);
        }
    }
}
