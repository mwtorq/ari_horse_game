// The hidden waterfall's falling water, foam and mist (B1984: it was solid ropes that read as hanging candles).
// One material; the mesh (FallWater, built by Tools/world/build_town_art.py fall_water) says what each point is, in uv0:
//   x = 4 * part + 2 + across (-1 at the left edge, 1 at the right), y = meters
//   part 0: the sheet of water, y = meters fallen from the lip
//   part 1: loose threads in front of it and off the ledges, y = meters fallen
//   part 2: mist, y = 0 at the water to 1 where it has gone
//   part 3: foam on the pool, across = the angle / pi, y = 0 in the middle to 1 at its ragged edge
// The water speeds up as it falls, so its threads are long at the foot and short at the lip, and it thins and tears as it
// drops. Texture falls_mask.png: red = threads, green = bands, blue = foam. No depth or color buffer reads: cheap enough
// for the 3 GB iPad. It is drawn after the pool's water, or the pool would cover the foam.
Shader "World/FallWater"
{
    Properties
    {
        _BaseMap ("Threads, bands, foam", 2D) = "gray" {}
        _BaseColor ("White water", Color) = (0.93, 0.96, 0.97, 1)
        _Thin ("Thin water", Color) = (0.42, 0.53, 0.56, 1)
    }
    SubShader
    {
        Tags { "RenderType" = "Transparent" "Queue" = "Transparent+20" "RenderPipeline" = "UniversalPipeline" }
        Pass
        {
            Name "ForwardLit"
            Tags { "LightMode" = "UniversalForward" }
            Blend SrcAlpha OneMinusSrcAlpha
            ZWrite Off
            Cull Off

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
            #pragma multi_compile_fog
            #pragma multi_compile_instancing
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

            TEXTURE2D(_BaseMap);
            SAMPLER(sampler_BaseMap);
            CBUFFER_START(UnityPerMaterial)
                float4 _BaseMap_ST;
                half4 _BaseColor;
                half4 _Thin;
            CBUFFER_END

            struct Attributes { float4 positionOS : POSITION; float2 uv : TEXCOORD0; UNITY_VERTEX_INPUT_INSTANCE_ID };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float3 positionWS : TEXCOORD0;
                float2 uv : TEXCOORD1;
                half fogFactor : TEXCOORD2;
            };

            Varyings vert(Attributes input)
            {
                Varyings o;
                UNITY_SETUP_INSTANCE_ID(input);
                VertexPositionInputs p = GetVertexPositionInputs(input.positionOS.xyz);
                o.positionCS = p.positionCS;
                o.positionWS = p.positionWS;
                o.uv = input.uv;
                o.fogFactor = ComputeFogFactor(p.positionCS.z);
                return o;
            }

            float3 Mask(float2 p)
            {
                return SAMPLE_TEXTURE2D(_BaseMap, sampler_BaseMap, p).rgb;
            }

            // How white (x) and how solid (y) the water is at a point.
            float2 Water(float2 uv, float time)
            {
                float part = floor(uv.x * 0.25);
                float across = uv.x - part * 4.0 - 2.0;
                float side = abs(across);
                if (part < 1.5)
                {
                    float fall = max(uv.y, 0.0);
                    float since = (sqrt(4.0 + 19.6 * fall) - 2.0) / 9.8;             // seconds since this water left the lip
                    float x = across * (part < 0.5 ? 0.62 : 0.24) + part * 0.37;
                    x += 0.002 * sin(fall * 1.1 + across * 5.0 - time * 2.3) + 0.0016 * sin(fall * 2.7 - across * 9.0 - time * 3.1);  // the threads wander
                    float3 a = Mask(float2(x, (since - time) * 0.62));
                    float3 b = Mask(float2(x * 1.9 + 0.31, (since - time * 0.94) * 0.85 + 0.43));
                    float thread = a.r * 0.55 + b.r * 0.45;
                    float body = a.g * 0.55 + b.g * 0.45;
                    float torn = saturate(fall / 13.0);
                    // It hung like combed hair from a square-cut top (build 3770): long smooth threads from lip to pool. Falling
                    // water breaks up as it gains speed, so short bursts of white now race down through the threads, more of
                    // them lower down; the edges fray, and at the lip it comes out between the stones here and there.
                    float burst = Mask(float2(x * 1.3 + 0.17, (since - time * 0.97) * 1.5)).b * 0.5 + Mask(float2(x * 2.7 + 0.6, (since - time * 0.9) * 2.6)).b * 0.5;
                    burst = (burst - 0.5) * (0.35 + torn);
                    float edge = smoothstep(0.5 - 0.14 * torn, 1.0, side + 0.22 * (body - 0.5) + 0.1 * (thread - 0.5));          // the sheet breaks into threads toward its edges
                    float hold = part < 0.5 ? 1.02 - 0.2 * torn : 0.5 - 0.1 * torn;
                    float solid = smoothstep(0.0, 0.5, hold * (0.55 + 0.45 * body) + 0.36 * thread + 0.5 * burst - 0.42 - 0.95 * edge);
                    solid *= smoothstep(1.0, 0.9, side) * (part < 0.5 ? 0.95 : 0.8 * smoothstep(0.0, 0.5, fall));
                    solid *= smoothstep(0.0, 0.7, fall + 0.9 * (body - 0.5) + 0.5 * (thread - 0.5) - 0.25 * side + 0.25);
                    float white = saturate(0.3 + 0.36 * thread + 0.36 * body + 0.7 * burst + 0.12 * torn);
                    return float2(white, solid);
                }
                if (part < 2.5)
                {
                    float3 a = Mask(float2(across * 0.35 + time * 0.021, uv.y * 0.3 - time * 0.055));
                    float3 b = Mask(float2(across * 0.6 - time * 0.017, uv.y * 0.55 - time * 0.09));
                    float puff = smoothstep(0.1, 1.0, a.g * 0.6 + b.g * 0.4);
                    float soft = (1.0 - side * side) * (1.0 - side * side);
                    return float2(0.95, 0.62 * puff * soft * (1.0 - uv.y) * (1.0 - uv.y) * smoothstep(0.0, 0.1, uv.y));
                }
                float ang = across * 3.14159;
                float2 p = float2(cos(ang), sin(ang)) * uv.y;                        // foam: seen from above, drifting outward
                float2 away = p / max(uv.y, 0.05);
                // Two pictures that each drift out a little and start again while the other one shows. One that drifted on
                // and on was drawn out into a star of spikes after a few seconds (build 3765).
                float2 run = frac(time * 0.22 + float2(0.0, 0.5));
                float turn = abs(run.x * 2.0 - 1.0);
                float3 f = Mask(p * 0.62 - away * run.x * 0.2);
                float3 g = Mask(p * 0.62 - away * run.y * 0.2 + 0.37);
                float net = lerp(f.b, g.b, turn);
                float keep = smoothstep(uv.y * 1.05 - 0.22, uv.y * 1.05 + 0.16, net);
                return float2(0.72 + 0.28 * net, keep * smoothstep(1.0, 0.8, uv.y) * 0.92);
            }

            half4 frag(Varyings i) : SV_Target
            {
                float2 w = Water(i.uv, _Time.y);
                Light sun = GetMainLight(TransformWorldToShadowCoord(i.positionWS));
                // water scatters the light that falls on it, so it takes the sun from any side and the sky from above
                half3 lit = SampleSH(half3(0, 1, 0)) + sun.color * (0.34h * sun.shadowAttenuation * sun.distanceAttenuation);
                half3 col = lerp(_Thin.rgb, _BaseColor.rgb, (half)w.x) * lit;
                col = MixFog(col, i.fogFactor);
                return half4(col, (half)w.y);
            }
            ENDHLSL
        }
    }
    FallBack Off
}
