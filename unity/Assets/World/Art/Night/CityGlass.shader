// The city's glass towers by day (B2553). Their panes were a picture of blue glass with a sky painted into it, so a whole tower
// read as blue boards. Here each pane mirrors what stands across the street, worked out as for the cars (CityLife/StreetMirror.hlsl):
// houses in brick and stone with their windows, the line of their roofs, and the sky with its clouds above. Every pane hangs a
// little out of true, so the mirrored houses break at the bars. The picture stays for the bars, the blinds and the glass's own color.
// It keeps the names World/CityNight uses, which takes its place at dusk (World.WorldLamps).
Shader "World/CityGlass"
{
    Properties
    {
        _BaseMap ("Wall", 2D) = "white" {}
        _BaseColor ("Color", Color) = (1, 1, 1, 1)
        _MetallicGlossMap ("Coated glass (red) and gloss (alpha)", 2D) = "black" {}
        _Panes ("Panes and floors in the picture", Vector) = (8, 4, 0, 0)
        _Window ("Window (after dark)", Vector) = (0.95, 0.75, 0, 0)
        _Bays ("Bays and floors (after dark)", Vector) = (8, 4, 1, 0)
        _Office ("Offices (after dark)", Range(0, 1)) = 1
    }
    SubShader
    {
        Tags { "RenderType" = "Opaque" "Queue" = "Geometry" "RenderPipeline" = "UniversalPipeline" }

        HLSLINCLUDE
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
        TEXTURE2D(_BaseMap); SAMPLER(sampler_BaseMap);
        TEXTURE2D(_MetallicGlossMap); SAMPLER(sampler_MetallicGlossMap);
        CBUFFER_START(UnityPerMaterial)
            float4 _BaseMap_ST;
            half4 _BaseColor;
            float4 _Panes;
            float4 _Window;
            float4 _Bays;
            half _Office;
        CBUFFER_END
        ENDHLSL

        Pass
        {
            Name "ForwardLit"
            Tags { "LightMode" = "UniversalForward" }
            Cull Back
            ZWrite On

            HLSLPROGRAM
            #pragma target 3.5
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE
            #pragma multi_compile_fragment _ _SHADOWS_SOFT
            #pragma multi_compile_fog
            #pragma multi_compile_instancing
            #include "Assets/CityLife/Resources/CityLife/StreetMirror.hlsl"

            struct Attributes { float4 positionOS : POSITION; float3 normalOS : NORMAL; float2 uv : TEXCOORD0; UNITY_VERTEX_INPUT_INSTANCE_ID };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float2 uv : TEXCOORD0;
                float3 positionWS : TEXCOORD1;
                half3 normalWS : TEXCOORD2;
                half fog : TEXCOORD3;
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };

            Varyings vert(Attributes input)
            {
                Varyings o = (Varyings)0;
                UNITY_SETUP_INSTANCE_ID(input);
                UNITY_TRANSFER_INSTANCE_ID(input, o);
                o.positionWS = TransformObjectToWorld(input.positionOS.xyz);
                o.positionCS = TransformWorldToHClip(o.positionWS);
                o.normalWS = TransformObjectToWorldNormal(input.normalOS);
                o.uv = TRANSFORM_TEX(input.uv, _BaseMap);
                o.fog = ComputeFogFactor(o.positionCS.z);
                return o;
            }

            half _CityGlow;                                     // 1 on the city's streets after dark (B2432), set by the day clock

            float Puff(float2 p)
            {
                float2 i = floor(p), f = p - i;
                f = f * f * (3.0 - 2.0 * f);
                return lerp(lerp(Toss(i), Toss(i + float2(1.0, 0.0)), f.x), lerp(Toss(i + float2(0.0, 1.0)), Toss(i + float2(1.0, 1.0)), f.x), f.y);
            }

            // The sky along r: deeper overhead, with white clouds.
            half3 Sky(float3 r, half3 up, half3 sun)
            {
                float2 at = r.xz / (max(r.y, 0.0) + 0.22) * 1.6;
                float puff = Puff(at) * 0.55 + Puff(at * 2.1 + 7.3) * 0.28 + Puff(at * 4.3 + 3.1) * 0.17;
                half3 clear_ = up * half3(0.92h, 1.0h, 1.18h) * lerp(1.6h, 0.95h, (half)sqrt(saturate(r.y)));
                return lerp(clear_, up * 1.0h + sun * 0.42h, (half)smoothstep(0.46, 0.68, puff) * 0.9h);
            }

            half4 frag(Varyings i) : SV_Target
            {
                UNITY_SETUP_INSTANCE_ID(i);
                half3 albedo = SAMPLE_TEXTURE2D(_BaseMap, sampler_BaseMap, i.uv).rgb * _BaseColor.rgb;
                half4 made = SAMPLE_TEXTURE2D(_MetallicGlossMap, sampler_MetallicGlossMap, i.uv);
                half3 N = normalize(i.normalWS);
                float3 V = normalize(_WorldSpaceCameraPos - i.positionWS);
                Light sun = GetMainLight(TransformWorldToShadowCoord(i.positionWS));
                half3 light = sun.color * (saturate(dot(N, sun.direction)) * sun.shadowAttenuation) + SampleSH(N);
                half pane = smoothstep(0.66h, 0.86h, made.a) * step(abs(N.y), 0.5h);
                // only on the outside of the building: a hall's walls seen from within keep their picture
                pane *= step(0.0, dot(i.positionWS.xz - float2(UNITY_MATRIX_M._m03, UNITY_MATRIX_M._m23), (float2)N.xz));

                // each pane leans its own way, by half a degree at most, and is not quite flat
                float2 wall = i.uv * _Panes.xy;
                float2 id = floor(wall) + floor(i.positionWS.xz / 13.6 + 0.5) * 3.0;
                float2 lean = (float2(Toss(id), Toss(id + 41.0)) - 0.5) * 0.016;
                float2 bow = frac(wall) - 0.5;
                float near = saturate(1.5 - 2.0 * max(fwidth(wall.x), fwidth(wall.y)));      // panes smaller than a pixel would glitter
                lean *= near; bow *= near;
                float3 side = normalize(float3(N.z, 0.0, -N.x) + float3(0.0, 0.0, 1e-4));
                float3 n = normalize(N + side * (lean.x + bow.x * 0.004) + float3(0.0, lean.y + bow.y * 0.003, 0.0));
                float3 r = reflect(-V, n);

                // StreetMirror counts from within a street: go out along the ray as far as the street's near edge
                float3 p = i.positionWS;
                bool alongX = abs(N.x) > abs(N.z);
                float s = alongX ? (N.x < 0.0 ? -1.0 : 1.0) : (N.z < 0.0 ? -1.0 : 1.0);
                float u = (alongX ? p.x - 2599.0 : p.z - 3461.0) * s / 74.0;
                float gap = (ceil(u) - u) * 74.0 - 12.5;
                if (gap > 0.0) p += r * min(gap / max((alongX ? r.x : r.z) * s, 0.05), 300.0);

                half3 up = SampleSH(half3(0.0h, 1.0h, 0.0h));
                half3 sky = Sky(r, up, sun.color);
                half3 walls = up * 0.8h + sun.color * (0.55h * saturate(dot(sun.direction.xz, -r.xz / max(length(r.xz), 1e-3))));
                half3 road = 0.13h * (up + sun.color * saturate(sun.direction.y));
                float foot = UNITY_MATRIX_M._m13;
                half3 seen = lerp(road, DayStreet(r, p, foot, half2(0.02h, 0.02h), walls, sky), smoothstep(-0.25, 0.25, p.y - foot + r.y * 14.0));
                if (_CityGlow > 0.01h) seen += LitStreet(r, p, foot, half2(0.02h, 0.02h)) * _CityGlow;      // the great halls keep this shader at night

                half edge = 1.0h - saturate((half)dot(N, V));
                half coat = lerp(0.30h, 0.52h, made.r);                                 // blue glass, or the pale coated kind
                half back = coat + (1.0h - coat) * edge * edge * edge * edge * edge;
                half3 tint = lerp(half3(0.72h, 0.88h, 1.0h), half3(0.92h, 1.0h, 1.0h), made.r);
                half3 glass = albedo * light * (made.r > 0.5h ? 0.22h : 0.45h) + seen * tint * back;
                half3 h = normalize((half3)V + sun.direction);
                glass += sun.color * (pow(saturate(dot((half3)n, h)), 900.0h) * 6.0h * sun.shadowAttenuation);
                half3 col = lerp(albedo * light, glass, pane);
                return half4(MixFog(col, i.fog), 1.0h);
            }
            ENDHLSL
        }

        Pass
        {
            Name "ShadowCaster"
            Tags { "LightMode" = "ShadowCaster" }
            ZWrite On
            ColorMask 0
            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_instancing
            float3 _LightDirection;
            struct Attributes { float4 positionOS : POSITION; float3 normalOS : NORMAL; UNITY_VERTEX_INPUT_INSTANCE_ID };
            float4 vert(Attributes input) : SV_POSITION
            {
                UNITY_SETUP_INSTANCE_ID(input);
                float4 p = TransformWorldToHClip(ApplyShadowBias(TransformObjectToWorld(input.positionOS.xyz), TransformObjectToWorldNormal(input.normalOS), _LightDirection));
            #if UNITY_REVERSED_Z
                p.z = min(p.z, UNITY_NEAR_CLIP_VALUE);
            #else
                p.z = max(p.z, UNITY_NEAR_CLIP_VALUE);
            #endif
                return p;
            }
            half4 frag() : SV_Target { return 0; }
            ENDHLSL
        }

        Pass
        {
            Name "DepthOnly"
            Tags { "LightMode" = "DepthOnly" }
            ZWrite On
            ColorMask R
            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_instancing
            struct Attributes { float4 positionOS : POSITION; UNITY_VERTEX_INPUT_INSTANCE_ID };
            float4 vert(Attributes input) : SV_POSITION
            {
                UNITY_SETUP_INSTANCE_ID(input);
                return TransformObjectToHClip(input.positionOS.xyz);
            }
            half4 frag(float4 p : SV_POSITION) : SV_Target { return p.z; }
            ENDHLSL
        }
    }
    FallBack Off
}
