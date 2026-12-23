// Snow prints and kicked-up snow (B449, winter): a soft round spot, colored by the material and faded by the
// vertex color's alpha. Drawn over the ground with no depth write. Lit a little by the sun so it dims at night.
Shader "Style/SnowPrint"
{
    Properties
    {
        _Color ("Color", Color) = (0.62, 0.72, 0.9, 1)
        _Soft ("Soft edge", Range(0.01, 1)) = 0.35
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
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

            CBUFFER_START(UnityPerMaterial)
                half4 _Color;
                half _Soft;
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
            };

            Varyings vert(Attributes input)
            {
                Varyings output;
                output.positionCS = TransformObjectToHClip(input.positionOS.xyz);
                output.uv = input.uv;
                output.color = input.color;
                return output;
            }

            half4 frag(Varyings input) : SV_Target
            {
                half2 d = input.uv * 2.0h - 1.0h;
                half spot = saturate((1.0h - dot(d, d)) / _Soft);
                half3 light = saturate(_MainLightColor.rgb * 0.6h + 0.38h);
                return half4(_Color.rgb * input.color.rgb * light, _Color.a * input.color.a * spot);
            }
            ENDHLSL
        }
    }
}
