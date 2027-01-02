// The soft glare round a traffic signal's lit lamp after dark (B2408), beside the lamps of Signal.shader and in step with them.
// Each round lamp is four points in one place (the normal: the way the lamp faces; uv0: the corner; uv1: its crossing's place in
// the light cycle and which lamp it is, as in Signal.shader), spread out toward the camera here. A lamp that is off, one seen
// from behind, and all of them by day, stay one point and draw nothing.
Shader "CityLife/SignalGlare"
{
    Properties
    {
        _Wide ("Half the halo's width (m)", Float) = 0.5
        _Strength ("Strength", Float) = 0.9
        _Sheen ("Shine on the road", Float) = 0.035
        _RoadY ("Height of the road", Float) = 0
    }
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
                float _Sheen;
                float _RoadY;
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

        // The lamp's shine on the asphalt: a long soft streak on the road from under the lamp toward you.
        Pass
        {
            Name "Sheen"
            Tags { "LightMode" = "SRPDefaultUnlit" }
            Blend One One
            ZWrite Off
            ZTest LEqual
            Cull Off
            Offset -1, -1

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fog
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            CBUFFER_START(UnityPerMaterial)
                float _Wide;
                float _Strength;
                float _Sheen;
                float _RoadY;
            CBUFFER_END
            float _CitySignalTime;
            float _CityNight;              // 0 by day, 1 once it is dark (World.WorldLamps)


            float _Overcast;               // 1 in rain and snow (Ranch.RanchClock): a wet street shines more

            struct Attributes { float4 positionOS : POSITION; float3 normalOS : NORMAL; float2 uv : TEXCOORD0; float2 cycle : TEXCOORD1; };
            struct Varyings { float4 positionCS : SV_POSITION; float4 streak : TEXCOORD0; half3 color : TEXCOORD1; float3 ground : TEXCOORD2; };

            Varyings vert(Attributes v)
            {
                Varyings o;
                float3 lamp = TransformObjectToWorld(v.positionOS.xyz);
                float3 shines = normalize(TransformObjectToWorldDir(v.normalOS));
                // which lamp is lit: as in Signal.shader
                float code = v.cycle.y + 0.01;
                float second = step(7.5, code);
                float kind = floor(code - second * 8.0);
                float t = fmod(max(_CitySignalTime, 0.0) + v.cycle.x, 30.0) - second * 15.0;
                t = t < 0.0 ? t + 30.0 : t;
                bool on = (kind < 0.5 && t >= 12.0) || (kind > 0.5 && kind < 1.5 && t >= 9.0 && t < 12.0) || (kind > 1.5 && t < 9.0);
                half3 lit = kind < 0.5 ? half3(1.0, 0.035, 0.02) : kind < 1.5 ? half3(1.0, 0.32, 0.01) : half3(0.02, 1.0, 0.38);

                float road = _RoadY;
                float much = _Sheen * (1.0 + 2.5 * saturate(_Overcast)) * (on ? 1.0 : 0.0) * saturate(_CityNight) * smoothstep(0.15, 0.85, dot(shines, normalize(_WorldSpaceCameraPos - lamp)));
                half3 color = lit;
                // Where a mirror would show the lamp, and how the rough stones draw that out along the line of sight (B2428).
                float high = max(lamp.y - road, 0.1), eye = max(_WorldSpaceCameraPos.y - road, 0.1);
                float2 to = _WorldSpaceCameraPos.xz - lamp.xz;
                float far = max(length(to), 0.1);
                to /= far;
                float mirror = far * high / (high + eye);
                float run = min(far * 0.92, mirror * 3.5);
                float along = v.uv.y * 0.5 + 0.5, out_ = run * along;
                float wide = 0.16 + (far - out_) * 0.016 * (1.0 + 1.5 * along);   // rough stones spread it more the nearer it comes (B2547)
                float2 at = lamp.xz + to * out_ + float2(-to.y, to.x) * (v.uv.x * wide);
                // asphalt shines only at a low angle
                float low = 1.0 - saturate((high + eye) / sqrt(far * far + (high + eye) * (high + eye)) * 1.6);
                much *= low * low * saturate((90.0 - far) / 30.0);
                o.ground = float3(at, 0.0);
                float3 p = float3(at.x, road + 0.035, at.y);
                o.positionCS = much > 0.0005 ? TransformWorldToHClip(p) : float4(2.0, 2.0, 2.0, 1.0);
                o.ground.z = ComputeFogFactor(o.positionCS.z);
                o.streak = float4(v.uv.x * wide, wide, out_ / mirror, along);
                o.color = color * (half)much;
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                float across = i.streak.x / max(i.streak.y, 1e-4);
                float l = log(max(i.streak.z, 0.02));
                float edge = saturate(1.0 - across * across);
                float shape = exp(-across * across * 3.0) * edge * edge / (1.0 + 1.5 * i.streak.w) * exp(-l * l * 1.1) * saturate((1.0 - i.streak.w) * 5.0);
                // no road is equally smooth all over: the shine comes and goes along it (B2547)
                float2 g = i.ground.xy;
                shape *= 0.62 + 0.76 * (0.5 + 0.5 * sin(g.x * 1.7 + 1.4 * sin(g.y * 0.9)) * sin(g.y * 0.55 + 1.2 * sin(g.x * 1.1)));
                // the stones catch it one by one close by, and melt together farther off
                float2 cell = i.ground.xy * 55.0;
                float2 id = floor(cell);
                float stone = frac(sin(dot(id - 512.0 * floor(id / 512.0), float2(12.9898, 78.233))) * 43758.5453);
                float fine = saturate(1.4 - 1.6 * max(fwidth(cell.x), fwidth(cell.y)));
                shape *= lerp(1.0, 0.35 + 1.9 * stone * stone, fine);
                half3 c = i.color * (half)shape;
                c = MixFogColor(c, half3(0, 0, 0), i.ground.z);
                return half4(c, 1.0);
            }
            ENDHLSL
        }
    }
}
