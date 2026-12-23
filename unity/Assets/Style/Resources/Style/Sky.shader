// Drawn sky for the new graphics style (B449 step 4). Put on the scene's sky material by Style.StyleLook while the
// style is on (the photo sky cubemap stays for classic). A clean gradient from a deep blue overhead to a pale
// horizon, with cumulus clouds that have crisp drawn edges and two tones (bright tops, soft lilac bases), a warm
// glow round the sun, and a slow drift. _Exposure and _Tint mean what they mean on Skybox/Cubemap, so the game's
// clock keeps dimming and tinting the sky through the day and night.
Shader "Style/Sky"
{
    Properties
    {
        _Tint ("Tint", Color) = (0.5, 0.5, 0.5, 0.5)
        _Exposure ("Exposure", Range(0, 8)) = 1
        _Zenith ("Overhead", Color) = (0.20, 0.55, 0.92, 1)
        _Mid ("Middle", Color) = (0.40, 0.74, 0.96, 1)
        _Horizon ("Horizon", Color) = (0.74, 0.91, 0.98, 1)
        _CloudTop ("Cloud tops", Color) = (1.0, 1.0, 1.0, 1)
        _CloudBase ("Cloud bases", Color) = (0.72, 0.77, 0.90, 1)
        _Cover ("Cloud cover", Range(0, 1)) = 0.38
        _Scale ("Cloud size", Float) = 3.0
        _Drift ("Drift speed", Float) = 0.004
    }
    SubShader
    {
        // Written the way Unity's own Skybox/Cubemap is (plain CG, no pipeline tag): the first build, written as a
        // URP shader, drew a blank pale sky.
        Tags { "Queue" = "Background" "RenderType" = "Background" "PreviewType" = "Skybox" }
        Cull Off
        ZWrite Off

        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma target 2.0
            #include "UnityCG.cginc"

                half4 _Tint;
                half _Exposure;
                half4 _Zenith;
                half4 _Mid;
                half4 _Horizon;
                half4 _CloudTop;
                half4 _CloudBase;
                half _Cover;
                float _Scale;
                float _Drift;
                float4 _MainLightPosition;      // set by the render pipeline: direction to the sun
                half4 _MainLightColor;          // and its color (the game's clock turns it orange at sunset, blue at night)

            struct Attributes { float4 positionOS : POSITION; };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float3 dir : TEXCOORD0;
            };

            Varyings vert(Attributes input)
            {
                Varyings o;
                o.positionCS = UnityObjectToClipPos(input.positionOS);
                o.dir = input.positionOS.xyz;
                return o;
            }

            float Hash(float2 p)
            {
                p = frac(p * float2(0.1031, 0.1030));
                p += dot(p, p.yx + 33.33);
                return frac((p.x + p.y) * p.x);
            }

            float Noise(float2 p)
            {
                float2 i = floor(p), f = frac(p);
                float2 u = f * f * (3.0 - 2.0 * f);
                return lerp(lerp(Hash(i), Hash(i + float2(1, 0)), u.x),
                            lerp(Hash(i + float2(0, 1)), Hash(i + float2(1, 1)), u.x), u.y);
            }

            // Billowy shapes: a few octaves, the small ones only nibbling the edges.
            float Billow(float2 p)
            {
                float v = Noise(p) * 0.62;
                v += Noise(p * 2.03 + 17.1) * 0.27;
                v += Noise(p * 4.01 + 5.3) * 0.08;
                v += Noise(p * 8.07 + 9.7) * 0.03;
                return v;
            }

            half4 frag(Varyings i) : SV_Target
            {
                float3 d = normalize(i.dir);
                half up = saturate(d.y);
                half3 sky = lerp(_Horizon.rgb, _Mid.rgb, smoothstep(0.0, 0.28, up));
                sky = lerp(sky, _Zenith.rgb, smoothstep(0.22, 0.95, up));

                // Sunset: when the sun's light turns orange, the low sky goes peach and pink, as drawn skies do
                half warm = saturate(((_MainLightColor.r - _MainLightColor.b) / max(_MainLightColor.r, 1e-3) - 0.12) * 1.6);   // daylight is a little warm already
                half low = 1.0 - smoothstep(0.0, 0.45, up);
                sky = lerp(sky, lerp(half3(0.62, 0.62, 0.86), half3(1.0, 0.70, 0.56), low), warm * (0.35 + 0.5 * low));

                float3 sunDir = _MainLightPosition.xyz;
                half toSun = saturate(dot(d, sunDir));
                sky += half3(1.0, 0.92, 0.72) * (pow(toSun, 18.0) * 0.22 + pow(toSun, 600.0) * 2.0);

                // Clouds on a flat layer overhead; they thin out and fade into the haze toward the horizon.
                // (stretched sideways: long, flat-bottomed banks rather than round puffs)
                float2 uv = d.xz / (max(d.y, 0.0) + 0.22) * _Scale * float2(0.38, 1.0) + _Time.y * _Drift * float2(1.0, 0.35);
                float shape = Billow(uv);
                half edge = smoothstep(1.0 - _Cover, 1.0 - _Cover + 0.015, shape);       // crisp drawn outline
                // Drawn cumulus as in the reference games: white tops, and a soft gray-lilac band along the bottom
                // of each cloud. On the flat layer "lower on screen" is "farther out", so a point whose neighbor a
                // little farther out is clear sky sits on the cloud's underside.
                float2 outward = normalize(d.xz + float2(1e-4, 0.0)) * float2(0.38, 1.0);
                float below = Billow(uv + outward * 0.20);
                half under = 1.0 - smoothstep(1.0 - _Cover - 0.02, 1.0 - _Cover + 0.07, below);
                // and lit from the sun's side: a cloud edge facing the sun stays white
                float2 toward = normalize(sunDir.xz + float2(1e-4, 0.0)) * 0.22;
                float lifted = Billow(uv + toward);
                half sunny = smoothstep(-0.02, 0.10, shape - lifted + (shape - (1.0 - _Cover)) * 0.9);
                half3 cloud = lerp(_CloudTop.rgb, _CloudBase.rgb, saturate(under * 0.9 + (1.0 - sunny) * 0.25));
                half fade = smoothstep(0.03, 0.22, d.y);
                // and thin out again high overhead, where the flat layer stretched them into hanging streaks
                fade *= 1.0 - smoothstep(0.15, 0.26, d.y);
                cloud = lerp(cloud, cloud * half3(1.0, 0.80, 0.78) + half3(0.06, 0.02, 0.04), warm);   // pink at sunset
                sky = lerp(sky, cloud, edge * fade);

                // Below the horizon: the haze color, so no hard line shows behind far hills.
                sky = lerp(_Horizon.rgb, sky, smoothstep(-0.06, 0.0, d.y));

                sky = saturate(sky) * _Tint.rgb * unity_ColorSpaceDouble.rgb * _Exposure;        // as Skybox/Cubemap does
                return half4(sky, 1.0);
            }
            ENDCG
        }
    }
    FallBack Off
}
