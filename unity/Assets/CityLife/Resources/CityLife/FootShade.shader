// The soft dark patch where a shoe or a hoof meets the ground (B2451). In a street's shade the sun casts no shadow, so the people
// and horses of the city stood on the paving as if pasted on it: only the sky's light is left there, and what stands on the
// ground shuts that out right under it. CityFeet.cs puts a patch under every foot near you, darker the nearer the foot is to
// the ground, in one mesh (uv: -1 to 1 across the patch; the color's alpha: how dark). It only makes what is under it darker,
// so the paving's own picture stays.
Shader "CityLife/FootShade"
{
    Properties { _Strength ("Strength", Range(0, 1)) = 1 }
    SubShader
    {
        Tags { "RenderPipeline" = "UniversalPipeline" "Queue" = "Transparent-62" "RenderType" = "Transparent" "IgnoreProjector" = "True" }
        Pass
        {
            Name "FootShade"
            Tags { "LightMode" = "UniversalForward" }
            Blend Zero SrcColor, Zero One
            ZWrite Off
            ZTest LEqual
            Cull Off
            Offset -2, -2

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fog
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            CBUFFER_START(UnityPerMaterial)
                float _Strength;
            CBUFFER_END

            struct Attributes { float4 positionOS : POSITION; float2 uv : TEXCOORD0; half4 color : COLOR; };
            struct Varyings { float4 positionCS : SV_POSITION; float2 uv : TEXCOORD0; half dark : TEXCOORD1; float fog : TEXCOORD2; };

            Varyings vert(Attributes v)
            {
                Varyings o;
                o.positionCS = TransformObjectToHClip(v.positionOS.xyz);
                o.uv = v.uv;
                o.dark = v.color.a * (half)_Strength;
                o.fog = ComputeFogFactor(o.positionCS.z);
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                float near = saturate(1.0 - dot(i.uv, i.uv));
                half left = 1.0h - i.dark * (half)(near * sqrt(near));
            #ifndef UNITY_COLORSPACE_GAMMA
                left = pow(max(left, 0.001h), 2.2h);                 // set by eye in display values, blended in true color
            #endif
                half3 c = MixFogColor(half3(left, left, left), half3(1.0h, 1.0h, 1.0h), i.fog);
                return half4(c, 1.0h);
            }
            ENDHLSL
        }
    }
}
