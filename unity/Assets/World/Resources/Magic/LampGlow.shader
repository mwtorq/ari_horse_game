// The soft pool of light a lamp throws on the wall, floor or ceiling beside it (B2496): one sheet that fades out to its edge
// (Tools/world/build_landmarks.py glow() and glow_rect()). It makes what is behind it a little brighter, as light does.
Shader "World/LampGlow"
{
    Properties { _BaseColor ("Light in the middle", Color) = (0.60, 0.585, 0.55, 1) }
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
            struct Attributes { float4 positionOS : POSITION; float2 uv : TEXCOORD0; UNITY_VERTEX_INPUT_INSTANCE_ID };
            struct Varyings { float4 positionCS : SV_POSITION; float2 uv : TEXCOORD0; };
            Varyings vert(Attributes v)
            {
                Varyings o;
                UNITY_SETUP_INSTANCE_ID(v);
                o.positionCS = TransformObjectToHClip(v.positionOS.xyz);
                o.uv = v.uv;
                return o;
            }
            half4 frag(Varyings i) : SV_Target
            {
                half2 t = saturate(i.uv);                  // 0 at the edge of the light, 1 where it is full
                t = t * t * (3.0h - 2.0h * t);
                return half4(_BaseColor.rgb * (t.x * t.y), 0.0h);        // what is behind, times (1 + this)
            }
            ENDHLSL
        }
    }
    FallBack Off
}
