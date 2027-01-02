// The panes of the city's shop windows (B2375). Clear glass mirrors the other side of the street: faintly where you look
// straight in, strongly along the sidewalk. The plain see-through material showed none of it, so the windows read as open
// holes in the wall. The mirrored street is worked out from where the line of sight comes back to a row of buildings 17 m
// across, with their floors of windows, the gaps between them, the sky over them and the road below, lit by the game's
// own sun and sky: no picture, no reflection probe, and it shifts rightly as you walk by.
Shader "CityLife/ShopGlass"
{
    Properties
    {
        _BaseColor ("Tint of the glass", Color) = (0.72, 0.88, 0.94, 0.05)
        _Mirror ("Strength of the mirrored street", Range(0, 2)) = 1
    }
    SubShader
    {
        Tags { "RenderType" = "Transparent" "Queue" = "Transparent" "RenderPipeline" = "UniversalPipeline" "IgnoreProjector" = "True" }

        Pass
        {
            Name "Glass"
            Tags { "LightMode" = "UniversalForward" }
            Blend One OneMinusSrcAlpha
            Cull Back
            ZWrite Off

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fog
            #pragma multi_compile_instancing
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

            CBUFFER_START(UnityPerMaterial)
                half4 _BaseColor;
                half _Mirror;
            CBUFFER_END

            struct Attributes { float4 positionOS : POSITION; float3 normalOS : NORMAL; UNITY_VERTEX_INPUT_INSTANCE_ID };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float4 place : TEXCOORD0;           // xyz in the world, w over the ground the building stands on
                half3 normalWS : TEXCOORD1;
                half fog : TEXCOORD2;
            };

            Varyings vert(Attributes v)
            {
                Varyings o = (Varyings)0;
                UNITY_SETUP_INSTANCE_ID(v);
                float3 p = TransformObjectToWorld(v.positionOS.xyz);
                o.positionCS = TransformWorldToHClip(p);
                o.place = float4(p, p.y - TransformObjectToWorld(float3(0.0, 0.0, 0.0)).y);
                o.normalWS = TransformObjectToWorldNormal(v.normalOS);
                o.fog = ComputeFogFactor(o.positionCS.z);
                return o;
            }

            float Chance(float n) { return frac(sin(n * 12.9898) * 43758.547); }

            half4 frag(Varyings i) : SV_Target
            {
                float3 N = normalize((float3)i.normalWS);
                float3 V = normalize(_WorldSpaceCameraPos - i.place.xyz);
                float3 side = normalize(float3(N.z, 0.0, -N.x) + float3(0.0, 0.0, 0.0001));
                float3 p = i.place.xyz;
                float span = dot(p, side);
                // big panes are never quite flat
                float3 r = reflect(-V, normalize(N + side * (0.0022 * sin(p.y * 2.3 + span * 1.1)) + float3(0.0, 0.0016 * sin(span * 1.7 + p.y), 0.0)));
                float away = 17.0 / max(dot(r, N), 0.04);
                float at = span + dot(r, side) * away;
                float high = i.place.w + r.y * away;
                float soft = clamp(fwidth(at) + fwidth(high), 0.02, 3.0);

                Light sun = GetMainLight();
                half3 up = SampleSH(half3(0.0h, 1.0h, 0.0h));
                half3 sky = up * lerp(1.5h, 0.8h, (half)sqrt(saturate(r.y)));
                // the houses over there: 15 m of each, a gap after some, three to eight floors
                float lot = floor(at / 15.0), in_ = at - lot * 15.0, pick = Chance(lot), roof = 10.6 + 3.4 * floor(pick * 6.0);
                half3 brick = half3(0.30h, 0.155h, 0.105h), stone = half3(0.48h, 0.43h, 0.34h);
                half3 wall = lerp(brick, stone, step(0.45h, (half)frac(pick * 7.0)));
                float2 bay = abs(frac(float2(at, high - 3.4) / 3.4) - 0.5) * 3.4;
                float pane = smoothstep(0.85 + soft, 0.85 - soft, bay.x) * smoothstep(0.95 + soft, 0.95 - soft, bay.y);
                pane = lerp(pane, 0.28, saturate(soft * 0.8 - 0.4));
                wall = lerp(wall, half3(0.05h, 0.06h, 0.075h), (half)(pane * step(3.4, high)));
                wall = lerp(wall, half3(0.16h, 0.12h, 0.09h), (half)(smoothstep(3.0 + soft, 3.0 - soft, high) * smoothstep(5.2 + soft, 5.2 - soft, abs(in_ - 7.5))));
                half facing = saturate(dot(sun.direction, (half3)-N));
                half3 seen = wall * (up * 0.6h + sun.color * (facing * 0.75h));
                float open = max(smoothstep(roof - soft, roof + soft, high), step(0.72, Chance(lot + 31.0)) * smoothstep(4.2 + soft, 4.2 - soft, abs(in_ - 9.0)) * step(0.0, high));
                seen = lerp(seen, sky, (half)open);
                // their sidewalk and the road
                half3 ground = lerp(0.11h, 0.26h, step(14.5h, (half)(away * dot(r, N) * saturate(i.place.w / max(i.place.w - high, 0.001))))) * (up + sun.color * saturate(sun.direction.y));
                seen = lerp(ground, seen, smoothstep(-soft, soft, high));

                half edge = 1.0h - saturate((half)dot(N, V));
                half once = 0.04h + 0.96h * edge * edge * edge * edge * edge;
                half back = saturate((1.0h - (1.0h - once) * (1.0h - once)) * _Mirror);          // both faces of the pane
                half3 col = MixFog(seen, i.fog) * back + _BaseColor.rgb * up * (_BaseColor.a * 0.3h);
                return half4(col, saturate(back + _BaseColor.a));
            }
            ENDHLSL
        }
    }
    FallBack Off
}
