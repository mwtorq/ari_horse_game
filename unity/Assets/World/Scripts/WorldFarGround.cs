using UnityEngine;
using UnityEngine.Rendering;

namespace World
{
    /// <summary>
    /// Hands the grain picture to the shader that draws the land far off (WorldTerrainFar.shader, B1984), for every view
    /// in the game and for the build's stills. Nothing to place in a scene: it runs before the first camera draws.
    /// </summary>
    public static class WorldFarGround
    {
        static readonly int Grain = Shader.PropertyToID("_WorldFarGrain"), On = Shader.PropertyToID("_WorldFarGrainOn");
        static Texture2D grain;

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
            if (grain != null) return;
            grain = Resources.Load<Texture2D>("Ground/far_grain");
            if (grain == null)
            {
                Debug.LogWarning("[World] far ground: no grain picture, far land stays smooth");
                RenderPipelineManager.beginContextRendering -= Set;
                return;
            }
            Shader.SetGlobalTexture(Grain, grain);
            Shader.SetGlobalFloat(On, 1f);
        }
    }
}
