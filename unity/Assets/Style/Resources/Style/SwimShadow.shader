// The swimmer's shadow on the bottom (B1673): one blurred outline of the body, from ten rounded bars (trunk, head, arms and
// legs) laid flat on the ground by Ranch.SwimShadow. Drawn over the ground with no depth write, before the water's top.
Shader "Style/SwimShadow"
{
    Properties
    {
        _Color ("Color", Color) = (0.01, 0.05, 0.07, 1)
    }
    SubShader
    {
        Tags { "RenderPipeline" = "UniversalPipeline" "Queue" = "Transparent-100" "RenderType" = "Transparent" "IgnoreProjector" = "True" }
        Pass
        {
            Name "SwimShadow"
            Tags { "LightMode" = "UniversalForward" }
            Blend SrcAlpha OneMinusSrcAlpha
            ZWrite Off
            Cull Off
            Offset -1, -1

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            #define PARTS 10
            CBUFFER_START(UnityPerMaterial)
                half4 _Color;
                float4 _Bar[PARTS];      // both ends on the ground, meters from the middle of the quad
                float4 _Blur[PARTS];     // half thickness, blur, darkness
            CBUFFER_END

            struct Attributes
            {
                float4 positionOS : POSITION;
                float2 uv : TEXCOORD0;
            };

            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float2 at : TEXCOORD0;
            };

            Varyings vert(Attributes input)
            {
                Varyings output;
                output.positionCS = TransformObjectToHClip(input.positionOS.xyz);
                output.at = input.uv;
                return output;
            }

            half4 frag(Varyings input) : SV_Target
            {
                // Ripples overhead sway the outline a little.
                float2 p = input.at + 0.018 * sin(input.at.yx * float2(7.0, 6.0) + _Time.y * float2(1.7, 1.3));
                float shade = 0.0;
                for (int i = 0; i < PARTS; i++)
                {
                    float2 a = _Bar[i].xy, ab = _Bar[i].zw - a;
                    float t = saturate(dot(p - a, ab) / max(dot(ab, ab), 1e-5));
                    float d = length(p - a - ab * t) - _Blur[i].x;
                    float s = smoothstep(_Blur[i].y, -_Blur[i].y, d) * _Blur[i].z;
                    // The darker of the two, rounded up a touch where both reach, so parts run into each other smoothly.
                    float meet = saturate(1.0 - abs(shade - s) / 0.12) * saturate(min(shade, s) / 0.12);
                    shade = max(shade, s) + 0.03 * meet * meet;
                }
                return half4(_Color.rgb, saturate(shade));
            }
            ENDHLSL
        }
    }
}
