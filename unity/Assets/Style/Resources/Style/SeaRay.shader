// Drawn style under the sea (B449): a soft shaft of sunlight through the water. Bright at the top, fading toward
// the sea floor, soft at both sides, and dimmed with distance and near the camera so it never fills the view.
Shader "Style/SeaRay"
{
    Properties
    {
        _Color ("Color", Color) = (0.72, 0.94, 1.0, 0.16)
    }
    SubShader
    {
        Tags { "RenderPipeline" = "UniversalPipeline" "Queue" = "Transparent+10" "RenderType" = "Transparent" "IgnoreProjector" = "True" }
        Pass
        {
            Name "SeaRay"
            Tags { "LightMode" = "UniversalForward" }
            Blend SrcAlpha One
            ZWrite Off
            Cull Off

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            CBUFFER_START(UnityPerMaterial)
                half4 _Color;
            CBUFFER_END

            struct Attributes { float4 positionOS : POSITION; float2 uv : TEXCOORD0; half4 color : COLOR; };
            struct Varyings { float4 positionCS : SV_POSITION; float2 uv : TEXCOORD0; half4 color : COLOR; float dist : TEXCOORD1; };

            Varyings vert(Attributes input)
            {
                Varyings o;
                float3 ws = TransformObjectToWorld(input.positionOS.xyz);
                o.positionCS = TransformWorldToHClip(ws);
                o.uv = input.uv;
                o.color = input.color;
                o.dist = distance(ws, GetCameraPositionWS());
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                half across = sin(i.uv.x * 3.14159h);
                across *= across;
                half down = smoothstep(0.0h, 0.75h, i.uv.y);                         // fades toward the floor
                half near = smoothstep(4.0h, 10.0h, i.dist);
                half far = exp(-i.dist * 0.028h);
                half a = _Color.a * across * down * near * far * i.color.a;
                return half4(_Color.rgb * a, a);
            }
            ENDHLSL
        }
    }
}
