// The lamps of the city's traffic signals (B2056): each lamp glows or stays dark by itself, in step with its crossing's
// light cycle (City.CityLife: 30 s, the first 12 s green for traffic along x, the amber in its last 3 s, then 15 s on
// for traffic along z). No script touches a lamp: CityLife sets _CitySignalTime to Time.time each frame, and each
// lamp's vertices carry its crossing's place in the cycle (uv1.x) and which lamp it is (uv1.y: 0 red, 1 amber, 2 green,
// 3 and 4 walk heads, plus 8 when it signals for the z way). uv0 is the place on the lamp's face, -1 to 1.
// The walk heads show the walking person for the first 5 s of the green beside them, then a flashing hand until the
// green ends, then a steady hand. The pictures are white on black in _Icons: the hand on the left, the person on the right.
Shader "CityLife/Signal"
{
    Properties { _Icons ("Walk pictures", 2D) = "black" {} }
    SubShader
    {
        Tags { "RenderPipeline" = "UniversalPipeline" "Queue" = "Geometry" "RenderType" = "Opaque" "IgnoreProjector" = "True" }
        Pass
        {
            Name "Lamps"
            Tags { "LightMode" = "UniversalForward" }
            Cull Back
            ZWrite On
            ZTest LEqual

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fog
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            TEXTURE2D(_Icons);
            SAMPLER(sampler_Icons);
            float _CitySignalTime;
            float _CityNight;              // 0 by day, 1 once it is dark (World.WorldLamps)

            struct Attributes { float4 positionOS : POSITION; float2 uv : TEXCOORD0; float2 cycle : TEXCOORD1; };
            struct Varyings { float4 positionCS : SV_POSITION; float2 uv : TEXCOORD0; float2 cycle : TEXCOORD1; float fog : TEXCOORD2; };

            Varyings vert(Attributes v)
            {
                Varyings o;
                o.positionCS = TransformObjectToHClip(v.positionOS.xyz);
                o.uv = v.uv;
                o.cycle = v.cycle;
                o.fog = ComputeFogFactor(o.positionCS.z);
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                float code = i.cycle.y + 0.01;
                float second = step(7.5, code);
                float kind = floor(code - second * 8.0);
                float t = fmod(max(_CitySignalTime, 0.0) + i.cycle.x, 30.0) - second * 15.0;
                t = t < 0.0 ? t + 30.0 : t;
                half3 c;
                if (kind < 2.5)
                {
                    // 12 s green (the last 3 amber), then red
                    float span = length(i.uv);
                    float r2 = saturate(span * span);
                    bool on = (kind < 0.5 && t >= 12.0) || (kind > 0.5 && kind < 1.5 && t >= 9.0 && t < 12.0) || (kind > 1.5 && t < 9.0);
                    half3 lit = kind < 0.5 ? half3(2.5, 0.05, 0.025) : kind < 1.5 ? half3(2.3, 0.62, 0.012) : half3(0.02, 1.85, 0.66);
                    // A lens that is off only shows by the daylight on it: after dark the red and green ones still glowed, as if
                    // all three lamps were on at once (build 3769, B2341).
                    half off = lerp(1.0, 0.1, saturate(_CityNight));
                    half3 dark = kind < 0.5 ? half3(0.075, 0.012, 0.01) : kind < 1.5 ? half3(0.075, 0.05, 0.01) : half3(0.01, 0.06, 0.045);
                    // an LED lamp: even, a little brighter in the middle; a dark lens shows a soft highlight at the top
                    c = on ? lit * (1.0 - 0.3 * r2) : (dark + half3(0.05, 0.05, 0.05) * saturate(i.uv.y * 1.5 - 0.6) * (1.0 - r2)) * off;
                    // the inside of the hood (uv longer than 1): the lit lamp's light on it, fading toward its edge
                    float shine = saturate(2.5 - span);
                    half3 hood = on ? lit * (0.03 + 0.2 * shine * shine) : half3(0.012, 0.012, 0.013) * off;
                    c = span > 1.25 ? hood : c;
                }
                else
                {
                    bool walk = t < 5.0;
                    bool hand = !walk && (t >= 12.0 || frac(t) < 0.5);
                    float2 uv = float2((i.uv.x * 0.5 + 0.5) * 0.5 + (walk ? 0.5 : 0.0), i.uv.y * 0.5 + 0.5);
                    half m = SAMPLE_TEXTURE2D(_Icons, sampler_Icons, uv).r;
                    half3 tint = walk ? half3(1.6, 1.65, 1.6) : half3(2.1, 0.5, 0.06);
                    half off = lerp(1.0, 0.1, saturate(_CityNight));
                    half glow = (walk || hand) ? 1.0 : 0.05 * off;
                    c = lerp(half3(0.012, 0.012, 0.012) * off, tint * glow, m);
                }
                c = MixFog(c, i.fog);
                return half4(c, 1.0);
            }
            ENDHLSL
        }
    }
}
