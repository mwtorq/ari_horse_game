// The city's buildings after dark (B2116): their wall picture under the moon and the street lamps, and lit rooms behind some of the
// windows (CityRooms.hlsl). World.WorldLamps puts it on the four city wall materials at dusk and takes it off at dawn,
// in both looks. It keeps URP Lit's names for the wall picture and its color.
Shader "World/CityNight"
{
    Properties
    {
        _BaseMap ("Wall", 2D) = "white" {}
        _BaseColor ("Color", Color) = (1, 1, 1, 1)
        _Window ("Window: width, height, gap above, bars", Vector) = (0.5, 0.6, 0.17, 1)
        _Bays ("Bays and floors in the picture", Vector) = (4, 4, 0, 0)
        _Office ("Offices", Range(0, 1)) = 0
    }
    SubShader
    {
        Tags { "RenderType" = "Opaque" "Queue" = "Geometry" "RenderPipeline" = "UniversalPipeline" }

        HLSLINCLUDE
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
        TEXTURE2D(_BaseMap); SAMPLER(sampler_BaseMap);
        CBUFFER_START(UnityPerMaterial)
            float4 _BaseMap_ST;
            half4 _BaseColor;
            float4 _Window;
            float4 _Bays;
            half _Office;
        CBUFFER_END
        ENDHLSL

        Pass
        {
            Name "ForwardLit"
            Tags { "LightMode" = "UniversalForward" }
            Cull Back
            ZWrite On

            HLSLPROGRAM
            #pragma target 3.5
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile _ _ADDITIONAL_LIGHTS_VERTEX _ADDITIONAL_LIGHTS
            #pragma multi_compile _ _CLUSTER_LIGHT_LOOP
            #pragma multi_compile_fog
            #pragma multi_compile_instancing
            #include "CityRooms.hlsl"

            float _CityNight;       // 0 by day, 1 once it is dark (World.WorldLamps)
            float _CityAwake;       // the part of the windows that are lit at this hour

            // The street's own lamps on the walls (B2479): only the few nearest the viewer are real lights, so down every street the
            // walls stood evenly gray from the sidewalk to the roof. Warm at the foot, gone by the sixth floor or so, and stronger
            // toward the crossings, where the lamps are. The city's blocks lie on one 74 m grid.
            half3 StreetWash(float3 at, half3 N)
            {
                float high = max(at.y - UNITY_MATRIX_M._m13, 0.0);
                float2 q = at.xz - float2(2562.0, 3424.0);
                q = abs(q - 74.0 * floor(q / 74.0 + 0.5)) / 37.0;
                float corner = min(q.x, q.y);                               // 0 in the middle of a side, near 1 at a crossing
                float wash = exp(-high / 8.5) * smoothstep(0.0, 1.2, high + 0.5) + 0.10 * exp(-high / 22.0);
                float3 away = at - _WorldSpaceCameraPos;
                float far = smoothstep(25.0, 80.0, length(away.xz));         // the real lights do this close by
                return half3(1.0, 0.70, 0.42) * (half)(0.95 * wash * lerp(0.72, 1.12, corner * corner) * lerp(0.35, 1.0, far) * (1.0 - abs(N.y)));
            }

            struct Attributes { float4 positionOS : POSITION; float3 normalOS : NORMAL; float2 uv : TEXCOORD0; UNITY_VERTEX_INPUT_INSTANCE_ID };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float2 uv : TEXCOORD0;
                float3 positionWS : TEXCOORD1;
                half3 normalWS : TEXCOORD2;
                half4 fogAndVertexLight : TEXCOORD3;
                nointerpolation float seed : TEXCOORD4;
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };

            Varyings vert(Attributes input)
            {
                Varyings o = (Varyings)0;
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_TRANSFER_INSTANCE_ID(input, o);
                o.positionWS = TransformObjectToWorld(input.positionOS.xyz);
                o.positionCS = TransformWorldToHClip(o.positionWS);
                o.normalWS = TransformObjectToWorldNormal(input.normalOS);
                o.uv = TRANSFORM_TEX(input.uv, _BaseMap);
                o.fogAndVertexLight = half4(ComputeFogFactor(o.positionCS.z), VertexLighting(o.positionWS, o.normalWS));
                // the building and the side of it, so no two walls show the same windows lit
                float2 spot = floor(float2(UNITY_MATRIX_M._m03, UNITY_MATRIX_M._m23) * 0.25);
                float side = floor(dot(input.normalOS, float3(3.0, 1.0, 5.0)) + 8.5);
                o.seed = fmod(abs(spot.x * 7.0 + spot.y * 13.0), 251.0) + side * 17.0;
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(i);
                half3 albedo = SAMPLE_TEXTURE2D(_BaseMap, sampler_BaseMap, i.uv).rgb * _BaseColor.rgb;
                half3 N = normalize(i.normalWS);
                Light moon = GetMainLight();
                half3 light = moon.color * saturate(dot(N, moon.direction)) + SampleSH(N) + i.fogAndVertexLight.yzw + StreetWash(i.positionWS, N) * (half)_CityNight;
            #if defined(_ADDITIONAL_LIGHTS)
                InputData inputData = (InputData)0;                 // the light loop reads these two fields
                inputData.positionWS = i.positionWS;
                inputData.normalizedScreenSpaceUV = GetNormalizedScreenSpaceUV(i.positionCS);
                uint lightCount = GetAdditionalLightsCount();
                LIGHT_LOOP_BEGIN(lightCount)
                    Light lamp = GetAdditionalLight(lightIndex, i.positionWS);
                    light += lamp.color * (lamp.distanceAttenuation * saturate(dot(N, lamp.direction)));
                LIGHT_LOOP_END
            #endif
                float3 col = albedo * light;
                float2 wall = i.uv * _Bays.xy;
                float2 dx = ddx(wall), dy = ddy(wall);
                if (abs(N.y) < 0.5 && _CityNight > 0.01)
                {
                    float3 right = normalize(cross(float3(0.0, 1.0, 0.0), (float3)N));
                    // which way along the wall the bays count
                    float way = dx.x * dot(ddx(i.positionWS), right) + dy.x * dot(ddy(i.positionWS), right);
                    float3 look = normalize(i.positionWS - _WorldSpaceCameraPos);
                    float wide = 4.0 / max(_Bays.x, 1.0);               // a narrow office bay is half as wide as it is high
                    float3 ray = float3(dot(look, right) * (way < 0.0 ? -1.0 : 1.0) / wide, look.y, max(-dot(look, (float3)N), 0.02));
                    if (_Window.x > 0.9 && wall.y < 2.0)                // the big panes at a building's foot: its hall (B2466)
                    {
                        // from inside, the back of the pane is dark glass; the sky painted in it is for the day
                        col *= 0.3;
                        float2 away = i.positionWS.xz - float2(UNITY_MATRIX_M._m03, UNITY_MATRIX_M._m23);
                        if (dot(away, (float2)N.xz) > 0.0)
                            col += HallLight(wall * float2(13.6 / max(_Bays.x, 1.0), 3.4), float3(ray.x * wide, ray.yz), floor(i.seed / 17.0), (abs(dx) + abs(dy)) * float2(13.6 / max(_Bays.x, 1.0), 3.4), _CityAwake) * _CityNight;
                    }
                    else col += RoomLight(wall, _Window, ray, i.seed, _CityAwake, _Office, abs(dx) + abs(dy), wide) * _CityNight;
                }
                return half4(MixFog(col, i.fogAndVertexLight.x), 1.0h);
            }
            ENDHLSL
        }

        Pass
        {
            Name "ShadowCaster"
            Tags { "LightMode" = "ShadowCaster" }
            ZWrite On
            ColorMask 0
            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_instancing
            float3 _LightDirection;
            struct Attributes { float4 positionOS : POSITION; float3 normalOS : NORMAL; UNITY_VERTEX_INPUT_INSTANCE_ID };
            float4 vert(Attributes input) : SV_POSITION
            {
                UNITY_SETUP_INSTANCE_ID(input);
                float4 p = TransformWorldToHClip(ApplyShadowBias(TransformObjectToWorld(input.positionOS.xyz), TransformObjectToWorldNormal(input.normalOS), _LightDirection));
            #if UNITY_REVERSED_Z
                p.z = min(p.z, UNITY_NEAR_CLIP_VALUE);
            #else
                p.z = max(p.z, UNITY_NEAR_CLIP_VALUE);
            #endif
                return p;
            }
            half4 frag() : SV_Target { return 0; }
            ENDHLSL
        }

        Pass
        {
            Name "DepthOnly"
            Tags { "LightMode" = "DepthOnly" }
            ZWrite On
            ColorMask R
            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_instancing
            struct Attributes { float4 positionOS : POSITION; UNITY_VERTEX_INPUT_INSTANCE_ID };
            float4 vert(Attributes input) : SV_POSITION
            {
                UNITY_SETUP_INSTANCE_ID(input);
                return TransformObjectToHClip(input.positionOS.xyz);
            }
            half4 frag(float4 p : SV_POSITION) : SV_Target { return p.z; }
            ENDHLSL
        }
    }
    FallBack Off
}
