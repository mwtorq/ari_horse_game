// The glare around a city car's or bus's lamps after dark (B2408): an eye or a camera sees a headlight coming toward it as a
// bright burst with a soft halo, not as a flat white disk. Each lamp is four points in one place (the normal: the way the lamp
// shines; uv: the corner; uv2: half the halo's width in meters, and 0 for a white lamp or 1 for a red one), spread out toward
// the camera here. It is strongest from straight ahead and gone from the side; far off it keeps a smallest size, so cars down
// the avenue are points of light. It lives under the car's Lamps, so it is on from dusk to dawn.
Shader "CityLife/LampGlare"
{
    Properties
    {
        _Head ("Headlight", Color) = (1, 0.93, 0.80, 1)
        _Tail ("Tail light", Color) = (1, 0.07, 0.035, 1)
        _Strength ("Strength", Float) = 1
    }
    SubShader
    {
        Tags { "RenderPipeline" = "UniversalPipeline" "Queue" = "Transparent+20" "RenderType" = "Transparent" "IgnoreProjector" = "True" "DisableBatching" = "True" }
        Pass
        {
            Name "Glare"
            Tags { "LightMode" = "UniversalForward" }
            Blend One One
            ZWrite Off
            ZTest LEqual
            Cull Off

            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fog
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            CBUFFER_START(UnityPerMaterial)
                half4 _Head;
                half4 _Tail;
                float _Strength;
            CBUFFER_END

            struct Attributes { float4 positionOS : POSITION; float3 normalOS : NORMAL; float2 uv : TEXCOORD0; float2 kind : TEXCOORD1; };
            struct Varyings { float4 positionCS : SV_POSITION; float2 uv : TEXCOORD0; half3 color : TEXCOORD1; float fog : TEXCOORD2; };

            Varyings vert(Attributes v)
            {
                Varyings o;
                float3 lamp = TransformObjectToWorld(v.positionOS.xyz);
                float3 shines = normalize(TransformObjectToWorldDir(v.normalOS));
                float3 away = _WorldSpaceCameraPos - lamp;
                float far = max(length(away), 0.1);
                away /= far;
                float facing = saturate(dot(shines, away));
                float red = v.kind.y;
                // a headlight's beam is narrow; a tail light is seen from well to the side
                float much = lerp(0.10 * smoothstep(0.05, 0.6, facing) + 0.90 * pow(facing, 10.0), 0.55 * smoothstep(0.05, 0.9, facing), red);
                float wide = max(v.kind.x, far * lerp(0.011, 0.006, red)) * lerp(0.6, 1.0, much);
                // across the view, and a little toward the eye so the lamp's own rim doesn't cut it
                float3 right = normalize(float3(UNITY_MATRIX_V[0][0], UNITY_MATRIX_V[0][1], UNITY_MATRIX_V[0][2]));
                float3 up = normalize(float3(UNITY_MATRIX_V[1][0], UNITY_MATRIX_V[1][1], UNITY_MATRIX_V[1][2]));
                float3 at = lamp + away * min(0.35, far * 0.3) + (right * v.uv.x + up * v.uv.y) * wide;
                o.positionCS = TransformWorldToHClip(at);
                o.uv = v.uv;
                o.color = (half3)(lerp(_Head.rgb, _Tail.rgb, red) * (_Strength * much));
                o.fog = ComputeFogFactor(o.positionCS.z);
                return o;
            }

            half4 frag(Varyings i) : SV_Target
            {
                float r2 = dot(i.uv, i.uv);
                // a small bright heart, a halo around it, and nothing at the quad's edge
                float edge = saturate(1.0 - r2);
                float glow = 0.95 * exp(-r2 * 42.0) + 0.20 * exp(-r2 * 9.0) * edge + 0.050 * edge * edge * edge;
                half3 c = i.color * glow;
                c = MixFogColor(c, half3(0, 0, 0), i.fog);
                return half4(c, 1.0);
            }
            ENDHLSL
        }
    }
}
