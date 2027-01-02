// Neon signs inside the city's shop windows after dark (B2493). The picture (Tools/city/make_neon.py) holds the light of the
// glass tubes and their halo, and in alpha how much of the lit shop a tube hides, so a red tube stays red before a bright
// room. uv2.x dims one sign against the next: old gas is weaker. All signs of a part of the city are one mesh, from dusk to dawn.
Shader "CityLife/Neon"
{
    Properties
    {
        [MainTexture] _BaseMap ("Signs", 2D) = "black" {}
        _Strength ("Strength", Float) = 1.7
    }
    SubShader
    {
        Tags { "RenderPipeline" = "UniversalPipeline" "Queue" = "Transparent-20" "RenderType" = "Transparent" "IgnoreProjector" = "True" }
        Pass
        {
            Name "Neon"
            Tags { "LightMode" = "UniversalForward" }
            Blend One OneMinusSrcAlpha
            ZWrite Off
            ZTest LEqual
            Cull Back

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fog
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            TEXTURE2D(_BaseMap); SAMPLER(sampler_BaseMap);

            CBUFFER_START(UnityPerMaterial)
                float4 _BaseMap_ST;
                float _Strength;
            CBUFFER_END

            struct Attributes { float4 positionOS : POSITION; float2 uv : TEXCOORD0; float2 power : TEXCOORD1; };
            struct Varyings { float4 positionCS : SV_POSITION; float3 uv : TEXCOORD0; float fog : TEXCOORD1; };

            Varyings vert(Attributes v)
            {
                Varyings o;
                o.positionCS = TransformObjectToHClip(v.positionOS.xyz);
                o.uv = float3(v.uv, v.power.x);
                o.fog = ComputeFogFactor(o.positionCS.z);
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                half4 s = SAMPLE_TEXTURE2D(_BaseMap, sampler_BaseMap, i.uv.xy);
                half3 c = s.rgb * (half)(_Strength * i.uv.z);
                return half4(MixFogColor(c, unity_FogColor.rgb * s.a, i.fog), s.a);
            }
            ENDHLSL
        }
    }
    FallBack Off
}
