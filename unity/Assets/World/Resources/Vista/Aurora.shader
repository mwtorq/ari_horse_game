// The northern lights over Aurora Lookout (B1689): curtains of light hung over the north half of the sky, folding
// slowly, green along the foot with a pink hem where they are brightest, and rays that fade up through teal to violet.
// The mesh (World.WorldAurora) is flat strips of numbers, not a shape: position = (along the curtain 0 to 1, height 0
// to 1, which curtain), uv.x = which of the thin sheets that make a curtain soft. The vertex shader folds them in "sky
// space", with the viewer at the center and the foot of the lights 0.85 up, so they behave like something 100 km up:
// they never come closer as you ride. Added onto the sky and drawn at the far plane, behind all land and trees.
Shader "World/Aurora"
{
    SubShader
    {
        Tags { "RenderPipeline" = "UniversalPipeline" "Queue" = "Transparent-400" "RenderType" = "Transparent" "IgnoreProjector" = "True" }
        Pass
        {
            Name "Aurora"
            Tags { "LightMode" = "UniversalForward" }
            Blend One One
            ZWrite Off
            ZTest LEqual
            Cull Off

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma target 3.0
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            float _Clock;        // seconds since the lights came out, plus the night's own offset
            float _Strength;     // 0 to 1

            struct Attributes { float4 positionOS : POSITION; float2 uv : TEXCOORD0; };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float4 at : TEXCOORD0;      // along (sky units), height, curtain, sheet
                float up : TEXCOORD1;       // sine of the angle above the horizon
            };

            // How far the curtain c swings toward or away from you at x: slow wide folds with small quick ones on them.
            float Fold(float x, float c)
            {
                float t = _Clock * 0.05;
                float w = x + 0.55 * sin(x * 1.7 + t * 0.9 + c * 2.1) + 0.22 * sin(x * 4.3 - t * 1.3 + c * 4.7);
                return 0.62 * sin(w * 0.9 + c * 1.7 + t * 0.35) + 0.34 * sin(w * 2.3 - t * 0.8 + c * 3.1)
                     + 0.15 * sin(w * 5.9 + t * 1.7 + c) + 0.055 * sin(w * 13.1 - t * 2.6 + c * 5.0);
            }

            Varyings vert(Attributes v)
            {
                Varyings o;
                float h = v.positionOS.y, c = v.positionOS.z, sheet = v.uv.x;
                float s = v.positionOS.x * 2.0 - 1.0, a = abs(s);
                float x = sign(s) * (a * 2.6 + a * a * a * 3.2);                    // more folds near the middle
                // three curtains to the north, one behind the other, and a faint one overhead
                float away = c < 0.5 ? 1.35 : c < 1.5 ? 2.7 : c < 2.5 ? 4.9 : 0.3;
                float depth = away + Fold(x, c) * (0.55 + (c < 2.5 ? 0.18 * c : 0.0)) - 0.025 * x * x + sheet * 0.03;
                float side = x + 0.28 * sin(depth * 2.2 + _Clock * 0.03 + c) + 0.12 * cos(x * 7.0 + _Clock * 0.06 + c * 2.0);
                float3 p = float3(side + h * 0.05, 0.85 + h * (1.0 + 0.12 * c), depth + h * 0.10);      // +z is north
                o.at = float4(x, h, c, sheet);
                o.up = p.y / length(p);
                o.positionCS = mul(UNITY_MATRIX_VP, float4(_WorldSpaceCameraPos.xyz + p * 50.0, 1.0));
                #if UNITY_REVERSED_Z
                    o.positionCS.z = o.positionCS.w * 0.000001;
                #else
                    o.positionCS.z = o.positionCS.w * 0.999999;
                #endif
                return o;
            }

            float Hash(float n) { return frac(sin(n * 91.345 + 4.1) * 437.585); }
            float Noise(float x)
            {
                float i = floor(x), f = frac(x);
                f = f * f * (3.0 - 2.0 * f);
                return lerp(Hash(i), Hash(i + 1.0), f);
            }

            half4 frag(Varyings i) : SV_Target
            {
                float c = i.at.z, x = i.at.x + c * 13.7, h = i.at.y, sheet = i.at.w;
                float fine = Noise(x * 21.0 + sheet * 0.35 + _Clock * 0.22) * 0.7 + Noise(x * 47.0 + sheet * 0.8 - _Clock * 0.31) * 0.3;
                float mid = Noise(x * 7.0 + _Clock * 0.10 + 3.0);
                float bright = smoothstep(0.10, 0.68, Noise(x * 1.3 - _Clock * 0.045 + c * 7.0));      // where the curtain flares
                float rays = lerp(0.55, 1.0, fine) * lerp(0.45, 1.0, mid);
                float tall = 0.30 + 0.70 * mid * lerp(0.6, 1.0, fine) * lerp(0.5, 1.0, bright);
                float lift = h - 0.04 * Noise(x * 3.0 + _Clock * 0.1);
                float y = max(lift, 0.0) / tall;
                float body = smoothstep(0.0, 0.07, lift) * exp(-y * 2.6) * (1.0 - smoothstep(0.75, 1.0, h));
                float high = smoothstep(0.10, 0.55, y) * exp(-y * 1.25) * (1.0 - smoothstep(0.7, 1.0, h)) * smoothstep(0.0, 0.1, h);
                float hem = smoothstep(0.0, 0.03, lift) * (1.0 - smoothstep(0.03, 0.09, lift));

                float3 green = float3(0.20, 1.0, 0.46), teal = float3(0.12, 0.74, 0.66);
                float3 violet = float3(0.42, 0.24, 0.95), pink = float3(0.95, 0.28, 0.62);
                float3 col = lerp(green, teal, smoothstep(0.2, 0.9, y)) * body;
                col += lerp(violet, pink, Noise(x * 0.8 + 5.0)) * (high * 0.62 * bright);
                col += pink * (hem * 0.30 * bright * bright);

                float share = c < 0.5 ? 1.0 : c < 1.5 ? 0.85 : c < 2.5 ? 0.75 : 0.5;
                float a = rays * (0.30 + 0.80 * bright) * share * (1.0 - smoothstep(3.6, 5.4, abs(i.at.x)));
                a *= smoothstep(0.03, 0.30, i.up) * _Strength;                      // thins out into the haze at the horizon
                // Tuned on screen values; the screen's own colors are linear, three sheets share each curtain's light, and
                // the game's night grading pulls dim colors down hard, so the middle tones are lifted (first Unity stills).
                float3 shown = saturate(col * a * 0.56);
                return half4(shown * sqrt(shown) * 3.2, 1.0);
            }
            ENDHLSL
        }
    }
    FallBack Off
}
