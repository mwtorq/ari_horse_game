// Brake lamps (B2058): a copy of a car's rear lamp glass, 5 mm off the body, lit on the red lenses of the lamp
// atlas and cut away everywhere else, so the red lenses glow and the white reversing lamps and amber turn signals
// beside them show through as they are. Which lens is which comes from _Kinds (Tools/city/make_lamp_kinds.py: red
// lenses in red, amber lenses in green), because the amber lenses are deep orange in their shadows and a test on
// the texel's own color lit them with the brakes. Unlit: the glow is the same by day and by night. CityCar switches
// the copy on while it brakes or stands. With _Amber 1 it is a turn signal (B2060): it lights the amber lenses
// instead and blinks 1.5 times a second (90 a minute), each car at its own beat (uv1.x).
Shader "CityLife/BrakeGlow"
{
    Properties { _BaseMap ("Lamp texture", 2D) = "black" {} _Kinds ("Lens kinds", 2D) = "black" {} _Gain ("Glow", Float) = 3.0 _Amber ("Turn signal", Float) = 0 }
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
            TEXTURE2D(_Kinds);
            SAMPLER(sampler_Kinds);
            CBUFFER_START(UnityPerMaterial)
                float4 _BaseMap_ST;
                float _Gain;
                float _Amber;
            CBUFFER_END

            struct Attributes { float4 positionOS : POSITION; float2 uv : TEXCOORD0; float2 beat : TEXCOORD1; };
            struct Varyings { float4 positionCS : SV_POSITION; float2 uv : TEXCOORD0; float fog : TEXCOORD1; float beat : TEXCOORD2; };

            Varyings vert(Attributes v)
            {
                Varyings o;
                o.positionCS = TransformObjectToHClip(v.positionOS.xyz);
                o.uv = v.uv * _BaseMap_ST.xy + _BaseMap_ST.zw;
                o.fog = ComputeFogFactor(o.positionCS.z);
                o.beat = v.beat.x;
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                half3 t = SAMPLE_TEXTURE2D(_BaseMap, sampler_BaseMap, i.uv).rgb;
                half2 kind = SAMPLE_TEXTURE2D(_Kinds, sampler_Kinds, i.uv).rg;
                half3 c;
                if (_Amber > 0.5)
                {
                    half on = step(frac(_Time.y * 1.5 + i.beat), 0.5);
                    clip(kind.g * on - 0.5);
                    c = t * half3(_Gain, _Gain * 0.75, _Gain * 0.25) + half3(0.32, 0.15, 0.0);
                }
                else
                {
                    clip(kind.r - 0.5);
                    c = t * half3(_Gain, _Gain * 0.3, _Gain * 0.28) + half3(0.35, 0.02, 0.01);
                }
                c = MixFog(c, i.fog);
                return half4(c, 1.0);
            }
            ENDHLSL
        }
    }
}
