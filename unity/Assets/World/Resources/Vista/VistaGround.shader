// The far land seen from the Observation Tower (B1520): ground layers in their plain colors, sun, sky light and haze.
Shader "World/Vista Ground"
{
    Properties
    {
        _LayersA ("Grass, meadow, path, field", 2D) = "black" {}
        _LayersB ("Forest, sand, rock, snow", 2D) = "black" {}
        _Strip ("Layer colors", 2D) = "white" {}
    }
    SubShader
    {
        Tags { "RenderType" = "Opaque" "Queue" = "Geometry+50" "RenderPipeline" = "UniversalPipeline" }
        Pass
        {
            Name "ForwardLit"
            Tags { "LightMode" = "UniversalForward" }
            Cull Off

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fog
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

            TEXTURE2D(_LayersA); SAMPLER(sampler_LayersA);
            TEXTURE2D(_LayersB);
            TEXTURE2D(_Strip); SAMPLER(sampler_Strip);

            CBUFFER_START(UnityPerMaterial)
                float4 _LayersA_ST;
                float4 _LayersB_ST;
                float4 _Strip_ST;
            CBUFFER_END

            struct Attributes { float4 positionOS : POSITION; float3 normalOS : NORMAL; float2 uv : TEXCOORD0; };
            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float2 uv : TEXCOORD0;
                half3 normalWS : TEXCOORD1;
                half fogFactor : TEXCOORD2;
            };

            Varyings vert(Attributes v)
            {
                Varyings o;
                o.positionCS = TransformObjectToHClip(v.positionOS.xyz);
                o.uv = v.uv;
                o.normalWS = TransformObjectToWorldNormal(v.normalOS);
                o.fogFactor = ComputeFogFactor(o.positionCS.z);
                return o;
            }

            half3 Layer(float k) { return SAMPLE_TEXTURE2D_LOD(_Strip, sampler_Strip, float2((k + 0.5) / 10.0, 0.5), 0).rgb; }

            half4 frag(Varyings i) : SV_Target
            {
                half4 a = SAMPLE_TEXTURE2D(_LayersA, sampler_LayersA, i.uv);
                half4 b = SAMPLE_TEXTURE2D(_LayersB, sampler_LayersA, i.uv);
                half red = saturate(1.0h - dot(a, half4(1, 1, 1, 1)) - dot(b, half4(1, 1, 1, 1)));
                red *= step(0.03h, red);                                // rounding, not red rock
                half3 c = Layer(0) * a.x + Layer(1) * a.y + Layer(2) * a.z + Layer(3) * a.w
                        + Layer(4) * b.x + Layer(5) * b.y + Layer(7) * b.z + Layer(8) * b.w + Layer(9) * red;
                half3 n = normalize(i.normalWS);
                Light sun = GetMainLight();
                half3 col = c * (sun.color * saturate(dot(n, sun.direction)) + SampleSH(n));
                return half4(MixFog(col, i.fogFactor), 1.0h);
            }
            ENDHLSL
        }
    }
    FallBack Off
}
