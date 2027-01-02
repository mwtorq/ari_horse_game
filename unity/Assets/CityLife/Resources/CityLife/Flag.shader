// The flags over some of the city's shops (B2394): one mesh for the whole city (CityLifeBuild.Flags). A flag hangs from a pole that
// stands out from the wall at 45 degrees; the cloth falls from the pole in folds, swings a little along the wall with the wind and
// ripples downward. Vertices: position, the lower end of the cloth on the pole; normal, the way out from the wall; uv, along the
// fly 0 to 1 and up the pole 0 to 1; uv2.x, the flag's own place in time. Thin cloth: the sun shines through it from behind.
Shader "CityLife/Flag"
{
    Properties { _BaseMap ("Cloth", 2D) = "white" {} }
    SubShader
    {
        Tags { "RenderType" = "Opaque" "Queue" = "Geometry" "RenderPipeline" = "UniversalPipeline" }

        HLSLINCLUDE
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

        TEXTURE2D(_BaseMap); SAMPLER(sampler_BaseMap);

        struct Attributes { float4 positionOS : POSITION; float3 normalOS : NORMAL; float2 uv : TEXCOORD0; float2 own : TEXCOORD1; };

        static const float Fly = 1.83, Hoist = 1.1;                     // meters: 4 by 6 feet, a little narrower drawn together

        // Where the cloth is at q (along the fly, up the pole), from the lower end of the heading. up is y, out_ from the wall, side along it.
        float3 Cloth(float2 q, float3 out_, float3 side, float own)
        {
            float t = _Time.y + own * 40.0;
            float wind = 0.16 + 0.12 * sin(t * 0.43 + own * 9.0) + 0.06 * sin(t * 1.13);
            float turn = own > 0.5 ? 1.0 : -1.0;
            float u = q.x, v = q.y;
            float3 pole = (out_ + float3(0.0, 1.0, 0.0)) * (0.70711 * Hoist * v);
            // the cloth draws together as it falls, and its free corner swings farthest
            float3 down = normalize(float3(0.0, -1.0, 0.0) + side * (turn * wind * (0.5 + 0.5 * u)) + out_ * (0.05 - 0.16 * v));
            float3 p = pole + down * (u * Fly * 0.97);
            float open = u * (1.5 - 0.5 * u);
            float fold = sin(v * 11.0 + own * 6.0 + u * 1.7 - t * 1.1) * 0.09 + sin(v * 5.0 - u * 4.2 + t * 2.3 + own * 3.0) * 0.055;
            p += side * (fold * open);
            p += out_ * (cos(v * 11.0 + own * 6.0 + u * 1.7 - t * 1.1) * 0.027 * open);
            return p;
        }

        void Flag(Attributes v, out float3 positionWS, out float3 normalWS)
        {
            float3 foot = TransformObjectToWorld(v.positionOS.xyz), out_ = v.normalOS, side = float3(out_.z, 0.0, -out_.x);
            // past 220 m it is a few pixels: folded to a point, not drawn
            float2 eye = _WorldSpaceCameraPos.xz - foot.xz;
            if (dot(eye, eye) > 48400.0) { positionWS = foot; normalWS = out_; return; }
            float3 p = Cloth(v.uv, out_, side, v.own.x);
            float3 a = Cloth(v.uv + float2(0.02, 0.0), out_, side, v.own.x) - p, b = Cloth(v.uv + float2(0.0, 0.02), out_, side, v.own.x) - p;
            positionWS = foot + p;
            normalWS = normalize(cross(a, b));
        }
        ENDHLSL

        Pass
        {
            Name "ForwardLit"
            Tags { "LightMode" = "UniversalForward" }
            Cull Off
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
                float2 uv : TEXCOORD0;
                float3 positionWS : TEXCOORD1;
                half3 normalWS : TEXCOORD2;
                half fog : TEXCOORD3;
            };

            Varyings vert(Attributes v)
            {
                Varyings o = (Varyings)0;
                float3 p, n;
                Flag(v, p, n);
                o.positionWS = p;
                o.normalWS = n;
                o.positionCS = TransformWorldToHClip(p);
                o.uv = v.uv;
                o.fog = ComputeFogFactor(o.positionCS.z);
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                half3 N = normalize(i.normalWS);
                half3 V = normalize(_WorldSpaceCameraPos - i.positionWS);
                if (dot(N, V) < 0.0h) N = -N;                               // the side you look at
                half3 albedo = SAMPLE_TEXTURE2D(_BaseMap, sampler_BaseMap, i.uv).rgb;
                Light sun = GetMainLight(TransformWorldToShadowCoord(i.positionWS + N * 0.03));
                half facing = dot(N, sun.direction);
                half3 front = sun.color * (saturate(facing) * sun.shadowAttenuation);
                // through the cloth: deeper colors, a little under half of the light
                half3 through = albedo * sun.color * (saturate(-facing) * 0.42h * sun.shadowAttenuation);
                half3 col = albedo * (front + through + SampleSH(N) * 0.8h + SampleSH(-N) * 0.2h);
                return half4(MixFog(col, i.fog), 1.0h);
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
                Flag(v, p, n);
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
            Cull Off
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
                Flag(v, p, n);
                o.positionCS = TransformWorldToHClip(p);
                return o;
            }

            half4 frag(Varyings i) : SV_Target { return i.positionCS.z; }
            ENDHLSL
        }
    }
    FallBack Off
}
