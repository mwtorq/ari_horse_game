// The sea city's pearl lamps (B1984). URP Lit's own glow never shows in this game (see WorldTown.Mat), so the lamps were drawn as
// unlit turquoise plastic with a white dot on it. A pearl glows from inside: brightest where the eye looks straight into it, softer
// toward its edge, where the layers of nacre turn a little rosy above and a little green below; the day's light only adds a soft sheen.
Shader "World/Pearl"
{
    Properties
    {
        _BaseColor ("Pearl", Color) = (0.96, 0.97, 0.90, 1)
        [HDR] _EmissionColor ("Glow (keeps the style switch off it)", Color) = (1, 1, 1, 1)
    }
    SubShader
    {
        Tags { "RenderType" = "Opaque" "Queue" = "Geometry" "RenderPipeline" = "UniversalPipeline" }
        Pass
        {
            Tags { "LightMode" = "UniversalForward" }
            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fog
            #pragma multi_compile_instancing
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
            CBUFFER_START(UnityPerMaterial)
                half4 _BaseColor;
                half4 _EmissionColor;
            CBUFFER_END
            struct Attributes { float4 positionOS : POSITION; float3 normalOS : NORMAL; UNITY_VERTEX_INPUT_INSTANCE_ID };
            struct Varyings { float4 positionCS : SV_POSITION; float3 positionWS : TEXCOORD0; half3 normalWS : TEXCOORD1; half fog : TEXCOORD2; };
            Varyings vert(Attributes v)
            {
                Varyings o;
                UNITY_SETUP_INSTANCE_ID(v);
                o.positionWS = TransformObjectToWorld(v.positionOS.xyz);
                o.positionCS = TransformWorldToHClip(o.positionWS);
                o.normalWS = TransformObjectToWorldNormal(v.normalOS);
                o.fog = ComputeFogFactor(o.positionCS.z);
                return o;
            }
            half4 frag(Varyings i) : SV_Target
            {
                half3 n = normalize(i.normalWS);
                half3 eye = normalize(GetCameraPositionWS() - i.positionWS);
                half facing = saturate(dot(n, eye));
                half3 nacre = lerp(half3(0.80, 1.0, 0.90), half3(1.0, 0.84, 0.82), saturate(n.y * 0.5 + 0.5));
                half3 body = _BaseColor.rgb * lerp(nacre * 0.42, half3(1.0, 1.0, 1.0), facing * facing);
                Light sun = GetMainLight();
                half sheen = pow(saturate(dot(n, normalize(sun.direction + eye))), 24) * 0.12;
                return half4(MixFog(body + sun.color * sheen, i.fog), 1);
            }
            ENDHLSL
        }
    }
    FallBack Off
}
