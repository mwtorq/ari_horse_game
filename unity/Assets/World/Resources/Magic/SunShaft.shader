// The first light through the gap of the Standing Stones onto the altar stone (B1692, World/Scripts/StoneMagic): soft
// sheets of added light. uv.x runs across a sheet (soft at both edges), uv.y from the altar (0) out to the gap (1).
Shader "World/Sun Shaft"
{
    Properties { [HDR] _Color ("Light", Color) = (1, 0.8, 0.5, 1) }
    SubShader
    {
        Tags { "RenderType" = "Transparent" "Queue" = "Transparent+10" "RenderPipeline" = "UniversalPipeline" "IgnoreProjector" = "True" }
        Pass
        {
            Tags { "LightMode" = "UniversalForward" }
            ZWrite Off
            Cull Off
            Blend One One
            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            CBUFFER_START(UnityPerMaterial)
                half4 _Color;
            CBUFFER_END
            struct Attributes { float4 positionOS : POSITION; float2 uv : TEXCOORD0; };
            struct Varyings { float4 positionCS : SV_POSITION; float2 uv : TEXCOORD0; float3 positionWS : TEXCOORD1; };
            Varyings vert(Attributes v)
            {
                Varyings o;
                o.positionWS = TransformObjectToWorld(v.positionOS.xyz);
                o.positionCS = TransformWorldToHClip(o.positionWS);
                o.uv = v.uv;
                return o;
            }
            half4 frag(Varyings i) : SV_Target
            {
                half side = 1.0h - abs(i.uv.x * 2.0h - 1.0h);
                half along = smoothstep(0.0h, 0.12h, i.uv.y) * (1.0h - smoothstep(0.55h, 1.0h, i.uv.y));
                half dust = 0.8h + 0.2h * sin(i.positionWS.y * 2.3 + i.positionWS.x * 0.9 + _Time.y * 0.5);
                half close = saturate((distance(GetCameraPositionWS(), i.positionWS) - 0.6) * 0.5);       // no hard cut when you stand in it
                return half4(_Color.rgb * (side * side * along * dust * close * _Color.a), 0.0h);
            }
            ENDHLSL
        }
    }
    FallBack Off
}
