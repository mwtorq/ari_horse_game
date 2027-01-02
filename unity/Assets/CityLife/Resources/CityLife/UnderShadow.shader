// The shade on the road under a car or a bus (B2065, B2321): a flat quad 0.9 m bigger than the body on every side, dark right
// under it and fading out around it, as the sky's light is shut out by something standing on the ground. It stands in for a
// parked car's shadow at every distance, so the light copies cast none and still sit on the road. No texture: the quad is a
// unit square and its size comes from the object's scale.
Shader "CityLife/UnderShadow"
{
    Properties { _Strength ("Darkness under the body", Range(0, 1)) = 0.66 _Ring ("Darkness beside it", Range(0, 1)) = 0.36 }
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
                float _Ring;
            CBUFFER_END

            struct Attributes { float4 positionOS : POSITION; float2 uv : TEXCOORD0; };
            struct Varyings { float4 positionCS : SV_POSITION; float2 at : TEXCOORD0; nointerpolation float2 body : TEXCOORD1; };

            Varyings vert(Attributes v)
            {
                Varyings o;
                o.positionCS = TransformObjectToHClip(v.positionOS.xyz);
                float4x4 m = GetObjectToWorldMatrix();
                float2 halfSize = 0.5 * float2(length(float3(m[0][0], m[1][0], m[2][0])), length(float3(m[0][2], m[1][2], m[2][2])));
                o.at = (v.uv * 2.0 - 1.0) * halfSize;                            // meters from the middle
                o.body = max(halfSize - 0.9 - 0.3, 0.05);                        // the body, without its round corners of 0.3 m
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                float away = length(max(abs(i.at) - i.body, 0.0)) - 0.3;         // meters out from the body's edge, less than 0 under it
                float ring = saturate(1.0 - max(away, 0.0) / 0.9);
                float dark = lerp(_Ring * ring * ring, _Strength, 1.0 - smoothstep(-0.3, 0.06, away));
            #ifndef UNITY_COLORSPACE_GAMMA
                dark = 1.0 - pow(max(1.0 - dark, 0.001), 2.2);                   // set by eye in display values, blended in true color
            #endif
                return half4(0.0, 0.0, 0.0, dark);
            }
            ENDHLSL
        }
    }
}
