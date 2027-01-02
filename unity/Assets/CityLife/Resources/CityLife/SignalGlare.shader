// The soft glare round a traffic signal's lit lamp after dark (B2408), beside the lamps of Signal.shader and in step with them.
// Each round lamp is four points in one place (the normal: the way the lamp faces; uv0: the corner; uv1: its crossing's place in
// the light cycle and which lamp it is, as in Signal.shader), spread out toward the camera here. A lamp that is off, one seen
// from behind, and all of them by day, stay one point and draw nothing.
Shader "CityLife/SignalGlare"
{
    Properties { _Wide ("Half the halo's width (m)", Float) = 0.5 _Strength ("Strength", Float) = 0.9 }
    SubShader
    {
        Tags { "RenderPipeline" = "UniversalPipeline" "Queue" = "Transparent+20" "RenderType" = "Transparent" "IgnoreProjector" = "True" "DisableBatching" = "True" }
        Pass
        {
            Name "Glare"
            Tags { "LightMode" = "UniversalForward" }
            Blend One One
            ZWrite Off
            ZTest LEqual
            Cull Off

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fog
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            CBUFFER_START(UnityPerMaterial)
                float _Wide;
                float _Strength;
            CBUFFER_END
            float _CitySignalTime;
            float _CityNight;              // 0 by day, 1 once it is dark (World.WorldLamps)

            struct Attributes { float4 positionOS : POSITION; float3 normalOS : NORMAL; float2 uv : TEXCOORD0; float2 cycle : TEXCOORD1; };
            struct Varyings { float4 positionCS : SV_POSITION; float2 uv : TEXCOORD0; half3 color : TEXCOORD1; float fog : TEXCOORD2; };

            Varyings vert(Attributes v)
            {
                Varyings o;
                // which lamp is lit: as in Signal.shader
                float code = v.cycle.y + 0.01;
                float second = step(7.5, code);
                float kind = floor(code - second * 8.0);
                float t = fmod(max(_CitySignalTime, 0.0) + v.cycle.x, 30.0) - second * 15.0;
                t = t < 0.0 ? t + 30.0 : t;
                bool on = (kind < 0.5 && t >= 12.0) || (kind > 0.5 && kind < 1.5 && t >= 9.0 && t < 12.0) || (kind > 1.5 && t < 9.0);
                half3 lit = kind < 0.5 ? half3(1.0, 0.035, 0.02) : kind < 1.5 ? half3(1.0, 0.32, 0.01) : half3(0.02, 1.0, 0.38);

                float3 lamp = TransformObjectToWorld(v.positionOS.xyz);
                float3 shines = normalize(TransformObjectToWorldDir(v.normalOS));
                float3 away = _WorldSpaceCameraPos - lamp;
                float far = max(length(away), 0.1);
                away /= far;
                float much = (on ? 1.0 : 0.0) * saturate(_CityNight) * smoothstep(0.15, 0.85, dot(shines, away)) * _Strength;
                float wide = much > 0.002 ? max(_Wide, far * 0.008) : 0.0;
                float3 right = normalize(float3(UNITY_MATRIX_V[0][0], UNITY_MATRIX_V[0][1], UNITY_MATRIX_V[0][2]));
                float3 up = normalize(float3(UNITY_MATRIX_V[1][0], UNITY_MATRIX_V[1][1], UNITY_MATRIX_V[1][2]));
                // in front of its own hood, which stands out about 25 cm
                float3 at = lamp + away * min(0.35, far * 0.3) + (right * v.uv.x + up * v.uv.y) * wide;
                o.positionCS = TransformWorldToHClip(at);
                o.uv = v.uv;
                o.color = lit * (half)much;
                o.fog = ComputeFogFactor(o.positionCS.z);
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                float r2 = dot(i.uv, i.uv);
                float edge = saturate(1.0 - r2);
                half3 c = i.color * (0.55 * exp(-r2 * 16.0) * edge + 0.10 * edge * edge * edge);
                c = MixFogColor(c, half3(0, 0, 0), i.fog);
                return half4(c, 1.0);
            }
            ENDHLSL
        }
    }
}
