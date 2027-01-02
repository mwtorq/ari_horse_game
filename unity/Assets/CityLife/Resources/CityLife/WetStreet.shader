// Rain on the city's streets (B2504). A film of water makes asphalt and paving darker and lets them mirror: softly and drawn out on the
// rough stones, clearly in the puddles, which gather along the curbs and in low places. They mirror the gray sky over the roofs and the
// buildings on both sides, with their lit windows after dark, as the cars' paint does (StreetMirror.hlsl). Rings spread in the puddles
// while it rains. CityLife.CityLife shows the mesh while _CityWet (x: how wet, y: it rains now) is over 0. On small devices _CityWet.z
// is how far off it ends, in meters: there it reads the noise once and draws no rings. The mesh gives in uv.x
// how near the curb a place is and in uv.y 1 on the sidewalks.
Shader "CityLife/WetStreet"
{
    Properties
    {
        _Noise ("Low places", 2D) = "gray" {}
    }
    SubShader
    {
        Tags { "RenderPipeline" = "UniversalPipeline" "Queue" = "Transparent-65" "RenderType" = "Transparent" "IgnoreProjector" = "True" }
        Pass
        {
            Name "Wet"
            Tags { "LightMode" = "UniversalForward" }
            Blend One OneMinusSrcAlpha
            ZWrite Off
            ZTest LEqual
            Cull Off
            Offset -1, -1

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fog
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
            #include "StreetMirror.hlsl"

            TEXTURE2D(_Noise); SAMPLER(sampler_Noise);
            float4 _CityWet;
            half _CityGlow;

            struct Attributes { float4 positionOS : POSITION; float2 uv : TEXCOORD0; };
            struct Varyings { float4 positionCS : SV_POSITION; float2 uv : TEXCOORD0; float3 positionWS : TEXCOORD1; float fog : TEXCOORD2; };

            Varyings vert(Attributes v)
            {
                Varyings o;
                o.positionWS = TransformObjectToWorld(v.positionOS.xyz);
                o.positionCS = TransformWorldToHClip(o.positionWS);
                o.uv = v.uv;
                o.fog = ComputeFogFactor(o.positionCS.z);
                return o;
            }

            // A drop falls somewhere in each square now and then, and its ring runs out from there: which way the water tilts.
            float2 Ring(float2 at, float seed)
            {
                float2 id = floor(at), f = at - id - 0.5;
                float when = Toss(id + seed), t = frac(_Time.y * 1.3 + when);
                float turn = floor(_Time.y * 1.3 + when);
                f -= (float2(Toss(id + turn * 1.7 + seed), Toss(id + turn * 2.9 + seed + 5.0)) - 0.5) * 0.4;
                float far = length(f), off = far - t * 0.32;
                return f / max(far, 0.01) * (sin(off * 70.0) * exp(-off * off * 500.0) * (1.0 - t));
            }

            half4 frag(Varyings i) : SV_Target
            {
                float3 p = i.positionWS, eye = _WorldSpaceCameraPos - p;
                float far = length(eye);
                float3 V = eye / max(far, 0.01);
                half wet = saturate(_CityWet.x);
                bool small = _CityWet.z > 0.5;
                half low = SAMPLE_TEXTURE2D(_Noise, sampler_Noise, p.xz / 11.3).r;
                if (!small) low = low * 0.62h + SAMPLE_TEXTURE2D(_Noise, sampler_Noise, p.zx / 3.7 + 0.37).r * 0.38h;
                else
                {
                    low = low * 0.73h + 0.123h;                     // as even as the two together
                    wet *= (half)saturate((_CityWet.z - far) / 15.0);
                    if (far >= _CityWet.z) return half4(0.0h, 0.0h, 0.0h, 0.0h);
                }
                half pool = smoothstep(0.57h, 0.66h, low + 0.20h * (half)i.uv.x - 0.03h - 0.03h * (half)i.uv.y) * smoothstep(0.3h, 0.9h, wet);

                float2 tilt = float2(0.10, 0.10) * ((low - 0.46h) * (1.0h - pool));
                float near = saturate(1.0 - far / 22.0) * pool * saturate(_CityWet.y);
                if (near > 0.01 && !small) tilt += (Ring(p.xz * 3.1, 0.0) + Ring(p.xz * 4.7 + 0.5, 3.0)) * (0.10 * near);
                float3 N = normalize(float3(tilt.x, 1.0, tilt.y));
                float3 r = reflect(-V, N);
                r.y = abs(r.y) + 0.002;

                half edge = 1.0h - saturate((half)dot(N, V));
                half bounce = 0.02h + 0.98h * (edge * edge * edge * edge * edge);
                bounce *= lerp(0.4h, 1.0h, pool) * wet;

                half3 sky = SampleSH(half3(0.0h, 1.0h, 0.0h));
                half3 wall = sky * 0.22h;
                sky *= lerp(1.55h, 0.8h, sqrt(saturate((half)r.y)));
                float along, up, house, side, top = StreetWall(r, p, p.y, 1.0h - pool, along, up, house, side);
                half2 soft = lerp(half2(0.16h, 0.55h), half2(0.03h, 0.04h), pool);
                half solid = smoothstep(0.0, 1.0, (top - up) / (1.0 + 14.0 * soft.y + up * 0.1) + 0.5) * step(0.5, top);
                half3 seen = lerp(sky, wall, solid);
                if (_CityGlow > 0.01h) seen += LitWall(along, up, house, side, soft, 1.0h - pool) * (solid * _CityGlow);

                half clear_ = (half)ComputeFogIntensity(i.fog);
                half dark = lerp(lerp(0.44h, 0.34h, (half)i.uv.y), 0.60h, pool) * wet * clear_;
                seen = MixFog(seen, i.fog);
                return half4(seen * bounce, 1.0h - (1.0h - dark) * (1.0h - bounce));
            }
            ENDHLSL
        }
    }
}
