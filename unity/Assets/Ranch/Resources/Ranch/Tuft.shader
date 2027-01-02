// Grass and flower tufts (B1984, build 3756: Hilltop Lookout and the view over the vines). In URP Lit every tuft drew in the
// same green, so the lawn round the player was one even carpet, and a line showed where the last tuft gave way to the land
// past it, which has light and dark clumps (WorldTuftLook in World/Resources/Ground/WorldTerrainFar.hlsl). Each tuft now
// takes that same look at the place it stands, so the clumps run on from underfoot to the hills, and its blades are darker
// at the foot, where they stand in each other's shade. All else is URP Lit's own light: shadows, lamps, sky and fog.
// The look is read once per corner, not per pixel: tufts lie many deep over each other on a phone.
Shader "Ranch/Tuft"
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
        _SpecColor("Specular", Color) = (0.2, 0.2, 0.2)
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
        _Cull("__cull", Float) = 0.0
        [ToggleUI] _AlphaClip("__clip", Float) = 1.0
        [ToggleUI] _ReceiveShadows("Receive Shadows", Float) = 1.0
        _QueueOffset("Queue offset", Float) = 0.0
    }

    SubShader
    {
        Tags { "RenderType" = "TransparentCutout" "Queue" = "AlphaTest" "RenderPipeline" = "UniversalPipeline" "UniversalMaterialType" = "Lit" "IgnoreProjector" = "True" }
        LOD 300

        Pass
        {
            Name "ForwardLit"
            Tags { "LightMode" = "UniversalForward" }
            Cull [_Cull]
            ZWrite On
            AlphaToMask On          // smooth blade edges where several samples are drawn to a pixel (B2310); LitPassFragment hands out the share

            HLSLPROGRAM
            #pragma target 3.0
            #pragma vertex TuftVertex
            #pragma fragment TuftFragment

            #pragma shader_feature_local_fragment _ALPHATEST_ON

            // The same switches as URP Lit's, less those for baked light, decals on grass and screen effects the game doesn't use.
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

            // The blades are read one step sharper than their size on screen asks for (B2280, as in Ranch/Leaf): from about
            // 20 m a tuft was one solid lump with a round top, and a meadow looked like a bed of cabbages.
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/SurfaceInput.hlsl"
            // And by their width alone, near enough (B1984, build 3770): a lawn card is 62 cm wide and 17 high with a square picture
            // on it, so its height shrinks 3.7 times as much as its width, and more on a card that leans away. The small copy
            // that was read for the height had no blades left across: smooth green lumps and, seen along the ground, pipes.
            // Blades run up and down, so reading the height too sharp shows nothing.
            static float tuftTall = 0.28;           // 1 on a grassed mound, whose picture lies flat (TuftFragment)
            half4 TuftSample(float2 uv, TEXTURE2D_PARAM(blades, sampler_blades))
            {
                float2 share = float2(0.5, 0.5 * tuftTall);
                return half4(SAMPLE_TEXTURE2D_GRAD(blades, sampler_blades, uv, ddx(uv) * share, ddy(uv) * share));
            }
            #define SampleAlbedoAlpha TuftSample
            #include "Packages/com.unity.render-pipelines.universal/Shaders/LitInput.hlsl"
            #define WORLD_FAR_GRAIN_ONLY 1
            #define WORLD_TUFT_DEEP 1.0h
            #include "Assets/World/Resources/Ground/WorldTerrainFar.hlsl"

            half _TuftDrawn;            // 1 in the bright look (World.WorldFarGround)
            static half3 tuftTone = half3(1.0h, 1.0h, 1.0h);
            static half2 tuftLeaf = half2(0.0h, 0.0h);          // fallen leaves in the lawn here: 1, none: -1, no lawn: 0; and their hue, 0 brown to 1 gold

            half4 TuftPBR(InputData inputData, SurfaceData surfaceData)
            {
                // Fall's tufts have leaves painted among the blades (leaves_in_grass.py, B2334), nearly twice as red as green, which
                // grass never is. Every tuft with one looked like confetti, so four places in five go without out in the open, and few
                // under a tree (WorldLeafFall). Cut out, since repainted as straw it showed as dark spots on a frosty morning.
                half leaf = abs(tuftLeaf.x) * step(1.5h * surfaceData.albedo.g, surfaceData.albedo.r);
                clip(0.5h + tuftLeaf.x * leaf);
                half level = dot(surfaceData.albedo, half3(0.3h, 0.59h, 0.11h));
                surfaceData.albedo = lerp(surfaceData.albedo, level * lerp(half3(1.55h, 0.85h, 0.42h), half3(2.8h, 1.7h, 0.45h),
                    tuftLeaf.y), leaf) * tuftTone;
                // The bright look's light and haze took the gold out of fall's straw: its lawns drew gray-khaki, blue in the shade
                // (B2405, build 3770, style-fall-lane). Frosted blades stay white.
                // Winter's dry grass drew violet over the snow for the same reason, more so in the shade (build 3770, style-winter-forest).
                half straw = _TuftDrawn * smoothstep(0.75h, 0.5h, surfaceData.albedo.b / max(surfaceData.albedo.r, 0.001h));
                surfaceData.albedo *= lerp(half3(1.0h, 1.0h, 1.0h), half3(1.05h, 1.01h, 0.87h), straw * _WorldFallGreen)
                                    * lerp(half3(1.0h, 1.0h, 1.0h), half3(1.0h, 0.96h, 0.76h), straw * _WorldStubble);
                return UniversalFragmentPBR(inputData, surfaceData);
            }
            #define UniversalFragmentPBR TuftPBR
            #include "Packages/com.unity.render-pipelines.universal/Shaders/LitForwardPass.hlsl"

            struct TuftVaryings
            {
                Varyings lit;
                centroid half3 tone : COLOR0;
                float4 at : TEXCOORD15;      // the way from the camera to this spot, and fallen leaves
            };

            TuftVaryings TuftVertex(Attributes input)
            {
                TuftVaryings o;
                UNITY_SETUP_INSTANCE_ID(input);
                // A grassed mound (cutoff 0: the wine cellar's hill, WorldTown) is this lawn's ground on a model. Its blades stand
                // up whatever the slope, so it is lit nearer to level ground: its far side was an emerald slab (build 3769).
                if (_Cutoff < 0.01h) input.normalOS = normalize(lerp(input.normalOS, normalize(TransformWorldToObjectDir(float3(0.0, 1.0, 0.0))), 0.6));
                // Snow drifts over the dry grass: every clump stood clear at the same height, as if planted in rows (B2365, build
                // 3769, season-horse-winter). The snow's low places are those of the stubble past the last tuft (WorldStubbleLook).
                else if (_WorldStubble * _WorldFarGrainOn > 0.5h)
                {
                    float3 foot = TransformObjectToWorld(input.positionOS.xyz);
                    half low = SAMPLE_TEXTURE2D_LOD(_WorldFarGrain, sampler_WorldFarGrain, foot.xz * (1.0 / 13.0), 1.0).g * 0.55h
                             + SAMPLE_TEXTURE2D_LOD(_WorldFarGrain, sampler_WorldFarGrain, foot.xz * (1.0 / 61.0), 1.0).g * 0.45h;
                    foot.y -= 0.19 * (1.0 - smoothstep(0.42h, 0.60h, low));
                    input.positionOS.xyz = TransformWorldToObject(foot);
                }
                o.lit = LitPassVertex(input);
                o.tone = half3(1.0h, 1.0h, 1.0h);
                o.at = float4(0.0, 0.0, 0.0, 0.0);
                if (_WorldFarGrainOn > 0.5h)
                {
                    float3 p = TransformObjectToWorld(input.positionOS.xyz);
                    half wide = SAMPLE_TEXTURE2D_LOD(_WorldFarGrain, sampler_WorldFarGrain, p.xz * (1.0 / 231.0), 2.0).g;
                    half past = half(WorldPastTufts(p));
                    worldLeafShare = lerp(0.25h, 1.0h, past);
                    half3 look = WorldTuftLook(p, wide, float2(0.5, 0.0), float2(0.0, 0.5));
                    // Softer underfoot, the whole of it where the land past the tufts takes over. The bright look's land
                    // shows the same clumps there as light and dark alone (StyleTerrainPasses), so its tufts do too.
                    o.at = float4(p - _WorldSpaceCameraPos, WorldLeafFall(p.xz));
                    look = lerp(look, dot(look, half3(0.3h, 0.59h, 0.11h)).xxx, _TuftDrawn);
                    o.tone = lerp(half3(1.0h, 1.0h, 1.0h), look, lerp(0.7h, 1.0h, past)) * WorldHorseShade(p);
                }
                return o;
            }

            void TuftFragment(
                TuftVaryings i
                , out half4 outColor : SV_Target0
            #ifdef _WRITE_RENDERING_LAYERS
                , out uint outRenderingLayers : SV_Target1
            #endif
                )
            {
                // The tufts used to stop all together along a ruler-straight line across the land (B1984, build 3766, the
                // fall overlook and Saltmarsh). They now thin out in ragged patches over the last third of the way.
                float away = length(i.at.xyz);
                float2 land = i.at.xz + _WorldSpaceCameraPos.xz;
                half last = half(saturate((away / (_WorldTuftEnd > 1.0 ? _WorldTuftEnd : 80.0) - 0.55) / 0.42));       // 0 among the tufts, 1 at the last of them
                if (last > 0.0h && _Cutoff > 0.01h)
                {
                    half patch = SAMPLE_TEXTURE2D_LOD(_WorldFarGrain, sampler_WorldFarGrain, land * (1.0 / 13.0), 1.0).g * 0.5h
                               + SAMPLE_TEXTURE2D_LOD(_WorldFarGrain, sampler_WorldFarGrain, land * (1.0 / 61.0), 1.0).g * 0.5h;
                    clip(saturate((patch - 0.5h) * 2.2h + 0.5h) + 0.02h - last * 1.03h);
                }
                // A tuft is a few flat cards, and one seen nearly from its edge squeezed all its blades into a green plank standing
                // in the lawn (B2361, build 3769, season-horse-summer). It now loses blades one by one as it turns, and is
                // gone before it is a plank; the tuft's other cards face you then. Near you only: far off a card is a few dots.
                float3 face = cross(ddx(i.at.xyz), ddy(i.at.xyz));      // outside the test: a slope between pixels is undefined inside one on some phones
                if (away > 0.0 && away < 25.0 && _Cutoff > 0.01h)
                {
                    half facing = half(abs(dot(face, i.at.xyz)) / max(length(face) * away, 1e-12));
                    half blade = half(frac(sin(floor(i.lit.uv.x * 90.0) * 12.99) * 437.58));
                    clip(max(smoothstep(0.10h, 0.38h, facing), half(saturate(away * 0.1 - 1.5))) - 0.96h * blade - 0.02h);
                }
                tuftTall = _Cutoff > 0.01h ? 0.28 : 1.0;
                // The picture holds two rows of tufts, each from foot to tip.
                half up = _Cutoff > 0.01h ? half(frac(i.lit.uv.y * 2.0)) : 0.5h;
                half shaded = lerp(0.86h, 1.04h, smoothstep(0.1h, 0.6h, up));      /* 0.72 drew a dark line under every tuft (build 3765) */
                // Looked down on from a height, the dark foot of every card shows over the card in front of it, and the lawn was
                // covered in short dark lines like cracked paint (B2421, build 3770, season-overlook-spring and -fall). From up there
                // about half of the shade at the foot is taken back out.
                half down = half(smoothstep(0.22, 0.5, -i.at.y / max(away, 0.01)) * saturate((away - 7.0) / 9.0));
                shaded = lerp(shaded, lerp(1.08h, 0.96h, smoothstep(0.0h, 0.7h, up)), _Cutoff > 0.01h ? down : 0.0h);
                tuftTone = clamp(i.tone, 0.0h, 2.0h) * shaded;
                // From about 8 m off the blades are finer than the screen's dots and run together. Light and dark bundles of them,
                // never finer than three dots, stand in for what is lost, two sizes melting into each other on the way.
                float across = length(float2(ddx(i.lit.uv.x), ddy(i.lit.uv.x)));
                if (_Cutoff > 0.01h)
                {
                    float fine = log2(clamp(0.33 / max(across, 1e-5), 12.0, 192.0)), step0 = floor(fine);
                    half coarse = half(frac(sin(floor(i.lit.uv.x * exp2(step0)) * 12.9898 + 3.1) * 437.58));
                    half small = half(frac(sin(floor(i.lit.uv.x * exp2(step0 + 1.0)) * 78.233 + 1.7) * 437.58));
                    half lost = half(saturate((7.6 - fine) * 0.6) * saturate(0.055 / max(across, 1e-5) - 1.0));          // none so far off that a bundle is under a dot or two
                    tuftTone *= 1.0h + (lerp(coarse, small, half(fine - step0)) - 0.5h) * 0.5h * lost;
                }
                float2 place = floor(land / 1.3);
                half chance = half(frac(sin(dot(place, float2(12.99, 78.23))) * 437.58));
                tuftLeaf = _Cutoff > 0.01h && i.lit.uv.y > 0.5 ? half2(chance < 0.2h + 0.65h * half(i.at.w) ? 1.0h : -1.0h, frac(chance * 7.3h)) : half2(0.0h, 0.0h);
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
