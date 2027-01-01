// Snow prints and kicked-up snow (B449, winter): a soft round spot, colored by the material and faded by the
// vertex color's alpha. Drawn over the ground with no depth write. Lit a little by the sun so it dims at night.
Shader "Style/SnowPrint"
{
    Properties
    {
        _Color ("Color", Color) = (0.62, 0.72, 0.9, 1)
        _Soft ("Soft edge", Range(0.01, 1)) = 0.35
        _Wisp ("Torn into wisps (vapor)", Range(0, 1)) = 0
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
                half _Wisp;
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
                float3 positionWS : TEXCOORD1;
            };

            // Billows for breath (B1984): folded sine waves through the air itself, slowly rising, so spots that overlap are
            // torn along the same lines and read as one cloud of vapor. 0 to 1.
            half Billow(float3 at)
            {
                float3 p = at * 15.0;
                p.y -= _Time.y * 1.5;
                float3 q = p + 0.9 * sin(float3(p.y * 0.9 + 1.3, p.z * 0.9 + p.x * 0.7, p.x * 0.9 + 2.1));
                float n = sin(q.x) * sin(q.y + q.z * 0.5) + 0.5 * sin(q.x * 2.3 + q.y * 1.1) * sin(q.y * 2.1 - q.x * 0.8 + q.z);
                float s = saturate((0.38 + 0.42 * n) / 0.7);
                return s * s * (3.0 - 2.0 * s);
            }

            Varyings vert(Attributes input)
            {
                Varyings output;
                output.positionCS = TransformObjectToHClip(input.positionOS.xyz);
                output.uv = input.uv;
                output.positionWS = TransformObjectToWorld(input.positionOS.xyz);
                output.color = input.color;
                return output;
            }

            half4 frag(Varyings input) : SV_Target
            {
                half2 d = input.uv * 2.0h - 1.0h;
                half spot = saturate((1.0h - dot(d, d)) / _Soft);
                if (_Wisp > 0.0h) spot *= 1.0h - _Wisp + _Wisp * 1.5h * Billow(input.positionWS);
                half3 light = saturate(_MainLightColor.rgb * 0.6h + 0.38h);
                return half4(_Color.rgb * input.color.rgb * light, _Color.a * input.color.a * spot);
            }
            ENDHLSL
        }
    }
}
