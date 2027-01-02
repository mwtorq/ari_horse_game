// The city's pigeons (B2372): one flock in one mesh and one draw. Each corner knows its bird (uv.x) and the part of it
// (uv.y: 0 body, 1 neck and head, 2 and 3 open wings, 4 legs, 5 folded wings); CityLife.CityPigeons sends where each bird
// is and what it does, and the vertex stage pecks, nods, walks and flies them. No skeleton and no animation clip.
Shader "CityLife/Pigeon"
{
    Properties { _BaseColor ("Color", Color) = (1, 1, 1, 1) }
    SubShader
    {
        Tags { "RenderType" = "Opaque" "Queue" = "Geometry" "RenderPipeline" = "UniversalPipeline" }

        HLSLINCLUDE
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

        CBUFFER_START(UnityPerMaterial)
            half4 _BaseColor;
        CBUFFER_END
        float4 _PigeonAt[16];       // where the bird's feet are, and the way it faces (radians)
        float4 _PigeonDo[16];       // x: bent down to peck, 0 to 1; y: its step or wing beat (radians); z: in the air, 0 or 1 (-1: not there); w: its plumage, 0 to 1

        struct Attributes { float4 positionOS : POSITION; float3 normalOS : NORMAL; half4 color : COLOR; float2 uv : TEXCOORD0; };

        // Turns p and n about the line along x through (y, z): a positive angle bends the front down.
        void Nod(inout float3 p, inout float3 n, float2 pivot, float a)
        {
            float s = sin(a), c = cos(a);
            float2 q = p.yz - pivot;
            p.yz = float2(q.x * c - q.y * s, q.x * s + q.y * c) + pivot;
            n.yz = float2(n.y * c - n.z * s, n.y * s + n.z * c);
        }

        void Bird(Attributes v, out float3 positionWS, out float3 normalWS)
        {
            int k = (int)(v.uv.x + 0.5);
            float part = v.uv.y;
            float4 at = _PigeonAt[k], act = _PigeonDo[k];
            float3 p = v.positionOS.xyz, n = v.normalOS;
            bool air = act.z > 0.5;
            bool wing = part > 1.5 && part < 3.5;
            if (act.z < -0.5 || (air ? part > 3.5 : wing)) p = float3(0.0, 0.1, 0.0);      // folded to a point: not drawn
            else
            {
                if (wing)
                {
                    float side = part < 2.5 ? -1.0 : 1.0, beat = sin(act.y) * 0.95 + 0.2;
                    // the outer half trails the beat, so the wing bends as it pushes
                    float far_ = saturate((abs(p.x) - 0.13) / 0.18);
                    beat = lerp(beat, sin(act.y - 0.7) * 1.15 + 0.2, far_) * side;
                    float s = sin(beat), c = cos(beat);
                    float2 q = p.xy - float2(0.03 * side, 0.117);
                    p.xy = float2(q.x * c - q.y * s, q.x * s + q.y * c) + float2(0.03 * side, 0.117);
                    n.xy = float2(n.x * c - n.y * s, n.x * s + n.y * c);
                }
                if (part > 0.5 && part < 1.5)
                {
                    if (air) { Nod(p, n, float2(0.127, 0.072), 0.75); }
                    else
                    {
                        // the head holds still and darts ahead as it walks, and reaches the ground as it pecks
                        float bob = frac(act.y / 3.14159);
                        p.z += (1.0 - act.x) * 0.014 * (bob < 0.3 ? bob / 0.3 * 2.0 - 1.0 : 1.0 - (bob - 0.3) / 0.7 * 2.0) * saturate((p.y - 0.132) * 20.0) * step(0.001, act.y);
                        Nod(p, n, float2(0.127, 0.072), act.x * 1.2);
                    }
                }
                if (part > 3.5 && part < 4.5)
                {
                    float swing = act.y > 0.0 ? sin(act.y) * (p.x > 0.0 ? 0.45 : -0.45) : 0.0;
                    Nod(p, n, float2(0.066, -0.004), swing);
                    p.y += max(0.0, -swing) * 0.02;
                }
                else Nod(p, n, float2(0.077, 0.0), air ? -0.2 : act.x * 0.58);
            }
            float s1 = sin(at.w), c1 = cos(at.w);
            p = float3(p.x * c1 + p.z * s1, p.y, p.z * c1 - p.x * s1);
            n = float3(n.x * c1 + n.z * s1, n.y, n.z * c1 - n.x * s1);
            positionWS = at.xyz + p;
            normalWS = n;
        }
        ENDHLSL

        Pass
        {
            Name "ForwardLit"
            Tags { "LightMode" = "UniversalForward" }
            Cull Back
            ZWrite On

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE
            #pragma multi_compile_fragment _ _SHADOWS_SOFT
            #pragma multi_compile_fog

            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                half4 color : COLOR;
                float3 positionWS : TEXCOORD0;
                half3 normalWS : TEXCOORD1;
                float3 place : TEXCOORD2;
                half2 more : TEXCOORD3;             // x fog, y plumage
            };

            Varyings vert(Attributes v)
            {
                Varyings o = (Varyings)0;
                float3 p, n;
                Bird(v, p, n);
                o.positionWS = p;
                o.normalWS = n;
                o.positionCS = TransformWorldToHClip(p);
                o.color = v.color;
                o.place = v.positionOS.xyz;
                o.more = half2(ComputeFogFactor(o.positionCS.z), _PigeonDo[(int)(v.uv.x + 0.5)].w);
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                half3 N = normalize(i.normalWS);
                half3 V = normalize(_WorldSpaceCameraPos - i.positionWS);
                half3 c = i.color.rgb;
                // No two alike: most are blue-gray, some dark and checkered, a few pale or brown.
                half gray = saturate(1.0h - abs(c.r - c.b) * 4.0h);
                float2 cell = i.place.zy * float2(95.0, 120.0);
                half check = smoothstep(0.1h, 0.5h, sin(cell.x) * sin(cell.y + cell.x * 0.5));
                half dark = smoothstep(0.55h, 0.7h, i.more.y) * (1.0h - step(0.88h, i.more.y));
                c *= lerp(1.0h, lerp(0.8h, 0.45h, check), dark * gray);
                c = lerp(c, lerp(c, half3(0.66h, 0.52h, 0.44h), 0.55h), step(0.94h, i.more.y) * gray);
                c = lerp(c, lerp(c, half3(0.9h, 0.9h, 0.9h), 0.6h), step(0.88h, i.more.y) * (1.0h - step(0.94h, i.more.y)) * gray);
                // rows of feathers
                half row = frac(i.place.z * 78.0 + abs(frac(i.place.y * 70.0) - 0.5) * 0.9);
                c *= 0.96h + 0.07h * row;
                // the neck turns from green to purple with the angle it is seen at
                half facing = saturate(dot(N, V));
                half3 sheen = lerp(half3(0.38h, 0.24h, 0.40h), half3(0.20h, 0.36h, 0.30h), smoothstep(0.45h, 0.9h, facing));
                c = lerp(c, sheen * lerp(1.0h, 0.6h, dark), i.color.a * 0.7h);
                half3 albedo = pow(max(c, 0.001h), 2.2h);                  // the colors are as on a screen
                Light sun = GetMainLight(TransformWorldToShadowCoord(i.positionWS));
                half wrap = saturate(dot(N, sun.direction) * 0.85h + 0.15h);
                half3 light = sun.color * (wrap * sun.shadowAttenuation) + SampleSH(N);
                half3 col = albedo * light + sheen * sheen * sun.color * (i.color.a * 0.25h * sun.shadowAttenuation * pow(saturate(dot(N, normalize(sun.direction + V))), 12.0h));
                return half4(MixFog(col, i.more.x), 1.0h);
            }
            ENDHLSL
        }

        Pass
        {
            Name "ShadowCaster"
            Tags { "LightMode" = "ShadowCaster" }
            Cull Off
            ZWrite On
            ZTest LEqual
            ColorMask 0

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag

            float3 _LightDirection;
            struct Varyings { float4 positionCS : SV_POSITION; };

            Varyings vert(Attributes v)
            {
                Varyings o = (Varyings)0;
                float3 p, n;
                Bird(v, p, n);
                float4 positionCS = TransformWorldToHClip(ApplyShadowBias(p, n, _LightDirection));
            #if UNITY_REVERSED_Z
                positionCS.z = min(positionCS.z, UNITY_NEAR_CLIP_VALUE);
            #else
                positionCS.z = max(positionCS.z, UNITY_NEAR_CLIP_VALUE);
            #endif
                o.positionCS = positionCS;
                return o;
            }

            half4 frag(Varyings i) : SV_Target { return 0; }
            ENDHLSL
        }

        Pass
        {
            Name "DepthOnly"
            Tags { "LightMode" = "DepthOnly" }
            Cull Back
            ZWrite On
            ColorMask R

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag

            struct Varyings { float4 positionCS : SV_POSITION; };

            Varyings vert(Attributes v)
            {
                Varyings o = (Varyings)0;
                float3 p, n;
                Bird(v, p, n);
                o.positionCS = TransformWorldToHClip(p);
                return o;
            }

            half4 frag(Varyings i) : SV_Target { return i.positionCS.z; }
            ENDHLSL
        }
    }
    FallBack Off
}
