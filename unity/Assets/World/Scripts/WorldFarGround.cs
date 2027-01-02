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
            Under = Shader.PropertyToID("_WorldHorseUnder"), UnderOn = Shader.PropertyToID("_WorldHorseUnderOn"),
            Shade = Shader.PropertyToID("_WorldTreeShade"), ShadeOn = Shader.PropertyToID("_WorldTreeShadeOn"),
            TreesEndId = Shader.PropertyToID("_WorldTreesEnd");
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
            UnderHorses(cameras);
            FarWoods();
            // In the editor the first thing drawn is the ranch house, minutes before the world and its shade picture are made, so the
            // picture is asked for again until it is there: every still up to build 3770 had no shade under far trees (B2312).
            if (grain != null && shade == null && Application.isEditor && !Application.isPlaying) TreeShade(false);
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
            TreeShade(true);
        }

        static void TreeShade(bool say)
        {
            shade = Resources.Load<Texture2D>("WorldGround/tree_shade");
            if (shade == null) { if (say) Debug.LogWarning("[World] far ground: no tree shade picture yet"); return; }
            Shader.SetGlobalTexture(Shade, shade);
            Shader.SetGlobalFloat(ShadeOn, 1f);
            if (!say) Debug.Log("[World] far ground: tree shade picture found");
        }

        static float treesAt = -1f;

        /// <summary>Where the last of the land's own trees is drawn (m); World.WorldFarTrees stands pictures up past it.</summary>
        public static float TreesEnd { get; private set; }

        /// <summary>Tells the far ground where the last trees are drawn, so woods past that show as treetops on the ground
        /// (WorldFarWoods in WorldTerrainFar.hlsl, B1984). Looked up once a second: a warm or full device draws them nearer.</summary>
        static void FarWoods()
        {
            float now = Time.realtimeSinceStartup;
            if (Application.isPlaying && treesAt >= 0f && now - treesAt < 1f) return;
            treesAt = now;
            float end = 0f;
            foreach (var t in Terrain.activeTerrains)
                if (t != null) end = Mathf.Max(end, t.treeDistance);
            TreesEnd = end;
            Shader.SetGlobalFloat(TreesEndId, end);
        }

        /// <summary>The ground and grass under a horse's body are shaded (WorldHorseShade in WorldTerrainFar.hlsl, B2391): hands
        /// the shaders the four horses nearest the camera, each as its place and the way it faces, as long as its size.</summary>
        static readonly Vector4[] under = new Vector4[4];
        static readonly float[] away = new float[4];
        static global::Ranch.RanchHorse[] horses;
        static float horsesAt = -1f;
        const float UnderRange = 45f;

        static void UnderHorses(System.Collections.Generic.List<Camera> cameras)
        {
            if (cameras == null || cameras.Count == 0 || cameras[0] == null) return;
            float now = Time.realtimeSinceStartup;
            if (horses == null || !Application.isPlaying || now - horsesAt > 2f)
            {
                horses = Object.FindObjectsByType<global::Ranch.RanchHorse>(FindObjectsSortMode.None);
                horsesAt = now;
            }
            var eye = cameras[0].transform.position;
            for (int i = 0; i < under.Length; i++) { away[i] = UnderRange * UnderRange; under[i] = new Vector4(1e5f, 1e5f, 1f, 0f); }
            int found = 0;
            foreach (var h in horses)
            {
                if (h == null || !h.isActiveAndEnabled) continue;
                var t = h.transform;
                float d = (t.position - eye).sqrMagnitude;
                if (d >= away[away.Length - 1]) continue;
                int at = under.Length - 1;
                while (at > 0 && away[at - 1] > d) { away[at] = away[at - 1]; under[at] = under[at - 1]; at--; }
                Vector3 way = t.forward; way.y = 0f;
                way = way.normalized * Mathf.Clamp(t.lossyScale.z, 0.4f, 1.6f);
                away[at] = d; under[at] = new Vector4(t.position.x, t.position.z, way.x, way.z);
                found++;
            }
            Shader.SetGlobalVectorArray(Under, under);
            Shader.SetGlobalFloat(UnderOn, found > 0 ? 1f : 0f);
        }
    }
}
