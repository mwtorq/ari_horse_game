// Brake lamps (B2058): a copy of a car's rear lamp glass, 5 mm off the body, lit where the lamp texture is red and
// cut away everywhere else, so the red lenses glow and the white reversing lamps and amber turn signals beside them
// show through as they are. Unlit: the glow is the same by day and by night. CityCar switches the copy on while it
// brakes or stands.
Shader "CityLife/BrakeGlow"
{
    Properties { _BaseMap ("Lamp texture", 2D) = "black" {} _Gain ("Glow", Float) = 3.0 }
    SubShader
    {
        Tags { "RenderPipeline" = "UniversalPipeline" "Queue" = "AlphaTest" "RenderType" = "TransparentCutout" "IgnoreProjector" = "True" }
        Pass
        {
            Name "Glow"
            Tags { "LightMode" = "UniversalForward" }
            Cull Back
            ZWrite On

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fog
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            TEXTURE2D(_BaseMap);
            SAMPLER(sampler_BaseMap);
            CBUFFER_START(UnityPerMaterial)
                float4 _BaseMap_ST;
                float _Gain;
            CBUFFER_END

            struct Attributes { float4 positionOS : POSITION; float2 uv : TEXCOORD0; };
            struct Varyings { float4 positionCS : SV_POSITION; float2 uv : TEXCOORD0; float fog : TEXCOORD1; };

            Varyings vert(Attributes v)
            {
                Varyings o;
                o.positionCS = TransformObjectToHClip(v.positionOS.xyz);
                o.uv = v.uv * _BaseMap_ST.xy + _BaseMap_ST.zw;
                o.fog = ComputeFogFactor(o.positionCS.z);
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                half3 t = SAMPLE_TEXTURE2D(_BaseMap, sampler_BaseMap, i.uv).rgb;
                half red = smoothstep(0.08, 0.3, t.r - max(t.g, t.b));
                clip(red - 0.05);
                half3 c = t * half3(_Gain, _Gain * 0.3, _Gain * 0.28) * red + half3(0.35, 0.02, 0.01) * red;
                c = MixFog(c, i.fog);
                return half4(c, 1.0);
            }
            ENDHLSL
        }
    }
}
