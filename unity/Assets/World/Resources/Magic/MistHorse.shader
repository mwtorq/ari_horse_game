// The horses of mist at the Standing Stones (B1692, World/Scripts/StoneMagic): a pale shape you can see through, brighter
// round its edges, with slow drifts of mist through it and legs that melt away toward the grass. The first pass only fills
// the depth, so the far side of the horse never shows through the near side.
Shader "World/Mist Horse"
{
    Properties
    {
        _Color ("Mist", Color) = (0.86, 0.93, 1, 1)
        _Fade ("How much of it is there", Range(0, 1)) = 1
        _Ground ("Ground height (m)", Float) = 0
        _Seed ("Its own drift", Float) = 0
    }
    SubShader
    {
        Tags { "RenderType" = "Transparent" "Queue" = "Transparent" "RenderPipeline" = "UniversalPipeline" "IgnoreProjector" = "True" }

        HLSLINCLUDE
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
        CBUFFER_START(UnityPerMaterial)
            half4 _Color;
            half _Fade;
            float _Ground;
            float _Seed;
        CBUFFER_END
        struct Attributes { float4 positionOS : POSITION; float3 normalOS : NORMAL; };
        struct Varyings { float4 positionCS : SV_POSITION; float3 positionWS : TEXCOORD0; half3 normalWS : TEXCOORD1; };
        Varyings vert(Attributes v)
        {
            Varyings o;
            o.positionWS = TransformObjectToWorld(v.positionOS.xyz);
            o.positionCS = TransformWorldToHClip(o.positionWS);
            o.normalWS = TransformObjectToWorldNormal(v.normalOS);
            return o;
        }
        ENDHLSL

        Pass
        {
            Name "Depth"
            Tags { "LightMode" = "SRPDefaultUnlit" }
            ZWrite On
            ColorMask 0
            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            half4 frag(Varyings i) : SV_Target { return 0; }
            ENDHLSL
        }
        Pass
        {
            Name "Mist"
            Tags { "LightMode" = "UniversalForward" }
            ZWrite Off
            ZTest LEqual
            Blend SrcAlpha OneMinusSrcAlpha
            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag

            float hash(float3 p) { p = frac(p * 0.1031); p += dot(p, p.zyx + 31.32); return frac((p.x + p.y) * p.z); }
            float noise(float3 p)
            {
                float3 i = floor(p), f = p - i;
                f = f * f * (3 - 2 * f);
                return lerp(lerp(lerp(hash(i), hash(i + float3(1, 0, 0)), f.x), lerp(hash(i + float3(0, 1, 0)), hash(i + float3(1, 1, 0)), f.x), f.y),
                            lerp(lerp(hash(i + float3(0, 0, 1)), hash(i + float3(1, 0, 1)), f.x), lerp(hash(i + float3(0, 1, 1)), hash(i + float3(1, 1, 1)), f.x), f.y), f.z);
            }

            half4 frag(Varyings i) : SV_Target
            {
                half3 n = normalize(i.normalWS), v = normalize(GetCameraPositionWS() - i.positionWS);
                half edge = pow(1.0h - saturate(abs(dot(n, v))), 1.6h);
                float3 p = i.positionWS + float3(_Seed, -_Time.y * 0.35, _Seed * 0.7);
                half drift = noise(p * 2.1) * 0.6 + noise(p * 5.3) * 0.4;
                half legs = smoothstep(0.05, 1.1, i.positionWS.y - _Ground);
                half a = saturate((0.2h + 0.75h * edge) * lerp(0.45h, 1.25h, drift)) * legs * _Color.a;
                a *= smoothstep(1.0h - _Fade, 1.25h - _Fade, drift + 0.25h) * saturate(_Fade * 3.0h);     // comes and goes in wisps
                half3 c = _Color.rgb * (0.85h + 0.5h * edge);
                return half4(c, a);
            }
            ENDHLSL
        }
    }
    FallBack Off
}
