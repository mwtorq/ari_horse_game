// The inside of the city bus (B2580): the baked picture, whose dots are about a centimeter wide, times a fine grain laid on by the
// place on the bus: woven seat cloth, flecked rubber floor, pressed panels. The vertex color says which (Tools/city/build_bus_inside.py),
// the grain picture is Tools/city/make_bus_grain.py. Far away the grain fades to none by itself, as its small copies are even gray.
Shader "CityLife/BusRoom"
{
    Properties
    {
        [MainTexture] _BaseMap ("Picture with its light", 2D) = "white" {}
        [MainColor] _BaseColor ("Light", Color) = (1, 1, 1, 1)
        _Grain ("Grain: cloth, floor, panel", 2D) = "gray" {}
        _Strength ("Strength: cloth, floor, panel", Vector) = (0.85, 0.75, 0.45, 0)
    }
    SubShader
    {
        Tags { "RenderPipeline" = "UniversalPipeline" "Queue" = "Geometry" "RenderType" = "Opaque" }

        HLSLINCLUDE
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
        CBUFFER_START(UnityPerMaterial)
            float4 _BaseMap_ST;
            half4 _BaseColor;
            half4 _Strength;
        CBUFFER_END
        ENDHLSL

        Pass
        {
            Name "BusRoom"
            Tags { "LightMode" = "UniversalForward" }
            Cull Back
            ZWrite On

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fog

            TEXTURE2D(_BaseMap); SAMPLER(sampler_BaseMap);
            TEXTURE2D(_Grain); SAMPLER(sampler_Grain);

            struct Attributes { float4 positionOS : POSITION; float3 normalOS : NORMAL; float2 uv : TEXCOORD0; half4 kind : COLOR; };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float3 uvFog : TEXCOORD0;
                float3 place : TEXCOORD1;                               // on the bus, in meters
                half3 normal : TEXCOORD2;
                half3 kind : TEXCOORD3;
            };

            Varyings vert(Attributes v)
            {
                Varyings o;
                o.positionCS = TransformObjectToHClip(v.positionOS.xyz);
                o.uvFog = float3(v.uv, ComputeFogFactor(o.positionCS.z));
                float4x4 m = GetObjectToWorldMatrix();
                o.place = v.positionOS.xyz * length(float3(m._m00, m._m10, m._m20));
                o.normal = v.normalOS;
                o.kind = v.kind.rgb;
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                half4 c = SAMPLE_TEXTURE2D(_BaseMap, sampler_BaseMap, i.uvFog.xy) * _BaseColor;
                half3 n = abs(i.normal);
                // One repeat is 10 cm of cloth, 40 cm of floor or 16 cm of panel. The steps come from the place, not from the picked
                // pair, so that no line shows where a round cushion turns from one pair to the next.
                float scale = i.kind.r > 0.5 ? 10.0 : i.kind.g > 0.5 ? 2.5 : 6.25;
                float3 p = i.place * scale, dx = ddx(p), dy = ddy(p);
                bool top = n.y > n.x && n.y > n.z, side = n.x > n.z;
                float2 uv = top ? p.xz : side ? p.zy : p.xy;
                float2 ux = top ? dx.xz : side ? dx.zy : dx.xy;
                float2 uy = top ? dy.xz : side ? dy.zy : dy.xy;
                half3 g = SAMPLE_TEXTURE2D_GRAD(_Grain, sampler_Grain, uv, ux, uy).rgb * 2.0h - 1.0h;
                c.rgb *= 1.0h + dot(g * i.kind, _Strength.rgb);
                return half4(MixFog(c.rgb, i.uvFog.z), 1.0h);
            }
            ENDHLSL
        }

        Pass
        {
            Name "DepthOnly"
            Tags { "LightMode" = "DepthOnly" }
            Cull Back
            ZWrite On
            ColorMask R

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            float4 vert(float4 positionOS : POSITION) : SV_POSITION { return TransformObjectToHClip(positionOS.xyz); }
            half4 frag(float4 positionCS : SV_POSITION) : SV_Target { return positionCS.z; }
            ENDHLSL
        }
    }
    FallBack Off
}
