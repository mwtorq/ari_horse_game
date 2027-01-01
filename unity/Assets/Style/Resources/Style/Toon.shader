// Stylized surface for the new graphics style (B449). Same property names as URP Lit (_BaseMap, _BaseColor, _Cutoff,
// _Cull, _BumpMap, _BumpScale, _Smoothness), so Style.StyleLook can put this shader on an opaque Lit material while
// the style is on and take it off again without touching its values.
// What it draws differently from Lit: sunlight falls in a soft band (a lit side and a shaded side with a clean edge
// between them, plus a little of the real falloff so forms stay readable), shade is tinted cool instead of going
// gray, cast shadows have a firmer edge, a rim of light picks out silhouettes, and shiny surfaces get one drawn
// highlight instead of a physically based reflection. Lamps and other extra lights are added softly.
Shader "Style/Toon"
{
    Properties
    {
        _BaseMap ("Albedo", 2D) = "white" {}
        _BaseColor ("Color", Color) = (1, 1, 1, 1)
        _Cutoff ("Alpha cutoff", Range(0, 1)) = 0.5
        _Cull ("Cull", Float) = 2
        _BumpMap ("Normal map", 2D) = "bump" {}
        _BumpScale ("Normal scale", Float) = 1
        _Smoothness ("Smoothness", Range(0, 1)) = 0.3
        _BandEdge ("Light band edge", Range(-0.5, 0.5)) = 0.06
        _BandSoft ("Light band softness", Range(0.01, 0.5)) = 0.11
        _Form ("Real falloff kept", Range(0, 1)) = 0.22
        _ShadeTint ("Shade tint", Color) = (0.93, 0.97, 1.08, 1)
        _Rim ("Rim light", Range(0, 2)) = 0.15
        _Sheen ("Drawn highlight", Range(0, 2)) = 0.5
        _Sway ("Sway in the current", Range(0, 2)) = 0
        _MoonGray ("Moonlight color taken out", Range(0, 1)) = 0
        _ViewCutOn ("Not drawn between the riding camera and the rider", Float) = 0
        _Natural ("Real light and matte highlights (people and horses on a PC)", Range(0, 1)) = 0
        _SunGain ("Sunlight taken (skin takes less, so a pale face does not burn out)", Range(0, 1.5)) = 1
        _EdgeToMask ("Soft cut edges (alpha to coverage)", Float) = 0
        _Strand ("Light along the strands (horses' manes and tails)", Range(0, 1)) = 0
    }
    SubShader
    {
        Tags { "RenderType" = "Opaque" "Queue" = "Geometry" "RenderPipeline" = "UniversalPipeline" }

        HLSLINCLUDE
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
            #include "StyleUnder.hlsl"

        TEXTURE2D(_BaseMap); SAMPLER(sampler_BaseMap);
        TEXTURE2D(_BumpMap); SAMPLER(sampler_BumpMap);

        CBUFFER_START(UnityPerMaterial)
            float4 _BaseMap_ST;
            half4 _BaseColor;
            half4 _ShadeTint;
            half _Cutoff;
            half _Cull;
            half _BumpScale;
            half _Smoothness;
            half _BandEdge;
            half _BandSoft;
            half _Form;
            half _Rim;
            half _Sheen;
            half _Sway;
            half _MoonGray;
            half _ViewCutOn;
            half _Natural;
            half _SunGain;
            half _EdgeToMask;
            half _Strand;
        CBUFFER_END

        // Tree trunks and branches between the riding camera and the rider are not drawn (B1507), as the leaves in
        // Leaf.shader: the camera keeps the player's angle in a wood instead of dodging trees. Only the bark
        // material turns it on, and only up to the rider, so trees ahead stay whole.
        float4 _ViewCutA;
        float4 _ViewCutB;
        void ViewCut(float3 positionWS, float4 positionCS)
        {
            if (_ViewCutOn < 0.5h || _ViewCutA.w < 0.5) return;
            float3 ab = _ViewCutB.xyz - _ViewCutA.xyz;
            float t = dot(positionWS - _ViewCutA.xyz, ab) / max(dot(ab, ab), 1e-4);
            float d = distance(positionWS, _ViewCutA.xyz + ab * saturate(t));
            float r = _ViewCutB.w * lerp(0.6, 1.0, saturate(t));
            float inside = saturate((r - d) / (0.4 * r)) * saturate((1.0 - t) * 6.0);
            float n = frac(52.9829189 * frac(dot(positionCS.xy, float2(0.06711056, 0.00583715))));
            clip(n - inside);
        }

        // Kelp and other sea plants (B449): swing slowly in the current, more toward their tips. Height is taken
        // above the object's own origin, so a merged mesh (origin far below) does not move at all.
        float3 Sway(float3 positionOS)
        {
            if (_Sway <= 0.0h) return positionOS;
            float3 ws = TransformObjectToWorld(positionOS);
            float h = max(ws.y - UNITY_MATRIX_M._m13, 0.0);
            float t = _Time.y;
            float bend = h * h * 0.012 * _Sway;
            float3 off = float3(sin(t * 0.7 + ws.x * 0.21 + ws.z * 0.13), 0.0, cos(t * 0.55 + ws.z * 0.19 - ws.x * 0.07) * 0.7) * bend;
            return TransformWorldToObject(ws + off);
        }

        half4 ToonSample(float2 uv)
        {
            half4 c = SAMPLE_TEXTURE2D(_BaseMap, sampler_BaseMap, uv) * _BaseColor;
        #if defined(_ALPHATEST_ON)
            clip(c.a - _Cutoff);
        #endif
            return c;
        }
        ENDHLSL

        Pass
        {
            Name "ForwardLit"
            Tags { "LightMode" = "UniversalForward" }
            Cull [_Cull]
            AlphaToMask [_EdgeToMask]
            ZWrite On

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_local _ _NORMALMAP
            #pragma multi_compile_local_fragment _ _ALPHATEST_ON
            #pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE
            #pragma multi_compile _ _ADDITIONAL_LIGHTS_VERTEX _ADDITIONAL_LIGHTS
            #pragma multi_compile _ _CLUSTER_LIGHT_LOOP
            #pragma multi_compile_fragment _ _ADDITIONAL_LIGHT_SHADOWS
            #pragma multi_compile_fragment _ _SHADOWS_SOFT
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
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };

            Varyings vert(Attributes input)
            {
                Varyings o = (Varyings)0;
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_TRANSFER_INSTANCE_ID(input, o);
                VertexPositionInputs p = GetVertexPositionInputs(Sway(input.positionOS.xyz));
                VertexNormalInputs n = GetVertexNormalInputs(input.normalOS, input.tangentOS);
                o.positionCS = p.positionCS;
                o.positionWS = p.positionWS;
                o.normalWS = n.normalWS;
                o.tangentWS = half4(n.tangentWS, input.tangentOS.w * GetOddNegativeScale());
                o.uv = TRANSFORM_TEX(input.uv, _BaseMap);
                half3 vertexLight = VertexLighting(p.positionWS, n.normalWS);
                o.fogAndVertexLight = half4(ComputeFogFactor(p.positionCS.z), vertexLight);
                return o;
            }

            half Band(half ndl)
            {
                half band = smoothstep(_BandEdge - _BandSoft, _BandEdge + _BandSoft, ndl);
                // _Natural (B1757): on a PC most of the real falloff stays, so a body turns from light to shade all the
                // way round. The even band left it one flat tone, like molded plastic, on a large screen. The small
                // gain keeps the sunlit side bright.
                half form = lerp(_Form, 0.6h, _Natural);
                return lerp(band, saturate(ndl), form) * lerp(1.0h, 1.12h, _Natural);
            }

            half4 frag(Varyings i, FRONT_FACE_TYPE facing : FRONT_FACE_SEMANTIC) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(i);
                ViewCut(i.positionWS, i.positionCS);
                half alpha = 1.0h;
            #if defined(_ALPHATEST_ON)
                half4 tex = SAMPLE_TEXTURE2D(_BaseMap, sampler_BaseMap, i.uv) * _BaseColor;
                // Manes, tails and lashes: a soft edge with MSAA on a PC, where a hard cut glittered as they moved.
                if (_EdgeToMask > 0.5h) { alpha = AlphaClip(tex.a, _Cutoff); if (!IsAlphaToMaskAvailable()) alpha = 1.0h; }
                else clip(tex.a - _Cutoff);
                half3 albedo = tex.rgb;
            #else
                half3 albedo = ToonSample(i.uv).rgb;
            #endif
                if (_Sway > 0.0h)
                {
                    // Drawn kelp: deep olive at the root, warming to golden at the tips, with soft bands along
                    // the blade where its fronds overlap.
                    half h = saturate((i.positionWS.y - UNITY_MATRIX_M._m13) / 10.0);
                    half bands = 0.92h + 0.08h * sin(i.positionWS.y * 2.4h + i.positionWS.x * 0.7h);
                    albedo *= lerp(half3(0.62h, 0.66h, 0.62h), half3(1.32h, 1.22h, 0.92h), h) * bands;
                }

                half side = IS_FRONT_VFACE(facing, 1.0h, -1.0h);
                half3 meshN = normalize(i.normalWS) * side;
                half3 N = meshN;
            #if defined(_NORMALMAP)
                half3 nt = UnpackNormalScale(SAMPLE_TEXTURE2D(_BumpMap, sampler_BumpMap, i.uv), _BumpScale);
                half3 bitangent = i.tangentWS.w * cross(i.normalWS, i.tangentWS.xyz);
                half3 mapped = normalize(mul(nt, half3x3(i.tangentWS.xyz, bitangent, i.normalWS))) * side;
                // Half of the fine relief: enough to keep surfaces crisp, not enough to break up the light band.
                // With _Natural nearly all of it: folds in cloth, the weave of denim, muscle under a coat.
                N = normalize(lerp(meshN, mapped, lerp(0.5h, 0.9h, _Natural)));
            #endif
                float3 V = normalize(_WorldSpaceCameraPos - i.positionWS);

                InputData inputData = (InputData)0;                 // the light loop reads these two fields
                inputData.positionWS = i.positionWS;
                inputData.normalizedScreenSpaceUV = GetNormalizedScreenSpaceUV(i.positionCS);

                float4 shadowCoord = TransformWorldToShadowCoord(i.positionWS);
                Light sun = GetMainLight(shadowCoord, i.positionWS, half4(1, 1, 1, 1));
                half ndl = dot(N, sun.direction);
                // Horses (B1493): the blue night light, at its full color, turned white coats a glowing lavender that
                // read as shiny. _MoonGray takes that much of the color out (by day the sun is near white, so little changes).
                sun.color = lerp(sun.color, dot(sun.color, half3(0.2126h, 0.7152h, 0.0722h)).xxx, _MoonGray);
                half cast = smoothstep(0.25h, 0.65h, sun.shadowAttenuation);       // a firmer shadow edge
                // Under the sea the sea's surface shadows everything below it; sunlight still comes through the
                // water, so stone keeps a lit side and the moving light (the flat gray domes and columns of the first
                // underwater stills).
                cast = max(cast, _StyleUnder * 0.7h);
                half lit = Band(ndl) * cast;

                // Ambient light, flattened toward the sky so shaded sides stay one clean tone.
                half3 ambient = SampleSH(normalize(lerp(N, half3(0.0h, 1.0h, 0.0h), lerp(0.3h, 0.0h, _Natural))));
                // Mostly its brightness, little of its blue: a full-strength sky tint turned white coats and
                // white walls blue in shade (first build of this shader).
                ambient = lerp(ambient, dot(ambient, half3(0.2126h, 0.7152h, 0.0722h)).xxx, lerp(0.6h, 0.45h, _Natural));
                // The night's fill light is blue too, and it lights the coat as much as the moon does: graying the moon
                // alone barely changed a white coat (B1493, blue to red 1.77 before and 1.62 after in the stills).
                ambient = lerp(ambient, dot(ambient, half3(0.2126h, 0.7152h, 0.0722h)).xxx, _MoonGray);
                half3 shade = lerp(_ShadeTint.rgb, half3(1.0h, 1.0h, 1.0h), max(lit, _MoonGray));
                half3 light = sun.color * (lit * _SunGain) + ambient * shade;

            #if defined(_ADDITIONAL_LIGHTS)
                uint lightCount = GetAdditionalLightsCount();
                half3 lamps = 0.0h;
                LIGHT_LOOP_BEGIN(lightCount)
                    Light lamp = GetAdditionalLight(lightIndex, i.positionWS, half4(1, 1, 1, 1));
                    half toward = dot(N, lamp.direction);
                    half lampBand = lerp(smoothstep(-0.05h, 0.35h, toward), saturate((toward + 0.25h) * 0.8h), _Natural);
                    lamps += lamp.color * (lamp.distanceAttenuation * lamp.shadowAttenuation * lampBand);
                LIGHT_LOOP_END
                // A horse under a barn lamp (B1984, build 3766): the light rounds the body, and close to the lamp it levels
                // off, where it used to burn one bright orange spot into the back.
                light += lamps / (1.0h + 0.4h * _Natural * max(lamps.r, max(lamps.g, lamps.b)));
            #endif
                light += i.fogAndVertexLight.yzw;
                light += sun.color * (StyleCaustic(i.positionWS, N) * cast * 1.3h);

                half3 col = albedo * light;
                if (_Sway > 0.0h)
                    col += albedo * sun.color * saturate(dot(V, -sun.direction)) * 0.35h;   // sun shining through the blades

                // One drawn highlight on smooth surfaces (a horse's coat, tack, paint).
                half3 H = normalize(sun.direction + V);
                half ndh = saturate(dot(N, H));
                half spec = smoothstep(0.55h, 0.75h, pow(ndh, 28.0h));
                // _Natural (B1757): on a PC's large sharp picture the drawn highlight and rim, with their hard edges and
                // white color, showed as flat gray plastic patches that jumped about as a body moved. There the
                // highlight is broad, faint and without an edge, and the rim keeps the surface's own color.
                spec = lerp(spec, pow(ndh, 9.0h) * 0.25h, _Natural);
                col += sun.color * (spec * _Smoothness * _Sheen * lit * 0.6h);

            #if defined(_NORMALMAP)
                // Manes and tails (B1984): hair shines in a soft band across the strands, in the hair's own color, and
                // the band slides as the horse moves. Without it a tail was one flat tone, like cut paper. The hair
                // picture's strands run along its u axis, so the mesh tangent is the strand.
                if (_Strand > 0.0h)
                {
                    half along = dot(normalize(i.tangentWS.xyz), H);
                    half shine = pow(max(1.0h - along * along, 0.0h), 18.0h) * smoothstep(-0.35h, 0.45h, dot(meshN, sun.direction));
                    col += albedo * sun.color * (shine * cast * _Strand * 0.55h);
                }
            #endif

                // A rim of light on the sunlit side of the silhouette.
                half ndv = saturate(dot(N, V));
                half rim = smoothstep(0.58h, 0.86h, 1.0h - ndv) * smoothstep(-0.15h, 0.35h, ndl) * cast;
                half edge = 1.0h - ndv;
                rim = lerp(rim, edge * edge * edge * saturate(ndl) * cast * 0.5h, _Natural);
                col += lerp(albedo, half3(1.0h, 1.0h, 1.0h), lerp(0.55h, 0.06h, _Natural)) * sun.color * (rim * _Rim);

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
            #pragma multi_compile_local_fragment _ _ALPHATEST_ON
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
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };

            Varyings vert(Attributes input)
            {
                Varyings o = (Varyings)0;
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_TRANSFER_INSTANCE_ID(input, o);
                float3 positionWS = TransformObjectToWorld(Sway(input.positionOS.xyz));
                float3 normalWS = TransformObjectToWorldNormal(input.normalOS);
            #if defined(_CASTING_PUNCTUAL_LIGHT_SHADOW)
                float3 lightDirectionWS = normalize(_LightPosition - positionWS);
            #else
                float3 lightDirectionWS = _LightDirection;
            #endif
                float4 positionCS = TransformWorldToHClip(ApplyShadowBias(positionWS, normalWS, lightDirectionWS));
            #if UNITY_REVERSED_Z
                positionCS.z = min(positionCS.z, UNITY_NEAR_CLIP_VALUE);
            #else
                positionCS.z = max(positionCS.z, UNITY_NEAR_CLIP_VALUE);
            #endif
                o.positionCS = positionCS;
                o.uv = TRANSFORM_TEX(input.uv, _BaseMap);
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(i);
                ToonSample(i.uv);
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
            #pragma multi_compile_local_fragment _ _ALPHATEST_ON
            #pragma multi_compile_instancing

            struct Attributes
            {
                float4 positionOS : POSITION;
                float2 uv : TEXCOORD0;
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float2 uv : TEXCOORD0;
                float3 positionWS : TEXCOORD1;
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };

            Varyings vert(Attributes input)
            {
                Varyings o = (Varyings)0;
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_TRANSFER_INSTANCE_ID(input, o);
                o.positionWS = TransformObjectToWorld(Sway(input.positionOS.xyz));
                o.positionCS = TransformWorldToHClip(o.positionWS);
                o.uv = TRANSFORM_TEX(input.uv, _BaseMap);
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(i);
                ViewCut(i.positionWS, i.positionCS);
                ToonSample(i.uv);
                return i.positionCS.z;
            }
            ENDHLSL
        }
    }
    FallBack Off
}
