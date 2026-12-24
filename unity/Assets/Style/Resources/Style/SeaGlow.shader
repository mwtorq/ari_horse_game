// Drawn style under the sea (B449): the open water behind everything. In place of one flat color, the water
// brightens toward the sunlit surface above and deepens below, and meets the sea's murk (the fog color) at eye
// level, so far shapes still fade into it. Drawn first, behind everything, on one quad that faces the camera.
Shader "Style/SeaGlow"
{
    Properties
    {
        _Up ("Brighter toward the surface", Range(0, 2)) = 0.75
        _Down ("Deeper below", Range(0, 1)) = 0.35
    }
    SubShader
    {
        Tags { "RenderPipeline" = "UniversalPipeline" "Queue" = "Background" "RenderType" = "Background" "IgnoreProjector" = "True" }
        Pass
        {
            Name "SeaGlow"
            Tags { "LightMode" = "UniversalForward" }
            ZWrite Off
            ZTest Always
            Cull Off

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            CBUFFER_START(UnityPerMaterial)
                half _Up;
                half _Down;
            CBUFFER_END

            struct Attributes { float4 positionOS : POSITION; };
            struct Varyings { float4 positionCS : SV_POSITION; float3 dir : TEXCOORD0; };

            Varyings vert(Attributes input)
            {
                Varyings o;
                float3 ws = TransformObjectToWorld(input.positionOS.xyz);
                o.positionCS = TransformWorldToHClip(ws);
                o.dir = ws - GetCameraPositionWS();
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                half y = normalize(i.dir).y;
                half3 murk = unity_FogColor.rgb;
                half up = smoothstep(0.04h, 0.75h, y);
                half down = smoothstep(-0.04h, -0.6h, y);
                half3 surface = murk * (1.0h + _Up) + half3(0.04h, 0.10h, 0.10h) * up;   // a little greener-cyan up high
                half3 c = lerp(murk, surface, up) * (1.0h - _Down * down);
                return half4(c, 1.0h);
            }
            ENDHLSL
        }
    }
}
