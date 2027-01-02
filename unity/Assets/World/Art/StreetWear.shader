// Wheel tracks, hoof prints and footprints on the small towns' dirt streets (B2099). It only makes the ground under it
// darker or lighter (middle gray in the picture changes nothing), so the tracks take the ground's own color and light by
// day and night and in both looks. It fades out with distance, where the strip would be too near the ground to sort.
// Vertex color: rgb = how strongly each color is changed (0.5 is the picture as it is), a = the soft ends of a strip.
Shader "World/StreetWear"
{
    Properties { _BaseMap ("Wear", 2D) = "gray" {} }
    SubShader
    {
        Tags { "RenderPipeline" = "UniversalPipeline" "Queue" = "Transparent-70" "RenderType" = "Transparent" "IgnoreProjector" = "True" }
        Pass
        {
            Name "Wear"
            Tags { "LightMode" = "UniversalForward" }
            Blend DstColor SrcColor, Zero One
            ZWrite Off
            ZTest LEqual
            Cull Back
            Offset -2, -2

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fog
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            TEXTURE2D(_BaseMap); SAMPLER(sampler_BaseMap);

            CBUFFER_START(UnityPerMaterial)
                float4 _BaseMap_ST;
            CBUFFER_END

            struct Attributes { float4 positionOS : POSITION; float2 uv : TEXCOORD0; half4 color : COLOR; };
            struct Varyings { float4 positionCS : SV_POSITION; float2 uv : TEXCOORD0; half4 color : COLOR; float2 fogDist : TEXCOORD1; };

            Varyings vert(Attributes v)
            {
                Varyings o;
                float3 world = TransformObjectToWorld(v.positionOS.xyz);
                o.positionCS = TransformWorldToHClip(world);
                o.uv = v.uv;
                o.color = v.color;
                o.fogDist = float2(ComputeFogFactor(o.positionCS.z), distance(world, GetCameraPositionWS()));
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                half wear = SAMPLE_TEXTURE2D(_BaseMap, sampler_BaseMap, i.uv).r - 0.502h;
                half show = i.color.a * (half)saturate((95.0 - i.fogDist.y) / 35.0);
                half3 c = 0.5h + wear * 2.0h * i.color.rgb * show;
            #ifndef UNITY_COLORSPACE_GAMMA
                // The pictures and strengths were set by eye in display values. Since the game draws in true (linear) color, the
                // ground's light is what gets multiplied, and a spot meant to halve it only took a quarter off (B2321).
                c = 0.5h * pow(max(c * 2.0h, 0.001h), 2.2h);
            #endif
                c = MixFogColor(c, half3(0.5h, 0.5h, 0.5h), i.fogDist.x);         // in fog the ground is left as it is
                return half4(c, 1.0h);
            }
            ENDHLSL
        }
    }
}
