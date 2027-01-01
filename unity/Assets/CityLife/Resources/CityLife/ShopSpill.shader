// The light of a shop window on the sidewalk after dark (B2161): a flat patch in front of each window of the plain city
// buildings, added over the paving as light is, brightest by the wall and fading out toward the curb, with the soft shadows of the
// window's two mullions. Drawn from its place on the patch (uv: x across, -1 to 1 at that distance; y out from the wall, 0 to 1),
// so it needs no texture. CityLife.nightGlows switches it on from dusk to dawn.
Shader "CityLife/ShopSpill"
{
    Properties { _Color ("Light", Color) = (1, 0.80, 0.54, 1) _Strength ("Strength", Float) = 0.2 }
    SubShader
    {
        Tags { "RenderPipeline" = "UniversalPipeline" "Queue" = "Transparent-61" "RenderType" = "Transparent" "IgnoreProjector" = "True" }
        Pass
        {
            Name "Spill"
            Tags { "LightMode" = "UniversalForward" }
            Blend One One
            ZWrite Off
            ZTest LEqual
            Cull Off
            Offset -1, -1

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fog
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            CBUFFER_START(UnityPerMaterial)
                half4 _Color;
                half _Strength;
            CBUFFER_END

            struct Attributes { float4 positionOS : POSITION; float2 uv : TEXCOORD0; };
            struct Varyings { float4 positionCS : SV_POSITION; float2 uv : TEXCOORD0; float fog : TEXCOORD1; };

            Varyings vert(Attributes v)
            {
                Varyings o;
                o.positionCS = TransformObjectToHClip(v.positionOS.xyz);
                o.uv = v.uv;
                o.fog = ComputeFogFactor(o.positionCS.z);
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                float away = saturate(i.uv.y), across = abs(i.uv.x);
                float soft = 0.06 + 0.30 * away;                                     // every edge blurs with distance from the glass
                float side = 1.0 - smoothstep(0.86 - soft, 0.86 + soft * 0.45, across);
                float bar = (across - 0.30) / (0.035 + 0.16 * away);                 // the mullions' shadows
                float bars = 1.0 - (0.55 * (1.0 - away)) * exp(-bar * bar);
                float fall = smoothstep(0.0, 0.05, away) * pow(1.0 - away, 1.4);
                half3 c = _Color.rgb * (_Strength * side * bars * fall);
                c = MixFogColor(c, half3(0, 0, 0), i.fog);
                return half4(c, 1.0);
            }
            ENDHLSL
        }
    }
}
