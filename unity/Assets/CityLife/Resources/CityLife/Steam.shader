// Steam over some of the city's manhole covers (B2390): one upright card for each, turned toward the camera about its own foot, in
// one mesh for the whole city (CityLifeBuild.Steam). A thin column that comes up out of the cover, widens, leans with the breeze and
// thins out 3 m up; two layers of soft clumps (Steam_Noise.png) run up through it at different speeds, so it never repeats.
// Vertices: position, the foot of the card; uv, across -1 to 1 and up 0 to 1; uv2, how high the card is and its own place in time.
// Lit by the sky and the sun as a pale cloud. Gone past 110 m, and where the camera is about to go through it.
Shader "CityLife/Steam"
{
    Properties
    {
        _Noise ("Clumps", 2D) = "gray" {}
        _Strength ("How thick", Range(0, 1)) = 0.62
    }
    SubShader
    {
        Tags { "RenderPipeline" = "UniversalPipeline" "Queue" = "Transparent+20" "RenderType" = "Transparent" "IgnoreProjector" = "True" }
        Pass
        {
            Name "Steam"
            Tags { "LightMode" = "UniversalForward" }
            Blend SrcAlpha OneMinusSrcAlpha
            ZWrite Off
            ZTest LEqual
            Cull Off

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fog
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

            CBUFFER_START(UnityPerMaterial)
                half _Strength;
            CBUFFER_END
            TEXTURE2D(_Noise); SAMPLER(sampler_Noise);

            struct Attributes { float4 positionOS : POSITION; float2 uv : TEXCOORD0; float2 own : TEXCOORD1; };
            struct Varyings { float4 positionCS : SV_POSITION; float2 uv : TEXCOORD0; float3 own : TEXCOORD1; float fog : TEXCOORD2; };

            Varyings vert(Attributes v)
            {
                Varyings o;
                float3 foot = TransformObjectToWorld(v.positionOS.xyz);
                float2 eye = _WorldSpaceCameraPos.xz - foot.xz;
                float d = length(eye);
                float near = smoothstep(1.6, 4.5, d) * (1.0 - smoothstep(80.0, 110.0, d));
                float2 across = d > 0.01 ? float2(-eye.y, eye.x) / d : float2(1, 0);
                float high = near > 0.002 ? v.own.x : 0.0;                             // folded away when it can't be seen
                foot.xz += across * v.uv.x * high * 0.42;
                foot.y += v.uv.y * high;
                o.positionCS = TransformWorldToHClip(foot);
                o.uv = v.uv;
                o.own = float3(v.own.y, near, 0);
                o.fog = ComputeFogFactor(o.positionCS.z);
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                float up = saturate(i.uv.y), t = _Time.y + i.own.x * 37.0;
                // leans with the breeze, more the higher it is
                float lean = (0.30 + 0.16 * sin(t * 0.31) + 0.05 * sin(t * 1.3 + up * 4.0)) * up * up;
                float wide = 0.20 + 0.52 * pow(up, 0.8);
                float x = (i.uv.x - lean) / wide;
                float2 at = float2(x * wide * 0.42, up) * 0.55 + i.own.x;
                float big = SAMPLE_TEXTURE2D(_Noise, sampler_Noise, at - float2(0.01, 0.17) * t).r;
                float small = SAMPLE_TEXTURE2D(_Noise, sampler_Noise, at * 2.3 + float2(0.03, -0.33) * t).r;
                float clumps = big * 0.62 + small * 0.38;
                float body = saturate(1.0 - x * x);
                float a = smoothstep(0.34, 1.05, clumps + 0.42 * body - 0.12 * up) * body;
                a *= smoothstep(0.0, 0.04, up) * pow(1.0 - up, 0.85);
                a = saturate(a * _Strength * (0.75 + 0.25 * sin(t * 0.23))) * i.own.y;
                Light sun = GetMainLight();
                half3 c = (SampleSH(half3(0, 1, 0)) + sun.color * 0.42) * (0.72 + 0.16 * clumps);
                c = MixFog(c, i.fog);
                return half4(c, a);
            }
            ENDHLSL
        }
    }
}
