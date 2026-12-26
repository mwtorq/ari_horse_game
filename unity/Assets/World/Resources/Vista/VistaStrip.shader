// Works out the plain color of each ground layer as the game is drawing it now (season, drawn style), one texel per
// layer, for the far land seen from the Observation Tower (B1520, World.WorldLookout). Each texture's smallest mip is
// its average color.
Shader "World/Vista Strip"
{
    SubShader
    {
        Cull Off ZWrite Off ZTest Always
        Pass
        {
            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            TEXTURE2D(_L0); TEXTURE2D(_L1); TEXTURE2D(_L2); TEXTURE2D(_L3); TEXTURE2D(_L4);
            TEXTURE2D(_L5); TEXTURE2D(_L6); TEXTURE2D(_L7); TEXTURE2D(_L8); TEXTURE2D(_L9);
            SAMPLER(sampler_L0);
            float4 _Plain[10];       // the layer's own color; a = 1 when no texture was found for it

            struct Attributes { float4 positionOS : POSITION; float2 uv : TEXCOORD0; };
            struct Varyings { float4 positionCS : SV_POSITION; float2 uv : TEXCOORD0; };

            Varyings vert(Attributes v)
            {
                Varyings o;
                o.positionCS = float4(v.uv * 2.0 - 1.0, 0.5, 1.0);        // the whole strip
                o.uv = v.uv;
                return o;
            }

            #define AVERAGE(t) SAMPLE_TEXTURE2D_LOD(t, sampler_L0, float2(0.5, 0.5), 12.0).rgb

            half4 frag(Varyings i) : SV_Target
            {
                int k = clamp((int)floor(i.uv.x * 10.0), 0, 9);
                float3 c = AVERAGE(_L0);
                if (k == 1) c = AVERAGE(_L1);
                if (k == 2) c = AVERAGE(_L2);
                if (k == 3) c = AVERAGE(_L3);
                if (k == 4) c = AVERAGE(_L4);
                if (k == 5) c = AVERAGE(_L5);
                if (k == 6) c = AVERAGE(_L6);
                if (k == 7) c = AVERAGE(_L7);
                if (k == 8) c = AVERAGE(_L8);
                if (k == 9) c = AVERAGE(_L9);
                c = lerp(c, _Plain[k].rgb, _Plain[k].a);
                return half4(c, 1.0);
            }
            ENDHLSL
        }
    }
    FallBack Off
}
