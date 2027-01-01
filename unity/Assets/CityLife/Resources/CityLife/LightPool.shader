// Headlight light on the road (B2059): a flat patch on the asphalt ahead of a city car after dark, added over the
// street as light is, brightest just ahead of the bumper and fading out ahead and to the sides, with the two lamps'
// beams merging. Drawn from its place on the patch (uv: x across, -1 to 1 at that distance; y along, 0 at the bumper,
// 1 at the far end), so it needs no texture. It lives under the car's Lamps, so it is on from dusk to dawn.
Shader "CityLife/LightPool"
{
    Properties { _Color ("Light", Color) = (1, 0.92, 0.78, 1) _Strength ("Strength", Float) = 0.3 }
    SubShader
    {
        Tags { "RenderPipeline" = "UniversalPipeline" "Queue" = "Transparent-60" "RenderType" = "Transparent" "IgnoreProjector" = "True" }
        Pass
        {
            Name "Pool"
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
                float along = saturate(i.uv.y), across = i.uv.x;
                // two beams a little apart near the car that merge farther out
                float spread = lerp(0.45, 0.0, saturate(along * 2.5));
                float l = (across - spread) * 3.0, r = (across + spread) * 3.0;
                float beams = (exp(-l * l) + exp(-r * r)) * (1.0 - smoothstep(0.55, 1.0, abs(across)));
                float reach = smoothstep(0.0, 0.16, along) * pow(1.0 - along, 1.5);
                half3 c = _Color.rgb * (_Strength * saturate(beams * 0.8) * reach);
                c = MixFogColor(c, half3(0, 0, 0), i.fog);
                return half4(c, 1.0);
            }
            ENDHLSL
        }
    }
}
