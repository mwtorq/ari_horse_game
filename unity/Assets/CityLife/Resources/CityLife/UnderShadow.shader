// The dark patch on the road under a parked car (B2065): a flat quad a little bigger than the car, black in the
// middle and fading out to its edges, blended over the asphalt. It stands in for the car's shadow at every
// distance, so the light copies of the parked cars cast none and still sit on the road. No texture.
Shader "CityLife/UnderShadow"
{
    Properties { _Strength ("Darkness", Range(0, 1)) = 0.62 }
    SubShader
    {
        Tags { "RenderPipeline" = "UniversalPipeline" "Queue" = "Transparent-10" "RenderType" = "Transparent" "IgnoreProjector" = "True" }
        Pass
        {
            Name "UnderShadow"
            Tags { "LightMode" = "UniversalForward" }
            Blend SrcAlpha OneMinusSrcAlpha
            ZWrite Off
            Cull Back
            Offset -1, -1

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            CBUFFER_START(UnityPerMaterial)
                float _Strength;
            CBUFFER_END

            struct Attributes { float4 positionOS : POSITION; float2 uv : TEXCOORD0; };
            struct Varyings { float4 positionCS : SV_POSITION; float2 uv : TEXCOORD0; };

            Varyings vert(Attributes v)
            {
                Varyings o;
                o.positionCS = TransformObjectToHClip(v.positionOS.xyz);
                o.uv = v.uv;
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                // 1 in the middle, 0 at the edges: soft across the car's width, softer at its ends.
                half2 e = 1.0 - abs(i.uv * 2.0 - 1.0);
                half a = smoothstep(0.0, 0.42, e.x) * smoothstep(0.0, 0.3, e.y);
                return half4(0.0, 0.0, 0.0, a * _Strength);
            }
            ENDHLSL
        }
    }
}
