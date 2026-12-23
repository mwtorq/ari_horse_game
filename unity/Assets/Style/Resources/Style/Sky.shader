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
        _CloudBase ("Cloud bases", Color) = (0.80, 0.88, 0.98, 1)
        _Cover ("Cloud cover", Range(0, 1)) = 0.41
        _Scale ("Cloud size", Float) = 0.42
        _Drift ("Drift speed", Float) = 0.004
    }
    SubShader
    {
        Tags { "Queue" = "Background" "RenderType" = "Background" "PreviewType" = "Skybox" "RenderPipeline" = "UniversalPipeline" }
        Cull Off
        ZWrite Off

        Pass
        {
            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            CBUFFER_START(UnityPerMaterial)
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
            CBUFFER_END

            struct Attributes { float4 positionOS : POSITION; };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float3 dir : TEXCOORD0;
            };

            Varyings vert(Attributes input)
            {
                Varyings o;
                o.positionCS = TransformObjectToHClip(input.positionOS.xyz);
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
                half3 sky = lerp(_Horizon.rgb, _Mid.rgb, smoothstep(0.0h, 0.28h, up));
                sky = lerp(sky, _Zenith.rgb, smoothstep(0.22h, 0.95h, up));

                float3 sunDir = _MainLightPosition.xyz;
                half toSun = saturate(dot(d, sunDir));
                sky += half3(1.0h, 0.92h, 0.72h) * (pow(toSun, 18.0h) * 0.22h + pow(toSun, 600.0h) * 2.0h);

                // Clouds on a flat layer overhead; they thin out and fade into the haze toward the horizon.
                // (stretched sideways: long, flat-bottomed banks rather than round puffs)
                float2 uv = d.xz / (d.y + 0.22) * _Scale * float2(0.6, 1.0) + _Time.y * _Drift * float2(1.0, 0.35);
                float shape = Billow(uv);
                half edge = smoothstep(1.0h - _Cover, 1.0h - _Cover + 0.035h, shape);
                // Lit from the sun's side: sample the shape a little toward the sun for the bright tops.
                float2 toward = normalize(sunDir.xz + float2(1e-4, 0.0)) * 0.09;
                float lifted = Billow(uv + toward);
                half top = smoothstep(-0.02h, 0.10h, shape - lifted + (shape - (1.0h - _Cover)) * 0.9h);
                half3 cloud = lerp(_CloudBase.rgb, _CloudTop.rgb, top);
                half fade = smoothstep(0.03h, 0.22h, d.y);
                sky = lerp(sky, cloud, edge * fade);

                // Below the horizon: the haze color, so no hard line shows behind far hills.
                sky = lerp(_Horizon.rgb, sky, smoothstep(-0.06h, 0.0h, d.y));

                sky *= _Tint.rgb * 4.5948h * _Exposure;        // as Skybox/Cubemap does in linear color
                return half4(sky, 1.0h);
            }
            ENDHLSL
        }
    }
    FallBack Off
}
