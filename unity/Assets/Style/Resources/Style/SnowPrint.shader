// Snow prints and kicked-up snow (B449, winter): a soft round spot, colored by the material and faded by the
// vertex color's alpha. Drawn over the ground with no depth write. Lit a little by the sun so it dims at night.
Shader "Style/SnowPrint"
{
    Properties
    {
        _Color ("Color", Color) = (0.62, 0.72, 0.9, 1)
        _Soft ("Soft edge", Range(0.01, 1)) = 0.35
        _Wisp ("Torn into wisps (vapor)", Range(0, 1)) = 0
        _Shade ("A shade: darkens as its strength says", Float) = 0
        _Grounded ("Lies on the ground and takes shadows", Float) = 0
    }
    SubShader
    {
        Tags { "RenderPipeline" = "UniversalPipeline" "Queue" = "Transparent" "RenderType" = "Transparent" "IgnoreProjector" = "True" }
        Pass
        {
            Name "SnowPrint"
            Tags { "LightMode" = "UniversalForward" }
            Blend SrcAlpha OneMinusSrcAlpha
            ZWrite Off
            Cull Off
            Offset -1, -1

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE
            #pragma multi_compile_fragment _ _SHADOWS_SOFT
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

            CBUFFER_START(UnityPerMaterial)
                half4 _Color;
                half _Soft;
                half _Wisp;
                half _Grounded;
                half _Shade;
            CBUFFER_END

            struct Attributes
            {
                float4 positionOS : POSITION;
                float2 uv : TEXCOORD0;
                half4 color : COLOR;
            };

            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float2 uv : TEXCOORD0;
                half4 color : COLOR;
                float3 positionWS : TEXCOORD1;
            };

            // Billows for breath (B1984): folded sine waves through the air itself, slowly rising, so spots that overlap are
            // torn along the same lines and read as one cloud of vapor. 0 to 1.
            half Billow(float3 at)
            {
                float3 p = at * 15.0;
                p.y -= _Time.y * 1.5;
                float3 q = p + 0.9 * sin(float3(p.y * 0.9 + 1.3, p.z * 0.9 + p.x * 0.7, p.x * 0.9 + 2.1));
                float n = sin(q.x) * sin(q.y + q.z * 0.5) + 0.5 * sin(q.x * 2.3 + q.y * 1.1) * sin(q.y * 2.1 - q.x * 0.8 + q.z);
                float s = saturate((0.38 + 0.42 * n) / 0.7);
                return s * s * (3.0 - 2.0 * s);
            }

            Varyings vert(Attributes input)
            {
                Varyings output;
                output.positionCS = TransformObjectToHClip(input.positionOS.xyz);
                output.uv = input.uv;
                output.positionWS = TransformObjectToWorld(input.positionOS.xyz);
                output.color = input.color;
                return output;
            }

            half4 frag(Varyings input) : SV_Target
            {
                half2 d = input.uv * 2.0h - 1.0h;
                half3 light = saturate(_MainLightColor.rgb * 0.6h + 0.38h);
                if (input.uv.x > 1.5h)
                {
                    // A falling leaf (uv moved on by 2; B1984, build 3756: they drew as round blurred dots): pointed at
                    // both ends and widest below the middle, a stalk, a toothed edge, side veins off a pale midrib.
                    half2 q = input.uv * 2.0h - 5.0h;                                        // x along the leaf, -1 stalk to 1 tip
                    half along = saturate((q.x + 0.72h) / 1.7h);
                    half width = 2.05h * along * (1.0h - along) * (1.45h - 0.75h * along) + 0.05h * abs(frac(along * 9.0h) - 0.5h) * step(0.02h, along);
                    half across = abs(q.y);
                    half shape = max(saturate((width - across) * 9.0h), saturate((0.05h - across) * 22.0h) * step(q.x, 0.9h));
                    half vein = saturate(1.0h - across * 14.0h) + 0.6h * saturate(1.0h - abs(frac(along * 6.0h - across * 1.6h) - 0.5h) * 9.0h);
                    half3 tone = input.color.rgb * (0.86h + 0.22h * vein) * (q.y > 0.0h ? 1.0h : 0.84h);   // folded a little along the rib
                    return half4(tone * light, input.color.a * shape);
                }
                // In a horse's or a person's own shadow the snow is a cool gray, as the ground around it is (B1984). Breath,
                // falling snow and fireflies hang in the air and keep the plain light.
                if (_Grounded > 0.5h)
                {
                    half cast = GetMainLight(TransformWorldToShadowCoord(input.positionWS), input.positionWS, half4(1, 1, 1, 1)).shadowAttenuation;
                    light *= lerp(half3(0.60h, 0.68h, 0.82h), half3(1.0h, 1.0h, 1.0h), smoothstep(0.25h, 0.65h, cast));
                    // White, not the sun's cream (build 3765: the snow round the hooves was a smooth tan ring on white ground), and
                    // grainy like the snow it lies on; the grain is gone by the time it is finer than the picture.
                    // All of the cream goes (0.65 before): in linear color the third that was left still showed as a pink ring (build 3769).
                    light = max(light.r, max(light.g, light.b)) * half3(0.94h, 0.975h, 1.0h);
                    float2 at = input.positionWS.xz * 150.0;
                    float grain = sin(at.x + 2.1 * sin(at.y * 0.63)) * sin(at.y * 1.13 + 1.7 * sin(at.x * 0.57));
                    light *= 1.0h + 0.06h * (half)(grain * saturate(1.5 - 0.6 * length(fwidth(at))));
                }
                else
                {
                    // Breath, snowflakes and spray scatter the whole sky's light: in linear color the sun's cream alone made them
                    // pink against the snow (B1984, build 3769).
                    light = lerp(light, max(light.r, max(light.g, light.b)).xxx, 0.85h);
                }
                half spot = saturate((1.0h - dot(d, d)) / _Soft);
                if (_Wisp > 0.0h) spot *= 1.0h - _Wisp + _Wisp * 1.5h * Billow(input.positionWS);
                half seen = _Color.a * input.color.a * spot;
                #ifndef UNITY_COLORSPACE_GAMMA
                // A shade's strength is how much darker the eye sees the ground. Laid over in linear color, 0.6 took off only a
                // third of that, and shoes and hooves seemed to hang over the ground again (B1984, build 3769).
                if (_Shade > 0.5h) seen = 1.0h - pow(saturate(1.0h - seen), 2.2h);
                // A pale veil goes the other way: in linear color it covers more than its strength says, and a plume closed to a bar.
                if (_Wisp > 0.0h) seen = pow(saturate(seen), 1.3h);
                #endif
                return half4(_Color.rgb * input.color.rgb * light, seen);
            }
            ENDHLSL
        }
    }
}
