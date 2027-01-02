// A city bus's windows after dark (B2348): the lit inside behind the glass. The picture of the inside (Bus_Windows.jpg,
// Tools/city/build_bus_windows.py) was glued to the panes, so from along the street the riders were squeezed into thin strips.
// Here it stands a little way inside the bus, so it slides behind the window posts as you pass; looking up into the bus you see
// its lit ceiling, and at a flat angle the glass mirrors the street and its lit windows instead. CityCar puts this on the glass at dusk.
// By day (_Day 1, B2551) the same riders sit in the dim behind tinted glass, lit by what daylight comes in, and the panes mirror the
// houses along the street and the sky, as the cars do. The picture used by day before had a sky painted into it.
Shader "CityLife/BusGlassNight"
{
    Properties
    {
        _BaseMap ("Inside", 2D) = "black" {}
        _BaseColor ("Light", Color) = (0.9, 0.84, 0.72, 1)
        _Deep ("How far in the picture stands (m)", Float) = 0.6
        _Day ("By day", Float) = 0
    }
    SubShader
    {
        Tags { "RenderPipeline" = "UniversalPipeline" "Queue" = "Geometry" "RenderType" = "Opaque" }

        HLSLINCLUDE
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
        CBUFFER_START(UnityPerMaterial)
            float4 _BaseMap_ST;
            half4 _BaseColor;
            float _Deep;
            float _Day;
        CBUFFER_END
        TEXTURE2D(_BaseMap); SAMPLER(sampler_BaseMap);
        ENDHLSL

        Pass
        {
            Name "Glass"
            Tags { "LightMode" = "UniversalForward" }
            Cull Back

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fog

            struct Attributes { float4 positionOS : POSITION; float3 normalOS : NORMAL; float2 uv : TEXCOORD0; };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float2 uv : TEXCOORD0;
                float3 placeOS : TEXCOORD1;
                float3 normalOS : TEXCOORD2;
                float fog : TEXCOORD3;
            };

            Varyings vert(Attributes v)
            {
                Varyings o;
                o.positionCS = TransformObjectToHClip(v.positionOS.xyz);
                o.uv = v.uv;
                o.placeOS = v.positionOS.xyz;
                o.normalOS = v.normalOS;
                o.fog = ComputeFogFactor(o.positionCS.z);
                return o;
            }

            #include "StreetMirror.hlsl"

            half _CityGlow;                                     // 1 on the city's streets after dark (B2432), set by the day clock

            half4 frag(Varyings i) : SV_Target
            {
                float3 n = normalize(i.normalOS);                                     // the bus's own axes: x to the curb, y up, z ahead
                float3 look = normalize(i.placeOS - TransformWorldToObject(_WorldSpaceCameraPos));
                float straight = saturate(-dot(look, n));                             // 1 looking straight in
                float2 uv = i.uv;
                half3 col;
                float2 dx = ddx(uv), dy = ddy(uv);
                if (abs(n.x) > 0.9)
                {
                    // Each side has a row of the sheet: 12 m of bus across, y 0.4 to 3.0 over 384 of its 1024 lines.
                    float3 in_ = look * (_Deep / max(straight, 0.2));
                    float top = n.x > 0.0 ? 1.0 : 0.625;
                    uv.x = clamp(uv.x + in_.z / 12.0, 0.004, 0.996);
                    float high = uv.y + in_.y * (0.375 / 2.6);
                    float roof = top - 0.0165;                                        // y 2.885, under the ceiling's edge
                    uv.y = clamp(high, top - 0.37, roof);
                    col = SAMPLE_TEXTURE2D_GRAD(_BaseMap, sampler_BaseMap, uv, dx, dy).rgb;
                    float over = (high - roof) / 0.006;
                    if (over > 0.0)
                    {
                        // over the far edge: the ceiling, with its strip of lamps
                        float lamp = step(0.08, frac(uv.x * 9.0)) * step(1.5, over) * step(over, 7.0);
                        col = lerp(half3(0.34, 0.33, 0.30), half3(1.0, 0.98, 0.92), lamp);
                    }
                }
                else col = SAMPLE_TEXTURE2D(_BaseMap, sampler_BaseMap, uv).rgb;
                float away = 1.0 - straight;
                half mirror = saturate(lerp(0.08, 0.20, _Day) + 0.9 * away * away * away * away * away);      // both faces of the pane, and its tint
                // the street over there, in panes that are never quite flat (B2548)
                float3 place = TransformObjectToWorld(i.placeOS), away_ = normalize(_WorldSpaceCameraPos - place);
                float3 wn = normalize(TransformObjectToWorldNormal(n) + float3(0.0, 0.003 * sin(i.placeOS.z * 2.1 + i.placeOS.y), 0.0));
                float3 to = reflect(-away_, wn);
                half3 over_, inside = _BaseColor.rgb;
                if (_Day > 0.5)
                {
                    Light sun = GetMainLight();
                    half3 up = SampleSH(half3(0.0h, 1.0h, 0.0h));
                    half3 sky = up * lerp(1.55h, 0.8h, sqrt(saturate((half)to.y)));
                    half3 wall = up * 0.6h + sun.color * (0.45h * saturate(dot(sun.direction.xz, -to.xz / max(length(to.xz), 1e-3))));
                    over_ = lerp(0.11h * (up + sun.color * saturate(sun.direction.y)), DayStreet(to, place, UNITY_MATRIX_M._m13, half2(0.03h, 0.03h), wall, sky), smoothstep(-0.03, 0.01, to.y));
                    inside *= up;
                }
                else over_ = SampleSH(wn) * 0.35 + LitStreet(to, place, UNITY_MATRIX_M._m13, half2(0.03h, 0.03h)) * _CityGlow;
                col = col * inside * (1.0 - mirror) + over_ * mirror;
                return half4(MixFog(col, i.fog), 1.0);
            }
            ENDHLSL
        }

        Pass
        {
            Name "ShadowCaster"
            Tags { "LightMode" = "ShadowCaster" }
            Cull Back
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

            struct Attributes { float4 positionOS : POSITION; float3 normalOS : NORMAL; UNITY_VERTEX_INPUT_INSTANCE_ID };
            struct Varyings { float4 positionCS : SV_POSITION; };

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
                float4 positionCS = TransformWorldToHClip(ApplyShadowBias(positionWS, normalWS, lightDirectionWS));
            #if UNITY_REVERSED_Z
                positionCS.z = min(positionCS.z, UNITY_NEAR_CLIP_VALUE);
            #else
                positionCS.z = max(positionCS.z, UNITY_NEAR_CLIP_VALUE);
            #endif
                o.positionCS = positionCS;
                return o;
            }

            half4 frag(Varyings i) : SV_Target { return 0; }
            ENDHLSL
        }

        Pass
        {
            Name "DepthOnly"
            Tags { "LightMode" = "DepthOnly" }
            ZWrite On
            ColorMask R
            Cull Back
            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            float4 vert(float4 positionOS : POSITION) : SV_POSITION { return TransformObjectToHClip(positionOS.xyz); }
            half4 frag(float4 p : SV_POSITION) : SV_Target { return p.z; }
            ENDHLSL
        }
    }
    FallBack Off
}
