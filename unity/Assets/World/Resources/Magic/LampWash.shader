// The soft pool of light a lamp throws on the wall, floor or ceiling beside it (B2402): stacked thin sheets
// (Tools/world/build_landmarks.py glow() and glow_rect()). Each sheet makes what is behind it a little brighter, as light
// does. They were drawn as pale see-through paint, which on a dark wall or a blue carpet showed as milky rings.
Shader "World/LampWash"
{
    Properties { _BaseColor ("Light each sheet adds", Color) = (0.17, 0.165, 0.15, 1) }
    SubShader
    {
        Tags { "RenderType" = "Transparent" "Queue" = "Transparent" "RenderPipeline" = "UniversalPipeline" "IgnoreProjector" = "True" }
        Pass
        {
            Tags { "LightMode" = "UniversalForward" }
            ZWrite Off
            Cull Back
            Blend DstColor One, Zero One
            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_instancing
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            CBUFFER_START(UnityPerMaterial)
                half4 _BaseColor;
            CBUFFER_END
            struct Attributes { float4 positionOS : POSITION; UNITY_VERTEX_INPUT_INSTANCE_ID };
            struct Varyings { float4 positionCS : SV_POSITION; };
            Varyings vert(Attributes v)
            {
                Varyings o;
                UNITY_SETUP_INSTANCE_ID(v);
                o.positionCS = TransformObjectToHClip(v.positionOS.xyz);
                return o;
            }
            half4 frag(Varyings i) : SV_Target
            {
                return half4(_BaseColor.rgb, 0.0h);        // what is behind, times (1 + this)
            }
            ENDHLSL
        }
    }
    FallBack Off
}
