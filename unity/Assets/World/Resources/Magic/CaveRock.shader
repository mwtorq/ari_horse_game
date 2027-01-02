// Rock inside the caves, the Gem Mine and the Old Quarry's gallery (B1984, build 3766). A cave's walls turn every way, so a
// picture wrapped along the passage was pulled into smears on every ledge, folded over at the crown and mirrored down the
// other wall. Here the rock is cut through three ways instead: each face shows the picture from the side it looks to, by its
// place in the world, so the beds lie level on both walls, run on from piece to piece and never stretch. The foot of the
// wall takes the floor's gravel, banked up in an uneven line (vertex color, written by Tools/world/build_town_art.py
// cave_system: red 0 at the floor, 1 from about 0.6 m up; a mesh without colors reads as white, which is rock alone).
// Where water has run down a wall it wears flowstone (blue 0; 1 is bare rock): a paler skin streaked straight down.
// All else is URP Lit's own light: lanterns, shadows and fog.
Shader "World/CaveRock"
{
    Properties
    {
        // URP Lit's own properties, by its names: its passes below share them.
        _WorkflowMode("WorkflowMode", Float) = 1.0
        [MainTexture] _BaseMap("Albedo", 2D) = "white" {}
        [MainColor] _BaseColor("Color", Color) = (1,1,1,1)
        _Cutoff("Alpha Cutoff", Range(0.0, 1.0)) = 0.5
        _Smoothness("Smoothness", Range(0.0, 1.0)) = 0.0
        _SmoothnessTextureChannel("Smoothness texture channel", Float) = 0
        _Metallic("Metallic", Range(0.0, 1.0)) = 0.0
        _MetallicGlossMap("Metallic", 2D) = "white" {}
        _SpecColor("The gravel's tint (URP Lit's specular slot)", Color) = (0.92, 0.82, 0.69)
        _SpecGlossMap("Specular", 2D) = "white" {}
        [ToggleOff] _SpecularHighlights("Specular Highlights", Float) = 1.0
        [ToggleOff] _EnvironmentReflections("Environment Reflections", Float) = 1.0
        _BumpScale("Scale", Float) = 1.0
        _BumpMap("Normal Map", 2D) = "bump" {}
        _Parallax("Scale", Range(0.005, 0.08)) = 0.005
        _ParallaxMap("Height Map", 2D) = "black" {}
        _OcclusionStrength("Strength", Range(0.0, 1.0)) = 1.0
        _OcclusionMap("Occlusion", 2D) = "white" {}
        [HDR] _EmissionColor("Color", Color) = (0,0,0)
        _EmissionMap("Emission", 2D) = "white" {}
        _DetailMask("Detail Mask", 2D) = "white" {}
        _DetailAlbedoMapScale("Scale", Range(0.0, 2.0)) = 1.0
        _DetailAlbedoMap("Detail Albedo x2", 2D) = "linearGrey" {}
        _DetailNormalMapScale("Scale", Range(0.0, 2.0)) = 1.0
        [Normal] _DetailNormalMap("Normal Map", 2D) = "bump" {}
        [HideInInspector] _ClearCoatMask("_ClearCoatMask", Float) = 0.0
        [HideInInspector] _ClearCoatSmoothness("_ClearCoatSmoothness", Float) = 0.0
        _Surface("__surface", Float) = 0.0
        _Blend("__blend", Float) = 0.0
        _Cull("__cull", Float) = 2.0
        [ToggleUI] _AlphaClip("__clip", Float) = 0.0
        [ToggleUI] _ReceiveShadows("Receive Shadows", Float) = 1.0
        _QueueOffset("Queue offset", Float) = 0.0
        [NoScaleOffset] _FootMap("Gravel at the foot", 2D) = "gray" {}
        [NoScaleOffset] _RoofMap("Rock seen from below", 2D) = "gray" {}
        [NoScaleOffset] _RoofBump("and its relief", 2D) = "bump" {}
        [NoScaleOffset] _FlowMap("Flowstone", 2D) = "gray" {}
        [NoScaleOffset] _FlowBump("and its relief", 2D) = "bump" {}
    }

    SubShader
    {
        Tags { "RenderType" = "Opaque" "Queue" = "Geometry" "RenderPipeline" = "UniversalPipeline" "UniversalMaterialType" = "Lit" "IgnoreProjector" = "True" }
        LOD 300

        Pass
        {
            Name "ForwardLit"
            Tags { "LightMode" = "UniversalForward" }
            Cull [_Cull]
            ZWrite On

            HLSLPROGRAM
            #pragma target 3.0
            #pragma vertex CaveVertex
            #pragma fragment CaveFragment

            // The same switches as URP Lit's, less those the game doesn't use.
            #pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
            #pragma multi_compile _ _ADDITIONAL_LIGHTS_VERTEX _ADDITIONAL_LIGHTS
            #pragma multi_compile _ _LIGHT_LAYERS
            #pragma multi_compile _ _CLUSTER_LIGHT_LOOP
            #pragma multi_compile _ EVALUATE_SH_MIXED EVALUATE_SH_VERTEX
            #pragma multi_compile_fragment _ _ADDITIONAL_LIGHT_SHADOWS
            #pragma multi_compile_fragment _ _REFLECTION_PROBE_BLENDING
            #pragma multi_compile_fragment _ _REFLECTION_PROBE_ATLAS
            #pragma multi_compile_fragment _ _SHADOWS_SOFT _SHADOWS_SOFT_LOW _SHADOWS_SOFT_MEDIUM _SHADOWS_SOFT_HIGH
            #pragma multi_compile_fragment _ _SCREEN_SPACE_OCCLUSION
            #pragma multi_compile_fragment _ _LIGHT_COOKIES
            #include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Fog.hlsl"
            #include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/RenderingLayers.hlsl"
            #pragma multi_compile_instancing
            #pragma instancing_options renderinglayer

            #include "Packages/com.unity.render-pipelines.universal/Shaders/LitInput.hlsl"
            TEXTURE2D(_FootMap);
            TEXTURE2D(_RoofMap);
            TEXTURE2D(_RoofBump);
            TEXTURE2D(_FlowMap);
            TEXTURE2D(_FlowBump);

            static half3 rockColor = half3(0.5h, 0.5h, 0.5h);
            static half rockShine = 0.0h;

            void CaveSurface(float2 uv, out SurfaceData o)
            {
                o = (SurfaceData)0;
                o.albedo = rockColor;
                o.smoothness = _Smoothness + rockShine;
                o.normalTS = half3(0.0h, 0.0h, 1.0h);
                o.occlusion = 1.0h;
                o.alpha = 1.0h;
            }
            #define InitializeStandardLitSurfaceData CaveSurface
            #include "Packages/com.unity.render-pipelines.universal/Shaders/LitForwardPass.hlsl"

            struct CaveVaryings
            {
                Varyings lit;
                half foot : COLOR0;              // 0 at the floor, 1 from about 0.6 m up
                half flow : COLOR1;              // 1 where the wall is flowstone
                float3 at : TEXCOORD15;          // place in the world
            };

            CaveVaryings CaveVertex(Attributes input, half4 color : COLOR)
            {
                CaveVaryings o;
                o.lit = LitPassVertex(input);
                UNITY_SETUP_INSTANCE_ID(input);
                o.at = TransformObjectToWorld(input.positionOS.xyz);
                o.foot = color.r;
                o.flow = 1.0h - color.b;
                return o;
            }

            // One of the three cuts: the picture and its relief at uv, added by its weight.
            void Cut(float2 uv, float2 row, half w, half foot, inout half3 rock, inout half3 gravel, inout half2 bump)
            {
                float2 dx = ddx(uv), dy = ddy(uv);
                uv += row;
                UNITY_BRANCH
                if (w > 0.02h)
                {
                    rock += SAMPLE_TEXTURE2D_GRAD(_BaseMap, sampler_BaseMap, uv, dx, dy).rgb * w;
                    bump = UnpackNormal(SAMPLE_TEXTURE2D_GRAD(_BumpMap, sampler_BumpMap, uv, dx, dy)).xy * w;
                    UNITY_BRANCH
                    if (foot < 0.99h) gravel += SAMPLE_TEXTURE2D_GRAD(_FootMap, sampler_BaseMap, uv, dx, dy).rgb * w;
                }
            }

            // The cut from above or below. The wall's picture is all level beds: flat on a roof they ran across the passage as
            // rings, and its facets broke them into zigzags (build 3770). A roof is the bare underside of one bed instead.
            void RoofCut(float2 uv, half w, half foot, inout half3 rock, inout half3 gravel, inout half2 bump)
            {
                float2 dx = ddx(uv), dy = ddy(uv);
                UNITY_BRANCH
                if (w > 0.02h)
                {
                    rock += SAMPLE_TEXTURE2D_GRAD(_RoofMap, sampler_BaseMap, uv, dx, dy).rgb * w;
                    bump = UnpackNormal(SAMPLE_TEXTURE2D_GRAD(_RoofBump, sampler_BumpMap, uv, dx, dy)).xy * w;
                    UNITY_BRANCH
                    if (foot < 0.99h) gravel += SAMPLE_TEXTURE2D_GRAD(_FootMap, sampler_BaseMap, uv, dx, dy).rgb * w;
                }
            }

            void CaveFragment(
                CaveVaryings i
                , out half4 outColor : SV_Target0
            #ifdef _WRITE_RENDERING_LAYERS
                , out uint outRenderingLayers : SV_Target1
            #endif
                )
            {
                half3 n = normalize(i.lit.normalWS.xyz);
                // The cuts are picked mostly by the way each facet really faces: by the smoothed normal alone, an upright facet
                // next to the roof took the roof's picture and pulled it into stripes.
                float3 facet = cross(ddy(i.at), ddx(i.at));
                facet *= rsqrt(max(dot(facet, facet), 1e-20));
                half3 side = lerp(n, (half3)facet * (dot(facet, (float3)n) < 0.0 ? -1.0h : 1.0h), 0.6h);
                half3 w = side * side;
                w *= w;
                w *= abs(side);                     // narrow blends, so two pictures seldom show at once
                w.y *= 6.0h;                     // a sloping roof is seen from below: level beds cut by its facets drew as zigzags (build 3769)
                w = max(w - 0.02h, 0.0h);
                w /= max(w.x + w.y + w.z, 0.001h);
                float3 p = i.at * 0.25;          // 4 m to a picture
                half3 rock = 0, gravel = 0;
                half2 bx = 0, by = 0, bz = 0;
                // A chamber's wall is four pictures long and two high, and showed it: the same pale blocks every 4 m, one row over
                // the other. Each row is set along from the one under it, at the picture's own bed line, and broad stains cross them all.
                float2 row = float2(frac(floor(p.y) * 0.381966), 0.0);
                Cut(p.zy, row, w.x, i.foot, rock, gravel, bx);
                RoofCut(p.xz, w.y, i.foot, rock, gravel, by);
                Cut(p.xy + float2(0.37, 0.0), row, w.z, i.foot, rock, gravel, bz);
                half stain = SAMPLE_TEXTURE2D(_RoofMap, sampler_BaseMap, float2(p.x + p.z, p.y * 0.55 + (p.x - p.z) * 0.3) * 0.173).g;
                half tone = SAMPLE_TEXTURE2D_LOD(_RoofMap, sampler_BaseMap, 0.0, 12.0).g;         // the picture's own middle
                rock *= clamp(1.0h + (stain / max(tone, 0.01h) - 1.0h) * 0.75h, 0.62h, 1.3h);
                float2 ux = float2(i.at.z * 0.85, i.at.y * 0.34), uz = float2(i.at.x * 0.85, i.at.y * 0.34);     // 1.2 m across, 3 m down
                float2 uxx = ddx(ux), uxy = ddy(ux), uzx = ddx(uz), uzy = ddy(uz);
                UNITY_BRANCH
                if (i.flow > 0.01h)
                {
                    half ofX = w.x / max(w.x + w.z, 0.001h);
                    half3 flow = lerp(SAMPLE_TEXTURE2D_GRAD(_FlowMap, sampler_BaseMap, uz, uzx, uzy).rgb, SAMPLE_TEXTURE2D_GRAD(_FlowMap, sampler_BaseMap, ux, uxx, uxy).rgb, ofX);
                    // Its edge runs out in streaks and leaves the rock's high places bare, so no line is drawn around it.
                    half skin = smoothstep(0.12h, 0.95h, i.flow + (dot(flow, half3(0.3h, 0.59h, 0.11h)) - 0.4h) * 0.9h * (1.0h - i.flow));
                    rock = lerp(rock, flow * half3(0.72h, 0.66h, 0.57h) + rock * 0.28h, skin * 0.85h);
                    bx = lerp(bx, UnpackNormal(SAMPLE_TEXTURE2D_GRAD(_FlowBump, sampler_BumpMap, ux, uxx, uxy)).xy * w.x, skin);
                    bz = lerp(bz, UnpackNormal(SAMPLE_TEXTURE2D_GRAD(_FlowBump, sampler_BumpMap, uz, uzx, uzy)).xy * w.z, skin);
                    rockShine = skin * 0.18h;                                                                                   // wet
                }
                // The gravel fills the rock's low, dark places first, so the line between them is broken like a real bank.
                half high = dot(rock, half3(0.3h, 0.59h, 0.11h));
                half bare = smoothstep(0.02h, 0.3h, i.foot - high * 1.1h);
                bare = i.foot > 0.99h ? 1.0h : bare;
                rockColor = lerp(gravel * _SpecColor.rgb, rock * _BaseColor.rgb, bare);
                i.lit.normalWS.xyz = normalize(n + half3(by.x + bz.x, bx.y + bz.y, bx.x + by.y));
                LitPassFragment(i.lit, outColor
            #ifdef _WRITE_RENDERING_LAYERS
                    , outRenderingLayers
            #endif
                    );
            }
            ENDHLSL
        }

        UsePass "Universal Render Pipeline/Lit/SHADOWCASTER"
        UsePass "Universal Render Pipeline/Lit/DEPTHONLY"
        UsePass "Universal Render Pipeline/Lit/DEPTHNORMALS"
    }

    Fallback "Universal Render Pipeline/Lit"
}
