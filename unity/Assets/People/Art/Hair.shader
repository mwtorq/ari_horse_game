// Matte hair for the named townsfolk, the rider and the merfolk (B1475, user: "Hair does not look natural now"; B1450: no wet or plastic sheen).
// Their hair is a solid shell, so lighting it like cloth (URP Lit, or the drawn style's Toon) made it read as a cap.
// This lights it as strands instead, on the same mesh, so nothing reaches past the hair's outline:
//   highlight  soft and low, running across the strands (Kajiya-Kay), tinted by the hair's own colour, broken up
//              strand by strand; no sky reflection, so it never looks wet;
//   depth      darker at the roots and in the gaps between locks, a little lighter toward the tips;
//   shade      sunlight wraps softly round the head.
// _FlowMap (Tools/people/hair_strands.py) holds which way the strands run at each texel (rg, as a doubled angle, so
// it filters cleanly), how near the root it is (b) and the lock-by-lock depth (a).
// Property names match URP Lit where they mean the same. The drawn style (Style.StyleLook) leaves this shader on.
Shader "People/Hair"
{
    Properties
    {
        _BaseMap ("Albedo", 2D) = "white" {}
        _BaseColor ("Color", Color) = (1, 1, 1, 1)
        _BumpMap ("Strand relief", 2D) = "bump" {}
        _FlowMap ("Strand direction, roots, locks", 2D) = "gray" {}
        _BumpScale ("Relief", Float) = 0.8
        _Cutoff ("Alpha cutoff", Range(0, 1)) = 0.4
        _Cull ("Cull", Float) = 0
        _AlphaToMask ("Alpha to coverage", Float) = 1
        _Sheen ("Strand highlight", Range(0, 1)) = 0.6
        _RootDark ("Root darkening", Range(0, 1)) = 0.35
        _LockDepth ("Depth between locks", Range(0, 1)) = 0.25
        _EdgeThin ("Gaps between locks at the outline", Range(0, 1.5)) = 1
        _GapShade ("Shade in the gaps between locks", Range(0, 1)) = 1
        _Hairline ("Hairline opened strand by strand (off: it showed as pale flecks)", Range(0, 1)) = 0
    }
    SubShader
    {
        Tags { "RenderType" = "TransparentCutout" "Queue" = "AlphaTest" "RenderPipeline" = "UniversalPipeline" }

        HLSLINCLUDE
        #define _ALPHATEST_ON 1         // always cut out; URP only gives AlphaClip to shaders that say so
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
        #include "Assets/Style/Resources/Style/StyleUnder.hlsl"

        TEXTURE2D(_BaseMap); SAMPLER(sampler_BaseMap);
        TEXTURE2D(_BumpMap); SAMPLER(sampler_BumpMap);
        TEXTURE2D(_FlowMap); SAMPLER(sampler_FlowMap);

        CBUFFER_START(UnityPerMaterial)
            float4 _BaseMap_ST;
            half4 _BaseColor;
            half _BumpScale;
            half _Cutoff;
            half _Cull;
            half _AlphaToMask;
            half _Sheen;
            half _RootDark;
            half _LockDepth;
            half _EdgeThin;
            half _GapShade;
            half _Hairline;
        CBUFFER_END

        // Where the hair starts on the head, the shell ended in one sharp line across the forehead. In the last few
        // millimeters before that line single strands drop out, more of them the nearer the line, so skin shows
        // between the first hairs as it does on a real hairline. root is the flow map's blue (1 on the line, falling
        // inward); the strand relief tells one strand from the next.
        half HairlineKeep(half root, float2 uv)
        {
            half line01 = saturate((root - 0.6h) * 2.5h) * _Hairline;
            half fine = saturate(0.5h + UnpackNormalScale(SAMPLE_TEXTURE2D(_BumpMap, sampler_BumpMap, uv), 1.0h).x * 4.0h);
            return saturate((fine - line01 * 0.7h + 0.25h) * 4.0h);
        }

        // The outline of a hair shell is one smooth line, which is what makes it read as a cap. Toward the outline the
        // gaps between locks open, so it breaks into locks. Nothing is added, so no strand reaches past the shell.
        // lock is the flow map's alpha (about 0.5, lower in a gap); facing is 1 looking straight at the hair, 0 at its outline.
        half LockHeight(half lock) { return saturate(lock * 1.6h - 0.3h); }
        half EdgeOpen(half lock, half facing)
        {
            return saturate(_EdgeThin * (0.5h - LockHeight(lock)) * 6.0h) * (1.0h - smoothstep(0.12h, 0.3h, facing));
        }
        half Facing(float3 positionOS, float3 normalOS)
        {
            float3 positionWS = TransformObjectToWorld(positionOS);
            float3 normalWS = TransformObjectToWorldNormal(normalOS);
            return abs(dot(normalWS, normalize(_WorldSpaceCameraPos - positionWS)));
        }
        ENDHLSL

        Pass
        {
            Name "ForwardLit"
            Tags { "LightMode" = "UniversalForward" }
            Cull [_Cull]
            ZWrite On
            AlphaToMask [_AlphaToMask]

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE
            #pragma multi_compile _ _ADDITIONAL_LIGHTS_VERTEX _ADDITIONAL_LIGHTS
            #pragma multi_compile _ _CLUSTER_LIGHT_LOOP
            #pragma multi_compile_fragment _ _ADDITIONAL_LIGHT_SHADOWS
            #pragma multi_compile_fragment _ _SHADOWS_SOFT
            #pragma multi_compile_fragment _ _LIGHT_COOKIES        // the net of light under the sea (World.SeaLight)
            #pragma multi_compile_fog
            #pragma multi_compile_instancing

            struct Attributes
            {
                float4 positionOS : POSITION;
                float3 normalOS : NORMAL;
                float4 tangentOS : TANGENT;
                float2 uv : TEXCOORD0;
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float2 uv : TEXCOORD0;
                float3 positionWS : TEXCOORD1;
                half3 normalWS : TEXCOORD2;
                half4 tangentWS : TEXCOORD3;
                half4 fogAndVertexLight : TEXCOORD4;        // x fog, yzw light from lamps set to per-vertex
                half facing : TEXCOORD5;
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };

            Varyings vert(Attributes input)
            {
                Varyings o = (Varyings)0;
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_TRANSFER_INSTANCE_ID(input, o);
                VertexPositionInputs p = GetVertexPositionInputs(input.positionOS.xyz);
                VertexNormalInputs n = GetVertexNormalInputs(input.normalOS, input.tangentOS);
                o.positionCS = p.positionCS;
                o.positionWS = p.positionWS;
                o.normalWS = n.normalWS;
                o.tangentWS = half4(n.tangentWS, input.tangentOS.w * GetOddNegativeScale());
                o.uv = TRANSFORM_TEX(input.uv, _BaseMap);
                o.fogAndVertexLight = half4(ComputeFogFactor(p.positionCS.z), VertexLighting(p.positionWS, n.normalWS));
                o.facing = Facing(input.positionOS.xyz, input.normalOS);
                return o;
            }

            // Light across a strand running along T: brightest where the half vector is square to it.
            half StrandLobe(half3 T, half3 H, half power)
            {
                half th = dot(T, H);
                return pow(saturate(sqrt(saturate(1.0h - th * th))), power);
            }

            // One light on the hair: soft wrapped daylight plus the two strand highlights.
            half3 HairLight(half3 albedo, half3 N, half3 T, half3 V, half3 L, half3 color, half strand)
            {
                half ndl = dot(N, L);
                half wrap = saturate((ndl + 0.3h) / 1.3h);
                half3 H = normalize(L + V);
                half facing = saturate(ndl * 1.5h + 0.2h);
                // Sheared along the strand, so the two highlights sit a little apart, as on real hair.
                half first = StrandLobe(normalize(T + N * (0.12h + strand * 0.06h)), H, 60.0h);
                half second = StrandLobe(normalize(T - N * (0.18h - strand * 0.06h)), H, 14.0h);
                half gloss = 0.8h + 0.8h * strand;
                half3 sheen = (albedo * 1.6h + 0.012h) * first * gloss + albedo * 0.8h * second;
                // Blond and gray hair already reflects most of the light, so a full highlight on top burned out like foil.
                sheen *= 1.0h - 0.75h * saturate(Luminance(albedo) * 2.2h);
                return color * (albedo * wrap + sheen * (_Sheen * facing));
            }

            half4 frag(Varyings i, FRONT_FACE_TYPE facing : FRONT_FACE_SEMANTIC) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(i);
                half4 tex = SAMPLE_TEXTURE2D(_BaseMap, sampler_BaseMap, i.uv);
                half4 flow = SAMPLE_TEXTURE2D(_FlowMap, sampler_FlowMap, i.uv);
                // soft edges with MSAA, a plain cut without
                half alpha = AlphaClip(tex.a * (1.0h - EdgeOpen(flow.a, i.facing)) * HairlineKeep(flow.b, i.uv), _Cutoff);
                half strand = flow.a - 0.5h;                        // below 0 in the gaps, above on the locks
                half3 albedo = tex.rgb * _BaseColor.rgb;
                // Further in from the outline the gaps are only darker, so the scalp never shows through.
                half rim = 1.0h - smoothstep(0.0h, 0.75h, i.facing);
                albedo *= 1.0h - 0.25h * saturate(_EdgeThin * rim * (0.55h - LockHeight(flow.a)) * 3.0h);
                albedo *= 1.0h - _RootDark * flow.b;
                albedo *= 1.0h + _LockDepth * strand * 1.6h;

                half side = IS_FRONT_VFACE(facing, 1.0h, -1.0h);
                half3 meshN = normalize(i.normalWS);
                half3 tang = normalize(i.tangentWS.xyz);
                half3 bitan = i.tangentWS.w * cross(meshN, tang);
                half3 nt = UnpackNormalScale(SAMPLE_TEXTURE2D(_BumpMap, sampler_BumpMap, i.uv), _BumpScale);
                half3 N = normalize(nt.x * tang + nt.y * bitan + nt.z * meshN) * side;
                // The doubled angle back to a direction, pointed down the map (root to tip).
                half2 twice = flow.rg * 2.0h - 1.0h;
                half angle = 0.5h * atan2(twice.y, twice.x + 0.0001h);
                half2 dir = half2(cos(angle), sin(angle));
                dir = dir.y > 0.0h ? -dir : dir;
                half3 T = normalize(dir.x * tang + dir.y * bitan);
                half3 V = normalize(_WorldSpaceCameraPos - i.positionWS);

                Light sun = GetMainLight(TransformWorldToShadowCoord(i.positionWS), i.positionWS, half4(1, 1, 1, 1));
                // Less sky light reaches down between the locks, so the hair has depth in shade as well as in the sun.
                // Gently: at full strength the gaps went black and read as slashes across the hair (build 3711).
                half3 col = albedo * (SampleSH(N) * max(0.7h, saturate(1.0h - _GapShade * (0.1h - strand * 0.6h))) + i.fogAndVertexLight.yzw);
                col += HairLight(albedo, N, T, V, sun.direction, sun.color * sun.shadowAttenuation, strand);

            #if defined(_ADDITIONAL_LIGHTS)
                InputData inputData = (InputData)0;                 // the light loop reads these two fields
                inputData.positionWS = i.positionWS;
                inputData.normalizedScreenSpaceUV = GetNormalizedScreenSpaceUV(i.positionCS);
                uint lightCount = GetAdditionalLightsCount();
                LIGHT_LOOP_BEGIN(lightCount)
                    Light lamp = GetAdditionalLight(lightIndex, i.positionWS, half4(1, 1, 1, 1));
                    col += HairLight(albedo, N, T, V, lamp.direction, lamp.color * (lamp.distanceAttenuation * lamp.shadowAttenuation), strand);
                LIGHT_LOOP_END
            #endif
                col = MixFog(StyleKnee(col), i.fogAndVertexLight.x);
                return half4(col, alpha);
            }
            ENDHLSL
        }

        Pass
        {
            Name "ShadowCaster"
            Tags { "LightMode" = "ShadowCaster" }
            Cull [_Cull]
            ZWrite On
            ZTest LEqual
            ColorMask 0

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_instancing
            #pragma multi_compile_vertex _ _CASTING_PUNCTUAL_LIGHT_SHADOW

            float3 _LightDirection;
            float3 _LightPosition;

            struct Attributes
            {
                float4 positionOS : POSITION;
                float3 normalOS : NORMAL;
                float2 uv : TEXCOORD0;
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float2 uv : TEXCOORD0;
            };

            Varyings vert(Attributes input)
            {
                Varyings o = (Varyings)0;
                UNITY_SETUP_INSTANCE_ID(input);
                float3 positionWS = TransformObjectToWorld(input.positionOS.xyz);
                float3 normalWS = TransformObjectToWorldNormal(input.normalOS);
            #if defined(_CASTING_PUNCTUAL_LIGHT_SHADOW)
                float3 lightDirectionWS = normalize(_LightPosition - positionWS);
            #else
                float3 lightDirectionWS = _LightDirection;
            #endif
                o.positionCS = ApplyShadowClamping(TransformWorldToHClip(ApplyShadowBias(positionWS, normalWS, lightDirectionWS)));
                o.uv = TRANSFORM_TEX(input.uv, _BaseMap);
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                clip(SAMPLE_TEXTURE2D(_BaseMap, sampler_BaseMap, i.uv).a - _Cutoff);
                return 0;
            }
            ENDHLSL
        }

        Pass
        {
            Name "DepthOnly"
            Tags { "LightMode" = "DepthOnly" }
            Cull [_Cull]
            ZWrite On
            ColorMask R

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_instancing

            struct Attributes
            {
                float4 positionOS : POSITION;
                float3 normalOS : NORMAL;
                float2 uv : TEXCOORD0;
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float2 uv : TEXCOORD0;
                half facing : TEXCOORD1;
            };

            Varyings vert(Attributes input)
            {
                Varyings o = (Varyings)0;
                UNITY_SETUP_INSTANCE_ID(input);
                o.positionCS = TransformObjectToHClip(input.positionOS.xyz);
                o.uv = TRANSFORM_TEX(input.uv, _BaseMap);
                o.facing = Facing(input.positionOS.xyz, input.normalOS);
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                // The same gaps at the outline as the lit pass, so depth and color agree.
                half4 flow = SAMPLE_TEXTURE2D(_FlowMap, sampler_FlowMap, i.uv);
                clip(SAMPLE_TEXTURE2D(_BaseMap, sampler_BaseMap, i.uv).a * (1.0h - EdgeOpen(flow.a, i.facing)) * HairlineKeep(flow.b, i.uv) - _Cutoff);
                return i.positionCS.z;
            }
            ENDHLSL
        }
    }
    FallBack Off
}
